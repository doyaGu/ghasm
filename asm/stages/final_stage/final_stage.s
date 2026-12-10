/* MODULE OWNERSHIP */
/* @module final_stage $008238 $008DEE */
/* @region m68k_code scene_line_scroll_advance $008238 $0082F4 */
/* @region structured_data scene_line_scroll_band_order $0082F4 $008334 */
/* @region structured_data scene_line_scroll_line_deltas $008334 $008534 */
/* @region m68k_code final_stage_sky_streak_upload $008534 $00854C */
/* @region pointer_table final_stage_sky_streak_frame_sources $00854C $00855C */
/* @region m68k_code final_stage_loader $00855C $008744 */
/* @region pointer_table final_stage_primary_step_table $008744 $00876A */
/* @region m68k_code final_stage_primary_phases $00876A $008D3E */
/* @region palette final_stage_sky_gradient $008D3E $008D52 */
/* @region m68k_code final_stage_cloud_palette $008D52 $008D7E */
/* @region palette final_stage_cloud_colors $008D7E $008D9E */
/* @region m68k_code final_stage_secondary_dispatch $008D9E $008DCE */
/* @region palette final_stage_horizon_colors $008DCE $008DEE */
/* @external ActivePlayerRecords_DisableCameraLink $00424E */
/* @external ActivePlayerRecords_EnableCameraLink $00422C */
/* @external ActivePlayerRecords_SetSpritePriority $0041BE */
/* @external SharedStage_CommonResourceCommands $008FC0 */
/* @external FinalStage_DefaultResourceCommands $009598 */
/* @external FinalStage_ArenaResourceCommands $00960A */
/* @external FinalStage_SkyStreakFrame0 $0D5414 */
/* @external FinalStage_SkyStreakFrame1 $0D5616 */
/* @external FinalStage_SkyStreakFrame2 $0D5818 */
/* @external FinalStage_SkyStreakFrame3 $0D5A1A */
/* @external ImmediateCommandInterpreter_Run $0022DE */
/* @external PaletteLoader_LoadFourLines $001BE4 */
/* @external FinalStage_DefaultPaletteTable $0096EC */
/* @external FinalStage_ArenaPaletteTable $0096FC */
/* @external Palette_LoadStagePrimaryTriple $02A12E */
/* @external LateGameEmptyObjectPlacementList $01B45A */
/* @external PlayerSelect_ApplyRecordTypeSet $00EFF6 */
/* @external PlayerSelect_InitializeActivePlayerRecords $00EE2A */
/* @external PlayerSelect_PlaceActivePlayerRecords $00F070 */
/* @external SceneCamera_ClampStepToFour $008EAE */
/* @external SceneCamera_ClearPlaneAVelocities $0041AC */
/* @external SceneCamera_ClearPlaneBVelocities $00442E */
/* @external SceneCamera_GetActivePlayerCenter $008DEE */
/* @external SceneCamera_InitializeCoordinateQuartet $008EE8 */
/* @external SceneCamera_UpdateAutoFollow $004094 */
/* @external SceneLineScroll_InitialValues $0081F8 */
/* @external SceneMap_InitializeBackground $00A6A2 */
/* @external SceneMap_InitializeForeground $00A692 */
/* @external SoundCommandQueue_Enqueue $003196 */
/* @external StageProgress_ConfigurePlayerHealth $00EF94 */
/* @external TitleMenu_LoadAuxTilesIfEnabled $01B7EA */
/* @external VdpDmaQueue_Append4x4Block $001AB0 */
/* @external VdpDmaQueue_Append4x4BlockWithShadow $001AB8 */
/* @external VdpDmaQueue_AppendLengthPrefixedTransfer $001B86 */
/* END MODULE OWNERSHIP */
/*
 * Final Stage loader, camera-gated scene sequence and palette animation.
 * Entry zero installs the command-scene controller; any nonzero entry resumes
 * at the arena horizon. Primary phases use stride four despite WORD table
 * entries; completed gates can execute following phases in the same call.
 * SceneEventFlags bit 7 is the external scene controller's hold handshake.
 * Intro controls player flags, two map-patch sets and a shared Q16.16 drift.
 * Retreat installs transition player selectors; the black-screen gate commits
 * the persistent arena entry before replacing resources and the C980 director.
 * Secondary dispatch is inert. Only early camera paths animate sky colours;
 * retreat/transition paths return without it, and $44 updates the horizon.
 * The opening flat/banded line-scroll services are shared with Spaceflight.
 * Constructors retain unlisted fields; phase/counter and DMA capacity checks
 * are caller obligations. Natural completion and hardware timing are unproved.
 */

    .section .rom.final_stage,"ax",@progbits

    .global SceneLineScroll_AdvanceFlat
    .global SceneLineScroll_AdvanceBanded
    .global FinalStage_Load
    .global FinalStage_Update

    .extern ActivePlayerRecords_DisableCameraLink
    .extern ActivePlayerRecords_EnableCameraLink
    .extern ActivePlayerRecords_SetSpritePriority
    .extern SharedStage_CommonResourceCommands
    .extern FinalStage_DefaultResourceCommands
    .extern FinalStage_ArenaResourceCommands
    .extern FinalStage_SkyStreakFrame0
    .extern FinalStage_SkyStreakFrame1
    .extern FinalStage_SkyStreakFrame2
    .extern FinalStage_SkyStreakFrame3
    .extern ImmediateCommandInterpreter_Run
    .extern PaletteLoader_LoadFourLines
    .extern FinalStage_DefaultPaletteTable
    .extern FinalStage_ArenaPaletteTable
    .extern Palette_LoadStagePrimaryTriple
    .extern LateGameEmptyObjectPlacementList
    .extern PlayerSelect_ApplyRecordTypeSet
    .extern PlayerSelect_InitializeActivePlayerRecords
    .extern PlayerSelect_PlaceActivePlayerRecords
    .extern SceneCamera_ClampStepToFour
    .extern SceneCamera_ClearPlaneAVelocities
    .extern SceneCamera_ClearPlaneBVelocities
    .extern SceneCamera_GetActivePlayerCenter
    .extern SceneCamera_InitializeCoordinateQuartet
    .extern SceneCamera_UpdateAutoFollow
    .extern SceneLineScroll_InitialValues
    .extern SceneMap_InitializeBackground
    .extern SceneMap_InitializeForeground
    .extern SoundCommandQueue_Enqueue
    .extern StageProgress_ConfigurePlayerHealth
    .extern TitleMenu_LoadAuxTilesIfEnabled
    .extern VdpDmaQueue_Append4x4Block
    .extern VdpDmaQueue_Append4x4BlockWithShadow
    .extern VdpDmaQueue_AppendLengthPrefixedTransfer

    .include "../../gnu/shared_routines.inc"

