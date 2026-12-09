/* Authoritative GNU as data module. */
/* MODULE OWNERSHIP */
/* @module shared_selection_story_arena_packed_mappings $0E48E8 $0E58F6 */
/* @region structured_data shared_selection_story_arena_packed_mappings $0E48E8 $0E58F6 */
/* END MODULE OWNERSHIP */

/*
 * Shared packed mappings for selection/story portraits, attract cast,
 * fixed-pair anchor poses and Final Stage arena phases. Each caller owns its
 * rendering mode, timer and tile base; physical adjacency is not art ownership.
 * All 54 streams, 107 frames and 571 pieces are editable native declarations.
 * The 42 public entries name 36 stream roots, one interior timing entry and
 * five direct frames; all addresses and physical storage remain unchanged.
 *
 * A timing record contains a signed relative frame offset and duration.
 * Its zero-duration record loops or redirects the selector. Two $FFFF rows
 * hold; eight $00FF rows last 255 ticks. LaunchSettle loops to its second row,
 * while PursuitPattern starts at AnchorRelease's second row. Each frame has
 * attributes/final.w, size/link.w and signed Y/X.b; bit 15 ends the frame.
 * Eighteen private wrappers retain unproven caller/pool/mode/base identity,
 * even when their contained frame is selected directly. Numbered frames use
 * their first named selector; preserve non-storage order and separate poses.
 */

    .section .rom.shared_selection_story_arena_packed_mappings,"a",@progbits
    .include "../../gnu/sprite_formats.inc"

    .global SharedSelectionStoryP1_DefaultAnimation
    .global SharedSelectionStoryP1_TextGatedAnimation
    .global SharedSelectionStoryP1_CompletionHoldAnimation
    .global SelectionScreenP1Display_StaticAlternateAnimation
    .global SelectionScreenP2Display_InitialAnimation
    .global SelectionScreenP2Display_BlinkCycleAnimation
    .global SelectionScreenP2Display_BlinkPoseAnimation
    .global SharedSelectionAttractP2_ConfirmActiveAnimation
    .global SelectionScreenP2Display_TextGatedActiveAnimation
    .global SelectionScreenP2Display_TextGatedDisplayAnimation
    .global SelectionScreenP2Display_ConfirmDisplayAnimation
    .global AttractFinalSceneCast_StaticPlacementAAnimation
    .global AttractFinalSceneCast_HorizontalPacerAnimation
    .global AttractFinalSceneCast_SharedStaticPairAnimation
    .global AttractFinalSceneCast_StaticPlacementBAnimation
    .global AttractFinalSceneCast_StaticPlacementEAnimation
    .global AttractFinalSceneCast_StaticPlacementFAnimation
    .global FinalStageArena_VisibleIdleAnimation
    .global FinalStageArena_TargetPatternMidVitalityAnimation
    .global FinalStageArena_PostPursuitAnimation
    .global FinalStageArena_TargetPatternLowVitalityAnimation
    .global FinalStageArena_TargetPatternFinalTierAnimation
    .global FinalStageArena_TargetPatternHighVitalityAnimation
    .global FinalStageArena_ImpactPatternAnimation
    .global FinalStageArena_TrackingPatternAnimation
    .global FinalStageArena_RingLaunchAnimation
    .global FinalStageArena_AlternateHazardAnimation
    .global FinalStageArena_ActiveLaunchAnimation
    .global FinalStageArena_BounceOrDescentAnimation
    .global FinalStageArena_RingSpawnAnimation
    .global FinalStageArena_RingPatternAnimation
    .global FinalStageArena_AnchorReleaseAnimation
    .global FinalStageArena_LaunchSettleAnimation
    .global FinalStageArena_PatternHoldAnimation
    .global FinalStageArena_PhaseTransitionAnimation
    .global FinalStageArena_PursuitPatternAnimation
    .global FixedPairArena_AnchorFallbackFrame
    .global FixedPairArena_AnchorPoseFrame0
    .global FinalStageArena_TimedFlashFrameB
    .global FinalStageArena_TimedFlashFrameA
    .global FinalStageArena_CoreDescentFrame
    .global FixedPairArena_VerticalFanAnchorAnimation

PackedSpriteAnimation_SelectionArenaPacked_01:
    SpriteWordFrame PackedSpriteFrame_SelectionArenaPacked_01, 0x0008
PackedSpriteTiming_SelectionArenaPacked_01:
    SpriteWordLoop PackedSpriteAnimation_SelectionArenaPacked_01
PackedSpriteFrame_SelectionArenaPacked_01:
    PackedSpritePiece 0x482E, 0x0F00, -32, 0
    PackedSpritePiece 0x483E, 0x0B00, -32, -24
    PackedSpritePiece 0xC84A, 0x0D00, 0, -16

PackedSpriteAnimation_SelectionArenaPacked_02:
    SpriteWordFrame PackedSpriteFrame_SelectionArenaPacked_02, 0x0008
PackedSpriteTiming_SelectionArenaPacked_02:
    SpriteWordLoop PackedSpriteAnimation_SelectionArenaPacked_02
PackedSpriteFrame_SelectionArenaPacked_02:
    PackedSpritePiece 0x4809, 0x0F00, -11, -3
    PackedSpritePiece 0x4819, 0x0C00, -19, -3
    PackedSpritePiece 0xC800, 0x0A00, -14, -16

PackedSpriteAnimation_SelectionArenaPacked_03:
    SpriteWordFrame PackedSpriteFrame_SelectionArenaPacked_03, 0x0008
PackedSpriteTiming_SelectionArenaPacked_03:
    SpriteWordLoop PackedSpriteAnimation_SelectionArenaPacked_03
PackedSpriteFrame_SelectionArenaPacked_03:
    PackedSpritePiece 0xE8DB, 0x0000, -4, -4

PackedSpriteAnimation_SelectionArenaPacked_04:
    SpriteWordFrame PackedSpriteFrame_SelectionArenaPacked_04, 0x0008
PackedSpriteTiming_SelectionArenaPacked_04:
    SpriteWordLoop PackedSpriteAnimation_SelectionArenaPacked_04
PackedSpriteFrame_SelectionArenaPacked_04:
    PackedSpritePiece 0xE8DC, 0x0500, -8, -8

PackedSpriteAnimation_SelectionArenaPacked_05:
    SpriteWordFrame PackedSpriteFrame_SelectionArenaPacked_05, 0x0008
PackedSpriteTiming_SelectionArenaPacked_05:
    SpriteWordLoop PackedSpriteAnimation_SelectionArenaPacked_05
PackedSpriteFrame_SelectionArenaPacked_05:
    PackedSpritePiece 0xE8E0, 0x0A00, -12, -12

PackedSpriteAnimation_SelectionArenaPacked_06:
    SpriteWordFrame PackedSpriteFrame_SelectionArenaPacked_06, 0x0008
PackedSpriteTiming_SelectionArenaPacked_06:
    SpriteWordLoop PackedSpriteAnimation_SelectionArenaPacked_06
PackedSpriteFrame_SelectionArenaPacked_06:
    PackedSpritePiece 0xE8E9, 0x0F00, -16, -16

PackedSpriteAnimation_SelectionArenaPacked_07:
    SpriteWordFrame FixedPairArena_AnchorPoseFrame0, 0x0007
PackedSpriteTiming_SelectionArenaPacked_07:
    SpriteWordFrame FixedPairArena_AnchorPoseFrame1, 0x0007
PackedSpriteTiming_SelectionArenaPacked_08:
    SpriteWordFrame FixedPairArena_AnchorPoseFrame2, 0x0007
PackedSpriteTiming_SelectionArenaPacked_09:
    SpriteWordFrame FixedPairArena_AnchorPoseFrame1, 0x0007
PackedSpriteTiming_SelectionArenaPacked_10:
    SpriteWordFrame FixedPairArena_AnchorPoseFrame2, 0x0007
PackedSpriteTiming_SelectionArenaPacked_11:
    SpriteWordFrame FixedPairArena_AnchorPoseFrame1, 0x0007
PackedSpriteTiming_SelectionArenaPacked_12:
    SpriteWordFrame FixedPairArena_AnchorPoseFrame2, 0x0005
PackedSpriteTiming_SelectionArenaPacked_13:
    SpriteWordFrame FixedPairArena_AnchorPoseFrame0, 0x0005
PackedSpriteTiming_SelectionArenaPacked_14:
    SpriteWordFrame FixedPairArena_AnchorPoseFrame1, 0x0005
PackedSpriteTiming_SelectionArenaPacked_15:
    SpriteWordLoop PackedSpriteAnimation_SelectionArenaPacked_07
FixedPairArena_AnchorPoseFrame0:
    /* Direct anchor-script base: offsets $00/$12/$24 select these three poses.
     * The follower installs base $356 and the $0FC86E->$6AC0 249-tile sheet. */
    PackedSpritePiece 0x487A, 0x0E00, -8, -16
    PackedSpritePiece 0x4886, 0x0900, -23, -14
    PackedSpritePiece 0xC88C, 0x0200, -8, 12
FixedPairArena_AnchorPoseFrame1:
    PackedSpritePiece 0x488F, 0x0E00, -8, -16
    PackedSpritePiece 0x4886, 0x0900, -23, -14
    PackedSpritePiece 0xC88C, 0x0200, -8, 12
FixedPairArena_AnchorPoseFrame2:
    PackedSpritePiece 0x488F, 0x0E00, -8, -16
    PackedSpritePiece 0x489B, 0x0900, -23, -14
    PackedSpritePiece 0xC88C, 0x0200, -8, 12

PackedSpriteAnimation_SelectionArenaPacked_08:
    SpriteWordFrame FixedPairArena_AnchorFallbackFrame, 0x0008
