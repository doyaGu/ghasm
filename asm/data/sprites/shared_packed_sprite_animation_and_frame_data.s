/* Authoritative GNU as data module. */
/* MODULE OWNERSHIP */
/* @module shared_packed_sprite_animation_and_frame_data $0E0AE0 $0E142C */
/* @region structured_data spaceflight_starfield_packed_frames $0E0AE0 $0E0B2E */
/* @region structured_data fb_later_companion_packed_anim $0E0B2E $0E0B52 */
/* @region structured_data rising_particle_packed_frames $0E0B52 $0E0BC4 */
/* @region structured_data shared_packed_sprite_anim_bank $0E0BC4 $0E142C */
/* END MODULE OWNERSHIP */

/*
 * Shared packed-sprite mappings: direct scene/font frames and timed pose rows.
 * Four-byte timing rows contain a signed row-relative target and duration.w;
 * each local zero-duration loop returns to its own first frame row.
 * PackedSpritePiece is attributes/final.w, SAT size/link.w, signed Y.b, X.b.
 * Duplicate rows/frames retain separate storage. Common stage/font tiles have
 * editable indexed-PNG owners; constructors own mode, tile base and lifetime.
 * sprite_renderer owns timing and capacity-limited emission, with no tile cache.
 * Private streams and the unrooted lettering frame retain structural names:
 * their callers, timer mode and tile base are unproven. ImpactDamageSprite has
 * a field loader but no confirmed constructor; its phase anomaly is retained.
 */

    .section .rom.shared_packed_sprite_animation_and_frame_data,"a",@progbits
    .include "../../gnu/sprite_formats.inc"

    .global SpaceflightLateSequence_StarfieldFrame
    .global PackedSpriteFrame_SharedPacked_098
    .global PackedSpriteFrame_SharedPacked_099
    .global PackedSpriteFrame_SharedPacked_100
    .global PackedSpriteFrame_SharedPacked_101
    .global PackedSpriteFrame_SharedPacked_102
    .global PackedSpriteFrame_SharedPacked_103
    .global PackedSpriteFrame_SharedPacked_104
    .global PackedSpriteFrame_SharedPacked_105
    .global PackedSpriteFrame_SharedPacked_106
    .global PackedSpriteFrame_SharedPacked_107
    .global PackedSpriteFrame_SharedPacked_108
    .global PackedSpriteFrame_SharedPacked_109
    .global PackedSpriteFrame_SharedPacked_110
    .global PackedSpriteFrame_SharedPacked_111
    .global PackedSpriteFrame_SharedPacked_112
    .global PackedSpriteFrame_SharedPacked_113
    .global PackedSpriteFrame_SharedPacked_114
    .global PackedSpriteFrame_SharedPacked_116
    .global PackedSpriteFrame_SharedPacked_117
    .global PackedSpriteFrame_SharedPacked_122
    .global PackedSpriteFrame_SharedPacked_119
    .global PackedSpriteFrame_SharedPacked_120
    .global PackedSpriteFrame_SharedPacked_125
    .global PackedSpriteFrame_SharedPacked_126
    .global PackedSpriteFrame_SharedPacked_123
    .global CommandSceneHorizontalHazard_Frame
    .global PackedSpriteFrame_SharedPacked_164
    .global FlyingBattleshipLaterPhaseCompanion_PackedAnimation
    .global RisingVariantParticle_DefaultFrame
    .global RisingVariantParticle_Variant0FFrame
    .global RisingVariantParticle_Variant14Frame
    .global RisingVariantParticle_Variant28Frame
    .global Player1_MarkerFrame
    .global Player2_MarkerFrame
    .global TimedRobotDemolition_DamageFlashParticleFrame
    .global BannerImpactEffect_PackedParticleAnimation
    .global ItemBug_DefaultAnimation
    .global ItemBug_TriggeredAnimation
    .global ImpactDamageSprite_PackedAnimation

SpaceflightLateSequence_StarfieldFrame:
    /* Spaceflight direct frame: base zero, common secondary tiles $430..$432. */
    PackedSpritePiece 0x0430, 0x0800, -8, -24
    PackedSpritePiece 0x0C30, 0x0800, -8, 0
    PackedSpritePiece 0x1430, 0x0800, 0, -24
    PackedSpritePiece 0x9C30, 0x0800, 0, 0

CommandSceneHorizontalHazard_Frame:
    /* Horizontal hazard retains caller tile base; zero uses resident $400..$411. */
    PackedSpritePiece 0x6400, 0x0A00, -24, -24
    PackedSpritePiece 0x6409, 0x0A00, -24, 0
    PackedSpritePiece 0x7400, 0x0A00, 0, -24
    PackedSpritePiece 0xF409, 0x0A00, 0, 0

PackedSpriteFrame_SharedPacked_164:
    /* Five repeats of tile $001's 4x4 block. Both loaders set base zero;
     * its pixels are current low-VRAM scene content, not a bank-owned image. */
    PackedSpritePiece 0x6001, 0x0F00, -112, -16
    PackedSpritePiece 0x6001, 0x0F00, -80, -16
    PackedSpritePiece 0x6001, 0x0F00, -48, -16
    PackedSpritePiece 0x6001, 0x0F00, -16, -16
    PackedSpritePiece 0xE001, 0x0F00, 16, -16

FlyingBattleshipLaterPhaseCompanion_PackedAnimation:
    /* Companion word timing at base zero; common B000 tiles $5B8..$5BF. */
    SpriteWordFrame PackedSpriteFrame_SharedPacked_001, 0x0002
PackedSpriteTiming_SharedPacked_001:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_002, 0x0002
PackedSpriteTiming_SharedPacked_002:
    SpriteWordLoop FlyingBattleshipLaterPhaseCompanion_PackedAnimation
PackedSpriteFrame_SharedPacked_001:
    PackedSpritePiece 0x45B8, 0x0500, -24, -16
    PackedSpritePiece 0xE5BC, 0x0500, -8, -8

PackedSpriteFrame_SharedPacked_002:
    PackedSpritePiece 0x4DB8, 0x0500, -24, 0
    PackedSpritePiece 0xE5BC, 0x0500, -8, -8

RisingVariantParticle_DefaultFrame:
    /* Four rising variants: direct frames at shared-font base $7B4. */
    PackedSpritePiece 0x0002, 0x0000, -4, -16
    PackedSpritePiece 0x8001, 0x0000, -4, -8

RisingVariantParticle_Variant0FFrame:
    PackedSpritePiece 0x0002, 0x0000, -4, -16
    PackedSpritePiece 0x8006, 0x0000, -4, -8

RisingVariantParticle_Variant14Frame:
    PackedSpritePiece 0x0003, 0x0000, -4, -16
    PackedSpritePiece 0x8001, 0x0000, -4, -8

RisingVariantParticle_Variant28Frame:
    PackedSpritePiece 0x0005, 0x0000, -4, -16
    PackedSpritePiece 0x8001, 0x0000, -4, -8

