/* MODULE OWNERSHIP */
/* @module ancient_ruins_pinky_roader $058D7A $05B282 */
/* @region m68k_code pinky_roader_support_conditional_retire_update $058D7A $058E16 */
/* @region pointer_table pinky_roader_support_orbiting_companion_dispatch $058E16 $058E2A */
/* @region m68k_code pinky_roader_support_orbiting_companion_lifecycle $058E2A $058EDE */
/* @region structured_data pinky_roader_support_orbiting_companion_phase_timer_by_difficulty $058EDE $058EE6 */
/* @region m68k_code pinky_roader_support_orbiting_companion_motion_and_spawn $058EE6 $059148 */
/* @region pointer_table pinky_roader_support_banner_trigger_text_table $059148 $05914C */
/* @region m68k_code pinky_roader_support_ground_homing_shot_update $05914C $059156 */
/* @region pointer_table pinky_roader_support_ground_homing_shot_lifecycle_table $059156 $059166 */
/* @region m68k_code pinky_roader_support_ground_homing_shot_lifecycle $059166 $0593E4 */
/* @region pointer_table ancient_ruins_pinky_roader_lifecycle_dispatch_table $0593E4 $059434 */
/* @region palette pinky_roader_flash_palette_rows $059434 $059444 */
/* @region m68k_code ancient_ruins_pinky_roader_fight_setup $059444 $059608 */
/* @region structured_data ancient_ruins_pinky_roader_tile_upload_commands $059608 $059622 */
/* @region m68k_code ancient_ruins_pinky_roader_lifecycle_phases $059622 $0598B4 */
/* @region pointer_table ancient_ruins_pinky_roader_segment_sprite_blocks $0598B4 $0598E0 */
/* @region m68k_code ancient_ruins_pinky_roader_active_exit_phases $0598E0 $059D5C */
/* @region structured_data ancient_ruins_pinky_roader_segment_parameter_tables $059D5C $059D7C */
/* @region m68k_code ancient_ruins_pinky_roader_walk_dispatch $059D7C $059D86 */
/* @region pointer_table ancient_ruins_pinky_roader_walk_lifecycle_table $059D86 $059DB2 */
/* @region m68k_code ancient_ruins_pinky_roader_walk_phases $059DB2 $05A0B4 */
/* @region structured_data ancient_ruins_pinky_roader_walk_turn_rate_by_difficulty $05A0B4 $05A0BC */
/* @region m68k_code ancient_ruins_pinky_roader_camera_arm_spawn_helpers $05A0BC $05A326 */
/* @region structured_data ancient_ruins_pinky_roader_spawn_selector_sequence $05A326 $05A33E */
/* @region m68k_code ancient_ruins_pinky_roader_zone_selection $05A33E $05A390 */
/* @region pointer_table ancient_ruins_pinky_roader_attack_dispatch_table $05A390 $05A3BC */
/* @region m68k_code ancient_ruins_pinky_roader_attack_zone_selection $05A3BC $05A3EE */
/* @region pointer_table ancient_ruins_pinky_roader_zone_lifecycle_table $05A3EE $05A3FE */
/* @region m68k_code ancient_ruins_pinky_roader_attack_phases $05A3FE $05A4C6 */
/* @region structured_data ancient_ruins_pinky_roader_dash_angle_by_facing $05A4C6 $05A4CA */
/* @region m68k_code ancient_ruins_pinky_roader_dash_setup $05A4CA $05A50A */
/* @region structured_data ancient_ruins_pinky_roader_dash_timer_by_rank $05A50A $05A51A */
/* @region m68k_code ancient_ruins_pinky_roader_dash_and_fire_phases $05A51A $05A696 */
/* @region structured_data ancient_ruins_pinky_roader_turn_step_by_random_bits $05A696 $05A69E */
/* @region m68k_code ancient_ruins_pinky_roader_fire_charge_phases $05A69E $05A836 */
/* @region structured_data ancient_ruins_pinky_roader_charge_angle_by_facing $05A836 $05A846 */
/* @region m68k_code ancient_ruins_pinky_roader_trail_weapon_render_helpers $05A846 $05AEB4 */
/* @region pointer_table pinky_roader_support_companion_array_dispatch $05AEB4 $05AED8 */
/* @region m68k_code pinky_roader_support_companion_array_lifecycle $05AED8 $05B1E0 */
/* @region pointer_table pinky_roader_support_falling_piece_dispatch $05B1E0 $05B1EC */
/* @region m68k_code pinky_roader_support_falling_piece_lifecycle $05B1EC $05B282 */
/* @external Angle_FromDeltaXY $003202 */
/* @external AppearanceScript_BurstPal0 $05639C */
/* @external AppearanceScript_BurstPal0Flicker $0563EE */
/* @external AppearanceScript_SmokePuffPal3Large $05652E */
/* @external AppearanceScript_SmokePuffPal3Fast $056580 */
/* @external AwardScore $0035D6 */
/* @external BannerMessageList_PinkyRoader $039918 */
/* @external BannerText_DestroyThemAll $03A49C */
/* @external CommandStream_Setup $002478 */
/* @external CosineTable $0297FC */
/* @external FindFreeRecord_CE00 $055F6A */
/* @external FindFreeRecord_D400 $055FC0 */
/* @external MapCollision_QueryPoint $00B95A */
/* @external ScriptedAppearance_Install $056206 */
/* @external PinkyRoader_TrailAnchorAttackFrame $0E1648 */
/* @external PinkyRoader_ArmLowerScreenMappingFrame $0E164E */
/* @external PinkyRoader_ArmUpperScreenMappingFrame $0E165A */
/* @external PinkyRoaderCompanion_DefeatFrame $0E2AA4 */
/* @external PinkyRoaderCompanion_ApproachFrame $0E2A8C */
/* @external PackedSpriteAnimation_PackedBankA_52 $0DF81A */
/* @external PackedSpriteAnimation_PackedBankA_62 $0DFF4E */
/* @external PackedSpriteFrame_PinkyPilotDown $0E187E */
/* @external PackedSpriteFrame_AncientRuinsPinkyRoader_01 $0E17CE */
/* @external PackedSpriteFrame_AncientRuinsPinkyRoader_02 $0E17EC */
/* @external PackedSpriteFrame_AncientRuinsPinkyRoader_05 $0E18E8 */
/* @external PackedSpriteFrame_AncientRuinsPinkyRoader_08 $0E191E */
/* @external PackedSpriteAnimation_AncientRuinsPinkyRoader_01 $0E1786 */
/* @external PackedSpriteFrame_AncientRuinsPinkyRoader_06 $0E1902 */
/* @external PackedSpriteFrame_AncientRuinsPinkyRoader_03 $0E1812 */
/* @external PackedSpriteFrame_AncientRuinsPinkyRoader_09 $0E1932 */
/* @external PackedSpriteFrame_AncientRuinsPinkyRoader_07 $0E1910 */
/* @external PackedSpriteFrame_AncientRuinsPinkyRoader_04 $0E1820 */
/* @external PackedSpriteFrame_AncientRuinsPinkyRoader_10 $0E1940 */
/* @external PackedSpriteAnimation_AncientRuinsPinkyRoader_02 $0E1946 */
/* @external TargetingLaunchSupport_AimAndPlaceByDifficulty $02A79E */
/* @external TargetingLaunchSupport_PinkyPilotDirectionPoses $02ADB6 */
/* @external TargetingLaunchSupport_PinkyPilotMuzzleOffsets $02ADD6 */
/* @external PaletteTint_XorLines $00370E */
/* @external PickTargetPlayerByFrameBit $029E9C */
/* @external SineTable $02977C */
/* @external SoundCommandQueue_Enqueue $003196 */
/* @external ImpactTrailRecord_SpawnEveryEightFramesNearPosition $03D342 */
/* @external VdpDmaQueue_Append4x4BlockWithShadow $001AB8 */
/* @external PinkyRoader_FightTiles_VRAM2E00 $0ECBA6 */
/* @external PinkyRoader_FightTiles_VRAM6000 $0ED534 */
/* @external SharedOpeningStoryPinkyRoaderTiles $0F0466 */
/* END MODULE OWNERSHIP */
/*
 * Ancient Ruins Pinky Roader: scripted entry, alternating arm gait, projected
 * trail attacks and segment-wave defeat. C980 drives 30 fixed segments plus
 * presentation records; the body is a camera-linked Plane B tilemap, not a
 * controller sprite. Companion/follower/shot/banner services share this owner;
 * Stage 5 independently places the orbiting companion and Destroy Them All.
 * Fight tiles are deferred; body/facing changes queue 4x4 map blocks. Support
 * art reuses the common/Stage 5 sheets and Bravoo's resident trail-anchor tiles.
 * Uncalled shake/tint helpers and retained fixed-slot fields stay explicit.
 */

    .section .rom.ancient_ruins_pinky_roader,"ax",@progbits

    .global PinkyRoaderSupport_ConditionalRetire_Update
    .global PinkyRoaderSupport_OrbitingCompanion_Update
    .global PinkyRoaderSupport_BannerTrigger_Update
    .global PinkyRoaderSupport_GroundHomingShot_Update
    .global PinkyRoader_Controller_Update
    .global PinkyRoaderSupport_AimFollower_Update
    .global PinkyRoaderSupport_CompanionArray_Update
    .global PinkyRoaderSupport_FallingPiece_Update

    .extern Angle_FromDeltaXY
    .extern AppearanceScript_BurstPal0
    .extern AppearanceScript_BurstPal0Flicker
    .extern AppearanceScript_SmokePuffPal3Large
    .extern AppearanceScript_SmokePuffPal3Fast
    .extern AwardScore
    .extern BannerMessageList_PinkyRoader
    .extern BannerText_DestroyThemAll
    .extern CommandStream_Setup
    .extern CosineTable
    .extern FindFreeRecord_CE00
    .extern FindFreeRecord_D400
    .extern MapCollision_QueryPoint
    .extern ScriptedAppearance_Install
    .extern PinkyRoader_TrailAnchorAttackFrame
    .extern PinkyRoader_ArmLowerScreenMappingFrame
    .extern PinkyRoader_ArmUpperScreenMappingFrame
    .extern PinkyRoaderCompanion_DefeatFrame
    .extern PinkyRoaderCompanion_ApproachFrame
    .extern PackedSpriteAnimation_PackedBankA_52
    .extern PackedSpriteAnimation_PackedBankA_62
    .extern PackedSpriteFrame_PinkyPilotDown
    .extern PackedSpriteFrame_AncientRuinsPinkyRoader_01
    .extern PackedSpriteFrame_AncientRuinsPinkyRoader_02
    .extern PackedSpriteFrame_AncientRuinsPinkyRoader_05
    .extern PackedSpriteFrame_AncientRuinsPinkyRoader_08
    .extern PackedSpriteAnimation_AncientRuinsPinkyRoader_01
    .extern PackedSpriteFrame_AncientRuinsPinkyRoader_06
    .extern PackedSpriteFrame_AncientRuinsPinkyRoader_03
    .extern PackedSpriteFrame_AncientRuinsPinkyRoader_09
    .extern PackedSpriteFrame_AncientRuinsPinkyRoader_07
    .extern PackedSpriteFrame_AncientRuinsPinkyRoader_04
    .extern PackedSpriteFrame_AncientRuinsPinkyRoader_10
    .extern PackedSpriteAnimation_AncientRuinsPinkyRoader_02
    .extern TargetingLaunchSupport_AimAndPlaceByDifficulty
    .extern TargetingLaunchSupport_PinkyPilotDirectionPoses
    .extern TargetingLaunchSupport_PinkyPilotMuzzleOffsets
    .extern PaletteTint_XorLines
    .extern PickTargetPlayerByFrameBit
    .extern SineTable
    .extern SoundCommandQueue_Enqueue
    .extern ImpactTrailRecord_SpawnEveryEightFramesNearPosition
    .extern VdpDmaQueue_Append4x4BlockWithShadow
    .extern PinkyRoader_FightTiles_VRAM2E00
    .extern PinkyRoader_FightTiles_VRAM6000
    .extern SharedOpeningStoryPinkyRoaderTiles

    .include "../../gnu/game_ram.inc"
    .include "../../gnu/objects/render_fields.inc"
#include "../../gnu/objects/collision_fields.inc"
    .include "../../gnu/objects/configured_radial_child_emitter_fields.inc"
    .include "../../gnu/objects/homing_projectile_fields.inc"
    .include "../../gnu/objects/record_fields.inc"
    .include "../../gnu/objects/selectors.inc"
    .include "../../gnu/objects/paired_radial_emitter_fields.inc"
    .include "../../gnu/objects/appearance_record_fields.inc"
    .include "../../gnu/command_format.inc"
    .include "../../gnu/banner_modes.inc"
    .include "../../gnu/hardware/vdp.inc"
    .include "../../gnu/trig_wave.inc"
    .include "../../gnu/sound/sound_control.inc"
    .include "../../gnu/game_vdp.inc"

/* Stable views of the shared record and the controller workspace.  The
 * remaining animation, segment, and presentation words stay private because
 * this bank reuses them across several lifecycle phases. */
    .equ PinkyOrbit_Phase, 0x04
    /* PinkyRoaderSupport_OrbitingCompanion_LifecyclePhaseTable entries, by handler. */
    .equ PinkyOrbit_PhaseInit, 0x00
    .equ PinkyOrbit_PhaseWait, 0x04
    .equ PinkyOrbit_PhaseShots, 0x08
    .equ PinkyOrbit_PhaseDrop, 0x0C
    .equ PinkyOrbit_PhaseFollow, 0x10
    .equ PinkyOrbit_PhaseTimer, 0x48
    .equ PinkyOrbit_AngleStep, 0x4E
    .equ PinkyOrbit_AnglePhase, 0x50
    .equ PinkyOrbit_DirFlags, 0x49
    .equ PinkyOrbit_ShotDirRightBit, 4
    .equ PinkyOrbit_TileBase, 0x0280

    .equ PinkyKeepAlive_Flags, 0x48
    .equ PinkyKeepAlive_ActiveBit, 0
    .equ PinkyBanner_TextOffset, 0x06

    .equ PinkyShot_Phase, 0x04
    /* PinkyRoaderSupport_GroundHomingShot_LifecyclePhaseTable entries, by handler. */
    .equ PinkyShot_PhaseInit, 0x00
    .equ PinkyShot_PhaseFall, 0x04
    .equ PinkyShot_PhaseAim, 0x08
    .equ PinkyShot_PhaseHoming, 0x0C
    .equ PinkyShot_TransTimer, 0x48
    .equ PinkyShot_TargetAccelY, 0x50
    .equ PinkyShot_TargetAccelX, 0x54

    .equ PinkyRoader_LifecyclePhase, 0x04
    /* PinkyRoader_LifecyclePhaseTable entries, by handler. */
    .equ Pinky_PhaseInitFight, 0x00
    .equ Pinky_PhaseWaitTiles, 0x04
    .equ PinkyRoader_Phase_BeginArenaDrop, 0x08
    .equ PinkyRoader_Phase_AccelerateIntoArena, 0x0C
    .equ Pinky_PhaseDescend, 0x10
    .equ Pinky_PhaseLandShake, 0x14
    .equ PinkyRoader_Phase_SweepArmsAndEmitDebris, 0x18
    .equ Pinky_PhaseStartFight, 0x1C
    .equ Pinky_PhaseActiveFight, 0x20
    .equ PinkyRoader_Phase_ExitArenaDrop, 0x24
    .equ PinkyRoader_Phase_RiseAfterExit, 0x28
    .equ PinkyRoader_Phase_RecoverFromExit, 0x2C
    .equ PinkyRoader_Phase_WaitForNextFightCycle, 0x30
    .equ PinkyRoader_Phase_EmitInitialSegmentWave, 0x34
    .equ Pinky_PhaseSegWave, 0x38
    .equ Pinky_PhaseFallFinale, 0x3C
    .equ PinkyRoader_Phase_HoldForCompanionFinale, 0x40
    .equ Pinky_PhaseStageClear44, 0x44
    .equ Pinky_PhaseStageClear48, 0x48
    .equ Pinky_PhaseStageClear4C, 0x4C
    .equ PinkyRoader_AttackLifecyclePhase, 0x06
    /* PinkyRoader_AttackLifecyclePhaseTable entries, by handler. */
    .equ PinkyRoader_Attack_Phase_SelectZone, 0x00
    .equ PinkyRoader_Attack_Phase_FollowTrail, 0x04
    .equ PinkyRoader_Attack_Phase_PrepareDash, 0x08
    .equ PinkyRoader_Attack_Phase_StartDash, 0x0C
    .equ PinkyRoader_Attack_Phase_FollowDashTrail, 0x10
    .equ PinkyRoader_Attack_Phase_TriggerBurst, 0x14
    .equ PinkyRoader_Attack_Phase_AdjustAim, 0x18
    .equ PinkyAtk_FireTurning, 0x1C
    .equ PinkyRoader_Attack_Phase_FireAndWait, 0x20
    .equ PinkyRoader_Attack_Phase_ContinueBurst, 0x24
    .equ PinkyAtk_SpawnZoneShot, 0x28
    .equ PinkyRoader_DefeatEmissionAngle, 0x06
    .equ PinkyRoader_WalkPatternPhase, 0x4C
    /* PinkyRoader_WalkPatternPhaseTable entries, by handler. */
    .equ PinkyRoader_Walk_Phase_DescendingSweepA, 0x00
    .equ PinkyRoader_Walk_Phase_DescendingSweepB, 0x04
    .equ PinkyRoader_Walk_Phase_DescendingSweepC, 0x08
    .equ PinkyRoader_Walk_Phase_DescendingSweepD, 0x0C
    .equ PinkyRoader_Walk_Phase_AscendingSweepA, 0x10
    .equ PinkyRoader_Walk_Phase_AscendingSweepB, 0x14
    .equ PinkyRoader_Walk_Phase_AscendingSweepC, 0x18
    .equ PinkyRoader_Walk_Phase_AscendingSweepD, 0x1C
    .equ PinkyRoader_Walk_Phase_ApproachLeftEdge, 0x20
    .equ PinkyRoader_Walk_Phase_ApproachRightEdge, 0x24
    .equ PinkyRoader_Walk_Phase_SelectNextPattern, 0x28
    .equ PinkyRoader_WalkAnglePhase, 0x4E
    /* The controller reuses this word by lifecycle phase.  During the entry
     * animation +$54 is the left-arm sweep angle; once the initial chain is
     * active it becomes the cursor into the six-record spawn-pattern table. */
    .equ Pinky_LeftArmOrCursor, 0x54
    .equ PinkyRoader_LeftArmAngle, Pinky_LeftArmOrCursor
    .equ PinkyRoader_LeftArmSweepAngle, Pinky_LeftArmOrCursor
    .equ PinkyRoader_RightArmAngle, 0x56
    .equ PinkyRoader_SegmentChain, 0x58
    .equ PinkyRoader_ActiveArmChainRecord, PinkyRoader_SegmentChain
    .equ PinkyRoader_WalkScratchCounter, 0x5C
    .equ PinkyRoader_EntryTransitionCountdown, 0x50
    .equ PinkyRoader_SegmentSpawnRecordCursor, PinkyRoader_EntryTransitionCountdown
    .equ PinkyRoader_SegmentSpawnTimer, 0x52
    .equ PinkyRoader_SpawnPatternCursor, Pinky_LeftArmOrCursor
    .equ PinkyRoader_StageClearCountdown, 0x48
    .equ PinkyRoader_TrailProjectedX, PinkyRoader_StageClearCountdown
    .equ PinkyRoader_TrailProjectedY, 0x4A
    .equ PinkyRoader_FacingMode, 0x5A
    .equ PinkyRoader_WalkBoundaryTimer, 0x5A
    .equ PinkyRoader_SegmentChildLifecyclePhase, 0x04

    .equ PinkyCompArr_Phase, 0x04
    .equ PinkyCompArr_Timer, 0x48
    .equ PinkyAimFol_Timer, 0x48
    .equ PinkyAimFol_Angle, 0x4A
    .equ PinkyFallPiece_Phase, 0x04

    .equ PinkyRoader_FacingFlag, FixedRecordC9E0+0xAC
    .equ PinkyRoader_PositionZone, FixedRecordC9E0+0x1D6
    .equ PinkyRoader_TiltCounter, FixedRecordC9E0+0x234
    .equ PinkyRoader_PoseCycleCounter, FixedRecordC9E0+0x232
    .equ PinkyRoader_DesiredFacing, FixedRecordC9E0+0x22C
    .equ PinkyRoader_DashAngle, FixedRecordC9E0+0xAE
    .equ PinkyRoader_DashTimer, FixedRecordC9E0+0x1CE
    .equ PinkyRoader_TrailCursorX, FixedRecordC9E0+0xB0
    .equ PinkyRoader_TrailCursorY, FixedRecordC9E0+0xB4
    .equ PinkyRoader_DashTargetRecordOrBurstTimer, FixedRecordC9E0+0x1D2
    .equ PinkyRoader_DashTargetRecord, PinkyRoader_DashTargetRecordOrBurstTimer
    .equ PinkyRoader_BurstTimer, PinkyRoader_DashTargetRecordOrBurstTimer
    .equ PinkyRoader_TrailSampleStride, FixedRecordC9E0+0x1CC
    .equ PinkyRoader_TrailXBuffer, SceneWorkspace8000+0x1000
    .equ PinkyRoader_TrailYBuffer, SceneWorkspace8000+0x1400
    .equ PinkyRoader_CompanionRecord, ObjectPoolDE80Start+0x60

    .equ PinkyRoader_PaletteFlashTimer, FixedRecordC9E0+0x238
    .equ PinkyRoader_BodyPoseHoldTimer, FixedRecordC9E0+0x230
    .equ PinkyRoader_HitFlashTimer, FixedRecordC9E0+0x22E
    .equ PinkyRoader_AttackTurnStep, FixedRecordC9E0+0x1D0
    .equ PinkyRoader_FireCooldown, FixedRecordC9E0+0x1D4

    .equ PinkyRoader_TrailAnchorRecord, FixedRecordC9E0
    .equ PinkyRoader_TrailAnchorKeepAliveFlags, PinkyRoader_TrailAnchorRecord+0x48
    .equ PinkyRoader_TrailAnchorRenderState, PinkyRoader_TrailAnchorRecord+recRenderState
    .equ PinkyRoader_TrailAnchorMappingFrame, PinkyRoader_TrailAnchorRecord+recMappingFrame
    .equ PinkyRoader_TrailAnchorSizeAndLink, PinkyRoader_TrailAnchorRecord+recSingleSpriteSizeAndLink
    .equ PinkyTrail_MapDescOff, PinkyRoader_TrailAnchorRecord+recMappingDescriptorOffset
    .equ PinkyRoader_TrailAnchorSpriteXOffset, PinkyRoader_TrailAnchorRecord+recSingleSpriteXOffset
    .equ PinkyRoader_TrailAnchorTileAttributes, PinkyRoader_TrailAnchorRecord+recTileAttributes
    .equ PinkyRoader_TrailAnchorScreenX, PinkyRoader_TrailAnchorRecord+recScreenX
    .equ PinkyRoader_TrailAnchorScreenY, PinkyRoader_TrailAnchorRecord+recScreenY
    .equ PinkyRoader_TrailAnchorDamage, PinkyRoader_TrailAnchorRecord+recDamage
    .equ PinkyTrail_CollMask, PinkyRoader_TrailAnchorRecord+recCollisionMembership
    .equ PinkyRoader_TrailAnchorCollisionStatus, PinkyRoader_TrailAnchorRecord+recCollisionStatus
    .equ PinkyRoader_TrailAnchorCollisionPolicy, PinkyRoader_TrailAnchorRecord+recCollisionPolicy
    .equ PinkyTrail_PriBounds, PinkyRoader_TrailAnchorRecord+recPrimaryBoundsLocalTop
    .equ PinkyTrail_SecBounds, PinkyRoader_TrailAnchorRecord+recSecondaryBoundsLocalTop
    .equ PinkyRoader_ChainHeadRecord, FixedRecordC980
    .equ PinkyRoader_ChainHeadScreenX, PinkyRoader_ChainHeadRecord+recScreenX

    .equ PinkyRoader_LeftArmRecord, ObjectPoolCE00Start+0x2A0
    .equ PinkyRoader_LeftArmInnerRecord, ObjectPoolCE00Start+0x300
    .equ PinkyRoader_LeftArmBaseRecord, ObjectPoolCE00Start+0x480
    .equ PinkyRoader_LeftArmScreenX, PinkyRoader_LeftArmRecord+recScreenX
    .equ PinkyRoader_LeftArmScreenY, PinkyRoader_LeftArmRecord+recScreenY
    .equ PinkyRoader_LeftArmMappingFrame, PinkyRoader_LeftArmRecord+recMappingFrame
    .equ PinkyRoader_LeftArmRenderPriority, PinkyRoader_LeftArmRecord+recRenderPriorityBucket
    .equ PinkyRoader_LeftArmCollisionMembership, PinkyRoader_LeftArmRecord+recCollisionMembership
    .equ PinkyRoader_LeftArmSolidSideMask, PinkyRoader_LeftArmRecord+recSolidSideMask
    .equ PinkyRoader_RightArmRecord, ObjectPoolCE00Start+0x4E0
    .equ PinkyRoader_RightArmInnerRecord, ObjectPoolCE00Start+0x540
    .equ PinkyRoader_RightArmBaseRecord, ObjectPoolD400Start+0xC0
    .equ PinkyRoader_RightArmScreenX, PinkyRoader_RightArmRecord+recScreenX
    .equ PinkyRoader_RightArmScreenY, PinkyRoader_RightArmRecord+recScreenY
    .equ PinkyRoader_RightArmMappingFrame, PinkyRoader_RightArmRecord+recMappingFrame
    .equ PinkyRoader_RightArmRenderPriority, PinkyRoader_RightArmRecord+recRenderPriorityBucket
    .equ PinkyRoader_RightArmCollisionMembership, PinkyRoader_RightArmRecord+recCollisionMembership
    .equ PinkyRoader_RightArmSolidSideMask, PinkyRoader_RightArmRecord+recSolidSideMask

    .equ PinkyRoader_CompanionShadowRecord, ObjectPoolDE80Start
    .equ PinkyRoader_CompanionShadowRenderState, PinkyRoader_CompanionShadowRecord+recRenderState
    .equ PinkyShadow_VertOff, PinkyRoader_CompanionShadowRecord+recAngle
    .equ PinkyRoader_CompanionMirrorRecord, ObjectPoolDE80Start+0x120
    .equ PinkyRoader_CompanionMirrorRenderState, PinkyRoader_CompanionMirrorRecord+recRenderState
    .equ PinkyRoader_CompanionRecordScreenX, PinkyRoader_CompanionRecord+recScreenX
    .equ PinkyRoader_CompanionRenderState, PinkyRoader_CompanionRecord+recRenderState
    .equ PinkyRoader_CompanionMappingFrame, PinkyRoader_CompanionRecord+recMappingFrame
    .equ PinkyRoader_CompanionTileAttributes, PinkyRoader_CompanionRecord+recTileAttributes
    .equ Pinky_CompTileBase, 0x0399
    .equ Pinky_SegTileBase, 0x0330

    .equ PinkyRoader_SegmentRecord0, ObjectPoolCE00Start+0x360
    .equ PinkyRoader_SegmentRecord0RenderState, PinkyRoader_SegmentRecord0+recRenderState
    .equ PinkyRoader_SegmentRecord0RenderPriority, PinkyRoader_SegmentRecord0+recRenderPriorityBucket
    .equ PinkyRoader_SegmentRecord1, ObjectPoolCE00Start+0x3C0
    .equ PinkyRoader_SegmentRecord1RenderState, PinkyRoader_SegmentRecord1+recRenderState
    .equ PinkyRoader_SegmentRecord1RenderPriority, PinkyRoader_SegmentRecord1+recRenderPriorityBucket
    .equ PinkyRoader_SegmentRecord2, ObjectPoolCE00Start+0x420
    .equ PinkyRoader_SegmentRecord2RenderState, PinkyRoader_SegmentRecord2+recRenderState
    .equ PinkyRoader_SegmentRecord2RenderPriority, PinkyRoader_SegmentRecord2+recRenderPriorityBucket
    .equ PinkyRoader_SegmentRecord3, ObjectPoolCE00Start+0x5A0
    .equ PinkyRoader_SegmentRecord3RenderState, PinkyRoader_SegmentRecord3+recRenderState
    .equ PinkyRoader_SegmentRecord3RenderPriority, PinkyRoader_SegmentRecord3+recRenderPriorityBucket
    .equ PinkyRoader_SegmentRecord4, ObjectPoolD400Start
    .equ PinkyRoader_SegmentRecord4RenderState, PinkyRoader_SegmentRecord4+recRenderState
    .equ PinkyRoader_SegmentRecord4RenderPriority, PinkyRoader_SegmentRecord4+recRenderPriorityBucket
    .equ PinkyRoader_SegmentRecord5, ObjectPoolD400Start+0x60
    .equ PinkyRoader_SegmentRecord5RenderState, PinkyRoader_SegmentRecord5+recRenderState
    .equ PinkyRoader_SegmentRecord5RenderPriority, PinkyRoader_SegmentRecord5+recRenderPriorityBucket

