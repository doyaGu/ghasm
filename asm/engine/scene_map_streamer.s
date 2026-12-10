/* MODULE OWNERSHIP */
/* @module scene_map_streamer $009974 $00A37A */
/* @region m68k_code scene_map_streamer $009974 $00A37A */
/* @external SceneMap_ExpandForegroundColumnByHorizontalDirection $0097B4 */
/* @external SceneScroll_StreamBackgroundEdges $00A3F6 */
/* @external SceneScroll_WriteHorizontalBuffer $00A434 */
/* @external SceneScroll_WriteVerticalBuffer $00A53E */
/* END MODULE OWNERSHIP */
/*
 * Three-level map expansion and plane transfer: 32x32 screen-layout bytes ->
 * 8x8 chunk bytes -> 4x4 tile-word metatiles -> foreground 64x64/background
 * 64x32 RAM rings. Direct initial DMA is separate from per-frame queue output.
 * Rows reference ring RAM directly; columns gather forward staging while
 * 16-byte command records grow backward. Producers assume valid resource
 * indices and enough non-overlapping arena space; no bounds checks here.
 */

    .section .rom.scene_map_streamer,"ax",@progbits

    .global SceneMap_UploadForegroundPlane
    .global SceneMap_ExpandBackgroundVisibleRows
    .global SceneMap_UploadBackgroundPlane
    .global SceneMap_ExpandForegroundWide
    .global SceneMap_ExpandForegroundShort
    .global SceneMap_QueueForegroundRowUpload
    .global SceneMap_QueueForegroundRowSegmentUpload
    .global SceneMap_ExpandForegroundColumn
    .global SceneMap_QueueForegroundColumnUpload
    .global SceneMap_ExpandBackgroundRow
    .global SceneMap_QueueBackgroundRowUpload
    .global SceneMap_ExpandBackgroundColumn
    .global SceneMap_QueueBackgroundColumnUpload
    .global SceneScroll_UpdateAndUpload

    .extern SceneScroll_StreamBackgroundEdges
    .extern SceneScroll_WriteHorizontalBuffer
    .extern SceneScroll_WriteVerticalBuffer
    .extern SceneMap_ExpandForegroundColumnByHorizontalDirection

    .include "../gnu/game_ram.inc"
    .include "../gnu/game_vdp.inc"
#include "../gnu/hardware/vdp.inc"
    .include "../gnu/hardware/z80.inc"

    .equ SceneMap_FullRowMetatiles, 16
    .equ SceneMap_ShortRowMetatiles, 11
    .equ SceneMap_ForegroundColumnMetatiles, 16
    .equ SceneMap_BackgroundColumnMetatiles, 8
    .equ SceneMap_ColumnGatherGroups, 8
    .equ SceneMap_ColumnStagingBytes, SceneMap_ColumnGatherGroups*SceneMap_MetatileRows*SceneMap_TileWordBytes
    .equ SceneMap_SelectionColumnWords, 20

/* @effect 32 rows (4096 bytes) to Plane A, from ring row (Y>>3)&63 into
 *         VRAM row (Y>>3)&31, using at most two contiguous DMA segments
 * @trash D0 D1 D2 D3 D4 A0
 * @note Complete foreground RAM ring and MapCamera_PlaneA_Y integer word;
 *       D5-D7/A1-A6 preserved. Supervisor entry with initialized VDP cache.
 *       Masks interrupts and
 *       waits indefinitely for Z80 bus grant/release; restores the full SR.
 *       Updates cached DMA length/source payloads, not the mode-2 cache word.
 *       Leaves auto-increment=2 and hardware DMA disabled; no queue writes.
 */
SceneMap_UploadForegroundPlane:
    move.w  sr, -(a7)
    move.w  #0x2700, sr
    move.w  #Z80_BusRequest_Take, Z80_BusRequest.l
SceneMap_UploadForegroundPlane_WaitForZ80Bus:
    btst  #Z80_BusRequest_GrantedBit, Z80_BusRequest.l
    bne.s  SceneMap_UploadForegroundPlane_WaitForZ80Bus
    lea.l  VDP_Control.l, a0
    move.w  VdpRegisterCache_Mode2Command.w, d0
    bset  #VDP_Mode2_DmaEnabledBit, d0
    move.w  d0, (a0)
    move.w  #VDP_AutoIncrement_2, (a0)
    move.w  MapCamera_PlaneA_Y.w, d4
    lsl.w  #0x4, d4
    andi.w  #0x1F80, d4
    bsr.opt  SceneMap_UploadForegroundFirstSegment
    bsr.w  SceneMap_UploadForegroundSecondSegment
    move.w  VdpRegisterCache_Mode2Command.w, d0
    bclr  #VDP_Mode2_DmaEnabledBit, d0
    move.w  d0, (a0)
    move.w  #Z80_BusRequest_Release, Z80_BusRequest.l
SceneMap_UploadForegroundPlane_WaitForZ80Release:
    btst  #Z80_BusRequest_GrantedBit, Z80_BusRequest.l
    beq.s  SceneMap_UploadForegroundPlane_WaitForZ80Release
    move.w  (a7)+, sr
    rts
/* D4.w is the $80-byte row offset in the 8192-byte foreground ring.
 * Both segment services upload Plane A; neither writes a scroll register. */
SceneMap_UploadForegroundFirstSegment:
    move.w  d4, d0
    subi.w  #SceneMap_ForegroundHalfBytes, d0
    beq.opt  SceneMap_ForegroundFirstSegment_Return
    bcc.opt  SceneMap_ForegroundFirstSegment_UseUpperSegment
    move.l  #SceneMap_ForegroundExpandedTileMap, d1
    add.w  d4, d1
    move.w  #GameVram_PlaneA, d2
    add.w  d4, d2
    neg.w  d0
    bra.opt  SceneMap_ForegroundFirstSegment_ProgramTransfer
SceneMap_ForegroundFirstSegment_UseUpperSegment:
    move.l  #SceneMap_ForegroundExpandedTileMap, d1
    move.w  #GameVram_PlaneA, d2
SceneMap_ForegroundFirstSegment_ProgramTransfer:
    lsr.w  #0x1, d0
    move.b  d0, VdpRegisterCache_DmaLengthLowValue.w
    move.w  VdpRegisterCache_DmaLengthLowCommand.w, (a0)
    lsr.l  #0x8, d0
    move.b  d0, VdpRegisterCache_DmaLengthHighValue.w
    move.w  VdpRegisterCache_DmaLengthHighCommand.w, (a0)
    lsr.l  #0x1, d1
    move.b  d1, VdpRegisterCache_DmaSourceLowValue.w
    move.w  VdpRegisterCache_DmaSourceLowCommand.w, (a0)
    lsr.l  #0x8, d1
    move.b  d1, VdpRegisterCache_DmaSourceMidValue.w
    move.w  VdpRegisterCache_DmaSourceMidCommand.w, (a0)
    lsr.l  #0x8, d1
    andi.b  #0x7F, d1
    move.b  d1, VdpRegisterCache_DmaSourceHighValue.w
    move.w  VdpRegisterCache_DmaSourceHighCommand.w, (a0)
    move.w  d2, d3
    andi.w  #VDP_CommandAddressLowMask, d2
    ori.w  #VDP_CommandFirstWord_Write, d2
    move.w  d2, (a0)
    andi.w  #0xC000, d3
    rol.w  #0x2, d3
    ori.w  #VDP_CommandSecondWord_Dma, d3
    move.w  d3, (a0)
