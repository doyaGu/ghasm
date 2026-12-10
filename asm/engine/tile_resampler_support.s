/* MODULE OWNERSHIP */
/* @module tile_resampler_support $020686 $0208E8 */
/* @region m68k_code tile_resampler_build_and_transfer $020686 $0208E8 */
/* @external ImmediateCommandInterpreter_Run $0022DE */
/* END MODULE OWNERSHIP */
/*
 * Shared synchronous shrink-table builder for scene graphics.
 * Callers provide a packed 4bpp source in A1, an immediate-command record in A0,
 * and the first VRAM byte destination in A4. A 32x32 image stores four vertical
 * tiles per eight-pixel column. Integer nearest-neighbour sampling builds each
 * width in shared staging RAM and submits one to three immediate VDP copies.
 * The 512-byte payload follows a word length: reserve 514 bytes, not 512.
 * Spaceflight and Final Stage arena request descending series; the command
 * scene requests one width per frame. Source, descriptor, shared scratch and
 * stack must not overlap. Serialize calls with the command decoder and later
 * trail users; return ends workspace ownership, not a queued transfer.
 */

    .section .rom.tile_resampler_support,"ax",@progbits

    .global TileResampler_BuildScaleSeries
    .global TileResampler_EmitCurrentWidth

    .extern ImmediateCommandInterpreter_Run

    .include "../gnu/game_ram.inc"
    .include "../gnu/tile_resampler.inc"

    .equ TileResampler_InitialWidth, 0x20
    .equ TileResampler_SourceCoordinateUnit, 0x8000
    .equ TileResampler_SourceCoordinateLimit, 0x100000
    .equ TileResampler_OutputPhaseLimit, 0x800000

    /* Width bands select one, two, three, or one full-buffer transfer. */
    .equ TileResampler_TwoBlockMinimumWidth, 0x9
    .equ TileResampler_ThreeBlockMinimumWidth, 0x11
    .equ TileResampler_FullBufferMinimumWidth, 0x19
    .equ TileResampler_TransferLength_Single, 0x20
    .equ TileResampler_TransferLength_Double, 0x40
    .equ TileResampler_TransferLength_Triple, 0x60
    .equ TileResampler_TransferLength_FullBuffer, 0x200

    /* Four-byte rows span up to four 0x80-byte column blocks. Short transfers
     * use prefixes at blocks 1..3; the full copy spans all four blocks. */
    .equ TileResampler_WorkBuffer, SceneWorkspace8000+0x1800
    .equ TileResampler_WorkBuffer_Block2, TileResampler_WorkBuffer+0x80
    .equ TileResampler_WorkBuffer_Block3, TileResampler_WorkBuffer+0x100
    .equ TileResampler_WorkBufferAddressWord, 0x9800
    .equ TileResampler_WorkBufferBlock2AddressWord, 0x9880
    .equ TileResampler_WorkBufferBlock3AddressWord, 0x9900
    .equ TileResampler_WorkBufferBlockStride, 0x80
    .equ TileResampler_WorkBufferDataOffset, 0x2
    .equ TileResampler_InterleavedPixelStride, 0x4
    .equ TileResampler_WorkBufferLongwordsMinusOne, 0x7F
    .equ TileResampler_WorkBufferClearLoopsMinusOne, 0x1F

    /* Immediate command layout: opcode, source address, VDP destination, end. */
    .equ TileResampler_Command_Opcode, 0x0
    .equ TileResampler_Command_SourceAddressHigh, 0x2
    .equ TileResampler_Command_SourceAddressLow, 0x4
    .equ TileResampler_Command_VdpDestination, 0x6
    .equ TileResampler_Command_EndMarker, 0x8
    .equ TileResampleCmd_CopyVdp, 0x1
    .equ TileResampler_Command_SourceAddressHighWord, 0xFFFF
    .equ TileResampler_Command_EndOfListWord, 0xFFFF

/*
 * Build descending widths from 32, stopping at zero or a negative width after
 * subtracting the caller's positive word step. The division truncates before
 * sampling; odd/non-divisor widths can populate the next padded row/column.
 * @input A0 writable ten-byte immediate descriptor
 * @input A1 512 packed source bytes in absolute-short work RAM; no length header
 * @input A4.l initial VRAM byte cursor (low word submitted to VDP)
 * @output A4.l cursor advanced by all submitted payload lengths
 * @trash D0-D7 A2 A3 A5 A6
 * @effect Descriptor at A0; width/source pointers at $8040..$8045; $9800..$9A01;
 *         synchronous VDP control/data writes, no DMA queue submission.
 * @note WidthStep at $8046 must be 1..32; it is retained. A0/A1 are retained.
 *       Source addresses are sign-extended from A1.w internally, while A1.l
 *       itself survives. Source/descriptor must not overlap each other or
 *       scratch. Interrupts are masked only inside each raw VDP copy.
 *       Upper SR restored; final NZVC=$4/X=0 on width zero, $9/X=1 on negative.
 */
