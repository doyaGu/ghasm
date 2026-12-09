/* MODULE OWNERSHIP */
/* @module command_engine $0022DE $002A12 */
/* @region m68k_code immediate_command_interpreter_run $0022DE $0022F0 */
/* @region pointer_table immediate_cmd_dispatch_table $0022F0 $002310 */
/* @region m68k_code immediate_cmd_handlers $002310 $002478 */
/* @region m68k_code command_stream_setup $002478 $002506 */
/* @region m68k_code command_interpreter_run $002506 $00252C */
/* @region pointer_table command_dispatch_table $00252C $00254C */
/* @region m68k_code command_handlers $00254C $002702 */
/* @region m68k_code command_buffer_clear $002702 $002712 */
/* @region m68k_code command_bitstream_decode $002712 $0028B2 */
/* @region m68k_code command_nibbles_write_vdp $0028B2 $00290C */
/* @region m68k_code CommandDmaQueue_EnqueueChunk $00290C $002982 */
/* @region m68k_code CommandDmaQueue_EnqueueLengthPrefixedTransfer_Unreferenced $002982 $0029EA */
/* @region m68k_code scene_runtime_reset $0029EA $002A12 */
/* @external CommandBufferAndVramTiles_Clear $002AAA */
/* @external SceneWorkspace8000_Clear $002B9C */
/* @external DisplayAndSceneBuffers_Clear $002A32 */
/* @external FrameAndInputBuffers_Initialize $002A7C */
/* @external GameplayRecordAndSpriteBuffers_Clear $002A56 */
/* @external PlayerBlocks_ClearBoth $002C12 */
/* @external SceneFrameAndScratch_Clear $002BB4 */
/* @external SceneSelectionState_Clear $002BE2 */
/* @external StartupPalette_Initialize $002A6C */
/* @external VdpRegisterCache_LoadDefault $002AD6 */
/* END MODULE OWNERSHIP */
/*
 * Resource loading through synchronous CPU copies or main-thread/VBlank DMA.
 * Both paths share eight-byte descriptors, byte-token expansion and tile
 * bitstream decoding. Work RAM is a single non-reentrant command workspace;
 * a scene must serialize submissions and keep its source alive until completion.
 */

    .section .rom.command_engine,"ax",@progbits

    .global ImmediateCommandInterpreter_Run
    .global CommandStream_Setup
    .global CommandInterpreter_Run
    .global SceneRuntime_Reset

    .extern DisplayAndSceneBuffers_Clear
    .extern GameplayRecordAndSpriteBuffers_Clear
    .extern StartupPalette_Initialize
    .extern FrameAndInputBuffers_Initialize
    .extern CommandBufferAndVramTiles_Clear
    .extern VdpRegisterCache_LoadDefault
    .extern SceneWorkspace8000_Clear
    .extern SceneFrameAndScratch_Clear
    .extern SceneSelectionState_Clear
    .extern PlayerBlocks_ClearBoth

#include "../gnu/hardware/vdp.inc"

    .include "../gnu/game_ram.inc"
    .include "../gnu/command_format.inc"

    .equ CommandByteTokens_BlockSizeBytes, 0x400
    .equ CommandBitstream_OutputBoundaryOffset, 0x80
    /* A5 has passed the seed word; D6 adds the future marker's byte offset. */
    .equ CommandBitstream_SeedSlotOffset, -2
    .equ CommandNibbles_VdpTileByteStride, 0x20
    .equ CommandDma_MaxChunkBytes, 0x200
    .equ CommandDma_DisplayOffChunk, 0x4000
    .equ CommandDma_MaxTileChunk, 0x10
    .equ CommandDma_Pending, 1

/*
 * Execute a complete descriptor list in the calling thread. Raw and compressed
 * VRAM handlers write the ports directly, masking interrupts around each copy.
 * @input A0 descriptor list; opcodes 0..7 and a negative terminal word
 * @output A0 first byte after the terminal word
 * @trash D0-D7 A1-A5
 * @preserve A6
 * @effect RAM/VRAM writes and shared decode workspace; no DMA records/latch
 * @note Upper SR restored by each port writer; final NZVC=$8, X path-dependent.
 *       No opcode, size, source or output bounds checks. $FFFF is the authored end.
 */
ImmediateCommandInterpreter_Run:
    move.w  (a0)+, d0
    bmi.s  ImmediateCommandInterpreter_Return
    lsl.w  #0x2, d0
    movea.l  ImmediateCommandDispatchTable(pc, d0.w), a1
    jsr  (a1)
    bra.s  ImmediateCommandInterpreter_Run
ImmediateCommandInterpreter_Return:
    rts

/*
 * Opcodes 0/4 and 1/5 deliberately alias the raw RAM/VDP handlers.
 */

ImmediateCommandDispatchTable:
    .4byte  ImmediateCommand_CopyLengthPrefixedToRam /* opcode 0 */
    .4byte  ImmediateCommand_CopyLengthPrefixedToVdp /* opcode 1 */
    .4byte  ImmediateCommand_DecodeBitstreamToRam /* opcode 2 */
    .4byte  ImmediateCommand_DecodeBitstreamToVdp /* opcode 3 */
    .4byte  ImmediateCommand_CopyLengthPrefixedToRam /* opcode 4 */
    .4byte  ImmediateCommand_CopyLengthPrefixedToVdp /* opcode 5 */
    .4byte  ImmediateCommand_DecodeByteTokensToRam /* opcode 6 */
    .4byte  ImmediateCommand_DecodeByteTokensToVdp /* opcode 7 */

ImmediateCommand_CopyLengthPrefixedToRam:
    movea.l  (a0)+, a1
    moveq  #-1, d2
    move.w  (a0)+, d2
    movea.l  d2, a2
    move.w  (a1)+, d1
    lsr.w  #0x2, d1
    subq.w  #0x1, d1
