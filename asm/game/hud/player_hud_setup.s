/* MODULE OWNERSHIP */
/* @module player_hud_setup $00A7B8 $00A82A */
/* @region m68k_code player_hud_clear_window_shadow $00A7B8 $00A7CC */
/* @region m68k_code player_hud_initialize_sat_records $00A7CC $00A82A */
/* END MODULE OWNERSHIP */
/*
 * Stage-entry setup of the Window shadow and reserved HUD sprite prefix.
 *
 * The VDP Window plane is configured at VRAM $D000 and covers the top three
 * tile rows.  Its 40x3 word shadow lives at $FFFFB200.  BizHawk write traces
 * confirm the first routine clears exactly that shadow; VBlank later uploads
 * the three rows when either player's HUD update-flags byte is nonzero.
 * Scene-map finalization calls these before HUD update; renderer BeginFrame
 * retains the six-entry reservation. Neither helper submits hardware work,
 * sets a HUD dirty byte, or initializes the renderer's priority buckets.
 */

    .section .rom.player_hud_setup,"ax",@progbits

    .global PlayerHud_ClearWindowShadow
    .global PlayerHud_InitializeSatRecords

    .include "../../gnu/game_ram.inc"
    .include "../../gnu/game/hud.inc"

/*
 * Fill the packed 40x3 Window shadow; do not touch its following padding.
 * @output A1.l end of shadow ($FFFFB2F0)
 * @output D0.w $FFFF after 120 iterations
 * @output D1.w blank tile attributes ($E7EB)
 * @trash D0 D1 A1
 * @effect Writes exactly $FFFFB200..$FFFFB2EF; no queue/VDP writes.
 * @note D0/D1 upper words retained; NZVC=$8, X and upper SR retained.
 */
PlayerHud_ClearWindowShadow:
    lea.l  PlayerHudWindowShadow.w, a1
    move.w  #HudWindow_BlankAttributes, d1
    move.w  #HudWindow_Columns*HudWindow_Rows-1, d0
PlayerHud_ClearWindowShadow_Loop:
    move.w  d1, (a1)+
    dbra  d0, PlayerHud_ClearWindowShadow_Loop
    rts

/*
 * Seed six 8-byte sprite records in the SAT shadow.  Four are positioned in
 * two player pairs; two additional entries follow them. Every initial tile
 * word is zero. Size/link words are $0501..$0504/$0605/$0600, with the final
 * link zero. Y positions are $88/$80; X positions $F0/$100/$190/$1A0/$1/$0.
 * The cursor and entry counts reserve this prefix for later sprite emission;
 * this does not clear buckets or set frame-active/remaining-capacity state.
 * @output A3.l end of six-entry prefix ($FFFFE030)
 * @trash A3
 * @effect Writes $FFFFE000..$FFFFE02F and SAT cursor/count/reservation fields.
 * @note NZVC=0, X and upper SR retained; all data registers preserved.
 */
PlayerHud_InitializeSatRecords:
    lea.l  SpriteAttributeBuffer.w, a3
    move.l  #0x00880501, (a3)+
    move.l  #0x000000F0, (a3)+
    move.l  #0x00880502, (a3)+
    move.l  #0x00000100, (a3)+
    move.l  #0x00880503, (a3)+
    move.l  #0x00000190, (a3)+
    move.l  #0x00880504, (a3)+
    move.l  #0x000001A0, (a3)+
    move.l  #0x00800605, (a3)+
    move.l  #0x00000001, (a3)+
    move.l  #0x00800600, (a3)+
    move.l  #0x00000000, (a3)+
    move.w  a3, SpriteRendererSatWriteCursor.w
    move.b  #HudSat_ReservedEntries, SpriteRendererEmittedEntryCount.w
    move.w  #HudSat_ReservedEntries, SpriteRendererReservedEntryCount.w
    rts
