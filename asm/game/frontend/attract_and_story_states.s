/* MODULE OWNERSHIP */
/* @module attract_and_story_states $01CBF4 $01E004 */
/* @region m68k_code attract_gameplay_load $01CBF4 $01CC9C */
/* @region m68k_code attract_gameplay_variant_setup $01CC9C $01CCCC */
/* @region structured_data attract_gameplay_variant_tables $01CCCC $01CCF4 */
/* @region m68k_code attract_gameplay_variant_data_setup $01CCF4 $01CD22 */
/* @region pointer_table attract_gameplay_variant_data_pointers $01CD22 $01CD42 */
/* @region m68k_code attract_gameplay_run $01CD42 $01CDFE */
/* @region m68k_code game_state_slot06_attract_demo $01CDFE $01CEA2 */
/* @region m68k_code attract_demo_dispatch $01CEA2 $01CEAE */
/* @region pointer_table attract_demo_scene_phase_table $01CEAE $01CEDA */
/* @region m68k_code opening_story_dispatch $01CEDA $01CF7E */
/* @region pointer_table opening_story_scene_phase_table $01CF7E $01CFA2 */
/* @region m68k_code attract_demo_scene_phases04_10 $01CFA2 $01D25C */
/* @region pointer_table attract_demo_second_scene_transition_phase_table $01D25C $01D270 */
/* @region m68k_code attract_demo_second_scene_transition_and_scene_phases14_20 $01D270 $01D676 */
/* @region structured_data attract_demo_final_scene_display_records $01D676 $01D692 */
/* @region m68k_code opening_story_forest_scene_phases $01D692 $01D7D0 */
/* @region structured_data opening_story_forest_scene_display_records $01D7D0 $01D7DC */
/* @region m68k_code opening_story_creator_scene_phases $01D7DC $01D9C6 */
/* @region structured_data opening_story_creator_scene_display_records $01D9C6 $01D9FA */
/* @region m68k_code opening_story_creator_scene_secondary_display_records_code $01D9FA $01DA34 */
/* @region structured_data opening_story_creator_scene_secondary_display_records_data $01DA34 $01DA44 */
/* @region m68k_code opening_story_professor_scene_phases $01DA44 $01DB86 */
/* @region structured_data opening_story_professor_scene_display_records $01DB86 $01DBA2 */
/* @region m68k_code game_state_06_19_shared_support $01DBA2 $01E004 */
/* @external AttractGameplay_Input_AncientRuins $0625B2 */
/* @external AttractGameplay_Input_DicePalace $062802 */
/* @external AttractGameplay_Input_FlyingBattleship $062722 */
/* @external AttractGameplay_Input_UndergroundMine $062682 */
/* @external AuxiliaryRecordPools_Update $018BE6 */
/* @external SharedStage_CommonResourceCommands $008FC0 */
/* @external SharedAncientRuinsOpeningForestResourceCommands $00901A */
/* @external SharedUndergroundMineProfessorResourceCommands $0090CA */
/* @external FlyingBattleship_DefaultResourceCommands $00912E */
/* @external FlyingBattleship_AlternateResourceCommands $0091B0 */
/* @external Stage5_BaseResourceCommands $0093C8 */
/* @external AttractDemo_FirstSceneResourceCommands $01E004 */
/* @external AttractDemo_SecondSceneResourceCommands $01E02E */
/* @external AttractDemo_ThirdSceneResourceCommands $01E058 */
/* @external AttractDemo_FinalSceneResourceCommands $01E082 */
/* @external OpeningStory_ForestSceneResourceCommands $01E0A4 */
/* @external OpeningStory_CreatorSceneResourceCommands $01E0B6 */
/* @external OpeningStory_ProfessorSceneResourceCommands $01E0C8 */
/* @external OpeningStory_TitleScreenResourceCommands $01E0FA */
/* @external PackedSpriteAnimation_PackedBankA_58 $0DFC6E */
/* @external PackedSpriteAnimation_PackedBankA_59 $0DFC8E */
/* @external PackedSpriteAnimation_PackedBankA_66 $0E00CC */
/* @external PackedSpriteAnimation_AttractAndStoryStates_02 $0E0654 */
/* @external PackedSpriteAnimation_AttractAndStoryStates_01 $0E04EA */
/* @external LateGameEmptyObjectPlacementList $01B45A */
/* @external FlyingBattleship_InitialDescentResourceCommands $00922A */
/* @external CommandStream_Setup $002478 */
/* @external Gameplay_ApplyRecordMotion $01F6F6 */
/* @external Gameplay_FinalizeActiveRecordList $01F66E */
/* @external Gameplay_ResetActiveRecordList $01F65E */
/* @external Gameplay_UpdateAlternatingScreenOffsets $01F914 */
/* @external ImmediateCommandInterpreter_Run $0022DE */
/* @external ObjectCollision_RunFrame $00B188 */
/* @external PaletteLoader_LoadFourLines $001BE4 */
/* @external AncientRuins_PaletteTable $00966C */
/* @external UndergroundMine_PaletteTable $00967C */
/* @external FlyingBattleship_PaletteTable $00968C */
/* @external PalettePointerTable_AttractDemo $01E12C */
/* @external PalettePointerTable_OpeningStory $01E13C */
/* @external PlayerHud_UpdatePlayers $00A82A */
/* @external PlayerAndAuxiliaryRecords_ClearAll $002D30 */
/* @external PlayerSelect_ResetPlayer0Selection $00EBF6 */
/* @external Rank_UpdateFromSetting $0295D0 */
/* @external SceneCamera_InitializeCoordinateQuartet $008EE8 */
/* @external SceneMap_InitializeBackground $00A6A2 */
/* @external SceneMap_InitializeForeground $00A692 */
/* @external SceneRuntime_Reset $0029EA */
/* @external SceneScroll_IntegrateCoordinates $00A630 */
/* @external SceneScroll_UpdateBuffersAndStreamEdges $00A37A */
/* @external SoundCommandQueue_Enqueue $003196 */
/* @external SpriteRenderer_AppendRawEntries $00222C */
/* @external SpriteRenderer_BeginFrame $001E6E */
/* @external SpriteRenderer_BuildFrame $001C32 */
/* @external StageEntry_FinalizePlayerSetup $00A6DE */
/* @external StageLoader_DispatchSelectedStage $003900 */
/* @external StageRuntime_UpdateSelectedStage $00391C */
/* @external TitleMenu_LoadAuxTilesIfEnabled $01B7EA */
/* @external UndergroundMine_UpdateScenePaletteCycle $00563E */
/* @external ObjectRecordPools_UpdateAndBuildActiveList $01ABC8 */
/* @external PlayerRecordScheduler_UpdateBothPlayers $00F0E2 */
/* END MODULE OWNERSHIP */
/*
 * Slots 4/5 load/run rotating gameplay demonstrations, slot 6 drives the four
 * attract scenes, and slot 19 drives the opening story. Scene constructors own
 * the fixed display records and resource/map setup; object handlers own their
 * animation. Countdown and palette progression belong to the outer scheduler.
 * A100 scratch and fixed main-pool records are phase unions, not persistent
 * actors. Shared caption, scroll-clear and raw-SAT helpers also serve ending.
 */

    .section .rom.attract_and_story_states,"ax",@progbits

    .global AttractGameplay_Load
    .global AttractGameplay_Run
    .global AttractDemo_UpdateState
    .global OpeningStory_Update
    .global SceneScrollVectors_Clear
    .global SceneText_ClearLowVram

    .extern AttractGameplay_Input_AncientRuins
    .extern AttractGameplay_Input_DicePalace
    .extern AttractGameplay_Input_FlyingBattleship
    .extern AttractGameplay_Input_UndergroundMine
    .extern AuxiliaryRecordPools_Update
    .extern SharedStage_CommonResourceCommands
    .extern SharedAncientRuinsOpeningForestResourceCommands
    .extern SharedUndergroundMineProfessorResourceCommands
    .extern FlyingBattleship_DefaultResourceCommands
    .extern FlyingBattleship_AlternateResourceCommands
    .extern Stage5_BaseResourceCommands
    .extern AttractDemo_FirstSceneResourceCommands
    .extern AttractDemo_SecondSceneResourceCommands
    .extern AttractDemo_ThirdSceneResourceCommands
    .extern AttractDemo_FinalSceneResourceCommands
    .extern OpeningStory_ForestSceneResourceCommands
    .extern OpeningStory_CreatorSceneResourceCommands
    .extern OpeningStory_ProfessorSceneResourceCommands
    .extern OpeningStory_TitleScreenResourceCommands
    .extern PackedSpriteAnimation_PackedBankA_58
    .extern PackedSpriteAnimation_PackedBankA_59
    .extern PackedSpriteAnimation_PackedBankA_66
    .extern PackedSpriteAnimation_AttractAndStoryStates_02
    .extern PackedSpriteAnimation_AttractAndStoryStates_01
    .extern LateGameEmptyObjectPlacementList
    .extern FlyingBattleship_InitialDescentResourceCommands
    .extern CommandStream_Setup
    .extern Gameplay_ApplyRecordMotion
    .extern Gameplay_FinalizeActiveRecordList
    .extern Gameplay_ResetActiveRecordList
    .extern Gameplay_UpdateAlternatingScreenOffsets
    .extern ImmediateCommandInterpreter_Run
    .extern ObjectCollision_RunFrame
    .extern PaletteLoader_LoadFourLines
    .extern AncientRuins_PaletteTable
    .extern UndergroundMine_PaletteTable
    .extern FlyingBattleship_PaletteTable
    .extern PalettePointerTable_AttractDemo
    .extern PalettePointerTable_OpeningStory
    .extern PlayerHud_UpdatePlayers
    .extern PlayerAndAuxiliaryRecords_ClearAll
    .extern PlayerSelect_ResetPlayer0Selection
    .extern Rank_UpdateFromSetting
    .extern SceneCamera_InitializeCoordinateQuartet
    .extern SceneMap_InitializeBackground
    .extern SceneMap_InitializeForeground
    .extern SceneRuntime_Reset
    .extern SceneScroll_IntegrateCoordinates
    .extern SceneScroll_UpdateBuffersAndStreamEdges
    .extern SoundCommandQueue_Enqueue
    .extern SpriteRenderer_AppendRawEntries
    .extern SpriteRenderer_BeginFrame
    .extern SpriteRenderer_BuildFrame
    .extern StageEntry_FinalizePlayerSetup
    .extern StageLoader_DispatchSelectedStage
    .extern StageRuntime_UpdateSelectedStage
    .extern TitleMenu_LoadAuxTilesIfEnabled
    .extern UndergroundMine_UpdateScenePaletteCycle
    .extern ObjectRecordPools_UpdateAndBuildActiveList
    .extern PlayerRecordScheduler_UpdateBothPlayers

#include "../../gnu/hardware/vdp.inc"
    .include "../../gnu/game_ram.inc"
    .include "../../gnu/game/frontend.inc"
    .include "../../gnu/game/player_fields.inc"
    .include "../../gnu/game/hud.inc"
    .include "../../gnu/game/ending_fields.inc"
    .include "../../gnu/game/shared_scene_fields.inc"
    .include "../../gnu/objects/angle_follow_fields.inc"
    .include "../../gnu/sprite_formats.inc"
    .include "../../gnu/objects/record_fields.inc"
    .include "../../gnu/objects/render_fields.inc"
    .include "../../gnu/objects/selectors.inc"
    .include "../../gnu/game/attract_story_object_fields.inc"
    .include "../../gnu/game/text_script_fields.inc"
    .include "../../gnu/sound/sound_control.inc"
    .include "../../gnu/system/vblank_tasks.inc"
    .include "../../gnu/hardware/input.inc"

    .equ TextSelector_StopHim, 0x0074
    .equ TextSelector_DestructorAwakening, 0x007C
    .equ TextSelector_EarthUnderControl, 0x0080
    .equ TextSelector_OpeningStoryForest, 0x0084
    .equ TextSelector_OpeningStoryCreator, 0x0088
    .equ TextSelector_OpeningStoryProfessor, 0x008C
    .equ ForestScene_CastAnim, PackedSpriteAnimation_PackedBankA_58
    .equ HIntMode5_SuppressRestore, 1
    .equ CreatorOsc_ReverseDirBit, 6
    .equ AttractGameplay_DurationFrames, 0x0400
    .equ AttractDemo_VariantColumnStride, 2
    .equ AttractDemo_VariantColumnMask, 6
    .equ StorySceneFadeInStep, 0xFF00
    .equ StorySceneFadeOutStep, 0x0100
    .equ AttractLateSceneFadeOutStep, 0x0080

/*
 * Start one rotating P1 demonstration. Reset precedes loadout/variant setup;
 * the stage loader initializes players, then demo input runs once here before
 * countdown $400 is armed. Incrementing the variant word selects the NEXT load,
 * not the stream installed for this one. P2 remains inactive.
 * @trash D0-D7 A0-A6
 * @effect Scene/player reset, stage resources/maps/palettes and Window/HUD;
 *         gameplay state $14/substate 0, P1 active, difficulty 6, RNG reset,
 *         demo provider/cursor, countdown/fade/display and sound command $9B.
 * @note Reset forces SR=$2300; no caller SR restore. Calls include immediate
 *       VDP/controller/Z80 I/O and unbounded bus waits. Indirect loader/player
 *       effects remain incomplete bounds; no full-scene RAM/GP result contract.
 */