ImmediateCommand_CopyRamLoop:
    move.l  (a1)+, (a2)+
    dbra  d1, ImmediateCommand_CopyRamLoop
    rts
ImmediateCommand_CopyLengthPrefixedToVdp:
    movea.l  (a0)+, a1
    moveq  #0, d1
    move.w  (a0)+, d1
    movea.l  d1, a3
    move.w  (a1)+, d0
ImmediateCommand_CopyVdpNextChunk:
    /* Original raw backend restarts every chunk at the same A3 destination. */
    move.w  #CommandDma_MaxChunkBytes, d1
    cmp.w  d1, d0
    bge.s  ImmediateCommand_CopyVdpChunkSizeReady
    move.w  d0, d1
ImmediateCommand_CopyVdpChunkSizeReady:
    sub.w  d1, d0
    lsr.w  #0x2, d1
    subq.w  #0x1, d1
    lea.l  VDP_Control.l, a5
    move.w  sr, -(a7)
    move.w  #0x2700, sr
    move.w  #VDP_AutoIncrement_2, (a5)
    move.l  a3, d7
    lsl.l  #0x2, d7
    lsr.w  #0x2, d7
    ori.w  #VDP_CommandFirstWord_Write, d7
    swap  d7
    move.l  d7, (a5)
    lea.l  VDP_Data.l, a5
ImmediateCommand_CopyVdpChunkLoop:
    move.l  (a1)+, (a5)
    dbra  d1, ImmediateCommand_CopyVdpChunkLoop
    move.w  (a7)+, sr
    tst.w  d0
    bne.s  ImmediateCommand_CopyVdpNextChunk
    rts
ImmediateCommand_DecodeBitstreamToRam:
    movea.l  (a0)+, a1
    moveq  #-1, d1
    move.w  (a0)+, d1
    movea.l  d1, a2
    moveq  #0, d1
    move.b  (a1), d1
    move.w  (a1)+, d3
    moveq  #8, d2
    ror.w  d2, d3
    bsr.w  CommandBuffer_Clear
    lea.l  (CommandDecodeWorkBuffer+CommandBitstream_OutputBoundaryOffset).w, a4
ImmediateCommand_DecodeRamBlockLoop:
    bsr.w  CommandBitstream_DecodeAndPack
    dbra  d1, ImmediateCommand_DecodeRamBlockLoop
    move.w  d2, CommandBitCount.w
    move.w  d3, CommandBitReservoir.w
    rts
ImmediateCommand_DecodeBitstreamToVdp:
    movea.l  (a0)+, a1
    moveq  #-1, d1
    move.w  (a0)+, d1
    movea.l  d1, a3
    moveq  #0, d1
    move.b  (a1), d1
    move.w  (a1)+, d3
    moveq  #8, d2
    ror.w  d2, d3
    bsr.w  CommandBuffer_Clear
    lea.l  (CommandDecodeWorkBuffer+CommandBitstream_OutputBoundaryOffset).w, a4
ImmediateCommand_DecodeVdpBlockLoop:
    bsr.w  CommandBitstream_DecodeCore
    bsr.w  CommandNibbles_WriteVdp
    dbra  d1, ImmediateCommand_DecodeVdpBlockLoop
    move.w  d2, CommandBitCount.w
    move.w  d3, CommandBitReservoir.w
    rts
ImmediateCommand_DecodeByteTokensToRam:
    movea.l  (a0)+, a1
    moveq  #0, d0
    move.w  (a1)+, d0
    movea.l  a1, a4
    adda.l  d0, a4
    moveq  #-1, d0
    move.w  (a0)+, d0
    movea.l  d0, a2
ImmediateCommand_DecodeTokensRamLoop:
    bsr.w  CommandByteTokens_FillBuffer
    cmpa.l  a4, a1
    bcs.s  ImmediateCommand_DecodeTokensRamLoop
    rts
ImmediateCommand_DecodeByteTokensToVdp:
    movea.l  (a0)+, a1
    moveq  #0, d0
    move.w  (a1)+, d0
    movea.l  a1, a4
    adda.l  d0, a4
    moveq  #0, d0
    move.w  (a0)+, d0
    movea.l  d0, a3
ImmediateCommand_DecodeTokensVdpBlock:
    lea.l  CommandDecodeWorkBuffer.w, a2
    bsr.w  CommandByteTokens_FillBuffer
    cmpa.l  a4, a1
    bcc.s  ImmediateCommand_WriteFinalTokenBlock
    move.w  #0xFF, d1
    lea.l  CommandDecodeWorkBuffer.w, a2
    lea.l  VDP_Control.l, a5
    move.w  sr, -(a7)
    move.w  #0x2700, sr
    move.w  #VDP_AutoIncrement_2, (a5)
    move.l  a3, d2
    lsl.l  #0x2, d2
    lsr.w  #0x2, d2
    ori.w  #VDP_CommandFirstWord_Write, d2
    swap  d2
    move.l  d2, (a5)
    lea.l  VDP_Data.l, a5
ImmediateCommand_WriteFullTokenBlock:
    move.l  (a2)+, (a5)
    dbra  d1, ImmediateCommand_WriteFullTokenBlock
    move.w  (a7)+, sr
    lea.l  CommandByteTokens_BlockSizeBytes(a3), a3
    bra.s  ImmediateCommand_DecodeTokensVdpBlock
