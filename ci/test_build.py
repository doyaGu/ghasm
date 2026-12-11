"""Cross-platform build entry and tool discovery contracts."""

import importlib.util
import os
from pathlib import Path
import shutil
import subprocess
import sys
import tempfile
from types import SimpleNamespace
import unittest
from unittest import mock


ROOT = Path(__file__).resolve().parents[1]
spec = importlib.util.spec_from_file_location("ghasm_build", ROOT / "build.py")
build = importlib.util.module_from_spec(spec)
spec.loader.exec_module(build)


class BuildTest(unittest.TestCase):
    def test_explicit_paths_are_relative_to_the_checkout(self):
        self.assertEqual(build.project_command("m68k-elf-"), "m68k-elf-")
        relative = str(Path("cross tools") / "m68k-elf-")
        self.assertEqual(build.project_command(relative), str((ROOT / relative).resolve()))
        self.assertEqual(build.project_command("tools" + os.sep), str((ROOT / "tools").resolve()) + os.sep)

    def test_verify_preserves_argument_boundaries_and_uses_no_shell(self):
        with tempfile.TemporaryDirectory(prefix="cross tools ") as temp:
            root = Path(temp).resolve()
            compiler = str(root / "GNU tools" / "m68k-elf-")
            assembler = root / "Z80 tools" / "sjasm.exe"
            with mock.patch.object(build, "ROOT", root), \
                    mock.patch.object(build, "find_executable", return_value=assembler), \
                    mock.patch.object(build.GnuTools, "from_prefix") as discover, \
                    mock.patch.object(build.subprocess, "run") as run:
                self.assertEqual(build.main(["verify", "--tool-prefix", compiler]), 0)
            discover.assert_called_once_with(compiler)
            commands = [call.args[0] for call in run.call_args_list]
            self.assertEqual(commands[0][0], str(assembler))
            gas = next(c for c in commands if len(c) > 1 and c[1] == "tools/gas_build.py")
            self.assertEqual(gas[gas.index("--tool-prefix") + 1], compiler)
            self.assertNotIn("--sgdk", gas)
            self.assertEqual(commands[-1][1], "tools/audit_offline_build.py")
            for call in run.call_args_list:
                self.assertIs(call.kwargs["shell"], False)
                self.assertEqual(call.kwargs["cwd"], root)

    def test_build_uses_relocatable_link_without_forced_padding(self):
        with tempfile.TemporaryDirectory(prefix="cross tools ") as temp:
            root = Path(temp).resolve()
            compiler = str(root / "GNU tools" / "m68k-elf-")
            assembler = root / "Z80 tools" / "sjasm.exe"
            with mock.patch.object(build, "ROOT", root), \
                    mock.patch.object(build, "find_executable", return_value=assembler), \
                    mock.patch.object(build.GnuTools, "from_prefix"), \
                    mock.patch.object(build.subprocess, "run") as run:
                self.assertEqual(build.main(["build", "--tool-prefix", compiler]), 0)
            commands = [call.args[0] for call in run.call_args_list]
            gas = next(c for c in commands if len(c) > 1 and c[1] == "tools/gas_build.py")
            self.assertIn("--relocatable", gas)
            self.assertIn("--no-external-provide", gas)
            self.assertIn("--offline", gas)
            self.assertNotIn("--pad-before", gas)
            self.assertEqual(commands[-1][1], "tools/gas_build.py")

    @unittest.skipUnless(shutil.which("m68k-elf-as") and shutil.which("m68k-elf-ld"),
                         "requires GNU m68k binutils")
    def test_relocated_sprite_bank_stays_in_one_dma_window(self):
        from tools.gnu_toolchain import GnuModuleSpec, _group_linker_script

        bank = ".rom.resource.shared_cached_sprite_tile_bank_b"
        with tempfile.TemporaryDirectory() as temp:
            work = Path(temp)
            source = work / "tiles.s"
            source.write_text(f'.section {bank},"a"\n.space 512\n', encoding="ascii")
            subprocess.run(["m68k-elf-as", "-o", "tiles.o", source], cwd=work, check=True)
            for start, expected in ((0x1FE00, 0x1FE00), (0x1FE02, 0x20000),
                                    (0x20000, 0x20000), (0x20200, 0x20200)):
                with self.subTest(start=start):
                    spec = GnuModuleSpec(source, bank, start, 512)
                    script = _group_linker_script((spec,), relocatable=True)
                    script += f'ASSERT(ADDR({bank}) == {expected}, "bad placement")\n'
                    (work / "test.ld").write_text(script, encoding="ascii")
                    subprocess.run(["m68k-elf-ld", "-T", "test.ld", "-o", "tiles.elf",
                                    "tiles.o"], cwd=work, check=True)

    def test_relocatable_linker_script_aligns_dpcm_bank_across_32k_boundary(self):
        sys.path.insert(0, str(ROOT / "src"))
        from tools.gnu_toolchain import GnuModuleSpec, _group_linker_script

        specs = (
            GnuModuleSpec(Path("a.s"), ".rom.code", 0x000000, 0x078914),
            GnuModuleSpec(
                Path("b.s"),
                ".rom.resource.main_rom_dpcm_sample_bank",
                0x078914,
                0x0076EC,
            ),
        )
        script = _group_linker_script(specs, relocatable=True)
        self.assertIn("__dpcm_bank_lma_raw = LOADADDR(.rom.code) + SIZEOF(.rom.code);", script)
        self.assertIn("(__dpcm_bank_lma_raw + 0x76EC - 1) >> 15", script)
        self.assertIn(".rom.resource.main_rom_dpcm_sample_bank __dpcm_bank_lma :", script)
        self.assertNotIn(".rodata.golden_silver_scale_series", script)

    def test_relocatable_linker_script_places_golden_silver_scale_series_before_dpcm_bank(self):
        sys.path.insert(0, str(ROOT / "src"))
        from tools.gnu_toolchain import GnuModuleSpec, _group_linker_script

        specs = (
            GnuModuleSpec(
                Path("gs.s"),
                ".rom.final_stage_golden_silver_combat_family",
                0x05F3B4,
                0x00297E,
            ),
            GnuModuleSpec(
                Path("sound.s"),
                ".rom.resource.main_sound_bank_payload",
                0x069128,
                0x00F7EC,
            ),
            GnuModuleSpec(
                Path("dpcm.s"),
                ".rom.resource.main_rom_dpcm_sample_bank",
                0x078914,
                0x0076EC,
            ),
        )
        script = _group_linker_script(specs, relocatable=True)
        self.assertIn(
            ".rodata.golden_silver_scale_series "
            "(((LOADADDR(.rom.resource.main_sound_bank_payload) + "
            "SIZEOF(.rom.resource.main_sound_bank_payload)) + 1) & ~1) :",
            script,
        )
        self.assertIn(
            'ASSERT((ADDR(.rodata.golden_silver_scale_series) & 1) == 0, '
            '".rodata.golden_silver_scale_series must be word-aligned")',
            script,
        )
        self.assertIn(
            "ASSERT((ADDR(.rodata.golden_silver_scale_series) >> 17) == "
            "((ADDR(.rodata.golden_silver_scale_series) + "
            "SIZEOF(.rodata.golden_silver_scale_series) - 1) >> 17), "
            '".rodata.golden_silver_scale_series crosses 128 KiB VDP DMA boundary")',
            script,
        )
        self.assertIn(
            "__dpcm_bank_lma_raw = LOADADDR(.rodata.golden_silver_scale_series) + "
            "SIZEOF(.rodata.golden_silver_scale_series);",
            script,
        )
        self.assertLess(
            script.index(".rodata.golden_silver_scale_series"),
            script.index("__dpcm_bank_lma_raw"),
        )

    def _gas_command(self, *arguments):
        with tempfile.TemporaryDirectory(prefix="cross tools ") as temp:
            root = Path(temp).resolve()
            assembler = root / "sjasm"
            with mock.patch.object(build, "ROOT", root), \
                    mock.patch.object(build, "find_executable", return_value=assembler), \
                    mock.patch.object(build.GnuTools, "from_prefix"), \
                    mock.patch.object(build.subprocess, "run") as run:
                self.assertEqual(build.main([*arguments, "--tool-prefix", "m68k-elf-"]), 0)
        commands = [call.args[0] for call in run.call_args_list]
        return commands, next(c for c in commands if len(c) > 1 and c[1] == "tools/gas_build.py")

    def test_build_enables_every_enhancement_by_default(self):
        commands, gas = self._gas_command("build")
        for name in ("GH_OPTIMIZE", "GH_HD_PCM", "GH_PER_STAGE_SAMPLES"):
            self.assertIn(f"--define={name}=1", gas)
        self.assertIn("--expansion-bank", gas)
        self.assertIn("asm/sound/z80_hd_pcm_driver.z80", commands[3] + commands[4] + commands[5])
        self.assertTrue(any(c[1:2] == ["tools/gfx_mod_pipeline.py"] for c in commands))

    def test_vanilla_and_verify_build_the_original_layout(self):
        for arguments in (("build", "--vanilla"), ("verify",), ("verify", "--optimize")):
            with self.subTest(arguments=arguments):
                commands, gas = self._gas_command(*arguments)
                for name in ("GH_OPTIMIZE", "GH_HD_PCM", "GH_PER_STAGE_SAMPLES"):
                    self.assertIn(f"--define={name}=0", gas)
                self.assertNotIn("--relocatable", gas)
                self.assertNotIn("--expansion-bank", gas)
                self.assertFalse(any(c[1:2] in (["tools/gfx_mod_pipeline.py"], ["tools/hd_pcm_pipeline.py"])
                                     for c in commands))
                sjasm = [c for c in commands if c[0].endswith("sjasm")]
                self.assertEqual(sjasm[-1][3], "asm/sound/z80_driver.z80")

    def test_bug_fixes_default_on_and_can_be_skipped_one_by_one(self):
        from tools.enhancements import BUG_FIXES, fix_switch

        _, gas = self._gas_command("build")
        for name in BUG_FIXES:
            self.assertIn(f"--define={fix_switch(name)}=1", gas)
        _, gas = self._gas_command("build", "--skip-fix", "expert-rank", "--skip-fix", "pool-bound")
        self.assertIn("--define=GH_FIX_EXPERT_RANK=0", gas)
        self.assertIn("--define=GH_FIX_POOL_BOUND=0", gas)
        self.assertIn("--define=GH_FIX_SHARED_SCORE=1", gas)
        for arguments in (("build", "--no-bug-fixes"), ("build", "--vanilla"), ("verify",)):
            with self.subTest(arguments=arguments):
                _, gas = self._gas_command(*arguments)
                for name in BUG_FIXES:
                    self.assertIn(f"--define={fix_switch(name)}=0", gas)
                self.assertNotIn("--modified-fixed-layout", gas)

    def test_practice_is_off_by_default_and_needs_the_relocatable_layout(self):
        commands, gas = self._gas_command("build", "--no-extra-controls")
        self.assertIn("--define=GH_PRACTICE=0", gas)
        self.assertNotIn("--expansion-module", gas)
        pack = next(c for c in commands if c[1:2] == ["tools/hd_pcm_pipeline.py"])
        self.assertNotIn("--bank-size", pack)

        commands, gas = self._gas_command("build", "--practice", "--no-extra-controls")
        self.assertIn("--define=GH_PRACTICE=1", gas)
        module = gas[gas.index("--expansion-module") + 1]
        self.assertEqual(module, "extra/practice/practice.s,.rom.extra_code,0x1E0000,0x20000")
        pack = next(c for c in commands if c[1:2] == ["tools/hd_pcm_pipeline.py"])
        self.assertEqual(int(pack[pack.index("--bank-size") + 1], 0), 0xE0000)

        _, gas = self._gas_command("build", "--practice", "--no-optimize", "--no-hd-pcm", "--no-extra-controls")
        self.assertIn("--relocatable", gas)
        self.assertIn("extra/practice/practice.s,.rom.extra_code,0x110000,0x20000", gas)

        for arguments in (("build", "--practice", "--vanilla"), ("verify", "--practice")):
            with self.subTest(arguments=arguments):
                _, gas = self._gas_command(*arguments)
                self.assertIn("--define=GH_PRACTICE=0", gas)
                self.assertNotIn("--expansion-module", gas)

    def test_extra_controls_default_on_and_take_the_last_4k_of_the_extra_code_area(self):
        def modules(gas):
            return [gas[i + 1] for i, a in enumerate(gas) if a == "--expansion-module"]

        controls = "extra/controls/extra_controls.s,.rom.extra_controls,0x{:X},0x1000"
        commands, gas = self._gas_command("build")
        self.assertIn("--define=GH_EXTRA_CONTROLS=1", gas)
        self.assertEqual(modules(gas), [controls.format(0x1FF000)])
        pack = next(c for c in commands if c[1:2] == ["tools/hd_pcm_pipeline.py"])
        self.assertEqual(int(pack[pack.index("--bank-size") + 1], 0), 0xFF000)

        commands, gas = self._gas_command("build", "--practice")
        self.assertEqual(modules(gas), ["extra/practice/practice.s,.rom.extra_code,0x1E0000,0x1F000",
                                        controls.format(0x1FF000)])
        pack = next(c for c in commands if c[1:2] == ["tools/hd_pcm_pipeline.py"])
        self.assertEqual(int(pack[pack.index("--bank-size") + 1], 0), 0xE0000)

        _, gas = self._gas_command("build", "--no-optimize", "--no-hd-pcm")
        self.assertIn("--relocatable", gas)
        self.assertEqual(modules(gas), [controls.format(0x12F000)])

        for arguments in (("build", "--no-extra-controls"), ("build", "--vanilla"), ("verify",)):
            with self.subTest(arguments=arguments):
                _, gas = self._gas_command(*arguments)
                self.assertIn("--define=GH_EXTRA_CONTROLS=0", gas)
                self.assertNotIn(controls.format(0x1FF000), gas)

    def test_save_settings_is_off_by_default_and_sits_below_the_extra_controls(self):
        def modules(gas):
            return [gas[i + 1] for i, a in enumerate(gas) if a == "--expansion-module"]

        save = "extra/save/save_settings.s,.rom.save_settings,0x{:X},0x1000"
        controls = "extra/controls/extra_controls.s,.rom.extra_controls,0x{:X},0x1000"
        _, gas = self._gas_command("build")
        self.assertIn("--define=GH_SAVE_SETTINGS=0", gas)
        self.assertNotIn(save.format(0x1FE000), modules(gas))

        commands, gas = self._gas_command("build", "--save-settings")
        self.assertIn("--define=GH_SAVE_SETTINGS=1", gas)
        self.assertEqual(modules(gas), [controls.format(0x1FF000), save.format(0x1FE000)])
        pack = next(c for c in commands if c[1:2] == ["tools/hd_pcm_pipeline.py"])
        self.assertEqual(int(pack[pack.index("--bank-size") + 1], 0), 0xFE000)

        _, gas = self._gas_command("build", "--save-settings", "--practice")
        self.assertEqual(modules(gas), ["extra/practice/practice.s,.rom.extra_code,0x1E0000,0x1E000",
                                        controls.format(0x1FF000), save.format(0x1FE000)])

        # Alone, it takes the area's last 4 KiB and makes even the vanilla code relocatable.
        _, gas = self._gas_command("build", "--save-settings", "--no-optimize", "--no-hd-pcm",
                                   "--no-extra-controls")
        self.assertIn("--relocatable", gas)
        self.assertIn("--define=GH_RELOCATED=1", gas)
        self.assertEqual(modules(gas), [save.format(0x12F000)])

        for arguments in (("build", "--save-settings", "--vanilla"), ("verify", "--save-settings")):
            with self.subTest(arguments=arguments):
                _, gas = self._gas_command(*arguments)
                self.assertIn("--define=GH_SAVE_SETTINGS=0", gas)
                self.assertEqual(modules(gas), [])

    def test_pal_tempo_is_on_by_default_and_needs_the_relocatable_layout(self):
        _, gas = self._gas_command("build")
        self.assertIn("--define=GH_PAL_TEMPO=1", gas)
        _, gas = self._gas_command("build", "--no-optimize", "--no-hd-pcm", "--no-extra-controls")
        self.assertIn("--define=GH_PAL_TEMPO=1", gas)
        self.assertIn("--relocatable", gas)
        for arguments in (("build", "--no-pal-tempo"), ("build", "--vanilla"), ("verify",)):
            with self.subTest(arguments=arguments):
                _, gas = self._gas_command(*arguments)
                self.assertIn("--define=GH_PAL_TEMPO=0", gas)

    def test_relocated_define_follows_the_link_mode(self):
        for arguments, relocated in ((("build",), 1), (("build", "--vanilla"), 0), (("verify",), 0),
                                     (("build", "--no-optimize", "--no-hd-pcm", "--no-extra-controls",
                                       "--no-pal-tempo"), 0),
                                     (("build", "--no-optimize", "--no-hd-pcm", "--no-extra-controls"), 1),
                                     (("build", "--no-hd-pcm", "--no-extra-controls"), 1),
                                     (("build", "--vanilla", "--practice"), 0),
                                     (("reloc", "--vanilla"), 1)):
            with self.subTest(arguments=arguments):
                _, gas = self._gas_command(*arguments)
                self.assertIn(f"--define=GH_RELOCATED={relocated}", gas)
                self.assertEqual("--relocatable" in gas, bool(relocated))

    def test_bug_fixes_in_the_vanilla_layout_keep_fixed_addresses(self):
        _, gas = self._gas_command("build", "--no-optimize", "--no-hd-pcm", "--no-extra-controls",
                                   "--no-pal-tempo")
        self.assertNotIn("--relocatable", gas)
        self.assertIn("--modified-fixed-layout", gas)

    def test_check_fixes_builds_original_and_fixed_in_both_layouts(self):
        args = build.argparse.Namespace(config="config/rom.toml", manifest="config/segments.toml",
                                        sjasm="sjasm", sgdk=None, tool_prefix="m68k-elf-", mame="mame")
        with tempfile.TemporaryDirectory() as temp, \
                mock.patch.object(build, "ROOT", Path(temp)), \
                mock.patch.object(build, "find_executable", return_value=Path("/bin/tool")), \
                mock.patch.object(build, "main", return_value=0) as inner, \
                mock.patch.object(build.subprocess, "run") as nm, \
                mock.patch.object(build, "python") as tool:
            nm.return_value.stdout = "00000200 T Start\n"
            self.assertEqual(build.check_fixes(args, ["--tool-prefix", "m68k-elf-"]), 0)
            listings = sorted(p.name for p in (Path(temp) / "build/check-fixes").glob("*.nm"))
        builds = [call.args[0] for call in inner.call_args_list]
        self.assertEqual(len(builds), 4)
        for argv in builds:
            self.assertEqual(argv[0], "build")
            self.assertIn("--no-hd-pcm", argv)
            self.assertIn("--no-gfx-mod", argv)
            self.assertIn("--no-region-free", argv)
            self.assertIn("--no-extra-controls", argv)
            self.assertIn("--no-pal-tempo", argv)
        outputs = [argv[argv.index("--rom-output") + 1] for argv in builds]
        self.assertEqual([Path(o).name for o in outputs],
                         ["vanilla-original.bin", "vanilla-fixed.bin", "optimized-original.bin", "optimized-fixed.bin"])
        self.assertIn("--no-optimize", builds[0])
        self.assertIn("--no-bug-fixes", builds[0])
        self.assertNotIn("--no-bug-fixes", builds[3])
        self.assertNotIn("--no-optimize", builds[3])
        self.assertEqual(listings, ["optimized-fixed.nm", "optimized-original.nm",
                                    "vanilla-fixed.nm", "vanilla-original.nm"])
        self.assertEqual(tool.call_args.args[0], "tools/check_bug_fixes.py")

    def test_check_practice_builds_practice_roms_in_both_layouts(self):
        args = build.argparse.Namespace(config="config/rom.toml", manifest="config/segments.toml",
                                        sjasm="sjasm", sgdk=None, tool_prefix="m68k-elf-", mame="mame")
        with tempfile.TemporaryDirectory() as temp, \
                mock.patch.object(build, "ROOT", Path(temp)), \
                mock.patch.object(build, "find_executable", return_value=Path("/bin/tool")), \
                mock.patch.object(build, "main", return_value=0) as inner, \
                mock.patch.object(build.subprocess, "run") as nm, \
                mock.patch.object(build, "python") as tool:
            nm.return_value.stdout = "00000200 T Start\n"
            self.assertEqual(build.check_practice(args, ["--tool-prefix", "m68k-elf-"]), 0)
            listings = sorted(p.name for p in (Path(temp) / "build/check-practice").glob("*.nm"))
        builds = [call.args[0] for call in inner.call_args_list]
        self.assertEqual(len(builds), 2)
        for argv in builds:
            self.assertEqual(argv[0], "build")
            self.assertIn("--practice", argv)
        self.assertEqual([Path(argv[argv.index("--rom-output") + 1]).name for argv in builds],
                         ["vanilla.bin", "optimized.bin"])
        self.assertIn("--no-optimize", builds[0])
        self.assertNotIn("--no-optimize", builds[1])
        self.assertEqual(listings, ["optimized.nm", "vanilla.nm"])
        self.assertEqual(tool.call_args.args[0], "tools/check_practice.py")

    def test_region_free_defaults_on_and_language_follows_the_console(self):
        _, gas = self._gas_command("build")
        self.assertIn("--define=GH_REGION_FREE=1", gas)
        self.assertIn("--define=GH_LANGUAGE=0", gas)
        for language, value in (("auto", 0), ("english", 1), ("japanese", 2)):
            with self.subTest(language=language):
                _, gas = self._gas_command("build", "--language", language)
                self.assertIn(f"--define=GH_LANGUAGE={value}", gas)
        for arguments in (("build", "--vanilla"), ("verify",), ("verify", "--language", "japanese")):
            with self.subTest(arguments=arguments):
                _, gas = self._gas_command(*arguments)
                self.assertIn("--define=GH_REGION_FREE=0", gas)
                self.assertIn("--define=GH_LANGUAGE=0", gas)

    def test_region_switches_in_the_vanilla_layout_keep_fixed_addresses(self):
        vanilla_code = ("build", "--no-optimize", "--no-hd-pcm", "--no-bug-fixes", "--no-extra-controls",
                        "--no-pal-tempo")
        for extra, modified in (((), True), (("--no-region-free",), False),
                                (("--no-region-free", "--language", "english"), True)):
            with self.subTest(extra=extra):
                _, gas = self._gas_command(*vanilla_code, *extra)
                self.assertNotIn("--relocatable", gas)
                self.assertEqual("--modified-fixed-layout" in gas, modified)

    def test_unknown_language_is_rejected(self):
        with self.assertRaises(SystemExit):
            build.main(["build", "--language", "klingon"])

    def test_unknown_fix_name_is_rejected(self):
        with self.assertRaises(SystemExit):
            build.main(["build", "--skip-fix", "no-such-fix"])

    def test_per_stage_samples_need_hd_pcm_and_hd_pcm_alone_relaxes_dpcm_window(self):
        _, gas = self._gas_command("build", "--no-hd-pcm")
        self.assertIn("--define=GH_PER_STAGE_SAMPLES=0", gas)
        self.assertIn("--define=GH_OPTIMIZE=1", gas)
        self.assertNotIn("--expansion-bank", gas)
        self.assertNotIn("--no-dpcm-window-alignment", gas)
        _, gas = self._gas_command("build", "--no-optimize")
        self.assertIn("--relocatable", gas)
        self.assertIn("--no-dpcm-window-alignment", gas)

    def test_relocatable_link_discards_tail_padding_only_with_a_pinned_bank(self):
        sys.path.insert(0, str(ROOT / "src"))
        from tools.gnu_toolchain import GnuModuleSpec, _group_linker_script

        base = (
            GnuModuleSpec(Path("a.s"), ".rom.code", 0x000000, 0x0FFF50),
            GnuModuleSpec(Path("p.asm"), ".rom.resource.rom_tail_padding", 0x0FFF50, 0x0000B0),
        )
        script = _group_linker_script(base, relocatable=True)
        self.assertNotIn("*(.rom.resource.rom_tail_padding) }", script)
        bank = GnuModuleSpec(Path("h.bin"), ".rom.hd_pcm_bank", 0x100000, 0x100000)
        script = _group_linker_script((*base, bank), relocatable=True)
        self.assertIn("/DISCARD/ : { *(.rom.resource.rom_tail_padding) }", script)
        self.assertIn("ASSERT((LOADADDR(.rom.code) + SIZEOF(.rom.code)) <= 0x00100000", script)

    def test_dpcm_window_alignment_can_be_disabled(self):
        sys.path.insert(0, str(ROOT / "src"))
        from tools.gnu_toolchain import GnuModuleSpec, _group_linker_script

        specs = (
            GnuModuleSpec(Path("a.s"), ".rom.code", 0x000000, 0x078914),
            GnuModuleSpec(Path("b.s"), ".rom.resource.main_rom_dpcm_sample_bank", 0x078914, 0x0076EC),
        )
        script = _group_linker_script(specs, relocatable=True, dpcm_window_alignment=False)
        self.assertNotIn("__dpcm_bank_lma", script)

    def test_failed_build_step_stops_later_steps(self):
        with mock.patch.object(build, "run", side_effect=subprocess.CalledProcessError(7, ["tool"])) as run:
            self.assertEqual(build.main(["import-assets"]), 7)
        self.assertEqual(run.call_count, 1)

    def test_entry_works_from_an_unrelated_working_directory(self):
        with tempfile.TemporaryDirectory(prefix="outside project ") as temp:
            result = subprocess.run(
                [sys.executable, str(ROOT / "build.py"), "check-symbols"],
                cwd=temp, capture_output=True, check=False,
            )
        self.assertEqual(result.returncode, 0, result.stderr)

    def test_default_gnu_cli_reports_path_tools_without_local_configuration(self):
        with tempfile.TemporaryDirectory() as temp:
            result = subprocess.run(
                [sys.executable, str(ROOT / "tools/gas_build.py"), "--accepted-root", temp,
                 "--offline", "--rom-output", str(Path(temp) / "game.bin")],
                cwd=temp, env={**os.environ, "PATH": ""}, capture_output=True, check=False,
            )
        self.assertEqual(result.returncode, 2)
        self.assertIn(b"GNU m68k toolchain is incomplete; missing: m68k-elf-gcc", result.stdout)

    def test_windows_extension_fallback_for_python_311(self):
        found = {"cross tools/compiler.exe": str(ROOT / "compiler.exe")}
        with mock.patch("tools.gnu_toolchain.os", SimpleNamespace(name="nt")), \
                mock.patch("tools.gnu_toolchain.shutil.which", side_effect=found.get):
            self.assertEqual(build.find_executable("cross tools/compiler"), ROOT / "compiler.exe")

    @unittest.skipUnless(os.name == "nt", "requires Windows executable lookup")
    def test_windows_finds_an_executable_path_without_its_extension(self):
        with tempfile.TemporaryDirectory(prefix="cross tools ") as temp:
            executable = Path(temp) / "python.exe"
            shutil.copyfile(sys.executable, executable)
            self.assertEqual(build.find_executable(str(executable.with_suffix(""))), executable.resolve())

    def test_clean_keeps_local_source_assets(self):
        with tempfile.TemporaryDirectory() as temp:
            root = Path(temp)
            (root / "build").mkdir()
            (root / "build/output.txt").write_text("output", encoding="utf-8")
            (root / "assets").mkdir()
            with mock.patch.object(build, "ROOT", root):
                self.assertEqual(build.main(["clean"]), 0)
            self.assertFalse((root / "build").exists())
            self.assertTrue((root / "assets").is_dir())

    def test_git_checkout_preserves_authored_bytes_with_autocrlf_enabled(self):
        with tempfile.TemporaryDirectory() as temp:
            root = Path(temp)
            subprocess.run(["git", "init", "-q"], cwd=root, check=True, capture_output=True)
            shutil.copyfile(ROOT / ".gitattributes", root / ".gitattributes")
            source = b"; legacy line\r\n; newer line\n"
            (root / "mixed.s").write_bytes(source)
            subprocess.run(["git", "add", "--", ".gitattributes", "mixed.s"], cwd=root, check=True)
            destination = root / "checkout"
            subprocess.run(
                ["git", "-c", "core.autocrlf=true", "checkout-index", "--all",
                 "--prefix=" + destination.as_posix() + "/"],
                cwd=root, check=True, capture_output=True,
            )
            self.assertEqual((destination / "mixed.s").read_bytes(), source)

    def test_bulk_bank_header_accepts_moved_directory_with_matching_basename(self):
        from tools import resource_pipeline as rp

        bank = SimpleNamespace(
            module_source="asm/data/sprites/shared_cached_sprite_tile_bank_a.asm",
            segments=(object(),),
        )
        base_doc = {
            "format": "raw-tiles-v1",
            "module": "asm/data/shared_cached_sprite_tile_bank_a.asm",
            "atlas": "tiles.png",
            "atlas_columns": rp.BULK_GRAPHICS_ATLAS_COLUMNS,
            "preview_palette": [f"0x{word:04X}" for word in rp.TILE_INDEX_PREVIEW_PALETTE],
            "streams": [{"name": "entry_0"}],
        }
        streams = rp._validate_bulk_bank_header(
            Path("bank.json"), base_doc, bank, format_name="raw-tiles-v1"
        )
        self.assertEqual(streams, base_doc["streams"])

        for bad_module in ("asm/data/sprites/other_bank.asm", None, 123):
            bad_doc = {**base_doc, "module": bad_module}
            with self.assertRaises(rp.ResourcePipelineError):
                rp._validate_bulk_bank_header(
                    Path("bank.json"), bad_doc, bank, format_name="raw-tiles-v1"
                )


if __name__ == "__main__":
    unittest.main()
