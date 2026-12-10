"""Cross-module symbol naming consistency for authoritative assembly modules.

Byte verification cannot catch a naming mistake.  An absolute reference such as
``jsr Target.l`` encodes the literal address, so the ROM still matches when two
modules invent two different names for one routine.  What breaks instead is the
project rule that a name must be evidence-backed: two semantic stories for the
same code mean at least one of them is a guess, and nothing else in the gate
looks at names.

A single address may legitimately carry several names.  Two cases are deliberate
and are not reported: names co-declared in one file, which is how this project
records a structural name beside a precise alias, and names the address-owning
module itself defines as labels.  The reportable case is a name minted in an
unrelated module that contradicts what the owning module calls that address.

The opposite mistake - one project name defined twice - is caught here as well.
The exact GNU build links independently assembled objects, so the source project
must maintain one unambiguous vocabulary across all modules.

The caller may supply the source paths selected by ``config/segments.toml``.
That is the production mode: it scans authoritative GNU ``.s`` modules together
with still-authoritative resource/data ``.asm`` descriptors.
"""

from __future__ import annotations

from dataclasses import dataclass
from pathlib import Path
import re
import tomllib
from typing import Iterable, Mapping

from .enhancements import select_source
from .modules import EXTERNAL_RE as MODULE_EXTERNAL_RE
from .modules import RANGE_RE as MODULE_RANGE_RE

# Only a six-digit literal is a ROM address by this project's convention; an
# `equ` may equally define a stream sentinel or a selector constant.
EQU_RE = re.compile(
    r"^(?P<name>[A-Za-z_][A-Za-z0-9_]*)\s+equ\s+\$(?P<address>[0-9A-Fa-f]{6})\s*$",
    re.MULTILINE | re.IGNORECASE,
)
LABEL_RE = re.compile(r"^(?P<name>[A-Za-z_][A-Za-z0-9_]*):", re.MULTILINE)
GLOBAL_RE = re.compile(
    r"^[ \t]*\.global[ \t]+(?P<name>[A-Za-z_][A-Za-z0-9_]*)[ \t]*$",
    re.MULTILINE,
)


def _read(source: Path, defines: Mapping[str, int] | None) -> str:
    """Source text as one build mode assembles it (all of it when defines is None)."""

    text = source.read_text(encoding="utf-8")
    return text if defines is None else select_source(text, defines)


class SymbolConsistencyError(ValueError):
    """Raised when a symbol declaration cannot be read at all."""


@dataclass(frozen=True)
class Declaration:
    name: str
    address: int
    source: Path
    line: int
    kind: str


@dataclass(frozen=True)
class LabelDefinition:
    name: str
    source: Path
    line: int
    module: str | None


def _line_of(text: str, position: int) -> int:
    return text.count("\n", 0, position) + 1


def _assembly_sources(
    asm_root: Path,
    source_paths: Iterable[Path] | None,
) -> list[Path]:
    """Return a stable, duplicate-free list of assembly sources to inspect."""

    if source_paths is None:
        return sorted(asm_root.rglob("*.asm"))
    selected = {
        source
        for source in source_paths
        if source.suffix.lower() in {".asm", ".s"}
    }
    return sorted(selected, key=lambda source: source.as_posix())


def _module_annotation(text: str) -> tuple[str, int, int] | None:
    for line in text.splitlines():
        match = MODULE_RANGE_RE.match(line)
        if match is not None:
            return (
                match.group("name"),
                int(match.group("start"), 16),
                int(match.group("end"), 16),
            )
    return None


def collect_declarations(
    asm_root: Path,
    source_paths: Iterable[Path] | None = None,
    defines: Mapping[str, int] | None = None,
) -> tuple[list[Declaration], dict[str, list[LabelDefinition]]]:
    """Read every address-valued symbol declaration and label definition."""

    declarations: list[Declaration] = []
    labels: dict[str, list[LabelDefinition]] = {}
    for source in _assembly_sources(asm_root, source_paths):
        text = _read(source, defines)
        module_annotation = _module_annotation(text)
        module = module_annotation[0] if module_annotation else None
        for line_number, line in enumerate(text.splitlines(), 1):
            match = MODULE_EXTERNAL_RE.match(line)
            if match is not None:
                declarations.append(
                    Declaration(
                        match.group("name"),
                        int(match.group("address"), 16),
                        source,
                        line_number,
                        "@external",
                    )
                )
        # Resource descriptors use address-valued equates as source definitions.
        # GNU absolute equates are object-local implementation details; their
        # cross-module contract is already recorded by @external metadata.
        if source.suffix.lower() == ".asm":
            for match in EQU_RE.finditer(text):
                declarations.append(
                    Declaration(
                        match.group("name"),
                        int(match.group("address"), 16),
                        source,
                        _line_of(text, match.start()),
                        "equ",
                    )
                )
        for match in LABEL_RE.finditer(text):
            labels.setdefault(match.group("name"), []).append(
                LabelDefinition(
                    match.group("name"), source, _line_of(text, match.start()), module
                )
            )
    return declarations, labels


