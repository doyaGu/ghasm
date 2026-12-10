/* MODULE OWNERSHIP */
/* @module flying_battleship_auxiliary_controller $033004 $0332B8 */
/* @region m68k_code flying_battleship_auxiliary_controller_update $033004 $03300E */
/* @region pointer_table flying_battleship_auxiliary_controller_lifecycle_table $03300E $03302A */
/* @region m68k_code flying_battleship_auxiliary_controller_opening_and_companion_phases $03302A $0331A6 */
/* @region structured_data flying_battleship_auxiliary_controller_companion_spawn_delays $0331A6 $0331B6 */
/* @region m68k_code flying_battleship_auxiliary_controller_late_phase_and_transition $0331B6 $033222 */
/* @region structured_data flying_battleship_auxiliary_controller_setup_command_list $033222 $03322C */
/* @region m68k_code flying_battleship_auxiliary_controller_helpers_and_collision_effect $03322C $0332B8 */
/* @external CommandStream_Setup $002478 */
/* @external SharedCommonStageTiles_VRAMDAC0 $0E9CA0 */
/* @external AppearanceScript_SmokePuffPal3Large $05652E */
/* @external SharedWordTimedSpriteMapping_Entry $0BFB06 */
/* @external SharedWordTimedSpriteMapping_FlyingBattleshipAuxiliaryRiseContinuation $0C0192 */
/* @external FindFreeRecord_D400 $055FC0 */
/* @external MapCollision_QueryPoint $00B95A */
/* @external PlacementSpawnCycleController_FindFreeRecordFromPoolCursor $032288 */
/* END MODULE OWNERSHIP */
/*
 * Flying Battleship's default-route auxiliary controller ($02A4) runs in A800.
 * Seven phases track two VScroll samples, display a cached word-timed body and
 * fixed DE80 sprite, emit boarding Soldiers linked to scrolling panels, then
 * release later companions. The last phase hands A800 to WallReboundSpinDefeat.
 * Command setup publishes a pending tile upload; it does not execute DMA here.
 * The controller's exact on-screen identity remains bounded to this role.
 *
 * WallReboundSpinDefeat emits $02C4 records. Their hidden moving phase either
 * expires or hands the same record to ScriptedAppearance on map impact.
 */

    .section .rom.flying_battleship_auxiliary_controller,"ax",@progbits
    .global FlyingBattleshipAuxiliaryController_Update
    .global FlyingBattleshipAuxiliaryCollisionEffect_Update

    .extern CommandStream_Setup
    .extern SharedCommonStageTiles_VRAMDAC0
    .extern AppearanceScript_SmokePuffPal3Large
    .extern SharedWordTimedSpriteMapping_Entry
    .extern SharedWordTimedSpriteMapping_FlyingBattleshipAuxiliaryRiseContinuation
    .extern MapCollision_QueryPoint
    .extern PlacementSpawnCycleController_FindFreeRecordFromPoolCursor
    .extern FindFreeRecord_D400

    .include "../../gnu/game_ram.inc"
    .include "../../gnu/banner_modes.inc"
    .include "../../gnu/command_format.inc"
    .include "../../gnu/objects/render_fields.inc"
    .include "../../gnu/objects/collision_fields.inc"
    .include "../../gnu/objects/record_fields.inc"
    .include "../../gnu/objects/selectors.inc"
    .include "../../gnu/objects/flying_battleship_fields.inc"
    .include "../../gnu/objects/appearance_record_fields.inc"
    .include "../../gnu/hardware/vdp.inc"

    /* Stage-local views of reused RAM; not Stage 5's DB80 anchor view. */
    .equ FbAux_FixedBodyRec, ObjectPoolDE80Start
    .equ FbAux_OpenVScrollSample, VScrollDefaultBuffer+0x10
    .equ FbAux_ArrivalVScroll, VScrollDefaultBuffer
    .equ FbAux_PoolRetireTimer, ObjectPoolRetirementCountdown
    .equ FbAux_BoardingPool, 0xCC80
    .equ FbAux_PeriodicPool, 0xCCE0
    .equ FbAux_BoardingParent, 0xDB80

