# ghasm

A byte-exact, relocatable GNU M68K (`gas`) + SjASM Z80 disassembly of **Gunstar Heroes (USA)** for the Sega Mega Drive / Genesis.

Every Motorola 68000 code module, data bank, and Z80 sound driver module is authored as clean, readable assembly with named symbols, structured includes, and full relocation support:

- **Exact 1 MiB USA ROM match**: `1,048,576` bytes, SHA-256 `f177810ce614be21c1a9214c0ca4d8f8d357b04a497c02fae185e4b2f97b6b87`
- **Zero binary bridges / zero external fallbacks**: every M68K module links natively through GNU `ld`
- **Relocatable**: shifts cleanly across sections (`make reloc` produces a valid `1,049,088`-byte ROM with updated header `RomEnd` and `Checksum`)

## Requirements

- **Python 3.11+** (standard library only; no third-party Python packages required)
- **GNU M68K toolchain (`m68k-elf` / SGDK)** and **SjASM** (default `SGDK=../tools/sgdk211`, override with `SGDK=/path/to/sgdk`)
- **A legally obtained USA ROM**: place it at `rom/Gunstar Heroes (USA).md` (MD5/SHA-256 verified against `config/rom.toml`)

## Quickstart

```sh
# 1. One-time local extraction of copyrighted graphics, audio, maps, and text
#    from rom/Gunstar Heroes (USA).md into gitignored assets/source/ and assets/extracted/
make import-assets

# 2. Assemble and link the exact ROM offline (no longer reads rom/)
make build

# 3. Build and verify the exact USA ROM SHA-256
make verify

# 4. Verify full-ROM relocatability with injected section padding
make reloc

# 5. Verify symbol declarations without needing a ROM or local assets
make check-symbols

# 6. Remove build/ outputs
make clean
```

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
```

## Legal / Copyright Notice

This repository contains **no copyrighted ROM data, artwork, level data, or audio** from *Gunstar Heroes* (SEGA / Treasure, 1993). All commercial binary data is gitignored; you must supply your own legally obtained USA ROM image to extract local assets and build the ROM.