TileResampler_BuildScaleSeries:
    move.w  #TileResampleCmd_CopyVdp, TileResampler_Command_Opcode(a0)
    move.w  #TileResampler_InitialWidth, TileResampler_CurrentWidth.w
TileResampler_ProcessNextWidth:
    movea.w  #TileResampler_WorkBufferAddressWord, a5
    move.l  #TileResampler_SourceCoordinateUnit, d0
    divs.w  TileResampler_CurrentWidth.w, d0
    andi.l  #0xffff, d0
    asl.l  #0x5, d0
    move.l  d0, d1
    asl.l  #0x3, d1
    clr.l  d2
    bsr.w  TileResampler_ClearWorkBuffer
TileResampler_ProcessRowsUntilComplete:
    bsr.opt  TileResampler_ResampleColumn
    cmpi.l  #TileResampler_SourceCoordinateLimit, d2
    bmi.opt  TileResampler_ProcessRowsUntilComplete
    bsr.w  TileResampler_EmitTransferRecords
    move.w  TileResampler_WidthStep.w, d7
    sub.w  d7, TileResampler_CurrentWidth.w
    beq.opt  TileResampler_ProcessWidthsReturn
    bpl.opt  TileResampler_ProcessNextWidth
TileResampler_ProcessWidthsReturn:
    rts

/*
 * Emit only CurrentWidth, leaving the width and step words unchanged.
 * @input A0 writable ten-byte immediate descriptor
 * @input A1 512 packed source bytes in absolute-short work RAM; no length header
 * @input A4.l initial VRAM byte cursor (low word submitted to VDP)
 * @output A4.l cursor advanced by this width's submitted payload lengths
 * @trash D0-D7 A2 A3 A5 A6
 * @effect Descriptor at A0; source pointers at $8042..$8045; $9800..$9A01;
 *         synchronous VDP control/data writes, no DMA queue submission.
 * @note CurrentWidth at $8040 must be 1..32. A0/A1 retained; upper SR restored.
 *       Width bands 1..8/9..16/17..24/25..32 emit 1/4/9/16 tiles.
 *       A1.w is sign-extended for source reads. Disjoint source/descriptor/
 *       scratch required; only each raw copy masks interrupts. NZVC=$8, X=0.
 *       A4 advances as a full longword; only each destination's low word is
 *       submitted, so VRAM wraps without normalizing the returned cursor.
 */
TileResampler_EmitCurrentWidth:
    move.w  #TileResampleCmd_CopyVdp, TileResampler_Command_Opcode(a0)
    movea.w  #TileResampler_WorkBufferAddressWord, a5
    move.l  #TileResampler_SourceCoordinateUnit, d0
    divs.w  TileResampler_CurrentWidth.w, d0
    andi.l  #0xffff, d0
    asl.l  #0x5, d0
    move.l  d0, d1
    asl.l  #0x3, d1
    clr.l  d2
    bsr.w  TileResampler_ClearWorkBuffer
TileResampler_ProcessCurrentWidthRows:
    bsr.opt  TileResampler_ResampleColumn
    cmpi.l  #TileResampler_SourceCoordinateLimit, d2
    bmi.opt  TileResampler_ProcessCurrentWidthRows
    bra.w  TileResampler_EmitTransferRecords
/* One output byte-column combines two X samples, traversing all Y rows.
 * @input D0.l 32*floor(32768/width), D1.l eight times that step
 * @input D2.l next X phase below $100000, $8000 per source pixel
 * @input A1.w packed 32x32 column-major source; A5.w staging byte-column
 * @trash D2-D7 A2 A3 A5 A6
 * @preserve D0 D1
 * @effect Writes one interleaved byte-column and both source-column pointers;
 *         advances D2 by two steps (second sample clamped at source edge).
 * @note D0-D2 restored except the published D2 advance. Output uses stride 4,
 *       crossing $80 bytes after each four byte-columns. Truncated step can
 *       populate padding beyond nominal width; full width reaches $9A00/01.
 *       No blending/queue/ports. X=0, NZVC=$4 at a block boundary, else 0.
 */
