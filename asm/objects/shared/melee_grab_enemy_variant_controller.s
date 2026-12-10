/* MODULE OWNERSHIP */
/* @module melee_grab_enemy_variant_controller $02D40E $02F804 */
/* @region m68k_code MeleeGrabEnemyVariant_Update $02D40E $02D612 */
/* @region pointer_table mgv_lifecycle_phase_table $02D612 $02D736 */
/* @region m68k_code mgv_init_and_walk_right_phases $02D736 $02D8DC */
/* @region pointer_table mgv_walk_right_animations $02D8DC $02D8F0 */
/* @region structured_data mgv_walk_right_velocities $02D8F0 $02D904 */
/* @region structured_data mgv_walk_right_next_phases $02D904 $02D90E */
/* @region m68k_code mgv_walk_left_phase $02D90E $02D996 */
/* @region pointer_table mgv_walk_left_animations $02D996 $02D9AA */
/* @region structured_data mgv_walk_left_velocities $02D9AA $02D9BE */
/* @region structured_data mgv_walk_left_next_phases $02D9BE $02D9C8 */
/* @region m68k_code mgv_combat_and_grab_phases $02D9C8 $02E59A */
/* @region structured_data mgv_grab_struggle_limits $02E59A $02E5A2 */
/* @region m68k_code mgv_hold_and_throw_phases $02E5A2 $02E90E */
/* @region structured_data mgv_swing_timings $02E90E $02E914 */
/* @region structured_data mgv_swing_offsets $02E914 $02E91C */
/* @region m68k_code mgv_swing_and_recovery_phases $02E91C $02F216 */
/* @region structured_data mgv_beam_companion_timers $02F216 $02F21E */
/* @region m68k_code mgv_reaction_handlers $02F21E $02F666 */
/* @region pointer_table mgv_coarse_reaction_table $02F666 $02F6A8 */
/* @region m68k_code MeleeGrabEnemyVariant_DispatchDistanceReaction $02F6A8 $02F6EC */
/* @region pointer_table mgv_distance_reaction_table $02F6EC $02F75C */
/* @region structured_data mgv_hit_flash_durations $02F75C $02F764 */
/* @region structured_data mgv_variant_definitions $02F764 $02F804 */
/* @external AwardScore $0035D6 */
/* @external AppearanceScript_BurstPal0 $05639C */
/* @external AppearanceScript_SmokePuffPal3Large $05652E */
/* @external AppearanceScript_SmallParticlePal3 $0565BA */
/* @external AppearanceScript_ImpactFlashPal0 $0565D4 */
/* @external DeltaToNearerPlayer $029F7A */
/* @external FindFreeRecord_CE00 $055F6A */
/* @external FindFreeRecord_D400 $055FC0 */
/* @external MapCollision_ProbeDownwardSlope $029C48 */
/* @external MapCollision_QueryPoint $00B95A */
/* @external MapCollision_SettleVerticalAtPlus16 $029B7E */
/* @external MapCollision_SettleVerticalAtYOffset $029B82 */
/* @external MapCollision_SettleOnGround $029A40 */
/* @external MapCollision_SettleOnGroundAtYOffset $029A42 */
/* @external MapCollision_SettleSideEdges $029AA0 */
/* @external MapCollision_SettleSideEdgesAtYOffset $029AA2 */
/* @external MapCollision_SettleVerticalAtMinus16 $029AF0 */
/* @external MapCollision_SettleVerticalAtMinus30 $029AF8 */
/* @external MeleeGrabEnemy_RollReactionChance $02D018 */
/* @external TargetingLaunchSupport_AimAndPlaceAtMuzzle $02A742 */
/* @external LandingTransition_SelectNextBehaviour $02AAE2 */
/* @external TargetingLaunchSupport_FaceTarget $02A6A8 */
/* @external TargetingLaunchSupport_LobProjectile $02A884 */
/* @external LandingWalker_Start $02AB78 */
/* @external TargetingLaunchSupport_StandardDirectionPoses $02AD16 */
/* @external TargetingLaunchSupport_StandardCachedDirectionPoses $02AD36 */
/* @external TargetingLaunchSupport_StandardMuzzleOffsets $02AD56 */
/* @external TargetingLaunchSupport_AlternateDirectionPoses $02AD66 */
/* @external TargetingLaunchSupport_AlternateCachedDirectionPoses $02AD86 */
/* @external TargetingLaunchSupport_AlternateMuzzleOffsets $02ADA6 */
/* @external TargetingLaunchSupport_LongReachDirectionPoses $02AE46 */
/* @external TargetingLaunchSupport_LongReachCachedDirectionPoses $02AE66 */
/* @external TargetingLaunchSupport_LongReachMuzzleOffsets $02AE86 */
/* @external TargetingLaunchSupport_ConsumePendingTarget $02A906 */
/* @external AirborneLaunch_Dispatch $02A918 */
/* @external PickTargetPlayerByVitality $02A038 */
/* @external Random_Next $003630 */
/* @external SoundCommandQueue_Enqueue $003196 */
/* @external SpawnRisingDropDefaultVariant $05861A */
/* @external SineCycleLong $05818C */
/* @external CosineCycleLong $0581AC */
/* @external MeleeGrabEnemyVariant_WalkNeutralMappingAnimation $0DD970 */
/* @external MeleeGrabEnemyVariant_WalkSlowMappingAnimation $0DDA04 */
/* @external MeleeGrabEnemyVariant_DownwardLeapMappingAnimation $0DDA98 */
/* @external MeleeGrabEnemyVariant_KnockbackFlightEntryMappingAnimation $0DDB2C */
/* @external MeleeGrabEnemyVariant_KnockbackRecoveryMappingAnimation $0DDB78 */
/* @external MeleeGrabEnemyVariant_IdleStanceMappingAnimation $0DDB78 */
/* @external MeleeGrabEnemyVariant_KnockbackLandingMappingAnimation $0DDBC4 */
/* @external MeleeGrabEnemyVariant_ThrowRecoveryMappingAnimation $0DDBC4 */
/* @external MeleeGrabEnemyVariant_GroundedKnockbackMappingAnimation $0DDBC4 */
/* @external MeleeGrabEnemyVariant_WallIdleRecoveryMappingAnimation $0DDBC4 */
/* @external MeleeGrabEnemyVariant_AttackStanceDefaultMappingAnimation $0DDC34 */
/* @external MeleeGrabEnemyVariant_DashEntryMappingAnimation $0DDC80 */
/* @external MeleeGrabEnemyVariant_ApproachDashEntryMappingAnimation $0DDDA8 */
/* @external MeleeGrabEnemyVariant_BeamLungeAlternateMappingAnimation $0DDDD0 */
/* @external MeleeGrabEnemyVariant_BeamLungePrimaryMappingAnimation $0DDE64 */
/* @external MeleeGrabEnemyVariant_LobShotEntryMappingAnimation $0DDE8C */
/* @external MeleeGrabEnemyVariant_SwingAttachMappingAnimation $0DDF28 */
/* @external MeleeGrabEnemyVariant_IdleCrouchMappingAnimation $0DE02C */
/* @external MeleeGrabEnemyVariant_AttackStanceFocusedMappingAnimation $0DE02C */
/* @external MeleeGrabEnemyVariant_BeamLungeEntryMappingAnimation $0DE02C */
/* @external MeleeGrabEnemyVariant_AimedShotForwardMappingAnimation $0DE198 */
/* @external MeleeGrabEnemyVariant_AttackStanceFacingEdgeMappingAnimation $0DE24C */
/* @external MeleeGrabEnemyVariant_AttackStanceFacingInteriorMappingAnimation $0DE298 */
/* @external MeleeGrabEnemyVariant_WalkContactTransitionMappingAnimation $0DE2E4 */
/* @external MeleeGrabEnemyVariant_AimedShotMirroredMappingAnimation $0DE48C */
/* @external MeleeGrabEnemyVariant_GrabHoldMappingAnimation $0DE540 */
/* @external MeleeGrabEnemyVariant_ThrowRecoveryImpactCrouchMappingAnimation $0DE560 */
/* @external MeleeGrabEnemyVariant_CompanionStrikeWaitMappingAnimation $0DE734 */
/* @external MeleeGrabEnemyVariant_KnockbackStrikeMappingAnimation $0DE7F4 */
/* @external MeleeGrabEnemyVariant_DashCompanionStrikeWaitMappingAnimation $0DE890 */
/* @external MeleeGrabEnemyVariant_AirborneDamageRecoveryMappingAnimation $0DE978 */
/* @external MeleeGrabEnemyVariant_IdleLeapEntryMappingAnimation $0DEA64 */
/* @external MeleeGrabEnemyVariant_AttackStanceAlternateMappingAnimation $0DEB7C */
/* @external MeleeGrabEnemyVariant_LinkedEffectLaunchEntryMappingFrame $0DDBD4 */
/* @external MeleeGrabEnemyVariant_GrabAimedShotEntryMappingFrame $0DDDB0 */
/* @external MeleeGrabEnemyVariant_LinkedEffectLaunchMappingFrame $0DDE24 */
/* @external MeleeGrabEnemyVariant_HitRecoveryEntryMappingFrame $0DE9A8 */
/* @external MeleeGrabEnemyVariant_HitRecoveryFlashMappingFrame $0DE9D0 */
/* @external MeleeGrabEnemyVariant_DeathEntryMappingFrame $0DEAE0 */
/* @external MeleeGrabEnemyVariant_CloseRangeAttackEntryMappingFrame $0DEDF8 */
/* @external MeleeGrabEnemyVariant_ContactAttackAlignmentMappingFrame $0DEE20 */
/* END MODULE OWNERSHIP */
/*
 * Selector $01F8 cached-mapping melee variant: authored spawn positions,
 * reaction policy, movement/attacks, player holds and independent hit flashing.
 * Not a shared body with selector $0048: its 73-row phase table, collision
 * recovery and presentation routes differ. Public chance uses that owner's
 * wrapped rank/range/PRNG contract. +06 changes from a 16-byte descriptor offset
 * to a reaction-row offset; +40 holds a player, +42 is a collision partner,
 * +58 a linked hitbox. Initialization's optional $0570 follower instead stores
 * this owner at child +48, without a backlink. Outer scheduling integrates
 * motion, renders installed mappings and clears retired records.
 * The rooted scene conversion retains fixed A800, including its extended
 * cache fields; do not move this owner into an ordinary 60-byte pool slot.
 */

    .section .rom.melee_grab_enemy_variant_controller,"ax",@progbits
    .global MeleeGrabEnemyVariant_Update

    .extern AwardScore
    .extern AppearanceScript_BurstPal0
    .extern AppearanceScript_SmokePuffPal3Large
    .extern AppearanceScript_SmallParticlePal3
    .extern AppearanceScript_ImpactFlashPal0
    .extern DeltaToNearerPlayer
    .extern FindFreeRecord_CE00
    .extern FindFreeRecord_D400
    .extern MapCollision_ProbeDownwardSlope
    .extern MapCollision_QueryPoint
    .extern MapCollision_SettleVerticalAtPlus16
    .extern MapCollision_SettleVerticalAtYOffset
    .extern MapCollision_SettleOnGround
    .extern MapCollision_SettleOnGroundAtYOffset
    .extern MapCollision_SettleSideEdges
    .extern MapCollision_SettleSideEdgesAtYOffset
    .extern MapCollision_SettleVerticalAtMinus16
    .extern MapCollision_SettleVerticalAtMinus30
    .extern MeleeGrabEnemy_RollReactionChance
    .extern TargetingLaunchSupport_AimAndPlaceAtMuzzle
    .extern LandingTransition_SelectNextBehaviour
    .extern TargetingLaunchSupport_FaceTarget
    .extern TargetingLaunchSupport_LobProjectile
    .extern LandingWalker_Start
    .extern TargetingLaunchSupport_StandardDirectionPoses
    .extern TargetingLaunchSupport_StandardCachedDirectionPoses
    .extern TargetingLaunchSupport_StandardMuzzleOffsets
    .extern TargetingLaunchSupport_AlternateDirectionPoses
    .extern TargetingLaunchSupport_AlternateCachedDirectionPoses
    .extern TargetingLaunchSupport_AlternateMuzzleOffsets
    .extern TargetingLaunchSupport_LongReachDirectionPoses
    .extern TargetingLaunchSupport_LongReachCachedDirectionPoses
    .extern TargetingLaunchSupport_LongReachMuzzleOffsets
    .extern TargetingLaunchSupport_ConsumePendingTarget
    .extern AirborneLaunch_Dispatch
    .extern PickTargetPlayerByVitality
    .extern Random_Next
    .extern SoundCommandQueue_Enqueue
    .extern SpawnRisingDropDefaultVariant
    .extern SineCycleLong
    .extern CosineCycleLong
    .extern MeleeGrabEnemyVariant_WalkNeutralMappingAnimation
    .extern MeleeGrabEnemyVariant_WalkSlowMappingAnimation
    .extern MeleeGrabEnemyVariant_DownwardLeapMappingAnimation
    .extern MeleeGrabEnemyVariant_KnockbackFlightEntryMappingAnimation
    .extern MeleeGrabEnemyVariant_KnockbackRecoveryMappingAnimation
    .extern MeleeGrabEnemyVariant_IdleStanceMappingAnimation
    .extern MeleeGrabEnemyVariant_KnockbackLandingMappingAnimation
    .extern MeleeGrabEnemyVariant_ThrowRecoveryMappingAnimation
    .extern MeleeGrabEnemyVariant_GroundedKnockbackMappingAnimation
    .extern MeleeGrabEnemyVariant_WallIdleRecoveryMappingAnimation
    .extern MeleeGrabEnemyVariant_AttackStanceDefaultMappingAnimation
    .extern MeleeGrabEnemyVariant_DashEntryMappingAnimation
    .extern MeleeGrabEnemyVariant_ApproachDashEntryMappingAnimation
    .extern MeleeGrabEnemyVariant_BeamLungeAlternateMappingAnimation
    .extern MeleeGrabEnemyVariant_BeamLungePrimaryMappingAnimation
    .extern MeleeGrabEnemyVariant_LobShotEntryMappingAnimation
    .extern MeleeGrabEnemyVariant_SwingAttachMappingAnimation
    .extern MeleeGrabEnemyVariant_IdleCrouchMappingAnimation
    .extern MeleeGrabEnemyVariant_AttackStanceFocusedMappingAnimation
    .extern MeleeGrabEnemyVariant_BeamLungeEntryMappingAnimation
    .extern MeleeGrabEnemyVariant_AimedShotForwardMappingAnimation
    .extern MeleeGrabEnemyVariant_AttackStanceFacingEdgeMappingAnimation
    .extern MeleeGrabEnemyVariant_AttackStanceFacingInteriorMappingAnimation
    .extern MeleeGrabEnemyVariant_WalkContactTransitionMappingAnimation
    .extern MeleeGrabEnemyVariant_AimedShotMirroredMappingAnimation
    .extern MeleeGrabEnemyVariant_GrabHoldMappingAnimation
    .extern MeleeGrabEnemyVariant_ThrowRecoveryImpactCrouchMappingAnimation
    .extern MeleeGrabEnemyVariant_CompanionStrikeWaitMappingAnimation
    .extern MeleeGrabEnemyVariant_KnockbackStrikeMappingAnimation
    .extern MeleeGrabEnemyVariant_DashCompanionStrikeWaitMappingAnimation
    .extern MeleeGrabEnemyVariant_AirborneDamageRecoveryMappingAnimation
    .extern MeleeGrabEnemyVariant_IdleLeapEntryMappingAnimation
    .extern MeleeGrabEnemyVariant_AttackStanceAlternateMappingAnimation
    .extern MeleeGrabEnemyVariant_LinkedEffectLaunchEntryMappingFrame
    .extern MeleeGrabEnemyVariant_GrabAimedShotEntryMappingFrame
    .extern MeleeGrabEnemyVariant_LinkedEffectLaunchMappingFrame
    .extern MeleeGrabEnemyVariant_HitRecoveryEntryMappingFrame
    .extern MeleeGrabEnemyVariant_HitRecoveryFlashMappingFrame
    .extern MeleeGrabEnemyVariant_DeathEntryMappingFrame
    .extern MeleeGrabEnemyVariant_CloseRangeAttackEntryMappingFrame
    .extern MeleeGrabEnemyVariant_ContactAttackAlignmentMappingFrame

    .include "../../gnu/game_ram.inc"
    .include "../../gnu/objects/melee_reaction_formats.inc"
    .include "../../gnu/objects/melee_grab_fields.inc"
    .include "../../gnu/game/player_fields.inc"
    .include "../../gnu/objects/appearance_record_fields.inc"
    .include "../../gnu/objects/effect_fields.inc"
#include "../../gnu/objects/collision_fields.inc"
    .include "../../gnu/objects/render_fields.inc"
    .include "../../gnu/objects/record_fields.inc"
    .include "../../gnu/objects/selectors.inc"
    .include "../../gnu/hardware/vdp.inc"
    .include "../../gnu/banner_modes.inc"

/* Type-$01F8 phase-local scratch views. Child constructors use their shared
 * effect layouts rather than borrowing this owner's timer/offset names. */
    .equ MeleeGrabEnemyVariant_LifecyclePhase, 0x04
    /* Phase byte offsets into MeleeGrabEnemyVariant_LifecyclePhaseTable; each names its handler. */
    .equ MeleeGrabEnemyVariant_Phase_WalkTowardTarget, 0x04
    .equ MeleeGrabEnemyVariant_Phase_WalkLeft, 0x08
    .equ MeleeGrabEnemyVariant_Phase_WalkRight, 0x0C
    .equ MeleeGrabEnemyVariant_Phase_AttackStanceWait, 0x30
    .equ MeleeGrabEnemyVariant_Phase_AimedShotWindup, 0x34
    .equ MeleeGrabEnemyVariant_Phase_AimedShotAim, 0x38
    .equ MeleeGrabEnemyVariant_Phase_IdleStance, 0x40
    .equ MeleeGrabEnemyVariant_Phase_CrouchedIdle, 0x44
    .equ Mgv_Phase_CompStrikeWait, 0x48
    .equ MeleeGrabEnemyVariant_Phase_KnockbackFlight, 0x4C
    .equ MeleeGrabEnemyVariant_Phase_BeamLunge, 0x50
    .equ MeleeGrabEnemyVariant_Phase_LobShot, 0x5C
    .equ Mgv_Phase_LinkedLaunch, 0x60
    .equ MeleeGrabEnemyVariant_Phase_ApproachDecision, 0x70
    .equ Mgv_Phase_LinkedLaunch5, 0x74
    .equ MeleeGrabEnemyVariant_Phase_ThrowRecovery, 0x80
    .equ Mgv_Phase_ThrowRecovFall, 0x88
    .equ MeleeGrabEnemyVariant_Phase_SwingEntry, 0x90
    .equ Mgv_Phase_ChargeDirSel, 0x9C
    .equ MeleeGrabEnemyVariant_Phase_ChargeRight, 0xA0
    .equ MeleeGrabEnemyVariant_Phase_ChargeLeft, 0xA4
    .equ Mgv_Phase_ThrowRecovFall2, 0xA8
    .equ MeleeGrabEnemyVariant_Phase_HitRecovery, 0xB4
    .equ Mgv_Phase_ContactAtkRise, 0xB8
    .equ Mgv_Phase_ContactAtkFall, 0xBC
    .equ Mgv_Phase_AirDmgRecov, 0xC0
    .equ MeleeGrabEnemyVariant_Phase_DeathFall, 0xC4
    .equ Mgv_Phase_KbStrikeRecov, 0xD0
    .equ MeleeGrabEnemyVariant_Phase_DashEntry, 0xD4
    .equ MeleeGrabEnemyVariant_Phase_DashRecovery, 0xD8
    .equ Mgv_Phase_DashCompWait, 0xDC
    .equ MeleeGrabEnemyVariant_Phase_GrabAimedShot, 0xE0
    .equ MeleeGrabEnemyVariant_Phase_LeapFromIdle, 0xE8
    .equ MeleeGrabEnemyVariant_Phase_SpawnFromAbove, 0xEC
    .equ MeleeGrabEnemyVariant_Phase_GrabEntry, 0xF0
    .equ Mgv_Phase_KbRecovSel, 0x100
    .equ Mgv_Phase_WalkAway, 0x104
    .equ MeleeGrabEnemyVariant_Phase_CloseRangeAttack, 0x108
    .equ Mgv_Phase_GroundLanding, 0x10C
    .equ MeleeGrabEnemyVariant_Phase_LandingFromWall, 0x110
    .equ Mgv_Phase_SlopeApproach, 0x114
    .equ MeleeGrabEnemyVariant_Phase_SlopeDashEntry, 0x118
    .equ Mgv_Phase_SlopeDashRecov, 0x11C
    .equ Mgv_Phase_SlopeCompWait, 0x120
    .equ Mgv_VariantOrReactionRow, 0x06
    .equ Mgv_ActionTimerOrLink, 0x48
    .equ MeleeGrabEnemyVariant_GrabPoseFlags, 0x49
    .equ MeleeGrabEnemyVariant_TimerOrOffsetX, 0x4A
    .equ MeleeGrabEnemyVariant_FrameIndexOrOffsetY, 0x4C
    .equ MeleeGrabEnemyVariant_AggressionReserve, 0x4E
    .equ MeleeGrabEnemyVariant_ActionCounter, 0x50
    .equ MeleeGrabEnemyVariant_ActionCounterLowByte, 0x51
    .equ MeleeGrabEnemyVariant_ReactionRangeBias, 0x54
    .equ MeleeGrabEnemyVariant_VariantBehaviourFlags, 0x56
    .equ Mgv_BehavFlagsLow, 0x57
    .equ MeleeGrabEnemyVariant_LinkedHitboxRecord, 0x58
    .equ MeleeGrabEnemyVariant_HitFlashCountdown, 0x5A
    .equ MeleeGrabEnemyVariant_AggressionBudget, 0x5C
    .equ MeleeGrabEnemyVariant_StatusFlags, 0x5E
    .equ MeleeGrabEnemyVariant_GrabTargetRecord, recCollisionLink40
    .equ MeleeGrabEnemyVariant_CollisionPartnerRecord, recCollisionLink42
    /* Phase-local views, not permanent meanings of these union words. */
    .equ MeleeGrabEnemyVariant_HoldInputSnapshot, MeleeGrabEnemyVariant_TimerOrOffsetX
    .equ Mgv_HoldChangeBudget, Mgv_ActionTimerOrLink
    .equ MeleeGrabEnemyVariant_HoldOffsetBits, MeleeGrabEnemyVariant_GrabPoseFlags
    .equ MeleeGrabEnemyVariant_SwingDuration, MeleeGrabEnemyVariant_TimerOrOffsetX
    .equ MeleeGrabEnemyVariant_SwingFrameOffset, MeleeGrabEnemyVariant_FrameIndexOrOffsetY
    .equ Mgv_ContactDuration, Mgv_ActionTimerOrLink
    .equ Mgv_ContactVitalitySnap, MeleeGrabEnemyVariant_TimerOrOffsetX
    .equ Mgv_HitRecoveryTimer, Mgv_ActionTimerOrLink
    .equ Mgv_IdleActionTimer, Mgv_ActionTimerOrLink
    .equ MeleeGrabEnemyVariant_IdleCrouchTimer, MeleeGrabEnemyVariant_TimerOrOffsetX
    .equ MeleeGrabEnemyVariant_StanceTimer, MeleeGrabEnemyVariant_TimerOrOffsetX
    .equ Mgv_ApproachTimer, Mgv_ActionTimerOrLink
    .equ Mgv_DashGroundClass, Mgv_ActionTimerOrLink
    .equ MeleeGrabEnemyVariant_StrikeRecoveryTimer, MeleeGrabEnemyVariant_FrameIndexOrOffsetY
    .equ MeleeGrabEnemyVariant_StrikeWaitTimer, MeleeGrabEnemyVariant_TimerOrOffsetX
    .equ MeleeGrabEnemyVariant_LinkedBounceCount, MeleeGrabEnemyVariant_TimerOrOffsetX
    .equ MeleeGrabEnemyVariant_LinkedRecoveryTimer, MeleeGrabEnemyVariant_TimerOrOffsetX
    .equ MeleeGrabEnemyVariant_BeamWaitTimer, MeleeGrabEnemyVariant_TimerOrOffsetX
    .equ MeleeGrabEnemyVariant_LungeProjectileVariant, MeleeGrabEnemyVariant_TimerOrOffsetX
    .equ MeleeGrabEnemyVariant_AimTimer, Mgv_ActionTimerOrLink
    .equ MeleeGrabEnemyVariant_LobTimer, MeleeGrabEnemyVariant_TimerOrOffsetX
    .equ MeleeGrabEnemyVariant_IdleLeapBounceCount, MeleeGrabEnemyVariant_TimerOrOffsetX
    .equ MeleeGrabEnemyVariant_LandingSetupTimer, MeleeGrabEnemyVariant_TimerOrOffsetX
    .equ Mgv_SpawnSolidRows, Mgv_ActionTimerOrLink
    .equ Mgv_DeathRetireTimer, Mgv_ActionTimerOrLink
    /* Scene scratch interpreted only on this family's routes. */
    .equ MeleeGrabEnemyVariant_SharedHitDelay, SceneWorkspace8000+0x92
    .equ MeleeGrabEnemyVariant_SceneTileAttributes, SceneWorkspace8000+0x8A
    .equ MeleeGrabEnemyVariant_FollowerOwnerRecord, LinkedRisingFollower_FollowRecord
    /* Scene-owned union; these bits apply on this Soldier route only. */
    .equ MeleeGrabEnemyVariant_SceneFlags, SceneWorkspace8000+0x80
    .equ MgvScene_DeathDebrisBit, 0
    .equ MgvScene_CadenceResetBit, 1
    /* VariantBehaviourFlags (+$56 high byte) and Mgv_BehavFlagsLow (+$57 low byte). */
    .equ MgvBehav_ChargeWalkBit, 1
    .equ MgvBehav_CanGrabBit, 2
    .equ MgvBehav_RankFollowerBit, 4
    .equ MgvBehavLo_SpawnAboveBit, 0
    .equ MgvBehavLo_Palette1Bit, 1
    .equ MgvBehavLo_EndBannerBit, 7
    /* ActionCounterLowByte bit 0 toggles hit-flash visibility; HoldOffsetBits bit 1 offsets held player below. */
    .equ MgvFlash_VisibleBit, 0
    .equ MgvHold_OffsetBelowBit, 1
    /* LungeProjectileVariant: 0 = light pose/damage, 1 = heavy ImpactFlashPal0 / damage 8. */
    .equ MgvLunge_Light, 0x00
    .equ MgvLunge_Heavy, 0x01
    .equ MgvBeam_FlashMask, 0x04
    .equ CollisionStatus_KeepAll, 0xFF

/* Fixed A800 renders eight-byte cached pieces: ED00/EF00 word timing,
 * CD00 direct frames. Cache destination20 and record attributes1|scene feed
 * PreservePalette; tagged tile sources resolve to editable length-prefixed
 * atlases. Changed emitted frames queue DMA; cache hits do not. Renderer
 * builds SAT, VBlank drains SAT/tiles. Appearance children use common loaded
 * single-sprite tiles; the beam flash uses the common D180 stream's tail.
 * This owner writes records, not VDP ports or tile DMA records. Pointer/timer
 * changes leave +$DC intact; equality means no tile reload, including a prior
 * SAT-capacity miss. Word duration $00FF is 255 ticks, not a byte hold. */

/* A5=live variant; advance PRNG, add frame to its upper word, then add that
 * word to the lower word. Run state selection before the hit-flash epilogue,
 * even on retirement. Signed +5A subtracts $100 while active; remaining >=0
 * sets policy bit2 and toggles render enable from decremented counter bit0.
 * Underflow enables rendering and clears policy bit2; an already negative
 * timer clears policy bit2 without changing render. State tails define GP/CCR
 * results; no uniform return flags. No direct hardware writes.
 * @input A5 fixed A800 record; phase $00..$120 step 4; valid links/difficulty
 * @input phase zero: descriptor offset $00..$90 step $10; active reaction row $01..$61 step $10
 * @trash D0 D1 D2 D3 D4 D5 D6 D7 A0 A1 A2 A3 A4
 * @preserve A5 A6
 * @effect PRNG/frame state, owner/linked records, collision/scene flags,
 *         score/HUD requests and queued sounds; installed mappings feed renderer
 * @note CCR/X path-dependent; balanced stack, no uniform success result.
 * @note not inputs: A1 A2 D4 D7 - the aim helpers read them only after
 *       SelectProjectileProfile set them; a wall miss sends the record to Idle first
 */
