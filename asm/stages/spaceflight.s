/* MODULE OWNERSHIP */
/* @module spaceflight $00785C $0081D0 */
/* @region m68k_code spaceflight_loader $00785C $007A50 */
/* @region pointer_table spaceflight_primary_step_table $007A50 $007A72 */
/* @region m68k_code spaceflight_primary_phases $007A72 $007F8E */
/* @region structured_data spaceflight_vertical_step_ramp $007F8E $007FAE */
/* @region m68k_code spaceflight_vertical_tracking $007FAE $0080F8 */
/* @region pointer_table spaceflight_secondary_scene_phase_table $0080F8 $008106 */
/* @region m68k_code spaceflight_secondary_phases $008106 $0081D0 */
/* @external ActivePlayerRecords_SetRenderPriorityBucket $0041E0 */
/* @external ActivePlayerRecords_SetSpritePriority $0041BE */
/* @external ActivePlayerRecords_SetIntegerPosition $008E62 */
/* @external AuxiliaryRecordPools_Clear $002D50 */
/* @external Spaceflight_DefaultEntryResourceCommands $008F86 */
/* @external SharedStage_CommonResourceCommands $008FC0 */
/* @external Spaceflight_AlternateEntryResourceCommands $009456 */
/* @external Spaceflight_GroundSectionResourceCommands $0094A8 */
/* @external CommandStream_Setup $002478 */
/* @external ImmediateCommandInterpreter_Run $0022DE */
/* @external MapCompositor_ExpandVisibleArea $0098AC */
/* @external PaletteLoader_LoadFourLines $001BE4 */
/* @external Palette_LoadStagePrimaryTriple $02A12E */
/* @external LateGameEmptyObjectPlacementList $01B45A */
/* @external PlayerSelect_InitializeActivePlayerRecords $00EE2A */
/* @external PlayerSelect_PlaceActivePlayerRecords $00F070 */
/* @external SceneCamera_ClearPlaneAVelocities $0041AC */
/* @external SceneCamera_ClearPlaneBVelocities $00442E */
/* @external SceneCamera_GetActivePlayerCenter $008DEE */
/* @external SceneCamera_InitializeCoordinateQuartet $008EE8 */
/* @external SceneCamera_SetPlaneAVelocities $004188 */
/* @external SceneCamera_UpdateAutoFollow $004094 */
/* @external SceneLineScroll_AdvanceBanded $008282 */
/* @external SceneLineScroll_AdvanceFlat $008238 */
/* @external SceneLineScroll_Initialize $0081D0 */
/* @external SceneMap_ExpandBackgroundVisibleRows $009AD0 */
/* @external SceneMap_InitializeBackground $00A6A2 */
/* @external SceneMap_InitializeForeground $00A692 */
/* @external SceneMap_UploadBackgroundPlane $009B94 */
/* @external SceneMap_UploadForegroundPlane $009974 */
/* @external SoundCommandQueue_Enqueue $003196 */
/* @external Spaceflight_AlternatePaletteTable $0096BC */
/* @external Spaceflight_InstallForegroundSetBCommands $009586 */
/* @external Spaceflight_LateSequencePaletteTable $0096CC */
/* @external Spaceflight_PrimaryPaletteTable $0096DC */
/* @external Spaceflight_PrimaryResourceCommands $0094EA */
/* @external Spaceflight_RestoreForegroundSetACommands $00956C */
/* @external StageProgress_ConfigurePlayerHealth $00EF94 */
/* @external TitleMenu_LoadAuxTilesIfEnabled $01B7EA */
/* END MODULE OWNERSHIP */
/*
 * Spaceflight scene: linked-player flight, ground section, late formation.
 * Primary and secondary phase offsets advance by four; dispatch converts
 * each offset to a word-table slot. Primary runs before secondary each frame,
 * and adjacent phases deliberately fall through after a completed gate.
 *
 * Default entry initializes 200 line offsets/deltas and the linked player
 * pair, then installs the scene-event controller. Alternate entry starts at
 * the ground camera gate with ordinary players and the Plane-B controller.
 * Ground and late loaders replace the fixed controller by selector/phase only;
 * neither is a complete record reset. Shared stage reset owns initial scratch.
 *
 * Foreground Set B / Set A command streams replace the upper tile/metatile
 * bank while retaining the common tiles, chunks and layouts. The ground and
 * late resource/palette routes are separate. The late controller owns the
 * final formation and stage-clear request; both stage dispatchers then hold.
 */

    .section .rom.spaceflight,"ax",@progbits

    .global Spaceflight_Load
    .global Spaceflight_Update
    .global Spaceflight_ClearCollisionLookup

    .extern ActivePlayerRecords_SetRenderPriorityBucket
    .extern ActivePlayerRecords_SetSpritePriority
    .extern ActivePlayerRecords_SetIntegerPosition
    .extern AuxiliaryRecordPools_Clear
    .extern Spaceflight_DefaultEntryResourceCommands
    .extern SharedStage_CommonResourceCommands
    .extern Spaceflight_AlternateEntryResourceCommands
    .extern Spaceflight_GroundSectionResourceCommands
    .extern CommandStream_Setup
    .extern ImmediateCommandInterpreter_Run
    .extern MapCompositor_ExpandVisibleArea
    .extern PaletteLoader_LoadFourLines
    .extern Palette_LoadStagePrimaryTriple
    .extern LateGameEmptyObjectPlacementList
    .extern PlayerSelect_InitializeActivePlayerRecords
    .extern PlayerSelect_PlaceActivePlayerRecords
    .extern SceneCamera_ClearPlaneAVelocities
    .extern SceneCamera_ClearPlaneBVelocities
    .extern SceneCamera_GetActivePlayerCenter
    .extern SceneCamera_InitializeCoordinateQuartet
    .extern SceneCamera_SetPlaneAVelocities
    .extern SceneCamera_UpdateAutoFollow
    .extern SceneLineScroll_AdvanceBanded
    .extern SceneLineScroll_AdvanceFlat
    .extern SceneLineScroll_Initialize
    .extern SceneMap_ExpandBackgroundVisibleRows
    .extern SceneMap_InitializeBackground
    .extern SceneMap_InitializeForeground
    .extern SceneMap_UploadBackgroundPlane
    .extern SceneMap_UploadForegroundPlane
    .extern SoundCommandQueue_Enqueue
    .extern Spaceflight_AlternatePaletteTable
    .extern Spaceflight_InstallForegroundSetBCommands
    .extern Spaceflight_LateSequencePaletteTable
    .extern Spaceflight_PrimaryPaletteTable
    .extern Spaceflight_PrimaryResourceCommands
    .extern Spaceflight_RestoreForegroundSetACommands
    .extern StageProgress_ConfigurePlayerHealth
    .extern TitleMenu_LoadAuxTilesIfEnabled

    .include "../gnu/shared_routines.inc"