TileResampler_ResampleColumn:
    movea.w  a1, a2
    movea.w  a1, a3
    movea.w  a5, a6
    addq.w  #TileResampler_WorkBufferDataOffset, a6
    clr.l  d5
    clr.w  d7
    cmpi.w  #TileResampler_SourceCoordinateUnit, d2
    bmi.opt  TileResampler_SelectStartSample
    addq.w  #0x1, d7
TileResampler_SelectStartSample:
    move.l  d2, d6
    swap  d6
    andi.w  #0xfffc, d6
    asl.w  #0x5, d6
    adda.w  d6, a2
    move.w  a2, TileResampler_SourceStartColumnPointer.w
    move.l  d2, d3
    swap  d3
    andi.w  #0x3, d3
    add.l  d0, d2
    cmpi.l  #TileResampler_SourceCoordinateLimit, d2
    bmi.opt  TileResampler_SelectEndSample
    move.l  #0xfffff, d2
TileResampler_SelectEndSample:
    cmpi.w  #TileResampler_SourceCoordinateUnit, d2
    bpl.opt  TileResampler_ResolveEndSampleAddress
    addq.w  #0x2, d7
TileResampler_ResolveEndSampleAddress:
    move.l  d2, d6
    swap  d6
    andi.w  #0xfffc, d6
    asl.w  #0x5, d6
    adda.w  d6, a3
    move.w  a3, TileResampler_SourceEndColumnPointer.w
    move.l  d2, d4
    swap  d4
    andi.w  #0x3, d4
    add.l  d0, d2
    movem.l  d0-d2, -(a7)
    .if GH_OPTIMIZE
    /* Fold per-column byte offsets into A2/A3 and hoist invariant nibble mode
     * (D7 = 0..3) and loop constants out of the row loop. */
    adda.w  d3, a2
    adda.w  d4, a3
    moveq  #0, d0
    moveq  #-4, d3
    move.l  #TileResampler_OutputPhaseLimit, d4
    add.w  d7, d7
    move.w  TileResampler_RowLoopTable(pc, d7.w), d7
    jmp  TileResampler_RowLoopTable(pc, d7.w)
TileResampler_RowLoopTable:
    .2byte  TileResampler_RowLoop_HiLo-TileResampler_RowLoopTable
    .2byte  TileResampler_RowLoop_LoLo-TileResampler_RowLoopTable
    .2byte  TileResampler_RowLoop_HiHi-TileResampler_RowLoopTable
    .2byte  TileResampler_RowLoop_LoHi-TileResampler_RowLoopTable
TileResampler_RowLoop_HiLo:
    moveq  #0x0f, d7
TileResampler_RowLoop_HiLo_Next:
    move.b  (a2, d0.w), d2
    andi.b  #0xf0, d2
    move.b  (a3, d0.w), d6
    and.b  d7, d6
    or.b  d6, d2
    .else
TileResampler_SamplePackedPixelsLoop:
    move.b  (a2, d3.w), d0
    btst  #0x0, d7
    beq.w  TileResampler_MaskFirstSample
    asl.b  #0x4, d0
TileResampler_MaskFirstSample:
    andi.b  #0xf0, d0
    move.b  (a3, d4.w), d2
    btst  #0x1, d7
    beq.w  TileResampler_CombineSecondSample
    asr.b  #0x4, d2
TileResampler_CombineSecondSample:
    andi.b  #0xf, d2
    or.b  d0, d2
    .endif
    move.b  d2, (a6)
    .if GH_OPTIMIZE
    addq.w  #TileResampler_InterleavedPixelStride, a6
    .endif
    add.l  d1, d5
    move.l  d5, d0
    swap  d0
    .if GH_OPTIMIZE
    and.w  d3, d0
    cmp.l  d4, d5
    bmi.s  TileResampler_RowLoop_HiLo_Next
    bra.s  TileResampler_ColumnAdvance
TileResampler_RowLoop_LoLo:
    moveq  #0x0f, d7
TileResampler_RowLoop_LoLo_Next:
    move.b  (a2, d0.w), d2
    lsl.b  #0x4, d2
    move.b  (a3, d0.w), d6
    and.b  d7, d6
    or.b  d6, d2
    move.b  d2, (a6)
    .else
    andi.w  #0xfffc, d0
    movea.w  d0, a2
    movea.w  d0, a3
    adda.w  TileResampler_SourceStartColumnPointer.w, a2
    adda.w  TileResampler_SourceEndColumnPointer.w, a3
    .endif
    addq.w  #TileResampler_InterleavedPixelStride, a6
    .if GH_OPTIMIZE
    add.l  d1, d5
    move.l  d5, d0
    swap  d0
    and.w  d3, d0
    cmp.l  d4, d5
    bmi.s  TileResampler_RowLoop_LoLo_Next
    bra.s  TileResampler_ColumnAdvance
