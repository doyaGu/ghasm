/* MODULE OWNERSHIP */
/* @module sega_logo_effect $0201C2 $020686 */
/* @region m68k_code sega_logo_effect_entry $0201C2 $020298 */
/* @region pointer_table sega_logo_effect_phase_table $020298 $0202B0 */
/* @region m68k_code sega_logo_effect_reveal $0202B0 $0202D8 */
/* @region m68k_code sega_logo_effect_hold $0202D8 $0202F6 */
/* @region m68k_code sega_logo_effect_contract $0202F6 $020314 */
/* @region m68k_code sega_logo_effect_repeat $020314 $020340 */
/* @region m68k_code sega_logo_effect_finish $020340 $02035C */
/* @region m68k_code sega_logo_effect_idle $02035C $02035E */
/* @region m68k_code sega_logo_effect_safety_return $02035E $020360 */
/* @region m68k_code sega_logo_layout_builder $020360 $020400 */
/* @region structured_data sega_logo_tile_base_table $020400 $02041E */
/* @region structured_data sega_logo_step_table $02041E $02043C */
/* @region m68k_code sega_logo_source_sampler $02043C $0204B4 */
/* @region pointer_table sega_logo_pixel_handler_table $0204B4 $0204C4 */
/* @region m68k_code sega_logo_pixel_handlers $0204C4 $0205D6 */
/* @region structured_data sega_logo_phase_delta_table $0205D6 $0205F2 */
/* @region structured_data sega_logo_destination_offset_table $0205F2 $02060E */
/* @region structured_data sega_logo_iteration_table $02060E $02062A */
/* @region structured_data sega_logo_vram_destination_table $02062A $020646 */
/* @region m68k_code sega_logo_palette_fade_update $020646 $020668 */
/* @region structured_data sega_logo_palette_level_table $020668 $020686 */
/* @external Art_SEGALogo $0D6050 */
/* @external PaletteFade_Step $0036A4 */
/* END MODULE OWNERSHIP */
/*
 * SEGA logo tile distortion and reveal effect.
 *
 * Precompute horizontal stretches of the 96x32 indexed logo; each call uploads
 * a fixed $5004 bytes, including untouched work-buffer tails. Animate native
 * tile layouts, symmetric scanline VScroll and line-zero palette fading.
 * VBlank uploads four 40-word rows; the state owns the final display teardown.
 */

    .section .rom.sega_logo_effect,"ax",@progbits

    .global SEGALogo_RenderDistortionFrame
    .global SEGALogo_InitializeEffectState
    .global SEGALogo_DisableEffect
    .global SEGALogo_UpdateEffectState

    .extern Art_SEGALogo
    .extern PaletteFade_Step

#include "../../gnu/hardware/vdp.inc"
    .include "../../gnu/game_ram.inc"
    .include "../../gnu/game/sega_logo.inc"

/* Generate the selected even frame 0..$1A; startup roots only 0..$18.
 * @trash D0-D7 A0-A4
 * @effect Horizontal samples write 56..160 tiles into shared RAM; fixed $5004-byte
 *         direct VRAM upload may wrap at $FFFF, then frame offset advances by 2.
 * @note A5/A6/SP retained. Nonzero command-control word holds all GP/RAM, CCR
 *       from TST with X retained. Active path forces SR=$2300; CCR from final ADDQ.
 *       Fourteen unchecked parameter rows; upload preserves stale/padding bytes.
 */
SEGALogo_RenderDistortionFrame:
/*
 * Two horizontal samples form each output byte; all 32 source rows are copied.
 */
    tst.w  CommandInterpreterControl.w
    bne.w  SEGALogo_RenderDistortionFrameReturn
    bsr.w  SEGALogo_LoadFrameParameters
