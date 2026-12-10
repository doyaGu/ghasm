/* MODULE OWNERSHIP */
/* @module title_menu $01B5B0 $01B9D0 */
/* @region m68k_code title_menu_update $01B5B0 $01B67E */
/* @region m68k_code title_menu_controller $01B67E $01B7AA */
/* @region m68k_code title_menu_resource_setup $01B7AA $01B7EA */
/* @region m68k_code title_menu_aux_tiles $01B7EA $01B800 */
/* @region m68k_code title_menu_mode_choice $01B800 $01B828 */
/* @region m68k_code title_menu_selection $01B828 $01B8CA */
/* @region structured_data title_menu_cursor_table $01B8CA $01B8D0 */
/* @region m68k_code title_menu_prompt_builder $01B8D0 $01B922 */
/* @region m68k_code title_menu_option_builder $01B922 $01B974 */
/* @region structured_data title_menu_one_player_glyphs $01B974 $01B984 */
/* @region structured_data title_menu_two_players_glyphs $01B984 $01B996 */
/* @region structured_data title_menu_options_glyphs $01B996 $01B9A4 */
/* @region structured_data title_menu_press_start_glyphs $01B9A4 $01B9BA */
/* @region structured_data title_menu_copyright_glyphs $01B9BA $01B9D0 */
/* @external CommandList_PlayerHudLifeLabelTiles $01B9DA */
/* @external CommandList_SharedGlyphFontTiles $01B9D0 */
/* @external CommandList_TitleMenuAssets $01B9E4 */
/* @external Gameplay_FinalizeActiveRecordList $01F66E */
/* @external Gameplay_ResetActiveRecordList $01F65E */
/* @external ImmediateCommandInterpreter_Run $0022DE */
/* @external LateGameEmptyObjectPlacementList $01B45A */
/* @external MenuVisual_Initialize $01BA6E */
/* @external MenuCursorP1_SelectorEntry $000A3C */
/* @external RecordHandlerDispatchTable $00054C */
/* @external PaletteLoader_LoadFourLines $001BE4 */
/* @external PalettePointerTable_TitleMenu $01BA26 */
/* @external SceneMap_InitializePlaneACamera $00970C */
/* @external SceneMap_InitializePlaneBCamera $00973C */
/* @external SceneRuntime_Reset $0029EA */
/* @external SoundCommandQueue_Enqueue $003196 */
/* @external SpriteRenderer_AppendRawEntries $00222C */
/* @external SpriteRenderer_BeginFrame $001E6E */
/* @external SpriteRenderer_BuildFrame $001C32 */
/* @external ObjectRecordPools_UpdateAndBuildActiveList $01ABC8 */
/* @external PlayerRecordScheduler_UpdateBothPlayers $00F0E2 */
/* END MODULE OWNERSHIP */
/*
 * Title screen and main-menu state, controller, resource setup, and text data.
 *
 * Dispatcher slots 2 and 20 deliberately share TitleMenu_Update.  The module
 * owns the complete contiguous flow: initialization, PRESS START timing, the
 * 1 PLAYER / 2 PLAYERS / OPTIONS menu, selection routing, and the glyph records
 * used to render those strings.
 */

    .section .rom.title_menu,"ax",@progbits

    .global TitleMenu_Update
    .global TitleMenu_LoadAuxTilesIfEnabled

    .extern SceneRuntime_Reset
    .extern ImmediateCommandInterpreter_Run
    .extern LateGameEmptyObjectPlacementList
    .extern SpriteRenderer_BeginFrame
    .extern ObjectRecordPools_UpdateAndBuildActiveList
    .extern SpriteRenderer_BuildFrame
    .extern SceneMap_InitializePlaneACamera
    .extern SceneMap_InitializePlaneBCamera
    .extern PlayerRecordScheduler_UpdateBothPlayers
    .extern Gameplay_ResetActiveRecordList
    .extern Gameplay_FinalizeActiveRecordList
    .extern MenuVisual_Initialize
    .extern RecordHandlerDispatchTable
    .extern MenuCursorP1_SelectorEntry
    .extern SpriteRenderer_AppendRawEntries
    .extern SoundCommandQueue_Enqueue
    .extern PaletteLoader_LoadFourLines
    .extern CommandList_SharedGlyphFontTiles
    .extern CommandList_PlayerHudLifeLabelTiles
    .extern CommandList_TitleMenuAssets
    .extern PalettePointerTable_TitleMenu

    .include "../../gnu/hardware/input.inc"