/*
 * @input A5.l fixed A800 record with renderer cache extension;
 *           phase $00..$18 in steps of 4, RunningRank even $00..$0E
 * @trash A0 A1 D0 D1 D2 D3 D6 D7
 * @effect updates own phase/timers/cache mapping and fixed DE80 body;
 *         optionally constructs $037C/$056C/$01C0; publishes command scratch;
 *         last phase changes selector to $02C0 and clears phase/countdown
 * @note All other GP registers are preserved; no public CCR result or direct
 *       hardware writes. Allocators retain fields the constructor does not set.
 */
FlyingBattleshipAuxiliaryController_Update:
FlyingBattleshipAuxiliaryController_DispatchSequencePhase:
    movea.w  FlyingBattleshipAuxiliaryController_SequencePhase(a5), a0
    movea.l  FlyingBattleshipAuxiliaryController_SequencePhaseTable(pc, a0.w), a0
    jmp  (a0)

FlyingBattleshipAuxiliaryController_SequencePhaseTable:
    .4byte  FlyingBattleshipAuxiliaryController_InitializeOpeningPhase /* phase $00 */
    .4byte  FlyingBattleshipAuxiliaryController_UpdateBodyScrollDuringOpening /* phase $04 */
    .4byte  FlyingBattleshipAuxiliaryController_UpdateOpeningCompanionPhase /* phase $08 */
    .4byte  FlyingBattleshipAuxiliaryController_AdvancePhaseWhenTimerExpires /* phase $0C */
    .4byte  FlyingBattleshipAuxiliaryController_UpdateLaterCompanionPhase /* phase $10 */
    .4byte  FlyingBattleshipAuxiliaryController_AwaitBodyScrollThreshold /* phase $14 */
    .4byte  FlyingBattleshipAuxiliaryController_TransitionToWallReboundController /* phase $18 */

FlyingBattleshipAuxiliaryController_InitializeOpeningPhase:
    move.w  #BannerMode_LabelAt114A0Begin, BannerMode.w
    addq.w  #0x4, FlyingBattleshipAuxiliaryController_SequencePhase(a5)
    move.w  #0x140, FlyingBattleshipAuxiliaryController_PhaseTimer(a5)
    move.w  #RecControl_RenderPacked|RecControl_TimedMapping, recRenderState(a5)
    move.w  #AuxiliarySpriteCache_HighTileBase|VDP_TilePriority|VDP_TilePalette1|VDP_TileHFlip, recTileAttributes(a5)
    move.w  #AuxiliarySpriteCache_HighVram, recCachedTileDestination(a5)
    move.l  #SharedWordTimedSpriteMapping_Entry, recMappingFrame(a5)
    move.w  #0x0, recWordMappingTimer(a5)
    move.w  #0x190, recScreenX(a5)
    move.b  #0x10, recRenderPriorityBucket(a5)
    bra.w  FlyingBattleshipAuxiliaryController_InstallFixedBodyRecord
FlyingBattleshipAuxiliaryController_UpdateBodyScrollDuringOpening:
    bsr.w  FlyingBattleshipAuxiliaryController_UpdateBodyYFromColumnScroll
FlyingBattleshipAuxiliaryController_AdvancePhaseWhenTimerExpires:
    /* Expire on N after decrement, not on zero; $8000 wraps to $7FFF. */
    subq.w  #0x1, FlyingBattleshipAuxiliaryController_PhaseTimer(a5)
    bpl.opt  FlyingBattleshipAuxiliaryController_AdvancePhaseWhenTimerExpires_Return
    addq.w  #0x4, FlyingBattleshipAuxiliaryController_SequencePhase(a5)
FlyingBattleshipAuxiliaryController_AdvancePhaseWhenTimerExpires_Return:
    rts
