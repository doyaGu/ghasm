/* Authoritative GNU as data module. */
/* MODULE OWNERSHIP */
/* @module ending_and_arena_transition_packed_sprite_mappings $0E5E6C $0E6216 */
/* @region structured_data ending_and_arena_transition_packed_sprite_mappings $0E5E6C $0E6216 */
/* END MODULE OWNERSHIP */

/*
 * Shared word-timed packed mappings for the ending central flyer/formation
 * leader, opening-story static pose, command-scene endpoint and post-defeat
 * transition. Caller modes, timers and tile bases remain separate contracts.
 * Native declarations describe all 17 streams, 30 frames and 119 pieces.
 * Fourteen public roots name their consuming phases; three private wrappers
 * retain unproven caller/pool/mode/base identity.
 *
 * Timing records hold signed row-relative frame offsets and tick durations.
 * Zero duration redirects the cursor. RevealPoseHold has one $FFFF hold;
 * LoweringSettle introduces three poses once, then repeats its final pose for
 * positive 255-tick periods. All other loops return to their stream root.
 * Packed pieces hold relative attributes/final.w, size/link.w, signed Y/X.b.
 * Bit 15 ends the frame. Keep non-storage pose order and separate equal frames.
 */

    .section .rom.ending_and_arena_transition_packed_sprite_mappings,"a",@progbits
    .include "../../gnu/sprite_formats.inc"

    .global EndingCentralFlyer_ResumedFlightAnimation
    .global EndingCentralFlyer_InitialFlightAnimation
    .global EndingCentralFlyer_RevealPoseHoldAnimation
    .global PostDefeatTransition_DisplayIdleAnimation
    .global PostDefeatLinkedBody_LoweringSettleAnimation
    .global PostDefeatTransition_DisplayFinalAnimation
    .global SharedStoryCommandPostDefeat_StaticPoseAnimation
    .global SharedCommandPostDefeat_LandingPreLaunchAnimation
    .global PostDefeatTransition_LaunchAnimation
    .global CommandListMultiPhaseSprite_DescendingImpactAnimation
    .global PostDefeatTransition_FallingAnimation
    .global PostDefeatTransition_GroundedPoseAnimation
    .global EndingFormationLeader_FlightAnimation
    .global CommandListMultiPhaseSprite_ImpactExpansionAnimation

EndingCentralFlyer_ResumedFlightAnimation:
    /* Ending loader: 24 tiles at VRAM $3000, base $180; flight clears X flip. */
    SpriteWordFrame EndingCentralFlyer_ResumedFlight_Frame0, 0x0008
EndingCentralFlyer_ResumedFlight_Timing1:
    SpriteWordLoop EndingCentralFlyer_ResumedFlightAnimation
EndingCentralFlyer_ResumedFlight_Frame0:
    PackedSpritePiece 0x4000, 0x0900, -13, -16
    PackedSpritePiece 0xC00E, 0x0500, 0, -9

EndingCentralFlyer_InitialFlightAnimation:
    SpriteWordFrame EndingCentralFlyer_InitialFlight_Frame0, 0x0008
EndingCentralFlyer_InitialFlight_Timing1:
    SpriteWordLoop EndingCentralFlyer_InitialFlightAnimation
EndingCentralFlyer_InitialFlight_Frame0:
    PackedSpritePiece 0x4800, 0x0900, -12, -5
    PackedSpritePiece 0xC812, 0x0900, 0, -13

EndingCentralFlyer_RevealPoseHoldAnimation:
    /* Dialogue gates install the same pose stream, reset its word timer and
     * set X flip. The final selection holds until the caller changes it. */
    SpriteWordFrame EndingCentralFlyer_RevealPoseHold_Frame0, 0x0008
EndingCentralFlyer_RevealPoseHold_Timing1:
    SpriteWordFrame EndingCentralFlyer_RevealPoseHold_Frame3, 0x0003
EndingCentralFlyer_RevealPoseHold_Timing2:
    SpriteWordFrame EndingCentralFlyer_RevealPoseHold_Frame1, 0x0004
EndingCentralFlyer_RevealPoseHold_Timing3:
    SpriteWordHold EndingCentralFlyer_RevealPoseHold_Frame2
EndingCentralFlyer_RevealPoseHold_Timing4:
    SpriteWordLoop EndingCentralFlyer_RevealPoseHoldAnimation
EndingCentralFlyer_RevealPoseHold_Frame0:
    PackedSpritePiece 0x4800, 0x0900, -12, -5
    PackedSpritePiece 0xC812, 0x0900, 0, -13