Player1_MarkerFrame:
    /* Dice Palace P1/P2 lettering: direct frames at shared-font base $7B4. */
    PackedSpritePiece 0x0002, 0x0000, -4, -8
    PackedSpritePiece 0x801A, 0x0000, -4, 0

Player2_MarkerFrame:
    PackedSpritePiece 0x0003, 0x0000, -4, -8
    PackedSpritePiece 0x801A, 0x0000, -4, 0

PackedSpriteFrame_SharedPacked_003:
    /* Unrooted direct lettering layout. No constructor or tile base is proven. */
    PackedSpritePiece 0x0002, 0x0000, -4, -20
    PackedSpritePiece 0x0001, 0x0000, -4, -12
    PackedSpritePiece 0x8001, 0x0000, -4, -4

TimedRobotDemolition_DamageFlashParticleFrame:
    /* Demolition flash lettering: shared-font base $7B4, last tile $7F8. */
    PackedSpritePiece 0x0018, 0x0000, -4, -20
    PackedSpritePiece 0x0019, 0x0000, -4, -12
    PackedSpritePiece 0x0044, 0x0000, -4, -4
    PackedSpritePiece 0x8044, 0x0000, -4, 1

PackedSpriteAnimation_SharedPacked_01:
    /* Private selector run: caller identities/base remain unproven. At base
     * $480 all following pieces fit the common $9000/B000 tile union;
     * that footprint is not proof that these private streams are installed. */
    SpriteWordFrame PackedSpriteFrame_SharedPacked_004, 0x0003
PackedSpriteTiming_SharedPacked_003:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_005, 0x0003
PackedSpriteTiming_SharedPacked_004:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_006, 0x0003
PackedSpriteTiming_SharedPacked_005:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_007, 0x0003
PackedSpriteTiming_SharedPacked_006:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_008, 0x0003
PackedSpriteTiming_SharedPacked_007:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_009, 0x0003
PackedSpriteTiming_SharedPacked_008:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_010, 0x0003
PackedSpriteTiming_SharedPacked_009:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_011, 0x0003
PackedSpriteTiming_SharedPacked_010:
    SpriteWordLoop PackedSpriteAnimation_SharedPacked_01
PackedSpriteFrame_SharedPacked_004:
    PackedSpritePiece 0x8801, 0x0000, -5, -4

PackedSpriteFrame_SharedPacked_005:
    PackedSpritePiece 0x8800, 0x0000, -5, -4

PackedSpriteFrame_SharedPacked_006:
    PackedSpritePiece 0x8002, 0x0000, -5, -4

PackedSpriteFrame_SharedPacked_007:
    PackedSpritePiece 0x9800, 0x0000, -5, -4

PackedSpriteFrame_SharedPacked_008:
    PackedSpritePiece 0x9801, 0x0000, -5, -4

PackedSpriteFrame_SharedPacked_009:
    PackedSpritePiece 0x9000, 0x0000, -5, -4

PackedSpriteFrame_SharedPacked_010:
    PackedSpritePiece 0x8802, 0x0000, -5, -4

PackedSpriteFrame_SharedPacked_011:
    PackedSpritePiece 0x8000, 0x0000, -5, -4

PackedSpriteAnimation_SharedPacked_02:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_012, 0x0008
PackedSpriteTiming_SharedPacked_011:
    SpriteWordLoop PackedSpriteAnimation_SharedPacked_02
PackedSpriteFrame_SharedPacked_012:
    PackedSpritePiece 0x8003, 0x0000, -4, -4

PackedSpriteAnimation_SharedPacked_03:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_013, 0x0008
PackedSpriteTiming_SharedPacked_012:
    SpriteWordLoop PackedSpriteAnimation_SharedPacked_03
PackedSpriteFrame_SharedPacked_013:
    PackedSpritePiece 0x9006, 0x0000, -4, -3

PackedSpriteAnimation_SharedPacked_04:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_014, 0x0008
PackedSpriteTiming_SharedPacked_013:
    SpriteWordLoop PackedSpriteAnimation_SharedPacked_04
PackedSpriteFrame_SharedPacked_014:
    PackedSpritePiece 0x9005, 0x0000, -5, -4

PackedSpriteAnimation_SharedPacked_05:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_015, 0x0008
PackedSpriteTiming_SharedPacked_014:
    SpriteWordLoop PackedSpriteAnimation_SharedPacked_05
PackedSpriteFrame_SharedPacked_015:
    PackedSpritePiece 0x9004, 0x0000, -4, -3

PackedSpriteAnimation_SharedPacked_06:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_016, 0x0008
PackedSpriteTiming_SharedPacked_015:
    SpriteWordLoop PackedSpriteAnimation_SharedPacked_06
PackedSpriteFrame_SharedPacked_016:
    PackedSpritePiece 0x8807, 0x0000, -5, -3

PackedSpriteAnimation_SharedPacked_07:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_017, 0x0008
PackedSpriteTiming_SharedPacked_016:
    SpriteWordLoop PackedSpriteAnimation_SharedPacked_07
PackedSpriteFrame_SharedPacked_017:
    PackedSpritePiece 0x9804, 0x0000, -4, -3

PackedSpriteAnimation_SharedPacked_08:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_018, 0x0008
PackedSpriteTiming_SharedPacked_017:
    SpriteWordLoop PackedSpriteAnimation_SharedPacked_08
PackedSpriteFrame_SharedPacked_018:
    PackedSpritePiece 0x9805, 0x0000, -5, -3

PackedSpriteAnimation_SharedPacked_09:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_019, 0x0008
PackedSpriteTiming_SharedPacked_018:
    SpriteWordLoop PackedSpriteAnimation_SharedPacked_09
PackedSpriteFrame_SharedPacked_019:
    PackedSpritePiece 0x9806, 0x0000, -5, -4

PackedSpriteAnimation_SharedPacked_10:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_020, 0x0008
PackedSpriteTiming_SharedPacked_019:
    SpriteWordLoop PackedSpriteAnimation_SharedPacked_10
PackedSpriteFrame_SharedPacked_020:
    PackedSpritePiece 0x8803, 0x0000, -5, -3

PackedSpriteAnimation_SharedPacked_11:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_021, 0x0008
PackedSpriteTiming_SharedPacked_020:
    SpriteWordLoop PackedSpriteAnimation_SharedPacked_11
PackedSpriteFrame_SharedPacked_021:
    PackedSpritePiece 0x8806, 0x0000, -4, -4

PackedSpriteAnimation_SharedPacked_12:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_022, 0x0008
PackedSpriteTiming_SharedPacked_021:
    SpriteWordLoop PackedSpriteAnimation_SharedPacked_12
PackedSpriteFrame_SharedPacked_022:
    PackedSpritePiece 0x8805, 0x0000, -4, -3

PackedSpriteAnimation_SharedPacked_13:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_023, 0x0008
PackedSpriteTiming_SharedPacked_022:
    SpriteWordLoop PackedSpriteAnimation_SharedPacked_13
