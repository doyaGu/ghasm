/* Authoritative GNU as data module. */
/* MODULE OWNERSHIP */
/* @module packed_sprite_mapping_bank_a $0DF2D0 $0E07DC */
/* @region structured_data packed_sprite_mapping_bank_a $0DF2D0 $0E07DC */
/* END MODULE OWNERSHIP */

/*
 * Shared word-timed cast mappings for stage and front-end scene records.
 * SpriteMapping_SelectWordTimedFrame consumes signed row-relative offsets and
 * durations; a zero duration redirects once to another timing row.
 *
 * SpriteRenderer_EmitPackedPieces6Byte consumes attributes/final.w, size/link.w,
 * signed Y.b and X.b. Tile indices are relative to the record's tile base.
 * All 92 streams (178 frame rows / 92 entry loops), 176 frames and 718 pieces
 * are native. Keep 102 exported interfaces (49 streams / 53 frames) and
 * duplicate storage. Soldier, scene-cast, Swapping Reg, Giant Soldier, Smash
 * companion, Mine formation and Story actors share these tile-base-relative
 * poses (cross-checked with native world_art_*.c and sprite_script.c), so
 * multi-consumer entries retain neutral PackedBankA_* ordinals rather than one
 * caller's artwork/action name.
 *
 * Ordinary packed records use word timing: $00FF means 255 ticks, not a hold.
 * Pool/render mode and tile base remain caller-owned. Base $300 fits all
 * pieces in common $6000/$8000 loads; oscillating/bounce tail streams fit
 * base $6D6 in the 42-tile $DAC0 load. These conditional resource domains
 * do not establish constructors for 43 private streams. Private timing
 * wrappers may contain public frames; direct frame use does not prove live
 * use of the wrapper. See the W19 shared-cast acceptance in object-system.md.
 */

    .section .rom.packed_sprite_mapping_bank_a,"a",@progbits
    .include "../../gnu/sprite_formats.inc"

    .global PackedSpriteFrame_TargetingLaunchSupport_01
    .global PackedSpriteFrame_PackedBankA_079
    .global PackedSpriteFrame_PackedBankA_009
    .global PackedSpriteFrame_PackedBankA_075
    .global PackedSpriteFrame_PackedBankA_077
    .global PackedSpriteFrame_PackedBankA_054
    .global PackedSpriteFrame_PackedBankA_010
    .global PackedSpriteFrame_PackedBankA_011
    .global PackedSpriteFrame_PackedBankA_012
    .global PackedSpriteFrame_TargetingLaunchSupport_02
    .global PackedSpriteFrame_TargetingLaunchSupport_03
    .global PackedSpriteFrame_TargetingLaunchSupport_04
    .global PackedSpriteFrame_TargetingLaunchSupport_05
    .global PackedSpriteFrame_TargetingLaunchSupport_06
    .global PackedSpriteFrame_TargetingLaunchSupport_07
    .global PackedSpriteFrame_TargetingLaunchSupport_08
    .global PackedSpriteFrame_TargetingLaunchSupport_09
    .global PackedSpriteFrame_TargetingLaunchSupport_10
    .global PackedSpriteFrame_TargetingLaunchSupport_11
    .global PackedSpriteFrame_TargetingLaunchSupport_12
    .global PackedSpriteFrame_TargetingLaunchSupport_13
    .global PackedSpriteFrame_TargetingLaunchSupport_14
    .global PackedSpriteFrame_TargetingLaunchSupport_15
    .global PackedSpriteFrame_TargetingLaunchSupport_16
    .global PackedSpriteFrame_TargetingLaunchSupport_17
    .global PackedSpriteFrame_TargetingLaunchSupport_18
    .global PackedSpriteFrame_TargetingLaunchSupport_19
    .global PackedSpriteFrame_TargetingLaunchSupport_20
    .global PackedSpriteFrame_TargetingLaunchSupport_21
    .global PackedSpriteFrame_TargetingLaunchSupport_22
    .global PackedSpriteFrame_TargetingLaunchSupport_23
    .global PackedSpriteFrame_TargetingLaunchSupport_24
    .global PackedSpriteFrame_TargetingLaunchSupport_25
    .global PackedSpriteFrame_TargetingLaunchSupport_26
    .global PackedSpriteFrame_TargetingLaunchSupport_27
    .global PackedSpriteFrame_TargetingLaunchSupport_28

    .global PackedSpriteAnimation_PackedBankA_44
    .global PackedSpriteAnimation_PackedBankA_45
    .global PackedSpriteAnimation_MeleeGrabEnemyController_01
    .global PackedSpriteAnimation_MeleeGrabEnemyController_02
    .global PackedSpriteAnimation_PackedBankA_46
    .global PackedSpriteAnimation_PackedBankA_47
    .global PackedSpriteFrame_MeleeGrabEnemyController_02
    .global PackedSpriteFrame_PackedBankA_132
    .global PackedSpriteFrame_PackedBankA_135
    .global PackedSpriteFrame_PackedBankA_133
    .global PackedSpriteAnimation_PackedBankA_48
    .global PackedSpriteAnimation_PackedBankA_49
    .global PackedSpriteAnimation_PackedBankA_50
    .global PackedSpriteFrame_MeleeGrabEnemyController_03
    .global PackedSpriteAnimation_MeleeGrabEnemyController_03
    .global PackedSpriteFrame_PackedBankA_134
    .global PackedSpriteAnimation_MeleeGrabEnemyController_04
    .global PackedSpriteAnimation_PackedBankA_51
    .global PackedSpriteAnimation_MeleeGrabEnemyController_05
    .global PackedSpriteAnimation_PackedBankA_52
    .global PackedSpriteAnimation_AncientRuinsHouseAssaultSoldier_01
    .global PackedSpriteAnimation_MeleeGrabEnemyController_06
    .global PackedSpriteAnimation_PackedBankA_53
    .global PackedSpriteFrame_LinkedCarrierChaseSpinFamily_01
    .global PackedSpriteAnimation_MeleeGrabEnemyController_07
    .global PackedSpriteAnimation_PackedBankA_54
    .global PackedSpriteAnimation_AncientRuinsWaveHazards_01
    .global PackedSpriteAnimation_PackedBankA_55
    .global PackedSpriteAnimation_MeleeGrabEnemyController_08
    .global PackedSpriteAnimation_PackedBankA_56
    .global PackedSpriteAnimation_PackedBankA_57
    .global PackedSpriteAnimation_PackedBankA_58
    .global PackedSpriteAnimation_PackedBankA_59
    .global PackedSpriteAnimation_PackedBankA_60
    .global PackedSpriteAnimation_PackedBankA_61
    .global PackedSpriteAnimation_MeleeGrabEnemyController_09
    .global PackedSpriteAnimation_PackedBankA_63
    .global PackedSpriteAnimation_AncientRuinsHouseAssaultSoldier_02
    .global PackedSpriteAnimation_TargetingLaunchSupport_01
    .global PackedSpriteAnimation_TargetingLaunchSupport_02
    .global PackedSpriteAnimation_PackedBankA_62
    .global PackedSpriteFrame_PackedBankA_136
    .global PackedSpriteFrame_MeleeGrabEnemyController_04
    .global PackedSpriteAnimation_PackedBankA_64
    .global PackedSpriteAnimation_PackedBankA_65
    .global PackedSpriteFrame_MeleeGrabEnemyController_01
    .global PackedSpriteAnimation_MeleeGrabEnemyController_10
    .global PackedSpriteAnimation_PackedBankA_66
    .global PackedSpriteAnimation_PackedBankA_67
    .global PackedSpriteAnimation_AttractAndStorySceneObjects_01
    .global PackedSpriteAnimation_PackedBankA_68
    .global PackedSpriteFrame_MeleeGrabEnemyController_05
    .global PackedSpriteFrame_PackedBankA_137
    .global PackedSpriteAnimation_PackedBankA_69
    .global PackedSpriteAnimation_AttractAndStoryStates_02
    .global PackedSpriteAnimation_AttractAndStoryStates_01
    .global PackedSpriteAnimation_OscillatingSpawnAndBounceEffects_02
    .global PackedSpriteAnimation_OscillatingSpawnAndBounceEffects_03
    .global PackedSpriteAnimation_OscillatingSpawnAndBounceEffects_04
    .global PackedSpriteAnimation_OscillatingSpawnAndBounceEffects_01
    .global PackedSpriteFrame_UndergroundMineEncounterScheduler_04
    .global PackedSpriteFrame_UndergroundMineEncounterScheduler_05
    .global PackedSpriteFrame_UndergroundMineEncounterScheduler_03
    .global PackedSpriteFrame_UndergroundMineEncounterScheduler_01
    .global PackedSpriteFrame_UndergroundMineEncounterScheduler_02
    .global PackedSpriteAnimation_UndergroundMineEncounterScheduler_01

PackedSpriteAnimation_PackedBankA_44:
    SpriteWordFrame PackedSpriteFrame_PackedBankA_001,0x000D
PackedSpriteTiming_PackedBankA_001:
    SpriteWordFrame PackedSpriteFrame_PackedBankA_002,0x000C
PackedSpriteTiming_PackedBankA_002:
    SpriteWordFrame PackedSpriteFrame_PackedBankA_003,0x000D
PackedSpriteTiming_PackedBankA_003:
    SpriteWordFrame PackedSpriteFrame_PackedBankA_004,0x000C
PackedSpriteTiming_PackedBankA_004:
    SpriteWordLoop PackedSpriteAnimation_PackedBankA_44
PackedSpriteFrame_PackedBankA_001:
    PackedSpritePiece 0x6886,0x0500,-13,-13
    PackedSpritePiece 0x6936,0x0A00,-22,-8
    PackedSpritePiece 0x686A,0x0D00,-1,-13
    PackedSpritePiece 0xE912,0x0500,-13,3
PackedSpriteFrame_PackedBankA_002:
    PackedSpritePiece 0x6886,0x0500,-17,-12
    PackedSpritePiece 0x6936,0x0A00,-26,-8
    PackedSpritePiece 0x6872,0x0600,-9,-9
    PackedSpritePiece 0xE912,0x0500,-17,2
PackedSpriteFrame_PackedBankA_003:
    PackedSpritePiece 0x6886,0x0500,-14,-11
    PackedSpritePiece 0x6936,0x0A00,-23,-8
    PackedSpritePiece 0x6878,0x0D00,-1,-15
    PackedSpritePiece 0xE912,0x0500,-14,1
PackedSpriteFrame_PackedBankA_004:
    PackedSpritePiece 0x6886,0x0500,-17,-12
    PackedSpritePiece 0x6936,0x0A00,-26,-8
    PackedSpritePiece 0x6880,0x0600,-9,-8
    PackedSpritePiece 0xE912,0x0500,-17,2

PackedSpriteAnimation_PackedBankA_45:
    SpriteWordFrame PackedSpriteFrame_PackedBankA_005,0x000B
PackedSpriteTiming_PackedBankA_005:
    SpriteWordFrame PackedSpriteFrame_PackedBankA_006,0x000A
PackedSpriteTiming_PackedBankA_006:
    SpriteWordFrame PackedSpriteFrame_PackedBankA_007,0x000B
PackedSpriteTiming_PackedBankA_007:
    SpriteWordFrame PackedSpriteFrame_PackedBankA_008,0x000A
PackedSpriteTiming_PackedBankA_008:
    SpriteWordLoop PackedSpriteAnimation_PackedBankA_45
PackedSpriteFrame_PackedBankA_005:
    PackedSpritePiece 0x689C,0x0900,-19,-16
    PackedSpritePiece 0x6948,0x0900,-14,-5
    PackedSpritePiece 0x686A,0x0D00,-1,-15
    PackedSpritePiece 0xE904,0x0500,-16,12
PackedSpriteFrame_PackedBankA_006:
    PackedSpritePiece 0x6886,0x0500,-15,-8
    PackedSpritePiece 0x6948,0x0900,-17,-4
    PackedSpritePiece 0x6872,0x0600,-9,-9
    PackedSpritePiece 0xE90C,0x0500,-14,7
PackedSpriteFrame_PackedBankA_007:
    PackedSpritePiece 0x688A,0x0900,-12,3
    PackedSpritePiece 0x6948,0x0900,-14,-4
    PackedSpritePiece 0x6878,0x0D00,-1,-16
    PackedSpritePiece 0xE91E,0x0400,-13,-12
PackedSpriteFrame_PackedBankA_008:
    PackedSpritePiece 0x6886,0x0500,-15,-6
    PackedSpritePiece 0x6948,0x0900,-17,-3
    PackedSpritePiece 0x6880,0x0600,-9,-8
    PackedSpritePiece 0xE90C,0x0500,-12,4

PackedSpriteAnimation_MeleeGrabEnemyController_01:
    SpriteWordFrame PackedSpriteFrame_PackedBankA_009,0x0008
PackedSpriteTiming_PackedBankA_009:
    SpriteWordFrame PackedSpriteFrame_PackedBankA_010,0x0007
PackedSpriteTiming_PackedBankA_010:
    SpriteWordFrame PackedSpriteFrame_PackedBankA_011,0x0008
