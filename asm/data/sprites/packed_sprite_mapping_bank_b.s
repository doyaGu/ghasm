/* Authoritative GNU as data module. */
/* MODULE OWNERSHIP */
/* @module packed_sprite_mapping_bank_b $0E1666 $0E21B4 */
/* @region structured_data packed_sprite_mapping_bank_b $0E1666 $0E21B4 */
/* END MODULE OWNERSHIP */

/*
 * Word-timed packed-sprite mapping streams reconstructed from the format
 * selected by SpriteMapping_SelectWordTimedFrame and consumed by
 * SpriteRenderer_EmitPackedPieces6Byte.
 *
 * A timing record contains a signed relative frame offset and duration.
 * Its zero-duration record loops or redirects the selector. Each frame
 * contains six-byte pieces: attributes/terminator, size byte plus pad,
 * signed Y and signed X. Bit 15 marks its final piece. All 65 streams,
 * 109 physical frames and 365 pieces are native editable declarations.
 * The 62 exported streams/frames keep their original addresses. Thirty-eight
 * private timing roots retain bounded constructor, mode and tile-base identity;
 * a direct public frame does not prove its surrounding timing wrapper runs.
 *
 * Conditional profiles, not exclusive artwork identities: Mine displays at
 * tile base $6C8; Pinky-related poses at $399; attract anchor at $500;
 * linked/shared poses at $300. Eight Seven Force intro streams reuse the last
 * band at $0B9, with their selected pieces in relocated SetD ($0C5-$1B8).
 * Confirmed shared pose roles:
 *   PackedSpriteFrame_PinkyPilotDown    Pinky Roader pilot/companion down pose
 *   PackedSpriteAnimation_SharedGreenLandingFall Green landing / Final leaper fall / Seven Force carrier launch
 *   PackedSpriteAnimation_SharedGreenNeutralDescent Green neutral / Final leaper turn / Seven Force carrier descent
 *   PackedSpriteAnimation_SharedGreenIdleHold Green linked-body idle / Final leaper wait
 *   PackedSpriteAnimation_SharedGreenDescendLaunch Green descend-after-attack / Final leaper launch
 * Physical duplicate frames and non-storage-order timing targets stay separate.
 */

    .section .rom.packed_sprite_mapping_bank_b,"a",@progbits
    .include "../../gnu/sprite_formats.inc"

    .global PackedSpriteFrame_TargetingLaunchSupport_29
    .global PackedSpriteFrame_TargetingLaunchSupport_30
    .global PackedSpriteFrame_TargetingLaunchSupport_31
    .global PackedSpriteFrame_TargetingLaunchSupport_32
    .global PackedSpriteFrame_TargetingLaunchSupport_33
    .global PackedSpriteFrame_TargetingLaunchSupport_34
    .global PackedSpriteFrame_TargetingLaunchSupport_35

    .global PackedSpriteAnimation_SharedGreenLandingFall
    .global PackedSpriteAnimation_SharedGreenNeutralDescent
    .global PackedSpriteAnimation_SharedGreenIdleHold
    .global PackedSpriteAnimation_SharedGreenDescendLaunch
    .global PackedSpriteAnimation_SharedSceneDisplaySystem_01
    .global PackedSpriteAnimation_SevenForceController_01
    .global PackedSpriteAnimation_SevenForceController_02
    .global PackedSpriteAnimation_SevenForceController_03
    .global PackedSpriteAnimation_SevenForceController_04
    .global PackedSpriteAnimation_SevenForceController_05
    .global PackedSpriteAnimation_SevenForceController_06
    .global PackedSpriteAnimation_LinkedCombatAttachedBodyFamily_11
    .global PackedSpriteAnimation_LinkedCombatAttachedBodyFamily_12
    .global PackedSpriteAnimation_LinkedCombatAttachedBodyFamily_03
    .global PackedSpriteAnimation_LinkedCombatAttachedBodyFamily_14
    .global PackedSpriteAnimation_LinkedCombatAttachedBodyFamily_13
    .global PackedSpriteAnimation_LinkedCombatAttachedBodyFamily_05
    .global PackedSpriteAnimation_LinkedCombatAttachedBodyFamily_10
    .global PackedSpriteAnimation_LinkedCombatAttachedBodyFamily_08
    .global PackedSpriteAnimation_LinkedCombatAttachedBodyFamily_01
    .global PackedSpriteAnimation_LinkedCombatAttachedBodyFamily_02
    .global PackedSpriteAnimation_LinkedCombatAttachedBodyFamily_06
    .global PackedSpriteAnimation_LinkedCombatAttachedBodyFamily_07
    .global PackedSpriteAnimation_LinkedCombatAttachedBodyFamily_04
    .global PackedSpriteAnimation_LinkedCombatAttachedBodyFamily_09
    .global PackedSpriteFrame_LinkedCombatAttachedBodyFamily_03
    .global PackedSpriteFrame_LinkedCombatAttachedBodyFamily_02
    .global PackedSpriteFrame_LinkedCombatAttachedBodyFamily_01
    .global PackedSpriteFrame_LinkedCombatAttachedBodyFamily_05
    .global PackedSpriteFrame_LinkedCombatAttachedBodyFamily_06
    .global PackedSpriteFrame_LinkedCombatAttachedBodyFamily_04
    .global PackedSpriteFrame_LinkedCombatAttachedBodyFamily_10
    .global PackedSpriteFrame_LinkedCombatAttachedBodyFamily_11
    .global PackedSpriteFrame_LinkedCombatAttachedBodyFamily_09
    .global PackedSpriteFrame_LinkedCombatAttachedBodyFamily_07
    .global PackedSpriteFrame_LinkedCombatAttachedBodyFamily_08
    .global PackedSpriteFrame_UndergroundMineEncounterScheduler_06
    .global PackedSpriteFrame_UndergroundMineEncounterScheduler_10
    .global PackedSpriteFrame_UndergroundMineEncounterScheduler_07
    .global PackedSpriteFrame_UndergroundMineEncounterScheduler_08
    .global PackedSpriteFrame_UndergroundMineEncounterScheduler_09
    .global PackedSpriteFrame_UndergroundMineEncounterScheduler_11
    .global PackedSpriteFrame_PinkyPilotDown
    .global PackedSpriteFrame_AncientRuinsPinkyRoader_01
    .global PackedSpriteFrame_AncientRuinsPinkyRoader_02
    .global PackedSpriteFrame_AncientRuinsPinkyRoader_05
    .global PackedSpriteFrame_AncientRuinsPinkyRoader_08
    .global PackedSpriteAnimation_AncientRuinsPinkyRoader_01
    .global PackedSpriteFrame_AncientRuinsPinkyRoader_06
    .global PackedSpriteFrame_AncientRuinsPinkyRoader_03
    .global PackedSpriteFrame_AncientRuinsPinkyRoader_09
    .global PackedSpriteFrame_AncientRuinsPinkyRoader_07
    .global PackedSpriteFrame_AncientRuinsPinkyRoader_04
    .global PackedSpriteFrame_AncientRuinsPinkyRoader_10
    .global PackedSpriteAnimation_AncientRuinsPinkyRoader_02

PackedSpriteAnimation_PackedBankB_01:
    SpriteWordFrame PackedSpriteFrame_UndergroundMineEncounterScheduler_06, 0x0008
PackedSpriteTiming_PackedBankB_001:
    SpriteWordLoop PackedSpriteAnimation_PackedBankB_01
PackedSpriteFrame_UndergroundMineEncounterScheduler_06:
    PackedSpritePiece 0x0800, 0x0D00, -8, -20
    PackedSpritePiece 0x8808, 0x0000, -2, 12

PackedSpriteAnimation_PackedBankB_02:
    SpriteWordFrame PackedSpriteFrame_UndergroundMineEncounterScheduler_07, 0x0008
PackedSpriteTiming_PackedBankB_002:
    SpriteWordLoop PackedSpriteAnimation_PackedBankB_02
PackedSpriteFrame_UndergroundMineEncounterScheduler_07:
    PackedSpritePiece 0x0809, 0x0D00, -8, -20
    PackedSpritePiece 0x8808, 0x0000, -2, 12