#include "../../gnu/hardware/vdp.inc"
    .include "../../gnu/game_ram.inc"
    .include "../../gnu/game/player_fields.inc"
    .include "../../gnu/game/shared_scene_fields.inc"
    .include "../../gnu/objects/selectors.inc"
    .include "../../gnu/objects/record_fields.inc"
    .include "../../gnu/stages/final_stage.inc"
    .include "../../gnu/sound/sound_control.inc"
    .include "../../gnu/game_vdp.inc"

/*
 * Type $05BC/$05C0 reuses offset $48 for transition-local state. It is not the
 * shared recAngle interpretation used by ordinary object families.
 */
.equ FinalStagePlayer1TransitionField48, Player1Record+scriptedDisplayRole
.equ FinalStagePlayer2TransitionField48, Player2Record+scriptedDisplayRole
    .equ FinalStage_InitPhase, 0x0

/* Spaceflight supplies a nonnegative ramp count. Multiples of 16 below $40
 * queue sky frames 0..3; all calls advance 200 Q16.16 rows, accelerating each
 * delta by its signed fractional word before accumulating the offset.
 * @input FinalStage_LineScrollCounter.w; initialized line buffers; queue capacity
 * @trash A0 A1 A2 A3 D0 D1 D7
 * @effect Line offsets/deltas and Plane-B HScroll words; optional 16-byte DMA
 *         queue record/cursor, no direct hardware writes
 * @note Publication reads offset high words without clearing their fractions;
 *       paired Plane-A words are untouched. Upper SR unchanged, CCR/X unspecified.
 *       Negative multiples can index before the frame table.
 */
SceneLineScroll_AdvanceFlat:
    move.w  FinalStage_LineScrollCounter.w, d0
    cmpi.w  #0x40, d0
    bge.ps  SceneLineScroll_AdvanceFlatLines
    move.w  d0, d1
    andi.w  #0xF, d1
    bne.ps  SceneLineScroll_AdvanceFlatLines
    asr.w  #0x2, d0
    bsr.w  FinalStage_UploadSkyStreakFrame
SceneLineScroll_AdvanceFlatLines:
    /* Accelerate each Q16.16 delta by a signed word, then add to its offset. */
    lea.l  SceneLineScroll_LineDeltas(pc), a0
    .if GH_PERF == 0
    nop
    .endif
    lea.l  SceneLineScrollOffsets.w, a1
    lea.l  SceneLineScrollDeltas.w, a2
    lea.l  FinalStage_LineScrollPlaneBWords.w, a3
    move.w  #SceneLineScroll_RowCount-1, d0
SceneLineScroll_AdvanceFlatLoop:
    move.w  (a0)+, d1
    ext.l  d1
    add.l  (a2), d1
    move.l  d1, (a2)+
    add.l  (a1), d1
    move.l  d1, (a1)+
    swap  d1
    move.w  d1, (a3)
    addq.w  #0x4, a3
    dbra  d0, SceneLineScroll_AdvanceFlatLoop
    rts
/* Refresh the band selected by frame-counter bits 1..5, then accumulate all
 * 200 rows without flat acceleration. Every eighth ramp count below $20
 * queues frames 3,2,1,0 in reverse order.
 * @input FinalStage_LineScrollCounter.w nonnegative; line buffers; queue capacity
 * @trash A0 A1 A2 A3 A4 D0 D1 D2 D7
 * @effect Selected line deltas, all offsets/Plane-B HScroll words, optional
 *         16-byte DMA queue record/cursor; no direct hardware writes
 * @note Row/profile index counts down from 199, not from the output row zero.
 *       Upper SR unchanged, CCR/X unspecified; negative counters are unchecked.
 */
SceneLineScroll_AdvanceBanded:
    move.w  FinalStage_LineScrollCounter.w, d0
    cmpi.w  #0x20, d0
    bge.ps  SceneLineScroll_AdvanceBandedLines
    move.w  d0, d1
    andi.w  #0x7, d0
    bne.ps  SceneLineScroll_AdvanceBandedLines
    asr.w  #0x1, d1
    move.w  #0xC, d0
    sub.w  d1, d0
    bsr.w  FinalStage_UploadSkyStreakFrame
SceneLineScroll_AdvanceBandedLines:
    move.w  SceneFrameCounter.w, d0
    andi.w  #0x3E, d0
    move.w  SceneLineScroll_BandOrder(pc, d0.w), d2
    lea.l  SceneLineScroll_LineDeltas(pc), a0
    .if GH_PERF == 0
    nop
    .endif
    lea.l  SceneLineScrollOffsets.w, a1
    lea.l  SceneLineScrollDeltas.w, a2
    lea.l  FinalStage_LineScrollPlaneBWords.w, a3
    lea.l  SceneLineScroll_InitialValues(pc), a4
    move.w  #SceneLineScroll_RowCount-1, d0
SceneLineScroll_AdvanceBandedLoop:
    move.w  d0, d1
    andi.w  #0x1F, d1
    cmp.w  d2, d1
    bne.ps  SceneLineScroll_AccumulateBandedLine
    move.w  d0, d1
    andi.w  #0xF, d1
    asl.w  #0x2, d1
    move.l  (a4, d1.w), (a2)
SceneLineScroll_AccumulateBandedLine:
    move.l  (a1), d1
    add.l  (a2)+, d1
    move.l  d1, (a1)+
    swap  d1
    move.w  d1, (a3)
    addq.w  #0x4, a3
    dbra  d0, SceneLineScroll_AdvanceBandedLoop
    rts

/*
 * A permutation of $00..$1F: the banded variant only refreshes the
 * band whose number matches the low five bits of the current line, so
 * frame bit 0 is ignored. Each band is refreshed on two consecutive frames
 * in a 64-frame cycle, in this order.
 */
SceneLineScroll_BandOrder:
    .2byte  0x000E,0x0009,0x001B,0x0003,0x0013,0x000D,0x0006,0x0012
    .2byte  0x0019,0x0001,0x0018,0x0015,0x000C,0x001C,0x0005,0x0016
    .2byte  0x0007,0x001A,0x000F,0x001E,0x0004,0x0000,0x0017,0x0008
    .2byte  0x000A,0x0014,0x000B,0x0002,0x0010,0x001D,0x001F,0x0011

/*
 * One signed fractional acceleration per line, added to SceneLineScrollDeltas
 * by the flat variant before it accumulates SceneLineScrollOffsets.
 * The 200-row loop reads the first 200 words; the final 56 native words are
 * retained but have no reader in the known flat/banded caller chain.
 */
