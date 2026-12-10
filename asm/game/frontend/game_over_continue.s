/* MODULE OWNERSHIP */
/* @module game_over_continue $01FBEE $0200AC */
/* @region m68k_code game_over_continue_dispatch $01FBEE $01FCAA */
/* @region m68k_code game_over_continue_update $01FCAA $01FD22 */
/* @region m68k_code game_over_continue_post_selection_frame $01FD22 $01FD62 */
/* @region m68k_code game_over_continue_exit_controller $01FD62 $01FD94 */
/* @region m68k_code game_over_continue_draw_game_over_tail $01FD94 $01FD98 */
/* @region m68k_code game_over_continue_resume_stage $01FD98 $01FDB2 */
/* @region m68k_code game_over_continue_return_to_title $01FDB2 $01FDD2 */
/* @region structured_data game_over_continue_background_commands $01FDD2 $01FDF4 */
/* @region pointer_table game_over_continue_palette_pointers $01FDF4 $01FE04 */
/* @region m68k_code game_over_continue_toggle_choice $01FE04 $01FE26 */
/* @region m68k_code game_over_continue_update_palette_flash $01FE26 $01FE72 */
/* @region m68k_code game_over_continue_update_cursor_flash $01FE72 $01FEB6 */
/* @region m68k_code game_over_continue_apply_theme_palette $01FEB6 $01FF3C */
/* @region m68k_code game_over_continue_position_cursor $01FF3C $01FF4E */
/* @region structured_data game_over_continue_cursor_x_positions $01FF4E $01FF52 */
/* @region structured_data game_over_continue_cursor_y_positions $01FF52 $01FF56 */
/* @region m68k_code game_over_continue_draw_prompt $01FF56 $01FFA6 */
/* @region pointer_table game_over_continue_prompt_glyph_pointers $01FFA6 $01FFCE */
/* @region structured_data game_over_continue_prompt_tiles $01FFCE $01FFEA */
/* @region structured_data game_over_continue_prompt_x_positions $01FFEA $020006 */
/* @region structured_data game_over_continue_prompt_y_positions $020006 $020022 */
/* @region m68k_code game_over_continue_draw_game_over $020022 $020070 */
/* @region pointer_table game_over_continue_game_over_glyph_pointers $020070 $02008C */
/* @region structured_data game_over_continue_game_over_tiles $02008C $02009C */
/* @region structured_data game_over_continue_game_over_x_positions $02009C $0200AC */
/* @external SharedGlyph_C $0D4020 */
/* @external SharedGlyph_I $0D432C */
/* @external SharedGlyph_N $0D45B6 */
/* @external SharedGlyph_O $0D4638 */
/* @external SharedGlyph_QTail $0D4C50 */
/* @external SharedGlyph_S $0D4840 */
/* @external SharedGlyph_T $0D48C2 */
/* @external SharedGlyph_U $0D4944 */
/* @external SharedGlyph_Y $0D4B4C */
/* @external GameOverContinue_TileBitstream $080692 */
/* @external LateGameEmptyObjectPlacementList $01B45A */
/* @external Gameplay_ApplyRecordMotion $01F6F6 */
/* @external Gameplay_FinalizeActiveRecordList $01F66E */
/* @external Gameplay_ResetActiveRecordList $01F65E */
/* @external ImmediateCommandInterpreter_Run $0022DE */
/* @external Menu_InitializeVScrollDmaPattern $020172 */
/* @external OptionsGameOver_PlaneATilemapStream $080B66 */
/* @external PaletteLoader_LoadFourLines $001BE4 */
/* @external PlayerSelect_RestoreSelectionRecords $00ED90 */
/* @external SceneScroll_IntegrateCoordinates $00A630 */
/* @external SceneScroll_UpdateBuffersAndStreamEdges $00A37A */
/* @external SharedGlyph_A $0D3F1C */
/* @external SharedGlyph_E $0D4124 */
/* @external SharedGlyph_G $0D4228 */
/* @external SharedGlyph_M $0D4534 */
/* @external SharedGlyph_R $0D47BE */
/* @external SharedGlyph_V $0D49C6 */
/* @external SharedPlayerSpriteTiles_VRAM6B60 $0F2FC2 */
/* @external SharedTextFontTiles_VRAMF680 $0D6650 */
/* @external GameOverContinue_PaletteLine0 $0BBB0C */
/* @external GameOverContinue_PaletteLine1 $0BBBCC */
/* @external Shared_PaletteLine2 $0BBEAC */
/* @external Startup_PaletteLine1 $0BBB4C */
/* @external SoundCommandQueue_Enqueue $003196 */
/* @external SpriteRenderer_AppendRawEntries $00222C */
/* @external SpriteRenderer_BeginFrame $001E6E */
/* @external SpriteRenderer_BuildFrame $001C32 */
/* @external StageEntry_PrepareTransition $002A12 */
/* @external TitleMenu_LoadAuxTilesIfEnabled $01B7EA */
/* @external ObjectRecordPools_UpdateAndBuildActiveList $01ABC8 */
/* @external PlayerRecordScheduler_UpdateBothPlayers $00F0E2 */
/* @external VdpDmaQueue_AppendLengthPrefixedTransfer $001B86 */
/* END MODULE OWNERSHIP */
/*
 * GAME OVER / CONTINUE state (game-state table slot 15, offset $003C).
 *
 * The state owns the background command list and palette also used by OPTIONS.
 * CONTINUE? presents YES/NO choices: resume selected-stage entry or hold GAMEOVER
 * before the SEGA/title sequence. The text names
 * are proven by composing the referenced four-tile glyph resources and then
 * following the tile, X, and Y tables used to build the raw SAT records.
 */

    .section .rom.game_over_continue,"ax",@progbits

    .global GameOverContinue_Dispatch
    .global GameOverContinue_BackgroundCommands
    .global GameOverContinue_PalettePointers
    .global GameOverContinue_UpdatePaletteFlash

    .extern SharedGlyph_C
    .extern SharedGlyph_I
    .extern SharedGlyph_N
    .extern SharedGlyph_O
    .extern SharedGlyph_QTail
    .extern SharedGlyph_S
    .extern SharedGlyph_T
    .extern SharedGlyph_U
    .extern SharedGlyph_Y
    .extern GameOverContinue_TileBitstream
    .extern LateGameEmptyObjectPlacementList
    .extern Gameplay_ApplyRecordMotion
    .extern Gameplay_FinalizeActiveRecordList
    .extern Gameplay_ResetActiveRecordList
    .extern ImmediateCommandInterpreter_Run
    .extern Menu_InitializeVScrollDmaPattern
    .extern OptionsGameOver_PlaneATilemapStream
    .extern PaletteLoader_LoadFourLines
    .extern PlayerSelect_RestoreSelectionRecords
    .extern SceneScroll_IntegrateCoordinates
    .extern SceneScroll_UpdateBuffersAndStreamEdges
    .extern SharedGlyph_A
    .extern SharedGlyph_E
    .extern SharedGlyph_G
    .extern SharedGlyph_M
    .extern SharedGlyph_R
    .extern SharedGlyph_V
    .extern SharedPlayerSpriteTiles_VRAM6B60
    .extern SharedTextFontTiles_VRAMF680
    .extern GameOverContinue_PaletteLine0
    .extern GameOverContinue_PaletteLine1
    .extern Shared_PaletteLine2
    .extern Startup_PaletteLine1
    .extern SoundCommandQueue_Enqueue
    .extern SpriteRenderer_AppendRawEntries
    .extern SpriteRenderer_BeginFrame
    .extern SpriteRenderer_BuildFrame
    .extern StageEntry_PrepareTransition
    .extern TitleMenu_LoadAuxTilesIfEnabled
    .extern ObjectRecordPools_UpdateAndBuildActiveList
    .extern PlayerRecordScheduler_UpdateBothPlayers
    .extern VdpDmaQueue_AppendLengthPrefixedTransfer

