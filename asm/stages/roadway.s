/* MODULE OWNERSHIP */
/* @module stage_5 $006F66 $00785C */
/* @region m68k_code stage5_loader $006F66 $0071C8 */
/* @region pointer_table stage5_primary_step_table $0071C8 $0071EE */
/* @region m68k_code stage5_primary_phases $0071EE $00768E */
/* @region pointer_table stage5_secondary_step_table $00768E $00769A */
/* @region m68k_code stage5_secondary_phases $00769A $00785C */
/* @external ActivePlayerRecords_DisableCameraLink $00424E */
/* @external ActivePlayerRecords_SetSpritePriority $0041BE */
/* @external SharedStage_CommonResourceCommands $008FC0 */
/* @external Stage5_BaseResourceCommands $0093C8 */
/* @external Stage5_AlternateAreaResourceCommands $00942A */
/* @external Stage5_FinalAreaTilePatchCommands $00944C */
/* @external CommandStream_Setup $002478 */
/* @external ImmediateCommandInterpreter_Run $0022DE */
/* @external PaletteLoader_LoadFourLines $001BE4 */
/* @external Stage5_PaletteTable $0096AC */
/* @external Palette_LoadStageSecondaryTriple $02A1C8 */
/* @external Stage5ObjectPlacementList $01B106 */
/* @external PlayerSelect_InitializeActivePlayerRecords $00EE2A */
/* @external PlayerSelect_PlaceActivePlayerRecords $00F070 */
/* @external SceneCamera_ClampStepToFour $008EAE */
/* @external SceneCamera_ClearPlaneAVelocities $0041AC */
/* @external SceneCamera_ClearPlaneBVelocities $00442E */
/* @external SceneCamera_GetActivePlayerCenter $008DEE */
/* @external SceneCamera_InitializeCoordinateQuartet $008EE8 */
/* @external SceneCamera_SetPlaneAVelocities $004188 */
/* @external SceneMap_InitializeBackground $00A6A2 */
/* @external SceneMap_InitializeForeground $00A692 */
/* @external SoundCommandQueue_Enqueue $003196 */
/* @external Spaceflight_ClearCollisionLookup $0080D0 */
/* @external StageProgress_ConfigurePlayerHealth $00EF94 */
/* @external TitleMenu_LoadAuxTilesIfEnabled $01B7EA */
/* END MODULE OWNERSHIP */
/*
 * Stage 5 roadway gates, map-rate ramps, palette pulse and vertical exit.
 * Palette work precedes the primary camera/events and secondary parallax.
 * Boss completion and background readiness are separate handshakes. Two
 * partial $0324 boundary records support the alternate vertical-clear route.
 * Frame services integrate cameras, drain commands and publish scroll RAM.
 * The public loader always opens the roadway; the alternate loader is unrooted.
 */

    .section .rom.stage_5,"ax",@progbits

    .global Stage5_Load
    .global Stage5_Update
    .global SmasherChallengeBoundaryAnchor_Update

    .extern PaletteLoader_LoadFourLines
    .extern ImmediateCommandInterpreter_Run
    .extern CommandStream_Setup
    .extern SoundCommandQueue_Enqueue
    .extern SceneCamera_SetPlaneAVelocities
    .extern SceneCamera_ClearPlaneAVelocities
    .extern ActivePlayerRecords_SetSpritePriority
    .extern ActivePlayerRecords_DisableCameraLink
    .extern SceneCamera_ClearPlaneBVelocities
    .extern Spaceflight_ClearCollisionLookup
    .extern SceneCamera_GetActivePlayerCenter
    .extern SceneCamera_ClampStepToFour
    .extern SceneCamera_InitializeCoordinateQuartet
    .extern SharedStage_CommonResourceCommands
    .extern Stage5_BaseResourceCommands
    .extern Stage5_AlternateAreaResourceCommands
    .extern Stage5_FinalAreaTilePatchCommands
    .extern SceneMap_InitializeForeground
    .extern SceneMap_InitializeBackground
    .extern PlayerSelect_InitializeActivePlayerRecords
    .extern StageProgress_ConfigurePlayerHealth
    .extern PlayerSelect_PlaceActivePlayerRecords
    .extern Stage5ObjectPlacementList
    .extern TitleMenu_LoadAuxTilesIfEnabled
    .extern Palette_LoadStageSecondaryTriple
    .extern Stage5_PaletteTable

#include "../gnu/hardware/vdp.inc"
    .include "../gnu/game_ram.inc"
    .include "../gnu/objects/record_fields.inc"
    .include "../gnu/objects/render_fields.inc"
#include "../gnu/objects/collision_fields.inc"
    .include "../gnu/objects/selectors.inc"
    .include "../gnu/game/player_fields.inc"
    .include "../gnu/stages/roadway.inc"
    .include "../gnu/sound/sound_control.inc"

    /* Stage5_PalettePulseState ($FFFFF76B) is defined in game_ram.inc:
     * 0 = uninitialized, 1 = dark, 3 = bright. */

/*
 * @input StageSelectionOffset=$10, configured players/rank and initialized
 *        reset/VDP/map arenas. Persistent option is copied, NOT branched on.
 * @trash D0-D7 A0-A5
 * @preserve A6
 * @effect common/base resources, palettes, standard players, maps/bounds,
 *         camera coordinates, phase zero, horizontal lane flags, map scale
 *         and lower-band X; clears full A velocities, retains B velocities
 * @note Immediate decode/VDP/bus work delegated; no rollback/capacity guard.
 *       Attract retains deferred sound slots; otherwise cue $89 after 18.
 *       Coordinate fractions clear; final-area latches are not reset locally.
 *       Upper SR follows port services; CCR/X unspecified, balanced stack.
 */
