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
    .if GH_PER_STAGE_SAMPLES && (GH_HD_PCM == 0)
    .error "GH_PER_STAGE_SAMPLES requires GH_HD_PCM"
    .endif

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
