/* MODULE OWNERSHIP */
/* @module melee_grab_enemy_controller $02AECE $02D40E */
/* @region m68k_code mge_update_entry $02AECE $02B0B8 */
/* @region pointer_table mge_lifecycle_phase_table $02B0B8 $02B1DC */
/* @region m68k_code mge_initialize_phase $02B1DC $02B294 */
/* @region structured_data mge_difficulty_masks $02B294 $02B29C */
/* @region m68k_code mge_walk_right_phase $02B29C $02B370 */
/* @region pointer_table mge_walk_right_animations $02B370 $02B384 */
/* @region structured_data mge_walk_right_velocities $02B384 $02B398 */
/* @region structured_data mge_walk_right_next_phases $02B398 $02B3A2 */
/* @region m68k_code mge_walk_left_phase $02B3A2 $02B42A */
/* @region pointer_table mge_walk_left_animations $02B42A $02B43E */
/* @region structured_data mge_walk_left_velocities $02B43E $02B452 */
/* @region structured_data mge_walk_left_next_phases $02B452 $02B45C */
/* @region m68k_code mge_combat_and_grab_phases $02B45C $02BFF8 */
/* @region structured_data mge_hold_change_budgets $02BFF8 $02C000 */
/* @region m68k_code mge_rolling_negative_x $02C000 $02C06C */
/* @region structured_data mge_rolling_negative_targets $02C06C $02C080 */
/* @region m68k_code mge_rolling_positive_x $02C080 $02C0EC */
/* @region structured_data mge_rolling_positive_targets $02C0EC $02C100 */
/* @region m68k_code mge_post_roll_and_swing_phases $02C100 $02C3F8 */
/* @region structured_data mge_swing_tables $02C3F8 $02C406 */
/* @region m68k_code mge_swing_and_death_phases $02C406 $02C642 */
/* @region pointer_table mge_roll_animations $02C642 $02C652 */
/* @region m68k_code mge_motion_and_stance_helpers $02C652 $02C848 */
/* @region pointer_table mge_attack_stance_animations $02C848 $02C868 */
/* @region m68k_code mge_attack_and_beam_entries $02C868 $02CD84 */
/* @region structured_data mge_beam_lifetime_table $02CD84 $02CD8C */
/* @region m68k_code mge_knockback_and_react_entries $02CD8C $02D218 */
/* @region structured_data mge_coarse_reaction_table $02D218 $02D258 */
/* @region structured_data mge_coarse_reaction_padding $02D258 $02D25A */
/* @region m68k_code mge_dispatch_reaction $02D25A $02D29E */
/* @region structured_data mge_fine_reaction_table $02D29E $02D36E */
/* @region structured_data mge_unused_word_table $02D36E $02D376 */
/* @region structured_data mge_variant_init_table $02D376 $02D40E */
/* @external AppearanceScript_BurstPal0 $05639C */
/* @external AppearanceScript_SmokePuffPal3Large $05652E */
/* @external AppearanceScript_SmallParticlePal3 $0565BA */
/* @external AppearanceScript_ImpactFlashPal0 $0565D4 */
/* @external AwardScore $0035D6 */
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
/* @external TargetingLaunchSupport_AimAndPlaceAtMuzzle $02A742 */
/* @external LandingTransition_SelectNextBehaviour $02AAE2 */
/* @external TargetingLaunchSupport_FaceTarget $02A6A8 */
/* @external TargetingLaunchSupport_LobProjectile $02A884 */
/* @external LandingWalker_Start $02AB78 */
/* @external TargetingLaunchSupport_StandardDirectionPoses $02AD16 */
/* @external TargetingLaunchSupport_StandardMuzzleOffsets $02AD56 */
/* @external TargetingLaunchSupport_AlternateDirectionPoses $02AD66 */
/* @external TargetingLaunchSupport_AlternateMuzzleOffsets $02ADA6 */
/* @external TargetingLaunchSupport_LongReachDirectionPoses $02AE46 */
/* @external TargetingLaunchSupport_LongReachMuzzleOffsets $02AE86 */
/* @external TargetingLaunchSupport_ConsumePendingTarget $02A906 */
/* @external AirborneLaunch_Dispatch $02A918 */
/* @external PackedSpriteAnimation_PackedBankA_44 $0DF2D0 */
/* @external PackedSpriteAnimation_PackedBankA_45 $0DF344 */
/* @external PackedSpriteAnimation_MeleeGrabEnemyController_01 $0DF3B8 */
/* @external PackedSpriteAnimation_MeleeGrabEnemyController_02 $0DF42C */
/* @external PackedSpriteAnimation_PackedBankA_46 $0DF468 */
/* @external PackedSpriteAnimation_PackedBankA_47 $0DF4A4 */
/* @external PackedSpriteAnimation_PackedBankA_48 $0DF4FC */
/* @external PackedSpriteAnimation_PackedBankA_49 $0DF538 */
/* @external PackedSpriteAnimation_PackedBankA_50 $0DF620 */
/* @external PackedSpriteAnimation_MeleeGrabEnemyController_03 $0DF640 */
/* @external PackedSpriteAnimation_MeleeGrabEnemyController_04 $0DF6B4 */
/* @external PackedSpriteAnimation_PackedBankA_51 $0DF6D4 */
/* @external PackedSpriteAnimation_MeleeGrabEnemyController_05 $0DF74E */
/* @external PackedSpriteAnimation_PackedBankA_52 $0DF81A */
/* @external PackedSpriteAnimation_MeleeGrabEnemyController_06 $0DF93A */
/* @external PackedSpriteAnimation_PackedBankA_53 $0DF9C6 */
/* @external PackedSpriteAnimation_MeleeGrabEnemyController_07 $0DFA02 */
/* @external PackedSpriteAnimation_PackedBankA_54 $0DFA3E */
/* @external PackedSpriteAnimation_PackedBankA_55 $0DFB8E */
/* @external PackedSpriteAnimation_MeleeGrabEnemyController_08 $0DFC1A */
/* @external PackedSpriteAnimation_PackedBankA_58 $0DFC6E */
/* @external PackedSpriteAnimation_PackedBankA_59 $0DFC8E */
/* @external PackedSpriteAnimation_PackedBankA_60 $0DFDA8 */
/* @external PackedSpriteAnimation_PackedBankA_61 $0DFE3E */
/* @external PackedSpriteAnimation_MeleeGrabEnemyController_09 $0DFEB8 */
/* @external PackedSpriteAnimation_PackedBankA_63 $0DFF6E */
/* @external PackedSpriteAnimation_PackedBankA_64 $0E002A */
/* @external PackedSpriteAnimation_PackedBankA_65 $0E0086 */
/* @external PackedSpriteAnimation_MeleeGrabEnemyController_10 $0E00A6 */
/* @external PackedSpriteAnimation_PackedBankA_66 $0E00CC */
/* @external PackedSpriteAnimation_PackedBankA_67 $0E0108 */
/* @external PackedSpriteAnimation_PackedBankA_68 $0E022C */
/* @external PackedSpriteFrame_MeleeGrabEnemyController_02 $0DF4B4 */
/* @external PackedSpriteFrame_PackedBankA_132 $0DF4CC */
/* @external PackedSpriteFrame_PackedBankA_133 $0DF4E4 */
/* @external PackedSpriteFrame_MeleeGrabEnemyController_03 $0DF628 */
/* @external PackedSpriteFrame_PackedBankA_134 $0DF684 */
/* @external PackedSpriteFrame_PackedBankA_136 $0DFF96 */
/* @external PackedSpriteFrame_MeleeGrabEnemyController_04 $0DFFB6 */
/* @external PackedSpriteFrame_MeleeGrabEnemyController_01 $0E008E */
/* @external PackedSpriteFrame_MeleeGrabEnemyController_05 $0E02FC */
/* @external PackedSpriteFrame_PackedBankA_137 $0E031C */
/* @external PickTargetPlayerByRecordAddress $029F04 */
/* @external Random_Next $003630 */
/* @external SoundCommandQueue_Enqueue $003196 */
/* @external SineCycleLong $05818C */
/* @external CosineCycleLong $0581AC */
/* END MODULE OWNERSHIP */
/*
 * Selector $0048 melee/grab Soldier: placement-selected reaction policy,
 * walking/attacks, player hold/swing and linked-effect/defeat paths.
 * Word +04 is an unchecked 73-row phase byte offset; +06 changes from an
 * eight-byte variant offset into a reaction-row offset after initialization.
 * +40 is the pending/held grab target; +42 is the collision/throw partner.
 * They are distinct from the linked effect at +58. Private timer/velocity
 * unions below follow the phase using them. Outer scheduling owns integration
 * and record retirement; this owner installs mapping/collision/motion state.
 * The cached-mapping variant has its own controller and resource banks.
 */

    .section .rom.melee_grab_enemy_controller,"ax",@progbits

    .global MeleeGrabEnemy_Initialize
    .global MeleeGrabEnemy_EnterKnockback
    .global MeleeGrabEnemy_RollReactionChance
    .global MeleeGrabEnemy_Update

    .extern AppearanceScript_BurstPal0
    .extern AppearanceScript_SmokePuffPal3Large
    .extern AppearanceScript_SmallParticlePal3
    .extern AppearanceScript_ImpactFlashPal0
    .extern AwardScore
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
    .extern TargetingLaunchSupport_AimAndPlaceAtMuzzle
    .extern LandingTransition_SelectNextBehaviour
    .extern TargetingLaunchSupport_FaceTarget
    .extern TargetingLaunchSupport_LobProjectile
    .extern LandingWalker_Start
    .extern TargetingLaunchSupport_StandardDirectionPoses
    .extern TargetingLaunchSupport_StandardMuzzleOffsets
    .extern TargetingLaunchSupport_AlternateDirectionPoses
    .extern TargetingLaunchSupport_AlternateMuzzleOffsets
    .extern TargetingLaunchSupport_LongReachDirectionPoses
    .extern TargetingLaunchSupport_LongReachMuzzleOffsets
    .extern TargetingLaunchSupport_ConsumePendingTarget
    .extern AirborneLaunch_Dispatch
    .extern PackedSpriteAnimation_PackedBankA_44
    .extern PackedSpriteAnimation_PackedBankA_45
    .extern PackedSpriteAnimation_MeleeGrabEnemyController_01
    .extern PackedSpriteAnimation_MeleeGrabEnemyController_02
    .extern PackedSpriteAnimation_PackedBankA_46
    .extern PackedSpriteAnimation_PackedBankA_47
    .extern PackedSpriteAnimation_PackedBankA_48
    .extern PackedSpriteAnimation_PackedBankA_49
    .extern PackedSpriteAnimation_PackedBankA_50
    .extern PackedSpriteAnimation_MeleeGrabEnemyController_03
    .extern PackedSpriteAnimation_MeleeGrabEnemyController_04
    .extern PackedSpriteAnimation_PackedBankA_51
    .extern PackedSpriteAnimation_MeleeGrabEnemyController_05
    .extern PackedSpriteAnimation_PackedBankA_52
    .extern PackedSpriteAnimation_MeleeGrabEnemyController_06
    .extern PackedSpriteAnimation_PackedBankA_53
    .extern PackedSpriteAnimation_MeleeGrabEnemyController_07
    .extern PackedSpriteAnimation_PackedBankA_54
    .extern PackedSpriteAnimation_PackedBankA_55
    .extern PackedSpriteAnimation_MeleeGrabEnemyController_08
    .extern PackedSpriteAnimation_PackedBankA_58
    .extern PackedSpriteAnimation_PackedBankA_59
    .extern PackedSpriteAnimation_PackedBankA_60
    .extern PackedSpriteAnimation_PackedBankA_61
    .extern PackedSpriteAnimation_MeleeGrabEnemyController_09
    .extern PackedSpriteAnimation_PackedBankA_63
    .extern PackedSpriteAnimation_PackedBankA_64
    .extern PackedSpriteAnimation_PackedBankA_65
    .extern PackedSpriteAnimation_MeleeGrabEnemyController_10
    .extern PackedSpriteAnimation_PackedBankA_66
    .extern PackedSpriteAnimation_PackedBankA_67
    .extern PackedSpriteAnimation_PackedBankA_68
    .extern PackedSpriteFrame_MeleeGrabEnemyController_02
    .extern PackedSpriteFrame_PackedBankA_132
    .extern PackedSpriteFrame_PackedBankA_133
    .extern PackedSpriteFrame_MeleeGrabEnemyController_03
    .extern PackedSpriteFrame_PackedBankA_134
    .extern PackedSpriteFrame_PackedBankA_136
    .extern PackedSpriteFrame_MeleeGrabEnemyController_04
    .extern PackedSpriteFrame_MeleeGrabEnemyController_01
    .extern PackedSpriteFrame_MeleeGrabEnemyController_05
    .extern PackedSpriteFrame_PackedBankA_137
    .extern PickTargetPlayerByRecordAddress
    .extern Random_Next
    .extern SoundCommandQueue_Enqueue
    .extern SineCycleLong
    .extern CosineCycleLong

    .include "../../gnu/game_ram.inc"
    .include "../../gnu/objects/melee_reaction_formats.inc"
    .include "../../gnu/objects/melee_grab_fields.inc"
    .include "../../gnu/game/player_fields.inc"
#include "../../gnu/objects/collision_fields.inc"
    .include "../../gnu/objects/effect_fields.inc"
    .include "../../gnu/objects/render_fields.inc"
    .include "../../gnu/objects/record_fields.inc"
    .include "../../gnu/objects/selectors.inc"
    .include "../../gnu/hardware/vdp.inc"

/* Type-$0048's private record union.  These words change roles as the enemy
 * moves, attacks, or owns a linked type-$00A8 record, so each name describes
 * the proven uses of that storage rather than pretending it is a shared field. */
    .equ MeleeGrabEnemy_LifecyclePhase, 0x04
    /* Phase byte offsets into MeleeGrabEnemy_LifecyclePhaseTable; each names its handler. */
    .equ MeleeGrabEnemy_Phase_Initialize, 0x00
    .equ MeleeGrabEnemy_Phase_SelectWalkTowardTarget, 0x04
    .equ MeleeGrabEnemy_Phase_WalkLeft, 0x08
    .equ MeleeGrabEnemy_Phase_WalkRight, 0x0C
    .equ MeleeGrabEnemy_Phase_WalkLeftAndShoot, 0x10
    .equ MeleeGrabEnemy_Phase_WalkRightAggressive, 0x14
    .equ MeleeGrabEnemy_Phase_WalkLeftAggressive, 0x18
    .equ MeleeGrabEnemy_Phase_WalkRightAndShoot, 0x1C
    .equ MeleeGrabEnemy_Phase_WalkLeft2, 0x20
    .equ MeleeGrabEnemy_Phase_WalkRight2, 0x24
    .equ MeleeGrabEnemy_Phase_WalkLeft3, 0x28
    .equ MeleeGrabEnemy_Phase_WalkRight3, 0x2C
    .equ MeleeGrabEnemy_Phase_AttackStanceWait, 0x30
    .equ MeleeGrabEnemy_Phase_AimedShotWindup, 0x34
    .equ MeleeGrabEnemy_Phase_AimedShotAim, 0x38
    .equ MeleeGrabEnemy_Phase_IdleStance, 0x40
    .equ MeleeGrabEnemy_Phase_IdleCrouch, 0x44
    .equ MeleeGrabEnemy_Phase_GrabShotWait, 0x48
    .equ MeleeGrabEnemy_Phase_KnockbackFlight, 0x4C
    .equ MeleeGrabEnemy_Phase_BeamLunge, 0x50
    .equ MeleeGrabEnemy_Phase_LobShot, 0x5C
    .equ MeleeGrabEnemy_Phase_RollingChargeNegativeX, 0x60
    .equ MeleeGrabEnemy_Phase_RollingChargeRise, 0x68
    .equ MeleeGrabEnemy_Phase_ApproachDash, 0x70
    .equ MeleeGrabEnemy_Phase_LinkedEffectLaunch, 0x74
    .equ MeleeGrabEnemy_Phase_ThrowRecovery, 0x80
    .equ MeleeGrabEnemy_Phase_SwingEntry, 0x90
    .equ MeleeGrabEnemy_Phase_SelectChargeDirection, 0x9C
    .equ MeleeGrabEnemy_Phase_ChargeRight, 0xA0
    .equ MeleeGrabEnemy_Phase_ChargeLeft, 0xA4
    .equ MeleeGrabEnemy_Phase_DownwardLeap, 0xA8
    .equ MeleeGrabEnemy_Phase_AggressionRecovery, 0xB4
    .equ MeleeGrabEnemy_Phase_CarryThrowRiseMonitor, 0xB8
    .equ MeleeGrabEnemy_Phase_CarryThrowFallMonitor, 0xBC
    .equ MeleeGrabEnemy_Phase_AirborneDamageRecovery, 0xC0
    .equ MeleeGrabEnemy_Phase_DeathFall, 0xC4
    .equ MeleeGrabEnemy_Phase_KnockbackStrikeRecovery, 0xD0
    .equ MeleeGrabEnemy_Phase_DashEntry, 0xD4
    .equ MeleeGrabEnemy_Phase_DashRecovery, 0xD8
    .equ MeleeGrabEnemy_Phase_DashShotRecovery, 0xDC
    .equ MeleeGrabEnemy_Phase_GrabAimedShotAim, 0xE0
    .equ MeleeGrabEnemy_Phase_LeapFromIdle, 0xE8
    .equ MeleeGrabEnemy_Phase_SpawnFromAbove, 0xEC
    .equ MeleeGrabEnemy_Phase_GrabTargetEntry, 0xF0
    .equ Mge_Phase_KbRecovSelect, 0x100
    .equ Mge_Phase_SelectWalkAway, 0x104
    .equ MeleeGrabEnemy_Phase_CarryTarget, 0x108
    .equ MeleeGrabEnemy_Phase_LeapLandingFromGround, 0x10C
    .equ MeleeGrabEnemy_Phase_LeapLandingFromWall, 0x110
    .equ MeleeGrabEnemy_Phase_SlopeApproachDash, 0x114
    .equ MeleeGrabEnemy_Phase_SlopeDashEntry, 0x118
    .equ MeleeGrabEnemy_Phase_SlopeDashRecovery, 0x11C
    .equ MeleeGrabEnemy_Phase_SlopeDashShotRecovery, 0x120
    .equ MeleeGrabEnemy_VariantOrReactionRow, 0x06
    .equ MeleeGrabEnemy_AnimationScript, 0x08
    .equ MeleeGrabEnemy_AnimationTimer, 0x0C
    .equ MeleeGrabEnemy_TimerOrFrameIndexOrContactColumn, 0x48
    .equ MeleeGrabEnemy_CarryOffsetModeByte, 0x49
    .equ MeleeGrabEnemy_ActionTimerOrSavedVitality, 0x4A
    .equ MeleeGrabEnemy_PhaseTimerOrVelocityAccumulator, 0x4C
    .equ MeleeGrabEnemy_AggressionReserve, 0x4E
    .equ MeleeGrabEnemy_ActionCounter, 0x50
    .equ MeleeGrabEnemy_RangeBias, 0x54
    .equ MeleeGrabEnemy_BehaviourFlags, 0x56
    .equ MeleeGrabEnemy_BehaviourFlagsByte, 0x57
    .equ MeleeGrabEnemy_LinkedRecord, 0x58
    .equ MeleeGrabEnemy_AggressionBudget, 0x5C
    .equ MeleeGrabEnemy_StatusFlags, 0x5E
    .equ MeleeGrabEnemy_GrabTargetRecord, recCollisionLink40
    .equ MeleeGrabEnemy_CollisionPartnerRecord, recCollisionLink42
    /* Hold snapshot starts in the high byte, then becomes a masked word.
     * Budget's low byte also supplies the vertical-offset mode bit. */
    .equ MeleeGrabEnemy_HoldInputSnapshot, MeleeGrabEnemy_ActionTimerOrSavedVitality
    .equ MeleeGrabEnemy_HoldChangeBudget, MeleeGrabEnemy_TimerOrFrameIndexOrContactColumn
    .equ MeleeGrabEnemy_HoldOffsetBits, MeleeGrabEnemy_CarryOffsetModeByte
    .equ MeleeGrabEnemy_SwingDuration, MeleeGrabEnemy_ActionTimerOrSavedVitality
    .equ MeleeGrabEnemy_SwingFrameOffset, MeleeGrabEnemy_PhaseTimerOrVelocityAccumulator
    .equ MeleeGrabEnemy_CarryContactCountdown, MeleeGrabEnemy_TimerOrFrameIndexOrContactColumn
    .equ MeleeGrabEnemy_CarrySavedVitality, MeleeGrabEnemy_ActionTimerOrSavedVitality
    .equ Mge_AggrRecovCountdown, MeleeGrabEnemy_TimerOrFrameIndexOrContactColumn
    .equ MeleeGrabEnemy_RollFrameOffset, MeleeGrabEnemy_TimerOrFrameIndexOrContactColumn
    .equ MeleeGrabEnemy_RollDistanceAccumulator, MeleeGrabEnemy_PhaseTimerOrVelocityAccumulator
    .equ MeleeGrabEnemy_IdleApproachCountdown, MeleeGrabEnemy_TimerOrFrameIndexOrContactColumn
    .equ MeleeGrabEnemy_IdleCrouchTimer, MeleeGrabEnemy_ActionTimerOrSavedVitality
    .equ MeleeGrabEnemy_StrikeRecoveryCountdown, MeleeGrabEnemy_PhaseTimerOrVelocityAccumulator
    .equ MeleeGrabEnemy_ApproachCountdown, MeleeGrabEnemy_TimerOrFrameIndexOrContactColumn
    .equ MeleeGrabEnemy_DashGroundClass, MeleeGrabEnemy_TimerOrFrameIndexOrContactColumn
    .equ MeleeGrabEnemy_AimCountdown, MeleeGrabEnemy_TimerOrFrameIndexOrContactColumn
    .equ MeleeGrabEnemy_LungeStrongHit, MeleeGrabEnemy_ActionTimerOrSavedVitality
    .equ MeleeGrabEnemy_LungeWindupCountdown, MeleeGrabEnemy_ActionTimerOrSavedVitality
    .equ MeleeGrabEnemy_LinkedShotCountdown, MeleeGrabEnemy_ActionTimerOrSavedVitality
    .equ MeleeGrabEnemy_LobCountdown, MeleeGrabEnemy_ActionTimerOrSavedVitality
    /* Scene-owned $8080 union, interpreted as flags only on Soldier routes. */
    .equ MeleeGrabEnemy_SceneFlags, SceneWorkspace8000+0x80
    .equ MeleeGrabEnemy_Scene_DeathDebrisBit, 0 /* scene latch set after a Soldier's death-debris pass */
    .equ MeleeGrabEnemy_Scene_CadenceResetBit, 1 /* a death sequence resets other soldiers' cadence */
    /* BehaviourFlags (+$56 high byte) and BehaviourFlagsByte (+$57 low byte). */
    .equ MgeBehav_NoFallLeapBit, 0
    .equ MgeBehav_ChargeWalkBit, 1
    .equ MgeBehav_CanGrabBit, 2
    .equ MgeBehavLo_StandingBit, 0
    .equ MgeBehavLo_Palette1Bit, 1
    /* HoldOffsetBits (+$4B): bit 1 selects lower held-player Y offset. */
    .equ MgeHold_OffsetBelowBit, 1
    /* ParentVisibilityFlashEffect flash cadence mask during BeamLunge. */
    .equ MgeBeam_FlashMask, 0x04
    .equ SolidContact_None, 0x00
    .equ CollisionStatus_KeepAll, 0xFF
    .equ MeleeGrabEnemy_LinkedBounceCount, MeleeGrabEnemy_ActionTimerOrSavedVitality
    .equ MeleeGrabEnemy_LinkedRecoveryCountdown, MeleeGrabEnemy_ActionTimerOrSavedVitality
    .equ MeleeGrabEnemy_SpawnSolidRowBudget, MeleeGrabEnemy_TimerOrFrameIndexOrContactColumn
    .equ MeleeGrabEnemy_DeathRetireCountdown, MeleeGrabEnemy_TimerOrFrameIndexOrContactColumn
    .equ MeleeGrabEnemy_StanceCountdown, MeleeGrabEnemy_ActionTimerOrSavedVitality
    .equ ScriptedAppearanceRecord_ScriptCursor, 0x48

/* Presentation contract: body frames are packed six-byte pieces, with word
 * timing in EF00 routes and direct frames in CF00/CD00 routes. Tile base $300
 * uses SharedStage_CommonResourceCommands' VRAM $6000/$8000 streams; scene
 * attributes supply palette/flip bits. Appearance children use the existing
 * single-sprite scripts and common $9000/$B000 streams. The lunge flash's
 * E6A4/0500 uses the last four tiles of the common $D180 stream. Stage entry
 * must load these resources; SpriteRenderer builds SAT, outer VBlank submits
 * it. This owner writes records, not VDP ports or tile-loading commands.
 * Walk tables select the neutral stream, the slower approach stream, or the
 * contact-transition stream returned by the ground probe. */
    .equ MeleeGrabEnemy_WalkNeutralMappingAnimation, PackedSpriteAnimation_PackedBankA_44
    .equ MeleeGrabEnemy_WalkSlowMappingAnimation, PackedSpriteAnimation_PackedBankA_45
    .equ MgeAnim_WalkContact, PackedSpriteAnimation_PackedBankA_54
    .equ MeleeGrabEnemy_CarryDropMappingFrame, PackedSpriteFrame_PackedBankA_137
    .equ MgeFrame_AggrRecov, PackedSpriteFrame_MeleeGrabEnemyController_04
    .equ MeleeGrabEnemy_DashEntryMappingAnimation, PackedSpriteAnimation_PackedBankA_49
    .equ MgeAnim_KbLanding, PackedSpriteAnimation_PackedBankA_47
    .equ MgeAnim_KbStrike, PackedSpriteAnimation_PackedBankA_61
    .equ MgeAnim_KbRecov, PackedSpriteAnimation_PackedBankA_46
    .equ MeleeGrabEnemy_IdleCrouchMappingAnimation, PackedSpriteAnimation_PackedBankA_52
    .equ MeleeGrabEnemy_LungePrimaryMappingAnimation, PackedSpriteAnimation_MeleeGrabEnemyController_04
    .equ MgeAnim_LungeAlt, PackedSpriteAnimation_MeleeGrabEnemyController_03
    .equ MeleeGrabEnemy_GrabHoldMappingAnimation, PackedSpriteAnimation_MeleeGrabEnemyController_08
    .equ MgeFrame_LinkedLaunch, PackedSpriteFrame_PackedBankA_134
    .equ MeleeGrabEnemy_SwingAttachMappingAnimation, PackedSpriteAnimation_MeleeGrabEnemyController_05
    .equ MeleeGrabEnemy_RollFrameInitialMappingFrame, PackedSpriteFrame_MeleeGrabEnemyController_02
    .equ MeleeGrabEnemy_RollFrameMiddleMappingFrame, PackedSpriteFrame_PackedBankA_132
    .equ MeleeGrabEnemy_RollFrameOuterMappingFrame, PackedSpriteFrame_PackedBankA_133
    .equ MeleeGrabEnemy_DownwardLeapMappingAnimation, PackedSpriteAnimation_MeleeGrabEnemyController_01
    .equ MgeAnim_StanceFallback, PackedSpriteAnimation_PackedBankA_48
    .equ MeleeGrabEnemy_AttackStanceRandomPoseA, PackedSpriteAnimation_PackedBankA_59
    .equ MeleeGrabEnemy_AttackStanceRandomPoseB, PackedSpriteAnimation_PackedBankA_65
    .equ MeleeGrabEnemy_AttackStanceRandomPoseC, PackedSpriteAnimation_MeleeGrabEnemyController_10
    .equ MeleeGrabEnemy_AttackStanceRandomPoseD, PackedSpriteAnimation_PackedBankA_66
    .equ MeleeGrabEnemy_AttackStanceRandomPoseE, PackedSpriteAnimation_PackedBankA_67
    .equ MeleeGrabEnemy_AttackStanceRandomPoseG, PackedSpriteAnimation_PackedBankA_58
    .equ MeleeGrabEnemy_AttackStanceRandomPoseH, PackedSpriteAnimation_PackedBankA_68
    .equ MgeAnim_StanceSlopeEdge, PackedSpriteAnimation_PackedBankA_53
    .equ MgeAnim_StanceSlopeIn, PackedSpriteAnimation_MeleeGrabEnemyController_07
    .equ MgeAnim_StanceDefault, PackedSpriteAnimation_PackedBankA_52
    .equ MgeAnim_StanceAlt, PackedSpriteAnimation_PackedBankA_67
    .equ MgeAnim_ShotForward, PackedSpriteAnimation_MeleeGrabEnemyController_06
    .equ MgeAnim_ShotMirror, PackedSpriteAnimation_PackedBankA_55
    .equ MgeFrame_GrabShotEntry, PackedSpriteFrame_MeleeGrabEnemyController_03
    .equ MgeAnim_KbFlightEntry, PackedSpriteAnimation_MeleeGrabEnemyController_02
    .equ MgeAnim_ApproachEntry, PackedSpriteAnimation_PackedBankA_50
    .equ MgeAnim_GroundKb, PackedSpriteAnimation_PackedBankA_47
    .equ MeleeGrabEnemy_IdleStanceMappingAnimation, PackedSpriteAnimation_PackedBankA_46
    .equ MeleeGrabEnemy_IdleLeapEntryMappingAnimation, PackedSpriteAnimation_PackedBankA_64
    .equ MgeAnim_WallIdleRecov, PackedSpriteAnimation_PackedBankA_47
    .equ MeleeGrabEnemy_GrabShotWaitMappingAnimation, PackedSpriteAnimation_PackedBankA_60
    .equ MeleeGrabEnemy_DashShotEntryMappingAnimation, PackedSpriteAnimation_MeleeGrabEnemyController_09
    .equ MgeAnim_BeamLungeEntry, PackedSpriteAnimation_PackedBankA_52
    .equ MeleeGrabEnemy_LobShotEntryMappingAnimation, PackedSpriteAnimation_PackedBankA_51
    .equ MgeFrame_RollCharge, PackedSpriteFrame_MeleeGrabEnemyController_02
    .equ MgeFrame_AggrRecovEntry, PackedSpriteFrame_PackedBankA_136
    .equ MgeAnim_AirRecov, PackedSpriteAnimation_PackedBankA_63
    .equ MeleeGrabEnemy_CarryTargetEntryMappingFrame, PackedSpriteFrame_MeleeGrabEnemyController_05
    .equ MeleeGrabEnemy_DeathEntryMappingFrame, PackedSpriteFrame_MeleeGrabEnemyController_01
    .equ MeleeGrabEnemy_ThrowRecoveryMappingAnimation, PackedSpriteAnimation_PackedBankA_47