MeleeGrabEnemyVariant_Update:
    jsr  Random_Next.l
    move.w  RandomState.w, d0
    add.w  SceneFrameCounter.w, d0
    move.w  d0, RandomState.w
    move.w  RandomState_Byte2.w, d0
    add.w  RandomState.w, d0
    move.w  d0, RandomState_Byte2.w
    bsr.opt  MeleeGrabEnemyVariant_UpdateAnimationAndBounds
    move.w  MeleeGrabEnemyVariant_HitFlashCountdown(a5), d0
    bmi.opt  MeleeGrabEnemyVariant_FlashInactive_ClearCollisionGate
    subi.w  #0x100, MeleeGrabEnemyVariant_HitFlashCountdown(a5)
    bpl.opt  MeleeGrabEnemyVariant_FlashActive_UpdateRender
    bset  #RecControl_RenderEnabledBit, recRenderState(a5)
MeleeGrabEnemyVariant_FlashInactive_ClearCollisionGate:
    bclr  #CollisionPolicy_IgnoreDamageBit, recCollisionPolicy(a5)
    rts
MeleeGrabEnemyVariant_FlashActive_UpdateRender:
    bset  #CollisionPolicy_IgnoreDamageBit, recCollisionPolicy(a5)
    btst  #MgvFlash_VisibleBit, MeleeGrabEnemyVariant_ActionCounterLowByte(a5)
    bne.opt  MeleeGrabEnemyVariant_FlashActive_ShowRender
    bclr  #RecControl_RenderEnabledBit, recRenderState(a5)
    rts
MeleeGrabEnemyVariant_FlashActive_ShowRender:
    bset  #RecControl_RenderEnabledBit, recRenderState(a5)
    rts
/* Priority: counter decrement -> X clamp / conditional Y-min -> Y-max retire
 * -> negative vitality (unless flag3) -> thrown contact -> hit recovery
 * -> aggression -> close-player eligibility -> unchecked phase dispatch.
 * Clamping X skips Y-min this call; integer clamps retain coordinate fractions.
 * Damage setup can dispatch its new state in this call; thrown setup returns.
 * Close eligibility does not install partner +42. No-player $FFFF can pass
 * the N-only distance test; selected P1 fields are then stale eligibility input. */
MeleeGrabEnemyVariant_UpdateAnimationAndBounds:
    subq.w  #0x1, MeleeGrabEnemyVariant_ActionCounter(a5)
    move.b  #0x80, recRenderPriorityBucket(a5)
    .if GH_OPTIMIZE
    move.w  recScreenX(a5), d0
    cmpi.w  #0x80, d0
    bpl.s  MeleeGrabEnemyVariant_CheckScreenXMax
    .else
    cmpi.w  #0x80, recScreenX(a5)
    bpl.w  MeleeGrabEnemyVariant_CheckScreenXMax
    .endif
    move.w  #0x80, recScreenX(a5)
    bra.opt  MeleeGrabEnemyVariant_CheckScreenYMax
MeleeGrabEnemyVariant_CheckScreenXMax:
    .if GH_OPTIMIZE
    cmpi.w  #0x1C0, d0
    .else
    cmpi.w  #0x1C0, recScreenX(a5)
    .endif
    bmi.opt  MeleeGrabEnemyVariant_CheckScreenYMin
    move.w  #0x1C0, recScreenX(a5)
    bra.opt  MeleeGrabEnemyVariant_CheckScreenYMax
MeleeGrabEnemyVariant_CheckScreenYMin:
    .if GH_OPTIMIZE
    move.w  recScreenY(a5), d0
    cmpi.w  #0x8C, d0
    bpl.s  MeleeGrabEnemyVariant_CheckScreenYMaxVal
    .else
    cmpi.w  #0x8C, recScreenY(a5)
    bpl.w  MeleeGrabEnemyVariant_CheckScreenYMax
    .endif
    move.w  #0x8C, recScreenY(a5)
    .if GH_OPTIMIZE
    bra.s  MeleeGrabEnemyVariant_CheckDefeatCondition
    .endif
MeleeGrabEnemyVariant_CheckScreenYMax:
    .if GH_OPTIMIZE
    move.w  recScreenY(a5), d0
MeleeGrabEnemyVariant_CheckScreenYMaxVal:
    cmpi.w  #0x200, d0
    bmi.s  MeleeGrabEnemyVariant_CheckDefeatCondition
    .else
    cmpi.w  #0x200, recScreenY(a5)
    bmi.w  MeleeGrabEnemyVariant_CheckDefeatCondition
    .endif
    move.w  #RecControl_Retire, recRenderState(a5)
    bclr  #SceneEvent_RequestBit, SceneEventFlags.w
    rts
MeleeGrabEnemyVariant_CheckDefeatCondition:
    .if GH_OPTIMIZE
    tst.w  recVitality(a5)
    .else
    move.w  recVitality(a5), d0
    .endif
    bpl.opt  MeleeGrabEnemyVariant_ProcessCollisionLifecycle
    btst  #MeleeGrabStatus_DefeatDeferredBit, MeleeGrabEnemyVariant_StatusFlags(a5)
    bne.opt  MeleeGrabEnemyVariant_ProcessCollisionLifecycle
    jsr  TargetingLaunchSupport_ConsumePendingTarget.l
    bra.w  MeleeGrabEnemyVariant_HandleDefeat
MeleeGrabEnemyVariant_ProcessCollisionLifecycle:
    .if GH_OPTIMIZE
    move.b  recCollisionStatus(a5), d0
    andi.b  #(1<<CollisionStatus_MutualSubjectBit)|(1<<CollisionStatus_Damage2SubjectBit), d0
    beq.s  MeleeGrabEnemyVariant_EvaluateAggression
    btst  #CollisionStatus_MutualSubjectBit, d0
    .else
    btst  #CollisionStatus_MutualSubjectBit, recCollisionStatus(a5)
    .endif
    bne.w  MeleeGrabEnemyVariant_EnterThrowRecovery
    .if GH_OPTIMIZE == 0
    btst  #CollisionStatus_Damage2SubjectBit, recCollisionStatus(a5)
    beq.w  MeleeGrabEnemyVariant_EvaluateAggression
    .endif
    btst  #MeleeGrabStatus_IgnoreHitRecoilBit, MeleeGrabEnemyVariant_StatusFlags(a5)
    bne.opt  MeleeGrabEnemyVariant_EvaluateAggression
    btst  #CollisionPolicy_ReceivedAttackTagBit, recCollisionPolicy(a5)
    beq.opt  MeleeGrabEnemyVariant_DecrementHitDelay
    subq.w  #0x8, MeleeGrabEnemyVariant_SharedHitDelay.w
    bpl.opt  MeleeGrabEnemyVariant_ProcessCollisionRecovery
    bra.opt  MeleeGrabEnemyVariant_StartHitFlash
MeleeGrabEnemyVariant_DecrementHitDelay:
    subq.w  #0x1, MeleeGrabEnemyVariant_SharedHitDelay.w
    bpl.opt  MeleeGrabEnemyVariant_ProcessCollisionRecovery
MeleeGrabEnemyVariant_StartHitFlash:
    move.b  RandomState.w, d0
    andi.w  #0x3, d0
    addq.w  #0x6, d0
    move.w  d0, MeleeGrabEnemyVariant_SharedHitDelay.w
    .if GH_OPTIMIZE
    lea.l  MeleeGrabEnemyVariant_HitFlashDurationByDifficulty(pc), a0
    .else
    movea.l  #MeleeGrabEnemyVariant_HitFlashDurationByDifficulty, a0
    .endif
    move.w  DifficultySetting.w, d0
    move.w  (a0, d0.w), MeleeGrabEnemyVariant_HitFlashCountdown(a5)
    bra.opt  MeleeGrabEnemyVariant_EnterCollisionRecovery
MeleeGrabEnemyVariant_ProcessCollisionRecovery:
    btst  #CollisionPolicy_ReceivedAttackTagBit, recCollisionPolicy(a5)
    bne.opt  MeleeGrabEnemyVariant_EnterCollisionRecovery
    move.w  #0x10, d1
    jsr  MapCollision_SettleVerticalAtYOffset.l
    beq.opt  MeleeGrabEnemyVariant_EnterCollisionRecovery
    subq.w  #0x1, MeleeGrabEnemyVariant_AggressionBudget(a5)
    jsr  TargetingLaunchSupport_ConsumePendingTarget.l
    jsr  MeleeGrabEnemyVariant_EnterHitRecovery(pc)
    .if GH_OPTIMIZE
    bra.s  MeleeGrabEnemyVariant_DispatchLifecyclePhase
    .else
    nop
    bra.w  MeleeGrabEnemyVariant_DispatchLifecyclePhase
    .endif
MeleeGrabEnemyVariant_EnterCollisionRecovery:
    bclr  #CollisionPolicy_ReceivedAttackTagBit, recCollisionPolicy(a5)
    jsr  TargetingLaunchSupport_ConsumePendingTarget.l
    jsr  MeleeGrabEnemyVariant_EnterAirborneDamageRecovery(pc)
    .if GH_OPTIMIZE
    bra.s  MeleeGrabEnemyVariant_DispatchLifecyclePhase
    .else
    nop
    bra.w  MeleeGrabEnemyVariant_DispatchLifecyclePhase
    .endif
MeleeGrabEnemyVariant_EvaluateAggression:
    move.w  MeleeGrabEnemyVariant_AggressionBudget(a5), d0
    bpl.opt  MeleeGrabEnemyVariant_EvaluateCloseRangeAttack
    btst  #MeleeGrabStatus_NoAggressionBit, MeleeGrabEnemyVariant_StatusFlags(a5)
    bne.opt  MeleeGrabEnemyVariant_EvaluateCloseRangeAttack
    move.w  MeleeGrabEnemyVariant_ActionCounter(a5), d0
    andi.w  #0x3, d0
    beq.opt  MeleeGrabEnemyVariant_SelectAggressiveAttack
    bsr.w  MeleeGrabEnemyVariant_EnterAttackStanceDefault
    bra.opt  MeleeGrabEnemyVariant_DispatchLifecyclePhase
MeleeGrabEnemyVariant_SelectAggressiveAttack:
    bsr.w  MeleeGrabEnemyVariant_EnterAttackStanceFocused
    bra.opt  MeleeGrabEnemyVariant_DispatchLifecyclePhase
MeleeGrabEnemyVariant_EvaluateCloseRangeAttack:
    btst  #MgvBehav_CanGrabBit, MeleeGrabEnemyVariant_VariantBehaviourFlags(a5)
    beq.opt  MeleeGrabEnemyVariant_DispatchLifecyclePhase
    btst  #MeleeGrabStatus_NoGrabBit, MeleeGrabEnemyVariant_StatusFlags(a5)
    bne.opt  MeleeGrabEnemyVariant_DispatchLifecyclePhase
    jsr  DeltaToNearerPlayer.l
    cmpi.w  #0x28, d0
    bpl.opt  MeleeGrabEnemyVariant_DispatchLifecyclePhase
    cmpi.w  #0xFFD0, d5
    bmi.opt  MeleeGrabEnemyVariant_DispatchLifecyclePhase
    cmpi.w  #0x20, d5
    bpl.opt  MeleeGrabEnemyVariant_DispatchLifecyclePhase
    btst  #CollisionList1Bit, recCollisionMembership(a0)
    beq.opt  MeleeGrabEnemyVariant_DispatchLifecyclePhase
    btst  #CollisionPolicy_AttackTagBit, recCollisionPolicy(a0)
    beq.opt  MeleeGrabEnemyVariant_DispatchLifecyclePhase
    btst  #0x7, MeleeGrabEnemyVariant_HitFlashCountdown(a5)
    beq.opt  MeleeGrabEnemyVariant_DispatchLifecyclePhase
    bsr.w  MeleeGrabEnemyVariant_StartCloseRangeAttack
MeleeGrabEnemyVariant_DispatchLifecyclePhase:
    movea.w  MeleeGrabEnemyVariant_LifecyclePhase(a5), a0
    movea.l  MeleeGrabEnemyVariant_LifecyclePhaseTable(pc, a0.w), a0
    jmp  (a0)

MeleeGrabEnemyVariant_LifecyclePhaseTable:
    .4byte  MeleeGrabEnemyVariant_InitializeVariant /* phase $00 */
    .4byte  MeleeGrabEnemyVariant_WalkTowardTarget /* phase $04 */
    .4byte  MeleeGrabEnemyVariant_WalkLeft /* phase $08 */
    .4byte  MeleeGrabEnemyVariant_WalkRight /* phase $0C */
    .4byte  MeleeGrabEnemyVariant_WalkLeftAndShoot /* phase $10 */
    .4byte  MeleeGrabEnemyVariant_WalkRightAggressive /* phase $14 */
    .4byte  MeleeGrabEnemyVariant_WalkLeftAggressive /* phase $18 */
    .4byte  MeleeGrabEnemyVariant_WalkRightAndShoot /* phase $1C */
    .4byte  MeleeGrabEnemyVariant_WalkLeft /* phase $20 */
    .4byte  MeleeGrabEnemyVariant_WalkRight /* phase $24 */
    .4byte  MeleeGrabEnemyVariant_WalkLeft /* phase $28 */
    .4byte  MeleeGrabEnemyVariant_WalkRight /* phase $2C */
    .4byte  MeleeGrabEnemyVariant_AttackStanceWait /* phase $30 */
    .4byte  MeleeGrabEnemyVariant_AimedShotWindup /* phase $34 */
    .4byte  MeleeGrabEnemyVariant_AimedShotAim /* phase $38 */
    .4byte  MeleeGrabEnemyVariant_AimedShotRecovery /* phase $3C */
    .4byte  MeleeGrabEnemyVariant_IdleStance /* phase $40 */
    .4byte  MeleeGrabEnemyVariant_CrouchedIdle /* phase $44 */
    .4byte  MeleeGrabEnemyVariant_CompanionStrikeWait /* phase $48 */
    .4byte  MeleeGrabEnemyVariant_KnockbackFlight /* phase $4C */
    .4byte  MeleeGrabEnemyVariant_BeamLunge /* phase $50 */
    .4byte  MeleeGrabEnemyVariant_BeamLungeNegativeX /* phase $54 */
    .4byte  MeleeGrabEnemyVariant_BeamLungePositiveX /* phase $58 */
    .4byte  MeleeGrabEnemyVariant_LobShot /* phase $5C */
    .4byte  MeleeGrabEnemyVariant_LinkedEffectLaunch /* phase $60 */
    .4byte  MeleeGrabEnemyVariant_LinkedEffectLaunch /* phase $64 */
    .4byte  MeleeGrabEnemyVariant_LinkedEffectLaunch /* phase $68 */
    .4byte  MeleeGrabEnemyVariant_LinkedEffectLaunch /* phase $6C */
    .4byte  MeleeGrabEnemyVariant_ApproachDecision /* phase $70 */
    .4byte  MeleeGrabEnemyVariant_LinkedEffectLaunch /* phase $74 */
    .4byte  MeleeGrabEnemyVariant_LinkedEffectBounce /* phase $78 */
    .4byte  MeleeGrabEnemyVariant_LinkedEffectRecovery /* phase $7C */
    .4byte  MeleeGrabEnemyVariant_ThrowRecovery /* phase $80 */
    .4byte  MeleeGrabEnemyVariant_ThrowRecoveryRise /* phase $84 */
    .4byte  MeleeGrabEnemyVariant_ThrowRecoveryFall /* phase $88 */
    .4byte  MeleeGrabEnemyVariant_ThrowRecoveryImpactRecovery /* phase $8C */
    .4byte  MeleeGrabEnemyVariant_SwingEntry /* phase $90 */
    .4byte  MeleeGrabEnemyVariant_SwingLifecycle /* phase $94 */
    .4byte  MeleeGrabEnemyVariant_SwingRecovery /* phase $98 */
    .4byte  MeleeGrabEnemyVariant_ChargeDirectionSelection /* phase $9C */
    .4byte  MeleeGrabEnemyVariant_ChargeRight /* phase $A0 */
    .4byte  MeleeGrabEnemyVariant_ChargeLeft /* phase $A4 */
    .4byte  MeleeGrabEnemyVariant_ThrowRecoveryFall /* phase $A8 */
    .4byte  MeleeGrabEnemyVariant_BeamLunge /* phase $AC */
    .4byte  MeleeGrabEnemyVariant_KnockbackStrike /* phase $B0 */
    .4byte  MeleeGrabEnemyVariant_HitRecovery /* phase $B4 */
    .4byte  MeleeGrabEnemyVariant_ContactAttackRise /* phase $B8 */
    .4byte  MeleeGrabEnemyVariant_ContactAttackFall /* phase $BC */
    .4byte  MeleeGrabEnemyVariant_AirborneDamageRecovery /* phase $C0 */
    .4byte  MeleeGrabEnemyVariant_DeathFall /* phase $C4 */
    .4byte  MeleeGrabEnemyVariant_DeathDebrisBurst /* phase $C8 */
    .4byte  MeleeGrabEnemyVariant_DeathRetireWait /* phase $CC */
    .4byte  MeleeGrabEnemyVariant_KnockbackStrikeRecovery /* phase $D0 */
    .4byte  MeleeGrabEnemyVariant_DashEntry /* phase $D4 */
    .4byte  MeleeGrabEnemyVariant_DashRecovery /* phase $D8 */
    .4byte  MeleeGrabEnemyVariant_DashCompanionStrikeWait /* phase $DC */
    .4byte  MeleeGrabEnemyVariant_GrabAimedShot /* phase $E0 */
    .4byte  MeleeGrabEnemyVariant_GrabAimedShotRecovery /* phase $E4 */
    .4byte  MeleeGrabEnemyVariant_LeapFromIdle /* phase $E8 */
    .4byte  MeleeGrabEnemyVariant_SpawnFromAbove /* phase $EC */
    .4byte  MeleeGrabEnemyVariant_GrabEntry /* phase $F0 */
    .4byte  MeleeGrabEnemyVariant_GrabHold /* phase $F4 */
    .4byte  MeleeGrabEnemyVariant_GrabHold /* phase $F8 */
    .4byte  MeleeGrabEnemyVariant_GrabHold /* phase $FC */
    .4byte  MeleeGrabEnemyVariant_KnockbackRecoverySelection /* phase $100 */
    .4byte  MeleeGrabEnemyVariant_WalkAwayFromTarget /* phase $104 */
    .4byte  MeleeGrabEnemyVariant_CloseRangeAttack /* phase $108 */
    .4byte  MeleeGrabEnemyVariant_LandingFromGround /* phase $10C */
    .4byte  MeleeGrabEnemyVariant_LandingFromWall /* phase $110 */
    .4byte  MeleeGrabEnemyVariant_SlopeApproachDecision /* phase $114 */
    .4byte  MeleeGrabEnemyVariant_SlopeDashEntry /* phase $118 */
    .4byte  MeleeGrabEnemyVariant_SlopeDashRecovery /* phase $11C */
    .4byte  MeleeGrabEnemyVariant_SlopeCompanionStrikeWait /* phase $120 */

/* +06 is an unchecked byte offset into ten 16-byte descriptors; consume six
 * words (row, flags, vitality, reserve, integer X/Y), not the two tail words.
 * PRNG byte1 replaces only the HIGH byte of counter +50; old low byte survives.
 * Bias=$7F, cached destination=$20, attributes=1 OR scene attributes. The
 * flag1 branch has identical successors and installs no alternate palette.
 * Shared hit delay=(PRNG high byte &3)+6. Flag high-byte bit4 and rank>=6 try
 * one D400 follower: owner link at child +48, integer XY only, no reciprocal
 * +58 link or phase/motion/fraction reset. Full pool still continues setup.
 * Rank comparison is N-only; out-of-domain word overflow stays unchecked.
 * Low flag0 enters hidden $EC at integer Y=$A0 with PRNG upper-word &1 budget;
 * all ten authored rows have that flag clear. Otherwise the +16 map result
 * selects the existing reset/walk entry.
 * A5 preserved; service/state tails determine other registers and CCR. */
MeleeGrabEnemyVariant_InitializeVariant:
    .if GH_OPTIMIZE
    lea.l  MeleeGrabEnemyVariant_VariantDefinitions(pc), a1
    .else
    movea.l  #MeleeGrabEnemyVariant_VariantDefinitions, a1
    .endif
    adda.w  Mgv_VariantOrReactionRow(a5), a1
    move.w  (a1)+, Mgv_VariantOrReactionRow(a5)
    move.w  (a1)+, MeleeGrabEnemyVariant_VariantBehaviourFlags(a5)
    move.w  (a1)+, recVitality(a5)
    move.w  (a1)+, MeleeGrabEnemyVariant_AggressionReserve(a5)
    move.w  (a1)+, recScreenX(a5)
    move.w  (a1)+, recScreenY(a5)
    move.b  RandomState_Byte1.w, MeleeGrabEnemyVariant_ActionCounter(a5)
    move.w  #0x7F, MeleeGrabEnemyVariant_ReactionRangeBias(a5)
    move.w  #AuxiliarySpriteCache_LowVram, recCachedTileDestination(a5)
    move.w  #AuxiliarySpriteCache_LowTileBase, recTileAttributes(a5)
    btst  #MgvBehavLo_Palette1Bit, Mgv_BehavFlagsLow(a5)
    beq.w  MeleeGrabEnemyVariant_InitializeTileAndAggression
MeleeGrabEnemyVariant_InitializeTileAndAggression:
    move.w  recTileAttributes(a5), d0
    or.w  MeleeGrabEnemyVariant_SceneTileAttributes.w, d0
    move.w  d0, recTileAttributes(a5)
    move.w  MeleeGrabEnemyVariant_AggressionReserve(a5), MeleeGrabEnemyVariant_AggressionBudget(a5)
    move.b  RandomState.w, d0
    andi.w  #0x3, d0
    addq.w  #0x6, d0
    move.w  d0, MeleeGrabEnemyVariant_SharedHitDelay.w
    btst  #MgvBehav_RankFollowerBit, MeleeGrabEnemyVariant_VariantBehaviourFlags(a5)
    beq.opt  MeleeGrabEnemyVariant_InitializeSpawnOrMovement
    cmpi.w  #RunningRank_Level3, RunningRank.w
    bmi.opt  MeleeGrabEnemyVariant_InitializeSpawnOrMovement
    jsr  FindFreeRecord_D400.l
    bne.opt  MeleeGrabEnemyVariant_InitializeSpawnOrMovement
    move.w  #ObjectSelector_LinkedRisingFollower, recType(a0)
    move.w  a5, MeleeGrabEnemyVariant_FollowerOwnerRecord(a0)
    move.w  recScreenX(a5), recScreenX(a0)
    move.w  recScreenY(a5), recScreenY(a0)
MeleeGrabEnemyVariant_InitializeSpawnOrMovement:
    btst  #MgvBehavLo_SpawnAboveBit, Mgv_BehavFlagsLow(a5)
    bne.opt  MeleeGrabEnemyVariant_EnterSpawnFromAbove
    move.w  #0x10, d1
    jsr  MapCollision_SettleVerticalAtYOffset.l
    beq.w  MeleeGrabEnemyVariant_ResetTimersAndEnterIdle
    bra.w  MeleeGrabEnemyVariant_ResetAfterCollision
MeleeGrabEnemyVariant_EnterSpawnFromAbove:
    move.w  #MeleeGrabEnemyVariant_Phase_SpawnFromAbove, MeleeGrabEnemyVariant_LifecyclePhase(a5)
    move.w  #RecControl_Hidden, recRenderState(a5)
    move.w  RandomState.w, d0
    andi.w  #0x1, d0
    move.w  d0, Mgv_SpawnSolidRows(a5)
    move.w  #0xA0, recScreenY(a5)
    rts
/* Ground then wall query; the wall result supplies unchecked D4=4/8/12/16/20.
 * Vitality selection includes the shared P1 fallback with no active player.
 * Toward chooses right on X equality; Away chooses left. */
MeleeGrabEnemyVariant_WalkTowardTarget:
    jsr  MapCollision_SettleOnGround.l
    jsr  MapCollision_SettleVerticalAtPlus16.l
    beq.w  MeleeGrabEnemyVariant_SelectPostCollisionRecovery
    jsr  PickTargetPlayerByVitality.l
    move.w  recScreenX(a0), d0
    cmp.w  recScreenX(a5), d0
    bmi.w  MeleeGrabEnemyVariant_SelectLeftWalkStep
    bra.opt  MeleeGrabEnemyVariant_SelectRightWalkStep
MeleeGrabEnemyVariant_WalkAwayFromTarget:
    jsr  MapCollision_SettleOnGround.l
    jsr  MapCollision_SettleVerticalAtPlus16.l
    beq.w  MeleeGrabEnemyVariant_SelectPostCollisionRecovery
    jsr  PickTargetPlayerByVitality.l
    move.w  recScreenX(a0), d0
    cmp.w  recScreenX(a5), d0
    bmi.opt  MeleeGrabEnemyVariant_SelectRightWalkStep
    bra.w  MeleeGrabEnemyVariant_SelectLeftWalkStep
MeleeGrabEnemyVariant_WalkRightAggressive:
    subq.w  #0x3, MeleeGrabEnemyVariant_AggressionBudget(a5)
    bra.opt  MeleeGrabEnemyVariant_WalkRight
MeleeGrabEnemyVariant_WalkRightAndShoot:
    move.w  MeleeGrabEnemyVariant_ActionCounter(a5), d0
    andi.w  #0x7, d0
    bne.opt  MeleeGrabEnemyVariant_WalkRight
    move.w  #0xFFFF, d2
    move.w  #0xFFFF, d3
    move.l  #AppearanceScript_SmallParticlePal3, d5
    jsr  MeleeGrabEnemyVariant_SpawnProjectileAtOffset(pc)
    vanilla_nop
/* Aggressive entries spend three before probes; shooting entries emit every
 * eighth counter tick before probes. Ground nonzero -> recovery selection.
 * A wall miss goes straight to Idle on the right, random recovery on the left.
 * Wall D3>=32 (N-only CMP) spends one and selects a table row; lower returns.
 * Equal selected phase keeps facing, mapping and velocity, then reacts. */
MeleeGrabEnemyVariant_WalkRight:
    jsr  MapCollision_SettleOnGround.l
    bne.w  MeleeGrabEnemyVariant_EnterKnockbackRecoverySelection
    jsr  MapCollision_SettleVerticalAtPlus16.l
    beq.w  MeleeGrabEnemyVariant_ResetTimersAndEnterIdle
    cmpi.w  #0x20, d3
    bpl.opt  MeleeGrabEnemyVariant_RightWalkCollisionPenalty
    rts
MeleeGrabEnemyVariant_RightWalkCollisionPenalty:
    subq.w  #0x1, MeleeGrabEnemyVariant_AggressionBudget(a5)
MeleeGrabEnemyVariant_SelectRightWalkStep:
    subq.w  #0x4, d4
    move.w  d4, d5
    asr.w  #0x1, d5
    .if GH_OPTIMIZE
    move.w  MeleeGrabEnemyVariant_WalkRightNextPhaseTable(pc, d5.w), d0
    .else
    movea.l  #MeleeGrabEnemyVariant_WalkRightNextPhaseTable, a0
    move.w  (a0, d5.w), d0
    .endif
    cmp.w  MeleeGrabEnemyVariant_LifecyclePhase(a5), d0
    beq.w  MeleeGrabEnemyVariant_DispatchDistanceReaction
    andi.w  #VDP_TileHFlipClearMask, recTileAttributes(a5)
    move.w  d0, MeleeGrabEnemyVariant_LifecyclePhase(a5)
    .if GH_OPTIMIZE
    move.l  MeleeGrabEnemyVariant_WalkRightAnimations(pc, d4.w), recMappingFrame(a5)
    move.l  MeleeGrabEnemyVariant_WalkRightVelocities(pc, d4.w), recMotionX(a5)
    .else
    movea.l  #MeleeGrabEnemyVariant_WalkRightAnimations, a0
    move.l  (a0, d4.w), recMappingFrame(a5)
    movea.l  #MeleeGrabEnemyVariant_WalkRightVelocities, a0
    move.l  (a0, d4.w), recMotionX(a5)
    .endif
    bra.w  MeleeGrabEnemyVariant_DispatchDistanceReaction

/* Parallel mapping/16.16 velocity/phase rows indexed by (wall D4-4).
 * Timer is not reset when a row changes. Left row order differs from right. */
MeleeGrabEnemyVariant_WalkRightAnimations:
    .4byte  MeleeGrabEnemyVariant_WalkNeutralMappingAnimation /* speed step 0 */
    .4byte  MeleeGrabEnemyVariant_WalkSlowMappingAnimation /* speed step 1 */
    .4byte  MeleeGrabEnemyVariant_WalkContactTransitionMappingAnimation /* speed step 2 */
    .4byte  MeleeGrabEnemyVariant_WalkNeutralMappingAnimation /* speed step 3 */
    .4byte  MeleeGrabEnemyVariant_WalkNeutralMappingAnimation /* speed step 4 */

MeleeGrabEnemyVariant_WalkRightVelocities:
    .4byte  0x00018000 /* +1.500 px/frame */
    .4byte  0x00008000 /* +0.500 px/frame */
    .4byte  0x0001E000 /* +1.875 px/frame */
    .4byte  0x00014000 /* +1.250 px/frame */
    .4byte  0x0001A000 /* +1.625 px/frame */