SceneLineScroll_LineDeltas:
    .2byte  0xDB1D,0xF0C1,0xE840,0xD9CB,0xBF5B,0xF103,0xCF0F,0xED83
    .2byte  0xDC56,0xF405,0xF6A2,0xE311,0xEA42,0xE472,0xBD10,0xD9BD
    .2byte  0xCB00,0xD2A1,0xCAE8,0xCA11,0xC755,0xF247,0xD3F9,0xE7DD
    .2byte  0xE5CD,0xC14D,0xDABD,0xE254,0xD52B,0xC9BC,0xC062,0xC454
    .2byte  0xC48B,0xD0D5,0xCB77,0xD6C3,0xE317,0xE53E,0xEF30,0xC714
    .2byte  0xE162,0xDE56,0xBD56,0xF3E9,0xEE65,0xBEA9,0xCCCE,0xE1D3
    .2byte  0xCA13,0xCB7F,0xBEC4,0xFA34,0xE79A,0xCB8F,0xEC73,0xD645
    .2byte  0xF939,0xBED1,0xE794,0xF834,0xDFB9,0xC171,0xD761,0xF465
    .2byte  0xD789,0xEBDF,0xDC44,0xECDA,0xDD7A,0xE203,0xC421,0xE0AD
    .2byte  0xE513,0xE38E,0xF93D,0xF1B9,0xDA92,0xCF6C,0xF5CA,0xE259
    .2byte  0xCA81,0xEC55,0xE610,0xED48,0xE8F0,0xE883,0xC339,0xF9A8
    .2byte  0xD254,0xE27E,0xD0B8,0xCD1E,0xBFFC,0xED12,0xC657,0xBE1A
    .2byte  0xCA2B,0xE063,0xD0DC,0xC834,0xF1D7,0xEA17,0xF357,0xC4B2
    .2byte  0xCBFD,0xEEB1,0xF30B,0xE926,0xC89F,0xEDFD,0xD7F7,0xCE34
    .2byte  0xEF5C,0xBCA7,0xEC00,0xE071,0xCBAA,0xC4E7,0xC2BC,0xBD68
    .2byte  0xE2B2,0xE057,0xF3DD,0xDEB6,0xECC8,0xBCE5,0xD239,0xD555
    .2byte  0xEC85,0xDEE4,0xC972,0xF6F5,0xDD83,0xF23C,0xEC46,0xBF86
    .2byte  0xD4B4,0xBCC2,0xDD75,0xC8D2,0xCC60,0xE3A3,0xDD4A,0xDA48
    .2byte  0xF5B9,0xD5F9,0xE5C8,0xF2D4,0xCA1D,0xCE80,0xDF73,0xCEE9
    .2byte  0xF5E7,0xBE62,0xD8B8,0xCCA0,0xD6F2,0xD32E,0xC9FA,0xEFFA
    .2byte  0xE8AB,0xE9E7,0xD03A,0xE941,0xD7D1,0xE139,0xE861,0xDF8D
    .2byte  0xD7CC,0xDCC6,0xD52D,0xE163,0xF3A8,0xEB9F,0xF9B7,0xBD78
    .2byte  0xF4AC,0xE3CE,0xD29D,0xE593,0xD89B,0xE510,0xD7D0,0xDD90
    .2byte  0xF187,0xD4A1,0xF0FC,0xD880,0xE94D,0xC42F,0xC68F,0xC5EE
    .2byte  0xC2B0,0xD5F0,0xD968,0xF13D,0xD216,0xCFCF,0xEB1E,0xF52C
    .2byte  0xC7D9,0xEFC1,0xE0E9,0xE57C,0xC64B,0xF336,0xEB31,0xF0A8
    .2byte  0xDD4A,0xE3AC,0xDBB1,0xDBD3,0xE57B,0xDA5D,0xF448,0xDAC0
    .2byte  0xD525,0xCD19,0xD85D,0xE5FA,0xC8AD,0xD62E,0xEAEB,0xD114
    .2byte  0xD8AA,0xC983,0xC330,0xC30B,0xF7A5,0xC8C4,0xC1EE,0xD2C7
    .2byte  0xF16F,0xE8B7,0xF15C,0xE9C0,0xC61E,0xD9AD,0xF9AD,0xEEBE
    .2byte  0xFAA5,0xE515,0xD43A,0xDAB8,0xD90E,0xF22B,0xC74F,0xF9DE
    .2byte  0xFA57,0xE3CD,0xD48F,0xFAB2,0xD3E7,0xC16E,0xE404,0xCD51

FinalStage_UploadSkyStreakFrame:
    movea.l  FinalStage_SkyStreakFrameSources(pc, d0.w), a1
    move.w  #0x20, d0
    movea.w  VdpDmaQueue_Cursor.w, a0
    jsr  VdpDmaQueue_AppendLengthPrefixedTransfer.l
    move.w  a0, VdpDmaQueue_Cursor.w
    rts

FinalStage_SkyStreakFrameSources:
    .4byte  FinalStage_SkyStreakFrame0
    .4byte  FinalStage_SkyStreakFrame1
    .4byte  FinalStage_SkyStreakFrame2
    .4byte  FinalStage_SkyStreakFrame3

/* Install the default command scene or the arena reload profile. Both routes
 * load common resources, place standard players, initialize both maps and
 * cameras, stop velocities and publish an empty placement list. Attract mode
 * retains the existing deferred sound fields; it still performs the load.
 * @input FinalStagePersistentEntryOption.w; initialized shared stage reset,
 *        active-player/options state, supervisor VDP/Z80 service domain
 * @trash A0 A1 A2 A3 A4 A5 D0 D1 D2 D3 D4 D5 D6 D7
 * @effect Resource decoder/map RAM, palettes, player types/health/bounds,
 *         scene steps and C980 selector/phase; synchronous VDP/Z80 hardware
 * @note Nonzero entry values all select arena. Only the C980 selector and phase
 *       are initialized here. A6 survives; no public CCR result. Shared upload
 *       services mask/restore SR and wait for bus grant without timeout.
 */
FinalStage_Load:
    move.w  FinalStagePersistentEntryOption.w, d0
    move.w  d0, StageEntryOption.w
    bne.w  FinalStage_LoadAlternateEntry
    lea.l  SharedStage_CommonResourceCommands(pc), a0
    .if GH_PERF == 0
    nop
    .endif
    jsr  ImmediateCommandInterpreter_Run.l
    jsr  TitleMenu_LoadAuxTilesIfEnabled.l
    lea.l  FinalStage_DefaultResourceCommands(pc), a0
    .if GH_PERF == 0
    nop
    .endif
    jsr  ImmediateCommandInterpreter_Run.l
    lea.l  FinalStage_DefaultPaletteTable(pc), a0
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
    move.w  #0x400, d1
    move.w  #0x200, d2
    move.w  #0x100, d3
    bsr.w  SceneCamera_InitializeCoordinateQuartet
    jsr  SceneMap_InitializeForeground.l
    jsr  SceneMap_InitializeBackground.l
    move.w  #0x180, PlayerLowerFallBoundaryY.w
    move.w  #0x8F, PlayerBoundaryLeftX.w
    move.w  #0x1B0, PlayerBoundaryRightX.w
    move.w  #0x80, PlayerBoundaryTopY.w
    move.w  #0x1C0, PlayerBoundaryBottomY.w
    move.l  #0x70000, PlayerVelocityClampX.w
    move.l  #0x70000, PlayerVelocityClampY.w
    move.w  #0x0, ScenePrimarySequenceStep.w
    move.w  #0x0, SceneSecondarySequenceStep.w
    bsr.w  SceneCamera_ClearPlaneAVelocities
    bsr.w  SceneCamera_ClearPlaneBVelocities
    move.w  #ObjectSelector_FinalStageEncounterSequence, FixedRecordC980.w
    move.w  #FinalStage_InitPhase, FinalStage_FixedControllerPhase.w
    move.l  #LateGameEmptyObjectPlacementList, ObjectPlacementListCursor.w
    jsr  Palette_LoadStagePrimaryTriple.l
    cmpi.w  #GameState_AttractGameplay, GameStateTableOffset.w
    beq.ps  FinalStage_LoadDone
    move.b  #0x98, DeferredSoundCommand.w
    move.w  #0x12, DeferredSoundDelay.w