EndingCentralFlyer_RevealPoseHold_Frame1:
    PackedSpritePiece 0x4000, 0x0900, -14, -10
    PackedSpritePiece 0xC80E, 0x0500, 0, -6
EndingCentralFlyer_RevealPoseHold_Frame2:
    PackedSpritePiece 0x4006, 0x0400, -10, -25
    PackedSpritePiece 0x4008, 0x0900, -14, -9
    PackedSpritePiece 0xC00E, 0x0500, 0, -9
EndingCentralFlyer_RevealPoseHold_Frame3:
    PackedSpritePiece 0x4800, 0x0900, -13, -7
    PackedSpritePiece 0xC80E, 0x0500, 0, -6

PostDefeatTransition_DisplayIdleAnimation:
    /* Display and lowering poses use 22 secondary tiles at VRAM $9000,
     * base $480. DisplayFinal has the same cadence but separate frame storage. */
    SpriteWordFrame PostDefeatTransition_DisplayIdle_Frame0, 0x00D0
PostDefeatTransition_DisplayIdle_Timing1:
    SpriteWordFrame PostDefeatTransition_DisplayIdle_Frame1, 0x0003
PostDefeatTransition_DisplayIdle_Timing2:
    SpriteWordFrame PostDefeatTransition_DisplayIdle_Frame0, 0x00C0
PostDefeatTransition_DisplayIdle_Timing3:
    SpriteWordFrame PostDefeatTransition_DisplayIdle_Frame1, 0x0003
PostDefeatTransition_DisplayIdle_Timing4:
    SpriteWordFrame PostDefeatTransition_DisplayIdle_Frame0, 0x0008
PostDefeatTransition_DisplayIdle_Timing5:
    SpriteWordFrame PostDefeatTransition_DisplayIdle_Frame1, 0x0003
PostDefeatTransition_DisplayIdle_Timing6:
    SpriteWordLoop PostDefeatTransition_DisplayIdleAnimation
PostDefeatTransition_DisplayIdle_Frame0:
    PackedSpritePiece 0x6806, 0x0900, -32, -9
    PackedSpritePiece 0x680E, 0x0500, -16, -8
    PackedSpritePiece 0xE80D, 0x0000, -8, -16
PostDefeatTransition_DisplayIdle_Frame1:
    PackedSpritePiece 0x6800, 0x0900, -32, -9
    PackedSpritePiece 0x680E, 0x0500, -16, -8
    PackedSpritePiece 0xE80D, 0x0000, -8, -16

PostDefeatLinkedBody_LoweringSettleAnimation:
    /* The linked body installs this on its paired display record, not itself.
     * Row 3 is positive $00FF, not a negative hold; the loop returns here. */
    SpriteWordFrame PostDefeatLinkedBody_LoweringSettle_Frame3, 0x0030
PostDefeatLinkedBody_LoweringSettle_Timing1:
    SpriteWordFrame PostDefeatLinkedBody_LoweringSettle_Frame2, 0x0008
PostDefeatLinkedBody_LoweringSettle_Timing2:
    SpriteWordFrame PostDefeatLinkedBody_LoweringSettle_Frame1, 0x0003
PostDefeatLinkedBody_LoweringSettle_Timing3:
    SpriteWordFrame PostDefeatLinkedBody_LoweringSettle_Frame0, 0x00FF
PostDefeatLinkedBody_LoweringSettle_Timing4:
    SpriteWordLoop PostDefeatLinkedBody_LoweringSettle_Timing3
PostDefeatLinkedBody_LoweringSettle_Frame0:
    PackedSpritePiece 0x6812, 0x0500, -16, -8
    PackedSpritePiece 0x6806, 0x0900, -31, -9
    PackedSpritePiece 0x680D, 0x0000, -8, -16
    PackedSpritePiece 0xE80C, 0x0000, -8, 8
PostDefeatLinkedBody_LoweringSettle_Frame1:
    PackedSpritePiece 0x6812, 0x0500, -16, -8
    PackedSpritePiece 0x680D, 0x0000, -8, -16
    PackedSpritePiece 0x680C, 0x0000, -8, 8
    PackedSpritePiece 0xE800, 0x0900, -31, -9
PostDefeatLinkedBody_LoweringSettle_Frame2:
    PackedSpritePiece 0x6812, 0x0500, -16, -8
    PackedSpritePiece 0x680D, 0x0000, -8, -16
    PackedSpritePiece 0x680C, 0x0000, -8, 8
    PackedSpritePiece 0xE006, 0x0900, -31, -8