FlyingBattleshipAuxiliaryController_UpdateOpeningCompanionPhase:
    bsr.w  FlyingBattleshipAuxiliaryController_UpdateBodyYFromColumnScroll
    cmpi.w  #0x8, ScenePrimarySequenceStep.w
    bmi.opt  FlyingBattleshipAuxiliaryController_UpdateOpeningCompanionPhase_TrySpawnBoardingEnemy
    addq.w  #0x4, FlyingBattleshipAuxiliaryController_SequencePhase(a5)
    move.w  #0x98, FlyingBattleshipAuxiliaryController_PhaseTimer(a5)
    clr.w  recRenderState(a5)
    move.w  #0x1000, (FbAux_FixedBodyRec+recRenderState).w
    clr.w  FlyingBattleshipAuxiliaryController_LaterCompanionSpawnCountdown(a5)
FlyingBattleshipAuxiliaryController_PublishSceneTransitionTileCommand:
/*
 * Publish even if an earlier command is pending; preserve A5 across setup.
 */
    movea.l  #FlyingBattleshipAuxiliaryController_SceneTransitionTileCommand, a0
    movem.l  a5, -(a7)
    jsr  CommandStream_Setup.l
    movem.l  (a7)+, a5
    rts
FlyingBattleshipAuxiliaryController_UpdateOpeningCompanionPhase_TrySpawnBoardingEnemy:
    /* Memory BTST reads the high byte: this gate is RandomState word bit 8. */
    btst  #0x0, RandomState.w
    bne.opt  FlyingBattleshipAuxiliaryController_UpdateOpeningCompanionPhase_Return
    movea.w  #FbAux_BoardingPool, a0
    jsr  PlacementSpawnCycleController_FindFreeRecordFromPoolCursor.l
    bne.opt  FlyingBattleshipAuxiliaryController_UpdateOpeningCompanionPhase_Return
    move.w  a0, d0
    /* CC80/CCE0/CD40/CDA0 project to DB80/DC40/DD00/DDC0 panels. */
    subi.w  #FbAux_BoardingPool, d0
    asl.w  #0x1, d0
    addi.w  #FbAux_BoardingParent, d0
    movea.w  d0, a1
    btst  #RecControl_RenderEnabledBit, recRenderState(a1)
    beq.opt  FlyingBattleshipAuxiliaryController_UpdateOpeningCompanionPhase_Return
    cmpi.w  #0x90, recScreenY(a1)
    bpl.opt  FlyingBattleshipAuxiliaryController_UpdateOpeningCompanionPhase_Return
    move.w  #ObjectSelector_FlyingBattleshipBoardingEnemy, recType(a0)
    move.w  #0x0, FlyingBattleshipBoardingEnemy_PlacementOption(a0)
    move.w  #0x90, recScreenX(a0)
    move.w  #0x88, recScreenY(a0)
    move.w  RandomState.w, d0
    andi.w  #0x3f, d0
    add.w  d0, recScreenX(a0)
    move.w  a1, FlyingBattleshipBoardingEnemy_ParentRecord(a0)
FlyingBattleshipAuxiliaryController_UpdateOpeningCompanionPhase_Return:
    rts
FlyingBattleshipAuxiliaryController_UpdateLaterCompanionPhase:
    cmpi.w  #0x14, ScenePrimarySequenceStep.w
    bmi.opt  FlyingBattleshipAuxiliaryController_UpdateLaterCompanionPhase_SpawnCompanions
    addq.w  #0x4, FlyingBattleshipAuxiliaryController_SequencePhase(a5)
    move.w  #RecControl_RenderPacked|RecControl_TimedMapping, recRenderState(a5)
    move.w  #0x20, FlyingBattleshipAuxiliaryController_PhaseTimer(a5)
    move.l  #SharedWordTimedSpriteMapping_FlyingBattleshipAuxiliaryRiseContinuation, recMappingFrame(a5)
    move.w  #0x0, recWordMappingTimer(a5)
    move.w  #0x4, FbAux_PoolRetireTimer.w
    bra.w  FlyingBattleshipAuxiliaryController_InstallFixedBodyRecord
