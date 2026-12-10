/* MODULE OWNERSHIP */
/* @module stage_completion_router $0200AC $020172 */
/* @region m68k_code stage_completion_route_next_state $0200AC $02013A */
/* @region m68k_code stage_completion_mark_monitor_transition_mask $02013A $02014E */
/* @region structured_data stage_completion_monitor_transition_bit_masks $02014E $020156 */
/* @region m68k_code stage_completion_mark_completed_mask $020156 $02016A */
/* @region structured_data stage_completion_completed_bit_masks $02016A $020172 */
/* @external SoundCommandQueue_Enqueue $003196 */
/* END MODULE OWNERSHIP */
/*
 * Stage-completion router (game-state table slot 16, offset $0040).
 *
 * The four ordinary selections use offsets $00/$04/$08/$0C. Completion sets the
 * corresponding CompletedStageMask bit and the pending Stage Select monitor
 * transition bit. Once all four bits are set, offsets $10/$14/$18 advance
 * through the final-stage sequence. Completing selection $18 routes to offset
 * $0044, the ending escape/dialogue/credits state reconstructed at $0231B4.
 */

    .section .rom.stage_completion_router,"ax",@progbits

    .global StageCompletion_RouteNextState

    .extern SoundCommandQueue_Enqueue

    .include "../gnu/game_ram.inc"
    .include "../gnu/game/frontend.inc"
    .include "../gnu/sound/sound_control.inc"

    .equ CompletedStage_AllFourMask, 0xF

/*
 * Record the cleared selection and reset the active entry option. The
 * persistent option table is left intact while choosing the next game state.
 * @input StageSelectionOffset $00..$18 by $04; completed/pending mask bytes
 * @trash D0 D1
 * @preserve D2-D7 A0-A6
 * @effect Queue $F9, clear current entry option, OR the ordinary-stage bits
 *         into both masks, then publish StageSelectLoad, StageEntry or Ending
 * @note Ordinary completion unlocks $10 only when the FULL completed byte
 *       equals $0F. $10 advances to $14, $14 enters $18, $18 enters Ending.
 *       Persistent options/live/saved choices retained. Indices unchecked.
 *       Upper SR retained; admitted offsets finish with CCR/X=$04; no hardware.
 */
StageCompletion_RouteNextState:
    move.b  #Sound_StopAll, d0
    jsr  SoundCommandQueue_Enqueue.l
    clr.w  StageEntryOption.w
    bsr.w  StageCompletion_MarkCompletedMask
    bsr.opt  StageCompletion_MarkMonitorTransitionMask
    move.w  StageSelectionOffset.w, d0
    cmpi.w  #StageSelection_DicePalace, d0
    bgt.opt  StageCompletion_CheckFinalSequence
    cmpi.b  #CompletedStage_AllFourMask, CompletedStageMask.w
    beq.opt  StageCompletion_UnlockFinalSequence
    clr.w  StageSelectionOffset.w
    move.w  #GameState_StageSelectLoad, GameStateTableOffset.w
    clr.w  GameStateSubstate.w
    rts
StageCompletion_UnlockFinalSequence:
/*
 * All four ordinary stages are complete: expose selection offset $10.
 */
    move.w  #StageSelection_SmasherChallenge, StageSelectionOffset.w
    move.w  #GameState_StageSelectLoad, GameStateTableOffset.w
    clr.w  GameStateSubstate.w
    rts
StageCompletion_CheckFinalSequence:
    cmpi.w  #StageSelection_SmasherChallenge, d0
    beq.opt  StageCompletion_AdvanceFinalSequence
    cmpi.w  #StageSelection_Spaceflight, d0
    beq.opt  StageCompletion_EnterFinalStage
    move.w  #GameState_Ending, GameStateTableOffset.w
    clr.w  GameStateSubstate.w
    rts
StageCompletion_AdvanceFinalSequence:
    move.w  #StageSelection_Spaceflight, StageSelectionOffset.w
    move.w  #GameState_StageSelectLoad, GameStateTableOffset.w
    clr.w  GameStateSubstate.w
    rts
StageCompletion_EnterFinalStage:
    move.w  #StageSelection_FinalStage, StageSelectionOffset.w
    move.w  #GameState_StageEntry, GameStateTableOffset.w
    clr.w  GameStateSubstate.w
StageCompletion_Return:
    rts

StageCompletion_MarkMonitorTransitionMask:
    move.w  StageSelectionOffset.w, d0
    asr.w  #0x2, d0
    move.b  StageCompletion_MonitorTransitionBitMasks(pc, d0.w), d1
    beq.opt  StageCompletion_MarkMonitorTransitionMask_Return
    or.b  d1, PendingStageMonitorTransitionMask.w
StageCompletion_MarkMonitorTransitionMask_Return:
    rts

StageCompletion_MonitorTransitionBitMasks:
    .byte  0x01,0x02,0x04,0x08,0x00,0x00,0x00,0x00

StageCompletion_MarkCompletedMask:
    move.w  StageSelectionOffset.w, d0
    asr.w  #0x2, d0
    move.b  StageCompletion_CompletedBitMasks(pc, d0.w), d1
    beq.opt  StageCompletion_MarkCompletedMask_Return
    or.b  d1, CompletedStageMask.w
StageCompletion_MarkCompletedMask_Return:
    rts

StageCompletion_CompletedBitMasks:
    .byte  0x01,0x02,0x04,0x08,0x00,0x00,0x00,0x00
