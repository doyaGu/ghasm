/* MODULE OWNERSHIP */
/* @module underground_mine $0045A6 $0056AA */
/* @region m68k_code underground_mine_loader $0045A6 $0047FC */
/* @region m68k_code underground_mine_scene_sequence_entry_and_primary_dispatch $0047FC $004816 */
/* @region pointer_table underground_mine_scene_sequence_primary_phase_table $004816 $004866 */
/* @region m68k_code underground_mine_scene_sequence_camera_phases_00_4c $004866 $004D86 */
/* @region pointer_table underground_mine_scene_sequence_encounter_route_table_a $004D86 $004D8E */
/* @region m68k_code underground_mine_scene_sequence_encounter_route_phase_a $004D8E $004DF0 */
/* @region pointer_table underground_mine_scene_sequence_encounter_route_table_b $004DF0 $004DF8 */
/* @region m68k_code underground_mine_scene_sequence_encounter_route_phase_b $004DF8 $004E5A */
/* @region pointer_table underground_mine_scene_sequence_encounter_route_table_c $004E5A $004E62 */
/* @region m68k_code underground_mine_scene_sequence_encounter_route_phase_c $004E62 $004EC4 */
/* @region pointer_table underground_mine_scene_sequence_encounter_route_table_d $004EC4 $004ECC */
/* @region m68k_code underground_mine_scene_sequence_encounter_route_phases_d_to_e $004ECC $004F98 */
/* @region pointer_table underground_mine_scene_sequence_encounter_route_table_e $004F98 $004FA0 */
/* @region m68k_code underground_mine_scene_sequence_encounter_route_phases_e_to_g $004FA0 $00506C */
/* @region pointer_table underground_mine_scene_sequence_encounter_route_table_f $00506C $005074 */
/* @region m68k_code underground_mine_scene_sequence_encounter_route_phases_f_to_h $005074 $005140 */
/* @region pointer_table underground_mine_scene_sequence_encounter_route_table_g $005140 $005148 */
/* @region m68k_code underground_mine_scene_sequence_encounter_route_phases_g_to_i $005148 $005214 */
/* @region pointer_table underground_mine_scene_sequence_encounter_route_table_h $005214 $00521C */
/* @region m68k_code underground_mine_scene_sequence_route_loop_and_secondary_dispatch $00521C $0055C6 */
/* @region pointer_table underground_mine_scene_sequence_secondary_phase_table $0055C6 $0055CE */
/* @region m68k_code underground_mine_scene_sequence_secondary_phases_and_palette_update $0055CE $00566A */
/* @region palette underground_mine_scene_sequence_palette_table_0 $00566A $00567A */
/* @region palette underground_mine_scene_sequence_palette_table_1 $00567A $00568A */
/* @region palette underground_mine_scene_sequence_palette_table_2 $00568A $00569A */
/* @region palette underground_mine_scene_sequence_palette_table_3 $00569A $0056AA */
/* @external ActivePlayerRecords_DisableCameraLink $00424E */
/* @external ActivePlayerRecords_EnableCameraLink $00422C */
/* @external ActivePlayerRecords_SetSpritePriority $0041BE */
/* @external SharedStage_CommonResourceCommands $008FC0 */
/* @external SharedUndergroundMineProfessorResourceCommands $0090CA */
/* @external UndergroundMine_LateSequenceResourceCommands $009124 */
/* @external CommandStream_Setup $002478 */
/* @external ImmediateCommandInterpreter_Run $0022DE */
/* @external UndergroundMineEncounter_CreateSevenForceHandoffAtC980 $03351C */
/* @external PaletteLoader_LoadFourLines $001BE4 */
/* @external UndergroundMine_PaletteTable $00967C */
/* @external Palette_LoadStageSecondaryTriple $02A1C8 */
/* @external StageTableEmptyObjectPlacementList $01AFDE */
/* @external PlayerSelect_InitializeActivePlayerRecords $00EE2A */
/* @external PlayerSelect_PlaceActivePlayerRecords $00F070 */
/* @external SceneCamera_ClearPlaneAVelocities $0041AC */
/* @external SceneCamera_ClearPlaneBVelocities $00442E */
/* @external SceneCamera_GetActivePlayerCenter $008DEE */
/* @external SceneCamera_InitializeCoordinateQuartet $008EE8 */
/* @external SceneCamera_SetPlaneAVelocities $004188 */
/* @external SceneMap_InitializeBackground $00A6A2 */
/* @external SceneMap_InitializeForeground $00A692 */
/* @external SoundCommandQueue_Enqueue $003196 */
/* @external StageProgress_ConfigurePlayerHealth $00EF94 */
/* @external TitleMenu_LoadAuxTilesIfEnabled $01B7EA */
/* END MODULE OWNERSHIP */
/*
 * Underground Mine entry/reload, cart-route camera, parallax and palette cycle.
 * Forty primary slots run before four secondary slots and the shared story
 * palette service. Corridor encounters acknowledge a shared word; Seven Force
 * later selects eight direction-dependent route tables through that same word.
 * Scene integration, buffer submission and stage clear belong to other owners.
 */

    .section .rom.underground_mine,"ax",@progbits

    .global UndergroundMine_Load
    .global UndergroundMine_Update
    .global UndergroundMine_UpdateScenePaletteCycle

    .extern ActivePlayerRecords_DisableCameraLink
    .extern ActivePlayerRecords_EnableCameraLink
    .extern ActivePlayerRecords_SetSpritePriority
    .extern SharedStage_CommonResourceCommands
    .extern SharedUndergroundMineProfessorResourceCommands
    .extern UndergroundMine_LateSequenceResourceCommands
    .extern CommandStream_Setup
    .extern ImmediateCommandInterpreter_Run
    .extern UndergroundMineEncounter_CreateSevenForceHandoffAtC980
    .extern PaletteLoader_LoadFourLines
    .extern UndergroundMine_PaletteTable
    .extern Palette_LoadStageSecondaryTriple
    .extern StageTableEmptyObjectPlacementList
    .extern PlayerSelect_InitializeActivePlayerRecords
    .extern PlayerSelect_PlaceActivePlayerRecords
    .extern SceneCamera_ClearPlaneAVelocities
    .extern SceneCamera_ClearPlaneBVelocities
    .extern SceneCamera_GetActivePlayerCenter
    .extern SceneCamera_InitializeCoordinateQuartet
    .extern SceneCamera_SetPlaneAVelocities
    .extern SceneMap_InitializeBackground
    .extern SceneMap_InitializeForeground
    .extern SoundCommandQueue_Enqueue
    .extern StageProgress_ConfigurePlayerHealth
    .extern TitleMenu_LoadAuxTilesIfEnabled

#include "../gnu/hardware/vdp.inc"
    .include "../gnu/game_ram.inc"
    .include "../gnu/game/player_fields.inc"
    .include "../gnu/objects/selectors.inc"
    .include "../gnu/stages/underground_mine.inc"
    .include "../gnu/sound/sound_control.inc"

/*
 * @input UndergroundMinePersistentEntryOption.w zero=opening, ANY nonzero=reload;
 *        StageSelectionOffset=4, configured player/rank/scene/resource state
 * @trash D0-D7 A0-A5
 * @preserve A6
 * @effect immediate common/professor commands, four palettes, cart players,
 *         maps/bounds/clamps and empty placement cursor; C980 encounter or
 *         reload's Seven Force handoff. Port/decode/pool effects delegated.
 * @note No rollback/capacity guard; normal frame/interrupt environment required.
 *       Opening writes only the C980 selector; its prior fields are not cleared.
 *       Attract retains prior deferred-sound slots. Reload starts primary $4C,
 *       secondary $08, retains linked Y and velocity fractions except the
 *       boundary Y fractions explicitly cleared. CCR/X unspecified, SP balanced.
 */
UndergroundMine_Load:
    move.w  UndergroundMinePersistentEntryOption.w, d0
    move.w  d0, StageEntryOption.w
    bne.w  UndergroundMine_LoadAlternateEntry

/*
 * Default entry: load shared stage resources, then construct the active
 * players as mine-cart records before setting the initial view.
 */
    lea.l  SharedStage_CommonResourceCommands(pc), a0
    .if GH_PERF == 0
    nop
    .endif
    jsr  ImmediateCommandInterpreter_Run.l
    jsr  TitleMenu_LoadAuxTilesIfEnabled.l
    lea.l  SharedUndergroundMineProfessorResourceCommands(pc), a0
    .if GH_PERF == 0
    nop
    .endif
    jsr  ImmediateCommandInterpreter_Run.l
    lea.l  UndergroundMine_PaletteTable(pc), a0
    .if GH_PERF == 0
    nop
    .endif
    jsr  PaletteLoader_LoadFourLines.l
    move.w  #0x2, UndergroundMine_CorridorCurrentColor7.w
    move.w  #0x2, UndergroundMine_CorridorTargetColor7.w
/*
 * Byte offset 4 selects registry types $03EC/$03F0, whose common update
 * routine is MineCartPlayer_Update at $012C7A.
 */
    move.w  #PlayerRecordTypeSet_MineCart, PlayerRecordTypeTableOffset.w
    jsr  PlayerSelect_InitializeActivePlayerRecords.l
    jsr  StageProgress_ConfigurePlayerHealth.l
    move.w  #0xC0, d0
    move.w  #0x150, d1
    move.w  #0x0, d2
    jsr  PlayerSelect_PlaceActivePlayerRecords.l
    bsr.w  ActivePlayerRecords_SetSpritePriority
    move.w  #0x0, d0
    move.w  #0x0, d1
    move.w  #0x100, d2
    move.w  #0xFFF8, d3
    bsr.w  SceneCamera_InitializeCoordinateQuartet
    jsr  SceneMap_InitializeForeground.l
    jsr  SceneMap_InitializeBackground.l
    move.l  #0x70000, PlayerVelocityClampX.w
    move.l  #0x70000, PlayerVelocityClampY.w
    move.w  #UndergroundMine_PrimaryPhase_Opening, ScenePrimarySequenceStep.w
    move.w  #UndergroundMine_SecondaryPhase_Opening, SceneSecondarySequenceStep.w
    move.b  #SceneScroll_ForegroundPair, PlaneA_ScrollControlFlags.w
    /* The cart route has no standard-player lower-fall threshold. */
    clr.w  PlayerLowerFallBoundaryY.w
    move.w  #0x8F, PlayerBoundaryLeftX.w
    move.w  #0x1B0, PlayerBoundaryRightX.w
    move.w  #0x98, PlayerBoundaryTopY.w
    move.w  #0x160, PlayerBoundaryBottomY.w
    /* Directed playfield endpoints are 16.16; word writes set only the
     * integer halves. The scene sequence later moves/exchanges the longwords. */
    move.w  #0x120, PlayfieldBoundaryX0.w
    move.w  #0x150, PlayfieldBoundaryY0.w
    move.w  #0x880, PlayfieldBoundaryX1.w
    clr.l  PlayfieldBoundaryY1.w
    move.l  #0x20000, MineCartLinkedMotionX.w
    move.l  #0x40000, MineCartLinkedMotionY.w
    move.l  #0x20000, d0
    moveq  #0, d1
    bsr.w  SceneCamera_SetPlaneAVelocities
    bsr.w  SceneCamera_ClearPlaneBVelocities
    move.w  #ObjectSelector_UndergroundMineEncounter, FixedRecordC980.w
    move.l  #StageTableEmptyObjectPlacementList, ObjectPlacementListCursor.w
    jsr  Palette_LoadStageSecondaryTriple.l
    cmpi.w  #GameState_AttractGameplay, GameStateTableOffset.w
    beq.ps  UndergroundMine_LoadDone
    move.b  #Song_UndergroundMine, DeferredSoundCommand.w
    move.w  #0x12, DeferredSoundDelay.w
