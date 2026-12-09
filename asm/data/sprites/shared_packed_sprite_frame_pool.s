/* Authoritative GNU as data module. */
/* MODULE OWNERSHIP */
/* @module shared_packed_sprite_frame_pool $0E2A8C $0E48E8 */
/* @region structured_data shared_packed_sprite_frame_pool $0E2A8C $0E48E8 */
/* END MODULE OWNERSHIP */

/*
 * Maintained shared direct frames and word-timed packed animation streams.
 * Pinky support, Stage 5 props/giant leader, muzzle escort and fixed-pair
 * arena records share this physical owner; their tile bases remain distinct.
 *
 * All 30 streams (221 timing rows), 139 physical frames and 1,148 pieces are
 * native declarations. The 43 public entries retain their addresses and use
 * consumer-owned names: 28 Animation roots and 15 direct Frame entries.
 * Fixed-pair owner/follower names describe their paired-record roles, not a
 * presumed encounter identity. Numbered frames belong to the first selecting
 * named animation; later streams may reuse them without copying storage.
 * Two private wrappers at $0E2ACE/$0E2B26 have bounded caller/mode/base identity.
 * Timing offsets are signed and row-relative; all loops return to entry.
 * Twenty-two $00FF durations mean 255 ticks, not holds. Preserve backward
 * targets, repeated poses, separate storage and asymmetric pair playback.
 * Pieces contain attributes/final.w, size/link.w, signed Y/X.b. Bit 15 ends
 * a frame. The last zero word at $0E48E6 is LOOP DURATION, not alignment fill.
 */

    .section .rom.shared_packed_sprite_frame_pool,"a",@progbits
    .include "../../gnu/sprite_formats.inc"

    .global Stage5ArticulatedGiantSoldier_LeaderFrame
    .global Stage5RoadBarricade_Frame
    .global Stage5Barrel_Frame
    .global MuzzleEscort_BaseFrame
    .global MuzzleEscort_MuzzleScriptFrame1
    .global MuzzleEscort_MuzzleScriptFrame2
    .global MuzzleEscort_AttackFrame
    .global MuzzleEscort_GuardFrame
    .global MuzzleEscort_MuzzleCompleteFrame
    .global FixedPairArena_ArcLaunchOrDefeatOwnerAnimation
    .global FixedPairArena_EntrySteeringOwnerAnimation
    .global FixedPairArena_EntrySteeringFollowerAnimation
    .global FixedPairArena_ArenaAdvanceOwnerAnimation
    .global FixedPairArena_ArenaAdvanceFollowerAnimation
    .global FixedPairArena_LowVitalityIdleOwnerAnimation
    .global FixedPairArena_LowVitalityIdleFollowerAnimation
    .global FixedPairArena_AttackCueAOwnerAnimation
    .global FixedPairArena_AttackCueAFollowerAnimation
    .global FixedPairArena_AttackCueBOwnerAnimation
    .global FixedPairArena_AttackCueBFollowerAnimation
    .global FixedPairArena_StrikeOwnerFrame
    .global FixedPairArena_StrikeFollowerFrame
    .global FixedPairArena_AimResumeOwnerAnimation
    .global FixedPairArena_AimResumeFollowerAnimation
    .global FixedPairArena_ArcFlightOwnerAnimation
    .global FixedPairArena_ArcFlightFollowerAnimation
    .global FixedPairArena_ArcLandingOwnerAnimation
    .global FixedPairArena_ArcLandingFollowerAnimation
    .global FixedPairArena_TimedArcCompleteOwnerFrame
    .global FixedPairArena_TimedArcCompleteFollowerFrame
    .global FixedPairArena_PatternHoldOwnerAnimation
    .global FixedPairArena_PatternHoldFollowerAnimation
    .global PinkyRoaderCompanion_ApproachFrame
    .global PinkyRoaderCompanion_DefeatFrame
    .global FixedPairArena_CloseRangeAttackOwnerAnimation
    .global FixedPairArena_CloseRangeAttackFollowerAnimation
    .global FixedPairArena_AlternateCloseRangeOwnerAnimation
    .global FixedPairArena_AlternateCloseRangeFollowerAnimation
    .global FixedPairArena_LongRangeStrikeOwnerAnimation
    .global FixedPairArena_LongRangeStrikeFollowerAnimation
    .global FixedPairArena_ArcLaunchFollowerAnimation
    .global FixedPairArena_ArcRecoveryOwnerAnimation
    .global FixedPairArena_ArcRecoveryFollowerAnimation

PinkyRoaderCompanion_ApproachFrame:
    /* Pinky orbiting companion: direct frame, installed base $280; the
     * opening $089D76->$4000 sheet covers tiles $200..$2FF. */
    PackedSpritePiece 0x284D, 0x0F00, -16, 0
    PackedSpritePiece 0x284A, 0x0200, -8, 32
    PackedSpritePiece 0x204D, 0x0F00, -16, -32
    PackedSpritePiece 0xA04A, 0x0200, -8, -40

PinkyRoaderCompanion_DefeatFrame:
    PackedSpritePiece 0x285F, 0x0F00, -16, 0
    PackedSpritePiece 0x286F, 0x0F00, -16, -32
    PackedSpritePiece 0xA85D, 0x0100, -8, 32

Stage5Barrel_Frame:
    /* Stage 5 barrel: direct frame, base $280, $0F8CC2->$5000 (127 tiles). */
    PackedSpritePiece 0x2826, 0x0F00, -25, -16
    PackedSpritePiece 0xA836, 0x0D00, 7, -16

Stage5RoadBarricade_Frame:
    /* Stage 5 barricade: attributes $0A80 retain base $280 on the same sheet. */
    PackedSpritePiece 0x2810, 0x0F00, -24, -16
    PackedSpritePiece 0xA820, 0x0600, 8, -16

PackedSpriteAnimation_SharedFramePool_01:
    SpriteWordFrame PackedSpriteFrame_SharedFramePool_01, 0x0001
PackedSpriteTiming_SharedFramePool_01:
    SpriteWordFrame PackedSpriteFrame_SharedFramePool_03, 0x0001
PackedSpriteTiming_SharedFramePool_02:
    SpriteWordFrame PackedSpriteFrame_SharedFramePool_02, 0x0001
PackedSpriteTiming_SharedFramePool_03:
    SpriteWordLoop PackedSpriteAnimation_SharedFramePool_01
PackedSpriteFrame_SharedFramePool_01:
    PackedSpritePiece 0x4808, 0x0A00, -24, 0
    PackedSpritePiece 0x4008, 0x0A00, -24, -24
    PackedSpritePiece 0x5808, 0x0A00, 0, 0
    PackedSpritePiece 0xD008, 0x0A00, 0, -24

PackedSpriteFrame_SharedFramePool_02:
    PackedSpritePiece 0x4800, 0x0500, -16, 0
    PackedSpritePiece 0x4000, 0x0500, -16, -16
    PackedSpritePiece 0x5800, 0x0500, 0, 0
    PackedSpritePiece 0xD000, 0x0500, 0, -16

PackedSpriteFrame_SharedFramePool_03:
    PackedSpritePiece 0x4804, 0x0500, -16, 0
    PackedSpritePiece 0x4004, 0x0500, -16, -16
    PackedSpritePiece 0x5804, 0x0500, 0, 0
    PackedSpritePiece 0xD004, 0x0500, 0, -16

PackedSpriteAnimation_SharedFramePool_02:
    SpriteWordFrame MuzzleEscort_BaseFrame, 0x0007
PackedSpriteTiming_SharedFramePool_04:
    SpriteWordFrame MuzzleEscort_MuzzleScriptFrame1, 0x0012
PackedSpriteTiming_SharedFramePool_05:
    SpriteWordFrame MuzzleEscort_BaseFrame, 0x0007
PackedSpriteTiming_SharedFramePool_06:
    SpriteWordFrame MuzzleEscort_MuzzleScriptFrame2, 0x0012
PackedSpriteTiming_SharedFramePool_07:
    SpriteWordLoop PackedSpriteAnimation_SharedFramePool_02
MuzzleEscort_BaseFrame:
    /* Black Fly direct poses use base $360 and span through $401. The parent
     * CommandStream_ArenaBackdropTiles loads 126 tiles at $6C00 ($360..$3DD)
     * and 36 at $7BC0 ($3DE..$401); its four $8040 tiles serve spoke emitters. */
    PackedSpritePiece 0x4838, 0x0F00, 0, -16
    PackedSpritePiece 0x4848, 0x0D00, -16, -16
    PackedSpritePiece 0x4832, 0x0600, -16, 16
    PackedSpritePiece 0x4032, 0x0600, -16, -32
    PackedSpritePiece 0x4800, 0x0F00, -16, 32
    PackedSpritePiece 0x4810, 0x0D00, 16, 32
    PackedSpritePiece 0x4000, 0x0F00, -16, -64
    PackedSpritePiece 0x4010, 0x0D00, 16, -64
    PackedSpritePiece 0x4896, 0x0E00, -23, -16
    PackedSpritePiece 0xC81E, 0x0D00, -16, -16

MuzzleEscort_MuzzleScriptFrame1:
    PackedSpritePiece 0x4838, 0x0F00, 0, -16
    PackedSpritePiece 0x4848, 0x0D00, -16, -16
    PackedSpritePiece 0x4832, 0x0600, -16, 16
    PackedSpritePiece 0x4032, 0x0600, -16, -32
    PackedSpritePiece 0x4800, 0x0F00, -16, 32
    PackedSpritePiece 0x4810, 0x0D00, 16, 32
    PackedSpritePiece 0x4000, 0x0F00, -16, -64
    PackedSpritePiece 0x4010, 0x0D00, 16, -64
    PackedSpritePiece 0x487E, 0x0E00, -23, -16
    PackedSpritePiece 0xC81E, 0x0D00, -16, -16

MuzzleEscort_MuzzleScriptFrame2:
    PackedSpritePiece 0x4838, 0x0F00, 0, -16
    PackedSpritePiece 0x4848, 0x0D00, -16, -16
    PackedSpritePiece 0x4832, 0x0600, -16, 16
    PackedSpritePiece 0x4032, 0x0600, -16, -32
    PackedSpritePiece 0x4800, 0x0F00, -16, 32
    PackedSpritePiece 0x4810, 0x0D00, 16, 32
    PackedSpritePiece 0x4000, 0x0F00, -16, -64
    PackedSpritePiece 0x4010, 0x0D00, 16, -64
    PackedSpritePiece 0x407E, 0x0E00, -23, -16
    PackedSpritePiece 0xC81E, 0x0D00, -16, -16

MuzzleEscort_AttackFrame:
    PackedSpritePiece 0x4838, 0x0F00, 0, -16
    PackedSpritePiece 0x4848, 0x0D00, -16, -16
    PackedSpritePiece 0x4832, 0x0600, -16, 16
    PackedSpritePiece 0x4032, 0x0600, -16, -32
    PackedSpritePiece 0x4800, 0x0F00, -16, 32
    PackedSpritePiece 0x4810, 0x0D00, 16, 32
    PackedSpritePiece 0x4000, 0x0F00, -16, -64
    PackedSpritePiece 0x4010, 0x0D00, 16, -64
    PackedSpritePiece 0x488A, 0x0E00, -22, -16
    PackedSpritePiece 0xC81E, 0x0D00, -16, -16

MuzzleEscort_GuardFrame:
    PackedSpritePiece 0x486E, 0x0F00, 0, -16
    PackedSpritePiece 0x4866, 0x0D00, -16, -16
    PackedSpritePiece 0x4850, 0x0600, -16, 16
    PackedSpritePiece 0x4050, 0x0600, -16, -32
    PackedSpritePiece 0x4800, 0x0F00, -16, 32
    PackedSpritePiece 0x4810, 0x0D00, 16, 32
    PackedSpritePiece 0x4000, 0x0F00, -16, -64
    PackedSpritePiece 0x4010, 0x0D00, 16, -64
    PackedSpritePiece 0x488A, 0x0E00, -26, -16
    PackedSpritePiece 0xC81E, 0x0D00, -16, -16

MuzzleEscort_MuzzleCompleteFrame:
    PackedSpritePiece 0x4856, 0x0F00, 0, -16
    PackedSpritePiece 0x4866, 0x0D00, -16, -16
    PackedSpritePiece 0x4850, 0x0600, -16, 16
    PackedSpritePiece 0x4050, 0x0600, -16, -32
    PackedSpritePiece 0x4800, 0x0F00, -16, 32
    PackedSpritePiece 0x4810, 0x0D00, 16, 32
    PackedSpritePiece 0x4000, 0x0F00, -16, -64
    PackedSpritePiece 0x4010, 0x0D00, 16, -64
    PackedSpritePiece 0x4896, 0x0E00, -28, -16
    PackedSpritePiece 0xC81E, 0x0D00, -16, -16

Stage5ArticulatedGiantSoldier_LeaderFrame:
    /* Stage 5 giant leader: attributes $0801, direct packed frame;
     * placement upload $0F9ADC->$0020 supplies 64 tiles at base $001. */
    PackedSpritePiece 0x2835, 0x0A00, -12, -12
    PackedSpritePiece 0x2800, 0x0A00, -20, 28
    PackedSpritePiece 0x2809, 0x0F00, -28, -4
    PackedSpritePiece 0x2819, 0x0F00, -28, -36
    PackedSpritePiece 0xA829, 0x0E00, -52, -36

FixedPairArena_EntrySteeringOwnerAnimation:
    /* Fixed-pair owner timing; follower timing begins at $0E3F84.
     * Both bases are $356, from 249 tiles $0FC86E->$6AC0. The owner starts
     * hidden; its initial word timer is retained, not cleared here. */
    SpriteWordFrame FixedPairArena_EntrySteeringOwner_Frame0, 0x0007
FixedPairArena_EntrySteeringOwner_Timing1:
    SpriteWordFrame FixedPairArena_EntrySteeringOwner_Frame1, 0x0005
FixedPairArena_EntrySteeringOwner_Timing2:
    SpriteWordFrame FixedPairArena_EntrySteeringOwner_Frame2, 0x0005
FixedPairArena_EntrySteeringOwner_Timing3:
    SpriteWordFrame FixedPairArena_EntrySteeringOwner_Frame3, 0x0007
FixedPairArena_EntrySteeringOwner_Timing4:
    SpriteWordFrame FixedPairArena_EntrySteeringOwner_Frame4, 0x0005
FixedPairArena_EntrySteeringOwner_Timing5:
    SpriteWordFrame FixedPairArena_EntrySteeringOwner_Frame5, 0x0005
FixedPairArena_EntrySteeringOwner_Timing6:
    SpriteWordFrame FixedPairArena_EntrySteeringOwner_Frame6, 0x0007
FixedPairArena_EntrySteeringOwner_Timing7:
    SpriteWordFrame FixedPairArena_EntrySteeringOwner_Frame7, 0x0005
FixedPairArena_EntrySteeringOwner_Timing8:
    SpriteWordFrame FixedPairArena_EntrySteeringOwner_Frame8, 0x0005
FixedPairArena_EntrySteeringOwner_Timing9:
    SpriteWordLoop FixedPairArena_EntrySteeringOwnerAnimation
FixedPairArena_EntrySteeringOwner_Frame0:
    PackedSpritePiece 0x4876, 0x0500, 0, -16
    PackedSpritePiece 0x486E, 0x0700, 16, -16
    PackedSpritePiece 0x485E, 0x0500, 0, 40
    PackedSpritePiece 0x4856, 0x0700, 16, 42
    PackedSpritePiece 0x405E, 0x0500, -8, -48
    PackedSpritePiece 0x4056, 0x0700, 8, -50
    PackedSpritePiece 0x4852, 0x0500, -1, 24
    PackedSpritePiece 0x4852, 0x0500, 0, 11
    PackedSpritePiece 0x4852, 0x0500, -7, -37
    PackedSpritePiece 0x4852, 0x0500, -3, -28
    PackedSpritePiece 0x482E, 0x0F00, -32, 0
    PackedSpritePiece 0x483E, 0x0B00, -32, -24
    PackedSpritePiece 0xC84A, 0x0D00, 0, -16

