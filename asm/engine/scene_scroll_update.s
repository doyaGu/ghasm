/* MODULE OWNERSHIP */
/* @module scene_scroll_update $00A37A $00A6B2 */
/* @region m68k_code scene_scroll_update $00A37A $00A6B2 */
/* @external MapCompositor_ExpandVisibleArea $0098AC */
/* @external SceneMap_ExpandBackgroundColumnByHorizontalDirection $0097F4 */
/* @external SceneMap_ExpandBackgroundRowByVerticalDirection $0097D8 */
/* @external SceneMap_ExpandBackgroundVisibleRows $009AD0 */
/* @external SceneMap_ExpandForegroundColumnByHorizontalDirection $0097B4 */
/* @external SceneMap_ExpandForegroundShortRowByVerticalDirection $009790 */
/* @external SceneMap_ExpandForegroundWideRowByVerticalDirection $00976C */
/* @external SceneMap_QueueBackgroundColumnByHorizontalDirection $00988C */
/* @external SceneMap_QueueBackgroundRowByVerticalDirection $009870 */
/* @external SceneMap_QueueForegroundColumnByHorizontalDirection $00984C */
/* @external SceneMap_QueueForegroundShortRowByVerticalDirection $009830 */
/* @external SceneMap_QueueForegroundWideRowByVerticalDirection $009814 */
/* @external SceneMap_UploadBackgroundPlane $009B94 */
/* @external SceneMap_UploadForegroundPlane $009974 */
/* END MODULE OWNERSHIP */
/*
 * Scene-coordinate integration, scroll-buffer lane ownership and edge updates.
 * Ordinary game/attract/ending frames integrate before rendering, then compose
 * and queue edges. Whole-plane writes update both lanes; cell/line modes leave
 * scene-owned lanes intact. The two initializers compose directional margins
 * before synchronous plane DMA. Buffer writers themselves never touch the VDP.
 */

    .section .rom.scene_scroll_update,"ax",@progbits

    .global SceneScroll_UpdateBuffersAndStreamEdges
    .global SceneScroll_StreamBackgroundEdges
    .global SceneScroll_WriteHorizontalBuffer
    .global SceneScroll_WriteVerticalBuffer
    .global SceneScroll_IntegrateCoordinates
    .global SceneMap_InitializeForeground
    .global SceneMap_InitializeBackground

    .extern MapCompositor_ExpandVisibleArea
    .extern SceneMap_ExpandBackgroundVisibleRows
    .extern SceneMap_ExpandForegroundColumnByHorizontalDirection
    .extern SceneMap_ExpandForegroundWideRowByVerticalDirection
    .extern SceneMap_ExpandForegroundShortRowByVerticalDirection
    .extern SceneMap_ExpandBackgroundRowByVerticalDirection
    .extern SceneMap_ExpandBackgroundColumnByHorizontalDirection
    .extern SceneMap_QueueForegroundWideRowByVerticalDirection
    .extern SceneMap_QueueForegroundShortRowByVerticalDirection
    .extern SceneMap_QueueForegroundColumnByHorizontalDirection
    .extern SceneMap_QueueBackgroundRowByVerticalDirection
    .extern SceneMap_QueueBackgroundColumnByHorizontalDirection
    .extern SceneMap_UploadForegroundPlane
    .extern SceneMap_UploadBackgroundPlane

    .include "../gnu/hardware/vdp.inc"
    .include "../gnu/game_ram.inc"
    .include "../gnu/stages/flying_battleship.inc"

    .equ SceneScroll_HorizontalCellCount, 28
    /* One plane WORD per lane, interleaved A/B. Cell mode samples the first
     * line of each eight-line cell; vertical staging retains forty pairs. */
    .equ SceneScroll_PlaneBWordOffset, 2
    .equ SceneScroll_PlanePairBytes, 2*2
    .equ SceneScroll_LinesPerCell, 8
    .equ SceneScroll_HorizontalCellStride, SceneScroll_LinesPerCell*SceneScroll_PlanePairBytes
    .equ SceneScroll_CollisionOriginBias, 0x80
    /* SceneScroll_LastPlane*Key ($FFFFA940..$FFFFA947) live in game_ram.inc.
     * Format: (pixel_coord & $FFF8) | dir_pos(2) | short_mode(4) | valid(1). */

    .if GH_PERF
