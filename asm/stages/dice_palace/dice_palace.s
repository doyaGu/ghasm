/* MODULE OWNERSHIP */
/* @module dice_palace $006B46 $006F66 */
/* @region m68k_code dice_palace_loader $006B46 $006D32 */
/* @region pointer_table dice_palace_primary_phase_table $006D32 $006D42 */
/* @region m68k_code dice_palace_primary_phases $006D42 $006EBA */
/* @region pointer_table dice_palace_secondary_phase_table $006EBA $006EC0 */
/* @region m68k_code dice_palace_secondary_phases $006EC0 $006F66 */
/* @external SharedStage_CommonResourceCommands $008FC0 */
/* @external DicePalace_BoardResourceCommands $009302 */
/* @external DicePalace_InteriorResourceCommands $00935C */
/* @external ImmediateCommandInterpreter_Run $0022DE */
/* @external PaletteLoader_LoadFourLines $001BE4 */
/* @external DicePalace_PaletteTable $00969C */
/* @external Palette_LoadStageSecondaryTriple $02A1C8 */
/* @external DicePalacePrimaryObjectPlacementList $01B08E */
/* @external DicePalaceAlternateObjectPlacementList $01B09E */
/* @external PlayerSelect_InitializeActivePlayerRecords $00EE2A */
/* @external PlayerSelect_PlaceActivePlayerRecords $00F070 */
/* @external SceneCamera_ClearPlaneAVelocities $0041AC */
/* @external SceneCamera_ClearPlaneBVelocities $00442E */
/* @external SceneCamera_GetActivePlayerCenter $008DEE */
/* @external SceneCamera_InitializeCoordinateQuartet $008EE8 */
/* @external SceneCamera_UpdateAutoFollow $004094 */
/* @external SceneMap_InitializeBackground $00A6A2 */
/* @external SceneMap_InitializeForeground $00A692 */
/* @external ObjectPlacement_SelectAlternateList $01ACDE */
/* @external StageProgress_BeginStageClear $003FF4 */
/* @external StageProgress_ConfigurePlayerHealth $00EF94 */
/* @external TitleMenu_LoadAuxTilesIfEnabled $01B7EA */
/* END MODULE OWNERSHIP */
/*
 * Dice Palace approach, interior reload, board handoff and stage-clear wait.
 * Primary camera/event/fade phases run before the secondary background rows.
 * The interior load saves the alternate entry option and installs the board
 * selector; board turns and encounters have separate owners. Frame services
 * integrate motion, advance palette transitions and publish scroll buffers.
 */

    .section .rom.dice_palace,"ax",@progbits

    .global DicePalace_Load
    .global DicePalace_Update

    .extern SharedStage_CommonResourceCommands
    .extern DicePalace_BoardResourceCommands
    .extern DicePalace_InteriorResourceCommands
    .extern ImmediateCommandInterpreter_Run
    .extern PaletteLoader_LoadFourLines
    .extern DicePalace_PaletteTable
    .extern Palette_LoadStageSecondaryTriple
    .extern DicePalacePrimaryObjectPlacementList
    .extern DicePalaceAlternateObjectPlacementList
    .extern PlayerSelect_InitializeActivePlayerRecords
    .extern PlayerSelect_PlaceActivePlayerRecords
    .extern SceneCamera_ClearPlaneAVelocities
    .extern SceneCamera_ClearPlaneBVelocities
    .extern SceneCamera_GetActivePlayerCenter
    .extern SceneCamera_InitializeCoordinateQuartet
    .extern SceneCamera_UpdateAutoFollow
    .extern SceneMap_InitializeBackground
    .extern SceneMap_InitializeForeground
    .extern ObjectPlacement_SelectAlternateList
    .extern StageProgress_BeginStageClear
    .extern StageProgress_ConfigurePlayerHealth
    .extern TitleMenu_LoadAuxTilesIfEnabled

#include "../../gnu/hardware/vdp.inc"
    .include "../../gnu/game_ram.inc"
    .include "../../gnu/objects/selectors.inc"
    .include "../../gnu/stages/dice_palace.inc"
    .include "../../gnu/sound/sound_control.inc"