#include "../../gnu/hardware/vdp.inc"
    .include "../../gnu/game_ram.inc"
    .include "../../gnu/game/frontend.inc"
    .include "../../gnu/objects/record_fields.inc"
    .include "../../gnu/objects/selectors.inc"
    .include "../../gnu/game/selection_object_fields.inc"
    .include "../../gnu/sprite_formats.inc"
    .include "../../gnu/sound/sound_control.inc"

/*
 * The title owns one normal object record for the animated cursor and uses a
 * fixed scratch list for the raw SAT-format text records it submits each frame.
 */
.equ TitleMenuCursorRecord, FrontEndP1DisplayRecord
.equ TitleMenuCursorState, TitleMenuCursorRecord+MenuCursor_DisplayPhase
.equ TitleMenuCursorScreenX, TitleMenuCursorRecord+recScreenX
.equ TitleMenuCursorScreenY, TitleMenuCursorRecord+recScreenY
.equ TitleMenuTextRecordBuffer, -0x5F00 /* $FFFFA100 */
.equ TitleMenuPhase_Run, 0x0004
.equ TitleMenuPrompt_MenuVisible, 0x0004
.equ TitleMenuPrompt_ReloadFrames, 0x01C0
.equ TitleMenuPrompt_RevealThreshold, 0x0160
.equ TitleMenuFade_NormalIn, -0x0100
.equ TitleMenuFade_AlternateIn, -0x0080
.equ TitleMenuFade_Out, 0x0100
.equ TitleMenuFade_FullLevel, 0x1000
.equ TitleMenu_PadId, 0x0D /* ControllerPort_ReadIdentificationNibble */
.equ TitleMenu_BothPadIds, (TitleMenu_PadId<<8)|TitleMenu_PadId
.equ TitleMenu_FirstScreenPair, 0x0102 /* left/right indices in layout row zero */
.equ TitleMenu_TextCellWidth, 8

/* SAT attribute words, not a byte-encoded text script. The shared font at
 * $F680 supplies digits 0..9 then A..Z; @ selects its copyright glyph.
 * A space emits tile word zero, including zero palette/priority bits. */
.equ TitleMenu_FontAttributes, VDP_TilePriority|(3<<13)|(0xF680>>5)
.set TitleMenu_GlyphOrdinal, 1
    .irp glyph,0,1,2,3,4,5,6,7,8,9,A,B,C,D,E,F,G,H,I,J,K,L,M,N,O,P,Q,R,S,T,U,V,W,X,Y,Z
        .equ TitleMenuGlyph_\glyph, TitleMenu_FontAttributes+TitleMenu_GlyphOrdinal
        .set TitleMenu_GlyphOrdinal, TitleMenu_GlyphOrdinal+1
    .endr
    .macro TitleMenuText text
        .irpc glyph,"\text"
            .ifc \glyph,
                .2byte 0
            .else
                .ifc \glyph,@
                    .2byte TitleMenu_FontAttributes+72
                .else
                    .2byte TitleMenuGlyph_\glyph
                .endif
            .endif
        .endr
    .endm

/*
 * Title screen and main-menu state selected by dispatcher offsets $0008 and
 * $0050. Substate zero loads the shared font, title/menu graphics, and palette,
 * then returns without running a frame. Start may reveal the choices after
 * the first 96 countdown ticks; a later Start commits the previous choice.
 * @input GameStateSubstate zero for setup; any nonzero value runs a frame
 * @input Initialized scene/frame state on update; MenuSelectionOffset $00/$02/$04
 * @trash D0-D7 A0-A6
 * @effect Setup resets scene/pools, loads font/title maps/tiles/palettes through
 *         VDP ports, installs a cursor and deferred sound. Frames append text
 *         SAT rows, run players/pools/rendering and increment SceneFrameCounter.
 * @note SP balanced. Setup inherits SR=$2300 from scene reset; frame services
 *       retain their own SR contracts. NZVC/X are path-dependent, not a result.
 *       Countdown/input sampling and palette progress belong to the outer
 *       loop/shared services. Exit publishes the next state; its loader owns
 *       record retirement and display reset. No local record allocation/free.
 */
