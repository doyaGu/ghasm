/* Authoritative GNU as data module. */
/* MODULE OWNERSHIP */
/* @module shared_packed_sprite_timing_and_frame_data $0E0806 $0E0A20 */
/* @region structured_data shared_packed_timing_stream_a $0E0806 $0E0822 */
/* @region structured_data shared_packed_timing_stream_b $0E0822 $0E084E */
/* @region structured_data shared_packed_timing_stream_c $0E084E $0E085E */
/* @region structured_data airborne_terrain_packed_anim $0E085E $0E0882 */
/* @region structured_data airborne_launch_throw_pose $0E0882 $0E0896 */
/* @region structured_data airborne_launch_throw_pose_mirrored $0E0896 $0E08AE */
/* @region structured_data cached_sprite_timing_stream_a $0E08AE $0E08C2 */
/* @region structured_data cached_sprite_timing_stream_b $0E08C2 $0E08DA */
/* @region structured_data approach_guide_packed_anim $0E08DA $0E08EE */
/* @region structured_data shared_packed_timing_frame_pool $0E08EE $0E0A20 */
/* END MODULE OWNERSHIP */
/* @external PackedSpriteFrame_SharedPacked_098 $0E1134 */
/* @external PackedSpriteFrame_SharedPacked_099 $0E113A */
/* @external PackedSpriteFrame_SharedPacked_100 $0E1140 */
/* @external PackedSpriteFrame_SharedPacked_101 $0E1146 */
/* @external PackedSpriteFrame_SharedPacked_102 $0E114C */
/* @external PackedSpriteFrame_SharedPacked_103 $0E1152 */
/* @external PackedSpriteFrame_SharedPacked_104 $0E1184 */
/* @external PackedSpriteFrame_SharedPacked_105 $0E118A */
/* @external PackedSpriteFrame_SharedPacked_106 $0E1190 */
/* @external PackedSpriteFrame_SharedPacked_107 $0E1196 */
/* @external PackedSpriteFrame_SharedPacked_108 $0E119C */
/* @external PackedSpriteFrame_SharedPacked_109 $0E11A2 */
/* @external PackedSpriteFrame_SharedPacked_110 $0E11A8 */
/* @external PackedSpriteFrame_SharedPacked_111 $0E11AE */
/* @external PackedSpriteFrame_SharedPacked_112 $0E11C4 */
/* @external PackedSpriteFrame_SharedPacked_113 $0E11CA */
/* @external PackedSpriteFrame_SharedPacked_114 $0E11D0 */
/* @external PackedSpriteFrame_SharedPacked_116 $0E11F0 */
/* @external PackedSpriteFrame_SharedPacked_117 $0E11F6 */
/* @external PackedSpriteFrame_SharedPacked_122 $0E1228 */
/* @external PackedSpriteFrame_SharedPacked_119 $0E1216 */
/* @external PackedSpriteFrame_SharedPacked_120 $0E121C */
/* @external PackedSpriteFrame_SharedPacked_125 $0E124E */
/* @external PackedSpriteFrame_SharedPacked_126 $0E1254 */
/* @external PackedSpriteFrame_SharedPacked_123 $0E1242 */
/* @external PackedSpriteFrame_PackedBankA_079 $0E004E */
/* @external PackedSpriteFrame_PackedBankA_009 $0DF3CC */
/* @external PackedSpriteFrame_PackedBankA_075 $0DFF56 */
/* @external PackedSpriteFrame_PackedBankA_077 $0E0012 */
/* @external PackedSpriteFrame_PackedBankA_054 $0DFC22 */
/* @external PackedSpriteFrame_UndergroundMineEncounterScheduler_03 $0DFFD6 */
/* @external PackedSpriteFrame_MeleeGrabEnemyController_02 $0DF4B4 */
/* @external PackedSpriteFrame_PackedBankA_132 $0DF4CC */
/* @external PackedSpriteFrame_PackedBankA_133 $0DF4E4 */
/* @external SpriteMappingFrame_SharedCached_734 $0DEA90 */
/* @external SpriteMappingFrame_SharedCached_651 $0DDAAC */
/* @external SpriteMappingFrame_SharedCached_726 $0DE958 */
/* @external SpriteMappingFrame_SharedCached_732 $0DEA44 */
/* @external SpriteMappingFrame_SharedCached_705 $0DE548 */
/* @external SpriteMappingFrame_SharedCached_730 $0DE9F8 */
/* @external SpriteMappingFrame_SharedCached_659 $0DDBD4 */
/* @external SpriteMappingFrame_SharedCached_660 $0DDBF4 */
/* @external SpriteMappingFrame_SharedCached_661 $0DDC14 */
/* @external PackedSpriteFrame_PackedBankA_010 $0DF3E4 */
/* @external PackedSpriteFrame_PackedBankA_011 $0DF3FC */
/* @external PackedSpriteFrame_PackedBankA_012 $0DF414 */

