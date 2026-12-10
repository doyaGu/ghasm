"""MAME bug-fix scenario definitions and result checks (no MAME or ROM needed)."""

from pathlib import Path
import sys
import unittest

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "src"))

from tools.bug_fix_checks import (  # noqa: E402
    NONZERO, SCENARIOS, STUB, check, load_nm_symbols, lua_script, parse_results, patched_rom,
)
from tools.enhancements import BUG_FIXES  # noqa: E402


class _AnySymbol(dict):
    """Every name resolves, so scenarios can be rendered without a build."""

    def __contains__(self, name):
        return True

    def __getitem__(self, name):
        return 0x100 + (sum(map(ord, name)) & 0xFF) * 2


def scenario(name):
    return next(s for s in SCENARIOS if s.name == name)


class ScenarioListTest(unittest.TestCase):
    def test_every_fix_has_a_bug_scenario(self):
        covered = {s.fix for s in SCENARIOS if s.kind == "bug"}
        self.assertEqual(covered, set(BUG_FIXES))

    def test_every_fix_with_a_condition_has_a_control(self):
        controlled = {s.fix for s in SCENARIOS if s.kind == "control"}
        # The Seven Force fix only changes a loop count; there is no other case to keep.
        self.assertEqual(set(BUG_FIXES) - controlled, {"seven-force-cleanup"})

    def test_names_are_unique_and_kinds_known(self):
        names = [s.name for s in SCENARIOS]
        self.assertEqual(len(names), len(set(names)))
        self.assertTrue(all(s.kind in ("bug", "control") for s in SCENARIOS))

    def test_bug_scenarios_expect_different_results(self):
        for s in SCENARIOS:
            if s.kind == "bug":
                with self.subTest(s.name):
                    self.assertNotEqual(dict(s.original), dict(s.fixed))

    def test_every_scenario_renders(self):
        for s in SCENARIOS:
            with self.subTest(s.name):
                lua = lua_script(s, _AnySymbol())
                self.assertIn(f"mem:write_u16(0x{STUB:X}, 0x4EB9)", lua)
                self.assertIn('cpu.state["SR"].value = 0x2700', lua)
                self.assertNotRegex(lua, r"\{\w+\}")


class ResultCheckTest(unittest.TestCase):
    def test_bug_scenario_passes_only_when_both_sides_match(self):
        s = scenario("stage_select_2p")
        self.assertEqual(check(s, {"offset": 8}, {"offset": 4}), [])
        self.assertTrue(check(s, {"offset": 8}, {"offset": 8}))
        self.assertTrue(check(s, {"offset": 4}, {"offset": 4}))

    def test_control_requires_matching_builds(self):
        s = scenario("sprite_room_p1")
        self.assertEqual(check(s, {"cached": 0xD8398}, {"cached": 0xD8398}), [])
        self.assertTrue(check(s, {"cached": 0xD8398}, {"cached": 0xD8400}))
        self.assertTrue(check(s, {"cached": 0}, {"cached": 0}))

    def test_nonzero_expectation_and_timeouts(self):
        s = scenario("sprite_full_p1")
        self.assertEqual(s.original["cached"], NONZERO)
        self.assertEqual(check(s, {"cached": 0x1234}, {"cached": 0}), [])
        self.assertTrue(check(s, {"TIMEOUT": 1}, {"cached": 0}))
        self.assertTrue(check(s, {}, {"cached": 0}))

    def test_parse_and_symbols_and_patch(self):
        self.assertEqual(parse_results("x\nRESULT D0=1F\nRESULT CCR=4\n"), {"D0": 0x1F, "CCR": 4})
        self.assertEqual(load_nm_symbols("00000010 t A\n00000020 t A\nffffa284 a B\n"),
                         {"A": 0x10, "B": 0xFFFFA284})
        s = scenario("hang_upper_probe")
        rom = patched_rom(bytes(0x400), s, _AnySymbol())
        self.assertEqual(rom.count(bytes.fromhex("00fffd80")), 1)
        self.assertEqual(rom.count(bytes.fromhex("00fffd90")), 1)


if __name__ == "__main__":
    unittest.main()
