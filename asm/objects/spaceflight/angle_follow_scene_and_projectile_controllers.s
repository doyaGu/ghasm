/* MODULE OWNERSHIP */
/* @module angle_follow_scene_and_projectile_controllers $04C6A2 $04E528 */
/* @region m68k_code collision_marked_projectile_update $04C6A2 $04CADE */
/* @region structured_data delayed_homing_chaser_vertical_spawn_velocities $04CADE $04CAEE */
/* @region m68k_code delayed_homing_chaser_vertical_steering $04CAEE $04CD02 */
/* @region structured_data difficulty_projectile_emitter_spawn_profiles $04CD02 $04CD34 */
/* @region m68k_code alternating_projectile_emitter_update $04CD34 $04CFC8 */
/* @region structured_data timed_burst_emitter_cooldown_and_speed_tables $04CFC8 $04CFE8 */
/* @region m68k_code random_trajectory_body_update $04CFE8 $04D244 */
/* @region pointer_table angle_follow_formation_scene_lifecycle_phase_table $04D244 $04D2C4 */
/* @region m68k_code angle_follow_formation_scene_tile_bootstrap $04D2C4 $04D2F6 */
/* @region structured_data angle_follow_formation_scene_tile_load_command $04D2F6 $04D300 */
/* @region m68k_code angle_follow_formation_scene_lifecycle_phases $04D300 $04DEAA */
/* @region structured_data angle_follow_formation_scene_attack_phase_by_index $04DEAA $04DEB8 */
/* @region m68k_code angle_follow_formation_scene_hitbox_application $04DEB8 $04DEDC */
/* @region structured_data angle_follow_formation_scene_opening_hitbox $04DEDC $04DF22 */
/* @region m68k_code angle_follow_formation_scene_child_hitbox_application $04DF22 $04DF46 */
/* @region structured_data angle_follow_formation_scene_child_hitbox $04DF46 $04DF5A */
/* @region m68k_code angle_follow_formation_scene_transient_child_spawner $04DF5A $04E528 */
/* @external AngleFollowRecordBatch_InitializeKeepPriority $0272DC */
/* @external SharedAngleFollow_OpeningDescriptors $04E528 */
/* @external SharedAngleFollow_OpeningSecondaryDescriptors $04E53C */
/* @external SharedAngleFollow_OpeningRadiusLimits $04E56C */
/* @external SharedAngleFollow_OpeningSecondaryRadiusLimits $04E571 */
/* @external SevenForceSoldier_RecordParameters $027B30 */
/* @external SharedAngleFollow_SecondaryRecordParameters $027B52 */
/* @external SharedAngleFollow_PaletteData $027FC2 */
/* @external AngleFollowFormation_ExtendedPaletteData $027FCE */
/* @external AngleFollowInlineFrame_Tile318 $027AC8 */
/* @external AngleFollowInlineFrame_Tile31C $027ACE */
/* @external SevenForceTails_RecordParameters $027C4C */
/* @external SevenForceTails_SecondaryRecordParameters $027C60 */
/* @external SevenForceTiger_RecordParameters $027CCE */
/* @external SevenForceTiger_SecondaryRecordParameters $027CE4 */
/* @external SevenForceTiger_TertiaryRecordParameters $027CF0 */
/* @external SevenForceBlaster_RecordParameters $027D7A */
/* @external SevenForceEagle_RecordParameters $027E30 */
/* @external SevenForceUrchin_RecordParameters $027EB6 */
/* @external SevenForceUrchin_SecondaryRecordParameters $027EC8 */
/* @external SevenForceCrab_RecordParameters $027F4C */
/* @external SevenForceTails_AngleTweenScript $027C68 */
/* @external SharedAngleFollow_OpeningAngleTargets $04E57E */
/* @external AngleFollowFormation_AttackDriftAngleTargets $04E590 */
/* @external AngleFollowFormation_MeleeTransitionAngleTargets $04E5A2 */
/* @external AngleTween_Begin $0273CA */
/* @external AngleTween_Clear $027638 */
/* @external Angle_FromDeltaXY $003202 */
/* @external Angle_QuantizeD2To16 $02A252 */
/* @external AwardScore $0035D6 */
/* @external SceneWorkspace8000_ClearWithD7 $02A322 */
/* @external CommandStream_Setup $002478 */
/* @external FindFreeRecord_CE00 $055F6A */
/* @external FindFreeRecord_CheckCurrentAndNext16 $056032 */
/* @external FindFreeRecord_CheckCurrentAndNext3 $0560B4 */
/* @external FindFreeRecord_CheckCurrentAndNext5 $0560A0 */
/* @external FindFreeRecord_D400 $055FC0 */
/* @external SevenForce_AdvanceThreeSlotTweenAndSpreadAngles $024B40 */
/* @external SevenForce_BuildThreeHistorySpritePairs $0242FA */
/* @external SevenForce_OscillatePairedJointAngles $025080 */
/* @external SevenForce_LoadBlasterJointAngles $025634 */
/* @external SevenForce_LoadEagleJointAngles $026246 */
/* @external SevenForce_ResetTigerJointPose $024CA2 */
/* @external SevenForce_ScheduleTigerJointTweens $0251A2 */
/* @external SevenForce_SetPrimaryJointAngleFan $025B68 */
/* @external SevenForce_SetSecondaryJointAngleFan $025B5A */
/* @external SevenForce_SpreadTigerJointAngles $025256 */
/* @external SevenForce_LoadCrabJointAngles $025D58 */
/* @external SevenForce_TickSoldierTweenAndSpreadAngles $024126 */
/* @external SevenForce_ApplyCrabRadiusWave $025D9E */
/* @external SceneEventTimelineController_PulsePaletteFromFrame $048F78 */
/* @external SceneEventTimelineController_PulseTwoRunsFromFrame $048FEA */
/* @external AngleFollowFormation_EarlyPrimaryDescriptors $04E5B4 */
/* @external AngleFollowFormation_EarlyPrimaryRadiusLimits $04E5EC */
/* @external AngleFollowFormation_EarlySecondaryDescriptors $04E5DC */
/* @external AngleFollowFormation_EarlySecondaryRadiusLimits $04E5F6 */
/* @external AngleFollowFormation_SecondPrimaryDescriptors $04E5FA */
/* @external AngleFollowFormation_SecondPrimaryRadiusLimits $04E62E */
/* @external AngleFollowFormation_SecondSecondaryDescriptors $04E60E */
/* @external AngleFollowFormation_SecondSecondaryRadiusLimits $04E633 */
/* @external AngleFollowFormation_SecondTertiaryDescriptors $04E626 */
/* @external AngleFollowFormation_SecondTertiaryRadiusLimits $04E639 */
/* @external AngleFollowFormation_MidPrimaryDescriptors $04E6D2 */
/* @external AngleFollowFormation_MidPrimaryRadiusLimits $04E6F6 */
/* @external AngleFollowFormation_MidSecondaryDescriptors $04E6D6 */
/* @external AngleFollowFormation_MidSecondaryRadiusLimits $04E6F7 */
/* @external AngleFollowFormation_MainDescriptors $04E700 */
/* @external AngleFollowFormation_MainRadiusLimits $04E740 */
/* @external AngleFollowFormation_WideDescriptors $04E63C */
/* @external AngleFollowFormation_WideRadiusLimits $04E6B4 */
/* @external AngleFollowFormation_ExtendedDescriptors $04E750 */
/* @external AngleFollowFormation_ExtendedRadiusLimits $04E7AC */
/* @external TargetingMath_AimAtPlayerToAngle $04C11C */
/* @external OrbitingBank_AllocateFromFixedPool $04BF98 */
/* @external MovingBody_InitializeInPlaceWithVelocity $04C358 */
/* @external AimedProjectile_AimAtPlayer $04C428 */
/* @external ArenaBounds_RetireOutside $04C3EA */
/* @external DifficultyProjectile_SpawnAimedShotOnHardOrExpert $04C158 */
/* @external ProjectileFan_SpawnAimedByDifficulty $04C23C */
/* @external RadialProjectile_SpawnSixteenShotRing $04C1D8 */
/* @external RadialProjectile_SpawnEightShotRing $04C1A6 */
/* @external DifficultyProjectile_SpawnAimedShotAtPlayer $04C16E */
/* @external AimedProjectile_InitializeAtAngle $04C44A */
/* @external AppearanceScriptStep_BurstPal3Frames $05663C */
/* @external AppearanceScript_BurstPal0 $05639C */
/* @external AppearanceScript_BurstPal0Flicker $0563EE */
/* @external AppearanceScript_ImpactFlashPal0Fast $0565F6 */
/* @external AppearanceScript_BurstPal3 $05663A */
/* @external AppearanceScript_AngleFollowSceneAndProjectileControllers_01 $056618 */
/* @external OrbitingInitializer_Record07 $04C550 */
/* @external SevenForce_AngleFollowPaletteBlock $027FDA */
/* @external BannerMessageList_SpaceflightSevenForce $039AB0 */
/* @external OrbitingInitializer_Record08 $04C566 */
/* @external OrbitingInitializer_Record09 $04C57C */
/* @external OrbitingInitializer_Record0A $04C592 */
/* @external OrbitingInitializer_Record0B $04C5A8 */
/* @external OrbitingInitializer_Record0F $04C5FA */
/* @external OrbitingInitializer_FullRecordAndAdvance $04C4A6 */
/* @external PackedSpriteFrame_SharedPackedTiming_01 $0E09C6 */
/* @external PackedSpriteFrame_AngleFollowSceneAndProjectileControllers_02 $0E09D8 */
/* @external PackedSpriteFrame_AngleFollowSceneAndProjectileControllers_01 $0E09F6 */
/* @external PaletteFadePair_LoadFromStream $0277BE */
/* @external PaletteFadePair_TickOrRestore $02776E */
/* @external PickTargetPlayerByFrameBit $029E9C */
/* @external RequestSoundCAEveryEighthFrame $02A262 */
/* @external RetireNonmatchingRecordsInAllPools $02A0E0 */
/* @external SoundCommandQueue_Enqueue $003196 */
/* @external SineTable $02977C */
/* @external CosineTable $0297FC */
/* @external AngleFollowFormationSceneTiles_VRAM6000 $0FAD16 */
/* @external VdpDmaQueue_Append4x4Block $001AB0 */
/* @external RadialChild_ConvertToDefeatEffect $04C662 */
/* END MODULE OWNERSHIP */
/*
 * The angle-follow formation scene (ObjectSelector_AngleFollowFormationScene, $0488)
 * and the seventeen smaller objects it and its neighbours build: eighteen handlers
 * for twenty-four selectors (StartupSpreadProjectile serves $0464/$046C/$0470/$0474,
 * RandomTrajectoryBody $04B8/$0510, LifetimeBurstEmitter $04BC/$0524/$0528). Shared
 * targeting, projectile and allocation helpers live in arena_pattern_record_support.s;
 * staged_arena_record_initializer.s owns the descriptor copier five handlers reach.
 * SceneEventTimelineController_InstallFinalActor (spaceflight/scene_event_timeline.s)
 * rewrites the scene-events record into the scene, which builds angle-follow record
 * batches, tweens their angles and pulses the palette; its phase graph sits beside
 * its phase table. Phase $2C also owns a type-
 * $0250 child lane at $FFFFCF20 allocated from the $D820..$DE20 pool.
 * AngleFollowFormationScene_BeginTweenNineSlots is the one entry used from outside
 * (angle_follow_system.s at $0278AE).
 * The countdown startup/contact/bounce family is rooted at fixed C9E0. Other
 * child chains retain their per-entry boundaries; callers of the shared scene
 * phases $08/$18 and $14/$1C are not distinguished.
 * Every entry takes A5 = own record and preserves A5; none has a public CCR result
 * or makes direct hardware writes.
 */

    .section .rom.angle_follow_scene_and_projectile_controllers,"ax",@progbits

    .global AngleFollowFormationScene_Update
    .global AngleFollowFormationScene_BeginTweenNineSlots
    .global CollisionMarkedProjectile_Update
    .global BouncingProjectile_Update
    .global StartupSpreadProjectile_Update
    .global SineSteeringProjectile_Update
    .global DelayedHomingChaser_Update
    .global RadialProjectile_Update
    .global TimedReleaseProjectile_Update
    .global HorizontalEntryProjectile_Update
    .global ArenaEdgeDrifter_Update
    .global DifficultyProjectileEmitter_Update
    .global AlternatingProjectileEmitter_Update
    .global AcceleratingBurstBody_Update
    .global TimedBurstEmitter_Update
    .global RandomTrajectoryBody_Update
    .global LifetimeBurstEmitter_Update
    .global AngleBurstFragment_Update
    .global ReversedBurstProjectile_Update

    .extern AngleFollowRecordBatch_InitializeKeepPriority
    .extern BannerMessageList_SpaceflightSevenForce
    .extern SharedAngleFollow_OpeningDescriptors
    .extern SharedAngleFollow_OpeningSecondaryDescriptors
    .extern SharedAngleFollow_OpeningRadiusLimits
    .extern SharedAngleFollow_OpeningSecondaryRadiusLimits
    .extern SevenForceSoldier_RecordParameters
    .extern SharedAngleFollow_SecondaryRecordParameters
    .extern SharedAngleFollow_PaletteData
    .extern AngleFollowFormation_ExtendedPaletteData
    .extern AngleFollowInlineFrame_Tile318
    .extern AngleFollowInlineFrame_Tile31C
    .extern SevenForceTails_RecordParameters
    .extern SevenForceTails_SecondaryRecordParameters
    .extern SevenForceTiger_RecordParameters
    .extern SevenForceTiger_SecondaryRecordParameters
    .extern SevenForceTiger_TertiaryRecordParameters
    .extern SevenForceBlaster_RecordParameters
    .extern SevenForceEagle_RecordParameters
    .extern SevenForceUrchin_RecordParameters
    .extern SevenForceUrchin_SecondaryRecordParameters
    .extern SevenForceCrab_RecordParameters
    .extern SevenForceTails_AngleTweenScript
    .extern SharedAngleFollow_OpeningAngleTargets
    .extern AngleFollowFormation_AttackDriftAngleTargets
    .extern AngleFollowFormation_MeleeTransitionAngleTargets
    .extern AngleTween_Begin
    .extern AngleTween_Clear
    .extern Angle_FromDeltaXY
    .extern Angle_QuantizeD2To16
    .extern AwardScore
    .extern SceneWorkspace8000_ClearWithD7
    .extern CommandStream_Setup
    .extern FindFreeRecord_CE00
    .extern FindFreeRecord_CheckCurrentAndNext16
    .extern FindFreeRecord_CheckCurrentAndNext3
    .extern FindFreeRecord_CheckCurrentAndNext5
    .extern FindFreeRecord_D400
    .extern SevenForce_AdvanceThreeSlotTweenAndSpreadAngles
    .extern SevenForce_BuildThreeHistorySpritePairs
    .extern SevenForce_OscillatePairedJointAngles
    .extern SevenForce_LoadBlasterJointAngles
    .extern SevenForce_LoadEagleJointAngles
    .extern SevenForce_ResetTigerJointPose
    .extern SevenForce_ScheduleTigerJointTweens
    .extern SevenForce_SetPrimaryJointAngleFan
    .extern SevenForce_SetSecondaryJointAngleFan
    .extern SevenForce_SpreadTigerJointAngles
    .extern SevenForce_LoadCrabJointAngles
    .extern SevenForce_TickSoldierTweenAndSpreadAngles
    .extern SevenForce_ApplyCrabRadiusWave
    .extern SceneEventTimelineController_PulsePaletteFromFrame
    .extern SceneEventTimelineController_PulseTwoRunsFromFrame
    .extern AngleFollowFormation_EarlyPrimaryDescriptors
    .extern AngleFollowFormation_EarlyPrimaryRadiusLimits
    .extern AngleFollowFormation_EarlySecondaryDescriptors
    .extern AngleFollowFormation_EarlySecondaryRadiusLimits
    .extern AngleFollowFormation_SecondPrimaryDescriptors
    .extern AngleFollowFormation_SecondPrimaryRadiusLimits
    .extern AngleFollowFormation_SecondSecondaryDescriptors
    .extern AngleFollowFormation_SecondSecondaryRadiusLimits
    .extern AngleFollowFormation_SecondTertiaryDescriptors
    .extern AngleFollowFormation_SecondTertiaryRadiusLimits
    .extern AngleFollowFormation_MidPrimaryDescriptors
    .extern AngleFollowFormation_MidPrimaryRadiusLimits
    .extern AngleFollowFormation_MidSecondaryDescriptors
    .extern AngleFollowFormation_MidSecondaryRadiusLimits
    .extern AngleFollowFormation_MainDescriptors
    .extern AngleFollowFormation_MainRadiusLimits
    .extern AngleFollowFormation_WideDescriptors
    .extern AngleFollowFormation_WideRadiusLimits
    .extern AngleFollowFormation_ExtendedDescriptors
    .extern AngleFollowFormation_ExtendedRadiusLimits
    .extern TargetingMath_AimAtPlayerToAngle
    .extern OrbitingBank_AllocateFromFixedPool
    .extern MovingBody_InitializeInPlaceWithVelocity
    .extern AimedProjectile_AimAtPlayer
    .extern ArenaBounds_RetireOutside
    .extern DifficultyProjectile_SpawnAimedShotOnHardOrExpert
    .extern ProjectileFan_SpawnAimedByDifficulty
    .extern RadialProjectile_SpawnSixteenShotRing
    .extern RadialProjectile_SpawnEightShotRing
    .extern DifficultyProjectile_SpawnAimedShotAtPlayer
    .extern AimedProjectile_InitializeAtAngle
    .extern AppearanceScriptStep_BurstPal3Frames
    .extern AppearanceScript_BurstPal0
    .extern AppearanceScript_BurstPal0Flicker
    .extern AppearanceScript_ImpactFlashPal0Fast
    .extern AppearanceScript_BurstPal3
    .extern AppearanceScript_AngleFollowSceneAndProjectileControllers_01
    .extern OrbitingInitializer_Record07
    .extern SevenForce_AngleFollowPaletteBlock
    .extern OrbitingInitializer_Record08
    .extern OrbitingInitializer_Record09
    .extern OrbitingInitializer_Record0A
    .extern OrbitingInitializer_Record0B
    .extern OrbitingInitializer_Record0F
    .extern OrbitingInitializer_FullRecordAndAdvance
    .extern PackedSpriteFrame_SharedPackedTiming_01
    .extern PackedSpriteFrame_AngleFollowSceneAndProjectileControllers_02
    .extern PackedSpriteFrame_AngleFollowSceneAndProjectileControllers_01
    .extern PaletteFadePair_LoadFromStream
    .extern PaletteFadePair_TickOrRestore
    .extern PickTargetPlayerByFrameBit
    .extern RequestSoundCAEveryEighthFrame
    .extern RetireNonmatchingRecordsInAllPools
    .extern SoundCommandQueue_Enqueue
    .extern AngleFollowFormationSceneTiles_VRAM6000
    .extern VdpDmaQueue_Append4x4Block
    .extern RadialChild_ConvertToDefeatEffect

    .extern SineTable
    .extern CosineTable
    .include "../../gnu/shared_routines.inc"
    .include "../../gnu/game_ram.inc"
    .include "../../gnu/objects/countdown_fields.inc"
    .include "../../gnu/objects/record_fields.inc"
#include "../../gnu/objects/collision_fields.inc"
    .include "../../gnu/objects/render_fields.inc"
    .include "../../gnu/objects/selectors.inc"
    .include "../../gnu/objects/linked_attack_body_fields.inc"
    .include "../../gnu/objects/angle_follow_fields.inc"
    .include "../../gnu/objects/scene_projectile_fields.inc"
    .include "../../gnu/stages/spaceflight.inc"
    .include "../../gnu/banner_modes.inc"
    .include "../../gnu/hardware/vdp.inc"
    .include "../../gnu/trig_wave.inc"
    .include "../../gnu/game_vdp.inc"