TitleMenu_Update:
    move.w  GameStateSubstate.w, d0
    bne.w  TitleMenu_RunFrame
    jsr  SceneRuntime_Reset.l
    lea.l  CommandList_SharedGlyphFontTiles(pc), a0
    vanilla_nop
    jsr  ImmediateCommandInterpreter_Run.l
    bsr.w  TitleMenu_LoadAuxTilesIfEnabled
    bsr.w  TitleMenu_LoadSharedResources
    jsr  MenuVisual_Initialize.l
/*
 * Install the same animated P1 cursor later reused by Player Select.
 */
    move.w  #ObjectSelector_MenuCursorP1, TitleMenuCursorRecord.w
    clr.w  TitleMenuCursorState.w
    move.l  #LateGameEmptyObjectPlacementList, ObjectPlacementListCursor.w
    move.w  #HIntMode_VScrollPlaneA, HIntModeTableOffset.w
    clr.w  HIntSetupPhase.w
    clr.w  MenuSelectionOffset.w
    tst.w  PaletteFadeColor.w
    bne.opt  TitleMenu_ConfigureAlternateFadeIn
    bset  #VDP_Mode2_DisplayEnabledBit, VdpRegisterCache_Mode2Value.w
    move.b  #0x80, DisplayUpdatesEnabled.w
    move.w  #TitleMenuFade_NormalIn, PaletteTransitionStep.w
    move.w  #TitleMenuFade_FullLevel, PaletteTransitionLevel.w
    bra.opt  TitleMenu_CompleteInitialization
TitleMenu_ConfigureAlternateFadeIn:
    bset  #VDP_Mode2_DisplayEnabledBit, VdpRegisterCache_Mode2Value.w
    move.b  #0x80, DisplayUpdatesEnabled.w
    move.w  #TitleMenuFade_AlternateIn, PaletteTransitionStep.w
    move.w  #TitleMenuFade_FullLevel, PaletteTransitionLevel.w
TitleMenu_CompleteInitialization:
    move.w  #TitleMenuPrompt_ReloadFrames, GameStateCountdown.w
    addq.w  #TitleMenuPhase_Run, GameStateSubstate.w
    clr.w  GameStateAuxiliaryState.w
    move.b  #Song_Title, DeferredSoundCommand.w
    move.w  #0x12, DeferredSoundDelay.w
    rts
TitleMenu_RunFrame:
    jsr  SpriteRenderer_BeginFrame.l
    jsr  Gameplay_ResetActiveRecordList.l
    jsr  PlayerRecordScheduler_UpdateBothPlayers.l
    bsr.opt  TitleMenu_UpdateAndRoute
    jsr  ObjectRecordPools_UpdateAndBuildActiveList.l
    jsr  Gameplay_FinalizeActiveRecordList.l
    jsr  SpriteRenderer_BuildFrame.l
    addq.w  #0x1, SceneFrameCounter.w
    rts

TitleMenu_UpdateAndRoute:
/*
 * Fade gates Start/route handling, not visible-menu directions or timer refresh.
 * Expiry wins over Start. Mode commits before this frame's direction input;
 * the eventual destination reads the possibly changed selection after fade.
 * GH_FIX_TITLE_MENU_FADE stops directions and timer refresh once the fade starts.
 */
    .if GH_FIX_TITLE_MENU_FADE
/* Fix: once the fade starts, directions no longer move the selection or
 * refresh the timeout, so the destination is the confirmed choice. The
 * original kept reading directions until the route was taken. Same code
 * otherwise, with short branches to make room in the vanilla layout. */