AttractGameplay_Load:
    jsr  SceneRuntime_Reset.l
    move.w  #GameState_AttractGameplay, GameStateTableOffset.w
    clr.w  GameStateSubstate.w
    move.b  #0x10, VdpRegisterCache_BackdropValue.w
    clr.l  RandomState.w
    move.w  #Difficulty_Expert, DifficultySetting.w
    move.b  #ActivePlayer1Mask, ActivePlayerMask.w
    move.w  #PlayerShotVariant_Free, SavedPlayer1ShotVariant.w
    move.w  #PlayerWeapon_Force, SavedPlayer1Weapon.w
    jsr  PlayerSelect_ResetPlayer0Selection.l
    move.w  #PlayerHud_PhaseActiveStatus, Player1Record+playerHudLifecyclePhase.w
    bsr.ps  AttractGameplay_ConfigureDemoVariant
    tst.b  DemoInputRecordingEnabled.w
    beq.ps  AttractGameplay_LoadSelectedDemoStage
    lea.l  AttractDemoRecordingBuffer.w, a0
    moveq  #0, d0
    move.w  #AttractDemoRecordingBufferBytes/16-1, d1
AttractGameplay_ClearRecordedInputBufferLoop:
    move.l  d0, (a0)+
    move.l  d0, (a0)+
    move.l  d0, (a0)+
    move.l  d0, (a0)+
    dbra  d1, AttractGameplay_ClearRecordedInputBufferLoop
AttractGameplay_LoadSelectedDemoStage:
    jsr  StageLoader_DispatchSelectedStage.l
    bsr.w  AttractGameplay_ConfigureVariantData
    jsr  PlayerRecordScheduler_UpdateBothPlayers.l
    jsr  StageEntry_FinalizePlayerSetup.l
    bclr  #VBlankControl_EnabledBit, RuntimeControlFlags.w
    move.w  #AttractGameplay_DurationFrames, GameStateCountdown.w
    addq.w  #AttractDemo_VariantColumnStride, AttractDemoVariantOffset.w
    bset  #VDP_Mode2_DisplayEnabledBit, VdpRegisterCache_Mode2Value.w
    move.b  #0x80, DisplayUpdatesEnabled.w
    move.w  #GameplayFadeInStep, PaletteTransitionStep.w
    move.w  #PaletteTransition_FullyFadedLevel, PaletteTransitionLevel.w
    move.b  #0x9B, d0
    jmp  SoundCommandQueue_Enqueue.l

/*
 * Bits 1-2 of the variant word select parallel stage/entry/loadout columns. Higher
 * bits and bit zero are ignored; other stages' persistent options survive.
 * @output D0.w variant table byte offset 0/2/4/6; D1.w stage option byte offset
 * @output A0 StagePersistentEntryOptions
 * @trash D0 D1 A0
 * @effect Selected persistent option, stage selection and P1 weapons/shot only.
 * @note Upper D0/D1 retained. X=0; NZVC=$4 for Free shot, $0 for Fixed shot.
 */
AttractGameplay_ConfigureDemoVariant:
    move.w  AttractDemoVariantOffset.w, d0
    andi.w  #AttractDemo_VariantColumnMask, d0
    move.w  AttractGameplay_StageSelectionOffsets(pc, d0.w), d1
    move.w  d1, StageSelectionOffset.w
    asr.w  #0x1, d1
    lea.l  StagePersistentEntryOptions.w, a0
    move.w  AttractGameplay_EntryOptions(pc, d0.w), (a0, d1.w)
    move.w  AttractGameplay_PrimaryWeapons(pc, d0.w), Player1Record+playerPrimaryWeapon.w
    move.w  AttractGameplay_SecondaryWeapons(pc, d0.w), Player1Record+playerSecondaryWeapon.w
    move.w  AttractGameplay_ShotVariants(pc, d0.w), Player1Record+playerShotVariant.w
    rts

AttractGameplay_VariantTables:
AttractGameplay_StageSelectionOffsets:
/*
 * Five parallel four-word columns: stage, persistent entry option, two weapons,
 * and shot mode. Only Flying Battleship uses its alternate-entry route.
 */
    .2byte  StageSelection_AncientRuins,StageSelection_UndergroundMine
    .2byte  StageSelection_FlyingBattleship,StageSelection_DicePalace
AttractGameplay_EntryOptions:
    .2byte  StageEntryOption_Opening,StageEntryOption_Opening
    .2byte  StageEntryOption_Alternate,StageEntryOption_Opening
AttractGameplay_PrimaryWeapons:
    .2byte  PlayerWeapon_Force,PlayerWeapon_Force,PlayerWeapon_Lightning,PlayerWeapon_Chaser
AttractGameplay_SecondaryWeapons:
    .2byte  PlayerWeapon_Force,PlayerWeapon_Lightning,PlayerWeapon_Flame,PlayerWeapon_Chaser
AttractGameplay_ShotVariants:
    .2byte  PlayerShotVariant_Free,PlayerShotVariant_Fixed,PlayerShotVariant_Fixed,PlayerShotVariant_Free

/*
 * Install P1's demo provider AFTER the stage loader, before its first update.
 * @trash D0
 * @effect P1 provider=$10, run length zero; ROM stream or AA00 recording cursor.
 * @note Held/pressed/released and inhibit timer remain loader-owned. Recording
 *       retains D0, leaves NZVC=$8 and X unchanged; playback returns D0.w=0/4/8/C,
 *       NZVC=$0 and X=0. Upper D0 and other GP/upper SR remain unchanged.
 */
AttractGameplay_ConfigureVariantData:
    move.w  #PlayerInputProvider_DemoStream, Player1Record+playerInputProviderOffset.w
    clr.b  Player1Record+playerDemoInputRunLength.w
    tst.b  DemoInputRecordingEnabled.w
    beq.ps  AttractGameplay_SelectBuiltInInputStream
    move.l  #AttractDemoRecordingBuffer, Player1Record+playerDemoInputCursor.w
    rts
AttractGameplay_SelectBuiltInInputStream:
    move.w  AttractDemoVariantOffset.w, d0
    andi.w  #AttractDemo_VariantColumnMask, d0
    asl.w  #0x1, d0
    move.l  AttractGameplay_VariantDataPointers(pc, d0.w), Player1Record+playerDemoInputCursor.w
    rts

AttractGameplay_VariantDataPointers:
/*
 * Each pointer selects a recorded {input mask, duration} stream. The
 * last four pointers repeat the rotation but the mask/shift only reaches the
 * first four. No zero-pair terminator is interpreted by the input provider;
 * Underground may read the next root, Dice Palace the adjacent code bytes.
 */
    .4byte  AttractGameplay_Input_AncientRuins
    .4byte  AttractGameplay_Input_UndergroundMine
    .4byte  AttractGameplay_Input_FlyingBattleship
    .4byte  AttractGameplay_Input_DicePalace
    .4byte  AttractGameplay_Input_AncientRuins
    .4byte  AttractGameplay_Input_UndergroundMine
    .4byte  AttractGameplay_Input_FlyingBattleship
    .4byte  AttractGameplay_Input_DicePalace

/*
 * Gameplay-demo control: active fade bypasses all exit tests and runs a frame.
 * With fade complete, a nonzero level restarts SEGA BEFORE checking Start.
 * Otherwise Start cancels to title; zero player mask/countdown arms fade-out
 * and still runs this frame. Any nonzero mask/countdown word keeps the demo.
 * @trash D0-D7 A0-A6
 * @effect Shared gameplay pipeline/RAM/queues/ports; optional fade or state exit.
 * @note No local SR save or pause gate. Direct exits preserve GP except prior
 *       D0 input/countdown reads, leave NZVC=$4 and preserve X/upper SR.
 *       Frame calls inherit indirect stage/object/player effects; their full
 *       transitive bounds remain incomplete. SceneFrameCounter advances only
 *       after a completed pipeline; countdown belongs to the outer dispatcher.
 */
AttractGameplay_Run:
    tst.w  PaletteTransitionStep.w
    bne.ps  AttractGameplay_RunFrame
    tst.w  PaletteTransitionLevel.w
    bne.w  AttractGameplay_RestartLoop
    move.b  Controller1_Pressed.w, d0
    or.b  Controller2_Pressed.w, d0
    btst  #PadButton_StartBit, d0
    bne.ps  AttractGameplay_ReturnToTitle
    tst.b  ActivePlayerMask.w
    beq.ps  AttractGameplay_StartPaletteStep
    move.w  GameStateCountdown.w, d0
    bne.ps  AttractGameplay_RunFrame
AttractGameplay_StartPaletteStep:
    move.w  #GameplayFadeOutStep, PaletteTransitionStep.w
    clr.w  PaletteTransitionLevel.w

/*
 * Keep gameplay order: motion/scroll -> collision -> player/auxiliary -> stage
 * and rank -> object list -> HUD/offsets -> SAT/edge streaming. Demo input is
 * consumed by the fixed-player scheduler, not by this control prefix.
 */
AttractGameplay_RunFrame:
    jsr  Gameplay_ApplyRecordMotion.l
    jsr  SceneScroll_IntegrateCoordinates.l
    jsr  ObjectCollision_RunFrame.l
    jsr  SpriteRenderer_BeginFrame.l
    jsr  Gameplay_ResetActiveRecordList.l
    jsr  PlayerRecordScheduler_UpdateBothPlayers.l
    jsr  AuxiliaryRecordPools_Update.l
    jsr  StageRuntime_UpdateSelectedStage.l
    jsr  Rank_UpdateFromSetting.l
    jsr  ObjectRecordPools_UpdateAndBuildActiveList.l
    jsr  Gameplay_FinalizeActiveRecordList.l
    jsr  PlayerHud_UpdatePlayers.l
    jsr  Gameplay_UpdateAlternatingScreenOffsets.l
    jsr  SpriteRenderer_BuildFrame.l
    jsr  SceneScroll_UpdateBuffersAndStreamEdges.l
    addq.w  #0x1, SceneFrameCounter.w
    rts

/* @preserve D0-D7 A0-A6
 * @effect Display off; TitleMenu/substate 0. No sound/color/record clearing.
 * @note NZVC=$4, X/upper SR preserved. */
AttractGameplay_ReturnToTitle:
    bclr  #VDP_Mode2_DisplayEnabledBit, VdpRegisterCache_Mode2Value.w
    clr.b  DisplayUpdatesEnabled.w
    move.w  #GameState_TitleMenu, GameStateTableOffset.w
    clr.w  GameStateSubstate.w
    rts

/* @preserve D0-D7 A0-A6
 * @effect SEGA/substate 0 only; display latches and palette state retained.
 * @note NZVC=$4, X/upper SR preserved. */
AttractGameplay_RestartLoop:
    move.w  #GameState_SegaLogo, GameStateTableOffset.w
    clr.w  GameStateSubstate.w
    rts

/*
 * The attract/demo controller performs one-time H-Int and control setup while
 * substate is zero, then falls through into the first scene's frame. No stage,
 * rank or HUD update occurs in this pipeline. Scene dispatch comes after fixed
 * player/auxiliary updates, before main-pool objects and SAT construction.
 * @trash D0-D7 A0-A6
 * @effect Shared scene/player reset on phase 0; H-int mode $14, controls and
 *         deferred sound $93 after $B0 service calls; scene pipeline/ports/queues.
 * @note Setup forces SR=$2300. Nonzero substate skips reset; valid phases $04..
 *       $2C in steps of four, unchecked. Motion integrates before scene changes
 *       its velocity; even a scene exit returns through the remaining pipeline.
 *       Full indirect object/resource memory effects remain bounded by callees.
 */
AttractDemo_UpdateState:
    move.w  GameStateSubstate.w, d0
    bne.ps  AttractDemo_RunFrame
    clr.w  PaletteFadeColor.w
    jsr  SceneRuntime_Reset.l
    bclr  #VBlankControl_EnabledBit, RuntimeControlFlags.w
    move.b  #0x10, VdpRegisterCache_BackdropValue.w
    move.l  #0x1000000, PlayerVelocityClampX.w
    move.l  #0x1000000, PlayerVelocityClampY.w
    move.w  #HIntMode_StoryDisplaySplit, HIntModeTableOffset.w
    clr.w  HIntSetupPhase.w
    clr.b  HIntMode5_SuppressDisplayRestore.w
    move.b  #0x93, DeferredSoundCommand.w
    move.w  #0xB0, DeferredSoundDelay.w
    move.w  #AttractScenePhase_FirstLoad, GameStateSubstate.w
    clr.w  GameStateAuxiliaryState.w

AttractDemo_RunFrame:
    jsr  Gameplay_ApplyRecordMotion.l
    jsr  SceneScroll_IntegrateCoordinates.l
    jsr  ObjectCollision_RunFrame.l
    jsr  SpriteRenderer_BeginFrame.l
    jsr  Gameplay_ResetActiveRecordList.l
    jsr  PlayerRecordScheduler_UpdateBothPlayers.l
    jsr  AuxiliaryRecordPools_Update.l
    bsr.ps  AttractDemo_DispatchScenePhase
    jsr  ObjectRecordPools_UpdateAndBuildActiveList.l
    jsr  Gameplay_FinalizeActiveRecordList.l
    jsr  Gameplay_UpdateAlternatingScreenOffsets.l
    jsr  SpriteRenderer_BuildFrame.l
    jsr  SceneScroll_UpdateBuffersAndStreamEdges.l
    addq.w  #0x1, SceneFrameCounter.w
    rts

#include "../../gnu/hardware.inc"

/*
 * GameStateSubstate is a long-pointer byte offset plus four, not an ordinal.
 * @input GameStateSubstate $04..$2C, stride four (unchecked)
 * @trash D0-D7 A0-A6
 * @effect Tail dispatch; selected scene owns RAM/CCR/ports/queues.
 */
