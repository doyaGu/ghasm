/* MODULE OWNERSHIP */
/* @module flying_battleship $0056AA $006B46 */
/* @region m68k_code flying_battleship_loader $0056AA $00590A */
/* @region pointer_table flying_battleship_primary_step_table $00590A $005932 */
/* @region m68k_code flying_battleship_primary $005932 $00600C */
/* @region structured_data flying_battleship_background_addresses $00600C $006030 */
/* @region m68k_code fb_queue_static_bg_row_pair $006030 $0060F2 */
/* @region structured_data FlyingBattleship_AnimatedStripSourcePair_ForVramC810 $0060F2 $0060F6 */
/* @region structured_data FlyingBattleship_AnimatedStripSourcePair_ForVramCA10 $0060F6 $0060FA */
/* @region m68k_code fb_queue_visible_v_column $0060FA $00615E */
/* @region structured_data FlyingBattleship_VerticalBandTileSourcePair_Y2E0To3C0 $00615E $006162 */
/* @region m68k_code fb_queue_v_band_step_1 $006162 $00617E */
/* @region structured_data FlyingBattleship_VerticalBandTileSourcePair_Y2C0To3A0 $00617E $006182 */
/* @region m68k_code fb_queue_v_band_step_2 $006182 $00619E */
/* @region structured_data FlyingBattleship_VerticalBandTileSourcePair_Y2A0To380 $00619E $0061A2 */
/* @region m68k_code fb_queue_v_band_step_3 $0061A2 $0061BE */
/* @region structured_data FlyingBattleship_VerticalBandTileSourcePair_Y280To360 $0061BE $0061C2 */
/* @region m68k_code fb_queue_v_band_step_4 $0061C2 $0061DE */
/* @region structured_data FlyingBattleship_VerticalBandTileSourcePair_Y260To340 $0061DE $0061E2 */
/* @region m68k_code fb_queue_v_band_step_5 $0061E2 $0061FE */
/* @region structured_data FlyingBattleship_VerticalBandTileSourcePair_Y240To320 $0061FE $006202 */
/* @region m68k_code fb_queue_visible_h_row $006202 $006272 */
/* @region structured_data FlyingBattleship_HorizontalRowTileSourcePair_X14A0To1600 $006272 $006276 */
/* @region m68k_code fb_queue_h_band_step_1 $006276 $006292 */
/* @region structured_data FlyingBattleship_HorizontalRowTileSourcePair_X1480To15E0 $006292 $006296 */
/* @region m68k_code fb_queue_h_band_step_2 $006296 $0062B2 */
/* @region structured_data FlyingBattleship_HorizontalRowTileSourcePair_X1460To15C0 $0062B2 $0062B6 */
/* @region m68k_code fb_queue_h_band_step_3 $0062B6 $0062D2 */
/* @region structured_data FlyingBattleship_HorizontalRowTileSourcePair_X1440To15A0 $0062D2 $0062D6 */
/* @region m68k_code fb_queue_h_band_step_4 $0062D6 $0062F2 */
/* @region structured_data FlyingBattleship_HorizontalRowTileSourcePair_X1420To1580 $0062F2 $0062F6 */
/* @region m68k_code fb_queue_h_band_step_5 $0062F6 $006312 */
/* @region structured_data FlyingBattleship_HorizontalRowTileSourcePair_X1400To1560 $006312 $006316 */
/* @region m68k_code fb_queue_h_band_step_6 $006316 $006332 */
/* @region structured_data FlyingBattleship_HorizontalRowTileSourcePair_X13E0To1540 $006332 $006336 */
/* @region m68k_code fb_queue_h_band_step_7 $006336 $006352 */
/* @region structured_data FlyingBattleship_HorizontalRowTileSourcePair_X13C0To1520 $006352 $006356 */
/* @region m68k_code fb_queue_h_band_step_8 $006356 $006372 */
/* @region structured_data FlyingBattleship_HorizontalRowTileSourcePair_X13A0To1500 $006372 $006376 */
/* @region m68k_code fb_queue_h_band_step_9 $006376 $006392 */
/* @region structured_data FlyingBattleship_HorizontalRowTileSourcePair_X1380To14E0 $006392 $006396 */
/* @region m68k_code fb_write_column_scroll_buf $006396 $00651C */
/* @region pointer_table flying_battleship_scrolling_collision_panel_phase_table $00651C $006524 */
/* @region m68k_code fb_scroll_collision_panel $006524 $00665A */
/* @region structured_data flying_battleship_record_templates $00665A $00672E */
/* @region m68k_code fb_secondary_dispatch $00672E $00673C */
/* @region pointer_table flying_battleship_secondary_step_table $00673C $006758 */
/* @region m68k_code fb_secondary_phases $006758 $006B46 */
/* @external ActivePlayerRecords_DisableCameraLink $00424E */
/* @external ActivePlayerRecords_EnableCameraLink $00422C */
/* @external SharedStage_CommonResourceCommands $008FC0 */
/* @external FlyingBattleship_DefaultResourceCommands $00912E */
/* @external FlyingBattleship_AlternateResourceCommands $0091B0 */
/* @external FlyingBattleship_InitialDescentResourceCommands $00922A */
/* @external FlyingBattleship_LowerAreaEntryResourceCommands $009234 */
/* @external FlyingBattleship_LowerAreaTransitionResourceCommands $009266 */
/* @external FlyingBattleship_LowerAreaFollowupResourceCommands $009278 */
/* @external FlyingBattleship_HorizontalTransitionResourceCommands $009282 */
/* @external FlyingBattleship_FinalAscentResourceCommands $0092F8 */
/* @external CommandStream_Setup $002478 */
/* @external ImmediateCommandInterpreter_Run $0022DE */
/* @external PaletteLoader_LoadFourLines $001BE4 */
/* @external FlyingBattleship_PaletteTable $00968C */
/* @external Palette_LoadStageSecondaryTriple $02A1C8 */
/* @external FlyingBattleshipObjectPlacementList $01AFE6 */
/* @external PlayerPair_SetEncounterTransitionLatch $00427E */
/* @external PlayerSelect_InitializeActivePlayerRecords $00EE2A */
/* @external PlayerSelect_PlaceActivePlayerRecords $00F070 */
/* @external SceneCamera_ClearPlaneAVelocities $0041AC */
/* @external SceneCamera_ClearPlaneBVelocities $00442E */
/* @external SceneCamera_GetActivePlayerCenter $008DEE */
/* @external SceneCamera_InitializeCoordinateQuartet $008EE8 */
/* @external SceneCamera_SetPlaneAVelocities $004188 */
/* @external SceneCamera_SetPlaneBVelocities $00419A */
/* @external SceneCamera_UpdateAutoFollow $004094 */
/* @external SceneMap_InitializeBackground $00A6A2 */
/* @external SceneMap_InitializeForeground $00A692 */
/* @external SoundCommandQueue_Enqueue $003196 */
/* @external StageProgress_ConfigurePlayerHealth $00EF94 */
/* @external TitleMenu_LoadAuxTilesIfEnabled $01B7EA */
/* @external VdpDmaQueue_Append4x4Block $001AB0 */
/* @external VdpDmaQueue_Append4x4BlockWithShadow $001AB8 */
/* END MODULE OWNERSHIP */
/*
 * Flying Battleship stage entry, camera choreography and collision panels.
 * Default entry boards the scrolling ship; alternate entry resumes the lower
 * horizontal section. Primary runs before secondary, sharing a Plane-B latch
 * and finale motion. Both phase offsets advance by four; tables contain slot-relative
 * words. Scene integration and command execution happen in the shared frame loop.
 * Eight fixed $0290 panels supply collision and optional packed sprite output;
 * placements, A800 auxiliary/carrier/finale handoffs and stage-clear stay here.
 */

    .section .rom.flying_battleship,"ax",@progbits

    .global FlyingBattleship_Load
    .global FlyingBattleship_Update
    .global FlyingBattleshipScrollingCollisionPanel_Update

    .extern ActivePlayerRecords_DisableCameraLink
    .extern ActivePlayerRecords_EnableCameraLink
    .extern SharedStage_CommonResourceCommands
    .extern FlyingBattleship_DefaultResourceCommands
    .extern FlyingBattleship_AlternateResourceCommands
    .extern FlyingBattleship_InitialDescentResourceCommands
    .extern FlyingBattleship_LowerAreaEntryResourceCommands
    .extern FlyingBattleship_LowerAreaTransitionResourceCommands
    .extern FlyingBattleship_LowerAreaFollowupResourceCommands
    .extern FlyingBattleship_HorizontalTransitionResourceCommands
    .extern FlyingBattleship_FinalAscentResourceCommands
    .extern CommandStream_Setup
    .extern ImmediateCommandInterpreter_Run
    .extern PaletteLoader_LoadFourLines
    .extern FlyingBattleship_PaletteTable
    .extern Palette_LoadStageSecondaryTriple
    .extern FlyingBattleshipObjectPlacementList
    .extern PlayerPair_SetEncounterTransitionLatch
    .extern PlayerSelect_InitializeActivePlayerRecords
    .extern PlayerSelect_PlaceActivePlayerRecords
    .extern SceneCamera_ClearPlaneAVelocities
    .extern SceneCamera_ClearPlaneBVelocities
    .extern SceneCamera_GetActivePlayerCenter
    .extern SceneCamera_InitializeCoordinateQuartet
    .extern SceneCamera_SetPlaneAVelocities
    .extern SceneCamera_SetPlaneBVelocities
    .extern SceneCamera_UpdateAutoFollow
    .extern SceneMap_InitializeBackground
    .extern SceneMap_InitializeForeground
    .extern SoundCommandQueue_Enqueue
    .extern StageProgress_ConfigurePlayerHealth
    .extern TitleMenu_LoadAuxTilesIfEnabled
    .extern VdpDmaQueue_Append4x4Block
    .extern VdpDmaQueue_Append4x4BlockWithShadow

    .include "../gnu/shared_routines.inc"

#include "../gnu/hardware/vdp.inc"
    .include "../gnu/game_ram.inc"
    .include "../gnu/game/player_states.inc"
    .include "../gnu/objects/record_fields.inc"
    .include "../gnu/objects/render_fields.inc"
#include "../gnu/objects/collision_fields.inc"
    .include "../gnu/objects/selectors.inc"
    .include "../gnu/game/player_fields.inc"
    .include "../gnu/stages/flying_battleship.inc"
    .include "../gnu/sound/sound_control.inc"
    .include "../gnu/game_vdp.inc"

    /* Selector $0290's local control words describe the scrolling collision panel. */
    .equ ScrollPanel_Phase, 0x04
    .equ ScrollPanel_Variant, 0x48
    .equ ScrollPanel_BaseY, 0x4C
    .equ ScrollPanelPhase_Init, 0x00
    .equ ScrollPanelPhase_Active, 0x04
    .equ ScrollPanelPhase_Disabled, 0x08
    .equ ScrollPanelPhase_LowerOff, 0x0C
    .equ ScrollPanel_RightMask, 0x4
    .equ FlyingBattleship_FirstPanelRecord, ObjectPoolD400Start+0x780
    .equ FlyingBattleship_HScrollPlaneBWordOffset, 0x02
    .equ FlyingBattleship_HScrollEntryStride, 0x04
    .equ FlyingBattleship_HScrollTileStride, 0x20

/*
 * @trash A0 A1 A2 A3 A4 A5 D0 D1 D2 D3 D4 D5 D6 D7
 * @effect copies persistent entry option; runs common/route resource commands,
 *         palette/player/map setup; installs fixed panels on default entry,
 *         A800 and placement cursor on both routes, deferred stage music
 * @note A6 preserved, no public CCR result. Requires initialized stage reset,
 *       map/DMA arenas, VBlank service and the input-provider/demo setup.
 *       Resource execution may write VDP and sound bus hardware and wait.
 */
