/* MODULE OWNERSHIP */
/* @module ancient_ruins $003942 $004188 */
/* @region m68k_code ancient_ruins_loader_and_dispatch $003942 $003B4E */
/* @region pointer_table ancient_ruins_primary_step_table $003B4E $003B7C */
/* @region m68k_code ancient_ruins_primary_steps $003B7C $0040E4 */
/* @region structured_data ancient_ruins_embedded_command_list $0040E4 $0040EE */
/* @region m68k_code ancient_ruins_support $0040EE $004188 */
/* @external ActivePlayerRecords_DisableCameraLinkAndEnableAlternateSurface $0041FE */
/* @external ActivePlayerRecords_EnableCameraLinkAndDisableAlternateSurface $00428C */
/* @external ActivePlayerRecords_SetSpritePriority $0041BE */
/* @external AncientRuins_StageSelectionMetatileStream $08FDC4 */
/* @external CollisionAttributes_ResetSceneOverrides $0042BA */
/* @external SharedStage_CommonResourceCommands $008FC0 */
/* @external SharedAncientRuinsOpeningForestResourceCommands $00901A */
/* @external AncientRuins_TileRefresh_VRAM2DA0ResourceCommands $009094 */
/* @external AncientRuins_TileRefresh_VRAM3800ResourceCommands $00909E */
/* @external AncientRuins_WarpedAreaResourceCommands $0090A8 */
/* @external CommandStream_Setup $002478 */
/* @external ImmediateCommandInterpreter_Run $0022DE */
/* @external PaletteLoader_LoadFourLines $001BE4 */
/* @external AncientRuins_PaletteTable $00966C */
/* @external Palette_LoadStageSecondaryTriple $02A1C8 */
/* @external AncientRuinsPrimaryObjectPlacementList $01AE0A */
/* @external AncientRuinsAlternateEntryPlacementCursor $01AE3E */
/* @external PlayerSelect_InitializeActivePlayerRecords $00EE2A */
/* @external PlayerSelect_PlaceActivePlayerRecords $00F070 */
/* @external SceneCamera_ClampStepToFour $008EAE */
/* @external SceneCamera_ClearPlaneAVelocities $0041AC */
/* @external SceneCamera_GetActivePlayerCenter $008DEE */
/* @external SceneCamera_InitializeCoordinateQuartet $008EE8 */
/* @external SceneCamera_InitializePlaneBLineScroll $004470 */
/* @external SceneCamera_DispatchPlaneBLineScrollPhase $0042EC */
/* @external SceneCamera_SetPlaneAVelocities $004188 */
/* @external SceneMap_InitializeBackground $00A6A2 */
/* @external SceneMap_InitializeForeground $00A692 */
/* @external ObjectPlacement_SelectAlternateList $01ACDE */
/* @external SoundCommandQueue_Enqueue $003196 */
/* @external StageProgress_ConfigurePlayerHealth $00EF94 */
/* @external TitleMenu_LoadAuxTilesIfEnabled $01B7EA */
/* @external VdpDmaQueue_Append4x4BlockWithShadow $001AB8 */
/* END MODULE OWNERSHIP */
/*
 * Ancient Ruins opening/reload, primary encounter-camera route and resources.
 * Twenty-three slot-relative phases run before shared Plane-B line scroll.
 * Event request, wave completion and scene/stage-clear handshakes are distinct.
 * Shared auto-follow and clear entry serve other stages. Final motion samples
 * fixed C980, not players; its current selector is unchecked. The repeated
 * foreground-block queue helper has no known maintained-source caller.
 */

    .section .rom.ancient_ruins,"ax",@progbits

    .global AncientRuins_Load
    .global AncientRuins_Update
    .global StageProgress_BeginStageClear
    .global SceneCamera_UpdateAutoFollow

    .extern ActivePlayerRecords_DisableCameraLinkAndEnableAlternateSurface
    .extern ActivePlayerRecords_EnableCameraLinkAndDisableAlternateSurface
    .extern ActivePlayerRecords_SetSpritePriority
    .extern AncientRuins_StageSelectionMetatileStream
    .extern CollisionAttributes_ResetSceneOverrides
    .extern SharedStage_CommonResourceCommands
    .extern SharedAncientRuinsOpeningForestResourceCommands
    .extern AncientRuins_TileRefresh_VRAM2DA0ResourceCommands
    .extern AncientRuins_TileRefresh_VRAM3800ResourceCommands
    .extern AncientRuins_WarpedAreaResourceCommands
    .extern CommandStream_Setup
    .extern ImmediateCommandInterpreter_Run
    .extern PaletteLoader_LoadFourLines
    .extern AncientRuins_PaletteTable
    .extern Palette_LoadStageSecondaryTriple
    .extern AncientRuinsPrimaryObjectPlacementList
    .extern AncientRuinsAlternateEntryPlacementCursor
    .extern PlayerSelect_InitializeActivePlayerRecords
    .extern PlayerSelect_PlaceActivePlayerRecords
    .extern SceneCamera_ClampStepToFour
    .extern SceneCamera_ClearPlaneAVelocities
    .extern SceneCamera_GetActivePlayerCenter
    .extern SceneCamera_InitializeCoordinateQuartet
    .extern SceneCamera_InitializePlaneBLineScroll
    .extern SceneCamera_DispatchPlaneBLineScrollPhase
    .extern SceneCamera_SetPlaneAVelocities
    .extern SceneMap_InitializeBackground
    .extern SceneMap_InitializeForeground
    .extern ObjectPlacement_SelectAlternateList
    .extern SoundCommandQueue_Enqueue
    .extern StageProgress_ConfigurePlayerHealth
    .extern TitleMenu_LoadAuxTilesIfEnabled
    .extern VdpDmaQueue_Append4x4BlockWithShadow

    .include "../gnu/shared_routines.inc"

#include "../gnu/hardware/vdp.inc"
    .include "../gnu/game_ram.inc"
    .include "../gnu/game/player_fields.inc"
    .include "../gnu/objects/selectors.inc"
    .include "../gnu/stages/ancient_ruins.inc"
    .include "../gnu/objects/record_fields.inc"
    .include "../gnu/command_format.inc"
    .include "../gnu/sound/sound_control.inc"

/* Local camera views of the reused C980 record. These phases impose no
 * selector/vitality guard and do not establish a permanent actor identity. */
