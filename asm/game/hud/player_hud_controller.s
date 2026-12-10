/* MODULE OWNERSHIP */
/* @module player_hud_controller $00A82A $00AF54 */
/* @region m68k_code player_hud_update_player2 $00A82A $00A85C */
/* @region pointer_table player_hud_player2_lifecycle_phase_table $00A85C $00A86C */
/* @region m68k_code player_hud_update_player1 $00A86C $00A89A */
/* @region pointer_table player_hud_player1_lifecycle_phase_table $00A89A $00A8AA */
/* @region m68k_code player_hud_selection_lifecycle_phases $00A8AA $00AC1A */
/* @region structured_data player_hud_select_player_text $00AC1A $00AC5A */
/* @region m68k_code player_hud_select_weapon_text_draw $00AC5A $00ACE2 */
/* @region structured_data player_hud_select_weapon_text $00ACE2 $00AD22 */
/* @region m68k_code player_hud_portrait_draw $00AD22 $00AD72 */
/* @region structured_data player_hud_portrait_attributes $00AD72 $00AD8A */
/* @region m68k_code player_hud_score_and_vitality_draw $00AD8A $00AE3E */
/* @region structured_data player_hud_vitality_prefix $00AE3E $00AE50 */
/* @region m68k_code player_hud_portrait_dma_and_sat $00AE50 $00AF4A */
/* @region structured_data player_hud_selection_sat_tile_table $00AF4A $00AF54 */
/* @external PlayerHud_ClearHalf $00AF54 */
/* @external PlayerHud_DrawJoinPrompt $00AFCA */
/* @external PlayerHud_HideSatPair $00AF72 */
/* @external PlayerHud_QueueTiles $00AF94 */
/* @external PlayerHud_UpdatePaletteFlash $00B0AC */
/* @external PlayerSelect_ActivateCurrentPlayer $00EC3C */
/* @external PlayerSelect_ResetCurrentPlayerSelection $00EBEE */
/* @external VdpDmaQueue_AppendLengthPrefixedTransfer $001B86 */
/* @external PlayerHud_PortraitChoice0Normal $08038A */
/* @external PlayerHud_PortraitChoice0Damaged $08044C */
/* @external PlayerHud_PortraitChoice1Normal $08050E */
/* @external PlayerHud_PortraitChoice1Damaged $0805D0 */
/* END MODULE OWNERSHIP */
/*
 * Shared two-player HUD and selection controller.
 *
 * A5 is the $200-byte player record; A4 its row-1 Window half. P1 runs through
 * BSR, then P2 tail-dispatches to return to the original caller. Stage entry
 * clears both markers; selection support installs phase C on active players.
 * Selection/gameplay/attract callers update both each frame; inactive records
 * mirror physical input, active records keep their provider's samples.
 * playerHudLifecyclePhase is an unchecked byte offset: 0 join, 4 SELECT PLAYER,
 * 8 SELECT WEAPON, C active status. Phase changes clear the entry marker;
 * display initialization waits for the next update. VBlank consumes any
 * nonzero update byte, uploads the whole Window, then clears both bytes.
 * Native text/attribute tables stay here; portraits/alphabet use their owned
 * PNG resources. No direct VDP writes or dirty acknowledgement. Callers own
 * valid phase/weapon domains and queue capacity/serialization. Directed
 * display probes establish output contracts, not natural hardware timing.
 */

    .section .rom.player_hud_controller,"ax",@progbits

    .global PlayerHud_UpdatePlayers

    .extern VdpDmaQueue_AppendLengthPrefixedTransfer
    .extern PlayerHud_ClearHalf
    .extern PlayerHud_HideSatPair
    .extern PlayerHud_QueueTiles
    .extern PlayerHud_DrawJoinPrompt
    .extern PlayerHud_UpdatePaletteFlash
    .extern PlayerSelect_ResetCurrentPlayerSelection
    .extern PlayerSelect_ActivateCurrentPlayer
    .extern PlayerHud_PortraitChoice0Normal
    .extern PlayerHud_PortraitChoice0Damaged
    .extern PlayerHud_PortraitChoice1Normal
    .extern PlayerHud_PortraitChoice1Damaged

    .include "../../gnu/game_ram.inc"
    .include "../../gnu/objects/record_fields.inc"
    .include "../../gnu/game/player_fields.inc"
    .include "../../gnu/game/hud.inc"
    .include "../../gnu/game/frontend.inc"
    .include "../../gnu/hardware/input.inc"
    .include "../../gnu/sprite_formats.inc"
    .include "../../gnu/system/vblank_tasks.inc"

    /* Byte displacements from row-1 A4, or from the advancing word cursor. */
    .equ PlayerHud_Row1Caption, 5*2
    .equ PlayerHud_Row2Caption, HudWindow_RowBytes+PlayerHud_Row1Caption
    .equ PlayerHud_Row1Markers, 14*2
    .equ PlayerHud_NextMarkerRow, HudWindow_RowBytes-4*2
    .equ PlayerHud_Row1Portrait, 1*2
    .equ PlayerHud_NextPortraitRow, HudWindow_RowBytes-3*2
    .equ PlayerHud_PreviousWord, -2

/*
 * Run P1, then tail-dispatch P2 using the possibly changed active-player mask.
 * Each phase must be 0/4/8/C; primary weapon 4/8/C/10, secondary 0 or those
 * values. Transition words are signed, but the direct-join test uses only C1.
 * @output A4.l P2 Window row-1 half ($FFFFB278)
 * @output A5.l P2 record ($FFFFA600)
 * @trash D0 D1 D2 D3 D7 A0 A1 A2 A3 A4 A5
 * @effect Updates HUD/input/selection/cache fields, Window words and fixed SAT
 *         tiles; may enqueue alphabet/portrait DMA. Joining calls player reset/
 *         activation, including retained loadout, vitality sharing, RNG/sound.
 * @note No port writes or dirty acknowledgement. Other GP retained, upper SR
 *       retained and SP balanced; CCR depends on the final P2 phase/helper.
 *       Requires up to four free 16-byte queue records for entry/render work.
 *       The two indirect dispatches are bounded by the four named table rows.
 */