PackedSpriteTiming_PackedBankA_011:
    SpriteWordFrame PackedSpriteFrame_PackedBankA_012,0x0007
PackedSpriteTiming_PackedBankA_012:
    SpriteWordLoop PackedSpriteAnimation_MeleeGrabEnemyController_01
PackedSpriteFrame_PackedBankA_009:
    PackedSpritePiece 0x6890,0x0500,-18,-26
    PackedSpritePiece 0x694E,0x0A00,-20,-17
    PackedSpritePiece 0x686A,0x0D00,0,-15
    PackedSpritePiece 0xE908,0x0500,-21,-13
PackedSpriteFrame_PackedBankA_010:
    PackedSpritePiece 0x6890,0x0500,-22,-24
    PackedSpritePiece 0x694E,0x0A00,-24,-16
    PackedSpritePiece 0x6872,0x0600,-9,-9
    PackedSpritePiece 0xE908,0x0500,-26,-13
PackedSpriteFrame_PackedBankA_011:
    PackedSpritePiece 0x6890,0x0500,-18,-23
    PackedSpritePiece 0x694E,0x0A00,-21,-16
    PackedSpritePiece 0x6878,0x0D00,-1,-16
    PackedSpritePiece 0xE908,0x0500,-24,-14
PackedSpriteFrame_PackedBankA_012:
    PackedSpritePiece 0x6890,0x0500,-22,-24
    PackedSpritePiece 0x694E,0x0A00,-24,-16
    PackedSpritePiece 0x6880,0x0600,-9,-8
    PackedSpritePiece 0xE908,0x0500,-27,-12

PackedSpriteAnimation_MeleeGrabEnemyController_02:
    SpriteWordFrame PackedSpriteFrame_PackedBankA_013,0x0008
PackedSpriteTiming_PackedBankA_013:
    SpriteWordFrame PackedSpriteFrame_PackedBankA_014,0x00FF
PackedSpriteTiming_PackedBankA_014:
    SpriteWordLoop PackedSpriteAnimation_MeleeGrabEnemyController_02
PackedSpriteFrame_PackedBankA_013:
    PackedSpritePiece 0x68BC,0x0500,-21,-16
    PackedSpritePiece 0x6936,0x0A00,-27,-7
    PackedSpritePiece 0x6815,0x0600,-4,-7
    PackedSpritePiece 0xE90C,0x0500,-18,6
PackedSpriteFrame_PackedBankA_014:
    PackedSpritePiece 0x68B8,0x0500,-21,-14
    PackedSpritePiece 0x6936,0x0A00,-23,-6
    PackedSpritePiece 0x6806,0x0A00,-4,-9
    PackedSpritePiece 0xE90C,0x0500,-19,9

PackedSpriteAnimation_PackedBankA_46:
    SpriteWordFrame PackedSpriteFrame_PackedBankA_015,0x0008
PackedSpriteTiming_PackedBankA_015:
    SpriteWordFrame PackedSpriteFrame_PackedBankA_016,0x00E4
PackedSpriteTiming_PackedBankA_016:
    SpriteWordLoop PackedSpriteAnimation_PackedBankA_46
PackedSpriteFrame_PackedBankA_015:
    PackedSpritePiece 0x68B8,0x0500,-21,-13
    PackedSpritePiece 0x6835,0x0900,-3,-9
    PackedSpritePiece 0x6948,0x0900,-15,-6
    PackedSpritePiece 0xE90C,0x0500,-17,9
PackedSpriteFrame_PackedBankA_016:
    PackedSpritePiece 0x68A2,0x0900,-27,-24
    PackedSpritePiece 0x693F,0x0A00,-28,-9
    PackedSpritePiece 0x6829,0x0600,-4,-6
    PackedSpritePiece 0xE920,0x0800,-19,6

PackedSpriteAnimation_PackedBankA_47:
    SpriteWordFrame PackedSpriteFrame_MeleeGrabEnemyController_02,0x0003
PackedSpriteTiming_PackedBankA_017:
    SpriteWordFrame PackedSpriteFrame_PackedBankA_132,0x0003
PackedSpriteTiming_PackedBankA_018:
    SpriteWordFrame PackedSpriteFrame_PackedBankA_133,0x0003
PackedSpriteTiming_PackedBankA_019:
    SpriteWordLoop PackedSpriteAnimation_PackedBankA_47
PackedSpriteFrame_MeleeGrabEnemyController_02:
    PackedSpritePiece 0x68B4,0x0500,-11,-8
    PackedSpritePiece 0x6835,0x0900,-6,-13
    PackedSpritePiece 0x6969,0x0900,-17,-7
    PackedSpritePiece 0xE90C,0x0500,-12,4
PackedSpriteFrame_PackedBankA_132:
    PackedSpritePiece 0x68DC,0x0600,-5,-12
    PackedSpritePiece 0x716F,0x0A00,-6,-12
    PackedSpritePiece 0x6844,0x0900,-18,-16
    PackedSpritePiece 0xE912,0x0500,-4,1
PackedSpriteFrame_PackedBankA_133:
    PackedSpritePiece 0x6890,0x0500,-11,-18
    PackedSpritePiece 0x682F,0x0600,-15,-1
    PackedSpritePiece 0x694E,0x0A00,-15,-11
    PackedSpritePiece 0xE908,0x0500,-13,-6

PackedSpriteAnimation_PackedBankA_48:
    SpriteWordFrame PackedSpriteFrame_UndergroundMineEncounterScheduler_01,0x0014
PackedSpriteTiming_PackedBankA_020:
    SpriteWordFrame PackedSpriteFrame_PackedBankA_017,0x000F
PackedSpriteTiming_PackedBankA_021:
    SpriteWordLoop PackedSpriteAnimation_PackedBankA_48
PackedSpriteFrame_UndergroundMineEncounterScheduler_01:
    PackedSpritePiece 0x68DC,0x0600,-17,-14
    PackedSpritePiece 0x6936,0x0A00,-24,-6
    PackedSpritePiece 0x680F,0x0900,-1,-10
    PackedSpritePiece 0xE912,0x0500,-15,6
PackedSpriteFrame_PackedBankA_017:
    PackedSpritePiece 0x68DC,0x0600,-15,-13
    PackedSpritePiece 0x6936,0x0A00,-23,-6
    PackedSpritePiece 0x680F,0x0900,-1,-10
    PackedSpritePiece 0xE912,0x0500,-13,7

PackedSpriteAnimation_PackedBankA_49:
    SpriteWordFrame PackedSpriteFrame_PackedBankA_018,0x0012
PackedSpriteTiming_PackedBankA_022:
    SpriteWordFrame PackedSpriteFrame_PackedBankA_019,0x0008
PackedSpriteTiming_PackedBankA_023:
    SpriteWordFrame PackedSpriteFrame_PackedBankA_020,0x0012
PackedSpriteTiming_PackedBankA_024:
    SpriteWordFrame PackedSpriteFrame_PackedBankA_021,0x0008
PackedSpriteTiming_PackedBankA_025:
    SpriteWordLoop PackedSpriteAnimation_PackedBankA_49
PackedSpriteFrame_PackedBankA_018:
    PackedSpritePiece 0x692D,0x0A00,-14,-12
    PackedSpritePiece 0x68AE,0x0600,-22,-1
    PackedSpritePiece 0x6815,0x0600,9,-9
    PackedSpritePiece 0xE916,0x0400,0,-25
PackedSpriteFrame_PackedBankA_019:
    PackedSpritePiece 0x688A,0x0900,-5,-7
    PackedSpritePiece 0x6936,0x0A00,-13,-11
    PackedSpritePiece 0x6806,0x0A00,6,-13
    PackedSpritePiece 0xE8FE,0x0600,-22,-1
PackedSpriteFrame_PackedBankA_020:
    PackedSpritePiece 0x68AE,0x0600,-22,-1
    PackedSpritePiece 0x683B,0x0A00,5,-13
    PackedSpritePiece 0x6957,0x0A00,-15,-8
    PackedSpritePiece 0xE91E,0x0400,-5,-17
PackedSpriteFrame_PackedBankA_021:
    PackedSpritePiece 0x68A8,0x0600,-20,-3
    PackedSpritePiece 0x6936,0x0A00,-14,-7
    PackedSpritePiece 0x6806,0x0A00,5,-9
    PackedSpritePiece 0xE90C,0x0500,-9,8

PackedSpriteAnimation_PackedBankA_01:
    SpriteWordFrame PackedSpriteFrame_PackedBankA_022,0x000D
PackedSpriteTiming_PackedBankA_026:
    SpriteWordFrame PackedSpriteFrame_PackedBankA_023,0x0007
PackedSpriteTiming_PackedBankA_027:
    SpriteWordFrame PackedSpriteFrame_PackedBankA_024,0x000D
PackedSpriteTiming_PackedBankA_028:
    SpriteWordFrame PackedSpriteFrame_PackedBankA_025,0x0007
PackedSpriteTiming_PackedBankA_029:
    SpriteWordLoop PackedSpriteAnimation_PackedBankA_01
PackedSpriteFrame_PackedBankA_022:
    PackedSpritePiece 0x68A8,0x0600,-20,-12
    PackedSpritePiece 0x6936,0x0A00,-13,-9
    PackedSpritePiece 0x6829,0x0600,11,-8
    PackedSpritePiece 0xE8FE,0x0600,-22,5
PackedSpriteFrame_PackedBankA_023:
    PackedSpritePiece 0x68A8,0x0600,-20,-11
    PackedSpritePiece 0x6936,0x0A00,-12,-10
    PackedSpritePiece 0x6806,0x0A00,7,-12
    PackedSpritePiece 0xE8FE,0x0600,-22,4
PackedSpriteFrame_PackedBankA_024:
    PackedSpritePiece 0x68A8,0x0600,-20,-9
    PackedSpritePiece 0x6936,0x0A00,-11,-11
    PackedSpritePiece 0x6815,0x0600,12,-11
    PackedSpritePiece 0xE8FE,0x0600,-22,2
PackedSpriteFrame_PackedBankA_025:
    PackedSpritePiece 0x68A8,0x0600,-20,-11
    PackedSpritePiece 0x6936,0x0A00,-12,-10
    PackedSpritePiece 0x6806,0x0A00,7,-12
    PackedSpritePiece 0xE8FE,0x0600,-22,4

PackedSpriteAnimation_PackedBankA_50:
    SpriteWordFrame PackedSpriteFrame_MeleeGrabEnemyController_03,0x0008
PackedSpriteTiming_PackedBankA_030:
    SpriteWordLoop PackedSpriteAnimation_PackedBankA_50
PackedSpriteFrame_MeleeGrabEnemyController_03:
    PackedSpritePiece 0x68A8,0x0600,-20,-11
    PackedSpritePiece 0x6936,0x0A00,-12,-10
    PackedSpritePiece 0x6806,0x0A00,7,-12
    PackedSpritePiece 0xE8FE,0x0600,-22,4

PackedSpriteAnimation_MeleeGrabEnemyController_03:
    SpriteWordFrame PackedSpriteFrame_PackedBankA_026,0x0004
PackedSpriteTiming_PackedBankA_031:
    SpriteWordFrame PackedSpriteFrame_PackedBankA_027,0x0005
PackedSpriteTiming_PackedBankA_032:
    SpriteWordFrame PackedSpriteFrame_PackedBankA_134,0x0006
PackedSpriteTiming_PackedBankA_033:
    SpriteWordFrame PackedSpriteFrame_UndergroundMineEncounterScheduler_02,0x00FF
PackedSpriteTiming_PackedBankA_034:
    SpriteWordLoop PackedSpriteAnimation_MeleeGrabEnemyController_03
PackedSpriteFrame_PackedBankA_026:
    PackedSpritePiece 0x68A2,0x0900,-19,-14
    PackedSpritePiece 0x6948,0x0900,-14,-2
    PackedSpritePiece 0x680F,0x0900,-1,-10
    PackedSpritePiece 0xE920,0x0800,-12,14
PackedSpriteFrame_PackedBankA_027:
    PackedSpritePiece 0x68B8,0x0500,-18,-8
    PackedSpritePiece 0x6835,0x0900,-1,-7
    PackedSpritePiece 0x6948,0x0900,-13,-2
    PackedSpritePiece 0xE90C,0x0500,-15,10
PackedSpriteFrame_PackedBankA_134:
    PackedSpritePiece 0x68B4,0x0500,-1,0
    PackedSpritePiece 0x6948,0x0900,-7,-2
    PackedSpritePiece 0x6823,0x0900,-1,-12
    PackedSpritePiece 0xE90C,0x0500,-2,11
PackedSpriteFrame_UndergroundMineEncounterScheduler_02:
    PackedSpritePiece 0x6894,0x0500,-1,8
    PackedSpritePiece 0x6948,0x0900,-1,0
    PackedSpritePiece 0x684A,0x0900,-1,-17
    PackedSpritePiece 0xE90C,0x0500,-2,16

PackedSpriteAnimation_MeleeGrabEnemyController_04:
    SpriteWordFrame PackedSpriteFrame_PackedBankA_028,0x0008