#include "../../gnu/hardware/vdp.inc"
    .include "../../gnu/game_ram.inc"
    .include "../../gnu/game/frontend.inc"
    .include "../../gnu/hardware/input.inc"
    .include "../../gnu/command_format.inc"
    .include "../../gnu/objects/record_fields.inc"
    .include "../../gnu/objects/render_fields.inc"
    .include "../../gnu/objects/selectors.inc"
    .include "../../gnu/sprite_formats.inc"
    .include "../../gnu/sound/sound_control.inc"

    /* Fixed C980 is repurposed as the menu cursor, not a character display. */
    .equ ContinueCursorState, FixedRecordC980+recState
    .equ ContinueCursorControl, FixedRecordC980+recRenderState
    .equ ContinueCursorX, FixedRecordC980+recScreenX
    .equ ContinueCursorY, FixedRecordC980+recScreenY
    .equ ContinueRawSpriteList, SceneFrameScratchA100
    .equ ContinueGlyphVram, 0xB800
    .equ ContinuePromptGlyphCount, 10
    .equ ContinuePromptSpriteCount, 14
    .equ ContinueGameOverGlyphCount, 7
    .equ ContinueGameOverSpriteCount, 8
    .equ ContinueGameOverHold, 0x0200
    .equ MenuThemeColor1, CurrentPaletteBuffer+0x22
    .equ MenuThemeColor2, CurrentPaletteBuffer+0x24
    .equ MenuThemeColor3, CurrentPaletteBuffer+0x26
    .equ MenuThemeColor12, CurrentPaletteBuffer+0x38
    .equ MenuThemeColor13, CurrentPaletteBuffer+0x3A
    .equ MenuThemeColor14, CurrentPaletteBuffer+0x3C
    .equ MenuThemeColor15, CurrentPaletteBuffer+0x3E
    .equ MenuThemeColor1Target, TargetPaletteBuffer+0x22
    .equ MenuThemeColor2Target, TargetPaletteBuffer+0x24
    .equ MenuThemeColor3Target, TargetPaletteBuffer+0x26
    .equ MenuThemeColor12Target, TargetPaletteBuffer+0x38
    .equ MenuThemeColor13Target, TargetPaletteBuffer+0x3A
    .equ MenuThemeColor14Target, TargetPaletteBuffer+0x3C
    .equ MenuThemeColor15Target, TargetPaletteBuffer+0x3E

