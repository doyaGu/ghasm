/* MODULE OWNERSHIP */
/* @module map_collision_core $00B94A $00BE20 */
/* @region m68k_code map_collision_point_query $00B94A $00B9A2 */
/* @region structured_data map_collision_flip_table $00B9A2 $00BA22 */
/* @region m68k_code map_collision_query_filters $00BA22 $00BBAE */
/* @region structured_data map_collision_class_table $00BBAE $00BC2E */
/* @region m68k_code map_collision_surface_resolver $00BC2E $00BCA0 */
/* @region pointer_table map_collision_surface_table $00BCA0 $00BD20 */
/* @region m68k_code map_collision_surface_handlers $00BD20 $00BE20 */
/* END MODULE OWNERSHIP */
/*
 * Point queries, numeric type filters and eight-pixel surface correction.
 * Scene-relative integer words address a periodic 512x512 foreground window.
 * Cells contain VDP tile words; their low 11 bits select a raw attribute byte.
 * QueryPoint applies tile flips, whereas QueryClass classifies the raw byte.
 * The map and referenced attribute bytes must already be initialized, with
 * raw attributes below $80 for the two native 128-entry tables.
 *
 * Query/surface services only read shared RAM. Data-register operations retain
 * upper words, except the unrooted class-test wrapper's MOVEM.W restoration.
 * Numeric types describe geometry, not conjectured gameplay materials.
 */

    .section .rom.map_collision_core,"ax",@progbits

    .global MapCollision_QueryPointPreserveCoordinates
    .global MapCollision_QueryPoint
    .global MapCollision_QueryPreserve_Keep20Plus
    .global MapCollision_QueryPreserve_Keep20To37
    .global MapCollision_QueryPreserve_Keep28To2F
    .global MapCollision_QueryPreserve_KeepLowBit2Clear
    .global MapCollision_QueryPreserve_KeepLowBit2Set
    .global MapCollision_QueryClass
    .global MapCollision_ResolveSurfaceOffset
    .global MapCollision_SurfaceApplyFrameParityY
    .if GH_OPTIMIZE
    .global MapCollision_FlipTransformTable
    .endif

    .include "../gnu/game_ram.inc"

/*
 * Query without losing the point or the caller's map pointer.
 * @input D0.w scene-relative X
 * @input D1.w scene-relative Y
 * @output D2.w transformed type; Z iff zero, N/V/C/X clear
 * @preserve D0 D1 A0
 * @note D2's upper word is retained; stack use is balanced.
 */
MapCollision_QueryPointPreserveCoordinates:
    movem.l  d0-d1/a0, -(a7)
    .if GH_OPTIMIZE
    bsr.s  MapCollision_QueryPoint
    .else
    jsr  MapCollision_QueryPoint(pc)
    nop
    .endif
    movem.l  (a7)+, d0-d1/a0
    rts
/*
 * Add the map origin modulo 65536, then select an 8x8 cell modulo 512 pixels.
 * Byte offset = 2 * ((worldX >> 3) & 63) + 128 * ((worldY >> 3) & 63).
 * @input D0.w scene-relative X
 * @input D1.w scene-relative Y
 * @output D2.w 0, $10/$11/$14/$15/$18/$19/$1C/$1D, $20..$3F or $60
 * @trash D0 D1 A0
 * @note D0/D1/D2 upper words survive. Z iff D2.w is zero; N/V/C/X clear.
 * @effect Reads foreground cells, attributes and CollisionMapOriginX/Y.
 */
MapCollision_QueryPoint:
    add.w  CollisionMapOriginX.w, d0
    add.w  CollisionMapOriginY.w, d1
    lsr.w  #0x2, d0
    andi.w  #0x7E, d0
    lsl.w  #0x4, d1
    andi.w  #0x1F80, d1
    add.w  d1, d0
MapCollision_ReadCell:
    lea.l  SceneMap_ForegroundExpandedTileMap.l, a0 /* 64 rows x 64 word cells */
    move.w  (a0, d0.w), d0
    move.w  d0, d1
    andi.w  #0x7FF, d0
    .if GH_OPTIMIZE
    lea.l  (SceneMap_CollisionAttributes-SceneMap_ForegroundExpandedTileMap)(a0), a0 /* collision type by tile index */
    .else
    lea.l  SceneMap_CollisionAttributes.l, a0 /* collision type by tile index */
    .endif
    clr.w  d2
    move.b  (a0, d0.w), d2
    .if GH_OPTIMIZE
    beq.s  MapCollision_QueryPointReturn
    andi.w  #0x1800, d1
    beq.s  MapCollision_FlipLookup
    .else
    beq.w  MapCollision_QueryPointReturn
    .endif
    lsr.w  #0x6, d1
    and.w  d2, d1
    .if GH_OPTIMIZE == 0
    andi.w  #0x60, d1
    .endif
    lsr.w  #0x2, d1
    eor.w  d1, d2
    .if GH_OPTIMIZE