PostDefeatLinkedBody_LoweringSettle_Frame3:
    PackedSpritePiece 0x680E, 0x0500, -16, -8
    PackedSpritePiece 0x680D, 0x0000, -8, -16
    PackedSpritePiece 0xE006, 0x0900, -32, -9

PostDefeatTransition_DisplayFinalAnimation:
    SpriteWordFrame PostDefeatTransition_DisplayFinal_Frame0, 0x00D0
PostDefeatTransition_DisplayFinal_Timing1:
    SpriteWordFrame PostDefeatTransition_DisplayFinal_Frame1, 0x0003
PostDefeatTransition_DisplayFinal_Timing2:
    SpriteWordFrame PostDefeatTransition_DisplayFinal_Frame0, 0x00C0
PostDefeatTransition_DisplayFinal_Timing3:
    SpriteWordFrame PostDefeatTransition_DisplayFinal_Frame1, 0x0003
PostDefeatTransition_DisplayFinal_Timing4:
    SpriteWordFrame PostDefeatTransition_DisplayFinal_Frame0, 0x0008
PostDefeatTransition_DisplayFinal_Timing5:
    SpriteWordFrame PostDefeatTransition_DisplayFinal_Frame1, 0x0003
PostDefeatTransition_DisplayFinal_Timing6:
    SpriteWordLoop PostDefeatTransition_DisplayFinalAnimation
PostDefeatTransition_DisplayFinal_Frame0:
    PackedSpritePiece 0x6812, 0x0500, -16, -8
    PackedSpritePiece 0x6806, 0x0900, -31, -9
    PackedSpritePiece 0x680D, 0x0000, -8, -16
    PackedSpritePiece 0xE80C, 0x0000, -8, 8
PostDefeatTransition_DisplayFinal_Frame1:
    PackedSpritePiece 0x6812, 0x0500, -16, -8
    PackedSpritePiece 0x680D, 0x0000, -8, -16
    PackedSpritePiece 0x680C, 0x0000, -8, 8
    PackedSpritePiece 0xE800, 0x0900, -31, -9

SharedStoryCommandPostDefeat_StaticPoseAnimation:
    /* One pose, three uses: opening forest at base $480, command scene at
     * $350, post-defeat entry at $300. Each uploads the same 200-tile sheet. */
    SpriteWordFrame SharedStoryCommandPostDefeat_StaticPose_Frame0, 0x0008
SharedStoryCommandPostDefeat_StaticPose_Timing1:
    SpriteWordLoop SharedStoryCommandPostDefeat_StaticPoseAnimation
SharedStoryCommandPostDefeat_StaticPose_Frame0:
    PackedSpritePiece 0x6800, 0x0400, -31, -6
    PackedSpritePiece 0x6802, 0x0C00, -23, -17
    PackedSpritePiece 0x6806, 0x0900, -15, -10
    PackedSpritePiece 0x680C, 0x0400, 1, -6
    PackedSpritePiece 0x680E, 0x0800, 9, -10
    PackedSpritePiece 0xC874, 0x0B00, -18, -13

PackedSpriteAnimation_EndingArenaPacked_01:
    /* Structurally complete private wrapper; no maintained timed caller. */
    SpriteWordFrame PackedSpriteFrame_EndingArenaPacked_01, 0x000F
PackedSpriteTiming_EndingArenaPacked_01:
    SpriteWordFrame PackedSpriteFrame_EndingArenaPacked_02, 0x0009
PackedSpriteTiming_EndingArenaPacked_02:
    SpriteWordFrame PackedSpriteFrame_EndingArenaPacked_03, 0x000F
PackedSpriteTiming_EndingArenaPacked_03:
    SpriteWordFrame PackedSpriteFrame_EndingArenaPacked_02, 0x0009
PackedSpriteTiming_EndingArenaPacked_04:
    SpriteWordLoop PackedSpriteAnimation_EndingArenaPacked_01
PackedSpriteFrame_EndingArenaPacked_01:
    PackedSpritePiece 0x682E, 0x0E00, -24, -14
    PackedSpritePiece 0x683A, 0x0900, 0, -14
    PackedSpritePiece 0x6840, 0x0000, 8, 10
    PackedSpritePiece 0x6841, 0x0400, -29, -4
    PackedSpritePiece 0xC868, 0x0B00, -16, -15