PackedSpriteFrame_SharedPacked_023:
    PackedSpritePiece 0x8804, 0x0000, -5, -3

PackedSpriteAnimation_SharedPacked_14:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_024, 0x0008
PackedSpriteTiming_SharedPacked_023:
    SpriteWordLoop PackedSpriteAnimation_SharedPacked_14
PackedSpriteFrame_SharedPacked_024:
    PackedSpritePiece 0x9807, 0x0000, -4, -3

PackedSpriteAnimation_SharedPacked_15:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_025, 0x0008
PackedSpriteTiming_SharedPacked_024:
    SpriteWordLoop PackedSpriteAnimation_SharedPacked_15
PackedSpriteFrame_SharedPacked_025:
    PackedSpritePiece 0x8004, 0x0000, -5, -4

PackedSpriteAnimation_SharedPacked_16:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_026, 0x0008
PackedSpriteTiming_SharedPacked_025:
    SpriteWordLoop PackedSpriteAnimation_SharedPacked_16
PackedSpriteFrame_SharedPacked_026:
    PackedSpritePiece 0x8005, 0x0000, -4, -4

PackedSpriteAnimation_SharedPacked_17:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_027, 0x0008
PackedSpriteTiming_SharedPacked_026:
    SpriteWordLoop PackedSpriteAnimation_SharedPacked_17
PackedSpriteFrame_SharedPacked_027:
    PackedSpritePiece 0x8006, 0x0000, -4, -3

PackedSpriteAnimation_SharedPacked_18:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_028, 0x0008
PackedSpriteTiming_SharedPacked_027:
    SpriteWordLoop PackedSpriteAnimation_SharedPacked_18
PackedSpriteFrame_SharedPacked_028:
    PackedSpritePiece 0x800A, 0x0800, -2, 0

PackedSpriteAnimation_SharedPacked_19:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_029, 0x0008
PackedSpriteTiming_SharedPacked_028:
    SpriteWordLoop PackedSpriteAnimation_SharedPacked_19
PackedSpriteFrame_SharedPacked_029:
    PackedSpritePiece 0x800D, 0x0800, -1, 0

PackedSpriteAnimation_SharedPacked_20:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_030, 0x0008
PackedSpriteTiming_SharedPacked_029:
    SpriteWordLoop PackedSpriteAnimation_SharedPacked_20
PackedSpriteFrame_SharedPacked_030:
    PackedSpritePiece 0x8010, 0x0900, -1, 0

PackedSpriteAnimation_SharedPacked_21:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_031, 0x0008
PackedSpriteTiming_SharedPacked_030:
    SpriteWordLoop PackedSpriteAnimation_SharedPacked_21
PackedSpriteFrame_SharedPacked_031:
    PackedSpritePiece 0x8016, 0x0500, -1, 0

PackedSpriteAnimation_SharedPacked_22:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_032, 0x0008
PackedSpriteTiming_SharedPacked_031:
    SpriteWordLoop PackedSpriteAnimation_SharedPacked_22
PackedSpriteFrame_SharedPacked_032:
    PackedSpritePiece 0x801A, 0x0500, -1, 0

PackedSpriteAnimation_SharedPacked_23:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_033, 0x0008
PackedSpriteTiming_SharedPacked_032:
    SpriteWordLoop PackedSpriteAnimation_SharedPacked_23
PackedSpriteFrame_SharedPacked_033:
    PackedSpritePiece 0x801E, 0x0500, -1, 0

PackedSpriteAnimation_SharedPacked_24:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_034, 0x0008
PackedSpriteTiming_SharedPacked_033:
    SpriteWordLoop PackedSpriteAnimation_SharedPacked_24
PackedSpriteFrame_SharedPacked_034:
    PackedSpritePiece 0x8022, 0x0600, -1, 0

PackedSpriteAnimation_SharedPacked_25:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_035, 0x0008
PackedSpriteTiming_SharedPacked_034:
    SpriteWordLoop PackedSpriteAnimation_SharedPacked_25
PackedSpriteFrame_SharedPacked_035:
    PackedSpritePiece 0x8028, 0x0200, -1, 0

PackedSpriteAnimation_SharedPacked_26:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_036, 0x0008
PackedSpriteTiming_SharedPacked_035:
    SpriteWordLoop PackedSpriteAnimation_SharedPacked_26
PackedSpriteFrame_SharedPacked_036:
    PackedSpritePiece 0x882B, 0x0200, -1, -6

PackedSpriteAnimation_SharedPacked_27:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_037, 0x0008
PackedSpriteTiming_SharedPacked_036:
    SpriteWordLoop PackedSpriteAnimation_SharedPacked_27
PackedSpriteFrame_SharedPacked_037:
    PackedSpritePiece 0x8828, 0x0200, -1, -7

PackedSpriteAnimation_SharedPacked_28:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_038, 0x0008
PackedSpriteTiming_SharedPacked_037:
    SpriteWordLoop PackedSpriteAnimation_SharedPacked_28
PackedSpriteFrame_SharedPacked_038:
    PackedSpritePiece 0x8822, 0x0600, -1, -15

PackedSpriteAnimation_SharedPacked_29:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_039, 0x0008
PackedSpriteTiming_SharedPacked_038:
    SpriteWordLoop PackedSpriteAnimation_SharedPacked_29
PackedSpriteFrame_SharedPacked_039:
    PackedSpritePiece 0x881E, 0x0500, -1, -15

PackedSpriteAnimation_SharedPacked_30:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_040, 0x0008
PackedSpriteTiming_SharedPacked_039:
    SpriteWordLoop PackedSpriteAnimation_SharedPacked_30
PackedSpriteFrame_SharedPacked_040:
    PackedSpritePiece 0x881A, 0x0500, -1, -15

PackedSpriteAnimation_SharedPacked_31:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_041, 0x0008
PackedSpriteTiming_SharedPacked_040:
    SpriteWordLoop PackedSpriteAnimation_SharedPacked_31
PackedSpriteFrame_SharedPacked_041:
    PackedSpritePiece 0x8816, 0x0500, -1, -15

PackedSpriteAnimation_SharedPacked_32:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_042, 0x0008
PackedSpriteTiming_SharedPacked_041:
    SpriteWordLoop PackedSpriteAnimation_SharedPacked_32
PackedSpriteFrame_SharedPacked_042:
    PackedSpritePiece 0x8810, 0x0900, -1, -23

PackedSpriteAnimation_SharedPacked_33:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_043, 0x0008
PackedSpriteTiming_SharedPacked_042:
    SpriteWordLoop PackedSpriteAnimation_SharedPacked_33
PackedSpriteFrame_SharedPacked_043:
    PackedSpritePiece 0x880D, 0x0800, -1, -23

PackedSpriteAnimation_SharedPacked_34:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_044, 0x0008
PackedSpriteTiming_SharedPacked_043:
    SpriteWordLoop PackedSpriteAnimation_SharedPacked_34
