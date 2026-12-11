"""Pinned GNU m68k assemble/link/objcopy support for matching ROM modules."""

from __future__ import annotations

from dataclasses import dataclass
from pathlib import Path
import os
import re
import shlex
import shutil
import struct
import subprocess

from .manifest import Segment
from .modules import (
    ModuleDescription,
    ModuleError,
    parse_module_source,
)
from .text_script import CONTROL_ARGUMENT_WORDS


class GnuToolchainError(ValueError):
    """Raised when the GNU toolchain cannot produce the requested ROM bytes."""


def find_executable(command: str) -> Path | None:
    """Resolve a command or explicit path, including extensionless Windows paths."""
    found = shutil.which(command)
    # Python 3.11 does not apply PATHEXT to commands with a directory component.
    if found is None and os.name == "nt" and not command.lower().endswith(".exe"):
        found = shutil.which(command + ".exe")
    return None if found is None else Path(found).resolve()


@dataclass(frozen=True)
class GnuTools:
    """GNU m68k programs discovered by prefix or SGDK installation."""

    gcc: Path
    ld: Path
    objcopy: Path

    @classmethod
    def from_prefix(cls, prefix: str) -> "GnuTools":
        """Find prefixed executables on PATH, or through a path prefix."""
        names = tuple(prefix + name for name in ("gcc", "ld", "objcopy"))
        found = tuple(find_executable(name) for name in names)
        missing = [name for name, path in zip(names, found) if path is None]
        if missing:
            raise GnuToolchainError(
                "GNU m68k toolchain is incomplete; missing: " + ", ".join(missing)
            )
        return cls(*(path for path in found if path is not None))

    @classmethod
    def from_sgdk(cls, root: Path) -> "GnuTools":
        suffix = ".exe" if (root / "bin" / "gcc.exe").is_file() else ""
        tools = cls(
            root / "bin" / f"gcc{suffix}",
            root / "bin" / f"ld{suffix}",
            root / "bin" / f"objcopy{suffix}",
        )
        missing = [
            path for path in (tools.gcc, tools.ld, tools.objcopy) if not path.is_file()
        ]
        if missing:
            rendered = ", ".join(str(path) for path in missing)
            raise GnuToolchainError(
                f"SGDK GNU toolchain is incomplete; missing: {rendered}"
            )
        return tools


@dataclass(frozen=True)
class GnuModuleResult:
    object_path: Path
    elf_path: Path
    map_path: Path
    binary_path: Path
    data: bytes


@dataclass(frozen=True)
class GnuSectionPlacement:
    """One ELF input section's runtime VMA and physical ROM LMA."""

    section: str
    vma: int
    lma: int
    size: int
    overlay: bool = False


@dataclass(frozen=True)
class GnuLmaSymbol:
    """A symbol derived from an ELF section's load address (LMA)."""

    name: str
    section: str
    target: str | None = None


@dataclass(frozen=True)
class GnuZ80BankBytes:
    """Four packed Z80 32 KiB bank-window bytes derived from a ROM symbol."""

    prefix: str
    symbol: str
    end_symbol: str | None = None


@dataclass(frozen=True)
class GnuModuleSpec:
    source: Path
    section: str
    start: int
    size: int
    externals: tuple[tuple[str, int], ...] = ()
    placements: tuple[GnuSectionPlacement, ...] = ()
    lma_symbols: tuple[GnuLmaSymbol, ...] = ()
    z80_bank_bytes: tuple[GnuZ80BankBytes, ...] = ()


@dataclass(frozen=True)
class GnuBridgeOwnership:
    """Manifest ownership for one physical slice supplied by a binary bridge."""

    bridge_section: str
    start: int
    end: int
    segment_name: str
    kind: str
    source: str

    @property
    def size(self) -> int:
        return self.end - self.start


_ROM_SECTION_RE = re.compile(
    r"^\s*\.section\s+(?P<section>\.rom\.[A-Za-z0-9_.]+)\s*(?:,|$)",
    re.MULTILINE,
)
_GNU_SECTION_PLACEMENT_RE = re.compile(
    r"^\s*/\*\s*@gnu_section\s+"
    r"(?P<section>\.rom\.[A-Za-z0-9_.]+)\s+"
    r"VMA=(?P<vma>0x[0-9A-Fa-f]+)\s+"
    r"LMA=(?P<lma>0x[0-9A-Fa-f]+)\s+"
    r"SIZE=(?P<size>0x[0-9A-Fa-f]+)"
    r"(?P<overlay>\s+OVERLAY)?\s*\*/\s*$",
    re.MULTILINE,
)
_GNU_LMA_SYMBOL_RE = re.compile(
    r"^\s*/\*\s*@gnu_lma_symbol\s+"
    r"(?P<name>[A-Za-z_][A-Za-z0-9_]*)\s+"
    r"(?P<section>\.rom\.[A-Za-z0-9_.]+)"
    r"(?:\s+TARGET=(?P<target>[A-Za-z_][A-Za-z0-9_]*))?\s*\*/\s*$",
    re.MULTILINE,
)
_GNU_Z80_BANK_BYTES_RE = re.compile(
    r"^\s*/\*\s*@gnu_z80_bank_bytes\s+"
    r"(?P<prefix>[A-Za-z_][A-Za-z0-9_]*)\s+"
    r"(?P<symbol>[A-Za-z_][A-Za-z0-9_]*)"
    r"(?:\s+END=(?P<end>[A-Za-z_][A-Za-z0-9_]*))?\s*\*/\s*$",
    re.MULTILINE,
)
_TEXT_SCRIPT_CALLBACK_SYMBOLS = {
    0x0000C726: "TextPlane_ClearRowsEA00_ED80",
    0x0000C8A0: "TextPlane_ClearRowsEA00_EA80",
}
_GENESIS_CHECKSUM_OFFSET = 0x018E
_GENESIS_ROM_END_OFFSET = 0x01A4
_GENESIS_CHECKSUM_START = 0x0200
_RESOURCE_ABSOLUTE_EQU_RE = re.compile(
    r"^\s*(?P<name>[A-Za-z_][A-Za-z0-9_]*):?\s+equ\s+"
    r"\$(?P<address>[0-9A-Fa-f]+)\s*(?:;.*)?$",
    re.I | re.MULTILINE,
)
_RESOURCE_GNU_SECTION_PLACEMENT_RE = re.compile(
    r"^\s*;\s*@gnu_section\s+\S+\s+"
    r"VMA=\$(?P<vma>[0-9A-Fa-f]+)\s+"
    r"LMA=\$(?P<lma>[0-9A-Fa-f]+)\s+"
    r"SIZE=\$(?P<size>[0-9A-Fa-f]+)"
    r"(?:\s+OVERLAY)?\s*$",
    re.I | re.MULTILINE,
)
_RESOURCE_BINARY_INCLUDE_RE = re.compile(
    r'^\s*binclude\s+"(?P<path>[^"]+)"'
    r"(?:\s*,\s*(?P<offset>\$[0-9A-Fa-f]+|[0-9]+)"
    r"(?:\s*,\s*(?P<count>\$[0-9A-Fa-f]+|[0-9]+))?)?\s*$",
    re.I,
)
_RESOURCE_NONEMITTING_LINE_RE = re.compile(
    r"^\s*(?:phase\s+\$[0-9A-Fa-f]+|dephase|padding\s+off)\s*$",
    re.I,
)
_RESOURCE_NUMERIC_DATA_RE = re.compile(
    r"^\s*dc\.(?P<size>[bwl])\s+(?P<values>.+?)\s*$",
    re.I,
)
_RESOURCE_NUMERIC_EQU_RE = re.compile(
    r"^\s*(?:[A-Za-z_][A-Za-z0-9_]*\s+)?equ\s+"
    r"(?:\$[0-9A-Fa-f]+|[0-9]+)\s*$",
    re.I,
)
_RESOURCE_REPEAT_RE = re.compile(
    r"^\s*rept\s+(?P<count>\$[0-9A-Fa-f]+|[0-9]+)\s*$",
    re.I,
)
_RESOURCE_REPEAT_END_RE = re.compile(r"^\s*(?:endm|endr)\s*$", re.I)
_RESOURCE_LEADING_LABEL_RE = re.compile(
    r"^\s*(?P<name>[A-Za-z_][A-Za-z0-9_]*):\s*(?P<body>.*)$"
)