.LFix_TitleMenuFade:
    tst.w  PaletteTransitionStep.w
    bne.s  TitleMenu_UpdateVisuals
    tst.w  PaletteTransitionLevel.w
    bne.w  TitleMenu_RouteAfterFade
    clr.w  PaletteFadeColor.w
    tst.w  GameStateCountdown.w
    beq.s  TitleMenu_BeginFadeOut
    move.b  Controller1_Pressed.w, d0
    or.b  Controller2_Pressed.w, d0
    btst  #PadButton_StartBit, d0
    beq.s  TitleMenu_UpdateVisuals
    tst.w  GameStateAuxiliaryState.w
    bne.s  TitleMenu_CommitStartSelection
    cmpi.w  #TitleMenuPrompt_RevealThreshold, GameStateCountdown.w
    bgt.s  TitleMenu_UpdateVisuals
    move.b  #Sfx_MenuAccept, d0
    jsr  SoundCommandQueue_Enqueue.l
    move.w  #TitleMenuPrompt_MenuVisible, GameStateAuxiliaryState.w
    move.w  #GameState_TitleMenu, GameStateTableOffset.w
    move.w  #TitleMenuPrompt_ReloadFrames, GameStateCountdown.w
    bra.s  TitleMenu_UpdateVisuals
TitleMenu_CommitStartSelection:
    move.b  #Sfx_MenuAccept, d0
    jsr  SoundCommandQueue_Enqueue.l
    bsr.w  TitleMenu_CommitSelectedMode
TitleMenu_BeginFadeOut:
    move.w  #TitleMenuFade_Out, PaletteTransitionStep.w
    clr.w  PaletteTransitionLevel.w
TitleMenu_UpdateVisuals:
    jsr  MenuVisual_Initialize.l
    tst.w  GameStateAuxiliaryState.w
    bne.s  TitleMenu_UpdateVisibleMenu
    cmpi.w  #TitleMenuPrompt_RevealThreshold, GameStateCountdown.w
    bgt.w  TitleMenu_BuildCopyrightOnly
    bra.w  TitleMenu_BuildPromptAndCopyright
TitleMenu_UpdateVisibleMenu:
    bsr.w  TitleMenu_BuildOptionRecords
    tst.w  PaletteTransitionStep.w
    bne.w  TitleMenu_UpdateCursor
    bsr.w  TitleMenu_UpdateSelectionAndCursor
    move.b  Controller1_Pressed.w, d0
    or.b  Controller2_Pressed.w, d0
    beq.s  TitleMenu_UpdateAndRouteReturn
    move.w  #TitleMenuPrompt_ReloadFrames, GameStateCountdown.w
TitleMenu_UpdateAndRouteReturn:
    rts
    fix_pad .LFix_TitleMenuFade, 174
    .else
    tst.w  PaletteTransitionStep.w
    bne.opt  TitleMenu_UpdateVisuals
    tst.w  PaletteTransitionLevel.w
    bne.w  TitleMenu_RouteAfterFade
    clr.w  PaletteFadeColor.w
    tst.w  GameStateCountdown.w
    beq.opt  TitleMenu_BeginFadeOut
    move.b  Controller1_Pressed.w, d0
    or.b  Controller2_Pressed.w, d0
    btst  #PadButton_StartBit, d0
    beq.opt  TitleMenu_UpdateVisuals
    tst.w  GameStateAuxiliaryState.w
    bne.opt  TitleMenu_CommitStartSelection
    cmpi.w  #TitleMenuPrompt_RevealThreshold, GameStateCountdown.w
    bgt.opt  TitleMenu_UpdateVisuals
    move.b  #Sfx_MenuAccept, d0
    jsr  SoundCommandQueue_Enqueue.l
    move.w  #TitleMenuPrompt_MenuVisible, GameStateAuxiliaryState.w
    move.w  #GameState_TitleMenu, GameStateTableOffset.w
    move.w  #TitleMenuPrompt_ReloadFrames, GameStateCountdown.w
    bra.opt  TitleMenu_UpdateVisuals
TitleMenu_CommitStartSelection:
    move.b  #Sfx_MenuAccept, d0
    jsr  SoundCommandQueue_Enqueue.l
    bsr.w  TitleMenu_CommitSelectedMode
TitleMenu_BeginFadeOut:
    move.w  #TitleMenuFade_Out, PaletteTransitionStep.w
    clr.w  PaletteTransitionLevel.w
TitleMenu_UpdateVisuals:
    jsr  MenuVisual_Initialize.l
    tst.w  GameStateAuxiliaryState.w
    bne.opt  TitleMenu_UpdateVisibleMenu
    cmpi.w  #TitleMenuPrompt_RevealThreshold, GameStateCountdown.w
    bgt.w  TitleMenu_BuildCopyrightOnly
    bra.w  TitleMenu_BuildPromptAndCopyright