SceneMap_ForegroundFirstSegment_Return:
    rts
SceneMap_UploadForegroundSecondSegment:
    move.w  d4, d0
    beq.opt  SceneMap_ForegroundSecondSegment_Return
    subi.w  #SceneMap_ForegroundHalfBytes, d0
    bcc.opt  SceneMap_ForegroundSecondSegment_UseUpperSegment
    move.l  #SceneMap_ForegroundExpandedTileMap+SceneMap_ForegroundHalfBytes, d1
    move.w  #GameVram_PlaneA, d2
    move.w  d4, d0
    bra.opt  SceneMap_ForegroundSecondSegment_ProgramTransfer
SceneMap_ForegroundSecondSegment_UseUpperSegment:
    move.l  #SceneMap_ForegroundExpandedTileMap, d1
    add.w  d4, d1
    move.w  #GameVram_PlaneA, d2
    add.w  d0, d2
    neg.w  d0
    addi.w  #SceneMap_ForegroundHalfBytes, d0
SceneMap_ForegroundSecondSegment_ProgramTransfer:
    lsr.w  #0x1, d0
    move.b  d0, VdpRegisterCache_DmaLengthLowValue.w
    move.w  VdpRegisterCache_DmaLengthLowCommand.w, (a0)
    lsr.l  #0x8, d0
    move.b  d0, VdpRegisterCache_DmaLengthHighValue.w
    move.w  VdpRegisterCache_DmaLengthHighCommand.w, (a0)
    lsr.l  #0x1, d1
    move.b  d1, VdpRegisterCache_DmaSourceLowValue.w
    move.w  VdpRegisterCache_DmaSourceLowCommand.w, (a0)
    lsr.l  #0x8, d1
    move.b  d1, VdpRegisterCache_DmaSourceMidValue.w
    move.w  VdpRegisterCache_DmaSourceMidCommand.w, (a0)
    lsr.l  #0x8, d1
    andi.b  #0x7F, d1
    move.b  d1, VdpRegisterCache_DmaSourceHighValue.w
    move.w  VdpRegisterCache_DmaSourceHighCommand.w, (a0)
    move.w  d2, d3
    andi.w  #VDP_CommandAddressLowMask, d2
    ori.w  #VDP_CommandFirstWord_Write, d2
    move.w  d2, (a0)
    andi.w  #0xC000, d3
    rol.w  #0x2, d3
    ori.w  #VDP_CommandSecondWord_Dma, d3
    move.w  d3, (a0)
SceneMap_ForegroundSecondSegment_Return:
    rts
/* @effect 16x8 metatiles into the complete 64x32-word background ring
 * @trash D0 D1 D2 D3 D4 D5 D6 D7 A0 A1 A2 A3 A4 A5
 * @note MapCamera_PlaneB integer words and valid selected resource indices
 *       required; A6 preserved. Start at floor32(X-$80), floor32(Y), unlike
 *       foreground's Y-$80.
 *       Coarse coordinates wrap modulo 32x32, output modulo 512x256.
 *       D0/D1/D4-D7 upper words survive; D2/D3 end $0000FFFF. CCR from
 *       final Y-step arithmetic; no VDP/queue publication.
 */
SceneMap_ExpandBackgroundVisibleRows:
    lea.l  SceneMap_BackgroundScreenLayout.l, a0
    lea.l  SceneMap_BackgroundChunks.l, a1
    lea.l  SceneMap_BackgroundMetatileDefinitions.l, a2
    lea.l  SceneMap_BackgroundExpandedTileMap.l, a3
    move.w  MapCamera_PlaneB_Y.w, d1
    moveq  #0x7, d3
SceneMap_BackgroundVisibleRows_RowLoop:
    move.w  MapCamera_PlaneB_X.w, d0
    subi.w  #0x80, d0
    moveq  #0xF, d2
SceneMap_BackgroundVisibleRows_ColumnLoop:
    move.w  d1, d4
    lsr.w  #0x3, d4
    andi.w  #0x3E0, d4
    move.w  d0, d6
    lsr.w  #0x8, d6
    andi.w  #0x1F, d6
    add.w  d6, d4
SceneMap_BackgroundVisibleRows_ResolveBlock:
    clr.w  d7
    move.b  (a0, d4.w), d7
    lsl.w  #0x6, d7
    move.w  d1, d5
    lsr.w  #0x2, d5
    andi.w  #0x38, d5
    move.w  d0, d6
    lsr.w  #0x5, d6
    andi.w  #0x7, d6
    add.w  d6, d5
    add.w  d7, d5
    move.w  d1, d7
    lsl.w  #0x4, d7
    andi.w  #0xE00, d7
    move.w  d0, d6
    lsr.w  #0x2, d6
    andi.w  #0x78, d6
    add.w  d6, d7
    lea.l  (a3, d7.w), a5
SceneMap_BackgroundVisibleRows_CopyQuad:
    clr.w  d7
    move.b  (a1, d5.w), d7
    lsl.w  #0x5, d7
    lea.l  (a2, d7.w), a4
    move.l  (a4)+, (a5)+
    move.l  (a4)+, (a5)+
    move.l  (a4)+, SceneMap_TileRowBytes-SceneMap_MetatileRowBytes(a5)
    move.l  (a4)+, SceneMap_TileRowBytes-SceneMap_MetatileRowBytes+SceneMap_TilePairBytes(a5)
    move.l  (a4)+, 2*SceneMap_TileRowBytes-SceneMap_MetatileRowBytes(a5)
    move.l  (a4)+, 2*SceneMap_TileRowBytes-SceneMap_MetatileRowBytes+SceneMap_TilePairBytes(a5)
    move.l  (a4)+, 3*SceneMap_TileRowBytes-SceneMap_MetatileRowBytes(a5)
    move.l  (a4)+, 3*SceneMap_TileRowBytes-SceneMap_MetatileRowBytes+SceneMap_TilePairBytes(a5)
    dbra  d2, SceneMap_BackgroundVisibleRows_NextColumn
    bra.opt  SceneMap_BackgroundVisibleRows_NextRow
SceneMap_BackgroundVisibleRows_NextColumn:
    addi.w  #0x20, d0
    addq.w  #0x1, d5
    move.w  d5, d7
    andi.w  #0x7, d7
    bne.s  SceneMap_BackgroundVisibleRows_CopyQuad
    addq.w  #0x1, d4
    move.w  d4, d7
    andi.w  #0x1F, d7
    bne.s  SceneMap_BackgroundVisibleRows_ResolveBlock
    tst.w  d2
    bra.w  SceneMap_BackgroundVisibleRows_ColumnLoop
SceneMap_BackgroundVisibleRows_NextRow:
    addi.w  #0x20, d1
    dbra  d3, SceneMap_BackgroundVisibleRows_RowLoop
    rts