MeleeGrabEnemyVariant_WalkRightNextPhaseTable:
    .2byte  MeleeGrabEnemyVariant_Phase_WalkRight /* speed step 0 */
    .2byte  0x0014 /* speed step 1 */
    .2byte  0x001C /* speed step 2 */
    .2byte  0x0024 /* speed step 3 */
    .2byte  0x002C /* speed step 4 */

MeleeGrabEnemyVariant_WalkLeftAggressive:
    subq.w  #0x3, MeleeGrabEnemyVariant_AggressionBudget(a5)
    bra.opt  MeleeGrabEnemyVariant_WalkLeft
MeleeGrabEnemyVariant_WalkLeftAndShoot:
    move.w  MeleeGrabEnemyVariant_ActionCounter(a5), d0
    andi.w  #0x7, d0
    bne.opt  MeleeGrabEnemyVariant_WalkLeft
    move.w  #0x1, d2
    move.w  #0xFFFF, d3
    move.l  #AppearanceScript_SmallParticlePal3, d5
    jsr  MeleeGrabEnemyVariant_SpawnProjectileAtOffset(pc)
    vanilla_nop
MeleeGrabEnemyVariant_WalkLeft:
    jsr  MapCollision_SettleOnGround.l
    bne.w  MeleeGrabEnemyVariant_EnterKnockbackRecoverySelection
    jsr  MapCollision_SettleVerticalAtPlus16.l
    beq.w  MeleeGrabEnemyVariant_SelectPostCollisionRecovery
    cmpi.w  #0x20, d3
    bpl.opt  MeleeGrabEnemyVariant_LeftWalkCollisionPenalty
    rts
MeleeGrabEnemyVariant_LeftWalkCollisionPenalty:
    subq.w  #0x1, MeleeGrabEnemyVariant_AggressionBudget(a5)
MeleeGrabEnemyVariant_SelectLeftWalkStep:
    subq.w  #0x4, d4
    move.w  d4, d5
    asr.w  #0x1, d5
    .if GH_OPTIMIZE
    move.w  MeleeGrabEnemyVariant_WalkLeftNextPhaseTable(pc, d5.w), d0
    .else
    movea.l  #MeleeGrabEnemyVariant_WalkLeftNextPhaseTable, a0
    move.w  (a0, d5.w), d0
    .endif
    cmp.w  MeleeGrabEnemyVariant_LifecyclePhase(a5), d0
    beq.w  MeleeGrabEnemyVariant_DispatchDistanceReaction
    ori.w  #VDP_TileHFlip, recTileAttributes(a5)
    move.w  d0, MeleeGrabEnemyVariant_LifecyclePhase(a5)
    .if GH_OPTIMIZE
    move.l  MeleeGrabEnemyVariant_WalkLeftAnimations(pc, d4.w), recMappingFrame(a5)
    move.l  MeleeGrabEnemyVariant_WalkLeftVelocities(pc, d4.w), recMotionX(a5)
    .else
    movea.l  #MeleeGrabEnemyVariant_WalkLeftAnimations, a0
    move.l  (a0, d4.w), recMappingFrame(a5)
    movea.l  #MeleeGrabEnemyVariant_WalkLeftVelocities, a0
    move.l  (a0, d4.w), recMotionX(a5)
    .endif
    bra.w  MeleeGrabEnemyVariant_DispatchDistanceReaction

MeleeGrabEnemyVariant_WalkLeftAnimations:
    .4byte  MeleeGrabEnemyVariant_WalkNeutralMappingAnimation /* speed step 0 */
    .4byte  MeleeGrabEnemyVariant_WalkContactTransitionMappingAnimation /* speed step 1 */
    .4byte  MeleeGrabEnemyVariant_WalkSlowMappingAnimation /* speed step 2 */
    .4byte  MeleeGrabEnemyVariant_WalkNeutralMappingAnimation /* speed step 3 */
    .4byte  MeleeGrabEnemyVariant_WalkNeutralMappingAnimation /* speed step 4 */

MeleeGrabEnemyVariant_WalkLeftVelocities:
    .4byte  0xFFFE8000 /* -1.500 px/frame */
    .4byte  0xFFFE2000 /* -1.875 px/frame */
    .4byte  0xFFFF8000 /* -0.500 px/frame */
    .4byte  0xFFFE6000 /* -1.625 px/frame */
    .4byte  0xFFFEC000 /* -1.250 px/frame */

MeleeGrabEnemyVariant_WalkLeftNextPhaseTable:
    .2byte  MeleeGrabEnemyVariant_Phase_WalkLeft /* speed step 0 */
    .2byte  0x0010 /* speed step 1 */
    .2byte  0x0018 /* speed step 2 */
    .2byte  0x0020 /* speed step 3 */
    .2byte  0x0028 /* speed step 4 */

/* Direction selection falls through into a second ground/wall probe pair.
 * Slow column: |VX|=$E000, cost4, shot every16; middle: $18000/cost3;
 * other columns: $22000/cost2. Every successful tick tail-dispatches reaction.
 * Probe exits preserve motion until their selected recovery setup runs. */
MeleeGrabEnemyVariant_ChargeDirectionSelection:
    jsr  MapCollision_SettleOnGround.l
    jsr  MapCollision_SettleVerticalAtPlus16.l
    beq.w  MeleeGrabEnemyVariant_SelectPostCollisionRecovery
    jsr  PickTargetPlayerByVitality.l
    move.w  recScreenX(a0), d0
    cmp.w  recScreenX(a5), d0
    bmi.opt  MeleeGrabEnemyVariant_EnterChargeLeft
MeleeGrabEnemyVariant_EnterChargeRight:
    move.w  #MeleeGrabEnemyVariant_Phase_ChargeRight, MeleeGrabEnemyVariant_LifecyclePhase(a5)
    andi.w  #VDP_TileHFlipClearMask, recTileAttributes(a5)
MeleeGrabEnemyVariant_ChargeRight:
    jsr  MapCollision_SettleOnGround.l
    bne.w  MeleeGrabEnemyVariant_EnterKnockbackRecoverySelection
    jsr  MapCollision_SettleVerticalAtPlus16.l
    beq.w  MeleeGrabEnemyVariant_SelectPostCollisionRecovery
    cmpi.w  #0x8, d4
    beq.opt  MeleeGrabEnemyVariant_ChargeRight_FireStep
    cmpi.w  #0x10, d4
    beq.opt  MeleeGrabEnemyVariant_ChargeRight_AdvanceStep
    subq.w  #0x2, MeleeGrabEnemyVariant_AggressionBudget(a5)
    move.l  #0x22000, recMotionX(a5)
    bra.w  MeleeGrabEnemyVariant_DispatchDistanceReaction
MeleeGrabEnemyVariant_ChargeRight_FireStep:
    subq.w  #0x4, MeleeGrabEnemyVariant_AggressionBudget(a5)
    move.l  #0xE000, recMotionX(a5)
    move.w  MeleeGrabEnemyVariant_ActionCounter(a5), d0
    andi.w  #0xF, d0
    bne.w  MeleeGrabEnemyVariant_DispatchDistanceReaction
    move.w  #0xFFFF, d2
    move.w  #0x1, d3
    move.l  #AppearanceScript_ImpactFlashPal0, d5
    jsr  MeleeGrabEnemyVariant_SpawnProjectileAtOffset(pc)
    vanilla_nop
    bra.w  MeleeGrabEnemyVariant_DispatchDistanceReaction
MeleeGrabEnemyVariant_ChargeRight_AdvanceStep:
    subq.w  #0x3, MeleeGrabEnemyVariant_AggressionBudget(a5)
    move.l  #0x18000, recMotionX(a5)
    bra.w  MeleeGrabEnemyVariant_DispatchDistanceReaction
MeleeGrabEnemyVariant_EnterChargeLeft:
    move.w  #MeleeGrabEnemyVariant_Phase_ChargeLeft, MeleeGrabEnemyVariant_LifecyclePhase(a5)
    ori.w  #VDP_TileHFlip, recTileAttributes(a5)
MeleeGrabEnemyVariant_ChargeLeft:
    jsr  MapCollision_SettleOnGround.l
    bne.w  MeleeGrabEnemyVariant_EnterKnockbackRecoverySelection
    jsr  MapCollision_SettleVerticalAtPlus16.l
    beq.w  MeleeGrabEnemyVariant_SelectPostCollisionRecovery
    cmpi.w  #0xC, d4
    beq.opt  MeleeGrabEnemyVariant_ChargeLeft_FireStep
    cmpi.w  #0x14, d4
    beq.opt  MeleeGrabEnemyVariant_ChargeLeft_AdvanceStep
    subq.w  #0x2, MeleeGrabEnemyVariant_AggressionBudget(a5)
    move.l  #-0x22000, recMotionX(a5)
    bra.w  MeleeGrabEnemyVariant_DispatchDistanceReaction
MeleeGrabEnemyVariant_ChargeLeft_FireStep:
    subq.w  #0x4, MeleeGrabEnemyVariant_AggressionBudget(a5)
    move.l  #-0xE000, recMotionX(a5)
    move.w  MeleeGrabEnemyVariant_ActionCounter(a5), d0
    andi.w  #0xF, d0
    bne.w  MeleeGrabEnemyVariant_DispatchDistanceReaction
    move.w  #0x1, d2
    move.w  #0x1, d3
    move.l  #AppearanceScript_ImpactFlashPal0, d5
    jsr  MeleeGrabEnemyVariant_SpawnProjectileAtOffset(pc)
    vanilla_nop
    bra.w  MeleeGrabEnemyVariant_DispatchDistanceReaction
MeleeGrabEnemyVariant_ChargeLeft_AdvanceStep:
    subq.w  #0x3, MeleeGrabEnemyVariant_AggressionBudget(a5)
    move.l  #-0x18000, recMotionX(a5)
    bra.w  MeleeGrabEnemyVariant_DispatchDistanceReaction
/* No maintained incoming branch to this preparation tail. Preserve its
 * timer/vitality and map-dependent $10C/$110 machine contract. */
MeleeGrabEnemyVariant_UnrootedLandingSetup:
    move.l  #0x0, recMotionY(a5)
    ori.w  #VDP_TileHFlip, recTileAttributes(a5)
    move.l  #-0x28000, recMotionX(a5)
    subq.w  #0x1, MeleeGrabEnemyVariant_LandingSetupTimer(a5)
    bpl.opt  MeleeGrabEnemyVariant_LandingFromGround_CheckGround
    move.w  #0xFFFF, recVitality(a5)
    rts
MeleeGrabEnemyVariant_LandingFromGround_CheckGround:
    jsr  MapCollision_SettleOnGround.l
    beq.opt  MeleeGrabEnemyVariant_LandingFromGround_CheckWalls
MeleeGrabEnemyVariant_EnterLandingFromGround:
    move.w  #Mgv_Phase_GroundLanding, MeleeGrabEnemyVariant_LifecyclePhase(a5)
    move.l  #-0x60000, recMotionY(a5)
MeleeGrabEnemyVariant_LandingFromGround_CheckWalls:
    jsr  MapCollision_SettleVerticalAtPlus16.l
    bne.opt  MeleeGrabEnemyVariant_LandingFromGround_Return
MeleeGrabEnemyVariant_EnterLandingFromWall:
    move.w  #MeleeGrabEnemyVariant_Phase_LandingFromWall, MeleeGrabEnemyVariant_LifecyclePhase(a5)
MeleeGrabEnemyVariant_LandingFromGround_Return:
    rts
/* $10C resets VY=-2.5 EACH call, then ground/slope probes and $4000 gravity.
 * Advance only if those probes leave post-gravity VY nonnegative; without
 * a velocity-changing probe this state stays $10C, not a descending arc. */
MeleeGrabEnemyVariant_LandingFromGround:
    ori.w  #VDP_TileHFlip, recTileAttributes(a5)
    move.l  #-0x28000, recMotionY(a5)
    jsr  MapCollision_SettleOnGround.l
    jsr  MapCollision_ProbeDownwardSlope.l
    addi.l  #0x4000, recMotionY(a5)
    bmi.opt  MeleeGrabEnemyVariant_LandingFromGround_WaitForNonnegativeY
    addq.w  #0x4, MeleeGrabEnemyVariant_LifecyclePhase(a5)
MeleeGrabEnemyVariant_LandingFromGround_WaitForNonnegativeY:
    rts
/* $110 adds uncapped gravity, sets H and VX=-2.5, then ground/wall probes.
 * Wall contact selects $A8 regardless of VY sign. */
MeleeGrabEnemyVariant_LandingFromWall:
    addi.l  #0x4000, recMotionY(a5)
    ori.w  #VDP_TileHFlip, recTileAttributes(a5)
    move.l  #-0x28000, recMotionX(a5)
    jsr  MapCollision_SettleOnGround.l
    jsr  MapCollision_SettleVerticalAtPlus16.l
    beq.opt  MeleeGrabEnemyVariant_LandingFromWall_Return
MeleeGrabEnemyVariant_EnterThrowRecoveryFallFromWall:
    move.w  #Mgv_Phase_ThrowRecovFall2, MeleeGrabEnemyVariant_LifecyclePhase(a5)
MeleeGrabEnemyVariant_LandingFromWall_Return:
    rts
/* Ground/wall status is not a gate. Target above uses PRNG HIGH BYTE &7;
 * at/below uses upper WORD &7. Blocked Idle landing retries jump selection:
 * word &12 -> light at8/12, heavy at4, medium at0. */
MeleeGrabEnemyVariant_KnockbackRecoverySelection:
    jsr  MapCollision_SettleOnGround.l
    jsr  MapCollision_SettleVerticalAtPlus16.l
    jsr  PickTargetPlayerByVitality.l
    move.w  recScreenY(a0), d0
    cmp.w  recScreenY(a5), d0
    bpl.opt  MeleeGrabEnemyVariant_KnockbackRecoverySelection_TargetAtOrBelow
    move.b  RandomState.w, d0
    andi.w  #0x7, d0
    beq.opt  MeleeGrabEnemyVariant_KnockbackRecoverySelection_TryWalkAfterLanding
MeleeGrabEnemyVariant_KnockbackRecoverySelection_SelectJumpVariant:
    move.w  RandomState.w, d0
    andi.w  #0xC, d0
    cmpi.w  #0x8, d0
    bpl.w  MeleeGrabEnemyVariant_EnterKnockbackFlightLight
    cmpi.w  #0x4, d0
    beq.w  MeleeGrabEnemyVariant_EnterKnockbackFlightHeavy
    bra.w  MeleeGrabEnemyVariant_EnterKnockbackFlightMedium
MeleeGrabEnemyVariant_KnockbackRecoverySelection_TargetAtOrBelow:
    move.w  RandomState.w, d0
    andi.w  #0x7, d0
    beq.w  MeleeGrabEnemyVariant_EnterKnockbackFlightLight
MeleeGrabEnemyVariant_KnockbackRecoverySelection_TryWalkAfterLanding:
    bsr.w  MeleeGrabEnemyVariant_TryEnterIdleAfterLanding
    cmpi.w  #Mgv_Phase_KbRecovSel, MeleeGrabEnemyVariant_LifecyclePhase(a5)
    beq.opt  MeleeGrabEnemyVariant_KnockbackRecoverySelection_SelectJumpVariant
    rts
MeleeGrabEnemyVariant_AttackStanceWait:
    jsr  MapCollision_SettleVerticalAtPlus16.l
    beq.w  MeleeGrabEnemyVariant_ResetTimersAndEnterIdle
    subq.w  #0x1, MeleeGrabEnemyVariant_StanceTimer(a5)
    bmi.w  MeleeGrabEnemyVariant_ResetAfterCollision
    rts
/* $108: countdown before contact. Status bit5 makes +42 an unchecked partner;
 * follow its INTEGER VX sign with own VX +/-4, facing opposite that motion.
 * Positive partner VY -> $B8; zero/negative -> alignment frame and $BC. */
MeleeGrabEnemyVariant_CloseRangeAttack:
    subq.w  #0x1, Mgv_ContactDuration(a5)
    bmi.w  MeleeGrabEnemyVariant_CloseRangeAttack_ExpireAttack
    btst  #CollisionStatus_Damage2SubjectBit, recCollisionStatus(a5)
    beq.opt  MeleeGrabEnemyVariant_CloseRangeAttack_NoTargetCollision
    movea.w  MeleeGrabEnemyVariant_CollisionPartnerRecord(a5), a0
    bsr.opt  MeleeGrabEnemyVariant_AlignMotionToTarget
    move.w  recMotionY(a0), d0
    beq.opt  MeleeGrabEnemyVariant_CloseRangeAttack_AlignTargetVertical
    bmi.opt  MeleeGrabEnemyVariant_CloseRangeAttack_AlignTargetVertical
    bne.w  MeleeGrabEnemyVariant_EnterContactAttackRise
MeleeGrabEnemyVariant_EnterContactAttackRise:
    move.w  #Mgv_Phase_ContactAtkRise, MeleeGrabEnemyVariant_LifecyclePhase(a5)
    rts
MeleeGrabEnemyVariant_CloseRangeAttack_AlignTargetVertical:
    move.l  #MeleeGrabEnemyVariant_ContactAttackAlignmentMappingFrame, recMappingFrame(a5)
MeleeGrabEnemyVariant_EnterContactAttackFall:
    move.w  #Mgv_Phase_ContactAtkFall, MeleeGrabEnemyVariant_LifecyclePhase(a5)
    move.l  #RecBounds(0, 16, -8, 8), recPrimaryBoundsLocalTop(a5)
    move.b  #(1<<CollisionList2Bit|1<<CollisionList4Bit|1<<CollisionList6Bit), recCollisionMembership(a5)
    rts
MeleeGrabEnemyVariant_AlignMotionToTarget:
    move.w  recMotionX(a0), d0
    bpl.opt  MeleeGrabEnemyVariant_AlignMotionFacingRight
    andi.w  #VDP_TileHFlipClearMask, recTileAttributes(a5)
    move.l  #-0x40000, recMotionX(a5)
    rts
MeleeGrabEnemyVariant_AlignMotionFacingRight:
    ori.w  #VDP_TileHFlip, recTileAttributes(a5)
    move.l  #0x40000, recMotionX(a5)
MeleeGrabEnemyVariant_CloseRangeAttack_NoTargetCollision:
    rts
/* $B8 damages self when partner VY<0, or VY=0 with wrapped Y delta>=3.
 * $BC does so only for VY>0. Damage uses the saved vitality, not live vitality.
 * Neither continuation spends the $108 duration after contact selects it.
 * Otherwise wall miss enters Idle. VX brakes by $4000 without saturation;
 * nonzero motion emits every4 ticks, including a tick that crosses zero.
 * Stationary/no-contact restores the snapshot and resets; contact waits. */
MeleeGrabEnemyVariant_ContactAttackRise:
    btst  #CollisionStatus_Damage2SubjectBit, recCollisionStatus(a5)
    beq.opt  MeleeGrabEnemyVariant_ContactAttack_ContinueMotion
    movea.w  MeleeGrabEnemyVariant_CollisionPartnerRecord(a5), a0
    move.w  recMotionY(a0), d0
    bmi.w  MeleeGrabEnemyVariant_ApplyContactDamage
    bne.opt  MeleeGrabEnemyVariant_ContactAttack_ContinueMotion
    move.w  recScreenY(a0), d0
    sub.w  recScreenY(a5), d0
    bmi.opt  MeleeGrabEnemyVariant_ContactAttack_ContinueMotion
    cmpi.w  #0x3, d0
    bpl.w  MeleeGrabEnemyVariant_ApplyContactDamage
    bra.opt  MeleeGrabEnemyVariant_ContactAttack_ContinueMotion
MeleeGrabEnemyVariant_ContactAttackFall:
    btst  #CollisionStatus_Damage2SubjectBit, recCollisionStatus(a5)
    beq.opt  MeleeGrabEnemyVariant_ContactAttack_ContinueMotion
    movea.w  MeleeGrabEnemyVariant_CollisionPartnerRecord(a5), a0
    move.w  recMotionY(a0), d0
    beq.opt  MeleeGrabEnemyVariant_ContactAttack_ContinueMotion
    bmi.opt  MeleeGrabEnemyVariant_ContactAttack_ContinueMotion
    bra.w  MeleeGrabEnemyVariant_ApplyContactDamage
MeleeGrabEnemyVariant_ContactAttack_ContinueMotion:
    jsr  MapCollision_SettleVerticalAtPlus16.l
    beq.w  MeleeGrabEnemyVariant_ResetTimersAndEnterIdle
    move.l  recMotionX(a5), d0
    bmi.opt  MeleeGrabEnemyVariant_ContactAttack_AccelerateRight
    beq.opt  MeleeGrabEnemyVariant_ContactAttack_CheckStationary
    subi.l  #0x4000, recMotionX(a5)
    moveq  #-1, d1
    bra.opt  MeleeGrabEnemyVariant_ContactAttack_Fire
MeleeGrabEnemyVariant_ContactAttack_AccelerateRight:
    addi.l  #0x4000, recMotionX(a5)
    move.w  #0x1, d1
MeleeGrabEnemyVariant_ContactAttack_Fire:
    move.w  MeleeGrabEnemyVariant_ActionCounter(a5), d0
    andi.w  #0x3, d0
    bne.opt  MeleeGrabEnemyVariant_ContactAttack_Return
    move.w  RandomState.w, d3
    andi.w  #0x3, d3
    subq.w  #0x2, d3
    move.w  #0xFFFF, d2
    move.l  #AppearanceScript_SmallParticlePal3, d5
    jmp  MeleeGrabEnemyVariant_SpawnProjectileAtOffset(pc)
    vanilla_nop
MeleeGrabEnemyVariant_ContactAttack_Return:
    rts
MeleeGrabEnemyVariant_ContactAttack_CheckStationary:
    btst  #CollisionStatus_Damage2SubjectBit, recCollisionStatus(a5)
    bne.opt  MeleeGrabEnemyVariant_ContactAttack_Return
MeleeGrabEnemyVariant_CloseRangeAttack_ExpireAttack:
    move.w  Mgv_ContactVitalitySnap(a5), recVitality(a5)
    bra.w  MeleeGrabEnemyVariant_ResetAfterCollision
/* Direct cached frame, eight calls from installed timer7. Remaining3 swaps
 * the frame; underflow reloads aggression reserve before Walk/Charge reset. */
MeleeGrabEnemyVariant_HitRecovery:
    subq.w  #0x1, Mgv_HitRecoveryTimer(a5)
    bpl.opt  MeleeGrabEnemyVariant_HitRecovery_UpdateFlash
    move.w  MeleeGrabEnemyVariant_AggressionReserve(a5), MeleeGrabEnemyVariant_AggressionBudget(a5)
    bra.w  MeleeGrabEnemyVariant_ResetAfterCollision
MeleeGrabEnemyVariant_HitRecovery_UpdateFlash:
    cmpi.w  #0x3, Mgv_HitRecoveryTimer(a5)
    bne.opt  MeleeGrabEnemyVariant_HitRecovery_Return
    move.l  #MeleeGrabEnemyVariant_HitRecoveryFlashMappingFrame, recMappingFrame(a5)
MeleeGrabEnemyVariant_HitRecovery_Return:
    rts
/* Regular/slope decisions spend aggression every4 ticks BEFORE the timer.
 * Regular: Y in [-16,15] uses counter/frame; above uses budget12/PRNG &7;
 * below or exhausted uses PRNG &3. Slope: negative Y always dashes, otherwise
 * PRNG &3 selects dash on nonzero, Idle motion on zero. Keep N-only compares. */
MeleeGrabEnemyVariant_ApproachDecision:
    move.w  MeleeGrabEnemyVariant_ActionCounter(a5), d0
    andi.w  #0x3, d0
    bne.opt  MeleeGrabEnemyVariant_ApproachDecision_CheckDecisionTimer
    subq.w  #0x1, MeleeGrabEnemyVariant_AggressionBudget(a5)
    bmi.opt  MeleeGrabEnemyVariant_ApproachDecision_RandomAttackGate
MeleeGrabEnemyVariant_ApproachDecision_CheckDecisionTimer:
    subq.w  #0x1, Mgv_ApproachTimer(a5)
    bpl.opt  MeleeGrabEnemyVariant_ApproachDecision_WaitForDecisionTimer
    jsr  DeltaToNearerPlayer.l
    cmpi.w  #0xFFF0, d5
    bmi.opt  MeleeGrabEnemyVariant_ApproachDecision_TargetAboveBand
    cmpi.w  #0x10, d5
    bpl.opt  MeleeGrabEnemyVariant_ApproachDecision_RandomAttackGate
    move.w  MeleeGrabEnemyVariant_ActionCounter(a5), d0
    andi.w  #0x3, d0
    bne.w  MeleeGrabEnemyVariant_EnterDashEntry
    btst  #SceneFrame_ParityBit, SceneFrameCounter_LowByte.w
    bne.opt  MeleeGrabEnemyVariant_ApproachDecision_BeginWalk
    beq.w  MeleeGrabEnemyVariant_ProbeVerticalTransition
MeleeGrabEnemyVariant_ApproachDecision_TargetAboveBand:
    move.w  RandomState.w, d0
    andi.w  #0x7, d0
    beq.w  MeleeGrabEnemyVariant_EnterDashEntry
    cmpi.w  #0xC, MeleeGrabEnemyVariant_AggressionBudget(a5)
    bpl.w  MeleeGrabEnemyVariant_ProbeVerticalTransition
    bmi.opt  MeleeGrabEnemyVariant_ApproachDecision_BeginWalk
MeleeGrabEnemyVariant_ApproachDecision_RandomAttackGate:
    move.w  RandomState.w, d0
    andi.w  #0x3, d0
    beq.w  MeleeGrabEnemyVariant_EnterDashEntry
MeleeGrabEnemyVariant_ApproachDecision_BeginWalk:
    move.w  #0x20, Mgv_IdleActionTimer(a5)
    move.w  #0x0, MeleeGrabEnemyVariant_IdleCrouchTimer(a5)
    btst  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    bne.opt  MeleeGrabEnemyVariant_ApproachDecision_BeginWalkFacingLeft
    move.l  #0x8000, recMotionX(a5)
    bra.w  MeleeGrabEnemyVariant_EnterIdleStance
MeleeGrabEnemyVariant_ApproachDecision_BeginWalkFacingLeft:
    move.l  #-0x8000, recMotionX(a5)
    bra.w  MeleeGrabEnemyVariant_EnterIdleStance
MeleeGrabEnemyVariant_ApproachDecision_WaitForDecisionTimer:
    rts
/* Ground(-8), then vertical(-16); miss -> Idle. Select actual vitality target,
 * face toward integer X (equality right), VX=+/-$12000, phase $D8/ED00.
 * Slope entry uses slope(-16), miss -> Idle motion, phase $11C/EF00 on hit. */
MeleeGrabEnemyVariant_DashEntry:
    moveq  #-8, d1
    jsr  MapCollision_SettleOnGroundAtYOffset.l
    jsr  MapCollision_SettleVerticalAtMinus16.l
    beq.w  MeleeGrabEnemyVariant_ResetTimersAndEnterIdle
    jsr  PickTargetPlayerByVitality.l
    move.w  recScreenX(a0), d0
    cmp.w  recScreenX(a5), d0
    bmi.opt  MeleeGrabEnemyVariant_DashEntry_FaceTargetLeft
    bclr  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    move.l  #0x12000, recMotionX(a5)
    bra.opt  MeleeGrabEnemyVariant_EnterDashRecovery
MeleeGrabEnemyVariant_DashEntry_FaceTargetLeft:
    bset  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    move.l  #-0x12000, recMotionX(a5)
MeleeGrabEnemyVariant_EnterDashRecovery:
    move.w  #MeleeGrabEnemyVariant_Phase_DashRecovery, MeleeGrabEnemyVariant_LifecyclePhase(a5)
    move.w  #RecControl_RenderMovingTimedPackedCamera, recRenderState(a5)
    move.l  #MeleeGrabEnemyVariant_DashEntryMappingAnimation, recMappingFrame(a5)
    move.w  #0x0, recWordMappingTimer(a5)
    rts
/* Save FIRST ground D3 across the second query. Regular miss -> Idle;
 * class0 -> coarse reaction; other classes use target Y/budget12/PRNG &3.
 * Slope miss -> Idle motion; class0 tests distance<16 (N-only sentinel passes)
 * for strike; other classes keep dashing only above target with budget>=0. */
MeleeGrabEnemyVariant_DashRecovery:
    moveq  #-8, d1
    jsr  MapCollision_SettleOnGroundAtYOffset.l
    move.w  d3, Mgv_DashGroundClass(a5)
    jsr  MapCollision_SettleVerticalAtMinus16.l
    beq.w  MeleeGrabEnemyVariant_ResetTimersAndEnterIdle
    move.w  Mgv_DashGroundClass(a5), d0
    beq.w  MeleeGrabEnemyVariant_DispatchSlopeReaction
    jsr  PickTargetPlayerByVitality.l
    move.w  recScreenY(a0), d0
    cmp.w  recScreenY(a5), d0
    bpl.opt  MeleeGrabEnemyVariant_DashRecovery_TargetAtOrBelow
    cmpi.w  #0xC, MeleeGrabEnemyVariant_AggressionBudget(a5)
    bpl.w  MeleeGrabEnemyVariant_ProbeVerticalTransition
    bmi.opt  MeleeGrabEnemyVariant_DashRecovery_BeginWalkRecovery
