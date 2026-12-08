"""Strict, contiguous ROM segment manifest model."""

from __future__ import annotations

from dataclasses import dataclass, replace
import json
from pathlib import Path, PurePosixPath
import re
import tomllib
from typing import Any, Iterable


REGION_KINDS = frozenset(
    {
        "unknown",
        "m68k_code",
        "z80_code",
        "pointer_table",
        "structured_data",
        "compressed_data",
        "graphics",
        "palette",
        "audio",
        "string",
        "padding",
        "header",
        "vectors",
        "incbin",
    }
)


class ManifestError(ValueError):
    """Raised when a segment manifest does not own every ROM byte exactly once."""


@dataclass(frozen=True)
class Segment:
    name: str
    start: int
    end: int
    kind: str
    source: str
    source_offset: int | None = None
    emit: bool = True
    line: int = 0

    @property
    def size(self) -> int:
        return self.end - self.start

    def with_line(self, line: int) -> "Segment":
        return replace(self, line=line)


def _segment_lines(text: str) -> list[int]:
    return [
        line_number
        for line_number, line in enumerate(text.splitlines(), 1)
        if re.match(r"^\s*\[\[\s*segment\s*\]\]\s*(?:#.*)?$", line)
    ]


def _repository_root(path: Path) -> Path:
    """Resolve repository-relative sources from the manifest location."""

    parent = path.resolve().parent
    return parent.parent if parent.name == "config" else parent


def _location(path: Path, line: int) -> str:
    return f"{path}:{line}" if line else str(path)


def _safe_source(source: str, *, path: Path, line: int) -> str:
    normalized = PurePosixPath(source.replace("\\", "/"))
    if (
        normalized.is_absolute()
        or ".." in normalized.parts
        or not normalized.parts
        or ":" in normalized.parts[0]
    ):
        raise ManifestError(
            f"{_location(path, line)}: source must be a repository-relative safe path, "
            f"got {source!r}"
        )
    return normalized.as_posix()


def _required(item: dict[str, Any], field: str, path: Path, line: int) -> Any:
    if field not in item:
        raise ManifestError(f"{_location(path, line)}: missing required field {field!r}")
    return item[field]


def _integer(value: Any, field: str, path: Path, line: int) -> int:
    if not isinstance(value, int) or isinstance(value, bool):
        raise ManifestError(f"{_location(path, line)}: {field} must be an integer")
    return value


