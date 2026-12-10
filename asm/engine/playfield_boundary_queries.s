/* MODULE OWNERSHIP */
/* @module playfield_boundary_queries $00C008 $00C45A */
/* @region m68k_code playfield_boundary_queries $00C008 $00C45A */
/* END MODULE OWNERSHIP */
/*
 * Directed playfield-edge queries against movable scene endpoints.
 * Mine scene code supplies two 16.16 endpoint pairs; queries compare only their
 * signed integer high words with D0.w/D1.w. Equal endpoints disable that axis.
 * These are not general rectangular clamps: endpoint 1 has an independent
 * edge test, while endpoint 0 normally requires crossing the opposite corner.
 * The horizontal public entry reuses the nearest tree when X1 > X0.
 *
 * All entries read bounds without writing RAM, preserve address registers and
 * upper data words, and return a side in D2.w (zero for no selected edge).
 * CCR is the final move/compare/arithmetic state, not a hit predicate; callers
 * test D2 themselves. Signed word distance arithmetic is retained as written.
 */

    .section .rom.playfield_boundary_queries,"ax",@progbits

    .global PlayfieldBoundary_QueryHorizontalPriority
    .global PlayfieldBoundary_QueryVerticalPriority

    .include "../gnu/game_ram.inc"

    /* Side codes describe the constrained direction, not endpoint identity.
     * Swapping an endpoint pair swaps which endpoint returns each code. */
    .equ PlayfieldSide_PositiveX, 0x10
    .equ PlayfieldSide_NegativeX, 0x14
    .equ PlayfieldSide_PositiveY, 0x20
    .equ PlayfieldSide_NegativeY, 0x28

/*
 * Unrooted entry, with shared tails used by HorizontalPriority. Test X1 then
 * Y1 independently and inclusively; both may clamp, with Y's side returned.
 * At the opposite X0/Y0 corner select the shallower penetration (ties select
 * X). This distance interpretation needs magnitudes within signed word range;
 * wrapped extreme differences retain the original signed-word comparisons.
 * With one disabled axis, clamp against both endpoints of the remaining axis.
 * @input D0.w scene-relative X
 * @input D1.w scene-relative Y
 * @output D0.w X, possibly clamped
 * @output D1.w Y, possibly clamped
 * @output D2.w side code or zero; not a CCR predicate
 * @trash D4 D5
 */
PlayfieldBoundary_QueryNearest:
    move.w  PlayfieldBoundaryX1.w, d4
    cmp.w  PlayfieldBoundaryX0.w, d4
    beq.w  PlayfieldBoundary_Nearest_XEqual
    bgt.w  PlayfieldBoundary_Nearest_XAscending
    move.w  PlayfieldBoundaryY1.w, d5
    cmp.w  PlayfieldBoundaryY0.w, d5
    beq.w  PlayfieldBoundary_Nearest_XDescendingYEqual
    bgt.opt  PlayfieldBoundary_Nearest_XDescendingYAscending
    clr.w  d2
    cmp.w  d0, d4
    blt.opt  PlayfieldBoundary_Nearest_XDescendingYDescending_CheckY1
    move.w  d4, d0
    move.w  #PlayfieldSide_NegativeX, d2
PlayfieldBoundary_Nearest_XDescendingYDescending_CheckY1:
    cmp.w  d1, d5
    blt.opt  PlayfieldBoundary_Nearest_XDescendingYDescending_CompareOppositeBounds
    move.w  d5, d1
    move.w  #PlayfieldSide_NegativeY, d2
PlayfieldBoundary_Nearest_XDescendingYDescending_CompareOppositeBounds:
    move.w  PlayfieldBoundaryX0.w, d4
    sub.w  d0, d4
    bgt.opt  PlayfieldBoundary_Nearest_XDescendingYDescending_Return
    move.w  PlayfieldBoundaryY0.w, d5
    sub.w  d1, d5
    bgt.opt  PlayfieldBoundary_Nearest_XDescendingYDescending_Return
    cmp.w  d4, d5
    bgt.opt  PlayfieldBoundary_Nearest_XDescendingYDescending_ClampY0
    move.w  PlayfieldBoundaryX0.w, d0
    move.w  #PlayfieldSide_PositiveX, d2
    rts
