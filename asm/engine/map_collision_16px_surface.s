/* MODULE OWNERSHIP */
/* @module map_collision_16px_surface $00BE20 $00C008 */
/* @region m68k_code map_collision_16px_resolver $00BE20 $00BE94 */
/* @region pointer_table map_collision_16px_surface_table $00BE94 $00BF14 */
/* @region m68k_code map_collision_16px_surface_handlers $00BF14 $00C008 */
/* @external MapCollision_SurfaceApplyFrameParityY $00BD20 */
/* END MODULE OWNERSHIP */
/*
 * Sixteen-pixel cell alignment and full/half surface profiles.
 * This synchronous variant has no known static entry reference. Its safe
 * numeric type domain is $00..$3F, narrower than QueryPoint's result domain:
 * the apparent $60 parity route is unreachable and must not be inferred from
 * the eight-pixel resolver. Coordinate arithmetic wraps at word width.
 */

    .section .rom.map_collision_16px_surface,"ax",@progbits

    .extern MapCollision_SurfaceApplyFrameParityY

    .include "../gnu/game_ram.inc"

/*
 * $00..$0F leave the point alone; $10..$1F align X to offsets 0/8/15/7,
 * selected by type bits 2/0. $20..$3F select a vertical profile. For authored
 * byte types $40..$7F, the unchecked dispatch reads beyond the 32-row table.
 * @input D0.w scene-relative X
 * @input D1.w scene-relative Y
 * @input D2.w numeric type $00..$3F; not the complete QueryPoint result set
 * @output D0.w corrected X for $10..$1F; unchanged otherwise
 * @output D1.w corrected Y for $20..$3F; unchanged otherwise
 * @trash D2 A0
 * @note All upper data words survive. D2 is scratch; CCR is path-dependent,
 * not a contact predicate. Only shared origins are read; no RAM is written.
 */
MapCollision_ResolveSurfaceOffset16:
    subi.w  #0x20, d2
    bpl.opt  MapCollision_Surface16Dispatch
    cmpi.w  #0x40, d2 /* unreachable after the preceding BPL; original logic */
    beq.w  MapCollision_SurfaceApplyFrameParityY
    addi.w  #0x10, d2
    bmi.opt  MapCollision_Surface16Return
    btst  #0x2, d2
    bne.opt  MapCollision_Surface16SelectUpperEdge
    lsr.w  #0x1, d2
    bcs.opt  MapCollision_Surface16XAlign8
    add.w  CollisionMapOriginX.w, d0
    andi.w  #0xFFF0, d0
    sub.w  CollisionMapOriginX.w, d0
    rts
MapCollision_Surface16XAlign8:
    add.w  CollisionMapOriginX.w, d0
    andi.w  #0xFFF0, d0
    sub.w  CollisionMapOriginX.w, d0
    addq.w  #0x8, d0
    rts
MapCollision_Surface16SelectUpperEdge:
    lsr.w  #0x1, d2
    bcs.opt  MapCollision_Surface16XAlign7
    add.w  CollisionMapOriginX.w, d0
    andi.w  #0xFFF0, d0
    sub.w  CollisionMapOriginX.w, d0
    addi.w  #0xF, d0
    rts
MapCollision_Surface16XAlign7:
    add.w  CollisionMapOriginX.w, d0
    andi.w  #0xFFF0, d0
    sub.w  CollisionMapOriginX.w, d0
    addq.w  #0x7, d0
MapCollision_Surface16Return:
    rts
MapCollision_Surface16Dispatch:
    asl.w  #0x2, d2
    movea.l  MapCollision_SurfaceHandlerTable16(pc, d2.w), a0
    jmp  (a0)

/* Absolute handler pointers, indexed by 4 * (type - $20). Eight-row groups
 * have the same profile order as the 8px table. $28..$2F repeats $20..$27;
 * $38..$3F repeats $30..$37. Flat offsets are 15/7 in the first half and 0/8
 * in the second. Ramps use x=(D0+originX)&15 and an aligned scene-relative
 * yBase: reverse=15-x, forward=x; half profiles shift right and may add 8. */