PackedSpriteFrame_SharedPacked_044:
    PackedSpritePiece 0x880A, 0x0800, -2, -23

PackedSpriteAnimation_SharedPacked_35:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_045, 0x0008
PackedSpriteTiming_SharedPacked_044:
    SpriteWordLoop PackedSpriteAnimation_SharedPacked_35
PackedSpriteFrame_SharedPacked_045:
    PackedSpritePiece 0x980D, 0x0800, -8, -23

PackedSpriteAnimation_SharedPacked_36:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_046, 0x0008
PackedSpriteTiming_SharedPacked_045:
    SpriteWordLoop PackedSpriteAnimation_SharedPacked_36
PackedSpriteFrame_SharedPacked_046:
    PackedSpritePiece 0x9810, 0x0900, -16, -23

PackedSpriteAnimation_SharedPacked_37:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_047, 0x0008
PackedSpriteTiming_SharedPacked_046:
    SpriteWordLoop PackedSpriteAnimation_SharedPacked_37
PackedSpriteFrame_SharedPacked_047:
    PackedSpritePiece 0x9816, 0x0500, -16, -15

PackedSpriteAnimation_SharedPacked_38:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_048, 0x0008
PackedSpriteTiming_SharedPacked_047:
    SpriteWordLoop PackedSpriteAnimation_SharedPacked_38
PackedSpriteFrame_SharedPacked_048:
    PackedSpritePiece 0x981A, 0x0500, -16, -15

PackedSpriteAnimation_SharedPacked_39:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_049, 0x0008
PackedSpriteTiming_SharedPacked_048:
    SpriteWordLoop PackedSpriteAnimation_SharedPacked_39
PackedSpriteFrame_SharedPacked_049:
    PackedSpritePiece 0x981E, 0x0500, -16, -15

PackedSpriteAnimation_SharedPacked_40:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_050, 0x0008
PackedSpriteTiming_SharedPacked_049:
    SpriteWordLoop PackedSpriteAnimation_SharedPacked_40
PackedSpriteFrame_SharedPacked_050:
    PackedSpritePiece 0x9822, 0x0600, -24, -15

PackedSpriteAnimation_SharedPacked_41:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_051, 0x0008
PackedSpriteTiming_SharedPacked_050:
    SpriteWordLoop PackedSpriteAnimation_SharedPacked_41
PackedSpriteFrame_SharedPacked_051:
    PackedSpritePiece 0x9828, 0x0200, -24, -7

PackedSpriteAnimation_SharedPacked_42:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_052, 0x0008
PackedSpriteTiming_SharedPacked_051:
    SpriteWordLoop PackedSpriteAnimation_SharedPacked_42
PackedSpriteFrame_SharedPacked_052:
    PackedSpritePiece 0x982B, 0x0200, -24, -6

PackedSpriteAnimation_SharedPacked_43:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_053, 0x0008
PackedSpriteTiming_SharedPacked_052:
    SpriteWordLoop PackedSpriteAnimation_SharedPacked_43
PackedSpriteFrame_SharedPacked_053:
    PackedSpritePiece 0x9028, 0x0200, -24, 0

PackedSpriteAnimation_SharedPacked_44:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_054, 0x0008
PackedSpriteTiming_SharedPacked_053:
    SpriteWordLoop PackedSpriteAnimation_SharedPacked_44
PackedSpriteFrame_SharedPacked_054:
    PackedSpritePiece 0x9022, 0x0600, -24, 0

PackedSpriteAnimation_SharedPacked_45:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_055, 0x0008
PackedSpriteTiming_SharedPacked_054:
    SpriteWordLoop PackedSpriteAnimation_SharedPacked_45
PackedSpriteFrame_SharedPacked_055:
    PackedSpritePiece 0x901E, 0x0500, -16, 0

PackedSpriteAnimation_SharedPacked_46:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_056, 0x0008
PackedSpriteTiming_SharedPacked_055:
    SpriteWordLoop PackedSpriteAnimation_SharedPacked_46
PackedSpriteFrame_SharedPacked_056:
    PackedSpritePiece 0x901A, 0x0500, -16, 0

PackedSpriteAnimation_SharedPacked_47:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_057, 0x0008
PackedSpriteTiming_SharedPacked_056:
    SpriteWordLoop PackedSpriteAnimation_SharedPacked_47
PackedSpriteFrame_SharedPacked_057:
    PackedSpritePiece 0x9016, 0x0500, -16, 0

PackedSpriteAnimation_SharedPacked_48:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_058, 0x0008
PackedSpriteTiming_SharedPacked_057:
    SpriteWordLoop PackedSpriteAnimation_SharedPacked_48
PackedSpriteFrame_SharedPacked_058:
    PackedSpritePiece 0x9010, 0x0900, -16, 0

PackedSpriteAnimation_SharedPacked_49:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_059, 0x0008
PackedSpriteTiming_SharedPacked_058:
    SpriteWordLoop PackedSpriteAnimation_SharedPacked_49
PackedSpriteFrame_SharedPacked_059:
    PackedSpritePiece 0x900D, 0x0800, -8, 0

PackedSpriteAnimation_SharedPacked_50:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_060, 0x0003
PackedSpriteTiming_SharedPacked_059:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_061, 0x0003
PackedSpriteTiming_SharedPacked_060:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_062, 0x0003
PackedSpriteTiming_SharedPacked_061:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_063, 0x0003
PackedSpriteTiming_SharedPacked_062:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_064, 0x0003
PackedSpriteTiming_SharedPacked_063:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_065, 0x0003
PackedSpriteTiming_SharedPacked_064:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_066, 0x0003
PackedSpriteTiming_SharedPacked_065:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_067, 0x0003
PackedSpriteTiming_SharedPacked_066:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_068, 0x0003
PackedSpriteTiming_SharedPacked_067:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_069, 0x0003
PackedSpriteTiming_SharedPacked_068:
    SpriteWordLoop PackedSpriteAnimation_SharedPacked_50
PackedSpriteFrame_SharedPacked_060:
    PackedSpritePiece 0x8835, 0x0500, -8, -8

PackedSpriteFrame_SharedPacked_061:
    PackedSpritePiece 0x8839, 0x0A00, -12, -12

PackedSpriteFrame_SharedPacked_062:
    PackedSpritePiece 0x8842, 0x0F00, -16, -16

PackedSpriteFrame_SharedPacked_063:
    PackedSpritePiece 0x8852, 0x0F00, -16, -16

PackedSpriteFrame_SharedPacked_064:
    PackedSpritePiece 0x8862, 0x0F00, -16, -16

PackedSpriteFrame_SharedPacked_065:
    PackedSpritePiece 0x8872, 0x0F00, -16, -16

PackedSpriteFrame_SharedPacked_066:
    PackedSpritePiece 0x8882, 0x0F00, -16, -16

PackedSpriteFrame_SharedPacked_067:
    PackedSpritePiece 0x8892, 0x0F00, -16, -16