TileResampler_RowLoop_HiHi:
    moveq  #-0x10, d7
TileResampler_RowLoop_HiHi_Next:
    move.b  (a2, d0.w), d2
    and.b  d7, d2
    move.b  (a3, d0.w), d6
    lsr.b  #0x4, d6
    or.b  d6, d2
    move.b  d2, (a6)
    addq.w  #TileResampler_InterleavedPixelStride, a6
    add.l  d1, d5
    move.l  d5, d0
    swap  d0
    and.w  d3, d0
    cmp.l  d4, d5
    bmi.s  TileResampler_RowLoop_HiHi_Next
    bra.s  TileResampler_ColumnAdvance
TileResampler_RowLoop_LoHi:
    move.b  (a2, d0.w), d2
    lsl.b  #0x4, d2
    move.b  (a3, d0.w), d6
    lsr.b  #0x4, d6
    or.b  d6, d2
    move.b  d2, (a6)
    addq.w  #TileResampler_InterleavedPixelStride, a6
    add.l  d1, d5
    move.l  d5, d0
    swap  d0
    and.w  d3, d0
    cmp.l  d4, d5
    bmi.s  TileResampler_RowLoop_LoHi
TileResampler_ColumnAdvance:
    .else
    cmpi.l  #TileResampler_OutputPhaseLimit, d5
    bmi.w  TileResampler_SamplePackedPixelsLoop
    .endif
    addq.w  #0x1, a5
    move.w  a5, d7
    andi.w  #0x3, d7
    bne.opt  TileResampler_ResampleColumnReturn
    subq.w  #0x4, a5
    adda.w  #TileResampler_WorkBufferBlockStride, a5
TileResampler_ResampleColumnReturn:
    movem.l  (a7)+, d0-d2
    rts
/* Pack this width into one, two, three or one full-buffer immediate copies.
 * @input A0.l disjoint ten-byte descriptor; A4.l next VRAM byte cursor
 * @input CurrentWidth 1..32; completed packed staging at $9802 onward
 * @trash D3-D7 A4
 * @effect Writes block length prefixes and the descriptor, then copies to VDP.
 * @note Block bases differ by $80; lengths are $20/$40/$60/$200. A4 advances
 *       by $20/$80/$120/$200; submitted destinations use only its low word.
 *       D0-D2 and other address registers retained, upper SR restored;
 *       NZVC=$8/X=0. D3-D6 retained by opcode 1; bound includes other opcodes.
 */
TileResampler_EmitTransferRecords:
    cmpi.w  #TileResampler_FullBufferMinimumWidth, TileResampler_CurrentWidth.w
    bpl.w  TileResampler_EmitSingleLargeBlock
    cmpi.w  #TileResampler_ThreeBlockMinimumWidth, TileResampler_CurrentWidth.w
    bpl.opt  TileResampler_EmitThreeBlocks
    cmpi.w  #TileResampler_TwoBlockMinimumWidth, TileResampler_CurrentWidth.w
    bpl.opt  TileResampler_EmitTwoBlocks
    move.w  #TileResampler_TransferLength_Single, TileResampler_WorkBuffer.w
    move.w  #TileResampler_Command_SourceAddressHighWord, TileResampler_Command_SourceAddressHigh(a0)
    move.w  #TileResampler_WorkBufferAddressWord, TileResampler_Command_SourceAddressLow(a0)
    move.w  a4, TileResampler_Command_VdpDestination(a0)
    move.w  #TileResampler_Command_EndOfListWord, TileResampler_Command_EndMarker(a0)
    adda.w  #TileResampler_TransferLength_Single, a4
    bra.w  TileResampler_ExecuteTransferRecord
