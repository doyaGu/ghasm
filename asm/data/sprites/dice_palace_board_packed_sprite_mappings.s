/* Authoritative GNU as data module. */
/* MODULE OWNERSHIP */
/* @module dice_palace_board_packed_sprite_mappings $0E21E4 $0E2A8C */
/* @region structured_data dice_palace_board_packed_sprite_mappings $0E21E4 $0E2A8C */
/* END MODULE OWNERSHIP */

/*
 * Maintained packed mappings shared by Dice Palace board markers, Black Beat
 * defeat parts, command-list sprites and circular/linked combat records.
 * All 52 streams, 80 physical frames and 274 pieces are native declarations;
 * 46 exports retain their addresses and name their consumer roles. Shared
 * names cover command/Black Beat, command/linked combat and command/circular
 * formation uses; no first caller receives exclusive ownership. Numbered
 * frames belong to the first selecting named animation, not a guessed pose.
 * Twenty-four private timing roots
 * keep bounded caller, pool, mode and tile-base identity, even when a frame
 * inside the wrapper is used directly.
 *
 * A timing record contains a signed relative frame offset and duration.
 * Its zero-duration record loops or redirects the selector. Each frame
 * contains six-byte pieces: attributes/final.w, size/link.w, signed Y/X.b.
 * Bit 15 ends a frame. Eight $00FF durations are positive 255-tick rows,
 * not holds. Preserve independent duplicate poses and non-storage frame order.
 * Supplied bases and uploads are caller-owned; sharing a mapping does not
 * make this data block exclusive to the board or prove a private wrapper runs.
 */

    .section .rom.dice_palace_board_packed_sprite_mappings,"a",@progbits
    .include "../../gnu/sprite_formats.inc"

    .global DicePalaceBoard_ByeByeDepartureAnimation
    .global DicePalaceBoard_ActiveMarkerTravelAnimation
    .global DicePalaceBoard_TransitionMarkerAnimation
    .global SharedBlackBeatCommandLanding_LaunchAnimation
    .global BlackBeatStepper_DefeatedBodyFinalBounceAnimation
    .global BlackBeatStepper_DefeatedBodyIntermediateBounceAnimation
    .global BlackBeatStepper_DetachedPartLaunchAnimation
    .global BlackBeatStepper_DetachedPartPreparationAnimation
    .global BlackBeatStepper_DetachedPartLandingAnimation
    .global BlackBeatStepper_DetachedPartImpactAnimation
    .global CommandListMultiPhaseSprite_InitialAnimation
    .global CommandListMultiPhaseSprite_SecondaryLoopAnimation
    .global CommandListMultiPhaseSprite_PulseAnimation
    .global CommandListMultiPhaseSprite_TransitionAnimation
    .global SharedCommandDescendingLinkedCombat_InitialAnimation
    .global CommandListDescendingSprite_DescentAnimation
    .global SharedCommandDescendingLinkedCombat_ActiveAnimation
    .global CommandListThresholdLandingSprite_InitialAnimation
    .global CommandListThresholdLandingSprite_LandingAnimation
    .global CommandListThresholdLandingSprite_AlternateAnimation
    .global CommandListThresholdLandingSprite_CrossingAnimation
    .global CommandListLinkedPairExit_ActiveAnimation
    .global CommandListLinkedPairExit_InitialAnimation
    .global CommandListLinkedPairExit_LinkPulseAnimation
    .global CommandListLinkedPairExit_LinkClearAnimation
    .global SharedCommandCompanionDuckBattalion_LaunchFrame
    .global DuckBattalion_MainBodyAlternateFrame
    .global DuckBattalion_MainBodyOrbitAlternateFrame
    .global DuckBattalion_MainBodyFrame
    .global DuckBattalion_LinkedBodyAlternateFrame
    .global DuckBattalion_LinkedBodyFrame
    .global DuckBattalion_LinkedBodyBounceFrame
    .global DuckBattalion_LinkedBodySettledBounceFrame
    .global DuckBattalion_LinkedBodySettledFrame
    .global DuckBattalion_LinkedBodyDescentFrame
    .global DuckBattalionDetachedBody_AirborneDescentAnimation
    .global DuckBattalion_LinkedBodyDefeatTransitionFrame
    .global DuckBattalionDetachedBody_ImpactFrame
    .global DuckBattalion_LinkedBodyDefeatFrame
    .global DuckBattalionDetachedBody_FireAttackFrame
    .global DuckBattalion_EscortLeaderFrame
    .global DuckBattalion_EscortFollowerFrame
    .global DuckBattalion_FormationPairDescendingFrame
    .global DuckBattalion_FormationPairFrame
    .global RankTimedShooter_IdleAnimation
    .global RankTimedShooter_FiringAnimation

DicePalaceBoard_ByeByeDepartureAnimation:
    /* Board markers retain base $35B and the 51-tile $0F2FC2->$6B60 sheet.
     * Private one-piece wrappers in this band do not inherit a constructor. */
    SpriteWordFrame DicePalaceBoard_ByeByeDeparture_Frame0, 0x0008
DicePalaceBoard_ByeByeDeparture_Timing1:
    SpriteWordFrame DicePalaceBoard_ByeByeDeparture_Frame1, 0x00FF
DicePalaceBoard_ByeByeDeparture_Timing2:
    SpriteWordLoop DicePalaceBoard_ByeByeDepartureAnimation
DicePalaceBoard_ByeByeDeparture_Frame0:
    PackedSpritePiece 0xC000, 0x0600, -16, -8
DicePalaceBoard_ByeByeDeparture_Frame1:
    PackedSpritePiece 0xC015, 0x0600, -11, -8

PackedSpriteAnimation_DicePalaceBoardPacked_01:
    SpriteWordFrame PackedSpriteFrame_DicePalaceBoardPacked_01, 0x000E
PackedSpriteTiming_DicePalaceBoardPacked_01:
    SpriteWordFrame PackedSpriteFrame_DicePalaceBoardPacked_02, 0x000E
PackedSpriteTiming_DicePalaceBoardPacked_02:
    SpriteWordFrame PackedSpriteFrame_DicePalaceBoardPacked_04, 0x000E
PackedSpriteTiming_DicePalaceBoardPacked_03:
    SpriteWordFrame PackedSpriteFrame_DicePalaceBoardPacked_03, 0x000E
PackedSpriteTiming_DicePalaceBoardPacked_04:
    SpriteWordLoop PackedSpriteAnimation_DicePalaceBoardPacked_01
PackedSpriteFrame_DicePalaceBoardPacked_01:
    PackedSpritePiece 0xC006, 0x0A00, -16, -12
