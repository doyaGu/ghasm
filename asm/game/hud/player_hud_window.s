/* MODULE OWNERSHIP */
/* @module player_hud_window $00AF54 $00B188 */
/* @region m68k_code player_hud_window_helpers_a $00AF54 $00B00C */
/* @region structured_data player_hud_join_prompt_rows $00B00C $00B0AC */
/* @region m68k_code player_hud_palette_flash $00B0AC $00B188 */
/* @external VdpDmaQueue_AppendLengthPrefixedTransfer $001B86 */
/* @external PlayerHud_SharedTiles $0D5C1C */
/* END MODULE OWNERSHIP */
/*
 * Player HUD Window-plane helpers.
 *
 * A4 points at the player's 20-column half of Window row 1:
 * player 1: $FFFFB250
 * player 2: $FFFFB278
 * A4-$50 and A4+$50 address the same half in rows 0 and 2.  A5 points at the
 * corresponding player record ($FFFFA400 or $FFFFA600).  Runtime write probes
 * connect these routines to the exact words uploaded to VRAM $D000/$D080/$D100.
 * The HUD controller owns dirty-byte publication, except the palette selector
 * may set refresh bit 2. VBlank consumes any nonzero byte and clears both.
 * Setup owns the six-entry SAT reservation. These helpers alter two tile
 * words per player, not SAT links/counts, and never issue VDP port writes.
 */

    .section .rom.player_hud_window,"ax",@progbits

    .global PlayerHud_ClearHalf
    .global PlayerHud_HideSatPair
    .global PlayerHud_QueueTiles
    .global PlayerHud_DrawJoinPrompt
    .global PlayerHud_UpdatePaletteFlash

    .extern VdpDmaQueue_AppendLengthPrefixedTransfer
    .extern PlayerHud_SharedTiles

    .include "../../gnu/game_ram.inc"
    .include "../../gnu/objects/record_fields.inc"
    .include "../../gnu/game/player_fields.inc"
    .include "../../gnu/game/hud.inc"
    .include "../../gnu/sprite_formats.inc"
    .include "../../gnu/hardware/input.inc"
    .include "../../gnu/system/vblank_tasks.inc"

    .equ PlayerHudWindow_Row0Offset, -HudWindow_RowBytes
    .equ PlayerHudWindow_Row2Offset, HudWindow_RowBytes
    .equ PlayerHudWindow_Row1PaletteOffset, 0x08
    .equ PlayerHudWindow_Row2PaletteOffset, 0x58
    .equ PlayerHudSatRecord_FirstTileWord, SpriteSat_TileAttributes
    .equ PlayerHudSatRecord_SecondTileWord, SpriteSat_EntryBytes+SpriteSat_TileAttributes

/*
 * Clear one player's 20-column half in all three Window rows.
 * @input A4.l row-1 half ($FFFFB250/$FFFFB278)
 * @output D0.w $FFFF after 20 iterations
 * @output D1.w blank attributes ($E7EB)
 * @trash D0 D1 A0 A1 A2
 * @effect Writes 60 words; other half and dirty flags retained, no queue/ports.
 * @note A0/A1/A2 end at A4-$28/A4+$28/A4+$78. D0/D1 upper words
 *       retained; NZVC=$8, X and upper SR retained. A5 is unused.
 */
PlayerHud_ClearHalf:
    lea.l  PlayerHudWindow_Row0Offset(a4), a0
    movea.l  a4, a1
    lea.l  PlayerHudWindow_Row2Offset(a4), a2
    move.w  #HudWindow_BlankAttributes, d1
    move.w  #HudWindow_HalfColumns-1, d0
PlayerHud_ClearHalf_Loop:
    move.w  d1, (a0)+
    move.w  d1, (a1)+
    move.w  d1, (a2)+
    dbra  d0, PlayerHud_ClearHalf_Loop
    rts