AttractDemo_DispatchScenePhase:
    move.w  GameStateSubstate.w, d0
    subq.w  #0x4, d0
    movea.l  AttractDemo_ScenePhaseTable(pc, d0.w), a0
    jmp  (a0)

AttractDemo_ScenePhaseTable:
    .4byte  AttractDemo_FirstScene_Initialize /* phase $04 */
    .4byte  AttractDemo_FirstScene_Run /* phase $08 */
    .4byte  AttractDemo_SecondScene_Initialize /* phase $0C */
    .4byte  AttractDemo_SecondScene_Run /* phase $10 */
    .4byte  AttractDemo_ThirdScene_Initialize /* phase $14 */
    .4byte  AttractDemo_ThirdScene_Run /* phase $18 */
    .4byte  AttractDemo_FinalScene_Initialize /* phase $1C */
    .4byte  AttractDemo_FinalScene_Run /* phase $20 */
    .4byte  AttractDemo_BeginExitDelay /* phase $24 */
    .4byte  AttractDemo_WaitForExitOrTimeout /* phase $28 */
    .4byte  AttractDemo_CompleteCycle /* phase $2C */

/*
 * The opening story shares the attract sequence's per-frame engine pipeline,
 * but owns nine scene phases and does not arm the attract deferred sound.
 * @trash D0-D7 A0-A6
 * @effect Phase 0 scene/player reset, H-int setup; scene/object/scroll/SAT pipeline.
 * @note Setup forces SR=$2300. Nonzero substate skips reset; valid phases $04..
 *       $24, stride four, unchecked. No stage/rank/HUD call or local pause gate.
 *       Velocity changes affect the next integration. Exit still finishes this
 *       pipeline and increments SceneFrameCounter; indirect effects are callee-owned.
 */
OpeningStory_Update:
    move.w  GameStateSubstate.w, d0
    bne.ps  OpeningStory_RunFrame
    clr.w  PaletteFadeColor.w
    jsr  SceneRuntime_Reset.l
    bclr  #VBlankControl_EnabledBit, RuntimeControlFlags.w
    move.b  #0x10, VdpRegisterCache_BackdropValue.w
    move.l  #0x1000000, PlayerVelocityClampX.w
    move.l  #0x1000000, PlayerVelocityClampY.w
    move.w  #HIntMode_StoryDisplaySplit, HIntModeTableOffset.w
    clr.w  HIntSetupPhase.w
    clr.b  HIntMode5_SuppressDisplayRestore.w
    move.w  #OpeningScenePhase_ForestLoad, GameStateSubstate.w
    clr.w  GameStateAuxiliaryState.w
OpeningStory_RunFrame:
    jsr  Gameplay_ApplyRecordMotion.l
    jsr  SceneScroll_IntegrateCoordinates.l
    jsr  ObjectCollision_RunFrame.l
    jsr  SpriteRenderer_BeginFrame.l
    jsr  Gameplay_ResetActiveRecordList.l
    jsr  PlayerRecordScheduler_UpdateBothPlayers.l
    jsr  AuxiliaryRecordPools_Update.l
    bsr.ps  OpeningStory_DispatchScenePhase
    jsr  ObjectRecordPools_UpdateAndBuildActiveList.l
    jsr  Gameplay_FinalizeActiveRecordList.l
    jsr  Gameplay_UpdateAlternatingScreenOffsets.l
    jsr  SpriteRenderer_BuildFrame.l
    jsr  SceneScroll_UpdateBuffersAndStreamEdges.l
    addq.w  #0x1, SceneFrameCounter.w
    rts
/* @input GameStateSubstate $04..$24, stride four (unchecked)
 * @trash D0-D7 A0-A6
 * @effect Tail dispatch; selected scene owns RAM/CCR/ports/queues. */
OpeningStory_DispatchScenePhase:
    move.w  GameStateSubstate.w, d0
    subq.w  #0x4, d0
    movea.l  OpeningStory_ScenePhaseTable(pc, d0.w), a0
    jmp  (a0)

OpeningStory_ScenePhaseTable:
    .4byte  OpeningStory_LoadForestScene /* phase $04 */
    .4byte  OpeningStory_RunForestScene /* phase $08 */
    .4byte  OpeningStory_LoadCreatorScene /* phase $0C */
    .4byte  OpeningStory_RunCreatorScene /* phase $10 */
    .4byte  OpeningStory_LoadProfessorScene /* phase $14 */
    .4byte  OpeningStory_RunProfessorScene /* phase $18 */
    .4byte  OpeningStory_LoadTitleScreen /* phase $1C */
    .4byte  OpeningStory_RunTitleScreen /* phase $20 */
    .4byte  OpeningStory_Finish /* phase $24 */

/*
 * Stage-5-backed scene: clear records, load shared/stage/scene resources, maps
 * and caption, then install shared ending display/camera role 0.
 * @trash D0-D7 A0-A6
 * @effect Immediate resources/maps/palette/low-VRAM; camera/cache/records;
 *         empty placement list, countdown $280, fade-in and substate +4.
 * @note Plane A scene X is zeroed independently of map X=$1480. Falls through
 *       Run and scrolls this call. Services own SR/port and wider memory effects.
 */
AttractDemo_FirstScene_Initialize:
    jsr  PlayerAndAuxiliaryRecords_ClearAll.l
    lea.l  SharedStage_CommonResourceCommands.l, a0
    jsr  ImmediateCommandInterpreter_Run.l
    jsr  TitleMenu_LoadAuxTilesIfEnabled.l
    lea.l  Stage5_BaseResourceCommands.l, a0
    jsr  ImmediateCommandInterpreter_Run.l
    lea.l  AttractDemo_FirstSceneResourceCommands(pc), a0
    .if GH_PERF == 0
    nop
    .endif
    jsr  ImmediateCommandInterpreter_Run.l
    lea.l  PalettePointerTable_AttractDemo(pc), a0
    .if GH_PERF == 0
    nop
    .endif
    jsr  PaletteLoader_LoadFourLines.l
    move.w  #0x1480, d0
    move.w  #0x30, d1
    move.w  #0x0, d2
    move.w  #0x30, d3
    jsr  SceneCamera_InitializeCoordinateQuartet.l
    jsr  SceneMap_InitializeForeground.l
    jsr  SceneMap_InitializeBackground.l
    bsr.w  SceneScrollVectors_Clear
    move.b  #VDP_HScroll_PerTile+VDP_VScroll_WholePlane, VdpRegisterCache_ScrollModeValue.w
    move.b  #PlaneScroll_Auto, PlaneA_ScrollControlFlags.w
    move.b  #PlaneScroll_ManualHorizontal, PlaneB_ScrollControlFlags.w
    move.l  #LateGameEmptyObjectPlacementList, ObjectPlacementListCursor.w
    clr.b  HIntMode5_SuppressDisplayRestore.w
    move.l  #0x0, SceneCamera_PlaneA_X.w
    move.l  #0x0, AttractFirstSceneSlowScrollX.w
    move.l  #0x0, AttractFirstSceneFastScrollX.w
    move.w  #TextSelector_StopHim, d0
    bsr.w  AttractDemo_InitializeTextRecord
    move.w  #ObjectSelector_ScriptedPlayerDisplayA, Player1Record.w
    move.w  #ScriptedDisplayRole_AttractHover, Player1Record+scriptedDisplayRole.w
    clr.w  Player1Record+recState.w
    move.w  #ObjectSelector_ScriptedPlayerDisplayB, Player2Record.w
    move.w  #ScriptedDisplayRole_AttractHover, Player2Record+scriptedDisplayRole.w
    clr.w  Player2Record+recState.w
    move.w  #ObjectSelector_SharedSceneAnchor, AttractStoryDisplayRecord0.w
    move.w  #SceneAnchorRole_AttractHover, AttractStoryDisplayRecord0+sceneAnchorRole.w
    clr.w  AttractStoryDisplayRecord0+recState.w
    move.w  #0x280, GameStateCountdown.w
    bset  #VDP_Mode2_DisplayEnabledBit, VdpRegisterCache_Mode2Value.w
    move.b  #0x80, DisplayUpdatesEnabled.w
    move.w  #StorySceneFadeInStep, PaletteTransitionStep.w
    move.w  #PaletteTransition_FullyFadedLevel, PaletteTransitionLevel.w
    addq.w  #0x4, GameStateSubstate.w
/*
 * Active fade still scrolls; completed fade advances BEFORE Start. Otherwise
 * Start cancels, zero countdown arms black fade $100, nonzero holds.
 * @trash D0 D1 D2
 * @effect Scene A X +=8; slow/fast Q16.16 X +=$4000/$C0000; Plane-B tile rows
 *         4..22 = six zeros, five -slow, eight -fast. Advance/cancel skip scroll.
 */
AttractDemo_FirstScene_Run:
    tst.w  PaletteTransitionStep.w
    bne.ps  AttractDemo_FirstScene_UpdateScroll
    tst.w  PaletteTransitionLevel.w
    beq.ps  AttractDemo_FirstScene_CheckExit
    addq.w  #0x4, GameStateSubstate.w
    rts
AttractDemo_FirstScene_CheckExit:
    move.b  Controller1_Pressed.w, d0
    or.b  Controller2_Pressed.w, d0
    btst  #PadButton_StartBit, d0
    bne.w  AttractDemo_ExitOnInput
    move.w  GameStateCountdown.w, d0
    bne.ps  AttractDemo_FirstScene_UpdateScroll
    move.w  #StorySceneFadeOutStep, PaletteTransitionStep.w
    clr.w  PaletteTransitionLevel.w
AttractDemo_FirstScene_UpdateScroll:
    addi.l  #0x80000, SceneCamera_PlaneA_X.w
    addi.l  #0x4000, AttractFirstSceneSlowScrollX.w
    addi.l  #0xC0000, AttractFirstSceneFastScrollX.w
    move.w  #0x0, d0
    move.w  AttractFirstSceneSlowScrollX.w, d1
    move.w  AttractFirstSceneFastScrollX.w, d2
    neg.w  d1
    neg.w  d2
    move.w  d0, HScrollDefaultBuffer+4*32+2.w
    move.w  d0, HScrollDefaultBuffer+5*32+2.w
    move.w  d0, HScrollDefaultBuffer+6*32+2.w
    move.w  d0, HScrollDefaultBuffer+7*32+2.w
    move.w  d0, HScrollDefaultBuffer+8*32+2.w
    move.w  d0, HScrollDefaultBuffer+9*32+2.w
    move.w  d1, HScrollDefaultBuffer+10*32+2.w
    move.w  d1, HScrollDefaultBuffer+11*32+2.w
    move.w  d1, HScrollDefaultBuffer+12*32+2.w
    move.w  d1, HScrollDefaultBuffer+13*32+2.w
    move.w  d1, HScrollDefaultBuffer+14*32+2.w
    move.w  d2, HScrollDefaultBuffer+15*32+2.w
    move.w  d2, HScrollDefaultBuffer+16*32+2.w
    move.w  d2, HScrollDefaultBuffer+17*32+2.w
    move.w  d2, HScrollDefaultBuffer+18*32+2.w
    move.w  d2, HScrollDefaultBuffer+19*32+2.w
    move.w  d2, HScrollDefaultBuffer+20*32+2.w
    move.w  d2, HScrollDefaultBuffer+21*32+2.w
    move.w  d2, HScrollDefaultBuffer+22*32+2.w
    rts
/*
 * Flying-Battleship descent: shared ending display/camera role 4 consumes the
 * nested phase; caption receives a signed reset request.
 * @trash D0-D7 A0-A6
 * @effect Resources/maps/palette/low-VRAM, camera/cache/records; countdown $2C0,
 *         signed delay $20, auxiliary phase 0, fade-in and substate +4.
 * @note Falls through Run and predecrements delay in this call.
 */
AttractDemo_SecondScene_Initialize:
    jsr  PlayerAndAuxiliaryRecords_ClearAll.l
    lea.l  SharedStage_CommonResourceCommands.l, a0
    jsr  ImmediateCommandInterpreter_Run.l
    jsr  TitleMenu_LoadAuxTilesIfEnabled.l
    lea.l  FlyingBattleship_DefaultResourceCommands.l, a0
    jsr  ImmediateCommandInterpreter_Run.l
    lea.l  AttractDemo_SecondSceneResourceCommands(pc), a0
    .if GH_PERF == 0
    nop
    .endif
    jsr  ImmediateCommandInterpreter_Run.l
    lea.l  FlyingBattleship_PaletteTable.l, a0
    jsr  PaletteLoader_LoadFourLines.l
    move.w  #0xD20, d0
    move.w  #0xB40, d1
    move.w  #0x200, d2
    move.w  #0xA00, d3
    jsr  SceneCamera_InitializeCoordinateQuartet.l
    jsr  SceneMap_InitializeForeground.l
    jsr  SceneMap_InitializeBackground.l
    bsr.w  SceneScrollVectors_Clear
    move.b  #SceneScroll_ForegroundPair, PlaneA_ScrollControlFlags.w
    move.l  #LateGameEmptyObjectPlacementList, ObjectPlacementListCursor.w
    clr.b  HIntMode5_SuppressDisplayRestore.w
    move.w  #0xFFFF, d0
    bsr.w  AttractDemo_InitializeTextRecord
    move.w  #ObjectSelector_ScriptedPlayerDisplayA, Player1Record.w
    move.w  #ScriptedDisplayRole_AttractDescent, Player1Record+scriptedDisplayRole.w
    clr.w  Player1Record+recState.w
    move.w  #ObjectSelector_ScriptedPlayerDisplayB, Player2Record.w
    move.w  #ScriptedDisplayRole_AttractDescent, Player2Record+scriptedDisplayRole.w
    clr.w  Player2Record+recState.w
    move.w  #ObjectSelector_SharedSceneAnchor, AttractStoryDisplayRecord0.w
    move.w  #SceneAnchorRole_AttractDescent, AttractStoryDisplayRecord0+sceneAnchorRole.w
    clr.w  AttractStoryDisplayRecord0+recState.w
    move.w  #0x2C0, GameStateCountdown.w
    move.w  #0x20, AttractSecondSceneDelay.w
    addq.w  #0x4, GameStateSubstate.w
    clr.w  GameStateAuxiliaryState.w
    bset  #VDP_Mode2_DisplayEnabledBit, VdpRegisterCache_Mode2Value.w
    move.b  #0x80, DisplayUpdatesEnabled.w
    move.w  #StorySceneFadeInStep, PaletteTransitionStep.w
    move.w  #PaletteTransition_FullyFadedLevel, PaletteTransitionLevel.w
