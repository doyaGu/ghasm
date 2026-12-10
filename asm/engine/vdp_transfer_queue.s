/* MODULE OWNERSHIP */
/* @module vdp_transfer_queue $001878 $001C32 */
/* @region m68k_code tilemap_dma_queue_clear_attributed_stream $001878 $00187C */
/* @region m68k_code tilemap_dma_queue_append_attributed_stream $00187C $0018F4 */
/* @region m68k_code tilemap_dma_queue_clear_uniform_stream $0018F4 $0018F8 */
/* @region m68k_code tilemap_dma_queue_append_uniform_stream $0018F8 $00196E */
/* @region m68k_code tilemap_dma_queue_append_decimal_value $00196E $001A06 */
/* @region structured_data decimal_place_values $001A06 $001A10 */
/* @region m68k_code tilemap_dma_queue_append_hex_value $001A10 $001AA8 */
/* @region structured_data hexadecimal_place_values $001AA8 $001AB0 */
/* @region m68k_code vdp_dma_queue_append_4x4_block $001AB0 $001AB8 */
/* @region m68k_code vdp_dma_queue_append_4x4_block_with_shadow $001AB8 $001B86 */
/* @region m68k_code vdp_dma_queue_append_length_prefixed_transfer $001B86 $001BE4 */
/* @region m68k_code palette_loader_four_lines $001BE4 $001BFE */
/* @region m68k_code palette_loader_copy_line $001BFE $001C32 */
/* END MODULE OWNERSHIP */
/*
 * VDP transfer-command construction used by game states and renderers. These
 * routines expand tilemap streams into the staging arena, queue DMA records,
 * upload 4x4 blocks and length-prefixed data, render numeric fields, and load
 * palette lines. Sprite rendering begins at $001C32.
 */
/*
 * Queue-arena contract: VdpDmaQueue_Cursor grows backward in fixed 16-byte
 * records (DMA length, autoincrement/source registers, then the two destination
 * words), while generated tilemap/number words grow forward from
 * VdpDmaStaging_Cursor. Stream and number helpers publish both cursors; block
 * helpers publish the queue cursor, and the length-prefixed helper leaves that
 * publication to its caller. VBlank_FlushDmaQueue drains records forward to
 * VdpDmaQueue_EmptyCursor ($FFFFF400). A nonempty drain resets both cursors;
 * an empty drain leaves the staging cursor unchanged. These helpers neither
 * mask interrupts nor check arena capacity; their caller owns serialization,
 * even source alignment, and bounded staging/command storage. Both cursors
 * start at $F400 and grow away from it, not toward each other.
 */

    .section .rom.vdp_transfer_queue,"ax",@progbits

    .global TilemapDmaQueue_AppendAttributedStream
    .global TilemapDmaQueue_AppendUniformStream
    .global TilemapDmaQueue_AppendHexValue
    .global VdpDmaQueue_Append4x4Block
    .global VdpDmaQueue_Append4x4BlockWithShadow
    .global VdpDmaQueue_AppendLengthPrefixedTransfer
    .global PaletteLoader_LoadFourLines

/*
 * Queue a tilemap/text stream whose records carry their own tile attributes.
 *
 * A0 points to one or more records:
 * dc.w tile_attributes
 * dc.l vdp_destination_command
 * dc.b tile_index...
 * dc.b $FE                    ; another record follows (word-aligned)
 * dc.b $FF                    ; end of stream
 *
 * The tile indices are widened to words in the forward-growing DMA source
 * buffer; the attribute byte retained in D0 becomes their high byte.  Matching
 * VDP DMA commands grow backwards from VdpDmaQueue_Cursor.  The entry at $1878
 * emits zero words for the same record layout, while $187C emits the encoded
 * tilemap words.
 */

    .include "../gnu/game_ram.inc"
    .include "../gnu/game_vdp.inc"
#include "../gnu/hardware/vdp.inc"