MapCollision_FlipLookup:
    .endif
    move.b  MapCollision_FlipTransformTable(pc, d2.w), d2
MapCollision_QueryPointReturn:
    rts

/*
 * Indexed by raw ^ (((tileWord >> 6) & raw & $60) >> 2).
 * Tile bits 11/12 toggle raw index bits 3/4 only when raw bits 5/6 enable them.
 * Rows are raw-index $00, $10, ... $70; entries are transformed numeric types.
 */
MapCollision_FlipTransformTable:
    .byte  0x00,0x60,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
    .byte  0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
    .byte  0x18,0x19,0x00,0x00,0x10,0x11,0x00,0x00,0x1C,0x1D,0x00,0x00,0x14,0x15,0x00,0x00
    .byte  0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
    .byte  0x38,0x3C,0x00,0x00,0x30,0x34,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
    .byte  0x28,0x2C,0x00,0x00,0x20,0x24,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
    .byte  0x39,0x3A,0x3B,0x00,0x31,0x32,0x33,0x00,0x3D,0x3E,0x3F,0x00,0x35,0x36,0x37,0x00
    .byte  0x2D,0x2F,0x2E,0x00,0x25,0x27,0x26,0x00,0x29,0x2B,0x2A,0x00,0x21,0x23,0x22,0x00

/* Unrooted pair: the same contracts as QueryPoint, selecting the top-left
 * 8x8 cell of an aligned 16x16 group. This is not a separate tile-map format. */
MapCollision_Query16x16PointPreserveCoordinates:
    movem.l  d0-d1/a0, -(a7)
    .if GH_OPTIMIZE
    bsr.s  MapCollision_Query16x16Point
    .else
    jsr  MapCollision_Query16x16Point(pc)
    nop
    .endif
    movem.l  (a7)+, d0-d1/a0
    rts
MapCollision_Query16x16Point:
/*
 * Select the top-left cell of each 16x16 pair, then share the ordinary
 * map/collision lookup body.
 */
    add.w  CollisionMapOriginX.w, d0
    add.w  CollisionMapOriginY.w, d1
    lsr.w  #0x2, d0
    andi.w  #0x7C, d0
    lsl.w  #0x4, d1
    andi.w  #0x1F00, d1
    add.w  d1, d0
    bra.w  MapCollision_ReadCell

/*
 * Each filter returns zero on rejection and leaves Z iff D2.w is zero, X=0.
 * Successful Keep20Plus has N/V/C=0; the other filters have N/C=1, V=0.
 * Preserve forms keep full D0/D1/A0. Unrooted non-preserve forms instead use
 * QueryPoint's scratch contract. All forms retain D2's upper word.
 * @input D0.w scene-relative X
 * @input D1.w scene-relative Y
 * @output D2.w $20..$3F or $60; zero otherwise
 * @preserve D0 D1 A0
 */
MapCollision_QueryPreserve_Keep20Plus:
    bsr.w  MapCollision_QueryPointPreserveCoordinates
    beq.opt  MapCollision_PreserveKeep20PlusReturn
    cmpi.w  #0x1F, d2
    bhi.opt  MapCollision_PreserveKeep20PlusReturn
    clr.w  d2
MapCollision_PreserveKeep20PlusReturn:
    rts

MapCollision_Query_Keep20Plus:
    bsr.w  MapCollision_QueryPoint
    beq.opt  MapCollision_Keep20PlusReturn
    cmpi.w  #0x1F, d2
    bhi.opt  MapCollision_Keep20PlusReturn
    clr.w  d2
MapCollision_Keep20PlusReturn:
    rts

/*
 * @input D0.w scene-relative X
 * @input D1.w scene-relative Y
 * @output D2.w $20..$37; zero otherwise; Z iff zero
 * @preserve D0 D1 A0
 */