/*
 * @input DicePalacePersistentEntryOption.w zero=approach, ANY nonzero=reload;
 *        StageSelectionOffset=$0C, initialized players/rank/VDP/resource state
 * @trash D0-D7 A0-A5
 * @preserve A6
 * @effect common plus board/interior resources, palettes, standard players,
 *         camera/map positions, bounds/clamps, phases and placement cursor;
 *         reload installs C980 board selector. Decode/ports delegated.
 * @note Camera coordinate fractions clear; camera velocities are not locally
 *       reset. Reload retains R11 and A9C0; the stage table replaces its interim
 *       cursor. C980's other fields and the completion byte are not cleared.
 *       Attract retains deferred sound slots; otherwise cue $8A after 18.
 *       No rollback/capacity guard. CCR/X unspecified; balanced stack.
 */
DicePalace_Load:
    move.w  DicePalacePersistentEntryOption.w, d0
    move.w  d0, StageEntryOption.w
    bne.w  DicePalace_LoadAlternateEntry
    lea.l  SharedStage_CommonResourceCommands(pc), a0
    .if GH_PERF == 0
    nop
    .endif
    jsr  ImmediateCommandInterpreter_Run.l
    jsr  TitleMenu_LoadAuxTilesIfEnabled.l
    lea.l  DicePalace_BoardResourceCommands(pc), a0
    .if GH_PERF == 0
    nop
    .endif
    jsr  ImmediateCommandInterpreter_Run.l
    lea.l  DicePalace_PaletteTable(pc), a0
    .if GH_PERF == 0
    nop
    .endif
    jsr  PaletteLoader_LoadFourLines.l
    move.w  #PlayerRecordTypeSet_Standard, PlayerRecordTypeTableOffset.w
    jsr  PlayerSelect_InitializeActivePlayerRecords.l
    jsr  StageProgress_ConfigurePlayerHealth.l
    move.w  #0xC0, d0
    move.w  #0x120, d1
    move.w  #0x0, d2
    jsr  PlayerSelect_PlaceActivePlayerRecords.l
    move.w  #0x0, d0
    move.w  #0x0, d1
    move.w  #0x100, d2
    move.w  #0x0, d3
    bsr.w  SceneCamera_InitializeCoordinateQuartet
    jsr  SceneMap_InitializeForeground.l
    jsr  SceneMap_InitializeBackground.l
    move.l  #DicePalace_PlayerSpeedClamp, PlayerVelocityClampX.w
    move.l  #DicePalace_PlayerSpeedClamp, PlayerVelocityClampY.w
    move.w  #DicePalace_PrimaryStep_FirstGate, ScenePrimarySequenceStep.w
    move.w  #DicePalace_SecondaryStep_ApproachRows, SceneSecondarySequenceStep.w
    move.b  #VDP_HScroll_PerTile+VDP_VScroll_WholePlane, VdpRegisterCache_ScrollModeValue.w
    move.b  #PlaneScroll_ManualHorizontal, PlaneB_ScrollControlFlags.w
    move.w  #0x180, PlayerLowerFallBoundaryY.w
    move.w  #0x8F, PlayerBoundaryLeftX.w
    move.w  #0x1B0, PlayerBoundaryRightX.w
    move.w  #0x40, PlayerBoundaryTopY.w
    move.w  #0x1C0, PlayerBoundaryBottomY.w
    clr.w  DicePalace_InteriorScrollReady.w
    move.l  #DicePalacePrimaryObjectPlacementList, ObjectPlacementListCursor.w
    jsr  Palette_LoadStageSecondaryTriple.l
    cmpi.w  #GameState_AttractGameplay, GameStateTableOffset.w
    beq.ps  DicePalace_LoadDone
    move.b  #Song_DicePalace, DeferredSoundCommand.w
    move.w  #0x12, DeferredSoundDelay.w
DicePalace_LoadDone:
    rts