PackedSpriteFrame_EndingArenaPacked_02:
    PackedSpritePiece 0x6843, 0x0900, -24, -11
    PackedSpritePiece 0x6849, 0x0800, -8, -6
    PackedSpritePiece 0x684C, 0x0500, 0, -4
    PackedSpritePiece 0x6841, 0x0400, -31, -4
    PackedSpritePiece 0xC874, 0x0B00, -18, -12
PackedSpriteFrame_EndingArenaPacked_03:
    PackedSpritePiece 0x6850, 0x0B00, -24, -11
    PackedSpritePiece 0x685C, 0x0400, 8, 3
    PackedSpritePiece 0x685E, 0x0000, 8, -13
    PackedSpritePiece 0x6841, 0x0400, -29, -4
    PackedSpritePiece 0xC880, 0x0B00, -16, -11

SharedCommandPostDefeat_LandingPreLaunchAnimation:
    /* Command endpoint release/landing uses $350; post-defeat prelaunch uses
     * $300. Both reset word timing when installing this static pose stream. */
    SpriteWordFrame SharedCommandPostDefeat_LandingPreLaunch_Frame0, 0x0008
SharedCommandPostDefeat_LandingPreLaunch_Timing1:
    SpriteWordLoop SharedCommandPostDefeat_LandingPreLaunchAnimation
SharedCommandPostDefeat_LandingPreLaunch_Frame0:
    PackedSpritePiece 0x6811, 0x0E00, -23, -12
    PackedSpritePiece 0x6826, 0x0900, -4, -9
    PackedSpritePiece 0x682C, 0x0000, 12, 7
    PackedSpritePiece 0x682D, 0x0000, 12, -10
    PackedSpritePiece 0x6841, 0x0400, -25, -1
    PackedSpritePiece 0x488C, 0x0E00, -12, -13
    PackedSpritePiece 0xC898, 0x0200, -12, -21

PostDefeatTransition_LaunchAnimation:
    SpriteWordFrame PostDefeatTransition_Launch_Frame0, 0x0008
PostDefeatTransition_Launch_Timing1:
    SpriteWordFrame PostDefeatTransition_Launch_Frame1, 0x0008
PostDefeatTransition_Launch_Timing2:
    SpriteWordLoop PostDefeatTransition_LaunchAnimation
PostDefeatTransition_Launch_Frame0:
    PackedSpritePiece 0x6811, 0x0E00, -23, -12
    PackedSpritePiece 0x681D, 0x0900, -5, -11
    PackedSpritePiece 0x6823, 0x0400, 11, -7
    PackedSpritePiece 0x6825, 0x0000, 19, 1
    PackedSpritePiece 0x6841, 0x0400, -25, -1
    PackedSpritePiece 0x488C, 0x0E00, -12, -13
    PackedSpritePiece 0xC898, 0x0200, -12, -21
PostDefeatTransition_Launch_Frame1:
    PackedSpritePiece 0x6811, 0x0E00, -23, -12
    PackedSpritePiece 0x681D, 0x0900, -5, -11
    PackedSpritePiece 0x6823, 0x0400, 11, -7
    PackedSpritePiece 0x6825, 0x0000, 19, 1
    PackedSpritePiece 0x6841, 0x0400, -25, -1
    PackedSpritePiece 0x408C, 0x0E00, -13, -18
    PackedSpritePiece 0xC098, 0x0200, -13, 14

CommandListMultiPhaseSprite_DescendingImpactAnimation:
    SpriteWordFrame CommandListMultiPhaseSprite_DescendingImpact_Frame0, 0x0008
CommandListMultiPhaseSprite_DescendingImpact_Timing1:
    SpriteWordLoop CommandListMultiPhaseSprite_DescendingImpactAnimation
CommandListMultiPhaseSprite_DescendingImpact_Frame0:
    PackedSpritePiece 0x685F, 0x0D00, -20, -19
    PackedSpritePiece 0x681D, 0x0900, -6, -12
    PackedSpritePiece 0x6823, 0x0400, 10, -8
    PackedSpritePiece 0x6825, 0x0000, 18, 0
    PackedSpritePiece 0x6841, 0x0400, -27, -7
    PackedSpritePiece 0x6867, 0x0000, -14, 13
    PackedSpritePiece 0x408C, 0x0E00, -16, -16
    PackedSpritePiece 0xC098, 0x0200, -16, 16

PostDefeatTransition_FallingAnimation:
    SpriteWordFrame PostDefeatTransition_Falling_Frame0, 0x0008
PostDefeatTransition_Falling_Timing1:
    SpriteWordFrame PostDefeatTransition_Falling_Frame1, 0x0008