def discover_fixed_address_symbols(
    source_text: str,
    description: ModuleDescription,
) -> tuple[tuple[str, int], ...]:
    """Return resource-descriptor equates naming addresses outside their module."""

    lma_alias_ranges = tuple(
        (
            int(match.group("lma"), 16),
            int(match.group("lma"), 16) + int(match.group("size"), 16),
        )
        for match in _RESOURCE_GNU_SECTION_PLACEMENT_RE.finditer(source_text)
        if int(match.group("vma"), 16) != int(match.group("lma"), 16)
    )
    symbols: dict[str, int] = {}
    for match in _RESOURCE_ABSOLUTE_EQU_RE.finditer(source_text):
        address = int(match.group("address"), 16)
        outside_module = not description.start <= address < description.end
        aliases_alternate_lma = any(
            start <= address < end for start, end in lma_alias_ranges
        )
        if outside_module or aliases_alternate_lma:
            symbols[match.group("name")] = address
    return tuple(sorted(symbols.items()))


def discover_gnu_modules(root: Path) -> tuple[GnuModuleSpec, ...]:
    """Discover accepted GNU sources from their own ownership metadata."""

    discovered: list[GnuModuleSpec] = []
    for source in sorted(root.rglob("*.s")):
        try:
            source_text = source.read_text(encoding="utf-8")
            description = parse_module_source(source_text, source)
        except (ModuleError, OSError) as error:
            raise GnuToolchainError(
                f"cannot discover GNU module {source}: {error}"
            ) from error
        sections = _ROM_SECTION_RE.findall(source_text)
        annotated_placements = tuple(
            GnuSectionPlacement(
                match.group("section"),
                int(match.group("vma"), 16),
                int(match.group("lma"), 16),
                int(match.group("size"), 16),
                match.group("overlay") is not None,
            )
            for match in _GNU_SECTION_PLACEMENT_RE.finditer(source_text)
        )
        if annotated_placements:
            annotated_sections = {
                placement.section for placement in annotated_placements
            }
            if len(annotated_sections) != len(annotated_placements):
                raise GnuToolchainError(
                    f"{source}: @gnu_section names must be unique"
                )
            if set(sections) != annotated_sections:
                raise GnuToolchainError(
                    f"{source}: every .rom section must have one "
                    "@gnu_section placement"
                )
            section = f".rom.{description.name}"
        elif len(sections) == 1:
            section = sections[0]
        else:
            raise GnuToolchainError(
                f"{source}: accepted GNU module must define exactly one .rom "
                "section or annotate every section with @gnu_section"
            )
        lma_symbols = tuple(
            GnuLmaSymbol(
                match.group("name"),
                match.group("section"),
                match.group("target"),
            )
            for match in _GNU_LMA_SYMBOL_RE.finditer(source_text)
        )
        valid_sections = set(sections)
        for lma_sym in lma_symbols:
            if lma_sym.section not in valid_sections:
                raise GnuToolchainError(
                    f"{source}: @gnu_lma_symbol {lma_sym.name} references "
                    f"unknown section {lma_sym.section}"
                )
        if len({item.name for item in lma_symbols}) != len(lma_symbols):
            raise GnuToolchainError(f"{source}: @gnu_lma_symbol names must be unique")
        z80_bank_bytes = tuple(
            GnuZ80BankBytes(
                match.group("prefix"),
                match.group("symbol"),
                match.group("end"),
            )
            for match in _GNU_Z80_BANK_BYTES_RE.finditer(source_text)
        )
        if len({item.prefix for item in z80_bank_bytes}) != len(z80_bank_bytes):
            raise GnuToolchainError(
                f"{source}: @gnu_z80_bank_bytes prefixes must be unique"
            )
        discovered.append(
            GnuModuleSpec(
                source,
                section,
                description.start,
                description.end - description.start,
                description.externals,
                annotated_placements,
                lma_symbols,
                z80_bank_bytes,
            )
        )
    ordered = tuple(sorted(discovered, key=lambda item: item.start))
    _group_linker_script(ordered)
    return ordered


def _parse_resource_integer(value: str | None, default: int) -> int:
    if value is None:
        return default
    return int(value[1:], 16) if value.startswith("$") else int(value, 10)


def _render_numeric_data(code: str) -> tuple[str, int] | None:
    match = _RESOURCE_NUMERIC_DATA_RE.match(code)
    if match is None:
        return None
    width = {"b": 1, "w": 2, "l": 4}[match.group("size").lower()]
    mask = (1 << (width * 8)) - 1
    minimum = -(1 << (width * 8 - 1))
    values: list[int] = []
    for token in match.group("values").split(","):
        token = token.strip()
        try:
            value = _parse_resource_integer(token, 0)
        except ValueError:
            return None
        if not minimum <= value <= mask:
            return None
        values.append(value & mask)
    if not values:
        return None
    directive = {1: ".byte", 2: ".2byte", 4: ".4byte"}[width]
    digits = width * 2
    rendered = (
        f"    {directive} "
        + ",".join(f"0x{value:0{digits}X}" for value in values)
    )
    return rendered, width * len(values)