/* Writes H/V staging first, then background horizontal/vertical edges, then
 * foreground horizontal/vertical edges. Each enabled nonzero 16.16 velocity
 * streams only when the 8-pixel tile edge key (coord, sign, or mode) changes.
 * Stage offset $08 with nonzero A98E uses the short vertical row and skips
 * foreground horizontal work.
 * @trash D0 D1 D2 D3 D4 D5 D6 D7 A0 A1 A2 A3 A4 A5
 * @effect Scroll RAM, selected ring edges, reverse DMA records/forward staging.
 * @note A6 preserved; CCR path-dependent, not a success flag. Valid resources,
 *       writable source pointers and sufficient non-overlapping arena required.
 *       No VDP/SR writes, full-update latch or command-DMA pending publication.
 */
    .else
/* Writes H/V staging first, then background horizontal/vertical edges, then
 * foreground horizontal/vertical edges. Each enabled nonzero 16.16 velocity
 * produces an edge, not only a crossed tile boundary. Stage offset $08 with
 * nonzero A98E uses the short vertical row and skips foreground horizontal work.
 * @trash D0 D1 D2 D3 D4 D5 D6 D7 A0 A1 A2 A3 A4 A5
 * @effect Scroll RAM, selected ring edges, reverse DMA records/forward staging.
 * @note A6 preserved; CCR path-dependent, not a success flag. Valid resources,
 *       writable source pointers and sufficient non-overlapping arena required.
 *       No VDP/SR writes, full-update latch or command-DMA pending publication.
 */
    .endif
SceneScroll_UpdateBuffersAndStreamEdges:
    bsr.w  SceneScroll_WriteHorizontalBuffer
    bsr.w  SceneScroll_WriteVerticalBuffer
    bsr.w  SceneScroll_StreamBackgroundEdges
    cmpi.w  #0x8, StageSelectionOffset.w
    bne.ps  SceneScroll_StreamForegroundWideEdges
    /* Stage-$08 short-row view of a shared per-stage scratch word. */
    tst.w  FlyingBattleship_UseShortForegroundRows.w
    bne.ps  SceneScroll_StreamForegroundShortEdges
SceneScroll_StreamForegroundWideEdges:
    bsr.ps  SceneScroll_StreamForegroundHorizontalEdge
    btst  #SceneScroll_SuppressVerticalEdgesBit, PlaneA_ScrollControlFlags.w
    .if GH_PERF
    bne.s  SceneScroll_StreamForegroundReturn
    move.l  MapCamera_PlaneA_VelocityY.w, d0
    beq.s  SceneScroll_StreamForegroundReturn
    spl  d0
    andi.w  #0x0002, d0
    move.w  MapCamera_PlaneA_Y.w, d1
    andi.w  #0xFFF8, d1
    or.w  d0, d1
    addq.w  #0x1, d1
    cmp.w  SceneScroll_LastPlaneAYKey.w, d1
    beq.s  SceneScroll_StreamForegroundReturn
    move.w  d1, SceneScroll_LastPlaneAYKey.w
    .else
    bne.w  SceneScroll_StreamForegroundReturn
    tst.l  MapCamera_PlaneA_VelocityY.w
    beq.w  SceneScroll_StreamForegroundReturn
    .endif
    jsr  SceneMap_ExpandForegroundWideRowByVerticalDirection(pc)
    jmp  SceneMap_QueueForegroundWideRowByVerticalDirection(pc)
SceneScroll_StreamForegroundReturn:
    rts
SceneScroll_StreamForegroundHorizontalEdge:
    btst  #SceneScroll_SuppressHorizontalEdgesBit, PlaneA_ScrollControlFlags.w
    .if GH_PERF
    bne.s  SceneScroll_StreamForegroundHorizontalReturn
    move.l  MapCamera_PlaneA_VelocityX.w, d0
    beq.s  SceneScroll_StreamForegroundHorizontalReturn
    spl  d0
    andi.w  #0x0002, d0
    move.w  MapCamera_PlaneA_X.w, d1
    andi.w  #0xFFF8, d1
    or.w  d0, d1
    addq.w  #0x1, d1
    cmp.w  SceneScroll_LastPlaneAXKey.w, d1
    beq.s  SceneScroll_StreamForegroundHorizontalReturn
    move.w  d1, SceneScroll_LastPlaneAXKey.w
    .else
    bne.w  SceneScroll_StreamForegroundHorizontalReturn
    tst.l  MapCamera_PlaneA_VelocityX.w
    beq.w  SceneScroll_StreamForegroundHorizontalReturn
    .endif
    jsr  SceneMap_ExpandForegroundColumnByHorizontalDirection(pc)
    jmp  SceneMap_QueueForegroundColumnByHorizontalDirection(pc)