FlyingBattleshipAuxiliaryController_UpdateLaterCompanionPhase_SpawnCompanions:
    /* Reload before allocation; failure consumes this attempt. */
    subq.w  #0x1, FlyingBattleshipAuxiliaryController_LaterCompanionSpawnCountdown(a5)
    bpl.opt  FlyingBattleshipAuxiliaryController_UpdateLaterCompanionPhase_TrySpawnPeriodicRisingRecord
    move.w  RunningRank.w, d0
    move.w  FlyingBattleshipAuxiliaryController_LaterCompanionSpawnDelayByRunningRank(pc, d0.w), FlyingBattleshipAuxiliaryController_LaterCompanionSpawnCountdown(a5)
    jsr  FindFreeRecord_D400.l
    bne.opt  FlyingBattleshipAuxiliaryController_UpdateLaterCompanionPhase_TrySpawnPeriodicRisingRecord
    move.w  #ObjectSelector_FlyingBattleshipLaterPhaseCompanion, recType(a0)
    clr.w  FlyingBattleshipLaterPhaseCompanion_ReleasePhaseTableOffset(a0)
    move.w  #0x88, recScreenY(a0)
    move.w  RandomState.w, d0
    andi.w  #0xf0, d0
    addi.w  #0xb8, d0
    move.w  d0, recScreenX(a0)
FlyingBattleshipAuxiliaryController_UpdateLaterCompanionPhase_TrySpawnPeriodicRisingRecord:
    move.w  SceneFrameCounter.w, d0
    andi.w  #0x3f, d0
    bne.opt  FlyingBattleshipAuxiliaryController_UpdateLaterCompanionPhase_Return
    /* Independent 64-frame attempt; only the child selector is initialized. */
    movea.w  #FbAux_PeriodicPool, a0
    jsr  PlacementSpawnCycleController_FindFreeRecordFromPoolCursor.l
    bne.opt  FlyingBattleshipAuxiliaryController_UpdateLaterCompanionPhase_Return
    move.w  #ObjectSelector_LinkedCarrierChaseAimController, recType(a0)
FlyingBattleshipAuxiliaryController_UpdateLaterCompanionPhase_Return:
    rts

/*
 * Eight word delays indexed by the even RunningRank byte offset $00..$0E.
 */
FlyingBattleshipAuxiliaryController_LaterCompanionSpawnDelayByRunningRank:
    .2byte  0x0060
    .2byte  0x005C
    .2byte  0x0054
    .2byte  0x0050
    .2byte  0x004C
    .2byte  0x004C
    .2byte  0x0048
    .2byte  0x0044

FlyingBattleshipAuxiliaryController_AwaitBodyScrollThreshold:
    /* Keep ticking while waiting; only negative timer results sample scroll. */
    subq.w  #0x1, FlyingBattleshipAuxiliaryController_PhaseTimer(a5)
    bpl.opt  FlyingBattleshipAuxiliaryController_AwaitBodyScrollThreshold_Return
    move.w  #0x4bf, d0
    sub.w  FbAux_ArrivalVScroll.w, d0
    bsr.w  FlyingBattleshipAuxiliaryController_SetBodyYAndSyncFixedBody
    cmpi.w  #0x80, recScreenY(a5)
    bpl.opt  FlyingBattleshipAuxiliaryController_AwaitBodyScrollThreshold_Return
    addq.w  #0x4, FlyingBattleshipAuxiliaryController_SequencePhase(a5)
    clr.w  recRenderState(a5)
    move.w  #0x1000, (FbAux_FixedBodyRec+recRenderState).w
    move.w  #0x40, FlyingBattleshipAuxiliaryController_PhaseTimer(a5)
FlyingBattleshipAuxiliaryController_AwaitBodyScrollThreshold_Return:
    rts
FlyingBattleshipAuxiliaryController_TransitionToWallReboundController:
    tst.w  CommandInterpreterControl.w
    bne.opt  FlyingBattleshipAuxiliaryController_TransitionToWallReboundController_Return
    cmpi.w  #0x20, ScenePrimarySequenceStep.w
    bmi.opt  FlyingBattleshipAuxiliaryController_TransitionToWallReboundController_Return
    subq.w  #0x1, FlyingBattleshipAuxiliaryController_PhaseTimer(a5)
    bpl.opt  FlyingBattleshipAuxiliaryController_TransitionToWallReboundController_Return
    move.w  #ObjectSelector_WallReboundSpinDefeat, recType(a5)
    move.w  #0x200, recScreenX(a5)
    move.w  #0x80, recScreenY(a5)
    clr.w  FlyingBattleshipAuxiliaryController_SequencePhase(a5)
    clr.w  FlyingBattleshipAuxiliaryController_LaterCompanionSpawnCountdown(a5)
    bra.w  FlyingBattleshipAuxiliaryController_PublishSceneTransitionTileCommand