def _render_relocatable_binary_include(
    *,
    description: ModuleDescription,
    binary: Path,
    offset: int,
    count: int,
    equ_by_address: dict[int, str],
) -> tuple[list[str], set[str]] | None:
    """Emit symbolic `.4byte` relocations for generated binaries that embed ROM pointers."""

    if offset != 0:
        return None
    if description.name == "banner_messages" and binary.name == "banner_messages.bin":
        from .resource_pipeline import (
            BANNER_END,
            BANNER_GLYPH_LIST_END,
            BANNER_GLYPH_POINTERS,
            BANNER_MESSAGE_LIST_END,
            BANNER_START,
        )

        expected_size = BANNER_END - BANNER_START
        if count != expected_size or description.start != BANNER_START:
            raise GnuToolchainError(
                f"{binary}: unexpected banner_messages span "
                f"0x{description.start:06X}+0x{count:X}"
            )
        data = binary.read_bytes()
        glyph_end = BANNER_GLYPH_LIST_END - BANNER_START
        msg_end = BANNER_MESSAGE_LIST_END - BANNER_START
        lines: list[str] = []
        externs: set[str] = set()
        for cursor in range(0, glyph_end, 4):
            pointer = struct.unpack_from(">I", data, cursor)[0]
            if pointer == 0xFFFFFFFF:
                lines.append("    .4byte 0xFFFFFFFF")
                continue
            glyph_name = BANNER_GLYPH_POINTERS.get(pointer)
            if glyph_name is None:
                raise GnuToolchainError(
                    f"{binary}+0x{cursor:X}: unknown shared glyph pointer 0x{pointer:08X}"
                )
            externs.add(glyph_name)
            lines.append(f"    .4byte {glyph_name}")
        for cursor in range(glyph_end, msg_end, 4):
            pointer = struct.unpack_from(">I", data, cursor)[0]
            if pointer in (0x00000000, 0xFFFFFFFF):
                lines.append(f"    .4byte 0x{pointer:08X}")
                continue
            if not BANNER_MESSAGE_LIST_END <= pointer < BANNER_END:
                raise GnuToolchainError(
                    f"{binary}+0x{cursor:X}: banner record pointer 0x{pointer:08X} "
                    "lies outside banner_message_records"
                )
            target = equ_by_address.get(pointer)
            if target is None:
                target = f".Lsec_start + 0x{pointer - description.start:X}"
            lines.append(f"    .4byte {target}")
        lines.append(
            f'    .incbin "{binary.as_posix()}",0x{msg_end:X},0x{count - msg_end:X}'
        )
        return lines, externs

    if (
        description.name in {"english_text_script_records", "text_scripts_japanese"}
        and binary.name in {"english.bin", "japanese.bin"}
    ):
        data = binary.read_bytes()
        if count % 2 != 0 or count > len(data):
            raise GnuToolchainError(
                f"{binary}: text script binary size 0x{count:X} must be even"
            )
        lines = []
        externs = set()
        cursor = 0
        run_start = 0
        while cursor < count:
            word = struct.unpack_from(">H", data, cursor)[0]
            arg_words = CONTROL_ARGUMENT_WORDS.get(word, 0)
            if word == 0xFFFC:
                if cursor + 6 > count:
                    raise GnuToolchainError(
                        f"{binary}+0x{cursor:X}: truncated 0xFFFC callback command"
                    )
                pointer = struct.unpack_from(">I", data, cursor + 2)[0]
                callback = _TEXT_SCRIPT_CALLBACK_SYMBOLS.get(pointer)
                if callback is None:
                    raise GnuToolchainError(
                        f"{binary}+0x{cursor + 2:X}: unmapped text callback "
                        f"pointer 0x{pointer:08X}"
                    )
                prefix_end = cursor + 2
                if prefix_end > run_start:
                    lines.append(
                        f'    .incbin "{binary.as_posix()}",'
                        f"0x{run_start:X},0x{prefix_end - run_start:X}"
                    )
                externs.add(callback)
                lines.append(f"    .4byte {callback}")
                cursor += 6
                run_start = cursor
                continue
            cursor += 2 + arg_words * 2
        if cursor != count:
            raise GnuToolchainError(
                f"{binary}: text script stream ended at 0x{cursor:X}; expected 0x{count:X}"
            )
        if count > run_start:
            lines.append(
                f'    .incbin "{binary.as_posix()}",'
                f"0x{run_start:X},0x{count - run_start:X}"
            )
        return lines, externs

    return None


