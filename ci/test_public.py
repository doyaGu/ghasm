"""Regression cases for public source checks; standard library only."""

from pathlib import Path
import subprocess
import tempfile
import unittest

from check_public import check_cli_imports, check_file, check_tracked_files


class PublicChecksTest(unittest.TestCase):
    def test_source_and_asset_markers_are_allowed(self):
        for name in ("asm/system/header.s", "assets/source/README.md", "assets/extracted/.gitkeep"):
            self.assertEqual(check_file(name, b"; source\n"), [])

    def test_local_assets_and_outputs_are_rejected_even_when_plain_text(self):
        for name in ("rom/game.txt", "assets/source/map.json", "assets/generated/font.txt", "build/map.txt"):
            with self.subTest(name=name):
                self.assertTrue(check_file(name, b"plain text\n"))

    def test_binary_suffix_and_disguised_rom_are_rejected(self):
        self.assertTrue(check_file("sample.wav", b"data"))
        self.assertTrue(check_file("README.md", bytes(0x100) + b"SEGA" + bytes(0x100)))

    def test_shell_path_separator_is_not_a_windows_drive(self):
        self.assertEqual(
            check_file("README.md", b'export PATH="/opt/cross/bin:/opt/sjasm/bin:$PATH"\n'), []
        )

    def test_sibling_tool_checkout_defaults_are_rejected(self):
        source = b'default="' + b"../" + b"tools/" + b'sdk"'
        self.assertTrue(check_file("tools/gas_build.py", source))

    def test_sensitive_values_are_detected_without_echoing_them(self):
        candidates = [
            b"gh" + b"p_" + b"a" * 36,
            b"-----BEGIN " + b"OPENSSH PRIVATE KEY-----",
            b"/Us" + b"ers/example/private",
            b"/ho" + b"me/example/private",
            b"C:" + bytes([92]) + b"private",
        ]
        for candidate in candidates:
            with self.subTest(candidate_length=len(candidate)):
                problems = check_file("config.txt", b"safe\n" + candidate)
                self.assertTrue(problems)
                self.assertTrue(all("config.txt:2:" in item for item in problems))
                self.assertNotIn(candidate.decode(), "\n".join(problems))

    def test_git_tracked_asset_is_checked_but_untracked_local_asset_is_not(self):
        with tempfile.TemporaryDirectory() as temp:
            root = Path(temp)
            subprocess.run(["git", "init", "-q"], cwd=root, check=True, capture_output=True)
            asset = root / "assets/source/map.json"
            asset.parent.mkdir(parents=True)
            asset.write_text("{}\n", encoding="utf-8")
            self.assertEqual(check_tracked_files(root), (0, []))
            subprocess.run(["git", "add", "--", "assets/source/map.json"], cwd=root, check=True)
            count, problems = check_tracked_files(root)
            self.assertEqual(count, 1)
            self.assertTrue(problems)

    def test_cli_import_failure_is_reported_without_exposing_output(self):
        with tempfile.TemporaryDirectory() as temp:
            root = Path(temp)
            tools = root / "tools"
            tools.mkdir()
            (tools / "broken.py").write_text("import missing_public_dependency\n", encoding="utf-8")
            self.assertEqual(check_cli_imports(root), ["tools/broken.py: --help failed (exit 1)"])


if __name__ == "__main__":
    unittest.main()
