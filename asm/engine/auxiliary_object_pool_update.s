/* MODULE OWNERSHIP */
/* @module auxiliary_object_pool_update $018BE6 $018C58 */
/* @region m68k_code auxiliary_record_pools_update $018BE6 $018C58 */
/* @external ObjectRecord_ClearBaseFields $01ADB0 */
/* @external RecordHandlerDispatchTable $00054C */
/* END MODULE OWNERSHIP */
/*
 * Update 22 auxiliary records in [$FFFFBFC0,$FFFFC800), shared by gameplay,
 * selection, attract/story and ending frames. Handlers consume last frame's
 * contact bytes; the scheduler clears them after dispatch. Retirement clears
 * before publication; other records are appended even when invisible. Optional
 * culling then clears outside inclusive X=$70..$1D0, Y=$40..$170 bounds WITHOUT
 * removing the already-published pointer. The downstream passes read zero flags
 * from cleared slots. This loop does not apply motion or build sprites.
 */

    .section .rom.auxiliary_object_pool_update,"ax",@progbits

    .global AuxiliaryRecordPools_Update

    .extern RecordHandlerDispatchTable
    .extern ObjectRecord_ClearBaseFields

    .include "../gnu/game_ram.inc"
    .include "../gnu/objects/record_fields.inc"
    .include "../gnu/objects/render_fields.inc"
    .include "../gnu/objects/collision_fields.inc"

/*
 * @input ActiveRecordListCursor.w caller-reset append cursor; valid selectors
 * @trash D0-D7 A0-A6 (union of dispatched handlers and scheduler)
 * @effect dispatches records, clears contacts/retired/culled slots, appends list
 * @note Handlers must preserve A5 and return with balanced stack; no CCR result.
 *       Negative RuntimeControlFlags skips the pass and preserves all registers.
 */
    .if GH_PERF
    .equ AuxCull_MinX, 0x70
    .equ AuxCull_Width, 0x160
    .equ AuxCull_MinY, 0x40
    .equ AuxCull_Height, 0x130
    .equ AuxPool_QuadBytes, ObjectRecordSize*4
    .equ AuxPool_QuadLimit, MainObjectPoolStart-AuxPool_QuadBytes

    .endif
AuxiliaryRecordPools_Update:
    tst.b  RuntimeControlFlags.w
    bmi.ps  AuxiliaryRecordPool_Return
    lea.l  AuxiliaryObjectPoolsStart.w, a5
AuxiliaryRecordPool_Loop:
    move.w  recType(a5), d0
    .if GH_PERF
    beq.s  AuxiliaryRecordPool_SkipEmpty
AuxiliaryRecordPool_DispatchActive:
    .else
    beq.w  AuxiliaryRecordPool_NextSlot
    .endif
    movea.w  d0, a0
    movea.l  RecordHandlerDispatchTable(a0), a0
    jsr  (a0)
    clr.b  recCollisionStatus(a5)
    clr.b  recSolidContactFlags(a5)
    .if GH_PERF
/* A later handler may reuse a culled slot through its published address. */
    move.b  recRenderState(a5), d0
    btst  #RecControl_RetireBit, d0
    bne.s  AuxiliaryRecordPool_ClearSlot
    .else
    btst  #RecControl_RetireBit, recRenderState(a5)
    bne.w  AuxiliaryRecordPool_ClearSlot
    .endif
    movea.w  ActiveRecordListCursor.w, a0
    move.w  a5, (a0)+
    move.w  a0, ActiveRecordListCursor.w
    .if GH_PERF
    btst  #RecControl_CullOutsideExtendedBoundsBit, d0
    .else
    btst  #RecControl_CullOutsideExtendedBoundsBit, recRenderState(a5)
    .endif
    beq.ps  AuxiliaryRecordPool_NextSlot
    move.w  recScreenX(a5), d0
    .if GH_PERF
    subi.w  #AuxCull_MinX, d0
    cmpi.w  #AuxCull_Width, d0
    .else
    subi.w  #0x70, d0
    cmpi.w  #0x160, d0
    .endif
    bhi.ps  AuxiliaryRecordPool_ClearSlot
    move.w  recScreenY(a5), d0
    .if GH_PERF
    subi.w  #AuxCull_MinY, d0
    cmpi.w  #AuxCull_Height, d0
    bhi.s  AuxiliaryRecordPool_ClearSlot
    .else
    subi.w  #0x40, d0
    cmpi.w  #0x130, d0
    bls.w  AuxiliaryRecordPool_NextSlot
AuxiliaryRecordPool_ClearSlot:
    jsr  ObjectRecord_ClearBaseFields.l
    .endif
AuxiliaryRecordPool_NextSlot:
    lea.l  ObjectRecordSize(a5), a5
    cmpa.w  #MainObjectPoolStart, a5
    bcs.s  AuxiliaryRecordPool_Loop
AuxiliaryRecordPool_Return:
    rts
    .if GH_PERF
AuxiliaryRecordPool_ClearSlot:
    jsr  ObjectRecord_ClearBaseFields.l
    bra.s  AuxiliaryRecordPool_NextSlot
/* Fast 4-slot OR-word empty-slot skipper across the 22-slot auxiliary window. */
AuxiliaryRecordPool_SkipEmpty:
    lea.l  ObjectRecordSize(a5), a5
    cmpa.w  #AuxPool_QuadLimit, a5
    bhi.s  AuxiliaryRecordPool_SkipTailCheck
AuxiliaryRecordPool_SkipEmptyQuad:
    move.w  recType(a5), d0
    or.w  ObjectRecordSize(a5), d0
    or.w  (2*ObjectRecordSize)(a5), d0
    or.w  (3*ObjectRecordSize)(a5), d0
    bne.s  AuxiliaryRecordPool_SkipFindInQuad
    lea.l  AuxPool_QuadBytes(a5), a5
    cmpa.w  #AuxPool_QuadLimit, a5
    bls.s  AuxiliaryRecordPool_SkipEmptyQuad
AuxiliaryRecordPool_SkipTailCheck:
    cmpa.w  #MainObjectPoolStart, a5
    bcs.w  AuxiliaryRecordPool_Loop
    rts
AuxiliaryRecordPool_SkipFindInQuad:
    move.w  recType(a5), d0
    bne.w  AuxiliaryRecordPool_DispatchActive
    lea.l  ObjectRecordSize(a5), a5
    move.w  recType(a5), d0
    bne.w  AuxiliaryRecordPool_DispatchActive
    lea.l  ObjectRecordSize(a5), a5
    move.w  recType(a5), d0
    bne.w  AuxiliaryRecordPool_DispatchActive
    lea.l  ObjectRecordSize(a5), a5
    move.w  recType(a5), d0
    bra.w  AuxiliaryRecordPool_DispatchActive
    .endif