def discover_direct_binary_modules(
    *,
    root: Path,
    repository: Path,
    output_dir: Path,
) -> tuple[GnuModuleSpec, ...]:
    """Create disposable ELF wrappers for pure modules made only of binary inputs.

    The checked-in developer formats and their generated binaries remain the
    source of truth. No cosmetic resource ``.s`` file is promoted into ``asm``.
    Bounded literal ``dc.b/w/l`` layout values and simple numeric ``rept``
    padding are also accepted. Modules containing expressions, general macros,
    or CPU code are left for a typed source adapter instead of being guessed.

    Inline labels and in-range address ``equ`` symbols are exported as
    section-relative ELF globals so cross-module references resolve through
    real relocations instead of fixed-address ``PROVIDE`` fallbacks.
    """

    repository = repository.resolve()
    output_dir = output_dir.resolve()
    output_dir.mkdir(parents=True, exist_ok=True)
    discovered: list[GnuModuleSpec] = []
    for source in sorted(root.rglob("*.asm")):
        if source.with_suffix(".s").is_file():
            continue
        try:
            text = source.read_text(encoding="utf-8")
            if "; @module " not in text:
                continue
            description = parse_module_source(text, source)
        except (ModuleError, OSError) as error:
            raise GnuToolchainError(
                f"cannot discover direct binary module {source}: {error}"
            ) from error
        if any(
            region.kind in {"m68k_code", "z80_code"}
            for region in description.regions
        ):
            continue

        rendered_inputs: list[str] = []
        rendered_equs: list[str] = []
        exported_symbols: dict[str, int] = {}
        equ_by_address: dict[int, str] = {}
        extern_symbols: set[str] = set()
        emitted_size = 0
        binary_input_count = 0
        eligible = True
        repeat_count: int | None = None
        repeat_lines: list[str] = []
        repeat_unit_size = 0
        for line in text.splitlines():
            code = line.split(";", 1)[0].strip()
            if not code:
                continue
            abs_equ = _RESOURCE_ABSOLUTE_EQU_RE.match(code)
            if abs_equ is not None:
                sym_name = abs_equ.group("name")
                address = int(abs_equ.group("address"), 16)
                if description.start <= address <= description.end:
                    rel_offset = address - description.start
                    previous = exported_symbols.get(sym_name)
                    if previous is not None and previous != rel_offset:
                        raise GnuToolchainError(
                            f"{source}: conflicting offset for symbol {sym_name}"
                        )
                    if previous is None:
                        exported_symbols[sym_name] = rel_offset
                        equ_by_address.setdefault(address, sym_name)
                        rendered_equs.append(f"    .global {sym_name}")
                        rendered_equs.append(
                            f"    .set {sym_name}, .Lsec_start + 0x{rel_offset:X}"
                        )
                continue
            label = _RESOURCE_LEADING_LABEL_RE.match(code)
            if label is not None:
                if repeat_count is not None:
                    eligible = False
                    break
                sym_name = label.group("name")
                previous = exported_symbols.get(sym_name)
                if previous is not None and previous != emitted_size:
                    raise GnuToolchainError(
                        f"{source}: conflicting offset for label {sym_name}"
                    )
                if previous is None:
                    exported_symbols[sym_name] = emitted_size
                    rendered_inputs.append(f"    .global {sym_name}")
                    rendered_inputs.append(f"{sym_name}:")
                code = label.group("body").strip()
                if not code:
                    continue
            if _RESOURCE_NONEMITTING_LINE_RE.match(code):
                continue
            if _RESOURCE_NUMERIC_EQU_RE.match(code):
                continue
            repeat = _RESOURCE_REPEAT_RE.match(code)
            if repeat is not None:
                if repeat_count is not None:
                    eligible = False
                    break
                repeat_count = _parse_resource_integer(repeat.group("count"), 0)
                if repeat_count <= 0:
                    eligible = False
                    break
                repeat_lines = []
                repeat_unit_size = 0
                continue
            if _RESOURCE_REPEAT_END_RE.match(code):
                if repeat_count is None or not repeat_lines:
                    eligible = False
                    break
                rendered_inputs.extend(
                    (
                        f"    .rept {repeat_count}",
                        *repeat_lines,
                        "    .endr",
                    )
                )
                emitted_size += repeat_count * repeat_unit_size
                repeat_count = None
                repeat_lines = []
                repeat_unit_size = 0
                continue
            include = _RESOURCE_BINARY_INCLUDE_RE.match(code)
            if include is not None:
                if repeat_count is not None:
                    eligible = False
                    break
                binary = (source.parent / include.group("path")).resolve()
                try:
                    binary.relative_to(repository)
                except ValueError as error:
                    raise GnuToolchainError(
                        f"{source}: binary input escapes repository: {binary}"
                    ) from error
                if not binary.is_file():
                    raise GnuToolchainError(
                        f"{source}: generated binary input does not exist: {binary}"
                    )
                offset = _parse_resource_integer(include.group("offset"), 0)
                available = binary.stat().st_size
                count = _parse_resource_integer(
                    include.group("count"),
                    available - offset,
                )
                if offset < 0 or count <= 0 or offset + count > available:
                    raise GnuToolchainError(
                        f"{source}: binary input slice {binary} +0x{offset:X} "
                        f"size 0x{count:X} exceeds 0x{available:X} bytes"
                    )
                relocatable_include = _render_relocatable_binary_include(
                    description=description,
                    binary=binary,
                    offset=offset,
                    count=count,
                    equ_by_address=equ_by_address,
                )
                if relocatable_include is not None:
                    reloc_lines, reloc_externs = relocatable_include
                    rendered_inputs.extend(reloc_lines)
                    extern_symbols.update(reloc_externs)
                else:
                    rendered_inputs.append(
                        f'    .incbin "{binary.as_posix()}",'
                        f"0x{offset:X},0x{count:X}"
                    )
                emitted_size += count
                binary_input_count += 1
                continue
            numeric_data = _render_numeric_data(code)
            if numeric_data is not None:
                rendered, data_size = numeric_data
                if repeat_count is None:
                    rendered_inputs.append(rendered)
                    emitted_size += data_size
                else:
                    repeat_lines.append(rendered)
                    repeat_unit_size += data_size
                continue
            eligible = False
            break
        if repeat_count is not None:
            eligible = False
        pure_padding = all(
            region.kind == "padding" for region in description.regions
        )
        if not eligible or (not binary_input_count and not pure_padding):
            continue
        size = description.end - description.start
        if emitted_size != size:
            raise GnuToolchainError(
                f"{source}: direct binary inputs emit 0x{emitted_size:X} bytes; "
                f"module owns 0x{size:X}"
            )

        section = f".rom.resource.{description.name}"
        wrapper = output_dir / f"{description.name}.s"
        lines = [
            "/* GENERATED BUILD FILE - DO NOT EDIT. */",
            f"/* Direct developer-resource inputs from {source.as_posix()}. */",
            f'    .section {section},"a",@progbits',
            *(f"    .extern {name}" for name in sorted(extern_symbols)),
            ".Lsec_start:",
            *rendered_inputs,
            *rendered_equs,
        ]
        wrapper.write_text(
            "\n".join(lines) + "\n",
            encoding="ascii",
            newline="\n",
        )
        discovered.append(
            GnuModuleSpec(wrapper, section, description.start, size)
        )
    return tuple(sorted(discovered, key=lambda item: item.start))


def write_binary_input_module(
    *,
    binary: Path,
    section: str,
    start: int,
    size: int,
    output_dir: Path,
    symbols: tuple[str, ...] = (),
) -> GnuModuleSpec:
    """Wrap one separately produced exact binary as a fixed GNU input section."""

    binary = binary.resolve()
    if not binary.is_file():
        raise GnuToolchainError(f"direct binary input does not exist: {binary}")
    actual_size = binary.stat().st_size
    if actual_size != size:
        raise GnuToolchainError(
            f"direct binary input {binary} has 0x{actual_size:X} bytes; "
            f"expected 0x{size:X}"
        )
    output_dir = output_dir.resolve()
    output_dir.mkdir(parents=True, exist_ok=True)
    wrapper = output_dir / f"{binary.stem}.s"
    symbol_lines: list[str] = []
    for name in symbols:
        if not re.fullmatch(r"[A-Za-z_][A-Za-z0-9_]*", name):
            raise GnuToolchainError(f"invalid binary input symbol name {name!r}")
        symbol_lines.append(f"    .global {name}")
        symbol_lines.append(f"{name}:")
    lines = [
        "/* GENERATED BUILD FILE - DO NOT EDIT. */",
        f"/* Direct binary input from {binary.as_posix()}. */",
        f'    .section {section},"a",@progbits',
        *symbol_lines,
        f'    .incbin "{binary.as_posix()}"',
    ]
    wrapper.write_text(
        "\n".join(lines) + "\n",
        encoding="ascii",
        newline="\n",
    )
    spec = GnuModuleSpec(wrapper, section, start, size)
    _validate_spec(spec)
    return spec


