/* MODULE OWNERSHIP */
/* @module menu_vscroll_pattern $020172 $0201C2 */
/* @region m68k_code menu_initialize_vscroll_dma_pattern $020172 $020198 */
/* @region structured_data menu_vscroll_plane_b_offsets $020198 $0201C0 */
/* @region m68k_code menu_vscroll_safety_return $0201C0 $0201C2 */
/* END MODULE OWNERSHIP */
/*
 * Shared menu VScroll pattern used by OPTIONS and GAME OVER / CONTINUE.
 *
 * VScrollDmaSource points at the source buffer uploaded to VSRAM. This routine fills
 * the Plane-B word of successive interleaved Plane-A/Plane-B pairs and enables
 * the 40-word VSRAM DMA mode. Only the first 20 source values reach hardware.
 *
 * The original loop nevertheless copies 32 words: after the 20-word symmetric
 * table it reads the safety RTS and the first words of the following SEGA-logo
 * routine. Those extra 12 values land beyond the 40-word DMA range and are not
 * transferred. The overread is retained exactly rather than fixed.
 */

    .section .rom.menu_vscroll_pattern,"ax",@progbits

    .global Menu_InitializeVScrollDmaPattern

#include "../../gnu/hardware/vdp.inc"
    .include "../../gnu/game_ram.inc"

/*
 * Install the fixed Plane-B column profile; preserve Plane-A lane contents.
 * OPTIONS and CONTINUE subsequently move Plane A while bit 6 protects this B lane.
 * @trash D0 A0 A1
 * @effect Sets cached VDP R11 bit 2; replaces PlaneB_ScrollControlFlags with 0x40.
 * @effect Writes 32 words at source+2+4*i (i=0..31), not just the 20 profile words.
 * @note Requires an even writable source covering through source+0x7F; no guard.
 *       D0.w=0xFFFF (upper word retained), A0=source+0x82, A1=table+0x40.
 *       Final NZVC=0 from the last overread word (0x6100); X and SR upper bits
 *       retained, SP balanced. No DMA enqueue or immediate hardware writes.
 * @evidence Confirmed
 */
Menu_InitializeVScrollDmaPattern:
    bset  #VDP_VScroll_PerTwoTilesBit, VdpRegisterCache_ScrollModeValue.w
    move.b  #PlaneScroll_ManualVertical, PlaneB_ScrollControlFlags.w
    movea.l  VScrollDmaSource.w, a0
    addq.w  #0x2, a0
    lea.l  Menu_VScrollPlaneBOffsets(pc), a1
    .if GH_PERF == 0
    nop
    .endif
    move.w  #0x1F, d0
Menu_VScrollCopyLoop:
    move.w  (a1)+, (a0)
    addq.w  #0x4, a0
    dbra  d0, Menu_VScrollCopyLoop
    rts

Menu_VScrollPlaneBOffsets:
/*
 * Twenty signed offsets: -3,-2,-2,-1,-1,-1, eight zeroes, then mirror.
 */
    .2byte  -3,-2,-2,-1,-1,-1
    .2byte  0,0,0,0,0,0,0,0
    .2byte  -1,-1,-1,-2,-2,-3

/* Unreferenced RTS, also consumed as overread word 20 by the copy above. */
Menu_VScrollSafetyReturn:
    rts