/* Native FE/FF stream controls and the shared unsigned-number tile font. */
    .equ TilemapStream_NextRecord, 0xFE
    .equ TilemapStream_End, 0xFF
    .equ NumberTile_LeadingBlank, 0xB4
    .equ NumberTile_DigitBase, 0xB5
    .equ DecimalField_DefaultWidth, 5
    .equ DecimalField_LastDivisorOffset, 8

    .equ TilemapBlock_RowBytes, 8
    .equ TilemapBlock_RowWords, TilemapBlock_RowBytes/2
    .equ TilemapBlock_Rows, 4
    .equ PaletteLine_Bytes, 32

/* Bounded private clear entry: no external root identified in linked source.
 * @input A0 word-aligned attributed stream, same domain as Append below
 * @trash D0-D3 A0-A2
 * @preserve D4-D7 A3-A6
 * @effect Emits zero tiles; publishes queue and staging cursors, no VDP writes.
 * @note Upper SR unchanged; CCR/X unspecified. No capacity/length validation.
 */

TilemapDmaQueue_ClearAttributedStream:
    clr.b  d3
    bra.s  TilemapDmaQueue_ProcessAttributedStream

/*
 * @input A0 word-aligned attributed records; each contains 1..255 tile bytes
 * @trash D0-D3 A0-A2
 * @preserve D4-D7 A3-A6
 * @effect Expands tiles into staging; publishes both cursors, no VDP writes.
 * @note FE aligns the next header, FF returns after the terminator. Only the
 *       attributes word's high byte survives. Count increments are byte-wide:
 *       an out-of-domain 256-tile record encodes DMA length zero, not 256.
 *       Empty records also encode zero (hardware length 65536); not a no-op.
 *       Upper SR unchanged; CCR/X unspecified. No capacity/length validation.
 */
TilemapDmaQueue_AppendAttributedStream:
    move.b  #0x1, d3
TilemapDmaQueue_ProcessAttributedStream:
    movea.w  VdpDmaQueue_Cursor.w, a1
    movea.w  VdpDmaStaging_Cursor.w, a2
TilemapDmaQueue_AttributedRecord:
    move.w  (a0)+, d0
    move.l  (a0)+, -(a1)
    move.l  a2, d1
    andi.l  #0xFFFFFF, d1
    lsr.l  #0x1, d1
    move.w  #VDP_RegCommand_DmaSourceLow, d2
    move.b  d1, d2
    move.w  d2, -(a1)
    lsr.l  #0x8, d1
    move.w  #VDP_RegCommand_DmaSourceMid, d2
    move.b  d1, d2
    move.w  d2, -(a1)
    lsr.l  #0x8, d1
    move.w  #VDP_RegCommand_DmaSourceHigh, d2
    move.b  d1, d2
    move.w  d2, -(a1)
    move.w  #VDP_AutoIncrement_2, -(a1)
    move.l  #VDP_DmaLengthCommands_HighLow(0x0000), d1
TilemapDmaQueue_AttributedTile:
    move.b  (a0)+, d0
    cmpi.b  #TilemapStream_NextRecord, d0
    beq.s  TilemapDmaQueue_NextAttributedRecord
    cmpi.b  #TilemapStream_End, d0
    beq.s  TilemapDmaQueue_FinishAttributedStream
    tst.b  d3
    beq.s  TilemapDmaQueue_ClearAttributedTile
    move.w  d0, (a2)+
    addq.b  #0x1, d1
    bra.s  TilemapDmaQueue_AttributedTile
TilemapDmaQueue_ClearAttributedTile:
    clr.w  (a2)+
    addq.b  #0x1, d1
    bra.s  TilemapDmaQueue_AttributedTile
TilemapDmaQueue_NextAttributedRecord:
    move.l  d1, -(a1)
    move.w  a0, d2
    btst  #0x0, d2
    beq.s  TilemapDmaQueue_AttributedRecord
    addq.l  #0x1, a0
    bra.s  TilemapDmaQueue_AttributedRecord
TilemapDmaQueue_FinishAttributedStream:
    move.l  d1, -(a1)
    move.w  a1, VdpDmaQueue_Cursor.w
    move.w  a2, VdpDmaStaging_Cursor.w
    rts