Stage5_Load:
    move.w  Stage5_PersistentEntryOption.w, d0
    move.w  d0, StageEntryOption.w
    lea.l  SharedStage_CommonResourceCommands(pc), a0
    .if GH_PERF == 0
    nop
    .endif
    jsr  ImmediateCommandInterpreter_Run.l
    jsr  TitleMenu_LoadAuxTilesIfEnabled.l
    lea.l  Stage5_BaseResourceCommands(pc), a0
    .if GH_PERF == 0
    nop
    .endif
    jsr  ImmediateCommandInterpreter_Run.l
    lea.l  Stage5_PaletteTable(pc), a0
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
    move.w  #0x0, d2
    move.w  #0x0, d3
    bsr.w  SceneCamera_InitializeCoordinateQuartet
    jsr  SceneMap_InitializeForeground.l
    jsr  SceneMap_InitializeBackground.l
    move.l  #0x70000, PlayerVelocityClampX.w
    move.l  #0x70000, PlayerVelocityClampY.w
    move.w  #Stage5_PrimaryPhase_Opening, ScenePrimarySequenceStep.w
    move.w  #Stage5_SecondaryPhase_Opening, SceneSecondarySequenceStep.w
    move.b  #VDP_HScroll_PerTile+VDP_VScroll_WholePlane, VdpRegisterCache_ScrollModeValue.w
    move.b  #PlaneScroll_ManualHorizontal, PlaneA_ScrollControlFlags.w
    move.b  #PlaneScroll_ManualHorizontal, PlaneB_ScrollControlFlags.w
    move.w  #0x8F, PlayerBoundaryLeftX.w
    move.w  #0x1B0, PlayerBoundaryRightX.w
    move.w  #0x40, PlayerBoundaryTopY.w
    move.w  #0x1C0, PlayerBoundaryBottomY.w
    move.w  #0x180, PlayerLowerFallBoundaryY.w
    .if GH_PERF
    clr.b  Stage5_PalettePulseState.w
    .endif
    move.w  #Stage5_ScaleLow, Stage5_MapScrollVelocityScale.w
    move.l  MapCamera_PlaneA_X.w, Stage5_LowerBandScrollX.w
    bsr.w  SceneCamera_ClearPlaneAVelocities
    move.l  #Stage5ObjectPlacementList, ObjectPlacementListCursor.w
    jsr  Palette_LoadStageSecondaryTriple.l
    cmpi.w  #GameState_AttractGameplay, GameStateTableOffset.w
    beq.ps  Stage5_LoadDone
    move.b  #Song_Stage5, DeferredSoundCommand.w
    move.w  #0x12, DeferredSoundDelay.w
Stage5_LoadDone:
    rts
/*
 * Legacy alternate loader, no maintained caller. Does not copy entry option.
 * @input Same initialized scene/VDP/resource prerequisites as Stage5_Load
 * @trash D0-D7 A0-A5
 * @preserve A6
 * @effect base plus alternate resources, A=$1500/0 B=$200/0, phases $2C/$08,
 *         176 collision bytes cleared, scale $400, full A velocities cleared
 * @note Retains B velocities, lower-band X and background-ready word; clears
 *       parallax trigger. Attract sound bypass as opening. Hardware delegated;
 *       no rollback/capacity guard. CCR/X unspecified, balanced stack.
 */
Stage5_LoadAlternateEntry:
    lea.l  SharedStage_CommonResourceCommands(pc), a0
    .if GH_PERF == 0
    nop
    .endif
    jsr  ImmediateCommandInterpreter_Run.l
    jsr  TitleMenu_LoadAuxTilesIfEnabled.l
    lea.l  Stage5_BaseResourceCommands(pc), a0
    .if GH_PERF == 0
    nop
    .endif
    jsr  ImmediateCommandInterpreter_Run.l
    lea.l  Stage5_AlternateAreaResourceCommands(pc), a0
    .if GH_PERF == 0
    nop
    .endif
    jsr  ImmediateCommandInterpreter_Run.l
    lea.l  Stage5_PaletteTable(pc), a0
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
    move.w  #0x1500, d0
    move.w  #0x0, d1
    move.w  #0x200, d2
    move.w  #0x0, d3
    bsr.w  SceneCamera_InitializeCoordinateQuartet
    jsr  SceneMap_InitializeForeground.l
    jsr  SceneMap_InitializeBackground.l
    move.l  #0x70000, PlayerVelocityClampX.w
    move.l  #0x70000, PlayerVelocityClampY.w
    move.w  #Stage5_PrimaryPhase_CommandWait, ScenePrimarySequenceStep.w
    move.w  #Stage5_SecondaryPhase_TriggerWait, SceneSecondarySequenceStep.w
    move.b  #VDP_HScroll_PerTile+VDP_VScroll_WholePlane, VdpRegisterCache_ScrollModeValue.w
    move.b  #PlaneScroll_ManualHorizontal, PlaneA_ScrollControlFlags.w
    move.b  #PlaneScroll_ManualHorizontal, PlaneB_ScrollControlFlags.w
    move.w  #0x8F, PlayerBoundaryLeftX.w
    move.w  #0x1B0, PlayerBoundaryRightX.w
    move.w  #0x40, PlayerBoundaryTopY.w
    move.w  #0x1C0, PlayerBoundaryBottomY.w
    move.w  #0x180, PlayerLowerFallBoundaryY.w
    bsr.w  Stage5_ClearAlternateAreaCollisionRows
    .if GH_PERF
    clr.b  Stage5_PalettePulseState.w
    .endif
    move.w  #Stage5_ScaleAlternate, Stage5_MapScrollVelocityScale.w
    bsr.w  SceneCamera_ClearPlaneAVelocities
    clr.w  Stage5_FinalAreaParallaxTrigger.w
    move.l  #Stage5ObjectPlacementList, ObjectPlacementListCursor.w
    jsr  Palette_LoadStageSecondaryTriple.l
    cmpi.w  #GameState_AttractGameplay, GameStateTableOffset.w
    beq.ps  Stage5_LoadAlternateDone
    move.b  #Song_Stage5, DeferredSoundCommand.w
    move.w  #0x12, DeferredSoundDelay.w
Stage5_LoadAlternateDone:
    rts
/*
 * @input Primary phase $00..$48 by 4, secondary $00..$14 by 4; valid initialized
 *        stage/map/command state, active-player records and normal frame order
 * @input D1.w fallback center Y when no active low mask bit; shared clamp may
 *        modify it but stage scrolling stores only X
 * @trash D0-D3 D6-D7 A0 A1 A5
 * @preserve D4 D5 A2-A4 A6
 * @effect current/target palette pulse, primary then secondary camera/event
 *         phases, async command setup, collision edits, boundary selectors,
 *         fixed HScroll rows, sound queue and two distinct stage-clear routes
 * @note No phase/record/queue guards. CommandStream_Setup initializes decoder
 *       scratch too; this entry has no direct ports. Word velocity writes keep
 *       fractions; coordinate clamps at final entry are full longs. CCR/X
 *       path-dependent, balanced stack. Reserved secondary $14 has no producer.
 */
Stage5_Update:
    .if GH_PERF
    move.b  SceneFrameCounter_LowByte.w, d0
    andi.b  #(1<<SceneFrame_2FrameToggleBit), d0
    ori.b  #0x1, d0
    tst.w  PaletteTransitionStep.w
    bne.s  Stage5_WritePalettePulse
    cmp.b  Stage5_PalettePulseState.w, d0
    beq.s  Stage5_RunSceneSequences