PackedSpriteTiming_SelectionArenaPacked_16:
    SpriteWordLoop PackedSpriteAnimation_SelectionArenaPacked_08
FixedPairArena_AnchorFallbackFrame:
    PackedSpritePiece 0x48A1, 0x0F00, -16, -12
    PackedSpritePiece 0x48B1, 0x0700, -20, -23
    PackedSpritePiece 0xC8B9, 0x0000, -22, -12

FixedPairArena_VerticalFanAnchorAnimation:
    SpriteWordFrame FixedPairArena_VerticalFanAnchor_Frame0, 0x0008
FixedPairArena_VerticalFanAnchor_Loop:
    SpriteWordLoop FixedPairArena_VerticalFanAnchorAnimation
FixedPairArena_VerticalFanAnchor_Frame0:
    PackedSpritePiece 0x48BA, 0x0F00, -16, -16
    PackedSpritePiece 0x48D0, 0x0100, -13, 16
    PackedSpritePiece 0xC8CA, 0x0900, -32, -16

SharedSelectionStoryP1_DefaultAnimation:
    /* Menu base $300, 115 tiles at $0E6F78->$6000. Opening-story reuse supplies
     * base $68C after the same sheet is relocated to $D180. */
    SpriteWordFrame SharedSelectionStoryP1_Default_Frame0, 0x0008
SharedSelectionStoryP1_Default_Loop:
    SpriteWordLoop SharedSelectionStoryP1_DefaultAnimation
SharedSelectionStoryP1_Default_Frame0:
    PackedSpritePiece 0x6800, 0x0A00, -28, -5
    PackedSpritePiece 0x6809, 0x0600, -4, 3
    PackedSpritePiece 0xE80F, 0x0700, -12, -13

SharedSelectionStoryP1_TextGatedAnimation:
    SpriteWordFrame SharedSelectionStoryP1_TextGated_Frame0, 0x000E
SharedSelectionStoryP1_TextGated_Timing1:
    SpriteWordFrame SharedSelectionStoryP1_TextGated_Frame1, 0x000E
SharedSelectionStoryP1_TextGated_Loop:
    SpriteWordLoop SharedSelectionStoryP1_TextGatedAnimation
SharedSelectionStoryP1_TextGated_Frame0:
    PackedSpritePiece 0x6817, 0x0A00, -28, -5
    PackedSpritePiece 0x6820, 0x0400, -4, 3
    PackedSpritePiece 0x680F, 0x0700, -12, -13
    PackedSpritePiece 0xE822, 0x0100, 4, 3
SharedSelectionStoryP1_TextGated_Frame1:
    PackedSpritePiece 0x6824, 0x0E00, -28, -5
    PackedSpritePiece 0x6830, 0x0400, -4, 3
    PackedSpritePiece 0x680F, 0x0700, -12, -13
    PackedSpritePiece 0xE822, 0x0100, 4, 3

SharedSelectionStoryP1_CompletionHoldAnimation:
    SpriteWordFrame SharedSelectionStoryP1_CompletionHold_Frame0, 0x0015
SharedSelectionStoryP1_CompletionHold_Timing1:
    SpriteWordFrame SharedSelectionStoryP1_CompletionHold_Frame1, 0x0010
SharedSelectionStoryP1_CompletionHold_Timing2:
    SpriteWordHold SharedSelectionStoryP1_CompletionHold_Frame2
SharedSelectionStoryP1_CompletionHold_Loop:
    SpriteWordLoop SharedSelectionStoryP1_CompletionHoldAnimation
SharedSelectionStoryP1_CompletionHold_Frame0:
    PackedSpritePiece 0x6800, 0x0A00, -28, -5
    PackedSpritePiece 0x6809, 0x0600, -4, 3
    PackedSpritePiece 0xE80F, 0x0700, -12, -13
SharedSelectionStoryP1_CompletionHold_Frame1:
    PackedSpritePiece 0x6832, 0x0800, -20, -12
    PackedSpritePiece 0x6835, 0x0100, 4, -20
    PackedSpritePiece 0xE837, 0x0F00, -12, -12
SharedSelectionStoryP1_CompletionHold_Frame2:
    PackedSpritePiece 0x6847, 0x0D00, -28, -13
    PackedSpritePiece 0x684F, 0x0400, -26, 12
    PackedSpritePiece 0x6852, 0x0F00, -12, -13
    PackedSpritePiece 0xE851, 0x0000, 12, -21

SelectionScreenP1Display_StaticAlternateAnimation:
    SpriteWordFrame SelectionScreenP1Display_StaticAlternate_Frame0, 0x0008
SelectionScreenP1Display_StaticAlternate_Loop:
    SpriteWordLoop SelectionScreenP1Display_StaticAlternateAnimation
SelectionScreenP1Display_StaticAlternate_Frame0:
    PackedSpritePiece 0x6862, 0x0B00, -10, -10
    PackedSpritePiece 0x686E, 0x0200, -2, -18
    PackedSpritePiece 0xE871, 0x0400, 22, -2

SelectionScreenP2Display_InitialAnimation:
    /* Menu attributes $0B80 mean tile base $380 with horizontal flip;
     * the 45-tile $0E790A sheet is loaded to $7000. */
    SpriteWordFrame SelectionScreenP2Display_Initial_Frame0, 0x0008
SelectionScreenP2Display_Initial_Loop:
    SpriteWordLoop SelectionScreenP2Display_InitialAnimation
SelectionScreenP2Display_Initial_Frame0:
    PackedSpritePiece 0x6800, 0x0900, -32, -12
    PackedSpritePiece 0xE806, 0x0600, -16, -8

SelectionScreenP2Display_BlinkCycleAnimation:
    SpriteWordFrame SelectionScreenP2Display_BlinkCycle_Frame0, 0x0025
SelectionScreenP2Display_BlinkCycle_Timing1:
    SpriteWordFrame SelectionScreenP2Display_BlinkCycle_Frame1, 0x0025
SelectionScreenP2Display_BlinkCycle_Loop:
    SpriteWordLoop SelectionScreenP2Display_BlinkCycleAnimation
SelectionScreenP2Display_BlinkCycle_Frame0:
    PackedSpritePiece 0x6800, 0x0900, -32, -12
    PackedSpritePiece 0xE806, 0x0600, -16, -8
SelectionScreenP2Display_BlinkCycle_Frame1:
    PackedSpritePiece 0x6812, 0x0600, -16, -9
    PackedSpritePiece 0xE800, 0x0900, -32, -11

SelectionScreenP2Display_BlinkPoseAnimation:
    SpriteWordFrame SelectionScreenP2Display_BlinkPose_Frame0, 0x0050
SelectionScreenP2Display_BlinkPose_Timing1:
    SpriteWordFrame SelectionScreenP2Display_BlinkPose_Frame1, 0x0005
SelectionScreenP2Display_BlinkPose_Loop:
    SpriteWordLoop SelectionScreenP2Display_BlinkPoseAnimation
SelectionScreenP2Display_BlinkPose_Frame0:
    PackedSpritePiece 0x6800, 0x0900, -32, -12
    PackedSpritePiece 0xE806, 0x0600, -16, -8
SelectionScreenP2Display_BlinkPose_Frame1:
    PackedSpritePiece 0x6806, 0x0600, -16, -8
    PackedSpritePiece 0xE818, 0x0900, -32, -12

SharedSelectionAttractP2_ConfirmActiveAnimation:
    /* Attract portrait supplies base $300 and relocates the P2 sheet to $6000;
     * the menu retains $380. Both initialize the word timer to zero. */
    SpriteWordFrame SharedSelectionAttractP2_ConfirmActive_Frame0, 0x0050
SharedSelectionAttractP2_ConfirmActive_Timing1:
    SpriteWordFrame SharedSelectionAttractP2_ConfirmActive_Frame1, 0x0005
SharedSelectionAttractP2_ConfirmActive_Loop:
    SpriteWordLoop SharedSelectionAttractP2_ConfirmActiveAnimation
SharedSelectionAttractP2_ConfirmActive_Frame0:
    PackedSpritePiece 0x681E, 0x0600, -16, -7
    PackedSpritePiece 0xE800, 0x0900, -32, -12
SharedSelectionAttractP2_ConfirmActive_Frame1:
    PackedSpritePiece 0x681E, 0x0600, -16, -7
    PackedSpritePiece 0xE818, 0x0900, -32, -12

SelectionScreenP2Display_TextGatedActiveAnimation:
    SpriteWordFrame SelectionScreenP2Display_TextGatedActive_Frame0, 0x0050
SelectionScreenP2Display_TextGatedActive_Timing1:
    SpriteWordFrame SelectionScreenP2Display_TextGatedActive_Frame1, 0x0005
SelectionScreenP2Display_TextGatedActive_Loop:
    SpriteWordLoop SelectionScreenP2Display_TextGatedActiveAnimation
SelectionScreenP2Display_TextGatedActive_Frame0:
    PackedSpritePiece 0x6824, 0x0A00, -16, -11
    PackedSpritePiece 0xE800, 0x0900, -32, -12
SelectionScreenP2Display_TextGatedActive_Frame1:
    PackedSpritePiece 0x6824, 0x0A00, -16, -11
    PackedSpritePiece 0xE818, 0x0900, -32, -12

PackedSpriteAnimation_SelectionArenaPacked_09:
    SpriteWordFrame PackedSpriteFrame_SelectionArenaPacked_07, 0x0008
PackedSpriteTiming_SelectionArenaPacked_17:
    SpriteWordLoop PackedSpriteAnimation_SelectionArenaPacked_09
PackedSpriteFrame_SelectionArenaPacked_07:
    PackedSpritePiece 0x681E, 0x0600, -16, -7
    PackedSpritePiece 0xE800, 0x0900, -32, -12

PackedSpriteAnimation_SelectionArenaPacked_10:
    SpriteWordFrame PackedSpriteFrame_SelectionArenaPacked_08, 0x000E