PackedSpriteTiming_PackedBankA_035:
    SpriteWordLoop PackedSpriteAnimation_MeleeGrabEnemyController_04
PackedSpriteFrame_PackedBankA_028:
    PackedSpritePiece 0x68B8,0x0500,-21,-24
    PackedSpritePiece 0x6936,0x0A00,-24,-16
    PackedSpritePiece 0x601B,0x0D00,-1,-19
    PackedSpritePiece 0xE923,0x0500,-13,-2

PackedSpriteAnimation_PackedBankA_51:
    SpriteWordFrame PackedSpriteFrame_PackedBankA_029,0x0011
PackedSpriteTiming_PackedBankA_036:
    SpriteWordFrame PackedSpriteFrame_PackedBankA_030,0x0007
PackedSpriteTiming_PackedBankA_037:
    SpriteWordFrame PackedSpriteFrame_PackedBankA_031,0x0004
PackedSpriteTiming_PackedBankA_038:
    SpriteWordFrame PackedSpriteFrame_PackedBankA_032,0x00FF
PackedSpriteTiming_PackedBankA_039:
    SpriteWordLoop PackedSpriteAnimation_PackedBankA_51
PackedSpriteFrame_PackedBankA_029:
    PackedSpritePiece 0x68AE,0x0600,-33,-7
    PackedSpritePiece 0x6856,0x0C00,-9,-5
    PackedSpritePiece 0x685A,0x0500,-1,-13
    PackedSpritePiece 0x694E,0x0A00,-27,-14
    PackedSpritePiece 0xE10C,0x0500,-13,-22
PackedSpriteFrame_PackedBankA_030:
    PackedSpritePiece 0x6898,0x0500,-21,5
    PackedSpritePiece 0x683B,0x0A00,-9,-11
    PackedSpritePiece 0x6936,0x0A00,-28,-4
    PackedSpritePiece 0xE916,0x0400,-17,-17
PackedSpriteFrame_PackedBankA_031:
    PackedSpritePiece 0x6894,0x0500,-19,-5
    PackedSpritePiece 0x6936,0x0A00,-25,-8
    PackedSpritePiece 0x6872,0x0600,-9,-8
    PackedSpritePiece 0xE908,0x0500,-29,-5
PackedSpriteFrame_PackedBankA_032:
    PackedSpritePiece 0x689C,0x0900,-21,-4
    PackedSpritePiece 0x6948,0x0900,-14,5
    PackedSpritePiece 0x681B,0x0D00,-1,-11
    PackedSpritePiece 0xE923,0x0500,-5,19

PackedSpriteAnimation_MeleeGrabEnemyController_05:
    SpriteWordFrame PackedSpriteFrame_PackedBankA_033,0x0009
PackedSpriteTiming_PackedBankA_040:
    SpriteWordFrame PackedSpriteFrame_PackedBankA_034,0x000A
PackedSpriteTiming_PackedBankA_041:
    SpriteWordFrame PackedSpriteFrame_PackedBankA_035,0x000B
PackedSpriteTiming_PackedBankA_042:
    SpriteWordFrame PackedSpriteFrame_PackedBankA_036,0x00FF
PackedSpriteTiming_PackedBankA_043:
    SpriteWordLoop PackedSpriteAnimation_MeleeGrabEnemyController_05
PackedSpriteFrame_PackedBankA_033:
    PackedSpritePiece 0x68D0,0x0900,-10,-30
    PackedSpritePiece 0x6148,0x0900,-14,-28
    PackedSpritePiece 0x601B,0x0D00,-1,-20
    PackedSpritePiece 0xE10C,0x0500,-7,-35
PackedSpriteFrame_PackedBankA_034:
    PackedSpritePiece 0x68C0,0x0900,-24,-17
    PackedSpritePiece 0x600F,0x0900,-1,-13
    PackedSpritePiece 0x6157,0x0A00,-25,-16
    PackedSpritePiece 0xE10C,0x0500,-18,-20
PackedSpriteFrame_PackedBankA_035:
    PackedSpritePiece 0x6890,0x0500,-18,-21
    PackedSpritePiece 0x6800,0x0900,-1,-10
    PackedSpritePiece 0x694E,0x0A00,-22,-14
    PackedSpritePiece 0xE908,0x0500,-25,-16
PackedSpriteFrame_PackedBankA_036:
    PackedSpritePiece 0x68B4,0x0500,-6,11
    PackedSpritePiece 0x6948,0x0900,-12,6
    PackedSpritePiece 0x681B,0x0D00,-1,-11
    PackedSpritePiece 0xE90C,0x0500,-9,23

PackedSpriteAnimation_PackedBankA_02:
    SpriteWordFrame PackedSpriteFrame_PackedBankA_037,0x000C
PackedSpriteTiming_PackedBankA_044:
    SpriteWordFrame PackedSpriteFrame_PackedBankA_038,0x0007
PackedSpriteTiming_PackedBankA_045:
    SpriteWordFrame PackedSpriteFrame_PackedBankA_039,0x00FF
PackedSpriteTiming_PackedBankA_046:
    SpriteWordLoop PackedSpriteAnimation_PackedBankA_02
PackedSpriteFrame_PackedBankA_037:
    PackedSpritePiece 0x68DC,0x0600,-15,-14
    PackedSpritePiece 0x6936,0x0A00,-24,-6
    PackedSpritePiece 0x680F,0x0900,-1,-10
    PackedSpritePiece 0xE90C,0x0500,-16,8
PackedSpriteFrame_PackedBankA_038:
    PackedSpritePiece 0x68BC,0x0500,-13,-8
    PackedSpritePiece 0x6948,0x0900,-14,-2
    PackedSpritePiece 0x680F,0x0900,-1,-10
    PackedSpritePiece 0xE90C,0x0500,-12,15
PackedSpriteFrame_PackedBankA_039:
    PackedSpritePiece 0x68B8,0x0500,-18,2
    PackedSpritePiece 0x6948,0x0900,-14,7
    PackedSpritePiece 0x681B,0x0D00,-1,-10
    PackedSpritePiece 0xE8FE,0x0600,-30,23

PackedSpriteAnimation_PackedBankA_52:
    SpriteWordFrame PackedSpriteFrame_LinkedCarrierChaseSpinFamily_01,0x0015
PackedSpriteTiming_PackedBankA_047:
    SpriteWordFrame PackedSpriteFrame_PackedBankA_040,0x000E
PackedSpriteTiming_PackedBankA_048:
    SpriteWordLoop PackedSpriteAnimation_PackedBankA_52
PackedSpriteFrame_LinkedCarrierChaseSpinFamily_01:
    PackedSpritePiece 0x68DC,0x0600,-7,-10
    PackedSpritePiece 0x6948,0x0900,-9,-4
    PackedSpritePiece 0x6823,0x0900,-1,-11
    PackedSpritePiece 0xE912,0x0500,-1,7
PackedSpriteFrame_PackedBankA_040:
    PackedSpritePiece 0x68BC,0x0500,-6,-10
    PackedSpritePiece 0x6948,0x0900,-8,-3
    PackedSpritePiece 0x6823,0x0900,-1,-11
    PackedSpritePiece 0xE918,0x0100,-2,12

PackedSpriteAnimation_PackedBankA_03:
    SpriteWordFrame PackedSpriteFrame_PackedBankA_041,0x0009
PackedSpriteTiming_PackedBankA_049:
    SpriteWordLoop PackedSpriteAnimation_PackedBankA_03
PackedSpriteFrame_PackedBankA_041:
    PackedSpritePiece 0x68EC,0x0900,-4,1
    PackedSpritePiece 0x6928,0x0000,4,19
    PackedSpritePiece 0x6948,0x0900,-8,-3
    PackedSpritePiece 0x6823,0x0900,-1,-11
    PackedSpritePiece 0xE912,0x0500,-1,9

PackedSpriteAnimation_PackedBankA_04:
    SpriteWordFrame PackedSpriteFrame_TargetingLaunchSupport_01,0x0008
PackedSpriteTiming_PackedBankA_050:
    SpriteWordLoop PackedSpriteAnimation_PackedBankA_04
PackedSpriteFrame_TargetingLaunchSupport_01:
    PackedSpritePiece 0x68E2,0x0500,-19,-10
    PackedSpritePiece 0x6927,0x0000,-24,-2
    PackedSpritePiece 0x692D,0x0A00,-24,-11
    PackedSpritePiece 0x680F,0x0900,-1,-9
    PackedSpritePiece 0xE90C,0x0500,-20,2

PackedSpriteAnimation_PackedBankA_05:
    SpriteWordFrame PackedSpriteFrame_TargetingLaunchSupport_02,0x0008
PackedSpriteTiming_PackedBankA_051:
    SpriteWordLoop PackedSpriteAnimation_PackedBankA_05
PackedSpriteFrame_TargetingLaunchSupport_02:
    PackedSpritePiece 0x68E6,0x0900,-20,-6
    PackedSpritePiece 0x692B,0x0100,-20,8
    PackedSpritePiece 0x6957,0x0A00,-24,-8
    PackedSpritePiece 0x680F,0x0900,-1,-9
    PackedSpritePiece 0xE90C,0x0500,-15,6

PackedSpriteAnimation_AncientRuinsHouseAssaultSoldier_01:
    SpriteWordFrame PackedSpriteFrame_TargetingLaunchSupport_03,0x0008
PackedSpriteTiming_PackedBankA_052:
    SpriteWordLoop PackedSpriteAnimation_AncientRuinsHouseAssaultSoldier_01
PackedSpriteFrame_TargetingLaunchSupport_03:
    PackedSpritePiece 0x68EC,0x0900,-15,-3
    PackedSpritePiece 0x6936,0x0A00,-24,-7
    PackedSpritePiece 0x6928,0x0000,-7,15
    PackedSpritePiece 0x680F,0x0900,-1,-9
    PackedSpritePiece 0xE90C,0x0500,-16,7

PackedSpriteAnimation_PackedBankA_06:
    SpriteWordFrame PackedSpriteFrame_TargetingLaunchSupport_04,0x0008
PackedSpriteTiming_PackedBankA_053:
    SpriteWordLoop PackedSpriteAnimation_PackedBankA_06
PackedSpriteFrame_TargetingLaunchSupport_04:
    PackedSpritePiece 0x68F2,0x0900,-13,-8
    PackedSpritePiece 0x6929,0x0400,-1,3
    PackedSpritePiece 0x6936,0x0A00,-23,-8
    PackedSpritePiece 0x680F,0x0900,-1,-9
    PackedSpritePiece 0xE90C,0x0500,-18,6

PackedSpriteAnimation_PackedBankA_07:
    SpriteWordFrame PackedSpriteFrame_TargetingLaunchSupport_05,0x0008
PackedSpriteTiming_PackedBankA_054:
    SpriteWordLoop PackedSpriteAnimation_PackedBankA_07
PackedSpriteFrame_TargetingLaunchSupport_05:
    PackedSpritePiece 0x68F8,0x0600,-16,-8
    PackedSpritePiece 0x7127,0x0000,4,-3
    PackedSpritePiece 0x693F,0x0A00,-23,-8
    PackedSpritePiece 0x680F,0x0900,-1,-9
    PackedSpritePiece 0xE923,0x0500,-13,8

PackedSpriteAnimation_MeleeGrabEnemyController_06:
    SpriteWordFrame PackedSpriteFrame_PackedBankA_042,0x0010
PackedSpriteTiming_PackedBankA_055:
    SpriteWordFrame PackedSpriteFrame_PackedBankA_043,0x0006
PackedSpriteTiming_PackedBankA_056:
    SpriteWordFrame PackedSpriteFrame_PackedBankA_044,0x0004
PackedSpriteTiming_PackedBankA_057:
    SpriteWordFrame PackedSpriteFrame_PackedBankA_045,0x00FF
PackedSpriteTiming_PackedBankA_058:
    SpriteWordLoop PackedSpriteAnimation_MeleeGrabEnemyController_06
PackedSpriteFrame_PackedBankA_042:
    PackedSpritePiece 0x68D0,0x0900,-14,-6
    PackedSpritePiece 0x68D6,0x0600,-19,-16
    PackedSpritePiece 0x6960,0x0A00,-24,-9
    PackedSpritePiece 0x6800,0x0900,-1,-10
    PackedSpritePiece 0xF12B,0x0100,-7,-12
PackedSpriteFrame_PackedBankA_043:
    PackedSpritePiece 0x68DC,0x0600,-18,-18
    PackedSpritePiece 0x7127,0x0000,-4,-13
    PackedSpritePiece 0x693F,0x0A00,-25,-9
    PackedSpritePiece 0x6800,0x0900,-1,-10
    PackedSpritePiece 0xE923,0x0500,-13,6
PackedSpriteFrame_PackedBankA_044:
    PackedSpritePiece 0x6886,0x0500,-16,-13
    PackedSpritePiece 0x6929,0x0400,-4,-12
    PackedSpritePiece 0x693F,0x0A00,-25,-8
    PackedSpritePiece 0x6800,0x0900,-1,-10
    PackedSpritePiece 0xE918,0x0100,-14,6