Stage5_WritePalettePulse:
    move.b  d0, Stage5_PalettePulseState.w
    btst  #SceneFrame_2FrameToggleBit, d0
    bne.s  Stage5_UseBrightPalettePulse
    move.l  #(Stage5_PulseDarkColor1<<16)|Stage5_PulseDarkColor2, d0
    move.w  #Stage5_PulseDarkColor3, d1
    bra.s  Stage5_CommitPalettePulse
    .else
    btst  #SceneFrame_2FrameToggleBit, SceneFrameCounter_LowByte.w
    bne.w  Stage5_UseBrightPalettePulse
    move.w  #Stage5_PulseDarkColor1, Stage5_PulsePaletteColor1.w
    move.w  #Stage5_PulseDarkColor1, Stage5_PulsePaletteColor1+PaletteBuffer_TargetMirrorOffset.w
    move.w  #Stage5_PulseDarkColor2, Stage5_PulsePaletteColor2.w
    move.w  #Stage5_PulseDarkColor2, Stage5_PulsePaletteColor2+PaletteBuffer_TargetMirrorOffset.w
    move.w  #Stage5_PulseDarkColor3, Stage5_PulsePaletteColor3.w
    move.w  #Stage5_PulseDarkColor3, Stage5_PulsePaletteColor3+PaletteBuffer_TargetMirrorOffset.w
    bra.w  Stage5_RunSceneSequences
    .endif
Stage5_UseBrightPalettePulse:
    .if GH_PERF
    move.l  #(Stage5_PulseBrightColor1<<16)|Stage5_PulseBrightColor2, d0
    move.w  #Stage5_PulseBrightColor3, d1
Stage5_CommitPalettePulse:
    move.l  d0, Stage5_PulsePaletteColor1.w
    move.w  d1, Stage5_PulsePaletteColor3.w
    move.l  d0, Stage5_PulsePaletteColor1+PaletteBuffer_TargetMirrorOffset.w
    move.w  d1, Stage5_PulsePaletteColor3+PaletteBuffer_TargetMirrorOffset.w
    .else
    move.w  #Stage5_PulseBrightColor1, Stage5_PulsePaletteColor1.w
    move.w  #Stage5_PulseBrightColor1, Stage5_PulsePaletteColor1+PaletteBuffer_TargetMirrorOffset.w
    move.w  #Stage5_PulseBrightColor2, Stage5_PulsePaletteColor2.w
    move.w  #Stage5_PulseBrightColor2, Stage5_PulsePaletteColor2+PaletteBuffer_TargetMirrorOffset.w
    move.w  #Stage5_PulseBrightColor3, Stage5_PulsePaletteColor3.w
    move.w  #Stage5_PulseBrightColor3, Stage5_PulsePaletteColor3+PaletteBuffer_TargetMirrorOffset.w
    .endif
Stage5_RunSceneSequences:
    bsr.ps  Stage5_DispatchPrimaryScenePhase
    bra.w  Stage5_DispatchSecondaryScenePhase
Stage5_DispatchPrimaryScenePhase:
    move.w  ScenePrimarySequenceStep.w, d0
    asr.w  #0x1, d0
    lea.l  Stage5_PrimaryScenePhaseTable(pc, d0.w), a0
    adda.w  (a0), a0
    jmp  (a0)

/* Phase WORD steps by four; the dispatcher uses phase>>1 as WORD offset. */
Stage5_PrimaryScenePhaseTable:
    .2byte  Stage5_PrimaryPhase_ApproachInitialCameraGate-. /* initial camera gate */
    .2byte  Stage5_PrimaryPhase_ApproachFirstEventGate-. /* first event gate */
    .2byte  Stage5_PrimaryPhase_AwaitFirstEvent-. /* first event wait */
    .2byte  Stage5_PrimaryPhase_ApproachSecondCameraGate-. /* second camera gate */
    .2byte  Stage5_PrimaryPhase_ApproachSecondEventGate-. /* second event gate */
    .2byte  Stage5_PrimaryPhase_AwaitSecondEvent-. /* second event wait */
    .2byte  Stage5_PrimaryPhase_ApproachThirdCameraGate-. /* third camera gate */
    .2byte  Stage5_PrimaryPhase_ApproachThirdEventGate-. /* third event gate */
    .2byte  Stage5_PrimaryPhase_AwaitThirdEvent-. /* third event wait */
    .2byte  Stage5_PrimaryPhase_ApproachAreaTransitionGate-. /* area transition gate */
    .2byte  Stage5_PrimaryPhase_ApproachAlternateAreaEntry-. /* alternate-area entry */
    .2byte  Stage5_PrimaryPhase_AwaitAlternateAreaCommand-. /* alternate-area command */
    .2byte  Stage5_PrimaryPhase_ApproachAlternateAreaEventGate-. /* alternate-area event gate */
    .2byte  Stage5_PrimaryPhase_AwaitAlternateAreaEvent-. /* alternate-area event wait */
    .2byte  Stage5_PrimaryPhase_AwaitFinalAreaEntry-. /* final-area entry */
    .2byte  Stage5_PrimaryPhase_AwaitFinalAreaSignals-. /* final-area signals */
    .2byte  Stage5_PrimaryPhase_AdvanceVerticalCameraToMidpoint-. /* vertical midpoint */
    .2byte  Stage5_PrimaryPhase_AdvanceVerticalCameraToStageClear-. /* vertical stage-clear gate */
    .2byte  Stage5_PrimaryPhase_HoldAfterStageClearRequest-. /* completed */

Stage5_PrimaryPhase_ApproachInitialCameraGate:
    cmpi.l  #Stage5_CameraX_InitialRateGate, MapCamera_PlaneA_X.w
    bge.ps  Stage5_ReachInitialRateGate
    bsr.w  Stage5_UpdateHorizontalScroll
    bra.w  Stage5_RampMapScrollScaleDown
Stage5_ReachInitialRateGate:
    addq.w  #Stage5_PhaseStep, ScenePrimarySequenceStep.w
Stage5_PrimaryPhase_ApproachFirstEventGate:
    cmpi.l  #Stage5_CameraX_FirstEventGate, MapCamera_PlaneA_X.w
    bge.ps  Stage5_BeginFirstRoadwayEvent
    bsr.w  Stage5_UpdateHorizontalScroll
    bra.w  Stage5_RampMapScrollScaleUp
Stage5_BeginFirstRoadwayEvent:
    addq.w  #Stage5_PhaseStep, ScenePrimarySequenceStep.w
    bset  #SceneEvent_RequestBit, SceneEventFlags.w
    bclr  #SceneEvent_FixedCameraBit, SceneEventFlags.w
    bsr.w  SceneCamera_ClearPlaneAVelocities
    move.l  MapCamera_PlaneA_X.w, d0
    subi.l  #Stage5_CameraX_FirstEventGate, d0
    sub.l  d0, SceneCamera_PlaneA_X.w
    move.l  #Stage5_CameraX_FirstEventGate, MapCamera_PlaneA_X.w