/*
 * Fade/cancel/countdown priority matches FirstScene. Active fade still runs
 * the nested descent, indexed by the auxiliary long-pointer byte offset.
 * @trash D0-D3 D6-D7 A0 A1 A5
 * @effect Optional substate/fade/title exit; descent camera/record/text/queue.
 * @note Valid auxiliary phases 0/4/8/C/10, unchecked. No local pause gate.
 */
AttractDemo_SecondScene_Run:
    tst.w  PaletteTransitionStep.w
    bne.ps  AttractDemo_SecondScene_DispatchTransitionPhase
    tst.w  PaletteTransitionLevel.w
    beq.ps  AttractDemo_SecondScene_CheckExit
    addq.w  #0x4, GameStateSubstate.w
    rts
AttractDemo_SecondScene_CheckExit:
    move.b  Controller1_Pressed.w, d0
    or.b  Controller2_Pressed.w, d0
    btst  #PadButton_StartBit, d0
    bne.w  AttractDemo_ExitOnInput
    move.w  GameStateCountdown.w, d0
    bne.ps  AttractDemo_SecondScene_DispatchTransitionPhase
    move.w  #StorySceneFadeOutStep, PaletteTransitionStep.w
    clr.w  PaletteTransitionLevel.w
/* @input GameStateAuxiliaryState 0/4/8/C/10, unchecked pointer-table byte offset
 * @trash D0-D3 D6-D7 A0 A1 A5
 * @effect Tail dispatch; selected descent phase owns camera/record/text/command. */
AttractDemo_SecondScene_DispatchTransitionPhase:
    move.w  GameStateAuxiliaryState.w, d0
    movea.l  AttractDemo_SecondScene_TransitionPhaseTable(pc, d0.w), a0
    jmp  (a0)

AttractDemo_SecondScene_TransitionPhaseTable:
    .4byte  AttractDemo_SecondScene_InitialDelayPhase /* auxiliary $00 */
    .4byte  AttractDemo_SecondScene_ScrollPreparationPhase /* auxiliary $04 */
    .4byte  AttractDemo_SecondScene_PlaneBScrollPhase /* auxiliary $08 */
    .4byte  AttractDemo_SecondScene_PlaneAScrollPhase /* auxiliary $0C */
    .4byte  AttractDemo_SecondScene_TransitionCompletePhase /* auxiliary $10 */

/*
 * @trash D0-D3 D6-D7 A0 A1 A5
 * @effect Signed word predecrement; negative advances auxiliary phase, reloads
 *         $40 and falls through to decrement that NEW delay in the same call.
 * @note No unsigned timeout, zero special case or saturation.
 */
AttractDemo_SecondScene_InitialDelayPhase:
    subq.w  #0x1, AttractSecondSceneDelay.w
    bmi.ps  AttractDemo_SecondScene_AdvanceAfterInitialDelay
    rts
AttractDemo_SecondScene_AdvanceAfterInitialDelay:
    addq.w  #0x4, GameStateAuxiliaryState.w
    move.w  #0x40, AttractSecondSceneDelay.w
/*
 * @trash D0-D3 D6-D7 A0 A1 A5
 * @effect Negative predecrement begins all four Y vectors at -$8000, installs
 *         fixed timed sprite and suppresses H-int display restore.
 * @note Falls through BOTH signed threshold phases, possibly completing now.
 */
AttractDemo_SecondScene_ScrollPreparationPhase:
    subq.w  #0x1, AttractSecondSceneDelay.w
    bmi.ps  AttractDemo_SecondScene_BeginVerticalScroll
    rts
AttractDemo_SecondScene_BeginVerticalScroll:
    addq.w  #0x4, GameStateAuxiliaryState.w
    move.l  #-0x8000, d0
    move.l  #-0x8000, d1
    move.l  d0, SceneCamera_PlaneA_VelocityY.w
    move.l  d0, MapCamera_PlaneA_VelocityY.w
    move.l  d1, SceneCamera_PlaneB_VelocityY.w
    move.l  d1, MapCamera_PlaneB_VelocityY.w
    move.w  #ObjectSelector_AttractFinalTimedSprite, AuxiliaryObjectRecord.w
    move.w  #0x0, AuxiliaryObjectRecord+attractStoryObjectSelector.w
    clr.w  AuxiliaryObjectRecord+recState.w
    move.b  #HIntMode5_SuppressRestore, HIntMode5_SuppressDisplayRestore.w
/*
 * @trash D0-D3 D6-D7 A0 A1 A5
 * @effect Signed map B Y >$06800000 accelerates; <= advances phase, queues
 *         initial-descent commands, then tests map A Y in this same call.
 */
AttractDemo_SecondScene_PlaneBScrollPhase:
    cmpi.l  #0x6800000, MapCamera_PlaneB_Y.w
    bgt.ps  AttractDemo_UpdateVerticalScrollAcceleration
    addq.w  #0x4, GameStateAuxiliaryState.w
    lea.l  FlyingBattleship_InitialDescentResourceCommands.l, a0
    jsr  CommandStream_Setup.l
/*
 * @trash D0 D1
 * @effect Signed map A Y >$01B00000 accelerates; <= advances phase, clears all
 *         four Y vectors, releases H-int suppression and requests text $78.
 * @note Coordinates are not clamped.
 */
AttractDemo_SecondScene_PlaneAScrollPhase:
    cmpi.l  #0x1B00000, MapCamera_PlaneA_Y.w
    bgt.ps  AttractDemo_UpdateVerticalScrollAcceleration
    addq.w  #0x4, GameStateAuxiliaryState.w
    clr.l  SceneCamera_PlaneA_VelocityY.w
    clr.l  MapCamera_PlaneA_VelocityY.w
    clr.l  SceneCamera_PlaneB_VelocityY.w
    clr.l  MapCamera_PlaneB_VelocityY.w
    clr.b  HIntMode5_SuppressDisplayRestore.w
    move.w  #0x78, AttractStoryTextRecord+TextScriptRecord_ScriptRequest.w
/*
 * @preserve D0-D7 A0-A6
 * @effect None; full SR/CCR unchanged.
 */
AttractDemo_SecondScene_TransitionCompletePhase:
    rts
/*
 * @trash D0 D1
 * @effect Q16.16 A Y velocity -= $2000 with signed floor -$100000; B -= $1000
 *         with floor -$80000. Each result mirrors to its map-camera vector.
 * @note Arithmetic wraps before signed compare. D0=B result, D1=B floor;
 *       final MOVE supplies NZ, X comes from B subtraction; coordinates retain.
 */
AttractDemo_UpdateVerticalScrollAcceleration:
    move.l  #-0x100000, d1
    move.l  SceneCamera_PlaneA_VelocityY.w, d0
    subi.l  #0x2000, d0
    cmp.l  d1, d0
    bge.ps  AttractDemo_StorePlaneAVerticalVelocity
    move.l  d1, d0
AttractDemo_StorePlaneAVerticalVelocity:
    move.l  d0, SceneCamera_PlaneA_VelocityY.w
    move.l  d0, MapCamera_PlaneA_VelocityY.w
    move.l  #-0x80000, d1
    move.l  SceneCamera_PlaneB_VelocityY.w, d0
    subi.l  #0x1000, d0
    cmp.l  d1, d0
    bge.ps  AttractDemo_StorePlaneBVerticalVelocity
    move.l  d1, d0
AttractDemo_StorePlaneBVerticalVelocity:
    move.l  d0, SceneCamera_PlaneB_VelocityY.w
    move.l  d0, MapCamera_PlaneB_VelocityY.w
    rts
/*
 * @trash D0-D7 A0-A6
 * @effect Flying/initial-descent/scene resources, maps/palette/caption; ending
 *         display/camera role 8, three silhouettes and a drifting shape;
 *         countdown $2C0, fade-in, substate +4, then Run fallthrough.
 * @note A180 scroll accumulators retain their scene-reset value/history.
 */
AttractDemo_ThirdScene_Initialize:
    jsr  PlayerAndAuxiliaryRecords_ClearAll.l
    lea.l  SharedStage_CommonResourceCommands.l, a0
    jsr  ImmediateCommandInterpreter_Run.l
    jsr  TitleMenu_LoadAuxTilesIfEnabled.l
    lea.l  FlyingBattleship_DefaultResourceCommands.l, a0
    jsr  ImmediateCommandInterpreter_Run.l
    lea.l  FlyingBattleship_InitialDescentResourceCommands.l, a0
    jsr  ImmediateCommandInterpreter_Run.l
    lea.l  AttractDemo_ThirdSceneResourceCommands(pc), a0
    .if GH_PERF == 0
    nop
    .endif
    jsr  ImmediateCommandInterpreter_Run.l
    lea.l  FlyingBattleship_PaletteTable.l, a0
    jsr  PaletteLoader_LoadFourLines.l
    move.w  #0xA00, d0
    move.w  #0x308, d1
    move.w  #0x200, d2
    move.w  #0x220, d3
    jsr  SceneCamera_InitializeCoordinateQuartet.l
    jsr  SceneMap_InitializeForeground.l
    jsr  SceneMap_InitializeBackground.l
    bsr.w  SceneScrollVectors_Clear
    move.b  #VDP_HScroll_PerTile+VDP_VScroll_WholePlane, VdpRegisterCache_ScrollModeValue.w
    move.b  #PlaneScroll_Auto, PlaneA_ScrollControlFlags.w
    move.b  #PlaneScroll_ManualHorizontal, PlaneB_ScrollControlFlags.w
    move.l  #LateGameEmptyObjectPlacementList, ObjectPlacementListCursor.w
    clr.b  HIntMode5_SuppressDisplayRestore.w
    move.w  #TextSelector_DestructorAwakening, d0
    bsr.w  AttractDemo_InitializeTextRecord
    move.w  #ObjectSelector_ScriptedPlayerDisplayA, Player1Record.w
    move.w  #ScriptedDisplayRole_AttractPoses, Player1Record+scriptedDisplayRole.w
    clr.w  Player1Record+recState.w
    move.w  #ObjectSelector_ScriptedPlayerDisplayB, Player2Record.w
    move.w  #ScriptedDisplayRole_AttractPoses, Player2Record+scriptedDisplayRole.w
    clr.w  Player2Record+recState.w
    move.w  #ObjectSelector_SharedSceneAnchor, AttractStoryDisplayRecord0.w
    move.w  #SceneAnchorRole_AttractStatic, AttractStoryDisplayRecord0+sceneAnchorRole.w
    clr.w  AttractStoryDisplayRecord0+recState.w
    move.w  #ObjectSelector_AttractFixedSilhouette, AttractStoryCastFirstRecord+0*ObjectRecordSize.w
    move.w  #0x0, AttractStoryCastFirstRecord+0*ObjectRecordSize+attractStoryObjectSelector.w
    clr.w  AttractStoryCastFirstRecord+0*ObjectRecordSize+recState.w
    move.w  #ObjectSelector_AttractFixedSilhouette, AttractStoryCastFirstRecord+1*ObjectRecordSize.w
    move.w  #0x4, AttractStoryCastFirstRecord+1*ObjectRecordSize+attractStoryObjectSelector.w
    clr.w  AttractStoryCastFirstRecord+1*ObjectRecordSize+recState.w
    move.w  #ObjectSelector_AttractFixedSilhouette, AttractStoryCastFirstRecord+2*ObjectRecordSize.w
    move.w  #0x8, AttractStoryCastFirstRecord+2*ObjectRecordSize+attractStoryObjectSelector.w
    clr.w  AttractStoryCastFirstRecord+2*ObjectRecordSize+recState.w
    move.w  #ObjectSelector_AttractDriftingShape, AttractStoryDisplayRecord1.w
    move.w  #0x0, AttractStoryDisplayRecord1+attractStoryObjectSelector.w
    clr.w  AttractStoryDisplayRecord1+recState.w
    move.w  #0x2C0, GameStateCountdown.w
    addq.w  #0x4, GameStateSubstate.w
    bset  #VDP_Mode2_DisplayEnabledBit, VdpRegisterCache_Mode2Value.w
    move.b  #0x80, DisplayUpdatesEnabled.w
    move.w  #StorySceneFadeInStep, PaletteTransitionStep.w
    move.w  #PaletteTransition_FullyFadedLevel, PaletteTransitionLevel.w
/*
 * @trash D0 D1 D2 D3 D4 A0 A1 A2 A3 A4
 * @effect Fade/cancel/countdown control; $80 black fade-out; raw SAT overlay;
 *         three X accumulators +=2/3/4 pixels. B tile rows 4..22: eight $A0,
 *         four -X0, five -X1, two -X2. Advance/cancel skip overlay/scroll.
 */
