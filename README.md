# ghasm

A byte-exact, relocatable GNU M68K (`gas`) + SjASM Z80 disassembly of **Gunstar Heroes (USA)** for the Sega Mega Drive / Genesis.

Every Motorola 68000 code module, data bank, and Z80 sound driver module is authored as clean, readable assembly with named symbols, structured includes, and full relocation support:

- **Exact 1 MiB USA ROM match**: `1,048,576` bytes, SHA-256 `f177810ce614be21c1a9214c0ca4d8f8d357b04a497c02fae185e4b2f97b6b87`
- **Zero binary bridges / zero external fallbacks**: every M68K module links natively through GNU `ld`
- **Relocatable**: shifts cleanly across sections (`python build.py reloc` produces a valid `1,049,088`-byte ROM with updated header `RomEnd` and `Checksum`)

## Requirements

- **Python 3.11+** (standard library only; no third-party Python packages required)
- **Git** for the public source checks; GNU make is optional
- **GNU m68k ELF tools**: `m68k-elf-gcc`, `m68k-elf-ld` and `m68k-elf-objcopy` on `PATH`
- **SjASM 0.39j**: `sjasm` on `PATH`; SjASMPlus is a different assembler
- **A legally obtained USA ROM**: place it at `rom/Gunstar Heroes (USA).md`; its SHA-256 is verified against `config/rom.toml`

The build entry is `build.py` on Windows, macOS and Linux. It uses Python's
standard library and launches executables directly, without a shell or Make.
Use `python3` in place of `python` if that is your interpreter's command name.
The Windows Python launcher can also run it as `py -3 build.py`.

The full ROM build is locally verified on macOS with `m68k-elf-gcc 16.2.0` and
SjASM 0.39j. The CI matrix runs ROM-free checks on Windows, macOS and Linux,
with Python 3.11 and 3.14. A passing public check does not verify the installed
cross-compiler or establish a full ROM build on that platform.

## Toolchain configuration

Install native executables for your host operating system. Add their directories
to `PATH` using your shell or system settings, then check the GNU compiler:

```text
m68k-elf-gcc --version
```

On Windows, `.exe` suffixes are found automatically, including when a command
is given with a directory. The [SGDK release packages](https://github.com/Stephane-D/SGDK/releases)
are one source of Windows GNU and SjASM executables. On macOS and Linux, use
native GNU m68k tools and SjASM rather than Windows binaries. The SjASM source
is also available in [SGDK's tools directory](https://github.com/Stephane-D/SGDK/tree/master/tools/sjasm).

To use another GNU prefix or explicit executable locations, pass them directly.
For example, for tool directories placed in the checkout:

```text
python build.py verify --tool-prefix "GNU tools/bin/m68k-elf-" --sjasm "Z80 tools/sjasm"
```

Paths with spaces are supported. Relative project paths and explicit tool paths
are resolved from the checkout, even if the entry is launched from another
working directory. Absolute paths are also accepted. A bare executable name or
GNU prefix is looked up on `PATH`.

An SGDK-style directory can be selected explicitly. Its `bin/` directory must
contain `gcc`, `ld` and `objcopy`, or the corresponding `.exe` names:

```text
python build.py verify --sgdk "SDK folder" --sjasm "SDK folder/bin/sjasm"
```

`--sgdk` and `--tool-prefix` are mutually exclusive. There is no implicit SDK
location or fallback to a sibling checkout.

## Quickstart

```text
# 1. Check the public source tree without a ROM or cross-compiler
python build.py public-check

# 2. Place your USA ROM at rom/Gunstar Heroes (USA).md, then extract local assets
#    from rom/Gunstar Heroes (USA).md into gitignored assets/source/ and assets/extracted/
python build.py import-assets

# 3. Assemble offline and verify the exact USA ROM SHA-256
python build.py verify

# 4. Optionally build the shifted ROM with injected section padding
python build.py reloc

# 5. Remove build/ outputs
python build.py clean
```

After extraction, `verify` and `reloc` use local resource files and do not read
the original ROM. `check-symbols` is also available separately. `public-check`
checks tracked paths, binary files, known credential patterns, personal paths,
references to sibling tool checkouts and CLI imports. These checks do not
determine copyright ownership or licensing rights.

The Makefile forwards the same commands to `build.py`. Existing GNU make users
can keep using `make verify`, with `PYTHON`, `CROSS_COMPILE`, `SJASM` or explicit
`SGDK` overrides. No build steps are implemented separately in Make.

Git preserves the tracked source bytes on all hosts, including historical
assembly line endings; automatic CRLF conversion is disabled by `.gitattributes`.

## Directory Layout

```text
asm/
  system/          68000 vectors, ROM header, boot, VBlank/H-Int, Z80 bootstrap
  engine/          VDP DMA queue, sprite renderer, camera, map streaming, collision, text
  game/            Gameplay loop, state dispatcher, shared scene/ending logic, plus:
    frontend/      Logos, attract/story, title/options/selection menus, game over
    player/        Player, mine-cart player, linked players, poses, weapons, projectiles
    hud/           Player HUD setup, controller, and window shadow rendering
  stages/          Stage loaders and dispatch (`ancient_ruins`, `underground_mine`,
                   `flying_battleship`, `roadway`, `spaceflight`, `dice_palace/`, `final_stage/`)
  objects/         Actor and boss families organized by ownership:
    ancient_ruins/
    underground_mine/
    flying_battleship/
    dice_palace/
    roadway/
    spaceflight/
    final_stage/
    smash_daisaku/
    shared/        Multi-stage actors, projectiles, effects, and formation helpers
  sound/           68000 sound runtime and Z80 PCM/FM/PSG driver
  data/            Non-code ROM assets grouped by domain:
    sprites/       Packed and cached sprite mappings and tile banks
    palettes/      Scene, menu, story, and logo palettes
    text/          Japanese/English text scripts, pointer tables, banner messages, font
    commands/      Resource command lists for stages, menus, and story scenes
    tables/        Object placements, appearance scripts, waveforms, attract inputs
    graphics/      HUD tiles/portraits, logo geometry, sky streak graphics
    compressed/    Compressed multi-stage graphics and map banks
    padding/       Fixed ROM alignment padding blocks
  gnu/             Shared hardware, RAM, VDP, object, stage, and sound `.inc` headers
assets/            Local gitignored extracted/editable/generated asset staging
config/            ROM identity (`rom.toml`), module manifest (`segments.toml`), RAM rules
src/tools/         Python build, asset conversion, and verification library
tools/             CLI entry points invoked by the Makefile
ci/                No-ROM public source checks and their regression tests
build.py           Cross-platform build entry; Makefile forwards to it
```

## Legal / Copyright Notice

The repository does not distribute the original ROM or the graphics, maps,
text and audio files extracted from it. The assembly is a reconstruction of
the original game. You must supply your own legally obtained USA ROM to
extract local assets and build it.

See [NOTICE.md](NOTICE.md) for the distinction between original tooling,
reconstructed game source and local commercial resources. Original Python tools
in `build.py`, `src/tools/`, `tools/` and `ci/` use the [MIT license](LICENSE.tools). This
license does not cover the assembly reconstruction or original game materials.