ImmediateCommand_WriteFinalTokenBlock:
    /* DBRA receives word count, not count-1: one extra word is written. */
    move.w  a2, d1
    subi.w  #CommandDecodeWorkBuffer, d1
    lsr.w  #0x1, d1
    lea.l  CommandDecodeWorkBuffer.w, a2
    lea.l  VDP_Control.l, a5
    move.w  sr, -(a7)
    move.w  #0x2700, sr
    move.w  #VDP_AutoIncrement_2, (a5)
    move.l  a3, d2
    lsl.l  #0x2, d2
    lsr.w  #0x2, d2
    ori.w  #VDP_CommandFirstWord_Write, d2
    swap  d2
    move.l  d2, (a5)
    lea.l  VDP_Data.l, a5
ImmediateCommand_WriteFinalTokenLoop:
    move.w  (a2)+, (a5)
    dbra  d1, ImmediateCommand_WriteFinalTokenLoop
    move.w  (a7)+, sr
    rts

/*
 * Publish one pending command; execution belongs to MainLoop, not this call.
 * Opcode parity selects zero-extended VRAM or $FFFF-prefixed RAM destination.
 * @input A0 next eight-byte descriptor or negative terminal word
 * @output A0 next descriptor (or after the terminal word)
 * @output D0.w opcode with active bit, or the unchanged negative terminal word
 * @trash D1-D2 D3 D6-D7 A1 A5
 * @preserve D4-D5 A2-A4 A6
 * @effect Command control/cursors/count or byte-token end / bit reservoir;
 *         bitstream setup clears only the first $80 bytes of decode scratch
 * @note No queue/port write or interrupt masking; terminal leaves prior work
 *       intact. Replacing an active command is unchecked. CCR path-dependent;
 *       terminal NZVC=$8, X unchanged. Only $FFFF closes the running dispatcher.
 */
CommandStream_Setup:
    move.w  (a0)+, d0
    bmi.s  CommandStream_SetupReturn
    bset  #CommandControl_ActiveBit, d0
    move.w  d0, CommandInterpreterControl.w
    movea.l  (a0)+, a1
    btst  #CommandOpcode_VramBit, d0
    bne.s  CommandStream_ReadWordDestination
    moveq  #-1, d1
    move.w  (a0)+, d1
    move.l  d1, CommandDestination.w
    move.l  a0, CommandDescriptorCursor.w
    btst  #CommandOpcode_CompressedBit, d0
    beq.s  CommandStream_SetupRawCount
    btst  #CommandOpcode_ByteTokensBit, d0
    bne.s  CommandStream_SetupTokenEnd
CommandStream_SetupBitstream:
    moveq  #0, d1
    move.b  (a1), d1
    addq.w  #0x1, d1
    move.w  d1, CommandTileCount.w
    move.w  #0x8, d2
    move.w  d2, CommandBitCount.w
    move.w  (a1)+, d3
    ror.w  d2, d3
    move.w  d3, CommandBitReservoir.w
    move.l  a1, CommandSourceCursor.w
    bra.w  CommandBuffer_Clear
CommandStream_ReadWordDestination:
    moveq  #0, d1
    move.w  (a0)+, d1
    move.l  d1, CommandDestination.w
    move.l  a0, CommandDescriptorCursor.w
    btst  #CommandOpcode_CompressedBit, d0
    beq.s  CommandStream_SetupRawCount
    btst  #CommandOpcode_ByteTokensBit, d0
    beq.s  CommandStream_SetupBitstream
    bra.s  CommandStream_SetupTokenEnd
CommandStream_SetupRawCount:
    move.w  (a1)+, CommandRawByteCount.w
    move.l  a1, CommandSourceCursor.w
    rts
CommandStream_SetupTokenEnd:
    moveq  #0, d1
    move.w  (a1)+, d1
    move.l  a1, CommandSourceCursor.w
    adda.l  d1, a1
    move.l  a1, CommandSourceEnd.w
CommandStream_SetupReturn:
    rts

/*
 * Drain pending descriptors in the main thread. The two word doublings discard
 * the active bit and index the table; no range mask is applied to the opcode.
 * @input Published command workspace from CommandStream_Setup; idle control
 *        zero or valid opcode/active bit, live sources and writable destinations
 * @trash D0-D7 A0-A5
 * @preserve A6
 * @effect RAM/decode writes; VRAM backends queue DMA and busy-wait for VBlank
 * @note VBlank must be enabled and service the pending latch; no timeout.
 *       Normal idle/terminal return NZVC=$4, X path-dependent, upper SR unchanged.
 *       Opcode 7 retains its non-returning tail; it is not a safe queued backend.
 */
CommandInterpreter_Run:
    move.w  CommandInterpreterControl.w, d0
    beq.s  CommandInterpreter_Return
    movea.l  CommandDescriptorCursor.w, a0
CommandInterpreter_DispatchLoop:
    add.w  d0, d0
    add.w  d0, d0
    movea.l  CommandDispatchTable(pc, d0.w), a3
    jsr  (a3)
    bsr.w  CommandStream_Setup
    cmpi.w  #CommandList_End, d0
    bne.s  CommandInterpreter_DispatchLoop
    clr.w  CommandInterpreterControl.w
CommandInterpreter_Return:
    rts

/*
 * Opcodes 0/4 and 1/5 deliberately alias the raw RAM/VDP handlers.
 */

CommandDispatchTable:
    .4byte  CommandHandler_CopyToRam /* opcode 0 */
    .4byte  CommandHandler_CopyToVdp /* opcode 1 */
    .4byte  CommandHandler_DecodeBitstreamToRam /* opcode 2 */
    .4byte  CommandHandler_DecodeBitstreamToVdp /* opcode 3 */
    .4byte  CommandHandler_CopyToRam /* opcode 4 */
    .4byte  CommandHandler_CopyToVdp /* opcode 5 */
    .4byte  CommandHandler_DecodeByteTokensToRam /* opcode 6 */
    .4byte  CommandHandler_DecodeByteTokensToVdp /* opcode 7 */

