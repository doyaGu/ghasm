#!/usr/bin/env python3
"""Run the MAME practice-menu checks against prebuilt practice ROMs.

``build.py check-practice`` builds the ROMs and calls this. The build directory
holds ``<layout>.bin`` with a matching ``.nm`` symbol listing, for layouts
``vanilla`` and ``optimized``.
"""

from __future__ import annotations

import argparse
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path
import shutil
import sys

from _bootstrap import add_src_to_path

add_src_to_path()

from tools.bug_fix_checks import load_nm_symbols, run_mame  # noqa: E402
from tools.practice_checks import (  # noqa: E402
    REPLAY_OPTIONS, REPLAY_PASSES, check, load_starts, lua_script, runs, same_as_opening,
)

ROOT = Path(__file__).resolve().parents[1]
LAYOUTS = ("vanilla", "optimized")
MODES = ("load", "clear", "continue", "replay")


def main(argv: list[str] | None = None) -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--build-dir", type=Path, default=Path("build/check-practice"))
    parser.add_argument("--mame", default="mame", help="MAME command or executable path")
    parser.add_argument("--layout", choices=LAYOUTS, action="append", help="default: both")
    parser.add_argument("--mode", choices=MODES, action="append", help="default: all")
    parser.add_argument("--only", action="append", help="only runs whose name contains this text")
    parser.add_argument("--jobs", type=int, default=6)
    args = parser.parse_args(argv)
    layouts = args.layout or list(LAYOUTS)
    selected = [r for r in runs(load_starts(ROOT))
                if (not args.mode or r.mode in args.mode) and (not args.only or any(o in r.name for o in args.only))]
    work = args.build_dir / "mame"
    work.mkdir(parents=True, exist_ok=True)

    builds = {}
    for layout in layouts:
        rom, nm = args.build_dir / f"{layout}.bin", args.build_dir / f"{layout}.nm"
        if not rom.is_file() or not nm.is_file():
            print(f"check_practice: missing {rom} or {nm}; run build.py check-practice", file=sys.stderr)
            return 2
        builds[layout] = (rom, load_nm_symbols(nm.read_text()))

    def replay(practice_run, layout):
        """Three sessions sharing one SRAM: refuse, record, play."""
        rom, symbols = builds[layout]
        own = work / f"{layout}-{practice_run.name}"
        shutil.rmtree(own / "nvram", ignore_errors=True)
        own.mkdir(parents=True, exist_ok=True)
        merged = {}
        for replay_pass in REPLAY_PASSES:
            script = own / f"{replay_pass}.lua"
            script.write_text(lua_script(practice_run, symbols, replay_pass))
            result = run_mame(args.mame, rom, script, own, timeout=1200, options=REPLAY_OPTIONS)
            merged.update({f"{replay_pass}_{key}": value for key, value in result.items()})
            if result.get("status") != 1:
                break
        return merged

    def run(job):
        practice_run, layout = job
        rom, symbols = builds[layout]
        if practice_run.mode == "replay":
            try:
                return (practice_run.name, layout), replay(practice_run, layout)
            except Exception as error:  # noqa: BLE001 - a hung or crashed MAME is a failed run
                print(f"check_practice: {layout} {practice_run.name}: {error}", file=sys.stderr)
                return (practice_run.name, layout), {}
        script = work / f"{layout}-{practice_run.name}.lua"
        script.write_text(lua_script(practice_run, symbols))
        try:
            return (practice_run.name, layout), run_mame(args.mame, rom, script, work, timeout=1200)
        except Exception as error:  # noqa: BLE001 - a hung or crashed MAME is a failed run
            print(f"check_practice: {layout} {practice_run.name}: {error}", file=sys.stderr)
            return (practice_run.name, layout), {}

    jobs = [(r, layout) for r in selected for layout in layouts]
    with ThreadPoolExecutor(max_workers=max(1, args.jobs)) as pool:
        results = dict(pool.map(run, jobs))

    failures = 0
    for practice_run in selected:
        per_layout = {layout: results[(practice_run.name, layout)] for layout in layouts}
        problems = check(practice_run, per_layout)
        start = practice_run.start
        if practice_run.mode == "load" and start.index:
            opening = next((r for r in selected if r.mode == "load" and r.start.stage_list == start.stage_list
                            and r.start.index == 0), None)
            if opening:
                problems += same_as_opening(practice_run, {layout: results[(opening.name, layout)]
                                                           for layout in layouts}, per_layout)
        print(f"{'FAIL' if problems else 'ok  '} {practice_run.name}")
        for problem in problems:
            print(f"       {problem}")
        failures += bool(problems)
    counts = {mode: sum(r.mode == mode for r in selected) for mode in MODES}
    print(f"{len(selected) - failures}/{len(selected)} runs passed "
          f"({counts['load']} loads, {counts['clear']} boss clears, {counts['continue']} continues, "
          f"{counts['replay']} replays; "
          f"{' and '.join(layouts)} code)")
    return 1 if failures else 0


if __name__ == "__main__":
    raise SystemExit(main())
