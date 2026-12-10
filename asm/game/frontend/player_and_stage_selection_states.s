/* MODULE OWNERSHIP */
/* @module player_and_stage_selection_states $01E18C $01F4DE */
/* @region m68k_code player_select_load $01E18C $01E2AC */
/* @region m68k_code player_select_setup_active_players $01E2AC $01E2D6 */
/* @region m68k_code player_select_run $01E2D6 $01E332 */
/* @region m68k_code player_select_update_chain $01E332 $01E33E */
/* @region m68k_code player_select_phase_dispatch $01E33E $01E348 */
/* @region pointer_table player_select_phase_table $01E348 $01E354 */
/* @region m68k_code player_select_wait_for_fade $01E354 $01E38A */
/* @region m68k_code player_select_choose_loadout $01E38A $01E412 */
/* @region m68k_code player_select_scroll_to_stage_select $01E412 $01E4AC */
/* @region m68k_code player_select_pending_choice_steps $01E4AC $01E4CC */
/* @region m68k_code player_select_choice_step_dispatch $01E4CC $01E4D6 */
/* @region pointer_table player_select_choice_step_table $01E4D6 $01E4E2 */
/* @region m68k_code player_select_choice_steps $01E4E2 $01E5DA */
/* @region m68k_code player_select_prompt_support $01E5DA $01E660 */
/* @region m68k_code player_select_p1_cursor_dispatch $01E660 $01E66A */
/* @region pointer_table player_select_p1_cursor_selection_phase_table $01E66A $01E676 */
/* @region m68k_code player_select_p1_cursor_selection_phases $01E676 $01E6A4 */
/* @region structured_data player_select_p1_cursor_positions $01E6A4 $01E6B0 */
/* @region m68k_code player_select_p1_cursor_idle $01E6B0 $01E6BE */
/* @region m68k_code player_select_p2_cursor_dispatch $01E6BE $01E6C8 */
/* @region pointer_table player_select_p2_cursor_selection_phase_table $01E6C8 $01E6D4 */
/* @region m68k_code player_select_p2_cursor_selection_phases $01E6D4 $01E702 */
/* @region structured_data player_select_p2_cursor_positions $01E702 $01E70E */
/* @region m68k_code player_select_p2_cursor_idle $01E70E $01E71C */
/* @region m68k_code player_select_visual_updates $01E71C $01E804 */
/* @region structured_data player_select_record_table $01E804 $01E8C4 */
/* @region m68k_code stage_select_load $01E8C4 $01EAA6 */
/* @region m68k_code stage_select_reset_records $01EAA6 $01EAE0 */
/* @region m68k_code stage_select_active_players $01EAE0 $01EB1C */
/* @region m68k_code stage_select_configure_player $01EB1C $01EB4A */
/* @region structured_data stage_select_player_parameters $01EB4A $01EB52 */
/* @region m68k_code stage_select_frame_and_dispatch $01EB52 $01EBC0 */
/* @region pointer_table stage_select_phase_table $01EBC0 $01EBD8 */
/* @region m68k_code stage_select_phases $01EBD8 $01ED3C */
/* @region pointer_table stage_select_player_highlight_table $01ED3C $01ED44 */
/* @region m68k_code stage_select_support $01ED44 $01EE80 */
/* @region structured_data game_state_player_parameter_words $01EE80 $01EE88 */
/* @region structured_data game_state_player_record_addresses $01EE88 $01EE90 */
/* @region m68k_code game_state_player_support $01EE90 $01EF3E */
/* @region structured_data selection_screen_resource_commands $01EF3E $01EFE0 */
/* @region pointer_table palette_pointer_table_player_select $01EFE0 $01EFF0 */
/* @region pointer_table palette_pointer_table_stage_select $01EFF0 $01F000 */
/* @region m68k_code smasher_challenge_briefing_frame_and_support $01F000 $01F0AC */
/* @region pointer_table smasher_challenge_briefing_phase_table $01F0AC $01F0B8 */
/* @region m68k_code smasher_challenge_briefing_phases $01F0B8 $01F130 */
/* @region pointer_table smasher_challenge_briefing_aux_table $01F130 $01F148 */
/* @region m68k_code smasher_challenge_aux_and_spaceflight_briefing_frame $01F148 $01F260 */
/* @region pointer_table spaceflight_briefing_phase_table $01F260 $01F26C */
/* @region m68k_code spaceflight_briefing_phases $01F26C $01F2D0 */
/* @region pointer_table spaceflight_briefing_presentation_phase_table $01F2D0 $01F2EC */
/* @region m68k_code spaceflight_briefing_presentation_phases $01F2EC $01F446 */
/* @region structured_data spaceflight_briefing_parameter_words $01F446 $01F456 */
/* @region m68k_code game_state_shared_final_support $01F456 $01F4D8 */
/* @region structured_data game_state_shared_final_words $01F4D8 $01F4DE */
/* @external AuxiliaryRecordPools_Update $018BE6 */
/* @external Gameplay_ApplyRecordMotion $01F6F6 */
/* @external Gameplay_FinalizeActiveRecordList $01F66E */
/* @external Gameplay_ResetActiveRecordList $01F65E */
/* @external Gameplay_UpdateAlternatingScreenOffsets $01F914 */
/* @external ImmediateCommandInterpreter_Run $0022DE */
/* @external LateGameEmptyObjectPlacementList $01B45A */
/* @external PaletteLine_PlayerAndStageSelectionStates_03 $0BBB8C */
/* @external TileBitstream_PlayerAndStageSelectionStates_01 $084AD0 */
/* @external TileBitstream_PlayerAndStageSelectionStates_02 $086726 */
/* @external JapaneseTextFontTiles $0D6A2E */
/* @external StageSelectMonitor_TileBitstream_VRAM5000 $0871D8 */
/* @external SharedPlayerCharacterTiles_P1 $0E6F78 */
/* @external SharedPlayerCharacterTiles_P2 $0E790A */
/* @external SharedPlayerSpriteTiles_VRAM6B60 $0F2FC2 */
/* @external SharedSpaceflightEntryTiles_VRAM9000 $0E7D42 */
/* @external SharedSpaceflightEntryTiles_VRAMB000 $0E8E30 */
/* @external SharedSpaceflightEntryTiles_VRAMD060 $0E9418 */
/* @external SharedSpaceflightEntryTiles_VRAMD0E0 $0E9432 */
/* @external SharedSpaceflightEntryTiles_VRAMD160 $0E944A */
/* @external SharedSpaceflightEntryTiles_VRAMD180 $0E91F0 */
/* @external SharedGlyph_OneNarrow $0D4F82 */
/* @external SharedGlyph_Two $0D5004 */
/* @external SharedGlyph_P $0D46BA */
/* @external PaletteLine_PlayerAndStageSelectionStates_01 $0BBB6C */
/* @external PaletteLine_PlayerAndStageSelectionStates_02 $0BBBAC */
/* @external Shared_PaletteLine2 $0BBEAC */
/* @external Shared_PaletteLine3 $0BBECC */
/* @external ObjectCollision_RunFrame $00B188 */
/* @external MenuCursorP1_SelectorEntry $000A3C */
/* @external MenuCursorP2_SelectorEntry $000A40 */
/* @external SelectionScreenP1Display_SelectorEntry $0009E8 */
/* @external SelectionScreenP2Display_SelectorEntry $0009EC */
/* @external StageSelectMonitor_SelectorEntry $000A48 */
/* @external RecordHandlerDispatchTable $00054C */
/* @external PaletteLoader_LoadFourLines $001BE4 */
/* @external PlayerHud_UpdatePlayers $00A82A */
/* @external PlayerSelect_InitializeActivePlayerRecords $00EE2A */
/* @external PlayerSelect_InitializeSelectionRecords $00EB58 */
/* @external PlayerSelect_PlaceActivePlayerRecords $00F070 */
/* @external PlayerSelect_SaveLoadoutChoices $00EDEE */
/* @external SceneCamera_InitializeCoordinateQuartet $008EE8 */
/* @external SceneMap_InitializeForeground $00A692 */
/* @external SceneRuntime_Reset $0029EA */
/* @external SceneScroll_IntegrateCoordinates $00A630 */
/* @external SceneScroll_UpdateAndUpload $00A2FE */
/* @external SelectionScreen_ForegroundMetatiles $0878EC */
/* @external SelectionScreen_ForegroundChunks $0881EE */
/* @external SelectionScreen_ForegroundLayout $0882D4 */
/* @external SelectionScreen_CollisionAttributes $0882E2 */
/* @external SoundCommandQueue_Enqueue $003196 */
/* @external SpriteRenderer_AppendRawEntries $00222C */
/* @external SpriteRenderer_BeginFrame $001E6E */
/* @external SpriteRenderer_BuildFrame $001C32 */
/* @external StageEntry_FinalizePlayerSetup $00A6DE */
/* @external StageEntry_PrepareTransition $002A12 */
/* @external StageProgress_ConfigurePlayerHealth $00EF94 */
/* @external TextPlane_ClearRowsEA00_ED80 $00C726 */
/* @external ObjectRecordPools_UpdateAndBuildActiveList $01ABC8 */
/* @external PlayerRecordScheduler_UpdateBothPlayers $00F0E2 */
/* @external VdpDmaQueue_Append4x4Block $001AB0 */
/* END MODULE OWNERSHIP */
/*
 * Player Select, Stage Select, and their adjacent transition game states.
 * This unit initializes the player/loadout records, runs both selection UIs,
 * builds their monitor and prompt objects, and owns the shared state-finalizer.
 * Stage-entry transition code begins at $01F4DE in asm/stages/.
 *
 * Fixed player records and selection-screen objects use the shared
 * screen-coordinate fields. Loadout choices, UI indices, prompt state, and game
 * state remain separate globals or record extensions.
 *
 * All four public frame handlers run motion/scroll integration and collision,
 * open the renderer/active list, update players and auxiliary pools, dispatch
 * local UI phases, update main objects, finalize the active list, update text
 * offset/HUD/alternating offsets, then build SAT and upload scroll work.
 * These are full scene frames, not isolated input functions. Input latches and
 * palette progress are supplied by shared services; the outer loop owns VBlank
 * DMA drains and cached-register publication. No local allocation/free API.
 */

    .section .rom.player_and_stage_selection_states,"ax",@progbits

    .global PlayerSelect_Load
    .global PlayerSelect_Run
    .global StageSelect_Load
    .global StageSelect_Run
    .global SmasherChallengeBriefing_Update
    .global SpaceflightBriefing_Update

    .extern AuxiliaryRecordPools_Update
    .extern Gameplay_ApplyRecordMotion
    .extern Gameplay_FinalizeActiveRecordList
    .extern Gameplay_ResetActiveRecordList
    .extern Gameplay_UpdateAlternatingScreenOffsets
    .extern ImmediateCommandInterpreter_Run
    .extern LateGameEmptyObjectPlacementList
    .extern PaletteLine_PlayerAndStageSelectionStates_03
    .extern TileBitstream_PlayerAndStageSelectionStates_01
    .extern TileBitstream_PlayerAndStageSelectionStates_02
    .extern JapaneseTextFontTiles
    .extern StageSelectMonitor_TileBitstream_VRAM5000
    .extern SharedPlayerCharacterTiles_P1
    .extern SharedPlayerCharacterTiles_P2
    .extern SharedPlayerSpriteTiles_VRAM6B60
    .extern SharedSpaceflightEntryTiles_VRAM9000
    .extern SharedSpaceflightEntryTiles_VRAMB000
    .extern SharedSpaceflightEntryTiles_VRAMD060
    .extern SharedSpaceflightEntryTiles_VRAMD0E0
    .extern SharedSpaceflightEntryTiles_VRAMD160
    .extern SharedSpaceflightEntryTiles_VRAMD180
    .extern SharedGlyph_OneNarrow
    .extern SharedGlyph_Two
    .extern SharedGlyph_P
    .extern PaletteLine_PlayerAndStageSelectionStates_01
    .extern PaletteLine_PlayerAndStageSelectionStates_02
    .extern Shared_PaletteLine2
    .extern Shared_PaletteLine3
    .extern ObjectCollision_RunFrame
    .extern MenuCursorP1_SelectorEntry
    .extern MenuCursorP2_SelectorEntry
    .extern SelectionScreenP1Display_SelectorEntry
    .extern SelectionScreenP2Display_SelectorEntry
    .extern StageSelectMonitor_SelectorEntry
    .extern RecordHandlerDispatchTable
    .extern PaletteLoader_LoadFourLines
    .extern PlayerHud_UpdatePlayers
    .extern PlayerSelect_InitializeActivePlayerRecords
    .extern PlayerSelect_InitializeSelectionRecords
    .extern PlayerSelect_PlaceActivePlayerRecords
    .extern PlayerSelect_SaveLoadoutChoices
    .extern SceneCamera_InitializeCoordinateQuartet
    .extern SceneMap_InitializeForeground
    .extern SceneRuntime_Reset
    .extern SceneScroll_IntegrateCoordinates
    .extern SceneScroll_UpdateAndUpload
    .extern SelectionScreen_ForegroundMetatiles
    .extern SelectionScreen_ForegroundChunks
    .extern SelectionScreen_ForegroundLayout
    .extern SelectionScreen_CollisionAttributes
    .extern SoundCommandQueue_Enqueue
    .extern SpriteRenderer_AppendRawEntries
    .extern SpriteRenderer_BeginFrame
    .extern SpriteRenderer_BuildFrame
    .extern StageEntry_FinalizePlayerSetup
    .extern StageEntry_PrepareTransition
    .extern StageProgress_ConfigurePlayerHealth
    .extern TextPlane_ClearRowsEA00_ED80
    .extern ObjectRecordPools_UpdateAndBuildActiveList
    .extern PlayerRecordScheduler_UpdateBothPlayers
    .extern VdpDmaQueue_Append4x4Block

/*
 * Player Select initialization and primary phase machine.
 * The interval contains Player Select initialization, its frame handler, and
 * the complete three-entry primary phase machine selected through GameStateSubstate.
 */
    .include "../../gnu/hardware/input.inc"