UndergroundMine_LoadDone:
    rts

UndergroundMine_LoadAlternateEntry:
/*
 * Reload shares resources/player construction, but skips the color-7 override
 * and directly enters the boss route. The differing partial writes are intact.
 */
    lea.l  SharedStage_CommonResourceCommands(pc), a0
    .if GH_PERF == 0
    nop
    .endif
    jsr  ImmediateCommandInterpreter_Run.l
    jsr  TitleMenu_LoadAuxTilesIfEnabled.l
    lea.l  SharedUndergroundMineProfessorResourceCommands(pc), a0
    .if GH_PERF == 0
    nop
    .endif
    jsr  ImmediateCommandInterpreter_Run.l
    lea.l  UndergroundMine_PaletteTable(pc), a0
    .if GH_PERF == 0
    nop
    .endif
    jsr  PaletteLoader_LoadFourLines.l
    move.w  #PlayerRecordTypeSet_MineCart, PlayerRecordTypeTableOffset.w
    jsr  PlayerSelect_InitializeActivePlayerRecords.l
    jsr  StageProgress_ConfigurePlayerHealth.l
    move.w  #0x120, d0
    move.w  #0xF0, d1
    move.w  #0x0, d2
    jsr  PlayerSelect_PlaceActivePlayerRecords.l
    bsr.w  ActivePlayerRecords_SetSpritePriority
    move.w  #0x200, d0
    move.w  #0x300, d1
    move.w  #0x100, d2
    move.w  #0x100, d3
    bsr.w  SceneCamera_InitializeCoordinateQuartet
    jsr  SceneMap_InitializeForeground.l
    jsr  SceneMap_InitializeBackground.l
    move.l  #0x70000, PlayerVelocityClampX.w
    move.l  #0x70000, PlayerVelocityClampY.w
    move.w  #UndergroundMine_PrimaryPhase_RightBoundary, ScenePrimarySequenceStep.w
    move.w  #UndergroundMine_SecondaryPhase_Parallax, SceneSecondarySequenceStep.w
    move.b  #SceneScroll_ForegroundPair, PlaneA_ScrollControlFlags.w
    clr.w  PlayerLowerFallBoundaryY.w
    move.w  #0x8F, PlayerBoundaryLeftX.w
    move.w  #0x1B0, PlayerBoundaryRightX.w
    move.w  #0x98, PlayerBoundaryTopY.w
    move.w  #0x160, PlayerBoundaryBottomY.w
    moveq  #0, d0
    move.l  d0, PlayfieldBoundaryX0.w
    move.l  d0, PlayfieldBoundaryX1.w
    move.w  #0xA0, PlayfieldBoundaryY0.w
    move.w  #0x150, PlayfieldBoundaryY1.w
    move.w  d0, PlayfieldBoundaryY0+2.w
    move.w  d0, PlayfieldBoundaryY1+2.w
    move.l  #0x100000, MineCartLinkedMotionX.w
    move.w  #0x200, MapCamera_PlaneA_X.w
    move.w  #0x200, SceneCamera_PlaneA_X.w
    move.w  #0x300, MapCamera_PlaneA_Y.w
    move.w  #0x300, SceneCamera_PlaneA_Y.w
    move.w  #0x10, SceneCamera_PlaneA_VelocityX.w
    clr.w  MapCamera_PlaneA_VelocityX.w
    clr.w  SceneCamera_PlaneA_VelocityY.w
    clr.w  MapCamera_PlaneA_VelocityY.w
    move.l  #StageTableEmptyObjectPlacementList, ObjectPlacementListCursor.w
    jsr  UndergroundMineEncounter_CreateSevenForceHandoffAtC980.l
    jsr  Palette_LoadStageSecondaryTriple.l
    cmpi.w  #GameState_AttractGameplay, GameStateTableOffset.w
    beq.ps  UndergroundMine_LoadAlternateDone
    move.b  #Song_UndergroundMine, DeferredSoundCommand.w
    move.w  #0x12, DeferredSoundDelay.w
UndergroundMine_LoadAlternateDone:
    rts

/*
 * Primary -> secondary -> palette, including fall-through into a new phase in
 * the same call. This owner does not integrate the published scene velocities.
 * @input ScenePrimarySequenceStep.w=$00..$9C by 4;
 *        SceneSecondarySequenceStep.w=$00..$0C by 4; route offset=0/2/4/6
 * @input D1.w fallback center Y in opening phase when no low active-player bit
 * @trash D0-D3 D6-D7 A0 A1 A5
 * @effect camera/map velocities and integer relocations, directed endpoints,
 *         player links/event flags, late resource command slot, sound queue,
 *         command decode scratch, cached R11/fixed Plane-A scroll lanes/colors.
 * @note No dispatch bounds guard. Private routes may call command/sound services
 *       but no direct ports; D4/D5 A2-A4 A6 preserved. Upper SR
 *       preserved, SP balanced. Final NZ from color 4, VC=0, X from frame bit 1.
 */
UndergroundMine_Update:
    bsr.ps  UndergroundMine_SceneSequence_RunPrimaryPhase
    bsr.w  UndergroundMine_SceneSequence_RunSecondaryPhase
    bra.w  UndergroundMine_UpdateScenePaletteCycle
UndergroundMine_SceneSequence_RunPrimaryPhase:
    move.w  ScenePrimarySequenceStep.w, d0
    asr.w  #0x1, d0
    lea.l  UndergroundMine_SceneSequence_PrimaryPhaseTable(pc, d0.w), a0
    adda.w  (a0), a0
    jmp  (a0)


UndergroundMine_SceneSequence_PrimaryPhaseTable:
    /* Slot-relative signed words; phase/2 indexes the physical word. */
    .2byte UndergroundMine_SceneSequence_InitialCameraApproach-.                /* $00 */
    .2byte UndergroundMine_SceneSequence_CorridorVerticalApproach-.             /* $04 */
    .2byte UndergroundMine_SceneSequence_CorridorHorizontalApproach-.           /* $08 */
    .2byte UndergroundMine_SceneSequence_AwaitMineCartTransition-.               /* $0C */
    .2byte UndergroundMine_SceneSequence_AccelerateCorridorExit-.                /* $10 */
    .2byte UndergroundMine_SceneSequence_CorridorExitHorizontalRun-.             /* $14 */
    .2byte UndergroundMine_SceneSequence_EnterLampTunnelTransition-.             /* $18 */
    .2byte UndergroundMine_SceneSequence_ScrollLampTunnelBands-.                 /* $1C */
    .2byte UndergroundMine_SceneSequence_EnterOuterTunnelTransition-.            /* $20 */
    .2byte UndergroundMine_SceneSequence_OuterTunnelHorizontalApproach-.         /* $24 */
    .2byte UndergroundMine_SceneSequence_OuterTunnelVerticalApproach-.           /* $28 */
    .2byte UndergroundMine_SceneSequence_ScrollOuterTunnelColumns-.              /* $2C */
    .2byte UndergroundMine_SceneSequence_UpdateOuterTunnelColumns-.              /* $30 */
    .2byte UndergroundMine_SceneSequence_ExitOuterTunnelTransition-.             /* $34 */
    .2byte UndergroundMine_SceneSequence_MineExitVerticalApproach-.              /* $38 */
    .2byte UndergroundMine_SceneSequence_LoadLateMineTiles-.                     /* $3C */
    .2byte UndergroundMine_SceneSequence_LateMineScrollAlignment-.               /* $40 */
    .2byte UndergroundMine_SceneSequence_SelectAlternateRoute-.                 /* $44 */
    .2byte UndergroundMine_SceneSequence_AlternateRouteCameraApproach-.          /* $48 */
    .2byte UndergroundMine_SceneSequence_EncounterRouteDispatchAtXBoundary-.     /* $4C */
    .2byte UndergroundMine_SceneSequence_EncounterRouteDispatchAtHorizontalBoundary-. /* $50 */
    .2byte UndergroundMine_SceneSequence_EncounterRouteDispatchAtVerticalBoundary-.   /* $54 */
    .2byte UndergroundMine_SceneSequence_EncounterRouteDispatchAtLowerBoundary-. /* $58 */
    .2byte UndergroundMine_SceneSequence_EncounterRouteRiseToHorizontalTurn-.    /* $5C */
    .2byte UndergroundMine_SceneSequence_EncounterRouteHorizontalDispatchLoop-.  /* $60 */
    .2byte UndergroundMine_SceneSequence_EncounterRouteVerticalApproach-.        /* $64 */
    .2byte UndergroundMine_SceneSequence_EncounterRouteVerticalDispatchLoop-.    /* $68 */
    .2byte UndergroundMine_SceneSequence_EncounterRouteReverseHorizontalApproach-. /* $6C */
    .2byte UndergroundMine_SceneSequence_EncounterRouteReverseHorizontalDispatchLoop-. /* $70 */
    .2byte UndergroundMine_SceneSequence_EncounterRouteReverseVerticalApproach-. /* $74 */
    .2byte UndergroundMine_SceneSequence_EncounterRouteReverseVerticalDispatchLoop-. /* $78 */
    .2byte UndergroundMine_SceneSequence_EncounterRouteFinalHorizontalApproach-. /* $7C */
    .2byte UndergroundMine_SceneSequence_EncounterRouteReverseHorizontalDispatchLoop-. /* $80 */
    .2byte UndergroundMine_SceneSequence_EncounterRouteFinalVerticalApproach-.   /* $84 */
    .2byte UndergroundMine_SceneSequence_EncounterRouteVerticalDispatchLoop-.    /* $88 */
    .2byte UndergroundMine_SceneSequence_EncounterRouteFinalHorizontalDispatchLoop-. /* $8C */
    .2byte UndergroundMine_SceneSequence_EncounterRouteHorizontalDispatchLoop-.  /* $90 */
    .2byte UndergroundMine_SceneSequence_EncounterRouteFinalReverseVerticalApproach-. /* $94 */
    .2byte UndergroundMine_SceneSequence_EncounterRouteReverseVerticalDispatchLoop-. /* $98 */
    .2byte UndergroundMine_SceneSequence_EncounterRouteComplete-.                /* $9C */