PlayfieldBoundary_Nearest_XDescendingYDescending_ClampY0:
    move.w  PlayfieldBoundaryY0.w, d1
    move.w  #PlayfieldSide_PositiveY, d2
PlayfieldBoundary_Nearest_XDescendingYDescending_Return:
    rts
PlayfieldBoundary_Nearest_XDescendingYAscending:
    clr.w  d2
    cmp.w  d0, d4
    blt.opt  PlayfieldBoundary_Nearest_XDescendingYAscending_CheckY1
    move.w  d4, d0
    move.w  #PlayfieldSide_NegativeX, d2
PlayfieldBoundary_Nearest_XDescendingYAscending_CheckY1:
    cmp.w  d1, d5
    bgt.opt  PlayfieldBoundary_Nearest_XDescendingYAscending_CompareOppositeBounds
    move.w  d5, d1
    move.w  #PlayfieldSide_PositiveY, d2
PlayfieldBoundary_Nearest_XDescendingYAscending_CompareOppositeBounds:
    move.w  PlayfieldBoundaryX0.w, d4
    sub.w  d0, d4
    bgt.opt  PlayfieldBoundary_Nearest_XDescendingYAscending_Return
    move.w  PlayfieldBoundaryY0.w, d5
    sub.w  d1, d5
    blt.opt  PlayfieldBoundary_Nearest_XDescendingYAscending_Return
    neg.w  d4
    cmp.w  d4, d5
    blt.opt  PlayfieldBoundary_Nearest_XDescendingYAscending_ClampY0
    move.w  PlayfieldBoundaryX0.w, d0
    move.w  #PlayfieldSide_PositiveX, d2
    rts
PlayfieldBoundary_Nearest_XDescendingYAscending_ClampY0:
    move.w  PlayfieldBoundaryY0.w, d1
    move.w  #PlayfieldSide_NegativeY, d2
PlayfieldBoundary_Nearest_XDescendingYAscending_Return:
    rts
PlayfieldBoundary_Nearest_XDescendingYEqual:
    clr.w  d2
    cmp.w  d0, d4
    blt.opt  PlayfieldBoundary_Nearest_XDescendingYEqual_CheckX0
    move.w  d4, d0
    move.w  #PlayfieldSide_NegativeX, d2
    rts
PlayfieldBoundary_Nearest_XDescendingYEqual_CheckX0:
    move.w  PlayfieldBoundaryX0.w, d4
    cmp.w  d0, d4
    bgt.opt  PlayfieldBoundary_Nearest_XDescendingYEqual_Return
    move.w  d4, d0
    move.w  #PlayfieldSide_PositiveX, d2
PlayfieldBoundary_Nearest_XDescendingYEqual_Return:
    rts
PlayfieldBoundary_Nearest_XAscending:
    move.w  PlayfieldBoundaryY1.w, d5
    cmp.w  PlayfieldBoundaryY0.w, d5
    beq.w  PlayfieldBoundary_Nearest_XAscendingYEqual
    bgt.opt  PlayfieldBoundary_Nearest_XAscendingYAscending
    clr.w  d2
    cmp.w  d0, d4
    bgt.opt  PlayfieldBoundary_Nearest_XAscendingYDescending_CheckY1
    move.w  d4, d0
    move.w  #PlayfieldSide_PositiveX, d2
PlayfieldBoundary_Nearest_XAscendingYDescending_CheckY1:
    cmp.w  d1, d5
    blt.opt  PlayfieldBoundary_Nearest_XAscendingYDescending_CompareOppositeBounds
    move.w  d5, d1
    move.w  #PlayfieldSide_NegativeY, d2