PlayerHud_UpdatePlayers:
    bsr.ps  PlayerHud_UpdatePlayer1
    lea.l  Player2Record.w, a5
    lea.l  HudWindow_Player2Row1.w, a4
    btst  #ActivePlayer2Bit, ActivePlayerMask.w
    bne.ps  PlayerHud_DispatchPlayer2LifecyclePhase
/*
 * Mirror controller 2 held/pressed/released samples into the inactive record.
 */
    move.b  Controller2_Held.w, playerHeldInput(a5)
    move.b  Controller2_Pressed.w, playerPressedInput(a5)
    move.b  Controller2_Released.w, playerReleasedInput(a5)
PlayerHud_DispatchPlayer2LifecyclePhase:
    move.w  playerHudLifecyclePhase(a5), d0
    movea.l  PlayerHud_Player2LifecyclePhaseTable(pc, d0.w), a0
    jmp  (a0)

PlayerHud_Player2LifecyclePhaseTable:
    .4byte  PlayerHud_InactivePromptPhase
    .4byte  PlayerHud_PlayerSelectionPhase
    .4byte  PlayerHud_WeaponSelectionPhase
    .4byte  PlayerHud_ActiveStatusPhase

/* Private P1 half of UpdatePlayers; same phase/input domains and effects.
 * @trash D0 D1 D2 D3 D7 A0 A1 A2 A3 A4 A5
 * @note Returns after P1; A4/A5 are P1 half/record. Upper SR retained.
 */
PlayerHud_UpdatePlayer1:
    lea.l  Player1Record.w, a5
    lea.l  HudWindow_Player1Row1.w, a4
    btst  #ActivePlayer1Bit, ActivePlayerMask.w
    bne.ps  PlayerHud_DispatchPlayer1LifecyclePhase
/*
 * Mirror controller 1 held/pressed/released samples into the inactive record.
 */
    move.b  Controller1_Held.w, playerHeldInput(a5)
    move.b  Controller1_Pressed.w, playerPressedInput(a5)
    move.b  Controller1_Released.w, playerReleasedInput(a5)
PlayerHud_DispatchPlayer1LifecyclePhase:
    move.w  playerHudLifecyclePhase(a5), d0
    movea.l  PlayerHud_Player1LifecyclePhaseTable(pc, d0.w), a0
    jmp  (a0)

PlayerHud_Player1LifecyclePhaseTable:
    .4byte  PlayerHud_InactivePromptPhase
    .4byte  PlayerHud_PlayerSelectionPhase
    .4byte  PlayerHud_WeaponSelectionPhase
    .4byte  PlayerHud_ActiveStatusPhase

/* Reset only phase/entry marker; display/cache/dirty state survives until entry.
 * @input A5.l current player record
 * @effect Sets phase 0 and marker 0; no queue/SAT/Window writes.
 * @note GP retained; NZVC=$4, X/upper SR retained.
 */
PlayerHud_ResetLifecyclePhase:
    move.w  #PlayerHud_PhaseInactive, playerHudLifecyclePhase(a5)
    clr.w  playerHudEntryMarker(a5)
    rts

/*
 * Inactive players either show a periodic join prompt or advance to selection
 * after the active-player and game-state checks succeed.
 * Attract gameplay still performs first-entry clear/hide/tile enqueue, then
 * returns. Eligible Start chooses player selection iff C1 is zero; otherwise
 * activates directly. Refresh runs every 32 state frames, bit 5 selects text.
 * @input A4.l row-1 half
 * @input A5.l matching player record
 * @trash D0 D1 D7 A0 A1 A2 A3 A5
 * @effect Initializes marker/$80 refresh once; may clear/hide/queue, set prompt
 *         bit 5, reset choices, change phase or activate the selected player.
 * @note Joining has activation's record/RNG/sound effects. GP not listed and
 *       upper SR retained, CCR path-dependent. Full-width active mask retained.
 */
PlayerHud_InactivePromptPhase:
    tst.w  playerHudEntryMarker(a5)
    bne.ps  PlayerHud_InactivePromptPhase_Update
    move.w  #PlayerHud_EntryInitialized, playerHudEntryMarker(a5)
    move.b  #HudRefresh_Dirty, playerHudUpdateFlags(a5)
    bsr.w  PlayerHud_ClearHalf
    bsr.w  PlayerHud_HideSatPair
    bsr.w  PlayerHud_QueueTiles
PlayerHud_InactivePromptPhase_Update:
    cmpi.w  #GameState_AttractGameplay, GameStateTableOffset.w
    beq.ps  PlayerHud_InactivePromptPhase_Done
    bsr.ps  PlayerHud_CanEnterSelection
    tst.w  d0
    bne.ps  PlayerHud_InactivePromptPhase_CheckJoinInput
    bset  #HudRefresh_PromptBit, playerHudUpdateFlags(a5)
    bra.w  PlayerHud_ClearHalf
PlayerHud_InactivePromptPhase_CheckJoinInput:
    btst  #PadButton_StartBit, playerPressedInput(a5)
    beq.ps  PlayerHud_InactivePromptPhase_CheckAttractPrompt
    jsr  PlayerSelect_ResetCurrentPlayerSelection.l
    tst.b  playerEncounterTransitionFieldLowByte(a5)
    bne.w  PlayerHud_EnterActiveStatusPhase
    bra.w  PlayerHud_EnterPlayerSelectionPhase
PlayerHud_InactivePromptPhase_CheckAttractPrompt:
    move.b  RuntimeControlFlags.w, d0
    bpl.ps  PlayerHud_InactivePromptPhase_Blink
    btst  #VBlankControl_EnabledBit, d0
    beq.ps  PlayerHud_InactivePromptPhase_Blink
    move.b  Controller1_Held.w, d0
    or.b  Controller2_Held.w, d0
    andi.b  #PadButton_AMask, d0
    beq.ps  PlayerHud_InactivePromptPhase_Blink
    bset  #HudRefresh_PromptBit, playerHudUpdateFlags(a5)
    tst.w  playerEncounterTransitionField(a5)
    bmi.w  PlayerHud_ClearHalf
    bra.w  PlayerHud_DrawJoinPrompt