.equ AncientRuins_FixedCameraRecordX, FixedRecordC980+recScreenX
.equ AncientRuins_FixedCameraRecordY, FixedRecordC980+recScreenY
.equ AncientRuins_FixedCameraRecordMotionX, FixedRecordC980+recMotionX
.equ AncientRuins_FixedCameraRecordMotionY, FixedRecordC980+recMotionY
.equ AncientRuins_PhaseStep, 4
.equ AncientRuins_FollowOriginX, 0x120
.equ AncientRuins_UpperYIntercept, 0x420
.equ AncientRuins_DescentSurfaceContact, 0x38
.equ AncientRuins_EncounterYAcceleration, 0x5000
.equ AncientRuins_EncounterYSpeedCap, 0x70000
.equ AncientRuins_WaveAcceleration, 0x1000
.equ AncientRuins_WaveCruiseSpeed, 0x80000 /* @numeric: Q16.16 wave cruise velocity (+8.0 px/frame), not ROM */
.equ AncientRuins_WaveLoopIntegerOffset, 0x200
.equ AncientRuins_RepeatedBlockFirstSelector, 0xCE00
.equ AncientRuins_RepeatedBlockCount, 16
.equ AncientRuins_RepeatedBlockSelectorStep, 8

/*
 * @input StagePersistentEntryOptions.w zero=opening, ANY nonzero=reload;
 *        StageSelectionOffset=0, configured player/rank/scene/resource state
 * @trash D0-D7 A0-A5
 * @preserve A6
 * @effect installs players/bounds, scene/map coordinates, phases, placement and
 *         palettes; immediate common/forest tiles plus reload-only refreshes;
 *         reload initializes line mode/pair. Sound/decode/VDP effects delegated.
 * @note No rollback/capacity guard; normal frame/interrupt environment required.
 *       Attract skips opening cue/deferred sound writes, retaining prior slots.
 *       Reload's interim placement cursor is overwritten by alternate selection.
 *       Upper SR restored by port services; CCR/X unspecified, SP balanced.
 */
AncientRuins_Load:
    /* Opening route: common/forest tiles, four palette lines, players, maps,
     * phase-zero camera scripts, and the primary village placement cursor. */
    move.w  StagePersistentEntryOptions.w, d0
    move.w  d0, StageEntryOption.w
    bne.w  AncientRuins_LoadAlternateEntry
    lea.l  SharedStage_CommonResourceCommands(pc), a0
    .if GH_PERF == 0
    nop
    .endif
    jsr  ImmediateCommandInterpreter_Run.l
    jsr  TitleMenu_LoadAuxTilesIfEnabled.l
    lea.l  SharedAncientRuinsOpeningForestResourceCommands(pc), a0
    .if GH_PERF == 0
    nop
    .endif
    jsr  ImmediateCommandInterpreter_Run.l
    lea.l  AncientRuins_PaletteTable(pc), a0
    .if GH_PERF == 0
    nop
    .endif
    jsr  PaletteLoader_LoadFourLines.l
    move.w  #PlayerRecordTypeSet_Standard, PlayerRecordTypeTableOffset.w
    jsr  PlayerSelect_InitializeActivePlayerRecords.l
    jsr  StageProgress_ConfigurePlayerHealth.l
    move.w  #0xC0, d0
    move.w  #0x160, d1
    move.w  #0x0, d2
    jsr  PlayerSelect_PlaceActivePlayerRecords.l
    move.w  #0x0, d0
    move.w  #0x700, d1
    move.w  #0x100, d2
    move.w  #0x200, d3
    bsr.w  SceneCamera_InitializeCoordinateQuartet
    jsr  SceneMap_InitializeForeground.l
    jsr  SceneMap_InitializeBackground.l
    move.l  #0x70000, PlayerVelocityClampX.w
    move.l  #0x70000, PlayerVelocityClampY.w
    move.w  #AncientRuins_PrimaryPhase_Opening, ScenePrimarySequenceStep.w
    move.w  #AncientRuins_SecondaryPhase_Opening, SceneSecondarySequenceStep.w
    move.w  #0x180, PlayerLowerFallBoundaryY.w
    move.w  #0x8F, PlayerBoundaryLeftX.w
    move.w  #0x1B0, PlayerBoundaryRightX.w
    move.w  #0x40, PlayerBoundaryTopY.w
    move.w  #0x1C0, PlayerBoundaryBottomY.w
    move.l  #AncientRuinsPrimaryObjectPlacementList, ObjectPlacementListCursor.w
    jsr  Palette_LoadStageSecondaryTriple.l
    cmpi.w  #GameState_AttractGameplay, GameStateTableOffset.w
    beq.ps  AncientRuins_LoadDone
    move.b  #Sound_StopAll, d0
    jsr  SoundCommandQueue_Enqueue.l
    move.b  #Song_AncientRuins, DeferredSoundCommand.w
    move.w  #0x12, DeferredSoundDelay.w
AncientRuins_LoadDone:
    rts