PackedSpriteTiming_SelectionArenaPacked_18:
    SpriteWordFrame PackedSpriteFrame_SelectionArenaPacked_09, 0x000E
PackedSpriteTiming_SelectionArenaPacked_19:
    SpriteWordLoop PackedSpriteAnimation_SelectionArenaPacked_10
PackedSpriteFrame_SelectionArenaPacked_08:
    PackedSpritePiece 0x681E, 0x0600, -16, -7
    PackedSpritePiece 0xE800, 0x0900, -32, -12
PackedSpriteFrame_SelectionArenaPacked_09:
    PackedSpritePiece 0x681E, 0x0600, -16, -7
    PackedSpritePiece 0xE80C, 0x0900, -32, -12

PackedSpriteAnimation_SelectionArenaPacked_11:
    SpriteWordFrame PackedSpriteFrame_SelectionArenaPacked_10, 0x0008
PackedSpriteTiming_SelectionArenaPacked_20:
    SpriteWordLoop PackedSpriteAnimation_SelectionArenaPacked_11
PackedSpriteFrame_SelectionArenaPacked_10:
    PackedSpritePiece 0x6824, 0x0A00, -16, -11
    PackedSpritePiece 0xE800, 0x0900, -32, -12

SelectionScreenP2Display_TextGatedDisplayAnimation:
    SpriteWordFrame SelectionScreenP2Display_TextGatedDisplay_Frame0, 0x000E
SelectionScreenP2Display_TextGatedDisplay_Timing1:
    SpriteWordFrame SelectionScreenP2Display_TextGatedDisplay_Frame1, 0x000E
SelectionScreenP2Display_TextGatedDisplay_Loop:
    SpriteWordLoop SelectionScreenP2Display_TextGatedDisplayAnimation
SelectionScreenP2Display_TextGatedDisplay_Frame0:
    PackedSpritePiece 0x6824, 0x0A00, -16, -11
    PackedSpritePiece 0xE800, 0x0900, -32, -12
SelectionScreenP2Display_TextGatedDisplay_Frame1:
    PackedSpritePiece 0x6824, 0x0A00, -16, -11
    PackedSpritePiece 0xE80C, 0x0900, -32, -12

SelectionScreenP2Display_ConfirmDisplayAnimation:
    /* Its final positive 255-tick row makes the timer low byte negative.
     * The P2 handler observes that byte to switch to ConfirmActive early. */
    SpriteWordFrame SelectionScreenP2Display_ConfirmDisplay_Frame0, 0x0008
SelectionScreenP2Display_ConfirmDisplay_Timing1:
    SpriteWordFrame SelectionScreenP2Display_ConfirmDisplay_Frame1, 0x0004
SelectionScreenP2Display_ConfirmDisplay_Timing2:
    SpriteWordFrame SelectionScreenP2Display_ConfirmDisplay_Frame2, 0x00FF
SelectionScreenP2Display_ConfirmDisplay_Loop:
    SpriteWordLoop SelectionScreenP2Display_ConfirmDisplayAnimation
SelectionScreenP2Display_ConfirmDisplay_Frame0:
    PackedSpritePiece 0x6800, 0x0900, -32, -12
    PackedSpritePiece 0xE806, 0x0600, -16, -8
SelectionScreenP2Display_ConfirmDisplay_Frame2:
    PackedSpritePiece 0x681E, 0x0600, -16, -7
    PackedSpritePiece 0xE800, 0x0900, -32, -12
SelectionScreenP2Display_ConfirmDisplay_Frame1:
    PackedSpritePiece 0x6824, 0x0A00, -16, -11
    PackedSpritePiece 0xE800, 0x0900, -32, -12

PackedSpriteAnimation_SelectionArenaPacked_12:
    SpriteWordFrame PackedSpriteFrame_SelectionArenaPacked_12, 0x0008
PackedSpriteTiming_SelectionArenaPacked_21:
    SpriteWordFrame PackedSpriteFrame_SelectionArenaPacked_13, 0x0004
PackedSpriteTiming_SelectionArenaPacked_22:
    SpriteWordFrame PackedSpriteFrame_SelectionArenaPacked_11, 0x00FF
PackedSpriteTiming_SelectionArenaPacked_23:
    SpriteWordLoop PackedSpriteAnimation_SelectionArenaPacked_12
PackedSpriteFrame_SelectionArenaPacked_11:
    PackedSpritePiece 0x6800, 0x0900, -32, -12
    PackedSpritePiece 0xE806, 0x0600, -16, -8
PackedSpriteFrame_SelectionArenaPacked_12:
    PackedSpritePiece 0x681E, 0x0600, -16, -7
    PackedSpritePiece 0xE800, 0x0900, -32, -12
PackedSpriteFrame_SelectionArenaPacked_13:
    PackedSpritePiece 0x6824, 0x0A00, -16, -11
    PackedSpritePiece 0xE800, 0x0900, -32, -12

FinalStageArena_VisibleIdleAnimation:
    /* Arena attributes $4280 supply base $280. The 256-tile $0FDC14->$5000
     * and 213-tile $0FEF58->$7000 uploads cover this band's $280..$441 span.
     * Phase names do not assign artwork identities to the arena children. */
    SpriteWordFrame FinalStageArena_VisibleIdle_Frame0, 0x0008
FinalStageArena_VisibleIdle_Loop:
    SpriteWordLoop FinalStageArena_VisibleIdleAnimation
FinalStageArena_VisibleIdle_Frame0:
    PackedSpritePiece 0x48AB, 0x0900, -35, -11
    PackedSpritePiece 0x49AE, 0x0A00, -56, -11
    PackedSpritePiece 0x4866, 0x0400, -37, -18
    PackedSpritePiece 0x4868, 0x0100, -29, -18
    PackedSpritePiece 0x486A, 0x0100, -13, -15
    PackedSpritePiece 0x4066, 0x0400, -37, 3
    PackedSpritePiece 0x4068, 0x0100, -29, 11
    PackedSpritePiece 0x406A, 0x0100, -13, 8
    PackedSpritePiece 0x4968, 0x0600, -19, -15
    PackedSpritePiece 0x4168, 0x0600, -19, 0
    PackedSpritePiece 0x496E, 0x0500, 5, -19
    PackedSpritePiece 0x416E, 0x0500, 5, 4
    PackedSpritePiece 0xC9C1, 0x0000, -24, -3

FinalStageArena_TargetPatternMidVitalityAnimation:
    SpriteWordFrame FinalStageArena_TargetPatternMidVitality_Frame0, 0x0008
FinalStageArena_TargetPatternMidVitality_Loop:
    SpriteWordLoop FinalStageArena_TargetPatternMidVitalityAnimation
FinalStageArena_TargetPatternMidVitality_Frame0:
    PackedSpritePiece 0x4866, 0x0400, -37, -9
    PackedSpritePiece 0x4868, 0x0100, -29, -9
    PackedSpritePiece 0x486A, 0x0100, -13, -6
    PackedSpritePiece 0x488D, 0x0900, -38, -6
    PackedSpritePiece 0x4972, 0x0900, -49, -6
    PackedSpritePiece 0x4845, 0x0400, -36, 4
    PackedSpritePiece 0x4847, 0x0100, -28, 12
    PackedSpritePiece 0x4849, 0x0000, -12, 15
    PackedSpritePiece 0x48B1, 0x0A00, -22, -6
    PackedSpritePiece 0x48BA, 0x0000, 2, 4
    PackedSpritePiece 0x48BB, 0x0000, 2, -8
    PackedSpritePiece 0x48BC, 0x0C00, 10, -14
    PackedSpritePiece 0xC9BF, 0x0100, -26, 3

FinalStageArena_PostPursuitAnimation:
    SpriteWordFrame FinalStageArena_PostPursuit_Frame0, 0x0006
FinalStageArena_PostPursuit_Timing1:
    SpriteWordFrame FinalStageArena_PostPursuit_Frame1, 0x0008
FinalStageArena_PostPursuit_Timing2:
    SpriteWordFrame FinalStageArena_PostPursuit_Frame2, 0x00FF
FinalStageArena_PostPursuit_Loop:
    SpriteWordLoop FinalStageArena_PostPursuitAnimation
FinalStageArena_PostPursuit_Frame0:
    PackedSpritePiece 0x4866, 0x0400, -37, -9
    PackedSpritePiece 0x4868, 0x0100, -29, -9
    PackedSpritePiece 0x486A, 0x0100, -13, -6
    PackedSpritePiece 0x488D, 0x0900, -38, -6
    PackedSpritePiece 0x4972, 0x0900, -49, -6
    PackedSpritePiece 0x4845, 0x0400, -36, 4
    PackedSpritePiece 0x4847, 0x0100, -28, 12
    PackedSpritePiece 0x4849, 0x0000, -12, 15
    PackedSpritePiece 0x48B1, 0x0A00, -22, -6
    PackedSpritePiece 0x48BA, 0x0000, 2, 4
    PackedSpritePiece 0x48BB, 0x0000, 2, -8
    PackedSpritePiece 0x48BC, 0x0C00, 10, -14
    PackedSpritePiece 0xC9BF, 0x0100, -26, 3
FinalStageArena_PostPursuit_Frame2:
    PackedSpritePiece 0x4036, 0x0500, -31, -8
    PackedSpritePiece 0x403C, 0x0000, -27, 2
    PackedSpritePiece 0x4872, 0x0800, -16, 6
    PackedSpritePiece 0x48A5, 0x0900, -31, -5
    PackedSpritePiece 0x4972, 0x0900, -41, -3
    PackedSpritePiece 0x486C, 0x0600, -29, 11
    PackedSpritePiece 0x494E, 0x0900, -14, -5
    PackedSpritePiece 0x4954, 0x0D00, 2, -13
    PackedSpritePiece 0xC9BF, 0x0100, -21, 3