/*
 * A5=live Soldier. Advance PRNG before all gates. Scene-over ($8080.0):
 * offscreen consumes +40 and marks render $1000; visible forces vitality=-1
 * and clears defeat inhibit. Only when bit 0 is clear does bit 1 reset cadence.
 * Decrement counter, then negative/offscreen dispatch skips active checks;
 * negative/visible without inhibit flags enters DownwardLeap instead.
 * Active priority: negative vitality conversion -> player mutual contact ->
 * damage contact recovery -> exhausted aggression -> close-player eligibility
 * -> unchecked phase dispatch. Recovery/attack setup can run its state THIS call.
 * Defeat awards $180 and consumes +40; received attack tag converts in place
 * to AirborneLaunch, otherwise the landing router selects the next owner.
 * Close eligibility enters collision-partner $108; it does not assign +42.
 * Easy uses SceneFrameCounter &127, other difficulties bypass that gate.
 * The N-only X comparison also accepts the no-player $FFFF sentinel: stale P1
 * membership/policy can qualify. Partner +42 survives all wrapper conversions.
 * Outer scheduling integrates motion, renders installed mappings and retires records.
 * @input A5.l live Soldier; phase $00..$120 step 4, initialized reaction row $00..$C0 step $10
 * @input DifficultySetting WORD offset 0/2/4/6; phase zero uses variant $00..$90 step 8
 * @input Valid collision map/classes and writable short record links for the selected phase
 * @trash D0 D1 D2 D3 D4 D5 D6 D7 A0 A1 A2
 * @preserve A3 A4 A5 A6
 * @effect Owner lifecycle/motion/pose, held or linked records and player collision state
 * @effect Advances PRNG; may award score, queue sound/shake and make partial child births
 * @note not inputs: A1 A2 D7 - shooter table setup supplies them; map miss enters Idle before use.
 * @note not inputs: D4 - successful wall settlement supplies the response before use.
 * @note not inputs: D5 - reaction/grab paths obtain the WORD delta from DeltaToNearerPlayer.
 * @note CCR/X path-dependent, no uniform success result; no hardware/DMA, stack balanced.
 */

MeleeGrabEnemy_Update:
    jsr  Random_Next.l
    .if GH_OPTIMIZE
    move.b  MeleeGrabEnemy_SceneFlags.w, d0
    beq.s  MeleeGrabEnemy_UpdateCadenceGate
    btst  #MeleeGrabEnemy_Scene_DeathDebrisBit, d0
    beq.s  MeleeGrabEnemy_SceneOverFinalize
    .else
    btst  #MeleeGrabEnemy_Scene_DeathDebrisBit, MeleeGrabEnemy_SceneFlags.w
    beq.w  MeleeGrabEnemy_SceneOverFinalize
    .endif
    btst  #RecControl_RenderEnabledBit, recRenderState(a5)
    bne.opt  MeleeGrabEnemy_SceneOverDeath
    jsr  TargetingLaunchSupport_ConsumePendingTarget.l
    move.w  #RecControl_Retire, recRenderState(a5)
    rts
MeleeGrabEnemy_SceneOverDeath:
    bclr  #MeleeGrabStatus_DefeatDeferredBit, MeleeGrabEnemy_StatusFlags(a5)
    move.w  #0xFFFF, recVitality(a5)
    bra.opt  MeleeGrabEnemy_UpdateCadenceGate
MeleeGrabEnemy_SceneOverFinalize:
    .if GH_OPTIMIZE
    btst  #MeleeGrabEnemy_Scene_CadenceResetBit, d0
    .else
    btst  #MeleeGrabEnemy_Scene_CadenceResetBit, MeleeGrabEnemy_SceneFlags.w
    .endif
    beq.opt  MeleeGrabEnemy_UpdateCadenceGate
    .if GH_OPTIMIZE
    clr.w  MeleeGrabEnemy_ActionCounter(a5)
    .else
    move.w  #0x0, MeleeGrabEnemy_ActionCounter(a5)
    .endif
MeleeGrabEnemy_UpdateCadenceGate:
    .if GH_OPTIMIZE
    move.w  MeleeGrabEnemy_ActionCounter(a5), d0
    subq.w  #0x1, d0
    move.w  d0, MeleeGrabEnemy_ActionCounter(a5)
    bmi.s  MeleeGrabEnemy_CadenceUnderflow
    .else
    subq.w  #0x1, MeleeGrabEnemy_ActionCounter(a5)
    bpl.w  MeleeGrabEnemy_UpdateActiveLifecycle
    btst  #RecControl_RenderEnabledBit, recRenderState(a5)
    beq.w  MeleeGrabEnemy_DispatchLifecyclePhase
    btst  #MeleeGrabStatus_HoldActionBit, MeleeGrabEnemy_StatusFlags(a5)
    bne.w  MeleeGrabEnemy_UpdateActiveLifecycle
    btst  #MgeBehav_NoFallLeapBit, MeleeGrabEnemy_BehaviourFlags(a5)
    bne.w  MeleeGrabEnemy_UpdateActiveLifecycle
    bra.w  MeleeGrabEnemy_EnterDownwardLeap
    .endif
MeleeGrabEnemy_UpdateActiveLifecycle:
    .if GH_OPTIMIZE
    add.b  d0, d0
    add.b  d0, d0
    andi.b  #0xC, d0
    ori.b  #0xA0, d0
    .else
    move.w  MeleeGrabEnemy_ActionCounter(a5), d0
    asl.w  #0x2, d0
    andi.w  #0xC, d0
    addi.w  #0xA0, d0
    .endif
    move.b  d0, recRenderPriorityBucket(a5)
    .if GH_OPTIMIZE
    tst.w  recVitality(a5)
    .else
    move.w  recVitality(a5), d0
    .endif
    bpl.opt  MeleeGrabEnemy_ProcessCollisions
    btst  #MeleeGrabStatus_DefeatDeferredBit, MeleeGrabEnemy_StatusFlags(a5)
    bne.opt  MeleeGrabEnemy_ProcessCollisions
    move.l  #0x180, d0 /* 180 pts (BCD) */
    jsr  AwardScore.l
    jsr  TargetingLaunchSupport_ConsumePendingTarget.l
    btst  #CollisionPolicy_ReceivedAttackTagBit, recCollisionPolicy(a5)
    beq.w  LandingTransition_SelectNextBehaviour
    move.w  #MeleeGrabEnemy_Phase_Initialize, MeleeGrabEnemy_LifecyclePhase(a5)
    .if GH_OPTIMIZE
    clr.w  MeleeGrabEnemy_LinkedRecord(a5)
    .else
    move.w  #0x0, MeleeGrabEnemy_LinkedRecord(a5)
    .endif
    move.w  #ObjectSelector_AirborneLaunch, recType(a5)
    jmp  AirborneLaunch_Dispatch.l
    .if GH_OPTIMIZE
MeleeGrabEnemy_CadenceUnderflow:
    btst  #RecControl_RenderEnabledBit, recRenderState(a5)
    beq.w  MeleeGrabEnemy_DispatchLifecyclePhase
    btst  #MeleeGrabStatus_HoldActionBit, MeleeGrabEnemy_StatusFlags(a5)
    bne.s  MeleeGrabEnemy_UpdateActiveLifecycle
    btst  #MgeBehav_NoFallLeapBit, MeleeGrabEnemy_BehaviourFlags(a5)
    bne.s  MeleeGrabEnemy_UpdateActiveLifecycle
    bra.w  MeleeGrabEnemy_EnterDownwardLeap
    .endif
MeleeGrabEnemy_ProcessCollisions:
    .if GH_OPTIMIZE
    move.b  recCollisionStatus(a5), d0
    andi.b  #(1<<CollisionStatus_MutualSubjectBit)|(1<<CollisionStatus_Damage2SubjectBit), d0
    beq.s  MeleeGrabEnemy_EvaluateAggression
    btst  #CollisionStatus_MutualSubjectBit, d0
    beq.s  MeleeGrabEnemy_ProcessSolidCollisionHit
    .else
    btst  #CollisionStatus_MutualSubjectBit, recCollisionStatus(a5)
    beq.w  MeleeGrabEnemy_ProcessSolidCollision
    .endif
    bclr  #CollisionStatus_MutualSubjectBit, recCollisionStatus(a5)
    move.w  MeleeGrabEnemy_CollisionPartnerRecord(a5), d0
    beq.opt  MeleeGrabEnemy_ProcessSolidCollision
    cmpi.w  #Player1Record, d0
    beq.opt  MeleeGrabEnemy_PlayerCollisionRestart
    cmpi.w  #Player2Record, d0
    bne.opt  MeleeGrabEnemy_ProcessSolidCollision
MeleeGrabEnemy_PlayerCollisionRestart:
    move.l  #0x180, d0 /* 180 pts (BCD) */
    jsr  AwardScore.l
    jmp  LandingWalker_Start.l
MeleeGrabEnemy_ProcessSolidCollision:
    btst  #CollisionStatus_Damage2SubjectBit, recCollisionStatus(a5)
    .if GH_OPTIMIZE
    beq.s  MeleeGrabEnemy_EvaluateAggression
MeleeGrabEnemy_ProcessSolidCollisionHit:
    .else
    beq.w  MeleeGrabEnemy_EvaluateAggression
    .endif
    btst  #MeleeGrabStatus_IgnoreHitRecoilBit, MeleeGrabEnemy_StatusFlags(a5)
    bne.opt  MeleeGrabEnemy_EvaluateAggression
    btst  #CollisionPolicy_ReceivedAttackTagBit, recCollisionPolicy(a5)
    bne.opt  MeleeGrabEnemy_SolidCollisionRecovery
    jsr  MapCollision_SettleVerticalAtPlus16.l
    beq.opt  MeleeGrabEnemy_SolidCollisionRecovery
    subq.w  #0x1, MeleeGrabEnemy_AggressionBudget(a5)
    jsr  TargetingLaunchSupport_ConsumePendingTarget.l
    jsr  MeleeGrabEnemy_EnterAggressionRecovery(pc)
    vanilla_nop
    bra.w  MeleeGrabEnemy_DispatchLifecyclePhase
MeleeGrabEnemy_SolidCollisionRecovery:
    bclr  #CollisionPolicy_ReceivedAttackTagBit, recCollisionPolicy(a5)
    jsr  TargetingLaunchSupport_ConsumePendingTarget.l
    jsr  MeleeGrabEnemy_EnterAirborneRecovery(pc)
    .if GH_OPTIMIZE
    bra.s  MeleeGrabEnemy_DispatchLifecyclePhase
    .else
    nop
    bra.w  MeleeGrabEnemy_DispatchLifecyclePhase
    .endif
MeleeGrabEnemy_EvaluateAggression:
    move.w  MeleeGrabEnemy_AggressionBudget(a5), d0
    bpl.opt  MeleeGrabEnemy_EvaluateGrabWindow
    btst  #MeleeGrabStatus_NoAggressionBit, MeleeGrabEnemy_StatusFlags(a5)
    bne.opt  MeleeGrabEnemy_EvaluateGrabWindow
    move.w  MeleeGrabEnemy_ActionCounter(a5), d0
    andi.w  #0x3, d0
    beq.opt  MeleeGrabEnemy_SelectAggressiveAttack
    bsr.w  MeleeGrabEnemy_EnterAttackStanceRandomPose
    bra.opt  MeleeGrabEnemy_DispatchLifecyclePhase
MeleeGrabEnemy_SelectAggressiveAttack:
    bsr.w  MeleeGrabEnemy_EnterAttackStance
    bra.opt  MeleeGrabEnemy_DispatchLifecyclePhase
MeleeGrabEnemy_EvaluateGrabWindow:
    tst.w  DifficultySetting.w
    bne.opt  MeleeGrabEnemy_CheckGrabEligibility
    move.w  SceneFrameCounter.w, d0
    andi.w  #0x7F, d0
    bne.opt  MeleeGrabEnemy_DispatchLifecyclePhase
MeleeGrabEnemy_CheckGrabEligibility:
    btst  #MgeBehav_CanGrabBit, MeleeGrabEnemy_BehaviourFlags(a5)
    beq.opt  MeleeGrabEnemy_DispatchLifecyclePhase
    btst  #MeleeGrabStatus_NoGrabBit, MeleeGrabEnemy_StatusFlags(a5)
    bne.opt  MeleeGrabEnemy_DispatchLifecyclePhase
    jsr  DeltaToNearerPlayer.l
    cmpi.w  #0x28, d0
    bpl.opt  MeleeGrabEnemy_DispatchLifecyclePhase
    cmpi.w  #0xFFD0, d5
    bmi.opt  MeleeGrabEnemy_DispatchLifecyclePhase
    cmpi.w  #0x20, d5
    bpl.opt  MeleeGrabEnemy_DispatchLifecyclePhase
    btst  #CollisionList1Bit, recCollisionMembership(a0)
    beq.opt  MeleeGrabEnemy_DispatchLifecyclePhase
    btst  #CollisionPolicy_AttackTagBit, recCollisionPolicy(a0)
    beq.opt  MeleeGrabEnemy_DispatchLifecyclePhase
    bsr.w  MeleeGrabEnemy_EnterCarryTarget
MeleeGrabEnemy_DispatchLifecyclePhase:
    movea.w  MeleeGrabEnemy_LifecyclePhase(a5), a0
    movea.l  MeleeGrabEnemy_LifecyclePhaseTable(pc, a0.w), a0
    jmp  (a0)

/*
 * The 73 phases, indexed by word $04 used directly as a byte offset.  The table's own lowest target
 * ($02B1DC) bounds it, so the entry count needs no runtime sample.  Several offsets deliberately
 * share one target: $0C/$24/$2C and $08/$20/$28 are the two walk directions,
 * $F4/$F8/$FC share Hold without cycling between phases, and $50/$AC one lunge.
 */

MeleeGrabEnemy_LifecyclePhaseTable:
    .4byte  MeleeGrabEnemy_Initialize /* phase $00 */
    .4byte  MeleeGrabEnemy_SelectWalkTowardTarget /* phase $04 */
    .4byte  MeleeGrabEnemy_WalkLeft /* phase $08 */
    .4byte  MeleeGrabEnemy_WalkRight /* phase $0C */
    .4byte  MeleeGrabEnemy_WalkLeftAndShoot /* phase $10 */
    .4byte  MeleeGrabEnemy_WalkRightAggressive /* phase $14 */
    .4byte  MeleeGrabEnemy_WalkLeftAggressive /* phase $18 */
    .4byte  MeleeGrabEnemy_WalkRightAndShoot /* phase $1C */
    .4byte  MeleeGrabEnemy_WalkLeft /* phase $20 */
    .4byte  MeleeGrabEnemy_WalkRight /* phase $24 */
    .4byte  MeleeGrabEnemy_WalkLeft /* phase $28 */
    .4byte  MeleeGrabEnemy_WalkRight /* phase $2C */
    .4byte  MeleeGrabEnemy_AttackStanceWait /* phase $30 */
    .4byte  MeleeGrabEnemy_AimedShotWindup /* phase $34 */
    .4byte  MeleeGrabEnemy_AimedShotAim /* phase $38 */
    .4byte  MeleeGrabEnemy_AimedShotRecovery /* phase $3C */
    .4byte  MeleeGrabEnemy_IdleStance /* phase $40 */
    .4byte  MeleeGrabEnemy_IdleCrouch /* phase $44 */
    .4byte  MeleeGrabEnemy_GrabShotWait /* phase $48 */
    .4byte  MeleeGrabEnemy_KnockbackFlight /* phase $4C */
    .4byte  MeleeGrabEnemy_BeamLunge /* phase $50 */
    .4byte  MeleeGrabEnemy_BeamLungeNegativeX /* phase $54 */
    .4byte  MeleeGrabEnemy_BeamLungePositiveX /* phase $58 */
    .4byte  MeleeGrabEnemy_LobShot /* phase $5C */
    .4byte  MeleeGrabEnemy_RollingChargeNegativeX /* phase $60 */
    .4byte  MeleeGrabEnemy_RollingChargePositiveX /* phase $64 */
    .4byte  MeleeGrabEnemy_RollingChargeRise /* phase $68 */
    .4byte  MeleeGrabEnemy_RollingChargeFall /* phase $6C */
    .4byte  MeleeGrabEnemy_ApproachDash /* phase $70 */
    .4byte  MeleeGrabEnemy_LinkedEffectLaunch /* phase $74 */
    .4byte  MeleeGrabEnemy_LinkedEffectBounce /* phase $78 */
    .4byte  MeleeGrabEnemy_LinkedEffectRecovery /* phase $7C */
    .4byte  MeleeGrabEnemy_ThrowRecovery /* phase $80 */
    .4byte  MeleeGrabEnemy_ThrowRecoveryRise /* phase $84 */
    .4byte  MeleeGrabEnemy_ThrowRecoveryFall /* phase $88 */
    .4byte  MeleeGrabEnemy_ThrowRecoveryDone /* phase $8C */
    .4byte  MeleeGrabEnemy_SwingEntry /* phase $90 */
    .4byte  MeleeGrabEnemy_SwingTarget /* phase $94 */
    .4byte  MeleeGrabEnemy_SwingRecovery /* phase $98 */
    .4byte  MeleeGrabEnemy_SelectChargeDirection /* phase $9C */
    .4byte  MeleeGrabEnemy_ChargeRight /* phase $A0 */
    .4byte  MeleeGrabEnemy_ChargeLeft /* phase $A4 */
    .4byte  MeleeGrabEnemy_DownwardLeap /* phase $A8 */
    .4byte  MeleeGrabEnemy_BeamLunge /* phase $AC */
    .4byte  MeleeGrabEnemy_KnockbackStrike /* phase $B0 */
    .4byte  MeleeGrabEnemy_AggressionRecovery /* phase $B4 */
    .4byte  MeleeGrabEnemy_CarryThrowRiseMonitor /* phase $B8 */
    .4byte  MeleeGrabEnemy_CarryThrowFallMonitor /* phase $BC */
    .4byte  MeleeGrabEnemy_AirborneDamageRecovery /* phase $C0 */
    .4byte  MeleeGrabEnemy_DeathFall /* phase $C4 */
    .4byte  MeleeGrabEnemy_DeathDebrisBurst /* phase $C8 */
    .4byte  MeleeGrabEnemy_DeathRetireWait /* phase $CC */
    .4byte  MeleeGrabEnemy_KnockbackStrikeRecovery /* phase $D0 */
    .4byte  MeleeGrabEnemy_DashEntry /* phase $D4 */
    .4byte  MeleeGrabEnemy_DashRecovery /* phase $D8 */
    .4byte  MeleeGrabEnemy_DashShotRecovery /* phase $DC */
    .4byte  MeleeGrabEnemy_GrabAimedShotAim /* phase $E0 */
    .4byte  MeleeGrabEnemy_GrabAimedShotRecovery /* phase $E4 */
    .4byte  MeleeGrabEnemy_LeapFromIdle /* phase $E8 */
    .4byte  MeleeGrabEnemy_SpawnFromAbove /* phase $EC */
    .4byte  MeleeGrabEnemy_GrabTargetEntry /* phase $F0 */
    .4byte  MeleeGrabEnemy_GrabHold /* phase $F4 */
    .4byte  MeleeGrabEnemy_GrabHold /* phase $F8 */
    .4byte  MeleeGrabEnemy_GrabHold /* phase $FC */
    .4byte  MeleeGrabEnemy_KnockbackRecoverySelection /* phase $100 */
    .4byte  MeleeGrabEnemy_SelectWalkAwayFromTarget /* phase $104 */
    .4byte  MeleeGrabEnemy_CarryTarget /* phase $108 */
    .4byte  MeleeGrabEnemy_LeapLandingFromGround /* phase $10C */
    .4byte  MeleeGrabEnemy_LeapLandingFromWall /* phase $110 */
    .4byte  MeleeGrabEnemy_SlopeApproachDash /* phase $114 */
    .4byte  MeleeGrabEnemy_SlopeDashEntry /* phase $118 */
    .4byte  MeleeGrabEnemy_SlopeDashRecovery /* phase $11C */
    .4byte  MeleeGrabEnemy_SlopeDashShotRecovery /* phase $120 */

/*
 * A5=live Soldier, +06=variant offset 0..$90 in steps of eight; difficulty
 * 0/2/4/6 is an unchecked word-table offset. Copy row/flags/vitality/reserve,
 * set tile attributes ($0300 OR scene word, optionally $2000), cadence
 * $200+PRNG byte 1 and range bias = PRNG HIGH byte & difficulty mask.
 * No PRNG advance here. Low flags bit 0 starts hidden phase $EC at integer
 * Y=$A0 (fraction retained); otherwise map contact chooses idle/walk setup.
 * @input A5.l live Soldier; +06 variant offset $00..$90 step 8, valid collision map/classes
 * @input DifficultySetting WORD offset 0/2/4/6; scene display mask at $808A
 * @trash D0 D1 D2 D3 D4 D7 A0 A1
 * @preserve D5 D6 A2 A3 A4 A5 A6
 * @effect Copies variant and initializes cadence/bias/pose; map tail may settle integer XY/motion
 * @note No record/link clear, PRNG advance, queue or hardware write; CCR/X path-dependent, stack balanced.
 */
MeleeGrabEnemy_Initialize:
    .if GH_OPTIMIZE
    lea.l  MeleeGrabEnemy_VariantInitTable(pc), a1
    .else
    movea.l  #MeleeGrabEnemy_VariantInitTable, a1
    .endif
    adda.w  MeleeGrabEnemy_VariantOrReactionRow(a5), a1
    move.w  (a1)+, MeleeGrabEnemy_VariantOrReactionRow(a5)
    move.w  (a1)+, MeleeGrabEnemy_BehaviourFlags(a5)
    move.w  (a1)+, recVitality(a5)
    move.w  (a1)+, MeleeGrabEnemy_AggressionReserve(a5)
    move.w  #0x300, d0
    btst  #MgeBehavLo_Palette1Bit, MeleeGrabEnemy_BehaviourFlagsByte(a5)
    beq.opt  MeleeGrabEnemy_CombineSceneDisplayFlags
    ori.w  #0x2000, d0
MeleeGrabEnemy_CombineSceneDisplayFlags:
    or.w  (SceneWorkspace8000+0x8A).w, d0
    move.w  d0, recTileAttributes(a5)
    move.b  RandomState_Byte1.w, d0
    andi.w  #0xFF, d0
    addi.w  #0x200, d0
    move.w  d0, MeleeGrabEnemy_ActionCounter(a5)
    move.b  RandomState.w, d0
    .if GH_OPTIMIZE == 0
    movea.l  #MeleeGrabEnemy_DifficultyMaskTable, a0
    .endif
    move.w  DifficultySetting.w, d1
    .if GH_OPTIMIZE
    and.w  MeleeGrabEnemy_DifficultyMaskTable(pc, d1.w), d0
    .else
    move.w  (a0, d1.w), d1
    and.w  d1, d0
    .endif
    move.w  d0, MeleeGrabEnemy_RangeBias(a5)
    move.w  MeleeGrabEnemy_AggressionReserve(a5), MeleeGrabEnemy_AggressionBudget(a5)
    btst  #MgeBehavLo_StandingBit, MeleeGrabEnemy_BehaviourFlagsByte(a5)
    bne.opt  MeleeGrabEnemy_InitializeStandingVariant
    jsr  MapCollision_SettleVerticalAtPlus16.l
    beq.w  MeleeGrabEnemy_EnterIdle
    bra.w  MeleeGrabEnemy_EnterWalkTowardTarget
MeleeGrabEnemy_InitializeStandingVariant:
    move.w  #MeleeGrabEnemy_Phase_SpawnFromAbove, MeleeGrabEnemy_LifecyclePhase(a5)
    move.b  #(1<<CollisionList4Bit), recCollisionMembership(a5)
    move.l  #RecBounds(-16, 16, -8, 8), recPrimaryBoundsLocalTop(a5)
    move.b  #SolidContact_None, recSolidContactFlags(a5)
    move.w  #RecControl_Hidden, recRenderState(a5)
    move.w  RandomState.w, d0
    andi.w  #0x3, d0
    cmpi.w  #0x3, d0
    bne.opt  MeleeGrabEnemy_ClampInitialTimer
    moveq  #0, d0
MeleeGrabEnemy_ClampInitialTimer:
    move.w  d0, MeleeGrabEnemy_SpawnSolidRowBudget(a5)
    move.w  #0xA0, recScreenY(a5)
    rts

/*
 * Masks for the range bias in word $54, indexed by the difficulty word at DifficultySetting.  A wider mask
 * means a wider spread of thresholds, so the object's reactions get less predictable.
 */

MeleeGrabEnemy_DifficultyMaskTable:
    .2byte  0x0007,0x001F,0x003F,0x007F

/*
 * $04/$104 select toward/away walking after ground and vertical settlement.
 * A map miss enters IdleOrKnockback. Record-address player selection never
 * returns null (no active players still selects P1); its CCR is not a validity
 * gate. The word X subtraction's N bit selects side, with equality right.
 * Apply consumes settlement D4=4/8/12/16/20; that domain is unchecked here.
 */
MeleeGrabEnemy_SelectWalkTowardTarget:
    jsr  MapCollision_SettleOnGround.l
    jsr  MapCollision_SettleVerticalAtPlus16.l
    beq.w  MeleeGrabEnemy_EnterIdleOrKnockback
    jsr  PickTargetPlayerByRecordAddress.l
    move.w  recScreenX(a0), d0
    cmp.w  recScreenX(a5), d0
    bmi.w  MeleeGrabEnemy_ApplyWalkLeft
    bra.opt  MeleeGrabEnemy_ApplyWalkRight
MeleeGrabEnemy_SelectWalkAwayFromTarget:
    jsr  MapCollision_SettleOnGround.l
    jsr  MapCollision_SettleVerticalAtPlus16.l
    beq.w  MeleeGrabEnemy_EnterIdleOrKnockback
    jsr  PickTargetPlayerByRecordAddress.l
    move.w  recScreenX(a0), d0
    cmp.w  recScreenX(a5), d0
    bmi.opt  MeleeGrabEnemy_ApplyWalkRight
    bra.w  MeleeGrabEnemy_ApplyWalkLeft
/*
 * Phases $14/$1C and $18/$10 are the two walk directions.  The $14/$18 pair pays
 * three points of aggression up front; the $10/$1C pair instead fires a shot
 * every eighth frame of counter $50.
 */
MeleeGrabEnemy_WalkRightAggressive:
    subq.w  #0x3, MeleeGrabEnemy_AggressionBudget(a5)
    bra.opt  MeleeGrabEnemy_WalkRight
MeleeGrabEnemy_WalkRightAndShoot:
    move.w  MeleeGrabEnemy_ActionCounter(a5), d0
    andi.w  #0x7, d0
    bne.opt  MeleeGrabEnemy_WalkRight
    move.w  #0xFFFF, d2
    move.w  #0xFFFF, d3
    move.l  #AppearanceScript_SmallParticlePal3, d5
    jsr  MeleeGrabEnemy_SpawnShotAhead(pc)
    vanilla_nop
/*
 * Positive-X walk tick. Nonzero ground settlement enters $100; vertical-map
 * miss enters Idle. Class D3 below $20 retains motion/pose; otherwise spend
 * one budget point and Apply. D4-4 indexes pointer/velocity rows; half that
 * byte offset indexes phase words. If the selected phase already matches,
 * preserve facing, mapping and velocity before the same-call reaction dispatch.
 */
MeleeGrabEnemy_WalkRight:
    jsr  MapCollision_SettleOnGround.l
    bne.w  MeleeGrabEnemy_EnterKnockbackRecovery
    jsr  MapCollision_SettleVerticalAtPlus16.l
    beq.w  MeleeGrabEnemy_EnterIdle
    cmpi.w  #0x20, d3
    bpl.opt  MeleeGrabEnemy_ApplyWalkRightAfterContact
    rts
MeleeGrabEnemy_ApplyWalkRightAfterContact:
    subq.w  #0x1, MeleeGrabEnemy_AggressionBudget(a5)
MeleeGrabEnemy_ApplyWalkRight:
    subq.w  #0x4, d4
    move.w  d4, d5
    asr.w  #0x1, d5
    .if GH_OPTIMIZE
    move.w  MeleeGrabEnemy_WalkRightNextPhaseTable(pc, d5.w), d0
    .else
    movea.l  #MeleeGrabEnemy_WalkRightNextPhaseTable, a0
    move.w  (a0, d5.w), d0
    .endif
    cmp.w  MeleeGrabEnemy_LifecyclePhase(a5), d0
    beq.w  MeleeGrabEnemy_DispatchReaction
    andi.w  #VDP_TileHFlipClearMask, recTileAttributes(a5)
    move.w  d0, MeleeGrabEnemy_LifecyclePhase(a5)
    .if GH_OPTIMIZE
    move.l  MeleeGrabEnemy_WalkRightAnimations(pc, d4.w), MeleeGrabEnemy_AnimationScript(a5)
    move.l  MeleeGrabEnemy_WalkRightVelocities(pc, d4.w), recMotionX(a5)
    .else
    movea.l  #MeleeGrabEnemy_WalkRightAnimations, a0
    move.l  (a0, d4.w), MeleeGrabEnemy_AnimationScript(a5)
    movea.l  #MeleeGrabEnemy_WalkRightVelocities, a0
    move.l  (a0, d4.w), recMotionX(a5)
    .endif
    bra.w  MeleeGrabEnemy_DispatchReaction