PackedSpriteAnimation_PackedBankB_03:
    SpriteWordFrame PackedSpriteFrame_UndergroundMineEncounterScheduler_08, 0x0008
PackedSpriteTiming_PackedBankB_003:
    SpriteWordLoop PackedSpriteAnimation_PackedBankB_03
PackedSpriteFrame_UndergroundMineEncounterScheduler_08:
    PackedSpritePiece 0x8811, 0x0A00, -14, -12

PackedSpriteAnimation_PackedBankB_04:
    SpriteWordFrame PackedSpriteFrame_UndergroundMineEncounterScheduler_09, 0x0008
PackedSpriteTiming_PackedBankB_004:
    SpriteWordLoop PackedSpriteAnimation_PackedBankB_04
PackedSpriteFrame_UndergroundMineEncounterScheduler_09:
    PackedSpritePiece 0x081A, 0x0600, -12, -17
    PackedSpritePiece 0x8820, 0x0500, -8, -1

PackedSpriteAnimation_PackedBankB_05:
    SpriteWordFrame PackedSpriteFrame_PackedBankB_01, 0x0008
PackedSpriteTiming_PackedBankB_005:
    SpriteWordLoop PackedSpriteAnimation_PackedBankB_05
PackedSpriteFrame_PackedBankB_01:
    PackedSpritePiece 0x8824, 0x0A00, -12, -17

PackedSpriteAnimation_PackedBankB_06:
    SpriteWordFrame PackedSpriteFrame_PackedBankB_02, 0x0008
PackedSpriteTiming_PackedBankB_006:
    SpriteWordLoop PackedSpriteAnimation_PackedBankB_06
PackedSpriteFrame_PackedBankB_02:
    PackedSpritePiece 0x082D, 0x0900, -8, -5
    PackedSpritePiece 0x8833, 0x0400, -5, -21

PackedSpriteAnimation_PackedBankB_07:
    SpriteWordFrame PackedSpriteFrame_UndergroundMineEncounterScheduler_10, 0x0008
PackedSpriteTiming_PackedBankB_007:
    SpriteWordLoop PackedSpriteAnimation_PackedBankB_07
PackedSpriteFrame_UndergroundMineEncounterScheduler_10:
    PackedSpritePiece 0x0800, 0x0D00, -8, -20
    PackedSpritePiece 0x0808, 0x0000, -2, 12
    PackedSpritePiece 0x0835, 0x0400, -13, -15
    PackedSpritePiece 0x8837, 0x0000, -15, 0

PackedSpriteAnimation_PackedBankB_08:
    SpriteWordFrame PackedSpriteFrame_PackedBankB_03, 0x0008
PackedSpriteTiming_PackedBankB_008:
    SpriteWordLoop PackedSpriteAnimation_PackedBankB_08
PackedSpriteFrame_PackedBankB_03:
    PackedSpritePiece 0x0809, 0x0D00, -8, -20
    PackedSpritePiece 0x0808, 0x0000, -2, 12
    PackedSpritePiece 0x0835, 0x0400, -9, -15
    PackedSpritePiece 0x8837, 0x0000, -11, 0

PackedSpriteAnimation_PackedBankB_09:
    SpriteWordFrame PackedSpriteFrame_PackedBankB_04, 0x0008
PackedSpriteTiming_PackedBankB_009:
    SpriteWordLoop PackedSpriteAnimation_PackedBankB_09
PackedSpriteFrame_PackedBankB_04:
    PackedSpritePiece 0x0811, 0x0A00, -14, -12
    PackedSpritePiece 0x0835, 0x0400, -19, -15
    PackedSpritePiece 0x8837, 0x0000, -21, 0

PackedSpriteAnimation_PackedBankB_10:
    SpriteWordFrame PackedSpriteFrame_UndergroundMineEncounterScheduler_11, 0x0008
PackedSpriteTiming_PackedBankB_010:
    SpriteWordLoop PackedSpriteAnimation_PackedBankB_10
PackedSpriteFrame_UndergroundMineEncounterScheduler_11:
    PackedSpritePiece 0x081A, 0x0600, -12, -16
    PackedSpritePiece 0x0820, 0x0500, -8, 0
    PackedSpritePiece 0x0835, 0x0400, -13, -14
    PackedSpritePiece 0x8837, 0x0000, -15, 1

PackedSpriteAnimation_PackedBankB_11:
    SpriteWordFrame PackedSpriteFrame_PackedBankB_05, 0x0008
PackedSpriteTiming_PackedBankB_011:
    SpriteWordLoop PackedSpriteAnimation_PackedBankB_11
PackedSpriteFrame_PackedBankB_05:
    PackedSpritePiece 0x0824, 0x0A00, -12, -16
    PackedSpritePiece 0x0835, 0x0400, -13, -16
    PackedSpritePiece 0x8837, 0x0000, -15, -3

PackedSpriteAnimation_PackedBankB_12:
    SpriteWordFrame PackedSpriteFrame_PackedBankB_06, 0x0008
PackedSpriteTiming_PackedBankB_012:
    SpriteWordLoop PackedSpriteAnimation_PackedBankB_12
PackedSpriteFrame_PackedBankB_06:
    PackedSpritePiece 0x082D, 0x0900, -8, -5
    PackedSpritePiece 0x0833, 0x0400, -5, -21
    PackedSpritePiece 0x0835, 0x0400, -13, -8
    PackedSpritePiece 0x8837, 0x0000, -15, 7

PackedSpriteAnimation_AncientRuinsPinkyRoader_01:
    SpriteWordFrame PackedSpriteFrame_PackedBankB_07, 0x0010
PackedSpriteTiming_PackedBankB_013:
    SpriteWordFrame PackedSpriteFrame_PackedBankB_08, 0x0010
PackedSpriteTiming_PackedBankB_014:
    SpriteWordLoop PackedSpriteAnimation_AncientRuinsPinkyRoader_01
PackedSpriteFrame_PackedBankB_07:
    PackedSpritePiece 0x4800, 0x0900, -26, -11
    PackedSpritePiece 0x4812, 0x0A00, -10, -13
    PackedSpritePiece 0x481D, 0x0100, -10, -10
    PackedSpritePiece 0xC81F, 0x0000, -4, 2
PackedSpriteFrame_PackedBankB_08:
    PackedSpritePiece 0x4812, 0x0A00, -10, -13
    PackedSpritePiece 0x481D, 0x0100, -10, -10
    PackedSpritePiece 0x4806, 0x0900, -26, -11
    PackedSpritePiece 0xC820, 0x0400, -12, 3

PackedSpriteAnimation_PackedBankB_13:
    SpriteWordFrame PackedSpriteFrame_AncientRuinsPinkyRoader_01, 0x0010
PackedSpriteTiming_PackedBankB_015:
    SpriteWordFrame PackedSpriteFrame_AncientRuinsPinkyRoader_02, 0x0010
PackedSpriteTiming_PackedBankB_016:
    SpriteWordLoop PackedSpriteAnimation_PackedBankB_13
PackedSpriteFrame_AncientRuinsPinkyRoader_01:
    PackedSpritePiece 0x0842, 0x0600, -21, -29
    PackedSpritePiece 0x4812, 0x0A00, -10, -13
    PackedSpritePiece 0x481B, 0x0400, -10, -19
    PackedSpritePiece 0x4800, 0x0900, -26, -11
    PackedSpritePiece 0xC820, 0x0400, -12, 2
PackedSpriteFrame_AncientRuinsPinkyRoader_02:
    PackedSpritePiece 0x0842, 0x0600, -21, -29
    PackedSpritePiece 0x4812, 0x0A00, -11, -13
    PackedSpritePiece 0x481B, 0x0400, -11, -19
    PackedSpritePiece 0x480C, 0x0900, -27, -11
    PackedSpritePiece 0xC822, 0x0500, -19, 3

PackedSpriteAnimation_PackedBankB_14:
    SpriteWordFrame PackedSpriteFrame_AncientRuinsPinkyRoader_03, 0x0008
PackedSpriteTiming_PackedBankB_017:
    SpriteWordLoop PackedSpriteAnimation_PackedBankB_14
PackedSpriteFrame_AncientRuinsPinkyRoader_03:
    PackedSpritePiece 0xC83B, 0x0600, -15, -8

