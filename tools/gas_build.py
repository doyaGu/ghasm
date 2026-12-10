#!/usr/bin/env python3
"""Build and byte-verify one accepted GNU m68k ROM module."""

from __future__ import annotations

import argparse
from collections import Counter
from hashlib import sha256
from pathlib import Path

from _bootstrap import add_src_to_path

REPOSITORY_ROOT = add_src_to_path()

from tools.gnu_toolchain import (  # noqa: E402
    GnuBridgeOwnership,
    GnuModuleSpec,
    GnuToolchainError,
    GnuTools,
    build_modules,
    discover_direct_binary_modules,
    discover_gnu_modules,
    extract_linked_binary,
    map_binary_bridge_ownership,
    patch_genesis_checksum,
    reject_bridge_kinds,
    validate_contiguous_rom_coverage,
    write_binary_input_module,
    write_binary_bridges,
)
from tools.manifest import ManifestError, load_manifest  # noqa: E402
from tools.rom import RomError, load_rom_config, read_configured_rom  # noqa: E402


def parse_integer(value: str) -> int:
    try:
        return int(value, 0)
    except ValueError as error:
        raise argparse.ArgumentTypeError(f"invalid integer {value!r}") from error


def first_difference(expected: bytes, actual: bytes) -> int | None:
    for index, (left, right) in enumerate(zip(expected, actual)):
        if left != right:
            return index
    if len(expected) != len(actual):
        return min(len(expected), len(actual))
    return None


def parse_module_spec(value: str) -> GnuModuleSpec:
    pieces = value.split(",")
    if len(pieces) != 4:
        raise argparse.ArgumentTypeError(
            "module must be SOURCE,SECTION,START,SIZE"
        )
    source, section, start_text, size_text = pieces
    return GnuModuleSpec(
        Path(source),
        section,
        parse_integer(start_text),
        parse_integer(size_text),
    )


def parse_binary_input(
    value: str,
) -> tuple[Path, str, int, int, tuple[str, ...]]:
    pieces = value.split(",")
    if len(pieces) not in {4, 5}:
        raise argparse.ArgumentTypeError(
            "binary input must be BINARY,SECTION,START,SIZE[,SYM1+SYM2]"
        )
    binary, section, start_text, size_text = pieces[:4]
    symbols = (
        tuple(sym for sym in pieces[4].split("+") if sym)
        if len(pieces) == 5
        else ()
    )
    return (
        Path(binary),
        section,
        parse_integer(start_text),
        parse_integer(size_text),
        symbols,
    )


def parse_define(value: str) -> tuple[str, int]:
    name, separator, number = value.partition("=")
    if not separator or not name.isidentifier():
        raise argparse.ArgumentTypeError(f"expected NAME=VALUE, got {value!r}")
    return name, parse_integer(number)


def parse_section_padding(value: str) -> tuple[str, int]:
    pieces = value.split("=", 1)
    if len(pieces) != 2 or not pieces[0].startswith("."):
        raise argparse.ArgumentTypeError(
            "section padding must be .rom.section=BYTES"
        )
    return pieces[0], parse_integer(pieces[1])


def print_bridge_report(
    *,
    bridges: tuple[GnuModuleSpec, ...],
    ownership: tuple[GnuBridgeOwnership, ...],
    detail: str,
) -> None:
    """Print deterministic bridge totals without creating another inventory file."""

    by_kind: Counter[str] = Counter()
    for item in ownership:
        by_kind[item.kind] += item.size
    total = sum(bridge.size for bridge in bridges)
    kinds = ", ".join(
        f"{kind}={size}" for kind, size in sorted(by_kind.items())
    )
    print(
        f"BRIDGE COVERAGE: {len(bridges)} interval(s), {total} bytes"
        + (f"; {kinds}" if kinds else "")
    )
    if detail != "full":
        return
    for item in ownership:
        print(
            f"BRIDGE 0x{item.start:06X}..0x{item.end:06X} "
            f"{item.size} {item.kind} {item.source}:{item.segment_name}"
        )