/*
 * The three right-facing walk tables, all indexed by the contact column d4 that $029A40 returns.
 * Entries 3 and 4 repeat the neutral walk, which is what makes the same table safe for the wider
 * contact values.
 */

MeleeGrabEnemy_WalkRightAnimations:
    .4byte  MeleeGrabEnemy_WalkNeutralMappingAnimation
    .4byte  MeleeGrabEnemy_WalkSlowMappingAnimation
    .4byte  MgeAnim_WalkContact
    .4byte  MeleeGrabEnemy_WalkNeutralMappingAnimation
    .4byte  MeleeGrabEnemy_WalkNeutralMappingAnimation

/*
 * Matching 16.16 horizontal velocities, all rightward.
 */

MeleeGrabEnemy_WalkRightVelocities:
    .4byte  0x00018000
    .4byte  0x00008000
    .4byte  0x0001E000
    .4byte  0x00014000
    .4byte  0x0001A000

/*
 * Matching next-phase values.  The walk tick only rewrites $04 when the selected phase differs from
 * the current one, so a walk that keeps the same contact column keeps its animation phase.
 */

MeleeGrabEnemy_WalkRightNextPhaseTable:
    .2byte  MeleeGrabEnemy_Phase_WalkRight, MeleeGrabEnemy_Phase_WalkRightAggressive, MeleeGrabEnemy_Phase_WalkRightAndShoot, MeleeGrabEnemy_Phase_WalkRight2, MeleeGrabEnemy_Phase_WalkRight3

MeleeGrabEnemy_WalkLeftAggressive:
    subq.w  #0x3, MeleeGrabEnemy_AggressionBudget(a5)
    bra.opt  MeleeGrabEnemy_WalkLeft
MeleeGrabEnemy_WalkLeftAndShoot:
    move.w  MeleeGrabEnemy_ActionCounter(a5), d0
    andi.w  #0x7, d0
    bne.opt  MeleeGrabEnemy_WalkLeft
    move.w  #0x1, d2
    move.w  #0xFFFF, d3
    move.l  #AppearanceScript_SmallParticlePal3, d5
    jsr  MeleeGrabEnemy_SpawnShotAhead(pc)
    vanilla_nop
/*
 * Negative-X counterpart; map miss enters IdleOrKnockback rather than Idle.
 * Phase-equality path retains facing/pose/motion just as on the positive side.
 */
MeleeGrabEnemy_WalkLeft:
    jsr  MapCollision_SettleOnGround.l
    bne.w  MeleeGrabEnemy_EnterKnockbackRecovery
    jsr  MapCollision_SettleVerticalAtPlus16.l
    beq.w  MeleeGrabEnemy_EnterIdleOrKnockback
    cmpi.w  #0x20, d3
    bpl.opt  MeleeGrabEnemy_ApplyWalkLeftAfterContact
    rts
MeleeGrabEnemy_ApplyWalkLeftAfterContact:
    subq.w  #0x1, MeleeGrabEnemy_AggressionBudget(a5)
MeleeGrabEnemy_ApplyWalkLeft:
    subq.w  #0x4, d4
    move.w  d4, d5
    asr.w  #0x1, d5
    .if GH_OPTIMIZE
    move.w  MeleeGrabEnemy_WalkLeftNextPhaseTable(pc, d5.w), d0
    .else
    movea.l  #MeleeGrabEnemy_WalkLeftNextPhaseTable, a0
    move.w  (a0, d5.w), d0
    .endif
    cmp.w  MeleeGrabEnemy_LifecyclePhase(a5), d0
    beq.w  MeleeGrabEnemy_DispatchReaction
    ori.w  #VDP_TileHFlip, recTileAttributes(a5)
    move.w  d0, MeleeGrabEnemy_LifecyclePhase(a5)
    .if GH_OPTIMIZE
    move.l  MeleeGrabEnemy_WalkLeftAnimations(pc, d4.w), MeleeGrabEnemy_AnimationScript(a5)
    move.l  MeleeGrabEnemy_WalkLeftVelocities(pc, d4.w), recMotionX(a5)
    .else
    movea.l  #MeleeGrabEnemy_WalkLeftAnimations, a0
    move.l  (a0, d4.w), MeleeGrabEnemy_AnimationScript(a5)
    movea.l  #MeleeGrabEnemy_WalkLeftVelocities, a0
    move.l  (a0, d4.w), recMotionX(a5)
    .endif
    bra.w  MeleeGrabEnemy_DispatchReaction

/*
 * The left-facing counterparts.  Note the first two animations are swapped relative to the
 * right-facing set, not mirrored copies of it.
 */

MeleeGrabEnemy_WalkLeftAnimations:
    .4byte  MeleeGrabEnemy_WalkNeutralMappingAnimation
    .4byte  MgeAnim_WalkContact
    .4byte  MeleeGrabEnemy_WalkSlowMappingAnimation
    .4byte  MeleeGrabEnemy_WalkNeutralMappingAnimation
    .4byte  MeleeGrabEnemy_WalkNeutralMappingAnimation

/*
 * Matching leftward 16.16 velocities.
 */

MeleeGrabEnemy_WalkLeftVelocities:
    .4byte  0xFFFE8000
    .4byte  0xFFFE2000
    .4byte  0xFFFF8000
    .4byte  0xFFFE6000
    .4byte  0xFFFEC000

/*
 * Matching next-phase values, four less than the right-facing ones throughout.
 */

MeleeGrabEnemy_WalkLeftNextPhaseTable:
    .2byte  MeleeGrabEnemy_Phase_WalkLeft, MeleeGrabEnemy_Phase_WalkLeftAndShoot, MeleeGrabEnemy_Phase_WalkLeftAggressive, MeleeGrabEnemy_Phase_WalkLeft2, MeleeGrabEnemy_Phase_WalkLeft3

/*
 * $9C selects the target side then executes the $A0/$A4 charge tick immediately.
 * Selection's ground result is ignored; the tick's nonzero result enters $100.
 * Vertical-map miss enters IdleOrKnockback. Positive D4=8/16 and negative
 * D4=12/20 select speeds 0.875/1.5 with budget costs 4/3; all other columns
 * use speed 2.125 and cost 2. The SLOW 0.875 row emits every counter &15==0,
 * then dispatches a reaction. Ground movement integration is external.
 */
MeleeGrabEnemy_SelectChargeDirection:
    jsr  MapCollision_SettleOnGround.l
    jsr  MapCollision_SettleVerticalAtPlus16.l
    beq.w  MeleeGrabEnemy_EnterIdleOrKnockback
    jsr  PickTargetPlayerByRecordAddress.l
    move.w  recScreenX(a0), d0
    cmp.w  recScreenX(a5), d0
    bmi.opt  MeleeGrabEnemy_ChargeSelectLeft
    move.w  #MeleeGrabEnemy_Phase_ChargeRight, MeleeGrabEnemy_LifecyclePhase(a5)
    andi.w  #VDP_TileHFlipClearMask, recTileAttributes(a5)
MeleeGrabEnemy_ChargeRight:
    jsr  MapCollision_SettleOnGround.l
    bne.w  MeleeGrabEnemy_EnterKnockbackRecovery
    jsr  MapCollision_SettleVerticalAtPlus16.l
    beq.w  MeleeGrabEnemy_EnterIdleOrKnockback
    cmpi.w  #0x8, d4
    beq.opt  MeleeGrabEnemy_ChargeRightShotLane
    cmpi.w  #0x10, d4
    beq.opt  MeleeGrabEnemy_ChargeRightMiddleLane
    subq.w  #0x2, MeleeGrabEnemy_AggressionBudget(a5)
    move.l  #0x22000, recMotionX(a5)
    bra.w  MeleeGrabEnemy_DispatchReaction
MeleeGrabEnemy_ChargeRightShotLane:
    subq.w  #0x4, MeleeGrabEnemy_AggressionBudget(a5)
    move.l  #0xE000, recMotionX(a5)
    move.w  MeleeGrabEnemy_ActionCounter(a5), d0
    andi.w  #0xF, d0
    bne.w  MeleeGrabEnemy_DispatchReaction
    move.w  #0xFFFF, d2
    move.w  #0x1, d3
    move.l  #AppearanceScript_ImpactFlashPal0, d5
    jsr  MeleeGrabEnemy_SpawnShotAhead(pc)
    vanilla_nop
    bra.w  MeleeGrabEnemy_DispatchReaction
MeleeGrabEnemy_ChargeRightMiddleLane:
    subq.w  #0x3, MeleeGrabEnemy_AggressionBudget(a5)
    move.l  #0x18000, recMotionX(a5)
    bra.w  MeleeGrabEnemy_DispatchReaction
MeleeGrabEnemy_ChargeSelectLeft:
    move.w  #MeleeGrabEnemy_Phase_ChargeLeft, MeleeGrabEnemy_LifecyclePhase(a5)
    ori.w  #VDP_TileHFlip, recTileAttributes(a5)
MeleeGrabEnemy_ChargeLeft:
    jsr  MapCollision_SettleOnGround.l
    bne.w  MeleeGrabEnemy_EnterKnockbackRecovery
    jsr  MapCollision_SettleVerticalAtPlus16.l
    beq.w  MeleeGrabEnemy_EnterIdleOrKnockback
    cmpi.w  #0xC, d4
    beq.opt  MeleeGrabEnemy_ChargeLeftShotLane
    cmpi.w  #0x14, d4
    beq.opt  MeleeGrabEnemy_ChargeLeftMiddleLane
    subq.w  #0x2, MeleeGrabEnemy_AggressionBudget(a5)
    move.l  #-0x22000, recMotionX(a5)
    bra.w  MeleeGrabEnemy_DispatchReaction
MeleeGrabEnemy_ChargeLeftShotLane:
    subq.w  #0x4, MeleeGrabEnemy_AggressionBudget(a5)
    move.l  #-0xE000, recMotionX(a5)
    move.w  MeleeGrabEnemy_ActionCounter(a5), d0
    andi.w  #0xF, d0
    bne.w  MeleeGrabEnemy_DispatchReaction
    move.w  #0x1, d2
    move.w  #0x1, d3
    move.l  #AppearanceScript_ImpactFlashPal0, d5
    jsr  MeleeGrabEnemy_SpawnShotAhead(pc)
    vanilla_nop
    bra.w  MeleeGrabEnemy_DispatchReaction
MeleeGrabEnemy_ChargeLeftMiddleLane:
    subq.w  #0x3, MeleeGrabEnemy_AggressionBudget(a5)
    move.l  #-0x18000, recMotionX(a5)
    bra.w  MeleeGrabEnemy_DispatchReaction
/*
 * $A8 resets Y velocity to zero and X=-2.5/H flip on each call. Timer underflow
 * only writes vitality=-1; the frame wrapper owns defeat. Nonzero ground probe
 * enters $10C with Y=-6; otherwise a vertical-map miss enters $110.
 * $10C adds quarter gravity AFTER both probes and advances at nonnegative Y.
 * $110 adds gravity first, then map contact returns to $A8. Neither caps gravity.
 */
MeleeGrabEnemy_DownwardLeap:
    move.l  #0x0, recMotionY(a5)
    ori.w  #VDP_TileHFlip, recTileAttributes(a5)
    move.l  #-0x28000, recMotionX(a5)
    subq.w  #0x1, MeleeGrabEnemy_ActionTimerOrSavedVitality(a5)
    bpl.opt  MeleeGrabEnemy_LeapCountdownActive
    move.w  #0xFFFF, recVitality(a5)
    rts
MeleeGrabEnemy_LeapCountdownActive:
    jsr  MapCollision_SettleOnGround.l
    beq.opt  MeleeGrabEnemy_LeapWallProbe
    move.w  #MeleeGrabEnemy_Phase_LeapLandingFromGround, MeleeGrabEnemy_LifecyclePhase(a5)
    move.l  #-0x60000, recMotionY(a5)
    rts
MeleeGrabEnemy_LeapWallProbe:
    jsr  MapCollision_SettleVerticalAtPlus16.l
    bne.opt  MeleeGrabEnemy_LeapWallContactHandled
    move.w  #MeleeGrabEnemy_Phase_LeapLandingFromWall, MeleeGrabEnemy_LifecyclePhase(a5)
MeleeGrabEnemy_LeapWallContactHandled:
    rts
MeleeGrabEnemy_LeapLandingFromGround:
    ori.w  #VDP_TileHFlip, recTileAttributes(a5)
    move.l  #-0x28000, recMotionX(a5)
    jsr  MapCollision_SettleOnGround.l
    jsr  MapCollision_ProbeDownwardSlope.l
    addi.l  #0x4000, recMotionY(a5)
    bmi.opt  MeleeGrabEnemy_LeapStillRising
    addq.w  #0x4, MeleeGrabEnemy_LifecyclePhase(a5)
MeleeGrabEnemy_LeapStillRising:
    rts
MeleeGrabEnemy_LeapLandingFromWall:
    addi.l  #0x4000, recMotionY(a5)
    ori.w  #VDP_TileHFlip, recTileAttributes(a5)
    move.l  #-0x28000, recMotionX(a5)
    jsr  MapCollision_SettleOnGround.l
    jsr  MapCollision_SettleVerticalAtPlus16.l
    beq.opt  MeleeGrabEnemy_LeapLandingTransitionDone
    move.w  #MeleeGrabEnemy_Phase_DownwardLeap, MeleeGrabEnemy_LifecyclePhase(a5)
MeleeGrabEnemy_LeapLandingTransitionDone:
    rts
/*
 * $100 probes map then selects a player (P1 fallback, not a presence gate).
 * Above-owner Y uses PRNG HIGH byte &7; equal/below uses upper word &7.
 * Pose choice uses upper word &12, not either frame counter. No PRNG advance.
 * Retry executes IdleFromWall and rolls a pose only if it leaves phase $100.
 */
MeleeGrabEnemy_KnockbackRecoverySelection:
    jsr  MapCollision_SettleOnGround.l
    jsr  MapCollision_SettleVerticalAtPlus16.l
    jsr  PickTargetPlayerByRecordAddress.l
    move.w  recScreenY(a0), d0
    cmp.w  recScreenY(a5), d0
    bpl.opt  MeleeGrabEnemy_RecoveryTargetBelow
    move.b  RandomState.w, d0
    andi.w  #0x7, d0
    beq.opt  MeleeGrabEnemy_RecoveryRetryAfterWalkDecision
MeleeGrabEnemy_RecoveryRandomPoseSelect:
    move.w  RandomState.w, d0
    andi.w  #0xC, d0
    cmpi.w  #0x8, d0
    bpl.w  MeleeGrabEnemy_EnterKnockback
    cmpi.w  #0x4, d0
    beq.w  MeleeGrabEnemy_EnterLowKnockback
    bra.w  MeleeGrabEnemy_EnterHighKnockback
MeleeGrabEnemy_RecoveryTargetBelow:
    move.w  RandomState.w, d0
    andi.w  #0x7, d0
    beq.w  MeleeGrabEnemy_EnterKnockback
MeleeGrabEnemy_RecoveryRetryAfterWalkDecision:
    bsr.w  MeleeGrabEnemy_EnterIdleFromWall
    cmpi.w  #Mge_Phase_KbRecovSelect, MeleeGrabEnemy_LifecyclePhase(a5)
    beq.opt  MeleeGrabEnemy_RecoveryRandomPoseSelect
    rts
/*
 * Phase $30 waits out countdown $4A and then returns to the walk decision.
 */
MeleeGrabEnemy_AttackStanceWait:
    /* Map miss -> Idle without spending the countdown; underflow -> Walk. */
    jsr  MapCollision_SettleVerticalAtPlus16.l
    beq.w  MeleeGrabEnemy_EnterIdle
    subq.w  #0x1, MeleeGrabEnemy_StanceCountdown(a5)
    bmi.w  MeleeGrabEnemy_EnterWalkTowardTarget
    rts
/*
 * Collision-partner reaction, not player Hold. $108 spends its countdown even
 * without status bit 5; underflow restores saved vitality and enters walk.
 * Contact uses unchecked +42: positive partner Y INTEGER enters $B8, zero or
 * negative enters $BC with the drop mapping/bounds. Coordinate/velocity fractions
 * are not part of these tests. Neither path sets a partner hold policy or link.
 */
MeleeGrabEnemy_CarryTarget:
    subq.w  #0x1, MeleeGrabEnemy_CarryContactCountdown(a5)
    bmi.w  MeleeGrabEnemy_CarryReleaseToWalk
    btst  #CollisionStatus_Damage2SubjectBit, recCollisionStatus(a5)
    beq.opt  MeleeGrabEnemy_CarryPartnerContactWait
    movea.w  MeleeGrabEnemy_CollisionPartnerRecord(a5), a0
    bsr.opt  MeleeGrabEnemy_MatchPartnerFacing
    move.w  recMotionY(a0), d0
    beq.opt  MeleeGrabEnemy_CarryPartnerDropPose
    bmi.opt  MeleeGrabEnemy_CarryPartnerDropPose
    bne.w  MeleeGrabEnemy_CarryPartnerLaunchPath
MeleeGrabEnemy_CarryPartnerLaunchPath:
    move.w  #MeleeGrabEnemy_Phase_CarryThrowRiseMonitor, MeleeGrabEnemy_LifecyclePhase(a5)
    rts
MeleeGrabEnemy_CarryPartnerDropPose:
    move.l  #MeleeGrabEnemy_CarryDropMappingFrame, MeleeGrabEnemy_AnimationScript(a5)
    move.w  #MeleeGrabEnemy_Phase_CarryThrowFallMonitor, MeleeGrabEnemy_LifecyclePhase(a5)
    move.l  #RecBounds(0, 16, -8, 8), recPrimaryBoundsLocalTop(a5)
    move.b  #(1<<CollisionList2Bit|1<<CollisionList4Bit|1<<CollisionList6Bit), recCollisionMembership(a5)
    rts
/*
 * A0=collision partner. Negative X integer gives owner X=-4/H flip CLEAR;
 * zero/positive gives +4/H flip SET. This is the original facing polarity.
 */
MeleeGrabEnemy_MatchPartnerFacing:
    move.w  recMotionX(a0), d0
    bpl.opt  MeleeGrabEnemy_MatchPartnerFacingRight
    andi.w  #VDP_TileHFlipClearMask, recTileAttributes(a5)
    move.l  #-0x40000, recMotionX(a5)
    rts
MeleeGrabEnemy_MatchPartnerFacingRight:
    ori.w  #VDP_TileHFlip, recTileAttributes(a5)
    move.l  #0x40000, recMotionX(a5)
MeleeGrabEnemy_CarryPartnerContactWait:
    rts
MeleeGrabEnemy_CarryThrowRiseMonitor:
    btst  #CollisionStatus_Damage2SubjectBit, recCollisionStatus(a5)
    beq.opt  MeleeGrabEnemy_CarryThrowMotionUpdate
    movea.w  MeleeGrabEnemy_CollisionPartnerRecord(a5), a0
    move.w  recMotionY(a0), d0
    bmi.w  MeleeGrabEnemy_EnterAirborneRecoveryWithDamage
    bne.opt  MeleeGrabEnemy_CarryThrowMotionUpdate
    move.w  recScreenY(a0), d0
    sub.w  recScreenY(a5), d0
    bmi.opt  MeleeGrabEnemy_CarryThrowMotionUpdate
    cmpi.w  #0x3, d0
    bpl.w  MeleeGrabEnemy_EnterAirborneRecoveryWithDamage
    bra.opt  MeleeGrabEnemy_CarryThrowMotionUpdate
MeleeGrabEnemy_CarryThrowFallMonitor:
    btst  #CollisionStatus_Damage2SubjectBit, recCollisionStatus(a5)
    beq.opt  MeleeGrabEnemy_CarryThrowMotionUpdate
    movea.w  MeleeGrabEnemy_CollisionPartnerRecord(a5), a0
    move.w  recMotionY(a0), d0
    beq.opt  MeleeGrabEnemy_CarryThrowMotionUpdate
    bmi.opt  MeleeGrabEnemy_CarryThrowMotionUpdate
    bra.w  MeleeGrabEnemy_EnterAirborneRecoveryWithDamage
MeleeGrabEnemy_CarryThrowMotionUpdate:
    /* Vertical-map miss -> Idle. Otherwise +/-$4000 braking may cross zero;
     * only an already-zero velocity reaches restore-to-walk (without contact).
     * Every counter &3==0 emits at fixed owner offset (-4,+12), independent of
     * facing. D1 direction is discarded by SpawnShotAhead; Y integer comes
     * from PRNG upper word &3 minus 2, X integer is -1. */
    jsr  MapCollision_SettleVerticalAtPlus16.l
    beq.w  MeleeGrabEnemy_EnterIdle
    move.l  recMotionX(a5), d0
    bmi.opt  MeleeGrabEnemy_CarryThrowMoveLeft
    beq.opt  MeleeGrabEnemy_CarryThrowStoppedCheck
    subi.l  #0x4000, recMotionX(a5)
    moveq  #-1, d1
    bra.opt  MeleeGrabEnemy_CarryThrowShotCadence
MeleeGrabEnemy_CarryThrowMoveLeft:
    addi.l  #0x4000, recMotionX(a5)
    move.w  #0x1, d1
MeleeGrabEnemy_CarryThrowShotCadence:
    move.w  MeleeGrabEnemy_ActionCounter(a5), d0
    andi.w  #0x3, d0
    bne.opt  MeleeGrabEnemy_CarryThrowShotSkipped
    move.w  RandomState.w, d3
    andi.w  #0x3, d3
    subq.w  #0x2, d3
    move.w  #0xFFFF, d2
    move.l  #AppearanceScript_SmallParticlePal3, d5
    jmp  MeleeGrabEnemy_SpawnShotAhead(pc)
    vanilla_nop
MeleeGrabEnemy_CarryThrowShotSkipped:
    rts
MeleeGrabEnemy_CarryThrowStoppedCheck:
    btst  #CollisionStatus_Damage2SubjectBit, recCollisionStatus(a5)
    bne.opt  MeleeGrabEnemy_CarryThrowShotSkipped
MeleeGrabEnemy_CarryReleaseToWalk:
    move.w  MeleeGrabEnemy_CarrySavedVitality(a5), recVitality(a5)
    bra.w  MeleeGrabEnemy_EnterWalkTowardTarget
/*
 * $B4 decrements countdown before testing. Value 3 swaps mapping; underflow
 * reloads the aggression reserve and enters walk (possibly charge selection).
 */
MeleeGrabEnemy_AggressionRecovery:
    subq.w  #0x1, Mge_AggrRecovCountdown(a5)
    bpl.opt  MeleeGrabEnemy_AggressionRecoveryCountdown
    move.w  MeleeGrabEnemy_AggressionReserve(a5), MeleeGrabEnemy_AggressionBudget(a5)
    bra.w  MeleeGrabEnemy_EnterWalkTowardTarget
MeleeGrabEnemy_AggressionRecoveryCountdown:
    cmpi.w  #0x3, Mge_AggrRecovCountdown(a5)
    bne.opt  MeleeGrabEnemy_AggressionRecoveryPoseWait
    move.l  #MgeFrame_AggrRecov, MeleeGrabEnemy_AnimationScript(a5)
MeleeGrabEnemy_AggressionRecoveryPoseWait:
    rts
/*
 * $70 regular approach: counter &3==0 spends budget; a negative result bypasses
 * the countdown/target check. Otherwise countdown decrements before sampling Y.
 * Band -16..15 selects Dash except on cadence &3==0, where frame LOW bit 0
 * chooses slow Idle drift or GroundedKnockback. Above-band behavior also tests
 * budget 12; PRNG UPPER WORD &7==0 selects Dash. Slow fallback arms 32/0 timers
 * and X=+/-0.5 from H flip, entering IdleWithMotion, not Dash. $114 is separate.
 */
MeleeGrabEnemy_ApproachDash:
    move.w  MeleeGrabEnemy_ActionCounter(a5), d0
    andi.w  #0x3, d0
    bne.opt  MeleeGrabEnemy_ApproachTimerTick
    subq.w  #0x1, MeleeGrabEnemy_AggressionBudget(a5)
    bmi.opt  MeleeGrabEnemy_ApproachRandomDashCheck
MeleeGrabEnemy_ApproachTimerTick:
    subq.w  #0x1, MeleeGrabEnemy_ApproachCountdown(a5)
    bpl.opt  MeleeGrabEnemy_ApproachHold
    jsr  DeltaToNearerPlayer.l
    cmpi.w  #0xFFF0, d5
    bmi.opt  MeleeGrabEnemy_ApproachRandomCommitCheck
    cmpi.w  #0x10, d5
    bpl.opt  MeleeGrabEnemy_ApproachRandomDashCheck
    move.w  MeleeGrabEnemy_ActionCounter(a5), d0
    andi.w  #0x3, d0
    bne.w  MeleeGrabEnemy_EnterDash
    btst  #SceneFrame_ParityBit, SceneFrameCounter_LowByte.w
    bne.opt  MeleeGrabEnemy_ApproachDashInitialize
    beq.w  MeleeGrabEnemy_EnterGroundedKnockback
MeleeGrabEnemy_ApproachRandomCommitCheck:
    move.w  RandomState.w, d0
    andi.w  #0x7, d0
    beq.w  MeleeGrabEnemy_EnterDash
    cmpi.w  #0xC, MeleeGrabEnemy_AggressionBudget(a5)
    bpl.w  MeleeGrabEnemy_EnterGroundedKnockback
    bmi.opt  MeleeGrabEnemy_ApproachDashInitialize
MeleeGrabEnemy_ApproachRandomDashCheck:
    move.w  RandomState.w, d0
    andi.w  #0x7, d0
    beq.w  MeleeGrabEnemy_EnterDash
MeleeGrabEnemy_ApproachDashInitialize:
    move.w  #0x20, MeleeGrabEnemy_TimerOrFrameIndexOrContactColumn(a5)
    move.w  #0x0, MeleeGrabEnemy_ActionTimerOrSavedVitality(a5)
    btst  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    bne.opt  MeleeGrabEnemy_ApproachDashInitializeLeft
    move.l  #0x8000, recMotionX(a5)
    bra.w  MeleeGrabEnemy_EnterIdleWithMotion
MeleeGrabEnemy_ApproachDashInitializeLeft:
    move.l  #-0x8000, recMotionX(a5)
    bra.w  MeleeGrabEnemy_EnterIdleWithMotion
MeleeGrabEnemy_ApproachHold:
    rts
/*
 * Phases $D4/$D8 and $118/$11C are the two dash pairs, one using
 * MapCollision_SettleVerticalAtMinus16 and one using the downward-slope
 * probe at foot height.  The first of each pair
 * turns toward the target and installs the dash pose; the second watches for the
 * contact that ends it.
 */
MeleeGrabEnemy_DashEntry:
    moveq  #-8, d1
    jsr  MapCollision_SettleOnGroundAtYOffset.l
    jsr  MapCollision_SettleVerticalAtMinus16.l
    beq.w  MeleeGrabEnemy_EnterIdle
    jsr  PickTargetPlayerByRecordAddress.l
    move.w  recScreenX(a0), d0
    cmp.w  recScreenX(a5), d0
    bmi.opt  MeleeGrabEnemy_DashFaceLeft
    bclr  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    move.l  #0x12000, recMotionX(a5)
    bra.opt  MeleeGrabEnemy_DashEnterMotion
MeleeGrabEnemy_DashFaceLeft:
    bset  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    move.l  #-0x12000, recMotionX(a5)
MeleeGrabEnemy_DashEnterMotion:
    move.w  #MeleeGrabEnemy_Phase_DashRecovery, MeleeGrabEnemy_LifecyclePhase(a5)
    move.w  #RecControl_RenderMovingTimedPackedCameraCulled, recRenderState(a5)
    move.l  #MeleeGrabEnemy_DashEntryMappingAnimation, MeleeGrabEnemy_AnimationScript(a5)
    move.w  #0x0, MeleeGrabEnemy_AnimationTimer(a5)
    rts
MeleeGrabEnemy_DashRecovery:
    moveq  #-8, d1
    jsr  MapCollision_SettleOnGroundAtYOffset.l
    move.w  d3, MeleeGrabEnemy_DashGroundClass(a5)
    jsr  MapCollision_SettleVerticalAtMinus16.l
    beq.w  MeleeGrabEnemy_EnterIdle
    move.w  MeleeGrabEnemy_DashGroundClass(a5), d0
    beq.w  MeleeGrabEnemy_DispatchCoarseReaction
    jsr  PickTargetPlayerByRecordAddress.l
    move.w  recScreenY(a0), d0
    cmp.w  recScreenY(a5), d0
    bpl.opt  MeleeGrabEnemy_DashRecoveryTargetBelow
    cmpi.w  #0xC, MeleeGrabEnemy_AggressionBudget(a5)
    bpl.w  MeleeGrabEnemy_EnterGroundedKnockback
    bmi.opt  MeleeGrabEnemy_DashRecoveryInitialize
MeleeGrabEnemy_DashRecoveryTargetBelow:
    move.w  RandomState.w, d0
    andi.w  #0x3, d0
    beq.w  MeleeGrabEnemy_EnterGroundedKnockback
MeleeGrabEnemy_DashRecoveryInitialize:
    move.w  #0x20, MeleeGrabEnemy_TimerOrFrameIndexOrContactColumn(a5)
    clr.w  MeleeGrabEnemy_ActionTimerOrSavedVitality(a5)
    btst  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    bne.opt  MeleeGrabEnemy_DashRecoveryInitializeLeft
    move.l  #0x8000, recMotionX(a5)
    bra.w  MeleeGrabEnemy_EnterIdleWithMotion
MeleeGrabEnemy_DashRecoveryInitializeLeft:
    move.l  #-0x8000, recMotionX(a5)
    bra.w  MeleeGrabEnemy_EnterIdleWithMotion
    rts
/*
 * $DC/$120/$48 decrement before comparing: attempt a linked hitbox when the
 * REMAINING countdown equals 8, then exit at signed underflow. $7C only waits;
 * it has no shot event. No retry after allocation failure at the equality tick.
 */