AttractDemo_ThirdScene_Run:
    tst.w  PaletteTransitionStep.w
    bne.ps  AttractDemo_ThirdScene_UpdateScroll
    tst.w  PaletteTransitionLevel.w
    beq.ps  AttractDemo_ThirdScene_CheckExit
    addq.w  #0x4, GameStateSubstate.w
    rts
AttractDemo_ThirdScene_CheckExit:
    move.b  Controller1_Pressed.w, d0
    or.b  Controller2_Pressed.w, d0
    btst  #PadButton_StartBit, d0
    bne.w  AttractDemo_ExitOnInput
    move.w  GameStateCountdown.w, d0
    bne.ps  AttractDemo_ThirdScene_UpdateScroll
    move.w  #AttractLateSceneFadeOutStep, PaletteTransitionStep.w
    clr.w  PaletteTransitionLevel.w
AttractDemo_ThirdScene_UpdateScroll:
    move.w  #0x106, d0
    move.w  #0x3A0, d1
    bsr.w  AttractDemo_AppendSceneOverlay
    addi.l  #0x20000, AttractThirdSceneScrollX0.w
    addi.l  #0x30000, AttractThirdSceneScrollX1.w
    addi.l  #0x40000, AttractThirdSceneScrollX2.w
    move.w  #0xA0, d0
    move.w  AttractThirdSceneScrollX0.w, d1
    move.w  AttractThirdSceneScrollX1.w, d2
    move.w  AttractThirdSceneScrollX2.w, d3
    neg.w  d1
    neg.w  d2
    neg.w  d3
    move.w  d0, HScrollDefaultBuffer+4*32+2.w
    move.w  d0, HScrollDefaultBuffer+5*32+2.w
    move.w  d0, HScrollDefaultBuffer+6*32+2.w
    move.w  d0, HScrollDefaultBuffer+7*32+2.w
    move.w  d0, HScrollDefaultBuffer+8*32+2.w
    move.w  d0, HScrollDefaultBuffer+9*32+2.w
    move.w  d0, HScrollDefaultBuffer+10*32+2.w
    move.w  d0, HScrollDefaultBuffer+11*32+2.w
    move.w  d1, HScrollDefaultBuffer+12*32+2.w
    move.w  d1, HScrollDefaultBuffer+13*32+2.w
    move.w  d1, HScrollDefaultBuffer+14*32+2.w
    move.w  d1, HScrollDefaultBuffer+15*32+2.w
    move.w  d2, HScrollDefaultBuffer+16*32+2.w
    move.w  d2, HScrollDefaultBuffer+17*32+2.w
    move.w  d2, HScrollDefaultBuffer+18*32+2.w
    move.w  d2, HScrollDefaultBuffer+19*32+2.w
    move.w  d2, HScrollDefaultBuffer+20*32+2.w
    move.w  d3, HScrollDefaultBuffer+21*32+2.w
    move.w  d3, HScrollDefaultBuffer+22*32+2.w
    rts
/*
 * @trash D0-D7 A0-A6
 * @effect Forest/scene resources, maps/palette/caption; B scene velocity X=6;
 *         P2 portrait, drifting shape and seven cast roles; countdown $2C0,
 *         fade-in, substate +4, then Run fallthrough.
 * @note D0=$80 is BOTH camera A X input and the later caption selector.
 */
AttractDemo_FinalScene_Initialize:
    jsr  PlayerAndAuxiliaryRecords_ClearAll.l
    lea.l  SharedStage_CommonResourceCommands.l, a0
    jsr  ImmediateCommandInterpreter_Run.l
    jsr  TitleMenu_LoadAuxTilesIfEnabled.l
    lea.l  SharedAncientRuinsOpeningForestResourceCommands.l, a0
    jsr  ImmediateCommandInterpreter_Run.l
    lea.l  AttractDemo_FinalSceneResourceCommands(pc), a0
    .if GH_PERF == 0
    nop
    .endif
    jsr  ImmediateCommandInterpreter_Run.l
    lea.l  AncientRuins_PaletteTable.l, a0
    jsr  PaletteLoader_LoadFourLines.l
    move.w  #TextSelector_EarthUnderControl, d0
    move.w  #0x710, d1
    move.w  #0x200, d2
    move.w  #0x80, d3
    jsr  SceneCamera_InitializeCoordinateQuartet.l
    jsr  SceneMap_InitializeForeground.l
    jsr  SceneMap_InitializeBackground.l
    bsr.w  SceneScrollVectors_Clear
    move.l  #0x60000, SceneCamera_PlaneB_VelocityX.w
    move.l  #LateGameEmptyObjectPlacementList, ObjectPlacementListCursor.w
    clr.b  HIntMode5_SuppressDisplayRestore.w
    move.w  #0x80, d0
    bsr.w  OpeningStory_InitializeTextRecord
    move.w  #ObjectSelector_AttractFinalPlayer2Portrait, AttractStoryDisplayRecord0.w
    move.w  #0x0, AttractStoryDisplayRecord0+attractStoryObjectSelector.w
    clr.w  AttractStoryDisplayRecord0+recState.w
    move.w  #ObjectSelector_AttractDriftingShape, AttractStoryDisplayRecord1.w
    move.w  #0x4, AttractStoryDisplayRecord1+attractStoryObjectSelector.w
    clr.w  AttractStoryDisplayRecord1+recState.w
    bsr.ps  AttractDemo_FinalScene_InitializeDisplayRecords
    move.w  #0x2C0, GameStateCountdown.w
    addq.w  #0x4, GameStateSubstate.w
    bset  #VDP_Mode2_DisplayEnabledBit, VdpRegisterCache_Mode2Value.w
    move.b  #0x80, DisplayUpdatesEnabled.w
    move.w  #StorySceneFadeInStep, PaletteTransitionStep.w
    move.w  #PaletteTransition_FullyFadedLevel, PaletteTransitionLevel.w
/*
 * @trash D0 D1 D4 A0 A1 A2 A3 A4
 * @effect Fade/cancel/countdown control; zero countdown starts $80 WHITE fade
 *         toward $EEE. Countdown exactly $C0 requests sound $F6, then raw SAT.
 * @note Active fade still services sound/overlay; natural advance does neither.
 */
AttractDemo_FinalScene_Run:
    tst.w  PaletteTransitionStep.w
    bne.ps  AttractDemo_FinalScene_ServiceTimer
    tst.w  PaletteTransitionLevel.w
    beq.ps  AttractDemo_FinalScene_CheckExit
    addq.w  #0x4, GameStateSubstate.w
    rts
AttractDemo_FinalScene_CheckExit:
    move.b  Controller1_Pressed.w, d0
    or.b  Controller2_Pressed.w, d0
    btst  #PadButton_StartBit, d0
    bne.w  AttractDemo_ExitOnInput
    move.w  GameStateCountdown.w, d0
    bne.ps  AttractDemo_FinalScene_ServiceTimer
    move.w  #0xEEE, PaletteFadeColor.w
    move.w  #AttractLateSceneFadeOutStep, PaletteTransitionStep.w
    clr.w  PaletteTransitionLevel.w
AttractDemo_FinalScene_ServiceTimer:
    cmpi.w  #0xC0, GameStateCountdown.w
    bne.ps  AttractDemo_FinalScene_SubmitOverlay
    move.b  #Sound_FadeOut, d0
    jsr  SoundCommandQueue_Enqueue.l
AttractDemo_FinalScene_SubmitOverlay:
    move.w  #0x11D, d0
    move.w  #0x1A0, d1
    bra.w  AttractDemo_AppendSceneOverlay
/*
 * @trash D0 D1 A0
 * @effect Seven fixed main-pool records: type $64C, role 0..$18, phase 0 only.
 * @note D0.w=$FFFF, D1.w=14, A0=last sign-extended word base. Other fields retain.
 */
AttractDemo_FinalScene_InitializeDisplayRecords:
    move.w  #0x6, d0
    clr.w  d1
AttractDemo_FinalScene_InitializeDisplayRecordsLoop:
    movea.w  .LAttractDemoFinalSceneDisplayRecordBases(pc, d1.w), a0
    move.w  #ObjectSelector_AttractCastSprite, recType(a0)
    move.w  AttractDemo_FinalScene_DisplayRecordSelectorOffsets(pc, d1.w), attractStoryObjectSelector(a0)
    clr.w  recState(a0)
    addq.w  #0x2, d1
    dbra  d0, AttractDemo_FinalScene_InitializeDisplayRecordsLoop
    rts

.LAttractDemoFinalSceneDisplayRecordBases:

AttractDemo_FinalScene_DisplayRecordBases:
    .2byte AttractStoryCastFirstRecord+0*ObjectRecordSize
    .2byte AttractStoryCastFirstRecord+1*ObjectRecordSize
    .2byte AttractStoryCastFirstRecord+2*ObjectRecordSize
    .2byte AttractStoryCastFirstRecord+3*ObjectRecordSize
    .2byte AttractStoryCastFirstRecord+4*ObjectRecordSize
    .2byte AttractStoryCastFirstRecord+5*ObjectRecordSize
    .2byte AttractStoryCastFirstRecord+6*ObjectRecordSize
AttractDemo_FinalScene_DisplayRecordSelectorOffsets:
    .2byte  0x0000,0x0004,0x0008,0x000C,0x0010,0x0014,0x0018

/*
 * @trash D0-D7 A0-A6
 * @effect Forest/scene resources, maps/palette/caption; shared ending formation
 *         role 4, supplied timed cast and three scrolling backdrops;
 *         countdown $2C0, fade-in, substate +4, then Run fallthrough.
 */
OpeningStory_LoadForestScene:
    jsr  PlayerAndAuxiliaryRecords_ClearAll.l
    lea.l  SharedStage_CommonResourceCommands.l, a0
    jsr  ImmediateCommandInterpreter_Run.l
    jsr  TitleMenu_LoadAuxTilesIfEnabled.l
    lea.l  SharedAncientRuinsOpeningForestResourceCommands.l, a0
    jsr  ImmediateCommandInterpreter_Run.l
    lea.l  OpeningStory_ForestSceneResourceCommands(pc), a0
    .if GH_PERF == 0
    nop
    .endif
    jsr  ImmediateCommandInterpreter_Run.l
    lea.l  AncientRuins_PaletteTable.l, a0
    jsr  PaletteLoader_LoadFourLines.l
    move.w  #0x100, d0
    move.w  #0x720, d1
    move.w  #0x200, d2
    move.w  #0x200, d3
    jsr  SceneCamera_InitializeCoordinateQuartet.l
    jsr  SceneMap_InitializeForeground.l
    jsr  SceneMap_InitializeBackground.l
    bsr.w  SceneScrollVectors_Clear
    move.l  #LateGameEmptyObjectPlacementList, ObjectPlacementListCursor.w
    clr.b  HIntMode5_SuppressDisplayRestore.w
    move.w  #TextSelector_OpeningStoryForest, d0
    bsr.w  OpeningStory_InitializeTextRecord
    move.w  #ObjectSelector_EndingFormationLeader, AttractStoryDisplayRecord0.w
    move.w  #0x4, AttractStoryDisplayRecord0+attractStoryObjectSelector.w
    clr.w  AttractStoryDisplayRecord0+recState.w
    bsr.ps  OpeningStory_ForestScene_InitializeDisplayRecords
    move.w  #0x2C0, GameStateCountdown.w
    addq.w  #0x4, GameStateSubstate.w
    bset  #VDP_Mode2_DisplayEnabledBit, VdpRegisterCache_Mode2Value.w
    move.b  #0x80, DisplayUpdatesEnabled.w
    move.w  #StorySceneFadeInStep, PaletteTransitionStep.w
    move.w  #PaletteTransition_FullyFadedLevel, PaletteTransitionLevel.w
/*
 * @trash D0
 * @effect Fade-complete advances before Start; active fade returns. Otherwise
 *         Start cancels, zero countdown arms $100 fade, nonzero holds.
 * @note No local movement; object/outer schedulers own animation and time.
 */
OpeningStory_RunForestScene:
    tst.w  PaletteTransitionStep.w
    bne.ps  OpeningStory_ForestScene_Return
    tst.w  PaletteTransitionLevel.w
    beq.ps  OpeningStory_ForestScene_CheckExit
    addq.w  #0x4, GameStateSubstate.w
    rts
OpeningStory_ForestScene_CheckExit:
    move.b  Controller1_Pressed.w, d0
    or.b  Controller2_Pressed.w, d0
    btst  #PadButton_StartBit, d0
    bne.w  AttractDemo_ExitOnInput
    move.w  GameStateCountdown.w, d0
    bne.ps  OpeningStory_ForestScene_Return
    move.w  #StorySceneFadeOutStep, PaletteTransitionStep.w
    clr.w  PaletteTransitionLevel.w
OpeningStory_ForestScene_Return:
    rts
/*
 * @trash D0 D1 D2 A0
 * @effect Supplied timed cast at D040; three role-$24 backdrops with X=$80/$100/
 *         $180, Y=$120 and phase 0. Mapping/position belongs to each consumer.
 * @note Duplicate D040 X=$E0 store and unused D1 progression are intentional.
 */
OpeningStory_ForestScene_InitializeDisplayRecords:
    move.w  #ObjectSelector_OpeningStoryCastSprite, AttractStoryDisplayRecord1.w
    move.w  #0x0, AttractStoryDisplayRecord1+attractStoryObjectSelector.w
    clr.w  AttractStoryDisplayRecord1+recState.w
    move.l  #ForestScene_CastAnim, AttractStoryDisplayRecord1+recMappingFrame.w
    clr.w  AttractStoryDisplayRecord1+recWordMappingTimer.w
    move.w  #0xE0, AttractStoryDisplayRecord1+recScreenX.w
    move.w  #0xE0, AttractStoryDisplayRecord1+recScreenX.w
    clr.w  d0
    clr.w  d1
    move.w  #0x2, d2