FlyingBattleship_Load:
    move.w  FlyingBattleshipPersistentEntryOption.w, d0
    move.w  d0, StageEntryOption.w
    bne.w  FlyingBattleship_LoadAlternateEntry
    lea.l  SharedStage_CommonResourceCommands(pc), a0
    .if GH_PERF == 0
    nop
    .endif
    jsr  ImmediateCommandInterpreter_Run.l
    jsr  TitleMenu_LoadAuxTilesIfEnabled.l
    lea.l  FlyingBattleship_DefaultResourceCommands(pc), a0
    .if GH_PERF == 0
    nop
    .endif
    jsr  ImmediateCommandInterpreter_Run.l
    lea.l  FlyingBattleship_PaletteTable(pc), a0
    .if GH_PERF == 0
    nop
    .endif
    jsr  PaletteLoader_LoadFourLines.l
    move.w  #PlayerRecordTypeSet_Standard, PlayerRecordTypeTableOffset.w
    jsr  PlayerSelect_InitializeActivePlayerRecords.l
    jsr  StageProgress_ConfigurePlayerHealth.l
    move.w  #0xA0, d0
    move.w  #0x100, d1
    move.w  #0x0, d2
    jsr  PlayerSelect_PlaceActivePlayerRecords.l
    move.w  #0x200, d0
    move.w  #0x4E0, d1
    move.w  #0x200, d2
    move.w  #0xA00, d3
    bsr.w  SceneCamera_InitializeCoordinateQuartet
    jsr  SceneMap_InitializeForeground.l
    jsr  SceneMap_InitializeBackground.l
    move.l  #0x70000, PlayerVelocityClampX.w
    move.l  #0x70000, PlayerVelocityClampY.w
    move.w  #0x0, ScenePrimarySequenceStep.w
    move.w  #0x0, SceneSecondarySequenceStep.w
    move.b  #VDP_HScroll_WholePlane+VDP_VScroll_PerTwoTiles, VdpRegisterCache_ScrollModeValue.w
    move.b  #PlaneScroll_ManualVertical, PlaneA_ScrollControlFlags.w
    move.w  #0x180, PlayerLowerFallBoundaryY.w
    move.w  #0x8F, PlayerBoundaryLeftX.w
    move.w  #0x1B0, PlayerBoundaryRightX.w
    move.w  #0x40, PlayerBoundaryTopY.w
    move.w  #0x1C0, PlayerBoundaryBottomY.w
    bsr.w  ActivePlayerRecords_DisableCameraLink
    move.w  #0x1, FlyingBattleship_UseShortForegroundRows.w
    clr.w  FlyingBattleship_InnerVelocityDirection.w
    clr.w  FlyingBattleship_PlaneBTransitionLatch.w
    bsr.w  SceneCamera_ClearPlaneAVelocities
    bsr.w  SceneCamera_ClearPlaneBVelocities
    /* @numeric: opening X/VX mirrors are initialized but have no local reader. */
    move.l  MapCamera_PlaneA_X.w, (Player2Record+0x390).w
    move.l  MapCamera_PlaneA_Y.w, FlyingBattleship_OpeningOuterScrollY.w
    move.l  MapCamera_PlaneA_Y.w, FlyingBattleship_LastOpeningTileRow.w
    move.l  MapCamera_PlaneA_X.w, (Player2Record+0x3A0).w
    move.l  MapCamera_PlaneA_Y.w, FlyingBattleship_OpeningInnerScrollY.w
    clr.l  (Player2Record+0x398).w
    clr.l  FlyingBattleship_OpeningOuterVelocityY.w
    clr.l  (Player2Record+0x3A8).w
    clr.l  FlyingBattleship_OpeningInnerVelocityY.w
    bsr.w  FlyingBattleship_InitializeScrollingCollisionPanels
    move.w  #0x4, FlyingBattleship_ShakeLevelX.w
    move.w  #0x2, FlyingBattleship_ShakeLevelY.w
    move.w  #ObjectSelector_FlyingBattleshipAuxiliaryController, AuxiliaryObjectRecord.w
    move.l  #FlyingBattleshipObjectPlacementList, ObjectPlacementListCursor.w
    jsr  Palette_LoadStageSecondaryTriple.l
    cmpi.w  #GameState_AttractGameplay, GameStateTableOffset.w
    beq.ps  FlyingBattleship_LoadDone
    move.b  #Song_FlyingBattleship, DeferredSoundCommand.w
    move.w  #0x12, DeferredSoundDelay.w
FlyingBattleship_LoadDone:
    rts
FlyingBattleship_LoadAlternateEntry:
    lea.l  SharedStage_CommonResourceCommands(pc), a0
    .if GH_PERF == 0
    nop
    .endif
    jsr  ImmediateCommandInterpreter_Run.l
    jsr  TitleMenu_LoadAuxTilesIfEnabled.l
    lea.l  FlyingBattleship_AlternateResourceCommands(pc), a0
    .if GH_PERF == 0
    nop
    .endif
    jsr  ImmediateCommandInterpreter_Run.l
    lea.l  FlyingBattleship_PaletteTable(pc), a0
    .if GH_PERF == 0
    nop
    .endif
    jsr  PaletteLoader_LoadFourLines.l
    move.w  #PlayerRecordTypeSet_Standard, PlayerRecordTypeTableOffset.w
    jsr  PlayerSelect_InitializeActivePlayerRecords.l
    jsr  StageProgress_ConfigurePlayerHealth.l
    move.w  #0xE0, d0
    move.w  #0x100, d1
    move.w  #0x0, d2
    jsr  PlayerSelect_PlaceActivePlayerRecords.l
    move.w  #0x1000, d0
    move.w  #0x220, d1
    move.w  #0x200, d2
    move.w  #0x240, d3
    bsr.w  SceneCamera_InitializeCoordinateQuartet
    jsr  SceneMap_InitializeForeground.l
    jsr  SceneMap_InitializeBackground.l
    move.l  #0x70000, PlayerVelocityClampX.w
    move.l  #0x70000, PlayerVelocityClampY.w
    move.w  #0x24, ScenePrimarySequenceStep.w
    move.w  #0x1C, SceneSecondarySequenceStep.w
    move.b  #VDP_HScroll_PerTile+VDP_VScroll_WholePlane, VdpRegisterCache_ScrollModeValue.w
    move.b  #PlaneScroll_Auto, PlaneA_ScrollControlFlags.w
    move.b  #PlaneScroll_ManualHorizontal, PlaneB_ScrollControlFlags.w
    bsr.w  FlyingBattleship_InitializeScrollBands
    move.w  #0x180, PlayerLowerFallBoundaryY.w
    move.w  #0x8F, PlayerBoundaryLeftX.w
    move.w  #0x1B0, PlayerBoundaryRightX.w
    move.w  #0x40, PlayerBoundaryTopY.w
    move.w  #0x1C0, PlayerBoundaryBottomY.w
    bsr.w  SceneCamera_ClearPlaneAVelocities
    bsr.w  SceneCamera_ClearPlaneBVelocities
    move.l  #0x2400000, SceneCamera_PlaneB_Y.w
    move.l  #0x2400000, MapCamera_PlaneB_Y.w
    clr.w  FlyingBattleship_PlaneBTransitionLatch.w
    move.w  #ObjectSelector_WallReboundSpinDefeat, AuxiliaryObjectRecord.w
    move.l  #FlyingBattleshipObjectPlacementList, ObjectPlacementListCursor.w
    jsr  Palette_LoadStageSecondaryTriple.l
    cmpi.w  #GameState_AttractGameplay, GameStateTableOffset.w
    beq.ps  FlyingBattleship_LoadAlternateDone
    move.b  #Song_FlyingBattleship, DeferredSoundCommand.w
    move.w  #0x12, DeferredSoundDelay.w
FlyingBattleship_LoadAlternateDone:
    rts
/*
 * @input D1.w residual value clamped on the no-active-player auto-follow path;
 *           no stored scene value uses it; normal gameplay has active players
 * @trash A0 A1 A5 D0 D1 D2 D3 D4 D6 D7
 * @effect primary then secondary phase work; camera velocities/coordinates,
 *         scene scratch/player constraints, collision shadow and DMA records,
 *         deferred command publication, sound queue and stage-clear request
 * @note A2-A4/A6/D5 preserved; no public CCR result or direct hardware writes.
 *       Primary offsets $00..$4C and secondary $00..$34 step by 4. Alternate
 *       entry starts $24/$1C, not the clear-delay phase. Active players and
 *       valid map/metatile/HScroll/DMA arenas are required for scene updates.
 */
FlyingBattleship_Update:
    bsr.ps  FlyingBattleship_DispatchPrimaryPhase
    bra.w  FlyingBattleship_DispatchSecondaryPhase
FlyingBattleship_DispatchPrimaryPhase:
    move.w  ScenePrimarySequenceStep.w, d0
    asr.w  #0x1, d0
    lea.l  FlyingBattleship_PrimaryScenePhaseTable(pc, d0.w), a0
    adda.w  (a0), a0
    jmp  (a0)

FlyingBattleship_PrimaryScenePhaseTable:
    /* Four-byte phase step -> two-byte slot-relative displacement row. */
    .2byte  FlyingBattleship_PrimaryPhase_InitialAscent-. /* phase $00 */
    .2byte  FlyingBattleship_PrimaryPhase_InitialDescent-. /* phase $04 */
    .2byte  FlyingBattleship_PrimaryPhase_TimedDescent-. /* phase $08 */
    .2byte  FlyingBattleship_PrimaryPhase_StaticBackgroundDescent-. /* phase $0C */
    .2byte  FlyingBattleship_PrimaryPhase_ShakeHold-. /* phase $10 */
    .2byte  FlyingBattleship_PrimaryPhase_LowerAreaDescent-. /* phase $14 */
    .2byte  FlyingBattleship_PrimaryPhase_LowerAreaCommandWait-. /* phase $18 */
    .2byte  FlyingBattleship_PrimaryPhase_LowerAreaVerticalDescent-. /* phase $1C */
    .2byte  FlyingBattleship_PrimaryPhase_LowerAreaEventWait-. /* phase $20 */
    .2byte  FlyingBattleship_PrimaryPhase_LowerAreaSecondCommandWait-. /* phase $24 */
    .2byte  FlyingBattleship_PrimaryPhase_HorizontalApproach-. /* phase $28 */
    .2byte  FlyingBattleship_PrimaryPhase_HorizontalEventWait-. /* phase $2C */
    .2byte  FlyingBattleship_PrimaryPhase_HorizontalAdvance-. /* phase $30 */
    .2byte  FlyingBattleship_PrimaryPhase_FinaleApproach-. /* phase $34 */
    .2byte  FlyingBattleship_PrimaryPhase_PlayerAttachment-. /* phase $38 */
    .2byte  FlyingBattleship_PrimaryPhase_PlayerDrivenVerticalReturn-. /* phase $3C */
    .2byte  FlyingBattleship_PrimaryPhase_PlaneBCrossing-. /* phase $40 */
    .2byte  FlyingBattleship_PrimaryPhase_VerticalReturnCompletion-. /* phase $44 */
    .2byte  FlyingBattleship_PrimaryPhase_StageClearDelay-. /* phase $48 */
    .2byte  FlyingBattleship_PrimaryPhase_StageComplete-. /* phase $4C */

FlyingBattleship_PrimaryPhase_InitialAscent:
    cmpi.l  #0x5800000, MapCamera_PlaneA_Y.w
    bge.ps  FlyingBattleship_CompleteInitialAscent
    bsr.w  FlyingBattleship_WriteColumnScrollBuffer
    bsr.w  FlyingBattleship_DecayScreenShake
    addi.l  #0x100, FlyingBattleship_OpeningInnerVelocityY.w
    cmpi.l  #0xC000, FlyingBattleship_OpeningInnerVelocityY.w
    blt.ps  FlyingBattleship_ApplyInitialAscentVelocity
    move.l  #0xC000, FlyingBattleship_InnerVelocityCenterY.w
    bsr.w  FlyingBattleship_OscillateInnerScrollVelocity
FlyingBattleship_ApplyInitialAscentVelocity:
    move.l  FlyingBattleship_OpeningInnerVelocityY.w, d0
    add.l  d0, FlyingBattleship_OpeningInnerScrollY.w
    move.l  FlyingBattleship_OpeningInnerVelocityY.w, MapCamera_PlaneA_VelocityY.w
    move.l  FlyingBattleship_OpeningInnerVelocityY.w, SceneCamera_PlaneA_VelocityY.w
    rts
FlyingBattleship_CompleteInitialAscent:
    addq.w  #0x4, ScenePrimarySequenceStep.w
    move.w  #0x1, FlyingBattleship_PlaneBTransitionLatch.w
    bsr.w  ActivePlayerRecords_DisableCameraLink
    move.l  #-0x4000, d0
    move.l  d0, FlyingBattleship_OpeningOuterVelocityY.w
    add.l  d0, FlyingBattleship_OpeningInnerVelocityY.w
    add.l  d0, FlyingBattleship_InnerVelocityCenterY.w
    move.l  #0x18, FlyingBattleship_OuterDecelerationY.w
FlyingBattleship_PrimaryPhase_InitialDescent:
    cmpi.l  #0x3000000, MapCamera_PlaneA_Y.w
    ble.ps  FlyingBattleship_CompleteInitialDescent
    bsr.w  FlyingBattleship_QueueScrollingBackgroundRowPair
    bsr.w  FlyingBattleship_WriteColumnScrollBuffer
    bsr.w  FlyingBattleship_QueueCameraYAnimatedFourBlockStrip
    bsr.w  FlyingBattleship_DecelerateOuterScrollVelocity
    subi.l  #0x40, FlyingBattleship_InnerVelocityCenterY.w
    cmpi.l  #-0x4000, FlyingBattleship_InnerVelocityCenterY.w
    bgt.ps  FlyingBattleship_UpdateInitialDescentMotion
    move.l  #-0x4000, FlyingBattleship_InnerVelocityCenterY.w
FlyingBattleship_UpdateInitialDescentMotion:
    bsr.w  FlyingBattleship_OscillateInnerScrollVelocity
    move.l  FlyingBattleship_OpeningInnerVelocityY.w, d0
    add.l  d0, FlyingBattleship_OpeningInnerScrollY.w
    move.l  FlyingBattleship_OpeningOuterVelocityY.w, d0
    add.l  d0, FlyingBattleship_OpeningOuterScrollY.w
    move.l  FlyingBattleship_OpeningInnerVelocityY.w, MapCamera_PlaneA_VelocityY.w
    move.l  FlyingBattleship_OpeningInnerVelocityY.w, SceneCamera_PlaneA_VelocityY.w
    rts
FlyingBattleship_CompleteInitialDescent:
    addq.w  #0x4, ScenePrimarySequenceStep.w
    move.l  #0x0, FlyingBattleship_InnerVelocityCenterY.w
    move.l  FlyingBattleship_OpeningInnerScrollY.w, SceneCamera_PlaneA_Y.w
    move.w  #0x410, FlyingBattleship_PhaseCountdown.w
FlyingBattleship_PrimaryPhase_TimedDescent:
    subq.w  #0x1, FlyingBattleship_PhaseCountdown.w
    beq.ps  FlyingBattleship_CompleteTimedDescent
    bsr.w  FlyingBattleship_QueueScrollingBackgroundRowPair
    bsr.w  FlyingBattleship_WriteColumnScrollBuffer
    bsr.w  FlyingBattleship_QueueCameraYAnimatedFourBlockStrip
    addi.l  #0x1, FlyingBattleship_OuterDecelerationY.w
    cmpi.l  #0x400, FlyingBattleship_OuterDecelerationY.w
    blt.ps  FlyingBattleship_UpdateTimedDescentMotion
    move.l  #0x400, FlyingBattleship_OuterDecelerationY.w
