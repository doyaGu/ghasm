/* MODULE OWNERSHIP */
/* @module treasure_logo_support $062D78 $06359C */
/* @region m68k_code treasure_logo_rom_support $062D78 $062F7A */
/* @region m68k_code treasure_logo_ram_renderer_code $062F7A $0632E0 */
/* @region m68k_code treasure_logo_ram_left_jump_table $0632E0 $0632F2 */
/* @region m68k_code treasure_logo_ram_right_jump_table $0632F2 $063304 */
/* @region m68k_code treasure_logo_ram_renderer_tail $063304 $063366 */
/* @region m68k_code treasure_logo_build_sine_table $063366 $0633B0 */
/* @region m68k_code treasure_logo_setup $0633B0 $0633DE */
/* @region structured_data treasure_logo_command_list $0633DE $063408 */
/* @region m68k_code treasure_logo_vdp_setup $063408 $063458 */
/* @region structured_data treasure_logo_vdp_templates $063458 $06347C */
/* @region m68k_code treasure_logo_frame_submission $06347C $063500 */
/* @region structured_data treasure_logo_sprite_records $063500 $06359C */
/* @external ImmediateCommandInterpreter_Run $0022DE */
/* @external StageEntry_PrepareTransition $002A12 */
/* @external SineTable $02977C */
/* @external TreasureLogoResource_MainTiles_VRAM6000 $063800 */
/* @external TreasureLogoResource_Tiles_VRAM9000 $080000 */
/* @external TreasureLogoResource_Tiles_VRAM9200 $0800CA */
/* @external TreasureLogoResource_Tiles_VRAM9400 $0801C4 */
/* @external TreasureLogoResource_Tiles_VRAM9600 $0802B2 */
/* END MODULE OWNERSHIP */
/*
 * Treasure logo palette, geometry, RAM renderer, VDP, and sprite support.
 *
 * The rasterizer is stored at ROM $062F7A but copied to $FFFF2000 before use.
 * Labels in that region therefore use their execution addresses.  The final
 * copied longword overlaps the first four bytes of the ROM-only sine-table
 * initializer at $063366; runtime_copies.toml records this intentional overlay.
 * Per-polygon edge coverage becomes tile pixels and a 64-column plane. Uniform
 * fills use resident tiles 0..15; generated tiles begin at VRAM $0200. The
 * static logo uses five resource streams and 26 compact sprite records.
 */

/* @gnu_section .rom.treasure_logo_support.head VMA=0x00062D78 LMA=0x062D78 SIZE=0x202 */
/* @gnu_lma_symbol TreasureLogo_RAMRenderer_ROMStart .rom.treasure_logo_support.ram */
    .section .rom.treasure_logo_support.head,"ax",@progbits

    .global TreasureLogo_BlendPaletteUpdates
    .global TreasureLogo_BlendPaletteParameters
    .global TreasureLogo_BlendPaletteLine
    .global TreasureLogo_TransformRecordList
    .global TreasureLogo_BuildRasterWorkLists
    .global TreasureLogo_CopyRecordWords
    .global TreasureLogo_LookupSineCosine
    .global TreasureLogo_ClearPlaneBuffer
    .global TreasureLogo_SubmitPlaneBuffer
    .global TreasureLogo_BuildSpriteTable
    .global TreasureLogo_Setup

    .extern ImmediateCommandInterpreter_Run
    .extern StageEntry_PrepareTransition
    .extern SineTable
    .extern TreasureLogo_RAMRenderer_ROMStart
    .extern TreasureLogoResource_MainTiles_VRAM6000
    .extern TreasureLogoResource_Tiles_VRAM9000
    .extern TreasureLogoResource_Tiles_VRAM9200
    .extern TreasureLogoResource_Tiles_VRAM9400
    .extern TreasureLogoResource_Tiles_VRAM9600

    .include "../../gnu/game_ram.inc"
    .include "../../gnu/game/treasure_logo.inc"
#include "../../gnu/hardware/vdp.inc"

    .equ CramMask_Red, 0x00F
    .equ CramMask_Green, 0x0F0
    .equ CramMask_Blue, 0xF00
    .equ LogoFill_NibbleMask, 0xF

/*
 * The renderer is assembled for $FFFF2000 but stored at ROM $062F7A.  This
 * trampoline is called before/independently of the copied image, so its ROM
 * storage address needs a distinct symbol from TreasureLogo_RAM_EntryTrampoline.
 */

/* @input A1 offset/source list
 * @input A2 output palette
 * @input A3 target palette
 * @input D4 signed factor (low nine bits used)
 * @trash D0-D6 A1
 * @preserve D7 A0 A2-A6
 * @effect Writes selected palette words through A2; reads targets through A3.
 * @note SP balanced, upper SR retained; CCR path-dependent, final N=1.
 */
TreasureLogo_BlendPaletteUpdates:
/*
 * A1: (palette byte offset, source color) pairs; any negative offset ends.
 * A3 supplies target colors; A2 is the output palette; D4.w is masked to $1FF.
 */
    andi.w  #0x1FF, d4
TreasureLogo_BlendPaletteUpdatesLoop:
    move.w  (a1)+, d5
    bmi.s  TreasureLogo_BlendPaletteUpdatesReturn
    move.w  (a3, d5.w), d3
    bsr.s  TreasureLogo_BlendPaletteColor
    bra.s  TreasureLogo_BlendPaletteUpdatesLoop
TreasureLogo_BlendPaletteUpdatesReturn:
    rts
/* @input A1 offset/target/source record
 * @input A2 output palette
 * @input D4 signed factor
 * @trash D0-D3 D5-D6 A1
 * @preserve D4 D7 A0 A2-A6
 * @effect Writes one palette word through A2, consumes three words from A1.
 * @note SP balanced, upper SR retained; CCR follows the written color, X is arithmetic.
 */
TreasureLogo_BlendPaletteParameters:
/*
 * A1: palette byte offset, target color, source color (three words).
 * A2 is the output palette; D4.w is a signed factor and is not masked here.
 */
    move.w  (a1)+, d5
    move.w  (a1)+, d3
TreasureLogo_BlendPaletteColor:
/*
 * Per nibble: target + ((source-target)*D4 >> 8), then mask that nibble.
 * MULS/word wrapping are intentional; factors above 256 extrapolate.
 */
    move.w  (a1)+, d6
    move.w  #CramMask_Red, d2
    bsr.s  TreasureLogo_BlendColorChannel
    move.w  d0, -(a7)
    move.w  #CramMask_Green, d2
    bsr.s  TreasureLogo_BlendColorChannel
    or.w  d0, (a7)
    move.w  #CramMask_Blue, d2
    bsr.s  TreasureLogo_BlendColorChannel
    or.w  (a7)+, d0
    move.w  d0, (a2, d5.w)
    rts