/*
 * Shared selector streams and ten direct packed-sprite frames.
 *
 * The nine streams use four-byte row-relative frame/duration declarations.
 * Four public streams feed the active-list word-timed packed renderer.
 * The first three private streams also select six-byte packed frames, but no
 * source-closed caller is known. The two private streams at $0E08AE/$0E08C2
 * instead select eight-byte cached frames; their record pool and timer mode
 * remain unproven. Their format names do not assert runtime reachability.
 *
 * Word timing holds on negative duration: $FFFF holds, $00FF lasts 255 ticks.
 * Zero-duration rows redirect once, including the two interior loop entries;
 * they are not frame rows or valid constructor starts. Pause stops a positive
 * countdown, not an initial zero-timer load. Hidden timed records still advance.
 *
 * Direct packed pieces are attributes/final.w, size/link.w, signed Y.b/X.b.
 * Bit 15 ends a frame. Output XORs the record's upper attribute bits, then
 * adds its low eleven-bit tile base as a full-word operation.
 * Callers supply resident/common tiles, finale A800 output or projection tiles.
 * Selection does not upload art: resource lifetime and tile base belong to the
 * constructor/scene, not this bank. Unknown streams retain structural names.
 */

    .section .rom.shared_packed_sprite_timing_and_frame_data,"a",@progbits
    .include "../../gnu/sprite_formats.inc"
    .extern PackedSpriteFrame_SharedPacked_098
    .extern PackedSpriteFrame_SharedPacked_099
    .extern PackedSpriteFrame_SharedPacked_100
    .extern PackedSpriteFrame_SharedPacked_101
    .extern PackedSpriteFrame_SharedPacked_102
    .extern PackedSpriteFrame_SharedPacked_103
    .extern PackedSpriteFrame_SharedPacked_104
    .extern PackedSpriteFrame_SharedPacked_105
    .extern PackedSpriteFrame_SharedPacked_106
    .extern PackedSpriteFrame_SharedPacked_107
    .extern PackedSpriteFrame_SharedPacked_108
    .extern PackedSpriteFrame_SharedPacked_109
    .extern PackedSpriteFrame_SharedPacked_110
    .extern PackedSpriteFrame_SharedPacked_111
    .extern PackedSpriteFrame_SharedPacked_112
    .extern PackedSpriteFrame_SharedPacked_113
    .extern PackedSpriteFrame_SharedPacked_114
    .extern PackedSpriteFrame_SharedPacked_116
    .extern PackedSpriteFrame_SharedPacked_117
    .extern PackedSpriteFrame_SharedPacked_122
    .extern PackedSpriteFrame_SharedPacked_119
    .extern PackedSpriteFrame_SharedPacked_120
    .extern PackedSpriteFrame_SharedPacked_125
    .extern PackedSpriteFrame_SharedPacked_126
    .extern PackedSpriteFrame_SharedPacked_123
    .extern PackedSpriteFrame_PackedBankA_079
    .extern PackedSpriteFrame_PackedBankA_009
    .extern PackedSpriteFrame_PackedBankA_075
    .extern PackedSpriteFrame_PackedBankA_077
    .extern PackedSpriteFrame_PackedBankA_054
    .extern PackedSpriteFrame_UndergroundMineEncounterScheduler_03
    .extern PackedSpriteFrame_MeleeGrabEnemyController_02
    .extern PackedSpriteFrame_PackedBankA_132
    .extern PackedSpriteFrame_PackedBankA_133
    .extern SpriteMappingFrame_SharedCached_734
    .extern SpriteMappingFrame_SharedCached_651
    .extern SpriteMappingFrame_SharedCached_726
    .extern SpriteMappingFrame_SharedCached_732
    .extern SpriteMappingFrame_SharedCached_705
    .extern SpriteMappingFrame_SharedCached_730
    .extern SpriteMappingFrame_SharedCached_659
    .extern SpriteMappingFrame_SharedCached_660
    .extern SpriteMappingFrame_SharedCached_661
    .extern PackedSpriteFrame_PackedBankA_010
    .extern PackedSpriteFrame_PackedBankA_011
    .extern PackedSpriteFrame_PackedBankA_012

    .global AirborneTerrainEffect_PackedAnimation
    .global AirborneLaunch_ThrowPose
    .global AirborneLaunch_ThrowPoseMirrored
    .global MultiPartFormation_ApproachGuide_PackedAnimation
    .global PackedSpriteFrame_UndergroundMineEncounterScheduler_12
    .global PackedSpriteFrame_SevenForceController_01
    .global PackedSpriteFrame_FlyingBattleshipFinaleEffects_01
    .global PackedSpriteFrame_FlyingBattleshipFinaleController_01
    .global PackedSpriteFrame_FlyingBattleshipFinaleController_02
    .global PackedSpriteFrame_FlyingBattleshipFinaleController_03
    .global PackedSpriteFrame_ArenaPatternSequenceAndDirector_01
    .global PackedSpriteFrame_SharedPackedTiming_01
    .global PackedSpriteFrame_AngleFollowSceneAndProjectileControllers_02
    .global PackedSpriteFrame_AngleFollowSceneAndProjectileControllers_01