/*
 * Slot 15: Setup -> Choose; YES returns via Stage Entry, NO -> GameOver -> SEGA.
 * Valid substates are 0/4/8. Signed (substate-4) routing is unchecked, not a table.
 * Setup resets the scene while preserving route/options and player extensions,
 * installs only the cursor selector/phase, clears flash pairs and defaults to YES.
 * Setup falls through into the first choice frame; there is no extra wait phase.
 * @trash D0 D1 D2 D3 D4 D5 D6 D7 A0 A1 A2 A3 A4 A5 A6
 * @effect Setup clears scene/VDP state, polls input/Z80 bus, loads resources/palettes.
 * @effect Frame applies motion, integrates cameras, updates players/UI/objects,
 *         builds SAT/scroll staging and map/DMA descriptors, then advances scene time.
 * @note Needs normal VBlank/reset, saved mode/loadouts and sufficient DMA/SAT arenas.
 *       CCR is not a result; SR follows shared reset/command/player/renderer services.
 *       Object handlers own their transitive effects; no complete-program bound.
 *       GameStateCountdown decrements in the outer dispatcher, not this handler.
 * @evidence Confirmed
 */
GameOverContinue_Dispatch:
    move.w  GameStateSubstate.w, d0
    subq.w  #ContinuePhase_Choose, d0
    beq.ps  GameOverContinue_RunChoiceFrame
    bpl.w  GameOverContinue_PostSelectionFrame
    jsr  StageEntry_PrepareTransition.l
    move.b  #Song_Continue, DeferredSoundCommand.w
    move.w  #0x12, DeferredSoundDelay.w
    lea.l  GameOverContinue_BackgroundCommands(pc), a0
    .if GH_PERF == 0
    nop
    .endif
    jsr  ImmediateCommandInterpreter_Run.l
    /* Nonnegative ConsoleVersion overlays five life-label tiles at $FC00,
     * replacing that part of the shared $F680 font upload. */
    jsr  TitleMenu_LoadAuxTilesIfEnabled.l
    lea.l  GameOverContinue_PalettePointers(pc), a0
    .if GH_PERF == 0
    nop
    .endif
    jsr  PaletteLoader_LoadFourLines.l
    bsr.w  Menu_InitializeVScrollDmaPattern
    move.w  #ObjectSelector_MenuCursorP1, FixedRecordC980.w
    clr.w  ContinueCursorState.w
    move.l  #LateGameEmptyObjectPlacementList, ObjectPlacementListCursor.w
    clr.w  MenuColor15FlashPhase.w
    clr.w  MenuThemeFlashPhase.w
    clr.w  MenuSelectionOffset.w /* ContinueChoice_Yes */
    addq.w  #0x4, GameStateSubstate.w
    bset  #VDP_Mode2_DisplayEnabledBit, VdpRegisterCache_Mode2Value.w
    move.b  #0x80, DisplayUpdatesEnabled.w
    move.w  #0xFE00, PaletteTransitionStep.w
    move.w  #PaletteTransition_FullyFadedLevel, PaletteTransitionLevel.w