#include "../gnu/hardware/vdp.inc"
    .include "../gnu/game_ram.inc"
    .include "../gnu/objects/selectors.inc"
    .include "../gnu/objects/record_fields.inc"
    .include "../gnu/stages/spaceflight.inc"
    .include "../gnu/sound/sound_control.inc"

/*
 * @input Stage entry/reset state; persistent option word (zero/default, else ground)
 * @output Player selectors/positions/health, scene/map resources, palettes,
 *         boundaries, placement cursor and fixed C980 controller
 * @trash D0-D7 A0-A5
 * @preserve A6
 * @effect Immediate resource commands and map setup may write VDP/Z80 ports;
 *         default seeds line-scroll arrays and linked handoff, alternate does not
 * @note Requires valid stage resource/VDP setup and normal shared-reset state.
 *       C980 construction writes type and phase only. Alternate retains local
 *       line-scroll scratch and scroll-mode cache until its controller runs.
 *       Attract mode leaves the deferred sound fields untouched. No CCR result.
 */
Spaceflight_Load:
    move.w  SpaceflightPersistentEntryOption.w, d0
    move.w  d0, StageEntryOption.w
    bne.w  Spaceflight_LoadAlternateEntry
    lea.l  Spaceflight_DefaultEntryResourceCommands(pc), a0
    .if GH_PERF == 0
    nop
    .endif
    jsr  ImmediateCommandInterpreter_Run.l
    lea.l  Spaceflight_PrimaryResourceCommands(pc), a0
    .if GH_PERF == 0
    nop
    .endif
    jsr  ImmediateCommandInterpreter_Run.l
    lea.l  Spaceflight_PrimaryPaletteTable(pc), a0
    .if GH_PERF == 0
    nop
    .endif
    jsr  PaletteLoader_LoadFourLines.l
    move.w  #PlayerRecordTypeSet_LinkedPair, PlayerRecordTypeTableOffset.w
    jsr  PlayerSelect_InitializeActivePlayerRecords.l
    jsr  StageProgress_ConfigurePlayerHealth.l
    move.w  #0x120, d0
    move.w  #0xF0, d1
    move.w  #0x0, d2
    jsr  PlayerSelect_PlaceActivePlayerRecords.l
    move.w  #0x780, d0
    move.w  #0x560, d1
    move.w  #0x200, d2
    move.w  #0x400, d3
    bsr.w  SceneCamera_InitializeCoordinateQuartet
    jsr  SceneMap_InitializeForeground.l
    jsr  SceneMap_InitializeBackground.l
    move.l  #0x100000, PlayerVelocityClampX.w
    move.l  #0x100000, PlayerVelocityClampY.w
    move.w  #0x0, ScenePrimarySequenceStep.w
    move.w  #0x0, SceneSecondarySequenceStep.w
    move.b  #VDP_HScroll_PerLine+VDP_VScroll_WholePlane, VdpRegisterCache_ScrollModeValue.w
    move.b  #PlaneScroll_ManualHorizontal, PlaneB_ScrollControlFlags.w
    move.w  #0x180, PlayerLowerFallBoundaryY.w
    move.w  #0x8F, PlayerBoundaryLeftX.w
    move.w  #0x1B0, PlayerBoundaryRightX.w
    move.w  #0x98, PlayerBoundaryTopY.w
    move.w  #0x160, PlayerBoundaryBottomY.w
    bsr.w  SceneCamera_ClearPlaneAVelocities
    move.w  #0x100, Spaceflight_LineScrollCounter.w
    bsr.w  SceneLineScroll_Initialize
    move.w  #0x4, SpaceflightLinkedPlayerHandoff.w
    move.l  #LateGameEmptyObjectPlacementList, ObjectPlacementListCursor.w
    jsr  Palette_LoadStagePrimaryTriple.l
    move.w  #ObjectSelector_SceneEventTimelineController, FixedRecordC980.w
    clr.w  Spaceflight_TimelinePhase.w
    cmpi.w  #GameState_AttractGameplay, GameStateTableOffset.w
    beq.ps  Spaceflight_LoadDone
    move.b  #Song_Spaceflight, DeferredSoundCommand.w
    move.w  #0x12, DeferredSoundDelay.w
Spaceflight_LoadDone:
    rts