PackedSpriteFrame_PackedBankA_045:
    PackedSpritePiece 0x6886,0x0500,-13,-11
    PackedSpritePiece 0x6928,0x0000,-3,-3
    PackedSpritePiece 0x6936,0x0A00,-23,-8
    PackedSpritePiece 0x6800,0x0900,-1,-10
    PackedSpritePiece 0xE910,0x0100,-15,6

PackedSpriteAnimation_PackedBankA_53:
    SpriteWordFrame PackedSpriteFrame_PackedBankA_135,0x0015
PackedSpriteTiming_PackedBankA_059:
    SpriteWordFrame PackedSpriteFrame_PackedBankA_046,0x000E
PackedSpriteTiming_PackedBankA_060:
    SpriteWordLoop PackedSpriteAnimation_PackedBankA_53
PackedSpriteFrame_PackedBankA_135:
    PackedSpritePiece 0x68DC,0x0600,-13,-16
    PackedSpritePiece 0x6829,0x0600,0,-7
    PackedSpritePiece 0x6936,0x0A00,-21,-9
    PackedSpritePiece 0xE912,0x0500,-11,3
PackedSpriteFrame_PackedBankA_046:
    PackedSpritePiece 0x68DC,0x0600,-12,-15
    PackedSpritePiece 0x6829,0x0600,0,-7
    PackedSpritePiece 0x6936,0x0A00,-20,-9
    PackedSpritePiece 0xE912,0x0500,-10,4

PackedSpriteAnimation_MeleeGrabEnemyController_07:
    SpriteWordFrame PackedSpriteFrame_PackedBankA_047,0x0015
PackedSpriteTiming_PackedBankA_061:
    SpriteWordFrame PackedSpriteFrame_PackedBankA_048,0x000E
PackedSpriteTiming_PackedBankA_062:
    SpriteWordLoop PackedSpriteAnimation_MeleeGrabEnemyController_07
PackedSpriteFrame_PackedBankA_047:
    PackedSpritePiece 0x68DC,0x0600,-13,-16
    PackedSpritePiece 0x6029,0x0600,1,-8
    PackedSpritePiece 0x6936,0x0A00,-21,-9
    PackedSpritePiece 0xE912,0x0500,-11,3
PackedSpriteFrame_PackedBankA_048:
    PackedSpritePiece 0x68DC,0x0600,-12,-15
    PackedSpritePiece 0x6029,0x0600,1,-8
    PackedSpritePiece 0x6936,0x0A00,-20,-9
    PackedSpritePiece 0xE912,0x0500,-10,4

PackedSpriteAnimation_PackedBankA_54:
    SpriteWordFrame PackedSpriteFrame_PackedBankA_049,0x0008
PackedSpriteTiming_PackedBankA_063:
    SpriteWordLoop PackedSpriteAnimation_PackedBankA_54
PackedSpriteFrame_PackedBankA_049:
    PackedSpritePiece 0x68BC,0x0500,-15,-19
    PackedSpritePiece 0x6829,0x0600,0,-7
    PackedSpritePiece 0x693F,0x0A00,-23,-10
    PackedSpritePiece 0xE923,0x0500,-10,4

PackedSpriteAnimation_PackedBankA_08:
    SpriteWordFrame PackedSpriteFrame_TargetingLaunchSupport_06,0x0008
PackedSpriteTiming_PackedBankA_064:
    SpriteWordLoop PackedSpriteAnimation_PackedBankA_08
PackedSpriteFrame_TargetingLaunchSupport_06:
    PackedSpritePiece 0x68E2,0x0500,-19,-8
    PackedSpritePiece 0x6927,0x0000,-24,0
    PackedSpritePiece 0x6829,0x0600,0,-7
    PackedSpritePiece 0x692D,0x0A00,-22,-12
    PackedSpritePiece 0xE904,0x0500,-21,3

PackedSpriteAnimation_PackedBankA_09:
    SpriteWordFrame PackedSpriteFrame_TargetingLaunchSupport_07,0x0008
PackedSpriteTiming_PackedBankA_065:
    SpriteWordLoop PackedSpriteAnimation_PackedBankA_09
PackedSpriteFrame_TargetingLaunchSupport_07:
    PackedSpritePiece 0x68E6,0x0900,-20,-3
    PackedSpritePiece 0x692B,0x0100,-20,11
    PackedSpritePiece 0x6829,0x0600,0,-7
    PackedSpritePiece 0x6957,0x0A00,-23,-9
    PackedSpritePiece 0xE90C,0x0500,-16,3

PackedSpriteAnimation_PackedBankA_10:
    SpriteWordFrame PackedSpriteFrame_TargetingLaunchSupport_08,0x0008
PackedSpriteTiming_PackedBankA_066:
    SpriteWordLoop PackedSpriteAnimation_PackedBankA_10
PackedSpriteFrame_TargetingLaunchSupport_08:
    PackedSpritePiece 0x68EC,0x0900,-15,-5
    PackedSpritePiece 0x6928,0x0000,-7,13
    PackedSpritePiece 0x6829,0x0600,0,-7
    PackedSpritePiece 0x6936,0x0A00,-22,-8
    PackedSpritePiece 0xE912,0x0500,-11,4

PackedSpriteAnimation_AncientRuinsWaveHazards_01:
    SpriteWordFrame PackedSpriteFrame_TargetingLaunchSupport_09,0x0008
PackedSpriteTiming_PackedBankA_067:
    SpriteWordLoop PackedSpriteAnimation_AncientRuinsWaveHazards_01
PackedSpriteFrame_TargetingLaunchSupport_09:
    PackedSpritePiece 0x6829,0x0600,0,-7
    PackedSpritePiece 0x68F2,0x0900,-11,-3
    PackedSpritePiece 0x6929,0x0400,1,8
    PackedSpritePiece 0x6948,0x0900,-15,-5
    PackedSpritePiece 0xE918,0x0100,-9,4

PackedSpriteAnimation_PackedBankA_11:
    SpriteWordFrame PackedSpriteFrame_TargetingLaunchSupport_10,0x0008
PackedSpriteTiming_PackedBankA_068:
    SpriteWordLoop PackedSpriteAnimation_PackedBankA_11
PackedSpriteFrame_TargetingLaunchSupport_10:
    PackedSpritePiece 0x68F8,0x0600,-15,-11
    PackedSpritePiece 0x7127,0x0000,7,-5
    PackedSpritePiece 0x6829,0x0600,0,-7
    PackedSpritePiece 0x693F,0x0A00,-22,-8
    PackedSpritePiece 0xE910,0x0100,-15,8

PackedSpriteAnimation_PackedBankA_12:
    SpriteWordFrame PackedSpriteFrame_TargetingLaunchSupport_11,0x0008
PackedSpriteTiming_PackedBankA_069:
    SpriteWordLoop PackedSpriteAnimation_PackedBankA_12
PackedSpriteFrame_TargetingLaunchSupport_11:
    PackedSpritePiece 0x60F2,0x0900,-11,-14
    PackedSpritePiece 0x6129,0x0400,1,-17
    PackedSpritePiece 0x6829,0x0600,0,-7
    PackedSpritePiece 0x613F,0x0A00,-21,-14
    PackedSpritePiece 0xE8BC,0x0500,-13,-20

PackedSpriteAnimation_PackedBankA_13:
    SpriteWordFrame PackedSpriteFrame_TargetingLaunchSupport_12,0x0008
PackedSpriteTiming_PackedBankA_070:
    SpriteWordLoop PackedSpriteAnimation_PackedBankA_13
PackedSpriteFrame_TargetingLaunchSupport_12:
    PackedSpritePiece 0x60EC,0x0900,-15,-16
    PackedSpritePiece 0x6128,0x0000,-7,-18
    PackedSpritePiece 0x6829,0x0600,0,-7
    PackedSpritePiece 0x6136,0x0A00,-21,-15
    PackedSpritePiece 0xE123,0x0500,-11,-23

PackedSpriteAnimation_PackedBankA_14:
    SpriteWordFrame PackedSpriteFrame_TargetingLaunchSupport_13,0x0008
PackedSpriteTiming_PackedBankA_071:
    SpriteWordLoop PackedSpriteAnimation_PackedBankA_14
PackedSpriteFrame_TargetingLaunchSupport_13:
    PackedSpritePiece 0x60E6,0x0900,-19,-17
    PackedSpritePiece 0x6829,0x0600,0,-7
    PackedSpritePiece 0x612B,0x0100,-19,-15
    PackedSpritePiece 0x6157,0x0A00,-21,-15
    PackedSpritePiece 0xE104,0x0500,-13,-20

PackedSpriteAnimation_PackedBankA_55:
    SpriteWordFrame PackedSpriteFrame_PackedBankA_050,0x0010
PackedSpriteTiming_PackedBankA_072:
    SpriteWordFrame PackedSpriteFrame_PackedBankA_051,0x0006
PackedSpriteTiming_PackedBankA_073:
    SpriteWordFrame PackedSpriteFrame_PackedBankA_052,0x0004
PackedSpriteTiming_PackedBankA_074:
    SpriteWordFrame PackedSpriteFrame_PackedBankA_053,0x00FF
PackedSpriteTiming_PackedBankA_075:
    SpriteWordLoop PackedSpriteAnimation_PackedBankA_55
PackedSpriteFrame_PackedBankA_050:
    PackedSpritePiece 0x68D0,0x0900,-13,-7
    PackedSpritePiece 0x68D6,0x0600,-18,-17
    PackedSpritePiece 0x6960,0x0A00,-23,-10
    PackedSpritePiece 0x6829,0x0600,0,-7
    PackedSpritePiece 0xF12B,0x0100,-6,-13
PackedSpriteFrame_PackedBankA_051:
    PackedSpritePiece 0x68DC,0x0600,-17,-19
    PackedSpritePiece 0x7127,0x0000,-3,-14
    PackedSpritePiece 0x693F,0x0A00,-24,-10
    PackedSpritePiece 0x6829,0x0600,0,-7
    PackedSpritePiece 0xE923,0x0500,-12,5
PackedSpriteFrame_PackedBankA_052:
    PackedSpritePiece 0x6886,0x0500,-15,-14
    PackedSpritePiece 0x6929,0x0400,-3,-13
    PackedSpritePiece 0x693F,0x0A00,-24,-9
    PackedSpritePiece 0x6829,0x0600,0,-7
    PackedSpritePiece 0xE918,0x0100,-13,5
PackedSpriteFrame_PackedBankA_053:
    PackedSpritePiece 0x6886,0x0500,-12,-12
    PackedSpritePiece 0x6928,0x0000,-2,-4
    PackedSpritePiece 0x6936,0x0A00,-22,-9
    PackedSpritePiece 0x6829,0x0600,0,-7
    PackedSpritePiece 0xE910,0x0100,-14,5

PackedSpriteAnimation_MeleeGrabEnemyController_08:
    SpriteWordFrame PackedSpriteFrame_PackedBankA_054,0x0008
PackedSpriteTiming_PackedBankA_076:
    SpriteWordLoop PackedSpriteAnimation_MeleeGrabEnemyController_08
PackedSpriteFrame_PackedBankA_054:
    PackedSpritePiece 0x688A,0x0900,-10,9
    PackedSpritePiece 0x6948,0x0900,-13,2
    PackedSpritePiece 0xE81B,0x0D00,-1,-12

PackedSpriteAnimation_PackedBankA_56:
    SpriteWordFrame PackedSpriteFrame_PackedBankA_055,0x0008
PackedSpriteTiming_PackedBankA_077:
    SpriteWordLoop PackedSpriteAnimation_PackedBankA_56
PackedSpriteFrame_PackedBankA_055:
    PackedSpritePiece 0x60C0,0x0900,-1,-9
    PackedSpritePiece 0x7148,0x0900,0,-20
    PackedSpritePiece 0xE050,0x0900,-5,-5

PackedSpriteAnimation_PackedBankA_57:
    SpriteWordFrame PackedSpriteFrame_PackedBankA_056,0x0008
PackedSpriteTiming_PackedBankA_078:
    SpriteWordLoop PackedSpriteAnimation_PackedBankA_57
PackedSpriteFrame_PackedBankA_056:
    PackedSpritePiece 0x68CC,0x0500,-21,2
    PackedSpritePiece 0x68D6,0x0600,-18,-16
    PackedSpritePiece 0x6960,0x0A00,-24,-9
    PackedSpritePiece 0xE800,0x0900,-1,-10

PackedSpriteAnimation_PackedBankA_58:
    SpriteWordFrame PackedSpriteFrame_PackedBankA_057,0x0008
PackedSpriteTiming_PackedBankA_079:
    SpriteWordLoop PackedSpriteAnimation_PackedBankA_58
PackedSpriteFrame_PackedBankA_057:
    PackedSpritePiece 0x68D0,0x0900,-17,-6
    PackedSpritePiece 0x68D6,0x0600,-18,-16
    PackedSpritePiece 0x6960,0x0A00,-24,-9
    PackedSpritePiece 0xE800,0x0900,-1,-10

