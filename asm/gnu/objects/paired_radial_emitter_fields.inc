/* One-shot paired radial burst input, consumed by selector $008C.
 * Angles are byte indices into the 32-longword sine/cosine cycle. The first
 * index must be longword-aligned in $00..$7C; subsequent indices wrap at $7C.
 * LastChildIndex is a DBRA counter: N requests N+1 children, alternating
 * from the centre angle toward +step and -step. It does not count pairs. */

    .ifndef GUNSTAR_GNU_OBJECT_PAIRED_RADIAL_EMITTER_FIELDS_INC
    .set GUNSTAR_GNU_OBJECT_PAIRED_RADIAL_EMITTER_FIELDS_INC,1

    .equ PairedRadialEmitter_AnglePhase, 0x48
    .equ PairedRadialEmitter_LastChildIndex, 0x4A
    .equ PairedRadialEmitter_AngleStep, 0x4C

    .endif