Spaceflight_LoadAlternateEntry:
    lea.l  SharedStage_CommonResourceCommands(pc), a0
    .if GH_PERF == 0
    nop
    .endif
    jsr  ImmediateCommandInterpreter_Run.l
    jsr  TitleMenu_LoadAuxTilesIfEnabled.l
    lea.l  Spaceflight_AlternateEntryResourceCommands(pc), a0
    .if GH_PERF == 0
    nop
    .endif
    jsr  ImmediateCommandInterpreter_Run.l
    lea.l  Spaceflight_AlternatePaletteTable(pc), a0
    .if GH_PERF == 0
    nop
    .endif
    jsr  PaletteLoader_LoadFourLines.l
    move.w  #PlayerRecordTypeSet_Standard, PlayerRecordTypeTableOffset.w
    jsr  PlayerSelect_InitializeActivePlayerRecords.l
    jsr  StageProgress_ConfigurePlayerHealth.l
    move.w  #0xC0, d0
    move.w  #0xE0, d1
    move.w  #0x0, d2
    jsr  PlayerSelect_PlaceActivePlayerRecords.l
    move.w  #0x200, d0
    move.w  #0x100, d1
    move.w  #0x200, d2
    move.w  #0x100, d3
    bsr.w  SceneCamera_InitializeCoordinateQuartet
    jsr  SceneMap_InitializeForeground.l
    jsr  SceneMap_InitializeBackground.l
    move.w  #Spaceflight_PrimaryPhase_AlignGroundCamera, ScenePrimarySequenceStep.w
    move.w  #Spaceflight_SecondaryPhase_AwaitLateBackground, SceneSecondarySequenceStep.w
    bsr.w  SceneCamera_ClearPlaneAVelocities
    bsr.w  SceneCamera_ClearPlaneBVelocities
    move.w  #0x180, PlayerLowerFallBoundaryY.w
    move.w  #0x8F, PlayerBoundaryLeftX.w
    move.w  #0x1B0, PlayerBoundaryRightX.w
    move.w  #0x40, PlayerBoundaryTopY.w
    move.w  #0x1C0, PlayerBoundaryBottomY.w
    move.l  #0x70000, PlayerVelocityClampX.w
    move.l  #0x70000, PlayerVelocityClampY.w
    move.l  #LateGameEmptyObjectPlacementList, ObjectPlacementListCursor.w
    jsr  Palette_LoadStagePrimaryTriple.l
    /* Fixed C980 Plane-B owner: phase only; lower-band drift/other fields
     * survive this partial construction and local controller init. */
    move.w  #ObjectSelector_SpaceflightPlaneBScrollController, FixedRecordC980.w
    clr.w  (FixedRecordC980+PlaneBScrollController_LineScrollPhase).w
    cmpi.w  #GameState_AttractGameplay, GameStateTableOffset.w
    beq.ps  Spaceflight_LoadAlternateDone
    move.b  #0x93, DeferredSoundCommand.w
    move.w  #0x28, DeferredSoundDelay.w
Spaceflight_LoadAlternateDone:
    rts
/*
 * @input Valid primary offsets $00..$40 and secondary $00..$18, multiples of four;
 *        initialized camera/map/line-scroll state, command/event/palette gates
 * @input D1 conservative center-helper input on its no-active-player path
 * @output Primary scene progression followed by secondary line-scroll/Plane-B work
 * @trash D0-D7 A0-A5
 * @preserve A6
 * @effect Camera/player/scene scratch, resource/palette/sound and fixed-controller
 *         writes; flat/banded ramps can enqueue sky-streak tile DMA; ground/late
 *         transitions can expand and directly upload maps
 * @note Entry phases are unchecked; each completed gate can execute later rows
 *       immediately. Stage loaders need the same hardware domain as Load.
 *       Flat/banded counts require their authored $00..$100 / $00..$80 domains,
 *       plus DMA queue capacity. With neither player bit set, center leaves
 *       D0/D1 unchanged; dispatch D0=$1C fails the late X gate before reading Y.
 *       Integer-only late rebasing retains coordinate fractions. No CCR result.
 */
Spaceflight_Update:
    bsr.ps  Spaceflight_DispatchPrimaryStep
    bra.w  Spaceflight_DispatchSecondaryScenePhase
Spaceflight_DispatchPrimaryStep:
    move.w  ScenePrimarySequenceStep.w, d0
    asr.w  #0x1, d0
    lea.l  Spaceflight_PrimaryPhaseTable(pc, d0.w), a0
    adda.w  (a0), a0
    jmp  (a0)

Spaceflight_PrimaryPhaseTable:
    .2byte  Spaceflight_WaitForFlightStart-. /* step $00 */
    .2byte  Spaceflight_InstallForegroundSetBBeforeUpperTurn-. /* step $04 */
    .2byte  Spaceflight_WaitForUpperForegroundUpload-. /* step $08 */
    .2byte  Spaceflight_ReachUpperPathTurn-. /* step $0C */
    .2byte  Spaceflight_ClimbUpperPath-. /* step $10 */
    .2byte  Spaceflight_RestoreForegroundSetABeforeReturn-. /* step $14 */
    .2byte  Spaceflight_WaitForReturnForegroundUpload-. /* step $18 */
    .2byte  Spaceflight_ReachLowerPathTurn-. /* step $1C */
    .2byte  Spaceflight_DescendLowerPath-. /* step $20 */
    .2byte  Spaceflight_InstallForegroundSetBBeforeFinalLeg-. /* step $24 */
    .2byte  Spaceflight_WaitForFinalForegroundUpload-. /* step $28 */
    .2byte  Spaceflight_ReachGroundSectionApproach-. /* step $2C */
    .2byte  Spaceflight_BeginGroundSectionTransition-. /* step $30 */
    .2byte  Spaceflight_AlignGroundSectionCamera-. /* step $34 */
    .2byte  Spaceflight_WaitForLateSequenceTrigger-. /* step $38 */
    .2byte  Spaceflight_PrimarySequenceHoldAfterLateLoad-. /* step $3C */
    .2byte  Spaceflight_PrimarySequenceTerminalHold-. /* step $40 */

Spaceflight_WaitForFlightStart:
    tst.b  Spaceflight_FlightStartLatch.w
    bne.ps  Spaceflight_BeginFlightPath
    /* Cancel the prior camera integration using a quarter of line 8 delta. */
    move.l  (SceneLineScrollDeltas+8*4).w, d0
    neg.l  d0
    asr.l  #0x2, d0
    move.l  d0, SceneCamera_PlaneA_VelocityX.w
    sub.l  d0, SceneCamera_PlaneA_X.w
    rts
Spaceflight_BeginFlightPath:
    addq.w  #Spaceflight_PhaseStride, ScenePrimarySequenceStep.w
    bsr.w  ActivePlayerRecords_SetSpritePriority
    subi.l  #0x400000, MapCamera_PlaneA_X.w
    move.l  #0x4000, d0
    moveq  #0, d1
    bsr.w  SceneCamera_SetPlaneAVelocities
    move.l  MapCamera_PlaneA_Y.w, Spaceflight_VerticalTargetY.w
    clr.l  Spaceflight_VerticalTargetVelocityY.w