PackedSpriteAnimation_PackedBankA_59:
    SpriteWordFrame PackedSpriteFrame_PackedBankA_058,0x0010
PackedSpriteTiming_PackedBankA_080:
    SpriteWordFrame PackedSpriteFrame_PackedBankA_060,0x0006
PackedSpriteTiming_PackedBankA_081:
    SpriteWordFrame PackedSpriteFrame_PackedBankA_059,0x0010
PackedSpriteTiming_PackedBankA_082:
    SpriteWordFrame PackedSpriteFrame_PackedBankA_060,0x0006
PackedSpriteTiming_PackedBankA_083:
    SpriteWordLoop PackedSpriteAnimation_PackedBankA_59
PackedSpriteFrame_PackedBankA_058:
    PackedSpritePiece 0x68D6,0x0600,-17,-5
    PackedSpritePiece 0x696F,0x0A00,-24,-6
    PackedSpritePiece 0x680F,0x0900,-1,-10
    PackedSpritePiece 0xE912,0x0500,-10,0
PackedSpriteFrame_PackedBankA_059:
    PackedSpritePiece 0x60D6,0x0600,-19,-3
    PackedSpritePiece 0x6136,0x0A00,-24,-14
    PackedSpritePiece 0x680F,0x0900,-1,-10
    PackedSpritePiece 0xE112,0x0500,-12,-14
PackedSpriteFrame_PackedBankA_060:
    PackedSpritePiece 0x68D6,0x0600,-17,-9
    PackedSpritePiece 0x6936,0x0A00,-24,-5
    PackedSpritePiece 0x680F,0x0900,-1,-10
    PackedSpritePiece 0xE912,0x0500,-12,3

PackedSpriteAnimation_PackedBankA_15:
    SpriteWordFrame PackedSpriteFrame_TargetingLaunchSupport_14,0x0008
PackedSpriteTiming_PackedBankA_084:
    SpriteWordLoop PackedSpriteAnimation_PackedBankA_15
PackedSpriteFrame_TargetingLaunchSupport_14:
    PackedSpritePiece 0x68E2,0x0500,-8,-10
    PackedSpritePiece 0x6927,0x0000,-13,-2
    PackedSpritePiece 0x692D,0x0A00,-13,-11
    PackedSpritePiece 0x6806,0x0A00,6,-8
    PackedSpritePiece 0xE8FE,0x0600,-22,0

PackedSpriteAnimation_PackedBankA_16:
    SpriteWordFrame PackedSpriteFrame_TargetingLaunchSupport_15,0x0008
PackedSpriteTiming_PackedBankA_085:
    SpriteWordLoop PackedSpriteAnimation_PackedBankA_16
PackedSpriteFrame_TargetingLaunchSupport_15:
    PackedSpritePiece 0x68E6,0x0900,-9,-6
    PackedSpritePiece 0x692B,0x0100,-9,8
    PackedSpritePiece 0x6957,0x0A00,-13,-8
    PackedSpritePiece 0x6806,0x0A00,6,-8
    PackedSpritePiece 0xE8FE,0x0600,-22,0

PackedSpriteAnimation_PackedBankA_17:
    SpriteWordFrame PackedSpriteFrame_TargetingLaunchSupport_16,0x0008
PackedSpriteTiming_PackedBankA_086:
    SpriteWordLoop PackedSpriteAnimation_PackedBankA_17
PackedSpriteFrame_TargetingLaunchSupport_16:
    PackedSpritePiece 0x68EC,0x0900,-4,-4
    PackedSpritePiece 0x6936,0x0A00,-13,-8
    PackedSpritePiece 0x6928,0x0000,4,14
    PackedSpritePiece 0x6806,0x0A00,6,-8
    PackedSpritePiece 0xE8FE,0x0600,-22,0

PackedSpriteAnimation_PackedBankA_18:
    SpriteWordFrame PackedSpriteFrame_TargetingLaunchSupport_17,0x0008
PackedSpriteTiming_PackedBankA_087:
    SpriteWordLoop PackedSpriteAnimation_PackedBankA_18
PackedSpriteFrame_TargetingLaunchSupport_17:
    PackedSpritePiece 0x68F2,0x0900,-2,-8
    PackedSpritePiece 0x6929,0x0400,10,3
    PackedSpritePiece 0x6936,0x0A00,-12,-8
    PackedSpritePiece 0x6806,0x0A00,6,-8
    PackedSpritePiece 0xE8FE,0x0600,-22,0

PackedSpriteAnimation_PackedBankA_19:
    SpriteWordFrame PackedSpriteFrame_TargetingLaunchSupport_18,0x0008
PackedSpriteTiming_PackedBankA_088:
    SpriteWordLoop PackedSpriteAnimation_PackedBankA_19
PackedSpriteFrame_TargetingLaunchSupport_18:
    PackedSpritePiece 0x68F8,0x0600,-5,-8
    PackedSpritePiece 0x7127,0x0000,15,-3
    PackedSpritePiece 0x693F,0x0A00,-12,-8
    PackedSpritePiece 0x6806,0x0A00,6,-8
    PackedSpritePiece 0xE8FE,0x0600,-22,0

PackedSpriteAnimation_PackedBankA_60:
    SpriteWordFrame PackedSpriteFrame_PackedBankA_061,0x000D
PackedSpriteTiming_PackedBankA_089:
    SpriteWordFrame PackedSpriteFrame_PackedBankA_062,0x0006
PackedSpriteTiming_PackedBankA_090:
    SpriteWordFrame PackedSpriteFrame_PackedBankA_063,0x0004
PackedSpriteTiming_PackedBankA_091:
    SpriteWordFrame PackedSpriteFrame_PackedBankA_064,0x0014
PackedSpriteTiming_PackedBankA_092:
    SpriteWordFrame PackedSpriteFrame_PackedBankA_065,0x00FF
PackedSpriteTiming_PackedBankA_093:
    SpriteWordLoop PackedSpriteAnimation_PackedBankA_60
PackedSpriteFrame_PackedBankA_061:
    PackedSpritePiece 0x68A2,0x0900,-20,-31
    PackedSpritePiece 0x693F,0x0A00,-23,-16
    PackedSpritePiece 0x601B,0x0D00,-1,-20
    PackedSpritePiece 0xE90C,0x0500,-15,-1
PackedSpriteFrame_PackedBankA_062:
    PackedSpritePiece 0x68BC,0x0500,-14,-3
    PackedSpritePiece 0x6948,0x0900,-14,7
    PackedSpritePiece 0x681B,0x0D00,-1,-10
    PackedSpritePiece 0xE910,0x0100,-12,23
PackedSpriteFrame_PackedBankA_063:
    PackedSpritePiece 0x68BC,0x0500,-18,13
    PackedSpritePiece 0x683B,0x0A00,-9,6
    PackedSpritePiece 0x696F,0x0A00,-27,15
    PackedSpritePiece 0xE123,0x0500,-18,7
PackedSpriteFrame_PackedBankA_064:
    PackedSpritePiece 0x68B8,0x0500,-25,8
    PackedSpritePiece 0x6856,0x0C00,-9,11
    PackedSpritePiece 0x685A,0x0500,-1,4
    PackedSpritePiece 0x696F,0x0A00,-28,8
    PackedSpritePiece 0xF91A,0x0500,-16,5
PackedSpriteFrame_PackedBankA_065:
    PackedSpritePiece 0x68BC,0x0500,-23,-16
    PackedSpritePiece 0x6829,0x0600,-9,-3
    PackedSpritePiece 0x693F,0x0A00,-31,-5
    PackedSpritePiece 0xE910,0x0100,-22,11

PackedSpriteAnimation_PackedBankA_61:
    SpriteWordFrame PackedSpriteFrame_PackedBankA_066,0x0006
PackedSpriteTiming_PackedBankA_094:
    SpriteWordFrame PackedSpriteFrame_PackedBankA_067,0x0004
PackedSpriteTiming_PackedBankA_095:
    SpriteWordFrame PackedSpriteFrame_PackedBankA_068,0x0005
PackedSpriteTiming_PackedBankA_096:
    SpriteWordFrame PackedSpriteFrame_PackedBankA_069,0x00FF
PackedSpriteTiming_PackedBankA_097:
    SpriteWordLoop PackedSpriteAnimation_PackedBankA_61
PackedSpriteFrame_PackedBankA_066:
    PackedSpritePiece 0x68EC,0x0900,-13,-16
    PackedSpritePiece 0x693F,0x0A00,-22,-17
    PackedSpritePiece 0x6815,0x0600,1,-15
    PackedSpritePiece 0xE918,0x0100,-14,0
PackedSpriteFrame_PackedBankA_067:
    PackedSpritePiece 0x68B4,0x0500,-11,-13
    PackedSpritePiece 0x6948,0x0900,-14,-14
    PackedSpritePiece 0x6806,0x0A00,-4,-20
    PackedSpritePiece 0xE90C,0x0500,-10,-4
PackedSpriteFrame_PackedBankA_068:
    PackedSpritePiece 0x68BC,0x0500,-12,-15
    PackedSpritePiece 0x683B,0x0A00,-2,-21
    PackedSpritePiece 0x696F,0x0A00,-20,-12
    PackedSpritePiece 0xE90C,0x0500,-14,-1
PackedSpriteFrame_PackedBankA_069:
    PackedSpritePiece 0x68B8,0x0500,-18,-18
    PackedSpritePiece 0x685E,0x0500,1,-12
    PackedSpritePiece 0x6856,0x0C00,0,-4
    PackedSpritePiece 0x696F,0x0A00,-19,-12
    PackedSpritePiece 0xE904,0x0500,-21,-1

PackedSpriteAnimation_MeleeGrabEnemyController_09:
    SpriteWordFrame PackedSpriteFrame_PackedBankA_070,0x000D
PackedSpriteTiming_PackedBankA_098:
    SpriteWordFrame PackedSpriteFrame_PackedBankA_071,0x0006
PackedSpriteTiming_PackedBankA_099:
    SpriteWordFrame PackedSpriteFrame_PackedBankA_072,0x0004
PackedSpriteTiming_PackedBankA_100:
    SpriteWordFrame PackedSpriteFrame_PackedBankA_073,0x0012
PackedSpriteTiming_PackedBankA_101:
    SpriteWordFrame PackedSpriteFrame_PackedBankA_074,0x00FF
PackedSpriteTiming_PackedBankA_102:
    SpriteWordLoop PackedSpriteAnimation_MeleeGrabEnemyController_09
PackedSpriteFrame_PackedBankA_070:
    PackedSpritePiece 0x68A2,0x0900,-10,-26
    PackedSpritePiece 0x693F,0x0A00,-13,-11
    PackedSpritePiece 0x6015,0x0600,10,-9
    PackedSpritePiece 0xE8FE,0x0600,-22,-1
PackedSpriteFrame_PackedBankA_071:
    PackedSpritePiece 0x68BC,0x0500,-10,-20
    PackedSpritePiece 0x6829,0x0600,5,-10
    PackedSpritePiece 0x6948,0x0900,-10,-10
    PackedSpritePiece 0xE8FE,0x0600,-22,-1
PackedSpriteFrame_PackedBankA_072:
    PackedSpritePiece 0x68BC,0x0500,-9,-5
    PackedSpritePiece 0x683B,0x0A00,0,-12
    PackedSpritePiece 0x696F,0x0A00,-18,-3
    PackedSpritePiece 0xE908,0x0500,-20,-1
PackedSpriteFrame_PackedBankA_073:
    PackedSpritePiece 0x68B8,0x0500,-16,4
    PackedSpritePiece 0x6856,0x0C00,0,7
    PackedSpritePiece 0x685A,0x0500,8,0
    PackedSpritePiece 0x696F,0x0A00,-19,4
    PackedSpritePiece 0xE908,0x0500,-20,0
PackedSpriteFrame_PackedBankA_074:
    PackedSpritePiece 0x68BC,0x0500,-9,-16
    PackedSpritePiece 0x6829,0x0600,5,-3
    PackedSpritePiece 0x693F,0x0A00,-17,-5
    PackedSpritePiece 0xE908,0x0500,-20,-1

PackedSpriteAnimation_PackedBankA_62:
    SpriteWordFrame PackedSpriteFrame_PackedBankA_075,0x0008
PackedSpriteTiming_PackedBankA_103:
    SpriteWordLoop PackedSpriteAnimation_PackedBankA_62
PackedSpriteFrame_PackedBankA_075:
    PackedSpritePiece 0x6890,0x0500,-22,-22
    PackedSpritePiece 0x6806,0x0A00,-8,-8
    PackedSpritePiece 0x694E,0x0A00,-25,-13
    PackedSpritePiece 0xE908,0x0500,-26,-8

PackedSpriteAnimation_PackedBankA_63:
    SpriteWordFrame PackedSpriteFrame_PackedBankA_076,0x0008
PackedSpriteTiming_PackedBankA_104:
    SpriteWordLoop PackedSpriteAnimation_PackedBankA_63
PackedSpriteFrame_PackedBankA_076:
    PackedSpritePiece 0x688A,0x0900,-11,2
    PackedSpritePiece 0x6829,0x0600,0,-8
    PackedSpritePiece 0x6969,0x0900,-10,-5
    PackedSpritePiece 0xE8EC,0x0900,-6,3

