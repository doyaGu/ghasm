"""Single-file ROM modules with embedded classification annotations."""

from __future__ import annotations

from dataclasses import dataclass, replace
from pathlib import Path
import re
from typing import Iterable

GENERATED_MARKER = "; GENERATED FILE - DO NOT EDIT."
from .manifest import REGION_KINDS, Segment, validate_segments


_ANNOTATION_PREFIX = r"^\s*(?:(?P<c_comment>/\*)\s*|;\s*)"
_ANNOTATION_SUFFIX = r"\s*(?(c_comment)\*/)\s*$"
ANNOTATION_RE = re.compile(
    _ANNOTATION_PREFIX
    + r"@region\s+"
    r"(?P<kind>[a-z0-9_]+)\s+"
    r"(?P<name>[A-Za-z_][A-Za-z0-9_]*)\s+"
    r"\$(?P<start>[0-9A-Fa-f]+)\s+"
    r"\$(?P<end>[0-9A-Fa-f]+)"
    + _ANNOTATION_SUFFIX
)
RANGE_RE = re.compile(
    _ANNOTATION_PREFIX
    + r"@module\s+"
    r"(?P<name>[A-Za-z_][A-Za-z0-9_]*)\s+"
    r"\$(?P<start>[0-9A-Fa-f]+)\s+"
    r"\$(?P<end>[0-9A-Fa-f]+)"
    + _ANNOTATION_SUFFIX
)
EXTERNAL_RE = re.compile(
    _ANNOTATION_PREFIX
    + r"@external\s+"
    r"(?P<name>[A-Za-z_][A-Za-z0-9_]*)\s+"
    r"\$(?P<address>[0-9A-Fa-f]+)"
    + _ANNOTATION_SUFFIX
)
GNU_METADATA_BEGIN = "/* MODULE OWNERSHIP */"
GNU_METADATA_END = "/* END MODULE OWNERSHIP */"


class ModuleError(ValueError):
    """Raised when a module cannot preserve its exact ROM layout."""


@dataclass(frozen=True)
class ModuleRegion:
    name: str
    start: int
    end: int
    kind: str


@dataclass(frozen=True)
class ModuleDescription:
    name: str
    start: int
    end: int
    regions: tuple[ModuleRegion, ...]
    externals: tuple[tuple[str, int], ...] = ()


def parse_module_source(text: str, source: Path = Path("<module>")) -> ModuleDescription:
    module_match = next(
        (RANGE_RE.match(line) for line in text.splitlines() if RANGE_RE.match(line)),
        None,
    )
    if module_match is None:
        raise ModuleError(f"{source}: missing '@module NAME $START $END'")
    name = module_match.group("name")
    start = int(module_match.group("start"), 16)
    end = int(module_match.group("end"), 16)
    regions: list[ModuleRegion] = []
    externals: list[tuple[str, int]] = []
    for line_number, line in enumerate(text.splitlines(), 1):
        external = EXTERNAL_RE.match(line)
        if external is not None:
            externals.append(
                (external.group("name"), int(external.group("address"), 16))
            )
            continue
        match = ANNOTATION_RE.match(line)
        if match is None:
            continue
        kind = match.group("kind")
        if kind not in REGION_KINDS:
            raise ModuleError(f"{source}:{line_number}: unsupported region kind {kind!r}")
        regions.append(
            ModuleRegion(
                match.group("name"),
                int(match.group("start"), 16),
                int(match.group("end"), 16),
                kind,
            )
        )
    if not regions:
        raise ModuleError(f"{source}: module has no @region annotations")
    cursor = start
    names: set[str] = set()
    for region in regions:
        if region.name in names:
            raise ModuleError(f"{source}: duplicate region name {region.name!r}")
        if region.start != cursor or region.end <= region.start:
            raise ModuleError(
                f"{source}: region {region.name!r} must start at ${cursor:06X}"
            )
        names.add(region.name)
        cursor = region.end
    if cursor != end:
        raise ModuleError(
            f"{source}: regions end at ${cursor:06X}, module ends at ${end:06X}"
        )
    if len(dict(externals)) != len(externals):
        raise ModuleError(f"{source}: duplicate @external names")
    return ModuleDescription(name, start, end, tuple(regions), tuple(externals))