Spaceflight_InstallForegroundSetBBeforeUpperTurn:
    cmpi.l  #0xA800000, SceneCamera_PlaneA_X.w
    blt.w  Spaceflight_TrackVerticalTarget
    addq.w  #Spaceflight_PhaseStride, ScenePrimarySequenceStep.w
    move.l  #0xA800000, SceneCamera_PlaneA_X.w
    move.l  #0xA400000, MapCamera_PlaneA_X.w
    lea.l  Spaceflight_InstallForegroundSetBCommands(pc), a0
    .if GH_PERF == 0
    nop
    .endif
    jsr  CommandStream_Setup.l
    move.b  #1<<SceneEvent_RequestBit, SceneEventFlags.w
    bsr.w  SceneCamera_ClearPlaneAVelocities
Spaceflight_WaitForUpperForegroundUpload:
    tst.w  CommandInterpreterControl.w
    bne.w  Spaceflight_TrackVerticalTarget
    tst.b  SceneEventFlags.w
    bmi.w  Spaceflight_TrackVerticalTarget
    addq.w  #Spaceflight_PhaseStride, ScenePrimarySequenceStep.w
    move.l  #0x4000, d0
    moveq  #0, d1
    bsr.w  SceneCamera_SetPlaneAVelocities
Spaceflight_ReachUpperPathTurn:
    cmpi.l  #0xCC00000, SceneCamera_PlaneA_X.w
    blt.w  Spaceflight_TrackVerticalTarget
    move.l  #0xCC00000, SceneCamera_PlaneA_X.w
    move.l  #0xCC00000, MapCamera_PlaneA_X.w
    bsr.w  SceneCamera_ClearPlaneAVelocities
    cmpi.w  #0x560, SceneCamera_PlaneA_Y.w
    bne.w  Spaceflight_TrackVerticalTarget
    addq.w  #Spaceflight_PhaseStride, ScenePrimarySequenceStep.w
    move.l  #0x5600000, SceneCamera_PlaneA_Y.w
    move.l  #0x5800000, MapCamera_PlaneA_Y.w
    moveq  #0, d0
    move.l  #0x8000, d1
    bsr.w  SceneCamera_SetPlaneAVelocities
    move.l  SceneCamera_PlaneA_Y.w, Spaceflight_VerticalTargetY.w
    move.l  #0x8000, Spaceflight_VerticalTargetVelocityY.w
Spaceflight_ClimbUpperPath:
    cmpi.l  #0x7000000, SceneCamera_PlaneA_Y.w
    bge.ps  Spaceflight_BeginUpperReturnLeg
    bsr.w  Spaceflight_TrackVerticalTarget
    move.l  SceneCamera_PlaneA_VelocityY.w, MapCamera_PlaneA_VelocityY.w
    addi.l  #0x8000, Spaceflight_VerticalTargetY.w
    rts
Spaceflight_BeginUpperReturnLeg:
    addq.w  #Spaceflight_PhaseStride, ScenePrimarySequenceStep.w
    move.l  #0x7000000, SceneCamera_PlaneA_Y.w
    move.l  #0x7000000, MapCamera_PlaneA_Y.w
    move.l  SceneCamera_PlaneA_X.w, MapCamera_PlaneA_X.w
    addi.l  #0x600000, MapCamera_PlaneA_X.w
    move.l  #-0x4000, d0
    moveq  #0, d1
    bsr.w  SceneCamera_SetPlaneAVelocities
    move.l  MapCamera_PlaneA_Y.w, Spaceflight_VerticalTargetY.w
    clr.l  Spaceflight_VerticalTargetVelocityY.w
Spaceflight_RestoreForegroundSetABeforeReturn:
    cmpi.l  #0xAC00000, SceneCamera_PlaneA_X.w
    bgt.w  Spaceflight_TrackVerticalTarget
    addq.w  #Spaceflight_PhaseStride, ScenePrimarySequenceStep.w
    move.l  #0xAC00000, SceneCamera_PlaneA_X.w
    move.l  #0xB200000, MapCamera_PlaneA_X.w
    lea.l  Spaceflight_RestoreForegroundSetACommands(pc), a0
    .if GH_PERF == 0
    nop
    .endif
    jsr  CommandStream_Setup.l
    move.b  #1<<SceneEvent_RequestBit, SceneEventFlags.w
    bsr.w  SceneCamera_ClearPlaneAVelocities
Spaceflight_WaitForReturnForegroundUpload:
    tst.w  CommandInterpreterControl.w
    bne.w  Spaceflight_TrackVerticalTarget
    tst.b  SceneEventFlags.w
    bmi.w  Spaceflight_TrackVerticalTarget
    addq.w  #Spaceflight_PhaseStride, ScenePrimarySequenceStep.w
    move.l  #-0x4000, d0
    moveq  #0, d1
    bsr.w  SceneCamera_SetPlaneAVelocities
Spaceflight_ReachLowerPathTurn:
    cmpi.l  #0x8000000, SceneCamera_PlaneA_X.w
    bgt.w  Spaceflight_TrackVerticalTarget
    move.l  #0x8000000, SceneCamera_PlaneA_X.w
    move.l  #0x8000000, MapCamera_PlaneA_X.w
    bsr.w  SceneCamera_ClearPlaneAVelocities
    cmpi.w  #0x700, SceneCamera_PlaneA_Y.w
    bne.w  Spaceflight_TrackVerticalTarget
    addq.w  #Spaceflight_PhaseStride, ScenePrimarySequenceStep.w
    move.l  #0x7000000, SceneCamera_PlaneA_Y.w
    move.l  #0x7000000, MapCamera_PlaneA_Y.w
    moveq  #0, d0
    move.l  #-0x8000, d1
    bsr.w  SceneCamera_SetPlaneAVelocities
    move.l  MapCamera_PlaneA_Y.w, Spaceflight_VerticalTargetY.w
    move.l  #-0x8000, Spaceflight_VerticalTargetVelocityY.w
