"""CLI entry point for Gunstar Heroes HD PCM generation and packing."""

from __future__ import annotations

import argparse
from pathlib import Path
import sys


ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "src"))

from tools.hd_pcm_pipeline import HdPcmError, generate_default_pack, pack_hd_pcm_bank  # noqa: E402


def main(argv: list[str] | None = None) -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("command", choices=("generate", "pack"))
    parser.add_argument("--source-dir", type=Path, default=ROOT / "assets/source/hd_pcm")
    parser.add_argument("--output-dir", type=Path, default=ROOT / "assets/generated/hd_pcm")
    parser.add_argument(
        "--pack-mode",
        choices=("faithful", "hybrid", "synth"),
        default="faithful",
        help="faithful: restore all 29 original cues at exact HW pitch; hybrid: synth drums+SFX with remastered voices; synth: procedural pack",
    )
    parser.add_argument("--overwrite", action="store_true", help="overwrite existing source WAVs")
    parser.add_argument("--bank-size", type=lambda text: int(text, 0),
                        help="pad the bank to at most this many bytes (default: the manifest's size)")
    args = parser.parse_args(argv)
    try:
        if args.command == "generate":
            generate_default_pack(
                args.source_dir,
                overwrite=args.overwrite,
                pack_mode=args.pack_mode,
            )
        else:
            pack_hd_pcm_bank(
                args.source_dir,
                args.output_dir,
                auto_generate=True,
                pack_mode=args.pack_mode,
                bank_size=args.bank_size,
            )
    except (OSError, HdPcmError) as error:
        print(f"hd_pcm_pipeline: error: {error}", file=sys.stderr)
        return 2
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