TitleMenu_UpdateVisibleMenu:
    bsr.w  TitleMenu_BuildOptionRecords
    bsr.w  TitleMenu_UpdateSelectionAndCursor
    move.b  Controller1_Pressed.w, d0
    or.b  Controller2_Pressed.w, d0
    beq.opt  TitleMenu_UpdateAndRouteReturn
    move.w  #TitleMenuPrompt_ReloadFrames, GameStateCountdown.w
TitleMenu_UpdateAndRouteReturn:
    rts
    .endif
TitleMenu_RouteAfterFade:
/* Countdown zero selects demo/story by the CURRENT alias, not the entry alias:
 * revealing the menu has already replaced $50 with the standard title state.
 * Leave display enabled and record cleanup to the destination loader. */
    clr.w  HIntModeTableOffset.w /* HIntMode_Disabled */
    clr.w  HIntSetupPhase.w
    move.b  #VDP_HScroll_WholePlane+VDP_VScroll_WholePlane, VdpRegisterCache_ScrollModeValue.w
    move.b  #0x10, VdpRegisterCache_BackdropValue.w
    tst.w  GameStateCountdown.w
    beq.opt  TitleMenu_RouteCountdownExpiry
    cmpi.w  #TitleMenuSelection_Options, MenuSelectionOffset.w
    beq.opt  TitleMenu_EnterOptions
    .if GH_PRACTICE
    jsr  Practice_TitleMenuRoute.l    /* PRACTICE: does not return here */
    .endif
    move.b  #Sound_FadeOut, d0
    jsr  SoundCommandQueue_Enqueue.l
    move.w  #GameState_PlayerSelectLoad, GameStateTableOffset.w /* PlayerSelect_Load */
    clr.w  GameStateSubstate.w
    rts
TitleMenu_EnterOptions:
    move.b  #Sound_FadeOut, d0
    jsr  SoundCommandQueue_Enqueue.l
    move.w  #GameState_OptionsMenu, GameStateTableOffset.w
    clr.w  GameStateSubstate.w
    rts
TitleMenu_RouteCountdownExpiry:
    cmpi.w  #GameState_TitleMenu, GameStateTableOffset.w
    bne.opt  TitleMenu_EnterOpeningStory
    move.b  #Sound_FadeOut, d0
    jsr  SoundCommandQueue_Enqueue.l
    move.w  #GameState_AttractLoad, GameStateTableOffset.w
    clr.w  GameStateSubstate.w
    rts
TitleMenu_EnterOpeningStory:
    move.w  #GameState_OpeningStory, GameStateTableOffset.w
    clr.w  GameStateSubstate.w
    rts

TitleMenu_LoadSharedResources:
/*
 * Load the title/menu graphics and palette. The separate caller at
 * $01B5B8 reloads the shared font into VRAM $F680-$FFFF. Player Select
 * and Stage Select reuse those tiles without loading them again.
 */
    lea.l  CommandList_TitleMenuAssets(pc), a0
    vanilla_nop
    jsr  ImmediateCommandInterpreter_Run.l
    lea.l  SceneMap_ForegroundScreenLayout.l, a1
    move.w  #TitleMenu_FirstScreenPair, (a1)+
    lea.l  SceneMap_BackgroundScreenLayout.l, a1
    move.w  #TitleMenu_FirstScreenPair, (a1)+
    lea.l  PalettePointerTable_TitleMenu(pc), a0
    vanilla_nop
    jsr  PaletteLoader_LoadFourLines.l
    jsr  SceneMap_InitializePlaneACamera.l
    jsr  SceneMap_InitializePlaneBCamera.l
    move.b  #0x0, VdpRegisterCache_BackdropValue.w
    rts

/*
 * Optional five HUD-label tiles overwrite $FC00..$FC9F within the shared font.
 * @input ConsoleVersion.b sign: negative skips the upload
 * @trash D0-D3 D6-D7 A0-A5
 * @effect Enabled: immediate tile decoder uses command scratch/CommandSourceEnd
 *         and writes VDP control/data ports; no DMA enqueue.
 * @note SP balanced; upper SR unchanged. Disabled leaves NZVC=$8 and preserves
 *       X and all GP/RAM/ports; enabled CCR and working registers follow the
 *       command interpreter.
 */