def write_binary_bridges(
    *,
    binary: Path,
    occupied: tuple[GnuModuleSpec, ...],
    output_dir: Path,
) -> tuple[GnuModuleSpec, ...]:
    """Generate GNU input sections for gaps around migrated modules."""

    binary = binary.resolve()
    if not binary.is_file():
        raise GnuToolchainError(f"bridge binary does not exist: {binary}")
    binary_size = binary.stat().st_size
    ordered = sorted(occupied, key=lambda item: item.start)
    for spec in ordered:
        _validate_spec(spec)
        if spec.start + spec.size > binary_size:
            raise GnuToolchainError(
                f"{spec.section} ends beyond bridge binary size 0x{binary_size:X}"
            )
    for left, right in zip(ordered, ordered[1:]):
        if left.start + left.size > right.start:
            raise GnuToolchainError(
                f"GNU module sections overlap: {left.section} and {right.section}"
            )

    output_dir = output_dir.resolve()
    output_dir.mkdir(parents=True, exist_ok=True)
    bridges: list[GnuModuleSpec] = []
    cursor = 0
    for spec in (*ordered, None):
        gap_end = spec.start if spec is not None else binary_size
        if cursor < gap_end:
            section = f".rom.bridge_{cursor:06x}_{gap_end:06x}"
            source = output_dir / f"bridge_{cursor:06x}_{gap_end:06x}.s"
            source.write_text(
                "/* GENERATED BUILD FILE - DO NOT EDIT. */\n"
                f'    .section {section},"a",@progbits\n'
                f'    .incbin "{binary.as_posix()}",{cursor},{gap_end - cursor}\n',
                encoding="ascii",
                newline="\n",
            )
            bridges.append(
                GnuModuleSpec(source, section, cursor, gap_end - cursor)
            )
        if spec is not None:
            cursor = spec.start + spec.size
    return tuple(bridges)


def validate_contiguous_rom_coverage(
    specs: tuple[GnuModuleSpec, ...],
    rom_size: int,
) -> None:
    """Require fixed GNU inputs to own every ROM byte exactly once."""

    if rom_size <= 0:
        raise GnuToolchainError("ROM size must be positive")
    ordered = sorted(specs, key=lambda item: item.start)
    cursor = 0
    for spec in ordered:
        _validate_spec(spec)
        if spec.start != cursor:
            relation = "overlap" if spec.start < cursor else "gap"
            raise GnuToolchainError(
                f"GNU ROM coverage has a {relation} at 0x{min(cursor, spec.start):06X}: "
                f"{spec.section} begins at 0x{spec.start:06X}, "
                f"expected 0x{cursor:06X}"
            )
        cursor += spec.size
    if cursor != rom_size:
        raise GnuToolchainError(
            f"GNU ROM coverage ends at 0x{cursor:06X}; "
            f"expected 0x{rom_size:06X}"
        )


def map_binary_bridge_ownership(
    *,
    bridges: tuple[GnuModuleSpec, ...],
    segments: tuple[Segment, ...] | list[Segment],
) -> tuple[GnuBridgeOwnership, ...]:
    """Map every bridged byte to its authoritative manifest owner."""

    ordered_segments = sorted(segments, key=lambda item: item.start)
    ownership: list[GnuBridgeOwnership] = []
    for bridge in sorted(bridges, key=lambda item: item.start):
        _validate_spec(bridge)
        bridge_end = bridge.start + bridge.size
        cursor = bridge.start
        for segment in ordered_segments:
            if segment.end <= bridge.start:
                continue
            if segment.start >= bridge_end:
                break
            start = max(segment.start, bridge.start)
            end = min(segment.end, bridge_end)
            if start != cursor:
                raise GnuToolchainError(
                    f"{bridge.section} has no manifest owner at ROM 0x{cursor:06X}"
                )
            ownership.append(
                GnuBridgeOwnership(
                    bridge.section,
                    start,
                    end,
                    segment.name,
                    segment.kind,
                    segment.source,
                )
            )
            cursor = end
        if cursor != bridge_end:
            raise GnuToolchainError(
                f"{bridge.section} has no manifest owner at ROM 0x{cursor:06X}"
            )
    return tuple(ownership)


def reject_bridge_kinds(
    ownership: tuple[GnuBridgeOwnership, ...],
    forbidden: frozenset[str],
) -> None:
    """Fail when a temporary binary bridge still owns a forbidden region kind."""

    rejected = [item for item in ownership if item.kind in forbidden]
    if not rejected:
        return
    details = ", ".join(
        f"0x{item.start:06X}..0x{item.end:06X} "
        f"{item.kind} {item.source}:{item.segment_name}"
        for item in rejected
    )
    raise GnuToolchainError(
        f"binary bridge contains {len(rejected)} forbidden manifest region(s): "
        f"{details}"
    )


def _run(command: list[str], *, cwd: Path, operation: str) -> None:
    try:
        completed = subprocess.run(
            command,
            cwd=cwd,
            check=False,
            stdout=subprocess.PIPE,
            stderr=subprocess.STDOUT,
            encoding="utf-8",
            errors="replace",
        )
    except OSError as error:
        raise GnuToolchainError(
            f"cannot execute {operation}: {shlex.join(command)}: {error}"
        ) from error
    if completed.returncode != 0:
        diagnostics = (completed.stdout or "").strip()
        suffix = f"\n{diagnostics}" if diagnostics else ""
        raise GnuToolchainError(
            f"{operation} failed with exit code {completed.returncode}: "
            f"{shlex.join(command)}{suffix}"
        )


def _validate_spec(spec: GnuModuleSpec) -> None:
    if not spec.section.startswith(".") or any(
        character.isspace() for character in spec.section
    ):
        raise GnuToolchainError(f"invalid ELF section name {spec.section!r}")
    if spec.start < 0 or spec.size <= 0:
        raise GnuToolchainError(
            "module start must be nonnegative and size must be positive"
        )
    placements = _spec_placements(spec)
    ordered = sorted(placements, key=lambda item: item.lma)
    cursor = spec.start
    for placement in ordered:
        if not placement.section.startswith(".") or any(
            character.isspace() for character in placement.section
        ):
            raise GnuToolchainError(
                f"invalid ELF section name {placement.section!r}"
            )
        if placement.vma < 0 or placement.lma < 0 or placement.size <= 0:
            raise GnuToolchainError(
                "section VMA/LMA must be nonnegative and size must be positive"
            )
        if placement.lma != cursor:
            raise GnuToolchainError(
                f"{spec.section} placement {placement.section} begins at "
                f"LMA 0x{placement.lma:X}; expected 0x{cursor:X}"
            )
        cursor += placement.size
    if cursor != spec.start + spec.size:
        raise GnuToolchainError(
            f"{spec.section} placements end at LMA 0x{cursor:X}; expected "
            f"0x{spec.start + spec.size:X}"
        )


def _spec_placements(spec: GnuModuleSpec) -> tuple[GnuSectionPlacement, ...]:
    if spec.placements:
        return spec.placements
    return (
        GnuSectionPlacement(spec.section, spec.start, spec.start, spec.size),
    )


