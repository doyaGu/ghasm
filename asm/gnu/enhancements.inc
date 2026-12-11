/*
 * Optional enhancement switches, force-included into every GNU M68K module.
 *
 * build.py passes each switch as --defsym NAME=0|1. A module assembled without
 * them (or with every switch 0) produces the vanilla bytes, so `build.py
 * verify` stays byte-exact against the original ROM.
 *
 *   GH_OPTIMIZE           optimized 68000 code (less slowdown, same game logic)
 *   GH_HD_PCM             2 MiB ROM; the Z80 mixes 8-bit PCM samples on 3 channels
 *   GH_PER_STAGE_SAMPLES  per-stage HD PCM sample tables (needs GH_HD_PCM)
 *   GH_PRACTICE           practice and debug tools; their code is the extra/practice
 *                         module, pinned above 1 MiB (relocatable layout only)
 *   GH_FIX_*              one switch per original-game bug fix (see below)
 *   GH_REGION_FREE        play on Japanese and PAL consoles (no region warning)
 *   GH_LANGUAGE           0 follows the console, 1 forces English, 2 Japanese text
 *   GH_EXTRA_CONTROLS     6-button X/Y/Z/MODE and the in-game shot change, with two
 *                         OPTIONS rows; code in the extra/controls module above 1 MiB
 *   GH_SAVE_SETTINGS      keep OPTIONS, extra-control and practice settings in a small
 *                         battery-backed SRAM; code in the extra/save module above 1 MiB
 *   GH_PAL_TEMPO          on a 50 Hz console, load each song's tempo from the European
 *                         cartridge's values (relocatable layout only)
 *
 * Code that only one mode assembles sits in `.if GH_OPTIMIZE` / `.else` /
 * `.endif` blocks (or the matching GH_HD_PCM / GH_PER_STAGE_SAMPLES ones).
 */
    .ifndef GH_OPTIMIZE
    .equ GH_OPTIMIZE, 0
    .endif
    .ifndef GH_HD_PCM
    .equ GH_HD_PCM, 0
    .endif
    .ifndef GH_PER_STAGE_SAMPLES
    .equ GH_PER_STAGE_SAMPLES, 0
    .endif
    .ifndef GH_PRACTICE
    .equ GH_PRACTICE, 0
    .endif
    .ifndef GH_REGION_FREE
    .equ GH_REGION_FREE, 0
    .endif
    .ifndef GH_LANGUAGE
    .equ GH_LANGUAGE, 0
    .endif
    .ifndef GH_EXTRA_CONTROLS
    .equ GH_EXTRA_CONTROLS, 0
    .endif
    .ifndef GH_SAVE_SETTINGS
    .equ GH_SAVE_SETTINGS, 0
    .endif
    .ifndef GH_PAL_TEMPO
    .equ GH_PAL_TEMPO, 0
    .endif
    .if GH_PER_STAGE_SAMPLES && (GH_HD_PCM == 0)
    .error "GH_PER_STAGE_SAMPLES requires GH_HD_PCM"
    .endif

/*
 * GH_RELOCATED is not a switch: build.py sets it when the link is relocatable
 * (--optimize, --hd-pcm, --practice, --extra-controls, --save-settings,
 * --pal-tempo, or the reloc command).
 * Code that read fixed ROM addresses uses the original ROM's values then.
 */
    .ifndef GH_RELOCATED
    .equ GH_RELOCATED, 0
    .endif

/*
 * Original-game bug fixes. build.py sets every GH_FIX_* switch (--bug-fixes,
 * --skip-fix NAME); a missing one is 0. src/tools/enhancements.py keeps the
 * same list with each fix's description.
 */
    .irp fix, EXPERT_RANK,TITLE_MENU_FADE,OPTIONS_EXIT_FADE,STAGE_SELECT_2P,WEAPON_MODE_A,HANG_WALL_CONTACT,FINALE_2P_TRACKING,SEVEN_FORCE_CLEANUP,PLACEMENT_EVICTION,ORBIT_SPAWN_FAILURE,PAPAYA_SCORE,SHARED_SCORE,POOL_BOUND,SPRITE_CACHE_FULL,SOUND_TEST_STOP,PICKUP_SHARE
    .ifndef GH_FIX_\fix
    .equ GH_FIX_\fix, 0
    .endif
    .endr

/*
 * fix_pad start, size: end a bug-fix (or region) block that began at label `start`. The
 * vanilla layout keeps every module at its original address, so there the
 * block is padded with NOPs to `size`, the byte size of the vanilla code it
 * replaces, and must not be larger. Optimized code is relocated and is not
 * padded. Put the call after an unconditional branch or RTS when possible, so
 * the padding never executes.
 */
    .macro fix_pad start, size
    .if GH_OPTIMIZE == 0
    .if (. - \start) > \size
    .error "bug fix at \start is larger than the vanilla code it replaces"
    .endif
    .fill (\size - (. - \start)) / 2, 2, 0x4E71
    .endif
    .endm

/*
 * Bcc.opt: a branch that optimized code shortens. It assembles as Bcc.s with
 * GH_OPTIMIZE and as the vanilla Bcc.w otherwise; the target must be in byte
 * range in the optimized build.
 */
    .irp cc, ra,sr,hi,ls,cc,cs,ne,eq,vc,vs,pl,mi,ge,lt,gt,le
    .macro b\cc\().opt target
    .if GH_OPTIMIZE
    b\cc\().s \target
    .else
    b\cc\().w \target
    .endif
    .endm
    .endr

/*
 * vanilla_nop: a NOP that only the vanilla code has. The original ROM follows
 * many PC-relative LEA/JSR/JMP instructions with one; it does nothing, so
 * optimized code drops it.
 */
    .macro vanilla_nop
    .if GH_OPTIMIZE == 0
    nop
    .endif
    .endm