/* Packed mapping assets selected by this bank.  The names describe the
 * lifecycle role proven by each write site, not an artwork identity. */
    .equ PinkyKeepAlive_TrailAnim, PackedSpriteAnimation_PackedBankA_52
    .equ PinkyTrail_DefeatAnim, PackedSpriteAnimation_PackedBankA_62
    .equ PinkyRoader_CompanionInitialMappingFrame, PackedSpriteFrame_PinkyPilotDown
    .equ PinkyRoader_CompanionVisibleMappingFrame, PackedSpriteFrame_AncientRuinsPinkyRoader_01
    .equ PinkyComp_AltFrame, PackedSpriteFrame_AncientRuinsPinkyRoader_02
    .equ PinkyCompArr_MainInitFrm, PackedSpriteFrame_AncientRuinsPinkyRoader_05
    .equ PinkyCompArr_AuxAInitFrm, PackedSpriteFrame_AncientRuinsPinkyRoader_08
    .equ PinkyCompArr_AuxBInitAnim, PackedSpriteAnimation_AncientRuinsPinkyRoader_01
    .equ PinkyCompArr_MainPatFrm, PackedSpriteFrame_AncientRuinsPinkyRoader_06
    .equ PinkyCompArr_AuxBPatFrm, PackedSpriteFrame_AncientRuinsPinkyRoader_03
    .equ PinkyCompArr_AuxAPatFrm, PackedSpriteFrame_AncientRuinsPinkyRoader_09
    .equ PinkyCompArr_MainSetFrm, PackedSpriteFrame_AncientRuinsPinkyRoader_07
    .equ PinkyCompArr_AuxBSetFrm, PackedSpriteFrame_AncientRuinsPinkyRoader_04
    .equ PinkyCompArr_AuxASetFrm, PackedSpriteFrame_AncientRuinsPinkyRoader_10
    .equ PinkyCompArr_MainFinAnim, PackedSpriteAnimation_AncientRuinsPinkyRoader_02
/*
 * @input A5.l Stage 5 companion shadow; +48 HIGH BYTE bit0 keep-alive latch
 * @preserve D0-D7 A0-A6
 * @effect clears latch; if it was clear, marks this record for retirement
 * Producer runs later in the ascending slot pass, refreshing next frame's
 * latch. No selector/parent check. SP balanced; X retained, Z=0 on return;
 * N/V/C retained on keep-alive, cleared on retirement. RAM only.
 */
PinkyRoaderSupport_ConditionalRetire_Update:
    bclr  #PinkyKeepAlive_ActiveBit, PinkyKeepAlive_Flags(a5)
    bne.opt  PinkyRoaderSupport_ConditionalRetire_Return
    move.w  #RecControl_Retire, recRenderState(a5)
PinkyRoaderSupport_ConditionalRetire_Return:
    rts
/*
 * @input A5.l Stage 5 companion, phase WORD 0..$10 stride four
 * @trash A0 A1 D0 D1 D2
 * @preserve A2 A3 A4 A5 A6 D3 D4 D5 D6 D7
 * @effect C9E0 shadow latch/pose, CE00 shots, D400 appearances, score/HUD,
 *         sound/shake and in-place seven-child burst conversion
 * Init leaves motion, fractions, orbit step and collision policy retained.
 * Difficulty is unchecked even offset 0..6; angles even 0..$1FE. Scene
 * scratch $8080 bit0 overrides defeat every call: phase $10, VY=-8 and no
 * collision, until scheduler culling. Otherwise mutual-contact status bit1
 * or negative vitality scores BCD 8350 and enters falling phase $0C.
 * Shadow follows integer XY with Y-16; its flip samples VX HIGH BYTE sign
 * every 32 frames. Shots occur at countdown 16 and 0; failure loses the birth.
 * Easy births retain VX; others choose -1.25/+1.25 from timer low-byte bit4.
 * Samples RNG without advancing it. No direct hardware/DMA output.
 * SP balanced; CCR path-dependent, X/N/Z/V/C may change.
 */
PinkyRoaderSupport_OrbitingCompanion_Update:
    bset  #PinkyKeepAlive_ActiveBit, PinkyRoader_TrailAnchorKeepAliveFlags.w
    btst  #0x0, (SceneWorkspace8000+0x80).w
    beq.opt  PinkyRoaderSupport_OrbitingCompanion_CheckDefeat
    move.w  #PinkyOrbit_PhaseFollow, PinkyOrbit_Phase(a5)
    move.l  #-0x80000, recMotionY(a5)
    move.b  #CollisionMembership_None, recCollisionMembership(a5)
    bra.opt  PinkyRoaderSupport_OrbitingCompanion_DispatchLifecyclePhase
PinkyRoaderSupport_OrbitingCompanion_CheckDefeat:
    bclr  #CollisionStatus_MutualSubjectBit, recCollisionStatus(a5)
    bne.opt  PinkyRoaderSupport_OrbitingCompanion_HandleDefeat
    tst.w  recVitality(a5)
    bpl.opt  PinkyRoaderSupport_OrbitingCompanion_DispatchLifecyclePhase
PinkyRoaderSupport_OrbitingCompanion_HandleDefeat:
    move.l  #0x8350, d0 /* 8,350 pts (BCD) */
    jsr  AwardScore.l
    move.w  #PinkyOrbit_PhaseDrop, PinkyOrbit_Phase(a5)
    move.w  #0x0, recVitality(a5)
    move.b  #CollisionMembership_None, recCollisionMembership(a5)
    subi.l  #0x10000, recMotionY(a5)
    move.l  #PinkyRoaderCompanion_DefeatFrame, recMappingFrame(a5)
    move.l  #PinkyTrail_DefeatAnim, PinkyRoader_TrailAnchorMappingFrame.w
    move.w  #0x0, PinkyTrail_MapDescOff.w
    move.b  #0xEF, d0
    jsr  SoundCommandQueue_Enqueue.l
PinkyRoaderSupport_OrbitingCompanion_DispatchLifecyclePhase:
    movea.w  PinkyOrbit_Phase(a5), a0
    movea.l  PinkyRoaderSupport_OrbitingCompanion_LifecyclePhaseTable(pc, a0.w), a0
    jmp  (a0)

/*
 * Longword lifecycle dispatch table, indexed by recState(a5).
 */
PinkyRoaderSupport_OrbitingCompanion_LifecyclePhaseTable:
    .4byte  PinkyRoaderSupport_OrbitingCompanion_InitializeApproach /* phase $00 */
    .4byte  PinkyRoaderSupport_OrbitingCompanion_WaitForApproachTimer /* phase $04 */
    .4byte  PinkyRoaderSupport_OrbitingCompanion_SpawnHomingShots /* phase $08 */
    .4byte  PinkyRoaderSupport_OrbitingCompanion_DropFallingRecords /* phase $0C */
    .4byte  PinkyRoaderSupport_OrbitingCompanion_FollowCompanionOnly /* phase $10 */

PinkyRoaderSupport_OrbitingCompanion_InitializeApproach:
    addq.w  #0x4, PinkyOrbit_Phase(a5)
    move.w  #RecControl_RenderMovingPackedCameraCulled, recRenderState(a5)
    move.w  #PinkyOrbit_TileBase, recTileAttributes(a5)
    move.l  #PinkyRoaderCompanion_ApproachFrame, recMappingFrame(a5)
    move.b  #(1<<CollisionList2Bit|1<<CollisionList6Bit), recCollisionMembership(a5)
    move.l  #RecBounds(-16, 16, -24, 24), recSecondaryBoundsLocalTop(a5)
    move.l  #RecBounds(-16, 16, -24, 24), recPrimaryBoundsLocalTop(a5)
    move.b  #SolidFace_AllFacesFullResponse, recSolidSideMask(a5)
    move.b  #0x70, recRenderPriorityBucket(a5)
    move.w  #0x37D, recVitality(a5)
    move.w  #0x120, PinkyOrbit_PhaseTimer(a5)
    move.w  #0x160, recScreenX(a5)
    move.w  #0x80, recScreenY(a5)
    move.w  #0x80, PinkyOrbit_AnglePhase(a5)
    movea.w  #FixedRecordC9E0, a0
    move.w  #ObjectSelector_PinkyRoaderConditionalRetire, recType(a0)
    move.w  #GameVram_CommonActorTileBase, recTileAttributes(a0)
    move.w  #RecControl_RenderPacked|RecControl_TimedMapping, recRenderState(a0)
    move.l  #PinkyKeepAlive_TrailAnim, recMappingFrame(a0)
    move.w  #0x0, recMappingDescriptorOffset(a0)
    move.b  #0x74, recRenderPriorityBucket(a0)
    rts
PinkyRoaderSupport_OrbitingCompanion_WaitForApproachTimer:
    bsr.w  PinkyRoaderSupport_OrbitingCompanion_UpdateCompanionMirror
    subq.w  #0x1, PinkyOrbit_PhaseTimer(a5)
    bpl.opt  PinkyRoaderSupport_OrbitingCompanion_UpdateOrbitMotion
    addq.w  #0x4, PinkyOrbit_Phase(a5)
    movea.l  #PinkyRoaderSupport_OrbitingCompanion_PhaseTimerByDifficulty, a0
    move.w  DifficultySetting.w, d0
    move.w  (a0, d0.w), PinkyOrbit_PhaseTimer(a5)
    move.l  #0x0, recMotionX(a5)
    move.l  #0x0, recMotionY(a5)
    rts

/*
 * Lifecycle phase $04 countdown, read through DifficultySetting - the difficulty setting,
 * which is already a scaled word index.
 */
PinkyRoaderSupport_OrbitingCompanion_PhaseTimerByDifficulty:
    .2byte  0x0040,0x0030,0x0020,0x0018

PinkyRoaderSupport_OrbitingCompanion_UpdateOrbitMotion:
    move.w  PinkyOrbit_AnglePhase(a5), d0
    cmpi.w  #0x100, recScreenX(a5)
    bmi.opt  PinkyRoaderSupport_OrbitingCompanion_OrbitTargetAtLeftEdge
    cmpi.w  #0x160, recScreenX(a5)
    bpl.opt  PinkyRoaderSupport_OrbitingCompanion_OrbitTargetAtRightEdge
    cmpi.w  #0xB8, recScreenY(a5)
    bmi.opt  PinkyRoaderSupport_OrbitingCompanion_OrbitTargetAtUpperEdge
    cmpi.w  #0xE0, recScreenY(a5)
    bpl.opt  PinkyRoaderSupport_OrbitingCompanion_OrbitTargetAtLowerEdge
    add.w  PinkyOrbit_AngleStep(a5), d0
    move.w  SceneFrameCounter.w, d1
    andi.w  #0x7, d1
    bne.opt  PinkyRoaderSupport_OrbitingCompanion_ApplyOrbitPhase
    move.w  RandomState.w, d1
    andi.w  #0xE, d1
    addq.w  #0x2, d1
    btst  #0x7, RandomState_Byte1.w
    beq.opt  PinkyRoaderSupport_OrbitingCompanion_StoreRandomOrbitStep
    eori.w  #0xFFFF, d1
    addq.w  #0x1, d1
PinkyRoaderSupport_OrbitingCompanion_StoreRandomOrbitStep:
    move.w  d1, PinkyOrbit_AngleStep(a5)
PinkyRoaderSupport_OrbitingCompanion_ApplyOrbitPhase:
    andi.w  #TrigWave_OffsetMask, d0
    move.w  d0, PinkyOrbit_AnglePhase(a5)
    movea.l  #SineTable, a0
    movea.l  #CosineTable, a1
    move.w  (a0, d0.w), d1
    move.w  (a1, d0.w), d2
    ext.l  d1
    ext.l  d2
    asl.l  #0x2, d1
    asl.l  #0x4, d2
    move.l  d1, recMotionY(a5)
    move.l  d2, recMotionX(a5)
    rts
PinkyRoaderSupport_OrbitingCompanion_OrbitTargetAtLeftEdge:
    move.w  #0x0, d1
    sub.w  PinkyOrbit_AnglePhase(a5), d1
    bra.opt  PinkyRoaderSupport_OrbitingCompanion_AdjustOrbitPhaseTowardBounds
PinkyRoaderSupport_OrbitingCompanion_OrbitTargetAtRightEdge:
    move.w  #0x100, d1
    sub.w  PinkyOrbit_AnglePhase(a5), d1
    bra.opt  PinkyRoaderSupport_OrbitingCompanion_AdjustOrbitPhaseTowardBounds
PinkyRoaderSupport_OrbitingCompanion_OrbitTargetAtUpperEdge:
    move.w  #0x80, d1
    sub.w  PinkyOrbit_AnglePhase(a5), d1
    bra.opt  PinkyRoaderSupport_OrbitingCompanion_AdjustOrbitPhaseTowardBounds
PinkyRoaderSupport_OrbitingCompanion_OrbitTargetAtLowerEdge:
    move.w  #0x180, d1
    sub.w  PinkyOrbit_AnglePhase(a5), d1
PinkyRoaderSupport_OrbitingCompanion_AdjustOrbitPhaseTowardBounds:
    bmi.opt  PinkyRoaderSupport_OrbitingCompanion_OrbitPhaseDeltaNegative
    cmpi.w  #0x100, d1
    bpl.opt  PinkyRoaderSupport_OrbitingCompanion_RetreatOrbitPhase
PinkyRoaderSupport_OrbitingCompanion_AdvanceOrbitPhase:
    addq.w  #0x6, d0
    bra.opt  PinkyRoaderSupport_OrbitingCompanion_ApplyOrbitPhase
PinkyRoaderSupport_OrbitingCompanion_OrbitPhaseDeltaNegative:
    cmpi.w  #0xFF00, d1
    bmi.opt  PinkyRoaderSupport_OrbitingCompanion_AdvanceOrbitPhase
PinkyRoaderSupport_OrbitingCompanion_RetreatOrbitPhase:
    subq.w  #0x6, d0
    bra.opt  PinkyRoaderSupport_OrbitingCompanion_ApplyOrbitPhase
/* Lifecycle phase $08's timed child gate: while +$48 is in its active window and its low
 * nibble reaches zero, allocate a CE00 `$0410` child, set its +$48 timer to
 * $20, copy the controller position with an 8-pixel Y lift, and give it the
 * fixed upward motion. An expired +$48 returns to lifecycle phase $04 without spawning.
 */
PinkyRoaderSupport_OrbitingCompanion_SpawnHomingShots:
    bsr.w  PinkyRoaderSupport_OrbitingCompanion_UpdateCompanionMirror
    subq.w  #0x1, PinkyOrbit_PhaseTimer(a5)
    move.w  PinkyOrbit_PhaseTimer(a5), d0
    bmi.opt  PinkyRoaderSupport_OrbitingCompanion_SpawnHomingShots_Expired
    cmpi.w  #0x11, d0
    bpl.opt  PinkyRoaderSupport_OrbitingCompanion_SpawnHomingShots_Return
    andi.w  #0xF, d0
    bne.opt  PinkyRoaderSupport_OrbitingCompanion_SpawnHomingShots_Return
    jsr  FindFreeRecord_CE00.l
    bne.opt  PinkyRoaderSupport_OrbitingCompanion_SpawnHomingShots_Return
    move.w  #ObjectSelector_PinkyRoaderGroundHomingShot, recType(a0)
    move.w  #0x20, PinkyShot_TransTimer(a0)
    move.l  #-0x38000, recMotionY(a0)
    move.w  recScreenX(a5), recScreenX(a0)
    move.w  recScreenY(a5), recScreenY(a0)
    subq.w  #0x8, recScreenY(a0)
    tst.w  DifficultySetting.w
    beq.opt  PinkyRoaderSupport_OrbitingCompanion_SpawnHomingShots_Return
    btst  #PinkyOrbit_ShotDirRightBit, PinkyOrbit_DirFlags(a5)
    bne.opt  PinkyRoaderSupport_OrbitingCompanion_SpawnHomingShots_MoveRight
    move.l  #-0x14000, recMotionX(a0)
    rts
PinkyRoaderSupport_OrbitingCompanion_SpawnHomingShots_MoveRight:
    move.l  #0x14000, recMotionX(a0)
PinkyRoaderSupport_OrbitingCompanion_SpawnHomingShots_Return:
    rts
PinkyRoaderSupport_OrbitingCompanion_SpawnHomingShots_Expired:
    subq.w  #0x4, PinkyOrbit_Phase(a5)
    move.w  #0x100, PinkyOrbit_PhaseTimer(a5)
    rts
PinkyRoaderSupport_OrbitingCompanion_DropFallingRecords:
    bsr.w  PinkyRoaderSupport_OrbitingCompanion_UpdateCompanionMirror
    move.w  SceneFrameCounter.w, d0
    andi.w  #0x3, d0
    bne.opt  PinkyRoaderSupport_OrbitingCompanion_DropFallingRecords_Update
    jsr  FindFreeRecord_D400.l
    bne.opt  PinkyRoaderSupport_OrbitingCompanion_DropFallingRecords_Update
    move.w  #ObjectSelector_ScriptedAppearance, recType(a0)
    move.l  #AppearanceScript_BurstPal0Flicker, AppearanceRecord_ScriptCursor(a0)
    move.w  recScreenX(a5), recScreenX(a0)
    move.w  recScreenY(a5), recScreenY(a0)
    move.l  #-0xC000, recMotionY(a0)
PinkyRoaderSupport_OrbitingCompanion_DropFallingRecords_Update:
    addi.l  #0x4000, recMotionY(a5)
    cmpi.w  #0x140, recScreenY(a5)
    bmi.opt  PinkyRoaderSupport_OrbitingCompanion_DropFallingRecords_Continue
    move.w  #0x8C, recDamage(a5)
    move.b  #(1<<CollisionList1Bit), recCollisionMembership(a5)
    move.b  #CollisionPolicy_AttackTagMask, recCollisionPolicy(a5)
    move.l  #RecBounds(-64, 64, -64, 64), recSecondaryBoundsLocalTop(a5)
    move.w  #ObjectSelector_SevenChildBurstSetup, recType(a5)
    move.w  #PinkyOrbit_PhaseInit, PinkyOrbit_Phase(a5)
    move.l  #0x0, recMotionX(a5)
    move.l  #0x0, recMotionY(a5)
    move.w  #0x140, recScreenY(a5)
    move.w  #0xA, ScreenShakeXCountdown.w
PinkyRoaderSupport_OrbitingCompanion_DropFallingRecords_Continue:
    btst  #SceneFrame_4FrameToggleBit, SceneFrameCounter_LowByte.w
    bne.opt  PinkyRoaderSupport_OrbitingCompanion_DropFallingRecords_SetBlink
    bclr  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    rts
PinkyRoaderSupport_OrbitingCompanion_DropFallingRecords_SetBlink:
    bset  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    rts
PinkyRoaderSupport_OrbitingCompanion_FollowCompanionOnly:
    bra.w  PinkyRoaderSupport_OrbitingCompanion_UpdateCompanionMirror
PinkyRoaderSupport_OrbitingCompanion_UpdateCompanionMirror:
    movea.w  #FixedRecordC9E0, a0
    move.w  recScreenX(a5), recScreenX(a0)
    move.w  recScreenY(a5), recScreenY(a0)
    subi.w  #0x10, recScreenY(a0)
    move.w  SceneFrameCounter.w, d0
    andi.w  #0x1F, d0
    bne.opt  PinkyRoaderSupport_OrbitingCompanion_UpdateCompanionMirror_Return
    btst  #0x7, recMotionX(a5)
    beq.opt  PinkyRoaderSupport_OrbitingCompanion_UpdateCompanionMirror_EnableBlink
    bclr  #VDP_TileHFlipHighByteBit, recTileAttributes(a0)
    rts
PinkyRoaderSupport_OrbitingCompanion_UpdateCompanionMirror_EnableBlink:
    bset  #VDP_TileHFlipHighByteBit, recTileAttributes(a0)
PinkyRoaderSupport_OrbitingCompanion_UpdateCompanionMirror_Return:
    rts
/*
 * @input A5.l Stage 5 banner trigger; +06 table byte offset must be zero
 * @trash A0 D0
 * @preserve A1 A2 A3 A4 A5 A6 D1 D2 D3 D4 D5 D6 D7
 * @effect retires root; replaces banner cursor/mode/timer/mask
 * Only one pointer row is authored; no guard on other offsets. RAM only.
 * SP balanced; X retained, NZVC=0 from final mask WORD 8.
 */
PinkyRoaderSupport_BannerTrigger_Update:
    move.w  #RecControl_Retire, recRenderState(a5)
    movea.l  #PinkyRoaderSupport_BannerTrigger_BannerTextTable, a0
    move.w  PinkyBanner_TextOffset(a5), d0
    move.l  (a0, d0.w), BannerMessageListCursor.w
    move.w  #BannerMode_ShowUntilTimeout, BannerMode.w
    move.w  #0x60, BannerTimer.w
    move.w  #BannerTiming_Blink, BannerTimingMask.w
    rts

/*
 * The banner this type shows, selected by $6(a5).  Only offset $00 is
 * inside the table's own bounds, so only that entry is recoverable.
 */
PinkyRoaderSupport_BannerTrigger_BannerTextTable:
    .4byte  BannerText_DestroyThemAll /* offset $00 */