CommandHandler_CopyToRam:
    /* The original loop copies eight bytes before testing the remaining count. */
    movea.l  CommandSourceCursor.w, a1
    movea.l  CommandDestination.w, a2
    move.w  CommandRawByteCount.w, d1
CommandHandler_CopyRamLoop:
    move.l  (a1)+, (a2)+
    move.l  (a1)+, (a2)+
    subq.w  #0x8, d1
    bhi.s  CommandHandler_CopyRamLoop
    rts
CommandHandler_CopyToVdp:
    movea.l  CommandSourceCursor.w, a2
    movea.w  CommandDestination.w, a3
    move.w  CommandRawByteCount.w, d0
    btst  #VDP_Mode2_DisplayEnabledBit, VdpRegisterCache_Mode2Value.w
    beq.s  CommandHandler_CopyVdpDisplayOffLoop
CommandHandler_CopyVdpNextChunk:
    moveq  #0, d1
    move.w  #CommandDma_MaxChunkBytes, d1
    cmp.w  d1, d0
    bge.s  CommandHandler_CopyVdpQueueChunk
    move.w  d0, d1
CommandHandler_CopyVdpQueueChunk:
    bsr.w  CommandDmaQueue_EnqueueChunk
CommandHandler_CopyVdpWait:
    tst.b  CommandDmaTransferPending.w
    bne.s  CommandHandler_CopyVdpWait
    sub.w  d1, d0
    bne.s  CommandHandler_CopyVdpNextChunk
    rts
CommandHandler_CopyVdpDisplayOffLoop:
    /* Display is off: lift the 512 B/frame cap to 16 KiB/frame while clamping
       against the 128 KiB VDP DMA source wrap boundary. */
    moveq  #0, d1
    move.w  #CommandDma_DisplayOffChunk, d1
    cmp.w  d1, d0
    bge.s  CommandHandler_CopyVdpCheckBank
    move.w  d0, d1
CommandHandler_CopyVdpCheckBank:
    move.l  a2, d7
    andi.l  #0x1FFFF, d7
    move.l  #0x20000, d6
    sub.l  d7, d6
    cmp.l  d6, d1
    ble.s  CommandHandler_CopyVdpQueueFast
    move.w  d6, d1
CommandHandler_CopyVdpQueueFast:
    bsr.w  CommandDmaQueue_EnqueueChunk
CommandHandler_CopyVdpWaitFast:
    tst.b  CommandDmaTransferPending.w
    bne.s  CommandHandler_CopyVdpWaitFast
    sub.w  d1, d0
    bne.s  CommandHandler_CopyVdpDisplayOffLoop
    rts
CommandHandler_DecodeBitstreamToRam:
    movea.l  CommandSourceCursor.w, a1
    movea.l  CommandDestination.w, a2
    move.w  CommandTileCount.w, d0
    subq.w  #0x1, d0
    move.w  CommandBitCount.w, d2
    move.w  CommandBitReservoir.w, d3
    lea.l  (CommandDecodeWorkBuffer+CommandBitstream_OutputBoundaryOffset).w, a4
CommandHandler_DecodeBitstreamRamLoop:
    bsr.w  CommandBitstream_DecodeAndPack
    dbra  d0, CommandHandler_DecodeBitstreamRamLoop
    move.w  d2, CommandBitCount.w
    move.w  d3, CommandBitReservoir.w
    rts
CommandHandler_DecodeBitstreamToVdp:
    movea.l  CommandSourceCursor.w, a1
    movea.l  CommandDestination.w, a3
    move.w  CommandTileCount.w, d0
    move.w  CommandBitCount.w, d2
    move.w  CommandBitReservoir.w, d3
    lea.l  (CommandDecodeWorkBuffer+CommandBitstream_OutputBoundaryOffset).w, a4
CommandHandler_DecodeBitstreamVdpNextChunk:
    lea.l  CommandBitstreamDmaBuffer.w, a2
    moveq  #0, d1
    move.w  #CommandDma_MaxTileChunk, d1
    cmp.w  d1, d0
    bge.s  CommandHandler_DecodeBitstreamVdpChunkSizeReady
    move.w  d0, d1
CommandHandler_DecodeBitstreamVdpChunkSizeReady:
    sub.w  d1, d0
    swap  d0
    move.w  d1, d0
    subq.w  #0x1, d0
    asl.w  #0x5, d1
CommandHandler_DecodeBitstreamVdpChunkLoop:
    bsr.w  CommandBitstream_DecodeAndPack
    dbra  d0, CommandHandler_DecodeBitstreamVdpChunkLoop
    swap  d0
    tst.w  d0
    beq.s  CommandHandler_DecodeBitstreamVdpFinalChunk
    lea.l  CommandBitstreamDmaBuffer.w, a2
    bsr.w  CommandDmaQueue_EnqueueChunk
CommandHandler_DecodeBitstreamVdpWaitChunk:
    tst.b  CommandDmaTransferPending.w
    bne.s  CommandHandler_DecodeBitstreamVdpWaitChunk
    bra.s  CommandHandler_DecodeBitstreamVdpNextChunk
CommandHandler_DecodeBitstreamVdpFinalChunk:
    lea.l  CommandBitstreamDmaBuffer.w, a2
    bsr.w  CommandDmaQueue_EnqueueChunk
CommandHandler_DecodeBitstreamVdpWaitFinal:
    tst.b  CommandDmaTransferPending.w
    bne.s  CommandHandler_DecodeBitstreamVdpWaitFinal
    move.w  d2, CommandBitCount.w
    move.w  d3, CommandBitReservoir.w
    rts