/* @effect Direct DMA to GameVram_PlaneB; VdpControlCommandScratch updated
 * @trash D0 A0
 * @note Complete 4096-byte background ring; supervisor/initialized VDP cache.
 *       D1-D7/A1-A6 preserved. Full SR restored after interrupt masking and
 *       unbounded Z80 bus waits.
 *       Cached mode-2 and DMA register payloads remain unchanged. Hardware
 *       auto-increment=2 and DMA disabled at return; no queue writes.
 */
SceneMap_UploadBackgroundPlane:
    move.w  sr, -(a7)
    move.w  #0x2700, sr
    move.w  #Z80_BusRequest_Take, Z80_BusRequest.l
SceneMap_UploadBackgroundPlane_WaitForZ80Bus:
    btst  #Z80_BusRequest_GrantedBit, Z80_BusRequest.l
    bne.s  SceneMap_UploadBackgroundPlane_WaitForZ80Bus
    lea.l  VDP_Control.l, a0
    move.w  VdpRegisterCache_Mode2Command.w, d0
    bset  #VDP_Mode2_DmaEnabledBit, d0
    move.w  d0, (a0)
    move.w  #VDP_AutoIncrement_2, (a0)
    move.l  #VDP_DmaLengthCommands_LowHigh(0x0800), (a0)
    move.w  #VDP_DmaSourceLowCommand(SceneMap_BackgroundExpandedTileMap), (a0)
    move.w  #VDP_DmaSourceMidCommand(SceneMap_BackgroundExpandedTileMap), (a0)
    move.w  #VDP_DmaSourceHigh_WorkRam, (a0)
    move.l  #VDP_Command_DmaWriteVRAM(GameVram_PlaneB), VdpControlCommandScratch.w
    move.w  VdpControlCommandScratch.w, (a0)
    move.w  VdpControlCommandScratch_LowWord.w, (a0)
    move.w  VdpRegisterCache_Mode2Command.w, d0
    bclr  #VDP_Mode2_DmaEnabledBit, d0
    move.w  d0, (a0)
    move.w  #Z80_BusRequest_Release, Z80_BusRequest.l
SceneMap_UploadBackgroundPlane_WaitForZ80Release:
    btst  #Z80_BusRequest_GrantedBit, Z80_BusRequest.l
    beq.s  SceneMap_UploadBackgroundPlane_WaitForZ80Release
    move.w  (a7)+, sr
    rts
/* Row expanders take pixel words; coordinates wrap modulo 8192 in resources.
 * Select metatile half by Y bit 4, write two rows at (Y>>3)&$3E in the 64x64
 * ring, starting at tile column (X>>3)&$3C. Wide/short visit 16/11 metatiles
 * (64/44 words per row), recomputing at chunk/screen/ring boundaries.
 * @input D0.w pixel X
 * @input D1.w pixel Y
 * @output D0.w initial X + 15*$20 modulo 16 bits
 * @output D2.l $0000FFFF
 * @trash D0 D2 D4 D5 D6 D7 A0 A1 A2 A3 A4 A5
 * @effect Foreground ring only; no queue/VDP writes.
 * @note D1/D3/A6 preserved; D0/D4-D7 upper words preserved. NZ from last copied
 *       long, VC=0, X from address arithmetic. Requires valid layout/chunk indices.
 */
SceneMap_ExpandForegroundWide:
    lea.l  SceneMap_ForegroundScreenLayout.l, a0
    lea.l  SceneMap_ForegroundChunks.l, a1
    lea.l  SceneMap_ForegroundMetatileDefinitions.l, a2
    lea.l  SceneMap_ForegroundExpandedTileMap.l, a3
    move.w  d1, d6
    andi.w  #0x10, d6
    lea.l  (a2, d6.w), a2
    moveq  #SceneMap_FullRowMetatiles-1, d2
SceneMap_ForegroundWide_ColumnLoop:
    move.w  d1, d4
    lsr.w  #0x3, d4
    andi.w  #0x3E0, d4
    move.w  d0, d6
    lsr.w  #0x8, d6
    andi.w  #0x1F, d6
    add.w  d6, d4
SceneMap_ForegroundWide_ResolveBlock:
    clr.w  d7
    move.b  (a0, d4.w), d7
    lsl.w  #0x6, d7
    move.w  d1, d5
    lsr.w  #0x2, d5
    andi.w  #0x38, d5
    move.w  d0, d6
    lsr.w  #0x5, d6
    andi.w  #0x7, d6
    add.w  d6, d5
    add.w  d7, d5
    move.w  d1, d7
    lsl.w  #0x4, d7
    andi.w  #0x1F00, d7
    move.w  d0, d6
    lsr.w  #0x2, d6
    andi.w  #0x78, d6
    add.w  d6, d7
    lea.l  (a3, d7.w), a5
SceneMap_ForegroundWide_CopyQuad:
    clr.w  d7
    move.b  (a1, d5.w), d7
    lsl.w  #0x5, d7
    lea.l  (a2, d7.w), a4
    move.l  SceneMap_MetatileRowBytes(a4), SceneMap_TileRowBytes(a5)
    move.l  (a4)+, (a5)+
    move.l  SceneMap_MetatileRowBytes(a4), SceneMap_TileRowBytes(a5)
    move.l  (a4)+, (a5)+
    dbra  d2, SceneMap_ForegroundWide_NextColumn
    rts
SceneMap_ForegroundWide_NextColumn:
    addi.w  #0x20, d0
    addq.w  #0x1, d5
    move.w  d5, d7
    andi.w  #0x7, d7
    bne.s  SceneMap_ForegroundWide_CopyQuad
    addq.w  #0x1, d4
    move.w  d4, d7
    andi.w  #0x1F, d7
    bne.s  SceneMap_ForegroundWide_ResolveBlock
    bra.s  SceneMap_ForegroundWide_ColumnLoop
/* @input D0.w pixel X
 * @input D1.w pixel Y
 * @output D0.w initial X + 10*$20 modulo 16 bits
 * @output D2.l $0000FFFF
 * @trash D0 D2 D4 D5 D6 D7 A0 A1 A2 A3 A4 A5
 * @effect 44 words on each of two foreground rows; other row-expander rules above.
 */
SceneMap_ExpandForegroundShort:
    lea.l  SceneMap_ForegroundScreenLayout.l, a0
    lea.l  SceneMap_ForegroundChunks.l, a1
    lea.l  SceneMap_ForegroundMetatileDefinitions.l, a2
    lea.l  SceneMap_ForegroundExpandedTileMap.l, a3
    move.w  d1, d6
    andi.w  #0x10, d6
    lea.l  (a2, d6.w), a2
    moveq  #SceneMap_ShortRowMetatiles-1, d2
SceneMap_ForegroundShort_ColumnLoop:
    move.w  d1, d4
    lsr.w  #0x3, d4
    andi.w  #0x3E0, d4
    move.w  d0, d6
    lsr.w  #0x8, d6
    andi.w  #0x1F, d6
    add.w  d6, d4