MapCollision_QueryPreserve_Keep20To37:
    bsr.w  MapCollision_QueryPointPreserveCoordinates
    cmpi.w  #0x20, d2
    bcs.opt  MapCollision_PreserveKeep20To37Reject
    cmpi.w  #0x38, d2
    bcs.opt  MapCollision_PreserveKeep20To37Return
MapCollision_PreserveKeep20To37Reject:
    clr.w  d2
MapCollision_PreserveKeep20To37Return:
    rts

MapCollision_Query_Keep20To37:
    bsr.w  MapCollision_QueryPoint
    cmpi.w  #0x20, d2
    bcs.opt  MapCollision_Keep20To37Reject
    cmpi.w  #0x38, d2
    bcs.opt  MapCollision_Keep20To37Return
MapCollision_Keep20To37Reject:
    clr.w  d2
MapCollision_Keep20To37Return:
    rts

/*
 * @input D0.w scene-relative X
 * @input D1.w scene-relative Y
 * @output D2.w $28..$2F; zero otherwise; Z iff zero
 * @preserve D0 D1 A0
 */
MapCollision_QueryPreserve_Keep28To2F:
    bsr.w  MapCollision_QueryPointPreserveCoordinates
    cmpi.w  #0x28, d2
    bcs.opt  MapCollision_PreserveKeep28To2FReject
    cmpi.w  #0x30, d2
    bcs.opt  MapCollision_PreserveKeep28To2FReturn
MapCollision_PreserveKeep28To2FReject:
    clr.w  d2
MapCollision_PreserveKeep28To2FReturn:
    rts

MapCollision_Query_Keep28To2F:
    bsr.w  MapCollision_QueryPoint
    cmpi.w  #0x28, d2
    bcs.opt  MapCollision_Keep28To2FReject
    cmpi.w  #0x30, d2
    bcs.opt  MapCollision_Keep28To2FReturn
MapCollision_Keep28To2FReject:
    clr.w  d2
MapCollision_Keep28To2FReturn:
    rts

/* Unrooted filter pair: retain nonzero types below $20. */
MapCollision_QueryPreserve_Keep01To1F:
    bsr.w  MapCollision_QueryPointPreserveCoordinates
    beq.opt  MapCollision_PreserveKeep01To1FReturn
    cmpi.w  #0x20, d2
    bcs.opt  MapCollision_PreserveKeep01To1FReturn
    clr.w  d2
MapCollision_PreserveKeep01To1FReturn:
    rts

MapCollision_Query_Keep01To1F:
    bsr.w  MapCollision_QueryPoint
    beq.opt  MapCollision_Keep01To1FReturn
    cmpi.w  #0x20, d2
    bcs.opt  MapCollision_Keep01To1FReturn
    clr.w  d2
MapCollision_Keep01To1FReturn:
    rts

/*
 * @input D0.w scene-relative X
 * @input D1.w scene-relative Y
 * @output D2.w $10/$11/$18/$19; zero otherwise; Z iff zero
 * @preserve D0 D1 A0
 */
MapCollision_QueryPreserve_KeepLowBit2Clear:
    bsr.w  MapCollision_QueryPointPreserveCoordinates
    beq.opt  MapCollision_PreserveLowBit2ClearReturn
    btst  #0x2, d2
    bne.opt  MapCollision_PreserveLowBit2ClearReject
    cmpi.w  #0x20, d2
    bcs.opt  MapCollision_PreserveLowBit2ClearReturn
MapCollision_PreserveLowBit2ClearReject:
    clr.w  d2
MapCollision_PreserveLowBit2ClearReturn:
    rts

MapCollision_Query_KeepLowBit2Clear:
    bsr.w  MapCollision_QueryPoint
    beq.opt  MapCollision_LowBit2ClearReturn
    btst  #0x2, d2
    bne.opt  MapCollision_LowBit2ClearReject
    cmpi.w  #0x20, d2
    bcs.opt  MapCollision_LowBit2ClearReturn
MapCollision_LowBit2ClearReject:
    clr.w  d2
MapCollision_LowBit2ClearReturn:
    rts

/*
 * @input D0.w scene-relative X
 * @input D1.w scene-relative Y
 * @output D2.w $14/$15/$1C/$1D; zero otherwise; Z iff zero
 * @preserve D0 D1 A0
 */
MapCollision_QueryPreserve_KeepLowBit2Set:
    bsr.w  MapCollision_QueryPointPreserveCoordinates
    btst  #0x2, d2
    beq.opt  MapCollision_PreserveLowBit2SetReject
    cmpi.w  #0x20, d2
    bcs.opt  MapCollision_PreserveLowBit2SetReturn