FinalStage_LoadDone:
    rts
FinalStage_LoadAlternateEntry:
    lea.l  SharedStage_CommonResourceCommands(pc), a0
    .if GH_PERF == 0
    nop
    .endif
    jsr  ImmediateCommandInterpreter_Run.l
    jsr  TitleMenu_LoadAuxTilesIfEnabled.l
    lea.l  FinalStage_ArenaResourceCommands(pc), a0
    .if GH_PERF == 0
    nop
    .endif
    jsr  ImmediateCommandInterpreter_Run.l
    lea.l  FinalStage_ArenaPaletteTable(pc), a0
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
    move.w  #0x1A00, d0
    move.w  #0x200, d1
    move.w  #0x800, d2
    move.w  #0x100, d3
    bsr.w  SceneCamera_InitializeCoordinateQuartet
    jsr  SceneMap_InitializeForeground.l
    jsr  SceneMap_InitializeBackground.l
    move.w  #0x180, PlayerLowerFallBoundaryY.w
    move.w  #0x9F, PlayerBoundaryLeftX.w
    move.w  #0x1A0, PlayerBoundaryRightX.w
    move.w  #0x80, PlayerBoundaryTopY.w
    move.w  #0x1C0, PlayerBoundaryBottomY.w
    move.l  #0x70000, PlayerVelocityClampX.w
    move.l  #0x70000, PlayerVelocityClampY.w
    move.w  #FinalStage_PrimaryPhase_MaintainArenaHorizon, ScenePrimarySequenceStep.w
    move.w  #0x0, SceneSecondarySequenceStep.w
    bsr.w  SceneCamera_ClearPlaneAVelocities
    bsr.w  SceneCamera_ClearPlaneBVelocities
    move.l  #LateGameEmptyObjectPlacementList, ObjectPlacementListCursor.w
    jsr  Palette_LoadStagePrimaryTriple.l
    bsr.w  ActivePlayerRecords_SetSpritePriority
    move.w  #ObjectSelector_GoldenSilver, FixedRecordC980.w
    clr.w  FinalStage_FixedControllerPhase.w
    cmpi.w  #GameState_AttractGameplay, GameStateTableOffset.w
    beq.ps  FinalStage_LoadAlternateDone
    move.b  #Song_FinalArena, DeferredSoundCommand.w
    move.w  #0x80, DeferredSoundDelay.w
FinalStage_LoadAlternateDone:
    rts
/* The stage frame owns gates and requests, not scene-event combat or palette
 * fade execution. Transition-to-arena calls shared synchronous resource/map
 * services; other rows only publish RAM, palette or queued map patches.
 * @input ScenePrimarySequenceStep.w stride-four $00..$48; scene event/fade
 *        handshake, cameras and active players; DMA capacity and loader domain
 * @input D1.w retained no-player fallback consumed by vertical-follow rows
 * @trash A0 A1 A2 A3 A4 A5 D0 D1 D2 D3 D4 D5 D6 D7
 * @effect Camera positions/velocities, player bounds/flags/types, scene/reload
 *         state, palettes and DMA queue; arena commit may write VDP/Z80 hardware
 * @note Unchecked table index. No-player center leaves dispatch D0/D1 unchanged:
 *       at $30 its X fails the retreat gate. No public CCR result; A6 survives.
 *       Secondary state is read after every primary return but writes nothing.
 */
FinalStage_Update:
    bsr.ps  FinalStage_DispatchPrimaryScenePhase
    bra.w  FinalStage_DispatchSecondaryStep
FinalStage_DispatchPrimaryScenePhase:
    move.w  ScenePrimarySequenceStep.w, d0
    asr.w  #0x1, d0
    lea.l  FinalStage_PrimaryScenePhaseTable(pc, d0.w), a0
    adda.w  (a0), a0
    jmp  (a0)

FinalStage_PrimaryScenePhaseTable:
    .2byte  FinalStage_PrimaryPhase_ApproachCameraX0350-. /* sequence offset $00 */
    .2byte  FinalStage_PrimaryPhase_AwaitCameraEventAtX0350-. /* sequence offset $04 */
    .2byte  FinalStage_PrimaryPhase_ApproachCameraX08C0-. /* sequence offset $08 */
    .2byte  FinalStage_PrimaryPhase_ApproachCameraY0200-. /* sequence offset $0C */
    .2byte  FinalStage_PrimaryPhase_ApproachCameraX0AD0-. /* sequence offset $10 */
    .2byte  FinalStage_PrimaryPhase_AwaitCameraEventAtX0AD0-. /* sequence offset $14 */
    .2byte  FinalStage_PrimaryPhase_ApproachCameraX1000-. /* sequence offset $18 */
    .2byte  FinalStage_PrimaryPhase_AwaitCameraEventAtX1000-. /* sequence offset $1C */
    .2byte  FinalStage_PrimaryPhase_ApproachIntroCameraX1300-. /* sequence offset $20 */
    .2byte  FinalStage_PrimaryPhase_AwaitIntroSceneEvent-. /* sequence offset $24 */
    .2byte  FinalStage_PrimaryPhase_ApproachIntroCameraY0200-. /* sequence offset $28 */
    .2byte  FinalStage_PrimaryPhase_ApproachCameraX1450-. /* sequence offset $2C */
    .2byte  FinalStage_PrimaryPhase_AwaitPlayerRetreatPosition-. /* sequence offset $30 */
    .2byte  FinalStage_PrimaryPhase_RetreatCameraToX1430-. /* sequence offset $34 */
    .2byte  FinalStage_PrimaryPhase_AwaitRetreatSceneEvent-. /* sequence offset $38 */
    .2byte  FinalStage_PrimaryPhase_AdvanceCameraToX1470-. /* sequence offset $3C */
    .2byte  FinalStage_PrimaryPhase_TransitionToFinalArena-. /* sequence offset $40 */
    .2byte  FinalStage_PrimaryPhase_MaintainFinalArenaHorizon-. /* sequence offset $44 */
    .2byte  FinalStage_PrimaryPhase_FinalArenaGameplay-. /* sequence offset $48 */