SceneMap_ForegroundShort_ResolveBlock:
    clr.w  d7
    move.b  (a0, d4.w), d7
    lsl.w  #0x6, d7
    move.w  d1, d5
    lsr.w  #0x2, d5
    andi.w  #0x38, d5
    move.w  d0, d6
    lsr.w  #0x5, d6
    andi.w  #0x7, d6
    add.w  d6, d5
    add.w  d7, d5
    move.w  d1, d7
    lsl.w  #0x4, d7
    andi.w  #0x1F00, d7
    move.w  d0, d6
    lsr.w  #0x2, d6
    andi.w  #0x78, d6
    add.w  d6, d7
    lea.l  (a3, d7.w), a5
SceneMap_ForegroundShort_CopyQuad:
    clr.w  d7
    move.b  (a1, d5.w), d7
    lsl.w  #0x5, d7
    lea.l  (a2, d7.w), a4
    move.l  SceneMap_MetatileRowBytes(a4), SceneMap_TileRowBytes(a5)
    move.l  (a4)+, (a5)+
    move.l  SceneMap_MetatileRowBytes(a4), SceneMap_TileRowBytes(a5)
    move.l  (a4)+, (a5)+
    dbra  d2, SceneMap_ForegroundShort_NextColumn
    rts
SceneMap_ForegroundShort_NextColumn:
    addi.w  #0x20, d0
    addq.w  #0x1, d5
    move.w  d5, d7
    andi.w  #0x7, d7
    bne.s  SceneMap_ForegroundShort_CopyQuad
    addq.w  #0x1, d4
    move.w  d4, d7
    andi.w  #0x1F, d7
    bne.s  SceneMap_ForegroundShort_ResolveBlock
    bra.s  SceneMap_ForegroundShort_ColumnLoop
/* Row publication: Y chooses RAM row (Y>>3)&63 and VRAM row (Y>>3)&31.
 * Bit 5 clear sends 64 words; set aligns down to an even row and sends 128.
 * @input D1.w pixel Y
 * @trash D1 D2 D3 A0
 * @effect One 16-byte record, auto-increment 2, direct ring source; no staging.
 * @note D0/D4-D7/A1-A6 preserved; D1/D3 upper words survive, D2.l ends $7F.
 *       CCR follows cursor publication (NZ from cursor, VC=0); X is not a status.
 *       No ports/cache/SR or completion-latch writes. Caller owns arena capacity.
 */
SceneMap_QueueForegroundRowUpload:
    btst  #SceneScroll_ForegroundRowPairBit, PlaneA_ScrollControlFlags.w
    bne.opt  SceneMap_QueueForegroundRowPairUpload
    movea.w  VdpDmaQueue_Cursor.w, a0
    lsl.w  #0x4, d1
    move.w  d1, d2
    andi.w  #0xF80, d2
    addi.w  #GameVram_PlaneA, d2
    bsr.w  SceneVdp_QueueControlWord
    andi.w  #0x1F80, d1
    move.l  #SceneMap_ForegroundExpandedTileMap, d2
    add.w  d1, d2
    bsr.w  SceneVdp_QueueDmaSource
    move.w  #VDP_AutoIncrement_2, -(a0)
    move.l  #VDP_DmaLengthCommands_HighLow(0x0040), -(a0)
    move.w  a0, VdpDmaQueue_Cursor.w
    rts
SceneMap_QueueForegroundRowPairUpload:
    movea.w  VdpDmaQueue_Cursor.w, a0
    lsl.w  #0x4, d1
    move.w  d1, d2
    andi.w  #0xF00, d2
    addi.w  #GameVram_PlaneA, d2
    bsr.opt  SceneVdp_QueueControlWord
    andi.w  #0x1F00, d1
    move.l  #SceneMap_ForegroundExpandedTileMap, d2
    add.w  d1, d2
    bsr.opt  SceneVdp_QueueDmaSource
    move.w  #VDP_AutoIncrement_2, -(a0)
    move.l  #VDP_DmaLengthCommands_HighLow(0x0080), -(a0)
    move.w  a0, VdpDmaQueue_Cursor.w
    rts
/* Send columns 8..39 (32 words), not an odd row. Y still selects the row.
 * @input D1.w pixel Y
 * @trash D1 D2 D3 A0
 * @effect One 16-byte record from/to the row's byte offset $10, increment 2.
 * @note Other register/CCR/arena/cache rules match full-row publication above.
 */
SceneMap_QueueForegroundRowSegmentUpload:
    movea.w  VdpDmaQueue_Cursor.w, a0
    lsl.w  #0x4, d1
    move.w  d1, d2
    andi.w  #0xF80, d2
    addi.w  #GameVram_PlaneA+0x10, d2
    bsr.opt  SceneVdp_QueueControlWord
    andi.w  #0x1F80, d1
    move.l  #SceneMap_ForegroundExpandedTileMap+0x10, d2
    add.w  d1, d2
    bsr.opt  SceneVdp_QueueDmaSource
    move.w  #VDP_AutoIncrement_2, -(a0)
    move.l  #VDP_DmaLengthCommands_HighLow(0x0020), -(a0)
    move.w  a0, VdpDmaQueue_Cursor.w
    rts
/* Prepend two VRAM DMA destination words from D2.w; D2/D3.w scratch, A0-=4.
 * Upper words preserved. Hardware command format, not a software opcode. */
SceneVdp_QueueControlWord:
    move.w  d2, d3
    andi.w  #0xC000, d3
    rol.w  #0x2, d3
    ori.w  #VDP_CommandSecondWord_Dma, d3
    move.w  d3, -(a0)
    andi.w  #VDP_CommandAddressLowMask, d2
    ori.w  #VDP_CommandFirstWord_Write, d2
    move.w  d2, -(a0)
    rts
/* Prepend source R23/R22/R21 words from D2.l byte address, A0-=6.
 * D2.l ends address[23:17], D3.w ends the R23 command; D3 upper preserved.
 * Length is emitted by the caller. RAM sources must be even and 24-bit valid. */
SceneVdp_QueueDmaSource:
    andi.l  #0xFFFFFF, d2
    lsr.l  #0x1, d2
    move.w  #VDP_RegCommand_DmaSourceLow, d3
    move.b  d2, d3
    move.w  d3, -(a0)
    lsr.l  #0x8, d2
    move.w  #VDP_RegCommand_DmaSourceMid, d3
    move.b  d2, d3
    move.w  d3, -(a0)
    lsr.l  #0x8, d2
    move.w  #VDP_RegCommand_DmaSourceHigh, d3
    move.b  d2, d3
    move.w  d3, -(a0)
    rts
/* X bit 4 selects the left/right two columns of each metatile. Output begins
 * at ring tile (floor16(X)/8, floor32(Y)/8), covering two columns x 64 rows.
 * @input D0.w pixel X
 * @input D1.w pixel Y
 * @output D1.w initial Y + 15*$20 modulo 16 bits
 * @output D3.l $0000FFFF
 * @trash D1 D3 D4 D5 D6 D7 A0 A1 A2 A3 A4 A5
 * @effect Foreground ring only; D0/D2/A6 preserved; other upper words survive.
 * @note Valid resource indices required; NZ from last word, VC=0, X arithmetic.
 */