GameOverContinue_RunChoiceFrame:
    jsr  Gameplay_ApplyRecordMotion.l
    jsr  SceneScroll_IntegrateCoordinates.l
    jsr  SpriteRenderer_BeginFrame.l
    jsr  Gameplay_ResetActiveRecordList.l
    jsr  PlayerRecordScheduler_UpdateBothPlayers.l
    bsr.ps  GameOverContinue_Update
    jsr  ObjectRecordPools_UpdateAndBuildActiveList.l
    jsr  Gameplay_FinalizeActiveRecordList.l
    jsr  SpriteRenderer_BuildFrame.l
    jsr  SceneScroll_UpdateBuffersAndStreamEdges.l
    addq.w  #0x1, SceneFrameCounter.w
    rts

/*
 * Active fades draw without input. Step zero with nonzero level resumes before
 * any input test. Otherwise OR both controllers' pressed bytes, toggle once for
 * ANY direction (even opposing inputs), then confirm the resulting choice with
 * A/B/C/Start. Held input and ActivePlayerMask do not gate this menu.
 * @trash D0 D1 D2 D3 D4 D7 A0 A1 A2 A3 A4 A5
 * @effect Cursor position, glyph DMA/SAT and flash palettes, or choice/route writes.
 * @note Full SR upper bits retained, SP balanced; CCR/X branch-dependent.
 *       No immediate hardware writes. Requires menu choice 0/2 and render arenas.
 */
GameOverContinue_Update:
    tst.w  PaletteTransitionStep.w
    bne.ps  GameOverContinue_DrawPromptAndCursor
    tst.w  PaletteTransitionLevel.w
    bne.w  GameOverContinue_ResumeStage
    bsr.w  GameOverContinue_ToggleChoice
    move.b  Controller1_Pressed.w, d0
    or.b  Controller2_Pressed.w, d0
    andi.b  #PadButton_ActionByteMask, d0
    beq.ps  GameOverContinue_DrawPromptAndCursor
    tst.w  MenuSelectionOffset.w
    bne.ps  GameOverContinue_ConfirmNo
    move.b  #Sfx_MenuAccept, d0
    jsr  SoundCommandQueue_Enqueue.l
    move.b  #Sound_FadeOut, DeferredSoundCommand.w
    move.w  #0x1, DeferredSoundDelay.w
    move.w  #0x200, PaletteTransitionStep.w
    clr.w  PaletteTransitionLevel.w
GameOverContinue_DrawPromptAndCursor:
    bsr.w  GameOverContinue_PositionCursor
    bsr.w  GameOverContinue_DrawPrompt
    bra.w  GameOverContinue_UpdatePaletteFlash
GameOverContinue_ConfirmNo:
/*
 * NO advances to the timed GAMEOVER substate. YES instead begins the
 * palette transition above and resumes selected-stage entry when it ends.
 */
    move.b  #Song_GameOver, DeferredSoundCommand.w
    move.w  #0x12, DeferredSoundDelay.w
    bset  #RecControl_RetireBit, ContinueCursorControl.w
    move.w  #ContinueGameOverHold, GameStateCountdown.w
    addq.w  #0x4, GameStateSubstate.w
    bra.ps  GameOverContinue_DrawGameOverTail

GameOverContinue_PostSelectionFrame:
    jsr  Gameplay_ApplyRecordMotion.l
    jsr  SceneScroll_IntegrateCoordinates.l
    jsr  SpriteRenderer_BeginFrame.l
    jsr  Gameplay_ResetActiveRecordList.l
    jsr  PlayerRecordScheduler_UpdateBothPlayers.l
    bsr.ps  GameOverContinue_ExitController
    jsr  ObjectRecordPools_UpdateAndBuildActiveList.l
    jsr  Gameplay_FinalizeActiveRecordList.l
    jsr  SpriteRenderer_BuildFrame.l
    jsr  SceneScroll_UpdateBuffersAndStreamEdges.l
    addq.w  #0x1, SceneFrameCounter.w
    rts

