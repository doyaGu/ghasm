#!/usr/bin/env python3
"""Extract or build registered developer-format resources."""

from __future__ import annotations

import argparse
from pathlib import Path

from _bootstrap import add_src_to_path

REPOSITORY_ROOT = add_src_to_path()

from tools.resource_pipeline import (  # noqa: E402
    ResourcePipelineError,
    build_all_resources,
    extract_all_resources,
)
from tools.rom import RomError, load_rom_config, read_configured_rom  # noqa: E402


def main(argv: list[str] | None = None) -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("action", choices=("extract", "build"))
    parser.add_argument("--config", type=Path, default=Path("config/rom.toml"))
    args = parser.parse_args(argv)
    try:
        if args.action == "extract":
            config = load_rom_config(args.config)
            rom, detection, _ = read_configured_rom(config)
            if detection.kind != "bin":
                raise RomError("resource extraction requires canonical BIN input")
            extract_all_resources(rom, REPOSITORY_ROOT)
            print("Extracted and round-tripped all registered developer resources.")
        else:
            build_all_resources(REPOSITORY_ROOT)
            print("Built all registered developer resources.")
    except (OSError, ResourcePipelineError, RomError, ValueError) as error:
        print(f"resource_pipeline: error: {error}")
        return 2
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