FixedPairArena_EntrySteeringOwner_Frame1:
    PackedSpritePiece 0x4876, 0x0500, -4, -15
    PackedSpritePiece 0x486E, 0x0700, 12, -15
    PackedSpritePiece 0x485E, 0x0500, 0, 35
    PackedSpritePiece 0x4856, 0x0700, 16, 37
    PackedSpritePiece 0x4068, 0x0600, -7, -42
    PackedSpritePiece 0x4062, 0x0600, 16, -40
    PackedSpritePiece 0x4852, 0x0500, -1, 21
    PackedSpritePiece 0x4852, 0x0500, 0, 10
    PackedSpritePiece 0x4852, 0x0500, -6, -35
    PackedSpritePiece 0x482E, 0x0F00, -32, 0
    PackedSpritePiece 0x483E, 0x0B00, -32, -24
    PackedSpritePiece 0xC84A, 0x0D00, 0, -16

FixedPairArena_EntrySteeringOwner_Frame2:
    PackedSpritePiece 0x4876, 0x0500, -7, -12
    PackedSpritePiece 0x486E, 0x0700, 9, -12
    PackedSpritePiece 0x4868, 0x0600, 0, 27
    PackedSpritePiece 0x4862, 0x0600, 23, 25
    PackedSpritePiece 0x4068, 0x0600, -4, -39
    PackedSpritePiece 0x4062, 0x0600, 18, -37
    PackedSpritePiece 0x4852, 0x0500, -1, 18
    PackedSpritePiece 0x4852, 0x0500, 0, 9
    PackedSpritePiece 0x4852, 0x0500, -3, -33
    PackedSpritePiece 0x482E, 0x0F00, -32, 0
    PackedSpritePiece 0x483E, 0x0B00, -32, -24
    PackedSpritePiece 0xC84A, 0x0D00, 0, -16

FixedPairArena_EntrySteeringOwner_Frame3:
    PackedSpritePiece 0x4876, 0x0500, -8, -8
    PackedSpritePiece 0x486E, 0x0700, 8, -8
    PackedSpritePiece 0x4868, 0x0600, 0, 22
    PackedSpritePiece 0x4862, 0x0600, 23, 20
    PackedSpritePiece 0x4068, 0x0600, 0, -38
    PackedSpritePiece 0x4062, 0x0600, 23, -36
    PackedSpritePiece 0x4852, 0x0500, -1, 15
    PackedSpritePiece 0x4852, 0x0500, 0, 8
    PackedSpritePiece 0x482E, 0x0F00, -32, 0
    PackedSpritePiece 0x483E, 0x0B00, -32, -24
    PackedSpritePiece 0xC84A, 0x0D00, 0, -16

FixedPairArena_EntrySteeringOwner_Frame4:
    PackedSpritePiece 0x4876, 0x0500, -7, -4
    PackedSpritePiece 0x486E, 0x0700, 9, -4
    PackedSpritePiece 0x4868, 0x0600, -4, 23
    PackedSpritePiece 0x4862, 0x0600, 19, 21
    PackedSpritePiece 0x4068, 0x0600, 0, -43
    PackedSpritePiece 0x4062, 0x0600, 23, -41
    PackedSpritePiece 0x4852, 0x0500, -3, 15
    PackedSpritePiece 0x4852, 0x0500, -1, 8
    PackedSpritePiece 0x482E, 0x0F00, -32, 0
    PackedSpritePiece 0x483E, 0x0B00, -32, -24
    PackedSpritePiece 0xC84A, 0x0D00, 0, -16

FixedPairArena_EntrySteeringOwner_Frame5:
    PackedSpritePiece 0x4876, 0x0500, -4, -1
    PackedSpritePiece 0x486E, 0x0700, 12, -1
    PackedSpritePiece 0x4868, 0x0600, -7, 26
    PackedSpritePiece 0x4862, 0x0600, 16, 24
    PackedSpritePiece 0x405E, 0x0500, 0, -51
    PackedSpritePiece 0x4056, 0x0700, 16, -53
    PackedSpritePiece 0x4852, 0x0500, -6, 17
    PackedSpritePiece 0x4852, 0x0500, -2, 9
    PackedSpritePiece 0x4852, 0x0500, -1, -39
    PackedSpritePiece 0x482E, 0x0F00, -32, 0
    PackedSpritePiece 0x483E, 0x0B00, -32, -24
    PackedSpritePiece 0xC84A, 0x0D00, 0, -16

FixedPairArena_EntrySteeringOwner_Frame6:
    PackedSpritePiece 0x4876, 0x0500, 0, 0
    PackedSpritePiece 0x486E, 0x0700, 16, 0
    PackedSpritePiece 0x485E, 0x0500, -8, 32
    PackedSpritePiece 0x4856, 0x0700, 8, 34
    PackedSpritePiece 0x405E, 0x0500, 0, -56
    PackedSpritePiece 0x4056, 0x0700, 16, -58
    PackedSpritePiece 0x4852, 0x0500, -7, 19
    PackedSpritePiece 0x4852, 0x0500, -3, 10
    PackedSpritePiece 0x4852, 0x0500, -1, -42
    PackedSpritePiece 0x482E, 0x0F00, -32, 0
    PackedSpritePiece 0x483E, 0x0B00, -32, -24
    PackedSpritePiece 0xC84A, 0x0D00, 0, -16

FixedPairArena_EntrySteeringOwner_Frame7:
    PackedSpritePiece 0x4876, 0x0500, 0, -5
    PackedSpritePiece 0x486E, 0x0700, 16, -5
    PackedSpritePiece 0x485E, 0x0500, -7, 36
    PackedSpritePiece 0x4856, 0x0700, 9, 38
    PackedSpritePiece 0x405E, 0x0500, -4, -55
    PackedSpritePiece 0x4056, 0x0700, 12, -57
    PackedSpritePiece 0x4852, 0x0500, -6, 21
    PackedSpritePiece 0x4852, 0x0500, -2, 11
    PackedSpritePiece 0x4852, 0x0500, -3, -42
    PackedSpritePiece 0x482E, 0x0F00, -32, 0
    PackedSpritePiece 0x483E, 0x0B00, -32, -24
    PackedSpritePiece 0xC84A, 0x0D00, 0, -16

FixedPairArena_EntrySteeringOwner_Frame8:
    PackedSpritePiece 0x4876, 0x0500, 0, -11
    PackedSpritePiece 0x486E, 0x0700, 16, -11
    PackedSpritePiece 0x485E, 0x0500, -4, 39
    PackedSpritePiece 0x4856, 0x0700, 12, 41
    PackedSpritePiece 0x405E, 0x0500, -7, -52
    PackedSpritePiece 0x4056, 0x0700, 9, -54
    PackedSpritePiece 0x4852, 0x0500, -3, 24
    PackedSpritePiece 0x4852, 0x0500, -1, 11
    PackedSpritePiece 0x4852, 0x0500, -6, -39
    PackedSpritePiece 0x4852, 0x0500, -2, -29
    PackedSpritePiece 0x482E, 0x0F00, -32, 0
    PackedSpritePiece 0x483E, 0x0B00, -32, -24
    PackedSpritePiece 0xC84A, 0x0D00, 0, -16

FixedPairArena_LowVitalityIdleOwnerAnimation:
    SpriteWordFrame FixedPairArena_EntrySteeringOwner_Frame0, 0x0007
FixedPairArena_LowVitalityIdleOwner_Timing1:
    SpriteWordFrame FixedPairArena_EntrySteeringOwner_Frame8, 0x0005
FixedPairArena_LowVitalityIdleOwner_Timing2:
    SpriteWordFrame FixedPairArena_EntrySteeringOwner_Frame7, 0x0005
FixedPairArena_LowVitalityIdleOwner_Timing3:
    SpriteWordFrame FixedPairArena_EntrySteeringOwner_Frame6, 0x0007
FixedPairArena_LowVitalityIdleOwner_Timing4:
    SpriteWordFrame FixedPairArena_EntrySteeringOwner_Frame5, 0x0005
FixedPairArena_LowVitalityIdleOwner_Timing5:
    SpriteWordFrame FixedPairArena_EntrySteeringOwner_Frame4, 0x0005
FixedPairArena_LowVitalityIdleOwner_Timing6:
    SpriteWordFrame FixedPairArena_EntrySteeringOwner_Frame3, 0x0007
FixedPairArena_LowVitalityIdleOwner_Timing7:
    SpriteWordFrame FixedPairArena_EntrySteeringOwner_Frame2, 0x0005
FixedPairArena_LowVitalityIdleOwner_Timing8:
    SpriteWordFrame FixedPairArena_EntrySteeringOwner_Frame1, 0x0005
FixedPairArena_LowVitalityIdleOwner_Timing9:
    SpriteWordLoop FixedPairArena_LowVitalityIdleOwnerAnimation
FixedPairArena_ArenaAdvanceOwnerAnimation:
    SpriteWordFrame FixedPairArena_ArenaAdvanceOwner_Frame0, 0x0009
FixedPairArena_ArenaAdvanceOwner_Timing1:
    SpriteWordFrame FixedPairArena_ArenaAdvanceOwner_Frame1, 0x0007
FixedPairArena_ArenaAdvanceOwner_Timing2:
    SpriteWordFrame FixedPairArena_ArenaAdvanceOwner_Frame2, 0x0005
FixedPairArena_ArenaAdvanceOwner_Timing3:
    SpriteWordFrame FixedPairArena_ArenaAdvanceOwner_Frame3, 0x0003
FixedPairArena_ArenaAdvanceOwner_Timing4:
    SpriteWordFrame FixedPairArena_ArenaAdvanceOwner_Frame2, 0x0005
FixedPairArena_ArenaAdvanceOwner_Timing5:
    SpriteWordFrame FixedPairArena_ArenaAdvanceOwner_Frame1, 0x0007
FixedPairArena_ArenaAdvanceOwner_Timing6:
    SpriteWordLoop FixedPairArena_ArenaAdvanceOwnerAnimation
FixedPairArena_ArenaAdvanceOwner_Frame0:
    PackedSpritePiece 0x4876, 0x0500, 0, -8
    PackedSpritePiece 0x486E, 0x0700, 16, -8
    PackedSpritePiece 0x485E, 0x0500, 0, 40
    PackedSpritePiece 0x4856, 0x0700, 16, 42
    PackedSpritePiece 0x405E, 0x0500, 0, -56
    PackedSpritePiece 0x4056, 0x0700, 16, -58
    PackedSpritePiece 0x4852, 0x0500, -1, 24
    PackedSpritePiece 0x4852, 0x0500, 0, 11
    PackedSpritePiece 0x4852, 0x0500, -1, -42
    PackedSpritePiece 0x482E, 0x0F00, -32, 0
    PackedSpritePiece 0x483E, 0x0B00, -32, -24
    PackedSpritePiece 0xC84A, 0x0D00, 0, -16

FixedPairArena_ArenaAdvanceOwner_Frame1:
    PackedSpritePiece 0x4876, 0x0500, 0, -8
    PackedSpritePiece 0x486E, 0x0700, 16, -8
    PackedSpritePiece 0x485E, 0x0500, 0, 40
    PackedSpritePiece 0x4856, 0x0700, 16, 42
    PackedSpritePiece 0x405E, 0x0500, 0, -56
    PackedSpritePiece 0x4056, 0x0700, 16, -58
    PackedSpritePiece 0x4852, 0x0500, -1, 24
    PackedSpritePiece 0x4852, 0x0500, 1, 11
    PackedSpritePiece 0x4852, 0x0500, -1, -42
    PackedSpritePiece 0x482E, 0x0F00, -31, 0
    PackedSpritePiece 0x483E, 0x0B00, -31, -24
    PackedSpritePiece 0xC84A, 0x0D00, 1, -16

FixedPairArena_ArenaAdvanceOwner_Frame2:
    PackedSpritePiece 0x4876, 0x0500, 0, -8
    PackedSpritePiece 0x486E, 0x0700, 16, -8
    PackedSpritePiece 0x485E, 0x0500, 0, 40
    PackedSpritePiece 0x4856, 0x0700, 16, 42
    PackedSpritePiece 0x405E, 0x0500, 0, -56
    PackedSpritePiece 0x4056, 0x0700, 16, -58
    PackedSpritePiece 0x4852, 0x0500, 0, 24
    PackedSpritePiece 0x4852, 0x0500, 2, 11
    PackedSpritePiece 0x4852, 0x0500, 0, -42
    PackedSpritePiece 0x482E, 0x0F00, -30, 0
    PackedSpritePiece 0x483E, 0x0B00, -30, -24
    PackedSpritePiece 0xC84A, 0x0D00, 2, -16

FixedPairArena_ArenaAdvanceOwner_Frame3:
    PackedSpritePiece 0x4876, 0x0500, 0, -8
    PackedSpritePiece 0x486E, 0x0700, 16, -8
    PackedSpritePiece 0x485E, 0x0500, 0, 40
    PackedSpritePiece 0x4856, 0x0700, 16, 42
    PackedSpritePiece 0x405E, 0x0500, 0, -56
    PackedSpritePiece 0x4056, 0x0700, 16, -58
    PackedSpritePiece 0x4852, 0x0500, 0, 24
    PackedSpritePiece 0x4852, 0x0500, 3, 11
    PackedSpritePiece 0x4852, 0x0500, 0, -42
    PackedSpritePiece 0x482E, 0x0F00, -29, 0
    PackedSpritePiece 0x483E, 0x0B00, -29, -24
    PackedSpritePiece 0xC84A, 0x0D00, 3, -16

FixedPairArena_CloseRangeAttackOwnerAnimation:
    SpriteWordFrame FixedPairArena_ArenaAdvanceOwner_Frame0, 0x0005
FixedPairArena_CloseRangeAttackOwner_Timing1:
    SpriteWordFrame FixedPairArena_CloseRangeAttackOwner_Frame1, 0x0003
FixedPairArena_CloseRangeAttackOwner_Timing2:
    SpriteWordFrame FixedPairArena_CloseRangeAttackOwner_Frame1, 0x0003
FixedPairArena_CloseRangeAttackOwner_Timing3:
    SpriteWordFrame FixedPairArena_CloseRangeAttackOwner_Frame2, 0x0002
FixedPairArena_CloseRangeAttackOwner_Timing4:
    SpriteWordFrame FixedPairArena_CloseRangeAttackOwner_Frame3, 0x0002
FixedPairArena_CloseRangeAttackOwner_Timing5:
    SpriteWordFrame FixedPairArena_CloseRangeAttackOwner_Frame4, 0x0003
FixedPairArena_CloseRangeAttackOwner_Timing6:
    SpriteWordFrame FixedPairArena_CloseRangeAttackOwner_Frame5, 0x00FF
FixedPairArena_CloseRangeAttackOwner_Timing7:
    SpriteWordLoop FixedPairArena_CloseRangeAttackOwnerAnimation
FixedPairArena_CloseRangeAttackOwner_Frame1:
    PackedSpritePiece 0x4876, 0x0500, 0, -8
    PackedSpritePiece 0x486E, 0x0700, 16, -8
    PackedSpritePiece 0x485E, 0x0500, 0, 40
    PackedSpritePiece 0x4856, 0x0700, 16, 42
    PackedSpritePiece 0x405E, 0x0500, 0, -56
    PackedSpritePiece 0x4056, 0x0700, 16, -58
    PackedSpritePiece 0x4852, 0x0500, -1, 25
    PackedSpritePiece 0x4852, 0x0500, 1, 13
    PackedSpritePiece 0x4852, 0x0500, -1, -42
    PackedSpritePiece 0x482E, 0x0F00, -30, 2
    PackedSpritePiece 0x483E, 0x0B00, -30, -22
    PackedSpritePiece 0xC84A, 0x0D00, 2, -14

FixedPairArena_CloseRangeAttackOwner_Frame2:
    PackedSpritePiece 0x4876, 0x0500, 0, -8
    PackedSpritePiece 0x486E, 0x0700, 16, -8
    PackedSpritePiece 0x485E, 0x0500, 0, 40
    PackedSpritePiece 0x4856, 0x0700, 16, 42
    PackedSpritePiece 0x405E, 0x0500, 0, -56
    PackedSpritePiece 0x4056, 0x0700, 16, -58
    PackedSpritePiece 0x4852, 0x0500, -1, 24
    PackedSpritePiece 0x4852, 0x0500, 0, 10
    PackedSpritePiece 0x4852, 0x0500, -2, -43
    PackedSpritePiece 0x482E, 0x0F00, -32, -2
    PackedSpritePiece 0x483E, 0x0B00, -32, -26
    PackedSpritePiece 0xC84A, 0x0D00, 0, -18