PackedSpriteFrame_DicePalaceBoardPacked_02:
    PackedSpritePiece 0xC01B, 0x0600, -12, -13
PackedSpriteFrame_DicePalaceBoardPacked_03:
    PackedSpritePiece 0xC81B, 0x0600, -12, -2
PackedSpriteFrame_DicePalaceBoardPacked_04:
    PackedSpritePiece 0xC806, 0x0A00, -16, -11

DicePalaceBoard_ActiveMarkerTravelAnimation:
    SpriteWordFrame DicePalaceBoard_ActiveMarkerTravel_Frame0, 0x000E
DicePalaceBoard_ActiveMarkerTravel_Timing1:
    SpriteWordFrame DicePalaceBoard_ActiveMarkerTravel_Frame1, 0x000E
DicePalaceBoard_ActiveMarkerTravel_Timing2:
    SpriteWordFrame DicePalaceBoard_ActiveMarkerTravel_Frame2, 0x000E
DicePalaceBoard_ActiveMarkerTravel_Timing3:
    SpriteWordFrame DicePalaceBoard_ActiveMarkerTravel_Frame1, 0x000E
DicePalaceBoard_ActiveMarkerTravel_Timing4:
    SpriteWordLoop DicePalaceBoard_ActiveMarkerTravelAnimation
DicePalaceBoard_ActiveMarkerTravel_Frame0:
    PackedSpritePiece 0xC021, 0x0900, -9, -12
DicePalaceBoard_ActiveMarkerTravel_Frame1:
    PackedSpritePiece 0xC02D, 0x0600, -11, -8
DicePalaceBoard_ActiveMarkerTravel_Frame2:
    PackedSpritePiece 0xC027, 0x0900, -9, -11

DicePalaceBoard_TransitionMarkerAnimation:
    SpriteWordFrame DicePalaceBoard_TransitionMarker_Frame0, 0x0008
DicePalaceBoard_TransitionMarker_Timing1:
    SpriteWordFrame DicePalaceBoard_TransitionMarker_Frame1, 0x0008
DicePalaceBoard_TransitionMarker_Timing2:
    SpriteWordFrame DicePalaceBoard_TransitionMarker_Frame2, 0x0008
DicePalaceBoard_TransitionMarker_Timing3:
    SpriteWordFrame DicePalaceBoard_TransitionMarker_Frame1, 0x0008
DicePalaceBoard_TransitionMarker_Timing4:
    SpriteWordLoop DicePalaceBoard_TransitionMarkerAnimation
DicePalaceBoard_TransitionMarker_Frame0:
    PackedSpritePiece 0xC021, 0x0900, -12, -12
DicePalaceBoard_TransitionMarker_Frame1:
    PackedSpritePiece 0xC02D, 0x0600, -11, -8
DicePalaceBoard_TransitionMarker_Frame2:
    PackedSpritePiece 0xC027, 0x0900, -12, -11

PackedSpriteAnimation_DicePalaceBoardPacked_02:
    SpriteWordFrame PackedSpriteFrame_DicePalaceBoardPacked_05, 0x0008
PackedSpriteTiming_DicePalaceBoardPacked_05:
    SpriteWordLoop PackedSpriteAnimation_DicePalaceBoardPacked_02
PackedSpriteFrame_DicePalaceBoardPacked_05:
    PackedSpritePiece 0xC00F, 0x0600, -16, -8

PackedSpriteAnimation_DicePalaceBoardPacked_03:
    SpriteWordFrame PackedSpriteFrame_DicePalaceBoardPacked_06, 0x0008
PackedSpriteTiming_DicePalaceBoardPacked_06:
    SpriteWordFrame PackedSpriteFrame_DicePalaceBoardPacked_07, 0x00FF
PackedSpriteTiming_DicePalaceBoardPacked_07:
    SpriteWordLoop PackedSpriteAnimation_DicePalaceBoardPacked_03
PackedSpriteFrame_DicePalaceBoardPacked_06:
    PackedSpritePiece 0xC02D, 0x0600, -11, -8
PackedSpriteFrame_DicePalaceBoardPacked_07:
    PackedSpritePiece 0xC027, 0x0900, -9, -11

PackedSpriteAnimation_DicePalaceBoardPacked_04:
    SpriteWordFrame PackedSpriteFrame_DicePalaceBoardPacked_09, 0x0008
PackedSpriteTiming_DicePalaceBoardPacked_08:
    SpriteWordFrame PackedSpriteFrame_DicePalaceBoardPacked_08, 0x00FF
PackedSpriteTiming_DicePalaceBoardPacked_09:
    SpriteWordLoop PackedSpriteAnimation_DicePalaceBoardPacked_04
PackedSpriteFrame_DicePalaceBoardPacked_08:
    PackedSpritePiece 0xC021, 0x0900, -9, -12
PackedSpriteFrame_DicePalaceBoardPacked_09:
    PackedSpritePiece 0xC02D, 0x0600, -11, -8

PackedSpriteAnimation_DicePalaceBoardPacked_05:
    SpriteWordFrame PackedSpriteFrame_DicePalaceBoardPacked_10, 0x0008
PackedSpriteTiming_DicePalaceBoardPacked_10:
    SpriteWordLoop PackedSpriteAnimation_DicePalaceBoardPacked_05
PackedSpriteFrame_DicePalaceBoardPacked_10:
    PackedSpritePiece 0xC01B, 0x0600, -12, -13

BlackBeatStepper_DefeatedBodyFinalBounceAnimation:
    /* Black Beat defeat parts: base $300 after $0F6B0C->$6000, 56 tiles.
     * E23B0/E23B8 is also a command-list landing at base $400 after the same
     * physical tile stream is loaded to $8000. Keep both caller profiles. */
    SpriteWordFrame BlackBeatStepper_DefeatedBodyFinalBounce_Frame0, 0x0010
BlackBeatStepper_DefeatedBodyFinalBounce_Timing1:
    SpriteWordFrame BlackBeatStepper_DefeatedBodyFinalBounce_Frame1, 0x0010
BlackBeatStepper_DefeatedBodyFinalBounce_Timing2:
    SpriteWordLoop BlackBeatStepper_DefeatedBodyFinalBounceAnimation
BlackBeatStepper_DefeatedBodyFinalBounce_Frame0:
    PackedSpritePiece 0x4800, 0x0500, -13, -1
    PackedSpritePiece 0x4808, 0x0E00, -12, -24
    PackedSpritePiece 0xC804, 0x0500, -14, 9
BlackBeatStepper_DefeatedBodyFinalBounce_Frame1:
    PackedSpritePiece 0x4814, 0x0500, -11, 1
    PackedSpritePiece 0x4808, 0x0E00, -12, -24
    PackedSpritePiece 0xC804, 0x0500, -13, 10