UndergroundMine_SceneSequence_InitialCameraApproach:
    /* Directed endpoints translate by the full scene delta until map Y=128. */
    cmpi.l  #0x800000, MapCamera_PlaneA_Y.w
    bge.ps  UndergroundMine_InitialCameraApproach_ReachInitialY
    move.l  SceneCamera_PlaneA_VelocityX.w, d0
    sub.l  d0, PlayfieldBoundaryX0.w
    sub.l  d0, PlayfieldBoundaryX1.w
    move.l  SceneCamera_PlaneA_VelocityY.w, d0
    sub.l  d0, PlayfieldBoundaryY0.w
    sub.l  d0, PlayfieldBoundaryY1.w
    bra.w  UndergroundMine_UpdateVerticalCameraFromPlayer
UndergroundMine_InitialCameraApproach_ReachInitialY:
    addq.w  #UndergroundMine_PhaseStep, ScenePrimarySequenceStep.w
    move.l  PlayfieldBoundaryX0.w, PlayfieldBoundaryX1.w
    move.l  #0x8800000, PlayfieldBoundaryX0.w
    move.l  PlayfieldBoundaryY0.w, PlayfieldBoundaryY1.w
    addi.w  #0x100, PlayfieldBoundaryY1.w
    clr.l  PlayfieldBoundaryY0.w
UndergroundMine_SceneSequence_CorridorVerticalApproach:
    cmpi.l  #0x1000000, MapCamera_PlaneA_Y.w
    bge.ps  UndergroundMine_CorridorVerticalApproach_ReachCameraY
    move.l  SceneCamera_PlaneA_VelocityX.w, d0
    sub.l  d0, PlayfieldBoundaryX0.w
    sub.l  d0, PlayfieldBoundaryX1.w
    move.l  SceneCamera_PlaneA_VelocityY.w, d0
    sub.l  d0, PlayfieldBoundaryY0.w
    sub.l  d0, PlayfieldBoundaryY1.w
    rts
UndergroundMine_CorridorVerticalApproach_ReachCameraY:
    addq.w  #UndergroundMine_PhaseStep, ScenePrimarySequenceStep.w
    move.l  #0x1000000, MapCamera_PlaneA_Y.w
    move.l  #0x1000000, SceneCamera_PlaneA_Y.w
    move.l  #-0x800000, PlayfieldBoundaryY0.w
    move.l  #0x1500000, PlayfieldBoundaryY1.w
    move.l  #0x20000, d0
    moveq  #0, d1
    bsr.w  SceneCamera_SetPlaneAVelocities
UndergroundMine_SceneSequence_CorridorHorizontalApproach:
    cmpi.l  #0x2000000, MapCamera_PlaneA_X.w
    bge.ps  UndergroundMine_CorridorHorizontalApproach_ReachCameraX
    move.l  SceneCamera_PlaneA_VelocityX.w, d0
    sub.l  d0, PlayfieldBoundaryX0.w
    sub.l  d0, PlayfieldBoundaryX1.w
    rts
UndergroundMine_CorridorHorizontalApproach_ReachCameraX:
    addq.w  #UndergroundMine_PhaseStep, ScenePrimarySequenceStep.w
    move.l  #0x2000000, MapCamera_PlaneA_X.w
    move.l  #0x2000000, SceneCamera_PlaneA_X.w
    move.w  #0x202, UndergroundMine_CorridorCurrentColor7.w
    move.w  #0x202, UndergroundMine_CorridorTargetColor7.w
    bset  #SceneEvent_RequestBit, SceneEventFlags.w
    bclr  #SceneEvent_FixedCameraBit, SceneEventFlags.w
    bsr.w  SceneCamera_ClearPlaneAVelocities
    bsr.w  ActivePlayerRecords_DisableCameraLink
    clr.l  MineCartLinkedMotionX.w
    clr.w  UndergroundMine_RouteModeOffset.w
UndergroundMine_SceneSequence_AwaitMineCartTransition:
/*
 * Wait for the Mine-local subsequence completion handshake.
 */
    tst.w  UndergroundMine_RouteModeOffset.w
    bne.ps  UndergroundMine_AwaitMineCartTransition_Advance
    rts
UndergroundMine_AwaitMineCartTransition_Advance:
    addq.w  #UndergroundMine_PhaseStep, ScenePrimarySequenceStep.w
    clr.l  MapCamera_PlaneA_VelocityX.w
UndergroundMine_SceneSequence_AccelerateCorridorExit:
/*
 * Accelerate the primary scene-camera X motion after the wait completes.
 */
    addi.l  #0x2000, SceneCamera_PlaneA_VelocityX.w
    cmpi.l  #0x100000, SceneCamera_PlaneA_VelocityX.w
    blt.ps  UndergroundMine_AccelerateCorridorExit_Continue
    move.l  #0x100000, SceneCamera_PlaneA_VelocityX.w
    move.l  SceneCamera_PlaneA_X.w, d0
    andi.l  #0x1FFFFFF, d0
    sub.l  SceneCamera_PlaneA_VelocityX.w, d0
    btst  #0x19, d0
    bne.ps  UndergroundMine_AccelerateCorridorExit_Complete
UndergroundMine_AccelerateCorridorExit_Continue:
    rts
UndergroundMine_AccelerateCorridorExit_Complete:
    addq.w  #UndergroundMine_PhaseStep, ScenePrimarySequenceStep.w
    andi.l  #0xFE000000, SceneCamera_PlaneA_X.w
    move.l  #0x100000, MineCartLinkedMotionX.w
    move.l  #0x100000, MineCartLinkedMotionY.w
    btst  #ActivePlayer1Bit, ActivePlayerMask.w
    beq.ps  UndergroundMine_AccelerateCorridorExit_SelectPlayer2Motion
    move.l  MineCartLinkedMotionX.w, Player1Record+playerLinkedMotionX.w
    bra.ps  UndergroundMine_AccelerateCorridorExit_ConfigureLinkedMotion
UndergroundMine_AccelerateCorridorExit_SelectPlayer2Motion:
    btst  #ActivePlayer2Bit, ActivePlayerMask.w
    beq.ps  UndergroundMine_AccelerateCorridorExit_ConfigureLinkedMotion
    move.l  MineCartLinkedMotionX.w, Player2Record+playerLinkedMotionX.w
UndergroundMine_AccelerateCorridorExit_ConfigureLinkedMotion:
    bsr.w  ActivePlayerRecords_EnableCameraLink
    move.l  #0x2000000, MapCamera_PlaneA_X.w
    move.l  #0x2000000, SceneCamera_PlaneA_X.w
    move.l  #0x1800000, PlayfieldBoundaryX0.w
    move.l  #0x00A00000, PlayfieldBoundaryY0.w /* scene Y = 160.0 */
    clr.l  PlayfieldBoundaryX1.w
    move.l  #0x1500000, PlayfieldBoundaryY1.w
    move.l  #0x100000, d0
    moveq  #0, d1
    bsr.w  SceneCamera_SetPlaneAVelocities
UndergroundMine_SceneSequence_CorridorExitHorizontalRun:
/*
 * Continue the corridor camera move with the player held near the right.
 */
    cmpi.l  #0x6000000, MapCamera_PlaneA_X.w
    bge.ps  UndergroundMine_CorridorExitHorizontalRun_ReachCameraX
    move.l  SceneCamera_PlaneA_VelocityX.w, d0
    sub.l  d0, PlayfieldBoundaryX0.w
    sub.l  d0, PlayfieldBoundaryX1.w
    rts
UndergroundMine_CorridorExitHorizontalRun_ReachCameraX:
    addq.w  #UndergroundMine_PhaseStep, ScenePrimarySequenceStep.w
    clr.w  MapCamera_PlaneA_VelocityX.w
    clr.w  UndergroundMine_RouteModeOffset.w
UndergroundMine_SceneSequence_EnterLampTunnelTransition:
    /* Wrap scene X first, then consume the encounter acknowledgement. */
    move.w  SceneCamera_PlaneA_X.w, d0
    andi.w  #UndergroundMine_ScrollWrapMask, d0
    bne.ps  UndergroundMine_EnterLampTunnelTransition_WaitForScrollAlignment
    subi.w  #UndergroundMine_ScrollWrapPixels, SceneCamera_PlaneA_X.w
    tst.w  UndergroundMine_RouteModeOffset.w
    bne.ps  UndergroundMine_EnterLampTunnelTransition_Advance
UndergroundMine_EnterLampTunnelTransition_WaitForScrollAlignment:
    rts
UndergroundMine_EnterLampTunnelTransition_Advance:
    addq.w  #UndergroundMine_PhaseStep, ScenePrimarySequenceStep.w
    move.b  #VDP_HScroll_PerTile+VDP_VScroll_WholePlane, VdpRegisterCache_ScrollModeValue.w
    move.b  #PlaneScroll_ManualHorizontalForegroundPair, PlaneA_ScrollControlFlags.w
    clr.w  UndergroundMine_RouteModeOffset.w
    clr.w  UndergroundMine_ScrollEntryResetWord.w
    move.b  #0xDA, d0
    jsr  SoundCommandQueue_Enqueue.l
UndergroundMine_SceneSequence_ScrollLampTunnelBands:
    move.w  SceneCamera_PlaneA_X.w, d0
    andi.w  #UndergroundMine_ScrollWrapMask, d0
    bne.ps  UndergroundMine_ScrollLampTunnelBands_UpdateScrollBands
    subi.w  #UndergroundMine_ScrollWrapPixels, SceneCamera_PlaneA_X.w
    tst.w  UndergroundMine_RouteModeOffset.w
    bne.ps  UndergroundMine_ScrollLampTunnelBands_Advance
UndergroundMine_ScrollLampTunnelBands_UpdateScrollBands:
    bra.w  UndergroundMine_UpdateHorizontalScrollBands
UndergroundMine_ScrollLampTunnelBands_Advance:
    addq.w  #UndergroundMine_PhaseStep, ScenePrimarySequenceStep.w
    move.b  #VDP_HScroll_WholePlane+VDP_VScroll_WholePlane, VdpRegisterCache_ScrollModeValue.w
    move.b  #SceneScroll_ForegroundPair, PlaneA_ScrollControlFlags.w
    move.w  #0xC00, MapCamera_PlaneA_X.w
    move.w  #0xC00, SceneCamera_PlaneA_X.w
    clr.w  MapCamera_PlaneA_VelocityX.w
    clr.w  UndergroundMine_RouteModeOffset.w
UndergroundMine_SceneSequence_EnterOuterTunnelTransition:
    move.w  SceneCamera_PlaneA_X.w, d0
    andi.w  #UndergroundMine_ScrollWrapMask, d0
    bne.ps  UndergroundMine_EnterOuterTunnelTransition_WaitForScrollAlignment
    subi.w  #UndergroundMine_ScrollWrapPixels, SceneCamera_PlaneA_X.w
    tst.w  UndergroundMine_RouteModeOffset.w
    bne.ps  UndergroundMine_EnterOuterTunnelTransition_Advance
UndergroundMine_EnterOuterTunnelTransition_WaitForScrollAlignment:
    rts