MeleeGrabEnemyVariant_DashRecovery_TargetAtOrBelow:
    move.w  RandomState.w, d0
    andi.w  #0x3, d0
    beq.w  MeleeGrabEnemyVariant_ProbeVerticalTransition
MeleeGrabEnemyVariant_DashRecovery_BeginWalkRecovery:
    move.w  #0x20, Mgv_IdleActionTimer(a5)
    move.w  #0x0, MeleeGrabEnemyVariant_IdleCrouchTimer(a5)
    btst  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    bne.opt  MeleeGrabEnemyVariant_DashRecovery_ResumeWalkFacingLeft
    move.l  #0x8000, recMotionX(a5)
    bra.w  MeleeGrabEnemyVariant_EnterIdleStance
MeleeGrabEnemyVariant_DashRecovery_ResumeWalkFacingLeft:
    move.l  #-0x8000, recMotionX(a5)
    bra.w  MeleeGrabEnemyVariant_EnterIdleStance
    rts
MeleeGrabEnemyVariant_DashCompanionStrikeWait:
    subq.w  #0x1, MeleeGrabEnemyVariant_StrikeWaitTimer(a5)
    bmi.w  MeleeGrabEnemyVariant_EnterDashEntry
    cmpi.w  #0x8, MeleeGrabEnemyVariant_StrikeWaitTimer(a5)
    bne.opt  MeleeGrabEnemyVariant_DashCompanionStrikeWait_WaitForCompanionWindow
    move.w  #0x6, d7
    bra.w  MeleeGrabEnemyVariant_SpawnMeleeCompanion
MeleeGrabEnemyVariant_DashCompanionStrikeWait_WaitForCompanionWindow:
    rts
MeleeGrabEnemyVariant_SlopeApproachDecision:
    move.w  MeleeGrabEnemyVariant_ActionCounter(a5), d0
    andi.w  #0x3, d0
    bne.opt  MeleeGrabEnemyVariant_SlopeApproachDecision_CheckAttackWindow
    subq.w  #0x1, MeleeGrabEnemyVariant_AggressionBudget(a5)
    bmi.opt  MeleeGrabEnemyVariant_SlopeApproachDecision_ChooseWalkOrAttack
MeleeGrabEnemyVariant_SlopeApproachDecision_CheckAttackWindow:
    subq.w  #0x1, Mgv_ApproachTimer(a5)
    bpl.opt  MeleeGrabEnemyVariant_SlopeApproachDecision_WaitForTimer
    jsr  DeltaToNearerPlayer.l
    move.w  d5, d5
    bmi.w  MeleeGrabEnemyVariant_EnterSlopeDashEntry
    cmpi.w  #0x10, d5
    bpl.w  MeleeGrabEnemyVariant_SlopeApproachDecision_ChooseWalkOrAttack
MeleeGrabEnemyVariant_SlopeApproachDecision_ChooseWalkOrAttack:
    move.w  RandomState.w, d0
    andi.w  #0x3, d0
    bne.w  MeleeGrabEnemyVariant_EnterSlopeDashEntry
MeleeGrabEnemyVariant_EnterIdleWithFacingMotion:
    move.w  #0x20, Mgv_IdleActionTimer(a5)
    move.w  #0x0, MeleeGrabEnemyVariant_IdleCrouchTimer(a5)
    btst  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    bne.opt  MeleeGrabEnemyVariant_ResumeWalkFacingLeft
    move.l  #0x8000, recMotionX(a5)
    bra.w  MeleeGrabEnemyVariant_EnterIdleStance
MeleeGrabEnemyVariant_ResumeWalkFacingLeft:
    move.l  #-0x8000, recMotionX(a5)
    bra.w  MeleeGrabEnemyVariant_EnterIdleStance
MeleeGrabEnemyVariant_SlopeApproachDecision_WaitForTimer:
    rts
MeleeGrabEnemyVariant_SlopeDashEntry:
    moveq  #-8, d1
    jsr  MapCollision_SettleOnGroundAtYOffset.l
    move.w  #0xFFF0, d1
    jsr  MapCollision_ProbeDownwardSlope.l
    beq.opt  MeleeGrabEnemyVariant_EnterIdleWithFacingMotion
    jsr  PickTargetPlayerByVitality.l
    move.w  recScreenX(a0), d0
    cmp.w  recScreenX(a5), d0
    bmi.opt  MeleeGrabEnemyVariant_SlopeDashEntry_FaceTargetLeft
    bclr  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    move.l  #0x12000, recMotionX(a5)
    bra.opt  MeleeGrabEnemyVariant_EnterSlopeDashRecovery
MeleeGrabEnemyVariant_SlopeDashEntry_FaceTargetLeft:
    bset  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    move.l  #-0x12000, recMotionX(a5)
MeleeGrabEnemyVariant_EnterSlopeDashRecovery:
    move.w  #Mgv_Phase_SlopeDashRecov, MeleeGrabEnemyVariant_LifecyclePhase(a5)
    move.w  #RecControl_RenderMovingTimedPackedCameraCulled, recRenderState(a5)
    move.l  #MeleeGrabEnemyVariant_DashEntryMappingAnimation, recMappingFrame(a5)
    move.w  #0x0, recWordMappingTimer(a5)
    rts
MeleeGrabEnemyVariant_SlopeDashRecovery:
    moveq  #-8, d1
    jsr  MapCollision_SettleOnGroundAtYOffset.l
    move.w  d3, Mgv_DashGroundClass(a5)
    move.w  #0xFFF0, d1
    jsr  MapCollision_ProbeDownwardSlope.l
    beq.w  MeleeGrabEnemyVariant_EnterIdleWithFacingMotion
    move.w  Mgv_DashGroundClass(a5), d0
    beq.opt  MeleeGrabEnemyVariant_SlopeDashRecovery_CloseOnTarget
    jsr  PickTargetPlayerByVitality.l
    move.w  recScreenY(a0), d0
    cmp.w  recScreenY(a5), d0
    bpl.w  MeleeGrabEnemyVariant_EnterIdleWithFacingMotion
    move.w  MeleeGrabEnemyVariant_AggressionBudget(a5), d0
    bmi.w  MeleeGrabEnemyVariant_EnterIdleWithFacingMotion
    rts
MeleeGrabEnemyVariant_SlopeDashRecovery_CloseOnTarget:
    jsr  DeltaToNearerPlayer.l
    cmpi.w  #0x10, d0
    bmi.w  MeleeGrabEnemyVariant_EnterSlopeCompanionStrikeWait
    rts
MeleeGrabEnemyVariant_SlopeCompanionStrikeWait:
    subq.w  #0x1, MeleeGrabEnemyVariant_StrikeWaitTimer(a5)
    bmi.w  MeleeGrabEnemyVariant_EnterSlopeDashEntry
    cmpi.w  #0x8, MeleeGrabEnemyVariant_StrikeWaitTimer(a5)
    bne.opt  MeleeGrabEnemyVariant_SlopeCompanionStrikeWait_WaitForCompanionWindow
    move.w  #0x6, d7
    bra.w  MeleeGrabEnemyVariant_SpawnMeleeCompanion
MeleeGrabEnemyVariant_SlopeCompanionStrikeWait_WaitForCompanionWindow:
    rts
/* Side(-8), side, slope(-16). Slope hit enters Approach before gravity.
 * Otherwise uncapped $4000 gravity; at VY>=0 chance$30 selects Strike.
 * Failed chance enters $D0/landing mapping with recovery12 and cleared timers.
 * Strike checks nearest Y: below -24 -> Idle, otherwise recovery24 + hitbox24.
 * $D0 runs Idle in the SAME call, even on its timer-underflow transition. */
MeleeGrabEnemyVariant_KnockbackFlight:
    move.w  #0xFFF8, d1
    jsr  MapCollision_SettleSideEdgesAtYOffset.l
    jsr  MapCollision_SettleSideEdges.l
    move.w  #0xFFF0, d1
    jsr  MapCollision_ProbeDownwardSlope.l
    bne.w  MeleeGrabEnemyVariant_EnterApproachDecision
    addi.l  #0x4000, recMotionY(a5)
    bmi.opt  MeleeGrabEnemyVariant_KnockbackFlight_AirborneWait
    move.w  #0x30, d6
    bsr.w  MeleeGrabEnemy_RollReactionChance
    bcc.opt  MeleeGrabEnemyVariant_KnockbackStrike
    bsr.w  MeleeGrabEnemyVariant_ResetTimersAndEnterIdle
    move.l  #MeleeGrabEnemyVariant_KnockbackLandingMappingAnimation, recMappingFrame(a5)
MeleeGrabEnemyVariant_EnterKnockbackStrikeRecoveryFromFlight:
    move.w  #Mgv_Phase_KbStrikeRecov, MeleeGrabEnemyVariant_LifecyclePhase(a5)
    move.w  #0xC, MeleeGrabEnemyVariant_StrikeRecoveryTimer(a5)
MeleeGrabEnemyVariant_KnockbackFlight_AirborneWait:
    rts
MeleeGrabEnemyVariant_KnockbackStrike:
    jsr  DeltaToNearerPlayer.l
    move.w  d5, d5
    bpl.opt  MeleeGrabEnemyVariant_EnterKnockbackStrikeRecovery
    cmpi.w  #0xFFE8, d5
    bmi.w  MeleeGrabEnemyVariant_ResetTimersAndEnterIdle
MeleeGrabEnemyVariant_EnterKnockbackStrikeRecovery:
    move.w  #Mgv_Phase_KbStrikeRecov, MeleeGrabEnemyVariant_LifecyclePhase(a5)
    move.l  #MeleeGrabEnemyVariant_KnockbackStrikeMappingAnimation, recMappingFrame(a5)
    move.w  #0x0, recWordMappingTimer(a5)
    move.w  #0x0, MeleeGrabEnemyVariant_TimerOrOffsetX(a5)
    move.w  #0x10, Mgv_ActionTimerOrLink(a5)
    move.w  #0x18, MeleeGrabEnemyVariant_StrikeRecoveryTimer(a5)
    move.w  #0x18, d7
    bra.w  MeleeGrabEnemyVariant_SpawnMeleeCompanion
MeleeGrabEnemyVariant_KnockbackStrikeRecovery:
    subq.w  #0x1, MeleeGrabEnemyVariant_StrikeRecoveryTimer(a5)
    bpl.opt  MeleeGrabEnemyVariant_IdleStance
MeleeGrabEnemyVariant_EnterIdleAfterKnockback:
    move.w  #MeleeGrabEnemyVariant_Phase_IdleStance, MeleeGrabEnemyVariant_LifecyclePhase(a5)
    move.l  #MeleeGrabEnemyVariant_KnockbackRecoveryMappingAnimation, recMappingFrame(a5)
    move.w  #0x0, recWordMappingTimer(a5)
/* Gravity adds $4000 only below +6 (N-only), allowing one-step overshoot.
 * First timer underflow can roll a vertical transition; second can crouch on
 * a wall hit. Crouch drops +58 without retiring the child or unlinking +40/+42.
 * The two timers keep wrapping after underflow; neither is a one-shot latch. */
MeleeGrabEnemyVariant_IdleStance:
    move.l  recMotionY(a5), d0
    bmi.opt  MeleeGrabEnemyVariant_IdleStance_ApplyGravity
    cmpi.l  #0x60000, d0
    bpl.opt  MeleeGrabEnemyVariant_IdleStance_CollisionProbe
MeleeGrabEnemyVariant_IdleStance_ApplyGravity:
    addi.l  #0x4000, d0
    move.l  d0, recMotionY(a5)
MeleeGrabEnemyVariant_IdleStance_CollisionProbe:
    moveq  #-8, d1
    jsr  MapCollision_SettleSideEdgesAtYOffset.l
    jsr  MapCollision_SettleSideEdges.l
    subq.w  #0x1, Mgv_IdleActionTimer(a5)
    bpl.opt  MeleeGrabEnemyVariant_IdleStance_CrouchCountdown
    move.w  #0x84, d6
    bsr.w  MeleeGrabEnemy_RollReactionChance
    bcs.opt  MeleeGrabEnemyVariant_IdleStance_CrouchCountdown
    jsr  MapCollision_SettleVerticalAtMinus16.l
    bne.w  MeleeGrabEnemyVariant_EnterApproachDecision
MeleeGrabEnemyVariant_IdleStance_CrouchCountdown:
    subq.w  #0x1, MeleeGrabEnemyVariant_IdleCrouchTimer(a5)
    bpl.opt  MeleeGrabEnemyVariant_IdleStance_WaitAfterCrouchCheck
    jsr  MapCollision_SettleVerticalAtPlus16.l
    beq.opt  MeleeGrabEnemyVariant_IdleStance_WaitAfterCrouchCheck
MeleeGrabEnemyVariant_EnterCrouchedIdle:
    move.w  #MeleeGrabEnemyVariant_Phase_CrouchedIdle, MeleeGrabEnemyVariant_LifecyclePhase(a5)
    move.w  #0x8, MeleeGrabEnemyVariant_IdleCrouchTimer(a5)
    move.l  #MeleeGrabEnemyVariant_IdleCrouchMappingAnimation, recMappingFrame(a5)
    move.w  #0x0, recWordMappingTimer(a5)
    move.l  #0x0, recMotionX(a5)
    move.w  #0x0, MeleeGrabEnemyVariant_LinkedHitboxRecord(a5)
    move.l  #RecBounds(0, 16, -8, 8), recPrimaryBoundsLocalTop(a5)
    move.b  #(1<<CollisionList2Bit|1<<CollisionList4Bit|1<<CollisionList6Bit), recCollisionMembership(a5)
    andi.b  #~MeleeGrabStatus_ProfileMask&0xFF, MeleeGrabEnemyVariant_StatusFlags(a5)
MeleeGrabEnemyVariant_IdleStance_WaitAfterCrouchCheck:
    rts
MeleeGrabEnemyVariant_CrouchedIdle:
    jsr  MapCollision_SettleVerticalAtPlus16.l
    beq.w  MeleeGrabEnemyVariant_ResetTimersAndEnterIdle
    subq.w  #0x1, MeleeGrabEnemyVariant_IdleCrouchTimer(a5)
    bmi.w  MeleeGrabEnemyVariant_ResolveWallCollision
    rts
/* Side(-8), side, slope(-16) queries precede UNCAPPED $4000 gravity.
 * Transition to Idle is based on post-gravity VY sign, not slope-query Z.
 * The helper clears both timers; then +48=40 and flags OR $17. X survives. */
MeleeGrabEnemyVariant_AirborneDamageRecovery:
    move.w  #0xFFF8, d1
    jsr  MapCollision_SettleSideEdgesAtYOffset.l
    jsr  MapCollision_SettleSideEdges.l
    move.w  #0xFFF0, d1
    jsr  MapCollision_ProbeDownwardSlope.l
    addi.l  #0x4000, recMotionY(a5)
    bmi.opt  MeleeGrabEnemyVariant_AirborneDamageRecovery_AirborneWait
    bsr.w  MeleeGrabEnemyVariant_ResetTimersAndEnterIdle
    move.w  #0x28, Mgv_ActionTimerOrLink(a5)
    ori.b  #(1<<MeleeGrabStatus_IgnoreHitRecoilBit|1<<MeleeGrabStatus_NoAggressionBit|1<<MeleeGrabStatus_NoGrabBit|1<<MeleeGrabStatus_HoldActionBit), MeleeGrabEnemyVariant_StatusFlags(a5)
MeleeGrabEnemyVariant_AirborneDamageRecovery_AirborneWait:
    rts
/* Ground first, then $4000 gravity below +6 (one-step overshoot retained).
 * Only nonnegative post-gravity VY probes walls. Three contacts consume the
 * initial bounce count2: two VY=-2 bounces, then default stance on underflow. */
MeleeGrabEnemyVariant_LeapFromIdle:
    jsr  MapCollision_SettleOnGround.l
    move.l  recMotionY(a5), d0
    bmi.opt  MeleeGrabEnemyVariant_LeapFromIdle_ApplyGravity
    cmpi.l  #0x60000, d0
    bpl.opt  MeleeGrabEnemyVariant_LeapFromIdle_GroundContactProbe
MeleeGrabEnemyVariant_LeapFromIdle_ApplyGravity:
    addi.l  #0x4000, d0
    move.l  d0, recMotionY(a5)
MeleeGrabEnemyVariant_LeapFromIdle_GroundContactProbe:
    btst  #0x7, recMotionY(a5)
    bne.opt  MeleeGrabEnemyVariant_LeapFromIdle_LandingWait
    jsr  MapCollision_SettleVerticalAtPlus16.l
    beq.opt  MeleeGrabEnemyVariant_LeapFromIdle_LandingWait
    subq.w  #0x1, MeleeGrabEnemyVariant_IdleLeapBounceCount(a5)
    bmi.w  MeleeGrabEnemyVariant_EnterAttackStanceDefault
    move.l  #-0x20000, recMotionY(a5)
MeleeGrabEnemyVariant_LeapFromIdle_LandingWait:
    rts
/* $34: initial timer50 needs 51 calls; $38 then aims for 17 calls. Profile
 * selection preserves the vitality-selected A0 across the wall query. Miss
 * enters Idle before any aim/shot. Standard $90 or alternate $91 cached pose
 * tables feed shared facing/muzzle construction; full CE00 still advances. */
MeleeGrabEnemyVariant_AimedShotWindup:
    subq.w  #0x1, MeleeGrabEnemyVariant_AimTimer(a5)
    bpl.opt  MeleeGrabEnemyVariant_AimedShotWindup_AimWindupWait
    addq.w  #0x4, MeleeGrabEnemyVariant_LifecyclePhase(a5)
    move.w  #0x10, MeleeGrabEnemyVariant_AimTimer(a5)
MeleeGrabEnemyVariant_AimedShotWindup_AimWindupWait:
    rts
MeleeGrabEnemyVariant_AimedShotAim:
    move.w  #RecControl_RenderMovingPacked|RecControl_CameraLinked, recRenderState(a5)
    bsr.w  MeleeGrabEnemyVariant_SelectProjectileProfile
    cmpi.w  #MeleeGrabEnemyVariant_Phase_AimedShotAim, MeleeGrabEnemyVariant_LifecyclePhase(a5)
    bne.opt  MeleeGrabEnemyVariant_AimedShotAim_AlreadyAdvanced
    subq.w  #0x1, MeleeGrabEnemyVariant_AimTimer(a5)
    bmi.opt  MeleeGrabEnemyVariant_AimedShotAim_AimPhaseComplete
    jmp  TargetingLaunchSupport_FaceTarget.l
MeleeGrabEnemyVariant_AimedShotAim_AimPhaseComplete:
    addq.w  #0x4, MeleeGrabEnemyVariant_LifecyclePhase(a5)
    move.w  #0x10, MeleeGrabEnemyVariant_AimTimer(a5)
    jmp  TargetingLaunchSupport_AimAndPlaceAtMuzzle.l
MeleeGrabEnemyVariant_AimedShotAim_AlreadyAdvanced:
    rts
MeleeGrabEnemyVariant_AimedShotRecovery:
    subq.w  #0x1, MeleeGrabEnemyVariant_AimTimer(a5)
    bmi.w  MeleeGrabEnemyVariant_ResolveWallCollision
    rts
/* LongReach $90 cached poses: initial timer30, shot on call31, then 17 calls
 * before DashEntry. Unlike $38, no profile wall query gates this shot. */
MeleeGrabEnemyVariant_GrabAimedShot:
    jsr  PickTargetPlayerByVitality.l
    move.w  #0x90, d7
    movea.l  #TargetingLaunchSupport_LongReachCachedDirectionPoses, a1
    movea.l  #TargetingLaunchSupport_LongReachMuzzleOffsets, a2
    subq.w  #0x1, MeleeGrabEnemyVariant_AimTimer(a5)
    bmi.opt  MeleeGrabEnemyVariant_GrabAimedShot_AimPhaseComplete
    jmp  TargetingLaunchSupport_FaceTarget.l
MeleeGrabEnemyVariant_GrabAimedShot_AimPhaseComplete:
    addq.w  #0x4, MeleeGrabEnemyVariant_LifecyclePhase(a5)
    move.w  #0x10, MeleeGrabEnemyVariant_AimTimer(a5)
    jmp  TargetingLaunchSupport_AimAndPlaceAtMuzzle.l
MeleeGrabEnemyVariant_GrabAimedShotRecovery:
    subq.w  #0x1, MeleeGrabEnemyVariant_AimTimer(a5)
    bmi.w  MeleeGrabEnemyVariant_EnterDashEntry
    rts
MeleeGrabEnemyVariant_CompanionStrikeWait:
    subq.w  #0x1, MeleeGrabEnemyVariant_StrikeWaitTimer(a5)
    bmi.w  MeleeGrabEnemyVariant_ResolveWallCollision
    cmpi.w  #0x8, MeleeGrabEnemyVariant_StrikeWaitTimer(a5)
    bne.opt  MeleeGrabEnemyVariant_CompanionStrikeWait_CompanionSpawnWait
    move.w  #0x6, d7
    bra.w  MeleeGrabEnemyVariant_SpawnMeleeCompanion
MeleeGrabEnemyVariant_CompanionStrikeWait_CompanionSpawnWait:
    rts
/* Wall miss -> Idle before timer. Underflow queues $B9, spends8 aggression,
 * chance$10 sets projectile variant1/full bounds or variant0/retained bounds.
 * Facing chooses phase+4/negative VX or phase+8/positive VX at speed6.5;
 * attempt hitbox regardless of pool availability. */
MeleeGrabEnemyVariant_BeamLunge:
    jsr  MapCollision_SettleVerticalAtPlus16.l
    beq.w  MeleeGrabEnemyVariant_ResetTimersAndEnterIdle
    subq.w  #0x1, MeleeGrabEnemyVariant_BeamWaitTimer(a5)
    bpl.w  MeleeGrabEnemyVariant_BeamLunge_LungeTimerWait
    move.b  #0xB9, d0
    jsr  SoundCommandQueue_Enqueue.l
    move.w  #0x0, recWordMappingTimer(a5)
    subi.w  #0x8, MeleeGrabEnemyVariant_AggressionBudget(a5)
    move.w  #0x10, d6
    bsr.w  MeleeGrabEnemy_RollReactionChance
    bcs.opt  MeleeGrabEnemyVariant_BeamLunge_AlternateLungePose
    move.l  #RecBounds(-12, 16, -8, 8), recPrimaryBoundsLocalTop(a5)
    move.b  #(1<<CollisionList2Bit|1<<CollisionList4Bit|1<<CollisionList6Bit), recCollisionMembership(a5)
    move.l  #MeleeGrabEnemyVariant_BeamLungePrimaryMappingAnimation, recMappingFrame(a5)
    move.w  #MgvLunge_Heavy, MeleeGrabEnemyVariant_LungeProjectileVariant(a5)
    bra.opt  MeleeGrabEnemyVariant_BeamLunge_SelectLungeDirection
MeleeGrabEnemyVariant_BeamLunge_AlternateLungePose:
    move.l  #MeleeGrabEnemyVariant_BeamLungeAlternateMappingAnimation, recMappingFrame(a5)
    move.w  #MgvLunge_Light, MeleeGrabEnemyVariant_LungeProjectileVariant(a5)
MeleeGrabEnemyVariant_BeamLunge_SelectLungeDirection:
    move.w  recTileAttributes(a5), d0
    andi.w  #VDP_TileHFlip, d0
    beq.opt  MeleeGrabEnemyVariant_BeamLunge_LungeRight
    move.l  #-0x68000, recMotionX(a5)
    addq.w  #0x4, MeleeGrabEnemyVariant_LifecyclePhase(a5)
    move.w  #0xFFF0, d7
    bra.w  MeleeGrabEnemyVariant_SpawnAlternateMeleeCompanion
    rts
MeleeGrabEnemyVariant_BeamLunge_LungeRight:
    move.l  #0x68000, recMotionX(a5)
    addq.w  #0x8, MeleeGrabEnemyVariant_LifecyclePhase(a5)
    move.w  #0x10, d7
    bra.w  MeleeGrabEnemyVariant_SpawnAlternateMeleeCompanion
MeleeGrabEnemyVariant_BeamLunge_LungeTimerWait:
    rts
/* Negative-X phase brakes +$2000, exits at >=0; Positive-X brakes -$2000,
 * retains exact zero for one call and exits only on negative. Shots every4
 * precede ground/wall probes, using variant to choose the appearance script. */
MeleeGrabEnemyVariant_BeamLungeNegativeX:
    move.w  MeleeGrabEnemyVariant_ActionCounter(a5), d0
    andi.w  #0x3, d0
    bne.opt  MeleeGrabEnemyVariant_BeamLungeNegativeX_LungeBrakeRight
    move.w  #0x0, d2
    move.w  #0xFFFF, d3
    move.w  MeleeGrabEnemyVariant_LungeProjectileVariant(a5), d0
    beq.opt  MeleeGrabEnemyVariant_BeamLungeNegativeX_SelectLightProjectileScript
    move.l  #AppearanceScript_ImpactFlashPal0, d5
    bra.opt  MeleeGrabEnemyVariant_BeamLungeNegativeX_SpawnProjectile
MeleeGrabEnemyVariant_BeamLungeNegativeX_SelectLightProjectileScript:
    move.l  #AppearanceScript_SmokePuffPal3Large, d5
MeleeGrabEnemyVariant_BeamLungeNegativeX_SpawnProjectile:
    jsr  MeleeGrabEnemyVariant_SpawnProjectileAtOffset(pc)
    vanilla_nop
MeleeGrabEnemyVariant_BeamLungeNegativeX_LungeBrakeRight:
    jsr  MapCollision_SettleOnGround.l
    jsr  MapCollision_SettleVerticalAtPlus16.l
    beq.w  MeleeGrabEnemyVariant_ResetTimersAndEnterIdle
    addi.l  #0x2000, recMotionX(a5)
    bmi.opt  MeleeGrabEnemyVariant_BeamLungeNegativeX_RightMotionActive
    move.l  #0x0, recMotionX(a5)
    bra.w  MeleeGrabEnemyVariant_ResolveWallCollision
MeleeGrabEnemyVariant_BeamLungeNegativeX_RightMotionActive:
    rts
MeleeGrabEnemyVariant_BeamLungePositiveX:
    move.w  MeleeGrabEnemyVariant_ActionCounter(a5), d0
    andi.w  #0x3, d0
    bne.opt  MeleeGrabEnemyVariant_BeamLungePositiveX_LungeBrakeLeft
    move.w  #0x0, d2
    move.w  #0xFFFF, d3
    move.w  MeleeGrabEnemyVariant_LungeProjectileVariant(a5), d0
    beq.opt  MeleeGrabEnemyVariant_BeamLungePositiveX_SelectLightProjectileScript
    move.l  #AppearanceScript_ImpactFlashPal0, d5
    bra.opt  MeleeGrabEnemyVariant_BeamLungePositiveX_SpawnProjectile
MeleeGrabEnemyVariant_BeamLungePositiveX_SelectLightProjectileScript:
    move.l  #AppearanceScript_SmokePuffPal3Large, d5
MeleeGrabEnemyVariant_BeamLungePositiveX_SpawnProjectile:
    jsr  MeleeGrabEnemyVariant_SpawnProjectileAtOffset(pc)
    vanilla_nop
MeleeGrabEnemyVariant_BeamLungePositiveX_LungeBrakeLeft:
    jsr  MapCollision_SettleOnGround.l
    jsr  MapCollision_SettleVerticalAtPlus16.l
    beq.w  MeleeGrabEnemyVariant_ResetTimersAndEnterIdle
    subi.l  #0x2000, recMotionX(a5)
    bpl.opt  MeleeGrabEnemyVariant_BeamLungePositiveX_LeftMotionActive
    move.l  #0x0, recMotionX(a5)
    bra.w  MeleeGrabEnemyVariant_ResolveWallCollision
MeleeGrabEnemyVariant_BeamLungePositiveX_LeftMotionActive:
    rts
/* Initial timer64: exactly remaining36 (call28) attempts one $98 lob. Full
 * CE00 does not retry; call65 resumes through the wall-dependent reset. */
MeleeGrabEnemyVariant_LobShot:
    subq.w  #0x1, MeleeGrabEnemyVariant_LobTimer(a5)
    bmi.w  MeleeGrabEnemyVariant_ResolveWallCollision
    move.w  MeleeGrabEnemyVariant_LobTimer(a5), d0
    cmpi.w  #0x24, d0
    bne.opt  MeleeGrabEnemyVariant_LobShot_WaitForLobWindow
    jsr  PickTargetPlayerByVitality.l
    move.w  #0x98, d7
    bra.w  TargetingLaunchSupport_LobProjectile