PackedSpriteAnimation_PackedBankB_15:
    SpriteWordFrame PackedSpriteFrame_AncientRuinsPinkyRoader_04, 0x0008
PackedSpriteTiming_PackedBankB_018:
    SpriteWordLoop PackedSpriteAnimation_PackedBankB_15
PackedSpriteFrame_AncientRuinsPinkyRoader_04:
    PackedSpritePiece 0xC841, 0x0000, -5, -3

PackedSpriteAnimation_PackedBankB_16:
    SpriteWordFrame PackedSpriteFrame_TargetingLaunchSupport_29, 0x0008
PackedSpriteTiming_PackedBankB_019:
    SpriteWordLoop PackedSpriteAnimation_PackedBankB_16
PackedSpriteFrame_TargetingLaunchSupport_29:
    PackedSpritePiece 0x4889, 0x0500, -21, -17
    PackedSpritePiece 0xC848, 0x0F00, -19, -13

PackedSpriteAnimation_PackedBankB_17:
    SpriteWordFrame PackedSpriteFrame_TargetingLaunchSupport_30, 0x0008
PackedSpriteTiming_PackedBankB_020:
    SpriteWordLoop PackedSpriteAnimation_PackedBankB_17
PackedSpriteFrame_TargetingLaunchSupport_30:
    PackedSpritePiece 0x4883, 0x0900, -18, -6
    PackedSpritePiece 0xC848, 0x0F00, -19, -13

PackedSpriteAnimation_PackedBankB_18:
    SpriteWordFrame PackedSpriteFrame_TargetingLaunchSupport_31, 0x0008
PackedSpriteTiming_PackedBankB_021:
    SpriteWordLoop PackedSpriteAnimation_PackedBankB_18
PackedSpriteFrame_TargetingLaunchSupport_31:
    PackedSpritePiece 0x4880, 0x0800, -7, 0
    PackedSpritePiece 0xC848, 0x0F00, -19, -13

PackedSpriteAnimation_PackedBankB_19:
    SpriteWordFrame PackedSpriteFrame_TargetingLaunchSupport_32, 0x0008
PackedSpriteTiming_PackedBankB_022:
    SpriteWordLoop PackedSpriteAnimation_PackedBankB_19
PackedSpriteFrame_TargetingLaunchSupport_32:
    PackedSpritePiece 0x487A, 0x0900, -6, -8
    PackedSpritePiece 0xC848, 0x0F00, -19, -13

PackedSpriteAnimation_PackedBankB_20:
    SpriteWordFrame PackedSpriteFrame_PinkyPilotDown, 0x0008
PackedSpriteTiming_PackedBankB_023:
    SpriteWordLoop PackedSpriteAnimation_PackedBankB_20
PackedSpriteFrame_PinkyPilotDown:
    PackedSpritePiece 0x4877, 0x0200, -3, -7
    PackedSpritePiece 0xC848, 0x0F00, -19, -13

PackedSpriteAnimation_PackedBankB_21:
    SpriteWordFrame PackedSpriteFrame_TargetingLaunchSupport_33, 0x0008
PackedSpriteTiming_PackedBankB_024:
    SpriteWordLoop PackedSpriteAnimation_PackedBankB_21
PackedSpriteFrame_TargetingLaunchSupport_33:
    PackedSpritePiece 0x4871, 0x0900, -5, -23
    PackedSpritePiece 0xC848, 0x0F00, -19, -13

PackedSpriteAnimation_PackedBankB_22:
    SpriteWordFrame PackedSpriteFrame_TargetingLaunchSupport_34, 0x0008
PackedSpriteTiming_PackedBankB_025:
    SpriteWordLoop PackedSpriteAnimation_PackedBankB_22
PackedSpriteFrame_TargetingLaunchSupport_34:
    PackedSpritePiece 0x486E, 0x0800, -9, -28
    PackedSpritePiece 0xC848, 0x0F00, -19, -13

PackedSpriteAnimation_PackedBankB_23:
    SpriteWordFrame PackedSpriteFrame_TargetingLaunchSupport_35, 0x0008
PackedSpriteTiming_PackedBankB_026:
    SpriteWordLoop PackedSpriteAnimation_PackedBankB_23
PackedSpriteFrame_TargetingLaunchSupport_35:
    PackedSpritePiece 0x488D, 0x0500, -18, -18
    PackedSpritePiece 0xC848, 0x0F00, -19, -13

PackedSpriteAnimation_PackedBankB_24:
    SpriteWordFrame PackedSpriteFrame_PackedBankB_09, 0x0008
PackedSpriteTiming_PackedBankB_027:
    SpriteWordLoop PackedSpriteAnimation_PackedBankB_24
PackedSpriteFrame_PackedBankB_09:
    PackedSpritePiece 0x4858, 0x0E00, -23, -10
    PackedSpritePiece 0x486A, 0x0500, 1, -18
    PackedSpritePiece 0xC864, 0x0600, -23, -26

PackedSpriteAnimation_PackedBankB_25:
    SpriteWordFrame PackedSpriteFrame_AncientRuinsPinkyRoader_05, 0x0008
PackedSpriteTiming_PackedBankB_028:
    SpriteWordLoop PackedSpriteAnimation_PackedBankB_25
PackedSpriteFrame_AncientRuinsPinkyRoader_05:
    PackedSpritePiece 0x4858, 0x0E00, -23, -10
    PackedSpritePiece 0x4891, 0x0600, 1, -13
    PackedSpritePiece 0xC864, 0x0600, -23, -26

PackedSpriteAnimation_PackedBankB_26:
    SpriteWordFrame PackedSpriteFrame_AncientRuinsPinkyRoader_06, 0x0008
PackedSpriteTiming_PackedBankB_029:
    SpriteWordLoop PackedSpriteAnimation_PackedBankB_26
PackedSpriteFrame_AncientRuinsPinkyRoader_06:
    PackedSpritePiece 0xC82F, 0x0500, -8, -8

PackedSpriteAnimation_PackedBankB_27:
    SpriteWordFrame PackedSpriteFrame_AncientRuinsPinkyRoader_07, 0x0008
PackedSpriteTiming_PackedBankB_030:
    SpriteWordLoop PackedSpriteAnimation_PackedBankB_27
PackedSpriteFrame_AncientRuinsPinkyRoader_07:
    PackedSpritePiece 0xC833, 0x0000, -4, -4

PackedSpriteAnimation_PackedBankB_28:
    SpriteWordFrame PackedSpriteFrame_AncientRuinsPinkyRoader_08, 0x0008
PackedSpriteTiming_PackedBankB_031:
    SpriteWordLoop PackedSpriteAnimation_PackedBankB_28
PackedSpriteFrame_AncientRuinsPinkyRoader_08:
    PackedSpritePiece 0x4897, 0x0F00, -20, -19
    PackedSpritePiece 0xC8A7, 0x0000, 12, -15

PackedSpriteAnimation_PackedBankB_29:
    SpriteWordFrame PackedSpriteFrame_AncientRuinsPinkyRoader_09, 0x0008
PackedSpriteTiming_PackedBankB_032:
    SpriteWordLoop PackedSpriteAnimation_PackedBankB_29
PackedSpriteFrame_AncientRuinsPinkyRoader_09:
    PackedSpritePiece 0xC834, 0x0900, -11, -10

PackedSpriteAnimation_PackedBankB_30:
    SpriteWordFrame PackedSpriteFrame_AncientRuinsPinkyRoader_10, 0x0008
PackedSpriteTiming_PackedBankB_033:
    SpriteWordLoop PackedSpriteAnimation_PackedBankB_30
PackedSpriteFrame_AncientRuinsPinkyRoader_10:
    PackedSpritePiece 0xC83A, 0x0000, -5, -3

PackedSpriteAnimation_AncientRuinsPinkyRoader_02:
    SpriteWordFrame PackedSpriteFrame_PackedBankB_10, 0x0006
PackedSpriteTiming_PackedBankB_034:
    SpriteWordFrame PackedSpriteFrame_PackedBankB_11, 0x0007
PackedSpriteTiming_PackedBankB_035:
    SpriteWordFrame PackedSpriteFrame_PackedBankB_12, 0x0008
