/* MODULE OWNERSHIP */
/* @module scene_map_edge_helpers $00970C $0098AC */
/* @region m68k_code scene_map_edge_helpers $00970C $0098AC */
/* @external MapCompositor_ExpandVisibleArea $0098AC */
/* @external SceneMap_ExpandBackgroundColumn $00A1F8 */
/* @external SceneMap_ExpandBackgroundRow $00A130 */
/* @external SceneMap_ExpandBackgroundVisibleRows $009AD0 */
/* @external SceneMap_ExpandForegroundColumn $009E30 */
/* @external SceneMap_ExpandForegroundShort $009CA6 */
/* @external SceneMap_ExpandForegroundWide $009C02 */
/* @external SceneMap_QueueBackgroundColumnUpload $00A2AA */
/* @external SceneMap_QueueBackgroundRowUpload $00A1C8 */
/* @external SceneMap_QueueForegroundColumnUpload $009EFC */
/* @external SceneMap_QueueForegroundRowUpload $009D4A */
/* @external SceneMap_QueueForegroundRowSegmentUpload $009DBC */
/* @external SceneMap_UploadBackgroundPlane $009B94 */
/* @external SceneMap_UploadForegroundPlane $009974 */
/* END MODULE OWNERSHIP */
/*
 * Plane-camera reset and edge selection for the foreground/background rings.
 * Expansion writes RAM; the separate queue entries reload the camera before
 * publishing DMA. Direction is the sign of the velocity's integer high word:
 * zero selects the positive side. All coordinate arithmetic wraps at 16 bits.
 * No boundary-crossing test, speed clamp or queue-capacity check lives here.
 */

    .section .rom.scene_map_edge_helpers,"ax",@progbits

    .global SceneMap_InitializePlaneACamera
    .global SceneMap_InitializePlaneBCamera
    .global SceneMap_ExpandForegroundWideRowByVerticalDirection
    .global SceneMap_ExpandForegroundShortRowByVerticalDirection
    .global SceneMap_ExpandForegroundColumnByHorizontalDirection
    .global SceneMap_ExpandBackgroundRowByVerticalDirection
    .global SceneMap_ExpandBackgroundColumnByHorizontalDirection
    .global SceneMap_QueueForegroundWideRowByVerticalDirection
    .global SceneMap_QueueForegroundShortRowByVerticalDirection
    .global SceneMap_QueueForegroundColumnByHorizontalDirection
    .global SceneMap_QueueBackgroundRowByVerticalDirection
    .global SceneMap_QueueBackgroundColumnByHorizontalDirection

    .extern MapCompositor_ExpandVisibleArea
    .extern SceneMap_ExpandBackgroundColumn
    .extern SceneMap_ExpandBackgroundRow
    .extern SceneMap_ExpandBackgroundVisibleRows
    .extern SceneMap_ExpandForegroundColumn
    .extern SceneMap_ExpandForegroundShort
    .extern SceneMap_ExpandForegroundWide
    .extern SceneMap_QueueBackgroundColumnUpload
    .extern SceneMap_QueueBackgroundRowUpload
    .extern SceneMap_QueueForegroundColumnUpload
    .extern SceneMap_QueueForegroundRowUpload
    .extern SceneMap_QueueForegroundRowSegmentUpload
    .extern SceneMap_UploadForegroundPlane
    .extern SceneMap_UploadBackgroundPlane

    .include "../gnu/game_ram.inc"

    .equ SceneEdge_LeftMargin, 0x60
    .equ SceneEdge_RightMargin, 0x180
    .equ SceneEdge_ForegroundTopMargin, 0x80
    .equ SceneEdge_ForegroundBottomExpansion, 0x160
    .equ SceneEdge_BottomUpload, 0xe0
    /* Keep SUBI #$FFC0: the shipped encoding adds $40 modulo 16 bits. */
    .equ SceneEdge_ShortRowSubtract, 0xffc0

/* Reset only Plane A map/scene coordinates and velocities, not collision
 * origins, flags or resources. Map X=$00800000; all other selected longs=0.
 * @trash D0 D1 D2 D3 D4 D5 D6 D7 A0 A1 A2 A3 A4 A5
 * @effect Compose the complete foreground RAM ring; direct 32-row VRAM DMA.
 * @note A6 preserved. Supervisor entry/cache/resources required. The uploader
 *       restores its entry SR (after composition), not this routine's entry CCR.
 */
SceneMap_InitializePlaneACamera:
    move.l  #0x800000, MapCamera_PlaneA_X.w
    move.l  #0x0, MapCamera_PlaneA_Y.w
    clr.l  SceneCamera_PlaneA_X.w
    clr.l  SceneCamera_PlaneA_Y.w
    clr.l  MapCamera_PlaneA_VelocityX.w
    clr.l  MapCamera_PlaneA_VelocityY.w
    clr.l  SceneCamera_PlaneA_VelocityX.w
    clr.l  SceneCamera_PlaneA_VelocityY.w
    bsr.w  MapCompositor_ExpandVisibleArea
    bra.w  SceneMap_UploadForegroundPlane