/*
 * Tilemap and general VDP DMA command builders.  The first pair consumes the
 * same FE/FF record stream as the attributed entry, but every record shares the
 * tile-attribute byte supplied in D0.  The number renderers convert unsigned
 * values to the game's tile-font indices ($B5 + digit, $B4 = leading blank).
 * The remaining entries queue 4x4 map blocks and length-prefixed uploads.
 */

/* Bounded private clear entry; no external root identified.
 * @input A0 word-aligned uniform stream, same domain as Append below
 * @trash D0-D3 A0-A2
 * @preserve D4-D7 A3-A6
 * @effect Emits zero tiles and publishes both cursors; no VDP writes.
 * @note Upper SR unchanged; CCR/X unspecified. No capacity/length validation.
 * @note not inputs: D0 - this entry clears D3, so the attribute store that would use D0 is never taken
 */
TilemapDmaQueue_ClearUniformStream:
    clr.b  d3
    bra.s  TilemapDmaQueue_ProcessUniformStream

/*
 * @input A0 word-aligned destination/byte records; 1..255 tiles per record
 * @input D0.w high byte supplies attributes for every record
 * @trash D0-D3 A0-A2
 * @preserve D4-D7 A3-A6
 * @effect Expands tiles, publishes both cursors; no VDP writes.
 * @note Same FE alignment, FF termination and byte-count wrap as attributed
 *       streams. Upper SR unchanged; CCR/X unspecified; no capacity check.
 */
TilemapDmaQueue_AppendUniformStream:
    move.b  #0x1, d3
TilemapDmaQueue_ProcessUniformStream:
    movea.w  VdpDmaQueue_Cursor.w, a1
    movea.w  VdpDmaStaging_Cursor.w, a2
TilemapDmaQueue_UniformRecord:
    move.l  (a0)+, -(a1)
    move.l  a2, d1
    andi.l  #0xFFFFFF, d1
    lsr.l  #0x1, d1
    move.w  #VDP_RegCommand_DmaSourceLow, d2
    move.b  d1, d2
    move.w  d2, -(a1)
    lsr.l  #0x8, d1
    move.w  #VDP_RegCommand_DmaSourceMid, d2
    move.b  d1, d2
    move.w  d2, -(a1)
    lsr.l  #0x8, d1
    move.w  #VDP_RegCommand_DmaSourceHigh, d2
    move.b  d1, d2
    move.w  d2, -(a1)
    move.w  #VDP_AutoIncrement_2, -(a1)
    move.l  #VDP_DmaLengthCommands_HighLow(0x0000), d1
TilemapDmaQueue_UniformTile:
    move.b  (a0)+, d0
    cmpi.b  #TilemapStream_NextRecord, d0
    beq.s  TilemapDmaQueue_NextUniformRecord
    cmpi.b  #TilemapStream_End, d0
    beq.s  TilemapDmaQueue_FinishUniformStream
    tst.b  d3
    beq.s  TilemapDmaQueue_ClearUniformTile
    move.w  d0, (a2)+
    addq.b  #0x1, d1
    bra.s  TilemapDmaQueue_UniformTile
TilemapDmaQueue_ClearUniformTile:
    clr.w  (a2)+
    addq.b  #0x1, d1
    bra.s  TilemapDmaQueue_UniformTile
TilemapDmaQueue_NextUniformRecord:
    move.l  d1, -(a1)
    move.w  a0, d2
    btst  #0x0, d2
    beq.s  TilemapDmaQueue_UniformRecord
    addq.l  #0x1, a0
    bra.s  TilemapDmaQueue_UniformRecord
TilemapDmaQueue_FinishUniformStream:
    move.l  d1, -(a1)
    move.w  a1, VdpDmaQueue_Cursor.w
    move.w  a2, VdpDmaStaging_Cursor.w
    rts