def main(argv: list[str] | None = None) -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("source", nargs="?", type=Path)
    parser.add_argument("--section")
    parser.add_argument("--start", type=parse_integer)
    parser.add_argument("--size", type=parse_integer)
    parser.add_argument(
        "--accepted-root",
        type=Path,
        help="discover every self-describing accepted .s below this directory",
    )
    parser.add_argument(
        "--direct-binary-resources",
        action="store_true",
        help="link developer-resource modules as bounded GNU binary inputs",
    )
    toolchain = parser.add_mutually_exclusive_group()
    toolchain.add_argument("--sgdk", type=Path, help="use an explicitly selected SGDK tool directory")
    toolchain.add_argument(
        "--tool-prefix",
        default="m68k-elf-",
        help="GNU m68k executable prefix on PATH or a path prefix, such as m68k-elf-",
    )
    parser.add_argument("--config", type=Path, default=Path("config/rom.toml"))
    parser.add_argument(
        "--manifest",
        type=Path,
        default=Path("config/segments.toml"),
        help="physical ownership manifest used to audit binary bridges",
    )
    parser.add_argument("--output-dir", type=Path, default=Path("build/gas/modules"))
    parser.add_argument(
        "--with-module",
        action="append",
        default=[],
        type=parse_module_spec,
        metavar="SOURCE,SECTION,START,SIZE",
        help="link another fixed-address module into the same ELF",
    )
    parser.add_argument(
        "--binary-input",
        action="append",
        default=[],
        type=parse_binary_input,
        metavar="BINARY,SECTION,START,SIZE[,SYMBOLS]",
        help="link a separately produced exact binary as a fixed ELF input",
    )
    parser.add_argument(
        "--expansion-bank",
        action="append",
        default=[],
        type=parse_binary_input,
        metavar="BINARY,SECTION,START,SIZE[,SYMBOLS]",
        help="with --relocatable, append a fixed upper-ROM expansion bank above 1 MiB",
    )
    parser.add_argument(
        "--expansion-module",
        action="append",
        default=[],
        type=parse_module_spec,
        metavar="SOURCE,SECTION,START,SIZE",
        help="with --relocatable, assemble a code module pinned at a fixed upper-ROM address",
    )
    parser.add_argument(
        "--bridge-binary",
        type=Path,
        help="fill every non-migrated ROM interval from this frozen binary",
    )
    parser.add_argument(
        "--rom-output",
        type=Path,
        help="extract and verify the complete linked ROM",
    )
    parser.add_argument(
        "--offline",
        action="store_true",
        help=(
            "do not open the original ROM; require a complete linked image and "
            "verify its configured size and SHA-256"
        ),
    )
    parser.add_argument(
        "--require-no-bridge",
        action="store_true",
        help="fail unless direct GNU inputs cover the complete ROM",
    )
    parser.add_argument(
        "--no-external-provide",
        action="store_true",
        help=(
            "forbid fixed-address PROVIDE(sym = 0xHEX) linker fallbacks; "
            "every symbol must come from an ELF section or derived annotation"
        ),
    )
    parser.add_argument(
        "--modified-fixed-layout",
        action="store_true",
        help=(
            "keep the original fixed addresses and ROM size but accept changed "
            "bytes (bug fixes padded to the original code size); updates the checksum"
        ),
    )
    parser.add_argument(
        "--relocatable",
        action="store_true",
        help=(
            "lay ROM sections out contiguously without fixed-address assertions "
            "(also disables PROVIDE fallbacks and updates the ROM checksum)"
        ),
    )
    parser.add_argument(
        "--pad-before",
        action="append",
        default=[],
        type=parse_section_padding,
        metavar="SECTION=BYTES",
        help="with --relocatable, insert even 0xFF padding bytes before SECTION",
    )
    parser.add_argument(
        "--define",
        action="append",
        default=[],
        type=parse_define,
        metavar="NAME=VALUE",
        help="define an assembler symbol (--defsym) for every module",
    )
    parser.add_argument(
        "--no-dpcm-window-alignment",
        action="store_true",
        help="with --relocatable, let the main DPCM sample bank straddle a 32 KiB "
        "Z80 window (only for a Z80 driver that never streams it)",
    )
    parser.add_argument(
        "--force-include",
        type=Path,
        help="preprocess this file ahead of every module",
    )
    parser.add_argument(
        "--bridge-report",
        choices=("none", "summary", "full"),
        default="none",
        help="print bridged-byte ownership; full includes every manifest slice",
    )
    args = parser.parse_args(argv)
    inferred_source = (
        args.source is not None
        and args.source.suffix.lower() == ".s"
        and all(value is None for value in (args.section, args.start, args.size))
        and not args.with_module
    )
    if args.bridge_binary is not None and args.rom_output is None:
        parser.error("--bridge-binary requires --rom-output")
    if args.offline and args.rom_output is None:
        parser.error("--offline requires --rom-output")
    if args.offline and args.bridge_binary is not None:
        parser.error("--offline cannot use --bridge-binary")
    if args.accepted_root is not None:
        if args.source is not None or args.with_module:
            parser.error("--accepted-root cannot be combined with source arguments")
        if any(value is not None for value in (args.section, args.start, args.size)):
            parser.error("--accepted-root supplies section, start, and size")
    elif not inferred_source and (
        args.source is None
        or args.section is None
        or args.start is None
        or args.size is None
    ):
        parser.error("source, --section, --start, and --size are required together")
    if args.direct_binary_resources and args.accepted_root is None:
        parser.error("--direct-binary-resources requires --accepted-root")
    if args.pad_before and not args.relocatable:
        parser.error("--pad-before requires --relocatable")
    if args.expansion_bank and not args.relocatable:
        parser.error("--expansion-bank requires --relocatable")
    if args.expansion_module and not args.relocatable:
        parser.error("--expansion-module requires --relocatable")
    if args.relocatable and args.rom_output is None:
        parser.error("--relocatable requires --rom-output")
    if args.relocatable and args.bridge_binary is not None:
        parser.error("--relocatable cannot use --bridge-binary")

    try:
        tools = (
            GnuTools.from_sgdk(args.sgdk.resolve())
            if args.sgdk is not None
            else GnuTools.from_prefix(args.tool_prefix)
        )
        config = load_rom_config(args.config)
        if args.offline:
            if config.rom_size is None:
                raise GnuToolchainError(
                    f"{args.config}: rom_size is required for an offline build"
                )
            rom: bytes | None = None
            rom_size = config.rom_size
        else:
            rom, _, _ = read_configured_rom(config)
            rom_size = len(rom)
        manifest_segments = load_manifest(args.manifest, rom_size)
        accepted_specs = (
            discover_gnu_modules(args.accepted_root)
            if args.accepted_root is not None
            else (
                tuple(
                    spec
                    for spec in discover_gnu_modules(args.source.parent)
                    if spec.source.resolve() == args.source.resolve()
                )
                if inferred_source
                else (
                    GnuModuleSpec(
                        args.source,
                        args.section,
                        args.start,
                        args.size,
                    ),
                    *args.with_module,
                )
            )
        )
        if inferred_source and not accepted_specs:
            raise GnuToolchainError(
                f"{args.source}: self-describing GNU module was not discovered"
            )
        if not accepted_specs:
            raise GnuToolchainError("no accepted GNU modules were discovered")
        direct_specs = (
            discover_direct_binary_modules(
                root=args.accepted_root,
                repository=REPOSITORY_ROOT,
                output_dir=args.output_dir / "direct-resources",
            )
            if args.direct_binary_resources
            else ()
        )
        binary_specs = tuple(
            write_binary_input_module(
                binary=binary,
                section=section,
                start=start,
                size=size,
                output_dir=args.output_dir / "binary-inputs" / f"{index:03d}",
                symbols=symbols,
            )
            for index, (binary, section, start, size, symbols) in enumerate(
                args.binary_input
            )
        )
        authored_specs = tuple(
            sorted(
                (
                    *accepted_specs,
                    *direct_specs,
                    *binary_specs,
                ),
                key=lambda item: item.start,
            )
        )
        if direct_specs:
            print(
                f"DIRECT RESOURCE INPUTS: {len(direct_specs)} module(s), "
                f"{sum(spec.size for spec in direct_specs)} bytes"
            )
        if binary_specs:
            print(
                f"DIRECT BINARY INPUTS: {len(binary_specs)} module(s), "
                f"{sum(spec.size for spec in binary_specs)} bytes"
            )
        bridge_specs = (
            write_binary_bridges(
                binary=args.bridge_binary,
                occupied=authored_specs,
                output_dir=args.output_dir / "bridges",
            )
            if args.bridge_binary is not None
            else ()
        )
        if args.require_no_bridge and bridge_specs:
            raise GnuToolchainError(
                f"{len(bridge_specs)} general binary bridge interval(s) remain"
            )
        if bridge_specs and args.bridge_report != "none":
            bridge_ownership = map_binary_bridge_ownership(
                bridges=bridge_specs,
                segments=manifest_segments,
            )
            if args.bridge_report != "none":
                print_bridge_report(
                    bridges=bridge_specs,
                    ownership=bridge_ownership,
                    detail=args.bridge_report,
                )
        specs = (*authored_specs, *bridge_specs)
        if args.require_no_bridge or (
            args.rom_output is not None and not bridge_specs
        ):
            validate_contiguous_rom_coverage(specs, rom_size)
        expansion_specs = tuple(
            write_binary_input_module(
                binary=binary,
                section=section,
                start=start,
                size=size,
                output_dir=args.output_dir / "expansion_inputs",
                symbols=symbols,
            )
            for binary, section, start, size, symbols in args.expansion_bank
        )
        expansion_specs = (*expansion_specs, *args.expansion_module)
        if expansion_specs:
            specs = (*specs, *expansion_specs)
            print(
                f"EXPANSION BANKS: {len(expansion_specs)} bank(s), "
                f"{sum(spec.size for spec in expansion_specs)} bytes"
            )
        if args.bridge_report != "none" and not bridge_specs:
            print_bridge_report(
                bridges=(),
                ownership=(),
                detail=args.bridge_report,
            )
        section_padding = dict(args.pad_before)
        allow_external_provide = not (
            args.no_external_provide or args.relocatable or args.require_no_bridge
        )
        results = build_modules(
            tools=tools,
            specs=specs,
            output_dir=args.output_dir,
            output_name=(
                "migration"
                if args.accepted_root is not None
                else accepted_specs[0].source.stem
            ),
            allow_external_provide=allow_external_provide,
            relocatable=args.relocatable,
            section_padding=section_padding or None,
            extract_module_binaries=not args.relocatable,
            defines=dict(args.define),
            force_include=args.force_include,
            dpcm_window_alignment=not args.no_dpcm_window_alignment,
        )
        direct_sections = {
            spec.section
            for spec in (
                *direct_specs,
                *binary_specs,
            )
        }
        if not args.relocatable:
            for index, (spec, result) in enumerate(zip(specs, results)):
                if rom is not None:
                    expected = rom[spec.start : spec.start + spec.size]
                    difference = first_difference(expected, result.data)
                    if difference is not None:
                        address = spec.start + difference
                        expected_byte = (
                            f"{expected[difference]:02X}"
                            if difference < len(expected)
                            else "<missing>"
                        )
                        actual_byte = (
                            f"{result.data[difference]:02X}"
                            if difference < len(result.data)
                            else "<missing>"
                        )
                        raise GnuToolchainError(
                            f"{spec.source}: mismatch at ROM 0x{address:06X}: "
                            f"expected {expected_byte}, GNU emitted {actual_byte}"
                        )
                if (
                    index < len(authored_specs)
                    and spec.section not in direct_sections
                ):
                    status = "MATCH" if rom is not None else "BUILT"
                    print(
                        f"{status} {spec.source}: 0x{spec.start:06X}.."
                        f"0x{spec.start + spec.size:06X} ({spec.size} bytes)"
                    )
        if args.rom_output is not None:
            linked_rom = extract_linked_binary(
                tools=tools,
                elf=results[0].elf_path,
                output=args.rom_output,
            )
            if args.relocatable:
                if len(linked_rom) < 0x200 or len(linked_rom) % 2 != 0:
                    raise GnuToolchainError(
                        f"relocatable linked ROM has invalid size 0x{len(linked_rom):X}"
                    )
                if len(linked_rom) > 0x400000:
                    raise GnuToolchainError(
                        f"relocatable linked ROM size 0x{len(linked_rom):X} "
                        "exceeds 4 MiB Mega Drive ROM window"
                    )
                rom_end = int.from_bytes(linked_rom[0x1A4:0x1A8], "big")
                if rom_end != len(linked_rom) - 1:
                    raise GnuToolchainError(
                        f"relocatable linked ROM header RomEnd=0x{rom_end:06X} "
                        f"does not match image end 0x{len(linked_rom) - 1:06X}"
                    )
                linked_rom = patch_genesis_checksum(linked_rom)
                args.rom_output.write_bytes(linked_rom)
                digest = sha256(linked_rom).hexdigest()
                checksum = int.from_bytes(linked_rom[0x18E:0x190], "big")
                delta = len(linked_rom) - rom_size
                print(
                    f"RELOCATABLE ROM: {args.rom_output} ({len(linked_rom)} bytes, "
                    f"delta {delta:+d} vs {rom_size} B vanilla, "
                    f"RomEnd=0x{rom_end:06X}, Checksum=0x{checksum:04X}, "
                    f"SHA-256 {digest})"
                )
            elif rom is None:
                digest = sha256(linked_rom).hexdigest()
                if len(linked_rom) != rom_size:
                    raise GnuToolchainError(
                        f"offline linked ROM has size 0x{len(linked_rom):X}; "
                        f"expected 0x{rom_size:X}"
                    )
                if args.modified_fixed_layout:
                    linked_rom = patch_genesis_checksum(linked_rom)
                    args.rom_output.write_bytes(linked_rom)
                    digest = sha256(linked_rom).hexdigest()
                    checksum = int.from_bytes(linked_rom[0x18E:0x190], "big")
                    print(
                        f"FIXED-LAYOUT ROM: {args.rom_output} ({len(linked_rom)} bytes, "
                        f"Checksum=0x{checksum:04X}, SHA-256 {digest})"
                    )
                elif digest != config.expected_sha256:
                    raise GnuToolchainError(
                        "offline linked ROM SHA-256 differs: "
                        f"expected {config.expected_sha256}, got {digest}"
                    )
                else:
                    print(
                        f"OFFLINE MATCH linked ROM: {args.rom_output} "
                        f"({len(linked_rom)} bytes, SHA-256 {digest})"
                    )
            else:
                difference = first_difference(rom, linked_rom)
                if difference is not None:
                    raise GnuToolchainError(
                        f"linked migration ROM differs at 0x{difference:06X}; "
                        f"expected size 0x{len(rom):X}, got 0x{len(linked_rom):X}"
                    )
                print(
                    f"MATCH linked migration ROM: {args.rom_output} "
                    f"({len(linked_rom)} bytes)"
                )
        print(f"ELF: {results[0].elf_path}")
        print(f"map: {results[0].map_path}")
    except (
        GnuToolchainError,
        ManifestError,
        OSError,
        RomError,
    ) as error:
        print(f"gas_build: error: {error}")
        return 2
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