#include "../../gnu/hardware/vdp.inc"
    .include "../../gnu/game_ram.inc"
    .include "../../gnu/game/frontend.inc"
    .include "../../gnu/game/selection_object_fields.inc"
    .include "../../gnu/objects/record_fields.inc"
    .include "../../gnu/objects/render_fields.inc"
    .include "../../gnu/objects/selectors.inc"
    .include "../../gnu/game/text_script_fields.inc"
    .include "../../gnu/game/player_fields.inc"
    .include "../../gnu/sprite_formats.inc"
    .include "../../gnu/command_format.inc"
    .include "../../gnu/game/hud.inc"
    .include "../../gnu/sound/sound_control.inc"

    .equ FrontEndText_CancelRequest, 0xFFFF
    .equ StageMask_AncientRuinsBit, 0
    .equ StageMask_MineBit, 1
    .equ StageMask_BattleshipBit, 2
    .equ StageMask_DicePalaceBit, 3
    .equ TextScript_InputPollEnable, 0x80

    .equ TextSelector_AncientRuinsMissionBriefing, 0x0018
    .equ TextSelector_AncientRuinsStageDescription, 0x0050
    .equ TextSelector_ShotVariantPrompt, 0x0008
    .equ TextSelector_WeaponPrompt, 0x000C
    .equ TextSelector_CombinedLoadoutPrompt, 0x0010
    .equ TextSelector_StagePrompt, 0x0014
    .equ TextSelector_FreeShotDescription, 0x0038
    .equ TextSelector_WeaponDescriptionBase, 0x003C
    .equ TextSelector_ShipControls, 0x0028
    .equ TextSelector_SatelliteControls, 0x002C
    .equ TextSelector_AlternateArrangementPrompt, 0x0030
    .equ TextSelector_ArrangementPrompt, 0x0034
    .equ TextSelector_RescuePlea, 0x0060
    .equ TextSelector_YellowKidnapping, 0x0064
    .equ TextSelector_SmasherChallenge, 0x0068
    .equ TextSelector_SaveYellowAppeal, 0x0070
    /* Highlight bank: two shot words followed by four weapon words. */
    .equ ChoicePalette_WeaponHighlightsOffset, 0x0004
    .equ PlayerSelect_StageScrollHandoffX, 0x03400000
    .equ StageSelect_ScrollTargetX, 0x04800000
    .equ PlayerSelect_HiddenSpriteXThreshold, 0x0060
    .equ PlayerSelect_ChoiceSpriteCount, 24
    .equ SelectionRawSatScratch, SceneFrameScratchA100 /* Reused after submission. */
    .equ StageSelect_CompletedMarkLeftMetatile, SceneMap_ForegroundMetatileDefinitions+0x10E0
    .equ StageSelect_CompletedMarkRightMetatile, SceneMap_ForegroundMetatileDefinitions+0x1100

/*
 * Reset the scene, upload the shared selection resources and initialize the
 * selected player mode with Free/Fixed Shot and Force defaults. Start the
 * incoming fade and publish Player Select's WaitForFade phase.
 * @input Supervisor/VDP services; PlayerModeSelectionOffset $00/$04/$08
 * @input Shared text font already installed by the title route at VRAM $F680
 * @trash D0-D7 A0-A6
 * @effect Resets route/player blocks, maps, pools, SAT, camera and DMA cursors;
 *         decodes SelectionScreen_ResourceCommands to RAM/VDP, loads palettes,
 *         installs display/text/cursor records and HUD, enables display and
 *         schedules the incoming fade/music. Controller sampling has Z80 waits.
 * @note SP balanced; reset forces upper SR=$2300, final NZVC=$4, X from shared
 *       services. Loading is not atomic; enabled H-Int owns A6. Extended choices
 *       are reset, not kept.
 */
PlayerSelect_Load:
    jsr  SceneRuntime_Reset.l
    lea.l  SelectionScreen_ResourceCommands(pc), a0
    vanilla_nop
    jsr  ImmediateCommandInterpreter_Run.l
    lea.l  PlayerSelect_PaletteLines(pc), a0
    vanilla_nop
    jsr  PaletteLoader_LoadFourLines.l
    bsr.w  GameState_InitializeSharedPaletteTail
    move.w  #PlayerShotVariant_Free, SavedPlayer1ShotVariant.w
    move.w  #PlayerShotVariant_Fixed, SavedPlayer2ShotVariant.w
    move.w  #PlayerWeapon_Force, SavedPlayer1Weapon.w
    move.w  #PlayerWeapon_Force, SavedPlayer2Weapon.w
    jsr  PlayerSelect_InitializeSelectionRecords
    move.w  #PlayerRecordTypeSet_Standard, PlayerRecordTypeTableOffset.w
    jsr  PlayerSelect_InitializeActivePlayerRecords
    jsr  StageProgress_ConfigurePlayerHealth
    move.w  #0x0, d0
    move.w  #0x0, d1
    move.w  #0x70, d2
    jsr  PlayerSelect_PlaceActivePlayerRecords
    move.w  #0x200, d0
    move.w  #0x100, d1
    move.w  #0x0, d2
    move.w  #0x0, d3
    jsr  SceneCamera_InitializeCoordinateQuartet.l
    jsr  SceneMap_InitializeForeground.l
    clr.w  TextLineVerticalOffset.w
    move.w  #0x180, PlayerLowerFallBoundaryY.w
    move.w  #0x8F, PlayerBoundaryLeftX.w
    move.w  #0x1B0, PlayerBoundaryRightX.w
    move.w  #0x40, PlayerBoundaryTopY.w
    move.w  #0x1C0, PlayerBoundaryBottomY.w
    move.l  #0x70000, PlayerVelocityClampX.w
    move.l  #0x70000, PlayerVelocityClampY.w
    move.l  #LateGameEmptyObjectPlacementList, ObjectPlacementListCursor.w
/*
 * Install the left/right character figures shared with Stage Select.
 */
    move.w  #ObjectSelector_SelectionP1Display, FrontEndP1DisplayRecord.w
    clr.w  FrontEndP1DisplayState.w
    move.w  #SelectionP1Mode_Default, FrontEndP1DisplayRequestedMode.w
    move.w  #ObjectSelector_SelectionP2Display, FrontEndP2DisplayRecord.w
    clr.w  FrontEndP2DisplayState.w
    move.w  #SelectionP2Mode_Blink, FrontEndP2DisplayRequestedMode.w
    lea.l  FrontEndTextRecord.w, a0
    bsr.w  GameState_InitializeSelectionTextScriptRecord
    bsr.opt  PlayerSelect_SetupActivePlayers
    jsr  StageEntry_FinalizePlayerSetup.l
    bset  #VDP_Mode2_DisplayEnabledBit, VdpRegisterCache_Mode2Value.w
    move.b  #0x80, DisplayUpdatesEnabled.w
    move.w  #0xFE00, PaletteTransitionStep.w
    move.w  #PaletteTransition_FullyFadedLevel, PaletteTransitionLevel.w
    move.b  #Song_Select, DeferredSoundCommand.w
    move.w  #0x12, DeferredSoundDelay.w
    clr.w  StageSelectionOffset.w
    move.w  #GameState_PlayerSelect, GameStateTableOffset.w
    clr.w  GameStateSubstate.w
    rts

/*
 * Install the animated selection cursor for each active player. Runtime traces
 * tie their coordinates to the Free/Fixed and four-weapon choices.
 */
PlayerSelect_SetupActivePlayers:
    btst  #ActivePlayer1Bit, ActivePlayerMask.w
    beq.opt  PlayerSelect_CheckPlayer1
    move.w  #ObjectSelector_MenuCursorP1, FrontEndP1CursorRecord.w
    clr.w  FrontEndP1CursorState.w
PlayerSelect_CheckPlayer1:
    btst  #ActivePlayer2Bit, ActivePlayerMask.w
    beq.opt  PlayerSelect_SetupDone
    move.w  #ObjectSelector_MenuCursorP2, FrontEndP2CursorRecord.w
    clr.w  FrontEndP2CursorState.w
PlayerSelect_SetupDone:
    rts

/*
 * Run a complete Player Select frame, including per-player choice/cursor
 * dispatch, choice SAT/palette updates and the scroll handoff to Stage Select.
 * @input Loaded selection scene; primary phase $00/$04/$08; active choices
 *        $00/$04/$08, shot $00/$04 and weapon $00/$04/$08/$0C/$10
 * @trash D0-D7 A0-A6
 * @effect Shared frame pipeline above, choice/text/display requests, saved
 *         loadouts, scratch SAT/highlight palettes, sound/DMA queues and VDP
 *         scroll/text writes; scroll completion publishes Stage Select phase $04.
 * @note SP balanced. Shared services retain their own SR contracts; final
 *       NZVC/X are from the wrapping WORD increment of SceneFrameCounter.
 */
PlayerSelect_Run:
    jsr  Gameplay_ApplyRecordMotion.l
    jsr  SceneScroll_IntegrateCoordinates.l
    jsr  ObjectCollision_RunFrame.l
    jsr  SpriteRenderer_BeginFrame.l
    jsr  Gameplay_ResetActiveRecordList.l
    jsr  PlayerRecordScheduler_UpdateBothPlayers.l
    jsr  AuxiliaryRecordPools_Update.l
    bsr.opt  PlayerSelect_RunLocalUpdates
    jsr  ObjectRecordPools_UpdateAndBuildActiveList.l
    jsr  Gameplay_FinalizeActiveRecordList.l
    bsr.w  GameState_UpdateTextPlaneVerticalOffset
    jsr  PlayerHud_UpdatePlayers.l
    jsr  Gameplay_UpdateAlternatingScreenOffsets.l
    jsr  SpriteRenderer_BuildFrame.l
    jsr  SceneScroll_UpdateAndUpload.l
    addq.w  #0x1, SceneFrameCounter.w
    rts

/*
 * The last branch is a tail transfer, so the callee at $01E71C returns directly
 * to the slot-8 frame handler.
 */
PlayerSelect_RunLocalUpdates:
    bsr.opt  PlayerSelect_DispatchPhase
    bsr.w  PlayerSelect_AppendChoiceSpritesForPlayers
    bra.w  PlayerSelect_UpdateChoiceVisuals

PlayerSelect_DispatchPhase:
    move.w  GameStateSubstate.w, d0
    movea.l  PlayerSelect_PhaseTable(pc, d0.w), a0
    jmp  (a0)

/*
 * GameStateSubstate is a byte offset into this three-entry longword table.
 */
PlayerSelect_PhaseTable:
    .4byte  PlayerSelect_WaitForFade
    .4byte  PlayerSelect_ChooseLoadout
    .4byte  PlayerSelect_ScrollToStageSelect

/*
 * Wait for the palette step to finish, advance to phase $0004, then mark the
 * active player records for the next phase.
 */
PlayerSelect_WaitForFade:
    tst.w  PaletteTransitionStep.w
    beq.opt  PlayerSelect_WaitForFade_Advance
    rts
PlayerSelect_WaitForFade_Advance:
    move.w  #PlayerSelectPhase_ChooseLoadout, GameStateSubstate.w
    clr.w  FrontEndTextPromptGate.w
/*
 * Shared entry used by Stage Select after it prepares the same active-player state.
 */
PlayerSelect_MarkActivePlayers:
    btst  #ActivePlayer1Bit, ActivePlayerMask.w
    beq.opt  PlayerSelect_WaitForFade_CheckPlayer1
    move.w  #PlayerChoiceStep_ChooseShotVariant, Player1SelectionStep.w
PlayerSelect_WaitForFade_CheckPlayer1:
    btst  #ActivePlayer2Bit, ActivePlayerMask.w
    beq.opt  PlayerSelect_WaitForFade_Done
    move.w  #PlayerChoiceStep_ChooseShotVariant, Player2SelectionStep.w
PlayerSelect_WaitForFade_Done:
    rts

/*
 * Update each active player through the nested local dispatchers. When their
 * combined choice-step value reaches zero, advance to phase $0008 and fall through into
 * the final phase in the same frame.
 */
PlayerSelect_ChooseLoadout:
    bsr.w  PlayerSelect_CollectPendingChoiceSteps
    tst.w  d0
    beq.opt  PlayerSelect_ChooseLoadout_Advance
    btst  #ActivePlayer1Bit, ActivePlayerMask.w
    beq.opt  PlayerSelect_ChooseLoadout_CheckPlayer1
    lea.l  Player1Record.w, a5
    lea.l  FrontEndP1CursorRecord.w, a4
    bsr.w  PlayerSelect_DispatchChoiceStep
    bsr.w  PlayerSelect_DispatchP1CursorSelectionPhase
PlayerSelect_ChooseLoadout_CheckPlayer1:
    btst  #ActivePlayer2Bit, ActivePlayerMask.w
    beq.opt  PlayerSelect_ChooseLoadout_Done
    lea.l  Player2Record.w, a5
    lea.l  FrontEndP2CursorRecord.w, a4
    bsr.w  PlayerSelect_DispatchChoiceStep
    bra.w  PlayerSelect_DispatchP2CursorSelectionPhase
PlayerSelect_ChooseLoadout_Done:
    rts
PlayerSelect_ChooseLoadout_Advance:
    addq.w  #0x4, GameStateSubstate.w
    jsr  PlayerSelect_SaveLoadoutChoices
    jsr  TextPlane_ClearRowsEA00_ED80.l
    move.w  #FrontEndText_CancelRequest, FrontEndTextRequest.w
    move.w  #SelectionP1Mode_Default, FrontEndP1DisplayRequestedMode.w
    move.w  #SelectionP2Mode_Blink, FrontEndP2DisplayRequestedMode.w
    move.l  #0x100000, SceneCamera_PlaneA_VelocityX.w
    move.l  #0x100000, MapCamera_PlaneA_VelocityX.w
    move.b  #PlaneScroll_ManualHorizontal, PlaneA_ScrollControlFlags.w
    move.b  #VDP_HScroll_PerTile+VDP_VScroll_WholePlane, VdpRegisterCache_ScrollModeValue.w
    move.b  #0xD4, d0
    jsr  SoundCommandQueue_Enqueue.l

/*
 * Phase ChooseLoadout falls through here on the first scrolling frame. Hand
 * off at X=$340 to Stage Select's layout phase, without rerunning its loader.
 * Write Plane A's first 18 tile rows as -camera X and next ten as -$200.
 * Preserve Plane B and all other scroll rows; later frames keep scrolling to $480.
 */
PlayerSelect_ScrollToStageSelect:
    cmpi.l  #PlayerSelect_StageScrollHandoffX, SceneCamera_PlaneA_X.w
    blt.opt  PlayerSelect_ScrollToStageSelect_Fill
    move.w  #GameState_StageSelect, GameStateTableOffset.w
    clr.w  GameStateSubstate.w
    move.w  #StageSelectPhase_InitializeLayout, GameStateSubstate.w