AncientRuins_LoadAlternateEntry:
    /* Reload after the village: apply both later tile refreshes immediately,
     * enter the shared Plane-B script at $08 and the primary script at $30. */
    lea.l  SharedStage_CommonResourceCommands(pc), a0
    .if GH_PERF == 0
    nop
    .endif
    jsr  ImmediateCommandInterpreter_Run.l
    jsr  TitleMenu_LoadAuxTilesIfEnabled.l
    lea.l  SharedAncientRuinsOpeningForestResourceCommands(pc), a0
    .if GH_PERF == 0
    nop
    .endif
    jsr  ImmediateCommandInterpreter_Run.l
    lea.l  AncientRuins_TileRefresh_VRAM2DA0ResourceCommands(pc), a0
    .if GH_PERF == 0
    nop
    .endif
    jsr  ImmediateCommandInterpreter_Run.l
    lea.l  AncientRuins_TileRefresh_VRAM3800ResourceCommands(pc), a0
    .if GH_PERF == 0
    nop
    .endif
    jsr  ImmediateCommandInterpreter_Run.l
    lea.l  AncientRuins_PaletteTable(pc), a0
    .if GH_PERF == 0
    nop
    .endif
    jsr  PaletteLoader_LoadFourLines.l
    move.w  #PlayerRecordTypeSet_Standard, PlayerRecordTypeTableOffset.w
    jsr  PlayerSelect_InitializeActivePlayerRecords.l
    jsr  StageProgress_ConfigurePlayerHealth.l
    move.w  #0xC0, d0
    move.w  #0x160, d1
    move.w  #0x0, d2
    jsr  PlayerSelect_PlaceActivePlayerRecords.l
    bsr.w  ActivePlayerRecords_SetSpritePriority
    move.w  #0x1100, d0
    move.w  #0x320, d1
    move.w  #0x100, d2
    move.w  #0x48, d3
    bsr.w  SceneCamera_InitializeCoordinateQuartet
    move.w  #0x540, SceneCamera_PlaneB_X.w
    jsr  SceneMap_InitializeForeground.l
    jsr  SceneMap_InitializeBackground.l
    move.l  #0x70000, PlayerVelocityClampX.w
    move.l  #0x70000, PlayerVelocityClampY.w
    move.w  #AncientRuins_PrimaryPhase_AlternateEntry, ScenePrimarySequenceStep.w
    move.w  #AncientRuins_SecondaryPhase_AlternateEntry, SceneSecondarySequenceStep.w
    move.w  #0x8F, PlayerBoundaryLeftX.w
    move.w  #0x1B0, PlayerBoundaryRightX.w
    move.w  #0x40, PlayerBoundaryTopY.w
    move.w  #0x1C0, PlayerBoundaryBottomY.w
    move.w  #0x180, PlayerLowerFallBoundaryY.w
    move.b  #1<<SceneEvent_RequestBit, SceneEventFlags.w
    move.b  #VDP_HScroll_PerLine+VDP_VScroll_WholePlane, VdpRegisterCache_ScrollModeValue.w
    move.b  #PlaneScroll_ManualHorizontal, PlaneA_ScrollControlFlags.w
    move.b  #PlaneScroll_ManualHorizontal, PlaneB_ScrollControlFlags.w
    bsr.w  SceneCamera_InitializePlaneBLineScroll
    /* The selector immediately below replaces this cursor with the Ancient
     * Ruins alternate list at stage index zero. Preserve the original write. */
    move.l  #AncientRuinsAlternateEntryPlacementCursor, ObjectPlacementListCursor.w
    jsr  ObjectPlacement_SelectAlternateList.l
    jsr  Palette_LoadStageSecondaryTriple.l
    cmpi.w  #GameState_AttractGameplay, GameStateTableOffset.w
    beq.ps  AncientRuins_LoadAlternateDone
    move.b  #Song_AncientRuins, DeferredSoundCommand.w
    move.w  #0x12, DeferredSoundDelay.w
AncientRuins_LoadAlternateDone:
    rts

/*
 * @input ScenePrimarySequenceStep.w $00..$58 by 4; valid initialized stage
 *        camera/players/resources and secondary $00..$1C by 4
 * @input D1.w fallback center Y on no-player paths; upper word retained by
 *        word/byte helpers where those paths do not produce a full long
 * @trash D0-D7 A0-A5
 * @preserve A6
 * @effect primary gates, mirrored/partial camera writes, resource scheduling,
 *         fixed C980 wave publication, player providers and stage-clear state;
 *         then complete secondary camera effects, including $380-byte RAM output
 * @note No index, record-type, command-slot or buffer-capacity guard. Primary
 *       fall-through may run several phases; secondary always runs after return.
 *       No public CCR result. Upper SR restored by delegated port services;
 *       static GP closure is not all-input memory, natural-play or timing proof.
 */
AncientRuins_Update:
    /* Primary owns gameplay gates/resources; secondary owns Plane-B line scroll. */
    bsr.ps  AncientRuins_SceneSequence_RunPrimaryPhase
    bra.w  SceneCamera_DispatchPlaneBLineScrollPhase
AncientRuins_SceneSequence_RunPrimaryPhase:
    move.w  ScenePrimarySequenceStep.w, d0
    asr.w  #0x1, d0
    lea.l  AncientRuins_SceneSequence_PrimaryPhaseTable(pc, d0.w), a0
    adda.w  (a0), a0
    jmp  (a0)

AncientRuins_SceneSequence_PrimaryPhaseTable:
/*
 * Each signed word is relative to its own table entry; ScenePrimarySequenceStep advances by 4.
 */
    .2byte  AncientRuins_SceneSequence_ApproachFirstEvent-. /* step $00 */
    .2byte  AncientRuins_SceneSequence_AwaitFirstEvent-. /* step $04 */
    .2byte  AncientRuins_SceneSequence_ApproachSecondEvent-. /* step $08 */
    .2byte  AncientRuins_SceneSequence_AwaitSecondEvent-. /* step $0C */
    .2byte  AncientRuins_SceneSequence_ApproachThirdEvent-. /* step $10 */
    .2byte  AncientRuins_SceneSequence_AwaitThirdEvent-. /* step $14 */
    .2byte  AncientRuins_SceneSequence_ApproachTileRefreshBoundary-. /* step $18 */
    .2byte  AncientRuins_SceneSequence_TrackOpposedCameraMotion-. /* step $1C */
    .2byte  AncientRuins_SceneSequence_AlignCameraToUpperBoundary-. /* step $20 */
    .2byte  AncientRuins_SceneSequence_AwaitPlayerSurfaceContact-. /* step $24 */
    .2byte  AncientRuins_SceneSequence_DescendCameraToLowerBoundary-. /* step $28 */
    .2byte  AncientRuins_SceneSequence_ApproachWarpBoundary-. /* step $2C */
    .2byte  AncientRuins_SceneSequence_AwaitWarpCompletion-. /* step $30 */
    .2byte  AncientRuins_SceneSequence_RaiseCameraToEncounterBoundary-. /* step $34 */
    .2byte  AncientRuins_SceneSequence_AccelerateDiagonalEncounterApproach-. /* step $38 */
    .2byte  AncientRuins_SceneSequence_AwaitEncounterRecordSignal-. /* step $3C */
    .2byte  AncientRuins_SceneSequence_RaiseCameraToFinalHeight-. /* step $40 */
    .2byte  AncientRuins_SceneSequence_DecelerateCameraHorizontally-. /* step $44 */
    .2byte  AncientRuins_SceneSequence_ApproachFinalEventBoundary-. /* step $48 */
    .2byte  AncientRuins_SceneSequence_AwaitFinalEvent-. /* step $4C */
    .2byte  AncientRuins_SceneSequence_FollowFixedRecordMotionToExit-. /* step $50 */
    .2byte  AncientRuins_SceneSequence_FollowFixedRecordMotionToFinalHeight-. /* step $54 */
    .2byte  AncientRuins_SceneSequence_AwaitStageClearSignal-. /* step $58 */