FlyingBattleship_UpdateTimedDescentMotion:
    bsr.w  FlyingBattleship_DecelerateOuterScrollVelocity
    bsr.w  FlyingBattleship_OscillateInnerScrollVelocity
    move.l  FlyingBattleship_OpeningInnerVelocityY.w, d0
    add.l  d0, FlyingBattleship_OpeningInnerScrollY.w
    move.l  FlyingBattleship_OpeningOuterVelocityY.w, d0
    add.l  d0, FlyingBattleship_OpeningOuterScrollY.w
    move.l  FlyingBattleship_OpeningInnerVelocityY.w, MapCamera_PlaneA_VelocityY.w
    move.l  FlyingBattleship_OpeningInnerVelocityY.w, SceneCamera_PlaneA_VelocityY.w
    rts
FlyingBattleship_CompleteTimedDescent:
    addq.w  #0x4, ScenePrimarySequenceStep.w
    move.w  #0x1, FlyingBattleship_PlaneBTransitionLatch.w
    move.w  FlyingBattleship_OpeningOuterScrollY.w, FlyingBattleship_OpeningScrollStopY.w
    subi.w  #0x200, FlyingBattleship_OpeningScrollStopY.w
FlyingBattleship_PrimaryPhase_StaticBackgroundDescent:
    move.w  FlyingBattleship_OpeningOuterScrollY.w, d0
    cmp.w  FlyingBattleship_OpeningScrollStopY.w, d0
    ble.ps  FlyingBattleship_CompleteStaticBackgroundDescent
    bsr.w  FlyingBattleship_QueueStaticBackgroundRowPair
    bsr.w  FlyingBattleship_WriteColumnScrollBuffer
    bsr.w  FlyingBattleship_QueueCameraYAnimatedFourBlockStrip
    bsr.w  FlyingBattleship_DecelerateOuterScrollVelocity
    bsr.w  FlyingBattleship_OscillateInnerScrollVelocity
    move.l  FlyingBattleship_OpeningInnerVelocityY.w, d0
    add.l  d0, FlyingBattleship_OpeningInnerScrollY.w
    move.l  FlyingBattleship_OpeningOuterVelocityY.w, d0
    add.l  d0, FlyingBattleship_OpeningOuterScrollY.w
    move.l  FlyingBattleship_OpeningInnerVelocityY.w, MapCamera_PlaneA_VelocityY.w
    move.l  FlyingBattleship_OpeningInnerVelocityY.w, SceneCamera_PlaneA_VelocityY.w
    rts
FlyingBattleship_CompleteStaticBackgroundDescent:
    addq.w  #0x4, ScenePrimarySequenceStep.w
    clr.b  VdpRegisterCache_ScrollModeValue.w
    clr.b  PlaneA_ScrollControlFlags.w
    clr.w  FlyingBattleship_UseShortForegroundRows.w
    move.l  #0x6000000, MapCamera_PlaneA_X.w
    move.l  MapCamera_PlaneA_X.w, SceneCamera_PlaneA_X.w
    move.w  #0x400, FlyingBattleship_PhaseCountdown.w
FlyingBattleship_PrimaryPhase_ShakeHold:
    subq.w  #0x1, FlyingBattleship_PhaseCountdown.w
    beq.ps  FlyingBattleship_CompleteShakeHold
    bsr.w  FlyingBattleship_QueueCameraYAnimatedFourBlockStrip
    bsr.w  FlyingBattleship_OscillateInnerScrollVelocity
    move.l  FlyingBattleship_OpeningInnerVelocityY.w, MapCamera_PlaneA_VelocityY.w
    move.l  FlyingBattleship_OpeningInnerVelocityY.w, SceneCamera_PlaneA_VelocityY.w
    rts
FlyingBattleship_CompleteShakeHold:
    addq.w  #0x4, ScenePrimarySequenceStep.w
    move.w  #0x1, FlyingBattleship_PlaneBTransitionLatch.w
    bsr.w  FlyingBattleship_ClearActivePlayerField86Bit0
    clr.b  FlyingBattleship_Player1LowerAreaLatched.w
    clr.b  FlyingBattleship_Player2LowerAreaLatched.w
    move.b  #0xDA, d0
    jsr  SoundCommandQueue_Enqueue.l
FlyingBattleship_PrimaryPhase_LowerAreaDescent:
    cmpi.l  #0x7000000, MapCamera_PlaneA_Y.w
    bge.ps  FlyingBattleship_EnterLowerArea
    bsr.w  FlyingBattleship_ApplyLowerAreaPlayerConstraint
    bsr.w  FlyingBattleship_QueueCameraYAnimatedFourBlockStrip
    move.l  #0x400, d0
    add.l  d0, SceneCamera_PlaneA_VelocityY.w
    add.l  d0, MapCamera_PlaneA_VelocityY.w
    cmpi.l  #0x70000, SceneCamera_PlaneA_VelocityY.w
    blt.ps  FlyingBattleship_LowerAreaDescentReturn
    move.l  #0x70000, SceneCamera_PlaneA_VelocityY.w
    move.l  #0x70000, MapCamera_PlaneA_VelocityY.w
FlyingBattleship_LowerAreaDescentReturn:
    rts
FlyingBattleship_EnterLowerArea:
    addq.w  #0x4, ScenePrimarySequenceStep.w
    move.l  #0x7000000, MapCamera_PlaneA_Y.w
    lea.l  FlyingBattleship_LowerAreaEntryResourceCommands(pc), a0
    .if GH_PERF == 0
    nop
    .endif
    jsr  CommandStream_Setup.l
    move.w  #0x1000, MapCamera_PlaneA_X.w
    move.w  #0x600, MapCamera_PlaneA_Y.w
    move.l  MapCamera_PlaneA_X.w, SceneCamera_PlaneA_X.w
    move.l  MapCamera_PlaneA_Y.w, SceneCamera_PlaneA_Y.w
    bsr.w  SceneCamera_ClearPlaneAVelocities
FlyingBattleship_PrimaryPhase_LowerAreaCommandWait:
    tst.w  CommandInterpreterControl.w
    bne.w  FlyingBattleship_ApplyLowerAreaPlayerConstraint
    addq.w  #0x4, ScenePrimarySequenceStep.w
    moveq  #0, d0
    move.l  #-0x64000, d1
    bsr.w  SceneCamera_SetPlaneAVelocities
    move.b  #0xDA, d0
    jsr  SoundCommandQueue_Enqueue.l
FlyingBattleship_PrimaryPhase_LowerAreaVerticalDescent:
    cmpi.l  #0x2200000, MapCamera_PlaneA_Y.w
    ble.ps  FlyingBattleship_ReachLowerAreaY0220
    bsr.w  FlyingBattleship_ApplyLowerAreaPlayerConstraint
    bsr.w  FlyingBattleship_QueueVisibleVerticalTileColumn
    addi.l  #0x400, SceneCamera_PlaneA_VelocityY.w
    addi.l  #0x400, MapCamera_PlaneA_VelocityY.w
    rts
FlyingBattleship_ReachLowerAreaY0220:
    addq.w  #0x4, ScenePrimarySequenceStep.w
    bset  #SceneEvent_RequestBit, SceneEventFlags.w
    bclr  #SceneEvent_FixedCameraBit, SceneEventFlags.w
    bsr.w  SceneCamera_ClearPlaneAVelocities
    move.l  #0x2200000, MapCamera_PlaneA_Y.w
    move.l  #0x2200000, SceneCamera_PlaneA_Y.w
    lea.l  FlyingBattleship_LowerAreaTransitionResourceCommands(pc), a0
    .if GH_PERF == 0
    nop
    .endif
    jsr  CommandStream_Setup.l
    bsr.w  FlyingBattleship_SetActivePlayerField86Bit0
    bsr.w  ActivePlayerRecords_EnableCameraLink
FlyingBattleship_PrimaryPhase_LowerAreaEventWait:
    tst.w  CommandInterpreterControl.w
    bne.ps  FlyingBattleship_ContinueVerticalTileColumn
    tst.b  SceneEventFlags.w
    bpl.ps  FlyingBattleship_BeginSecondLowerAreaCommand
FlyingBattleship_ContinueVerticalTileColumn:
    bra.w  FlyingBattleship_QueueVisibleVerticalTileColumn
FlyingBattleship_BeginSecondLowerAreaCommand:
    addq.w  #0x4, ScenePrimarySequenceStep.w
    lea.l  FlyingBattleship_LowerAreaFollowupResourceCommands(pc), a0
    .if GH_PERF == 0
    nop
    .endif
    jsr  CommandStream_Setup.l
    bsr.w  SceneCamera_ClearPlaneAVelocities
FlyingBattleship_PrimaryPhase_LowerAreaSecondCommandWait:
    tst.w  CommandInterpreterControl.w
    bne.w  FlyingBattleship_QueueVisibleVerticalTileColumn
    addq.w  #0x4, ScenePrimarySequenceStep.w
    move.w  #StageEntryOption_Alternate, StageEntryOption.w
    move.w  StageEntryOption.w, FlyingBattleshipPersistentEntryOption.w
    bsr.w  SceneCamera_ClearPlaneAVelocities
    move.l  SceneCamera_PlaneA_X.w, MapCamera_PlaneA_X.w
    subi.l  #0x400000, MapCamera_PlaneA_X.w
FlyingBattleship_PrimaryPhase_HorizontalApproach:
    cmpi.l  #0x13400000, SceneCamera_PlaneA_X.w
    bge.ps  FlyingBattleship_ReachHorizontalCameraX1340
    bsr.w  SceneCamera_UpdateAutoFollow
    bra.w  FlyingBattleship_QueueVisibleVerticalTileColumn
FlyingBattleship_ReachHorizontalCameraX1340:
    addq.w  #0x4, ScenePrimarySequenceStep.w
    move.l  #0x13400000, SceneCamera_PlaneA_X.w
    move.l  #0x13000000, MapCamera_PlaneA_X.w
    bset  #SceneEvent_RequestBit, SceneEventFlags.w
    bclr  #SceneEvent_FixedCameraBit, SceneEventFlags.w
    bsr.w  SceneCamera_ClearPlaneAVelocities
    lea.l  FlyingBattleship_HorizontalTransitionResourceCommands(pc), a0
    .if GH_PERF == 0
    nop
    .endif
    jsr  CommandStream_Setup.l
FlyingBattleship_PrimaryPhase_HorizontalEventWait:
    tst.b  SceneEventFlags.w
    bmi.ps  FlyingBattleship_WaitForHorizontalEventReturn
    tst.w  CommandInterpreterControl.w
    beq.ps  FlyingBattleship_CompleteHorizontalEventWait
FlyingBattleship_WaitForHorizontalEventReturn:
    rts
FlyingBattleship_CompleteHorizontalEventWait:
    addq.w  #0x4, ScenePrimarySequenceStep.w
FlyingBattleship_PrimaryPhase_HorizontalAdvance:
    cmpi.l  #0x15400000, SceneCamera_PlaneA_X.w
    bge.ps  FlyingBattleship_ReachHorizontalCameraX1540
    bsr.w  SceneCamera_UpdateAutoFollow
    bra.w  FlyingBattleship_QueueVisibleHorizontalTileRow
FlyingBattleship_ReachHorizontalCameraX1540:
    addq.w  #0x4, ScenePrimarySequenceStep.w
    move.l  #0x15400000, SceneCamera_PlaneA_X.w
    move.l  #0x15000000, MapCamera_PlaneA_X.w
    move.w  #ObjectSelector_FlyingBattleshipFinale, AuxiliaryObjectRecord.w
    move.l  #0x20000, d0
    moveq  #0, d1
    bsr.w  SceneCamera_SetPlaneAVelocities
FlyingBattleship_PrimaryPhase_FinaleApproach:
    cmpi.l  #0x16800000, SceneCamera_PlaneA_X.w
    blt.w  FlyingBattleship_QueueVisibleHorizontalTileRow
    addq.w  #0x4, ScenePrimarySequenceStep.w
    move.l  #0x16800000, SceneCamera_PlaneA_X.w
    move.l  #0x16400000, MapCamera_PlaneA_X.w
    bset  #SceneEvent_RequestBit, SceneEventFlags.w
    bclr  #SceneEvent_FixedCameraBit, SceneEventFlags.w
    bsr.w  SceneCamera_ClearPlaneAVelocities
    move.b  #VDP_HScroll_PerLine+VDP_VScroll_WholePlane, VdpRegisterCache_ScrollModeValue.w
    clr.w  FlyingBattleship_OrangeDefeatReady.w
FlyingBattleship_PrimaryPhase_PlayerAttachment:
    tst.w  FlyingBattleship_OrangeDefeatReady.w
    bne.ps  FlyingBattleship_BeginVerticalReturnSection
    bsr.w  FlyingBattleship_ArmActivePlayerInputProvider
    bsr.w  FlyingBattleship_ClampActivePlayerXDuringFallRespawnDelay
    bra.w  FlyingBattleship_UpdatePlayerAttachmentFlags