PlayfieldBoundary_Nearest_XAscendingYDescending_CompareOppositeBounds:
    move.w  PlayfieldBoundaryX0.w, d4
    sub.w  d0, d4
    blt.opt  PlayfieldBoundary_Nearest_XAscendingYDescending_Return
    move.w  PlayfieldBoundaryY0.w, d5
    sub.w  d1, d5
    bgt.opt  PlayfieldBoundary_Nearest_XAscendingYDescending_Return
    neg.w  d5
    cmp.w  d4, d5
    blt.opt  PlayfieldBoundary_Nearest_XAscendingYDescending_ClampY0
    move.w  PlayfieldBoundaryX0.w, d0
    move.w  #PlayfieldSide_NegativeX, d2
    rts
PlayfieldBoundary_Nearest_XAscendingYDescending_ClampY0:
    move.w  PlayfieldBoundaryY0.w, d1
    move.w  #PlayfieldSide_PositiveY, d2
PlayfieldBoundary_Nearest_XAscendingYDescending_Return:
    rts
PlayfieldBoundary_Nearest_XAscendingYAscending:
    clr.w  d2
    cmp.w  d0, d4
    bgt.opt  PlayfieldBoundary_Nearest_XAscendingYAscending_CheckY1
    move.w  d4, d0
    move.w  #PlayfieldSide_PositiveX, d2
PlayfieldBoundary_Nearest_XAscendingYAscending_CheckY1:
    cmp.w  d1, d5
    bgt.opt  PlayfieldBoundary_Nearest_XAscendingYAscending_CompareOppositeBounds
    move.w  d5, d1
    move.w  #PlayfieldSide_PositiveY, d2
PlayfieldBoundary_Nearest_XAscendingYAscending_CompareOppositeBounds:
    move.w  PlayfieldBoundaryX0.w, d4
    sub.w  d0, d4
    blt.opt  PlayfieldBoundary_Nearest_XAscendingYAscending_Return
    move.w  PlayfieldBoundaryY0.w, d5
    sub.w  d1, d5
    blt.opt  PlayfieldBoundary_Nearest_XAscendingYAscending_Return
    cmp.w  d4, d5
    blt.opt  PlayfieldBoundary_Nearest_XAscendingYAscending_ClampY0
    move.w  PlayfieldBoundaryX0.w, d0
    move.w  #PlayfieldSide_NegativeX, d2
    rts
PlayfieldBoundary_Nearest_XAscendingYAscending_ClampY0:
    move.w  PlayfieldBoundaryY0.w, d1
    move.w  #PlayfieldSide_NegativeY, d2
PlayfieldBoundary_Nearest_XAscendingYAscending_Return:
    rts
PlayfieldBoundary_Nearest_XAscendingYEqual:
    clr.w  d2
    cmp.w  d0, d4
    bgt.opt  PlayfieldBoundary_Nearest_XAscendingYEqual_CheckX0
    move.w  d4, d0
    move.w  #PlayfieldSide_PositiveX, d2
    rts
PlayfieldBoundary_Nearest_XAscendingYEqual_CheckX0:
    move.w  PlayfieldBoundaryX0.w, d4
    cmp.w  d0, d4
    blt.opt  PlayfieldBoundary_Nearest_XAscendingYEqual_Return
    move.w  d4, d0
    move.w  #PlayfieldSide_NegativeX, d2
PlayfieldBoundary_Nearest_XAscendingYEqual_Return:
    rts
PlayfieldBoundary_Nearest_XEqual:
    move.w  PlayfieldBoundaryY1.w, d5
    cmp.w  PlayfieldBoundaryY0.w, d5
    beq.opt  PlayfieldBoundary_Nearest_NoUsableBounds
    bgt.opt  PlayfieldBoundary_Nearest_XEqualYAscending
    clr.w  d2
    cmp.w  d1, d5
    blt.opt  PlayfieldBoundary_Nearest_XEqualYDescending_CheckY0
    move.w  d5, d1
    move.w  #PlayfieldSide_NegativeY, d2
    rts
PlayfieldBoundary_Nearest_XEqualYDescending_CheckY0:
    move.w  PlayfieldBoundaryY0.w, d5
    cmp.w  d1, d5
    bgt.opt  PlayfieldBoundary_Nearest_XEqualYDescending_Return
    move.w  d5, d1
    move.w  #PlayfieldSide_PositiveY, d2