/*
 * Fades preempt input/timer tests. Step zero with nonzero level exits to SEGA;
 * otherwise Start exits directly, even with time left. Timer zero begins fade
 * and still draws this call. Nonzero words, including negative ones, keep drawing.
 * @trash D0 D1 D2 D3 D4 D7 A0 A1 A2 A3 A4
 * @effect GAMEOVER glyph DMA/SAT, fade start, or SEGA publication/display disable.
 * @note No immediate hardware writes; upper SR retained, SP balanced, CCR/X vary.
 */
GameOverContinue_ExitController:
    tst.w  PaletteTransitionStep.w
    bne.ps  GameOverContinue_DrawGameOverTail
    tst.w  PaletteTransitionLevel.w
    bne.ps  GameOverContinue_ReturnToTitle
    move.b  Controller1_Pressed.w, d0
    or.b  Controller2_Pressed.w, d0
    btst  #PadButton_StartBit, d0
    bne.ps  GameOverContinue_ReturnToTitle
    tst.w  GameStateCountdown.w
    bne.ps  GameOverContinue_DrawGameOverTail
    move.w  #0x200, PaletteTransitionStep.w
    clr.w  PaletteTransitionLevel.w

GameOverContinue_DrawGameOverTail:
    bra.w  GameOverContinue_DrawGameOver

/*
 * YES disables display updates, selects Stage Entry and rebuilds the player(s)
 * from saved title mode/loadouts. Selection, all seven persistent options and
 * completed-stage mask survive; the shared restore resets active scores/selection
 * fields, sets HUD phase $0C and increments each restored transition field.
 * @trash D0 A5
 * @effect Display disabled; Stage Entry/substate zero published; active players restored.
 * @note Valid saved modes 0/4/8. Other values follow unchecked signed subtraction.
 *       SP/upper SR preserved; CCR/X from the last restored transition increment.
 */
GameOverContinue_ResumeStage:
    bclr  #VDP_Mode2_DisplayEnabledBit, VdpRegisterCache_Mode2Value.w
    clr.b  DisplayUpdatesEnabled.w
    move.w  #GameState_StageEntry, GameStateTableOffset.w
    clr.w  GameStateSubstate.w
    jmp  PlayerSelect_RestoreSelectionRecords.l

/*
 * GAMEOVER Start/fade completion selects SEGA, not the title handler directly.
 * Disable display updates and clear substate; the SEGA flow later owns title entry.
 * @trash D0
 * @effect Queues sound $F6, disables display updates, publishes SEGA/substate zero.
 * @note D0.b=$F6 on sound store, zero on full queue; upper 24 bits retained.
 *       NZVC=4 and entering X retained.
 *       GP except D0 and upper SR preserved, SP balanced; no hardware writes.
 */
GameOverContinue_ReturnToTitle:
    move.b  #Sound_FadeOut, d0
    jsr  SoundCommandQueue_Enqueue.l
    bclr  #VDP_Mode2_DisplayEnabledBit, VdpRegisterCache_Mode2Value.w
    clr.b  DisplayUpdatesEnabled.w
    move.w  #GameState_SegaLogo, GameStateTableOffset.w
    clr.w  GameStateSubstate.w
    rts

GameOverContinue_BackgroundCommands:
/*
 * Four records accepted by the shared command interpreter:
 * 71-tile Game Over / Continue bitstream -> VRAM $0020
 */
    .2byte  CommandOpcode_BitstreamToVram
    .4byte  GameOverContinue_TileBitstream
    .2byte  0x0020
/*
 * shared player sprites -> VRAM $8000
 */
    .2byte  CommandOpcode_BitstreamToVram
    .4byte  SharedPlayerSpriteTiles_VRAM6B60
    .2byte  0x8000
/*
 * shared text font -> VRAM $F680
 */
    .2byte  CommandOpcode_BitstreamToVram
    .4byte  SharedTextFontTiles_VRAMF680
    .2byte  0xF680
/*
 * shared 64x28 Plane-A tilemap
 * source $080B66..$080E86, destination VRAM $E000
 */
    .2byte  CommandOpcode_ByteTokensToVram
    .4byte  OptionsGameOver_PlaneATilemapStream
    .2byte  0xE000
    .2byte  CommandList_End

