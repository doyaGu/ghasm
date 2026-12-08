/* Item Bug construction contract, shared by placements and scripted births. */

    .ifndef GUNSTAR_GNU_ITEM_BUG_FIELDS_INC
    .set GUNSTAR_GNU_ITEM_BUG_FIELDS_INC,1

    .equ ItemBug_PlacementFlags, 0x06
    /* Bit 2 is captured before all but bit 15 are discarded. Bit 15 retains
     * constructor X and selects leftward flight; clear forces X=$80/rightward. */
    .equ ItemBug_HealthPickupFlag, 0x0004
    .equ ItemBug_KeepConfiguredXFlag, 0x8000

    .endif