FinalStage_PrimaryPhase_ApproachCameraX0350:
    cmpi.l  #0x3500000, MapCamera_PlaneA_X.w
    bge.ps  FinalStage_ReachCameraX0350
    bsr.w  SceneCamera_UpdateAutoFollow
    bra.w  FinalStage_UpdateSkyPalette
FinalStage_ReachCameraX0350:
    addq.w  #FinalStage_PrimaryPhaseStride, ScenePrimarySequenceStep.w
    bset  #SceneEvent_RequestBit, SceneEventFlags.w
    bclr  #SceneEvent_FixedCameraBit, SceneEventFlags.w
    bsr.w  SceneCamera_ClearPlaneAVelocities
    move.l  #0x3500000, SceneCamera_PlaneA_X.w
    move.l  #0x3500000, MapCamera_PlaneA_X.w
FinalStage_PrimaryPhase_AwaitCameraEventAtX0350:
    tst.b  SceneEventFlags.w
    bmi.w  FinalStage_UpdateSkyPalette
    addq.w  #FinalStage_PrimaryPhaseStride, ScenePrimarySequenceStep.w
FinalStage_PrimaryPhase_ApproachCameraX08C0:
    cmpi.l  #0x8C00000, MapCamera_PlaneA_X.w
    bge.ps  FinalStage_ReachCameraX08C0
    bsr.w  SceneCamera_UpdateAutoFollow
    bra.w  FinalStage_UpdateSkyPalette
FinalStage_ReachCameraX08C0:
    addq.w  #FinalStage_PrimaryPhaseStride, ScenePrimarySequenceStep.w
    move.l  #0x8C00000, SceneCamera_PlaneA_X.w
    move.l  #0x8C00000, MapCamera_PlaneA_X.w
FinalStage_PrimaryPhase_ApproachCameraY0200:
    cmpi.l  #0x2000000, MapCamera_PlaneA_Y.w
    ble.ps  FinalStage_ReachCameraY0200
    bsr.w  FinalStage_HoldVerticalCamera
    bra.w  FinalStage_UpdateSkyPalette
FinalStage_ReachCameraY0200:
    addq.w  #FinalStage_PrimaryPhaseStride, ScenePrimarySequenceStep.w
    move.l  #0x2000000, SceneCamera_PlaneA_Y.w
    move.l  #0x2000000, MapCamera_PlaneA_Y.w
FinalStage_PrimaryPhase_ApproachCameraX0AD0:
    cmpi.l  #0xAD00000, MapCamera_PlaneA_X.w
    bge.ps  FinalStage_ReachCameraX0AD0
    bsr.w  SceneCamera_UpdateAutoFollow
    bra.w  FinalStage_UpdateSkyPalette
FinalStage_ReachCameraX0AD0:
    addq.w  #FinalStage_PrimaryPhaseStride, ScenePrimarySequenceStep.w
    bset  #SceneEvent_RequestBit, SceneEventFlags.w
    bclr  #SceneEvent_FixedCameraBit, SceneEventFlags.w
    bsr.w  SceneCamera_ClearPlaneAVelocities
    move.l  #0xAD00000, SceneCamera_PlaneA_X.w
    move.l  #0xAD00000, MapCamera_PlaneA_X.w
FinalStage_PrimaryPhase_AwaitCameraEventAtX0AD0:
    tst.b  SceneEventFlags.w
    bmi.w  FinalStage_UpdateSkyPalette
    addq.w  #FinalStage_PrimaryPhaseStride, ScenePrimarySequenceStep.w
FinalStage_PrimaryPhase_ApproachCameraX1000:
    cmpi.l  #0x10000000, MapCamera_PlaneA_X.w
    bge.ps  FinalStage_ReachCameraX1000
    bsr.w  SceneCamera_UpdateAutoFollow
    bra.w  FinalStage_UpdateSkyPalette
FinalStage_ReachCameraX1000:
    addq.w  #FinalStage_PrimaryPhaseStride, ScenePrimarySequenceStep.w
    bset  #SceneEvent_RequestBit, SceneEventFlags.w
    bclr  #SceneEvent_FixedCameraBit, SceneEventFlags.w
    bsr.w  SceneCamera_ClearPlaneAVelocities
    move.l  #0x10000000, SceneCamera_PlaneA_X.w
    move.l  #0x10000000, MapCamera_PlaneA_X.w
FinalStage_PrimaryPhase_AwaitCameraEventAtX1000:
    tst.b  SceneEventFlags.w
    bmi.w  FinalStage_UpdateSkyPalette
    addq.w  #FinalStage_PrimaryPhaseStride, ScenePrimarySequenceStep.w
FinalStage_PrimaryPhase_ApproachIntroCameraX1300:
    cmpi.l  #0x13000000, MapCamera_PlaneA_X.w
    bge.ps  FinalStage_ReachCameraX1300
    bsr.w  SceneCamera_UpdateAutoFollow
    bra.w  FinalStage_UpdateSkyPalette
FinalStage_ReachCameraX1300:
    addq.w  #FinalStage_PrimaryPhaseStride, ScenePrimarySequenceStep.w
    bset  #SceneEvent_RequestBit, SceneEventFlags.w
    bclr  #SceneEvent_FixedCameraBit, SceneEventFlags.w
    bsr.w  SceneCamera_ClearPlaneAVelocities
    move.l  #0x13000000, SceneCamera_PlaneA_X.w
    move.l  #0x13000000, MapCamera_PlaneA_X.w
    move.l  #0x10000, FinalStage_IntroVerticalDrift.w
    bsr.w  FinalStage_UploadIntroTilesA
    bsr.w  ActivePlayerRecords_DisableCameraLink
FinalStage_PrimaryPhase_AwaitIntroSceneEvent:
    tst.b  SceneEventFlags.w
    bpl.ps  FinalStage_AdvanceAfterSceneEvent
    move.l  FinalStage_IntroVerticalDrift.w, SceneCamera_PlaneA_VelocityY.w
    bra.w  FinalStage_UpdateSkyPalette
FinalStage_AdvanceAfterSceneEvent:
    andi.l  #0x1FFFFFF, SceneCamera_PlaneA_Y.w
    addq.w  #FinalStage_PrimaryPhaseStride, ScenePrimarySequenceStep.w
FinalStage_PrimaryPhase_ApproachIntroCameraY0200:
    cmpi.l  #0x2000000, SceneCamera_PlaneA_Y.w
    bge.ps  FinalStage_ReachIntroCameraY
    move.l  FinalStage_IntroVerticalDrift.w, SceneCamera_PlaneA_VelocityY.w
    bra.w  FinalStage_UpdateSkyPalette