Stage5_PrimaryPhase_AwaitFirstEvent:
    tst.b  SceneEventFlags.w
    bpl.ps  Stage5_AdvanceAfterFirstEvent
    rts
Stage5_AdvanceAfterFirstEvent:
    addq.w  #Stage5_PhaseStep, ScenePrimarySequenceStep.w
Stage5_PrimaryPhase_ApproachSecondCameraGate:
    cmpi.l  #Stage5_CameraX_SecondRateGate, MapCamera_PlaneA_X.w
    bge.ps  Stage5_ReachSecondRateGate
    bsr.w  Stage5_UpdateHorizontalScroll
    bra.w  Stage5_RampMapScrollScaleUp
Stage5_ReachSecondRateGate:
    addq.w  #Stage5_PhaseStep, ScenePrimarySequenceStep.w
Stage5_PrimaryPhase_ApproachSecondEventGate:
    cmpi.l  #Stage5_CameraX_SecondEventGate, MapCamera_PlaneA_X.w
    bge.ps  Stage5_BeginSecondRoadwayEvent
    bsr.w  Stage5_UpdateHorizontalScroll
    bra.w  Stage5_RampMapScrollScaleDown
Stage5_BeginSecondRoadwayEvent:
    addq.w  #Stage5_PhaseStep, ScenePrimarySequenceStep.w
    bset  #SceneEvent_RequestBit, SceneEventFlags.w
    bclr  #SceneEvent_FixedCameraBit, SceneEventFlags.w
    bsr.w  SceneCamera_ClearPlaneAVelocities
    move.l  MapCamera_PlaneA_X.w, d0
    subi.l  #Stage5_CameraX_SecondEventGate, d0
    sub.l  d0, SceneCamera_PlaneA_X.w
    move.l  #Stage5_CameraX_SecondEventGate, MapCamera_PlaneA_X.w
Stage5_PrimaryPhase_AwaitSecondEvent:
    tst.b  SceneEventFlags.w
    bpl.ps  Stage5_AdvanceAfterSecondEvent
    rts
Stage5_AdvanceAfterSecondEvent:
    addq.w  #Stage5_PhaseStep, ScenePrimarySequenceStep.w
Stage5_PrimaryPhase_ApproachThirdCameraGate:
    cmpi.l  #Stage5_CameraX_ThirdRateGate, MapCamera_PlaneA_X.w
    bge.ps  Stage5_ReachThirdRateGate
    bsr.w  Stage5_UpdateHorizontalScroll
    bra.w  Stage5_RampMapScrollScaleDown
Stage5_ReachThirdRateGate:
    addq.w  #Stage5_PhaseStep, ScenePrimarySequenceStep.w
Stage5_PrimaryPhase_ApproachThirdEventGate:
    cmpi.l  #Stage5_CameraX_ThirdEventGate, MapCamera_PlaneA_X.w
    bge.ps  Stage5_BeginThirdRoadwayEvent
    bsr.w  Stage5_UpdateHorizontalScroll
    bra.w  Stage5_RampMapScrollScaleUp
Stage5_BeginThirdRoadwayEvent:
    addq.w  #Stage5_PhaseStep, ScenePrimarySequenceStep.w
    bset  #SceneEvent_RequestBit, SceneEventFlags.w
    bclr  #SceneEvent_FixedCameraBit, SceneEventFlags.w
    bsr.w  SceneCamera_ClearPlaneAVelocities
    move.l  MapCamera_PlaneA_X.w, d0
    subi.l  #Stage5_CameraX_ThirdEventGate, d0
    sub.l  d0, SceneCamera_PlaneA_X.w
    move.l  #Stage5_CameraX_ThirdEventGate, MapCamera_PlaneA_X.w
Stage5_PrimaryPhase_AwaitThirdEvent:
    tst.b  SceneEventFlags.w
    bpl.ps  Stage5_AdvanceAfterThirdEvent
    rts
Stage5_AdvanceAfterThirdEvent:
    addq.w  #Stage5_PhaseStep, ScenePrimarySequenceStep.w
Stage5_PrimaryPhase_ApproachAreaTransitionGate:
    cmpi.l  #Stage5_CameraX_AreaTransitionGate, MapCamera_PlaneA_X.w
    bge.ps  Stage5_ReachAreaTransitionGate
    bsr.w  Stage5_UpdateHorizontalScroll
    bra.w  Stage5_RampMapScrollScaleUp
Stage5_ReachAreaTransitionGate:
    addq.w  #Stage5_PhaseStep, ScenePrimarySequenceStep.w
Stage5_PrimaryPhase_ApproachAlternateAreaEntry:
    cmpi.l  #Stage5_CameraX_AlternateAreaEntry, MapCamera_PlaneA_X.w
    bge.ps  Stage5_LoadAlternateArea
    bsr.w  Stage5_UpdateHorizontalScroll
    bra.w  Stage5_RampMapScrollScaleDown
Stage5_LoadAlternateArea:
    addq.w  #Stage5_PhaseStep, ScenePrimarySequenceStep.w
    move.w  #StageEntryOption_Alternate, StageEntryOption.w
    move.w  StageEntryOption.w, Stage5_PersistentEntryOption.w
    lea.l  Stage5_AlternateAreaResourceCommands(pc), a0
    .if GH_PERF == 0
    nop
    .endif
    jsr  CommandStream_Setup.l
    bsr.w  Stage5_ClearAlternateAreaCollisionRows
    move.w  #Stage5_ScaleAlternate, Stage5_MapScrollVelocityScale.w
    bsr.w  SceneCamera_ClearPlaneAVelocities
Stage5_PrimaryPhase_AwaitAlternateAreaCommand:
    tst.w  CommandInterpreterControl.w
    bne.w  Stage5_UpdateScrollWhileCommandActive
    addq.w  #Stage5_PhaseStep, ScenePrimarySequenceStep.w
Stage5_PrimaryPhase_ApproachAlternateAreaEventGate:
    cmpi.l  #Stage5_CameraX_AlternateAreaEventGate, MapCamera_PlaneA_X.w
    blt.w  Stage5_UpdateHorizontalScroll
    addq.w  #Stage5_PhaseStep, ScenePrimarySequenceStep.w
    bset  #SceneEvent_RequestBit, SceneEventFlags.w
    bclr  #SceneEvent_FixedCameraBit, SceneEventFlags.w
    bsr.w  SceneCamera_ClearPlaneAVelocities
    move.l  MapCamera_PlaneA_X.w, d0
    subi.l  #Stage5_CameraX_AlternateAreaEventGate, d0
    sub.l  d0, SceneCamera_PlaneA_X.w
    move.l  #Stage5_CameraX_AlternateAreaEventGate, MapCamera_PlaneA_X.w
