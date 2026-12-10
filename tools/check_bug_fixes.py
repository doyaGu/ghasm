#!/usr/bin/env python3
"""Run the MAME bug-fix scenarios against prebuilt original and fixed ROMs.

``build.py check-fixes`` builds the ROMs and calls this. The build directory
holds ``<layout>-original.bin`` / ``<layout>-fixed.bin`` with matching
``.nm`` symbol listings, for layouts ``vanilla`` and ``optimized``.
"""

from __future__ import annotations

import argparse
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path
import sys

from _bootstrap import add_src_to_path

add_src_to_path()

from tools.bug_fix_checks import (  # noqa: E402
    SCENARIOS,
    check,
    load_nm_symbols,
    lua_script,
    patched_rom,
    run_mame,
)
from tools.enhancements import BUG_FIXES  # noqa: E402

LAYOUTS = ("vanilla", "optimized")


def main(argv: list[str] | None = None) -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--build-dir", type=Path, default=Path("build/check-fixes"))
    parser.add_argument("--mame", default="mame", help="MAME command or executable path")
    parser.add_argument("--layout", choices=LAYOUTS, action="append", help="default: both")
    parser.add_argument("--fix", action="append", choices=sorted(BUG_FIXES), help="only these fixes")
    parser.add_argument("--jobs", type=int, default=4)
    args = parser.parse_args(argv)
    layouts = args.layout or list(LAYOUTS)
    scenarios = [s for s in SCENARIOS if not args.fix or s.fix in args.fix]
    work = args.build_dir / "mame"
    work.mkdir(parents=True, exist_ok=True)

    builds = {}
    for layout in layouts:
        for variant in ("original", "fixed"):
            name = f"{layout}-{variant}"
            rom, nm = args.build_dir / f"{name}.bin", args.build_dir / f"{name}.nm"
            if not rom.is_file() or not nm.is_file():
                print(f"check_bug_fixes: missing {rom} or {nm}; run build.py check-fixes", file=sys.stderr)
                return 2
            builds[name] = (rom.read_bytes(), load_nm_symbols(nm.read_text()))

    def run(job):
        scenario, name = job
        data, symbols = builds[name]
        rom = args.build_dir / f"{name}.bin"
        if scenario.patch:
            rom = work / f"{name}-{scenario.name}.bin"
            rom.write_bytes(patched_rom(data, scenario, symbols))
        script = work / f"{name}-{scenario.name}.lua"
        script.write_text(lua_script(scenario, symbols))
        return (scenario.name, name), run_mame(args.mame, rom, script, work)

    jobs = [(s, name) for s in scenarios for name in builds]
    with ThreadPoolExecutor(max_workers=max(1, args.jobs)) as pool:
        results = dict(pool.map(run, jobs))

    failures = 0
    for scenario in scenarios:
        problems = []
        for layout in layouts:
            for problem in check(scenario, results[(scenario.name, f"{layout}-original")],
                                 results[(scenario.name, f"{layout}-fixed")]):
                problems.append(f"{layout}: {problem}")
        status = "FAIL" if problems else "ok  "
        print(f"{status} {scenario.fix:20s} {scenario.kind:7s} {scenario.name}: {scenario.what}")
        for problem in problems:
            print(f"       {problem}")
        failures += bool(problems)
    covered = {s.fix for s in scenarios if s.kind == "bug"}
    print(f"{len(scenarios) - failures}/{len(scenarios)} scenarios passed "
          f"({len(covered)} fixes; {' and '.join(layouts)} code)")
    return 1 if failures else 0


if __name__ == "__main__":
    raise SystemExit(main())