BlackBeatStepper_DefeatedBodyIntermediateBounceAnimation:
    SpriteWordFrame BlackBeatStepper_DefeatedBodyIntermediateBounce_Frame0, 0x0003
BlackBeatStepper_DefeatedBodyIntermediateBounce_Timing1:
    SpriteWordFrame BlackBeatStepper_DefeatedBodyIntermediateBounce_Frame1, 0x0003
BlackBeatStepper_DefeatedBodyIntermediateBounce_Timing2:
    SpriteWordLoop BlackBeatStepper_DefeatedBodyIntermediateBounceAnimation
BlackBeatStepper_DefeatedBodyIntermediateBounce_Frame0:
    PackedSpritePiece 0x4800, 0x0500, -13, -1
    PackedSpritePiece 0x4808, 0x0E00, -12, -24
    PackedSpritePiece 0xC804, 0x0500, -14, 9
BlackBeatStepper_DefeatedBodyIntermediateBounce_Frame1:
    PackedSpritePiece 0x4800, 0x0500, -13, -1
    PackedSpritePiece 0x4808, 0x0E00, -12, -24
    PackedSpritePiece 0xC804, 0x0500, -13, 9

BlackBeatStepper_DetachedPartLaunchAnimation:
    SpriteWordFrame BlackBeatStepper_DetachedPartLaunch_Frame0, 0x0008
BlackBeatStepper_DetachedPartLaunch_Timing1:
    SpriteWordLoop BlackBeatStepper_DetachedPartLaunchAnimation
BlackBeatStepper_DetachedPartLaunch_Frame0:
    PackedSpritePiece 0x4800, 0x0500, -13, -1
    PackedSpritePiece 0x4808, 0x0E00, -12, -24
    PackedSpritePiece 0xC818, 0x0800, -2, -1

BlackBeatStepper_DetachedPartPreparationAnimation:
    SpriteWordFrame BlackBeatStepper_DetachedPartPreparation_Frame0, 0x0008
BlackBeatStepper_DetachedPartPreparation_Timing1:
    SpriteWordFrame BlackBeatStepper_DetachedPartPreparation_Frame1, 0x0008
BlackBeatStepper_DetachedPartPreparation_Timing2:
    SpriteWordLoop BlackBeatStepper_DetachedPartPreparationAnimation
BlackBeatStepper_DetachedPartPreparation_Frame0:
    PackedSpritePiece 0x4814, 0x0500, -12, 0
    PackedSpritePiece 0x4823, 0x0500, -2, -1
    PackedSpritePiece 0xC808, 0x0E00, -12, -24
BlackBeatStepper_DetachedPartPreparation_Frame1:
    PackedSpritePiece 0x4814, 0x0500, -12, 0
    PackedSpritePiece 0x4823, 0x0500, -3, -2
    PackedSpritePiece 0xC808, 0x0E00, -12, -24

BlackBeatStepper_DetachedPartLandingAnimation:
    SpriteWordFrame BlackBeatStepper_DetachedPartLanding_Frame0, 0x0010
BlackBeatStepper_DetachedPartLanding_Timing1:
    SpriteWordFrame BlackBeatStepper_DetachedPartLanding_Frame1, 0x0003
BlackBeatStepper_DetachedPartLanding_Timing2:
    SpriteWordFrame BlackBeatStepper_DetachedPartLanding_Frame2, 0x00FF
BlackBeatStepper_DetachedPartLanding_Timing3:
    SpriteWordLoop BlackBeatStepper_DetachedPartLandingAnimation
BlackBeatStepper_DetachedPartLanding_Frame0:
    PackedSpritePiece 0x481B, 0x0500, -11, -1
    PackedSpritePiece 0x4808, 0x0E00, -12, -24
    PackedSpritePiece 0xC81F, 0x0500, -7, 6
BlackBeatStepper_DetachedPartLanding_Frame1:
    PackedSpritePiece 0x481B, 0x0500, -11, -1
    PackedSpritePiece 0x4808, 0x0E00, -12, -24
    PackedSpritePiece 0xC81F, 0x0500, -4, 6
BlackBeatStepper_DetachedPartLanding_Frame2:
    PackedSpritePiece 0x481B, 0x0500, -11, -1
    PackedSpritePiece 0x4808, 0x0E00, -12, -24
    PackedSpritePiece 0xC81F, 0x0500, -5, 6

SharedBlackBeatCommandLanding_LaunchAnimation:
    SpriteWordFrame SharedBlackBeatCommandLanding_Launch_Frame0, 0x0008
SharedBlackBeatCommandLanding_Launch_Timing1:
    SpriteWordLoop SharedBlackBeatCommandLanding_LaunchAnimation
SharedBlackBeatCommandLanding_Launch_Frame0:
    PackedSpritePiece 0x4828, 0x0F00, -20, -16
    PackedSpritePiece 0xC827, 0x0000, 4, 12

BlackBeatStepper_DetachedPartImpactAnimation:
    SpriteWordFrame BlackBeatStepper_DetachedPartImpact_Frame0, 0x0008
BlackBeatStepper_DetachedPartImpact_Timing1:
    SpriteWordLoop BlackBeatStepper_DetachedPartImpactAnimation
BlackBeatStepper_DetachedPartImpact_Frame0:
    PackedSpritePiece 0x4814, 0x0500, -11, 1
    PackedSpritePiece 0x4808, 0x0E00, -12, -24
    PackedSpritePiece 0xC804, 0x0500, -13, 10

CommandListMultiPhaseSprite_InitialAnimation:
    /* Command-list and circular/linked poses. At supplied base $300 every
     * remaining piece fits common primary/secondary tiles $300-$47E. Actual
     * mode/base changes remain caller-owned; this is not a scene assignment. */
    SpriteWordFrame CommandListMultiPhaseSprite_Initial_Frame0, 0x0008
CommandListMultiPhaseSprite_Initial_Timing1:
    SpriteWordLoop CommandListMultiPhaseSprite_InitialAnimation
CommandListMultiPhaseSprite_Initial_Frame0:
    PackedSpritePiece 0x4019, 0x0700, -23, 0
    PackedSpritePiece 0x4819, 0x0700, -23, -16
    PackedSpritePiece 0x6800, 0x0100, -32, -8
    PackedSpritePiece 0x6802, 0x0200, -24, -16
    PackedSpritePiece 0x6805, 0x0100, -24, -24
    PackedSpritePiece 0x680C, 0x0400, 0, -16
    PackedSpritePiece 0x6000, 0x0100, -32, 0
    PackedSpritePiece 0x6002, 0x0200, -24, 8
    PackedSpritePiece 0x6005, 0x0100, -24, 16
    PackedSpritePiece 0xE00C, 0x0400, 0, 0

