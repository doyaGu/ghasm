/*
 * Optional enhancement switches, force-included into every GNU M68K module.
 *
 * build.py passes each switch as --defsym NAME=0|1. A module assembled without
 * them (or with every switch 0) produces the vanilla bytes, so `build.py
 * verify` stays byte-exact against the original ROM.
 *
 *   GH_PERF                    CPU/DMA optimizations from the perf branch
 *   GH_HD_PCM                  2 MiB ROM with the Z80 3-channel HD PCM mixer
 *   GH_HD_PCM_STAGE_TABLES     per-stage HD PCM descriptor tables (needs GH_HD_PCM)
 *
 * Code that only one mode assembles sits in `.if GH_PERF` / `.else` / `.endif`
 * blocks (or the matching GH_HD_PCM blocks).
 */
    .ifndef GH_PERF
    .equ GH_PERF, 0
    .endif
    .ifndef GH_HD_PCM
    .equ GH_HD_PCM, 0
    .endif
    .ifndef GH_HD_PCM_STAGE_TABLES
    .equ GH_HD_PCM_STAGE_TABLES, 0
    .endif
    .if GH_HD_PCM_STAGE_TABLES && (GH_HD_PCM == 0)
    .error "GH_HD_PCM_STAGE_TABLES requires GH_HD_PCM"
    .endif

/*
 * Bcc.ps: a branch the perf build shortens. It assembles as Bcc.s with
 * GH_PERF and as the original Bcc.w otherwise; the target must be in byte
 * range in the perf build.
 */
    .irp cc, ra,sr,hi,ls,cc,cs,ne,eq,vc,vs,pl,mi,ge,lt,gt,le
    .macro b\cc\().ps target
    .if GH_PERF
    b\cc\().s \target
    .else
    b\cc\().w \target
    .endif
    .endm
    .endr

/*
 * pcrel_pad: the original ROM follows many PC-relative LEA/JSR/JMP
 * instructions with a padding NOP that is never needed. The vanilla build
 * keeps it; the perf build drops it.
 */
    .macro pcrel_pad
    .if GH_PERF == 0
    nop
    .endif
    .endm