FinalStageArena_PostPursuit_Frame1:
    PackedSpritePiece 0x4036, 0x0500, -38, -7
    PackedSpritePiece 0x403C, 0x0000, -34, 3
    PackedSpritePiece 0x488D, 0x0900, -39, -5
    PackedSpritePiece 0x4972, 0x0900, -50, -4
    PackedSpritePiece 0x4051, 0x0900, -37, 12
    PackedSpritePiece 0x48B1, 0x0A00, -22, -6
    PackedSpritePiece 0x48BA, 0x0000, 2, 4
    PackedSpritePiece 0x48BB, 0x0000, 2, -8
    PackedSpritePiece 0x48BC, 0x0C00, 10, -14
    PackedSpritePiece 0xC9BF, 0x0100, -26, 3

FinalStageArena_TargetPatternLowVitalityAnimation:
    SpriteWordFrame FinalStageArena_TargetPatternLowVitality_Frame0, 0x0015
FinalStageArena_TargetPatternLowVitality_Timing1:
    SpriteWordFrame FinalStageArena_TargetPatternLowVitality_Frame1, 0x000A
FinalStageArena_TargetPatternLowVitality_Loop:
    SpriteWordLoop FinalStageArena_TargetPatternLowVitalityAnimation
FinalStageArena_TargetPatternLowVitality_Frame0:
    PackedSpritePiece 0x4036, 0x0500, -31, -8
    PackedSpritePiece 0x403C, 0x0000, -27, 2
    PackedSpritePiece 0x4872, 0x0800, -16, 6
    PackedSpritePiece 0x48A5, 0x0900, -31, -5
    PackedSpritePiece 0x4972, 0x0900, -41, -3
    PackedSpritePiece 0x486C, 0x0600, -29, 11
    PackedSpritePiece 0x494E, 0x0900, -14, -5
    PackedSpritePiece 0x4954, 0x0D00, 2, -13
    PackedSpritePiece 0xC9BF, 0x0100, -21, 3
FinalStageArena_TargetPatternLowVitality_Frame1:
    PackedSpritePiece 0x4036, 0x0500, -29, -10
    PackedSpritePiece 0x403C, 0x0000, -25, 0
    PackedSpritePiece 0x4872, 0x0800, -12, 7
    PackedSpritePiece 0x48A5, 0x0900, -27, -6
    PackedSpritePiece 0x4972, 0x0900, -37, -3
    PackedSpritePiece 0x486C, 0x0600, -25, 12
    PackedSpritePiece 0x4925, 0x0400, -14, -4
    PackedSpritePiece 0x4927, 0x0D00, -6, -12
    PackedSpritePiece 0x492F, 0x0400, 10, 4
    PackedSpritePiece 0x4931, 0x0400, 10, -20
    PackedSpritePiece 0xC9BF, 0x0100, -16, 1

FinalStageArena_TargetPatternFinalTierAnimation:
    SpriteWordFrame FinalStageArena_TargetPatternFinalTier_Frame0, 0x0015
FinalStageArena_TargetPatternFinalTier_Timing1:
    SpriteWordFrame FinalStageArena_TargetPatternFinalTier_Frame1, 0x000A
FinalStageArena_TargetPatternFinalTier_Loop:
    SpriteWordLoop FinalStageArena_TargetPatternFinalTierAnimation
FinalStageArena_TargetPatternFinalTier_Frame0:
    PackedSpritePiece 0x4809, 0x0500, -31, -10
    PackedSpritePiece 0x4808, 0x0000, -27, 6
    PackedSpritePiece 0x4806, 0x0100, -31, 14
    PackedSpritePiece 0x48A5, 0x0900, -31, -4
    PackedSpritePiece 0x4802, 0x0500, -29, 14
    PackedSpritePiece 0x4801, 0x0000, -23, 30
    PackedSpritePiece 0x4800, 0x0000, -27, 38
    PackedSpritePiece 0x4972, 0x0900, -42, -1
    PackedSpritePiece 0x494E, 0x0900, -14, -5
    PackedSpritePiece 0x4954, 0x0D00, 2, -13
    PackedSpritePiece 0xC9BF, 0x0100, -21, 4
FinalStageArena_TargetPatternFinalTier_Frame1:
    PackedSpritePiece 0x4809, 0x0500, -29, -13
    PackedSpritePiece 0x4808, 0x0000, -25, 3
    PackedSpritePiece 0x4806, 0x0100, -29, 11
    PackedSpritePiece 0x48A5, 0x0900, -27, -7
    PackedSpritePiece 0x4802, 0x0500, -27, 12
    PackedSpritePiece 0x4801, 0x0000, -21, 28
    PackedSpritePiece 0x4800, 0x0000, -25, 36
    PackedSpritePiece 0x4972, 0x0900, -39, -4
    PackedSpritePiece 0x4925, 0x0400, -14, -4
    PackedSpritePiece 0x4927, 0x0D00, -6, -12
    PackedSpritePiece 0x492F, 0x0400, 10, 4
    PackedSpritePiece 0x4931, 0x0400, 10, -20
    PackedSpritePiece 0xC9BF, 0x0100, -17, 1

FinalStageArena_TargetPatternHighVitalityAnimation:
    SpriteWordFrame FinalStageArena_TargetPatternHighVitality_Frame0, 0x0007
FinalStageArena_TargetPatternHighVitality_Timing1:
    SpriteWordFrame FinalStageArena_TargetPatternHighVitality_Frame1, 0x000D
FinalStageArena_TargetPatternHighVitality_Timing2:
    SpriteWordFrame FinalStageArena_TargetPatternHighVitality_Frame0, 0x0007
FinalStageArena_TargetPatternHighVitality_Timing3:
    SpriteWordFrame FinalStageArena_TargetPatternHighVitality_Frame2, 0x000D
FinalStageArena_TargetPatternHighVitality_Loop:
    SpriteWordLoop FinalStageArena_TargetPatternHighVitalityAnimation
FinalStageArena_TargetPatternHighVitality_Frame0:
    PackedSpritePiece 0x4866, 0x0400, -37, -9
    PackedSpritePiece 0x4868, 0x0100, -29, -9
    PackedSpritePiece 0x486A, 0x0100, -13, -6
    PackedSpritePiece 0x488D, 0x0900, -38, -6
    PackedSpritePiece 0x4972, 0x0900, -49, -6
    PackedSpritePiece 0x4845, 0x0400, -36, 4
    PackedSpritePiece 0x4847, 0x0100, -28, 12
    PackedSpritePiece 0x4849, 0x0000, -12, 15
    PackedSpritePiece 0x48B1, 0x0A00, -22, -6
    PackedSpritePiece 0x48BA, 0x0000, 2, 4
    PackedSpritePiece 0x48BB, 0x0000, 2, -8
    PackedSpritePiece 0x48BC, 0x0C00, 10, -14
    PackedSpritePiece 0xC9BF, 0x0100, -26, 3
FinalStageArena_TargetPatternHighVitality_Frame1:
    PackedSpritePiece 0x4972, 0x0900, -47, -7
    PackedSpritePiece 0x4866, 0x0400, -33, -10
    PackedSpritePiece 0x4868, 0x0100, -25, -10
    PackedSpritePiece 0x486A, 0x0100, -9, -7
    PackedSpritePiece 0x409F, 0x0900, -37, -5
    PackedSpritePiece 0x4845, 0x0400, -40, 3
    PackedSpritePiece 0x4847, 0x0100, -32, 11
    PackedSpritePiece 0x4849, 0x0000, -16, 14
    PackedSpritePiece 0x48B1, 0x0A00, -22, -6
    PackedSpritePiece 0x48BA, 0x0000, 2, 4
    PackedSpritePiece 0x48BB, 0x0000, 2, -8
    PackedSpritePiece 0x48BC, 0x0C00, 10, -14
    PackedSpritePiece 0xC9BF, 0x0100, -25, 3
FinalStageArena_TargetPatternHighVitality_Frame2:
    PackedSpritePiece 0x4866, 0x0400, -41, -6
    PackedSpritePiece 0x4868, 0x0100, -33, -6
    PackedSpritePiece 0x486A, 0x0100, -17, -3
    PackedSpritePiece 0x48A5, 0x0900, -38, -5
    PackedSpritePiece 0x4972, 0x0900, -48, -3
    PackedSpritePiece 0x4845, 0x0400, -35, 5
    PackedSpritePiece 0x4847, 0x0100, -27, 13
    PackedSpritePiece 0x4849, 0x0000, -11, 16
    PackedSpritePiece 0x48B1, 0x0A00, -22, -6
    PackedSpritePiece 0x48BA, 0x0000, 2, 4
    PackedSpritePiece 0x48BB, 0x0000, 2, -8
    PackedSpritePiece 0x48BC, 0x0C00, 10, -14
    PackedSpritePiece 0xC9BF, 0x0100, -27, 3

FinalStageArena_ImpactPatternAnimation:
    SpriteWordFrame FinalStageArena_ImpactPattern_Frame0, 0x0008
FinalStageArena_ImpactPattern_Loop:
    SpriteWordLoop FinalStageArena_ImpactPatternAnimation
FinalStageArena_ImpactPattern_Frame0:
    PackedSpritePiece 0x482F, 0x0500, -18, 0
    PackedSpritePiece 0x4833, 0x0400, -10, 16
    PackedSpritePiece 0x4835, 0x0000, -18, 21
    PackedSpritePiece 0x483A, 0x0400, -9, 16
    PackedSpritePiece 0x483C, 0x0000, -14, 14
    PackedSpritePiece 0x4993, 0x0A00, -27, 6
    PackedSpritePiece 0x4884, 0x0A00, -22, -2
    PackedSpritePiece 0x4836, 0x0500, -18, 16
    PackedSpritePiece 0x4925, 0x0400, -14, -4
    PackedSpritePiece 0x4927, 0x0D00, -6, -12
    PackedSpritePiece 0x492F, 0x0400, 10, 4
    PackedSpritePiece 0xC931, 0x0400, 10, -20