/*
 * Bounded private decimal formatter; no external root identified.
 * @input D0.w high byte tile attributes
 * @input D1.w unsigned value
 * @input D2.l complete VDP destination command
 * @input D3.w width 0..5
 * @trash D0-D4 A1-A2
 * @preserve D5-D7 A0 A3-A6
 * @effect One queue record and width*2 staging bytes; publishes both cursors.
 * @note Width zero selects five places and leading blanks (zero is all blank).
 *       Explicit width emits every place. Oversized values are not truncated
 *       to that width: the first quotient becomes a byte glyph. No validation
 *       of width/value/capacity. Upper SR unchanged; CCR/X unspecified.
 */
TilemapDmaQueue_AppendDecimalValue:
    movea.w  VdpDmaQueue_Cursor.w, a1
    movea.w  VdpDmaStaging_Cursor.w, a2
    move.l  d2, -(a1)
    move.l  a2, d4
    andi.l  #0xFFFFFF, d4
    lsr.l  #0x1, d4
    move.w  #VDP_RegCommand_DmaSourceLow, d2
    move.b  d4, d2
    move.w  d2, -(a1)
    lsr.l  #0x8, d4
    move.w  #VDP_RegCommand_DmaSourceMid, d2
    move.b  d4, d2
    move.w  d2, -(a1)
    lsr.l  #0x8, d4
    move.w  #VDP_RegCommand_DmaSourceHigh, d2
    move.b  d4, d2
    move.w  d2, -(a1)
    move.w  d3, d2
    bne.opt  DecimalValue_UseExplicitWidth
    moveq  #DecimalField_DefaultWidth, d3
    move.w  #DecimalField_LastDivisorOffset, d2
    andi.l  #0xFFFF, d1
    bra.opt  DecimalValue_SkipLeadingZero
DecimalValue_UseExplicitWidth:
    subq.w  #0x1, d2
    asl.w  #0x1, d2
    andi.l  #0xFFFF, d1
    bra.opt  DecimalValue_EmitRemainingDigits
DecimalValue_SkipLeadingZero:
    divu.w  DecimalPlaceValues(pc, d2.w), d1
    bne.opt  DecimalValue_EmitDigit
    move.b  #NumberTile_LeadingBlank, d0
    move.w  d0, (a2)+
    swap  d1
    subq.w  #0x2, d2
    bpl.s  DecimalValue_SkipLeadingZero
    bra.opt  DecimalValue_Finish
DecimalValue_EmitRemainingDigits:
    divu.w  DecimalPlaceValues(pc, d2.w), d1
DecimalValue_EmitDigit:
    addi.b  #NumberTile_DigitBase, d1
    move.b  d1, d0
    move.w  d0, (a2)+
    clr.w  d1
    swap  d1
    subq.w  #0x2, d2
    bpl.s  DecimalValue_EmitRemainingDigits
DecimalValue_Finish:
    move.w  #VDP_AutoIncrement_2, -(a1)
    move.l  #VDP_DmaLengthCommands_HighLow(0x0000), d2
    add.b  d3, d2
    move.l  d2, -(a1)
    move.w  a1, VdpDmaQueue_Cursor.w
    move.w  a2, VdpDmaStaging_Cursor.w
    rts

DecimalPlaceValues:
    .2byte  1,10,100,1000,10000

/*
 * @input D0.w high byte tile attributes
 * @input D1.w unsigned value
 * @input D2.l complete VDP destination command
 * @input D3.w explicit width 1..4
 * @trash D0-D4 A1-A2
 * @preserve D5-D7 A0 A3-A6
 * @effect One queue record and width*2 staging bytes; publishes both cursors.
 * @note Rooted options callers use widths 1/2. This is division plus glyph
 *       addition, not nibble extraction: oversized values use a larger first
 *       glyph. Original width-zero path inherits the decimal five-place setup
 *       and reads the next instruction word as its first divisor; retained,
 *       outside the supported domain. Upper SR unchanged; CCR/X unspecified.
 */
