# ghasm (`enhanced` branch)

The GNU M68K (`gas`) + SjASM Z80 disassembly of **Gunstar Heroes (USA)** for the Sega Mega Drive / Genesis, with every improvement branch merged in as an **optional enhancement**: CPU/DMA optimizations (`perf`), a 2 MiB HD PCM remaster (`hd-audio`), per-stage HD PCM tables and drop-in graphics replacement (`gfx-mod`). `python build.py build` enables all of them; `python build.py build --vanilla` (or `verify`) still produces the original ROM byte for byte. See [Optional Enhancements](#optional-enhancements).

The HD PCM enhancement keeps vanilla gameplay cues with **zero new gameplay triggers**, while upgrading all 25 active PCM sample cues (12 BGM drum/tom slots + 17 active SFX/voice slots) from 4-bit DPCM to **signed 8-bit PCM** streamed by a **Z80 3-channel 15.1 kHz real-time mixer** from an upper 1 MiB ROM expansion bank (`0x100000`-`0x1FFFFF`). `--no-hd-pcm` builds the 1 MiB `perf` ROM instead, and `main` remains the plain disassembly without enhancement switches.

- **2 MiB relocatable ROM build**: exact `2,097,152` bytes (`RomEnd=0x1FFFFF`) with updated Genesis header checksum and automatic upper-bank pinning (`0x100000`-`0x1FFFFF`, Z80 banks `$20`-`$3F`)
- **Z80 3-channel 15.1 kHz signed 8-bit PCM mixer** (`asm/sound/z80_hd_pcm_driver.z80`): mixes BGM drums (Ch0 via `DrumMailbox` `$1FFE`), BGM accents/explosions/SFX (Ch1), and character/boss voices (Ch2) simultaneously with inlined hardware signed-overflow saturation and 2-sample anti-click retrigger ramps
- **Faithful high-resolution restoration + drop-in custom WAV workflow**: `tools/hd_pcm_pipeline.py` defaults to `--pack-mode faithful`, restoring all 29 original ROM cues at their exact hardware pitch (`199.5 / 202.5 + 13 * delay` T-states) via polyphase anti-aliased resampling, gentle STFT 4-bit DPCM de-hissing, and 15.1 kHz linear 8-bit TPDF-dithered packing into gitignored `assets/source/hd_pcm/` (optional `--pack-mode hybrid` / `--pack-mode synth` also available); replace any `.wav` listed in `assets/source/hd_pcm/manifest.json` and re-run `build.py build` to pack your own kit automatically
- **Drop-in sprite, tile and palette replacements** (`tools/gfx_mod_pipeline.py`): export editable PNGs of all 36 extracted graphics banks and every palette into gitignored `assets/source/gfx_mod/`, edit them in any image editor, and re-run `build.py build`; see [Graphics Replacement (gfx_mod)](#graphics-replacement-gfx_mod)
- **Per-stage descriptor tables**: optional `stage_tables` in the HD PCM manifest give each of the seven stages its own drum kit, SFX or voices on the same command numbers, using the free expansion-bank space instead of the fixed 32 descriptor slots (see [Per-Stage HD PCM Tables](#per-stage-hd-pcm-tables))
- **Zero binary bridges / zero external fallbacks**: every M68K module links natively through GNU `ld`, and `python build.py reloc` builds a valid shifted 2 MiB ROM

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
python build.py build --tool-prefix "GNU tools/bin/m68k-elf-" --sjasm "Z80 tools/sjasm"
```

Paths with spaces are supported. Relative project paths and explicit tool paths
are resolved from the checkout, even if the entry is launched from another
working directory. Absolute paths are also accepted. A bare executable name or
GNU prefix is looked up on `PATH`.

An SGDK-style directory can be selected explicitly. Its `bin/` directory must
contain `gcc`, `ld` and `objcopy`, or the corresponding `.exe` names:

```text
python build.py build --sgdk "SDK folder" --sjasm "SDK folder/bin/sjasm"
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

# 3. Assemble the 2 MiB ROM with every enhancement offline (2,097,152 bytes, RomEnd=0x1FFFFF)
#    Auto-generates assets/source/hd_pcm/ (if absent) and packs assets/generated/hd_pcm/
python build.py build
#    ...or pick enhancements (see Optional Enhancements), e.g. the 1 MiB perf ROM:
python build.py build --no-hd-pcm
#    ...or the original game, checked against the vanilla SHA-256:
python build.py verify

# 4. Optionally build the shifted 2 MiB ROM with injected section padding
python build.py reloc

# 5. Customize any cue: replace WAVs in assets/source/hd_pcm/ and re-run build.py build
#    (or regenerate the default pack with: python tools/hd_pcm_pipeline.py generate --overwrite)

# 6. Optionally edit graphics: export PNGs once, edit them, re-run build.py build
python tools/gfx_mod_pipeline.py export

# 7. Remove build/ outputs
python build.py clean
```

After extraction, `build` and `reloc` use local resource files and do not read
the original ROM. `python build.py verify` always builds with every enhancement
off and checks the unmodified vanilla SHA-256. `check-symbols` is also available
separately; it checks the sources as both the vanilla and the all-enhanced build
assemble them.
`public-check` checks tracked paths, binary files, known credential patterns,
personal paths, references to sibling tool checkouts and CLI imports. These
checks do not determine copyright ownership or licensing rights.

The Makefile forwards the same commands to `build.py`. Existing GNU make users
can keep using `make build` or `make reloc`, with `PYTHON`, `CROSS_COMPILE`,
`SJASM` or explicit `SGDK` overrides. No build steps are implemented separately
in Make.

Git preserves the tracked source bytes on all hosts, including historical
assembly line endings; automatic CRLF conversion is disabled by `.gitattributes`.

## Optional Enhancements

Every improvement is a build switch. `build` and `reloc` enable them all by
default; turn any of them off with its `--no-...` flag, or all of them with
`--vanilla`.

| Flag | Assembler symbol | What it changes | Off |
|---|---|---|---|
| `--perf` | `GH_PERF` | CPU/DMA optimizations, collision/sprite/decoder fast paths, shortened branches (see [Optimization Summary](#optimization-summary)) | original 68000 code and timing |
| `--hd-pcm` | `GH_HD_PCM` | 2 MiB ROM, Z80 3-channel HD PCM mixer and its 68000 drum routing | 1 MiB ROM with the original DPCM driver |
| `--stage-tables` | `GH_HD_PCM_STAGE_TABLES` | per-stage HD PCM descriptor tables (requires `--hd-pcm`) | the global table only; `stage_tables` in the manifest are not used |
| `--gfx-mod` | (build step) | applies edited PNGs from `assets/source/gfx_mod/` | extracted graphics and palettes |

```text
python build.py build                         # everything (default)
python build.py build --no-hd-pcm             # 1 MiB perf ROM
python build.py build --no-perf               # original code + HD PCM (2 MiB)
python build.py build --no-stage-tables       # perf + HD PCM with the global table
python build.py build --vanilla               # the original ROM
python build.py verify                        # the original ROM, checked against its SHA-256
```

Guarantees, checked by building against the pre-merge branches:

- With every switch off the ROM is the original USA ROM (`verify` passes).
- `--no-hd-pcm` reproduces the former `perf` branch ROM, and the default build
  reproduces the former `hd-audio`/`gfx-mod` ROM, byte for byte.
- Every combination assembles and links; untouched `gfx_mod` PNGs never change
  the ROM.

How the switches are wired:

- `build.py` passes each switch to every module as `--defsym NAME=0|1`, and
  force-includes [`asm/gnu/enhancements.inc`](asm/gnu/enhancements.inc), which
  defaults missing switches to 0 and rejects stage tables without HD PCM.
- Changed code sits in `.if GH_PERF` / `.else` / `.endif` blocks (likewise for
  the HD PCM symbols). Shared code is written once.
- A branch that only the perf build shortens is written `Bcc.ps label`: a macro
  from `enhancements.inc` that assembles as `Bcc.s` with `GH_PERF` and as the
  original `Bcc.w` otherwise. This covers about 9,100 of the perf branch's
  changes; the remaining ~760 differences are explicit `.if` blocks.
- `--hd-pcm` selects the Z80 driver: `asm/sound/z80_hd_pcm_driver.z80`
  instead of the original `asm/sound/z80_driver.z80`, both `$1F28` bytes.
- Without `--perf` or `--hd-pcm` the link uses the original fixed addresses;
  with either it is relocatable. HD PCM without perf has only vanilla-sized
  code below the 1 MiB bank, so two rules make room: the base ROM's trailing
  `$FF` fill is dropped whenever a bank is pinned at 1 MiB (the gap is filled
  with `$FF` anyway), and the original DPCM sample bank may straddle a 32 KiB
  Z80 window because the HD PCM driver never streams it. That build has about
  50 bytes left below the bank.
- Tools that read the sources as text (`check-symbols`) view one build mode at
  a time through `src/tools/enhancements.py`, so a label defined in both
  branches of a `.if` is not a duplicate.

## Graphics Replacement (gfx_mod)

`gfx_mod` is the graphics counterpart of the HD PCM WAV workflow. It overlays
edited PNGs on top of the extracted originals at build time, so the files in
`assets/source/graphics_banks/` and `assets/source/palettes/` stay pristine.

```text
python tools/gfx_mod_pipeline.py export          # writes manifest.json, 77 bank/palette PNGs, 877 frames
# edit assets/source/gfx_mod/frames/**/*.png, graphics/*.png or palettes/**/*.png
python build.py build                            # runs gfx_mod_pipeline.py apply automatically
```

- **Animation frames** (`frames/<module>/<frame>.png`): all 877 cached sprite
  frames (player poses, melee actors, Smash Daisaku and scene actors) parsed
  from the `CachedSpritePiece` records in `asm/data/sprites/` and assembled as
  the VDP draws them with an unflipped record: piece offsets, column-major tile
  order, H/V flips, and earlier pieces on top. Each PNG has a 64-entry palette
  (index = CRAM line x 16 + color, color 0 transparent), and `index.json` in
  the same folder lists each frame's origin, aliases and pieces. Only pixels
  that differ from the original render are written back, to the topmost piece
  that showed them (or the topmost piece covering a newly painted pixel), so
  frames that share tile blobs can be edited independently; two frames that
  paint the same blob pixel differently stop the build with both names.
  Warnings report paint outside every piece (ignored), erased pixels that let
  a lower piece show through, and frames that look different in game because
  a shared blob was edited elsewhere. Canvas sizes follow the piece layout and
  cannot change. Set a frame set's `"palettes"` (one spec per CRAM line 0..3)
  in `manifest.json` and re-export with `--overwrite <module>` for real colors.
- **Graphics** (`graphics/<bank>.png`): one 32-tile-wide atlas per bank, in the
  same tile order as `assets/source/graphics_banks/<bank>/tiles.png`. Keep the
  PNG indexed to edit palette indices directly, or save it as RGB/RGBA: each
  pixel is then matched to the bank's palette (unchanged pixels keep their
  original index, transparent pixels become index 0, and colors outside the
  palette snap to the nearest entry with a build warning).
- **Real colors**: banks export with the gray index preview palette because a
  bank does not record which CRAM line the game uses for it. Set the entry's
  `"palette"` in `manifest.json` to `"main:<line 0-32>"` or
  `"fragment:<name>:<first color>"`, then re-export that bank with
  `python tools/gfx_mod_pipeline.py export --overwrite <bank>`.
- **Palettes** (`palettes/main_palette_bank.png`, `palettes/standalone/*.png`):
  8x8 swatches, 16 per row, read from each swatch center and snapped to the
  9-bit Mega Drive color space. Magenta cells after a fragment's last color are
  ignored.
- **Size rules (v1)**: tile counts cannot change. Uncompressed cached sprite
  banks accept any pixel edit. Edited command-bitstream banks are re-encoded
  from scratch and must fit the original stream's ROM slot; the encoder
  reproduces every unedited stream in at most its original size, but the median
  headroom is only about 10 bytes per stream, so recolors and small touch-ups
  fit while added detail usually does not. The build stops with the exact
  overflow in bytes.
- Untouched PNGs, or no `assets/source/gfx_mod/` at all, keep the ROM
  byte-identical. Delete a PNG to restore that bank's original.

## Per-Stage HD PCM Tables

The Z80 mixer reads one 32-slot descriptor table at Z80 RAM `$1400`; drum
commands `$81`-`$8C` select slots 0-11 and SFX/voice commands `$88`-`$9A`
select slots 12-30. The bank starts with eight 256-byte copies of that table
(`$100000`-`$1007FF`): table 0 is global and tables 1-7 belong to the stage
selections in loader order. Each VBlank, before the sound driver runs, the game
picks the selected stage's table during attract gameplay, stage entry,
gameplay, game over and stage complete, and the global table everywhere else.
`SoundDriver_SyncHdPcmTable` copies a different table into Z80 RAM and pulses
the Z80 reset, so a descriptor is never read half old and half new. Playing PCM
stops and queued commands survive. This only happens when the game enters or
leaves a stage.

Overrides go in `assets/source/hd_pcm/manifest.json` next to `cues`:

```json
"stage_tables": {
  "dice_palace": [
    {"slot": 0, "name": "kick_heavy", "channel": "drum", "wav": "dice_kick.wav", "gain": 0.9}
  ],
  "final_stage": [
    {"slot": 18, "name": "boss_taunt", "channel": "voice", "wav": "final_taunt.wav"}
  ]
}
```

- Stage keys: `ancient_ruins`, `underground_mine`, `flying_battleship`,
  `dice_palace`, `smasher_challenge`, `spaceflight`, `final_stage`.
- Slots 0-11 must stay `drum`; slots 12-30 take `sfx` or `voice`; slot 31 is
  never addressed by a command and is rejected.
- Add `"global": true` to a cue in `cues` (player shots, menu sounds and so on)
  to forbid stage overrides of that slot; the pack step fails if one is tried.
- Slots a stage does not list keep the global cue. Identical WAV/gain pairs
  are mastered once and shared between tables.
- Byte +7 of slot 31 holds each table's index. The 68000 caches the resident
  index in sound RAM `$FFF82B` (cleared by song loads and sound resets) and
  rereads that tag when the cache is empty.

## Optimization Summary

- **Code size & branch tuning**: Shrunk `9,204` short branches (`.w` to `.s`) and removed `212` redundant `PC+NOP` paddings (`-18,832` bytes of code before targeted fast paths), preserving all indexed 4-byte `bra.w` dispatch tables and fixed-size H-Int overlays.
- **VDP, DMA & VBlank**: Combined Z80 bus hold across VBlank DMA flush and controller polling; partial SAT DMA (`4 * N` words when `1 <= N < 80`, falling back to full 80 entries for direct SAT writers and skipped render frames); Line-mode HScroll trim (`1,024` to `896` B) and Cell-mode 28-row HScroll packing with `$8F20` stride DMA (`-912` B/frame, restoring `R15=2`); longword-packed 18-register VDP cache flush (`9 x move.l`); per-player HUD half-width (`120` B) and score-only (`18` B) dirty split; register-packed unrolled 4x4 tilemap DMA enqueue; per-piece cached sprite DMA deduplication (`P1`/`P2`/`A800`); Flying Battleship Finale 2P projection fall-through fix plus dirty-flip coalesced strip DMA (`32` to `4` row DMAs, skipping unchanged frames).
- **Sprite rendering**: Repacked the 64 priority buckets in place inside `$FFFFBE04..$FFFFBF03` into contiguous 64-byte `Heads`, 64-word `Tails`, and an init sentinel so `EndFrame` cleans active buckets in-place and `BeginFrame` skips re-clearing in 46 cycles; split non-VFlip (`H=0`/`H=1`) tight loops across packed and cached-hit piece emitters.
- **Collision, terrain & math**: `List2x1` and `List0x3` resolve hits in publication order. Dense lists already ordered by left edge use X-axis sweep-and-prune; H-Int-off `A6` fast path with split AABB writers and shift-chain list dispatch (falling back to the H-Int-safe path whenever H-Int is enabled); specialized multi-point terrain probes; 1P fast path in `DeltaToNearerPlayer`; bit-exact 3-tier reciprocal lookup table in `Angle_FromDeltaXY` (`den = 2..329`, 0 mismatches across the full 16-bit signed domain); zero-amplitude early-out in `MotionWave_BuildNextChunk`.
- **Object pools, motion & scrolling**: Main and auxiliary object pools skip four empty slots at a time with `OR.W` and publish live slots before bounds culling so same-frame reuse remains visible; specialized `CameraDeltaY == 0` and stationary-camera loops in `Gameplay_ApplyRecordMotion`; map-scroll tile-boundary crossing guards, trimmed VScroll, unrolled HScroll, `move.l` foreground column expansion, and `GatherForegroundColumn` off-by-one fix; Stage 5 palette/HScroll dirty guards and Articulated Giant Soldier / Pinky Roader hot-loop tightenings.
- **Resource decompression & boss pre-bake**: Register-hoisted bitstream and byte-token LZ decoders plus display-off `16 KiB` chunking in `CommandHandler_CopyToVdp`; build-time pre-baking of Golden Silver's `7,680`-byte scale series (`32` to `1`) placed in pre-DPCM alignment slack (`0` net ROM growth) and uploaded via synchronous 512-byte VDP DMA chunks, alongside 4-mode hoisted `TileResampler` loops for runtime callers.
- **Audio & PAL VBlank**: Original `7,976`-byte Z80 DPCM driver and DAC write timing, 68000 sound Work RAM `.w` addressing, 128-word `FmNotePitchTable` replacing `divu.w #12`, and `tst.b (a0); bmi.s` YM2612 busy polling; skipping the PAL `0x0300` (`7,702`-cycle) bottom-border CRAM-dot delay on overflow/loading VBlanks (`VBlankFullUpdateReady == 0`) while keeping it on normal PAL DMA frames.

## Verified Headless MAME Benchmarks

A seeded Roadway replay in NTSC MAME compared this build with the USA ROM. The two matched player state, position, vitality, score, camera coordinates and RNG on all 3,600 game updates. The original took six extra VBlanks between the first and last update. This build took one. The previous perf build (`4e7c54b`) took zero and diverged on 513 updates.

The table records measurements from the earlier perf build, before the collision-order, sprite DMA, SAT, pool, and DPCM corrections. It used headless MAME (NTSC `genesis`, `128,006` 68000 cycles/frame, and PAL `megadriv`) with RNG-pinned inputs and zero traps or Z80 bus leaks:

| Scenario | Metric | Vanilla | `perf` | Delta |
|---|---|---|---|---|
| Stage 5 Chaser+Chaser (190s, NTSC) | Total lag frames (`first + second`) | `43` | `1` | `-97.7%` |
| Stage 5 Chaser+Chaser (`first` half) | Avg 68K cyc / DMA per frame | `80,439` cyc / `5,220` B | `76,142` cyc / `2,535` B | `-5.3%` CPU / `-51.4%` DMA |
| Stage 5 Giant Soldier + horde (200s, NTSC) | Total lag across `11,152` frames | `42` | `0` (`60.00` FPS) | `-100%` lag |
| Stage 5 Giant Soldier active window | Avg 68K cyc / DMA per frame | `105,600` cyc / `4,879` B | `78,301` cyc / `2,136` B | `-25.9%` CPU / `-56.2%` DMA |
| Golden Silver setup (`RunSetupCommandList`) | 68K cycles (`0/7,680` VRAM diffs) | `1,870,009` cyc | `5,277` cyc* | `-99.7%` CPU |
| PAL boot/load (`megadriv`, 30s) | Overflow VBlank (`ready == 0`) avg | `10,449` cyc | `3,758` cyc | `-6,691` cyc/VBlank |

*\*Note: `5,277` cycles is the measured headless MAME 68000 count for the 15 x 512-byte DMA setup; real-hardware VDP DMA bus stall time depends on whether display is blanked or active during transfer.*

## Work RAM Reservations

All `perf` Work RAM reservations (`620` bytes total) occupy vanilla-unused regions cleared automatically on screen initialization and are centrally declared in `asm/gnu/game_ram.inc`:

| Address Range | Size | Purpose |
|---|---:|---|
| `$FFFFA940..$FFFFA947` | `8` B | Map-scroll tile-boundary crossing cache (Plane A/B X/Y) |
| `$FFFFE800..$FFFFE837` | `56` B | Cell-mode Plane A HScroll DMA pack buffer (`28` words) |
| `$FFFFE840..$FFFFE877` | `56` B | Cell-mode Plane B HScroll DMA pack buffer (`28` words) |
| `$FFFFE900..$FFFFE9FF` | `256` B | Flying Battleship Finale animated strip 4-row transpose buffer |
| `$FFFFEB00..$FFFFEBEF` | `240` B | Cached sprite per-piece DMA deduplication shadow (`P1`/`P2`/`A800`) |
| `$FFFFF768..$FFFFF76B` | `4` B | 1-frame SAT DMA count (`$F768`), Finale strip/Plane B state (`$F769..$F76A`), Stage 5 palette pulse state (`$F76B`) |

Additionally, the existing `256`-byte sprite priority bucket table (`$FFFFBE04..$FFFFBF03`) is repacked in place into 64-byte `Heads`, 64-word `Tails`, and a 2-byte init sentinel with zero extra Work RAM.

The HD PCM branch adds one more byte, declared with the sound driver variables in `asm/gnu/sound/sound_work_ram.inc`:

| Address Range | Size | Purpose |
|---|---:|---|
| `$FFFFF82B` | `1` B | Resident HD PCM descriptor table cache (`SoundHdPcmTableCache`: table index + 1, `0` = unknown); song loads and sound resets clear it, and the next sync rereads the table tag in Z80 RAM (`$14FF`, slot 31 byte `+7`) |

## Why SMPS Audio Remains on the 68000

Moving the 18-channel SMPS sequencer off the 68000 onto the Z80 was audited and intentionally rejected under strict equivalence:

- **Z80 SRAM capacity**: `7,517` of the Z80's `8,192` bytes (`91.8%`) hold internal DPCM samples (`7,976` bytes total driver image), leaving only `204` bytes free before stack headroom.
- **ROM banking & DPCM timing**: `64.9` KiB of 68000-pointer music/SFX sequences and tables span three 32 KiB ROM banks. Switching the `$6000` bank register and running 60 Hz SMPS ticks on the Z80 stalls `delay=1` (`~20.1` kHz, `~178` T-states/nibble) variable-delay DPCM playback, breaking strict pitch and timing equivalence.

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
src/tools/         Python build, asset conversion, tile pre-bake, and verification library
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