/*
 * Clear the tile words of the two preallocated SAT records for this player.
 * The original hiding convention is tile zero, not a changed Y coordinate.
 * Each player
 * owns two records in the six-record block created by PlayerHud_InitializeSatRecords.
 * @input A5.l player identity (exact $FFFFA400 selects P1; all others P2)
 * @output D1.w SAT pair byte offset ($0/$10), upper word retained
 * @output A0.l SAT base ($FFFFE000)
 * @output A1.l second tile word ($FFFFE00C/$FFFFE01C)
 * @trash D1 A0 A1
 * @effect Clears only two SAT tile words; links/coordinates/counts retained.
 * @note NZVC=$4, X and upper SR retained; no dirty/queue/hardware writes.
 */
PlayerHud_HideSatPair:
    move.w  #0x0000, d1
    cmpa.w  #Player1Record, a5
    beq.ps  PlayerHud_HideSatPair_HaveOffset
    move.w  #0x0010, d1
PlayerHud_HideSatPair_HaveOffset:
    lea.l  SpriteAttributeBuffer.w, a0
    lea.l  PlayerHudSatRecord_FirstTileWord(a0, d1.w), a1
    clr.w  (a1)
    lea.l  PlayerHudSatRecord_SecondTileWord(a0, d1.w), a1
    clr.w  (a1)
    rts

/*
 * Queue the shared HUD tile block at $0D5C1C.  Player 1 and player 2 use
 * separate VRAM destinations ($B800 and $BC00), which account for the $20-tile
 * index difference between the two prompt tables below.
 * @input A5.l player identity (exact $FFFFA400 selects P1; all others P2)
 * @output D0.w end of tile upload ($BB80/$BF80), upper word retained
 * @output A0.l decremented queue cursor
 * @output A1.l payload start (PlayerHud_SharedTiles+2)
 * @trash D0 D1 D7 A0 A1
 * @effect Publishes one reverse 16-byte DMA record for $0380 bytes/28 tiles.
 * @note D1.l=$6, D7.w=$9706 (upper retained); final NZVC from cursor,
 *       X=1, upper SR retained. Requires 16 free arena bytes and caller
 *       serialization against VBlank; no capacity check, masking or flush.
 */
PlayerHud_QueueTiles:
    lea.l  PlayerHud_SharedTiles.l, a1
    cmpa.w  #Player1Record, a5
    bne.ps  PlayerHud_QueueTiles_Player2
    move.w  #HudTiles_Player1Vram, d0
    movea.w  VdpDmaQueue_Cursor.w, a0
    jsr  VdpDmaQueue_AppendLengthPrefixedTransfer.l
    move.w  a0, VdpDmaQueue_Cursor.w
    rts
PlayerHud_QueueTiles_Player2:
    move.w  #HudTiles_Player2Vram, d0
    movea.w  VdpDmaQueue_Cursor.w, a0
    jsr  VdpDmaQueue_AppendLengthPrefixedTransfer.l
    move.w  a0, VdpDmaQueue_Cursor.w
    rts

/*
 * Replace rows 1 and 2 with the inactive-player prompt.  The two tables encode
 * "PRESS 1P"/"PRESS 2P" and "START BUTTON" using the HUD font tiles.
 * @input A4.l row-1 half ($FFFFB250/$FFFFB278)
 * @input A5.l player identity (exact $FFFFA400 selects P1; all others P2)
 * @output D0.w $FFFF, upper word retained
 * @trash D0 A0 A1 A2 A3
 * @effect Copies 40 words to rows 1/2; row 0/other half/dirty flags retained.
 * @note A0/A1 end at A4+$28/A4+$78; A2/A3 after selected 20-word
 *       source rows. NZVC=$8, X and upper SR retained; no queue/ports.
 */
PlayerHud_DrawJoinPrompt:
    movea.l  a4, a0
    lea.l  PlayerHudWindow_Row2Offset(a4), a1
    cmpa.w  #Player1Record, a5
    bne.ps  PlayerHud_DrawJoinPrompt_Player2
    lea.l  PlayerHud_P1PromptRow1(pc), a2
    .if GH_PERF == 0
    nop
    .endif
    lea.l  PlayerHud_P1PromptRow2(pc), a3
    .if GH_PERF == 0
    nop
    .endif
    move.w  #HudWindow_HalfColumns-1, d0