/*
 * @input A5.l companion shot; phase WORD 0/4/8/$C, birth timer/motion retained
 * @trash A0 A1 D0 D1 D2 D3 D4
 * @preserve A2 A3 A4 A5 A6 D5 D6 D7
 * @effect motion/collision, even-frame D400 trail births, sound or in-place
 *         paired radial emitter (nine pairs, angle 0, step $10)
 * Init gives vitality zero and a direct 2x2 sprite at common tiles $6A0..$6A3
 * (SharedSpaceflightEntryTiles_VRAMD180), but retains collision membership.
 * Fall checks any nonzero vitality, contact bit4 or solid terrain bit3 before
 * gravity. After two countdowns, aim ONCE: fixed Q14 target acceleration,
 * initial velocity points opposite it. Flight emits before its contact test;
 * no repeated player retargeting. Allocation failures do not delay the shot.
 * Birth fractions/private fields persist; no direct hardware/DMA writes.
 * SP balanced; CCR path-dependent, X/N/Z/V/C may change.
 */
PinkyRoaderSupport_GroundHomingShot_Update:
    movea.w  PinkyShot_Phase(a5), a0
    movea.l  PinkyRoaderSupport_GroundHomingShot_LifecyclePhaseTable(pc, a0.w), a0
    jmp  (a0)

/*
 * Longword lifecycle dispatch table, indexed by recState(a5).
 */
PinkyRoaderSupport_GroundHomingShot_LifecyclePhaseTable:
    .4byte  PinkyRoaderSupport_GroundHomingShot_InitializeGroundShot /* phase $00 */
    .4byte  PinkyRoaderSupport_GroundHomingShot_FallAndSettle /* phase $04 */
    .4byte  PinkyRoaderSupport_GroundHomingShot_AimAtPlayer /* phase $08 */
    .4byte  PinkyRoaderSupport_GroundHomingShot_HomingFlight /* phase $0C */

PinkyRoaderSupport_GroundHomingShot_InitializeGroundShot:
    addq.w  #0x4, PinkyShot_Phase(a5)
    move.w  #0x6A0|VDP_TilePalette3, recTileAttributes(a5)
    move.w  #SingleSprite_Size16x16, recSingleSpriteSizeAndLink(a5)
    move.w  #SingleSprite_Center16x16, recSingleSpriteXOffset(a5)
    move.w  #RecControl_RenderMovingCameraCulled, recRenderState(a5)
    move.w  #0x0, recVitality(a5)
    move.l  #RecBounds(-4, 4, -4, 4), recSecondaryBoundsLocalTop(a5)
    move.l  #RecBounds(-8, 8, -8, 8), recPrimaryBoundsLocalTop(a5)
    move.w  #0x5, recDamage(a5)
    rts
PinkyRoaderSupport_GroundHomingShot_FallAndSettle:
    bsr.w  PinkyRoaderSupport_GroundHomingShot_IsGroundContact
    bne.w  PinkyRoaderSupport_GroundHomingShot_ConvertToImpactEffect
    addi.l  #0x4000, recMotionY(a5)
    subq.w  #0x1, PinkyShot_TransTimer(a5)
    bpl.opt  PinkyRoaderSupport_GroundHomingShot_FallAndSettle_Return
    addq.w  #0x4, PinkyShot_Phase(a5)
    move.w  #0x10, PinkyShot_TransTimer(a5)
    move.l  #0x0, recMotionX(a5)
    move.l  #0x0, recMotionY(a5)
PinkyRoaderSupport_GroundHomingShot_FallAndSettle_Return:
    rts
PinkyRoaderSupport_GroundHomingShot_AimAtPlayer:
    subq.w  #0x1, PinkyShot_TransTimer(a5)
    bpl.opt  PinkyRoaderSupport_GroundHomingShot_AimAtPlayer_Return
    addq.w  #0x4, PinkyShot_Phase(a5)
    move.b  #(1<<CollisionList2Bit|1<<CollisionList3Bit), recCollisionMembership(a5)
    move.b  #CollisionPolicy_AttackTagMask, recCollisionPolicy(a5)
    jsr  PickTargetPlayerByFrameBit.l
    move.w  recScreenX(a0), d0
    move.w  recScreenY(a0), d1
    sub.w  recScreenX(a5), d0
    sub.w  recScreenY(a5), d1
    jsr  Angle_FromDeltaXY.l
    asr.w  #0x7, d2
    andi.w  #TrigWave_OffsetMask, d2
    movea.l  #SineTable, a0
    movea.l  #CosineTable, a1
    move.w  (a0, d2.w), d3
    move.w  (a1, d2.w), d4
    ext.l  d3
    ext.l  d4
    move.l  d3, PinkyShot_TargetAccelY(a5)
    move.l  d4, PinkyShot_TargetAccelX(a5)
    addi.w  #0x100, d2
    andi.w  #TrigWave_OffsetMask, d2
    move.w  (a0, d2.w), d3
    move.w  (a1, d2.w), d4
    ext.l  d3
    ext.l  d4
    asl.l  #0x4, d3
    asl.l  #0x4, d4
    move.l  d3, recMotionY(a5)
    move.l  d4, recMotionX(a5)
    move.b  #0xD4, d0
    jsr  SoundCommandQueue_Enqueue.l
PinkyRoaderSupport_GroundHomingShot_AimAtPlayer_Return:
    rts
PinkyRoaderSupport_GroundHomingShot_HomingFlight:
    bsr.opt  PinkyRoaderSupport_GroundHomingShot_SpawnTrailRecord
    bsr.opt  PinkyRoaderSupport_GroundHomingShot_IsGroundContact
    bne.opt  PinkyRoaderSupport_GroundHomingShot_ConvertToImpactEffect
    move.l  recMotionY(a5), d0
    add.l  PinkyShot_TargetAccelY(a5), d0
    move.l  d0, recMotionY(a5)
    move.l  recMotionX(a5), d0
    add.l  PinkyShot_TargetAccelX(a5), d0
    move.l  d0, recMotionX(a5)
    rts
PinkyRoaderSupport_GroundHomingShot_IsGroundContact:
    tst.w  recVitality(a5)
    bne.opt  PinkyRoaderSupport_GroundHomingShot_GroundContact_Return
    btst  #CollisionStatus_Damage3TargetBit, recCollisionStatus(a5)
    bne.opt  PinkyRoaderSupport_GroundHomingShot_GroundContact_Return
    move.w  recScreenX(a5), d0
    move.w  recScreenY(a5), d1
    jsr  MapCollision_QueryPoint.l
    beq.opt  PinkyRoaderSupport_GroundHomingShot_GroundContact_Return
    btst  #0x3, d2
PinkyRoaderSupport_GroundHomingShot_GroundContact_Return:
    rts
/* Live `$0410` emits a D400 `$0100` trail record on alternating frames. The
 * caller tests ground/vitality immediately after this helper; a hit takes the
 * parent to `PinkyRoaderSupport_GroundHomingShot_ConvertToImpactEffect`, retypes it to `$008C`, and resets phase/timer words
 * instead of disabling the record in place.
 */
PinkyRoaderSupport_GroundHomingShot_SpawnTrailRecord:
    btst  #SceneFrame_ParityBit, SceneFrameCounter_LowByte.w
    bne.opt  PinkyRoaderSupport_GroundHomingShot_SpawnTrailRecord_Return
    jsr  FindFreeRecord_D400.l
    bne.opt  PinkyRoaderSupport_GroundHomingShot_SpawnTrailRecord_Return
    move.w  #ObjectSelector_ScriptedAppearance, recType(a0)
    move.l  #AppearanceScript_SmokePuffPal3Fast, AppearanceRecord_ScriptCursor(a0)
    move.w  recScreenX(a5), recScreenX(a0)
    move.w  recScreenY(a5), recScreenY(a0)
PinkyRoaderSupport_GroundHomingShot_SpawnTrailRecord_Return:
    rts
PinkyRoaderSupport_GroundHomingShot_ConvertToImpactEffect:
    move.w  #ObjectSelector_PairedRadialEmitter, recType(a5)
    move.w  #PinkyShot_PhaseInit, PinkyShot_Phase(a5)
    move.w  #0x0, PairedRadialEmitter_AnglePhase(a5)
    move.w  #0x8, PairedRadialEmitter_LastChildIndex(a5)
    move.w  #0x10, PairedRadialEmitter_AngleStep(a5)
    move.b  #CollisionMembership_None, recCollisionMembership(a5)
    rts
/*
 * @input A5.l C980 fight root; lifecycle WORD 0..$4C stride four
 * @trash A0 A1 A2 A3 D0 D1 D2 D3 D4 D5 D6 D7
 * @preserve A4 A5 A6
 * @effect fixed C980..D4C0 / DE80..DFA0 records, trail/work-map/palette RAM,
 *         banner/camera/scene/shake/score state, command stream and DMA/sound queues
 * +04 lifecycle, +06 attack offset 0..$28 (defeat reuses it as an angle),
 * +4C gait offset 0..$28, +4E gait accumulator, +54/+56 arm angles,
 * +58 selected arm short handle, +5A boundary countdown / saved defeat facing.
 * +48/+4A are projected integer XY until defeat; +50/+52/+54 then become
 * fixed-slot birth cursor/countdown/selector-row offset. Tables are unchecked:
 * difficulty 0/2/4/6, rank 0..$E even, facing 0/2, zone 0/4/8/$C.
 * Init partially rewrites 30 C9E0..D4C0 slots, no blanket clearing of motion,
 * fractions, collision/private state or every projected coordinate. Phase0
 * skips defeat/palette; later negative vitality except $8573 forces phase $34,
 * BCD 68000 score, cleanup countdown 2, 18 appearance births then 12 emitters.
 * Walk -> camera -> attack -> 31-record projection integration -> arm mappings
 * is ordered. Trail buffers are shift arrays, not rings; no bounds/capacity
 * guards. All arithmetic wraps; most CMP branches test N only.
 * Tile uploads wait for banner and command completion. Body/facing/impact
 * submissions are map-block DMA, not tile graphics; caller supplies queue room.
 * No direct VDP write. PRNG sampled without advance. Root holds at phase $40
 * until DEE0's finale later writes phase $4C; that phase publishes stage clear.
 * SP balanced; CCR path-dependent, X/N/Z/V/C may change.
 */
PinkyRoader_Controller_Update:
    tst.w  PinkyRoader_LifecyclePhase(a5)
    beq.w  PinkyRoader_DispatchLifecyclePhase
    move.w  recVitality(a5), d0
    bpl.opt  PinkyRoader_UpdatePaletteAndDispatch
    cmpi.w  #0x8573, d0
    beq.opt  PinkyRoader_UpdatePaletteAndDispatch
    move.b  #CollisionMembership_None, recCollisionMembership(a5)
    move.w  #0x0, recVitality(a5)
    move.w  #PinkyRoader_Phase_EmitInitialSegmentWave, PinkyRoader_LifecyclePhase(a5)
    move.w  #RecControl_Hidden, recRenderState(a5)
    move.w  #0x2, ObjectPoolRetirementCountdown.w
    move.w  #FixedRecordC9E0, PinkyRoader_SegmentSpawnRecordCursor(a5)
    move.w  #0x0, PinkyRoader_SegmentSpawnTimer(a5)
    move.w  #0x180, PinkyRoader_DefeatEmissionAngle(a5)
    move.w  PinkyRoader_FacingFlag.w, PinkyRoader_FacingMode(a5)
    btst  #RecControl_RenderEnabledBit, PinkyRoader_CompanionRenderState.w
    beq.opt  PinkyRoader_BeginDefeatPresentation
    move.w  #ObjectSelector_PinkyRoaderAimFollower, PinkyRoader_CompanionRecord.w
    move.w  #RecControl_RenderMovingPacked, PinkyRoader_CompanionRenderState.w
    move.w  #0x40, (PinkyRoader_CompanionRecord+PinkyAimFol_Timer).w
    move.w  #0x180, (PinkyRoader_CompanionRecord+PinkyAimFol_Angle).w
PinkyRoader_BeginDefeatPresentation:
    move.l  #0x68000, d0 /* 68,000 pts (BCD) */
    jsr  AwardScore.l
    move.b  #Sound_FadeOut, d0
    jsr  SoundCommandQueue_Enqueue.l
    bsr.w  PinkyRoader_UploadBodyTiles_HeldFrame
    bra.opt  PinkyRoader_DispatchLifecyclePhase
PinkyRoader_UpdatePaletteAndDispatch:
    tst.w  PinkyRoader_PaletteFlashTimer.w
    bmi.opt  PinkyRoader_PaletteTimerMaintenanceDone
    subq.w  #0x1, PinkyRoader_PaletteFlashTimer.w
PinkyRoader_PaletteTimerMaintenanceDone:
    movea.l  #PinkyRoader_PaletteFlashBaseRow, a0
    btst  #CollisionStatus_Damage2SubjectBit, recCollisionStatus(a5)
    beq.opt  PinkyRoader_WriteNormalPalette
    tst.w  PinkyRoader_BodyPoseHoldTimer.w
    bpl.opt  PinkyRoader_ClampBrightPaletteTimer
    move.w  #0x8, PinkyRoader_BodyPoseHoldTimer.w
PinkyRoader_ClampBrightPaletteTimer:
    tst.w  PinkyRoader_PaletteFlashTimer.w
    bpl.opt  PinkyRoader_WriteNormalPalette
    move.w  #0x3, PinkyRoader_PaletteFlashTimer.w
    movea.l  #PinkyRoader_PaletteFlashBrightRow, a0
PinkyRoader_WriteNormalPalette:
    movea.w  #CurrentPaletteBuffer+2, a1
    movea.w  #TargetPaletteBuffer+2, a2
    moveq  #3, d7
PinkyRoader_PaletteCopyLoop:
    move.w  (a0), (a1)+
    move.w  (a0)+, (a2)+
    dbra  d7, PinkyRoader_PaletteCopyLoop
PinkyRoader_DispatchLifecyclePhase:
    movea.w  PinkyRoader_LifecyclePhase(a5), a0
    movea.l  PinkyRoader_LifecyclePhaseTable(pc, a0.w), a0
    jmp  (a0)

/*
 * Longword lifecycle dispatch table, indexed by recState(a5).
 */
PinkyRoader_LifecyclePhaseTable:
    /* Entry slice: tile command setup -> arena drop -> arm sweep -> fight. */
    .4byte  PinkyRoader_InitializeFightPresentationAndArmChain /* phase $00 */
    .4byte  PinkyRoader_WaitForFightTileUploads /* phase $04 */
    .4byte  PinkyRoader_BeginArenaDrop /* phase $08 */
    .4byte  PinkyRoader_AccelerateIntoArena /* phase $0C */
    .4byte  PinkyRoader_DescendAndEnableHitboxes /* phase $10 */
    .4byte  PinkyRoader_LandAndTriggerScreenShake /* phase $14 */
    .4byte  PinkyRoader_SweepArmsAndEmitDebris /* phase $18 */
    .4byte  PinkyRoader_ActivateFightAndClearTileMask /* phase $1C */
    .4byte  PinkyRoader_RunWalkAttackAndArmChain /* phase $20 */
    .4byte  PinkyRoader_ExitArenaDrop /* phase $24 */
    .4byte  PinkyRoader_RiseAfterExit /* phase $28 */
    .4byte  PinkyRoader_RecoverFromExit /* phase $2C */
    .4byte  PinkyRoader_WaitForNextFightCycle /* phase $30 */
    .4byte  PinkyRoader_EmitInitialSegmentWave /* phase $34: defeat appearances */
    .4byte  PinkyRoader_EmitFollowupSegmentWave /* phase $38: defeat emitters */
    .4byte  PinkyRoader_FallAndBeginCompanionFinale /* phase $3C */
    .4byte  PinkyRoader_HoldForCompanionFinale /* phase $40 */
    .4byte  PinkyRoader_PublishStageClearRequest /* phase $44: publish shared request */
    .4byte  PinkyRoader_PublishStageClearRequest /* phase $48: publish shared request */
    .4byte  PinkyRoader_PublishStageClearRequest /* phase $4C: publish shared request */

/*
 * @developer_asset assets/source/palettes/standalone/pinky_roader_flash_palette_rows.json $059434 $059444
 * Four packed 0RGB words written to both the live palette at $FFFFE302
 * and the target at $FFFFE382, so the change takes effect the same frame.
 * Collision bit5 can select the bright row only when the decremented palette
 * cooldown is negative; seed 3, but following countdown frames use the base row.
 */
PinkyRoader_PaletteFlashBaseRow:
    .incbin "../../../assets/generated/palettes/pinky_roader_flash_palette_rows.bin",0x0,0x8

PinkyRoader_PaletteFlashBrightRow:
    .incbin "../../../assets/generated/palettes/pinky_roader_flash_palette_rows.bin",0x8,0x8

PinkyRoader_InitializeFightPresentationAndArmChain:
    /* Lifecycle phase $00 seeds the pre-fight presentation: the boss keeps the
     * negative vitality sentinel while its hidden segment pool, visible arm
     * records, companion records, and tile stream are prepared. Root +06,
     * palette cooldown, fixed-slot motion/fractions and unseeded projections
     * persist; the placement's attack offset zero is part of the entry domain. */
    addq.w  #0x4, PinkyRoader_LifecyclePhase(a5)
    move.w  #BannerMode_WarningBegin, BannerMode.w
    move.l  #BannerMessageList_PinkyRoader, BannerMessageListCursor.w
    move.w  #0x100, SceneCamera_PlaneB_X.w
    move.w  #0x0, SceneCamera_PlaneB_Y.w
    move.l  #0x0, SceneCamera_PlaneB_VelocityX.w
    move.l  #0x0, SceneCamera_PlaneB_VelocityY.w
    move.w  #0x0, PinkyRoader_PositionZone.w
    move.w  #0x0, PinkyRoader_FacingFlag.w
    move.w  #0x0, PinkyRoader_DesiredFacing.w
    move.w  #0xFFFF, PinkyRoader_BodyPoseHoldTimer.w
    move.w  #0x0, PinkyRoader_PoseCycleCounter.w
    move.w  #0x0, PinkyRoader_TiltCounter.w
    move.w  #RecControl_ApplyMotionX|RecControl_ApplyMotionY|RecControl_CameraLinked, recRenderState(a5)
    move.l  #RecBounds(-24, 55, -40, 40), recPrimaryBoundsLocalTop(a5)
    move.w  #0x8573, recVitality(a5)
    move.w  #PinkyRoader_Walk_Phase_SelectNextPattern, PinkyRoader_WalkPatternPhase(a5)
    move.w  #0xC0, PinkyRoader_LeftArmSweepAngle(a5)
    move.w  #0x40, PinkyRoader_RightArmAngle(a5)
    move.w  #0xD0A0, PinkyRoader_ActiveArmChainRecord(a5)
    movea.w  #FixedRecordC9E0, a0
    move.w  #0x80, d6
    move.w  #0x1D, d7
    moveq  #0, d0
PinkyRoader_HiddenSegmentInitializationLoop:
    bsr.w  PinkyRoader_InitializeHiddenSegmentRecord
    lea.l  ObjectRecordSize(a0), a0
    dbra  d7, PinkyRoader_HiddenSegmentInitializationLoop
    move.b  #0xB0, d0
    move.b  d0, PinkyRoader_LeftArmRenderPriority.w
    move.b  d0, PinkyRoader_RightArmRenderPriority.w
    move.b  #0xAC, d0
    move.b  d0, PinkyRoader_SegmentRecord0RenderPriority.w
    move.b  d0, PinkyRoader_SegmentRecord1RenderPriority.w
    move.b  d0, PinkyRoader_SegmentRecord2RenderPriority.w
    move.b  d0, PinkyRoader_SegmentRecord3RenderPriority.w
    move.b  d0, PinkyRoader_SegmentRecord4RenderPriority.w
    move.b  d0, PinkyRoader_SegmentRecord5RenderPriority.w
    move.w  #0x8000, d0
    or.w  d0, PinkyRoader_SegmentRecord0RenderState.w
    or.w  d0, PinkyRoader_SegmentRecord1RenderState.w
    or.w  d0, PinkyRoader_SegmentRecord2RenderState.w
    or.w  d0, PinkyRoader_SegmentRecord3RenderState.w
    or.w  d0, PinkyRoader_SegmentRecord4RenderState.w
    or.w  d0, PinkyRoader_SegmentRecord5RenderState.w
    move.w  #0x4, d0
    movea.w  #PinkyRoader_LeftArmBaseRecord, a0
    bsr.w  PinkyRoader_InitializeVisibleSegmentRecord
    ori.w  #VDP_TileHFlip, recTileAttributes(a0)
    movea.w  #PinkyRoader_RightArmBaseRecord, a0
    bsr.w  PinkyRoader_InitializeVisibleSegmentRecord
    move.w  #0x6, d0
    movea.w  #PinkyRoader_LeftArmInnerRecord, a0
    bsr.w  PinkyRoader_InitializeVisibleSegmentRecord
    ori.w  #VDP_TileHFlip, recTileAttributes(a0)
    movea.w  #PinkyRoader_RightArmInnerRecord, a0
    bsr.w  PinkyRoader_InitializeVisibleSegmentRecord
    movea.w  #PinkyRoader_LeftArmRecord, a0
    bsr.w  PinkyRoader_InitArmRecord
    movea.w  #PinkyRoader_RightArmRecord, a0
    bsr.w  PinkyRoader_InitArmRecord
    ori.w  #VDP_TileHFlip, recTileAttributes(a0)
    movea.w  #PinkyRoader_CompanionShadowRecord, a0
    move.w  #ObjectSelector_InactiveRecord, recType(a0)
    move.w  #Pinky_CompTileBase, recTileAttributes(a0)
    move.w  #RecControl_PackedMapping, recRenderState(a0)
    move.l  #PinkyRoader_CompanionVisibleMappingFrame, recMappingFrame(a0)
    move.b  #0xC0, recRenderPriorityBucket(a0)
    move.w  #0x0, PinkyShadow_VertOff.w
    movea.w  #PinkyRoader_CompanionMirrorRecord, a0
    move.w  #ObjectSelector_InactiveRecord, recType(a0)
    move.w  #RecControl_RenderEnabled, recRenderState(a0)
    move.w  #0x687|VDP_TilePalette3, recTileAttributes(a0)
    move.b  #0xBC, recRenderPriorityBucket(a0)
    bsr.w  PinkyRoader_RaiseFightTilePriorityBits
    movea.l  #PinkyRoader_FightTileUploadCommandList, a0
    movem.l  a5, -(a7)
    jsr  CommandStream_Setup.l
    movem.l  (a7)+, a5
    bsr.w  PinkyRoader_UploadBodyTiles_AlternatingFrame_FacingZero
    bra.w  PinkyRoader_UploadFacingTiles_FacingZero
PinkyRoader_WaitForFightTileUploads:
    /* Lifecycle phase $04 leaves the arena entry suspended until both the banner and
     * command-stream interpreter have released their busy flags. */
    cmpi.w  #BannerMode_Idle, BannerMode.w
    bne.opt  PinkyRoader_FightTileUploadStillBusy
    move.w  CommandInterpreterControl.w, d0
    bne.opt  PinkyRoader_FightTileUploadStillBusy
    addq.w  #0x4, PinkyRoader_LifecyclePhase(a5)
    move.w  #0x28, (CurrentPaletteBuffer+0x52).w
    move.w  #0x28, (TargetPaletteBuffer+0x52).w
    move.w  #0xCA4, (CurrentPaletteBuffer+0x54).w
    move.w  #0xCA4, (TargetPaletteBuffer+0x54).w
    move.w  #0x620, (CurrentPaletteBuffer+0x56).w
    move.w  #0x620, (TargetPaletteBuffer+0x56).w
PinkyRoader_FightTileUploadStillBusy:
    rts

/*
 * Handed to CommandStream_Setup when the fight starts: three 4bpp tile
 * uploads, then the terminator.
 */
PinkyRoader_FightTileUploadCommandList:
/*
 * decode 4bpp tiles to VRAM; 127 tiles / 4064 packed bytes
 * source $0ECBA6, destination VRAM $2E00
 */
    .2byte  CommandOpcode_BitstreamToVram
    .4byte  PinkyRoader_FightTiles_VRAM2E00
    .2byte  0x2E00
/*
 * decode 4bpp tiles to VRAM; 153 tiles / 4896 packed bytes
 * source $0ED534, destination VRAM $6000
 */
    .2byte  CommandOpcode_BitstreamToVram
    .4byte  PinkyRoader_FightTiles_VRAM6000
    .2byte  0x6000
/*
 * decode 4bpp tiles to VRAM; 168 tiles / 5376 packed bytes
 * source $0F0466, destination VRAM $7320
 */
    .2byte  CommandOpcode_BitstreamToVram
    .4byte  SharedOpeningStoryPinkyRoaderTiles
    .2byte  0x7320
    .2byte  CommandList_End

PinkyRoader_BeginArenaDrop:
    /* Launch upward at VY=-3 with VX=1/16. Positive Y points down. */
    move.l  #-0x30000, recMotionY(a5)
    move.l  #0x1000, recMotionX(a5)
    addq.w  #0x4, PinkyRoader_LifecyclePhase(a5)
    rts