MeleeGrabEnemyVariant_LobShot_WaitForLobWindow:
    rts
/* $F0 accepts only fixed P1/P2 +40 links. Invalid nonzero records retain
 * status (AND #$FF), lose their +42 link, then enter CompanionStrikeWait;
 * owner +40 survives. A valid player stops both records and attaches integer
 * XY; fractions survive. Input is stored in the HIGH snapshot byte, then the
 * same-call Hold compares its masked word and may spend the first change. */
MeleeGrabEnemyVariant_GrabEntry:
    move.l  #RecBounds(-12, 16, -8, 8), recPrimaryBoundsLocalTop(a5)
    move.b  #(1<<CollisionList2Bit|1<<CollisionList4Bit|1<<CollisionList6Bit), recCollisionMembership(a5)
    move.w  MeleeGrabEnemyVariant_GrabTargetRecord(a5), d0
    movea.w  d0, a0
    beq.opt  MeleeGrabEnemyVariant_GrabEntry_InvalidTarget
    cmpi.w  #Player1Record, d0
    beq.opt  MeleeGrabEnemyVariant_GrabEntry_AttachPlayer
    cmpi.w  #Player2Record, d0
    beq.opt  MeleeGrabEnemyVariant_GrabEntry_AttachPlayer
    andi.b  #CollisionStatus_KeepAll, recCollisionStatus(a0)
    move.w  #0x0, MeleeGrabEnemyVariant_CollisionPartnerRecord(a0)
MeleeGrabEnemyVariant_GrabEntry_InvalidTarget:
    bra.w  MeleeGrabEnemyVariant_EnterCompanionStrikeWait
MeleeGrabEnemyVariant_GrabEntry_AttachPlayer:
    moveq  #0, d0
    move.l  d0, recMotionX(a5)
    move.l  d0, recMotionY(a5)
    move.l  d0, recMotionX(a0)
    move.l  d0, recMotionY(a0)
    move.w  recScreenY(a5), recScreenY(a0)
    addi.w  #0x0, recScreenY(a0)
    move.w  recScreenX(a5), d0
    cmp.w  recScreenX(a0), d0
    bmi.opt  MeleeGrabEnemyVariant_GrabEntry_PositionPlayerRight
    bset  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    bset  #VDP_TileHFlipHighByteBit, recTileAttributes(a0)
    subi.w  #0x10, d0
    bra.opt  MeleeGrabEnemyVariant_GrabEntry_EnterHold
MeleeGrabEnemyVariant_GrabEntry_PositionPlayerRight:
    bclr  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    bclr  #VDP_TileHFlipHighByteBit, recTileAttributes(a0)
    addi.w  #0x10, d0
MeleeGrabEnemyVariant_GrabEntry_EnterHold:
    move.w  d0, recScreenX(a0)
    addq.w  #0x4, MeleeGrabEnemyVariant_LifecyclePhase(a5)
    move.w  #0x0, recWordMappingTimer(a5)
    move.l  #MeleeGrabEnemyVariant_GrabHoldMappingAnimation, recMappingFrame(a5)
    move.w  #RecControl_RenderMovingTimedPackedCamera, recRenderState(a5)
    move.w  #0x0, MeleeGrabEnemyVariant_HoldInputSnapshot(a5)
    move.b  playerHeldInput(a0), MeleeGrabEnemyVariant_HoldInputSnapshot(a5)
    .if GH_OPTIMIZE
    lea.l  MeleeGrabEnemyVariant_GrabStruggleLimitByDifficulty(pc), a0
    .else
    movea.l  #MeleeGrabEnemyVariant_GrabStruggleLimitByDifficulty, a0
    .endif
    move.w  DifficultySetting.w, d0
    move.w  (a0, d0.w), Mgv_HoldChangeBudget(a5)
/* $F4/$F8/$FC share one Hold: priority $70, policy2 or absent membership7
 * resets movement, with no explicit unlink. Only input & $7C changes consume
 * budget (8/16/20/24); stable input can hold indefinitely. If old budget=15,
 * a change tries one D400 FallingImpactBurst before decrement, preserving
 * input/target over allocation. Full pool still spends budget; no retry at14.
 * Child writes only selector, integer XY and Y motion; phase/X/fractions survive.
 * Underflow sets player Y=-4 and enters default stance without snapshot update.
 * Otherwise snapshot/policy/Y follow; X is not followed. Budget low bit1
 * selects integer Y-3 or Y+2, retaining fractions and both link roles. */
MeleeGrabEnemyVariant_GrabHold:
    move.b  #0x70, recRenderPriorityBucket(a5)
    movea.w  MeleeGrabEnemyVariant_GrabTargetRecord(a5), a0
    btst  #CollisionPolicy_IgnoreDamageBit, recCollisionPolicy(a0)
    bne.w  MeleeGrabEnemyVariant_ResetAfterCollision
    btst  #CollisionList0Bit, recCollisionMembership(a0)
    beq.w  MeleeGrabEnemyVariant_ResetAfterCollision
    move.b  playerHeldInput(a0), d0
    andi.w  #MeleeGrabEnemy_HoldInputChangeMask, d0
    cmp.w  MeleeGrabEnemyVariant_HoldInputSnapshot(a5), d0
    beq.opt  MeleeGrabEnemyVariant_GrabHold_FollowPlayer
    cmpi.w  #0xF, Mgv_HoldChangeBudget(a5)
    bne.opt  MeleeGrabEnemyVariant_GrabHold_SpendChangeBudget
    movem.l  d0/a0, -(a7)
    jsr  FindFreeRecord_D400.l
    movea.w  a0, a1
    movem.l  (a7)+, d0/a0
    bne.opt  MeleeGrabEnemyVariant_GrabHold_SpendChangeBudget
    move.w  #ObjectSelector_FallingImpactBurst, recType(a1)
    move.w  recScreenX(a5), recScreenX(a1)
    move.w  recScreenY(a5), recScreenY(a1)
    move.l  #-0x21000, recMotionY(a1)
MeleeGrabEnemyVariant_GrabHold_SpendChangeBudget:
    subq.w  #0x1, Mgv_HoldChangeBudget(a5)
    bpl.opt  MeleeGrabEnemyVariant_GrabHold_FollowPlayer
    move.l  #-0x40000, recMotionY(a0)
    bra.w  MeleeGrabEnemyVariant_EnterAttackStanceDefault
MeleeGrabEnemyVariant_GrabHold_FollowPlayer:
    move.w  d0, MeleeGrabEnemyVariant_HoldInputSnapshot(a5)
    bset  #CollisionPolicy_HeldBit, recCollisionPolicy(a0)
    bclr  #CollisionPolicy_ReceivedAttackTagBit, recCollisionPolicy(a0)
    btst  #MgvHold_OffsetBelowBit, MeleeGrabEnemyVariant_HoldOffsetBits(a5)
    bne.opt  MeleeGrabEnemyVariant_GrabHold_PositionPlayerBelow
    move.w  recScreenY(a5), d0
    subq.w  #0x3, d0
    move.w  d0, recScreenY(a0)
    rts
MeleeGrabEnemyVariant_GrabHold_PositionPlayerBelow:
    move.w  recScreenY(a5), d0
    addq.w  #0x2, d0
    move.w  d0, recScreenY(a0)
    rts

/* Input-change budget, not a frame duration; difficulty is a word byte offset. */
MeleeGrabEnemyVariant_GrabStruggleLimitByDifficulty:
    .2byte  0x0008 /* difficulty 0 */
    .2byte  0x0010 /* difficulty 1 */
    .2byte  0x0014 /* difficulty 2 */
    .2byte  0x0018 /* difficulty 3 */

/* Shared by $60/$64/$68/$6C/$74: uncapped $2E00 gravity; at >=0 advance
 * CURRENT phase by4, install direct cached mapping and attempt CE00 hitbox.
 * Only $74 reaches $78 in one step; intermediate entries can spawn
 * repeatedly and replace +58. Full pool still advances, retaining old link. */
MeleeGrabEnemyVariant_LinkedEffectLaunch:
    addi.l  #0x2E00, recMotionY(a5)
    bmi.opt  MeleeGrabEnemyVariant_LinkedEffectLaunch_WaitForCompanionLaunch
    addq.w  #0x4, MeleeGrabEnemyVariant_LifecyclePhase(a5)
    move.w  #RecControl_RenderMovingPacked|RecControl_CameraLinked, recRenderState(a5)
    move.l  #MeleeGrabEnemyVariant_LinkedEffectLaunchMappingFrame, recMappingFrame(a5)
    move.w  #0x0, recWordMappingTimer(a5)
    move.w  #0x0, MeleeGrabEnemyVariant_LinkedBounceCount(a5)
    jsr  FindFreeRecord_CE00.l
    bne.opt  MeleeGrabEnemyVariant_LinkedEffectLaunch_WaitForCompanionLaunch
    move.w  #0x20, ParentLinkedOffsetEffect_Lifetime(a0)
    move.w  #0x0, ParentLinkedOffsetEffect_OffsetX(a0)
    move.w  #0x0, ParentLinkedOffsetEffect_OffsetY(a0)
    move.w  a5, ParentLinkedOffsetEffect_ParentRecord(a0)
    move.w  a0, MeleeGrabEnemyVariant_LinkedHitboxRecord(a5)
    move.w  #ObjectSelector_ParentLinkedOffsetEffect, recType(a0)
    move.w  #0xA, recDamage(a0)
    move.b  #(1<<CollisionList3Bit), recCollisionMembership(a0)
    move.l  #RecBounds(-5, -1, -16, 16), recSecondaryBoundsLocalTop(a0)
MeleeGrabEnemyVariant_LinkedEffectLaunch_WaitForCompanionLaunch:
    rts
/* Cap-test $60000 before $3800 gravity, then probe only for nonnegative VY.
 * First wall hit drops +58, halves full signed VX and launches Y=-3;
 * second advances phase, zeros X and starts17-call recovery from timer16.
 * Child's reciprocal-link consumer owns retirement after the first drop. */
MeleeGrabEnemyVariant_LinkedEffectBounce:
    move.l  recMotionY(a5), d0
    cmpi.l  #0x60000, d0
    bpl.opt  MeleeGrabEnemyVariant_LinkedEffectBounce_CheckWallContact
    addi.l  #0x3800, d0
    move.l  d0, recMotionY(a5)
MeleeGrabEnemyVariant_LinkedEffectBounce_CheckWallContact:
    bmi.opt  MeleeGrabEnemyVariant_LinkedEffectBounce_NoCollisionYet
    jsr  MapCollision_SettleVerticalAtPlus16.l
    beq.opt  MeleeGrabEnemyVariant_LinkedEffectBounce_NoCollisionYet
    move.w  MeleeGrabEnemyVariant_LinkedBounceCount(a5), d0
    bne.opt  MeleeGrabEnemyVariant_LinkedEffectBounce_EnterWallBounceDelay
    addq.w  #0x1, MeleeGrabEnemyVariant_LinkedBounceCount(a5)
    move.w  #0x0, MeleeGrabEnemyVariant_LinkedHitboxRecord(a5)
    move.l  recMotionX(a5), d0
    asr.l  #0x1, d0
    move.l  d0, recMotionX(a5)
    move.l  #-0x30000, recMotionY(a5)
MeleeGrabEnemyVariant_LinkedEffectBounce_NoCollisionYet:
    rts
MeleeGrabEnemyVariant_LinkedEffectBounce_EnterWallBounceDelay:
    addq.w  #0x4, MeleeGrabEnemyVariant_LifecyclePhase(a5)
    move.l  #0x0, recMotionX(a5)
    move.w  #0x10, MeleeGrabEnemyVariant_LinkedRecoveryTimer(a5)
    rts
MeleeGrabEnemyVariant_LinkedEffectRecovery:
    subq.w  #0x1, MeleeGrabEnemyVariant_LinkedRecoveryTimer(a5)
    bmi.w  MeleeGrabEnemyVariant_ResolveWallCollision
    rts
/* Frame collision-status bit1 roots $80. Policy bit1 wins and clears only
 * itself; otherwise bit4 -> phase+4/damage4, absent bit4 -> light Knockback.
 * Motion and collision membership are retained by this policy decision. */
MeleeGrabEnemyVariant_ThrowRecovery:
    bclr  #CollisionPolicy_HeldBit, recCollisionPolicy(a5)
    bne.opt  MeleeGrabEnemyVariant_ThrowRecovery_CollisionPolicyWasActive
    bclr  #CollisionPolicy_ReceivedAttackTagBit, recCollisionPolicy(a5)
    beq.w  MeleeGrabEnemyVariant_EnterKnockbackFlightLight
    addq.w  #0x4, MeleeGrabEnemyVariant_LifecyclePhase(a5)
    move.w  #0x4, recDamage(a5)
MeleeGrabEnemyVariant_ThrowRecovery_CollisionPolicyWasActive:
    rts
/* $84/$8C probe ground(-8), ground, slope(-16), then uncapped $4000 gravity.
 * Nonnegative VY selects $88/$A8. The +4A=0/+4C=12 writes below are retained
 * scratch seeds; neither fall body reads them as a timer. */
MeleeGrabEnemyVariant_ThrowRecoveryRise:
    move.w  #0xFFF8, d1
    jsr  MapCollision_SettleOnGroundAtYOffset.l
    jsr  MapCollision_SettleOnGround.l
    move.w  #0xFFF0, d1
    jsr  MapCollision_ProbeDownwardSlope.l
    addi.l  #0x4000, recMotionY(a5)
    bmi.opt  MeleeGrabEnemyVariant_ThrowRecoveryRise_StillRising
    move.l  #MeleeGrabEnemyVariant_ThrowRecoveryMappingAnimation, recMappingFrame(a5)
MeleeGrabEnemyVariant_EnterThrowRecoveryFall:
    move.w  #Mgv_Phase_ThrowRecovFall, MeleeGrabEnemyVariant_LifecyclePhase(a5)
    move.w  #0x0, MeleeGrabEnemyVariant_TimerOrOffsetX(a5)
    move.w  #0xC, MeleeGrabEnemyVariant_FrameIndexOrOffsetY(a5)
MeleeGrabEnemyVariant_ThrowRecoveryRise_StillRising:
    rts
/* $88/$A8: gravity below +6, then all three ground(-8)/ground/wall queries,
 * even while rising. $88 contact -> $8C, VY=-3.5, full-long VX ASR3, delay
 * 6..9 from PRNG high byte, difficulty flash+$1000 and vitality minus100.
 * $A8 contact -> crouched Idle directly; no second damage/flash/unlink. */
MeleeGrabEnemyVariant_ThrowRecoveryFall:
    move.l  recMotionY(a5), d0
    bmi.opt  MeleeGrabEnemyVariant_ThrowRecoveryFall_ApplyGravityWhileRising
    cmpi.l  #0x60000, d0
    bpl.opt  MeleeGrabEnemyVariant_ThrowRecoveryFall_HandleLandingImpact
MeleeGrabEnemyVariant_ThrowRecoveryFall_ApplyGravityWhileRising:
    addi.l  #0x4000, d0
    move.l  d0, recMotionY(a5)
MeleeGrabEnemyVariant_ThrowRecoveryFall_HandleLandingImpact:
    moveq  #-8, d1
    jsr  MapCollision_SettleOnGroundAtYOffset.l
    jsr  MapCollision_SettleOnGround.l
    jsr  MapCollision_SettleVerticalAtPlus16.l
    beq.w  MeleeGrabEnemyVariant_ThrowRecoveryFall_NoLandingCollision
    cmpi.w  #Mgv_Phase_ThrowRecovFall2, MeleeGrabEnemyVariant_LifecyclePhase(a5)
    beq.opt  MeleeGrabEnemyVariant_EnterCrouchedIdleAfterImpact
    addq.w  #0x4, MeleeGrabEnemyVariant_LifecyclePhase(a5)
    move.l  #-0x38000, recMotionY(a5)
    move.l  recMotionX(a5), d0
    asr.l  #0x3, d0
    move.l  d0, recMotionX(a5)
    move.b  RandomState.w, d0
    andi.w  #0x3, d0
    addq.w  #0x6, d0
    move.w  d0, MeleeGrabEnemyVariant_SharedHitDelay.w
    .if GH_OPTIMIZE
    lea.l  MeleeGrabEnemyVariant_HitFlashDurationByDifficulty(pc), a0
    .else
    movea.l  #MeleeGrabEnemyVariant_HitFlashDurationByDifficulty, a0
    .endif
    move.w  DifficultySetting.w, d0
    move.w  (a0, d0.w), d0
    addi.w  #0x1000, d0
    move.w  d0, MeleeGrabEnemyVariant_HitFlashCountdown(a5)
    subi.w  #0x64, recVitality(a5)
    rts
MeleeGrabEnemyVariant_EnterCrouchedIdleAfterImpact:
    move.w  #MeleeGrabEnemyVariant_Phase_CrouchedIdle, MeleeGrabEnemyVariant_LifecyclePhase(a5)
    move.w  #0x10, MeleeGrabEnemyVariant_IdleCrouchTimer(a5)
    move.l  #MeleeGrabEnemyVariant_ThrowRecoveryImpactCrouchMappingAnimation, recMappingFrame(a5)
    move.w  #0x0, recWordMappingTimer(a5)
    move.l  #0x0, recMotionX(a5)
    move.l  #RecBounds(0, 16, -8, 8), recPrimaryBoundsLocalTop(a5)
    move.b  #(1<<CollisionList2Bit|1<<CollisionList4Bit|1<<CollisionList6Bit), recCollisionMembership(a5)
    andi.b  #~MeleeGrabStatus_ProfileMask&0xFF, MeleeGrabEnemyVariant_StatusFlags(a5)
MeleeGrabEnemyVariant_ThrowRecoveryFall_NoLandingCollision:
    rts
MeleeGrabEnemyVariant_ThrowRecoveryImpactRecovery:
    move.w  #0xFFF8, d1
    jsr  MapCollision_SettleOnGroundAtYOffset.l
    jsr  MapCollision_SettleOnGround.l
    move.w  #0xFFF0, d1
    jsr  MapCollision_ProbeDownwardSlope.l
    addi.l  #0x4000, recMotionY(a5)
    bmi.opt  MeleeGrabEnemyVariant_ThrowRecoveryImpactRecovery_StillRising
    move.l  #MeleeGrabEnemyVariant_ThrowRecoveryMappingAnimation, recMappingFrame(a5)
MeleeGrabEnemyVariant_EnterThrowRecoveryImpactFall:
    move.w  #Mgv_Phase_ThrowRecovFall2, MeleeGrabEnemyVariant_LifecyclePhase(a5)
    move.w  #0x0, MeleeGrabEnemyVariant_TimerOrOffsetX(a5)
    move.w  #0xC, MeleeGrabEnemyVariant_FrameIndexOrOffsetY(a5)
MeleeGrabEnemyVariant_ThrowRecoveryImpactRecovery_StillRising:
    rts
    rts
/* $90 always exits to light Knockback. Nonzero +40 is not validated as a
 * player: retain target status (AND #$FF) and clear target +42. The following
 * preparation bytes are unreachable from this branch; preserve them without
 * claiming a natural $90->$94 route. */
MeleeGrabEnemyVariant_SwingEntry:
    move.l  #RecBounds(-12, 16, -8, 8), recPrimaryBoundsLocalTop(a5)
    move.b  #(1<<CollisionList2Bit|1<<CollisionList4Bit|1<<CollisionList6Bit), recCollisionMembership(a5)
    move.w  MeleeGrabEnemyVariant_GrabTargetRecord(a5), d0
    movea.w  d0, a0
    beq.opt  MeleeGrabEnemyVariant_SwingEntry_ExitToKnockback
    andi.b  #CollisionStatus_KeepAll, recCollisionStatus(a0)
    move.w  #0x0, MeleeGrabEnemyVariant_CollisionPartnerRecord(a0)
MeleeGrabEnemyVariant_SwingEntry_ExitToKnockback:
    bra.w  MeleeGrabEnemyVariant_EnterKnockbackFlightLight
MeleeGrabEnemyVariant_UnrootedSwingSetup:
    moveq  #0, d0
    move.l  d0, recMotionX(a5)
    move.l  d0, recMotionY(a5)
    move.l  d0, recMotionX(a0)
    move.l  d0, recMotionY(a0)
    addq.w  #0x4, MeleeGrabEnemyVariant_LifecyclePhase(a5)
    move.w  #0x0, recWordMappingTimer(a5)
    move.l  #MeleeGrabEnemyVariant_SwingAttachMappingAnimation, recMappingFrame(a5)
    move.w  #0x0, MeleeGrabEnemyVariant_SwingDuration(a5)
    move.w  #0xFFFE, MeleeGrabEnemyVariant_SwingFrameOffset(a5)
    cmpi.w  #0x120, recScreenX(a5)
    bmi.opt  MeleeGrabEnemyVariant_SwingEntry_SelectSwingFacingForLeftSide
    ori.w  #VDP_TileHFlip, recTileAttributes(a5)
    bra.opt  MeleeGrabEnemyVariant_SwingLifecycle
MeleeGrabEnemyVariant_SwingEntry_SelectSwingFacingForLeftSide:
    andi.w  #VDP_TileHFlipClearMask, recTileAttributes(a5)
/* $94 remains phase-table rooted independently of the unrooted preparation.
 * Durations 11/10 yield 12/11 pose calls, then release on call24 for initial
 * duration0/index-2. H flip one's-complements X offsets (-16/-8 -> +15/+7).
 * Release clears owner +40/status/policy, not player +42; Y=-8, X=+/-2.
 * Null +40 still advances but skips player and owner collision clears. */
MeleeGrabEnemyVariant_SwingLifecycle:
    subq.w  #0x1, MeleeGrabEnemyVariant_SwingDuration(a5)
    bpl.opt  MeleeGrabEnemyVariant_SwingLifecycle_UpdateTargetPose
    addq.w  #0x2, MeleeGrabEnemyVariant_SwingFrameOffset(a5)
    .if GH_OPTIMIZE
    lea.l  MeleeGrabEnemyVariant_SwingTimings(pc), a0
    .else
    movea.l  #MeleeGrabEnemyVariant_SwingTimings, a0
    .endif
    move.w  MeleeGrabEnemyVariant_SwingFrameOffset(a5), d0
    move.w  (a0, d0.w), d0
    bpl.opt  MeleeGrabEnemyVariant_SwingLifecycle_LoadSwingPhaseTimer
    addq.w  #0x4, MeleeGrabEnemyVariant_LifecyclePhase(a5)
    move.w  #0x20, MeleeGrabEnemyVariant_SwingDuration(a5)
    move.w  MeleeGrabEnemyVariant_GrabTargetRecord(a5), d0
    beq.opt  MeleeGrabEnemyVariant_SwingLifecycle_NoTarget
    movea.w  d0, a1
    bclr  #CollisionList7Bit, recCollisionMembership(a5)
    move.w  #0x0, MeleeGrabEnemyVariant_GrabTargetRecord(a5)
    move.b  #CollisionStatus_None, recCollisionStatus(a5)
    move.b  #CollisionPolicy_None, recCollisionPolicy(a5)
    bclr  #CollisionPolicy_HeldBit, recCollisionPolicy(a1)
    bset  #CollisionPolicy_ReceivedAttackTagBit, recCollisionPolicy(a1)
    move.l  #-0x80000, recMotionY(a1)
    move.w  recTileAttributes(a5), d0
    andi.w  #VDP_TileHFlip, d0
    beq.opt  MeleeGrabEnemyVariant_SwingLifecycle_ReleaseTargetRightward
    move.l  #-0x20000, recMotionX(a1)
    rts
MeleeGrabEnemyVariant_SwingLifecycle_ReleaseTargetRightward:
    move.l  #0x20000, recMotionX(a1)
MeleeGrabEnemyVariant_SwingLifecycle_NoTarget:
    rts
MeleeGrabEnemyVariant_SwingLifecycle_LoadSwingPhaseTimer:
    move.w  d0, MeleeGrabEnemyVariant_SwingDuration(a5)
MeleeGrabEnemyVariant_SwingLifecycle_UpdateTargetPose:
    move.w  MeleeGrabEnemyVariant_GrabTargetRecord(a5), d0
    beq.opt  MeleeGrabEnemyVariant_SwingLifecycle_SwingStepComplete
    movea.w  d0, a1
    bset  #CollisionPolicy_HeldBit, recCollisionPolicy(a1)
    .if GH_OPTIMIZE
    lea.l  MeleeGrabEnemyVariant_SwingOffsets(pc), a0
    .else
    movea.l  #MeleeGrabEnemyVariant_SwingOffsets, a0
    .endif
    move.w  MeleeGrabEnemyVariant_SwingFrameOffset(a5), d0
    asl.w  #0x1, d0
    move.w  (a0, d0.w), d1
    move.w  recTileAttributes(a5), d2
    andi.w  #VDP_TileHFlip, d2
    beq.opt  MeleeGrabEnemyVariant_SwingLifecycle_ApplySwingOffset
    eori.w  #0xFFFF, d1
MeleeGrabEnemyVariant_SwingLifecycle_ApplySwingOffset:
    add.w  recScreenX(a5), d1
    move.w  d1, recScreenX(a1)
    addq.w  #0x2, d0
    move.w  (a0, d0.w), d1
    add.w  recScreenY(a5), d1
    move.w  d1, recScreenY(a1)
MeleeGrabEnemyVariant_SwingLifecycle_SwingStepComplete:
    rts

MeleeGrabEnemyVariant_SwingTimings:
    .2byte  0x000B /* countdown 11: 12 pose calls including installation */
    .2byte  0x000A /* countdown 10: 11 pose calls including installation */
    .2byte  0xFFFF /* terminator */

MeleeGrabEnemyVariant_SwingOffsets:
    .2byte  0xFFF0 /* -16 px */
    .2byte  0xFFEE /* -18 px */
    .2byte  0xFFF8 /* -8 px */
    .2byte  0xFFE8 /* -24 px */

MeleeGrabEnemyVariant_SwingRecovery:
    subq.w  #0x1, MeleeGrabEnemyVariant_SwingDuration(a5)
    bmi.w  MeleeGrabEnemyVariant_ResolveWallCollision
    rts
/* Uncapped $2000 gravity. Only nonnegative post-gravity VY probes walls;
 * contact advances C4->C8 and hides the cached body with render word0D00. */
MeleeGrabEnemyVariant_DeathFall:
    addi.l  #0x2000, recMotionY(a5)
    bpl.opt  MeleeGrabEnemyVariant_DeathFall_CheckImpactAfterRise
    rts
MeleeGrabEnemyVariant_DeathFall_CheckImpactAfterRise:
    jsr  MapCollision_SettleVerticalAtPlus16.l
    beq.opt  MeleeGrabEnemyVariant_DeathFall_NoImpact
    addq.w  #0x4, MeleeGrabEnemyVariant_LifecyclePhase(a5)
    move.w  #RecControl_ApplyMotionX|RecControl_ApplyMotionY|RecControl_CameraLinked, recRenderState(a5)
MeleeGrabEnemyVariant_DeathFall_NoImpact:
    rts
/* Request C800 default falling debris, shake16 and queued BE even if D400
 * is full. Try ten appearance children, halving the first five velocities;
 * waveform offsets repeat 0/70/60/50/40. Stop on first allocation failure.
 * Set scene-complete bit0, hide owner and enter 129-call retirement wait. */
MeleeGrabEnemyVariant_DeathDebrisBurst:
    jsr  SpawnRisingDropDefaultVariant.l
    move.w  #0x10, ScreenShakeXCountdown.w
    move.b  #0xBE, d0
    jsr  SoundCommandQueue_Enqueue.l
    movea.l  #SineCycleLong, a1
    movea.l  #CosineCycleLong, a2
    moveq  #0, d3
    move.w  #0x9, d7
MeleeGrabEnemyVariant_DeathDebrisBurst_SpawnFragmentLoop:
    jsr  FindFreeRecord_D400.l
    bne.opt  MeleeGrabEnemyVariant_DeathDebrisBurst_FinishFragmentBurst
    move.l  (a1, d3.w), d1
    move.l  (a2, d3.w), d2
    cmpi.w  #0x5, d7
    bmi.opt  MeleeGrabEnemyVariant_DeathDebrisBurst_InitializeFragmentRecord
    asr.l  #0x1, d1
    asr.l  #0x1, d2
MeleeGrabEnemyVariant_DeathDebrisBurst_InitializeFragmentRecord:
    move.l  d2, recMotionX(a0)
    move.l  d1, recMotionY(a0)
    move.w  #ObjectSelector_ScriptedAppearance, recType(a0)
    move.l  #AppearanceScript_BurstPal0, AppearanceRecord_ScriptCursor(a0)
    move.w  recScreenX(a5), recScreenX(a0)
    move.w  recScreenY(a5), recScreenY(a0)
    subi.w  #0x10, d3
    andi.w  #0x7C, d3
    cmpi.w  #0x40, d3
    bpl.opt  MeleeGrabEnemyVariant_DeathDebrisBurst_AdvanceFragmentOffset
    moveq  #0, d3