OpeningStory_ForestScene_InitializeDisplayRecordsLoop:
    movea.w  .LOpeningStoryForestSceneDisplayRecordBases(pc, d0.w), a0
    move.w  #ObjectSelector_OpeningStoryCastSprite, recType(a0)
    move.w  #0x24, attractStoryObjectSelector(a0)
    clr.w  recState(a0)
    move.w  OpeningStory_ForestScene_DisplayRecordInitialScreenX(pc, d0.w), recScreenX(a0)
    move.w  #0x120, recScreenY(a0)
    addq.w  #0x2, d0
    addq.w  #0x4, d1
    dbra  d2, OpeningStory_ForestScene_InitializeDisplayRecordsLoop
    rts

.LOpeningStoryForestSceneDisplayRecordBases:

OpeningStory_ForestScene_DisplayRecordBases:
    .2byte AttractStoryCastFirstRecord+0*ObjectRecordSize
    .2byte AttractStoryCastFirstRecord+1*ObjectRecordSize
    .2byte AttractStoryCastFirstRecord+2*ObjectRecordSize
OpeningStory_ForestScene_DisplayRecordInitialScreenX:
    .2byte  0x0080,0x0100,0x0180

/*
 * @trash D0-D7 A0-A6
 * @effect Alternate Flying/creator resources; priority on $100 chunks; maps,
 *         caption, fixed timed sprite, five supplied cast and two bouncing pairs;
 *         countdown $2C0, fade-in, substate +4, then Run fallthrough.
 * @note A100 accumulators/oscillation phase are not cleared by this loader.
 */
OpeningStory_LoadCreatorScene:
    jsr  PlayerAndAuxiliaryRecords_ClearAll.l
    lea.l  SharedStage_CommonResourceCommands.l, a0
    jsr  ImmediateCommandInterpreter_Run.l
    jsr  TitleMenu_LoadAuxTilesIfEnabled.l
    lea.l  FlyingBattleship_AlternateResourceCommands.l, a0
    jsr  ImmediateCommandInterpreter_Run.l
    lea.l  OpeningStory_CreatorSceneResourceCommands(pc), a0
    .if GH_PERF == 0
    nop
    .endif
    jsr  ImmediateCommandInterpreter_Run.l
    lea.l  FlyingBattleship_PaletteTable.l, a0
    jsr  PaletteLoader_LoadFourLines.l
    lea.l  SceneMap_ForegroundMetatileDefinitions.l, a0
    move.w  #0x100, d0
    bsr.w  OpeningStory_ApplyPlaneTilePriority
    move.w  #0x11E0, d0
    move.w  #0x210, d1
    move.w  #0x200, d2
    move.w  #0x260, d3
    jsr  SceneCamera_InitializeCoordinateQuartet.l
    jsr  SceneMap_InitializeForeground.l
    jsr  SceneMap_InitializeBackground.l
    bsr.w  SceneScrollVectors_Clear
    move.b  #VDP_HScroll_PerTile+VDP_VScroll_WholePlane, VdpRegisterCache_ScrollModeValue.w
    move.b  #PlaneScroll_Auto, PlaneA_ScrollControlFlags.w
    move.b  #PlaneScroll_ManualHorizontal, PlaneB_ScrollControlFlags.w
    clr.l  SceneCamera_PlaneA_VelocityY.w
    move.l  #LateGameEmptyObjectPlacementList, ObjectPlacementListCursor.w
    clr.b  HIntMode5_SuppressDisplayRestore.w
    move.w  #TextSelector_OpeningStoryCreator, d0
    bsr.w  OpeningStory_CreatorScene_InitializeTextScriptRecord
    move.w  #ObjectSelector_OpeningStoryTimedSprite, AuxiliaryObjectRecord.w
    move.w  #0x0, AuxiliaryObjectRecord+attractStoryObjectSelector.w
    clr.w  AuxiliaryObjectRecord+recState.w
    bsr.w  OpeningStory_CreatorScene_InitializeDisplayRecords
    bsr.w  OpeningStory_CreatorScene_InitializeSecondaryDisplayRecords
    move.w  #0x2C0, GameStateCountdown.w
    addq.w  #0x4, GameStateSubstate.w
    bset  #VDP_Mode2_DisplayEnabledBit, VdpRegisterCache_Mode2Value.w
    move.b  #0x80, DisplayUpdatesEnabled.w
    move.w  #StorySceneFadeInStep, PaletteTransitionStep.w
    move.w  #PaletteTransition_FullyFadedLevel, PaletteTransitionLevel.w
/*
 * @trash D0 D1 D2 D3
 * @effect Fade/cancel/countdown control, $100 black fade; A vertical oscillator;
 *         X accumulators +=2/3/4 pixels; B rows 4..22 use 4/5/10-row bands.
 * @note Scene A velocity changes AFTER integration; map A velocity is unchanged.
 */
OpeningStory_RunCreatorScene:
    tst.w  PaletteTransitionStep.w
    bne.ps  OpeningStory_CreatorScene_UpdateScroll
    tst.w  PaletteTransitionLevel.w
    beq.ps  OpeningStory_CreatorScene_CheckExit
    addq.w  #0x4, GameStateSubstate.w
    rts
OpeningStory_CreatorScene_CheckExit:
    move.b  Controller1_Pressed.w, d0
    or.b  Controller2_Pressed.w, d0
    btst  #PadButton_StartBit, d0
    bne.w  AttractDemo_ExitOnInput
    move.w  GameStateCountdown.w, d0
    bne.ps  OpeningStory_CreatorScene_UpdateScroll
    move.w  #StorySceneFadeOutStep, PaletteTransitionStep.w
    clr.w  PaletteTransitionLevel.w
OpeningStory_CreatorScene_UpdateScroll:
    bsr.ps  OpeningStory_CreatorScene_UpdateVerticalOscillation
    addi.l  #0x20000, OpeningCreatorScrollX0.w
    addi.l  #0x30000, OpeningCreatorScrollX1.w
    addi.l  #0x40000, OpeningCreatorScrollX2.w
    move.w  #0x0, d0
    move.w  OpeningCreatorScrollX0.w, d1
    move.w  OpeningCreatorScrollX1.w, d2
    move.w  OpeningCreatorScrollX2.w, d3
    neg.w  d1
    neg.w  d2
    neg.w  d3
    move.w  d1, HScrollDefaultBuffer+4*32+2.w
    move.w  d1, HScrollDefaultBuffer+5*32+2.w
    move.w  d1, HScrollDefaultBuffer+6*32+2.w
    move.w  d1, HScrollDefaultBuffer+7*32+2.w
    move.w  d2, HScrollDefaultBuffer+8*32+2.w
    move.w  d2, HScrollDefaultBuffer+9*32+2.w
    move.w  d2, HScrollDefaultBuffer+10*32+2.w
    move.w  d2, HScrollDefaultBuffer+11*32+2.w
    move.w  d2, HScrollDefaultBuffer+12*32+2.w
    move.w  d3, HScrollDefaultBuffer+13*32+2.w
    move.w  d3, HScrollDefaultBuffer+14*32+2.w
    move.w  d3, HScrollDefaultBuffer+15*32+2.w
    move.w  d3, HScrollDefaultBuffer+16*32+2.w
    move.w  d3, HScrollDefaultBuffer+17*32+2.w
    move.w  d3, HScrollDefaultBuffer+18*32+2.w
    move.w  d3, HScrollDefaultBuffer+19*32+2.w
    move.w  d3, HScrollDefaultBuffer+20*32+2.w
    move.w  d3, HScrollDefaultBuffer+21*32+2.w
    move.w  d3, HScrollDefaultBuffer+22*32+2.w
    rts
/*
 * @trash D0
 * @effect Old phase bit 6 selects scene A Y velocity +$4000/-$4000, then word
 *         phase increments. No map velocity, display-mode or palette change.
 * @note D0.w=new phase; upper D0/SR retained; X from wrapping ADDQ.
 */
OpeningStory_CreatorScene_UpdateVerticalOscillation:
    move.w  OpeningCreatorVerticalOscillationPhase.w, d0
    btst  #CreatorOsc_ReverseDirBit, d0
    bne.ps  OpeningStory_CreatorScene_SetNegativeVelocity
    move.l  #0x4000, SceneCamera_PlaneA_VelocityY.w
    bra.ps  OpeningStory_CreatorScene_AdvanceOscillationPhase
OpeningStory_CreatorScene_SetNegativeVelocity:
    move.l  #-0x4000, SceneCamera_PlaneA_VelocityY.w
OpeningStory_CreatorScene_AdvanceOscillationPhase:
    addq.w  #0x1, d0
    move.w  d0, OpeningCreatorVerticalOscillationPhase.w
    rts
/*
 * @trash D0 D1 D2 A0
 * @effect Five role-0 timed cast records: supplied mapping, X, Y=$111, phase 0.
 * @note Sixth base and five trailing placement words are NOT consumed. Do not
 *       infer a sixth actor or a Y-column read; fields beyond setup retain.
 */
OpeningStory_CreatorScene_InitializeDisplayRecords:
    clr.w  d0
    clr.w  d1
    move.w  #0x4, d2
OpeningStory_CreatorScene_InitializeDisplayRecordsLoop:
    movea.w  .LOpeningStoryCreatorSceneDisplayRecordBases(pc, d0.w), a0
    move.w  #ObjectSelector_OpeningStoryCastSprite, recType(a0)
    move.w  #0x0, attractStoryObjectSelector(a0)
    clr.w  recState(a0)
    move.l  OpeningStory_CreatorScene_DisplayRecordMappingFrames(pc, d1.w), recMappingFrame(a0)
    move.w  OpeningStory_CreatorScene_DisplayRecordInitialScreenX(pc, d0.w), recScreenX(a0)
    move.w  #0x111, recScreenY(a0)
    addq.w  #0x2, d0
    addq.w  #0x4, d1
    dbra  d2, OpeningStory_CreatorScene_InitializeDisplayRecordsLoop
    rts

.LOpeningStoryCreatorSceneDisplayRecordBases:

OpeningStory_CreatorScene_DisplayRecordBases:
    .2byte AttractStoryDisplayRecord0,AttractStoryDisplayRecord1
    .2byte AttractStoryCastFirstRecord+0*ObjectRecordSize
    .2byte AttractStoryCastFirstRecord+1*ObjectRecordSize
    .2byte AttractStoryCastFirstRecord+2*ObjectRecordSize
    .2byte AttractStoryCastFirstRecord+3*ObjectRecordSize /* unconsumed sixth base */
OpeningStory_CreatorScene_DisplayRecordMappingFrames:
    .4byte  PackedSpriteAnimation_PackedBankA_59,PackedSpriteAnimation_PackedBankA_66
    .4byte  PackedSpriteAnimation_PackedBankA_66,PackedSpriteAnimation_PackedBankA_66
    .4byte  PackedSpriteAnimation_PackedBankA_59
OpeningStory_CreatorScene_DisplayRecordInitialScreenX:
    .2byte  0x0084,0x00C3,0x0103,0x0143,0x01C0
OpeningStory_CreatorScene_UnusedPlacementWords:
    .2byte  0x0111,0x0111,0x0111,0x0111,0x0111 /* initializer uses immediate Y */

/*
 * @trash D0 D1 D2 A0
 * @effect Two role-0 bouncing-pair records: supplied mapping/X, Y=$C0,
 *         word mapping timer 0 and phase 0; child creation belongs to handlers.
 */
OpeningStory_CreatorScene_InitializeSecondaryDisplayRecords:
    clr.w  d0
    clr.w  d1
    move.w  #0x1, d2
OpeningStory_CreatorScene_InitializeSecondaryDisplayRecordsLoop:
    movea.w  .LOpeningStoryCreatorSceneSecondaryDisplayRecordBases(pc, d0.w), a0
    move.w  #ObjectSelector_OpeningStoryBouncingPair, recType(a0)
    move.w  #0x0, attractStoryObjectSelector(a0)
    clr.w  recState(a0)
    move.l  OpeningStory_CreatorScene_SecondaryDisplayRecordMappingFrames(pc, d1.w), recMappingFrame(a0)
    clr.w  recWordMappingTimer(a0)
    move.w  OpeningStory_CreatorScene_SecondaryDisplayRecordInitialScreenX(pc, d0.w), recScreenX(a0)
    move.w  #0xC0, recScreenY(a0)
    addq.w  #0x2, d0
    addq.w  #0x4, d1
    dbra  d2, OpeningStory_CreatorScene_InitializeSecondaryDisplayRecordsLoop
    rts

.LOpeningStoryCreatorSceneSecondaryDisplayRecordBases:

OpeningStory_CreatorScene_SecondaryDisplayRecordBases:
    .2byte AttractStoryCastFirstRecord+3*ObjectRecordSize
    .2byte AttractStoryCastFirstRecord+5*ObjectRecordSize
OpeningStory_CreatorScene_SecondaryDisplayRecordMappingFrames:
    .4byte  PackedSpriteAnimation_AttractAndStoryStates_02,PackedSpriteAnimation_AttractAndStoryStates_01
OpeningStory_CreatorScene_SecondaryDisplayRecordInitialScreenX:
    .2byte  0x0080,0x0120

/*
 * @trash D0-D7 A0-A6
 * @effect Mine/professor resources, priority on $20 chunks, maps/palette/caption;
 *         P1 portrait, seven cast roles, shared angle-follow base at C980;
 *         countdown $2C0, fade-in, substate +4, then Run fallthrough.
 */