MeleeGrabEnemy_DashShotRecovery:
    subq.w  #0x1, MeleeGrabEnemy_LinkedShotCountdown(a5)
    bmi.w  MeleeGrabEnemy_EnterDash
    cmpi.w  #0x8, MeleeGrabEnemy_LinkedShotCountdown(a5)
    bne.opt  MeleeGrabEnemy_DashShotWait
    move.w  #0x6, d7
    bra.w  MeleeGrabEnemy_SpawnLinkedStrikeHitbox
MeleeGrabEnemy_DashShotWait:
    rts
MeleeGrabEnemy_SlopeApproachDash:
    /* $114 differs from $70: negative spent budget goes straight to slow Idle;
     * otherwise underflow selects SlopeDash for Y<16, X>=24 or PRNG upper word
     * &3!=0. Only Y>=16/X<24/random-zero uses the slow Idle fallback. */
    move.w  MeleeGrabEnemy_ActionCounter(a5), d0
    andi.w  #0x3, d0
    bne.opt  MeleeGrabEnemy_ApproachSlopeTimerTick
    subq.w  #0x1, MeleeGrabEnemy_AggressionBudget(a5)
    bmi.opt  MeleeGrabEnemy_SlopeDashInitialize
MeleeGrabEnemy_ApproachSlopeTimerTick:
    subq.w  #0x1, MeleeGrabEnemy_ApproachCountdown(a5)
    bpl.opt  MeleeGrabEnemy_SlopeApproachHold
    jsr  DeltaToNearerPlayer.l
    move.w  d5, d5
    bmi.w  MeleeGrabEnemy_EnterSlopeDash
    cmpi.w  #0x10, d5
    bmi.w  MeleeGrabEnemy_EnterSlopeDash
    cmpi.w  #0x18, d0
    bpl.w  MeleeGrabEnemy_EnterSlopeDash
    move.w  RandomState.w, d0
    andi.w  #0x3, d0
    bne.w  MeleeGrabEnemy_EnterSlopeDash
MeleeGrabEnemy_SlopeDashInitialize:
    move.w  #0x20, MeleeGrabEnemy_TimerOrFrameIndexOrContactColumn(a5)
    move.w  #0x0, MeleeGrabEnemy_ActionTimerOrSavedVitality(a5)
    btst  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    bne.opt  MeleeGrabEnemy_SlopeDashInitializeLeft
    move.l  #0x8000, recMotionX(a5)
    bra.w  MeleeGrabEnemy_EnterIdleWithMotion
MeleeGrabEnemy_SlopeDashInitializeLeft:
    move.l  #-0x8000, recMotionX(a5)
    bra.w  MeleeGrabEnemy_EnterIdleWithMotion
MeleeGrabEnemy_SlopeApproachHold:
    rts
MeleeGrabEnemy_SlopeDashEntry:
    moveq  #-8, d1
    jsr  MapCollision_SettleOnGroundAtYOffset.l
    move.w  #0xFFF0, d1
    jsr  MapCollision_ProbeDownwardSlope.l
    beq.opt  MeleeGrabEnemy_SlopeDashInitialize
    jsr  PickTargetPlayerByRecordAddress.l
    move.w  recScreenX(a0), d0
    cmp.w  recScreenX(a5), d0
    bmi.opt  MeleeGrabEnemy_SlopeDashFaceLeft
    bclr  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    move.l  #0x12000, recMotionX(a5)
    bra.opt  MeleeGrabEnemy_SlopeDashEnterMotion
MeleeGrabEnemy_SlopeDashFaceLeft:
    bset  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    move.l  #-0x12000, recMotionX(a5)
MeleeGrabEnemy_SlopeDashEnterMotion:
    move.w  #MeleeGrabEnemy_Phase_SlopeDashRecovery, MeleeGrabEnemy_LifecyclePhase(a5)
    move.w  #RecControl_RenderMovingTimedPackedCameraCulled, recRenderState(a5)
    move.l  #MeleeGrabEnemy_DashEntryMappingAnimation, MeleeGrabEnemy_AnimationScript(a5)
    move.w  #0x0, MeleeGrabEnemy_AnimationTimer(a5)
    rts
MeleeGrabEnemy_SlopeDashRecovery:
    /* Save first ground CLASS at +48 across the second slope probe. Miss ->
     * slow Idle; nonzero first class -> slow Idle for X<24/negative budget,
     * otherwise wait. Zero first class attempts SlopeDashShot only at X<16. */
    moveq  #-8, d1
    jsr  MapCollision_SettleOnGroundAtYOffset.l
    move.w  d3, MeleeGrabEnemy_DashGroundClass(a5)
    move.w  #0xFFF0, d1
    jsr  MapCollision_ProbeDownwardSlope.l
    beq.w  MeleeGrabEnemy_SlopeDashInitialize
    move.w  MeleeGrabEnemy_DashGroundClass(a5), d0
    beq.opt  MeleeGrabEnemy_SlopeDashCloseTarget
    jsr  DeltaToNearerPlayer.l
    cmpi.w  #0x18, d0
    bmi.w  MeleeGrabEnemy_SlopeDashInitialize
    move.w  MeleeGrabEnemy_AggressionBudget(a5), d0
    bmi.w  MeleeGrabEnemy_SlopeDashInitialize
    rts
MeleeGrabEnemy_SlopeDashCloseTarget:
    jsr  DeltaToNearerPlayer.l
    cmpi.w  #0x10, d0
    bmi.w  MeleeGrabEnemy_EnterSlopeDashShot
    rts
MeleeGrabEnemy_SlopeDashShotRecovery:
    subq.w  #0x1, MeleeGrabEnemy_LinkedShotCountdown(a5)
    bmi.w  MeleeGrabEnemy_EnterSlopeDash
    cmpi.w  #0x8, MeleeGrabEnemy_LinkedShotCountdown(a5)
    bne.opt  MeleeGrabEnemy_DashLinkedShotWait
    move.w  #0x6, d7
    bra.w  MeleeGrabEnemy_SpawnLinkedStrikeHitbox
MeleeGrabEnemy_DashLinkedShotWait:
    rts
/*
 * $4C probes side edges at -8/default and downward slope at -16. Nonzero slope
 * enters SlopeApproach before gravity; otherwise add quarter gravity WITHOUT
 * a cap. Negative Y returns, nonnegative Y rolls threshold $30 (not distance).
 * Miss initializes Idle then installs $D0 landing pose/timer 12. Success rejects
 * target Y below -24 into Idle; otherwise installs strike/timer 24 and attempts a
 * linked effect. The nearest-player sentinel is not rejected on this path.
 */
MeleeGrabEnemy_KnockbackFlight:
    move.w  #0xFFF8, d1
    jsr  MapCollision_SettleSideEdgesAtYOffset.l
    jsr  MapCollision_SettleSideEdges.l
    move.w  #0xFFF0, d1
    jsr  MapCollision_ProbeDownwardSlope.l
    bne.w  MeleeGrabEnemy_EnterSlopeApproach
    addi.l  #0x4000, recMotionY(a5)
    bmi.opt  MeleeGrabEnemy_KnockbackFlightWait
    move.w  #0x30, d6
    bsr.w  MeleeGrabEnemy_RollReactionChance
    bcc.opt  MeleeGrabEnemy_KnockbackStrike
    bsr.w  MeleeGrabEnemy_EnterIdle
    move.l  #MgeAnim_KbLanding, MeleeGrabEnemy_AnimationScript(a5)
    move.w  #MeleeGrabEnemy_Phase_KnockbackStrikeRecovery, MeleeGrabEnemy_LifecyclePhase(a5)
    move.w  #0xC, MeleeGrabEnemy_PhaseTimerOrVelocityAccumulator(a5)
MeleeGrabEnemy_KnockbackFlightWait:
    rts
MeleeGrabEnemy_KnockbackStrike:
    jsr  DeltaToNearerPlayer.l
    move.w  d5, d5
    bpl.opt  MeleeGrabEnemy_KnockbackStrikeSetup
    cmpi.w  #0xFFE8, d5
    bmi.w  MeleeGrabEnemy_EnterIdle
MeleeGrabEnemy_KnockbackStrikeSetup:
    move.w  #MeleeGrabEnemy_Phase_KnockbackStrikeRecovery, MeleeGrabEnemy_LifecyclePhase(a5)
    move.l  #MgeAnim_KbStrike, MeleeGrabEnemy_AnimationScript(a5)
    move.w  #0x0, MeleeGrabEnemy_AnimationTimer(a5)
    move.w  #0x0, MeleeGrabEnemy_ActionTimerOrSavedVitality(a5)
    move.w  #0x10, MeleeGrabEnemy_TimerOrFrameIndexOrContactColumn(a5)
    move.w  #0x18, MeleeGrabEnemy_PhaseTimerOrVelocityAccumulator(a5)
    move.w  #0x18, d7
    bra.w  MeleeGrabEnemy_SpawnLinkedStrikeHitbox
/*
 * $D0 decrements its own recovery timer, then executes Idle EVERY call.
 * Underflow first installs phase $40/recovery mapping; Idle can transition again
 * in that same call. Timer starts at 12 or 24, not a two-frame script.
 */
MeleeGrabEnemy_KnockbackStrikeRecovery:
    subq.w  #0x1, MeleeGrabEnemy_StrikeRecoveryCountdown(a5)
    bpl.opt  MeleeGrabEnemy_IdleStance
    move.w  #MeleeGrabEnemy_Phase_IdleStance, MeleeGrabEnemy_LifecyclePhase(a5)
    move.l  #MgeAnim_KbRecov, MeleeGrabEnemy_AnimationScript(a5)
    move.w  #0x0, MeleeGrabEnemy_AnimationTimer(a5)
/*
 * $40 adds thresholded quarter gravity (overshoot allowed), then side probes.
 * +48 underflow rolls threshold $84 and enters Approach ONLY on a nonzero
 * vertical probe; there is no player-distance check. Otherwise +4A decrements;
 * underflow + nonzero vertical settlement enters crouch $44/timer15, clearing
 * X/link58 and low status bits. Failed gates leave negative timers running.
 */
MeleeGrabEnemy_IdleStance:
    move.l  recMotionY(a5), d0
    bmi.opt  MeleeGrabEnemy_IdleGravityRamp
    cmpi.l  #0x60000, d0
    bpl.opt  MeleeGrabEnemy_IdleCollisionProbe
MeleeGrabEnemy_IdleGravityRamp:
    addi.l  #0x4000, d0
    move.l  d0, recMotionY(a5)
MeleeGrabEnemy_IdleCollisionProbe:
    moveq  #-8, d1
    jsr  MapCollision_SettleSideEdgesAtYOffset.l
    jsr  MapCollision_SettleSideEdges.l
    subq.w  #0x1, MeleeGrabEnemy_IdleApproachCountdown(a5)
    bpl.opt  MeleeGrabEnemy_IdleCrouchCountdown
    move.w  #0x84, d6
    bsr.w  MeleeGrabEnemy_RollReactionChance
    bcs.opt  MeleeGrabEnemy_IdleCrouchCountdown
    jsr  MapCollision_SettleVerticalAtMinus16.l
    bne.w  MeleeGrabEnemy_EnterApproachDash
MeleeGrabEnemy_IdleCrouchCountdown:
    subq.w  #0x1, MeleeGrabEnemy_IdleCrouchTimer(a5)
    bpl.opt  MeleeGrabEnemy_IdleWaitAfterCrouchCheck
    jsr  MapCollision_SettleVerticalAtPlus16.l
    beq.opt  MeleeGrabEnemy_IdleWaitAfterCrouchCheck
    move.w  #MeleeGrabEnemy_Phase_IdleCrouch, MeleeGrabEnemy_LifecyclePhase(a5)
    move.w  #0xF, MeleeGrabEnemy_IdleCrouchTimer(a5)
    move.l  #MeleeGrabEnemy_IdleCrouchMappingAnimation, MeleeGrabEnemy_AnimationScript(a5)
    move.w  #0x0, MeleeGrabEnemy_AnimationTimer(a5)
    move.l  #0x0, recMotionX(a5)
    move.w  #0x0, MeleeGrabEnemy_LinkedRecord(a5)
    move.l  #RecBounds(0, 16, -8, 8), recPrimaryBoundsLocalTop(a5)
    move.b  #(1<<CollisionList2Bit|1<<CollisionList4Bit|1<<CollisionList6Bit), recCollisionMembership(a5)
    andi.b  #~MeleeGrabStatus_ProfileMask&0xFF, MeleeGrabEnemy_StatusFlags(a5)
MeleeGrabEnemy_IdleWaitAfterCrouchCheck:
    rts
MeleeGrabEnemy_IdleCrouch:
    jsr  MapCollision_SettleVerticalAtPlus16.l
    beq.w  MeleeGrabEnemy_EnterIdle
    subq.w  #0x1, MeleeGrabEnemy_IdleCrouchTimer(a5)
    bmi.w  MeleeGrabEnemy_ResumeFromMap
    rts
MeleeGrabEnemy_AirborneDamageRecovery:
    move.w  #0xFFF8, d1
    jsr  MapCollision_SettleSideEdgesAtYOffset.l
    jsr  MapCollision_SettleSideEdges.l
    move.w  #0xFFF0, d1
    jsr  MapCollision_ProbeDownwardSlope.l
    addi.l  #0x4000, recMotionY(a5)
    bpl.w  MeleeGrabEnemy_EnterIdle
    rts
MeleeGrabEnemy_LeapFromIdle:
    jsr  MapCollision_SettleOnGround.l
    move.l  recMotionY(a5), d0
    bmi.opt  MeleeGrabEnemy_LeapGravityRamp
    cmpi.l  #0x60000, d0
    bpl.opt  MeleeGrabEnemy_LeapGroundContactProbe
MeleeGrabEnemy_LeapGravityRamp:
    addi.l  #0x4000, d0
    move.l  d0, recMotionY(a5)
MeleeGrabEnemy_LeapGroundContactProbe:
    btst  #0x7, recMotionY(a5)
    bne.opt  MeleeGrabEnemy_LeapSlopeProbe
    jsr  MapCollision_SettleVerticalAtPlus16.l
    beq.opt  MeleeGrabEnemy_LeapGroundedTimerWait
    subq.w  #0x1, MeleeGrabEnemy_ActionTimerOrSavedVitality(a5)
    bmi.w  MeleeGrabEnemy_EnterAttackStanceRandomPose
    move.l  #-0x20000, recMotionY(a5)
MeleeGrabEnemy_LeapGroundedTimerWait:
    rts
MeleeGrabEnemy_LeapSlopeProbe:
    move.w  #0xFFF8, d1
    jsr  MapCollision_SettleOnGroundAtYOffset.l
    move.w  #0xFFF0, d1
    jsr  MapCollision_ProbeDownwardSlope.l
    rts
/*
 * $34 decrements windup 50 through -1, advances to $38 and reloads 16 but
 * does not aim this call. $38 selects player/profile while preserving A0 over
 * the map probe; a miss has already entered Idle and suppresses further aim.
 * Nonnegative countdown faces target; underflow advances to $3C/reloads16 and
 * attempts one CE00 muzzle shot. Full pool still advances; recovery exits on
 * underflow. Columns 8/12 use Alternate with D7.0 retaining forced H flip;
 * other columns use Standard. Player selection never returns null.
 */
MeleeGrabEnemy_AimedShotWindup:
    subq.w  #0x1, MeleeGrabEnemy_AimCountdown(a5)
    bpl.opt  MeleeGrabEnemy_AimWindupWait
    addq.w  #0x4, MeleeGrabEnemy_LifecyclePhase(a5)
    move.w  #0x10, MeleeGrabEnemy_AimCountdown(a5)
MeleeGrabEnemy_AimWindupWait:
    rts
MeleeGrabEnemy_AimedShotAim:
    move.w  #RecControl_RenderMovingPackedCameraCulled, recRenderState(a5)
    bsr.w  MeleeGrabEnemy_SelectShooterTables
    cmpi.w  #MeleeGrabEnemy_Phase_AimedShotAim, MeleeGrabEnemy_LifecyclePhase(a5)
    bne.opt  MeleeGrabEnemy_AimAlreadyAdvanced
    subq.w  #0x1, MeleeGrabEnemy_AimCountdown(a5)
    bmi.opt  MeleeGrabEnemy_AimFaceComplete
    jmp  TargetingLaunchSupport_FaceTarget.l
MeleeGrabEnemy_AimFaceComplete:
    addq.w  #0x4, MeleeGrabEnemy_LifecyclePhase(a5)
    move.w  #0x10, MeleeGrabEnemy_AimCountdown(a5)
    jmp  TargetingLaunchSupport_AimAndPlaceAtMuzzle.l
MeleeGrabEnemy_AimAlreadyAdvanced:
    rts
MeleeGrabEnemy_AimedShotRecovery:
    subq.w  #0x1, MeleeGrabEnemy_AimCountdown(a5)
    bmi.w  MeleeGrabEnemy_ResumeFromMap
    rts
/*
 * $E0/$E4 use LongReach with no map/profile gate: countdown30 through -1 then
 * one CE00 attempt, recovery16 through -1 enters Dash. Initial phase name does
 * not imply a held player; the record-address selector supplies A0 each aim.
 */
MeleeGrabEnemy_GrabAimedShotAim:
    jsr  PickTargetPlayerByRecordAddress.l
    move.w  #0x90, d7
    movea.l  #TargetingLaunchSupport_LongReachDirectionPoses, a1
    movea.l  #TargetingLaunchSupport_LongReachMuzzleOffsets, a2
    subq.w  #0x1, MeleeGrabEnemy_AimCountdown(a5)
    bmi.opt  MeleeGrabEnemy_GrabAimComplete
    jmp  TargetingLaunchSupport_FaceTarget.l
MeleeGrabEnemy_GrabAimComplete:
    addq.w  #0x4, MeleeGrabEnemy_LifecyclePhase(a5)
    move.w  #0x10, MeleeGrabEnemy_AimCountdown(a5)
    jmp  TargetingLaunchSupport_AimAndPlaceAtMuzzle.l
MeleeGrabEnemy_GrabAimedShotRecovery:
    subq.w  #0x1, MeleeGrabEnemy_AimCountdown(a5)
    bmi.w  MeleeGrabEnemy_EnterDash
    rts
MeleeGrabEnemy_GrabShotWait:
    subq.w  #0x1, MeleeGrabEnemy_LinkedShotCountdown(a5)
    bmi.w  MeleeGrabEnemy_ResumeFromMap
    cmpi.w  #0x8, MeleeGrabEnemy_LinkedShotCountdown(a5)
    bne.opt  MeleeGrabEnemy_GrabThrowShotWait
    move.w  #0x6, d7
    bra.w  MeleeGrabEnemy_SpawnLinkedStrikeHitbox
MeleeGrabEnemy_GrabThrowShotWait:
    rts
/*
 * $50/$AC: map miss enters Idle; windup underflow spends eight more budget.
 * Threshold $10 chooses strong (bounds/membership installed, +4A=1) or light
 * (+4A=0, existing collision retained). H flip gives X=-5, phase +=4; clear
 * gives +5, phase +=8. Optional CE00 hitbox has offset X=-16/+16, Y=8.
 * Starting $AC therefore advances to $B0/$B4, NOT the $54/$58 brake pair;
 * keep this authored table alias behavior. Allocation failure retains link58.
 */
MeleeGrabEnemy_BeamLunge:
    jsr  MapCollision_SettleVerticalAtPlus16.l
    beq.w  MeleeGrabEnemy_EnterIdle
    subq.w  #0x1, MeleeGrabEnemy_LungeWindupCountdown(a5)
    bpl.opt  MeleeGrabEnemy_LungeTimerWait
    move.w  #0x0, MeleeGrabEnemy_AnimationTimer(a5)
    subi.w  #0x8, MeleeGrabEnemy_AggressionBudget(a5)
    move.w  #0x10, d6
    bsr.w  MeleeGrabEnemy_RollReactionChance
    bcs.opt  MeleeGrabEnemy_LungeAlternatePose
    move.l  #RecBounds(-12, 16, -8, 8), recPrimaryBoundsLocalTop(a5)
    move.b  #(1<<CollisionList2Bit|1<<CollisionList4Bit|1<<CollisionList6Bit), recCollisionMembership(a5)
    move.l  #MeleeGrabEnemy_LungePrimaryMappingAnimation, MeleeGrabEnemy_AnimationScript(a5)
    move.w  #0x1, MeleeGrabEnemy_LungeStrongHit(a5)
    bra.opt  MeleeGrabEnemy_LungeDirectionSetup
MeleeGrabEnemy_LungeAlternatePose:
    move.l  #MgeAnim_LungeAlt, MeleeGrabEnemy_AnimationScript(a5)
    move.w  #0x0, MeleeGrabEnemy_LungeStrongHit(a5)
MeleeGrabEnemy_LungeDirectionSetup:
    move.w  recTileAttributes(a5), d0
    andi.w  #VDP_TileHFlip, d0
    beq.opt  MeleeGrabEnemy_LungeMoveRight
    move.l  #-0x50000, recMotionX(a5)
    addq.w  #0x4, MeleeGrabEnemy_LifecyclePhase(a5)
    move.w  #0xFFF0, d7
    bra.w  MeleeGrabEnemy_SpawnLinkedLungeHitbox
    rts
MeleeGrabEnemy_LungeMoveRight:
    move.l  #0x50000, recMotionX(a5)
    addq.w  #0x8, MeleeGrabEnemy_LifecyclePhase(a5)
    move.w  #0x10, d7
    bra.w  MeleeGrabEnemy_SpawnLinkedLungeHitbox
MeleeGrabEnemy_LungeTimerWait:
    rts
/*
 * $54/$58 brake negative/positive X. Every counter &15==0 emits a D400 shot
 * BEFORE map/velocity checks; +4A chooses strong/light appearance script.
 * Then add/subtract $2000; negative branch snaps at >=0, positive only at <0
 * (positive exact zero waits another tick). Map miss enters Idle without the
 * explicit velocity clear; grounded completion clears X then uses map resume.
 */
MeleeGrabEnemy_BeamLungeNegativeX:
    move.w  MeleeGrabEnemy_ActionCounter(a5), d0
    andi.w  #0xF, d0
    bne.opt  MeleeGrabEnemy_LungeBrakeNegativeX
    move.w  #0x0, d2
    move.w  #0xFFFF, d3
    move.w  MeleeGrabEnemy_LungeStrongHit(a5), d0
    beq.opt  MeleeGrabEnemy_LungeShotLightScriptNegativeX
    move.l  #AppearanceScript_ImpactFlashPal0, d5
    bra.opt  MeleeGrabEnemy_LungeShotSpawnNegativeX
MeleeGrabEnemy_LungeShotLightScriptNegativeX:
    move.l  #AppearanceScript_SmokePuffPal3Large, d5
MeleeGrabEnemy_LungeShotSpawnNegativeX:
    jsr  MeleeGrabEnemy_SpawnShotAhead(pc)
    vanilla_nop
MeleeGrabEnemy_LungeBrakeNegativeX:
    jsr  MapCollision_SettleOnGround.l
    jsr  MapCollision_SettleVerticalAtPlus16.l
    beq.w  MeleeGrabEnemy_EnterIdle
    addi.l  #0x2000, recMotionX(a5)
    bmi.opt  MeleeGrabEnemy_LungeNegativeXMotionActive
    move.l  #0x0, recMotionX(a5)
    bra.w  MeleeGrabEnemy_ResumeFromMap
MeleeGrabEnemy_LungeNegativeXMotionActive:
    rts
MeleeGrabEnemy_BeamLungePositiveX:
    move.w  MeleeGrabEnemy_ActionCounter(a5), d0
    andi.w  #0xF, d0
    bne.opt  MeleeGrabEnemy_LungeBrakePositiveX
    move.w  #0x0, d2
    move.w  #0xFFFF, d3
    move.w  MeleeGrabEnemy_LungeStrongHit(a5), d0
    beq.opt  MeleeGrabEnemy_LungeShotLightScriptPositiveX
    move.l  #AppearanceScript_ImpactFlashPal0, d5
    bra.opt  MeleeGrabEnemy_LungeShotSpawnPositiveX
MeleeGrabEnemy_LungeShotLightScriptPositiveX:
    move.l  #AppearanceScript_SmokePuffPal3Large, d5
MeleeGrabEnemy_LungeShotSpawnPositiveX:
    jsr  MeleeGrabEnemy_SpawnShotAhead(pc)
    vanilla_nop
MeleeGrabEnemy_LungeBrakePositiveX:
    jsr  MapCollision_SettleOnGround.l
    jsr  MapCollision_SettleVerticalAtPlus16.l
    beq.w  MeleeGrabEnemy_EnterIdle
    subi.l  #0x2000, recMotionX(a5)
    bpl.opt  MeleeGrabEnemy_LungePositiveXMotionActive
    move.l  #0x0, recMotionX(a5)
    bra.w  MeleeGrabEnemy_ResumeFromMap
MeleeGrabEnemy_LungePositiveXMotionActive:
    rts
/*
 * $5C decrements 64 through -1; at remaining 36 attempts selector $98 lob
 * through the shared target/CE00/sound service. This is equality, not a range;
 * failure does not retry. Underflow resumes from map without a player gate.
 */
MeleeGrabEnemy_LobShot:
    subq.w  #0x1, MeleeGrabEnemy_LobCountdown(a5)
    bmi.w  MeleeGrabEnemy_ResumeFromMap
    move.w  MeleeGrabEnemy_LobCountdown(a5), d0
    cmpi.w  #0x24, d0
    bne.opt  MeleeGrabEnemy_LobShotCountdownWait
    jsr  PickTargetPlayerByRecordAddress.l
    move.w  #0x98, d7
    bra.w  TargetingLaunchSupport_LobProjectile
MeleeGrabEnemy_LobShotCountdownWait:
    rts
/*
 * Phase $F0 starts the grab.  A pending target that is not a player record is
 * simply released; a player record ($FFFFA400 or $FFFFA600) is taken over by
 * $02BEFE.
 */
MeleeGrabEnemy_GrabTargetEntry:
    move.l  #RecBounds(-12, 16, -8, 8), recPrimaryBoundsLocalTop(a5)
    move.b  #(1<<CollisionList2Bit|1<<CollisionList4Bit|1<<CollisionList6Bit), recCollisionMembership(a5)
    move.w  MeleeGrabEnemy_GrabTargetRecord(a5), d0
    movea.w  d0, a0
    beq.opt  MeleeGrabEnemy_GrabInvalidTargetRelease
    cmpi.w  #Player1Record, d0
    beq.opt  MeleeGrabEnemy_AttachGrabbedTarget
    cmpi.w  #Player2Record, d0
    beq.opt  MeleeGrabEnemy_AttachGrabbedTarget
    andi.b  #CollisionStatus_KeepAll, recCollisionStatus(a0)
    move.w  #0x0, recCollisionLink42(a0)
MeleeGrabEnemy_GrabInvalidTargetRelease:
    bra.w  MeleeGrabEnemy_EnterGrabShotWait
/*
 * A0=fixed player from +40, owner phase $F0. Stop both records; place player
 * at owner integer Y and X +/-16, retaining player coordinate fractions.
 * Both H flips follow the signed word side test. Advance to $F4, snapshot
 * playerHeldInput into the HIGH byte of a cleared word, load the difficulty's
 * input-change budget, then execute Hold immediately. No link is created here.
 */
MeleeGrabEnemy_AttachGrabbedTarget:
    moveq  #0, d0
    move.l  d0, recMotionX(a5)
    move.l  d0, recMotionY(a5)
    move.l  d0, recMotionX(a0)
    move.l  d0, recMotionY(a0)
    move.w  recScreenY(a5), recScreenY(a0)
    addi.w  #0x0, recScreenY(a0)
    move.w  recScreenX(a5), d0
    cmp.w  recScreenX(a0), d0
    bmi.opt  MeleeGrabEnemy_GrabTargetRight
    bset  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    bset  #VDP_TileHFlipHighByteBit, recTileAttributes(a0)
    subi.w  #0x10, d0
    bra.opt  MeleeGrabEnemy_GrabHoldSetup
MeleeGrabEnemy_GrabTargetRight:
    bclr  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    bclr  #VDP_TileHFlipHighByteBit, recTileAttributes(a0)
    addi.w  #0x10, d0
MeleeGrabEnemy_GrabHoldSetup:
    move.w  d0, recScreenX(a0)
    addq.w  #0x4, MeleeGrabEnemy_LifecyclePhase(a5)
    move.w  #0x0, MeleeGrabEnemy_AnimationTimer(a5)
    move.l  #MeleeGrabEnemy_GrabHoldMappingAnimation, MeleeGrabEnemy_AnimationScript(a5)
    move.w  #RecControl_RenderMovingTimedPackedCameraCulled, recRenderState(a5)
    move.w  #0x0, MeleeGrabEnemy_HoldInputSnapshot(a5)
    move.b  playerHeldInput(a0), MeleeGrabEnemy_HoldInputSnapshot(a5)
    .if GH_OPTIMIZE
    lea.l  MeleeGrabEnemy_HoldChangeBudgetTable(pc), a0
    .else
    movea.l  #MeleeGrabEnemy_HoldChangeBudgetTable, a0
    .endif
    move.w  DifficultySetting.w, d0
    move.w  (a0, d0.w), MeleeGrabEnemy_HoldChangeBudget(a5)
/*
 * Shared $F4/$F8/$FC handler, no phase cycling. Player policy bit 2 or absent
 * membership bit 7 returns to walk. Compare player input & $7C to the snapshot;
 * only a change spends budget. Underflow gives player Y=-4 and enters random
 * stance, not a throw. Initial high-byte snapshot usually spends one change
 * immediately. Stable path sets player hold bit 1, clears launch bit 4 and
 * writes integer Y=owner Y-3 or +2 from budget-low-byte bit 1. No X follow and
 * no explicit link clear on either early exit; collateral fields survive.
 */