PackedSpriteFrame_SharedPacked_068:
    PackedSpritePiece 0x88A2, 0x0F00, -16, -16

PackedSpriteFrame_SharedPacked_069:
    PackedSpritePiece 0x88B2, 0x0700, -16, 0

PackedSpriteAnimation_SharedPacked_51:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_070, 0x0003
PackedSpriteTiming_SharedPacked_069:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_071, 0x0003
PackedSpriteTiming_SharedPacked_070:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_072, 0x0003
PackedSpriteTiming_SharedPacked_071:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_073, 0x0002
PackedSpriteTiming_SharedPacked_072:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_072, 0x0001
PackedSpriteTiming_SharedPacked_073:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_074, 0x0002
PackedSpriteTiming_SharedPacked_074:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_072, 0x0001
PackedSpriteTiming_SharedPacked_075:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_075, 0x0002
PackedSpriteTiming_SharedPacked_076:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_076, 0x0003
PackedSpriteTiming_SharedPacked_077:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_077, 0x0003
PackedSpriteTiming_SharedPacked_078:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_078, 0x0003
PackedSpriteTiming_SharedPacked_079:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_079, 0x0003
PackedSpriteTiming_SharedPacked_080:
    SpriteWordLoop PackedSpriteAnimation_SharedPacked_51
PackedSpriteFrame_SharedPacked_070:
    PackedSpritePiece 0x8835, 0x0500, -8, -8

PackedSpriteFrame_SharedPacked_071:
    PackedSpritePiece 0x8839, 0x0A00, -12, -12

PackedSpriteFrame_SharedPacked_072:
    PackedSpritePiece 0x8842, 0x0F00, -16, -16

PackedSpriteFrame_SharedPacked_073:
    PackedSpritePiece 0x8852, 0x0F00, -16, -16

PackedSpriteFrame_SharedPacked_074:
    PackedSpritePiece 0x8862, 0x0F00, -16, -16

PackedSpriteFrame_SharedPacked_075:
    PackedSpritePiece 0x8872, 0x0F00, -16, -16

PackedSpriteFrame_SharedPacked_076:
    PackedSpritePiece 0x8882, 0x0F00, -16, -16

PackedSpriteFrame_SharedPacked_077:
    PackedSpritePiece 0x8892, 0x0F00, -16, -16

PackedSpriteFrame_SharedPacked_078:
    PackedSpritePiece 0x88A2, 0x0F00, -16, -16

PackedSpriteFrame_SharedPacked_079:
    PackedSpritePiece 0x88B2, 0x0700, -16, 0

PackedSpriteAnimation_SharedPacked_52:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_080, 0x0009
PackedSpriteTiming_SharedPacked_081:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_081, 0x0007
PackedSpriteTiming_SharedPacked_082:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_082, 0x0005
PackedSpriteTiming_SharedPacked_083:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_083, 0x0003
PackedSpriteTiming_SharedPacked_084:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_084, 0x0001
PackedSpriteTiming_SharedPacked_085:
    SpriteWordLoop PackedSpriteAnimation_SharedPacked_52
PackedSpriteFrame_SharedPacked_080:
    PackedSpritePiece 0x8835, 0x0500, -8, -8

PackedSpriteFrame_SharedPacked_081:
    PackedSpritePiece 0x88BA, 0x0500, -8, -8

PackedSpriteFrame_SharedPacked_082:
    PackedSpritePiece 0x88BE, 0x0500, -8, -8

PackedSpriteFrame_SharedPacked_083:
    PackedSpritePiece 0x88C2, 0x0500, -8, -8

PackedSpriteFrame_SharedPacked_084:
    PackedSpritePiece 0x88C6, 0x0400, -8, -8

PackedSpriteAnimation_SharedPacked_53:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_085, 0x0004
PackedSpriteTiming_SharedPacked_086:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_086, 0x0004
PackedSpriteTiming_SharedPacked_087:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_087, 0x0004
PackedSpriteTiming_SharedPacked_088:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_088, 0x0004
PackedSpriteTiming_SharedPacked_089:
    SpriteWordLoop PackedSpriteAnimation_SharedPacked_53
PackedSpriteFrame_SharedPacked_085:
    PackedSpritePiece 0xC8C8, 0x0000, -4, -8

PackedSpriteFrame_SharedPacked_086:
    PackedSpritePiece 0xC8C9, 0x0000, -4, -8

PackedSpriteFrame_SharedPacked_087:
    PackedSpritePiece 0xC8CA, 0x0400, -4, -17

PackedSpriteFrame_SharedPacked_088:
    PackedSpritePiece 0xC8CC, 0x0400, -4, -19

BannerImpactEffect_PackedParticleAnimation:
    /* Banner's falling/orbit children initialize word timing and tile base $480. */
    SpriteWordFrame PackedSpriteFrame_SharedPacked_089, 0x0008
PackedSpriteTiming_SharedPacked_090:
    SpriteWordLoop BannerImpactEffect_PackedParticleAnimation
PackedSpriteFrame_SharedPacked_089:
    PackedSpritePiece 0xC8CE, 0x0000, -4, -4

ItemBug_DefaultAnimation:
    /* Item Bug's default/triggered cycles restart their word timer at zero.
     * Base $480 selects common B000 art at tiles $59E..$5BB. */
    SpriteWordFrame PackedSpriteFrame_SharedPacked_090, 0x0002
PackedSpriteTiming_SharedPacked_091:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_091, 0x0002
PackedSpriteTiming_SharedPacked_092:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_090, 0x0002
PackedSpriteTiming_SharedPacked_093:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_091, 0x0002
PackedSpriteTiming_SharedPacked_094:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_090, 0x0002
PackedSpriteTiming_SharedPacked_095:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_091, 0x0002
PackedSpriteTiming_SharedPacked_096:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_090, 0x0002
PackedSpriteTiming_SharedPacked_097:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_091, 0x0002
PackedSpriteTiming_SharedPacked_098:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_092, 0x0002
PackedSpriteTiming_SharedPacked_099:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_093, 0x0002
PackedSpriteTiming_SharedPacked_100:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_092, 0x0002
PackedSpriteTiming_SharedPacked_101:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_093, 0x0002
PackedSpriteTiming_SharedPacked_102:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_092, 0x0002
PackedSpriteTiming_SharedPacked_103:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_093, 0x0002
PackedSpriteTiming_SharedPacked_104:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_092, 0x0002
PackedSpriteTiming_SharedPacked_105:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_093, 0x0002
PackedSpriteTiming_SharedPacked_106:
    SpriteWordLoop ItemBug_DefaultAnimation
PackedSpriteFrame_SharedPacked_090:
    PackedSpritePiece 0x691E, 0x0900, -9, -33
    PackedSpritePiece 0x692A, 0x0900, -8, -8
    PackedSpritePiece 0xE938, 0x0500, -24, 0