def with_module_externals(
    description: ModuleDescription,
    extra_externals: Iterable[tuple[str, int]],
) -> ModuleDescription:
    """Return a description with deterministic, conflict-checked externals."""

    merged = dict(description.externals)
    for name, address in extra_externals:
        previous = merged.get(name)
        if previous is not None and previous != address:
            raise ModuleError(
                f"external {name} has conflicting addresses "
                f"${previous:06X} and ${address:06X}"
            )
        merged[name] = address
    return replace(description, externals=tuple(sorted(merged.items())))


def render_gnu_module_metadata(description: ModuleDescription) -> str:
    """Render self-contained ownership metadata for one reviewed GNU module."""

    lines = [
        GNU_METADATA_BEGIN,
        (
            f"/* @module {description.name} "
            f"${description.start:06X} ${description.end:06X} */"
        ),
        *(
            f"/* @region {region.kind} {region.name} "
            f"${region.start:06X} ${region.end:06X} */"
            for region in description.regions
        ),
        *(
            f"/* @external {name} ${address:06X} */"
            for name, address in description.externals
        ),
        GNU_METADATA_END,
    ]
    return "\n".join(lines)


def replace_gnu_module_metadata(
    text: str,
    description: ModuleDescription,
) -> str:
    """Insert or replace only the ownership block in reviewed GNU source."""

    newline = "\r\n" if "\r\n" in text else "\n"
    rendered = render_gnu_module_metadata(description).replace("\n", newline)
    begin = text.find(GNU_METADATA_BEGIN)
    end = text.find(GNU_METADATA_END)
    if (begin < 0) != (end < 0):
        raise ModuleError("GNU source has an incomplete module ownership block")
    if begin >= 0:
        if end < begin:
            raise ModuleError("GNU module ownership block ends before it begins")
        end += len(GNU_METADATA_END)
        suffix = text[end:]
        return text[:begin] + rendered + suffix

    lines = text.splitlines(keepends=True)
    insertion = 1 if lines and lines[0].startswith("/* GENERATED ") else 0
    block = rendered + newline
    if insertion:
        return "".join(lines[:insertion]) + block + "".join(lines[insertion:])
    return block + text


def _strip_generated_wrapper(text: str, storage_start: int) -> str:
    """Remove only a fragment's ROM-position wrapper.

    A phase at another address is semantic: copied 68000 code and the Z80
    driver execute somewhere other than their ROM storage address.  Preserve
    those wrappers, including their matching dephase, when consolidating.
    """

    lines = text.splitlines()
    wrapper_phase = next(
        (
            index
            for index, line in enumerate(lines)
            if re.fullmatch(r"phase\s+\$[0-9A-Fa-f]+", line.strip())
        ),
        None,
    )
    strip_phase = False
    if wrapper_phase is not None:
        address = int(lines[wrapper_phase].strip().split("$", 1)[1], 16)
        strip_phase = address == storage_start
    wrapper_dephase = (
        next(
            (
                index
                for index in range(len(lines) - 1, -1, -1)
                if lines[index].strip() == "dephase"
            ),
            None,
        )
        if strip_phase
        else None
    )
    kept: list[str] = []
    for index, line in enumerate(lines):
        stripped = line.strip()
        if stripped == GENERATED_MARKER:
            continue
        if stripped.startswith("; Candidate AS mnemonic source"):
            continue
        if stripped.startswith("; Acceptance requires exact assembly"):
            continue
        if index == wrapper_phase and strip_phase:
            continue
        if index == wrapper_dephase:
            continue
        kept.append(line)
    while kept and not kept[0].strip():
        kept.pop(0)
    while kept and not kept[-1].strip():
        kept.pop()
    return "\n".join(kept)