SceneMap_ExpandForegroundColumn:
    lea.l  SceneMap_ForegroundScreenLayout.l, a0
    lea.l  SceneMap_ForegroundChunks.l, a1
    lea.l  SceneMap_ForegroundMetatileDefinitions.l, a2
    lea.l  SceneMap_ForegroundExpandedTileMap.l, a3
    move.w  d0, d6
    lsr.w  #0x2, d6
    andi.w  #0x4, d6
    lea.l  (a2, d6.w), a2
    moveq  #SceneMap_ForegroundColumnMetatiles-1, d3
SceneMap_ForegroundColumn_RowLoop:
    move.w  d1, d4
    lsr.w  #0x3, d4
    andi.w  #0x3E0, d4
    move.w  d0, d6
    lsr.w  #0x8, d6
    andi.w  #0x1F, d6
    add.w  d6, d4
SceneMap_ForegroundColumn_ResolveBlock:
    clr.w  d7
    move.b  (a0, d4.w), d7
    lsl.w  #0x6, d7
    move.w  d1, d5
    lsr.w  #0x2, d5
    andi.w  #0x38, d5
    move.w  d0, d6
    lsr.w  #0x5, d6
    andi.w  #0x7, d6
    add.w  d6, d5
    add.w  d7, d5
    move.w  d1, d7
    lsl.w  #0x4, d7
    andi.w  #0x1E00, d7
    move.w  d0, d6
    lsr.w  #0x2, d6
    andi.w  #0x7C, d6
    add.w  d6, d7
    lea.l  (a3, d7.w), a5
SceneMap_ForegroundColumn_CopyQuad:
    clr.w  d7
    move.b  (a1, d5.w), d7
    lsl.w  #0x5, d7
    lea.l  (a2, d7.w), a4
    .if GH_OPTIMIZE
    /* Both A4 and A5 are 4-byte aligned; copy each adjacent word pair via move.l. */
    move.l  (a4), (a5)
    move.l  SceneMap_MetatileRowBytes(a4), SceneMap_TileRowBytes(a5)
    move.l  2*SceneMap_MetatileRowBytes(a4), 2*SceneMap_TileRowBytes(a5)
    move.l  3*SceneMap_MetatileRowBytes(a4), 3*SceneMap_TileRowBytes(a5)
    .else
    move.w  (a4), (a5)
    move.w  SceneMap_TileWordBytes(a4), SceneMap_TileWordBytes(a5)
    move.w  SceneMap_MetatileRowBytes(a4), SceneMap_TileRowBytes(a5)
    move.w  SceneMap_MetatileRowBytes+SceneMap_TileWordBytes(a4), SceneMap_TileRowBytes+SceneMap_TileWordBytes(a5)
    move.w  2*SceneMap_MetatileRowBytes(a4), 2*SceneMap_TileRowBytes(a5)
    move.w  2*SceneMap_MetatileRowBytes+SceneMap_TileWordBytes(a4), 2*SceneMap_TileRowBytes+SceneMap_TileWordBytes(a5)
    move.w  3*SceneMap_MetatileRowBytes(a4), 3*SceneMap_TileRowBytes(a5)
    move.w  3*SceneMap_MetatileRowBytes+SceneMap_TileWordBytes(a4), 3*SceneMap_TileRowBytes+SceneMap_TileWordBytes(a5)
    .endif
    dbra  d3, SceneMap_ForegroundColumn_NextRow
    rts
SceneMap_ForegroundColumn_NextRow:
    addi.w  #0x20, d1
    lea.l  SceneMap_MetatileRows*SceneMap_TileRowBytes(a5), a5
    addq.w  #0x8, d5
    move.w  d5, d7
    andi.w  #0x38, d7
    bne.s  SceneMap_ForegroundColumn_CopyQuad
    addi.w  #0x20, d4
    move.w  d4, d7
    andi.w  #0x3E0, d7
    bne.opt  SceneMap_ForegroundColumn_ResolveBlock
    bra.w  SceneMap_ForegroundColumn_RowLoop
/* Gather the 32 ring rows currently mapped to the 32-row VRAM table, in VRAM
 * row order (not camera-relative order). Bit 4 chooses one column / even pair.
 * @input D0.w pixel X: column (X>>3)&63, aligned even for a pair
 * @input D1.w expansion origin Y: camera Y-$80 in the ordinary edge path
 * @trash D0 D1 D2 D3 A0 A1 A2 A3 A4
 * @effect One/two 16-byte records, 32 DMA words per column, increment 128.
 *         Single allocates 64 or 72 staging bytes; pair allocates 128.
 * @note D4-D7/A5-A6 preserved; A4 only changes for pair. D0/D1/D3 upper words
 *       survive. CCR from last cursor word, VC=0; no ports/cache/latch/SR writes.
 *       Caller owns composed ring and non-overlapping command/staging capacity.
 */
SceneMap_QueueForegroundColumnUpload:
    btst  #SceneScroll_ForegroundColumnPairBit, PlaneA_ScrollControlFlags.w
    bne.opt  SceneMap_QueueForegroundColumnPair
    movea.w  VdpDmaQueue_Cursor.w, a0
    movea.w  VdpDmaStaging_Cursor.w, a1
    lsr.w  #0x2, d0
    andi.w  #0x7E, d0
    move.w  d0, d2
    addi.w  #GameVram_PlaneA, d2
    bsr.w  SceneVdp_QueueControlWord
    move.l  a1, d2
    bsr.w  SceneVdp_QueueDmaSource
    bsr.opt  SceneMap_GatherForegroundColumn
    move.w  #VDP_AutoIncrement_128, -(a0)
    move.l  #VDP_DmaLengthCommands_HighLow(0x0020), -(a0)
    move.w  a0, VdpDmaQueue_Cursor.w
    move.w  a1, VdpDmaStaging_Cursor.w
    rts
SceneMap_QueueForegroundColumnPair:
    movea.w  VdpDmaQueue_Cursor.w, a0
    movea.w  VdpDmaStaging_Cursor.w, a1
    lsr.w  #0x2, d0
    andi.w  #0x7C, d0
    move.w  d0, d2
    addi.w  #GameVram_PlaneA, d2
    bsr.w  SceneVdp_QueueControlWord
    move.l  a1, d2
    bsr.w  SceneVdp_QueueDmaSource
    move.w  #VDP_AutoIncrement_128, -(a0)
    move.l  #VDP_DmaLengthCommands_HighLow(0x0020), -(a0)
    move.l  VdpMapDmaRecord_Destination(a0), -(a0)
    addq.w  #0x2, (a0)
    movea.l  a1, a4
    lea.l  SceneMap_ColumnStagingBytes(a1), a1
    move.l  a1, d2
    bsr.w  SceneVdp_QueueDmaSource
    move.w  #VDP_AutoIncrement_128, -(a0)
    move.l  #VDP_DmaLengthCommands_HighLow(0x0020), -(a0)
    bsr.w  SceneMap_GatherForegroundColumnPair
    move.w  a0, VdpDmaQueue_Cursor.w
    move.w  a1, VdpDmaStaging_Cursor.w
    rts
/* The Y+$80 row block determines where the two RAM halves exchange roles in
 * VRAM. Walk exactly eight groups of four rows (32 words / 64 bytes), swapping
 * RAM half at that boundary to match the 32-word DMA transfer.
 * Each destination column is contiguous; the pair uses separate 64-byte lanes. */
