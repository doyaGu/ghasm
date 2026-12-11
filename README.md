# ghasm (`enhanced` branch)

A GNU M68K (`gas`) + SjASM Z80 disassembly of **Gunstar Heroes (USA)** for the
Sega Mega Drive / Genesis, with nine improvements built in as **optional
enhancements**:

- **Optimized code** (`--optimize`): 68000 CPU and DMA optimizations that
  remove most slowdown without changing game logic.
- **HD PCM audio** (`--hd-pcm`): a 2 MiB ROM whose Z80 mixes three channels of
  15.1 kHz signed 8-bit PCM in place of the original 4-bit DPCM, with
  replaceable WAVs; `--per-stage-samples` lets each stage use its own.
- **Graphics replacement** (`--gfx-mod`): edit exported PNGs of sprites, tiles
  and palettes, and the build re-encodes them into the ROM.
- **Bug fixes** (`--bug-fixes`): 16 original-game bugs fixed, each with its own
  switch; without the other enhancements they keep the original ROM layout.
- **Region-free and language** (`--region-free`, `--language`): the game also
  plays on Japanese and PAL consoles instead of stopping at the region
  warning, and the Japanese script that is already in the ROM can be chosen on
  any console.
- **PAL music tempo** (`--pal-tempo`): on a 50 Hz console the music plays at
  the tempos of the European cartridge, which retuned every song for 50 Hz.
- **Extra controls** (`--extra-controls`): on a 6-button pad X/Y/Z pick the
  weapon mode and MODE switches between free and fixed shot; on any pad C
  while paused switches the shot. Two new OPTIONS rows turn them off.
- **Practice and debug tools** (`--practice`, off by default): a PRACTICE item on
  the title menu that starts any stage, checkpoint, boss or Dice Palace
  encounter with chosen settings, plus infinite vitality, quick restart, slow motion, frame
  step, a CPU meter, a stats overlay, hitbox display, and recording and replay
  of a whole game in battery-backed SRAM.
- **Settings save** (`--save-settings`, off by default): OPTIONS (level, button
  configuration, the extra-control rows) and the practice menu are kept in a
  small battery-backed SRAM across power-off.

`python build.py build` enables all of them except `--practice` and `--save-settings`. Each one can be switched off, and
with all of them off (`--vanilla`, or `verify`) the build is the original USA
ROM byte for byte. Every M68K module links natively through GNU `ld` with no
binary bridges or fixed-address fallbacks. The `main` branch holds the plain
disassembly without enhancement switches.

## Requirements

- **Python 3.11+** (standard library only; no third-party Python packages required)
- **Git** for the public source checks; GNU make is optional
- **GNU m68k ELF tools**: `m68k-elf-gcc`, `m68k-elf-ld` and `m68k-elf-objcopy` on `PATH`
- **SjASM 0.39j**: `sjasm` on `PATH`; SjASMPlus is a different assembler
- **A legally obtained USA ROM**: place it at `rom/Gunstar Heroes (USA).md`; its SHA-256 is verified against `config/rom.toml`
- **MAME** with the `genesis` driver, only for `check-fixes` and `check-practice` (and `m68k-elf-nm` next to the other tools)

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

# 3. Assemble the 2 MiB ROM with every enhancement (2,097,152 bytes, RomEnd=0x1FFFFF)
#    Auto-generates assets/source/hd_pcm/ (if absent) and packs assets/generated/hd_pcm/
python build.py build

# 4. Or build the original game and check it against the vanilla SHA-256
python build.py verify

# 5. Optionally build the shifted 2 MiB ROM with injected section padding
python build.py reloc

# 6. Customize any cue: replace WAVs in assets/source/hd_pcm/ and re-run build.py build
#    (or regenerate the default pack with: python tools/hd_pcm_pipeline.py generate --overwrite)

# 7. Optionally edit graphics: export PNGs once, edit them, re-run build.py build
python tools/gfx_mod_pipeline.py export

# 8. Remove build/ outputs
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

`build` and `reloc` enable every enhancement except `--practice` and
`--save-settings` by default.
Turn one off with its `--no-...` flag, or all of them with `--vanilla`; `verify`
always builds the original game.

