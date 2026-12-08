/*
 * Compatibility include for the former fixed-address shared-routine aliases.
 *
 * All entries once stored by asm/shared_routines.inc now belong to authored
 * modules and are declared by each caller through @external metadata.
 */

    .ifndef GUNSTAR_GNU_SHARED_ROUTINES_INC
    .set GUNSTAR_GNU_SHARED_ROUTINES_INC,1
    .endif