SceneMap_GatherForegroundColumn:
    addi.w  #0x80, d1
    move.w  d1, d2
    lsl.w  #0x4, d1
    andi.w  #0x1E00, d1
    beq.opt  SceneMap_GatherForegroundColumn_LowerHalf
    cmpi.w  #SceneMap_ForegroundHalfBytes, d1
    bhi.opt  SceneMap_GatherForegroundColumn_LowerHalf
    add.w  d0, d1
    lea.l  SceneMap_ForegroundExpandedTileMap+SceneMap_ForegroundHalfBytes.l, a2
    lea.l  (a2, d0.w), a3
    lea.l  (a2, d1.w), a2
    moveq  #0x7, d2
SceneMap_GatherForegroundColumn_UpperLoop:
    move.w  (a3), (a1)+
    move.w  SceneMap_TileRowBytes(a3), (a1)+
    move.w  2*SceneMap_TileRowBytes(a3), (a1)+
    move.w  3*SceneMap_TileRowBytes(a3), (a1)+
    lea.l  SceneMap_MetatileRows*SceneMap_TileRowBytes(a3), a3
    .if GH_OPTIMIZE
    dbra  d2, SceneMap_GatherForegroundColumn_CheckUpperWrap
    rts
SceneMap_GatherForegroundColumn_CheckUpperWrap:
    .endif
    cmpa.l  a2, a3
    .if GH_OPTIMIZE
    bne.s  SceneMap_GatherForegroundColumn_UpperLoop
    .else
    dbeq  d2, SceneMap_GatherForegroundColumn_UpperLoop
    tst.w  d2
    bmi.w  SceneMap_GatherForegroundColumn_Return
    .endif
    lea.l  -SceneMap_ForegroundHalfBytes(a3), a3
SceneMap_GatherForegroundColumn_UpperWrapLoop:
    move.w  (a3), (a1)+
    move.w  SceneMap_TileRowBytes(a3), (a1)+
    move.w  2*SceneMap_TileRowBytes(a3), (a1)+
    move.w  3*SceneMap_TileRowBytes(a3), (a1)+
    lea.l  SceneMap_MetatileRows*SceneMap_TileRowBytes(a3), a3
    dbra  d2, SceneMap_GatherForegroundColumn_UpperWrapLoop
    .if GH_OPTIMIZE == 0
SceneMap_GatherForegroundColumn_Return:
    .endif
    rts
SceneMap_GatherForegroundColumn_LowerHalf:
    add.w  d0, d1
    lea.l  SceneMap_ForegroundExpandedTileMap.l, a2
    lea.l  (a2, d0.w), a3
    lea.l  -SceneMap_ForegroundHalfBytes(a2), a2
    lea.l  (a2, d1.w), a2
    moveq  #0x7, d2
SceneMap_GatherForegroundColumn_LowerLoop:
    move.w  (a3), (a1)+
    move.w  SceneMap_TileRowBytes(a3), (a1)+
    move.w  2*SceneMap_TileRowBytes(a3), (a1)+
    move.w  3*SceneMap_TileRowBytes(a3), (a1)+
    lea.l  SceneMap_MetatileRows*SceneMap_TileRowBytes(a3), a3
    .if GH_OPTIMIZE
    dbra  d2, SceneMap_GatherForegroundColumn_CheckLowerWrap
    rts
SceneMap_GatherForegroundColumn_CheckLowerWrap:
    .endif
    cmpa.l  a2, a3
    .if GH_OPTIMIZE
    bne.s  SceneMap_GatherForegroundColumn_LowerLoop
    .else
    dbeq  d2, SceneMap_GatherForegroundColumn_LowerLoop
    tst.w  d2
    bmi.s  SceneMap_GatherForegroundColumn_Return
    .endif
    lea.l  SceneMap_ForegroundHalfBytes(a3), a3
SceneMap_GatherForegroundColumn_LowerWrapLoop:
    move.w  (a3), (a1)+
    move.w  SceneMap_TileRowBytes(a3), (a1)+
    move.w  2*SceneMap_TileRowBytes(a3), (a1)+
    move.w  3*SceneMap_TileRowBytes(a3), (a1)+
    lea.l  SceneMap_MetatileRows*SceneMap_TileRowBytes(a3), a3
    dbra  d2, SceneMap_GatherForegroundColumn_LowerWrapLoop
    rts
SceneMap_GatherForegroundColumnPair:
    addi.w  #0x80, d1
    move.w  d1, d2
    lsl.w  #0x4, d1
    andi.w  #0x1E00, d1
    beq.opt  SceneMap_GatherForegroundColumnPair_LowerHalf
    cmpi.w  #SceneMap_ForegroundHalfBytes, d1
    bhi.opt  SceneMap_GatherForegroundColumnPair_LowerHalf
    add.w  d0, d1
    lea.l  SceneMap_ForegroundExpandedTileMap+SceneMap_ForegroundHalfBytes.l, a2
    lea.l  (a2, d0.w), a3
    lea.l  (a2, d1.w), a2
    moveq  #0x7, d2
SceneMap_GatherForegroundColumnPair_UpperLoop:
    move.w  (a3), (a4)+
    move.w  SceneMap_TileWordBytes(a3), (a1)+
    move.w  SceneMap_TileRowBytes(a3), (a4)+
    move.w  SceneMap_TileRowBytes+SceneMap_TileWordBytes(a3), (a1)+
    move.w  2*SceneMap_TileRowBytes(a3), (a4)+
    move.w  2*SceneMap_TileRowBytes+SceneMap_TileWordBytes(a3), (a1)+
    move.w  3*SceneMap_TileRowBytes(a3), (a4)+
    move.w  3*SceneMap_TileRowBytes+SceneMap_TileWordBytes(a3), (a1)+
    lea.l  SceneMap_MetatileRows*SceneMap_TileRowBytes(a3), a3
    dbra  d2, SceneMap_GatherForegroundColumnPair_CheckUpperWrap
    rts
SceneMap_GatherForegroundColumnPair_CheckUpperWrap:
    cmpa.l  a2, a3
    bne.s  SceneMap_GatherForegroundColumnPair_UpperLoop
    lea.l  -SceneMap_ForegroundHalfBytes(a3), a3
SceneMap_GatherForegroundColumnPair_UpperWrapLoop:
    move.w  (a3), (a4)+
    move.w  SceneMap_TileWordBytes(a3), (a1)+
    move.w  SceneMap_TileRowBytes(a3), (a4)+
    move.w  SceneMap_TileRowBytes+SceneMap_TileWordBytes(a3), (a1)+
    move.w  2*SceneMap_TileRowBytes(a3), (a4)+
    move.w  2*SceneMap_TileRowBytes+SceneMap_TileWordBytes(a3), (a1)+
    move.w  3*SceneMap_TileRowBytes(a3), (a4)+
    move.w  3*SceneMap_TileRowBytes+SceneMap_TileWordBytes(a3), (a1)+
    lea.l  SceneMap_MetatileRows*SceneMap_TileRowBytes(a3), a3
    dbra  d2, SceneMap_GatherForegroundColumnPair_UpperWrapLoop
    rts