PlayerHud_InactivePromptPhase_Blink:
    move.w  GameStateFrameCounter.w, d0
    andi.w  #0x001F, d0
    beq.ps  PlayerHud_InactivePromptPhase_RefreshPrompt
PlayerHud_InactivePromptPhase_Done:
    rts
PlayerHud_InactivePromptPhase_RefreshPrompt:
    bset  #HudRefresh_PromptBit, playerHudUpdateFlags(a5)
    btst  #GameStateFrame_32FrameToggleBit, GameStateFrameCounter_LowByte.w
    bne.w  PlayerHud_DrawJoinPrompt
    bra.w  PlayerHud_ClearHalf

/*
 * Return D0=1 when this player is eligible to enter the selection flow.
 * Its active bit must be clear, signed C0 nonnegative, state not Player Select;
 * gameplay additionally needs the other signed vitality/2 strictly positive.
 * @input A5.l current record (exact $FFFFA400 selects P1; all others P2)
 * @output D0.w 0/1 (success MOVEQ clears upper word, failure retains it)
 * @trash D0 D1
 * @note D1.w changes only for gameplay vitality check, upper word retained.
 *       No writes; CCR path-dependent, X from arithmetic shift only on that
 *       path; upper SR retained. Success returns NZVC=0 with that X retained.
 */
PlayerHud_CanEnterSelection:
    clr.w  d0
    cmpa.w  #Player1Record, a5
    bne.ps  PlayerHud_CanEnterSelection_Player2
    btst  #ActivePlayer1Bit, ActivePlayerMask.w
    bne.ps  PlayerHud_CanEnterSelection_No
    tst.w  playerEncounterTransitionField(a5)
    bmi.ps  PlayerHud_CanEnterSelection_No
    cmpi.w  #GameState_PlayerSelect, GameStateTableOffset.w
    beq.ps  PlayerHud_CanEnterSelection_No
    cmpi.w  #GameState_Gameplay, GameStateTableOffset.w
    bne.ps  PlayerHud_CanEnterSelection_Yes
    move.w  Player2Vitality.w, d1
    asr.w  #0x1, d1
    beq.ps  PlayerHud_CanEnterSelection_No
    bmi.ps  PlayerHud_CanEnterSelection_No
PlayerHud_CanEnterSelection_Yes:
    moveq  #1, d0
    rts
PlayerHud_CanEnterSelection_Player2:
    btst  #ActivePlayer2Bit, ActivePlayerMask.w
    bne.ps  PlayerHud_CanEnterSelection_No
    tst.w  playerEncounterTransitionField(a5)
    bmi.ps  PlayerHud_CanEnterSelection_No
    cmpi.w  #GameState_PlayerSelect, GameStateTableOffset.w
    beq.ps  PlayerHud_CanEnterSelection_No
    cmpi.w  #GameState_Gameplay, GameStateTableOffset.w
    bne.s  PlayerHud_CanEnterSelection_Yes
    move.w  Player1Vitality.w, d1
    asr.w  #0x1, d1
    beq.ps  PlayerHud_CanEnterSelection_No
    bmi.ps  PlayerHud_CanEnterSelection_No
    bra.s  PlayerHud_CanEnterSelection_Yes
PlayerHud_CanEnterSelection_No:
    rts

/* Phase-change tails publish new offset, clear marker, retain all GP and X.
 * No display/queue changes until the next update; NZVC=$4, upper SR retained. */
PlayerHud_EnterPlayerSelectionPhase:
    move.w  #PlayerHud_PhasePlayerSelection, playerHudLifecyclePhase(a5)
    clr.w  playerHudEntryMarker(a5)
    rts

/* First entry invalidates portrait cache and builds the selection frame.
 * Any pressed action high-nibble bit advances before portrait/SAT work;
 * any low-nibble direction toggles shot variant once (not once per bit).
 * @input A4.l row-1 half
 * @input A5.l matching player record
 * @trash D0 D1 D2 D3 D7 A0 A1 A2 A3
 * @effect Updates entry/refresh/cache/choice/phase, Window and fixed SAT tiles;
 *         may enqueue alphabet and portrait. Failed eligibility resets phase.
 * @note Other GP/upper SR retained; no ports/dirty acknowledgement; CCR varies.
 */
PlayerHud_PlayerSelectionPhase:
    tst.w  playerHudEntryMarker(a5)
    bne.ps  PlayerHud_PlayerSelectionPhase_Update
    move.w  #PlayerHud_EntryInitialized, playerHudEntryMarker(a5)
    move.b  #HudRefresh_DirtyPortrait, playerHudUpdateFlags(a5)
    clr.w  playerHudPortraitCacheState(a5)
    bsr.w  PlayerHud_QueueTiles
    bsr.w  PlayerHud_DrawSelectionFrame
PlayerHud_PlayerSelectionPhase_Update:
    bsr.w  PlayerHud_DrawSelectPlayerText
    bsr.w  PlayerHud_CanEnterSelection
    tst.w  d0
    beq.w  PlayerHud_ResetLifecyclePhase
    move.b  playerPressedInput(a5), d0
    andi.b  #PadButton_ActionByteMask, d0
    bne.ps  PlayerHud_EnterWeaponSelectionPhase
    bsr.ps  PlayerHud_UpdatePlayerChoice
    bsr.w  PlayerHud_DrawPortrait
    bsr.w  PlayerHud_QueuePortraitTiles
    bra.w  PlayerHud_UpdateSelectionSat

/* Direction input is a single toggle, including opposing/simultaneous bits.
 * @input A5.l current player record, shot variant 0/4
 * @trash D0
 * @effect Nonzero pressed low nibble XORs choice with 4, marks bit 0 and
 *         invalidates portrait cache. No direction leaves record unchanged.
 * @note D0.b=input&$F, other bits retained; NZVC=$4, X/upper SR retained.
 */
PlayerHud_UpdatePlayerChoice:
    move.b  playerPressedInput(a5), d0
    andi.b  #PadButton_DirectionMask, d0
    beq.ps  PlayerHud_UpdatePlayerChoice_Done
    eori.w  #PlayerShotVariant_ToggleMask, playerShotVariant(a5)
    bset  #HudRefresh_PortraitBit, playerHudUpdateFlags(a5)
    clr.w  playerHudPortraitCacheState(a5)