DicePalace_LoadAlternateEntry:
    lea.l  SharedStage_CommonResourceCommands(pc), a0
    .if GH_PERF == 0
    nop
    .endif
    jsr  ImmediateCommandInterpreter_Run.l
    jsr  TitleMenu_LoadAuxTilesIfEnabled.l
    lea.l  DicePalace_InteriorResourceCommands(pc), a0
    .if GH_PERF == 0
    nop
    .endif
    jsr  ImmediateCommandInterpreter_Run.l
    lea.l  DicePalace_PaletteTable(pc), a0
    .if GH_PERF == 0
    nop
    .endif
    jsr  PaletteLoader_LoadFourLines.l
    move.w  #PlayerRecordTypeSet_Standard, PlayerRecordTypeTableOffset.w
    jsr  PlayerSelect_InitializeActivePlayerRecords.l
    jsr  StageProgress_ConfigurePlayerHealth.l
    move.w  #0xC0, d0
    move.w  #0x120, d1
    move.w  #0x0, d2
    jsr  PlayerSelect_PlaceActivePlayerRecords.l
    move.w  #0x200, d0
    move.w  #0x100, d1
    move.w  #0x200, d2
    move.w  #0x100, d3
    bsr.w  SceneCamera_InitializeCoordinateQuartet
    jsr  SceneMap_InitializeForeground.l
    jsr  SceneMap_InitializeBackground.l
    move.l  #DicePalace_PlayerSpeedClamp, PlayerVelocityClampX.w
    move.l  #DicePalace_PlayerSpeedClamp, PlayerVelocityClampY.w
    move.w  #DicePalace_PrimaryStep_ClearWait, ScenePrimarySequenceStep.w
    move.w  #DicePalace_SecondaryStep_ReloadHold, SceneSecondarySequenceStep.w
    move.b  #PlaneScroll_ManualBothAxes, PlaneA_ScrollControlFlags.w
    move.b  #PlaneScroll_ManualBothAxes, PlaneB_ScrollControlFlags.w
    move.w  #0x8F, PlayerBoundaryLeftX.w
    move.w  #0x1B0, PlayerBoundaryRightX.w
    move.w  #0x98, PlayerBoundaryTopY.w
    move.w  #0x1C0, PlayerBoundaryBottomY.w
    move.w  #0x180, PlayerLowerFallBoundaryY.w
    move.w  #0x4, DicePalace_AlternateEntryScratchWord.w
    move.l  #DicePalaceAlternateObjectPlacementList, ObjectPlacementListCursor.w
    jsr  ObjectPlacement_SelectAlternateList.l
    move.w  #ObjectSelector_DicePalaceBoardController, FixedRecordC980.w
    jsr  Palette_LoadStageSecondaryTriple.l
    cmpi.w  #GameState_AttractGameplay, GameStateTableOffset.w
    beq.ps  DicePalace_LoadAlternateDone
    move.b  #Song_DicePalace, DeferredSoundCommand.w
    move.w  #0x12, DeferredSoundDelay.w
DicePalace_LoadAlternateDone:
    rts
/*
 * @input ScenePrimarySequenceStep.w $00..$1C by 4; secondary $00/$04/$08;
 *        valid initialized stage/resource state and frame service ordering
 * @input D1.w retained center Y when no low active-player bit; region X gate
 *        blocks that fallback, irrespective of its Y value
 * @trash D0-D7 A0-A5
 * @preserve A6
 * @effect camera/event gates, black-screen interior load, persistent reload,
 *         palette fades, C980 selector and positive-signal clear handoff;
 *         secondary rows or scroll release run AFTER those primary effects
 * @note No active low player bit retains the dispatch's D0.w=6 in the region
 *       test, so that entry cannot advance. No phase/selector/vitality guards.
 *       Decode/map/VDP effects delegated. Reserved primary $1C has no local
 *       producer; secondary $08 is reload's hold. CCR/X path-dependent,
 *       balanced stack. Neither hold clears a record or exits the scene.
 */
DicePalace_Update:
    bsr.ps  DicePalace_DispatchPrimaryPhase
    bra.w  DicePalace_DispatchSecondaryPhase
DicePalace_DispatchPrimaryPhase:
    move.w  ScenePrimarySequenceStep.w, d0
    asr.w  #0x1, d0
    lea.l  DicePalace_PrimaryScenePhaseTable(pc, d0.w), a0
    adda.w  (a0), a0
    jmp  (a0)