TreasureLogo_BlendColorChannel:
    move.w  d6, d0
    and.w  d2, d0
    move.w  d3, d1
    and.w  d2, d1
    sub.w  d1, d0
    muls.w  d4, d0
    lsr.l  #0x8, d0
    add.w  d1, d0
    and.w  d2, d0
    rts
/* @input A1 sixteen source colors
 * @input A2 output palette line
 * @input D3 target color
 * @input D4 factor (low nine bits used)
 * @trash D0-D2 D4-D6 A1
 * @preserve D3 D7 A0 A2-A6
 * @effect Consumes 16 source colors at A1, writes 32 bytes at A2; D3.w is the
 *         factor-zero color and the source is reached at factor 256.
 * @note SP balanced, upper SR retained; final CCR=$04 (no X).
 */
TreasureLogo_BlendPaletteLine:
/*
 * Blend all sixteen colors in one palette line.
 */
    clr.w  d5
    andi.w  #0x1FF, d4
TreasureLogo_BlendPaletteLineLoop:
    bsr.s  TreasureLogo_BlendPaletteColor
    addq.w  #0x2, d5
    cmpi.w  #0x20, d5
    bcs.s  TreasureLogo_BlendPaletteLineLoop
    rts
/* @input A1 output screen records
 * @input A4 counted vertex stream
 * @trash D0-D7 A0-A1 A4
 * @preserve A2-A3 A5-A6
 * @effect Writes ProjectedCount and 8*(count+1) bytes through A1; no hardware.
 * @note SP balanced, upper SR retained; final NZVC=$4, X depends on projection.
 */
TreasureLogo_TransformRecordList:
/*
 * A4: count-minus-one + 6-byte XYZ records; a negative mode word instead
 * selects a second count word + angle/radius/Z records. A1 receives
 * depth/X/Y/flags records and an 8-byte zero tail; ProjectedCount is separate.
 * Rejected points are
 * {$FFFF,0,0,0}. Counts and buffer capacities are caller-owned.
 * BiasX/BiasY are overlapping longs; changing DepthBias changes BiasY too.
 */
    move.w  TreasureLogo_AngleXY.w, d0
    jsr  TreasureLogo_LookupSineCosine.l
    move.w  d0, d6
    swap  d6
    move.w  d1, d6
    move.w  TreasureLogo_AngleYZ.w, d0
    jsr  TreasureLogo_LookupSineCosine.l
    move.w  d0, d7
    swap  d7
    move.w  d1, d7
    move.w  (a4)+, d2
    bmi.s  TreasureLogo_BeginPolarRecordTransform
    move.w  d2, TreasureLogo_ProjectedCount.w
    addq.w  #0x1, TreasureLogo_ProjectedCount.w
TreasureLogo_TransformCartesianRecordsLoop:
    move.w  (a4)+, d4
    move.w  d4, d5
    muls.w  d6, d4
    add.l  d4, d4
    swap  d6
    muls.w  d6, d5
    add.l  d5, d5
    move.w  (a4)+, d0
    move.w  d0, d1
    muls.w  d6, d0
    add.l  d0, d0
    swap  d6
    muls.w  d6, d1
    add.l  d1, d1
    add.l  d0, d4
    sub.l  d1, d5
    bsr.w  TreasureLogo_AppendTransformedPoint
    dbra  d2, TreasureLogo_TransformCartesianRecordsLoop
    clr.l  (a1)+
    clr.l  (a1)+
    rts
TreasureLogo_BeginPolarRecordTransform:
    move.w  (a4)+, d2
    move.w  d2, TreasureLogo_ProjectedCount.w
    addq.w  #0x1, TreasureLogo_ProjectedCount.w
    move.w  TreasureLogo_AngleYZ.w, d0
    jsr  TreasureLogo_LookupSineCosine.l
    move.w  d0, d6
    move.w  d1, d7
TreasureLogo_TransformPolarRecordsLoop:
    move.w  (a4)+, d0
    sub.w  TreasureLogo_AngleXY.w, d0
    jsr  TreasureLogo_LookupSineCosine.l
    move.w  d1, d5
    move.w  (a4)+, d4
    muls.w  d4, d5
    muls.w  d0, d4
    bsr.w  TreasureLogo_AppendTransformedPoint
    dbra  d2, TreasureLogo_TransformPolarRecordsLoop
    clr.l  (a1)+
    clr.l  (a1)+
    rts
TreasureLogo_AppendTransformedPoint:
/*
 * Project one transformed point and append depth, X, Y, and flags.
 */
    swap  d5
    move.w  d5, d3
    muls.w  d7, d5
    add.l  d5, d5
    swap  d7
    muls.w  d7, d3
    add.l  d3, d3
    move.w  (a4)+, d0
    move.w  d0, d1
    muls.w  d7, d0
    add.l  d0, d0
    sub.l  d5, d0
    swap  d7
    muls.w  d7, d1
    add.l  d1, d3
    swap  d3
    add.w  TreasureLogo_DepthBias.w, d3
    beq.s  TreasureLogo_AppendClippedPoint
    bpl.s  TreasureLogo_ProjectPointX
TreasureLogo_AppendClippedPoint:
    move.w  #0xFFFF, (a1)+
    clr.l  (a1)+
    bra.s  TreasureLogo_ClearProjectedPointFlags
TreasureLogo_ProjectPointX:
    move.w  d3, (a1)+
    add.l  TreasureLogo_ProjectionBiasX.w, d4
    asr.l  #0x8, d4
    divs.w  d3, d4
    addi.w  #0xA0, d4
    bmi.s  TreasureLogo_RejectClippedX
    cmpi.w  #0x200, d4
    bcs.s  TreasureLogo_ProjectPointY
TreasureLogo_RejectClippedX:
    subq.l  #0x2, a1
    bra.s  TreasureLogo_AppendClippedPoint
TreasureLogo_ProjectPointY:
    move.w  d4, (a1)+
    add.l  TreasureLogo_ProjectionBiasY.w, d0
    asr.l  #0x8, d0
    divs.w  d3, d0
    addi.w  #0x58, d0
    bmi.s  TreasureLogo_RejectClippedY
    cmpi.w  #0xE0, d0
    bcs.s  TreasureLogo_StoreProjectedY
TreasureLogo_RejectClippedY:
    subq.l  #0x4, a1
    bra.s  TreasureLogo_AppendClippedPoint
TreasureLogo_StoreProjectedY:
    move.w  d0, (a1)+
TreasureLogo_ClearProjectedPointFlags:
    clr.w  (a1)+
    rts