Stage5_PrimaryPhase_AwaitAlternateAreaEvent:
    tst.b  SceneEventFlags.w
    bpl.ps  Stage5_AdvanceAfterAlternateAreaEvent
    rts
Stage5_AdvanceAfterAlternateAreaEvent:
    addq.w  #Stage5_PhaseStep, ScenePrimarySequenceStep.w
Stage5_PrimaryPhase_AwaitFinalAreaEntry:
    tst.b  SceneTransitionFlags.w
    bmi.ps  Stage5_CheckFinalAreaCameraGate
    bne.w  Stage5_BeginStageClear
Stage5_CheckFinalAreaCameraGate:
    cmpi.l  #Stage5_CameraX_FinalAreaEntry, MapCamera_PlaneA_X.w
    blt.w  Stage5_UpdateHorizontalScroll
    addq.w  #Stage5_PhaseStep, ScenePrimarySequenceStep.w
    bset  #SceneEvent_RequestBit, SceneEventFlags.w
    bclr  #SceneEvent_FixedCameraBit, SceneEventFlags.w
    bsr.w  SceneCamera_ClearPlaneAVelocities
    move.l  #Stage5_CameraX_FinalAreaEntry, MapCamera_PlaneA_X.w
    move.l  #Stage5_CameraX_FinalAreaEntry, SceneCamera_PlaneA_X.w
    lea.l  Stage5_FinalAreaTilePatchCommands(pc), a0
    .if GH_PERF == 0
    nop
    .endif
    jsr  CommandStream_Setup.l
    bsr.w  ActivePlayerRecords_SetSpritePriority
    move.w  #0x1, Stage5_FinalAreaParallaxTrigger.w
    bsr.w  SceneCamera_ClearPlaneAVelocities
    clr.w  Stage5_FinalAreaBackgroundReady.w
    clr.b  SceneTransitionFlags.w
Stage5_PrimaryPhase_AwaitFinalAreaSignals:
    tst.w  CommandInterpreterControl.w
    bne.ps  Stage5_WaitForFinalAreaSignals
    tst.w  Stage5_FinalAreaBackgroundReady.w
    beq.ps  Stage5_WaitForFinalAreaSignals
    tst.b  SceneEventFlags.w
    bpl.ps  Stage5_BeginVerticalCameraSection
Stage5_WaitForFinalAreaSignals:
    rts
Stage5_BeginVerticalCameraSection:
    addq.w  #Stage5_PhaseStep, ScenePrimarySequenceStep.w
    /* Fixed slots receive only selector/integer X; this is not allocation.
     * Their phase/fractions and remaining fields must already be suitable. */
    move.w  #ObjectSelector_SmasherChallengeBoundaryAnchor, MainObjectPoolStart+recType.w
    move.w  #0xE0, MainObjectPoolStart+recScreenX.w
    move.w  #ObjectSelector_SmasherChallengeBoundaryAnchor, MainObjectPoolStart+ObjectRecordSize+recType.w
    move.w  #0x180, MainObjectPoolStart+ObjectRecordSize+recScreenX.w
    bsr.w  Spaceflight_ClearCollisionLookup
    bsr.w  ActivePlayerRecords_DisableCameraLink
    move.w  #0x8, MapCamera_PlaneA_VelocityY.w
Stage5_PrimaryPhase_AdvanceVerticalCameraToMidpoint:
    cmpi.l  #Stage5_CameraY_VerticalMidpoint, MapCamera_PlaneA_Y.w
    bge.ps  Stage5_BeginVerticalClearApproach
    rts
Stage5_BeginVerticalClearApproach:
    addq.w  #Stage5_PhaseStep, ScenePrimarySequenceStep.w
    moveq  #0, d0
    move.l  #0x8000, d1
    bsr.w  SceneCamera_SetPlaneAVelocities
    move.w  #Stage5_VerticalSoundTicks, Stage5_VerticalSectionSoundTimer.w
Stage5_PrimaryPhase_AdvanceVerticalCameraToStageClear:
    cmpi.l  #Stage5_CameraY_StageClearGate, MapCamera_PlaneA_Y.w
    bge.ps  Stage5_CompleteVerticalCameraSection
    move.w  #0x4, ScreenShakeXCountdown.w
    move.w  #0x4, ScreenShakeYCountdown.w
    bra.ps  Stage5_UpdateVerticalSectionSoundTimer
Stage5_CompleteVerticalCameraSection:
    addq.w  #Stage5_PhaseStep, ScenePrimarySequenceStep.w
    bset  #StageClear_RequestBit, StageClearRequestFlags.w
    move.b  #Sound_FadeOut, d0
    jsr  SoundCommandQueue_Enqueue.l
Stage5_PrimaryPhase_HoldAfterStageClearRequest:
    rts
/* Positive nonzero scene completion starts scripted rightward player exits.
 * @trash D1
 * @preserve D0 D2-D7 A0-A6
 * @effect marks shared transition running, clears transition phase; exact mask
 *         3 installs right-transition/right-until-BC providers, otherwise P1
 *         low-bit preference selects right-transition. No active bits retains
 *         both providers. Primary phase is retained; no ports/queue.
 * @note X/upper SR retained, NZVC path-dependent; balanced stack. */
Stage5_BeginStageClear:
    bset  #SceneTransition_StageClearRunningBit, SceneTransitionFlags.w
    clr.w  SceneTransitionPhase.w
    move.b  ActivePlayerMask.w, d1
    cmpi.b  #ActivePlayerBothMask, d1
    beq.ps  Stage5_ConfigureBothPlayersClearState
    btst  #ActivePlayer1Bit, d1
    beq.ps  Stage5_ConfigurePlayer2ClearState
    move.w  #PlayerInputProvider_MoveRightTransition, Player1InputProviderOffset.w
    rts
Stage5_ConfigurePlayer2ClearState:
    btst  #ActivePlayer2Bit, d1
    beq.ps  Stage5_BeginStageClearReturn
    move.w  #PlayerInputProvider_MoveRightTransition, Player2InputProviderOffset.w
Stage5_BeginStageClearReturn:
    rts
Stage5_ConfigureBothPlayersClearState:
    move.w  #PlayerInputProvider_MoveRightTransition, Player1InputProviderOffset.w
    move.w  #PlayerInputProvider_MoveRightUntilBC, Player2InputProviderOffset.w
    rts
Stage5_UpdateVerticalSectionSoundTimer:
    move.w  Stage5_VerticalSectionSoundTimer.w, d0
    bmi.ps  Stage5_UpdateVerticalSectionSoundTimerReturn
    subq.w  #0x1, d0
    move.w  d0, Stage5_VerticalSectionSoundTimer.w
    andi.w  #Stage5_VerticalSoundPeriodMask, d0
    bne.ps  Stage5_UpdateVerticalSectionSoundTimerReturn
    move.b  #0xDA, d0
    jmp  SoundCommandQueue_Enqueue.l