PinkyRoader_AccelerateIntoArena:
    /* VY += 1/16 until >=2.5, then launch upward again at -6 with VX=3.
     * This threshold is velocity, not a measured body/landing height. */
    addi.l  #0x1000, recMotionY(a5)
    bmi.opt  PinkyRoader_ArenaDropMotionPending
    cmpi.l  #0x28000, recMotionY(a5)
    bmi.opt  PinkyRoader_ArenaDropMotionPending
    move.l  #-0x60000, recMotionY(a5)
    move.l  #0x30000, recMotionX(a5)
    addq.w  #0x4, PinkyRoader_LifecyclePhase(a5)
PinkyRoader_ArenaDropMotionPending:
    bra.w  PinkyRoader_UpdateEntryArmChain
PinkyRoader_DescendAndEnableHitboxes:
    /* VY +=1/8; when nonnegative, publish root/arm memberships and solid masks.
     * The entry sentinel still prevents vitality defeat; no Y threshold here. */
    bsr.w  PinkyRoader_TiltTowardsOne
    bsr.w  PinkyRoader_SweepAnglesForward
    addi.l  #0x2000, recMotionY(a5)
    bmi.opt  PinkyRoader_DescendMotionPending
    addq.w  #0x4, PinkyRoader_LifecyclePhase(a5)
    move.b  #(1<<CollisionList2Bit|1<<CollisionList5Bit), recCollisionMembership(a5)
    move.b  #(1<<CollisionList2Bit|1<<CollisionList5Bit), PinkyRoader_LeftArmCollisionMembership.w
    move.b  #(1<<CollisionList2Bit|1<<CollisionList5Bit), PinkyRoader_RightArmCollisionMembership.w
    move.b  #SolidFace_AllFacesFullResponse, recSolidSideMask(a5)
    move.b  #SolidFace_AllFacesFullResponse, PinkyRoader_LeftArmSolidSideMask.w
    move.b  #SolidFace_AllFacesFullResponse, PinkyRoader_RightArmSolidSideMask.w
    move.l  #RecBounds(-20, 44, -40, 40), recSecondaryBoundsLocalTop(a5)
PinkyRoader_DescendMotionPending:
    bra.w  PinkyRoader_UpdateEntryArmChain
PinkyRoader_LandAndTriggerScreenShake:
    /* VY +=1/8 until >=6.875; emit impact/shake, freeze VY and set arm Y=$144.
     * Body Y is not clamped by this phase. */
    bsr.w  PinkyRoader_TiltTowardsFloor
    bsr.w  PinkyRoader_LowerCompanion
    bsr.w  PinkyRoader_PlaceCompanions
    bsr.w  PinkyRoader_SweepAnglesForward
    addi.l  #0x2000, recMotionY(a5)
    bmi.opt  PinkyRoader_LandingMotionPending
    cmpi.l  #0x6E000, recMotionY(a5)
    bmi.opt  PinkyRoader_LandingMotionPending
    move.b  #0xA0, d0
    jsr  SoundCommandQueue_Enqueue.l
    addq.w  #0x4, PinkyRoader_LifecyclePhase(a5)
    move.w  #0x10, ScreenShakeXCountdown.w
    move.w  #0x10, ScreenShakeYCountdown.w
    move.l  #0x0, recMotionY(a5)
    move.w  #0x144, PinkyRoader_LeftArmScreenY.w
    move.w  #0x144, PinkyRoader_RightArmScreenY.w
PinkyRoader_LandingMotionPending:
    bra.w  PinkyRoader_UpdateEntryArmChain
PinkyRoader_SweepArmsAndEmitDebris:
    /* Lifecycle phase $18 sweeps both arms back toward the neutral pose while the
     * motion vector is damped and debris records are emitted on cadence. */
    bsr.w  PinkyRoader_TiltTowardsMinusOne
    bsr.w  PinkyRoader_LowerCompanion
    bsr.w  PinkyRoader_PlaceCompanions
    move.w  #0x144, PinkyRoader_LeftArmScreenY.w
    move.w  #0x144, PinkyRoader_RightArmScreenY.w
    bsr.w  PinkyRoader_SpawnDebris
    cmpi.l  #0x0, recMotionX(a5)
    beq.opt  PinkyRoader_ArmSweepAngleStep
    subi.l  #0x1000, recMotionX(a5)
PinkyRoader_ArmSweepAngleStep:
    subq.w  #0x2, PinkyRoader_LeftArmSweepAngle(a5)
    andi.w  #TrigWave_OffsetMask, PinkyRoader_LeftArmSweepAngle(a5)
    addq.w  #0x2, PinkyRoader_RightArmAngle(a5)
    andi.w  #0x1FE, PinkyRoader_RightArmAngle(a5)
    cmpi.w  #0xC0, PinkyRoader_LeftArmSweepAngle(a5)
    bne.opt  PinkyRoader_ArmSweepInProgress
    addq.w  #0x4, PinkyRoader_LifecyclePhase(a5)
    move.w  #0x40, PinkyRoader_EntryTransitionCountdown(a5)
PinkyRoader_ArmSweepInProgress:
    bra.w  PinkyRoader_UpdatePairedArmChain
PinkyRoader_ActivateFightAndClearTileMask:
    /* Lifecycle phase $1C counts down the final presentation hold, clears the temporary
     * tile-priority mask, restores normal rendering, and enables vitality. */
    bsr.w  PinkyRoader_TiltTowardsMinusOne
    bsr.w  PinkyRoader_LowerCompanion
    bsr.w  PinkyRoader_PlaceCompanions
    subq.w  #0x1, PinkyRoader_EntryTransitionCountdown(a5)
    bpl.opt  PinkyRoader_FightActivationCountdownActive
    move.w  #RecControl_Retire, PinkyRoader_CompanionMirrorRenderState.w
    addq.w  #0x4, PinkyRoader_LifecyclePhase(a5)
    move.w  #RecControl_Hidden, recRenderState(a5)
    move.w  #0x0, PinkyRoader_WalkAnglePhase(a5)
    move.w  #0x400, PinkyRoader_FacingMode(a5)
    move.w  #0xC0, PinkyRoader_LeftArmSweepAngle(a5)
    move.w  #0x40, PinkyRoader_RightArmAngle(a5)
    move.w  #0xC80, recVitality(a5)
    move.w  #BannerMode_BossBarBegin, BannerMode.w
    move.w  #FixedRecordC980, BannerBossRecord.w
    bsr.opt  PinkyRoader_ClearFightTilePriorityBits
PinkyRoader_FightActivationCountdownActive:
    bsr.w  PinkyRoader_WriteCameraTarget
    bsr.w  PinkyRoader_UpdateArmSegmentAnchors
    move.w  #0x1E, d7
    bsr.w  PinkyRoader_IntegrateActiveArmChain
    bra.w  PinkyRoader_SelectArmMappingsByDepth
PinkyRoader_UpdateEntryArmChain:
    bsr.w  PinkyRoader_WriteCameraTarget
    bsr.w  PinkyRoader_UpdateArmSegmentAnchors
    movea.w  #FixedRecordC980, a0
    move.w  #0x1E, d7
    bsr.w  PinkyRoader_IntegrateChainFromRecord
    bra.w  PinkyRoader_SelectArmMappingsByDepth
PinkyRoader_ClearFightTilePriorityBits:
    /* Clear 11x16 foreground attributes and append 11x4 DMA row records.
     * Plane-A submissions also update its expanded RAM shadow; no guard. */
    movea.l  #PinkyRoader_FightTileShadowBlockTable, a1
    move.w  #VDP_TilePriorityClearMask, d0
    move.w  #0xA, d6
PinkyRoader_ClearTileShadowBlockLoop:
    movea.l  (a1)+, a0
    move.w  #0xF, d7
PinkyRoader_ClearTileShadowWordsLoop:
    and.w  d0, (a0)+
    dbra  d7, PinkyRoader_ClearTileShadowWordsLoop
    dbra  d6, PinkyRoader_ClearTileShadowBlockLoop
    move.w  #GameVram_PlaneA+0x30, d1
    move.l  #SceneMap_ForegroundMetatileDefinitions+0x1DE0, d0
    jsr  VdpDmaQueue_Append4x4BlockWithShadow.l
    move.w  #GameVram_PlaneA+0x38, d1
    move.l  #SceneMap_ForegroundMetatileDefinitions+0x1E00, d0
    jsr  VdpDmaQueue_Append4x4BlockWithShadow.l
    move.w  #GameVram_PlaneA+0x230, d1
    move.l  #SceneMap_ForegroundMetatileDefinitions+0x1E20, d0
    jsr  VdpDmaQueue_Append4x4BlockWithShadow.l
    move.w  #GameVram_PlaneA+0x238, d1
    move.l  #SceneMap_ForegroundMetatileDefinitions+0x1E40, d0
    jsr  VdpDmaQueue_Append4x4BlockWithShadow.l
    move.w  #GameVram_PlaneA+0x240, d1
    move.l  #SceneMap_ForegroundMetatileDefinitions+0x1E60, d0
    jsr  VdpDmaQueue_Append4x4BlockWithShadow.l
    move.w  #GameVram_PlaneA+0x430, d1
    move.l  #SceneMap_ForegroundMetatileDefinitions+0x1F20, d0
    jsr  VdpDmaQueue_Append4x4BlockWithShadow.l
    move.w  #GameVram_PlaneA+0x438, d1
    move.l  #SceneMap_ForegroundMetatileDefinitions+0x1F40, d0
    jsr  VdpDmaQueue_Append4x4BlockWithShadow.l
    move.w  #GameVram_PlaneA+0x440, d1
    move.l  #SceneMap_ForegroundMetatileDefinitions+0x1F60, d0
    jsr  VdpDmaQueue_Append4x4BlockWithShadow.l
    move.w  #GameVram_PlaneA+0x630, d1
    move.l  #SceneMap_ForegroundMetatileDefinitions+0xE0, d0
    jsr  VdpDmaQueue_Append4x4BlockWithShadow.l
    move.w  #GameVram_PlaneA+0x638, d1
    move.l  #SceneMap_ForegroundMetatileDefinitions+0x100, d0
    jsr  VdpDmaQueue_Append4x4BlockWithShadow.l
    move.w  #GameVram_PlaneA+0x640, d1
    move.l  #SceneMap_ForegroundMetatileDefinitions+0x120, d0
    jsr  VdpDmaQueue_Append4x4BlockWithShadow.l
    rts

/*
 * Eleven foreground metatile blocks; PinkyRoader_ClearFightTilePriorityBits walks
 * this list and clears bit 15 of the first sixteen words of each.
 */
PinkyRoader_FightTileShadowBlockTable:
    .4byte  SceneMap_ForegroundMetatileDefinitions+0x1DE0
    .4byte  SceneMap_ForegroundMetatileDefinitions+0x1E00
    .4byte  SceneMap_ForegroundMetatileDefinitions+0x1E20
    .4byte  SceneMap_ForegroundMetatileDefinitions+0x1E40
    .4byte  SceneMap_ForegroundMetatileDefinitions+0x1E60
    .4byte  SceneMap_ForegroundMetatileDefinitions+0x1F20
    .4byte  SceneMap_ForegroundMetatileDefinitions+0x1F40
    .4byte  SceneMap_ForegroundMetatileDefinitions+0x1F60
    .4byte  SceneMap_ForegroundMetatileDefinitions+0xE0
    .4byte  SceneMap_ForegroundMetatileDefinitions+0x100
    .4byte  SceneMap_ForegroundMetatileDefinitions+0x120

PinkyRoader_RunWalkAttackAndArmChain:
    /* Lifecycle phase $20 is the active fight frame: walk and attack dispatches run
     * before the camera and arm-chain integration publish the next pose. */
    bsr.w  PinkyRoader_LowerCompanion_CheckNegativeOffset
    bsr.w  PinkyRoader_UploadFacingTiles
    bsr.w  PinkyRoader_UploadBodyTiles
    bsr.w  PinkyRoader_DispatchWalkPhase
    bsr.w  PinkyRoader_WriteCameraTarget
    bsr.w  PinkyRoader_DispatchAttack
    bsr.w  PinkyRoader_UpdateArmSegmentAnchors
    move.w  #0x1E, d7
    bsr.w  PinkyRoader_IntegrateActiveArmChain
    bra.w  PinkyRoader_SelectArmMappingsByDepth
PinkyRoader_ExitArenaDrop:
    /* Lifecycle phase $24 reverses the entry sweep and launches the body out of the
     * arena; the horizontal sign selects the side of the exit arc. */
    bsr.w  PinkyRoader_TiltTowardsFloor
    bsr.w  PinkyRoader_LowerCompanion
    bsr.w  PinkyRoader_UploadBodyTiles
    addq.w  #0x2, PinkyRoader_LeftArmSweepAngle(a5)
    andi.w  #TrigWave_OffsetMask, PinkyRoader_LeftArmSweepAngle(a5)
    subq.w  #0x2, PinkyRoader_RightArmAngle(a5)
    andi.w  #0x1FE, PinkyRoader_RightArmAngle(a5)
    cmpi.w  #0x160, PinkyRoader_LeftArmSweepAngle(a5)
    bne.w  PinkyRoader_UpdatePairedArmChain
    addq.w  #0x4, PinkyRoader_LifecyclePhase(a5)
    move.w  #RecControl_ApplyMotionX|RecControl_ApplyMotionY, recRenderState(a5)
    move.l  #-0x48000, recMotionY(a5)
    cmpi.w  #0x120, recScreenX(a5)
    bmi.opt  PinkyRoader_ExitHorizontalVelocityRight
    move.l  #-0x22000, recMotionX(a5)
    rts
PinkyRoader_ExitHorizontalVelocityRight:
    move.l  #0x22000, recMotionX(a5)
    rts
PinkyRoader_RiseAfterExit:
    /* Lifecycle phase $28 follows the exit arc through its apex and landing-side arm
     * pose, reusing the anchored chain renderer until the body settles. */
    bsr.w  PinkyRoader_LowerCompanion
    bsr.w  PinkyRoader_UploadBodyTiles
    addi.l  #0x2000, recMotionY(a5)
    bpl.opt  PinkyRoader_ExitDescentPhase
    bsr.w  PinkyRoader_TiltTowardsOne
    cmpi.w  #0xC0, PinkyRoader_LeftArmSweepAngle(a5)
    beq.w  PinkyRoader_UpdateAnchoredArmChain
    subq.w  #0x4, PinkyRoader_LeftArmSweepAngle(a5)
    andi.w  #TrigWave_OffsetMask, PinkyRoader_LeftArmSweepAngle(a5)
    addq.w  #0x4, PinkyRoader_RightArmAngle(a5)
    andi.w  #0x1FE, PinkyRoader_RightArmAngle(a5)
    bra.w  PinkyRoader_UpdateAnchoredArmChain
PinkyRoader_ExitDescentPhase:
    bsr.w  PinkyRoader_TiltTowardsFloor
    bsr.w  PinkyRoader_SweepAnglesForward
    cmpi.w  #0x140, PinkyRoader_RightArmScreenY.w
    bmi.w  PinkyRoader_UpdateAnchoredArmChain
    move.b  #0xA0, d0
    jsr  SoundCommandQueue_Enqueue.l
    move.w  #0x144, PinkyRoader_LeftArmScreenY.w
    move.w  #0x144, PinkyRoader_RightArmScreenY.w
    addq.w  #0x4, PinkyRoader_LifecyclePhase(a5)
    move.w  #0x10, ScreenShakeXCountdown.w
    move.w  #0x10, ScreenShakeYCountdown.w
    move.l  #0x0, recMotionY(a5)
    bra.opt  PinkyRoader_UpdatePairedArmChain
PinkyRoader_RecoverFromExit:
    /* Lifecycle phase $2C damps horizontal drift, emits the exit debris cadence, and
     * returns the arms to the neutral sweep before the next-cycle hold. */
    bsr.w  PinkyRoader_TiltTowardsMinusOne
    bsr.w  PinkyRoader_LowerCompanion
    bsr.w  PinkyRoader_UploadBodyTiles
    bsr.w  PinkyRoader_SpawnDebris
    cmpi.l  #0x0, recMotionX(a5)
    beq.opt  PinkyRoader_RecoverExitArmSweepStep
    bmi.opt  PinkyRoader_RecoverExitMotionTowardZero
    subi.l  #0x1000, recMotionX(a5)
    bra.opt  PinkyRoader_RecoverExitArmSweepStep
PinkyRoader_RecoverExitMotionTowardZero:
    addi.l  #0x1000, recMotionX(a5)
PinkyRoader_RecoverExitArmSweepStep:
    subq.w  #0x2, PinkyRoader_LeftArmSweepAngle(a5)
    andi.w  #TrigWave_OffsetMask, PinkyRoader_LeftArmSweepAngle(a5)
    addq.w  #0x2, PinkyRoader_RightArmAngle(a5)
    andi.w  #0x1FE, PinkyRoader_RightArmAngle(a5)
    cmpi.w  #0xC0, PinkyRoader_LeftArmSweepAngle(a5)
    bne.opt  PinkyRoader_RecoverExitArmSweepInProgress
    addq.w  #0x4, PinkyRoader_LifecyclePhase(a5)
    move.w  #0x40, PinkyRoader_EntryTransitionCountdown(a5)
PinkyRoader_RecoverExitArmSweepInProgress:
    bra.opt  PinkyRoader_UpdatePairedArmChain
PinkyRoader_WaitForNextFightCycle:
    /* Lifecycle phase $30 holds the completed exit pose, then re-enters the active
     * fight dispatcher with the default walk pattern. */
    bsr.w  PinkyRoader_TiltTowardsMinusOne
    bsr.w  PinkyRoader_LowerCompanion
    bsr.w  PinkyRoader_UploadBodyTiles
    subq.w  #0x1, PinkyRoader_EntryTransitionCountdown(a5)
    bpl.opt  PinkyRoader_NextFightCycleCountdownActive
    move.w  #Pinky_PhaseActiveFight, PinkyRoader_LifecyclePhase(a5)
    move.w  #0xFFFF, PinkyRoader_FacingMode(a5)
    move.w  #PinkyRoader_Walk_Phase_SelectNextPattern, PinkyRoader_WalkPatternPhase(a5)
PinkyRoader_NextFightCycleCountdownActive:
    rts
PinkyRoader_UpdatePairedArmChain:
    bsr.w  PinkyRoader_WriteCameraTarget
    bsr.w  PinkyRoader_DispatchAttack
    bsr.w  PinkyRoader_UpdateArmSegmentAnchors
    movea.w  #FixedRecordC980, a0
    movea.w  #PinkyRoader_RightArmRecord, a1
    move.w  #0x1E, d7
    bsr.w  PinkyRoader_IntegrateChainFromPair
    bra.w  PinkyRoader_SelectArmMappingsByDepth
PinkyRoader_UpdateAnchoredArmChain:
    bsr.w  PinkyRoader_WriteCameraTarget
    bsr.w  PinkyRoader_DispatchAttack
    bsr.w  PinkyRoader_UpdateArmSegmentAnchors
    movea.w  #FixedRecordC980, a0
    move.w  #0x1E, d7
    bsr.w  PinkyRoader_IntegrateChainFromRecord
    bra.w  PinkyRoader_SelectArmMappingsByDepth
PinkyRoader_EmitInitialSegmentWave:
    /* Defeat wave: 18 C9E0..D040 appearances, first birth immediately then
     * every five calls. Phase $38 resumes at D0A0, not D100. */
    bsr.w  PinkyRoader_TintOnPulse
    bsr.w  PinkyRoader_RaiseCompanion
    subq.w  #0x1, PinkyRoader_SegmentSpawnTimer(a5)
    bpl.opt  PinkyRoader_FirstSegmentWavePending
    move.w  #0x4, PinkyRoader_SegmentSpawnTimer(a5)
    bsr.w  PinkyRoader_SpawnWaveAppearance
    addi.w  #0x60, PinkyRoader_SegmentSpawnRecordCursor(a5)
    cmpi.w  #0xD0A0, PinkyRoader_SegmentSpawnRecordCursor(a5)
    bmi.opt  PinkyRoader_FirstSegmentWavePending
    move.w  #RecControl_Hidden, PinkyRoader_CompanionShadowRenderState.w
    addq.w  #0x4, PinkyRoader_LifecyclePhase(a5)
    move.w  #0xD0A0, PinkyRoader_SegmentSpawnRecordCursor(a5)
    move.w  #0x8, PinkyRoader_SegmentSpawnTimer(a5)
    move.w  #0x0, PinkyRoader_SpawnPatternCursor(a5)
PinkyRoader_FirstSegmentWavePending:
    rts
PinkyRoader_EmitFollowupSegmentWave:
    /* Twelve D0A0..D4C0 selectors: first after nine calls, then every 17.
     * End writes only the INTEGER VY=-1, retaining its fraction. */
    bsr.w  PinkyRoader_TintOnPulse
    subq.w  #0x1, PinkyRoader_SegmentSpawnTimer(a5)
    bpl.opt  PinkyRoader_FollowupSegmentWavePending
    move.w  #0x10, PinkyRoader_SegmentSpawnTimer(a5)
    bsr.w  PinkyRoader_InitializeNextSegmentRecord
    addi.w  #0x60, PinkyRoader_SegmentSpawnRecordCursor(a5)
    cmpi.w  #0xD520, PinkyRoader_SegmentSpawnRecordCursor(a5)
    bmi.opt  PinkyRoader_FollowupSegmentWavePending
    addq.w  #0x4, PinkyRoader_LifecyclePhase(a5)
    move.w  #RecControl_ApplyMotionY, recRenderState(a5)
    move.w  #0xFFFF, recMotionY(a5)
    bsr.w  PinkyRoader_TintClear
PinkyRoader_FollowupSegmentWavePending:
    rts
PinkyRoader_FallAndBeginCompanionFinale:
    bsr.w  PinkyRoader_WriteCameraTarget
    addi.l  #0x2000, recMotionY(a5)
    bmi.opt  PinkyRoader_StageClearFallPending
    cmpi.w  #0x110, recScreenY(a5)
    bmi.opt  PinkyRoader_StageClearFallPending
    addq.w  #0x4, PinkyRoader_LifecyclePhase(a5)
    move.w  #RecControl_Hidden, recRenderState(a5)
    move.w  #0x110, recScreenY(a5)
    move.w  #0x20, PinkyRoader_StageClearCountdown(a5)
    move.w  #0x10, ScreenShakeXCountdown.w
    move.w  #0x10, ScreenShakeYCountdown.w
    move.b  #0xC5, d0
    jsr  SoundCommandQueue_Enqueue.l
    move.w  #ObjectSelector_PinkyRoaderCompanionArray, PinkyRoader_CompanionRecord.w
    move.w  recScreenX(a5), PinkyRoader_CompanionRecordScreenX.w
    bra.w  PinkyRoader_UploadImpactTiles
PinkyRoader_StageClearFallPending:
    rts
PinkyRoader_HoldForCompanionFinale:
    rts
PinkyRoader_PublishStageClearRequest:
    bset  #StageClear_RequestBit, StageClearRequestFlags.w
    rts
PinkyRoader_PlaceCompanions:
    cmpi.w  #0xFFDC, PinkyShadow_VertOff.w
    bpl.opt  PinkyRoader_CompanionPlacementPrimaryOffset
    movea.w  #PinkyRoader_CompanionMirrorRecord, a0
    move.w  recScreenX(a0), d1
    move.w  recScreenY(a0), d2
    jsr  ImpactTrailRecord_SpawnEveryEightFramesNearPosition.l
PinkyRoader_CompanionPlacementPrimaryOffset:
    movea.w  #PinkyRoader_CompanionMirrorRecord, a0
    movea.w  #PinkyRoader_CompanionShadowRecord, a1
    move.w  SceneFrameCounter.w, d0
    andi.w  #0x10, d0
    bne.opt  PinkyRoader_CompanionPlacementAlternateOffset
    move.w  recScreenX(a1), d0
    addi.w  #0x10, d0
    move.w  d0, recScreenX(a0)
    move.w  recScreenY(a1), d0
    addi.w  #0xFFF0, d0
    move.w  d0, recScreenY(a0)
    rts
PinkyRoader_CompanionPlacementAlternateOffset:
    move.w  recScreenX(a1), d0
    addi.w  #0xC, d0
    move.w  d0, recScreenX(a0)
    move.w  recScreenY(a1), d0
    addi.w  #0xFFE8, d0
    move.w  d0, recScreenY(a0)
    rts
PinkyRoader_InitArmRecord:
    move.w  #RecControl_RenderPacked, recRenderState(a0)
    move.w  #Pinky_SegTileBase, recTileAttributes(a0)
    move.l  #PinkyRoader_ArmLowerScreenMappingFrame, recMappingFrame(a0)
    move.l  #RecBounds(-40, 2, -16, 16), recSecondaryBoundsLocalTop(a0)
    move.l  #RecBounds(-64, 2, -12, 12), recPrimaryBoundsLocalTop(a0)
    move.w  #0x0, recScreenX(a0)
    move.w  #0x0, recScreenY(a0)
    rts
/* No maintained-source caller. Keep distinct from the returning arm init. */
PinkyRoader_UncalledShakeCadence:
    move.w  SceneFrameCounter.w, d0
    andi.w  #0xF, d0
    bne.opt  PinkyRoader_ScreenShakeCadencePending
    move.w  #0x10, ScreenShakeXCountdown.w
    move.w  #0x10, ScreenShakeYCountdown.w