SceneScroll_StreamForegroundHorizontalReturn:
    rts
SceneScroll_StreamForegroundShortEdges:
    .if GH_PERF == 0
    tst.w  FlyingBattleship_UseShortForegroundRows.w
    beq.s  SceneScroll_StreamForegroundWideEdges
    .endif
    btst  #SceneScroll_SuppressVerticalEdgesBit, PlaneA_ScrollControlFlags.w
    .if GH_PERF
    bne.s  SceneScroll_StreamForegroundShortReturn
    move.l  MapCamera_PlaneA_VelocityY.w, d0
    beq.s  SceneScroll_StreamForegroundShortReturn
    spl  d0
    andi.w  #0x0002, d0
    move.w  MapCamera_PlaneA_Y.w, d1
    andi.w  #0xFFF8, d1
    or.w  d0, d1
    addq.w  #0x5, d1
    cmp.w  SceneScroll_LastPlaneAYKey.w, d1
    beq.s  SceneScroll_StreamForegroundShortReturn
    move.w  d1, SceneScroll_LastPlaneAYKey.w
    .else
    bne.w  SceneScroll_StreamForegroundShortReturn
    tst.l  MapCamera_PlaneA_VelocityY.w
    beq.w  SceneScroll_StreamForegroundShortReturn
    .endif
    jsr  SceneMap_ExpandForegroundShortRowByVerticalDirection(pc)
    jmp  SceneMap_QueueForegroundShortRowByVerticalDirection(pc)
SceneScroll_StreamForegroundShortReturn:
    rts
    .if GH_PERF
/* Background horizontal first, then vertical, independently gated by bits 3/2,
 * nonzero full velocities, and 8-pixel tile-edge key changes. Direction is
 * selected by integer high-word sign.
 * @trash D0 D1 D2 D3 D4 D5 D6 D7 A0 A1 A2 A3 A4 A5
 * @effect Compose/queue up to one column and one row; no VDP/SR writes.
 * @note A6 preserved; same resource/arena requirements and variable CCR as above.
 */
    .else
/* Background horizontal first, then vertical, independently gated by bits 3/2
 * and nonzero full velocities. Direction is selected by integer high-word sign.
 * @trash D0 D1 D2 D3 D4 D5 D6 D7 A0 A1 A2 A3 A4 A5
 * @effect Compose/queue up to one column and one row; no VDP/SR writes.
 * @note A6 preserved; same resource/arena requirements and variable CCR as above.
 */
    .endif
SceneScroll_StreamBackgroundEdges:
    .if GH_PERF
    bsr.s  SceneScroll_StreamBackgroundHorizontalEdge
    .else
    jsr  SceneScroll_StreamBackgroundHorizontalEdge(pc)
    nop
    .endif
    btst  #SceneScroll_SuppressVerticalEdgesBit, PlaneB_ScrollControlFlags.w
    .if GH_PERF
    bne.s  SceneScroll_StreamBackgroundVerticalReturn
    move.l  MapCamera_PlaneB_VelocityY.w, d0
    beq.s  SceneScroll_StreamBackgroundVerticalReturn
    spl  d0
    andi.w  #0x0002, d0
    move.w  MapCamera_PlaneB_Y.w, d1
    andi.w  #0xFFF8, d1
    or.w  d0, d1
    addq.w  #0x1, d1
    cmp.w  SceneScroll_LastPlaneBYKey.w, d1
    beq.s  SceneScroll_StreamBackgroundVerticalReturn
    move.w  d1, SceneScroll_LastPlaneBYKey.w
    .else
    bne.w  SceneScroll_StreamBackgroundVerticalReturn
    tst.l  MapCamera_PlaneB_VelocityY.w
    beq.w  SceneScroll_StreamBackgroundVerticalReturn
    .endif
    jsr  SceneMap_ExpandBackgroundRowByVerticalDirection(pc)
    .if GH_PERF
    jmp  SceneMap_QueueBackgroundRowByVerticalDirection(pc)
    .else
    jsr  SceneMap_QueueBackgroundRowByVerticalDirection(pc)
    .endif
SceneScroll_StreamBackgroundVerticalReturn:
    rts