Stage5_UpdateVerticalSectionSoundTimerReturn:
    rts
Stage5_ClearAlternateAreaCollisionRows:
    lea.l  Stage5_AlternateAreaCollisionRows.l, a0
    moveq  #0, d0
    move.w  #0xA, d1
Stage5_ClearAlternateAreaCollisionRowsLoop:
    move.l  d0, (a0)+
    move.l  d0, (a0)+
    move.l  d0, (a0)+
    move.l  d0, (a0)+
    dbra  d1, Stage5_ClearAlternateAreaCollisionRowsLoop
    rts
/*
 * Primary $2C waits for the alternate command. Refresh scene VX integer and
 * A tile rows, but leave map VX untouched; the earlier setup cleared it.
 */
Stage5_UpdateScrollWhileCommandActive:
    bsr.w  SceneCamera_GetActivePlayerCenter
    subi.w  #Stage5_PlayerFollowOriginX, d0
    bpl.ps  Stage5_ClampCommandActiveScroll
    clr.w  d0
Stage5_ClampCommandActiveScroll:
    bsr.w  SceneCamera_ClampStepToFour
    move.w  d0, SceneCamera_PlaneA_VelocityX.w
    move.l  MapCamera_PlaneA_X.w, SceneCamera_PlaneA_X.w
    bra.ps  Stage5_WritePlaneAHScrollBands
Stage5_UpdateHorizontalScroll:
    btst  #SceneEvent_FixedCameraBit, SceneEventFlags.w
    beq.ps  Stage5_ComputePlayerFollowScroll
    move.w  #0x2, d0
    bra.ps  Stage5_StorePlaneAScrollVelocity
Stage5_ComputePlayerFollowScroll:
    bsr.w  SceneCamera_GetActivePlayerCenter
    subi.w  #Stage5_PlayerFollowOriginX, d0
    bpl.ps  Stage5_ClampPlayerFollowScroll
    clr.w  d0
Stage5_ClampPlayerFollowScroll:
    bsr.w  SceneCamera_ClampStepToFour
Stage5_StorePlaneAScrollVelocity:
    move.w  d0, SceneCamera_PlaneA_VelocityX.w
    muls.w  Stage5_MapScrollVelocityScale.w, d0
    asl.l  #0x4, d0
    move.l  d0, MapCamera_PlaneA_VelocityX.w
    move.l  MapCamera_PlaneA_X.w, SceneCamera_PlaneA_X.w
/* Publish old map/lower-band integer X before integrating the lower band with
 * full scene VX (including its retained fraction). Fixed Plane-A rows 0..19
 * use map X, 20..27 use lower X; B lanes/padding/DMA source pointer survive.
 * @trash D0-D2
 * @preserve D3-D7 A0-A6
 * @effect 28 fixed HScroll words and one 16.16 lower-band accumulator;
 *         no queue/ports. Final NZ from old lower-X negation, V=C=0;
 *         X from the accumulator addition, upper SR retained, SP balanced. */
Stage5_WritePlaneAHScrollBands:
    move.w  MapCamera_PlaneA_X.w, d0
    neg.w  d0
    move.w  Stage5_LowerBandScrollX.w, d1
    neg.w  d1
    move.l  SceneCamera_PlaneA_VelocityX.w, d2
    add.l  d2, Stage5_LowerBandScrollX.w
    .if GH_PERF
    cmp.w  Stage5_HScrollPlaneA+0x000.w, d0
    beq.s  Stage5_WritePlaneALowerBand
    .endif
    move.w  d0, Stage5_HScrollPlaneA+0x000.w
    move.w  d0, Stage5_HScrollPlaneA+0x020.w
    move.w  d0, Stage5_HScrollPlaneA+0x040.w
    move.w  d0, Stage5_HScrollPlaneA+0x060.w
    move.w  d0, Stage5_HScrollPlaneA+0x080.w
    move.w  d0, Stage5_HScrollPlaneA+0x0A0.w
    move.w  d0, Stage5_HScrollPlaneA+0x0C0.w
    move.w  d0, Stage5_HScrollPlaneA+0x0E0.w
    move.w  d0, Stage5_HScrollPlaneA+0x100.w
    move.w  d0, Stage5_HScrollPlaneA+0x120.w
    move.w  d0, Stage5_HScrollPlaneA+0x140.w
    move.w  d0, Stage5_HScrollPlaneA+0x160.w
    move.w  d0, Stage5_HScrollPlaneA+0x180.w
    move.w  d0, Stage5_HScrollPlaneA+0x1A0.w
    move.w  d0, Stage5_HScrollPlaneA+0x1C0.w
    move.w  d0, Stage5_HScrollPlaneA+0x1E0.w
    move.w  d0, Stage5_HScrollPlaneA+0x200.w
    move.w  d0, Stage5_HScrollPlaneA+0x220.w
    move.w  d0, Stage5_HScrollPlaneA+0x240.w
    move.w  d0, Stage5_HScrollPlaneA+0x260.w
    .if GH_PERF
Stage5_WritePlaneALowerBand:
    cmp.w  Stage5_HScrollPlaneA+0x280.w, d1
    beq.s  Stage5_WritePlaneAHScrollReturn
    .endif
    move.w  d1, Stage5_HScrollPlaneA+0x280.w
    move.w  d1, Stage5_HScrollPlaneA+0x2A0.w
    move.w  d1, Stage5_HScrollPlaneA+0x2C0.w
    move.w  d1, Stage5_HScrollPlaneA+0x2E0.w
    move.w  d1, Stage5_HScrollPlaneA+0x300.w
    move.w  d1, Stage5_HScrollPlaneA+0x320.w
    move.w  d1, Stage5_HScrollPlaneA+0x340.w
    move.w  d1, Stage5_HScrollPlaneA+0x360.w
    .if GH_PERF
Stage5_WritePlaneAHScrollReturn:
    .endif
    rts
/* Unsigned WORD clamps; the resulting WORD is signed only at MULS use. */
Stage5_RampMapScrollScaleDown:
    move.w  #Stage5_ScaleLow, d0
    cmp.w  Stage5_MapScrollVelocityScale.w, d0
    bhi.ps  Stage5_ClampMapScrollScaleDown
    subi.w  #Stage5_ScaleStep, Stage5_MapScrollVelocityScale.w
    cmp.w  Stage5_MapScrollVelocityScale.w, d0
    bcs.ps  Stage5_RampMapScrollScaleDownReturn
Stage5_ClampMapScrollScaleDown:
    move.w  d0, Stage5_MapScrollVelocityScale.w