DicePalace_PrimaryScenePhaseTable:
    .2byte  DicePalace_PrimaryPhase_ApproachFirstCameraGate-. /* phase $00 */
    .2byte  DicePalace_PrimaryPhase_AwaitFirstSceneEvent-. /* phase $04 */
    .2byte  DicePalace_PrimaryPhase_ApproachSecondCameraGate-. /* phase $08 */
    .2byte  DicePalace_PrimaryPhase_ApproachAreaTransitionRegion-. /* phase $0C */
    .2byte  DicePalace_PrimaryPhase_AwaitAreaTransitionFadeCompletion-. /* phase $10 */
    .2byte  DicePalace_PrimaryPhase_AwaitInteriorPaletteFadeCompletion-. /* phase $14 */
    .2byte  DicePalace_PrimaryPhase_AwaitStageClearSignal-. /* phase $18 */
    .2byte  DicePalace_PrimaryPhase_ReservedHold-. /* phase $1C */

DicePalace_PrimaryPhase_ApproachFirstCameraGate:
    cmpi.l  #DicePalace_FirstGateX, SceneCamera_PlaneA_X.w
    blt.w  SceneCamera_UpdateAutoFollow
    addq.w  #DicePalace_PhaseStep, ScenePrimarySequenceStep.w
    bset  #SceneEvent_RequestBit, SceneEventFlags.w
    bclr  #SceneEvent_FixedCameraBit, SceneEventFlags.w
    bsr.w  SceneCamera_ClearPlaneAVelocities
    move.l  #DicePalace_FirstGateX, SceneCamera_PlaneA_X.w
    move.l  #DicePalace_FirstGateX, MapCamera_PlaneA_X.w
DicePalace_PrimaryPhase_AwaitFirstSceneEvent:
    tst.b  SceneEventFlags.w
    bpl.ps  DicePalace_AdvanceAfterFirstEvent
    rts
DicePalace_AdvanceAfterFirstEvent:
    addq.w  #DicePalace_PhaseStep, ScenePrimarySequenceStep.w
    clr.b  PlaneA_ScrollControlFlags.w
DicePalace_PrimaryPhase_ApproachSecondCameraGate:
    cmpi.l  #DicePalace_SecondGateX, SceneCamera_PlaneA_X.w
    blt.w  SceneCamera_UpdateAutoFollow
    addq.w  #DicePalace_PhaseStep, ScenePrimarySequenceStep.w
    bset  #SceneEvent_RequestBit, SceneEventFlags.w
    bclr  #SceneEvent_FixedCameraBit, SceneEventFlags.w
    bsr.w  SceneCamera_ClearPlaneAVelocities
    move.l  #DicePalace_SecondGateX, SceneCamera_PlaneA_X.w
    move.l  #DicePalace_SecondGateX, MapCamera_PlaneA_X.w
DicePalace_PrimaryPhase_ApproachAreaTransitionRegion:
    tst.b  SceneEventFlags.w
    bmi.ps  DicePalace_WaitForTransitionRegion
    bsr.w  SceneCamera_GetActivePlayerCenter
    cmpi.w  #DicePalace_InteriorRegionX, d0
    blt.ps  DicePalace_WaitForTransitionRegion
    cmpi.w  #DicePalace_InteriorRegionY, d1
    bge.ps  DicePalace_BeginAreaTransition
DicePalace_WaitForTransitionRegion:
    rts
DicePalace_BeginAreaTransition:
    addq.w  #DicePalace_PhaseStep, ScenePrimarySequenceStep.w
    move.w  #DicePalace_FadeOutStep, PaletteTransitionStep.w
    clr.w  PaletteTransitionLevel.w
DicePalace_PrimaryPhase_AwaitAreaTransitionFadeCompletion:
    tst.w  PaletteTransitionStep.w
    beq.ps  DicePalace_LoadInteriorArea
    rts