Spaceflight_DescendLowerPath:
    cmpi.l  #0x6100000, MapCamera_PlaneA_Y.w
    ble.ps  Spaceflight_BeginLowerFinalLeg
    bsr.w  Spaceflight_TrackVerticalTarget
    move.l  SceneCamera_PlaneA_VelocityY.w, MapCamera_PlaneA_VelocityY.w
    subi.l  #0x8000, Spaceflight_VerticalTargetY.w
    rts
Spaceflight_BeginLowerFinalLeg:
    addq.w  #Spaceflight_PhaseStride, ScenePrimarySequenceStep.w
    move.l  #0x6100000, MapCamera_PlaneA_Y.w
    move.l  #0x6100000, SceneCamera_PlaneA_Y.w
    move.l  SceneCamera_PlaneA_X.w, MapCamera_PlaneA_X.w
    subi.l  #0x400000, MapCamera_PlaneA_X.w
    move.l  #0xC000, d0
    moveq  #0, d1
    bsr.w  SceneCamera_SetPlaneAVelocities
    move.l  MapCamera_PlaneA_Y.w, Spaceflight_VerticalTargetY.w
    clr.l  Spaceflight_VerticalTargetVelocityY.w
Spaceflight_InstallForegroundSetBBeforeFinalLeg:
    cmpi.l  #0xA800000, SceneCamera_PlaneA_X.w
    blt.w  Spaceflight_TrackVerticalTarget
    addq.w  #Spaceflight_PhaseStride, ScenePrimarySequenceStep.w
    move.l  #0xA800000, SceneCamera_PlaneA_X.w
    move.l  #0xA400000, MapCamera_PlaneA_X.w
    lea.l  Spaceflight_InstallForegroundSetBCommands(pc), a0
    .if GH_PERF == 0
    nop
    .endif
    jsr  CommandStream_Setup.l
    move.b  #1<<SceneEvent_RequestBit, SceneEventFlags.w
    bsr.w  SceneCamera_ClearPlaneAVelocities
Spaceflight_WaitForFinalForegroundUpload:
    tst.w  CommandInterpreterControl.w
    bne.w  Spaceflight_TrackVerticalTarget
    tst.b  SceneEventFlags.w
    bmi.w  Spaceflight_TrackVerticalTarget
    addq.w  #Spaceflight_PhaseStride, ScenePrimarySequenceStep.w
    move.l  #0x4000, d0
    moveq  #0, d1
    bsr.w  SceneCamera_SetPlaneAVelocities
Spaceflight_ReachGroundSectionApproach:
    cmpi.l  #0xE800000, SceneCamera_PlaneA_X.w
    blt.w  Spaceflight_TrackVerticalTarget
    addq.w  #Spaceflight_PhaseStride, ScenePrimarySequenceStep.w
    move.l  #0xA800000, SceneCamera_PlaneA_X.w
    move.l  #0xA400000, MapCamera_PlaneA_X.w
    move.b  #1<<SceneEvent_RequestBit, SceneEventFlags.w
    bsr.w  SceneCamera_ClearPlaneAVelocities
Spaceflight_BeginGroundSectionTransition:
    tst.b  SceneEventFlags.w
    bmi.w  Spaceflight_TrackVerticalTarget
    tst.w  PaletteTransitionStep.w
    bne.w  Spaceflight_TrackVerticalTarget
    tst.w  PaletteTransitionLevel.w
    bne.ps  Spaceflight_LoadGroundSection
    move.b  #Sound_FadeOut, d0
    jsr  SoundCommandQueue_Enqueue.l
    move.w  #0x200, PaletteTransitionStep.w
    clr.w  PaletteTransitionLevel.w
    bra.w  Spaceflight_TrackVerticalTarget
    /* Unrooted return after an unconditional branch; retained original code. */
    rts
Spaceflight_LoadGroundSection:
    addq.w  #Spaceflight_PhaseStride, ScenePrimarySequenceStep.w
    move.w  #StageEntryOption_Alternate, StageEntryOption.w
    move.w  StageEntryOption.w, SpaceflightPersistentEntryOption.w
    move.b  #0x1, Spaceflight_PlaneBTransitionLatch.w
    jsr  AuxiliaryRecordPools_Clear.l
    lea.l  Spaceflight_GroundSectionResourceCommands(pc), a0
    .if GH_PERF == 0
    nop
    .endif
    jsr  ImmediateCommandInterpreter_Run.l
    lea.l  Spaceflight_AlternatePaletteTable(pc), a0
    .if GH_PERF == 0
    nop
    .endif
    jsr  PaletteLoader_LoadFourLines.l
    move.w  #PlayerRecordTypeSet_Standard, PlayerRecordTypeTableOffset.w
    jsr  PlayerSelect_InitializeActivePlayerRecords.l
    move.w  #0xC0, d0
    move.w  #0xE0, d1
    move.w  #0x0, d2
    jsr  PlayerSelect_PlaceActivePlayerRecords.l
    move.w  #0x200, d0
    move.w  #0x100, d1
    move.w  #0x200, d2
    move.w  #0x100, d3
    bsr.w  SceneCamera_InitializeCoordinateQuartet
    jsr  SceneMap_InitializeForeground.l
    jsr  SceneMap_InitializeBackground.l
    bsr.w  SceneCamera_ClearPlaneAVelocities
    bsr.w  SceneCamera_ClearPlaneBVelocities
    clr.b  SceneEventFlags.w
    clr.b  VdpRegisterCache_ScrollModeValue.w
    clr.b  PlaneA_ScrollControlFlags.w
    /* The ground section uses the standard on-foot clamp profile. */
    move.w  #0x180, PlayerLowerFallBoundaryY.w
    move.w  #0x8F, PlayerBoundaryLeftX.w
    move.w  #0x1B0, PlayerBoundaryRightX.w
    move.w  #0x40, PlayerBoundaryTopY.w
    move.w  #0x1C0, PlayerBoundaryBottomY.w
    move.l  #0x70000, PlayerVelocityClampX.w
    move.l  #0x70000, PlayerVelocityClampY.w
    /* Restart the same line-scroll controller after the ground transition. */
    move.w  #ObjectSelector_SpaceflightPlaneBScrollController, FixedRecordC980.w
    clr.w  (FixedRecordC980+PlaneBScrollController_LineScrollPhase).w
    move.b  #0x93, DeferredSoundCommand.w
    move.w  #0x28, DeferredSoundDelay.w
    bset  #VDP_Mode2_DisplayEnabledBit, VdpRegisterCache_Mode2Value.w
    move.b  #0x80, DisplayUpdatesEnabled.w
    move.w  #0xFE00, PaletteTransitionStep.w
    move.w  #PaletteTransition_FullyFadedLevel, PaletteTransitionLevel.w