SceneMap_GatherForegroundColumnPair_LowerHalf:
    add.w  d0, d1
    lea.l  SceneMap_ForegroundExpandedTileMap.l, a2
    lea.l  (a2, d0.w), a3
    lea.l  -SceneMap_ForegroundHalfBytes(a2), a2
    lea.l  (a2, d1.w), a2
    moveq  #0x7, d2
SceneMap_GatherForegroundColumnPair_LowerLoop:
    move.w  (a3), (a4)+
    move.w  SceneMap_TileWordBytes(a3), (a1)+
    move.w  SceneMap_TileRowBytes(a3), (a4)+
    move.w  SceneMap_TileRowBytes+SceneMap_TileWordBytes(a3), (a1)+
    move.w  2*SceneMap_TileRowBytes(a3), (a4)+
    move.w  2*SceneMap_TileRowBytes+SceneMap_TileWordBytes(a3), (a1)+
    move.w  3*SceneMap_TileRowBytes(a3), (a4)+
    move.w  3*SceneMap_TileRowBytes+SceneMap_TileWordBytes(a3), (a1)+
    lea.l  SceneMap_MetatileRows*SceneMap_TileRowBytes(a3), a3
    dbra  d2, SceneMap_GatherForegroundColumnPair_CheckLowerWrap
    rts
SceneMap_GatherForegroundColumnPair_CheckLowerWrap:
    cmpa.l  a2, a3
    bne.s  SceneMap_GatherForegroundColumnPair_LowerLoop
    lea.l  SceneMap_ForegroundHalfBytes(a3), a3
SceneMap_GatherForegroundColumnPair_LowerWrapLoop:
    move.w  (a3), (a4)+
    move.w  SceneMap_TileWordBytes(a3), (a1)+
    move.w  SceneMap_TileRowBytes(a3), (a4)+
    move.w  SceneMap_TileRowBytes+SceneMap_TileWordBytes(a3), (a1)+
    move.w  2*SceneMap_TileRowBytes(a3), (a4)+
    move.w  2*SceneMap_TileRowBytes+SceneMap_TileWordBytes(a3), (a1)+
    move.w  3*SceneMap_TileRowBytes(a3), (a4)+
    move.w  3*SceneMap_TileRowBytes+SceneMap_TileWordBytes(a3), (a1)+
    lea.l  SceneMap_MetatileRows*SceneMap_TileRowBytes(a3), a3
    dbra  d2, SceneMap_GatherForegroundColumnPair_LowerWrapLoop
    rts
/* Select one of four metatile rows by Y bits 3..4; fill 64 words in one ring row.
 * @input D0.w pixel X
 * @input D1.w pixel Y
 * @output D0.w initial X + 15*$20 modulo 16 bits
 * @output D2.l $0000FFFF
 * @trash D0 D2 D4 D5 D6 D7 A0 A1 A2 A3 A4 A5
 * @effect Background ring only; D1/D3/A6 preserved, other upper words survive.
 * @note Resource validity/CCR rules match foreground row expansion above.
 */
SceneMap_ExpandBackgroundRow:
    lea.l  SceneMap_BackgroundScreenLayout.l, a0
    lea.l  SceneMap_BackgroundChunks.l, a1
    lea.l  SceneMap_BackgroundMetatileDefinitions.l, a2
    lea.l  SceneMap_BackgroundExpandedTileMap.l, a3
    move.w  d1, d6
    andi.w  #0x18, d6
    lea.l  (a2, d6.w), a2
    moveq  #SceneMap_FullRowMetatiles-1, d2
SceneMap_BackgroundRow_ColumnLoop:
    move.w  d1, d4
    lsr.w  #0x3, d4
    andi.w  #0x3E0, d4
    move.w  d0, d6
    lsr.w  #0x8, d6
    andi.w  #0x1F, d6
    add.w  d6, d4
SceneMap_BackgroundRow_ResolveBlock:
    clr.w  d7
    move.b  (a0, d4.w), d7
    lsl.w  #0x6, d7
    move.w  d1, d5
    lsr.w  #0x2, d5
    andi.w  #0x38, d5
    move.w  d0, d6
    lsr.w  #0x5, d6
    andi.w  #0x7, d6
    add.w  d6, d5
    add.w  d7, d5
    move.w  d1, d7
    lsl.w  #0x4, d7
    andi.w  #0xF80, d7
    move.w  d0, d6
    lsr.w  #0x2, d6
    andi.w  #0x78, d6
    add.w  d6, d7
    lea.l  (a3, d7.w), a5
SceneMap_BackgroundRow_CopyQuad:
    clr.w  d7
    move.b  (a1, d5.w), d7
    lsl.w  #0x5, d7
    lea.l  (a2, d7.w), a4
    move.l  (a4)+, (a5)+
    move.l  (a4)+, (a5)+
    dbra  d2, SceneMap_BackgroundRow_NextColumn
    rts
SceneMap_BackgroundRow_NextColumn:
    addi.w  #0x20, d0
    addq.w  #0x1, d5
    move.w  d5, d7
    andi.w  #0x7, d7
    bne.s  SceneMap_BackgroundRow_CopyQuad
    addq.w  #0x1, d4
    move.w  d4, d7
    andi.w  #0x1F, d7
    bne.s  SceneMap_BackgroundRow_ResolveBlock
    bra.s  SceneMap_BackgroundRow_ColumnLoop
/* @input D1.w pixel Y: RAM/VRAM row (Y>>3)&31
 * @trash D1 D2 D3 A0
 * @effect One 16-byte record, 64 words from background ring, increment 2.
 * @note Same preserved registers/CCR/arena preconditions as foreground row queue.
 */
SceneMap_QueueBackgroundRowUpload:
    movea.w  VdpDmaQueue_Cursor.w, a0
    lsl.w  #0x4, d1
    andi.w  #0xF80, d1
    move.w  d1, d2
    addi.w  #GameVram_PlaneB, d2
    bsr.w  SceneVdp_QueueControlWord
    move.l  #SceneMap_BackgroundExpandedTileMap, d2
    add.w  d1, d2
    bsr.w  SceneVdp_QueueDmaSource
    move.w  #VDP_AutoIncrement_2, -(a0)
    move.l  #VDP_DmaLengthCommands_HighLow(0x0040), -(a0)
    move.w  a0, VdpDmaQueue_Cursor.w
    rts
/* X bits 3..4 select one of four metatile columns; eight metatiles fill 32 rows.
 * @input D0.w pixel X
 * @input D1.w pixel Y
 * @output D1.w initial Y + 7*$20 modulo 16 bits
 * @output D3.l $0000FFFF
 * @trash D1 D3 D4 D5 D6 D7 A0 A1 A2 A3 A4 A5
 * @effect Background ring only; D0/D2/A6 preserved, other upper words survive.
 * @note Resource validity/CCR rules match foreground column expansion above.
 */
SceneMap_ExpandBackgroundColumn:
    lea.l  SceneMap_BackgroundScreenLayout.l, a0
    lea.l  SceneMap_BackgroundChunks.l, a1
    lea.l  SceneMap_BackgroundMetatileDefinitions.l, a2
    lea.l  SceneMap_BackgroundExpandedTileMap.l, a3
    move.w  d0, d6
    lsr.w  #0x2, d6
    andi.w  #0x6, d6
    lea.l  (a2, d6.w), a2
    moveq  #SceneMap_BackgroundColumnMetatiles-1, d3