MeleeGrabEnemy_GrabHold:
    move.b  #0x70, recRenderPriorityBucket(a5)
    movea.w  MeleeGrabEnemy_GrabTargetRecord(a5), a0
    btst  #CollisionPolicy_IgnoreDamageBit, recCollisionPolicy(a0)
    bne.w  MeleeGrabEnemy_EnterWalkTowardTarget
    btst  #CollisionList0Bit, recCollisionMembership(a0)
    beq.w  MeleeGrabEnemy_EnterWalkTowardTarget
    move.b  playerHeldInput(a0), d0
    andi.w  #MeleeGrabEnemy_HoldInputChangeMask, d0
    cmp.w  MeleeGrabEnemy_HoldInputSnapshot(a5), d0
    beq.opt  MeleeGrabEnemy_GrabHoldInputStable
    subq.w  #0x1, MeleeGrabEnemy_HoldChangeBudget(a5)
    bpl.opt  MeleeGrabEnemy_GrabHoldInputStable
    move.l  #-0x40000, recMotionY(a0)
    bra.w  MeleeGrabEnemy_EnterAttackStanceRandomPose
MeleeGrabEnemy_GrabHoldInputStable:
    move.w  d0, MeleeGrabEnemy_HoldInputSnapshot(a5)
    bset  #CollisionPolicy_HeldBit, recCollisionPolicy(a0)
    bclr  #CollisionPolicy_ReceivedAttackTagBit, recCollisionPolicy(a0)
    btst  #MgeHold_OffsetBelowBit, MeleeGrabEnemy_HoldOffsetBits(a5)
    bne.opt  MeleeGrabEnemy_GrabHoldOffsetBelow
    move.w  recScreenY(a5), d0
    subq.w  #0x3, d0
    move.w  d0, recScreenY(a0)
    rts
MeleeGrabEnemy_GrabHoldOffsetBelow:
    move.w  recScreenY(a5), d0
    addq.w  #0x2, d0
    move.w  d0, recScreenY(a0)
    rts

/*
 * Input-change budgets, indexed by difficulty byte offset 0/2/4/6.
 */

MeleeGrabEnemy_HoldChangeBudgetTable:
    .2byte  0x0008,0x0010,0x0014,0x0018

/*
 * $60/$64 are negative/positive-X rolling charges. Emit before animation and
 * map probes on counter &15==0; advance animation even if a probe exits.
 * Ground hit enters $68/Y=-3.5; vertical miss enters $68 without installing Y.
 * Speed targets select +/-$800 acceleration or opposite $400 correction;
 * they are not clamps. Equality is asymmetric between the two directions.
 */
MeleeGrabEnemy_RollingChargeNegativeX:
    move.w  MeleeGrabEnemy_ActionCounter(a5), d0
    andi.w  #0xF, d0
    bne.opt  MeleeGrabEnemy_RollingChargeNegativeXAfterShot
    move.w  #0x2, d2
    move.w  #0xFFFF, d3
    move.l  #AppearanceScript_SmallParticlePal3, d5
    jsr  MeleeGrabEnemy_SpawnShotAhead(pc)
    vanilla_nop
MeleeGrabEnemy_RollingChargeNegativeXAfterShot:
    bsr.w  MeleeGrabEnemy_AdvanceRollAnimation
    jsr  MapCollision_SettleOnGround.l
    bne.w  MeleeGrabEnemy_BeginChargeJump
    move.w  #0xC, d1
    jsr  MapCollision_SettleVerticalAtYOffset.l
    bne.opt  MeleeGrabEnemy_RollingChargeNegativeXContactSpeedAdjust
    addq.w  #0x8, MeleeGrabEnemy_LifecyclePhase(a5)
    rts
MeleeGrabEnemy_RollingChargeNegativeXContactSpeedAdjust:
    move.w  recMotionX(a5), d0
    bpl.opt  MeleeGrabEnemy_RollingChargeNegativeXSpeedAdjustTowardLimit
    subq.w  #0x4, d4
    move.l  MeleeGrabEnemy_NegativeRollSpeedTargets(pc, d4.w), d0
    cmp.l  recMotionX(a5), d0
    bpl.opt  MeleeGrabEnemy_RollingChargeNegativeXSpeedReturnFromLimit
MeleeGrabEnemy_RollingChargeNegativeXSpeedAdjustTowardLimit:
    subi.l  #0x800, recMotionX(a5)
    rts
MeleeGrabEnemy_RollingChargeNegativeXSpeedReturnFromLimit:
    addi.l  #0x400, recMotionX(a5)
    rts

/*
 * Negative-X speed targets, indexed by settlement D4-4: five 16.16 longs.
 */

MeleeGrabEnemy_NegativeRollSpeedTargets:
    .4byte  0xFFFE6000
    .4byte  0xFFFC8000
    .4byte  0xFFFEE000
    .4byte  0xFFFE0000
    .4byte  0xFFFE8000

MeleeGrabEnemy_RollingChargePositiveX:
    move.w  MeleeGrabEnemy_ActionCounter(a5), d0
    andi.w  #0xF, d0
    bne.opt  MeleeGrabEnemy_RollingChargePositiveXAfterShot
    move.w  #0xFFFE, d2
    move.w  #0xFFFF, d3
    move.l  #AppearanceScript_SmallParticlePal3, d5
    jsr  MeleeGrabEnemy_SpawnShotAhead(pc)
    vanilla_nop
MeleeGrabEnemy_RollingChargePositiveXAfterShot:
    bsr.w  MeleeGrabEnemy_AdvanceRollAnimation
    jsr  MapCollision_SettleOnGround.l
    bne.w  MeleeGrabEnemy_BeginChargeJump
    move.w  #0xC, d1
    jsr  MapCollision_SettleVerticalAtYOffset.l
    bne.opt  MeleeGrabEnemy_RollingChargePositiveXContactSpeedAdjust
    addq.w  #0x4, MeleeGrabEnemy_LifecyclePhase(a5)
    rts
MeleeGrabEnemy_RollingChargePositiveXContactSpeedAdjust:
    move.w  recMotionX(a5), d0
    bmi.opt  MeleeGrabEnemy_RollingChargePositiveXSpeedReturnTowardZero
    subq.w  #0x4, d4
    move.l  MeleeGrabEnemy_PositiveRollSpeedTargets(pc, d4.w), d0
    cmp.l  recMotionX(a5), d0
    bpl.opt  MeleeGrabEnemy_RollingChargePositiveXSpeedAdjustTowardLimit
MeleeGrabEnemy_RollingChargePositiveXSpeedReturnTowardZero:
    addi.l  #0x800, recMotionX(a5)
    rts
MeleeGrabEnemy_RollingChargePositiveXSpeedAdjustTowardLimit:
    subi.l  #0x400, recMotionX(a5)
    rts

/*
 * Positive-X speed targets; their row order differs from the negative table.
 */

MeleeGrabEnemy_PositiveRollSpeedTargets:
    .4byte  0x0001A000
    .4byte  0x00012000
    .4byte  0x00038000
    .4byte  0x00018000
    .4byte  0x00020000

/*
 * $68 adds quarter gravity after the ground probe and advances at Y>=0.
 * $6C adds gravity only below 6 (overshoot allowed), then probes even while
 * rising. Ground hit enters $100; vertical contact enters $60 for negative X
 * integer or $64 otherwise, without resetting velocity/roll distance.
 */
MeleeGrabEnemy_RollingChargeRise:
    bsr.w  MeleeGrabEnemy_AdvanceRollAnimation
    jsr  MapCollision_SettleOnGround.l
    addi.l  #0x4000, recMotionY(a5)
    bmi.opt  MeleeGrabEnemy_ChargeJumpApexCheck
    addq.w  #0x4, MeleeGrabEnemy_LifecyclePhase(a5)
MeleeGrabEnemy_ChargeJumpApexCheck:
    rts
MeleeGrabEnemy_RollingChargeFall:
    bsr.w  MeleeGrabEnemy_AdvanceRollAnimation
    move.l  recMotionY(a5), d0
    bmi.opt  MeleeGrabEnemy_ChargeJumpFallVelocityAdjust
    cmpi.l  #0x60000, d0
    bpl.opt  MeleeGrabEnemy_ChargeJumpGroundProbe
MeleeGrabEnemy_ChargeJumpFallVelocityAdjust:
    addi.l  #0x4000, d0
    move.l  d0, recMotionY(a5)
MeleeGrabEnemy_ChargeJumpGroundProbe:
    jsr  MapCollision_SettleOnGround.l
    bne.w  MeleeGrabEnemy_EnterKnockbackRecovery
    move.w  #0xC, d1
    jsr  MapCollision_SettleVerticalAtYOffset.l
    beq.opt  MeleeGrabEnemy_ChargeJumpGroundedTransition
    move.w  #MeleeGrabEnemy_Phase_RollingChargeNegativeX, MeleeGrabEnemy_LifecyclePhase(a5)
    tst.w  recMotionX(a5)
    bmi.opt  MeleeGrabEnemy_ChargeJumpGroundedTransition
    addq.w  #0x4, MeleeGrabEnemy_LifecyclePhase(a5)
MeleeGrabEnemy_ChargeJumpGroundedTransition:
    rts
MeleeGrabEnemy_BeginChargeJump:
    move.w  #MeleeGrabEnemy_Phase_RollingChargeRise, MeleeGrabEnemy_LifecyclePhase(a5)
    move.l  #-0x38000, recMotionY(a5)
    rts
/*
 * $74 adds $2E00 gravity without a cap; apex installs direct packed mapping,
 * advances to $78 and attempts one CE00 hitbox (lifetime32, zero XY offsets,
 * damage10). Owner setup precedes allocation, so full pool still advances and
 * retains link58. Neither child phase nor fractions/motion are initialized.
 * Prepare entry below is not rooted by a maintained source caller.
 */
MeleeGrabEnemy_LinkedEffectLaunch:
    addi.l  #0x2E00, recMotionY(a5)
    bmi.opt  MeleeGrabEnemy_LinkedEffectLaunchSetupDone
    addq.w  #0x4, MeleeGrabEnemy_LifecyclePhase(a5)
    move.w  #RecControl_RenderMovingPackedCameraCulled, recRenderState(a5)
    move.l  #MgeFrame_LinkedLaunch, MeleeGrabEnemy_AnimationScript(a5)
    clr.w  MeleeGrabEnemy_AnimationTimer(a5)
    clr.w  MeleeGrabEnemy_LinkedBounceCount(a5)
    jsr  FindFreeRecord_CE00.l
    bne.opt  MeleeGrabEnemy_LinkedEffectLaunchSetupDone
    move.w  #0x20, ParentLinkedOffsetEffect_Lifetime(a0)
    clr.w  ParentLinkedOffsetEffect_OffsetX(a0)
    clr.w  ParentLinkedOffsetEffect_OffsetY(a0)
    move.w  a5, ParentLinkedOffsetEffect_ParentRecord(a0)
    move.w  a0, MeleeGrabEnemy_LinkedRecord(a5)
    move.w  #ObjectSelector_ParentLinkedOffsetEffect, recType(a0)
    move.w  #0xA, recDamage(a0)
    move.b  #(1<<CollisionList3Bit), recCollisionMembership(a0)
    move.l  #RecBounds(-5, -1, -16, 16), recSecondaryBoundsLocalTop(a0)
MeleeGrabEnemy_LinkedEffectLaunchSetupDone:
    rts
/*
 * $78 adds $3800 below Y=6 (overshoot allowed) and probes only at Y>=0.
 * First contact increments bounce count, clears link58 so the child retires,
 * arithmetic-halves full X and installs Y=-3. Second contact enters $7C,
 * clears X and loads countdown16; no explicit unlink on that second path.
 */
MeleeGrabEnemy_LinkedEffectBounce:
    move.l  recMotionY(a5), d0
    cmpi.l  #0x60000, d0
    bpl.opt  MeleeGrabEnemy_LinkedEffectCheckDescent
    addi.l  #0x3800, d0
    move.l  d0, recMotionY(a5)
MeleeGrabEnemy_LinkedEffectCheckDescent:
    bmi.opt  MeleeGrabEnemy_LinkedEffectBounceComplete
    jsr  MapCollision_SettleVerticalAtPlus16.l
    beq.opt  MeleeGrabEnemy_LinkedEffectBounceComplete
    move.w  MeleeGrabEnemy_LinkedBounceCount(a5), d0
    bne.opt  MeleeGrabEnemy_LinkedEffectEnterRecoveryPause
    addq.w  #0x1, MeleeGrabEnemy_LinkedBounceCount(a5)
    clr.w  MeleeGrabEnemy_LinkedRecord(a5)
    move.l  recMotionX(a5), d0
    asr.l  #0x1, d0
    move.l  d0, recMotionX(a5)
    move.l  #-0x30000, recMotionY(a5)
MeleeGrabEnemy_LinkedEffectBounceComplete:
    rts
MeleeGrabEnemy_LinkedEffectEnterRecoveryPause:
    addq.w  #0x4, MeleeGrabEnemy_LifecyclePhase(a5)
    clr.l  recMotionX(a5)
    move.w  #0x10, MeleeGrabEnemy_LinkedRecoveryCountdown(a5)
    rts
MeleeGrabEnemy_LinkedEffectRecovery:
    subq.w  #0x1, MeleeGrabEnemy_LinkedRecoveryCountdown(a5)
    bmi.w  MeleeGrabEnemy_ResumeFromMap
    rts
/*
 * $80 clears hold policy bit1 first: if it was set, return in the same phase
 * without testing launch bit4. Otherwise clear/test bit4; absent -> Knockback,
 * present -> $84, damage4/bounds/membership/policy installed. $84 adds uncapped
 * quarter gravity and advances at Y>=0; $88 uses threshold6 gravity (overshoot
 * allowed) and probes even while rising, resuming Walk on contact. $8C is RTS,
 * not reached by this fall branch. Prepare entry has no maintained source caller.
 */
MeleeGrabEnemy_ThrowRecovery:
    bclr  #CollisionPolicy_HeldBit, recCollisionPolicy(a5)
    bne.opt  MeleeGrabEnemy_ThrowRecoveryCollisionRestored
    bclr  #CollisionPolicy_ReceivedAttackTagBit, recCollisionPolicy(a5)
    beq.w  MeleeGrabEnemy_EnterKnockback
    addq.w  #0x4, MeleeGrabEnemy_LifecyclePhase(a5)
    move.w  #0x4, recDamage(a5)
    move.l  #RecBounds(-8, 8, -8, 8), recSecondaryBoundsLocalTop(a5)
    move.b  #(1<<CollisionList1Bit), recCollisionMembership(a5)
    move.b  #CollisionPolicy_AttackTagMask, recCollisionPolicy(a5)
MeleeGrabEnemy_ThrowRecoveryCollisionRestored:
    rts
MeleeGrabEnemy_ThrowRecoveryRise:
    addi.l  #0x4000, recMotionY(a5)
    bmi.opt  MeleeGrabEnemy_ThrowRecoveryFallVelocityRising
    addq.w  #0x4, MeleeGrabEnemy_LifecyclePhase(a5)
MeleeGrabEnemy_ThrowRecoveryFallVelocityRising:
    rts
MeleeGrabEnemy_ThrowRecoveryFall:
    move.l  recMotionY(a5), d0
    cmpi.l  #0x60000, d0
    bpl.opt  MeleeGrabEnemy_ThrowRecoveryFallProbe
    addi.l  #0x4000, d0
    move.l  d0, recMotionY(a5)
MeleeGrabEnemy_ThrowRecoveryFallProbe:
    jsr  MapCollision_SettleVerticalAtPlus16.l
    beq.opt  MeleeGrabEnemy_ThrowRecoveryWallClear
    bra.w  MeleeGrabEnemy_EnterWalkTowardTarget
MeleeGrabEnemy_ThrowRecoveryWallClear:
    rts
MeleeGrabEnemy_ThrowRecoveryDone:
    rts
/*
 * Phase $90 is the second grab entry, the one that leads to the swing.  It reuses
 * the same release/attach split as phase $F0 and picks the swing direction from
 * the object's own X position.
 */
MeleeGrabEnemy_SwingEntry:
    move.l  #RecBounds(-12, 16, -8, 8), recPrimaryBoundsLocalTop(a5)
    move.b  #(1<<CollisionList2Bit|1<<CollisionList4Bit|1<<CollisionList6Bit), recCollisionMembership(a5)
    move.w  MeleeGrabEnemy_GrabTargetRecord(a5), d0
    movea.w  d0, a0
    beq.opt  MeleeGrabEnemy_ReleaseInvalidSwingTarget
    cmpi.w  #Player1Record, d0
    beq.opt  MeleeGrabEnemy_AttachThrownTarget
    cmpi.w  #Player2Record, d0
    beq.opt  MeleeGrabEnemy_AttachThrownTarget
    andi.b  #CollisionStatus_KeepAll, recCollisionStatus(a0)
    move.w  #0x0, recCollisionLink42(a0)
MeleeGrabEnemy_ReleaseInvalidSwingTarget:
    bra.w  MeleeGrabEnemy_EnterKnockback
MeleeGrabEnemy_AttachThrownTarget:
    moveq  #0, d0
    move.l  d0, recMotionX(a5)
    move.l  d0, recMotionY(a5)
    move.l  d0, recMotionX(a0)
    move.l  d0, recMotionY(a0)
    addq.w  #0x4, MeleeGrabEnemy_LifecyclePhase(a5)
    move.w  #0x0, MeleeGrabEnemy_AnimationTimer(a5)
    move.l  #MeleeGrabEnemy_SwingAttachMappingAnimation, MeleeGrabEnemy_AnimationScript(a5)
    move.w  #0x0, MeleeGrabEnemy_SwingDuration(a5)
    move.w  #0xFFFE, MeleeGrabEnemy_SwingFrameOffset(a5)
    cmpi.w  #0x120, recScreenX(a5)
    bmi.opt  MeleeGrabEnemy_AttachSwingTarget_FacingLeft
    ori.w  #VDP_TileHFlip, recTileAttributes(a5)
    bra.opt  MeleeGrabEnemy_SwingTarget
MeleeGrabEnemy_AttachSwingTarget_FacingLeft:
    andi.w  #VDP_TileHFlipClearMask, recTileAttributes(a5)
/*
 * Phase $94: two timed offset rows, then release on signed sentinel -1.
 * Countdown ticks before load: durations 11/10 give 12/11 placements. H flip
 * uses one's complement on X offset (-16 -> +15, -8 -> +7). Positions are
 * integer writes; fractions survive. Null +40 skips target writes but still
 * advances script/recovery. Valid release clears OWNER +40/status/policy and
 * membership bit 0, clears PLAYER hold bit 1, sets launch bit 4 and writes
 * player Y=-8, X=+/-2. Player +42 is retained, not unlinked here.
 */
MeleeGrabEnemy_SwingTarget:
    subq.w  #0x1, MeleeGrabEnemy_SwingDuration(a5)
    bpl.opt  MeleeGrabEnemy_SwingUpdateHeldTarget
    addq.w  #0x2, MeleeGrabEnemy_SwingFrameOffset(a5)
    .if GH_OPTIMIZE
    lea.l  MeleeGrabEnemy_SwingTimings(pc), a0
    .else
    movea.l  #MeleeGrabEnemy_SwingTimings, a0
    .endif
    move.w  MeleeGrabEnemy_SwingFrameOffset(a5), d0
    move.w  (a0, d0.w), d0
    bpl.opt  MeleeGrabEnemy_SwingLoadFrameDuration
    addq.w  #0x4, MeleeGrabEnemy_LifecyclePhase(a5)
    move.w  #0x20, MeleeGrabEnemy_SwingDuration(a5)
    move.w  MeleeGrabEnemy_GrabTargetRecord(a5), d0
    beq.opt  MeleeGrabEnemy_SwingRelease_NoTarget
    movea.w  d0, a1
    bclr  #CollisionList7Bit, recCollisionMembership(a5)
    move.w  #0x0, MeleeGrabEnemy_GrabTargetRecord(a5)
    move.b  #CollisionStatus_None, recCollisionStatus(a5)
    move.b  #CollisionPolicy_None, recCollisionPolicy(a5)
    bclr  #CollisionPolicy_HeldBit, recCollisionPolicy(a1)
    bset  #CollisionPolicy_ReceivedAttackTagBit, recCollisionPolicy(a1)
    move.l  #-0x80000, recMotionY(a1)
    move.w  recTileAttributes(a5), d0
    andi.w  #VDP_TileHFlip, d0
    beq.opt  MeleeGrabEnemy_SwingRelease_Rightward
    move.l  #-0x20000, recMotionX(a1)
    rts
MeleeGrabEnemy_SwingRelease_Rightward:
    move.l  #0x20000, recMotionX(a1)
MeleeGrabEnemy_SwingRelease_NoTarget:
    rts
MeleeGrabEnemy_SwingLoadFrameDuration:
    move.w  d0, MeleeGrabEnemy_SwingDuration(a5)
MeleeGrabEnemy_SwingUpdateHeldTarget:
    move.w  MeleeGrabEnemy_GrabTargetRecord(a5), d0
    beq.opt  MeleeGrabEnemy_SwingNoTarget
    movea.w  d0, a1
    bset  #CollisionPolicy_HeldBit, recCollisionPolicy(a1)
    .if GH_OPTIMIZE
    lea.l  MeleeGrabEnemy_SwingOffsets(pc), a0
    .else
    movea.l  #MeleeGrabEnemy_SwingOffsets, a0
    .endif
    move.w  MeleeGrabEnemy_SwingFrameOffset(a5), d0
    asl.w  #0x1, d0
    move.w  (a0, d0.w), d1
    move.w  recTileAttributes(a5), d2
    andi.w  #VDP_TileHFlip, d2
    beq.opt  MeleeGrabEnemy_SwingApplyHorizontalOffset
    eori.w  #0xFFFF, d1
MeleeGrabEnemy_SwingApplyHorizontalOffset:
    add.w  recScreenX(a5), d1
    move.w  d1, recScreenX(a1)
    addq.w  #0x2, d0
    move.w  (a0, d0.w), d1
    add.w  recScreenY(a5), d1
    move.w  d1, recScreenY(a1)
MeleeGrabEnemy_SwingNoTarget:
    rts

/*
 * Two duration words followed by -1; corresponding signed integer X/Y pairs.
 * SwingFrameOffset is a word-table byte offset; position pairs use twice it.
 */

MeleeGrabEnemy_SwingTimings:
    .2byte  11, 10, -1
MeleeGrabEnemy_SwingOffsets:
    .2byte  -16, -18   /* first held pose */
    .2byte   -8, -24   /* second held pose */

MeleeGrabEnemy_SwingRecovery:
    subq.w  #0x1, MeleeGrabEnemy_ActionTimerOrSavedVitality(a5)
    bmi.w  MeleeGrabEnemy_ResumeFromMap
    rts
/*
 * $C4 adds $2000 uncapped gravity; only at Y>=0 does map contact enter $C8.
 * $C8 sets shake16/queues sound $CE before optional D400 allocation. Up to ten
 * ScriptedAppearance children use cosine X/sine Y: offsets 00,70,60,50,40 then
 * 00,70,60,50,40 again. FIRST five velocities are arithmetic-halved. Full pool
 * stops production; all paths advance to $CC/set scene bit0/load retire timer128.
 * $CC has no alpha/flash operation: the 129th call marks retirement and clears
 * SceneEventFlags bit7. The death prepare entry has no maintained source caller.
 */
MeleeGrabEnemy_DeathFall:
    addi.l  #0x2000, recMotionY(a5)
    bpl.opt  MeleeGrabEnemy_DeathFall_StillAirborne
    rts
MeleeGrabEnemy_DeathFall_StillAirborne:
    jsr  MapCollision_SettleVerticalAtPlus16.l
    beq.opt  MeleeGrabEnemy_DeathFall_WallClear
    addq.w  #0x4, MeleeGrabEnemy_LifecyclePhase(a5)
    move.w  #RecControl_ApplyMotionX|RecControl_ApplyMotionY|RecControl_CameraLinked, recRenderState(a5)
MeleeGrabEnemy_DeathFall_WallClear:
    rts
MeleeGrabEnemy_DeathDebrisBurst:
    move.w  #0x10, ScreenShakeXCountdown.w
    move.b  #0xCE, d0
    jsr  SoundCommandQueue_Enqueue.l
    movea.l  #SineCycleLong, a1
    movea.l  #CosineCycleLong, a2
    moveq  #0, d3
    move.w  #0x9, d7
MeleeGrabEnemy_DeathDebrisLoop:
    jsr  FindFreeRecord_D400.l
    bne.opt  MeleeGrabEnemy_DeathDebrisSpawnComplete
    move.l  (a1, d3.w), d1
    move.l  (a2, d3.w), d2
    cmpi.w  #0x5, d7
    bmi.opt  MeleeGrabEnemy_DeathDebrisVelocityReady
    asr.l  #0x1, d1
    asr.l  #0x1, d2
MeleeGrabEnemy_DeathDebrisVelocityReady:
    move.l  d2, recMotionX(a0)
    move.l  d1, recMotionY(a0)
    move.w  #ObjectSelector_ScriptedAppearance, recType(a0)
    move.l  #AppearanceScript_BurstPal0, ScriptedAppearanceRecord_ScriptCursor(a0)
    move.w  recScreenX(a5), recScreenX(a0)
    move.w  recScreenY(a5), recScreenY(a0)
    subi.w  #0x10, d3
    andi.w  #0x7C, d3
    cmpi.w  #0x40, d3
    bpl.opt  MeleeGrabEnemy_DeathDebrisIndexWrap
    moveq  #0, d3
MeleeGrabEnemy_DeathDebrisIndexWrap:
    dbra  d7, MeleeGrabEnemy_DeathDebrisLoop
MeleeGrabEnemy_DeathDebrisSpawnComplete:
    addq.w  #0x4, MeleeGrabEnemy_LifecyclePhase(a5)
    bset  #MeleeGrabEnemy_Scene_DeathDebrisBit, MeleeGrabEnemy_SceneFlags.w
    move.w  #0x80, MeleeGrabEnemy_DeathRetireCountdown(a5)
    rts
MeleeGrabEnemy_DeathRetireWait:
    subq.w  #0x1, MeleeGrabEnemy_DeathRetireCountdown(a5)
    bpl.opt  MeleeGrabEnemy_DeathRetireWaitReturn
    move.w  #RecControl_Retire, recRenderState(a5)
    bclr  #SceneEvent_RequestBit, SceneEventFlags.w
MeleeGrabEnemy_DeathRetireWaitReturn:
    rts
/*
 * Hidden $EC: existing solid-contact byte enters Walk without point probes.
 * Otherwise probe up to eight integer Y rows per call, preserving X across
 * query. Class<$30 advances by8; class>=$30 with bit3 set lands immediately,
 * otherwise spend solid-row budget and land on underflow. Landing subtracts16
 * and chooses Idle/Walk via settlement. Only after all eight misses does Y>=
 * $15F mark retirement; fractions survive and signed-word wrapping is retained.
 */
MeleeGrabEnemy_SpawnFromAbove:
    tst.b  recSolidContactFlags(a5)
    bne.w  MeleeGrabEnemy_EnterWalkTowardTarget
    move.w  recScreenX(a5), d0
    move.w  #0x7, d7
MeleeGrabEnemy_SpawnAboveProbeLoop:
    move.w  recScreenY(a5), d1
    movem.l  d0, -(a7)
    jsr  MapCollision_QueryPoint.l
    movem.l  (a7)+, d0
    cmpi.w  #0x30, d2
    bmi.opt  MeleeGrabEnemy_SpawnAboveAdvanceStep
    btst  #0x3, d2
    bne.opt  MeleeGrabEnemy_SpawnAboveLandingContact
    subq.w  #0x1, MeleeGrabEnemy_SpawnSolidRowBudget(a5)
    bmi.opt  MeleeGrabEnemy_SpawnAboveLandingContact
MeleeGrabEnemy_SpawnAboveAdvanceStep:
    addq.w  #0x8, recScreenY(a5)
    dbra  d7, MeleeGrabEnemy_SpawnAboveProbeLoop
    cmpi.w  #0x15F, recScreenY(a5)
    bmi.opt  MeleeGrabEnemy_SpawnAboveHeightLimitCheck
    move.w  #RecControl_Retire, recRenderState(a5)
MeleeGrabEnemy_SpawnAboveHeightLimitCheck:
    rts
MeleeGrabEnemy_SpawnAboveLandingContact:
    subi.w  #0x10, recScreenY(a5)
    jsr  MapCollision_SettleVerticalAtPlus16.l
    beq.w  MeleeGrabEnemy_EnterIdle
    bra.w  MeleeGrabEnemy_EnterWalkTowardTarget
/*
 * Optional CE00 reciprocal-link hitboxes. First: D7.w lifetime, Y offset 0,
 * X offset +/-28 from H flip, damage 6 (50 iff PRNG UPPER WORD exactly $7650).
 * Second: D7.w X offset, Y offset 8, lifetime28, damage 8 or4 from owner +4A.
 * These are INTEGER OFFSETS, not velocity or phase. Neither clears child phase,
 * motion or fractions; failure writes no child and retains owner link58. A5/A6
 * preserved; D0/A0 scratch, CCR path-dependent. No PRNG advance or hardware.
 */
MeleeGrabEnemy_SpawnLinkedStrikeHitbox:
    jsr  FindFreeRecord_CE00.l
    bne.opt  MeleeGrabEnemy_SpawnLinkedShot_FirstAttemptDone
    move.w  d7, ParentLinkedOffsetEffect_Lifetime(a0)
    move.w  #0x0, ParentLinkedOffsetEffect_OffsetY(a0)
    move.w  a5, ParentLinkedOffsetEffect_ParentRecord(a0)
    move.w  a0, MeleeGrabEnemy_LinkedRecord(a5)
    move.w  #ObjectSelector_ParentLinkedOffsetEffect, recType(a0)
    move.b  #(1<<CollisionList3Bit), recCollisionMembership(a0)
    move.w  #0x6, recDamage(a0)
    move.w  RandomState.w, d0
    cmpi.w  #0x7650, d0
    bne.opt  MeleeGrabEnemy_SpawnLinkedShot_OffsetByFacing
    move.w  #0x32, recDamage(a0)
MeleeGrabEnemy_SpawnLinkedShot_OffsetByFacing:
    btst  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    beq.opt  MeleeGrabEnemy_SpawnLinkedShot_InstallYOffset
    move.w  #0xFFE4, ParentLinkedOffsetEffect_OffsetX(a0)
    move.l  #RecBounds(-10, 9, -10, 24), recSecondaryBoundsLocalTop(a0)
    rts