def load_manifest(path: Path, rom_size: int) -> list[Segment]:
    """Load and validate the physical ROM index.

    Authored modules are listed once in ``module_sources``. Their detailed
    ownership is derived from the source's ``@module`` and ordered ``@region``
    annotations. Explicit ``[[segment]]`` entries remain available for files
    that do not yet carry module annotations.
    """

    try:
        text = path.read_text(encoding="utf-8")
    except OSError as error:
        raise ManifestError(f"cannot read manifest {path}: {error}") from error
    try:
        document = tomllib.loads(text)
    except tomllib.TOMLDecodeError as error:
        line = getattr(error, "lineno", None)
        column = getattr(error, "colno", None)
        detail = getattr(error, "msg", str(error))
        location = f"{path}:{line}:{column}" if line is not None else str(path)
        raise ManifestError(f"{location}: {detail}") from error

    raw_module_sources = document.get("module_sources", [])
    if not isinstance(raw_module_sources, list):
        raise ManifestError(f"{path}: module_sources must be an array")
    module_sources: list[str] = []
    for index, raw_source in enumerate(raw_module_sources):
        if not isinstance(raw_source, str) or not raw_source:
            raise ManifestError(
                f"{path}: module_sources[{index}] must be a non-empty string"
            )
        module_sources.append(_safe_source(raw_source, path=path, line=0))
    if len(set(module_sources)) != len(module_sources):
        raise ManifestError(f"{path}: module_sources contains a duplicate source")

    raw_segments = document.get("segment", [])
    if not isinstance(raw_segments, list):
        raise ManifestError(f"{path}: segment must be an array of tables")
    if not raw_module_sources and not raw_segments:
        raise ManifestError(
            f"{path}: expected module_sources or at least one [[segment]] table"
        )
    lines = _segment_lines(text)
    segments: list[Segment] = []
    for index, raw in enumerate(raw_segments):
        line = lines[index] if index < len(lines) else 0
        if not isinstance(raw, dict):
            raise ManifestError(f"{_location(path, line)}: segment must be a table")
        name = _required(raw, "name", path, line)
        kind = _required(raw, "kind", path, line)
        source = _required(raw, "source", path, line)
        if not isinstance(name, str) or not name:
            raise ManifestError(f"{_location(path, line)}: name must be a non-empty string")
        if not isinstance(kind, str) or kind not in REGION_KINDS:
            allowed = ", ".join(sorted(REGION_KINDS))
            raise ManifestError(
                f"{_location(path, line)}: invalid kind {kind!r}; expected one of {allowed}"
            )
        if not isinstance(source, str):
            raise ManifestError(f"{_location(path, line)}: source must be a string")
        start = _integer(_required(raw, "start", path, line), "start", path, line)
        raw_end = _required(raw, "end", path, line)
        if raw_end == "ROM_END":
            end = rom_size
        else:
            end = _integer(raw_end, "end", path, line)
        raw_source_offset = raw.get("source_offset")
        source_offset = (
            None
            if raw_source_offset is None
            else _integer(raw_source_offset, "source_offset", path, line)
        )
        emit = raw.get("emit", True)
        if not isinstance(emit, bool):
            raise ManifestError(f"{_location(path, line)}: emit must be a boolean")
        segments.append(
            Segment(
                name=name,
                start=start,
                end=end,
                kind=kind,
                source=_safe_source(source, path=path, line=line),
                source_offset=source_offset,
                emit=emit,
                line=line,
            )
        )

    repository_root = _repository_root(path)
    for source in module_sources:
        source_path = repository_root.joinpath(*PurePosixPath(source).parts)
        try:
            source_text = source_path.read_text(encoding="utf-8")
        except OSError as error:
            raise ManifestError(
                f"{path}: cannot read module source {source!r}: {error}"
            ) from error
        try:
            # Delayed import avoids making the annotation parser and manifest
            # model depend on import order.
            from .modules import ModuleError, parse_module_source

            description = parse_module_source(source_text, source_path)
        except ModuleError as error:
            raise ManifestError(f"{path}: invalid module source: {error}") from error
        segments.extend(
            Segment(
                name=region.name,
                start=region.start,
                end=region.end,
                kind=region.kind,
                source=source,
                emit=index == 0,
            )
            for index, region in enumerate(description.regions)
        )

    segments.sort(key=lambda segment: segment.start)
    validate_segments(segments, rom_size, manifest_path=path)
    return segments


def validate_segments(
    segments: Iterable[Segment],
    rom_size: int,
    *,
    manifest_path: Path | None = None,
) -> None:
    if rom_size <= 0:
        raise ManifestError(f"ROM size must be positive, got {rom_size}")
    path = manifest_path or Path("<manifest>")
    cursor = 0
    names: set[str] = set()
    found = False
    previous: Segment | None = None
    for index, segment in enumerate(segments):
        found = True
        where = _location(path, segment.line)
        if segment.name in names:
            raise ManifestError(f"{where}: duplicate segment name {segment.name!r}")
        names.add(segment.name)
        if segment.kind not in REGION_KINDS:
            raise ManifestError(f"{where}: unsupported region kind {segment.kind!r}")
        _safe_source(segment.source, path=path, line=segment.line)
        if segment.start < 0 or segment.end < 0:
            raise ManifestError(f"{where}: segment bounds cannot be negative")
        if segment.end <= segment.start:
            raise ManifestError(
                f"{where}: segment {segment.name!r} has an empty or reversed range"
            )
        if segment.start != cursor:
            relation = "overlap" if segment.start < cursor else "gap"
            raise ManifestError(
                f"{where}: {relation} before segment {segment.name!r}; expected start "
                f"0x{cursor:06X}, got 0x{segment.start:06X}"
            )
        if segment.end > rom_size:
            raise ManifestError(
                f"{where}: segment {segment.name!r} ends at 0x{segment.end:06X}, "
                f"past ROM end 0x{rom_size:06X}"
            )
        if segment.source_offset is not None and segment.source_offset < 0:
            raise ManifestError(f"{where}: source_offset cannot be negative")
        if segment.kind == "incbin" and segment.source_offset is None:
            raise ManifestError(f"{where}: incbin segment requires source_offset")
        if not segment.emit:
            if segment.source_offset is not None:
                raise ManifestError(
                    f"{where}: non-emitting segment cannot use source_offset"
                )
            if (
                previous is None
                or previous.source != segment.source
                or previous.source_offset is not None
            ):
                raise ManifestError(
                    f"{where}: non-emitting segment must immediately follow another "
                    "source segment from the same module"
                )
        cursor = segment.end
        previous = segment
    if not found:
        raise ManifestError(f"{path}: manifest cannot be empty")
    if cursor != rom_size:
        raise ManifestError(
            f"{path}: gap after final segment; manifest ends at 0x{cursor:06X}, "
            f"ROM ends at 0x{rom_size:06X}"
        )