SEGALogo_GenerateTileBufferLoop:
    bsr.w  SEGALogo_ComputeHorizontalSamples
    bsr.w  SEGALogo_SelectSourcePixels
    bsr.w  SEGALogo_DispatchPixelMerge
    lea.l  SEGALogo_PackedByteCursorStep(a4), a4
    move.w  a4, d0
    move.w  d0, d1
    andi.w  #0x3, d0
    asl.w  #0x3, d1
    andi.w  #0xFFE0, d1
    or.w  d1, d0
    andi.l  #0xFFFF, d0
    addi.l  #SEGALogoTileWorkBuffer, d0
    movea.l  d0, a2
    dbra  d7, SEGALogo_GenerateTileBufferLoop
    movea.l  #SEGALogo_VRAMDestinationTable, a0
    move.w  SegaLogoEffectFrameIndex.w, d0
    move.w  (a0, d0.w), d0
    move.w  #SEGALogo_TileUploadLastLongword, d1
    move.w  d0, d2
    rol.w  #0x2, d2
    andi.w  #0x3, d2
    swap  d0
    andi.l  #0x3FFF0000, d0
    ori.l  #0x40000000, d0
    move.w  d2, d0
    move.w  #0x2700, sr
    lea.l  VDP_Data.l, a1
    lea.l  VDP_Control.l, a2
    move.w  #VDP_AutoIncrement_2, (a2)
    movea.l  #SEGALogoTileWorkBuffer, a0
    move.l  d0, (a2)
SEGALogo_UploadTileBufferLoop:
    move.l  (a0)+, (a1)
    dbra  d1, SEGALogo_UploadTileBufferLoop
    move.w  #0x2300, sr
    addq.w  #0x2, SegaLogoEffectFrameIndex.w
SEGALogo_RenderDistortionFrameReturn:
    rts
/* @preserve D0-D7 A0-A6
 * @effect Enable VBlank plane-row upload; frame/phase zero, secondary VScroll $70.
 * @note SP/upper SR/X retained; NZVC=0 from final MOVE.W. No ports or queue.
 */
SEGALogo_InitializeEffectState:
/*
 * Seed the effect frame/state words and the associated H-Int parameter.
 */
    move.w  #0x2, SegaLogoEffectActive.w
    move.w  #0x0, SegaLogoEffectFrameIndex.w
    move.w  #SEGALogo_Phase_Reveal, SegaLogoEffectStateOffset.w
    move.w  #0x70, SEGALogo_VScrollWorkBuffer_FirstEntry.w
    rts
/* @preserve D0-D7 A0-A6
 * @effect Restore cached Mode1=$04/PlaneA=$30, disable row upload, zero secondary VScroll.
 * @note Does not clear work buffers/frame/phase or disable display/H-Int mode.
 *       SP/upper SR/X retained; NZVC=4. No ports or queue; the state finishes exit.
 */
SEGALogo_DisableEffect:
/*
 * Restore the normal interrupt parameters and release the effect state.
 */
    move.b  #VDP_Mode1_MegaDriveMode, VdpRegisterCache_Mode1Value.w
    move.b  #VDP_PlaneARegisterValue(0xC000), VdpRegisterCache_PlaneAValue.w
    move.w  #0x0, SegaLogoEffectActive.w
    move.w  #0x0, SEGALogo_VScrollWorkBuffer_FirstEntry.w
    rts
/* Unchecked phase 0/4/8/C/10/14, even frame 0..$1C in the applicable phase.
 * @trash D0 D1 D2 D3 D6 D7 A0 A1 A6
 * @effect Clear $144-byte plane staging, build four 12..40-column rows and 256
 *         symmetric VScroll words, update frame/phase/timer and selected palette.
 * @note A6 selects the live H-Int window ($9600/$9640/$9680), not local scratch.
 *       Idle still clears plane staging. D4/D5/A2-A5/SP/upper SR retained;
 *       CCR/X path-dependent. No local hardware or DMA writes.
 */
SEGALogo_UpdateEffectState:
/*
 * Clear the output work area and dispatch the six-stage reveal sequence.
 */
    bsr.w  SEGALogo_ClearEffectBuffer
    movea.w  SegaLogoEffectStateOffset.w, a0
    movea.l  SEGALogo_EffectPhaseTable(pc, a0.w), a0
    jmp  (a0)

