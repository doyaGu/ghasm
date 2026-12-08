/* Shared anchor-translation view for contiguous $60-byte formations.
 * Offset longs are 16.16; translation consumes only their high WORDs. */
    .ifndef GUNSTAR_GNU_FORMATION_TRANSLATION_FIELDS_INC
    .set GUNSTAR_GNU_FORMATION_TRANSLATION_FIELDS_INC,1

    .equ FormationTranslation_OffsetX, 0x48
    .equ FormationTranslation_OffsetY, 0x4C
    .equ FormationTranslation_AnchorRecord, 0x50

    .endif