MapCollision_SurfaceHandlerTable16:
    .4byte  MapCollision_Surface16Align15
    .4byte  MapCollision_Surface16ReverseRamp16
    .4byte  MapCollision_Surface16ReverseRamp8To15
    .4byte  MapCollision_Surface16ReverseRamp0To7
    .4byte  MapCollision_Surface16Align7
    .4byte  MapCollision_Surface16ForwardRamp16
    .4byte  MapCollision_Surface16ForwardRamp8To15
    .4byte  MapCollision_Surface16ForwardRamp0To7
    .4byte  MapCollision_Surface16Align15
    .4byte  MapCollision_Surface16ReverseRamp16
    .4byte  MapCollision_Surface16ReverseRamp8To15
    .4byte  MapCollision_Surface16ReverseRamp0To7
    .4byte  MapCollision_Surface16Align7
    .4byte  MapCollision_Surface16ForwardRamp16
    .4byte  MapCollision_Surface16ForwardRamp8To15
    .4byte  MapCollision_Surface16ForwardRamp0To7
    .4byte  MapCollision_Surface16Align0
    .4byte  MapCollision_Surface16ReverseRamp16
    .4byte  MapCollision_Surface16ReverseRamp8To15
    .4byte  MapCollision_Surface16ReverseRamp0To7
    .4byte  MapCollision_Surface16Align8
    .4byte  MapCollision_Surface16ForwardRamp16
    .4byte  MapCollision_Surface16ForwardRamp8To15
    .4byte  MapCollision_Surface16ForwardRamp0To7
    .4byte  MapCollision_Surface16Align0
    .4byte  MapCollision_Surface16ReverseRamp16
    .4byte  MapCollision_Surface16ReverseRamp8To15
    .4byte  MapCollision_Surface16ReverseRamp0To7
    .4byte  MapCollision_Surface16Align8
    .4byte  MapCollision_Surface16ForwardRamp16
    .4byte  MapCollision_Surface16ForwardRamp8To15
    .4byte  MapCollision_Surface16ForwardRamp0To7

MapCollision_Surface16Align0:
    add.w  CollisionMapOriginY.w, d1
    andi.w  #0xFFF0, d1
    sub.w  CollisionMapOriginY.w, d1
    rts

MapCollision_Surface16Align15:
    add.w  CollisionMapOriginY.w, d1
    andi.w  #0xFFF0, d1
    sub.w  CollisionMapOriginY.w, d1
    addi.w  #0xF, d1
    rts

MapCollision_Surface16ReverseRamp16:
    move.w  d0, d2
    add.w  CollisionMapOriginX.w, d2
    addq.w  #0x1, d2
    neg.w  d2
    andi.w  #0xF, d2
    add.w  CollisionMapOriginY.w, d1
    andi.w  #0xFFF0, d1
    sub.w  CollisionMapOriginY.w, d1
    add.w  d2, d1
    rts

MapCollision_Surface16ReverseRamp8To15:
    move.w  d0, d2
    add.w  CollisionMapOriginX.w, d2
    addq.w  #0x1, d2
    neg.w  d2
    andi.w  #0xF, d2
    asr.w  #0x1, d2
    addq.w  #0x8, d2
    add.w  CollisionMapOriginY.w, d1
    andi.w  #0xFFF0, d1
    sub.w  CollisionMapOriginY.w, d1
    add.w  d2, d1
    rts

MapCollision_Surface16ReverseRamp0To7:
    move.w  d0, d2
    add.w  CollisionMapOriginX.w, d2
    addq.w  #0x1, d2
    neg.w  d2
    andi.w  #0xF, d2
    asr.w  #0x1, d2
    add.w  CollisionMapOriginY.w, d1
    andi.w  #0xFFF0, d1
    sub.w  CollisionMapOriginY.w, d1
    add.w  d2, d1
    rts

MapCollision_Surface16Align8:
    add.w  CollisionMapOriginY.w, d1
    andi.w  #0xFFF0, d1
    sub.w  CollisionMapOriginY.w, d1
    addq.w  #0x8, d1
    rts

MapCollision_Surface16Align7:
    add.w  CollisionMapOriginY.w, d1
    andi.w  #0xFFF0, d1
    sub.w  CollisionMapOriginY.w, d1
    addq.w  #0x7, d1
    rts

MapCollision_Surface16ForwardRamp16:
    move.w  d0, d2
    add.w  CollisionMapOriginX.w, d2
    andi.w  #0xF, d2
    add.w  CollisionMapOriginY.w, d1
    andi.w  #0xFFF0, d1
    sub.w  CollisionMapOriginY.w, d1
    add.w  d2, d1
    rts

MapCollision_Surface16ForwardRamp8To15:
    move.w  d0, d2
    add.w  CollisionMapOriginX.w, d2
    andi.w  #0xF, d2
    asr.w  #0x1, d2
    addq.w  #0x8, d2
    add.w  CollisionMapOriginY.w, d1
    andi.w  #0xFFF0, d1
    sub.w  CollisionMapOriginY.w, d1
    add.w  d2, d1
    rts

MapCollision_Surface16ForwardRamp0To7:
    move.w  d0, d2
    add.w  CollisionMapOriginX.w, d2
    andi.w  #0xF, d2
    asr.w  #0x1, d2
    add.w  CollisionMapOriginY.w, d1
    andi.w  #0xFFF0, d1
    sub.w  CollisionMapOriginY.w, d1
    add.w  d2, d1
    rts
