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
AuxiliaryRecordPools_Update:
    tst.b  RuntimeControlFlags.w
    bmi.w  AuxiliaryRecordPool_Return
    lea.l  AuxiliaryObjectPoolsStart.w, a5
AuxiliaryRecordPool_Loop:
    move.w  recType(a5), d0
    beq.w  AuxiliaryRecordPool_NextSlot
    movea.w  d0, a0
    movea.l  RecordHandlerDispatchTable(a0), a0
    jsr  (a0)
    clr.b  recCollisionStatus(a5)
    clr.b  recSolidContactFlags(a5)
    btst  #RecControl_RetireBit, recRenderState(a5)
    bne.w  AuxiliaryRecordPool_ClearSlot
    movea.w  ActiveRecordListCursor.w, a0
    move.w  a5, (a0)+
    move.w  a0, ActiveRecordListCursor.w
    btst  #RecControl_CullOutsideExtendedBoundsBit, recRenderState(a5)
    beq.w  AuxiliaryRecordPool_NextSlot
    move.w  recScreenX(a5), d0
    subi.w  #0x70, d0
    cmpi.w  #0x160, d0
    bhi.w  AuxiliaryRecordPool_ClearSlot
    move.w  recScreenY(a5), d0
    subi.w  #0x40, d0
    cmpi.w  #0x130, d0
    bls.w  AuxiliaryRecordPool_NextSlot
AuxiliaryRecordPool_ClearSlot:
    jsr  ObjectRecord_ClearBaseFields.l
AuxiliaryRecordPool_NextSlot:
    lea.l  ObjectRecordSize(a5), a5
    cmpa.w  #MainObjectPoolStart, a5
    bcs.s  AuxiliaryRecordPool_Loop
AuxiliaryRecordPool_Return:
    rts