PlayerHud_DrawJoinPrompt_CopyP1:
    move.w  (a2)+, (a0)+
    move.w  (a3)+, (a1)+
    dbra  d0, PlayerHud_DrawJoinPrompt_CopyP1
    rts
PlayerHud_DrawJoinPrompt_Player2:
    lea.l  PlayerHud_P2PromptRow1(pc), a2
    .if GH_PERF == 0
    nop
    .endif
    lea.l  PlayerHud_P2PromptRow2(pc), a3
    .if GH_PERF == 0
    nop
    .endif
    move.w  #HudWindow_HalfColumns-1, d0
PlayerHud_DrawJoinPrompt_CopyP2:
    move.w  (a2)+, (a0)+
    move.w  (a3)+, (a1)+
    dbra  d0, PlayerHud_DrawJoinPrompt_CopyP2
    rts

PlayerHud_P1PromptRow1:
    HudWindowText 0xE5C0,"      PRESS 1P      "
PlayerHud_P1PromptRow2:
    HudWindowText 0xE5C0,"    START BUTTON    "
PlayerHud_P2PromptRow1:
    HudWindowText 0xE5E0,"      PRESS 2P      "
PlayerHud_P2PromptRow2:
    HudWindowText 0xE5E0,"    START BUTTON    "

/*
 * Choose palette line 2 or 3 from player vitality and the two-bit frame phase,
 * then rewrite only the palette bits in 54 cells: all 20 row-0 columns,
 * and row-1/2 column 0 plus columns 4..19. Six portrait cells are retained.
 * Low vitality therefore flashes without replacing any tile index or flip bit.
 * @input A4.l row-1 half ($FFFFB250/$FFFFB278)
 * @input A5.l matching player record ($FFFFA400/$FFFFA600)
 * @output D2.w palette line 2/3 ($4000/$6000), upper word retained
 * @trash D0 D1 D2 A0
 * @effect May set HUD refresh bit 2; writes 54 palette words iff the resulting
 *         entire update byte is nonzero. Does not clear that byte or submit DMA.
 * @note Writing path ends A0=A4+$78, D1.w=$FFFF, D0.w=last output;
 *       NZVC from last output. Quiet path retains A0, returns NZVC=$4.
 *       Upper words retained; X cleared for positive vitality, otherwise
 *       retained (including paused-A override); upper SR retained.
 */
PlayerHud_UpdatePaletteFlash:
    bsr.ps  PlayerHud_SelectPaletteBits
    tst.b  playerHudUpdateFlags(a5)
    beq.ps  PlayerHud_UpdatePaletteFlash_Done
    lea.l  PlayerHudWindow_Row0Offset(a4), a0
    move.w  #HudWindow_HalfColumns-1, d1
    bsr.ps  PlayerHud_ApplyPaletteBits
    lea.l  (a4), a0
    move.w  #0x0000, d1
    bsr.ps  PlayerHud_ApplyPaletteBits
    lea.l  PlayerHudWindow_Row1PaletteOffset(a4), a0
    move.w  #0x000F, d1
    bsr.ps  PlayerHud_ApplyPaletteBits
    lea.l  PlayerHudWindow_Row2Offset(a4), a0
    move.w  #0x0000, d1
    bsr.ps  PlayerHud_ApplyPaletteBits
    lea.l  PlayerHudWindow_Row2PaletteOffset(a4), a0
    move.w  #0x000F, d1
/*
 * Inclusive DBRA span; caller passes count-1 and only palette bits in D2.w.
 * The final call deliberately falls through here instead of using BSR.
 * @input A0.l writable word span
 * @input D1.w count-1
 * @input D2.w palette bits
 * @trash D0 D1 A0
 * @effect Replaces $6000 attribute bits of D1.w+1 words, advances A0.
 * @note D1.w ends $FFFF; D0.w last output; upper words retained;
 *       NZVC from output, X/upper SR retained. No queue/hardware writes.
 */