def _strip_authored_module_wrapper(text: str, storage_start: int) -> str:
    """Retain an authored module body while removing its outer ownership shell."""

    body = _strip_generated_wrapper(text, storage_start)
    kept = [
        line
        for line in body.splitlines()
        if not RANGE_RE.fullmatch(line.strip())
        and not EXTERNAL_RE.fullmatch(line.strip())
    ]
    while kept and not kept[0].strip():
        kept.pop(0)
    while kept and not kept[-1].strip():
        kept.pop()
    return "\n".join(kept)


def render_consolidated_module(
    name: str,
    start: int,
    end: int,
    pieces: Iterable[tuple[Segment, str]],
    externals: Iterable[tuple[str, int]] = (),
) -> str:
    piece_list = list(pieces)
    external_addresses: dict[str, int] = {}

    def add_external(external_name: str, address: int) -> None:
        if start <= address < end:
            return
        previous = external_addresses.get(external_name)
        if previous is not None and previous != address:
            raise ModuleError(
                f"external {external_name!r} has conflicting addresses "
                f"${previous:06X} and ${address:06X}"
            )
        external_addresses[external_name] = address

    for external_name, address in externals:
        add_external(external_name, address)
    inspected_sources: set[str] = set()
    for segment, text in piece_list:
        if segment.source in inspected_sources:
            continue
        inspected_sources.add(segment.source)
        try:
            description = parse_module_source(text)
        except ModuleError:
            continue
        for external_name, address in description.externals:
            add_external(external_name, address)

    # A draft opens with a TODO rather than a boilerplate description, because a
    # header that says what every module says reads as reviewed when it is not.
    # Replace this draft header comment before finalizing a module.
    lines = [
        f"; TODO: describe {name} and the evidence for its boundary.",
        f"; @module {name} ${start:06X} ${end:06X}",
    ]
    lines.extend(
        f"; @external {external_name} ${address:06X}"
        for external_name, address in external_addresses.items()
    )
    lines.extend(("", f"\tphase\t${start:06X}", ""))
    cursor = start
    consumed_sources: dict[str, int] = {}
    for segment, text in piece_list:
        consumed_end = consumed_sources.get(segment.source)
        if consumed_end is not None:
            if segment.end > consumed_end:
                raise ModuleError(
                    f"source {segment.source!r} has a region outside its declared module"
                )
            continue
        if segment.start != cursor:
            raise ModuleError(
                f"module {name}: expected piece at ${cursor:06X}, "
                f"got ${segment.start:06X}"
            )
        try:
            description = parse_module_source(text)
        except ModuleError:
            description = None
        if description is not None:
            if description.start != segment.start:
                raise ModuleError(
                    f"source {segment.source!r} starts at ${description.start:06X}, "
                    f"expected ${segment.start:06X}"
                )
            if description.end > end:
                raise ModuleError(
                    f"source {segment.source!r} ends outside the consolidation range"
                )
            body = _strip_authored_module_wrapper(text, description.start)
            cursor = description.end
            consumed_sources[segment.source] = description.end
        else:
            lines.append(
                f"; @region {segment.kind} {segment.name} "
                f"${segment.start:06X} ${segment.end:06X}"
            )
            body = _strip_generated_wrapper(text, segment.start)
            cursor = segment.end
        if body:
            lines.append(body)
        lines.append("")
    if cursor != end:
        raise ModuleError(
            f"module {name}: pieces end at ${cursor:06X}, expected ${end:06X}"
        )
    lines.extend(("\tdephase", ""))
    normalized: list[str] = []
    seen_includes: set[str] = set()
    for line in "\n".join(lines).splitlines():
        stripped = line.strip()
        if stripped.startswith("include\t") or stripped.startswith('include "'):
            if stripped in seen_includes:
                continue
            seen_includes.add(stripped)
        if not stripped and normalized and not normalized[-1].strip():
            continue
        normalized.append(line)
    return "\n".join(normalized)