FinalStageArena_TrackingPatternAnimation:
    SpriteWordFrame FinalStageArena_TrackingPattern_Frame0, 0x000A
FinalStageArena_TrackingPattern_Timing1:
    SpriteWordFrame FinalStageArena_TrackingPattern_Frame1, 0x000E
FinalStageArena_TrackingPattern_Timing2:
    SpriteWordFrame FinalStageArena_TrackingPattern_Frame2, 0x000A
FinalStageArena_TrackingPattern_Timing3:
    SpriteWordFrame FinalStageArena_TrackingPattern_Frame3, 0x000E
FinalStageArena_TrackingPattern_Loop:
    SpriteWordLoop FinalStageArena_TrackingPatternAnimation
FinalStageArena_TrackingPattern_Frame0:
    PackedSpritePiece 0x4866, 0x0400, -37, -7
    PackedSpritePiece 0x4868, 0x0100, -29, -7
    PackedSpritePiece 0x486A, 0x0100, -13, -4
    PackedSpritePiece 0x488D, 0x0900, -38, -5
    PackedSpritePiece 0x4972, 0x0900, -48, -5
    PackedSpritePiece 0x4845, 0x0400, -36, 4
    PackedSpritePiece 0x4847, 0x0100, -28, 12
    PackedSpritePiece 0x4849, 0x0000, -12, 15
    PackedSpritePiece 0x48E8, 0x0600, -22, -1
    PackedSpritePiece 0x48EE, 0x0500, 2, -5
    PackedSpritePiece 0xC9BF, 0x0100, -26, 3
FinalStageArena_TrackingPattern_Frame1:
    PackedSpritePiece 0x4866, 0x0400, -35, -9
    PackedSpritePiece 0x4868, 0x0100, -27, -9
    PackedSpritePiece 0x486A, 0x0100, -11, -6
    PackedSpritePiece 0x488D, 0x0900, -36, -5
    PackedSpritePiece 0x4972, 0x0900, -46, -5
    PackedSpritePiece 0x4845, 0x0400, -34, 6
    PackedSpritePiece 0x4847, 0x0100, -26, 14
    PackedSpritePiece 0x4849, 0x0000, -10, 17
    PackedSpritePiece 0x48C0, 0x0700, -22, -2
    PackedSpritePiece 0x48C8, 0x0400, 10, 6
    PackedSpritePiece 0x48CA, 0x0100, 2, -7
    PackedSpritePiece 0xC9BF, 0x0100, -24, 3
FinalStageArena_TrackingPattern_Frame2:
    PackedSpritePiece 0x4866, 0x0400, -37, -7
    PackedSpritePiece 0x4868, 0x0100, -29, -7
    PackedSpritePiece 0x486A, 0x0100, -13, -4
    PackedSpritePiece 0x488D, 0x0900, -38, -5
    PackedSpritePiece 0x4972, 0x0900, -48, -5
    PackedSpritePiece 0x48CC, 0x0600, -22, -2
    PackedSpritePiece 0x48D2, 0x0100, -14, 14
    PackedSpritePiece 0x48D4, 0x0500, 2, -6
    PackedSpritePiece 0x49BF, 0x0100, -26, 3
    PackedSpritePiece 0x4845, 0x0400, -36, 4
    PackedSpritePiece 0x4847, 0x0100, -28, 12
    PackedSpritePiece 0xC849, 0x0000, -12, 15
FinalStageArena_TrackingPattern_Frame3:
    PackedSpritePiece 0x4866, 0x0400, -35, -5
    PackedSpritePiece 0x4868, 0x0100, -27, -5
    PackedSpritePiece 0x486A, 0x0100, -11, -2
    PackedSpritePiece 0x488D, 0x0900, -36, -5
    PackedSpritePiece 0x4972, 0x0900, -46, -5
    PackedSpritePiece 0x48D8, 0x0A00, -19, -8
    PackedSpritePiece 0x48E1, 0x0000, 1, 8
    PackedSpritePiece 0x48E2, 0x0400, 9, 8
    PackedSpritePiece 0x48E4, 0x0500, 1, -16
    PackedSpritePiece 0x49BF, 0x0100, -24, 3
    PackedSpritePiece 0x4845, 0x0400, -34, 2
    PackedSpritePiece 0x4847, 0x0100, -26, 10
    PackedSpritePiece 0xC849, 0x0000, -10, 13

FinalStageArena_RingLaunchAnimation:
    SpriteWordFrame FinalStageArena_TimedFlashFrameB, 0x0008
FinalStageArena_RingLaunch_Loop:
    SpriteWordLoop FinalStageArena_RingLaunchAnimation
FinalStageArena_TimedFlashFrameB:
    PackedSpritePiece 0x482F, 0x0500, -20, 7
    PackedSpritePiece 0x4833, 0x0400, -12, 23
    PackedSpritePiece 0x4835, 0x0000, -20, 28
    PackedSpritePiece 0x483C, 0x0000, -16, 19
    PackedSpritePiece 0x483A, 0x0400, -11, 21
    PackedSpritePiece 0x4993, 0x0A00, -31, 11
    PackedSpritePiece 0x4884, 0x0A00, -27, 4
    PackedSpritePiece 0x4836, 0x0500, -20, 21
    PackedSpritePiece 0x4933, 0x0A00, -14, -3
    PackedSpritePiece 0x493C, 0x0100, -6, 21
    PackedSpritePiece 0x493E, 0x0100, 2, -11
    PackedSpritePiece 0xC940, 0x0000, 10, -19

FinalStageArena_AlternateHazardAnimation:
    SpriteWordFrame FinalStageArena_TimedFlashFrameA, 0x0008
FinalStageArena_AlternateHazard_Loop:
    SpriteWordLoop FinalStageArena_AlternateHazardAnimation
FinalStageArena_TimedFlashFrameA:
    PackedSpritePiece 0x4036, 0x0500, -22, 7
    PackedSpritePiece 0x403C, 0x0000, -18, 17
    PackedSpritePiece 0x4872, 0x0800, -8, 28
    PackedSpritePiece 0x4993, 0x0A00, -30, 18
    PackedSpritePiece 0x4884, 0x0A00, -25, 11
    PackedSpritePiece 0x486C, 0x0600, -21, 33
    PackedSpritePiece 0x495C, 0x0900, -7, 5
    PackedSpritePiece 0x4962, 0x0500, 2, -11
    PackedSpritePiece 0x4966, 0x0000, 10, -19
    PackedSpritePiece 0x4967, 0x0000, 9, 12
    PackedSpritePiece 0xC9BF, 0x0100, -13, 11

FinalStageArena_ActiveLaunchAnimation:
    SpriteWordFrame FinalStageArena_ActiveLaunch_Frame0, 0x0008
FinalStageArena_ActiveLaunch_Loop:
    SpriteWordLoop FinalStageArena_ActiveLaunchAnimation
FinalStageArena_ActiveLaunch_Frame0:
    PackedSpritePiece 0x4036, 0x0500, -34, -14
    PackedSpritePiece 0x403C, 0x0000, -30, -4
    PackedSpritePiece 0x4872, 0x0800, -17, 2
    PackedSpritePiece 0x488D, 0x0900, -34, -11
    PackedSpritePiece 0x4978, 0x0A00, -46, -11
    PackedSpritePiece 0x486C, 0x0600, -30, 7
    PackedSpritePiece 0x4918, 0x0700, -18, -10
    PackedSpritePiece 0x4920, 0x0400, 14, -10
    PackedSpritePiece 0x4922, 0x0200, -10, 6
    PackedSpritePiece 0xC9BF, 0x0100, -22, -3

FinalStageArena_BounceOrDescentAnimation:
    SpriteWordFrame FinalStageArena_BounceOrDescent_Frame0, 0x0008
FinalStageArena_BounceOrDescent_Loop:
    SpriteWordLoop FinalStageArena_BounceOrDescentAnimation
FinalStageArena_BounceOrDescent_Frame0:
    PackedSpritePiece 0x403C, 0x0000, -23, -5
    PackedSpritePiece 0x4036, 0x0500, -27, -15
    PackedSpritePiece 0x4993, 0x0A00, -36, -4
    PackedSpritePiece 0x4884, 0x0A00, -31, -11
    PackedSpritePiece 0x4051, 0x0900, -26, 11
    PackedSpritePiece 0x490C, 0x0900, -9, -11
    PackedSpritePiece 0x4912, 0x0900, 7, -15
    PackedSpritePiece 0xC9BF, 0x0100, -14, -6

PackedSpriteAnimation_SelectionArenaPacked_13:
    SpriteWordFrame PackedSpriteFrame_SelectionArenaPacked_14, 0x0008
PackedSpriteTiming_SelectionArenaPacked_24:
    SpriteWordLoop PackedSpriteAnimation_SelectionArenaPacked_13
PackedSpriteFrame_SelectionArenaPacked_14:
    PackedSpritePiece 0x482F, 0x0500, -20, -11
    PackedSpritePiece 0x4833, 0x0400, -12, 5
    PackedSpritePiece 0x4835, 0x0000, -20, 10
    PackedSpritePiece 0x483A, 0x0400, -10, 7
    PackedSpritePiece 0x483C, 0x0000, -15, 2
    PackedSpritePiece 0x4993, 0x0A00, -29, -4
    PackedSpritePiece 0x4884, 0x0A00, -26, -12
    PackedSpritePiece 0x4836, 0x0500, -19, 7
    PackedSpritePiece 0x490C, 0x0900, -9, -11
    PackedSpritePiece 0xC912, 0x0900, 7, -15