SceneScroll_StreamBackgroundHorizontalEdge:
    btst  #SceneScroll_SuppressHorizontalEdgesBit, PlaneB_ScrollControlFlags.w
    .if GH_PERF
    bne.s  SceneScroll_StreamBackgroundHorizontalReturn
    move.l  MapCamera_PlaneB_VelocityX.w, d0
    beq.s  SceneScroll_StreamBackgroundHorizontalReturn
    spl  d0
    andi.w  #0x0002, d0
    move.w  MapCamera_PlaneB_X.w, d1
    andi.w  #0xFFF8, d1
    or.w  d0, d1
    addq.w  #0x1, d1
    cmp.w  SceneScroll_LastPlaneBXKey.w, d1
    beq.s  SceneScroll_StreamBackgroundHorizontalReturn
    move.w  d1, SceneScroll_LastPlaneBXKey.w
    .else
    bne.w  SceneScroll_StreamBackgroundHorizontalReturn
    tst.l  MapCamera_PlaneB_VelocityX.w
    beq.w  SceneScroll_StreamBackgroundHorizontalReturn
    .endif
    jsr  SceneMap_ExpandBackgroundColumnByHorizontalDirection(pc)
    .if GH_PERF
    jmp  SceneMap_QueueBackgroundColumnByHorizontalDirection(pc)
    .else
    jsr  SceneMap_QueueBackgroundColumnByHorizontalDirection(pc)
    .endif
SceneScroll_StreamBackgroundHorizontalReturn:
    rts
/*
 * Cached R11 bit 1 clear (including mode 1): write -A.X/-B.X at offsets 0/2.
 * Otherwise bit 0 selects 28 cell words (stride $20) or 224 line words (stride
 * 4). Prefer Plane B if its flag bit 7 is clear, else A if its bit 7 is clear;
 * both set leaves RAM untouched. This is one selected lane, never both.
 * @trash D0 D1 A0
 * @effect Only RAM through HScrollDmaSource; other plane/padding retained.
 * @note D1 changes only in line fill (low word=$FFFF, upper preserved). A0 is
 *       source+2 for whole-plane, selected lane for cells, lane+$380 for lines.
 *       Normal write: NZ from final word, VC=0, X from NEG; skipped path uses
 *       the last flag test and keeps X. D0 upper word and all other GP preserved.
 */
SceneScroll_WriteHorizontalBuffer:
    movea.l  HScrollDmaSource.w, a0
    btst  #VDP_HScroll_ModeBit1, VdpRegisterCache_ScrollModeValue.w
    .if GH_PERF
    bne.s  SceneScroll_WriteHorizontalRows
    .else
    beq.w  SceneScroll_WriteHorizontalWholePlane
    bne.w  SceneScroll_WriteHorizontalRows
    .endif
SceneScroll_WriteHorizontalWholePlane:
    move.w  SceneCamera_PlaneA_X.w, d0
    neg.w  d0
    move.w  d0, (a0)+
    move.w  SceneCamera_PlaneB_X.w, d0
    neg.w  d0
    move.w  d0, (a0)
    rts
SceneScroll_WriteHorizontalRows:
    btst  #VDP_HScroll_ModeBit0, VdpRegisterCache_ScrollModeValue.w
    bne.w  SceneScroll_WriteHorizontalPerLine
    tst.b  PlaneB_ScrollControlFlags.w
    bpl.ps  SceneScroll_HorizontalCell_SelectPlaneB
    tst.b  PlaneA_ScrollControlFlags.w
    bmi.ps  SceneScroll_HorizontalCell_Return
    move.w  SceneCamera_PlaneA_X.w, d0
    bra.ps  SceneScroll_HorizontalCell_FillRows
SceneScroll_HorizontalCell_SelectPlaneB:
    addq.w  #SceneScroll_PlaneBWordOffset, a0
    move.w  SceneCamera_PlaneB_X.w, d0