PackedSpriteFrame_SharedPacked_091:
    PackedSpritePiece 0x691E, 0x0900, -9, -33
    PackedSpritePiece 0x692A, 0x0900, -8, -8
    PackedSpritePiece 0xE138, 0x0500, -24, -16

PackedSpriteFrame_SharedPacked_092:
    PackedSpritePiece 0x6924, 0x0900, -5, -33
    PackedSpritePiece 0x692A, 0x0900, -8, -8
    PackedSpritePiece 0xE938, 0x0500, -24, 0

PackedSpriteFrame_SharedPacked_093:
    PackedSpritePiece 0x6924, 0x0900, -5, -33
    PackedSpritePiece 0x692A, 0x0900, -8, -8
    PackedSpritePiece 0xE138, 0x0500, -24, -16

ItemBug_TriggeredAnimation:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_094, 0x0002
PackedSpriteTiming_SharedPacked_107:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_095, 0x0002
PackedSpriteTiming_SharedPacked_108:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_094, 0x0002
PackedSpriteTiming_SharedPacked_109:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_095, 0x0002
PackedSpriteTiming_SharedPacked_110:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_094, 0x0002
PackedSpriteTiming_SharedPacked_111:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_095, 0x0002
PackedSpriteTiming_SharedPacked_112:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_094, 0x0002
PackedSpriteTiming_SharedPacked_113:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_095, 0x0002
PackedSpriteTiming_SharedPacked_114:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_096, 0x0002
PackedSpriteTiming_SharedPacked_115:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_097, 0x0002
PackedSpriteTiming_SharedPacked_116:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_096, 0x0002
PackedSpriteTiming_SharedPacked_117:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_097, 0x0002
PackedSpriteTiming_SharedPacked_118:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_096, 0x0002
PackedSpriteTiming_SharedPacked_119:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_097, 0x0002
PackedSpriteTiming_SharedPacked_120:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_096, 0x0002
PackedSpriteTiming_SharedPacked_121:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_097, 0x0002
PackedSpriteTiming_SharedPacked_122:
    SpriteWordLoop ItemBug_TriggeredAnimation
PackedSpriteFrame_SharedPacked_094:
    PackedSpritePiece 0x691E, 0x0900, -9, -33
    PackedSpritePiece 0x6930, 0x0D00, -8, -8
    PackedSpritePiece 0xE938, 0x0500, -24, 0

PackedSpriteFrame_SharedPacked_095:
    PackedSpritePiece 0x691E, 0x0900, -9, -33
    PackedSpritePiece 0x6930, 0x0D00, -8, -8
    PackedSpritePiece 0xE138, 0x0500, -24, -16

PackedSpriteFrame_SharedPacked_096:
    PackedSpritePiece 0x6924, 0x0900, -5, -33
    PackedSpritePiece 0x6930, 0x0D00, -8, -8
    PackedSpritePiece 0xE938, 0x0500, -24, 0

PackedSpriteFrame_SharedPacked_097:
    PackedSpritePiece 0x6924, 0x0900, -5, -33
    PackedSpritePiece 0x6930, 0x0D00, -8, -8
    PackedSpritePiece 0xE138, 0x0500, -24, -16

PackedSpriteAnimation_SharedPacked_54:
    /* Three private cycles share poses with the separate unrooted hold streams.
     * Repetition remains physical data, not aliases or factored timing. */
    SpriteWordFrame PackedSpriteFrame_SharedPacked_098, 0x0006
PackedSpriteTiming_SharedPacked_123:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_099, 0x0006
PackedSpriteTiming_SharedPacked_124:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_100, 0x0006
PackedSpriteTiming_SharedPacked_125:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_101, 0x0006
PackedSpriteTiming_SharedPacked_126:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_102, 0x0006
PackedSpriteTiming_SharedPacked_127:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_103, 0x0006
PackedSpriteTiming_SharedPacked_128:
    SpriteWordLoop PackedSpriteAnimation_SharedPacked_54
PackedSpriteFrame_SharedPacked_098:
    PackedSpritePiece 0x88CF, 0x0000, -4, -4

PackedSpriteFrame_SharedPacked_099:
    PackedSpritePiece 0x88D0, 0x0500, -8, -8

PackedSpriteFrame_SharedPacked_100:
    PackedSpritePiece 0x80D0, 0x0500, -8, -8

PackedSpriteFrame_SharedPacked_101:
    PackedSpritePiece 0x88DD, 0x0500, -8, -8

PackedSpriteFrame_SharedPacked_102:
    PackedSpritePiece 0x88E1, 0x0500, -8, -8

PackedSpriteFrame_SharedPacked_103:
    PackedSpritePiece 0x80E1, 0x0500, -8, -8

PackedSpriteAnimation_SharedPacked_55:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_104, 0x0006
PackedSpriteTiming_SharedPacked_129:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_105, 0x0005
PackedSpriteTiming_SharedPacked_130:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_106, 0x0004
PackedSpriteTiming_SharedPacked_131:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_107, 0x0004
PackedSpriteTiming_SharedPacked_132:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_108, 0x0004
PackedSpriteTiming_SharedPacked_133:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_105, 0x0004
PackedSpriteTiming_SharedPacked_134:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_106, 0x0005
PackedSpriteTiming_SharedPacked_135:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_109, 0x0006
PackedSpriteTiming_SharedPacked_136:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_110, 0x0006
PackedSpriteTiming_SharedPacked_137:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_111, 0x0005
PackedSpriteTiming_SharedPacked_138:
    SpriteWordLoop PackedSpriteAnimation_SharedPacked_55
PackedSpriteFrame_SharedPacked_104:
    PackedSpritePiece 0x88CF, 0x0000, -4, -4

PackedSpriteFrame_SharedPacked_105:
    PackedSpritePiece 0x88D0, 0x0500, -8, -8

PackedSpriteFrame_SharedPacked_106:
    PackedSpritePiece 0x80D0, 0x0500, -8, -8

PackedSpriteFrame_SharedPacked_107:
    PackedSpritePiece 0x88D4, 0x0A00, -12, -12

PackedSpriteFrame_SharedPacked_108:
    PackedSpritePiece 0x98D4, 0x0A00, -12, -12

PackedSpriteFrame_SharedPacked_109:
    PackedSpritePiece 0x88DD, 0x0500, -8, -8

PackedSpriteFrame_SharedPacked_110:
    PackedSpritePiece 0x88E1, 0x0500, -8, -8

PackedSpriteFrame_SharedPacked_111:
    PackedSpritePiece 0x80E1, 0x0500, -8, -8

PackedSpriteAnimation_SharedPacked_56:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_112, 0x0006
PackedSpriteTiming_SharedPacked_139:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_113, 0x0006
PackedSpriteTiming_SharedPacked_140:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_114, 0x0006
PackedSpriteTiming_SharedPacked_141:
    SpriteWordLoop PackedSpriteAnimation_SharedPacked_56
PackedSpriteFrame_SharedPacked_112:
    PackedSpritePiece 0x88E5, 0x0000, -4, -4