CommandListMultiPhaseSprite_SecondaryLoopAnimation:
    SpriteWordFrame CommandListMultiPhaseSprite_SecondaryLoop_Frame0, 0x0008
CommandListMultiPhaseSprite_SecondaryLoop_Timing1:
    SpriteWordFrame CommandListMultiPhaseSprite_SecondaryLoop_Frame1, 0x0004
CommandListMultiPhaseSprite_SecondaryLoop_Timing2:
    SpriteWordFrame CommandListMultiPhaseSprite_SecondaryLoop_Frame2, 0x000A
CommandListMultiPhaseSprite_SecondaryLoop_Timing3:
    SpriteWordFrame CommandListMultiPhaseSprite_SecondaryLoop_Frame1, 0x0008
CommandListMultiPhaseSprite_SecondaryLoop_Timing4:
    SpriteWordFrame CommandListMultiPhaseSprite_SecondaryLoop_Frame2, 0x000A
CommandListMultiPhaseSprite_SecondaryLoop_Timing5:
    SpriteWordFrame CommandListMultiPhaseSprite_SecondaryLoop_Frame1, 0x0004
CommandListMultiPhaseSprite_SecondaryLoop_Timing6:
    SpriteWordFrame CommandListMultiPhaseSprite_SecondaryLoop_Frame0, 0x00FF
CommandListMultiPhaseSprite_SecondaryLoop_Timing7:
    SpriteWordLoop CommandListMultiPhaseSprite_SecondaryLoopAnimation
CommandListMultiPhaseSprite_SecondaryLoop_Frame0:
    PackedSpritePiece 0x4019, 0x0700, -23, 0
    PackedSpritePiece 0x4819, 0x0700, -23, -16
    PackedSpritePiece 0x6800, 0x0100, -32, -8
    PackedSpritePiece 0x6802, 0x0200, -24, -16
    PackedSpritePiece 0x6805, 0x0100, -24, -24
    PackedSpritePiece 0x680C, 0x0400, 0, -16
    PackedSpritePiece 0x6000, 0x0100, -32, 0
    PackedSpritePiece 0x6002, 0x0200, -24, 8
    PackedSpritePiece 0x6005, 0x0100, -24, 16
    PackedSpritePiece 0xE00C, 0x0400, 0, 0
CommandListMultiPhaseSprite_SecondaryLoop_Frame1:
    PackedSpritePiece 0x4819, 0x0700, -23, -16
    PackedSpritePiece 0x4019, 0x0700, -23, 0
    PackedSpritePiece 0x6800, 0x0100, -32, -8
    PackedSpritePiece 0x6000, 0x0100, -32, 0
    PackedSpritePiece 0x6807, 0x0200, -32, -16
    PackedSpritePiece 0x680A, 0x0100, -28, -24
    PackedSpritePiece 0x680C, 0x0400, 0, -16
    PackedSpritePiece 0x6002, 0x0200, -24, 8
    PackedSpritePiece 0x6005, 0x0100, -24, 16
    PackedSpritePiece 0xE00C, 0x0400, 0, 0
CommandListMultiPhaseSprite_SecondaryLoop_Frame2:
    PackedSpritePiece 0x4819, 0x0700, -23, -16
    PackedSpritePiece 0x4019, 0x0700, -23, 0
    PackedSpritePiece 0x680E, 0x0100, -32, -8
    PackedSpritePiece 0x6000, 0x0100, -32, 0
    PackedSpritePiece 0x6810, 0x0200, -36, -16
    PackedSpritePiece 0x6813, 0x0000, -27, -24
    PackedSpritePiece 0x6002, 0x0200, -24, 8
    PackedSpritePiece 0x6005, 0x0100, -24, 16
    PackedSpritePiece 0x680C, 0x0400, 0, -16
    PackedSpritePiece 0xE00C, 0x0400, 0, 0

CommandListMultiPhaseSprite_PulseAnimation:
    SpriteWordFrame CommandListMultiPhaseSprite_Pulse_Frame0, 0x0008
CommandListMultiPhaseSprite_Pulse_Timing1:
    SpriteWordFrame CommandListMultiPhaseSprite_Pulse_Frame1, 0x0004
CommandListMultiPhaseSprite_Pulse_Timing2:
    SpriteWordFrame CommandListMultiPhaseSprite_Pulse_Frame2, 0x000A
CommandListMultiPhaseSprite_Pulse_Timing3:
    SpriteWordFrame CommandListMultiPhaseSprite_Pulse_Frame1, 0x0008
CommandListMultiPhaseSprite_Pulse_Timing4:
    SpriteWordFrame CommandListMultiPhaseSprite_Pulse_Frame2, 0x000A
CommandListMultiPhaseSprite_Pulse_Timing5:
    SpriteWordFrame CommandListMultiPhaseSprite_Pulse_Frame1, 0x0004
CommandListMultiPhaseSprite_Pulse_Timing6:
    SpriteWordFrame CommandListMultiPhaseSprite_Pulse_Frame0, 0x00FF
CommandListMultiPhaseSprite_Pulse_Timing7:
    SpriteWordLoop CommandListMultiPhaseSprite_PulseAnimation
CommandListMultiPhaseSprite_Pulse_Frame0:
    PackedSpritePiece 0x4019, 0x0700, -23, 0
    PackedSpritePiece 0x4819, 0x0700, -23, -16
    PackedSpritePiece 0x6800, 0x0100, -32, -8
    PackedSpritePiece 0x6802, 0x0200, -24, -16
    PackedSpritePiece 0x6805, 0x0100, -24, -24
    PackedSpritePiece 0x680C, 0x0400, 0, -16
    PackedSpritePiece 0x6000, 0x0100, -32, 0
    PackedSpritePiece 0x6002, 0x0200, -24, 8
    PackedSpritePiece 0x6005, 0x0100, -24, 16
    PackedSpritePiece 0xE00C, 0x0400, 0, 0
CommandListMultiPhaseSprite_Pulse_Frame1:
    PackedSpritePiece 0x4819, 0x0700, -23, -16
    PackedSpritePiece 0x4019, 0x0700, -23, 0
    PackedSpritePiece 0x6800, 0x0100, -31, -8
    PackedSpritePiece 0x6000, 0x0100, -31, 0
    PackedSpritePiece 0x6807, 0x0200, -32, -16
    PackedSpritePiece 0x6007, 0x0200, -32, 8
    PackedSpritePiece 0x680A, 0x0100, -28, -24
    PackedSpritePiece 0x600A, 0x0100, -28, 16
    PackedSpritePiece 0x680C, 0x0400, 0, -16
    PackedSpritePiece 0xE00C, 0x0400, 0, 0