PinkyRoader_ScreenShakeCadencePending:
    rts
PinkyRoader_SweepAnglesForward:
    cmpi.w  #0x160, PinkyRoader_LeftArmSweepAngle(a5)
    beq.opt  PinkyRoader_SweepAnglesComplete
    addq.w  #0x4, PinkyRoader_LeftArmSweepAngle(a5)
    andi.w  #TrigWave_OffsetMask, PinkyRoader_LeftArmSweepAngle(a5)
    subq.w  #0x4, PinkyRoader_RightArmAngle(a5)
    andi.w  #0x1FE, PinkyRoader_RightArmAngle(a5)
PinkyRoader_SweepAnglesComplete:
    rts
PinkyRoader_SpawnDebris:
    move.w  SceneFrameCounter.w, d0
    move.w  d0, d1
    andi.w  #0x3, d0
    bne.opt  PinkyRoader_DebrisSpawnSkipped
    andi.w  #0x4, d1
    bne.opt  PinkyRoader_DebrisSpawnFromRightArm
    move.w  PinkyRoader_LeftArmScreenX.w, d6
    bra.opt  PinkyRoader_DebrisSpawnSelected
PinkyRoader_DebrisSpawnFromRightArm:
    move.w  PinkyRoader_RightArmScreenX.w, d6
PinkyRoader_DebrisSpawnSelected:
    jsr  FindFreeRecord_D400.l
    bne.opt  PinkyRoader_DebrisSpawnSkipped
    move.w  #ObjectSelector_ScriptedAppearance, recType(a0)
    move.l  #AppearanceScript_SmokePuffPal3Large, AppearanceRecord_ScriptCursor(a0)
    move.w  d6, recScreenX(a0)
    move.w  #0x150, recScreenY(a0)
    move.l  #-0xC000, recMotionX(a0)
    move.w  RandomState.w, d0
    andi.w  #0x1, d0
    subq.w  #0x2, d0
    move.w  d0, recMotionY(a0)
PinkyRoader_DebrisSpawnSkipped:
    rts
/* Uncalled alternate tint cadence; active defeat uses TintOnPulse below. */
PinkyRoader_UncalledTintCadence:
    move.w  SceneFrameCounter.w, d0
    andi.w  #0x7, d0
    bne.opt  PinkyRoader_TintPulseSkipped
    btst  #0x0, RandomState.w
    bne.opt  PinkyRoader_TintPulseSkipped
    bra.opt  PinkyRoader_TintClear
PinkyRoader_TintOnPulse:
    move.w  SceneFrameCounter.w, d0
    andi.w  #0x3, d0
    bne.opt  PinkyRoader_TintClear
    btst  #0x0, RandomState.w
    bne.opt  PinkyRoader_TintClear
PinkyRoader_TintPulseSkipped:
    move.w  #0x7, d0
    bra.opt  PinkyRoader_TintValueReady
PinkyRoader_TintClear:
    moveq  #0, d0
PinkyRoader_TintValueReady:
    move.w  #PaletteEffect_AllLines, PaletteEffectLineMask.w
    move.w  d0, PaletteEffectLine0Value.w
    move.w  d0, PaletteEffectLine1Value.w
    move.w  d0, PaletteEffectLine2Value.w
    move.w  d0, PaletteEffectLine3Value.w
    jmp  PaletteTint_XorLines.l
/* Segment construction uses the ordinary record layout, then overlays four
 * size-indexed presentation values. Hidden records clear render-state bit 15;
 * visible records set it, so the chain can be assembled before its first frame
 * without exposing half-initialized sprites. */
PinkyRoader_InitializeHiddenSegmentRecord:
    move.w  #RecControl_Hidden, recRenderState(a0)
    bra.opt  PinkyRoader_SegmentRecordFieldsReady
PinkyRoader_InitializeVisibleSegmentRecord:
    move.w  #RecControl_RenderEnabled, recRenderState(a0)
PinkyRoader_SegmentRecordFieldsReady:
    move.w  #ObjectSelector_InactiveRecord, recType(a0)
    movea.l  #PinkyRoader_SegmentTileAttributesBySize, a1
    move.w  (a1, d0.w), recTileAttributes(a0)
    movea.l  #PinkyRoader_SegmentRenderPriorityBySize, a1
    move.b  (a1, d0.w), recRenderPriorityBucket(a0)
    movea.l  #PinkyRoader_SegmentSizeAndLinkBySize, a1
    move.w  (a1, d0.w), recSingleSpriteSizeAndLink(a0)
    movea.l  #PinkyRoader_SegmentSpriteOffsetsBySize, a1
    move.w  (a1, d0.w), recSingleSpriteXOffset(a0)
    move.w  #0x0, recScreenX(a0)
    move.w  #0x0, recScreenY(a0)
    rts

/*
 * Four parallel four-entry tables, all indexed by the same word in D0
 * ($00, $02, $04, $06): tile attributes, draw priority, size/link and signed
 * X/Y offsets. The priority table is byte-wide but
 * keeps the word stride, so its odd bytes are never read.
 */
PinkyRoader_SegmentTileAttributesBySize:
    .2byte  0x46B4,0x4534,0x4310,0x4320

PinkyRoader_SegmentRenderPriorityBySize:
    .byte  0xA8,0x00
    .byte  0xB0,0x00
    .byte  0xB0,0x00
    .byte  0xAC,0x00

PinkyRoader_SegmentSizeAndLinkBySize:
    .2byte  0x0A00,0x0F00,0x0F00,0x0F00

PinkyRoader_SegmentSpriteOffsetsBySize:
    .2byte  0xF4F4,0xF0F0,0xF0F0,0xF0F0

/* Active-frame ordering is deliberate: walk updates the arm pose and position
 * zone first, attack consumes the trail/zone decision, then chain integration
 * publishes every segment position before mapping selection and the next
 * frame's renderer pass. */
PinkyRoader_DispatchWalkPhase:
    movea.w  PinkyRoader_WalkPatternPhase(a5), a0
    movea.l  PinkyRoader_WalkPatternPhaseTable(pc, a0.w), a0
    jmp  (a0)

/*
 * Longword lifecycle dispatch table, indexed by $4C(a5).
 */
PinkyRoader_WalkPatternPhaseTable:
    .4byte  PinkyRoader_Walk_DescendingSweepA /* phase $00 */
    .4byte  PinkyRoader_Walk_DescendingSweepB /* phase $04 */
    .4byte  PinkyRoader_Walk_DescendingSweepC /* phase $08 */
    .4byte  PinkyRoader_Walk_DescendingSweepD /* phase $0C */
    .4byte  PinkyRoader_Walk_AscendingSweepA /* phase $10 */
    .4byte  PinkyRoader_Walk_AscendingSweepB /* phase $14 */
    .4byte  PinkyRoader_Walk_AscendingSweepC /* phase $18 */
    .4byte  PinkyRoader_Walk_AscendingSweepD /* phase $1C */
    .4byte  PinkyRoader_Walk_ApproachLeftEdge /* phase $20 */
    .4byte  PinkyRoader_Walk_ApproachRightEdge /* phase $24 */
    .4byte  PinkyRoader_Walk_SelectNextPattern /* phase $28 */

PinkyRoader_Walk_DescendingSweepA:
    bsr.w  PinkyRoader_TiltTowardsOne
    bsr.w  PinkyRoader_ZoneFromXDescending
    subq.w  #0x1, PinkyRoader_WalkScratchCounter(a5)
    move.w  #0xD0A0, PinkyRoader_ActiveArmChainRecord(a5)
    move.w  #0xC0, d0
    move.w  #0x40, d1
    moveq  #-5, d2
    moveq  #-1, d3
    bsr.w  PinkyRoader_AdvanceArmAngles
    cmpi.w  #0xA0, PinkyRoader_WalkAnglePhase(a5)
    bne.opt  PinkyRoader_Walk_DescendingSweepA_Continue
    addq.w  #0x4, PinkyRoader_WalkPatternPhase(a5)
    move.w  #0x0, PinkyRoader_WalkAnglePhase(a5)
    addq.w  #0x1, PinkyRoader_PoseCycleCounter.w
PinkyRoader_Walk_DescendingSweepA_Continue:
    rts
PinkyRoader_Walk_DescendingSweepB:
    bsr.w  PinkyRoader_TiltTowardsFloor
    bsr.w  PinkyRoader_ZoneFromXDescending
    subq.w  #0x1, PinkyRoader_WalkScratchCounter(a5)
    move.w  #0xD0A0, PinkyRoader_ActiveArmChainRecord(a5)
    move.w  #0xA0, d0
    move.w  #0x1A0, d1
    moveq  #1, d2
    moveq  #2, d3
    bsr.w  PinkyRoader_AdvanceArmAngles
    cmpi.w  #0x80, PinkyRoader_WalkAnglePhase(a5)
    bne.opt  PinkyRoader_Walk_DescendingSweepB_Continue
    addq.w  #0x4, PinkyRoader_WalkPatternPhase(a5)
    move.w  #0x0, PinkyRoader_WalkAnglePhase(a5)
    move.w  #0x144, PinkyRoader_LeftArmScreenY.w
    move.w  #0x10, ScreenShakeXCountdown.w
    move.w  #0x10, ScreenShakeYCountdown.w
    move.b  #0xA0, d0
    jsr  SoundCommandQueue_Enqueue.l
PinkyRoader_Walk_DescendingSweepB_Continue:
    rts
PinkyRoader_Walk_DescendingSweepC:
    bsr.w  PinkyRoader_TiltTowardsOne
    bsr.w  PinkyRoader_ZoneFromXDescending
    addq.w  #0x1, PinkyRoader_WalkScratchCounter(a5)
    move.w  #0xD2E0, PinkyRoader_ActiveArmChainRecord(a5)
    move.w  #0x120, d0
    move.w  #0x1E0, d1
    moveq  #2, d2
    moveq  #1, d3
    bsr.w  PinkyRoader_AdvanceArmAngles
    cmpi.w  #0x80, PinkyRoader_WalkAnglePhase(a5)
    bne.opt  PinkyRoader_Walk_DescendingSweepC_Continue
    addq.w  #0x4, PinkyRoader_WalkPatternPhase(a5)
    move.w  #0x0, PinkyRoader_WalkAnglePhase(a5)
    addq.w  #0x1, PinkyRoader_PoseCycleCounter.w
PinkyRoader_Walk_DescendingSweepC_Continue:
    rts
PinkyRoader_Walk_DescendingSweepD:
    bsr.w  PinkyRoader_TiltTowardsFloor
    addq.w  #0x1, PinkyRoader_WalkScratchCounter(a5)
    move.w  #0xD2E0, PinkyRoader_ActiveArmChainRecord(a5)
    move.w  #0x160, d0
    move.w  #0x60, d1
    moveq  #-1, d2
    moveq  #-5, d3
    bsr.w  PinkyRoader_AdvanceArmAngles
    cmpi.w  #0xA0, PinkyRoader_WalkAnglePhase(a5)
    bne.opt  PinkyRoader_Walk_DescendingSweepD_Continue
    move.w  #PinkyRoader_Walk_Phase_ApproachRightEdge, PinkyRoader_WalkPatternPhase(a5)
    move.w  #0x0, PinkyRoader_WalkAnglePhase(a5)
    move.w  #0x144, PinkyRoader_RightArmScreenY.w
    move.w  #0x8, ScreenShakeXCountdown.w
    move.w  #0x8, ScreenShakeYCountdown.w
    move.b  #0xA0, d0
    jsr  SoundCommandQueue_Enqueue.l
PinkyRoader_Walk_DescendingSweepD_Continue:
    rts
PinkyRoader_Walk_AscendingSweepA:
    bsr.w  PinkyRoader_TiltTowardsOne
    bsr.w  PinkyRoader_ZoneFromXAscending
    subq.w  #0x1, PinkyRoader_WalkScratchCounter(a5)
    move.w  #0xD2E0, PinkyRoader_ActiveArmChainRecord(a5)
    move.w  #0xC0, d0
    move.w  #0x40, d1
    moveq  #1, d2
    moveq  #5, d3
    bsr.w  PinkyRoader_AdvanceArmAngles
    cmpi.w  #0xA0, PinkyRoader_WalkAnglePhase(a5)
    bne.opt  PinkyRoader_Walk_AscendingSweepA_Continue
    addq.w  #0x4, PinkyRoader_WalkPatternPhase(a5)
    move.w  #0x0, PinkyRoader_WalkAnglePhase(a5)
    addq.w  #0x1, PinkyRoader_PoseCycleCounter.w
PinkyRoader_Walk_AscendingSweepA_Continue:
    rts
PinkyRoader_Walk_AscendingSweepB:
    bsr.w  PinkyRoader_TiltTowardsFloor
    bsr.w  PinkyRoader_ZoneFromXAscending
    subq.w  #0x1, PinkyRoader_WalkScratchCounter(a5)
    move.w  #0xD2E0, PinkyRoader_ActiveArmChainRecord(a5)
    move.w  #0x160, d0
    move.w  #0x60, d1
    moveq  #-2, d2
    moveq  #-1, d3
    bsr.w  PinkyRoader_AdvanceArmAngles
    cmpi.w  #0x80, PinkyRoader_WalkAnglePhase(a5)
    bne.opt  PinkyRoader_Walk_AscendingSweepB_Continue
    addq.w  #0x4, PinkyRoader_WalkPatternPhase(a5)
    move.w  #0x0, PinkyRoader_WalkAnglePhase(a5)
    move.w  #0x144, PinkyRoader_RightArmScreenY.w
    move.w  #0x10, ScreenShakeXCountdown.w
    move.w  #0x10, ScreenShakeYCountdown.w
    move.b  #0xA0, d0
    jsr  SoundCommandQueue_Enqueue.l
PinkyRoader_Walk_AscendingSweepB_Continue:
    rts
PinkyRoader_Walk_AscendingSweepC:
    bsr.w  PinkyRoader_TiltTowardsOne
    bsr.w  PinkyRoader_ZoneFromXAscending
    addq.w  #0x1, PinkyRoader_WalkScratchCounter(a5)
    move.w  #0xD0A0, PinkyRoader_ActiveArmChainRecord(a5)
    move.w  #0x120, d0
    move.w  #0x1E0, d1
    moveq  #-1, d2
    moveq  #-2, d3
    bsr.w  PinkyRoader_AdvanceArmAngles
    cmpi.w  #0x80, PinkyRoader_WalkAnglePhase(a5)
    bne.opt  PinkyRoader_Walk_AscendingSweepC_Continue
    addq.w  #0x4, PinkyRoader_WalkPatternPhase(a5)
    move.w  #0x0, PinkyRoader_WalkAnglePhase(a5)
    addq.w  #0x1, PinkyRoader_PoseCycleCounter.w
PinkyRoader_Walk_AscendingSweepC_Continue:
    rts
PinkyRoader_Walk_AscendingSweepD:
    bsr.w  PinkyRoader_TiltTowardsFloor
    addq.w  #0x1, PinkyRoader_WalkScratchCounter(a5)
    move.w  #0xD0A0, PinkyRoader_ActiveArmChainRecord(a5)
    move.w  #0xA0, d0
    move.w  #0x1A0, d1
    moveq  #5, d2
    moveq  #1, d3
    bsr.w  PinkyRoader_AdvanceArmAngles
    cmpi.w  #0xA0, PinkyRoader_WalkAnglePhase(a5)
    bne.opt  PinkyRoader_Walk_AscendingSweepD_Continue
    move.w  #PinkyRoader_Walk_Phase_ApproachLeftEdge, PinkyRoader_WalkPatternPhase(a5)
    move.w  #0x0, PinkyRoader_WalkAnglePhase(a5)
    move.w  #0x144, PinkyRoader_LeftArmScreenY.w
    move.w  #0x8, ScreenShakeXCountdown.w
    move.w  #0x8, ScreenShakeYCountdown.w
    move.b  #0xA0, d0
    jsr  SoundCommandQueue_Enqueue.l
PinkyRoader_Walk_AscendingSweepD_Continue:
    rts
PinkyRoader_Walk_ApproachLeftEdge:
    cmpi.w  #0xCA, recScreenX(a5)
    bmi.opt  PinkyRoader_Walk_ApproachLeftEdge_HoldAtBoundary
    move.w  #PinkyRoader_Walk_Phase_AscendingSweepA, PinkyRoader_WalkPatternPhase(a5)
    rts
PinkyRoader_Walk_ApproachLeftEdge_HoldAtBoundary:
    move.w  #PinkyRoader_Walk_Phase_SelectNextPattern, PinkyRoader_WalkPatternPhase(a5)
    move.w  #0x400, PinkyRoader_WalkBoundaryTimer(a5)
    rts
PinkyRoader_Walk_ApproachRightEdge:
    cmpi.w  #0x176, recScreenX(a5)
    bpl.opt  PinkyRoader_Walk_ApproachRightEdge_HoldAtBoundary
    move.w  #PinkyRoader_Walk_Phase_DescendingSweepA, PinkyRoader_WalkPatternPhase(a5)
    rts
PinkyRoader_Walk_ApproachRightEdge_HoldAtBoundary:
    move.w  #PinkyRoader_Walk_Phase_SelectNextPattern, PinkyRoader_WalkPatternPhase(a5)
    move.w  #0x400, PinkyRoader_WalkBoundaryTimer(a5)
    rts
PinkyRoader_Walk_SelectNextPattern:
    bsr.w  PinkyRoader_TiltTowardsMinusOne
    bsr.w  PinkyRoader_RaiseCompanion
    move.w  #0x8, PinkyRoader_PositionZone.w
    subq.w  #0x1, PinkyRoader_WalkBoundaryTimer(a5)
    bpl.opt  PinkyRoader_Walk_SelectNextPattern_BoundaryDelayActive
    move.w  #0x0, PinkyRoader_PositionZone.w
    btst  #0x1, RandomState_Byte1.w
    bne.opt  PinkyRoader_Walk_SelectNextPattern_ChooseDirection
    move.w  DifficultySetting.w, d0
    beq.opt  PinkyRoader_Walk_SelectNextPattern_ChooseDirection
    move.w  #PinkyRoader_Phase_ExitArenaDrop, PinkyRoader_LifecyclePhase(a5)
    rts
PinkyRoader_Walk_SelectNextPattern_ChooseDirection:
    cmpi.w  #0x130, recScreenX(a5)
    bmi.opt  PinkyRoader_Walk_SelectNextPattern_SetWalkLeft
    move.w  #PinkyRoader_Walk_Phase_AscendingSweepA, PinkyRoader_WalkPatternPhase(a5)
    rts
PinkyRoader_Walk_SelectNextPattern_SetWalkLeft:
    move.w  #PinkyRoader_Walk_Phase_DescendingSweepA, PinkyRoader_WalkPatternPhase(a5)
PinkyRoader_Walk_SelectNextPattern_BoundaryDelayActive:
    rts
PinkyRoader_AdvanceArmAngles:
    /* Zero-extended accumulator / signed gait factors +/-1, +/-2, +/-5.
     * States stop on exact $80/$A0 equality, without a clamp; difficulty
     * steps 4/8/8/16 must reach the selected boundary. */
    move.w  DifficultySetting.w, d4
    movea.l  #PinkyRoader_TurnRateByDifficulty, a0
    move.w  (a0, d4.w), d4
    add.w  d4, PinkyRoader_WalkAnglePhase(a5)
    moveq  #0, d4
    moveq  #0, d5
    move.w  PinkyRoader_WalkAnglePhase(a5), d4
    move.w  d4, d5
    divs.w  d2, d4
    add.w  d0, d4
    andi.w  #0x1FE, d4
    move.w  d4, PinkyRoader_LeftArmSweepAngle(a5)
    divs.w  d3, d5
    add.w  d1, d5
    andi.w  #0x1FE, d5
    move.w  d5, PinkyRoader_RightArmAngle(a5)
    rts

/*
 * Per-frame arm-angle accumulator step, read through DifficultySetting.
 */
PinkyRoader_TurnRateByDifficulty:
    .2byte  0x0004,0x0008,0x0008,0x0010

PinkyRoader_WriteCameraTarget:
    move.w  recScreenX(a5), d5
    move.w  recScreenY(a5), d6
    movea.l  #SineTable, a0
    movea.l  #CosineTable, a1
    move.w  d5, d0
    eori.w  #0xFFFF, d0
    subi.w  #0xF3, d0
    move.w  d0, SceneCamera_PlaneB_X.w
    move.w  d6, d0
    eori.w  #0xFFFF, d0
    addi.w  #0xB4, d0
    move.w  d0, SceneCamera_PlaneB_Y.w
    rts
PinkyRoader_UpdateArmSegmentAnchors:
    /* Seed six projected targets per arm; Q14 trig at radii 12/24 followed
     * by integer offsets and tilt. Other fixed-slot projections are retained. */
    move.w  recScreenX(a5), d5
    move.w  recScreenY(a5), d6
    movea.l  #SineTable, a0
    movea.l  #CosineTable, a1
    move.w  d5, d0
    subi.w  #0x22, d0
    move.w  d0, (PinkyRoader_LeftArmBaseRecord+PinkyRoader_TrailProjectedX).w
    addi.w  #0x44, d0
    move.w  d0, (PinkyRoader_RightArmBaseRecord+PinkyRoader_TrailProjectedX).w
    move.w  d6, d0
    addi.w  #0x2E, d0
    move.w  d0, (PinkyRoader_LeftArmBaseRecord+PinkyRoader_TrailProjectedY).w
    move.w  d0, (PinkyRoader_RightArmBaseRecord+PinkyRoader_TrailProjectedY).w
    move.w  PinkyRoader_LeftArmSweepAngle(a5), d0
    move.w  (PinkyRoader_LeftArmBaseRecord+PinkyRoader_TrailProjectedY).w, d1
    move.w  (PinkyRoader_LeftArmBaseRecord+PinkyRoader_TrailProjectedX).w, d2
    addi.w  #0x8, d1
    addi.w  #0xFFF8, d2
    move.w  d1, (PinkyRoader_SegmentRecord2+PinkyRoader_TrailProjectedY).w
    move.w  d2, (PinkyRoader_SegmentRecord2+PinkyRoader_TrailProjectedX).w
    move.w  (a0, d0.w), d1
    move.w  (a1, d0.w), d2
    muls.w  #0xC, d1
    muls.w  #0xC, d2
    asl.l  #0x2, d1
    asl.l  #0x2, d2
    swap  d1
    swap  d2
    add.w  (PinkyRoader_SegmentRecord2+PinkyRoader_TrailProjectedY).w, d1
    add.w  (PinkyRoader_SegmentRecord2+PinkyRoader_TrailProjectedX).w, d2
    move.w  d1, (PinkyRoader_SegmentRecord1+PinkyRoader_TrailProjectedY).w
    move.w  d2, (PinkyRoader_SegmentRecord1+PinkyRoader_TrailProjectedX).w
    move.w  (a0, d0.w), d1
    move.w  (a1, d0.w), d2
    muls.w  #0x18, d1
    muls.w  #0x18, d2
    asl.l  #0x2, d1
    asl.l  #0x2, d2
    swap  d1
    swap  d2
    add.w  (PinkyRoader_SegmentRecord2+PinkyRoader_TrailProjectedY).w, d1
    add.w  (PinkyRoader_SegmentRecord2+PinkyRoader_TrailProjectedX).w, d2
    move.w  d1, (PinkyRoader_SegmentRecord0+PinkyRoader_TrailProjectedY).w
    move.w  d2, (PinkyRoader_SegmentRecord0+PinkyRoader_TrailProjectedX).w
    addi.w  #0x10, d1
    move.w  d1, (PinkyRoader_LeftArmInnerRecord+PinkyRoader_TrailProjectedY).w
    move.w  d2, (PinkyRoader_LeftArmInnerRecord+PinkyRoader_TrailProjectedX).w
    addi.w  #0x18, d1
    add.w  PinkyRoader_TiltCounter.w, d1
    move.w  d1, (PinkyRoader_LeftArmRecord+PinkyRoader_TrailProjectedY).w
    move.w  d2, (PinkyRoader_LeftArmRecord+PinkyRoader_TrailProjectedX).w
    move.w  PinkyRoader_RightArmAngle(a5), d0
    move.w  (PinkyRoader_RightArmBaseRecord+PinkyRoader_TrailProjectedY).w, d1
    move.w  (PinkyRoader_RightArmBaseRecord+PinkyRoader_TrailProjectedX).w, d2
    addi.w  #0x8, d1
    addi.w  #0x8, d2
    move.w  d1, (PinkyRoader_SegmentRecord5+PinkyRoader_TrailProjectedY).w
    move.w  d2, (PinkyRoader_SegmentRecord5+PinkyRoader_TrailProjectedX).w
    move.w  (a0, d0.w), d1
    move.w  (a1, d0.w), d2
    muls.w  #0xC, d1
    muls.w  #0xC, d2
    asl.l  #0x2, d1
    asl.l  #0x2, d2
    swap  d1
    swap  d2
    add.w  (PinkyRoader_SegmentRecord5+PinkyRoader_TrailProjectedY).w, d1
    add.w  (PinkyRoader_SegmentRecord5+PinkyRoader_TrailProjectedX).w, d2
    move.w  d1, (PinkyRoader_SegmentRecord4+PinkyRoader_TrailProjectedY).w
    move.w  d2, (PinkyRoader_SegmentRecord4+PinkyRoader_TrailProjectedX).w
    move.w  (a0, d0.w), d1
    move.w  (a1, d0.w), d2
    muls.w  #0x18, d1
    muls.w  #0x18, d2
    asl.l  #0x2, d1
    asl.l  #0x2, d2
    swap  d1
    swap  d2
    add.w  (PinkyRoader_SegmentRecord5+PinkyRoader_TrailProjectedY).w, d1
    add.w  (PinkyRoader_SegmentRecord5+PinkyRoader_TrailProjectedX).w, d2
    move.w  d1, (PinkyRoader_SegmentRecord3+PinkyRoader_TrailProjectedY).w
    move.w  d2, (PinkyRoader_SegmentRecord3+PinkyRoader_TrailProjectedX).w
    addi.w  #0x10, d1
    move.w  d1, (PinkyRoader_RightArmInnerRecord+PinkyRoader_TrailProjectedY).w
    move.w  d2, (PinkyRoader_RightArmInnerRecord+PinkyRoader_TrailProjectedX).w
    addi.w  #0x18, d1
    add.w  PinkyRoader_TiltCounter.w, d1
    move.w  d1, (PinkyRoader_RightArmRecord+PinkyRoader_TrailProjectedY).w
    move.w  d2, (PinkyRoader_RightArmRecord+PinkyRoader_TrailProjectedX).w
    rts