PackedSpriteFrame_SharedPacked_113:
    PackedSpritePiece 0x88E6, 0x0000, -4, -4

PackedSpriteFrame_SharedPacked_114:
    PackedSpritePiece 0x88E7, 0x0000, -4, -4

PackedSpriteAnimation_SharedPacked_57:
    /* Private cycles below also supply the public AirborneTerrainEffect poses. */
    SpriteWordFrame PackedSpriteFrame_SharedPacked_115, 0x0007
PackedSpriteTiming_SharedPacked_142:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_116, 0x0007
PackedSpriteTiming_SharedPacked_143:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_117, 0x0007
PackedSpriteTiming_SharedPacked_144:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_118, 0x0007
PackedSpriteTiming_SharedPacked_145:
    SpriteWordLoop PackedSpriteAnimation_SharedPacked_57
PackedSpriteFrame_SharedPacked_115:
    PackedSpritePiece 0x88E8, 0x0000, -4, -4

PackedSpriteFrame_SharedPacked_116:
    PackedSpritePiece 0x88E9, 0x0000, -4, -4

PackedSpriteFrame_SharedPacked_117:
    PackedSpritePiece 0x98E9, 0x0000, -4, -4

PackedSpriteFrame_SharedPacked_118:
    PackedSpritePiece 0x98E8, 0x0000, -4, -4

PackedSpriteAnimation_SharedPacked_58:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_119, 0x0007
PackedSpriteTiming_SharedPacked_146:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_120, 0x0007
PackedSpriteTiming_SharedPacked_147:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_121, 0x0007
PackedSpriteTiming_SharedPacked_148:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_122, 0x0007
PackedSpriteTiming_SharedPacked_149:
    SpriteWordLoop PackedSpriteAnimation_SharedPacked_58
PackedSpriteFrame_SharedPacked_119:
    PackedSpritePiece 0x88EA, 0x0500, -8, -8

PackedSpriteFrame_SharedPacked_120:
    PackedSpritePiece 0x88EE, 0x0500, -8, -8

PackedSpriteFrame_SharedPacked_121:
    PackedSpritePiece 0x98EE, 0x0500, -8, -8

PackedSpriteFrame_SharedPacked_122:
    PackedSpritePiece 0x98EA, 0x0500, -8, -8

PackedSpriteAnimation_SharedPacked_59:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_123, 0x0007
PackedSpriteTiming_SharedPacked_150:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_124, 0x0007
PackedSpriteTiming_SharedPacked_151:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_125, 0x0007
PackedSpriteTiming_SharedPacked_152:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_126, 0x0007
PackedSpriteTiming_SharedPacked_153:
    SpriteWordLoop PackedSpriteAnimation_SharedPacked_59
PackedSpriteFrame_SharedPacked_123:
    PackedSpritePiece 0x88F2, 0x0A00, -12, -12

PackedSpriteFrame_SharedPacked_124:
    PackedSpritePiece 0x88FB, 0x0A00, -12, -12

PackedSpriteFrame_SharedPacked_125:
    PackedSpritePiece 0x98FB, 0x0A00, -12, -12

PackedSpriteFrame_SharedPacked_126:
    PackedSpritePiece 0x98F2, 0x0A00, -12, -12

PackedSpriteAnimation_SharedPacked_60:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_127, 0x0003
PackedSpriteTiming_SharedPacked_154:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_128, 0x0003
PackedSpriteTiming_SharedPacked_155:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_129, 0x0003
PackedSpriteTiming_SharedPacked_156:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_130, 0x0003
PackedSpriteTiming_SharedPacked_157:
    SpriteWordLoop PackedSpriteAnimation_SharedPacked_60
PackedSpriteFrame_SharedPacked_127:
    PackedSpritePiece 0x882E, 0x0000, -4, -4

PackedSpriteFrame_SharedPacked_128:
    PackedSpritePiece 0x882F, 0x0000, -4, -4

PackedSpriteFrame_SharedPacked_129:
    PackedSpritePiece 0x8830, 0x0000, -4, -4

PackedSpriteFrame_SharedPacked_130:
    PackedSpritePiece 0x8831, 0x0000, -4, -4

PackedSpriteAnimation_SharedPacked_61:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_131, 0x0003
PackedSpriteTiming_SharedPacked_158:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_132, 0x0003
PackedSpriteTiming_SharedPacked_159:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_133, 0x0003
PackedSpriteTiming_SharedPacked_160:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_134, 0x0003
PackedSpriteTiming_SharedPacked_161:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_135, 0x0003
PackedSpriteTiming_SharedPacked_162:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_136, 0x0003
PackedSpriteTiming_SharedPacked_163:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_137, 0x0003
PackedSpriteTiming_SharedPacked_164:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_138, 0x0003
PackedSpriteTiming_SharedPacked_165:
    SpriteWordLoop PackedSpriteAnimation_SharedPacked_61
PackedSpriteFrame_SharedPacked_131:
    PackedSpritePiece 0x8033, 0x0000, -4, -4

PackedSpriteFrame_SharedPacked_132:
    PackedSpritePiece 0x9032, 0x0000, -4, -4

PackedSpriteFrame_SharedPacked_133:
    PackedSpritePiece 0x8834, 0x0000, -4, -4

PackedSpriteFrame_SharedPacked_134:
    PackedSpritePiece 0x9832, 0x0000, -4, -4

PackedSpriteFrame_SharedPacked_135:
    PackedSpritePiece 0x8833, 0x0000, -4, -4

PackedSpriteFrame_SharedPacked_136:
    PackedSpritePiece 0x8832, 0x0000, -4, -4

PackedSpriteFrame_SharedPacked_137:
    PackedSpritePiece 0x9834, 0x0000, -4, -4

PackedSpriteFrame_SharedPacked_138:
    PackedSpritePiece 0x8032, 0x0000, -4, -4

PackedSpriteAnimation_SharedPacked_62:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_139, 0x0008
PackedSpriteTiming_SharedPacked_166:
    SpriteWordLoop PackedSpriteAnimation_SharedPacked_62
PackedSpriteFrame_SharedPacked_139:
    PackedSpritePiece 0x880A, 0x0800, -2, -14

PackedSpriteAnimation_SharedPacked_63:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_140, 0x0008
PackedSpriteTiming_SharedPacked_167:
    SpriteWordLoop PackedSpriteAnimation_SharedPacked_63
PackedSpriteFrame_SharedPacked_140:
    PackedSpritePiece 0x800D, 0x0800, -3, -8

PackedSpriteAnimation_SharedPacked_64:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_141, 0x0008
PackedSpriteTiming_SharedPacked_168:
    SpriteWordLoop PackedSpriteAnimation_SharedPacked_64
PackedSpriteFrame_SharedPacked_141:
    PackedSpritePiece 0x8010, 0x0900, -5, -8

PackedSpriteAnimation_SharedPacked_65:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_142, 0x0008
PackedSpriteTiming_SharedPacked_169:
    SpriteWordLoop PackedSpriteAnimation_SharedPacked_65