MapCollision_PreserveLowBit2SetReject:
    clr.w  d2
MapCollision_PreserveLowBit2SetReturn:
    rts

MapCollision_Query_KeepLowBit2Set:
    bsr.w  MapCollision_QueryPoint
    btst  #0x2, d2
    beq.opt  MapCollision_LowBit2SetReject
    cmpi.w  #0x20, d2
    bcs.opt  MapCollision_LowBit2SetReturn
MapCollision_LowBit2SetReject:
    clr.w  d2
MapCollision_LowBit2SetReturn:
    rts

/*
 * Unrooted flag-only class test: restore input coordinate words, discarding
 * the class in D1, and retain QueryClass's Z. MOVEM.W sign-extends both restored
 * words into full D0/D1; A0 is not restored. Not a full-register preserve entry.
 */
MapCollision_TestClassPreserveCoordinateWords:
    movem.w  d0-d1, -(a7)
    .if GH_OPTIMIZE
    bsr.s  MapCollision_QueryClass
    .else
    jsr  MapCollision_QueryClass(pc)
    nop
    .endif
    movem.w  (a7)+, d0-d1
    rts
/*
 * Classify the raw attribute without applying tile flips. Projectile callers
 * use Z directly; the class is returned in D1, not QueryPoint's D2.
 * @input D0.w scene-relative X
 * @input D1.w scene-relative Y
 * @output D1.w class 0..3; Z iff class zero, N/V/C/X clear
 * @trash D0 A0
 * @note D0/D1 upper words and D2 are retained.
 * @effect Reads foreground cells, attributes and CollisionMapOriginX/Y.
 */
MapCollision_QueryClass:
    add.w  CollisionMapOriginX.w, d0
    add.w  CollisionMapOriginY.w, d1
    lsr.w  #0x2, d0
    andi.w  #0x7E, d0
    lsl.w  #0x4, d1
    andi.w  #0x1F80, d1
    add.w  d1, d0
    lea.l  SceneMap_ForegroundExpandedTileMap.l, a0
    move.w  (a0, d0.w), d0
    andi.w  #0x7FF, d0
    .if GH_OPTIMIZE
    lea.l  (SceneMap_CollisionAttributes-SceneMap_ForegroundExpandedTileMap)(a0), a0
    .else
    lea.l  SceneMap_CollisionAttributes.l, a0
    .endif
    clr.w  d1
    move.b  (a0, d0.w), d1
    beq.opt  MapCollision_QueryClassReturn
    move.b  MapCollision_ClassTable(pc, d1.w), d1
MapCollision_QueryClassReturn:
    rts

/* Raw-attribute classes, independent of flip orientation:
 * 1: $20/$21/$28/$29; 2: $40/$41/$50/$51;
 * 3: $60/$61/$62/$68/$69/$6A/$70/$71/$72/$78/$79/$7A; otherwise 0.
 * Rows are raw-index $00, $10, ... $70. */
MapCollision_ClassTable:
    .byte  0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
    .byte  0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
    .byte  0x01,0x01,0x00,0x00,0x00,0x00,0x00,0x00,0x01,0x01,0x00,0x00,0x00,0x00,0x00,0x00
    .byte  0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
    .byte  0x02,0x02,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
    .byte  0x02,0x02,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
    .byte  0x03,0x03,0x03,0x00,0x00,0x00,0x00,0x00,0x03,0x03,0x03,0x00,0x00,0x00,0x00,0x00
    .byte  0x03,0x03,0x03,0x00,0x00,0x00,0x00,0x00,0x03,0x03,0x03,0x00,0x00,0x00,0x00,0x00

/*
 * Correct one scene-relative coordinate using the transformed query type.
 * $00..$0F leave the point alone; $10..$1F align X to offsets 0/4/7/3,
 * selected by type bits 2/0. $20..$3F select a vertical profile; $60 applies
 * frame parity. QueryPoint's full result domain is safe here. Other types are
 * not guarded: $40..$5F and $61..$7F dispatch beyond the native table.
 * @input D0.w scene-relative X
 * @input D1.w scene-relative Y
 * @input D2.w transformed type in $00..$3F or $60
 * @domain D2.w $00..$3F (the sampled domain; $60 is valid too, other values leave the table)
 * @output D0.w corrected X for $10..$1F; unchanged otherwise
 * @output D1.w corrected Y for $20..$3F or $60; unchanged otherwise
 * @trash D2 A0
 * @note Upper data words survive; D2 is scratch, not a returned type. CCR is
 * path-dependent arithmetic/parity state, not a contact predicate.
 */