UndergroundMine_EnterOuterTunnelTransition_Advance:
    addq.w  #UndergroundMine_PhaseStep, ScenePrimarySequenceStep.w
    move.l  #0x3880000, PlayfieldBoundaryX1.w
    move.l  #0x2B80000, PlayfieldBoundaryX0.w
    move.l  #0x00A00000, PlayfieldBoundaryY1.w
    move.l  #0x1500000, PlayfieldBoundaryY0.w
    move.w  #0x10, MapCamera_PlaneA_VelocityX.w
UndergroundMine_SceneSequence_OuterTunnelHorizontalApproach:
    cmpi.l  #0xE000000, MapCamera_PlaneA_X.w
    bge.ps  UndergroundMine_OuterTunnelHorizontalApproach_ReachCameraX
    move.l  SceneCamera_PlaneA_VelocityX.w, d0
    sub.l  d0, PlayfieldBoundaryX1.w
    sub.l  d0, PlayfieldBoundaryX0.w
    rts
UndergroundMine_OuterTunnelHorizontalApproach_ReachCameraX:
    addq.w  #UndergroundMine_PhaseStep, ScenePrimarySequenceStep.w
    clr.w  SceneCamera_PlaneA_VelocityX.w
    clr.w  MapCamera_PlaneA_VelocityX.w
    move.w  #0x10, SceneCamera_PlaneA_VelocityY.w
    move.w  #0x10, MapCamera_PlaneA_VelocityY.w
UndergroundMine_SceneSequence_OuterTunnelVerticalApproach:
    cmpi.l  #0x3000000, MapCamera_PlaneA_Y.w
    bge.ps  UndergroundMine_OuterTunnelVerticalApproach_ReachCameraY
    move.l  SceneCamera_PlaneA_VelocityY.w, d0
    sub.l  d0, PlayfieldBoundaryY1.w
    sub.l  d0, PlayfieldBoundaryY0.w
    rts
UndergroundMine_OuterTunnelVerticalApproach_ReachCameraY:
    addq.w  #UndergroundMine_PhaseStep, ScenePrimarySequenceStep.w
    clr.w  MapCamera_PlaneA_VelocityY.w
    clr.w  UndergroundMine_RouteModeOffset.w
UndergroundMine_SceneSequence_ScrollOuterTunnelColumns:
    move.w  SceneCamera_PlaneA_Y.w, d0
    andi.w  #UndergroundMine_ScrollWrapMask, d0
    bne.ps  UndergroundMine_ScrollOuterTunnelColumns_WaitForScrollAlignment
    subi.w  #UndergroundMine_ScrollWrapPixels, SceneCamera_PlaneA_Y.w
    tst.w  UndergroundMine_RouteModeOffset.w
    bne.ps  UndergroundMine_ScrollOuterTunnelColumns_Advance
UndergroundMine_ScrollOuterTunnelColumns_WaitForScrollAlignment:
    rts
UndergroundMine_ScrollOuterTunnelColumns_Advance:
    addq.w  #UndergroundMine_PhaseStep, ScenePrimarySequenceStep.w
    move.b  #VDP_HScroll_WholePlane+VDP_VScroll_PerTwoTiles, VdpRegisterCache_ScrollModeValue.w
    move.b  #PlaneScroll_ManualVerticalForegroundPair, PlaneA_ScrollControlFlags.w
    clr.w  UndergroundMine_RouteModeOffset.w
    clr.w  UndergroundMine_ScrollEntryResetWord.w
    move.b  #0xDA, d0
    jsr  SoundCommandQueue_Enqueue.l
UndergroundMine_SceneSequence_UpdateOuterTunnelColumns:
    /* Original writes the masked integer Y back to RAM; D0 keeps the old Y.
     * An aligned result then subtracts $200, leaving integer Y=$FE00. */
    move.w  SceneCamera_PlaneA_Y.w, d0
    andi.w  #UndergroundMine_ScrollWrapMask, SceneCamera_PlaneA_Y.w
    bne.ps  UndergroundMine_UpdateOuterTunnelColumns_UpdateScrollColumns
    subi.w  #UndergroundMine_ScrollWrapPixels, SceneCamera_PlaneA_Y.w
    tst.w  UndergroundMine_RouteModeOffset.w
    bne.ps  UndergroundMine_UpdateOuterTunnelColumns_Advance
UndergroundMine_UpdateOuterTunnelColumns_UpdateScrollColumns:
    bra.w  UndergroundMine_UpdateVerticalScrollColumns
UndergroundMine_UpdateOuterTunnelColumns_Advance:
    addq.w  #UndergroundMine_PhaseStep, ScenePrimarySequenceStep.w
    move.b  #VDP_HScroll_WholePlane+VDP_VScroll_WholePlane, VdpRegisterCache_ScrollModeValue.w
    move.b  #SceneScroll_ForegroundPair, PlaneA_ScrollControlFlags.w
    clr.w  MapCamera_PlaneA_VelocityY.w
    clr.w  UndergroundMine_RouteModeOffset.w
UndergroundMine_SceneSequence_ExitOuterTunnelTransition:
    move.w  SceneCamera_PlaneA_Y.w, d0
    andi.w  #UndergroundMine_ScrollWrapMask, d0
    bne.ps  UndergroundMine_ExitOuterTunnelTransition_WaitForScrollAlignment
    subi.w  #UndergroundMine_ScrollWrapPixels, SceneCamera_PlaneA_Y.w
    tst.w  UndergroundMine_RouteModeOffset.w
    bne.ps  UndergroundMine_ExitOuterTunnelTransition_Advance
UndergroundMine_ExitOuterTunnelTransition_WaitForScrollAlignment:
    rts
UndergroundMine_ExitOuterTunnelTransition_Advance:
    addq.w  #UndergroundMine_PhaseStep, ScenePrimarySequenceStep.w
    move.l  PlayfieldBoundaryX0.w, d0
    move.l  PlayfieldBoundaryX1.w, PlayfieldBoundaryX0.w
    move.l  d0, PlayfieldBoundaryX1.w
    move.l  #0x3500000, PlayfieldBoundaryY1.w
    move.l  #0x2A00000, PlayfieldBoundaryY0.w
    move.w  #0x800, MapCamera_PlaneA_Y.w
    move.w  #0x10, MapCamera_PlaneA_VelocityY.w
UndergroundMine_SceneSequence_MineExitVerticalApproach:
    cmpi.l  #0xA000000, MapCamera_PlaneA_Y.w
    bge.ps  UndergroundMine_MineExitVerticalApproach_ReachCameraY
    move.l  SceneCamera_PlaneA_VelocityY.w, d0
    sub.l  d0, PlayfieldBoundaryY0.w
    sub.l  d0, PlayfieldBoundaryY1.w
    rts
UndergroundMine_MineExitVerticalApproach_ReachCameraY:
    addq.w  #UndergroundMine_PhaseStep, ScenePrimarySequenceStep.w
    move.w  #0x10, MapCamera_PlaneA_VelocityX.w
    move.w  #0x10, SceneCamera_PlaneA_VelocityX.w
    clr.w  MapCamera_PlaneA_VelocityY.w
    clr.w  SceneCamera_PlaneA_VelocityY.w
UndergroundMine_SceneSequence_LoadLateMineTiles:
    cmpi.l  #0x10000000, MapCamera_PlaneA_X.w
    bge.ps  UndergroundMine_LoadLateMineTiles_InstallTileCommands
    move.l  SceneCamera_PlaneA_VelocityX.w, d0
    sub.l  d0, PlayfieldBoundaryX0.w
    sub.l  d0, PlayfieldBoundaryX1.w
    rts
UndergroundMine_LoadLateMineTiles_InstallTileCommands:
    addq.w  #UndergroundMine_PhaseStep, ScenePrimarySequenceStep.w
    lea.l  UndergroundMine_LateSequenceResourceCommands(pc), a0
    .if GH_PERF == 0
    nop
    .endif
    jsr  CommandStream_Setup.l
    clr.w  MapCamera_PlaneA_VelocityX.w
    clr.w  UndergroundMine_RouteModeOffset.w
UndergroundMine_SceneSequence_LateMineScrollAlignment:
    move.w  SceneCamera_PlaneA_X.w, d0
    andi.w  #UndergroundMine_ScrollWrapMask, d0
    bne.ps  UndergroundMine_LateMineScrollAlignment_WaitForScrollAlignment
    subi.w  #UndergroundMine_ScrollWrapPixels, SceneCamera_PlaneA_X.w
    tst.w  UndergroundMine_RouteModeOffset.w
    bne.ps  UndergroundMine_LateMineScrollAlignment_Advance
UndergroundMine_LateMineScrollAlignment_WaitForScrollAlignment:
    rts
UndergroundMine_LateMineScrollAlignment_Advance:
    addq.w  #UndergroundMine_PhaseStep, ScenePrimarySequenceStep.w
    move.b  #VDP_HScroll_PerTile+VDP_VScroll_WholePlane, VdpRegisterCache_ScrollModeValue.w
    move.b  #PlaneScroll_ManualHorizontalForegroundPair, PlaneA_ScrollControlFlags.w
    clr.w  UndergroundMine_RouteModeOffset.w
    move.b  #0xDA, d0
    jsr  SoundCommandQueue_Enqueue.l
UndergroundMine_SceneSequence_SelectAlternateRoute:
    move.w  SceneCamera_PlaneA_X.w, d0
    andi.w  #UndergroundMine_ScrollWrapMask, d0
    bne.ps  UndergroundMine_SelectAlternateRoute_UpdateScrollBands
    subi.w  #UndergroundMine_ScrollWrapPixels, SceneCamera_PlaneA_X.w
    tst.w  UndergroundMine_RouteModeOffset.w
    bne.ps  UndergroundMine_SelectAlternateRoute_EnterAlternateRoute
UndergroundMine_SelectAlternateRoute_UpdateScrollBands:
    bra.w  UndergroundMine_UpdateHorizontalScrollBands
/*
 * UndergroundMine_SceneSequence_SelectAlternateRoute consumes the nested-scene completion
 * handshake on a tile boundary. If nonzero, it persists alternate entry option
 * $04 at $FFFFA214, switches to whole-plane scroll, and runs the camera to
 * X=$1A000000. UndergroundMine_SceneSequence_AlternateRouteCameraApproach clears the handshake and
 * restarts the primary script at $4C with the mine-cart linked motion and
 * camera positions expected by that route.
 */
UndergroundMine_SelectAlternateRoute_EnterAlternateRoute:
    addq.w  #UndergroundMine_PhaseStep, ScenePrimarySequenceStep.w
    move.w  #StageEntryOption_Alternate, StageEntryOption.w
    move.w  StageEntryOption.w, UndergroundMinePersistentEntryOption.w
    move.b  #VDP_HScroll_WholePlane+VDP_VScroll_WholePlane, VdpRegisterCache_ScrollModeValue.w
    move.b  #SceneScroll_ForegroundPair, PlaneA_ScrollControlFlags.w
    move.w  #0x1800, MapCamera_PlaneA_X.w
    move.w  #0x1800, SceneCamera_PlaneA_X.w
    move.w  #0x10, MapCamera_PlaneA_VelocityX.w
    move.w  #0x10, SceneCamera_PlaneA_VelocityX.w