PackedSpriteFrame_SharedPacked_142:
    PackedSpritePiece 0x8016, 0x0500, -7, -7

PackedSpriteAnimation_SharedPacked_66:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_143, 0x0008
PackedSpriteTiming_SharedPacked_170:
    SpriteWordLoop PackedSpriteAnimation_SharedPacked_66
PackedSpriteFrame_SharedPacked_143:
    PackedSpritePiece 0x801A, 0x0500, -8, -7

PackedSpriteAnimation_SharedPacked_67:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_144, 0x0008
PackedSpriteTiming_SharedPacked_171:
    SpriteWordLoop PackedSpriteAnimation_SharedPacked_67
PackedSpriteFrame_SharedPacked_144:
    PackedSpritePiece 0x801E, 0x0500, -8, -6

PackedSpriteAnimation_SharedPacked_68:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_145, 0x0008
PackedSpriteTiming_SharedPacked_172:
    SpriteWordLoop PackedSpriteAnimation_SharedPacked_68
PackedSpriteFrame_SharedPacked_145:
    PackedSpritePiece 0x8022, 0x0600, -9, -4

PackedSpriteAnimation_SharedPacked_69:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_146, 0x0008
PackedSpriteTiming_SharedPacked_173:
    SpriteWordLoop PackedSpriteAnimation_SharedPacked_69
PackedSpriteFrame_SharedPacked_146:
    PackedSpritePiece 0x8028, 0x0200, -9, -2

PackedSpriteAnimation_SharedPacked_70:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_147, 0x0008
PackedSpriteTiming_SharedPacked_174:
    SpriteWordLoop PackedSpriteAnimation_SharedPacked_70
PackedSpriteFrame_SharedPacked_147:
    PackedSpritePiece 0x882B, 0x0200, -10, -6

PackedSpriteAnimation_SharedPacked_71:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_148, 0x0008
PackedSpriteTiming_SharedPacked_175:
    SpriteWordLoop PackedSpriteAnimation_SharedPacked_71
PackedSpriteFrame_SharedPacked_148:
    PackedSpritePiece 0x8828, 0x0200, -9, -5

PackedSpriteAnimation_SharedPacked_72:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_149, 0x0008
PackedSpriteTiming_SharedPacked_176:
    SpriteWordLoop PackedSpriteAnimation_SharedPacked_72
PackedSpriteFrame_SharedPacked_149:
    PackedSpritePiece 0x8822, 0x0600, -9, -11

PackedSpriteAnimation_SharedPacked_73:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_150, 0x0008
PackedSpriteTiming_SharedPacked_177:
    SpriteWordLoop PackedSpriteAnimation_SharedPacked_73
PackedSpriteFrame_SharedPacked_150:
    PackedSpritePiece 0x881E, 0x0500, -9, -9

PackedSpriteAnimation_SharedPacked_74:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_151, 0x0008
PackedSpriteTiming_SharedPacked_178:
    SpriteWordLoop PackedSpriteAnimation_SharedPacked_74
PackedSpriteFrame_SharedPacked_151:
    PackedSpritePiece 0x881A, 0x0500, -8, -8

PackedSpriteAnimation_SharedPacked_75:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_152, 0x0008
PackedSpriteTiming_SharedPacked_179:
    SpriteWordLoop PackedSpriteAnimation_SharedPacked_75
PackedSpriteFrame_SharedPacked_152:
    PackedSpritePiece 0x8816, 0x0500, -7, -8

PackedSpriteAnimation_SharedPacked_76:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_153, 0x0008
PackedSpriteTiming_SharedPacked_180:
    SpriteWordLoop PackedSpriteAnimation_SharedPacked_76
PackedSpriteFrame_SharedPacked_153:
    PackedSpritePiece 0x8810, 0x0900, -5, -15

PackedSpriteAnimation_SharedPacked_77:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_154, 0x0008
PackedSpriteTiming_SharedPacked_181:
    SpriteWordLoop PackedSpriteAnimation_SharedPacked_77
PackedSpriteFrame_SharedPacked_154:
    PackedSpritePiece 0x880D, 0x0800, -3, -15

PackedSpriteAnimation_SharedPacked_78:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_155, 0x0008
PackedSpriteTiming_SharedPacked_182:
    SpriteWordLoop PackedSpriteAnimation_SharedPacked_78
PackedSpriteFrame_SharedPacked_155:
    PackedSpritePiece 0xE93C, 0x0500, -8, -8

PackedSpriteAnimation_SharedPacked_79:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_156, 0x0002
PackedSpriteTiming_SharedPacked_183:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_157, 0x0003
PackedSpriteTiming_SharedPacked_184:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_158, 0x0004
PackedSpriteTiming_SharedPacked_185:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_159, 0x0006
PackedSpriteTiming_SharedPacked_186:
    SpriteWordLoop PackedSpriteAnimation_SharedPacked_79
PackedSpriteFrame_SharedPacked_156:
    PackedSpritePiece 0x8904, 0x0500, -8, -8

PackedSpriteFrame_SharedPacked_157:
    PackedSpritePiece 0x8908, 0x0500, -8, -8

PackedSpriteFrame_SharedPacked_158:
    PackedSpritePiece 0x890C, 0x0A00, -12, -12

PackedSpriteFrame_SharedPacked_159:
    PackedSpritePiece 0x8915, 0x0A00, -12, -12

ImpactDamageSprite_PackedAnimation:
    /* Unrooted loader seeds $6480 OR banner work $808A and retains D0 timer.
     * Do not assume a zero timer, pure base $480, or a repaired phase advance. */
    SpriteWordFrame PackedSpriteFrame_SharedPacked_160, 0x0008
PackedSpriteTiming_SharedPacked_187:
    SpriteWordLoop ImpactDamageSprite_PackedAnimation
PackedSpriteFrame_SharedPacked_160:
    PackedSpritePiece 0x8000, 0x0500, -8, -8

PackedSpriteAnimation_SharedPacked_80:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_161, 0x0008
PackedSpriteTiming_SharedPacked_188:
    SpriteWordLoop PackedSpriteAnimation_SharedPacked_80
PackedSpriteFrame_SharedPacked_161:
    PackedSpritePiece 0x8004, 0x0500, -8, -8

PackedSpriteAnimation_SharedPacked_81:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_162, 0x0008
PackedSpriteTiming_SharedPacked_189:
    SpriteWordLoop PackedSpriteAnimation_SharedPacked_81
PackedSpriteFrame_SharedPacked_162:
    PackedSpritePiece 0x8008, 0x0500, -8, -8

PackedSpriteAnimation_SharedPacked_82:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_163, 0x0008
PackedSpriteTiming_SharedPacked_190:
    SpriteWordLoop PackedSpriteAnimation_SharedPacked_82
PackedSpriteFrame_SharedPacked_163:
    PackedSpritePiece 0x800C, 0x0500, -8, -8