PlayfieldBoundary_Nearest_XEqualYDescending_Return:
    rts
PlayfieldBoundary_Nearest_XEqualYAscending:
    clr.w  d2
    cmp.w  d1, d5
    bgt.opt  PlayfieldBoundary_Nearest_XEqualYAscending_CheckY0
    move.w  d5, d1
    move.w  #PlayfieldSide_PositiveY, d2
PlayfieldBoundary_Nearest_XEqualYAscending_CheckY0:
    move.w  PlayfieldBoundaryY0.w, d5
    cmp.w  d1, d5
    blt.opt  PlayfieldBoundary_Nearest_XEqualYAscending_Return
    move.w  d5, d1
    move.w  #PlayfieldSide_NegativeY, d2
PlayfieldBoundary_Nearest_XEqualYAscending_Return:
    rts
PlayfieldBoundary_Nearest_NoUsableBounds:
    clr.w  d2
    rts

/*
 * X1 < X0: clamp X1 independently, or X0 only at the opposite X0/Y0 corner;
 * Y is unchanged. Equal Y endpoints remove the corner's Y condition.
 * X1 > X0: reuse the full nearest tree, which can return Y and correct BOTH
 * coordinates. X1 == X0: use the nearest tree's vertical-only fallback.
 * @input D0.w scene-relative X
 * @input D1.w scene-relative Y
 * @output D0.w X, possibly clamped
 * @output D1.w Y, possibly clamped on the ascending/equal-X routes
 * @output D2.w $10/$14, or $20/$28 on shared routes; zero for no selected edge
 * @trash D4 D5
 * @note Inclusive tests; CCR is path-dependent. D3/D6/D7 and all upper words
 * survive, so cart callers can retain their signed extent in D3.
 */
PlayfieldBoundary_QueryHorizontalPriority:
    move.w  PlayfieldBoundaryX1.w, d4
    cmp.w  PlayfieldBoundaryX0.w, d4
    beq.s  PlayfieldBoundary_Nearest_XEqual
    bgt.w  PlayfieldBoundary_Nearest_XAscending
    move.w  PlayfieldBoundaryY1.w, d5
    cmp.w  PlayfieldBoundaryY0.w, d5
    beq.opt  PlayfieldBoundary_Horizontal_XDescendingYEqual
    bgt.opt  PlayfieldBoundary_Horizontal_XDescendingYAscending
    clr.w  d2
    cmp.w  d0, d4
    blt.opt  PlayfieldBoundary_Horizontal_XDescendingYDescending_CheckX0
    move.w  d4, d0
    move.w  #PlayfieldSide_NegativeX, d2
PlayfieldBoundary_Horizontal_XDescendingYDescending_CheckX0:
    move.w  PlayfieldBoundaryX0.w, d4
    sub.w  d0, d4
    bgt.opt  PlayfieldBoundary_Horizontal_XDescendingYDescending_Return
    move.w  PlayfieldBoundaryY0.w, d5
    sub.w  d1, d5
    bgt.opt  PlayfieldBoundary_Horizontal_XDescendingYDescending_Return
    move.w  PlayfieldBoundaryX0.w, d0
    move.w  #PlayfieldSide_PositiveX, d2
PlayfieldBoundary_Horizontal_XDescendingYDescending_Return:
    rts
PlayfieldBoundary_Horizontal_XDescendingYAscending:
    clr.w  d2
    cmp.w  d0, d4
    blt.opt  PlayfieldBoundary_Horizontal_XDescendingYAscending_CheckX0
    move.w  d4, d0
    move.w  #PlayfieldSide_NegativeX, d2