CommandListMultiPhaseSprite_Pulse_Frame2:
    PackedSpritePiece 0x4819, 0x0700, -24, -16
    PackedSpritePiece 0x4019, 0x0700, -24, 0
    PackedSpritePiece 0x680E, 0x0100, -32, -8
    PackedSpritePiece 0x600E, 0x0100, -32, 0
    PackedSpritePiece 0x6810, 0x0200, -36, -16
    PackedSpritePiece 0x6010, 0x0200, -36, 8
    PackedSpritePiece 0x6813, 0x0000, -27, -24
    PackedSpritePiece 0x6013, 0x0000, -27, 16
    PackedSpritePiece 0x680C, 0x0400, 0, -16
    PackedSpritePiece 0xE00C, 0x0400, 0, 0

CommandListMultiPhaseSprite_TransitionAnimation:
    SpriteWordFrame CommandListMultiPhaseSprite_Transition_Frame0, 0x0008
CommandListMultiPhaseSprite_Transition_Timing1:
    SpriteWordFrame CommandListMultiPhaseSprite_Transition_Frame1, 0x0005
CommandListMultiPhaseSprite_Transition_Timing2:
    SpriteWordFrame CommandListMultiPhaseSprite_Transition_Frame2, 0x0003
CommandListMultiPhaseSprite_Transition_Timing3:
    SpriteWordFrame CommandListMultiPhaseSprite_Transition_Frame3, 0x001B
CommandListMultiPhaseSprite_Transition_Timing4:
    SpriteWordFrame CommandListMultiPhaseSprite_Transition_Frame0, 0x00FF
CommandListMultiPhaseSprite_Transition_Timing5:
    SpriteWordLoop CommandListMultiPhaseSprite_TransitionAnimation
CommandListMultiPhaseSprite_Transition_Frame0:
    PackedSpritePiece 0x4019, 0x0700, -23, 0
    PackedSpritePiece 0x4819, 0x0700, -23, -16
    PackedSpritePiece 0x6800, 0x0100, -32, -8
    PackedSpritePiece 0x6802, 0x0200, -24, -16
    PackedSpritePiece 0x6805, 0x0100, -24, -24
    PackedSpritePiece 0x680C, 0x0400, 0, -16
    PackedSpritePiece 0x6000, 0x0100, -32, 0
    PackedSpritePiece 0x6002, 0x0200, -24, 8
    PackedSpritePiece 0x6005, 0x0100, -24, 16
    PackedSpritePiece 0xE00C, 0x0400, 0, 0
CommandListMultiPhaseSprite_Transition_Frame1:
    PackedSpritePiece 0x4819, 0x0700, -23, -16
    PackedSpritePiece 0x4019, 0x0700, -23, 0
    PackedSpritePiece 0x6800, 0x0100, -32, -8
    PackedSpritePiece 0x6000, 0x0100, -32, 0
    PackedSpritePiece 0x6807, 0x0200, -32, -16
    PackedSpritePiece 0x680A, 0x0100, -28, -24
    PackedSpritePiece 0x680C, 0x0400, 0, -16
    PackedSpritePiece 0x6002, 0x0200, -24, 8
    PackedSpritePiece 0x6005, 0x0100, -24, 16
    PackedSpritePiece 0xE00C, 0x0400, 0, 0
CommandListMultiPhaseSprite_Transition_Frame2:
    PackedSpritePiece 0x4819, 0x0700, -23, -16
    PackedSpritePiece 0x4019, 0x0700, -23, 0
    PackedSpritePiece 0x680E, 0x0100, -32, -8
    PackedSpritePiece 0x6000, 0x0100, -32, 0
    PackedSpritePiece 0x6810, 0x0200, -36, -16
    PackedSpritePiece 0x6813, 0x0000, -27, -24
    PackedSpritePiece 0x6002, 0x0200, -24, 8
    PackedSpritePiece 0x6005, 0x0100, -24, 16
    PackedSpritePiece 0x680C, 0x0400, 0, -16
    PackedSpritePiece 0xE00C, 0x0400, 0, 0
CommandListMultiPhaseSprite_Transition_Frame3:
    PackedSpritePiece 0x4819, 0x0700, -23, -16
    PackedSpritePiece 0x4019, 0x0700, -23, 0
    PackedSpritePiece 0x6800, 0x0100, -32, -8
    PackedSpritePiece 0x6000, 0x0100, -32, 0
    PackedSpritePiece 0x6814, 0x0500, -24, -24
    PackedSpritePiece 0x6818, 0x0000, -24, -32
    PackedSpritePiece 0x6002, 0x0200, -24, 8
    PackedSpritePiece 0x6005, 0x0100, -24, 16
    PackedSpritePiece 0x680C, 0x0400, 0, -16
    PackedSpritePiece 0xE00C, 0x0400, 0, 0

SharedCommandDescendingLinkedCombat_InitialAnimation:
    SpriteWordFrame SharedCommandDescendingLinkedCombat_Initial_Frame0, 0x0008
SharedCommandDescendingLinkedCombat_Initial_Timing1:
    SpriteWordLoop SharedCommandDescendingLinkedCombat_InitialAnimation
SharedCommandDescendingLinkedCombat_Initial_Frame0:
    PackedSpritePiece 0x6832, 0x0B00, -16, -8
    PackedSpritePiece 0xE82E, 0x0500, -24, -8

CommandListDescendingSprite_DescentAnimation:
    SpriteWordFrame CommandListDescendingSprite_Descent_Frame0, 0x0008
CommandListDescendingSprite_Descent_Timing1:
    SpriteWordLoop CommandListDescendingSprite_DescentAnimation
CommandListDescendingSprite_Descent_Frame0:
    PackedSpritePiece 0x6832, 0x0B00, -16, -8
    PackedSpritePiece 0xE82A, 0x0500, -24, -8

SharedCommandDescendingLinkedCombat_ActiveAnimation:
    SpriteWordFrame SharedCommandDescendingLinkedCombat_Active_Frame0, 0x0008
SharedCommandDescendingLinkedCombat_Active_Timing1:
    SpriteWordLoop SharedCommandDescendingLinkedCombat_ActiveAnimation
SharedCommandDescendingLinkedCombat_Active_Frame0:
    PackedSpritePiece 0x6832, 0x0B00, -16, -8
    PackedSpritePiece 0xE83E, 0x0500, -24, -8

CommandListThresholdLandingSprite_InitialAnimation:
    SpriteWordFrame CommandListThresholdLandingSprite_Initial_Frame0, 0x0008