def _linker_script(section: str, start: int, size: int) -> str:
    return _group_linker_script(
        (GnuModuleSpec(Path("<module>"), section, start, size),)
    )


def _render_pad_section(index: int, lma_expr: str, size: int) -> tuple[str, list[str]]:
    if size <= 0 or size % 2 != 0:
        raise GnuToolchainError(
            f"relocatable section padding must be a positive even byte count; got {size}"
        )
    sec_name = f".rom.reloc_pad_{index:03d}"
    if size == 2:
        body = ["    SHORT(0xFFFF);"]
    else:
        body = [
            "    FILL(0xFFFF);",
            "    SHORT(0xFFFF);",
            f"    . = 0x{size - 2:X};",
            "    SHORT(0xFFFF);",
        ]
    return sec_name, [
        f"  {sec_name} {lma_expr} :",
        "  {",
        *body,
        "  }",
    ]


# CachedSpritePiece sources go directly from ROM to VRAM in a single VDP DMA.
_CACHED_SPRITE_TILE_BANKS = {
    ".rom.resource.stage14_linked_player_sprite_tile_resources",
    ".rom.resource.shared_cached_sprite_tile_bank_a",
    ".rom.resource.shared_cached_sprite_tile_bank_b",
    ".rom.resource.shared_cached_sprite_tile_bank_c",
}

# Upper-ROM expansion banks pinned at fixed Mega Drive addresses above 1 MiB.
_BASE_ROM_TAIL_PADDING = ".rom.resource.rom_tail_padding"
_PINNED_EXPANSION_SECTIONS = {
    ".rom.hd_pcm_bank",
    ".rom.extra_code",
    ".rom.extra_controls",
    ".rom.save_settings",
}