FinalStage_ReachIntroCameraY:
    bsr.w  FinalStage_UploadIntroTilesB
    bsr.w  ActivePlayerRecords_EnableCameraLink
    addq.w  #FinalStage_PrimaryPhaseStride, ScenePrimarySequenceStep.w
    move.l  #0x2000000, SceneCamera_PlaneA_Y.w
FinalStage_PrimaryPhase_ApproachCameraX1450:
    cmpi.l  #0x14500000, MapCamera_PlaneA_X.w
    bge.ps  FinalStage_ReachCameraX1450
    bsr.w  SceneCamera_UpdateAutoFollow
    bra.w  FinalStage_UpdateSkyPalette
FinalStage_ReachCameraX1450:
    addq.w  #FinalStage_PrimaryPhaseStride, ScenePrimarySequenceStep.w
    bset  #SceneEvent_RequestBit, SceneEventFlags.w
    bclr  #SceneEvent_FixedCameraBit, SceneEventFlags.w
    bsr.w  SceneCamera_ClearPlaneAVelocities
    move.l  #0x14500000, SceneCamera_PlaneA_X.w
    move.l  #0x14500000, MapCamera_PlaneA_X.w
FinalStage_PrimaryPhase_AwaitPlayerRetreatPosition:
    tst.b  SceneEventFlags.w
    bmi.ps  FinalStage_WaitForRetreatRegion
    bsr.w  SceneCamera_GetActivePlayerCenter
    cmpi.w  #0x198, d0
    blt.ps  FinalStage_WaitForRetreatRegion
    cmpi.w  #0x100, d1
    bge.ps  FinalStage_BeginCameraRetreat
FinalStage_WaitForRetreatRegion:
    bra.w  FinalStage_UpdateSkyPalette
FinalStage_BeginCameraRetreat:
    addq.w  #FinalStage_PrimaryPhaseStride, ScenePrimarySequenceStep.w
    move.l  #-0x10000, d0
    move.l  #0x10000, d1
    move.l  d0, SceneCamera_PlaneA_VelocityX.w
    move.l  d0, MapCamera_PlaneA_VelocityX.w
    move.l  d0, SceneCamera_PlaneB_VelocityX.w
    move.l  d0, MapCamera_PlaneB_VelocityX.w
    move.l  d1, SceneCamera_PlaneA_VelocityY.w
    move.l  d1, MapCamera_PlaneA_VelocityY.w
    move.l  d1, SceneCamera_PlaneB_VelocityY.w
    move.l  d1, MapCamera_PlaneB_VelocityY.w
    /* Camera retreat widens the player corridor to X=$0000..$0240. */
    move.w  #0x240, PlayerBoundaryRightX.w
    move.w  #0x0, PlayerBoundaryLeftX.w
FinalStage_PrimaryPhase_RetreatCameraToX1430:
    cmpi.l  #0x14300000, MapCamera_PlaneA_X.w
    ble.ps  FinalStage_CompleteCameraRetreat
    rts
FinalStage_CompleteCameraRetreat:
    addq.w  #FinalStage_PrimaryPhaseStride, ScenePrimarySequenceStep.w
    bset  #SceneEvent_RequestBit, SceneEventFlags.w
    bclr  #SceneEvent_FixedCameraBit, SceneEventFlags.w
    bsr.w  SceneCamera_ClearPlaneAVelocities
    bsr.w  SceneCamera_ClearPlaneBVelocities
    move.b  #1<<SceneTransition_PrimaryEventCompleteBit, SceneTransitionFlags.w
    move.w  #ScriptedDisplayRole_TransitionApproach, d0
    bsr.w  FinalStage_InstallTransitionPlayerSelectors
FinalStage_PrimaryPhase_AwaitRetreatSceneEvent:
    tst.b  SceneEventFlags.w
    bpl.ps  FinalStage_AdvanceAfterRetreatEvent
    rts
FinalStage_AdvanceAfterRetreatEvent:
    addq.w  #FinalStage_PrimaryPhaseStride, ScenePrimarySequenceStep.w
    move.l  #0x10000, d0
    move.l  d0, SceneCamera_PlaneA_VelocityX.w
    move.l  d0, MapCamera_PlaneA_VelocityX.w
    move.l  d0, SceneCamera_PlaneB_VelocityX.w
    move.l  d0, MapCamera_PlaneB_VelocityX.w
FinalStage_PrimaryPhase_AdvanceCameraToX1470:
    cmpi.l  #0x14700000, SceneCamera_PlaneA_X.w
    bge.ps  FinalStage_ReachCameraX1470
    rts
FinalStage_ReachCameraX1470:
    addq.w  #FinalStage_PrimaryPhaseStride, ScenePrimarySequenceStep.w
    bset  #SceneEvent_RequestBit, SceneEventFlags.w
    bclr  #SceneEvent_FixedCameraBit, SceneEventFlags.w
    bsr.w  SceneCamera_ClearPlaneAVelocities
    bsr.w  SceneCamera_ClearPlaneBVelocities
FinalStage_PrimaryPhase_TransitionToFinalArena:
    tst.w  PaletteTransitionStep.w
    bne.ps  FinalStage_WaitForArenaTransition
    tst.w  PaletteTransitionLevel.w
    bne.ps  FinalStage_LoadFinalArena
    tst.b  SceneEventFlags.w
    bmi.ps  FinalStage_WaitForArenaTransition
    move.b  #Sound_FadeOut, d0
    jsr  SoundCommandQueue_Enqueue.l
    move.w  #0x200, PaletteTransitionStep.w
    clr.w  PaletteTransitionLevel.w
FinalStage_WaitForArenaTransition:
    rts
FinalStage_LoadFinalArena:
    /* PaletteTransition_Update has reached black (step cleared, level
     * nonzero); commit the arena route before installing its resources so a
     * reload resumes through FinalStage_LoadAlternateEntry. */
    addq.w  #FinalStage_PrimaryPhaseStride, ScenePrimarySequenceStep.w
    move.w  #StageEntryOption_Alternate, StageEntryOption.w
    move.w  StageEntryOption.w, FinalStagePersistentEntryOption.w
    lea.l  FinalStage_ArenaResourceCommands(pc), a0
    .if GH_PERF == 0
    nop
    .endif
    jsr  ImmediateCommandInterpreter_Run.l
    lea.l  FinalStage_ArenaPaletteTable(pc), a0
    .if GH_PERF == 0
    nop
    .endif
    jsr  PaletteLoader_LoadFourLines.l
    bsr.w  FinalStage_ApplyPlayerRecordTypeSets
    move.w  #0xC0, d0
    move.w  #0x140, d1
    move.w  #0x0, d2
    jsr  PlayerSelect_PlaceActivePlayerRecords.l
    move.w  #0x1A00, d0
    move.w  #0x200, d1
    move.w  #0x800, d2
    move.w  #0x100, d3
    bsr.w  SceneCamera_InitializeCoordinateQuartet
    bsr.w  SceneCamera_ClearPlaneAVelocities
    jsr  SceneMap_InitializeForeground.l
    jsr  SceneMap_InitializeBackground.l
    bsr.w  ActivePlayerRecords_SetSpritePriority
    move.w  #0x9F, PlayerBoundaryLeftX.w
    move.w  #0x1A0, PlayerBoundaryRightX.w
    move.w  #ObjectSelector_GoldenSilver, FixedRecordC980.w
    clr.w  FinalStage_FixedControllerPhase.w
    move.b  #Song_FinalArena, DeferredSoundCommand.w
    move.w  #0x20, DeferredSoundDelay.w
    bset  #VDP_Mode2_DisplayEnabledBit, VdpRegisterCache_Mode2Value.w
    move.b  #0x80, DisplayUpdatesEnabled.w
    move.w  #0xFE00, PaletteTransitionStep.w
    move.w  #PaletteTransition_FullyFadedLevel, PaletteTransitionLevel.w