FixedPairArena_CloseRangeAttackOwner_Frame3:
    PackedSpritePiece 0x4876, 0x0500, 0, -8
    PackedSpritePiece 0x486E, 0x0700, 16, -8
    PackedSpritePiece 0x485E, 0x0500, 0, 40
    PackedSpritePiece 0x4856, 0x0700, 16, 42
    PackedSpritePiece 0x405E, 0x0500, 0, -56
    PackedSpritePiece 0x4056, 0x0700, 16, -58
    PackedSpritePiece 0x4852, 0x0500, -1, 24
    PackedSpritePiece 0x4852, 0x0500, -1, 9
    PackedSpritePiece 0x4852, 0x0500, -2, -30
    PackedSpritePiece 0x482E, 0x0F00, -33, -3
    PackedSpritePiece 0x483E, 0x0B00, -33, -27
    PackedSpritePiece 0xC84A, 0x0D00, -1, -19

FixedPairArena_CloseRangeAttackOwner_Frame4:
    PackedSpritePiece 0x4876, 0x0500, 0, -8
    PackedSpritePiece 0x486E, 0x0700, 16, -8
    PackedSpritePiece 0x485E, 0x0500, 0, 40
    PackedSpritePiece 0x4856, 0x0700, 16, 42
    PackedSpritePiece 0x405E, 0x0500, 0, -56
    PackedSpritePiece 0x4056, 0x0700, 16, -58
    PackedSpritePiece 0x4852, 0x0500, -1, 23
    PackedSpritePiece 0x4852, 0x0500, -2, 8
    PackedSpritePiece 0x4852, 0x0500, -2, -33
    PackedSpritePiece 0x482E, 0x0F00, -34, -4
    PackedSpritePiece 0x483E, 0x0B00, -34, -28
    PackedSpritePiece 0xC84A, 0x0D00, -2, -20

FixedPairArena_CloseRangeAttackOwner_Frame5:
    PackedSpritePiece 0x4876, 0x0500, 0, -8
    PackedSpritePiece 0x486E, 0x0700, 16, -8
    PackedSpritePiece 0x485E, 0x0500, 0, 40
    PackedSpritePiece 0x4856, 0x0700, 16, 42
    PackedSpritePiece 0x405E, 0x0500, 0, -56
    PackedSpritePiece 0x4056, 0x0700, 16, -58
    PackedSpritePiece 0x4852, 0x0500, -2, 22
    PackedSpritePiece 0x4852, 0x0500, -4, 7
    PackedSpritePiece 0x4852, 0x0500, -5, -33
    PackedSpritePiece 0x482E, 0x0F00, -36, -4
    PackedSpritePiece 0x483E, 0x0B00, -36, -28
    PackedSpritePiece 0xC84A, 0x0D00, -4, -20

FixedPairArena_AttackCueAOwnerAnimation:
    SpriteWordFrame FixedPairArena_CloseRangeAttackOwner_Frame5, 0x0004
FixedPairArena_AttackCueAOwner_Timing1:
    SpriteWordFrame FixedPairArena_CloseRangeAttackOwner_Frame5, 0x0003
FixedPairArena_AttackCueAOwner_Timing2:
    SpriteWordFrame FixedPairArena_AttackCueAOwner_Frame1, 0x0003
FixedPairArena_AttackCueAOwner_Timing3:
    SpriteWordFrame FixedPairArena_AttackCueAOwner_Frame2, 0x0002
FixedPairArena_AttackCueAOwner_Timing4:
    SpriteWordFrame FixedPairArena_AttackCueAOwner_Frame3, 0x0002
FixedPairArena_AttackCueAOwner_Timing5:
    SpriteWordFrame FixedPairArena_AttackCueAOwner_Frame4, 0x0001
FixedPairArena_AttackCueAOwner_Timing6:
    SpriteWordFrame FixedPairArena_AttackCueAOwner_Frame5, 0x0001
FixedPairArena_AttackCueAOwner_Timing7:
    SpriteWordFrame FixedPairArena_AttackCueAOwner_Frame6, 0x000D
FixedPairArena_AttackCueAOwner_Timing8:
    SpriteWordFrame FixedPairArena_AttackCueAOwner_Frame7, 0x0002
FixedPairArena_AttackCueAOwner_Timing9:
    SpriteWordFrame FixedPairArena_AttackCueAOwner_Frame8, 0x0003
FixedPairArena_AttackCueAOwner_Timing10:
    SpriteWordFrame FixedPairArena_AttackCueAOwner_Frame9, 0x0004
FixedPairArena_AttackCueAOwner_Timing11:
    SpriteWordFrame FixedPairArena_ArenaAdvanceOwner_Frame0, 0x00FF
FixedPairArena_AttackCueAOwner_Timing12:
    SpriteWordLoop FixedPairArena_AttackCueAOwnerAnimation
FixedPairArena_AttackCueAOwner_Frame1:
    PackedSpritePiece 0x4876, 0x0500, 0, -8
    PackedSpritePiece 0x486E, 0x0700, 16, -8
    PackedSpritePiece 0x485E, 0x0500, 0, 40
    PackedSpritePiece 0x4856, 0x0700, 16, 42
    PackedSpritePiece 0x405E, 0x0500, 0, -56
    PackedSpritePiece 0x4056, 0x0700, 16, -58
    PackedSpritePiece 0x4852, 0x0500, -2, 23
    PackedSpritePiece 0x4852, 0x0500, -3, 10
    PackedSpritePiece 0x482E, 0x0F00, -34, -1
    PackedSpritePiece 0x483E, 0x0B00, -34, -25
    PackedSpritePiece 0xC84A, 0x0D00, -2, -17

FixedPairArena_AttackCueAOwner_Frame2:
    PackedSpritePiece 0x4876, 0x0500, 0, -8
    PackedSpritePiece 0x486E, 0x0700, 16, -8
    PackedSpritePiece 0x485E, 0x0500, 0, 40
    PackedSpritePiece 0x4856, 0x0700, 16, 42
    PackedSpritePiece 0x405E, 0x0500, 0, -56
    PackedSpritePiece 0x4056, 0x0700, 16, -58
    PackedSpritePiece 0x4852, 0x0500, -2, 25
    PackedSpritePiece 0x4852, 0x0500, -1, 13
    PackedSpritePiece 0x4852, 0x0500, -1, -40
    PackedSpritePiece 0x482E, 0x0F00, -32, 2
    PackedSpritePiece 0x483E, 0x0B00, -32, -22
    PackedSpritePiece 0xC84A, 0x0D00, 0, -14

FixedPairArena_AttackCueAOwner_Frame3:
    PackedSpritePiece 0x4876, 0x0500, 0, -8
    PackedSpritePiece 0x486E, 0x0700, 16, -8
    PackedSpritePiece 0x485E, 0x0500, 0, 40
    PackedSpritePiece 0x4856, 0x0700, 16, 42
    PackedSpritePiece 0x405E, 0x0500, 0, -56
    PackedSpritePiece 0x4056, 0x0700, 16, -58
    PackedSpritePiece 0x4852, 0x0500, -1, 27
    PackedSpritePiece 0x4852, 0x0500, 2, 17
    PackedSpritePiece 0x4852, 0x0500, -1, -39
    PackedSpritePiece 0x4852, 0x0500, 1, -24
    PackedSpritePiece 0x482E, 0x0F00, -30, 5
    PackedSpritePiece 0x483E, 0x0B00, -30, -19
    PackedSpritePiece 0xC84A, 0x0D00, 2, -11

FixedPairArena_AttackCueAOwner_Frame4:
    PackedSpritePiece 0x4876, 0x0500, 0, -8
    PackedSpritePiece 0x486E, 0x0700, 16, -8
    PackedSpritePiece 0x485E, 0x0500, 0, 40
    PackedSpritePiece 0x4856, 0x0700, 16, 42
    PackedSpritePiece 0x405E, 0x0500, 0, -56
    PackedSpritePiece 0x4056, 0x0700, 16, -58
    PackedSpritePiece 0x4852, 0x0500, -1, 28
    PackedSpritePiece 0x4852, 0x0500, 2, 19
    PackedSpritePiece 0x4852, 0x0500, 0, -38
    PackedSpritePiece 0x4852, 0x0500, 2, -21
    PackedSpritePiece 0x482E, 0x0F00, -28, 8
    PackedSpritePiece 0x483E, 0x0B00, -28, -16
    PackedSpritePiece 0xC84A, 0x0D00, 4, -8

FixedPairArena_AttackCueAOwner_Frame5:
    PackedSpritePiece 0x4876, 0x0500, 0, -8
    PackedSpritePiece 0x486E, 0x0700, 16, -8
    PackedSpritePiece 0x485E, 0x0500, 0, 40
    PackedSpritePiece 0x4856, 0x0700, 16, 42
    PackedSpritePiece 0x405E, 0x0500, 0, -56
    PackedSpritePiece 0x4056, 0x0700, 16, -58
    PackedSpritePiece 0x482E, 0x0F00, -26, 13
    PackedSpritePiece 0x4852, 0x0500, -1, 30
    PackedSpritePiece 0x4852, 0x0500, 3, 23
    PackedSpritePiece 0x4852, 0x0500, 1, -35
    PackedSpritePiece 0x4852, 0x0500, 4, -16
    PackedSpritePiece 0x483E, 0x0B00, -26, -11
    PackedSpritePiece 0xC84A, 0x0D00, 6, -3

FixedPairArena_AttackCueAOwner_Frame6:
    PackedSpritePiece 0x4868, 0x0600, 1, 2
    PackedSpritePiece 0x4862, 0x0600, 25, 0
    PackedSpritePiece 0x4868, 0x0600, 1, 55
    PackedSpritePiece 0x4862, 0x0600, 25, 53
    PackedSpritePiece 0x405E, 0x0500, 0, -56
    PackedSpritePiece 0x4056, 0x0700, 16, -58
    PackedSpritePiece 0x4852, 0x0500, 1, 41
    PackedSpritePiece 0x4852, 0x0500, 4, 30
    PackedSpritePiece 0x4852, 0x0500, 1, -34
    PackedSpritePiece 0x4852, 0x0500, 5, -14
    PackedSpritePiece 0x482E, 0x0F00, -24, 16
    PackedSpritePiece 0x483E, 0x0B00, -24, -8
    PackedSpritePiece 0xC84A, 0x0D00, 8, 0

FixedPairArena_AttackCueAOwner_Frame7:
    PackedSpritePiece 0x4876, 0x0500, 0, -8
    PackedSpritePiece 0x486E, 0x0700, 16, -8
    PackedSpritePiece 0x485E, 0x0500, 0, 40
    PackedSpritePiece 0x4856, 0x0700, 16, 42
    PackedSpritePiece 0x405E, 0x0500, 0, -56
    PackedSpritePiece 0x4056, 0x0700, 16, -58
    PackedSpritePiece 0x4852, 0x0500, 0, 29
    PackedSpritePiece 0x4852, 0x0500, 2, 20
    PackedSpritePiece 0x4852, 0x0500, 0, -37
    PackedSpritePiece 0x4852, 0x0500, 3, -21
    PackedSpritePiece 0x482E, 0x0F00, -28, 8
    PackedSpritePiece 0x483E, 0x0B00, -28, -16
    PackedSpritePiece 0xC84A, 0x0D00, 4, -8

FixedPairArena_AttackCueAOwner_Frame8:
    PackedSpritePiece 0x4876, 0x0500, 0, -8
    PackedSpritePiece 0x486E, 0x0700, 16, -8
    PackedSpritePiece 0x485E, 0x0500, 0, 40
    PackedSpritePiece 0x4856, 0x0700, 16, 42
    PackedSpritePiece 0x405E, 0x0500, 0, -56
    PackedSpritePiece 0x4056, 0x0700, 16, -58
    PackedSpritePiece 0x4852, 0x0500, -1, 26
    PackedSpritePiece 0x4852, 0x0500, 0, 14
    PackedSpritePiece 0x4852, 0x0500, -1, -39
    PackedSpritePiece 0x4852, 0x0500, 2, -25
    PackedSpritePiece 0x482E, 0x0F00, -30, 5
    PackedSpritePiece 0x483E, 0x0B00, -30, -19
    PackedSpritePiece 0xC84A, 0x0D00, 2, -11

FixedPairArena_AttackCueAOwner_Frame9:
    PackedSpritePiece 0x4876, 0x0500, 0, -8
    PackedSpritePiece 0x486E, 0x0700, 16, -8
    PackedSpritePiece 0x485E, 0x0500, 0, 40
    PackedSpritePiece 0x4856, 0x0700, 16, 42
    PackedSpritePiece 0x405E, 0x0500, 0, -56
    PackedSpritePiece 0x4056, 0x0700, 16, -58
    PackedSpritePiece 0x4852, 0x0500, -1, 25
    PackedSpritePiece 0x4852, 0x0500, 0, 12
    PackedSpritePiece 0x4852, 0x0500, -1, -41
    PackedSpritePiece 0x482E, 0x0F00, -32, 2
    PackedSpritePiece 0x483E, 0x0B00, -32, -22
    PackedSpritePiece 0xC84A, 0x0D00, 0, -14

FixedPairArena_AlternateCloseRangeOwnerAnimation:
    SpriteWordFrame FixedPairArena_ArenaAdvanceOwner_Frame0, 0x000B
FixedPairArena_AlternateCloseRangeOwner_Timing1:
    SpriteWordFrame FixedPairArena_ArenaAdvanceOwner_Frame0, 0x0003
FixedPairArena_AlternateCloseRangeOwner_Timing2:
    SpriteWordFrame FixedPairArena_AlternateCloseRangeOwner_Frame1, 0x0003
FixedPairArena_AlternateCloseRangeOwner_Timing3:
    SpriteWordFrame FixedPairArena_AlternateCloseRangeOwner_Frame2, 0x0002
FixedPairArena_AlternateCloseRangeOwner_Timing4:
    SpriteWordFrame FixedPairArena_AlternateCloseRangeOwner_Frame3, 0x0001
FixedPairArena_AlternateCloseRangeOwner_Timing5:
    SpriteWordFrame FixedPairArena_AlternateCloseRangeOwner_Frame4, 0x0003
FixedPairArena_AlternateCloseRangeOwner_Timing6:
    SpriteWordFrame FixedPairArena_AlternateCloseRangeOwner_Frame5, 0x00FF
FixedPairArena_AlternateCloseRangeOwner_Timing7:
    SpriteWordLoop FixedPairArena_AlternateCloseRangeOwnerAnimation
FixedPairArena_AlternateCloseRangeOwner_Frame1:
    PackedSpritePiece 0x4876, 0x0500, 0, -8
    PackedSpritePiece 0x486E, 0x0700, 16, -8
    PackedSpritePiece 0x485E, 0x0500, 0, 40
    PackedSpritePiece 0x4856, 0x0700, 16, 42
    PackedSpritePiece 0x405E, 0x0500, 0, -56
    PackedSpritePiece 0x4056, 0x0700, 16, -58
    PackedSpritePiece 0x4852, 0x0500, -1, 25
    PackedSpritePiece 0x4852, 0x0500, 1, 13
    PackedSpritePiece 0x4852, 0x0500, -1, -41
    PackedSpritePiece 0x482E, 0x0F00, -30, 2
    PackedSpritePiece 0x483E, 0x0B00, -30, -22
    PackedSpritePiece 0xC84A, 0x0D00, 2, -14

FixedPairArena_AlternateCloseRangeOwner_Frame2:
    PackedSpritePiece 0x4876, 0x0500, 0, -8
    PackedSpritePiece 0x486E, 0x0700, 16, -8
    PackedSpritePiece 0x485E, 0x0500, 0, 40
    PackedSpritePiece 0x4856, 0x0700, 16, 42
    PackedSpritePiece 0x405E, 0x0500, 0, -56
    PackedSpritePiece 0x4056, 0x0700, 16, -58
    PackedSpritePiece 0x4852, 0x0500, -1, 24
    PackedSpritePiece 0x4852, 0x0500, 0, 10
    PackedSpritePiece 0x4852, 0x0500, -1, -42
    PackedSpritePiece 0x4852, 0x0500, 0, -29
    PackedSpritePiece 0x482E, 0x0F00, -32, -2
    PackedSpritePiece 0x483E, 0x0B00, -32, -26
    PackedSpritePiece 0xC84A, 0x0D00, 0, -18