UndergroundMine_SceneSequence_AlternateRouteCameraApproach:
    cmpi.l  #0x1A000000, MapCamera_PlaneA_X.w
    bge.ps  UndergroundMine_AlternateRouteCameraApproach_RestartRoute
    rts
UndergroundMine_AlternateRouteCameraApproach_RestartRoute:
    clr.w  UndergroundMine_RouteModeOffset.w
UndergroundMine_ResetRightwardEncounterRoute:
    /* Nested routes enter here, retaining the form-selected route mode. */
    move.w  #UndergroundMine_PrimaryPhase_RightBoundary, ScenePrimarySequenceStep.w
    move.l  #0x100000, MineCartLinkedMotionX.w
    move.l  #0x2000000, MapCamera_PlaneA_X.w
    move.l  #0x2000000, SceneCamera_PlaneA_X.w
    move.l  #0x3000000, MapCamera_PlaneA_Y.w
    move.l  #0x3000000, SceneCamera_PlaneA_Y.w
    move.l  #0x100000, SceneCamera_PlaneA_VelocityX.w
    clr.l  MapCamera_PlaneA_VelocityX.w
    clr.l  SceneCamera_PlaneA_VelocityY.w
    clr.l  MapCamera_PlaneA_VelocityY.w
UndergroundMine_SceneSequence_EncounterRouteDispatchAtXBoundary:
    move.w  SceneCamera_PlaneA_X.w, d0
    andi.w  #UndergroundMine_ScrollWrapMask, d0
    beq.ps  UndergroundMine_EncounterRouteDispatchAtXBoundary_DispatchAlignedSubphase
UndergroundMine_RightBoundaryRouteHold:
    rts
UndergroundMine_EncounterRouteDispatchAtXBoundary_DispatchAlignedSubphase:
    subi.w  #UndergroundMine_ScrollWrapPixels, SceneCamera_PlaneA_X.w
    move.w  UndergroundMine_RouteModeOffset.w, d0
    lea.l  UndergroundMine_RightwardBoundaryRouteTable(pc, d0.w), a0
    adda.w  (a0), a0
    jmp  (a0)


UndergroundMine_RightwardBoundaryRouteTable:
    /* Modes 0/2/4/6 are form policy, not a monotonically advancing substate. */
    .2byte UndergroundMine_RightBoundaryRouteHold-.
    .2byte UndergroundMine_SceneSequence_EncounterRoutePrepareVerticalLoop-.
    .2byte UndergroundMine_SceneSequence_EncounterRoutePrepareAtXBoundary-.
    .2byte UndergroundMine_SceneSequence_EncounterRoutePrepareFinalReverseVerticalApproach-.

UndergroundMine_SceneSequence_EncounterRoutePrepareAtXBoundary:
    move.w  #UndergroundMine_PrimaryPhase_LeftBoundary, ScenePrimarySequenceStep.w
    move.l  #-0x100000, MineCartLinkedMotionX.w
    move.l  #0x2000000, MapCamera_PlaneA_X.w
    move.l  #0x2000000, SceneCamera_PlaneA_X.w
    move.l  #0x4000000, MapCamera_PlaneA_Y.w
    move.l  #0x4000000, SceneCamera_PlaneA_Y.w
    move.l  #-0x100000, SceneCamera_PlaneA_VelocityX.w
    clr.l  MapCamera_PlaneA_VelocityX.w
    clr.l  SceneCamera_PlaneA_VelocityY.w
    clr.l  MapCamera_PlaneA_VelocityY.w
UndergroundMine_SceneSequence_EncounterRouteDispatchAtHorizontalBoundary:
    move.w  SceneCamera_PlaneA_X.w, d0
    andi.w  #UndergroundMine_ScrollWrapMask, d0
    beq.ps  UndergroundMine_EncounterRouteDispatchAtHorizontalBoundary_DispatchAlignedSubphase
UndergroundMine_LeftBoundaryRouteHold:
    rts
UndergroundMine_EncounterRouteDispatchAtHorizontalBoundary_DispatchAlignedSubphase:
    addi.w  #UndergroundMine_ScrollWrapPixels, SceneCamera_PlaneA_X.w
    move.w  UndergroundMine_RouteModeOffset.w, d0
    lea.l  UndergroundMine_LeftwardBoundaryRouteTable(pc, d0.w), a0
    adda.w  (a0), a0
    jmp  (a0)


UndergroundMine_LeftwardBoundaryRouteTable:
    .2byte UndergroundMine_ResetRightwardEncounterRoute-.
    .2byte UndergroundMine_SceneSequence_EncounterRoutePrepareFinalVerticalApproach-.
    .2byte UndergroundMine_LeftBoundaryRouteHold-.
    .2byte UndergroundMine_SceneSequence_EncounterRoutePrepareReverseVerticalLoop-.

UndergroundMine_SceneSequence_EncounterRoutePrepareAtVerticalBoundary:
    move.w  #UndergroundMine_PrimaryPhase_DownBoundary, ScenePrimarySequenceStep.w
    move.l  #0x100000, MineCartLinkedMotionY.w
    move.l  #0x4000000, MapCamera_PlaneA_X.w
    move.l  #0x4000000, SceneCamera_PlaneA_X.w
    move.l  #0x4000000, MapCamera_PlaneA_Y.w
    move.l  #0x4000000, SceneCamera_PlaneA_Y.w
    clr.l  SceneCamera_PlaneA_VelocityX.w
    clr.l  MapCamera_PlaneA_VelocityX.w
    move.l  #0x100000, SceneCamera_PlaneA_VelocityY.w
    clr.l  MapCamera_PlaneA_VelocityY.w
UndergroundMine_SceneSequence_EncounterRouteDispatchAtVerticalBoundary:
    move.w  SceneCamera_PlaneA_Y.w, d0
    andi.w  #UndergroundMine_ScrollWrapMask, d0
    beq.ps  UndergroundMine_EncounterRouteDispatchAtVerticalBoundary_DispatchAlignedSubphase
UndergroundMine_DownBoundaryRouteHold:
    rts
UndergroundMine_EncounterRouteDispatchAtVerticalBoundary_DispatchAlignedSubphase:
    subi.w  #UndergroundMine_ScrollWrapPixels, SceneCamera_PlaneA_Y.w
    move.w  UndergroundMine_RouteModeOffset.w, d0
    lea.l  UndergroundMine_DownwardBoundaryRouteTable(pc, d0.w), a0
    adda.w  (a0), a0
    jmp  (a0)


UndergroundMine_DownwardBoundaryRouteTable:
    .2byte UndergroundMine_SceneSequence_EncounterRoutePrepareFinalHorizontalDispatchLoop-.
    .2byte UndergroundMine_DownBoundaryRouteHold-.
    .2byte UndergroundMine_SceneSequence_EncounterRoutePrepareReverseHorizontalLoop-.
    .2byte UndergroundMine_SceneSequence_EncounterRoutePrepareAtNextVerticalBoundary-.

UndergroundMine_SceneSequence_EncounterRoutePrepareAtNextVerticalBoundary:
    move.w  #UndergroundMine_PrimaryPhase_UpBoundary, ScenePrimarySequenceStep.w
    move.l  #-0x100000, MineCartLinkedMotionY.w
    move.l  #0x0, MapCamera_PlaneA_X.w
    move.l  #0x0, SceneCamera_PlaneA_X.w
    move.l  #0x6000000, MapCamera_PlaneA_Y.w
    move.l  #0x6000000, SceneCamera_PlaneA_Y.w
    clr.l  SceneCamera_PlaneA_VelocityX.w
    clr.l  MapCamera_PlaneA_VelocityX.w
    move.l  #-0x100000, SceneCamera_PlaneA_VelocityY.w
    clr.l  MapCamera_PlaneA_VelocityY.w
UndergroundMine_SceneSequence_EncounterRouteDispatchAtLowerBoundary:
    move.w  SceneCamera_PlaneA_Y.w, d0
    andi.w  #UndergroundMine_ScrollWrapMask, d0
    beq.ps  UndergroundMine_EncounterRouteDispatchAtLowerBoundary_DispatchAlignedSubphase
UndergroundMine_UpBoundaryRouteHold:
    rts
UndergroundMine_EncounterRouteDispatchAtLowerBoundary_DispatchAlignedSubphase:
    addi.w  #UndergroundMine_ScrollWrapPixels, SceneCamera_PlaneA_Y.w
    move.w  UndergroundMine_RouteModeOffset.w, d0
    lea.l  UndergroundMine_UpwardBoundaryRouteTable(pc, d0.w), a0
    adda.w  (a0), a0
    jmp  (a0)


UndergroundMine_UpwardBoundaryRouteTable:
    .2byte UndergroundMine_SceneSequence_EncounterRoutePrepareLowerBoundaryLoop-.
    .2byte UndergroundMine_SceneSequence_EncounterRoutePrepareAtVerticalBoundary-.
    .2byte UndergroundMine_SceneSequence_EncounterRoutePrepareFinalLoop-.
    .2byte UndergroundMine_UpBoundaryRouteHold-.

UndergroundMine_SceneSequence_EncounterRoutePrepareLowerBoundaryLoop:
    move.w  #UndergroundMine_PrimaryPhase_UpThenRight, ScenePrimarySequenceStep.w
    move.l  #0xB80000, PlayfieldBoundaryX1.w
    move.l  #0x1880000, PlayfieldBoundaryX0.w
    move.l  #-0x1600000, PlayfieldBoundaryY1.w
    move.l  #-0xB00000, PlayfieldBoundaryY0.w
    move.l  #0x100000, MineCartLinkedMotionX.w
    move.l  #-0x100000, MineCartLinkedMotionY.w
    move.l  #0x0, MapCamera_PlaneA_X.w
    move.l  #0x0, SceneCamera_PlaneA_X.w
    move.l  #0x5000000, MapCamera_PlaneA_Y.w
    move.l  #0x5000000, SceneCamera_PlaneA_Y.w
    clr.l  SceneCamera_PlaneA_VelocityX.w
    clr.l  MapCamera_PlaneA_VelocityX.w
    move.l  #-0x100000, SceneCamera_PlaneA_VelocityY.w
    move.l  #-0x100000, MapCamera_PlaneA_VelocityY.w
UndergroundMine_SceneSequence_EncounterRouteRiseToHorizontalTurn:
    cmpi.l  #0x3000000, MapCamera_PlaneA_Y.w
    ble.ps  UndergroundMine_EncounterRouteRiseToHorizontalTurn_EnterHorizontalRun
    move.l  SceneCamera_PlaneA_VelocityY.w, d0
    sub.l  d0, PlayfieldBoundaryY0.w
    sub.l  d0, PlayfieldBoundaryY1.w
    rts
UndergroundMine_EncounterRouteRiseToHorizontalTurn_EnterHorizontalRun:
    move.w  #UndergroundMine_PrimaryPhase_RightDispatch, ScenePrimarySequenceStep.w
    move.l  #0x100000, SceneCamera_PlaneA_VelocityX.w
    move.l  #0x100000, MapCamera_PlaneA_VelocityX.w
    clr.l  SceneCamera_PlaneA_VelocityY.w
    clr.l  MapCamera_PlaneA_VelocityY.w