PlayerHud_UpdatePlayerChoice_Done:
    rts

PlayerHud_EnterWeaponSelectionPhase:
    move.w  #PlayerHud_PhaseWeaponSelection, playerHudLifecyclePhase(a5)
    clr.w  playerHudEntryMarker(a5)
    rts

/* Same entry frame/cache work as player selection, with independent text.
 * Action bits activate before weapon/portrait/SAT updates; directional priority
 * is up, right, down, left. A choice change does not itself mark refresh.
 * @input A4.l row-1 half
 * @input A5.l matching player record
 * @trash D0 D1 D2 D3 D7 A0 A1 A2 A3 A5
 * @effect Selection display/cache/phase/primary weapon; activation may change
 *         player/RNG/sound fields. May enqueue alphabet/portrait DMA.
 * @note Other GP/upper SR retained, CCR path-dependent; no ports/acknowledgement.
 */
PlayerHud_WeaponSelectionPhase:
    tst.w  playerHudEntryMarker(a5)
    bne.ps  PlayerHud_WeaponSelectionPhase_Update
    move.w  #PlayerHud_EntryInitialized, playerHudEntryMarker(a5)
    move.b  #HudRefresh_DirtyPortrait, playerHudUpdateFlags(a5)
    clr.w  playerHudPortraitCacheState(a5)
    bsr.w  PlayerHud_QueueTiles
    bsr.w  PlayerHud_DrawSelectionFrame
PlayerHud_WeaponSelectionPhase_Update:
    bsr.w  PlayerHud_DrawSelectWeaponText
    bsr.w  PlayerHud_CanEnterSelection
    tst.w  d0
    beq.w  PlayerHud_ResetLifecyclePhase
    move.b  playerPressedInput(a5), d0
    andi.b  #PadButton_ActionByteMask, d0
    bne.ps  PlayerHud_EnterActiveStatusPhase
    bsr.ps  PlayerHud_UpdateWeaponChoice
    bsr.w  PlayerHud_DrawPortrait
    bsr.w  PlayerHud_QueuePortraitTiles
    bra.w  PlayerHud_UpdateSelectionSat

/*
 * Direction bits cycle the four weapon selector offsets $04/$08/$0C/$10.
 * Up/right wins over down/left; opposing inputs never cancel. Bounds are signed
 * original word tests, not an arbitrary-value modulo operation.
 * @input A5.l current record with primary weapon 4/8/C/10
 * @trash D0
 * @effect Changes only primary weapon; no refresh/cache/queue/hardware writes.
 * @note D0 upper word retained; lower word is chosen weapon, or only its low
 *       byte replaced by input on no-direction path. CCR/X path-dependent.
 */
PlayerHud_UpdateWeaponChoice:
    move.b  playerPressedInput(a5), d0
    btst  #PadButton_UpBit, d0
    bne.ps  PlayerHud_UpdateWeaponChoice_Next
    btst  #PadButton_RightBit, d0
    bne.ps  PlayerHud_UpdateWeaponChoice_Next
    btst  #PadButton_DownBit, d0
    bne.ps  PlayerHud_UpdateWeaponChoice_Previous
    btst  #PadButton_LeftBit, d0
    bne.ps  PlayerHud_UpdateWeaponChoice_Previous
    rts
PlayerHud_UpdateWeaponChoice_Next:
    move.w  playerPrimaryWeapon(a5), d0
    addq.w  #0x4, d0
    cmpi.w  #0x0010, d0
    ble.ps  PlayerHud_UpdateWeaponChoice_Store
    move.w  #0x0004, d0
    bra.ps  PlayerHud_UpdateWeaponChoice_Store
PlayerHud_UpdateWeaponChoice_Previous:
    move.w  playerPrimaryWeapon(a5), d0
    subq.w  #0x4, d0
    bgt.ps  PlayerHud_UpdateWeaponChoice_Store
    move.w  #0x0010, d0
PlayerHud_UpdateWeaponChoice_Store:
    move.w  d0, playerPrimaryWeapon(a5)
    rts

/* Activation rebuilds gameplay fields and may split the partner's vitality;
 * HUD phase C/marker 0 are published afterwards, so rendering waits one call.
 * @input A5.l current player record
 * @trash D0 A5
 * @effect PlayerSelect_ActivateCurrentPlayer effects, then phase C/marker 0.
 * @note A5 normalized to the selected fixed record; other GP/upper SR retained;
 *       final NZVC=$4, X from activation.
 */
PlayerHud_EnterActiveStatusPhase:
    jsr  PlayerSelect_ActivateCurrentPlayer.l
    move.w  #PlayerHud_PhaseActiveStatus, playerHudLifecyclePhase(a5)
    clr.w  playerHudEntryMarker(a5)
    rts

/* First entry marks $87 and builds the frame. An inactive own bit resets only
 * if the FULL active-mask byte is nonzero; mask zero still renders this call.
 * Portrait/score/vitality run before palette selection can set refresh bit 2.
 * @input A4.l row-1 half
 * @input A5.l matching player record
 * @trash D0 D1 D2 D3 D7 A0 A1 A2
 * @effect Entry/frame/portrait-cache, dirty bytes, Window, fixed SAT tiles and
 *         optional portrait DMA. No alphabet enqueue on active first entry.
 * @note Other GP/upper SR retained; CCR from reset or palette tail; no ports.
 */
PlayerHud_ActiveStatusPhase:
    tst.w  playerHudEntryMarker(a5)
    bne.ps  PlayerHud_ActiveStatusPhase_Update
    move.w  #PlayerHud_EntryInitialized, playerHudEntryMarker(a5)
    move.b  #HudRefresh_All, playerHudUpdateFlags(a5)
    bsr.ps  PlayerHud_DrawSelectionFrame
PlayerHud_ActiveStatusPhase_Update:
    bsr.ps  PlayerHud_IsPlayerMarkedActive
    bne.ps  PlayerHud_ActiveStatusPhase_Render
    tst.b  ActivePlayerMask.w
    bne.w  PlayerHud_ResetLifecyclePhase