MeleeGrabEnemyVariant_DeathDebrisBurst_AdvanceFragmentOffset:
    dbra  d7, MeleeGrabEnemyVariant_DeathDebrisBurst_SpawnFragmentLoop
MeleeGrabEnemyVariant_DeathDebrisBurst_FinishFragmentBurst:
    addq.w  #0x4, MeleeGrabEnemyVariant_LifecyclePhase(a5)
    bset  #MgvScene_DeathDebrisBit, MeleeGrabEnemyVariant_SceneFlags.w
    move.w  #0x80, Mgv_DeathRetireTimer(a5)
    move.w  #0xFFFF, MeleeGrabEnemyVariant_HitFlashCountdown(a5)
    move.w  #RecControl_Hidden, recRenderState(a5)
    rts
/* No alpha fade. Timer128 retires on call129, clears scene-event bit7 and
 * requests banner58 only for behavior low-byte bit7. Scheduler clears slot. */
MeleeGrabEnemyVariant_DeathRetireWait:
    subq.w  #0x1, Mgv_DeathRetireTimer(a5)
    bpl.opt  MeleeGrabEnemyVariant_DeathRetireWait_Return
    move.w  #RecControl_Retire, recRenderState(a5)
    bclr  #SceneEvent_RequestBit, SceneEventFlags.w
    btst  #MgvBehavLo_EndBannerBit, Mgv_BehavFlagsLow(a5)
    beq.opt  MeleeGrabEnemyVariant_DeathRetireWait_Return
    move.w  #BannerMode_LabelAt188E8Begin, BannerMode.w
MeleeGrabEnemyVariant_DeathRetireWait_Return:
    rts
/* Hidden EC probes at most eight rows, preserving X across point-query
 * scratch. N-only class>=30: bit3 lands, otherwise spend signed +48 budget.
 * Misses move integer Y by8; test Y>=15F only after all eight. Landing moves
 * Y back16, then wall query selects Idle or collision reset. No solid shortcut. */
MeleeGrabEnemyVariant_SpawnFromAbove:
    move.w  recScreenX(a5), d0
    move.w  #0x7, d7
MeleeGrabEnemyVariant_SpawnFromAbove_GroundProbeLoop:
    move.w  recScreenY(a5), d1
    movem.l  d0, -(a7)
    jsr  MapCollision_QueryPoint.l
    movem.l  (a7)+, d0
    cmpi.w  #0x30, d2
    bmi.opt  MeleeGrabEnemyVariant_SpawnFromAbove_AdvanceDropSample
    btst  #0x3, d2
    bne.opt  MeleeGrabEnemyVariant_SpawnFromAbove_ResolveDropLanding
    subq.w  #0x1, Mgv_SpawnSolidRows(a5)
    bmi.opt  MeleeGrabEnemyVariant_SpawnFromAbove_ResolveDropLanding
MeleeGrabEnemyVariant_SpawnFromAbove_AdvanceDropSample:
    addq.w  #0x8, recScreenY(a5)
    dbra  d7, MeleeGrabEnemyVariant_SpawnFromAbove_GroundProbeLoop
    cmpi.w  #0x15F, recScreenY(a5)
    bmi.opt  MeleeGrabEnemyVariant_SpawnFromAbove_DropStillInBounds
    move.w  #RecControl_Retire, recRenderState(a5)
MeleeGrabEnemyVariant_SpawnFromAbove_DropStillInBounds:
    rts
MeleeGrabEnemyVariant_SpawnFromAbove_ResolveDropLanding:
    subi.w  #0x10, recScreenY(a5)
    jsr  MapCollision_SettleVerticalAtPlus16.l
    beq.w  MeleeGrabEnemyVariant_ResetTimersAndEnterIdle
    bra.w  MeleeGrabEnemyVariant_ResetAfterCollision
/* CE00 reciprocal hitbox: D7 lifetime, integer offsetX +/-28, offsetY0,
 * damage6 (50 only at PRNG upper word $7650). Full pool keeps old owner link;
 * success retains child phase, render, motion and coordinate fractions. */
MeleeGrabEnemyVariant_SpawnMeleeCompanion:
    jsr  FindFreeRecord_CE00.l
    bne.opt  MeleeGrabEnemyVariant_CompanionSpawnReturn
    move.w  d7, ParentLinkedOffsetEffect_Lifetime(a0)
    move.w  #0x0, ParentLinkedOffsetEffect_OffsetY(a0)
    move.w  a5, ParentLinkedOffsetEffect_ParentRecord(a0)
    move.w  a0, MeleeGrabEnemyVariant_LinkedHitboxRecord(a5)
    move.w  #ObjectSelector_ParentLinkedOffsetEffect, recType(a0)
    move.b  #(1<<CollisionList3Bit), recCollisionMembership(a0)
    move.w  #0x6, recDamage(a0)
    move.w  RandomState.w, d0
    cmpi.w  #0x7650, d0
    bne.opt  MeleeGrabEnemyVariant_KeepDefaultCompanionDamage
    move.w  #0x32, recDamage(a0)
MeleeGrabEnemyVariant_KeepDefaultCompanionDamage:
    btst  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    beq.opt  MeleeGrabEnemyVariant_SetCompanionOffsetFacingRight
    move.w  #0xFFE4, ParentLinkedOffsetEffect_OffsetX(a0)
    move.l  #RecBounds(-10, 9, -10, 24), recSecondaryBoundsLocalTop(a0)
    rts
MeleeGrabEnemyVariant_SetCompanionOffsetFacingRight:
    move.w  #0x1C, ParentLinkedOffsetEffect_OffsetX(a0)
    move.l  #RecBounds(-10, 9, -24, 10), recSecondaryBoundsLocalTop(a0)
MeleeGrabEnemyVariant_CompanionSpawnReturn:
    rts
/* Lunge hitbox: lifetime28, D7 integer X offset, Y+8, damage8/4 from
 * projectile variant. It follows the same reciprocal-link/expiry consumer. */
MeleeGrabEnemyVariant_SpawnAlternateMeleeCompanion:
    jsr  FindFreeRecord_CE00.l
    bne.opt  MeleeGrabEnemyVariant_AlternateCompanionSpawnReturn
    move.w  #0x1C, ParentLinkedOffsetEffect_Lifetime(a0)
    move.w  d7, ParentLinkedOffsetEffect_OffsetX(a0)
    move.w  #0x8, ParentLinkedOffsetEffect_OffsetY(a0)
    move.w  a5, ParentLinkedOffsetEffect_ParentRecord(a0)
    move.w  a0, MeleeGrabEnemyVariant_LinkedHitboxRecord(a5)
    move.w  #ObjectSelector_ParentLinkedOffsetEffect, recType(a0)
    move.b  #(1<<CollisionList3Bit), recCollisionMembership(a0)
    move.l  #RecBounds(-4, 3, -6, 6), recSecondaryBoundsLocalTop(a0)
    move.w  MeleeGrabEnemyVariant_LungeProjectileVariant(a5), d0
    beq.opt  MeleeGrabEnemyVariant_SetAlternateCompanionLightDamage
    move.w  #0x8, recDamage(a0)
    rts
MeleeGrabEnemyVariant_SetAlternateCompanionLightDamage:
    move.w  #0x4, recDamage(a0)
MeleeGrabEnemyVariant_AlternateCompanionSpawnReturn:
    rts
/* A0 vitality target survives wall query's scratch A0; its Z and D4 decide
 * the route. Columns8/12 force H/clear H and choose alternate $91; all others
 * retain facing and choose standard $90. A1/A2 are cached poses/muzzle pairs. */
MeleeGrabEnemyVariant_SelectProjectileProfile:
    jsr  PickTargetPlayerByVitality.l
    move.l  a0, -(a7)
    jsr  MapCollision_SettleVerticalAtPlus16.l
    movea.l  (a7)+, a0
    beq.w  MeleeGrabEnemyVariant_ResetTimersAndEnterIdle
    cmpi.w  #0x8, d4
    beq.opt  MeleeGrabEnemyVariant_SelectShooterB_ProfileFacingLeft
    cmpi.w  #0xC, d4
    beq.opt  MeleeGrabEnemyVariant_SelectShooterB_ProfileFacingRight
    move.w  #0x90, d7
    movea.l  #TargetingLaunchSupport_StandardCachedDirectionPoses, a1
    movea.l  #TargetingLaunchSupport_StandardMuzzleOffsets, a2
    rts
MeleeGrabEnemyVariant_SelectShooterB_ProfileFacingLeft:
    bset  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    move.w  #0x91, d7
    movea.l  #TargetingLaunchSupport_AlternateCachedDirectionPoses, a1
    movea.l  #TargetingLaunchSupport_AlternateMuzzleOffsets, a2
    rts
MeleeGrabEnemyVariant_SelectShooterB_ProfileFacingRight:
    bclr  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    move.w  #0x91, d7
    movea.l  #TargetingLaunchSupport_AlternateCachedDirectionPoses, a1
    movea.l  #TargetingLaunchSupport_AlternateMuzzleOffsets, a2
    rts
/* D2.w/D3.w integer VX/VY, D5.l appearance cursor. Spawn at integer (-4,+12).
 * D400 failure writes no child. Success retains phase, fractions and motion
 * low words; scheduler/appearance initialization owns their later reset. */
MeleeGrabEnemyVariant_SpawnProjectileAtOffset:
    move.w  #0xFFFC, d4
    move.w  #0xC, d1
    bra.w  MeleeGrabEnemyVariant_InitializeProjectileRecord
MeleeGrabEnemyVariant_InitializeProjectileRecord:
    jsr  FindFreeRecord_D400.l
    bne.opt  MeleeGrabEnemyVariant_ProjectileSpawnReturn
    move.w  recScreenX(a5), recScreenX(a0)
    move.w  recScreenY(a5), recScreenY(a0)
    add.w  d4, recScreenX(a0)
    add.w  d1, recScreenY(a0)
    move.w  #ObjectSelector_ScriptedAppearance, recType(a0)
    move.w  d2, recMotionX(a0)
    move.w  d3, recMotionY(a0)
    move.l  d5, AppearanceRecord_ScriptCursor(a0)
MeleeGrabEnemyVariant_ProjectileSpawnReturn:
    rts
/* Behavior HIGH-byte bit1 (word $0200) selects Charge; otherwise WalkToward.
 * Already $9C/$A0/$A4 charge returns without resetting any presentation.
 * A new Walk/Charge resets mapping timer/low five flags/bounds/membership,
 * retaining motion, action timers, vitality and all three links. */
MeleeGrabEnemyVariant_ResetAfterCollision:
    btst  #MgvBehav_ChargeWalkBit, MeleeGrabEnemyVariant_VariantBehaviourFlags(a5)
    bne.opt  MeleeGrabEnemyVariant_EnterOrKeepChargeSelection
MeleeGrabEnemyVariant_EnterWalkTowardTarget:
    move.w  #MeleeGrabEnemyVariant_Phase_WalkTowardTarget, MeleeGrabEnemyVariant_LifecyclePhase(a5)
MeleeGrabEnemyVariant_ApplyWalkResetPresentation:
    move.w  #RecControl_RenderMovingTimedPackedCamera, recRenderState(a5)
    move.l  #MeleeGrabEnemyVariant_WalkNeutralMappingAnimation, recMappingFrame(a5)
    move.w  #0x0, recWordMappingTimer(a5)
    andi.b  #~MeleeGrabStatus_ProfileMask&0xFF, MeleeGrabEnemyVariant_StatusFlags(a5)
    move.l  #RecBounds(-12, 16, -8, 8), recPrimaryBoundsLocalTop(a5)
    move.b  #(1<<CollisionList2Bit|1<<CollisionList4Bit|1<<CollisionList6Bit), recCollisionMembership(a5)
    rts
MeleeGrabEnemyVariant_EnterWalkAwayFromTarget:
    move.w  #Mgv_Phase_WalkAway, MeleeGrabEnemyVariant_LifecyclePhase(a5)
    bra.opt  MeleeGrabEnemyVariant_ApplyWalkResetPresentation
MeleeGrabEnemyVariant_EnterOrKeepChargeSelection:
    cmpi.w  #Mgv_Phase_ChargeDirSel, MeleeGrabEnemyVariant_LifecyclePhase(a5)
    beq.opt  MeleeGrabEnemyVariant_KeepChargeSelection
    cmpi.w  #MeleeGrabEnemyVariant_Phase_ChargeRight, MeleeGrabEnemyVariant_LifecyclePhase(a5)
    beq.opt  MeleeGrabEnemyVariant_KeepChargeSelection
    cmpi.w  #MeleeGrabEnemyVariant_Phase_ChargeLeft, MeleeGrabEnemyVariant_LifecyclePhase(a5)
    beq.opt  MeleeGrabEnemyVariant_KeepChargeSelection
MeleeGrabEnemyVariant_EnterChargeSelection:
    move.w  #Mgv_Phase_ChargeDirSel, MeleeGrabEnemyVariant_LifecyclePhase(a5)
    move.w  #RecControl_RenderMovingTimedPackedCamera, recRenderState(a5)
    move.l  #MeleeGrabEnemyVariant_WalkSlowMappingAnimation, recMappingFrame(a5)
    move.w  #0x0, recWordMappingTimer(a5)
    andi.b  #~MeleeGrabStatus_ProfileMask&0xFF, MeleeGrabEnemyVariant_StatusFlags(a5)
    move.l  #RecBounds(-12, 16, -8, 8), recPrimaryBoundsLocalTop(a5)
    move.b  #(1<<CollisionList2Bit|1<<CollisionList4Bit|1<<CollisionList6Bit), recCollisionMembership(a5)
MeleeGrabEnemyVariant_KeepChargeSelection:
    rts
MeleeGrabEnemyVariant_EnterDownwardLeap:
    move.w  #Mgv_Phase_ThrowRecovFall2, MeleeGrabEnemyVariant_LifecyclePhase(a5)
    move.w  #RecControl_RenderMovingTimedPackedCamera, recRenderState(a5)
    move.l  #MeleeGrabEnemyVariant_DownwardLeapMappingAnimation, recMappingFrame(a5)
    move.w  #0x0, recWordMappingTimer(a5)
    move.l  #-0x28000, recMotionX(a5)
    move.w  #0x200, MeleeGrabEnemyVariant_TimerOrOffsetX(a5)
    andi.b  #~(1<<MeleeGrabStatus_DefeatDeferredBit)&0xFF, MeleeGrabEnemyVariant_StatusFlags(a5)
    ori.b  #(1<<MeleeGrabStatus_IgnoreHitRecoilBit|1<<MeleeGrabStatus_NoAggressionBit|1<<MeleeGrabStatus_NoGrabBit|1<<MeleeGrabStatus_HoldActionBit), MeleeGrabEnemyVariant_StatusFlags(a5)
    move.l  #RecBounds(-12, 16, -8, 8), recPrimaryBoundsLocalTop(a5)
    move.b  #(1<<CollisionList2Bit|1<<CollisionList4Bit|1<<CollisionList6Bit), recCollisionMembership(a5)
    rts
/* Default/Focused stop X and reload aggression; timer80 gives81 calls in $30
 * with sustained wall hit. Default chooses a cached stream from D4/facing; a miss
 * instead clears timers and enters Idle. Focused skips the map and uses lower
 * bounds. Alternate preserves aggression and waits121 calls from timer120. */
MeleeGrabEnemyVariant_EnterAttackStanceDefault:
    move.w  #MeleeGrabEnemyVariant_Phase_AttackStanceWait, MeleeGrabEnemyVariant_LifecyclePhase(a5)
    move.w  #RecControl_RenderMovingTimedPackedCamera, recRenderState(a5)
    move.w  #0x0, recWordMappingTimer(a5)
    move.l  #0x0, recMotionX(a5)
    move.w  #0x50, MeleeGrabEnemyVariant_StanceTimer(a5)
    andi.b  #~(1<<MeleeGrabStatus_IgnoreHitRecoilBit|1<<MeleeGrabStatus_NoGrabBit|1<<MeleeGrabStatus_DefeatDeferredBit|1<<MeleeGrabStatus_HoldActionBit)&0xFF, MeleeGrabEnemyVariant_StatusFlags(a5)
    ori.b  #(1<<MeleeGrabStatus_NoAggressionBit), MeleeGrabEnemyVariant_StatusFlags(a5)
    move.l  #RecBounds(-12, 16, -8, 8), recPrimaryBoundsLocalTop(a5)
    move.b  #(1<<CollisionList2Bit|1<<CollisionList4Bit|1<<CollisionList6Bit), recCollisionMembership(a5)
    move.w  MeleeGrabEnemyVariant_AggressionReserve(a5), MeleeGrabEnemyVariant_AggressionBudget(a5)
    jsr  MapCollision_SettleVerticalAtPlus16.l
    beq.w  MeleeGrabEnemyVariant_ResetTimersAndEnterIdle
    cmpi.w  #0x4, d4
    beq.opt  MeleeGrabEnemyVariant_SelectAttackStanceDefaultAnimation
    cmpi.w  #0x10, d4
    beq.opt  MeleeGrabEnemyVariant_SelectAttackStanceDefaultAnimation
    cmpi.w  #0x14, d4
    bne.opt  MeleeGrabEnemyVariant_SelectAttackStanceFacingAnimation
MeleeGrabEnemyVariant_SelectAttackStanceDefaultAnimation:
    move.l  #MeleeGrabEnemyVariant_AttackStanceDefaultMappingAnimation, recMappingFrame(a5)
    rts
MeleeGrabEnemyVariant_SelectAttackStanceFacingAnimation:
    btst  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    bne.opt  MeleeGrabEnemyVariant_SelectAttackStanceFacingLeftAnimation
    cmpi.w  #0xC, d4
    bne.opt  MeleeGrabEnemyVariant_SelectAttackStanceFacingRightAnimation
    move.l  #MeleeGrabEnemyVariant_AttackStanceFacingEdgeMappingAnimation, recMappingFrame(a5)
    rts
MeleeGrabEnemyVariant_SelectAttackStanceFacingRightAnimation:
    move.l  #MeleeGrabEnemyVariant_AttackStanceFacingInteriorMappingAnimation, recMappingFrame(a5)
    rts
MeleeGrabEnemyVariant_SelectAttackStanceFacingLeftAnimation:
    cmpi.w  #0x8, d4
    bne.opt  MeleeGrabEnemyVariant_SelectAttackStanceFacingLeftDefaultAnimation
    move.l  #MeleeGrabEnemyVariant_AttackStanceFacingEdgeMappingAnimation, recMappingFrame(a5)
    rts
MeleeGrabEnemyVariant_SelectAttackStanceFacingLeftDefaultAnimation:
    move.l  #MeleeGrabEnemyVariant_AttackStanceFacingInteriorMappingAnimation, recMappingFrame(a5)
    rts
MeleeGrabEnemyVariant_EnterAttackStanceFocused:
    move.w  #MeleeGrabEnemyVariant_Phase_AttackStanceWait, MeleeGrabEnemyVariant_LifecyclePhase(a5)
    move.w  #RecControl_RenderMovingTimedPackedCamera, recRenderState(a5)
    move.l  #MeleeGrabEnemyVariant_AttackStanceFocusedMappingAnimation, recMappingFrame(a5)
    move.w  #0x0, recWordMappingTimer(a5)
    move.w  MeleeGrabEnemyVariant_AggressionReserve(a5), MeleeGrabEnemyVariant_AggressionBudget(a5)
    move.l  #0x0, recMotionX(a5)
    move.w  #0x50, MeleeGrabEnemyVariant_StanceTimer(a5)
    andi.b  #~(1<<MeleeGrabStatus_IgnoreHitRecoilBit|1<<MeleeGrabStatus_NoGrabBit|1<<MeleeGrabStatus_DefeatDeferredBit|1<<MeleeGrabStatus_HoldActionBit)&0xFF, MeleeGrabEnemyVariant_StatusFlags(a5)
    ori.b  #(1<<MeleeGrabStatus_NoAggressionBit), MeleeGrabEnemyVariant_StatusFlags(a5)
    move.l  #RecBounds(0, 16, -8, 8), recPrimaryBoundsLocalTop(a5)
    move.b  #(1<<CollisionList2Bit|1<<CollisionList4Bit|1<<CollisionList6Bit), recCollisionMembership(a5)
    rts
MeleeGrabEnemyVariant_EnterAttackStanceAlternate:
    move.w  #MeleeGrabEnemyVariant_Phase_AttackStanceWait, MeleeGrabEnemyVariant_LifecyclePhase(a5)
    move.w  #RecControl_RenderMovingTimedPackedCamera, recRenderState(a5)
    move.l  #MeleeGrabEnemyVariant_AttackStanceAlternateMappingAnimation, recMappingFrame(a5)
    move.w  #0x0, recWordMappingTimer(a5)
    move.l  #0x0, recMotionX(a5)
    move.w  #0x78, MeleeGrabEnemyVariant_StanceTimer(a5)
    andi.b  #~(1<<MeleeGrabStatus_IgnoreHitRecoilBit|1<<MeleeGrabStatus_NoGrabBit|1<<MeleeGrabStatus_DefeatDeferredBit|1<<MeleeGrabStatus_HoldActionBit)&0xFF, MeleeGrabEnemyVariant_StatusFlags(a5)
    ori.b  #(1<<MeleeGrabStatus_NoAggressionBit), MeleeGrabEnemyVariant_StatusFlags(a5)
    move.l  #RecBounds(-12, 16, -8, 8), recPrimaryBoundsLocalTop(a5)
    move.b  #(1<<CollisionList2Bit|1<<CollisionList4Bit|1<<CollisionList6Bit), recCollisionMembership(a5)
    rts
MeleeGrabEnemyVariant_EnterAimedShotWindup:
    move.w  #MeleeGrabEnemyVariant_Phase_AimedShotWindup, MeleeGrabEnemyVariant_LifecyclePhase(a5)
    move.w  #RecControl_RenderMovingTimedPackedCamera, recRenderState(a5)
    move.w  #0x0, recWordMappingTimer(a5)
    move.w  #0x32, MeleeGrabEnemyVariant_AimTimer(a5)
    move.l  #0x0, recMotionX(a5)
    andi.b  #~(1<<MeleeGrabStatus_DefeatDeferredBit)&0xFF, MeleeGrabEnemyVariant_StatusFlags(a5)
    ori.b  #(1<<MeleeGrabStatus_IgnoreHitRecoilBit|1<<MeleeGrabStatus_NoAggressionBit|1<<MeleeGrabStatus_NoGrabBit|1<<MeleeGrabStatus_HoldActionBit), MeleeGrabEnemyVariant_StatusFlags(a5)
    jsr  MapCollision_SettleVerticalAtPlus16.l
    beq.w  MeleeGrabEnemyVariant_ResetTimersAndEnterIdle
    cmpi.w  #0x8, d4
    beq.opt  MeleeGrabEnemyVariant_SelectAimedShotSteepRiseAnimation
    cmpi.w  #0xC, d4
    beq.opt  MeleeGrabEnemyVariant_SelectAimedShotSteepFallAnimation
    move.l  #MeleeGrabEnemyVariant_AimedShotForwardMappingAnimation, recMappingFrame(a5)
    rts
MeleeGrabEnemyVariant_SelectAimedShotSteepRiseAnimation:
    btst  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    bne.opt  MeleeGrabEnemyVariant_SelectAimedShotSteepRiseLeftAnimation
    move.l  #MeleeGrabEnemyVariant_AimedShotForwardMappingAnimation, recMappingFrame(a5)
    rts
MeleeGrabEnemyVariant_SelectAimedShotSteepRiseLeftAnimation:
    move.l  #MeleeGrabEnemyVariant_AimedShotMirroredMappingAnimation, recMappingFrame(a5)
    rts
MeleeGrabEnemyVariant_SelectAimedShotSteepFallAnimation:
    btst  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    bne.opt  MeleeGrabEnemyVariant_SelectAimedShotSteepFallLeftAnimation
    move.l  #MeleeGrabEnemyVariant_AimedShotMirroredMappingAnimation, recMappingFrame(a5)
    rts
MeleeGrabEnemyVariant_SelectAimedShotSteepFallLeftAnimation:
    move.l  #MeleeGrabEnemyVariant_AimedShotForwardMappingAnimation, recMappingFrame(a5)
    rts
MeleeGrabEnemyVariant_EnterGrabAimedShot:
    move.w  #MeleeGrabEnemyVariant_Phase_GrabAimedShot, MeleeGrabEnemyVariant_LifecyclePhase(a5)
    move.w  #RecControl_RenderMovingPacked|RecControl_CameraLinked, recRenderState(a5)
    move.w  #0x0, recWordMappingTimer(a5)
    move.w  #0x1E, MeleeGrabEnemyVariant_AimTimer(a5)
    move.l  #0x0, recMotionX(a5)
    move.l  #MeleeGrabEnemyVariant_GrabAimedShotEntryMappingFrame, recMappingFrame(a5)
    andi.b  #~(1<<MeleeGrabStatus_DefeatDeferredBit)&0xFF, MeleeGrabEnemyVariant_StatusFlags(a5)
    ori.b  #(1<<MeleeGrabStatus_IgnoreHitRecoilBit|1<<MeleeGrabStatus_NoAggressionBit|1<<MeleeGrabStatus_NoGrabBit|1<<MeleeGrabStatus_HoldActionBit), MeleeGrabEnemyVariant_StatusFlags(a5)
    rts
/* Light/Medium/Heavy knockback spend16 aggression and use upper PRNG word
 * &$FF00 plus -6/-4.5/-7.5. Linked airborne entry spends8 and selects $74.
 * All keep X/bounds/membership/links, clear timers and install cached timing. */
MeleeGrabEnemyVariant_EnterLinkedEffectLaunchFromAirborne:
    move.w  #Mgv_Phase_LinkedLaunch5, MeleeGrabEnemyVariant_LifecyclePhase(a5)
    subi.w  #0x8, MeleeGrabEnemyVariant_AggressionBudget(a5)
    bra.opt  MeleeGrabEnemyVariant_SeedAirborneVelocity
MeleeGrabEnemyVariant_EnterKnockbackFlightLight:
    move.w  #MeleeGrabEnemyVariant_Phase_KnockbackFlight, MeleeGrabEnemyVariant_LifecyclePhase(a5)
    subi.w  #0x10, MeleeGrabEnemyVariant_AggressionBudget(a5)
MeleeGrabEnemyVariant_SeedAirborneVelocity:
    move.w  RandomState.w, d0
    andi.l  #0xFF00, d0
    addi.l  #-0x60000, d0
MeleeGrabEnemyVariant_InitializeAirborneAttack:
    move.l  d0, recMotionY(a5)
    move.w  #0x0, Mgv_ActionTimerOrLink(a5)
    move.w  #0x0, MeleeGrabEnemyVariant_TimerOrOffsetX(a5)
    move.w  #RecControl_RenderMovingTimedPackedCamera, recRenderState(a5)
    move.l  #MeleeGrabEnemyVariant_KnockbackFlightEntryMappingAnimation, recMappingFrame(a5)
    move.w  #0x0, recWordMappingTimer(a5)
    andi.b  #~(1<<MeleeGrabStatus_IgnoreHitRecoilBit|1<<MeleeGrabStatus_DefeatDeferredBit)&0xFF, MeleeGrabEnemyVariant_StatusFlags(a5)
    ori.b  #(1<<MeleeGrabStatus_NoAggressionBit|1<<MeleeGrabStatus_NoGrabBit|1<<MeleeGrabStatus_HoldActionBit), MeleeGrabEnemyVariant_StatusFlags(a5)
    rts
MeleeGrabEnemyVariant_EnterKnockbackFlightMedium:
    move.w  #MeleeGrabEnemyVariant_Phase_KnockbackFlight, MeleeGrabEnemyVariant_LifecyclePhase(a5)
    subi.w  #0x10, MeleeGrabEnemyVariant_AggressionBudget(a5)
    move.w  RandomState.w, d0
    andi.l  #0xFF00, d0
    addi.l  #-0x48000, d0
    bra.opt  MeleeGrabEnemyVariant_InitializeAirborneAttack
MeleeGrabEnemyVariant_EnterKnockbackFlightHeavy:
    move.w  #MeleeGrabEnemyVariant_Phase_KnockbackFlight, MeleeGrabEnemyVariant_LifecyclePhase(a5)
    subi.w  #0x10, MeleeGrabEnemyVariant_AggressionBudget(a5)
    move.w  RandomState.w, d0
    andi.l  #0xFF00, d0
    addi.l  #-0x78000, d0
    bra.opt  MeleeGrabEnemyVariant_InitializeAirborneAttack
MeleeGrabEnemyVariant_EnterSlopeApproachDecision:
    move.w  #Mgv_Phase_SlopeApproach, MeleeGrabEnemyVariant_LifecyclePhase(a5)
    bra.opt  MeleeGrabEnemyVariant_InitializeApproachDecision
MeleeGrabEnemyVariant_EnterApproachDecision:
    move.w  #MeleeGrabEnemyVariant_Phase_ApproachDecision, MeleeGrabEnemyVariant_LifecyclePhase(a5)