PackedSpriteTimingStream_SharedPackedTiming_01:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_098, 0x0006
    SpriteWordFrame PackedSpriteFrame_SharedPacked_099, 0x0006
    SpriteWordFrame PackedSpriteFrame_SharedPacked_100, 0x0006
    SpriteWordFrame PackedSpriteFrame_SharedPacked_101, 0x0006
    SpriteWordFrame PackedSpriteFrame_SharedPacked_102, 0x0006
    SpriteWordFrame PackedSpriteFrame_SharedPacked_103, 0x0006
    SpriteWordHold PackedSpriteFrame_SharedPacked_103

PackedSpriteTimingStream_SharedPackedTiming_02:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_104, 0x0006
    SpriteWordFrame PackedSpriteFrame_SharedPacked_105, 0x0005
    SpriteWordFrame PackedSpriteFrame_SharedPacked_106, 0x0004
    SpriteWordFrame PackedSpriteFrame_SharedPacked_107, 0x0004
    SpriteWordFrame PackedSpriteFrame_SharedPacked_108, 0x0004
    SpriteWordFrame PackedSpriteFrame_SharedPacked_105, 0x0004
    SpriteWordFrame PackedSpriteFrame_SharedPacked_106, 0x0005
    SpriteWordFrame PackedSpriteFrame_SharedPacked_109, 0x0006
    SpriteWordFrame PackedSpriteFrame_SharedPacked_110, 0x0006
    SpriteWordFrame PackedSpriteFrame_SharedPacked_111, 0x0005
    SpriteWordHold PackedSpriteFrame_SharedPacked_111

PackedSpriteTimingStream_SharedPackedTiming_03:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_112, 0x0006
    SpriteWordFrame PackedSpriteFrame_SharedPacked_113, 0x0006
    SpriteWordFrame PackedSpriteFrame_SharedPacked_114, 0x0006
    SpriteWordHold PackedSpriteFrame_SharedPacked_114