PackedSpriteTiming_PackedBankB_036:
    SpriteWordFrame PackedSpriteFrame_PackedBankB_11, 0x0007
PackedSpriteTiming_PackedBankB_037:
    SpriteWordFrame PackedSpriteFrame_PackedBankB_10, 0x00FF
PackedSpriteTiming_PackedBankB_038:
    SpriteWordLoop PackedSpriteAnimation_AncientRuinsPinkyRoader_02
PackedSpriteFrame_PackedBankB_10:
    PackedSpritePiece 0x8826, 0x0000, -5, -4
PackedSpriteFrame_PackedBankB_11:
    PackedSpritePiece 0x8827, 0x0500, -8, -8
PackedSpriteFrame_PackedBankB_12:
    PackedSpritePiece 0x882B, 0x0500, -9, -8

PackedSpriteAnimation_SharedSceneDisplaySystem_01:
    SpriteWordFrame PackedSpriteFrame_PackedBankB_13, 0x0008
PackedSpriteTiming_PackedBankB_039:
    SpriteWordLoop PackedSpriteAnimation_SharedSceneDisplaySystem_01
PackedSpriteFrame_PackedBankB_13:
    PackedSpritePiece 0x6800, 0x0E00, -8, -13
    PackedSpritePiece 0xE80C, 0x0500, -15, 2

PackedSpriteAnimation_SevenForceController_01:
    SpriteWordFrame PackedSpriteFrame_PackedBankB_14, 0x0008
PackedSpriteTiming_PackedBankB_040:
    SpriteWordFrame PackedSpriteFrame_PackedBankB_15, 0x0008
PackedSpriteTiming_PackedBankB_041:
    SpriteWordFrame PackedSpriteFrame_PackedBankB_16, 0x0008
PackedSpriteTiming_PackedBankB_042:
    SpriteWordLoop PackedSpriteAnimation_SevenForceController_01
PackedSpriteFrame_PackedBankB_14:
    PackedSpritePiece 0x682C, 0x0700, -16, -10
    PackedSpritePiece 0x6834, 0x0000, 8, 6
    PackedSpritePiece 0x6835, 0x0200, -16, 6
    PackedSpritePiece 0x680C, 0x0500, -25, -5
    PackedSpritePiece 0xE014, 0x0D00, -20, -30
PackedSpriteFrame_PackedBankB_15:
    PackedSpritePiece 0x682C, 0x0700, -16, -10
    PackedSpritePiece 0x6834, 0x0000, 8, 6
    PackedSpritePiece 0x6835, 0x0200, -16, 6
    PackedSpritePiece 0x680C, 0x0500, -25, -5
    PackedSpritePiece 0xE01C, 0x0D00, -18, -30
PackedSpriteFrame_PackedBankB_16:
    PackedSpritePiece 0x682C, 0x0700, -16, -10
    PackedSpritePiece 0x6834, 0x0000, 8, 6
    PackedSpritePiece 0x6835, 0x0200, -16, 6
    PackedSpritePiece 0x680C, 0x0500, -25, -5
    PackedSpritePiece 0xE024, 0x0D00, -18, -30

PackedSpriteAnimation_PackedBankB_31:
    SpriteWordFrame PackedSpriteFrame_PackedBankB_17, 0x0008
PackedSpriteTiming_PackedBankB_043:
    SpriteWordFrame PackedSpriteFrame_PackedBankB_18, 0x0008
PackedSpriteTiming_PackedBankB_044:
    SpriteWordFrame PackedSpriteFrame_PackedBankB_19, 0x0008
PackedSpriteTiming_PackedBankB_045:
    SpriteWordLoop PackedSpriteAnimation_PackedBankB_31
PackedSpriteFrame_PackedBankB_17:
    PackedSpritePiece 0x682C, 0x0700, -16, -11
    PackedSpritePiece 0x6834, 0x0000, 8, 5
    PackedSpritePiece 0x6835, 0x0200, -16, 5
    PackedSpritePiece 0x680C, 0x0500, -25, -6
    PackedSpritePiece 0xE014, 0x0D00, -22, -32
PackedSpriteFrame_PackedBankB_18:
    PackedSpritePiece 0x682C, 0x0700, -16, -11
    PackedSpritePiece 0x6834, 0x0000, 8, 5
    PackedSpritePiece 0x6835, 0x0200, -16, 5
    PackedSpritePiece 0x680C, 0x0500, -25, -6
    PackedSpritePiece 0xE01C, 0x0D00, -20, -32
PackedSpriteFrame_PackedBankB_19:
    PackedSpritePiece 0x682C, 0x0700, -16, -11
    PackedSpritePiece 0x6834, 0x0000, 8, 5
    PackedSpritePiece 0x6835, 0x0200, -16, 5
    PackedSpritePiece 0x680C, 0x0500, -25, -6
    PackedSpritePiece 0xE024, 0x0D00, -20, -32

PackedSpriteAnimation_SevenForceController_02:
    SpriteWordFrame PackedSpriteFrame_PackedBankB_20, 0x0008
PackedSpriteTiming_PackedBankB_046:
    SpriteWordFrame PackedSpriteFrame_PackedBankB_21, 0x0008
PackedSpriteTiming_PackedBankB_047:
    SpriteWordFrame PackedSpriteFrame_PackedBankB_22, 0x0008
PackedSpriteTiming_PackedBankB_048:
    SpriteWordLoop PackedSpriteAnimation_SevenForceController_02
PackedSpriteFrame_PackedBankB_20:
    PackedSpritePiece 0x682C, 0x0700, -16, -10
    PackedSpritePiece 0x6834, 0x0000, 8, 6
    PackedSpritePiece 0x6838, 0x0600, -16, 6
    PackedSpritePiece 0x680C, 0x0500, -25, -5
    PackedSpritePiece 0xE014, 0x0D00, -20, -30
PackedSpriteFrame_PackedBankB_21:
    PackedSpritePiece 0x682C, 0x0700, -16, -10
    PackedSpritePiece 0x6834, 0x0000, 8, 6
    PackedSpritePiece 0x6838, 0x0600, -16, 6
    PackedSpritePiece 0x680C, 0x0500, -25, -5
    PackedSpritePiece 0xE01C, 0x0D00, -18, -30
PackedSpriteFrame_PackedBankB_22:
    PackedSpritePiece 0x682C, 0x0700, -16, -10
    PackedSpritePiece 0x6834, 0x0000, 8, 6
    PackedSpritePiece 0x6838, 0x0600, -16, 6
    PackedSpritePiece 0x680C, 0x0500, -25, -5
    PackedSpritePiece 0xE024, 0x0D00, -18, -30

PackedSpriteAnimation_SevenForceController_03:
    SpriteWordFrame PackedSpriteFrame_PackedBankB_23, 0x0008
PackedSpriteTiming_PackedBankB_049:
    SpriteWordFrame PackedSpriteFrame_PackedBankB_24, 0x0008
PackedSpriteTiming_PackedBankB_050:
    SpriteWordFrame PackedSpriteFrame_PackedBankB_25, 0x0008
PackedSpriteTiming_PackedBankB_051:
    SpriteWordLoop PackedSpriteAnimation_SevenForceController_03
PackedSpriteFrame_PackedBankB_23:
    PackedSpritePiece 0x683E, 0x0D00, -16, -8
    PackedSpritePiece 0x6846, 0x0100, -16, -16
    PackedSpritePiece 0x6848, 0x0000, -8, -24
    PackedSpritePiece 0x6849, 0x0600, -7, -5
    PackedSpritePiece 0x680C, 0x0500, -23, 0
    PackedSpritePiece 0xE014, 0x0D00, -19, -28
PackedSpriteFrame_PackedBankB_24:
    PackedSpritePiece 0x683E, 0x0D00, -16, -8
    PackedSpritePiece 0x6846, 0x0100, -16, -16
    PackedSpritePiece 0x6848, 0x0000, -8, -24
    PackedSpritePiece 0x6849, 0x0600, -7, -5
    PackedSpritePiece 0x680C, 0x0500, -23, 0
    PackedSpritePiece 0xE01C, 0x0D00, -18, -28