FlyingBattleship_BeginVerticalReturnSection:
    addq.w  #0x4, ScenePrimarySequenceStep.w
    move.w  #0x1, FlyingBattleship_PlaneBTransitionLatch.w
    bsr.w  ActivePlayerRecords_EnableCameraLink
    bsr.w  PlayerPair_SetEncounterTransitionLatch
    move.w  #0x120, d0
    move.w  #0x100, d1
    move.w  #0x0, d2
    jsr  PlayerSelect_PlaceActivePlayerRecords.l
    move.l  #0xE0000, PlayerVelocityClampY.w
    move.b  #SceneScroll_ForegroundPair, PlaneA_ScrollControlFlags.w
    move.l  #0xA000000, MapCamera_PlaneA_X.w
    move.l  #0xA000000, SceneCamera_PlaneA_X.w
    move.l  #0x1000000, MapCamera_PlaneA_Y.w
    move.l  #0x1000000, SceneCamera_PlaneA_Y.w
    bsr.w  SceneCamera_ClearPlaneAVelocities
    bclr  #SceneEvent_RequestBit, SceneEventFlags.w
    move.b  #0xD8, d0
    jsr  SoundCommandQueue_Enqueue.l
FlyingBattleship_PrimaryPhase_PlayerDrivenVerticalReturn:
    cmpi.l  #0x6000000, MapCamera_PlaneA_Y.w
    blt.w  FlyingBattleship_UpdatePlaneAAndMapVerticalVelocityFromPlayers
    addq.w  #0x4, ScenePrimarySequenceStep.w
    clr.l  MapCamera_PlaneA_VelocityY.w
FlyingBattleship_PrimaryPhase_PlaneBCrossing:
    cmpi.l  #0x8000000, MapCamera_PlaneB_Y.w
    blt.ps  FlyingBattleship_ContinuePlayerDrivenPlaneAVelocity
    move.l  SceneCamera_PlaneA_Y.w, d0
    move.l  d0, d1
    sub.l  SceneCamera_PlaneA_VelocityY.w, d0
    eor.l  d0, d1
    btst  #0x19, d1
    bne.ps  FlyingBattleship_CompletePlaneBVerticalCrossing
FlyingBattleship_ContinuePlayerDrivenPlaneAVelocity:
    bra.w  FlyingBattleship_UpdatePlaneAVerticalVelocityFromPlayers
FlyingBattleship_CompletePlaneBVerticalCrossing:
    addq.w  #0x4, ScenePrimarySequenceStep.w
FlyingBattleship_PrimaryPhase_VerticalReturnCompletion:
    cmpi.l  #0x7200000, MapCamera_PlaneA_Y.w
    blt.w  FlyingBattleship_UpdatePlaneAAndMapVerticalVelocityFromPlayers
    addq.w  #0x4, ScenePrimarySequenceStep.w
    move.w  #0x1, FlyingBattleship_PlaneBTransitionLatch.w
    move.l  #0x7200000, MapCamera_PlaneA_Y.w
    move.l  #0x7200000, SceneCamera_PlaneA_Y.w
    bsr.w  SceneCamera_ClearPlaneAVelocities
    move.w  #0x80, FlyingBattleship_PhaseCountdown.w
    move.b  #Sfx_PlayerJump, d0
    jsr  SoundCommandQueue_Enqueue.l
FlyingBattleship_PrimaryPhase_StageClearDelay:
    /* Unlike the opening waits, zero remains live; a negative result expires. */
    subq.w  #0x1, FlyingBattleship_PhaseCountdown.w
    bmi.ps  FlyingBattleship_CompleteStageClearDelay
    rts
FlyingBattleship_CompleteStageClearDelay:
    addq.w  #0x4, ScenePrimarySequenceStep.w
    bset  #StageClear_RequestBit, StageClearRequestFlags.w
FlyingBattleship_PrimaryPhase_StageComplete:
    rts
FlyingBattleship_DecayScreenShake:
    move.w  SceneFrameCounter.w, d0
    andi.w  #0x7F, d0
    bne.ps  FlyingBattleship_DecayHorizontalShake
    tst.w  FlyingBattleship_ShakeLevelY.w
    beq.ps  FlyingBattleship_DecayHorizontalShake
    subq.w  #0x1, FlyingBattleship_ShakeLevelY.w
FlyingBattleship_DecayHorizontalShake:
    andi.w  #0x3F, d0
    bne.ps  FlyingBattleship_ApplyScreenShake
    tst.w  FlyingBattleship_ShakeLevelX.w
    beq.ps  FlyingBattleship_ApplyScreenShake
    subq.w  #0x1, FlyingBattleship_ShakeLevelX.w
FlyingBattleship_ApplyScreenShake:
    move.w  FlyingBattleship_ShakeLevelX.w, ScreenShakeXCountdown.w
    move.w  FlyingBattleship_ShakeLevelY.w, ScreenShakeYCountdown.w
    rts
FlyingBattleship_ArmActivePlayerInputProvider:
    move.w  Player1EncounterTransitionField.w, d0
    or.w  Player2EncounterTransitionField.w, d0
    bpl.ps  FlyingBattleship_ArmActivePlayerInputProviderReturn
    btst  #ActivePlayer1Bit, ActivePlayerMask.w
    beq.ps  FlyingBattleship_ArmPlayer2InputProvider
    move.w  #PlayerInputProvider_EventControl, Player1InputProviderOffset.w
FlyingBattleship_ArmPlayer2InputProvider:
    btst  #ActivePlayer2Bit, ActivePlayerMask.w
    beq.ps  FlyingBattleship_ArmActivePlayerInputProviderReturn
    move.w  #PlayerInputProvider_EventControl, Player2InputProviderOffset.w
FlyingBattleship_ArmActivePlayerInputProviderReturn:
    rts
FlyingBattleship_ClampActivePlayerXDuringFallRespawnDelay:
    btst  #ActivePlayer1Bit, ActivePlayerMask.w
    beq.ps  FlyingBattleship_ClampPlayer2XDuringFallRespawnDelay
    cmpi.w  #PlayerState_FallRespawnDelay, Player1State.w
    bne.ps  FlyingBattleship_ClampPlayer2XDuringFallRespawnDelay
    move.w  #0x120, Player1ScreenX.w
FlyingBattleship_ClampPlayer2XDuringFallRespawnDelay:
    btst  #ActivePlayer2Bit, ActivePlayerMask.w
    beq.ps  FlyingBattleship_ClampActivePlayerXReturn
    cmpi.w  #PlayerState_FallRespawnDelay, Player2State.w
    bne.ps  FlyingBattleship_ClampActivePlayerXReturn
    move.w  #0x120, Player2ScreenX.w
FlyingBattleship_ClampActivePlayerXReturn:
    rts
FlyingBattleship_UpdatePlayerAttachmentFlags:
    bsr.ps  FlyingBattleship_UpdatePlayer2AttachmentFlag
    btst  #ActivePlayer1Bit, ActivePlayerMask.w
    beq.ps  FlyingBattleship_UpdatePlayerAttachmentFlagsReturn
    tst.w  Player1SurfaceContact.w
    beq.ps  FlyingBattleship_ClearPlayer1AttachmentFlag
    btst  #CollisionStatus_SolidSubjectBit, (Player1Record+recCollisionStatus).w
    bne.ps  FlyingBattleship_ClearPlayer1AttachmentFlag
    ori.w  #0x100, (Player1Record+recRenderState).w
    rts
FlyingBattleship_ClearPlayer1AttachmentFlag:
    andi.w  #0xFEFF, (Player1Record+recRenderState).w
FlyingBattleship_UpdatePlayerAttachmentFlagsReturn:
    rts
FlyingBattleship_UpdatePlayer2AttachmentFlag:
    btst  #ActivePlayer2Bit, ActivePlayerMask.w
    beq.ps  FlyingBattleship_UpdatePlayer2AttachmentFlagReturn
    tst.w  Player2SurfaceContact.w
    beq.ps  FlyingBattleship_ClearPlayer2AttachmentFlag
    btst  #CollisionStatus_SolidSubjectBit, (Player2Record+recCollisionStatus).w
    bne.ps  FlyingBattleship_ClearPlayer2AttachmentFlag
    ori.w  #0x100, (Player2Record+recRenderState).w
    rts
FlyingBattleship_ClearPlayer2AttachmentFlag:
    andi.w  #0xFEFF, (Player2Record+recRenderState).w
FlyingBattleship_UpdatePlayer2AttachmentFlagReturn:
    rts
FlyingBattleship_UpdatePlaneAAndMapVerticalVelocityFromPlayers:
    jsr  SceneCamera_GetActivePlayerCenter(pc)
    .if GH_PERF == 0
    nop
    .endif
    subi.w  #0x120, d1
    bgt.ps  FlyingBattleship_StorePlaneAAndMapVerticalVelocity
    moveq  #0, d1
FlyingBattleship_StorePlaneAAndMapVerticalVelocity:
    move.w  d1, SceneCamera_PlaneA_VelocityY.w
    move.w  d1, MapCamera_PlaneA_VelocityY.w
    rts
FlyingBattleship_UpdatePlaneAVerticalVelocityFromPlayers:
    jsr  SceneCamera_GetActivePlayerCenter(pc)
    .if GH_PERF == 0
    nop
    .endif
    subi.w  #0x120, d1
    bgt.ps  FlyingBattleship_StorePlaneAVerticalVelocity
    moveq  #0, d1
FlyingBattleship_StorePlaneAVerticalVelocity:
    move.w  d1, SceneCamera_PlaneA_VelocityY.w
    rts
FlyingBattleship_OscillateInnerScrollVelocity:
    /* Ping-pong at center +/- $4000, stepping $100; direction stores 0 or 4. */
    move.l  FlyingBattleship_InnerVelocityCenterY.w, d0
    tst.w  FlyingBattleship_InnerVelocityDirection.w
    bne.ps  FlyingBattleship_OscillateTowardUpperBound
    subi.l  #0x4000, d0
    subi.l  #0x100, FlyingBattleship_OpeningInnerVelocityY.w
    cmp.l  FlyingBattleship_OpeningInnerVelocityY.w, d0
    blt.ps  FlyingBattleship_OscillateVerticalVelocityReturn
    move.l  d0, FlyingBattleship_OpeningInnerVelocityY.w
    move.w  #0x4, FlyingBattleship_InnerVelocityDirection.w
FlyingBattleship_OscillateVerticalVelocityReturn:
    rts
FlyingBattleship_OscillateTowardUpperBound:
    addi.l  #0x4000, d0
    addi.l  #0x100, FlyingBattleship_OpeningInnerVelocityY.w
    cmp.l  FlyingBattleship_OpeningInnerVelocityY.w, d0
    bgt.s  FlyingBattleship_OscillateVerticalVelocityReturn
    move.l  d0, FlyingBattleship_OpeningInnerVelocityY.w
    move.w  #0x0, FlyingBattleship_InnerVelocityDirection.w
    rts
FlyingBattleship_DecelerateOuterScrollVelocity:
    /* Full 16.16 subtraction, signed floor -16 pixels/update. */
    move.l  FlyingBattleship_OpeningOuterVelocityY.w, d0
    sub.l  FlyingBattleship_OuterDecelerationY.w, d0
    cmpi.l  #-0x100000, d0
    bgt.ps  FlyingBattleship_StoreClampedBackgroundVelocity
    move.l  #-0x100000, d0
FlyingBattleship_StoreClampedBackgroundVelocity:
    move.l  d0, FlyingBattleship_OpeningOuterVelocityY.w
    rts
FlyingBattleship_QueueScrollingBackgroundRowPair:
    move.w  FlyingBattleship_OpeningOuterScrollY.w, d2
    andi.w  #0x1E0, d2
    cmp.w  FlyingBattleship_LastOpeningTileRow.w, d2
    beq.ps  FlyingBattleship_QueueScrollingBackgroundRowPairReturn
    move.w  d2, FlyingBattleship_LastOpeningTileRow.w
    lsr.w  #0x4, d2
    move.w  d2, d3
    andi.w  #0x2, d3
    moveq  #-1, d0
    move.w  FlyingBattleship_OpeningRowSourceByParity(pc, d3.w), d0
    move.w  FlyingBattleship_OpeningRowVramDestinations(pc, d2.w), d1
    jsr  VdpDmaQueue_Append4x4BlockWithShadow.l
    addi.w  #0x20, d0
    addq.w  #0x8, d1
    jmp  VdpDmaQueue_Append4x4BlockWithShadow.l
FlyingBattleship_QueueScrollingBackgroundRowPairReturn:
    rts

/*
 * Two signed RAM metatile pointers selected by tile-row parity, then sixteen
 * encoded Plane-A destinations. AppendWithShadow also publishes collision cells.
 */
FlyingBattleship_OpeningRowSourceByParity:
    .2byte  0x40A0,0x4020

FlyingBattleship_OpeningRowVramDestinations:
    .2byte  0xD000,0xD200,0xD400,0xD600,0xD800,0xDA00,0xDC00,0xDE00
    .2byte  0xC000,0xC200,0xC400,0xC600,0xC800,0xCA00,0xCC00,0xCE00

FlyingBattleship_QueueStaticBackgroundRowPair:
    move.w  FlyingBattleship_OpeningOuterScrollY.w, d2
    andi.w  #0x1E0, d2
    cmp.w  FlyingBattleship_LastOpeningTileRow.w, d2
    beq.ps  FlyingBattleship_QueueStaticBackgroundRowPairReturn
    move.w  d2, FlyingBattleship_LastOpeningTileRow.w
    lsr.w  #0x4, d2
    move.l  #SceneMap_ForegroundMetatileDefinitions, d0
    move.w  FlyingBattleship_OpeningRowVramDestinations(pc, d2.w), d1
    jsr  VdpDmaQueue_Append4x4BlockWithShadow.l
    addq.w  #0x8, d1
    jmp  VdpDmaQueue_Append4x4BlockWithShadow.l
FlyingBattleship_QueueStaticBackgroundRowPairReturn:
    rts
FlyingBattleship_QueueCameraYAnimatedFourBlockStrip:
    move.w  SceneCamera_PlaneA_Y.w, d0
    cmpi.w  #0x3A0, d0
    bge.ps  FlyingBattleship_QueueAnimatedStripReturn
    cmpi.w  #0x2C0, d0
    bge.ps  FlyingBattleship_SelectAnimatedStripFrame