/*
 * The ground-section handoff waits until the map camera reaches X=$7000000,
 * snaps scene/map X together, and clears Plane A velocity.  Step $38 then waits
 * for the transition and player-center gate before the late-sequence loader
 * resets the camera/map origin and rebuilds the visible map window.
 */
Spaceflight_AlignGroundSectionCamera:
    cmpi.l  #0x7000000, MapCamera_PlaneA_X.w
    blt.w  SceneCamera_UpdateAutoFollow
    addq.w  #Spaceflight_PhaseStride, ScenePrimarySequenceStep.w
    move.l  #0x7000000, MapCamera_PlaneA_X.w
    move.l  #0x7000000, SceneCamera_PlaneA_X.w
    bsr.w  SceneCamera_ClearPlaneAVelocities
Spaceflight_WaitForLateSequenceTrigger:
    tst.w  PaletteTransitionStep.w
    bne.ps  Spaceflight_WaitForGroundSectionTransition
    tst.w  PaletteTransitionLevel.w
    bne.ps  Spaceflight_LoadLateSequence
    jsr  SceneCamera_GetActivePlayerCenter(pc)
    .if GH_PERF == 0
    nop
    .endif
    cmpi.w  #0x1A0, d0
    blt.ps  Spaceflight_WaitForGroundSectionTransition
    cmpi.w  #0xE0, d1
    blt.ps  Spaceflight_WaitForGroundSectionTransition
    move.b  #Sound_FadeOut, d0
    jsr  SoundCommandQueue_Enqueue.l
    move.w  #0x100, PaletteTransitionStep.w
    clr.w  PaletteTransitionLevel.w
Spaceflight_WaitForGroundSectionTransition:
    rts
/*
 * Late-sequence loading is the primary-path completion of that handoff: it
 * installs the late palette, rebuilds both visible-player/map coordinates,
 * uploads Plane A, raises the shared event latch, and restores display output
 * before leaving the primary dispatcher at step $3C.
 */
Spaceflight_LoadLateSequence:
    addq.w  #Spaceflight_PhaseStride, ScenePrimarySequenceStep.w
    move.w  #0x40, d0
Spaceflight_LateSequenceDelayOuterLoop:
    move.w  #0x4000, d1
Spaceflight_LateSequenceDelayInnerLoop:
    dbra  d1, Spaceflight_LateSequenceDelayInnerLoop
    dbra  d0, Spaceflight_LateSequenceDelayOuterLoop
    lea.l  Spaceflight_LateSequencePaletteTable(pc), a0
    .if GH_PERF == 0
    nop
    .endif
    jsr  PaletteLoader_LoadFourLines.l
    move.w  #0xC00, SceneCamera_PlaneA_X.w
    move.w  #0xC80, MapCamera_PlaneA_X.w
    move.w  #0x100, SceneCamera_PlaneA_Y.w
    move.w  #0x100, MapCamera_PlaneA_Y.w
    bsr.w  SceneCamera_ClearPlaneAVelocities
    move.w  #0xA0, d0
    move.w  #0x140, d1
    bsr.w  ActivePlayerRecords_SetIntegerPosition
    jsr  MapCompositor_ExpandVisibleArea.l
    jsr  SceneMap_UploadForegroundPlane.l
    move.b  #Sound_StopAll, d0
    jsr  SoundCommandQueue_Enqueue.l
    move.b  #Song_SpaceflightLateSequence, DeferredSoundCommand.w
    move.w  #0x80, DeferredSoundDelay.w
    move.w  #ObjectSelector_SpaceflightLateSequenceController, FixedRecordC980.w
    clr.w  (FixedRecordC980+recState).w
    bsr.w  ActivePlayerRecords_SetSpritePriority
    move.b  #0x4, d0
    bsr.w  ActivePlayerRecords_SetRenderPriorityBucket
    move.b  #0x1, Spaceflight_PlaneBTransitionLatch.w
    bset  #VDP_Mode2_DisplayEnabledBit, VdpRegisterCache_Mode2Value.w
    move.b  #0x80, DisplayUpdatesEnabled.w
    move.w  #0xFF00, PaletteTransitionStep.w
    move.w  #PaletteTransition_FullyFadedLevel, PaletteTransitionLevel.w
Spaceflight_PrimarySequenceHoldAfterLateLoad:
    rts
Spaceflight_PrimarySequenceTerminalHold:
    rts
/* Hysteretic tracker: direction 0 adds the ramp, nonzero subtracts it.
 * Signed word delta switches at +16; ADD.W then BPL uses wrapped N only.
 * Low coordinate fractions do not select the ramp; target velocity is full Q16.16.
 */
Spaceflight_TrackVerticalTarget:
    move.w  Spaceflight_VerticalTrackingDirection.w, d0
    bne.ps  Spaceflight_TrackTargetBelowCamera
Spaceflight_TrackTargetAboveCamera:
    clr.w  Spaceflight_VerticalTrackingDirection.w
    move.w  SceneCamera_PlaneA_Y.w, d0
    sub.w  Spaceflight_VerticalTargetY.w, d0
    cmpi.w  #0x10, d0
    bge.ps  Spaceflight_SelectDownwardTracking
    addi.w  #0x10, d0
    bpl.ps  Spaceflight_SelectUpwardStep
    clr.w  d0
Spaceflight_SelectUpwardStep:
    andi.w  #0x1C, d0
    move.l  Spaceflight_VerticalStepRamp(pc, d0.w), d0
    move.l  Spaceflight_VerticalTargetVelocityY.w, d1
    add.l  d0, d1
    move.l  d1, SceneCamera_PlaneA_VelocityY.w
    rts