/* Plane B counterpart: complete 64x32 RAM ring and direct Plane B DMA.
 * @trash D0 D1 D2 D3 D4 D5 D6 D7 A0 A1 A2 A3 A4 A5
 * @effect Reset only Plane B coordinate/velocity longs; map X=$00800000.
 * @note Same resource/cache/SR requirements as Plane A; A6 preserved.
 */
SceneMap_InitializePlaneBCamera:
    move.l  #0x800000, MapCamera_PlaneB_X.w
    move.l  #0x0, MapCamera_PlaneB_Y.w
    clr.l  SceneCamera_PlaneB_X.w
    clr.l  SceneCamera_PlaneB_Y.w
    clr.l  MapCamera_PlaneB_VelocityX.w
    clr.l  MapCamera_PlaneB_VelocityY.w
    clr.l  SceneCamera_PlaneB_VelocityX.w
    clr.l  SceneCamera_PlaneB_VelocityY.w
    bsr.w  SceneMap_ExpandBackgroundVisibleRows
    bra.w  SceneMap_UploadBackgroundPlane
/* Foreground expansion entries: wide/short rows begin at X-$60 / X+$40
 * and Y-$80 (negative Y speed) / Y+$160 (otherwise). A column begins at
 * X-$60 / X+$180 by X-speed sign and Y-$80. Expand two tile rows across
 * 16/11 metatiles, or two tile columns across 16 metatiles, respectively.
 * @trash D0 D1 D2 D3 D4 D5 D6 D7 A0 A1 A2 A3 A4 A5
 * @effect Foreground ring only; no queue/VDP writes. A6 preserved.
 * @note Result registers/CCR follow the selected expander, not a status code.
 */
SceneMap_ExpandForegroundWideRowByVerticalDirection:
    move.w  MapCamera_PlaneA_X.w, d0
    move.w  MapCamera_PlaneA_Y.w, d1
    subi.w  #SceneEdge_LeftMargin, d0
    tst.w  MapCamera_PlaneA_VelocityY.w
    bmi.opt  SceneMap_ExpandForegroundWideTopEdge
    addi.w  #SceneEdge_ForegroundBottomExpansion, d1
    bra.w  SceneMap_ExpandForegroundWide
SceneMap_ExpandForegroundWideTopEdge:
    subi.w  #SceneEdge_ForegroundTopMargin, d1
    bra.w  SceneMap_ExpandForegroundWide
/* @trash D0 D1 D2 D3 D4 D5 D6 D7 A0 A1 A2 A3 A4 A5
 * @effect Short-row variant of the foreground expansion contract above.
 */
SceneMap_ExpandForegroundShortRowByVerticalDirection:
    move.w  MapCamera_PlaneA_X.w, d0
    move.w  MapCamera_PlaneA_Y.w, d1
    subi.w  #SceneEdge_ShortRowSubtract, d0
    tst.w  MapCamera_PlaneA_VelocityY.w
    bmi.opt  SceneMap_ExpandForegroundShortTopEdge
    addi.w  #SceneEdge_ForegroundBottomExpansion, d1
    bra.w  SceneMap_ExpandForegroundShort
SceneMap_ExpandForegroundShortTopEdge:
    subi.w  #SceneEdge_ForegroundTopMargin, d1
    bra.w  SceneMap_ExpandForegroundShort
/* @trash D0 D1 D2 D3 D4 D5 D6 D7 A0 A1 A2 A3 A4 A5
 * @effect Column variant of the foreground expansion contract above.
 */
SceneMap_ExpandForegroundColumnByHorizontalDirection:
    move.w  MapCamera_PlaneA_X.w, d0
    move.w  MapCamera_PlaneA_Y.w, d1
    subi.w  #SceneEdge_ForegroundTopMargin, d1
    tst.w  MapCamera_PlaneA_VelocityX.w
    bmi.opt  SceneMap_ExpandForegroundLeftEdge
    addi.w  #SceneEdge_RightMargin, d0
    bra.w  SceneMap_ExpandForegroundColumn
SceneMap_ExpandForegroundLeftEdge:
    subi.w  #SceneEdge_LeftMargin, d0
    bra.w  SceneMap_ExpandForegroundColumn
/* Background row: X-$60, Y (negative speed) / Y+$E0 (otherwise), 64 words.
 * @trash D0 D1 D2 D3 D4 D5 D6 D7 A0 A1 A2 A3 A4 A5
 * @effect One background tile row; no queue/VDP writes. A6 preserved.
 * @note No foreground-style Y-$80 subtraction. CCR follows the expander.
 */
SceneMap_ExpandBackgroundRowByVerticalDirection:
    move.w  MapCamera_PlaneB_X.w, d0
    move.w  MapCamera_PlaneB_Y.w, d1
    subi.w  #SceneEdge_LeftMargin, d0
    tst.w  MapCamera_PlaneB_VelocityY.w
    bmi.w  SceneMap_ExpandBackgroundRow
    addi.w  #SceneEdge_BottomUpload, d1
    bra.w  SceneMap_ExpandBackgroundRow
/* Background column: X-$60 / X+$180, camera Y, one column of 32 words.
 * @trash D0 D1 D2 D3 D4 D5 D6 D7 A0 A1 A2 A3 A4 A5
 * @effect Background ring only; no queue/VDP writes. A6 preserved.
 */