/* Type-specific views of the shared 0x60-byte object record.  Fields that
 * change meaning during a type transition use neutral union names; the
 * renderer and collision views above cover the engine-owned bytes. */
    .equ SceneProjectileRecord_LifecyclePhase, 0x04
    .equ SceneProjectileRecord_AppearanceOrLifetime, 0x48
    .equ SceneProjectileRecord_TimerOrVelocityY, 0x4A
    .equ SceneProjectileRecord_PhaseOrVelocityX, 0x4C
    .equ SceneProjectileRecord_FlinchOrVelocityY, 0x50
    .equ SceneProjectileRecord_AngleOrVariant, 0x54
    .equ DiffEmit_PrimaryFrame, PackedSpriteFrame_SharedPackedTiming_01
    .equ DiffEmit_SecondaryFrame, PackedSpriteFrame_AngleFollowSceneAndProjectileControllers_02
    .equ DiffEmit_DedicatedFrame, PackedSpriteFrame_AngleFollowSceneAndProjectileControllers_01
    .equ AltEmit_DrifterFrame, PackedSpriteFrame_AngleFollowSceneAndProjectileControllers_02
    .equ SceneProjectileRecord_AngleOrAnimationTimer, 0x56

    .equ CollisionMarkedProjectile_LifecyclePhase, 0x04
    .equ CollisionMarkedProjectile_AppearanceScript, 0x48
    .equ BouncingProjectile_LifecyclePhase, 0x04
    .equ BounceProj_BudgetOrScript, 0x48
    .equ StartupSpreadProjectile_LifecyclePhase, 0x04
    .equ StartupSpreadProjectile_StartupTimer, 0x48

    .equ AngleFollowFormationScene_LifecyclePhase, 0x04
    .equ AfScene_Phase_InitTiles, 0x00
    .equ AfScene_Phase_QueueOpenRows, 0x04
    .equ AfScene_Phase_InstallOpen, 0x08
    .equ AfScene_Phase_FlinchWait, 0x0C
    .equ AfScene_Phase_ApplyAttack, 0x10
    .equ AfScene_Phase_DriftFirst, 0x14
    .equ AfScene_Phase_ReinstallOpen, 0x18
    .equ AfScene_Phase_DriftLoop, 0x1C
    .equ AfScene_Phase_MeleeTrans, 0x20
    .equ AfScene_Phase_SideFrag, 0x24
    .equ AfScene_Phase_PickEarly, 0x28
    .equ AfScene_Phase_BurstTween, 0x2C
    .equ AfScene_Phase_PickSecond, 0x30
    .equ AfScene_Phase_VertDrift, 0x34
    .equ AfScene_Phase_InitMid, 0x38
    .equ AfScene_Phase_FanSpread, 0x3C
    .equ AfScene_Phase_PickMain, 0x40
    .equ AfScene_Phase_DescAngle, 0x44
    .equ AfScene_Phase_CamRadial, 0x48
    .equ AfScene_Phase_InitWide, 0x4C
    .equ AfScene_Phase_CounterRot, 0x50
    .equ AfScene_Phase_InitExtended, 0x54
    .equ AfScene_Phase_GapReverse, 0x58
    .equ AfScene_Phase_QueueTrans, 0x5C
    .equ AfScene_Phase_RebuildTrans, 0x60
    .equ AfScene_Phase_ToBanner, 0x64
    .equ AfScene_Phase_WaitBanner, 0x68
    .equ AfScene_Phase_ExitBanner, 0x6C
    .equ AfScene_Phase_PostBanner, 0x70
    .equ AfScene_Phase_InitDefeat, 0x74
    .equ AfScene_Phase_DefeatFall, 0x78
    .equ AfScene_Phase_Retire, 0x7C
    .equ AfScene_SubPhaseTimer, 0x4A
    .equ AngleFollowFormationScene_FlinchTimer, 0x50
    .equ AngleFollowFormationScene_AttackSideFlag, 0x54
    .equ AngleFollowFormationScene_FormationAngle, 0x56
    .equ AfScene_TweenScript, 0x58
    .equ AngleFollowFormationScene_FormationFlags, 0x5C
    .equ AngleFollowFormationScene_AttackMask, 0x5D
    .equ AfScene_TweenPhase, 0x5E
    .equ AfScene_DefeatMotionYFrac, 0x1E

/*
 * The selector-$0488 controller also borrows the shared scene workspace at
 * $FFFF8040-$FFFF8050.  These are phase-specific overlays, not a second
 * object record: the angle/follow constructor uses $8040 as a render seed,
 * while history birth reads it as radius and the attack chooser as next phase.
 * Construction uses AngleFollowBatch_AttributeSeed from angle_follow_fields.inc;
 * the history-pair builder uses PackedSpriteHistory_BirthRadius. Neither saves
 * the prior $8040 view. An attack chooser must publish PendingAttackPhase AFTER
 * those synchronous births and before phase $10 consumes it. Timers below do
 * not overlap those constructor words. Phase $00 clears transition flags and
 * the +$5C flag/mask pair, not all scratch; phase $7C clears the whole overlay.
 */
    .equ AngleFollowFormationScene_PendingAttackPhase, SceneWorkspace8000+0x40
    .equ AngleFollowFormationScene_PhaseTimer, SceneWorkspace8000+0x48
    .equ AngleFollowFormationScene_AttackCadenceTimer, SceneWorkspace8000+0x4A
    .equ AngleFollowFormationScene_RowRotationPhase, SceneWorkspace8000+0x4C
    .equ AngleFollowFormationScene_BannerExitTimer, SceneWorkspace8000+0x4E
    .equ AngleFollowFormationScene_TransitionFlags, SceneWorkspace8000+0x50
    /* Memory bit operations address the BYTE at $8050, not WORD bit numbers.
     * The phase-zero CLR.W also clears the adjacent low byte at $8051. */
    .equ AfTrans_DriftLowerBit, 1
    .equ AfTrans_ClampArenaBit, 2
    .equ AfTrans_DefeatEnableBit, 3
    .equ AngleFollowFormationScene_SpawnAnchorX, MainObjectPoolStart+0x300+recScreenX
    .equ AngleFollowFormationScene_SpawnAnchorY, MainObjectPoolStart+0x300+recScreenY

/* The $0250 updater consumes these two constructor words as a flash cadence
 * mask and a frame lifetime.  They share the +$48/+4A union with other types,
 * but this pair is stable for every child emitted by AngleFollowFormationScene_RunChildBurstAndAdvanceTween. */
    .equ AfChild_FlashMask, 0x48
    .equ AfChild_Lifetime, 0x4A
    .equ AfChild_FlashEvery2, 0x01

/* One-hot Seven Force form bits: +$5C (FormationFlags high byte) holds the previous
 * form and +$5D (AttackMask low byte) holds the current form, matching
 * AngleFollowFormationScene_AttackPhaseByRandomIndex indices 0..6. */
    .equ AfForm_SoldierBit, 0
    .equ AfForm_TigerBit, 1
    .equ AfForm_TailsBit, 2
    .equ AfForm_UrchinBit, 3
    .equ AfForm_CrabBit, 4
    .equ AfForm_EagleBit, 5
    .equ AfForm_BlasterBit, 6
    .equ AfForm_PrevTailsToTiger, (1<<(AfForm_TailsBit+8))|(1<<AfForm_TigerBit)
    .equ AfForm_PrevTigerToTails, (1<<(AfForm_TigerBit+8))|(1<<AfForm_TailsBit)
    .equ AfForm_PrevEagleCrabTails, (1<<(AfForm_EagleBit+8))|(1<<(AfForm_CrabBit+8))|(1<<(AfForm_TailsBit+8))
    .equ AfForm_PrevEagleCrabTiger, (1<<(AfForm_EagleBit+8))|(1<<(AfForm_CrabBit+8))|(1<<(AfForm_TigerBit+8))
    .equ AfForm_PrevSolTigerTails, (1<<(AfForm_TailsBit+8))|(1<<(AfForm_TigerBit+8))|(1<<(AfForm_SoldierBit+8))
    .equ AfForm_PrevBlasterUrchin, (1<<(AfForm_BlasterBit+8))|(1<<(AfForm_UrchinBit+8))
    /* AttackSideFlag (+$54): 0x0000 = right, 0x0100 = left. */
    .equ AfSide_Left, 0x0100
    /* Projectile/emitter local bit, toggle, and phase constants. */
    .equ SineProj_BlinkVisibleBit, 0
    .equ AltEmit_ToggleMask, 0x01
    .equ AccelBurst_Phase_Active, 0x08
    .equ RandTraj_Phase_Flight, 0x08

/*
 * Hit with a player link ($A400/$A600): becomes the $0100 impact appearance; else
 * it retires outside the arena.
 * @input A5.l record, selector $0460
 * @trash D0
 * @effect copies the countdown's +$58 tile word; on player contact converts to
 *         $0100/script $0565F6, clears motion/membership and queues $CA
 * @note preserves A5; NZVC may change, X is unchanged; no direct hardware writes
 *       or position integration. Other links retain contact and run arena cull.
 */
CollisionMarkedProjectile_Update:
/* A collision marker at +$22 selects the $A400/$A600 transition path. Other
 * markers use the shared arena-cull path; a match retypes the record to $0100,
 * installs its appearance script, and clears motion for the next phase.
 */
    move.w  Spaceflight_CountdownAimedTileAttributes.w, recTileAttributes(a5)
    btst  #CollisionStatus_Damage3TargetBit, recCollisionStatus(a5)
    beq.w  ArenaBounds_RetireOutside
    cmpi.w  #Player1Record, recCollisionLink40(a5)
    beq.opt  AngleFollowProjectile_ConvertToImpactEffect
    cmpi.w  #Player2Record, recCollisionLink40(a5)
    bne.w  ArenaBounds_RetireOutside
AngleFollowProjectile_ConvertToImpactEffect:
    move.w  #ObjectSelector_ScriptedAppearance, recType(a5)
    move.l  #AppearanceScript_ImpactFlashPal0Fast, CollisionMarkedProjectile_AppearanceScript(a5)
    moveq  #0, d0
    move.b  d0, recCollisionMembership(a5)
    move.w  d0, CollisionMarkedProjectile_LifecyclePhase(a5)
    move.l  d0, recMotionX(a5)
    move.l  d0, recMotionY(a5)
    move.b  #0xca, d0
    jmp  SoundCommandQueue_Enqueue.l
/*
 * Bounces at X [$8C,$1B4), Y [$A0,$154), spending one budget per axis.
 * Player contact precedes the budget check; a negative entry budget stops
 * bouncing and runs the wider arena cull, but does not itself retire.
 * @input A5.l record, selector $0478
 * @trash D0
 * @effect copies countdown +$5A tiles; changes motion/budget or converts to impact
 * @note preserves A5; XNZVC may change; no position integration or hardware writes
 *       X negates only the integer word, retaining its fraction; Y negates the
 *       full longword. A corner spends twice, even after X makes budget negative.
 */
BouncingProjectile_Update:
    move.w  Spaceflight_CountdownBouncingTileAttributes.w, recTileAttributes(a5)
    btst  #CollisionStatus_Damage3TargetBit, recCollisionStatus(a5)
    beq.opt  BouncingProjectile_CheckLifetimeAfterCollision
    cmpi.w  #Player1Record, recCollisionLink40(a5)
    beq.opt  AngleFollowProjectile_ConvertToImpactEffect
    cmpi.w  #Player2Record, recCollisionLink40(a5)
    beq.opt  AngleFollowProjectile_ConvertToImpactEffect
BouncingProjectile_CheckLifetimeAfterCollision:
    tst.w  BounceProj_BudgetOrScript(a5)
    bpl.opt  BouncingProjectile_CheckHorizontalBounds
    bra.w  ArenaBounds_RetireOutside
BouncingProjectile_CheckHorizontalBounds:
    btst  #0x7, recMotionX(a5)
    beq.opt  BouncingProjectile_CheckRightEdge
    cmpi.w  #0x8c, recScreenX(a5)
    bpl.opt  BouncingProjectile_CheckVerticalBounds
    bra.opt  BouncingProjectile_BounceHorizontalAndAge
BouncingProjectile_CheckRightEdge:
    cmpi.w  #0x1b4, recScreenX(a5)
    bmi.opt  BouncingProjectile_CheckVerticalBounds
BouncingProjectile_BounceHorizontalAndAge:
    neg.w  recMotionX(a5)
    subq.w  #0x1, BounceProj_BudgetOrScript(a5)
BouncingProjectile_CheckVerticalBounds:
    btst  #0x7, recMotionY(a5)
    beq.opt  BouncingProjectile_CheckLowerEdge
    cmpi.w  #0xa0, recScreenY(a5)
    bpl.opt  BouncingProjectile_Return
    bra.opt  BouncingProjectile_BounceVerticalAndAge
BouncingProjectile_CheckLowerEdge:
    cmpi.w  #0x154, recScreenY(a5)
    bmi.opt  BouncingProjectile_Return
BouncingProjectile_BounceVerticalAndAge:
    neg.l  recMotionY(a5)
    subq.w  #0x1, BounceProj_BudgetOrScript(a5)
BouncingProjectile_Return:
    rts
/*
 * Fifteen visible startup calls, including installation, then convert on call
 * sixteen. Aimed uses $0460; directional uses $0478; spreads keep the centre
 * in this record and retain a prefix of extra $0460 children on exhaustion.
 * @input A5.l record, selector $0464, also $046C, $0470, $0474
 * @trash A0 A1 A6 D0 D1 D2 D6 D7
 * @effect startup frames; retypes itself ($0460 or $0478); up to four $0460 records in D400/CE00
 * @note preserves A5; XNZVC internal only; no hardware writes or integration.
 *       Birth writes selector/integer XY only. Clean phase is required; startup
 *       retains motion/contact/priority until conversion. Shared gameplay motion
 *       starts on the conversion frame because the new render word is $8C00.
 */
StartupSpreadProjectile_Update:
/* $7FD (1x1) then $7FE..$7FF (1x2) use the resident $F680 shared font atlas. */
    tst.w  StartupSpreadProjectile_LifecyclePhase(a5)
    bne.opt  StartupSpreadProjectile_RunStartupAnimation
    addq.w  #0x4, StartupSpreadProjectile_LifecyclePhase(a5)
    move.w  #RecControl_RenderEnabled, recRenderState(a5)
    move.w  #0xf, StartupSpreadProjectile_StartupTimer(a5)
StartupSpreadProjectile_RunStartupAnimation:
    subq.w  #0x1, StartupSpreadProjectile_StartupTimer(a5)
    bmi.opt  StartupSpreadProjectile_AimAndSpawnVariants
    cmpi.w  #0x7, StartupSpreadProjectile_StartupTimer(a5)
    bpl.opt  StartupSpreadProjectile_ShowStartupFrameInitial
    move.w  #0x7FE|VDP_TilePriority|VDP_TilePalette3, recTileAttributes(a5)
    move.w  #0x100, recMappingFrame(a5)
    move.w  #0xfcf8, recSingleSpriteXOffset(a5)
    rts
StartupSpreadProjectile_ShowStartupFrameInitial:
    move.w  #0x7FD|VDP_TilePriority, recTileAttributes(a5)
    move.w  #0x0, recMappingFrame(a5)
    move.w  #SingleSprite_Center8x8, recSingleSpriteXOffset(a5)
    rts
StartupSpreadProjectile_AimAndSpawnVariants:
    /* Sample/quantize once. D400 supplies -$20,+$20; five-way additionally
     * uses CE00 for +$40,-$40. The centre converts even if any allocation fails.
     */
    cmpi.w  #ObjectSelector_StartupSpreadProjectile_Aimed, recType(a5)
    beq.w  StartupSpreadProjectile_ConvertToAimedProjectile
    cmpi.w  #ObjectSelector_StartupSpreadProjectile_DirectionalChaser, recType(a5)
    beq.w  StartupSpreadProjectile_ConvertToDirectionalChaser
    jsr  PickTargetPlayerByFrameBit.l
    move.w  recScreenX(a0), d0
    move.w  recScreenY(a0), d1
    sub.w  recScreenX(a5), d0
    sub.w  recScreenY(a5), d1
    jsr  Angle_FromDeltaXY.l
    jsr  Angle_QuantizeD2To16.l
    move.w  d0, d6
    move.w  d0, d7
    jsr  FindFreeRecord_D400.l
    bne.opt  StartupSpreadProjectile_CommitAimedProjectile
    movea.w  a0, a6
    move.w  d7, d0
    subi.w  #0x20, d0
    andi.w  #TrigWave_OffsetMask, d0
    bsr.w  AimedProjectile_InitializeAtAngle
    move.w  d0, d7
    jsr  FindFreeRecord_D400.l
    bne.opt  StartupSpreadProjectile_CommitAimedProjectile
    movea.w  a0, a6
    move.w  d7, d0
    addi.w  #0x40, d0
    andi.w  #TrigWave_OffsetMask, d0
    bsr.w  AimedProjectile_InitializeAtAngle
    cmpi.w  #ObjectSelector_StartupSpreadProjectile_ThreeWay, recType(a5)
    beq.opt  StartupSpreadProjectile_CommitAimedProjectile
    move.w  d0, d7
    jsr  FindFreeRecord_CE00.l
    bne.opt  StartupSpreadProjectile_CommitAimedProjectile
    movea.w  a0, a6
    move.w  d7, d0
    addi.w  #0x20, d0
    andi.w  #TrigWave_OffsetMask, d0
    bsr.w  AimedProjectile_InitializeAtAngle
    move.w  d0, d7
    jsr  FindFreeRecord_CE00.l
    bne.opt  StartupSpreadProjectile_CommitAimedProjectile
    movea.w  a0, a6
    move.w  d7, d0
    subi.w  #0x80, d0
    andi.w  #TrigWave_OffsetMask, d0
    bsr.w  AimedProjectile_InitializeAtAngle
StartupSpreadProjectile_CommitAimedProjectile:
    move.w  #0x0, recMappingFrame(a5)
    move.w  #SingleSprite_Center8x8, recSingleSpriteXOffset(a5)
    movea.w  a5, a6
    move.w  d6, d0
    bra.w  AimedProjectile_InitializeAtAngle
StartupSpreadProjectile_ConvertToAimedProjectile:
    move.w  #0x0, recMappingFrame(a5)
    move.w  #SingleSprite_Center8x8, recSingleSpriteXOffset(a5)
    movea.w  a5, a6
    bra.w  AimedProjectile_AimAtPlayer
StartupSpreadProjectile_ConvertToDirectionalChaser:
    move.w  #ObjectSelector_BouncingProjectile, recType(a5)
    move.w  #RecControl_RenderMoving, recRenderState(a5)
    move.w  #0x500, recMappingFrame(a5)
    move.w  #SingleSprite_Center16x16, recSingleSpriteXOffset(a5)
    move.b  #(1<<CollisionList3Bit), recCollisionMembership(a5)
    move.l  #RecBounds(-2, 2, -2, 2), recSecondaryBoundsLocalTop(a5)
    move.w  #0xb, recDamage(a5)
    move.w  #0x3, BounceProj_BudgetOrScript(a5)
    jsr  PickTargetPlayerByFrameBit.l
    move.w  recScreenX(a0), d0
    sub.w  recScreenX(a5), d0
    bpl.opt  StartupSpreadProjectile_SetHorizontalVelocityRight
    move.w  #0xffff, recMotionX(a5)
    bra.opt  StartupSpreadProjectile_SetVerticalVelocityFromTarget
StartupSpreadProjectile_SetHorizontalVelocityRight:
    move.w  #0x1, recMotionX(a5)
StartupSpreadProjectile_SetVerticalVelocityFromTarget:
    move.w  recScreenY(a0), d0
    sub.w  recScreenY(a5), d0
    bpl.opt  StartupSpreadProjectile_SetVerticalVelocityDown
    move.w  #0xffff, recMotionY(a5)
    rts
StartupSpreadProjectile_SetVerticalVelocityDown:
    move.w  #0x1, recMotionY(a5)
    rts
/*
 * Startup ticks its visibility bit; underflow sets phase 4/index $180 and
 * returns before flight. Flight ticks expiry, moves full XY by trig WORDs*2,
 * then aims from the moved position and turns four table bytes. A zero delta
 * still advances; either half-turn tie retreats. No contact/vitality/cull.
 * @input A5.l record, selector $0468
 * @trash A0 A1 D0 D1 D2 D7
 * @effect startup/expiry clocks, visibility, full position and angle index;
 *         expiry stops motion/phase/membership into $0100/$5639C with cue $A5
 * @note preserves A5; XNZVC may change, no public CCR or direct hardware.
 *       Valid even indices $000..$1FE are required before the unmasked lookup.
 *       Normal birth render disables shared motion, avoiding double integration.
 * @evidence Confirmed
 */
SineSteeringProjectile_Update:
    tst.w  SineSteeringProjectile_LifecyclePhase(a5)
    bne.opt  SineSteeringProjectile_RunFlightPhase
    subq.w  #0x1, SineSteeringProjectile_StartupOrAppearanceScript(a5)
    bpl.opt  SineSteeringProjectile_UpdateVisibilityGate
    addq.w  #0x4, SineSteeringProjectile_LifecyclePhase(a5)
    move.w  #0x180, SineSteeringProjectile_MotionPhase(a5)
SineSteeringProjectile_UpdateVisibilityGate:
    btst  #SineProj_BlinkVisibleBit, SineSteeringProjectile_VisibilityGateByte(a5)
    bne.opt  SineSteeringProjectile_EnableVisibility
    bclr  #RecControl_RenderEnabledBit, recRenderState(a5)
    rts
SineSteeringProjectile_EnableVisibility:
    bset  #RecControl_RenderEnabledBit, recRenderState(a5)
    rts
SineSteeringProjectile_RunFlightPhase:
    subq.w  #0x1, SineSteeringProjectile_ExpiryTimer(a5)
    bpl.opt  SineSteeringProjectile_ApplySineMotionAndSteer
    move.w  #ObjectSelector_ScriptedAppearance, recType(a5)
    move.l  #AppearanceScript_BurstPal0, SineSteeringProjectile_StartupOrAppearanceScript(a5)
    moveq  #0, d0
    move.w  d0, SineSteeringProjectile_LifecyclePhase(a5)
    move.b  d0, recCollisionMembership(a5)
    move.l  d0, recMotionX(a5)
    move.l  d0, recMotionY(a5)
    move.b  #0xa5, d0
    jmp  SoundCommandQueue_Enqueue.l
SineSteeringProjectile_ApplySineMotionAndSteer:
    movea.l  #SineTable, a0
    movea.l  #CosineTable, a1
    move.w  SineSteeringProjectile_MotionPhase(a5), d0
    move.w  (a0, d0.w), d1
    move.w  (a1, d0.w), d2
    ext.l  d1
    ext.l  d2
    asl.l  #0x1, d1
    asl.l  #0x1, d2
    add.l  d1, recScreenY(a5)
    add.l  d2, recScreenX(a5)
    bsr.w  TargetingMath_AimAtPlayerToAngle
    sub.w  SineSteeringProjectile_MotionPhase(a5), d7
    bmi.opt  SineSteeringProjectile_CheckNegativeAngleDelta
    cmpi.w  #0x100, d7
    bpl.opt  SineSteeringProjectile_RetreatMotionPhase
SineSteeringProjectile_AdvanceMotionPhase:
    addq.w  #0x4, SineSteeringProjectile_MotionPhase(a5)
    andi.w  #TrigWave_OffsetMask, SineSteeringProjectile_MotionPhase(a5)
    rts
SineSteeringProjectile_CheckNegativeAngleDelta:
    cmpi.w  #0xff00, d7
    bmi.opt  SineSteeringProjectile_AdvanceMotionPhase