TilemapDmaQueue_AppendHexValue:
    movea.w  VdpDmaQueue_Cursor.w, a1
    movea.w  VdpDmaStaging_Cursor.w, a2
    move.l  d2, -(a1)
    move.l  a2, d4
    andi.l  #0xFFFFFF, d4
    lsr.l  #0x1, d4
    move.w  #VDP_RegCommand_DmaSourceLow, d2
    move.b  d4, d2
    move.w  d2, -(a1)
    lsr.l  #0x8, d4
    move.w  #VDP_RegCommand_DmaSourceMid, d2
    move.b  d4, d2
    move.w  d2, -(a1)
    lsr.l  #0x8, d4
    move.w  #VDP_RegCommand_DmaSourceHigh, d2
    move.b  d4, d2
    move.w  d2, -(a1)
    move.w  d3, d2
    bne.opt  HexValue_UseExplicitWidth
    moveq  #DecimalField_DefaultWidth, d3
    move.w  #DecimalField_LastDivisorOffset, d2
    andi.l  #0xFFFF, d1
    bra.opt  HexValue_SkipLeadingZero
HexValue_UseExplicitWidth:
    subq.w  #0x1, d2
    asl.w  #0x1, d2
    andi.l  #0xFFFF, d1
    bra.opt  HexValue_EmitRemainingDigits
HexValue_SkipLeadingZero:
    divu.w  HexPlaceValues(pc, d2.w), d1
    bne.opt  HexValue_EmitDigit
    move.b  #NumberTile_LeadingBlank, d0
    move.w  d0, (a2)+
    swap  d1
    subq.w  #0x2, d2
    bpl.s  HexValue_SkipLeadingZero
    bra.opt  HexValue_Finish
HexValue_EmitRemainingDigits:
    divu.w  HexPlaceValues(pc, d2.w), d1
HexValue_EmitDigit:
    addi.b  #NumberTile_DigitBase, d1
    move.b  d1, d0
    move.w  d0, (a2)+
    clr.w  d1
    swap  d1
    subq.w  #0x2, d2
    bpl.s  HexValue_EmitRemainingDigits
HexValue_Finish:
    move.w  #VDP_AutoIncrement_2, -(a1)
    move.l  #VDP_DmaLengthCommands_HighLow(0x0000), d2
    add.b  d3, d2
    move.l  d2, -(a1)
    move.w  a1, VdpDmaQueue_Cursor.w
    move.w  a2, VdpDmaStaging_Cursor.w
    rts

HexPlaceValues:
    .2byte  1,16,256,4096

/*
 * @input D0.l even 24-bit source, four contiguous eight-byte rows
 * @input D1.w block destination selector (low 12 bits plus bit 13 retained)
 * @preserve D0-D7 A0-A6
 * @effect Publishes four queue records; no staging/shadow/VDP write.
 * @note Destinations advance by $80; source carry propagates through 3 DMA
 *       register bytes. First record forces destination second word $0083.
 *       Caller supplies a selector compatible with that fixed upper address.
 *       Upper SR unchanged; CCR/X unspecified. No capacity/alignment check.
 */
VdpDmaQueue_Append4x4Block:
    movem.l  d0-d2/a0-a1, -(a7)
    bra.opt  VdpDmaQueue_Append4x4Rows

/*
 * @input D0.l even source as Append4x4Block
 * @input D1.w selector as Append4x4Block
 * @preserve D0-D7 A0-A6
 * @effect Four records; selectors unsigned-below $E000 also copy 32 bytes to
 *         the camera-Y-selected foreground map shadow, at $80 row strides.
 * @note Shadow offset is (D1 + ((cameraY << 4) & $1000)) & $1FFF.
 *       Upper SR unchanged; CCR/X unspecified. No capacity/alignment check.
 */