def containing_segment(segments: Iterable[Segment], offset: int) -> Segment | None:
    for segment in segments:
        if segment.start <= offset < segment.end:
            return segment
    return None


def _module_source_matches(
    source: str,
    owned: list[Segment],
    repository_root: Path,
) -> bool:
    if not owned or any(item.source_offset is not None for item in owned):
        return False
    source_path = repository_root.joinpath(*PurePosixPath(source).parts)
    try:
        from .modules import ModuleError, parse_module_source

        text = source_path.read_text(encoding="utf-8")
        description = parse_module_source(text, source_path)
    except (OSError, ModuleError):
        return False
    expected = [
        (region.name, region.start, region.end, region.kind)
        for region in description.regions
    ]
    actual = [(item.name, item.start, item.end, item.kind) for item in owned]
    return (
        description.start == owned[0].start
        and description.end == owned[-1].end
        and expected == actual
        and all(item.emit == (index == 0) for index, item in enumerate(owned))
    )


def render_manifest(
    segments: Iterable[Segment],
    rom_size: int,
    *,
    repository_root: Path | None = None,
) -> str:
    """Render a deterministic, source-derived physical ownership index."""

    segment_list = list(segments)
    validate_segments(segment_list, rom_size)
    root = (repository_root or Path.cwd()).resolve()
    sources = list(dict.fromkeys(segment.source for segment in segment_list))
    module_sources: list[str] = []
    explicit_sources: set[str] = set()
    for source in sources:
        owned = [segment for segment in segment_list if segment.source == source]
        if _module_source_matches(source, owned, root):
            module_sources.append(source)
        else:
            explicit_sources.add(source)

    lines = [
        "# Physical ROM ownership index. Ranges are half-open [start, end).",
        "# Detailed module regions come from @module/@region annotations in source.",
        "# Keep only non-annotated or raw ranges as explicit [[segment]] entries.",
        "",
    ]
    if module_sources:
        lines.append("module_sources = [")
        lines.extend(f"  {json.dumps(source)}," for source in module_sources)
        lines.extend(("]", ""))

    explicit_segments = [
        segment for segment in segment_list if segment.source in explicit_sources
    ]
    for segment in explicit_segments:
        end = '"ROM_END"' if segment.end == rom_size else f"0x{segment.end:06X}"
        lines.extend(
            [
                "[[segment]]",
                f"name = {json.dumps(segment.name)}",
                f"start = 0x{segment.start:06X}",
                f"end = {end}",
                f"kind = {json.dumps(segment.kind)}",
                f"source = {json.dumps(segment.source)}",
            ]
        )
        if segment.source_offset is not None:
            lines.append(f"source_offset = 0x{segment.source_offset:06X}")
        if not segment.emit:
            lines.append("emit = false")
        lines.append("")
    return "\n".join(lines)


def write_manifest(path: Path, segments: Iterable[Segment], rom_size: int) -> None:
    path.write_text(
        render_manifest(
            segments,
            rom_size,
            repository_root=_repository_root(path),
        ),
        encoding="utf-8",
        newline="\n",
    )