SceneMap_BackgroundColumn_RowLoop:
    move.w  d1, d4
    lsr.w  #0x3, d4
    andi.w  #0x3E0, d4
    move.w  d0, d6
    lsr.w  #0x8, d6
    andi.w  #0x1F, d6
    add.w  d6, d4
SceneMap_BackgroundColumn_ResolveBlock:
    clr.w  d7
    move.b  (a0, d4.w), d7
    lsl.w  #0x6, d7
    move.w  d1, d5
    lsr.w  #0x2, d5
    andi.w  #0x38, d5
    move.w  d0, d6
    lsr.w  #0x5, d6
    andi.w  #0x7, d6
    add.w  d6, d5
    add.w  d7, d5
    move.w  d1, d7
    lsl.w  #0x4, d7
    andi.w  #0xE00, d7
    move.w  d0, d6
    lsr.w  #0x2, d6
    andi.w  #0x7E, d6
    add.w  d6, d7
    lea.l  (a3, d7.w), a5
SceneMap_BackgroundColumn_CopyQuad:
    clr.w  d7
    move.b  (a1, d5.w), d7
    lsl.w  #0x5, d7
    lea.l  (a2, d7.w), a4
    move.w  (a4), (a5)
    move.w  SceneMap_MetatileRowBytes(a4), SceneMap_TileRowBytes(a5)
    move.w  2*SceneMap_MetatileRowBytes(a4), 2*SceneMap_TileRowBytes(a5)
    move.w  3*SceneMap_MetatileRowBytes(a4), 3*SceneMap_TileRowBytes(a5)
    dbra  d3, SceneMap_BackgroundColumn_NextRow
    rts
SceneMap_BackgroundColumn_NextRow:
    addi.w  #0x20, d1
    lea.l  SceneMap_MetatileRows*SceneMap_TileRowBytes(a5), a5
    addq.w  #0x8, d5
    move.w  d5, d7
    andi.w  #0x38, d7
    bne.s  SceneMap_BackgroundColumn_CopyQuad
    addi.w  #0x20, d4
    move.w  d4, d7
    andi.w  #0x3E0, d7
    bne.s  SceneMap_BackgroundColumn_ResolveBlock
    bra.w  SceneMap_BackgroundColumn_RowLoop
/* @input D0.w pixel X: column (X>>3)&63
 * @trash D0 D2 D3 A0 A1 A2
 * @effect Gather 32 rows/64 bytes; one 16-byte DMA record, increment 128.
 * @note D1/D4-D7/A3-A6 preserved; D0/D3 upper words survive. CCR from final
 *       staging cursor word, VC=0; same arena/cache/port rules as foreground.
 */
SceneMap_QueueBackgroundColumnUpload:
    movea.w  VdpDmaQueue_Cursor.w, a0
    movea.w  VdpDmaStaging_Cursor.w, a1
    lsr.w  #0x2, d0
    andi.w  #0x7E, d0
    move.w  d0, d2
    addi.w  #GameVram_PlaneB, d2
    bsr.w  SceneVdp_QueueControlWord
    move.l  a1, d2
    bsr.w  SceneVdp_QueueDmaSource
    lea.l  SceneMap_BackgroundExpandedTileMap.l, a2
    lea.l  (a2, d0.w), a2
    moveq  #SceneMap_ColumnGatherGroups-1, d2
SceneMap_QueueBackgroundColumn_GatherLoop:
    move.w  (a2), (a1)+
    move.w  SceneMap_TileRowBytes(a2), (a1)+
    move.w  2*SceneMap_TileRowBytes(a2), (a1)+
    move.w  3*SceneMap_TileRowBytes(a2), (a1)+
    lea.l  SceneMap_MetatileRows*SceneMap_TileRowBytes(a2), a2
    dbra  d2, SceneMap_QueueBackgroundColumn_GatherLoop
    move.w  #VDP_AutoIncrement_128, -(a0)
    move.l  #VDP_DmaLengthCommands_HighLow(0x0020), -(a0)
    move.w  a0, VdpDmaQueue_Cursor.w
    move.w  a1, VdpDmaStaging_Cursor.w
    rts
/* Selection/briefing frame variant: H/V buffers and ordinary background edges,
 * then foreground only when full X velocity is nonzero. Expansion follows its
 * sign, but publication ALWAYS selects camera X+$180 and an even column pair.
 * It ignores foreground suppression/pair/vertical flags; gather 32 words per
 * lane (128 bytes total) yet upload only the first 20 of each, second record
 * executed first. Negative X motion therefore does not make this a left queue.
 * @trash D0 D1 D2 D3 D4 D5 D6 D7 A0 A1 A2 A3 A4 A5
 * @effect Scroll/ring RAM and reverse queue/forward staging; no VDP/SR/latches.
 * @note A6 preserved; CCR path-dependent. Same resources/pointers/arena contract
 *       as ordinary SceneScroll_UpdateBuffersAndStreamEdges, different geometry.
 */
SceneScroll_UpdateAndUpload:
    bsr.w  SceneScroll_WriteHorizontalBuffer
    bsr.w  SceneScroll_WriteVerticalBuffer
    bsr.w  SceneScroll_StreamBackgroundEdges
    tst.l  MapCamera_PlaneA_VelocityX.w
    bne.opt  SceneScroll_UpdateAndUpload_ForegroundColumn
    rts
SceneScroll_UpdateAndUpload_ForegroundColumn:
    jsr  SceneMap_ExpandForegroundColumnByHorizontalDirection(pc)
    move.w  MapCamera_PlaneA_X.w, d0
    move.w  MapCamera_PlaneA_Y.w, d1
    subi.w  #0x80, d1
    addi.w  #0x180, d0
    movea.w  VdpDmaQueue_Cursor.w, a0
    movea.w  VdpDmaStaging_Cursor.w, a1
    lsr.w  #0x2, d0
    andi.w  #0x7C, d0
    move.w  d0, d2
    addi.w  #GameVram_PlaneA, d2
    bsr.w  SceneVdp_QueueControlWord
    move.l  a1, d2
    bsr.w  SceneVdp_QueueDmaSource
    move.w  #VDP_AutoIncrement_128, -(a0)
    move.l  #VDP_DmaLengthCommands_HighLow(SceneMap_SelectionColumnWords), -(a0)
    move.l  VdpMapDmaRecord_Destination(a0), -(a0)
    addq.w  #0x2, (a0)
    movea.l  a1, a4
    lea.l  SceneMap_ColumnStagingBytes(a1), a1
    move.l  a1, d2
    bsr.w  SceneVdp_QueueDmaSource
    move.w  #VDP_AutoIncrement_128, -(a0)
    move.l  #VDP_DmaLengthCommands_HighLow(SceneMap_SelectionColumnWords), -(a0)
    bsr.w  SceneMap_GatherForegroundColumnPair
    move.w  a0, VdpDmaQueue_Cursor.w
    move.w  a1, VdpDmaStaging_Cursor.w
    rts