SceneScroll_HorizontalCell_FillRows:
    neg.w  d0
    move.w  d0, (a0)
    move.w  d0, SceneScroll_HorizontalCellStride(a0)
    move.w  d0, 2*SceneScroll_HorizontalCellStride(a0)
    move.w  d0, 3*SceneScroll_HorizontalCellStride(a0)
    move.w  d0, 4*SceneScroll_HorizontalCellStride(a0)
    move.w  d0, 5*SceneScroll_HorizontalCellStride(a0)
    move.w  d0, 6*SceneScroll_HorizontalCellStride(a0)
    move.w  d0, 7*SceneScroll_HorizontalCellStride(a0)
    move.w  d0, 8*SceneScroll_HorizontalCellStride(a0)
    move.w  d0, 9*SceneScroll_HorizontalCellStride(a0)
    move.w  d0, 10*SceneScroll_HorizontalCellStride(a0)
    move.w  d0, 11*SceneScroll_HorizontalCellStride(a0)
    move.w  d0, 12*SceneScroll_HorizontalCellStride(a0)
    move.w  d0, 13*SceneScroll_HorizontalCellStride(a0)
    move.w  d0, 14*SceneScroll_HorizontalCellStride(a0)
    move.w  d0, 15*SceneScroll_HorizontalCellStride(a0)
    move.w  d0, 16*SceneScroll_HorizontalCellStride(a0)
    move.w  d0, 17*SceneScroll_HorizontalCellStride(a0)
    move.w  d0, 18*SceneScroll_HorizontalCellStride(a0)
    move.w  d0, 19*SceneScroll_HorizontalCellStride(a0)
    move.w  d0, 20*SceneScroll_HorizontalCellStride(a0)
    move.w  d0, 21*SceneScroll_HorizontalCellStride(a0)
    move.w  d0, 22*SceneScroll_HorizontalCellStride(a0)
    move.w  d0, 23*SceneScroll_HorizontalCellStride(a0)
    move.w  d0, 24*SceneScroll_HorizontalCellStride(a0)
    move.w  d0, 25*SceneScroll_HorizontalCellStride(a0)
    move.w  d0, 26*SceneScroll_HorizontalCellStride(a0)
    move.w  d0, 27*SceneScroll_HorizontalCellStride(a0)
SceneScroll_HorizontalCell_Return:
    rts
SceneScroll_WriteHorizontalPerLine:
    tst.b  PlaneB_ScrollControlFlags.w
    bpl.ps  SceneScroll_HorizontalLine_SelectPlaneB
    tst.b  PlaneA_ScrollControlFlags.w
    bmi.w  SceneScroll_HorizontalLine_Return
    move.w  SceneCamera_PlaneA_X.w, d0
    bra.ps  SceneScroll_HorizontalLine_Prepare
SceneScroll_HorizontalLine_SelectPlaneB:
    addq.w  #SceneScroll_PlaneBWordOffset, a0
    move.w  SceneCamera_PlaneB_X.w, d0
SceneScroll_HorizontalLine_Prepare:
    neg.w  d0
    .if GH_PERF
    /* 224 lines = 7 iterations x 32 interleaved words (preserves D1 high word). */
    move.w  #7-1, d1
    .else
    move.w  #SceneScroll_HorizontalCellCount-1, d1
    .endif
SceneScroll_HorizontalLine_FillLoop:
    .if GH_PERF == 0
    move.w  d0, (a0)
    move.w  d0, SceneScroll_PlanePairBytes(a0)
    move.w  d0, 2*SceneScroll_PlanePairBytes(a0)
    move.w  d0, 3*SceneScroll_PlanePairBytes(a0)
    move.w  d0, 4*SceneScroll_PlanePairBytes(a0)
    move.w  d0, 5*SceneScroll_PlanePairBytes(a0)
    move.w  d0, 6*SceneScroll_PlanePairBytes(a0)
    move.w  d0, 7*SceneScroll_PlanePairBytes(a0)
    lea.l  8*SceneScroll_PlanePairBytes(a0), a0
    dbra  d1, SceneScroll_HorizontalLine_FillLoop
SceneScroll_HorizontalLine_Return:
    rts
/*
 * Whole-plane: A.Y-ScreenShakeXOffset / B.Y-ScreenShakeYOffset at offsets 0/2.
 * The X/Y names reflect the producer; this consumer uses them as plane A/B
 * vertical corrections. Per-two-tile mode prefers B if bit 6 clear, else A if
 * bit 6 clear; both set preserves RAM. Fill 40 selected-lane words, stride 4:
 * the full $A0-byte staging span, twice the VBlank VSRAM transfer's $50 bytes.
 * @trash D0 D1 A0
 * @effect Only RAM through VScrollDmaSource; other lane retained.
 * @note Whole-plane changes D1.w and A0=source+2; column fill changes D0.w and
 *       A0=selected lane. Upper data words preserved. Writes leave NZ from last
 *       word, VC=0, X from SUB; skipped path only changes Z via BTST. No queue.
 */