/* @input A4 counted polygon stream
 * @input A5 projected record base
 * @input A6 dynamic-tile cursor
 * @trash D0-D7 A0-A6
 * @effect Writes plane/tile/edge/shift scratch and patches the RAM emit opcode.
 * @note SP balanced for maintained streams; upper SR retained, CCR path-dependent.
 *       A5 is saved across the RAM call. ROM alias and computed/self-modifying
 *       paths leave automated bounds incomplete; the broad trash set is conservative.
 */
TreasureLogo_BuildRasterWorkLists:
/*
 * A4: count-minus-one.w, then polygons (two packed fill bytes,
 * vertex-count-minus-one.b, byte offsets into A5's 8-byte screen records).
 * A uniform color uses repeated nibbles, e.g. $44; $04 is a stripe pattern.
 * Any negative depth skips that polygon. Rotate its XY stack list to the
 * last minimum-Y vertex. The scene supplies convex, unclipped screen polygons.
 * A6 is the dynamic-tile cursor. The >$FFFF2000 budget test is only before
 * each polygon: equality is allowed and allocation is not checked within it.
 */
    lea.l  -0x80(a7), a7
    move.w  (a4)+, d6
TreasureLogo_BuildRasterWorkListsLoop:
    cmpa.l  #TreasureLogo_RAMRenderer, a6
    bhi.s  TreasureLogo_RestoreRasterStack
    moveq  #0, d4
    moveq  #0, d5
    move.b  (a4)+, TreasureLogo_PrimaryFill.w
    move.b  (a4)+, TreasureLogo_AlternateFill.w
    lea.l  0x4(a7), a1
    move.b  (a4)+, d4
    move.w  d4, d3
    moveq  #-1, d2
TreasureLogo_ResolvePolygonRecordsLoop:
    move.b  (a4)+, d5
    lea.l  (a5, d5.w), a2
    tst.w  (a2)+
    bpl.s  TreasureLogo_CopyResolvedRecord
    adda.w  d3, a4
    bra.s  TreasureLogo_AdvancePolygonStream
TreasureLogo_CopyResolvedRecord:
    move.l  (a2)+, d0
    move.l  d0, (a1)+
    cmp.w  d2, d0
    bhi.s  TreasureLogo_FinishResolvedRecords
    move.w  d3, d2
    swap  d2
    move.w  d0, d2
TreasureLogo_FinishResolvedRecords:
    dbra  d3, TreasureLogo_ResolvePolygonRecordsLoop
    lea.l  0x4(a7), a0
    swap  d2
    neg.w  d2
    add.w  d4, d2
    beq.s  TreasureLogo_InvokeRAMRenderer
    subq.w  #0x1, d2
TreasureLogo_DuplicateLeadingRecordsLoop:
    move.l  (a0)+, (a1)+
    dbra  d2, TreasureLogo_DuplicateLeadingRecordsLoop
TreasureLogo_InvokeRAMRenderer:
    movem.l  d6/a4-a5, -(a7)
    bsr.w  TreasureLogo_RAMRenderer_ROMStart+(TreasureLogo_RAM_EntryTrampoline-TreasureLogo_RAM_RasterizeEdges)
    movem.l  (a7)+, d6/a4-a5
TreasureLogo_AdvancePolygonStream:
    dbra  d6, TreasureLogo_BuildRasterWorkListsLoop
TreasureLogo_RestoreRasterStack:
    lea.l  0x80(a7), a7
    rts
/* @input A2 preserved records
 * @input A3 count/XY targets
 * @input A5 output records
 * @input D5 signed Q14 weight
 * @trash D0-D1 D4 A2-A3 A5
 * @preserve D2-D3 D5-D7 A0-A1 A4 A6
 * @effect Writes 8-byte records through A5; does not update ProjectedCount.
 * @note SP balanced, upper SR retained; final NZVC follows flags, X is arithmetic.
 */
TreasureLogo_CopyRecordWords:
/*
 * A2: preserved 8-byte depth/X/Y/flags records, A3: count-minus-one + XY
 * target pairs, A5: output records. D5.w is signed Q14 weight. Interpolate
 * wrapped word deltas; retain depth/flags. No count header is written.
 */
    move.w  (a3)+, d4
TreasureLogo_CopyRecordWordsLoop:
    move.w  (a2)+, (a5)+
    bsr.s  TreasureLogo_CopyRecordPair
    bsr.s  TreasureLogo_CopyRecordPair
    move.w  (a2)+, (a5)+
    dbra  d4, TreasureLogo_CopyRecordWordsLoop
    rts
TreasureLogo_CopyRecordPair:
    move.w  (a2)+, d0
    move.w  (a3)+, d1
    sub.w  d0, d1
    muls.w  d5, d1
    add.l  d1, d1
    add.l  d1, d1
    swap  d1
    add.w  d0, d1
    move.w  d1, (a5)+
    rts
TreasureLogo_InstallRAMRenderer:
/*
 * Copy 252 longwords ($3F0 bytes) to $FFFF2000.
 */
    lea.l  TreasureLogo_RAMRenderer_ROMStart(pc), a0
    lea.l  TreasureLogo_RAMRenderer.l, a1
    move.w  #0xFB, d3
TreasureLogo_InstallRAMRendererLoop:
    move.l  (a0)+, (a1)+
    dbra  d3, TreasureLogo_InstallRAMRendererLoop
    rts

/* @gnu_section .rom.treasure_logo_support.ram VMA=0xFFFF2000 LMA=0x062F7A SIZE=0x3EC */
    .section .rom.treasure_logo_support.ram,"ax",@progbits
.LGasEquTarget_062F7A:


TreasureLogo_RAM_RasterizeEdges:
/*
 * Build the two nibble-expansion tables used by the span compositor.
 */
    lea.l  TreasureLogo_RightShiftPatterns.w, a0
    lea.l  0x54(a0), a1 /* reverse cursor in right-shift patterns */
    move.w  TreasureLogo_PrimaryFill.w, d2
    swap  d2
    move.w  TreasureLogo_PrimaryFill.w, d2
    move.l  d2, d1
    move.l  d1, (a0)+
    move.l  d1, (a1)
    clr.l  -(a1)
    move.w  #0x7, d3
TreasureLogo_RAM_BuildRightShiftPatternsLoop:
    move.l  d1, (a0)+
    move.l  d1, -(a1)
    lsr.l  #0x4, d1
    dbra  d3, TreasureLogo_RAM_BuildRightShiftPatternsLoop
    clr.l  (a0)+
    move.l  d1, (a0)+
    move.l  d1, -(a1)
    lea.l  TreasureLogo_LeftPatternCenter.w, a0
    lea.l  (a0), a1
    move.l  d2, d1
    move.l  d1, (a0)+
    move.l  d1, -(a1)
    clr.l  -(a1)
    move.w  #0x7, d3