| Flag | Assembler symbol | On | Off |
|---|---|---|---|
| `--optimize` | `GH_OPTIMIZE` | [optimized 68000 code](#optimized-code---optimize) | original code and timing |
| `--hd-pcm` | `GH_HD_PCM` | [2 MiB ROM with the Z80 HD PCM mixer](#hd-pcm-audio---hd-pcm) | 1 MiB ROM with the original DPCM driver |
| `--per-stage-samples` | `GH_PER_STAGE_SAMPLES` | [each stage can use its own samples](#per-stage-samples---per-stage-samples) (needs `--hd-pcm`) | one sample set for the whole game |
| `--gfx-mod` | (build step) | [edited PNGs](#graphics-replacement---gfx-mod) from `assets/source/gfx_mod/` | extracted graphics |
| `--bug-fixes` | `GH_FIX_*` | [16 original-game bugs fixed](#bug-fixes---bug-fixes); skip one with `--skip-fix NAME` | original behavior |
| `--region-free` | `GH_REGION_FREE` | [plays on Japanese and PAL consoles](#region-free-and-language---region-free---language) | region warning on non-US consoles |
| `--language auto\|english\|japanese` | `GH_LANGUAGE` | `auto` (default) follows the console; the others force the text language | (`auto`) |
| `--pal-tempo` | `GH_PAL_TEMPO` | [European cartridge's song tempos on a 50 Hz console](#pal-music-tempo---pal-tempo) in a relocatable ROM | USA tempos, about 17% slower music at 50 Hz |
| `--extra-controls` | `GH_EXTRA_CONTROLS` | [6-button X/Y/Z/MODE and in-game shot change](#extra-controls---extra-controls), with OPTIONS rows to turn them off | 3-button reading, shot chosen only at Player Select |
| `--practice` (off by default) | `GH_PRACTICE` | [practice menu and debug tools](#practice-and-debug-tools---practice) in a relocatable ROM | no practice code |
| `--save-settings` (off by default) | `GH_SAVE_SETTINGS` | [settings kept in SRAM](#settings-save---save-settings) in a relocatable ROM | settings reset at power-on |

```text
python build.py build                           # everything (default)
python build.py build --no-hd-pcm               # optimized code only, 1 MiB
python build.py build --no-optimize             # vanilla code + HD PCM, 2 MiB
python build.py build --no-per-stage-samples    # one sample set for every stage
python build.py build --skip-fix expert-rank    # every enhancement but one bug fix
python build.py build --language japanese       # Japanese text on any console
python build.py build --no-extra-controls       # no 6-button / shot-change code or OPTIONS rows
python build.py build --practice                # everything plus the practice menu
python build.py build --vanilla                 # the original ROM
python build.py verify                          # the original ROM, checked against its SHA-256
python build.py check-fixes                     # run every bug fix's MAME scenarios
python build.py check-practice                  # run every practice start in MAME
```

What is guaranteed:

- With every switch off the ROM is the original USA ROM.
- `--no-hd-pcm --no-bug-fixes` reproduces the former `perf` branch ROM, and
  `--no-bug-fixes` the former `hd-audio`/`gfx-mod` ROM, except for the one
  instruction of the Flying Battleship finale fix, which moved from
  `--optimize` to `--bug-fixes` (`finale-2p-tracking`).
- Bug fixes and the region switches without `--optimize`, `--hd-pcm`,
  `--extra-controls` and `--pal-tempo` keep the original fixed addresses and
  ROM size; only the changed routines and the header checksum change.
- Every combination assembles, links and boots; untouched `gfx_mod` PNGs never
  change the ROM.
- Without `--practice` no practice code or hook is assembled, without
  `--extra-controls` no extra-controls code, hook or OPTIONS row, and without
  `--save-settings` no save code or hook (and, without `--practice` too, no
  SRAM header entry).

How it works:

- `build.py` passes each switch to every module as `--defsym NAME=0|1` and
  force-includes [`asm/gnu/enhancements.inc`](asm/gnu/enhancements.inc), which
  defaults missing switches to 0, rejects `--per-stage-samples` without
  `--hd-pcm`, and defines the helper macros below.
- Code that differs sits in `.if GH_OPTIMIZE` / `.else` / `.endif` blocks (547 of
  them), in `GH_HD_PCM` / `GH_PER_STAGE_SAMPLES` blocks, or in one `GH_FIX_*`
  block per bug fix. Shared code is
  written once.
- `Bcc.opt label` marks a branch that optimized code shortens: `Bcc.s` with
  `GH_OPTIMIZE`, the vanilla `Bcc.w` otherwise (9,132 sites). `vanilla_nop`
  marks a NOP that only the vanilla code has, after a PC-relative
  `LEA`/`JSR`/`JMP` (200 sites).
- `--hd-pcm` assembles `asm/sound/z80_hd_pcm_driver.z80` instead of the
  original `asm/sound/z80_driver.z80` (both `$1F28` bytes).
- Without `--optimize` and `--hd-pcm` the link uses the original fixed addresses;
  with either it is relocatable. HD PCM without `--optimize` has only vanilla-sized
  code below the 1 MiB bank, so the link drops the base ROM's trailing `$FF`
  fill whenever a bank is pinned at 1 MiB (the gap is `$FF`-filled anyway) and
  lets the original DPCM sample bank straddle a 32 KiB Z80 window, since the
  HD PCM driver never streams it. That build has about 50 bytes free below the
  bank.
- `--practice`, `--extra-controls` and `--save-settings` link their modules
  into a 128 KiB extra code area pinned above the base ROM (`$1E0000` with
  `--hd-pcm`; `$110000` without it, leaving room for vanilla code and its
  32 KiB-aligned DPCM bank, for a 1.1875 MiB ROM). `extra/practice/practice.s`
  starts the area, `extra/controls/extra_controls.s` takes its last 4 KiB
  (`$1FF000` / `$12F000`) and `extra/save/save_settings.s` the 4 KiB below
  that (the last 4 KiB without the extra controls); practice gets the rest.
  With `--hd-pcm` the samples get what is left: 896 KiB with practice, 1,020
  KiB with one 4 KiB module, 1,016 KiB with both. Each module needs the
  relocatable link, and the base game keeps only short jumps into them.
- A relocatable link moves data away from fixed addresses, so `build.py` also
  sets `GH_RELOCATED` (not a switch) whenever it links relocatably (any of
  `--optimize`, `--hd-pcm`, `--practice`, `--extra-controls`,
  `--save-settings`, `--pal-tempo`), including `reloc`. The original code reads three cartridge words by absolute address:
  `$AC` and `$F0` sit in the vector table and header, which every layout keeps,
  but `$008000`, which the Final Stage bounce effect (`OrbitBounceEffect_Update`)
  uses as its X velocity fraction, does not. The USA ROM holds 0 there; with
  `GH_RELOCATED` the effect uses 0 directly. Before this, relocated builds read
  whatever landed at `$008000` (`$4EB9` in the default build), adding up to
  about 8 px of sideways drift over the effect's 27 updates.
- `check-symbols` reads the sources one build mode at a time
  (`src/tools/enhancements.py`), checking both the vanilla and the all-enabled
  view, so a label defined in both branches of an `.if` is not a duplicate.

## Optimized Code (`--optimize`)

Optimized code aims to keep every game update identical to the original while
spending fewer 68000 cycles and less DMA per frame, so heavy scenes stop
slowing down (see the benchmarks below). With less slowdown, those scenes run
faster in real time than in the original.

### Optimization Summary

- **Code size & branch tuning**: Shrunk `9,204` short branches (`.w` to `.s`) and removed `212` redundant `PC+NOP` paddings (`-18,832` bytes of code before targeted fast paths), preserving all indexed 4-byte `bra.w` dispatch tables and fixed-size H-Int overlays.
- **VDP, DMA & VBlank**: Combined Z80 bus hold across VBlank DMA flush and controller polling; partial SAT DMA (`4 * N` words when `1 <= N < 80`, falling back to full 80 entries for direct SAT writers and skipped render frames); Line-mode HScroll trim (`1,024` to `896` B) and Cell-mode 28-row HScroll packing with `$8F20` stride DMA (`-912` B/frame, restoring `R15=2`); longword-packed 18-register VDP cache flush (`9 x move.l`); per-player HUD half-width (`120` B) and score-only (`18` B) dirty split; register-packed unrolled 4x4 tilemap DMA enqueue; per-piece cached sprite DMA deduplication (`P1`/`P2`/`A800`); Flying Battleship Finale dirty-flip coalesced strip DMA (`32` to `4` row DMAs, skipping unchanged frames).
- **Sprite rendering**: Repacked the 64 priority buckets in place inside `$FFFFBE04..$FFFFBF03` into contiguous 64-byte `Heads`, 64-word `Tails`, and an init sentinel so `EndFrame` cleans active buckets in-place and `BeginFrame` skips re-clearing in 46 cycles; split non-VFlip (`H=0`/`H=1`) tight loops across packed and cached-hit piece emitters.
- **Collision, terrain & math**: `List2x1` and `List0x3` resolve hits in publication order. Dense lists already ordered by left edge use X-axis sweep-and-prune; H-Int-off `A6` fast path with split AABB writers and shift-chain list dispatch (falling back to the H-Int-safe path whenever H-Int is enabled); specialized multi-point terrain probes; 1P fast path in `DeltaToNearerPlayer`; bit-exact 3-tier reciprocal lookup table in `Angle_FromDeltaXY` (`den = 2..329`, 0 mismatches across the full 16-bit signed domain); zero-amplitude early-out in `MotionWave_BuildNextChunk`.
- **Object pools, motion & scrolling**: Main and auxiliary object pools skip four empty slots at a time with `OR.W` and publish live slots before bounds culling so same-frame reuse remains visible; specialized `CameraDeltaY == 0` and stationary-camera loops in `Gameplay_ApplyRecordMotion`; map-scroll tile-boundary crossing guards, trimmed VScroll, unrolled HScroll, `move.l` foreground column expansion, and `GatherForegroundColumn` off-by-one fix; Stage 5 palette/HScroll dirty guards and Articulated Giant Soldier / Pinky Roader hot-loop tightenings.
- **Resource decompression & boss pre-bake**: Register-hoisted bitstream and byte-token LZ decoders plus display-off `16 KiB` chunking in `CommandHandler_CopyToVdp`; build-time pre-baking of Golden Silver's `7,680`-byte scale series (`32` to `1`) placed in pre-DPCM alignment slack (`0` net ROM growth) and uploaded via synchronous 512-byte VDP DMA chunks, alongside 4-mode hoisted `TileResampler` loops for runtime callers.
- **Audio & PAL VBlank**: Original `7,976`-byte Z80 DPCM driver and DAC write timing, 68000 sound Work RAM `.w` addressing, 128-word `FmNotePitchTable` replacing `divu.w #12`, and `tst.b (a0); bmi.s` YM2612 busy polling; skipping the PAL `0x0300` (`7,702`-cycle) bottom-border CRAM-dot delay on overflow/loading VBlanks (`VBlankFullUpdateReady == 0`) while keeping it on normal PAL DMA frames.

### Verified Headless MAME Benchmarks

A seeded Roadway replay in NTSC MAME compared the optimized build with the USA ROM. The two matched player state, position, vitality, score, camera coordinates and RNG on all 3,600 game updates. The original took six extra VBlanks between the first and last update. The optimized build took one. An earlier optimized build (`4e7c54b`) took zero and diverged on 513 updates.

The table records measurements from an earlier optimized build, before the collision-order, sprite DMA, SAT, pool, and DPCM corrections. It used headless MAME (NTSC `genesis`, `128,006` 68000 cycles/frame, and PAL `megadriv`) with RNG-pinned inputs and zero traps or Z80 bus leaks:

| Scenario | Metric | Vanilla | `--optimize` | Delta |
|---|---|---|---|---|
| Stage 5 Chaser+Chaser (190s, NTSC) | Total lag frames (`first + second`) | `43` | `1` | `-97.7%` |
| Stage 5 Chaser+Chaser (`first` half) | Avg 68K cyc / DMA per frame | `80,439` cyc / `5,220` B | `76,142` cyc / `2,535` B | `-5.3%` CPU / `-51.4%` DMA |
| Stage 5 Giant Soldier + horde (200s, NTSC) | Total lag across `11,152` frames | `42` | `0` (`60.00` FPS) | `-100%` lag |
| Stage 5 Giant Soldier active window | Avg 68K cyc / DMA per frame | `105,600` cyc / `4,879` B | `78,301` cyc / `2,136` B | `-25.9%` CPU / `-56.2%` DMA |
| Golden Silver setup (`RunSetupCommandList`) | 68K cycles (`0/7,680` VRAM diffs) | `1,870,009` cyc | `5,277` cyc* | `-99.7%` CPU |
| PAL boot/load (`megadriv`, 30s) | Overflow VBlank (`ready == 0`) avg | `10,449` cyc | `3,758` cyc | `-6,691` cyc/VBlank |

*\*Note: `5,277` cycles is the measured headless MAME 68000 count for the 15 x 512-byte DMA setup; real-hardware VDP DMA bus stall time depends on whether display is blanked or active during transfer.*

### Work RAM Reservations

Optimized code reserves `620` bytes of Work RAM, all in regions vanilla never uses, cleared automatically on screen initialization and are centrally declared in `asm/gnu/game_ram.inc`:

| Address Range | Size | Purpose |
|---|---:|---|
| `$FFFFA940..$FFFFA947` | `8` B | Map-scroll tile-boundary crossing cache (Plane A/B X/Y) |
| `$FFFFE800..$FFFFE837` | `56` B | Cell-mode Plane A HScroll DMA pack buffer (`28` words) |
| `$FFFFE840..$FFFFE877` | `56` B | Cell-mode Plane B HScroll DMA pack buffer (`28` words) |
| `$FFFFE900..$FFFFE9FF` | `256` B | Flying Battleship Finale animated strip 4-row transpose buffer |
| `$FFFFEB00..$FFFFEBEF` | `240` B | Cached sprite per-piece DMA deduplication shadow (`P1`/`P2`/`A800`) |
| `$FFFFF768..$FFFFF76B` | `4` B | 1-frame SAT DMA count (`$F768`), Finale strip/Plane B state (`$F769..$F76A`), Stage 5 palette pulse state (`$F76B`) |

Additionally, the existing `256`-byte sprite priority bucket table (`$FFFFBE04..$FFFFBF03`) is repacked in place into 64-byte `Heads`, 64-word `Tails`, and a 2-byte init sentinel with zero extra Work RAM.

## HD PCM Audio (`--hd-pcm`)

The HD PCM build keeps every original sound trigger and adds none. It upgrades
the 25 active PCM cues (12 BGM drum/tom slots and 17 active SFX/voice slots)
from 4-bit DPCM to signed 8-bit PCM, streamed from an upper 1 MiB ROM bank.

- **2 MiB ROM**: exactly `2,097,152` bytes (`RomEnd=0x1FFFFF`) with an updated
  header checksum; the PCM bank is pinned at `0x100000`-`0x1FFFFF` (Z80 banks
  `$20`-`$3F`).
- **Z80 3-channel 15.1 kHz mixer** (`asm/sound/z80_hd_pcm_driver.z80`): BGM
  drums on channel 0 (via `DrumMailbox` `$1FFE`), BGM accents, explosions and
  SFX on channel 1, character and boss voices on channel 2, mixed with
  hardware signed-overflow saturation and 2-sample anti-click retrigger ramps.
- **Faithful restoration and custom WAVs**: `tools/hd_pcm_pipeline.py` defaults
  to `--pack-mode faithful`. It restores all 29 original cues at their exact
  hardware pitch (`199.5 / 202.5 + 13 * delay` T-states) with polyphase
  anti-aliased resampling, gentle STFT de-hissing of the 4-bit DPCM and
  TPDF-dithered 8-bit packing into gitignored `assets/source/hd_pcm/`
  (`--pack-mode hybrid` and `--pack-mode synth` are also available). Replace
  any `.wav` listed in `assets/source/hd_pcm/manifest.json` and re-run
  `build.py build` to pack your own kit.
- **Work RAM**: one byte, `$FFFFF82B` (`SoundHdPcmTableCache` in
  `asm/gnu/sound/sound_work_ram.inc`), caches which descriptor table is
  resident for the per-stage tables below.

### Per-Stage Samples (`--per-stage-samples`)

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
"stages": {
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

### Why SMPS Audio Remains on the 68000

Moving the 18-channel SMPS sequencer off the 68000 onto the Z80 (with the original DPCM driver) was audited and rejected under strict equivalence:

- **Z80 SRAM capacity**: `7,517` of the Z80's `8,192` bytes (`91.8%`) hold internal DPCM samples (`7,976` bytes total driver image), leaving only `204` bytes free before stack headroom.
- **ROM banking & DPCM timing**: `64.9` KiB of 68000-pointer music/SFX sequences and tables span three 32 KiB ROM banks. Switching the `$6000` bank register and running 60 Hz SMPS ticks on the Z80 stalls `delay=1` (`~20.1` kHz, `~178` T-states/nibble) variable-delay DPCM playback, breaking strict pitch and timing equivalence.

## Graphics Replacement (`--gfx-mod`)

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

## Bug Fixes (`--bug-fixes`)

Each fix is its own switch, on by default. `--no-bug-fixes` turns them all off,
`--skip-fix NAME` (repeatable) turns off one, and `--vanilla` and `verify`
build none. The notes on how each bug was reproduced in the original ROM are
kept outside this repository.

| `--skip-fix` name | Original bug | With the fix |
|---|---|---|
| `expert-rank` | Expert returns before publishing its enemy reaction bonus, so the bonus stays 0 (Hard publishes `$2F`) | Expert publishes `$3F` like every other level. The attract demo also runs at Expert, so its enemies react sooner and the demo plays out differently from frame ~8,190 on |
| `title-menu-fade` | Directions still move the title menu during the fade after Start, and the game goes where the cursor ends up | The confirmed choice is final; directions and the timeout refresh stop once the fade starts |
| `options-exit-fade` | Directions during the fade out of OPTIONS change the level for the next game | The fade only redraws the menu |
| `stage-select-2p` | Both players pressing the same direction in one frame move the shared stage cursor twice | P2 does not move the cursor in a frame where P1 already moved it |
| `weapon-mode-a` | Pressing A resets the attack even when the weapon mode cannot change (Force alone with an empty second slot), so A pressed during pause cuts a held rapid fire | The attack resets only when the mode actually changes |
| `hang-wall-contact` | A hanging player whose upper right probe hits a wall is pushed back but the wall contact is not recorded | The contact is recorded as for the lower probe |
| `finale-2p-tracking` | With P2 active, the Flying Battleship finale tracking object is moved twice per update | It moves once |
| `seven-force-cleanup` | After the tiger reveal, Seven Force retires 20 records behind the one it keeps, one more than its 19 other reveal objects, so the next record (`$D820`) goes too | It retires the 19 |
| `placement-eviction` | When a placement window is full, the replacement search starts past the window and evicts an object outside it | The search covers the window |
| `orbit-spawn-failure` | When the orbit child pool is full, the parent keeps an old child link and later retires that unrelated record | The parent links to itself, so only it is retired |
| `papaya-score` | Breaking Papaya Dance's seven-segment arc meter awards no points, because the segments do not pass on who hit them | The 64 points go to the player who broke it (Bravoo Man's followers share the routine) |
| `shared-score` | When both players hold credit for a kill, P2 gets 0 points | Both get the full award |
| `pool-bound` | Record pool searches probe the first candidate before checking the pool end, so a search starting at `$E000` claims sprite table RAM and corrupts the first sprite (seen with Seven Force) | The bound is checked first |
| `sprite-cache-full` | A cached sprite cut off by a full sprite table (80 entries) is still marked uploaded, so it later shows stale tiles | The cached frame is forgotten and uploaded again on the next frame |
| `sound-test-stop` | B right after C in the sound test stops the driver, then the delayed C request starts the sound anyway | B also cancels the waiting request |
| `pickup-share` | An item both players stand on is claimed by P1, the first player in the collision pass, so P2 cannot pick it up while P1 stands there, even if P1 never presses Down+B | P2 takes over P1's claim when its own box overlaps the item and P1 has not used it up this frame; Down+B then decides as usual. If both press in the same frame P1 gets the item and P2 gets what P1 left, as it would a frame later |

How it works:

- `asm/gnu/enhancements.inc` defaults every `GH_FIX_*` to 0 and defines
  `fix_pad start, size`. Each fix is an `.if GH_FIX_... / .else / .endif`
  block. In the vanilla layout `fix_pad` fills the block with NOPs up to the
  size of the original code it replaces and fails the build if the fix is
  larger, so every address outside the fixed routines stays the same. Room
  comes from word branches that fit in a byte, dead stores, redundant reloads,
  and in two cases uncalled routines: `LineScroll_IntegrateBuffers`, which
  follows the `papaya-score` code, and
  `CommandDmaQueue_EnqueueLengthPrefixedTransfer_Unreferenced` (104 bytes at
  `$002982`), which holds the `pickup-share` check.
- `pickup-share` changes no collision code: the collision pass runs before the
  players read the frame's input, so the check runs in P2's own update, after
  P1's, from `PlayerHealthDamage_CheckPickup`.
- `sprite-cache-full` is checked inside the two cached-piece emitters in the
  vanilla layout and after their calls in optimized code.
- `build.py` passes `--modified-fixed-layout` to the fixed-address link when
  any fix is on: the ROM size and section addresses are still asserted, the
  SHA-256 check is skipped and the header checksum is updated.

Checking the fixes:

`python build.py check-fixes` builds four 1 MiB ROMs into `build/check-fixes/`
(vanilla and optimized code, each without and with the fixes) and runs the
scenarios in [`src/tools/bug_fix_checks.py`](src/tools/bug_fix_checks.py) in
headless MAME. Each scenario boots a ROM, writes the situation into RAM and
registers, calls the fixed routine through a stub in work RAM with interrupts
masked, and reads the result. A bug scenario passes when the original code
shows the bug and the fixed code does not; a control scenario (a nearby case
the fix must leave alone) passes when both agree. Every fix has a bug scenario
and all but `seven-force-cleanup` have a control; 37 scenarios in all, about two
minutes. `hang-wall-contact` points its two map queries at RAM stubs instead of
real terrain, and the sprite cases start from attract gameplay. Use
`python tools/check_bug_fixes.py --fix NAME` to rerun one fix against the ROMs
already built. These are routine checks, not playthroughs; `pickup-share` was
also played in MAME with two players on a dropped Chaser in Ancient Ruins
(`--practice`), where only P2 tapping B gave P2 the Chaser and left P2's Force
in its place, and the original code left P2 without it.

Not fixed:

- **The Flying Battleship finale ignores a failed proxy allocation.** There is
  no clear correct fallback.
- **OPTIONS writes one extra VRAM word** past the end of its 64x28 background
  map. It lands off screen, and the decoder is shared with other screens.
- **Foreground columns that cross the buffer midpoint reserve 8 extra bytes** of
  DMA staging. Invisible, and optimized code already avoids it.

## Region-Free and Language (`--region-free`, `--language`)

The USA ROM checks the console at power-on. On a Japanese or a PAL console it
shows "DEVELOPED FOR USE ONLY WITH NTSC GENESIS SYSTEMS." and waits forever.
Yet the same code already holds what those consoles need: it reads bit 7 of
the version port (overseas) to pick the Japanese or English story script, the
Japanese HUD life label, the SEGA logo palette and two Dice Palace banner
names (Curry Rice / Melon Pan), and bit 6 (PAL) to move its VBlank DMA past the
bottom border.

- `--region-free` skips the check, so every console reaches the SEGA logo.
  A Japanese console then shows the Japanese script; a PAL console runs the
  game at 50 Hz, about 17% slower, with the game's own PAL DMA timing. The
  USA sound driver has no PAL tempo correction, so without `--pal-tempo` the
  music slows down too.
- `--language english|japanese` overwrites bit 7 of the RAM copy
  (`ConsoleVersion`) when the check passes, before anything reads it; every
  text, label and banner choice follows. The PAL bit is kept. `auto` leaves
  the console's own bit.
- The Japanese script runs on the USA code: it is not the Japanese release,
  whose other differences, if any, are not part of this switch.

Both live in `GameState_RegionMismatchWarning`
([`asm/game/frontend/region_mismatch_warning_state.s`](asm/game/frontend/region_mismatch_warning_state.s)).
In the vanilla layout every combination fits in the original 28 bytes (padded
with NOPs); `--no-region-free --language ...` keeps the check, written with
short branches to make room.

Checked in MAME (USA `genesis`, Japanese `megadrij`, PAL `megadriv`, 6,000
frames from power-on through the opening story and title):

| Build | USA console | Japanese console | PAL console |
|---|---|---|---|
| original | English | region warning | region warning |
| `--region-free` (vanilla code) | English, all 20 sampled frames identical to the original | Japanese | English, 50 Hz |
| default (all enhancements) | English, identical to `--no-region-free` | Japanese | — |
| `--no-region-free --language japanese` | Japanese | region warning | — |
| `--no-region-free --language english` | — | region warning | — |
| `--no-hd-pcm` (optimized code) | — | — | English, 50 Hz |

## PAL Music Tempo (`--pal-tempo`)

The music sequencer runs once per VBlank, so at 50 Hz every song plays about
17% slower. Sega's European cartridge (MK-01077, region `E`) fixed this in the
data instead of the code. Compared against the USA ROM with the USA build's
symbols, the European ROM has:

- the region check reversed (it continues on PAL consoles and warns on NTSC
  ones) and a longer warning text ("...WITH PAL AND FRENCH SECAM..."), which
  moves the code that follows by 18 bytes. Every other code difference is an
  address that moved with it;
- new multiplier and tempo-reload bytes in the headers of 26 of the 27 songs
  (`$81`-`$9A`; `$9B` is unchanged), retuned for 50 Hz;
- one PSG attenuation in song `$94` (5 vs 4, one step louder).

Nothing else differs: the sound driver, the song note data and the game code
are the same.

`--pal-tempo` copies the 27 multiplier/tempo pairs into
`SoundSong_PalTempoPairs`. When `SoundCommand_LoadSong` installs a song and the
console's PAL bit (6) is set, it takes the pair from that table instead of the
song header; on a 60 Hz console nothing changes. The song `$94` attenuation is
left alone. The extra 72 bytes need the relocatable layout; with the vanilla
code and no other relocating switch the ROM grows to 1,079,020 bytes because
the DPCM bank moves to the next 32 KiB Z80 window. `--no-pal-tempo` keeps the
original layout.

Checked in MAME over 5,000 frames from power-on (title and opening-story
songs), recording every primary channel's stream position each frame:

| ROM and console | Compared with | Result |
|---|---|---|
| `--pal-tempo`, vanilla code, PAL | European cartridge, PAL | all 994 note positions reached on the same frame |
| default build, PAL | European cartridge, PAL | 951 of 954 on the same frame, 3 off by 1-2 frames, the same jitter the default build shows against the USA ROM on NTSC |
| `--no-pal-tempo`, PAL | European cartridge, PAL | up to 284 frames late by the end of the title song |
| `--pal-tempo`, vanilla code, NTSC | USA ROM, NTSC | the same frames throughout; 3 one-frame sampling differences out of 3,746 |

Only the two songs that play without input were recorded; the other songs'
pairs are copied byte for byte from the European ROM. Not checked on a real
PAL console.

## Extra Controls (`--extra-controls`)

Gunstar Heroes reads only 3-button pads, and the free/fixed shot is chosen once,
at Player Select. With `--extra-controls`:

| Pad | Button | Effect |
|---|---|---|
| 6-button | X / Y / Z | weapon mode: first weapon only / second weapon only / both (the modes A cycles through) |
| 6-button | MODE | switch between free and fixed shot |
| any | C while paused | switch between free and fixed shot (C is the JUMP button after CONFIG remapping) |

- The shot changes only for the on-foot player while standing, crouching,
  running, turning, jumping, falling or hanging without firing; while firing,
  in the mine cart or on the linked player types the press is ignored. The
  change is the one Player Select makes (`playerShotVariant` `0`/`4`): the HUD
  portrait follows it, the attack resets, and the cursor sound plays. The
  saved choice that Player Select offers after a continue is not changed.
- X/Y/Z work wherever A does (paused too) and only with both weapon slots
  filled; like A with the `weapon-mode-a` fix, the attack resets only when
  the mode changes.
- Each player uses their own pad (P1 port 1, P2 port 2). The attract demo and
  scripted input ignore the extra buttons.
- In a `--practice` game C while paused still advances one frame, so there the
  shot changes with MODE only.

OPTIONS gets two rows between S.E. TEST and EXIT, both ON at power-on
(there is no save RAM, so the setting lasts until reset):

- **SHOT CHANGE** OFF ignores MODE and C-while-paused.
- **6 BUTTON** OFF reads the pads exactly as the original game does and
  ignores X/Y/Z/MODE.

How it works: the original reader runs one TH cycle per pad per frame, which a
6-button pad answers like a 3-button pad (it resets about 1.5 ms after the
last pulse). With 6 BUTTON on, `ControllerPort_ReadButtons` continues into
`ExtraControls_ReadSixButton`, which sends two more TH pulses: a 6-button pad
then reads 0 in bits 0-3, and its next read returns MODE/X/Y/Z. A 3-button pad
answers those pulses with its usual reads and gets no extra buttons. The
samples and both OPTIONS switches live at `$FFFFA2F0..$FFFFA2F5`, in the
block only boot clears. Hooks in the base game, each inside
`.if GH_EXTRA_CONTROLS`: the two pad-sample tails in `asm/engine/input.s`,
the heads of `PlayerAPressModeCycle_Update` and `PlayerCharacterRecord_Update`,
and the OPTIONS row table, renderer and EXIT text.

Checked in MAME with `md6button` and `mdpad` pads, on the default, practice
and vanilla-code (`--no-optimize --no-hd-pcm`) builds: X/Y/Z set modes 1/2/3;
MODE and C-while-paused switch the shot both ways and the HUD portrait follows,
also while paused; MODE while firing and each switch set to OFF change nothing;
C without pause still jumps; P2 on a 6-button pad in port 2 changes only P2;
the OPTIONS rows render, highlight and toggle; the normal pad byte stays
correct while X/Y/Z are held. Not checked on real hardware or with a
6-button pad that needs a longer reset.

## Practice and Debug Tools (`--practice`)

`python build.py build --practice` adds PRACTICE under OPTIONS on the title
menu. The practice menu (Up/Down choose a row, Left/Right or A/C change it,
Start begins, B leaves) sets:

| Row | Choices |
|---|---|
| STAGE | the seven stages |
| START AT | the opening, the stage's own checkpoint, or a boss (list below) |
| PLAYERS, SHOT, WEAPON 1, WEAPON 2 | 1 or 2 players, free or fixed shot, both weapon slots |
| LEVEL | Easy to Expert |
| VITALITY | normal, or infinite (refilled every frame) |
| SPEED | normal, half or quarter speed (presses during skipped frames are kept) |
| CPU METER | the backdrop turns magenta while game logic runs; the band shows how far into the next frame it reached, and a full screen is a lag frame |
| INFO | two extra Window rows under the HUD: player 1's screen position and 8.8 velocity, camera X, rank, the RNG state, active objects, sprites, and lag frames since the stage began |
| HITBOXES | corner marks on every primary and secondary collision box |
| REPLAY | off, RECORD or PLAY ([recording and replay](#recording-and-replay)) |

Start points:

| Stage | START AT |
|---|---|
| Ancient Ruins | opening, Papaya Dance, Bravoo Man (checkpoint), Pinky Roader |
| Underground Mine | opening, Seven Force (checkpoint), or one form alone: Soldier, Tiger, Crab, Blaster, Tails, Urchin, Eagle |
| Flying Battleship | opening, Spin Carrier (checkpoint), Swapping Reg, Smash Daisaku |
| Roadway | opening, mid-stage (second giant soldier), Smash Daisaku |
| Spaceflight | opening, ground base (checkpoint), Guard Device |
| Dice Palace | opening, the board (checkpoint), each of its 15 encounters |
| Final stage | opening, Pink Lobster, Orange, Black Fly, Green, Golden Silver (checkpoint) |

The game starts the way CONTINUE does after a game over, with the vitality the
original gives at that stage. While paused, C runs one frame, A+B+C restarts
from the chosen start point, and B+C returns to the practice menu; clearing the
stage also returns to it. CONTINUE after a game over also goes back to the
chosen start point. Settings stay until power-off.

Notes and limits:

- Dice Palace encounters start from the board: the practice code waits until
  the board is ready for the first roll, then lands player 1 on the chosen
  encounter as a die roll would. Returning from it continues on the board.
- Hitbox marks use only the sprite slots the game left free, so in busy scenes
  some boxes are missing; enemies are drawn before the players' shots. The
  corner tile lives at VRAM `$F380`, past the 224-line H-scroll table.
- Boss starts that are not checkpoints load the stage normally, then put the
  camera, the stage script and the objects where the real game has them just
  before that boss, using the stage's own loaders and routines where it has
  them. Small differences remain: some background bands scroll from a
  different offset, and the stage's own checkpoint value stays at the
  opening. `check-practice` (below) checks every start; Guard Device's fight
  was checked by hand to start as the real game's does.
- A Seven Force form start lets Soldier Force appear, then knocks it out and
  leaves the chosen form as the fight's only remaining one; the game's own
  shuffle and defeat code does the rest. Soldier Force alone ends the fight
  after Soldier.
- Colonel Orange's Flying Battleship turret has no start of its own.
- Practice state uses `$FFFFA2C0..$FFFFA2EF` of `$FFFFA2C0..$FFFFA2FF`, a block
  only boot clears; the extra controls use `$FFFFA2F0..$FFFFA2F5` of it.
- Hooks in the base game (about 56 bytes): the title menu, the game-state table (state `$54`),
  `Gameplay_RunPipeline`, `Gameplay_CommitStageCompletion`, the VBlank
  handler (game-state call, lag count, and the replay call after the pads are
  polled), the end of
  `SpriteRenderer_BuildFrame` and the stage loader
  (`StageEntry_LoadSelectedStage`), each inside `.if GH_PRACTICE`. A few
  stage routines and command lists the boss starts call are now `.global`;
  that changes no ROM bytes.

### Recording and replay

With REPLAY set to RECORD, START GAME records the game from its first frame to
its end: back to the practice menu (B+C, or clearing the stage), or to the
title after a game over without CONTINUE. Both pads are recorded, the
6-button X/Y/Z/MODE included. PLAY starts the recorded game again with the
recorded settings and plays the recorded buttons; the game is the same, frame
for frame. START on either pad ends a replay and hands the game to the pads
(the same press pauses it); a replay also ends where its recording ended.
PLAY with no finished recording, or one made by a different ROM, plays the
menu's error sound and stays in the menu.

The recording is kept in battery-backed SRAM, so it survives power-off: with
`--practice` the header declares 32 KiB on the odd bytes at
`$200001..$20FFFF` (the [settings save](#settings-save---save-settings) keeps
the first 32 bytes). Each run of identical pad samples takes 4 bytes
(length 1..255, pad 1, pad 2, X/Y/Z/MODE of both), so 8,176 runs fit: about
2 minutes 15 seconds if the buttons change every frame, much more in normal
play. A full SRAM ends the recording there and the game goes on.

How it stays exact:

- The VBlank handler reads the pads once per game update, right before the
  game logic runs; lag frames read neither the pads nor run the game. The
  replay call sits right after that read (`Practice_MoviePoll`), so RECORD and
  PLAY handle exactly one sample per game update, through pauses, single
  steps, slow motion, restarts, game overs and CONTINUE. PLAY replaces the
  read buttons and derives pressed and released from the previous sample, as
  the pad reader does; the samples are taken after the CONFIG button mapping.
- What the game does follows from its state at START GAME, so the recording
  keeps that state and PLAY restores it: the menu rows STAGE..HITBOXES,
  SHOT CHANGE and 6 BUTTON, the random state, and both frame counters
  (`GameStateFrameCounter`, `SceneFrameCounter`). Both modes start from
  released pads.
- The header (bytes 32..60) holds `R`, `P`, version 1, the length, that state
  and the ROM header's checksum. `R` is cleared when recording starts and
  written last, so a recording cut short by a reset or power-off is never
  played.

Checked in MAME (`check-practice` below, plus longer runs by hand), not on
hardware:

- Two-player games on 6-button pads, with random buttons, pauses, single
  steps, an A+B+C restart, and a game over with CONTINUE, replayed identically
  after a reboot. Before PLAY the menu rows, the extra-control settings and
  the random state were changed. Up to 3,911 game updates, at all three
  speeds and in both code layouts.
- Taking over with START, both refusals, and a recording that fills SRAM
  (identical for its first 8,055 updates, then the pads take over).
- A test ROM that skipped restoring the random state fails the check.

### Checking the practice tools

`python build.py check-practice` builds two practice ROMs into
`build/check-practice/`, one with the vanilla code and HD PCM off and one with
every default enhancement, writes their symbol listings, and runs 73 headless
MAME runs on both (`tools/check_practice.py`, six at a time, about 1 min 40 s).
The start points are read from the start lists in `extra/practice/practice.s`,
so a new start is checked without other changes. Each run opens the practice
menu from the title screen, writes the menu settings into RAM and starts:

- **Every start (46):** holding Right and B with infinite vitality, the game
  must stay in gameplay for 900 game updates. The state 10 updates in (stage,
  scene step, camera, player position, auxiliary record) must match between
  the two layouts, and every start after a stage's first must enter
  differently from that first start, so a start that ignores its setup fails.
- **Every boss start but Guard Device (20):** with the bosses forced down
  (every 30 frames any record above 1 vitality gets 1; every 300 frames any
  record still at or above 0 gets -1), the fight must end within 24,000
  frames: the scene step reaches the step the stage script moves to after
  that fight, or the stage clears back to the menu. A scripted player cannot
  finish every stage after its boss, so most use the step.
- **Four boss starts' CONTINUE (Soldier Force, the Battleship Smash Daisaku,
  Pink Lobster, Black Fly):** 120 updates in, the run switches the game to
  its game-over state and presses Start on CONTINUE; the stage must come back
  at the same scene step. It switches state directly because a player only
  dies from a hit that lands, which a scripted run cannot count on.
- **REPLAY (3: the Ancient Ruins opening, Papaya Dance at half speed, Tiger
  Force at quarter speed):** three MAME sessions sharing one SRAM, with
  6-button pads in both ports. PLAY with empty SRAM must stay in the menu.
  RECORD plays two players with random buttons for 3,000 frames, with a
  pause and single steps, then returns to the menu with B+C. After a reboot,
  PLAY with other menu rows, the extra-control settings off and a scrambled
  random state must run the same number of game updates with the same state
  in every one (a hash of the random state, camera, scene step and both
  players' position and vitality).

Game updates are counted with a MAME write tap on `SceneFrameCounter`, which
the gameplay loop advances at the end of each update, and the state is read
there. Reading it at the end of a video frame instead gives different values
for the two layouts, because a heavy update can still be running then. Only
the start state is compared between layouts: the random state advances on
every VBlank, loads included, and the optimized code loads faster.
`python tools/check_practice.py --only NAME --mode load|clear|continue|replay
--layout vanilla|optimized` reruns part of it on the ROMs already built.

## Settings Save (`--save-settings`)

Off by default. The header declares 32 bytes of battery-backed SRAM on the odd
bytes at `$200001..$20003F` (`"RA"`, `$F820`; with `--practice`, 32 KiB up to
`$20FFFF` for [recording and replay](#recording-and-replay)), above every ROM
this project builds, and [`extra/save/save_settings.s`](extra/save/save_settings.s) keeps
one record there:

| Bytes | Contents |
|---|---|
| 3 | `G`, `H`, version 1 |
| 1 | OPTIONS level (`OptionsDifficultySetting`: 0/2/4/6) |
| 6 | both pads' CONFIG bindings (`Controller1/2_Select/Shot/JumpSourceBit`) |
| 2 | SHOT CHANGE and 6 BUTTON (`--extra-controls`; 0 otherwise) |
| 12 | the practice menu rows STAGE..HITBOXES (`--practice`; 0 otherwise) |
| 1 | checksum: `$5A` plus the 21 bytes above, modulo 256 |

The record is written when OPTIONS finishes its exit and when the practice
menu starts a game or exits, and read on every reset, right after boot sets
the defaults. A record with a wrong header, version or checksum is ignored.
Each value is checked before it replaces a default: the level must be 0, 2, 4
or 6, a pad's three bindings must be A, B and C once each (otherwise that pad
keeps A/B/C), and a practice row outside its menu's range goes back to its
default (`Practice_ClampSettings`; START is checked against the saved stage).
Fields a build lacks are stored as 0 and ignored on load, so builds with and
without practice or the extra controls can share a save. SRAM is mapped
(`$A130F1` bit 0) only while it is read or written.

Checked in MAME (its `genesis` driver saves the SRAM to `nvram/genesis/`):
settings changed in OPTIONS and in the practice menu came back after a new
power-on, including an out-of-range practice row reset to its default. A
record with a bad checksum left every default, one with a pad bound to A
twice kept that pad's defaults and loaded the rest, and a build without
practice or extra controls loaded the level and bindings from a practice
build's save. Not checked on hardware or with other emulators' SRAM handling.

Hooks in the base game, each inside `.if GH_SAVE_SETTINGS`: the boot sequence
after the work RAM clear, `OptionsMenu_CompleteExit`, the practice menu's fade
start, and the header's backup RAM field.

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
  sound/           68000 sound runtime; original Z80 DPCM driver and HD PCM mixer
  data/            Non-code ROM assets grouped by domain:
    sprites/       Packed and cached sprite mappings and tile banks
    palettes/      Scene, menu, story, and logo palettes
    text/          Japanese/English text scripts, pointer tables, banner messages, font
    commands/      Resource command lists for stages, menus, and story scenes
    tables/        Object placements, appearance scripts, waveforms, attract inputs
    graphics/      HUD tiles/portraits, logo geometry, sky streak graphics
    compressed/    Compressed multi-stage graphics and map banks
    padding/       Fixed ROM alignment padding blocks
  gnu/             Shared hardware, RAM, VDP, object, stage, and sound `.inc` headers,
                   plus `enhancements.inc` (switch defaults, `Bcc.opt`/`vanilla_nop`/`fix_pad` macros)
assets/            Local gitignored extracted/editable/generated asset staging
config/            ROM identity (`rom.toml`), module manifest (`segments.toml`), RAM rules
src/tools/         Python build, asset conversion, tile pre-bake, and verification library
tools/             CLI entry points invoked by the Makefile
extra/practice/    The --practice module, linked above the base ROM
extra/controls/    The --extra-controls module (6-button pads, in-game shot change)
extra/save/        The --save-settings module (settings kept in SRAM)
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
