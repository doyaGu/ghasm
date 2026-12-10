/* MODULE OWNERSHIP */
/* @module player_object_scheduler $00F0E2 $00F158 */
/* @region m68k_code update_player_objects $00F0E2 $00F146 */
/* @region m68k_code clamp_player_health_to_999 $00F146 $00F158 */
/* @external ObjectRecord_ClearBaseFields $01ADB0 */
/* @external InputProvider_Dispatch $00F212 */
/* @external RecordHandlerDispatchTable $00054C */
/* END MODULE OWNERSHIP */
/*
 * Update P1 then P2 through their input provider and record-handler selector.
 * A provider may change the selector in the same call; reread it before dispatch.
 * Signed health clamping and prefix retirement follow each handler. The player
 * extension remains allocated; the general object pools never own these slots.
 */

    .section .rom.player_object_scheduler,"ax",@progbits

    .global PlayerRecordScheduler_UpdateBothPlayers

    .extern RecordHandlerDispatchTable
    .extern ObjectRecord_ClearBaseFields
    .extern InputProvider_Dispatch

    .include "../../gnu/game_ram.inc"
    .include "../../gnu/objects/record_fields.inc"
    .include "../../gnu/objects/render_fields.inc"

/*
 * @output A5 P2 fixed record
 * @trash D0-D7 A0-A4 A6
 * @effect Provider/handler effects for each nonzero fixed record, signed health
 *         clamp, and $60-byte prefix clear when render-control retire is set
 * @note Selected handlers must retain A5. No zero-selector guard after provider;
 *       no registry bound/alignment check. P1 effects precede P2's entry test.
 *       No wrapper register/SR save; effects include the chosen provider/handler.
 *       Final CCR/X also depend on the health/retirement path.
 */
PlayerRecordScheduler_UpdateBothPlayers:
    lea.l  Player1Record.w, a5
    move.w  recType(a5), d0
    beq.opt  .player2
    bsr.w  InputProvider_Dispatch
    movea.w  recType(a5), a0
    movea.l  RecordHandlerDispatchTable(a0), a0
    jsr  (a0)
    bsr.opt  ClampPlayerHealthTo999
    btst  #RecControl_RetireBit, recRenderState(a5)
    beq.opt  .player2
    bsr.opt  .clear_record

.player2:
/*
 * Player 2 uses the identical update sequence at $FFFFA600.
 */
    lea.l  Player2Record.w, a5
    move.w  recType(a5), d0
    beq.opt  .done
    bsr.w  InputProvider_Dispatch
    movea.w  recType(a5), a0
    movea.l  RecordHandlerDispatchTable(a0), a0
    jsr  (a0)
    bsr.opt  ClampPlayerHealthTo999
    btst  #RecControl_RetireBit, recRenderState(a5)
    beq.opt  .done

.clear_record:
/*
 * Clear only the $60-byte prefix, not the player extension. The base clear
 * overwrites saved D0/D1: X becomes 0, Y keeps its old integer but gets fraction
 * $FFFF. Keep the original clear-helper outputs.
 */
    move.l  recScreenX(a5), d0
    move.l  recScreenY(a5), d1
    jsr  ObjectRecord_ClearBaseFields
    move.l  d0, recScreenX(a5)
    move.l  d1, recScreenY(a5)

.done:
    rts

ClampPlayerHealthTo999:
/*
 * Signed word comparison: positive health above 999 is clamped, zero/negative
 * health remains unchanged for the death pipeline. No unsigned saturation.
 */
    cmpi.w  #0x03E7, recVitality(a5)
    ble.opt  .in_range
    move.w  #0x03E7, recVitality(a5)
.in_range:
    rts