PackedSpriteAnimation_PackedBankA_20:
    SpriteWordFrame PackedSpriteFrame_PackedBankA_136,0x0008
PackedSpriteTiming_PackedBankA_105:
    SpriteWordLoop PackedSpriteAnimation_PackedBankA_20
PackedSpriteFrame_PackedBankA_136:
    PackedSpritePiece 0x68BC,0x0500,-4,-24
    PackedSpritePiece 0x6823,0x0900,-1,-12
    PackedSpritePiece 0x694E,0x0A00,-15,-15
    PackedSpritePiece 0xE920,0x0800,-7,-4

PackedSpriteAnimation_AncientRuinsHouseAssaultSoldier_02:
    SpriteWordFrame PackedSpriteFrame_MeleeGrabEnemyController_04,0x0008
PackedSpriteTiming_PackedBankA_106:
    SpriteWordLoop PackedSpriteAnimation_AncientRuinsHouseAssaultSoldier_02
PackedSpriteFrame_MeleeGrabEnemyController_04:
    PackedSpritePiece 0x68BC,0x0500,-11,-22
    PackedSpritePiece 0x694E,0x0A00,-21,-13
    PackedSpritePiece 0x680F,0x0900,-1,-9
    PackedSpritePiece 0xE920,0x0800,-12,0

PackedSpriteAnimation_TargetingLaunchSupport_01:
    SpriteWordFrame PackedSpriteFrame_UndergroundMineEncounterScheduler_03,0x0008
PackedSpriteTiming_PackedBankA_107:
    SpriteWordLoop PackedSpriteAnimation_TargetingLaunchSupport_01
PackedSpriteFrame_UndergroundMineEncounterScheduler_03:
    PackedSpritePiece 0x68F8,0x0600,-17,-1
    PackedSpritePiece 0x6829,0x0600,-9,-10
    PackedSpritePiece 0x6969,0x0900,-19,-7
    PackedSpritePiece 0xE923,0x0500,-14,10

PackedSpriteAnimation_TargetingLaunchSupport_02:
    SpriteWordFrame PackedSpriteFrame_UndergroundMineEncounterScheduler_04,0x0008
PackedSpriteTiming_PackedBankA_108:
    SpriteWordFrame PackedSpriteFrame_PackedBankA_077,0x00FF
PackedSpriteTiming_PackedBankA_109:
    SpriteWordLoop PackedSpriteAnimation_TargetingLaunchSupport_02
PackedSpriteFrame_UndergroundMineEncounterScheduler_04:
    PackedSpritePiece 0x68BC,0x0500,-12,-20
    PackedSpritePiece 0x6806,0x0A00,-9,-4
    PackedSpritePiece 0x694E,0x0A00,-23,-11
    PackedSpritePiece 0xE90C,0x0500,-16,3
PackedSpriteFrame_PackedBankA_077:
    PackedSpritePiece 0x68A8,0x0600,-13,-16
    PackedSpritePiece 0x682F,0x0600,-9,-1
    PackedSpritePiece 0x692D,0x0A00,-9,-10
    PackedSpritePiece 0xE8FE,0x0600,-17,-3

PackedSpriteAnimation_PackedBankA_64:
    SpriteWordFrame PackedSpriteFrame_PackedBankA_078,0x000B
PackedSpriteTiming_PackedBankA_110:
    SpriteWordFrame PackedSpriteFrame_PackedBankA_079,0x000B
PackedSpriteTiming_PackedBankA_111:
    SpriteWordLoop PackedSpriteAnimation_PackedBankA_64
PackedSpriteFrame_PackedBankA_078:
    PackedSpritePiece 0x68BC,0x0500,-13,-22
    PackedSpritePiece 0x694E,0x0A00,-24,-13
    PackedSpritePiece 0x6815,0x0600,-3,-6
    PackedSpritePiece 0xE90C,0x0500,-17,1
PackedSpriteFrame_PackedBankA_079:
    PackedSpritePiece 0x68B8,0x0500,-19,-22
    PackedSpritePiece 0x694E,0x0A00,-24,-14
    PackedSpritePiece 0x6815,0x0600,-3,-6
    PackedSpritePiece 0xE920,0x0800,-15,-1

PackedSpriteAnimation_PackedBankA_21:
    SpriteWordFrame PackedSpriteFrame_PackedBankA_080,0x0008
PackedSpriteTiming_PackedBankA_112:
    SpriteWordLoop PackedSpriteAnimation_PackedBankA_21
PackedSpriteFrame_PackedBankA_080:
    PackedSpritePiece 0x688A,0x0900,-20,-16
    PackedSpritePiece 0x6829,0x0600,-4,-7
    PackedSpritePiece 0x692D,0x0A00,-25,-14
    PackedSpritePiece 0xE904,0x0500,-25,-1

PackedSpriteAnimation_PackedBankA_65:
    SpriteWordFrame PackedSpriteFrame_MeleeGrabEnemyController_01,0x0008
PackedSpriteTiming_PackedBankA_113:
    SpriteWordLoop PackedSpriteAnimation_PackedBankA_65
PackedSpriteFrame_MeleeGrabEnemyController_01:
    PackedSpritePiece 0x68C6,0x0900,-22,0
    PackedSpritePiece 0x6862,0x0D00,-1,-13
    PackedSpritePiece 0x692D,0x0A00,-21,-14
    PackedSpritePiece 0xE91A,0x0500,-16,-21

PackedSpriteAnimation_MeleeGrabEnemyController_10:
    SpriteWordFrame PackedSpriteFrame_PackedBankA_081,0x0008
PackedSpriteTiming_PackedBankA_114:
    SpriteWordLoop PackedSpriteAnimation_MeleeGrabEnemyController_10
PackedSpriteFrame_PackedBankA_081:
    PackedSpritePiece 0x6894,0x0500,-20,-4
    PackedSpritePiece 0x692B,0x0100,-18,7
    PackedSpritePiece 0x6957,0x0A00,-24,-8
    PackedSpritePiece 0x6800,0x0900,-1,-10
    PackedSpritePiece 0xE912,0x0500,-13,0

PackedSpriteAnimation_PackedBankA_66:
    SpriteWordFrame PackedSpriteFrame_PackedBankA_082,0x0013
PackedSpriteTiming_PackedBankA_115:
    SpriteWordFrame PackedSpriteFrame_PackedBankA_083,0x0013
PackedSpriteTiming_PackedBankA_116:
    SpriteWordLoop PackedSpriteAnimation_PackedBankA_66
PackedSpriteFrame_PackedBankA_082:
    PackedSpritePiece 0x78D6,0x0600,-28,-10
    PackedSpritePiece 0x6957,0x0A00,-23,-7
    PackedSpritePiece 0x680F,0x0900,0,-9
    PackedSpritePiece 0xE904,0x0500,-18,6
PackedSpriteFrame_PackedBankA_083:
    PackedSpritePiece 0x70D6,0x0600,-29,-2
    PackedSpritePiece 0x680F,0x0900,0,-9
    PackedSpritePiece 0x692D,0x0A00,-24,-10
    PackedSpritePiece 0xE104,0x0500,-17,-20

PackedSpriteAnimation_PackedBankA_67:
    SpriteWordFrame PackedSpriteFrame_PackedBankA_084,0x0007
PackedSpriteTiming_PackedBankA_117:
    SpriteWordFrame PackedSpriteFrame_PackedBankA_085,0x000D
PackedSpriteTiming_PackedBankA_118:
    SpriteWordLoop PackedSpriteAnimation_PackedBankA_67
PackedSpriteFrame_PackedBankA_084:
    PackedSpritePiece 0x68A2,0x0900,-19,-9
    PackedSpritePiece 0x6948,0x0900,-15,5
    PackedSpritePiece 0x681B,0x0D00,-1,-10
    PackedSpritePiece 0xE8EC,0x0900,-13,15
PackedSpriteFrame_PackedBankA_085:
    PackedSpritePiece 0x68A2,0x0900,-19,-9
    PackedSpritePiece 0x6948,0x0900,-15,5
    PackedSpritePiece 0x681B,0x0D00,-1,-10
    PackedSpritePiece 0xE88A,0x0900,-14,15

PackedSpriteAnimation_PackedBankA_22:
    SpriteWordFrame PackedSpriteFrame_PackedBankA_086,0x0008
PackedSpriteTiming_PackedBankA_119:
    SpriteWordLoop PackedSpriteAnimation_PackedBankA_22
PackedSpriteFrame_PackedBankA_086:
    PackedSpritePiece 0x68A2,0x0900,-13,-1
    PackedSpritePiece 0x6969,0x0900,-9,11
    PackedSpritePiece 0x681B,0x0D00,-1,-10
    PackedSpritePiece 0xE920,0x0800,-5,27

PackedSpriteAnimation_AttractAndStorySceneObjects_01:
    SpriteWordFrame PackedSpriteFrame_PackedBankA_087,0x0007
PackedSpriteTiming_PackedBankA_120:
    SpriteWordFrame PackedSpriteFrame_PackedBankA_088,0x0006
PackedSpriteTiming_PackedBankA_121:
    SpriteWordFrame PackedSpriteFrame_PackedBankA_089,0x0005
PackedSpriteTiming_PackedBankA_122:
    SpriteWordFrame PackedSpriteFrame_PackedBankA_090,0x0006
PackedSpriteTiming_PackedBankA_123:
    SpriteWordFrame PackedSpriteFrame_PackedBankA_091,0x0007
PackedSpriteTiming_PackedBankA_124:
    SpriteWordFrame PackedSpriteFrame_PackedBankA_092,0x0008
PackedSpriteTiming_PackedBankA_125:
    SpriteWordFrame PackedSpriteFrame_PackedBankA_093,0x0007
PackedSpriteTiming_PackedBankA_126:
    SpriteWordLoop PackedSpriteAnimation_AttractAndStorySceneObjects_01
PackedSpriteFrame_PackedBankA_087:
    PackedSpritePiece 0x68B4,0x0500,-12,-5
    PackedSpritePiece 0x6948,0x0900,-15,-3
    PackedSpritePiece 0x680F,0x0900,-1,-10
    PackedSpritePiece 0xE90C,0x0500,-13,11
PackedSpriteFrame_PackedBankA_088:
    PackedSpritePiece 0x68B4,0x0500,-13,-10
    PackedSpritePiece 0x693F,0x0A00,-23,-9
    PackedSpritePiece 0x680F,0x0900,-1,-10
    PackedSpritePiece 0xE90C,0x0500,-15,6
PackedSpriteFrame_PackedBankA_089:
    PackedSpritePiece 0x68B4,0x0500,-12,-15
    PackedSpritePiece 0x6960,0x0A00,-22,-9
    PackedSpritePiece 0x680F,0x0900,-1,-10
    PackedSpritePiece 0xE90C,0x0500,-15,5
PackedSpriteFrame_PackedBankA_090:
    PackedSpritePiece 0x68B4,0x0500,-10,-18
    PackedSpritePiece 0x692D,0x0A00,-22,-13
    PackedSpritePiece 0x680F,0x0900,-1,-10
    PackedSpritePiece 0xE90C,0x0500,-15,2
PackedSpriteFrame_PackedBankA_091:
    PackedSpritePiece 0x68B4,0x0500,-10,-19
    PackedSpritePiece 0x680F,0x0900,-1,-10
    PackedSpritePiece 0x694E,0x0A00,-21,-14
    PackedSpritePiece 0xE90C,0x0500,-14,-2
PackedSpriteFrame_PackedBankA_092:
    PackedSpritePiece 0x68B4,0x0500,-13,-11
    PackedSpritePiece 0x6957,0x0A00,-23,-8
    PackedSpritePiece 0x680F,0x0900,-1,-10
    PackedSpritePiece 0xE90C,0x0500,-14,4
PackedSpriteFrame_PackedBankA_093:
    PackedSpritePiece 0x68B4,0x0500,-12,-2
    PackedSpritePiece 0x680F,0x0900,-1,-10
    PackedSpritePiece 0x696F,0x0A00,-23,-4
    PackedSpritePiece 0xE90C,0x0500,-14,9

PackedSpriteAnimation_PackedBankA_68:
    SpriteWordFrame PackedSpriteFrame_PackedBankA_094,0x0007
PackedSpriteTiming_PackedBankA_127:
    SpriteWordFrame PackedSpriteFrame_PackedBankA_095,0x0008
PackedSpriteTiming_PackedBankA_128:
    SpriteWordFrame PackedSpriteFrame_PackedBankA_096,0x0007
PackedSpriteTiming_PackedBankA_129:
    SpriteWordFrame PackedSpriteFrame_PackedBankA_097,0x0006
PackedSpriteTiming_PackedBankA_130:
    SpriteWordFrame PackedSpriteFrame_PackedBankA_098,0x0005
PackedSpriteTiming_PackedBankA_131:
    SpriteWordFrame PackedSpriteFrame_PackedBankA_099,0x0006