def collect_global_names(
    asm_root: Path,
    source_paths: Iterable[Path] | None = None,
    defines: Mapping[str, int] | None = None,
) -> dict[Path, set[str]]:
    """Return GNU symbols deliberately exported by each authoritative source."""

    globals_by_source: dict[Path, set[str]] = {}
    for source in _assembly_sources(asm_root, source_paths):
        text = _read(source, defines)
        globals_by_source[source] = {
            match.group("name") for match in GLOBAL_RE.finditer(text)
        }
    return globals_by_source


@dataclass(frozen=True)
class ModuleInterval:
    module: str
    start: int
    end: int
    source: Path


def _module_intervals(
    asm_root: Path,
    source_paths: Iterable[Path] | None = None,
    defines: Mapping[str, int] | None = None,
) -> list[ModuleInterval]:
    intervals: list[ModuleInterval] = []
    for source in _assembly_sources(asm_root, source_paths):
        annotation = _module_annotation(_read(source, defines))
        if annotation is not None:
            name, start, end = annotation
            intervals.append(
                ModuleInterval(
                    name,
                    start,
                    end,
                    source,
                )
            )
    return intervals


def _owner_of(address: int, intervals: Iterable[ModuleInterval]) -> ModuleInterval | None:
    return next(
        (item for item in intervals if item.start <= address < item.end), None
    )


def duplicate_definitions(
    declarations: Iterable[Declaration],
    labels: dict[str, list[LabelDefinition]],
) -> list[str]:
    """Return one problem per name that is defined more than once.

    A label and an address-valued ``equ`` are both definitions in the single
    assembly the gate builds, so a name used by either form twice is a duplicate
    however the two sites differ.  ``@external`` is excluded: it is a declaration
    that the name is defined elsewhere, and every consumer of a shared routine
    legitimately repeats it.
    """

    sites: dict[str, list[tuple[Path, int, str]]] = {}
    for definition in (item for items in labels.values() for item in items):
        sites.setdefault(definition.name, []).append(
            (definition.source, definition.line, "label")
        )
    for declaration in declarations:
        if declaration.kind == "equ":
            sites.setdefault(declaration.name, []).append(
                (declaration.source, declaration.line, "equ")
            )

    problems: list[str] = []
    for name, places in sorted(sites.items()):
        if len(places) < 2:
            continue
        rendered = ", ".join(
            f"{source.as_posix()}:{line} ({kind})"
            for source, line, kind in sorted(places, key=lambda p: (p[0].as_posix(), p[1]))
        )
        problems.append(
            f"{name} is defined {len(places)} times: {rendered}"
            " -- project symbols must remain unambiguous across authoritative"
            " modules; rename all but one definition"
        )
    return problems