PackedSpriteFrame_PackedBankB_25:
    PackedSpritePiece 0x683E, 0x0D00, -16, -8
    PackedSpritePiece 0x6846, 0x0100, -16, -16
    PackedSpritePiece 0x6848, 0x0000, -8, -24
    PackedSpritePiece 0x6849, 0x0600, -7, -5
    PackedSpritePiece 0x680C, 0x0500, -23, 0
    PackedSpritePiece 0xE024, 0x0D00, -18, -28

PackedSpriteAnimation_SevenForceController_04:
    SpriteWordFrame PackedSpriteFrame_PackedBankB_26, 0x0008
PackedSpriteTiming_PackedBankB_052:
    SpriteWordFrame PackedSpriteFrame_PackedBankB_27, 0x0008
PackedSpriteTiming_PackedBankB_053:
    SpriteWordFrame PackedSpriteFrame_PackedBankB_28, 0x0008
PackedSpriteTiming_PackedBankB_054:
    SpriteWordLoop PackedSpriteAnimation_SevenForceController_04
PackedSpriteFrame_PackedBankB_26:
    PackedSpritePiece 0x683E, 0x0D00, -16, -8
    PackedSpritePiece 0x6846, 0x0100, -16, -16
    PackedSpritePiece 0x6848, 0x0000, -8, -24
    PackedSpritePiece 0x6849, 0x0600, -7, -5
    PackedSpritePiece 0x680C, 0x0500, -23, 0
    PackedSpritePiece 0xE014, 0x0D00, -22, -24
PackedSpriteFrame_PackedBankB_27:
    PackedSpritePiece 0x683E, 0x0D00, -16, -8
    PackedSpritePiece 0x6846, 0x0100, -16, -16
    PackedSpritePiece 0x6848, 0x0000, -8, -24
    PackedSpritePiece 0x6849, 0x0600, -7, -5
    PackedSpritePiece 0x680C, 0x0500, -23, 0
    PackedSpritePiece 0xE01C, 0x0D00, -20, -24
PackedSpriteFrame_PackedBankB_28:
    PackedSpritePiece 0x683E, 0x0D00, -16, -8
    PackedSpritePiece 0x6846, 0x0100, -16, -16
    PackedSpritePiece 0x6848, 0x0000, -8, -24
    PackedSpritePiece 0x6849, 0x0600, -7, -5
    PackedSpritePiece 0x680C, 0x0500, -23, 0
    PackedSpritePiece 0xE024, 0x0D00, -20, -24

PackedSpriteAnimation_SevenForceController_05:
    SpriteWordFrame PackedSpriteFrame_PackedBankB_29, 0x0008
PackedSpriteTiming_PackedBankB_055:
    SpriteWordFrame PackedSpriteFrame_PackedBankB_30, 0x0008
PackedSpriteTiming_PackedBankB_056:
    SpriteWordFrame PackedSpriteFrame_PackedBankB_31, 0x0008
PackedSpriteTiming_PackedBankB_057:
    SpriteWordLoop PackedSpriteAnimation_SevenForceController_05
PackedSpriteFrame_PackedBankB_29:
    PackedSpritePiece 0x6014, 0x0D00, -13, -22
    PackedSpritePiece 0x684F, 0x0D00, -12, -1
    PackedSpritePiece 0x6857, 0x0D00, 0, -13
    PackedSpritePiece 0x680C, 0x0500, -16, 7
    PackedSpritePiece 0xE85F, 0x0000, 8, -17
PackedSpriteFrame_PackedBankB_30:
    PackedSpritePiece 0x601C, 0x0D00, -12, -22
    PackedSpritePiece 0x684F, 0x0D00, -12, -1
    PackedSpritePiece 0x6857, 0x0D00, 0, -13
    PackedSpritePiece 0x685F, 0x0000, 8, -17
    PackedSpritePiece 0xE80C, 0x0500, -16, 7
PackedSpriteFrame_PackedBankB_31:
    PackedSpritePiece 0x6024, 0x0D00, -12, -22
    PackedSpritePiece 0x684F, 0x0D00, -12, -1
    PackedSpritePiece 0x6857, 0x0D00, 0, -13
    PackedSpritePiece 0x685F, 0x0000, 8, -17
    PackedSpritePiece 0xE80C, 0x0500, -16, 7

PackedSpriteAnimation_SevenForceController_06:
    SpriteWordFrame PackedSpriteFrame_PackedBankB_32, 0x0008
PackedSpriteTiming_PackedBankB_058:
    SpriteWordFrame PackedSpriteFrame_PackedBankB_33, 0x0008
PackedSpriteTiming_PackedBankB_059:
    SpriteWordFrame PackedSpriteFrame_PackedBankB_34, 0x0008
PackedSpriteTiming_PackedBankB_060:
    SpriteWordLoop PackedSpriteAnimation_SevenForceController_06
PackedSpriteFrame_PackedBankB_32:
    PackedSpritePiece 0xE814, 0x0D00, -12, -16
PackedSpriteFrame_PackedBankB_33:
    PackedSpritePiece 0xE81C, 0x0D00, -10, -16
PackedSpriteFrame_PackedBankB_34:
    PackedSpritePiece 0xE824, 0x0D00, -10, -16

PackedSpriteAnimation_SharedGreenLandingFall:
    SpriteWordFrame PackedSpriteFrame_PackedBankB_35, 0x0008
PackedSpriteTiming_PackedBankB_061:
    SpriteWordLoop PackedSpriteAnimation_SharedGreenLandingFall
PackedSpriteFrame_PackedBankB_35:
    PackedSpritePiece 0x6849, 0x0600, -7, -5
    PackedSpritePiece 0x683E, 0x0D00, -16, -8
    PackedSpritePiece 0x6846, 0x0100, -16, -16
    PackedSpritePiece 0x6848, 0x0000, -8, -24
    PackedSpritePiece 0xE80C, 0x0500, -23, 0

PackedSpriteAnimation_SharedGreenNeutralDescent:
    SpriteWordFrame PackedSpriteFrame_PackedBankB_36, 0x0010
PackedSpriteTiming_PackedBankB_062:
    SpriteWordFrame PackedSpriteFrame_PackedBankB_37, 0x00FF
PackedSpriteTiming_PackedBankB_063:
    SpriteWordLoop PackedSpriteAnimation_SharedGreenNeutralDescent
PackedSpriteFrame_PackedBankB_36:
    PackedSpritePiece 0x684F, 0x0D00, -12, 1
    PackedSpritePiece 0x6857, 0x0D00, 0, -11
    PackedSpritePiece 0x685F, 0x0000, 8, -15
    PackedSpritePiece 0xE80C, 0x0500, -16, 9
PackedSpriteFrame_PackedBankB_37:
    PackedSpritePiece 0x68CC, 0x0A00, -13, -14
    PackedSpritePiece 0x68D5, 0x0500, -13, -24
    PackedSpritePiece 0x6057, 0x0D00, 0, -20
    PackedSpritePiece 0xE05F, 0x0000, 8, 8

PackedSpriteAnimation_SharedGreenIdleHold:
    SpriteWordFrame PackedSpriteFrame_PackedBankB_38, 0x0008
PackedSpriteTiming_PackedBankB_064:
    SpriteWordLoop PackedSpriteAnimation_SharedGreenIdleHold
PackedSpriteFrame_PackedBankB_38:
    PackedSpritePiece 0x682C, 0x0700, -16, -11
    PackedSpritePiece 0x6834, 0x0000, 8, 5
    PackedSpritePiece 0x6835, 0x0200, -16, 5
    PackedSpritePiece 0xE80C, 0x0500, -25, -6

PackedSpriteAnimation_LinkedCombatAttachedBodyFamily_01:
    SpriteWordFrame PackedSpriteFrame_PackedBankB_39, 0x0008
PackedSpriteTiming_PackedBankB_065:
    SpriteWordFrame PackedSpriteFrame_PackedBankB_40, 0x0008
PackedSpriteTiming_PackedBankB_066:
    SpriteWordLoop PackedSpriteAnimation_LinkedCombatAttachedBodyFamily_01