VdpDmaQueue_Append4x4BlockWithShadow:
    movem.l  d0-d2/a0-a1, -(a7)
    cmpi.w  #GameVram_PlaneB, d1
    bcc.opt  VdpDmaQueue_Append4x4Rows
    move.w  MapCamera_PlaneA_Y.w, d2
    lsl.w  #0x4, d2
    andi.w  #0x1000, d2
    add.w  d1, d2
    andi.w  #0x1FFF, d2
    lea.l  SceneMap_ForegroundExpandedTileMap.l, a0
    lea.l  (a0, d2.w), a0
    movea.l  d0, a1
    move.l  (a1)+, (a0)+
    move.l  (a1)+, (a0)
    lea.l  (GameVram_NameTableRowBytes-4)(a0), a0
    move.l  (a1)+, (a0)+
    move.l  (a1)+, (a0)
    lea.l  (GameVram_NameTableRowBytes-4)(a0), a0
    move.l  (a1)+, (a0)+
    move.l  (a1)+, (a0)
    lea.l  (GameVram_NameTableRowBytes-4)(a0), a0
    move.l  (a1)+, (a0)+
    move.l  (a1)+, (a0)
VdpDmaQueue_Append4x4Rows:
    movea.w  VdpDmaQueue_Cursor.w, a0
    .if GH_OPTIMIZE
    /* Pack destination command in d1.l: (dest_hi << 16) | 0x0083. */
    .else
    move.w  #0x83, -(a0)
    .endif
    move.w  d1, d2
    andi.w  #0x2000, d2
    .if GH_OPTIMIZE
    andi.w  #0x0FFF, d1
    .else
    andi.w  #0xFFF, d1
    .endif
    or.w  d2, d1
    ori.w  #VDP_CommandFirstWord_Write, d1
    .if GH_OPTIMIZE
    swap  d1
    move.w  #0x0083, d1
    /* Pack DMA source registers and fixed length in registers to eliminate
     * per-row queue read-modify-write memory traffic (unrolled 4 rows):
     *   a1.l = LengthHigh|LengthLow (0x94009304)
     *   d2.l = AutoIncrement2|SourceHigh (0x8F0297xx)
     *   d0.l = SourceMid|SourceLow (0x96xx95xx) */
    movea.l  #VDP_DmaLengthCommands_HighLow(TilemapBlock_RowWords), a1
    .else
    move.w  d1, -(a0)
    .endif
    andi.l  #0xFFFFFF, d0
    lsr.l  #0x1, d0
    .if GH_OPTIMIZE
    move.l  #(VDP_AutoIncrement_2<<16)|VDP_RegCommand_DmaSourceHigh, d2
    swap  d0
    move.b  d0, d2
    clr.w  d0
    .else
    move.w  #VDP_RegCommand_DmaSourceLow, d1
    move.b  d0, d1
    move.w  d1, -(a0)
    .endif
    lsr.l  #0x8, d0
    .if GH_OPTIMIZE
    lsr.w  #0x8, d0
    ori.l  #(VDP_RegCommand_DmaSourceMid<<16)|VDP_RegCommand_DmaSourceLow, d0
    /* Row 0 */
    move.l  d1, -(a0)
    move.l  d0, -(a0)
    move.l  d2, -(a0)
    move.l  a1, -(a0)
    /* Row 1 */
    addi.l  #(GameVram_NameTableRowBytes<<16), d1
    addq.b  #TilemapBlock_RowWords, d0
    bcs.s  VdpDmaQueue_Row1Carry
VdpDmaQueue_Row1Write:
    move.l  d1, -(a0)
    move.l  d0, -(a0)
    move.l  d2, -(a0)
    move.l  a1, -(a0)
    /* Row 2 */
    addi.l  #(GameVram_NameTableRowBytes<<16), d1
    addq.b  #TilemapBlock_RowWords, d0
    bcs.s  VdpDmaQueue_Row2Carry
VdpDmaQueue_Row2Write:
    move.l  d1, -(a0)
    move.l  d0, -(a0)
    move.l  d2, -(a0)
    move.l  a1, -(a0)
    /* Row 3 */
    addi.l  #(GameVram_NameTableRowBytes<<16), d1
    addq.b  #TilemapBlock_RowWords, d0
    bcs.s  VdpDmaQueue_Row3Carry