def check_symbol_consistency(
    asm_root: Path,
    source_paths: Iterable[Path] | None = None,
    defines: Mapping[str, int] | None = None,
) -> list[str]:
    """Return one problem description per naming inconsistency, in stable order."""

    selected_sources = (
        None if source_paths is None else tuple(source_paths)
    )
    declarations, labels = collect_declarations(asm_root, selected_sources, defines)
    globals_by_source = collect_global_names(asm_root, selected_sources, defines)
    # Duplicate definitions come first: they break the build outright, whereas
    # everything below is a policy violation in a tree that still assembles.
    problems: list[str] = duplicate_definitions(declarations, labels)
    owning_modules = _module_intervals(asm_root, selected_sources, defines)

    by_address: dict[int, dict[str, list[Declaration]]] = {}
    by_name: dict[str, dict[int, list[Declaration]]] = {}
    for declaration in declarations:
        by_address.setdefault(declaration.address, {}).setdefault(
            declaration.name, []
        ).append(declaration)
        by_name.setdefault(declaration.name, {}).setdefault(
            declaration.address, []
        ).append(declaration)

    labels_by_source: dict[Path, set[str]] = {}
    for name, definitions in labels.items():
        for definition in definitions:
            labels_by_source.setdefault(definition.source, set()).add(name)

    for address, names in sorted(by_address.items()):
        owner = _owner_of(address, owning_modules)
        if owner is None:
            # Nothing authored owns these bytes yet, so no name is canonical and
            # a reader-supplied name is not yet a contradiction.
            continue
        defined_by_owner = labels_by_source.get(owner.source, set())
        foreign: dict[str, list[Declaration]] = {}
        for name, group in names.items():
            if name in defined_by_owner:
                continue
            # A name declared inside the owning module itself is a deliberate
            # local alias, not a competing story from elsewhere.
            elsewhere = [item for item in group if item.source != owner.source]
            if elsewhere:
                foreign[name] = elsewhere
        if not foreign:
            continue
        # Label addresses are only known after assembly, so the canonical name
        # can be quoted only when some other module already uses it.
        canonical = sorted(set(names) & defined_by_owner)
        expected = (
            f"is named {', '.join(canonical)} by"
            if canonical
            else "is owned by"
        )
        rendered = [
            f"{name} ("
            + ", ".join(f"{item.source.as_posix()}:{item.line}" for item in group)
            + ")"
            for name, group in sorted(foreign.items())
        ]
        problems.append(
            f"${address:06X} {expected} module {owner.module} "
            f"({owner.source.as_posix()}), but declared elsewhere as "
            + "; ".join(rendered)
            + " -- use a label the owning module defines, or record a deliberate "
            "alias as an adjacent label there"
        )

    for name, addresses in sorted(by_name.items()):
        if len(addresses) < 2:
            continue
        rendered = []
        for address in sorted(addresses):
            where = ", ".join(
                f"{item.source.as_posix()}:{item.line}" for item in addresses[address]
            )
            rendered.append(f"${address:06X} ({where})")
        problems.append(
            f"{name} is declared at {len(addresses)} different addresses: "
            + "; ".join(rendered)
        )

    definitions_by_name = {
        name: [item for item in items if item.module is not None]
        for name, items in labels.items()
    }
    module_ranges = {item.module: item for item in owning_modules}
    checked_exports: set[tuple[str, Path]] = set()

    for declaration in sorted(
        declarations, key=lambda item: (item.name, item.source.as_posix(), item.line)
    ):
        owners = definitions_by_name.get(declaration.name, [])
        if len(owners) != 1:
            continue
        owner = owners[0]
        assert owner.module is not None
        interval = module_ranges.get(owner.module)
        if interval is None:
            continue
        if not interval.start <= declaration.address < interval.end:
            problems.append(
                f"{declaration.source.as_posix()}:{declaration.line}: "
                f"{declaration.kind} {declaration.name} = ${declaration.address:06X} "
                f"lies outside module {owner.module} "
                f"(${interval.start:06X}..${interval.end:06X}) which defines that "
                f"label at {owner.source.as_posix()}:{owner.line}"
            )
        export_key = (declaration.name, owner.source)
        if (
            declaration.kind == "@external"
            and declaration.source != owner.source
            and owner.source.suffix.lower() == ".s"
            and declaration.name
            not in globals_by_source.get(owner.source, set())
            and export_key not in checked_exports
        ):
            checked_exports.add(export_key)
            problems.append(
                f"{owner.source.as_posix()}:{owner.line}: "
                f"{declaration.name} is referenced across modules but its GNU "
                f"owner does not declare `.global {declaration.name}` -- export "
                "the owning label so the linked ELF remains the symbol authority"
            )

    return problems


def describe_symbol_problems(problems: Iterable[str]) -> str | None:
    """Render a report, or return None when every declaration is consistent."""

    listed = list(problems)
    if not listed:
        return None
    heading = f"{len(listed)} symbol naming inconsistency(ies):"
    return "\n".join([heading, *(f"  {item}" for item in listed)])


# ---------------------------------------------------------------------------
# Literal address references
#
# `symbol-check` compares the names modules declare.  It cannot see a module
# that never uses the name at all: `movea.l #0x5818C, a0` assembles to the same
# bytes as `movea.l #SineCycleLong, a0`, so a literal silently bypasses the
# one-address/one-name rule.  This pass looks for literals that name an address
# the project already owns.  It only inspects operand forms that are
# unambiguously pointers; a 16.16 constant such as `#0x30000` is data even when
# a symbol happens to sit at that address.
# ---------------------------------------------------------------------------