FinalStage_PrimaryPhase_MaintainFinalArenaHorizon:
    bra.w  FinalStage_UpdateHorizonPalette
FinalStage_PrimaryPhase_FinalArenaGameplay:
    rts
FinalStage_InstallTransitionPlayerSelectors:
    move.b  ActivePlayerMask.w, d1
    btst  #ActivePlayer1Bit, d1
    beq.ps  FinalStage_InstallPlayer2TransitionSelector
    move.w  #ObjectSelector_ScriptedPlayerDisplayA, Player1Record.w
    move.w  d0, FinalStagePlayer1TransitionField48.w
    clr.w  Player1State.w
FinalStage_InstallPlayer2TransitionSelector:
    btst  #ActivePlayer2Bit, d1
    beq.ps  FinalStage_InstallTransitionSelectorsReturn
    move.w  #ObjectSelector_ScriptedPlayerDisplayB, Player2Record.w
    move.w  d0, FinalStagePlayer2TransitionField48.w
    clr.w  Player2State.w
FinalStage_InstallTransitionSelectorsReturn:
    rts
FinalStage_ApplyPlayerRecordTypeSets:
    move.b  ActivePlayerMask.w, d1
    btst  #ActivePlayer1Bit, d1
    beq.ps  FinalStage_ApplyPlayer2RecordTypeSet
    lea.l  Player1Record.w, a5
    jsr  PlayerSelect_ApplyRecordTypeSet.l
FinalStage_ApplyPlayer2RecordTypeSet:
    btst  #ActivePlayer2Bit, d1
    beq.ps  FinalStage_ApplyPlayerRecordTypeSetsReturn
    lea.l  Player2Record.w, a5
    jmp  PlayerSelect_ApplyRecordTypeSet.l
FinalStage_ApplyPlayerRecordTypeSetsReturn:
    rts
/* Queue two six-metatile strips from the default resource definitions, not
 * decoded graphics pixels. Background $3000+$A00 patches $EA10 onward;
 * foreground $4000+$13C0 patches $CA50 and the foreground RAM shadow.
 * Twelve blocks produce 48 row records / 768 queue bytes; no capacity check.
 * These services enqueue only, preserving A0/A1/D2 and other non-D0/D1 GP.
 */
FinalStage_UploadIntroTilesA:
    move.w  #GameVram_PlaneB+0xA10, d1
    move.l  #FinalStage_IntroBackgroundPatchA, d0
    jsr  VdpDmaQueue_Append4x4Block.l
    addq.w  #0x8, d1
    move.l  #FinalStage_IntroBackgroundPatchA+0x20, d0
    jsr  VdpDmaQueue_Append4x4Block.l
    addq.w  #0x8, d1
    move.l  #FinalStage_IntroBackgroundPatchA+0x40, d0
    jsr  VdpDmaQueue_Append4x4Block.l
    addq.w  #0x8, d1
    move.l  #FinalStage_IntroBackgroundPatchA+0x60, d0
    jsr  VdpDmaQueue_Append4x4Block.l
    addq.w  #0x8, d1
    move.l  #FinalStage_IntroBackgroundPatchA+0x80, d0
    jsr  VdpDmaQueue_Append4x4Block.l
    addq.w  #0x8, d1
    move.l  #FinalStage_IntroBackgroundPatchA+0xA0, d0
    jsr  VdpDmaQueue_Append4x4Block.l
    move.w  #GameVram_PlaneA+0xA50, d1
    move.l  #FinalStage_IntroForegroundPatchA, d0
    jsr  VdpDmaQueue_Append4x4BlockWithShadow.l
    addq.w  #0x8, d1
    move.l  #FinalStage_IntroForegroundPatchA+0x20, d0
    jsr  VdpDmaQueue_Append4x4BlockWithShadow.l
    addq.w  #0x8, d1
    move.l  #FinalStage_IntroForegroundPatchA+0x40, d0
    jsr  VdpDmaQueue_Append4x4BlockWithShadow.l
    addq.w  #0x8, d1
    move.l  #FinalStage_IntroForegroundPatchA+0x60, d0
    jsr  VdpDmaQueue_Append4x4BlockWithShadow.l
    addq.w  #0x8, d1
    move.l  #FinalStage_IntroForegroundPatchA+0x80, d0
    jsr  VdpDmaQueue_Append4x4BlockWithShadow.l
    addq.w  #0x8, d1
    move.l  #FinalStage_IntroForegroundPatchA+0xA0, d0
    jsr  VdpDmaQueue_Append4x4BlockWithShadow.l
    rts
/* Restore the foreground strip from definitions +$1760 and replace the
 * background strip from +$580. Same queue/shadow and preservation contract
 * as IntroTilesA; the default metatile streams own all four source windows. */