PackedSpriteTiming_PackedBankA_132:
    SpriteWordFrame PackedSpriteFrame_PackedBankA_100,0x0007
PackedSpriteTiming_PackedBankA_133:
    SpriteWordLoop PackedSpriteAnimation_PackedBankA_68
PackedSpriteFrame_PackedBankA_094:
    PackedSpritePiece 0x68B4,0x0500,-12,-2
    PackedSpritePiece 0x680F,0x0900,-1,-10
    PackedSpritePiece 0x696F,0x0A00,-23,-4
    PackedSpritePiece 0xE90C,0x0500,-14,9
PackedSpriteFrame_PackedBankA_095:
    PackedSpritePiece 0x68B4,0x0500,-13,-11
    PackedSpritePiece 0x6957,0x0A00,-23,-8
    PackedSpritePiece 0x680F,0x0900,-1,-10
    PackedSpritePiece 0xE90C,0x0500,-14,4
PackedSpriteFrame_PackedBankA_096:
    PackedSpritePiece 0x68B4,0x0500,-10,-19
    PackedSpritePiece 0x680F,0x0900,-1,-10
    PackedSpritePiece 0x694E,0x0A00,-21,-14
    PackedSpritePiece 0xE90C,0x0500,-14,-2
PackedSpriteFrame_PackedBankA_097:
    PackedSpritePiece 0x68B4,0x0500,-10,-18
    PackedSpritePiece 0x692D,0x0A00,-22,-13
    PackedSpritePiece 0x680F,0x0900,-1,-10
    PackedSpritePiece 0xE90C,0x0500,-15,2
PackedSpriteFrame_PackedBankA_098:
    PackedSpritePiece 0x68B4,0x0500,-12,-15
    PackedSpritePiece 0x6960,0x0A00,-22,-9
    PackedSpritePiece 0x680F,0x0900,-1,-10
    PackedSpritePiece 0xE90C,0x0500,-15,5
PackedSpriteFrame_PackedBankA_099:
    PackedSpritePiece 0x68B4,0x0500,-13,-10
    PackedSpritePiece 0x693F,0x0A00,-23,-9
    PackedSpritePiece 0x680F,0x0900,-1,-10
    PackedSpritePiece 0xE90C,0x0500,-15,6
PackedSpriteFrame_PackedBankA_100:
    PackedSpritePiece 0x68B4,0x0500,-12,-5
    PackedSpritePiece 0x6948,0x0900,-15,-3
    PackedSpritePiece 0x680F,0x0900,-1,-10
    PackedSpritePiece 0xE90C,0x0500,-13,11

PackedSpriteAnimation_PackedBankA_23:
    SpriteWordFrame PackedSpriteFrame_MeleeGrabEnemyController_05,0x0008
PackedSpriteTiming_PackedBankA_134:
    SpriteWordLoop PackedSpriteAnimation_PackedBankA_23
PackedSpriteFrame_MeleeGrabEnemyController_05:
    PackedSpritePiece 0x6898,0x0500,-15,5
    PackedSpritePiece 0x6948,0x0900,-14,-3
    PackedSpritePiece 0x680F,0x0900,-1,-10
    PackedSpritePiece 0xE904,0x0500,-17,13

PackedSpriteAnimation_PackedBankA_24:
    SpriteWordFrame PackedSpriteFrame_PackedBankA_137,0x0008
PackedSpriteTiming_PackedBankA_135:
    SpriteWordLoop PackedSpriteAnimation_PackedBankA_24
PackedSpriteFrame_PackedBankA_137:
    PackedSpritePiece 0x6898,0x0500,-9,6
    PackedSpritePiece 0x6948,0x0900,-8,-2
    PackedSpritePiece 0x6823,0x0900,-1,-10
    PackedSpritePiece 0xE904,0x0500,-11,14

PackedSpriteAnimation_UndergroundMineEncounterScheduler_01:
    SpriteWordFrame PackedSpriteFrame_UndergroundMineEncounterScheduler_05,0x0011
PackedSpriteTiming_PackedBankA_136:
    SpriteWordFrame PackedSpriteFrame_PackedBankA_101,0x0011
PackedSpriteTiming_PackedBankA_137:
    SpriteWordLoop PackedSpriteAnimation_UndergroundMineEncounterScheduler_01
PackedSpriteFrame_UndergroundMineEncounterScheduler_05:
    PackedSpritePiece 0x68DC,0x0600,-17,-14
    PackedSpritePiece 0x6978,0x0900,-4,-11
    PackedSpritePiece 0x6936,0x0A00,-24,-6
    PackedSpritePiece 0xE912,0x0500,-15,6
PackedSpriteFrame_PackedBankA_101:
    PackedSpritePiece 0x68DC,0x0600,-15,-13
    PackedSpritePiece 0x6978,0x0900,-4,-11
    PackedSpritePiece 0x6936,0x0A00,-23,-6
    PackedSpritePiece 0xE912,0x0500,-13,7

PackedSpriteAnimation_PackedBankA_25:
    SpriteWordFrame PackedSpriteFrame_PackedBankA_102,0x0008
PackedSpriteTiming_PackedBankA_138:
    SpriteWordLoop PackedSpriteAnimation_PackedBankA_25
PackedSpriteFrame_PackedBankA_102:
    PackedSpritePiece 0x68B8,0x0500,-12,-10
    PackedSpritePiece 0x6948,0x0900,-8,-3
    PackedSpritePiece 0x690C,0x0500,-9,11
    PackedSpritePiece 0xE97E,0x0000,2,-7

PackedSpriteAnimation_PackedBankA_26:
    SpriteWordFrame PackedSpriteFrame_TargetingLaunchSupport_19,0x0008
PackedSpriteTiming_PackedBankA_139:
    SpriteWordLoop PackedSpriteAnimation_PackedBankA_26
PackedSpriteFrame_TargetingLaunchSupport_19:
    PackedSpritePiece 0x68E2,0x0500,-19,-10
    PackedSpritePiece 0x6927,0x0000,-24,-2
    PackedSpritePiece 0x6978,0x0900,-4,-11
    PackedSpritePiece 0x692D,0x0A00,-24,-11
    PackedSpritePiece 0xE90C,0x0500,-20,2

PackedSpriteAnimation_PackedBankA_27:
    SpriteWordFrame PackedSpriteFrame_TargetingLaunchSupport_20,0x0008
PackedSpriteTiming_PackedBankA_140:
    SpriteWordLoop PackedSpriteAnimation_PackedBankA_27
PackedSpriteFrame_TargetingLaunchSupport_20:
    PackedSpritePiece 0x68E6,0x0900,-20,-6
    PackedSpritePiece 0x692B,0x0100,-20,8
    PackedSpritePiece 0x6978,0x0900,-4,-11
    PackedSpritePiece 0x6957,0x0A00,-24,-8
    PackedSpritePiece 0xE90C,0x0500,-15,6

PackedSpriteAnimation_PackedBankA_28:
    SpriteWordFrame PackedSpriteFrame_TargetingLaunchSupport_21,0x0008
PackedSpriteTiming_PackedBankA_141:
    SpriteWordLoop PackedSpriteAnimation_PackedBankA_28
PackedSpriteFrame_TargetingLaunchSupport_21:
    PackedSpritePiece 0x68EC,0x0900,-15,-3
    PackedSpritePiece 0x6936,0x0A00,-24,-7
    PackedSpritePiece 0x6978,0x0900,-4,-11
    PackedSpritePiece 0x6928,0x0000,-7,15
    PackedSpritePiece 0xE90C,0x0500,-16,7

PackedSpriteAnimation_PackedBankA_29:
    SpriteWordFrame PackedSpriteFrame_TargetingLaunchSupport_22,0x0008
PackedSpriteTiming_PackedBankA_142:
    SpriteWordLoop PackedSpriteAnimation_PackedBankA_29
PackedSpriteFrame_TargetingLaunchSupport_22:
    PackedSpritePiece 0x68F2,0x0900,-13,-8
    PackedSpritePiece 0x6929,0x0400,-1,3
    PackedSpritePiece 0x6978,0x0900,-4,-11
    PackedSpritePiece 0x6936,0x0A00,-23,-8
    PackedSpritePiece 0xE90C,0x0500,-18,6

PackedSpriteAnimation_PackedBankA_30:
    SpriteWordFrame PackedSpriteFrame_TargetingLaunchSupport_23,0x0008
PackedSpriteTiming_PackedBankA_143:
    SpriteWordLoop PackedSpriteAnimation_PackedBankA_30
PackedSpriteFrame_TargetingLaunchSupport_23:
    PackedSpritePiece 0x68F8,0x0600,-16,-8
    PackedSpritePiece 0x7127,0x0000,4,-3
    PackedSpritePiece 0x6978,0x0900,-4,-11
    PackedSpritePiece 0x693F,0x0A00,-23,-8
    PackedSpritePiece 0xE923,0x0500,-13,8

PackedSpriteAnimation_PackedBankA_31:
    SpriteWordFrame PackedSpriteFrame_PackedBankA_103,0x0008
PackedSpriteTiming_PackedBankA_144:
    SpriteWordLoop PackedSpriteAnimation_PackedBankA_31
PackedSpriteFrame_PackedBankA_103:
    PackedSpritePiece 0x68C6,0x0900,-25,3
    PackedSpritePiece 0x6978,0x0900,-4,-11
    PackedSpritePiece 0x692D,0x0A00,-24,-11
    PackedSpritePiece 0xE91A,0x0500,-19,-18

PackedSpriteAnimation_PackedBankA_32:
    SpriteWordFrame PackedSpriteFrame_PackedBankA_104,0x000C
PackedSpriteTiming_PackedBankA_145:
    SpriteWordFrame PackedSpriteFrame_PackedBankA_105,0x000C
PackedSpriteTiming_PackedBankA_146:
    SpriteWordLoop PackedSpriteAnimation_PackedBankA_32
PackedSpriteFrame_PackedBankA_104:
    PackedSpritePiece 0x68A2,0x0900,-20,-17
    PackedSpritePiece 0x6978,0x0900,-4,-11
    PackedSpritePiece 0x6948,0x0900,-16,-3
    PackedSpritePiece 0xE8EC,0x0900,-14,7
PackedSpriteFrame_PackedBankA_105:
    PackedSpritePiece 0x68A2,0x0900,-20,-17
    PackedSpritePiece 0x6978,0x0900,-4,-11
    PackedSpritePiece 0x6948,0x0900,-16,-3
    PackedSpritePiece 0xE88A,0x0900,-15,7

PackedSpriteAnimation_PackedBankA_33:
    SpriteWordFrame PackedSpriteFrame_PackedBankA_106,0x0008
PackedSpriteTiming_PackedBankA_147:
    SpriteWordLoop PackedSpriteAnimation_PackedBankA_33
PackedSpriteFrame_PackedBankA_106:
    PackedSpritePiece 0x6898,0x0500,-9,5
    PackedSpritePiece 0x6948,0x0900,-8,-3
    PackedSpritePiece 0x697E,0x0000,2,-7
    PackedSpritePiece 0xE904,0x0500,-11,13

PackedSpriteAnimation_PackedBankA_34:
    SpriteWordFrame PackedSpriteFrame_PackedBankA_107,0x0008
PackedSpriteTiming_PackedBankA_148:
    SpriteWordLoop PackedSpriteAnimation_PackedBankA_34
PackedSpriteFrame_PackedBankA_107:
    PackedSpritePiece 0x68EC,0x0900,-6,1
    PackedSpritePiece 0x6948,0x0900,-8,-3
    PackedSpritePiece 0x697E,0x0000,2,-7
    PackedSpritePiece 0xE928,0x0000,2,19

PackedSpriteAnimation_AttractAndStoryStates_01:
    SpriteWordFrame PackedSpriteFrame_PackedBankA_108,0x0008
PackedSpriteTiming_PackedBankA_149:
    SpriteWordLoop PackedSpriteAnimation_AttractAndStoryStates_01
PackedSpriteFrame_PackedBankA_108:
    PackedSpritePiece 0x68DC,0x0600,-17,-14
    PackedSpritePiece 0x6936,0x0A00,-24,-6
    PackedSpritePiece 0x6806,0x0A00,-6,-8
    PackedSpritePiece 0xE912,0x0500,-15,6

PackedSpriteAnimation_PackedBankA_35:
    SpriteWordFrame PackedSpriteFrame_TargetingLaunchSupport_24,0x0008
PackedSpriteTiming_PackedBankA_150:
    SpriteWordLoop PackedSpriteAnimation_PackedBankA_35
PackedSpriteFrame_TargetingLaunchSupport_24:
    PackedSpritePiece 0x68E2,0x0500,-19,-10
    PackedSpritePiece 0x6927,0x0000,-24,-2
    PackedSpritePiece 0x692D,0x0A00,-24,-11
    PackedSpritePiece 0x6806,0x0A00,-6,-8
    PackedSpritePiece 0xE90C,0x0500,-20,2

PackedSpriteAnimation_PackedBankA_36:
    SpriteWordFrame PackedSpriteFrame_TargetingLaunchSupport_25,0x0008