TreasureLogo_RAM_BuildLeftShiftPatternsLoop:
    move.l  d1, (a0)+
    move.l  d1, -(a1)
    asl.l  #0x4, d1
    dbra  d3, TreasureLogo_RAM_BuildLeftShiftPatternsLoop
    clr.l  (a0)+
    move.l  d1, (a0)+
    move.l  d1, -(a1)
    rts
TreasureLogo_RAM_EntryTrampoline:
/*
 * These six bytes are also callable at their storage address $062FCC.
 */
    jmp  TreasureLogo_RAM_Render.l
TreasureLogo_RAM_Render:
/*
 * Nonnegative first/next/last XY cross selects primary fill; negative cross
 * selects alternate fill, with zero alternate rejecting the polygon.
 * Initialize edge state and rasterize both sides.
 */
    move.w  a0, TreasureLogo_RightEdge+TreasureLogoEdge_VertexCursor.w
    move.w  a1, TreasureLogo_LeftEdge+TreasureLogoEdge_VertexCursor.w
    lea.l  (a0), a2
    move.l  (a2)+, (a1)
    move.l  (a2), d0
    move.l  -(a1), d1
    move.w  d0, d2
    swap  d0
    sub.w  (a0), d0
    sub.w  0x2(a0), d1 /* XY record Y */
    muls.w  d1, d0
    sub.w  0x2(a0), d2 /* XY record Y */
    swap  d1
    sub.w  (a0), d1
    muls.w  d1, d2
    cmp.l  d0, d2
    ble.s  TreasureLogo_RAM_SelectAlternateEdgeOrder
    tst.b  TreasureLogo_AlternateFill.w
    beq.w  TreasureLogo_RAM_RenderReturn
    move.b  TreasureLogo_AlternateFill.w, TreasureLogo_PrimaryFill.w
    move.w  #0x8E00, TreasureLogo_RightEdge+TreasureLogoEdge_ShiftPatternBase.w
    move.w  #0x8E58, TreasureLogo_LeftEdge+TreasureLogoEdge_ShiftPatternBase.w
    bra.s  TreasureLogo_RAM_EdgeOrderSelected
TreasureLogo_RAM_SelectAlternateEdgeOrder:
    move.b  TreasureLogo_PrimaryFill.w, TreasureLogo_AlternateFill.w
    move.w  #0x8E58, TreasureLogo_RightEdge+TreasureLogoEdge_ShiftPatternBase.w
    move.w  #0x8E00, TreasureLogo_LeftEdge+TreasureLogoEdge_ShiftPatternBase.w
TreasureLogo_RAM_EdgeOrderSelected:
    bsr.w  TreasureLogo_RAM_RasterizeEdges
    move.w  TreasureLogo_PrimaryFill.w, d0
    andi.w  #LogoFill_NibbleMask, d0
    move.w  d0, TreasureLogo_UniformFillNibble.w
    movea.w  TreasureLogo_RightEdge+TreasureLogoEdge_VertexCursor.w, a0
    move.l  (a0), d3
    move.w  d3, d1
    andi.w  #0x7, d3
    move.w  d3, d4
    swap  d4
    move.w  d3, d4
    asl.w  #0x4, d1
    andi.b  #0x80, d1
    addi.w  #0x8000, d1
    move.w  d1, TreasureLogo_PlaneRowCursor.w
    swap  d3
    move.w  d3, d0
    andi.w  #0xFFF8, d0
    lsr.w  #0x2, d0
    addi.w  #0x8F00, d0
    movea.w  d0, a4
    move.w  a4, TreasureLogo_LeftEdge+TreasureLogoEdge_ColumnCursor.w
    move.w  a4, TreasureLogo_RightEdge+TreasureLogoEdge_ColumnCursor.w
    lea.l  TreasureLogo_InitialPatternCursor.w, a0
    move.w  a0, TreasureLogo_LeftEdge+TreasureLogoEdge_PatternCursor.w
    move.w  a0, TreasureLogo_RightEdge+TreasureLogoEdge_PatternCursor.w
    lea.l  TreasureLogo_EdgeTileIndices.w, a1
    move.w  #0x1F, d0
TreasureLogo_RAM_ClearEdgeBufferLoop:
    clr.l  (a1)+
    dbra  d0, TreasureLogo_RAM_ClearEdgeBufferLoop
    moveq  #0, d5
    moveq  #0, d6
    moveq  #-1, d3
    move.l  a6, TreasureLogo_NextTileCursor.w
TreasureLogo_RAM_RasterizeEdgePairsLoop:
    move.w  #0x8F00, TreasureLogo_MaxEdgeCursor.w
    move.w  #TreasureLogo_MinEdgeSentinel, TreasureLogo_MinEdgeCursor.w
    lea.l  TreasureLogo_LeftEdge+TreasureLogoEdge_ColumnCursor.w, a5
    bsr.w  TreasureLogo_RAM_DrawEdgePair
    lea.l  TreasureLogo_RightEdge+TreasureLogoEdge_ColumnCursor.w, a5
    bsr.w  TreasureLogo_RAM_DrawEdgePair
    bsr.w  TreasureLogo_RAM_ProcessEdges
    tst.w  TreasureLogo_RightEdge+TreasureLogoEdge_PatternCursor.w
    bne.s  TreasureLogo_RAM_RasterizeEdgePairsLoop
    movea.l  TreasureLogo_NextTileCursor.w, a6
TreasureLogo_RAM_RenderReturn:
    rts
TreasureLogo_RAM_ProcessEdges:
/*
 * Merge edge tiles into the plane by ORing indexed pixels, not overwriting.
 * A last-allocated edge merged into an existing tile is reclaimed; uniform
 * tiles 0..15 need no pixel allocation. Each dynamic tile has eight longwords.
 */
    movea.w  TreasureLogo_MinEdgeCursor.w, a0
    move.w  a0, d0
    subi.w  #0x8F00, d0
    movea.w  TreasureLogo_PlaneRowCursor.w, a1
    adda.w  d0, a1
    move.w  TreasureLogo_MaxEdgeCursor.w, d7
    sub.w  a0, d7
    asr.w  #0x1, d7