def _group_linker_script(
    specs: tuple[GnuModuleSpec, ...],
    *,
    allow_external_provide: bool = True,
    relocatable: bool = False,
    section_padding: dict[str, int] | None = None,
    dpcm_window_alignment: bool = True,
) -> str:
    if not specs:
        raise GnuToolchainError("at least one GNU module is required")
    for spec in specs:
        _validate_spec(spec)
    ordered = sorted(specs, key=lambda item: item.start)
    for left, right in zip(ordered, ordered[1:]):
        if left.start + left.size > right.start:
            raise GnuToolchainError(
                f"GNU module sections overlap: {left.section} and {right.section}"
            )
    if len({spec.section for spec in specs}) != len(specs):
        raise GnuToolchainError("GNU module section names must be unique")
    placements = [
        placement for spec in specs for placement in _spec_placements(spec)
    ]
    ordered_placements = sorted(placements, key=lambda item: item.lma)
    for left, right in zip(ordered_placements, ordered_placements[1:]):
        if left.lma + left.size > right.lma:
            raise GnuToolchainError(
                f"GNU section LMAs overlap: {left.section} and {right.section}"
            )
    if len({item.section for item in placements}) != len(placements):
        raise GnuToolchainError("GNU input section names must be unique")
    vma_ordered = sorted(placements, key=lambda item: (item.vma, item.lma))
    for left, right in zip(vma_ordered, vma_ordered[1:]):
        if left.vma + left.size > right.vma and not (
            left.overlay and right.overlay
        ):
            raise GnuToolchainError(
                f"GNU section VMAs overlap without OVERLAY: "
                f"{left.section} and {right.section}"
            )

    padding_map = dict(section_padding) if section_padding else {}
    if padding_map:
        if not relocatable:
            raise GnuToolchainError("section_padding requires relocatable=True")
        known_sections = {item.section for item in ordered_placements}
        unknown = sorted(set(padding_map) - known_sections)
        if unknown:
            raise GnuToolchainError(
                f"section_padding names unknown section(s): {', '.join(unknown)}"
            )

    external_addresses: dict[str, int] = {}
    for spec in specs:
        for name, address in spec.externals:
            previous = external_addresses.get(name)
            if previous is not None and previous != address:
                raise GnuToolchainError(
                    f"external {name} has conflicting addresses "
                    f"0x{previous:X} and 0x{address:X}"
                )
            external_addresses[name] = address
    provide_lines: list[str] = []
    if allow_external_provide:
        provide_lines.extend(
            f"PROVIDE({name} = 0x{address:08X});"
            for name, address in sorted(external_addresses.items())
        )
        provide_lines.append("PROVIDE(__rom_end_inclusive = 0x000FFFFF);")
    definitions = "\n".join(provide_lines)

    lma_symbols: list[GnuLmaSymbol] = []
    seen_lma_names: set[str] = set()
    for spec in specs:
        for item in spec.lma_symbols:
            if item.name in seen_lma_names:
                raise GnuToolchainError(
                    f"duplicate @gnu_lma_symbol name {item.name}"
                )
            seen_lma_names.add(item.name)
            lma_symbols.append(item)

    z80_banks: list[GnuZ80BankBytes] = []
    seen_z80_prefixes: set[str] = set()
    for spec in specs:
        for item in spec.z80_bank_bytes:
            if item.prefix in seen_z80_prefixes:
                raise GnuToolchainError(
                    f"duplicate @gnu_z80_bank_bytes prefix {item.prefix}"
                )
            seen_z80_prefixes.add(item.prefix)
            z80_banks.append(item)

    rendered_placements: list[str] = []
    if relocatable:
        prev_section: str | None = None
        pad_index = 0
        # With a bank pinned at 1 MiB, the base ROM's trailing $FF fill is
        # redundant (the gap up to the bank is gap-filled with $FF) and would
        # only cost the base ROM room for code.
        has_pinned_expansion = any(
            item.section in _PINNED_EXPANSION_SECTIONS for item in ordered_placements
        )
        for placement in ordered_placements:
            if has_pinned_expansion and placement.section == _BASE_ROM_TAIL_PADDING:
                rendered_placements.append(f"  /DISCARD/ : {{ *({placement.section}) }}")
                continue
            lma_expr = (
                f"0x{ordered_placements[0].lma:08X}"
                if prev_section is None
                else f"LOADADDR({prev_section}) + SIZEOF({prev_section})"
            )
            pad_size = padding_map.get(placement.section, 0)
            if pad_size:
                pad_sec, pad_lines = _render_pad_section(pad_index, lma_expr, pad_size)
                rendered_placements.extend(pad_lines)
                prev_section = pad_sec
                pad_index += 1
                lma_expr = f"LOADADDR({prev_section}) + SIZEOF({prev_section})"
            if (
                placement.section == ".rom.resource.main_rom_dpcm_sample_bank"
                and placement.size <= 0x8000
                and dpcm_window_alignment
            ):
                if any(
                    item.section == ".rom.final_stage_golden_silver_combat_family"
                    for item in ordered_placements
                ):
                    rendered_placements.extend(
                        (
                            f"  .rodata.golden_silver_scale_series "
                            f"((({lma_expr}) + 1) & ~1) :",
                            "  {",
                            "    KEEP(*(.rodata.golden_silver_scale_series))",
                            "  }",
                            "  ASSERT((ADDR(.rodata.golden_silver_scale_series) & 1) == 0, "
                            '".rodata.golden_silver_scale_series must be word-aligned")',
                            "  ASSERT("
                            "(ADDR(.rodata.golden_silver_scale_series) >> 17) == "
                            "((ADDR(.rodata.golden_silver_scale_series) + "
                            "SIZEOF(.rodata.golden_silver_scale_series) - 1) >> 17), "
                            '".rodata.golden_silver_scale_series crosses 128 KiB VDP DMA boundary")',
                        )
                    )
                    lma_expr = (
                        "LOADADDR(.rodata.golden_silver_scale_series) + "
                        "SIZEOF(.rodata.golden_silver_scale_series)"
                    )
                rendered_placements.extend(
                    (
                        f"  __dpcm_bank_lma_raw = {lma_expr};",
                        "  __dpcm_bank_lma = "
                        f"((((__dpcm_bank_lma_raw + 0x{placement.size:X} - 1) >> 15) "
                        "!= (__dpcm_bank_lma_raw >> 15)) "
                        "? ((__dpcm_bank_lma_raw + 0x7FFF) & ~0x7FFF) "
                        ": __dpcm_bank_lma_raw);",
                    )
                )
                lma_expr = "__dpcm_bank_lma"
            if placement.section in _CACHED_SPRITE_TILE_BANKS:
                bank = placement.section
                # Keep the current start if the last byte fits. Otherwise move
                # the bank as a unit so frame pointers and DMA counts stay intact.
                lma_expr = (
                    f"((({lma_expr}) & 0x1FFFF) + SIZEOF({bank}) <= 0x20000 "
                    f"? ({lma_expr}) : ALIGN(({lma_expr}), 0x20000))"
                )
            if placement.section in _PINNED_EXPANSION_SECTIONS:
                if prev_section is not None:
                    rendered_placements.append(
                        f"  ASSERT((LOADADDR({prev_section}) + SIZEOF({prev_section})) <= "
                        f'0x{placement.lma:08X}, "base ROM overflows into {placement.section}")'
                    )
                rendered_placements.extend(
                    (
                        f"  {placement.section} 0x{placement.vma:08X} :",
                        "  {",
                        f"    KEEP(*({placement.section}))",
                        "  }",
                        f"  ASSERT(ADDR({placement.section}) == "
                        f'0x{placement.vma:08X}, "{placement.section} VMA moved")',
                        f"  ASSERT(SIZEOF({placement.section}) == "
                        f'0x{placement.size:X}, "{placement.section} size changed")',
                    )
                )
                prev_section = placement.section
                continue
            if placement.vma == placement.lma:
                rendered_placements.extend(
                    (
                        f"  {placement.section} {lma_expr} :",
                        "  {",
                        f"    KEEP(*({placement.section}))",
                        "  }",
                    )
                )
                if placement.section in _CACHED_SPRITE_TILE_BANKS:
                    rendered_placements.append(
                        f"  ASSERT((ADDR({bank}) >> 17) == "
                        f"((ADDR({bank}) + SIZEOF({bank}) - 1) >> 17), "
                        f'"{bank} crosses a 128 KiB VDP DMA source boundary")'
                    )
                if placement.section in {".rom.vectors", ".rom.header"}:
                    rendered_placements.append(
                        f"  ASSERT(ADDR({placement.section}) == "
                        f'0x{placement.vma:08X}, "{placement.section} hardware VMA moved")'
                    )
                if placement.section == ".rom.object_routine_registry":
                    rendered_placements.append(
                        '  ASSERT(ADDR(.rom.object_routine_registry) < 0x8000, '
                        '".rom.object_routine_registry exceeds 16-bit signed d16(An) range")'
                    )
            else:
                rendered_placements.extend(
                    (
                        f"  {placement.section} 0x{placement.vma:08X} : AT({lma_expr})",
                        "  {",
                        f"    KEEP(*({placement.section}))",
                        "  }",
                        f"  ASSERT(ADDR({placement.section}) == "
                        f'0x{placement.vma:08X}, "{placement.section} runtime VMA moved")',
                    )
                )
            prev_section = placement.section
    else:
        for placement in ordered_placements:
            at_clause = (
                ""
                if placement.vma == placement.lma
                else f" AT(0x{placement.lma:08X})"
            )
            rendered_placements.extend(
                (
                    f"  {placement.section} 0x{placement.vma:08X} "
                    f":{at_clause}",
                    "  {",
                    f"    KEEP(*({placement.section}))",
                    "  }",
                    f"  ASSERT(ADDR({placement.section}) == "
                    f'0x{placement.vma:08X}, "{placement.section} VMA moved")',
                    f"  ASSERT(LOADADDR({placement.section}) == "
                    f'0x{placement.lma:08X}, "{placement.section} LMA moved")',
                    f"  ASSERT(SIZEOF({placement.section}) == "
                    f'0x{placement.size:X}, "{placement.section} size changed")',
                )
            )

    derived_lines: list[str] = []
    last_section = ordered_placements[-1].section
    if not allow_external_provide or relocatable:
        derived_lines.append(
            f"  __rom_load_end = LOADADDR({last_section}) + SIZEOF({last_section});"
        )
        derived_lines.append("  __rom_end_inclusive = __rom_load_end - 1;")
    for item in lma_symbols:
        if item.target is None:
            derived_lines.append(f"  {item.name} = LOADADDR({item.section});")
        else:
            derived_lines.append(
                f"  {item.name} = LOADADDR({item.section}) + "
                f"({item.target} - ADDR({item.section}));"
            )
    for item in z80_banks:
        derived_lines.extend(
            (
                f"  {item.prefix}_WindowLow = ({item.symbol} & 0xFF);",
                f"  {item.prefix}_WindowHigh = (0x80 | (({item.symbol} >> 8) & 0x7F));",
                f"  {item.prefix}_SerialHigh = (({item.symbol} >> 16) & 0xFF);",
                f"  {item.prefix}_SerialLowBit = ((({item.symbol} >> 15) & 1) << 7);",
            )
        )
        if item.end_symbol is not None:
            derived_lines.append(
                f"  ASSERT(({item.symbol} >> 15) == (({item.end_symbol} - 1) >> 15), "
                f'"{item.symbol} crosses 32 KiB Z80 bank window")'
            )

    rendered = "\n".join((*rendered_placements, *derived_lines))
    return f"""/* GENERATED BUILD FILE - DO NOT EDIT. */
OUTPUT_ARCH(m68k)
{definitions}
SECTIONS
{{
{rendered}
  /DISCARD/ :
  {{
    *(.comment)
    *(.note*)
  }}
}}
"""