UndergroundMine_SceneSequence_EncounterRouteHorizontalDispatchLoop:
    cmpi.l  #0x2000000, MapCamera_PlaneA_X.w
    bge.ps  UndergroundMine_EncounterRouteHorizontalDispatchLoop_DispatchSubphase
    move.l  SceneCamera_PlaneA_VelocityX.w, d0
    sub.l  d0, PlayfieldBoundaryX0.w
    sub.l  d0, PlayfieldBoundaryX1.w
    rts
UndergroundMine_EncounterRouteHorizontalDispatchLoop_DispatchSubphase:
    move.w  UndergroundMine_RouteModeOffset.w, d0
    lea.l  UndergroundMine_RightwardRunRouteTable(pc, d0.w), a0
    adda.w  (a0), a0
    jmp  (a0)


UndergroundMine_RightwardRunRouteTable:
    .2byte UndergroundMine_ResetRightwardEncounterRoute-.
    .2byte UndergroundMine_SceneSequence_EncounterRoutePrepareVerticalLoop-.
    .2byte UndergroundMine_SceneSequence_EncounterRoutePrepareAtXBoundary-.
    .2byte UndergroundMine_SceneSequence_EncounterRoutePrepareFinalReverseVerticalApproach-.

UndergroundMine_SceneSequence_EncounterRoutePrepareVerticalLoop:
    move.w  #UndergroundMine_PrimaryPhase_RightThenDown, ScenePrimarySequenceStep.w
    move.l  #0x2B80000, PlayfieldBoundaryX0.w
    move.l  #0x3880000, PlayfieldBoundaryX1.w
    move.l  #0x00A00000, PlayfieldBoundaryY1.w
    move.l  #0x1500000, PlayfieldBoundaryY0.w
    move.l  #0x100000, MineCartLinkedMotionX.w
    move.l  #0x100000, MineCartLinkedMotionY.w
    move.l  #0x2000000, MapCamera_PlaneA_X.w
    move.l  #0x2000000, SceneCamera_PlaneA_X.w
    move.l  #0x3000000, MapCamera_PlaneA_Y.w
    move.l  #0x3000000, SceneCamera_PlaneA_Y.w
    move.l  #0x100000, SceneCamera_PlaneA_VelocityX.w
    move.l  #0x100000, MapCamera_PlaneA_VelocityX.w
    clr.l  SceneCamera_PlaneA_VelocityY.w
    clr.l  MapCamera_PlaneA_VelocityY.w
UndergroundMine_SceneSequence_EncounterRouteVerticalApproach:
    cmpi.l  #0x4000000, MapCamera_PlaneA_X.w
    bge.ps  UndergroundMine_EncounterRouteVerticalApproach_EnterVerticalRun
    move.l  SceneCamera_PlaneA_VelocityX.w, d0
    sub.l  d0, PlayfieldBoundaryX0.w
    sub.l  d0, PlayfieldBoundaryX1.w
    rts
UndergroundMine_EncounterRouteVerticalApproach_EnterVerticalRun:
    move.w  #UndergroundMine_PrimaryPhase_DownDispatch, ScenePrimarySequenceStep.w
    clr.l  SceneCamera_PlaneA_VelocityX.w
    clr.l  MapCamera_PlaneA_VelocityX.w
    move.l  #0x100000, SceneCamera_PlaneA_VelocityY.w
    move.l  #0x100000, MapCamera_PlaneA_VelocityY.w
UndergroundMine_SceneSequence_EncounterRouteVerticalDispatchLoop:
    cmpi.l  #0x5000000, MapCamera_PlaneA_Y.w
    bge.ps  UndergroundMine_EncounterRouteVerticalDispatchLoop_DispatchSubphase
    move.l  SceneCamera_PlaneA_VelocityY.w, d0
    sub.l  d0, PlayfieldBoundaryY0.w
    sub.l  d0, PlayfieldBoundaryY1.w
    rts
UndergroundMine_EncounterRouteVerticalDispatchLoop_DispatchSubphase:
    move.w  UndergroundMine_RouteModeOffset.w, d0
    lea.l  UndergroundMine_DownwardRunRouteTable(pc, d0.w), a0
    adda.w  (a0), a0
    jmp  (a0)


UndergroundMine_DownwardRunRouteTable:
    .2byte UndergroundMine_SceneSequence_EncounterRoutePrepareFinalHorizontalDispatchLoop-.
    .2byte UndergroundMine_SceneSequence_EncounterRoutePrepareAtVerticalBoundary-.
    .2byte UndergroundMine_SceneSequence_EncounterRoutePrepareReverseHorizontalLoop-.
    .2byte UndergroundMine_SceneSequence_EncounterRoutePrepareAtNextVerticalBoundary-.

UndergroundMine_SceneSequence_EncounterRoutePrepareReverseHorizontalLoop:
    move.w  #UndergroundMine_PrimaryPhase_DownThenLeft, ScenePrimarySequenceStep.w
    move.l  #0xB80000, PlayfieldBoundaryX0.w
    move.l  #0x1880000, PlayfieldBoundaryX1.w
    move.l  #0x2A00000, PlayfieldBoundaryY0.w
    move.l  #0x3500000, PlayfieldBoundaryY1.w
    move.l  #-0x100000, MineCartLinkedMotionX.w
    move.l  #0x100000, MineCartLinkedMotionY.w
    move.l  #0x4000000, MapCamera_PlaneA_X.w
    move.l  #0x4000000, SceneCamera_PlaneA_X.w
    move.l  #0x4000000, MapCamera_PlaneA_Y.w
    move.l  #0x4000000, SceneCamera_PlaneA_Y.w
    clr.l  SceneCamera_PlaneA_VelocityX.w
    clr.l  MapCamera_PlaneA_VelocityX.w
    move.l  #0x100000, SceneCamera_PlaneA_VelocityY.w
    move.l  #0x100000, MapCamera_PlaneA_VelocityY.w
UndergroundMine_SceneSequence_EncounterRouteReverseHorizontalApproach:
    cmpi.l  #0x6000000, MapCamera_PlaneA_Y.w
    bge.ps  UndergroundMine_EncounterRouteReverseHorizontalApproach_EnterReverseHorizontalRun
    move.l  SceneCamera_PlaneA_VelocityY.w, d0
    sub.l  d0, PlayfieldBoundaryY0.w
    sub.l  d0, PlayfieldBoundaryY1.w
    rts
UndergroundMine_EncounterRouteReverseHorizontalApproach_EnterReverseHorizontalRun:
    move.w  #UndergroundMine_PrimaryPhase_LeftDispatch, ScenePrimarySequenceStep.w
    move.l  #-0x100000, SceneCamera_PlaneA_VelocityX.w
    move.l  #-0x100000, MapCamera_PlaneA_VelocityX.w
    clr.l  SceneCamera_PlaneA_VelocityY.w
    clr.l  MapCamera_PlaneA_VelocityY.w
UndergroundMine_SceneSequence_EncounterRouteReverseHorizontalDispatchLoop:
    cmpi.l  #0x2000000, MapCamera_PlaneA_X.w
    ble.ps  UndergroundMine_EncounterRouteReverseHorizontalDispatchLoop_DispatchSubphase
    move.l  SceneCamera_PlaneA_VelocityX.w, d0
    sub.l  d0, PlayfieldBoundaryX0.w
    sub.l  d0, PlayfieldBoundaryX1.w
    rts
UndergroundMine_EncounterRouteReverseHorizontalDispatchLoop_DispatchSubphase:
    move.w  UndergroundMine_RouteModeOffset.w, d0
    lea.l  UndergroundMine_LeftwardRunRouteTable(pc, d0.w), a0
    adda.w  (a0), a0
    jmp  (a0)


UndergroundMine_LeftwardRunRouteTable:
    .2byte UndergroundMine_ResetRightwardEncounterRoute-.
    .2byte UndergroundMine_SceneSequence_EncounterRoutePrepareFinalVerticalApproach-.
    .2byte UndergroundMine_SceneSequence_EncounterRoutePrepareAtXBoundary-.
    .2byte UndergroundMine_SceneSequence_EncounterRoutePrepareReverseVerticalLoop-.

UndergroundMine_SceneSequence_EncounterRoutePrepareReverseVerticalLoop:
    move.w  #UndergroundMine_PrimaryPhase_LeftThenUp, ScenePrimarySequenceStep.w
    move.l  #-0x1480000, PlayfieldBoundaryX1.w
    move.l  #-0x780000, PlayfieldBoundaryX0.w
    move.l  #0x00A00000, PlayfieldBoundaryY0.w
    move.l  #0x1500000, PlayfieldBoundaryY1.w
    move.l  #-0x100000, MineCartLinkedMotionX.w
    move.l  #-0x100000, MineCartLinkedMotionY.w
    move.l  #0x2000000, MapCamera_PlaneA_X.w
    move.l  #0x2000000, SceneCamera_PlaneA_X.w
    move.l  #0x6000000, MapCamera_PlaneA_Y.w
    move.l  #0x6000000, SceneCamera_PlaneA_Y.w
    move.l  #-0x100000, SceneCamera_PlaneA_VelocityX.w
    move.l  #-0x100000, MapCamera_PlaneA_VelocityX.w
    clr.l  SceneCamera_PlaneA_VelocityY.w
    clr.l  MapCamera_PlaneA_VelocityY.w
UndergroundMine_SceneSequence_EncounterRouteReverseVerticalApproach:
    tst.l  MapCamera_PlaneA_X.w
    beq.ps  UndergroundMine_EncounterRouteReverseVerticalApproach_EnterReverseVerticalRun
    bmi.ps  UndergroundMine_EncounterRouteReverseVerticalApproach_EnterReverseVerticalRun
    move.l  SceneCamera_PlaneA_VelocityX.w, d0
    sub.l  d0, PlayfieldBoundaryX0.w
    sub.l  d0, PlayfieldBoundaryX1.w
    rts
UndergroundMine_EncounterRouteReverseVerticalApproach_EnterReverseVerticalRun:
    move.w  #UndergroundMine_PrimaryPhase_UpDispatch, ScenePrimarySequenceStep.w
    clr.l  SceneCamera_PlaneA_VelocityX.w
    clr.l  MapCamera_PlaneA_VelocityX.w
    move.l  #-0x100000, SceneCamera_PlaneA_VelocityY.w
    move.l  #-0x100000, MapCamera_PlaneA_VelocityY.w
UndergroundMine_SceneSequence_EncounterRouteReverseVerticalDispatchLoop:
    cmpi.l  #0x4000000, MapCamera_PlaneA_Y.w
    ble.ps  UndergroundMine_EncounterRouteReverseVerticalDispatchLoop_DispatchSubphase
    move.l  SceneCamera_PlaneA_VelocityY.w, d0
    sub.l  d0, PlayfieldBoundaryY0.w
    sub.l  d0, PlayfieldBoundaryY1.w
    rts