/*
 * Eight Q16.16 vertical steps; the tracker indexes this by
 * (delta & $1C), so the ramp rises to $8000 and falls back.
 */
Spaceflight_VerticalStepRamp:
    .4byte  0x00002000,0x00004000,0x00006000,0x00008000
    .4byte  0x00008000,0x00006000,0x00004000,0x00002000

Spaceflight_SelectDownwardTracking:
    move.w  #0x4, Spaceflight_VerticalTrackingDirection.w
Spaceflight_TrackTargetBelowCamera:
    move.w  Spaceflight_VerticalTargetY.w, d0
    sub.w  SceneCamera_PlaneA_Y.w, d0
    cmpi.w  #0x10, d0
    bge.s  Spaceflight_TrackTargetAboveCamera
    addi.w  #0x10, d0
    bpl.ps  Spaceflight_SelectDownwardStep
    clr.w  d0
Spaceflight_SelectDownwardStep:
    andi.w  #0x1C, d0
    move.l  Spaceflight_VerticalStepRamp(pc, d0.w), d0
    move.l  Spaceflight_VerticalTargetVelocityY.w, d1
    sub.l  d0, d1
    move.l  d1, SceneCamera_PlaneA_VelocityY.w
    rts
/*
 * No static caller is known. Track the active-player center, clamp the scene
 * camera to at most four pixels left per frame, and keep the map camera no more
 * than 64 pixels behind it.
 */
Spaceflight_TrackPlayersMovingLeft:
    bsr.w  SceneCamera_GetActivePlayerCenter
    subi.w  #0x120, d0
    subi.w  #0xF0, d1
    move.w  d0, MapCamera_PlaneA_VelocityX.w
    move.w  d0, SceneCamera_PlaneA_VelocityX.w
    move.w  d1, MapCamera_PlaneA_VelocityY.w
    move.w  d1, SceneCamera_PlaneA_VelocityY.w
    move.l  #-0x40000, d0
    cmp.l  SceneCamera_PlaneA_VelocityX.w, d0
    blt.ps  Spaceflight_ClampLeftwardSceneSpeed
    move.l  d0, SceneCamera_PlaneA_VelocityX.w
Spaceflight_ClampLeftwardSceneSpeed:
    bsr.ps  Spaceflight_ClampVerticalStep
    move.l  SceneCamera_PlaneA_X.w, d0
    subi.l  #0x400000, d0
    cmp.l  MapCamera_PlaneA_X.w, d0
    bge.ps  Spaceflight_SnapLeftwardMapCamera
    sub.l  MapCamera_PlaneA_X.w, d0
    cmpi.l  #-0x60000, d0
    bge.ps  Spaceflight_StoreLeftwardMapSpeed
    move.l  #-0x60000, d0
Spaceflight_StoreLeftwardMapSpeed:
    move.l  d0, MapCamera_PlaneA_VelocityX.w
    rts
Spaceflight_SnapLeftwardMapCamera:
    move.l  d0, MapCamera_PlaneA_X.w
    rts
Spaceflight_ClampVerticalStep:
    move.l  #0x40000, d0
    cmp.l  SceneCamera_PlaneA_VelocityY.w, d0
    bgt.ps  Spaceflight_ClampNegativeVerticalSpeed
    move.l  d0, SceneCamera_PlaneA_VelocityY.w
    move.l  d0, MapCamera_PlaneA_VelocityY.w
Spaceflight_ClampNegativeVerticalSpeed:
    neg.l  d0
    cmp.l  SceneCamera_PlaneA_VelocityY.w, d0
    blt.ps  Spaceflight_ClampVerticalStepReturn
    move.l  d0, SceneCamera_PlaneA_VelocityY.w
    move.l  d0, MapCamera_PlaneA_VelocityY.w
Spaceflight_ClampVerticalStepReturn:
    rts
/*
 * No static caller is known. Track the active-player center, clamp the scene
 * camera to at most four pixels right per frame, and keep the map camera no more
 * than 96 pixels ahead of it.
 */
Spaceflight_TrackPlayersMovingRight:
    bsr.w  SceneCamera_GetActivePlayerCenter
    subi.w  #0x120, d0
    subi.w  #0xF0, d1
    move.w  d0, MapCamera_PlaneA_VelocityX.w
    move.w  d0, SceneCamera_PlaneA_VelocityX.w
    move.w  d1, MapCamera_PlaneA_VelocityY.w
    move.w  d1, SceneCamera_PlaneA_VelocityY.w
    move.l  #0x40000, d0
    cmp.l  SceneCamera_PlaneA_VelocityX.w, d0
    bgt.ps  Spaceflight_ClampRightwardSceneSpeed
    move.l  d0, SceneCamera_PlaneA_VelocityX.w
Spaceflight_ClampRightwardSceneSpeed:
    bsr.s  Spaceflight_ClampVerticalStep
    move.l  SceneCamera_PlaneA_X.w, d0
    addi.l  #0x600000, d0
    cmp.l  MapCamera_PlaneA_X.w, d0
    ble.ps  Spaceflight_SnapRightwardMapCamera
    sub.l  MapCamera_PlaneA_X.w, d0
    cmpi.l  #0x60000, d0
    ble.ps  Spaceflight_StoreRightwardMapSpeed
    move.l  #0x60000, d0
Spaceflight_StoreRightwardMapSpeed:
    move.l  d0, MapCamera_PlaneA_VelocityX.w
    rts
Spaceflight_SnapRightwardMapCamera:
    move.l  d0, MapCamera_PlaneA_X.w
    rts
/*
 * @output Clears exactly 768 bytes at SceneMap_CollisionAttributes; D0=0,
 *         A0=$FFFF7B00, D1 low word=$FFFF (upper word retained)
 * @trash D0 D1 A0
 * @preserve D2-D7 A1-A6
 * @effect Collision attribute RAM only; no queue or hardware writes
 * @note Shared Stage 5 caller uses the same buffer. CCR N/V/C=0, Z=1;
 *       X retained. This does not clear all scene/map resources.
 */