TreasureLogo_RAM_ProcessEdgesLoop:
    move.w  (a0), d0
    beq.w  TreasureLogo_RAM_HandleEmptyLeftEdge
    move.w  (a1), d2
    beq.w  TreasureLogo_RAM_StoreRightEdge
    asl.w  #0x5, d0
    movea.w  d0, a2
    adda.l  #0xFFFEFE00, a2
    cmpi.w  #0x10, d2
    bcs.s  TreasureLogo_RAM_UseLeftEdgeIndex
    asl.w  #0x5, d2
    movea.w  d2, a3
    adda.l  #0xFFFEFE00, a3
    move.l  (a2)+, d0
    or.l  d0, (a3)+
    move.l  (a2)+, d0
    or.l  d0, (a3)+
    move.l  (a2)+, d0
    or.l  d0, (a3)+
    move.l  (a2)+, d0
    or.l  d0, (a3)+
    move.l  (a2)+, d0
    or.l  d0, (a3)+
    move.l  (a2)+, d0
    or.l  d0, (a3)+
    move.l  (a2)+, d0
    or.l  d0, (a3)+
    move.l  (a2)+, d0
    or.l  d0, (a3)+
    cmpa.l  TreasureLogo_NextTileCursor.w, a2
    bne.s  TreasureLogo_RAM_AdvanceSpanDestination
    subi.l  #0x20, TreasureLogo_NextTileCursor.w
    subq.w  #0x1, TreasureLogo_NextTileIndex.w
TreasureLogo_RAM_AdvanceSpanDestination:
    addq.l  #0x2, a1
    bra.s  TreasureLogo_RAM_ClearLeftEdgeAndContinue
TreasureLogo_RAM_ReuseExistingSpanBuffer:
    asl.w  #0x5, d2
    movea.w  d2, a2
    adda.l  #0xFFFEFE00, a2
    move.w  TreasureLogo_PrimaryFill.w, d2
    move.w  (a1), d0
    bra.s  TreasureLogo_RAM_CompositeSpan
TreasureLogo_RAM_UseLeftEdgeIndex:
    move.w  (a0), d0
TreasureLogo_RAM_CompositeSpan:
    move.w  d2, -(a7)
    asl.w  #0x4, d2
    or.w  d2, (a7)
    move.b  0x1(a7), (a7) /* duplicate packed fill byte */
    move.w  (a7), d2
    swap  d2
    move.w  (a7)+, d2
    or.l  d2, (a2)+
    or.l  d2, (a2)+
    or.l  d2, (a2)+
    or.l  d2, (a2)+
    or.l  d2, (a2)+
    or.l  d2, (a2)+
    or.l  d2, (a2)+
    or.l  d2, (a2)+
    bra.w  TreasureLogo_RAM_StoreRightEdge
TreasureLogo_RAM_HandleEmptyLeftEdge:
    move.w  TreasureLogo_UniformFillNibble.w, d0
    move.w  (a1), d2
    cmpi.w  #0x10, d2
    bcc.s  TreasureLogo_RAM_ReuseExistingSpanBuffer
    or.w  d2, d0
TreasureLogo_RAM_StoreRightEdge:
    move.w  d0, (a1)+
TreasureLogo_RAM_ClearLeftEdgeAndContinue:
    clr.w  (a0)+
    dbra  d7, TreasureLogo_RAM_ProcessEdgesLoop
    addi.w  #0x80, TreasureLogo_PlaneRowCursor.w
    rts
TreasureLogo_RAM_DrawEdgePair:
/*
 * Walk one side from its top vertex, including both X endpoints and excluding
 * the bottom Y. Each segment rounds |dx|*(y-y0)/dy to nearest, ties upward;
 * negative slopes subtract that rounded distance. Horizontal edges relocate
 * the cursor; a descending edge ends this side.
 */
    movea.w  TreasureLogoEdge_ColumnCursor(a5), a4
    movea.w  TreasureLogoEdge_PatternCursor(a5), a3
    move.l  (a3)+, d2
    move.w  (a4), d0
    beq.s  TreasureLogo_RAM_AllocateEdgeBuffer
    move.w  #TreasureLogo_EmitAndOpcode, TreasureLogo_RAM_EmitEdgeWord.l
    asl.w  #0x5, d0
    movea.w  d0, a6
    adda.l  #0xFFFEFE00, a6
    bra.s  TreasureLogo_RAM_BeginEdgeSegments
TreasureLogo_RAM_AllocateEdgeBuffer:
    move.w  #TreasureLogo_EmitMoveOpcode, TreasureLogo_RAM_EmitEdgeWord.l
    move.w  TreasureLogo_NextTileIndex.w, (a4)
    addq.w  #0x1, TreasureLogo_NextTileIndex.w
    movea.l  TreasureLogo_NextTileCursor.w, a6
    addi.l  #0x20, TreasureLogo_NextTileCursor.w
    cmpa.w  TreasureLogo_MinEdgeCursor.w, a4
    bcc.s  TreasureLogo_RAM_UpdateMaximumEdgeAddress
    move.w  a4, TreasureLogo_MinEdgeCursor.w
TreasureLogo_RAM_UpdateMaximumEdgeAddress:
    cmpa.w  TreasureLogo_MaxEdgeCursor.w, a4
    bls.s  TreasureLogo_RAM_BeginEdgeSegments
    move.w  a4, TreasureLogo_MaxEdgeCursor.w
TreasureLogo_RAM_BeginEdgeSegments:
    move.w  #0x7, d7
TreasureLogo_RAM_EdgeSegmentLoop:
    dbra  d4, TreasureLogo_RAM_EmitEdgeWord
TreasureLogo_RAM_LoadNextEdgeSegment:
    movea.w  TreasureLogoEdge_VertexCursor(a5), a0
    cmpa.w  #TreasureLogo_RightEdge, a5
    bne.w  TreasureLogo_RAM_LoadReverseEdgeSegment
    move.l  (a0)+, d0
    move.l  (a0), d2
    bra.w  TreasureLogo_RAM_CalculateEdgeDelta
TreasureLogo_RAM_LoadReverseEdgeSegment:
    move.l  (a0), d0
    move.l  -(a0), d2
TreasureLogo_RAM_CalculateEdgeDelta:
    move.w  a0, TreasureLogoEdge_VertexCursor(a5)
    movea.w  TreasureLogoEdge_ShiftPatternBase(a5), a3
    sub.w  d0, d2
    bne.s  TreasureLogo_RAM_SelectEdgeDirection
    nop
    nop
TreasureLogo_RAM_SelectEdgeDirection:
    bcc.s  TreasureLogo_RAM_ConfigureEdgeSlope
TreasureLogo_RAM_ResetDegenerateEdge:
    moveq  #0, d2
    movea.w  #0x4, a3
    move.w  #0x0, d5
    move.w  #0x0, d6
    move.w  #0xFFFF, d3
    move.w  #0x7FFF, d4
    bra.w  TreasureLogo_RAM_EmitEdgeWord