CommandHandler_DecodeByteTokensToRam:
    movea.l  CommandSourceCursor.w, a1
    movea.l  CommandDestination.w, a2
    movea.l  CommandSourceEnd.w, a4
CommandHandler_DecodeTokensRamLoop:
    bsr.s  CommandByteTokens_FillBuffer
    cmpa.l  a4, a1
    bcs.s  CommandHandler_DecodeTokensRamLoop
    clr.w  CommandInterpreterControl.w
    rts
CommandHandler_DecodeByteTokensToVdp:
    movea.l  CommandSourceCursor.w, a1
    movea.l  CommandDestination.w, a3
    movea.l  CommandSourceEnd.w, a4
CommandHandler_DecodeTokensVdpNextChunk:
    lea.l  CommandDecodeWorkBuffer.w, a2
    bsr.s  CommandByteTokens_FillBuffer
    cmpa.l  a1, a4
    /* Strict end < cursor only; equality still queues a full block. */
    bcs.s  CommandHandler_DecodeTokensVdpFinalChunk
    move.w  #CommandByteTokens_BlockSizeBytes, d1
    lea.l  CommandDecodeWorkBuffer.w, a2
    bsr.w  CommandDmaQueue_EnqueueChunk
CommandHandler_DecodeTokensVdpWaitChunk:
    tst.b  CommandDmaTransferPending.w
    bne.s  CommandHandler_DecodeTokensVdpWaitChunk
    bra.s  CommandHandler_DecodeTokensVdpNextChunk
CommandHandler_DecodeTokensVdpFinalChunk:
    move.w  a2, d1
    subi.w  #CommandDecodeWorkBuffer, d1
    lea.l  CommandDecodeWorkBuffer.w, a2
    bsr.w  CommandDmaQueue_EnqueueChunk
    /* Original tail re-enters decode, without waiting or reaching final return. */
    bra.s  CommandHandler_DecodeTokensVdpNextChunk
CommandHandler_WaitForFinalDma_Unreferenced:
    tst.b  CommandDmaTransferPending.w
    bne.s  CommandHandler_WaitForFinalDma_Unreferenced
    clr.w  CommandInterpreterControl.w
    rts
CommandByteTokens_FillBuffer:
    /* Test end and $400-byte threshold after a whole token. Tokens may overrun
     * the block boundary; back-references read A2-distance without validation.
     * VRAM callers reuse B400 each block, unlike the contiguous RAM output. */
    movem.l  d4-d7/a5, -(a7)
    move.w  a2, d4
    addi.w  #CommandByteTokens_BlockSizeBytes, d4
CommandByteTokens_FillBufferLoop:
    move.b  (a1)+, d5
    bmi.s  CommandByteTokens_CopyBackReference
    cmpi.b  #0x40, d5
    bcc.s  CommandByteTokens_PairOrAltRepeat
    cmpi.b  #0x20, d5
    bcc.s  CommandByteTokens_RepeatByte
    /* 0x00..0x1F: literal byte run (1..32 bytes). */
    andi.w  #0x1F, d5
CommandByteTokens_CopyLiteralsLoop:
    move.b  (a1)+, (a2)+
    dbra  d5, CommandByteTokens_CopyLiteralsLoop
    cmpa.l  a4, a1
    bcc.s  CommandByteTokens_FillBufferReturn
    cmp.w  a2, d4
    bhi.s  CommandByteTokens_FillBufferLoop
CommandByteTokens_FillBufferReturn:
    movem.l  (a7)+, d4-d7/a5
    rts
CommandByteTokens_CopyBackReference:
    move.b  d5, d6
    lsr.b  #0x2, d5
    andi.w  #0x1F, d5
    addq.w  #0x1, d5
    lsl.w  #0x8, d6
    move.b  (a1)+, d6
    andi.w  #0x3FF, d6
    addq.w  #0x1, d6
    movea.l  a2, a5
    suba.w  d6, a5
CommandByteTokens_CopyBackReferenceLoop:
    move.b  (a5)+, (a2)+
    dbra  d5, CommandByteTokens_CopyBackReferenceLoop
CommandByteTokens_CheckContinue:
    cmpa.l  a4, a1
    bcc.s  CommandByteTokens_FillBufferReturn
    cmp.w  a2, d4
    bhi.s  CommandByteTokens_FillBufferLoop
    movem.l  (a7)+, d4-d7/a5
    rts
CommandByteTokens_RepeatByte:
    andi.w  #0x1F, d5
    addq.w  #0x1, d5
    move.b  (a1)+, d6
CommandByteTokens_RepeatByteLoop:
    move.b  d6, (a2)+
    dbra  d5, CommandByteTokens_RepeatByteLoop
    bra.s  CommandByteTokens_CheckContinue
CommandByteTokens_PairOrAltRepeat:
    cmpi.b  #0x60, d5
    bcc.s  CommandByteTokens_RepeatByteAndLiteral
    andi.w  #0x1F, d5
    addq.w  #0x1, d5
    move.b  (a1)+, d6
    move.b  (a1)+, d7
CommandByteTokens_RepeatPairLoop:
    move.b  d6, (a2)+
    move.b  d7, (a2)+
    dbra  d5, CommandByteTokens_RepeatPairLoop
    bra.s  CommandByteTokens_CheckContinue
CommandByteTokens_RepeatByteAndLiteral:
    andi.w  #0x1F, d5
    addq.w  #0x1, d5
    move.b  (a1)+, d6
CommandByteTokens_RepeatByteAndLiteralLoop:
    move.b  d6, (a2)+
    move.b  (a1)+, (a2)+
    dbra  d5, CommandByteTokens_RepeatByteAndLiteralLoop
    bra.s  CommandByteTokens_CheckContinue