FlyingBattleship_QueueAnimatedStripReturn:
    rts
FlyingBattleship_SelectAnimatedStripFrame:
    move.w  SceneFrameCounter.w, d2
    btst  #0x0, d2
    bne.ps  FlyingBattleship_QueueAlternateAnimatedStripFrame
    andi.w  #0x2, d2
    moveq  #-1, d0
    move.w  #GameVram_PlaneA+0x810, d1
    move.w  FlyingBattleship_AnimatedStripSourcePair_ForVramC810(pc, d2.w), d0
    jsr  VdpDmaQueue_Append4x4Block.l
    addq.w  #0x8, d1
    addi.w  #0x20, d0
    jsr  VdpDmaQueue_Append4x4Block.l
    addq.w  #0x8, d1
    addi.w  #0x20, d0
    jsr  VdpDmaQueue_Append4x4Block.l
    addq.w  #0x8, d1
    addi.w  #0x20, d0
    jmp  VdpDmaQueue_Append4x4Block.l
FlyingBattleship_QueueAlternateAnimatedStripFrame:
    andi.w  #0x2, d2
    moveq  #-1, d0
    move.w  #GameVram_PlaneA+0xA10, d1
    move.w  FlyingBattleship_AnimatedStripSourcePair_ForVramCA10(pc, d2.w), d0
    jsr  VdpDmaQueue_Append4x4Block.l
    addq.w  #0x8, d1
    addi.w  #0x20, d0
    jsr  VdpDmaQueue_Append4x4Block.l
    addq.w  #0x8, d1
    addi.w  #0x20, d0
    jsr  VdpDmaQueue_Append4x4Block.l
    addq.w  #0x8, d1
    addi.w  #0x20, d0
    jmp  VdpDmaQueue_Append4x4Block.l

FlyingBattleship_AnimatedStripSourcePair_ForVramC810:
    .2byte  0x41E0,0x43C0

FlyingBattleship_AnimatedStripSourcePair_ForVramCA10:
    .2byte  0x42C0,0x44C0

FlyingBattleship_QueueVisibleVerticalTileColumn:
    move.w  SceneCamera_PlaneA_X.w, d0
    cmpi.w  #0x1080, d0
    blt.ps  FlyingBattleship_QueueVerticalTileBands
    rts
FlyingBattleship_QueueVerticalTileBands:
    moveq  #-1, d0
    move.w  #0xC008, d1
    move.w  SceneFrameCounter.w, d2
    andi.w  #0x2, d2
    move.w  SceneCamera_PlaneA_Y.w, d3
    bsr.w  FlyingBattleship_QueueVerticalBandY240To320
    addi.w  #0x200, d1
    bsr.w  FlyingBattleship_QueueVerticalBandY260To340
    addi.w  #0x200, d1
    bsr.ps  FlyingBattleship_QueueVerticalBandY280To360
    addi.w  #0x200, d1
    bsr.ps  FlyingBattleship_QueueVerticalBandY2A0To380
    addi.w  #0x200, d1
    bsr.ps  FlyingBattleship_QueueVerticalBandY2C0To3A0
    addi.w  #0x200, d1
    cmpi.w  #0x2E0, d3
    blt.ps  FlyingBattleship_QueueVisibleVerticalTileColumnReturn
    cmpi.w  #0x3C0, d3
    bge.ps  FlyingBattleship_QueueVisibleVerticalTileColumnReturn
    move.w  FlyingBattleship_VerticalBandTileSourcePair_Y2E0To3C0(pc, d2.w), d0
    jmp  VdpDmaQueue_Append4x4Block.l
FlyingBattleship_QueueVisibleVerticalTileColumnReturn:
    rts

FlyingBattleship_VerticalBandTileSourcePair_Y2E0To3C0:
    .2byte  0x5980,0x4000

FlyingBattleship_QueueVerticalBandY2C0To3A0:
    cmpi.w  #0x2C0, d3
    blt.ps  FlyingBattleship_QueueVerticalBandY2C0To3A0Return
    cmpi.w  #0x3A0, d3
    bge.ps  FlyingBattleship_QueueVerticalBandY2C0To3A0Return
    move.w  FlyingBattleship_VerticalBandTileSourcePair_Y2C0To3A0(pc, d2.w), d0
    jmp  VdpDmaQueue_Append4x4Block.l
FlyingBattleship_QueueVerticalBandY2C0To3A0Return:
    rts

FlyingBattleship_VerticalBandTileSourcePair_Y2C0To3A0:
    .2byte  0x58C0,0x58A0

FlyingBattleship_QueueVerticalBandY2A0To380:
    cmpi.w  #0x2A0, d3
    blt.ps  FlyingBattleship_QueueVerticalBandY2A0To380Return
    cmpi.w  #0x380, d3
    bge.ps  FlyingBattleship_QueueVerticalBandY2A0To380Return
    move.w  FlyingBattleship_VerticalBandTileSourcePair_Y2A0To380(pc, d2.w), d0
    jmp  VdpDmaQueue_Append4x4Block.l
FlyingBattleship_QueueVerticalBandY2A0To380Return:
    rts

FlyingBattleship_VerticalBandTileSourcePair_Y2A0To380:
    .2byte  0x57C0,0x57A0

FlyingBattleship_QueueVerticalBandY280To360:
    cmpi.w  #0x280, d3
    blt.ps  FlyingBattleship_QueueVerticalBandY280To360Return
    cmpi.w  #0x360, d3
    bge.ps  FlyingBattleship_QueueVerticalBandY280To360Return
    move.w  FlyingBattleship_VerticalBandTileSourcePair_Y280To360(pc, d2.w), d0
    jmp  VdpDmaQueue_Append4x4Block.l
FlyingBattleship_QueueVerticalBandY280To360Return:
    rts

FlyingBattleship_VerticalBandTileSourcePair_Y280To360:
    .2byte  0x5680,0x5660

FlyingBattleship_QueueVerticalBandY260To340:
    cmpi.w  #0x260, d3
    blt.ps  FlyingBattleship_QueueVerticalBandY260To340Return
    cmpi.w  #0x340, d3
    bge.ps  FlyingBattleship_QueueVerticalBandY260To340Return
    move.w  FlyingBattleship_VerticalBandTileSourcePair_Y260To340(pc, d2.w), d0
    jmp  VdpDmaQueue_Append4x4Block.l
FlyingBattleship_QueueVerticalBandY260To340Return:
    rts

FlyingBattleship_VerticalBandTileSourcePair_Y260To340:
    .2byte  0x5560,0x5540

FlyingBattleship_QueueVerticalBandY240To320:
    cmpi.w  #0x240, d3
    blt.ps  FlyingBattleship_QueueVerticalBandY240To320Return
    cmpi.w  #0x320, d3
    bge.ps  FlyingBattleship_QueueVerticalBandY240To320Return
    move.w  FlyingBattleship_VerticalBandTileSourcePair_Y240To320(pc, d2.w), d0
    jmp  VdpDmaQueue_Append4x4Block.l
FlyingBattleship_QueueVerticalBandY240To320Return:
    rts

FlyingBattleship_VerticalBandTileSourcePair_Y240To320:
    .2byte  0x5420,0x5400

FlyingBattleship_QueueVisibleHorizontalTileRow:
    moveq  #-1, d0
    move.w  SceneFrameCounter.w, d2
    move.w  #0xC430, d1
    btst  #0x0, d2
    beq.ps  FlyingBattleship_QueueHorizontalTileBands
    move.w  #0xC830, d1
FlyingBattleship_QueueHorizontalTileBands:
    andi.w  #0x2, d2
    move.w  SceneCamera_PlaneA_X.w, d3
    bsr.w  FlyingBattleship_QueueHorizontalBandX1380To14E0
    addq.w  #0x8, d1
    bsr.w  FlyingBattleship_QueueHorizontalBandX13A0To1500
    addq.w  #0x8, d1
    bsr.w  FlyingBattleship_QueueHorizontalBandX13C0To1520
    addq.w  #0x8, d1
    bsr.w  FlyingBattleship_QueueHorizontalBandX13E0To1540
    addq.w  #0x8, d1
    bsr.w  FlyingBattleship_QueueHorizontalBandX1400To1560
    addq.w  #0x8, d1
    bsr.ps  FlyingBattleship_QueueHorizontalBandX1420To1580
    addq.w  #0x8, d1
    bsr.ps  FlyingBattleship_QueueHorizontalBandX1440To15A0
    addq.w  #0x8, d1
    bsr.ps  FlyingBattleship_QueueHorizontalBandX1460To15C0
    addq.w  #0x8, d1
    bsr.ps  FlyingBattleship_QueueHorizontalBandX1480To15E0
    addq.w  #0x8, d1
    cmpi.w  #0x14A0, d3
    blt.ps  FlyingBattleship_QueueVisibleHorizontalTileRowReturn
    cmpi.w  #0x1600, d3
    bge.ps  FlyingBattleship_QueueVisibleHorizontalTileRowReturn
    move.w  FlyingBattleship_HorizontalRowTileSourcePair_X14A0To1600(pc, d2.w), d0
    jmp  VdpDmaQueue_Append4x4Block.l
FlyingBattleship_QueueVisibleHorizontalTileRowReturn:
    rts

FlyingBattleship_HorizontalRowTileSourcePair_X14A0To1600:
    .2byte  0x52C0,0x5180

FlyingBattleship_QueueHorizontalBandX1480To15E0:
    cmpi.w  #0x1480, d3
    blt.ps  FlyingBattleship_QueueHorizontalBandX1480To15E0Return
    cmpi.w  #0x15E0, d3
    bge.ps  FlyingBattleship_QueueHorizontalBandX1480To15E0Return
    move.w  FlyingBattleship_HorizontalRowTileSourcePair_X1480To15E0(pc, d2.w), d0
    jmp  VdpDmaQueue_Append4x4Block.l
FlyingBattleship_QueueHorizontalBandX1480To15E0Return:
    rts

FlyingBattleship_HorizontalRowTileSourcePair_X1480To15E0:
    .2byte  0x52A0,0x5160

FlyingBattleship_QueueHorizontalBandX1460To15C0:
    cmpi.w  #0x1460, d3
    blt.ps  FlyingBattleship_QueueHorizontalBandX1460To15C0Return
    cmpi.w  #0x15C0, d3
    bge.ps  FlyingBattleship_QueueHorizontalBandX1460To15C0Return
    move.w  FlyingBattleship_HorizontalRowTileSourcePair_X1460To15C0(pc, d2.w), d0
    jmp  VdpDmaQueue_Append4x4Block.l
FlyingBattleship_QueueHorizontalBandX1460To15C0Return:
    rts

FlyingBattleship_HorizontalRowTileSourcePair_X1460To15C0:
    .2byte  0x5280,0x5140

FlyingBattleship_QueueHorizontalBandX1440To15A0:
    cmpi.w  #0x1440, d3
    blt.ps  FlyingBattleship_QueueHorizontalBandX1440To15A0Return
    cmpi.w  #0x15A0, d3
    bge.ps  FlyingBattleship_QueueHorizontalBandX1440To15A0Return
    move.w  FlyingBattleship_HorizontalRowTileSourcePair_X1440To15A0(pc, d2.w), d0
    jmp  VdpDmaQueue_Append4x4Block.l
FlyingBattleship_QueueHorizontalBandX1440To15A0Return:
    rts

FlyingBattleship_HorizontalRowTileSourcePair_X1440To15A0:
    .2byte  0x5260,0x5120

FlyingBattleship_QueueHorizontalBandX1420To1580:
    cmpi.w  #0x1420, d3
    blt.ps  FlyingBattleship_QueueHorizontalBandX1420To1580Return
    cmpi.w  #0x1580, d3
    bge.ps  FlyingBattleship_QueueHorizontalBandX1420To1580Return
    move.w  FlyingBattleship_HorizontalRowTileSourcePair_X1420To1580(pc, d2.w), d0
    jmp  VdpDmaQueue_Append4x4Block.l
FlyingBattleship_QueueHorizontalBandX1420To1580Return:
    rts

FlyingBattleship_HorizontalRowTileSourcePair_X1420To1580:
    .2byte  0x5240,0x5100

FlyingBattleship_QueueHorizontalBandX1400To1560:
    cmpi.w  #0x1400, d3
    blt.ps  FlyingBattleship_QueueHorizontalBandX1400To1560Return
    cmpi.w  #0x1560, d3
    bge.ps  FlyingBattleship_QueueHorizontalBandX1400To1560Return
    move.w  FlyingBattleship_HorizontalRowTileSourcePair_X1400To1560(pc, d2.w), d0
    jmp  VdpDmaQueue_Append4x4Block.l
FlyingBattleship_QueueHorizontalBandX1400To1560Return:
    rts

FlyingBattleship_HorizontalRowTileSourcePair_X1400To1560:
    .2byte  0x5220,0x50E0

FlyingBattleship_QueueHorizontalBandX13E0To1540:
    cmpi.w  #0x13E0, d3
    blt.ps  FlyingBattleship_QueueHorizontalBandX13E0To1540Return
    cmpi.w  #0x1540, d3
    bge.ps  FlyingBattleship_QueueHorizontalBandX13E0To1540Return
    move.w  FlyingBattleship_HorizontalRowTileSourcePair_X13E0To1540(pc, d2.w), d0
    jmp  VdpDmaQueue_Append4x4Block.l
FlyingBattleship_QueueHorizontalBandX13E0To1540Return:
    rts

FlyingBattleship_HorizontalRowTileSourcePair_X13E0To1540:
    .2byte  0x5200,0x50C0