PlayerHud_ApplyPaletteBits:
    move.w  (a0), d0
    andi.w  #HudPalette_ClearMask, d0
    or.w  d2, d0
    move.w  d0, (a0)+
    dbra  d1, PlayerHud_ApplyPaletteBits
PlayerHud_UpdatePaletteFlash_Done:
    rts

/*
 * Four-phase duty cycle: signed vitality <=0 always line 2; 1..9/10..24/
 * 25..49 use 1/2/3 line-3 phases; >=50 always line 3. Phase zero/equality
 * mark refresh bit 2. Negative runtime with bit 6 and either held A forces
 * line 3 plus refresh, bypassing vitality and retaining all of D1.
 * @input A5.l readable player record with writable HUD update byte
 * @output D2.w line 2/3 ($4000/$6000), upper word retained
 * @trash D0 D1 D2
 * @effect May OR bit 2 into playerHudUpdateFlags; no other RAM/ports/queue.
 * @note Vitality path D1.w category 0..3; D0.w vitality if >=50, else
 *       frame&3. Override replaces only D0.b with held-A mask. Upper words
 *       retained; NZVC=0; positive-vitality path clears X, others retain it;
 *       upper SR retained. Does not clear previously pending refresh bits.
 */
PlayerHud_SelectPaletteBits:
    move.b  RuntimeControlFlags.w, d0
    bpl.ps  PlayerHud_SelectPaletteBits_FromVitality
    btst  #VBlankControl_EnabledBit, d0
    beq.ps  PlayerHud_SelectPaletteBits_FromVitality
    move.b  Controller1_Held.w, d0
    or.b  Controller2_Held.w, d0
    andi.b  #PadButton_AMask, d0
    beq.ps  PlayerHud_SelectPaletteBits_FromVitality
    bne.ps  PlayerHud_SelectPaletteBits_MarkDirtyLine3
PlayerHud_SelectPaletteBits_FromVitality:
    clr.w  d1
    move.w  recVitality(a5), d0
    bmi.ps  PlayerHud_SelectPaletteBits_NoVitality
    beq.ps  PlayerHud_SelectPaletteBits_NoVitality
    addq.w  #0x1, d1
    cmpi.w  #0x000A, d0
    blt.ps  PlayerHud_SelectPaletteBits_ComparePhase
    addq.w  #0x1, d1
    cmpi.w  #0x0019, d0
    blt.ps  PlayerHud_SelectPaletteBits_ComparePhase
    addq.w  #0x1, d1
    cmpi.w  #0x0032, d0
    bge.ps  PlayerHud_SelectPaletteBits_Line3
PlayerHud_SelectPaletteBits_ComparePhase:
    move.w  GameStateFrameCounter.w, d0
    andi.w  #0x0003, d0
    beq.ps  PlayerHud_SelectPaletteBits_MarkDirtyLine3
    cmp.w  d1, d0
    bgt.ps  PlayerHud_SelectPaletteBits_Line2
    blt.ps  PlayerHud_SelectPaletteBits_Line3
PlayerHud_SelectPaletteBits_MarkDirty:
    bset  #HudRefresh_PaletteBit, playerHudUpdateFlags(a5)
PlayerHud_SelectPaletteBits_Line2:
    move.w  #HudPalette_Line2, d2
    rts
PlayerHud_SelectPaletteBits_NoVitality:
    move.w  GameStateFrameCounter.w, d0
    andi.w  #0x0003, d0
    beq.s  PlayerHud_SelectPaletteBits_MarkDirty
    bra.s  PlayerHud_SelectPaletteBits_Line2
PlayerHud_SelectPaletteBits_MarkDirtyLine3:
    bset  #HudRefresh_PaletteBit, playerHudUpdateFlags(a5)
PlayerHud_SelectPaletteBits_Line3:
    move.w  #HudPalette_Line3, d2
    rts