PackedSpriteFrame_PackedBankB_39:
    PackedSpritePiece 0x682C, 0x0700, -16, -11
    PackedSpritePiece 0x6834, 0x0000, 8, 5
    PackedSpritePiece 0x68AE, 0x0600, -17, 5
    PackedSpritePiece 0xE80C, 0x0500, -25, -6
PackedSpriteFrame_PackedBankB_40:
    PackedSpritePiece 0x682C, 0x0700, -16, -11
    PackedSpritePiece 0x6834, 0x0000, 8, 5
    PackedSpritePiece 0x6838, 0x0600, -16, 5
    PackedSpritePiece 0xE80C, 0x0500, -25, -6

PackedSpriteAnimation_LinkedCombatAttachedBodyFamily_02:
    SpriteWordFrame PackedSpriteFrame_PackedBankB_41, 0x0008
PackedSpriteTiming_PackedBankB_067:
    SpriteWordLoop PackedSpriteAnimation_LinkedCombatAttachedBodyFamily_02
PackedSpriteFrame_PackedBankB_41:
    PackedSpritePiece 0x682C, 0x0700, -16, -11
    PackedSpritePiece 0x6834, 0x0000, 8, 5
    PackedSpritePiece 0x68C3, 0x0A00, -16, 5
    PackedSpritePiece 0xE80C, 0x0500, -25, -6

PackedSpriteAnimation_LinkedCombatAttachedBodyFamily_03:
    SpriteWordFrame PackedSpriteFrame_PackedBankB_42, 0x0015
PackedSpriteTiming_PackedBankB_068:
    SpriteWordFrame PackedSpriteFrame_PackedBankB_43, 0x000E
PackedSpriteTiming_PackedBankB_069:
    SpriteWordLoop PackedSpriteAnimation_LinkedCombatAttachedBodyFamily_03
PackedSpriteFrame_PackedBankB_42:
    PackedSpritePiece 0x6887, 0x0D00, -19, -9
    PackedSpritePiece 0x6900, 0x0500, -5, -4
    PackedSpritePiece 0x6904, 0x0400, 8, -6
    PackedSpritePiece 0xE80C, 0x0500, -25, -1
PackedSpriteFrame_PackedBankB_43:
    PackedSpritePiece 0x6887, 0x0D00, -16, -9
    PackedSpritePiece 0x68FA, 0x0500, -2, -4
    PackedSpritePiece 0x68FE, 0x0400, 8, -7
    PackedSpritePiece 0xE80C, 0x0500, -22, -1

PackedSpriteAnimation_SharedGreenDescendLaunch:
    SpriteWordFrame PackedSpriteFrame_PackedBankB_44, 0x000B
PackedSpriteTiming_PackedBankB_070:
    SpriteWordFrame PackedSpriteFrame_PackedBankB_45, 0x00FF
PackedSpriteTiming_PackedBankB_071:
    SpriteWordLoop PackedSpriteAnimation_SharedGreenDescendLaunch
PackedSpriteFrame_PackedBankB_44:
    PackedSpritePiece 0x68CC, 0x0A00, -19, -5
    PackedSpritePiece 0x68D5, 0x0500, -19, -15
    PackedSpritePiece 0x6940, 0x0500, -4, -9
    PackedSpritePiece 0xE944, 0x0100, 0, -16
PackedSpriteFrame_PackedBankB_45:
    PackedSpritePiece 0x6928, 0x0A00, -6, -12
    PackedSpritePiece 0x683E, 0x0D00, -16, -8
    PackedSpritePiece 0x6846, 0x0100, -16, -16
    PackedSpritePiece 0x6848, 0x0000, -8, -24
    PackedSpritePiece 0xE80C, 0x0500, -23, 0

PackedSpriteAnimation_PackedBankB_32:
    SpriteWordFrame PackedSpriteFrame_LinkedCombatAttachedBodyFamily_01, 0x0007
PackedSpriteTiming_PackedBankB_072:
    SpriteWordFrame PackedSpriteFrame_LinkedCombatAttachedBodyFamily_02, 0x000B
PackedSpriteTiming_PackedBankB_073:
    SpriteWordFrame PackedSpriteFrame_LinkedCombatAttachedBodyFamily_03, 0x0009
PackedSpriteTiming_PackedBankB_074:
    SpriteWordLoop PackedSpriteAnimation_PackedBankB_32
PackedSpriteFrame_LinkedCombatAttachedBodyFamily_01:
    PackedSpritePiece 0x68CC, 0x0A00, -22, -4
    PackedSpritePiece 0x68D5, 0x0500, -22, -14
    PackedSpritePiece 0xE8E2, 0x0A00, -6, -12
PackedSpriteFrame_LinkedCombatAttachedBodyFamily_02:
    PackedSpritePiece 0x68CC, 0x0A00, -21, -4
    PackedSpritePiece 0x68D5, 0x0500, -21, -14
    PackedSpritePiece 0xE8EB, 0x0600, -6, -7
PackedSpriteFrame_LinkedCombatAttachedBodyFamily_03:
    PackedSpritePiece 0x68CC, 0x0A00, -20, -4
    PackedSpritePiece 0x68D5, 0x0500, -20, -14
    PackedSpritePiece 0xE8F1, 0x0A00, -4, -13

PackedSpriteAnimation_PackedBankB_33:
    SpriteWordFrame PackedSpriteFrame_LinkedCombatAttachedBodyFamily_04, 0x0007
PackedSpriteTiming_PackedBankB_075:
    SpriteWordFrame PackedSpriteFrame_LinkedCombatAttachedBodyFamily_05, 0x000B
PackedSpriteTiming_PackedBankB_076:
    SpriteWordFrame PackedSpriteFrame_LinkedCombatAttachedBodyFamily_06, 0x0009
PackedSpriteTiming_PackedBankB_077:
    SpriteWordLoop PackedSpriteAnimation_PackedBankB_33
PackedSpriteFrame_LinkedCombatAttachedBodyFamily_04:
    PackedSpritePiece 0x6887, 0x0D00, -20, -9
    PackedSpritePiece 0x68E2, 0x0A00, -5, -12
    PackedSpritePiece 0xE80C, 0x0500, -26, -1
PackedSpriteFrame_LinkedCombatAttachedBodyFamily_05:
    PackedSpritePiece 0x6887, 0x0D00, -21, -9
    PackedSpritePiece 0x68EB, 0x0600, -6, -6
    PackedSpritePiece 0xE80C, 0x0500, -27, -1
PackedSpriteFrame_LinkedCombatAttachedBodyFamily_06:
    PackedSpritePiece 0x6887, 0x0D00, -19, -9
    PackedSpritePiece 0x68F1, 0x0A00, -4, -13
    PackedSpritePiece 0xE80C, 0x0500, -25, -1

PackedSpriteAnimation_LinkedCombatAttachedBodyFamily_04:
    SpriteWordFrame PackedSpriteFrame_PackedBankB_46, 0x0005
PackedSpriteTiming_PackedBankB_078:
    SpriteWordFrame PackedSpriteFrame_PackedBankB_48, 0x0004
PackedSpriteTiming_PackedBankB_079:
    SpriteWordFrame PackedSpriteFrame_PackedBankB_49, 0x0003
PackedSpriteTiming_PackedBankB_080:
    SpriteWordFrame PackedSpriteFrame_PackedBankB_47, 0x00FF
PackedSpriteTiming_PackedBankB_081:
    SpriteWordLoop PackedSpriteAnimation_LinkedCombatAttachedBodyFamily_04
PackedSpriteFrame_PackedBankB_46:
    PackedSpritePiece 0x684F, 0x0D00, -18, -12
    PackedSpritePiece 0x680C, 0x0500, -22, -4
    PackedSpritePiece 0xE8E2, 0x0A00, -5, -19
PackedSpriteFrame_PackedBankB_47:
    PackedSpritePiece 0x604F, 0x0D00, -12, -36
    PackedSpritePiece 0x6057, 0x0D00, 0, -21
    PackedSpritePiece 0x605F, 0x0000, 8, 7
    PackedSpritePiece 0xE010, 0x0500, -16, -28
PackedSpriteFrame_PackedBankB_48:
    PackedSpritePiece 0x6868, 0x0B00, -34, -17
    PackedSpritePiece 0x68E2, 0x0A00, -5, -15
    PackedSpritePiece 0xE80C, 0x0500, -24, -15