PinkyRoader_IntegrateChainFromPair:
    /* 31 records C980..D4C0. Translate stored projected XY by the selected
     * arm's screen-minus-projection delta; paired mode takes X from A0 and
     * Y from A1. Store projected and integer screen XY, retaining fractions. */
    move.w  recScreenX(a5), PinkyRoader_TrailProjectedX(a5)
    move.w  recScreenY(a5), PinkyRoader_TrailProjectedY(a5)
    move.w  recScreenX(a0), d0
    sub.w  PinkyRoader_TrailProjectedX(a0), d0
    move.w  recScreenY(a1), d1
    sub.w  PinkyRoader_TrailProjectedY(a1), d1
    bra.opt  PinkyRoader_IntegrateChain_SetFirstRecord
PinkyRoader_IntegrateActiveArmChain:
    movea.w  PinkyRoader_ActiveArmChainRecord(a5), a0
PinkyRoader_IntegrateChainFromRecord:
    move.w  recScreenX(a5), PinkyRoader_TrailProjectedX(a5)
    move.w  recScreenY(a5), PinkyRoader_TrailProjectedY(a5)
    move.w  recScreenX(a0), d0
    sub.w  PinkyRoader_TrailProjectedX(a0), d0
    move.w  recScreenY(a0), d1
    sub.w  PinkyRoader_TrailProjectedY(a0), d1
PinkyRoader_IntegrateChain_SetFirstRecord:
    movea.w  #FixedRecordC980, a1
PinkyRoader_IntegrateChain_UpdateRecordLoop:
    add.w  d0, PinkyRoader_TrailProjectedX(a1)
    move.w  PinkyRoader_TrailProjectedX(a1), recScreenX(a1)
    add.w  d1, PinkyRoader_TrailProjectedY(a1)
    move.w  PinkyRoader_TrailProjectedY(a1), recScreenY(a1)
    lea.l  ObjectRecordSize(a1), a1
    dbra  d7, PinkyRoader_IntegrateChain_UpdateRecordLoop
    rts
PinkyRoader_SelectArmMappingsByDepth:
    cmpi.w  #0x140, PinkyRoader_LeftArmScreenY.w
    bpl.opt  PinkyRoader_LeftArm_SelectLowerScreenFrame
    move.l  #PinkyRoader_ArmUpperScreenMappingFrame, PinkyRoader_LeftArmMappingFrame.w
    bra.opt  PinkyRoader_SelectRightArmMappingByDepth
PinkyRoader_LeftArm_SelectLowerScreenFrame:
    move.l  #PinkyRoader_ArmLowerScreenMappingFrame, PinkyRoader_LeftArmMappingFrame.w
PinkyRoader_SelectRightArmMappingByDepth:
    cmpi.w  #0x140, PinkyRoader_RightArmScreenY.w
    bpl.opt  PinkyRoader_RightArm_SelectLowerScreenFrame
    move.l  #PinkyRoader_ArmUpperScreenMappingFrame, PinkyRoader_RightArmMappingFrame.w
    bra.opt  PinkyRoader_ArmMappingSelectionDone
PinkyRoader_RightArm_SelectLowerScreenFrame:
    move.l  #PinkyRoader_ArmLowerScreenMappingFrame, PinkyRoader_RightArmMappingFrame.w
PinkyRoader_ArmMappingSelectionDone:
    rts
PinkyRoader_RaiseFightTilePriorityBits:
    move.w  #0x8000, d0
    movea.w  #FixedRecordC9E0+ObjectRecordSize+recTileAttributes, a0
    move.w  #0xE, d7
PinkyRoader_RaiseRecordPriorityBitLoop:
    or.w  d0, (a0)
    lea.l  ObjectRecordSize(a0), a0
    dbra  d7, PinkyRoader_RaiseRecordPriorityBitLoop
    movea.l  #SceneMap_BackgroundExpandedTileMap+0x1C00, a0
    move.w  #0x1AF, d7
PinkyRoader_RaiseTilePriorityBitLoop:
    or.w  d0, (a0)+
    dbra  d7, PinkyRoader_RaiseTilePriorityBitLoop
    rts
/* Lifecycle phase $38 walks D0A0..D4C0 (D520 exclusive). Each slot
 * receives one selector from the twelve-entry sequence, a clean lifecycle word, and
 * no collision membership; the ordinary object dispatcher owns the slot from
 * the next frame onward. */
PinkyRoader_InitializeNextSegmentRecord:
    movea.w  PinkyRoader_SegmentSpawnRecordCursor(a5), a0
    movea.l  #PinkyRoader_SpawnPatternSelectors, a1
    move.w  PinkyRoader_SpawnPatternCursor(a5), d0
    addq.w  #0x2, PinkyRoader_SpawnPatternCursor(a5)
    move.w  (a1, d0.w), recType(a0)
    move.w  #0x0, PinkyRoader_SegmentChildLifecyclePhase(a0)
    move.w  #RecControl_Hidden, recRenderState(a0)
    move.b  #CollisionMembership_None, recCollisionMembership(a0)
    rts

/*
 * The record selectors PinkyRoader_InitializeNextSegmentRecord installs in order;
 * $54(a5) walks the table two bytes at a time.
 */
PinkyRoader_SpawnPatternSelectors:
    .2byte  ObjectSelector_OrbitingChildEmitter,ObjectSelector_ScriptedRandomBurstEmitter,ObjectSelector_RadialBurstEmitter,ObjectSelector_ScriptedRandomBurstEmitter,ObjectSelector_ScriptedRandomBurstEmitter,ObjectSelector_RadialBurstEmitter
    .2byte  ObjectSelector_OrbitingChildEmitter,ObjectSelector_ScriptedRandomBurstEmitter,ObjectSelector_RadialBurstEmitter,ObjectSelector_ScriptedRandomBurstEmitter,ObjectSelector_ScriptedRandomBurstEmitter,ObjectSelector_RadialBurstEmitter

PinkyRoader_ZoneFromXAscending:
    cmpi.w  #0x140, recScreenX(a5)
    bpl.opt  PinkyRoader_SetOuterPositionZone
    cmpi.w  #0x100, recScreenX(a5)
    bpl.opt  PinkyRoader_SetCenterPositionZone
    move.w  #0x4, PinkyRoader_PositionZone.w
    rts
PinkyRoader_ZoneFromXDescending:
    cmpi.w  #0x100, recScreenX(a5)
    bmi.opt  PinkyRoader_SetOuterPositionZone
    cmpi.w  #0x140, recScreenX(a5)
    bmi.opt  PinkyRoader_SetCenterPositionZone
    move.w  #0x4, PinkyRoader_PositionZone.w
    rts
PinkyRoader_SetOuterPositionZone:
    move.w  #0xC, PinkyRoader_PositionZone.w
    rts
PinkyRoader_SetCenterPositionZone:
    move.w  #0x0, PinkyRoader_PositionZone.w
    rts
PinkyRoader_DispatchAttack:
    movea.w  PinkyRoader_AttackLifecyclePhase(a5), a0
    movea.l  PinkyRoader_AttackLifecyclePhaseTable(pc, a0.w), a0
    jmp  (a0)

/*
 * Longword lifecycle dispatch table, indexed by $6(a5).
 */
PinkyRoader_AttackLifecyclePhaseTable:
    .4byte  PinkyRoader_Attack_SelectZone /* phase $00 */
    .4byte  PinkyRoader_Attack_FollowTrail /* phase $04 */
    .4byte  PinkyRoader_Attack_PrepareDash /* phase $08 */
    .4byte  PinkyRoader_Attack_StartDash /* phase $0C */
    .4byte  PinkyRoader_Attack_FollowDashTrail /* phase $10 */
    .4byte  PinkyRoader_Attack_TriggerBurst /* phase $14 */
    .4byte  PinkyRoader_Attack_AdjustAim /* phase $18 */
    .4byte  PinkyRoader_Attack_FireWhileTurning /* phase $1C */
    .4byte  PinkyRoader_Attack_FireAndWait /* phase $20 */
    .4byte  PinkyRoader_Attack_ContinueBurst /* phase $24 */
    .4byte  PinkyRoader_Attack_SpawnZoneProjectile /* phase $28 */

PinkyRoader_Attack_SelectZone:
    cmpi.w  #0x130, recScreenX(a5)
    bpl.opt  PinkyRoader_Attack_SelectZone_SetDesiredFacingZero
    cmpi.w  #0x110, recScreenX(a5)
    bpl.opt  PinkyRoader_Attack_SelectZone_Dispatch
    move.w  #0x2, PinkyRoader_DesiredFacing.w
    bra.opt  PinkyRoader_Attack_SelectZone_Dispatch
PinkyRoader_Attack_SelectZone_SetDesiredFacingZero:
    move.w  #0x0, PinkyRoader_DesiredFacing.w
PinkyRoader_Attack_SelectZone_Dispatch:
    bsr.w  PinkyRoader_ResetTrailHistory
    movea.w  PinkyRoader_PositionZone.w, a0
    movea.l  PinkyRoader_PositionZonePhaseTable(pc, a0.w), a0
    jmp  (a0)

/*
 * Longword lifecycle dispatch table, indexed by $FFFFCBB6.
 */
PinkyRoader_PositionZonePhaseTable:
    .4byte  PinkyRoader_PositionZonePhaseAt00 /* phase $00 */
    .4byte  PinkyRoader_PositionZonePhaseAt04 /* phase $04 */
    .4byte  PinkyRoader_PositionZonePhaseAt08 /* phase $08 */
    .4byte  PinkyRoader_PositionZonePhaseAt0C /* phase $0C */

PinkyRoader_PositionZonePhaseAt04:
    move.w  #0xC, PinkyRoader_TrailSampleStride.w
    move.w  #PinkyRoader_Attack_Phase_PrepareDash, PinkyRoader_AttackLifecyclePhase(a5)
PinkyRoader_PositionZonePhaseAt00:
    rts
PinkyRoader_PositionZonePhaseAt08:
    move.w  #0x6, PinkyRoader_TrailSampleStride.w
    move.w  #PinkyRoader_Attack_Phase_TriggerBurst, PinkyRoader_AttackLifecyclePhase(a5)
    rts
PinkyRoader_PositionZonePhaseAt0C:
    move.w  #PinkyAtk_SpawnZoneShot, PinkyRoader_AttackLifecyclePhase(a5)
    rts
PinkyRoader_Attack_FollowTrail:
    cmpi.w  #0x7650, PinkyRoader_TrailXBuffer.w
    bne.opt  PinkyRoader_ProjectTrailOntoArmChain
    move.w  #PinkyRoader_Attack_Phase_SelectZone, PinkyRoader_AttackLifecyclePhase(a5)
    andi.w  #RecControl_RenderEnabledClearMask, PinkyRoader_TrailAnchorRenderState.w
    move.b  #CollisionMembership_None, PinkyTrail_CollMask.w
    rts
PinkyRoader_ProjectTrailOntoArmChain:
    movea.w  #FixedRecordC9E0, a0
    movea.w  #ObjectPoolCE00Start+0x240, a1
    bsr.w  PinkyRoader_ApplyTrailHistoryToRecordChain
    bra.w  PinkyRoader_RemoveNewestTrailSample
PinkyRoader_Attack_PrepareDash:
    move.w  #0xC, PinkyRoader_TrailSampleStride.w
    jsr  PickTargetPlayerByFrameBit.l
    move.w  a0, PinkyRoader_DashTargetRecord.w
    move.w  #RecControl_RenderEnabled, PinkyRoader_TrailAnchorRenderState.w
    move.w  #0x300|VDP_TilePriority|VDP_TilePalette3, PinkyRoader_TrailAnchorTileAttributes.w
    move.w  #0xF0F0, PinkyRoader_TrailAnchorSpriteXOffset.w
    move.w  #0xF00, PinkyRoader_TrailAnchorSizeAndLink.w
PinkyRoader_Attack_BeginDashMotion:
    move.w  #0x3C, PinkyRoader_DashTimer.w
    movea.l  #PinkyRoader_DashAngleByFacing, a0
    move.w  PinkyRoader_FacingFlag.w, d0
    move.w  (a0, d0.w), PinkyRoader_DashAngle.w
    moveq  #0, d0
    move.l  d0, PinkyRoader_TrailCursorX.w
    move.l  d0, PinkyRoader_TrailCursorY.w
    addq.w  #0x4, PinkyRoader_AttackLifecyclePhase(a5)
    move.w  recScreenX(a5), d1
    move.w  PinkyRoader_FacingFlag.w, d2
    bne.opt  PinkyRoader_DashTargetOffset_FacingNonzero
    subi.w  #0x24, d1
    bra.opt  PinkyRoader_DashTargetOffset_WriteY
PinkyRoader_DashTargetOffset_FacingNonzero:
    addi.w  #0x24, d1
PinkyRoader_DashTargetOffset_WriteY:
    move.w  recScreenY(a5), d2
    addi.w  #0xFFFC, d2
    move.w  d1, (FixedRecordC9E0+0x48).w
    move.w  d2, (FixedRecordC9E0+0x4A).w
    rts

/*
 * Starting angle for the dash, by the $FFFFCA8C facing flag ($0 or $2).
 */
PinkyRoader_DashAngleByFacing:
    .2byte  0x00F0,0x0010

PinkyRoader_Attack_StartDash:
    subq.w  #0x1, PinkyRoader_DashTimer.w
    bpl.opt  PinkyRoader_Attack_StartDash_WaitForTimer
    addq.w  #0x4, PinkyRoader_AttackLifecyclePhase(a5)
    movea.l  #PinkyRoader_DashTimerByRank, a0
    move.w  RunningRank.w, d0
    move.w  (a0, d0.w), PinkyRoader_DashTimer.w
    move.w  #0xC, PinkyRoader_TrailAnchorDamage.w
    move.b  #(1<<CollisionList2Bit|1<<CollisionList3Bit), PinkyTrail_CollMask.w
    move.b  #CollisionPolicy_AttackTagMask, PinkyRoader_TrailAnchorCollisionPolicy.w
    move.l  #RecBounds(-4, 4, -4, 4), PinkyTrail_SecBounds.w
    move.l  #RecBounds(-16, 16, -16, 16), PinkyTrail_PriBounds.w
PinkyRoader_Attack_StartDash_WaitForTimer:
    rts

/*
 * Dash duration, read through RunningRank - the running rank, already a
 * scaled word index over eight entries.
 */
PinkyRoader_DashTimerByRank:
    .2byte  0x0030,0x0038,0x0040,0x0048,0x0050,0x0058,0x0060,0x0080

PinkyRoader_Attack_FollowDashTrail:
    /* Contact bit5 retracts one head sample and skips timer/motion/steering.
     * Partial WORD cursor resets retain the low fractional halves. */
    btst  #CollisionStatus_Damage2SubjectBit, PinkyRoader_TrailAnchorCollisionStatus.w
    beq.opt  PinkyRoader_Attack_FollowDashTrail_AdvanceMotion
    bsr.w  PinkyRoader_ProjectTrailOntoArmChain
    cmpi.w  #0x7650, PinkyRoader_TrailXBuffer.w
    beq.opt  PinkyRoader_ClearDashTrailCursor
    move.w  PinkyRoader_TrailXBuffer.w, PinkyRoader_TrailCursorX.w
    move.w  PinkyRoader_TrailYBuffer.w, PinkyRoader_TrailCursorY.w
    rts
PinkyRoader_ClearDashTrailCursor:
    move.w  #0x0, PinkyRoader_TrailCursorX.w
    move.w  #0x0, PinkyRoader_TrailCursorY.w
    rts
PinkyRoader_Attack_FollowDashTrail_AdvanceMotion:
    movea.w  #FixedRecordC9E0, a0
    movea.w  #ObjectPoolCE00Start+0x240, a1
    bsr.w  PinkyRoader_ApplyTrailHistoryToRecordChain
    bne.opt  PinkyRoader_Attack_FollowDashTrail_End
    subq.w  #0x1, PinkyRoader_DashTimer.w
    bpl.opt  PinkyRoader_Attack_FollowDashTrail_Integrate
PinkyRoader_Attack_FollowDashTrail_End:
    move.w  #PinkyRoader_Attack_Phase_FollowTrail, PinkyRoader_AttackLifecyclePhase(a5)
    rts
PinkyRoader_Attack_FollowDashTrail_Integrate:
    bsr.w  PinkyRoader_PushTrailSample
    movea.l  #SineTable, a0
    movea.l  #CosineTable, a1
    move.w  PinkyRoader_DashAngle.w, d0
    move.w  (a0, d0.w), d1
    move.w  (a1, d0.w), d2
    ext.l  d1
    ext.l  d2
    asl.l  #0x3, d1
    asl.l  #0x3, d2
    add.l  d1, PinkyRoader_TrailCursorY.w
    add.l  d2, PinkyRoader_TrailCursorX.w
    move.w  PinkyRoader_TrailCursorX.w, PinkyRoader_TrailXBuffer.w
    move.w  PinkyRoader_TrailCursorY.w, PinkyRoader_TrailYBuffer.w
    movea.w  PinkyRoader_DashTargetRecord.w, a0
    move.w  recScreenX(a0), d0
    move.w  recScreenY(a0), d1
    sub.w  PinkyRoader_TrailAnchorScreenX.w, d0
    sub.w  PinkyRoader_TrailAnchorScreenY.w, d1
    jsr  Angle_FromDeltaXY.l
    move.w  #0xC, d0
    asr.w  #0x7, d2
    andi.w  #0x1FE, d2
    sub.w  PinkyRoader_DashAngle.w, d2
    bmi.opt  PinkyRoader_TurnDashAngle_CheckWrappedNegative
    cmpi.w  #0x100, d2
    bpl.opt  PinkyRoader_TurnDashAngle_NegativeStep
PinkyRoader_TurnDashAngle_PositiveStep:
    add.w  d0, PinkyRoader_DashAngle.w
    andi.w  #TrigWave_OffsetMask, PinkyRoader_DashAngle.w
    rts
PinkyRoader_TurnDashAngle_CheckWrappedNegative:
    cmpi.w  #0xFF00, d2
    bmi.opt  PinkyRoader_TurnDashAngle_PositiveStep
PinkyRoader_TurnDashAngle_NegativeStep:
    sub.w  d0, PinkyRoader_DashAngle.w
    andi.w  #TrigWave_OffsetMask, PinkyRoader_DashAngle.w
    rts
PinkyRoader_Attack_TriggerBurst:
    move.w  #0x8, PinkyRoader_TrailSampleStride.w
    move.w  #ObjectSelector_InactiveRecord, PinkyRoader_CompanionRecord.w
    move.w  #RecControl_RenderPacked, PinkyRoader_CompanionRenderState.w
    move.l  #PinkyRoader_CompanionInitialMappingFrame, PinkyRoader_CompanionMappingFrame.w
    move.w  #Pinky_CompTileBase|VDP_TilePriority, PinkyRoader_CompanionTileAttributes.w
    move.w  #0x6BD|VDP_TilePriority, PinkyRoader_TrailAnchorTileAttributes.w
    move.w  #RecControl_RenderPacked, PinkyRoader_TrailAnchorRenderState.w
    move.l  #PinkyRoader_TrailAnchorAttackFrame, PinkyRoader_TrailAnchorMappingFrame.w
    cmpi.w  #0x120, recScreenX(a5)
    bmi.opt  PinkyRoader_Attack_TriggerBurst_BeginDash
    ori.w  #VDP_TileHFlip, PinkyRoader_TrailAnchorTileAttributes.w
PinkyRoader_Attack_TriggerBurst_BeginDash:
    move.w  #0x0, PinkyRoader_HitFlashTimer.w
    bsr.w  PinkyRoader_PlaceCompanionOffset
    bra.w  PinkyRoader_Attack_BeginDashMotion
PinkyRoader_Attack_AdjustAim:
    bsr.w  PinkyRoader_PlaceCompanionOffset
    move.w  SceneFrameCounter.w, d0
    andi.w  #0x4, d0
    bne.opt  PinkyRoader_Attack_AdjustAim_UpdateDashTimer
    addq.w  #0x1, PinkyRoader_PoseCycleCounter.w
PinkyRoader_Attack_AdjustAim_UpdateDashTimer:
    subq.w  #0x1, PinkyRoader_DashTimer.w
    bpl.opt  PinkyRoader_Attack_AdjustAim_Wait
    addq.w  #0x4, PinkyRoader_AttackLifecyclePhase(a5)
    movea.l  #PinkyRoader_TurnStepByRandomBits, a0
    move.b  RandomState.w, d0
    andi.w  #0x6, d0
    move.w  (a0, d0.w), PinkyRoader_AttackTurnStep.w
    move.w  #0x0, PinkyRoader_FireCooldown.w
    move.b  #(1<<CollisionList2Bit), PinkyTrail_CollMask.w
    move.l  #RecBounds(-16, 16, -16, 16), PinkyTrail_PriBounds.w
PinkyRoader_Attack_AdjustAim_Wait:
    rts

/*
 * Signed turn step selected by RNG HIGH BYTE &6, not the frame counter.
 */
PinkyRoader_TurnStepByRandomBits:
    .2byte  0xFFF6,0xFFFE,0x0002,0x000A

PinkyRoader_Attack_FireWhileTurning:
    move.w  SceneFrameCounter.w, d0
    andi.w  #0x8, d0
    bne.opt  PinkyRoader_Attack_FireWhileTurning_AimAndFire
    addq.w  #0x1, PinkyRoader_PoseCycleCounter.w
PinkyRoader_Attack_FireWhileTurning_AimAndFire:
    bsr.w  PinkyRoader_FlipTowardsRecord
    bsr.w  PinkyRoader_PlaceCompanionOffset
    cmpi.w  #Difficulty_Hard, DifficultySetting.w
    bmi.opt  PinkyRoader_Attack_FireWhileTurning_UpdateHitEffects
    bsr.w  PinkyRoader_FireFromCompanion
PinkyRoader_Attack_FireWhileTurning_UpdateHitEffects:
    bsr.w  PinkyRoader_AwardOnHitFlash
    movea.w  #FixedRecordC9E0, a0
    movea.w  #FixedRecordC9E0+0x3C0, a1
    bsr.w  PinkyRoader_ApplyTrailHistoryToRecordChain
    beq.opt  PinkyRoader_Attack_FireWhileTurning_AdvanceDash
    move.w  RandomState.w, d0
    andi.w  #0x3000, d0
    bne.opt  PinkyRoader_Attack_FireWhileTurning_StartBurst
    addq.w  #0x8, PinkyRoader_AttackLifecyclePhase(a5)
    move.w  RunningRank.w, d0
    asr.w  #0x1, d0
    addq.w  #0x1, d0
    move.w  d0, PinkyRoader_DashTimer.w
    rts
PinkyRoader_Attack_FireWhileTurning_StartBurst:
    addq.w  #0x4, PinkyRoader_AttackLifecyclePhase(a5)
    move.w  #0x40, PinkyRoader_BurstTimer.w
    rts
PinkyRoader_Attack_FireWhileTurning_AdvanceDash:
    bsr.w  PinkyRoader_PushTrailSample
    movea.l  #SineTable, a0
    movea.l  #CosineTable, a1
    move.w  PinkyRoader_DashAngle.w, d0
    move.w  (a0, d0.w), d1
    move.w  (a1, d0.w), d2
    ext.l  d1
    ext.l  d2
    asl.l  #0x3, d1
    asl.l  #0x4, d2
    add.l  d1, PinkyRoader_TrailCursorY.w
    add.l  d2, PinkyRoader_TrailCursorX.w
    move.w  PinkyRoader_TrailCursorX.w, PinkyRoader_TrailXBuffer.w
    move.w  PinkyRoader_TrailCursorY.w, PinkyRoader_TrailYBuffer.w
    move.w  PinkyRoader_AttackTurnStep.w, d0
    move.w  PinkyRoader_FacingFlag.w, d1
    bne.opt  PinkyRoader_Attack_FireWhileTurning_DecrementAngle
    add.w  d0, PinkyRoader_DashAngle.w
    andi.w  #TrigWave_OffsetMask, PinkyRoader_DashAngle.w
    rts