PlayfieldBoundary_Horizontal_XDescendingYAscending_CheckX0:
    move.w  PlayfieldBoundaryX0.w, d4
    sub.w  d0, d4
    bgt.opt  PlayfieldBoundary_Horizontal_XDescendingYAscending_Return
    move.w  PlayfieldBoundaryY0.w, d5
    sub.w  d1, d5
    blt.opt  PlayfieldBoundary_Horizontal_XDescendingYAscending_Return
    move.w  PlayfieldBoundaryX0.w, d0
    move.w  #PlayfieldSide_PositiveX, d2
PlayfieldBoundary_Horizontal_XDescendingYAscending_Return:
    rts
PlayfieldBoundary_Horizontal_XDescendingYEqual:
    clr.w  d2
    cmp.w  d0, d4
    blt.opt  PlayfieldBoundary_Horizontal_XDescendingYEqual_CheckX0
    move.w  d4, d0
    move.w  #PlayfieldSide_NegativeX, d2
    rts
PlayfieldBoundary_Horizontal_XDescendingYEqual_CheckX0:
    move.w  PlayfieldBoundaryX0.w, d4
    cmp.w  d0, d4
    bgt.opt  PlayfieldBoundary_Horizontal_XDescendingYEqual_Return
    move.w  d4, d0
    move.w  #PlayfieldSide_PositiveX, d2
PlayfieldBoundary_Horizontal_XDescendingYEqual_Return:
    rts

/*
 * Unrooted ascending-X counterpart: D4.w supplies X1 instead of reading it.
 * Clamp that working bound with side $10, or X0 with $14 at the opposite
 * corner. Equal Y endpoints remove the corner's Y condition. Y is unchanged;
 * no static root establishes a scene or guarantees D4 > X0.
 * @input D0.w scene-relative X
 * @input D1.w scene-relative Y
 * @input D4.w working positive-X bound
 * @output D0.w X, possibly clamped
 * @output D2.w $10/$14 or zero
 * @trash D4 D5
 */
PlayfieldBoundary_QueryHorizontalVariant:
    move.w  PlayfieldBoundaryY1.w, d5
    cmp.w  PlayfieldBoundaryY0.w, d5
    beq.opt  PlayfieldBoundary_HorizontalVariant_YEqual
    bgt.opt  PlayfieldBoundary_HorizontalVariant_YAscending
    clr.w  d2
    cmp.w  d0, d4
    bgt.opt  PlayfieldBoundary_HorizontalVariant_YDescending_CheckX0
    move.w  d4, d0
    move.w  #PlayfieldSide_PositiveX, d2
PlayfieldBoundary_HorizontalVariant_YDescending_CheckX0:
    move.w  PlayfieldBoundaryX0.w, d4
    sub.w  d0, d4
    blt.opt  PlayfieldBoundary_HorizontalVariant_YDescending_Return
    move.w  PlayfieldBoundaryY0.w, d5
    sub.w  d1, d5
    bgt.opt  PlayfieldBoundary_HorizontalVariant_YDescending_Return
    move.w  PlayfieldBoundaryX0.w, d0
    move.w  #PlayfieldSide_NegativeX, d2
PlayfieldBoundary_HorizontalVariant_YDescending_Return:
    rts
PlayfieldBoundary_HorizontalVariant_YAscending:
    clr.w  d2
    cmp.w  d0, d4
    bgt.opt  PlayfieldBoundary_HorizontalVariant_YAscending_CheckX0
    move.w  d4, d0
    move.w  #PlayfieldSide_PositiveX, d2
PlayfieldBoundary_HorizontalVariant_YAscending_CheckX0:
    move.w  PlayfieldBoundaryX0.w, d4
    sub.w  d0, d4
    blt.opt  PlayfieldBoundary_HorizontalVariant_YAscending_Return
    move.w  PlayfieldBoundaryY0.w, d5
    sub.w  d1, d5
    blt.opt  PlayfieldBoundary_HorizontalVariant_YAscending_Return
    move.w  PlayfieldBoundaryX0.w, d0
    move.w  #PlayfieldSide_NegativeX, d2
PlayfieldBoundary_HorizontalVariant_YAscending_Return:
    rts