FlyingBattleship_QueueHorizontalBandX13C0To1520:
    cmpi.w  #0x13C0, d3
    blt.ps  FlyingBattleship_QueueHorizontalBandX13C0To1520Return
    cmpi.w  #0x1520, d3
    bge.ps  FlyingBattleship_QueueHorizontalBandX13C0To1520Return
    move.w  FlyingBattleship_HorizontalRowTileSourcePair_X13C0To1520(pc, d2.w), d0
    jmp  VdpDmaQueue_Append4x4Block.l
FlyingBattleship_QueueHorizontalBandX13C0To1520Return:
    rts

FlyingBattleship_HorizontalRowTileSourcePair_X13C0To1520:
    .2byte  0x51E0,0x50A0

FlyingBattleship_QueueHorizontalBandX13A0To1500:
    cmpi.w  #0x13A0, d3
    blt.ps  FlyingBattleship_QueueHorizontalBandX13A0To1500Return
    cmpi.w  #0x1500, d3
    bge.ps  FlyingBattleship_QueueHorizontalBandX13A0To1500Return
    move.w  FlyingBattleship_HorizontalRowTileSourcePair_X13A0To1500(pc, d2.w), d0
    jmp  VdpDmaQueue_Append4x4Block.l
FlyingBattleship_QueueHorizontalBandX13A0To1500Return:
    rts

FlyingBattleship_HorizontalRowTileSourcePair_X13A0To1500:
    .2byte  0x51C0,0x5080

FlyingBattleship_QueueHorizontalBandX1380To14E0:
    cmpi.w  #0x1380, d3
    blt.ps  FlyingBattleship_QueueHorizontalBandX1380To14E0Return
    cmpi.w  #0x14E0, d3
    bge.ps  FlyingBattleship_QueueHorizontalBandX1380To14E0Return
    move.w  FlyingBattleship_HorizontalRowTileSourcePair_X1380To14E0(pc, d2.w), d0
    jmp  VdpDmaQueue_Append4x4Block.l
FlyingBattleship_QueueHorizontalBandX1380To14E0Return:
    rts

FlyingBattleship_HorizontalRowTileSourcePair_X1380To14E0:
    .2byte  0x51A0,0x5060

FlyingBattleship_WriteColumnScrollBuffer:
    /* Outer four columns round up a nonzero fraction; inner sixteen truncate.
     * Both subtract the shared shake sample before writing Plane-A VScroll. */
    move.w  FlyingBattleship_OpeningOuterScrollY.w, d0
    tst.w  FlyingBattleship_OpeningOuterScrollYFraction.w
    beq.ps  FlyingBattleship_WriteColumnScrollValues
    addq.w  #0x1, d0
FlyingBattleship_WriteColumnScrollValues:
    sub.w  ScreenShakeXOffset.w, d0
    move.w  FlyingBattleship_OpeningInnerScrollY.w, d1
    sub.w  ScreenShakeXOffset.w, d1
    move.w  d0, VScrollDefaultBuffer.w
    move.w  d0, (VScrollDefaultBuffer+0x04).w
    move.w  d0, (VScrollDefaultBuffer+0x08).w
    move.w  d0, (VScrollDefaultBuffer+0x0C).w
    move.w  d1, (VScrollDefaultBuffer+0x10).w
    move.w  d1, (VScrollDefaultBuffer+0x14).w
    move.w  d1, (VScrollDefaultBuffer+0x18).w
    move.w  d1, (VScrollDefaultBuffer+0x1C).w
    move.w  d1, (VScrollDefaultBuffer+0x20).w
    move.w  d1, (VScrollDefaultBuffer+0x24).w
    move.w  d1, (VScrollDefaultBuffer+0x28).w
    move.w  d1, (VScrollDefaultBuffer+0x2C).w
    move.w  d1, (VScrollDefaultBuffer+0x30).w
    move.w  d1, (VScrollDefaultBuffer+0x34).w
    move.w  d1, (VScrollDefaultBuffer+0x38).w
    move.w  d1, (VScrollDefaultBuffer+0x3C).w
    move.w  d1, (VScrollDefaultBuffer+0x40).w
    move.w  d1, (VScrollDefaultBuffer+0x44).w
    move.w  d1, (VScrollDefaultBuffer+0x48).w
    move.w  d1, (VScrollDefaultBuffer+0x4C).w
    rts
/*
 * Above map Y $02C0, latch a negative player Y or fall-respawn delay, then pin
 * that active player's integer Y to $40. Once latched, state is not rechecked.
 */
FlyingBattleship_ApplyLowerAreaPlayerConstraint:
    cmpi.w  #0x2C0, MapCamera_PlaneA_Y.w
    ble.ps  FlyingBattleship_ApplyLowerAreaPlayerConstraintReturn
    bsr.ps  FlyingBattleship_ApplyPlayer2LowerAreaConstraint
    btst  #ActivePlayer1Bit, ActivePlayerMask.w
    beq.ps  FlyingBattleship_ApplyLowerAreaPlayerConstraintReturn
    tst.b  FlyingBattleship_Player1LowerAreaLatched.w
    bne.ps  FlyingBattleship_ApplyPlayer1LowerAreaConstraint
    tst.w  Player1ScreenY.w
    bmi.ps  FlyingBattleship_LatchPlayer1LowerAreaConstraint
    cmpi.w  #PlayerState_FallRespawnDelay, Player1State.w
    bne.ps  FlyingBattleship_ApplyLowerAreaPlayerConstraintReturn
FlyingBattleship_LatchPlayer1LowerAreaConstraint:
    move.b  #0x1, FlyingBattleship_Player1LowerAreaLatched.w
FlyingBattleship_ApplyPlayer1LowerAreaConstraint:
    move.w  #0x40, Player1ScreenY.w
    rts
FlyingBattleship_ApplyPlayer2LowerAreaConstraint:
    btst  #ActivePlayer2Bit, ActivePlayerMask.w
    beq.ps  FlyingBattleship_ApplyLowerAreaPlayerConstraintReturn
    tst.b  FlyingBattleship_Player2LowerAreaLatched.w
    bne.ps  FlyingBattleship_ApplyPlayer2ConstraintValue
    tst.w  Player2ScreenY.w
    bmi.ps  FlyingBattleship_LatchPlayer2LowerAreaConstraint
    cmpi.w  #PlayerState_FallRespawnDelay, Player2State.w
    bne.ps  FlyingBattleship_ApplyLowerAreaPlayerConstraintReturn
FlyingBattleship_LatchPlayer2LowerAreaConstraint:
    move.b  #0x1, FlyingBattleship_Player2LowerAreaLatched.w
FlyingBattleship_ApplyPlayer2ConstraintValue:
    move.w  #0x40, Player2ScreenY.w
FlyingBattleship_ApplyLowerAreaPlayerConstraintReturn:
    rts
FlyingBattleship_ClearActivePlayerField86Bit0:
    btst  #ActivePlayer1Bit, ActivePlayerMask.w
    beq.ps  FlyingBattleship_ClearPlayer2Field86Bit0
    bclr  #0x0, (Player1Record+playerBoundarySurfaceFlags).w
FlyingBattleship_ClearPlayer2Field86Bit0:
    btst  #ActivePlayer2Bit, ActivePlayerMask.w
    beq.ps  FlyingBattleship_ClearActivePlayerField86Bit0Return
    bclr  #0x0, (Player2Record+playerBoundarySurfaceFlags).w
FlyingBattleship_ClearActivePlayerField86Bit0Return:
    rts
FlyingBattleship_SetActivePlayerField86Bit0:
    btst  #ActivePlayer1Bit, ActivePlayerMask.w
    beq.ps  FlyingBattleship_SetPlayer2Field86Bit0
    bset  #0x0, (Player1Record+playerBoundarySurfaceFlags).w
FlyingBattleship_SetPlayer2Field86Bit0:
    btst  #ActivePlayer2Bit, ActivePlayerMask.w
    beq.ps  FlyingBattleship_SetActivePlayerField86Bit0Return
    bset  #0x0, (Player2Record+playerBoundarySurfaceFlags).w
FlyingBattleship_SetActivePlayerField86Bit0Return:
    rts
/*
 * Construct eight selector-$0290 records in fixed main-pool slots. Their
 * variant indices $00-$1C select alternating collision/mapping templates;
 * the updater later derives vertical motion from the stage scroll term.
 */
FlyingBattleship_InitializeScrollingCollisionPanels:
    move.w  #ObjectSelector_FlyingBattleshipScrollingCollisionPanel, d0
    move.w  d0, (FlyingBattleship_FirstPanelRecord+7*ObjectRecordSize+recType).w
    move.w  d0, (FlyingBattleship_FirstPanelRecord+6*ObjectRecordSize+recType).w
    move.w  d0, (FlyingBattleship_FirstPanelRecord+5*ObjectRecordSize+recType).w
    move.w  d0, (FlyingBattleship_FirstPanelRecord+4*ObjectRecordSize+recType).w
    move.w  d0, (FlyingBattleship_FirstPanelRecord+3*ObjectRecordSize+recType).w
    move.w  d0, (FlyingBattleship_FirstPanelRecord+2*ObjectRecordSize+recType).w
    move.w  d0, (FlyingBattleship_FirstPanelRecord+1*ObjectRecordSize+recType).w
    move.w  d0, (FlyingBattleship_FirstPanelRecord+0*ObjectRecordSize+recType).w
    move.w  #0x0, (FlyingBattleship_FirstPanelRecord+7*ObjectRecordSize+ScrollPanel_Variant).w
    move.w  #0x4, (FlyingBattleship_FirstPanelRecord+6*ObjectRecordSize+ScrollPanel_Variant).w
    move.w  #0x8, (FlyingBattleship_FirstPanelRecord+5*ObjectRecordSize+ScrollPanel_Variant).w
    move.w  #0xC, (FlyingBattleship_FirstPanelRecord+4*ObjectRecordSize+ScrollPanel_Variant).w
    move.w  #0x10, (FlyingBattleship_FirstPanelRecord+3*ObjectRecordSize+ScrollPanel_Variant).w
    move.w  #0x14, (FlyingBattleship_FirstPanelRecord+2*ObjectRecordSize+ScrollPanel_Variant).w
    move.w  #0x18, (FlyingBattleship_FirstPanelRecord+1*ObjectRecordSize+ScrollPanel_Variant).w
    move.w  #0x1C, (FlyingBattleship_FirstPanelRecord+0*ObjectRecordSize+ScrollPanel_Variant).w
    rts
/*
 * @input A5.l $0290 record, phase $00/$04/$08/$0C; variant $00..$1C step 4
 * @trash A0 D0 D1 D2
 * @effect installs one of eight bounds/payload rows; publishes contact membership
 *         using OLD integer Y, manually integrates old VY into Y/base, then
 *         stores -OpeningOuterVelocityY for the next update. Lower-area exit
 *         clears render/membership and holds the record without retiring it
 * @note No public CCR result or hardware writes. Fractions survive installation.
 *       Native $08 is a no-op; its preceding clear tail has no rooted predecessor.
 */
FlyingBattleshipScrollingCollisionPanel_Update:
    move.w  ScrollPanel_Phase(a5), d0
    asr.w  #0x1, d0
    lea.l  FlyingBattleshipScrollingCollisionPanel_ScrollCollisionPhaseTable(pc, d0.w), a0
    adda.w  (a0), a0
    jmp  (a0)

FlyingBattleshipScrollingCollisionPanel_ScrollCollisionPhaseTable:
    .2byte  FlyingBattleshipScrollingCollisionPanel_InitializePanelScrollCollision-. /* phase $00 */
    .2byte  FlyingBattleshipScrollingCollisionPanel_AdvancePanelScrollCollision-. /* phase $04 */
    .2byte  FlyingBattleshipScrollingCollisionPanel_PanelScrollCollisionDisabled-. /* phase $08 */
    .2byte  FlyingBattleshipScrollingCollisionPanel_PanelScrollCollisionLowerAreaDisabled-. /* phase $0C */

FlyingBattleshipScrollingCollisionPanel_InitializePanelScrollCollision:
    bsr.w  FlyingBattleshipScrollingCollisionPanel_InitializeVariant
    move.w  #ScrollPanelPhase_Active, ScrollPanel_Phase(a5)
FlyingBattleshipScrollingCollisionPanel_AdvancePanelScrollCollision:
    cmpi.w  #0x180, recScreenY(a5)
    blt.ps  FlyingBattleshipScrollingCollisionPanel_UpdateVisibility
    cmpi.w  #0xC, ScenePrimarySequenceStep.w
    bge.w  FlyingBattleshipScrollingCollisionPanel_EnterLowerAreaDisabledPanel
    move.w  ScrollPanel_BaseY(a5), d0
    andi.w  #0xFF, d0
    addi.w  #0x30, d0
    move.w  d0, recScreenY(a5)
    tst.b  recSolidSideMask(a5)
    bpl.ps  FlyingBattleshipScrollingCollisionPanel_UpdateVisibility
    move.w  ScrollPanel_Variant(a5), d0
    andi.w  #ScrollPanel_RightMask, d0
    bne.ps  FlyingBattleshipScrollingCollisionPanel_ConfigureRightVariant
    move.l  #RecBounds(-8, 8, -32, 32), recSecondaryBoundsLocalTop(a5)
    move.w  #0xA0, recScreenX(a5)
    move.b  #1<<SolidFace_TopBit, recSolidSideMask(a5)
    move.w  #RecControl_Hidden, recRenderState(a5)
    move.w  #0x68C, recTileAttributes(a5)
    move.l  #0x500F8F8, recMappingFrame(a5)
    bra.ps  FlyingBattleshipScrollingCollisionPanel_UpdateVisibility