FlyingBattleshipAuxiliaryController_TransitionToWallReboundController_Return:
    rts

/*
 * Deferred bitstream-to-VRAM descriptor: opcode.w, source.l, destination.w,
 * end.w. SharedCommonStageTiles supplies 42 tiles at tile index $6D6.
 */
FlyingBattleshipAuxiliaryController_SceneTransitionTileCommand:
    .2byte  CommandOpcode_BitstreamToVram
    .4byte  SharedCommonStageTiles_VRAMDAC0
    .2byte  0xDAC0
    .2byte  0xFFFF

FlyingBattleshipAuxiliaryController_InstallFixedBodyRecord:
/*
 * Install the fixed type-$0010 body record at $FFFFDE80 and align its X
 * coordinate with the controller.
 */
    movea.w  #FbAux_FixedBodyRec, a0
    move.w  #ObjectSelector_InactiveRecord, recType(a0)
    move.w  #RecControl_RenderEnabled, recRenderState(a0)
    move.w  #0x88, recTileAttributes(a0)
    move.w  #SingleSprite_Size32x16, recSingleSpriteSizeAndLink(a0)
    move.w  #0xf0f8, recSingleSpriteXOffset(a0)
    move.w  recScreenX(a5), recScreenX(a0)
    move.b  #0x0, recRenderPriorityBucket(a0)
    rts
/*
 * Derive controller Y from the opening VScroll sample, then synchronize the
 * fixed type-$0010 body twenty-two pixels below it.
 */
FlyingBattleshipAuxiliaryController_UpdateBodyYFromColumnScroll:
    move.w  #0x4c2, d0
    sub.w  FbAux_OpenVScrollSample.w, d0
FlyingBattleshipAuxiliaryController_SetBodyYAndSyncFixedBody:
    move.w  d0, recScreenY(a5)
    addi.w  #0x16, d0
    move.w  d0, (FbAux_FixedBodyRec+recScreenY).w
    rts
/*
 * @input A5.l $02C4 record, +$48.w lifetime and full 16.16 motion
 * @trash A0 D0 D1 D2
 * @effect decrements lifetime; negative sets retirement, otherwise hidden XY
 *         motion stays enabled. Nonzero map result changes type to $0100,
 *         +$48 to AppearanceScript_SmokePuffPal3Large and VY to ~(oldVY >> 3)
 * @note Phase, fractions, membership and VX survive the handoff. All other GP
 *       registers preserved; no public CCR result or direct hardware writes.
 */
FlyingBattleshipAuxiliaryCollisionEffect_Update:
    subq.w  #0x1, FlyingBattleshipAuxiliaryCollisionEffect_ImpactLifetime(a5)
    bpl.opt  FlyingBattleshipAuxiliaryCollisionEffect_CheckMapCollision
    move.w  #RecControl_Retire, recRenderState(a5)
    rts
FlyingBattleshipAuxiliaryCollisionEffect_CheckMapCollision:
    move.w  #RecControl_ApplyMotionX|RecControl_ApplyMotionY, recRenderState(a5)
    move.w  recScreenX(a5), d0
    move.w  recScreenY(a5), d1
    jsr  MapCollision_QueryPoint.l
    move.w  d2, d2
    beq.opt  FlyingBattleshipAuxiliaryCollisionEffect_Return
    move.w  #ObjectSelector_ScriptedAppearance, recType(a5)
    move.l  #AppearanceScript_SmokePuffPal3Large, AppearanceRecord_ScriptCursor(a5)
    move.l  recMotionY(a5), d0
    asr.l  #0x3, d0
    eori.l  #0xffffffff, d0
    move.l  d0, recMotionY(a5)
FlyingBattleshipAuxiliaryCollisionEffect_Return:
    rts