PlayfieldBoundary_HorizontalVariant_YEqual:
    clr.w  d2
    cmp.w  d0, d4
    bgt.opt  PlayfieldBoundary_HorizontalVariant_YEqual_CheckX0
    move.w  d4, d0
    move.w  #PlayfieldSide_PositiveX, d2
    rts
PlayfieldBoundary_HorizontalVariant_YEqual_CheckX0:
    move.w  PlayfieldBoundaryX0.w, d4
    cmp.w  d0, d4
    blt.opt  PlayfieldBoundary_HorizontalVariant_YEqual_Return
    move.w  d4, d0
    move.w  #PlayfieldSide_NegativeX, d2
PlayfieldBoundary_HorizontalVariant_YEqual_Return:
    rts

PlayfieldBoundary_NoContact:
    clr.w  d2
    rts

/*
 * Clamp Y1 independently, or Y0 only at the opposite X0/Y0 corner. X endpoint
 * ordering chooses that corner test; equal X endpoints remove its X condition.
 * Equal Y endpoints return no contact, without a horizontal fallback.
 * @input D0.w scene-relative X
 * @input D1.w scene-relative Y
 * @output D1.w Y, possibly clamped
 * @output D2.w $20/$28 or zero
 * @trash D4 D5
 * @note D0, D3/D6/D7 and all upper words survive. Inclusive tests; callers
 * must test D2 rather than the path-dependent returned CCR.
 */
PlayfieldBoundary_QueryVerticalPriority:
    move.w  PlayfieldBoundaryX1.w, d4
    cmp.w  PlayfieldBoundaryX0.w, d4
    beq.w  PlayfieldBoundary_Vertical_XEqual
    bgt.opt  PlayfieldBoundary_Vertical_XAscending
    move.w  PlayfieldBoundaryY1.w, d5
    cmp.w  PlayfieldBoundaryY0.w, d5
    beq.opt  PlayfieldBoundary_Vertical_XDescendingYEqual
    bgt.opt  PlayfieldBoundary_Vertical_XDescendingYAscending
    clr.w  d2
    cmp.w  d1, d5
    blt.opt  PlayfieldBoundary_Vertical_XDescendingYDescending_CheckY0
    move.w  d5, d1
    move.w  #PlayfieldSide_NegativeY, d2
PlayfieldBoundary_Vertical_XDescendingYDescending_CheckY0:
    move.w  PlayfieldBoundaryX0.w, d4
    sub.w  d0, d4
    bgt.opt  PlayfieldBoundary_Vertical_XDescendingYDescending_Return
    move.w  PlayfieldBoundaryY0.w, d5
    sub.w  d1, d5
    bgt.opt  PlayfieldBoundary_Vertical_XDescendingYDescending_Return
    move.w  PlayfieldBoundaryY0.w, d1
    move.w  #PlayfieldSide_PositiveY, d2
PlayfieldBoundary_Vertical_XDescendingYDescending_Return:
    rts
PlayfieldBoundary_Vertical_XDescendingYAscending:
    clr.w  d2
    cmp.w  d1, d5
    bgt.opt  PlayfieldBoundary_Vertical_XDescendingYAscending_CheckY0
    move.w  d5, d1
    move.w  #PlayfieldSide_PositiveY, d2
PlayfieldBoundary_Vertical_XDescendingYAscending_CheckY0:
    move.w  PlayfieldBoundaryX0.w, d4
    sub.w  d0, d4
    bgt.opt  PlayfieldBoundary_Vertical_XDescendingYAscending_Return
    move.w  PlayfieldBoundaryY0.w, d5
    sub.w  d1, d5
    blt.opt  PlayfieldBoundary_Vertical_XDescendingYAscending_Return
    move.w  PlayfieldBoundaryY0.w, d1
    move.w  #PlayfieldSide_NegativeY, d2
PlayfieldBoundary_Vertical_XDescendingYAscending_Return:
    rts
PlayfieldBoundary_Vertical_XDescendingYEqual:
    clr.w  d2
    rts