PackedSpriteTiming_PackedBankA_151:
    SpriteWordLoop PackedSpriteAnimation_PackedBankA_36
PackedSpriteFrame_TargetingLaunchSupport_25:
    PackedSpritePiece 0x68E6,0x0900,-20,-6
    PackedSpritePiece 0x692B,0x0100,-20,8
    PackedSpritePiece 0x6957,0x0A00,-24,-8
    PackedSpritePiece 0x6806,0x0A00,-6,-8
    PackedSpritePiece 0xE90C,0x0500,-15,6

PackedSpriteAnimation_PackedBankA_37:
    SpriteWordFrame PackedSpriteFrame_TargetingLaunchSupport_26,0x0008
PackedSpriteTiming_PackedBankA_152:
    SpriteWordLoop PackedSpriteAnimation_PackedBankA_37
PackedSpriteFrame_TargetingLaunchSupport_26:
    PackedSpritePiece 0x68EC,0x0900,-15,-3
    PackedSpritePiece 0x6936,0x0A00,-24,-7
    PackedSpritePiece 0x6928,0x0000,-7,15
    PackedSpritePiece 0x6806,0x0A00,-6,-8
    PackedSpritePiece 0xE90C,0x0500,-16,7

PackedSpriteAnimation_PackedBankA_38:
    SpriteWordFrame PackedSpriteFrame_TargetingLaunchSupport_27,0x0008
PackedSpriteTiming_PackedBankA_153:
    SpriteWordLoop PackedSpriteAnimation_PackedBankA_38
PackedSpriteFrame_TargetingLaunchSupport_27:
    PackedSpritePiece 0x68F2,0x0900,-13,-8
    PackedSpritePiece 0x6929,0x0400,-1,3
    PackedSpritePiece 0x6936,0x0A00,-23,-8
    PackedSpritePiece 0x6806,0x0A00,-6,-8
    PackedSpritePiece 0xE90C,0x0500,-18,6

PackedSpriteAnimation_PackedBankA_39:
    SpriteWordFrame PackedSpriteFrame_TargetingLaunchSupport_28,0x0008
PackedSpriteTiming_PackedBankA_154:
    SpriteWordLoop PackedSpriteAnimation_PackedBankA_39
PackedSpriteFrame_TargetingLaunchSupport_28:
    PackedSpritePiece 0x68F8,0x0600,-16,-8
    PackedSpritePiece 0x7127,0x0000,4,-3
    PackedSpritePiece 0x693F,0x0A00,-23,-8
    PackedSpritePiece 0x6806,0x0A00,-6,-8
    PackedSpritePiece 0xE923,0x0500,-13,8

PackedSpriteAnimation_PackedBankA_40:
    SpriteWordFrame PackedSpriteFrame_PackedBankA_109,0x0008
PackedSpriteTiming_PackedBankA_155:
    SpriteWordFrame PackedSpriteFrame_PackedBankA_110,0x0004
PackedSpriteTiming_PackedBankA_156:
    SpriteWordFrame PackedSpriteFrame_PackedBankA_111,0x0005
PackedSpriteTiming_PackedBankA_157:
    SpriteWordFrame PackedSpriteFrame_PackedBankA_112,0x00FF
PackedSpriteTiming_PackedBankA_158:
    SpriteWordLoop PackedSpriteAnimation_PackedBankA_40
PackedSpriteFrame_PackedBankA_109:
    PackedSpritePiece 0x68D0,0x0900,-14,-6
    PackedSpritePiece 0x68D6,0x0600,-19,-16
    PackedSpritePiece 0x6960,0x0A00,-24,-9
    PackedSpritePiece 0x6806,0x0A00,-6,-8
    PackedSpritePiece 0xF12B,0x0100,-7,-12
PackedSpriteFrame_PackedBankA_110:
    PackedSpritePiece 0x68DC,0x0600,-18,-18
    PackedSpritePiece 0x7127,0x0000,-4,-13
    PackedSpritePiece 0x693F,0x0A00,-25,-9
    PackedSpritePiece 0x6806,0x0A00,-6,-8
    PackedSpritePiece 0xE923,0x0500,-13,6
PackedSpriteFrame_PackedBankA_111:
    PackedSpritePiece 0x6886,0x0500,-16,-13
    PackedSpritePiece 0x6929,0x0400,-4,-12
    PackedSpritePiece 0x693F,0x0A00,-25,-8
    PackedSpritePiece 0x6806,0x0A00,-6,-8
    PackedSpritePiece 0xE918,0x0100,-14,6
PackedSpriteFrame_PackedBankA_112:
    PackedSpritePiece 0x6886,0x0500,-13,-11
    PackedSpritePiece 0x6928,0x0000,-3,-3
    PackedSpritePiece 0x6936,0x0A00,-23,-8
    PackedSpritePiece 0x6806,0x0A00,-6,-8
    PackedSpritePiece 0xE910,0x0100,-15,6

PackedSpriteAnimation_AttractAndStoryStates_02:
    SpriteWordFrame PackedSpriteFrame_PackedBankA_113,0x000A
PackedSpriteTiming_PackedBankA_159:
    SpriteWordFrame PackedSpriteFrame_PackedBankA_114,0x000A
PackedSpriteTiming_PackedBankA_160:
    SpriteWordFrame PackedSpriteFrame_PackedBankA_115,0x000A
PackedSpriteTiming_PackedBankA_161:
    SpriteWordFrame PackedSpriteFrame_PackedBankA_114,0x000A
PackedSpriteTiming_PackedBankA_162:
    SpriteWordLoop PackedSpriteAnimation_AttractAndStoryStates_02
PackedSpriteFrame_PackedBankA_113:
    PackedSpritePiece 0x68D6,0x0600,-17,-5
    PackedSpritePiece 0x696F,0x0A00,-24,-6
    PackedSpritePiece 0x6806,0x0A00,-6,-8
    PackedSpritePiece 0xE912,0x0500,-10,0
PackedSpriteFrame_PackedBankA_114:
    PackedSpritePiece 0x68D6,0x0600,-17,-9
    PackedSpritePiece 0x6936,0x0A00,-24,-5
    PackedSpritePiece 0x6806,0x0A00,-6,-8
    PackedSpritePiece 0xE912,0x0500,-12,3
PackedSpriteFrame_PackedBankA_115:
    PackedSpritePiece 0x60D6,0x0600,-19,-3
    PackedSpritePiece 0x6136,0x0A00,-24,-14
    PackedSpritePiece 0x6806,0x0A00,-6,-8
    PackedSpritePiece 0xE112,0x0500,-12,-14

PackedSpriteAnimation_PackedBankA_41:
    SpriteWordFrame PackedSpriteFrame_PackedBankA_116,0x0008
PackedSpriteTiming_PackedBankA_163:
    SpriteWordLoop PackedSpriteAnimation_PackedBankA_41
PackedSpriteFrame_PackedBankA_116:
    PackedSpritePiece 0x68B4,0x0500,-12,-14
    PackedSpritePiece 0x694E,0x0A00,-23,-13
    PackedSpritePiece 0x6806,0x0A00,-6,-8
    PackedSpritePiece 0xE90C,0x0500,-16,1

PackedSpriteAnimation_PackedBankA_42:
    SpriteWordFrame PackedSpriteFrame_PackedBankA_117,0x0008
PackedSpriteTiming_PackedBankA_164:
    SpriteWordLoop PackedSpriteAnimation_PackedBankA_42
PackedSpriteFrame_PackedBankA_117:
    PackedSpritePiece 0x6800,0x0A00,-9,-15
    PackedSpritePiece 0xE826,0x0C00,-4,-15

PackedSpriteAnimation_PackedBankA_69:
    SpriteWordFrame PackedSpriteFrame_PackedBankA_118,0x0002
PackedSpriteTiming_PackedBankA_165:
    SpriteWordFrame PackedSpriteFrame_PackedBankA_119,0x0002
PackedSpriteTiming_PackedBankA_166:
    SpriteWordFrame PackedSpriteFrame_PackedBankA_120,0x0002
PackedSpriteTiming_PackedBankA_167:
    SpriteWordLoop PackedSpriteAnimation_PackedBankA_69
PackedSpriteFrame_PackedBankA_118:
    PackedSpritePiece 0x681B,0x0C00,-8,-16
    PackedSpritePiece 0xE800,0x0A00,-9,-15
PackedSpriteFrame_PackedBankA_119:
    PackedSpritePiece 0x681F,0x0C00,-8,-16
    PackedSpritePiece 0xE800,0x0A00,-9,-15
PackedSpriteFrame_PackedBankA_120:
    PackedSpritePiece 0x6823,0x0800,-8,-16
    PackedSpritePiece 0xE800,0x0A00,-9,-15

PackedSpriteAnimation_OscillatingSpawnAndBounceEffects_02:
    SpriteWordFrame PackedSpriteFrame_PackedBankA_121,0x0002
PackedSpriteTiming_PackedBankA_168:
    SpriteWordFrame PackedSpriteFrame_PackedBankA_122,0x0002
PackedSpriteTiming_PackedBankA_169:
    SpriteWordFrame PackedSpriteFrame_PackedBankA_123,0x0002
PackedSpriteTiming_PackedBankA_170:
    SpriteWordLoop PackedSpriteAnimation_OscillatingSpawnAndBounceEffects_02
PackedSpriteFrame_PackedBankA_121:
    PackedSpritePiece 0x601B,0x0C00,-8,-16
    PackedSpritePiece 0xE800,0x0A00,-9,-15
PackedSpriteFrame_PackedBankA_122:
    PackedSpritePiece 0x601F,0x0C00,-8,-16
    PackedSpritePiece 0xE800,0x0A00,-9,-15
PackedSpriteFrame_PackedBankA_123:
    PackedSpritePiece 0x6023,0x0800,-8,-8
    PackedSpritePiece 0xE800,0x0A00,-9,-15

PackedSpriteAnimation_PackedBankA_43:
    SpriteWordFrame PackedSpriteFrame_PackedBankA_124,0x0008
PackedSpriteTiming_PackedBankA_171:
    SpriteWordLoop PackedSpriteAnimation_PackedBankA_43
PackedSpriteFrame_PackedBankA_124:
    PackedSpritePiece 0x7826,0x0C00,-11,-15
    PackedSpritePiece 0xE800,0x0A00,-9,-15

PackedSpriteAnimation_OscillatingSpawnAndBounceEffects_03:
    SpriteWordFrame PackedSpriteFrame_PackedBankA_125,0x0008
PackedSpriteTiming_PackedBankA_172:
    SpriteWordLoop PackedSpriteAnimation_OscillatingSpawnAndBounceEffects_03
PackedSpriteFrame_PackedBankA_125:
    PackedSpritePiece 0x7826,0x0C00,-11,-15
    PackedSpritePiece 0xE812,0x0A00,-9,-15

PackedSpriteAnimation_OscillatingSpawnAndBounceEffects_04:
    SpriteWordFrame PackedSpriteFrame_PackedBankA_126,0x0002
PackedSpriteTiming_PackedBankA_173:
    SpriteWordFrame PackedSpriteFrame_PackedBankA_127,0x0002
PackedSpriteTiming_PackedBankA_174:
    SpriteWordFrame PackedSpriteFrame_PackedBankA_128,0x0002
PackedSpriteTiming_PackedBankA_175:
    SpriteWordLoop PackedSpriteAnimation_OscillatingSpawnAndBounceEffects_04
PackedSpriteFrame_PackedBankA_126:
    PackedSpritePiece 0x681B,0x0C00,-8,-16
    PackedSpritePiece 0xE809,0x0A00,-9,-15
PackedSpriteFrame_PackedBankA_127:
    PackedSpritePiece 0x681F,0x0C00,-8,-16
    PackedSpritePiece 0xE809,0x0A00,-9,-15
PackedSpriteFrame_PackedBankA_128:
    PackedSpritePiece 0x6823,0x0800,-8,-16
    PackedSpritePiece 0xE809,0x0A00,-9,-15

PackedSpriteAnimation_OscillatingSpawnAndBounceEffects_01:
    SpriteWordFrame PackedSpriteFrame_PackedBankA_129,0x0002
PackedSpriteTiming_PackedBankA_176:
    SpriteWordFrame PackedSpriteFrame_PackedBankA_130,0x0002
PackedSpriteTiming_PackedBankA_177:
    SpriteWordFrame PackedSpriteFrame_PackedBankA_131,0x0002
PackedSpriteTiming_PackedBankA_178:
    SpriteWordLoop PackedSpriteAnimation_OscillatingSpawnAndBounceEffects_01
PackedSpriteFrame_PackedBankA_129:
    PackedSpritePiece 0x601B,0x0C00,-8,-16
    PackedSpritePiece 0xE809,0x0A00,-9,-15
PackedSpriteFrame_PackedBankA_130:
    PackedSpritePiece 0x601F,0x0C00,-8,-16
    PackedSpritePiece 0xE809,0x0A00,-9,-15
PackedSpriteFrame_PackedBankA_131:
    PackedSpritePiece 0x6023,0x0800,-8,-8
    PackedSpritePiece 0xE809,0x0A00,-9,-15