PlayerSelect_ScrollToStageSelect_Fill:
    move.w  SceneCamera_PlaneA_X.w, d0
    neg.w  d0
    move.w  #0x200, d1
    neg.w  d1
    move.w  d0, (SelectionPlaneAHScrollRows+0x000).w
    move.w  d0, (SelectionPlaneAHScrollRows+0x020).w
    move.w  d0, (SelectionPlaneAHScrollRows+0x040).w
    move.w  d0, (SelectionPlaneAHScrollRows+0x060).w
    move.w  d0, (SelectionPlaneAHScrollRows+0x080).w
    move.w  d0, (SelectionPlaneAHScrollRows+0x0A0).w
    move.w  d0, (SelectionPlaneAHScrollRows+0x0C0).w
    move.w  d0, (SelectionPlaneAHScrollRows+0x0E0).w
    move.w  d0, (SelectionPlaneAHScrollRows+0x100).w
    move.w  d0, (SelectionPlaneAHScrollRows+0x120).w
    move.w  d0, (SelectionPlaneAHScrollRows+0x140).w
    move.w  d0, (SelectionPlaneAHScrollRows+0x160).w
    move.w  d0, (SelectionPlaneAHScrollRows+0x180).w
    move.w  d0, (SelectionPlaneAHScrollRows+0x1A0).w
    move.w  d0, (SelectionPlaneAHScrollRows+0x1C0).w
    move.w  d0, (SelectionPlaneAHScrollRows+0x1E0).w
    move.w  d0, (SelectionPlaneAHScrollRows+0x200).w
    move.w  d0, (SelectionPlaneAHScrollRows+0x220).w
    move.w  d1, (SelectionPlaneAHScrollRows+0x240).w
    move.w  d1, (SelectionPlaneAHScrollRows+0x260).w
    move.w  d1, (SelectionPlaneAHScrollRows+0x280).w
    move.w  d1, (SelectionPlaneAHScrollRows+0x2A0).w
    move.w  d1, (SelectionPlaneAHScrollRows+0x2C0).w
    move.w  d1, (SelectionPlaneAHScrollRows+0x2E0).w
    move.w  d1, (SelectionPlaneAHScrollRows+0x300).w
    move.w  d1, (SelectionPlaneAHScrollRows+0x320).w
    move.w  d1, (SelectionPlaneAHScrollRows+0x340).w
    move.w  d1, (SelectionPlaneAHScrollRows+0x360).w
    rts

/*
 * Player Select per-player choice updates and display-record construction.
 * This is the local player-update half of Player Select. It contains three
 * nested three-entry dispatch tables, their handlers, shared update routines,
 * and the 24 fixed records consumed by the final builder.
 */

/*
 * OR together each active player's choice-step field $C8. Zero means that both
 * players have accepted their shot variant and weapon.
 */
PlayerSelect_CollectPendingChoiceSteps:
    clr.w  d0
    btst  #ActivePlayer1Bit, ActivePlayerMask.w
    beq.opt  PlayerSelect_CheckP2ChoiceStep
    or.w  Player1SelectionStep.w, d0
PlayerSelect_CheckP2ChoiceStep:
    btst  #ActivePlayer2Bit, ActivePlayerMask.w
    beq.opt  PlayerSelect_PendingChoiceStepsDone
    or.w  Player2SelectionStep.w, d0
PlayerSelect_PendingChoiceStepsDone:
    rts

/*
 * A5 points at the active player's record. Field $C8 is a byte offset into the
 * longword table below.
 */
PlayerSelect_DispatchChoiceStep:
    move.w  playerSelectionStep(a5), d0
    movea.l  PlayerSelect_ChoiceStepTable(pc, d0.w), a0
    jmp  (a0)

PlayerSelect_ChoiceStepTable:
    .4byte  PlayerSelect_ChoiceStepDone
    .4byte  PlayerSelect_ChooseShotVariant
    .4byte  PlayerSelect_ChooseWeapon

/*
 * Toggle Free/Fixed Shot before accepting the weapon step. Either horizontal
 * bit toggles once, including simultaneous Left+Right; B does not accept.
 * @input A5 active player record, playerShotVariant $00/$04; prompt gate valid
 * @trash D0-D2
 * @preserve D3-D7 A0-A6
 * @effect Player choice/HUD fields, shared text/display requests and sound queue;
 *         prompt/selection changes directly clear the eight text-plane rows.
 * @note No frame-input polling here. Upper SR retained, CCR/X path-dependent.
 */
PlayerSelect_ChooseShotVariant:
    bsr.w  PlayerSelect_ShowShotVariantPrompt
    move.b  playerPressedInput(a5), d1
    move.b  d1, d2
    andi.b  #PadButton_HorizontalMask, d2
    beq.opt  PlayerSelect_ChooseShotVariant_CheckAccept
    eori.w  #PlayerShotVariant_ToggleMask, playerShotVariant(a5)
    bset  #HudRefresh_PortraitBit, playerHudUpdateFlags(a5)
    clr.w  playerHudPortraitCacheState(a5)
    move.b  #Sfx_MenuCursor, d0
    jsr  SoundCommandQueue_Enqueue.l
    jsr  TextPlane_ClearRowsEA00_ED80.l
    move.w  #SelectionP1Mode_Default, FrontEndP1DisplayRequestedMode.w
    move.w  #SelectionP2Mode_TextActivation, FrontEndP2DisplayRequestedMode.w
    move.w  playerShotVariant(a5), d2
    addi.w  #TextSelector_FreeShotDescription, d2
    move.w  d2, FrontEndTextRequest.w
PlayerSelect_ChooseShotVariant_CheckAccept:
    andi.b  #PadButton_CAndAStartMask, d1
    beq.w  PlayerSelect_ChoiceStepDone
    move.w  #PlayerChoiceStep_ChooseWeapon, playerSelectionStep(a5)
    cmpi.b  #ActivePlayerBothMask, ActivePlayerMask.w
    beq.opt  PlayerSelect_ChooseShotVariant_PlayAcceptSound
    clr.w  FrontEndTextPromptGate.w
PlayerSelect_ChooseShotVariant_PlayAcceptSound:
    move.b  #Sfx_MenuAccept, d0
    jmp  SoundCommandQueue_Enqueue.l

/*
 * Cycle Force/Lightning/Chaser/Flame, then accept the changed weapon in the same
 * call when A/C/Start is also pressed. Right wins simultaneous Left+Right.
 * @input A5 active player record, weapon $04/$08/$0C/$10; valid active mask
 * @trash D0-D2
 * @preserve D3-D7 A0-A6
 * @effect Player choice, shared text/display requests and sound queue; direct
 *         eight-row text-plane clears. Final player's accept emits no sound.
 * @note Upper SR retained, CCR/X path-dependent. Choice indices unchecked.
 */
PlayerSelect_ChooseWeapon:
    bsr.w  PlayerSelect_ShowWeaponPrompt
    move.b  playerPressedInput(a5), d1
    move.w  playerPrimaryWeapon(a5), d0
    move.b  d1, d2
    andi.b  #PadButton_HorizontalMask, d2
    beq.opt  PlayerSelect_ChooseWeapon_CheckAccept
    btst  #PadButton_RightBit, d1
    beq.opt  PlayerSelect_ChooseWeapon_Decrement
    addq.w  #0x4, d0
    cmpi.w  #PlayerWeapon_Flame, d0
    ble.opt  PlayerSelect_ChooseWeapon_Store
    move.w  #PlayerWeapon_Force, d0
    bra.opt  PlayerSelect_ChooseWeapon_Store
PlayerSelect_ChooseWeapon_Decrement:
    subq.w  #0x4, d0
    bne.opt  PlayerSelect_ChooseWeapon_Store
    move.w  #PlayerWeapon_Flame, d0
PlayerSelect_ChooseWeapon_Store:
    move.w  d0, playerPrimaryWeapon(a5)
    move.b  #Sfx_MenuCursor, d0
    jsr  SoundCommandQueue_Enqueue.l
    jsr  TextPlane_ClearRowsEA00_ED80.l
    move.w  #SelectionP1Mode_Default, FrontEndP1DisplayRequestedMode.w
    move.w  #SelectionP2Mode_TextActivation, FrontEndP2DisplayRequestedMode.w
    move.w  playerPrimaryWeapon(a5), d2
    addi.w  #TextSelector_WeaponDescriptionBase, d2
    move.w  d2, FrontEndTextRequest.w
PlayerSelect_ChooseWeapon_CheckAccept:
    andi.b  #PadButton_CAndAStartMask, d1
    beq.opt  PlayerSelect_ChoiceStepDone
    clr.w  playerSelectionStep(a5)
    bsr.w  PlayerSelect_CollectPendingChoiceSteps
    tst.w  d0
    beq.opt  PlayerSelect_ChoiceStepDone
    move.b  #Sfx_MenuAccept, d0
    jmp  SoundCommandQueue_Enqueue.l

PlayerSelect_ChoiceStepDone:
    rts

/*
 * Prompts share the text record's advance-wait gate. With both players active,
 * either choice step selects the combined prompt; individual descriptions
 * replace it when a player changes the selected shot or weapon.
 */
PlayerSelect_ShowShotVariantPrompt:
    move.w  FrontEndTextPromptGate.w, d0
    bne.opt  PlayerSelect_ShowShotVariantPrompt_Done
    cmpi.b  #ActivePlayerBothMask, ActivePlayerMask.w
    beq.opt  PlayerSelect_ShowCombinedChoicePrompt
    jsr  TextPlane_ClearRowsEA00_ED80.l
    move.w  #SelectionP1Mode_TextGate, FrontEndP1DisplayRequestedMode.w
    move.w  #TextSelector_ShotVariantPrompt, FrontEndTextRequest.w
PlayerSelect_ShowShotVariantPrompt_Done:
    rts
PlayerSelect_ShowCombinedChoicePrompt:
    jsr  TextPlane_ClearRowsEA00_ED80.l
    move.w  #SelectionP1Mode_TextGate, FrontEndP1DisplayRequestedMode.w
    move.w  #TextSelector_CombinedLoadoutPrompt, FrontEndTextRequest.w
    rts

PlayerSelect_ShowWeaponPrompt:
    move.w  FrontEndTextPromptGate.w, d0
    bne.opt  PlayerSelect_ShowWeaponPrompt_Done
    cmpi.b  #ActivePlayerBothMask, ActivePlayerMask.w
    beq.s  PlayerSelect_ShowCombinedChoicePrompt
    jsr  TextPlane_ClearRowsEA00_ED80.l
    move.w  #TextSelector_WeaponPrompt, FrontEndTextRequest.w
    move.w  #SelectionP1Mode_TextGate, FrontEndP1DisplayRequestedMode.w
    move.w  #SelectionP2Mode_Blink, FrontEndP2DisplayRequestedMode.w
PlayerSelect_ShowWeaponPrompt_Done:
    rts

StageSelect_ShowPrompt:
    move.w  FrontEndTextPromptGate.w, d0
    bne.opt  StageSelect_ShowPrompt_Done
    jsr  TextPlane_ClearRowsEA00_ED80.l
    move.w  #TextSelector_StagePrompt, FrontEndTextRequest.w
    move.w  #SelectionP1Mode_TextGate, FrontEndP1DisplayRequestedMode.w
    move.w  #SelectionP2Mode_Blink, FrontEndP2DisplayRequestedMode.w
StageSelect_ShowPrompt_Done:
    rts

PlayerSelect_DispatchP1CursorSelectionPhase:
    move.w  playerSelectionStep(a5), d0
    movea.l  PlayerSelect_P1CursorSelectionPhaseTable(pc, d0.w), a0
    jmp  (a0)

PlayerSelect_P1CursorSelectionPhaseTable:
    .4byte  PlayerSelect_P1CursorIdle
    .4byte  PlayerSelect_P1ShotVariantCursor
    .4byte  PlayerSelect_P1WeaponCursor

/*
 * These cursor-selection phases map player-local indices through the six-word table below and
 * write two words into the record addressed by A4.
 */
PlayerSelect_P1ShotVariantCursor:
    move.w  playerShotVariant(a5), d0
    asr.w  #0x1, d0
    move.w  PlayerSelect_P1CursorPositionTable(pc, d0.w), recScreenX(a4)
    move.w  #0xAE, recScreenY(a4)
    rts
PlayerSelect_P1WeaponCursor:
    move.w  playerPrimaryWeapon(a5), d0
    beq.opt  PlayerSelect_P1WeaponCursor_Done
    subq.w  #0x4, d0
    asr.w  #0x1, d0
    move.w  PlayerSelect_P1CursorPositionTable+4(pc, d0.w), recScreenX(a4)
    move.w  #0xD6, recScreenY(a4)
PlayerSelect_P1WeaponCursor_Done:
    rts

PlayerSelect_P1CursorPositionTable:
    .2byte  0x00B4,0x00EC,0x00A0,0x00C0,0x00E0,0x0100

PlayerSelect_P1CursorIdle:
    move.w  #0xD0, recScreenX(a4)
    move.w  #0xFE, recScreenY(a4)
    rts

PlayerSelect_DispatchP2CursorSelectionPhase:
    move.w  playerSelectionStep(a5), d0
    movea.l  PlayerSelect_P2CursorSelectionPhaseTable(pc, d0.w), a0
    jmp  (a0)

PlayerSelect_P2CursorSelectionPhaseTable:
    .4byte  PlayerSelect_P2CursorIdle
    .4byte  PlayerSelect_P2ShotVariantCursor
    .4byte  PlayerSelect_P2WeaponCursor

PlayerSelect_P2ShotVariantCursor:
    move.w  playerShotVariant(a5), d0
    asr.w  #0x1, d0
    move.w  PlayerSelect_P2CursorPositionTable(pc, d0.w), recScreenX(a4)
    move.w  #0xAE, recScreenY(a4)
    rts
PlayerSelect_P2WeaponCursor:
    move.w  playerPrimaryWeapon(a5), d0
    beq.opt  PlayerSelect_P2WeaponCursor_Done
    subq.w  #0x4, d0
    asr.w  #0x1, d0
    move.w  PlayerSelect_P2CursorPositionTable+4(pc, d0.w), recScreenX(a4)
    move.w  #0xD6, recScreenY(a4)
PlayerSelect_P2WeaponCursor_Done:
    rts

PlayerSelect_P2CursorPositionTable:
    .2byte  0x0154,0x018C,0x0140,0x0160,0x0180,0x01A0

PlayerSelect_P2CursorIdle:
    move.w  #0x170, recScreenX(a4)
    move.w  #0xFE, recScreenY(a4)
    rts

/*
 * Reset palette line 1 in both fade buffers, then highlight each active player's
 * shot and weapon cells. Inactive-player cells retain their base colours.
 */
PlayerSelect_UpdateChoiceVisuals:
    bsr.opt  PlayerSelect_CopyChoicePalette
    bsr.opt  PlayerSelect_UpdateP1Highlights
    bra.opt  PlayerSelect_UpdateP2Highlights

