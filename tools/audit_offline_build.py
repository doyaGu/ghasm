#!/usr/bin/env python3
"""Reject any build dependency on the original ROM and optionally verify output."""

from __future__ import annotations

import argparse
from pathlib import Path

from _bootstrap import add_src_to_path

REPOSITORY_ROOT = add_src_to_path()

from tools.manifest import ManifestError, load_manifest  # noqa: E402
from tools.offline_build import (  # noqa: E402
    OfflineBuildError,
    audit_offline_sources,
    verify_offline_rebuilt,
)
from tools.rom import RomError, load_rom_config  # noqa: E402


def main(argv: list[str] | None = None) -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--config", type=Path, default=Path("config/rom.toml"))
    parser.add_argument("--manifest", type=Path, default=Path("config/segments.toml"))
    parser.add_argument(
        "--rebuilt",
        type=Path,
        help="also verify the rebuilt size and expected SHA-256 without opening the ROM",
    )
    args = parser.parse_args(argv)
    try:
        config = load_rom_config(args.config)
        if config.rom_size is None:
            raise OfflineBuildError("config must define rom_size for offline builds")
        segments = load_manifest(args.manifest, config.rom_size)
        audit = audit_offline_sources(
            segments,
            config=config,
            repository_root=REPOSITORY_ROOT,
            asm_root=REPOSITORY_ROOT / "asm",
        )
        digest = (
            None
            if args.rebuilt is None
            else verify_offline_rebuilt(args.rebuilt, config)
        )
    except (ManifestError, OfflineBuildError, OSError, RomError) as error:
        print(f"audit_offline_build: error: {error}")
        return 2
    print(
        "OFFLINE READY: "
        f"{audit.manifest_files} manifest source file(s), "
        f"{audit.annotated_assets} raw asset(s), "
        f"{audit.developer_assets} developer asset(s), "
        f"{audit.binary_includes} binary include(s), no original-ROM dependency."
    )
    if digest is not None:
        print(f"OFFLINE MATCH: rebuilt SHA-256 {digest}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
