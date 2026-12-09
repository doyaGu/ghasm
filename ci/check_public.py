"""Check the tracked public source tree without a ROM or cross-compiler."""

from __future__ import annotations

from pathlib import Path
import os
import re
import subprocess
import sys


LOCAL_DIRS = ("rom", "baserom", "build", "dist", "assets/source", "assets/extracted", "assets/generated")
MARKERS = {"assets/source/README.md", "assets/extracted/.gitkeep"}
BINARY_SUFFIXES = {
    ".bin", ".gen", ".smd", ".rom", ".elf", ".o", ".a", ".exe",
    ".png", ".jpg", ".jpeg", ".gif", ".bmp", ".wav", ".mp3", ".ogg",
    ".zip", ".7z", ".gz",
}
PATTERNS = {
    "sibling tool checkout path": re.compile(rb"\.\.[/\\](?:tools|Tools)[/\\]"),
    "possible credential": re.compile(
        rb"gh[pousr]_[A-Za-z0-9]{20,}|github_pat_[A-Za-z0-9_]{20,}"
        rb"|AKIA[0-9A-Z]{16}|xox[baprs]-[A-Za-z0-9-]{20,}"
        rb"|-----BEGIN (?:[A-Z]+ )*PRIVATE KEY-----"
    ),
    "personal path": re.compile(rb"/(?:Users|home)/|(?<![A-Za-z0-9_./])[A-Za-z]:[\\/]"),
}


def check_file(name: str, data: bytes) -> list[str]:
    """Return locations and categories only; never echo a candidate secret."""
    problems = []
    if name not in MARKERS and any(name == p or name.startswith(p + "/") for p in LOCAL_DIRS):
        problems.append(f"{name}: local-only path is tracked")
    if Path(name).suffix.lower() in BINARY_SUFFIXES or b"\0" in data:
        problems.append(f"{name}: binary resource or build artifact is tracked")
    if len(data) >= 0x200 and data[0x100:0x104] == b"SEGA":
        problems.append(f"{name}: Mega Drive ROM header detected")
    for category, pattern in PATTERNS.items():
        for match in pattern.finditer(data):
            line = data.count(b"\n", 0, match.start()) + 1
            problems.append(f"{name}:{line}: {category}")
    return problems


def check_tracked_files(root: Path) -> tuple[int, list[str]]:
    names = subprocess.check_output(["git", "ls-files", "-z"], cwd=root).decode("utf-8").split("\0")
    problems = []
    count = 0
    for name in filter(None, names):
        count += 1
        path = root / name
        if path.is_symlink():
            problems.append(f"{name}: tracked symlink requires review")
        elif not path.is_file():
            problems.append(f"{name}: tracked file is missing or is not a regular file")
        else:
            problems.extend(check_file(name, path.read_bytes()))
    return count, problems


def check_cli_imports(root: Path) -> list[str]:
    problems = []
    env = {**os.environ, "PYTHONDONTWRITEBYTECODE": "1"}
    paths = sorted((root / "tools").glob("*.py"))
    if (root / "build.py").is_file():
        paths.insert(0, root / "build.py")
    for path in paths:
        if path.name.startswith("_"):
            continue
        name = path.relative_to(root).as_posix()
        try:
            result = subprocess.run(
                [sys.executable, name, "--help"], cwd=root, env=env,
                capture_output=True, timeout=15, check=False,
            )
        except subprocess.TimeoutExpired:
            problems.append(f"{name}: --help timed out")
            continue
        if result.returncode:
            problems.append(f"{name}: --help failed (exit {result.returncode})")
    return problems


def main() -> int:
    root = Path(__file__).resolve().parents[1]
    try:
        count, problems = check_tracked_files(root)
        if not problems:
            problems.extend(check_cli_imports(root))
    except (OSError, subprocess.CalledProcessError, UnicodeError):
        print("public-check: cannot read the Git checkout or run Python tools", file=sys.stderr)
        return 1
    if problems:
        for problem in problems:
            print(problem, file=sys.stderr)
        return 1
    print(f"Public source checks passed: {count} tracked files and all CLI entry points.")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