UndergroundMine_EncounterRouteReverseVerticalDispatchLoop_DispatchSubphase:
    move.w  UndergroundMine_RouteModeOffset.w, d0
    lea.l  UndergroundMine_UpwardRunRouteTable(pc, d0.w), a0
    adda.w  (a0), a0
    jmp  (a0)


UndergroundMine_UpwardRunRouteTable:
    .2byte UndergroundMine_SceneSequence_EncounterRoutePrepareLowerBoundaryLoop-.
    .2byte UndergroundMine_SceneSequence_EncounterRoutePrepareAtVerticalBoundary-.
    .2byte UndergroundMine_SceneSequence_EncounterRoutePrepareFinalLoop-.
    .2byte UndergroundMine_SceneSequence_EncounterRoutePrepareAtNextVerticalBoundary-.

UndergroundMine_SceneSequence_EncounterRoutePrepareFinalLoop:
    move.w  #UndergroundMine_PrimaryPhase_UpThenLeft, ScenePrimarySequenceStep.w
    move.l  #0xB80000, PlayfieldBoundaryX0.w
    move.l  #0x1880000, PlayfieldBoundaryX1.w
    move.l  #-0x1600000, PlayfieldBoundaryY1.w
    move.l  #-0xB00000, PlayfieldBoundaryY0.w
    move.l  #-0x100000, MineCartLinkedMotionX.w
    move.l  #-0x100000, MineCartLinkedMotionY.w
    move.l  #0x4000000, MapCamera_PlaneA_X.w
    move.l  #0x4000000, SceneCamera_PlaneA_X.w
    move.l  #0x5000000, MapCamera_PlaneA_Y.w
    move.l  #0x5000000, SceneCamera_PlaneA_Y.w
    clr.l  SceneCamera_PlaneA_VelocityX.w
    clr.l  MapCamera_PlaneA_VelocityX.w
    move.l  #-0x100000, SceneCamera_PlaneA_VelocityY.w
    move.l  #-0x100000, MapCamera_PlaneA_VelocityY.w
UndergroundMine_SceneSequence_EncounterRouteFinalHorizontalApproach:
    cmpi.l  #0x3000000, MapCamera_PlaneA_Y.w
    ble.ps  UndergroundMine_EncounterRouteFinalHorizontalApproach_EnterHorizontalRun
    move.l  SceneCamera_PlaneA_VelocityY.w, d0
    sub.l  d0, PlayfieldBoundaryY0.w
    sub.l  d0, PlayfieldBoundaryY1.w
    rts
UndergroundMine_EncounterRouteFinalHorizontalApproach_EnterHorizontalRun:
    move.w  #UndergroundMine_PrimaryPhase_FinalLeftDispatch, ScenePrimarySequenceStep.w
    move.l  #-0x100000, SceneCamera_PlaneA_VelocityX.w
    move.l  #-0x100000, MapCamera_PlaneA_VelocityX.w
    clr.l  SceneCamera_PlaneA_VelocityY.w
    clr.l  MapCamera_PlaneA_VelocityY.w
    bra.w  UndergroundMine_SceneSequence_EncounterRouteReverseHorizontalDispatchLoop
UndergroundMine_SceneSequence_EncounterRoutePrepareFinalVerticalApproach:
    move.w  #UndergroundMine_PrimaryPhase_LeftThenDown, ScenePrimarySequenceStep.w
    move.l  #-0x1480000, PlayfieldBoundaryX1.w
    move.l  #-0x780000, PlayfieldBoundaryX0.w
    move.l  #0x00A00000, PlayfieldBoundaryY1.w
    move.l  #0x1500000, PlayfieldBoundaryY0.w
    move.l  #-0x100000, MineCartLinkedMotionX.w
    move.l  #0x100000, MineCartLinkedMotionY.w
    move.l  #0x2000000, MapCamera_PlaneA_X.w
    move.l  #0x2000000, SceneCamera_PlaneA_X.w
    move.l  #0x3000000, MapCamera_PlaneA_Y.w
    move.l  #0x3000000, SceneCamera_PlaneA_Y.w
    move.l  #-0x100000, SceneCamera_PlaneA_VelocityX.w
    move.l  #-0x100000, MapCamera_PlaneA_VelocityX.w
    clr.l  SceneCamera_PlaneA_VelocityY.w
    clr.l  MapCamera_PlaneA_VelocityY.w
UndergroundMine_SceneSequence_EncounterRouteFinalVerticalApproach:
    tst.l  MapCamera_PlaneA_X.w
    beq.ps  UndergroundMine_EncounterRouteFinalVerticalApproach_EnterVerticalRun
    bmi.ps  UndergroundMine_EncounterRouteFinalVerticalApproach_EnterVerticalRun
    move.l  SceneCamera_PlaneA_VelocityX.w, d0
    sub.l  d0, PlayfieldBoundaryX0.w
    sub.l  d0, PlayfieldBoundaryX1.w
    rts
UndergroundMine_EncounterRouteFinalVerticalApproach_EnterVerticalRun:
    move.w  #UndergroundMine_PrimaryPhase_FinalDownDispatch, ScenePrimarySequenceStep.w
    clr.l  SceneCamera_PlaneA_VelocityX.w
    clr.l  MapCamera_PlaneA_VelocityX.w
    move.l  #0x100000, SceneCamera_PlaneA_VelocityY.w
    move.l  #0x100000, MapCamera_PlaneA_VelocityY.w
    bra.w  UndergroundMine_SceneSequence_EncounterRouteVerticalDispatchLoop
UndergroundMine_SceneSequence_EncounterRoutePrepareFinalHorizontalDispatchLoop:
    move.w  #UndergroundMine_PrimaryPhase_DownThenRight, ScenePrimarySequenceStep.w
    move.l  #0xB80000, PlayfieldBoundaryX1.w
    move.l  #0x1880000, PlayfieldBoundaryX0.w
    move.l  #0x2A00000, PlayfieldBoundaryY0.w
    move.l  #0x3500000, PlayfieldBoundaryY1.w
    move.l  #0x100000, MineCartLinkedMotionX.w
    move.l  #0x100000, MineCartLinkedMotionY.w
    move.l  #0x0, MapCamera_PlaneA_X.w
    move.l  #0x0, SceneCamera_PlaneA_X.w
    move.l  #0x4000000, MapCamera_PlaneA_Y.w
    move.l  #0x4000000, SceneCamera_PlaneA_Y.w
    clr.l  SceneCamera_PlaneA_VelocityX.w
    clr.l  MapCamera_PlaneA_VelocityX.w
    move.l  #0x100000, SceneCamera_PlaneA_VelocityY.w
    move.l  #0x100000, MapCamera_PlaneA_VelocityY.w
UndergroundMine_SceneSequence_EncounterRouteFinalHorizontalDispatchLoop:
    cmpi.l  #0x6000000, MapCamera_PlaneA_Y.w
    bge.ps  UndergroundMine_EncounterRouteFinalHorizontalDispatchLoop_EnterHorizontalRun
    move.l  SceneCamera_PlaneA_VelocityY.w, d0
    sub.l  d0, PlayfieldBoundaryY0.w
    sub.l  d0, PlayfieldBoundaryY1.w
    rts
UndergroundMine_EncounterRouteFinalHorizontalDispatchLoop_EnterHorizontalRun:
    move.w  #UndergroundMine_PrimaryPhase_FinalRightDispatch, ScenePrimarySequenceStep.w
    move.l  #0x100000, SceneCamera_PlaneA_VelocityX.w
    move.l  #0x100000, MapCamera_PlaneA_VelocityX.w
    clr.l  SceneCamera_PlaneA_VelocityY.w
    clr.l  MapCamera_PlaneA_VelocityY.w
    bra.w  UndergroundMine_SceneSequence_EncounterRouteHorizontalDispatchLoop
UndergroundMine_SceneSequence_EncounterRoutePrepareFinalReverseVerticalApproach:
    move.w  #UndergroundMine_PrimaryPhase_RightThenUp, ScenePrimarySequenceStep.w
    move.l  #0x2B80000, PlayfieldBoundaryX0.w
    move.l  #0x3880000, PlayfieldBoundaryX1.w
    move.l  #0x00A00000, PlayfieldBoundaryY0.w
    move.l  #0x1500000, PlayfieldBoundaryY1.w
    move.l  #0x100000, MineCartLinkedMotionX.w
    move.l  #-0x100000, MineCartLinkedMotionY.w
    move.l  #0x2000000, MapCamera_PlaneA_X.w
    move.l  #0x2000000, SceneCamera_PlaneA_X.w
    move.l  #0x6000000, MapCamera_PlaneA_Y.w
    move.l  #0x6000000, SceneCamera_PlaneA_Y.w
    move.l  #0x100000, SceneCamera_PlaneA_VelocityX.w
    move.l  #0x100000, MapCamera_PlaneA_VelocityX.w
    clr.l  SceneCamera_PlaneA_VelocityY.w
    clr.l  MapCamera_PlaneA_VelocityY.w
UndergroundMine_SceneSequence_EncounterRouteFinalReverseVerticalApproach:
    cmpi.l  #0x4000000, MapCamera_PlaneA_X.w
    bge.ps  UndergroundMine_EncounterRouteFinalReverseVerticalApproach_EnterReverseVerticalRun
    move.l  SceneCamera_PlaneA_VelocityX.w, d0
    sub.l  d0, PlayfieldBoundaryX0.w
    sub.l  d0, PlayfieldBoundaryX1.w
    rts
UndergroundMine_EncounterRouteFinalReverseVerticalApproach_EnterReverseVerticalRun:
    move.w  #UndergroundMine_PrimaryPhase_FinalUpDispatch, ScenePrimarySequenceStep.w
    clr.l  SceneCamera_PlaneA_VelocityX.w
    clr.l  MapCamera_PlaneA_VelocityX.w
    move.l  #-0x100000, SceneCamera_PlaneA_VelocityY.w
    move.l  #-0x100000, MapCamera_PlaneA_VelocityY.w
    bra.w  UndergroundMine_SceneSequence_EncounterRouteReverseVerticalDispatchLoop
UndergroundMine_SceneSequence_EncounterRouteComplete:
    /* Reserved terminal row; this owner has no producer for primary $9C. */
    rts
/*
 * Wrapped WORD centerY-$138, positive signed results only; no four-pixel cap.
 * Only the two velocity integer halves change, retaining their fractions.
 * @trash D0 D1
 * @note Center helper: exact mask 3 averages wrapped longs; otherwise bit 0
 *       wins bit 1; no low active bit retains incoming D0/D1. Upper SR retained,
 *       final NZ from stored D1.w, VC=0, X from subtraction, SP balanced.
 * @input D1.w fallback camera Y used when no low ActivePlayerMask bit is set
 */
UndergroundMine_UpdateVerticalCameraFromPlayer:
    jsr  SceneCamera_GetActivePlayerCenter(pc)
    .if GH_PERF == 0
    nop
    .endif
    subi.w  #0x138, d1
    bgt.ps  UndergroundMine_StoreVerticalCameraVelocity
    moveq  #0, d1
UndergroundMine_StoreVerticalCameraVelocity:
    move.w  d1, SceneCamera_PlaneA_VelocityY.w
    move.w  d1, MapCamera_PlaneA_VelocityY.w
    rts