GameOverContinue_PalettePointers:
/*
 * The same four palette-line sources are reused by OPTIONS.
 */
    .4byte  GameOverContinue_PaletteLine0
    .4byte  GameOverContinue_PaletteLine1
    .4byte  Shared_PaletteLine2
    .4byte  Startup_PaletteLine1

/*
 * @trash D0
 * @effect Any published pressed direction toggles choice bit 1 once, queues $AD.
 * @note Choice 0/2 required by its position consumer; OR/XOR has no input priority.
 *       Upper D0 retained, SR upper/X preserved, SP balanced; CCR not a result.
 */
GameOverContinue_ToggleChoice:
    move.b  Controller1_Pressed.w, d0
    or.b  Controller2_Pressed.w, d0
    andi.b  #PadButton_DirectionMask, d0
    beq.ps  GameOverContinue_ToggleChoice_Return
    eori.w  #ContinueChoice_No, MenuSelectionOffset.w
    move.b  #Sfx_MenuCursor, d0
    jmp  SoundCommandQueue_Enqueue.l
GameOverContinue_ToggleChoice_Return:
    rts

/*
 * Shared OPTIONS/CONTINUE palette animation. Frame bit 1 selects the theme;
 * color-15 countdown reload 2 gives three-call parity flips, theme reload 4 five.
 * Nonzero BYTE counters decrement, including $80..$FF; phase bytes wrap.
 * @trash D0
 * @effect Writes seven line-1 colors in current/target palette buffers and four
 *         phase/countdown bytes; colors 13/15 only change on their counter reloads.
 * @note Upper D0 retained. CCR/X path-dependent (BTST/MOVE vs byte ADD/SUB).
 *       GP except D0, upper SR and SP preserved; no queue, CRAM or VDP writes.
 *       Runs even while the menu fade blocks input; VBlank owns publication.
 * @evidence Confirmed
 */
GameOverContinue_UpdatePaletteFlash:
    bsr.w  GameOverContinue_ApplyThemePalette
    bsr.ps  GameOverContinue_UpdateColor15Flash
    move.b  MenuThemeFlashCountdown.w, d0
    beq.ps  GameOverContinue_AdvancePaletteFlash
    subq.b  #0x1, d0
    move.b  d0, MenuThemeFlashCountdown.w
    rts
GameOverContinue_AdvancePaletteFlash:
    move.b  #0x4, MenuThemeFlashCountdown.w
    move.b  MenuThemeFlashPhase.w, d0
    addq.b  #0x1, d0
    move.b  d0, MenuThemeFlashPhase.w
    btst  #0x0, d0
    bne.ps  GameOverContinue_PaletteFlash_Odd
    move.w  #0x6CC, MenuThemeColor13.w
    move.w  #0x6CC, MenuThemeColor13Target.w
    rts
GameOverContinue_PaletteFlash_Odd:
    move.w  #0x4AA, MenuThemeColor13.w
    move.w  #0x4AA, MenuThemeColor13Target.w
    rts

GameOverContinue_UpdateColor15Flash:
    move.b  MenuColor15FlashCountdown.w, d0
    beq.ps  GameOverContinue_AdvanceColor15Flash
    subq.b  #0x1, d0
    move.b  d0, MenuColor15FlashCountdown.w
    rts
GameOverContinue_AdvanceColor15Flash:
    move.b  #0x2, MenuColor15FlashCountdown.w
    move.b  MenuColor15FlashPhase.w, d0
    addq.b  #0x1, d0
    move.b  d0, MenuColor15FlashPhase.w
    btst  #0x0, d0
    bne.ps  GameOverContinue_Color15Flash_Odd
    move.w  #0x244, MenuThemeColor15.w
    move.w  #0x244, MenuThemeColor15Target.w
    rts
GameOverContinue_Color15Flash_Odd:
    move.w  #0x22, MenuThemeColor15.w
    move.w  #0x22, MenuThemeColor15Target.w
    rts