FixedPairArena_AlternateCloseRangeOwner_Frame3:
    PackedSpritePiece 0x4876, 0x0500, 0, -8
    PackedSpritePiece 0x486E, 0x0700, 16, -8
    PackedSpritePiece 0x485E, 0x0500, 0, 40
    PackedSpritePiece 0x4856, 0x0700, 16, 42
    PackedSpritePiece 0x405E, 0x0500, 0, -56
    PackedSpritePiece 0x4056, 0x0700, 16, -58
    PackedSpritePiece 0x4852, 0x0500, -1, 23
    PackedSpritePiece 0x4852, 0x0500, -1, 9
    PackedSpritePiece 0x4852, 0x0500, -2, -42
    PackedSpritePiece 0x4852, 0x0500, -1, -30
    PackedSpritePiece 0x482E, 0x0F00, -33, -3
    PackedSpritePiece 0x483E, 0x0B00, -33, -27
    PackedSpritePiece 0xC84A, 0x0D00, -1, -19

FixedPairArena_AlternateCloseRangeOwner_Frame4:
    PackedSpritePiece 0x4876, 0x0500, 0, -8
    PackedSpritePiece 0x486E, 0x0700, 16, -8
    PackedSpritePiece 0x485E, 0x0500, 0, 40
    PackedSpritePiece 0x4856, 0x0700, 16, 42
    PackedSpritePiece 0x405E, 0x0500, 0, -56
    PackedSpritePiece 0x4056, 0x0700, 16, -58
    PackedSpritePiece 0x4852, 0x0500, -1, 23
    PackedSpritePiece 0x4852, 0x0500, -2, 8
    PackedSpritePiece 0x4852, 0x0500, -2, -43
    PackedSpritePiece 0x4852, 0x0500, -2, -31
    PackedSpritePiece 0x482E, 0x0F00, -34, -4
    PackedSpritePiece 0x483E, 0x0B00, -34, -28
    PackedSpritePiece 0xC84A, 0x0D00, -2, -20

FixedPairArena_AlternateCloseRangeOwner_Frame5:
    PackedSpritePiece 0x4876, 0x0500, 0, -8
    PackedSpritePiece 0x486E, 0x0700, 16, -8
    PackedSpritePiece 0x485E, 0x0500, 0, 40
    PackedSpritePiece 0x4856, 0x0700, 16, 42
    PackedSpritePiece 0x405E, 0x0500, 0, -56
    PackedSpritePiece 0x4056, 0x0700, 16, -58
    PackedSpritePiece 0x4852, 0x0500, -2, 22
    PackedSpritePiece 0x4852, 0x0500, -4, 7
    PackedSpritePiece 0x4852, 0x0500, -3, -43
    PackedSpritePiece 0x4852, 0x0500, -5, -31
    PackedSpritePiece 0x482E, 0x0F00, -36, -4
    PackedSpritePiece 0x483E, 0x0B00, -36, -28
    PackedSpritePiece 0xC84A, 0x0D00, -4, -20

FixedPairArena_AttackCueBOwnerAnimation:
    SpriteWordFrame FixedPairArena_AlternateCloseRangeOwner_Frame5, 0x0003
FixedPairArena_AttackCueBOwner_Timing1:
    SpriteWordFrame FixedPairArena_AttackCueBOwner_Frame1, 0x0002
FixedPairArena_AttackCueBOwner_Timing2:
    SpriteWordFrame FixedPairArena_AttackCueBOwner_Frame2, 0x0002
FixedPairArena_AttackCueBOwner_Timing3:
    SpriteWordFrame FixedPairArena_AttackCueBOwner_Frame3, 0x0001
FixedPairArena_AttackCueBOwner_Timing4:
    SpriteWordFrame FixedPairArena_AttackCueBOwner_Frame4, 0x0001
FixedPairArena_AttackCueBOwner_Timing5:
    SpriteWordFrame FixedPairArena_AttackCueBOwner_Frame5, 0x0001
FixedPairArena_AttackCueBOwner_Timing6:
    SpriteWordFrame FixedPairArena_AttackCueBOwner_Frame6, 0x000D
FixedPairArena_AttackCueBOwner_Timing7:
    SpriteWordFrame FixedPairArena_AttackCueBOwner_Frame7, 0x0002
FixedPairArena_AttackCueBOwner_Timing8:
    SpriteWordFrame FixedPairArena_AttackCueBOwner_Frame8, 0x0003
FixedPairArena_AttackCueBOwner_Timing9:
    SpriteWordFrame FixedPairArena_AttackCueBOwner_Frame9, 0x0004
FixedPairArena_AttackCueBOwner_Timing10:
    SpriteWordFrame FixedPairArena_ArenaAdvanceOwner_Frame0, 0x00FF
FixedPairArena_AttackCueBOwner_Timing11:
    SpriteWordLoop FixedPairArena_AttackCueBOwnerAnimation
FixedPairArena_AttackCueBOwner_Frame1:
    PackedSpritePiece 0x4876, 0x0500, 0, -8
    PackedSpritePiece 0x486E, 0x0700, 16, -8
    PackedSpritePiece 0x485E, 0x0500, 0, 40
    PackedSpritePiece 0x4856, 0x0700, 16, 42
    PackedSpritePiece 0x405E, 0x0500, 0, -56
    PackedSpritePiece 0x4056, 0x0700, 16, -58
    PackedSpritePiece 0x4852, 0x0500, -2, 24
    PackedSpritePiece 0x4852, 0x0500, -3, 10
    PackedSpritePiece 0x4852, 0x0500, -2, -42
    PackedSpritePiece 0x4852, 0x0500, -3, -29
    PackedSpritePiece 0x482E, 0x0F00, -34, -1
    PackedSpritePiece 0x483E, 0x0B00, -34, -25
    PackedSpritePiece 0xC84A, 0x0D00, -2, -17

FixedPairArena_AttackCueBOwner_Frame2:
    PackedSpritePiece 0x4876, 0x0500, 0, -8
    PackedSpritePiece 0x486E, 0x0700, 16, -8
    PackedSpritePiece 0x485E, 0x0500, 0, 40
    PackedSpritePiece 0x4856, 0x0700, 16, 42
    PackedSpritePiece 0x405E, 0x0500, 0, -56
    PackedSpritePiece 0x4056, 0x0700, 16, -58
    PackedSpritePiece 0x4852, 0x0500, -1, 25
    PackedSpritePiece 0x4852, 0x0500, 0, 12
    PackedSpritePiece 0x4852, 0x0500, -2, -41
    PackedSpritePiece 0x4852, 0x0500, -1, -26
    PackedSpritePiece 0x482E, 0x0F00, -32, 2
    PackedSpritePiece 0x483E, 0x0B00, -32, -22
    PackedSpritePiece 0xC84A, 0x0D00, 0, -14

FixedPairArena_AttackCueBOwner_Frame3:
    PackedSpritePiece 0x4876, 0x0500, 0, -8
    PackedSpritePiece 0x486E, 0x0700, 16, -8
    PackedSpritePiece 0x485E, 0x0500, 0, 40
    PackedSpritePiece 0x4856, 0x0700, 16, 42
    PackedSpritePiece 0x405E, 0x0500, 0, -56
    PackedSpritePiece 0x4056, 0x0700, 16, -58
    PackedSpritePiece 0x4852, 0x0500, 0, 26
    PackedSpritePiece 0x4852, 0x0500, 2, 15
    PackedSpritePiece 0x4852, 0x0500, -1, -39
    PackedSpritePiece 0x4852, 0x0500, 1, -23
    PackedSpritePiece 0x482E, 0x0F00, -30, 5
    PackedSpritePiece 0x483E, 0x0B00, -30, -19
    PackedSpritePiece 0xC84A, 0x0D00, 2, -11

FixedPairArena_AttackCueBOwner_Frame4:
    PackedSpritePiece 0x4876, 0x0500, 0, -8
    PackedSpritePiece 0x486E, 0x0700, 16, -8
    PackedSpritePiece 0x485E, 0x0500, 0, 40
    PackedSpritePiece 0x4856, 0x0700, 16, 42
    PackedSpritePiece 0x405E, 0x0500, 0, -56
    PackedSpritePiece 0x4056, 0x0700, 16, -58
    PackedSpritePiece 0x4852, 0x0500, 0, 28
    PackedSpritePiece 0x4852, 0x0500, 4, 19
    PackedSpritePiece 0x4852, 0x0500, -1, -37
    PackedSpritePiece 0x4852, 0x0500, 2, -21
    PackedSpritePiece 0x482E, 0x0F00, -28, 8
    PackedSpritePiece 0x483E, 0x0B00, -28, -16
    PackedSpritePiece 0xC84A, 0x0D00, 4, -8

FixedPairArena_AttackCueBOwner_Frame5:
    PackedSpritePiece 0x4868, 0x0600, 1, 2
    PackedSpritePiece 0x4862, 0x0600, 25, 0
    PackedSpritePiece 0x4868, 0x0600, 1, 55
    PackedSpritePiece 0x4862, 0x0600, 25, 53
    PackedSpritePiece 0x405E, 0x0500, 0, -56
    PackedSpritePiece 0x4056, 0x0700, 16, -58
    PackedSpritePiece 0x4852, 0x0500, 3, 39
    PackedSpritePiece 0x4852, 0x0500, 7, 23
    PackedSpritePiece 0x4852, 0x0500, 0, -35
    PackedSpritePiece 0x4852, 0x0500, 4, -16
    PackedSpritePiece 0x482E, 0x0F00, -26, 13
    PackedSpritePiece 0x483E, 0x0B00, -26, -11
    PackedSpritePiece 0xC84A, 0x0D00, 6, -3

FixedPairArena_AttackCueBOwner_Frame6:
    PackedSpritePiece 0x4868, 0x0600, 1, 2
    PackedSpritePiece 0x4862, 0x0600, 25, 0
    PackedSpritePiece 0x4868, 0x0600, 1, 55
    PackedSpritePiece 0x4862, 0x0600, 25, 53
    PackedSpritePiece 0x405E, 0x0500, 0, -56
    PackedSpritePiece 0x4056, 0x0700, 16, -58
    PackedSpritePiece 0x4852, 0x0500, 3, 40
    PackedSpritePiece 0x4852, 0x0500, 8, 26
    PackedSpritePiece 0x4852, 0x0500, 2, -33
    PackedSpritePiece 0x4852, 0x0500, 6, -13
    PackedSpritePiece 0x482E, 0x0F00, -24, 16
    PackedSpritePiece 0x483E, 0x0B00, -24, -8
    PackedSpritePiece 0xC84A, 0x0D00, 8, 0

FixedPairArena_AttackCueBOwner_Frame7:
    PackedSpritePiece 0x4876, 0x0500, 0, -8
    PackedSpritePiece 0x486E, 0x0700, 16, -8
    PackedSpritePiece 0x485E, 0x0500, 0, 40
    PackedSpritePiece 0x4856, 0x0700, 16, 42
    PackedSpritePiece 0x405E, 0x0500, 0, -56
    PackedSpritePiece 0x4056, 0x0700, 16, -58
    PackedSpritePiece 0x4852, 0x0500, 1, 28
    PackedSpritePiece 0x4852, 0x0500, 0, -37
    PackedSpritePiece 0x4852, 0x0500, 3, -20
    PackedSpritePiece 0x482E, 0x0F00, -28, 8
    PackedSpritePiece 0x483E, 0x0B00, -28, -16
    PackedSpritePiece 0xC84A, 0x0D00, 4, -8

FixedPairArena_AttackCueBOwner_Frame8:
    PackedSpritePiece 0x4876, 0x0500, 0, -8
    PackedSpritePiece 0x486E, 0x0700, 16, -8
    PackedSpritePiece 0x485E, 0x0500, 0, 40
    PackedSpritePiece 0x4856, 0x0700, 16, 42
    PackedSpritePiece 0x405E, 0x0500, 0, -56
    PackedSpritePiece 0x4056, 0x0700, 16, -58
    PackedSpritePiece 0x4852, 0x0500, 0, 26
    PackedSpritePiece 0x4852, 0x0500, 3, 15
    PackedSpritePiece 0x4852, 0x0500, -1, -39
    PackedSpritePiece 0x4852, 0x0500, 1, -24
    PackedSpritePiece 0x482E, 0x0F00, -30, 5
    PackedSpritePiece 0x483E, 0x0B00, -30, -19
    PackedSpritePiece 0xC84A, 0x0D00, 2, -11

FixedPairArena_AttackCueBOwner_Frame9:
    PackedSpritePiece 0x4876, 0x0500, 0, -8
    PackedSpritePiece 0x486E, 0x0700, 16, -8
    PackedSpritePiece 0x485E, 0x0500, 0, 40
    PackedSpritePiece 0x4856, 0x0700, 16, 42
    PackedSpritePiece 0x405E, 0x0500, 0, -56
    PackedSpritePiece 0x4056, 0x0700, 16, -58
    PackedSpritePiece 0x4852, 0x0500, -1, 25
    PackedSpritePiece 0x4852, 0x0500, 0, 13
    PackedSpritePiece 0x4852, 0x0500, -1, -41
    PackedSpritePiece 0x482E, 0x0F00, -32, 2
    PackedSpritePiece 0x483E, 0x0B00, -32, -22
    PackedSpritePiece 0xC84A, 0x0D00, 0, -14

FixedPairArena_LongRangeStrikeOwnerAnimation:
    SpriteWordFrame FixedPairArena_ArenaAdvanceOwner_Frame0, 0x0004
FixedPairArena_LongRangeStrikeOwner_Timing1:
    SpriteWordFrame FixedPairArena_LongRangeStrikeOwner_Frame1, 0x0004
FixedPairArena_LongRangeStrikeOwner_Timing2:
    SpriteWordFrame FixedPairArena_LongRangeStrikeOwner_Frame2, 0x0003
FixedPairArena_LongRangeStrikeOwner_Timing3:
    SpriteWordFrame FixedPairArena_LongRangeStrikeOwner_Frame3, 0x0002
FixedPairArena_LongRangeStrikeOwner_Timing4:
    SpriteWordFrame FixedPairArena_StrikeOwnerFrame, 0x00FF
FixedPairArena_LongRangeStrikeOwner_Timing5:
    SpriteWordLoop FixedPairArena_LongRangeStrikeOwnerAnimation
FixedPairArena_LongRangeStrikeOwner_Frame1:
    PackedSpritePiece 0x4876, 0x0500, 0, -8
    PackedSpritePiece 0x486E, 0x0700, 16, -8
    PackedSpritePiece 0x485E, 0x0500, 0, 40
    PackedSpritePiece 0x4856, 0x0700, 16, 42
    PackedSpritePiece 0x405E, 0x0500, 0, -56
    PackedSpritePiece 0x4056, 0x0700, 16, -58
    PackedSpritePiece 0x4852, 0x0500, -1, 24
    PackedSpritePiece 0x4852, 0x0500, 0, 11
    PackedSpritePiece 0x4852, 0x0500, -1, -42
    PackedSpritePiece 0x4852, 0x0500, 0, -29
    PackedSpritePiece 0x482E, 0x0F00, -32, 0
    PackedSpritePiece 0x483E, 0x0B00, -32, -24
    PackedSpritePiece 0xC84A, 0x0D00, 0, -16

FixedPairArena_LongRangeStrikeOwner_Frame2:
    PackedSpritePiece 0x4876, 0x0500, 0, -8
    PackedSpritePiece 0x486E, 0x0700, 16, -8
    PackedSpritePiece 0x485E, 0x0500, 0, 40
    PackedSpritePiece 0x4856, 0x0700, 16, 42
    PackedSpritePiece 0x405E, 0x0500, 0, -56
    PackedSpritePiece 0x4056, 0x0700, 16, -58
    PackedSpritePiece 0x4852, 0x0500, -1, 24
    PackedSpritePiece 0x4852, 0x0500, 1, 11
    PackedSpritePiece 0x4852, 0x0500, -1, -42
    PackedSpritePiece 0x4852, 0x0500, 1, -29
    PackedSpritePiece 0x482E, 0x0F00, -31, 0
    PackedSpritePiece 0x483E, 0x0B00, -31, -24
    PackedSpritePiece 0xC84A, 0x0D00, 1, -16