TreasureLogo_RAM_ConfigureEdgeSlope:
    move.w  d2, d6
    swap  d0
    swap  d2
    move.w  d2, d5
    sub.w  d0, d5
    bmi.w  TreasureLogo_RAM_ConfigureNegativeSlope
    move.w  #0x2, TreasureLogoEdge_ColumnStep(a5)
    lea.l  0x4(a3), a3 /* forward pattern row */
    bra.w  TreasureLogo_RAM_SelectSlopePattern
TreasureLogo_RAM_ConfigureNegativeSlope:
    move.w  #0xFFFE, TreasureLogoEdge_ColumnStep(a5)
    addq.w  #0x1, d0
    neg.w  d0
    neg.w  d5
    lea.l  0x30(a3), a3 /* reverse pattern row */
TreasureLogo_RAM_SelectSlopePattern:
    move.w  d6, d4
    bne.s  TreasureLogo_RAM_InitializeEdgeStepper
    lsr.w  #0x2, d2
    andi.w  #0xFFFE, d2
    addi.w  #0x8F00, d2
    movea.w  d2, a0
TreasureLogo_RAM_StepToCurrentScanline:
    cmpa.w  a4, a0
    beq.w  TreasureLogo_RAM_LoadNextEdgeSegment
    lea.l  0x24(a3), a3 /* full-coverage pattern row */
    move.w  a0, -(a7)
    addq.w  #0x1, d7
    bsr.w  TreasureLogo_RAM_EmitEdge
    subq.w  #0x1, d7
    movea.w  (a7)+, a0
    move.w  TreasureLogo_LeftEdge+TreasureLogoEdge_VertexCursor.w, d0
    sub.w  TreasureLogo_RightEdge+TreasureLogoEdge_VertexCursor.w, d0
    bcc.s  TreasureLogo_RAM_StepToCurrentScanline
    bra.s  TreasureLogo_RAM_ResetDegenerateEdge
TreasureLogo_RAM_InitializeEdgeStepper:
    andi.w  #0x7, d0
    asl.w  #0x2, d0
    adda.w  d0, a3
    move.l  (a3)+, d2
    move.w  d6, d3
    neg.w  d3
    add.w  d5, d5
    add.w  d6, d6
    subq.w  #0x1, d4
/* Writable opcode: MOVE.L D2,(A6)+ for allocation, AND.L for reuse. */
TreasureLogo_RAM_EmitEdgeWord:
    move.l  d2, (a6)+
    add.w  d5, d3
    bmi.s  TreasureLogo_RAM_FinishEdgeSegment
TreasureLogo_RAM_AdvanceEdgePattern:
    move.l  (a3)+, d2
    beq.s  TreasureLogo_RAM_ContinueEdgePattern
    sub.w  d6, d3
    bpl.s  TreasureLogo_RAM_AdvanceEdgePattern
TreasureLogo_RAM_FinishEdgeSegment:
    dbra  d7, TreasureLogo_RAM_EdgeSegmentLoop
    swap  d5
    swap  d6
    swap  d3
    swap  d4
    subq.l  #0x4, a3
    move.w  a3, TreasureLogoEdge_PatternCursor(a5)
    move.w  a4, TreasureLogoEdge_ColumnCursor(a5)
    rts
TreasureLogo_RAM_ContinueEdgePattern:
    pea.l  TreasureLogo_RAM_AdvanceEdgePattern(pc)
TreasureLogo_RAM_EmitEdge:
/*
 * Select an unrolled write count through the two opcode jump islands.
 */
    move.l  (a3), d2
    suba.w  #0x28, a3
    move.w  d7, d0
    add.w  d0, d0
    neg.w  d0
    cmpi.w  #TreasureLogo_EmitMoveOpcode, TreasureLogo_RAM_EmitEdgeWord.l
    bne.s  TreasureLogo_RAM_EmitSpan
    pea.l  TreasureLogo_RAM_AdvancePairedEdge(pc)
    jmp  TreasureLogo_RAM_LeftJumpTableEnd(pc, d0.w)

TreasureLogo_RAM_LeftJumpTable:
/*
 * Entered at a computed offset to emit between zero and eight longwords.
 */
    move.l  d2, (a6)+
    move.l  d2, (a6)+
    move.l  d2, (a6)+
    move.l  d2, (a6)+
    move.l  d2, (a6)+
    move.l  d2, (a6)+
    move.l  d2, (a6)+
    move.l  d2, (a6)+
TreasureLogo_RAM_LeftJumpTableEnd:
    rts

TreasureLogo_RAM_RightJumpTable:
/*
 * Same computed-entry shape, merging coverage into existing longwords.
 */
    and.l  d2, (a6)+
    and.l  d2, (a6)+
    and.l  d2, (a6)+
    and.l  d2, (a6)+
    and.l  d2, (a6)+
    and.l  d2, (a6)+
    and.l  d2, (a6)+
    and.l  d2, (a6)+
TreasureLogo_RAM_RightJumpTableEnd:
    rts

TreasureLogo_RAM_EmitSpan:
/*
 * Advance to the paired edge and dispatch the unrolled span operation.
 */
    jsr  TreasureLogo_RAM_RightJumpTableEnd(pc, d0.w)
TreasureLogo_RAM_AdvancePairedEdge:
    adda.w  TreasureLogoEdge_ColumnStep(a5), a4
    move.l  (a3)+, d2
    move.w  (a4), d0
    beq.s  TreasureLogo_RAM_AllocateSpanBuffer
    move.w  #TreasureLogo_EmitAndOpcode, TreasureLogo_RAM_EmitEdgeWord.l
    asl.w  #0x5, d0
    movea.w  d0, a6
    adda.l  #0xFFFEFE00, a6
    bra.s  TreasureLogo_RAM_MergeRightSpan
TreasureLogo_RAM_AllocateSpanBuffer:
    move.w  #TreasureLogo_EmitMoveOpcode, TreasureLogo_RAM_EmitEdgeWord.l
    move.w  TreasureLogo_NextTileIndex.w, (a4)
    addq.w  #0x1, TreasureLogo_NextTileIndex.w
    movea.l  TreasureLogo_NextTileCursor.w, a6
    addi.l  #0x20, TreasureLogo_NextTileCursor.w
    cmpa.w  TreasureLogo_MinEdgeCursor.w, a4
    bcc.s  TreasureLogo_RAM_UpdateMaximumSpanAddress
    move.w  a4, TreasureLogo_MinEdgeCursor.w
TreasureLogo_RAM_UpdateMaximumSpanAddress:
    cmpa.w  TreasureLogo_MaxEdgeCursor.w, a4
    bls.s  TreasureLogo_RAM_EmitLeftSpan
    move.w  a4, TreasureLogo_MaxEdgeCursor.w