GameOverContinue_ApplyThemePalette:
    btst  #GameStateFrame_2FrameToggleBit, GameStateFrameCounter_LowByte.w
    bne.ps  GameOverContinue_ThemePalette_Alternate
    move.w  #0xCEE, MenuThemeColor1.w
    move.w  #0xCEE, MenuThemeColor1Target.w
    move.w  #0x8EE, MenuThemeColor2.w
    move.w  #0x8EE, MenuThemeColor2Target.w
    move.w  #0xAAC, MenuThemeColor3.w
    move.w  #0xAAC, MenuThemeColor3Target.w
    move.w  #0xAEE, MenuThemeColor12.w
    move.w  #0xAEE, MenuThemeColor12Target.w
    move.w  #0x488, MenuThemeColor14.w
    move.w  #0x488, MenuThemeColor14Target.w
    rts
GameOverContinue_ThemePalette_Alternate:
    move.w  #0xEEE, MenuThemeColor1.w
    move.w  #0xEEE, MenuThemeColor1Target.w
    move.w  #0xCEE, MenuThemeColor2.w
    move.w  #0xCEE, MenuThemeColor2Target.w
    move.w  #0xACE, MenuThemeColor3.w
    move.w  #0xACE, MenuThemeColor3Target.w
    move.w  #0x6CC, MenuThemeColor12.w
    move.w  #0x6CC, MenuThemeColor12Target.w
    move.w  #0x244, MenuThemeColor14.w
    move.w  #0x244, MenuThemeColor14Target.w
    rts

GameOverContinue_PositionCursor:
    move.w  MenuSelectionOffset.w, d1
    move.w  GameOverContinue_CursorXPositions(pc, d1.w), ContinueCursorX.w
    move.w  GameOverContinue_CursorYPositions(pc, d1.w), ContinueCursorY.w
    rts

GameOverContinue_CursorXPositions:
    .2byte  0x00FC,0x00FC /* YES, NO */

GameOverContinue_CursorYPositions:
    .2byte  0x0108,0x0128 /* YES, NO */

/*
 * Re-enqueue ten four-tile glyphs at $B800 on EVERY draw (160 descriptor bytes),
 * then build fourteen 8-byte raw SAT rows plus a $FFFF Y sentinel at A100.
 * Requires initialized SAT/bucket state and a writable reverse DMA arena.
 * The raw appender may emit fewer rows at capacity, but glyph enqueue is unchanged.
 * Trashes D0-D4/D7/A0-A4; upper SR retained, CCR from appender's final count write.
 * Text coordinates include the hardware $80 bias; tile attributes select line 0.
 * Load the ten unique 16x16 glyphs at tile $05C0, then assemble:
 * CONTINUE?
 * YES
 * NO
 * @trash D0 D1 D2 D3 D4 D7 A0 A1 A2 A3 A4
 * @effect Glyph DMA descriptors, A100 raw SAT list, appender SAT/buckets/count/cursor.
 * @note No immediate hardware writes; upper SR preserved, SP balanced.
 */
GameOverContinue_DrawPrompt:
    movea.w  VdpDmaQueue_Cursor.w, a0
    move.w  #ContinueGlyphVram, d0
    move.w  #ContinuePromptGlyphCount-1, d2
    clr.w  d3
GameOverContinue_LoadPromptGlyphLoop:
    movea.l  GameOverContinue_PromptGlyphPointers(pc, d3.w), a1
    jsr  VdpDmaQueue_AppendLengthPrefixedTransfer.l
    addq.w  #0x4, d3
    dbra  d2, GameOverContinue_LoadPromptGlyphLoop
    move.w  a0, VdpDmaQueue_Cursor.w
    lea.l  ContinueRawSpriteList.w, a0
    movea.w  a0, a1
    move.w  #0x500, d2
    clr.w  d0
    move.w  #ContinuePromptSpriteCount-1, d1
GameOverContinue_BuildPromptSpriteLoop:
    move.w  GameOverContinue_PromptYPositions(pc, d0.w), (a1)+
    move.w  d2, (a1)+
    move.w  GameOverContinue_PromptTiles(pc, d0.w), (a1)+
    move.w  GameOverContinue_PromptXPositions(pc, d0.w), (a1)+
    addq.w  #0x2, d0
    dbra  d1, GameOverContinue_BuildPromptSpriteLoop
    move.w  #SpriteSat_End, (a1)
    jmp  SpriteRenderer_AppendRawEntries.l

