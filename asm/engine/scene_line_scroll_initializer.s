/* MODULE OWNERSHIP */
/* @module scene_line_scroll_initializer $0081D0 $008238 */
/* @region m68k_code scene_line_scroll_initializer $0081D0 $0081F8 */
/* @region structured_data scene_line_scroll_initial_values $0081F8 $008238 */
/* END MODULE OWNERSHIP */
/*
 * Initialize the two 200-row fixed-point line-scroll work arrays.
 *
 * Spaceflight adds the signed steps, Ending subtracts them; Final Stage also
 * consumes the native profile when reseeding bands. All publish integer
 * offsets to the Plane B half of the interleaved HScroll buffer.
 */

    .section .rom.scene_line_scroll_initializer,"ax",@progbits

    .global SceneLineScroll_Initialize
    .global SceneLineScroll_InitialValues

    .include "../gnu/game_ram.inc"

/* @output D0.w $FFFF; upper word retained
 * @output D1.l zero
 * @output D2.w zero; upper word retained
 * @output A0.l native sixteen-entry profile address
 * @output A1.l $FFFFAD80, exclusive offset-array end
 * @output A2.l $FFFFB180, exclusive delta-array end
 * @trash D0-D2 A0-A2
 * @preserve D3-D7 A3-A6
 * @effect Clears 200 long offsets and seeds 200 Q16.16 deltas using
 *         (199-row)&15. Retains array padding; no VDP or queue writes.
 * @note No caller register input; upper SR retained.
 *       Final CCR: N=1, Z/V/C/X=0 from profile entry 0 and its index shift.
 */
SceneLineScroll_Initialize:
    lea.l  SceneLineScroll_InitialValues(pc), a0
    .if GH_PERF == 0
    nop
    .endif
    lea.l  SceneLineScrollOffsets.w, a1
    lea.l  SceneLineScrollDeltas.w, a2
    moveq  #0, d1
    move.w  #SceneLineScroll_RowCount-1, d0
SceneLineScroll_InitializeLoop:
    move.l  d1, (a1)+
    move.w  d0, d2
    andi.w  #0xF, d2
    asl.w  #0x2, d2
    move.l  (a0, d2.w), (a2)+
    dbra  d0, SceneLineScroll_InitializeLoop
    rts

SceneLineScroll_InitialValues:
    /* Sixteen negative Q16.16 steps, in authored index order. */
    .4byte  0xFFFB0000,0xFFFCC000,0xFFFE0000,0xFFFB8000
    .4byte  0xFFFD0000,0xFFFBC000,0xFFFD4000,0xFFFD8000
    .4byte  0xFFFEC000,0xFFFB4000,0xFFFDC000,0xFFFC0000
    .4byte  0xFFFE4000,0xFFFC4000,0xFFFE8000,0xFFFC8000