TreasureLogo_RAM_EmitLeftSpan:
    move.w  d7, d0
    add.w  d0, d0
    jmp  TreasureLogo_RAM_LeftJumpTable(pc, d0.w)
TreasureLogo_RAM_MergeRightSpan:
    move.w  d7, d0
    add.w  d0, d0
    jmp  TreasureLogo_RAM_RightJumpTable(pc, d0.w)

/* @gnu_section .rom.treasure_logo_support.tail VMA=0x00063366 LMA=0x063366 SIZE=0x236 */
    .section .rom.treasure_logo_support.tail,"ax",@progbits

TreasureLogo_BuildSineTable:
/*
 * Expand 256 source samples into the 1024-word lookup at $FFFF3000.
 * Each adjusted sample is repeated four times for the 10-bit angle index.
 */
    movea.l  #SineTable, a0
    movea.l  #TreasureLogo_SineTable, a1
    move.w  #0xFF, d4
TreasureLogo_BuildSineTableLoop:
    move.w  (a0)+, d0
    add.w  d0, d0
    bvc.w  TreasureLogo_StoreSineSamples
    subq.w  #0x1, d0
TreasureLogo_StoreSineSamples:
    ori.w  #0x1, d0
    move.w  d0, (a1)+
    move.w  d0, (a1)+
    move.w  d0, (a1)+
    move.w  d0, (a1)+
    dbra  d4, TreasureLogo_BuildSineTableLoop
    rts
/* @input D0
 * @trash D0-D1 A0
 * @preserve D2-D7 A1-A6
 * @effect Reads the 1024-word sine table; no writes or hardware.
 * @note SP balanced, upper SR retained; NZVC follows cosine, X=0.
 */
TreasureLogo_LookupSineCosine:
/*
 * D0.w: phase modulo 1024. Return odd Q15 cosine/sine in D0.w/D1.w.
 * A0 addresses the scene's expanded sine table; upper data words survive.
 */
    movea.l  #TreasureLogo_SineTable, a0
    add.w  d0, d0
    andi.w  #0x7FE, d0
    move.w  (a0, d0.w), d1
    addi.w  #0x200, d0
    andi.w  #0x7FE, d0
    move.w  (a0, d0.w), d0
    rts
/* @trash D0-D7 A0-A6
 * @effect Scene reset, five resource decodes, uniform-tile DMA, sine/RAM-code
 *         installation, display enable and phase advance. Command queue must fit.
 * @note SP balanced; engine setup may force SR=$2300; CCR path-dependent.
 */
TreasureLogo_Setup:
/*
 * Reset display state, decompress the five Treasure tile streams, install
 * the RAM rasterizer, and advance to the work-state initialization phase.
 */
    jsr  StageEntry_PrepareTransition.l
    lea.l  CommandList_TreasureLogo(pc), a0
    nop
    jsr  ImmediateCommandInterpreter_Run.l
    bsr.w  TreasureLogo_InitializeVDPBuffers
    bsr.s  TreasureLogo_BuildSineTable
    bset  #VDP_Mode2_DisplayEnabledBit, VdpRegisterCache_Mode2Value.w
    move.b  #0x80, DisplayUpdatesEnabled.w
    addq.w  #0x2, GameStateSubstate.w
    bsr.w  TreasureLogo_InstallRAMRenderer
    rts

CommandList_TreasureLogo:
/*
 * Decode 256 tiles from $063800..$064022 to VRAM $6000.
 */
    .2byte  0x0003
    .4byte  TreasureLogoResource_MainTiles_VRAM6000
    .2byte  0x6000
CommandList_TreasureLogo_Record01:
/*
 * Decode 16 tiles from $080000..$0800CA to VRAM $9000.
 */
    .2byte  0x0003
    .4byte  TreasureLogoResource_Tiles_VRAM9000
    .2byte  0x9000
CommandList_TreasureLogo_Record02:
/*
 * Decode 16 tiles from $0800CA..$0801C4 to VRAM $9200.
 */
    .2byte  0x0003
    .4byte  TreasureLogoResource_Tiles_VRAM9200
    .2byte  0x9200
CommandList_TreasureLogo_Record03:
/*
 * Decode 16 tiles from $0801C4..$0802B2 to VRAM $9400.
 */
    .2byte  0x0003
    .4byte  TreasureLogoResource_Tiles_VRAM9400
    .2byte  0x9400
CommandList_TreasureLogo_Record04:
/*
 * Decode 16 tiles from $0802B2..$08038A to VRAM $9600.
 */
    .2byte  0x0003
    .4byte  TreasureLogoResource_Tiles_VRAM9600
    .2byte  0x9600
CommandList_TreasureLogo_End:
    .2byte  0xFFFF

TreasureLogo_InitializeVDPBuffers:
/*
 * Queue the initialization DMA template, then build the sixteen repeated
 * nibble patterns used by the RAM compositor at $FFFF0000.
 */
    lea.l  TreasureLogo_VDPTemplate_Initialize(pc), a0
    lea.l  0x0.w, a1
    bsr.w  TreasureLogo_QueueVDPTemplate
    lea.l  TreasureLogo_TilePixels.l, a0
    clr.l  TreasureLogo_FillPatternSeed.w
    move.w  #0xF, d2
TreasureLogo_BuildNibblePatternsLoop:
    move.l  TreasureLogo_FillPatternSeed.w, d0
    move.w  #0x7, d3
TreasureLogo_WriteNibblePatternLoop:
    move.l  d0, (a0)+
    dbra  d3, TreasureLogo_WriteNibblePatternLoop
    addi.l  #0x11111111, TreasureLogo_FillPatternSeed.w
    dbra  d2, TreasureLogo_BuildNibblePatternsLoop
    rts
TreasureLogo_QueueVDPTemplate:
/*
 * Prepend one 16-byte VDP command block to the engine's command buffer.
 */
    movea.w  VdpDmaQueue_Cursor.w, a1
    lea.l  -0x10(a1), a1 /* prepend one 16-byte DMA queue record */
    move.w  a1, VdpDmaQueue_Cursor.w
    move.l  (a0)+, (a1)+
    move.l  #VDP_AutoIncrement2_DmaSourceWorkRam, (a1)+
    move.l  (a0)+, (a1)+
    move.l  (a0)+, (a1)+
    rts

TreasureLogo_VDPTemplates:
TreasureLogo_VDPTemplate_Initialize:
    .4byte  0x94019300,0x96809500,0x40000080
TreasureLogo_VDPTemplate_FrameStart:
    .4byte  0x94079300,0x96C09500,0x40000083
TreasureLogo_VDPTemplate_FrameEnd:
    .4byte  0x94009300,0x96809500,0x42000080