SineSteeringProjectile_RetreatMotionPhase:
    subq.w  #0x4, SineSteeringProjectile_MotionPhase(a5)
    andi.w  #TrigWave_OffsetMask, SineSteeringProjectile_MotionPhase(a5)
    rts
/*
 * Satellite-born chaser: install record 07, then target for 96 updates. Expiry
 * keeps horizontal heading and vertical speed, not a retirement deadline.
 * X/Y acceleration uses asymmetric stop tests: negative equality permits one
 * extra step (-$2A000 / -$11000); positive equality stops at $28000 / $10000.
 * Every eighth scene frame attempts one mirrored moving appearance in D400.
 * Contact preempts vitality/score; negative vitality alone awards packed BCD 2.
 * Both defeat routes attempt a Hard/Expert aimed shot and install $0100/$563EE,
 * retaining both motions; the appearance and shared pipeline keep it moving.
 * @input A5.l record, selector $047C
 * @trash A0 A1 D0 D1 D2 D4 D5 D6 D7
 * @effect own fields; partial D400 children; credited score only on vitality
 *         defeat; cue $CE; no direct hardware writes or internal integration
 * @note A5 preserved; no public CCR result. Window decrements even when negative;
 *       $8000 wraps to $7FFF and resumes targeting. No arena cull here.
 * @evidence Confirmed
 */
DelayedHomingChaser_Update:
    tst.w  DelayedHomingChaser_LifecyclePhase(a5)
    bne.opt  DelayedHomingChaser_CheckDefeatOrContinue
    move.w  #0x60, DelayedHomingChaser_TargetingDelayOrDefeatAppearance(a5)
    movea.l  #OrbitingInitializer_Record07, a0
    bra.w  OrbitingInitializer_FullRecordAndAdvance
DelayedHomingChaser_CheckDefeatOrContinue:
    btst  #CollisionStatus_Damage3TargetBit, recCollisionStatus(a5)
    bne.opt  DelayedHomingChaser_ConvertToDefeatAppearance
    tst.w  recVitality(a5)
    bpl.opt  DelayedHomingChaser_RunHomingPhase
    moveq  #2, d0 /* 2 pts (BCD) */
    jsr  AwardScore.l
DelayedHomingChaser_ConvertToDefeatAppearance:
/* Disable contact but retain motion; the shared appearance installs $8D00. */
    bsr.w  DifficultyProjectile_SpawnAimedShotOnHardOrExpert
    moveq  #0, d0
    move.w  #ObjectSelector_ScriptedAppearance, recType(a5)
    move.l  #AppearanceScript_BurstPal0Flicker, DelayedHomingChaser_TargetingDelayOrDefeatAppearance(a5)
    move.w  d0, DelayedHomingChaser_LifecyclePhase(a5)
    move.b  d0, recCollisionMembership(a5)
    move.b  #0xce, d0
    jmp  SoundCommandQueue_Enqueue.l
DelayedHomingChaser_RunHomingPhase:
    subq.w  #0x1, DelayedHomingChaser_TargetingDelayOrDefeatAppearance(a5)
    bpl.opt  DelayedHomingChaser_SelectTargetAndSteer
    /* The negative window skips targeting, but is not latched or saturated. */
    btst  #0x7, recMotionX(a5)
    bne.opt  DelayedHomingChaser_FaceLeftAndAccelerate
    bra.opt  DelayedHomingChaser_FaceRightAndAccelerate
DelayedHomingChaser_SelectTargetAndSteer:
    jsr  PickTargetPlayerByFrameBit.l
    bsr.w  DelayedHomingChaser_SteerVerticallyTowardTarget
    move.w  recScreenX(a0), d0
    cmp.w  recScreenX(a5), d0
    bpl.opt  DelayedHomingChaser_FaceRightAndAccelerate
DelayedHomingChaser_FaceLeftAndAccelerate:
    /* Bit 3 is the horizontal-facing flag consumed by the renderer. */
    bset  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    tst.w  recMotionX(a5)
    bpl.opt  DelayedHomingChaser_ApplyLeftwardAcceleration
    cmpi.l  #-0x28000, recMotionX(a5)
    bmi.opt  DelayedHomingChaser_TrySpawnChild
DelayedHomingChaser_ApplyLeftwardAcceleration:
    subi.l  #0x2000, recMotionX(a5)
    bra.opt  DelayedHomingChaser_TrySpawnChild
DelayedHomingChaser_FaceRightAndAccelerate:
    bclr  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    tst.w  recMotionX(a5)
    bmi.opt  DelayedHomingChaser_ApplyRightwardAcceleration
    cmpi.l  #0x28000, recMotionX(a5)
    bpl.opt  DelayedHomingChaser_TrySpawnChild
DelayedHomingChaser_ApplyRightwardAcceleration:
    addi.l  #0x2000, recMotionX(a5)
DelayedHomingChaser_TrySpawnChild:
    /* A free D400 record receives the mirrored shot at the current position;
     * its X velocity is reversed and its Y velocity comes from the four-entry
     * signed fixed-point table below. */
    move.w  SceneFrameCounter.w, d0
    andi.w  #0x7, d0
    bne.opt  DelayedHomingChaser_UpdateReturn
    jsr  FindFreeRecord_D400.l
    bne.opt  DelayedHomingChaser_UpdateReturn
    move.w  #ObjectSelector_ScriptedAppearance, recType(a0)
    move.l  #AppearanceScript_BurstPal3, SceneProjectileRecord_AppearanceOrLifetime(a0)
    move.w  recScreenX(a5), recScreenX(a0)
    move.w  recScreenY(a5), recScreenY(a0)
    move.l  recMotionX(a5), d7
    neg.l  d7
    move.l  d7, recMotionX(a0)
    move.w  RandomState.w, d0
    andi.w  #0xc, d0
    movea.l  #DelayedHomingChaser_SpawnVelocities, a1
    move.l  (a1, d0.w), recMotionY(a0)
DelayedHomingChaser_UpdateReturn:
    rts

/*
 * Indexed by RandomState masked to $C.  Values are signed 16.16 vertical
 * velocities (-0x3000, -0x1000, +0x1000, +0x3000) for mirrored children.
 */
DelayedHomingChaser_SpawnVelocities:
    .4byte  0xFFFFD000,0xFFFFF000,0x00001000,0x00003000

DelayedHomingChaser_SteerVerticallyTowardTarget:
/* A0 is the selected player. Y equality chooses downward. These are stop
 * tests before a $1000 step, not clamps: negative equality steps once more. */
    move.w  recScreenY(a0), d0
    cmp.w  recScreenY(a5), d0
    bpl.opt  DelayedHomingChaser_TargetAtOrBelow
    tst.w  recMotionY(a5)
    bpl.opt  DelayedHomingChaser_AccelerateUpward
    cmpi.l  #-0x10000, recMotionY(a5)
    bmi.opt  DelayedHomingChaser_VerticalSteeringDone
DelayedHomingChaser_AccelerateUpward:
    subi.l  #0x1000, recMotionY(a5)
    rts
DelayedHomingChaser_TargetAtOrBelow:
    tst.w  recMotionY(a5)
    bmi.opt  DelayedHomingChaser_AccelerateDownward
    cmpi.l  #0x10000, recMotionY(a5)
    bpl.opt  DelayedHomingChaser_VerticalSteeringDone
DelayedHomingChaser_AccelerateDownward:
    addi.l  #0x1000, recMotionY(a5)
DelayedHomingChaser_VerticalSteeringDone:
    rts
/*
 * Radial shot: a contact becomes the $0100 impact appearance; else it retires outside.
 * @input A5.l record, selector $04A8
 * @trash D0
 * @effect tile attributes from C980 timeline's pulse word; on contact the
 *         $0100 impact with cue $CA; otherwise the arena cull
 * @note reads the fixed word without checking its owner; after timeline
 *       conversion that overlapping field is no longer a pulse interface.
 *       Any bit-4 contact converts, without validating +$40 as C460 does.
 *       A5/X preserved, no public CCR or internal integration/hardware writes.
 * @evidence Confirmed
 */
RadialProjectile_Update:
    move.w  Spaceflight_TimelinePatternTileAttributes.w, recTileAttributes(a5)
    btst  #CollisionStatus_Damage3TargetBit, recCollisionStatus(a5)
    beq.w  ArenaBounds_RetireOutside
    bra.w  AngleFollowProjectile_ConvertToImpactEffect
/*
 * Hard/Expert fan projectile. First call installs record 0F without ticking
 * +$56. Travel ticks before contact: expiry wins on the same call, disables
 * contact, zeros full motion and queues $C7. The post-flight clock $18 steps
 * by two: twelve visible calls (five/four/three rows), then an in-place $0010
 * release on call thirteen at integer X+16 with full X speed $48000.
 * Position fractions, phase and unrelated fields survive the release helper;
 * its $CA00 render word enables only X at the next pre-update motion pass.
 * @input A5.l record, selector $0504
 * @trash A0 D0 D5 D6 D7
 * @effect descriptor install on first call; motion, collision and frame fields; cue $C7; retypes to the defeat
 *         appearance or to $0010
 * @note A5 preserved; no public CCR result or hardware writes. Copies C980+$5C
 *       without owner validation during travel, including the expiry call.
 *       No arena cull or internal position integration.
 * @evidence Confirmed
 */
TimedReleaseProjectile_Update:
    tst.w  TimedReleaseProjectile_LifecyclePhase(a5)
    bne.opt  TimedReleaseProjectile_TravelAndCollision
    movea.l  #OrbitingInitializer_Record0F, a0
    bra.w  OrbitingInitializer_FullRecordAndAdvance
TimedReleaseProjectile_TravelAndCollision:
    cmpi.w  #TimedReleaseProjectile_Phase_TravelAndCollision, TimedReleaseProjectile_LifecyclePhase(a5)
    bne.opt  TimedReleaseProjectile_PostFlightRelease
    subq.w  #0x1, TimedReleaseProjectile_TravelLifetime(a5)
    bpl.opt  TimedReleaseProjectile_TravelWindow_RenderAndCheckCollision
    addq.w  #0x4, TimedReleaseProjectile_LifecyclePhase(a5)
    move.w  #0x18, TimedReleaseProjectile_PostFlightAnimationTimer(a5)
    moveq  #0, d0
    move.b  d0, recCollisionMembership(a5)
    move.l  d0, recMotionX(a5)
    move.l  d0, recMotionY(a5)
    move.b  #0xc7, d0
    move.w  Spaceflight_TimelinePatternTileAttributes.w, recTileAttributes(a5)
    jmp  SoundCommandQueue_Enqueue.l
TimedReleaseProjectile_TravelWindow_RenderAndCheckCollision:
    move.w  Spaceflight_TimelinePatternTileAttributes.w, recTileAttributes(a5)
    btst  #CollisionStatus_Damage3TargetBit, recCollisionStatus(a5)
    /* Collision bit 4 converts this same slot through the shared $0100
     * RadialChild_ConvertToDefeatEffect path; no child record is
     * allocated here. */
    bne.w  RadialChild_ConvertToDefeatEffect
    rts
TimedReleaseProjectile_PostFlightRelease:
    subq.w  #0x2, TimedReleaseProjectile_PostFlightAnimationTimer(a5)
    bpl.opt  TimedReleaseProjectile_SelectPostFlightFrame
    /* Passing a5 in a0 is deliberate: the helper retypes this record as
     * type $0010 and installs its body mapping/velocity in place. */
    movea.w  a5, a0
    move.l  #0x48000, d5
    move.w  recScreenX(a5), d6
    move.w  recScreenY(a5), d7
    addi.w  #0x10, d6
    movea.w  a5, a0
    bra.w  MovingBody_InitializeInPlaceWithVelocity
TimedReleaseProjectile_SelectPostFlightFrame:
    cmpi.w  #0xf, TimedReleaseProjectile_PostFlightAnimationTimer(a5)
    bmi.opt  TimedReleaseProjectile_SelectPostFlightFrame_Middle
    movea.l  #AppearanceScriptStep_BurstPal3Frames, a0
    bra.opt  TimedReleaseProjectile_InstallPostFlightFrame
TimedReleaseProjectile_SelectPostFlightFrame_Middle:
    cmpi.w  #0x7, TimedReleaseProjectile_PostFlightAnimationTimer(a5)
    bmi.opt  TimedReleaseProjectile_SelectPostFlightFrame_Late
    movea.l  #AppearanceScriptStep_BurstPal3Frames+0x8, a0
    bra.opt  TimedReleaseProjectile_InstallPostFlightFrame
TimedReleaseProjectile_SelectPostFlightFrame_Late:
    movea.l  #AppearanceScriptStep_BurstPal3Frames+0x10, a0
TimedReleaseProjectile_InstallPostFlightFrame:
    move.w  (a0)+, recTileAttributes(a5)
    move.w  (a0)+, recMappingFrame(a5)
    move.w  (a0)+, recSingleSpriteXOffset(a5)
    ori.w  #VDP_TilePriority, recTileAttributes(a5)
    rts
/*
 * @input A5.l record, selector $04AC
 * @preserve D0-D7 A0-A6
 * @effect retires (render word $1000) once integer X reaches $240
 * @note N-only comparison in the scene-coordinate domain. Does not integrate;
 *       no Y/contact test. X preserved, no public CCR or hardware effects.
 * @evidence Confirmed
 */
HorizontalEntryProjectile_Update:
    cmpi.w  #0x240, recScreenX(a5)
    bmi.opt  HorizontalEntryProjectile_WithinHorizontalBounds
    move.w  #RecControl_Retire, recRenderState(a5)
HorizontalEntryProjectile_WithinHorizontalBounds:
    rts
/*
 * @input A5.l record, selector $0514
 * @preserve D0-D7 A0-A6
 * @effect drifts right 0.5 and down 1 pixel per frame; retires at X $1E0 or Y $160
 * @note Full X addition runs first; X retirement skips the Y word increment.
 *       Y fraction survives. N-only scene-coordinate comparisons; no contact
 *       test, public CCR or hardware effects. Renderer birth disables shared
 *       motion, so this manual drift is not integrated twice.
 * @evidence Confirmed
 */
ArenaEdgeDrifter_Update:
    addi.l  #0x8000, recScreenX(a5)
    cmpi.w  #0x1e0, recScreenX(a5)
    bpl.opt  ArenaEdgeDrifter_RetireAtArenaEdge
    addq.w  #0x1, recScreenY(a5)
    cmpi.w  #0x160, recScreenY(a5)
    bmi.opt  ArenaEdgeDrifter_WithinArena
ArenaEdgeDrifter_RetireAtArenaEdge:
    move.w  #RecControl_Retire, recRenderState(a5)
ArenaEdgeDrifter_WithinArena:
    rts
/*
 * @input A5.l record, selector $050C
 * @trash A0 A1 D0 D7
 * @effect allocates $04AC HorizontalEntry projectiles near itself; queues cue $C7
 * @evidence Observed
 */
DifficultyProjectileEmitter_Update:
    subq.w  #0x1, DifficultyProjectileEmitter_StartupTimer(a5)
    bpl.opt  DifficultyProjectileEmitter_CheckSpawnCooldown
    move.w  #RecControl_Retire, recRenderState(a5)
    rts
DifficultyProjectileEmitter_CheckSpawnCooldown:
    subq.w  #0x1, DifficultyProjectileEmitter_SpawnCooldown(a5)
    bpl.w  DifficultyProjectileEmitter_SpawnAttempt_Return
    move.b  #0xc7, d0
    jsr  SoundCommandQueue_Enqueue.l
    movea.l  #DifficultyProjectileEmitter_CooldownByDifficulty, a0
    move.w  DifficultySetting.w, d0
    move.w  (a0, d0.w), DifficultyProjectileEmitter_SpawnCooldown(a5)
    movea.w  #ObjectPoolD400Start+0x840, a0
    jsr  FindFreeRecord_CheckCurrentAndNext5.l
    bne.opt  DifficultyProjectileEmitter_SpawnAttempt_Return
    movea.w  a0, a1
    jsr  PickTargetPlayerByFrameBit.l
    move.w  recScreenY(a0), d7
    andi.w  #0xffe0, d7
    movea.w  a1, a0
    cmpa.w  #ObjectPoolD400Start+0x8A0, a0
    bne.opt  DifficultyProjectileEmitter_SelectSpawnRecord
    movea.l  #DifficultyProjectileEmitter_SpawnProfile_DedicatedPool, a1
    bra.opt  DifficultyProjectileEmitter_InitializeSpawnedProjectile
DifficultyProjectileEmitter_SelectSpawnRecord:
    movea.l  #DifficultyProjectileEmitter_SpawnProfile_Primary, a1
    btst  #0x0, RandomState_Byte1.w
    bne.opt  DifficultyProjectileEmitter_InitializeSpawnedProjectile
    movea.l  #DifficultyProjectileEmitter_SpawnProfile_Secondary, a1
DifficultyProjectileEmitter_InitializeSpawnedProjectile:
    move.w  #ObjectSelector_HorizontalEntryProjectile, recType(a0)
    move.w  #RecControl_RenderPacked|RecControl_ApplyMotionX, recRenderState(a0)
    move.w  #VDP_TilePriority, recTileAttributes(a0)
    move.b  #0x78, recRenderPriorityBucket(a0)
    move.b  #(1<<CollisionList3Bit), recCollisionMembership(a0)
    move.b  #CollisionPolicy_AttackTagMask, recCollisionPolicy(a0)
    move.w  #0x4, recDamage(a0)
    move.w  #0x0, recScreenX(a0)
    move.l  (a1)+, recMappingFrame(a0)
    move.l  (a1)+, recSecondaryBoundsLocalTop(a0)
    move.l  (a1)+, recMotionX(a0)
    add.w  (a1)+, d7
    move.w  d7, recScreenY(a0)
DifficultyProjectileEmitter_SpawnAttempt_Return:
    rts

/*
 * Indexed by DifficultySetting, the difficulty setting.
 */
DifficultyProjectileEmitter_CooldownByDifficulty:
    .2byte  0x0023,0x001C,0x0018,0x0010
DifficultyProjectileEmitter_SpawnProfile_Primary:
    .4byte  DiffEmit_PrimaryFrame /* -> $08, mapping source */
    .4byte  0xFF01F20E /* -> $2C, forward extents */
    .4byte  0x00078000 /* -> $18, horizontal velocity */
    .2byte  0x0000 /* added to the Y taken from the player */
DifficultyProjectileEmitter_SpawnProfile_Secondary:
    .4byte  DiffEmit_SecondaryFrame /* -> $08, mapping source */
    .4byte  0xFF01E21E /* -> $2C, forward extents */
    .4byte  0x00068000 /* -> $18, horizontal velocity */
    .2byte  0x0008 /* added to the Y taken from the player */
DifficultyProjectileEmitter_SpawnProfile_DedicatedPool:
    .4byte  DiffEmit_DedicatedFrame /* -> $08, mapping source */
    .4byte  0xFF01C23E /* -> $2C, forward extents */
    .4byte  0x00058000 /* -> $18, horizontal velocity */
    .2byte  0x0010 /* added to the Y taken from the player */

/*
 * Alternately creates $0514 ArenaEdgeDrifter and alternating side-launcher children.
 * @input A5.l record, selector $051C
 * @trash A0 D0
 * @effect allocates $0514 and side-launcher records in D400
 * @evidence Observed
 */
AlternatingProjectileEmitter_Update:
    btst  #SceneFrame_ParityBit, SceneFrameCounter_LowByte.w
    bne.opt  AlternatingProjectileEmitter_CheckSpawnCooldown
    addq.w  #0x1, recScreenX(a5)
    cmpi.w  #0x1c0, recScreenX(a5)
    bmi.opt  AlternatingProjectileEmitter_CheckSpawnCooldown
    move.w  #RecControl_Retire, recRenderState(a5)
    rts
AlternatingProjectileEmitter_CheckSpawnCooldown:
    subq.w  #0x1, AlternatingProjectileEmitter_SpawnCooldown(a5)
    bpl.opt  AlternatingProjectileEmitter_SpawnAttempt_Return
    move.w  #0x20, AlternatingProjectileEmitter_SpawnCooldown(a5)
    jsr  FindFreeRecord_D400.l
    bne.opt  AlternatingProjectileEmitter_SpawnAttempt_Return
    eori.w  #AltEmit_ToggleMask, AlternatingProjectileEmitter_SpawnVariant(a5)
    bne.opt  AlternatingProjectileEmitter_InitializeAlternateChild
    move.w  #ObjectSelector_ArenaEdgeDrifter, recType(a0)
    move.w  #RecControl_RenderPacked, recRenderState(a0)
    move.w  #VDP_TilePriority|VDP_TilePalette3, recTileAttributes(a0)
    move.b  #0x78, recRenderPriorityBucket(a0)
    move.b  #(1<<CollisionList3Bit), recCollisionMembership(a0)
    move.b  #CollisionPolicy_AttackTagMask, recCollisionPolicy(a0)
    move.w  #0x3, recDamage(a0)
    move.w  recScreenX(a5), recScreenX(a0)
    move.w  #0x94, recScreenY(a0)
    move.l  #AltEmit_DrifterFrame, recMappingFrame(a0)
    move.l  #RecBounds(-1, 1, -46, 46), recSecondaryBoundsLocalTop(a0)
AlternatingProjectileEmitter_SpawnAttempt_Return:
    rts
AlternatingProjectileEmitter_InitializeAlternateChild:
    tst.w  DifficultySetting.w
    beq.opt  AlternatingProjectileEmitter_SpawnAttempt_Return
    move.w  #ObjectSelector_AlternatingSideLauncher, recType(a0)
    move.w  #AlternatingSideLauncher_Phase_Active, AlternatingSideLauncher_InitialLifecyclePhase(a0)
    move.w  recScreenX(a5), recScreenX(a0)
    subi.w  #0x30, recScreenX(a0)
    move.w  #0x94, recScreenY(a0)
    rts