AncientRuins_SceneSequence_ApproachFirstEvent:
    cmpi.l  #AncientRuins_CameraX_FirstEventGate, SceneCamera_PlaneA_X.w
    blt.w  SceneCamera_UpdateAutoFollow
    addq.w  #AncientRuins_PhaseStep, ScenePrimarySequenceStep.w
    bset  #SceneEvent_RequestBit, SceneEventFlags.w
    bclr  #SceneEvent_FixedCameraBit, SceneEventFlags.w
    bsr.w  SceneCamera_ClearPlaneAVelocities
    move.l  #AncientRuins_CameraX_FirstEventGate, SceneCamera_PlaneA_X.w
    move.l  #AncientRuins_CameraX_FirstEventGate, MapCamera_PlaneA_X.w
AncientRuins_SceneSequence_AwaitFirstEvent:
    tst.b  SceneEventFlags.w
    bpl.ps  AncientRuins_AwaitFirstEvent_Advance
    rts
AncientRuins_AwaitFirstEvent_Advance:
    addq.w  #AncientRuins_PhaseStep, ScenePrimarySequenceStep.w
AncientRuins_SceneSequence_ApproachSecondEvent:
    cmpi.l  #AncientRuins_CameraX_SecondEventGate, SceneCamera_PlaneA_X.w
    bge.ps  AncientRuins_ApproachSecondEvent_ReachBoundary
    bsr.w  SceneCamera_UpdateAutoFollow
    btst  #PlaneScroll_ManualHorizontalBit, PlaneA_ScrollControlFlags.w
    beq.ps  AncientRuins_ApproachSecondEvent_Return
    move.b  #VDP_HScroll_PerLine+VDP_VScroll_WholePlane, VdpRegisterCache_ScrollModeValue.w
AncientRuins_ApproachSecondEvent_Return:
    rts
AncientRuins_ApproachSecondEvent_ReachBoundary:
    addq.w  #AncientRuins_PhaseStep, ScenePrimarySequenceStep.w
    bset  #SceneEvent_RequestBit, SceneEventFlags.w
    bclr  #SceneEvent_FixedCameraBit, SceneEventFlags.w
    bsr.w  SceneCamera_ClearPlaneAVelocities
    move.l  #AncientRuins_CameraX_SecondEventGate, SceneCamera_PlaneA_X.w
    move.l  #AncientRuins_CameraX_SecondEventGate, MapCamera_PlaneA_X.w
AncientRuins_SceneSequence_AwaitSecondEvent:
    tst.b  SceneEventFlags.w
    bpl.ps  AncientRuins_AwaitSecondEvent_Advance
    rts
AncientRuins_AwaitSecondEvent_Advance:
    addq.w  #AncientRuins_PhaseStep, ScenePrimarySequenceStep.w
AncientRuins_SceneSequence_ApproachThirdEvent:
    cmpi.l  #AncientRuins_CameraX_ThirdEventGate, SceneCamera_PlaneA_X.w
    blt.w  SceneCamera_UpdateAutoFollow
    addq.w  #AncientRuins_PhaseStep, ScenePrimarySequenceStep.w
    bset  #SceneEvent_RequestBit, SceneEventFlags.w
    bclr  #SceneEvent_FixedCameraBit, SceneEventFlags.w
    bsr.w  SceneCamera_ClearPlaneAVelocities
    move.l  #AncientRuins_CameraX_ThirdEventGate, SceneCamera_PlaneA_X.w
    move.l  #AncientRuins_CameraX_ThirdEventGate, MapCamera_PlaneA_X.w
AncientRuins_SceneSequence_AwaitThirdEvent:
    tst.b  SceneEventFlags.w
    bpl.ps  AncientRuins_AwaitThirdEvent_Advance
    rts
AncientRuins_AwaitThirdEvent_Advance:
    addq.w  #AncientRuins_PhaseStep, ScenePrimarySequenceStep.w
    /* Queue the first tile refresh after the third event acknowledges. */
    lea.l  AncientRuins_TileRefresh_VRAM2DA0ResourceCommands(pc), a0
    .if GH_PERF == 0
    nop
    .endif
    jsr  CommandStream_Setup.l
AncientRuins_SceneSequence_ApproachTileRefreshBoundary:
    cmpi.l  #AncientRuins_CameraX_TileRefreshGate, SceneCamera_PlaneA_X.w
    blt.w  SceneCamera_UpdateAutoFollow
    addq.w  #AncientRuins_PhaseStep, ScenePrimarySequenceStep.w
    bclr  #SceneEvent_FixedCameraBit, SceneEventFlags.w
    /* Queue the later $3800 tile bank while camera motion continues. */
    lea.l  AncientRuins_TileRefresh_VRAM3800ResourceCommands(pc), a0
    .if GH_PERF == 0
    nop
    .endif
    jsr  CommandStream_Setup.l
AncientRuins_SceneSequence_TrackOpposedCameraMotion:
    cmpi.l  #AncientRuins_CameraX_OpposedMotionEnd, SceneCamera_PlaneA_X.w
    blt.w  AncientRuins_UpdateCameraMotionOpposite
    addq.w  #AncientRuins_PhaseStep, ScenePrimarySequenceStep.w
    bsr.w  ActivePlayerRecords_SetSpritePriority
AncientRuins_SceneSequence_AlignCameraToUpperBoundary:
    cmpi.l  #AncientRuins_CameraY_UpperBoundary, SceneCamera_PlaneA_Y.w
    bgt.w  AncientRuins_UpdateUpperBoundaryYMotion
    addq.w  #AncientRuins_PhaseStep, ScenePrimarySequenceStep.w
    move.l  #AncientRuins_CameraY_UpperBoundary, SceneCamera_PlaneA_Y.w
    move.l  #AncientRuins_CameraY_UpperBoundary, MapCamera_PlaneA_Y.w
    bsr.w  SceneCamera_ClearPlaneAVelocities
AncientRuins_SceneSequence_AwaitPlayerSurfaceContact:
    /* Exact byte dispatch: 0 waits, 3 checks both, 1 checks P1; EVERY other
     * nonzero byte checks P2. This is not low-bit active-mask selection. */
    move.b  ActivePlayerMask.w, d0
    beq.ps  AncientRuins_AwaitPlayerSurfaceContact_Return
    cmpi.b  #ActivePlayerBothMask, d0
    beq.ps  AncientRuins_AwaitPlayerSurfaceContact_CheckBothPlayers
    cmpi.b  #ActivePlayer1Mask, d0
    bne.ps  AncientRuins_AwaitPlayerSurfaceContact_CheckPlayer2
    cmpi.w  #AncientRuins_DescentSurfaceContact, Player1SurfaceContact.w
    beq.ps  AncientRuins_AwaitPlayerSurfaceContact_BeginDescent
    rts