MapCollision_ResolveSurfaceOffset:
    subi.w  #0x20, d2
    bpl.opt  MapCollision_SurfaceDispatch
    addi.w  #0x10, d2
    bmi.opt  MapCollision_SurfaceReturn
    btst  #0x2, d2
    bne.opt  MapCollision_SurfaceSelectUpperEdge
    lsr.w  #0x1, d2
    bcs.opt  MapCollision_SurfaceXAlign4
    add.w  CollisionMapOriginX.w, d0
    andi.w  #0xFFF8, d0
    sub.w  CollisionMapOriginX.w, d0
    rts
MapCollision_SurfaceXAlign4:
    add.w  CollisionMapOriginX.w, d0
    andi.w  #0xFFF8, d0
    sub.w  CollisionMapOriginX.w, d0
    addq.w  #0x4, d0
    rts
MapCollision_SurfaceSelectUpperEdge:
    lsr.w  #0x1, d2
    bcs.opt  MapCollision_SurfaceXAlign3
    add.w  CollisionMapOriginX.w, d0
    andi.w  #0xFFF8, d0
    sub.w  CollisionMapOriginX.w, d0
    addq.w  #0x7, d0
    rts
MapCollision_SurfaceXAlign3:
    add.w  CollisionMapOriginX.w, d0
    andi.w  #0xFFF8, d0
    sub.w  CollisionMapOriginX.w, d0
    addq.w  #0x3, d0
MapCollision_SurfaceReturn:
    rts
MapCollision_SurfaceDispatch:
    cmpi.w  #0x40, d2
    beq.w  MapCollision_SurfaceApplyFrameParityY
    asl.w  #0x2, d2
    movea.l  MapCollision_SurfaceHandlerTable(pc, d2.w), a0
    jmp  (a0)

/* Absolute handler pointers, indexed by 4 * (type - $20). In each eight-row
 * group: flat, reverse-full, reverse-half-high, reverse-half-low, opposite-flat,
 * forward-full, forward-half-high, forward-half-low. $28..$2F repeats $20..$27;
 * $38..$3F repeats $30..$37. The second half changes the two flat offsets.
 * Ramps use x=(D0+originX)&7 and yBase=((D1+originY)&$FFF8)-originY:
 * reverse=7-x, forward=x; half profiles shift right and optionally add 4. */
MapCollision_SurfaceHandlerTable:
    .4byte  MapCollision_SurfaceAlign7
    .4byte  MapCollision_SurfaceReverseRamp8
    .4byte  MapCollision_SurfaceReverseRamp4To7
    .4byte  MapCollision_SurfaceReverseRamp0To3
    .4byte  MapCollision_SurfaceAlign3
    .4byte  MapCollision_SurfaceForwardRamp8
    .4byte  MapCollision_SurfaceForwardRamp4To7
    .4byte  MapCollision_SurfaceForwardRamp0To3
    .4byte  MapCollision_SurfaceAlign7
    .4byte  MapCollision_SurfaceReverseRamp8
    .4byte  MapCollision_SurfaceReverseRamp4To7
    .4byte  MapCollision_SurfaceReverseRamp0To3
    .4byte  MapCollision_SurfaceAlign3
    .4byte  MapCollision_SurfaceForwardRamp8
    .4byte  MapCollision_SurfaceForwardRamp4To7
    .4byte  MapCollision_SurfaceForwardRamp0To3
    .4byte  MapCollision_SurfaceAlign0
    .4byte  MapCollision_SurfaceReverseRamp8
    .4byte  MapCollision_SurfaceReverseRamp4To7
    .4byte  MapCollision_SurfaceReverseRamp0To3
    .4byte  MapCollision_SurfaceAlign4
    .4byte  MapCollision_SurfaceForwardRamp8
    .4byte  MapCollision_SurfaceForwardRamp4To7
    .4byte  MapCollision_SurfaceForwardRamp0To3
    .4byte  MapCollision_SurfaceAlign0
    .4byte  MapCollision_SurfaceReverseRamp8
    .4byte  MapCollision_SurfaceReverseRamp4To7
    .4byte  MapCollision_SurfaceReverseRamp0To3
    .4byte  MapCollision_SurfaceAlign4
    .4byte  MapCollision_SurfaceForwardRamp8
    .4byte  MapCollision_SurfaceForwardRamp4To7
    .4byte  MapCollision_SurfaceForwardRamp0To3

