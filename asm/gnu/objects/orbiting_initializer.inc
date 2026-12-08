/*
 * Staged object-record initializer used by the arena/angle-follow families.
 *
 * A0 points to a descriptor and A5 to the destination $60-byte record.
 * D7 selects how many optional stages follow the nine-byte display stage.
 * The entry that advances phase adds four to record word +$04 first.
 *
 * Descriptor widths: display 9 bytes, display+contact 16 bytes, all 22
 * bytes. Display-only declarations need one explicit padding byte when the
 * following descriptor label must remain word-aligned.
 */

    .ifndef GUNSTAR_GNU_ORBITING_INITIALIZER_INC
    .set GUNSTAR_GNU_ORBITING_INITIALIZER_INC,1

    .equ OrbitingInitStage_DisplayOnly, 0
    .equ OrbitingInitStage_WithContact, 1
    .equ OrbitingInitStage_WithDamage, 2
    .equ OrbitingInit_LifecycleStep, 4
    .equ OrbitingInit_DisplayBytes, 9
    .equ OrbitingInit_WithContactBytes, 16
    .equ OrbitingInit_FullBytes, 22

    /* These sixteen profiles all use the single-sprite view, not pointers.
     * Contact uses membership.b, signed top/bottom/left/right.b, vitality.w;
     * damage adds a second signed bounds quartet and damage.w. */
    .macro OrbitingInitDisplay render_state,tile_attributes,size_link,sprite_offsets,priority
    .2byte \render_state,\tile_attributes,\size_link,\sprite_offsets
    .byte \priority
    .endm

    .macro OrbitingInitContact membership,primary_bounds,vitality
    .byte \membership
    .4byte \primary_bounds
    .2byte \vitality
    .endm

    .macro OrbitingInitDamage secondary_bounds,damage
    .4byte \secondary_bounds
    .2byte \damage
    .endm

    .endif