PackedSpriteAnimation_SelectionArenaPacked_14:
    SpriteWordFrame PackedSpriteFrame_SelectionArenaPacked_15, 0x0008
PackedSpriteTiming_SelectionArenaPacked_25:
    SpriteWordLoop PackedSpriteAnimation_SelectionArenaPacked_14
PackedSpriteFrame_SelectionArenaPacked_15:
    PackedSpritePiece 0x481A, 0x0500, -23, -10
    PackedSpritePiece 0x481E, 0x0500, -7, -4
    PackedSpritePiece 0x4993, 0x0A00, -32, -2
    PackedSpritePiece 0x4884, 0x0A00, -28, -9
    PackedSpritePiece 0x4812, 0x0500, -22, 13
    PackedSpritePiece 0x4816, 0x0500, -6, 21
    PackedSpritePiece 0x490C, 0x0900, -9, -11
    PackedSpritePiece 0x4912, 0x0900, 7, -15
    PackedSpritePiece 0xC9BF, 0x0100, -17, -6

FinalStageArena_RingSpawnAnimation:
    SpriteWordFrame FinalStageArena_RingSpawn_Frame0, 0x000B
FinalStageArena_RingSpawn_Timing1:
    SpriteWordFrame FinalStageArena_RingSpawn_Frame1, 0x00FF
FinalStageArena_RingSpawn_Loop:
    SpriteWordLoop FinalStageArena_RingSpawnAnimation
FinalStageArena_RingSpawn_Frame0:
    PackedSpritePiece 0x49A5, 0x0A00, -29, -14
    PackedSpritePiece 0x486C, 0x0600, -15, 8
    PackedSpritePiece 0x4872, 0x0800, -2, 3
    PackedSpritePiece 0x407B, 0x0900, -21, -13
    PackedSpritePiece 0x4875, 0x0900, -33, -29
    PackedSpritePiece 0x4082, 0x0400, -5, -5
    PackedSpritePiece 0x48FF, 0x0E00, -5, -15
    PackedSpritePiece 0x49C1, 0x0000, -6, -5
    PackedSpritePiece 0xC90B, 0x0000, 3, -23
FinalStageArena_RingSpawn_Frame1:
    PackedSpritePiece 0x49A5, 0x0A00, -25, -14
    PackedSpritePiece 0x4866, 0x0400, -13, -19
    PackedSpritePiece 0x4868, 0x0100, -5, -19
    PackedSpritePiece 0x486A, 0x0100, 11, -16
    PackedSpritePiece 0x487B, 0x0900, -21, -13
    PackedSpritePiece 0x4882, 0x0400, -5, -13
    PackedSpritePiece 0x4075, 0x0900, -32, 3
    PackedSpritePiece 0x48FF, 0x0E00, -5, -15
    PackedSpritePiece 0x490B, 0x0000, 3, -23
    PackedSpritePiece 0xC9C1, 0x0000, -8, -5

FinalStageArena_RingPatternAnimation:
    SpriteWordFrame FinalStageArena_RingPattern_Frame0, 0x000E
FinalStageArena_RingPattern_Timing1:
    SpriteWordFrame FinalStageArena_RingPattern_Frame1, 0x0004
FinalStageArena_RingPattern_Timing2:
    SpriteWordFrame FinalStageArena_RingPattern_Frame2, 0x00FF
FinalStageArena_RingPattern_Loop:
    SpriteWordLoop FinalStageArena_RingPatternAnimation
FinalStageArena_RingPattern_Frame1:
    PackedSpritePiece 0x4036, 0x0500, -31, -8
    PackedSpritePiece 0x403C, 0x0000, -27, 2
    PackedSpritePiece 0x4872, 0x0800, -16, 6
    PackedSpritePiece 0x48A5, 0x0900, -31, -5
    PackedSpritePiece 0x4972, 0x0900, -41, -3
    PackedSpritePiece 0x486C, 0x0600, -29, 11
    PackedSpritePiece 0x494E, 0x0900, -14, -5
    PackedSpritePiece 0x4954, 0x0D00, 2, -13
    PackedSpritePiece 0xC9BF, 0x0100, -21, 3
FinalStageArena_RingPattern_Frame0:
    PackedSpritePiece 0x4809, 0x0500, -31, -10
    PackedSpritePiece 0x4808, 0x0000, -27, 6
    PackedSpritePiece 0x4806, 0x0100, -31, 14
    PackedSpritePiece 0x48A5, 0x0900, -31, -4
    PackedSpritePiece 0x4802, 0x0500, -29, 14
    PackedSpritePiece 0x4801, 0x0000, -23, 30
    PackedSpritePiece 0x4800, 0x0000, -27, 38
    PackedSpritePiece 0x4972, 0x0900, -42, -1
    PackedSpritePiece 0x494E, 0x0900, -14, -5
    PackedSpritePiece 0x4954, 0x0D00, 2, -13
    PackedSpritePiece 0xC9BF, 0x0100, -21, 4
FinalStageArena_RingPattern_Frame2:
    PackedSpritePiece 0x4851, 0x0900, -34, -35
    PackedSpritePiece 0x488D, 0x0900, -35, -17
    PackedSpritePiece 0x4972, 0x0900, -45, -16
    PackedSpritePiece 0x485D, 0x0100, -38, 3
    PackedSpritePiece 0x485F, 0x0800, -34, 11
    PackedSpritePiece 0x4862, 0x0500, -38, 35
    PackedSpritePiece 0x4941, 0x0A00, -14, -16
    PackedSpritePiece 0x494A, 0x0100, -6, 8
    PackedSpritePiece 0x494C, 0x0000, 10, 0
    PackedSpritePiece 0x494D, 0x0000, 10, -16
    PackedSpritePiece 0xC9BF, 0x0100, -22, -8

FinalStageArena_AnchorReleaseAnimation:
    SpriteWordFrame FinalStageArena_CoreDescentFrame, 0x000D
FinalStageArena_PursuitPatternAnimation:
    /* Public interior entry: pursuit skips AnchorRelease's first timing row. */
    SpriteWordFrame FinalStageArena_AnchorRelease_Frame1, 0x0006
FinalStageArena_AnchorRelease_Timing2:
    SpriteWordFrame FinalStageArena_AnchorRelease_Frame2, 0x0013
FinalStageArena_AnchorRelease_Timing3:
    SpriteWordFrame FinalStageArena_AnchorRelease_Frame3, 0x00FF
FinalStageArena_AnchorRelease_Loop:
    SpriteWordLoop FinalStageArena_AnchorReleaseAnimation
FinalStageArena_CoreDescentFrame:
    PackedSpritePiece 0x4802, 0x0500, -34, 4
    PackedSpritePiece 0x4801, 0x0000, -28, 20
    PackedSpritePiece 0x4800, 0x0000, -32, 28
    PackedSpritePiece 0x4893, 0x0900, -31, -15
    PackedSpritePiece 0x4851, 0x0900, -27, -33
    PackedSpritePiece 0x4978, 0x0A00, -44, -19
    PackedSpritePiece 0x4941, 0x0A00, -14, -15
    PackedSpritePiece 0x494A, 0x0100, -6, 9
    PackedSpritePiece 0x494C, 0x0000, 10, 1
    PackedSpritePiece 0x494D, 0x0000, 10, -15
    PackedSpritePiece 0xC9BF, 0x0100, -21, -7
FinalStageArena_AnchorRelease_Frame1:
    PackedSpritePiece 0x4822, 0x0500, -37, -4
    PackedSpritePiece 0x4826, 0x0000, -37, -12
    PackedSpritePiece 0x4093, 0x0900, -30, -3
    PackedSpritePiece 0x4972, 0x0900, -42, 2
    PackedSpritePiece 0x4802, 0x0500, -28, 14
    PackedSpritePiece 0x4801, 0x0000, -22, 30
    PackedSpritePiece 0x4800, 0x0000, -26, 38
    PackedSpritePiece 0x494E, 0x0900, -14, -6
    PackedSpritePiece 0x4954, 0x0D00, 2, -14
    PackedSpritePiece 0xC9BF, 0x0100, -20, 3
FinalStageArena_AnchorRelease_Frame2:
    PackedSpritePiece 0x4809, 0x0500, -21, 25
    PackedSpritePiece 0x4808, 0x0000, -17, 41
    PackedSpritePiece 0x4806, 0x0100, -21, 49
    PackedSpritePiece 0x4899, 0x0900, -23, 10
    PackedSpritePiece 0x4972, 0x0900, -30, 16
    PackedSpritePiece 0x480D, 0x0500, -31, 1
    PackedSpritePiece 0x4811, 0x0000, -27, -7
    PackedSpritePiece 0x495C, 0x0900, -6, 6
    PackedSpritePiece 0x4962, 0x0500, 2, -10
    PackedSpritePiece 0x4966, 0x0000, 10, -18
    PackedSpritePiece 0x4967, 0x0000, 10, 13
    PackedSpritePiece 0xC9BF, 0x0100, -11, 14
FinalStageArena_AnchorRelease_Frame3:
    PackedSpritePiece 0x4809, 0x0500, -31, -10
    PackedSpritePiece 0x4808, 0x0000, -27, 6
    PackedSpritePiece 0x4806, 0x0100, -31, 14
    PackedSpritePiece 0x48A5, 0x0900, -31, -4
    PackedSpritePiece 0x4802, 0x0500, -29, 14
    PackedSpritePiece 0x4801, 0x0000, -23, 30
    PackedSpritePiece 0x4800, 0x0000, -27, 38
    PackedSpritePiece 0x4972, 0x0900, -42, -1
    PackedSpritePiece 0x494E, 0x0900, -14, -5
    PackedSpritePiece 0x4954, 0x0D00, 2, -13
    PackedSpritePiece 0xC9BF, 0x0100, -21, 4