SEGALogo_EffectPhaseTable:
    .4byte  SEGALogo_Reveal
    .4byte  SEGALogo_Hold
    .4byte  SEGALogo_Contract
    .4byte  SEGALogo_Repeat
    .4byte  SEGALogo_Finish
    .4byte  SEGALogo_Idle

SEGALogo_Reveal:
/*
 * Advance toward the original-width logo while reducing the palette fade.
 */
    movea.l  #SEGALogoScrollLayoutBase+0x40, a6
    bsr.w  SEGALogo_BuildScanlineLayout
    bsr.w  SEGALogo_UpdatePaletteFade
    addq.w  #0x2, SegaLogoEffectFrameIndex.w
    cmpi.w  #SEGALogo_FinalFrame, SegaLogoEffectFrameIndex.w
    bne.opt  SEGALogo_Reveal_Return
    addq.w  #0x4, SegaLogoEffectStateOffset.w
    move.w  #SEGALogo_HoldTicks, SEGALogo_HoldRepeatCountdown.w
SEGALogo_Reveal_Return:
    rts
SEGALogo_Hold:
/*
 * Hold the fully revealed logo for 120 updates.
 */
    movea.l  #SEGALogoScrollLayoutBase+0x40, a6
    bsr.w  SEGALogo_BuildScanlineLayout
    subq.w  #0x1, SEGALogo_HoldRepeatCountdown.w
    bne.opt  SEGALogo_Hold_Return
    addq.w  #0x4, SegaLogoEffectStateOffset.w
    move.w  #0x1, SEGALogo_HoldRepeatCountdown.w
SEGALogo_Hold_Return:
    rts
SEGALogo_Contract:
/*
 * Contract the sampled image back toward frame index $06.
 */
    movea.l  #SEGALogoScrollLayoutBase+0x80, a6
    bsr.opt  SEGALogo_BuildScanlineLayout
    subq.w  #0x2, SegaLogoEffectFrameIndex.w
    cmpi.w  #SEGALogo_ContractFrame, SegaLogoEffectFrameIndex.w
    bne.opt  SEGALogo_Contract_Return
    addq.w  #0x4, SegaLogoEffectStateOffset.w
SEGALogo_Contract_Return:
    rts
SEGALogo_Repeat:
/*
 * Counter 1 permits two expansion endpoints (0, then -1); negative exits.
 */
    movea.l  #SEGALogoScrollLayoutBase, a6
    bsr.opt  SEGALogo_BuildScanlineLayout
    addq.w  #0x2, SegaLogoEffectFrameIndex.w
    cmpi.w  #SEGALogo_FinalFrame, SegaLogoEffectFrameIndex.w
    bne.opt  SEGALogo_Repeat_Return
    subq.w  #0x1, SEGALogo_HoldRepeatCountdown.w
    bpl.opt  SEGALogo_RepeatExpansion
    addq.w  #0x4, SegaLogoEffectStateOffset.w
    rts
SEGALogo_RepeatExpansion:
    subq.w  #0x4, SegaLogoEffectStateOffset.w
SEGALogo_Repeat_Return:
    rts
SEGALogo_Finish:
/*
 * Contract to frame zero and leave a stable final layout.
 */
    movea.l  #SEGALogoScrollLayoutBase, a6
    bsr.opt  SEGALogo_BuildScanlineLayout
    bsr.w  SEGALogo_UpdatePaletteFade
    subq.w  #0x2, SegaLogoEffectFrameIndex.w
    bne.opt  SEGALogo_Finish_Return
    addq.w  #0x4, SegaLogoEffectStateOffset.w
SEGALogo_Finish_Return:
    rts
SEGALogo_Idle:
    rts

SEGALogo_EffectSafetyReturn:
/*
 * Unreferenced adjacent return retained as address-based code.
 */
    rts