TitleMenu_LoadAuxTilesIfEnabled:
    tst.b  ConsoleVersion.w
    bmi.opt  TitleMenu_LoadAuxTilesReturn
    lea.l  CommandList_PlayerHudLifeLabelTiles(pc), a0
    vanilla_nop
    jmp  ImmediateCommandInterpreter_Run.l
TitleMenu_LoadAuxTilesReturn:
    rts

TitleMenu_CommitSelectedMode:
/*
 * Publish the Player Select mode: 0 = one player on controller 1,
 * 4 = one player on controller 2, 8 = two players. Controller 2 wins if both
 * press Start. Any nonzero choice (including OPTIONS) publishes two-player mode.
 */
    tst.w  MenuSelectionOffset.w
    bne.opt  TitleMenu_SelectTwoPlayerMode
    btst  #PadButton_StartBit, Controller2_Pressed.w
    bne.opt  TitleMenu_SelectController2Solo
    clr.w  PlayerModeSelectionOffset.w
    rts
TitleMenu_SelectController2Solo:
    move.w  #PlayerMode_SoloController2, PlayerModeSelectionOffset.w
    rts
TitleMenu_SelectTwoPlayerMode:
    move.w  #PlayerMode_TwoPlayers, PlayerModeSelectionOffset.w
    rts

TitleMenu_UpdateSelectionAndCursor:
    bsr.opt  TitleMenu_HandleSelectionInput
    .if GH_PRACTICE
    bra.w  TitleMenu_UpdateCursor     /* the practice jump below adds 6 bytes */
    .else
    bra.opt  TitleMenu_UpdateCursor
    .endif
TitleMenu_HandleSelectionInput:
    .if GH_PRACTICE
    jmp  Practice_TitleMenuInput.l    /* four rows with PRACTICE */
    .endif
/*
 * OR both pressed bytes; held input is not read here. The WORD comparison
 * reads the two adjacent device-ID bytes: both must identify Mega Drive pads
 * when ENTERING two-player choice. An existing two-player choice is not evicted.
 * Both directions: Up wins from one-player, Down from the other two choices.
 */
    move.b  Controller1_Pressed.w, d0
    or.b  Controller2_Pressed.w, d0
    move.w  MenuSelectionOffset.w, d1
    subq.w  #TitleMenuSelection_TwoPlayers, d1
    beq.opt  TitleMenu_HandleInputFromTwoPlayers
    bpl.opt  TitleMenu_HandleInputFromOptions
    btst  #PadButton_UpBit, d0
    bne.opt  TitleMenu_SelectOptions
    btst  #PadButton_DownBit, d0
    beq.opt  TitleMenu_HandleSelectionInputReturn
    cmpi.w  #TitleMenu_BothPadIds, Controller1_DeviceId.w
    bne.opt  TitleMenu_SelectOptions
TitleMenu_SelectTwoPlayers:
    move.w  #TitleMenuSelection_TwoPlayers, MenuSelectionOffset.w
    move.b  #Sfx_MenuCursor, d0
    jmp  SoundCommandQueue_Enqueue.l
TitleMenu_SelectOptions:
    move.w  #TitleMenuSelection_Options, MenuSelectionOffset.w
    move.b  #Sfx_MenuCursor, d0
    jmp  SoundCommandQueue_Enqueue.l
TitleMenu_HandleInputFromTwoPlayers:
    btst  #PadButton_DownBit, d0
    bne.s  TitleMenu_SelectOptions
    btst  #PadButton_UpBit, d0
    beq.opt  TitleMenu_HandleSelectionInputReturn
TitleMenu_SelectOnePlayer:
    move.w  #TitleMenuSelection_OnePlayer, MenuSelectionOffset.w
    move.b  #Sfx_MenuCursor, d0
    jmp  SoundCommandQueue_Enqueue.l
TitleMenu_HandleInputFromOptions:
    btst  #PadButton_DownBit, d0
    bne.s  TitleMenu_SelectOnePlayer
    btst  #PadButton_UpBit, d0
    beq.opt  TitleMenu_HandleSelectionInputReturn
    cmpi.w  #TitleMenu_BothPadIds, Controller1_DeviceId.w
    beq.s  TitleMenu_SelectTwoPlayers
    bra.s  TitleMenu_SelectOnePlayer
TitleMenu_HandleSelectionInputReturn:
    rts