/*
 * Fixed Plane-A tile rows: 0..4 and 25..27 use -scene X, 5..24 use -map X.
 * @trash D0 D1
 * @effect 28 words, stride $20, in the DEFAULT buffer, not HScrollDmaSource;
 *         Plane-B words/padding retained. No queue/port write.
 * @note D0/D1 high words retained; NZ from final scene word, VC=0, X from map
 *       NEG (nonzero input). Upper SR retained, SP balanced.
 */
UndergroundMine_UpdateHorizontalScrollBands:
    move.w  SceneCamera_PlaneA_X.w, d0
    neg.w  d0
    move.w  MapCamera_PlaneA_X.w, d1
    neg.w  d1
    move.w  d0, UndergroundMine_PlaneATileScrollRows+0x0.w
    move.w  d0, UndergroundMine_PlaneATileScrollRows+0x20.w
    move.w  d0, UndergroundMine_PlaneATileScrollRows+0x40.w
    move.w  d0, UndergroundMine_PlaneATileScrollRows+0x60.w
    move.w  d0, UndergroundMine_PlaneATileScrollRows+0x80.w
    move.w  d1, UndergroundMine_PlaneATileScrollRows+0xA0.w
    move.w  d1, UndergroundMine_PlaneATileScrollRows+0xC0.w
    move.w  d1, UndergroundMine_PlaneATileScrollRows+0xE0.w
    move.w  d1, UndergroundMine_PlaneATileScrollRows+0x100.w
    move.w  d1, UndergroundMine_PlaneATileScrollRows+0x120.w
    move.w  d1, UndergroundMine_PlaneATileScrollRows+0x140.w
    move.w  d1, UndergroundMine_PlaneATileScrollRows+0x160.w
    move.w  d1, UndergroundMine_PlaneATileScrollRows+0x180.w
    move.w  d1, UndergroundMine_PlaneATileScrollRows+0x1A0.w
    move.w  d1, UndergroundMine_PlaneATileScrollRows+0x1C0.w
    move.w  d1, UndergroundMine_PlaneATileScrollRows+0x1E0.w
    move.w  d1, UndergroundMine_PlaneATileScrollRows+0x200.w
    move.w  d1, UndergroundMine_PlaneATileScrollRows+0x220.w
    move.w  d1, UndergroundMine_PlaneATileScrollRows+0x240.w
    move.w  d1, UndergroundMine_PlaneATileScrollRows+0x260.w
    move.w  d1, UndergroundMine_PlaneATileScrollRows+0x280.w
    move.w  d1, UndergroundMine_PlaneATileScrollRows+0x2A0.w
    move.w  d1, UndergroundMine_PlaneATileScrollRows+0x2C0.w
    move.w  d1, UndergroundMine_PlaneATileScrollRows+0x2E0.w
    move.w  d1, UndergroundMine_PlaneATileScrollRows+0x300.w
    move.w  d0, UndergroundMine_PlaneATileScrollRows+0x320.w
    move.w  d0, UndergroundMine_PlaneATileScrollRows+0x340.w
    move.w  d0, UndergroundMine_PlaneATileScrollRows+0x360.w
    rts
/*
 * Fixed Plane-A two-tile columns: 0..3 and 16..19 use scene Y, 4..15 map Y.
 * @trash D0 D1
 * @effect 20 words, stride 4, in the DEFAULT buffer, not VScrollDmaSource;
 *         Plane-B words retained. Values are not negated; no queue/port write.
 * @note D0/D1 high words retained; NZ from final scene word, VC=0, X retained.
 *       Upper SR retained, SP balanced.
 */
UndergroundMine_UpdateVerticalScrollColumns:
    move.w  SceneCamera_PlaneA_Y.w, d0
    move.w  MapCamera_PlaneA_Y.w, d1
    move.w  d0, UndergroundMine_PlaneAColumnScrollWords+0x00.w
    move.w  d0, UndergroundMine_PlaneAColumnScrollWords+0x04.w
    move.w  d0, UndergroundMine_PlaneAColumnScrollWords+0x08.w
    move.w  d0, UndergroundMine_PlaneAColumnScrollWords+0x0C.w
    move.w  d1, UndergroundMine_PlaneAColumnScrollWords+0x10.w
    move.w  d1, UndergroundMine_PlaneAColumnScrollWords+0x14.w
    move.w  d1, UndergroundMine_PlaneAColumnScrollWords+0x18.w
    move.w  d1, UndergroundMine_PlaneAColumnScrollWords+0x1C.w
    move.w  d1, UndergroundMine_PlaneAColumnScrollWords+0x20.w
    move.w  d1, UndergroundMine_PlaneAColumnScrollWords+0x24.w
    move.w  d1, UndergroundMine_PlaneAColumnScrollWords+0x28.w
    move.w  d1, UndergroundMine_PlaneAColumnScrollWords+0x2C.w
    move.w  d1, UndergroundMine_PlaneAColumnScrollWords+0x30.w
    move.w  d1, UndergroundMine_PlaneAColumnScrollWords+0x34.w
    move.w  d1, UndergroundMine_PlaneAColumnScrollWords+0x38.w
    move.w  d1, UndergroundMine_PlaneAColumnScrollWords+0x3C.w
    move.w  d0, UndergroundMine_PlaneAColumnScrollWords+0x40.w
    move.w  d0, UndergroundMine_PlaneAColumnScrollWords+0x44.w
    move.w  d0, UndergroundMine_PlaneAColumnScrollWords+0x48.w
    move.w  d0, UndergroundMine_PlaneAColumnScrollWords+0x4C.w
    rts
UndergroundMine_SceneSequence_RunSecondaryPhase:
    move.w  SceneSecondarySequenceStep.w, d0
    asr.w  #0x1, d0
    lea.l  UndergroundMine_SceneSequence_SecondaryPhaseTable(pc, d0.w), a0
    adda.w  (a0), a0
    jmp  (a0)


UndergroundMine_SceneSequence_SecondaryPhaseTable:
    .2byte UndergroundMine_SceneSequence_SecondaryAwaitPlaneAHorizontalThreshold-.
    .2byte UndergroundMine_SceneSequence_SecondaryAwaitPlaneBVerticalThreshold-.
    .2byte UndergroundMine_SceneSequence_SecondaryApplyParallaxVelocities-.
    .2byte UndergroundMine_SceneSequence_SecondaryComplete-.

UndergroundMine_SceneSequence_SecondaryAwaitPlaneAHorizontalThreshold:
    cmpi.l  #0x2000000, SceneCamera_PlaneA_X.w
    bge.ps  UndergroundMine_AdvanceSecondaryAfterPlaneAHorizontalThreshold
    rts
UndergroundMine_AdvanceSecondaryAfterPlaneAHorizontalThreshold:
    addq.w  #UndergroundMine_PhaseStep, SceneSecondarySequenceStep.w
UndergroundMine_SceneSequence_SecondaryAwaitPlaneBVerticalThreshold:
    cmpi.l  #0x1000000, SceneCamera_PlaneB_Y.w
    blt.ps  UndergroundMine_UpdateSecondaryParallaxWhilePlaneBApproaches
    addq.w  #UndergroundMine_PhaseStep, SceneSecondarySequenceStep.w
    move.l  #0x1000000, SceneCamera_PlaneB_Y.w
    move.l  #0x1000000, MapCamera_PlaneB_Y.w
UndergroundMine_SceneSequence_SecondaryApplyParallaxVelocities:
    move.l  SceneCamera_PlaneA_VelocityX.w, d0
    asr.l  #0x1, d0
    move.l  d0, SceneCamera_PlaneB_VelocityX.w
    clr.l  MapCamera_PlaneB_VelocityX.w
    move.l  SceneCamera_PlaneA_VelocityY.w, d1
    asr.l  #0x2, d1
    move.l  d1, SceneCamera_PlaneB_VelocityY.w
    clr.l  MapCamera_PlaneB_VelocityY.w
    rts
UndergroundMine_SceneSequence_SecondaryComplete:
    /* Reserved terminal row; this owner has no producer for secondary $0C. */
    rts
UndergroundMine_UpdateSecondaryParallaxWhilePlaneBApproaches:
    /* While B.Y<256, its map Y moves too; phase $08 clears that map velocity. */
    move.l  SceneCamera_PlaneA_VelocityX.w, d0
    asr.l  #0x1, d0
    move.l  d0, SceneCamera_PlaneB_VelocityX.w
    clr.l  MapCamera_PlaneB_VelocityX.w
    move.l  SceneCamera_PlaneA_VelocityY.w, d1
    asr.l  #0x2, d1
    move.l  d1, SceneCamera_PlaneB_VelocityY.w
    move.l  d1, MapCamera_PlaneB_VelocityY.w
    rts
/*
 * Shared with the Professor story scene. Eight samples, eight frames/sample,
 * repeat every 64 frames; overwrite current colors even during palette fade.
 * @input SceneFrameCounter.w arbitrary
 * @trash D0 D1
 * @effect only current line-1 colors 1..4; target palette/queues/ports untouched
 * @note D0/D1 high words retained; NZ from color 4, VC=0, X from ASR's last
 *       shifted bit (frame bit 1). Upper SR retained, SP balanced.
 */
UndergroundMine_UpdateScenePaletteCycle:
    move.w  SceneFrameCounter.w, d0
    asr.w  #0x2, d0
    andi.w  #0xE, d0
    move.w  UndergroundMine_PaletteCycleColor1Samples(pc, d0.w), d1
    move.w  d1, UndergroundMine_CycleColor1.w
    move.w  UndergroundMine_PaletteCycleColor2Samples(pc, d0.w), d1
    move.w  d1, UndergroundMine_CycleColor2.w
    move.w  UndergroundMine_PaletteCycleColor3Samples(pc, d0.w), d1
    move.w  d1, UndergroundMine_CycleColor3.w
    move.w  UndergroundMine_PaletteCycleColor4Samples(pc, d0.w), d1
    move.w  d1, UndergroundMine_CycleColor4.w
    rts

/*
 * @developer_asset assets/source/palettes/standalone/underground_mine_sequence_0.json $00566A $00567A
 */

UndergroundMine_PaletteCycleColor1Samples:
    .incbin "../../assets/generated/palettes/underground_mine_sequence_0.bin"

/*
 * @developer_asset assets/source/palettes/standalone/underground_mine_sequence_1.json $00567A $00568A
 */

UndergroundMine_PaletteCycleColor2Samples:
    .incbin "../../assets/generated/palettes/underground_mine_sequence_1.bin"

/*
 * @developer_asset assets/source/palettes/standalone/underground_mine_sequence_2.json $00568A $00569A
 */

UndergroundMine_PaletteCycleColor3Samples:
    .incbin "../../assets/generated/palettes/underground_mine_sequence_2.bin"

/*
 * @developer_asset assets/source/palettes/standalone/underground_mine_sequence_3.json $00569A $0056AA
 */

UndergroundMine_PaletteCycleColor4Samples:
    .incbin "../../assets/generated/palettes/underground_mine_sequence_3.bin"