PlayfieldBoundary_Vertical_XAscending:
    move.w  PlayfieldBoundaryY1.w, d5
    cmp.w  PlayfieldBoundaryY0.w, d5
    beq.opt  PlayfieldBoundary_Vertical_XAscendingYEqual
    bgt.opt  PlayfieldBoundary_Vertical_XAscendingYAscending
    clr.w  d2
    cmp.w  d1, d5
    blt.opt  PlayfieldBoundary_Vertical_XAscendingYDescending_CheckY0
    move.w  d5, d1
    move.w  #PlayfieldSide_NegativeY, d2
PlayfieldBoundary_Vertical_XAscendingYDescending_CheckY0:
    move.w  PlayfieldBoundaryX0.w, d4
    sub.w  d0, d4
    blt.opt  PlayfieldBoundary_Vertical_XAscendingYDescending_Return
    move.w  PlayfieldBoundaryY0.w, d5
    sub.w  d1, d5
    bgt.opt  PlayfieldBoundary_Vertical_XAscendingYDescending_Return
    move.w  PlayfieldBoundaryY0.w, d1
    move.w  #PlayfieldSide_PositiveY, d2
PlayfieldBoundary_Vertical_XAscendingYDescending_Return:
    rts
PlayfieldBoundary_Vertical_XAscendingYAscending:
    clr.w  d2
    cmp.w  d1, d5
    bgt.opt  PlayfieldBoundary_Vertical_XAscendingYAscending_CheckY0
    move.w  d5, d1
    move.w  #PlayfieldSide_PositiveY, d2
PlayfieldBoundary_Vertical_XAscendingYAscending_CheckY0:
    move.w  PlayfieldBoundaryX0.w, d4
    sub.w  d0, d4
    blt.opt  PlayfieldBoundary_Vertical_XAscendingYAscending_Return
    move.w  PlayfieldBoundaryY0.w, d5
    sub.w  d1, d5
    blt.opt  PlayfieldBoundary_Vertical_XAscendingYAscending_Return
    move.w  PlayfieldBoundaryY0.w, d1
    move.w  #PlayfieldSide_NegativeY, d2
PlayfieldBoundary_Vertical_XAscendingYAscending_Return:
    rts
PlayfieldBoundary_Vertical_XAscendingYEqual:
    clr.w  d2
    rts
PlayfieldBoundary_Vertical_XEqual:
    move.w  PlayfieldBoundaryY1.w, d5
    cmp.w  PlayfieldBoundaryY0.w, d5
    beq.opt  PlayfieldBoundary_Vertical_XEqualYEqual
    bgt.opt  PlayfieldBoundary_Vertical_XEqualYAscending
    clr.w  d2
    cmp.w  d1, d5
    blt.opt  PlayfieldBoundary_Vertical_XEqualYDescending_CheckY0
    move.w  d5, d1
    move.w  #PlayfieldSide_NegativeY, d2
    rts
PlayfieldBoundary_Vertical_XEqualYDescending_CheckY0:
    move.w  PlayfieldBoundaryY0.w, d5
    cmp.w  d1, d5
    bgt.opt  PlayfieldBoundary_Vertical_XEqualYDescending_Return
    move.w  d5, d1
    move.w  #PlayfieldSide_PositiveY, d2
PlayfieldBoundary_Vertical_XEqualYDescending_Return:
    rts
PlayfieldBoundary_Vertical_XEqualYAscending:
    clr.w  d2
    cmp.w  d1, d5
    bgt.opt  PlayfieldBoundary_Vertical_XEqualYAscending_CheckY0
    move.w  d5, d1
    move.w  #PlayfieldSide_PositiveY, d2
PlayfieldBoundary_Vertical_XEqualYAscending_CheckY0:
    move.w  PlayfieldBoundaryY0.w, d5
    cmp.w  d1, d5
    blt.opt  PlayfieldBoundary_Vertical_XEqualYAscending_Return
    move.w  d5, d1
    move.w  #PlayfieldSide_NegativeY, d2
PlayfieldBoundary_Vertical_XEqualYAscending_Return:
    rts
PlayfieldBoundary_Vertical_XEqualYEqual:
    clr.w  d2
    rts