TitleMenu_UpdateCursor:
    move.w  MenuSelectionOffset.w, d1
    move.w  #0xB4, TitleMenuCursorScreenX.w
    move.w  TitleMenu_CursorYTable(pc, d1.w), TitleMenuCursorScreenY.w
    rts

TitleMenu_CursorYTable:
    .2byte  0x012C,0x013C,0x014C
    .if GH_PRACTICE
    .2byte  0x015C
    .endif

TitleMenu_BuildCopyrightOnly:
    bra.opt  TitleMenu_BuildCopyright
TitleMenu_BuildPromptAndCopyright:
    lea.l  TitleMenuTextRecordBuffer.w, a0
    move.w  #0x130, d0
    moveq  #0x0, d1
    move.w  #0x140, d3
    lea.l  TitleMenu_PressStartGlyphs(pc), a2
    vanilla_nop
    move.w  #0xA, d4
    bsr.opt  TitleMenu_WriteTextSpriteRecords
TitleMenu_BuildCopyright:
    lea.l  TitleMenuTextRecordBuffer.w, a0
    move.w  #0x140, d0
    moveq  #0x0, d1
    move.w  #0x140, d3
    lea.l  TitleMenu_CopyrightGlyphs(pc), a2
    vanilla_nop
    move.w  #0xA, d4
/* A0 scratch rows; A2 attribute words; D0.w Y, D1.w size/bucket, D3.w X,
 * D4.w count minus one. Build the whole list even if SAT is already full.
 * AppendRawEntries copies it immediately, so the next string reuses A0. */
TitleMenu_WriteTextSpriteRecords:
    movea.l  a0, a1
TitleMenu_WriteTextSpriteRecordLoop:
    move.w  d0, (a1)+
    move.w  d1, (a1)+
    move.w  (a2)+, (a1)+
    move.w  d3, (a1)+
    addq.w  #TitleMenu_TextCellWidth, d3
    dbra  d4, TitleMenu_WriteTextSpriteRecordLoop
    move.w  #SpriteSat_End, (a1)
    jmp  SpriteRenderer_AppendRawEntries.l

TitleMenu_BuildOptionRecords:
    lea.l  TitleMenuTextRecordBuffer.w, a0
    move.w  #0x128, d0
    moveq  #0x0, d1
    move.w  #0xC0, d3
    lea.l  TitleMenu_OnePlayerGlyphs(pc), a2
    vanilla_nop
    move.w  #0x7, d4
    bsr.s  TitleMenu_WriteTextSpriteRecords
    lea.l  TitleMenuTextRecordBuffer.w, a0
    move.w  #0x138, d0
    moveq  #0x0, d1
    move.w  #0xC0, d3
    lea.l  TitleMenu_TwoPlayersGlyphs(pc), a2
    vanilla_nop
    move.w  #0x8, d4
    bsr.s  TitleMenu_WriteTextSpriteRecords
    lea.l  TitleMenuTextRecordBuffer.w, a0
    move.w  #0x148, d0
    moveq  #0x0, d1
    move.w  #0xC0, d3
    lea.l  TitleMenu_OptionsGlyphs(pc), a2
    vanilla_nop
    move.w  #0x6, d4
    bsr.s  TitleMenu_WriteTextSpriteRecords
    .if GH_PRACTICE
    jsr  Practice_TitleMenuRecords.l  /* the PRACTICE row */
    .endif
    bra.opt  TitleMenu_BuildCopyright

/*
 * Tile attributes spell "1 PLAYER".
 */
TitleMenu_OnePlayerGlyphs:
    TitleMenuText "1 PLAYER"

/*
 * Tile attributes spell "2 PLAYERS".
 */
TitleMenu_TwoPlayersGlyphs:
    TitleMenuText "2 PLAYERS"

/*
 * Tile attributes spell "OPTIONS".
 */
TitleMenu_OptionsGlyphs:
    TitleMenuText "OPTIONS"

/*
 * Tile attributes spell "PRESS START".
 */
TitleMenu_PressStartGlyphs:
    TitleMenuText "PRESS START"

/*
 * Tile attributes spell the copyright line "(C) 1993 SEGA".
 */
TitleMenu_CopyrightGlyphs:
    TitleMenuText "@ 1993 SEGA"
