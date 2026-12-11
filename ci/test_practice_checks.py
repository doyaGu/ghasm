"""MAME practice-check definitions and result checks (no MAME or ROM needed)."""

from pathlib import Path
import sys
import unittest

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "src"))

from tools.practice_checks import (  # noqa: E402
    BOSS_STARTS, CONTINUE_STARTS, FINGERPRINT, Run, check, load_starts, lua_script, parse_starts, runs,
    same_as_opening,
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

    def test_parse_rejects_a_wrong_count(self):
        source = ("Practice_StartLists:\n    .4byte  Practice_StartsA\n"
                  "Practice_StartsA:\n    .2byte  2\n    start_entry Text_Opening, 0, 0\n")
        with self.assertRaises(ValueError):
            parse_starts(source)


class ScriptTest(unittest.TestCase):
    def test_every_run_renders(self):
        for run in runs(STARTS):
            with self.subTest(run=run.name):
                text = lua_script(run, _AnySymbol())
                self.assertNotIn("@", text)
                self.assertNotRegex(text, r"\{[A-Za-z_]")
                self.assertIn(f'"{run.mode}"', text)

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


if __name__ == "__main__":
    unittest.main()
