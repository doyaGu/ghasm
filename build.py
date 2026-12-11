"""Build and check ghasm with Python on Windows, macOS and Linux."""

from __future__ import annotations

import argparse
import os
from pathlib import Path
import shutil
import subprocess
import sys


ROOT = Path(__file__).resolve().parent
sys.path.insert(0, str(ROOT / "src"))

from tools.enhancements import BUG_FIXES, LANGUAGES, fix_switch  # noqa: E402
from tools.gnu_toolchain import GnuToolchainError, GnuTools, find_executable  # noqa: E402


# The practice, extra-controls and settings-save modules are linked at fixed
# addresses in a 128 KiB extra code area above 1 MiB: right after the base ROM,
# or at the top of the 2 MiB HD PCM ROM. Extra controls take the area's last
# 4 KiB and settings save the 4 KiB below them (the last 4 KiB without extra
# controls); practice takes the rest. Without practice only the small modules
# come out of the HD PCM bank.
PRACTICE_MODULE = "extra/practice/practice.s"
EXTRA_CONTROLS_MODULE = "extra/controls/extra_controls.s"
SAVE_SETTINGS_MODULE = "extra/save/save_settings.s"
EXTRA_CODE_SIZE = 0x20000
SMALL_MODULE_SIZE = 0x1000
EXTRA_CODE_BASE_WITHOUT_HD_PCM = 0x110000


def extra_code_layout(practice: bool, extra_controls: bool, hd_pcm: bool,
                      save_settings: bool = False) -> tuple[int, list[str]]:
    """Return the HD PCM bank size and the --expansion-module arguments."""
    area = 0x200000 - EXTRA_CODE_SIZE if hd_pcm else EXTRA_CODE_BASE_WITHOUT_HD_PCM
    small = [(EXTRA_CONTROLS_MODULE, ".rom.extra_controls")] if extra_controls else []
    small += [(SAVE_SETTINGS_MODULE, ".rom.save_settings")] if save_settings else []
    top = area + EXTRA_CODE_SIZE
    modules = []
    for index, (module, section) in enumerate(small):
        modules += ["--expansion-module",
                    f"{module},{section},0x{top - (index + 1) * SMALL_MODULE_SIZE:X},0x{SMALL_MODULE_SIZE:X}"]
    small_size = len(small) * SMALL_MODULE_SIZE
    if practice:
        modules = ["--expansion-module",
                   f"{PRACTICE_MODULE},.rom.extra_code,0x{area:X},0x{EXTRA_CODE_SIZE - small_size:X}"] + modules
    bank_size = 0x100000 - (EXTRA_CODE_SIZE if practice else small_size)
    return bank_size, modules

COMMANDS = ("import-assets", "assets", "build", "verify", "reloc", "public-check", "check-symbols",
            "check-fixes", "check-practice", "clean")


def run(*command: str) -> None:
    subprocess.run(list(command), cwd=ROOT, shell=False, check=True)


def python(script: str, *arguments: str) -> None:
    run(sys.executable, script, *arguments)


def project_command(command: str) -> str:
    """Keep bare names on PATH and resolve explicit paths from the checkout."""
    if not os.path.dirname(command):
        return command
    resolved = str((ROOT / command).resolve())
    if command.endswith(os.sep) or (os.altsep is not None and command.endswith(os.altsep)):
        resolved += os.sep
    return resolved


def _nm_and_mame(args: argparse.Namespace, command: str) -> Path:
    if args.sgdk is not None:
        suffix = ".exe" if (args.sgdk / "bin" / "nm.exe").is_file() else ""
        nm = find_executable(str(args.sgdk / "bin" / f"nm{suffix}"))
    else:
        nm = find_executable(args.tool_prefix + "nm")
    if nm is None:
        raise GnuToolchainError(f"{command} needs the GNU m68k nm next to the other tools")
    if find_executable(project_command(args.mame)) is None:
        raise GnuToolchainError(f"MAME executable not found: {args.mame}")
    return Path(nm)


def _write_nm(nm: Path, path: Path) -> None:
    listing = subprocess.run([str(nm), "build/gas/offline/migration.elf"], cwd=ROOT,
                             capture_output=True, text=True, check=True).stdout
    path.write_text(listing)