def render_standalone_wrapper(module_path: Path, description: ModuleDescription) -> str:
    """Render an assembler driver that supplies declared external symbols."""

    lines = [
        *(f"{name}\tequ\t${address:06X}" for name, address in description.externals),
        f'\tinclude\t"{module_path.name}"',
        "",
    ]
    return "\n".join(lines)


def module_segments(
    segments: list[Segment],
    description: ModuleDescription,
    source: str,
    rom_size: int,
) -> list[Segment]:
    first = next(
        (index for index, item in enumerate(segments) if item.start == description.start),
        None,
    )
    if first is None:
        raise ModuleError(
            f"manifest has no segment starting at ${description.start:06X}"
        )
    last = first
    while last < len(segments) and segments[last].end <= description.end:
        last += 1
    selected = segments[first:last]
    if not selected or selected[-1].end != description.end:
        raise ModuleError(
            f"manifest has no exact boundary at ${description.end:06X}"
        )
    expected = [
        (item.name, item.start, item.end, item.kind) for item in description.regions
    ]
    actual = [(item.name, item.start, item.end, item.kind) for item in selected]
    if actual != expected:
        raise ModuleError("module annotations do not match manifest region ownership")
    replacements = [
        replace(item, source=source, source_offset=None, emit=index == 0)
        for index, item in enumerate(selected)
    ]
    result = [*segments[:first], *replacements, *segments[last:]]
    validate_segments(result, rom_size)
    return result


def sync_module_segments(
    segments: list[Segment],
    description: ModuleDescription,
    source: str,
    rom_size: int,
) -> list[Segment]:
    """Replace ownership inside a module interval from its source annotations."""

    first = next(
        (index for index, item in enumerate(segments) if item.start == description.start),
        None,
    )
    last = first
    if last is not None:
        while last < len(segments) and segments[last].end <= description.end:
            last += 1
    has_exact_boundaries = (
        first is not None
        and last is not None
        and last > first
        and segments[last - 1].end == description.end
    )

    prefix: list[Segment] = []
    suffix: list[Segment] = []
    if not has_exact_boundaries:
        owner_index = next(
            (
                index
                for index, item in enumerate(segments)
                if item.start <= description.start
                and description.end <= item.end
            ),
            None,
        )
        if owner_index is None:
            raise ModuleError(
                "module interval neither matches manifest boundaries nor fits "
                "inside one manifest segment"
            )
        owner = segments[owner_index]
        if owner.source_offset is None:
            raise ModuleError(
                f"manifest owner {owner.name!r} is already source-backed; "
                "refusing to split authored source"
            )
        first = owner_index
        last = owner_index + 1
        if owner.start < description.start:
            prefix.append(
                replace(
                    owner,
                    name=f"incbin_{owner.start:06X}",
                    end=description.start,
                )
            )
        if description.end < owner.end:
            suffix.append(
                replace(
                    owner,
                    name=f"incbin_{description.end:06X}",
                    start=description.end,
                    source_offset=(
                        owner.source_offset + description.end - owner.start
                    ),
                )
            )

    assert first is not None
    assert last is not None
    outside_names = {
        item.name
        for item in [*segments[:first], *prefix, *suffix, *segments[last:]]
    }
    duplicate = next(
        (item.name for item in description.regions if item.name in outside_names),
        None,
    )
    if duplicate is not None:
        raise ModuleError(f"region name {duplicate!r} already exists outside the module")
    replacements = [
        Segment(
            item.name,
            item.start,
            item.end,
            item.kind,
            source,
            emit=index == 0,
        )
        for index, item in enumerate(description.regions)
    ]
    result = [
        *segments[:first],
        *prefix,
        *replacements,
        *suffix,
        *segments[last:],
    ]
    validate_segments(result, rom_size)
    return result
