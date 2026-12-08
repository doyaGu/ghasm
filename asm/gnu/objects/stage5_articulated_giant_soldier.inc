/*
 * Cross-module contract for the articulated giant Soldier encounter on the
 * Stage 5 roadway.  The setup controller builds the fixed record chain, map
 * triggers publish one of these commands, and the chain leader consumes it.
 */

    .ifndef GUNSTAR_GNU_STAGE5_ARTICULATED_GIANT_SOLDIER_INC
    .set GUNSTAR_GNU_STAGE5_ARTICULATED_GIANT_SOLDIER_INC,1

    /* Byte +$07 belongs to the chain leader.  Bit 7 arms the encounter;
     * bits 1-2 select the encounter variant. */
    .equ Stage5ArticulatedGiantSoldier_ActivationFlags, 0x07
    .equ Stage5ArticulatedGiantSoldier_ActiveBit, 0x07
    .equ Stage5ArticulatedGiantSoldier_BodyBuiltBit, 0x06
    .equ Stage5ArticulatedGiantSoldier_EncounterVariantMask, 0x06

    /* Variant copied out of ActivationFlags during leader construction. */
    .equ Stage5ArticulatedGiantSoldier_EncounterVariant, 0x5C
    .equ Stage5ArticulatedGiantSoldier_FinalEncounterVariant, 0x06

    /* Placement arguments.  The trigger copies their high byte into the
     * leader's ActivationFlags byte. */
    .equ Stage5ArticulatedGiantSoldier_Command_FirstEncounter, 0x8000
    .equ Stage5ArticulatedGiantSoldier_Command_SecondEncounter, 0x8200
    .equ Stage5ArticulatedGiantSoldier_Command_RepeatEncounter, 0x8400
    .equ Stage5ArticulatedGiantSoldier_Command_FinalEncounter, 0x8600

    .equ Stage5ArticulatedGiantSoldier_RecordCount, 0x0B
    .equ Stage5ArticulatedGiantSoldier_BodySegmentCount, 0x0A
    .equ Stage5ArticulatedGiantSoldier_ArticulatedMiddleSegmentCount, 0x08

    /* Setup reserves CB00/CB60 with passive $0400 selectors until final exit.
     * These slots are not the damage contacts in the articulated chain. */
    .equ Stage5ArticulatedGiantSoldier_ReservedPlacementSlotA, FixedRecordC9E0+0x120
    .equ Stage5ArticulatedGiantSoldier_ReservedPlacementSlotB, FixedRecordC9E0+0x180

    .endif