PinkyRoader_Attack_FireWhileTurning_DecrementAngle:
    sub.w  d0, PinkyRoader_DashAngle.w
    andi.w  #TrigWave_OffsetMask, PinkyRoader_DashAngle.w
    rts
PinkyRoader_Attack_FireAndWait:
    bsr.w  PinkyRoader_FlipTowardsRecord
    bsr.w  PinkyRoader_PlaceCompanionOffset
    bsr.w  PinkyRoader_AwardOnHitFlash
    movea.w  #FixedRecordC9E0, a0
    movea.w  #FixedRecordC9E0+0x3C0, a1
    bsr.w  PinkyRoader_ApplyTrailHistoryToRecordChain
    subq.w  #0x1, PinkyRoader_BurstTimer.w
    bpl.opt  PinkyRoader_Attack_FireAndWait_FireShot
    addq.w  #0x4, PinkyRoader_AttackLifecyclePhase(a5)
PinkyRoader_Attack_FireAndWait_FireShot:
    bra.w  PinkyRoader_FireFromCompanion
PinkyRoader_Attack_ContinueBurst:
    move.w  SceneFrameCounter.w, d0
    andi.w  #0x4, d0
    bne.opt  PinkyRoader_Attack_ContinueBurst_AimAndFire
    addq.w  #0x1, PinkyRoader_PoseCycleCounter.w
PinkyRoader_Attack_ContinueBurst_AimAndFire:
    bsr.w  PinkyRoader_FlipTowardsRecord
    bsr.w  PinkyRoader_PlaceCompanionOffset
    cmpi.w  #Difficulty_Normal, DifficultySetting.w
    bmi.opt  PinkyRoader_Attack_ContinueBurst_UpdateEffects
    bsr.w  PinkyRoader_FireFromCompanion
PinkyRoader_Attack_ContinueBurst_UpdateEffects:
    bsr.w  PinkyRoader_AwardOnHitFlash
    bsr.w  PinkyRoader_ProjectTrailOntoArmChain
    cmpi.w  #0x7650, PinkyRoader_TrailXBuffer.w
    beq.opt  PinkyRoader_Attack_ContinueBurst_TrailExhausted
    move.w  PinkyRoader_TrailXBuffer.w, PinkyRoader_TrailCursorX.w
    move.w  PinkyRoader_TrailYBuffer.w, PinkyRoader_TrailCursorY.w
    rts
PinkyRoader_Attack_ContinueBurst_TrailExhausted:
    move.w  #0x0, PinkyRoader_TrailCursorX.w
    move.w  #0x0, PinkyRoader_TrailCursorY.w
    cmpi.w  #0x8, PinkyRoader_PositionZone.w
    beq.opt  PinkyRoader_Attack_ContinueBurst_PrepareCharge
    move.w  #PinkyRoader_Attack_Phase_SelectZone, PinkyRoader_AttackLifecyclePhase(a5)
    andi.w  #RecControl_RenderEnabledClearMask, PinkyRoader_TrailAnchorRenderState.w
    move.b  #CollisionMembership_None, PinkyTrail_CollMask.w
    andi.w  #RecControl_RenderEnabledClearMask, PinkyRoader_CompanionRenderState.w
    rts
PinkyRoader_Attack_ContinueBurst_PrepareCharge:
    move.w  #PinkyAtk_FireTurning, PinkyRoader_AttackLifecyclePhase(a5)
    movea.l  #PinkyRoader_TurnStepByRandomBits, a0
    move.b  RandomState.w, d0
    andi.w  #0x6, d0
    move.w  (a0, d0.w), PinkyRoader_AttackTurnStep.w
    move.w  #0x0, PinkyRoader_FireCooldown.w
    movea.l  #PinkyRoader_ChargeAngleByFacing, a0
    adda.w  PinkyRoader_FacingFlag.w, a0
    move.w  RandomState.w, d0
    andi.w  #0xC, d0
    move.w  (a0, d0.w), PinkyRoader_DashAngle.w
    rts

/*
 * Charge angles, two per row: the reader biases the base pointer by the
 * $FFFFCA8C facing flag ($0 or $2) and then indexes by bits 3..2 of
 * RandomState, so each row is (facing right, facing left).
 */
PinkyRoader_ChargeAngleByFacing:
    .2byte  0x0120,0x01E0
    .2byte  0x00F0,0x0010
    .2byte  0x0110,0x01F0
    .2byte  0x0150,0x01B0

PinkyRoader_Attack_SpawnZoneProjectile:
    cmpi.w  #0xC, PinkyRoader_PositionZone.w
    beq.opt  PinkyRoader_Attack_SpawnZoneProjectile_FrameGate
    move.w  #PinkyRoader_Attack_Phase_SelectZone, PinkyRoader_AttackLifecyclePhase(a5)
    rts
PinkyRoader_Attack_SpawnZoneProjectile_FrameGate:
    move.w  SceneFrameCounter.w, d0
    andi.w  #0x1F, d0
    bne.opt  PinkyRoader_Attack_SpawnZoneProjectile_Done
    jsr  FindFreeRecord_D400.l
    bne.opt  PinkyRoader_Attack_SpawnZoneProjectile_Done
    move.w  #ObjectSelector_PinkyRoaderHomingProjectile, recType(a0)
    move.w  #0x180, HomingProjectile_AimAngle(a0)
    move.w  #0x38, HomingProjectile_HomingTimer(a0)
    move.w  recScreenX(a5), d1
    move.w  PinkyRoader_FacingFlag.w, d2
    bne.opt  PinkyRoader_Attack_SpawnZoneProjectile_FacingNonzero
    subi.w  #0x24, d1
    move.w  #0xFFFE, recMotionX(a0)
    bra.opt  PinkyRoader_Attack_SpawnZoneProjectile_FinalizePosition
PinkyRoader_Attack_SpawnZoneProjectile_FacingNonzero:
    addi.w  #0x24, d1
    move.w  #0x2, recMotionX(a0)
PinkyRoader_Attack_SpawnZoneProjectile_FinalizePosition:
    move.w  recScreenY(a5), d2
    addi.w  #0xFFFC, d2
    move.w  d1, recScreenX(a0)
    move.w  d2, recScreenY(a0)
    move.w  #0xFFFE, recMotionY(a0)
PinkyRoader_Attack_SpawnZoneProjectile_Done:
    rts
/* Two parallel 256-WORD shift arrays, newest at index zero. $7650 is the X
 * empty marker. Push shifts 255 entries backward, caller then writes the head.
 * Retraction drops the newest head and leaves the last word unchanged. */
PinkyRoader_ResetTrailHistory:
    move.w  #0x7650, d0
    move.w  #0xFF, d7
    movea.w  #PinkyRoader_TrailXBuffer, a2
    movea.w  #PinkyRoader_TrailYBuffer, a3
PinkyRoader_ResetTrailHistory_ClearEntryLoop:
    move.w  d0, (a2)+
    move.w  d0, (a3)+
    dbra  d7, PinkyRoader_ResetTrailHistory_ClearEntryLoop
    rts
PinkyRoader_ApplyTrailHistoryToRecordChain:
    /* A0..A1 is a half-open fixed-slot interval; stride is BYTES in the arrays.
     * Store projected XY at +48/+4A, not final screen XY. Empty X hides a slot
     * and projects X=0, but Y still reads/offsets its sentinel value.
     * Final CMP returns Z=1 iff the LAST sampled X is empty; not a hit result. */
    move.w  PinkyRoader_TrailSampleStride.w, d0
    movea.w  #PinkyRoader_TrailXBuffer, a2
    movea.w  #PinkyRoader_TrailYBuffer, a3
    move.w  recScreenX(a5), d1
    move.w  PinkyRoader_FacingFlag.w, d2
    bne.opt  PinkyRoader_ProjectTrail_FacingNonzeroOffset
    subi.w  #0x24, d1
    bra.opt  PinkyRoader_ProjectTrail_SetMuzzleY
PinkyRoader_ProjectTrail_FacingNonzeroOffset:
    addi.w  #0x24, d1
PinkyRoader_ProjectTrail_SetMuzzleY:
    move.w  recScreenY(a5), d2
    addi.w  #0xFFFC, d2
PinkyRoader_ApplyTrailHistory_RecordLoop:
    move.w  (a2), d3
    cmpi.w  #0x7650, d3
    bne.opt  PinkyRoader_ApplyTrailHistory_MarkRecordVisible
    andi.w  #RecControl_RenderEnabledClearMask, recRenderState(a0)
    moveq  #0, d3
    bra.opt  PinkyRoader_ApplyTrailHistory_StoreProjectedCoordinates
PinkyRoader_ApplyTrailHistory_MarkRecordVisible:
    ori.w  #RecControl_RenderEnabled, recRenderState(a0)
PinkyRoader_ApplyTrailHistory_StoreProjectedCoordinates:
    add.w  d1, d3
    move.w  d3, PinkyRoader_TrailProjectedX(a0)
    move.w  (a3), d3
    add.w  d2, d3
    move.w  d3, PinkyRoader_TrailProjectedY(a0)
    adda.w  d0, a2
    adda.w  d0, a3
    lea.l  ObjectRecordSize(a0), a0
    cmpa.w  a1, a0
    blt.opt  PinkyRoader_ApplyTrailHistory_RecordLoop
    suba.w  d0, a2
    cmpi.w  #0x7650, (a2)
    rts
PinkyRoader_PushTrailSample:
    movea.w  #PinkyRoader_TrailXBuffer+512, a0
    movea.w  a0, a1
    suba.w  #0x2, a1
    movea.w  #PinkyRoader_TrailYBuffer+512, a2
    movea.w  a2, a3
    suba.w  #0x2, a3
PinkyRoader_PushTrailSample_CopyLoop:
    move.w  -(a1), -(a0)
    move.w  -(a3), -(a2)
    cmpa.w  #PinkyRoader_TrailXBuffer, a1
    bne.opt  PinkyRoader_PushTrailSample_CopyLoop
    rts
PinkyRoader_RemoveNewestTrailSample:
    movea.w  #PinkyRoader_TrailXBuffer, a0
    movea.w  a0, a1
    adda.w  #0x2, a1
    movea.w  #PinkyRoader_TrailYBuffer, a2
    movea.w  a2, a3
    adda.w  #0x2, a3
PinkyRoader_DiscardTrailSample_ShiftLoop:
    move.w  (a1)+, (a0)+
    move.w  (a3)+, (a2)+
    cmpa.w  #PinkyRoader_TrailXBuffer+512, a1
    bne.opt  PinkyRoader_DiscardTrailSample_ShiftLoop
    rts
PinkyRoader_FireFromCompanion:
    subq.w  #0x1, PinkyRoader_FireCooldown.w
    bpl.opt  PinkyRoader_FireFromCompanion_CooldownActive
    move.w  #0xE, PinkyRoader_FireCooldown.w
    cmpi.w  #RunningRank_Level3, RunningRank.w
    bpl.opt  PinkyRoader_FireFromCompanion_AimAtPlayer
    move.w  #0x12, PinkyRoader_FireCooldown.w
PinkyRoader_FireFromCompanion_AimAtPlayer:
    jsr  PickTargetPlayerByFrameBit.l
    movea.l  #TargetingLaunchSupport_PinkyPilotDirectionPoses, a1
    movea.l  #TargetingLaunchSupport_PinkyPilotMuzzleOffsets, a2
    move.w  #ObjectSelector_BouncingOrbAttack, d7
    move.l  a5, -(a7)
    movea.w  #PinkyRoader_CompanionRecord, a5
    jsr  TargetingLaunchSupport_AimAndPlaceByDifficulty.l
    movea.l  (a7)+, a5
PinkyRoader_FireFromCompanion_CooldownActive:
    rts
PinkyRoader_AwardOnHitFlash:
    move.w  PinkyRoader_HitFlashTimer.w, d0
    bmi.opt  PinkyRoader_AwardOnHitFlash_CheckCollision
    subq.w  #0x1, PinkyRoader_HitFlashTimer.w
    rts
PinkyRoader_AwardOnHitFlash_CheckCollision:
    btst  #CollisionStatus_Damage2SubjectBit, PinkyRoader_TrailAnchorCollisionStatus.w
    beq.opt  PinkyRoader_AwardOnHitFlash_Done
    move.w  #0x4, PinkyRoader_HitFlashTimer.w
    move.l  a5, -(a7)
    movea.w  #FixedRecordC9E0, a5
    moveq  #1, d0 /* 1 pt (BCD) */
    jsr  AwardScore.l
    movea.l  (a7)+, a5
PinkyRoader_AwardOnHitFlash_Done:
    rts
PinkyRoader_SpawnWaveAppearance:
    move.b  #0xBD, d0
    jsr  SoundCommandQueue_Enqueue.l
    movea.w  PinkyRoader_SegmentSpawnRecordCursor(a5), a0
    btst  #RecControl_RenderEnabledBit, recRenderState(a0)
    bne.opt  PinkyRoader_SpawnWaveAppearance_InitializeChild
    move.w  recScreenX(a5), d1
    move.w  PinkyRoader_FacingMode(a5), d2
    bne.opt  PinkyRoader_SpawnWaveAppearance_FacingOffset
    subi.w  #0x24, d1
    bra.opt  PinkyRoader_SpawnWaveAppearance_WritePosition
PinkyRoader_SpawnWaveAppearance_FacingOffset:
    addi.w  #0x24, d1
PinkyRoader_SpawnWaveAppearance_WritePosition:
    move.w  recScreenY(a5), d2
    addi.w  #0xFFFC, d2
    move.w  d1, recScreenX(a0)
    move.w  d2, recScreenY(a0)
PinkyRoader_SpawnWaveAppearance_InitializeChild:
    move.w  #0x1, AppearanceRecord_LifecyclePhase(a0)
    move.w  #ObjectSelector_ScriptedAppearance, recType(a0)
    move.l  #AppearanceScript_BurstPal0, AppearanceRecord_ScriptCursor(a0)
    move.b  #0x70, recRenderPriorityBucket(a0)
    move.w  PinkyRoader_DefeatEmissionAngle(a5), d0
    addi.w  #0x50, PinkyRoader_DefeatEmissionAngle(a5)
    andi.w  #TrigWave_OffsetMask, PinkyRoader_DefeatEmissionAngle(a5)
    movea.l  #SineTable, a1
    movea.l  #CosineTable, a2
    move.w  (a1, d0.w), d1
    move.w  (a2, d0.w), d2
    ext.l  d1
    ext.l  d2
    asl.l  #0x3, d1
    asl.l  #0x3, d2
    move.l  d1, recMotionY(a0)
    move.l  d2, recMotionX(a0)
    move.l  a5, -(a7)
    movea.w  a0, a5
    jsr  ScriptedAppearance_Install.l
    movea.l  (a7)+, a5
    rts
PinkyRoader_UploadFacingTiles:
    move.w  PinkyRoader_DesiredFacing.w, d0
    cmp.w  PinkyRoader_FacingFlag.w, d0
    beq.opt  PinkyRoader_UploadFacingTiles_Unchanged
    move.w  d0, PinkyRoader_FacingFlag.w
    beq.opt  PinkyRoader_UploadFacingTiles_FacingZero
    move.w  #GameVram_PlaneB+0x228, d1
    move.l  #SceneMap_BackgroundMetatileDefinitions+0xC40, d0
    jsr  VdpDmaQueue_Append4x4BlockWithShadow.l
    move.w  #GameVram_PlaneB+0x418, d1
    move.l  #SceneMap_BackgroundMetatileDefinitions+0xC60, d0
    jsr  VdpDmaQueue_Append4x4BlockWithShadow.l
    move.w  #GameVram_PlaneB+0x420, d1
    move.l  #SceneMap_BackgroundMetatileDefinitions+0xC80, d0
    jsr  VdpDmaQueue_Append4x4BlockWithShadow.l
    move.w  #GameVram_PlaneB+0x428, d1
    move.l  #SceneMap_BackgroundMetatileDefinitions+0xCA0, d0
    jsr  VdpDmaQueue_Append4x4BlockWithShadow.l
PinkyRoader_UploadFacingTiles_CommonTail:
    move.w  #GameVram_PlaneB+0x618, d1
    move.l  #SceneMap_BackgroundMetatileDefinitions+0xCC0, d0
    jsr  VdpDmaQueue_Append4x4BlockWithShadow.l
    move.w  #GameVram_PlaneB+0x620, d1
    move.l  #SceneMap_BackgroundMetatileDefinitions+0xCE0, d0
    jsr  VdpDmaQueue_Append4x4BlockWithShadow.l
    move.w  #GameVram_PlaneB+0x628, d1
    move.l  #SceneMap_BackgroundMetatileDefinitions+0xD00, d0
    jsr  VdpDmaQueue_Append4x4BlockWithShadow.l
PinkyRoader_UploadFacingTiles_Unchanged:
    rts
PinkyRoader_UploadFacingTiles_FacingZero:
    move.w  #GameVram_PlaneB+0x218, d1
    move.l  #SceneMap_BackgroundMetatileDefinitions+0xD20, d0
    jsr  VdpDmaQueue_Append4x4BlockWithShadow.l
    move.w  #GameVram_PlaneB+0x418, d1
    move.l  #SceneMap_BackgroundMetatileDefinitions+0xD80, d0
    jsr  VdpDmaQueue_Append4x4BlockWithShadow.l
    move.w  #GameVram_PlaneB+0x420, d1
    move.l  #SceneMap_BackgroundMetatileDefinitions+0xDA0, d0
    jsr  VdpDmaQueue_Append4x4BlockWithShadow.l
    move.w  #GameVram_PlaneB+0x428, d1
    move.l  #SceneMap_BackgroundMetatileDefinitions+0xDC0, d0
    jsr  VdpDmaQueue_Append4x4BlockWithShadow.l
    bra.opt  PinkyRoader_UploadFacingTiles_CommonTail
PinkyRoader_UploadBodyTiles:
    /* Nonnegative hold timer selects the steady body variant and decrements.
     * Negative selects alternating variants by the pose-cycle counter bit0;
     * the counter advances through gait/attack cadence, not collision hits. */
    move.w  PinkyRoader_BodyPoseHoldTimer.w, d0
    bmi.opt  PinkyRoader_UploadBodyTiles_AlternatingFrame
    subq.w  #0x1, PinkyRoader_BodyPoseHoldTimer.w
PinkyRoader_UploadBodyTiles_HeldFrame:
    move.w  PinkyRoader_FacingFlag.w, d0
    beq.opt  PinkyRoader_UploadBodyTiles_HeldFrame_FacingZero
    move.w  #GameVram_PlaneB+0x218, d1
    move.l  #SceneMap_BackgroundMetatileDefinitions+0xE60, d0
    jsr  VdpDmaQueue_Append4x4BlockWithShadow.l
    move.w  #GameVram_PlaneB+0x220, d1
    move.l  #SceneMap_BackgroundMetatileDefinitions+0xE80, d0
    jsr  VdpDmaQueue_Append4x4BlockWithShadow.l
    rts
PinkyRoader_UploadBodyTiles_HeldFrame_FacingZero:
    move.w  #GameVram_PlaneB+0x21E, d1
    move.l  #SceneMap_BackgroundMetatileDefinitions+0xF40, d0
    jsr  VdpDmaQueue_Append4x4BlockWithShadow.l
    move.w  #GameVram_PlaneB+0x226, d1
    move.l  #SceneMap_BackgroundMetatileDefinitions+0xF20, d0
    jsr  VdpDmaQueue_Append4x4BlockWithShadow.l
    rts
PinkyRoader_UploadBodyTiles_AlternatingFrame:
    btst  #0x0, (PinkyRoader_PoseCycleCounter+1).w
    bne.opt  PinkyRoader_UploadBodyTiles_AlternatingFrameAlternate
    move.w  PinkyRoader_FacingFlag.w, d0
    beq.opt  PinkyRoader_UploadBodyTiles_AlternatingFrame_FacingZero
    move.w  #GameVram_PlaneB+0x218, d1
    move.l  #SceneMap_BackgroundMetatileDefinitions+0xDE0, d0
    jsr  VdpDmaQueue_Append4x4BlockWithShadow.l
    move.w  #GameVram_PlaneB+0x220, d1
    move.l  #SceneMap_BackgroundMetatileDefinitions+0xE00, d0
    jsr  VdpDmaQueue_Append4x4BlockWithShadow.l
    rts
PinkyRoader_UploadBodyTiles_AlternatingFrame_FacingZero:
    move.w  #GameVram_PlaneB+0x21E, d1
    move.l  #SceneMap_BackgroundMetatileDefinitions+0xEC0, d0
    jsr  VdpDmaQueue_Append4x4BlockWithShadow.l
    move.w  #GameVram_PlaneB+0x226, d1
    move.l  #SceneMap_BackgroundMetatileDefinitions+0xEA0, d0
    jsr  VdpDmaQueue_Append4x4BlockWithShadow.l
    rts
PinkyRoader_UploadBodyTiles_AlternatingFrameAlternate:
    move.w  PinkyRoader_FacingFlag.w, d0
    beq.opt  PinkyRoader_UploadBodyTiles_AlternatingFrameAlternate_FacingZero
    move.w  #GameVram_PlaneB+0x218, d1
    move.l  #SceneMap_BackgroundMetatileDefinitions+0xE20, d0
    jsr  VdpDmaQueue_Append4x4BlockWithShadow.l
    move.w  #GameVram_PlaneB+0x220, d1
    move.l  #SceneMap_BackgroundMetatileDefinitions+0xE40, d0
    jsr  VdpDmaQueue_Append4x4BlockWithShadow.l
    rts
PinkyRoader_UploadBodyTiles_AlternatingFrameAlternate_FacingZero:
    move.w  #GameVram_PlaneB+0x21E, d1
    move.l  #SceneMap_BackgroundMetatileDefinitions+0xF00, d0
    jsr  VdpDmaQueue_Append4x4BlockWithShadow.l
    move.w  #GameVram_PlaneB+0x226, d1
    move.l  #SceneMap_BackgroundMetatileDefinitions+0xEE0, d0
    jsr  VdpDmaQueue_Append4x4BlockWithShadow.l
    rts
PinkyRoader_UploadImpactTiles:
    move.w  PinkyRoader_FacingMode(a5), d0
    beq.opt  PinkyRoader_UploadImpactTiles_FacingZero
    move.w  #GameVram_PlaneB+0x218, d1
    move.l  #SceneMap_BackgroundMetatileDefinitions+0xC00, d0
    jsr  VdpDmaQueue_Append4x4BlockWithShadow.l
    move.w  #GameVram_PlaneB+0x220, d1
    move.l  #SceneMap_BackgroundMetatileDefinitions+0xC20, d0
    jsr  VdpDmaQueue_Append4x4BlockWithShadow.l
    rts
PinkyRoader_UploadImpactTiles_FacingZero:
    move.w  #GameVram_PlaneB+0x220, d1
    move.l  #SceneMap_BackgroundMetatileDefinitions+0xD40, d0
    jsr  VdpDmaQueue_Append4x4BlockWithShadow.l
    move.w  #GameVram_PlaneB+0x228, d1
    move.l  #SceneMap_BackgroundMetatileDefinitions+0xD60, d0
    jsr  VdpDmaQueue_Append4x4BlockWithShadow.l
    rts
PinkyRoader_FlipTowardsRecord:
    movea.w  #FixedRecordC9E0, a0
    movea.w  #FixedRecordC9E0+ObjectRecordSize, a1
    move.w  recScreenX(a1), d2
    sub.w  recScreenX(a0), d2
    bmi.opt  PinkyRoader_FlipTowardsRecord_ClearHorizontalFlip
    ori.w  #VDP_TileHFlip, recTileAttributes(a0)
    bra.opt  PinkyRoader_FlipTowardsRecord_CheckVerticalDelta
PinkyRoader_FlipTowardsRecord_ClearHorizontalFlip:
    andi.w  #VDP_TileHFlipClearMask, recTileAttributes(a0)
PinkyRoader_FlipTowardsRecord_CheckVerticalDelta:
    move.w  recScreenY(a1), d2
    sub.w  recScreenY(a0), d2
    bpl.opt  PinkyRoader_FlipTowardsRecord_ClearVerticalFlip
    cmpi.w  #0xFFF8, d2
    bpl.opt  PinkyRoader_FlipTowardsRecord_ClearVerticalFlip
    ori.w  #VDP_TileVFlip, recTileAttributes(a0)
    rts
PinkyRoader_FlipTowardsRecord_ClearVerticalFlip:
    andi.w  #VDP_TileVFlipClearMask, recTileAttributes(a0)
    rts
PinkyRoader_PlaceCompanionOffset:
    movea.w  #PinkyRoader_CompanionRecord, a0
    movea.w  #FixedRecordC9E0, a1
    move.w  recScreenX(a1), d0
    btst  #VDP_TileHFlipHighByteBit, recTileAttributes(a1)
    bne.opt  PinkyRoader_PlaceCompanionOffset_MirrorX
    addq.w  #0x4, d0
    bra.opt  PinkyRoader_PlaceCompanionOffset_WriteX