TileResampler_EmitTwoBlocks:
    move.w  #TileResampler_TransferLength_Double, TileResampler_WorkBuffer.w
    move.w  #TileResampler_Command_SourceAddressHighWord, TileResampler_Command_SourceAddressHigh(a0)
    move.w  #TileResampler_WorkBufferAddressWord, TileResampler_Command_SourceAddressLow(a0)
    move.w  a4, TileResampler_Command_VdpDestination(a0)
    move.w  #TileResampler_Command_EndOfListWord, TileResampler_Command_EndMarker(a0)
    adda.w  #TileResampler_TransferLength_Double, a4
    bsr.w  TileResampler_ExecuteTransferRecord
    move.w  #TileResampler_TransferLength_Double, TileResampler_WorkBuffer_Block2.w
    move.w  #TileResampler_WorkBufferBlock2AddressWord, TileResampler_Command_SourceAddressLow(a0)
    move.w  a4, TileResampler_Command_VdpDestination(a0)
    adda.w  #TileResampler_TransferLength_Double, a4
    bra.opt  TileResampler_ExecuteTransferRecord
TileResampler_EmitThreeBlocks:
    move.w  #TileResampler_TransferLength_Triple, TileResampler_WorkBuffer.w
    move.w  #TileResampler_Command_SourceAddressHighWord, TileResampler_Command_SourceAddressHigh(a0)
    move.w  #TileResampler_WorkBufferAddressWord, TileResampler_Command_SourceAddressLow(a0)
    move.w  a4, TileResampler_Command_VdpDestination(a0)
    move.w  #TileResampler_Command_EndOfListWord, TileResampler_Command_EndMarker(a0)
    adda.w  #TileResampler_TransferLength_Triple, a4
    bsr.opt  TileResampler_ExecuteTransferRecord
    move.w  #TileResampler_TransferLength_Triple, TileResampler_WorkBuffer_Block2.w
    move.w  #TileResampler_WorkBufferBlock2AddressWord, TileResampler_Command_SourceAddressLow(a0)
    move.w  a4, TileResampler_Command_VdpDestination(a0)
    adda.w  #TileResampler_TransferLength_Triple, a4
    bsr.opt  TileResampler_ExecuteTransferRecord
    move.w  #TileResampler_TransferLength_Triple, TileResampler_WorkBuffer_Block3.w
    move.w  #TileResampler_WorkBufferBlock3AddressWord, TileResampler_Command_SourceAddressLow(a0)
    move.w  a4, TileResampler_Command_VdpDestination(a0)
    adda.w  #TileResampler_TransferLength_Triple, a4
    bra.opt  TileResampler_ExecuteTransferRecord
TileResampler_EmitSingleLargeBlock:
    move.w  #TileResampler_TransferLength_FullBuffer, TileResampler_WorkBuffer.w
    move.w  #TileResampler_Command_SourceAddressHighWord, TileResampler_Command_SourceAddressHigh(a0)
    move.w  #TileResampler_WorkBufferAddressWord, TileResampler_Command_SourceAddressLow(a0)
    move.w  a4, TileResampler_Command_VdpDestination(a0)
    move.w  #TileResampler_Command_EndOfListWord, TileResampler_Command_EndMarker(a0)
    adda.w  #TileResampler_TransferLength_FullBuffer, a4
/* Synchronous opcode-1 execution; MOVEM protects loop phases and all addresses.
 * @input A0.l complete opcode-1 descriptor and negative terminator
 * @trash D3-D7
 * @effect VDP auto-increment 2, write command and raw payload, no DMA queue.
 * @note All addresses/D0-D2 retained, SP balanced, upper SR restored. Actual
 *       opcode 1 retains D3-D6 and replaces D7 with the final VDP command;
 *       conservative bound covers every interpreter opcode. NZVC=$8/X=0.
 */
TileResampler_ExecuteTransferRecord:
    movem.l  d0-d2/a0-a7, -(a7)
    jsr  ImmediateCommandInterpreter_Run.l
    movem.l  (a7)+, d0-d2/a0-a7
    rts
/* @trash D6 D7 A3
 * @effect Clears $9800..$99FF only; the two spill bytes retain earlier samples.
 * @note A3=$FFFF9A00, D6.l=0, D7.w=$FFFF (upper word retained), NZVC=$4;
 *       X/upper SR retained, other GP retained. No queue/port writes.
 */
TileResampler_ClearWorkBuffer:
    movea.w  #TileResampler_WorkBufferAddressWord, a3
    moveq  #0x0, d6
    .if GH_OPTIMIZE
    moveq  #TileResampler_WorkBufferClearLoopsMinusOne, d7
    .else
    move.w  #TileResampler_WorkBufferLongwordsMinusOne, d7
    .endif
TileResampler_ClearWorkBufferLoop:
    .if GH_OPTIMIZE
    move.l  d6, (a3)+
    move.l  d6, (a3)+
    move.l  d6, (a3)+
    .endif
    move.l  d6, (a3)+
    dbra  d7, TileResampler_ClearWorkBufferLoop
    rts