PlayerSelect_CopyChoicePalette:
    lea.l  (CurrentPaletteBuffer+0x20).w, a0
    lea.l  (TargetPaletteBuffer+0x20).w, a1
    lea.l  PaletteLine_PlayerAndStageSelectionStates_03.l, a2
    move.w  #0xF, d0
PlayerSelect_CopyChoicePalette_Loop:
    move.w  (a2)+, d1
    move.w  d1, (a0)+
    move.w  d1, (a1)+
    dbra  d0, PlayerSelect_CopyChoicePalette_Loop
    rts

PlayerSelect_UpdateP1Highlights:
    btst  #ActivePlayer1Bit, ActivePlayerMask.w
    bne.opt  PlayerSelect_UpdateP1Highlights_Active
    rts
PlayerSelect_UpdateP1Highlights_Active:
    lea.l  Player1Record.w, a5
    move.w  #0x8E, d1
    lea.l  (CurrentPaletteBuffer+0x22).w, a0
    lea.l  (TargetPaletteBuffer+0x22).w, a1
    bra.opt  PlayerSelect_UpdateChoiceHighlights

PlayerSelect_UpdateP2Highlights:
    btst  #ActivePlayer2Bit, ActivePlayerMask.w
    bne.opt  PlayerSelect_UpdateP2Highlights_Active
    rts
PlayerSelect_UpdateP2Highlights_Active:
    lea.l  Player2Record.w, a5
    move.w  #0x8E, d1
    lea.l  (CurrentPaletteBuffer+0x2E).w, a0
    lea.l  (TargetPaletteBuffer+0x2E).w, a1
PlayerSelect_UpdateChoiceHighlights:
    move.w  playerShotVariant(a5), d0
    asr.w  #0x1, d0
    move.w  d1, (a0, d0.w)
    move.w  d1, (a1, d0.w)
    move.w  playerPrimaryWeapon(a5), d0
    beq.opt  PlayerSelect_UpdateChoiceHighlights_Done
    subq.w  #0x4, d0
    asr.w  #0x1, d0
    move.w  d1, ChoicePalette_WeaponHighlightsOffset(a0, d0.w)
    move.w  d1, ChoicePalette_WeaponHighlightsOffset(a1, d0.w)
PlayerSelect_UpdateChoiceHighlights_Done:
    rts

PlayerSelect_AppendChoiceSpritesForPlayers:
    btst  #ActivePlayer1Bit, ActivePlayerMask.w
    beq.opt  PlayerSelect_CheckPlayer2ChoiceSprites
    move.w  #0x200, d0
    sub.w  SceneCamera_PlaneA_X.w, d0
    bsr.opt  PlayerSelect_AppendChoiceSprites
PlayerSelect_CheckPlayer2ChoiceSprites:
    btst  #ActivePlayer2Bit, ActivePlayerMask.w
    beq.opt  PlayerSelect_ChoiceSpritesDone
    move.w  #0x2A0, d0
    sub.w  SceneCamera_PlaneA_X.w, d0
/* D0.w horizontal delta; append 24 native SAT rows through the raw renderer.
 * Signed X below $60 becomes zero, not a clamp to the boundary. WORD overflow
 * is retained. The temporary stream ends with a Y sentinel; it is not an
 * object-record list. Renderer capacity may truncate the submission.
 * @input D0.w horizontal delta; initialized renderer count/cursor/bucket tails
 * @trash D0-D2 D4 A0-A4
 * @preserve D3 D5-D7 A5-A6
 * @effect Scratch stream, SAT and renderer frame bookkeeping; no queue/ports.
 * @note Upper SR retained, NZVC from renderer count; X path-dependent. */
PlayerSelect_AppendChoiceSprites:
    lea.l  SelectionRawSatScratch.w, a0
    movea.l  a0, a1
    lea.l  PlayerSelect_ChoiceSpriteTemplate(pc), a2
    vanilla_nop
    move.w  #PlayerSelect_ChoiceSpriteCount-1, d1
PlayerSelect_AppendChoiceSprites_Loop:
    move.w  (a2)+, (a1)+
    move.w  (a2)+, (a1)+
    move.w  (a2)+, (a1)+
    move.w  (a2)+, d2
    add.w  d0, d2
    cmpi.w  #PlayerSelect_HiddenSpriteXThreshold, d2
    bge.opt  PlayerSelect_AppendChoiceSprites_Store
    clr.w  d2
PlayerSelect_AppendChoiceSprites_Store:
    move.w  d2, (a1)+
    dbra  d1, PlayerSelect_AppendChoiceSprites_Loop
    move.w  #SpriteSat_End, (a1)
    jmp  SpriteRenderer_AppendRawEntries.l
PlayerSelect_ChoiceSpritesDone:
    rts

/*
 * Native SAT rows: Y, size/priority-bucket, tile attributes, X. Both players
 * reuse this template with different X deltas; raw rendering replaces links.
 */
PlayerSelect_ChoiceSpriteTemplate:
    .2byte  0x00A4,0x00C0,0x07C4,0x00A4
    .2byte  0x00A4,0x00C0,0x07D0,0x00AC
    .2byte  0x00A4,0x00C0,0x07C3,0x00B4
    .2byte  0x00A4,0x00C0,0x07C3,0x00BC
    .2byte  0x00AC,0x00C0,0x07D1,0x00A4
    .2byte  0x00AC,0x00C0,0x07C6,0x00AC
    .2byte  0x00AC,0x00C0,0x07CD,0x00B4
    .2byte  0x00AC,0x00C0,0x07D2,0x00BC
    .2byte  0x00A4,0x00C0,0x07C4,0x00DB
    .2byte  0x00A4,0x00C0,0x07C7,0x00E1
    .2byte  0x00A4,0x00C0,0x07D6,0x00E7
    .2byte  0x00A4,0x00C0,0x07C3,0x00EF
    .2byte  0x00A4,0x00C0,0x07C2,0x00F7
    .2byte  0x00AC,0x00C0,0x07D1,0x00DC
    .2byte  0x00AC,0x00C0,0x07C6,0x00E4
    .2byte  0x00AC,0x00C0,0x07CD,0x00EC
    .2byte  0x00AC,0x00C0,0x07D2,0x00F4
    .2byte  0x00CC,0x05C0,0x068C,0x0098
    .2byte  0x00CC,0x05C0,0x6690,0x00B8
    .2byte  0x00CC,0x05C0,0x0694,0x00D8
    .2byte  0x00CC,0x05C0,0x0698,0x00F8
    .2byte  0x00F8,0x00C0,0x07C3,0x00C4
    .2byte  0x00F8,0x00C0,0x07CC,0x00CC
    .2byte  0x00F8,0x00C0,0x07C2,0x00D4

/*
 * Stage Select loader and active-player setup.
 * Player Select scrolls directly into StageSelect_Run's layout phase. Reloads
 * through StageSelect_Load instead reset the scene and choose the standard
 * menu or the completion-dependent Smasher/Spaceflight briefing.
 */

/*
 * Rebuild the scene from the shared selection command list. StageSelectionOffset
 * $10/$14 selects the corresponding briefing before the completed-stage scan;
 * a clear bit in the ordinary four-stage mask replaces the selection offset.
 * @input Supervisor/VDP services; display-update gate disabled before reload
 * @input ActivePlayerMask 1/2/3; retained player extensions/loadouts; ordinary
 *        stage $00/$04/$08/$0C with a clear completion bit, or briefing $10/$14
 * @input Inherited title text font at VRAM $F680; completed marks use low 4 bits
 * @trash D0-D7 A0-A6
 * @effect Transition reset retains route/player extensions, rebuilds map/tile
 *         resources, palettes, camera, player health/HUD and front-end records;
 *         completed-stage marks append DMA descriptors. Publishes the ordinary
 *         or briefing state, incoming fade/music and enabled display.
 * @note SP balanced; reset forces upper SR=$2300, final NZVC=$4, X from shared
 *       services. No saved-loadout restore here; actual extended fields survive.
 *       The disabled gate is required while non-atomic loading allows VBlank;
 *       enabled H-Int owns A6 independently of the synchronous callee bounds.
 */
StageSelect_Load:
    jsr  StageEntry_PrepareTransition.l
    lea.l  SelectionScreen_ResourceCommands(pc), a0
    vanilla_nop
    jsr  ImmediateCommandInterpreter_Run.l
    lea.l  StageSelect_PaletteLines(pc), a0
    vanilla_nop
    jsr  PaletteLoader_LoadFourLines.l
    bsr.w  GameState_InitializeSharedPaletteTail
    move.w  #PlayerRecordTypeSet_Standard, PlayerRecordTypeTableOffset.w
    jsr  PlayerSelect_InitializeActivePlayerRecords
    jsr  StageProgress_ConfigurePlayerHealth
    move.w  #0x0, d0
    move.w  #0x0, d1
    move.w  #0x70, d2
    jsr  PlayerSelect_PlaceActivePlayerRecords
    move.w  #0x480, d0
    move.w  #0x100, d1
    move.w  #0x0, d2
    move.w  #0x0, d3
    jsr  SceneCamera_InitializeCoordinateQuartet.l
    jsr  SceneMap_InitializeForeground.l
    clr.w  TextLineVerticalOffset.w
    move.w  #0x180, PlayerLowerFallBoundaryY.w
    move.w  #0x8F, PlayerBoundaryLeftX.w
    move.w  #0x1B0, PlayerBoundaryRightX.w
    move.w  #0x40, PlayerBoundaryTopY.w
    move.w  #0x1C0, PlayerBoundaryBottomY.w
    move.l  #0x70000, PlayerVelocityClampX.w
    move.l  #0x70000, PlayerVelocityClampY.w
    move.l  #LateGameEmptyObjectPlacementList, ObjectPlacementListCursor.w
    move.w  StageSelectionOffset.w, d0
    cmpi.w  #StageSelection_SmasherChallenge, d0
    beq.opt  StageSelect_LoadSmasherChallengeBriefing
    cmpi.w  #StageSelection_Spaceflight, d0
    beq.w  StageSelect_LoadSpaceflightBriefing

/*
 * Default setup selects dispatcher byte offset $0028 (slot 10).
 */
StageSelect_LoadStandardStages:
/*
 * Reuse the same P1/P2 character display objects as Player Select.
 */
    move.w  #ObjectSelector_SelectionP1Display, FrontEndP1DisplayRecord.w
    clr.w  FrontEndP1DisplayState.w
    move.w  #SelectionP1Mode_Default, FrontEndP1DisplayRequestedMode.w
    move.w  #ObjectSelector_SelectionP2Display, FrontEndP2DisplayRecord.w
    clr.w  FrontEndP2DisplayState.w
    move.w  #SelectionP2Mode_Blink, FrontEndP2DisplayRequestedMode.w
    bsr.w  StageSelect_ResetHiddenCompletionMarkers
    lea.l  FrontEndTextRecord.w, a0
    bsr.w  GameState_InitializeSelectionTextScriptRecord
    bsr.w  StageSelect_InitializeCompletedStageMarks
    bsr.w  PlayerSelect_MarkActivePlayers
    bsr.w  StageSelect_InitializeMonitorObjects
    jsr  StageEntry_FinalizePlayerSetup.l
    bset  #VDP_Mode2_DisplayEnabledBit, VdpRegisterCache_Mode2Value.w
    move.b  #0x80, DisplayUpdatesEnabled.w
    move.w  #0xFE00, PaletteTransitionStep.w
    move.w  #PaletteTransition_FullyFadedLevel, PaletteTransitionLevel.w
    move.b  #Song_Select, DeferredSoundCommand.w
    move.w  #0x12, DeferredSoundDelay.w
    move.w  #GameState_StageSelect, GameStateTableOffset.w
    clr.w  GameStateSubstate.w
    rts

/*
 * Stage selection offset $10 uses a shorter record setup and enters the
 * Smasher-challenge briefing at game-state table byte offset $2C.
 */
StageSelect_LoadSmasherChallengeBriefing:
    move.w  #ObjectSelector_SelectionP1Display, FrontEndP1DisplayRecord.w
    clr.w  FrontEndP1DisplayState.w
    move.w  #SelectionP1Mode_StaticAlternate, FrontEndP1DisplayRequestedMode.w
    bsr.w  StageSelect_ResetHiddenCompletionMarkers
    lea.l  FrontEndTextRecord.w, a0
    bsr.w  GameState_InitializeBriefingTextScriptRecord
    bsr.w  StageSelect_InitializeCompletedStageMarks
    bsr.w  StageSelect_InitializeMonitorObjectsCompact
    jsr  StageEntry_FinalizePlayerSetup.l
    bset  #VDP_Mode2_DisplayEnabledBit, VdpRegisterCache_Mode2Value.w
    move.b  #0x80, DisplayUpdatesEnabled.w
    move.w  #0xFE00, PaletteTransitionStep.w
    move.w  #PaletteTransition_FullyFadedLevel, PaletteTransitionLevel.w
    move.b  #0x8F, DeferredSoundCommand.w
    move.w  #0x12, DeferredSoundDelay.w
    move.w  #GameState_SmasherChallengeBriefing, GameStateTableOffset.w
    clr.w  GameStateSubstate.w
    rts

/*
 * Stage selection offset $14 retains the default auxiliary records and enters
 * the spaceflight briefing at game-state table byte offset $30.
 */
StageSelect_LoadSpaceflightBriefing:
    move.w  #ObjectSelector_SelectionP1Display, FrontEndP1DisplayRecord.w
    clr.w  FrontEndP1DisplayState.w
    move.w  #SelectionP1Mode_Default, FrontEndP1DisplayRequestedMode.w
    move.w  #ObjectSelector_SelectionP2Display, FrontEndP2DisplayRecord.w
    clr.w  FrontEndP2DisplayState.w
    move.w  #SelectionP2Mode_Blink, FrontEndP2DisplayRequestedMode.w
    bsr.opt  StageSelect_ResetHiddenCompletionMarkers
    lea.l  FrontEndTextRecord.w, a0
    bsr.w  GameState_InitializeBriefingTextScriptRecord
    bsr.opt  StageSelect_InitializeCompletedStageMarks
    bsr.w  StageSelect_InitializeMonitorObjectsCompact
    jsr  StageEntry_FinalizePlayerSetup.l
    bset  #VDP_Mode2_DisplayEnabledBit, VdpRegisterCache_Mode2Value.w
    move.b  #0x80, DisplayUpdatesEnabled.w
    move.w  #0xFE00, PaletteTransitionStep.w
    move.w  #PaletteTransition_FullyFadedLevel, PaletteTransitionLevel.w
    move.b  #Song_Select, DeferredSoundCommand.w
    move.w  #0x12, DeferredSoundDelay.w
    move.w  #GameState_SpaceflightBriefing, GameStateTableOffset.w
    clr.w  GameStateSubstate.w
    rts