FlyingBattleshipScrollingCollisionPanel_ConfigureRightVariant:
    move.l  #RecBounds(0, 16, -80, 16), recSecondaryBoundsLocalTop(a5)
    move.w  #0x110, recScreenX(a5)
    move.b  #1<<SolidFace_TopBit, recSolidSideMask(a5)
    move.w  #RecControl_RenderPacked, recRenderState(a5)
    move.w  #0x6B8, recTileAttributes(a5)
    move.l  #FlyingBattleshipScrollingCollisionPanel_MappingFrame_3Pieces, recMappingFrame(a5)
FlyingBattleshipScrollingCollisionPanel_UpdateVisibility:
    cmpi.w  #0x90, recScreenY(a5)
    ble.ps  FlyingBattleshipScrollingCollisionPanel_HideAboveScreen
    move.b  #(1<<CollisionList5Bit), recCollisionMembership(a5)
    bra.ps  FlyingBattleshipScrollingCollisionPanel_ApplyVerticalMotion
FlyingBattleshipScrollingCollisionPanel_HideAboveScreen:
    clr.b  recCollisionMembership(a5)
FlyingBattleshipScrollingCollisionPanel_ApplyVerticalMotion:
    move.l  recMotionY(a5), d0
    add.l  d0, ScrollPanel_BaseY(a5)
    add.l  d0, recScreenY(a5)
    move.l  FlyingBattleship_OpeningOuterVelocityY.w, d0
    neg.l  d0
    move.l  d0, recMotionY(a5)
    rts
FlyingBattleshipScrollingCollisionPanel_UnrootedDisableTail:
    /* Unrooted legacy clear tail; preserve physical code without a reach claim. */
    clr.b  recCollisionMembership(a5)
    clr.w  recRenderState(a5)
    move.w  #ScrollPanelPhase_Disabled, ScrollPanel_Phase(a5)
FlyingBattleshipScrollingCollisionPanel_PanelScrollCollisionDisabled:
    rts
FlyingBattleshipScrollingCollisionPanel_EnterLowerAreaDisabledPanel:
    clr.b  recCollisionMembership(a5)
    clr.w  recRenderState(a5)
    move.w  #ScrollPanelPhase_LowerOff, ScrollPanel_Phase(a5)
FlyingBattleshipScrollingCollisionPanel_PanelScrollCollisionLowerAreaDisabled:
    rts
FlyingBattleshipScrollingCollisionPanel_InitializeVariant:
    move.b  #0x88, recRenderPriorityBucket(a5)
    clr.b  recCollisionMembership(a5)
    clr.l  recMotionX(a5)
    clr.l  recMotionY(a5)
    move.w  ScrollPanel_Variant(a5), d0
    move.w  d0, d1
    asr.w  #0x1, d1
    move.w  d1, d2
    asr.w  #0x1, d2
    move.w  FlyingBattleshipScrollingCollisionPanel_InitialXByVariant(pc, d1.w), recScreenX(a5)
    move.w  FlyingBattleshipScrollingCollisionPanel_InitialYByVariant(pc, d1.w), recScreenY(a5)
    move.w  FlyingBattleshipScrollingCollisionPanel_BaseYByVariant(pc, d1.w), ScrollPanel_BaseY(a5)
    move.l  FlyingBattleshipScrollingCollisionPanel_BoundsByVariant(pc, d0.w), recSecondaryBoundsLocalTop(a5)
    move.b  FlyingBattleshipScrollingCollisionPanel_FlagsByVariant(pc, d2.w), recSolidSideMask(a5)
    move.w  FlyingBattleshipScrollingCollisionPanel_RenderFlagsByVariant(pc, d1.w), recRenderState(a5)
    move.w  FlyingBattleshipScrollingCollisionPanel_TileBaseByVariant(pc, d1.w), recTileAttributes(a5)
    move.l  FlyingBattleshipScrollingCollisionPanel_MappingByVariant(pc, d0.w), recMappingFrame(a5)
    rts

FlyingBattleshipScrollingCollisionPanel_InitialXByVariant:
    /* Eight parallel rows: index is variant/4; words use variant/2,
     * longs use variant, bytes use variant/4. Mapping values are either
     * inline single-sprite payloads (hidden) or pointers to packed pieces. */
    .2byte  0x00A0,0x00C0,0x00A0,0x00D0,0x00A0,0x0130,0x00A0,0x00F0

FlyingBattleshipScrollingCollisionPanel_InitialYByVariant:
    .2byte  0x0118,0x0118,0x00D8,0x00B0,0x00B8,0x0070,0x0078,0x0030

FlyingBattleshipScrollingCollisionPanel_BoundsByVariant:
    .4byte  0xF808E020,0xD808F808,0xF8088020,0x0010F010
    .4byte  0xF8088020,0x00109010,0xF8088020,0x0010D010

FlyingBattleshipScrollingCollisionPanel_FlagsByVariant:
    .byte  0x81,0x8F,0x01,0x01,0x01,0x01,0x01,0x01

FlyingBattleshipScrollingCollisionPanel_BaseYByVariant:
    .2byte  0x0208,0x01C0,0x01C8,0x0180,0x0188,0x0140,0x0148,0x0100

FlyingBattleshipScrollingCollisionPanel_RenderFlagsByVariant:
    .2byte  0x0000,0x0000,0x0000,0xC000,0x0000,0xC000,0x0000,0xC000

FlyingBattleshipScrollingCollisionPanel_TileBaseByVariant:
    .2byte  0x068C,0x068C,0x068C,0x06B8,0x068C,0x06B8,0x068C,0x06B8

FlyingBattleshipScrollingCollisionPanel_MappingByVariant:
    .4byte  0x0500F8F8
    .4byte  0x0500F8F8
    .4byte  0x0500F8F8
    .4byte  FlyingBattleshipScrollingCollisionPanel_MappingFrame_1Piece
    .4byte  0x0500F8F8
    .4byte  FlyingBattleshipScrollingCollisionPanel_MappingFrame_4Pieces
    .4byte  0x0500F8F8
    .4byte  FlyingBattleshipScrollingCollisionPanel_MappingFrame_2Pieces

/*
 * Packed pieces: attributes.w (bit 15 ends), size/link.w, signed Y.b/X.b.
 * Starts below select one/two/three/four pieces sharing the D700 tile load.
 */
FlyingBattleshipScrollingCollisionPanel_MappingFrame_1Piece:
    .2byte  0xA000,0x0D00,0xFAF0
FlyingBattleshipScrollingCollisionPanel_MappingFrame_2Pieces:
    .2byte  0x2000,0x0D00,0xFAF0
    .2byte  0xA000,0x0D00,0xFAD0
FlyingBattleshipScrollingCollisionPanel_MappingFrame_3Pieces:
    .2byte  0x2000,0x0D00,0xFAF0
    .2byte  0x2000,0x0D00,0xFAD0
    .2byte  0xA000,0x0D00,0xFAB0
FlyingBattleshipScrollingCollisionPanel_MappingFrame_4Pieces:
    .2byte  0x2000,0x0D00,0xFAF0
    .2byte  0x2000,0x0D00,0xFAD0
    .2byte  0x2000,0x0D00,0xFAB0
    .2byte  0xA000,0x0D00,0xFA90

FlyingBattleship_DispatchSecondaryPhase:
    move.w  SceneSecondarySequenceStep.w, d0
    asr.w  #0x1, d0
    lea.l  FlyingBattleship_SecondaryScenePhaseTable(pc, d0.w), a0
    adda.w  (a0), a0
    jmp  (a0)

FlyingBattleship_SecondaryScenePhaseTable:
    /* Same four-byte phase step as primary; $30/$34 are holding rows. */
    .2byte  FlyingBattleship_SecondaryPhase_AwaitInitialDescentTrigger-. /* phase $00 */
    .2byte  FlyingBattleship_SecondaryPhase_ApproachInitialDescentGate-. /* phase $04 */
    .2byte  FlyingBattleship_SecondaryPhase_AwaitInitialDescentCommand-. /* phase $08 */
    .2byte  FlyingBattleship_SecondaryPhase_ApproachSecondDescentGate-. /* phase $0C */
    .2byte  FlyingBattleship_SecondaryPhase_AwaitSecondDescentCompletion-. /* phase $10 */
    .2byte  FlyingBattleship_SecondaryPhase_RampPlaneBTransition-. /* phase $14 */
    .2byte  FlyingBattleship_SecondaryPhase_AdvanceScrollBands-. /* phase $18 */
    .2byte  FlyingBattleship_SecondaryPhase_AwaitHorizontalSection-. /* phase $1C */
    .2byte  FlyingBattleship_SecondaryPhase_AwaitVerticalSection-. /* phase $20 */
    .2byte  FlyingBattleship_SecondaryPhase_AwaitFinalAscent-. /* phase $24 */
    .2byte  FlyingBattleship_SecondaryPhase_FinalAscent-. /* phase $28 */
    .2byte  FlyingBattleship_SecondaryPhase_AwaitFinalAscentLatch-. /* phase $2C */
    .2byte  FlyingBattleship_SecondaryPhase_HoldAfterFinalCommand-. /* phase $30 */
    .2byte  FlyingBattleship_SecondaryPhase_Complete-. /* phase $34 */

FlyingBattleship_SecondaryPhase_AwaitInitialDescentTrigger:
    tst.w  FlyingBattleship_PlaneBTransitionLatch.w
    bne.ps  FlyingBattleship_BeginPlaneBInitialDescent
    rts
FlyingBattleship_BeginPlaneBInitialDescent:
    addq.w  #0x4, SceneSecondarySequenceStep.w
    bsr.w  SceneCamera_ClearPlaneBVelocities
FlyingBattleship_SecondaryPhase_ApproachInitialDescentGate:
    cmpi.l  #0x6800000, MapCamera_PlaneB_Y.w
    bgt.w  FlyingBattleship_ApplyHalfStageVelocityToPlaneB
    addq.w  #0x4, SceneSecondarySequenceStep.w
    move.l  #0x6800000, MapCamera_PlaneB_Y.w
    lea.l  FlyingBattleship_InitialDescentResourceCommands(pc), a0
    .if GH_PERF == 0
    nop
    .endif
    jsr  CommandStream_Setup.l
    clr.l  MapCamera_PlaneB_VelocityY.w
    clr.w  FlyingBattleship_PlaneBTransitionLatch.w
FlyingBattleship_SecondaryPhase_AwaitInitialDescentCommand:
    cmpi.l  #0x4800000, SceneCamera_PlaneB_Y.w
    bgt.ps  FlyingBattleship_ContinuePlaneBInitialDescent
    addi.w  #0x200, SceneCamera_PlaneB_Y.w
    tst.w  CommandInterpreterControl.w
    bne.ps  FlyingBattleship_ContinuePlaneBInitialDescent
    tst.w  FlyingBattleship_PlaneBTransitionLatch.w
    bne.ps  FlyingBattleship_CompletePlaneBInitialDescent
FlyingBattleship_ContinuePlaneBInitialDescent:
    bra.w  FlyingBattleship_ApplyHalfStageVelocityToScenePlaneB
FlyingBattleship_CompletePlaneBInitialDescent:
    addq.w  #0x4, SceneSecondarySequenceStep.w
    move.l  #0x6800000, SceneCamera_PlaneB_Y.w
FlyingBattleship_SecondaryPhase_ApproachSecondDescentGate:
    cmpi.l  #0x3800000, MapCamera_PlaneB_Y.w
    bgt.w  FlyingBattleship_ApplyHalfStageVelocityToPlaneB
    addq.w  #0x4, SceneSecondarySequenceStep.w
    move.l  #0x3800000, MapCamera_PlaneB_Y.w
    clr.l  MapCamera_PlaneB_VelocityY.w
    clr.w  FlyingBattleship_PlaneBTransitionLatch.w
FlyingBattleship_SecondaryPhase_AwaitSecondDescentCompletion:
    cmpi.l  #0x1800000, SceneCamera_PlaneB_Y.w
    bgt.ps  FlyingBattleship_ContinuePlaneBSecondDescent
    addi.w  #0x200, SceneCamera_PlaneB_Y.w
    tst.w  FlyingBattleship_PlaneBTransitionLatch.w
    bne.ps  FlyingBattleship_CompletePlaneBSecondDescent
FlyingBattleship_ContinuePlaneBSecondDescent:
    bra.w  FlyingBattleship_ApplyHalfStageVelocityToScenePlaneB
FlyingBattleship_CompletePlaneBSecondDescent:
    addq.w  #0x4, SceneSecondarySequenceStep.w
    clr.l  MapCamera_PlaneB_VelocityY.w
FlyingBattleship_SecondaryPhase_RampPlaneBTransition:
    cmpi.l  #0x1800000, SceneCamera_PlaneB_Y.w
    bgt.ps  FlyingBattleship_RampPlaneBTransitionVelocity
    addi.w  #0x200, SceneCamera_PlaneB_Y.w
    cmpi.l  #-0x10000, SceneCamera_PlaneB_VelocityY.w
    beq.ps  FlyingBattleship_CompletePlaneBTransitionRamp
FlyingBattleship_RampPlaneBTransitionVelocity:
    move.l  #0x40000, d1
    move.l  SceneCamera_PlaneB_VelocityX.w, d0
    addi.l  #0x400, d0
    cmp.l  d1, d0
    blt.ps  FlyingBattleship_StorePlaneBHorizontalVelocity
    move.l  d1, d0
FlyingBattleship_StorePlaneBHorizontalVelocity:
    move.l  d0, SceneCamera_PlaneB_VelocityX.w
    move.l  #-0x10000, d1
    move.l  SceneCamera_PlaneB_VelocityY.w, d0
    addi.l  #0x400, d0
    cmp.l  d1, d0
    blt.ps  FlyingBattleship_StorePlaneBVerticalVelocity
    move.l  d1, d0