CommandBuffer_Clear:
    lea.l  CommandDecodeWorkBuffer.w, a5
    moveq  #0, d6
    moveq  #31, d7
CommandBuffer_ClearLoop:
    move.l  d6, (a5)+
    dbra  d7, CommandBuffer_ClearLoop
    rts

CommandBitstream_DecodeAndPack:
    bsr.s  CommandBitstream_DecodeCore
CommandNibbles_Pack:
    lea.l  CommandDecodeWorkBuffer.w, a5
    moveq  #3, d6
CommandNibbles_PackLoop:
    move.w  (a5)+, d7
    lsl.w  #0x4, d7
    add.w  (a5)+, d7
    lsl.w  #0x4, d7
    add.w  (a5)+, d7
    lsl.w  #0x4, d7
    add.w  (a5)+, d7
    swap  d7
    move.w  (a5)+, d7
    lsl.w  #0x4, d7
    add.w  (a5)+, d7
    lsl.w  #0x4, d7
    add.w  (a5)+, d7
    lsl.w  #0x4, d7
    add.w  (a5)+, d7
    move.l  d7, (a2)+
    move.w  (a5)+, d7
    lsl.w  #0x4, d7
    add.w  (a5)+, d7
    lsl.w  #0x4, d7
    add.w  (a5)+, d7
    lsl.w  #0x4, d7
    add.w  (a5)+, d7
    swap  d7
    move.w  (a5)+, d7
    lsl.w  #0x4, d7
    add.w  (a5)+, d7
    lsl.w  #0x4, d7
    add.w  (a5)+, d7
    lsl.w  #0x4, d7
    add.w  (a5)+, d7
    move.l  d7, (a2)+
    dbra  d6, CommandNibbles_PackLoop
    rts

CommandBitstream_DecodeCore:
    /* Callers keep D2=BitCount, D3=BitReservoir, A4=CommandDecodeWorkBuffer+$80
     * live across tiles, eliminating per-tile 8-reg MOVEM and RAM reloads.
     * Preserves D0, D1, A0, A2, A3, A4, A6; updates A1, D2, D3; trashes D4-D7/A5. */
    lea.l  CommandDecodeWorkBuffer.w, a5
CommandBitstream_DecodeNextGroup:
    subq.w  #0x5, d2
    bgt.s  CommandBitstream_HaveFiveBits
    beq.s  CommandBitstream_RefillExactFiveBits
    move.w  d2, d7
    addq.w  #0x5, d2
    lsl.l  d2, d3
    move.w  (a1)+, d3
    neg.w  d7
    lsl.l  d7, d3
    addi.w  #0xB, d2
    move.l  d3, d7
    swap  d7
    bra.s  CommandBitstream_DecodeSeed
CommandBitstream_RefillExactFiveBits:
    moveq  #16, d2
    rol.w  #0x5, d3
    move.w  d3, d7
    move.w  (a1)+, d3
    bra.s  CommandBitstream_DecodeSeed
CommandBitstream_HaveFiveBits:
    rol.w  #0x5, d3
    move.w  d3, d7
CommandBitstream_DecodeSeed:
    andi.w  #0x1F, d7
    lsr.w  #0x1, d7
    bcs.s  CommandBitstream_DecodeSparseSeed
    move.w  d7, d4
    move.w  d4, (a5)+
    move.w  d4, d5
    ori.w  #0x8000, d5
    bra.s  CommandBitstream_DecodeRunLength
CommandBitstream_DecodeSparseSeed:
    move.w  d7, d4
    move.w  d4, (a5)+
    move.w  d4, d5
    bset  #0xF, d5
    moveq  #0, d6
CommandBitstream_ReadPlacementCode:
    subq.w  #0x2, d2
    bgt.s  CommandBitstream_HaveTwoBits
    beq.s  CommandBitstream_RefillExactTwoBits
    moveq  #15, d2
    add.w  d3, d3
    move.w  (a1)+, d3
    addx.w  d3, d3
    move.w  d3, d7
    addx.w  d7, d7
    bra.s  CommandBitstream_ClassifyPlacement
CommandBitstream_RefillExactTwoBits:
    moveq  #16, d2
    rol.w  #0x2, d3
    move.w  d3, d7
    move.w  (a1)+, d3
    bra.s  CommandBitstream_ClassifyPlacement
CommandBitstream_HaveTwoBits:
    rol.w  #0x2, d3
    move.w  d3, d7
CommandBitstream_ClassifyPlacement:
    andi.w  #0x3, d7
    beq.s  CommandBitstream_ReadPlacementExtension
    addq.w  #0x6, d7
    add.w  d7, d7
    add.w  d7, d6
    move.w  d5, CommandBitstream_SeedSlotOffset(a5, d6.w)
    bra.s  CommandBitstream_ReadPlacementCode
CommandBitstream_ReadPlacementExtension:
    subq.w  #0x1, d2
    bne.s  CommandBitstream_ReadSecondExtension
    moveq  #16, d2
    add.w  d3, d3
    move.w  (a1)+, d3
    roxr.w  #0x1, d3
CommandBitstream_ReadSecondExtension:
    addx.w  d3, d3
    bcc.s  CommandBitstream_DecodeRunLength
    subq.w  #0x1, d2
    bne.s  CommandBitstream_ReadThirdExtension
    moveq  #16, d2
    add.w  d3, d3
    move.w  (a1)+, d3
    roxr.w  #0x1, d3
CommandBitstream_ReadThirdExtension:
    addx.w  d3, d3
    bcs.s  CommandBitstream_StoreFarPlacement
    addi.w  #0xC, d6
    move.w  d5, CommandBitstream_SeedSlotOffset(a5, d6.w)
    bra.s  CommandBitstream_ReadPlacementCode