MeleeGrabEnemyVariant_InitializeApproachDecision:
    move.l  #MeleeGrabEnemyVariant_ApproachDashEntryMappingAnimation, recMappingFrame(a5)
    move.w  #0x0, recWordMappingTimer(a5)
    move.l  #0x0, recMotionX(a5)
    move.w  #0x0, MeleeGrabEnemyVariant_LinkedHitboxRecord(a5)
    move.w  #0xC, Mgv_ApproachTimer(a5)
    move.w  #0x8, MeleeGrabEnemyVariant_TimerOrOffsetX(a5)
    andi.b  #~(1<<MeleeGrabStatus_IgnoreHitRecoilBit|1<<MeleeGrabStatus_DefeatDeferredBit)&0xFF, MeleeGrabEnemyVariant_StatusFlags(a5)
    ori.b  #(1<<MeleeGrabStatus_NoAggressionBit|1<<MeleeGrabStatus_NoGrabBit|1<<MeleeGrabStatus_HoldActionBit), MeleeGrabEnemyVariant_StatusFlags(a5)
    rts
MeleeGrabEnemyVariant_ProbeVerticalTransition:
    jsr  MapCollision_SettleVerticalAtMinus30.l
    btst  #0x3, d3
    bne.opt  MeleeGrabEnemyVariant_VerticalTransitionProbeReturn
MeleeGrabEnemyVariant_EnterKnockbackFlightFromVerticalTransition:
    move.w  #MeleeGrabEnemyVariant_Phase_KnockbackFlight, MeleeGrabEnemyVariant_LifecyclePhase(a5)
    move.w  #RecControl_RenderMovingTimedPackedCamera, recRenderState(a5)
    move.l  #MeleeGrabEnemyVariant_GroundedKnockbackMappingAnimation, recMappingFrame(a5)
    move.w  #0x0, recWordMappingTimer(a5)
    move.l  #-0x48000, recMotionY(a5)
    subi.w  #0xA, MeleeGrabEnemyVariant_AggressionBudget(a5)
    andi.b  #~(1<<MeleeGrabStatus_IgnoreHitRecoilBit|1<<MeleeGrabStatus_DefeatDeferredBit)&0xFF, MeleeGrabEnemyVariant_StatusFlags(a5)
    ori.b  #(1<<MeleeGrabStatus_NoAggressionBit|1<<MeleeGrabStatus_NoGrabBit|1<<MeleeGrabStatus_HoldActionBit), MeleeGrabEnemyVariant_StatusFlags(a5)
MeleeGrabEnemyVariant_VerticalTransitionProbeReturn:
    rts
MeleeGrabEnemyVariant_EnterSlopeDashEntry:
    move.w  #MeleeGrabEnemyVariant_Phase_SlopeDashEntry, MeleeGrabEnemyVariant_LifecyclePhase(a5)
    bra.opt  MeleeGrabEnemyVariant_InitializeTargetApproachPresentation
MeleeGrabEnemyVariant_EnterDashEntry:
    move.w  #MeleeGrabEnemyVariant_Phase_DashEntry, MeleeGrabEnemyVariant_LifecyclePhase(a5)
MeleeGrabEnemyVariant_InitializeTargetApproachPresentation:
    move.w  #RecControl_RenderMovingTimedPackedCamera, recRenderState(a5)
    move.l  #MeleeGrabEnemyVariant_ApproachDashEntryMappingAnimation, recMappingFrame(a5)
    move.w  #0x0, recWordMappingTimer(a5)
    andi.b  #~(1<<MeleeGrabStatus_IgnoreHitRecoilBit|1<<MeleeGrabStatus_DefeatDeferredBit|1<<MeleeGrabStatus_HoldActionBit)&0xFF, MeleeGrabEnemyVariant_StatusFlags(a5)
    ori.b  #(1<<MeleeGrabStatus_NoAggressionBit|1<<MeleeGrabStatus_NoGrabBit), MeleeGrabEnemyVariant_StatusFlags(a5)
    move.l  #RecBounds(-12, 16, -8, 8), recPrimaryBoundsLocalTop(a5)
    move.b  #(1<<CollisionList2Bit|1<<CollisionList4Bit|1<<CollisionList6Bit), recCollisionMembership(a5)
    rts
MeleeGrabEnemyVariant_SelectPostCollisionRecovery:
    btst  #0x0, RandomState_Byte1.w
    bne.w  MeleeGrabEnemyVariant_EnterKnockbackFlightLight
    move.w  MeleeGrabEnemyVariant_ActionCounter(a5), d0
    andi.w  #0x3, d0
    beq.opt  MeleeGrabEnemyVariant_EnterLeapFromIdle
/* This reset enters $40 Idle, not Walk; it clears +48/+4A only. Presentation
 * keeps motion, bounds, membership and links. EnterIdleStance skips clears. */
MeleeGrabEnemyVariant_ResetTimersAndEnterIdle:
    move.w  #0x0, Mgv_IdleActionTimer(a5)
    move.w  #0x0, MeleeGrabEnemyVariant_IdleCrouchTimer(a5)
MeleeGrabEnemyVariant_EnterIdleStance:
    move.w  #MeleeGrabEnemyVariant_Phase_IdleStance, MeleeGrabEnemyVariant_LifecyclePhase(a5)
    move.w  #RecControl_RenderMovingTimedPackedCamera, recRenderState(a5)
    move.l  #MeleeGrabEnemyVariant_IdleStanceMappingAnimation, recMappingFrame(a5)
    move.w  #0x0, recWordMappingTimer(a5)
    andi.b  #~(1<<MeleeGrabStatus_IgnoreHitRecoilBit|1<<MeleeGrabStatus_DefeatDeferredBit)&0xFF, MeleeGrabEnemyVariant_StatusFlags(a5)
    ori.b  #(1<<MeleeGrabStatus_NoAggressionBit|1<<MeleeGrabStatus_NoGrabBit|1<<MeleeGrabStatus_HoldActionBit), MeleeGrabEnemyVariant_StatusFlags(a5)
    rts
MeleeGrabEnemyVariant_EnterLeapFromIdle:
    move.w  #MeleeGrabEnemyVariant_Phase_LeapFromIdle, MeleeGrabEnemyVariant_LifecyclePhase(a5)
    andi.b  #~(1<<MeleeGrabStatus_IgnoreHitRecoilBit|1<<MeleeGrabStatus_DefeatDeferredBit)&0xFF, MeleeGrabEnemyVariant_StatusFlags(a5)
    ori.b  #(1<<MeleeGrabStatus_NoAggressionBit|1<<MeleeGrabStatus_NoGrabBit|1<<MeleeGrabStatus_HoldActionBit), MeleeGrabEnemyVariant_StatusFlags(a5)
    move.w  #0x2, MeleeGrabEnemyVariant_IdleLeapBounceCount(a5)
    move.w  #RecControl_RenderMovingTimedPackedCamera, recRenderState(a5)
    move.l  #MeleeGrabEnemyVariant_IdleLeapEntryMappingAnimation, recMappingFrame(a5)
    move.w  #0x0, recWordMappingTimer(a5)
    move.l  #-0x38000, recMotionY(a5)
    btst  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    beq.opt  MeleeGrabEnemyVariant_SetLandingBounceFacingRight
    move.l  #0x8000, recMotionX(a5)
    rts
MeleeGrabEnemyVariant_SetLandingBounceFacingRight:
    move.l  #-0x8000, recMotionX(a5)
    rts
MeleeGrabEnemyVariant_TryEnterIdleAfterLanding:
    jsr  MapCollision_SettleVerticalAtPlus16.l
    btst  #0x3, d3
    bne.opt  MeleeGrabEnemyVariant_LandingWalkSetupReturn
    move.w  #0x10, Mgv_IdleActionTimer(a5)
    move.w  #0x10, MeleeGrabEnemyVariant_IdleCrouchTimer(a5)
MeleeGrabEnemyVariant_EnterIdleAfterLanding:
    move.w  #MeleeGrabEnemyVariant_Phase_IdleStance, MeleeGrabEnemyVariant_LifecyclePhase(a5)
    move.w  #RecControl_RenderMovingTimedPackedCamera, recRenderState(a5)
    move.l  #MeleeGrabEnemyVariant_WallIdleRecoveryMappingAnimation, recMappingFrame(a5)
    move.w  #0x0, recWordMappingTimer(a5)
    andi.b  #~(1<<MeleeGrabStatus_IgnoreHitRecoilBit|1<<MeleeGrabStatus_DefeatDeferredBit)&0xFF, MeleeGrabEnemyVariant_StatusFlags(a5)
    ori.b  #(1<<MeleeGrabStatus_NoAggressionBit|1<<MeleeGrabStatus_NoGrabBit|1<<MeleeGrabStatus_HoldActionBit), MeleeGrabEnemyVariant_StatusFlags(a5)
MeleeGrabEnemyVariant_LandingWalkSetupReturn:
    rts
MeleeGrabEnemyVariant_EnterCompanionStrikeWait:
    move.w  #Mgv_Phase_CompStrikeWait, MeleeGrabEnemyVariant_LifecyclePhase(a5)
    move.w  #RecControl_RenderMovingTimedPackedCamera, recRenderState(a5)
    move.l  #MeleeGrabEnemyVariant_CompanionStrikeWaitMappingAnimation, recMappingFrame(a5)
    move.w  #0x0, recWordMappingTimer(a5)
    move.l  #0x0, recMotionX(a5)
    move.w  #0x20, MeleeGrabEnemyVariant_StrikeWaitTimer(a5)
    subi.w  #0x20, MeleeGrabEnemyVariant_AggressionBudget(a5)
    andi.b  #~(1<<MeleeGrabStatus_IgnoreHitRecoilBit|1<<MeleeGrabStatus_DefeatDeferredBit)&0xFF, MeleeGrabEnemyVariant_StatusFlags(a5)
    ori.b  #(1<<MeleeGrabStatus_NoAggressionBit|1<<MeleeGrabStatus_NoGrabBit|1<<MeleeGrabStatus_HoldActionBit), MeleeGrabEnemyVariant_StatusFlags(a5)
    rts
MeleeGrabEnemyVariant_EnterSlopeCompanionStrikeWait:
    move.w  #Mgv_Phase_SlopeCompWait, MeleeGrabEnemyVariant_LifecyclePhase(a5)
    bra.opt  MeleeGrabEnemyVariant_InitializeCompanionStrike
MeleeGrabEnemyVariant_EnterDashCompanionStrikeWait:
    move.w  #Mgv_Phase_DashCompWait, MeleeGrabEnemyVariant_LifecyclePhase(a5)
MeleeGrabEnemyVariant_InitializeCompanionStrike:
    move.w  #RecControl_RenderMovingTimedPackedCamera, recRenderState(a5)
    move.l  #MeleeGrabEnemyVariant_DashCompanionStrikeWaitMappingAnimation, recMappingFrame(a5)
    move.w  #0x0, recWordMappingTimer(a5)
    move.l  #0x0, recMotionX(a5)
    move.w  #0x20, MeleeGrabEnemyVariant_StrikeWaitTimer(a5)
    subi.w  #0x20, MeleeGrabEnemyVariant_AggressionBudget(a5)
    andi.b  #~(1<<MeleeGrabStatus_IgnoreHitRecoilBit|1<<MeleeGrabStatus_DefeatDeferredBit)&0xFF, MeleeGrabEnemyVariant_StatusFlags(a5)
    ori.b  #(1<<MeleeGrabStatus_NoAggressionBit|1<<MeleeGrabStatus_NoGrabBit|1<<MeleeGrabStatus_HoldActionBit), MeleeGrabEnemyVariant_StatusFlags(a5)
    rts
/* D400 visibility flash is NOT reciprocal: child +58=owner, expected phase50,
 * mask4 and difficulty lifetime48/32/12/6. Owner wait is written only on
 * success; full pool retains its stale +4A timer and still enters phase50. */
MeleeGrabEnemyVariant_EnterBeamLunge:
    move.w  #MeleeGrabEnemyVariant_Phase_BeamLunge, MeleeGrabEnemyVariant_LifecyclePhase(a5)
    move.w  #RecControl_RenderMovingTimedPackedCamera, recRenderState(a5)
    move.l  #MeleeGrabEnemyVariant_BeamLungeEntryMappingAnimation, recMappingFrame(a5)
    move.w  #0x0, recWordMappingTimer(a5)
    move.l  #0x0, recMotionX(a5)
    subi.w  #0x8, MeleeGrabEnemyVariant_AggressionBudget(a5)
    andi.b  #~(1<<MeleeGrabStatus_DefeatDeferredBit)&0xFF, MeleeGrabEnemyVariant_StatusFlags(a5)
    ori.b  #(1<<MeleeGrabStatus_IgnoreHitRecoilBit|1<<MeleeGrabStatus_NoAggressionBit|1<<MeleeGrabStatus_NoGrabBit|1<<MeleeGrabStatus_HoldActionBit), MeleeGrabEnemyVariant_StatusFlags(a5)
    move.l  #RecBounds(0, 16, -8, 8), recPrimaryBoundsLocalTop(a5)
    move.b  #(1<<CollisionList2Bit|1<<CollisionList4Bit|1<<CollisionList6Bit), recCollisionMembership(a5)
    jsr  FindFreeRecord_D400.l
    bne.opt  MeleeGrabEnemyVariant_LinkedCompanionSpawnReturn
    move.w  #ObjectSelector_ParentVisibilityFlashEffect, recType(a0)
    move.w  #RecControl_RenderEnabled|RecControl_CameraLinked, recRenderState(a0)
    move.w  #0x6A4|VDP_TilePriority|VDP_TilePalette3, recTileAttributes(a0)
    move.w  #0x500, recMappingFrame(a0)
    move.w  #SingleSprite_Center16x16, recSingleSpriteXOffset(a0)
    move.w  #MgvBeam_FlashMask, ParentVisibilityFlashEffect_FlashMask(a0)
    move.w  #MeleeGrabEnemyVariant_Phase_BeamLunge, ParentVisibilityFlashEffect_ParentLifecyclePhase(a0)
    move.w  a5, ParentVisibilityFlashEffect_ParentRecord(a0)
    .if GH_OPTIMIZE
    lea.l  MeleeGrabEnemyVariant_BeamCompanionTimerByDifficulty(pc), a1
    .else
    movea.l  #MeleeGrabEnemyVariant_BeamCompanionTimerByDifficulty, a1
    .endif
    move.w  DifficultySetting.w, d0
    move.w  (a1, d0.w), d0
    move.w  d0, ParentVisibilityFlashEffect_Lifetime(a0)
    move.w  d0, MeleeGrabEnemyVariant_BeamWaitTimer(a5)
    move.w  recScreenX(a5), recScreenX(a0)
    move.w  recScreenY(a5), recScreenY(a0)
    subi.w  #0x10, recScreenY(a0)
    btst  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    bne.opt  MeleeGrabEnemyVariant_PositionLinkedCompanionFacingLeft
    addi.w  #0xC, recScreenX(a0)
    rts
MeleeGrabEnemyVariant_PositionLinkedCompanionFacingLeft:
    subi.w  #0xC, recScreenX(a0)
MeleeGrabEnemyVariant_LinkedCompanionSpawnReturn:
    rts

MeleeGrabEnemyVariant_BeamCompanionTimerByDifficulty:
    .2byte  0x0030 /* difficulty 0 */
    .2byte  0x0020 /* difficulty 1 */
    .2byte  0x000C /* difficulty 2 */
    .2byte  0x0006 /* difficulty 3 */

MeleeGrabEnemyVariant_EnterLobShot:
    move.w  #MeleeGrabEnemyVariant_Phase_LobShot, MeleeGrabEnemyVariant_LifecyclePhase(a5)
    move.w  #RecControl_RenderMovingTimedPackedCamera, recRenderState(a5)
    move.l  #MeleeGrabEnemyVariant_LobShotEntryMappingAnimation, recMappingFrame(a5)
    move.w  #0x0, recWordMappingTimer(a5)
    move.l  #0x0, recMotionX(a5)
    move.w  #0x40, MeleeGrabEnemyVariant_LobTimer(a5)
    subi.w  #0x8, MeleeGrabEnemyVariant_AggressionBudget(a5)
    andi.b  #~(1<<MeleeGrabStatus_IgnoreHitRecoilBit|1<<MeleeGrabStatus_DefeatDeferredBit)&0xFF, MeleeGrabEnemyVariant_StatusFlags(a5)
    ori.b  #(1<<MeleeGrabStatus_NoAggressionBit|1<<MeleeGrabStatus_NoGrabBit|1<<MeleeGrabStatus_HoldActionBit), MeleeGrabEnemyVariant_StatusFlags(a5)
    rts
MeleeGrabEnemyVariant_EnterLinkedEffectLaunch:
    move.w  #Mgv_Phase_LinkedLaunch, MeleeGrabEnemyVariant_LifecyclePhase(a5)
    move.w  #RecControl_RenderMovingPacked|RecControl_CameraLinked, recRenderState(a5)
    move.w  #0x0, recWordMappingTimer(a5)
    move.w  #0x0, Mgv_ActionTimerOrLink(a5)
    /* Saved long covers +4C/+4E (aggression reserve); no launch read found. */
    move.l  recMotionX(a5), MeleeGrabEnemyVariant_FrameIndexOrOffsetY(a5)
    move.l  #MeleeGrabEnemyVariant_LinkedEffectLaunchEntryMappingFrame, recMappingFrame(a5)
    andi.b  #~MeleeGrabStatus_ProfileMask&0xFF, MeleeGrabEnemyVariant_StatusFlags(a5)
    rts
MeleeGrabEnemyVariant_EnterSwingEntry:
    move.w  #MeleeGrabEnemyVariant_Phase_SwingEntry, MeleeGrabEnemyVariant_LifecyclePhase(a5)
    subi.w  #0x80, MeleeGrabEnemyVariant_AggressionBudget(a5)
    andi.b  #~(1<<MeleeGrabStatus_IgnoreHitRecoilBit|1<<MeleeGrabStatus_DefeatDeferredBit)&0xFF, MeleeGrabEnemyVariant_StatusFlags(a5)
    ori.b  #(1<<MeleeGrabStatus_NoAggressionBit|1<<MeleeGrabStatus_NoGrabBit|1<<MeleeGrabStatus_HoldActionBit), MeleeGrabEnemyVariant_StatusFlags(a5)
    move.l  #RecBounds(-8, 8, -24, 24), recSecondaryBoundsLocalTop(a5)
    move.l  #RecBounds(-12, 16, -8, 8), recPrimaryBoundsLocalTop(a5)
    move.b  #(1<<CollisionList2Bit|1<<CollisionList4Bit|1<<CollisionList6Bit|1<<CollisionList7Bit), recCollisionMembership(a5)
    rts
MeleeGrabEnemyVariant_EnterGrabEntry:
    move.w  #MeleeGrabEnemyVariant_Phase_GrabEntry, MeleeGrabEnemyVariant_LifecyclePhase(a5)
    andi.b  #~(1<<MeleeGrabStatus_IgnoreHitRecoilBit|1<<MeleeGrabStatus_DefeatDeferredBit)&0xFF, MeleeGrabEnemyVariant_StatusFlags(a5)
    ori.b  #(1<<MeleeGrabStatus_NoAggressionBit|1<<MeleeGrabStatus_NoGrabBit|1<<MeleeGrabStatus_HoldActionBit), MeleeGrabEnemyVariant_StatusFlags(a5)
    move.l  #RecBounds(-8, 8, -24, 24), recSecondaryBoundsLocalTop(a5)
    move.l  #RecBounds(-12, 16, -8, 8), recPrimaryBoundsLocalTop(a5)
    move.b  #(1<<CollisionList2Bit|1<<CollisionList4Bit|1<<CollisionList6Bit|1<<CollisionList7Bit), recCollisionMembership(a5)
    rts
/* Stop X only; keep Y, bounds, membership and links. Frame dispatch normally
 * consumes +40 before this private entry and runs the first timer tick. */
MeleeGrabEnemyVariant_EnterHitRecovery:
    move.w  #MeleeGrabEnemyVariant_Phase_HitRecovery, MeleeGrabEnemyVariant_LifecyclePhase(a5)
    move.w  #RecControl_RenderMovingPacked|RecControl_CameraLinked, recRenderState(a5)
    move.w  #0x0, recWordMappingTimer(a5)
    move.l  #MeleeGrabEnemyVariant_HitRecoveryEntryMappingFrame, recMappingFrame(a5)
    move.w  #0x7, Mgv_HitRecoveryTimer(a5)
    move.l  #0x0, recMotionX(a5)
    andi.b  #~(1<<MeleeGrabStatus_DefeatDeferredBit)&0xFF, MeleeGrabEnemyVariant_StatusFlags(a5)
    ori.b  #(1<<MeleeGrabStatus_IgnoreHitRecoilBit|1<<MeleeGrabStatus_NoAggressionBit|1<<MeleeGrabStatus_NoGrabBit|1<<MeleeGrabStatus_HoldActionBit), MeleeGrabEnemyVariant_StatusFlags(a5)
    rts
MeleeGrabEnemyVariant_ApplyContactDamage:
    move.w  Mgv_ContactVitalitySnap(a5), d0
    sub.w  recDamage(a0), d0
    move.w  d0, recVitality(a5)
/* $C0: VY=-3.5, VX=+/-0.75 away from facing; aggression gains byte1&31 +8
 * with word wrap. Install cached word timing, normal bounds/membership,
 * timers64/0 and flags (old & $F7)|$17; no explicit unlink. */
MeleeGrabEnemyVariant_EnterAirborneDamageRecovery:
    move.w  #Mgv_Phase_AirDmgRecov, MeleeGrabEnemyVariant_LifecyclePhase(a5)
    move.w  #RecControl_RenderMovingTimedPackedCamera, recRenderState(a5)
    move.l  #MeleeGrabEnemyVariant_AirborneDamageRecoveryMappingAnimation, recMappingFrame(a5)
    move.w  #0x0, recWordMappingTimer(a5)
    move.l  #-0x38000, recMotionY(a5)
    move.b  RandomState_Byte1.w, d0
    andi.w  #0x1F, d0
    addq.w  #0x8, d0
    add.w  d0, MeleeGrabEnemyVariant_AggressionBudget(a5)
    andi.b  #~(1<<MeleeGrabStatus_DefeatDeferredBit)&0xFF, MeleeGrabEnemyVariant_StatusFlags(a5)
    ori.b  #(1<<MeleeGrabStatus_IgnoreHitRecoilBit|1<<MeleeGrabStatus_NoAggressionBit|1<<MeleeGrabStatus_NoGrabBit|1<<MeleeGrabStatus_HoldActionBit), MeleeGrabEnemyVariant_StatusFlags(a5)
    move.l  #RecBounds(-12, 16, -8, 8), recPrimaryBoundsLocalTop(a5)
    move.b  #(1<<CollisionList2Bit|1<<CollisionList4Bit|1<<CollisionList6Bit), recCollisionMembership(a5)
    move.w  #0x40, Mgv_ActionTimerOrLink(a5)
    move.w  #0x0, MeleeGrabEnemyVariant_TimerOrOffsetX(a5)
    move.w  recTileAttributes(a5), d0
    andi.w  #VDP_TileHFlip, d0
    beq.opt  MeleeGrabEnemyVariant_SetHitRecoveryMotionLeft
    move.l  #0xC000, recMotionX(a5)
    rts
MeleeGrabEnemyVariant_SetHitRecoveryMotionLeft:
    move.l  #-0xC000, recMotionX(a5)
    rts
/* The public-frame path consumes only pending +40, not collision partner +42.
 * $108 saves self vitality at +4A for later contact damage or restoration;
 * installs timer16/direct cached mapping and stops X, retaining Y and links. */
MeleeGrabEnemyVariant_StartCloseRangeAttack:
    jsr  TargetingLaunchSupport_ConsumePendingTarget.l
MeleeGrabEnemyVariant_EnterCloseRangeAttack:
    move.w  #MeleeGrabEnemyVariant_Phase_CloseRangeAttack, MeleeGrabEnemyVariant_LifecyclePhase(a5)
    move.w  #RecControl_RenderMovingPacked|RecControl_CameraLinked, recRenderState(a5)
    move.l  #MeleeGrabEnemyVariant_CloseRangeAttackEntryMappingFrame, recMappingFrame(a5)
    move.w  #0x0, recWordMappingTimer(a5)
    move.w  #0x10, Mgv_ContactDuration(a5)
    move.l  #0x0, recMotionX(a5)
    move.w  recVitality(a5), Mgv_ContactVitalitySnap(a5)
    ori.b  #MeleeGrabStatus_ProfileMask, MeleeGrabEnemyVariant_StatusFlags(a5)
    move.l  #RecBounds(-12, 16, -8, 8), recPrimaryBoundsLocalTop(a5)
    move.b  #(1<<CollisionList2Bit|1<<CollisionList4Bit|1<<CollisionList6Bit), recCollisionMembership(a5)
    rts
/* Credit packed-BCD 3300 via collision-policy bits7/6, scene request bit1, clear
 * membership/vitality; keep links (frame already consumes pending +40).
 * Enter C4 with VY=-2, VX=+/-0.5 and direct cached death frame. */
MeleeGrabEnemyVariant_HandleDefeat:
    move.l  #0x3300, d0 /* 3,300 pts (BCD) */
    jsr  AwardScore.l
    bset  #MgvScene_CadenceResetBit, MeleeGrabEnemyVariant_SceneFlags.w
    move.b  #CollisionMembership_None, recCollisionMembership(a5)
    move.w  #0x0, recWordMappingTimer(a5)
    move.w  #0x0, recVitality(a5)
MeleeGrabEnemyVariant_EnterDeathFall:
    move.w  #MeleeGrabEnemyVariant_Phase_DeathFall, MeleeGrabEnemyVariant_LifecyclePhase(a5)
    move.w  #RecControl_RenderMovingPacked|RecControl_CameraLinked, recRenderState(a5)
    move.l  #MeleeGrabEnemyVariant_DeathEntryMappingFrame, recMappingFrame(a5)
    /* Retained +4A seed; death states do not read it as a countdown. */
    move.w  #0x20, MeleeGrabEnemyVariant_TimerOrOffsetX(a5)
    ori.b  #MeleeGrabStatus_ProfileMask, MeleeGrabEnemyVariant_StatusFlags(a5)
    move.l  #-0x20000, recMotionY(a5)
    btst  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    beq.opt  MeleeGrabEnemyVariant_DeathFall_SetExitMotionLeft
    move.l  #0x8000, recMotionX(a5)
    rts
MeleeGrabEnemyVariant_DeathFall_SetExitMotionLeft:
    move.l  #-0x8000, recMotionX(a5)
    rts
/* Initial $80 presentation and damage32; keep motion, vitality, links and
 * primary bounds. +48=16 is a retained seed, not consumed by throw states. */
MeleeGrabEnemyVariant_EnterThrowRecovery:
    move.w  #MeleeGrabEnemyVariant_Phase_ThrowRecovery, MeleeGrabEnemyVariant_LifecyclePhase(a5)
    move.w  #0x0, recWordMappingTimer(a5)
    move.l  #MeleeGrabEnemyVariant_ThrowRecoveryMappingAnimation, recMappingFrame(a5)
    move.w  #RecControl_RenderMovingTimedPackedCamera, recRenderState(a5)
    move.w  #0x10, Mgv_ActionTimerOrLink(a5)
    move.w  #0x20, recDamage(a5)
    move.l  #RecBounds(-8, 8, -8, 8), recSecondaryBoundsLocalTop(a5)
    move.b  #(1<<CollisionList1Bit|1<<CollisionList4Bit|1<<CollisionList6Bit), recCollisionMembership(a5)
    move.b  #CollisionPolicy_AttackTagMask, recCollisionPolicy(a5)
    andi.b  #~(1<<MeleeGrabStatus_IgnoreHitRecoilBit|1<<MeleeGrabStatus_DefeatDeferredBit)&0xFF, MeleeGrabEnemyVariant_StatusFlags(a5)
    ori.b  #(1<<MeleeGrabStatus_NoAggressionBit|1<<MeleeGrabStatus_NoGrabBit|1<<MeleeGrabStatus_HoldActionBit), MeleeGrabEnemyVariant_StatusFlags(a5)
    rts
MeleeGrabEnemyVariant_EnterKnockbackRecoverySelection:
    move.w  #Mgv_Phase_KbRecovSel, MeleeGrabEnemyVariant_LifecyclePhase(a5)
    btst  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    bne.opt  MeleeGrabEnemyVariant_KnockbackRecoverySelection_SetMotionFacingLeft
    move.l  #0x10000, recMotionX(a5)
    rts
MeleeGrabEnemyVariant_KnockbackRecoverySelection_SetMotionFacingLeft:
    move.l  #-0x10000, recMotionX(a5)
    rts
MeleeGrabEnemyVariant_NoReaction:
    rts