PlayerHud_ActiveStatusPhase_Render:
    bsr.w  PlayerHud_DrawPortrait
    bsr.w  PlayerHud_QueuePortraitTiles
    bsr.w  PlayerHud_DrawScore
    bsr.w  PlayerHud_DrawVitality
    bsr.w  PlayerHud_UpdateSelectionSat
    bra.w  PlayerHud_UpdatePaletteFlash

/* Query only: exact P1 identity tests bit 0, otherwise bit 1; Z=not active.
 * GP retained; other NZVC from CMPA, X/upper SR retained; no writes. */
PlayerHud_IsPlayerMarkedActive:
    cmpa.w  #Player1Record, a5
    bne.ps  PlayerHud_IsPlayerMarkedActive_Player2
    btst  #ActivePlayer1Bit, ActivePlayerMask.w
    rts
PlayerHud_IsPlayerMarkedActive_Player2:
    btst  #ActivePlayer2Bit, ActivePlayerMask.w
    rts

/*
 * Clear this half and draw the two 2x2 selection marker blocks.
 * @input A4.l row-1 half
 * @input A5.l player record
 * @trash D0 D1 A0 A1 A2
 * @effect Marks bit 0, clears 60 words, writes markers in row-1/2 cols 14..17.
 * @note A0=A4+$74, D0.w=$FFFF, D1.w=$E7EB, upper words retained;
 *       NZVC=$8, X/upper SR retained. No SAT/queue/ports.
 */
PlayerHud_DrawSelectionFrame:
    bset  #HudRefresh_PortraitBit, playerHudUpdateFlags(a5)
    bsr.w  PlayerHud_ClearHalf
    lea.l  PlayerHud_Row1Markers(a4), a0
    move.w  #0xE7EC, (a0)+
    move.w  #0xEFEC, (a0)+
    move.w  #0xE7EC, (a0)+
    move.w  #0xEFEC, (a0)+
    lea.l  PlayerHud_NextMarkerRow(a0), a0
    move.w  #0xF7EC, (a0)+
    move.w  #0xFFEC, (a0)+
    move.w  #0xF7EC, (a0)+
    move.w  #0xFFEC, (a0)+
    rts

/* Refresh every 16 state frames or when ANY dirty bit is pending; frame bit 4
 * alternates text and a full cleared frame. Paused held-A forces text first.
 * @input A4.l row-1 half
 * @input A5.l matching player record
 * @trash D0 D1 A0 A1 A2 A3
 * @effect May mark bit 0 and write two eight-word text rows at columns 5..12,
 *         or redraw the whole selection frame. No queue/SAT/ports.
 * @note Quiet path retains A0-A3, D1; text path D0.w=$FFFF, A0=A4+$1A,
 *       A1=A4+$6A, A2/A3 after selected rows. Upper SR/X retained, NZVC varies.
 */
PlayerHud_DrawSelectPlayerText:
    move.b  RuntimeControlFlags.w, d0
    bpl.ps  PlayerHud_DrawSelectPlayerText_Blink
    btst  #VBlankControl_EnabledBit, d0
    beq.ps  PlayerHud_DrawSelectPlayerText_Blink
    move.b  Controller1_Held.w, d0
    or.b  Controller2_Held.w, d0
    andi.b  #PadButton_AMask, d0
    bne.ps  PlayerHud_DrawSelectPlayerText_Copy
PlayerHud_DrawSelectPlayerText_Blink:
    move.w  GameStateFrameCounter.w, d0
    andi.w  #0x000F, d0
    beq.ps  PlayerHud_DrawSelectPlayerText_Refresh
    tst.b  playerHudUpdateFlags(a5)
    beq.ps  PlayerHud_DrawSelectPlayerText_Done
PlayerHud_DrawSelectPlayerText_Refresh:
    btst  #GameStateFrame_16FrameToggleBit, GameStateFrameCounter_LowByte.w
    beq.s  PlayerHud_DrawSelectionFrame
PlayerHud_DrawSelectPlayerText_Copy:
    bset  #HudRefresh_PortraitBit, playerHudUpdateFlags(a5)
    lea.l  PlayerHud_Row1Caption(a4), a0
    lea.l  PlayerHud_Row2Caption(a4), a1
    cmpa.w  #Player1Record, a5
    bne.ps  PlayerHud_DrawSelectPlayerText_Player2
    lea.l  PlayerHud_P1SelectPlayerRow1(pc), a2
    .if GH_PERF == 0
    nop
    .endif
    lea.l  PlayerHud_P1SelectPlayerRow2(pc), a3
    .if GH_PERF == 0
    nop
    .endif
    move.w  #0x0007, d0
PlayerHud_DrawSelectPlayerText_CopyP1:
    move.w  (a2)+, (a0)+
    move.w  (a3)+, (a1)+
    dbra  d0, PlayerHud_DrawSelectPlayerText_CopyP1
PlayerHud_DrawSelectPlayerText_Done:
    rts
PlayerHud_DrawSelectPlayerText_Player2:
    lea.l  PlayerHud_P2SelectPlayerRow1(pc), a2
    .if GH_PERF == 0
    nop
    .endif
    lea.l  PlayerHud_P2SelectPlayerRow2(pc), a3
    .if GH_PERF == 0
    nop
    .endif
    move.w  #0x0007, d0
PlayerHud_DrawSelectPlayerText_CopyP2:
    move.w  (a2)+, (a0)+
    move.w  (a3)+, (a1)+
    dbra  d0, PlayerHud_DrawSelectPlayerText_CopyP2
    rts

PlayerHud_P1SelectPlayerRow1:
    HudWindowText 0xE5C0," SELECT "
PlayerHud_P1SelectPlayerRow2:
    HudWindowText 0xE5C0," PLAYER "
PlayerHud_P2SelectPlayerRow1:
    HudWindowText 0xE5E0," SELECT "
PlayerHud_P2SelectPlayerRow2:
    HudWindowText 0xE5E0," PLAYER "