/* Stamp four hidden completion-marker parents, each with a reserved next
 * slot. Only type, phase and requested role are written; cache and children
 * are not reset here. Scene transition owns the enclosing pool clear.
 * @preserve D0-D7 A0-A6
 * @effect Four fixed parent type/phase/role words; no queue/port writes.
 * @note NZVC=$4, X and upper SR retained; SP balanced.
 */
StageSelect_ResetHiddenCompletionMarkers:
    move.w  #ObjectSelector_StageSelectCompletionMarker, StageSelectCompletionMarker0Record.w
    clr.w  (StageSelectCompletionMarker0Record+recState).w
    clr.w  (StageSelectCompletionMarker0Record+StageSelectCompletionMarkerRole).w
    move.w  #ObjectSelector_StageSelectCompletionMarker, StageSelectCompletionMarker1Record.w
    clr.w  (StageSelectCompletionMarker1Record+recState).w
    clr.w  (StageSelectCompletionMarker1Record+StageSelectCompletionMarkerRole).w
    move.w  #ObjectSelector_StageSelectCompletionMarker, StageSelectCompletionMarker2Record.w
    clr.w  (StageSelectCompletionMarker2Record+recState).w
    clr.w  (StageSelectCompletionMarker2Record+StageSelectCompletionMarkerRole).w
    move.w  #ObjectSelector_StageSelectCompletionMarker, StageSelectCompletionMarker3Record.w
    clr.w  (StageSelectCompletionMarker3Record+recState).w
    clr.w  (StageSelectCompletionMarker3Record+StageSelectCompletionMarkerRole).w
    rts

/*
 * Mark all completed ordinary stages and select the first available stage.
 * With all four low bits set, keep StageSelectionOffset unchanged so the
 * Smasher/Spaceflight loader retains its route. Ordinary input requires at
 * least one clear bit: its left/right search has no all-completed exit.
 * @trash D0-D2
 * @preserve D3-D7 A0-A6
 * @effect Selection offset and eight DMA descriptors per completed stage;
 *         no port writes, metatile data/staging and high mask bits retained.
 * @note Upper SR retained, final NZVC=$4 and X=0; queue capacity unchecked.
 */
StageSelect_InitializeCompletedStageMarks:
    clr.w  d0
    clr.w  d1
StageSelect_FindFirstAvailableStage:
    btst  d1, CompletedStageMask.w
    beq.opt  StageSelect_RecordFirstAvailableStage
    bsr.opt  StageSelect_QueueCompletedStageMark
    addq.w  #0x4, d0
    addq.w  #0x1, d1
    cmpi.w  #0x4, d1
    blt.s  StageSelect_FindFirstAvailableStage
    rts
StageSelect_RecordFirstAvailableStage:
    move.w  d0, StageSelectionOffset.w
    bra.opt  StageSelect_NextStageMark
StageSelect_MarkRemainingCompletedStages:
    btst  d1, CompletedStageMask.w
    beq.opt  StageSelect_NextStageMark
    bsr.opt  StageSelect_QueueCompletedStageMark
StageSelect_NextStageMark:
    addq.w  #0x4, d0
    addq.w  #0x1, d1
    cmpi.w  #0x4, d1
    blt.s  StageSelect_MarkRemainingCompletedStages
    rts

/*
 * D0.w ordinary stage offset $00/$04/$08/$0C. Stamp an eight-by-four-tile mark
 * into Plane A using two adjacent 4x4 metatiles from decoded RAM. Each half
 * queues four eight-byte rows at VRAM stride $80; the map shadow is unchanged.
 * @trash D2
 * @preserve D0 D1 D3-D7 A0-A6
 * @effect Eight DMA descriptors (128 bytes), no staging copy or port writes.
 * @note Upper SR retained, NZVC from final queue-cursor WORD store ($8 for
 *       the normal $Fxxx arena), X=0. Queue capacity unchecked.
 * @input D0.w ordinary stage offset $00/$04/$08/$0C (preserved)
 */
StageSelect_QueueCompletedStageMark:
    movem.l  d0-d1, -(a7)
    move.w  d0, d2
    asr.w  #0x1, d2
    move.w  StageSelect_CompletedMarkVramDestinations(pc, d2.w), d1
    move.l  #StageSelect_CompletedMarkLeftMetatile, d0
    jsr  VdpDmaQueue_Append4x4Block.l
    addi.w  #0x8, d1
    move.l  #StageSelect_CompletedMarkRightMetatile, d0
    jsr  VdpDmaQueue_Append4x4Block.l
    movem.l  (a7)+, d0-d1
    rts

/*
 * Plane A VRAM byte destinations for the left half of each completed-stage
 * mark. The queue encoder retains address bits 13 and 0..11; these addresses
 * have bit 12 clear. The right half is eight bytes later.
 */
StageSelect_CompletedMarkVramDestinations:
    .2byte  0xC6A6,0xC6B8,0xC6CA,0xC6DC

/*
 * Stage Select and adjacent transition-phase frame handlers.
 * This continuous unit contains three frame handlers, their nested phase
 * machines, shared four-record helpers, command data, and parameter tables.
 */

/*
 * Run a complete Stage Select frame and its layout/scroll/input/briefing/exit
 * phase. P1 precedes P2 when both change the shared stage highlight.
 * @input Loaded selection scene; primary phase $00/$04/$08/$0C/$10/$14
 * @input Ordinary selected stage $00/$04/$08/$0C; at least one low completion
 *        bit clear for horizontal search; active player choice steps $00/$04
 * @trash D0-D7 A0-A6
 * @effect Shared frame pipeline above, monitor/formation configurations,
 *         stage/text/display requests, palettes, sound/DMA queues and VDP
 *         scroll/text writes. Exit disables display and publishes Stage Entry;
 *         the next loader retires records, not this handler.
 * @note SP balanced. Shared services retain their own SR contracts; final
 *       NZVC/X are from the wrapping WORD increment of SceneFrameCounter.
 */
StageSelect_Run:
    jsr  Gameplay_ApplyRecordMotion.l
    jsr  SceneScroll_IntegrateCoordinates.l
    jsr  ObjectCollision_RunFrame.l
    jsr  SpriteRenderer_BeginFrame.l
    jsr  Gameplay_ResetActiveRecordList.l
    jsr  PlayerRecordScheduler_UpdateBothPlayers.l
    jsr  AuxiliaryRecordPools_Update.l
    bsr.opt  StageSelect_RunLocalUpdates
    jsr  ObjectRecordPools_UpdateAndBuildActiveList.l
    jsr  Gameplay_FinalizeActiveRecordList.l
    bsr.w  GameState_UpdateTextPlaneVerticalOffset
    jsr  PlayerHud_UpdatePlayers.l
    jsr  Gameplay_UpdateAlternatingScreenOffsets.l
    jsr  SpriteRenderer_BuildFrame.l
    jsr  SceneScroll_UpdateAndUpload.l
    addq.w  #0x1, SceneFrameCounter.w
    rts
StageSelect_RunLocalUpdates:
    bsr.opt  StageSelect_DispatchPhase
    bra.w  GameState_RunSharedRecordUpdates
StageSelect_DispatchPhase:
    move.w  GameStateSubstate.w, d0
    movea.l  StageSelect_PhaseTable(pc, d0.w), a0
    jmp  (a0)

/*
 * Six phases selected by byte offsets $00/$04/$08/$0C/$10/$14.
 */
StageSelect_PhaseTable:
    .4byte  StageSelect_WaitForFade
    .4byte  StageSelect_InitializeStandardLayout
    .4byte  StageSelect_ScrollIntoView
    .4byte  StageSelect_HandleInput
    .4byte  StageSelect_ShowMissionBriefing
    .4byte  StageSelect_Exit

/*
 * The sequence waits for a palette transition, initializes shared player
 * records, processes active-player input, then starts another palette
 * transition and finally advances to dispatcher byte offset $0034 (slot 13).
 */
StageSelect_WaitForFade:
    tst.w  PaletteTransitionStep.w
    beq.opt  StageSelect_EnterInputPhase
    rts
StageSelect_InitializeStandardLayout:
    lea.l  StageSelect_PaletteLines(pc), a0
    vanilla_nop
    jsr  PaletteLoader_LoadFourLines.l
    bsr.w  GameState_InitializeSharedPaletteTail
    bsr.w  PlayerSelect_MarkActivePlayers
    bsr.w  StageSelect_InitializeCompletedStageMarks
    bsr.w  StageSelect_InitializeMonitorObjectsWithScrollOffset
    move.w  #StageSelectPhase_ScrollIntoView, GameStateSubstate.w
StageSelect_ScrollIntoView:
    cmpi.l  #StageSelect_ScrollTargetX, SceneCamera_PlaneA_X.w
    blt.w  PlayerSelect_ScrollToStageSelect_Fill
    move.l  #StageSelect_ScrollTargetX, SceneCamera_PlaneA_X.w
    move.l  #StageSelect_ScrollTargetX, MapCamera_PlaneA_X.w
    clr.l  SceneCamera_PlaneA_VelocityX.w
    clr.l  MapCamera_PlaneA_VelocityX.w
    move.w  #0x480, d0
    bsr.w  PlayerSelect_ScrollToStageSelect_Fill
    move.b  #0xBA, d0
    jsr  SoundCommandQueue_Enqueue.l
StageSelect_EnterInputPhase:
    move.w  #StageSelectPhase_HandleInput, GameStateSubstate.w
    clr.w  FrontEndTextPromptGate.w
    rts
StageSelect_HandleInput:
    .if GH_FIX_STAGE_SELECT_2P
/* Fix: P2 does not move the stage cursor in a frame where P1 already moved it
 * (the highlight handler preserves D3). The original let both players step
 * the shared cursor, skipping a stage when both pressed the same way. Same
 * code otherwise, with short branches to make room in the vanilla layout. */
.LFix_StageSelect2P:
    bsr.w  GameState_CollectActivePlayerFlags
    btst  #PadButton_StartBit, d0
    beq.s  StageSelect_CheckPlayerHighlights
    move.b  #Sfx_MenuAccept, d0
    jsr  SoundCommandQueue_Enqueue.l
    bra.w  StageSelect_BeginExitTransition
StageSelect_CheckPlayerHighlights:
    andi.b  #PadButton_CAndAMask, d0
    bne.s  StageSelect_BeginMissionBriefing
    move.w  StageSelectionOffset.w, d3
    btst  #ActivePlayer1Bit, ActivePlayerMask.w
    beq.s  StageSelect_CheckPlayer2Highlight
    lea.l  Player1Record.w, a5
    bsr.w  StageSelect_DispatchPlayerHighlight
StageSelect_CheckPlayer2Highlight:
    cmp.w  StageSelectionOffset.w, d3
    bne.s  StageSelect_HandleInputReturn
    btst  #ActivePlayer2Bit, ActivePlayerMask.w
    beq.s  StageSelect_HandleInputReturn
    lea.l  Player2Record.w, a5
    bsr.w  StageSelect_DispatchPlayerHighlight
StageSelect_HandleInputReturn:
    rts
StageSelect_BeginMissionBriefing:
    move.w  #StageSelectPhase_ShowMissionBriefing, GameStateSubstate.w
    move.b  #Sfx_MenuAccept, d0
    jsr  SoundCommandQueue_Enqueue.l
    jsr  TextPlane_ClearRowsEA00_ED80.l
    move.w  StageSelectionOffset.w, d0
    andi.w  #0xC, d0
    addi.w  #TextSelector_AncientRuinsMissionBriefing, d0
    move.w  d0, FrontEndTextRequest.w
    move.w  #SelectionP1Mode_TextGate, FrontEndP1DisplayRequestedMode.w
    move.w  #SelectionP2Mode_Confirm, FrontEndP2DisplayRequestedMode.w
    rts
StageSelect_ShowMissionBriefing:
/* Completion requires the pending request AND active selector to be zero.
 * Start bypasses that test while busy. A/B/C during a negative text delay
 * only requests the P1 display animation; the text record handles advancement. */
    tst.l  FrontEndTextRequestAndActive.w
    beq.s  StageSelect_BeginExitTransition
    bsr.w  GameState_CollectActivePlayerFlags
    btst  #PadButton_StartBit, d0
    bne.s  StageSelect_BeginExitTransition
    tst.w  FrontEndTextDelayCountdown.w
    bpl.s  StageSelect_ShowMissionBriefingReturn
    andi.b  #PadButton_BCAndAMask, d0
    beq.s  StageSelect_ShowMissionBriefingReturn
    move.w  #SelectionP1Mode_Animated, FrontEndP1DisplayRequestedMode.w
StageSelect_ShowMissionBriefingReturn:
    rts
    fix_pad .LFix_StageSelect2P, 168
    .else
    bsr.w  GameState_CollectActivePlayerFlags
    btst  #PadButton_StartBit, d0
    beq.opt  StageSelect_CheckPlayerHighlights
    move.b  #Sfx_MenuAccept, d0
    jsr  SoundCommandQueue_Enqueue.l
    bra.w  StageSelect_BeginExitTransition
StageSelect_CheckPlayerHighlights:
    andi.b  #PadButton_CAndAMask, d0
    bne.opt  StageSelect_BeginMissionBriefing
    btst  #ActivePlayer1Bit, ActivePlayerMask.w
    beq.opt  StageSelect_CheckPlayer2Highlight
    lea.l  Player1Record.w, a5
    bsr.w  StageSelect_DispatchPlayerHighlight
StageSelect_CheckPlayer2Highlight:
    btst  #ActivePlayer2Bit, ActivePlayerMask.w
    beq.opt  StageSelect_HandleInputReturn
    lea.l  Player2Record.w, a5
    bsr.w  StageSelect_DispatchPlayerHighlight
StageSelect_HandleInputReturn:
    rts
StageSelect_BeginMissionBriefing:
    move.w  #StageSelectPhase_ShowMissionBriefing, GameStateSubstate.w
    move.b  #Sfx_MenuAccept, d0
    jsr  SoundCommandQueue_Enqueue.l
    jsr  TextPlane_ClearRowsEA00_ED80.l
    move.w  StageSelectionOffset.w, d0
    andi.w  #0xC, d0
    addi.w  #TextSelector_AncientRuinsMissionBriefing, d0
    move.w  d0, FrontEndTextRequest.w
    move.w  #SelectionP1Mode_TextGate, FrontEndP1DisplayRequestedMode.w
    move.w  #SelectionP2Mode_Confirm, FrontEndP2DisplayRequestedMode.w
    rts