Stage5_RampMapScrollScaleDownReturn:
    rts
Stage5_RampMapScrollScaleUp:
    move.w  #Stage5_ScaleHigh, d0
    cmp.w  Stage5_MapScrollVelocityScale.w, d0
    bcs.ps  Stage5_ClampMapScrollScaleUp
    addi.w  #Stage5_ScaleStep, Stage5_MapScrollVelocityScale.w
    cmp.w  Stage5_MapScrollVelocityScale.w, d0
    bhi.ps  Stage5_RampMapScrollScaleUpReturn
Stage5_ClampMapScrollScaleUp:
    move.w  d0, Stage5_MapScrollVelocityScale.w
Stage5_RampMapScrollScaleUpReturn:
    rts
/*
 * @input A5 writable $60-byte boundary record; any nonzero phase is passive
 * @trash D0
 * @preserve D1-D7 A0-A6
 * @effect phase zero seeds integer Y=$160, ORs membership bit 2, installs
 *         secondary top/bottom/left/right=-16/+16/-128/+96 and side mask $8F,
 *         then phase 4. X, fractions, motion and other fields retained.
 * @note Constructor writes only selector/X in C800/C860; no self-retirement.
 *       X/upper SR retained; NZVC=0 after init, else describes old phase WORD.
 *       No queue/ports, balanced stack.
 */
SmasherChallengeBoundaryAnchor_Update:
    move.w  recState(a5), d0
    bne.ps  SmasherChallengeBoundaryAnchor_Return
    move.w  #0x160, recScreenY(a5)
    bset  #CollisionList5Bit, recCollisionMembership(a5)
    move.l  #RecBounds(-16, 16, -128, 96), recSecondaryBoundsLocalTop(a5)
    move.b  #SolidFace_AllFacesFullResponse, recSolidSideMask(a5)
    move.w  #RecState_Active, recState(a5)
SmasherChallengeBoundaryAnchor_Return:
    rts
Stage5_DispatchSecondaryScenePhase:
    move.w  SceneSecondarySequenceStep.w, d0
    asr.w  #0x1, d0
    lea.l  Stage5_SecondaryScenePhaseTable(pc, d0.w), a0
    adda.w  (a0), a0
    jmp  (a0)

Stage5_SecondaryScenePhaseTable:
    .2byte  Stage5_SecondaryPhase_AlignPlaneBToMapScroll-. /* $00: 512-pixel boundary alignment */
    .2byte  Stage5_SecondaryPhase_ApproachPlaneBHorizontalGate-. /* $04: map X=$200 */
    .2byte  Stage5_SecondaryPhase_AwaitVerticalParallaxTrigger-. /* $08: primary trigger */
    .2byte  Stage5_SecondaryPhase_ApproachPlaneBVerticalGate-. /* $0C: map Y=$100 */
    .2byte  Stage5_SecondaryPhase_Completed-. /* $10: ready published */
    .2byte  Stage5_SecondaryPhase_HoldReservedSlot-. /* $14: no maintained producer */

Stage5_SecondaryPhase_AlignPlaneBToMapScroll:
    /* Probe masked scene X minus velocity for bit-25 crossing. The separate
     * map X is then rounded to its 512-pixel boundary, not set from the probe. */
    cmpi.l  #Stage5_ParallaxAlignmentGate, MapCamera_PlaneA_X.w
    blt.ps  Stage5_UpdatePlaneBSceneVelocity
    move.l  SceneCamera_PlaneB_X.w, d0
    andi.l  #Stage5_PlaneBWrapMask, d0
    sub.l  SceneCamera_PlaneB_VelocityX.w, d0
    btst  #Stage5_PlaneBWrapCrossingBit, d0
    bne.ps  Stage5_BeginPlaneBMapScroll
Stage5_UpdatePlaneBSceneVelocity:
    bra.ps  Stage5_SetPlaneBSceneVelocityOnly
Stage5_BeginPlaneBMapScroll:
    addq.w  #Stage5_PhaseStep, SceneSecondarySequenceStep.w
    andi.l  #Stage5_PlaneBMapBoundaryMask, MapCamera_PlaneB_X.w
Stage5_SecondaryPhase_ApproachPlaneBHorizontalGate:
    cmpi.l  #Stage5_PlaneBHorizontalGate, MapCamera_PlaneB_X.w
    blt.ps  Stage5_SetPlaneBSceneAndMapVelocity
    addq.w  #Stage5_PhaseStep, SceneSecondarySequenceStep.w
    move.l  #Stage5_PlaneBHorizontalGate, MapCamera_PlaneB_X.w
    clr.w  Stage5_FinalAreaParallaxTrigger.w
Stage5_SecondaryPhase_AwaitVerticalParallaxTrigger:
    tst.w  Stage5_FinalAreaParallaxTrigger.w
    beq.ps  Stage5_SetPlaneBSceneVelocityOnly
    addq.w  #Stage5_PhaseStep, SceneSecondarySequenceStep.w
    move.l  #0x80000, MapCamera_PlaneB_VelocityY.w
    bsr.w  Stage5_MatchLowerPlaneBHScrollRowsToPlaneA
Stage5_SecondaryPhase_ApproachPlaneBVerticalGate:
    cmpi.l  #Stage5_PlaneBVerticalGate, MapCamera_PlaneB_Y.w
    bge.ps  Stage5_CompletePlaneBVerticalSection
    rts
Stage5_CompletePlaneBVerticalSection:
    addq.w  #Stage5_PhaseStep, SceneSecondarySequenceStep.w
    bsr.w  SceneCamera_ClearPlaneBVelocities
    move.w  #0x1, Stage5_FinalAreaBackgroundReady.w
Stage5_SecondaryPhase_Completed:
    rts
Stage5_SecondaryPhase_HoldReservedSlot:
    rts
/*
 * Set scene/map B VX to wrapped A.VX+(signed A.VX>>1), retaining arithmetic
 * rounding. Clear both full Y velocities, then publish Plane-B tile rows.
 */
Stage5_SetPlaneBSceneAndMapVelocity:
    move.l  SceneCamera_PlaneA_VelocityX.w, d0
    move.l  d0, d1
    asr.l  #0x1, d1
    add.l  d1, d0
    move.l  d0, SceneCamera_PlaneB_VelocityX.w
    move.l  d0, MapCamera_PlaneB_VelocityX.w
    clr.l  MapCamera_PlaneB_VelocityY.w
    clr.l  SceneCamera_PlaneB_VelocityY.w
    bra.ps  Stage5_WritePlaneBHScrollRows
/*
 * Same signed 1.5x scene VX; clear map VX and both Y velocities. Positions
 * are integrated elsewhere, never changed by these velocity setters.
 */