/* Weapon caption uses the same refresh/blink/override contract as player text.
 * @input A4.l row-1 half
 * @input A5.l matching player record
 * @trash D0 D1 A0 A1 A2 A3
 * @effect May mark bit 0 and copy SELECT/WEAPON or rebuild the selection frame.
 * @note Same GP/CCR/SR boundaries as DrawSelectPlayerText; no queue/SAT/ports.
 */
PlayerHud_DrawSelectWeaponText:
    move.b  RuntimeControlFlags.w, d0
    bpl.ps  PlayerHud_DrawSelectWeaponText_Blink
    btst  #VBlankControl_EnabledBit, d0
    beq.ps  PlayerHud_DrawSelectWeaponText_Blink
    move.b  Controller1_Held.w, d0
    or.b  Controller2_Held.w, d0
    andi.b  #PadButton_AMask, d0
    bne.ps  PlayerHud_DrawSelectWeaponText_Copy
PlayerHud_DrawSelectWeaponText_Blink:
    move.w  GameStateFrameCounter.w, d0
    andi.w  #0x000F, d0
    beq.ps  PlayerHud_DrawSelectWeaponText_Refresh
    tst.b  playerHudUpdateFlags(a5)
    beq.ps  PlayerHud_DrawSelectWeaponText_Done
PlayerHud_DrawSelectWeaponText_Refresh:
    btst  #GameStateFrame_16FrameToggleBit, GameStateFrameCounter_LowByte.w
    beq.w  PlayerHud_DrawSelectionFrame
PlayerHud_DrawSelectWeaponText_Copy:
    bset  #HudRefresh_PortraitBit, playerHudUpdateFlags(a5)
    lea.l  PlayerHud_Row1Caption(a4), a0
    lea.l  PlayerHud_Row2Caption(a4), a1
    cmpa.w  #Player1Record, a5
    bne.ps  PlayerHud_DrawSelectWeaponText_Player2
    lea.l  PlayerHud_P1SelectWeaponRow1(pc), a2
    .if GH_PERF == 0
    nop
    .endif
    lea.l  PlayerHud_P1SelectWeaponRow2(pc), a3
    .if GH_PERF == 0
    nop
    .endif
    move.w  #0x0007, d0
PlayerHud_DrawSelectWeaponText_CopyP1:
    move.w  (a2)+, (a0)+
    move.w  (a3)+, (a1)+
    dbra  d0, PlayerHud_DrawSelectWeaponText_CopyP1
PlayerHud_DrawSelectWeaponText_Done:
    rts
PlayerHud_DrawSelectWeaponText_Player2:
    lea.l  PlayerHud_P2SelectWeaponRow1(pc), a2
    .if GH_PERF == 0
    nop
    .endif
    lea.l  PlayerHud_P2SelectWeaponRow2(pc), a3
    .if GH_PERF == 0
    nop
    .endif
    move.w  #0x0007, d0
PlayerHud_DrawSelectWeaponText_CopyP2:
    move.w  (a2)+, (a0)+
    move.w  (a3)+, (a1)+
    dbra  d0, PlayerHud_DrawSelectWeaponText_CopyP2
    rts

PlayerHud_P1SelectWeaponRow1:
    HudWindowText 0xE5C0," SELECT "
PlayerHud_P1SelectWeaponRow2:
    HudWindowText 0xE5C0," WEAPON "
PlayerHud_P2SelectWeaponRow1:
    HudWindowText 0xE5E0," SELECT "
PlayerHud_P2SelectWeaponRow2:
    HudWindowText 0xE5E0," WEAPON "

/*
 * Install a 3x2 portrait tilemap. XOR selects the player's palette line while
 * retaining the common tile indices.
 * @input A4.l row-1 half
 * @input A5.l player record; refresh bit 0 gates all work
 * @trash D1 D2 D3 A0 A1
 * @effect Writes only six portrait words at row-1/2 cols 1..3.
 * @note Active path A0=A4+$58, A1 after six attributes, D2.l=$0000FFFF,
 *       D1.w=$4000/$6000, D3.w=last output; upper D1/D3 retained;
 *       NZVC=$8, X/upper SR retained. Quiet path changes only Z via BTST.
 */
PlayerHud_DrawPortrait:
    btst  #HudRefresh_PortraitBit, playerHudUpdateFlags(a5)
    beq.ps  PlayerHud_DrawPortrait_Done
    move.w  #0x4000, d1
    cmpa.w  #Player1Record, a5
    beq.ps  PlayerHud_DrawPortrait_HavePalette
    move.w  #0x6000, d1
PlayerHud_DrawPortrait_HavePalette:
    lea.l  PlayerHud_Row1Portrait(a4), a0
    lea.l  PlayerHud_P1PortraitAttributes(pc), a1
    .if GH_PERF == 0
    nop
    .endif
    cmpa.w  #Player1Record, a5
    beq.ps  PlayerHud_DrawPortrait_Copy
    lea.l  PlayerHud_P2PortraitAttributes(pc), a1
    .if GH_PERF == 0
    nop
    .endif
PlayerHud_DrawPortrait_Copy:
    moveq  #2, d2
PlayerHud_DrawPortrait_Top:
    move.w  (a1)+, d3
    eor.w  d1, d3
    move.w  d3, (a0)+
    dbra  d2, PlayerHud_DrawPortrait_Top
    lea.l  PlayerHud_NextPortraitRow(a0), a0
    moveq  #2, d2
PlayerHud_DrawPortrait_Bottom:
    move.w  (a1)+, d3
    eor.w  d1, d3
    move.w  d3, (a0)+
    dbra  d2, PlayerHud_DrawPortrait_Bottom
PlayerHud_DrawPortrait_Done:
    rts

PlayerHud_P1PortraitAttributes:
    .2byte  0x87DA,0x87DB,0x87DC,0x87DD,0x87DE,0x87DF
PlayerHud_P2PortraitAttributes:
    .2byte  0x87E5,0x87E6,0x87E7,0x87E8,0x87E9,0x87EA