/*
 * Type $60 reaches this as adjusted value $40. No cell alignment is performed.
 * @input D1.w candidate vertical surface coordinate
 * @output D1.w unchanged on even scene frames; incremented on odd frames
 * @effect Reads SceneFrameCounter_LowByte.
 * @note D1's upper word survives; other registers are untouched. Even frames
 * change only Z (set); odd frames return the ADDQ.W flags, including X.
 */
MapCollision_SurfaceApplyFrameParityY:
    btst  #SceneFrame_ParityBit, SceneFrameCounter_LowByte.w
    beq.opt  MapCollision_SurfaceFrameParityReturn
    addq.w  #0x1, d1
MapCollision_SurfaceFrameParityReturn:
    rts

MapCollision_SurfaceAlign0:
    add.w  CollisionMapOriginY.w, d1
    andi.w  #0xFFF8, d1
    sub.w  CollisionMapOriginY.w, d1
    rts

MapCollision_SurfaceAlign7:
    add.w  CollisionMapOriginY.w, d1
    andi.w  #0xFFF8, d1
    sub.w  CollisionMapOriginY.w, d1
    addq.w  #0x7, d1
    rts

MapCollision_SurfaceReverseRamp8:
    move.w  d0, d2
    add.w  CollisionMapOriginX.w, d2
    addq.w  #0x1, d2
    neg.w  d2
    andi.w  #0x7, d2
    add.w  CollisionMapOriginY.w, d1
    andi.w  #0xFFF8, d1
    sub.w  CollisionMapOriginY.w, d1
    add.w  d2, d1
    rts

MapCollision_SurfaceReverseRamp4To7:
    move.w  d0, d2
    add.w  CollisionMapOriginX.w, d2
    addq.w  #0x1, d2
    neg.w  d2
    andi.w  #0x7, d2
    asr.w  #0x1, d2
    addq.w  #0x4, d2
    add.w  CollisionMapOriginY.w, d1
    andi.w  #0xFFF8, d1
    sub.w  CollisionMapOriginY.w, d1
    add.w  d2, d1
    rts

MapCollision_SurfaceReverseRamp0To3:
    move.w  d0, d2
    add.w  CollisionMapOriginX.w, d2
    addq.w  #0x1, d2
    neg.w  d2
    andi.w  #0x7, d2
    asr.w  #0x1, d2
    add.w  CollisionMapOriginY.w, d1
    andi.w  #0xFFF8, d1
    sub.w  CollisionMapOriginY.w, d1
    add.w  d2, d1
    rts

MapCollision_SurfaceAlign4:
    add.w  CollisionMapOriginY.w, d1
    andi.w  #0xFFF8, d1
    sub.w  CollisionMapOriginY.w, d1
    addq.w  #0x4, d1
    rts

MapCollision_SurfaceAlign3:
    add.w  CollisionMapOriginY.w, d1
    andi.w  #0xFFF8, d1
    sub.w  CollisionMapOriginY.w, d1
    addq.w  #0x3, d1
    rts

MapCollision_SurfaceForwardRamp8:
    move.w  d0, d2
    add.w  CollisionMapOriginX.w, d2
    andi.w  #0x7, d2
    add.w  CollisionMapOriginY.w, d1
    andi.w  #0xFFF8, d1
    sub.w  CollisionMapOriginY.w, d1
    add.w  d2, d1
    rts

MapCollision_SurfaceForwardRamp4To7:
    move.w  d0, d2
    add.w  CollisionMapOriginX.w, d2
    andi.w  #0x7, d2
    asr.w  #0x1, d2
    addq.w  #0x4, d2
    add.w  CollisionMapOriginY.w, d1
    andi.w  #0xFFF8, d1
    sub.w  CollisionMapOriginY.w, d1
    add.w  d2, d1
    rts

MapCollision_SurfaceForwardRamp0To3:
    move.w  d0, d2
    add.w  CollisionMapOriginX.w, d2
    andi.w  #0x7, d2
    asr.w  #0x1, d2
    add.w  CollisionMapOriginY.w, d1
    andi.w  #0xFFF8, d1
    sub.w  CollisionMapOriginY.w, d1
    add.w  d2, d1
    rts