PackedSpriteFrame_PackedBankB_49:
    PackedSpritePiece 0x6868, 0x0B00, -28, -26
    PackedSpritePiece 0x6057, 0x0D00, 0, -21
    PackedSpritePiece 0x605F, 0x0000, 8, 7
    PackedSpritePiece 0xE80C, 0x0500, -18, -24

PackedSpriteAnimation_LinkedCombatAttachedBodyFamily_05:
    SpriteWordFrame PackedSpriteFrame_PackedBankB_50, 0x000D
PackedSpriteTiming_PackedBankB_082:
    SpriteWordFrame PackedSpriteFrame_PackedBankB_52, 0x0005
PackedSpriteTiming_PackedBankB_083:
    SpriteWordFrame PackedSpriteFrame_PackedBankB_51, 0x00FF
PackedSpriteTiming_PackedBankB_084:
    SpriteWordLoop PackedSpriteAnimation_LinkedCombatAttachedBodyFamily_05
PackedSpriteFrame_PackedBankB_50:
    PackedSpritePiece 0x6849, 0x0600, -3, -8
    PackedSpritePiece 0x684F, 0x0D00, -16, -8
    PackedSpritePiece 0xE80C, 0x0500, -20, 0
PackedSpriteFrame_PackedBankB_51:
    PackedSpritePiece 0x6874, 0x0900, -16, -6
    PackedSpritePiece 0x687A, 0x0200, -14, 15
    PackedSpritePiece 0x6940, 0x0500, -3, -7
    PackedSpritePiece 0x6944, 0x0100, 1, -14
    PackedSpritePiece 0xE80C, 0x0500, -18, 2
PackedSpriteFrame_PackedBankB_52:
    PackedSpritePiece 0x684F, 0x0D00, -17, -5
    PackedSpritePiece 0x6940, 0x0500, -3, -7
    PackedSpritePiece 0x6944, 0x0100, 1, -14
    PackedSpritePiece 0xE80C, 0x0500, -21, 3

PackedSpriteAnimation_LinkedCombatAttachedBodyFamily_06:
    SpriteWordFrame PackedSpriteFrame_PackedBankB_54, 0x000D
PackedSpriteTiming_PackedBankB_085:
    SpriteWordFrame PackedSpriteFrame_PackedBankB_53, 0x0005
PackedSpriteTiming_PackedBankB_086:
    SpriteWordFrame PackedSpriteFrame_PackedBankB_55, 0x00FF
PackedSpriteTiming_PackedBankB_087:
    SpriteWordLoop PackedSpriteAnimation_LinkedCombatAttachedBodyFamily_06
PackedSpriteFrame_PackedBankB_53:
    PackedSpritePiece 0x6868, 0x0B00, -27, -6
    PackedSpritePiece 0x6857, 0x0D00, 0, -11
    PackedSpritePiece 0x685F, 0x0000, 8, -15
    PackedSpritePiece 0xE80C, 0x0500, -17, -4
PackedSpriteFrame_PackedBankB_54:
    PackedSpritePiece 0x6868, 0x0B00, -28, -26
    PackedSpritePiece 0x6057, 0x0D00, 0, -21
    PackedSpritePiece 0x605F, 0x0000, 8, 7
    PackedSpritePiece 0xE80C, 0x0500, -18, -24
PackedSpriteFrame_PackedBankB_55:
    PackedSpritePiece 0x6874, 0x0900, -11, 2
    PackedSpritePiece 0x687A, 0x0200, -9, 23
    PackedSpritePiece 0x6857, 0x0D00, 0, -11
    PackedSpritePiece 0x685F, 0x0000, 8, -15
    PackedSpritePiece 0xE80C, 0x0500, -13, 10

PackedSpriteAnimation_PackedBankB_34:
    SpriteWordFrame PackedSpriteFrame_PackedBankB_56, 0x000B
PackedSpriteTiming_PackedBankB_088:
    SpriteWordFrame PackedSpriteFrame_PackedBankB_57, 0x00FF
PackedSpriteTiming_PackedBankB_089:
    SpriteWordLoop PackedSpriteAnimation_PackedBankB_34
PackedSpriteFrame_PackedBankB_56:
    PackedSpritePiece 0x6849, 0x0600, -3, -8
    PackedSpritePiece 0x684F, 0x0D00, -16, -8
    PackedSpritePiece 0xE810, 0x0500, -20, 0
PackedSpriteFrame_PackedBankB_57:
    PackedSpritePiece 0x6849, 0x0600, -3, -8
    PackedSpritePiece 0x687D, 0x0D00, -15, -12
    PackedSpritePiece 0x6885, 0x0400, -15, -26
    PackedSpritePiece 0xE810, 0x0500, -20, -3

PackedSpriteAnimation_LinkedCombatAttachedBodyFamily_07:
    SpriteWordFrame PackedSpriteFrame_PackedBankB_58, 0x0009
PackedSpriteTiming_PackedBankB_090:
    SpriteWordFrame PackedSpriteFrame_PackedBankB_60, 0x0005
PackedSpriteTiming_PackedBankB_091:
    SpriteWordFrame PackedSpriteFrame_PackedBankB_59, 0x00FF
PackedSpriteTiming_PackedBankB_092:
    SpriteWordLoop PackedSpriteAnimation_LinkedCombatAttachedBodyFamily_07
PackedSpriteFrame_PackedBankB_58:
    PackedSpritePiece 0x604F, 0x0D00, -12, -16
    PackedSpritePiece 0x6857, 0x0D00, 0, -12
    PackedSpritePiece 0x685F, 0x0000, 8, -16
    PackedSpritePiece 0xE010, 0x0500, -16, -8
PackedSpriteFrame_PackedBankB_59:
    PackedSpritePiece 0x6868, 0x0B00, -28, -26
    PackedSpritePiece 0x6057, 0x0D00, 0, -21
    PackedSpritePiece 0x605F, 0x0000, 8, 7
    PackedSpritePiece 0xE80C, 0x0500, -18, -24
PackedSpriteFrame_PackedBankB_60:
    PackedSpritePiece 0x607D, 0x0D00, -12, -32
    PackedSpritePiece 0x6085, 0x0400, -12, -2
    PackedSpritePiece 0x6057, 0x0D00, 0, -21
    PackedSpritePiece 0x605F, 0x0000, 8, 7
    PackedSpritePiece 0xE010, 0x0500, -17, -25

PackedSpriteAnimation_LinkedCombatAttachedBodyFamily_08:
    SpriteWordFrame PackedSpriteFrame_PackedBankB_61, 0x000A
PackedSpriteTiming_PackedBankB_093:
    SpriteWordFrame PackedSpriteFrame_PackedBankB_62, 0x0006
PackedSpriteTiming_PackedBankB_094:
    SpriteWordFrame PackedSpriteFrame_PackedBankB_63, 0x00FF
PackedSpriteTiming_PackedBankB_095:
    SpriteWordLoop PackedSpriteAnimation_LinkedCombatAttachedBodyFamily_08
PackedSpriteFrame_PackedBankB_61:
    PackedSpritePiece 0x6928, 0x0A00, -1, -15
    PackedSpritePiece 0x6868, 0x0B00, -28, -16
    PackedSpritePiece 0xE80C, 0x0500, -18, -14
PackedSpriteFrame_PackedBankB_62:
    PackedSpritePiece 0x68B4, 0x0A00, -24, -8
    PackedSpritePiece 0x68BD, 0x0500, -8, -24
    PackedSpritePiece 0x6931, 0x0900, 0, -8
    PackedSpritePiece 0x68C1, 0x0400, 0, -8
    PackedSpritePiece 0xE937, 0x0000, 14, -14
PackedSpriteFrame_PackedBankB_63:
    PackedSpritePiece 0x68B4, 0x0A00, -24, -9
    PackedSpritePiece 0x68BD, 0x0500, -8, -25
    PackedSpritePiece 0x6938, 0x0500, 0, -9
    PackedSpritePiece 0x693C, 0x0C00, 0, 2
    PackedSpritePiece 0xE8C1, 0x0400, 0, -9

PackedSpriteAnimation_PackedBankB_35:
    SpriteWordFrame PackedSpriteFrame_LinkedCombatAttachedBodyFamily_07, 0x0008