FixedPairArena_LongRangeStrikeOwner_Frame3:
    PackedSpritePiece 0x4876, 0x0500, 0, -8
    PackedSpritePiece 0x486E, 0x0700, 16, -8
    PackedSpritePiece 0x485E, 0x0500, 0, 40
    PackedSpritePiece 0x4856, 0x0700, 16, 42
    PackedSpritePiece 0x405E, 0x0500, 0, -56
    PackedSpritePiece 0x4056, 0x0700, 16, -58
    PackedSpritePiece 0x4852, 0x0500, 0, 24
    PackedSpritePiece 0x4852, 0x0500, 2, 11
    PackedSpritePiece 0x4852, 0x0500, 0, -42
    PackedSpritePiece 0x4852, 0x0500, 2, -29
    PackedSpritePiece 0x482E, 0x0F00, -30, 0
    PackedSpritePiece 0x483E, 0x0B00, -30, -24
    PackedSpritePiece 0xC84A, 0x0D00, 2, -16

FixedPairArena_StrikeOwnerFrame:
    PackedSpritePiece 0x4876, 0x0500, 0, -8
    PackedSpritePiece 0x486E, 0x0700, 16, -8
    PackedSpritePiece 0x485E, 0x0500, 0, 40
    PackedSpritePiece 0x4856, 0x0700, 16, 42
    PackedSpritePiece 0x405E, 0x0500, 0, -56
    PackedSpritePiece 0x4056, 0x0700, 16, -58
    PackedSpritePiece 0x4852, 0x0500, 0, 24
    PackedSpritePiece 0x4852, 0x0500, 3, 11
    PackedSpritePiece 0x4852, 0x0500, 0, -42
    PackedSpritePiece 0x4852, 0x0500, 3, -29
    PackedSpritePiece 0x482E, 0x0F00, -29, 0
    PackedSpritePiece 0x483E, 0x0B00, -29, -24
    PackedSpritePiece 0xC84A, 0x0D00, 3, -16

FixedPairArena_AimResumeOwnerAnimation:
    SpriteWordFrame FixedPairArena_StrikeOwnerFrame, 0x0004
FixedPairArena_AimResumeOwner_Timing1:
    SpriteWordFrame FixedPairArena_LongRangeStrikeOwner_Frame3, 0x0003
FixedPairArena_AimResumeOwner_Timing2:
    SpriteWordFrame FixedPairArena_LongRangeStrikeOwner_Frame2, 0x0004
FixedPairArena_AimResumeOwner_Timing3:
    SpriteWordFrame FixedPairArena_LongRangeStrikeOwner_Frame1, 0x0005
FixedPairArena_AimResumeOwner_Timing4:
    SpriteWordFrame FixedPairArena_ArenaAdvanceOwner_Frame0, 0x00FF
FixedPairArena_AimResumeOwner_Timing5:
    SpriteWordLoop FixedPairArena_AimResumeOwnerAnimation
FixedPairArena_ArcLaunchOrDefeatOwnerAnimation:
    SpriteWordFrame FixedPairArena_ArenaAdvanceOwner_Frame0, 0x0004
FixedPairArena_ArcLaunchOrDefeatOwner_Timing1:
    SpriteWordFrame FixedPairArena_ArcLaunchOrDefeatOwner_Frame1, 0x0003
FixedPairArena_ArcLaunchOrDefeatOwner_Timing2:
    SpriteWordFrame FixedPairArena_ArcLaunchOrDefeatOwner_Frame2, 0x0004
FixedPairArena_ArcLaunchOrDefeatOwner_Timing3:
    SpriteWordFrame FixedPairArena_ArcLaunchOrDefeatOwner_Frame3, 0x00FF
FixedPairArena_ArcLaunchOrDefeatOwner_Timing4:
    SpriteWordLoop FixedPairArena_ArcLaunchOrDefeatOwnerAnimation
FixedPairArena_ArcLaunchOrDefeatOwner_Frame1:
    PackedSpritePiece 0x4876, 0x0500, 0, -8
    PackedSpritePiece 0x486E, 0x0700, 16, -8
    PackedSpritePiece 0x485E, 0x0500, 0, 40
    PackedSpritePiece 0x4856, 0x0700, 16, 42
    PackedSpritePiece 0x405E, 0x0500, 0, -56
    PackedSpritePiece 0x4056, 0x0700, 16, -58
    PackedSpritePiece 0x4852, 0x0500, 1, 24
    PackedSpritePiece 0x4852, 0x0500, 7, 11
    PackedSpritePiece 0x4852, 0x0500, 1, -42
    PackedSpritePiece 0x482E, 0x0F00, -23, 0
    PackedSpritePiece 0x483E, 0x0B00, -23, -24
    PackedSpritePiece 0xC84A, 0x0D00, 9, -16

FixedPairArena_ArcLaunchOrDefeatOwner_Frame2:
    PackedSpritePiece 0x4876, 0x0500, 0, -8
    PackedSpritePiece 0x486E, 0x0700, 16, -8
    PackedSpritePiece 0x485E, 0x0500, 0, 40
    PackedSpritePiece 0x4856, 0x0700, 16, 42
    PackedSpritePiece 0x405E, 0x0500, 0, -56
    PackedSpritePiece 0x4056, 0x0700, 16, -58
    PackedSpritePiece 0x4852, 0x0500, 2, 24
    PackedSpritePiece 0x4852, 0x0500, 9, 11
    PackedSpritePiece 0x4852, 0x0500, 2, -42
    PackedSpritePiece 0x482E, 0x0F00, -22, 0
    PackedSpritePiece 0x483E, 0x0B00, -22, -24
    PackedSpritePiece 0xC84A, 0x0D00, 10, -16

FixedPairArena_ArcLaunchOrDefeatOwner_Frame3:
    PackedSpritePiece 0x4876, 0x0500, 0, -8
    PackedSpritePiece 0x486E, 0x0700, 16, -8
    PackedSpritePiece 0x485E, 0x0500, 0, 40
    PackedSpritePiece 0x4856, 0x0700, 16, 42
    PackedSpritePiece 0x405E, 0x0500, 0, -56
    PackedSpritePiece 0x4056, 0x0700, 16, -58
    PackedSpritePiece 0x4852, 0x0500, 3, 24
    PackedSpritePiece 0x4852, 0x0500, 10, 11
    PackedSpritePiece 0x4852, 0x0500, 3, -42
    PackedSpritePiece 0x482E, 0x0F00, -21, 0
    PackedSpritePiece 0x483E, 0x0B00, -21, -24
    PackedSpritePiece 0xC84A, 0x0D00, 11, -16

FixedPairArena_ArcFlightOwnerAnimation:
    SpriteWordFrame FixedPairArena_ArcFlightOwner_Frame0, 0x0003
FixedPairArena_ArcFlightOwner_Timing1:
    SpriteWordFrame FixedPairArena_ArcFlightOwner_Frame1, 0x0004
FixedPairArena_ArcFlightOwner_Timing2:
    SpriteWordFrame FixedPairArena_ArcFlightOwner_Frame2, 0x00FF
FixedPairArena_ArcFlightOwner_Timing3:
    SpriteWordLoop FixedPairArena_ArcFlightOwnerAnimation
FixedPairArena_ArcFlightOwner_Frame0:
    PackedSpritePiece 0x4876, 0x0500, 0, -8
    PackedSpritePiece 0x486E, 0x0700, 16, -8
    PackedSpritePiece 0x485E, 0x0500, 0, 36
    PackedSpritePiece 0x4856, 0x0700, 16, 38
    PackedSpritePiece 0x405E, 0x0500, 0, -52
    PackedSpritePiece 0x4056, 0x0700, 16, -54
    PackedSpritePiece 0x4852, 0x0500, 2, 22
    PackedSpritePiece 0x4852, 0x0500, 9, 11
    PackedSpritePiece 0x4852, 0x0500, 2, -40
    PackedSpritePiece 0x482E, 0x0F00, -22, 0
    PackedSpritePiece 0x483E, 0x0B00, -22, -24
    PackedSpritePiece 0xC84A, 0x0D00, 10, -16

FixedPairArena_ArcFlightOwner_Frame1:
    PackedSpritePiece 0x4876, 0x0500, 0, -8
    PackedSpritePiece 0x486E, 0x0700, 16, -8
    PackedSpritePiece 0x485E, 0x0500, 0, 32
    PackedSpritePiece 0x4856, 0x0700, 16, 34
    PackedSpritePiece 0x405E, 0x0500, 0, -48
    PackedSpritePiece 0x4056, 0x0700, 16, -50
    PackedSpritePiece 0x4852, 0x0500, -1, 20
    PackedSpritePiece 0x4852, 0x0500, 1, 10
    PackedSpritePiece 0x4852, 0x0500, -1, -37
    PackedSpritePiece 0x482E, 0x0F00, -31, 0
    PackedSpritePiece 0x483E, 0x0B00, -31, -24
    PackedSpritePiece 0xC84A, 0x0D00, 1, -16

FixedPairArena_ArcFlightOwner_Frame2:
    PackedSpritePiece 0x4876, 0x0500, 0, -8
    PackedSpritePiece 0x486E, 0x0700, 16, -8
    PackedSpritePiece 0x4868, 0x0600, 0, 26
    PackedSpritePiece 0x4862, 0x0600, 24, 24
    PackedSpritePiece 0x4068, 0x0600, 0, -42
    PackedSpritePiece 0x4062, 0x0600, 24, -40
    PackedSpritePiece 0x4852, 0x0500, -4, 17
    PackedSpritePiece 0x4852, 0x0500, -6, 9
    PackedSpritePiece 0x4852, 0x0500, -4, -34
    PackedSpritePiece 0x4852, 0x0500, -6, -27
    PackedSpritePiece 0x482E, 0x0F00, -40, 0
    PackedSpritePiece 0x483E, 0x0B00, -40, -24
    PackedSpritePiece 0xC84A, 0x0D00, -8, -16

FixedPairArena_ArcLandingOwnerAnimation:
    SpriteWordFrame FixedPairArena_ArcLandingOwner_Frame0, 0x0003
FixedPairArena_ArcLandingOwner_Timing1:
    SpriteWordFrame FixedPairArena_ArcLandingOwner_Frame1, 0x0002
FixedPairArena_ArcLandingOwner_Timing2:
    SpriteWordFrame FixedPairArena_ArcLandingOwner_Frame2, 0x0003
FixedPairArena_ArcLandingOwner_Timing3:
    SpriteWordFrame FixedPairArena_ArcLandingOwner_Frame3, 0x0004
FixedPairArena_ArcLandingOwner_Timing4:
    SpriteWordFrame FixedPairArena_ArcLandingOwner_Frame4, 0x0006
FixedPairArena_ArcLandingOwner_Timing5:
    SpriteWordFrame FixedPairArena_ArenaAdvanceOwner_Frame0, 0x00FF
FixedPairArena_ArcLandingOwner_Timing6:
    SpriteWordLoop FixedPairArena_ArcLandingOwnerAnimation
FixedPairArena_ArcLandingOwner_Frame0:
    PackedSpritePiece 0x4876, 0x0500, 0, -8
    PackedSpritePiece 0x486E, 0x0700, 16, -8
    PackedSpritePiece 0x485E, 0x0500, 0, 32
    PackedSpritePiece 0x4856, 0x0700, 16, 34
    PackedSpritePiece 0x405E, 0x0500, 0, -48
    PackedSpritePiece 0x4056, 0x0700, 16, -50
    PackedSpritePiece 0x4852, 0x0500, 0, 21
    PackedSpritePiece 0x4852, 0x0500, 2, 11
    PackedSpritePiece 0x4852, 0x0500, 1, -37
    PackedSpritePiece 0x482E, 0x0F00, -31, 0
    PackedSpritePiece 0x483E, 0x0B00, -31, -24
    PackedSpritePiece 0xC84A, 0x0D00, 1, -16

FixedPairArena_ArcLandingOwner_Frame1:
    PackedSpritePiece 0x4876, 0x0500, 0, -8
    PackedSpritePiece 0x486E, 0x0700, 16, -8
    PackedSpritePiece 0x485E, 0x0500, 0, 36
    PackedSpritePiece 0x4856, 0x0700, 16, 38
    PackedSpritePiece 0x405E, 0x0500, 0, -52
    PackedSpritePiece 0x4056, 0x0700, 16, -54
    PackedSpritePiece 0x4852, 0x0500, 3, 22
    PackedSpritePiece 0x4852, 0x0500, 9, 11
    PackedSpritePiece 0x4852, 0x0500, 3, -40
    PackedSpritePiece 0x482E, 0x0F00, -22, 0
    PackedSpritePiece 0x483E, 0x0B00, -22, -24
    PackedSpritePiece 0xC84A, 0x0D00, 10, -16

FixedPairArena_ArcLandingOwner_Frame2:
    PackedSpritePiece 0x4876, 0x0500, 0, -8
    PackedSpritePiece 0x486E, 0x0700, 16, -8
    PackedSpritePiece 0x485E, 0x0500, 0, 40
    PackedSpritePiece 0x4856, 0x0700, 16, 42
    PackedSpritePiece 0x405E, 0x0500, 0, -56
    PackedSpritePiece 0x4056, 0x0700, 16, -58
    PackedSpritePiece 0x4852, 0x0500, 4, 24
    PackedSpritePiece 0x4852, 0x0500, 11, 11
    PackedSpritePiece 0x4852, 0x0500, 4, -42
    PackedSpritePiece 0x482E, 0x0F00, -21, 0
    PackedSpritePiece 0x483E, 0x0B00, -21, -24
    PackedSpritePiece 0xC84A, 0x0D00, 11, -16

FixedPairArena_ArcLandingOwner_Frame3:
    PackedSpritePiece 0x4876, 0x0500, 0, -8
    PackedSpritePiece 0x486E, 0x0700, 16, -8
    PackedSpritePiece 0x485E, 0x0500, 0, 40
    PackedSpritePiece 0x4856, 0x0700, 16, 42
    PackedSpritePiece 0x405E, 0x0500, 0, -56
    PackedSpritePiece 0x4056, 0x0700, 16, -58
    PackedSpritePiece 0x4852, 0x0500, 3, 24
    PackedSpritePiece 0x4852, 0x0500, 9, 11
    PackedSpritePiece 0x4852, 0x0500, 3, -42
    PackedSpritePiece 0x482E, 0x0F00, -22, 0
    PackedSpritePiece 0x483E, 0x0B00, -22, -24
    PackedSpritePiece 0xC84A, 0x0D00, 10, -16

FixedPairArena_ArcLandingOwner_Frame4:
    PackedSpritePiece 0x4876, 0x0500, 0, -8
    PackedSpritePiece 0x486E, 0x0700, 16, -8
    PackedSpritePiece 0x485E, 0x0500, 0, 40
    PackedSpritePiece 0x4856, 0x0700, 16, 42
    PackedSpritePiece 0x405E, 0x0500, 0, -56
    PackedSpritePiece 0x4056, 0x0700, 16, -58
    PackedSpritePiece 0x4852, 0x0500, 2, 24
    PackedSpritePiece 0x4852, 0x0500, 7, 11
    PackedSpritePiece 0x4852, 0x0500, 2, -42
    PackedSpritePiece 0x482E, 0x0F00, -23, 0
    PackedSpritePiece 0x483E, 0x0B00, -23, -24
    PackedSpritePiece 0xC84A, 0x0D00, 9, -16

FixedPairArena_ArcRecoveryOwnerAnimation:
    SpriteWordFrame FixedPairArena_ArenaAdvanceOwner_Frame0, 0x0007
FixedPairArena_ArcRecoveryOwner_Timing1:
    SpriteWordFrame FixedPairArena_ArcRecoveryOwner_Frame1, 0x0004
FixedPairArena_ArcRecoveryOwner_Timing2:
    SpriteWordFrame FixedPairArena_ArcRecoveryOwner_Frame2, 0x0003