/*
 * playerScoreBcd stores a nine-digit packed-BCD score. Leading zeros
 * are blanked, except that an all-zero score leaves one final zero visible.
 * @input A4.l row-1 half
 * @input A5.l player record; refresh bit 1 gates work
 * @trash D0 D1 D2 D3 A0 A1
 * @effect Writes nine words at row-1 cols 5..13; no flags/queue/ports.
 * @note Ignores first byte's high nibble; no decimal-nibble validation.
 *       Active path A0=A4+$1C, A1=A5+$69, D0.w=$FFFF, D2.w=last byte,
 *       D1.w=last tile, D3=1 (full MOVEQ); D0-D2 upper words retained.
 *       X cleared by digit ADDI; NZVC=0 for a nonzero score, $8 for forced
 *       final zero. Quiet path only updates Z via BTST.
 */
PlayerHud_DrawScore:
    btst  #HudRefresh_ScoreBit, playerHudUpdateFlags(a5)
    beq.ps  PlayerHud_DrawScore_Done
    lea.l  PlayerHud_Row1Caption(a4), a0
    lea.l  playerScoreBcd(a5), a1
    clr.w  d3
    clr.w  d1
    move.b  (a1)+, d1
    bsr.ps  PlayerHud_DrawScoreDigit
    move.w  #0x0003, d0
PlayerHud_DrawScore_ByteLoop:
    clr.w  d1
    move.b  (a1)+, d1
    move.w  d1, d2
    lsr.w  #0x4, d1
    bsr.ps  PlayerHud_DrawScoreDigit
    move.w  d2, d1
    bsr.ps  PlayerHud_DrawScoreDigit
    dbra  d0, PlayerHud_DrawScore_ByteLoop
    tst.w  d3
    bne.ps  PlayerHud_DrawScore_Done
    lea.l  PlayerHud_PreviousWord(a0), a0
    moveq  #1, d3
    clr.w  d1
    bsr.ps  PlayerHud_DrawScoreDigit
PlayerHud_DrawScore_Done:
    rts
/* Private digit append: D3 zero suppresses leading zero; no digit validation.
 * @input D1.w low nibble
 * @input D3.w nonzero once a significant digit has appeared
 * @input A0.l writable tile word
 * @trash D1 D3 A0
 * @effect Appends blank or $E7ED+nibble. No record/queue/port writes.
 * @note A0 advances 2; D3=1 only for nonzero nibble; D1 upper retained;
 *       NZVC=$8, X cleared by ADDI of the nibble; upper SR retained.
 */
PlayerHud_DrawScoreDigit:
    andi.w  #0x000F, d1
    beq.ps  PlayerHud_DrawScoreDigit_CheckLeading
    moveq  #1, d3
PlayerHud_DrawScoreDigit_CheckLeading:
    addi.w  #0xE7ED, d1
    tst.w  d3
    bne.ps  PlayerHud_DrawScoreDigit_Store
    move.w  #0xE7EB, d1
PlayerHud_DrawScoreDigit_Store:
    move.w  d1, (a0)+
    rts

/* Rebuild the nine-word graphic prefix and right-align at most four decimal
 * digits. Signed-negative vitality leaves its prefix zero untouched; >9999
 * silently keeps only four trailing digits. DIVU is safe on nonnegative words.
 * @input A4.l row-1 half
 * @input A5.l player record; refresh bit 2 gates work
 * @trash D0 D1 A0 A1
 * @effect Writes row-2 cols 5..13, including the five-cell VITALITY artwork.
 * @note A1 ends after prefix. Negative path D0.w=value, D1.w=$FFFF,
 *       A0=A4+$6C, NZVC=$8, X retained. Nonnegative path D0 long is packed
 *       remaining quotient/tile, A0 walks backwards 1..4 words, D1 remaining
 *       DBRA count, X=0, NZVC from final tile/SWAP; upper SR retained.
 *       Quiet path only updates Z via BTST; no flags/queue/ports.
 */
PlayerHud_DrawVitality:
    btst  #HudRefresh_VitalityBit, playerHudUpdateFlags(a5)
    beq.ps  PlayerHud_DrawVitality_Done
    lea.l  PlayerHud_Row2Caption(a4), a0
    lea.l  PlayerHud_VitalityPrefix(pc), a1
    .if GH_PERF == 0
    nop
    .endif
    move.w  #0x0008, d1
PlayerHud_DrawVitality_CopyPrefix:
    move.w  (a1)+, (a0)+
    dbra  d1, PlayerHud_DrawVitality_CopyPrefix
    move.w  recVitality(a5), d0
    bmi.ps  PlayerHud_DrawVitality_Done
    move.w  #0x0003, d1
PlayerHud_DrawVitality_DigitLoop:
    ext.l  d0
    divu.w  #0x000A, d0
    beq.ps  PlayerHud_DrawVitality_LastDigit
    swap  d0
    addi.w  #0xE7ED, d0
    move.w  d0, -(a0)
    swap  d0
    dbra  d1, PlayerHud_DrawVitality_DigitLoop
PlayerHud_DrawVitality_Done:
    rts
PlayerHud_DrawVitality_LastDigit:
    swap  d0
    addi.w  #0xE7ED, d0
    move.w  d0, -(a0)
    rts

PlayerHud_VitalityPrefix:
    .2byte  0xE7E0,0xE7E1,0xE7E2,0xE7E3,0xE7E4,0xE7EB,0xE7EB,0xE7EB,0xE7ED

/*
 * Queue one of four six-tile portrait variants. playerShotVariant(a5) selects the character;
 * vitality below 50 selects the alternate (damaged) artwork. P1 and P2 use
 * distinct VRAM destinations matching their portrait tile-attribute tables.
 * @input A5.l player record; bits 0/2 enable the cache check
 * @trash D0 D1 D7 A0 A1
 * @effect May update normal/damaged cache and enqueue one 16-byte record for
 *         six tiles. Signed vitality <50 (including negative) selects damaged.
 * @note Cache ignores shot variant; producers must invalidate it when that
 *       choice changes. Nonzero variant selects choice1. No ports/masking/
 *       capacity guard. Enqueue A1=payload start, D0.w=dest+$C0, D1.l=4,
 *       D7.w=$9704, A0=cursor-16; upper D0/D7/SR retained, X=0 and NZVC
 *       from cursor. Cache-hit/gated paths have branch-dependent CCR/GP.
 */