PackedSpriteTiming_PackedBankB_096:
    SpriteWordLoop PackedSpriteAnimation_PackedBankB_35
PackedSpriteFrame_LinkedCombatAttachedBodyFamily_07:
    PackedSpritePiece 0x68D9, 0x0A00, -26, -6
    PackedSpritePiece 0x6940, 0x0500, -2, -8
    PackedSpritePiece 0xE944, 0x0100, 2, -15

PackedSpriteAnimation_LinkedCombatAttachedBodyFamily_09:
    SpriteWordFrame PackedSpriteFrame_LinkedCombatAttachedBodyFamily_08, 0x0008
PackedSpriteTiming_PackedBankB_097:
    SpriteWordLoop PackedSpriteAnimation_LinkedCombatAttachedBodyFamily_09
PackedSpriteFrame_LinkedCombatAttachedBodyFamily_08:
    PackedSpritePiece 0x6860, 0x0D00, -11, 4
    PackedSpritePiece 0x6857, 0x0D00, 0, -13
    PackedSpritePiece 0x685F, 0x0000, 8, -17
    PackedSpritePiece 0xE80C, 0x0500, -14, 11

PackedSpriteAnimation_PackedBankB_36:
    SpriteWordFrame PackedSpriteFrame_PackedBankB_64, 0x0008
PackedSpriteTiming_PackedBankB_098:
    SpriteWordLoop PackedSpriteAnimation_PackedBankB_36
PackedSpriteFrame_PackedBankB_64:
    PackedSpritePiece 0x6849, 0x0600, -4, -11
    PackedSpritePiece 0x6860, 0x0D00, -16, -8
    PackedSpritePiece 0xE80C, 0x0500, -19, -1

PackedSpriteAnimation_PackedBankB_37:
    SpriteWordFrame PackedSpriteFrame_LinkedCombatAttachedBodyFamily_09, 0x0008
PackedSpriteTiming_PackedBankB_099:
    SpriteWordLoop PackedSpriteAnimation_PackedBankB_37
PackedSpriteFrame_LinkedCombatAttachedBodyFamily_09:
    PackedSpritePiece 0x6860, 0x0D00, -9, 5
    PackedSpritePiece 0x6857, 0x0D00, 0, -11
    PackedSpritePiece 0x685F, 0x0000, 8, -15
    PackedSpritePiece 0xE80C, 0x0500, -12, 12

PackedSpriteAnimation_LinkedCombatAttachedBodyFamily_10:
    SpriteWordFrame PackedSpriteFrame_PackedBankB_65, 0x0008
PackedSpriteTiming_PackedBankB_100:
    SpriteWordLoop PackedSpriteAnimation_LinkedCombatAttachedBodyFamily_10
PackedSpriteFrame_PackedBankB_65:
    PackedSpritePiece 0x6906, 0x0600, -16, 0
    PackedSpritePiece 0x6860, 0x0D00, -15, 8
    PackedSpritePiece 0xE80C, 0x0500, -18, 15

PackedSpriteAnimation_LinkedCombatAttachedBodyFamily_11:
    SpriteWordFrame PackedSpriteFrame_PackedBankB_66, 0x0008
PackedSpriteTiming_PackedBankB_101:
    SpriteWordLoop PackedSpriteAnimation_LinkedCombatAttachedBodyFamily_11
PackedSpriteFrame_PackedBankB_66:
    PackedSpritePiece 0x68A3, 0x0A00, -27, -11
    PackedSpritePiece 0x68E2, 0x0A00, -5, -12
    PackedSpritePiece 0xE8AC, 0x0100, -17, 13

PackedSpriteAnimation_LinkedCombatAttachedBodyFamily_12:
    SpriteWordFrame PackedSpriteFrame_PackedBankB_67, 0x0008
PackedSpriteTiming_PackedBankB_102:
    SpriteWordLoop PackedSpriteAnimation_LinkedCombatAttachedBodyFamily_12
PackedSpriteFrame_PackedBankB_67:
    PackedSpritePiece 0x68A3, 0x0A00, -27, -10
    PackedSpritePiece 0x6849, 0x0600, -5, -6
    PackedSpritePiece 0xE8AC, 0x0100, -17, 14

PackedSpriteAnimation_LinkedCombatAttachedBodyFamily_13:
    SpriteWordFrame PackedSpriteFrame_PackedBankB_73, 0x0005
PackedSpriteTiming_PackedBankB_103:
    SpriteWordFrame PackedSpriteFrame_PackedBankB_68, 0x0002
PackedSpriteTiming_PackedBankB_104:
    SpriteWordFrame PackedSpriteFrame_PackedBankB_69, 0x0004
PackedSpriteTiming_PackedBankB_105:
    SpriteWordFrame PackedSpriteFrame_PackedBankB_70, 0x0005
PackedSpriteTiming_PackedBankB_106:
    SpriteWordFrame PackedSpriteFrame_PackedBankB_71, 0x0005
PackedSpriteTiming_PackedBankB_107:
    SpriteWordFrame PackedSpriteFrame_PackedBankB_72, 0x00FF
PackedSpriteTiming_PackedBankB_108:
    SpriteWordLoop PackedSpriteAnimation_LinkedCombatAttachedBodyFamily_13
PackedSpriteFrame_PackedBankB_68:
    PackedSpritePiece 0x68A3, 0x0A00, -16, -17
    PackedSpritePiece 0x6920, 0x0D00, 2, -11
    PackedSpritePiece 0xE8AC, 0x0100, -6, 7
PackedSpriteFrame_PackedBankB_69:
    PackedSpritePiece 0x6912, 0x0D00, 0, -7
    PackedSpritePiece 0xE88F, 0x0E00, -3, -20
PackedSpriteFrame_PackedBankB_70:
    PackedSpritePiece 0x690C, 0x0600, -11, -2
    PackedSpritePiece 0xE88F, 0x0E00, -1, -20
PackedSpriteFrame_PackedBankB_71:
    PackedSpritePiece 0x690C, 0x0600, -9, -1
    PackedSpritePiece 0xE89B, 0x0D00, 1, -26
PackedSpriteFrame_PackedBankB_72:
    PackedSpritePiece 0x6912, 0x0D00, 1, -5
    PackedSpritePiece 0xE89B, 0x0D00, 1, -26
PackedSpriteFrame_PackedBankB_73:
    PackedSpritePiece 0x68A3, 0x0A00, -18, -16
    PackedSpritePiece 0x6920, 0x0D00, 4, -8
    PackedSpritePiece 0xE8AC, 0x0100, -8, 8

PackedSpriteAnimation_LinkedCombatAttachedBodyFamily_14:
    SpriteWordFrame PackedSpriteFrame_PackedBankB_74, 0x0008
PackedSpriteTiming_PackedBankB_109:
    SpriteWordLoop PackedSpriteAnimation_LinkedCombatAttachedBodyFamily_14
PackedSpriteFrame_PackedBankB_74:
    PackedSpritePiece 0x690C, 0x0600, -11, -2
    PackedSpritePiece 0xE88F, 0x0E00, -1, -20

PackedSpriteAnimation_PackedBankB_38:
    SpriteWordFrame PackedSpriteFrame_LinkedCombatAttachedBodyFamily_10, 0x0008
PackedSpriteTiming_PackedBankB_110:
    SpriteWordFrame PackedSpriteFrame_LinkedCombatAttachedBodyFamily_11, 0x00FF
PackedSpriteTiming_PackedBankB_111:
    SpriteWordLoop PackedSpriteAnimation_PackedBankB_38
PackedSpriteFrame_LinkedCombatAttachedBodyFamily_10:
    PackedSpritePiece 0x690C, 0x0600, -11, -2
    PackedSpritePiece 0xE88F, 0x0E00, -1, -20
PackedSpriteFrame_LinkedCombatAttachedBodyFamily_11:
    PackedSpritePiece 0x68CC, 0x0A00, -14, 4
    PackedSpritePiece 0x691A, 0x0900, 3, -2
    PackedSpritePiece 0x78C1, 0x0400, -5, -1
    PackedSpritePiece 0xE8D5, 0x0500, -14, -6