AncientRuins_AwaitPlayerSurfaceContact_CheckPlayer2:
    cmpi.w  #AncientRuins_DescentSurfaceContact, Player2SurfaceContact.w
    beq.ps  AncientRuins_AwaitPlayerSurfaceContact_BeginDescent
    rts
AncientRuins_AwaitPlayerSurfaceContact_CheckBothPlayers:
    cmpi.w  #AncientRuins_DescentSurfaceContact, Player1SurfaceContact.w
    bne.ps  AncientRuins_AwaitPlayerSurfaceContact_Return
    cmpi.w  #AncientRuins_DescentSurfaceContact, Player2SurfaceContact.w
    beq.ps  AncientRuins_AwaitPlayerSurfaceContact_BeginDescent
AncientRuins_AwaitPlayerSurfaceContact_Return:
    rts
AncientRuins_AwaitPlayerSurfaceContact_BeginDescent:
    addq.w  #AncientRuins_PhaseStep, ScenePrimarySequenceStep.w
    moveq  #0, d0
    move.l  #-0x20000, d1
    bsr.w  SceneCamera_SetPlaneAVelocities
AncientRuins_SceneSequence_DescendCameraToLowerBoundary:
    cmpi.l  #AncientRuins_CameraY_LowerBoundary, SceneCamera_PlaneA_Y.w
    ble.ps  AncientRuins_DescendCameraToLowerBoundary_ReachBoundary
    rts
AncientRuins_DescendCameraToLowerBoundary_ReachBoundary:
    addq.w  #AncientRuins_PhaseStep, ScenePrimarySequenceStep.w
    move.l  #AncientRuins_CameraY_LowerBoundary, SceneCamera_PlaneA_Y.w
    move.l  #AncientRuins_CameraY_LowerBoundary, MapCamera_PlaneA_Y.w
    move.l  #0x20000, d0
    moveq  #0, d1
    bsr.w  SceneCamera_SetPlaneAVelocities
    move.b  #Sound_FadeOut, d0
    jsr  SoundCommandQueue_Enqueue.l
AncientRuins_SceneSequence_ApproachWarpBoundary:
    cmpi.l  #AncientRuins_CameraX_WarpGate, SceneCamera_PlaneA_X.w
    bge.ps  AncientRuins_ApproachWarpBoundary_ReachBoundary
    rts
AncientRuins_ApproachWarpBoundary_ReachBoundary:
    addq.w  #AncientRuins_PhaseStep, ScenePrimarySequenceStep.w
    bset  #SceneEvent_RequestBit, SceneEventFlags.w
    bclr  #SceneEvent_FixedCameraBit, SceneEventFlags.w
    bsr.w  SceneCamera_ClearPlaneAVelocities
    move.l  #AncientRuins_CameraX_WarpGate, SceneCamera_PlaneA_X.w
    move.l  #AncientRuins_CameraX_WarpGate, MapCamera_PlaneA_X.w
    move.w  #StageEntryOption_Alternate, StageEntryOption.w
    move.w  StageEntryOption.w, StagePersistentEntryOptions.w
    clr.b  SceneTransitionFlags.w
AncientRuins_SceneSequence_AwaitWarpCompletion:
    /* Any transition byte installs horizontal input, then is cleared. Only
     * event-request sign gates phase advance; a transition is not required. */
    tst.b  SceneTransitionFlags.w
    beq.ps  AncientRuins_AwaitWarpCompletion_CheckEvent
    clr.b  SceneTransitionFlags.w
    bsr.w  AncientRuins_InstallHorizontalInputForPreferredPlayer
AncientRuins_AwaitWarpCompletion_CheckEvent:
    tst.b  SceneEventFlags.w
    bpl.ps  AncientRuins_AwaitWarpCompletion_ReconfigureScene
    rts
AncientRuins_AwaitWarpCompletion_ReconfigureScene:
    addq.w  #AncientRuins_PhaseStep, ScenePrimarySequenceStep.w
    move.l  #AncientRuins_CameraX_WarpDestination, SceneCamera_PlaneA_X.w
    move.l  #AncientRuins_CameraX_WarpDestination, MapCamera_PlaneA_X.w
    move.l  #AncientRuins_CameraY_WarpDestination, SceneCamera_PlaneA_Y.w
    move.l  #AncientRuins_CameraY_WarpDestination, MapCamera_PlaneA_Y.w
    jsr  SceneMap_InitializeForeground.l
    bsr.w  CollisionAttributes_ResetSceneOverrides
    lea.l  AncientRuins_WarpedAreaResourceCommands(pc), a0
    .if GH_PERF == 0
    nop
    .endif
    jsr  CommandStream_Setup.l
    bclr  #SceneEvent_FixedCameraBit, SceneEventFlags.w
AncientRuins_SceneSequence_RaiseCameraToEncounterBoundary:
    cmpi.l  #AncientRuins_CameraY_EncounterBoundary, SceneCamera_PlaneA_Y.w
    blt.w  AncientRuins_RaiseCameraToEncounterBoundary_ClampMotion
    addq.w  #AncientRuins_PhaseStep, ScenePrimarySequenceStep.w
    move.l  #AncientRuins_CameraY_EncounterBoundary, SceneCamera_PlaneA_Y.w
    move.l  #AncientRuins_CameraY_EncounterBoundary, MapCamera_PlaneA_Y.w
    bsr.w  ActivePlayerRecords_DisableCameraLinkAndEnableAlternateSurface
    bsr.w  AncientRuins_RestorePhysicalInputForPreferredPlayer
    bsr.w  SceneCamera_ClearPlaneAVelocities
AncientRuins_SceneSequence_AccelerateDiagonalEncounterApproach:
    cmpi.l  #AncientRuins_WaveCruiseSpeed, MapCamera_PlaneA_VelocityX.w
    bge.ps  AncientRuins_AccelerateDiagonalEncounterApproach_Complete
    cmpi.l  #AncientRuins_CameraY_WaveSignalGate, SceneCamera_PlaneA_Y.w
    blt.ps  AncientRuins_AccelerateDiagonalEncounterApproach_Continue
    subi.w  #AncientRuins_WaveLoopIntegerOffset, SceneCamera_PlaneA_X.w
    subi.w  #AncientRuins_WaveLoopIntegerOffset, MapCamera_PlaneA_X.w
    subi.w  #AncientRuins_WaveLoopIntegerOffset, SceneCamera_PlaneA_Y.w
    subi.w  #AncientRuins_WaveLoopIntegerOffset, MapCamera_PlaneA_Y.w