SceneMap_ExpandBackgroundColumnByHorizontalDirection:
    move.w  MapCamera_PlaneB_X.w, d0
    move.w  MapCamera_PlaneB_Y.w, d1
    tst.w  MapCamera_PlaneB_VelocityX.w
    bmi.opt  SceneMap_ExpandBackgroundLeftEdge
    addi.w  #SceneEdge_RightMargin, d0
    bra.w  SceneMap_ExpandBackgroundColumn
SceneMap_ExpandBackgroundLeftEdge:
    subi.w  #SceneEdge_LeftMargin, d0
    bra.w  SceneMap_ExpandBackgroundColumn
/* Foreground row queues reload Y, choosing Y / Y+$E0 by Y-speed sign.
 * X is loaded/adjusted but not used by the row publisher. Wide queues one
 * or two complete rows (flag bit 5); short queues columns 8..39 of one row.
 * @trash D0 D1 D2 D3 A0
 * @effect Publish one 16-byte DMA record; no staging allocation/VDP writes.
 * @note Caller has composed the ring and owns sufficient arena space. CCR
 *       follows the publisher; neither queue entry tests velocity magnitude.
 */
SceneMap_QueueForegroundWideRowByVerticalDirection:
    move.w  MapCamera_PlaneA_X.w, d0
    move.w  MapCamera_PlaneA_Y.w, d1
    subi.w  #SceneEdge_LeftMargin, d0
    tst.w  MapCamera_PlaneA_VelocityY.w
    bmi.w  SceneMap_QueueForegroundRowUpload
    addi.w  #SceneEdge_BottomUpload, d1
    bra.w  SceneMap_QueueForegroundRowUpload
/* @trash D0 D1 D2 D3 A0
 * @effect Short-row segment queue; otherwise the row queue contract above.
 */
SceneMap_QueueForegroundShortRowByVerticalDirection:
    move.w  MapCamera_PlaneA_X.w, d0
    move.w  MapCamera_PlaneA_Y.w, d1
    subi.w  #SceneEdge_ShortRowSubtract, d0
    tst.w  MapCamera_PlaneA_VelocityY.w
    bmi.w  SceneMap_QueueForegroundRowSegmentUpload
    addi.w  #SceneEdge_BottomUpload, d1
    bra.w  SceneMap_QueueForegroundRowSegmentUpload
/* X-$60 / X+$180, Y-$80, reloaded independently of expansion outputs.
 * @trash D0 D1 D2 D3 A0 A1 A2 A3 A4
 * @effect Queue one/two foreground columns (bit 4); single gathers 64 or 72
 *         bytes, pair 128. DMA consumes only 64 bytes per column.
 * @note A4 changes only for the pair. Other queue preconditions as above.
 */
SceneMap_QueueForegroundColumnByHorizontalDirection:
    move.w  MapCamera_PlaneA_X.w, d0
    move.w  MapCamera_PlaneA_Y.w, d1
    subi.w  #SceneEdge_ForegroundTopMargin, d1
    tst.w  MapCamera_PlaneA_VelocityX.w
    bmi.opt  SceneMap_QueueForegroundLeftEdge
    addi.w  #SceneEdge_RightMargin, d0
    bra.w  SceneMap_QueueForegroundColumnUpload
SceneMap_QueueForegroundLeftEdge:
    subi.w  #SceneEdge_LeftMargin, d0
    bra.w  SceneMap_QueueForegroundColumnUpload
/* @trash D0 D1 D2 D3 A0
 * @effect Queue the background row at Y / Y+$E0; one 16-byte record.
 * @note X-$60 is unused by publication. Same arena/CCR contract as above.
 */
SceneMap_QueueBackgroundRowByVerticalDirection:
    move.w  MapCamera_PlaneB_X.w, d0
    move.w  MapCamera_PlaneB_Y.w, d1
    subi.w  #SceneEdge_LeftMargin, d0
    tst.w  MapCamera_PlaneB_VelocityY.w
    bmi.w  SceneMap_QueueBackgroundRowUpload
    addi.w  #SceneEdge_BottomUpload, d1
    bra.w  SceneMap_QueueBackgroundRowUpload
/* @trash D0 D1 D2 D3 A0 A1 A2
 * @effect Queue X-$60 / X+$180; gather all 32 background rows (64 bytes).
 * @note Camera Y is reloaded but unused by gathering. No VDP writes.
 */
SceneMap_QueueBackgroundColumnByHorizontalDirection:
    move.w  MapCamera_PlaneB_X.w, d0
    move.w  MapCamera_PlaneB_Y.w, d1
    tst.w  MapCamera_PlaneB_VelocityX.w
    bmi.opt  SceneMap_QueueBackgroundLeftEdge
    addi.w  #SceneEdge_RightMargin, d0
    bra.w  SceneMap_QueueBackgroundColumnUpload
SceneMap_QueueBackgroundLeftEdge:
    subi.w  #SceneEdge_LeftMargin, d0
    bra.w  SceneMap_QueueBackgroundColumnUpload