/*
 * @input A5.l record, selector $04B0
 * @trash A0 A1 D0 D1 D2 D4 D5 D6 D7
 * @effect install record 07; startup expiry stops motion into phase 8;
 *         17 full LONG acceleration steps, then unchanged speed; attempts
 *         counter-moving $0100/$56618 every three calls, retaining child Y
 *         motion/phase/fractions. Negative vitality awards BCD 1 and attempts
 *         a Hard/Expert shot before $0100/$563EE; contact skips those services.
 * @note defeat preserves full motion and queues $CA; startup expiry queues $CE.
 *       A successful counter-effect returns without arena cull; other live
 *       paths cull. No internal integration or hardware; preserves A5;
 *       XNZVC may change, no public CCR. Vitality preempts contact/startup.
 * @evidence Confirmed
 */
AcceleratingBurstBody_Update:
    tst.w  recVitality(a5)
    bmi.w  AcceleratingBurstBody_HandleDefeat
    btst  #CollisionStatus_Damage3TargetBit, recCollisionStatus(a5)
    bne.w  AcceleratingBurstBody_ConvertToDefeatEffect
    tst.w  recMotionX(a5)
    bpl.opt  AcceleratingBurstBody_SetFacingRight
    bset  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    bra.opt  AcceleratingBurstBody_CheckLifecyclePhase
AcceleratingBurstBody_SetFacingRight:
    bclr  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
AcceleratingBurstBody_CheckLifecyclePhase:
    tst.w  AcceleratingBurstBody_LifecyclePhase(a5)
    bne.opt  AcceleratingBurstBody_RunStartupPhase
    movea.l  #OrbitingInitializer_Record07, a0
    bsr.w  OrbitingInitializer_FullRecordAndAdvance
    move.w  #RecControl_RenderMoving, recRenderState(a5)
    move.w  #0x8, recDamage(a5)
    rts
AcceleratingBurstBody_RunStartupPhase:
    cmpi.w  #AccelBurst_Phase_Active, AcceleratingBurstBody_LifecyclePhase(a5)
    bpl.opt  AcceleratingBurstBody_RunActivePhase
    subq.w  #0x1, AcceleratingBurstBody_StartupDelay(a5)
    bpl.w  ArenaBounds_RetireOutside
    addq.w  #0x4, AcceleratingBurstBody_LifecyclePhase(a5)
    clr.w  AcceleratingBurstBody_SpawnCooldown(a5)
    clr.l  recMotionX(a5)
    clr.l  recMotionY(a5)
    move.w  #0x10, AcceleratingBurstBody_AccelerationTimer(a5)
    move.b  #0xce, d0
    jmp  SoundCommandQueue_Enqueue.l
AcceleratingBurstBody_RunActivePhase:
    tst.w  AcceleratingBurstBody_AccelerationTimer(a5)
    bmi.opt  AcceleratingBurstBody_CheckCounterEffectCooldown
    subq.w  #0x1, AcceleratingBurstBody_AccelerationTimer(a5)
    move.l  AcceleratingBurstBody_AccelerationY(a5), d0
    add.l  d0, recMotionY(a5)
    move.l  AcceleratingBurstBody_AccelerationX(a5), d0
    add.l  d0, recMotionX(a5)
AcceleratingBurstBody_CheckCounterEffectCooldown:
    subq.w  #0x1, AcceleratingBurstBody_SpawnCooldown(a5)
    bpl.w  ArenaBounds_RetireOutside
    move.w  #0x2, AcceleratingBurstBody_SpawnCooldown(a5)
    jsr  FindFreeRecord_D400.l
    bne.w  ArenaBounds_RetireOutside
    move.w  #ObjectSelector_ScriptedAppearance, recType(a0)
    move.l  #AppearanceScript_AngleFollowSceneAndProjectileControllers_01, SceneProjectileRecord_AppearanceOrLifetime(a0)
    move.w  recScreenX(a5), recScreenX(a0)
    move.w  recScreenY(a5), recScreenY(a0)
    move.l  recMotionX(a5), d0
    neg.l  d0
    asr.l  #0x1, d0
    move.l  d0, recMotionX(a0)
    rts
AcceleratingBurstBody_HandleDefeat:
    moveq  #1, d0 /* 1 pt (BCD) */
    jsr  AwardScore.l
    bsr.w  DifficultyProjectile_SpawnAimedShotOnHardOrExpert
AcceleratingBurstBody_ConvertToDefeatEffect:
    move.w  #ObjectSelector_ScriptedAppearance, recType(a5)
    move.l  #AppearanceScript_BurstPal0Flicker, AcceleratingBurstBody_DefeatAppearance(a5)
    clr.w  AcceleratingBurstBody_LifecyclePhase(a5)
    clr.b  recCollisionMembership(a5)
    move.b  #0xca, d0
    jmp  SoundCommandQueue_Enqueue.l
/*
 * @input A5.l record, selector $04B4
 * @trash A0 A1 D0 D1
 * @effect phase zero clears cooldown only; active updates decrement lifetime,
 *         then reload rank cooldown before trying D400. Optional follower uses
 *         DD00/DD60/DDC0/DE20, excluding the now-occupied trajectory slot.
 * @note failures consume the cooldown and keep any allocated trajectory body;
 *       neither allocator clears its slot. Lifetime underflow retires without
 *       decrementing cooldown. Samples RNG without advancing it; no sound/HW.
 */
TimedBurstEmitter_Update:
    tst.w  TimedBurstEmitter_LifecyclePhase(a5)
    bne.opt  TimedBurstEmitter_TickLifetime
    addq.w  #0x4, TimedBurstEmitter_LifecyclePhase(a5)
    clr.w  TimedBurstEmitter_SpawnCooldown(a5)
    rts
TimedBurstEmitter_TickLifetime:
    subq.w  #0x1, TimedBurstEmitter_SpawnTimer(a5)
    bpl.opt  TimedBurstEmitter_CheckSpawnCooldown
    move.w  #RecControl_Retire, recRenderState(a5)
    rts
TimedBurstEmitter_CheckSpawnCooldown:
    subq.w  #0x1, TimedBurstEmitter_SpawnCooldown(a5)
    bpl.w  TimedBurstEmitter_SpawnAttempt_Return
    movea.l  #TimedBurstEmitter_CooldownByRunningRank, a0
    move.w  RunningRank.w, d0
    move.w  (a0, d0.w), d0
    move.w  d0, TimedBurstEmitter_SpawnCooldown(a5)
    jsr  FindFreeRecord_D400.l
    bne.w  TimedBurstEmitter_SpawnAttempt_Return
    bsr.opt  TimedBurstEmitter_InitializeRandomTrajectoryBody
    tst.w  TimedBurstEmitter_ChildSpawnGate(a5)
    beq.w  TimedBurstEmitter_SpawnAttempt_Return
    movea.w  a0, a1
    movea.w  #ObjectPoolD400Start+0x900, a0
    jsr  FindFreeRecord_CheckCurrentAndNext3.l
    bne.w  TimedBurstEmitter_SpawnAttempt_Return
    /* This $04D4 follows the trajectory body through +$5C/+5E; these
     * fields belong to the child even while the emitter allocates it. */
    move.w  #ObjectSelector_LinkedAttackBody, recType(a0)
    move.w  #LinkedAttackBody_Phase_FollowAndFire, LinkedAttackBody_InitialLifecyclePhase(a0)
    move.w  #0x80, recScreenX(a0)
    move.w  #0x80, recScreenY(a0)
    move.w  #0xffe8, LinkedAttackBody_LinkOffsetX(a0)
    clr.w  LinkedAttackBody_LinkOffsetY(a0)
    move.w  a1, LinkedAttackBody_LinkedRecord(a0)
    move.w  #ObjectSelector_RandomTrajectoryBody, LinkedAttackBody_LinkedSelector(a0)
    rts
TimedBurstEmitter_InitializeRandomTrajectoryBody:
    move.w  #ObjectSelector_RandomTrajectoryBody, recType(a0)
    move.w  SceneFrameCounter.w, d0
    andi.w  #0x3, d0
    move.w  d0, RandomTrajectoryBody_StartupFramePhase(a0)
    move.b  RandomState_Byte2.w, d1
    andi.w  #0xff, d1
    addi.w  #0x7c, d1
    move.w  d1, recScreenY(a0)
    move.w  RandomState.w, d1
    ext.l  d1
    move.l  d1, recMotionY(a0)
    movea.l  #TimedBurstEmitter_HorizontalSpeedByFramePhase, a1
    asl.w  #0x2, d0
    move.l  (a1, d0.w), d0
    tst.w  TimedBurstEmitter_SpawnSide(a5)
    bmi.opt  TimedBurstEmitter_SpawnFromLeftEdge
    neg.l  d0
    move.l  d0, recMotionX(a0)
    move.w  #0x1c0, recScreenX(a0)
    rts
TimedBurstEmitter_SpawnFromLeftEdge:
    move.l  d0, recMotionX(a0)
    move.w  #0x80, recScreenX(a0)
TimedBurstEmitter_SpawnAttempt_Return:
    rts

/*
 * Indexed by RunningRank, the dynamic running-rank offset.
 */
TimedBurstEmitter_CooldownByRunningRank:
    .2byte  0x0020,0x001C,0x0018,0x0014,0x0012,0x000E,0x000D,0x000C
/*
 * Indexed by the scene frame counter SceneFrameCounter masked to $3.
 */
TimedBurstEmitter_HorizontalSpeedByFramePhase:
    .4byte  0x00038000,0x00030456,0x00026650,0x00020780

/*
 * @input A5.l record, selector $04B8, also $0510
 * @trash A0 A1 D0 D1 D2 D7
 * @effect phase zero selects record 08/09/0A from the consumed birth frame
 *         phase, preserving motion. Phase 4 redirects once on collision bit 5;
 *         phases >=8 skip redirection. Player collision bit 4 converts to the
 *         $0100 appearance with cue $CA; other links retain the record.
 * @note bit-5 redirection precedes bit-4 defeat/culling and returns immediately.
 *       Otherwise arena culling runs only with bit 4 clear. RNG is sampled,
 *       not advanced; queue publication is RAM-only.
 */
RandomTrajectoryBody_Update:
    tst.w  RandomTrajectoryBody_LifecyclePhase(a5)
    bne.opt  RandomTrajectoryBody_RunPostStartupPhase
    move.b  #CollisionPolicy_AttackTagMask, recCollisionPolicy(a5)
    subq.w  #0x1, RandomTrajectoryBody_StartupFramePhase(a5)
    bpl.opt  RandomTrajectoryBody_SelectStartupRecord09
    movea.l  #OrbitingInitializer_Record08, a0
    bra.opt  RandomTrajectoryBody_InstallStartupRecord
RandomTrajectoryBody_SelectStartupRecord09:
    subq.w  #0x1, RandomTrajectoryBody_StartupFramePhase(a5)
    bpl.opt  RandomTrajectoryBody_SelectStartupRecord0A
    movea.l  #OrbitingInitializer_Record09, a0
    bra.opt  RandomTrajectoryBody_InstallStartupRecord
RandomTrajectoryBody_SelectStartupRecord0A:
    movea.l  #OrbitingInitializer_Record0A, a0
RandomTrajectoryBody_InstallStartupRecord:
    bra.w  OrbitingInitializer_FullRecordAndAdvance
RandomTrajectoryBody_RunPostStartupPhase:
    cmpi.w  #RandTraj_Phase_Flight, RandomTrajectoryBody_LifecyclePhase(a5)
    bpl.opt  RandomTrajectoryBody_CheckCollisionOrRetire
    btst  #CollisionStatus_Damage2SubjectBit, recCollisionStatus(a5)
    bne.opt  RandomTrajectoryBody_BeginRandomTrajectory
RandomTrajectoryBody_CheckCollisionOrRetire:
    btst  #CollisionStatus_Damage3TargetBit, recCollisionStatus(a5)
    beq.w  ArenaBounds_RetireOutside
    cmpi.w  #Player1Record, recCollisionLink40(a5)
    beq.w  AcceleratingBurstBody_ConvertToDefeatEffect
    cmpi.w  #Player2Record, recCollisionLink40(a5)
    beq.w  AcceleratingBurstBody_ConvertToDefeatEffect
    rts
RandomTrajectoryBody_BeginRandomTrajectory:
    addq.w  #0x4, RandomTrajectoryBody_LifecyclePhase(a5)
    movea.l  #SineTable, a0
    movea.l  #CosineTable, a1
    move.w  RandomState.w, d0
    andi.w  #0x1e0, d0
    move.w  (a0, d0.w), d1
    move.w  (a1, d0.w), d2
    ext.l  d1
    ext.l  d2
    asl.l  #0x3, d1
    asl.l  #0x3, d2
    move.l  d1, recMotionY(a5)
    move.l  d2, recMotionX(a5)
    rts
/*
 * Install record 0B without ticking; later contact preempts lifetime expiry.
 * Expiry alone fires eight radial shots ($04BC), sixteen ($0528), or the
 * difficulty-scaled aimed fan ($0524). Failure keeps the allocated prefix.
 * Negative vitality preempts every phase and contact: award packed BCD 3889
 * and attempt one aimed orb on every difficulty, without the expiry burst.
 * @input A5.l record, selector $04BC, also $0524, $0528
 * @trash A0 A1 A2 D0 D1 D2 D4 D5 D6 D7
 * @effect lifetime, blink and motion; above timer 15 try $0100/$56618 every
 *         fourth frame, otherwise stop X only and blink; every conversion
 *         stops full XY/phase/membership into $0100/$5663A with cue $DD
 * @note no arena cull or internal integration/hardware; preserves A5;
 *       XNZVC may change, no public CCR. Empty trail slots retain phase/motion.
 * @evidence Confirmed
 */
LifetimeBurstEmitter_Update:
    tst.w  recVitality(a5)
    bpl.opt  LifetimeBurstEmitter_InitializeVisuals
    move.l  #0x3889, d0 /* 3,889 pts (BCD) */
    jsr  AwardScore.l
    bsr.w  DifficultyProjectile_SpawnAimedShotAtPlayer
LifetimeBurstEmitter_ConvertToDefeatAppearance:
    move.w  #ObjectSelector_ScriptedAppearance, recType(a5)
    move.l  #AppearanceScript_BurstPal3, LifetimeBurstEmitter_DefeatAppearance(a5)
    clr.w  LifetimeBurstEmitter_LifecyclePhase(a5)
    clr.b  recCollisionMembership(a5)
    clr.l  recMotionX(a5)
    clr.l  recMotionY(a5)
    move.b  #0xdd, d0
    jmp  SoundCommandQueue_Enqueue.l
LifetimeBurstEmitter_InitializeVisuals:
    tst.w  LifetimeBurstEmitter_LifecyclePhase(a5)
    bne.opt  LifetimeBurstEmitter_RunLifetimeAndCollision
    movea.l  #OrbitingInitializer_Record0B, a0
    bsr.w  OrbitingInitializer_FullRecordAndAdvance
    tst.w  recMotionX(a5)
    bmi.opt  LifetimeBurstEmitter_FaceLeftAfterInitialization
    bset  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    rts
LifetimeBurstEmitter_FaceLeftAfterInitialization:
    bclr  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    rts
LifetimeBurstEmitter_RunLifetimeAndCollision:
    btst  #CollisionStatus_Damage3TargetBit, recCollisionStatus(a5)
    bne.opt  LifetimeBurstEmitter_ConvertToDefeatAppearance
    subq.w  #0x1, LifetimeBurstEmitter_Lifetime(a5)
    bpl.opt  LifetimeBurstEmitter_UpdateLateLifetime
    move.w  recType(a5), d7
    bsr.opt  LifetimeBurstEmitter_ConvertToDefeatAppearance
    cmpi.w  #ObjectSelector_LifetimeBurstEmitterEightShotVariant, d7
    beq.w  RadialProjectile_SpawnEightShotRing
    cmpi.w  #ObjectSelector_LifetimeBurstEmitter, d7
    beq.w  RadialProjectile_SpawnSixteenShotRing
    move.w  recScreenX(a5), d6
    move.w  recScreenY(a5), d7
    bra.w  ProjectileFan_SpawnAimedByDifficulty
LifetimeBurstEmitter_UpdateLateLifetime:
    cmpi.w  #0x10, LifetimeBurstEmitter_Lifetime(a5)
    bpl.opt  LifetimeBurstEmitter_SpawnTrailingEffect
    clr.l  recMotionX(a5)
    btst  #SceneFrame_ParityBit, SceneFrameCounter_LowByte.w
    bne.opt  LifetimeBurstEmitter_BlinkOff
    bset  #RecControl_RenderEnabledBit, recRenderState(a5)
    rts
LifetimeBurstEmitter_BlinkOff:
    bclr  #RecControl_RenderEnabledBit, recRenderState(a5)
LifetimeBurstEmitter_SpawnTrailingEffect_Return:
    rts
LifetimeBurstEmitter_SpawnTrailingEffect:
    move.w  SceneFrameCounter.w, d0
    andi.w  #0x3, d0
    bne.opt  LifetimeBurstEmitter_SpawnTrailingEffect_Return
    jsr  FindFreeRecord_D400.l
    bne.opt  LifetimeBurstEmitter_SpawnTrailingEffect_Return
    move.w  #ObjectSelector_ScriptedAppearance, recType(a0)
    move.l  #AppearanceScript_AngleFollowSceneAndProjectileControllers_01, SceneProjectileRecord_AppearanceOrLifetime(a0)
    move.w  recScreenX(a5), recScreenX(a0)
    move.w  recScreenY(a5), recScreenY(a0)
    btst  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    beq.opt  LifetimeBurstEmitter_OffsetTrailingEffectRight
    subi.w  #0x10, recScreenX(a0)
    rts
LifetimeBurstEmitter_OffsetTrailingEffectRight:
    addi.w  #0x10, recScreenX(a0)
    rts
/*
 * One frame: the two palette pulses and the fade pair; then, with TransitionFlags bit 3
 * set and negative vitality, the defeat is armed (score $77777, phase $0C, pending
 * attack $74, collision and motion cleared); then, while TransitionFlags bit 2 is set,
 * X is held in $92..$1AE and Y in $A2..$14E; then the phase handler.
 * @input A5.l scene record, selector $0488, phase $00..$7C in steps of 4
 * @trash A0 A1 A2 A3 A4 A6 D0 D1 D2 D3 D4 D5 D6 D7
 * @effect angle-follow record batches and their hitbox record; AngleTweenSlots; palette pulses and fades;
 *         formation children and projectiles by phase; score on defeat
 * @evidence Observed
 */
AngleFollowFormationScene_Update:
    jsr  SceneEventTimelineController_PulsePaletteFromFrame.l
    jsr  SceneEventTimelineController_PulseTwoRunsFromFrame.l
    jsr  PaletteFadePair_TickOrRestore.l
    btst  #AfTrans_DefeatEnableBit, AngleFollowFormationScene_TransitionFlags.w
    beq.opt  AngleFollowFormationScene_ClampArenaBeforeDispatch
    tst.w  recVitality(a5)
    bpl.opt  AngleFollowFormationScene_ClampArenaBeforeDispatch
    move.l  #0x77777, d0 /* 77,777 pts (BCD) */
    jsr  AwardScore.l
    move.w  #AfScene_Phase_FlinchWait, AngleFollowFormationScene_LifecyclePhase(a5)
    move.w  #AfScene_Phase_InitDefeat, AngleFollowFormationScene_PendingAttackPhase.w
    moveq  #0, d0
    move.w  d0, recVitality(a5)
    move.b  d0, recCollisionMembership(a5)
    move.b  d0, AngleFollowFormationScene_TransitionFlags.w
    move.l  d0, recMotionX(a5)
    move.l  d0, recMotionY(a5)
/* The transition tail has disabled the defeated root above.  While bit 2
 * remains set, constrain its X/Y coordinates to the active arena, then send
 * the resulting record through the selected child-phase handler. */
AngleFollowFormationScene_ClampArenaBeforeDispatch:
    btst  #AfTrans_ClampArenaBit, AngleFollowFormationScene_TransitionFlags.w
    beq.opt  AngleFollowFormationScene_DispatchLifecyclePhase
    cmpi.w  #0x1b0, recScreenX(a5)
    bmi.opt  AngleFollowFormationScene_CheckArenaLeftBoundary
    move.w  #0x1ae, recScreenX(a5)
    bra.opt  AngleFollowFormationScene_CheckArenaBottomBoundary
AngleFollowFormationScene_CheckArenaLeftBoundary:
    cmpi.w  #0x90, recScreenX(a5)
    bpl.opt  AngleFollowFormationScene_CheckArenaBottomBoundary
    move.w  #0x92, recScreenX(a5)
AngleFollowFormationScene_CheckArenaBottomBoundary:
    cmpi.w  #0x150, recScreenY(a5)
    bmi.opt  AngleFollowFormationScene_CheckArenaTopBoundary
    move.w  #0x14e, recScreenY(a5)
    bra.opt  AngleFollowFormationScene_DispatchLifecyclePhase
AngleFollowFormationScene_CheckArenaTopBoundary:
    cmpi.w  #0xa0, recScreenY(a5)
    bpl.opt  AngleFollowFormationScene_DispatchLifecyclePhase
    move.w  #0xa2, recScreenY(a5)
AngleFollowFormationScene_DispatchLifecyclePhase:
    movea.w  AngleFollowFormationScene_LifecyclePhase(a5), a0
    movea.l  AngleFollowFormationScene_LifecyclePhaseTable(pc, a0.w), a0
    jmp  (a0)