AncientRuins_AccelerateDiagonalEncounterApproach_Continue:
    move.l  #AncientRuins_WaveAcceleration, d0
    add.l  d0, MapCamera_PlaneA_VelocityX.w
    add.l  d0, SceneCamera_PlaneA_VelocityX.w
    add.l  d0, MapCamera_PlaneA_VelocityY.w
    add.l  d0, SceneCamera_PlaneA_VelocityY.w
    rts
AncientRuins_AccelerateDiagonalEncounterApproach_Complete:
    addq.w  #AncientRuins_PhaseStep, ScenePrimarySequenceStep.w
    move.l  #AncientRuins_WaveCruiseSpeed, d0
    move.l  d0, d1
    bsr.w  SceneCamera_SetPlaneAVelocities
    /* Fixed C980 runs the rank-scaled wave and publishes A980 on shutdown. */
    move.w  #ObjectSelector_WaveHazardScheduler, FixedRecordC980.w
    clr.w  AncientRuins_WaveCompletionSignal.w
AncientRuins_SceneSequence_AwaitEncounterRecordSignal:
    cmpi.l  #AncientRuins_CameraY_WaveSignalGate, SceneCamera_PlaneA_Y.w
    blt.ps  AncientRuins_AwaitEncounterRecordSignal_Return
    tst.w  AncientRuins_WaveCompletionSignal.w
    bne.ps  AncientRuins_AwaitEncounterRecordSignal_Advance
    subi.w  #AncientRuins_WaveLoopIntegerOffset, SceneCamera_PlaneA_X.w
    subi.w  #AncientRuins_WaveLoopIntegerOffset, MapCamera_PlaneA_X.w
    subi.w  #AncientRuins_WaveLoopIntegerOffset, SceneCamera_PlaneA_Y.w
    subi.w  #AncientRuins_WaveLoopIntegerOffset, MapCamera_PlaneA_Y.w
AncientRuins_AwaitEncounterRecordSignal_Return:
    rts
AncientRuins_AwaitEncounterRecordSignal_Advance:
    addq.w  #AncientRuins_PhaseStep, ScenePrimarySequenceStep.w
AncientRuins_SceneSequence_RaiseCameraToFinalHeight:
    cmpi.l  #AncientRuins_CameraY_FinalHeight, SceneCamera_PlaneA_Y.w
    bge.ps  AncientRuins_RaiseCameraToFinalHeight_ReachBoundary
    rts
AncientRuins_RaiseCameraToFinalHeight_ReachBoundary:
    addq.w  #AncientRuins_PhaseStep, ScenePrimarySequenceStep.w
    move.l  #AncientRuins_CameraY_FinalHeight, SceneCamera_PlaneA_Y.w
    move.l  #AncientRuins_CameraY_FinalHeight, MapCamera_PlaneA_Y.w
    clr.l  MapCamera_PlaneA_VelocityY.w
    clr.l  SceneCamera_PlaneA_VelocityY.w
AncientRuins_SceneSequence_DecelerateCameraHorizontally:
    move.l  #AncientRuins_WaveAcceleration, d0
    sub.l  d0, MapCamera_PlaneA_VelocityX.w
    sub.l  d0, SceneCamera_PlaneA_VelocityX.w
    bmi.ps  AncientRuins_DecelerateCameraHorizontally_Complete
    rts
AncientRuins_DecelerateCameraHorizontally_Complete:
    addq.w  #AncientRuins_PhaseStep, ScenePrimarySequenceStep.w
    clr.l  MapCamera_PlaneA_VelocityX.w
    clr.l  SceneCamera_PlaneA_VelocityX.w
    bsr.w  ActivePlayerRecords_EnableCameraLinkAndDisableAlternateSurface
    clr.w  AncientRuins_WaveCompletionSignal.w
AncientRuins_SceneSequence_ApproachFinalEventBoundary:
    cmpi.l  #AncientRuins_CameraX_FinalEventGate, SceneCamera_PlaneA_X.w
    blt.w  SceneCamera_UpdateAutoFollow
    addq.w  #AncientRuins_PhaseStep, ScenePrimarySequenceStep.w
    move.l  #AncientRuins_CameraX_FinalEventGate, SceneCamera_PlaneA_X.w
    move.l  #AncientRuins_CameraX_FinalEventGate, MapCamera_PlaneA_X.w
    bset  #SceneEvent_RequestBit, SceneEventFlags.w
    bclr  #SceneEvent_FixedCameraBit, SceneEventFlags.w
    bsr.w  SceneCamera_ClearPlaneAVelocities
    bsr.w  AncientRuins_RunEmbeddedCommandList
AncientRuins_SceneSequence_AwaitFinalEvent:
    tst.b  SceneEventFlags.w
    bpl.ps  AncientRuins_AwaitFinalEvent_Advance
    rts
AncientRuins_AwaitFinalEvent_Advance:
    addq.w  #AncientRuins_PhaseStep, ScenePrimarySequenceStep.w
    /* The final approach removes the fall threshold and tightens the floor. */
    clr.w  PlayerLowerFallBoundaryY.w
    move.w  #0x1A0, PlayerBoundaryBottomY.w
    bsr.w  SceneCamera_ClearPlaneAVelocities
/* Integer carry from wrapped (position+motion), NOT player-center following.
 * Only the integer camera velocity words change; fractional halves survive. */
AncientRuins_SceneSequence_FollowFixedRecordMotionToExit:
    cmpi.l  #AncientRuins_CameraX_StageClearGate, SceneCamera_PlaneA_X.w
    bge.ps  AncientRuins_FollowFixedRecordMotionToExit_ReachBoundary
    move.l  AncientRuins_FixedCameraRecordX.w, d0
    move.l  AncientRuins_FixedCameraRecordMotionX.w, d1
    add.l  d0, d1
    swap  d0
    swap  d1
    sub.w  d0, d1
    move.w  d1, SceneCamera_PlaneA_VelocityX.w
    move.w  d1, MapCamera_PlaneA_VelocityX.w
    move.l  AncientRuins_FixedCameraRecordY.w, d0
    move.l  AncientRuins_FixedCameraRecordMotionY.w, d1
    add.l  d0, d1
    swap  d0
    swap  d1
    sub.w  d0, d1
    move.w  d1, SceneCamera_PlaneA_VelocityY.w
    move.w  d1, MapCamera_PlaneA_VelocityY.w
    rts