OpeningStory_LoadProfessorScene:
    jsr  PlayerAndAuxiliaryRecords_ClearAll.l
    lea.l  SharedStage_CommonResourceCommands.l, a0
    jsr  ImmediateCommandInterpreter_Run.l
    jsr  TitleMenu_LoadAuxTilesIfEnabled.l
    lea.l  SharedUndergroundMineProfessorResourceCommands.l, a0
    jsr  ImmediateCommandInterpreter_Run.l
    lea.l  OpeningStory_ProfessorSceneResourceCommands(pc), a0
    .if GH_PERF == 0
    nop
    .endif
    jsr  ImmediateCommandInterpreter_Run.l
    lea.l  UndergroundMine_PaletteTable.l, a0
    jsr  PaletteLoader_LoadFourLines.l
    lea.l  SceneMap_ForegroundMetatileDefinitions.l, a0
    move.w  #0x20, d0
    bsr.w  OpeningStory_ApplyPlaneTilePriority
    move.w  #0x840, d0
    move.w  #0x28, d1
    move.w  #0x100, d2
    move.w  #0x20, d3
    jsr  SceneCamera_InitializeCoordinateQuartet.l
    jsr  SceneMap_InitializeForeground.l
    jsr  SceneMap_InitializeBackground.l
    bsr.w  SceneScrollVectors_Clear
    move.l  #LateGameEmptyObjectPlacementList, ObjectPlacementListCursor.w
    clr.b  HIntMode5_SuppressDisplayRestore.w
    move.w  #TextSelector_OpeningStoryProfessor, d0
    bsr.w  OpeningStory_InitializeTextRecord
    move.w  #ObjectSelector_OpeningStoryPlayer1Portrait, AttractStoryDisplayRecord0.w
    move.w  #0x0, AttractStoryDisplayRecord0+attractStoryObjectSelector.w
    clr.w  AttractStoryDisplayRecord0+recState.w
    bsr.w  OpeningStory_ProfessorScene_InitializeDisplayRecords
    /* Shared angle-follow setup; the same handler also serves ending cameras. */
    move.w  #ObjectSelector_AngleFollowScene_Setup5D8, FrontEndP1DisplayRecord.w
    clr.w  FrontEndP1DisplayRecord+recState.w
    move.w  #0xB0, FrontEndP1DisplayRecord+recScreenX.w
    move.w  #0xF8, FrontEndP1DisplayRecord+recScreenY.w
    clr.l  FrontEndP1DisplayRecord+recMotionX.w
    clr.l  FrontEndP1DisplayRecord+recMotionY.w
    move.w  #0xE0, FrontEndP1DisplayRecord+AngleFollowRecord_OrientationPhase.w
    move.w  #0x2C0, GameStateCountdown.w
    addq.w  #0x4, GameStateSubstate.w
    bset  #VDP_Mode2_DisplayEnabledBit, VdpRegisterCache_Mode2Value.w
    move.b  #0x80, DisplayUpdatesEnabled.w
    move.w  #StorySceneFadeInStep, PaletteTransitionStep.w
    move.w  #PaletteTransition_FullyFadedLevel, PaletteTransitionLevel.w
/*
 * @trash D0 D1 D2 D3 A0 A1
 * @effect Fade/cancel/countdown control, $100 black fade; pins angle phase $E0
 *         and tails into shared Mine palette cycle even during active fade.
 * @note Natural advance/cancel skip palette service; no local timer decrement.
 */
OpeningStory_RunProfessorScene:
    tst.w  PaletteTransitionStep.w
    bne.ps  OpeningStory_ProfessorScene_UpdatePalette
    tst.w  PaletteTransitionLevel.w
    beq.ps  OpeningStory_ProfessorScene_CheckExit
    addq.w  #0x4, GameStateSubstate.w
    rts
OpeningStory_ProfessorScene_CheckExit:
    move.b  Controller1_Pressed.w, d0
    or.b  Controller2_Pressed.w, d0
    btst  #PadButton_StartBit, d0
    bne.w  AttractDemo_ExitOnInput
    move.w  GameStateCountdown.w, d0
    bne.ps  OpeningStory_ProfessorScene_UpdatePalette
    move.w  #StorySceneFadeOutStep, PaletteTransitionStep.w
    clr.w  PaletteTransitionLevel.w
OpeningStory_ProfessorScene_UpdatePalette:
    move.w  #0xE0, FrontEndP1DisplayRecord+AngleFollowRecord_OrientationPhase.w
    jmp  UndergroundMine_UpdateScenePaletteCycle.l
/*
 * @trash D0 D2 A0
 * @effect Seven role-selected cast records, phase 0. Role $10 is not selected;
 *         remaining fields and the unused role's implementation stay intact.
 */
OpeningStory_ProfessorScene_InitializeDisplayRecords:
    clr.w  d0
    move.w  #0x6, d2
OpeningStory_ProfessorScene_InitializeDisplayRecordsLoop:
    movea.w  .LOpeningStoryProfessorSceneDisplayRecordBases(pc, d0.w), a0
    move.w  #ObjectSelector_OpeningStoryCastSprite, recType(a0)
    move.w  OpeningStory_ProfessorScene_DisplayRecordSelectorOffsets(pc, d0.w), attractStoryObjectSelector(a0)
    clr.w  recState(a0)
    addq.w  #0x2, d0
    dbra  d2, OpeningStory_ProfessorScene_InitializeDisplayRecordsLoop
    rts

.LOpeningStoryProfessorSceneDisplayRecordBases:

OpeningStory_ProfessorScene_DisplayRecordBases:
    .2byte AttractStoryDisplayRecord1
    .2byte AttractStoryCastFirstRecord+0*ObjectRecordSize
    .2byte AttractStoryCastFirstRecord+1*ObjectRecordSize
    .2byte AttractStoryCastFirstRecord+2*ObjectRecordSize
    .2byte AttractStoryCastFirstRecord+3*ObjectRecordSize
    .2byte AttractStoryCastFirstRecord+4*ObjectRecordSize
    .2byte AttractStoryCastFirstRecord+5*ObjectRecordSize
OpeningStory_ProfessorScene_DisplayRecordSelectorOffsets:
    .2byte  0x0004,0x0008,0x000C,0x0014,0x0018,0x001C,0x0020

/*
 * @trash D0-D7 A0-A6
 * @effect H-int disabled; title resources/palette/maps, first background-layout
 *         word zero, ending display role $10 and drifting shape role 8;
 *         A scene/map Y velocity=-6, timer $100, aux 0, fade-in and sound $F6.
 * @note Substate +4 then Run fallthrough; title is a scene, not menu state $08.
 */
OpeningStory_LoadTitleScreen:
    clr.w  HIntModeTableOffset.w /* HIntMode_Disabled */
    clr.w  HIntSetupPhase.w
    jsr  PlayerAndAuxiliaryRecords_ClearAll.l
    lea.l  OpeningStory_TitleScreenResourceCommands(pc), a0
    .if GH_PERF == 0
    nop
    .endif
    jsr  ImmediateCommandInterpreter_Run.l
    lea.l  SceneMap_BackgroundScreenLayout.l, a1
    move.w  #0x0, (a1)+
    lea.l  PalettePointerTable_OpeningStory(pc), a0
    .if GH_PERF == 0
    nop
    .endif
    jsr  PaletteLoader_LoadFourLines.l
    move.w  #0x2E0, d0
    move.w  #0x200, d1
    move.w  #0x0, d2
    move.w  #0x0, d3
    jsr  SceneCamera_InitializeCoordinateQuartet.l
    jsr  SceneMap_InitializeForeground.l
    jsr  SceneMap_InitializeBackground.l
    bsr.w  SceneScrollVectors_Clear
    move.l  #LateGameEmptyObjectPlacementList, ObjectPlacementListCursor.w
    move.w  #ObjectSelector_ScriptedPlayerDisplayA, Player1Record.w
    move.w  #ScriptedDisplayRole_StoryDrop, Player1Record+scriptedDisplayRole.w
    clr.w  Player1Record+recState.w
    move.w  #ObjectSelector_ScriptedPlayerDisplayB, Player2Record.w
    move.w  #ScriptedDisplayRole_StoryDrop, Player2Record+scriptedDisplayRole.w
    clr.w  Player2Record+recState.w
    move.w  #ObjectSelector_AttractDriftingShape, AttractStoryTitleShapeRecord.w
    move.w  #0x8, AttractStoryTitleShapeRecord+attractStoryObjectSelector.w
    clr.w  AttractStoryTitleShapeRecord+recState.w
    move.l  #-0x60000, d0
    move.l  d0, SceneCamera_PlaneA_VelocityY.w
    move.l  d0, MapCamera_PlaneA_VelocityY.w
    move.w  #0x100, GameStateCountdown.w
    addq.w  #0x4, GameStateSubstate.w
    clr.w  GameStateAuxiliaryState.w
    bset  #VDP_Mode2_DisplayEnabledBit, VdpRegisterCache_Mode2Value.w
    move.b  #0x80, DisplayUpdatesEnabled.w
    move.w  #StorySceneFadeInStep, PaletteTransitionStep.w
    move.w  #PaletteTransition_FullyFadedLevel, PaletteTransitionLevel.w
    move.b  #Sound_FadeOut, d0
    jsr  SoundCommandQueue_Enqueue.l
/*
 * @trash D0
 * @effect Fade-complete advances before Start. Countdown zero queues $F6 and
 *         starts black fade $100. While aux=0, signed map A Y <=$E0 stops both
 *         Y vectors, clamps INTEGER words only, aux+=4, shake X=$10 and sound $D1.
 * @note Fractions survive; already-nonzero aux skips camera work; active fade
 *       still checks camera. Controller/countdown are outer-scheduler fields.
 */
OpeningStory_RunTitleScreen:
    tst.w  PaletteTransitionStep.w
    bne.ps  OpeningStory_TitleScreen_UpdateCamera
    tst.w  PaletteTransitionLevel.w
    beq.ps  OpeningStory_TitleScreen_CheckExit
    addq.w  #0x4, GameStateSubstate.w
    rts
OpeningStory_TitleScreen_CheckExit:
    move.b  Controller1_Pressed.w, d0
    or.b  Controller2_Pressed.w, d0
    btst  #PadButton_StartBit, d0
    bne.ps  AttractDemo_ExitOnInput
    move.w  GameStateCountdown.w, d0
    bne.ps  OpeningStory_TitleScreen_UpdateCamera
    move.b  #Sound_FadeOut, d0
    jsr  SoundCommandQueue_Enqueue.l
    move.w  #StorySceneFadeOutStep, PaletteTransitionStep.w
    clr.w  PaletteTransitionLevel.w
OpeningStory_TitleScreen_UpdateCamera:
    move.w  GameStateAuxiliaryState.w, d0
    bne.ps  OpeningStory_TitleScreen_Return
    cmpi.w  #0xE0, MapCamera_PlaneA_Y.w
    ble.ps  OpeningStory_TitleScreen_StopCamera
    rts
OpeningStory_TitleScreen_StopCamera:
    addq.w  #0x4, GameStateAuxiliaryState.w
    clr.l  SceneCamera_PlaneA_VelocityY.w
    clr.l  MapCamera_PlaneA_VelocityY.w
    move.w  #0xE0, SceneCamera_PlaneA_Y.w
    move.w  #0xE0, MapCamera_PlaneA_Y.w
    move.w  #0x10, ScreenShakeXCountdown.w
    move.b  #0xD1, d0
    jsr  SoundCommandQueue_Enqueue.l
OpeningStory_TitleScreen_Return:
    rts
/*
 * Arm the post-scene hold and poll Start in this same call. Countdown is
 * decremented by the outer frame scheduler, not by either hold handler.
 * @trash D0
 * @effect Countdown=$40; advances substate and may take the title exit below.
 * @note Upper SR unchanged; X from substate ADDQ; normal hold leaves NZVC=$0.
 */
AttractDemo_BeginExitDelay:
    move.w  #0x40, GameStateCountdown.w
    addq.w  #0x4, GameStateSubstate.w
/*
 * @trash D0
 * @effect Start exits to title; otherwise zero countdown advances substate.
 * @note Nonterminal hold leaves D0.w=countdown; upper D0 retained. Upper SR
 *       unchanged; X from substate ADDQ only on timeout, preserved otherwise.
 */
AttractDemo_WaitForExitOrTimeout:
    move.b  Controller1_Pressed.w, d0
    or.b  Controller2_Pressed.w, d0
    btst  #PadButton_StartBit, d0
    bne.ps  AttractDemo_ExitOnInput
    move.w  GameStateCountdown.w, d0
    bne.ps  AttractDemo_WaitBeforeExitReturn
    addq.w  #0x4, GameStateSubstate.w
AttractDemo_WaitBeforeExitReturn:
    rts
/*
 * Cancel on a newly pressed Start from either pad. Do not clear scene records:
 * the next title loader owns reset. A full sound queue can drop command $F6.
 * @trash D0
 * @effect Fade color zero; sound queue; display off; TitleMenu with substate 0.
 * @note D0.b=$F6 or zero; upper D0 retained. NZVC=$4, X and upper SR preserved.
 */
AttractDemo_ExitOnInput:
    clr.w  PaletteFadeColor.w
    move.b  #Sound_FadeOut, d0
    jsr  SoundCommandQueue_Enqueue.l
    bclr  #VDP_Mode2_DisplayEnabledBit, VdpRegisterCache_Mode2Value.w
    clr.b  DisplayUpdatesEnabled.w
    move.w  #GameState_TitleMenu, GameStateTableOffset.w
    clr.w  GameStateSubstate.w
    rts