Spaceflight_ClearCollisionLookup:
    lea.l  SceneMap_CollisionAttributes.l, a0
    moveq  #0, d0
    move.w  #0x2F, d1
Spaceflight_ClearCollisionLookupLoop:
    move.l  d0, (a0)+
    move.l  d0, (a0)+
    move.l  d0, (a0)+
    move.l  d0, (a0)+
    dbra  d1, Spaceflight_ClearCollisionLookupLoop
    rts
Spaceflight_DispatchSecondaryScenePhase:
    move.w  SceneSecondarySequenceStep.w, d0
    asr.w  #0x1, d0
    lea.l  Spaceflight_SecondaryScenePhaseTable(pc, d0.w), a0
    adda.w  (a0), a0
    jmp  (a0)

Spaceflight_SecondaryScenePhaseTable:
    .2byte  Spaceflight_SecondaryPhase_DrainInitialLineScrollDelay-. /* phase $00 */
    .2byte  Spaceflight_SecondaryPhase_RampFlatLineScroll-. /* phase $04 */
    .2byte  Spaceflight_SecondaryPhase_RampBandedLineScroll-. /* phase $08 */
    .2byte  Spaceflight_SecondaryPhase_AwaitLineScrollCompletion-. /* phase $0C */
    .2byte  Spaceflight_SecondaryPhase_AwaitLateBackgroundTrigger-. /* phase $10 */
    .2byte  Spaceflight_SecondaryPhase_HoldAfterLateBackgroundUpload-. /* phase $14 */
    .2byte  Spaceflight_SecondaryPhase_Terminal-. /* phase $18 */

/*
 * Counter union: $00 predecrements the initial delay (zero is still live);
 * $04/$08 ramp to $100/$80 and publish linked-player handoffs $08/$0C.
 * Banded completion sets FlightStartLatch and clears PlaneBTransitionLatch.
 * $0C consumes the ground assertion; $10 consumes the late assertion and
 * uploads Plane B without clearing it. $14/$18 hold. Each gate can fall
 * through on the same call; these are signed word tests, not saturating timers.
 */
Spaceflight_SecondaryPhase_DrainInitialLineScrollDelay:
    subq.w  #0x1, Spaceflight_LineScrollCounter.w
    bpl.w  Spaceflight_AccumulateLineScroll
    addq.w  #Spaceflight_PhaseStride, SceneSecondarySequenceStep.w
    clr.w  Spaceflight_LineScrollCounter.w
    move.w  #0x8, SpaceflightLinkedPlayerHandoff.w
Spaceflight_SecondaryPhase_RampFlatLineScroll:
    move.w  Spaceflight_LineScrollCounter.w, d0
    cmpi.w  #0x100, d0
    bge.ps  Spaceflight_CompleteFlatLineScrollRamp
    addq.w  #0x1, d0
    move.w  d0, Spaceflight_LineScrollCounter.w
    bra.w  SceneLineScroll_AdvanceFlat
Spaceflight_CompleteFlatLineScrollRamp:
    addq.w  #Spaceflight_PhaseStride, SceneSecondarySequenceStep.w
    clr.w  Spaceflight_LineScrollCounter.w
    move.w  #0xC, SpaceflightLinkedPlayerHandoff.w
Spaceflight_SecondaryPhase_RampBandedLineScroll:
    cmpi.w  #0x80, Spaceflight_LineScrollCounter.w
    bge.ps  Spaceflight_CompleteBandedLineScrollRamp
    addq.w  #0x1, Spaceflight_LineScrollCounter.w
    bra.w  SceneLineScroll_AdvanceBanded
Spaceflight_CompleteBandedLineScrollRamp:
    addq.w  #Spaceflight_PhaseStride, SceneSecondarySequenceStep.w
    move.b  #0x1, Spaceflight_FlightStartLatch.w
    clr.b  Spaceflight_PlaneBTransitionLatch.w
Spaceflight_SecondaryPhase_AwaitLineScrollCompletion:
    tst.b  Spaceflight_PlaneBTransitionLatch.w
    beq.ps  Spaceflight_AccumulateLineScroll
    addq.w  #Spaceflight_PhaseStride, SceneSecondarySequenceStep.w
    clr.b  PlaneB_ScrollControlFlags.w
    clr.b  Spaceflight_PlaneBTransitionLatch.w
Spaceflight_SecondaryPhase_AwaitLateBackgroundTrigger:
    tst.b  Spaceflight_PlaneBTransitionLatch.w
    bne.ps  Spaceflight_ConfigureLateBackground
    rts
Spaceflight_ConfigureLateBackground:
    addq.w  #Spaceflight_PhaseStride, SceneSecondarySequenceStep.w
    move.w  #0xC00, SceneCamera_PlaneB_X.w
    move.w  #0xC00, MapCamera_PlaneB_X.w
    move.w  #0x100, SceneCamera_PlaneB_Y.w
    move.w  #0x100, MapCamera_PlaneB_Y.w
    bsr.w  SceneCamera_ClearPlaneBVelocities
    jsr  SceneMap_ExpandBackgroundVisibleRows.l
    jsr  SceneMap_UploadBackgroundPlane.l
Spaceflight_SecondaryPhase_HoldAfterLateBackgroundUpload:
    rts
Spaceflight_SecondaryPhase_Terminal:
    rts
Spaceflight_AccumulateLineScroll:
    /* Add Q16.16 deltas; publish integer offsets to HScroll's Plane B words. */
    lea.l  SceneLineScrollOffsets.w, a1
    lea.l  SceneLineScrollDeltas.w, a2
    lea.l  Spaceflight_LineScrollPlaneBWords.w, a3
    move.w  #SceneLineScroll_RowCount-1, d0
Spaceflight_AccumulateLineScrollLoop:
    move.l  (a1), d1
    add.l  (a2)+, d1
    move.l  d1, (a1)+
    swap  d1
    move.w  d1, (a3)
    addq.w  #0x4, a3
    dbra  d0, Spaceflight_AccumulateLineScrollLoop
    rts