DicePalace_LoadInteriorArea:
    /* Palette frame service has reached black. Place players lower than
     * reload, then release the secondary row writer in this same update. */
    addq.w  #DicePalace_PhaseStep, ScenePrimarySequenceStep.w
    move.w  #StageEntryOption_Alternate, StageEntryOption.w
    move.w  StageEntryOption.w, DicePalacePersistentEntryOption.w
    lea.l  DicePalace_InteriorResourceCommands(pc), a0
    .if GH_PERF == 0
    nop
    .endif
    jsr  ImmediateCommandInterpreter_Run.l
    lea.l  DicePalace_PaletteTable(pc), a0
    .if GH_PERF == 0
    nop
    .endif
    jsr  PaletteLoader_LoadFourLines.l
    move.w  #0xC0, d0
    move.w  #0x140, d1
    move.w  #0x0, d2
    jsr  PlayerSelect_PlaceActivePlayerRecords.l
    move.w  #0x200, d0
    move.w  #0x100, d1
    move.w  #0x200, d2
    move.w  #0x100, d3
    bsr.w  SceneCamera_InitializeCoordinateQuartet
    bsr.w  SceneCamera_ClearPlaneAVelocities
    jsr  SceneMap_InitializeForeground.l
    jsr  SceneMap_InitializeBackground.l
    move.w  #0x1, DicePalace_InteriorScrollReady.w
    move.b  #VDP_HScroll_WholePlane+VDP_VScroll_WholePlane, VdpRegisterCache_ScrollModeValue.w
    move.b  #PlaneScroll_ManualBothAxes, PlaneA_ScrollControlFlags.w
    /* The interior transition restores the alternate route's top clamp. */
    move.w  #0x98, PlayerBoundaryTopY.w
    move.w  #ObjectSelector_DicePalaceBoardController, FixedRecordC980.w
    bset  #VDP_Mode2_DisplayEnabledBit, VdpRegisterCache_Mode2Value.w
    move.b  #0x80, DisplayUpdatesEnabled.w
    move.w  #DicePalace_FadeInStep, PaletteTransitionStep.w
    move.w  #PaletteTransition_FullyFadedLevel, PaletteTransitionLevel.w
DicePalace_PrimaryPhase_AwaitInteriorPaletteFadeCompletion:
    tst.w  PaletteTransitionStep.w
    beq.ps  DicePalace_EnterStageClearWait
    rts
DicePalace_EnterStageClearWait:
    addq.w  #DicePalace_PhaseStep, ScenePrimarySequenceStep.w
    clr.b  DicePalaceCompletionSignal.w
    bset  #VDP_Mode2_DisplayEnabledBit, VdpRegisterCache_Mode2Value.w
    move.b  #0x80, DisplayUpdatesEnabled.w
DicePalace_PrimaryPhase_AwaitStageClearSignal:
    tst.b  DicePalaceCompletionSignal.w
    bmi.ps  DicePalace_WaitForStageClearSignal
    bne.w  StageProgress_BeginStageClear
DicePalace_WaitForStageClearSignal:
    rts
DicePalace_PrimaryPhase_ReservedHold:
    rts
DicePalace_DispatchSecondaryPhase:
    move.w  SceneSecondarySequenceStep.w, d0
    asr.w  #0x1, d0
    lea.l  DicePalace_SecondaryScenePhaseTable(pc, d0.w), a0
    adda.w  (a0), a0
    jmp  (a0)

DicePalace_SecondaryScenePhaseTable:
    .2byte  DicePalace_SecondaryPhase_AnimateApproachTileRows-. /* phase $00 */
    .2byte  DicePalace_SecondaryPhase_HoldAfterInteriorScrollSwitch-. /* phase $04 */
    .2byte  DicePalace_SecondaryPhase_ReloadHold-. /* phase $08 */

DicePalace_SecondaryPhase_AnimateApproachTileRows:
    tst.w  DicePalace_InteriorScrollReady.w
    beq.ps  DicePalace_WriteApproachPlaneBHScrollRows
    addq.w  #DicePalace_PhaseStep, SceneSecondarySequenceStep.w
    move.b  #PlaneScroll_ManualBothAxes, PlaneB_ScrollControlFlags.w
    bsr.w  SceneCamera_ClearPlaneBVelocities
DicePalace_SecondaryPhase_HoldAfterInteriorScrollSwitch:
    rts
DicePalace_SecondaryPhase_ReloadHold:
    rts
/*
 * Approach-only 28 tile-row Plane-B lane, NOT scanlines or vertical columns.
 * @trash D0 D1
 * @preserve D2-D7 A0-A6
 * @effect B scene X velocity = signed A X velocity /4 (arithmetic rounding);
 *         fixed E402+row*$20 words: rows 0..23=-integer(B.X), 24..27=
 *         -integer(wrapped B.X*8). Map velocity, Y terms, other lanes retained.
 * @note Does not follow HScrollDmaSource or queue DMA/write ports. Shift the
 *       full 16.16 value before taking x8's integer, retaining fraction carry.
 *       D0/D1 high words become fractions. Final NZ from last row, V=C=0;
 *       X from NEG.W of the x8 integer. Upper SR retained, stack balanced.
 */