/*
 * Scene phase graph (the stores to +$04; every phase was also run in the shipped game
 * from a fresh record):
 *   opening  $00 -> $04 -> $5C -> $60 -> $64 drift out to the banner -> $68 -> $6C -> $70 -> $1C
 *   combat   $1C attack drift loop -> $20 melee transition -> $24 side fragment -> $1C
 *   attack   a melee trigger or SelectUnrepeatedAttack stores $0C flinch recovery; $0C -> $10,
 *            which enters the pending phase from AttackPhaseByRandomIndex:
 *            $18 -> $1C, $28 -> $2C, $30 -> $34, $38 -> $3C, $40 -> $44 or $48, $4C -> $50, $54 -> $58
 *   defeat   pending $74 -> $78 fall -> $7C retire
 * Entries arriving from outside first run InitializeAngleFollowRecords (palette pair,
 * record batch, hitbox record, nine-slot tween). $08/$18 and $14/$1C share handlers.
 */
AngleFollowFormationScene_LifecyclePhaseTable:
    .4byte  AngleFollowFormationScene_InitializeTileStreaming /* phase $00 */
    .4byte  AngleFollowFormationScene_QueueOpeningFormationRows /* phase $04 */
    .4byte  AngleFollowFormationScene_InstallOpeningFormation /* phase $08 */
    .4byte  AngleFollowFormationScene_RunFlinchRecoveryTimer /* phase $0C */
    .4byte  AngleFollowFormationScene_ApplyPendingAttackPhase /* phase $10 */
    .4byte  AngleFollowFormationScene_RunAttackDriftLoop /* phase $14 */
    .4byte  AngleFollowFormationScene_InstallOpeningFormation /* phase $18 */
    .4byte  AngleFollowFormationScene_RunAttackDriftLoop /* phase $1C */
    .4byte  AngleFollowFormationScene_RunMeleeTransition /* phase $20 */
    .4byte  AngleFollowFormationScene_SpawnSideFragment /* phase $24 */
    .4byte  AngleFollowFormationScene_ChooseEarlyFormation /* phase $28 */
    .4byte  AngleFollowFormationScene_RunChildBurstAndAdvanceTween /* phase $2C */
    .4byte  AngleFollowFormationScene_ChooseSecondFormation /* phase $30 */
    .4byte  AngleFollowFormationScene_RunVerticalDriftTween /* phase $34 */
    .4byte  AngleFollowFormationScene_InitializeMidFormation /* phase $38 */
    .4byte  AngleFollowFormationScene_RunFanSpreadAttack /* phase $3C */
    .4byte  AngleFollowFormationScene_ChooseMainFormation /* phase $40 */
    .4byte  AngleFollowFormationScene_RunDescendingAngleAttack /* phase $44 */
    .4byte  AngleFollowFormationScene_RunCameraRadialAttack /* phase $48 */
    .4byte  AngleFollowFormationScene_InitializeWideFormation /* phase $4C */
    .4byte  AngleFollowFormationScene_RunCounterRotateAttack /* phase $50 */
    .4byte  AngleFollowFormationScene_InitializeExtendedFormation /* phase $54 */
    .4byte  AngleFollowFormationScene_RunGapTriggeredReverseAttack /* phase $58 */
    .4byte  AngleFollowFormationScene_QueueTransitionFormationRows /* phase $5C */
    .4byte  AngleFollowFormationScene_RebuildTransitionFormation /* phase $60 */
    .4byte  AngleFollowFormationScene_DriftOutwardToBanner /* phase $64 */
    .4byte  AngleFollowFormationScene_WaitBannerThenReenter /* phase $68 */
    .4byte  AngleFollowFormationScene_ExitBannerApproach /* phase $6C */
    .4byte  AngleFollowFormationScene_ArmPostBannerCombat /* phase $70 */
    .4byte  AngleFollowFormationScene_InitializeDefeatApproach /* phase $74 */
    .4byte  AngleFollowFormationScene_RunDefeatFall /* phase $78 */
    .4byte  AngleFollowFormationScene_RetireScene /* phase $7C */

AngleFollowFormationScene_InitializeTileStreaming:
/* SCENE POLICY: entered after the timeline's partial C980 retype, or another
 * caller-established phase-zero record. The common prologue has already run,
 * including a possible arena clamp from retained flags; this phase does not
 * seed history clocks, biases, tweens or child slots.
 * Clear the local flag views even while waiting. Once interpreter and banner
 * gates are clear, this phase advances to $04 and hands the local list below
 * to CommandStream_Setup; the list decodes AngleFollowFormationSceneTiles_VRAM6000 into VRAM
 * $6000.  The terminal $7C phase later retires the root and clears the
 * scene overlay workspace in RAM; uploaded VRAM tiles survive this teardown.
 */
    clr.w  AngleFollowFormationScene_TransitionFlags.w
    clr.w  AngleFollowFormationScene_FormationFlags(a5)
    tst.w  CommandInterpreterControl.w
    bne.opt  AngleFollowFormationScene_InitializeTileStreaming_Return
    tst.w  BannerMode.w
    bne.opt  AngleFollowFormationScene_InitializeTileStreaming_Return
    addq.w  #0x4, AngleFollowFormationScene_LifecyclePhase(a5)
    movea.l  #AngleFollowFormationScene_TileLoadCommand, a0
    movem.l  a5, -(a7)
    jsr  CommandStream_Setup.l
    movem.l  (a7)+, a5
AngleFollowFormationScene_InitializeTileStreaming_Return:
    rts

AngleFollowFormationScene_TileLoadCommand:
    .2byte  0x0003 /* decode 4bpp tiles to VRAM */
    .4byte  AngleFollowFormationSceneTiles_VRAM6000
    .2byte  0x6000 /* VRAM destination */
    .2byte  0xFFFF /* end of list */

/*
 * The command interpreter is the only gate between the tile upload and the
 * first record rows.  Once it is idle, queue both five-row VDP blocks, arm the
 * phase timer consumed by the later formation phases, and announce the scene
 * through sound command $B5.
 */
AngleFollowFormationScene_QueueOpeningFormationRows:
    tst.w  CommandInterpreterControl.w
    bne.opt  AngleFollowFormationScene_QueueOpeningFormationRows_WaitForCommandIdle
    move.w  #AfScene_Phase_QueueTrans, AngleFollowFormationScene_LifecyclePhase(a5)
    move.w  #0x20, AngleFollowFormationScene_PhaseTimer.w
    bsr.w  AngleFollowFormationScene_QueueOpeningRowsFromVram
    move.b  #0xb5, d0
    jsr  SoundCommandQueue_Enqueue.l
AngleFollowFormationScene_QueueOpeningFormationRows_WaitForCommandIdle:
    rts
/*
 * Install the first angle/follow batches and their hitbox contract, then begin
 * the nine-slot tween.  Phase $18 shares this entry: it is a second entry into
 * the same constructor path after the scene has selected another formation.
 */
AngleFollowFormationScene_InstallOpeningFormation:
    addq.w  #0x4, AngleFollowFormationScene_LifecyclePhase(a5)
    bsr.opt  AngleFollowFormationScene_InitializeAngleFollowRecords
    bsr.w  AngleFollowFormationScene_SpawnProjectileRing
    move.b  #0xa6, d0
    jmp  SoundCommandQueue_Enqueue.l
AngleFollowFormationScene_InitializeAngleFollowRecords:
    movea.l  #SharedAngleFollow_PaletteData, a4
    jsr  PaletteFadePair_LoadFromStream.l
    movea.l  #SharedAngleFollow_OpeningDescriptors, a0
    movea.l  #SharedAngleFollow_OpeningRadiusLimits, a1
    movea.l  #SevenForceSoldier_RecordParameters, a2
    moveq  #16, d7
    movea.w  a5, a4
    move.w  #0x8000, AngleFollowBatch_AttributeSeed.w
    jsr  AngleFollowRecordBatch_InitializeKeepPriority.l
    movea.l  #SharedAngleFollow_OpeningSecondaryDescriptors, a0
    movea.l  #SharedAngleFollow_OpeningSecondaryRadiusLimits, a1
    movea.l  #SharedAngleFollow_SecondaryRecordParameters, a2
    moveq  #11, d7
    jsr  AngleFollowRecordBatch_InitializeKeepPriority.l
    movea.l  #AngleFollowFormationScene_Hitbox_OpeningFormation, a0
    bsr.w  AngleFollowFormationScene_ApplyFormationHitbox
    move.w  #0x30, AngleFollowFormationScene_PhaseTimer.w
    movea.l  #SharedAngleFollow_OpeningAngleTargets, a0
    moveq  #18, d3
    bsr.w  AngleFollowFormationScene_BeginTweenNineSlots
    clr.l  recMotionX(a5)
    clr.l  recMotionY(a5)
    rts
AngleFollowFormationScene_InitializeMidFormation:
    addq.w  #0x4, AngleFollowFormationScene_LifecyclePhase(a5)
    movea.l  #SevenForce_AngleFollowPaletteBlock+0x24, a4
    jsr  PaletteFadePair_LoadFromStream.l
    movea.l  #AngleFollowFormation_MidPrimaryDescriptors, a0
    movea.l  #AngleFollowFormation_MidPrimaryRadiusLimits, a1
    movea.l  #SevenForceUrchin_RecordParameters, a2
    moveq  #8, d7
    movea.w  a5, a4
    move.w  #0x8000, AngleFollowBatch_AttributeSeed.w
    jsr  AngleFollowRecordBatch_InitializeKeepPriority.l
    movea.l  #AngleFollowFormation_MidSecondaryDescriptors, a0
    movea.l  #AngleFollowFormation_MidSecondaryRadiusLimits, a1
    movea.l  #SevenForceUrchin_SecondaryRecordParameters, a2
    moveq  #7, d7
    jsr  AngleFollowRecordBatch_InitializeKeepPriority.l
    move.w  #ObjectSelector_AngleFollowFormationScene, recType(a5)
    clr.l  recMotionX(a5)
    clr.l  recMotionY(a5)
    movea.l  #AngleFollowFormationScene_Hitbox_MidFormation, a0
    bsr.w  AngleFollowFormationScene_ApplyFormationHitbox
    move.b  #0xb9, d0
    jsr  SoundCommandQueue_Enqueue.l
    move.w  AngleFollowFormationScene_FormationFlags(a5), d0
    andi.w  #AfForm_PrevEagleCrabTails, d0
    beq.opt  AngleFollowFormationScene_SetMidFormationDuration
    move.w  #0x80, AngleFollowFormationScene_PhaseTimer.w
    rts
AngleFollowFormationScene_SetMidFormationDuration:
    move.w  #0x180, AngleFollowFormationScene_PhaseTimer.w
    rts
AngleFollowFormationScene_ChooseMainFormation:
    move.w  DifficultySetting.w, d0
    beq.opt  AngleFollowFormationScene_ChooseMainFormation_UseWarmup
    cmpi.w  #0x578, recVitality(a5)
    bmi.opt  AngleFollowFormationScene_ChooseMainFormation_SkipWarmup
    cmpi.w  #Difficulty_Hard, d0
    bmi.opt  AngleFollowFormationScene_ChooseMainFormation_UseWarmup
AngleFollowFormationScene_ChooseMainFormation_SkipWarmup:
    addq.w  #0x8, AngleFollowFormationScene_LifecyclePhase(a5)
    bra.opt  AngleFollowFormationScene_InitializeMainFormation
AngleFollowFormationScene_ChooseMainFormation_UseWarmup:
    addq.w  #0x4, AngleFollowFormationScene_LifecyclePhase(a5)
    move.w  #0x40, AngleFollowFormationScene_PhaseTimer.w
AngleFollowFormationScene_InitializeMainFormation:
    movea.l  #SevenForce_AngleFollowPaletteBlock+0x18, a4
    jsr  PaletteFadePair_LoadFromStream.l
    movea.l  #AngleFollowFormation_MainDescriptors, a0
    movea.l  #AngleFollowFormation_MainRadiusLimits, a1
    movea.l  #SevenForceBlaster_RecordParameters, a2
    moveq  #15, d7
    movea.w  a5, a4
    move.w  #0x8000, AngleFollowBatch_AttributeSeed.w
    jsr  AngleFollowRecordBatch_InitializeKeepPriority.l
    move.w  #ObjectSelector_AngleFollowFormationScene, recType(a5)
    clr.w  AngleFollowFormationScene_AttackSideFlag(a5)
    clr.l  recMotionX(a5)
    clr.l  recMotionY(a5)
    movea.l  #AngleFollowFormationScene_Hitbox_MainFormation, a0
    bsr.w  AngleFollowFormationScene_ApplyFormationHitbox
    bsr.w  AngleFollowFormationScene_ComputeAngleToPlayer
    addi.w  #0x80, d2
    andi.w  #0x1fe, d2
    move.w  d2, AngleFollowFormationScene_FormationAngle(a5)
    jsr  SevenForce_LoadBlasterJointAngles.l
    move.b  #0xba, d0
    jsr  SoundCommandQueue_Enqueue.l
    move.w  AngleFollowFormationScene_FormationFlags(a5), d0
    andi.w  #AfForm_PrevEagleCrabTiger, d0
    beq.opt  AngleFollowFormationScene_SetMainFormationCadence
    move.w  #0x80, AngleFollowFormationScene_AttackCadenceTimer.w
    rts
AngleFollowFormationScene_SetMainFormationCadence:
    move.w  #0x180, AngleFollowFormationScene_AttackCadenceTimer.w
    rts
AngleFollowFormationScene_InitializeExtendedFormation:
    addq.w  #0x4, AngleFollowFormationScene_LifecyclePhase(a5)
    movea.l  #AngleFollowFormation_ExtendedPaletteData, a4
    jsr  PaletteFadePair_LoadFromStream.l
    movea.l  #AngleFollowFormation_ExtendedDescriptors, a0
    movea.l  #AngleFollowFormation_ExtendedRadiusLimits, a1
    movea.l  #SevenForceCrab_RecordParameters, a2
    moveq  #22, d7
    movea.w  a5, a4
    move.w  #0x8000, AngleFollowBatch_AttributeSeed.w
    jsr  AngleFollowRecordBatch_InitializeKeepPriority.l
    movea.l  #AngleFollowFormationScene_Hitbox_ExtendedFormation, a0
    bsr.w  AngleFollowFormationScene_ApplyFormationHitbox
    move.w  #ObjectSelector_AngleFollowFormationScene, recType(a5)
    clr.w  AngleFollowFormationScene_AttackSideFlag(a5)
    move.w  #0xffff, AngleFollowFormationScene_AttackCadenceTimer.w
    jsr  SevenForce_LoadCrabJointAngles.l
    bsr.w  AngleFollowFormationScene_ComputeAngleToPlayer
    addi.w  #0x80, d2
    andi.w  #0x1fe, d2
    move.w  d2, AngleFollowFormationScene_FormationAngle(a5)
    move.b  #0xc7, d0
    jsr  SoundCommandQueue_Enqueue.l
    move.w  AngleFollowFormationScene_FormationFlags(a5), d0
    andi.w  #AfForm_PrevSolTigerTails, d0
    bne.opt  AngleFollowFormationScene_SetExtendedFormationDuration
    move.w  #0x180, AngleFollowFormationScene_PhaseTimer.w
    rts
AngleFollowFormationScene_SetExtendedFormationDuration:
    move.w  #0x80, AngleFollowFormationScene_PhaseTimer.w
    rts
AngleFollowFormationScene_ChooseEarlyFormation:
    btst  #AfForm_SoldierBit, AngleFollowFormationScene_FormationFlags(a5)
    bne.opt  AngleFollowFormationScene_InitializeEarlyFormation
    cmpi.w  #0xe0, recScreenX(a5)
    bmi.opt  AngleFollowFormationScene_InitializeEarlyFormation
    move.w  #AfForm_PrevTailsToTiger, AngleFollowFormationScene_FormationFlags(a5)
    bra.w  AngleFollowFormationScene_InitializeSecondFormation
AngleFollowFormationScene_InitializeEarlyFormation:
    move.w  #AfScene_Phase_BurstTween, AngleFollowFormationScene_LifecyclePhase(a5)
    movea.l  #SevenForce_AngleFollowPaletteBlock+0x30, a4
    jsr  PaletteFadePair_LoadFromStream.l
    movea.l  #AngleFollowFormation_EarlyPrimaryDescriptors, a0
    movea.l  #AngleFollowFormation_EarlyPrimaryRadiusLimits, a1
    movea.l  #SevenForceTails_RecordParameters, a2
    moveq  #9, d7
    movea.w  a5, a4
    move.w  #0x8000, AngleFollowBatch_AttributeSeed.w
    jsr  AngleFollowRecordBatch_InitializeKeepPriority.l
    movea.l  #AngleFollowFormation_EarlySecondaryDescriptors, a0
    movea.l  #AngleFollowFormation_EarlySecondaryRadiusLimits, a1
    movea.l  #SevenForceTails_SecondaryRecordParameters, a2
    moveq  #3, d7
    movea.w  #ObjectPoolCE00Start+0x180, a4
    jsr  AngleFollowRecordBatch_InitializeKeepPriority.l
    movea.l  #AngleFollowInlineFrame_Tile31C, a0
    movea.l  #AngleFollowInlineFrame_Tile318, a3
    move.w  #0xc, PackedSpriteHistory_BirthRadius.w
    jsr  SevenForce_BuildThreeHistorySpritePairs.l
    move.w  #ObjectSelector_AngleFollowFormationScene, recType(a5)
    movea.l  #AngleFollowFormationScene_Hitbox_EarlyFormation, a0
    bsr.w  AngleFollowFormationScene_ApplyFormationHitbox
    bsr.w  AngleFollowFormationScene_ApplyTransientChildHitbox
    move.w  #0x50, AngleFollowFormationScene_PhaseTimer.w
    move.w  #AfSide_Left, AngleFollowFormationScene_AttackSideFlag(a5)
    move.l  #SevenForceTails_AngleTweenScript, AfScene_TweenScript(a5)
    clr.w  AfScene_TweenPhase(a5)
    clr.l  recMotionY(a5)
    move.b  #0xb7, d0
    jsr  SoundCommandQueue_Enqueue.l
    cmpi.w  #0xe0, recScreenX(a5)
    bmi.opt  AngleFollowFormationScene_SetEarlyFormationSpeed
    move.l  #0x10000, recMotionX(a5)
    rts
AngleFollowFormationScene_SetEarlyFormationSpeed:
    move.l  #0x20000, recMotionX(a5)
    rts
AngleFollowFormationScene_ChooseSecondFormation:
    cmpi.w  #0x100, recScreenX(a5)
    bpl.opt  AngleFollowFormationScene_InitializeSecondFormation
    move.w  #AfForm_PrevTigerToTails, AngleFollowFormationScene_FormationFlags(a5)
    bra.w  AngleFollowFormationScene_InitializeEarlyFormation
AngleFollowFormationScene_InitializeSecondFormation:
    move.w  #AfScene_Phase_VertDrift, AngleFollowFormationScene_LifecyclePhase(a5)
    movea.l  #SevenForce_AngleFollowPaletteBlock+0x0C, a4
    jsr  PaletteFadePair_LoadFromStream.l
    movea.l  #AngleFollowFormation_SecondPrimaryDescriptors, a0
    movea.l  #AngleFollowFormation_SecondPrimaryRadiusLimits, a1
    movea.l  #SevenForceTiger_RecordParameters, a2
    moveq  #10, d7
    movea.w  a5, a4
    move.w  #0x8000, AngleFollowBatch_AttributeSeed.w
    jsr  AngleFollowRecordBatch_InitializeKeepPriority.l
    movea.l  #AngleFollowFormation_SecondSecondaryDescriptors, a0
    movea.l  #AngleFollowFormation_SecondSecondaryRadiusLimits, a1
    movea.l  #SevenForceTiger_SecondaryRecordParameters, a2
    moveq  #5, d7
    jsr  AngleFollowRecordBatch_InitializeKeepPriority.l
    movea.l  #AngleFollowFormation_SecondTertiaryDescriptors, a0
    movea.l  #AngleFollowFormation_SecondTertiaryRadiusLimits, a1
    movea.l  #SevenForceTiger_TertiaryRecordParameters, a2
    moveq  #1, d7
    jsr  AngleFollowRecordBatch_InitializeKeepPriority.l
    jsr  SevenForce_ResetTigerJointPose.l
    movea.l  #AngleFollowFormationScene_Hitbox_SecondFormation, a0
    bsr.w  AngleFollowFormationScene_ApplyFormationHitbox
    move.w  #0x28, AngleFollowFormationScene_PhaseTimer.w
    move.w  #ObjectSelector_AngleFollowFormationScene, recType(a5)
    move.w  #AfSide_Left, AngleFollowFormationScene_AttackSideFlag(a5)
    clr.w  AngleFollowFormationScene_FormationAngle(a5)
    move.l  #-0x58000, recMotionX(a5)
    move.l  #-0x18000, recMotionY(a5)
    move.b  #0xa3, d0
    jmp  SoundCommandQueue_Enqueue.l