FinalStageArena_LaunchSettleAnimation:
    /* Show the entry pose once, then loop only the 255-tick settled pose. */
    SpriteWordFrame FinalStageArena_LaunchSettle_Frame0, 0x0010
FinalStageArena_LaunchSettle_Timing1:
    SpriteWordFrame FinalStageArena_LaunchSettle_Frame1, 0x00FF
FinalStageArena_LaunchSettle_Loop:
    SpriteWordLoop FinalStageArena_LaunchSettle_Timing1
FinalStageArena_LaunchSettle_Frame1:
    PackedSpritePiece 0x486C, 0x0600, -15, -4
    PackedSpritePiece 0x4872, 0x0800, -2, -9
    PackedSpritePiece 0x49A5, 0x0A00, -21, -25
    PackedSpritePiece 0x489F, 0x0900, -14, -24
    PackedSpritePiece 0x48F2, 0x0E00, -3, -20
    PackedSpritePiece 0x48FE, 0x0000, 13, 12
    PackedSpritePiece 0x483D, 0x0500, -13, -34
    PackedSpritePiece 0xC841, 0x0500, 3, -34
FinalStageArena_LaunchSettle_Frame0:
    PackedSpritePiece 0x482F, 0x0500, -10, -23
    PackedSpritePiece 0x4833, 0x0400, -2, -7
    PackedSpritePiece 0x4835, 0x0000, -10, -2
    PackedSpritePiece 0x4993, 0x0A00, -20, -20
    PackedSpritePiece 0x4884, 0x0A00, -17, -27
    PackedSpritePiece 0x4857, 0x0100, -16, -9
    PackedSpritePiece 0x4859, 0x0800, -16, -1
    PackedSpritePiece 0x485C, 0x0000, -15, 23
    PackedSpritePiece 0x48F2, 0x0E00, -3, -20
    PackedSpritePiece 0xC8FE, 0x0000, 13, 12

FinalStageArena_PatternHoldAnimation:
    SpriteWordFrame FinalStageArena_PatternHold_Frame0, 0x0004
FinalStageArena_PatternHold_Timing1:
    SpriteWordFrame FinalStageArena_PatternHold_Frame1, 0x0007
FinalStageArena_PatternHold_Timing2:
    SpriteWordFrame FinalStageArena_PatternHold_Frame2, 0x0008
FinalStageArena_PatternHold_Timing3:
    SpriteWordFrame FinalStageArena_PatternHold_Frame3, 0x00FF
FinalStageArena_PatternHold_Loop:
    SpriteWordLoop FinalStageArena_PatternHoldAnimation
FinalStageArena_PatternHold_Frame3:
    PackedSpritePiece 0x4866, 0x0400, -37, -9
    PackedSpritePiece 0x4868, 0x0100, -29, -9
    PackedSpritePiece 0x486A, 0x0100, -13, -6
    PackedSpritePiece 0x488D, 0x0900, -38, -6
    PackedSpritePiece 0x4972, 0x0900, -49, -6
    PackedSpritePiece 0x4845, 0x0400, -36, 4
    PackedSpritePiece 0x4847, 0x0100, -28, 12
    PackedSpritePiece 0x4849, 0x0000, -12, 15
    PackedSpritePiece 0x48B1, 0x0A00, -22, -6
    PackedSpritePiece 0x48BA, 0x0000, 2, 4
    PackedSpritePiece 0x48BB, 0x0000, 2, -8
    PackedSpritePiece 0x48BC, 0x0C00, 10, -14
    PackedSpritePiece 0xC9BF, 0x0100, -26, 3
FinalStageArena_PatternHold_Frame0:
    PackedSpritePiece 0x486C, 0x0600, -15, -4
    PackedSpritePiece 0x4872, 0x0800, -2, -9
    PackedSpritePiece 0x49A5, 0x0A00, -21, -25
    PackedSpritePiece 0x489F, 0x0900, -14, -24
    PackedSpritePiece 0x48F2, 0x0E00, -3, -20
    PackedSpritePiece 0x48FE, 0x0000, 13, 12
    PackedSpritePiece 0x483D, 0x0500, -13, -34
    PackedSpritePiece 0xC841, 0x0500, 3, -34
FinalStageArena_PatternHold_Frame1:
    PackedSpritePiece 0x4866, 0x0400, -13, -14
    PackedSpritePiece 0x4868, 0x0100, -5, -14
    PackedSpritePiece 0x486A, 0x0100, 11, -11
    PackedSpritePiece 0x4993, 0x0A00, -28, -5
    PackedSpritePiece 0x409F, 0x0900, -20, -7
    PackedSpritePiece 0x403D, 0x0500, -21, 12
    PackedSpritePiece 0x4041, 0x0500, -5, 12
    PackedSpritePiece 0x48FF, 0x0E00, -5, -14
    PackedSpritePiece 0xC9BF, 0x0100, -9, -4
FinalStageArena_PatternHold_Frame2:
    PackedSpritePiece 0x4866, 0x0400, -25, -5
    PackedSpritePiece 0x4868, 0x0100, -17, -5
    PackedSpritePiece 0x486A, 0x0100, -1, -2
    PackedSpritePiece 0x4993, 0x0A00, -35, 4
    PackedSpritePiece 0x4884, 0x0A00, -30, -3
    PackedSpritePiece 0x4845, 0x0400, -24, 13
    PackedSpritePiece 0x4847, 0x0100, -16, 21
    PackedSpritePiece 0x4849, 0x0000, 0, 24
    PackedSpritePiece 0x4925, 0x0400, -14, -3
    PackedSpritePiece 0x4927, 0x0D00, -6, -11
    PackedSpritePiece 0x492F, 0x0400, 10, 5
    PackedSpritePiece 0x4931, 0x0400, 10, -19
    PackedSpritePiece 0xC9BF, 0x0100, -16, 0

FinalStageArena_PhaseTransitionAnimation:
    SpriteWordFrame FinalStageArena_PhaseTransition_Frame0, 0x0015
FinalStageArena_PhaseTransition_Timing1:
    SpriteWordFrame FinalStageArena_PhaseTransition_Frame1, 0x0014
FinalStageArena_PhaseTransition_Loop:
    SpriteWordLoop FinalStageArena_PhaseTransitionAnimation
FinalStageArena_PhaseTransition_Frame0:
    PackedSpritePiece 0x4866, 0x0400, -25, -5
    PackedSpritePiece 0x4868, 0x0100, -17, -5
    PackedSpritePiece 0x486A, 0x0100, -1, -2
    PackedSpritePiece 0x4993, 0x0A00, -35, 4
    PackedSpritePiece 0x4884, 0x0A00, -30, -3
    PackedSpritePiece 0x4845, 0x0400, -24, 13
    PackedSpritePiece 0x4847, 0x0100, -16, 21
    PackedSpritePiece 0x4849, 0x0000, 0, 24
    PackedSpritePiece 0x4925, 0x0400, -14, -3
    PackedSpritePiece 0x4927, 0x0D00, -6, -11
    PackedSpritePiece 0x492F, 0x0400, 10, 5
    PackedSpritePiece 0x4931, 0x0400, 10, -19
    PackedSpritePiece 0xC9BF, 0x0100, -16, 0
FinalStageArena_PhaseTransition_Frame1:
    PackedSpritePiece 0x4866, 0x0400, -22, -5
    PackedSpritePiece 0x4868, 0x0100, -14, -5
    PackedSpritePiece 0x486A, 0x0100, 2, -2
    PackedSpritePiece 0x4993, 0x0A00, -32, 4
    PackedSpritePiece 0x4884, 0x0A00, -29, -3
    PackedSpritePiece 0x4845, 0x0400, -21, 13
    PackedSpritePiece 0x4847, 0x0100, -13, 21
    PackedSpritePiece 0x4849, 0x0000, 3, 24
    PackedSpritePiece 0x4925, 0x0400, -14, -3
    PackedSpritePiece 0x4927, 0x0D00, -6, -11
    PackedSpritePiece 0x492F, 0x0400, 10, 5
    PackedSpritePiece 0x4931, 0x0400, 10, -19
    PackedSpritePiece 0xC9BF, 0x0100, -15, 0

AttractFinalSceneCast_StaticPlacementAAnimation:
    /* Seven cast records share six streams. Attributes $0340/$0B40 use base
     * $340; the 28-tile $0EBE40->$6800 sheet covers offsets $00..$1B. */
    SpriteWordFrame AttractFinalSceneCast_StaticPlacementA_Frame0, 0x0008
AttractFinalSceneCast_StaticPlacementA_Loop:
    SpriteWordLoop AttractFinalSceneCast_StaticPlacementAAnimation
AttractFinalSceneCast_StaticPlacementA_Frame0:
    PackedSpritePiece 0xE800, 0x0500, -12, -11

PackedSpriteAnimation_SelectionArenaPacked_15:
    SpriteWordFrame PackedSpriteFrame_SelectionArenaPacked_16, 0x0008
PackedSpriteTiming_SelectionArenaPacked_26:
    SpriteWordLoop PackedSpriteAnimation_SelectionArenaPacked_15
PackedSpriteFrame_SelectionArenaPacked_16:
    PackedSpritePiece 0xE804, 0x0500, -10, -10

AttractFinalSceneCast_HorizontalPacerAnimation:
    SpriteWordFrame AttractFinalSceneCast_HorizontalPacer_Frame0, 0x0008
AttractFinalSceneCast_HorizontalPacer_Timing1:
    SpriteWordFrame AttractFinalSceneCast_HorizontalPacer_Frame1, 0x0008
AttractFinalSceneCast_HorizontalPacer_Loop:
    SpriteWordLoop AttractFinalSceneCast_HorizontalPacerAnimation