def check_fixes(args: argparse.Namespace, tool_args: list[str]) -> int:
    """Build original and fixed ROMs in both code layouts, then run the MAME fix scenarios."""
    out = ROOT / "build/check-fixes"
    out.mkdir(parents=True, exist_ok=True)
    nm = _nm_and_mame(args, "check-fixes")
    shared = ["--config", args.config, "--manifest", args.manifest, "--sjasm", args.sjasm, *tool_args,
              "--no-hd-pcm", "--no-gfx-mod", "--no-region-free", "--no-extra-controls", "--no-pal-tempo"]
    for layout, layout_flags in (("vanilla", ["--no-optimize"]), ("optimized", [])):
        for variant, fix_flags in (("original", ["--no-bug-fixes"]), ("fixed", [])):
            name = f"{layout}-{variant}"
            code = main(["build", *layout_flags, *fix_flags, *shared, "--rom-output", str(out / f"{name}.bin")])
            if code:
                return code
            _write_nm(nm, out / f"{name}.nm")
    python("tools/check_bug_fixes.py", "--build-dir", str(out), "--mame", project_command(args.mame))
    return 0


def check_practice(args: argparse.Namespace, tool_args: list[str]) -> int:
    """Build practice ROMs in both code layouts, then run the MAME practice checks."""
    out = ROOT / "build/check-practice"
    out.mkdir(parents=True, exist_ok=True)
    nm = _nm_and_mame(args, "check-practice")
    shared = ["--config", args.config, "--manifest", args.manifest, "--sjasm", args.sjasm, *tool_args,
              "--practice", "--no-gfx-mod"]
    for layout, layout_flags in (("vanilla", ["--no-optimize", "--no-hd-pcm"]), ("optimized", [])):
        code = main(["build", *layout_flags, *shared, "--rom-output", str(out / f"{layout}.bin")])
        if code:
            return code
        _write_nm(nm, out / f"{layout}.nm")
    python("tools/check_practice.py", "--build-dir", str(out), "--mame", project_command(args.mame))
    return 0


