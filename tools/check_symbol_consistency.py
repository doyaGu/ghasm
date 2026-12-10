#!/usr/bin/env python3
"""Report cross-module symbol naming inconsistencies that byte verification misses."""

from __future__ import annotations

import argparse
from pathlib import Path

from _bootstrap import add_src_to_path

add_src_to_path()

from tools.symbol_consistency import (  # noqa: E402
    SymbolConsistencyError,
    check_symbol_consistency,
    describe_literal_references,
    describe_symbol_problems,
    find_literal_references,
    load_elf_symbols,
    load_map_symbols,
    load_numeric_addresses,
    load_ram_aliases,
    load_ram_symbols,
)
from tools.enhancements import ALL_ENABLED, VANILLA  # noqa: E402
from tools.manifest import ManifestError, load_manifest  # noqa: E402
from tools.rom import RomError, load_rom_config  # noqa: E402


def main(argv: list[str] | None = None) -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--asm-root", type=Path, default=Path("asm"))
    parser.add_argument("--config", type=Path, default=Path("config/rom.toml"))
    parser.add_argument("--manifest", type=Path, default=Path("config/segments.toml"))
    parser.add_argument(
        "--map",
        type=Path,
        help="linked map from the exact build; enables the literal-address pass",
    )
    parser.add_argument(
        "--elf",
        type=Path,
        help="exact build ELF; adds local labels, so a literal pointer to a module's own table is found too",
    )
    parser.add_argument(
        "--nm",
        default="m68k-elf-nm",
        help="nm executable used to read local symbols from --elf",
    )
    parser.add_argument("--game-ram", type=Path, default=Path("asm/gnu/game_ram.inc"))
    parser.add_argument(
        "--numeric-addresses",
        type=Path,
        default=Path("config/numeric_addresses.toml"),
        help="addresses deliberately kept numeric, each with a recorded reason",
    )
    parser.add_argument(
        "--ram-advisory",
        action="store_true",
        help="also list literal work-RAM references, which need review rather than repair",
    )
    parser.add_argument(
        "--define",
        action="append",
        default=[],
        metavar="NAME=VALUE",
        help="check the sources as this enhancement mode assembles them; "
        "without it, both the vanilla and the all-enabled modes are checked",
    )
    args = parser.parse_args(argv)
    if args.define:
        modes = [{name: int(value, 0) for name, _, value in (item.partition("=") for item in args.define)}]
    else:
        modes = [VANILLA, ALL_ENABLED]
    try:
        config = load_rom_config(args.config)
        if config.rom_size is None:
            raise RomError(f"{args.config}: rom_size is required for symbol checking")
        segments = load_manifest(args.manifest, config.rom_size)
        repository_root = args.manifest.resolve().parent.parent
        source_paths = [
            repository_root / segment.source
            for segment in segments
            if segment.emit
        ]
        problems = sorted({
            problem
            for defines in modes
            for problem in check_symbol_consistency(args.asm_root, source_paths, defines)
        })
        rom_literals = []
        ram_literals = []
        if args.map is not None:
            rom_symbols = load_elf_symbols(args.elf, nm=args.nm) if args.elf else {}
            rom_symbols.update(load_map_symbols(args.map))                  # the map's global names win
            references = find_literal_references(
                source_paths,
                rom_symbols,
                load_ram_symbols(args.game_ram),
                load_numeric_addresses(args.numeric_addresses),
                load_ram_aliases(args.game_ram),
                modes[0],
            )
            rom_literals = [item for item in references if item.kind == "rom"]
            ram_literals = [item for item in references if item.kind != "rom"]
    except (
        OSError,
        ManifestError,
        RomError,
        SymbolConsistencyError,
        ValueError,
    ) as error:
        print(f"check_symbol_consistency: error: {error}")
        return 2
    report = describe_symbol_problems(problems)
    if report is not None:
        print(f"check_symbol_consistency: error: {report}")
        return 2
    literal_report = describe_literal_references(rom_literals)
    if literal_report is not None:
        print(
            f"check_symbol_consistency: error: {literal_report}\n"
            "  -- reference the owning label (add @external and .extern), or "
            "record a reviewed exception in config/numeric_addresses.toml"
        )
        return 2
    if args.ram_advisory:
        advisory = describe_literal_references(ram_literals)
        if advisory is not None:
            print(
                f"review (not an error): {advisory}\n"
                "  -- a game_ram.inc name describes one view; keep the number where "
                "that name would mislead and record the address in "
                "config/numeric_addresses.toml"
            )
    print(
        "Authoritative symbol declarations are consistent: "
        "one address, one project name."
    )
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