StageSelect_ShowMissionBriefing:
/* Completion requires the pending request AND active selector to be zero.
 * Start bypasses that test while busy. A/B/C during a negative text delay
 * only requests the P1 display animation; the text record handles advancement. */
    tst.l  FrontEndTextRequestAndActive.w
    beq.opt  StageSelect_BeginExitTransition
    bsr.w  GameState_CollectActivePlayerFlags
    btst  #PadButton_StartBit, d0
    bne.opt  StageSelect_BeginExitTransition
    tst.w  FrontEndTextDelayCountdown.w
    bpl.opt  StageSelect_ShowMissionBriefingReturn
    andi.b  #PadButton_BCAndAMask, d0
    beq.opt  StageSelect_ShowMissionBriefingReturn
    move.w  #SelectionP1Mode_Animated, FrontEndP1DisplayRequestedMode.w
StageSelect_ShowMissionBriefingReturn:
    rts
    .endif
StageSelect_BeginExitTransition:
/* Begin the fade without cancelling text or waiting for the release countdown.
 * Local updates precede the object pass, so the nonzero palette step freezes
 * text in this same frame. StageEntry_PrepareTransition later clears its pool. */
    move.w  #StageSelectPhase_Exit, GameStateSubstate.w
    move.b  #Sound_FadeOut, DeferredSoundCommand.w
    move.w  #0x1, DeferredSoundDelay.w
    move.w  #0x200, PaletteTransitionStep.w
    clr.w  PaletteTransitionLevel.w
    rts
StageSelect_Exit:
    tst.w  PaletteTransitionStep.w
    bne.opt  StageSelect_ExitReturn
    tst.w  PaletteTransitionLevel.w
    beq.opt  StageSelect_ExitReturn
    bclr  #VDP_Mode2_DisplayEnabledBit, VdpRegisterCache_Mode2Value.w
    clr.b  DisplayUpdatesEnabled.w
    move.w  #GameState_StageEntry, GameStateTableOffset.w
    clr.w  GameStateSubstate.w
StageSelect_ExitReturn:
    rts
StageSelect_DispatchPlayerHighlight:
    move.w  playerSelectionStep(a5), d0
    movea.l  StageSelect_PlayerHighlightTable(pc, d0.w), a0
    jmp  (a0)

/*
 * Player field $C8 selects either the no-op phase or the input-driven phase.
 */
StageSelect_PlayerHighlightTable:
    .4byte  StageSelect_PlayerHighlightIdle
    .4byte  StageSelect_UpdateHighlightedStage

/*
 * Rotate the shared stage highlight, skipping completed stages. At least one
 * of CompletedStageMask's low four bits must be clear. Right takes priority
 * when both directions are pressed; both players run in P1-then-P2 order.
 * @input A5 active player record; selected ordinary stage is available
 * @trash D0-D2
 * @preserve D3-D7 A0-A6
 * @effect Shared selection/text/display requests, sound queue; a changed
 *         highlight clears eight VRAM text rows. Player choice step retained.
 * @note Upper SR retained, final NZVC=$4; X retained without horizontal input,
 *       otherwise cleared. Provider-published input, not hardware polling.
 */
StageSelect_UpdateHighlightedStage:
    bsr.w  StageSelect_ShowPrompt
    move.b  playerPressedInput(a5), d1
    move.w  StageSelectionOffset.w, d0
    andi.b  #PadButton_HorizontalMask, d1
    beq.opt  StageSelect_CheckStageConfirmation
    btst  #PadButton_RightBit, d1
    beq.opt  StageSelect_SelectPreviousAvailableLoop
StageSelect_SelectNextAvailableLoop:
    addq.w  #0x4, d0
    cmpi.w  #StageSelection_DicePalace, d0
    ble.opt  StageSelect_CheckNextAvailable
    move.w  #StageSelection_AncientRuins, d0
StageSelect_CheckNextAvailable:
    move.w  d0, d2
    asr.w  #0x2, d2
    btst  d2, CompletedStageMask.w
    bne.s  StageSelect_SelectNextAvailableLoop
    bra.opt  StageSelect_StoreHighlightedStage
StageSelect_SelectPreviousAvailableLoop:
    subq.w  #0x4, d0
    bpl.opt  StageSelect_CheckPreviousAvailable
    move.w  #StageSelection_DicePalace, d0
StageSelect_CheckPreviousAvailable:
    move.w  d0, d2
    asr.w  #0x2, d2
    btst  d2, CompletedStageMask.w
    bne.s  StageSelect_SelectPreviousAvailableLoop
StageSelect_StoreHighlightedStage:
    move.w  d0, StageSelectionOffset.w
    move.b  #Sfx_MenuCursor, d0
    jsr  SoundCommandQueue_Enqueue.l
    jsr  TextPlane_ClearRowsEA00_ED80.l
    move.w  #SelectionP1Mode_Default, FrontEndP1DisplayRequestedMode.w
    move.w  #SelectionP2Mode_TextActivation, FrontEndP2DisplayRequestedMode.w
    move.w  StageSelectionOffset.w, d2
    addi.w  #TextSelector_AncientRuinsStageDescription, d2
    move.w  d2, FrontEndTextRequest.w
StageSelect_CheckStageConfirmation:
    /* D1 already contains only horizontal bits, so this retained confirmation
     * tail cannot accept a choice. A/C/Start are handled by HandleInput above. */
    andi.b  #PadButton_CAndAStartMask, d1
    beq.opt  StageSelect_PlayerHighlightIdle
    clr.w  playerSelectionStep(a5)
    move.b  #Sfx_MenuAccept, d0
    jsr  SoundCommandQueue_Enqueue.l
StageSelect_PlayerHighlightIdle:
    rts
GameState_RunSharedRecordUpdates:
    bsr.opt  StageSelect_ApplyCompletionMarkerMask
    bra.w  StageSelect_UpdateMonitorModes
/* Request completion markers from the persistent transition mask. These are
 * not StageSelectMonitor0..3; neither completed marks nor this mask are cleared.
 * Unset bits retain earlier roles, high bits have no role writes.
 * @trash D0
 * @effect Requested role words for set low mask bits; no queues/ports.
 * @note D0.b=mask; X/upper SR retained, V/C clear, N/Z path-dependent.
 */
StageSelect_ApplyCompletionMarkerMask:
    move.b  PendingStageMonitorTransitionMask.w, d0
    beq.opt  StageSelect_ApplyCompletionMarkerReturn
    btst  #StageMask_AncientRuinsBit, d0
    beq.opt  StageSelect_ApplyCompletionMarker1
    move.w  #StageSelectCompletionMarkerRole_AncientRuins, (StageSelectCompletionMarker0Record+StageSelectCompletionMarkerRole).w
StageSelect_ApplyCompletionMarker1:
    btst  #StageMask_MineBit, d0
    beq.opt  StageSelect_ApplyCompletionMarker2
    move.w  #StageSelectCompletionMarkerRole_UndergroundMine, (StageSelectCompletionMarker1Record+StageSelectCompletionMarkerRole).w
StageSelect_ApplyCompletionMarker2:
    btst  #StageMask_BattleshipBit, d0
    beq.opt  StageSelect_ApplyCompletionMarker3
    move.w  #StageSelectCompletionMarkerRole_FlyingBattleship, (StageSelectCompletionMarker2Record+StageSelectCompletionMarkerRole).w
StageSelect_ApplyCompletionMarker3:
    btst  #StageMask_DicePalaceBit, d0
    beq.opt  StageSelect_ApplyCompletionMarkerReturn
    move.w  #StageSelectCompletionMarkerRole_DicePalace, (StageSelectCompletionMarker3Record+StageSelectCompletionMarkerRole).w
StageSelect_ApplyCompletionMarkerReturn:
    rts
/*
 * Create the four horizontal preview-monitor records. Runtime evidence follows
 * the same addresses through the object dispatcher and packed-sprite renderer.
 */
StageSelect_InitializeMonitorObjects:
    clr.w  d0
StageSelect_InitializeMonitorObjectsLoop:
    movea.w  StageSelectMonitor_RecordAddresses(pc, d0.w), a0
    move.w  #ObjectSelector_StageSelectMonitor, recType(a0)
    clr.w  StageSelectMonitor_LifecyclePhase(a0)
    move.w  StageSelectMonitor_XPositions(pc, d0.w), recScreenX(a0)
    move.w  #0xE8, recScreenY(a0)
    clr.w  StageSelectMonitor_RequestedMode(a0)
    addq.w  #0x2, d0
    cmpi.w  #0x8, d0
    blt.s  StageSelect_InitializeMonitorObjectsLoop
    rts
StageSelect_InitializeMonitorObjectsWithScrollOffset:
    clr.w  d0
    move.w  #0x480, d1
    sub.w  SceneCamera_PlaneA_X.w, d1
StageSelect_InitializeScrolledMonitorObjectsLoop:
    movea.w  StageSelectMonitor_RecordAddresses(pc, d0.w), a0
    move.w  #ObjectSelector_StageSelectMonitor, recType(a0)
    clr.w  StageSelectMonitor_LifecyclePhase(a0)
    move.w  #StageMonitorMode_Inactive, StageSelectMonitor_RequestedMode(a0)
    move.w  StageSelectMonitor_XPositions(pc, d0.w), d2
    add.w  d1, d2
    move.w  d2, recScreenX(a0)
    move.w  #0xE8, recScreenY(a0)
    clr.w  StageSelectMonitor_RequestedMode(a0)
    addq.w  #0x2, d0
    cmpi.w  #0x8, d0
    blt.s  StageSelect_InitializeScrolledMonitorObjectsLoop
    rts

/*
 * Four confirmed monitor X positions, indexed with the record addresses.
 */
StageSelectMonitor_XPositions:
    .2byte  0x00D0,0x0118,0x0160,0x01A8

/*
 * Absolute-short RAM bases for the four $60-byte monitor records.
 */
StageSelectMonitor_RecordAddresses:
    .2byte  StageSelectMonitor0Record,StageSelectMonitor1Record,StageSelectMonitor2Record,StageSelectMonitor3Record

/*
 * Request visible mode $08 for available, unselected stage monitors and hidden
 * mode $04 for completed stages or the monitor replaced by the active preview.
 */
StageSelect_UpdateMonitorModes:
    clr.w  d0
StageSelect_UpdateMonitorModesLoop:
    move.w  d0, d1
    asr.w  #0x1, d1
    movea.w  StageSelectMonitor_RecordAddresses(pc, d1.w), a0
    move.w  d0, d1
    asr.w  #0x2, d1
    btst  d1, CompletedStageMask.w
    bne.opt  StageSelect_SetMonitorUnavailable
    cmp.w  StageSelectionOffset.w, d0
    beq.opt  StageSelect_SetMonitorUnavailable
    move.w  #StageMonitorMode_Inactive, StageSelectMonitor_RequestedMode(a0)
    bra.opt  StageSelect_AdvanceMonitorMode
StageSelect_SetMonitorUnavailable:
    move.w  #StageMonitorMode_Hide, StageSelectMonitor_RequestedMode(a0)
StageSelect_AdvanceMonitorMode:
    addq.w  #0x4, d0
    cmpi.w  #0x10, d0
    blt.s  StageSelect_UpdateMonitorModesLoop
    rts
GameState_CollectActivePlayerFlags:
    clr.b  d0
    btst  #ActivePlayer1Bit, ActivePlayerMask.w
    beq.opt  GameState_CollectPlayer2Flags
    or.b  Player1PressedInput.w, d0
GameState_CollectPlayer2Flags:
    btst  #ActivePlayer2Bit, ActivePlayerMask.w
    beq.opt  GameState_CollectActivePlayerFlagsReturn
    or.b  Player2PressedInput.w, d0
GameState_CollectActivePlayerFlagsReturn:
    rts
GameState_UpdateSelectedPlayerInput:
/* Store the held-B entry choice in the selected persistent slot. This
 * preserved helper has no recovered caller in the normal selection route. */
    clr.w  StageEntryOption.w
    move.b  Controller1_Held.w, d0
    or.b  Controller2_Held.w, d0
    btst  #PadButton_BBit, d0
    beq.opt  GameState_StoreStageEntryOption
    move.w  #StageEntryOption_Alternate, StageEntryOption.w
GameState_StoreStageEntryOption:
    /* StageSelectionOffset/2 indexes the seven adjacent option words. */
    move.w  StageSelectionOffset.w, d0
    asr.w  #0x1, d0
    lea.l  StagePersistentEntryOptions.w, a0
    move.w  StageEntryOption.w, (a0, d0.w)
    rts
GameState_AdvanceSelectedPlayer:
    move.b  Controller1_Held.w, d0
    or.b  Controller2_Held.w, d0
    btst  #PadButton_ABit, d0
    beq.opt  GameState_AdvanceSelectedPlayerReturn
    move.w  StageSelectionOffset.w, d1
    addi.w  #0x10, d1
    cmpi.w  #0x18, d1
    ble.opt  GameState_StoreAdvancedStageSelection
    move.w  #0x18, d1
GameState_StoreAdvancedStageSelection:
    move.w  d1, StageSelectionOffset.w
GameState_AdvanceSelectedPlayerReturn:
    rts

/*
 * Shared Player/Stage Select resource stream: native opcode/source/destination
 * descriptors consumed by the immediate interpreter. Source owners encode
 * editable indexed tiles, glyphs and scene-map resources, not local byte dumps.
 * Ordering matters: the monitor stream replaces the end of the Japanese font
 * span. The three tiny $D060/$D0E0/$D160 streams occupy the gaps between HUD
 * Window DMA rows; the inherited English font at $F680 is not reloaded here.
 */