SceneScroll_WriteVerticalBuffer:
    movea.l  VScrollDmaSource.w, a0
    btst  #VDP_VScroll_PerTwoTilesBit, VdpRegisterCache_ScrollModeValue.w
    beq.w  SceneScroll_WriteVerticalWholePlane
    bne.w  SceneScroll_WriteVerticalPerColumn
SceneScroll_WriteVerticalWholePlane:
    move.w  SceneCamera_PlaneA_Y.w, d1
    sub.w  ScreenShakeXOffset.w, d1
    move.w  d1, (a0)+
    move.w  SceneCamera_PlaneB_Y.w, d1
    sub.w  ScreenShakeYOffset.w, d1
    move.w  d1, (a0)
    rts
SceneScroll_WriteVerticalPerColumn:
    btst  #SceneScroll_ExternalVerticalBufferBit, PlaneB_ScrollControlFlags.w
    beq.w  SceneScroll_VerticalColumn_SelectPlaneB
    btst  #SceneScroll_ExternalVerticalBufferBit, PlaneA_ScrollControlFlags.w
    bne.w  SceneScroll_VerticalColumn_Return
    move.w  SceneCamera_PlaneA_Y.w, d0
    sub.w  ScreenShakeXOffset.w, d0
    bra.w  SceneScroll_VerticalColumn_Fill
SceneScroll_VerticalColumn_SelectPlaneB:
    addq.w  #SceneScroll_PlaneBWordOffset, a0
    move.w  SceneCamera_PlaneB_Y.w, d0
    sub.w  ScreenShakeYOffset.w, d0
SceneScroll_VerticalColumn_Fill:
    .endif
    move.w  d0, (a0)
    move.w  d0, SceneScroll_PlanePairBytes(a0)
    move.w  d0, 2*SceneScroll_PlanePairBytes(a0)
    move.w  d0, 3*SceneScroll_PlanePairBytes(a0)
    move.w  d0, 4*SceneScroll_PlanePairBytes(a0)
    move.w  d0, 5*SceneScroll_PlanePairBytes(a0)
    move.w  d0, 6*SceneScroll_PlanePairBytes(a0)
    move.w  d0, 7*SceneScroll_PlanePairBytes(a0)
    move.w  d0, 8*SceneScroll_PlanePairBytes(a0)
    move.w  d0, 9*SceneScroll_PlanePairBytes(a0)
    move.w  d0, 10*SceneScroll_PlanePairBytes(a0)
    move.w  d0, 11*SceneScroll_PlanePairBytes(a0)
    move.w  d0, 12*SceneScroll_PlanePairBytes(a0)
    move.w  d0, 13*SceneScroll_PlanePairBytes(a0)
    move.w  d0, 14*SceneScroll_PlanePairBytes(a0)
    move.w  d0, 15*SceneScroll_PlanePairBytes(a0)
    move.w  d0, 16*SceneScroll_PlanePairBytes(a0)
    move.w  d0, 17*SceneScroll_PlanePairBytes(a0)
    move.w  d0, 18*SceneScroll_PlanePairBytes(a0)
    move.w  d0, 19*SceneScroll_PlanePairBytes(a0)
    move.w  d0, 20*SceneScroll_PlanePairBytes(a0)
    move.w  d0, 21*SceneScroll_PlanePairBytes(a0)
    move.w  d0, 22*SceneScroll_PlanePairBytes(a0)
    move.w  d0, 23*SceneScroll_PlanePairBytes(a0)
    move.w  d0, 24*SceneScroll_PlanePairBytes(a0)
    move.w  d0, 25*SceneScroll_PlanePairBytes(a0)
    move.w  d0, 26*SceneScroll_PlanePairBytes(a0)
    move.w  d0, 27*SceneScroll_PlanePairBytes(a0)
    move.w  d0, 28*SceneScroll_PlanePairBytes(a0)
    move.w  d0, 29*SceneScroll_PlanePairBytes(a0)
    move.w  d0, 30*SceneScroll_PlanePairBytes(a0)
    move.w  d0, 31*SceneScroll_PlanePairBytes(a0)
    .if GH_PERF
    lea.l  32*SceneScroll_PlanePairBytes(a0), a0
    dbra  d1, SceneScroll_HorizontalLine_FillLoop