FinalStage_UploadIntroTilesB:
    move.w  #GameVram_PlaneA+0xA50, d1
    move.l  #FinalStage_IntroForegroundPatchB, d0
    jsr  VdpDmaQueue_Append4x4BlockWithShadow.l
    addq.w  #0x8, d1
    move.l  #FinalStage_IntroForegroundPatchB+0x20, d0
    jsr  VdpDmaQueue_Append4x4BlockWithShadow.l
    addq.w  #0x8, d1
    move.l  #FinalStage_IntroForegroundPatchB+0x40, d0
    jsr  VdpDmaQueue_Append4x4BlockWithShadow.l
    addq.w  #0x8, d1
    move.l  #FinalStage_IntroForegroundPatchB+0x60, d0
    jsr  VdpDmaQueue_Append4x4BlockWithShadow.l
    addq.w  #0x8, d1
    move.l  #FinalStage_IntroForegroundPatchB+0x80, d0
    jsr  VdpDmaQueue_Append4x4BlockWithShadow.l
    addq.w  #0x8, d1
    move.l  #FinalStage_IntroForegroundPatchB+0xA0, d0
    jsr  VdpDmaQueue_Append4x4BlockWithShadow.l
    move.w  #GameVram_PlaneB+0xA10, d1
    move.l  #FinalStage_IntroBackgroundPatchB, d0
    jsr  VdpDmaQueue_Append4x4Block.l
    addq.w  #0x8, d1
    move.l  #FinalStage_IntroBackgroundPatchB+0x20, d0
    jsr  VdpDmaQueue_Append4x4Block.l
    addq.w  #0x8, d1
    move.l  #FinalStage_IntroBackgroundPatchB+0x40, d0
    jsr  VdpDmaQueue_Append4x4Block.l
    addq.w  #0x8, d1
    move.l  #FinalStage_IntroBackgroundPatchB+0x60, d0
    jsr  VdpDmaQueue_Append4x4Block.l
    addq.w  #0x8, d1
    move.l  #FinalStage_IntroBackgroundPatchB+0x80, d0
    jsr  VdpDmaQueue_Append4x4Block.l
    addq.w  #0x8, d1
    move.l  #FinalStage_IntroBackgroundPatchB+0xA0, d0
    jsr  VdpDmaQueue_Append4x4Block.l
    rts
/* WORD velocity writes retain the fractions. Event bit 0 forces integer VY
 * -2; otherwise use only upward player tracking, optionally clamped to -4.
 * The no-player path consumes the caller's existing D1 rather than a position. */
FinalStage_HoldVerticalCamera:
    btst  #SceneEvent_FixedCameraBit, SceneEventFlags.w
    beq.ps  FinalStage_ComputeVerticalFollow
    clr.w  MapCamera_PlaneA_VelocityX.w
    clr.w  SceneCamera_PlaneA_VelocityX.w
    move.w  #0xFFFE, MapCamera_PlaneA_VelocityY.w
    move.w  #0xFFFE, SceneCamera_PlaneA_VelocityY.w
    rts
FinalStage_ComputeVerticalFollow:
    bsr.w  SceneCamera_GetActivePlayerCenter
    subi.w  #0x110, d1
    bmi.ps  FinalStage_ClampVerticalFollow
    clr.w  d1
FinalStage_ClampVerticalFollow:
    bsr.w  SceneCamera_ClampStepToFour
    clr.w  MapCamera_PlaneA_VelocityX.w
    clr.w  SceneCamera_PlaneA_VelocityX.w
    move.w  d1, MapCamera_PlaneA_VelocityY.w
    move.w  d1, SceneCamera_PlaneA_VelocityY.w
    rts
/* Five colour positions, mirrored into current/target CRAM shadows. Two cloud
 * rows advance every 16 frames, three sky pairs select frame-counter bit 1.
 * Retreat and black-screen transition bypass this updater deliberately. */
FinalStage_UpdateSkyPalette:
    lea.l  CurrentPaletteBuffer.w, a0
    lea.l  TargetPaletteBuffer.w, a1
    bsr.ps  FinalStage_UpdateCloudPalette
    move.w  SceneFrameCounter.w, d0
    andi.w  #0x2, d0
    move.w  FinalStage_SkyGradientRow3A(pc, d0.w), d1
    move.w  #0x3A, d2
    move.w  d1, (a0, d2.w)
    move.w  d1, (a1, d2.w)
    move.w  FinalStage_SkyGradientRow3C(pc, d0.w), d1
    move.w  #0x3C, d2
    move.w  d1, (a0, d2.w)
    move.w  d1, (a1, d2.w)
    move.w  FinalStage_SkyGradientRow3E(pc, d0.w), d1
    move.w  #0x3E, d2
    move.w  d1, (a0, d2.w)
    move.w  d1, (a1, d2.w)
    rts

/*
 * @developer_asset assets/source/palettes/standalone/final_stage_sky_gradient.json $008D3E $008D52
 * Ten palette entries.  Three readers index this by bit 1 of the frame
 * counter at byte offsets $08, $0C and $10, so the labels overlap.
 */
FinalStage_SkyGradient:
    .incbin "../../../assets/generated/palettes/final_stage_sky_gradient.bin",0x0,0x8
FinalStage_SkyGradientRow3A:
    .incbin "../../../assets/generated/palettes/final_stage_sky_gradient.bin",0x8,0x4
FinalStage_SkyGradientRow3C:
    .incbin "../../../assets/generated/palettes/final_stage_sky_gradient.bin",0xC,0x4
FinalStage_SkyGradientRow3E:
    .incbin "../../../assets/generated/palettes/final_stage_sky_gradient.bin",0x10,0x4

FinalStage_UpdateCloudPalette:
    move.w  SceneFrameCounter.w, d0
    asr.w  #0x3, d0
    andi.w  #0xE, d0
    move.w  FinalStage_CloudColorsRow36(pc, d0.w), d1
    move.w  #0x36, d2
    move.w  d1, (a0, d2.w)
    move.w  d1, (a1, d2.w)
    move.w  FinalStage_CloudColorsRow38(pc, d0.w), d1
    move.w  #0x38, d2
    move.w  d1, (a0, d2.w)
    move.w  d1, (a1, d2.w)
    rts

/*
 * @developer_asset assets/source/palettes/standalone/final_stage_cloud_colors.json $008D7E $008D9E
 */
FinalStage_CloudColorsRow36:
    .incbin "../../../assets/generated/palettes/final_stage_cloud_colors.bin",0x0,0x10

FinalStage_CloudColorsRow38:
    .incbin "../../../assets/generated/palettes/final_stage_cloud_colors.bin",0x10,0x10

FinalStage_DispatchSecondaryStep:
    move.w  SceneSecondarySequenceStep.w, d0
    bne.ps  FinalStage_SecondaryPhaseIdle
    rts
FinalStage_SecondaryPhaseIdle:
    rts
FinalStage_UpdateHorizonPalette:
    move.w  SceneFrameCounter.w, d0
    asr.w  #0x2, d0
    andi.w  #0xE, d0
    move.w  FinalStage_HorizonColorsRow3C(pc, d0.w), d1
    move.w  d1, FinalStage_HorizonCurrentColor3C.w
    move.w  d1, FinalStage_HorizonTargetColor3C.w
    move.w  FinalStage_HorizonColorsRow3E(pc, d0.w), d1
    move.w  d1, FinalStage_HorizonCurrentColor3E.w
    move.w  d1, FinalStage_HorizonTargetColor3E.w
    rts

/*
 * @developer_asset assets/source/palettes/standalone/final_stage_horizon_colors.json $008DCE $008DEE
 */
FinalStage_HorizonColorsRow3C:
    .incbin "../../../assets/generated/palettes/final_stage_horizon_colors.bin",0x0,0x10

FinalStage_HorizonColorsRow3E:
    .incbin "../../../assets/generated/palettes/final_stage_horizon_colors.bin",0x10,0x10