AirborneTerrainEffect_PackedAnimation:
    SpriteWordFrame PackedSpriteFrame_SharedPacked_116, 0x0003
    SpriteWordFrame PackedSpriteFrame_SharedPacked_117, 0x0003
    SpriteWordFrame PackedSpriteFrame_SharedPacked_122, 0x0003
    SpriteWordFrame PackedSpriteFrame_SharedPacked_119, 0x0003
    SpriteWordFrame PackedSpriteFrame_SharedPacked_120, 0x0003
    SpriteWordFrame PackedSpriteFrame_SharedPacked_125, 0x0003
    SpriteWordFrame PackedSpriteFrame_SharedPacked_126, 0x0003
    SpriteWordFrame PackedSpriteFrame_SharedPacked_123, 0x0003
    SpriteWordHold PackedSpriteFrame_SharedPacked_123

AirborneLaunch_ThrowPose:
    SpriteWordFrame PackedSpriteFrame_PackedBankA_079, 0x0004
    SpriteWordFrame PackedSpriteFrame_PackedBankA_009, 0x0004
    SpriteWordFrame PackedSpriteFrame_PackedBankA_075, 0x000A
    SpriteWordFrame PackedSpriteFrame_PackedBankA_077, 0x00FF
    SpriteWordLoop AirborneLaunch_ThrowPose

AirborneLaunch_ThrowPoseMirrored:
    SpriteWordFrame PackedSpriteFrame_PackedBankA_054, 0x0004
    SpriteWordFrame PackedSpriteFrame_UndergroundMineEncounterScheduler_03, 0x0004
PackedSpriteTimingRow:
    SpriteWordFrame PackedSpriteFrame_MeleeGrabEnemyController_02, 0x0006
    SpriteWordFrame PackedSpriteFrame_PackedBankA_132, 0x0006
    SpriteWordFrame PackedSpriteFrame_PackedBankA_133, 0x0006
    SpriteWordLoop PackedSpriteTimingRow

CachedSpriteTimingStream_01:
    SpriteWordFrame SpriteMappingFrame_SharedCached_734, 0x0004
    SpriteWordFrame SpriteMappingFrame_SharedCached_651, 0x0004
    SpriteWordFrame SpriteMappingFrame_SharedCached_726, 0x000A
    SpriteWordFrame SpriteMappingFrame_SharedCached_732, 0x00FF
    SpriteWordLoop CachedSpriteTimingStream_01

CachedSpriteTimingStream_02:
    SpriteWordFrame SpriteMappingFrame_SharedCached_705, 0x0004
    SpriteWordFrame SpriteMappingFrame_SharedCached_730, 0x0004
CachedSpriteTimingRow:
    SpriteWordFrame SpriteMappingFrame_SharedCached_659, 0x0006
    SpriteWordFrame SpriteMappingFrame_SharedCached_660, 0x0006
    SpriteWordFrame SpriteMappingFrame_SharedCached_661, 0x0006
    SpriteWordLoop CachedSpriteTimingRow

MultiPartFormation_ApproachGuide_PackedAnimation:
    SpriteWordFrame PackedSpriteFrame_PackedBankA_009, 0x0002
    SpriteWordFrame PackedSpriteFrame_PackedBankA_010, 0x0002
    SpriteWordFrame PackedSpriteFrame_PackedBankA_011, 0x0002
    SpriteWordFrame PackedSpriteFrame_PackedBankA_012, 0x0002
    SpriteWordLoop MultiPartFormation_ApproachGuide_PackedAnimation

PackedSpriteFrame_UndergroundMineEncounterScheduler_12:
    /* Mine fixed linked display: base $480, resident common tiles at $9000. */
    PackedSpritePiece 0x601A, 0x0500, -8, 56
    PackedSpritePiece 0x081A, 0x0500, -8, 40
    PackedSpritePiece 0x601A, 0x0500, -8, 24
    PackedSpritePiece 0x081A, 0x0500, -8, 8
    PackedSpritePiece 0x601A, 0x0500, -8, -8
    PackedSpritePiece 0x081A, 0x0500, -8, -24
    PackedSpritePiece 0x601A, 0x0500, -8, -40
    PackedSpritePiece 0x081A, 0x0500, -8, -56
    PackedSpritePiece 0xE01A, 0x0500, -8, -72