FixedPairArena_ArcRecoveryOwner_Timing3:
    SpriteWordFrame FixedPairArena_TimedArcCompleteOwnerFrame, 0x00FF
FixedPairArena_ArcRecoveryOwner_Timing4:
    SpriteWordLoop FixedPairArena_ArcRecoveryOwnerAnimation
FixedPairArena_ArcRecoveryOwner_Frame1:
    PackedSpritePiece 0x4876, 0x0500, 0, -8
    PackedSpritePiece 0x486E, 0x0700, 16, -8
    PackedSpritePiece 0x485E, 0x0500, 0, 40
    PackedSpritePiece 0x4856, 0x0700, 16, 42
    PackedSpritePiece 0x405E, 0x0500, 0, -56
    PackedSpritePiece 0x4056, 0x0700, 16, -58
    PackedSpritePiece 0x4852, 0x0500, 0, 26
    PackedSpritePiece 0x4852, 0x0500, 3, 15
    PackedSpritePiece 0x4852, 0x0500, 0, -41
    PackedSpritePiece 0x482E, 0x0F00, -27, 4
    PackedSpritePiece 0x483E, 0x0B00, -27, -20
    PackedSpritePiece 0xC84A, 0x0D00, 5, -12

FixedPairArena_ArcRecoveryOwner_Frame2:
    PackedSpritePiece 0x4876, 0x0500, 0, -8
    PackedSpritePiece 0x486E, 0x0700, 16, -8
    PackedSpritePiece 0x485E, 0x0500, 0, 40
    PackedSpritePiece 0x4856, 0x0700, 16, 42
    PackedSpritePiece 0x405E, 0x0500, 0, -56
    PackedSpritePiece 0x4056, 0x0700, 16, -58
    PackedSpritePiece 0x4852, 0x0500, 2, 30
    PackedSpritePiece 0x4852, 0x0500, 8, 23
    PackedSpritePiece 0x4852, 0x0500, 2, -40
    PackedSpritePiece 0x4852, 0x0500, 8, -17
    PackedSpritePiece 0x482E, 0x0F00, -22, 12
    PackedSpritePiece 0x483E, 0x0B00, -22, -12
    PackedSpritePiece 0xC84A, 0x0D00, 10, -4

FixedPairArena_TimedArcCompleteOwnerFrame:
    PackedSpritePiece 0x4868, 0x0600, 1, 1
    PackedSpritePiece 0x4862, 0x0600, 25, 0
    PackedSpritePiece 0x4868, 0x0600, 1, 55
    PackedSpritePiece 0x4862, 0x0600, 25, 53
    PackedSpritePiece 0x405E, 0x0500, 0, -56
    PackedSpritePiece 0x4056, 0x0700, 16, -58
    PackedSpritePiece 0x4852, 0x0500, 4, 41
    PackedSpritePiece 0x4852, 0x0500, 9, 28
    PackedSpritePiece 0x4852, 0x0500, 9, -13
    PackedSpritePiece 0x482E, 0x0F00, -21, 16
    PackedSpritePiece 0x483E, 0x0B00, -21, -8
    PackedSpritePiece 0xC84A, 0x0D00, 11, 0

FixedPairArena_PatternHoldOwnerAnimation:
    SpriteWordFrame FixedPairArena_TimedArcCompleteOwnerFrame, 0x0007
FixedPairArena_PatternHoldOwner_Timing1:
    SpriteWordFrame FixedPairArena_ArcRecoveryOwner_Frame2, 0x0003
FixedPairArena_PatternHoldOwner_Timing2:
    SpriteWordFrame FixedPairArena_ArcRecoveryOwner_Frame1, 0x0004
FixedPairArena_PatternHoldOwner_Timing3:
    SpriteWordFrame FixedPairArena_ArenaAdvanceOwner_Frame0, 0x00FF
FixedPairArena_PatternHoldOwner_Timing4:
    SpriteWordLoop FixedPairArena_PatternHoldOwnerAnimation
FixedPairArena_EntrySteeringFollowerAnimation:
    /* Fixed-pair follower timing. Paired durations match, but pose targets
     * and physical storage can differ; do not merge mirrored sequences. */
    SpriteWordFrame FixedPairArena_EntrySteeringFollower_Frame0, 0x0007
FixedPairArena_EntrySteeringFollower_Timing1:
    SpriteWordFrame FixedPairArena_EntrySteeringFollower_Frame1, 0x0005
FixedPairArena_EntrySteeringFollower_Timing2:
    SpriteWordFrame FixedPairArena_EntrySteeringFollower_Frame2, 0x0005
FixedPairArena_EntrySteeringFollower_Timing3:
    SpriteWordFrame FixedPairArena_EntrySteeringFollower_Frame3, 0x0007
FixedPairArena_EntrySteeringFollower_Timing4:
    SpriteWordFrame FixedPairArena_EntrySteeringFollower_Frame4, 0x0005
FixedPairArena_EntrySteeringFollower_Timing5:
    SpriteWordFrame FixedPairArena_EntrySteeringFollower_Frame5, 0x0005
FixedPairArena_EntrySteeringFollower_Timing6:
    SpriteWordFrame FixedPairArena_EntrySteeringFollower_Frame6, 0x0007
FixedPairArena_EntrySteeringFollower_Timing7:
    SpriteWordFrame FixedPairArena_EntrySteeringFollower_Frame7, 0x0005
FixedPairArena_EntrySteeringFollower_Timing8:
    SpriteWordFrame FixedPairArena_EntrySteeringFollower_Frame8, 0x0005
FixedPairArena_EntrySteeringFollower_Timing9:
    SpriteWordLoop FixedPairArena_EntrySteeringFollowerAnimation
FixedPairArena_EntrySteeringFollower_Frame0:
    PackedSpritePiece 0x4809, 0x0F00, 2, -15
    PackedSpritePiece 0x4819, 0x0C00, -6, -15
    PackedSpritePiece 0x4800, 0x0A00, 0, -29
    PackedSpritePiece 0x6852, 0x0500, -13, -29
    PackedSpritePiece 0xC8D2, 0x0A00, -32, -32

FixedPairArena_EntrySteeringFollower_Frame1:
    PackedSpritePiece 0x4809, 0x0F00, 1, -16
    PackedSpritePiece 0x4819, 0x0C00, -7, -16
    PackedSpritePiece 0x4800, 0x0A00, -1, -30
    PackedSpritePiece 0x6852, 0x0500, -13, -30
    PackedSpritePiece 0xC8D2, 0x0A00, -31, -30

FixedPairArena_EntrySteeringFollower_Frame2:
    PackedSpritePiece 0x4809, 0x0F00, 0, -17
    PackedSpritePiece 0x4819, 0x0C00, -8, -17
    PackedSpritePiece 0x4800, 0x0A00, -2, -31
    PackedSpritePiece 0x48D2, 0x0A00, -29, -29
    PackedSpritePiece 0xE852, 0x0500, -13, -31

FixedPairArena_EntrySteeringFollower_Frame3:
    PackedSpritePiece 0x4809, 0x0F00, -1, -18
    PackedSpritePiece 0x4819, 0x0C00, -9, -18
    PackedSpritePiece 0x4800, 0x0A00, -3, -32
    PackedSpritePiece 0x48D2, 0x0A00, -28, -28
    PackedSpritePiece 0xE852, 0x0500, -13, -32

FixedPairArena_EntrySteeringFollower_Frame4:
    PackedSpritePiece 0x4809, 0x0F00, 0, -19
    PackedSpritePiece 0x4819, 0x0C00, -8, -19
    PackedSpritePiece 0x4800, 0x0A00, -2, -33
    PackedSpritePiece 0x48D2, 0x0A00, -28, -30
    PackedSpritePiece 0xE852, 0x0500, -12, -32

FixedPairArena_EntrySteeringFollower_Frame5:
    PackedSpritePiece 0x4809, 0x0F00, 1, -20
    PackedSpritePiece 0x4819, 0x0C00, -7, -20
    PackedSpritePiece 0x4800, 0x0A00, -1, -34
    PackedSpritePiece 0x48D2, 0x0A00, -28, -34
    PackedSpritePiece 0xE852, 0x0500, -11, -32

FixedPairArena_EntrySteeringFollower_Frame6:
    PackedSpritePiece 0x4809, 0x0F00, 2, -21
    PackedSpritePiece 0x4819, 0x0C00, -6, -21
    PackedSpritePiece 0x4800, 0x0A00, 0, -35
    PackedSpritePiece 0x48D2, 0x0A00, -28, -36
    PackedSpritePiece 0xE852, 0x0500, -10, -32

FixedPairArena_EntrySteeringFollower_Frame7:
    PackedSpritePiece 0x4809, 0x0F00, 3, -19
    PackedSpritePiece 0x4819, 0x0C00, -5, -19
    PackedSpritePiece 0x4800, 0x0A00, 1, -33
    PackedSpritePiece 0x6852, 0x0500, -11, -31
    PackedSpritePiece 0xC8D2, 0x0A00, -29, -35

FixedPairArena_EntrySteeringFollower_Frame8:
    PackedSpritePiece 0x4809, 0x0F00, 3, -17
    PackedSpritePiece 0x4819, 0x0C00, -5, -17
    PackedSpritePiece 0x4800, 0x0A00, 1, -31
    PackedSpritePiece 0x6852, 0x0500, -12, -30
    PackedSpritePiece 0xC8D2, 0x0A00, -31, -34

FixedPairArena_LowVitalityIdleFollowerAnimation:
    SpriteWordFrame FixedPairArena_EntrySteeringFollower_Frame0, 0x0007
FixedPairArena_LowVitalityIdleFollower_Timing1:
    SpriteWordFrame FixedPairArena_EntrySteeringFollower_Frame8, 0x0005
FixedPairArena_LowVitalityIdleFollower_Timing2:
    SpriteWordFrame FixedPairArena_EntrySteeringFollower_Frame7, 0x0005
FixedPairArena_LowVitalityIdleFollower_Timing3:
    SpriteWordFrame FixedPairArena_EntrySteeringFollower_Frame6, 0x0007
FixedPairArena_LowVitalityIdleFollower_Timing4:
    SpriteWordFrame FixedPairArena_EntrySteeringFollower_Frame5, 0x0005
FixedPairArena_LowVitalityIdleFollower_Timing5:
    SpriteWordFrame FixedPairArena_EntrySteeringFollower_Frame4, 0x0005
FixedPairArena_LowVitalityIdleFollower_Timing6:
    SpriteWordFrame FixedPairArena_EntrySteeringFollower_Frame3, 0x0007
FixedPairArena_LowVitalityIdleFollower_Timing7:
    SpriteWordFrame FixedPairArena_EntrySteeringFollower_Frame2, 0x0005
FixedPairArena_LowVitalityIdleFollower_Timing8:
    SpriteWordFrame FixedPairArena_EntrySteeringFollower_Frame1, 0x0005
FixedPairArena_LowVitalityIdleFollower_Timing9:
    SpriteWordLoop FixedPairArena_LowVitalityIdleFollowerAnimation
FixedPairArena_ArenaAdvanceFollowerAnimation:
    SpriteWordFrame FixedPairArena_ArenaAdvanceFollower_Frame0, 0x0009
FixedPairArena_ArenaAdvanceFollower_Timing1:
    SpriteWordFrame FixedPairArena_ArenaAdvanceFollower_Frame1, 0x0007
FixedPairArena_ArenaAdvanceFollower_Timing2:
    SpriteWordFrame FixedPairArena_ArenaAdvanceFollower_Frame2, 0x0005
FixedPairArena_ArenaAdvanceFollower_Timing3:
    SpriteWordFrame FixedPairArena_ArenaAdvanceFollower_Frame3, 0x0003
FixedPairArena_ArenaAdvanceFollower_Timing4:
    SpriteWordFrame FixedPairArena_ArenaAdvanceFollower_Frame4, 0x0005
FixedPairArena_ArenaAdvanceFollower_Timing5:
    SpriteWordFrame FixedPairArena_ArenaAdvanceFollower_Frame5, 0x0007
FixedPairArena_ArenaAdvanceFollower_Timing6:
    SpriteWordLoop FixedPairArena_ArenaAdvanceFollowerAnimation
FixedPairArena_ArenaAdvanceFollower_Frame0:
    PackedSpritePiece 0x4809, 0x0F00, 3, -18
    PackedSpritePiece 0x4819, 0x0C00, -5, -18
    PackedSpritePiece 0x4800, 0x0A00, 1, -32
    PackedSpritePiece 0x6852, 0x0500, -13, -33
    PackedSpritePiece 0xC8D2, 0x0A00, -32, -32

FixedPairArena_ArenaAdvanceFollower_Frame1:
    PackedSpritePiece 0x4809, 0x0F00, 2, -18
    PackedSpritePiece 0x4819, 0x0C00, -6, -18
    PackedSpritePiece 0x4800, 0x0A00, 0, -32
    PackedSpritePiece 0x6852, 0x0500, -13, -33
    PackedSpritePiece 0xC8D2, 0x0A00, -31, -32

FixedPairArena_ArenaAdvanceFollower_Frame2:
    PackedSpritePiece 0x4809, 0x0F00, 3, -18
    PackedSpritePiece 0x4819, 0x0C00, -5, -18
    PackedSpritePiece 0x4800, 0x0A00, 1, -32
    PackedSpritePiece 0x6852, 0x0500, -12, -33
    PackedSpritePiece 0xC8D2, 0x0A00, -29, -32

FixedPairArena_ArenaAdvanceFollower_Frame3:
    PackedSpritePiece 0x4809, 0x0F00, 4, -18
    PackedSpritePiece 0x4819, 0x0C00, -4, -18
    PackedSpritePiece 0x4800, 0x0A00, 2, -32
    PackedSpritePiece 0x6852, 0x0500, -10, -33
    PackedSpritePiece 0xC8D2, 0x0A00, -27, -32

FixedPairArena_ArenaAdvanceFollower_Frame4:
    PackedSpritePiece 0x4809, 0x0F00, 5, -18
    PackedSpritePiece 0x4819, 0x0C00, -3, -18
    PackedSpritePiece 0x4800, 0x0A00, 3, -32
    PackedSpritePiece 0x6852, 0x0500, -10, -33
    PackedSpritePiece 0xC8D2, 0x0A00, -29, -32

FixedPairArena_ArenaAdvanceFollower_Frame5:
    PackedSpritePiece 0x4809, 0x0F00, 4, -18
    PackedSpritePiece 0x4819, 0x0C00, -4, -18
    PackedSpritePiece 0x4800, 0x0A00, 2, -32
    PackedSpritePiece 0x6852, 0x0500, -11, -33
    PackedSpritePiece 0xC8D2, 0x0A00, -31, -32

FixedPairArena_CloseRangeAttackFollowerAnimation:
    SpriteWordFrame FixedPairArena_CloseRangeAttackFollower_Frame0, 0x0005
FixedPairArena_CloseRangeAttackFollower_Timing1:
    SpriteWordFrame FixedPairArena_CloseRangeAttackFollower_Frame1, 0x0003
FixedPairArena_CloseRangeAttackFollower_Timing2:
    SpriteWordFrame FixedPairArena_CloseRangeAttackFollower_Frame2, 0x0003
FixedPairArena_CloseRangeAttackFollower_Timing3:
    SpriteWordFrame FixedPairArena_CloseRangeAttackFollower_Frame3, 0x0002
FixedPairArena_CloseRangeAttackFollower_Timing4:
    SpriteWordFrame FixedPairArena_CloseRangeAttackFollower_Frame4, 0x0002
FixedPairArena_CloseRangeAttackFollower_Timing5:
    SpriteWordFrame FixedPairArena_CloseRangeAttackFollower_Frame5, 0x0003
FixedPairArena_CloseRangeAttackFollower_Timing6:
    SpriteWordFrame FixedPairArena_CloseRangeAttackFollower_Frame6, 0x00FF
FixedPairArena_CloseRangeAttackFollower_Timing7:
    SpriteWordLoop FixedPairArena_CloseRangeAttackFollowerAnimation
