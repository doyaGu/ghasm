"""CLI for drop-in sprite, tile and palette replacements (gfx mod)."""

from __future__ import annotations

import argparse
from pathlib import Path
import sys


ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "src"))

from tools.gfx_mod import SOURCE_ROOT, GfxModError, apply, export  # noqa: E402
from tools.resource_pipeline import ResourcePipelineError  # noqa: E402


def main(argv: list[str] | None = None) -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    sub = parser.add_subparsers(dest="command", required=True)
    exporter = sub.add_parser("export", help=f"write editable PNGs and manifest.json to {SOURCE_ROOT}/")
    exporter.add_argument("names", nargs="*", help="only these graphics banks / palettes")
    exporter.add_argument("--overwrite", action="store_true", help="replace existing PNGs (discards edits)")
    sub.add_parser("apply", help="overlay edited PNGs onto assets/generated (run by build.py)")
    args = parser.parse_args(argv)
    try:
        if args.command == "export":
            written = export(ROOT, banks=tuple(args.names), overwrite=args.overwrite)
            print(f"gfx_mod: wrote {len(written)} PNG(s) under {SOURCE_ROOT}/")
        else:
            report = apply(ROOT)
            if report is not None:
                lines = report.lines()
                for line in lines:
                    print(f"gfx_mod: {line}")
                if not lines:
                    print("gfx_mod: no edits; originals kept")
    except (OSError, ValueError, KeyError, GfxModError, ResourcePipelineError) as error:
        print(f"gfx_mod_pipeline: error: {error}", file=sys.stderr)
        return 2
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