CommandBitstream_StoreFarPlacement:
    addi.w  #0x14, d6
    move.w  d5, CommandBitstream_SeedSlotOffset(a5, d6.w)
    bra.s  CommandBitstream_ReadPlacementCode
CommandBitstream_DecodeRunLength:
    moveq  #0, d7
    moveq  #1, d6
CommandBitstream_ReadRunPrefix:
    addq.w  #0x1, d7
    add.w  d6, d6
    subq.w  #0x1, d2
    bne.s  CommandBitstream_ContinueRunPrefix
    moveq  #16, d2
    add.w  d3, d3
    bcc.s  CommandBitstream_RefillRunPrefixNoCarry
    move.w  (a1)+, d3
    bra.s  CommandBitstream_ReadRunPrefix
CommandBitstream_RefillRunPrefixNoCarry:
    move.w  (a1)+, d3
    bra.s  CommandBitstream_ReadRunValue
CommandBitstream_ContinueRunPrefix:
    add.w  d3, d3
    bcs.s  CommandBitstream_ReadRunPrefix
CommandBitstream_ReadRunValue:
    sub.w  d7, d2
    bgt.s  CommandBitstream_HaveRunBits
    beq.s  CommandBitstream_RefillExactRunBits
    swap  d3
    clr.w  d3
    swap  d3
    add.w  d7, d2
    lsl.l  d2, d3
    move.w  (a1)+, d3
    sub.w  d2, d7
    lsl.l  d7, d3
    moveq  #16, d2
    sub.w  d7, d2
    move.l  d3, d7
    swap  d7
    bra.s  CommandBitstream_ExpandRun
CommandBitstream_RefillExactRunBits:
    moveq  #16, d2
    swap  d3
    clr.w  d3
    rol.l  d7, d3
    move.w  d3, d7
    move.w  (a1)+, d3
    bra.s  CommandBitstream_ExpandRun
CommandBitstream_HaveRunBits:
    swap  d3
    clr.w  d3
    rol.l  d7, d3
    move.w  d3, d7
    swap  d3
CommandBitstream_ExpandRun:
    add.w  d7, d6
    subq.w  #0x3, d6
    bcs.s  CommandBitstream_CheckOutputComplete
CommandBitstream_ExpandRunLoop:
    move.w  (a5), d7
    bpl.s  CommandBitstream_StoreRunValue
    move.b  d7, d4
CommandBitstream_StoreRunValue:
    move.w  d4, (a5)+
    dbra  d6, CommandBitstream_ExpandRunLoop
CommandBitstream_CheckOutputComplete:
    cmpa.l  a4, a5
    bcs.w  CommandBitstream_DecodeNextGroup
    rts

CommandNibbles_WriteVdp:
    /* Uses A2 for VDP_Control/VDP_Data so A4 ($FFFFB480) stays live across tiles. */
    lea.l  VDP_Control.l, a2
    move.w  sr, -(a7)
    move.w  #0x2700, sr
    move.w  #VDP_AutoIncrement_2, (a2)
    moveq  #0, d7
    move.l  a3, d6
    move.w  d6, d7
    lsl.l  #0x2, d7
    lsr.w  #0x2, d7
    ori.w  #VDP_CommandFirstWord_Write, d7
    swap  d7
    move.l  d7, (a2)
    lea.l  CommandNibbles_VdpTileByteStride(a3), a3
    lea.l  VDP_Data.l, a2
    lea.l  CommandDecodeWorkBuffer.w, a5
    moveq  #3, d6
CommandNibbles_WriteVdpLoop:
    move.w  (a5)+, d7
    lsl.w  #0x4, d7
    add.w  (a5)+, d7
    lsl.w  #0x4, d7
    add.w  (a5)+, d7
    lsl.w  #0x4, d7
    add.w  (a5)+, d7
    swap  d7
    move.w  (a5)+, d7
    lsl.w  #0x4, d7
    add.w  (a5)+, d7
    lsl.w  #0x4, d7
    add.w  (a5)+, d7
    lsl.w  #0x4, d7
    add.w  (a5)+, d7
    move.l  d7, (a2)
    move.w  (a5)+, d7
    lsl.w  #0x4, d7
    add.w  (a5)+, d7
    lsl.w  #0x4, d7
    add.w  (a5)+, d7
    lsl.w  #0x4, d7
    add.w  (a5)+, d7
    swap  d7
    move.w  (a5)+, d7
    lsl.w  #0x4, d7
    add.w  (a5)+, d7
    lsl.w  #0x4, d7
    add.w  (a5)+, d7
    lsl.w  #0x4, d7
    add.w  (a5)+, d7
    move.l  d7, (a2)
    dbra  d6, CommandNibbles_WriteVdpLoop
    move.w  (a7)+, sr
    rts

/*
 * Queue one blocking command-list VRAM chunk.
 *
 * @input A2 source bytes
 * @input A3.w VRAM destination
 * @input D1.w even byte length
 * @input D1.l must have a zero upper word for the source increment
 * @output A2 advanced by D1.l
 * @output A3 advanced by signed D1.w (D1 itself is preserved)
 * @trash D6-D7 A5
 * @preserve D0-D5 A0-A1 A4 A6
 * @effect Reverse-build 16 queue bytes, publish cursor and set pending latch
 * @note Save/restore SR around publication, including CCR/X. No capacity check.
 *       Zero length encodes zero DMA words (not a no-op). Normal chunks <=$200.
 *       VBlank acknowledges after drain and Z80 release, not at enqueue time.
 */