CommandListThresholdLandingSprite_Initial_Timing1:
    SpriteWordLoop CommandListThresholdLandingSprite_InitialAnimation
CommandListThresholdLandingSprite_Initial_Frame0:
    PackedSpritePiece 0x484A, 0x0B00, -16, -9
    PackedSpritePiece 0xC842, 0x0500, -24, -3

CommandListThresholdLandingSprite_LandingAnimation:
    SpriteWordFrame CommandListThresholdLandingSprite_Landing_Frame0, 0x000B
CommandListThresholdLandingSprite_Landing_Timing1:
    SpriteWordFrame CommandListThresholdLandingSprite_Landing_Frame1, 0x000B
CommandListThresholdLandingSprite_Landing_Timing2:
    SpriteWordLoop CommandListThresholdLandingSprite_LandingAnimation
CommandListThresholdLandingSprite_Landing_Frame0:
    PackedSpritePiece 0x484A, 0x0B00, -16, -9
    PackedSpritePiece 0xC842, 0x0500, -24, -3
CommandListThresholdLandingSprite_Landing_Frame1:
    PackedSpritePiece 0x484A, 0x0B00, -16, -9
    PackedSpritePiece 0xC842, 0x0500, -23, -2

CommandListThresholdLandingSprite_AlternateAnimation:
    SpriteWordFrame CommandListThresholdLandingSprite_Alternate_Frame0, 0x0008
CommandListThresholdLandingSprite_Alternate_Timing1:
    SpriteWordLoop CommandListThresholdLandingSprite_AlternateAnimation
CommandListThresholdLandingSprite_Alternate_Frame0:
    PackedSpritePiece 0x484A, 0x0B00, -16, -9
    PackedSpritePiece 0xC846, 0x0500, -24, 0

CommandListThresholdLandingSprite_CrossingAnimation:
    SpriteWordFrame CommandListThresholdLandingSprite_Crossing_Frame0, 0x0009
CommandListThresholdLandingSprite_Crossing_Timing1:
    SpriteWordFrame CommandListThresholdLandingSprite_Crossing_Frame1, 0x0009
CommandListThresholdLandingSprite_Crossing_Timing2:
    SpriteWordLoop CommandListThresholdLandingSprite_CrossingAnimation
CommandListThresholdLandingSprite_Crossing_Frame0:
    PackedSpritePiece 0x484A, 0x0B00, -16, -9
    PackedSpritePiece 0xC846, 0x0500, -24, 0
CommandListThresholdLandingSprite_Crossing_Frame1:
    PackedSpritePiece 0x484A, 0x0B00, -16, -9
    PackedSpritePiece 0xC846, 0x0500, -23, 1

CommandListLinkedPairExit_ActiveAnimation:
    SpriteWordFrame CommandListLinkedPairExit_Active_Frame0, 0x0008
CommandListLinkedPairExit_Active_Timing1:
    SpriteWordLoop CommandListLinkedPairExit_ActiveAnimation
CommandListLinkedPairExit_Active_Frame0:
    PackedSpritePiece 0x4856, 0x0900, -27, -13
    PackedSpritePiece 0x4868, 0x0900, -11, -5
    PackedSpritePiece 0xC86E, 0x0500, 5, -5

PackedSpriteAnimation_DicePalaceBoardPacked_06:
    SpriteWordFrame PackedSpriteFrame_DicePalaceBoardPacked_11, 0x0008
PackedSpriteTiming_DicePalaceBoardPacked_11:
    SpriteWordLoop PackedSpriteAnimation_DicePalaceBoardPacked_06
PackedSpriteFrame_DicePalaceBoardPacked_11:
    PackedSpritePiece 0x4856, 0x0900, -27, -13
    PackedSpritePiece 0xC868, 0x0900, -11, -5

CommandListLinkedPairExit_InitialAnimation:
    SpriteWordFrame CommandListLinkedPairExit_Initial_Frame0, 0x0005
CommandListLinkedPairExit_Initial_Timing1:
    SpriteWordFrame CommandListLinkedPairExit_Initial_Frame1, 0x0005
CommandListLinkedPairExit_Initial_Timing2:
    SpriteWordLoop CommandListLinkedPairExit_InitialAnimation
CommandListLinkedPairExit_Initial_Frame0:
    PackedSpritePiece 0x4862, 0x0900, -27, -13
    PackedSpritePiece 0x4872, 0x0500, -11, -5
    PackedSpritePiece 0xC876, 0x0000, -13, -10
CommandListLinkedPairExit_Initial_Frame1:
    PackedSpritePiece 0x4872, 0x0500, -11, -5
    PackedSpritePiece 0x4862, 0x0900, -26, -13
    PackedSpritePiece 0xC876, 0x0000, -13, -10

CommandListLinkedPairExit_LinkPulseAnimation:
    SpriteWordFrame CommandListLinkedPairExit_LinkPulse_Frame0, 0x0008
CommandListLinkedPairExit_LinkPulse_Timing1:
    SpriteWordLoop CommandListLinkedPairExit_LinkPulseAnimation
CommandListLinkedPairExit_LinkPulse_Frame0:
    PackedSpritePiece 0x485C, 0x0900, -27, -9
    PackedSpritePiece 0xC868, 0x0900, -11, -5

CommandListLinkedPairExit_LinkClearAnimation:
    SpriteWordFrame CommandListLinkedPairExit_LinkClear_Frame0, 0x0015
CommandListLinkedPairExit_LinkClear_Timing1:
    SpriteWordFrame CommandListLinkedPairExit_LinkClear_Frame1, 0x0015
CommandListLinkedPairExit_LinkClear_Timing2:
    SpriteWordLoop CommandListLinkedPairExit_LinkClearAnimation
CommandListLinkedPairExit_LinkClear_Frame0:
    PackedSpritePiece 0x4856, 0x0900, -27, -13
    PackedSpritePiece 0xC868, 0x0900, -11, -5
CommandListLinkedPairExit_LinkClear_Frame1:
    PackedSpritePiece 0x4856, 0x0900, -26, -13
    PackedSpritePiece 0xC872, 0x0500, -10, -5

PackedSpriteAnimation_DicePalaceBoardPacked_07:
    SpriteWordFrame DuckBattalion_MainBodyAlternateFrame, 0x0008
PackedSpriteTiming_DicePalaceBoardPacked_12:
    SpriteWordLoop PackedSpriteAnimation_DicePalaceBoardPacked_07
DuckBattalion_MainBodyAlternateFrame:
    PackedSpritePiece 0xC877, 0x0A00, -24, -8

PackedSpriteAnimation_DicePalaceBoardPacked_08:
    SpriteWordFrame DuckBattalion_MainBodyOrbitAlternateFrame, 0x0008