AncientRuins_FollowFixedRecordMotionToExit_ReachBoundary:
    addq.w  #AncientRuins_PhaseStep, ScenePrimarySequenceStep.w
    move.l  #AncientRuins_CameraX_StageClearGate, SceneCamera_PlaneA_X.w
    move.l  #AncientRuins_CameraX_StageClearGate, MapCamera_PlaneA_X.w
    clr.l  SceneCamera_PlaneA_VelocityX.w
    clr.l  MapCamera_PlaneA_VelocityX.w
AncientRuins_SceneSequence_FollowFixedRecordMotionToFinalHeight:
    cmpi.l  #AncientRuins_CameraY_FinalHeight, SceneCamera_PlaneA_Y.w
    bge.ps  AncientRuins_FollowFixedRecordMotionToFinalHeight_ReachBoundary
    move.l  AncientRuins_FixedCameraRecordY.w, d0
    move.l  AncientRuins_FixedCameraRecordMotionY.w, d1
    add.l  d0, d1
    swap  d0
    swap  d1
    sub.w  d0, d1
    move.w  d1, SceneCamera_PlaneA_VelocityY.w
    move.w  d1, MapCamera_PlaneA_VelocityY.w
    rts
AncientRuins_FollowFixedRecordMotionToFinalHeight_ReachBoundary:
    addq.w  #AncientRuins_PhaseStep, ScenePrimarySequenceStep.w
    move.l  #AncientRuins_CameraY_FinalHeight, SceneCamera_PlaneA_Y.w
    move.l  #AncientRuins_CameraY_FinalHeight, MapCamera_PlaneA_Y.w
    bset  #SceneEvent_RequestBit, SceneEventFlags.w
    bclr  #SceneEvent_FixedCameraBit, SceneEventFlags.w
    bsr.w  SceneCamera_ClearPlaneAVelocities
    clr.b  SceneTransitionFlags.w
AncientRuins_SceneSequence_AwaitStageClearSignal:
    /* The shared scene-transition handshake is distinct from StageClearRequestFlags. */
    tst.b  SceneTransitionFlags.w
    bmi.ps  AncientRuins_AwaitStageClearSignal_Return
    bne.ps  StageProgress_BeginStageClear
AncientRuins_AwaitStageClearSignal_Return:
    rts
/*
 * Shared entry also reached by Dice Palace after its stage-clear signal.
 * @output D1.b ActivePlayerMask (incoming upper 24 bits retained)
 * @trash D1
 * @preserve D0 D2-D7 A0-A6
 * @effect sets transition-running bit 7, clears transition phase; EXACT mask 3
 *         assigns ForceDownC to P1 and WaitPlayer2Transition to P2. Otherwise
 *         bit 0 wins over bit 1 and assigns ForceDownC to just that player.
 * @note No mask bits: providers retained but transition still begins. X/upper
 *       SR survive. Selected path NZVC=0; none Z=1, N=mask sign, V/C=0.
 *       No stage-index/progress/fade request, queue or port write.
 */
StageProgress_BeginStageClear:
    bset  #SceneTransition_StageClearRunningBit, SceneTransitionFlags.w
    clr.w  SceneTransitionPhase.w
    move.b  ActivePlayerMask.w, d1
    cmpi.b  #ActivePlayerBothMask, d1
    beq.ps  StageProgress_ConfigureBothPlayersClearState
    btst  #ActivePlayer1Bit, d1
    beq.ps  StageProgress_ConfigurePlayer2ClearState
    move.w  #PlayerInputProvider_ForceDownC, Player1InputProviderOffset.w
    rts
StageProgress_ConfigurePlayer2ClearState:
    btst  #ActivePlayer2Bit, d1
    beq.ps  StageProgress_BeginStageClearReturn
    move.w  #PlayerInputProvider_ForceDownC, Player2InputProviderOffset.w
StageProgress_BeginStageClearReturn:
    rts
StageProgress_ConfigureBothPlayersClearState:
    move.w  #PlayerInputProvider_ForceDownC, Player1InputProviderOffset.w
    move.w  #PlayerInputProvider_WaitPlayer2Transition, Player2InputProviderOffset.w
    rts

/*
 * @output D1.b ActivePlayerMask; upper 24 bits retained
 * @trash D1
 * @preserve D0 D2-D7 A0-A6
 * @effect sets BOTH $C0 high-byte latches; P1 preferred over P2 receives the
 *         horizontal-only provider. No active low bits leaves providers alone.
 * @note X/upper SR survive. Selected NZVC=0; none Z=1/N=mask sign/V=C=0.
 *       Other player provider survives even for mask 3; no queue/ports.
 */
AncientRuins_InstallHorizontalInputForPreferredPlayer:
    bset  #PlayerEncounterTransitionLatchBit, Player1EncounterTransitionField.w
    bset  #PlayerEncounterTransitionLatchBit, Player2EncounterTransitionField.w
    move.b  ActivePlayerMask.w, d1
    btst  #ActivePlayer1Bit, d1
    beq.ps  AncientRuins_SetPlayer2InputProvider
    move.w  #PlayerInputProvider_HorizontalOnly, Player1InputProviderOffset.w
    rts
AncientRuins_SetPlayer2InputProvider:
    btst  #ActivePlayer2Bit, d1
    beq.ps  AncientRuins_InstallHorizontalInputReturn
    move.w  #PlayerInputProvider_HorizontalOnly, Player2InputProviderOffset.w
AncientRuins_InstallHorizontalInputReturn:
    rts

/*
 * @output D1.b ActivePlayerMask; upper 24 bits retained
 * @trash D1
 * @preserve D0 D2-D7 A0-A6
 * @effect clears BOTH $C0 high-byte latches; only the preferred P1/P2 provider
 *         becomes physical (zero). No low bits leaves providers alone.
 * @note X/upper SR survive. Selected NZVC=4; none Z=1/N=mask sign/V=C=0.
 *       No queue/ports; this is not a both-player input restoration.
 */
AncientRuins_RestorePhysicalInputForPreferredPlayer:
    bclr  #PlayerEncounterTransitionLatchBit, Player1EncounterTransitionField.w
    bclr  #PlayerEncounterTransitionLatchBit, Player2EncounterTransitionField.w
    move.b  ActivePlayerMask.w, d1
    btst  #ActivePlayer1Bit, d1
    beq.ps  AncientRuins_ClearPlayer2InputProvider
    clr.w  Player1InputProviderOffset.w
    rts
AncientRuins_ClearPlayer2InputProvider:
    btst  #ActivePlayer2Bit, d1
    beq.ps  AncientRuins_RestorePhysicalInputReturn
    clr.w  Player2InputProviderOffset.w