DicePalace_WriteApproachPlaneBHScrollRows:
    move.l  SceneCamera_PlaneA_VelocityX.w, d0
    asr.l  #0x2, d0
    move.l  d0, SceneCamera_PlaneB_VelocityX.w
    move.l  SceneCamera_PlaneB_X.w, d0
    move.l  d0, d1
    swap  d0
    asl.l  #0x3, d1
    swap  d1
    neg.w  d0
    neg.w  d1
    move.w  d0, DicePalace_ApproachPlaneBHScrollRows+0*DicePalace_HScrollRowStride.w
    move.w  d0, DicePalace_ApproachPlaneBHScrollRows+1*DicePalace_HScrollRowStride.w
    move.w  d0, DicePalace_ApproachPlaneBHScrollRows+2*DicePalace_HScrollRowStride.w
    move.w  d0, DicePalace_ApproachPlaneBHScrollRows+3*DicePalace_HScrollRowStride.w
    move.w  d0, DicePalace_ApproachPlaneBHScrollRows+4*DicePalace_HScrollRowStride.w
    move.w  d0, DicePalace_ApproachPlaneBHScrollRows+5*DicePalace_HScrollRowStride.w
    move.w  d0, DicePalace_ApproachPlaneBHScrollRows+6*DicePalace_HScrollRowStride.w
    move.w  d0, DicePalace_ApproachPlaneBHScrollRows+7*DicePalace_HScrollRowStride.w
    move.w  d0, DicePalace_ApproachPlaneBHScrollRows+8*DicePalace_HScrollRowStride.w
    move.w  d0, DicePalace_ApproachPlaneBHScrollRows+9*DicePalace_HScrollRowStride.w
    move.w  d0, DicePalace_ApproachPlaneBHScrollRows+10*DicePalace_HScrollRowStride.w
    move.w  d0, DicePalace_ApproachPlaneBHScrollRows+11*DicePalace_HScrollRowStride.w
    move.w  d0, DicePalace_ApproachPlaneBHScrollRows+12*DicePalace_HScrollRowStride.w
    move.w  d0, DicePalace_ApproachPlaneBHScrollRows+13*DicePalace_HScrollRowStride.w
    move.w  d0, DicePalace_ApproachPlaneBHScrollRows+14*DicePalace_HScrollRowStride.w
    move.w  d0, DicePalace_ApproachPlaneBHScrollRows+15*DicePalace_HScrollRowStride.w
    move.w  d0, DicePalace_ApproachPlaneBHScrollRows+16*DicePalace_HScrollRowStride.w
    move.w  d0, DicePalace_ApproachPlaneBHScrollRows+17*DicePalace_HScrollRowStride.w
    move.w  d0, DicePalace_ApproachPlaneBHScrollRows+18*DicePalace_HScrollRowStride.w
    move.w  d0, DicePalace_ApproachPlaneBHScrollRows+19*DicePalace_HScrollRowStride.w
    move.w  d0, DicePalace_ApproachPlaneBHScrollRows+20*DicePalace_HScrollRowStride.w
    move.w  d0, DicePalace_ApproachPlaneBHScrollRows+21*DicePalace_HScrollRowStride.w
    move.w  d0, DicePalace_ApproachPlaneBHScrollRows+22*DicePalace_HScrollRowStride.w
    move.w  d0, DicePalace_ApproachPlaneBHScrollRows+23*DicePalace_HScrollRowStride.w
    move.w  d1, DicePalace_ApproachPlaneBHScrollRows+24*DicePalace_HScrollRowStride.w
    move.w  d1, DicePalace_ApproachPlaneBHScrollRows+25*DicePalace_HScrollRowStride.w
    move.w  d1, DicePalace_ApproachPlaneBHScrollRows+26*DicePalace_HScrollRowStride.w
    move.w  d1, DicePalace_ApproachPlaneBHScrollRows+27*DicePalace_HScrollRowStride.w
    rts