SEGALogo_ClearEffectBuffer:
/*
 * Clear $144 bytes of the plane/tile work area at SEGALogoPlaneLayoutBuffer.
 */
    movea.l  #SEGALogoPlaneLayoutBuffer, a0
    moveq  #0, d0
    move.w  #SEGALogo_ClearPlaneLastLongword, d7
SEGALogo_ClearEffectBufferLoop:
    move.l  d0, (a0)+
    dbra  d7, SEGALogo_ClearEffectBufferLoop
    rts
SEGALogo_BuildScanlineLayout:
/*
 * Build 128 words on each side of the untouched scanline center. Frame offset
 * selects 40-frameOffset columns in each 40-word row; A6 chooses the H-Int window.
 */
    move.b  #VDP_Mode1_MegaDriveMode+VDP_Mode1_HIntEnabled, VdpRegisterCache_Mode1Value.w
    move.b  #0x0, VdpRegisterCache_HIntCounterValue.w
    move.b  #VDP_PlaneARegisterValue(0xE000), VdpRegisterCache_PlaneAValue.w
    move.w  SegaLogoEffectFrameIndex.w, d0
    movea.l  #SEGALogo_StepTable, a0
    move.w  (a0, d0.w), d0
    moveq  #0, d1
    moveq  #0, d2
    movea.l  #SEGALogoScanlineCenter, a0
    movea.l  #SEGALogoScanlineCenter, a1
    move.w  #0x7F, d7
SEGALogo_WriteSymmetricScrollLoop:
    suba.w  #0x2, a0
    add.w  d0, d1
    move.w  d1, d6
    lsr.w  #0x8, d6
    move.w  d6, (a0)
    adda.w  #0x2, a1
    sub.w  d0, d2
    move.w  d2, d6
    lsr.w  #0x8, d6
    move.w  d6, (a1)
    dbra  d7, SEGALogo_WriteSymmetricScrollLoop
    move.w  SegaLogoEffectFrameIndex.w, d0
    movea.l  #SEGALogo_TileBaseTable, a0
    move.w  (a0, d0.w), d7
    movea.l  #SEGALogoPlaneLayoutBuffer, a0
    adda.w  d0, a0
    movea.l  a0, a1
    move.w  #0x1C, d1
    sub.w  d0, d1
    addi.w  #0xB, d1
    move.w  #0x3, d3
SEGALogo_WritePlaneRowsLoop:
    move.w  d1, d2
SEGALogo_WritePlaneRowLoop:
    move.w  d7, (a0)+
    addq.w  #0x1, d7
    dbra  d2, SEGALogo_WritePlaneRowLoop
    adda.w  #SEGALogo_PlaneRowStride, a1
    movea.l  a1, a0
    dbra  d3, SEGALogo_WritePlaneRowsLoop
    rts

SEGALogo_TileBaseTable:
    .2byte  0x85B8,0x8520,0x8490,0x8408,0x8388,0x8310,0x82A0,0x8238
    .2byte  0x81D8,0x8180,0x8130,0x80E8,0x80A8,0x8070,0x8040

SEGALogo_StepTable:
    .2byte  0x00E0,0x00D0,0x00C0,0x00B0,0x00A0,0x0090,0x0080,0x0070
    .2byte  0x0060,0x0050,0x0040,0x0030,0x0020,0x0010,0x0000

SEGALogo_ComputeHorizontalSamples:
/*
 * Advance the Q8.8 phase twice to select successive horizontal source samples.
 */
    bsr.opt  SEGALogo_AdvanceHorizontalSample
    move.w  d0, d2
    bsr.opt  SEGALogo_AdvanceHorizontalSample
    move.w  d0, d3
    rts
SEGALogo_AdvanceHorizontalSample:
    add.w  d6, d5
    move.w  d5, d0
    move.w  d5, d1
    asr.w  #0x8, d0
    andi.w  #0x7, d0
    asr.w  #0x8, d1
    andi.w  #0xFFF8, d1
    or.w  d1, d0
    rts