_BLOCK_COMMENT_RE = re.compile(r"/\*.*?\*/", re.DOTALL)
_ROM_POINTER_RES = (
    # An address loaded into an address register.
    re.compile(r"\b(?:movea\.l|lea|pea)\s+#?(0x[0-9A-Fa-f]+)(?:\.[wl])?\s*(?:,|$)"),
    # An absolute branch or call target.
    re.compile(r"\b(?:jsr|jmp|bsr|bra)(?:\.[wl])?\s+(0x[0-9A-Fa-f]+)\.[wl]\b"),
)
_RAM_ABSOLUTE_RE = re.compile(r"(?<![\w#])(0xFFFF[0-9A-Fa-f]{4})\.[wl]\b")
_RAM_EQUATE_RE = re.compile(
    r"^\s*\.equ\s+(?P<name>[A-Za-z_]\w*)\s*,\s*(?P<value>-?0x[0-9A-Fa-f]+)\b"
)
_LOCAL_RAM_ALIAS_RE = re.compile(
    r"^\s*\.equ\s+(?P<name>[A-Za-z_]\w*)\s*,\s*(?P<value>0xFFFF[0-9A-Fa-f]{4})\s*(?:/\*.*)?$"
)
_MAP_SYMBOL_RE = re.compile(r"^\s+0x0*(?P<address>[0-9a-fA-F]{1,16})\s+(?P<name>[A-Za-z_]\w*)\s*$")
# A line carrying this marker was reviewed and deliberately uses the literal; the
# marker's comment must say which view of the storage the site relies on.
NUMERIC_SITE_MARKER = "@numeric"
_ROM_LIMIT = 0x100000
_RAM_BASE = 0xFFFF0000


@dataclass(frozen=True)
class LiteralReference:
    source: Path
    line: int
    address: int
    name: str
    text: str
    kind: str  # "rom", "ram" or "ram-alias"
    aliases: tuple[str, ...] = ()


def load_map_symbols(map_path: Path) -> dict[int, str]:
    """Return the first project symbol at each ROM address from a linker map.

    Only symbols the linker lists as a bare ``address  name`` pair are global
    labels, which is exactly the vocabulary a cross-module reference can use.
    """

    symbols: dict[int, str] = {}
    for line in map_path.read_text(encoding="utf-8", errors="replace").splitlines():
        match = _MAP_SYMBOL_RE.match(line)
        if match is None:
            continue
        address = int(match.group("address"), 16)
        if 0 <= address < _ROM_LIMIT:
            symbols.setdefault(address, match.group("name"))
    return symbols


def load_elf_symbols(elf: Path, nm: str = "m68k-elf-nm") -> dict[int, str]:
    """ROM labels, local ones included, from the exact build's ELF (empty when ``nm`` is missing).

    The linked map lists only globals, so a literal pointer to a module's own table is invisible
    to it.  When several labels share an address, a name that is not an ``Anchor`` alias wins.
    """

    import shutil
    import subprocess

    if shutil.which(nm) is None or not elf.exists():
        return {}
    text = subprocess.run([nm, "-n", str(elf)], capture_output=True, text=True, check=False).stdout
    symbols: dict[int, str] = {}
    for line in text.splitlines():
        parts = line.split()
        if len(parts) != 3 or parts[1] not in ("t", "T", "d", "D", "r", "R"):
            continue
        address = int(parts[0], 16)
        if 0 <= address < _ROM_LIMIT and (address not in symbols or ("Anchor" in symbols[address] and "Anchor" not in parts[2])):
            symbols[address] = parts[2]
    return symbols


def load_ram_symbols(game_ram_path: Path) -> dict[int, str]:
    """Return absolute work-RAM names defined by ``game_ram.inc``.

    Negative short values are the absolute-short form of ``$FFFF8000+``.  Small
    or positive values are field offsets and selector constants, not addresses.
    """

    return {
        address: names[0]
        for address, names in load_ram_aliases(game_ram_path).items()
    }