/* Table handlers retain D0 distance/D5 Y from dispatch across chance rolls.
 * Landing: success$6F swings only if distance<12; failure tests Y [-24,23]
 * for strike$98, then light$A0. Grounded: above -24 light, below +24 Idle,
 * otherwise grab$74. Other handlers use the thresholds beside their branches.
 * Chance uses wrapped rank/range/PRNG, not DifficultySetting itself. */
MeleeGrabEnemyVariant_ReactionLanding:
    move.w  #0x6F, d6
    jsr  MeleeGrabEnemy_RollReactionChance.l
    bcs.opt  MeleeGrabEnemyVariant_ReactionLanding_SelectRecovery
    cmpi.w  #0xC, d0
    bpl.opt  MeleeGrabEnemyVariant_ReactionLanding_Return
    bra.w  MeleeGrabEnemyVariant_EnterSwingEntry
MeleeGrabEnemyVariant_ReactionLanding_SelectRecovery:
    cmpi.w  #0xFFE8, d5
    bmi.opt  MeleeGrabEnemyVariant_ReactionLanding_TryKnockbackFlight
    cmpi.w  #0x18, d5
    bpl.w  MeleeGrabEnemyVariant_TryEnterIdleAfterLanding
    move.w  #0x98, d6
    jsr  MeleeGrabEnemy_RollReactionChance.l
    bcc.w  MeleeGrabEnemyVariant_EnterCompanionStrikeWait
MeleeGrabEnemyVariant_ReactionLanding_TryKnockbackFlight:
    move.w  #0xA0, d6
    jsr  MeleeGrabEnemy_RollReactionChance.l
    bcc.w  MeleeGrabEnemyVariant_EnterKnockbackFlightLight
MeleeGrabEnemyVariant_ReactionLanding_Return:
    rts
MeleeGrabEnemyVariant_ReactionGrounded:
    cmpi.w  #0xFFE8, d5
    bmi.w  MeleeGrabEnemyVariant_EnterKnockbackFlightLight
    cmpi.w  #0x18, d5
    bpl.w  MeleeGrabEnemyVariant_TryEnterIdleAfterLanding
    move.w  #0x74, d6
    jsr  MeleeGrabEnemy_RollReactionChance.l
    bcc.w  MeleeGrabEnemyVariant_EnterGrabEntry
    rts
/* No maintained entry to this post-return alignment path. */
MeleeGrabEnemyVariant_UnrootedGroundedAlignment:
    move.w  d5, d5
    bmi.opt  MeleeGrabEnemyVariant_ReactionGrounded_CheckAlignment
    cmpi.w  #0x18, d5
    bpl.w  MeleeGrabEnemyVariant_TryEnterIdleAfterLanding
MeleeGrabEnemyVariant_ReactionGrounded_CheckAlignment:
    move.w  d1, d1
    bpl.opt  MeleeGrabEnemyVariant_ReactionGrounded_CheckAlignmentFacingRight
    btst  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    beq.w  MeleeGrabEnemyVariant_ResetAfterCollision
    rts
MeleeGrabEnemyVariant_ReactionGrounded_CheckAlignmentFacingRight:
    btst  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    bne.w  MeleeGrabEnemyVariant_ResetAfterCollision
    rts
MeleeGrabEnemyVariant_ReactionBeamOrKnockback:
    cmpi.w  #Difficulty_Hard, DifficultySetting.w
    bmi.opt  MeleeGrabEnemyVariant_ReactionBeam_TryKnockbackFlight
    move.w  #0x8, d6
    jsr  MeleeGrabEnemy_RollReactionChance.l
    bcc.w  MeleeGrabEnemyVariant_EnterBeamLunge
MeleeGrabEnemyVariant_ReactionBeam_TryKnockbackFlight:
    move.w  #0x80, d6
    jsr  MeleeGrabEnemy_RollReactionChance.l
    bcc.w  MeleeGrabEnemyVariant_EnterKnockbackFlightLight
    rts
MeleeGrabEnemyVariant_ReactionCharge:
    move.w  #0x8, d6
    jsr  MeleeGrabEnemy_RollReactionChance.l
    bcc.w  MeleeGrabEnemyVariant_EnterOrKeepChargeSelection
    rts
MeleeGrabEnemyVariant_ReactionAimedShot:
    move.w  RandomState.w, d0
    andi.w  #0xF, d0
    beq.w  MeleeGrabEnemyVariant_EnterAimedShotWindup
    rts
MeleeGrabEnemyVariant_ReactionTargetAbove:
    cmpi.w  #0xFFE8, d5
    bmi.opt  MeleeGrabEnemyVariant_ReactionTargetAbove_TryKnockbackFlight
    cmpi.w  #0x18, d5
    bpl.w  MeleeGrabEnemyVariant_TryEnterIdleAfterLanding
    rts
MeleeGrabEnemyVariant_ReactionTargetAbove_TryKnockbackFlight:
    move.w  #0xA0, d6
    jsr  MeleeGrabEnemy_RollReactionChance.l
    bcc.w  MeleeGrabEnemyVariant_EnterKnockbackFlightLight
    rts
MeleeGrabEnemyVariant_ReactionTargetAboveMedium:
    cmpi.w  #0xFFE8, d5
    bmi.opt  MeleeGrabEnemyVariant_ReactionTargetAboveMedium_TryKnockbackFlight
    cmpi.w  #0x18, d5
    bpl.w  MeleeGrabEnemyVariant_TryEnterIdleAfterLanding
    rts
MeleeGrabEnemyVariant_ReactionTargetAboveMedium_TryKnockbackFlight:
    move.w  #0xA0, d6
    jsr  MeleeGrabEnemy_RollReactionChance.l
    bcc.w  MeleeGrabEnemyVariant_EnterKnockbackFlightMedium
    rts
MeleeGrabEnemyVariant_ReactionLobShot:
    move.w  #0x8, d6
    jsr  MeleeGrabEnemy_RollReactionChance.l
    bcc.w  MeleeGrabEnemyVariant_EnterLobShot
    rts
MeleeGrabEnemyVariant_ReactionDashCompanionStrike:
    move.w  #0x98, d6
    jsr  MeleeGrabEnemy_RollReactionChance.l
MeleeGrabEnemyVariant_ResolveDashCompanionStrikeRoll:
    bcc.w  MeleeGrabEnemyVariant_EnterDashCompanionStrikeWait
    rts
MeleeGrabEnemyVariant_ReactionGrabAimedShot:
    move.w  #0x8, d6
    jsr  MeleeGrabEnemy_RollReactionChance.l
    bcc.w  MeleeGrabEnemyVariant_EnterGrabAimedShot
    rts
MeleeGrabEnemyVariant_ResolveWallCollision:
    move.w  #0x10, d1
    jsr  MapCollision_SettleVerticalAtYOffset.l
    bne.w  MeleeGrabEnemyVariant_ResetAfterCollision
    bra.w  MeleeGrabEnemyVariant_ResetTimersAndEnterIdle
/* Counter &15 cadence; every negative target Y delta enters coarse dispatch,
 * nonnegative >=24 resets movement. X is masked by $7FE0, rejected at256.
 * Combined row/column wraps through $3E; relative word is SIGN-extended.
 * The 33rd serialized table word cannot be selected by this mask.
 * @input A5.l initialized cached Soldier; readable map/links, writable reaction state
 * @trash D0-D3 D5-D7 A0 A1
 * @preserve D4 A2-A6
 * @effect target query and selected reaction's owner/linked state and sound requests
 * @note any row WORD folds into four rows; CCR/X belongs to the selected tail.
 *       No direct ports; valid reaction tails return with balanced stack. */
MeleeGrabEnemyVariant_DispatchSlopeReaction:
    move.w  MeleeGrabEnemyVariant_ActionCounter(a5), d0
    andi.w  #0xF, d0
    .if GH_OPTIMIZE
    bne.s  MeleeGrabEnemyVariant_DispatchSlopeReaction_Return
    .else
    bne.w  MeleeGrabEnemyVariant_NoReaction
    .endif
    jsr  DeltaToNearerPlayer.l
    tst.w  d5
    bmi.opt  MeleeGrabEnemyVariant_DispatchCoarseReaction
    cmpi.w  #0x18, d5
    bpl.w  MeleeGrabEnemyVariant_ResetTimersAndEnterIdle
MeleeGrabEnemyVariant_DispatchCoarseReaction:
    move.w  d0, d3
    andi.w  #0x7FE0, d3
    cmpi.w  #0x100, d3
    .if GH_OPTIMIZE
    bpl.s  MeleeGrabEnemyVariant_DispatchSlopeReaction_Return
    .else
    bpl.w  MeleeGrabEnemyVariant_NoReaction
    .endif
    asr.w  #0x4, d3
    add.w  Mgv_VariantOrReactionRow(a5), d3
    andi.w  #0x3E, d3
    .if GH_OPTIMIZE
    lea.l  MeleeGrabEnemyVariant_NoReaction(pc), a0
    adda.w  MeleeGrabEnemyVariant_CoarseReactionTable(pc, d3.w), a0
    .else
    movea.l  #MeleeGrabEnemyVariant_CoarseReactionTable, a0
    movea.w  (a0, d3.w), a0
    adda.l  #MeleeGrabEnemyVariant_NoReaction, a0
    .endif
    jmp  (a0)
    .if GH_OPTIMIZE
MeleeGrabEnemyVariant_DispatchSlopeReaction_Return:
    rts
    .endif

MeleeGrabEnemyVariant_CoarseReactionTable:
/* row $00 */
    MeleeReactionSigned MeleeGrabEnemyVariant_ReactionDashCompanionStrike, MeleeGrabEnemyVariant_NoReaction
    MeleeReactionSigned MeleeGrabEnemyVariant_ReactionGrabAimedShot, MeleeGrabEnemyVariant_NoReaction
    MeleeReactionSigned MeleeGrabEnemyVariant_ReactionGrabAimedShot, MeleeGrabEnemyVariant_NoReaction
    MeleeReactionSigned MeleeGrabEnemyVariant_ReactionGrabAimedShot, MeleeGrabEnemyVariant_NoReaction
    MeleeReactionSigned MeleeGrabEnemyVariant_ReactionGrabAimedShot, MeleeGrabEnemyVariant_NoReaction
    MeleeReactionSigned MeleeGrabEnemyVariant_ReactionGrabAimedShot, MeleeGrabEnemyVariant_NoReaction
    MeleeReactionSigned MeleeGrabEnemyVariant_ReactionGrabAimedShot, MeleeGrabEnemyVariant_NoReaction
    MeleeReactionSigned MeleeGrabEnemyVariant_ReactionGrabAimedShot, MeleeGrabEnemyVariant_NoReaction
/* row $10 */
    MeleeReactionSigned MeleeGrabEnemyVariant_ReactionDashCompanionStrike, MeleeGrabEnemyVariant_NoReaction
    MeleeReactionSigned MeleeGrabEnemyVariant_NoReaction, MeleeGrabEnemyVariant_NoReaction
    MeleeReactionSigned MeleeGrabEnemyVariant_NoReaction, MeleeGrabEnemyVariant_NoReaction
    MeleeReactionSigned MeleeGrabEnemyVariant_ReactionGrabAimedShot, MeleeGrabEnemyVariant_NoReaction
    MeleeReactionSigned MeleeGrabEnemyVariant_NoReaction, MeleeGrabEnemyVariant_NoReaction
    MeleeReactionSigned MeleeGrabEnemyVariant_NoReaction, MeleeGrabEnemyVariant_NoReaction
    MeleeReactionSigned MeleeGrabEnemyVariant_ReactionGrabAimedShot, MeleeGrabEnemyVariant_NoReaction
    MeleeReactionSigned MeleeGrabEnemyVariant_NoReaction, MeleeGrabEnemyVariant_NoReaction
/* row $20 */
    MeleeReactionSigned MeleeGrabEnemyVariant_ReactionGrabAimedShot, MeleeGrabEnemyVariant_NoReaction
    MeleeReactionSigned MeleeGrabEnemyVariant_ReactionGrabAimedShot, MeleeGrabEnemyVariant_NoReaction
    MeleeReactionSigned MeleeGrabEnemyVariant_NoReaction, MeleeGrabEnemyVariant_NoReaction
    MeleeReactionSigned MeleeGrabEnemyVariant_ReactionGrabAimedShot, MeleeGrabEnemyVariant_NoReaction
    MeleeReactionSigned MeleeGrabEnemyVariant_ReactionGrabAimedShot, MeleeGrabEnemyVariant_NoReaction
    MeleeReactionSigned MeleeGrabEnemyVariant_NoReaction, MeleeGrabEnemyVariant_NoReaction
    MeleeReactionSigned MeleeGrabEnemyVariant_ReactionGrabAimedShot, MeleeGrabEnemyVariant_NoReaction
    MeleeReactionSigned MeleeGrabEnemyVariant_ReactionGrabAimedShot, MeleeGrabEnemyVariant_NoReaction
/* row $30 */
    MeleeReactionSigned MeleeGrabEnemyVariant_ReactionDashCompanionStrike, MeleeGrabEnemyVariant_NoReaction
    MeleeReactionSigned MeleeGrabEnemyVariant_ReactionGrabAimedShot, MeleeGrabEnemyVariant_NoReaction
    MeleeReactionSigned MeleeGrabEnemyVariant_ReactionGrabAimedShot, MeleeGrabEnemyVariant_NoReaction
    MeleeReactionSigned MeleeGrabEnemyVariant_ReactionGrabAimedShot, MeleeGrabEnemyVariant_NoReaction
    MeleeReactionSigned MeleeGrabEnemyVariant_NoReaction, MeleeGrabEnemyVariant_NoReaction
    MeleeReactionSigned MeleeGrabEnemyVariant_NoReaction, MeleeGrabEnemyVariant_NoReaction
    MeleeReactionSigned MeleeGrabEnemyVariant_NoReaction, MeleeGrabEnemyVariant_NoReaction
    MeleeReactionSigned MeleeGrabEnemyVariant_NoReaction, MeleeGrabEnemyVariant_NoReaction
    .2byte  MeleeGrabEnemyVariant_NoReaction-MeleeGrabEnemyVariant_NoReaction /* ANDI.W #$3E index $40 */

/* Counter &7 cadence, no Y prefilter or row bound. X mask/rejection matches
 * coarse; combined row/column clears only bit0. Relative word is ZERO-extended,
 * unlike coarse. Tail enters a reaction body; no uniform public CCR result.
 * @input A5.l initialized cached Soldier; reaction row $01..$61 step $10, valid map/links
 * @trash D0-D7 A0 A1
 * @preserve A2-A6
 * @effect target query and selected reaction's owner/linked fields and sound requests
 * @note not inputs: D4 - successful wall settlement supplies the response before use.
 * @note odd authored rows become even only after adding the distance column.
 *       $FFFE is alignment, not a range check; no ports, stack balanced in domain. */
MeleeGrabEnemyVariant_DispatchDistanceReaction:
    .if (. - MeleeGrabEnemyVariant_CoarseReactionTable) != 4*MeleeReaction_RowBytes+MeleeReaction_OffsetBytes
    .error "coarse reactions require 32 selectable offsets and one padding WORD"
    .endif
    move.w  MeleeGrabEnemyVariant_ActionCounter(a5), d0
    andi.w  #0x7, d0
    .if GH_OPTIMIZE
    bne.s  MeleeGrabEnemyVariant_DispatchDistanceReaction_Return
    .else
    bne.w  MeleeGrabEnemyVariant_NoReaction
    .endif
    jsr  DeltaToNearerPlayer.l
    move.w  d0, d3
    andi.w  #0x7FE0, d3
    cmpi.w  #0x100, d3
    .if GH_OPTIMIZE
    bpl.s  MeleeGrabEnemyVariant_DispatchDistanceReaction_Return
    .else
    bpl.w  MeleeGrabEnemyVariant_NoReaction
    .endif
    asr.w  #0x4, d3
    add.w  Mgv_VariantOrReactionRow(a5), d3
    andi.w  #0xFFFE, d3
    .if GH_OPTIMIZE
    lea.l  MeleeGrabEnemyVariant_NoReaction(pc), a0
    adda.w  MeleeGrabEnemyVariant_DistanceReactionTable(pc, d3.w), a0
    .else
    movea.l  #MeleeGrabEnemyVariant_DistanceReactionTable, a0
    move.w  (a0, d3.w), d3
    andi.l  #0xFFFF, d3
    addi.l  #MeleeGrabEnemyVariant_NoReaction, d3
    movea.l  d3, a0
    .endif
    jmp  (a0)
    .if GH_OPTIMIZE
MeleeGrabEnemyVariant_DispatchDistanceReaction_Return:
    rts
    .endif

MeleeGrabEnemyVariant_DistanceReactionTable:
/* row $00 */
    MeleeReactionUnsigned MeleeGrabEnemyVariant_ReactionLanding, MeleeGrabEnemyVariant_NoReaction
    MeleeReactionUnsigned MeleeGrabEnemyVariant_ReactionBeamOrKnockback, MeleeGrabEnemyVariant_NoReaction
    MeleeReactionUnsigned MeleeGrabEnemyVariant_ReactionBeamOrKnockback, MeleeGrabEnemyVariant_NoReaction
    MeleeReactionUnsigned MeleeGrabEnemyVariant_ReactionBeamOrKnockback, MeleeGrabEnemyVariant_NoReaction
    MeleeReactionUnsigned MeleeGrabEnemyVariant_ReactionBeamOrKnockback, MeleeGrabEnemyVariant_NoReaction
    MeleeReactionUnsigned MeleeGrabEnemyVariant_NoReaction, MeleeGrabEnemyVariant_NoReaction
    MeleeReactionUnsigned MeleeGrabEnemyVariant_NoReaction, MeleeGrabEnemyVariant_NoReaction
    MeleeReactionUnsigned MeleeGrabEnemyVariant_ReactionCharge, MeleeGrabEnemyVariant_NoReaction

/* row $10 */
    MeleeReactionUnsigned MeleeGrabEnemyVariant_ReactionLanding, MeleeGrabEnemyVariant_NoReaction
    MeleeReactionUnsigned MeleeGrabEnemyVariant_ReactionTargetAboveMedium, MeleeGrabEnemyVariant_NoReaction
    MeleeReactionUnsigned MeleeGrabEnemyVariant_ReactionTargetAboveMedium, MeleeGrabEnemyVariant_NoReaction
    MeleeReactionUnsigned MeleeGrabEnemyVariant_ReactionTargetAbove, MeleeGrabEnemyVariant_NoReaction
    MeleeReactionUnsigned MeleeGrabEnemyVariant_ReactionAimedShot, MeleeGrabEnemyVariant_NoReaction
    MeleeReactionUnsigned MeleeGrabEnemyVariant_ReactionAimedShot, MeleeGrabEnemyVariant_NoReaction
    MeleeReactionUnsigned MeleeGrabEnemyVariant_ReactionCharge, MeleeGrabEnemyVariant_NoReaction
    MeleeReactionUnsigned MeleeGrabEnemyVariant_ReactionAimedShot, MeleeGrabEnemyVariant_NoReaction

/* row $20 */
    MeleeReactionUnsigned MeleeGrabEnemyVariant_ReactionGrounded, MeleeGrabEnemyVariant_NoReaction
    MeleeReactionUnsigned MeleeGrabEnemyVariant_ReactionTargetAbove, MeleeGrabEnemyVariant_NoReaction
    MeleeReactionUnsigned MeleeGrabEnemyVariant_NoReaction, MeleeGrabEnemyVariant_NoReaction
    MeleeReactionUnsigned MeleeGrabEnemyVariant_ReactionTargetAbove, MeleeGrabEnemyVariant_NoReaction
    MeleeReactionUnsigned MeleeGrabEnemyVariant_NoReaction, MeleeGrabEnemyVariant_NoReaction
    MeleeReactionUnsigned MeleeGrabEnemyVariant_ReactionTargetAbove, MeleeGrabEnemyVariant_NoReaction
    MeleeReactionUnsigned MeleeGrabEnemyVariant_NoReaction, MeleeGrabEnemyVariant_NoReaction
    MeleeReactionUnsigned MeleeGrabEnemyVariant_ReactionCharge, MeleeGrabEnemyVariant_NoReaction

/* row $30 */
    MeleeReactionUnsigned MeleeGrabEnemyVariant_ReactionGrounded, MeleeGrabEnemyVariant_NoReaction
    MeleeReactionUnsigned MeleeGrabEnemyVariant_ReactionTargetAbove, MeleeGrabEnemyVariant_NoReaction
    MeleeReactionUnsigned MeleeGrabEnemyVariant_ReactionLobShot, MeleeGrabEnemyVariant_NoReaction
    MeleeReactionUnsigned MeleeGrabEnemyVariant_ReactionLobShot, MeleeGrabEnemyVariant_NoReaction
    MeleeReactionUnsigned MeleeGrabEnemyVariant_ReactionLobShot, MeleeGrabEnemyVariant_NoReaction
    MeleeReactionUnsigned MeleeGrabEnemyVariant_ReactionTargetAbove, MeleeGrabEnemyVariant_NoReaction
    MeleeReactionUnsigned MeleeGrabEnemyVariant_ReactionTargetAbove, MeleeGrabEnemyVariant_NoReaction
    MeleeReactionUnsigned MeleeGrabEnemyVariant_ReactionCharge, MeleeGrabEnemyVariant_NoReaction

/* row $40 */
    MeleeReactionUnsigned MeleeGrabEnemyVariant_ReactionLanding, MeleeGrabEnemyVariant_NoReaction
    MeleeReactionUnsigned MeleeGrabEnemyVariant_ReactionTargetAbove, MeleeGrabEnemyVariant_NoReaction
    MeleeReactionUnsigned MeleeGrabEnemyVariant_ReactionBeamOrKnockback, MeleeGrabEnemyVariant_NoReaction
    MeleeReactionUnsigned MeleeGrabEnemyVariant_ReactionTargetAbove, MeleeGrabEnemyVariant_NoReaction
    MeleeReactionUnsigned MeleeGrabEnemyVariant_ReactionLobShot, MeleeGrabEnemyVariant_NoReaction
    MeleeReactionUnsigned MeleeGrabEnemyVariant_ReactionLobShot, MeleeGrabEnemyVariant_NoReaction
    MeleeReactionUnsigned MeleeGrabEnemyVariant_ReactionLobShot, MeleeGrabEnemyVariant_NoReaction
    MeleeReactionUnsigned MeleeGrabEnemyVariant_NoReaction, MeleeGrabEnemyVariant_NoReaction

/* row $50 */
    MeleeReactionUnsigned MeleeGrabEnemyVariant_ReactionGrounded, MeleeGrabEnemyVariant_NoReaction
    MeleeReactionUnsigned MeleeGrabEnemyVariant_ReactionBeamOrKnockback, MeleeGrabEnemyVariant_NoReaction
    MeleeReactionUnsigned MeleeGrabEnemyVariant_ReactionTargetAbove, MeleeGrabEnemyVariant_NoReaction
    MeleeReactionUnsigned MeleeGrabEnemyVariant_ReactionTargetAbove, MeleeGrabEnemyVariant_NoReaction
    MeleeReactionUnsigned MeleeGrabEnemyVariant_NoReaction, MeleeGrabEnemyVariant_NoReaction
    MeleeReactionUnsigned MeleeGrabEnemyVariant_NoReaction, MeleeGrabEnemyVariant_NoReaction
    MeleeReactionUnsigned MeleeGrabEnemyVariant_ReactionCharge, MeleeGrabEnemyVariant_NoReaction
    MeleeReactionUnsigned MeleeGrabEnemyVariant_NoReaction, MeleeGrabEnemyVariant_NoReaction

/* row $60 */
    MeleeReactionUnsigned MeleeGrabEnemyVariant_ReactionGrounded, MeleeGrabEnemyVariant_NoReaction
    MeleeReactionUnsigned MeleeGrabEnemyVariant_ReactionLobShot, MeleeGrabEnemyVariant_NoReaction
    MeleeReactionUnsigned MeleeGrabEnemyVariant_ReactionLobShot, MeleeGrabEnemyVariant_NoReaction
    MeleeReactionUnsigned MeleeGrabEnemyVariant_ReactionLobShot, MeleeGrabEnemyVariant_NoReaction
    MeleeReactionUnsigned MeleeGrabEnemyVariant_ReactionBeamOrKnockback, MeleeGrabEnemyVariant_NoReaction
    MeleeReactionUnsigned MeleeGrabEnemyVariant_ReactionBeamOrKnockback, MeleeGrabEnemyVariant_NoReaction
    MeleeReactionUnsigned MeleeGrabEnemyVariant_ReactionLobShot, MeleeGrabEnemyVariant_NoReaction
    MeleeReactionUnsigned MeleeGrabEnemyVariant_ReactionLobShot, MeleeGrabEnemyVariant_NoReaction

/* 8.8 countdown, decremented by $100 AFTER the state update each frame. */
MeleeGrabEnemyVariant_HitFlashDurationByDifficulty:
    .if (. - MeleeGrabEnemyVariant_DistanceReactionTable) != 7*MeleeReaction_RowBytes
    .error "fine reactions require seven eight-column rows"
    .endif
    .2byte  0x4000 /* difficulty 0 */
    .2byte  0x5000 /* difficulty 1 */
    .2byte  0x6000 /* difficulty 2 */
    .2byte  0x6200 /* difficulty 3 */

MeleeGrabEnemyVariant_VariantDefinitions:
/* Ten 16-byte authored rows: reaction offset, flags, vitality, aggression
 * reserve, integer spawn X/Y, two retained tail words not read by Initialize.
 * Authored reaction offsets are odd; reaction dispatch clears bit0 later. */
/*
 * variant 0
 */
    .2byte  0x0001,0x0282 /* reaction row, behaviour flags -> $06/$56 */
    .2byte  0x00F0,0x0200 /* health -> $24, reserve -> $4E */
    .2byte  0x01C0,0x0138 /* spawn X -> $10, spawn Y -> $14 */
    .2byte  0x0000,0x0000

/*
 * variant 1
 */
    .2byte  0x0011,0x1482 /* reaction row, behaviour flags -> $06/$56 */
    .2byte  0x0118,0x02AA /* health -> $24, reserve -> $4E */
    .2byte  0x01C0,0x0138 /* spawn X -> $10, spawn Y -> $14 */
    .2byte  0x0000,0x0000

/*
 * variant 2
 */
    .2byte  0x0001,0x0202 /* reaction row, behaviour flags -> $06/$56 */
    .2byte  0x012C,0x0100 /* health -> $24, reserve -> $4E */
    .2byte  0x01C0,0x0138 /* spawn X -> $10, spawn Y -> $14 */
    .2byte  0x0000,0x0000

/*
 * variant 3
 */
    .2byte  0x0021,0x0602 /* reaction row, behaviour flags -> $06/$56 */
    .2byte  0x012C,0x0100 /* health -> $24, reserve -> $4E */
    .2byte  0x0120,0x0080 /* spawn X -> $10, spawn Y -> $14 */
    .2byte  0x0000,0x0000

/*
 * variant 4
 */
    .2byte  0x0001,0x0202 /* reaction row, behaviour flags -> $06/$56 */
    .2byte  0x012C,0x0100 /* health -> $24, reserve -> $4E */
    .2byte  0x0120,0x0080 /* spawn X -> $10, spawn Y -> $14 */
    .2byte  0x0000,0x0000

/*
 * variant 5
 */
    .2byte  0x0031,0x1882 /* reaction row, behaviour flags -> $06/$56 */
    .2byte  0x0280,0x00B4 /* health -> $24, reserve -> $4E */
    .2byte  0x01C0,0x0148 /* spawn X -> $10, spawn Y -> $14 */
    .2byte  0x0000,0x0000

/*
 * variant 6
 */
    .2byte  0x0041,0x0682 /* reaction row, behaviour flags -> $06/$56 */
    .2byte  0x02F8,0x00F0 /* health -> $24, reserve -> $4E */
    .2byte  0x01C0,0x0148 /* spawn X -> $10, spawn Y -> $14 */
    .2byte  0x0000,0x0000

/*
 * variant 7
 */
    .2byte  0x0051,0x1C82 /* reaction row, behaviour flags -> $06/$56 */
    .2byte  0x037A,0x0168 /* health -> $24, reserve -> $4E */
    .2byte  0x01C0,0x0148 /* spawn X -> $10, spawn Y -> $14 */
    .2byte  0x0000,0x0000

/*
 * variant 8
 */
    .2byte  0x0001,0x0682 /* reaction row, behaviour flags -> $06/$56 */
    .2byte  0x037A,0x03DA /* health -> $24, reserve -> $4E */
    .2byte  0x01C0,0x0148 /* spawn X -> $10, spawn Y -> $14 */
    .2byte  0x0000,0x0000

/*
 * variant 9
 */
    .2byte  0x0061,0x1C02 /* reaction row, behaviour flags -> $06/$56 */
    .2byte  0x04BA,0x03E7 /* health -> $24, reserve -> $4E */
    .2byte  0x0190,0x0080 /* spawn X -> $10, spawn Y -> $14 */
    .2byte  0x0000,0x0000
