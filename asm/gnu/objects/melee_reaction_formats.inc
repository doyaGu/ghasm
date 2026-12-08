/* Distance reactions: eight $20-pixel columns per 16-byte row.
 * Coarse dispatch sign-extends its WORD; fine dispatch zero-extends it.
 * These declarations reject offsets that either reader would truncate.
 */
    .ifndef GUNSTAR_GNU_MELEE_REACTION_FORMATS_INC
    .set GUNSTAR_GNU_MELEE_REACTION_FORMATS_INC,1

    .equ MeleeReaction_ColumnCount, 8
    .equ MeleeReaction_OffsetBytes, 2
    .equ MeleeReaction_RowBytes, MeleeReaction_ColumnCount*MeleeReaction_OffsetBytes

    .macro MeleeReactionSigned target, anchor
    .if (\target-\anchor) < -32768 || (\target-\anchor) > 32767
    .error "coarse reaction offset does not fit signed WORD"
    .endif
    .2byte \target-\anchor
    .endm

    .macro MeleeReactionUnsigned target, anchor
    .if (\target-\anchor) < 0 || (\target-\anchor) > 65535
    .error "fine reaction offset does not fit unsigned WORD"
    .endif
    .2byte \target-\anchor
    .endm

    .endif
