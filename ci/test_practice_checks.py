"""MAME practice-check definitions and result checks (no MAME or ROM needed)."""

from pathlib import Path
import sys
import unittest

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "src"))

from tools.practice_checks import (  # noqa: E402
    BOSS_STARTS, CONTINUE_STARTS, FINGERPRINT, REPLAY_PASSES, REPLAY_RUNS, Run, check, load_starts, lua_script,
    parse_starts, runs, same_as_opening,
)


class _AnySymbol(dict):
    """Every name resolves, so scripts can be rendered without a build."""

    def __contains__(self, name):
        return True

    def __getitem__(self, name):
        return 0x100 + (sum(map(ord, name)) & 0xFF) * 2


STARTS = load_starts(ROOT)


def ok(**values):
    return {"status": 1, **values}


class StartListTest(unittest.TestCase):
    def test_every_stage_has_its_starts_in_menu_order(self):
        counts = {}
        for start in STARTS:
            counts.setdefault(start.stage, []).append(start.index)
        self.assertEqual(sorted(counts), list(range(7)))
        for indices in counts.values():
            self.assertEqual(indices, list(range(len(indices))))
            self.assertGreater(len(indices), 1)

    def test_every_boss_start_has_a_clear_run(self):
        texts = {s.text for s in STARTS}
        self.assertLessEqual(set(BOSS_STARTS), texts)
        self.assertEqual({r.start.text for r in runs(STARTS) if r.mode == "clear"}, set(BOSS_STARTS))
        # Forcing Guard Device's parts down does not end that fight.
        self.assertIn("Text_GuardDevice", texts)
        self.assertNotIn("Text_GuardDevice", BOSS_STARTS)

    def test_continue_starts_exist(self):
        pairs = {(s.stage_list, s.text) for s in STARTS}
        self.assertLessEqual(set(CONTINUE_STARTS), pairs)

    def test_every_replay_run_exists(self):
        replays = [r for r in runs(STARTS) if r.mode == "replay"]
        self.assertEqual([(r.start.stage_list, r.start.text, r.speed) for r in replays], list(REPLAY_RUNS))
        # at least one run at every SPEED value
        self.assertEqual({r.speed for r in replays}, {0, 1, 2})

    def test_parse_rejects_a_wrong_count(self):
        source = ("Practice_StartLists:\n    .4byte  Practice_StartsA\n"
                  "Practice_StartsA:\n    .2byte  2\n    start_entry Text_Opening, 0, 0\n")
        with self.assertRaises(ValueError):
            parse_starts(source)


class ScriptTest(unittest.TestCase):
    def test_every_run_renders(self):
        for run in runs(STARTS):
            for replay_pass in REPLAY_PASSES if run.mode == "replay" else ("",):
                with self.subTest(run=run.name, replay_pass=replay_pass):
                    text = lua_script(run, _AnySymbol(), replay_pass)
                    self.assertNotIn("@", text)
                    self.assertNotRegex(text, r"\{[A-Za-z_]")
                    self.assertIn(f'"{replay_pass or run.mode}"', text)

    def test_clear_scripts_carry_the_end_step(self):
        for run in runs(STARTS):
            if run.mode == "clear":
                expected = BOSS_STARTS[run.start.text]
                header = next(line for line in lua_script(run, _AnySymbol()).splitlines()
                              if line.startswith("local MODE, LIMIT, UPDATES, EXPECT"))
                self.assertTrue(header.endswith(f", {-1 if expected is None else expected}"), header)


class ResultCheckTest(unittest.TestCase):
    start = STARTS[1]

    def test_load_passes_when_layouts_agree(self):
        state = {key: 7 for key in FINGERPRINT}
        self.assertEqual(check(Run("load", self.start), {"vanilla": ok(**state), "optimized": ok(**state)}), [])

    def test_load_fails_when_layouts_differ(self):
        state = {key: 7 for key in FINGERPRINT}
        problems = check(Run("load", self.start), {"vanilla": ok(**state), "optimized": ok(**{**state, "camx": 8})})
        self.assertEqual(len(problems), 1)
        self.assertIn("camx", problems[0])

    def test_timeouts_and_game_overs_fail(self):
        for status, words in ((0xEE, "timed out"), (0xE1, "left gameplay"), (0xE2, "game over"), (None, "no result")):
            result = {} if status is None else {"status": status}
            problems = check(Run("clear", self.start), {"vanilla": result})
            self.assertEqual(len(problems), 1)
            self.assertIn(words, problems[0])

    def test_continue_must_return_to_the_same_step(self):
        same = ok(first_stage=2, first_step=0x10, again_stage=2, again_step=0x10)
        moved = ok(first_stage=2, first_step=0x10, again_stage=2, again_step=0x00)
        self.assertEqual(check(Run("continue", self.start), {"vanilla": same}), [])
        self.assertIn("step", check(Run("continue", self.start), {"vanilla": moved})[0])

    def test_a_later_start_must_differ_from_the_stage_opening(self):
        state = {key: 7 for key in FINGERPRINT}
        run = Run("load", self.start)
        self.assertEqual(len(same_as_opening(run, {"vanilla": ok(**state)}, {"vanilla": ok(**state)})), 1)
        self.assertEqual(same_as_opening(run, {"vanilla": ok(**state)}, {"vanilla": ok(**{**state, "step": 9})}), [])


def replayed(**changes):
    result = {f"{p}_status": 1 for p in REPLAY_PASSES}
    result.update(record_mode=0, play_mode=0, record_ticks=900, play_ticks=900, record_hash=5, play_hash=5)
    return {**result, **changes}


class ReplayCheckTest(unittest.TestCase):
    replay_run = Run("replay", STARTS[0])

    def test_passes_when_the_replay_repeats_the_recording(self):
        self.assertEqual(check(self.replay_run, {"vanilla": replayed(), "optimized": replayed()}), [])

    def test_fails_on_any_difference(self):
        for changes, words in (({"play_hash": 6}, "differs"), ({"play_ticks": 899}, "899 game updates"),
                               ({"record_ticks": 100, "play_ticks": 100}, "only 100"),
                               ({"play_mode": 2}, "still active"), ({"refuse_status": 0xE3}, "empty SRAM"),
                               ({"play_status": 0xE4}, "did not start"), ({"record_status": 0xEE}, "timed out")):
            with self.subTest(changes=changes):
                problems = check(self.replay_run, {"optimized": replayed(**changes)})
                self.assertEqual(len(problems), 1, problems)
                self.assertIn(words, problems[0])

    def test_a_missing_pass_fails(self):
        result = replayed()
        del result["play_status"]
        self.assertIn("no result", check(self.replay_run, {"vanilla": result})[0])

    def test_one_failed_layout_does_not_hide_the_other(self):
        problems = check(self.replay_run, {"vanilla": replayed(play_status=0xE4), "optimized": replayed(play_hash=6)})
        self.assertEqual(len(problems), 2, problems)


if __name__ == "__main__":
    unittest.main()