PackedSpriteTiming_DicePalaceBoardPacked_13:
    SpriteWordLoop PackedSpriteAnimation_DicePalaceBoardPacked_08
DuckBattalion_MainBodyOrbitAlternateFrame:
    PackedSpritePiece 0xC880, 0x0A00, -24, -8

PackedSpriteAnimation_DicePalaceBoardPacked_09:
    SpriteWordFrame DuckBattalion_MainBodyFrame, 0x0008
PackedSpriteTiming_DicePalaceBoardPacked_14:
    SpriteWordLoop PackedSpriteAnimation_DicePalaceBoardPacked_09
DuckBattalion_MainBodyFrame:
    PackedSpritePiece 0xC889, 0x0A00, -24, -8

PackedSpriteAnimation_DicePalaceBoardPacked_10:
    SpriteWordFrame SharedCommandCompanionDuckBattalion_LaunchFrame, 0x0008
PackedSpriteTiming_DicePalaceBoardPacked_15:
    SpriteWordLoop PackedSpriteAnimation_DicePalaceBoardPacked_10
SharedCommandCompanionDuckBattalion_LaunchFrame:
    PackedSpritePiece 0x4889, 0x0A00, -24, -8
    PackedSpritePiece 0xC892, 0x0D00, 0, -8

PackedSpriteAnimation_DicePalaceBoardPacked_11:
    SpriteWordFrame DuckBattalion_LinkedBodyAlternateFrame, 0x0008
PackedSpriteTiming_DicePalaceBoardPacked_16:
    SpriteWordLoop PackedSpriteAnimation_DicePalaceBoardPacked_11
DuckBattalion_LinkedBodyAlternateFrame:
    PackedSpritePiece 0x489A, 0x0B00, -24, -8
    PackedSpritePiece 0xC8A6, 0x0900, -29, -7

PackedSpriteAnimation_DicePalaceBoardPacked_12:
    SpriteWordFrame DuckBattalion_LinkedBodyFrame, 0x0008
PackedSpriteTiming_DicePalaceBoardPacked_17:
    SpriteWordLoop PackedSpriteAnimation_DicePalaceBoardPacked_12
DuckBattalion_LinkedBodyFrame:
    PackedSpritePiece 0x48CA, 0x0B00, -31, -14
    PackedSpritePiece 0x48D6, 0x0600, -14, 6
    PackedSpritePiece 0xC8DC, 0x0500, 1, -14

PackedSpriteAnimation_DicePalaceBoardPacked_13:
    SpriteWordFrame DuckBattalion_LinkedBodyBounceFrame, 0x0008
PackedSpriteTiming_DicePalaceBoardPacked_18:
    SpriteWordLoop PackedSpriteAnimation_DicePalaceBoardPacked_13
DuckBattalion_LinkedBodyBounceFrame:
    PackedSpritePiece 0x48AC, 0x0D00, -21, -11
    PackedSpritePiece 0x48B4, 0x0000, -10, 10
    PackedSpritePiece 0x48A6, 0x0900, -31, -5
    PackedSpritePiece 0xC8B5, 0x0A00, -8, -13

PackedSpriteAnimation_DicePalaceBoardPacked_14:
    SpriteWordFrame DuckBattalion_LinkedBodySettledBounceFrame, 0x0008
PackedSpriteTiming_DicePalaceBoardPacked_19:
    SpriteWordLoop PackedSpriteAnimation_DicePalaceBoardPacked_14
DuckBattalion_LinkedBodySettledBounceFrame:
    PackedSpritePiece 0x48AC, 0x0D00, -12, -11
    PackedSpritePiece 0x48B4, 0x0000, -1, 10
    PackedSpritePiece 0x48A6, 0x0900, -22, -5
    PackedSpritePiece 0xC8C4, 0x0900, 0, -10

PackedSpriteAnimation_DicePalaceBoardPacked_15:
    SpriteWordFrame DuckBattalion_LinkedBodySettledFrame, 0x0008
PackedSpriteTiming_DicePalaceBoardPacked_20:
    SpriteWordLoop PackedSpriteAnimation_DicePalaceBoardPacked_15
DuckBattalion_LinkedBodySettledFrame:
    PackedSpritePiece 0x48BE, 0x0900, -14, -4
    PackedSpritePiece 0x48A6, 0x0900, -23, -5
    PackedSpritePiece 0x48C4, 0x0900, 0, -10
    PackedSpritePiece 0xC95F, 0x0D00, -18, 7

PackedSpriteAnimation_DicePalaceBoardPacked_16:
    SpriteWordFrame DuckBattalion_LinkedBodyDescentFrame, 0x0008
PackedSpriteTiming_DicePalaceBoardPacked_21:
    SpriteWordLoop PackedSpriteAnimation_DicePalaceBoardPacked_16
DuckBattalion_LinkedBodyDescentFrame:
    PackedSpritePiece 0x48BE, 0x0900, -23, -4
    PackedSpritePiece 0x48A6, 0x0900, -32, -5
    PackedSpritePiece 0x48B5, 0x0A00, -8, -13
    PackedSpritePiece 0xC95F, 0x0D00, -27, 7

DuckBattalionDetachedBody_AirborneDescentAnimation:
    SpriteWordFrame DuckBattalion_LinkedBodyDefeatTransitionFrame, 0x0010
DuckBattalionDetachedBody_AirborneDescent_Timing1:
    SpriteWordFrame DuckBattalionDetachedBody_AirborneDescent_Frame1, 0x0005
DuckBattalionDetachedBody_AirborneDescent_Timing2:
    SpriteWordFrame DuckBattalionDetachedBody_AirborneDescent_Frame2, 0x00FF
DuckBattalionDetachedBody_AirborneDescent_Timing3:
    SpriteWordLoop DuckBattalionDetachedBody_AirborneDescentAnimation
DuckBattalion_LinkedBodyDefeatTransitionFrame:
    PackedSpritePiece 0x48E0, 0x0E00, -28, -12
    PackedSpritePiece 0x48EC, 0x0400, -4, -4
    PackedSpritePiece 0x48EE, 0x0D00, -1, -14
    PackedSpritePiece 0x48F6, 0x0000, 15, 10
    PackedSpritePiece 0x48F7, 0x0000, 11, -22
    PackedSpritePiece 0x415F, 0x0D00, -37, -17
    PackedSpritePiece 0xC167, 0x0100, -37, 15
