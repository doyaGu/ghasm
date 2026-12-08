#!/usr/bin/env python3
"""Import copyrighted ROM-backed ranges into the ignored local asset cache."""

from __future__ import annotations

import argparse
from pathlib import Path

from _bootstrap import add_src_to_path

REPOSITORY_ROOT = add_src_to_path()

from tools.manifest import ManifestError, load_manifest, render_manifest  # noqa: E402
from tools.offline_build import (  # noqa: E402
    OfflineBuildError,
    materialize_local_assets,
)
from tools.rom import RomError, load_rom_config, read_configured_rom  # noqa: E402


def main(argv: list[str] | None = None) -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--config", type=Path, default=Path("config/rom.toml"))
    parser.add_argument("--manifest", type=Path, default=Path("config/segments.toml"))
    args = parser.parse_args(argv)
    try:
        config = load_rom_config(args.config)
        rom, detection, _ = read_configured_rom(config)
        if detection.kind != "bin":
            raise RomError("local asset import requires canonical BIN input")
        segments = load_manifest(args.manifest, len(rom))
        updated, files_written, bytes_written = materialize_local_assets(
            rom,
            segments,
            config=config,
            repository_root=REPOSITORY_ROOT,
            asm_root=REPOSITORY_ROOT / "asm",
        )
        rendered = render_manifest(updated, len(rom))
        args.manifest.write_text(rendered, encoding="utf-8", newline="\n")
    except (ManifestError, OfflineBuildError, OSError, RomError) as error:
        print(f"import_local_assets: error: {error}")
        return 2
    print(
        f"Imported {files_written} ignored local asset file(s), "
        f"{bytes_written:,} bytes; redirected {args.manifest} away from the ROM."
    )
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