SEGALogo_SelectSourcePixels:
/*
 * Convert the two horizontal samples into tile-byte pointers and select one of
 * four high/low-nibble merge handlers.
 */
    asr.w  #0x1, d2
    bcs.opt  SEGALogo_SelectOddFirstSample
    moveq  #0, d0
    bra.opt  SEGALogo_ResolveFirstSamplePointer
SEGALogo_SelectOddFirstSample:
    moveq  #4, d0
SEGALogo_ResolveFirstSamplePointer:
    move.w  d2, d1
    andi.l  #0x3, d2
    asl.w  #0x3, d1
    andi.w  #0xFFE0, d1
    or.w  d1, d2
    addi.l  #Art_SEGALogo, d2
    movea.l  d2, a0
    asr.w  #0x1, d3
    bcs.opt  SEGALogo_ResolveSecondSamplePointer
    addq.w  #0x8, d0
SEGALogo_ResolveSecondSamplePointer:
    move.w  d3, d1
    andi.l  #0x3, d3
    asl.w  #0x3, d1
    andi.w  #0xFFE0, d1
    or.w  d1, d3
    addi.l  #Art_SEGALogo, d3
    movea.l  d3, a1
    rts
SEGALogo_DispatchPixelMerge:
    move.w  #0x3, d2
    movea.w  d0, a3
    movea.l  SEGALogo_PixelHandlerTable(pc, a3.w), a3
    jmp  (a3)

SEGALogo_PixelHandlerTable:
    .4byte  SEGALogo_MergeHighLowNibbles /* first even, second odd */
    .4byte  SEGALogo_MergeShiftedHighLowNibbles /* first odd, second odd */
    .4byte  SEGALogo_MergeHighShiftedLowNibbles /* first even, second even */
    .4byte  SEGALogo_MergeShiftedNibbles /* first odd, second even */

SEGALogo_MergeHighLowNibbles:
/*
 * The four handlers differ only in which nibble is selected from each
 * sampled source byte. Each writes four groups of eight rows (32 output bytes).
 */
    move.w  #0x7, d3
SEGALogo_MergeHighLowPixelLoop:
    move.b  (a0), d0
    andi.w  #0xF0, d0
    move.b  (a1), d1
    andi.w  #0xF, d1
    or.w  d1, d0
    move.b  d0, (a2)
    lea.l  SEGALogo_TileRowBytes(a0), a0
    lea.l  SEGALogo_TileRowBytes(a1), a1
    lea.l  SEGALogo_TileRowBytes(a2), a2
    dbra  d3, SEGALogo_MergeHighLowPixelLoop
    adda.l  #0x160, a0
    adda.l  #0x160, a1
    adda.w  d4, a2
    dbra  d2, SEGALogo_MergeHighLowNibbles
    rts
SEGALogo_MergeShiftedHighLowNibbles:
    move.w  #0x7, d3
SEGALogo_MergeShiftedHighLowPixelLoop:
    move.b  (a0), d0
    asl.w  #0x4, d0
    move.b  (a1), d1
    andi.w  #0xF, d1
    or.w  d1, d0
    move.b  d0, (a2)
    lea.l  SEGALogo_TileRowBytes(a0), a0
    lea.l  SEGALogo_TileRowBytes(a1), a1
    lea.l  SEGALogo_TileRowBytes(a2), a2
    dbra  d3, SEGALogo_MergeShiftedHighLowPixelLoop
    adda.l  #0x160, a0
    adda.l  #0x160, a1
    adda.w  d4, a2
    dbra  d2, SEGALogo_MergeShiftedHighLowNibbles
    rts
SEGALogo_MergeHighShiftedLowNibbles:
    move.w  #0x7, d3