PackedSpriteFrame_SevenForceController_01:
    /* Seven Force corners: base $200 plus corner flips, editable Set A. */
    PackedSpritePiece 0x6860, 0x0100, -8, 0
    PackedSpritePiece 0xE864, 0x0100, -8, -8

PackedSpriteFrame_FlyingBattleshipFinaleEffects_01:
    /* Orange charge afterimage: base $6C0 reuses A800's cached $0BFBFE pose.
     * No private upload or tile snapshot; SAT/cache exhaustion is not repaired. */
    PackedSpritePiece 0x6000, 0x0D00, -9, -5
    PackedSpritePiece 0x6808, 0x0400, -8, -15
    PackedSpritePiece 0x680A, 0x0900, -19, -4
    PackedSpritePiece 0x6810, 0x0E00, 4, -15
    PackedSpritePiece 0x601C, 0x0F00, -18, -5
    PackedSpritePiece 0xE82C, 0x0A00, -24, -16

PackedSpriteFrame_FlyingBattleshipFinaleController_01:
    /* Finale projection proxy: seven repeats of the eight tiles at $28E. */
    PackedSpritePiece 0x0000, 0x0700, -96, -16
    PackedSpritePiece 0x0800, 0x0700, -64, -16
    PackedSpritePiece 0x0800, 0x0700, -32, -16
    PackedSpritePiece 0x0800, 0x0700, 0, -16
    PackedSpritePiece 0x0800, 0x0700, 32, -16
    PackedSpritePiece 0x0000, 0x0700, 64, -16
    PackedSpritePiece 0x8800, 0x0700, 96, -16

PackedSpriteFrame_FlyingBattleshipFinaleController_02:
    /* Orange defeat pair: the 39-tile finale transition load at $300. */
    PackedSpritePiece 0x6300, 0x0E00, 0, 0
    PackedSpritePiece 0x630C, 0x0200, 0, 32
    PackedSpritePiece 0x630F, 0x0000, -8, 8
    PackedSpritePiece 0xE310, 0x0500, -16, 24

PackedSpriteFrame_FlyingBattleshipFinaleController_03:
    PackedSpritePiece 0x6314, 0x0E00, 0, 0
    PackedSpritePiece 0x6320, 0x0200, 0, 32
    PackedSpritePiece 0x6323, 0x0100, -16, 8
    PackedSpritePiece 0xE325, 0x0400, -8, 24

PackedSpriteFrame_ArenaPatternSequenceAndDirector_01:
    /* Arena bodies/projectiles below use the resident common $6000 tiles. */
    PackedSpritePiece 0x6377, 0x0F00, -24, -32
    PackedSpritePiece 0x6387, 0x0F00, -24, 0
    PackedSpritePiece 0x6397, 0x0D00, 8, -24
    PackedSpritePiece 0xE39F, 0x0900, 8, 8

PackedSpriteFrame_SharedPackedTiming_01:
    PackedSpritePiece 0x63AB, 0x0C00, -4, -16
    PackedSpritePiece 0x63AF, 0x0000, -4, -21
    PackedSpritePiece 0xE3AF, 0x0000, -4, 13

PackedSpriteFrame_AngleFollowSceneAndProjectileControllers_02:
    PackedSpritePiece 0x63AB, 0x0C00, -4, -16
    PackedSpritePiece 0x63AB, 0x0C00, -4, 16
    PackedSpritePiece 0x63AB, 0x0C00, -4, -48
    PackedSpritePiece 0x63AF, 0x0000, -4, -53
    PackedSpritePiece 0xE3AF, 0x0000, -4, 45

PackedSpriteFrame_AngleFollowSceneAndProjectileControllers_01:
    PackedSpritePiece 0x63AB, 0x0C00, -4, -16
    PackedSpritePiece 0x63AB, 0x0C00, -4, 16
    PackedSpritePiece 0x63AB, 0x0C00, -4, -48
    PackedSpritePiece 0x63AB, 0x0C00, -4, 48
    PackedSpritePiece 0x63AB, 0x0C00, -4, -80
    PackedSpritePiece 0x63AF, 0x0000, -4, -85
    PackedSpritePiece 0xE3AF, 0x0000, -4, 77