/*
 * Natural demo completion uses the title alias; no cancellation sound/color.
 * @preserve D0-D7 A0-A6
 * @effect Display off; TitleMenuAlias with substate 0; records remain allocated.
 * @note NZVC=$4; X and upper SR preserved.
 */
AttractDemo_CompleteCycle:
    bclr  #VDP_Mode2_DisplayEnabledBit, VdpRegisterCache_Mode2Value.w
    clr.b  DisplayUpdatesEnabled.w
    move.w  #GameState_TitleMenuAlias, GameStateTableOffset.w
    clr.w  GameStateSubstate.w
    rts
/*
 * Story completion starts the next gameplay demonstration, not the title.
 * @preserve D0-D7 A0-A6
 * @effect Display off; AttractLoad with substate 0; loader owns the next reset.
 * @note NZVC=$4; X and upper SR preserved.
 */
OpeningStory_Finish:
    bclr  #VDP_Mode2_DisplayEnabledBit, VdpRegisterCache_Mode2Value.w
    clr.b  DisplayUpdatesEnabled.w
    move.w  #GameState_AttractLoad, GameStateTableOffset.w
    clr.w  GameStateSubstate.w
    rts
/*
 * Stop both scene and map camera vectors without moving either coordinate
 * quartet. Returning to whole-plane scroll also releases scene-owned bands.
 * @preserve D0-D7 A0-A6
 * @effect Eight velocity longs and scroll-mode/Plane-A/Plane-B flag bytes zero.
 * @note No port/queue writes; NZVC=$4, X and upper SR preserved.
 */
SceneScrollVectors_Clear:
    clr.l  SceneCamera_PlaneA_VelocityX.w
    clr.l  MapCamera_PlaneA_VelocityX.w
    clr.l  SceneCamera_PlaneA_VelocityY.w
    clr.l  MapCamera_PlaneA_VelocityY.w
    clr.l  SceneCamera_PlaneB_VelocityX.w
    clr.l  MapCamera_PlaneB_VelocityX.w
    clr.l  SceneCamera_PlaneB_VelocityY.w
    clr.l  MapCamera_PlaneB_VelocityY.w
    clr.b  VdpRegisterCache_ScrollModeValue.w
    clr.b  PlaneA_ScrollControlFlags.w
    clr.b  PlaneB_ScrollControlFlags.w
    rts
/*
 * Install an attract caption; this does not advance the scene substate.
 * The text handler owns request consumption, delay, glyphs and end-of-script.
 * @input D0.w text-script request (including the signed $FFFF reset request)
 * @output A0 AttractStoryTextRecord
 * @trash A0
 * @effect Fixed text record: setup phase, tile $8200, position $120/$144,
 *         delay threshold 4, glyph sound $AD, no input polling; clears low VRAM.
 * @note D0-D7/A1-A6 preserved. NZVC=$4, X and upper SR preserved.
 */
AttractDemo_InitializeTextRecord:
    lea.l  AttractStoryTextRecord.w, a0
    move.w  d0, TextScriptRecord_ScriptRequest(a0)
    move.w  #ObjectSelector_TextScriptRecord, recType(a0)
    clr.w  TextScriptRecord_LifecyclePhase(a0)
    move.w  #0x200|VDP_TilePriority, recTileAttributes(a0)
    move.w  #0x4, TextScriptRecord_DelaySkipThreshold(a0)
    move.w  #0x120, recScreenX(a0)
    move.w  #0x144, recScreenY(a0)
    move.b  #TextScript_GlyphNotificationSound, TextScriptRecord_GlyphNotificationCommand(a0)
    clr.b  TextScriptRecord_InputPollingFlagsByte(a0)
    bra.ps  SceneText_ClearLowVram
/*
 * Install the forest/professor caption using the resident $016D tile base.
 * @input D0.w text-script request
 * @output A0 AttractStoryTextRecord
 * @trash A0
 * @effect Same record/low-VRAM lifecycle as attract captions, attributes $816D.
 * @note D0-D7/A1-A6 preserved. NZVC=$4, X and upper SR preserved.
 */
OpeningStory_InitializeTextRecord:
    lea.l  AttractStoryTextRecord.w, a0
    move.w  d0, TextScriptRecord_ScriptRequest(a0)
    move.w  #ObjectSelector_TextScriptRecord, recType(a0)
    clr.w  TextScriptRecord_LifecyclePhase(a0)
    move.w  #0x16D|VDP_TilePriority, recTileAttributes(a0)
    move.w  #0x4, TextScriptRecord_DelaySkipThreshold(a0)
    move.w  #0x120, recScreenX(a0)
    move.w  #0x144, recScreenY(a0)
    move.b  #TextScript_GlyphNotificationSound, TextScriptRecord_GlyphNotificationCommand(a0)
    clr.b  TextScriptRecord_InputPollingFlagsByte(a0)
    bra.ps  SceneText_ClearLowVram
/*
 * Creator captions select dynamic glyph tile $0480. Original fallthrough into
 * the shared clear is retained. Existing active selector/cursor/delay fields
 * remain for the text handler's own request/reset path.
 * @input D0.w text-script request
 * @output A0 AttractStoryTextRecord
 * @trash A0
 * @effect Same caption setup with tile attributes $8480, then low-VRAM clear.
 * @note D0-D7/A1-A6 preserved. NZVC=$4, X and upper SR preserved.
 */
OpeningStory_CreatorScene_InitializeTextScriptRecord:
    lea.l  AttractStoryTextRecord.w, a0
    move.w  d0, TextScriptRecord_ScriptRequest(a0)
    move.w  #ObjectSelector_TextScriptRecord, recType(a0)
    clr.w  TextScriptRecord_LifecyclePhase(a0)
    move.w  #0x480|VDP_TilePriority, recTileAttributes(a0)
    move.w  #0x4, TextScriptRecord_DelaySkipThreshold(a0)
    move.w  #0x120, recScreenX(a0)
    move.w  #0x144, recScreenY(a0)
    move.b  #TextScript_GlyphNotificationSound, TextScriptRecord_GlyphNotificationCommand(a0)
    clr.b  TextScriptRecord_InputPollingFlagsByte(a0)
/*
 * Clear eight 128-byte VRAM spans at byte addresses $0480..$0800: the union is
 * $0480..$087F, NOT tile indices $0480..$04BF. Constructors/ending call this
 * shared clear, but it does not clear the dynamic $9000 font destination.
 * The visual purpose of this low-VRAM span is not established by its callers.
 * @preserve D0-D7 A0-A6
 * @effect 512 zero VDP data words; eight auto-increment=2/address commands.
 * @note Full SR/CCR and SP restored. Interrupts masked per span, restored
 *       between spans; caller must not allow an interrupt to steal the VDP port.
 */
SceneText_ClearLowVram:
    movem.l  d0-d1/a0, -(a7)
    move.w  sr, -(a7)
    move.w  #0x2700, sr
    lea.l  VDP_Data.l, a0
    move.w  #VDP_AutoIncrement_2, VDP_Control.l
    move.l  #VDP_Command_WriteVRAM(0x0480), VDP_Control.l
    move.w  #0x3F, d0
    move.w  #0x0, d1
SceneText_ClearLowVram0480Loop:
    move.w  d1, (a0)
    dbra  d0, SceneText_ClearLowVram0480Loop
    move.w  (a7)+, sr
    move.w  sr, -(a7)
    move.w  #0x2700, sr
    lea.l  VDP_Data.l, a0
    move.w  #VDP_AutoIncrement_2, VDP_Control.l
    move.l  #VDP_Command_WriteVRAM(0x0500), VDP_Control.l
    move.w  #0x3F, d0
    move.w  #0x0, d1
SceneText_ClearLowVram0500Loop:
    move.w  d1, (a0)
    dbra  d0, SceneText_ClearLowVram0500Loop
    move.w  (a7)+, sr
    move.w  sr, -(a7)
    move.w  #0x2700, sr
    lea.l  VDP_Data.l, a0
    move.w  #VDP_AutoIncrement_2, VDP_Control.l
    move.l  #VDP_Command_WriteVRAM(0x0580), VDP_Control.l
    move.w  #0x3F, d0
    move.w  #0x0, d1
SceneText_ClearLowVram0580Loop:
    move.w  d1, (a0)
    dbra  d0, SceneText_ClearLowVram0580Loop
    move.w  (a7)+, sr
    move.w  sr, -(a7)
    move.w  #0x2700, sr
    lea.l  VDP_Data.l, a0
    move.w  #VDP_AutoIncrement_2, VDP_Control.l
    move.l  #VDP_Command_WriteVRAM(0x0600), VDP_Control.l
    move.w  #0x3F, d0
    move.w  #0x0, d1
SceneText_ClearLowVram0600Loop:
    move.w  d1, (a0)
    dbra  d0, SceneText_ClearLowVram0600Loop
    move.w  (a7)+, sr
    move.w  sr, -(a7)
    move.w  #0x2700, sr
    lea.l  VDP_Data.l, a0
    move.w  #VDP_AutoIncrement_2, VDP_Control.l
    move.l  #VDP_Command_WriteVRAM(0x0680), VDP_Control.l
    move.w  #0x3F, d0
    move.w  #0x0, d1
SceneText_ClearLowVram0680Loop:
    move.w  d1, (a0)
    dbra  d0, SceneText_ClearLowVram0680Loop
    move.w  (a7)+, sr
    move.w  sr, -(a7)
    move.w  #0x2700, sr
    lea.l  VDP_Data.l, a0
    move.w  #VDP_AutoIncrement_2, VDP_Control.l
    move.l  #VDP_Command_WriteVRAM(0x0700), VDP_Control.l
    move.w  #0x3F, d0
    move.w  #0x0, d1
SceneText_ClearLowVram0700Loop:
    move.w  d1, (a0)
    dbra  d0, SceneText_ClearLowVram0700Loop
    move.w  (a7)+, sr
    move.w  sr, -(a7)
    move.w  #0x2700, sr
    lea.l  VDP_Data.l, a0
    move.w  #VDP_AutoIncrement_2, VDP_Control.l
    move.l  #VDP_Command_WriteVRAM(0x0780), VDP_Control.l
    move.w  #0x3F, d0
    move.w  #0x0, d1
SceneText_ClearLowVram0780Loop:
    move.w  d1, (a0)
    dbra  d0, SceneText_ClearLowVram0780Loop
    move.w  (a7)+, sr
    move.w  sr, -(a7)
    move.w  #0x2700, sr
    lea.l  VDP_Data.l, a0
    move.w  #VDP_AutoIncrement_2, VDP_Control.l
    move.l  #VDP_Command_WriteVRAM(0x0800), VDP_Control.l
    move.w  #0x3F, d0
    move.w  #0x0, d1
SceneText_ClearLowVram0800Loop:
    move.w  d1, (a0)
    dbra  d0, SceneText_ClearLowVram0800Loop
    move.w  (a7)+, sr
    movem.l  (a7)+, d0-d1/a0
    rts
/*
 * Append a two-piece tile-zero SAT overlay. D1 carries size/priority, not X:
 * callers use $03A0 (4x1) or $01A0 (2x1); both emit into buckets $A0 then $A4.
 * @input D0.w raw SAT Y; D1.w size/priority word; initialized renderer buckets
 * @output D1.w input+4 (word wrap); A0 AttractSceneOverlayScratch
 * @trash D0 D1 D4 A0-A4
 * @effect Authors two eight-byte rows and sentinel, then appends up to two
 *         entries subject to SAT capacity; changes bucket links/count/cursor.
 * @note Both tile attributes zero; X words 1 and 0; raw Y not normalized. No
 *       timer/palette/port/queue writes. Upper SR preserved; CCR is path-dependent.
 */
AttractDemo_AppendSceneOverlay:
    lea.l  AttractSceneOverlayScratch.w, a0
    movea.l  a0, a1
    move.w  d0, (a1)+
    move.w  d1, (a1)+
    move.w  #0x0, (a1)+
    move.w  #0x1, (a1)+
    move.w  d0, (a1)+
    addi.w  #0x4, d1
    move.w  d1, (a1)+
    move.w  #0x0, (a1)+
    move.w  #0x0, (a1)+
    move.w  #SpriteSat_End, (a1)+
    jmp  SpriteRenderer_AppendRawEntries.l
/*
 * Raise foreground-map tile priority before composing creator/professor maps.
 * @input A0 writable map words; D0.w NONZERO count of 16-word chunks
 * @output A0 input+32*count; D0.w=$FFFF; D1.w=$8000 (upper halves retained)
 * @trash D0 D1 A0
 * @effect OR priority into 16*count words; actual loaders pass $100 or $20.
 * @note Zero would process $10000 chunks, not no-op. NZVC=$8; X from the
 *       initial count-1; upper SR preserved. No port or queue writes.
 */
OpeningStory_ApplyPlaneTilePriority:
    subq.w  #0x1, d0
    move.w  #0x8000, d1
OpeningStory_ApplyPlaneTilePriorityLoop:
    or.w  d1, (a0)+
    or.w  d1, (a0)+
    or.w  d1, (a0)+
    or.w  d1, (a0)+
    or.w  d1, (a0)+
    or.w  d1, (a0)+
    or.w  d1, (a0)+
    or.w  d1, (a0)+
    or.w  d1, (a0)+
    or.w  d1, (a0)+
    or.w  d1, (a0)+
    or.w  d1, (a0)+
    or.w  d1, (a0)+
    or.w  d1, (a0)+
    or.w  d1, (a0)+
    or.w  d1, (a0)+
    dbra  d0, OpeningStory_ApplyPlaneTilePriorityLoop
    rts