DuckBattalionDetachedBody_AirborneDescent_Frame1:
    PackedSpritePiece 0x48EE, 0x0D00, -1, -14
    PackedSpritePiece 0x48F6, 0x0000, 15, 10
    PackedSpritePiece 0x48F7, 0x0000, 11, -22
    PackedSpritePiece 0x48F8, 0x0E00, -23, -2
    PackedSpritePiece 0x4904, 0x0100, -34, 3
    PackedSpritePiece 0xD169, 0x0F00, -48, 0
DuckBattalionDetachedBody_AirborneDescent_Frame2:
    PackedSpritePiece 0x48EE, 0x0D00, -1, -14
    PackedSpritePiece 0x48F6, 0x0000, 15, 10
    PackedSpritePiece 0x48F7, 0x0000, 11, -22
    PackedSpritePiece 0x4906, 0x0E00, -21, -2
    PackedSpritePiece 0x4912, 0x0000, 3, 22
    PackedSpritePiece 0x4913, 0x0700, -19, 28
    PackedSpritePiece 0xC91B, 0x0400, 13, 28

PackedSpriteAnimation_DicePalaceBoardPacked_17:
    SpriteWordFrame DuckBattalionDetachedBody_ImpactFrame, 0x0008
PackedSpriteTiming_DicePalaceBoardPacked_22:
    SpriteWordLoop PackedSpriteAnimation_DicePalaceBoardPacked_17
DuckBattalionDetachedBody_ImpactFrame:
    PackedSpritePiece 0x48CA, 0x0B00, -32, -17
    PackedSpritePiece 0x48DC, 0x0500, 0, -17
    PackedSpritePiece 0x48D6, 0x0600, -15, 3
    PackedSpritePiece 0x495F, 0x0D00, -35, 4
    PackedSpritePiece 0xC967, 0x0100, -35, -4

PackedSpriteAnimation_DicePalaceBoardPacked_18:
    SpriteWordFrame DuckBattalion_LinkedBodyDefeatFrame, 0x0008
PackedSpriteTiming_DicePalaceBoardPacked_23:
    SpriteWordLoop PackedSpriteAnimation_DicePalaceBoardPacked_18
DuckBattalion_LinkedBodyDefeatFrame:
    PackedSpritePiece 0x48C4, 0x0900, 0, -10
    PackedSpritePiece 0x48BE, 0x0900, -14, -4
    PackedSpritePiece 0x48A6, 0x0900, -23, -5
    PackedSpritePiece 0xC969, 0x0F00, -26, 4

PackedSpriteAnimation_DicePalaceBoardPacked_19:
    SpriteWordFrame DuckBattalionDetachedBody_FireAttackFrame, 0x0008
PackedSpriteTiming_DicePalaceBoardPacked_24:
    SpriteWordLoop PackedSpriteAnimation_DicePalaceBoardPacked_19
DuckBattalionDetachedBody_FireAttackFrame:
    PackedSpritePiece 0x48BE, 0x0900, -15, -5
    PackedSpritePiece 0x48A6, 0x0900, -24, -6
    PackedSpritePiece 0x48B5, 0x0A00, 0, -14
    PackedSpritePiece 0xC969, 0x0F00, -25, 4

PackedSpriteAnimation_DicePalaceBoardPacked_20:
    SpriteWordFrame DuckBattalion_EscortLeaderFrame, 0x0008
PackedSpriteTiming_DicePalaceBoardPacked_25:
    SpriteWordLoop PackedSpriteAnimation_DicePalaceBoardPacked_20
DuckBattalion_EscortLeaderFrame:
    PackedSpritePiece 0x491D, 0x0F00, -24, 0
    PackedSpritePiece 0x492D, 0x0F00, -24, -32
    PackedSpritePiece 0x493D, 0x0D00, 8, 0
    PackedSpritePiece 0xC945, 0x0D00, 8, -32

PackedSpriteAnimation_DicePalaceBoardPacked_21:
    SpriteWordFrame DuckBattalion_EscortFollowerFrame, 0x0008
PackedSpriteTiming_DicePalaceBoardPacked_26:
    SpriteWordLoop PackedSpriteAnimation_DicePalaceBoardPacked_21
DuckBattalion_EscortFollowerFrame:
    PackedSpritePiece 0xC94E, 0x0E00, -2, -16

PackedSpriteAnimation_DicePalaceBoardPacked_22:
    SpriteWordFrame PackedSpriteFrame_DicePalaceBoardPacked_12, 0x0008
PackedSpriteTiming_DicePalaceBoardPacked_27:
    SpriteWordLoop PackedSpriteAnimation_DicePalaceBoardPacked_22
PackedSpriteFrame_DicePalaceBoardPacked_12:
    PackedSpritePiece 0x495A, 0x0800, 18, 4
    PackedSpritePiece 0x494E, 0x0E00, -2, -16
    PackedSpritePiece 0xC95D, 0x0400, 18, -20

PackedSpriteAnimation_DicePalaceBoardPacked_23:
    SpriteWordFrame DuckBattalion_FormationPairDescendingFrame, 0x0008
PackedSpriteTiming_DicePalaceBoardPacked_28:
    SpriteWordLoop PackedSpriteAnimation_DicePalaceBoardPacked_23
DuckBattalion_FormationPairDescendingFrame:
    PackedSpritePiece 0x495F, 0x0D00, -9, -6
    PackedSpritePiece 0xC967, 0x0100, -9, -14

PackedSpriteAnimation_DicePalaceBoardPacked_24:
    SpriteWordFrame DuckBattalion_FormationPairFrame, 0x0008
PackedSpriteTiming_DicePalaceBoardPacked_29:
    SpriteWordLoop PackedSpriteAnimation_DicePalaceBoardPacked_24
DuckBattalion_FormationPairFrame:
    PackedSpritePiece 0xC969, 0x0F00, -11, -9

RankTimedShooter_IdleAnimation:
    SpriteWordFrame RankTimedShooter_Idle_Frame0, 0x0008
RankTimedShooter_Idle_Timing1:
    SpriteWordLoop RankTimedShooter_IdleAnimation
RankTimedShooter_Idle_Frame0:
    PackedSpritePiece 0x4821, 0x0100, -12, 4
    PackedSpritePiece 0x4823, 0x0500, -12, -12
    PackedSpritePiece 0xE827, 0x0800, 2, -12

RankTimedShooter_FiringAnimation:
    SpriteWordFrame RankTimedShooter_Firing_Frame0, 0x0008
RankTimedShooter_Firing_Timing1:
    SpriteWordLoop RankTimedShooter_FiringAnimation
RankTimedShooter_Firing_Frame0:
    PackedSpritePiece 0x6827, 0x0800, 2, -12
    PackedSpritePiece 0x4821, 0x0100, -12, 4
    PackedSpritePiece 0xC823, 0x0500, -11, -12