AngleFollowFormationScene_InitializeWideFormation:
    addq.w  #0x4, AngleFollowFormationScene_LifecyclePhase(a5)
    movea.l  #SevenForce_AngleFollowPaletteBlock, a4
    jsr  PaletteFadePair_LoadFromStream.l
    movea.l  #AngleFollowFormation_WideDescriptors, a0
    movea.l  #AngleFollowFormation_WideRadiusLimits, a1
    movea.l  #SevenForceEagle_RecordParameters, a2
    moveq  #29, d7
    movea.w  a5, a4
    move.w  #0x8000, AngleFollowBatch_AttributeSeed.w
    jsr  AngleFollowRecordBatch_InitializeKeepPriority.l
    movea.l  #AngleFollowFormationScene_Hitbox_WideFormation, a0
    bsr.w  AngleFollowFormationScene_ApplyFormationHitbox
    move.w  #ObjectSelector_AngleFollowFormationScene, recType(a5)
    clr.w  AngleFollowFormationScene_AttackSideFlag(a5)
    move.w  #0xf, AngleFollowFormationScene_AttackCadenceTimer.w
    clr.w  AngleFollowFormationScene_RowRotationPhase.w
    jsr  SevenForce_LoadEagleJointAngles.l
    bsr.w  AngleFollowFormationScene_ComputeAngleToPlayer
    addi.w  #0x80, d2
    andi.w  #0x1fe, d2
    move.w  d2, AngleFollowFormationScene_FormationAngle(a5)
    movea.l  #AngleFollowFormationScene_Hitbox_WideFormationAuxiliary, a0
    movea.w  #FixedRecordC9E0+0x300, a1
    bsr.w  AngleFollowFormationScene_CopyHitboxToRecord
    movea.l  #AngleFollowFormationScene_Hitbox_WideFormationAuxiliary, a0
    movea.w  #ObjectPoolCE00Start+0xC0, a1
    bsr.w  AngleFollowFormationScene_CopyHitboxToRecord
    move.b  #0xb2, d0
    jsr  SoundCommandQueue_Enqueue.l
    move.w  #0x180, AngleFollowFormationScene_PhaseTimer.w
    btst  #AfForm_SoldierBit, AngleFollowFormationScene_FormationFlags(a5)
    beq.opt  AngleFollowFormationScene_InitializeWideFormation_KeepDuration
    move.w  #0x80, AngleFollowFormationScene_PhaseTimer.w
AngleFollowFormationScene_InitializeWideFormation_KeepDuration:
    rts
AngleFollowFormationScene_QueueTransitionFormationRows:
    subq.w  #0x1, AngleFollowFormationScene_PhaseTimer.w
    bpl.w  AngleFollowFormationScene_ReturnAfterPhaseTick
    addq.w  #0x4, AngleFollowFormationScene_LifecyclePhase(a5)
    move.w  #0x20, AngleFollowFormationScene_PhaseTimer.w
    bra.w  AngleFollowFormationScene_QueueTransitionRowsFromVram
AngleFollowFormationScene_RebuildTransitionFormation:
    subq.w  #0x1, AngleFollowFormationScene_PhaseTimer.w
    bpl.opt  AngleFollowFormationScene_RebuildTransitionFormation_TickFlinchAndSpread
    addq.w  #0x4, AngleFollowFormationScene_LifecyclePhase(a5)
    bsr.w  AngleFollowFormationScene_InitializeAngleFollowRecords
    move.b  #0x88, d0
    clr.w  d2
    bsr.w  AngleFollowFormationScene_ShiftRenderedRecordPriorities
    move.w  #0x110, recScreenX(a5)
    move.w  #0x730, d0
    sub.w  SceneCamera_PlaneA_Y.w, d0
    move.w  d0, recScreenY(a5)
    move.l  #-0x68000, recMotionY(a5)
    move.l  #-0x10000, recMotionX(a5)
    clr.b  recCollisionMembership(a5)
    move.w  #AfSide_Left, AngleFollowFormationScene_AttackSideFlag(a5)
AngleFollowFormationScene_RebuildTransitionFormation_TickFlinchAndSpread:
    bsr.w  AngleFollowFormationScene_TickFlinchTimer
    jmp  SevenForce_TickSoldierTweenAndSpreadAngles.l
AngleFollowFormationScene_DriftOutwardToBanner:
    btst  #SceneFrame_ParityBit, SceneFrameCounter_LowByte.w
    bne.opt  AngleFollowFormationScene_DriftOutwardToBanner_AdvanceAngle
    addq.w  #0x2, AngleFollowFormationScene_FormationAngle(a5)
    andi.w  #TrigWave_OffsetMask, AngleFollowFormationScene_FormationAngle(a5)
AngleFollowFormationScene_DriftOutwardToBanner_AdvanceAngle:
    addi.l  #0x1800, recMotionX(a5)
    addi.l  #0x3000, recMotionY(a5)
    bpl.opt  AngleFollowFormationScene_DriftOutwardToBanner_ClampVerticalMotion
    cmpi.l  #-0x4000, recMotionY(a5)
    bmi.opt  AngleFollowFormationScene_DriftOutwardToBanner_CheckArenaExit
AngleFollowFormationScene_DriftOutwardToBanner_ClampVerticalMotion:
    clr.l  recMotionY(a5)
    clr.w  d0
    move.w  d0, d2
    bsr.w  AngleFollowFormationScene_ShiftRenderedRecordPriorities
AngleFollowFormationScene_DriftOutwardToBanner_CheckArenaExit:
    cmpi.w  #0x3c0, recScreenX(a5)
    bmi.opt  AngleFollowFormationScene_DriftOutwardToBanner_TickRecords
    addq.w  #0x4, AngleFollowFormationScene_LifecyclePhase(a5)
    clr.l  recMotionX(a5)
    clr.l  recMotionY(a5)
    move.w  #BannerMode_BeginMessage, BannerMode.w
    move.l  #BannerMessageList_SpaceflightSevenForce, BannerMessageListCursor.w
AngleFollowFormationScene_DriftOutwardToBanner_TickRecords:
    bsr.w  AngleFollowFormationScene_TickFlinchTimer
    jmp  SevenForce_TickSoldierTweenAndSpreadAngles.l
AngleFollowFormationScene_WaitBannerThenReenter:
    tst.w  BannerMode.w
    bne.opt  AngleFollowFormationScene_WaitBannerThenReenter_WaitForBanner
    addq.w  #0x4, AngleFollowFormationScene_LifecyclePhase(a5)
    move.w  #0x1e0, recScreenX(a5)
    move.w  #0x100, recScreenY(a5)
    move.l  #-0x18000, recMotionX(a5)
    clr.w  AngleFollowFormationScene_FormationAngle(a5)
    move.b  #0x88, d0
    move.w  #0x8000, d2
    bsr.w  AngleFollowFormationScene_ShiftRenderedRecordPriorities
AngleFollowFormationScene_WaitBannerThenReenter_WaitForBanner:
    rts
AngleFollowFormationScene_ExitBannerApproach:
    cmpi.w  #0x1a0, recScreenX(a5)
    bpl.opt  AngleFollowFormationScene_ExitBannerApproach_CheckX
    addq.w  #0x4, AngleFollowFormationScene_LifecyclePhase(a5)
    move.w  #0x20, AngleFollowFormationScene_BannerExitTimer.w
    clr.l  recMotionX(a5)
AngleFollowFormationScene_ExitBannerApproach_CheckX:
    jmp  SevenForce_TickSoldierTweenAndSpreadAngles.l
AngleFollowFormationScene_ArmPostBannerCombat:
    subq.w  #0x1, AngleFollowFormationScene_BannerExitTimer.w
    bpl.opt  AngleFollowFormationScene_ArmPostBannerCombat_TickRecords
    move.w  #BannerMode_BossBarBegin, BannerMode.w
    move.w  a5, BannerBossRecord.w
    move.w  #0x1690, recVitality(a5)
    move.b  #(1<<CollisionList2Bit|1<<CollisionList3Bit), recCollisionMembership(a5)
    move.w  #AfScene_Phase_DriftLoop, AngleFollowFormationScene_LifecyclePhase(a5)
    bset  #AfForm_SoldierBit, AngleFollowFormationScene_AttackMask(a5)
    bset  #AfTrans_ClampArenaBit, AngleFollowFormationScene_TransitionFlags.w
    bset  #AfTrans_DefeatEnableBit, AngleFollowFormationScene_TransitionFlags.w
    move.w  #0x40, AngleFollowFormationScene_PhaseTimer.w
AngleFollowFormationScene_ArmPostBannerCombat_TickRecords:
    jmp  SevenForce_TickSoldierTweenAndSpreadAngles.l
AngleFollowFormationScene_InitializeDefeatApproach:
    addq.w  #0x4, AngleFollowFormationScene_LifecyclePhase(a5)
    jsr  RequestSoundCAEveryEighthFrame.l
    bsr.w  AngleFollowFormationScene_InitializeAngleFollowRecords
    clr.b  recCollisionMembership(a5)
    clr.w  AngleFollowFormationScene_AttackSideFlag(a5)
    move.w  #0x20, AngleFollowFormationScene_FormationAngle(a5)
    move.l  #-0x8000, recMotionX(a5)
    move.w  #0x8000, AfScene_DefeatMotionYFrac(a5)
    rts
AngleFollowFormationScene_RunDefeatFall:
    jsr  RequestSoundCAEveryEighthFrame.l
    cmpi.w  #0x40, recScreenX(a5)
    bmi.opt  AngleFollowFormationScene_RunDefeatFall_BeginRetirement
    cmpi.w  #0x1a0, recScreenY(a5)
    bmi.opt  AngleFollowFormationScene_RunDefeatFall_UpdateBodies
AngleFollowFormationScene_RunDefeatFall_BeginRetirement:
    addq.w  #0x4, AngleFollowFormationScene_LifecyclePhase(a5)
    move.w  #0x80, AngleFollowFormationScene_PhaseTimer.w
    clr.l  recMotionX(a5)
    clr.l  recMotionY(a5)
    movea.w  #FixedRecordC9E0, a0
    moveq  #ObjectSelector_EmptyRecord, d0
    moveq  #ObjectSelector_EmptyRecord, d1
    jmp  RetireNonmatchingRecordsInAllPools.l
AngleFollowFormationScene_RunDefeatFall_UpdateBodies:
    bsr.w  AngleFollowFormationScene_TickFlinchTimer
    bsr.w  AngleFollowFormationScene_SpawnFallingBodyEvery16Frames
    jsr  SevenForce_TickSoldierTweenAndSpreadAngles.l
    move.w  SceneFrameCounter.w, d0
    andi.w  #0x3, d0
    bne.opt  AngleFollowFormationScene_RunDefeatFall_ReturnAfterBob
    btst  #SceneFrame_4FrameToggleBit, SceneFrameCounter_LowByte.w
    bne.opt  AngleFollowFormationScene_RunDefeatFall_ApplyUpwardBob
    subq.w  #0x2, recScreenY(a5)
    rts
AngleFollowFormationScene_RunDefeatFall_ApplyUpwardBob:
    addq.w  #0x2, recScreenY(a5)
AngleFollowFormationScene_RunDefeatFall_ReturnAfterBob:
    rts
AngleFollowFormationScene_RetireScene:
/* Terminal scene teardown: after the countdown, clear the event latch, mark
 * the root record for retirement, and release the $8000..$9FFF scene overlay
 * workspace before returning. Neither the expanded foreground map nor VRAM
 * is cleared here; the root remains until scheduler retirement. */
    jsr  RequestSoundCAEveryEighthFrame.l
    subq.w  #0x1, AngleFollowFormationScene_PhaseTimer.w
    bpl.opt  AngleFollowFormationScene_RetireScene_WaitForTeardown
    bclr  #SceneEvent_RequestBit, SceneEventFlags.w
    move.w  #RecControl_Retire, recRenderState(a5)
    jmp  SceneWorkspace8000_ClearWithD7.l
AngleFollowFormationScene_RetireScene_WaitForTeardown:
    rts
AngleFollowFormationScene_RunFlinchRecoveryTimer:
    subq.w  #0x8, AngleFollowFormationScene_FormationAngle(a5)
    andi.w  #TrigWave_OffsetMask, AngleFollowFormationScene_FormationAngle(a5)
    subq.w  #0x1, AngleFollowFormationScene_FlinchTimer(a5)
    bpl.opt  AngleFollowFormationScene_WaitForFlinchClear_Return
    cmpi.w  #0xfff0, AngleFollowFormationScene_FlinchTimer(a5)
    bpl.opt  AngleFollowFormationScene_WaitForFlinchClear_Return
    addq.w  #0x4, AngleFollowFormationScene_LifecyclePhase(a5)
    movea.w  #FixedRecordC9E0, a0
    moveq  #ObjectSelector_EmptyRecord, d0
    moveq  #ObjectSelector_EmptyRecord, d1
    jsr  RetireNonmatchingRecordsInAllPools.l
    jmp  AngleTween_Clear.l
AngleFollowFormationScene_WaitForFlinchClear_Return:
    rts
/* Phase $10 consumes the attack chooser's $8040 view; no constructor may run
 * between publication and this load. Reading does not clear the pending word. */
AngleFollowFormationScene_ApplyPendingAttackPhase:
    move.w  AngleFollowFormationScene_PendingAttackPhase.w, AngleFollowFormationScene_LifecyclePhase(a5)
AngleFollowFormationScene_ReturnAfterPhaseTick:
    rts
AngleFollowFormationScene_RunAttackDriftLoop:
    bsr.w  AngleFollowFormationScene_TickFlinchTimer
    tst.w  AfScene_SubPhaseTimer(a5)
    bpl.opt  AngleFollowFormationScene_UpdateAttackFacing
    bsr.w  AngleFollowFormationScene_UpdateAttackSideEvery16Frames
AngleFollowFormationScene_UpdateAttackFacing:
    subq.w  #0x1, AngleFollowFormationScene_PhaseTimer.w
    bpl.opt  AngleFollowFormationScene_CheckMeleeWindow
    btst  #0x0, RandomState_Byte1.w
    bne.opt  AngleFollowFormationScene_SelectNextAttack
    addq.w  #0x4, AngleFollowFormationScene_LifecyclePhase(a5)
    movea.l  #AngleFollowFormation_AttackDriftAngleTargets, a0
    moveq  #40, d3
/*
 * Start a nine-slot angle tween toward the A0 row over D3 frames, then continue as the
 * attack drift step (SevenForce_TickSoldierTweenAndSpreadAngles and bounded vertical drift).
 * This is a SCENE ADAPTER, not AngleTween_Begin's generic nine-slot variant:
 * it immediately ticks/spreads the slots and changes scene vertical motion.
 * Setup610 deliberately calls this adapter; its caller must supply the fixed
 * C980 record and joint layout, not just nine writable slot words.
 * @input A0.l nine target angle words
 * @input A5.l scene record
 * @input D3.w positive tween duration
 * @trash A0 A1 D0 D1 D2 D4 D5 D6 D7
 * @effect AngleTweenSlots and the scene's tween counter; the formation records' spread angles; scene recMotionY
 * @evidence Observed
 */
AngleFollowFormationScene_BeginTweenNineSlots:
    moveq  #8, d7
    jsr  AngleTween_Begin.l
AngleFollowFormationScene_DriftAndSpreadAttack:
    jsr  SevenForce_TickSoldierTweenAndSpreadAngles.l
    bra.w  AngleFollowFormationScene_DriftWithBoundedVerticalVelocity
AngleFollowFormationScene_CheckMeleeWindow:
    tst.w  AngleFollowFormationScene_FlinchTimer(a5)
    bmi.opt  AngleFollowFormationScene_DriftAndSpreadAttack
    btst  #AfForm_TailsBit, AngleFollowFormationScene_FormationFlags(a5)
    bne.opt  AngleFollowFormationScene_DriftAfterMeleeCheck
    bsr.w  AngleFollowFormationScene_MeleeIfPlayerAtLeft
AngleFollowFormationScene_DriftAfterMeleeCheck:
    jsr  SevenForce_TickSoldierTweenAndSpreadAngles.l
    bra.w  AngleFollowFormationScene_DriftWithBoundedVerticalVelocity
AngleFollowFormationScene_SelectNextAttack:
    clr.l  recMotionY(a5)
    bra.w  AngleFollowFormationScene_SelectUnrepeatedAttack
AngleFollowFormationScene_RunMeleeTransition:
    tst.w  AfScene_SubPhaseTimer(a5)
    bpl.opt  AngleFollowFormationScene_DriftAndSpreadAttack
    addq.w  #0x4, AngleFollowFormationScene_LifecyclePhase(a5)
    move.w  #0x4, AngleFollowFormationScene_PhaseTimer.w
    movea.l  #AngleFollowFormation_MeleeTransitionAngleTargets, a0
    moveq  #12, d3
    bsr.opt  AngleFollowFormationScene_BeginTweenNineSlots
    bsr.w  AngleFollowFormationScene_MeleeIfPlayerAtLeft
    bra.w  AngleFollowFormationScene_MeleeIfPlayerAtRight
/* Phase $24's timer-equality birth: one DE80..DFA0 attempt, no retry.
 * Writes startup appearance/timer and integer XY; left seeds angle $100,
 * right retains +$48. Phase, fractions, full motion and contact survive.
 * Failure continues the parent's drift/spread path, not a child initializer.
 */
AngleFollowFormationScene_SpawnSideFragment:
    subq.w  #0x1, AngleFollowFormationScene_PhaseTimer.w
    bne.opt  AngleFollowFormationScene_ReenterAttackCycle
    jsr  OrbitingBank_AllocateFromFixedPool.l
    bne.opt  AngleFollowFormationScene_DriftAndSpreadAttack
    move.w  #ObjectSelector_AngleBurstFragment, recType(a0)
    move.w  #RecControl_RenderEnabled, recRenderState(a0)
    move.w  #0x4B9|VDP_TilePriority|VDP_TilePalette2, recTileAttributes(a0)
    move.w  #0xa00, recMappingFrame(a0)
    move.w  #0xf4f4, recSingleSpriteXOffset(a0)
    move.w  #0x2, AngleBurstFragment_StartupTimer(a0)
    move.w  recScreenY(a5), recScreenY(a0)
    move.w  recScreenX(a5), d0
    tst.w  AngleFollowFormationScene_AttackSideFlag(a5)
    beq.opt  AngleFollowFormationScene_SpawnSideFragment_OnRight
    subi.w  #0x20, d0
    move.w  d0, recScreenX(a0)
    move.w  #0x100, AngleBurstFragment_StartupAngle(a0)
    rts
AngleFollowFormationScene_SpawnSideFragment_OnRight:
    addi.w  #0x20, d0
    move.w  d0, recScreenX(a0)
    rts
AngleFollowFormationScene_ReenterAttackCycle:
    tst.w  AfScene_SubPhaseTimer(a5)
    bpl.w  AngleFollowFormationScene_DriftAndSpreadAttack
    subq.w  #0x8, AngleFollowFormationScene_LifecyclePhase(a5)
    move.w  #0x40, AngleFollowFormationScene_PhaseTimer.w
    movea.l  #SharedAngleFollow_OpeningAngleTargets, a0
    moveq  #32, d3
    bsr.w  AngleFollowFormationScene_BeginTweenNineSlots
    move.b  #0x1, d7
    bra.w  AngleFollowFormationScene_MeleeIfPlayerAtRight
AngleFollowFormationScene_RunChildBurstAndAdvanceTween:
    bsr.w  AngleFollowFormationScene_SpawnTransientChild
    bsr.w  AngleFollowFormationScene_TickFlinchTimer
    subi.w  #0xc, AngleFollowFormationScene_FormationAngle(a5)
    andi.w  #TrigWave_OffsetMask, AngleFollowFormationScene_FormationAngle(a5)
    jsr  SevenForce_AdvanceThreeSlotTweenAndSpreadAngles.l
    subq.w  #0x1, AngleFollowFormationScene_PhaseTimer.w
    bpl.w  AngleFollowFormationScene_ReturnAfterPhaseTick
    bra.w  AngleFollowFormationScene_SelectUnrepeatedAttack
AngleFollowFormationScene_RunVerticalDriftTween:
    addi.l  #0x1000, recMotionY(a5)
    bsr.w  AngleFollowFormationScene_TickFlinchTimer
    jsr  SevenForce_OscillatePairedJointAngles.l
    jsr  SevenForce_ScheduleTigerJointTweens.l
    jsr  SevenForce_SpreadTigerJointAngles.l
    subq.w  #0x1, AngleFollowFormationScene_PhaseTimer.w
    bpl.w  AngleFollowFormationScene_ReturnAfterPhaseTick
    clr.l  recMotionX(a5)
    clr.l  recMotionY(a5)
    bra.w  AngleFollowFormationScene_SelectUnrepeatedAttack
AngleFollowFormationScene_RunFanSpreadAttack:
    subi.w  #0x10, AngleFollowFormationScene_FormationAngle(a5)
    andi.w  #TrigWave_OffsetMask, AngleFollowFormationScene_FormationAngle(a5)
    bsr.w  AngleFollowFormationScene_TickFlinchTimer
    jsr  SevenForce_SetPrimaryJointAngleFan.l
    jsr  SevenForce_SetSecondaryJointAngleFan.l
    subq.w  #0x1, AngleFollowFormationScene_PhaseTimer.w
    beq.opt  AngleFollowFormationScene_RunFanSpreadAttack_SelectNext
    bpl.w  AngleFollowFormationScene_SpawnProjectileFan
AngleFollowFormationScene_RunFanSpreadAttack_SelectNext:
    bra.w  AngleFollowFormationScene_SelectUnrepeatedAttack
AngleFollowFormationScene_RunDescendingAngleAttack:
    bsr.w  AngleFollowFormationScene_TickFlinchTimer
    subi.w  #0x18, AngleFollowFormationScene_FormationAngle(a5)
    andi.w  #TrigWave_OffsetMask, AngleFollowFormationScene_FormationAngle(a5)
    subq.w  #0x1, AngleFollowFormationScene_PhaseTimer.w
    bpl.opt  AngleFollowFormationScene_RunDescendingAngleAttack_Wait
    addq.w  #0x4, AngleFollowFormationScene_LifecyclePhase(a5)
AngleFollowFormationScene_RunDescendingAngleAttack_Wait:
    rts
AngleFollowFormationScene_RunCameraRadialAttack:
    subq.w  #0x1, AngleFollowFormationScene_AttackCadenceTimer.w
    bmi.opt  AngleFollowFormationScene_RunCameraRadialAttack_SelectNext
    bsr.w  AngleFollowFormationScene_TickFlinchTimer
    tst.w  AngleFollowFormationScene_FlinchTimer(a5)
    bmi.opt  AngleFollowFormationScene_RunCameraRadialAttack_AimAtPlayer
    move.w  AngleFollowFormationScene_AttackCadenceTimer.w, d0
    andi.w  #0x1f, d0
    bne.opt  AngleFollowFormationScene_RunCameraRadialAttack_AimAtPlayer
    bsr.w  AngleFollowFormationScene_SpawnCameraRadialProjectile
    addi.w  #0x40, AngleFollowFormationScene_FormationAngle(a5)
    andi.w  #TrigWave_OffsetMask, AngleFollowFormationScene_FormationAngle(a5)
    rts