SelectionScreen_ResourceCommands:
    .2byte CommandOpcode_BitstreamToVram
    .4byte TileBitstream_PlayerAndStageSelectionStates_01
    .2byte 0x0000
    .2byte CommandOpcode_BitstreamToVram
    .4byte TileBitstream_PlayerAndStageSelectionStates_02
    .2byte 0x2000
    .2byte CommandOpcode_BitstreamToVram
    .4byte JapaneseTextFontTiles
    .2byte 0x4000
    .2byte CommandOpcode_BitstreamToVram
    .4byte StageSelectMonitor_TileBitstream_VRAM5000
    .2byte 0x5000
    .2byte CommandOpcode_BitstreamToVram
    .4byte SharedPlayerCharacterTiles_P1
    .2byte 0x6000
    .2byte CommandOpcode_BitstreamToVram
    .4byte SharedPlayerCharacterTiles_P2
    .2byte 0x7000
    .2byte CommandOpcode_BitstreamToVram
    .4byte SharedPlayerSpriteTiles_VRAM6B60
    .2byte 0x8000
    .2byte CommandOpcode_BitstreamToVram
    .4byte SharedSpaceflightEntryTiles_VRAM9000
    .2byte 0x9000
    .2byte CommandOpcode_BitstreamToVram
    .4byte SharedSpaceflightEntryTiles_VRAMB000
    .2byte 0xB000
    .2byte CommandOpcode_BitstreamToVram
    .4byte SharedSpaceflightEntryTiles_VRAMD060
    .2byte 0xD060
    .2byte CommandOpcode_BitstreamToVram
    .4byte SharedSpaceflightEntryTiles_VRAMD0E0
    .2byte 0xD0E0
    .2byte CommandOpcode_BitstreamToVram
    .4byte SharedSpaceflightEntryTiles_VRAMD160
    .2byte 0xD160
    .2byte CommandOpcode_BitstreamToVram
    .4byte SharedSpaceflightEntryTiles_VRAMD180
    .2byte 0xD180
    .2byte CommandOpcode_CopyToVram
    .4byte SharedGlyph_OneNarrow
    .2byte 0xD800
    .2byte CommandOpcode_CopyToVram
    .4byte SharedGlyph_Two
    .2byte 0xD880
    .2byte CommandOpcode_CopyToVram
    .4byte SharedGlyph_P
    .2byte 0xD900
/*
 * Decode 137 4x4-tile metatile definitions.
 * source $0878EC..$0881EE, destination RAM $FFFF4000
 */
    .2byte  CommandOpcode_ByteTokensToRam
    .4byte  SelectionScreen_ForegroundMetatiles
    .2byte  0x4000

/*
 * Decode five 8x8 metatile-index screens.
 * source $0881EE..$0882D4, destination RAM $FFFF6000
 */
    .2byte  CommandOpcode_ByteTokensToRam
    .4byte  SelectionScreen_ForegroundChunks
    .2byte  0x6000

/*
 * Decode the 32-column screen-index map.
 * source $0882D4..$0882E2, destination RAM $FFFF7000
 */
    .2byte  CommandOpcode_ByteTokensToRam
    .4byte  SelectionScreen_ForegroundLayout
    .2byte  0x7000

/*
 * Decode the collision attributes consumed by MapCollision_QueryPoint.
 * source $0882E2..$088314, destination RAM $FFFF7800
 */
    .2byte  CommandOpcode_ByteTokensToRam
    .4byte  SelectionScreen_CollisionAttributes
    .2byte  0x7800
    .2byte  CommandList_End

/*
 * Four 16-color 0BGR lines loaded into current/target buffers for Player Select.
 * The shared tail patch below replaces three colors in line 3 after loading.
 */
PlayerSelect_PaletteLines:
    .4byte PaletteLine_PlayerAndStageSelectionStates_01,PaletteLine_PlayerAndStageSelectionStates_03,Shared_PaletteLine2,Shared_PaletteLine3

/*
 * Stage Select and both briefings replace only the Player Select choice line.
 */
StageSelect_PaletteLines:
    .4byte PaletteLine_PlayerAndStageSelectionStates_01,PaletteLine_PlayerAndStageSelectionStates_02,Shared_PaletteLine2,Shared_PaletteLine3

/*
 * Shared record initialization precedes the Smasher-challenge briefing frame.
 * It uses the standard frame pipeline, dispatches three primary phases, then
 * applies the same four-bit record mask used by Stage Select.
 */
StageSelect_InitializeMonitorObjectsCompact:
    clr.w  d0
    lea.l  StageSelectMonitor_RecordAddresses(pc), a1
    lea.l  StageSelectMonitor_XPositions(pc), a2
StageSelect_InitializeCompactMonitorLoop:
    movea.w  (a1, d0.w), a0
    move.w  #ObjectSelector_StageSelectMonitor, recType(a0)
    clr.w  StageSelectMonitor_LifecyclePhase(a0)
    move.w  (a2, d0.w), recScreenX(a0)
    move.w  #0xE8, recScreenY(a0)
    addq.w  #0x2, d0
    cmpi.w  #0x8, d0
    blt.s  StageSelect_InitializeCompactMonitorLoop
    rts
/*
 * Smasher's briefing requests the same monitor mode in all four fixed slots.
 * CBA8/CC08/CC68/CCC8 are request words; their following words are active modes.
 */
SmasherChallengeBriefing_RequestMonitorMode:
    move.w  d0, StageSelectMonitor0Modes.w
    move.w  d0, StageSelectMonitor1Modes.w
    move.w  d0, StageSelectMonitor2Modes.w
    move.w  d0, StageSelectMonitor3Modes.w
    rts
/* Run a complete Smasher Challenge briefing frame: rescue text and four
 * monitors, with active-player Start skipping to the common fade-out.
 * @input StageSelect_Load's $10 route; primary $00/$04/$08; presentation
 *        $00/$04/$08/$0C/$10/$14; valid text/monitor request+active pairs
 * @trash D0-D7 A0-A6
 * @effect Shared frame pipeline above, text/display/monitor/formation requests,
 *         sound/DMA queues and VDP scroll/text writes. Exit disables display
 *         and publishes Stage Entry; the next loader owns record retirement.
 * @note SP balanced. Shared services retain their own SR contracts; final
 *       NZVC/X are from the wrapping WORD increment of SceneFrameCounter. */
SmasherChallengeBriefing_Update:
    jsr  Gameplay_ApplyRecordMotion.l
    jsr  SceneScroll_IntegrateCoordinates.l
    jsr  ObjectCollision_RunFrame.l
    jsr  SpriteRenderer_BeginFrame.l
    jsr  Gameplay_ResetActiveRecordList.l
    jsr  PlayerRecordScheduler_UpdateBothPlayers.l
    jsr  AuxiliaryRecordPools_Update.l
    bsr.opt  SmasherChallengeBriefing_RunLocalUpdates
    jsr  ObjectRecordPools_UpdateAndBuildActiveList.l
    jsr  Gameplay_FinalizeActiveRecordList.l
    bsr.w  GameState_UpdateTextPlaneVerticalOffset
    jsr  PlayerHud_UpdatePlayers.l
    jsr  Gameplay_UpdateAlternatingScreenOffsets.l
    jsr  SpriteRenderer_BuildFrame.l
    jsr  SceneScroll_UpdateAndUpload.l
    addq.w  #0x1, SceneFrameCounter.w
    rts
SmasherChallengeBriefing_RunLocalUpdates:
    bsr.opt  SmasherChallengeBriefing_DispatchPhase
    bra.w  StageSelect_ApplyCompletionMarkerMask
SmasherChallengeBriefing_DispatchPhase:
    move.w  GameStateSubstate.w, d0
    movea.l  SmasherChallengeBriefing_PhaseTable(pc, d0.w), a0
    jmp  (a0)

/*
 * Three primary phases selected by byte offsets $00/$04/$08.
 */
SmasherChallengeBriefing_PhaseTable:
    .4byte  SmasherChallengeBriefing_WaitForPalette
    .4byte  SmasherChallengeBriefing_RunRescueSequence
    .4byte  SmasherChallengeBriefing_ExitToStageEntry

/*
 * Wait for the incoming palette transition, run a six-phase presentation
 * sequence, then perform the common palette exit to slot 13.
 */
SmasherChallengeBriefing_WaitForPalette:
    tst.w  PaletteTransitionStep.w
    beq.opt  SmasherChallengeBriefing_InitializeSequence
    rts
SmasherChallengeBriefing_InitializeSequence:
    move.w  #SmasherBriefingPhase_RescueSequence, GameStateSubstate.w
    clr.w  GameStateAuxiliaryState.w
    jsr  TextPlane_ClearRowsEA00_ED80.l
    move.w  #TextSelector_RescuePlea, FrontEndTextRequest.w
SmasherChallengeBriefing_RunRescueSequence:
    bsr.w  GameState_CollectActivePlayerFlags
    andi.b  #0x80, d0
    beq.opt  SmasherChallengeBriefing_DispatchPresentationPhase
SmasherChallengeBriefing_BeginExitTransition:
    move.w  #SmasherBriefingPhase_Exit, GameStateSubstate.w
    move.b  #Sound_FadeOut, d0
    jsr  SoundCommandQueue_Enqueue.l
    move.w  #0x200, PaletteTransitionStep.w
    clr.w  PaletteTransitionLevel.w
    rts
SmasherChallengeBriefing_ExitToStageEntry:
    tst.w  PaletteTransitionStep.w
    bne.opt  SmasherChallengeBriefing_ExitReturn
    tst.w  PaletteTransitionLevel.w
    beq.opt  SmasherChallengeBriefing_ExitReturn
    bclr  #VDP_Mode2_DisplayEnabledBit, VdpRegisterCache_Mode2Value.w
    clr.b  DisplayUpdatesEnabled.w
    move.w  #GameState_StageEntry, GameStateTableOffset.w
    clr.w  GameStateSubstate.w
SmasherChallengeBriefing_ExitReturn:
    rts
SmasherChallengeBriefing_DispatchPresentationPhase:
    move.w  GameStateAuxiliaryState.w, d0
    movea.l  SmasherChallengeBriefing_PresentationPhaseTable(pc, d0.w), a0
    jmp  (a0)

/*
 * The presentation phases present text selectors $60, $64, $68 and $70:
 * the rescue plea, Yellow's kidnapping, Smasher's challenge, and the repeated
 * appeal to save Yellow. The intervening phases animate the scene records.
 * Six presentation phases selected through GameStateAuxiliaryState.
 */
SmasherChallengeBriefing_PresentationPhaseTable:
    .4byte  SmasherChallengeBriefing_AwaitRescuePlea
    .4byte  SmasherChallengeBriefing_AwaitYellowKidnapping
    .4byte  SmasherChallengeBriefing_AwaitSmasherChallengeScene
    .4byte  SmasherChallengeBriefing_AwaitSmasherChallengeDialogue
    .4byte  SmasherChallengeBriefing_AwaitFinalAppealScene
    .4byte  SmasherChallengeBriefing_AwaitFinalAppealCompletion

/*
 * Slot 11 advances when the shared records at $CA88/$CBA8 become idle. Several
 * phases deliberately fall through so one frame can perform the next setup.
 * Slot 12 begins at $01F1FA and reuses the standard frame pipeline.
 */
SmasherChallengeBriefing_AwaitRescuePlea:
    tst.l  FrontEndTextRequestAndActive.w
    beq.opt  SmasherChallengeBriefing_AdvanceToYellowKidnapping
    rts
SmasherChallengeBriefing_AdvanceToYellowKidnapping:
    move.w  #SmasherPresentation_YellowKidnapping, GameStateAuxiliaryState.w
    jsr  TextPlane_ClearRowsEA00_ED80.l
    move.w  #TextSelector_YellowKidnapping, FrontEndTextRequest.w
    move.w  #SelectionP1Mode_TextGate, FrontEndP1DisplayRequestedMode.w
    rts
SmasherChallengeBriefing_AwaitYellowKidnapping:
    tst.l  FrontEndTextRequestAndActive.w
    beq.opt  SmasherChallengeBriefing_AdvanceToSmasherChallengeScene
    rts
SmasherChallengeBriefing_AdvanceToSmasherChallengeScene:
    move.w  #SmasherPresentation_ChallengeScene, GameStateAuxiliaryState.w
    move.w  #SelectionP1Mode_TextGate, FrontEndP1DisplayRequestedMode.w
    move.w  #StageMonitorMode_TransitionA, d0
    bsr.w  SmasherChallengeBriefing_RequestMonitorMode
SmasherChallengeBriefing_AwaitSmasherChallengeScene:
    tst.l  StageSelectMonitor0Modes.w
    beq.opt  SmasherChallengeBriefing_AdvanceToSmasherChallengeDialogue
    rts
SmasherChallengeBriefing_AdvanceToSmasherChallengeDialogue:
    move.w  #SmasherPresentation_ChallengeDialogue, GameStateAuxiliaryState.w
    jsr  TextPlane_ClearRowsEA00_ED80.l
    move.w  #TextSelector_SmasherChallenge, FrontEndTextRequest.w
    move.w  #StageMonitorMode_Highlight, d0
    bsr.w  SmasherChallengeBriefing_RequestMonitorMode
SmasherChallengeBriefing_AwaitSmasherChallengeDialogue:
    tst.l  FrontEndTextRequestAndActive.w
    beq.opt  SmasherChallengeBriefing_AdvanceToFinalAppealScene
    rts
SmasherChallengeBriefing_AdvanceToFinalAppealScene:
    move.w  #SmasherPresentation_FinalAppealScene, GameStateAuxiliaryState.w
    move.w  #StageMonitorMode_TransitionB, d0
    bsr.w  SmasherChallengeBriefing_RequestMonitorMode
SmasherChallengeBriefing_AwaitFinalAppealScene:
    tst.l  StageSelectMonitor0Modes.w
    beq.opt  SmasherChallengeBriefing_AdvanceToFinalAppeal
    rts
SmasherChallengeBriefing_AdvanceToFinalAppeal:
    move.w  #SmasherPresentation_FinalAppeal, GameStateAuxiliaryState.w
    move.w  #StageMonitorMode_Hide, d0
    bsr.w  SmasherChallengeBriefing_RequestMonitorMode
    jsr  TextPlane_ClearRowsEA00_ED80.l
    move.w  #TextSelector_SaveYellowAppeal, FrontEndTextRequest.w
    move.w  #SelectionP1Mode_TextGate, FrontEndP1DisplayRequestedMode.w
SmasherChallengeBriefing_AwaitFinalAppealCompletion:
    tst.l  FrontEndTextRequestAndActive.w
    beq.w  SmasherChallengeBriefing_BeginExitTransition
    rts
/* Run a complete Spaceflight briefing frame: ship controls, then the two-player
 * satellite arrangement demonstration when both players are active. Action
 * confirmation belongs to the arrangement phase; no global Start skip.
 * @input StageSelect_Load's $14 route; primary $00/$04/$08; presentation
 *        $00/$04/$08/$0C/$10/$14/$18; valid text/monitor request+active pairs
 * @trash D0-D7 A0-A6
 * @effect Shared frame pipeline above, arrangement/text/display/monitor
 *         requests, scratch SAT, sound/DMA queues and VDP scroll/text writes.
 *         Exit disables display and publishes Stage Entry; next loader retires.
 * @note SP balanced. Shared services retain their own SR contracts; final
 *       NZVC/X are from the wrapping WORD increment of SceneFrameCounter. */