Stage5_SetPlaneBSceneVelocityOnly:
    move.l  SceneCamera_PlaneA_VelocityX.w, d0
    move.l  d0, d1
    asr.l  #0x1, d1
    add.l  d1, d0
    move.l  d0, SceneCamera_PlaneB_VelocityX.w
    clr.l  MapCamera_PlaneB_VelocityX.w
    clr.l  SceneCamera_PlaneB_VelocityY.w
    clr.l  MapCamera_PlaneB_VelocityY.w
/*
 * Fixed Plane-B tile rows: 0..15 zero, 16..20 negative integer of signed
 * full X>>4, 21..27 negative integer X. Shift precedes integer extraction.
 * @trash D0 D1
 * @preserve D2-D7 A0-A6
 * @effect 28 fixed words; no queue/ports, Plane-A lanes/padding retained
 * @note Final NZ from negative integer X, V=C=0; X from its NEG.W. Upper SR
 *       retained, balanced stack. Does not follow HScrollDmaSource.
 */
/* Plane-B rows 0..15 stay zero throughout Stage 5 (cleared by screen init,
 * manual Plane B scroll owns HScrollDefaultBuffer); only update rows 16..27
 * when their scroll values change. */
Stage5_WritePlaneBHScrollRows:
    move.l  SceneCamera_PlaneB_X.w, d0
    move.l  d0, d1
    asr.l  #0x4, d0
    swap  d0
    swap  d1
    neg.w  d0
    neg.w  d1
    .if GH_PERF
    cmp.w  Stage5_HScrollPlaneB+0x200.w, d0
    beq.s  Stage5_WritePlaneBLowerRows
    .else
    clr.w  Stage5_HScrollPlaneB+0x000.w
    clr.w  Stage5_HScrollPlaneB+0x020.w
    clr.w  Stage5_HScrollPlaneB+0x040.w
    clr.w  Stage5_HScrollPlaneB+0x060.w
    clr.w  Stage5_HScrollPlaneB+0x080.w
    clr.w  Stage5_HScrollPlaneB+0x0A0.w
    clr.w  Stage5_HScrollPlaneB+0x0C0.w
    clr.w  Stage5_HScrollPlaneB+0x0E0.w
    clr.w  Stage5_HScrollPlaneB+0x100.w
    clr.w  Stage5_HScrollPlaneB+0x120.w
    clr.w  Stage5_HScrollPlaneB+0x140.w
    clr.w  Stage5_HScrollPlaneB+0x160.w
    clr.w  Stage5_HScrollPlaneB+0x180.w
    clr.w  Stage5_HScrollPlaneB+0x1A0.w
    clr.w  Stage5_HScrollPlaneB+0x1C0.w
    clr.w  Stage5_HScrollPlaneB+0x1E0.w
    .endif
    move.w  d0, Stage5_HScrollPlaneB+0x200.w
    move.w  d0, Stage5_HScrollPlaneB+0x220.w
    move.w  d0, Stage5_HScrollPlaneB+0x240.w
    move.w  d0, Stage5_HScrollPlaneB+0x260.w
    move.w  d0, Stage5_HScrollPlaneB+0x280.w
    .if GH_PERF
Stage5_WritePlaneBLowerRows:
    cmp.w  Stage5_HScrollPlaneB+0x2A0.w, d1
    beq.s  Stage5_WritePlaneBHScrollReturn
    .endif
    move.w  d1, Stage5_HScrollPlaneB+0x2A0.w
    move.w  d1, Stage5_HScrollPlaneB+0x2C0.w
    move.w  d1, Stage5_HScrollPlaneB+0x2E0.w
    move.w  d1, Stage5_HScrollPlaneB+0x300.w
    move.w  d1, Stage5_HScrollPlaneB+0x320.w
    move.w  d1, Stage5_HScrollPlaneB+0x340.w
    move.w  d1, Stage5_HScrollPlaneB+0x360.w
    .if GH_PERF
Stage5_WritePlaneBHScrollReturn:
    .endif
    rts
/* @preserve D0-D7 A0-A6
 * @effect B tile rows 0..19 zero, 20..27 copy A words; A/padding/pointer survive
 * @note No queue/ports. Final NZ from last copied WORD, V=C=0, X/upper SR
 *       retained, balanced stack. This does not clear the whole scroll buffer. */
Stage5_MatchLowerPlaneBHScrollRowsToPlaneA:
    clr.w  Stage5_HScrollPlaneB+0x000.w
    clr.w  Stage5_HScrollPlaneB+0x020.w
    clr.w  Stage5_HScrollPlaneB+0x040.w
    clr.w  Stage5_HScrollPlaneB+0x060.w
    clr.w  Stage5_HScrollPlaneB+0x080.w
    clr.w  Stage5_HScrollPlaneB+0x0A0.w
    clr.w  Stage5_HScrollPlaneB+0x0C0.w
    clr.w  Stage5_HScrollPlaneB+0x0E0.w
    clr.w  Stage5_HScrollPlaneB+0x100.w
    clr.w  Stage5_HScrollPlaneB+0x120.w
    clr.w  Stage5_HScrollPlaneB+0x140.w
    clr.w  Stage5_HScrollPlaneB+0x160.w
    clr.w  Stage5_HScrollPlaneB+0x180.w
    clr.w  Stage5_HScrollPlaneB+0x1A0.w
    clr.w  Stage5_HScrollPlaneB+0x1C0.w
    clr.w  Stage5_HScrollPlaneB+0x1E0.w
    clr.w  Stage5_HScrollPlaneB+0x200.w
    clr.w  Stage5_HScrollPlaneB+0x220.w
    clr.w  Stage5_HScrollPlaneB+0x240.w
    clr.w  Stage5_HScrollPlaneB+0x260.w
    move.w  Stage5_HScrollPlaneA+0x280.w, Stage5_HScrollPlaneB+0x280.w
    move.w  Stage5_HScrollPlaneA+0x2A0.w, Stage5_HScrollPlaneB+0x2A0.w
    move.w  Stage5_HScrollPlaneA+0x2C0.w, Stage5_HScrollPlaneB+0x2C0.w
    move.w  Stage5_HScrollPlaneA+0x2E0.w, Stage5_HScrollPlaneB+0x2E0.w
    move.w  Stage5_HScrollPlaneA+0x300.w, Stage5_HScrollPlaneB+0x300.w
    move.w  Stage5_HScrollPlaneA+0x320.w, Stage5_HScrollPlaneB+0x320.w
    move.w  Stage5_HScrollPlaneA+0x340.w, Stage5_HScrollPlaneB+0x340.w
    move.w  Stage5_HScrollPlaneA+0x360.w, Stage5_HScrollPlaneB+0x360.w
    rts