MeleeGrabEnemy_SpawnLinkedShot_InstallYOffset:
    move.w  #0x1C, ParentLinkedOffsetEffect_OffsetX(a0)
    move.l  #RecBounds(-10, 9, -24, 10), recSecondaryBoundsLocalTop(a0)
MeleeGrabEnemy_SpawnLinkedShot_FirstAttemptDone:
    rts
MeleeGrabEnemy_SpawnLinkedLungeHitbox:
    jsr  FindFreeRecord_CE00.l
    bne.opt  MeleeGrabEnemy_SpawnLinkedShot_SecondAllocationFailed
    move.w  #0x1C, ParentLinkedOffsetEffect_Lifetime(a0)
    move.w  d7, ParentLinkedOffsetEffect_OffsetX(a0)
    move.w  #0x8, ParentLinkedOffsetEffect_OffsetY(a0)
    move.w  a5, ParentLinkedOffsetEffect_ParentRecord(a0)
    move.w  a0, MeleeGrabEnemy_LinkedRecord(a5)
    move.w  #ObjectSelector_ParentLinkedOffsetEffect, recType(a0)
    move.b  #(1<<CollisionList3Bit), recCollisionMembership(a0)
    move.l  #RecBounds(-4, 3, -6, 6), recSecondaryBoundsLocalTop(a0)
    move.w  MeleeGrabEnemy_LungeStrongHit(a5), d0
    beq.opt  MeleeGrabEnemy_SpawnLinkedShot_LightDamage
    move.w  #0x8, recDamage(a0)
    rts
MeleeGrabEnemy_SpawnLinkedShot_LightDamage:
    move.w  #0x4, recDamage(a0)
MeleeGrabEnemy_SpawnLinkedShot_SecondAllocationFailed:
    rts
/*
 * Roll uses +4C signed 16.16 distance, +48 four-pointer byte offset. Test the
 * OLD accumulator against +/-8 before adding current X velocity; consume at
 * most one frame step per call. Negative equality does not step, positive
 * equality does. X INTEGER sign selects the test; no absolute-distance fold.
 */
MeleeGrabEnemy_AdvanceRollAnimation:
    move.l  MeleeGrabEnemy_RollDistanceAccumulator(a5), d0
    move.l  d0, d1
    move.w  recMotionX(a5), d2
    bpl.opt  MeleeGrabEnemy_AdvanceRollAnimation_PositiveMotionCheck
    addi.l  #0x80000, d1
    bpl.opt  MeleeGrabEnemy_AdvanceRollAnimation_AccumulateDistance
    bra.opt  MeleeGrabEnemy_AdvanceRollAnimation_FrameStep
MeleeGrabEnemy_AdvanceRollAnimation_PositiveMotionCheck:
    subi.l  #0x80000, d1
    bmi.opt  MeleeGrabEnemy_AdvanceRollAnimation_AccumulateDistance
MeleeGrabEnemy_AdvanceRollAnimation_FrameStep:
    add.l  recMotionX(a5), d1
    move.l  d1, MeleeGrabEnemy_RollDistanceAccumulator(a5)
    .if GH_OPTIMIZE
    lea.l  MeleeGrabEnemy_RollAnimations(pc), a0
    .else
    movea.l  #MeleeGrabEnemy_RollAnimations, a0
    .endif
    move.w  MeleeGrabEnemy_RollFrameOffset(a5), d1
    addq.w  #0x4, d1
    andi.w  #0xC, d1
    move.w  d1, MeleeGrabEnemy_RollFrameOffset(a5)
    move.l  (a0, d1.w), MeleeGrabEnemy_AnimationScript(a5)
    rts
MeleeGrabEnemy_AdvanceRollAnimation_AccumulateDistance:
    add.l  recMotionX(a5), d0
    move.l  d0, MeleeGrabEnemy_RollDistanceAccumulator(a5)
    rts

/*
 * Four rolling frames stepped by distance travelled rather than by a frame counter, so the roll
 * stays in phase with the ground.
 */

MeleeGrabEnemy_RollAnimations:
    .4byte  MeleeGrabEnemy_RollFrameInitialMappingFrame
    .4byte  MeleeGrabEnemy_RollFrameMiddleMappingFrame
    .4byte  MeleeGrabEnemy_RollFrameOuterMappingFrame
    .4byte  MeleeGrabEnemy_RollFrameInitialMappingFrame

/*
 * Select Standard or Alternate pose/muzzle profile. Preserve selected A0 over
 * vertical settlement; miss enters Idle in this subcall. Columns 8/12 force
 * H flip set/clear and retain it via D7.0; other columns let aiming choose it.
 */
MeleeGrabEnemy_SelectShooterTables:
    jsr  PickTargetPlayerByRecordAddress.l
    move.l  a0, -(a7)
    jsr  MapCollision_SettleVerticalAtPlus16.l
    movea.l  (a7)+, a0
    beq.w  MeleeGrabEnemy_EnterIdle
    cmpi.w  #0x8, d4
    beq.opt  MeleeGrabEnemy_SelectShooterB_MirroredFacing
    cmpi.w  #0xC, d4
    beq.opt  MeleeGrabEnemy_SelectShooterB_UnmirroredFacing
    move.w  #0x90, d7
    movea.l  #TargetingLaunchSupport_StandardDirectionPoses, a1
    movea.l  #TargetingLaunchSupport_StandardMuzzleOffsets, a2
    rts
MeleeGrabEnemy_SelectShooterB_MirroredFacing:
    bset  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    move.w  #0x91, d7
    movea.l  #TargetingLaunchSupport_AlternateDirectionPoses, a1
    movea.l  #TargetingLaunchSupport_AlternateMuzzleOffsets, a2
    rts
MeleeGrabEnemy_SelectShooterB_UnmirroredFacing:
    bclr  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    move.w  #0x91, d7
    movea.l  #TargetingLaunchSupport_AlternateDirectionPoses, a1
    movea.l  #TargetingLaunchSupport_AlternateMuzzleOffsets, a2
    rts
/*
 * D400 optional ScriptedAppearance at fixed integer offset (-4,+12), not a
 * facing-relative muzzle. D2/D3 are velocity HIGH words, D5 script pointer.
 * Allocation does not clear a slot: XY and velocity fractions/other fields
 * survive. Failure writes no child. Allocator preserves arguments; A0/CCR are
 * scratch, not a uniform success result after construction. No direct queue/VDP.
 */
MeleeGrabEnemy_SpawnShotAhead:
    move.w  #0xFFFC, d4
    move.w  #0xC, d1
    bra.w  MeleeGrabEnemy_SpawnShot
MeleeGrabEnemy_SpawnShot:
    jsr  FindFreeRecord_D400.l
    bne.opt  MeleeGrabEnemy_SpawnShot_NoFreeRecord
    move.w  recScreenX(a5), recScreenX(a0)
    move.w  recScreenY(a5), recScreenY(a0)
    add.w  d4, recScreenX(a0)
    add.w  d1, recScreenY(a0)
    move.w  #ObjectSelector_ScriptedAppearance, recType(a0)
    move.w  d2, recMotionX(a0)
    move.w  d3, recMotionY(a0)
    move.l  d5, ScriptedAppearanceRecord_ScriptCursor(a0)
MeleeGrabEnemy_SpawnShot_NoFreeRecord:
    rts
/*
 * The phase-entry helpers.  Each one writes phase word $04, the display word $02,
 * the animation pointer $08 and the behaviour flags $5E for one phase, so the
 * transitions elsewhere in the file stay single branches.  Several share a tail
 * where only the phase number differs.
 */
MeleeGrabEnemy_EnterWalkTowardTarget:
    btst  #MgeBehav_ChargeWalkBit, MeleeGrabEnemy_BehaviourFlags(a5)
    bne.opt  MeleeGrabEnemy_EnterChargeSelection
    move.w  #MeleeGrabEnemy_Phase_SelectWalkTowardTarget, MeleeGrabEnemy_LifecyclePhase(a5)
MeleeGrabEnemy_WalkEntryCommon:
    move.w  #RecControl_RenderMovingTimedPackedCameraCulled, recRenderState(a5)
    move.l  #MeleeGrabEnemy_WalkNeutralMappingAnimation, MeleeGrabEnemy_AnimationScript(a5)
    move.w  #0x0, MeleeGrabEnemy_AnimationTimer(a5)
    andi.b  #~MeleeGrabStatus_ProfileMask&0xFF, MeleeGrabEnemy_StatusFlags(a5)
    move.l  #RecBounds(-12, 16, -8, 8), recPrimaryBoundsLocalTop(a5)
    move.b  #(1<<CollisionList2Bit|1<<CollisionList4Bit|1<<CollisionList6Bit), recCollisionMembership(a5)
    rts
MeleeGrabEnemy_EnterWalkAwayFromTarget:
    move.w  #Mge_Phase_SelectWalkAway, MeleeGrabEnemy_LifecyclePhase(a5)
    bra.opt  MeleeGrabEnemy_WalkEntryCommon
MeleeGrabEnemy_EnterChargeSelection:
    cmpi.w  #MeleeGrabEnemy_Phase_SelectChargeDirection, MeleeGrabEnemy_LifecyclePhase(a5)
    beq.opt  MeleeGrabEnemy_ChargeEntryAlreadyActive
    cmpi.w  #MeleeGrabEnemy_Phase_ChargeRight, MeleeGrabEnemy_LifecyclePhase(a5)
    beq.opt  MeleeGrabEnemy_ChargeEntryAlreadyActive
    cmpi.w  #MeleeGrabEnemy_Phase_ChargeLeft, MeleeGrabEnemy_LifecyclePhase(a5)
    beq.opt  MeleeGrabEnemy_ChargeEntryAlreadyActive
    move.w  #MeleeGrabEnemy_Phase_SelectChargeDirection, MeleeGrabEnemy_LifecyclePhase(a5)
    move.w  #RecControl_RenderMovingTimedPackedCameraCulled, recRenderState(a5)
    move.l  #MeleeGrabEnemy_WalkSlowMappingAnimation, MeleeGrabEnemy_AnimationScript(a5)
    move.w  #0x0, MeleeGrabEnemy_AnimationTimer(a5)
    andi.b  #~MeleeGrabStatus_ProfileMask&0xFF, MeleeGrabEnemy_StatusFlags(a5)
    move.l  #RecBounds(-12, 16, -8, 8), recPrimaryBoundsLocalTop(a5)
    move.b  #(1<<CollisionList2Bit|1<<CollisionList4Bit|1<<CollisionList6Bit), recCollisionMembership(a5)
MeleeGrabEnemy_ChargeEntryAlreadyActive:
    rts
MeleeGrabEnemy_EnterDownwardLeap:
    move.w  #MeleeGrabEnemy_Phase_DownwardLeap, MeleeGrabEnemy_LifecyclePhase(a5)
    move.w  #RecControl_RenderMovingTimedPackedCameraCulled, recRenderState(a5)
    move.l  #MeleeGrabEnemy_DownwardLeapMappingAnimation, MeleeGrabEnemy_AnimationScript(a5)
    move.w  #0x0, MeleeGrabEnemy_AnimationTimer(a5)
    move.l  #-0x28000, recMotionX(a5)
    move.w  #0x200, MeleeGrabEnemy_ActionTimerOrSavedVitality(a5)
    andi.b  #~(1<<MeleeGrabStatus_DefeatDeferredBit)&0xFF, MeleeGrabEnemy_StatusFlags(a5)
    ori.b  #(1<<MeleeGrabStatus_IgnoreHitRecoilBit|1<<MeleeGrabStatus_NoAggressionBit|1<<MeleeGrabStatus_NoGrabBit|1<<MeleeGrabStatus_HoldActionBit), MeleeGrabEnemy_StatusFlags(a5)
    move.l  #RecBounds(-12, 16, -8, 8), recPrimaryBoundsLocalTop(a5)
    move.b  #(1<<CollisionList2Bit|1<<CollisionList4Bit|1<<CollisionList6Bit), recCollisionMembership(a5)
    rts
MeleeGrabEnemy_EnterAttackStanceRandomPose:
    move.w  #MeleeGrabEnemy_Phase_AttackStanceWait, MeleeGrabEnemy_LifecyclePhase(a5)
    move.w  #RecControl_RenderMovingTimedPackedCameraCulled, recRenderState(a5)
    move.w  #0x0, MeleeGrabEnemy_AnimationTimer(a5)
    move.l  #0x0, recMotionX(a5)
    move.w  #0x50, MeleeGrabEnemy_ActionTimerOrSavedVitality(a5)
    andi.b  #~(1<<MeleeGrabStatus_IgnoreHitRecoilBit|1<<MeleeGrabStatus_NoGrabBit|1<<MeleeGrabStatus_DefeatDeferredBit|1<<MeleeGrabStatus_HoldActionBit)&0xFF, MeleeGrabEnemy_StatusFlags(a5)
    ori.b  #(1<<MeleeGrabStatus_NoAggressionBit), MeleeGrabEnemy_StatusFlags(a5)
    move.l  #RecBounds(-12, 16, -8, 8), recPrimaryBoundsLocalTop(a5)
    move.b  #(1<<CollisionList2Bit|1<<CollisionList4Bit|1<<CollisionList6Bit), recCollisionMembership(a5)
    move.w  MeleeGrabEnemy_AggressionReserve(a5), MeleeGrabEnemy_AggressionBudget(a5)
    jsr  MapCollision_SettleVerticalAtPlus16.l
    beq.w  MeleeGrabEnemy_EnterIdle
    cmpi.w  #0x4, d4
    beq.opt  MeleeGrabEnemy_AttackStanceSelectRandomPose
    cmpi.w  #0x10, d4
    beq.opt  MeleeGrabEnemy_AttackStanceSelectRandomPose
    cmpi.w  #0x14, d4
    bne.opt  MeleeGrabEnemy_SelectAttackStanceSlopeAnimation
MeleeGrabEnemy_AttackStanceSelectRandomPose:
    move.l  #MgeAnim_StanceFallback, MeleeGrabEnemy_AnimationScript(a5)
    move.w  RandomState.w, d0
    bmi.opt  MeleeGrabEnemy_AttackStanceDefaultPose
    andi.w  #0x1C, d0
    move.l  MeleeGrabEnemy_AttackStanceAnimations(pc, d0.w), MeleeGrabEnemy_AnimationScript(a5)
MeleeGrabEnemy_AttackStanceDefaultPose:
    rts

/*
 * Eight phase-$30 pointers selected by PRNG UPPER word bits2..4 only when its
 * sign bit is clear. Negative upper word retains fallback mapping. Rows4/5 alias.
 */

MeleeGrabEnemy_AttackStanceAnimations:
    .4byte  MeleeGrabEnemy_AttackStanceRandomPoseA
    .4byte  MeleeGrabEnemy_AttackStanceRandomPoseB
    .4byte  MeleeGrabEnemy_AttackStanceRandomPoseC
    .4byte  MeleeGrabEnemy_AttackStanceRandomPoseD
    .4byte  MeleeGrabEnemy_AttackStanceRandomPoseE
    .4byte  MeleeGrabEnemy_AttackStanceRandomPoseE
    .4byte  MeleeGrabEnemy_AttackStanceRandomPoseG
    .4byte  MeleeGrabEnemy_AttackStanceRandomPoseH

/*
 * Pick the phase-$30 animation from the facing and the contact column, so the
 * pose matches the slope the object is standing on.
 */
MeleeGrabEnemy_SelectAttackStanceSlopeAnimation:
    btst  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    bne.opt  MeleeGrabEnemy_AttackStanceSelectLeftPose
    cmpi.w  #0xC, d4
    bne.opt  MeleeGrabEnemy_AttackStanceRightNonEdgePose
    move.l  #MgeAnim_StanceSlopeEdge, MeleeGrabEnemy_AnimationScript(a5)
    rts
MeleeGrabEnemy_AttackStanceRightNonEdgePose:
    move.l  #MgeAnim_StanceSlopeIn, MeleeGrabEnemy_AnimationScript(a5)
    rts
MeleeGrabEnemy_AttackStanceSelectLeftPose:
    cmpi.w  #0x8, d4
    bne.opt  MeleeGrabEnemy_AttackStanceLeftNonEdgePose
    move.l  #MgeAnim_StanceSlopeEdge, MeleeGrabEnemy_AnimationScript(a5)
    rts
MeleeGrabEnemy_AttackStanceLeftNonEdgePose:
    move.l  #MgeAnim_StanceSlopeIn, MeleeGrabEnemy_AnimationScript(a5)
    rts
MeleeGrabEnemy_EnterAttackStance:
    move.w  #MeleeGrabEnemy_Phase_AttackStanceWait, MeleeGrabEnemy_LifecyclePhase(a5)
    move.w  #RecControl_RenderMovingTimedPackedCameraCulled, recRenderState(a5)
    move.l  #MgeAnim_StanceDefault, MeleeGrabEnemy_AnimationScript(a5)
    move.w  #0x0, MeleeGrabEnemy_AnimationTimer(a5)
    move.w  MeleeGrabEnemy_AggressionReserve(a5), MeleeGrabEnemy_AggressionBudget(a5)
    move.l  #0x0, recMotionX(a5)
    move.w  #0x50, MeleeGrabEnemy_ActionTimerOrSavedVitality(a5)
    andi.b  #~(1<<MeleeGrabStatus_IgnoreHitRecoilBit|1<<MeleeGrabStatus_NoGrabBit|1<<MeleeGrabStatus_DefeatDeferredBit|1<<MeleeGrabStatus_HoldActionBit)&0xFF, MeleeGrabEnemy_StatusFlags(a5)
    ori.b  #(1<<MeleeGrabStatus_NoAggressionBit), MeleeGrabEnemy_StatusFlags(a5)
    move.l  #RecBounds(0, 16, -8, 8), recPrimaryBoundsLocalTop(a5)
    move.b  #(1<<CollisionList2Bit|1<<CollisionList4Bit|1<<CollisionList6Bit), recCollisionMembership(a5)
    rts
MeleeGrabEnemy_EnterAttackStanceAlternate:
    /* No maintained caller found. Unlike default stance, retains aggression;
     * installs the alternate pose with countdown 120 (121 calls to underflow). */
    move.w  #MeleeGrabEnemy_Phase_AttackStanceWait, MeleeGrabEnemy_LifecyclePhase(a5)
    move.w  #RecControl_RenderMovingTimedPackedCameraCulled, recRenderState(a5)
    move.l  #MgeAnim_StanceAlt, MeleeGrabEnemy_AnimationScript(a5)
    move.w  #0x0, MeleeGrabEnemy_AnimationTimer(a5)
    move.l  #0x0, recMotionX(a5)
    move.w  #0x78, MeleeGrabEnemy_ActionTimerOrSavedVitality(a5)
    andi.b  #~(1<<MeleeGrabStatus_IgnoreHitRecoilBit|1<<MeleeGrabStatus_NoGrabBit|1<<MeleeGrabStatus_DefeatDeferredBit|1<<MeleeGrabStatus_HoldActionBit)&0xFF, MeleeGrabEnemy_StatusFlags(a5)
    ori.b  #(1<<MeleeGrabStatus_NoAggressionBit), MeleeGrabEnemy_StatusFlags(a5)
    move.l  #RecBounds(-12, 16, -8, 8), recPrimaryBoundsLocalTop(a5)
    move.b  #(1<<CollisionList2Bit|1<<CollisionList4Bit|1<<CollisionList6Bit), recCollisionMembership(a5)
    rts
MeleeGrabEnemy_EnterAimedShot:
    move.w  #MeleeGrabEnemy_Phase_AimedShotWindup, MeleeGrabEnemy_LifecyclePhase(a5)
    move.w  #RecControl_RenderMovingTimedPackedCameraCulled, recRenderState(a5)
    move.w  #0x0, MeleeGrabEnemy_AnimationTimer(a5)
    move.w  #0x32, MeleeGrabEnemy_AimCountdown(a5)
    move.l  #0x0, recMotionX(a5)
    andi.b  #~(1<<MeleeGrabStatus_DefeatDeferredBit)&0xFF, MeleeGrabEnemy_StatusFlags(a5)
    ori.b  #(1<<MeleeGrabStatus_IgnoreHitRecoilBit|1<<MeleeGrabStatus_NoAggressionBit|1<<MeleeGrabStatus_NoGrabBit|1<<MeleeGrabStatus_HoldActionBit), MeleeGrabEnemy_StatusFlags(a5)
    jsr  MapCollision_SettleVerticalAtPlus16.l
    beq.w  MeleeGrabEnemy_EnterIdle
    cmpi.w  #0x8, d4
    beq.opt  MeleeGrabEnemy_AimedShotPoseColumn8
    cmpi.w  #0xC, d4
    beq.opt  MeleeGrabEnemy_AimedShotPoseColumnC
    move.l  #MgeAnim_ShotForward, MeleeGrabEnemy_AnimationScript(a5)
    rts
MeleeGrabEnemy_AimedShotPoseColumn8:
    btst  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    bne.opt  MeleeGrabEnemy_AimedShotPoseColumn8Left
    move.l  #MgeAnim_ShotForward, MeleeGrabEnemy_AnimationScript(a5)
    rts
MeleeGrabEnemy_AimedShotPoseColumn8Left:
    move.l  #MgeAnim_ShotMirror, MeleeGrabEnemy_AnimationScript(a5)
    rts
MeleeGrabEnemy_AimedShotPoseColumnC:
    btst  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    bne.opt  MeleeGrabEnemy_AimedShotPoseColumnCLeft
    move.l  #MgeAnim_ShotMirror, MeleeGrabEnemy_AnimationScript(a5)
    rts
MeleeGrabEnemy_AimedShotPoseColumnCLeft:
    move.l  #MgeAnim_ShotForward, MeleeGrabEnemy_AnimationScript(a5)
    rts
MeleeGrabEnemy_EnterGrabAimedShot:
    move.w  #MeleeGrabEnemy_Phase_GrabAimedShotAim, MeleeGrabEnemy_LifecyclePhase(a5)
    move.w  #RecControl_RenderMovingPackedCameraCulled, recRenderState(a5)
    move.w  #0x0, MeleeGrabEnemy_AnimationTimer(a5)
    move.w  #0x1E, MeleeGrabEnemy_AimCountdown(a5)
    move.l  #0x0, recMotionX(a5)
    move.l  #MgeFrame_GrabShotEntry, MeleeGrabEnemy_AnimationScript(a5)
    andi.b  #~(1<<MeleeGrabStatus_DefeatDeferredBit)&0xFF, MeleeGrabEnemy_StatusFlags(a5)
    ori.b  #(1<<MeleeGrabStatus_IgnoreHitRecoilBit|1<<MeleeGrabStatus_NoAggressionBit|1<<MeleeGrabStatus_NoGrabBit|1<<MeleeGrabStatus_HoldActionBit), MeleeGrabEnemy_StatusFlags(a5)
    rts
MeleeGrabEnemy_EnterLinkedEffectLaunch:
    /* Unrooted prepare: phase74/budget-8, then shared PRNG flight setup. */
    move.w  #MeleeGrabEnemy_Phase_LinkedEffectLaunch, MeleeGrabEnemy_LifecyclePhase(a5)
    subi.w  #0x8, MeleeGrabEnemy_AggressionBudget(a5)
    bra.opt  MeleeGrabEnemy_ApplyRandomKnockbackVelocity
/*
 * Flying Battleship boarding anchors enter phase $4C with aggression -=16 (WORD wrap).
 * @input A5.l live owner with valid collision map/classes for its downward probe
 * @trash D0 D1 D2 D3 D4 D7 A0
 * @preserve D5 D6 A1 A2 A3 A4 A5 A6
 * @effect Initializes Y flight from PRNG HIGH byte, pose/status/timers; map hit settles Y/motion
 * @note Retains X motion and links; no PRNG advance, allocation, sound or hardware write.
 * @note Z=0 on downward map hit, Z=1 on miss; other CCR/X path-dependent, stack balanced.
 */
MeleeGrabEnemy_EnterKnockback:
    move.w  #MeleeGrabEnemy_Phase_KnockbackFlight, MeleeGrabEnemy_LifecyclePhase(a5)
    subi.w  #0x10, MeleeGrabEnemy_AggressionBudget(a5)
/*
 * PRNG HIGH byte fills bits 8..15 of the fractional Y word; the low byte is
 * zero. Normal/high/low entries use bases -6/-4.5/-7.5, then this common tail.
 * No PRNG advance. Clear +48/+4A/mapping timer; retain X velocity and links
 * before the map tail, which may settle position/vertical motion. Scratch
 * D0-D4/D7/A0 through the probe; D5/D6/A1-A6 preserved, CCR/X path-dependent.
 */
MeleeGrabEnemy_ApplyRandomKnockbackVelocity:
    move.w  RandomState.w, d0
    andi.l  #0xFF00, d0
    addi.l  #-0x60000, d0
MeleeGrabEnemy_InitializeKnockbackFlight:
    move.l  d0, recMotionY(a5)
    move.w  #0x0, MeleeGrabEnemy_TimerOrFrameIndexOrContactColumn(a5)
    move.w  #0x0, MeleeGrabEnemy_ActionTimerOrSavedVitality(a5)
    move.w  #RecControl_RenderMovingTimedPackedCameraCulled, recRenderState(a5)
    move.l  #MgeAnim_KbFlightEntry, MeleeGrabEnemy_AnimationScript(a5)
    move.w  #0x0, MeleeGrabEnemy_AnimationTimer(a5)
    andi.b  #~(1<<MeleeGrabStatus_IgnoreHitRecoilBit|1<<MeleeGrabStatus_DefeatDeferredBit)&0xFF, MeleeGrabEnemy_StatusFlags(a5)
    ori.b  #(1<<MeleeGrabStatus_NoAggressionBit|1<<MeleeGrabStatus_NoGrabBit|1<<MeleeGrabStatus_HoldActionBit), MeleeGrabEnemy_StatusFlags(a5)
    move.w  #0xFFF0, d1
    jmp  MapCollision_ProbeDownwardSlope.l
MeleeGrabEnemy_EnterHighKnockback:
    move.w  #MeleeGrabEnemy_Phase_KnockbackFlight, MeleeGrabEnemy_LifecyclePhase(a5)
    subi.w  #0x10, MeleeGrabEnemy_AggressionBudget(a5)
    move.w  RandomState.w, d0
    andi.l  #0xFF00, d0
    addi.l  #-0x48000, d0
    bra.opt  MeleeGrabEnemy_InitializeKnockbackFlight
MeleeGrabEnemy_EnterLowKnockback:
    move.w  #MeleeGrabEnemy_Phase_KnockbackFlight, MeleeGrabEnemy_LifecyclePhase(a5)
    subi.w  #0x10, MeleeGrabEnemy_AggressionBudget(a5)
    move.w  RandomState.w, d0
    andi.l  #0xFF00, d0
    addi.l  #-0x78000, d0
    bra.opt  MeleeGrabEnemy_InitializeKnockbackFlight
MeleeGrabEnemy_EnterSlopeApproach:
    move.w  #MeleeGrabEnemy_Phase_SlopeApproachDash, MeleeGrabEnemy_LifecyclePhase(a5)
    bra.opt  MeleeGrabEnemy_ApproachEntryCommon
MeleeGrabEnemy_EnterApproachDash:
    move.w  #MeleeGrabEnemy_Phase_ApproachDash, MeleeGrabEnemy_LifecyclePhase(a5)
MeleeGrabEnemy_ApproachEntryCommon:
    move.l  #MgeAnim_ApproachEntry, MeleeGrabEnemy_AnimationScript(a5)
    move.w  #0x0, MeleeGrabEnemy_AnimationTimer(a5)
    move.l  #0x0, recMotionX(a5)
    move.w  #0x0, MeleeGrabEnemy_LinkedRecord(a5)
    move.w  #0xC, MeleeGrabEnemy_ApproachCountdown(a5)
    move.w  #0x8, MeleeGrabEnemy_IdleCrouchTimer(a5)
    andi.b  #~(1<<MeleeGrabStatus_IgnoreHitRecoilBit|1<<MeleeGrabStatus_DefeatDeferredBit)&0xFF, MeleeGrabEnemy_StatusFlags(a5)
    ori.b  #(1<<MeleeGrabStatus_NoAggressionBit|1<<MeleeGrabStatus_NoGrabBit|1<<MeleeGrabStatus_HoldActionBit), MeleeGrabEnemy_StatusFlags(a5)
    rts
MeleeGrabEnemy_EnterGroundedKnockback:
    jsr  MapCollision_SettleVerticalAtMinus16.l
    btst  #0x3, d3
    bne.opt  MeleeGrabEnemy_KnockbackGroundProbeBlocked
    move.w  #MeleeGrabEnemy_Phase_KnockbackFlight, MeleeGrabEnemy_LifecyclePhase(a5)
    move.w  #RecControl_RenderMovingTimedPackedCameraCulled, recRenderState(a5)
    move.l  #MgeAnim_GroundKb, MeleeGrabEnemy_AnimationScript(a5)
    move.w  #0x0, MeleeGrabEnemy_AnimationTimer(a5)
    move.l  #-0x48000, recMotionY(a5)
    subi.w  #0xA, MeleeGrabEnemy_AggressionBudget(a5)
    andi.b  #~(1<<MeleeGrabStatus_IgnoreHitRecoilBit|1<<MeleeGrabStatus_DefeatDeferredBit)&0xFF, MeleeGrabEnemy_StatusFlags(a5)
    ori.b  #(1<<MeleeGrabStatus_NoAggressionBit|1<<MeleeGrabStatus_NoGrabBit|1<<MeleeGrabStatus_HoldActionBit), MeleeGrabEnemy_StatusFlags(a5)
MeleeGrabEnemy_KnockbackGroundProbeBlocked:
    rts
MeleeGrabEnemy_EnterSlopeDash:
    move.w  #MeleeGrabEnemy_Phase_SlopeDashEntry, MeleeGrabEnemy_LifecyclePhase(a5)
    bra.opt  MeleeGrabEnemy_DashEntryCommon