SceneScroll_HorizontalLine_Return:
    rts
/*
 * Whole-plane: A.Y-ScreenShakeXOffset / B.Y-ScreenShakeYOffset at offsets 0/2.
 * The X/Y names reflect the producer; this consumer uses them as plane A/B
 * vertical corrections. Per-two-tile mode prefers B if bit 6 clear, else A if
 * bit 6 clear; both set preserves RAM. Fill 20 selected-lane words, stride 4:
 * the exact $50-byte VBlank VSRAM transfer span (20 Plane A + 20 Plane B words).
 * @trash D0 D1 A0
 * @effect Only RAM through VScrollDmaSource; other lane retained.
 * @note Whole-plane changes D1.w and A0=source+2; column fill changes D0.w and
 *       A0=selected lane. Upper data words preserved. Writes leave NZ from last
 *       word, VC=0, X from SUB; skipped path only changes Z via BTST. No queue.
 */
SceneScroll_WriteVerticalBuffer:
    movea.l  VScrollDmaSource.w, a0
    btst  #VDP_VScroll_PerTwoTilesBit, VdpRegisterCache_ScrollModeValue.w
    bne.s  SceneScroll_WriteVerticalPerColumn
SceneScroll_WriteVerticalWholePlane:
    move.w  SceneCamera_PlaneA_Y.w, d1
    sub.w  ScreenShakeXOffset.w, d1
    move.w  d1, (a0)+
    move.w  SceneCamera_PlaneB_Y.w, d1
    sub.w  ScreenShakeYOffset.w, d1
    move.w  d1, (a0)
    rts
SceneScroll_WriteVerticalPerColumn:
    btst  #SceneScroll_ExternalVerticalBufferBit, PlaneB_ScrollControlFlags.w
    beq.s  SceneScroll_VerticalColumn_SelectPlaneB
    btst  #SceneScroll_ExternalVerticalBufferBit, PlaneA_ScrollControlFlags.w
    bne.s  SceneScroll_VerticalColumn_Return
    move.w  SceneCamera_PlaneA_Y.w, d0
    sub.w  ScreenShakeXOffset.w, d0
    bra.s  SceneScroll_VerticalColumn_Fill
SceneScroll_VerticalColumn_SelectPlaneB:
    addq.w  #SceneScroll_PlaneBWordOffset, a0
    move.w  SceneCamera_PlaneB_Y.w, d0
    sub.w  ScreenShakeYOffset.w, d0
SceneScroll_VerticalColumn_Fill:
    move.w  d0, (a0)
    move.w  d0, SceneScroll_PlanePairBytes(a0)
    move.w  d0, 2*SceneScroll_PlanePairBytes(a0)
    move.w  d0, 3*SceneScroll_PlanePairBytes(a0)
    move.w  d0, 4*SceneScroll_PlanePairBytes(a0)
    move.w  d0, 5*SceneScroll_PlanePairBytes(a0)
    move.w  d0, 6*SceneScroll_PlanePairBytes(a0)
    move.w  d0, 7*SceneScroll_PlanePairBytes(a0)
    move.w  d0, 8*SceneScroll_PlanePairBytes(a0)
    move.w  d0, 9*SceneScroll_PlanePairBytes(a0)
    move.w  d0, 10*SceneScroll_PlanePairBytes(a0)
    move.w  d0, 11*SceneScroll_PlanePairBytes(a0)
    move.w  d0, 12*SceneScroll_PlanePairBytes(a0)
    move.w  d0, 13*SceneScroll_PlanePairBytes(a0)
    move.w  d0, 14*SceneScroll_PlanePairBytes(a0)
    move.w  d0, 15*SceneScroll_PlanePairBytes(a0)
    move.w  d0, 16*SceneScroll_PlanePairBytes(a0)
    move.w  d0, 17*SceneScroll_PlanePairBytes(a0)
    move.w  d0, 18*SceneScroll_PlanePairBytes(a0)
    move.w  d0, 19*SceneScroll_PlanePairBytes(a0)
    .else
    move.w  d0, 32*SceneScroll_PlanePairBytes(a0)
    move.w  d0, 33*SceneScroll_PlanePairBytes(a0)
    move.w  d0, 34*SceneScroll_PlanePairBytes(a0)
    move.w  d0, 35*SceneScroll_PlanePairBytes(a0)
    move.w  d0, 36*SceneScroll_PlanePairBytes(a0)
    move.w  d0, 37*SceneScroll_PlanePairBytes(a0)
    move.w  d0, 38*SceneScroll_PlanePairBytes(a0)
    move.w  d0, 39*SceneScroll_PlanePairBytes(a0)
    .endif