AngleFollowFormationScene_RunCameraRadialAttack_AimAtPlayer:
    bsr.w  AngleFollowFormationScene_ComputeAngleToPlayer
    moveq  #6, d0
    addi.w  #0x100, d2
AngleFollowFormationScene_StepAngleTowardTarget:
    andi.w  #0x1fe, d2
    sub.w  AngleFollowFormationScene_FormationAngle(a5), d2
    bmi.opt  AngleFollowFormationScene_StepAngle_HandleNegativeDelta
    cmpi.w  #0x100, d2
    bpl.opt  AngleFollowFormationScene_StepAngle_TurnNegative
    cmpi.w  #0x4, d2
    bmi.opt  AngleFollowFormationScene_StepAngle_Aligned
AngleFollowFormationScene_StepAngle_TurnPositive:
    add.w  d0, AngleFollowFormationScene_FormationAngle(a5)
    andi.w  #TrigWave_OffsetMask, AngleFollowFormationScene_FormationAngle(a5)
    rts
AngleFollowFormationScene_StepAngle_HandleNegativeDelta:
    cmpi.w  #0xff00, d2
    bmi.opt  AngleFollowFormationScene_StepAngle_TurnPositive
    cmpi.w  #0xfffc, d2
    bpl.opt  AngleFollowFormationScene_StepAngle_Aligned
AngleFollowFormationScene_StepAngle_TurnNegative:
    sub.w  d0, AngleFollowFormationScene_FormationAngle(a5)
    andi.w  #TrigWave_OffsetMask, AngleFollowFormationScene_FormationAngle(a5)
AngleFollowFormationScene_StepAngle_Aligned:
    rts
AngleFollowFormationScene_RunCameraRadialAttack_SelectNext:
    bra.w  AngleFollowFormationScene_SelectUnrepeatedAttack
AngleFollowFormationScene_RunCounterRotateAttack:
    bsr.w  AngleFollowFormationScene_TickFlinchTimer
    subq.w  #0x1, AngleFollowFormationScene_PhaseTimer.w
    bmi.opt  AngleFollowFormationScene_RunCounterRotateAttack_SelectNext
    tst.w  AngleFollowFormationScene_FlinchTimer(a5)
    bmi.opt  AngleFollowFormationScene_RunCounterRotateAttack_AimAndMove
    bsr.w  AngleFollowFormationScene_SpawnBehindFormationProjectile
AngleFollowFormationScene_RunCounterRotateAttack_AimAndMove:
    bsr.w  AngleFollowFormationScene_ComputeAngleToPlayer
    moveq  #2, d0
    addi.w  #0x80, d2
    bsr.opt  AngleFollowFormationScene_StepAngleTowardTarget
    movea.l  #SineTable, a1
    movea.l  #CosineTable, a2
    move.w  AngleFollowFormationScene_FormationAngle(a5), d0
    addi.w  #0x180, d0
    andi.w  #TrigWave_OffsetMask, d0
    move.w  (a1, d0.w), d1
    move.w  (a2, d0.w), d2
    ext.l  d1
    ext.l  d2
    asl.l  #0x2, d1
    asl.l  #0x3, d2
    move.l  d1, recMotionY(a5)
    move.l  d2, recMotionX(a5)
    bsr.w  AngleFollowFormationScene_CounterRotateRows
    tst.w  AngleFollowFormationScene_FlinchTimer(a5)
    bmi.w  AngleFollowFormationScene_ReturnAfterPhaseTick
    move.w  AngleFollowFormationScene_FormationFlags(a5), d0
    andi.w  #AfForm_PrevBlasterUrchin, d0
    beq.w  AngleFollowFormationScene_ReturnAfterPhaseTick
    bra.w  AngleFollowFormationScene_MeleeIfPlayerAtLeft
AngleFollowFormationScene_RunCounterRotateAttack_SelectNext:
    bra.w  AngleFollowFormationScene_SelectUnrepeatedAttack
AngleFollowFormationScene_RunGapTriggeredReverseAttack:
    bsr.w  AngleFollowFormationScene_TickFlinchTimer
    subq.w  #0x1, AngleFollowFormationScene_PhaseTimer.w
    bmi.w  AngleFollowFormationScene_RunGapTriggeredReverseAttack_SelectNext
    tst.w  AngleFollowFormationScene_FlinchTimer(a5)
    bmi.opt  AngleFollowFormationScene_RunGapTriggeredReverseAttack_AimAndMove
    move.w  AngleFollowFormationScene_FormationFlags(a5), d0
    andi.w  #AfForm_PrevSolTigerTails, d0
    bne.opt  AngleFollowFormationScene_RunGapTriggeredReverseAttack_SpawnReversedBody
    jsr  PickTargetPlayerByFrameBit.l
    clr.w  d1
    move.w  recScreenX(a0), d0
    sub.w  recScreenX(a5), d0
    bpl.opt  AngleFollowFormationScene_RunGapTriggeredReverseAttack_CheckHorizontalGap
    cmpi.w  #0xffbc, d0
    bpl.opt  AngleFollowFormationScene_RunGapTriggeredReverseAttack_HorizontalGapMatched
    bra.opt  AngleFollowFormationScene_RunGapTriggeredReverseAttack_CheckVerticalGap
AngleFollowFormationScene_RunGapTriggeredReverseAttack_CheckHorizontalGap:
    cmpi.w  #0x44, d0
    bmi.opt  AngleFollowFormationScene_RunGapTriggeredReverseAttack_HorizontalGapMatched
AngleFollowFormationScene_RunGapTriggeredReverseAttack_CheckVerticalGap:
    move.w  recScreenY(a0), d0
    sub.w  recScreenY(a5), d0
    bpl.opt  AngleFollowFormationScene_RunGapTriggeredReverseAttack_CheckPositiveVerticalGap
    cmpi.w  #0xffc8, d0
    bpl.opt  AngleFollowFormationScene_RunGapTriggeredReverseAttack_ArmSpawnCooldown
    bra.opt  AngleFollowFormationScene_RunGapTriggeredReverseAttack_SpawnReversedBody
AngleFollowFormationScene_RunGapTriggeredReverseAttack_CheckPositiveVerticalGap:
    cmpi.w  #0x38, d0
    bmi.opt  AngleFollowFormationScene_RunGapTriggeredReverseAttack_ArmSpawnCooldown
    bra.opt  AngleFollowFormationScene_RunGapTriggeredReverseAttack_SpawnReversedBody
AngleFollowFormationScene_RunGapTriggeredReverseAttack_HorizontalGapMatched:
    addq.w  #0x1, d1
    bra.opt  AngleFollowFormationScene_RunGapTriggeredReverseAttack_CheckVerticalGap
AngleFollowFormationScene_RunGapTriggeredReverseAttack_ArmSpawnCooldown:
    tst.w  d1
    beq.opt  AngleFollowFormationScene_RunGapTriggeredReverseAttack_SpawnReversedBody
    move.w  #0x40, AngleFollowFormationScene_AttackCadenceTimer.w
AngleFollowFormationScene_RunGapTriggeredReverseAttack_SpawnReversedBody:
    bsr.w  AngleFollowFormationScene_SpawnReversedProjectile
AngleFollowFormationScene_RunGapTriggeredReverseAttack_AimAndMove:
    bsr.opt  AngleFollowFormationScene_ComputeAngleToPlayer
    addi.w  #0x80, d2
    tst.w  AngleFollowFormationScene_AttackCadenceTimer.w
    bmi.opt  AngleFollowFormationScene_RunGapTriggeredReverseAttack_ApplyMotion
    subq.w  #0x1, AngleFollowFormationScene_AttackCadenceTimer.w
    addi.w  #0x100, d2
AngleFollowFormationScene_RunGapTriggeredReverseAttack_ApplyMotion:
    moveq  #4, d0
    bsr.w  AngleFollowFormationScene_StepAngleTowardTarget
    movea.l  #SineTable, a1
    movea.l  #CosineTable, a2
    move.w  AngleFollowFormationScene_FormationAngle(a5), d0
    addi.w  #0x180, d0
    andi.w  #TrigWave_OffsetMask, d0
    move.w  (a1, d0.w), d1
    move.w  (a2, d0.w), d2
    ext.l  d1
    ext.l  d2
    asl.l  #0x3, d1
    asl.l  #0x3, d2
    move.l  d1, recMotionY(a5)
    move.l  d2, recMotionX(a5)
    jmp  SevenForce_ApplyCrabRadiusWave.l
AngleFollowFormationScene_RunGapTriggeredReverseAttack_SelectNext:
    bra.w  AngleFollowFormationScene_SelectUnrepeatedAttack
AngleFollowFormationScene_ShiftRenderedRecordPriorities:
    moveq  #28, d7
    movea.w  #FixedRecordC980, a0
AngleFollowFormationScene_ShiftRenderedRecordPriorities_NextRecord:
    move.b  recRenderPriorityBucket(a0), d1
    add.b  d0, d1
    move.b  d1, recRenderPriorityBucket(a0)
    bclr  #VDP_TilePriorityHighByteBit, recTileAttributes(a0)
    or.w  d2, recTileAttributes(a0)
    lea.l  ObjectRecordSize(a0), a0
    dbra  d7, AngleFollowFormationScene_ShiftRenderedRecordPriorities_NextRecord
    rts
AngleFollowFormationScene_ComputeAngleToPlayer:
    jsr  PickTargetPlayerByFrameBit.l
    move.w  recScreenX(a0), d0
    move.w  recScreenY(a0), d1
    sub.w  recScreenX(a5), d0
    sub.w  recScreenY(a5), d1
    jsr  Angle_FromDeltaXY.l
    asr.w  #0x7, d2
    andi.w  #0x1fe, d2
    rts
AngleFollowFormationScene_MeleeIfPlayerAtLeft:
    jsr  PickTargetPlayerByFrameBit.l
    move.w  recScreenX(a0), d0
    sub.w  recScreenX(a5), d0
    bpl.opt  AngleFollowFormationScene_MeleeIfPlayerAtLeft_NoAttack
    move.w  recScreenY(a0), d0
    sub.w  recScreenY(a5), d0
    bpl.opt  AngleFollowFormationScene_MeleeIfPlayerAtLeft_CheckPositiveVerticalGap
    cmpi.w  #0xffe8, d0
    bpl.opt  AngleFollowFormationScene_MeleeIfPlayerAtLeft_TriggerAttack
    rts
AngleFollowFormationScene_MeleeIfPlayerAtLeft_CheckPositiveVerticalGap:
    cmpi.w  #0x18, d0
    bpl.opt  AngleFollowFormationScene_MeleeIfPlayerAtLeft_NoAttack
AngleFollowFormationScene_MeleeIfPlayerAtLeft_TriggerAttack:
    move.w  #AfScene_Phase_FlinchWait, AngleFollowFormationScene_LifecyclePhase(a5)
    move.w  #AfScene_Phase_PickSecond, AngleFollowFormationScene_PendingAttackPhase.w
    move.b  AngleFollowFormationScene_AttackMask(a5), AngleFollowFormationScene_FormationFlags(a5)
AngleFollowFormationScene_MeleeIfPlayerAtLeft_NoAttack:
    rts
AngleFollowFormationScene_MeleeIfPlayerAtRight:
    jsr  PickTargetPlayerByFrameBit.l
    move.w  recScreenX(a0), d0
    sub.w  recScreenX(a5), d0
    bmi.opt  AngleFollowFormationScene_MeleeIfPlayerAtRight_NoAttack
    cmpi.w  #0x80, d0
    bpl.opt  AngleFollowFormationScene_MeleeIfPlayerAtRight_NoAttack
    move.w  recScreenY(a0), d0
    sub.w  recScreenY(a5), d0
    bpl.opt  AngleFollowFormationScene_MeleeIfPlayerAtRight_CheckPositiveVerticalGap
    cmpi.w  #0xffd0, d0
    bpl.opt  AngleFollowFormationScene_MeleeIfPlayerAtRight_TriggerAttack
    rts
AngleFollowFormationScene_MeleeIfPlayerAtRight_CheckPositiveVerticalGap:
    cmpi.w  #0x30, d0
    bpl.opt  AngleFollowFormationScene_MeleeIfPlayerAtRight_NoAttack
AngleFollowFormationScene_MeleeIfPlayerAtRight_TriggerAttack:
    move.w  #AfScene_Phase_FlinchWait, AngleFollowFormationScene_LifecyclePhase(a5)
    move.w  #AfScene_Phase_PickEarly, AngleFollowFormationScene_PendingAttackPhase.w
    move.b  AngleFollowFormationScene_AttackMask(a5), AngleFollowFormationScene_FormationFlags(a5)
AngleFollowFormationScene_MeleeIfPlayerAtRight_NoAttack:
    rts
AngleFollowFormationScene_SelectUnrepeatedAttack:
    move.w  RandomState.w, d0
    andi.w  #0xe, d0
AngleFollowFormationScene_SelectAttack_ValidateCandidateIndex:
    cmpi.w  #0xe, d0
    bmi.opt  AngleFollowFormationScene_SelectAttack_CheckCandidateMask
    subi.w  #0xe, d0
    bra.opt  AngleFollowFormationScene_SelectAttack_ValidateCandidateIndex
AngleFollowFormationScene_SelectAttack_CheckCandidateMask:
    move.w  d0, d1
    asr.w  #0x1, d1
    btst  d1, AngleFollowFormationScene_AttackMask(a5)
    beq.opt  AngleFollowFormationScene_SelectAttack_CommitIndex
    addq.w  #0x2, d0
    bra.opt  AngleFollowFormationScene_SelectAttack_ValidateCandidateIndex
AngleFollowFormationScene_SelectAttack_CommitIndex:
    move.b  AngleFollowFormationScene_AttackMask(a5), AngleFollowFormationScene_FormationFlags(a5)
    clr.b  AngleFollowFormationScene_AttackMask(a5)
    bset  d1, AngleFollowFormationScene_AttackMask(a5)
    move.w  #AfScene_Phase_FlinchWait, AngleFollowFormationScene_LifecyclePhase(a5)
    movea.l  #AngleFollowFormationScene_AttackPhaseByRandomIndex, a0
    move.w  (a0, d0.w), AngleFollowFormationScene_PendingAttackPhase.w
    rts

/*
 * Indexed by the non-repeating index AngleFollowFormationScene_SelectUnrepeatedAttack returns.
 */
AngleFollowFormationScene_AttackPhaseByRandomIndex:
    .2byte  AfScene_Phase_ReinstallOpen,AfScene_Phase_PickSecond,AfScene_Phase_PickEarly,AfScene_Phase_InitMid,AfScene_Phase_InitExtended,AfScene_Phase_InitWide,AfScene_Phase_PickMain

AngleFollowFormationScene_ApplyFormationHitbox:
    move.w  #ObjectSelector_AngleFollowFormationScene, recType(a5)
    move.w  #RecControl_RenderMoving|1<<RecRenderPosition_SuppressShakeBit, recRenderState(a5)
    move.l  (a0)+, recSecondaryBoundsLocalTop(a5)
    move.l  (a0)+, recPrimaryBoundsLocalTop(a5)
    move.w  (a0)+, recDamage(a5)
    move.b  #(1<<CollisionList2Bit|1<<CollisionList3Bit), recCollisionMembership(a5)
    move.b  #CollisionPolicy_AttackTagMask, recCollisionPolicy(a5)
    rts

AngleFollowFormationScene_Hitbox_OpeningFormation:
    .4byte  0xF010F010 /* -> $2C, forward extents */
    .4byte  0xF010F808 /* -> $28, standing extents */
    .2byte  0x0006 /* -> $26, damage */
AngleFollowFormationScene_Hitbox_EarlyFormation:
    .4byte  0xF40CF40C /* -> $2C, forward extents */
    .4byte  0xF010F010 /* -> $28, standing extents */
    .2byte  0x0015 /* -> $26, damage */
AngleFollowFormationScene_Hitbox_SecondFormation:
    .4byte  0xFE10E808 /* -> $2C, forward extents */
    .4byte  0xFC12F012 /* -> $28, standing extents */
    .2byte  0x000A /* -> $26, damage */
AngleFollowFormationScene_Hitbox_MidFormation:
    .4byte  0xF010F010 /* -> $2C, forward extents */
    .4byte  0xF010F010 /* -> $28, standing extents */
    .2byte  0x000C /* -> $26, damage */
AngleFollowFormationScene_Hitbox_MainFormation:
    .4byte  0xF40CF40C /* -> $2C, forward extents */
    .4byte  0xF010F010 /* -> $28, standing extents */
    .2byte  0x0004 /* -> $26, damage */
AngleFollowFormationScene_Hitbox_ExtendedFormation:
    .4byte  0xF808F808 /* -> $2C, forward extents */
    .4byte  0xF010F010 /* -> $28, standing extents */
    .2byte  0x000E /* -> $26, damage */
AngleFollowFormationScene_Hitbox_WideFormation:
    .4byte  0xF808F808 /* -> $2C, forward extents */
    .4byte  0xF010F010 /* -> $28, standing extents */
    .2byte  0x0006 /* -> $26, damage */

AngleFollowFormationScene_ApplyTransientChildHitbox:
    movea.l  #AngleFollowFormationScene_Hitbox_TransientChild, a0
    movea.w  #ObjectPoolCE00Start+0x120, a1
AngleFollowFormationScene_CopyHitboxToRecord:
    move.l  (a0)+, recSecondaryBoundsLocalTop(a1)
    move.l  (a0)+, recPrimaryBoundsLocalTop(a1)
    move.w  (a0)+, recDamage(a1)
    move.b  #(1<<CollisionList2Bit|1<<CollisionList3Bit), recCollisionMembership(a1)
    move.b  #CollisionPolicy_AttackTagMask, recCollisionPolicy(a1)
    rts

AngleFollowFormationScene_Hitbox_TransientChild:
    .4byte  0xF010F010 /* -> $2C, forward extents */
    .4byte  0xF010F808 /* -> $28, standing extents */
    .2byte  0x0008 /* -> $26, damage */
AngleFollowFormationScene_Hitbox_WideFormationAuxiliary:
    .4byte  0xF808F808 /* -> $2C, forward extents */
    .4byte  0xF808F808 /* -> $28, standing extents */
    .2byte  0x0006 /* -> $26, damage */

AngleFollowFormationScene_SpawnTransientChild:
    btst  #SceneFrame_ParityBit, SceneFrameCounter_LowByte.w
    bne.opt  AngleFollowFormationScene_SpawnTransientChild_Return
    movea.w  #ObjectPoolCE00Start+0x120, a1
    bsr.opt  AngleFollowFormationScene_AllocateTransientChildRecord
    bne.opt  AngleFollowFormationScene_SpawnTransientChild_Return
    move.w  #ObjectSelector_TimedFlashRecord, recType(a0)
    move.w  #AfChild_FlashEvery2, AfChild_FlashMask(a0)
    move.w  #0x20, AfChild_Lifetime(a0)
    move.w  #0x318|VDP_TilePriority|VDP_TilePalette3|VDP_TileHFlip, recTileAttributes(a0)
    move.w  #0x500, recMappingFrame(a0)
    move.w  #SingleSprite_Center16x16, recSingleSpriteXOffset(a0)
    move.w  recScreenX(a1), recScreenX(a0)
    move.w  recScreenY(a1), recScreenY(a0)
AngleFollowFormationScene_SpawnTransientChild_Return:
    rts
AngleFollowFormationScene_TickFlinchTimer:
    tst.w  AngleFollowFormationScene_FlinchTimer(a5)
    bpl.opt  AngleFollowFormationScene_TickFlinchTimer_Done
    addq.w  #0x1, AngleFollowFormationScene_FlinchTimer(a5)
AngleFollowFormationScene_TickFlinchTimer_Done:
    rts
AngleFollowFormationScene_AllocateTransientChildRecord:
    movea.w  #ObjectPoolD400Start+0x420, a0
    jmp  FindFreeRecord_CheckCurrentAndNext16.l
AngleFollowFormationScene_UpdateAttackSideEvery16Frames:
    move.w  SceneFrameCounter.w, d0
    andi.w  #0xf, d0
    bne.opt  AngleFollowFormationScene_UpdateAttackSide_Return
AngleFollowFormationScene_SpawnProjectileRing:
    jsr  PickTargetPlayerByFrameBit.l
    move.w  recScreenX(a0), d0
    sub.w  recScreenX(a5), d0
    bpl.opt  AngleFollowFormationScene_SpawnProjectileRing_PlayerOnRight
    move.w  #AfSide_Left, AngleFollowFormationScene_AttackSideFlag(a5)
    rts
AngleFollowFormationScene_SpawnProjectileRing_PlayerOnRight:
    clr.w  AngleFollowFormationScene_AttackSideFlag(a5)
AngleFollowFormationScene_UpdateAttackSide_Return:
    rts
AngleFollowFormationScene_SpawnProjectileFan:
    move.w  AngleFollowFormationScene_PhaseTimer.w, d0
    andi.w  #0x1f, d0
    bne.opt  AngleFollowFormationScene_SpawnProjectileFan_Return
    move.w  recScreenX(a5), d1
    move.w  recScreenY(a5), d2
    move.w  RandomState.w, d6
    andi.w  #0x7c, d6
    move.w  #ObjectSelector_BouncingOrbAttackBaseVelocity, d4
    tst.w  DifficultySetting.w
    bne.opt  AngleFollowFormationScene_SpawnProjectileFan_HardDifficulty
    moveq  #3, d7
    moveq  #32, d5
    bra.opt  AngleFollowFormationScene_SpawnProjectileFan_NextProjectile