/* @trash D0 D2 A0 A6
 * @preserve D1 D3-D7 A1-A5
 * @effect Clears PlaneBuffer, resets NextTileIndex; no queue or hardware.
 * @note SP balanced, upper SR retained; NZVC=0, X retained.
 */
TreasureLogo_ClearPlaneBuffer:
/*
 * Clear $E00 bytes (896 longs), reset A6 to the tile pool and next index to 16.
 * Tile pixels, edge/shift scratch and the SAT are deliberately not cleared.
 */
    lea.l  TreasureLogo_PlaneBuffer.w, a0
    moveq  #0, d0
    move.w  #0x37F, d2
TreasureLogo_ClearPlaneBufferLoop:
    move.l  d0, (a0)+
    dbra  d2, TreasureLogo_ClearPlaneBufferLoop
    lea.l  TreasureLogo_TilePixels.l, a6
    move.w  #0x10, TreasureLogo_NextTileIndex.w
    rts
/* @input A6
 * @trash D0 D2 A0-A1 A6
 * @preserve D1 D3-D7 A2-A5
 * @effect Prepends one or two 16-byte DMA records and updates VdpDmaQueue_Cursor.
 * @note SP balanced, upper SR retained; A6 value retained; CCR path-dependent.
 */
TreasureLogo_SubmitPlaneBuffer:
/*
 * Always prepend the $E00-byte plane upload to VRAM $C000. Nonzero A6.low
 * prepends A6.low>>1 DMA words from RAM $0000 to VRAM $0200; maintained tile
 * cursors are 32-byte aligned. Low-word zero skips that record entirely.
 * No queue-capacity check or latch; odd lengths lose their low bit.
 */
    lea.l  TreasureLogo_VDPTemplate_FrameStart(pc), a0
    bsr.s  TreasureLogo_QueueVDPTemplate
    suba.w  #0x0, a6
    move.w  a6, d0
    beq.s  TreasureLogo_SubmitPlaneBufferReturn
    lea.l  TreasureLogo_VDPTemplate_FrameEnd(pc), a0
    bsr.s  TreasureLogo_QueueVDPTemplate
    lsr.w  #0x1, d0
    move.w  d0, d2
    movea.w  VdpDmaQueue_Cursor.w, a1
    move.l  #VDP_DmaLengthCommands_HighLow(0x0000), d0
    move.b  d2, d0
    swap  d0
    lsr.w  #0x8, d2
    move.b  d2, d0
    move.l  d0, (a1)+
TreasureLogo_SubmitPlaneBufferReturn:
    rts
/* @trash D0 D2-D5 A1 A3
 * @preserve D1 D6-D7 A0 A2 A4-A6
 * @effect Writes 208 bytes at SpriteAttributeBuffer; last link zero, tail untouched.
 * @note SP balanced, upper SR retained; final CCR=$04 (no X).
 */
TreasureLogo_BuildSpriteTable:
/*
 * Expand 26 compact six-byte records into Mega Drive 8-byte sprite entries.
 * The source stores tile attributes, size, signed Y, and signed X; link
 * values and screen-space origins are supplied here.
 */
    lea.l  TreasureLogo_SpriteRecords(pc), a1
    lea.l  SpriteAttributeBuffer.w, a3
    move.w  #0x19, d5
    clr.w  d4
TreasureLogo_BuildSpriteTableLoop:
    addq.b  #0x1, d4
    move.w  (a1)+, d3
    move.w  (a1)+, d2
    move.b  (a1)+, d0
    ext.w  d0
    addi.w  #0xDA, d0
    move.w  d0, (a3)+
    move.b  d4, d2
    move.w  d2, (a3)+
    move.w  d3, (a3)+
    move.b  (a1)+, d0
    ext.w  d0
    addi.w  #0x123, d0
    move.w  d0, (a3)+
    dbra  d5, TreasureLogo_BuildSpriteTableLoop
    clr.b  -0x5(a3) /* final SAT link byte */
    rts

TreasureLogo_SpriteRecords:
/*
 * Each record: tile attributes, sprite size, unused link byte, signed Y/X.
 */
    .2byte  0x4300 /* record 00 */
    .byte  0x0D,0x00,0xC8,0x00
    .2byte  0x4308 /* record 01 */
    .byte  0x0D,0x00,0xD8,0x00
    .2byte  0x4314 /* record 02 */
    .byte  0x0D,0x00,0xE8,0x00
    .2byte  0x6328 /* record 03 */
    .byte  0x0D,0x00,0xE8,0x00
    .2byte  0x6320 /* record 04 */
    .byte  0x0D,0x00,0xE8,0xE0
    .2byte  0x6330 /* record 05 */
    .byte  0x0D,0x00,0xF8,0xD6
    .2byte  0x6338 /* record 06 */
    .byte  0x0D,0x00,0xF8,0xF6
    .2byte  0x6344 /* record 07 */
    .byte  0x0D,0x00,0x08,0xE8
    .2byte  0x4350 /* record 08 */
    .byte  0x0D,0x00,0x00,0xD7
    .2byte  0x4360 /* record 09 */
    .byte  0x0D,0x00,0x10,0xD7
    .2byte  0x4368 /* record 10 */
    .byte  0x0D,0x00,0x10,0xF7
    .2byte  0x4358 /* record 11 */
    .byte  0x0D,0x00,0x00,0x07
    .2byte  0x4374 /* record 12 */
    .byte  0x0D,0x00,0x20,0xD7
    .2byte  0x4380 /* record 13 */
    .byte  0x0D,0x00,0x18,0x07
    .2byte  0x4390 /* record 14 */
    .byte  0x0D,0x00,0x28,0xFF
    .2byte  0x4388 /* record 15 */
    .byte  0x0D,0x00,0x28,0xDF
    .2byte  0x4310 /* record 16 */
    .byte  0x05,0x00,0xD8,0x20
    .2byte  0x431C /* record 17 */
    .byte  0x05,0x00,0xE8,0x20
    .2byte  0x6340 /* record 18 */
    .byte  0x05,0x00,0xF8,0x16
    .2byte  0x634C /* record 19 */
    .byte  0x05,0x00,0x08,0x08
    .2byte  0x4370 /* record 20 */
    .byte  0x05,0x00,0x10,0x17
    .2byte  0x437C /* record 21 */
    .byte  0x05,0x00,0x20,0xF7
    .2byte  0x2480 /* record 22 */
    .byte  0x0F,0x00,0x45,0xCB
    .2byte  0x2490 /* record 23 */
    .byte  0x0F,0x00,0x40,0xE7
    .2byte  0x24A0 /* record 24 */
    .byte  0x0F,0x00,0x3E,0x00
    .2byte  0x24B0 /* record 25 */
    .byte  0x0F,0x00,0x42,0x1B