SceneScroll_VerticalColumn_Return:
    rts

/*
 * Advance eight Q16.16 map/scene coordinate longs modulo 2^32, then publish
 * Plane A scene integer words minus $80 modulo 2^16 as collision origins.
 * RuntimeControlFlags bit 7 skips both integration and origin publication.
 * @output D0.l active path: final Plane B scene X velocity
 * @output D1.l active path: final Plane B scene Y velocity
 * @trash D0 D1
 * @effect Coordinate longs and collision origins only; no queue/VDP writes.
 * @note Active CCR/X follows final ADD.l to SceneCamera_PlaneB_Y. Skip preserves
 *       all GP/X, leaves NZVC=$8 from TST.b. No clamp or origin refresh on skip.
 */
SceneScroll_IntegrateCoordinates:
    tst.b  RuntimeControlFlags.w
    bmi.ps  SceneScroll_IntegrateReturn
    move.l  MapCamera_PlaneA_VelocityX.w, d0
    add.l  d0, MapCamera_PlaneA_X.w
    move.l  MapCamera_PlaneA_VelocityY.w, d1
    add.l  d1, MapCamera_PlaneA_Y.w
    move.l  MapCamera_PlaneB_VelocityX.w, d0
    add.l  d0, MapCamera_PlaneB_X.w
    move.l  MapCamera_PlaneB_VelocityY.w, d1
    add.l  d1, MapCamera_PlaneB_Y.w
    move.l  SceneCamera_PlaneA_VelocityX.w, d0
    add.l  d0, SceneCamera_PlaneA_X.w
    move.w  SceneCamera_PlaneA_X.w, d0
    subi.w  #SceneScroll_CollisionOriginBias, d0
    move.w  d0, CollisionMapOriginX.w
    move.l  SceneCamera_PlaneA_VelocityY.w, d1
    add.l  d1, SceneCamera_PlaneA_Y.w
    move.w  SceneCamera_PlaneA_Y.w, d1
    subi.w  #SceneScroll_CollisionOriginBias, d1
    move.w  d1, CollisionMapOriginY.w
    move.l  SceneCamera_PlaneB_VelocityX.w, d0
    add.l  d0, SceneCamera_PlaneB_X.w
    move.l  SceneCamera_PlaneB_VelocityY.w, d1
    add.l  d1, SceneCamera_PlaneB_Y.w
SceneScroll_IntegrateReturn:
    rts

/* Full foreground ring, one wide directional row and one directional column,
 * then direct 32-row Plane A upload. Ignores stream suppression/short-row flag.
 * @trash D0 D1 D2 D3 D4 D5 D6 D7 A0 A1 A2 A3 A4 A5
 * @effect Foreground RAM/VRAM; uploader cache effects, no queued records.
 * @note A6 preserved. Valid resources and supervisor/cache entry required;
 *       direct upload restores SR as it stood after expansion, not entry CCR.
 */
SceneMap_InitializeForeground:
    .if GH_PERF
    clr.l  SceneScroll_LastPlaneAXKey.w
    .endif
    jsr  MapCompositor_ExpandVisibleArea(pc)
    jsr  SceneMap_ExpandForegroundWideRowByVerticalDirection(pc)
    jsr  SceneMap_ExpandForegroundColumnByHorizontalDirection(pc)
    jmp  SceneMap_UploadForegroundPlane(pc)

/* Full background ring plus directional row/column, then direct Plane B DMA.
 * @trash D0 D1 D2 D3 D4 D5 D6 D7 A0 A1 A2 A3 A4 A5
 * @effect Background RAM/VRAM and VdpControlCommandScratch; no queued records.
 * @note Same resource/SR/GP requirements as foreground. Ignores suppression bits.
 */
SceneMap_InitializeBackground:
    .if GH_PERF
    clr.l  SceneScroll_LastPlaneBXKey.w
    .endif
    jsr  SceneMap_ExpandBackgroundVisibleRows(pc)
    jsr  SceneMap_ExpandBackgroundRowByVerticalDirection(pc)
    jsr  SceneMap_ExpandBackgroundColumnByHorizontalDirection(pc)
    jmp  SceneMap_UploadBackgroundPlane(pc)