PostDefeatTransition_Falling_Timing2:
    SpriteWordLoop PostDefeatTransition_FallingAnimation
PostDefeatTransition_Falling_Frame0:
    PackedSpritePiece 0x68AD, 0x0500, -17, -6
    PackedSpritePiece 0x68B1, 0x0500, -8, -3
    PackedSpritePiece 0xC8BE, 0x0500, -23, -8
PostDefeatTransition_Falling_Frame1:
    PackedSpritePiece 0x68AD, 0x0500, -17, -6
    PackedSpritePiece 0x68B1, 0x0500, -8, -3
    PackedSpritePiece 0xC0BE, 0x0500, -23, -4

PostDefeatTransition_GroundedPoseAnimation:
    SpriteWordFrame PostDefeatTransition_GroundedPose_Frame0, 0x0008
PostDefeatTransition_GroundedPose_Timing1:
    SpriteWordLoop PostDefeatTransition_GroundedPoseAnimation
PostDefeatTransition_GroundedPose_Frame0:
    PackedSpritePiece 0x68AD, 0x0500, -16, -6
    PackedSpritePiece 0x68B5, 0x0500, -8, -9
    PackedSpritePiece 0xD8BE, 0x0500, -10, -9

PackedSpriteAnimation_EndingArenaPacked_02:
    /* Private wrapper: geometry fits the supplied body sheet, identity unknown. */
    SpriteWordFrame PackedSpriteFrame_EndingArenaPacked_04, 0x0008
PackedSpriteTiming_EndingArenaPacked_05:
    SpriteWordLoop PackedSpriteAnimation_EndingArenaPacked_02
PackedSpriteFrame_EndingArenaPacked_04:
    PackedSpritePiece 0x48C2, 0x0400, 2, -6
    PackedSpritePiece 0x68B9, 0x0500, -9, -8
    PackedSpritePiece 0xE8BD, 0x0000, -3, 8

PackedSpriteAnimation_EndingArenaPacked_03:
    /* Private wrapper: geometry fits the supplied body sheet, identity unknown. */
    SpriteWordFrame PackedSpriteFrame_EndingArenaPacked_05, 0x0008
PackedSpriteTiming_EndingArenaPacked_06:
    SpriteWordLoop PackedSpriteAnimation_EndingArenaPacked_03
PackedSpriteFrame_EndingArenaPacked_05:
    PackedSpritePiece 0x48C4, 0x0000, -4, -2
    PackedSpritePiece 0x48C5, 0x0000, -7, -6
    PackedSpritePiece 0x68C6, 0x0000, -2, -9
    PackedSpritePiece 0xE8C7, 0x0000, 1, -4

EndingFormationLeader_FlightAnimation:
    /* Ending loader relocates the 200-tile body sheet to $9C00, base $4E0.
     * The two 7-tick poses alternate independently of the leader's flip timer. */
    SpriteWordFrame EndingFormationLeader_Flight_Frame0, 0x0007
EndingFormationLeader_Flight_Timing1:
    SpriteWordFrame EndingFormationLeader_Flight_Frame1, 0x0007
EndingFormationLeader_Flight_Timing2:
    SpriteWordLoop EndingFormationLeader_FlightAnimation
EndingFormationLeader_Flight_Frame0:
    PackedSpritePiece 0x68AD, 0x0500, -16, -8
    PackedSpritePiece 0x68B1, 0x0500, -6, -6
    PackedSpritePiece 0xD8C2, 0x0400, -14, -18
EndingFormationLeader_Flight_Frame1:
    PackedSpritePiece 0x68AD, 0x0500, -16, -8
    PackedSpritePiece 0x68B1, 0x0500, -6, -6
    PackedSpritePiece 0xC8C2, 0x0400, -12, -16

CommandListMultiPhaseSprite_ImpactExpansionAnimation:
    SpriteWordFrame CommandListMultiPhaseSprite_ImpactExpansion_Frame0, 0x0008
CommandListMultiPhaseSprite_ImpactExpansion_Timing1:
    SpriteWordLoop CommandListMultiPhaseSprite_ImpactExpansionAnimation
CommandListMultiPhaseSprite_ImpactExpansion_Frame0:
    PackedSpritePiece 0x689B, 0x0F00, -15, -16
    PackedSpritePiece 0x68AB, 0x0000, 9, 16
    PackedSpritePiece 0x68AC, 0x0000, 9, -24
    PackedSpritePiece 0x488C, 0x0E00, -8, -19
    PackedSpritePiece 0xC898, 0x0200, -8, -27
