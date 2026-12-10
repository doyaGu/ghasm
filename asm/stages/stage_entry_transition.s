/* MODULE OWNERSHIP */
/* @module stage_entry_transition $01F4DE $01F566 */
/* @region m68k_code stage_entry_transition $01F4DE $01F548 */
/* @region m68k_code stage_entry_delay_selector $01F548 $01F556 */
/* @region structured_data stage_entry_delay_table $01F556 $01F566 */
/* @external StageEntry_FinalizePlayerSetup $00A6DE */
/* @external StageEntry_PrepareTransition $002A12 */
/* @external StageLoader_DispatchSelectedStage $003900 */
/* @external PlayerRecordScheduler_UpdateBothPlayers $00F0E2 */
/* END MODULE OWNERSHIP */
/*
 * Selected-stage entry transition.
 *
 * Dispatcher slot 13 (game-state offset $0034) runs this two-step state.  The
 * first step prepares the transition. The second calls the stage-loader
 * dispatcher, finishes shared player/display setup, chooses a
 * selection-dependent delay, then hands the frame scheduler to gameplay.
 *
 * The eight delay words use byte offset StageSelectionOffset / 2; their
 * selection rows advance by four. The seventh matches Final Stage; the eighth
 * is unused by the loader table.
 */

    .section .rom.stage_entry_transition,"ax",@progbits

    .global StageEntry_Transition

    .extern StageLoader_DispatchSelectedStage
    .extern PlayerRecordScheduler_UpdateBothPlayers
    .extern StageEntry_PrepareTransition
    .extern StageEntry_FinalizePlayerSetup

#include "../gnu/hardware/vdp.inc"
    .include "../gnu/game_ram.inc"
    .include "../gnu/game/frontend.inc"
    .include "../gnu/system/vblank_tasks.inc"

/*
 * @input GameStateSubstate zero for prepare, any nonzero word for load
 * @input StageSelectionOffset $00..$18 by $04; persistent route words,
 *        retained player extensions/live choices and valid HUD/loader state
 * @trash D0-D7 A0-A6
 * @effect Prepare resets shared scene/display/base records, samples pads and
 *         stages cached VDP settings; load calls the selected public loader,
 *         player scheduler and HUD finalizer before publishing Gameplay.
 * @note Shared reset retains selection/routes and player extensions. No saved
 *       loadout restore here. Callees own direct hardware/queue writes and SR
 *       changes, including unbounded Z80 waits. Setup publishes substate $04;
 *       load accepts any nonzero substate, not only $04. Local final NZVC=$04,
 *       X=0 on admitted load offsets; setup flags follow its final word add.
 *       All-GP trash is conservative: downstream indirect bounds are incomplete.
 */
StageEntry_Transition:
    move.w  GameStateSubstate.w, d0
    bne.opt  StageEntry_LoadSelectedStage

/*
 * One-time transition setup.  Preserve the current hardware/configuration
 * word and advance to the loader step on the next scheduled frame.
 */
    jsr  StageEntry_PrepareTransition.l
    move.b  #0x10, VdpRegisterCache_BackdropValue.w
    move.w  OptionsDifficultySetting.w, DifficultySetting.w
    bclr  #VDP_Mode2_DisplayEnabledBit, VdpRegisterCache_Mode2Value.w
    clr.b  DisplayUpdatesEnabled.w
    addq.w  #StageEntryPhase_Load, GameStateSubstate.w
    rts

StageEntry_LoadSelectedStage:
/* Stage Select, briefing exit, game-over continue, and the final-stage router
 * all reach this loader step through GameState_StageEntry. */
    jsr  StageLoader_DispatchSelectedStage.l
    .if GH_PRACTICE
    jsr  Practice_AfterStageLoad.l    /* boss starts adjust the loaded stage */
    .endif
    jsr  PlayerRecordScheduler_UpdateBothPlayers.l
    jsr  StageEntry_FinalizePlayerSetup.l
    bset  #VBlankControl_EnabledBit, RuntimeControlFlags.w
    bsr.opt  StageEntry_LoadSelectionDelay
    bset  #VDP_Mode2_DisplayEnabledBit, VdpRegisterCache_Mode2Value.w
    move.b  #0x80, DisplayUpdatesEnabled.w
    move.w  #GameplayFadeInStep, PaletteTransitionStep.w
    move.w  #PaletteTransition_FullyFadedLevel, PaletteTransitionLevel.w
    move.w  #GameState_Gameplay, GameStateTableOffset.w
    clr.w  GameStateSubstate.w
    rts

/*
 * This table supplies the post-stage-clear countdown, not a loader timeout:
 * Gameplay_RunFrame reads/decrements StageClearTransitionDelay while request
 * bit 7 is asserted, and starts the palette fade when the selected word reaches
 * zero. The decrement-to-zero frame still runs the pipeline; a later frame
 * with step zero processes the exit. The loader and HUD finalizer precede
 * this handoff. Selection $1C names a retained delay row, not an eighth loader.
 */
StageEntry_LoadSelectionDelay:
    move.w  StageSelectionOffset.w, d0
    lsr.w  #0x1, d0
    move.w  StageEntry_SelectionDelayTable(pc, d0.w), StageClearTransitionDelay.w
    rts

StageEntry_SelectionDelayTable:
    .2byte  0x0060 /* StageSelection_AncientRuins */
    .2byte  0x0080 /* StageSelection_UndergroundMine */
    .2byte  0x0100 /* StageSelection_FlyingBattleship */
    .2byte  0x0000 /* StageSelection_DicePalace */
    .2byte  0x00C0 /* StageSelection_SmasherChallenge */
    .2byte  0x0000 /* StageSelection_Spaceflight */
    .2byte  0x0000 /* StageSelection_FinalStage */
    .2byte  0x0000 /* StageSelection_Unknown1C */