FixedPairArena_CloseRangeAttackFollower_Frame0:
    PackedSpritePiece 0x4809, 0x0F00, 2, -18
    PackedSpritePiece 0x4819, 0x0C00, -6, -18
    PackedSpritePiece 0x4800, 0x0A00, 0, -32
    PackedSpritePiece 0x6852, 0x0500, -13, -33
    PackedSpritePiece 0xC8D2, 0x0A00, -32, -32

FixedPairArena_CloseRangeAttackFollower_Frame1:
    PackedSpritePiece 0x4809, 0x0F00, 3, -17
    PackedSpritePiece 0x4819, 0x0C00, -5, -17
    PackedSpritePiece 0x4800, 0x0A00, 1, -31
    PackedSpritePiece 0x6852, 0x0500, -12, -33
    PackedSpritePiece 0xC8D2, 0x0A00, -31, -31

FixedPairArena_CloseRangeAttackFollower_Frame2:
    PackedSpritePiece 0x4809, 0x0F00, 4, -15
    PackedSpritePiece 0x4819, 0x0C00, -4, -15
    PackedSpritePiece 0x4800, 0x0A00, 2, -29
    PackedSpritePiece 0x6852, 0x0500, -11, -32
    PackedSpritePiece 0xC8D2, 0x0A00, -31, -31

FixedPairArena_CloseRangeAttackFollower_Frame3:
    PackedSpritePiece 0x4809, 0x0F00, 1, -26
    PackedSpritePiece 0x4819, 0x0C00, -7, -26
    PackedSpritePiece 0x4800, 0x0A00, -1, -40
    PackedSpritePiece 0x6852, 0x0500, -14, -39
    PackedSpritePiece 0xC8D2, 0x0A00, -32, -36

FixedPairArena_CloseRangeAttackFollower_Frame4:
    PackedSpritePiece 0x4809, 0x0F00, -2, -32
    PackedSpritePiece 0x4819, 0x0C00, -10, -32
    PackedSpritePiece 0x4800, 0x0A00, -4, -46
    PackedSpritePiece 0x6852, 0x0500, -18, -45
    PackedSpritePiece 0xC8D2, 0x0A00, -34, -38

FixedPairArena_CloseRangeAttackFollower_Frame5:
    PackedSpritePiece 0x4809, 0x0F00, -6, -37
    PackedSpritePiece 0x4819, 0x0C00, -14, -37
    PackedSpritePiece 0x4800, 0x0A00, -8, -51
    PackedSpritePiece 0x6852, 0x0500, -22, -51
    PackedSpritePiece 0xC8D2, 0x0A00, -36, -40

FixedPairArena_CloseRangeAttackFollower_Frame6:
    PackedSpritePiece 0x4809, 0x0F00, -14, -40
    PackedSpritePiece 0x4819, 0x0C00, -22, -40
    PackedSpritePiece 0x4800, 0x0A00, -16, -54
    PackedSpritePiece 0x6852, 0x0500, -30, -53
    PackedSpritePiece 0xC8D2, 0x0A00, -40, -40

FixedPairArena_AttackCueAFollowerAnimation:
    SpriteWordFrame FixedPairArena_CloseRangeAttackFollower_Frame6, 0x0004
FixedPairArena_AttackCueAFollower_Timing1:
    SpriteWordFrame FixedPairArena_AttackCueAFollower_Frame1, 0x0003
FixedPairArena_AttackCueAFollower_Timing2:
    SpriteWordFrame FixedPairArena_AttackCueAFollower_Frame2, 0x0003
FixedPairArena_AttackCueAFollower_Timing3:
    SpriteWordFrame FixedPairArena_AttackCueAFollower_Frame3, 0x0002
FixedPairArena_AttackCueAFollower_Timing4:
    SpriteWordFrame FixedPairArena_AttackCueAFollower_Frame4, 0x0002
FixedPairArena_AttackCueAFollower_Timing5:
    SpriteWordFrame FixedPairArena_AttackCueAFollower_Frame5, 0x0001
FixedPairArena_AttackCueAFollower_Timing6:
    SpriteWordFrame FixedPairArena_AttackCueAFollower_Frame6, 0x0001
FixedPairArena_AttackCueAFollower_Timing7:
    SpriteWordFrame FixedPairArena_AttackCueAFollower_Frame7, 0x000D
FixedPairArena_AttackCueAFollower_Timing8:
    SpriteWordFrame FixedPairArena_AttackCueAFollower_Frame8, 0x0002
FixedPairArena_AttackCueAFollower_Timing9:
    SpriteWordFrame FixedPairArena_AttackCueAFollower_Frame9, 0x0003
FixedPairArena_AttackCueAFollower_Timing10:
    SpriteWordFrame FixedPairArena_AttackCueAFollower_Frame10, 0x0004
FixedPairArena_AttackCueAFollower_Timing11:
    SpriteWordFrame FixedPairArena_CloseRangeAttackFollower_Frame0, 0x00FF
FixedPairArena_AttackCueAFollower_Timing12:
    SpriteWordLoop FixedPairArena_AttackCueAFollowerAnimation
FixedPairArena_AttackCueAFollower_Frame1:
    PackedSpritePiece 0x4809, 0x0F00, -15, -42
    PackedSpritePiece 0x4819, 0x0C00, -23, -42
    PackedSpritePiece 0x4800, 0x0A00, -17, -56
    PackedSpritePiece 0x6852, 0x0500, -31, -53
    PackedSpritePiece 0xC8D2, 0x0A00, -40, -40

FixedPairArena_AttackCueAFollower_Frame2:
    PackedSpritePiece 0x4809, 0x0F00, -8, -26
    PackedSpritePiece 0x4819, 0x0C00, -16, -26
    PackedSpritePiece 0x4800, 0x0A00, -10, -40
    PackedSpritePiece 0x6852, 0x0500, -23, -46
    PackedSpritePiece 0xC8D2, 0x0A00, -38, -36

FixedPairArena_AttackCueAFollower_Frame3:
    PackedSpritePiece 0x4809, 0x0F00, -2, -12
    PackedSpritePiece 0x4819, 0x0C00, -10, -12
    PackedSpritePiece 0x4800, 0x0A00, -4, -26
    PackedSpritePiece 0x6852, 0x0500, -14, -37
    PackedSpritePiece 0xC8D2, 0x0A00, -30, -28

FixedPairArena_AttackCueAFollower_Frame4:
    PackedSpritePiece 0x4809, 0x0F00, 4, 2
    PackedSpritePiece 0x4819, 0x0C00, -4, 2
    PackedSpritePiece 0x4800, 0x0A00, 2, -12
    PackedSpritePiece 0x6852, 0x0500, -6, -22
    PackedSpritePiece 0xC8D2, 0x0A00, -25, -22

FixedPairArena_AttackCueAFollower_Frame5:
    PackedSpritePiece 0x4809, 0x0F00, 10, 16
    PackedSpritePiece 0x4819, 0x0C00, 2, 16
    PackedSpritePiece 0x4800, 0x0A00, 8, 2
    PackedSpritePiece 0x6852, 0x0500, 0, -10
    PackedSpritePiece 0xC8D2, 0x0A00, -20, -16

FixedPairArena_AttackCueAFollower_Frame6:
    PackedSpritePiece 0x4809, 0x0F00, 16, 30
    PackedSpritePiece 0x4819, 0x0C00, 8, 30
    PackedSpritePiece 0x4800, 0x0A00, 14, 16
    PackedSpritePiece 0x6852, 0x0500, 5, 4
    PackedSpritePiece 0xC8D2, 0x0A00, -17, -10

FixedPairArena_AttackCueAFollower_Frame7:
    PackedSpritePiece 0x4809, 0x0F00, 10, 46
    PackedSpritePiece 0x4819, 0x0C00, 2, 46
    PackedSpritePiece 0x4800, 0x0A00, 8, 32
    PackedSpritePiece 0x6852, 0x0500, 7, 17
    PackedSpritePiece 0xC8D2, 0x0A00, -8, 0

FixedPairArena_AttackCueAFollower_Frame8:
    PackedSpritePiece 0x4809, 0x0F00, 10, 16
    PackedSpritePiece 0x4819, 0x0C00, 2, 16
    PackedSpritePiece 0x4800, 0x0A00, 8, 2
    PackedSpritePiece 0x6852, 0x0500, -1, -6
    PackedSpritePiece 0xC8D2, 0x0A00, -20, -16

FixedPairArena_AttackCueAFollower_Frame9:
    PackedSpritePiece 0x4809, 0x0F00, 4, 2
    PackedSpritePiece 0x4819, 0x0C00, -4, 2
    PackedSpritePiece 0x4800, 0x0A00, 2, -12
    PackedSpritePiece 0x6852, 0x0500, -7, -18
    PackedSpritePiece 0xC8D2, 0x0A00, -25, -22

FixedPairArena_AttackCueAFollower_Frame10:
    PackedSpritePiece 0x4809, 0x0F00, -2, -12
    PackedSpritePiece 0x4819, 0x0C00, -10, -12
    PackedSpritePiece 0x4800, 0x0A00, -4, -26
    PackedSpritePiece 0x6852, 0x0500, -13, -28
    PackedSpritePiece 0xC8D2, 0x0A00, -30, -28

FixedPairArena_AlternateCloseRangeFollowerAnimation:
    SpriteWordFrame FixedPairArena_CloseRangeAttackFollower_Frame0, 0x000B
FixedPairArena_AlternateCloseRangeFollower_Timing1:
    SpriteWordFrame FixedPairArena_AlternateCloseRangeFollower_Frame1, 0x0003
FixedPairArena_AlternateCloseRangeFollower_Timing2:
    SpriteWordFrame FixedPairArena_AlternateCloseRangeFollower_Frame2, 0x0003
FixedPairArena_AlternateCloseRangeFollower_Timing3:
    SpriteWordFrame FixedPairArena_AlternateCloseRangeFollower_Frame3, 0x0002
FixedPairArena_AlternateCloseRangeFollower_Timing4:
    SpriteWordFrame FixedPairArena_AlternateCloseRangeFollower_Frame4, 0x0001
FixedPairArena_AlternateCloseRangeFollower_Timing5:
    SpriteWordFrame FixedPairArena_AlternateCloseRangeFollower_Frame5, 0x0003
FixedPairArena_AlternateCloseRangeFollower_Timing6:
    SpriteWordFrame FixedPairArena_AlternateCloseRangeFollower_Frame6, 0x00FF
FixedPairArena_AlternateCloseRangeFollower_Timing7:
    SpriteWordLoop FixedPairArena_AlternateCloseRangeFollowerAnimation
FixedPairArena_AlternateCloseRangeFollower_Frame1:
    PackedSpritePiece 0x4809, 0x0F00, 4, -18
    PackedSpritePiece 0x4819, 0x0C00, -4, -18
    PackedSpritePiece 0x4800, 0x0A00, 2, -32
    PackedSpritePiece 0x6852, 0x0500, -12, -33
    PackedSpritePiece 0xC8D2, 0x0A00, -32, -32

FixedPairArena_AlternateCloseRangeFollower_Frame2:
    PackedSpritePiece 0x4809, 0x0F00, -5, -17
    PackedSpritePiece 0x4819, 0x0C00, -13, -17
    PackedSpritePiece 0x4800, 0x0A00, -7, -31
    PackedSpritePiece 0x6852, 0x0500, -14, -34
    PackedSpritePiece 0xC8D2, 0x0A00, -31, -31

FixedPairArena_AlternateCloseRangeFollower_Frame3:
    PackedSpritePiece 0x481D, 0x0F00, -31, -10
    PackedSpritePiece 0x482D, 0x0000, -23, -18
    PackedSpritePiece 0x4800, 0x0A00, -17, -24
    PackedSpritePiece 0x6852, 0x0500, -13, -35
    PackedSpritePiece 0xC8D2, 0x0A00, -32, -36

FixedPairArena_AlternateCloseRangeFollower_Frame4:
    PackedSpritePiece 0x481D, 0x0F00, -50, -8
    PackedSpritePiece 0x482D, 0x0000, -42, -16
    PackedSpritePiece 0x4800, 0x0A00, -36, -22
    PackedSpritePiece 0x6852, 0x0500, -15, -28
    PackedSpritePiece 0xC8D2, 0x0A00, -34, -38

FixedPairArena_AlternateCloseRangeFollower_Frame5:
    PackedSpritePiece 0x6852, 0x0500, -25, -23
    PackedSpritePiece 0x481D, 0x0F00, -62, -5
    PackedSpritePiece 0x482D, 0x0000, -54, -13
    PackedSpritePiece 0x4800, 0x0A00, -48, -19
    PackedSpritePiece 0xC8D2, 0x0A00, -36, -40

FixedPairArena_AlternateCloseRangeFollower_Frame6:
    PackedSpritePiece 0x481D, 0x0F00, -70, -8
    PackedSpritePiece 0x482D, 0x0000, -62, -16
    PackedSpritePiece 0x4800, 0x0A00, -56, -22
    PackedSpritePiece 0x6852, 0x0500, -34, -24
    PackedSpritePiece 0xC8D2, 0x0A00, -40, -40

FixedPairArena_AttackCueBFollowerAnimation:
    SpriteWordFrame FixedPairArena_AttackCueBFollower_Frame0, 0x0003
FixedPairArena_AttackCueBFollower_Timing1:
    SpriteWordFrame FixedPairArena_AttackCueBFollower_Frame1, 0x0002
FixedPairArena_AttackCueBFollower_Timing2:
    SpriteWordFrame FixedPairArena_AttackCueBFollower_Frame2, 0x0002
FixedPairArena_AttackCueBFollower_Timing3:
    SpriteWordFrame FixedPairArena_AttackCueBFollower_Frame3, 0x0001
FixedPairArena_AttackCueBFollower_Timing4:
    SpriteWordFrame FixedPairArena_AttackCueBFollower_Frame4, 0x0001
FixedPairArena_AttackCueBFollower_Timing5:
    SpriteWordFrame FixedPairArena_AttackCueBFollower_Frame5, 0x0001
FixedPairArena_AttackCueBFollower_Timing6:
    SpriteWordFrame FixedPairArena_AttackCueBFollower_Frame6, 0x000D
FixedPairArena_AttackCueBFollower_Timing7:
    SpriteWordFrame FixedPairArena_AttackCueBFollower_Frame7, 0x0002
FixedPairArena_AttackCueBFollower_Timing8:
    SpriteWordFrame FixedPairArena_AttackCueBFollower_Frame8, 0x0003
FixedPairArena_AttackCueBFollower_Timing9:
    SpriteWordFrame FixedPairArena_AttackCueBFollower_Frame9, 0x0004
FixedPairArena_AttackCueBFollower_Timing10:
    SpriteWordFrame FixedPairArena_CloseRangeAttackFollower_Frame0, 0x00FF
FixedPairArena_AttackCueBFollower_Timing11:
    SpriteWordLoop FixedPairArena_AttackCueBFollowerAnimation
FixedPairArena_AttackCueBFollower_Frame0:
    PackedSpritePiece 0x481D, 0x0F00, -78, 16
    PackedSpritePiece 0x482D, 0x0000, -70, 8
    PackedSpritePiece 0x4800, 0x0A00, -64, 2
    PackedSpritePiece 0x6852, 0x0500, -43, -5
    PackedSpritePiece 0xC8D2, 0x0A00, -38, -25

FixedPairArena_AttackCueBFollower_Frame1:
    PackedSpritePiece 0x481D, 0x0F00, -68, 42
    PackedSpritePiece 0x482D, 0x0000, -60, 34
    PackedSpritePiece 0x4800, 0x0A00, -54, 28
    PackedSpritePiece 0x6852, 0x0500, -31, 9
    PackedSpritePiece 0xC8D2, 0x0A00, -33, -19

FixedPairArena_AttackCueBFollower_Frame2:
    PackedSpritePiece 0x481D, 0x0F00, -58, 56
    PackedSpritePiece 0x482D, 0x0000, -50, 48
    PackedSpritePiece 0x4800, 0x0A00, -44, 42
    PackedSpritePiece 0x6852, 0x0500, -21, 17
    PackedSpritePiece 0xC8D2, 0x0A00, -29, -15