GameOverContinue_PromptGlyphPointers:
    .4byte  SharedGlyph_C
    .4byte  SharedGlyph_O
    .4byte  SharedGlyph_N
    .4byte  SharedGlyph_T
    .4byte  SharedGlyph_I
    .4byte  SharedGlyph_U
    .4byte  SharedGlyph_E
    .4byte  SharedGlyph_QTail
    .4byte  SharedGlyph_Y
    .4byte  SharedGlyph_S

GameOverContinue_PromptTiles:
    .2byte  0x85C0,0x85C4,0x85C8,0x85CC,0x85D0,0x85C8,0x85D4,0x85D8 /* CONTINUE */
    .2byte  0x85DC /* ? */
    .2byte  0x85E0,0x85D8,0x85E4 /* YES */
    .2byte  0x85C8,0x85C4 /* NO */

GameOverContinue_PromptXPositions:
    .2byte  0x00D8,0x00E8,0x00F8,0x0108,0x0118,0x0128,0x0138,0x0148 /* CONTINUE */
    .2byte  0x0168 /* ? */
    .2byte  0x0108,0x0118,0x0128 /* YES */
    .2byte  0x0110,0x0120 /* NO */

GameOverContinue_PromptYPositions:
    .2byte  0x00E0,0x00E0,0x00E0,0x00E0,0x00E0,0x00E0,0x00E0,0x00E0
    .2byte  0x00E0 /* CONTINUE? */
    .2byte  0x0100,0x0100,0x0100 /* YES */
    .2byte  0x0120,0x0120 /* NO */

/*
 * Re-enqueue seven four-tile glyphs (112 descriptor bytes), build eight raw SAT
 * rows plus sentinel at A100, then append with the same arena/capacity contract
 * as DrawPrompt. Trashes D0-D4/D7/A0-A4; upper SR retained, final CCR from appender.
 * This is the production slot-15 renderer for GAMEOVER. The physically
 * earlier copy at $01FAE6 is reconstructed but has no confirmed caller.
 * @trash D0 D1 D2 D3 D4 D7 A0 A1 A2 A3 A4
 * @effect Glyph DMA descriptors, A100 raw SAT list, appender SAT/buckets/count/cursor.
 * @note No immediate hardware writes; upper SR preserved, SP balanced.
 */
GameOverContinue_DrawGameOver:
    movea.w  VdpDmaQueue_Cursor.w, a0
    move.w  #ContinueGlyphVram, d0
    move.w  #ContinueGameOverGlyphCount-1, d2
    clr.w  d3
GameOverContinue_LoadGameOverGlyphLoop:
    movea.l  GameOverContinue_GameOverGlyphPointers(pc, d3.w), a1
    jsr  VdpDmaQueue_AppendLengthPrefixedTransfer.l
    addq.w  #0x4, d3
    dbra  d2, GameOverContinue_LoadGameOverGlyphLoop
    move.w  a0, VdpDmaQueue_Cursor.w
    lea.l  ContinueRawSpriteList.w, a0
    movea.w  a0, a1
    move.l  #0xE00500, d2
    clr.w  d0
    move.w  #ContinueGameOverSpriteCount-1, d1
GameOverContinue_BuildGameOverSpriteLoop:
    move.l  d2, (a1)+
    move.w  GameOverContinue_GameOverTiles(pc, d0.w), (a1)+
    move.w  GameOverContinue_GameOverXPositions(pc, d0.w), (a1)+
    addq.w  #0x2, d0
    dbra  d1, GameOverContinue_BuildGameOverSpriteLoop
    move.w  #SpriteSat_End, (a1)
    jmp  SpriteRenderer_AppendRawEntries.l

GameOverContinue_GameOverGlyphPointers:
    .4byte  SharedGlyph_G
    .4byte  SharedGlyph_A
    .4byte  SharedGlyph_M
    .4byte  SharedGlyph_E
    .4byte  SharedGlyph_O
    .4byte  SharedGlyph_V
    .4byte  SharedGlyph_R

GameOverContinue_GameOverTiles:
    .2byte  0x85C0,0x85C4,0x85C8,0x85CC,0x85D0,0x85D4,0x85CC,0x85D8 /* GAMEOVER */

GameOverContinue_GameOverXPositions:
    .2byte  0x00D8,0x00E8,0x00F8,0x0108,0x0128,0x0138,0x0148,0x0158 /* GAMEOVER */