AngleFollowFormationScene_SpawnProjectileFan_HardDifficulty:
    moveq  #7, d7
    moveq  #16, d5
    cmpi.w  #Difficulty_Hard, DifficultySetting.w
    bmi.opt  AngleFollowFormationScene_SpawnProjectileFan_NextProjectile
    move.w  #ObjectSelector_BouncingOrbAttackBounded, d4
AngleFollowFormationScene_SpawnProjectileFan_NextProjectile:
    bsr.opt  AngleFollowFormationScene_AllocateTransientChildRecord
    bne.opt  AngleFollowFormationScene_SpawnProjectileFan_Return
    move.w  d4, recType(a0)
    move.w  d1, recScreenX(a0)
    move.w  d2, recScreenY(a0)
    move.w  d6, SceneProjectileRecord_AppearanceOrLifetime(a0)
    add.w  d5, d6
    andi.w  #0x7c, d6
    dbra  d7, AngleFollowFormationScene_SpawnProjectileFan_NextProjectile
    move.b  #0xc7, d0
    jmp  SoundCommandQueue_Enqueue.l
AngleFollowFormationScene_SpawnProjectileFan_Return:
    rts
AngleFollowFormationScene_SpawnBehindFormationProjectile:
    moveq  #31, d1
    cmpi.w  #Difficulty_Hard, DifficultySetting.w
    bmi.opt  AngleFollowFormationScene_SpawnBehindFormationProjectile_SelectCadence
    moveq  #15, d1
AngleFollowFormationScene_SpawnBehindFormationProjectile_SelectCadence:
    move.w  SceneFrameCounter.w, d0
    and.w  d1, d0
    bne.opt  AngleFollowFormationScene_SpawnBehindFormationProjectile_Return
    bsr.w  AngleFollowFormationScene_AllocateTransientChildRecord
    bne.opt  AngleFollowFormationScene_SpawnBehindFormationProjectile_Return
    move.w  #ObjectSelector_BouncingOrbAttackBounded, recType(a0)
    move.w  #0x1, SceneProjectileRecord_LifecyclePhase(a0)
    move.w  #0xffff, SceneProjectileRecord_TimerOrVelocityY(a0)
    move.w  AngleFollowFormationScene_FormationAngle(a5), d0
    addi.w  #0x180, d0
    andi.w  #TrigWave_OffsetMask, d0
    movea.l  #SineTable, a1
    movea.l  #CosineTable, a2
    move.w  (a1, d0.w), d1
    move.w  (a2, d0.w), d2
    muls.w  #0x30, d1
    muls.w  #0x30, d2
    asl.l  #0x2, d1
    asl.l  #0x2, d2
    swap  d1
    swap  d2
    add.w  recScreenY(a5), d1
    add.w  recScreenX(a5), d2
    move.w  d1, recScreenY(a0)
    move.w  d2, recScreenX(a0)
    asr.w  #0x2, d0
    andi.w  #0x7c, d0
    move.w  d0, SceneProjectileRecord_AppearanceOrLifetime(a0)
    move.b  #0xb6, d0
    jmp  SoundCommandQueue_Enqueue.l
AngleFollowFormationScene_SpawnBehindFormationProjectile_Return:
    rts
/* One D820..DE20 attempt every 32 frames on Easy or a negative cadence
 * timer, otherwise every 16. Birth negates both full parent motions, sets
 * appearance/contact/damage and lifetime 64; phase/fractions/+$48 survive.
 * Failure produces no child, sound or retry.
 */
AngleFollowFormationScene_SpawnReversedProjectile:
    move.w  SceneFrameCounter.w, d0
    tst.w  DifficultySetting.w
    beq.opt  AngleFollowFormationScene_SpawnReversedProjectile_UseWideCadence
    tst.w  AngleFollowFormationScene_AttackCadenceTimer.w
    bmi.opt  AngleFollowFormationScene_SpawnReversedProjectile_UseWideCadence
    andi.w  #0xf, d0
    bra.opt  AngleFollowFormationScene_SpawnReversedProjectile_ApplyCadence
AngleFollowFormationScene_SpawnReversedProjectile_UseWideCadence:
    andi.w  #0x1f, d0
AngleFollowFormationScene_SpawnReversedProjectile_ApplyCadence:
    bne.opt  AngleFollowFormationScene_SpawnReversedProjectile_Return
    bsr.w  AngleFollowFormationScene_AllocateTransientChildRecord
    bne.opt  AngleFollowFormationScene_SpawnReversedProjectile_Return
    move.w  #ObjectSelector_ReversedBurstProjectile, recType(a0)
    move.w  #RecControl_RenderMoving, recRenderState(a0)
    move.w  #0x318|VDP_TilePriority|VDP_TilePalette3|VDP_TileHFlip, recTileAttributes(a0)
    move.w  #0x500, recMappingFrame(a0)
    move.w  #SingleSprite_Center16x16, recSingleSpriteXOffset(a0)
    move.b  #(1<<CollisionList3Bit), recCollisionMembership(a0)
    move.l  #RecBounds(-6, 6, -6, 6), recSecondaryBoundsLocalTop(a0)
    move.w  #0x1e, recDamage(a0)
    move.w  #0x40, ReversedBurstProjectile_Lifetime(a0)
    move.l  recMotionY(a5), d1
    move.l  recMotionX(a5), d2
    neg.l  d1
    neg.l  d2
    move.l  d1, recMotionY(a0)
    move.l  d2, recMotionX(a0)
    move.w  recScreenY(a5), recScreenY(a0)
    move.w  recScreenX(a5), recScreenX(a0)
AngleFollowFormationScene_SpawnReversedProjectile_Return:
    rts
AngleFollowFormationScene_DriftWithBoundedVerticalVelocity:
    tst.w  AfScene_SubPhaseTimer(a5)
    bpl.opt  AngleFollowFormationScene_DriftWithBoundedVerticalVelocity_TimerActive
    btst  #AfTrans_DriftLowerBit, AngleFollowFormationScene_TransitionFlags.w
    bne.opt  AngleFollowFormationScene_DriftWithBoundedVerticalVelocity_AlternateBounds
    cmpi.w  #0xc0, recScreenY(a5)
    bmi.opt  AngleFollowFormationScene_DriftWithBoundedVerticalVelocity_FlipAtBounds
    cmpi.l  #-0x12000, recMotionY(a5)
    bmi.opt  AngleFollowFormationScene_DriftWithBoundedVerticalVelocity_ToggleDirection
    subi.l  #0x1000, recMotionY(a5)
    rts
AngleFollowFormationScene_DriftWithBoundedVerticalVelocity_AlternateBounds:
    cmpi.w  #0x140, recScreenY(a5)
    bpl.opt  AngleFollowFormationScene_DriftWithBoundedVerticalVelocity_FlipAtBounds
    cmpi.l  #0x12000, recMotionY(a5)
    bpl.opt  AngleFollowFormationScene_DriftWithBoundedVerticalVelocity_ToggleDirection
    addi.l  #0x1000, recMotionY(a5)
    rts
AngleFollowFormationScene_DriftWithBoundedVerticalVelocity_ToggleDirection:
    move.w  RandomState.w, d0
    andi.w  #0x3f, d0
    bne.opt  AngleFollowFormationScene_DriftWithBoundedVerticalVelocity_NoToggle
    btst  #0x7, RandomState.w
    bne.opt  AngleFollowFormationScene_DriftWithBoundedVerticalVelocity_ClearAlternateFlag
    bset  #AfTrans_DriftLowerBit, AngleFollowFormationScene_TransitionFlags.w
    rts
AngleFollowFormationScene_DriftWithBoundedVerticalVelocity_ClearAlternateFlag:
    bclr  #AfTrans_DriftLowerBit, AngleFollowFormationScene_TransitionFlags.w
    rts
AngleFollowFormationScene_DriftWithBoundedVerticalVelocity_FlipAtBounds:
    eori.b  #1<<AfTrans_DriftLowerBit, AngleFollowFormationScene_TransitionFlags.w
AngleFollowFormationScene_DriftWithBoundedVerticalVelocity_NoToggle:
    rts
AngleFollowFormationScene_DriftWithBoundedVerticalVelocity_TimerActive:
    btst  #0x7, recMotionY(a5)
    bne.opt  AngleFollowFormationScene_DriftWithBoundedVerticalVelocity_NegativeMotion
    cmpi.l  #0x2000, recMotionY(a5)
    bmi.opt  AngleFollowFormationScene_DriftWithBoundedVerticalVelocity_MotionSettled
    subi.l  #0x1400, recMotionY(a5)
    rts
AngleFollowFormationScene_DriftWithBoundedVerticalVelocity_NegativeMotion:
    cmpi.l  #-0x2000, recMotionY(a5)
    bpl.opt  AngleFollowFormationScene_DriftWithBoundedVerticalVelocity_MotionSettled
    addi.l  #0x1400, recMotionY(a5)
    rts
AngleFollowFormationScene_DriftWithBoundedVerticalVelocity_MotionSettled:
    clr.l  recMotionY(a5)
    rts
AngleFollowFormationScene_SpawnCameraRadialProjectile:
    jsr  AngleFollowFormationScene_AllocateTransientChildRecord(pc)
    bne.opt  AngleFollowFormationScene_SpawnCameraRadialProjectile_EnqueueSound
    move.w  #ObjectSelector_RadialChild, recType(a0)
    movea.l  #SineTable, a1
    movea.l  #CosineTable, a2
    move.w  AngleFollowFormationScene_FormationAngle(a5), d0
    addi.w  #0x100, d0
    andi.w  #TrigWave_OffsetMask, d0
    move.w  (a1, d0.w), d1
    move.w  (a2, d0.w), d2
    ext.l  d1
    ext.l  d2
    asl.l  #0x5, d1
    asl.l  #0x5, d2
    move.l  d1, recMotionY(a0)
    move.l  d2, recMotionX(a0)
    swap  d1
    swap  d2
    add.w  AngleFollowFormationScene_SpawnAnchorY.w, d1
    add.w  AngleFollowFormationScene_SpawnAnchorX.w, d2
    move.w  d1, recScreenY(a0)
    move.w  d2, recScreenX(a0)
AngleFollowFormationScene_SpawnCameraRadialProjectile_EnqueueSound:
    move.b  #0xca, d0
    jmp  SoundCommandQueue_Enqueue.l
AngleFollowFormationScene_CounterRotateRows:
    tst.w  AngleFollowFormationScene_RowRotationPhase.w
    bne.opt  AngleFollowFormationScene_CounterRotateRows_ReversePhase
    subq.w  #0x1, AngleFollowFormationScene_AttackCadenceTimer.w
    bpl.opt  AngleFollowFormationScene_CounterRotateRows_ForwardPhase
    move.w  #0x1f, AngleFollowFormationScene_AttackCadenceTimer.w
    addq.w  #0x1, AngleFollowFormationScene_RowRotationPhase.w
AngleFollowFormationScene_CounterRotateRows_ForwardPhase:
    movea.w  #FixedRecordC9E0+0x2A0, a0
    bsr.opt  AngleFollowFormationScene_SpinRows_Forward
    movea.w  #ObjectPoolCE00Start+0x60, a0
    bra.opt  AngleFollowFormationScene_SpinRows_Backward
AngleFollowFormationScene_CounterRotateRows_ReversePhase:
    subq.w  #0x1, AngleFollowFormationScene_AttackCadenceTimer.w
    bpl.opt  AngleFollowFormationScene_CounterRotateRows_ReverseSpin
    move.w  #0x1f, AngleFollowFormationScene_AttackCadenceTimer.w
    clr.w  AngleFollowFormationScene_RowRotationPhase.w
AngleFollowFormationScene_CounterRotateRows_ReverseSpin:
    movea.w  #ObjectPoolCE00Start+0x60, a0
    bsr.opt  AngleFollowFormationScene_SpinRows_Forward
    movea.w  #FixedRecordC9E0+0x2A0, a0
    bra.opt  AngleFollowFormationScene_SpinRows_Backward
AngleFollowFormationScene_SpinRows_Forward:
    moveq  #4, d1
    moveq  #8, d2
    bra.opt  AngleFollowFormationScene_SpinRowsByStep
AngleFollowFormationScene_SpinRows_Backward:
    move.w  #0xfffc, d1
    move.w  #0xfff8, d2
AngleFollowFormationScene_SpinRowsByStep:
    sub.w  d1, SceneProjectileRecord_AngleOrAnimationTimer(a0)
    andi.w  #0x1fe, SceneProjectileRecord_AngleOrAnimationTimer(a0)
    lea.l  ObjectRecordSize(a0), a0
    moveq  #3, d7
AngleFollowFormationScene_SpinRows_NextRecord:
    sub.w  d2, SceneProjectileRecord_AngleOrAnimationTimer(a0)
    andi.w  #0x1fe, SceneProjectileRecord_AngleOrAnimationTimer(a0)
    lea.l  ObjectRecordSize(a0), a0
    dbra  d7, AngleFollowFormationScene_SpinRows_NextRecord
    rts
AngleFollowFormationScene_QueueOpeningRowsFromVram:
    move.w  #GameVram_PlaneA+0x630, d1
    move.l  #0xffff5a40, d0
    jsr  VdpDmaQueue_Append4x4Block.l
    addq.w  #0x8, d1
    move.l  #0xffff5a60, d0
    jsr  VdpDmaQueue_Append4x4Block.l
    addq.w  #0x8, d1
    move.l  #0xffff5a80, d0
    jsr  VdpDmaQueue_Append4x4Block.l
    addq.w  #0x8, d1
    move.l  #0xffff5aa0, d0
    jsr  VdpDmaQueue_Append4x4Block.l
    addq.w  #0x8, d1
    move.l  #0xffff5ac0, d0
    jsr  VdpDmaQueue_Append4x4Block.l
    rts
AngleFollowFormationScene_QueueTransitionRowsFromVram:
    move.w  #GameVram_PlaneA+0x630, d1
    move.l  #0xffff5b40, d0
    jsr  VdpDmaQueue_Append4x4Block.l
    addq.w  #0x8, d1
    move.l  #0xffff5b60, d0
    jsr  VdpDmaQueue_Append4x4Block.l
    addq.w  #0x8, d1
    move.l  #0xffff5b80, d0
    jsr  VdpDmaQueue_Append4x4Block.l
    addq.w  #0x8, d1
    move.l  #0xffff5ba0, d0
    jsr  VdpDmaQueue_Append4x4Block.l
    addq.w  #0x8, d1
    move.l  #0xffff5bc0, d0
    jsr  VdpDmaQueue_Append4x4Block.l
    rts
AngleFollowFormationScene_SpawnFallingBodyEvery16Frames:
    move.w  SceneFrameCounter.w, d0
    andi.w  #0xf, d0
    bne.opt  AngleFollowFormationScene_SpawnFallingBody_Return
    jsr  AngleFollowFormationScene_AllocateTransientChildRecord(pc)
    bne.opt  AngleFollowFormationScene_SpawnFallingBody_Return
    move.w  #ObjectSelector_ScriptedAppearance, recType(a0)
    move.l  #AppearanceScript_BurstPal0Flicker, SceneProjectileRecord_AppearanceOrLifetime(a0)
    move.w  recScreenX(a5), recScreenX(a0)
    move.w  recScreenY(a5), recScreenY(a0)
    move.l  #-0x32000, recMotionX(a0)
    move.l  #-0x8000, recMotionY(a0)
    move.w  RandomState.w, d0
    andi.w  #0xf, d0
    sub.w  d0, recScreenY(a0)
AngleFollowFormationScene_SpawnFallingBody_Return:
    rts
/*
 * Startup underflow attempts two fixed-pool branches at angle -/+ $40,
 * then always activates this slot. No lifetime clock exists after activation.
 * @input A5.l record, selector $048C
 * @trash A0 A1 A2 D0 D1 D7
 * @effect startup clock/appearance; at most two DE80..DFA0 children, adding
 *         four to phase and retaining fractions/full motion; active WORDs
 *         accelerate full motion; any bit-4 contact stops into $0100/$563EE;
 *         split/contact queue $D4/$CE respectively
 * @note preserves A5; XNZVC may change, no public CCR or hardware output.
 *       Startup ignores contact/cull; X-only retirement still accelerates.
 * @evidence Confirmed
 */
AngleBurstFragment_Update:
    tst.w  AngleBurstFragment_LifecyclePhase(a5)
    bne.w  AngleBurstFragment_RunActiveBodyPhase
    subq.w  #0x1, AngleBurstFragment_StartupTimer(a5)
    bpl.w  SceneProjectileRecord_KeepRecordActive
    move.b  #0xd4, d0
    jsr  SoundCommandQueue_Enqueue.l
    movea.l  #SineTable, a1
    movea.l  #CosineTable, a2
    jsr  OrbitingBank_AllocateFromFixedPool.l
    bne.opt  AngleBurstFragment_InitBodyInPlace
    move.w  AngleBurstFragment_StartupAngle(a5), d7
    subi.w  #0x40, d7
    bsr.opt  AngleBurstFragment_InitBodyAtAngle
    jsr  OrbitingBank_AllocateFromFixedPool.l
    bne.opt  AngleBurstFragment_InitBodyInPlace
    move.w  AngleBurstFragment_StartupAngle(a5), d7
    addi.w  #0x40, d7
    bsr.opt  AngleBurstFragment_InitBodyAtAngle
AngleBurstFragment_InitBodyInPlace:
    movea.w  a5, a0
    move.w  AngleBurstFragment_StartupAngle(a5), d7
AngleBurstFragment_InitBodyAtAngle:
    addq.w  #0x4, AngleBurstFragment_LifecyclePhase(a0)
    move.w  #ObjectSelector_AngleBurstFragment, recType(a0)
    move.w  #RecControl_RenderMovingCulled, recRenderState(a0)
    move.w  #0xf00, recMappingFrame(a0)
    move.w  #SingleSprite_Center32x32, recSingleSpriteXOffset(a0)
    move.w  #0xd, recDamage(a0)
    move.b  #(1<<CollisionList3Bit), recCollisionMembership(a0)
    move.l  #RecBounds(-12, 12, -8, 8), recSecondaryBoundsLocalTop(a0)
    move.w  recScreenX(a5), recScreenX(a0)
    move.w  recScreenY(a5), recScreenY(a0)
    andi.w  #TrigWave_OffsetMask, d7
    move.w  (a1, d7.w), d0
    move.w  (a2, d7.w), d1
    asr.w  #0x1, d0
    asr.w  #0x1, d1
    move.w  d0, AngleBurstFragment_AccelerationY(a0)
    move.w  d1, AngleBurstFragment_AccelerationX(a0)
    tst.w  d1
    bpl.opt  AngleBurstFragment_SetRightwardTileAttributes
    move.w  #0x36A|VDP_TilePriority|VDP_TilePalette2, recTileAttributes(a0)
    rts
AngleBurstFragment_SetRightwardTileAttributes:
    move.w  #0x36A|VDP_TilePriority|VDP_TilePalette2|VDP_TileHFlip, recTileAttributes(a0)
    rts
AngleBurstFragment_RunActiveBodyPhase:
    btst  #CollisionStatus_Damage3TargetBit, recCollisionStatus(a5)
    beq.opt  AngleBurstFragment_UpdateBoundsAndMotion
    move.w  #ObjectSelector_ScriptedAppearance, recType(a5)
    move.l  #AppearanceScript_BurstPal0Flicker, AngleBurstFragment_DefeatAppearance(a5)
    clr.b  recCollisionMembership(a5)
    clr.l  recMotionX(a5)
    clr.l  recMotionY(a5)
    clr.w  AngleBurstFragment_LifecyclePhase(a5)
    move.b  #0xce, d0
    jmp  SoundCommandQueue_Enqueue.l
AngleBurstFragment_UpdateBoundsAndMotion:
    cmpi.w  #0x1c0, recScreenX(a5)
    bpl.opt  AngleBurstFragment_MarkOutsideHorizontalArena
    cmpi.w  #0x80, recScreenX(a5)
    bpl.opt  AngleBurstFragment_Accelerate
AngleBurstFragment_MarkOutsideHorizontalArena:
    move.w  #RecControl_Retire, recRenderState(a5)
AngleBurstFragment_Accelerate:
    move.w  AngleBurstFragment_AccelerationY(a5), d0
    ext.l  d0
    add.l  d0, recMotionY(a5)
    move.w  AngleBurstFragment_AccelerationX(a5), d0
    ext.l  d0
    add.l  d0, recMotionX(a5)
SceneProjectileRecord_KeepRecordActive:
    rts
/*
 * @input A5.l record, selector $0494
 * @trash D0
 * @effect lifetime ticks before bit-4 contact; either negative result or any
 *         contact converts to $0100/$563EE, zeroing motion/phase/membership
 *         and queuing $CA; expiry preempts the contact read
 * @note preserves A5; XNZVC may change, no public CCR. No initialization,
 *       arena cull, internal position integration or direct hardware writes.
 * @evidence Confirmed
 */
ReversedBurstProjectile_Update:
    subq.w  #0x1, ReversedBurstProjectile_Lifetime(a5)
    bmi.opt  ReversedBurstProjectile_ConvertToDefeatEffect
    btst  #CollisionStatus_Damage3TargetBit, recCollisionStatus(a5)
    beq.opt  SceneProjectileRecord_KeepRecordActive
ReversedBurstProjectile_ConvertToDefeatEffect:
    move.w  #ObjectSelector_ScriptedAppearance, recType(a5)
    move.l  #AppearanceScript_BurstPal0Flicker, ReversedBurstProjectile_DefeatAppearance(a5)
    clr.b  recCollisionMembership(a5)
    clr.l  recMotionX(a5)
    clr.l  recMotionY(a5)
    clr.w  ReversedBurstProjectile_LifecyclePhase(a5)
    move.b  #0xca, d0
    jmp  SoundCommandQueue_Enqueue.l