def compute_genesis_checksum(rom: bytes) -> int:
    """Compute the 16-bit big-endian ROM word sum verified by ``boot_sequence.s``."""

    if len(rom) < _GENESIS_CHECKSUM_START + 2 or len(rom) % 2 != 0:
        raise GnuToolchainError(
            f"cannot checksum ROM of invalid length 0x{len(rom):X}"
        )
    rom_end = int.from_bytes(
        rom[_GENESIS_ROM_END_OFFSET : _GENESIS_ROM_END_OFFSET + 4], "big"
    )
    if rom_end < _GENESIS_CHECKSUM_START or rom_end >= len(rom):
        raise GnuToolchainError(
            f"ROM header inclusive end 0x{rom_end:06X} is outside image size 0x{len(rom):X}"
        )
    total = 0
    cursor = _GENESIS_CHECKSUM_START
    while True:
        total = (total + int.from_bytes(rom[cursor : cursor + 2], "big")) & 0xFFFF
        cursor += 2
        if cursor > rom_end:
            break
    return total


def patch_genesis_checksum(rom: bytes) -> bytes:
    """Return ``rom`` with its cartridge header checksum at ``$018E`` updated."""

    patched = bytearray(rom)
    checksum = compute_genesis_checksum(patched)
    patched[_GENESIS_CHECKSUM_OFFSET : _GENESIS_CHECKSUM_OFFSET + 2] = (
        checksum.to_bytes(2, "big")
    )
    return bytes(patched)


def build_module(
    *,
    tools: GnuTools,
    source: Path,
    section: str,
    start: int,
    size: int,
    output_dir: Path,
) -> GnuModuleResult:
    """Build one fixed-address section and return its exact raw bytes."""

    return build_modules(
        tools=tools,
        specs=(GnuModuleSpec(source, section, start, size),),
        output_dir=output_dir,
        output_name=source.stem,
    )[0]


def build_modules(
    *,
    tools: GnuTools,
    specs: tuple[GnuModuleSpec, ...],
    output_dir: Path,
    output_name: str = "modules",
    allow_external_provide: bool = True,
    relocatable: bool = False,
    section_padding: dict[str, int] | None = None,
    extract_module_binaries: bool = True,
    defines: dict[str, int] | None = None,
    force_include: Path | None = None,
    dpcm_window_alignment: bool = True,
) -> tuple[GnuModuleResult, ...]:
    """Link modules together so ELF relocations cross sections.

    ``defines`` become ``--defsym NAME=VALUE`` assembler symbols and
    ``force_include`` is preprocessed ahead of every module (the optional
    enhancement switches and their helper macros). ``dpcm_window_alignment``
    keeps a relocated main DPCM sample bank inside one 32 KiB Z80 window; only
    builds whose Z80 driver never streams that bank may turn it off.
    """

    if not specs:
        raise GnuToolchainError("at least one GNU module is required")
    resolved_specs = tuple(
        GnuModuleSpec(
            spec.source.resolve(),
            spec.section,
            spec.start,
            spec.size,
            spec.externals,
            spec.placements,
            spec.lma_symbols,
            spec.z80_bank_bytes,
        )
        for spec in specs
    )
    for spec in resolved_specs:
        _validate_spec(spec)
        if not spec.source.is_file():
            raise GnuToolchainError(
                f"GNU assembly source does not exist: {spec.source}"
            )
    output_dir = output_dir.resolve()
    output_dir.mkdir(parents=True, exist_ok=True)
    elf_path = output_dir / f"{output_name}.elf"
    map_path = output_dir / f"{output_name}.map"
    script_path = output_dir / f"{output_name}.ld"
    script_path.write_text(
        _group_linker_script(
            resolved_specs,
            allow_external_provide=allow_external_provide,
            relocatable=relocatable,
            section_padding=section_padding,
            dpcm_window_alignment=dpcm_window_alignment,
        ),
        encoding="ascii",
        newline="\n",
    )

    object_paths: list[Path] = []
    for index, spec in enumerate(resolved_specs):
        object_path = output_dir / f"{index:03d}-{spec.source.stem}.o"
        _run(
            [
                str(tools.gcc),
                "-x",
                "assembler-with-cpp",
                "-m68000",
                f"-B{tools.gcc.parent}",
                "-Wa,--register-prefix-optional,--bitwise-or",
                *(("-include", str(force_include.resolve())) if force_include else ()),
                *(f"-Wa,--defsym,{name}={value}" for name, value in sorted((defines or {}).items())),
                "-c",
                str(spec.source),
                "-o",
                str(object_path),
            ],
            cwd=spec.source.parent,
            operation=f"GNU m68k assembly ({spec.source.name})",
        )
        object_paths.append(object_path)
    _run(
        [
            str(tools.ld),
            *(
                ("--no-check-sections",)
                if any(
                    placement.overlay
                    for spec in resolved_specs
                    for placement in _spec_placements(spec)
                )
                else ()
            ),
            "-T",
            str(script_path.resolve()),
            "-Map",
            str(map_path.resolve()),
            "-o",
            str(elf_path.resolve()),
            *(str(path.resolve()) for path in object_paths),
        ],
        cwd=output_dir.resolve(),
        operation="GNU m68k link",
    )

    results: list[GnuModuleResult] = []
    for index, (spec, object_path) in enumerate(zip(resolved_specs, object_paths)):
        binary_path = output_dir / f"{index:03d}-{spec.source.stem}.bin"
        if extract_module_binaries:
            _run(
                [
                    str(tools.objcopy),
                    "-O",
                    "binary",
                    *(
                        f"--only-section={placement.section}"
                        for placement in _spec_placements(spec)
                    ),
                    str(elf_path.resolve()),
                    str(binary_path.resolve()),
                ],
                cwd=output_dir.resolve(),
                operation=f"GNU module extraction ({spec.section})",
            )
            data = binary_path.read_bytes()
            if not relocatable and len(data) != spec.size:
                raise GnuToolchainError(
                    f"{spec.source}: extracted 0x{len(data):X} bytes from "
                    f"{spec.section}; expected 0x{spec.size:X}"
                )
        else:
            data = b""
        results.append(
            GnuModuleResult(object_path, elf_path, map_path, binary_path, data)
        )
    return tuple(results)


def extract_linked_binary(
    *,
    tools: GnuTools,
    elf: Path,
    output: Path,
) -> bytes:
    """Extract every loadable ROM section from a linked ELF."""

    output = output.resolve()
    output.parent.mkdir(parents=True, exist_ok=True)
    _run(
        [
            str(tools.objcopy),
            "-O",
            "binary",
            "--gap-fill=0xFF",
            str(elf.resolve()),
            str(output),
        ],
        cwd=output.parent,
        operation="GNU linked-ROM extraction",
    )
    return output.read_bytes()