MeleeGrabEnemy_EnterDash:
    move.w  #MeleeGrabEnemy_Phase_DashEntry, MeleeGrabEnemy_LifecyclePhase(a5)
MeleeGrabEnemy_DashEntryCommon:
    move.w  #RecControl_RenderMovingTimedPackedCameraCulled, recRenderState(a5)
    move.l  #MgeAnim_ApproachEntry, MeleeGrabEnemy_AnimationScript(a5)
    move.w  #0x0, MeleeGrabEnemy_AnimationTimer(a5)
    andi.b  #~(1<<MeleeGrabStatus_IgnoreHitRecoilBit|1<<MeleeGrabStatus_DefeatDeferredBit|1<<MeleeGrabStatus_HoldActionBit)&0xFF, MeleeGrabEnemy_StatusFlags(a5)
    ori.b  #(1<<MeleeGrabStatus_NoAggressionBit|1<<MeleeGrabStatus_NoGrabBit), MeleeGrabEnemy_StatusFlags(a5)
    move.l  #RecBounds(-12, 16, -8, 8), recPrimaryBoundsLocalTop(a5)
    move.b  #(1<<CollisionList2Bit|1<<CollisionList4Bit|1<<CollisionList6Bit), recCollisionMembership(a5)
    rts
/*
 * IdleOrKnockback tests PRNG byte1 bit0 first (set -> Knockback), then owner
 * counter &3 (zero -> Leap). Idle clears both countdowns; IdleWithMotion keeps
 * them and X/Y motion. All decisions are reads, not PRNG advances.
 */
MeleeGrabEnemy_EnterIdleOrKnockback:
    btst  #0x0, RandomState_Byte1.w
    bne.w  MeleeGrabEnemy_EnterKnockback
    move.w  MeleeGrabEnemy_ActionCounter(a5), d0
    andi.w  #0x3, d0
    beq.opt  MeleeGrabEnemy_LeapEntrySetup
MeleeGrabEnemy_EnterIdle:
    move.w  #0x0, MeleeGrabEnemy_IdleApproachCountdown(a5)
    move.w  #0x0, MeleeGrabEnemy_IdleCrouchTimer(a5)
MeleeGrabEnemy_EnterIdleWithMotion:
    move.w  #MeleeGrabEnemy_Phase_IdleStance, MeleeGrabEnemy_LifecyclePhase(a5)
    move.w  #RecControl_RenderMovingTimedPackedCameraCulled, recRenderState(a5)
    move.l  #MeleeGrabEnemy_IdleStanceMappingAnimation, MeleeGrabEnemy_AnimationScript(a5)
    move.w  #0x0, MeleeGrabEnemy_AnimationTimer(a5)
    andi.b  #~(1<<MeleeGrabStatus_IgnoreHitRecoilBit|1<<MeleeGrabStatus_DefeatDeferredBit)&0xFF, MeleeGrabEnemy_StatusFlags(a5)
    ori.b  #(1<<MeleeGrabStatus_NoAggressionBit|1<<MeleeGrabStatus_NoGrabBit|1<<MeleeGrabStatus_HoldActionBit), MeleeGrabEnemy_StatusFlags(a5)
    rts
MeleeGrabEnemy_LeapEntrySetup:
    move.w  #MeleeGrabEnemy_Phase_LeapFromIdle, MeleeGrabEnemy_LifecyclePhase(a5)
    andi.b  #~(1<<MeleeGrabStatus_IgnoreHitRecoilBit|1<<MeleeGrabStatus_DefeatDeferredBit)&0xFF, MeleeGrabEnemy_StatusFlags(a5)
    ori.b  #(1<<MeleeGrabStatus_NoAggressionBit|1<<MeleeGrabStatus_NoGrabBit|1<<MeleeGrabStatus_HoldActionBit), MeleeGrabEnemy_StatusFlags(a5)
    move.w  #0x2, MeleeGrabEnemy_ActionTimerOrSavedVitality(a5)
    move.w  #RecControl_RenderMovingTimedPackedCameraCulled, recRenderState(a5)
    move.l  #MeleeGrabEnemy_IdleLeapEntryMappingAnimation, MeleeGrabEnemy_AnimationScript(a5)
    move.w  #0x0, MeleeGrabEnemy_AnimationTimer(a5)
    move.l  #-0x38000, recMotionY(a5)
    btst  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    beq.opt  MeleeGrabEnemy_LeapEntryVelocityLeft
    move.l  #0x8000, recMotionX(a5)
    rts
MeleeGrabEnemy_LeapEntryVelocityLeft:
    move.l  #-0x8000, recMotionX(a5)
    rts
MeleeGrabEnemy_EnterIdleFromWall:
    jsr  MapCollision_SettleVerticalAtPlus16.l
    btst  #0x3, d3
    bne.opt  MeleeGrabEnemy_IdleEntryWallProbeBlocked
    move.w  #0x10, MeleeGrabEnemy_TimerOrFrameIndexOrContactColumn(a5)
    move.w  #0x10, MeleeGrabEnemy_ActionTimerOrSavedVitality(a5)
    move.w  #MeleeGrabEnemy_Phase_IdleStance, MeleeGrabEnemy_LifecyclePhase(a5)
    move.w  #RecControl_RenderMovingTimedPackedCameraCulled, recRenderState(a5)
    move.l  #MgeAnim_WallIdleRecov, MeleeGrabEnemy_AnimationScript(a5)
    move.w  #0x0, MeleeGrabEnemy_AnimationTimer(a5)
    andi.b  #~(1<<MeleeGrabStatus_IgnoreHitRecoilBit|1<<MeleeGrabStatus_DefeatDeferredBit)&0xFF, MeleeGrabEnemy_StatusFlags(a5)
    ori.b  #(1<<MeleeGrabStatus_NoAggressionBit|1<<MeleeGrabStatus_NoGrabBit|1<<MeleeGrabStatus_HoldActionBit), MeleeGrabEnemy_StatusFlags(a5)
MeleeGrabEnemy_IdleEntryWallProbeBlocked:
    rts
MeleeGrabEnemy_EnterGrabShotWait:
    move.w  #MeleeGrabEnemy_Phase_GrabShotWait, MeleeGrabEnemy_LifecyclePhase(a5)
    move.w  #RecControl_RenderMovingTimedPackedCameraCulled, recRenderState(a5)
    move.l  #MeleeGrabEnemy_GrabShotWaitMappingAnimation, MeleeGrabEnemy_AnimationScript(a5)
    move.w  #0x0, MeleeGrabEnemy_AnimationTimer(a5)
    move.l  #0x0, recMotionX(a5)
    move.w  #0x20, MeleeGrabEnemy_LinkedShotCountdown(a5)
    subi.w  #0x20, MeleeGrabEnemy_AggressionBudget(a5)
    andi.b  #~(1<<MeleeGrabStatus_IgnoreHitRecoilBit|1<<MeleeGrabStatus_DefeatDeferredBit)&0xFF, MeleeGrabEnemy_StatusFlags(a5)
    ori.b  #(1<<MeleeGrabStatus_NoAggressionBit|1<<MeleeGrabStatus_NoGrabBit|1<<MeleeGrabStatus_HoldActionBit), MeleeGrabEnemy_StatusFlags(a5)
    rts
MeleeGrabEnemy_EnterSlopeDashShot:
    move.w  #MeleeGrabEnemy_Phase_SlopeDashShotRecovery, MeleeGrabEnemy_LifecyclePhase(a5)
    bra.opt  MeleeGrabEnemy_DashShotEntryCommon
MeleeGrabEnemy_EnterDashShot:
    move.w  #MeleeGrabEnemy_Phase_DashShotRecovery, MeleeGrabEnemy_LifecyclePhase(a5)
MeleeGrabEnemy_DashShotEntryCommon:
    move.w  #RecControl_RenderMovingTimedPackedCameraCulled, recRenderState(a5)
    move.l  #MeleeGrabEnemy_DashShotEntryMappingAnimation, MeleeGrabEnemy_AnimationScript(a5)
    move.w  #0x0, MeleeGrabEnemy_AnimationTimer(a5)
    move.l  #0x0, recMotionX(a5)
    move.w  #0x20, MeleeGrabEnemy_LinkedShotCountdown(a5)
    subi.w  #0x20, MeleeGrabEnemy_AggressionBudget(a5)
    andi.b  #~(1<<MeleeGrabStatus_IgnoreHitRecoilBit|1<<MeleeGrabStatus_DefeatDeferredBit)&0xFF, MeleeGrabEnemy_StatusFlags(a5)
    ori.b  #(1<<MeleeGrabStatus_NoAggressionBit|1<<MeleeGrabStatus_NoGrabBit|1<<MeleeGrabStatus_HoldActionBit), MeleeGrabEnemy_StatusFlags(a5)
    rts
MeleeGrabEnemy_EnterBeamLunge:
    /* Owner setup precedes optional D400 flash. ONLY success installs windup
     * duration from difficulty (64/48/32/24); failure retains old +4A, allowing
     * an immediate lunge. Flash stores parent phase $50, not the current owner
     * phase on later $AC alias execution. Slot phase/motion/fractions survive. */
    move.w  #MeleeGrabEnemy_Phase_BeamLunge, MeleeGrabEnemy_LifecyclePhase(a5)
    move.w  #RecControl_RenderMovingTimedPackedCameraCulled, recRenderState(a5)
    move.l  #MgeAnim_BeamLungeEntry, MeleeGrabEnemy_AnimationScript(a5)
    move.w  #0x0, MeleeGrabEnemy_AnimationTimer(a5)
    move.l  #0x0, recMotionX(a5)
    subi.w  #0x8, MeleeGrabEnemy_AggressionBudget(a5)
    andi.b  #~(1<<MeleeGrabStatus_DefeatDeferredBit)&0xFF, MeleeGrabEnemy_StatusFlags(a5)
    ori.b  #(1<<MeleeGrabStatus_IgnoreHitRecoilBit|1<<MeleeGrabStatus_NoAggressionBit|1<<MeleeGrabStatus_NoGrabBit|1<<MeleeGrabStatus_HoldActionBit), MeleeGrabEnemy_StatusFlags(a5)
    move.l  #RecBounds(0, 16, -8, 8), recPrimaryBoundsLocalTop(a5)
    move.b  #(1<<CollisionList2Bit|1<<CollisionList4Bit|1<<CollisionList6Bit), recCollisionMembership(a5)
    jsr  FindFreeRecord_D400.l
    bne.opt  MeleeGrabEnemy_BeamEffectSpawnComplete
    move.w  #ObjectSelector_ParentVisibilityFlashEffect, recType(a0)
    move.w  #RecControl_RenderEnabled|RecControl_CameraLinked, recRenderState(a0)
    move.w  #0x6A4|VDP_TilePriority|VDP_TilePalette3, recTileAttributes(a0)
    move.w  #0x500, recMappingFrame(a0)
    move.w  #SingleSprite_Center16x16, recSingleSpriteXOffset(a0)
    move.w  #MgeBeam_FlashMask, ParentVisibilityFlashEffect_FlashMask(a0)
    move.w  #MeleeGrabEnemy_Phase_BeamLunge, ParentVisibilityFlashEffect_ParentLifecyclePhase(a0)
    move.w  a5, ParentVisibilityFlashEffect_ParentRecord(a0)
    .if GH_OPTIMIZE
    lea.l  MeleeGrabEnemy_BeamLifetimeTable(pc), a1
    .else
    movea.l  #MeleeGrabEnemy_BeamLifetimeTable, a1
    .endif
    move.w  DifficultySetting.w, d0
    move.w  (a1, d0.w), d0
    move.w  d0, ParentVisibilityFlashEffect_Lifetime(a0)
    move.w  d0, MeleeGrabEnemy_LungeWindupCountdown(a5)
    move.w  recScreenX(a5), recScreenX(a0)
    move.w  recScreenY(a5), recScreenY(a0)
    subi.w  #0x10, recScreenY(a0)
    btst  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    bne.opt  MeleeGrabEnemy_BeamEffectSpawn_LeftOffset
    addi.w  #0xC, recScreenX(a0)
    rts
MeleeGrabEnemy_BeamEffectSpawn_LeftOffset:
    subi.w  #0xC, recScreenX(a0)
MeleeGrabEnemy_BeamEffectSpawnComplete:
    rts

/*
 * Difficulty-offset flash lifetime / successful lunge windup duration.
 * Parent and child consume it in separate calls; no synchronized-expiry promise.
 */

MeleeGrabEnemy_BeamLifetimeTable:
    .2byte  0x0040,0x0030,0x0020,0x0018

MeleeGrabEnemy_EnterLobShot:
    move.w  #MeleeGrabEnemy_Phase_LobShot, MeleeGrabEnemy_LifecyclePhase(a5)
    move.w  #RecControl_RenderMovingTimedPackedCameraCulled, recRenderState(a5)
    move.l  #MeleeGrabEnemy_LobShotEntryMappingAnimation, MeleeGrabEnemy_AnimationScript(a5)
    move.w  #0x0, MeleeGrabEnemy_AnimationTimer(a5)
    move.l  #0x0, recMotionX(a5)
    move.w  #0x40, MeleeGrabEnemy_LobCountdown(a5)
    subi.w  #0x8, MeleeGrabEnemy_AggressionBudget(a5)
    andi.b  #~(1<<MeleeGrabStatus_IgnoreHitRecoilBit|1<<MeleeGrabStatus_DefeatDeferredBit)&0xFF, MeleeGrabEnemy_StatusFlags(a5)
    ori.b  #(1<<MeleeGrabStatus_NoAggressionBit|1<<MeleeGrabStatus_NoGrabBit|1<<MeleeGrabStatus_HoldActionBit), MeleeGrabEnemy_StatusFlags(a5)
    rts
MeleeGrabEnemy_EnterRollingCharge:
    move.w  #MeleeGrabEnemy_Phase_RollingChargeNegativeX, MeleeGrabEnemy_LifecyclePhase(a5)
    tst.w  recMotionX(a5)
    bmi.opt  MeleeGrabEnemy_ChargeEntryCommon
    addq.w  #0x4, MeleeGrabEnemy_LifecyclePhase(a5)
MeleeGrabEnemy_ChargeEntryCommon:
    move.w  #RecControl_RenderMovingPackedCameraCulled, recRenderState(a5)
    clr.w  MeleeGrabEnemy_AnimationTimer(a5)
    move.w  #0x0, MeleeGrabEnemy_RollFrameOffset(a5)
    move.l  recMotionX(a5), MeleeGrabEnemy_RollDistanceAccumulator(a5)
    move.l  #MgeFrame_RollCharge, MeleeGrabEnemy_AnimationScript(a5)
    andi.b  #~MeleeGrabStatus_ProfileMask&0xFF, MeleeGrabEnemy_StatusFlags(a5)
    ori.b  #(1<<MeleeGrabStatus_NoAggressionBit|1<<MeleeGrabStatus_NoGrabBit|1<<MeleeGrabStatus_HoldActionBit), MeleeGrabEnemy_StatusFlags(a5)
    rts
MeleeGrabEnemy_EnterSwing:
    move.w  #MeleeGrabEnemy_Phase_SwingEntry, MeleeGrabEnemy_LifecyclePhase(a5)
    subi.w  #0x80, MeleeGrabEnemy_AggressionBudget(a5)
    andi.b  #~(1<<MeleeGrabStatus_IgnoreHitRecoilBit|1<<MeleeGrabStatus_DefeatDeferredBit)&0xFF, MeleeGrabEnemy_StatusFlags(a5)
    ori.b  #(1<<MeleeGrabStatus_NoAggressionBit|1<<MeleeGrabStatus_NoGrabBit|1<<MeleeGrabStatus_HoldActionBit), MeleeGrabEnemy_StatusFlags(a5)
    move.l  #RecBounds(-8, 8, -24, 24), recSecondaryBoundsLocalTop(a5)
    move.l  #RecBounds(-12, 16, -8, 8), recPrimaryBoundsLocalTop(a5)
    move.b  #(1<<CollisionList2Bit|1<<CollisionList4Bit|1<<CollisionList6Bit|1<<CollisionList7Bit), recCollisionMembership(a5)
    rts
MeleeGrabEnemy_EnterGrab:
    move.w  #MeleeGrabEnemy_Phase_GrabTargetEntry, MeleeGrabEnemy_LifecyclePhase(a5)
    andi.b  #~(1<<MeleeGrabStatus_IgnoreHitRecoilBit|1<<MeleeGrabStatus_DefeatDeferredBit)&0xFF, MeleeGrabEnemy_StatusFlags(a5)
    ori.b  #(1<<MeleeGrabStatus_NoAggressionBit|1<<MeleeGrabStatus_NoGrabBit|1<<MeleeGrabStatus_HoldActionBit), MeleeGrabEnemy_StatusFlags(a5)
    move.l  #RecBounds(-8, 8, -24, 24), recSecondaryBoundsLocalTop(a5)
    move.l  #RecBounds(-12, 16, -8, 8), recPrimaryBoundsLocalTop(a5)
    move.b  #(1<<CollisionList2Bit|1<<CollisionList4Bit|1<<CollisionList6Bit|1<<CollisionList7Bit), recCollisionMembership(a5)
    rts
MeleeGrabEnemy_EnterAggressionRecovery:
    move.w  #MeleeGrabEnemy_Phase_AggressionRecovery, MeleeGrabEnemy_LifecyclePhase(a5)
    move.w  #RecControl_RenderMovingPackedCameraCulled, recRenderState(a5)
    move.w  #0x0, MeleeGrabEnemy_AnimationTimer(a5)
    move.l  #MgeFrame_AggrRecovEntry, MeleeGrabEnemy_AnimationScript(a5)
    move.w  #0x7, Mge_AggrRecovCountdown(a5)
    move.l  #0x0, recMotionX(a5)
    andi.b  #~(1<<MeleeGrabStatus_DefeatDeferredBit)&0xFF, MeleeGrabEnemy_StatusFlags(a5)
    ori.b  #(1<<MeleeGrabStatus_IgnoreHitRecoilBit|1<<MeleeGrabStatus_NoAggressionBit|1<<MeleeGrabStatus_NoGrabBit|1<<MeleeGrabStatus_HoldActionBit), MeleeGrabEnemy_StatusFlags(a5)
    rts
MeleeGrabEnemy_EnterAirborneRecoveryWithDamage:
    move.w  MeleeGrabEnemy_CarrySavedVitality(a5), d0
    sub.w  recDamage(a0), d0
    move.w  d0, recVitality(a5)
MeleeGrabEnemy_EnterAirborneRecovery:
    move.w  #MeleeGrabEnemy_Phase_AirborneDamageRecovery, MeleeGrabEnemy_LifecyclePhase(a5)
    move.w  #RecControl_RenderMovingTimedPackedCameraCulled, recRenderState(a5)
    move.l  #MgeAnim_AirRecov, MeleeGrabEnemy_AnimationScript(a5)
    move.w  #0x0, MeleeGrabEnemy_AnimationTimer(a5)
    move.l  #-0x38000, recMotionY(a5)
    move.b  RandomState_Byte1.w, d0
    andi.w  #0x1F, d0
    addq.w  #0x8, d0
    add.w  d0, MeleeGrabEnemy_AggressionBudget(a5)
    andi.b  #~(1<<MeleeGrabStatus_DefeatDeferredBit)&0xFF, MeleeGrabEnemy_StatusFlags(a5)
    ori.b  #(1<<MeleeGrabStatus_IgnoreHitRecoilBit|1<<MeleeGrabStatus_NoAggressionBit|1<<MeleeGrabStatus_NoGrabBit|1<<MeleeGrabStatus_HoldActionBit), MeleeGrabEnemy_StatusFlags(a5)
    move.l  #RecBounds(-12, 16, -8, 8), recPrimaryBoundsLocalTop(a5)
    move.b  #(1<<CollisionList2Bit|1<<CollisionList4Bit|1<<CollisionList6Bit), recCollisionMembership(a5)
    move.w  #0x40, MeleeGrabEnemy_TimerOrFrameIndexOrContactColumn(a5)
    move.w  #0x0, MeleeGrabEnemy_ActionTimerOrSavedVitality(a5)
    move.w  recTileAttributes(a5), d0
    andi.w  #VDP_TileHFlip, d0
    beq.opt  MeleeGrabEnemy_AirborneRecoverySetLeftVelocity
    move.l  #0xC000, recMotionX(a5)
    rts
MeleeGrabEnemy_AirborneRecoverySetLeftVelocity:
    move.l  #-0xC000, recMotionX(a5)
    rts
/*
 * Enter collision-partner reaction $108, consuming +40 without assigning +42.
 * Save vitality at +4A for restore or damage subtraction; it is not a timer.
 */
MeleeGrabEnemy_EnterCarryTarget:
    jsr  TargetingLaunchSupport_ConsumePendingTarget.l
    move.w  #MeleeGrabEnemy_Phase_CarryTarget, MeleeGrabEnemy_LifecyclePhase(a5)
    move.w  #RecControl_RenderMovingPackedCameraCulled, recRenderState(a5)
    move.l  #MeleeGrabEnemy_CarryTargetEntryMappingFrame, MeleeGrabEnemy_AnimationScript(a5)
    move.w  #0x0, MeleeGrabEnemy_AnimationTimer(a5)
    move.w  #0x10, MeleeGrabEnemy_CarryContactCountdown(a5)
    move.l  #0x0, recMotionX(a5)
    move.w  recVitality(a5), MeleeGrabEnemy_CarrySavedVitality(a5)
    ori.b  #MeleeGrabStatus_ProfileMask, MeleeGrabEnemy_StatusFlags(a5)
    move.l  #RecBounds(-12, 16, -8, 8), recPrimaryBoundsLocalTop(a5)
    move.b  #(1<<CollisionList2Bit|1<<CollisionList4Bit|1<<CollisionList6Bit), recCollisionMembership(a5)
    rts
/*
 * Unrooted prepare: scene bit1 resets other Soldier cadence; install $C4 with
 * zero vitality/membership, Y=-2 and facing-dependent X=+/-0.5. Retain links;
 * +4A=32 is a preserved write, not the $CC retirement countdown at +48.
 */
MeleeGrabEnemy_EnterDeathSequence:
    bset  #MeleeGrabEnemy_Scene_CadenceResetBit, MeleeGrabEnemy_SceneFlags.w
    move.b  #CollisionMembership_None, recCollisionMembership(a5)
    move.w  #0x0, MeleeGrabEnemy_AnimationTimer(a5)
    move.w  #0x0, recVitality(a5)
    move.w  #MeleeGrabEnemy_Phase_DeathFall, MeleeGrabEnemy_LifecyclePhase(a5)
    move.w  #RecControl_RenderMovingPacked|RecControl_CameraLinked, recRenderState(a5)
    move.l  #MeleeGrabEnemy_DeathEntryMappingFrame, MeleeGrabEnemy_AnimationScript(a5)
    move.w  #0x20, MeleeGrabEnemy_ActionTimerOrSavedVitality(a5)
    ori.b  #MeleeGrabStatus_ProfileMask, MeleeGrabEnemy_StatusFlags(a5)
    move.l  #-0x20000, recMotionY(a5)
    btst  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    beq.opt  MeleeGrabEnemy_DeathSetLeftVelocity
    move.l  #0x8000, recMotionX(a5)
    rts
MeleeGrabEnemy_DeathSetLeftVelocity:
    move.l  #-0x8000, recMotionX(a5)
    rts
MeleeGrabEnemy_EnterThrowRecovery:
    /* Unrooted prepare: phase80, membership0, word-timed packed mapping.
     * +48=16 is installed but no $80/$84/$88/$8C handler reads that word. */
    move.w  #MeleeGrabEnemy_Phase_ThrowRecovery, MeleeGrabEnemy_LifecyclePhase(a5)
    move.w  #0x0, MeleeGrabEnemy_AnimationTimer(a5)
    move.l  #MeleeGrabEnemy_ThrowRecoveryMappingAnimation, MeleeGrabEnemy_AnimationScript(a5)
    move.w  #RecControl_RenderMovingTimedPackedCameraCulled, recRenderState(a5)
    move.b  #CollisionMembership_None, recCollisionMembership(a5)
    move.w  #0x10, MeleeGrabEnemy_TimerOrFrameIndexOrContactColumn(a5)
    andi.b  #~(1<<MeleeGrabStatus_IgnoreHitRecoilBit|1<<MeleeGrabStatus_DefeatDeferredBit)&0xFF, MeleeGrabEnemy_StatusFlags(a5)
    ori.b  #(1<<MeleeGrabStatus_NoAggressionBit|1<<MeleeGrabStatus_NoGrabBit|1<<MeleeGrabStatus_HoldActionBit), MeleeGrabEnemy_StatusFlags(a5)
    rts
MeleeGrabEnemy_EnterKnockbackRecovery:
    move.w  #Mge_Phase_KbRecovSelect, MeleeGrabEnemy_LifecyclePhase(a5)
    btst  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    bne.opt  MeleeGrabEnemy_KnockbackRecoverySetLeftVelocity
    move.l  #0x10000, recMotionX(a5)
    rts
MeleeGrabEnemy_KnockbackRecoverySetLeftVelocity:
    move.l  #-0x10000, recMotionX(a5)
    rts
/*
 * Add RunningRankSpeed and bias with word wrap; compare UNSIGNED against PRNG byte 1. C=0 iff
 * threshold >= sample, Z iff equal; N/V from CMP, X from the final ADD.
 * @input A5.l record with +54 reaction bias; also used by Mine/cached variants
 * @input D6.w threshold, any WORD value
 * @output D6.w wrapped threshold + RunningRankSpeed + bias; high WORD retained
 * @output D7.l zero-extended RandomState_Byte1 sample
 * @preserve D0 D1 D2 D3 D4 D5 A0 A1 A2 A3 A4 A5 A6
 * @effect Reads RAM only; no PRNG advance, queue or hardware effect; stack balanced.
 */
MeleeGrabEnemy_RollReactionChance:
    add.w  RunningRankSpeed.w, d6
    add.w  MeleeGrabEnemy_RangeBias(a5), d6
    moveq  #0, d7
    move.b  RandomState_Byte1.w, d7
    cmp.w  d7, d6
    rts
/*
 * Coarse/fine table tails use this RTS as their relative base. D0.w is absolute
 * X distance, D1.w signed X delta, D5.w signed Y delta from DeltaToNearerPlayer.
 * Chance reads the SAME PRNG byte on successive rolls, not independent samples.
 * These roots choose entries; their names do not imply the same Y/side gates.
 */
MeleeGrabEnemy_NoReaction:
    rts
MeleeGrabEnemy_ReactCloseRange:
    move.w  #0x6F, d6
    bsr.opt  MeleeGrabEnemy_RollReactionChance
    bcs.opt  MeleeGrabEnemy_ReactCloseRangeCheckVerticalBand
    cmpi.w  #0xC, d0
    bpl.opt  MeleeGrabEnemy_ReactCloseRangeIgnoreFarTarget
    bra.w  MeleeGrabEnemy_EnterSwing
MeleeGrabEnemy_ReactCloseRangeCheckVerticalBand:
    cmpi.w  #0xFFE8, d5
    bmi.opt  MeleeGrabEnemy_ReactCloseRangeTryKnockback
    cmpi.w  #0x18, d5
    bpl.w  MeleeGrabEnemy_EnterIdleFromWall
    move.w  #0x98, d6
    bsr.opt  MeleeGrabEnemy_RollReactionChance
    bcc.w  MeleeGrabEnemy_EnterGrabShotWait
MeleeGrabEnemy_ReactCloseRangeTryKnockback:
    move.w  #0xA0, d6
    bsr.opt  MeleeGrabEnemy_RollReactionChance
    bcc.w  MeleeGrabEnemy_EnterKnockback
MeleeGrabEnemy_ReactCloseRangeIgnoreFarTarget:
    rts
MeleeGrabEnemy_ReactSwing:
    /* No maintained table/caller root found; retain the direct Swing entry. */
    bra.w  MeleeGrabEnemy_EnterSwing
MeleeGrabEnemy_ReactSwingOrKnockback:
    /* The -24..23 band enters GrabShotWait, not Swing. */
    cmpi.w  #0xFFE8, d5
    bmi.opt  MeleeGrabEnemy_ReactSwingTryKnockbackAboveTarget
    cmpi.w  #0x18, d5
    bpl.w  MeleeGrabEnemy_EnterIdleFromWall
    bra.w  MeleeGrabEnemy_EnterGrabShotWait
MeleeGrabEnemy_ReactSwingTryKnockbackAboveTarget:
    move.w  #0xA0, d6
    bsr.opt  MeleeGrabEnemy_RollReactionChance
    bcc.w  MeleeGrabEnemy_EnterKnockback
    rts
MeleeGrabEnemy_ReactGrabOrKnockback:
    /* Above -24 enters Knockback unconditionally; only the band rolls Grab. */
    cmpi.w  #0xFFE8, d5
    bmi.w  MeleeGrabEnemy_EnterKnockback
    cmpi.w  #0x18, d5
    bpl.w  MeleeGrabEnemy_EnterIdleFromWall
    move.w  #0x74, d6
    bsr.w  MeleeGrabEnemy_RollReactionChance
    bcc.w  MeleeGrabEnemy_EnterGrab
    rts
MeleeGrabEnemy_ReactFaceTarget:
    move.w  d5, d5
    bmi.opt  MeleeGrabEnemy_ReactFaceTargetCheckSide
    cmpi.w  #0x18, d5
    bpl.w  MeleeGrabEnemy_EnterIdleFromWall
MeleeGrabEnemy_ReactFaceTargetCheckSide:
    move.w  d1, d1
    bpl.opt  MeleeGrabEnemy_ReactFaceTargetCheckRightSide
    btst  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    beq.w  MeleeGrabEnemy_EnterWalkTowardTarget
    rts
MeleeGrabEnemy_ReactFaceTargetCheckRightSide:
    btst  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    bne.w  MeleeGrabEnemy_EnterWalkTowardTarget
    rts
MeleeGrabEnemy_ReactReverseFace:
    btst  #0xF, d1
    bne.opt  MeleeGrabEnemy_ReactReverseFaceCheckLeftSide
    btst  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    beq.w  MeleeGrabEnemy_EnterWalkAwayFromTarget
    rts