CommandDmaQueue_EnqueueChunk:
    move.w  sr, -(a7)
    move.w  #0x2700, sr
    movea.w  VdpDmaQueue_Cursor.w, a5
    move.w  a3, d7
    rol.w  #0x2, d7
    andi.w  #0x3, d7
    ori.w  #VDP_CommandSecondWord_Dma, d7
    move.w  d7, -(a5)
    move.w  a3, d7
    andi.w  #VDP_CommandAddressLowMask, d7
    ori.w  #VDP_CommandFirstWord_Write, d7
    move.w  d7, -(a5)
    move.l  a2, d7
    andi.l  #0xFFFFFF, d7
    lsr.l  #0x1, d7
    move.w  #VDP_RegCommand_DmaSourceLow, d6
    move.b  d7, d6
    move.w  d6, -(a5)
    lsr.l  #0x8, d7
    move.w  #VDP_RegCommand_DmaSourceMid, d6
    move.b  d7, d6
    move.w  d6, -(a5)
    lsr.l  #0x8, d7
    move.w  #VDP_RegCommand_DmaSourceHigh, d6
    move.b  d7, d6
    move.w  d6, -(a5)
    move.w  #VDP_AutoIncrement_2, -(a5)
    move.w  d1, d7
    lsr.w  #0x1, d7
    move.w  #VDP_RegCommand_DmaLengthLow, d6
    move.b  d7, d6
    move.w  d6, -(a5)
    lsr.w  #0x8, d7
    move.w  #VDP_RegCommand_DmaLengthHigh, d6
    move.b  d7, d6
    move.w  d6, -(a5)
    adda.l  d1, a2
    adda.w  d1, a3
    move.b  #CommandDma_Pending, CommandDmaTransferPending.w
    move.w  a5, VdpDmaQueue_Cursor.w
    move.w  (a7)+, sr
    rts
/*
 * Unrooted nonblocking alternative; unlike EnqueueChunk it does not mask SR
 * or set the pending latch, and only consumes the source's length header.
 * @input A0 length-prefixed source
 * @input D0.w VRAM destination
 * @output A0 payload start
 * @output D0.w destination + payload byte length
 * @trash D1-D2 A1
 * @preserve D3-D7 A2-A6
 * @effect One 16-byte queue record and published queue cursor; no port writes
 * @note Caller must serialize publication; CCR/X unspecified, upper SR unchanged.
 */
CommandDmaQueue_EnqueueLengthPrefixedTransfer_Unreferenced:
    movea.w  VdpDmaQueue_Cursor.w, a1
    move.w  d0, -(a7)
    move.w  d0, d2
    rol.w  #0x2, d2
    andi.w  #0x3, d2
    ori.w  #VDP_CommandSecondWord_Dma, d2
    move.w  d2, -(a1)
    andi.w  #VDP_CommandAddressLowMask, d0
    ori.w  #VDP_CommandFirstWord_Write, d0
    move.w  d0, -(a1)
    move.w  (a0)+, d1
    add.w  d1, (a7)
    move.l  a0, d0
    andi.l  #0xFFFFFF, d0
    lsr.l  #0x1, d0
    move.w  #VDP_RegCommand_DmaSourceLow, d2
    move.b  d0, d2
    move.w  d2, -(a1)
    lsr.l  #0x8, d0
    move.w  #VDP_RegCommand_DmaSourceMid, d2
    move.b  d0, d2
    move.w  d2, -(a1)
    lsr.l  #0x8, d0
    move.w  #VDP_RegCommand_DmaSourceHigh, d2
    move.b  d0, d2
    move.w  d2, -(a1)
    move.w  #VDP_AutoIncrement_2, -(a1)
    lsr.w  #0x1, d1
    move.w  #VDP_RegCommand_DmaLengthLow, d2
    move.b  d1, d2
    move.w  d2, -(a1)
    lsr.w  #0x8, d1
    move.w  #VDP_RegCommand_DmaLengthHigh, d2
    move.b  d1, d2
    move.w  d2, -(a1)
    move.w  (a7)+, d0
    move.w  a1, VdpDmaQueue_Cursor.w
    rts

/*
 * Top-level scene reset stages the default VDP cache and selects the fixed
 * display/record/frame reset groups. Unlike StageEntry_PrepareTransition, it
 * also clears the $80-byte selection/route block and both full player blocks.
 * @input Supervisor state and exclusive VDP/controller port access
 * @output D0.l zero
 * @output D1.w $FFFF; upper word follows controller polling
 * @output A0.l $FFFFA800, exclusive final player-block clear end
 * @trash D0-D3 D7 A0-A3
 * @preserve D4-D6 A4-A6
 * @effect Stages the default VDP cache, clears map/camera/scene workspace,
 *         base records and pools, RAM SAT/frame/queue bookkeeping and VRAM
 *         $0000..$F680 exclusively plus VSRAM. Loads startup RAM palettes,
 *         samples pads, installs empty DMA cursors/default scroll sources,
 *         clears selection/routes and both full $200-byte player blocks.
 * @note VSRAM clear forces SR=$2300. Controllers are sampled, not merely
 *       zeroed; pending DMA is discarded by empty cursor installation. Line
 *       scroll arrays, HUD RAM shadow and the installed H-Int code survive.
 *       Final A0=$FFFFA800,D0=0,D1.w=$FFFF; NZVC=$4,X from polling.
 */
SceneRuntime_Reset:
    bsr.w  VdpRegisterCache_LoadDefault
    bsr.w  DisplayAndSceneBuffers_Clear
    bsr.w  GameplayRecordAndSpriteBuffers_Clear
    bsr.w  StartupPalette_Initialize
    bsr.w  CommandBufferAndVramTiles_Clear
    bsr.w  FrameAndInputBuffers_Initialize
    bsr.w  SceneSelectionState_Clear
    bsr.w  SceneFrameAndScratch_Clear
    bsr.w  SceneWorkspace8000_Clear
    bra.w  PlayerBlocks_ClearBoth
