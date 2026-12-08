/*
 * ChildFormationLandingController placement-parameter bits.
 *
 * Memory bit operations address the HIGH BYTE at +$06. Its bit 5 (word
 * $2000) enables the defeat drop and is cleared before counting children.
 * Bit 6 (word $4000) shifts the leader X by $40 and each child X by -$10;
 * only the register copy's bit 14 is cleared, so spacing retains this flag.
 * Word bit 15 skips allocation and the leader shift. Remaining low 13 bits
 * are the DBRA seed: zero requests one child. Only a completed loop stamps
 * the final child with the defeat-drop flag; pool failure keeps a partial
 * stack without that final stamp. No independent alternate child art exists.
 */

    .ifndef GUNSTAR_GNU_CHILD_FORMATION_LANDING_PARAMETERS_INC
    .set GUNSTAR_GNU_CHILD_FORMATION_LANDING_PARAMETERS_INC,1

    .equ ChildFormationLandingFlag_DefeatDropHighByteBit, 5
    .equ ChildFormationLandingFlag_TightSpacingHighByteBit, 6
    .equ ChildFormationLandingFlag_ShiftLeaderXBit, 0xE

    .equ ChildFormationLandingFlag_SuppressChildSpawn, 0x8000
    .equ ChildFormationLandingFlag_ShiftLeaderX, 0x4000
    .equ ChildFormationLandingFlag_DefeatDrop, 0x2000
    .equ ChildFormationLandingFlag_TightChildSpacing, ChildFormationLandingFlag_ShiftLeaderX

    .equ ChildFormationLandingProfile_OneChild, 0x0000
    .equ ChildFormationLandingProfile_TwoChildren, 0x0001
    .equ ChildFormationLandingProfile_ThreeChildren, 0x0002
    .equ ChildFormationLandingProfile_ShiftedSixChildren, ChildFormationLandingFlag_ShiftLeaderX | 5
    .equ ChildFormationLandingProfile_OneChildWithDefeatDrop, ChildFormationLandingFlag_DefeatDrop
    .equ ChildFormationLandingProfile_LeaderOnly, ChildFormationLandingFlag_SuppressChildSpawn
    .equ ChildFormationLandingProfile_LeaderOnlyWithDefeatDrop, ChildFormationLandingFlag_SuppressChildSpawn | ChildFormationLandingFlag_DefeatDrop
    .equ ChildFormationLandingProfile_LeaderOnlyAllFlags, 0xFFFF

    .endif