VdpDmaQueue_Row3Write:
    move.l  d1, -(a0)
    move.l  d0, -(a0)
    move.l  d2, -(a0)
    move.l  a1, -(a0)
    .else
    move.w  #VDP_RegCommand_DmaSourceMid, d1
    move.b  d0, d1
    move.w  d1, -(a0)
    lsr.l  #0x8, d0
    move.w  #VDP_RegCommand_DmaSourceHigh, d1
    move.b  d0, d1
    move.w  d1, -(a0)
    move.w  #VDP_AutoIncrement_2, -(a0)
    move.l  #VDP_DmaLengthCommands_HighLow(TilemapBlock_RowWords), -(a0)
    move.w  #(TilemapBlock_Rows-2), d2
VdpDmaQueue_AppendNext4x4Row:
/* Reverse fill: copy destination, middle/low and high source from the previous
 * row. A0 then points at new-record +SourceHigh until the six-byte prefix lands.
 */
    move.l  VdpMapDmaRecord_Destination(a0), -(a0)
    addi.w  #GameVram_NameTableRowBytes, (a0)
    move.l  (VdpMapDmaRecord_SourceMiddle+4)(a0), -(a0)
    move.w  (VdpMapDmaRecord_SourceHigh+8)(a0), -(a0)
    addi.b  #TilemapBlock_RowWords, (VdpMapDmaRecord_SourceLowValue-VdpMapDmaRecord_SourceHigh)(a0)
    bcc.w  VdpDmaQueue_Finish4x4Row
    addq.b  #0x1, (VdpMapDmaRecord_SourceMiddleValue-VdpMapDmaRecord_SourceHigh)(a0)
    bcc.w  VdpDmaQueue_Finish4x4Row
    addq.b  #0x1, (VdpMapDmaRecord_SourceHighValue-VdpMapDmaRecord_SourceHigh)(a0)
VdpDmaQueue_Finish4x4Row:
    move.w  #VDP_AutoIncrement_2, -(a0)
    move.l  #VDP_DmaLengthCommands_HighLow(TilemapBlock_RowWords), -(a0)
    dbra  d2, VdpDmaQueue_AppendNext4x4Row
    .endif
    move.w  a0, VdpDmaQueue_Cursor.w
    movem.l  (a7)+, d0-d2/a0-a1
    .if GH_OPTIMIZE
    rts
VdpDmaQueue_Row1Carry:
    bsr.s  VdpDmaQueue_PropagateSourceCarry
    bra.s  VdpDmaQueue_Row1Write
VdpDmaQueue_Row2Carry:
    bsr.s  VdpDmaQueue_PropagateSourceCarry
    bra.s  VdpDmaQueue_Row2Write
VdpDmaQueue_Row3Carry:
    bsr.s  VdpDmaQueue_PropagateSourceCarry
    bra.s  VdpDmaQueue_Row3Write
VdpDmaQueue_PropagateSourceCarry:
    swap  d0
    addq.b  #0x1, d0
    bcc.s  VdpDmaQueue_PropagateSourceCarryDone
    addq.b  #0x1, d2
VdpDmaQueue_PropagateSourceCarryDone:
    swap  d0
    .endif
    rts

/*
 * Nonblocking cached-sprite tile enqueue. Its record places source registers
 * before auto-increment/length/destination, unlike the command chunk backend.
 * @input A1 even size-tagged tile source (24-bit address); positive even count
 * @input D0.w VRAM byte destination
 * @input A0 current reverse-growing queue cursor
 * @output A0 decremented by 16
 * @output A1 advanced past HEADER only
 * @output D0.w next destination
 * @trash D1 D7
 * @preserve D2-D6 A2-A6
 * @effect Writes one queue record; caller publishes cursor. No latch/port write.
 * @note Byte count zero produces hardware DMA length 65536, not an empty
 *       transfer. Odd byte counts advance D0 by the original count but DMA
 *       drops its low bit. No SR masking/capacity check; upper SR unchanged,
 *       CCR/X unspecified.
 */