FlyingBattleship_StorePlaneBVerticalVelocity:
    move.l  d0, SceneCamera_PlaneB_VelocityY.w
    rts
FlyingBattleship_CompletePlaneBTransitionRamp:
    addq.w  #0x4, SceneSecondarySequenceStep.w
    move.l  #0x3800000, SceneCamera_PlaneB_Y.w
    moveq  #0, d0
    move.l  #-0x10000, d1
    bsr.w  SceneCamera_SetPlaneBVelocities
    move.b  #VDP_HScroll_PerLine+VDP_VScroll_WholePlane, VdpRegisterCache_ScrollModeValue.w
    move.b  #PlaneScroll_ManualHorizontal, PlaneB_ScrollControlFlags.w
    bsr.w  FlyingBattleship_InitializeScrollBands
FlyingBattleship_SecondaryPhase_AdvanceScrollBands:
    cmpi.l  #0x2400000, SceneCamera_PlaneB_Y.w
    bgt.w  FlyingBattleship_UpdateScrollBands
    addq.w  #0x4, SceneSecondarySequenceStep.w
    move.l  #0x2400000, SceneCamera_PlaneB_Y.w
    move.l  #0x2400000, MapCamera_PlaneB_Y.w
    move.b  #VDP_HScroll_PerTile+VDP_VScroll_WholePlane, VdpRegisterCache_ScrollModeValue.w
    move.b  #PlaneScroll_ManualHorizontal, PlaneB_ScrollControlFlags.w
    clr.w  FlyingBattleship_PlaneBTransitionLatch.w
    bsr.w  SceneCamera_ClearPlaneBVelocities
FlyingBattleship_SecondaryPhase_AwaitHorizontalSection:
    tst.w  FlyingBattleship_PlaneBTransitionLatch.w
    bne.ps  FlyingBattleship_BeginPlaneBHorizontalSection
    bsr.w  FlyingBattleship_UpdateScrollBands
    move.l  FlyingBattleship_FinalePlaneBMotionX.w, SceneCamera_PlaneB_VelocityX.w
    move.l  FlyingBattleship_FinalePlaneBMotionY.w, SceneCamera_PlaneB_VelocityY.w
    move.l  FlyingBattleship_FinalePlaneBMotionY.w, MapCamera_PlaneB_VelocityY.w
    rts
FlyingBattleship_BeginPlaneBHorizontalSection:
    addq.w  #0x4, SceneSecondarySequenceStep.w
    move.b  #PlaneScroll_Auto, PlaneB_ScrollControlFlags.w
    move.l  #0x14000000, MapCamera_PlaneB_X.w
    move.l  #0x14000000, SceneCamera_PlaneB_X.w
    move.l  #0x0, MapCamera_PlaneB_Y.w
    move.l  #0x0, SceneCamera_PlaneB_Y.w
    bsr.w  SceneCamera_ClearPlaneBVelocities
    clr.w  FlyingBattleship_PlaneBTransitionLatch.w
FlyingBattleship_SecondaryPhase_AwaitVerticalSection:
    tst.w  FlyingBattleship_PlaneBTransitionLatch.w
    bne.ps  FlyingBattleship_BeginPlaneBVerticalSection
    move.l  FlyingBattleship_FinalePlaneBMotionX.w, SceneCamera_PlaneB_VelocityX.w
    move.l  FlyingBattleship_FinalePlaneBMotionX.w, MapCamera_PlaneB_VelocityX.w
    move.l  FlyingBattleship_FinalePlaneBMotionY.w, SceneCamera_PlaneB_VelocityY.w
    move.l  FlyingBattleship_FinalePlaneBMotionY.w, MapCamera_PlaneB_VelocityY.w
    rts
FlyingBattleship_BeginPlaneBVerticalSection:
    addq.w  #0x4, SceneSecondarySequenceStep.w
    move.l  #0x2000000, MapCamera_PlaneB_X.w
    move.l  #0x2000000, SceneCamera_PlaneB_X.w
    move.l  #0x0, MapCamera_PlaneB_Y.w
    move.l  #0x0, SceneCamera_PlaneB_Y.w
    bsr.w  SceneCamera_ClearPlaneBVelocities
    clr.w  FlyingBattleship_PlaneBTransitionLatch.w
FlyingBattleship_SecondaryPhase_AwaitFinalAscent:
    tst.w  FlyingBattleship_PlaneBTransitionLatch.w
    bne.ps  FlyingBattleship_BeginPlaneBFinalAscent
    move.l  FlyingBattleship_FinalePlaneBMotionX.w, SceneCamera_PlaneB_VelocityX.w
    move.l  FlyingBattleship_FinalePlaneBMotionY.w, SceneCamera_PlaneB_VelocityY.w
    move.l  FlyingBattleship_FinalePlaneBMotionY.w, MapCamera_PlaneB_VelocityY.w
    rts
FlyingBattleship_BeginPlaneBFinalAscent:
    addq.w  #0x4, SceneSecondarySequenceStep.w
    bsr.w  SceneCamera_ClearPlaneBVelocities
FlyingBattleship_SecondaryPhase_FinalAscent:
    cmpi.l  #0x6000000, SceneCamera_PlaneB_Y.w
    bge.ps  FlyingBattleship_ReachPlaneBFinalAscentHeight
    move.l  SceneCamera_PlaneA_VelocityY.w, d0
    asr.l  #0x1, d0
    move.l  d0, SceneCamera_PlaneB_VelocityY.w
    move.l  d0, MapCamera_PlaneB_VelocityY.w
    rts
FlyingBattleship_ReachPlaneBFinalAscentHeight:
    addq.w  #0x4, SceneSecondarySequenceStep.w
    lea.l  FlyingBattleship_FinalAscentResourceCommands(pc), a0
    .if GH_PERF == 0
    nop
    .endif
    jsr  CommandStream_Setup.l
    /* Two foreground tile IDs acquire raw collision attribute $40. */
    move.b  #0x40, (SceneMap_CollisionAttributes+0x14D).l
    move.b  #0x40, (SceneMap_CollisionAttributes+0x14E).l
    clr.w  FlyingBattleship_PlaneBTransitionLatch.w
FlyingBattleship_SecondaryPhase_AwaitFinalAscentLatch:
    /* Wait for the primary/finale latch, NOT command-control completion. */
    tst.w  FlyingBattleship_PlaneBTransitionLatch.w
    bne.ps  FlyingBattleship_CompletePlaneBFinalAscentLatch
    move.l  SceneCamera_PlaneA_VelocityY.w, d0
    asr.l  #0x1, d0
    move.l  d0, SceneCamera_PlaneB_VelocityY.w
    move.l  d0, MapCamera_PlaneB_VelocityY.w
    rts
FlyingBattleship_CompletePlaneBFinalAscentLatch:
    addq.w  #0x4, SceneSecondarySequenceStep.w
    bsr.w  SceneCamera_ClearPlaneBVelocities
FlyingBattleship_SecondaryPhase_HoldAfterFinalCommand:
    rts
FlyingBattleship_SecondaryPhase_Complete:
    rts
FlyingBattleship_ApplyHalfStageVelocityToPlaneB:
    move.l  FlyingBattleship_OpeningOuterVelocityY.w, d0
    asr.l  #0x1, d0
    move.l  d0, MapCamera_PlaneB_VelocityY.w
    move.l  d0, SceneCamera_PlaneB_VelocityY.w
    rts
FlyingBattleship_ApplyHalfStageVelocityToScenePlaneB:
    move.l  FlyingBattleship_OpeningOuterVelocityY.w, d0
    asr.l  #0x1, d0
    move.l  d0, SceneCamera_PlaneB_VelocityY.w
    rts
FlyingBattleship_InitializeScrollBands:
    move.l  SceneCamera_PlaneB_X.w, d0
    move.l  #0x0, FlyingBattleship_Band0ScrollX.w
    move.l  d0, FlyingBattleship_Band1ScrollX.w
    move.l  d0, FlyingBattleship_Band2ScrollX.w
    move.l  d0, FlyingBattleship_Band3ScrollX.w
    rts
FlyingBattleship_UpdateScrollBands:
    movea.l  HScrollDmaSource.w, a0
    move.l  SceneCamera_PlaneB_Y.w, d3
    add.l  SceneCamera_PlaneB_VelocityY.w, d3
    swap  d3
    move.w  d3, d4
    addi.w  #0xE0, d4
    move.w  #0x240, d0
    move.w  #0x280, d1
    move.w  FlyingBattleship_Band0ScrollX.w, d2
    bsr.ps  FlyingBattleship_WriteScrollBand
    move.w  #0x280, d0
    move.w  #0x2A0, d1
    move.w  FlyingBattleship_Band1ScrollX.w, d2
    bsr.ps  FlyingBattleship_WriteScrollBand
    move.w  #0x2A0, d0
    move.w  #0x2C8, d1
    move.w  FlyingBattleship_Band2ScrollX.w, d2
    bsr.ps  FlyingBattleship_WriteScrollBand
    move.w  #0x2C8, d0
    move.w  #0x500, d1
    move.w  FlyingBattleship_Band3ScrollX.w, d2
    bsr.ps  FlyingBattleship_WriteScrollBand
    move.l  SceneCamera_PlaneA_VelocityX.w, d0
    asr.l  #0x1, d0
    add.l  d0, FlyingBattleship_Band1ScrollX.w
    add.l  d0, FlyingBattleship_Band2ScrollX.w
    add.l  d0, FlyingBattleship_Band3ScrollX.w
    addi.l  #0x20000, FlyingBattleship_Band1ScrollX.w
    addi.l  #0x30000, FlyingBattleship_Band2ScrollX.w
    addi.l  #0x40000, FlyingBattleship_Band3ScrollX.w
    rts
FlyingBattleship_WriteScrollBand:
    /* Plane B uses the second word of each interleaved HScroll entry. Mode
     * bit 0 selects line stride 4, otherwise tile stride $20. Start clipping
     * bypasses end clipping: preserve writes beyond the nominal visible window
     * when one band spans both edges; this is not a general safe clipper. */
    btst  #VDP_HScroll_ModeBit0, VdpRegisterCache_ScrollModeValue.w
    beq.ps  FlyingBattleship_WritePerTileScrollBand
    cmp.w  d4, d0
    bge.ps  FlyingBattleship_WriteScrollBandReturn
    cmp.w  d3, d1
    ble.ps  FlyingBattleship_WriteScrollBandReturn
    cmp.w  d3, d0
    blt.ps  FlyingBattleship_ClipPerLineBandStart
    cmp.w  d4, d1
    bgt.ps  FlyingBattleship_ClipPerLineBandEnd
    sub.w  d0, d1
    sub.w  d3, d0
    asl.w  #0x2, d0
    lea.l  FlyingBattleship_HScrollPlaneBWordOffset(a0, d0.w), a1
FlyingBattleship_PreparePerLineScrollLoop:
    subq.w  #0x1, d1
    neg.w  d2
FlyingBattleship_WritePerLineScrollLoop:
    move.w  d2, (a1)
    addq.w  #FlyingBattleship_HScrollEntryStride, a1
    dbra  d1, FlyingBattleship_WritePerLineScrollLoop
FlyingBattleship_WriteScrollBandReturn:
    rts
FlyingBattleship_ClipPerLineBandStart:
    sub.w  d3, d1
    lea.l  FlyingBattleship_HScrollPlaneBWordOffset(a0), a1
    bra.s  FlyingBattleship_PreparePerLineScrollLoop
FlyingBattleship_ClipPerLineBandEnd:
    move.w  d0, d1
    sub.w  d4, d1
    neg.w  d1
    sub.w  d3, d0
    asl.w  #0x2, d0
    lea.l  FlyingBattleship_HScrollPlaneBWordOffset(a0, d0.w), a1
    bra.s  FlyingBattleship_PreparePerLineScrollLoop
FlyingBattleship_WritePerTileScrollBand:
    andi.w  #0xFFF8, d3
    andi.w  #0xFFF8, d4
    cmp.w  d4, d0
    bge.ps  FlyingBattleship_WritePerTileScrollBandReturn
    cmp.w  d3, d1
    ble.ps  FlyingBattleship_WritePerTileScrollBandReturn
    cmp.w  d3, d0
    blt.ps  FlyingBattleship_ClipPerTileBandStart
    cmp.w  d4, d1
    bgt.ps  FlyingBattleship_ClipPerTileBandEnd
    sub.w  d0, d1
    sub.w  d3, d0
    asl.w  #0x2, d0
    lea.l  FlyingBattleship_HScrollPlaneBWordOffset(a0, d0.w), a1
FlyingBattleship_PreparePerTileScrollLoop:
    asr.w  #0x3, d1
    subq.w  #0x1, d1
    neg.w  d2
FlyingBattleship_WritePerTileScrollLoop:
    move.w  d2, (a1)
    lea.l  FlyingBattleship_HScrollTileStride(a1), a1
    dbra  d1, FlyingBattleship_WritePerTileScrollLoop
FlyingBattleship_WritePerTileScrollBandReturn:
    rts
FlyingBattleship_ClipPerTileBandStart:
    sub.w  d3, d1
    lea.l  FlyingBattleship_HScrollPlaneBWordOffset(a0), a1
    bra.s  FlyingBattleship_PreparePerTileScrollLoop
FlyingBattleship_ClipPerTileBandEnd:
    move.w  d0, d1
    sub.w  d4, d1
    neg.w  d1
    sub.w  d3, d0
    asl.w  #0x2, d0
    lea.l  FlyingBattleship_HScrollPlaneBWordOffset(a0, d0.w), a1
    bra.s  FlyingBattleship_PreparePerTileScrollLoop
