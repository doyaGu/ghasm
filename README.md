# ghasm

A byte-exact, relocatable GNU M68K (`gas`) + SjASM Z80 disassembly of **Gunstar Heroes (USA)** for the Sega Mega Drive / Genesis.

Every Motorola 68000 code module, data bank, and Z80 sound driver module is authored as clean, readable assembly with named symbols, structured includes, and full relocation support:

- **Exact 1 MiB USA ROM match**: `1,048,576` bytes, SHA-256 `f177810ce614be21c1a9214c0ca4d8f8d357b04a497c02fae185e4b2f97b6b87`
- **Zero binary bridges / zero external fallbacks**: every M68K module links natively through GNU `ld`
- **Relocatable**: shifts cleanly across sections (`make reloc` produces a valid `1,049,088`-byte ROM with updated header `RomEnd` and `Checksum`)

## Requirements

- **Python 3.11+** (standard library only; no third-party Python packages required)
- **GNU make** and **Git** (Git is needed for the public source checks)
- **GNU m68k ELF tools**: `m68k-elf-gcc`, `m68k-elf-ld` and `m68k-elf-objcopy` on `PATH`
- **SjASM 0.39j**: `sjasm` on `PATH`; SjASMPlus is a different assembler
- **A legally obtained USA ROM**: place it at `rom/Gunstar Heroes (USA).md`; its SHA-256 is verified against `config/rom.toml`

The local build is verified on macOS with `m68k-elf-gcc 16.2.0` and SjASM 0.39j.
The public CI checks run with Python 3.11 without a ROM or cross-compiler.

## Toolchain configuration

Install the tools above and add their executable directories to `PATH`:

```sh
export PATH="/path/to/m68k/bin:/path/to/sjasm/bin:$PATH"
m68k-elf-gcc --version
command -v m68k-elf-ld m68k-elf-objcopy sjasm
```

To use another GNU prefix or explicit executable locations:

```sh
make verify CROSS_COMPILE="/path/to/toolchain/bin/m68k-elf-" SJASM="/path/to/sjasm"
```

An existing SGDK-style installation remains supported. Its `bin/` directory
must contain `gcc`, `ld` and `objcopy`, or all three names with `.exe` suffixes.
Set the SjASM path separately when it is not on `PATH`:

```sh
make verify SGDK="/path/to/sgdk" SJASM="/path/to/sgdk/bin/sjasm.exe"
```

`SGDK` selects the directory layout instead of `CROSS_COMPILE`. Executable names
and paths are passed as individual arguments, so installation paths may contain
spaces. Use the actual SjASM filename for your platform.

## Quickstart

```sh
# 1. Check the public source tree without a ROM or cross-compiler
make public-check

# 2. Place your USA ROM at rom/Gunstar Heroes (USA).md, then extract local assets
#    from rom/Gunstar Heroes (USA).md into gitignored assets/source/ and assets/extracted/
make import-assets

# 3. Assemble offline and verify the exact USA ROM SHA-256
make verify

# 4. Optionally build the shifted ROM with injected section padding
make reloc

# 5. Remove build/ outputs
make clean
```

After extraction, `make verify` and `make reloc` use local resource files and
do not read the original ROM. `make check-symbols` remains available as a
standalone symbol check. `make public-check` additionally checks tracked paths,
binary files, known credential patterns, personal paths and CLI imports. These
checks do not determine copyright ownership or licensing rights.

## Directory Layout

```text
asm/
  system/          68000 vectors, ROM header, boot, VBlank/H-Int, Z80 bootstrap
  engine/          VDP DMA queue, sprite renderer, camera, map streaming, collision, text
  game/            Game states, menus, HUD, player, mine-cart player, weapons, ending
  stages/          Stage loaders and sequence controllers
  objects/         Shared actor/boss families plus stage-exclusive subdirectories:
    ancient_ruins/
    dice_palace/
    flying_battleship/
    stage5/
    spaceflight/
    final_stage/
  sound/           68000 sound runtime and Z80 PCM/FM/PSG driver
  data/            Sprite mappings, palettes, resource lists, compressed bank wrappers
  gnu/             Shared hardware, RAM, VDP, object, stage, and sound `.inc` headers
assets/            Local gitignored extracted/editable/generated asset staging
config/            ROM identity (`rom.toml`), module manifest (`segments.toml`), RAM rules
src/tools/         Python build, asset conversion, and verification library
tools/             CLI entry points invoked by the Makefile
ci/                No-ROM public source checks and their regression tests
```

## Legal / Copyright Notice

The repository does not distribute the original ROM or the graphics, maps,
text and audio files extracted from it. The assembly is a reconstruction of
the original game. You must supply your own legally obtained USA ROM to
extract local assets and build it.

See [NOTICE.md](NOTICE.md) for the distinction between original tooling,
reconstructed game source and local commercial resources. Original Python tools
in `src/tools/`, `tools/` and `ci/` use the [MIT license](LICENSE.tools). This
license does not cover the assembly reconstruction or original game materials.