AttractFinalSceneCast_HorizontalPacer_Frame0:
    PackedSpritePiece 0xE808, 0x0500, -11, -9
AttractFinalSceneCast_HorizontalPacer_Frame1:
    PackedSpritePiece 0xE80C, 0x0100, -12, -3

AttractFinalSceneCast_SharedStaticPairAnimation:
    SpriteWordFrame AttractFinalSceneCast_SharedStaticPair_Frame0, 0x0008
AttractFinalSceneCast_SharedStaticPair_Timing1:
    SpriteWordFrame AttractFinalSceneCast_SharedStaticPair_Frame1, 0x0008
AttractFinalSceneCast_SharedStaticPair_Loop:
    SpriteWordLoop AttractFinalSceneCast_SharedStaticPairAnimation
AttractFinalSceneCast_SharedStaticPair_Frame0:
    PackedSpritePiece 0xE800, 0x0500, -12, -11
AttractFinalSceneCast_SharedStaticPair_Frame1:
    PackedSpritePiece 0xE810, 0x0500, -12, -11

AttractFinalSceneCast_StaticPlacementBAnimation:
    SpriteWordFrame AttractFinalSceneCast_StaticPlacementB_Frame0, 0x0008
AttractFinalSceneCast_StaticPlacementB_Timing1:
    SpriteWordFrame AttractFinalSceneCast_StaticPlacementB_Frame1, 0x0008
AttractFinalSceneCast_StaticPlacementB_Timing2:
    SpriteWordFrame AttractFinalSceneCast_StaticPlacementB_Frame2, 0x0004
AttractFinalSceneCast_StaticPlacementB_Timing3:
    SpriteWordFrame AttractFinalSceneCast_StaticPlacementB_Frame3, 0x000C
AttractFinalSceneCast_StaticPlacementB_Loop:
    SpriteWordLoop AttractFinalSceneCast_StaticPlacementBAnimation
AttractFinalSceneCast_StaticPlacementB_Frame0:
    PackedSpritePiece 0xE800, 0x0500, -12, -11
AttractFinalSceneCast_StaticPlacementB_Frame2:
    PackedSpritePiece 0xE814, 0x0100, -14, -2
AttractFinalSceneCast_StaticPlacementB_Frame1:
    PackedSpritePiece 0xE816, 0x0500, -16, -3
AttractFinalSceneCast_StaticPlacementB_Frame3:
    PackedSpritePiece 0xE814, 0x0100, -16, -2

PackedSpriteAnimation_SelectionArenaPacked_16:
    SpriteWordFrame PackedSpriteFrame_SelectionArenaPacked_17, 0x0008
PackedSpriteTiming_SelectionArenaPacked_27:
    SpriteWordLoop PackedSpriteAnimation_SelectionArenaPacked_16
PackedSpriteFrame_SelectionArenaPacked_17:
    PackedSpritePiece 0xE80E, 0x0400, -7, -10

AttractFinalSceneCast_StaticPlacementEAnimation:
    SpriteWordFrame AttractFinalSceneCast_StaticPlacementE_Frame0, 0x0008
AttractFinalSceneCast_StaticPlacementE_Timing1:
    SpriteWordFrame AttractFinalSceneCast_StaticPlacementE_Frame1, 0x0008
AttractFinalSceneCast_StaticPlacementE_Timing2:
    SpriteWordFrame AttractFinalSceneCast_StaticPlacementE_Frame2, 0x0018
AttractFinalSceneCast_StaticPlacementE_Loop:
    SpriteWordLoop AttractFinalSceneCast_StaticPlacementEAnimation
AttractFinalSceneCast_StaticPlacementE_Frame2:
    PackedSpritePiece 0xE80E, 0x0400, -7, -4
AttractFinalSceneCast_StaticPlacementE_Frame0:
    PackedSpritePiece 0xE814, 0x0100, -14, -2
AttractFinalSceneCast_StaticPlacementE_Frame1:
    PackedSpritePiece 0xE816, 0x0500, -16, -3

PackedSpriteAnimation_SelectionArenaPacked_17:
    SpriteWordFrame PackedSpriteFrame_SelectionArenaPacked_18, 0x0008
PackedSpriteTiming_SelectionArenaPacked_28:
    SpriteWordFrame PackedSpriteFrame_SelectionArenaPacked_20, 0x0008
PackedSpriteTiming_SelectionArenaPacked_29:
    SpriteWordFrame PackedSpriteFrame_SelectionArenaPacked_19, 0x0008
PackedSpriteTiming_SelectionArenaPacked_30:
    SpriteWordHold PackedSpriteFrame_SelectionArenaPacked_21
PackedSpriteTiming_SelectionArenaPacked_31:
    SpriteWordLoop PackedSpriteAnimation_SelectionArenaPacked_17
PackedSpriteFrame_SelectionArenaPacked_18:
    PackedSpritePiece 0xE800, 0x0500, -12, -11
PackedSpriteFrame_SelectionArenaPacked_19:
    PackedSpritePiece 0xE804, 0x0500, -10, -10
PackedSpriteFrame_SelectionArenaPacked_20:
    PackedSpritePiece 0xE814, 0x0100, -14, -2
PackedSpriteFrame_SelectionArenaPacked_21:
    PackedSpritePiece 0xE81A, 0x0400, -8, -9

AttractFinalSceneCast_StaticPlacementFAnimation:
    SpriteWordFrame AttractFinalSceneCast_StaticPlacementF_Frame0, 0x0008
AttractFinalSceneCast_StaticPlacementF_Timing1:
    SpriteWordFrame AttractFinalSceneCast_StaticPlacementF_Frame1, 0x0006
AttractFinalSceneCast_StaticPlacementF_Timing2:
    SpriteWordFrame AttractFinalSceneCast_StaticPlacementF_Frame2, 0x0004
AttractFinalSceneCast_StaticPlacementF_Timing3:
    SpriteWordFrame AttractFinalSceneCast_StaticPlacementF_Frame3, 0x0006
AttractFinalSceneCast_StaticPlacementF_Timing4:
    SpriteWordFrame AttractFinalSceneCast_StaticPlacementF_Frame4, 0x0008
AttractFinalSceneCast_StaticPlacementF_Timing5:
    SpriteWordFrame AttractFinalSceneCast_StaticPlacementF_Frame3, 0x0006
AttractFinalSceneCast_StaticPlacementF_Timing6:
    SpriteWordFrame AttractFinalSceneCast_StaticPlacementF_Frame2, 0x0004
AttractFinalSceneCast_StaticPlacementF_Timing7:
    SpriteWordFrame AttractFinalSceneCast_StaticPlacementF_Frame1, 0x0006
AttractFinalSceneCast_StaticPlacementF_Loop:
    SpriteWordLoop AttractFinalSceneCast_StaticPlacementFAnimation
AttractFinalSceneCast_StaticPlacementF_Frame0:
    PackedSpritePiece 0x680E, 0x0400, -7, -5
    PackedSpritePiece 0x6816, 0x0500, -16, -16
    PackedSpritePiece 0xE000, 0x0500, -12, 12
AttractFinalSceneCast_StaticPlacementF_Frame1:
    PackedSpritePiece 0x6816, 0x0500, -16, -3
    PackedSpritePiece 0x6816, 0x0500, -16, -16
    PackedSpritePiece 0xE000, 0x0500, -12, 12
AttractFinalSceneCast_StaticPlacementF_Frame2:
    PackedSpritePiece 0x6814, 0x0100, -14, -3
    PackedSpritePiece 0x6810, 0x0500, -12, -24
    PackedSpritePiece 0xE010, 0x0500, -12, 12
AttractFinalSceneCast_StaticPlacementF_Frame3:
    PackedSpritePiece 0x6804, 0x0500, -10, -10
    PackedSpritePiece 0x6800, 0x0500, -12, -24
    PackedSpritePiece 0xE016, 0x0500, -16, 4
AttractFinalSceneCast_StaticPlacementF_Frame4:
    PackedSpritePiece 0x681A, 0x0400, -8, -10
    PackedSpritePiece 0x6800, 0x0500, -12, -24
    PackedSpritePiece 0xE016, 0x0500, -16, 4

PackedSpriteAnimation_SelectionArenaPacked_18:
    SpriteWordFrame PackedSpriteFrame_SelectionArenaPacked_22, 0x0008
PackedSpriteTiming_SelectionArenaPacked_32:
    SpriteWordFrame PackedSpriteFrame_SelectionArenaPacked_25, 0x0008
PackedSpriteTiming_SelectionArenaPacked_33:
    SpriteWordFrame PackedSpriteFrame_SelectionArenaPacked_24, 0x0004
PackedSpriteTiming_SelectionArenaPacked_34:
    SpriteWordFrame PackedSpriteFrame_SelectionArenaPacked_26, 0x0004
PackedSpriteTiming_SelectionArenaPacked_35:
    SpriteWordFrame PackedSpriteFrame_SelectionArenaPacked_23, 0x0008
PackedSpriteTiming_SelectionArenaPacked_36:
    SpriteWordLoop PackedSpriteAnimation_SelectionArenaPacked_18
PackedSpriteFrame_SelectionArenaPacked_22:
    PackedSpritePiece 0xE800, 0x0500, -12, -11
PackedSpriteFrame_SelectionArenaPacked_23:
    PackedSpritePiece 0xE804, 0x0500, -16, -10
PackedSpriteFrame_SelectionArenaPacked_24:
    PackedSpritePiece 0xE814, 0x0100, -14, -2
PackedSpriteFrame_SelectionArenaPacked_25:
    PackedSpritePiece 0xE816, 0x0500, -16, -3
PackedSpriteFrame_SelectionArenaPacked_26:
    PackedSpritePiece 0xE814, 0x0100, -16, -2