FixedPairArena_AttackCueBFollower_Frame3:
    PackedSpritePiece 0x481D, 0x0F00, -28, 66
    PackedSpritePiece 0x482D, 0x0000, -20, 58
    PackedSpritePiece 0x4800, 0x0A00, -14, 52
    PackedSpritePiece 0x6852, 0x0500, -3, 21
    PackedSpritePiece 0xC8D2, 0x0A00, -24, -11

FixedPairArena_AttackCueBFollower_Frame4:
    PackedSpritePiece 0x4809, 0x0F00, -6, 64
    PackedSpritePiece 0x4819, 0x0C00, -14, 64
    PackedSpritePiece 0x4800, 0x0A00, -8, 50
    PackedSpritePiece 0x6852, 0x0500, -1, 22
    PackedSpritePiece 0xC8D2, 0x0A00, -17, -8

FixedPairArena_AttackCueBFollower_Frame5:
    PackedSpritePiece 0x4809, 0x0F00, 8, 54
    PackedSpritePiece 0x4819, 0x0C00, 0, 54
    PackedSpritePiece 0x4800, 0x0A00, 6, 40
    PackedSpritePiece 0x6852, 0x0500, 8, 19
    PackedSpritePiece 0xC8D2, 0x0A00, -11, -5

FixedPairArena_AttackCueBFollower_Frame6:
    PackedSpritePiece 0x4809, 0x0F00, 10, 46
    PackedSpritePiece 0x4819, 0x0C00, 2, 46
    PackedSpritePiece 0x4800, 0x0A00, 8, 32
    PackedSpritePiece 0x6852, 0x0500, 11, 11
    PackedSpritePiece 0xC8D2, 0x0A00, -9, -8

FixedPairArena_AttackCueBFollower_Frame7:
    PackedSpritePiece 0x4809, 0x0F00, 10, 16
    PackedSpritePiece 0x4819, 0x0C00, 2, 16
    PackedSpritePiece 0x4800, 0x0A00, 8, 2
    PackedSpritePiece 0x6852, 0x0500, 3, -13
    PackedSpritePiece 0xC8D2, 0x0A00, -20, -16

FixedPairArena_AttackCueBFollower_Frame8:
    PackedSpritePiece 0x4809, 0x0F00, 4, 2
    PackedSpritePiece 0x4819, 0x0C00, -4, 2
    PackedSpritePiece 0x4800, 0x0A00, 2, -12
    PackedSpritePiece 0x6852, 0x0500, -5, -24
    PackedSpritePiece 0xC8D2, 0x0A00, -25, -22

FixedPairArena_AttackCueBFollower_Frame9:
    PackedSpritePiece 0x4809, 0x0F00, -2, -12
    PackedSpritePiece 0x4819, 0x0C00, -10, -12
    PackedSpritePiece 0x4800, 0x0A00, -4, -26
    PackedSpritePiece 0x6852, 0x0500, -13, -32
    PackedSpritePiece 0xC8D2, 0x0A00, -30, -28

FixedPairArena_LongRangeStrikeFollowerAnimation:
    SpriteWordFrame FixedPairArena_CloseRangeAttackFollower_Frame0, 0x0004
FixedPairArena_LongRangeStrikeFollower_Timing1:
    SpriteWordFrame FixedPairArena_LongRangeStrikeFollower_Frame1, 0x0004
FixedPairArena_LongRangeStrikeFollower_Timing2:
    SpriteWordFrame FixedPairArena_LongRangeStrikeFollower_Frame2, 0x0003
FixedPairArena_LongRangeStrikeFollower_Timing3:
    SpriteWordFrame FixedPairArena_LongRangeStrikeFollower_Frame3, 0x0002
FixedPairArena_LongRangeStrikeFollower_Timing4:
    SpriteWordFrame FixedPairArena_StrikeFollowerFrame, 0x00FF
FixedPairArena_LongRangeStrikeFollower_Timing5:
    SpriteWordLoop FixedPairArena_LongRangeStrikeFollowerAnimation
FixedPairArena_LongRangeStrikeFollower_Frame1:
    PackedSpritePiece 0x4809, 0x0F00, 2, -10
    PackedSpritePiece 0x4819, 0x0C00, -6, -10
    PackedSpritePiece 0x4800, 0x0A00, 0, -24
    PackedSpritePiece 0x6852, 0x0500, -9, -30
    PackedSpritePiece 0xC8D2, 0x0A00, -28, -28

FixedPairArena_LongRangeStrikeFollower_Frame2:
    PackedSpritePiece 0x481D, 0x0F00, -14, 6
    PackedSpritePiece 0x482D, 0x0000, -6, -2
    PackedSpritePiece 0x4800, 0x0A00, 0, -8
    PackedSpritePiece 0x6852, 0x0500, -4, -21
    PackedSpritePiece 0xC8D2, 0x0A00, -23, -24

FixedPairArena_LongRangeStrikeFollower_Frame3:
    PackedSpritePiece 0x481D, 0x0F00, -18, 10
    PackedSpritePiece 0x482D, 0x0000, -10, 2
    PackedSpritePiece 0x4800, 0x0A00, -4, -4
    PackedSpritePiece 0x6852, 0x0500, -2, -18
    PackedSpritePiece 0xC8D2, 0x0A00, -21, -20

FixedPairArena_StrikeFollowerFrame:
    PackedSpritePiece 0x481D, 0x0F00, -22, 14
    PackedSpritePiece 0x482D, 0x0000, -14, 6
    PackedSpritePiece 0x4800, 0x0A00, -8, 0
    PackedSpritePiece 0x6852, 0x0500, -2, -13
    PackedSpritePiece 0xC8D2, 0x0A00, -19, -16

FixedPairArena_AimResumeFollowerAnimation:
    SpriteWordFrame FixedPairArena_StrikeFollowerFrame, 0x0004
FixedPairArena_AimResumeFollower_Timing1:
    SpriteWordFrame FixedPairArena_LongRangeStrikeFollower_Frame3, 0x0003
FixedPairArena_AimResumeFollower_Timing2:
    SpriteWordFrame FixedPairArena_LongRangeStrikeFollower_Frame2, 0x0004
FixedPairArena_AimResumeFollower_Timing3:
    SpriteWordFrame FixedPairArena_LongRangeStrikeFollower_Frame1, 0x0005
FixedPairArena_AimResumeFollower_Timing4:
    SpriteWordFrame FixedPairArena_CloseRangeAttackFollower_Frame0, 0x00FF
FixedPairArena_AimResumeFollower_Timing5:
    SpriteWordLoop FixedPairArena_AimResumeFollowerAnimation
FixedPairArena_ArcLaunchFollowerAnimation:
    SpriteWordFrame FixedPairArena_CloseRangeAttackFollower_Frame0, 0x0004
FixedPairArena_ArcLaunchFollower_Timing1:
    SpriteWordFrame FixedPairArena_ArcLaunchFollower_Frame1, 0x0003
FixedPairArena_ArcLaunchFollower_Timing2:
    SpriteWordFrame FixedPairArena_ArcLaunchFollower_Frame2, 0x0004
FixedPairArena_ArcLaunchFollower_Timing3:
    SpriteWordFrame FixedPairArena_ArcLaunchFollower_Frame3, 0x00FF
FixedPairArena_ArcLaunchFollower_Timing4:
    SpriteWordLoop FixedPairArena_ArcLaunchFollowerAnimation
FixedPairArena_ArcLaunchFollower_Frame1:
    PackedSpritePiece 0x4809, 0x0F00, 3, -18
    PackedSpritePiece 0x4819, 0x0C00, -5, -18
    PackedSpritePiece 0x4800, 0x0A00, 1, -32
    PackedSpritePiece 0x6852, 0x0500, -12, -34
    PackedSpritePiece 0xC8D2, 0x0A00, -31, -32

FixedPairArena_ArcLaunchFollower_Frame2:
    PackedSpritePiece 0x4809, 0x0F00, 4, -18
    PackedSpritePiece 0x4819, 0x0C00, -4, -18
    PackedSpritePiece 0x4800, 0x0A00, 2, -32
    PackedSpritePiece 0x6852, 0x0500, -10, -35
    PackedSpritePiece 0xC8D2, 0x0A00, -29, -32

FixedPairArena_ArcLaunchFollower_Frame3:
    PackedSpritePiece 0x4809, 0x0F00, 5, -18
    PackedSpritePiece 0x4819, 0x0C00, -3, -18
    PackedSpritePiece 0x4800, 0x0A00, 3, -32
    PackedSpritePiece 0x6852, 0x0500, -9, -36
    PackedSpritePiece 0xC8D2, 0x0A00, -27, -32

FixedPairArena_ArcFlightFollowerAnimation:
    SpriteWordFrame FixedPairArena_ArcFlightFollower_Frame0, 0x0003
FixedPairArena_ArcFlightFollower_Timing1:
    SpriteWordFrame FixedPairArena_ArcFlightFollower_Frame1, 0x0004
FixedPairArena_ArcFlightFollower_Timing2:
    SpriteWordFrame FixedPairArena_ArcFlightFollower_Frame2, 0x00FF
FixedPairArena_ArcFlightFollower_Timing3:
    SpriteWordLoop FixedPairArena_ArcFlightFollowerAnimation
FixedPairArena_ArcFlightFollower_Frame0:
    PackedSpritePiece 0x4809, 0x0F00, 2, -18
    PackedSpritePiece 0x4819, 0x0C00, -6, -18
    PackedSpritePiece 0x4800, 0x0A00, 0, -32
    PackedSpritePiece 0x6852, 0x0500, -11, -35
    PackedSpritePiece 0xC8D2, 0x0A00, -29, -32

FixedPairArena_ArcFlightFollower_Frame1:
    PackedSpritePiece 0x4809, 0x0F00, 1, -18
    PackedSpritePiece 0x4819, 0x0C00, -7, -18
    PackedSpritePiece 0x4800, 0x0A00, -1, -32
    PackedSpritePiece 0x6852, 0x0500, -13, -35
    PackedSpritePiece 0xC8D2, 0x0A00, -31, -32

FixedPairArena_ArcFlightFollower_Frame2:
    PackedSpritePiece 0x4809, 0x0F00, 0, -18
    PackedSpritePiece 0x4819, 0x0C00, -8, -18
    PackedSpritePiece 0x4800, 0x0A00, -2, -32
    PackedSpritePiece 0x6852, 0x0500, -14, -35
    PackedSpritePiece 0xC8D2, 0x0A00, -32, -32

FixedPairArena_ArcLandingFollowerAnimation:
    SpriteWordFrame FixedPairArena_ArcLandingFollower_Frame0, 0x0003
FixedPairArena_ArcLandingFollower_Timing1:
    SpriteWordFrame FixedPairArena_ArcLandingFollower_Frame1, 0x0002
FixedPairArena_ArcLandingFollower_Timing2:
    SpriteWordFrame FixedPairArena_ArcLandingFollower_Frame2, 0x0003
FixedPairArena_ArcLandingFollower_Timing3:
    SpriteWordFrame FixedPairArena_ArcLandingFollower_Frame3, 0x0004
FixedPairArena_ArcLandingFollower_Timing4:
    SpriteWordFrame FixedPairArena_ArcLandingFollower_Frame4, 0x0006
FixedPairArena_ArcLandingFollower_Timing5:
    SpriteWordFrame FixedPairArena_ArenaAdvanceFollower_Frame0, 0x00FF
FixedPairArena_ArcLandingFollower_Timing6:
    SpriteWordLoop FixedPairArena_ArcLandingFollowerAnimation
FixedPairArena_ArcLandingFollower_Frame0:
    PackedSpritePiece 0x4809, 0x0F00, 2, -18
    PackedSpritePiece 0x4819, 0x0C00, -6, -18
    PackedSpritePiece 0x4800, 0x0A00, 0, -32
    PackedSpritePiece 0x6852, 0x0500, -12, -35
    PackedSpritePiece 0xC8D2, 0x0A00, -31, -32

FixedPairArena_ArcLandingFollower_Frame1:
    PackedSpritePiece 0x4809, 0x0F00, 3, -18
    PackedSpritePiece 0x4819, 0x0C00, -5, -18
    PackedSpritePiece 0x4800, 0x0A00, 1, -32
    PackedSpritePiece 0x6852, 0x0500, -11, -35
    PackedSpritePiece 0xC8D2, 0x0A00, -29, -32

FixedPairArena_ArcLandingFollower_Frame2:
    PackedSpritePiece 0x4809, 0x0F00, 4, -18
    PackedSpritePiece 0x4819, 0x0C00, -4, -18
    PackedSpritePiece 0x4800, 0x0A00, 2, -32
    PackedSpritePiece 0x6852, 0x0500, -9, -36
    PackedSpritePiece 0xC8D2, 0x0A00, -27, -32

FixedPairArena_ArcLandingFollower_Frame3:
    PackedSpritePiece 0x4809, 0x0F00, 5, -18
    PackedSpritePiece 0x4819, 0x0C00, -3, -18
    PackedSpritePiece 0x4800, 0x0A00, 3, -32
    PackedSpritePiece 0x6852, 0x0500, -9, -36
    PackedSpritePiece 0xC8D2, 0x0A00, -29, -32

FixedPairArena_ArcLandingFollower_Frame4:
    PackedSpritePiece 0x4809, 0x0F00, 4, -18
    PackedSpritePiece 0x4819, 0x0C00, -4, -18
    PackedSpritePiece 0x4800, 0x0A00, 2, -32
    PackedSpritePiece 0x6852, 0x0500, -11, -35
    PackedSpritePiece 0xC8D2, 0x0A00, -31, -32

FixedPairArena_ArcRecoveryFollowerAnimation:
    SpriteWordFrame FixedPairArena_CloseRangeAttackFollower_Frame0, 0x0007
FixedPairArena_ArcRecoveryFollower_Timing1:
    SpriteWordFrame FixedPairArena_ArcRecoveryFollower_Frame1, 0x0004
FixedPairArena_ArcRecoveryFollower_Timing2:
    SpriteWordFrame FixedPairArena_ArcRecoveryFollower_Frame2, 0x0003
FixedPairArena_ArcRecoveryFollower_Timing3:
    SpriteWordFrame FixedPairArena_TimedArcCompleteFollowerFrame, 0x00FF
FixedPairArena_ArcRecoveryFollower_Timing4:
    SpriteWordLoop FixedPairArena_ArcRecoveryFollowerAnimation
FixedPairArena_ArcRecoveryFollower_Frame1:
    PackedSpritePiece 0x4809, 0x0F00, 3, -19
    PackedSpritePiece 0x4819, 0x0C00, -5, -19
    PackedSpritePiece 0x4800, 0x0A00, 1, -33
    PackedSpritePiece 0x6852, 0x0500, -11, -35
    PackedSpritePiece 0xC8D2, 0x0A00, -27, -28

FixedPairArena_ArcRecoveryFollower_Frame2:
    PackedSpritePiece 0x4809, 0x0F00, 4, -21
    PackedSpritePiece 0x4819, 0x0C00, -4, -21
    PackedSpritePiece 0x4800, 0x0A00, 2, -35
    PackedSpritePiece 0x6852, 0x0500, -11, -36
    PackedSpritePiece 0xC8D2, 0x0A00, -21, -24

FixedPairArena_TimedArcCompleteFollowerFrame:
    PackedSpritePiece 0x4809, 0x0F00, 6, -24
    PackedSpritePiece 0x4819, 0x0C00, -2, -24
    PackedSpritePiece 0x4800, 0x0A00, 3, -38
    PackedSpritePiece 0x6852, 0x0500, -12, -35
    PackedSpritePiece 0xC8D2, 0x0A00, -19, -20

FixedPairArena_PatternHoldFollowerAnimation:
    SpriteWordFrame FixedPairArena_TimedArcCompleteFollowerFrame, 0x0007
FixedPairArena_PatternHoldFollower_Timing1:
    SpriteWordFrame FixedPairArena_ArcRecoveryFollower_Frame2, 0x0003
FixedPairArena_PatternHoldFollower_Timing2:
    SpriteWordFrame FixedPairArena_ArcRecoveryFollower_Frame1, 0x0004
FixedPairArena_PatternHoldFollower_Timing3:
    SpriteWordFrame FixedPairArena_CloseRangeAttackFollower_Frame0, 0x00FF
FixedPairArena_PatternHoldFollower_Timing4:
    SpriteWordLoop FixedPairArena_PatternHoldFollowerAnimation
