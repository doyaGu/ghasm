"""Make the src-layout package importable when a tool is run from a checkout."""

from __future__ import annotations

from pathlib import Path
import sys


def add_src_to_path() -> Path:
    root = Path(__file__).resolve().parent.parent
    source = str(root / "src")
    if source not in sys.path:
        sys.path.insert(0, source)
    return root