def load_ram_aliases(game_ram_path: Path) -> dict[int, list[str]]:
    """Return every ``game_ram.inc`` name at each absolute work-RAM address.

    Several names at one address are different views of reused storage, so a
    reviewer must pick the view the instruction actually uses.
    """

    aliases: dict[int, list[str]] = {}
    for line in game_ram_path.read_text(encoding="utf-8").splitlines():
        match = _RAM_EQUATE_RE.match(line)
        if match is None:
            continue
        value = int(match.group("value"), 16)
        if value >= 0:
            continue
        aliases.setdefault(_RAM_BASE | (value & 0xFFFF), []).append(match.group("name"))
    return aliases


def load_numeric_addresses(path: Path) -> dict[int, str]:
    """Return addresses a reviewer deliberately keeps numeric, with the reason."""

    if not path.exists():
        return {}
    data = tomllib.loads(path.read_text(encoding="utf-8"))
    allowed: dict[int, str] = {}
    for entry in data.get("address", []):
        allowed[int(entry["value"], 16)] = str(entry["reason"])
    return allowed


def _code_without_comments(text: str) -> list[tuple[int, str]]:
    """Return source lines with block comments blanked, preserving line numbers."""

    blanked = _BLOCK_COMMENT_RE.sub(lambda m: "\n" * m.group(0).count("\n"), text)
    return [(number, line) for number, line in enumerate(blanked.splitlines(), 1)]


def find_literal_references(
    source_paths: Iterable[Path],
    rom_symbols: dict[int, str],
    ram_symbols: dict[int, str],
    numeric_addresses: dict[int, str] | None = None,
    ram_aliases: dict[int, list[str]] | None = None,
    defines: Mapping[str, int] | None = None,
) -> list[LiteralReference]:
    """Report literal pointers that duplicate a name the project already owns."""

    allowed = numeric_addresses or {}
    found: list[LiteralReference] = []
    for source in sorted(set(source_paths), key=lambda path: path.as_posix()):
        if source.suffix.lower() != ".s":
            continue
        text = _read(source, defines)
        reviewed = {
            number
            for number, raw in enumerate(text.splitlines(), 1)
            if NUMERIC_SITE_MARKER in raw
        }
        for number, line in _code_without_comments(text):
            if number in reviewed:
                continue
            code = line.split(";", 1)[0]
            for pattern in _ROM_POINTER_RES:
                for match in pattern.finditer(code):
                    address = int(match.group(1), 16)
                    if address < 0x1000 or address in allowed:
                        continue
                    name = rom_symbols.get(address)
                    if name is not None:
                        found.append(LiteralReference(source, number, address, name, line.strip(), "rom"))
            for match in _RAM_ABSOLUTE_RE.finditer(code):
                address = int(match.group(1), 16)
                name = ram_symbols.get(address)
                if name is not None and address not in allowed:
                    found.append(LiteralReference(source, number, address, name, line.strip(), "ram", _alternatives(ram_aliases, address, name)))
            alias = _LOCAL_RAM_ALIAS_RE.match(code)
            if alias is not None:
                address = int(alias.group("value"), 16)
                name = ram_symbols.get(address)
                if name is not None and address not in allowed and name != alias.group("name"):
                    found.append(LiteralReference(source, number, address, name, line.strip(), "ram-alias", _alternatives(ram_aliases, address, name)))
    return found


def _alternatives(
    ram_aliases: dict[int, list[str]] | None, address: int, chosen: str
) -> tuple[str, ...]:
    return tuple(n for n in (ram_aliases or {}).get(address, []) if n != chosen)


def describe_literal_references(references: Iterable[LiteralReference]) -> str | None:
    """Group references by owning name so one fix covers every site."""

    grouped: dict[tuple[int, str], list[LiteralReference]] = {}
    for item in references:
        grouped.setdefault((item.address, item.name), []).append(item)
    if not grouped:
        return None
    lines = [f"{sum(len(v) for v in grouped.values())} literal address reference(s) "
             f"to {len(grouped)} owned symbol(s):"]
    for (address, name), items in sorted(grouped.items(), key=lambda kv: (-len(kv[1]), kv[0][0])):
        sites = ", ".join(f"{i.source.as_posix()}:{i.line}" for i in items[:4])
        more = f" (+{len(items) - 4} more)" if len(items) > 4 else ""
        also = f" (other views: {', '.join(items[0].aliases)})" if items[0].aliases else ""
        lines.append(f"  ${address:06X} -> {name}{also}: {len(items)} site(s): {sites}{more}")
    return "\n".join(lines)