PinkyRoader_PlaceCompanionOffset_MirrorX:
    subq.w  #0x4, d0
PinkyRoader_PlaceCompanionOffset_WriteX:
    move.w  d0, recScreenX(a0)
    move.w  recScreenY(a1), d0
    btst  #VDP_TileVFlipHighByteBit, recTileAttributes(a1)
    bne.opt  PinkyRoader_PlaceCompanionOffset_MirrorY
    addi.w  #0xFFE8, d0
    bra.opt  PinkyRoader_PlaceCompanionOffset_WriteY
PinkyRoader_PlaceCompanionOffset_MirrorY:
    /* Same -24 Y on both branches; vertical flip does not mirror this offset. */
    addi.w  #0xFFE8, d0
PinkyRoader_PlaceCompanionOffset_WriteY:
    move.w  d0, recScreenY(a0)
    rts
PinkyRoader_TiltTowardsOne:
    cmpi.w  #0x1, PinkyRoader_TiltCounter.w
    bpl.opt  PinkyRoader_TiltTowardsOne_AtTarget
    addq.w  #0x1, PinkyRoader_TiltCounter.w
PinkyRoader_TiltTowardsOne_AtTarget:
    rts
PinkyRoader_TiltTowardsFloor:
    /* N-only precheck: -7 still decrements to -8; not a clamp to -7. */
    cmpi.w  #0xFFF9, PinkyRoader_TiltCounter.w
    bmi.opt  PinkyRoader_TiltTowardsFloor_AtLimit
PinkyRoader_TiltTowardsMinusOne_Decrement:
    subq.w  #0x1, PinkyRoader_TiltCounter.w
PinkyRoader_TiltTowardsFloor_AtLimit:
    rts
PinkyRoader_TiltTowardsMinusOne:
    cmpi.w  #0xFFFF, PinkyRoader_TiltCounter.w
    beq.opt  PinkyRoader_TiltTowardsMinusOne_AtTarget
    bpl.opt  PinkyRoader_TiltTowardsMinusOne_Decrement
    addq.w  #0x1, PinkyRoader_TiltCounter.w
PinkyRoader_TiltTowardsMinusOne_AtTarget:
    rts
PinkyRoader_LowerCompanion:
    movea.w  #PinkyRoader_CompanionShadowRecord, a0
    cmpi.w  #0xFFDC, PinkyShadow_VertOff.w
    bmi.opt  PinkyRoader_Companion_SetVisibleAndAnimate
    bpl.opt  PinkyRoader_LowerCompanion_StepOnCadence
PinkyRoader_LowerCompanion_CheckNegativeOffset:
    movea.w  #PinkyRoader_CompanionShadowRecord, a0
    cmpi.w  #0xFFE2, PinkyShadow_VertOff.w
    bmi.opt  PinkyRoader_Companion_AdvanceOffsetTowardZero
    cmpi.w  #0xFFE4, PinkyShadow_VertOff.w
    bmi.opt  PinkyRoader_Companion_SetVisibleAndAnimate
PinkyRoader_LowerCompanion_StepOnCadence:
    btst  #SceneFrame_ParityBit, SceneFrameCounter_LowByte.w
    bne.opt  PinkyRoader_Companion_SetVisibleAndAnimate
    subq.w  #0x1, PinkyShadow_VertOff.w
    bra.opt  PinkyRoader_Companion_SetVisibleAndAnimate
PinkyRoader_RaiseCompanion:
    movea.w  #PinkyRoader_CompanionShadowRecord, a0
    move.w  PinkyShadow_VertOff.w, d0
    bmi.opt  PinkyRoader_Companion_AdvanceOffsetTowardZero
PinkyRoader_RaiseCompanion_ClearRenderState:
    andi.w  #RecControl_RenderEnabledClearMask, recRenderState(a0)
    rts
PinkyRoader_Companion_AdvanceOffsetTowardZero:
    addq.w  #0x2, PinkyShadow_VertOff.w
    bpl.opt  PinkyRoader_RaiseCompanion_ClearRenderState
PinkyRoader_Companion_SetVisibleAndAnimate:
    ori.w  #RecControl_RenderEnabled, recRenderState(a0)
    move.w  SceneFrameCounter.w, d0
    andi.w  #0x10, d0
    bne.opt  PinkyRoader_Companion_SelectAlternateMapping
    move.l  #PinkyRoader_CompanionVisibleMappingFrame, recMappingFrame(a0)
    bra.opt  PinkyRoader_Companion_UpdateScreenPosition
PinkyRoader_Companion_SelectAlternateMapping:
    move.l  #PinkyComp_AltFrame, recMappingFrame(a0)
PinkyRoader_Companion_UpdateScreenPosition:
    move.w  recScreenX(a5), recScreenX(a0)
    move.w  recScreenY(a5), d6
    addi.w  #0x14, d6
    add.w  PinkyShadow_VertOff.w, d6
    move.w  d6, recScreenY(a0)
    move.w  PinkyRoader_FacingFlag.w, d0
    beq.opt  PinkyRoader_Companion_ClearHorizontalFlip
    bset  #VDP_TileHFlipHighByteBit, recTileAttributes(a0)
    rts
PinkyRoader_Companion_ClearHorizontalFlip:
    bclr  #VDP_TileHFlipHighByteBit, recTileAttributes(a0)
    rts
/*
 * @input A5.l DEE0 defeat follower, +48 countdown and +4A even angle 0..$1FE
 * @trash A0 A1 D0 D1 D2 D7
 * @preserve A2 A3 A4 A5 A6 D3 D4 D5 D6
 * @effect decrements lifetime, accelerates along old angle, then turns by $20
 *         toward C980; clears tile priority or sets retirement on expiry
 * Defeat birth only sets timer/angle/render/type; fractions/motion/map survive.
 * No init phase or target generation check. RAM only; SP balanced;
 * CCR path-dependent, X/N/Z/V/C may change.
 */
PinkyRoaderSupport_AimFollower_Update:
    subq.w  #0x1, PinkyAimFol_Timer(a5)
    bpl.opt  PinkyRoaderSupport_AimFollower_UpdateOrbitAndAim
    move.w  #RecControl_Retire, recRenderState(a5)
    rts
PinkyRoaderSupport_AimFollower_UpdateOrbitAndAim:
    move.b  #0xC0, recRenderPriorityBucket(a5)
    andi.w  #VDP_TilePriorityClearMask, recTileAttributes(a5)
    moveq  #0, d7
    movea.l  #SineTable, a0
    movea.l  #CosineTable, a1
    move.w  PinkyAimFol_Angle(a5), d0
    move.w  (a0, d0.w), d1
    move.w  (a1, d0.w), d2
    ext.l  d1
    ext.l  d2
    add.l  d1, recMotionY(a5)
    add.l  d2, recMotionX(a5)
    movea.w  #FixedRecordC980, a0
    move.w  recScreenX(a0), d0
    move.w  recScreenY(a0), d1
    sub.w  recScreenX(a5), d0
    sub.w  recScreenY(a5), d1
    jsr  Angle_FromDeltaXY.l
    asr.w  #0x7, d2
    andi.w  #0x1FE, d2
    sub.w  PinkyAimFol_Angle(a5), d2
    bmi.opt  PinkyRoaderSupport_AimFollower_TurnTowardTarget_CheckWrappedNegative
    cmpi.w  #0x100, d2
    bpl.opt  PinkyRoaderSupport_AimFollower_TurnTowardTarget_DecreasePhase
PinkyRoaderSupport_AimFollower_TurnTowardTarget_IncreasePhase:
    addi.w  #0x20, PinkyAimFol_Angle(a5)
    andi.w  #TrigWave_OffsetMask, PinkyAimFol_Angle(a5)
    rts
PinkyRoaderSupport_AimFollower_TurnTowardTarget_CheckWrappedNegative:
    cmpi.w  #0xFF00, d2
    bmi.opt  PinkyRoaderSupport_AimFollower_TurnTowardTarget_IncreasePhase
PinkyRoaderSupport_AimFollower_TurnTowardTarget_DecreasePhase:
    subi.w  #0x20, PinkyAimFol_Angle(a5)
    andi.w  #TrigWave_OffsetMask, PinkyAimFol_Angle(a5)
    rts
/*
 * @input A5.l fixed DEE0 finale; phase WORD 0..$20 stride four
 * @trash A0 A3 A4 D0 D1 D7
 * @preserve A1 A2 A5 A6 D2 D3 D4 D5 D6
 * @effect DE80/DF40 side records, six fixed configured-emitter births, DFA0
 *         falling piece, banner/player latches, sound/shake/camera and C980 phase
 * Init preserves root X and phase-independent fractions/private state; DE80
 * also retains tile base. Lift subtracts two from integer Y each call, then
 * launches upward. Emitters install parameters without resetting their phase;
 * DFA0 birth likewise only sets type/integer XY. Natural cleared-slot state is
 * an input, not an implicit constructor memset. Side records retire at $1C;
 * $20 retires DEE0 and writes C980 phase $4C without checking its selector.
 * No allocation, PRNG advance, direct hardware or DMA output. SP balanced;
 * CCR path-dependent, X/N/Z/V/C may change.
 */
PinkyRoaderSupport_CompanionArray_Update:
    movea.w  #ObjectPoolDE80Start, a3
    movea.w  #ObjectPoolDE80Start+0xC0, a4
    movea.w  PinkyCompArr_Phase(a5), a0
    movea.l  PinkyRoaderSupport_CompanionArray_LifecyclePhaseTable(pc, a0.w), a0
    jmp  (a0)

/*
 * Longword lifecycle dispatch table, indexed by recState(a5).
 */
PinkyRoaderSupport_CompanionArray_LifecyclePhaseTable:
    .4byte  PinkyRoaderSupport_CompanionArray_InitializeFormation /* phase $00 */
    .4byte  PinkyRoaderSupport_CompanionArray_AwaitDescentTimer /* phase $04 */
    .4byte  PinkyRoaderSupport_CompanionArray_LiftFormation /* phase $08 */
    .4byte  PinkyRoaderSupport_CompanionArray_LaunchArmChain /* phase $0C */
    .4byte  PinkyRoaderSupport_CompanionArray_AscendFormation /* phase $10 */
    .4byte  PinkyRoaderSupport_CompanionArray_ArrangeCompanionRecords /* phase $14 */
    .4byte  PinkyRoaderSupport_CompanionArray_SettleCompanionRecords /* phase $18 */
    .4byte  PinkyRoaderSupport_CompanionArray_SyncSideRecords /* phase $1C */
    .4byte  PinkyRoaderSupport_CompanionArray_RetireFormation /* phase $20 */

PinkyRoaderSupport_CompanionArray_InitializeFormation:
    addq.w  #0x4, PinkyCompArr_Phase(a5)
    move.w  #Pinky_CompTileBase|VDP_TileHFlip, recTileAttributes(a5)
    move.w  #RecControl_Hidden, recRenderState(a5)
    move.l  #PinkyCompArr_MainInitFrm, recMappingFrame(a5)
    move.b  #0xC0, recRenderPriorityBucket(a5)
    move.w  #0x130, recScreenY(a5)
    move.w  #0x40, PinkyCompArr_Timer(a5)
    move.l  #0x0, recMotionX(a5)
    move.l  #0x0, recMotionY(a5)
    move.w  #ObjectSelector_InactiveRecord, recType(a4)
    move.w  #Pinky_CompTileBase|VDP_TileHFlip, recTileAttributes(a4)
    move.w  #RecControl_RenderMovingPacked, recRenderState(a4)
    move.l  #PinkyCompArr_AuxAInitFrm, recMappingFrame(a4)
    move.b  #0xC4, recRenderPriorityBucket(a4)
    move.w  #0x0, recScreenX(a4)
    move.w  #ObjectSelector_InactiveRecord, recType(a3)
    move.w  #RecControl_RenderMovingTimedPacked, recRenderState(a3)
    move.l  #PinkyCompArr_AuxBInitAnim, recMappingFrame(a3)
    move.b  #0xB0, recRenderPriorityBucket(a3)
    move.w  #0x0, recScreenX(a3)
    ori.w  #VDP_TileHFlip, recTileAttributes(a3)
    rts
PinkyRoaderSupport_CompanionArray_AwaitDescentTimer:
    subq.w  #0x1, PinkyCompArr_Timer(a5)
    bpl.w  PinkyRoaderSupport_CompanionArray_LifecycleUpdateDone
    addq.w  #0x4, PinkyCompArr_Phase(a5)
    move.w  #RecControl_RenderMovingPacked, recRenderState(a5)
    rts
PinkyRoaderSupport_CompanionArray_LiftFormation:
    bsr.w  PinkyRoaderSupport_CompanionArray_PlaceSideRecords
    subq.w  #0x2, recScreenY(a5)
    cmpi.w  #0xF6, recScreenY(a5)
    bpl.w  PinkyRoaderSupport_CompanionArray_LifecycleUpdateDone
    addq.w  #0x4, PinkyCompArr_Phase(a5)
    move.w  #BannerMode_StageClearBegin, BannerMode.w
    bset  #PlayerEncounterTransitionLatchBit, Player1EncounterTransitionField.w
    bset  #PlayerEncounterTransitionLatchBit, Player2EncounterTransitionField.w
    rts
PinkyRoaderSupport_CompanionArray_LaunchArmChain:
    bsr.w  PinkyRoaderSupport_CompanionArray_PlaceSideRecords
    move.b  #0xC5, d0
    jsr  SoundCommandQueue_Enqueue.l
    bsr.w  PinkyRoaderSupport_CompanionArray_InstallSixRecords
    movea.w  #ObjectPoolDE80Start+0x120, a0
    move.w  #ObjectSelector_PinkyRoaderFallingPiece, recType(a0)
    move.w  recScreenX(a5), recScreenX(a0)
    move.w  recScreenY(a5), recScreenY(a0)
    addq.w  #0x4, PinkyCompArr_Phase(a5)
    move.l  #-0x4C000, recMotionY(a5)
    cmpi.w  #0x100, recScreenX(a5)
    bmi.opt  PinkyRoaderSupport_CompanionArray_LaunchPinkyRoader_SetMotionRight
    cmpi.w  #0x140, recScreenX(a5)
    bmi.w  PinkyRoaderSupport_CompanionArray_LifecycleUpdateDone
    move.l  #-0x14000, recMotionX(a5)
    rts
PinkyRoaderSupport_CompanionArray_LaunchPinkyRoader_SetMotionRight:
    move.l  #0x14000, recMotionX(a5)
    rts
PinkyRoaderSupport_CompanionArray_AscendFormation:
    bsr.w  PinkyRoaderSupport_CompanionArray_PlaceSideRecords
    cmpi.w  #0x80, recScreenY(a5)
    bpl.w  PinkyRoaderSupport_CompanionArray_LifecycleUpdateDone
    addq.w  #0x4, PinkyCompArr_Phase(a5)
    move.w  #0x80, PinkyCompArr_Timer(a5)
    move.b  #0xD8, d0
    jmp  SoundCommandQueue_Enqueue.l
PinkyRoaderSupport_CompanionArray_ArrangeCompanionRecords:
    subq.w  #0x1, PinkyCompArr_Timer(a5)
    bpl.w  PinkyRoaderSupport_CompanionArray_LifecycleUpdateDone
    addq.w  #0x4, PinkyCompArr_Phase(a5)
    move.w  #RecControl_RenderMovingPacked, recRenderState(a5)
    move.w  #RecControl_RenderMovingPacked, recRenderState(a3)
    move.w  #RecControl_RenderMovingPacked, recRenderState(a4)
    move.l  #PinkyCompArr_MainPatFrm, recMappingFrame(a5)
    move.l  #PinkyCompArr_AuxBPatFrm, recMappingFrame(a3)
    move.l  #PinkyCompArr_AuxAPatFrm, recMappingFrame(a4)
    move.w  #0x118, recScreenX(a5)
    move.w  #0x110, recScreenX(a3)
    move.w  #0x108, recScreenX(a4)
    move.w  #0x88, recScreenY(a5)
    move.w  #0x90, recScreenY(a3)
    move.w  #0x86, recScreenY(a4)
    move.l  #0x1C00, recMotionX(a5)
    move.l  #0x2000, recMotionX(a3)
    move.l  #0x2400, recMotionX(a4)
    move.l  #0x6200, recMotionY(a5)
    move.l  #0x6000, recMotionY(a3)
    move.l  #0x6200, recMotionY(a4)
    rts
PinkyRoaderSupport_CompanionArray_SettleCompanionRecords:
    cmpi.w  #0xB0, recScreenY(a5)
    bmi.opt  PinkyRoaderSupport_CompanionArray_LifecycleUpdateDone
    addq.w  #0x4, PinkyCompArr_Phase(a5)
    move.l  #PinkyCompArr_MainSetFrm, recMappingFrame(a5)
    move.l  #PinkyCompArr_AuxBSetFrm, recMappingFrame(a3)
    move.l  #PinkyCompArr_AuxASetFrm, recMappingFrame(a4)
    rts
PinkyRoaderSupport_CompanionArray_SyncSideRecords:
    cmpi.w  #0xC0, recScreenY(a5)
    bmi.opt  PinkyRoaderSupport_CompanionArray_LifecycleUpdateDone
    addq.w  #0x4, PinkyCompArr_Phase(a5)
    move.w  #RecControl_RenderPacked|RecControl_TimedMapping, recRenderState(a5)
    move.l  #PinkyCompArr_MainFinAnim, recMappingFrame(a5)
    move.w  #0x0, recWordMappingTimer(a5)
    move.w  #RecControl_Retire, recRenderState(a3)
    move.w  #RecControl_Retire, recRenderState(a4)
    move.w  #0x1D, PinkyCompArr_Timer(a5)
    move.w  recScreenX(a3), recScreenX(a5)
    move.w  recScreenY(a3), recScreenY(a5)
    move.b  #0xC5, d0
    jmp  SoundCommandQueue_Enqueue.l
PinkyRoaderSupport_CompanionArray_RetireFormation:
    subq.w  #0x1, PinkyCompArr_Timer(a5)
    bpl.opt  PinkyRoaderSupport_CompanionArray_LifecycleUpdateDone
    move.w  #RecControl_Retire, recRenderState(a5)
    move.w  #0x4C, (PinkyRoader_ChainHeadRecord+PinkyRoader_LifecyclePhase).w
PinkyRoaderSupport_CompanionArray_LifecycleUpdateDone:
    rts
PinkyRoaderSupport_CompanionArray_PlaceSideRecords:
    move.w  recScreenX(a5), d0
    move.w  d0, d1
    addi.w  #0xC, d0
    subi.w  #0xC, d1
    move.w  d0, recScreenX(a3)
    move.w  d1, recScreenX(a4)
    move.w  recScreenY(a5), d0
    move.w  d0, d1
    subi.w  #0x12, d0
    subi.w  #0x14, d1
    move.w  d0, recScreenY(a3)
    move.w  d1, recScreenY(a4)
    rts
/*
 * Build six fixed selector-$0214 input records. Each converts itself to the
 * first moving appearance child and requests four or three more from D400.
 * The common layout is shared with its handler, not a Pinky-only record union.
 */
PinkyRoaderSupport_CompanionArray_InstallSixRecords:
    move.w  #0x10, ScreenShakeXCountdown.w
    move.w  #0x100, SceneCamera_PlaneB_X.w
    movea.w  #FixedRecordC9E0, a0
    moveq  #4, d0
    moveq  #12, d1
    move.w  #0x5, d7
PinkyRoaderSupport_CompanionArray_InstallSixRecords_InitializeRecord:
    move.w  #ObjectSelector_ConfiguredRadialChildEmitter, recType(a0)
    move.w  PinkyRoader_ChainHeadScreenX.w, recScreenX(a0)
    move.w  #0x140, recScreenY(a0)
    move.w  #0xFFC0, ConfiguredRadialChildEmitter_AngleStep(a0)
    move.l  #AppearanceScript_BurstPal0, ConfiguredRadialChildEmitter_AppearanceScript(a0)
    btst  #0x0, d7
    bne.opt  PinkyRoaderSupport_CompanionArray_InstallSixRecords_SetAlternatePhase
    move.w  #0x0, ConfiguredRadialChildEmitter_AnglePhase(a0)
    move.w  #0x4, ConfiguredRadialChildEmitter_AdditionalChildCount(a0)
    bra.opt  PinkyRoaderSupport_CompanionArray_InstallSixRecords_SetVelocityScales
PinkyRoaderSupport_CompanionArray_InstallSixRecords_SetAlternatePhase:
    move.w  #0x1E0, ConfiguredRadialChildEmitter_AnglePhase(a0)
    move.w  #0x3, ConfiguredRadialChildEmitter_AdditionalChildCount(a0)
PinkyRoaderSupport_CompanionArray_InstallSixRecords_SetVelocityScales:
    move.w  d0, ConfiguredRadialChildEmitter_VelocityXScale(a0)
    move.w  d1, ConfiguredRadialChildEmitter_VelocityYScale(a0)
    addq.w  #0x8, d0
    addq.w  #0x6, d1
    lea.l  ObjectRecordSize(a0), a0
    dbra  d7, PinkyRoaderSupport_CompanionArray_InstallSixRecords_InitializeRecord
    rts
/*
 * @input A5.l DFA0 falling piece; phase WORD 0/4/8, retained position fractions
 * @trash A0 D0 D1 D2
 * @preserve A1 A2 A3 A4 A5 A6 D3 D4 D5 D6 D7
 * @effect eighth-frame D400 trails BEFORE dispatch, motion/Y, sound and
 *         SceneTransitionFlags primary-complete bit on final landing
 * One direct tile $287 is resident on opening $4000 / Stage 5 $5000 sheets.
 * Gravity +$3000; descending Y>=$14C clamps only integer Y. VY >=$4000
 * bounces with -(VY)/2; smaller speed clears motion and enters phase8 HOLD.
 * Hold is RTS, not retirement, and still runs the pre-dispatch trail emitter.
 * No direct hardware/DMA output. SP balanced; CCR path-dependent, X/N/Z/V/C.
 */
PinkyRoaderSupport_FallingPiece_Update:
    move.w  recScreenX(a5), d1
    move.w  recScreenY(a5), d2
    jsr  ImpactTrailRecord_SpawnEveryEightFramesNearPosition.l
    movea.w  PinkyFallPiece_Phase(a5), a0
    movea.l  PinkyRoaderSupport_FallingPiece_LifecyclePhaseTable(pc, a0.w), a0
    jmp  (a0)

/*
 * Longword lifecycle dispatch table, indexed by recState(a5).
 */
PinkyRoaderSupport_FallingPiece_LifecyclePhaseTable:
    .4byte  PinkyRoaderSupport_FallingPiece_Initialize /* phase $00 */
    .4byte  PinkyRoaderSupport_FallingPiece_FallAndBounce /* phase $04 */
    .4byte  PinkyRoaderSupport_FallingPiece_HoldAfterLanding /* phase $08 */

PinkyRoaderSupport_FallingPiece_Initialize:
    addq.w  #0x4, PinkyFallPiece_Phase(a5)
    move.w  #RecControl_RenderMoving, recRenderState(a5)
    move.w  #0x687|VDP_TilePalette3, recTileAttributes(a5)
    move.w  #SingleSprite_Size8x8, recSingleSpriteSizeAndLink(a5)
    move.w  #SingleSprite_Center8x8, recSingleSpriteXOffset(a5)
    move.l  #-0x20000, recMotionY(a5)
    cmpi.w  #0x120, recScreenX(a5)
    bpl.opt  PinkyRoaderSupport_FallingPiece_Initialize_SetMotionLeft
    move.l  #0xE000, recMotionX(a5)
    rts
PinkyRoaderSupport_FallingPiece_Initialize_SetMotionLeft:
    move.l  #-0xE000, recMotionX(a5)
    rts
PinkyRoaderSupport_FallingPiece_FallAndBounce:
    addi.l  #0x3000, recMotionY(a5)
    bmi.opt  PinkyRoaderSupport_FallingPiece_FallAndBounce_ContinueMotion
    cmpi.w  #0x14C, recScreenY(a5)
    bmi.opt  PinkyRoaderSupport_FallingPiece_FallAndBounce_ContinueMotion
    move.w  #0x14C, recScreenY(a5)
    move.l  recMotionY(a5), d0
    cmpi.l  #0x4000, d0
    bpl.opt  PinkyRoaderSupport_FallingPiece_FallAndBounce_BounceAtLanding
    addq.w  #0x4, PinkyFallPiece_Phase(a5)
    clr.l  recMotionX(a5)
    clr.l  recMotionY(a5)
    bset  #SceneTransition_PrimaryEventCompleteBit, SceneTransitionFlags.w
    rts
PinkyRoaderSupport_FallingPiece_FallAndBounce_BounceAtLanding:
    neg.l  d0
    asr.l  #0x1, d0
    move.l  d0, recMotionY(a5)
    move.b  #0xDC, d0
    jmp  SoundCommandQueue_Enqueue.l
PinkyRoaderSupport_FallingPiece_FallAndBounce_ContinueMotion:
    rts
PinkyRoaderSupport_FallingPiece_HoldAfterLanding:
    rts