VdpDmaQueue_AppendLengthPrefixedTransfer:
    move.w  (a1)+, d1
    move.w  d0, d7
    rol.w  #0x2, d7
    andi.w  #0x3, d7
    ori.w  #VDP_CommandSecondWord_Dma, d7
    move.w  d7, -(a0)
    move.w  d0, d7
    andi.w  #VDP_CommandAddressLowMask, d7
    ori.w  #VDP_CommandFirstWord_Write, d7
    move.w  d7, -(a0)
    add.w  d1, d0
    lsr.w  #0x1, d1
    move.w  #VDP_RegCommand_DmaLengthLow, d7
    move.b  d1, d7
    move.w  d7, -(a0)
    lsr.w  #0x8, d1
    move.w  #VDP_RegCommand_DmaLengthHigh, d7
    move.b  d1, d7
    move.w  d7, -(a0)
    move.w  #VDP_AutoIncrement_2, -(a0)
    move.l  a1, d1
    andi.l  #0xFFFFFF, d1
    lsr.l  #0x1, d1
    move.w  #VDP_RegCommand_DmaSourceLow, d7
    move.b  d1, d7
    move.w  d7, -(a0)
    lsr.l  #0x8, d1
    move.w  #VDP_RegCommand_DmaSourceMid, d7
    move.b  d1, d7
    move.w  d7, -(a0)
    lsr.l  #0x8, d1
    move.w  #VDP_RegCommand_DmaSourceHigh, d7
    move.b  d1, d7
    move.w  d7, -(a0)
    rts

/*
 * Current/target palette line loader.
 *
 * PaletteLoader_CopyLine consumes one longword source pointer from (A0)+ and
 * copies its 32-byte color line through A1 to CurrentPaletteBuffer and
 * TargetPaletteBuffer. A zero source pointer skips exactly one line in both
 * buffers; color values, including black, never terminate the copy. All
 * nonzero pointers supply 32 bytes. LoadFourLines applies four such entries.
 */

/*
 * @input A0 four longword palette pointers, each zero or 32 readable bytes
 * @trash D0 A0-A3
 * @preserve D1-D7 A4-A6
 * @effect Writes four corresponding current/target lines, skipping zero
 *         pointers; A0 advances 16, A2/A3 end one byte past the palette buffers.
 * @note A1 is unchanged by skipped lines, advanced 32 by copied lines. Black
 *       colors do not terminate. Upper SR and X unchanged; NZVC unspecified.
 */
PaletteLoader_LoadFourLines:
    lea.l  CurrentPaletteBuffer.w, a2
    lea.l  TargetPaletteBuffer.w, a3
    bsr.opt  PaletteLoader_CopyLine
    bsr.opt  PaletteLoader_CopyLine
    bsr.opt  PaletteLoader_CopyLine
    bsr.opt  PaletteLoader_CopyLine
    rts

/* Private one-line worker; LoadFourLines supplies destination cursors.
 * @input A0 pointer-list cursor
 * @input A2 current-palette line cursor
 * @input A3 target-palette line cursor
 * @trash D0 A0-A3
 * @preserve D1-D7 A4-A6
 * @effect Consumes one pointer, advances both destinations 32; zero skips.
 * @note Upper SR and X unchanged; NZVC from final color MOVE on a copy,
 *       source-pointer MOVE on a skip.
 */
PaletteLoader_CopyLine:
    move.l  (a0)+, d0
    beq.opt  PaletteLoader_SkipEmptyLine
    movea.l  d0, a1
    move.l  (a1), (a2)+
    move.l  (a1)+, (a3)+
    move.l  (a1), (a2)+
    move.l  (a1)+, (a3)+
    move.l  (a1), (a2)+
    move.l  (a1)+, (a3)+
    move.l  (a1), (a2)+
    move.l  (a1)+, (a3)+
    move.l  (a1), (a2)+
    move.l  (a1)+, (a3)+
    move.l  (a1), (a2)+
    move.l  (a1)+, (a3)+
    move.l  (a1), (a2)+
    move.l  (a1)+, (a3)+
    move.l  (a1), (a2)+
    move.l  (a1)+, (a3)+
    rts
PaletteLoader_SkipEmptyLine:
    lea.l  PaletteLine_Bytes(a2), a2
    lea.l  PaletteLine_Bytes(a3), a3
    rts