def main(argv: list[str] | None = None) -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("command", choices=COMMANDS)
    parser.add_argument("--config", default="config/rom.toml")
    parser.add_argument("--manifest", default="config/segments.toml")
    parser.add_argument("--rom-output", default="build/gas/game.bin")
    parser.add_argument("--sjasm", default="sjasm", help="SjASM 0.39j command or executable path")
    parser.add_argument("--mame", default="mame", help="MAME command or executable path (check-fixes)")
    enhancements = parser.add_argument_group(
        "optional enhancements",
        "build and reloc enable every enhancement by default; verify always builds vanilla",
    )
    enhancements.add_argument("--optimize", action=argparse.BooleanOptionalAction, default=True,
                              help="CPU/DMA optimizations (GH_OPTIMIZE)")
    enhancements.add_argument("--hd-pcm", action=argparse.BooleanOptionalAction, default=True,
                              help="2 MiB ROM with the Z80 3-channel HD PCM mixer (GH_HD_PCM)")
    enhancements.add_argument("--per-stage-samples", action=argparse.BooleanOptionalAction, default=True,
                              help="per-stage HD PCM descriptor tables (GH_PER_STAGE_SAMPLES; needs --hd-pcm)")
    enhancements.add_argument("--gfx-mod", action=argparse.BooleanOptionalAction, default=True,
                              help="apply edited PNGs from assets/source/gfx_mod")
    enhancements.add_argument("--bug-fixes", action=argparse.BooleanOptionalAction, default=True,
                              help="fix original-game bugs (GH_FIX_*; see --skip-fix)")
    enhancements.add_argument("--skip-fix", action="append", default=[], metavar="NAME",
                              choices=sorted(BUG_FIXES),
                              help="leave one bug unfixed; repeatable. Names: " + ", ".join(BUG_FIXES))
    enhancements.add_argument("--region-free", action=argparse.BooleanOptionalAction, default=True,
                              help="play on Japanese and PAL consoles instead of stopping at the region warning "
                                   "(GH_REGION_FREE)")
    enhancements.add_argument("--language", choices=sorted(LANGUAGES), default="auto",
                              help="text language: auto follows the console (Japanese on a Japanese console), "
                                   "or force english/japanese (GH_LANGUAGE)")
    enhancements.add_argument("--pal-tempo", action=argparse.BooleanOptionalAction, default=True,
                              help="on a 50 Hz console, play music at the European cartridge's tempos "
                                   "(GH_PAL_TEMPO)")
    enhancements.add_argument("--practice", action=argparse.BooleanOptionalAction, default=False,
                              help="practice and debug tools (GH_PRACTICE; off by default)")
    enhancements.add_argument("--extra-controls", action=argparse.BooleanOptionalAction, default=True,
                              help="6-button X/Y/Z weapon select and MODE / C-while-paused shot change, "
                                   "each with an OPTIONS row to turn it off (GH_EXTRA_CONTROLS)")
    enhancements.add_argument("--save-settings", action=argparse.BooleanOptionalAction, default=False,
                              help="keep OPTIONS, extra-control and practice settings in battery-backed "
                                   "SRAM (GH_SAVE_SETTINGS; off by default)")
    enhancements.add_argument("--vanilla", action="store_true",
                              help="disable every enhancement (the original game, byte for byte)")
    toolchain = parser.add_mutually_exclusive_group()
    toolchain.add_argument("--tool-prefix", default="m68k-elf-", help="GNU m68k command or path prefix")
    toolchain.add_argument("--sgdk", type=Path, help="explicit SGDK-style tool directory")
    args = parser.parse_args(argv)
    if args.vanilla or args.command == "verify":
        args.optimize = args.hd_pcm = args.per_stage_samples = args.gfx_mod = args.bug_fixes = False
        args.practice = args.region_free = args.extra_controls = args.save_settings = args.pal_tempo = False
        args.language = "auto"
    if not args.hd_pcm:
        args.per_stage_samples = False
    if args.sgdk is not None:
        args.sgdk = (ROOT / args.sgdk).resolve()
    args.tool_prefix = project_command(args.tool_prefix)
    args.sjasm = project_command(args.sjasm)
    config = ["--config", args.config]
    manifest = ["--manifest", args.manifest]
    symbols = ["tools/check_symbol_consistency.py", "--asm-root", "asm", *config, *manifest]
    tool_args = ["--sgdk", str(args.sgdk)] if args.sgdk is not None else ["--tool-prefix", args.tool_prefix]

    try:
        if args.command == "clean":
            directory = ROOT / "build"
            if directory.exists():
                shutil.rmtree(directory)
            return 0
        if args.command == "public-check":
            run(sys.executable, "-m", "unittest", "discover", "-s", "ci", "-p", "test_*.py")
            python("ci/check_public.py")
            python(*symbols)
            return 0
        if args.command == "check-symbols":
            python(*symbols)
            return 0
        if args.command == "check-fixes":
            return check_fixes(args, tool_args)
        if args.command == "check-practice":
            return check_practice(args, tool_args)
        if args.command == "import-assets":
            python("tools/import_local_assets.py", *config, *manifest)
            python("tools/resource_pipeline.py", "extract", *config)
            return 0

        # Check dependencies before generating or overwriting build outputs.
        sjasm = find_executable(args.sjasm)
        if sjasm is None:
            raise GnuToolchainError(f"SjASM 0.39j executable not found: {args.sjasm}")
        if args.command != "assets":
            if args.sgdk is not None:
                GnuTools.from_sgdk(args.sgdk.resolve())
            else:
                GnuTools.from_prefix(args.tool_prefix)

        (ROOT / "build/gas").mkdir(parents=True, exist_ok=True)
        run(str(sjasm), "-q", "asm/system/z80_bootstrap.z80", "build/gas/z80_bootstrap.bin")
        python("tools/resource_pipeline.py", "build", *config)
        if args.gfx_mod:
            python("tools/gfx_mod_pipeline.py", "apply")
        z80_source = "asm/sound/z80_driver.z80"
        bank_size, extra_modules = extra_code_layout(args.practice, args.extra_controls, args.hd_pcm,
                                                     args.save_settings)
        if args.hd_pcm:
            # The extra code modules take the top of the 2 MiB ROM.
            python("tools/hd_pcm_pipeline.py", "pack",
                   *(["--bank-size", f"0x{bank_size:X}"] if bank_size != 0x100000 else []))
            z80_source = "asm/sound/z80_hd_pcm_driver.z80"
        run(str(sjasm), "-q", "-i./", z80_source, "build/gas/z80_driver.bin")
        if args.command == "assets":
            return 0

        python(*symbols)
        # Vanilla code keeps the original fixed addresses; optimized code, HD PCM and the
        # extra code modules change code size or ROM size, and --pal-tempo adds code; these
        # link contiguously instead.
        relocatable = (args.optimize or args.hd_pcm or args.practice or args.extra_controls
                       or args.save_settings or args.pal_tempo)
        defines = {"GH_OPTIMIZE": args.optimize, "GH_HD_PCM": args.hd_pcm, "GH_PER_STAGE_SAMPLES": args.per_stage_samples,
                   "GH_PRACTICE": args.practice, "GH_REGION_FREE": args.region_free,
                   "GH_LANGUAGE": LANGUAGES[args.language], "GH_EXTRA_CONTROLS": args.extra_controls,
                   "GH_SAVE_SETTINGS": args.save_settings, "GH_PAL_TEMPO": args.pal_tempo}
        fixes = [name for name in BUG_FIXES if args.bug_fixes and name not in args.skip_fix]
        defines.update({fix_switch(name): name in fixes for name in BUG_FIXES})
        defines["GH_RELOCATED"] = relocatable or args.command == "reloc"
        print("ENHANCEMENTS: " + ", ".join(f"{name}={int(defines[name])}" for name in list(defines)[:9])
              + f", gfx_mod={int(args.gfx_mod)}, bug fixes={len(fixes)}/{len(BUG_FIXES)}")
        common = ["--accepted-root", "asm", "--direct-binary-resources",
                  "--binary-input", "build/gas/z80_driver.bin,.rom.z80_driver,0x0666B4,0x001F28,Z80Driver_Image",
                  *manifest, "--require-no-bridge", "--offline", *tool_args, *config,
                  "--force-include", "asm/gnu/enhancements.inc",
                  *(f"--define={name}={int(value)}" for name, value in defines.items())]
        expansion = (["--expansion-bank", f"assets/generated/hd_pcm/hd_pcm_bank.bin,.rom.hd_pcm_bank,0x100000,0x{bank_size:X}"]
                     if args.hd_pcm else [])
        expansion += extra_modules
        if args.hd_pcm and not args.optimize:
            # Vanilla-size code leaves no slack before the main DPCM bank, which
            # ends exactly at a Z80 window boundary. The HD PCM driver never
            # streams that bank, so let it straddle the window instead of
            # padding 30 KiB up to the next one.
            common.append("--no-dpcm-window-alignment")
        if args.command == "reloc":
            python("tools/gas_build.py", *common, "--relocatable", *expansion,
                   "--pad-before", ".rom.interrupt_system.head=0x100",
                   "--pad-before", ".rom.resource.main_rom_dpcm_sample_bank=0x100",
                   "--rom-output", "build/gas/reloc/game-shifted.bin", "--output-dir", "build/gas/reloc")
        elif args.command == "build" and relocatable:
            python("tools/gas_build.py", *common, "--relocatable", *expansion,
                   "--bridge-report", "summary", "--no-external-provide",
                   "--rom-output", args.rom_output, "--output-dir", "build/gas/offline")
        else:
            # Bug fixes and the region switches keep the vanilla layout (each is
            # padded to the size of the code it replaces), so only the ROM bytes
            # and checksum change.
            changed = fixes or args.region_free or args.language != "auto"
            modified = ["--modified-fixed-layout"] if changed else []
            python("tools/gas_build.py", *common, *modified, "--bridge-report", "summary",
                   "--no-external-provide", "--rom-output", args.rom_output,
                   "--output-dir", "build/gas/offline")
            if args.command == "verify":
                python("tools/audit_offline_build.py", *config, *manifest, "--rebuilt", args.rom_output)
    except subprocess.CalledProcessError as error:
        return error.returncode
    except (OSError, GnuToolchainError) as error:
        print(f"build: error: {error}", file=sys.stderr)
        return 2
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