SEGALogo_MergeHighShiftedLowPixelLoop:
    move.b  (a0), d0
    andi.w  #0xF0, d0
    move.b  (a1), d1
    lsr.w  #0x4, d1
    andi.w  #0xF, d1
    or.w  d1, d0
    move.b  d0, (a2)
    lea.l  SEGALogo_TileRowBytes(a0), a0
    lea.l  SEGALogo_TileRowBytes(a1), a1
    lea.l  SEGALogo_TileRowBytes(a2), a2
    dbra  d3, SEGALogo_MergeHighShiftedLowPixelLoop
    adda.l  #0x160, a0
    adda.l  #0x160, a1
    adda.w  d4, a2
    dbra  d2, SEGALogo_MergeHighShiftedLowNibbles
    rts
SEGALogo_MergeShiftedNibbles:
    move.w  #0x7, d3
SEGALogo_MergeShiftedPixelLoop:
    move.b  (a0), d0
    asl.w  #0x4, d0
    move.b  (a1), d1
    lsr.w  #0x4, d1
    andi.w  #0xF, d1
    or.w  d1, d0
    move.b  d0, (a2)
    lea.l  SEGALogo_TileRowBytes(a0), a0
    lea.l  SEGALogo_TileRowBytes(a1), a1
    lea.l  SEGALogo_TileRowBytes(a2), a2
    dbra  d3, SEGALogo_MergeShiftedPixelLoop
    adda.l  #0x160, a0
    adda.l  #0x160, a1
    adda.w  d4, a2
    dbra  d2, SEGALogo_MergeShiftedNibbles
    rts
SEGALogo_LoadFrameParameters:
/*
 * Resolve fixed-point phase, destination stride, and iteration count for
 * the current even frame index.
 */
    move.w  SegaLogoEffectFrameIndex.w, d0
    moveq  #0, d5
    movea.l  #SEGALogoTileWorkBuffer, a2
    movea.w  #0x0, a4
    movea.l  #SEGALogo_PhaseDeltaTable, a0
    move.w  (a0, d0.w), d6
    sub.w  d6, d5
    movea.l  #SEGALogo_DestinationOffsetTable, a0
    move.w  (a0, d0.w), d4
    movea.l  #SEGALogo_IterationTable, a0
    move.w  (a0, d0.w), d7
    rts

SEGALogo_PhaseDeltaTable:
    .2byte  0x00DB,0x00C0,0x00AA,0x0099,0x008B,0x0080,0x0076,0x006D
    .2byte  0x0066,0x0060,0x005A,0x0055,0x0050,0x004C

SEGALogo_DestinationOffsetTable:
    .2byte  0x01A0,0x01E0,0x0220,0x0260,0x02A0,0x02E0,0x0320,0x0360
    .2byte  0x03A0,0x03E0,0x0420,0x0460,0x04A0,0x04E0

SEGALogo_IterationTable:
    .2byte  0x0037,0x003F,0x0047,0x004F,0x0057,0x005F,0x0067,0x006F
    .2byte  0x0077,0x007F,0x0087,0x008F,0x0097,0x009F

SEGALogo_VRAMDestinationTable:
    .2byte  0x0E00,0x1500,0x1D00,0x2600,0x3000,0x3B00,0x4700,0x5400
    .2byte  0x6200,0x7100,0x8100,0x9200,0xA400,0xB700

SEGALogo_UpdatePaletteFade:
/*
 * Recompute palette line zero from target with a -7..0 channel-level offset.
 * The shared palette service does not write scroll, CRAM, ports or a DMA queue.
 */
    move.w  SegaLogoEffectFrameIndex.w, d0
    movea.l  #SEGALogo_PaletteLevelTable, a0
    move.w  (a0, d0.w), PaletteEffectLine0Value.w
    move.w  #PaletteEffect_Line0, PaletteEffectLineMask.w
    move.w  #PaletteEffect_AllChannels, PaletteEffectStep.w
    jmp  PaletteFade_Step.l

SEGALogo_PaletteLevelTable:
    .2byte  0xFFF9,0xFFF9,0xFFFA,0xFFFB,0xFFFB,0xFFFC,0xFFFC,0xFFFD
    .2byte  0xFFFD,0xFFFE,0xFFFE,0xFFFF,0xFFFF,0x0000,0x0000
