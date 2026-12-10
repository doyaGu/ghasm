"""Build-mode source selection for the optional enhancement switches."""

from pathlib import Path
import sys
import unittest

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "src"))

from tools.enhancements import ALL_ENABLED, VANILLA, select_source  # noqa: E402


SOURCE = """\
Shared:
    .if GH_OPTIMIZE
Fast:
    bra.s  Shared
    .else
Slow:
    bra.w  Shared
    .endif
    .if GH_HD_PCM
    .if GH_PER_STAGE_SAMPLES
Tables:
    .endif
    .endif
    .if GH_OPTIMIZE == 0
VanillaOnly:
    .endif
    .if .-Shared != 4
    .error "size"
    .endif
"""


def labels(text):
    return [line[:-1] for line in text.splitlines() if line.endswith(":")]


class SelectSourceTest(unittest.TestCase):
    def test_each_mode_keeps_only_its_branch(self):
        self.assertEqual(labels(select_source(SOURCE, VANILLA)), ["Shared", "Slow", "VanillaOnly"])
        self.assertEqual(labels(select_source(SOURCE, ALL_ENABLED)), ["Shared", "Fast", "Tables"])
        hd_only = {**VANILLA, "GH_HD_PCM": 1}
        self.assertEqual(labels(select_source(SOURCE, hd_only)), ["Shared", "Slow", "VanillaOnly"])

    def test_line_numbers_and_other_conditions_are_preserved(self):
        selected = select_source(SOURCE, VANILLA)
        self.assertEqual(len(selected.splitlines()), len(SOURCE.splitlines()))
        self.assertIn('    .error "size"', selected)

    def test_unterminated_block_is_an_error(self):
        with self.assertRaises(ValueError):
            select_source("    .if GH_OPTIMIZE\nLabel:\n", VANILLA)

    def test_repository_sources_have_balanced_blocks(self):
        for path in sorted((ROOT / "asm").rglob("*.s")) + sorted((ROOT / "asm").rglob("*.inc")):
            text = path.read_text(encoding="latin-1")
            if "GH_" in text:
                with self.subTest(path=path.relative_to(ROOT).as_posix()):
                    select_source(text, VANILLA)
                    select_source(text, ALL_ENABLED)


if __name__ == "__main__":
    unittest.main()