PlayerHud_QueuePortraitTiles:
    btst  #HudRefresh_VitalityBit, playerHudUpdateFlags(a5)
    bne.ps  PlayerHud_QueuePortraitTiles_Select
    btst  #HudRefresh_PortraitBit, playerHudUpdateFlags(a5)
    beq.ps  PlayerHud_QueuePortraitTiles_Done
PlayerHud_QueuePortraitTiles_Select:
    cmpa.w  #Player1Record, a5
    bne.ps  PlayerHud_QueuePortraitTiles_Player2
    move.w  #HudPortrait_Player1Vram, d0
    cmpi.w  #0x0032, recVitality(a5)
    blt.ps  PlayerHud_QueuePortraitTiles_Damaged
PlayerHud_QueuePortraitTiles_Normal:
    cmpi.w  #HudPortrait_CacheNormal, playerHudPortraitCacheState(a5)
    beq.ps  PlayerHud_QueuePortraitTiles_Done
    move.w  #HudPortrait_CacheNormal, playerHudPortraitCacheState(a5)
    tst.w  playerShotVariant(a5)
    bne.ps  PlayerHud_QueuePortraitTiles_NormalChoice1
    lea.l  PlayerHud_PortraitChoice0Normal.l, a1
    bra.ps  PlayerHud_QueuePortraitTiles_Enqueue
PlayerHud_QueuePortraitTiles_NormalChoice1:
    lea.l  PlayerHud_PortraitChoice1Normal.l, a1
    bra.ps  PlayerHud_QueuePortraitTiles_Enqueue
PlayerHud_QueuePortraitTiles_Player2:
    move.w  #HudPortrait_Player2Vram, d0
    cmpi.w  #0x0032, recVitality(a5)
    bge.s  PlayerHud_QueuePortraitTiles_Normal
PlayerHud_QueuePortraitTiles_Damaged:
    cmpi.w  #HudPortrait_CacheDamaged, playerHudPortraitCacheState(a5)
    beq.ps  PlayerHud_QueuePortraitTiles_Done
    move.w  #HudPortrait_CacheDamaged, playerHudPortraitCacheState(a5)
    tst.w  playerShotVariant(a5)
    bne.ps  PlayerHud_QueuePortraitTiles_DamagedChoice1
    lea.l  PlayerHud_PortraitChoice0Damaged.l, a1
    bra.ps  PlayerHud_QueuePortraitTiles_Enqueue
PlayerHud_QueuePortraitTiles_DamagedChoice1:
    lea.l  PlayerHud_PortraitChoice1Damaged.l, a1
PlayerHud_QueuePortraitTiles_Enqueue:
    movea.w  VdpDmaQueue_Cursor.w, a0
    jsr  VdpDmaQueue_AppendLengthPrefixedTransfer.l
    move.w  a0, VdpDmaQueue_Cursor.w
PlayerHud_QueuePortraitTiles_Done:
    rts

/*
 * Update the tile words of the two preallocated selection SAT records. Primary
 * and secondary weapon values 0/4/8/C/10 become word-table offsets 0/2/4/6/8;
 * playerWeaponSelectionMode(a5) can hide either record.
 * @input A5.l matching player record; mode HIGH BYTE bits 0/1 force visibility
 * @trash D0 A0
 * @effect Writes only E004/E00C (P1) or E014/E01C (P2); frame bit 0 blinks
 *         any component whose mode bit is clear. No queue/dirty/port writes.
 * @note A0 ends at second tile word, D0.w=secondary value ASR 1 or zero;
 *       upper word retained, NZVC from final table word, X=0 on valid values;
 *       upper SR retained. No range/alignment check for malformed values.
 */
PlayerHud_UpdateSelectionSat:
    lea.l  (SpriteAttributeBuffer+SpriteSat_TileAttributes).w, a0
    cmpa.w  #Player1Record, a5
    beq.ps  PlayerHud_UpdateSelectionSat_First
    lea.l  (SpriteAttributeBuffer+2*SpriteSat_EntryBytes+SpriteSat_TileAttributes).w, a0
PlayerHud_UpdateSelectionSat_First:
    move.w  playerPrimaryWeapon(a5), d0
    btst  #PlayerWeaponMode_PrimaryBit, playerWeaponSelectionMode(a5)
    bne.ps  PlayerHud_UpdateSelectionSat_FirstLookup
    btst  #GameStateFrame_ParityBit, GameStateFrameCounter_LowByte.w
    beq.ps  PlayerHud_UpdateSelectionSat_FirstLookup
    clr.w  d0
PlayerHud_UpdateSelectionSat_FirstLookup:
    bsr.ps  PlayerHud_WriteSelectionSatTile
    lea.l  (SpriteAttributeBuffer+SpriteSat_EntryBytes+SpriteSat_TileAttributes).w, a0
    cmpa.w  #Player1Record, a5
    beq.ps  PlayerHud_UpdateSelectionSat_Second
    lea.l  (SpriteAttributeBuffer+3*SpriteSat_EntryBytes+SpriteSat_TileAttributes).w, a0
PlayerHud_UpdateSelectionSat_Second:
    move.w  playerSecondaryWeapon(a5), d0
    btst  #PlayerWeaponMode_SecondaryBit, playerWeaponSelectionMode(a5)
    bne.ps  PlayerHud_WriteSelectionSatTile
    btst  #GameStateFrame_ParityBit, GameStateFrameCounter_LowByte.w
    beq.ps  PlayerHud_WriteSelectionSatTile
    clr.w  d0
/* Private word lookup; D0 is a weapon value 0/4/8/C/10, not a tile index.
 * @input D0.w weapon value
 * @input A0.l writable SAT tile word
 * @trash D0
 * @effect Writes one selected tile word, leaves A0 unchanged.
 * @note D0.w ASR 1, upper retained; X=0 for valid values, NZVC from tile;
 *       upper SR retained. No bounds/alignment guard.
 */
PlayerHud_WriteSelectionSatTile:
    asr.w  #0x1, d0
    move.w  PlayerHud_SelectionSatTileTable(pc, d0.w), (a0)
    rts

PlayerHud_SelectionSatTileTable:
    .2byte  0x0000,0x868C,0xE690,0x8694,0x8698