MeleeGrabEnemy_ReactReverseFaceCheckLeftSide:
    btst  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    bne.w  MeleeGrabEnemy_EnterWalkAwayFromTarget
    rts
MeleeGrabEnemy_ReactBeamLungeOrKnockback:
    move.w  #0x8, d6
    bsr.w  MeleeGrabEnemy_RollReactionChance
    bcc.w  MeleeGrabEnemy_EnterBeamLunge
    move.w  #0x80, d6
    bsr.w  MeleeGrabEnemy_RollReactionChance
    bcc.w  MeleeGrabEnemy_EnterKnockback
    rts
MeleeGrabEnemy_ReactCharge:
    move.w  #0x8, d6
    bsr.w  MeleeGrabEnemy_RollReactionChance
    bcc.w  MeleeGrabEnemy_EnterChargeSelection
    rts
MeleeGrabEnemy_ReactAimedShot:
    move.w  #0x8, d6
    bsr.w  MeleeGrabEnemy_RollReactionChance
    bcc.w  MeleeGrabEnemy_EnterAimedShot
    rts
MeleeGrabEnemy_ReactRollingCharge:
    move.w  #0x8, d6
    bsr.w  MeleeGrabEnemy_RollReactionChance
    bcc.w  MeleeGrabEnemy_EnterRollingCharge
    rts
MeleeGrabEnemy_ReactVerticalKnockback:
    cmpi.w  #0xFFE8, d5
    bmi.opt  MeleeGrabEnemy_ReactVerticalKnockbackTryAboveTarget
    cmpi.w  #0x18, d5
    bpl.w  MeleeGrabEnemy_EnterIdleFromWall
    rts
MeleeGrabEnemy_ReactVerticalKnockbackTryAboveTarget:
    move.w  #0xA0, d6
    bsr.w  MeleeGrabEnemy_RollReactionChance
    bcc.w  MeleeGrabEnemy_EnterKnockback
    rts
MeleeGrabEnemy_ReactAlternateKnockback:
    cmpi.w  #0xFFE8, d5
    bmi.opt  MeleeGrabEnemy_ReactAlternateKnockbackTryAboveTarget
    cmpi.w  #0x18, d5
    bpl.w  MeleeGrabEnemy_EnterIdleFromWall
    rts
MeleeGrabEnemy_ReactAlternateKnockbackTryAboveTarget:
    move.w  #0xA0, d6
    bsr.w  MeleeGrabEnemy_RollReactionChance
    bcc.w  MeleeGrabEnemy_EnterHighKnockback
    rts
MeleeGrabEnemy_ReactLobShot:
    cmpi.w  #Difficulty_Hard, DifficultySetting.w
    bpl.opt  MeleeGrabEnemy_ReactLobShotAfterDifficultyCheck
    cmpi.w  #0x70, recScreenY(a5)
    bmi.opt  MeleeGrabEnemy_ReactLobShotSkipAboveHeight
MeleeGrabEnemy_ReactLobShotAfterDifficultyCheck:
    move.w  #0x8, d6
    bsr.w  MeleeGrabEnemy_RollReactionChance
    bcc.w  MeleeGrabEnemy_EnterLobShot
MeleeGrabEnemy_ReactLobShotSkipAboveHeight:
    rts
MeleeGrabEnemy_ReactDashShot:
    move.w  #0x98, d6
    bsr.w  MeleeGrabEnemy_RollReactionChance
    bcc.w  MeleeGrabEnemy_EnterDashShot
    rts
MeleeGrabEnemy_ReactGrabAim:
    move.w  #0x8, d6
    bsr.w  MeleeGrabEnemy_RollReactionChance
    bcc.w  MeleeGrabEnemy_EnterGrabAimedShot
    rts
/*
 * Shared tail: vertical-map contact -> walk, miss -> Idle. No player query.
 */
MeleeGrabEnemy_ResumeFromMap:
    jsr  MapCollision_SettleVerticalAtPlus16.l
    bne.w  MeleeGrabEnemy_EnterWalkTowardTarget
    bra.w  MeleeGrabEnemy_EnterIdle
/*
 * Counter &15 gate (not a SceneFrameCounter gate). Nonnegative Y delta >=32
 * selects idle; EVERY negative delta passes. X column = (distance & $7FE0)/16,
 * rejected at masked distance >=256. Add row, mask $3E, sign-extend relative
 * word and tail-dispatch. No-target sentinel $FFFF fails the distance gate.
 * @input A5.l initialized Soldier, readable map/links and writable reaction state
 * @trash D0-D3 D5-D7 A0 A1
 * @preserve D4 A2-A6
 * @effect target query; selected reaction updates owner/linked state and may queue sound
 * @note any row WORD folds into four rows; final CCR/X belongs to the reaction tail.
 *       No direct hardware write; valid reaction tails return with balanced stack.
 */
MeleeGrabEnemy_DispatchCoarseReaction:
    move.w  MeleeGrabEnemy_ActionCounter(a5), d0
    andi.w  #0xF, d0
    .if GH_OPTIMIZE
    bne.s  MeleeGrabEnemy_DispatchCoarseReaction_Return
    .else
    bne.w  MeleeGrabEnemy_NoReaction
    .endif
    jsr  DeltaToNearerPlayer.l
    tst.w  d5
    bmi.opt  MeleeGrabEnemy_DispatchCoarseReaction_TargetWithinVerticalBand
    cmpi.w  #0x20, d5
    bpl.w  MeleeGrabEnemy_EnterIdle
MeleeGrabEnemy_DispatchCoarseReaction_TargetWithinVerticalBand:
    move.w  d0, d3
    andi.w  #0x7FE0, d3
    cmpi.w  #0x100, d3
    .if GH_OPTIMIZE
    bpl.s  MeleeGrabEnemy_DispatchCoarseReaction_Return
    .else
    bpl.w  MeleeGrabEnemy_NoReaction
    .endif
    asr.w  #0x4, d3
    add.w  MeleeGrabEnemy_VariantOrReactionRow(a5), d3
    andi.w  #0x3E, d3
    .if GH_OPTIMIZE
    lea.l  MeleeGrabEnemy_NoReaction(pc), a1
    adda.w  MeleeGrabEnemy_CoarseReactionTable(pc, d3.w), a1
    .else
    movea.l  #MeleeGrabEnemy_CoarseReactionTable, a1
    movea.w  (a1, d3.w), a1
    adda.l  #MeleeGrabEnemy_NoReaction, a1
    .endif
    jmp  (a1)
    .if GH_OPTIMIZE
MeleeGrabEnemy_DispatchCoarseReaction_Return:
    rts
    .endif

/*
 * The coarse reaction table: 4 rows of 8 signed word offsets from $02D02A.  The row comes from
 * placement word $06 and the column from the target distance in $20-pixel steps, the same shape as
 * the fine table below - but the dispatcher masks the index with $3E, so only rows $00-$30 exist and
 * every higher variant row folds back into one of those four.
 */

MeleeGrabEnemy_CoarseReactionTable:
/* row $00 */
    MeleeReactionSigned MeleeGrabEnemy_ReactDashShot, MeleeGrabEnemy_NoReaction
    MeleeReactionSigned MeleeGrabEnemy_ReactGrabAim, MeleeGrabEnemy_NoReaction
    MeleeReactionSigned MeleeGrabEnemy_ReactGrabAim, MeleeGrabEnemy_NoReaction
    MeleeReactionSigned MeleeGrabEnemy_ReactGrabAim, MeleeGrabEnemy_NoReaction
    MeleeReactionSigned MeleeGrabEnemy_ReactGrabAim, MeleeGrabEnemy_NoReaction
    MeleeReactionSigned MeleeGrabEnemy_ReactGrabAim, MeleeGrabEnemy_NoReaction
    MeleeReactionSigned MeleeGrabEnemy_ReactGrabAim, MeleeGrabEnemy_NoReaction
    MeleeReactionSigned MeleeGrabEnemy_ReactGrabAim, MeleeGrabEnemy_NoReaction

/* row $10 */
    MeleeReactionSigned MeleeGrabEnemy_ReactDashShot, MeleeGrabEnemy_NoReaction
    MeleeReactionSigned MeleeGrabEnemy_NoReaction, MeleeGrabEnemy_NoReaction
    MeleeReactionSigned MeleeGrabEnemy_NoReaction, MeleeGrabEnemy_NoReaction
    MeleeReactionSigned MeleeGrabEnemy_ReactGrabAim, MeleeGrabEnemy_NoReaction
    MeleeReactionSigned MeleeGrabEnemy_NoReaction, MeleeGrabEnemy_NoReaction
    MeleeReactionSigned MeleeGrabEnemy_NoReaction, MeleeGrabEnemy_NoReaction
    MeleeReactionSigned MeleeGrabEnemy_ReactGrabAim, MeleeGrabEnemy_NoReaction
    MeleeReactionSigned MeleeGrabEnemy_NoReaction, MeleeGrabEnemy_NoReaction

/* row $20 */
    MeleeReactionSigned MeleeGrabEnemy_ReactGrabAim, MeleeGrabEnemy_NoReaction
    MeleeReactionSigned MeleeGrabEnemy_ReactGrabAim, MeleeGrabEnemy_NoReaction
    MeleeReactionSigned MeleeGrabEnemy_NoReaction, MeleeGrabEnemy_NoReaction
    MeleeReactionSigned MeleeGrabEnemy_ReactGrabAim, MeleeGrabEnemy_NoReaction
    MeleeReactionSigned MeleeGrabEnemy_ReactGrabAim, MeleeGrabEnemy_NoReaction
    MeleeReactionSigned MeleeGrabEnemy_NoReaction, MeleeGrabEnemy_NoReaction
    MeleeReactionSigned MeleeGrabEnemy_ReactGrabAim, MeleeGrabEnemy_NoReaction
    MeleeReactionSigned MeleeGrabEnemy_ReactGrabAim, MeleeGrabEnemy_NoReaction

/* row $30 */
    MeleeReactionSigned MeleeGrabEnemy_ReactDashShot, MeleeGrabEnemy_NoReaction
    MeleeReactionSigned MeleeGrabEnemy_ReactGrabAim, MeleeGrabEnemy_NoReaction
    MeleeReactionSigned MeleeGrabEnemy_ReactGrabAim, MeleeGrabEnemy_NoReaction
    MeleeReactionSigned MeleeGrabEnemy_ReactGrabAim, MeleeGrabEnemy_NoReaction
    MeleeReactionSigned MeleeGrabEnemy_NoReaction, MeleeGrabEnemy_NoReaction
    MeleeReactionSigned MeleeGrabEnemy_NoReaction, MeleeGrabEnemy_NoReaction
    MeleeReactionSigned MeleeGrabEnemy_NoReaction, MeleeGrabEnemy_NoReaction
    MeleeReactionSigned MeleeGrabEnemy_NoReaction, MeleeGrabEnemy_NoReaction

/*
 * One trailing zero word past the 32 entries the dispatcher's ANDI.W #$3E can reach.  It is
 * unreachable through that mask, so it stays a plain word rather than a 33rd named entry.
 */

MeleeGrabEnemy_CoarseReactionTablePadding:
    .if (. - MeleeGrabEnemy_CoarseReactionTable) != 4*MeleeReaction_RowBytes
    .error "coarse reactions require four eight-column rows"
    .endif
    .2byte  0x0000

/*
 * Counter &7 gate. Same masked X columns as coarse dispatch, no Y prefilter.
 * Add initialized row and clear bit 0; table bounds remain unchecked. The
 * relative word is ZERO-extended before adding the reaction base, unlike the
 * coarse entry. All authored offsets are nonnegative; do not generalize signed
 * offsets to this ABI. Reaction tails define the final scratch/CCR results.
 * @input A5.l initialized Soldier; reaction row $00..$C0 step $10, valid map/links
 * @trash D0-D7 A0 A1
 * @preserve A2-A6
 * @effect target query and selected reaction's owner/linked fields and sound requests
 * @note not inputs: D4 - successful wall settlement supplies the response before use.
 * @note $FFFE is alignment, not a range check; invalid rows remain unchecked.
 *       Final CCR/X belongs to the reaction tail; no ports, stack balanced in domain.
 */
MeleeGrabEnemy_DispatchReaction:
    move.w  MeleeGrabEnemy_ActionCounter(a5), d0
    andi.w  #0x7, d0
    .if GH_OPTIMIZE
    bne.s  MeleeGrabEnemy_DispatchReaction_Return
    .else
    bne.w  MeleeGrabEnemy_NoReaction
    .endif
    jsr  DeltaToNearerPlayer.l
    move.w  d0, d3
    andi.w  #0x7FE0, d3
    cmpi.w  #0x100, d3
    .if GH_OPTIMIZE
    bpl.s  MeleeGrabEnemy_DispatchReaction_Return
    .else
    bpl.w  MeleeGrabEnemy_NoReaction
    .endif
    asr.w  #0x4, d3
    add.w  MeleeGrabEnemy_VariantOrReactionRow(a5), d3
    andi.w  #0xFFFE, d3
    .if GH_OPTIMIZE
    lea.l  MeleeGrabEnemy_NoReaction(pc), a1
    adda.w  MeleeGrabEnemy_FineReactionTable(pc, d3.w), a1
    .else
    movea.l  #MeleeGrabEnemy_FineReactionTable, a1
    move.w  (a1, d3.w), d3
    andi.l  #0xFFFF, d3
    addi.l  #MeleeGrabEnemy_NoReaction, d3
    movea.l  d3, a1
    .endif
    jmp  (a1)
    .if GH_OPTIMIZE
MeleeGrabEnemy_DispatchReaction_Return:
    rts
    .endif

/*
 * The fine reaction table: 13 rows of 8 unsigned word offsets from $02D02A, one row per distinct row
 * value in the variant records.  The column is the target distance in $20-pixel steps, so a row is
 * the whole personality of a variant - which distances it closes on, which it shoots from, and which
 * it ignores by pointing at the bare RTS.
 */

MeleeGrabEnemy_FineReactionTable:
/* row $00 */
    MeleeReactionUnsigned MeleeGrabEnemy_ReactGrabOrKnockback, MeleeGrabEnemy_NoReaction
    MeleeReactionUnsigned MeleeGrabEnemy_ReactFaceTarget, MeleeGrabEnemy_NoReaction
    MeleeReactionUnsigned MeleeGrabEnemy_NoReaction, MeleeGrabEnemy_NoReaction
    MeleeReactionUnsigned MeleeGrabEnemy_NoReaction, MeleeGrabEnemy_NoReaction
    MeleeReactionUnsigned MeleeGrabEnemy_ReactFaceTarget, MeleeGrabEnemy_NoReaction
    MeleeReactionUnsigned MeleeGrabEnemy_NoReaction, MeleeGrabEnemy_NoReaction
    MeleeReactionUnsigned MeleeGrabEnemy_NoReaction, MeleeGrabEnemy_NoReaction
    MeleeReactionUnsigned MeleeGrabEnemy_NoReaction, MeleeGrabEnemy_NoReaction

/* row $10 */
    MeleeReactionUnsigned MeleeGrabEnemy_ReactSwingOrKnockback, MeleeGrabEnemy_NoReaction
    MeleeReactionUnsigned MeleeGrabEnemy_ReactFaceTarget, MeleeGrabEnemy_NoReaction
    MeleeReactionUnsigned MeleeGrabEnemy_ReactAlternateKnockback, MeleeGrabEnemy_NoReaction
    MeleeReactionUnsigned MeleeGrabEnemy_NoReaction, MeleeGrabEnemy_NoReaction
    MeleeReactionUnsigned MeleeGrabEnemy_NoReaction, MeleeGrabEnemy_NoReaction
    MeleeReactionUnsigned MeleeGrabEnemy_NoReaction, MeleeGrabEnemy_NoReaction
    MeleeReactionUnsigned MeleeGrabEnemy_ReactCharge, MeleeGrabEnemy_NoReaction
    MeleeReactionUnsigned MeleeGrabEnemy_ReactAimedShot, MeleeGrabEnemy_NoReaction

/* row $20 */
    MeleeReactionUnsigned MeleeGrabEnemy_ReactAimedShot, MeleeGrabEnemy_NoReaction
    MeleeReactionUnsigned MeleeGrabEnemy_ReactAimedShot, MeleeGrabEnemy_NoReaction
    MeleeReactionUnsigned MeleeGrabEnemy_ReactAlternateKnockback, MeleeGrabEnemy_NoReaction
    MeleeReactionUnsigned MeleeGrabEnemy_ReactAimedShot, MeleeGrabEnemy_NoReaction
    MeleeReactionUnsigned MeleeGrabEnemy_ReactVerticalKnockback, MeleeGrabEnemy_NoReaction
    MeleeReactionUnsigned MeleeGrabEnemy_ReactAimedShot, MeleeGrabEnemy_NoReaction
    MeleeReactionUnsigned MeleeGrabEnemy_ReactAimedShot, MeleeGrabEnemy_NoReaction
    MeleeReactionUnsigned MeleeGrabEnemy_NoReaction, MeleeGrabEnemy_NoReaction

/* row $30 */
    MeleeReactionUnsigned MeleeGrabEnemy_ReactCloseRange, MeleeGrabEnemy_NoReaction
    MeleeReactionUnsigned MeleeGrabEnemy_ReactAlternateKnockback, MeleeGrabEnemy_NoReaction
    MeleeReactionUnsigned MeleeGrabEnemy_ReactFaceTarget, MeleeGrabEnemy_NoReaction
    MeleeReactionUnsigned MeleeGrabEnemy_ReactFaceTarget, MeleeGrabEnemy_NoReaction
    MeleeReactionUnsigned MeleeGrabEnemy_ReactAimedShot, MeleeGrabEnemy_NoReaction
    MeleeReactionUnsigned MeleeGrabEnemy_ReactFaceTarget, MeleeGrabEnemy_NoReaction
    MeleeReactionUnsigned MeleeGrabEnemy_ReactAimedShot, MeleeGrabEnemy_NoReaction
    MeleeReactionUnsigned MeleeGrabEnemy_NoReaction, MeleeGrabEnemy_NoReaction

/* row $40 */
    MeleeReactionUnsigned MeleeGrabEnemy_ReactCloseRange, MeleeGrabEnemy_NoReaction
    MeleeReactionUnsigned MeleeGrabEnemy_ReactFaceTarget, MeleeGrabEnemy_NoReaction
    MeleeReactionUnsigned MeleeGrabEnemy_ReactBeamLungeOrKnockback, MeleeGrabEnemy_NoReaction
    MeleeReactionUnsigned MeleeGrabEnemy_ReactReverseFace, MeleeGrabEnemy_NoReaction
    MeleeReactionUnsigned MeleeGrabEnemy_NoReaction, MeleeGrabEnemy_NoReaction
    MeleeReactionUnsigned MeleeGrabEnemy_ReactAimedShot, MeleeGrabEnemy_NoReaction
    MeleeReactionUnsigned MeleeGrabEnemy_NoReaction, MeleeGrabEnemy_NoReaction
    MeleeReactionUnsigned MeleeGrabEnemy_NoReaction, MeleeGrabEnemy_NoReaction

/* row $50 */
    MeleeReactionUnsigned MeleeGrabEnemy_ReactCloseRange, MeleeGrabEnemy_NoReaction
    MeleeReactionUnsigned MeleeGrabEnemy_ReactBeamLungeOrKnockback, MeleeGrabEnemy_NoReaction
    MeleeReactionUnsigned MeleeGrabEnemy_ReactBeamLungeOrKnockback, MeleeGrabEnemy_NoReaction
    MeleeReactionUnsigned MeleeGrabEnemy_ReactBeamLungeOrKnockback, MeleeGrabEnemy_NoReaction
    MeleeReactionUnsigned MeleeGrabEnemy_ReactBeamLungeOrKnockback, MeleeGrabEnemy_NoReaction
    MeleeReactionUnsigned MeleeGrabEnemy_NoReaction, MeleeGrabEnemy_NoReaction
    MeleeReactionUnsigned MeleeGrabEnemy_NoReaction, MeleeGrabEnemy_NoReaction
    MeleeReactionUnsigned MeleeGrabEnemy_ReactCharge, MeleeGrabEnemy_NoReaction

/* row $60 */
    MeleeReactionUnsigned MeleeGrabEnemy_ReactAimedShot, MeleeGrabEnemy_NoReaction
    MeleeReactionUnsigned MeleeGrabEnemy_ReactAimedShot, MeleeGrabEnemy_NoReaction
    MeleeReactionUnsigned MeleeGrabEnemy_ReactAlternateKnockback, MeleeGrabEnemy_NoReaction
    MeleeReactionUnsigned MeleeGrabEnemy_ReactLobShot, MeleeGrabEnemy_NoReaction
    MeleeReactionUnsigned MeleeGrabEnemy_ReactVerticalKnockback, MeleeGrabEnemy_NoReaction
    MeleeReactionUnsigned MeleeGrabEnemy_ReactAimedShot, MeleeGrabEnemy_NoReaction
    MeleeReactionUnsigned MeleeGrabEnemy_NoReaction, MeleeGrabEnemy_NoReaction
    MeleeReactionUnsigned MeleeGrabEnemy_NoReaction, MeleeGrabEnemy_NoReaction

/* row $70 */
    MeleeReactionUnsigned MeleeGrabEnemy_ReactCloseRange, MeleeGrabEnemy_NoReaction
    MeleeReactionUnsigned MeleeGrabEnemy_NoReaction, MeleeGrabEnemy_NoReaction
    MeleeReactionUnsigned MeleeGrabEnemy_ReactCharge, MeleeGrabEnemy_NoReaction
    MeleeReactionUnsigned MeleeGrabEnemy_ReactCharge, MeleeGrabEnemy_NoReaction
    MeleeReactionUnsigned MeleeGrabEnemy_ReactCharge, MeleeGrabEnemy_NoReaction
    MeleeReactionUnsigned MeleeGrabEnemy_ReactCharge, MeleeGrabEnemy_NoReaction
    MeleeReactionUnsigned MeleeGrabEnemy_ReactBeamLungeOrKnockback, MeleeGrabEnemy_NoReaction
    MeleeReactionUnsigned MeleeGrabEnemy_NoReaction, MeleeGrabEnemy_NoReaction

/* row $80 */
    MeleeReactionUnsigned MeleeGrabEnemy_ReactCloseRange, MeleeGrabEnemy_NoReaction
    MeleeReactionUnsigned MeleeGrabEnemy_ReactReverseFace, MeleeGrabEnemy_NoReaction
    MeleeReactionUnsigned MeleeGrabEnemy_ReactBeamLungeOrKnockback, MeleeGrabEnemy_NoReaction
    MeleeReactionUnsigned MeleeGrabEnemy_ReactVerticalKnockback, MeleeGrabEnemy_NoReaction
    MeleeReactionUnsigned MeleeGrabEnemy_ReactVerticalKnockback, MeleeGrabEnemy_NoReaction
    MeleeReactionUnsigned MeleeGrabEnemy_ReactAimedShot, MeleeGrabEnemy_NoReaction
    MeleeReactionUnsigned MeleeGrabEnemy_NoReaction, MeleeGrabEnemy_NoReaction
    MeleeReactionUnsigned MeleeGrabEnemy_ReactCharge, MeleeGrabEnemy_NoReaction

/* row $90 */
    MeleeReactionUnsigned MeleeGrabEnemy_ReactGrabOrKnockback, MeleeGrabEnemy_NoReaction
    MeleeReactionUnsigned MeleeGrabEnemy_ReactBeamLungeOrKnockback, MeleeGrabEnemy_NoReaction
    MeleeReactionUnsigned MeleeGrabEnemy_ReactAlternateKnockback, MeleeGrabEnemy_NoReaction
    MeleeReactionUnsigned MeleeGrabEnemy_ReactBeamLungeOrKnockback, MeleeGrabEnemy_NoReaction
    MeleeReactionUnsigned MeleeGrabEnemy_ReactBeamLungeOrKnockback, MeleeGrabEnemy_NoReaction
    MeleeReactionUnsigned MeleeGrabEnemy_NoReaction, MeleeGrabEnemy_NoReaction
    MeleeReactionUnsigned MeleeGrabEnemy_ReactCharge, MeleeGrabEnemy_NoReaction
    MeleeReactionUnsigned MeleeGrabEnemy_ReactCharge, MeleeGrabEnemy_NoReaction

/* row $A0 */
    MeleeReactionUnsigned MeleeGrabEnemy_ReactCloseRange, MeleeGrabEnemy_NoReaction
    MeleeReactionUnsigned MeleeGrabEnemy_ReactAimedShot, MeleeGrabEnemy_NoReaction
    MeleeReactionUnsigned MeleeGrabEnemy_ReactAimedShot, MeleeGrabEnemy_NoReaction
    MeleeReactionUnsigned MeleeGrabEnemy_ReactSwingOrKnockback, MeleeGrabEnemy_NoReaction
    MeleeReactionUnsigned MeleeGrabEnemy_ReactLobShot, MeleeGrabEnemy_NoReaction
    MeleeReactionUnsigned MeleeGrabEnemy_NoReaction, MeleeGrabEnemy_NoReaction
    MeleeReactionUnsigned MeleeGrabEnemy_ReactLobShot, MeleeGrabEnemy_NoReaction
    MeleeReactionUnsigned MeleeGrabEnemy_ReactVerticalKnockback, MeleeGrabEnemy_NoReaction

/* row $B0 */
    MeleeReactionUnsigned MeleeGrabEnemy_ReactCloseRange, MeleeGrabEnemy_NoReaction
    MeleeReactionUnsigned MeleeGrabEnemy_ReactCharge, MeleeGrabEnemy_NoReaction
    MeleeReactionUnsigned MeleeGrabEnemy_ReactLobShot, MeleeGrabEnemy_NoReaction
    MeleeReactionUnsigned MeleeGrabEnemy_NoReaction, MeleeGrabEnemy_NoReaction
    MeleeReactionUnsigned MeleeGrabEnemy_NoReaction, MeleeGrabEnemy_NoReaction
    MeleeReactionUnsigned MeleeGrabEnemy_ReactLobShot, MeleeGrabEnemy_NoReaction
    MeleeReactionUnsigned MeleeGrabEnemy_NoReaction, MeleeGrabEnemy_NoReaction
    MeleeReactionUnsigned MeleeGrabEnemy_ReactLobShot, MeleeGrabEnemy_NoReaction

/* row $C0 */
    MeleeReactionUnsigned MeleeGrabEnemy_ReactCloseRange, MeleeGrabEnemy_NoReaction
    MeleeReactionUnsigned MeleeGrabEnemy_ReactVerticalKnockback, MeleeGrabEnemy_NoReaction
    MeleeReactionUnsigned MeleeGrabEnemy_NoReaction, MeleeGrabEnemy_NoReaction
    MeleeReactionUnsigned MeleeGrabEnemy_NoReaction, MeleeGrabEnemy_NoReaction
    MeleeReactionUnsigned MeleeGrabEnemy_NoReaction, MeleeGrabEnemy_NoReaction
    MeleeReactionUnsigned MeleeGrabEnemy_ReactRollingCharge, MeleeGrabEnemy_NoReaction
    MeleeReactionUnsigned MeleeGrabEnemy_ReactRollingCharge, MeleeGrabEnemy_NoReaction
    MeleeReactionUnsigned MeleeGrabEnemy_ReactLobShot, MeleeGrabEnemy_NoReaction

/*
 * Four ascending words with no reader in this module, byte-identical to
 * MeleeGrabEnemyVariant_HitFlashDurationByDifficulty at the same table slot
 * (native leader_traits.c gh_leader_flash_duration: 8.8 hit-flash countdown).
 */

MeleeGrabEnemy_UnusedHitFlashDurationTable:
    .if (. - MeleeGrabEnemy_FineReactionTable) != 13*MeleeReaction_RowBytes
    .error "fine reactions require thirteen eight-column rows"
    .endif
    .2byte  0x4000,0x5000,0x6000,0x6200

/*
 * Nineteen eight-byte records: reaction row, flags, vitality, reserve.
 * Placement +06 is their unchecked byte offset. Flags' low-byte bit 0 starts
 * hidden phase $EC; bit 1 adds tile attribute $2000. The high byte remains
 * the behavior policy consumed by the private states.
 */

MeleeGrabEnemy_VariantInitTable:
    .2byte  0x0000,0x0403,0x002C,0x0104 /* placement $06 = $00 */
    .2byte  0x0010,0x0401,0x000A,0x00A8 /* placement $06 = $08 */
    .2byte  0x0010,0x0201,0x0009,0x0078 /* placement $06 = $10 */
    .2byte  0x0020,0x0001,0x0007,0x0020 /* placement $06 = $18 */
    .2byte  0x0050,0x0202,0x0018,0x0084 /* placement $06 = $20 */
    .2byte  0x0010,0x0000,0x0014,0x003C /* placement $06 = $28 */
    .2byte  0x0030,0x0000,0x0028,0x00CC /* placement $06 = $30 */
    .2byte  0x0030,0x0002,0x0028,0x0194 /* placement $06 = $38 */
    .2byte  0x0060,0x0102,0x0062,0x0031 /* placement $06 = $40 */
    .2byte  0x0040,0x0603,0x0044,0x0276 /* placement $06 = $48 */
    .2byte  0x0070,0x0601,0x0012,0x0100 /* placement $06 = $50 */
    .2byte  0x0080,0x0203,0x0035,0x0320 /* placement $06 = $58 */
    .2byte  0x0090,0x0201,0x0012,0x00B4 /* placement $06 = $60 */
    .2byte  0x00A0,0x0201,0x0008,0x0030 /* placement $06 = $68 */
    .2byte  0x00B0,0x0601,0x001C,0x0062 /* placement $06 = $70 */
    .2byte  0x0050,0x0601,0x0013,0x03E7 /* placement $06 = $78 */
    .2byte  0x0020,0x0403,0x0026,0x00DC /* placement $06 = $80 */
    .2byte  0x0090,0x0F01,0x00D0,0x0200 /* placement $06 = $88 */
    .2byte  0x00C0,0x0501,0x001E,0x0016 /* placement $06 = $90 */