SpaceflightBriefing_Update:
    jsr  Gameplay_ApplyRecordMotion.l
    jsr  SceneScroll_IntegrateCoordinates.l
    jsr  ObjectCollision_RunFrame.l
    jsr  SpriteRenderer_BeginFrame.l
    jsr  Gameplay_ResetActiveRecordList.l
    jsr  PlayerRecordScheduler_UpdateBothPlayers.l
    jsr  AuxiliaryRecordPools_Update.l
    bsr.opt  SpaceflightBriefing_DispatchPhase
    jsr  ObjectRecordPools_UpdateAndBuildActiveList.l
    jsr  Gameplay_FinalizeActiveRecordList.l
    bsr.w  GameState_UpdateTextPlaneVerticalOffset
    jsr  PlayerHud_UpdatePlayers.l
    jsr  Gameplay_UpdateAlternatingScreenOffsets.l
    jsr  SpriteRenderer_BuildFrame.l
    jsr  SceneScroll_UpdateAndUpload.l
    addq.w  #0x1, SceneFrameCounter.w
    rts
SpaceflightBriefing_DispatchPhase:
    move.w  GameStateSubstate.w, d0
    movea.l  SpaceflightBriefing_PhaseTable(pc, d0.w), a0
    jmp  (a0)

/*
 * Three primary phases selected by byte offsets $00/$04/$08.
 */
SpaceflightBriefing_PhaseTable:
    .4byte  SpaceflightBriefing_WaitForPalette
    .4byte  SpaceflightBriefing_RunArrangementDemonstration
    .4byte  SpaceflightBriefing_ExitToStageEntry

/*
 * The entry phase waits for palette completion, then tail-dispatches the
 * seven-phase presentation sequence. The code at $01F284 is also a shared return
 * target from the final presentation phase.
 */
SpaceflightBriefing_WaitForPalette:
    tst.w  PaletteTransitionStep.w
    beq.opt  SpaceflightBriefing_InitializeSequence
    rts
SpaceflightBriefing_InitializeSequence:
    move.w  #SpaceflightBriefingPhase_ArrangementDemo, GameStateSubstate.w
    clr.w  GameStateAuxiliaryState.w
SpaceflightBriefing_RunArrangementDemonstration:
    bra.opt  SpaceflightBriefing_DispatchPresentationPhase
SpaceflightBriefing_BeginExitTransition:
    move.w  #SpaceflightBriefingPhase_Exit, GameStateSubstate.w
    move.b  #Sound_FadeOut, d0
    jsr  SoundCommandQueue_Enqueue.l
    move.w  #0x200, PaletteTransitionStep.w
    clr.w  PaletteTransitionLevel.w
    rts
SpaceflightBriefing_ExitToStageEntry:
    tst.w  PaletteTransitionStep.w
    bne.opt  SpaceflightBriefing_ExitReturn
    tst.w  PaletteTransitionLevel.w
    beq.opt  SpaceflightBriefing_ExitReturn
    bclr  #VDP_Mode2_DisplayEnabledBit, VdpRegisterCache_Mode2Value.w
    clr.b  DisplayUpdatesEnabled.w
    move.w  #GameState_StageEntry, GameStateTableOffset.w
    clr.w  GameStateSubstate.w
SpaceflightBriefing_ExitReturn:
    rts
SpaceflightBriefing_DispatchPresentationPhase:
    move.w  GameStateAuxiliaryState.w, d0
    movea.l  SpaceflightBriefing_PresentationPhaseTable(pc, d0.w), a0
    jmp  (a0)

/*
 * Text selectors $28/$2C explain the spaceship controls. Selectors $30/$34
 * explain the two-player satellite controls; the intervening phases arrange
 * the four demonstration records before entering the spaceflight stage.
 * Seven presentation phases selected through GameStateAuxiliaryState.
 */
SpaceflightBriefing_PresentationPhaseTable:
    .4byte  SpaceflightBriefing_ShowShipControls
    .4byte  SpaceflightBriefing_ShowSatelliteControls
    .4byte  SpaceflightBriefing_StartFormationDemo
    .4byte  SpaceflightBriefing_RepositionFormationDemo
    .4byte  SpaceflightBriefing_AwaitArrangementSelection
    .4byte  SpaceflightBriefing_AwaitArrangementPrompt
    .4byte  SpaceflightBriefing_AwaitArrangementConfirmation

/*
 * Wait on text/monitor request+active pairs, sample player input,
 * append four native eight-byte SAT rows, and eventually enter the
 * common palette-exit code above.
 */
SpaceflightBriefing_ShowShipControls:
    move.w  #SpaceflightPresentation_AwaitShipControls, GameStateAuxiliaryState.w
    jsr  TextPlane_ClearRowsEA00_ED80.l
    move.w  #TextSelector_ShipControls, FrontEndTextRequest.w
    move.w  #SelectionP1Mode_TextGate, FrontEndP1DisplayRequestedMode.w
SpaceflightBriefing_ShowSatelliteControls:
    tst.l  FrontEndTextRequestAndActive.w
    bne.w  SpaceflightBriefing_ReturnFromPresentationPhase
    cmpi.b  #ActivePlayerBothMask, ActivePlayerMask.w
    bne.w  SpaceflightBriefing_ExitFromPresentation
    move.w  #SpaceflightPresentation_AwaitSatelliteControls, GameStateAuxiliaryState.w
    jsr  TextPlane_ClearRowsEA00_ED80.l
    move.w  #TextSelector_SatelliteControls, FrontEndTextRequest.w
    move.w  #SelectionP1Mode_TextGate, FrontEndP1DisplayRequestedMode.w
SpaceflightBriefing_StartFormationDemo:
    tst.l  FrontEndTextRequestAndActive.w
    beq.opt  SpaceflightBriefing_AdvanceToFormationReposition
    rts
SpaceflightBriefing_AdvanceToFormationReposition:
    move.w  #SpaceflightPresentation_RepositionFormation, GameStateAuxiliaryState.w
    move.w  #StageMonitorMode_TransitionA, StageSelectMonitor1Modes.w
    move.w  #StageMonitorMode_TransitionA, StageSelectMonitor2Modes.w
SpaceflightBriefing_RepositionFormationDemo:
    tst.l  StageSelectMonitor1Modes.w
    beq.opt  SpaceflightBriefing_AdvanceToArrangementSelection
    rts
SpaceflightBriefing_AdvanceToArrangementSelection:
    move.w  #SpaceflightPresentation_ChooseArrangement, GameStateAuxiliaryState.w
    move.w  #StageMonitorMode_Inactive, StageSelectMonitor1Modes.w
    move.w  #StageMonitorMode_Inactive, StageSelectMonitor2Modes.w
    clr.w  PlayerPairArrangementOffset.w
SpaceflightBriefing_AwaitArrangementSelection:
    bsr.w  GameState_CollectActivePlayerFlags
    andi.b  #PadButton_ActionByteMask, d0
    bne.opt  SpaceflightBriefing_CommitArrangement
    bsr.opt  SpaceflightBriefing_ToggleArrangement
    bra.opt  SpaceflightBriefing_AppendArrangementSprites
SpaceflightBriefing_CommitArrangement:
    move.w  #SpaceflightPresentation_AwaitMonitorTransition, GameStateAuxiliaryState.w
    move.w  #StageMonitorMode_TransitionB, StageSelectMonitor1Modes.w
    move.w  #StageMonitorMode_TransitionB, StageSelectMonitor2Modes.w
SpaceflightBriefing_AwaitArrangementPrompt:
    tst.l  StageSelectMonitor1Modes.w
    beq.opt  SpaceflightBriefing_ShowArrangementPrompt
    rts
SpaceflightBriefing_ShowArrangementPrompt:
    move.w  #SpaceflightPresentation_AwaitConfirmationText, GameStateAuxiliaryState.w
    move.w  #StageMonitorMode_Hide, StageSelectMonitor1Modes.w
    move.w  #StageMonitorMode_Hide, StageSelectMonitor2Modes.w
    jsr  TextPlane_ClearRowsEA00_ED80.l
    move.w  #SelectionP1Mode_TextGate, FrontEndP1DisplayRequestedMode.w
    tst.w  PlayerPairArrangementOffset.w
    bne.opt  SpaceflightBriefing_ShowAlternateArrangementPrompt
    move.w  #TextSelector_ArrangementPrompt, FrontEndTextRequest.w
    bra.opt  SpaceflightBriefing_AwaitArrangementConfirmation
SpaceflightBriefing_ShowAlternateArrangementPrompt:
    move.w  #TextSelector_AlternateArrangementPrompt, FrontEndTextRequest.w
SpaceflightBriefing_AwaitArrangementConfirmation:
    tst.l  FrontEndTextRequestAndActive.w
    beq.opt  SpaceflightBriefing_ExitFromPresentation
SpaceflightBriefing_ReturnFromPresentationPhase:
    rts
SpaceflightBriefing_ExitFromPresentation:
    bra.w  SpaceflightBriefing_BeginExitTransition
SpaceflightBriefing_ToggleArrangement:
    move.b  Controller1_Pressed.w, d0
    or.b  Controller2_Pressed.w, d0
    andi.b  #PadButton_HorizontalMask, d0
    beq.opt  SpaceflightBriefing_ReturnAfterArrangementToggle
    eori.w  #0x4, PlayerPairArrangementOffset.w
SpaceflightBriefing_ReturnAfterArrangementToggle:
    rts
/* Four SAT pieces depict the chosen two-player arrangement. Append through
 * the raw renderer, then request complementary modes on the two demo monitors.
 * @input PlayerPairArrangementOffset $00/$04; initialized renderer frame state
 * @trash D0-D2 D4 A0-A4
 * @preserve D3 D5-D7 A5-A6
 * @effect Scratch/SAT/frame bookkeeping, monitor 1/2 requests; no queue/ports.
 * @note Upper SR retained, NZVC=0 and X=0. SAT capacity can truncate output. */
SpaceflightBriefing_AppendArrangementSprites:
    lea.l  SelectionRawSatScratch.w, a0
    movea.w  a0, a1
    move.l  #0xF205E0, d2
    clr.w  d0
    move.w  #0x3, d1
SpaceflightBriefing_BuildArrangementSpriteLoop:
    move.l  d2, (a1)+
    move.w  SpaceflightBriefing_ArrangementSpriteColumns(pc, d0.w), (a1)+
    move.w  SpaceflightBriefing_ArrangementSpriteColumns+8(pc, d0.w), (a1)+
    addq.w  #0x2, d0
    dbra  d1, SpaceflightBriefing_BuildArrangementSpriteLoop
    move.w  #0xFFFF, (a1)
    jsr  SpriteRenderer_AppendRawEntries.l
    move.w  PlayerPairArrangementOffset.w, d0
    bne.opt  SpaceflightBriefing_AssignAlternateRecordModes
    move.w  #StageMonitorMode_Hide, StageSelectMonitor1Modes.w
    move.w  #StageMonitorMode_Inactive, StageSelectMonitor2Modes.w
    rts
SpaceflightBriefing_AssignAlternateRecordModes:
    move.w  #StageMonitorMode_Inactive, StageSelectMonitor1Modes.w
    move.w  #StageMonitorMode_Hide, StageSelectMonitor2Modes.w
    rts

/*
 * Four tile-attribute words followed by four SAT X coordinates. The builder
 * supplies Y=$F2 and size/priority-bucket=$05E0 (bucket byte $E0, not a link).
 */
SpaceflightBriefing_ArrangementSpriteColumns:
    .2byte  0x86C0,0x86C8,0x86C4,0x86C8,0x00EC,0x00FC,0x0134,0x0144

/*
 * These are partial presets, not full record constructors: neither helper
 * clears/publishes request, active selector, script cursor or delay. Scene
 * reset owns the cleared storage; prompts publish requests separately.
 * The selection screens use two concrete text-script record presets. The
 * standard selection preset leaves glyph notifications disabled; briefing
 * scenes enable command $AD in the glyph-notification byte. The following
 * helper updates a display word, and the final routine copies three words into
 * a strided RAM destination while preserving their packed source order.
 */
GameState_InitializeSelectionTextScriptRecord:
    move.w  #ObjectSelector_TextScriptRecord, recType(a0)
    clr.w  TextScriptRecord_LifecyclePhase(a0)
    move.w  #0x200|VDP_TilePriority, recTileAttributes(a0)
    move.w  #0x4, TextScriptRecord_DelaySkipThreshold(a0)
    move.w  #0x120, recScreenX(a0)
    move.w  #0x144, recScreenY(a0)
    clr.b  TextScriptRecord_GlyphNotificationCommand(a0)
    move.b  #TextScript_InputPollEnable, TextScriptRecord_InputPollingFlagsByte(a0)
    rts
GameState_InitializeBriefingTextScriptRecord:
    move.w  #ObjectSelector_TextScriptRecord, recType(a0)
    clr.w  TextScriptRecord_LifecyclePhase(a0)
    move.w  #0x200|VDP_TilePriority, recTileAttributes(a0)
    move.w  #0x4, TextScriptRecord_DelaySkipThreshold(a0)
    move.w  #0x120, recScreenX(a0)
    move.w  #0x144, recScreenY(a0)
    move.b  #TextScript_GlyphNotificationSound, TextScriptRecord_GlyphNotificationCommand(a0)
    move.b  #TextScript_InputPollEnable, TextScriptRecord_InputPollingFlagsByte(a0)
    rts
/*
 * Keep Plane B aligned four pixels below the current text-script line offset.
 */
GameState_UpdateTextPlaneVerticalOffset:
    move.w  TextLineVerticalOffset.w, d0
    addi.w  #0x4, d0
    move.w  d0, SceneCamera_PlaneB_Y.w
    rts
GameState_InitializeSharedPaletteTail:
/*
 * Mirror three colours into matching positions near the end of the current
 * and target palette buffers so subsequent fades begin from the same palette state.
 */
    lea.l  CurrentPaletteBuffer+PaletteBuffer_Line3Color9Offset, a0
    lea.l  GameStateSharedPaletteTailWords(pc), a1
    vanilla_nop
    move.w  #0x2, d0
GameState_CopySharedPaletteTailLoop:
    move.w  (a1), PaletteBuffer_TargetMirrorOffset(a0)
    move.w  (a1)+, (a0)+
    dbra  d0, GameState_CopySharedPaletteTailLoop
    rts

/*
 * Three source colours copied into both palette buffers by the helper above.
 */
GameStateSharedPaletteTailWords:
    .2byte  0x008A,0x00EE,0x0046