AncientRuins_RestorePhysicalInputReturn:
    rts

/*
 * @input D0.w fallback X if no active low mask bit (GetActivePlayerCenter keeps it)
 * @input D1.w fallback Y in that same no-player domain
 * @trash D0 D1
 * @preserve D2-D7 A0-A6
 * @effect fixed-step event bit: integer X=2/Y=0 in both camera records;
 *         otherwise wrapped signed center-X minus $120, zero negative result,
 *         then shared +/-4 clamp unless RuntimeControlFlags is negative
 * @note All four fractional velocity words survive; fixed path preserves all
 *       GP. Other path upper D0/D1 follows center/clamp contracts. NZVC=4 from
 *       final CLR.W, X path-dependent, upper SR retained. No queue/ports.
 */
SceneCamera_UpdateAutoFollow:
    btst  #SceneEvent_FixedCameraBit, SceneEventFlags.w
    beq.ps  SceneCamera_ComputeAutoFollowVelocity
    move.w  #0x2, MapCamera_PlaneA_VelocityX.w
    move.w  #0x2, SceneCamera_PlaneA_VelocityX.w
    clr.w  MapCamera_PlaneA_VelocityY.w
    clr.w  SceneCamera_PlaneA_VelocityY.w
    rts
SceneCamera_ComputeAutoFollowVelocity:
    bsr.w  SceneCamera_GetActivePlayerCenter
    subi.w  #AncientRuins_FollowOriginX, d0
    bpl.ps  SceneCamera_ClampAutoFollowVelocity
    clr.w  d0
SceneCamera_ClampAutoFollowVelocity:
    bsr.w  SceneCamera_ClampStepToFour
    move.w  d0, MapCamera_PlaneA_VelocityX.w
    move.w  d0, SceneCamera_PlaneA_VelocityX.w
    clr.w  MapCamera_PlaneA_VelocityY.w
    clr.w  SceneCamera_PlaneA_VelocityY.w
    rts

AncientRuins_RunEmbeddedCommandList:
    lea.l  AncientRuins_EmbeddedCommandList(pc), a0
    .if GH_PERF == 0
    nop
    .endif
    jmp  ImmediateCommandInterpreter_Run.l

AncientRuins_EmbeddedCommandList:
/*
 * Opcode $0006: expand 27 editable 4x4 metatile records for Object $004C.
 * source $08FDC4..$08FF90, destination RAM $FFFF3C00
 */
    .2byte  CommandOpcode_ByteTokensToRam
    .4byte  AncientRuins_StageSelectionMetatileStream
    .2byte  0x3C00
    .2byte  CommandList_End

/*
 * @input D1.l upper word retained through the fixed selector sequence
 * @input D2.l upper word retained by the word countdown
 * @trash D0 D1 D2
 * @preserve D3-D7 A0-A6
 * @effect enqueues 16 four-row blocks from the SAME first 32 foreground
 *         definition bytes; selectors $CE00..$CE78 by 8, shadow writes too
 * @note No known caller in maintained source. Requires queue space for 64
 *       records (1,024 bytes). D0=$FFFF4000; D1.w=$CE80; D2.w=$FFFF, both
 *       upper words retained. CCR/X from final ADDQ.L, upper SR retained.
 */
AncientRuins_QueueRepeatedForegroundBlocks:
    move.w  #AncientRuins_RepeatedBlockFirstSelector, d1
    move.w  #AncientRuins_RepeatedBlockCount-1, d2
AncientRuins_QueueRepeatedForegroundBlockLoop:
    move.l  #SceneMap_ForegroundMetatileDefinitions, d0
    jsr  VdpDmaQueue_Append4x4BlockWithShadow.l
    addq.l  #AncientRuins_RepeatedBlockSelectorStep, d1
    dbra  d2, AncientRuins_QueueRepeatedForegroundBlockLoop
    rts

AncientRuins_UpdateCameraMotionOpposite:
    jsr  SceneCamera_GetActivePlayerCenter(pc)
    .if GH_PERF == 0
    nop
    .endif
    subi.w  #AncientRuins_FollowOriginX, d0
    bpl.ps  AncientRuins_ClampOpposedCameraVelocity
    clr.w  d0
AncientRuins_ClampOpposedCameraVelocity:
    jsr  SceneCamera_ClampStepToFour(pc)
    .if GH_PERF == 0
    nop
    .endif
    move.w  d0, MapCamera_PlaneA_VelocityX.w
    move.w  d0, SceneCamera_PlaneA_VelocityX.w
    neg.w  d0
    move.w  d0, MapCamera_PlaneA_VelocityY.w
    move.w  d0, SceneCamera_PlaneA_VelocityY.w
    rts

/* Y-only correction: min(0, wrapped $420-max(0,centerX-$120)-cameraY).
 * The clamp gate is NOT used here; integer writes retain velocity fractions. */
AncientRuins_UpdateUpperBoundaryYMotion:
    jsr  SceneCamera_GetActivePlayerCenter(pc)
    .if GH_PERF == 0
    nop
    .endif
    subi.w  #AncientRuins_FollowOriginX, d0
    bpl.ps  AncientRuins_ComputeRightBoundaryDelta
    clr.w  d0
AncientRuins_ComputeRightBoundaryDelta:
    neg.w  d0
    addi.w  #AncientRuins_UpperYIntercept, d0
    sub.w  SceneCamera_PlaneA_Y.w, d0
    bmi.ps  AncientRuins_StoreRightBoundaryVelocity
    clr.w  d0
AncientRuins_StoreRightBoundaryVelocity:
    clr.w  SceneCamera_PlaneA_VelocityX.w
    clr.w  MapCamera_PlaneA_VelocityX.w
    move.w  d0, SceneCamera_PlaneA_VelocityY.w
    move.w  d0, MapCamera_PlaneA_VelocityY.w
    rts

AncientRuins_RaiseCameraToEncounterBoundary_ClampMotion:
    move.l  #AncientRuins_EncounterYAcceleration, d0
    move.l  #AncientRuins_EncounterYSpeedCap, d1
    add.l  SceneCamera_PlaneA_VelocityY.w, d0
    cmp.l  d1, d0
    ble.ps  AncientRuins_RaiseCameraToEncounterBoundary_StoreVelocity
    move.l  d1, d0
AncientRuins_RaiseCameraToEncounterBoundary_StoreVelocity:
    move.l  d0, SceneCamera_PlaneA_VelocityY.w
    move.l  d0, MapCamera_PlaneA_VelocityY.w
    rts
