/* MODULE OWNERSHIP */
/* @module seven_force_controller $023ABE $027144 */
/* @region m68k_code seven_force_controller_chase_lifecycle $023ABE $024402 */
/* @region structured_data seven_force_controller_chasedelaybydifficultysetting $024402 $02440A */
/* @region m68k_code seven_force_controller_chase_pattern_lifecycle $02440A $024A50 */
/* @region structured_data seven_force_controller_spawndelaybydifficulty $024A50 $024A58 */
/* @region m68k_code seven_force_controller_setvelocityfromangleshort $024A58 $02547C */
/* @region structured_data seven_force_controller_anglestepbydifficulty $02547C $02548C */
/* @region m68k_code seven_force_controller_fan_attack_lifecycle $02548C $02564E */
/* @region structured_data seven_force_blaster_joint_angle_row $02564E $02566C */
/* @region m68k_code seven_force_controller_aimsceneangleattarget $02566C $025788 */
/* @region structured_data seven_force_controller_lowthresholdbydifficultysetting $025788 $025798 */
/* @region m68k_code seven_force_controller_fan_attack_motion_lifecycle $025798 $025B34 */
/* @region structured_data seven_force_controller_anglestepbyrandom $025B34 $025B44 */
/* @region m68k_code seven_force_controller_fan_attack_pattern_lifecycle $025B44 $025BFE */
/* @region structured_data seven_force_controller_holdbyframecounter $025BFE $025C16 */
/* @region m68k_code seven_force_controller_spawn_polar_formation_linked_follower_per_player $025C16 $025C86 */
/* @region structured_data seven_force_controller_polar_formation_linked_follower_record_address_row $025C86 $025C96 */
/* @region m68k_code seven_force_controller_record_queue_lifecycle $025C96 $025D72 */
/* @region structured_data seven_force_crab_joint_angle_row $025D72 $025D9E */
/* @region m68k_code seven_force_controller_tiltrecordsbyphase $025D9E $025F5E */
/* @region structured_data seven_force_controller_queuedvaluebystep $025F5E $025F88 */
/* @region m68k_code seven_force_controller_transition_lifecycle $025F88 $0261B6 */
/* @region structured_data seven_force_controller_holdbydifficulty $0261B6 $0261C6 */
/* @region m68k_code seven_force_controller_scroll_descent_lifecycle $0261C6 $026260 */
/* @region structured_data seven_force_eagle_joint_angle_row $026260 $02629A */
/* @region m68k_code seven_force_controller_stepheightbyphase $02629A $0264F0 */
/* @region pointer_table seven_force_controller_dispatch_table $0264F0 $0266C0 */
/* @region m68k_code seven_force_controller_intro_setup_lifecycle $0266C0 $02678A */
/* @region structured_data seven_force_record_angle_row $02678A $0267A2 */
/* @region m68k_code seven_force_controller_intro_entrance_lifecycle $0267A2 $026CB8 */
/* @region structured_data seven_force_controller_flipbitspercorner $026CB8 $026CC8 */
/* @region m68k_code seven_force_controller_stage_clear_lifecycle $026CC8 $027144 */
/* @external AngleFollowInlineFrame_Tile260 $027AB6 */
/* @external AngleFollowInlineFrame_Tile270 $027ABC */
/* @external SevenForceSoldier_Descriptors $027ADA */
/* @external SevenForceSoldier_SecondaryDescriptors $027AEE */
/* @external SevenForceSoldier_RadiusLimits $027B1E */
/* @external SevenForceSoldier_SecondaryRadiusLimits $027B23 */
/* @external AngleFollowLinkedOrientationC_ForwardTable $027936 */
/* @external AngleFollowLinkedOrientationD_ReverseTable $027956 */
/* @external AngleFollowLinkedOrientationF_ReverseTable $027996 */
/* @external SevenForceSoldier_RecordParameters $027B30 */
/* @external SharedAngleFollow_SecondaryRecordParameters $027B52 */
/* @external AngleFollowSetup5D8_Descriptors $027F82 */
/* @external AngleFollowSetup5D8_RadiusLimits $027FA6 */
/* @external AngleFollowSetup5D8_RecordParameters $027FB0 */
/* @external SharedAngleFollow_PaletteData $027FC2 */
/* @external SevenForceTails_Descriptors $027C06 */
/* @external SevenForceTails_SecondaryDescriptors $027C2E */
/* @external SevenForceTiger_Descriptors $027C8C */
/* @external SevenForceTiger_SecondaryDescriptors $027CA0 */
/* @external SevenForceTiger_TertiaryDescriptors $027CB8 */
/* @external SevenForceBlaster_Descriptors $027D2A */
/* @external SevenForceEagle_Descriptors $027D9A */
/* @external SevenForceUrchin_Descriptors $027E88 */
/* @external SevenForceUrchin_SecondaryDescriptors $027E8C */
/* @external SevenForceCrab_Descriptors $027ED8 */
/* @external SevenForceTails_RadiusLimits $027C3E */
/* @external SevenForceTails_SecondaryRadiusLimits $027C48 */
/* @external SevenForceTiger_RadiusLimits $027CC0 */
/* @external SevenForceTiger_SecondaryRadiusLimits $027CC5 */
/* @external SevenForceTiger_TertiaryRadiusLimits $027CCB */
/* @external SevenForceBlaster_RadiusLimits $027D6A */
/* @external SevenForceEagle_RadiusLimits $027E12 */
/* @external SevenForceUrchin_RadiusLimits $027EAC */
/* @external SevenForceUrchin_SecondaryRadiusLimits $027EAD */
/* @external SevenForceCrab_RadiusLimits $027F34 */
/* @external AngleFollowRecordBatch_InitializeDefaults $0272D6 */
/* @external AngleFollowRecord_AccelerateXToLimit $02764C */
/* @external AngleFollowRecord_AccelerateXToLimitNegative $02766C */
/* @external AngleFollowRecord_AccelerateYToLimit $0276A6 */
/* @external AngleFollowRecord_AccelerateYToLimitNegative $0276C6 */
/* @external AngleFollowRecord_DecayX $02768A */
/* @external AngleFollowRecord_DecayY $0276E4 */
/* @external AngleFollowRecord_SetE020RenderAttributes $027744 */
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
/* @external SevenForceSoldier_AngleTweenScript $027B6A */
/* @external SevenForceSoldier_AngleTweenScript_Loop $027B82 */
/* @external SevenForceSoldier_AngleTweenScript_Step1 $027B70 */
/* @external SevenForceSoldier_AngleTweenScript_Step3 $027B7C */
/* @external SevenForceTails_AngleTweenScript $027C68 */
/* @external SevenForceTails_AngleTweenScript_Loop $027C74 */
/* @external SevenForceTails_AngleTweenScript_Step1 $027C6E */
/* @external AngleTweenScript_Advance $027700 */
/* @external SevenForceSoldier_AngleTargets4 $027BD0 */
/* @external SevenForceSoldier_AngleTargets5 $027BE2 */
/* @external SevenForceSoldier_AngleTargets6 $027BF4 */
/* @external SevenForceTails_AngleTargets0 $027C7A */
/* @external SevenForceTails_AngleTargets1 $027C80 */
/* @external SevenForceTails_AngleTargets2 $027C86 */
/* @external SevenForceTiger_AngleTargets0 $027CF4 */
/* @external SevenForceTiger_AngleTargets1 $027CFE */
/* @external SevenForceTiger_AngleTargets2 $027D08 */
/* @external SevenForceTiger_AngleTargets3 $027D12 */
/* @external SevenForceTiger_AngleTargets4 $027D1A */
/* @external SevenForceTiger_AngleTargets5 $027D22 */
/* @external AngleTween_BeginNoCounter $0273CE */
/* @external AngleTween_BeginWithBase $0273D4 */
/* @external AngleTween_Clear $027638 */
/* @external AngleTween_StepUnchecked $027434 */
/* @external Angle_FromDeltaXY $003202 */
/* @external FindFreeRecord_C980 $0560DA */
/* @external FindFreeRecord_C980_FromA0 $0560DE */
/* @external FindFreeRecord_D400 $055FC0 */
/* @external AppearanceScript_BurstPal0 $05639C */
/* @external AppearanceScript_BurstPal0Flicker $0563EE */
/* @external SevenForce_BeginDefeatSequenceIfDefeated $02744E */
/* @external SevenForce_ResetRankScaledChaseDelay $02772E */
/* @external PackedSpriteFrame_SevenForceController_01 $0E0924 */
/* @external PackedSpriteAnimation_SevenForceController_01 $0E1984 */
/* @external PackedSpriteAnimation_SevenForceController_02 $0E1A58 */
/* @external PackedSpriteAnimation_SevenForceController_03 $0E1AC2 */
/* @external PackedSpriteAnimation_SevenForceController_04 $0E1B3E */
/* @external PackedSpriteAnimation_SevenForceController_05 $0E1BBA */
/* @external PackedSpriteAnimation_SevenForceController_06 $0E1C24 */
/* @external PackedSpriteAnimation_SharedGreenLandingFall $0E1C46 */
/* @external PackedSpriteAnimation_SharedGreenNeutralDescent $0E1C6C */
/* @external PaletteFadePair_LoadFromStream $0277BE */
/* @external PaletteFadePair_TickOrRestore $02776E */
/* @external PaletteFade_Step $0036A4 */
/* @external SevenForce_AngleFollowPaletteBlock $027FDA */
/* @external PickTargetPlayerByFrameBit $029E9C */
/* @external Random_Next $003630 */
/* @external RetireNonmatchingRecordsInAllPools $02A0E0 */
/* @external SoundCommandQueue_Enqueue $003196 */
/* @external CosineTable $0297FC */
/* @external SineTable $02977C */
/* @external RandomOffsetRecord_Spawn $057824 */
/* @external ImpactTrailRecord_SpawnEveryEightFramesNearPosition $03D342 */
/* END MODULE OWNERSHIP */
/*
 * Seven Force: the Mine boss's entrance, seven form lifecycles and stage clear.
 * The encounter scheduler retags C980 in place; this owner replaces its child
 * grid with descriptor-driven angle followers, history sprites and attacks.
 * Shared formation scenes reuse the public joint/tween services below.
 *
 * Palette and defeat prepasses run before unchecked phase dispatch. Native
 * phases $000..$1CC share several handlers; repeated angle-row loaders do not
 * advance their phase. Record births and form replacements are partial writes,
 * not clears. The scene scratch union is shared with the angle-follow engine.
 * Joint indices and resource pieces describe the authored construction without
 * inventing anatomical names. PC-relative calls retain their trailing NOPs.
 */

/*
 * The first lifecycle-table slice is a complete entrance-to-clear transition, not
 * an unrelated run of numeric phases.  $000-$014 install the shared
 * AngleFollow records and stage the fixed scene records at $DE80/$DEE0;
 * $018-$034 retire the previous pools, fade the scene, and spawn the small
 * transition records; $038-$058 rebuild the angle/follow batch and advance
 * the fixed records through the scroll/target handoff.  Phase $05C publishes
 * the stage-clear request.  The fixed-record field names below describe only
 * this lifecycle's observed storage view; they do not assign a visual object
 * identity to the mapping pointers.
 */

    .section .rom.seven_force_controller,"ax",@progbits

    .global SevenForce_TickSoldierTweenAndSpreadAngles
    .global SevenForce_BuildThreeHistorySpritePairs
    .global SevenForce_AdvanceThreeSlotTweenAndSpreadAngles
    .global SevenForce_ResetTigerJointPose
    .global SevenForce_OscillatePairedJointAngles
    .global SevenForce_ScheduleTigerJointTweens
    .global SevenForce_SpreadTigerJointAngles
    .global SevenForce_LoadBlasterJointAngles
    .global SevenForce_SetSecondaryJointAngleFan
    .global SevenForce_SetPrimaryJointAngleFan
    .global SevenForce_LoadCrabJointAngles
    .global SevenForce_ApplyCrabRadiusWave
    .global SevenForce_LoadEagleJointAngles
    .global SevenForce_Update
    .global SevenForce_IntroJointAngleRow

    .extern SevenForceTails_Descriptors
    .extern SevenForceTails_SecondaryDescriptors
    .extern SevenForceTiger_Descriptors
    .extern SevenForceTiger_SecondaryDescriptors
    .extern SevenForceTiger_TertiaryDescriptors
    .extern SevenForceBlaster_Descriptors
    .extern SevenForceEagle_Descriptors
    .extern SevenForceUrchin_Descriptors
    .extern SevenForceUrchin_SecondaryDescriptors
    .extern SevenForceCrab_Descriptors
    .extern SevenForceTails_RadiusLimits
    .extern SevenForceTails_SecondaryRadiusLimits
    .extern SevenForceTiger_RadiusLimits
    .extern SevenForceTiger_SecondaryRadiusLimits
    .extern SevenForceTiger_TertiaryRadiusLimits
    .extern SevenForceBlaster_RadiusLimits
    .extern SevenForceEagle_RadiusLimits
    .extern SevenForceUrchin_RadiusLimits
    .extern SevenForceUrchin_SecondaryRadiusLimits
    .extern SevenForceCrab_RadiusLimits
    .extern AngleFollowInlineFrame_Tile260
    .extern AngleFollowInlineFrame_Tile270
    .extern SevenForceSoldier_Descriptors
    .extern SevenForceSoldier_SecondaryDescriptors
    .extern SevenForceSoldier_RadiusLimits
    .extern SevenForceSoldier_SecondaryRadiusLimits
    .extern AngleFollowRecordBatch_InitializeDefaults
    .extern AngleFollowLinkedOrientationC_ForwardTable
    .extern AngleFollowLinkedOrientationD_ReverseTable
    .extern AngleFollowLinkedOrientationF_ReverseTable
    .extern AngleFollowRecord_AccelerateXToLimit
    .extern AngleFollowRecord_AccelerateXToLimitNegative
    .extern AngleFollowRecord_AccelerateYToLimit
    .extern AngleFollowRecord_AccelerateYToLimitNegative
    .extern AngleFollowRecord_DecayX
    .extern AngleFollowRecord_DecayY
    .extern AngleFollowRecord_SetE020RenderAttributes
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
    .extern SevenForceSoldier_AngleTweenScript
    .extern SevenForceSoldier_AngleTweenScript_Loop
    .extern SevenForceSoldier_AngleTweenScript_Step1
    .extern SevenForceSoldier_AngleTweenScript_Step3
    .extern SevenForceTails_AngleTweenScript
    .extern SevenForceTails_AngleTweenScript_Loop
    .extern SevenForceTails_AngleTweenScript_Step1
    .extern AngleTweenScript_Advance
    .extern SevenForceSoldier_AngleTargets4
    .extern SevenForceSoldier_AngleTargets5
    .extern SevenForceSoldier_AngleTargets6
    .extern SevenForceTails_AngleTargets0
    .extern SevenForceTails_AngleTargets1
    .extern SevenForceTails_AngleTargets2
    .extern SevenForceTiger_AngleTargets0
    .extern SevenForceTiger_AngleTargets1
    .extern SevenForceTiger_AngleTargets2
    .extern SevenForceTiger_AngleTargets3
    .extern SevenForceTiger_AngleTargets4
    .extern SevenForceTiger_AngleTargets5
    .extern AngleTween_BeginNoCounter
    .extern AngleTween_BeginWithBase
    .extern AngleTween_Clear
    .extern AngleTween_StepUnchecked
    .extern Angle_FromDeltaXY
    .extern AppearanceScript_BurstPal0
    .extern AppearanceScript_BurstPal0Flicker
    .extern CosineTable
    .extern FindFreeRecord_C980
    .extern FindFreeRecord_C980_FromA0
    .extern FindFreeRecord_D400
    .extern SevenForce_BeginDefeatSequenceIfDefeated
    .extern SevenForce_ResetRankScaledChaseDelay
    .extern PackedSpriteFrame_SevenForceController_01
    .extern PackedSpriteAnimation_SevenForceController_01
    .extern PackedSpriteAnimation_SevenForceController_02
    .extern PackedSpriteAnimation_SevenForceController_03
    .extern PackedSpriteAnimation_SevenForceController_04
    .extern PackedSpriteAnimation_SevenForceController_05
    .extern PackedSpriteAnimation_SevenForceController_06
    .extern PackedSpriteAnimation_SharedGreenLandingFall
    .extern PackedSpriteAnimation_SharedGreenNeutralDescent
    .extern PaletteFadePair_LoadFromStream
    .extern PaletteFadePair_TickOrRestore
    .extern PaletteFade_Step
    .extern SevenForce_AngleFollowPaletteBlock
    .extern PickTargetPlayerByFrameBit
    .extern Random_Next
    .extern RetireNonmatchingRecordsInAllPools
    .extern SineTable
    .extern SoundCommandQueue_Enqueue
    .extern RandomOffsetRecord_Spawn
    .extern ImpactTrailRecord_SpawnEveryEightFramesNearPosition

    .include "../../gnu/shared_routines.inc"
    .include "../../gnu/game_ram.inc"
    .include "../../gnu/stages/underground_mine.inc"
    .include "../../gnu/objects/render_fields.inc"
#include "../../gnu/objects/collision_fields.inc"
    .include "../../gnu/objects/record_fields.inc"
    .include "../../gnu/objects/selectors.inc"
    .include "../../gnu/objects/seven_force_fields.inc"
    .include "../../gnu/objects/flicker_orbit_fields.inc"
    .include "../../gnu/objects/angle_follow_fields.inc"
    .include "../../gnu/objects/effect_fields.inc"
    .include "../../gnu/objects/appearance_record_fields.inc"
    .include "../../gnu/banner_modes.inc"
    .include "../../gnu/hardware/vdp.inc"
    .include "../../gnu/trig_wave.inc"
    .include "../../gnu/sound/sound_control.inc"

    /* Zero-based child grid; C980 is the enclosing controller, not slot 0.
     * Each form replaces this grid's record views without a blanket clear. */
    .equ SevenForce_ChildRecordGrid, FixedRecordC980+ObjectRecordSize

    /* Scene-level scratch union shared by entrance, forms and stage clear. */
    .equ SevenForce_SceneTargetRecord, SceneWorkspace8000+0x1204
    .equ SevenForce_SceneFlagByte, SceneWorkspace8000+0x1209
    .equ SevenForce_SceneAngleTarget, SceneWorkspace8000+0x120E
    .equ SevenForce_SceneMode, SceneWorkspace8000+0x1208
    .equ SevenForce_SceneStepTimer, SceneWorkspace8000+0x120C
    .equ SevenForce_SceneSpawnTimer, SceneWorkspace8000+0x1210
    .equ SevenForce_SceneRandomTimer, SceneWorkspace8000+0x1212
    .equ SevenForce_SceneRandomDirection, SceneWorkspace8000+0x1213
    .equ SevenForce_SceneHoldTimer, SceneWorkspace8000+0x1214
    .equ SevenForce_SceneDirection, SceneWorkspace8000+0x1216
    .equ SevenForce_RandDirDownBit, 0
    .equ SevenForce_SweepNegBit, 0
    .equ SevenForce_HeightStepBit, 1
    .equ SevenForce_HeightHoldMask, 1
    .equ SevenForce_RevealCycleMask, 3
    .equ TimedFlash_AltFrameMask, 1
    .equ PaletteFade_Normal, 0
    .equ SevenForce_SceneLowThreshold, SceneWorkspace8000+0x1222
    .equ SevenForce_SceneHighThreshold, SceneWorkspace8000+0x1224
    .equ SevenForce_SceneTargetAngle, SceneWorkspace8000+0x1226
    .equ SevenForce_SceneTargetDirection, SceneWorkspace8000+0x1228
    .equ SevenForce_SceneAngleSelection, SceneWorkspace8000+0x122A
    .equ SevenForce_SceneSecondaryAngleTarget, SceneWorkspace8000+0x122C
    .equ SevenForce_SceneTertiaryAngleTarget, SceneWorkspace8000+0x122E
    .equ SevenForce_SceneSecondaryDirection, SceneWorkspace8000+0x1230
    .equ SevenForce_SceneTertiaryDirection, SceneWorkspace8000+0x1232
    /* Crab's view of the scene union: these are waveform direction/phase,
     * not the spawn countdown/random countdown used by the other forms. */
    .equ SevenForce_CrabRadiusWaveDirection, SevenForce_SceneSpawnTimer
    .equ SevenForce_CrabRadiusWavePhase, SevenForce_SceneRandomTimer
    /* Blaster first projects an integer-radius circle around saved XY;
     * the later joint extension reuses the centre as a full 16.16 radius. */
    .equ SevenForce_BlasterCircleCenterX, SevenForce_SceneMode
    .equ SevenForce_BlasterCircleCenterY, SevenForce_SceneAngle
    .equ SevenForce_BlasterCircleRadius, SevenForce_SceneStepTimer
    .equ SevenForce_BlasterCircleAngle, SevenForce_SceneAngleTarget
    .equ SevenForce_BlasterJointRadiusPosition, SevenForce_SceneMode
    .equ SevenForce_BlasterJointRadiusVelocity, SevenForce_SceneHoldTimer
    .equ SevenForce_TigerRevealRecordGrid, SevenForce_ChildRecordGrid+ObjectRecordSize*18
    .equ SevenForce_TigerRingControllerRecord, ObjectPoolD400Start+0x8A0

    /* Fixed records used by the entrance/clear lifecycle. */
    .equ SevenForce_IntroPrimaryRecord, ObjectPoolDE80Start
    .equ SevenForce_IntroPrimaryRenderState, ObjectPoolDE80Start+0x2
    .equ SevenForce_IntroPrimaryMapping, ObjectPoolDE80Start+0x8
    .equ SevenForce_IntroPrimaryMappingTimer, ObjectPoolDE80Start+0xC
    .equ SevenForce_IntroPrimaryTileAttributes, ObjectPoolDE80Start+0xE
    .equ SevenForce_IntroPrimaryScreenX, ObjectPoolDE80Start+0x10
    .equ SevenForce_IntroPrimaryScreenY, ObjectPoolDE80Start+0x14
    .equ SevenForce_IntroPrimaryVelocityX, SevenForce_IntroPrimaryRecord+recMotionX
    .equ SevenForce_IntroPrimaryVelocityY, SevenForce_IntroPrimaryRecord+recMotionY
    .equ SevenForce_IntroSecondaryRecord, ObjectPoolDE80Start+0x60
    .equ SevenForce_IntroSecondaryRenderState, ObjectPoolDE80Start+0x62
    .equ SevenForce_IntroSecondaryPhase, ObjectPoolDE80Start+0x64
    .equ SevenForce_IntroSecondaryPhaseOffset, 0x04
    .equ SevenForce_IntroSecondaryTargetX, ObjectPoolDE80Start+0x70
    .equ SevenForce_IntroSecondaryTargetY, ObjectPoolDE80Start+0x74
    .equ SevenForce_IntroSecondaryVelocityX, ObjectPoolDE80Start+0x78
    .equ SevenForce_IntroSecondaryVelocityY, ObjectPoolDE80Start+0x7C
    .equ SevenForce_IntroTargetRecord, ObjectPoolDE80Start+0xC0
    .equ SevenForce_IntroTargetRenderState, ObjectPoolDE80Start+0xC2
    .equ SevenForce_IntroTargetTileAttributes, ObjectPoolDE80Start+0xCE
    .equ SevenForce_IntroTargetMapping, ObjectPoolDE80Start+0xC8
    .equ SevenForce_IntroTargetMappingTimer, ObjectPoolDE80Start+0xCC
    .equ SevenForce_IntroTargetScreenX, ObjectPoolDE80Start+0xD0
    .equ SevenForce_IntroTargetScreenY, ObjectPoolDE80Start+0xD4
    .equ SevenForce_IntroTargetVelocityX, ObjectPoolDE80Start+0xD8
    .equ SevenForce_IntroTargetVelocityY, ObjectPoolDE80Start+0xDC

    /* Packed mapping streams used by the entrance and stage-clear scenes. */
    .equ SevenForce_IntroEntryAnim, PackedSpriteAnimation_SevenForceController_01
    .equ SevenForce_IntroSecLnchAnim, PackedSpriteAnimation_SevenForceController_02
    .equ SevenForce_IntroSecStrmAnim, PackedSpriteAnimation_SevenForceController_05
    .equ SevenForce_IntroAlignAnim, PackedSpriteAnimation_SevenForceController_03
    .equ SevenForce_IntroSideAltAnim, PackedSpriteAnimation_SevenForceController_04
    .equ SevenForce_IntroTgtLnchAnim, PackedSpriteAnimation_SharedGreenLandingFall
    .equ SevenForce_TgtLaunchAnim, PackedSpriteAnimation_SevenForceController_06
    .equ SevenForce_IntroDescentAnim, PackedSpriteAnimation_SharedGreenNeutralDescent
    .equ SevenForce_IntroCornerFlashMappingFrame, PackedSpriteFrame_SevenForceController_01

SevenForce_SoldierFormSetup:
    move.b  #0xb2, d0
    jsr  SoundCommandQueue_Enqueue.l
    movea.l  #SharedAngleFollow_PaletteData, a4
    jsr  PaletteFadePair_LoadFromStream.l
    move.w  #BannerMode_BossBarBegin, BannerMode.w
    move.w  #FixedRecordC980, BannerBossRecord.w
    addq.w  #0x4, SevenForce_LifecyclePhaseOffset(a5)
    move.w  #0x10, d7
    movea.l  #SevenForceSoldier_Descriptors, a0
    movea.l  #SevenForceSoldier_RadiusLimits, a1
    movea.l  #SevenForceSoldier_RecordParameters, a2
    movea.l  a5, a4
    bsr.w  AngleFollowRecordBatch_InitializeDefaults
    move.w  #0xb, d7
    movea.l  #SevenForceSoldier_SecondaryDescriptors, a0
    movea.l  #SevenForceSoldier_SecondaryRadiusLimits, a1
    movea.l  #SharedAngleFollow_SecondaryRecordParameters, a2
    bsr.w  AngleFollowRecordBatch_InitializeDefaults
    move.l  #0xf808f808, (SevenForce_ChildRecordGrid+ObjectRecordSize*7+recSecondaryBoundsLocalTop).w
    move.w  #0xa, (SevenForce_ChildRecordGrid+ObjectRecordSize*7+recDamage).w
    move.l  #0xf40cf40c, (SevenForce_ChildRecordGrid+ObjectRecordSize*13+recSecondaryBoundsLocalTop).w
    move.w  #0x4, (SevenForce_ChildRecordGrid+ObjectRecordSize*13+recDamage).w
    move.b  #0x10, (SevenForce_ChildRecordGrid+ObjectRecordSize*13+recCollisionMembership).w
    move.l  #0xf40cf40c, (SevenForce_ChildRecordGrid+ObjectRecordSize*25+recSecondaryBoundsLocalTop).w
    move.w  #0x4, (SevenForce_ChildRecordGrid+ObjectRecordSize*25+recDamage).w
    move.b  #0x10, (SevenForce_ChildRecordGrid+ObjectRecordSize*25+recCollisionMembership).w
    move.l  #AngleFollowLinkedOrientationC_ForwardTable, (SevenForce_ChildRecordGrid+ObjectRecordSize*20+AngleFollowRecord_MappingAddressTable).w
    move.w  #0x9a0, (SevenForce_ChildRecordGrid+ObjectRecordSize*20+AngleFollowRecord_OrientationOffset).w
    move.w  #ObjectSelector_SevenForce, recType(a5)
    move.w  #0x100, SevenForce_SequenceTimer(a5)
    move.w  #0x100, SevenForce_AnglePhase(a5)
    move.l  #SevenForceSoldier_AngleTweenScript, SevenForce_TweenCursorOrTargetRow(a5)
    move.w  #0x0, SevenForce_TweenStep(a5)
    move.w  #SevenForce_FormVitality_Soldier, recVitality(a5)
    move.w  #0xffff, SevenForce_SceneSpawnTimer.w
    rts
SevenForce_ChaseTween:
    bsr.w  SevenForce_AdvanceTweenAndSpreadAngles
    moveq  #4, d0
    move.w  SevenForce_SequenceTimer(a5), d1
    bne.w  SevenForce_ChaseTween_AdvanceSequenceTimer
    move.b  #0xd1, d0
    jsr  SoundCommandQueue_Enqueue.l
    addq.w  #0x4, SevenForce_LifecyclePhaseOffset(a5)
    move.w  #0x1, recMotionX(a5)
    bra.w  AngleFollowRecord_SetE020RenderAttributes
SevenForce_ChaseTween_AdvanceSequenceTimer:
    sub.w  d0, SevenForce_SequenceTimer(a5)
    sub.w  d0, SevenForce_AnglePhase(a5)
    rts
SevenForce_ChaseTargetSelection:
    bsr.w  SevenForce_CueSoundOnScriptPhase
    jsr  PickTargetPlayerByFrameBit.l
    move.l  a0, SevenForce_SceneTargetRecord.w
    bsr.w  SevenForce_SelectChasePhaseByTargetRange
    move.l  #0xc000, d0
    move.l  #0x1400, d1
    move.w  RandomState.w, d2
    move.w  SevenForce_SceneSpawnTimer.w, d3
    bmi.w  SevenForce_ChaseTargetSelection_AdvanceNegativeSpawnTimer
    subq.w  #0x1, SevenForce_SceneSpawnTimer.w
    bpl.w  SevenForce_ChaseTargetSelection_HoldPositiveSpawnTimer
    andi.w  #0x100, d2
    addi.w  #0xfe00, d2
    move.w  d2, SevenForce_SceneSpawnTimer.w
SevenForce_ChaseTargetSelection_HoldPositiveSpawnTimer:
    cmpi.w  #0xe0, recScreenX(a5)
    bpl.w  SevenForce_ChaseTargetSelection_AccelerateNegativeX
    cmpi.w  #0xb0, recScreenX(a5)
    bmi.w  SevenForce_ChaseTargetSelection_AcceleratePositiveX
    bra.w  SevenForce_ChaseTargetSelection_AdvanceTween
SevenForce_ChaseTargetSelection_AdvanceNegativeSpawnTimer:
    addq.w  #0x1, SevenForce_SceneSpawnTimer.w
    bmi.w  SevenForce_ChaseTargetSelection_CompareTargetX
    andi.w  #0x200, d2
    addi.w  #0x200, d2
    move.w  d2, SevenForce_SceneSpawnTimer.w
SevenForce_ChaseTargetSelection_CompareTargetX:
    move.w  recScreenX(a5), d2
    cmp.w  recScreenX(a0), d2
    bmi.w  SevenForce_ChaseTargetSelection_AcceleratePositiveX
SevenForce_ChaseTargetSelection_AccelerateNegativeX:
    bsr.w  AngleFollowRecord_AccelerateXToLimitNegative
    bra.w  SevenForce_ChaseTargetSelection_AdvanceTween
SevenForce_ChaseTargetSelection_AcceleratePositiveX:
    bsr.w  AngleFollowRecord_AccelerateXToLimit
SevenForce_ChaseTargetSelection_AdvanceTween:
    bsr.w  SevenForce_AdvanceTweenAndSpreadAngles
    rts
SevenForce_ChaseAngleTurn:
    bsr.w  SevenForce_CueSoundOnScriptPhase
    move.l  #0x1c000, d0
    move.l  #0x1400, d1
    bsr.w  AngleFollowRecord_AccelerateXToLimitNegative
    bsr.w  SevenForce_AdvanceTweenAndSpreadAngles
    cmpi.w  #0x20, SevenForce_AnglePhase(a5)
    beq.w  SevenForce_ChaseAngleTurn_CompleteAnglePhase
    addq.w  #0x4, SevenForce_AnglePhase(a5)
    andi.w  #TrigWave_OffsetMask, SevenForce_AnglePhase(a5)
    rts
SevenForce_ChaseAngleTurn_CompleteAnglePhase:
    move.w  SevenForce_TweenStep(a5), d0
    bne.w  SevenForce_ChaseAngleTurn_WaitForTweenLoop
    cmpi.l  #SevenForceSoldier_AngleTweenScript_Loop, SevenForce_TweenCursorOrTargetRow(a5)
    bne.w  SevenForce_ChaseAngleTurn_WaitForTweenLoop
    addq.w  #0x4, SevenForce_LifecyclePhaseOffset(a5)
    move.l  #0x60000, recMotionX(a5)
    movea.l  #SevenForceSoldier_AngleTargets4, a0
    moveq  #16, d3
    moveq  #8, d7
    move.w  d3, SevenForce_AngleOrSpawnTimer(a5)
    bsr.w  AngleTween_BeginNoCounter
    move.b  #0xd1, d0
    jmp  SoundCommandQueue_Enqueue.l
SevenForce_ChaseAngleTurn_WaitForTweenLoop:
    rts
SevenForce_ChaseHalfTurnDescent:
    cmpi.w  #0x138, recScreenY(a5)
    bpl.w  SevenForce_ChaseHalfTurnDescent_HoldLowerVerticalLimit
    addq.w  #0x4, recScreenY(a5)
SevenForce_ChaseHalfTurnDescent_HoldLowerVerticalLimit:
    cmpi.w  #0x180, SevenForce_AnglePhase(a5)
    beq.w  SevenForce_ChaseHalfTurnDescent_HoldHalfTurnAngle
    subi.w  #0x8, SevenForce_AnglePhase(a5)
    andi.w  #TrigWave_Mask8, SevenForce_AnglePhase(a5)
SevenForce_ChaseHalfTurnDescent_HoldHalfTurnAngle:
    subi.l  #0x1c00, recMotionX(a5)
    cmpi.l  #-0x18000, recMotionX(a5)
    bpl.w  SevenForce_ChaseHalfTurnDescent_TickAndSpread
    addq.w  #0x4, SevenForce_LifecyclePhaseOffset(a5)
SevenForce_ChaseHalfTurnDescent_TickAndSpread:
    bra.w  SevenForce_TickSoldierTweenAndSpreadAngles
SevenForce_ChaseHalfTurnAscent:
    cmpi.w  #0xf8, recScreenY(a5)
    bmi.w  SevenForce_ChaseHalfTurnAscent_HoldUpperVerticalLimit
    subq.w  #0x8, recScreenY(a5)
SevenForce_ChaseHalfTurnAscent_HoldUpperVerticalLimit:
    cmpi.w  #0x0, SevenForce_AnglePhase(a5)
    beq.w  SevenForce_ChaseHalfTurnAscent_BeginAimTween
    addq.w  #0x8, SevenForce_AnglePhase(a5)
    andi.w  #TrigWave_Mask8, SevenForce_AnglePhase(a5)
    bra.w  SevenForce_ChaseHalfTurnAscent_AdvanceTween
SevenForce_ChaseHalfTurnAscent_BeginAimTween:
    move.l  #SevenForceSoldier_AngleTweenScript_Step1, SevenForce_TweenCursorOrTargetRow(a5)
    move.w  #0x0, SevenForce_TweenStep(a5)
    move.w  #SevenForce_Phase_ChaseTargetSelection, SevenForce_LifecyclePhaseOffset(a5)
SevenForce_ChaseHalfTurnAscent_AdvanceTween:
    bra.w  SevenForce_AdvanceTweenAndSpreadAngles
SevenForce_AimTarget:
    bsr.w  SevenForce_CueSoundOnScriptPhase
    move.l  #0x1400, d1
    bsr.w  AngleFollowRecord_DecayX
    bsr.w  SevenForce_AdvanceTweenAndSpreadAngles
    movea.l  SevenForce_SceneTargetRecord.w, a0
    movea.l  #FixedRecordC9E0+0xC0, a1
    move.w  recScreenX(a0), d0
    move.w  recScreenY(a0), d1
    sub.w  recScreenX(a1), d0
    sub.w  recScreenY(a1), d1
    jsr  Angle_FromDeltaXY.l
    asr.w  #0x7, d2
    andi.w  #TrigWave_Mask8, d2
    move.w  SevenForce_SceneAngle.w, d0
    sub.w  d0, d2
    andi.w  #TrigWave_Mask4, d2
    beq.w  SevenForce_AimTarget_PublishSceneAngle
    cmpi.w  #0x100, d2
    bpl.w  SevenForce_AimTarget_DecreaseSceneAngle
    addi.w  #0x4, d0
    bra.w  SevenForce_AimTarget_PublishSceneAngle
SevenForce_AimTarget_DecreaseSceneAngle:
    subi.w  #0x4, d0
SevenForce_AimTarget_PublishSceneAngle:
    move.w  d0, (SevenForce_ChildRecordGrid+ObjectRecordSize*4+AngleFollowRecord_OrientationPhase).w
    move.w  d0, (SevenForce_ChildRecordGrid+ObjectRecordSize*5+AngleFollowRecord_OrientationPhase).w
    move.w  d0, (SevenForce_ChildRecordGrid+ObjectRecordSize*6+AngleFollowRecord_OrientationPhase).w
    move.w  d0, (SevenForce_ChildRecordGrid+ObjectRecordSize*7+AngleFollowRecord_OrientationPhase).w
    move.w  d0, (SevenForce_ChildRecordGrid+ObjectRecordSize*8+AngleFollowRecord_OrientationPhase).w
    move.w  d0, SevenForce_SceneAngle.w
    subi.w  #0x1, SevenForce_SceneStepTimer.w
    bpl.w  SevenForce_AimTarget_WaitForAimTimer
    addq.w  #0x4, SevenForce_LifecyclePhaseOffset(a5)
    move.w  #0x0, SevenForce_SceneSpawnTimer.w
    move.b  #0x10, (SevenForce_ChildRecordGrid+ObjectRecordSize*7+recCollisionMembership).w
    cmpi.w  #0x80, d0
    bmi.w  SevenForce_AimTarget_SetNegativeBurstVelocity
    cmpi.w  #0x180, d0
    bmi.w  SevenForce_AimTarget_SetPositiveBurstVelocity
SevenForce_AimTarget_SetNegativeBurstVelocity:
    move.l  #-0x20000, recMotionX(a5)
    bra.w  SevenForce_AimTarget_QueueBurstCue
SevenForce_AimTarget_SetPositiveBurstVelocity:
    move.l  #0x20000, recMotionX(a5)
SevenForce_AimTarget_QueueBurstCue:
    move.b  #0xb9, d0
    jmp  SoundCommandQueue_Enqueue.l
SevenForce_AimTarget_WaitForAimTimer:
    rts
SevenForce_AimBurstSpawn:
    bsr.w  SevenForce_CueSoundOnScriptPhase
    move.w  SceneFrameCounter.w, d0
    andi.w  #0x1, d0
    bne.w  SevenForce_AimBurstSpawn_UpdateFollowerMotion
    movea.l  #ObjectPoolD400Start+0x180, a0
    jsr  FindFreeRecord_C980_FromA0.l
    bne.w  SevenForce_AimBurstSpawn_UpdateFollowerMotion
    move.w  #ObjectSelector_DirectSpriteFlickerLifetime, recType(a0)
    move.w  SevenForce_SceneAngle.w, d1
    addi.w  #0x100, d1
    andi.w  #TrigWave_OffsetMask, d1
    movea.l  #SineTable, a1
    movea.l  #CosineTable, a2
    move.w  (a1, d1.w), d0
    move.w  (a2, d1.w), d1
    ext.l  d0
    ext.l  d1
    asl.l  #0x5, d0
    asl.l  #0x5, d1
    move.l  d0, recMotionY(a0)
    move.l  d1, recMotionX(a0)
    move.w  (SevenForce_ChildRecordGrid+ObjectRecordSize*7+recScreenX).w, recScreenX(a0)
    move.w  (SevenForce_ChildRecordGrid+ObjectRecordSize*7+recScreenY).w, recScreenY(a0)
    /* This burst supplies lifetime only; the slot's flicker mask is retained. */
    move.w  #0x20, DirectSpriteFlickerLifetime_LifetimeTimer(a0)
SevenForce_AimBurstSpawn_UpdateFollowerMotion:
    move.l  #0x1400, d1
    bsr.w  AngleFollowRecord_DecayX
    bsr.w  SevenForce_AdvanceTweenAndSpreadAngles
    cmpi.w  #0xa0, (SevenForce_ChildRecordGrid+ObjectRecordSize*8+recScreenY).w
    bmi.w  SevenForce_AimBurstSpawn_TransitionToAimBurstCooldown
    cmpi.w  #0x150, (SevenForce_ChildRecordGrid+ObjectRecordSize*8+recScreenY).w
    bpl.w  SevenForce_AimBurstSpawn_TransitionToAimBurstCooldown
    cmpi.w  #0x80, (SevenForce_ChildRecordGrid+ObjectRecordSize*8+recScreenX).w
    bmi.w  SevenForce_AimBurstSpawn_TransitionToAimBurstCooldown
    cmpi.w  #0x1c0, (SevenForce_ChildRecordGrid+ObjectRecordSize*8+recScreenX).w
    bpl.w  SevenForce_AimBurstSpawn_TransitionToAimBurstCooldown
    addq.w  #0x1, SevenForce_SceneSpawnTimer.w
    addq.w  #0x6, (SevenForce_ChildRecordGrid+ObjectRecordSize*7+AngleFollowRecord_DistanceProgress).w
    addq.w  #0x6, (SevenForce_ChildRecordGrid+ObjectRecordSize*8+AngleFollowRecord_DistanceProgress).w
    bra.w  SevenForce_AimBurstSpawn_PublishSceneAngleForCooldown
SevenForce_AimBurstSpawn_TransitionToAimBurstCooldown:
    addq.w  #0x4, SevenForce_LifecyclePhaseOffset(a5)
    addq.w  #0x1, SevenForce_SceneSpawnTimer.w
    bra.w  SevenForce_AimBurstSpawn_PublishSceneAngleForCooldown
SevenForce_AimBurstCooldown:
    bsr.w  SevenForce_CueSoundOnScriptPhase
    move.l  #0x1400, d1
    bsr.w  AngleFollowRecord_DecayX
    bsr.w  SevenForce_AdvanceTweenAndSpreadAngles
    subq.w  #0x6, (SevenForce_ChildRecordGrid+ObjectRecordSize*7+AngleFollowRecord_DistanceProgress).w
    subq.w  #0x6, (SevenForce_ChildRecordGrid+ObjectRecordSize*8+AngleFollowRecord_DistanceProgress).w
    subq.w  #0x1, SevenForce_SceneSpawnTimer.w
    bpl.w  SevenForce_AimBurstSpawn_PublishSceneAngleForCooldown
    cmpi.w  #0xc0, recScreenX(a5)
    bmi.w  SevenForce_AimBurstCooldown_RestartChaseSequence
    subq.w  #0x1, SevenForce_SceneRandomTimer.w
    bpl.w  SevenForce_AimBurstCooldown_BeginAimBurst
SevenForce_AimBurstCooldown_RestartChaseSequence:
    move.w  #0xff80, SevenForce_SceneSpawnTimer.w
    move.w  #SevenForce_Phase_ChaseTargetSelection, SevenForce_LifecyclePhaseOffset(a5)
    move.l  #AngleFollowLinkedOrientationD_ReverseTable, (SevenForce_ChildRecordGrid+ObjectRecordSize*8+AngleFollowRecord_MappingAddressTable).w
    move.b  #0x0, (SevenForce_ChildRecordGrid+ObjectRecordSize*7+recCollisionMembership).w
    rts
SevenForce_AimBurstCooldown_BeginAimBurst:
    move.w  SevenForce_SceneMode.w, SevenForce_SceneStepTimer.w
    move.w  #SevenForce_Phase_AimTarget, SevenForce_LifecyclePhaseOffset(a5)
SevenForce_AimBurstSpawn_PublishSceneAngleForCooldown:
    move.w  SevenForce_SceneAngle.w, d2
    move.w  d2, (SevenForce_ChildRecordGrid+ObjectRecordSize*4+AngleFollowRecord_OrientationPhase).w
    move.w  d2, (SevenForce_ChildRecordGrid+ObjectRecordSize*5+AngleFollowRecord_OrientationPhase).w
    move.w  d2, (SevenForce_ChildRecordGrid+ObjectRecordSize*6+AngleFollowRecord_OrientationPhase).w
    move.w  d2, (SevenForce_ChildRecordGrid+ObjectRecordSize*7+AngleFollowRecord_OrientationPhase).w
    move.w  d2, (SevenForce_ChildRecordGrid+ObjectRecordSize*8+AngleFollowRecord_OrientationPhase).w
    rts
SevenForce_ChaseRetargetTween:
    bsr.w  SevenForce_CueSoundOnScriptPhase
    move.l  #0x1400, d1
    bsr.w  AngleFollowRecord_DecayX
    bsr.w  SevenForce_AdvanceTweenAndSpreadAngles
    move.w  SevenForce_TweenStep(a5), d0
    bne.w  SevenForce_ChaseRetargetTween_WaitForTweenLoop
    cmpi.l  #SevenForceSoldier_AngleTweenScript_Loop, SevenForce_TweenCursorOrTargetRow(a5)
    bne.w  SevenForce_ChaseRetargetTween_WaitForTweenLoop
    addq.w  #0x4, SevenForce_LifecyclePhaseOffset(a5)
    movea.l  #SevenForceSoldier_AngleTargets5, a0
    move.w  #0x1c, d3
    move.w  #0x8, d7
    move.w  d3, SevenForce_AngleOrSpawnTimer(a5)
    bsr.w  AngleTween_BeginNoCounter
    move.l  #-0x10000, recMotionY(a5)
    cmpi.w  #0xe0, recScreenX(a5)
    bmi.w  SevenForce_ChaseRetargetTween_SetPositiveBurstVelocity
    move.l  #-0x10000, recMotionX(a5)
    rts
SevenForce_ChaseRetargetTween_SetPositiveBurstVelocity:
    move.l  #0x10000, recMotionX(a5)
SevenForce_ChaseRetargetTween_WaitForTweenLoop:
    rts
SevenForce_ChaseRiseTween:
    move.l  recMotionY(a5), d0
    beq.w  SevenForce_ChaseRiseTween_AdvanceRiseVelocity
    addi.l  #0x100, d0
    move.l  d0, recMotionY(a5)
SevenForce_ChaseRiseTween_AdvanceRiseVelocity:
    bsr.w  SevenForce_SpreadAnglesToRecords
    subq.w  #0x1, SevenForce_AngleOrSpawnTimer(a5)
    bne.w  SevenForce_ChaseRiseTween_WaitForSpawnTimer
    addq.w  #0x4, SevenForce_LifecyclePhaseOffset(a5)
    movea.l  #SevenForceSoldier_AngleTargets6, a0
    move.w  #0xd, d3
    move.w  #0x8, d7
    move.w  d3, SevenForce_AngleOrSpawnTimer(a5)
    bra.w  AngleTween_BeginNoCounter
SevenForce_ChaseRiseTween_WaitForSpawnTimer:
    rts
SevenForce_ChaseRiseSpawnChildren:
    cmpi.w  #0x9, SevenForce_AngleOrSpawnTimer(a5)
    bpl.w  SevenForce_ChaseRiseSpawnChildren_AdvanceMainRise
    cmpi.w  #0x3, SevenForce_AngleOrSpawnTimer(a5)
    bmi.w  SevenForce_ChaseRiseSpawnChildren_AdvanceMainRise
    move.w  SceneFrameCounter.w, d0
    andi.w  #0x1, d0
    bne.w  SevenForce_ChaseRiseSpawnChildren_AdvanceMainRise
    movea.l  #ObjectPoolD400Start+0x180, a0
    jsr  FindFreeRecord_C980_FromA0.l
    bne.w  SevenForce_ChaseRiseSpawnChildren_AdvanceMainRise
    move.b  #0xd4, d0
    jsr  SoundCommandQueue_Enqueue.l
    move.w  SevenForce_SceneMode.w, d0
    bne.w  SevenForce_ChaseRiseSpawnChildren_SpawnHorizontalChild
    move.w  #ObjectSelector_DualOrbitLinkedRecords, recType(a0)
    move.w  (SevenForce_ChildRecordGrid+ObjectRecordSize*20+recScreenX).w, recScreenX(a0)
    move.w  (SevenForce_ChildRecordGrid+ObjectRecordSize*20+recScreenY).w, recScreenY(a0)
    btst  #0x0, RandomState_Byte1.w
    bne.w  SevenForce_ChaseRiseSpawnChildren_SetFasterDownwardChildVelocity
    move.l  #0x5000, recMotionY(a0)
    bra.w  SevenForce_ChaseRiseSpawnChildren_AdvanceMainRise
SevenForce_ChaseRiseSpawnChildren_SetFasterDownwardChildVelocity:
    move.l  #0xf000, recMotionY(a0)
    bra.w  SevenForce_ChaseRiseSpawnChildren_AdvanceMainRise
SevenForce_ChaseRiseSpawnChildren_SpawnHorizontalChild:
    move.w  #ObjectSelector_AnimatedLinkedBody, recType(a0)
    move.l  #-0x20000, recMotionY(a0)
    move.l  #0x60000, recMotionX(a0)
    move.w  (SevenForce_ChildRecordGrid+ObjectRecordSize*20+recScreenX).w, recScreenX(a0)
    move.w  (SevenForce_ChildRecordGrid+ObjectRecordSize*20+recScreenY).w, recScreenY(a0)
SevenForce_ChaseRiseSpawnChildren_AdvanceMainRise:
    addi.l  #0x2000, recMotionY(a5)
    cmpi.w  #0xf0, recScreenY(a5)
    bmi.w  SevenForce_ChaseRiseSpawnChildren_TickAndSpread
    moveq  #0, d0
    move.l  d0, recMotionY(a5)
    move.w  #0xf0, recScreenY(a5)
    move.w  #SevenForce_Phase_ChaseTargetSelection, SevenForce_LifecyclePhaseOffset(a5)
    move.l  #SevenForceSoldier_AngleTweenScript_Step1, SevenForce_TweenCursorOrTargetRow(a5)
    move.w  #0x0, SevenForce_TweenStep(a5)
SevenForce_ChaseRiseSpawnChildren_TickAndSpread:
    bra.w  SevenForce_TickSoldierTweenAndSpreadAngles
SevenForce_AdvanceTweenAndSpreadAngles:
    move.w  #0x8, d7
    bsr.w  AngleTweenScript_Advance
    bra.w  SevenForce_SpreadAnglesToRecords
SevenForce_SelectChasePhaseByTargetRange:
    subq.w  #0x1, SevenForce_SceneTimer.w
    bpl.w  SevenForce_SelectChasePhaseByTargetRange_KeepCurrentPhase
    bsr.w  SevenForce_ResetRankScaledChaseDelay
    cmpi.w  #0x100, recScreenY(a0)
    bmi.w  SevenForce_SelectChasePhaseByTargetRange_SelectLowTargetMode
    move.w  recScreenX(a0), d0
    sub.w  recScreenX(a5), d0
    bmi.w  SevenForce_SelectChasePhaseByTargetRange_KeepCurrentPhase
    cmpi.w  #0x60, d0
    bmi.w  SevenForce_SelectChasePhaseByTargetRange_AdvanceToCloseRangeTurn
    cmpi.w  #0xc0, d0
    bpl.w  SevenForce_SelectChasePhaseByTargetRange_BeginDirectChase
SevenForce_SelectChasePhaseByTargetRange_BeginTargetAim:
    move.l  a0, SevenForce_SceneTargetRecord.w
    move.w  #SevenForce_Phase_AimTarget, SevenForce_LifecyclePhaseOffset(a5)
    move.l  #AngleFollowLinkedOrientationF_ReverseTable, (SevenForce_ChildRecordGrid+ObjectRecordSize*8+AngleFollowRecord_MappingAddressTable).w
    move.w  (SevenForce_ChildRecordGrid+ObjectRecordSize*4+AngleFollowRecord_OrientationPhase).w, SevenForce_SceneAngle.w
    move.w  RandomState.w, d0
    andi.w  #0x3, d0
    move.w  d0, SevenForce_SceneRandomTimer.w
    move.w  RunningRank.w, d0
    eori.w  #RunningRank_Max, d0
    addq.w  #0x1, d0
    asl.w  #0x4, d0
    move.w  d0, SevenForce_SceneStepTimer.w
    move.w  d0, SevenForce_SceneMode.w
    rts
SevenForce_SelectChasePhaseByTargetRange_AdvanceToCloseRangeTurn:
    addq.w  #0x4, SevenForce_LifecyclePhaseOffset(a5)
    rts
SevenForce_SelectChasePhaseByTargetRange_SelectLowTargetMode:
    move.b  RandomState.w, d0
    andi.w  #0x3, d0
    beq.w  SevenForce_SelectChasePhaseByTargetRange_BeginTargetAim
    move.w  #0x0, SevenForce_SceneMode.w
    move.w  #SevenForce_Phase_ChaseRetargetTween, SevenForce_LifecyclePhaseOffset(a5)
    rts
SevenForce_SelectChasePhaseByTargetRange_BeginDirectChase:
    move.w  #0x1, SevenForce_SceneMode.w
    move.w  #SevenForce_Phase_ChaseRetargetTween, SevenForce_LifecyclePhaseOffset(a5)
SevenForce_SelectChasePhaseByTargetRange_KeepCurrentPhase:
    rts
/*
 * Step nine default angle slots and publish the Soldier's 28 child angles.
 * @input A5.l tween owner, signed WORD counter at +$4A
 * @trash A0 A1 D0 D1 D2 D7
 * @effect nonnegative counter decrements once; slots and fixed child angles
 * @note A negative entering counter returns before stepping or publishing. Zero
 *       becomes -1 but still steps on this call; deltas remain installed.
 *       Angles use each 8.8 slot's high byte, doubled to an even $000..$1FE
 *       table offset. No script advance, sound, allocation or hardware write.
 *       A5/SP preserved; CCR is path-dependent, not a completion result.
 */
SevenForce_TickSoldierTweenAndSpreadAngles:
    move.w  SevenForce_AngleOrSpawnTimer(a5), d0
    bmi.w  SevenForce_TickSoldierTweenAndSpreadAngles_TimerExpired
    subq.w  #0x1, SevenForce_AngleOrSpawnTimer(a5)
SevenForce_SpreadAnglesToRecords:
    move.w  #0x8, d7
    bsr.w  AngleTween_StepUnchecked
    move.w  #0x1fe, d7
    move.b  (AngleTweenSlots+AngleTweenSlotSize*0).w, d1
    asl.w  #0x1, d1
    and.w  d7, d1
    move.w  d1, d2
    addi.w  #0x20, d1
    and.w  d7, d1
    move.w  d1, (SevenForce_ChildRecordGrid+ObjectRecordSize*0+AngleFollowRecord_OrientationPhase).w
    subi.w  #0x1c, d2
    and.w  d7, d2
    move.w  d2, (SevenForce_ChildRecordGrid+ObjectRecordSize*2+AngleFollowRecord_OrientationPhase).w
    addi.w  #0x80, d2
    and.w  d7, d2
    move.w  d2, (SevenForce_ChildRecordGrid+ObjectRecordSize*3+AngleFollowRecord_OrientationPhase).w
    addi.w  #0xe0, d1
    and.w  d7, d1
    move.w  d1, (SevenForce_ChildRecordGrid+ObjectRecordSize*1+AngleFollowRecord_OrientationPhase).w
    move.b  (AngleTweenSlots+AngleTweenSlotSize*1).w, d1
    asl.w  #0x1, d1
    and.w  d7, d1
    move.w  d1, (SevenForce_ChildRecordGrid+ObjectRecordSize*4+AngleFollowRecord_OrientationPhase).w
    move.w  d1, (SevenForce_ChildRecordGrid+ObjectRecordSize*5+AngleFollowRecord_OrientationPhase).w
    move.w  d1, (SevenForce_ChildRecordGrid+ObjectRecordSize*6+AngleFollowRecord_OrientationPhase).w
    move.b  (AngleTweenSlots+AngleTweenSlotSize*2).w, d1
    asl.w  #0x1, d1
    and.w  d7, d1
    move.w  d1, (SevenForce_ChildRecordGrid+ObjectRecordSize*7+AngleFollowRecord_OrientationPhase).w
    move.w  d1, (SevenForce_ChildRecordGrid+ObjectRecordSize*8+AngleFollowRecord_OrientationPhase).w
    move.b  (AngleTweenSlots+AngleTweenSlotSize*3).w, d1
    asl.w  #0x1, d1
    and.w  d7, d1
    move.w  d1, (SevenForce_ChildRecordGrid+ObjectRecordSize*16+AngleFollowRecord_OrientationPhase).w
    move.w  d1, (SevenForce_ChildRecordGrid+ObjectRecordSize*17+AngleFollowRecord_OrientationPhase).w
    move.w  d1, (SevenForce_ChildRecordGrid+ObjectRecordSize*18+AngleFollowRecord_OrientationPhase).w
    move.b  (AngleTweenSlots+AngleTweenSlotSize*4).w, d1
    asl.w  #0x1, d1
    and.w  d7, d1
    move.w  d1, (SevenForce_ChildRecordGrid+ObjectRecordSize*19+AngleFollowRecord_OrientationPhase).w
    move.w  d1, (SevenForce_ChildRecordGrid+ObjectRecordSize*20+AngleFollowRecord_OrientationPhase).w
    move.b  (AngleTweenSlots+AngleTweenSlotSize*5).w, d1
    asl.w  #0x1, d1
    and.w  d7, d1
    move.w  d1, (SevenForce_ChildRecordGrid+ObjectRecordSize*9+AngleFollowRecord_OrientationPhase).w
    move.w  d1, (SevenForce_ChildRecordGrid+ObjectRecordSize*10+AngleFollowRecord_OrientationPhase).w
    move.w  d1, (SevenForce_ChildRecordGrid+ObjectRecordSize*11+AngleFollowRecord_OrientationPhase).w
    move.b  (AngleTweenSlots+AngleTweenSlotSize*6).w, d1
    asl.w  #0x1, d1
    and.w  d7, d1
    move.w  d1, (SevenForce_ChildRecordGrid+ObjectRecordSize*12+AngleFollowRecord_OrientationPhase).w
    move.w  d1, (SevenForce_ChildRecordGrid+ObjectRecordSize*13+AngleFollowRecord_OrientationPhase).w
    addi.w  #0x40, d1
    and.w  d7, d1
    move.w  d1, (SevenForce_ChildRecordGrid+ObjectRecordSize*14+AngleFollowRecord_OrientationPhase).w
    subi.w  #0x80, d1
    and.w  d7, d1
    move.w  d1, (SevenForce_ChildRecordGrid+ObjectRecordSize*15+AngleFollowRecord_OrientationPhase).w
    move.b  (AngleTweenSlots+AngleTweenSlotSize*7).w, d1
    asl.w  #0x1, d1
    and.w  d7, d1
    move.w  d1, (SevenForce_ChildRecordGrid+ObjectRecordSize*21+AngleFollowRecord_OrientationPhase).w
    move.w  d1, (SevenForce_ChildRecordGrid+ObjectRecordSize*22+AngleFollowRecord_OrientationPhase).w
    move.w  d1, (SevenForce_ChildRecordGrid+ObjectRecordSize*23+AngleFollowRecord_OrientationPhase).w
    move.b  (AngleTweenSlots+AngleTweenSlotSize*8).w, d1
    asl.w  #0x1, d1
    and.w  d7, d1
    move.w  d1, (SevenForce_ChildRecordGrid+ObjectRecordSize*24+AngleFollowRecord_OrientationPhase).w
    move.w  d1, (SevenForce_ChildRecordGrid+ObjectRecordSize*25+AngleFollowRecord_OrientationPhase).w
    addi.w  #0x40, d1
    and.w  d7, d1
    move.w  d1, (SevenForce_ChildRecordGrid+ObjectRecordSize*26+AngleFollowRecord_OrientationPhase).w
    subi.w  #0x80, d1
    and.w  d7, d1
    move.w  d1, (SevenForce_ChildRecordGrid+ObjectRecordSize*27+AngleFollowRecord_OrientationPhase).w
SevenForce_TickSoldierTweenAndSpreadAngles_TimerExpired:
    rts
SevenForce_CueSoundOnScriptPhase:
    cmpi.l  #SevenForceSoldier_AngleTweenScript_Step1, SevenForce_TweenCursorOrTargetRow(a5)
    bne.opt  SevenForce_CueSoundOnScriptPhase_CheckStep3Script
    cmpi.w  #0x4, SevenForce_TweenStep(a5)
    beq.opt  SevenForce_CueSoundOnScriptPhase_QueueCue
SevenForce_CueSoundOnScriptPhase_CheckStep3Script:
    cmpi.l  #SevenForceSoldier_AngleTweenScript_Step3, SevenForce_TweenCursorOrTargetRow(a5)
    bne.opt  SevenForce_CueSoundOnScriptPhase_NoCue
    cmpi.w  #0x4, SevenForce_TweenStep(a5)
    bne.opt  SevenForce_CueSoundOnScriptPhase_NoCue
SevenForce_CueSoundOnScriptPhase_QueueCue:
    move.b  #0xd0, d0
    jmp  SoundCommandQueue_Enqueue.l
SevenForce_CueSoundOnScriptPhase_NoCue:
    rts
SevenForce_TailsFormSetup:
    bsr.opt  SevenForce_BuildRecordsAndClearAngleBuffers
    move.w  #ObjectSelector_SevenForce, recType(a5)
    move.l  #0xf40cf40c, (SevenForce_ChildRecordGrid+ObjectRecordSize*14+recSecondaryBoundsLocalTop).w
    move.w  #0xa, (SevenForce_ChildRecordGrid+ObjectRecordSize*14+recDamage).w
    move.w  #0x100, SevenForce_AngleBaseOrMotionPhase(a5)
    move.w  #0x100, SevenForce_AnglePhase(a5)
    move.l  #SevenForceTails_AngleTweenScript, SevenForce_TweenCursorOrTargetRow(a5)
    move.w  #0x0, SevenForce_TweenStep(a5)
    move.b  #0xb2, d0
    jmp  SoundCommandQueue_Enqueue.l
SevenForce_BuildRecordsAndClearAngleBuffers:
    movea.l  #SevenForce_AngleFollowPaletteBlock+0x30, a4
    jsr  PaletteFadePair_LoadFromStream.l
    addq.w  #0x4, SevenForce_LifecyclePhaseOffset(a5)
    move.w  #0x9, d7
    movea.l  #SevenForceTails_Descriptors, a0
    movea.l  #SevenForceTails_RadiusLimits, a1
    movea.l  #SevenForceTails_RecordParameters, a2
    movea.l  a5, a4
    bsr.w  AngleFollowRecordBatch_InitializeDefaults
    move.w  #0x3, d7
    movea.l  #SevenForceTails_SecondaryDescriptors, a0
    movea.l  #SevenForceTails_SecondaryRadiusLimits, a1
    movea.l  #SevenForceTails_SecondaryRecordParameters, a2
    movea.l  #SevenForce_ChildRecordGrid+ObjectRecordSize*15, a4
    bsr.w  AngleFollowRecordBatch_InitializeDefaults
    movea.l  #AngleFollowInlineFrame_Tile270, a0
    movea.l  #AngleFollowInlineFrame_Tile260, a3
    move.w  #0x10, PackedSpriteHistory_BirthRadius.w
/*
 * Build three alternating pairs of history sprites in CD40..CF20, then clear
 * $64 bytes at each history base: 50 angle WORDs or 25 position LONGs.
 * @input A0.l inline tile/size/X-offset WORD triple for the first of each pair
 * @input A3.l matching inline WORD triple for the second of each pair
 * @output A0.l history angle base+$64
 * @output A1.l history Y base+$64
 * @output A2.l history X base+$64
 * @output A3.l restored input triple pointer
 * @output A4.l CF80, just past the six records
 * @output D0.l=0
 * @output D7.w=$FFFF, high word retained
 * @effect partial fixed-record births and three history buffers; no allocation
 * @note A3 advances and rewinds per pair; its final pointer is unchanged.
 *       Angle offsets are 6,14,22,30,38,46; position offsets 12,28,44,60,76,92.
 *       Radius comes from PackedSpriteHistory_BirthRadius, priorities alternate
 *       $18/$14. Phase, contact, vitality, motion and other unwritten fields
 *       survive. A5/SP preserved; final cleared-LONG store sets Z, clears N/V/C
 *       and leaves X unchanged, not an allocation result.
 */
SevenForce_BuildThreeHistorySpritePairs:
    moveq  #0, d0
    move.w  #0x2, d7
    movea.w  #0x6, a1
    movea.w  #0xc, a2
    movea.l  #SevenForce_ChildRecordGrid+ObjectRecordSize*9, a4
SevenForce_BuildHistorySpritePairs_Loop:
    move.w  (a0)+, recTileAttributes(a4)
    ori.w  #VDP_TilePalette3, recTileAttributes(a4)
    move.w  (a0)+, recSingleSpriteSizeAndLink(a4)
    move.w  (a0)+, recSingleSpriteXOffset(a4)
    suba.w  #0x6, a0
    move.w  a1, PackedSpriteHistoryRecord_AngleOffset(a4)
    move.w  a2, PackedSpriteHistoryRecord_PositionOffset(a4)
    move.w  PackedSpriteHistory_BirthRadius.w, PackedSpriteHistoryRecord_Radius(a4)
    move.b  #0x18, recRenderPriorityBucket(a4)
    move.w  #ObjectSelector_PackedSpriteHistoryRecord, recType(a4)
    move.w  #RecControl_RenderMoving|1<<RecRenderPosition_SuppressShakeBit, recRenderState(a4)
    lea.l  PackedSpriteHistory_AngleRecordStride(a1), a1
    lea.l  PackedSpriteHistory_PositionRecordStride(a2), a2
    lea.l  ObjectRecordSize(a4), a4
    move.w  (a3)+, recTileAttributes(a4)
    ori.w  #VDP_TilePalette3, recTileAttributes(a4)
    move.w  (a3)+, recSingleSpriteSizeAndLink(a4)
    move.w  (a3)+, recSingleSpriteXOffset(a4)
    suba.w  #0x6, a3
    move.w  a1, PackedSpriteHistoryRecord_AngleOffset(a4)
    move.w  a2, PackedSpriteHistoryRecord_PositionOffset(a4)
    move.w  PackedSpriteHistory_BirthRadius.w, PackedSpriteHistoryRecord_Radius(a4)
    move.b  #0x14, recRenderPriorityBucket(a4)
    move.w  #ObjectSelector_PackedSpriteHistoryRecord, recType(a4)
    move.w  #RecControl_RenderMoving|1<<RecRenderPosition_SuppressShakeBit, recRenderState(a4)
    lea.l  PackedSpriteHistory_AngleRecordStride(a1), a1
    lea.l  PackedSpriteHistory_PositionRecordStride(a2), a2
    lea.l  ObjectRecordSize(a4), a4
    dbra  d7, SevenForce_BuildHistorySpritePairs_Loop
    movea.l  #PackedSpriteHistory_Angles, a0
    movea.l  #PackedSpriteHistory_YPositions, a1
    movea.l  #PackedSpriteHistory_XPositions, a2
    move.w  #0x18, d7
SevenForce_ClearAngleBuffers_Loop:
    move.l  d0, (a0)+
    move.l  d0, (a1)+
    move.l  d0, (a2)+
    dbra  d7, SevenForce_ClearAngleBuffers_Loop
    rts
SevenForce_ChasePatternTween:
    bsr.w  SevenForce_AdvanceThreeSlotTweenAndSpreadAngles
    move.w  SevenForce_AnglePhase(a5), d0
    bne.opt  SevenForce_ChasePatternTween_WaitForAnglePhase
    jsr  PickTargetPlayerByFrameBit.l
    move.l  a0, SevenForce_SceneTargetRecord.w
    moveq  #0, d0
    move.w  #SevenForce_Phase_ChasePatternTweenAdvance, SevenForce_LifecyclePhaseOffset(a5)
    movea.l  #SevenForce_ChaseDelayByDifficultySetting, a0
    move.w  DifficultySetting.w, d0
    move.w  (a0, d0.w), SevenForce_SceneTimer.w
    bsr.w  AngleFollowRecord_SetE020RenderAttributes
    move.b  #(1<<CollisionList2Bit|1<<CollisionList3Bit), recCollisionMembership(a5)
    move.w  #0x8, recDamage(a5)
    move.l  #RecBounds(-24, 24, -24, 24), recSecondaryBoundsLocalTop(a5)
    rts
SevenForce_ChasePatternTween_WaitForAnglePhase:
    subq.w  #0x4, SevenForce_AnglePhase(a5)
    rts

/*
 * Indexed by DifficultySetting, the difficulty setting.
 */
SevenForce_ChaseDelayByDifficultySetting:
    .2byte  0x0200,0x0100,0x00C0,0x00B8

SevenForce_ChasePatternTarget:
    jsr  PickTargetPlayerByFrameBit.l
    move.l  a0, SevenForce_SceneTargetRecord.w
    bsr.w  SevenForce_AccelerateByHorizontalBand
    bsr.w  SevenForce_StepSceneAngleAwayFromCentre
    move.w  SevenForce_SceneTimer.w, d0
    bmi.opt  SevenForce_ChasePatternTarget_SelectNextChasePhase
    subq.w  #0x1, SevenForce_SceneTimer.w
    bra.opt  SevenForce_AccelerateTowardTarget
SevenForce_ChasePatternTarget_SelectNextChasePhase:
    move.w  #0x100, SevenForce_SceneTimer.w
    movea.l  SevenForce_SceneTargetRecord.w, a0
    cmpi.w  #0x130, recScreenY(a0)
    bpl.opt  SevenForce_ChasePatternTarget_ChooseDirectChase
    btst  #0x0, RandomState_Byte1.w
    bne.opt  SevenForce_ChasePatternTarget_ChooseDirectChase
    move.w  #SevenForce_Phase_ChasePatternRecovery, SevenForce_LifecyclePhaseOffset(a5)
    bra.opt  SevenForce_AccelerateTowardTarget
SevenForce_ChasePatternTarget_ChooseDirectChase:
    move.w  #SevenForce_Phase_ChasePatternDirectApproach, SevenForce_LifecyclePhaseOffset(a5)
SevenForce_AccelerateTowardTarget:
    move.l  #0x20000, d0
    move.l  #0x2000, d1
    movea.l  SevenForce_SceneTargetRecord.w, a0
    move.w  recScreenY(a0), d3
    addi.w  #0x20, d3
    cmpi.w  #0xb8, recScreenY(a5)
    bmi.opt  SevenForce_AccelerateTowardTarget_AccelerateY
    cmpi.w  #0x110, recScreenY(a5)
    bpl.opt  SevenForce_AccelerateTowardTarget_DecelerateY
    cmp.w  recScreenY(a5), d3
    bpl.opt  SevenForce_AccelerateTowardTarget_AccelerateY
    bra.opt  SevenForce_AccelerateTowardTarget_DecelerateY
SevenForce_ChasePatternAngleSweep:
    bsr.w  SevenForce_AccelerateByHorizontalBand
    bsr.w  SevenForce_SweepAngleWithRandomTurns
    move.w  SevenForce_SceneTimer.w, d0
    bmi.opt  SevenForce_ChasePatternAngleSweep_BeginAngleSweep
    subq.w  #0x1, SevenForce_SceneTimer.w
    bra.opt  SevenForce_ChasePatternAngleSweep_ApplyVerticalAcceleration
SevenForce_ChasePatternAngleSweep_BeginAngleSweep:
    move.w  SevenForce_SceneAngle.w, d0
    bne.opt  SevenForce_ChasePatternAngleSweep_ApplyVerticalAcceleration
    move.w  #0x100, SevenForce_SceneTimer.w
    addq.w  #0x4, SevenForce_LifecyclePhaseOffset(a5)
    move.w  #0x0, SevenForce_SceneSpawnTimer.w
    move.w  RandomState.w, d0
    andi.w  #0x1, d0
    move.w  d0, SevenForce_SceneDirection.w
SevenForce_ChasePatternAngleSweep_ApplyVerticalAcceleration:
    move.l  #0x20000, d0
    move.l  #0x2000, d1
    move.w  RandomState.w, d2
    cmpi.w  #0xc0, recScreenY(a5)
    bmi.opt  SevenForce_AccelerateTowardTarget_AccelerateY
    cmpi.w  #0x100, recScreenY(a5)
    bpl.opt  SevenForce_AccelerateTowardTarget_DecelerateY
    andi.w  #0x8, d2
    bne.opt  SevenForce_AccelerateTowardTarget_AccelerateY
SevenForce_AccelerateTowardTarget_DecelerateY:
    bsr.w  AngleFollowRecord_AccelerateYToLimitNegative
    bra.opt  SevenForce_AccelerateTowardTarget_AdvanceTween
SevenForce_AccelerateTowardTarget_AccelerateY:
    bsr.w  AngleFollowRecord_AccelerateYToLimit
SevenForce_AccelerateTowardTarget_AdvanceTween:
    bsr.w  SevenForce_AdvanceThreeSlotTweenAndSpreadAngles
    rts
SevenForce_ChasePatternTweenAdvance:
    move.w  SevenForce_TweenStep(a5), d0
    bne.w  SevenForce_AdvanceThreeSlotTweenAndSpreadAngles
    cmpi.l  #SevenForceTails_AngleTweenScript_Step1, SevenForce_TweenCursorOrTargetRow(a5)
    bne.w  SevenForce_AdvanceThreeSlotTweenAndSpreadAngles
    addq.w  #0x4, SevenForce_LifecyclePhaseOffset(a5)
    move.w  #0x60, SevenForce_SceneRandomTimer.w
    movea.l  #SevenForceTails_AngleTargets1, a0
    move.w  #0x30, d3
    move.w  #0x2, d7
    move.w  d3, SevenForce_AngleOrSpawnTimer(a5)
    bra.w  AngleTween_BeginNoCounter
SevenForce_ChasePatternAngleRise:
    move.l  #0x1000, d1
    bsr.w  AngleFollowRecord_DecayX
    move.l  #0x2000, d1
    bsr.w  AngleFollowRecord_DecayY
    move.w  SevenForce_AnglePhase(a5), d0
    addq.w  #0x2, d0
    andi.w  #TrigWave_OffsetMask, d0
    move.w  d0, SevenForce_AnglePhase(a5)
    cmpi.w  #0x60, d0
    bmi.opt  SevenForce_ChasePatternAngleRise_ContinuePhase
    addq.w  #0x4, SevenForce_LifecyclePhaseOffset(a5)
    movea.l  #SevenForceTails_AngleTargets0, a0
    move.w  #0x10, d3
    move.w  #0x2, d7
    move.w  d3, SevenForce_AngleOrSpawnTimer(a5)
    bra.w  AngleTween_BeginNoCounter
SevenForce_ChasePatternAngleRise_ContinuePhase:
    bra.w  SevenForce_TickTailsTweenAndSpreadAngles
SevenForce_ChasePatternAngleRotate:
    move.w  SevenForce_AnglePhase(a5), d0
    subq.w  #0x8, d0
    andi.w  #TrigWave_Mask8, d0
    move.w  d0, SevenForce_AnglePhase(a5)
    bne.opt  SevenForce_ChasePatternAngleRotate_ContinueRotation
    addq.w  #0x4, SevenForce_LifecyclePhaseOffset(a5)
    move.b  #0x10, (SevenForce_ChildRecordGrid+ObjectRecordSize*14+recCollisionMembership).w
SevenForce_ChasePatternAngleRotate_ContinueRotation:
    bsr.w  SevenForce_SetVelocityFromAngleShort
    bra.w  SevenForce_TickTailsTweenAndSpreadAngles
SevenForce_ChasePatternSpawnWindows:
    bsr.w  SevenForce_SpawnAttributeVariantSpriteOnSchedule
    bsr.w  SevenForce_SetVelocityFromAngleShort
    move.w  #0x1fe, d7
    move.w  SevenForce_SceneSpawnTimer.w, d0
    bne.opt  SevenForce_ChasePatternSpawnWindows_CheckSpawnWindowOne
    cmpi.w  #0xb8, recScreenY(a5)
    bpl.opt  SevenForce_ChasePatternSpawnWindows_PrimeFirstSpawnWindow
    addq.w  #0x1, SevenForce_SceneSpawnTimer.w
SevenForce_ChasePatternSpawnWindows_PrimeFirstSpawnWindow:
    move.w  SevenForce_AnglePhase(a5), d0
    beq.w  SevenForce_AdvanceThreeSlotTweenAndSpreadAngles
    bne.w  SevenForce_ChasePatternSpawnWindows_AdvanceAnglePhase
SevenForce_ChasePatternSpawnWindows_CheckSpawnWindowOne:
    cmpi.w  #0x1, d0
    bne.opt  SevenForce_ChasePatternSpawnWindows_CheckSpawnWindowTwo
    cmpi.w  #0xe0, recScreenX(a5)
    bpl.opt  SevenForce_ChasePatternSpawnWindows_PrimeSecondSpawnWindow
    addq.w  #0x1, SevenForce_SceneSpawnTimer.w
SevenForce_ChasePatternSpawnWindows_PrimeSecondSpawnWindow:
    move.w  SevenForce_AnglePhase(a5), d0
    cmpi.w  #0x80, d0
    beq.w  SevenForce_AdvanceThreeSlotTweenAndSpreadAngles
    bne.opt  SevenForce_ChasePatternSpawnWindows_AdvanceAnglePhase
SevenForce_ChasePatternSpawnWindows_CheckSpawnWindowTwo:
    cmpi.w  #0x2, d0
    bne.opt  SevenForce_ChasePatternSpawnWindows_CheckSpawnWindowThree
    cmpi.w  #0x130, recScreenY(a5)
    bmi.opt  SevenForce_ChasePatternSpawnWindows_PrimeThirdSpawnWindow
    addq.w  #0x1, SevenForce_SceneSpawnTimer.w
SevenForce_ChasePatternSpawnWindows_PrimeThirdSpawnWindow:
    move.w  SevenForce_AnglePhase(a5), d0
    cmpi.w  #0x100, d0
    beq.w  SevenForce_AdvanceThreeSlotTweenAndSpreadAngles
    bne.opt  SevenForce_ChasePatternSpawnWindows_AdvanceAnglePhase
SevenForce_ChasePatternSpawnWindows_CheckSpawnWindowThree:
    cmpi.w  #0x3, d0
    bne.opt  SevenForce_ChasePatternSpawnWindows_ReturnToChaseAtLowHeight
    cmpi.w  #0x160, recScreenX(a5)
    bmi.opt  SevenForce_ChasePatternSpawnWindows_CheckFourthSpawnAngle
    subq.w  #0x1, SevenForce_SceneDirection.w
    bpl.opt  SevenForce_ChasePatternSpawnWindows_HoldFourthSpawnDirection
    addq.w  #0x1, SevenForce_SceneSpawnTimer.w
    bra.opt  SevenForce_ChasePatternSpawnWindows_CheckFourthSpawnAngle
SevenForce_ChasePatternSpawnWindows_HoldFourthSpawnDirection:
    move.w  #0x0, SevenForce_SceneSpawnTimer.w
SevenForce_ChasePatternSpawnWindows_CheckFourthSpawnAngle:
    move.w  SevenForce_AnglePhase(a5), d0
    cmpi.w  #0x180, d0
    beq.w  SevenForce_AdvanceThreeSlotTweenAndSpreadAngles
    bne.opt  SevenForce_ChasePatternSpawnWindows_AdvanceAnglePhase
SevenForce_ChasePatternSpawnWindows_ReturnToChaseAtLowHeight:
    cmpi.w  #0xc0, recScreenY(a5)
    bpl.opt  SevenForce_ChasePatternSpawnWindows_CheckFinalAnglePhase
    move.w  #SevenForce_Phase_ChasePatternTarget, SevenForce_LifecyclePhaseOffset(a5)
SevenForce_ChasePatternSpawnWindows_CheckFinalAnglePhase:
    move.w  SevenForce_AnglePhase(a5), d0
    beq.w  SevenForce_AdvanceThreeSlotTweenAndSpreadAngles
SevenForce_ChasePatternSpawnWindows_AdvanceAnglePhase:
    addi.w  #0x8, d0
    and.w  d7, d0
    move.w  d0, SevenForce_AnglePhase(a5)
    bra.w  SevenForce_AdvanceThreeSlotTweenAndSpreadAngles
SevenForce_ChasePatternRecovery:
    move.l  #0x4000, d1
    bsr.w  AngleFollowRecord_DecayX
    move.l  #0x2000, d1
    bsr.w  AngleFollowRecord_DecayY
    move.w  SevenForce_TweenStep(a5), d0
    bne.w  SevenForce_AdvanceThreeSlotTweenAndSpreadAngles
    cmpi.l  #SevenForceTails_AngleTweenScript_Loop, SevenForce_TweenCursorOrTargetRow(a5)
    bne.w  SevenForce_AdvanceThreeSlotTweenAndSpreadAngles
    addq.w  #0x4, SevenForce_LifecyclePhaseOffset(a5)
    movea.l  #SevenForceTails_AngleTargets0, a0
    move.w  #0x30, d3
    move.w  #0x2, d7
    move.w  d3, SevenForce_AngleOrSpawnTimer(a5)
    bra.w  AngleTween_BeginNoCounter
SevenForce_ChasePatternAimTransition:
    move.w  SevenForce_SceneAngleTarget.w, d0
    beq.opt  SevenForce_ChasePatternAimTransition_LowerSceneAngleTarget
    cmpi.w  #0x190, d0
    bpl.opt  SevenForce_ChasePatternAimTransition_LowerSceneAngleTarget
    move.w  #0x18c, SevenForce_SceneAngleTarget.w
SevenForce_ChasePatternAimTransition_DecayAndAdvancePhase:
    move.l  #0x1000, d1
    bsr.w  AngleFollowRecord_DecayX
    move.l  #0x2000, d1
    bsr.w  AngleFollowRecord_DecayY
    move.w  SevenForce_AnglePhase(a5), d0
    subq.w  #0x2, d0
    andi.w  #TrigWave_OffsetMask, d0
    move.w  d0, SevenForce_AnglePhase(a5)
    cmpi.w  #0x1a0, d0
    bpl.opt  SevenForce_ChasePatternAimTransition_HoldPhaseBeforeTween
    move.w  #0x40, SevenForce_SceneHoldTimer.w
    addq.w  #0x4, SevenForce_LifecyclePhaseOffset(a5)
    movea.l  #SevenForceTails_AngleTargets2, a0
    move.w  #0x10, d3
    move.w  #0x2, d7
    move.w  d3, SevenForce_AngleOrSpawnTimer(a5)
    bra.w  AngleTween_BeginNoCounter
SevenForce_ChasePatternAimTransition_HoldPhaseBeforeTween:
    bra.w  SevenForce_TickTailsTweenAndSpreadAngles
SevenForce_ChasePatternAimTransition_LowerSceneAngleTarget:
    subq.w  #0x4, SevenForce_SceneAngleTarget.w
    bra.opt  SevenForce_ChasePatternAimTransition_DecayAndAdvancePhase
SevenForce_ChasePatternLateralBurst:
    cmpi.w  #0x1e8, SevenForce_SceneAngle.w
    beq.opt  SevenForce_ChasePatternLateralBurst_ThrottleHorizontalBurst
    subi.w  #0x2, SevenForce_SceneAngle.w
    andi.w  #TrigWave_OffsetMask, SevenForce_SceneAngle.w
SevenForce_ChasePatternLateralBurst_ThrottleHorizontalBurst:
    move.w  #0x18c, SevenForce_SceneAngleTarget.w
    bsr.w  SevenForce_SpawnAttributeVariantSpriteAlongAngle
    move.l  #0x4000, d1
    bsr.w  AngleFollowRecord_DecayX
    move.w  SceneFrameCounter.w, d0
    andi.w  #0xf, d0
    bne.opt  SevenForce_ChasePatternLateralBurst_ClampHorizontalBurst
    move.l  #0x40000, recMotionX(a5)
SevenForce_ChasePatternLateralBurst_ClampHorizontalBurst:
    cmpi.w  #0x170, recScreenX(a5)
    bmi.opt  SevenForce_ChasePatternLateralBurst_AdvanceBurstPhase
    move.l  #-0x30000, recMotionX(a5)
    move.w  #0x170, recScreenX(a5)
SevenForce_ChasePatternLateralBurst_AdvanceBurstPhase:
    move.w  SevenForce_AnglePhase(a5), d0
    beq.opt  SevenForce_ChasePatternLateralBurst_SelectNextChasePattern
    addq.w  #0x8, d0
    andi.w  #TrigWave_Mask8, d0
    move.w  d0, SevenForce_AnglePhase(a5)
SevenForce_ChasePatternLateralBurst_SelectNextChasePattern:
    move.w  SevenForce_SceneHoldTimer.w, d1
    bpl.opt  SevenForce_ChasePatternLateralBurst_ContinueHoldingPosition
    move.l  #-0x10000, recMotionX(a5)
    move.w  RandomState.w, d0
    andi.w  #0x3, d0
    bne.opt  SevenForce_ChasePatternLateralBurst_RestartChaseWithDelay
    move.w  #SevenForce_Phase_ChasePatternAngleSweep, SevenForce_LifecyclePhaseOffset(a5)
    bra.w  SevenForce_TickTailsTweenAndSpreadAngles
SevenForce_ChasePatternLateralBurst_RestartChaseWithDelay:
    move.w  #SevenForce_Phase_ChasePatternTarget, SevenForce_LifecyclePhaseOffset(a5)
    bsr.w  SevenForce_ResetRankScaledChaseDelay
SevenForce_ChasePatternLateralBurst_ContinueHoldingPosition:
    bra.w  SevenForce_TickTailsTweenAndSpreadAngles
SevenForce_ChasePatternDirectApproach:
    bsr.w  SevenForce_AccelerateTowardTarget
    move.l  #0x10000, d0
    move.l  #0x1000, d1
    cmpi.w  #0x100, recScreenX(a5)
    bpl.w  AngleFollowRecord_AccelerateXToLimitNegative
    addq.w  #0x4, SevenForce_LifecyclePhaseOffset(a5)
    rts
SevenForce_ChasePatternRecoveryAt0C0:
    bra.w  SevenForce_ChasePatternRecovery
SevenForce_ChasePatternSecondaryAim:
    move.l  #0x1000, d1
    bsr.w  AngleFollowRecord_DecayX
    move.l  #0x2000, d1
    bsr.w  AngleFollowRecord_DecayY
    move.w  SevenForce_AnglePhase(a5), d0
    addq.w  #0x2, d0
    andi.w  #TrigWave_OffsetMask, d0
    move.w  d0, SevenForce_AnglePhase(a5)
    cmpi.w  #0x60, d0
    bmi.opt  SevenForce_ChasePatternSecondaryAim_ContinuePhase
    move.w  #0x1, SevenForce_SceneMode.w
    move.w  RandomState.w, d0
    andi.w  #0x1, d0
    move.w  d0, SevenForce_SceneStepTimer.w
    addq.w  #0x4, SevenForce_LifecyclePhaseOffset(a5)
    movea.l  #SevenForceTails_AngleTargets2, a0
    move.w  #0x8, d3
    move.w  #0x2, d7
    move.w  d3, SevenForce_AngleOrSpawnTimer(a5)
    bsr.w  AngleTween_BeginNoCounter
    move.b  #0xb7, d0
    jmp  SoundCommandQueue_Enqueue.l
SevenForce_ChasePatternSecondaryAim_ContinuePhase:
    bra.w  SevenForce_TickTailsTweenAndSpreadAngles
SevenForce_ChasePatternOrbitSpawn:
    move.w  SceneFrameCounter.w, d0
    andi.w  #0x1, d0
    bne.opt  SevenForce_ChasePatternOrbitSpawn_AdvanceSpawnOrbit
    movea.l  #ObjectPoolD400Start+0x180, a0
    jsr  FindFreeRecord_C980_FromA0.l
    bne.opt  SevenForce_ChasePatternOrbitSpawn_AdvanceSpawnOrbit
    move.w  #ObjectSelector_DirectSpriteFlickerLifetime, recType(a0)
    move.w  (SevenForce_ChildRecordGrid+ObjectRecordSize*14+recScreenX).w, recScreenX(a0)
    move.w  (SevenForce_ChildRecordGrid+ObjectRecordSize*14+recScreenY).w, recScreenY(a0)
    move.w  #0x20, DirectSpriteFlickerLifetime_LifetimeTimer(a0)
    move.w  #0x1, DirectSpriteFlickerLifetime_FrameFlickerMask(a0)
SevenForce_ChasePatternOrbitSpawn_AdvanceSpawnOrbit:
    move.l  #0x3000, d1
    bsr.w  AngleFollowRecord_DecayX
    move.l  #0x2000, d1
    bsr.w  AngleFollowRecord_DecayY
    move.w  SevenForce_AnglePhase(a5), d0
    subi.w  #0x10, d0
    andi.w  #TrigWave_Mask16, d0
    move.w  d0, SevenForce_AnglePhase(a5)
    cmpi.w  #0x1c0, d0
    bne.opt  SevenForce_ChasePatternOrbitSpawn_AdvanceSceneMode
    subq.w  #0x1, SevenForce_SceneMode.w
    bpl.opt  SevenForce_ChasePatternOrbitSpawn_AdvanceSceneMode
    addq.w  #0x4, SevenForce_LifecyclePhaseOffset(a5)
    move.l  #0x40000, recMotionX(a5)
SevenForce_ChasePatternOrbitSpawn_AdvanceSceneMode:
    bra.w  SevenForce_TickTailsTweenAndSpreadAngles
SevenForce_ChasePatternOrbitLoop:
    move.l  #0x3000, d1
    bsr.w  AngleFollowRecord_DecayX
    move.l  #0x2000, d1
    bsr.w  AngleFollowRecord_DecayY
    move.w  SevenForce_AnglePhase(a5), d0
    addq.w  #0x2, d0
    andi.w  #TrigWave_OffsetMask, d0
    move.w  d0, SevenForce_AnglePhase(a5)
    bne.opt  SevenForce_ChasePatternOrbitLoop_ContinueOrbitUntilPhaseWrap
    subq.w  #0x1, SevenForce_SceneStepTimer.w
    bpl.opt  SevenForce_ChasePatternOrbitLoop_BeginSecondarySpawnSequence
    move.w  RandomState.w, d0
    andi.w  #0x3, d0
    bne.opt  SevenForce_ChasePatternOrbitLoop_RestartChaseAfterCycle
    move.w  #SevenForce_Phase_ChasePatternAngleSweep, SevenForce_LifecyclePhaseOffset(a5)
    bra.w  SevenForce_TickTailsTweenAndSpreadAngles
SevenForce_ChasePatternOrbitLoop_RestartChaseAfterCycle:
    move.w  #SevenForce_Phase_ChasePatternTarget, SevenForce_LifecyclePhaseOffset(a5)
    bsr.w  SevenForce_ResetRankScaledChaseDelay
SevenForce_ChasePatternOrbitLoop_ContinueOrbitUntilPhaseWrap:
    bra.w  SevenForce_TickTailsTweenAndSpreadAngles
SevenForce_ChasePatternOrbitLoop_BeginSecondarySpawnSequence:
    move.w  #SevenForce_Phase_ChasePatternOrbitSpawn, SevenForce_LifecyclePhaseOffset(a5)
    move.w  #0x1, SevenForce_SceneMode.w
    bsr.w  SevenForce_TickTailsTweenAndSpreadAngles
    move.b  #0xb7, d0
    jmp  SoundCommandQueue_Enqueue.l

SevenForce_AccelerateByHorizontalBand:
    move.l  #0x10000, d0
    move.l  #0x1000, d1
    move.w  RandomState.w, d2
    cmpi.w  #0x168, recScreenX(a5)
    bpl.opt  SevenForce_AccelerateByHorizontalBand_AccelerateNegativeX
    cmpi.w  #0x130, recScreenX(a5)
    bmi.opt  SevenForce_AccelerateByHorizontalBand_AcceleratePositiveX
    andi.w  #0x2, d2
    bne.opt  SevenForce_AccelerateByHorizontalBand_AcceleratePositiveX
SevenForce_AccelerateByHorizontalBand_AccelerateNegativeX:
    bra.w  AngleFollowRecord_AccelerateXToLimitNegative
SevenForce_AccelerateByHorizontalBand_AcceleratePositiveX:
    bra.w  AngleFollowRecord_AccelerateXToLimit
SevenForce_SpawnAttributeVariantSpriteOnSchedule:
    move.w  RunningRank.w, d1
    cmpi.w  #RunningRank_Level4, d1
    bmi.w  SevenForce_SpawnAttributeVariantSprite_NoSpawn
    move.w  SevenForce_SceneRandomTimer.w, d0
    bne.w  SevenForce_SpawnAttributeVariantSpriteOnSchedule_ApplyRandomDelay
    move.w  SevenForce_SceneAngleTarget.w, d0
    beq.w  SevenForce_SpawnAttributeVariantSpriteOnSchedule_DecayAngleTarget
    cmpi.w  #0x190, d0
    bpl.w  SevenForce_SpawnAttributeVariantSpriteOnSchedule_DecayAngleTarget
    move.w  #0x18c, SevenForce_SceneAngleTarget.w
SevenForce_SpawnAttributeVariantSpriteAlongAngle:
    move.w  SceneFrameCounter.w, d0
    andi.w  #0x1, d0
    bne.w  SevenForce_SpawnAttributeVariantSprite_NoSpawn
    subq.w  #0x1, SevenForce_SceneHoldTimer.w
    bpl.opt  SevenForce_SpawnAttributeVariantSpriteAlongAngle_AttemptSpawnRecord
    move.w  #0x100, SevenForce_SceneRandomTimer.w
SevenForce_SpawnAttributeVariantSpriteAlongAngle_AttemptSpawnRecord:
    movea.l  #ObjectPoolD400Start+0x180, a0
    jsr  FindFreeRecord_C980_FromA0.l
    bne.opt  SevenForce_SpawnAttributeVariantSprite_NoSpawn
    move.w  #ObjectSelector_AttributeVariantSprite, recType(a0)
    move.w  (SevenForce_ChildRecordGrid+ObjectRecordSize*7+recScreenX).w, recScreenX(a0)
    move.w  (SevenForce_ChildRecordGrid+ObjectRecordSize*7+recScreenY).w, recScreenY(a0)
    cmpi.w  #SevenForce_Phase_ChasePatternLateralBurst, SevenForce_LifecyclePhaseOffset(a5)
    bne.opt  SevenForce_SpawnAttributeVariantSpriteAlongAngle_ComputeSpawnVelocity
    addi.w  #0x8, recScreenY(a0)
SevenForce_SpawnAttributeVariantSpriteAlongAngle_ComputeSpawnVelocity:
    move.w  RandomState.w, d0
    andi.w  #0x1e, d0
    add.w  SevenForce_AnglePhase(a5), d0
    subi.w  #0x20, d0
    andi.w  #TrigWave_OffsetMask, d0
    move.w  d0, d1
    add.w  SevenForce_AngleBaseOrMotionPhase(a5), d1
    andi.w  #TrigWave_OffsetMask, d1
    movea.l  #SineTable, a1
    movea.l  #CosineTable, a2
    move.w  (a1, d0.w), d0
    move.w  (a2, d1.w), d1
    ext.l  d0
    ext.l  d1
    asl.l  #0x5, d0
    asl.l  #0x5, d1
    move.l  d0, recMotionY(a0)
    move.l  d1, recMotionX(a0)
    move.b  #0xb6, d0
    jmp  SoundCommandQueue_Enqueue.l
SevenForce_SpawnAttributeVariantSprite_NoSpawn:
    rts
SevenForce_SpawnAttributeVariantSpriteOnSchedule_ApplyRandomDelay:
    subq.w  #0x1, SevenForce_SceneRandomTimer.w
    subq.w  #0x8, d1
    movea.l  #SevenForce_TailsSpawnDelayByUpperRank, a0
    move.w  (a0, d1.w), d1
    move.w  d1, SevenForce_SceneHoldTimer.w
    rts
SevenForce_SpawnAttributeVariantSpriteOnSchedule_DecayAngleTarget:
    subq.w  #0x4, SevenForce_SceneAngleTarget.w
    rts

/*
 * Indexed by RunningRank - 8, so only the four hardest settings reach it.
 */
SevenForce_TailsSpawnDelayByUpperRank:
    .2byte  0x0020,0x0040,0x0100,0x1000

SevenForce_SetVelocityFromAngleShort:
    move.w  SevenForce_AnglePhase(a5), d0
    subi.w  #0x80, d0
    andi.w  #TrigWave_OffsetMask, d0
    move.w  d0, d1
    add.w  SevenForce_AngleBaseOrMotionPhase(a5), d1
    andi.w  #TrigWave_OffsetMask, d1
    movea.l  #SineTable, a0
    movea.l  #CosineTable, a1
    move.w  (a0, d0.w), d2
    move.w  (a1, d1.w), d3
    ext.l  d2
    ext.l  d3
    asl.l  #0x3, d2
    asl.l  #0x3, d3
    move.l  d2, recMotionY(a5)
    move.l  d3, recMotionX(a5)
    rts
SevenForce_SweepAngleWithRandomTurns:
    move.w  SevenForce_SceneAngle.w, d1
    move.w  RandomState.w, d2
    subq.w  #0x2, SevenForce_SceneSpawnTimer.w
    move.w  SevenForce_SceneSpawnTimer.w, d0
    bpl.opt  SevenForce_SweepAngleWithRandomTurns_SelectPositiveSweep
    andi.w  #0x3f, d2
    addi.w  #0x18, d2
    move.w  d2, SevenForce_SceneSpawnTimer.w
    andi.w  #0x1, d0
    bne.opt  SevenForce_SweepAngleWithRandomTurns_SelectNegativeSweep
SevenForce_SweepAngleWithRandomTurns_SelectPositiveSweep:
    andi.w  #0x1, d0
    bne.opt  SevenForce_SweepAngleWithRandomTurns_CheckNegativeWindow
    cmpi.w  #0x100, d1
    bpl.opt  SevenForce_SweepAngleWithRandomTurns_AdvancePositiveSweep
    cmpi.w  #0x20, d1
    bmi.opt  SevenForce_SweepAngleWithRandomTurns_AdvancePositiveSweep
    move.w  #0x41, SevenForce_SceneSpawnTimer.w
    bra.opt  SevenForce_SweepAngleWithRandomTurns_SelectNegativeSweep
SevenForce_SweepAngleWithRandomTurns_AdvancePositiveSweep:
    addq.w  #0x2, d1
    andi.w  #TrigWave_OffsetMask, d1
    move.w  d1, SevenForce_SceneAngle.w
    rts
SevenForce_SweepAngleWithRandomTurns_CheckNegativeWindow:
    cmpi.w  #0x100, d1
    bmi.opt  SevenForce_SweepAngleWithRandomTurns_SelectNegativeSweep
    cmpi.w  #0x1e0, d1
    bpl.opt  SevenForce_SweepAngleWithRandomTurns_SelectNegativeSweep
    move.w  #0x20, SevenForce_SceneSpawnTimer.w
    bra.opt  SevenForce_SweepAngleWithRandomTurns_AdvancePositiveSweep
SevenForce_SweepAngleWithRandomTurns_SelectNegativeSweep:
    subq.w  #0x2, d1
    andi.w  #TrigWave_OffsetMask, d1
    move.w  d1, SevenForce_SceneAngle.w
    rts
SevenForce_StepSceneAngleAwayFromCentre:
    move.w  SevenForce_SceneAngle.w, d1
    beq.opt  SevenForce_StepSceneAngleDown_NoAngleChange
    cmpi.w  #0x100, d1
    bmi.opt  SevenForce_StepSceneAngleDown_ApplyNegativeStep
    addq.w  #0x2, d1
    andi.w  #TrigWave_OffsetMask, d1
    move.w  d1, SevenForce_SceneAngle.w
    rts
/* Unrooted entry; the preceding helper does enter its negative-step tail. */
SevenForce_StepSceneAngleDown:
    move.w  SevenForce_SceneAngle.w, d1
    beq.opt  SevenForce_StepSceneAngleDown_NoAngleChange
SevenForce_StepSceneAngleDown_ApplyNegativeStep:
    subq.w  #0x2, d1
    andi.w  #TrigWave_OffsetMask, d1
    move.w  d1, SevenForce_SceneAngle.w
SevenForce_StepSceneAngleDown_NoAngleChange:
    rts
/*
 * Advance the enclosing script, step THREE slots (D7=2 is count minus one),
 * publish the Tails grid, and rotate its four trailing joints by $10.
 * @input A5.l script owner with valid positive-duration target rows
 * @trash A0 A1 D0 D1 D2 D3 D4 D5 D6 D7
 * @effect script cursor/timer, slot angles, child angles, history heads and pulse
 * @note History Y/X heads receive integer WORDs only; their fractions survive.
 *       Pulse clears each call. A nonzero scene angle target advances by 2
 *       modulo $200, even if the script countdown did not load a new row.
 *       No allocation, sound or hardware write. A5/SP preserved; CCR not a result.
 */
SevenForce_AdvanceThreeSlotTweenAndSpreadAngles:
    move.w  #0x2, d7
    bsr.w  AngleTweenScript_Advance
    bra.opt  SevenForce_AdvanceThreeSlotTweenAndSpreadAngles_ApplySpread
/* Unlike the Soldier service, an expired counter still rotates the trailing
 * joints and publishes history heads; only the three-slot step is skipped. */
SevenForce_TickTailsTweenAndSpreadAngles:
    move.w  SevenForce_AngleOrSpawnTimer(a5), d0
    bmi.opt  SevenForce_TickTailsTweenAndSpreadAngles_UpdateTrailingAngles
    subq.w  #0x1, SevenForce_AngleOrSpawnTimer(a5)
SevenForce_AdvanceThreeSlotTweenAndSpreadAngles_ApplySpread:
    move.w  #0x2, d7
    bsr.w  AngleTween_StepUnchecked
    move.w  #0x1fe, d7
    move.b  (AngleTweenSlots+AngleTweenSlotSize*0).w, d1
    asl.w  #0x1, d1
    and.w  d7, d1
    move.w  d1, d2
    move.w  d2, d3
    move.w  d1, (SevenForce_ChildRecordGrid+ObjectRecordSize*1+AngleFollowRecord_OrientationPhase).w
    addi.w  #0x100, d1
    add.w  SevenForce_SceneAngle.w, d1
    andi.w  #TrigWave_OffsetMask, d1
    move.w  d1, PackedSpriteHistory_Angles.w
    addi.w  #0x80, d3
    add.w  SevenForce_SceneAngleTarget.w, d3
    and.w  d7, d3
    move.w  d3, (SevenForce_ChildRecordGrid+ObjectRecordSize*8+AngleFollowRecord_OrientationPhase).w
    addi.w  #0x30, d2
    and.w  d7, d2
    move.w  d2, (SevenForce_ChildRecordGrid+ObjectRecordSize*0+AngleFollowRecord_OrientationPhase).w
    subi.w  #0x50, d2
    and.w  d7, d2
    move.w  d2, (SevenForce_ChildRecordGrid+ObjectRecordSize*2+AngleFollowRecord_OrientationPhase).w
    move.w  d2, (SevenForce_ChildRecordGrid+ObjectRecordSize*7+AngleFollowRecord_OrientationPhase).w
    move.b  (AngleTweenSlots+AngleTweenSlotSize*1).w, d1
    asl.w  #0x1, d1
    and.w  d7, d1
    move.w  d1, (SevenForce_ChildRecordGrid+ObjectRecordSize*3+AngleFollowRecord_OrientationPhase).w
    move.w  d1, (SevenForce_ChildRecordGrid+ObjectRecordSize*4+AngleFollowRecord_OrientationPhase).w
    move.b  (AngleTweenSlots+AngleTweenSlotSize*2).w, d1
    asl.w  #0x1, d1
    and.w  d7, d1
    move.w  d1, (SevenForce_ChildRecordGrid+ObjectRecordSize*5+AngleFollowRecord_OrientationPhase).w
    move.w  d1, (SevenForce_ChildRecordGrid+ObjectRecordSize*6+AngleFollowRecord_OrientationPhase).w
SevenForce_TickTailsTweenAndSpreadAngles_UpdateTrailingAngles:
    move.w  #0x1fe, d7
    move.w  #0x80, d1
    move.w  (SevenForce_ChildRecordGrid+ObjectRecordSize*15+AngleFollowRecord_OrientationPhase).w, d0
    addi.w  #0x10, d0
    and.w  d7, d0
    move.w  d0, (SevenForce_ChildRecordGrid+ObjectRecordSize*15+AngleFollowRecord_OrientationPhase).w
    add.w  d1, d0
    and.w  d7, d0
    move.w  d0, (SevenForce_ChildRecordGrid+ObjectRecordSize*16+AngleFollowRecord_OrientationPhase).w
    add.w  d1, d0
    and.w  d7, d0
    move.w  d0, (SevenForce_ChildRecordGrid+ObjectRecordSize*17+AngleFollowRecord_OrientationPhase).w
    add.w  d1, d0
    and.w  d7, d0
    move.w  d0, (SevenForce_ChildRecordGrid+ObjectRecordSize*18+AngleFollowRecord_OrientationPhase).w
    move.w  recScreenY(a5), PackedSpriteHistory_YPositions.w
    move.w  recScreenX(a5), PackedSpriteHistory_XPositions.w
    move.w  #0x0, SevenForce_ScenePulse.w
    move.w  SevenForce_SceneAngleTarget.w, d0
    beq.opt  SevenForce_TickTailsTweenAndSpreadAngles_FinishAngleUpdate
    addq.w  #0x2, d0
    and.w  d7, d0
    move.w  d0, SevenForce_SceneAngleTarget.w
SevenForce_TickTailsTweenAndSpreadAngles_FinishAngleUpdate:
    rts

/*
 * Phases $0D0-$0F0 form the second half of the scene's twenty-record reveal:
 * $0D0/$0D4 reset the angle-follow tween, $0D8-$0DC settle the parent and
 * fill the rendered record ring, $0E0-$0E8 place and blink that ring, and
 * $0EC-$0F0 ramp the parent back into the regular chase loop.  The helper
 * labels below name the timer, record-loop, and tween branches inside that
 * lifecycle without changing the original instruction layout.
 */
SevenForce_TigerFormSetup:
    move.b  #0xb2, d0
    jsr  SoundCommandQueue_Enqueue.l
    movea.l  #SevenForce_AngleFollowPaletteBlock+0x0C, a4
    jsr  PaletteFadePair_LoadFromStream.l
    move.w  #BannerMode_BossBarBegin, BannerMode.w
    move.w  #FixedRecordC980, BannerBossRecord.w
    addq.w  #0x4, SevenForce_LifecyclePhaseOffset(a5)
    move.w  #0xa, d7
    movea.l  #SevenForceTiger_Descriptors, a0
    movea.l  #SevenForceTiger_RadiusLimits, a1
    movea.l  #SevenForceTiger_RecordParameters, a2
    movea.l  a5, a4
    jsr  AngleFollowRecordBatch_InitializeDefaults.l
    move.w  #0x5, d7
    movea.l  #SevenForceTiger_SecondaryDescriptors, a0
    movea.l  #SevenForceTiger_SecondaryRadiusLimits, a1
    movea.l  #SevenForceTiger_SecondaryRecordParameters, a2
    jsr  AngleFollowRecordBatch_InitializeDefaults.l
    move.w  #0x1, d7
    movea.l  #SevenForceTiger_TertiaryDescriptors, a0
    movea.l  #SevenForceTiger_TertiaryRadiusLimits, a1
    movea.l  #SevenForceTiger_TertiaryRecordParameters, a2
    jsr  AngleFollowRecordBatch_InitializeDefaults.l
    move.w  #ObjectSelector_SevenForce, recType(a5)
    move.w  #0x100, SevenForce_SequenceTimer(a5)
/*
 * Install the Tiger pose's counter/row seed and adjust five joint radius limits.
 * @input A5.l enclosing tween record
 * @preserve A0 A1 A2 A3 A4 A5 A6 D0 D1 D2 D3 D4 D5 D6 D7
 * @effect +$4A=0, +$56=$100, +$58=Tiger target row 0, +$5E=0; paired fixed
 *         angles=$120; radius-limit WORD deltas +2,+3,+3,+2,-8, wrapping
 * @note Repeated calls accumulate radius changes. No angle-slot initialization,
 *       allocation, sound or hardware write; CCR from final zero WORD store
 *       has Z set, N/V/C clear and retains arithmetic X. SP preserved.
 */
SevenForce_ResetTigerJointPose:
    clr.w  SevenForce_AngleOrSpawnTimer(a5)
    move.w  #0x100, SevenForce_AnglePhase(a5)
    move.w  #0x120, (SevenForce_ChildRecordGrid+ObjectRecordSize*16+AngleFollowRecord_OrientationPhase).w
    move.w  #0x120, (SevenForce_ChildRecordGrid+ObjectRecordSize*17+AngleFollowRecord_OrientationPhase).w
    addq.w  #0x2, (SevenForce_ChildRecordGrid+ObjectRecordSize*4+AngleFollowRecord_DistanceLimit).w
    addq.w  #0x3, (SevenForce_ChildRecordGrid+ObjectRecordSize*5+AngleFollowRecord_DistanceLimit).w
    addq.w  #0x3, (SevenForce_ChildRecordGrid+ObjectRecordSize*6+AngleFollowRecord_DistanceLimit).w
    addq.w  #0x2, (SevenForce_ChildRecordGrid+ObjectRecordSize*7+AngleFollowRecord_DistanceLimit).w
    subq.w  #0x8, (SevenForce_ChildRecordGrid+ObjectRecordSize*9+AngleFollowRecord_DistanceLimit).w
    move.l  #SevenForceTiger_AngleTargets0, SevenForce_TweenCursorOrTargetRow(a5)
    move.w  #0x0, SevenForce_TweenStep(a5)
    rts
SevenForce_AdvanceTwentyRecordRevealTween:
    bsr.w  SevenForce_ScheduleTigerJointTweens
    bsr.w  SevenForce_SpreadTigerJointAngles
    moveq  #8, d0
    move.w  SevenForce_SequenceTimer(a5), d1
    bne.opt  SevenForce_AdvanceTwentyRecordRevealTween_TickSequenceTimer
    move.b  #0xd1, d0
    jsr  SoundCommandQueue_Enqueue.l
    addq.w  #0x4, SevenForce_LifecyclePhaseOffset(a5)
    move.w  #0x1, recMotionX(a5)
    move.w  #0x0, SevenForce_SceneMode.w
    move.l  #0xf010f808, (SevenForce_ChildRecordGrid+ObjectRecordSize*7+recSecondaryBoundsLocalTop).w
    move.b  #0x10, (SevenForce_ChildRecordGrid+ObjectRecordSize*7+recCollisionMembership).w
    move.w  #0x1, (SevenForce_ChildRecordGrid+ObjectRecordSize*7+recDamage).w
    move.l  #0xf010f808, (SevenForce_ChildRecordGrid+ObjectRecordSize*13+recSecondaryBoundsLocalTop).w
    move.b  #0x10, (SevenForce_ChildRecordGrid+ObjectRecordSize*13+recCollisionMembership).w
    move.w  #0x1, (SevenForce_ChildRecordGrid+ObjectRecordSize*13+recDamage).w
    jsr  AngleFollowRecord_SetE020RenderAttributes.l
    move.l  #RecBounds(-1, 32, -24, 24), recPrimaryBoundsLocalTop(a5)
    rts
SevenForce_AdvanceTwentyRecordRevealTween_TickSequenceTimer:
    subi.w  #0x8, SevenForce_SequenceTimer(a5)
    subi.w  #0x8, SevenForce_AnglePhase(a5)
    rts
SevenForce_DriftTwentyRecordRevealParent:
    bsr.w  SevenForce_FallUntilFloor
    bsr.w  SevenForce_CountdownToAlternateRevealPhase
    bsr.w  SevenForce_AccelerateByWideBand
    bsr.w  SevenForce_OscillatePairedJointAngles
    bsr.w  SevenForce_CueSoundOnTweenStep
    bsr.w  SevenForce_SpreadTigerJointAngles
    rts
SevenForce_FillTwentyRecordRevealRing:
    bsr.w  SevenForce_FallUntilFloor
    bsr.w  SevenForce_AccelerateWithinNarrowBand
    subq.w  #0x1, SevenForce_SceneSpawnTimer.w
    bpl.opt  SevenForce_FillTwentyRecordRevealRing_ContinueRecordDrift
    addq.w  #0x4, SevenForce_LifecyclePhaseOffset(a5)
    bsr.w  SevenForce_FillTwentyInactiveRecords
    move.w  #0x68, SevenForce_SceneSpawnTimer.w
    move.w  #0x0, SevenForce_SceneRandomTimer.w
    move.w  #0x4, SevenForce_SceneHoldTimer.w
    move.l  #0x0, recMotionX(a5)
SevenForce_FillTwentyRecordRevealRing_ContinueRecordDrift:
    bsr.w  SevenForce_OscillatePairedJointAngles
    bsr.w  SevenForce_CueSoundOnTweenStep
    bra.w  SevenForce_SpreadTigerJointAngles
SevenForce_PlaceTwentyRecordRevealRing:
    bsr.w  SevenForce_FallUntilFloor
    subq.w  #0x1, SevenForce_SceneSpawnTimer.w
    bpl.opt  SevenForce_PlaceTwentyRecordRevealRing_ContinueCurvePlacement
    addq.w  #0x4, SevenForce_LifecyclePhaseOffset(a5)
    move.w  #0x60, SevenForce_SceneSpawnTimer.w
SevenForce_PlaceTwentyRecordRevealRing_ContinueCurvePlacement:
    bsr.w  SevenForce_OscillateRecordsWithRandomHold
    bsr.w  SevenForce_PlaceTwentyRecordsOnCurve
    bsr.w  SevenForce_CueSoundOnTweenStep
    bra.w  SevenForce_SpreadTigerJointAngles
SevenForce_BlinkTwentyRecordRevealRing:
    bsr.w  SevenForce_FallUntilFloor
    subq.w  #0x1, SevenForce_SceneSpawnTimer.w
    bpl.opt  SevenForce_BlinkTwentyRecordRevealRing_BlinkRecords
    addq.w  #0x4, SevenForce_LifecyclePhaseOffset(a5)
    move.w  #0x100, SevenForce_SceneSpawnTimer.w
    move.w  #ObjectSelector_PolarFormationRadialEmitter, (SevenForce_TigerRevealRecordGrid+recType).w
    move.w  (SevenForce_ChildRecordGrid+ObjectRecordSize*17+AngleFollowRecord_OrientationPhase).w, (SevenForce_ChildRecordGrid+ObjectRecordSize*18+AngleFollowRecord_OrientationPhase).w
    bsr.w  SevenForce_RetireTwentyRevealSuccessors
    bra.opt  SevenForce_BlinkTwentyRecordRevealRing_AfterPrioritySetup
SevenForce_BlinkTwentyRecordRevealRing_BlinkRecords:
    bsr.w  SevenForce_BlinkTwentyRecords
SevenForce_BlinkTwentyRecordRevealRing_AfterPrioritySetup:
    bsr.w  SevenForce_CueSoundOnTweenStep
    bra.w  SevenForce_SpreadTigerJointAngles
SevenForce_HoldTwentyRecordRevealRing:
    bsr.w  SevenForce_FallUntilFloor
    subq.w  #0x1, SevenForce_SceneSpawnTimer.w
    bpl.opt  SevenForce_HoldTwentyRecordRevealRing_ContinueRevealLoop
    move.w  #SevenForce_Phase_DriftTwentyRecordRevealParent, SevenForce_LifecyclePhaseOffset(a5)
SevenForce_HoldTwentyRecordRevealRing_ContinueRevealLoop:
    bsr.w  SevenForce_CueSoundOnTweenStep
    bra.w  SevenForce_SpreadTigerJointAngles
SevenForce_RampTwentyRecordRevealParent:
    bsr.w  SevenForce_FallUntilFloor
    subq.w  #0x1, SevenForce_SceneSpawnTimer.w
    bpl.opt  SevenForce_RampTwentyRecordRevealParent_ContinueMotionRamp
    addq.w  #0x4, SevenForce_LifecyclePhaseOffset(a5)
    move.w  #ObjectSelector_PolarFormationRingController, (SevenForce_TigerRingControllerRecord+recType).w
    move.w  #0x0, (SevenForce_TigerRingControllerRecord+recState).w
SevenForce_RampTwentyRecordRevealParent_ContinueMotionRamp:
    bsr.w  SevenForce_AccelerateByWideBand
    bsr.w  SevenForce_OscillatePairedJointAngles
    bsr.w  SevenForce_CueSoundOnTweenStep
    bra.w  SevenForce_SpreadTigerJointAngles
SevenForce_CompleteTwentyRecordRevealAndResumeChase:
    bsr.w  SevenForce_FallUntilFloor
    move.w  (SevenForce_TigerRingControllerRecord+recType).w, d0
    bne.opt  SevenForce_CompleteTwentyRecordRevealAndResumeChase_ContinueWideBand
    move.w  RandomState.w, d0
    andi.w  #0x3f, d0
    addi.w  #0x40, d0
    move.w  d0, SevenForce_SceneSpawnTimer.w
    move.w  #SevenForce_Phase_DriftTwentyRecordRevealParent, SevenForce_LifecyclePhaseOffset(a5)
SevenForce_CompleteTwentyRecordRevealAndResumeChase_ContinueWideBand:
    bsr.w  SevenForce_AccelerateByWideBand
    bsr.w  SevenForce_CueSoundOnTweenStep
    bra.w  SevenForce_SpreadTigerJointAngles
SevenForce_CountdownToAlternateRevealPhase:
    subq.w  #0x1, SevenForce_SceneSpawnTimer.w
    bpl.opt  SevenForce_CountdownToAlternateRevealPhase_HoldTimer
    move.w  SevenForce_SceneMode.w, d0
    andi.w  #SevenForce_RevealCycleMask, d0
    bne.opt  SevenForce_CountdownToAlternateRevealPhase_SelectAlternatePhase
    addq.w  #0x1, SevenForce_SceneMode.w
    move.w  #SevenForce_Phase_RampTwentyRecordRevealParent, SevenForce_LifecyclePhaseOffset(a5)
    move.w  #0x80, SevenForce_SceneSpawnTimer.w
    rts
SevenForce_CountdownToAlternateRevealPhase_SelectAlternatePhase:
    addq.w  #0x1, SevenForce_SceneMode.w
    addq.w  #0x4, SevenForce_LifecyclePhaseOffset(a5)
    move.w  #0x40, SevenForce_SceneSpawnTimer.w
SevenForce_CountdownToAlternateRevealPhase_HoldTimer:
    rts
SevenForce_FillTwentyInactiveRecords:
    movea.w  #SevenForce_TigerRevealRecordGrid, a0
    move.w  #0x13, d7
SevenForce_FillTwentyInactiveRecords_NextRecord:
    move.w  #ObjectSelector_InactiveRecord, recType(a0)
    move.w  #RecControl_RenderEnabled, recRenderState(a0)
    bsr.w  SevenForce_SetRecordFrameByFramePhase
    lea.l  ObjectRecordSize(a0), a0
    dbra  d7, SevenForce_FillTwentyInactiveRecords_NextRecord
    rts
/* Leave D0A0 to the new $0204 handler; retire its twenty successors.
 * Advance-before-store reaches D100..D820, one past the reveal sprite group
 * D0A0..D7C0. These are retirement flags, not display priority buckets. */
SevenForce_RetireTwentyRevealSuccessors:
    movea.w  #SevenForce_TigerRevealRecordGrid, a0
    .if GH_FIX_SEVEN_FORCE_CLEANUP
    /* Fix: retire the 19 successors D100..D7C0 only; the original count also
     * retired the unrelated record after the reveal group (D820). */
    move.w  #0x12, d7
    .else
    move.w  #0x13, d7
    .endif
SevenForce_RetireTwentyRevealSuccessors_NextRecord:
    lea.l  ObjectRecordSize(a0), a0
    move.w  #RecControl_Retire, recRenderState(a0)
    dbra  d7, SevenForce_RetireTwentyRevealSuccessors_NextRecord
    rts
SevenForce_BlinkTwentyRecords:
    movea.w  #SevenForce_TigerRevealRecordGrid, a0
    move.w  #0x13, d7
SevenForce_BlinkTwentyRecords_UpdateRecordFrames:
    bsr.w  SevenForce_SetRecordFrameByFramePhase
    lea.l  ObjectRecordSize(a0), a0
    dbra  d7, SevenForce_BlinkTwentyRecords_UpdateRecordFrames
    move.w  SceneFrameCounter.w, d0
    andi.w  #0xf, d0
    bne.opt  SevenForce_BlinkTwentyRecords_WaitForBlinkBoundary
    movea.w  #SevenForce_TigerRevealRecordGrid, a0
    move.w  #0x13, d7
    btst  #SceneFrame_16FrameToggleBit, SceneFrameCounter_LowByte.w
    bne.opt  SevenForce_BlinkTwentyRecords_HideRecords
SevenForce_BlinkTwentyRecords_ShowRecords:
    move.w  #RecControl_RenderEnabled, recRenderState(a0)
    lea.l  ObjectRecordSize(a0), a0
    dbra  d7, SevenForce_BlinkTwentyRecords_ShowRecords
    rts
SevenForce_BlinkTwentyRecords_HideRecords:
    move.w  #RecControl_Hidden, recRenderState(a0)
    lea.l  ObjectRecordSize(a0), a0
    dbra  d7, SevenForce_BlinkTwentyRecords_HideRecords
SevenForce_BlinkTwentyRecords_WaitForBlinkBoundary:
    rts
SevenForce_PlaceTwentyRecordsOnCurve:
    movea.l  #SineTable, a2
    movea.l  #CosineTable, a3
    movea.w  #SevenForce_TigerRevealRecordGrid-ObjectRecordSize, a1
    movea.w  #SevenForce_TigerRevealRecordGrid, a0
    moveq  #16, d0
    move.w  SevenForce_AnglePhase(a1), d5
    move.w  d5, d6
    move.w  #0x13, d7
SevenForce_PlaceTwentyRecordsOnCurve_NextRecord:
    move.w  (a2, d5.w), d2
    move.w  (a3, d6.w), d3
    muls.w  d0, d2
    muls.w  d0, d3
    asl.l  #0x2, d2
    asl.l  #0x2, d3
    add.l  recScreenY(a1), d2
    add.l  recScreenX(a1), d3
    move.l  d2, recScreenY(a0)
    move.l  d3, recScreenX(a0)
    addi.w  #0x10, d0
    cmpi.w  #0xb0, recScreenY(a0)
    bmi.opt  SevenForce_PlaceTwentyRecordsOnCurve_AdjustVerticalPhase
    cmpi.w  #0x140, recScreenY(a0)
    bpl.opt  SevenForce_PlaceTwentyRecordsOnCurve_AdjustVerticalPhase
SevenForce_PlaceTwentyRecordsOnCurve_CheckHorizontalBounds:
    cmpi.w  #0x90, recScreenX(a0)
    bmi.opt  SevenForce_PlaceTwentyRecordsOnCurve_AdjustHorizontalPhase
    cmpi.w  #0x1b0, recScreenX(a0)
    bpl.opt  SevenForce_PlaceTwentyRecordsOnCurve_AdjustHorizontalPhase
SevenForce_PlaceTwentyRecordsOnCurve_PublishRecord:
    bsr.opt  SevenForce_SetRecordFrameByFramePhase
    lea.l  ObjectRecordSize(a0), a0
    dbra  d7, SevenForce_PlaceTwentyRecordsOnCurve_NextRecord
    rts
SevenForce_PlaceTwentyRecordsOnCurve_AdjustVerticalPhase:
    addi.w  #0x100, d5
    andi.w  #TrigWave_OffsetMask, d5
    movea.w  a0, a1
    moveq  #16, d0
    bra.opt  SevenForce_PlaceTwentyRecordsOnCurve_CheckHorizontalBounds
SevenForce_PlaceTwentyRecordsOnCurve_AdjustHorizontalPhase:
    addi.w  #0x100, d6
    andi.w  #TrigWave_OffsetMask, d6
    movea.w  a0, a1
    moveq  #16, d0
    bra.opt  SevenForce_PlaceTwentyRecordsOnCurve_PublishRecord
SevenForce_SetRecordFrameByFramePhase:
    btst  #SceneFrame_ParityBit, SceneFrameCounter_LowByte.w
    bne.opt  SevenForce_SetRecordFrameByFramePhase_AlternateFrame
    move.w  #0x7FD|VDP_TilePriority|VDP_TilePalette3, recTileAttributes(a0)
    move.w  #SingleSprite_Size8x8, recSingleSpriteSizeAndLink(a0)
    move.w  #SingleSprite_Center8x8, recSingleSpriteXOffset(a0)
    rts
SevenForce_SetRecordFrameByFramePhase_AlternateFrame:
    move.w  #0x7FE|VDP_TilePriority|VDP_TilePalette3, recTileAttributes(a0)
    move.w  #SingleSprite_Size8x16, recSingleSpriteSizeAndLink(a0)
    move.w  #0xfcf8, recSingleSpriteXOffset(a0)
    rts
SevenForce_AccelerateByWideBand:
    move.l  #0x28000, d0
    move.l  #0x2000, d1
    cmpi.w  #0xc0, recScreenX(a5)
    bmi.w  AngleFollowRecord_AccelerateXToLimit
    cmpi.w  #0x180, recScreenX(a5)
    bpl.w  AngleFollowRecord_AccelerateXToLimitNegative
    btst  #0x0, RandomState.w
    bne.w  AngleFollowRecord_AccelerateXToLimit
    bra.w  AngleFollowRecord_AccelerateXToLimitNegative
SevenForce_AccelerateWithinNarrowBand:
    move.l  #0x10000, d0
    move.l  #0x1000, d1
    cmpi.w  #0x13e, recScreenX(a5)
    bmi.w  AngleFollowRecord_AccelerateXToLimit
    cmpi.w  #0x140, recScreenX(a5)
    bpl.w  AngleFollowRecord_AccelerateXToLimitNegative
    rts
/* Unrooted entry; no established branch/call enters this attribute fanout. */
SevenForce_SetElevenRecordAttributes:
    move.w  d0, (SevenForce_ChildRecordGrid+ObjectRecordSize*0+recRenderState).w
    move.w  d0, (SevenForce_ChildRecordGrid+ObjectRecordSize*4+recRenderState).w
    move.w  d0, (SevenForce_ChildRecordGrid+ObjectRecordSize*5+recRenderState).w
    move.w  d0, (SevenForce_ChildRecordGrid+ObjectRecordSize*6+recRenderState).w
    move.w  d0, (SevenForce_ChildRecordGrid+ObjectRecordSize*8+recRenderState).w
    move.w  d0, (SevenForce_ChildRecordGrid+ObjectRecordSize*9+recRenderState).w
    move.w  d0, (SevenForce_ChildRecordGrid+ObjectRecordSize*10+recRenderState).w
    move.w  d0, (SevenForce_ChildRecordGrid+ObjectRecordSize*11+recRenderState).w
    move.w  d0, (SevenForce_ChildRecordGrid+ObjectRecordSize*12+recRenderState).w
    move.w  d0, (SevenForce_ChildRecordGrid+ObjectRecordSize*14+recRenderState).w
    move.w  d0, (SevenForce_ChildRecordGrid+ObjectRecordSize*15+recRenderState).w
    rts
/*
 * Oscillate the TWO fixed joint angles at CFE0/D040, not their positions.
 * @trash D0
 * @effect both +$56 WORDs; all record coordinates/motion remain unchanged
 * @note Frame bit 4 chooses decrease/increase by 4, masked to $1FC. Limits
 *       $100/$140 inspect only the first joint; the second may keep a different
 *       value until a clamp writes both. Native N-only comparisons assume the
 *       normal even angle domain. No RNG advance; A5/SP preserved, CCR varies.
 */
SevenForce_OscillatePairedJointAngles:
    move.w  (SevenForce_ChildRecordGrid+ObjectRecordSize*16+AngleFollowRecord_OrientationPhase).w, d0
    btst  #SceneFrame_16FrameToggleBit, SceneFrameCounter_LowByte.w
    bne.opt  SevenForce_OscillatePairedJointAngles_MoveDown
    cmpi.w  #0x140, d0
    bmi.opt  SevenForce_OscillatePairedJointAngles_MoveUp
    move.w  #0x140, (SevenForce_ChildRecordGrid+ObjectRecordSize*16+AngleFollowRecord_OrientationPhase).w
    move.w  #0x140, (SevenForce_ChildRecordGrid+ObjectRecordSize*17+AngleFollowRecord_OrientationPhase).w
    rts
SevenForce_OscillatePairedJointAngles_MoveUp:
    addq.w  #0x4, (SevenForce_ChildRecordGrid+ObjectRecordSize*16+AngleFollowRecord_OrientationPhase).w
    addq.w  #0x4, (SevenForce_ChildRecordGrid+ObjectRecordSize*17+AngleFollowRecord_OrientationPhase).w
    andi.w  #TrigWave_Mask4, (SevenForce_ChildRecordGrid+ObjectRecordSize*16+AngleFollowRecord_OrientationPhase).w
    andi.w  #TrigWave_Mask4, (SevenForce_ChildRecordGrid+ObjectRecordSize*17+AngleFollowRecord_OrientationPhase).w
    rts
SevenForce_OscillatePairedJointAngles_MoveDown:
    cmpi.w  #0x100, d0
    beq.opt  SevenForce_OscillatePairedJointAngles_HoldAtLowerLimit
    bpl.opt  SevenForce_OscillatePairedJointAngles_StepDown
    move.w  #0x100, (SevenForce_ChildRecordGrid+ObjectRecordSize*16+AngleFollowRecord_OrientationPhase).w
    move.w  #0x100, (SevenForce_ChildRecordGrid+ObjectRecordSize*17+AngleFollowRecord_OrientationPhase).w
SevenForce_OscillatePairedJointAngles_HoldAtLowerLimit:
    rts
SevenForce_OscillatePairedJointAngles_StepDown:
    subq.w  #0x4, (SevenForce_ChildRecordGrid+ObjectRecordSize*16+AngleFollowRecord_OrientationPhase).w
    subq.w  #0x4, (SevenForce_ChildRecordGrid+ObjectRecordSize*17+AngleFollowRecord_OrientationPhase).w
    andi.w  #TrigWave_Mask4, (SevenForce_ChildRecordGrid+ObjectRecordSize*16+AngleFollowRecord_OrientationPhase).w
    andi.w  #TrigWave_Mask4, (SevenForce_ChildRecordGrid+ObjectRecordSize*17+AngleFollowRecord_OrientationPhase).w
    rts
SevenForce_OscillateRecordsWithRandomHold:
    subq.w  #0x1, SevenForce_SceneHoldTimer.w
    bpl.opt  SevenForce_OscillateRecordsWithRandomHold_ContinueHold
    move.w  RandomState.w, d0
    andi.w  #0x3f, d0
    addq.w  #0x8, d0
    move.w  d0, SevenForce_SceneHoldTimer.w
    eori.w  #0x1, SevenForce_SceneRandomTimer.w
SevenForce_OscillateRecordsWithRandomHold_ContinueHold:
    move.w  (SevenForce_ChildRecordGrid+ObjectRecordSize*16+AngleFollowRecord_OrientationPhase).w, d0
    btst  #SevenForce_RandDirDownBit, SevenForce_SceneRandomDirection.w
    bne.opt  SevenForce_OscillateRecordsWithRandomHold_MoveDown
    cmpi.w  #0x1c0, d0
    bmi.opt  SevenForce_OscillateRecordsWithRandomHold_MoveUp
    move.w  #0x1c0, (SevenForce_ChildRecordGrid+ObjectRecordSize*16+AngleFollowRecord_OrientationPhase).w
    move.w  #0x1c0, (SevenForce_ChildRecordGrid+ObjectRecordSize*17+AngleFollowRecord_OrientationPhase).w
    move.w  #0x1, SevenForce_SceneRandomTimer.w
    rts
SevenForce_OscillateRecordsWithRandomHold_MoveUp:
    addq.w  #0x8, (SevenForce_ChildRecordGrid+ObjectRecordSize*16+AngleFollowRecord_OrientationPhase).w
    addq.w  #0x8, (SevenForce_ChildRecordGrid+ObjectRecordSize*17+AngleFollowRecord_OrientationPhase).w
    andi.w  #TrigWave_Mask8, (SevenForce_ChildRecordGrid+ObjectRecordSize*16+AngleFollowRecord_OrientationPhase).w
    andi.w  #TrigWave_Mask8, (SevenForce_ChildRecordGrid+ObjectRecordSize*17+AngleFollowRecord_OrientationPhase).w
    rts
SevenForce_OscillateRecordsWithRandomHold_MoveDown:
    cmpi.w  #0x140, d0
    beq.opt  SevenForce_OscillateRecordsWithRandomHold_HoldAtLowerLimit
    bpl.opt  SevenForce_OscillateRecordsWithRandomHold_StepDown
    move.w  #0x140, (SevenForce_ChildRecordGrid+ObjectRecordSize*16+AngleFollowRecord_OrientationPhase).w
    move.w  #0x140, (SevenForce_ChildRecordGrid+ObjectRecordSize*17+AngleFollowRecord_OrientationPhase).w
SevenForce_OscillateRecordsWithRandomHold_HoldAtLowerLimit:
    move.w  #0x0, SevenForce_SceneRandomTimer.w
    rts
SevenForce_OscillateRecordsWithRandomHold_StepDown:
    subq.w  #0x8, (SevenForce_ChildRecordGrid+ObjectRecordSize*16+AngleFollowRecord_OrientationPhase).w
    subq.w  #0x8, (SevenForce_ChildRecordGrid+ObjectRecordSize*17+AngleFollowRecord_OrientationPhase).w
    andi.w  #TrigWave_Mask8, (SevenForce_ChildRecordGrid+ObjectRecordSize*16+AngleFollowRecord_OrientationPhase).w
    andi.w  #TrigWave_Mask8, (SevenForce_ChildRecordGrid+ObjectRecordSize*17+AngleFollowRecord_OrientationPhase).w
    rts
SevenForce_CueSoundOnTweenStep:
    cmpi.w  #0x18, SevenForce_AngleOrSpawnTimer(a5)
    beq.opt  SevenForce_CueSoundOnTweenStep_QueueCue
    cmpi.w  #0x10, SevenForce_AngleOrSpawnTimer(a5)
    bne.opt  SevenForce_ScheduleTigerJointTweens
    move.l  #-0x20000, recMotionY(a5)
SevenForce_CueSoundOnTweenStep_QueueCue:
    move.b  #0xd0, d0
    jsr  SoundCommandQueue_Enqueue.l
/*
 * Schedule Tiger target rows at six positions in a 35-call cycle; this does
 * not read a script cursor or step current angles.
 * @input A5.l enclosing record with authored +$4A phase 0..34
 * @trash A0 A1 D0 D1 D2 D3 D4 D5 D6 D7
 * @effect slot deltas and +$4A advance/reset; slot angles stay unchanged
 * @note Phases 0/10/20 install five slots at the default base, duration 10/10/15;
 *       phases 8/23/33 install four slots at base+$14, duration 15/10/10.
 *       All other phases only advance the counter. No sound, allocation or
 *       hardware write. A5/SP preserved; CCR is not a phase-selection result.
 */
SevenForce_ScheduleTigerJointTweens:
    move.w  SevenForce_AngleOrSpawnTimer(a5), d0
    beq.opt  SevenForce_ScheduleTigerJointTweens_SelectRowZero
    cmpi.w  #0xa, d0
    beq.opt  SevenForce_ScheduleTigerJointTweens_SelectRowTen
    cmpi.w  #0x14, d0
    beq.opt  SevenForce_ScheduleTigerJointTweens_SelectRowTwenty
    cmpi.w  #0x8, d0
    beq.opt  SevenForce_ScheduleTigerJointTweens_SelectBaseRowEight
    cmpi.w  #0x17, d0
    beq.opt  SevenForce_ScheduleTigerJointTweens_SelectBaseRowTwentyThree
    cmpi.w  #0x21, d0
    beq.opt  SevenForce_ScheduleTigerJointTweens_SelectBaseRowThirtyThree
    bra.opt  SevenForce_ScheduleTigerJointTweens_AdvanceTimer
SevenForce_ScheduleTigerJointTweens_SelectRowTwenty:
    movea.l  #SevenForceTiger_AngleTargets0, a0
    move.w  #0xf, d3
    bra.opt  SevenForce_ScheduleTigerJointTweens_BeginPrimaryTween
SevenForce_ScheduleTigerJointTweens_SelectRowZero:
    movea.l  #SevenForceTiger_AngleTargets1, a0
    move.w  #0xa, d3
    bra.opt  SevenForce_ScheduleTigerJointTweens_BeginPrimaryTween
SevenForce_ScheduleTigerJointTweens_SelectRowTen:
    movea.l  #SevenForceTiger_AngleTargets2, a0
    move.w  #0xa, d3
SevenForce_ScheduleTigerJointTweens_BeginPrimaryTween:
    move.w  #0x4, d7
    jsr  AngleTween_BeginNoCounter.l
    bra.opt  SevenForce_ScheduleTigerJointTweens_AdvanceTimer
SevenForce_ScheduleTigerJointTweens_SelectBaseRowTwentyThree:
    movea.l  #SevenForceTiger_AngleTargets3, a0
    move.w  #0xa, d3
    bra.opt  SevenForce_ScheduleTigerJointTweens_BeginSecondaryTween
SevenForce_ScheduleTigerJointTweens_SelectBaseRowThirtyThree:
    movea.l  #SevenForceTiger_AngleTargets4, a0
    move.w  #0xa, d3
    bra.opt  SevenForce_ScheduleTigerJointTweens_BeginSecondaryTween
SevenForce_ScheduleTigerJointTweens_SelectBaseRowEight:
    movea.l  #SevenForceTiger_AngleTargets5, a0
    move.w  #0xf, d3
SevenForce_ScheduleTigerJointTweens_BeginSecondaryTween:
    move.w  #0x3, d7
    movea.l  #AngleTweenSlots+AngleTweenSlotSize*5, a1
    jsr  AngleTween_BeginWithBase.l
SevenForce_ScheduleTigerJointTweens_AdvanceTimer:
    addq.w  #0x1, SevenForce_AngleOrSpawnTimer(a5)
    cmpi.w  #0x23, SevenForce_AngleOrSpawnTimer(a5)
    bmi.opt  SevenForce_ScheduleTigerJointTweens_KeepTimer
    move.w  #0x0, SevenForce_AngleOrSpawnTimer(a5)
SevenForce_ScheduleTigerJointTweens_KeepTimer:
    rts
/*
 * Step nine default slots and publish the Tiger's sixteen fixed joint angles.
 * @trash A0 A1 D0 D1 D7
 * @effect slots and child +$56 WORDs only; counters and deltas remain unchanged
 * @note Slot high bytes become even $000..$1FE offsets; the two fixed biases
 *       are -$38 and -$10. No sound, allocation or hardware write. A5/SP
 *       preserved; final masked angle store clears V/C, CCR not a result.
 */
SevenForce_SpreadTigerJointAngles:
    move.w  #0x8, d7
    jsr  AngleTween_StepUnchecked.l
    move.w  #0x1fe, d7
    move.b  (AngleTweenSlots+AngleTweenSlotSize*0).w, d1
    asl.w  #0x1, d1
    and.w  d7, d1
    move.w  d1, (SevenForce_ChildRecordGrid+ObjectRecordSize*1+AngleFollowRecord_OrientationPhase).w
    subi.w  #0x38, d1
    and.w  d7, d1
    move.w  d1, (SevenForce_ChildRecordGrid+ObjectRecordSize*2+AngleFollowRecord_OrientationPhase).w
    move.b  (AngleTweenSlots+AngleTweenSlotSize*1).w, d1
    asl.w  #0x1, d1
    and.w  d7, d1
    move.w  d1, (SevenForce_ChildRecordGrid+ObjectRecordSize*4+AngleFollowRecord_OrientationPhase).w
    move.w  d1, (SevenForce_ChildRecordGrid+ObjectRecordSize*5+AngleFollowRecord_OrientationPhase).w
    move.w  d1, (SevenForce_ChildRecordGrid+ObjectRecordSize*6+AngleFollowRecord_OrientationPhase).w
    move.b  (AngleTweenSlots+AngleTweenSlotSize*2).w, d1
    asl.w  #0x1, d1
    and.w  d7, d1
    move.w  d1, (SevenForce_ChildRecordGrid+ObjectRecordSize*7+AngleFollowRecord_OrientationPhase).w
    move.w  d1, (SevenForce_ChildRecordGrid+ObjectRecordSize*8+AngleFollowRecord_OrientationPhase).w
    move.b  (AngleTweenSlots+AngleTweenSlotSize*3).w, d1
    asl.w  #0x1, d1
    and.w  d7, d1
    move.w  d1, (SevenForce_ChildRecordGrid+ObjectRecordSize*9+AngleFollowRecord_OrientationPhase).w
    move.b  (AngleTweenSlots+AngleTweenSlotSize*4).w, d1
    asl.w  #0x1, d1
    subi.w  #0x10, d1
    and.w  d7, d1
    move.w  d1, (SevenForce_ChildRecordGrid+ObjectRecordSize*0+AngleFollowRecord_OrientationPhase).w
    move.b  (AngleTweenSlots+AngleTweenSlotSize*5).w, d1
    asl.w  #0x1, d1
    and.w  d7, d1
    move.w  d1, (SevenForce_ChildRecordGrid+ObjectRecordSize*3+AngleFollowRecord_OrientationPhase).w
    move.b  (AngleTweenSlots+AngleTweenSlotSize*6).w, d1
    asl.w  #0x1, d1
    and.w  d7, d1
    move.w  d1, (SevenForce_ChildRecordGrid+ObjectRecordSize*10+AngleFollowRecord_OrientationPhase).w
    move.w  d1, (SevenForce_ChildRecordGrid+ObjectRecordSize*11+AngleFollowRecord_OrientationPhase).w
    move.w  d1, (SevenForce_ChildRecordGrid+ObjectRecordSize*12+AngleFollowRecord_OrientationPhase).w
    move.b  (AngleTweenSlots+AngleTweenSlotSize*7).w, d1
    asl.w  #0x1, d1
    and.w  d7, d1
    move.w  d1, (SevenForce_ChildRecordGrid+ObjectRecordSize*13+AngleFollowRecord_OrientationPhase).w
    move.w  d1, (SevenForce_ChildRecordGrid+ObjectRecordSize*14+AngleFollowRecord_OrientationPhase).w
    move.b  (AngleTweenSlots+AngleTweenSlotSize*8).w, d1
    asl.w  #0x1, d1
    and.w  d7, d1
    move.w  d1, (SevenForce_ChildRecordGrid+ObjectRecordSize*15+AngleFollowRecord_OrientationPhase).w
    rts
SevenForce_FallUntilFloor:
    tst.l  recMotionY(a5)
    bmi.opt  SevenForce_FallUntilFloor_ApplyGravity
    cmpi.w  #0x10c, recScreenY(a5)
    bpl.opt  SevenForce_FallUntilFloor_ClampAtFloor
SevenForce_FallUntilFloor_ApplyGravity:
    addi.l  #0x4000, recMotionY(a5)
    rts
SevenForce_FallUntilFloor_ClampAtFloor:
    move.w  #0x10c, recScreenY(a5)
    clr.l  recMotionY(a5)
    rts

/*
 * The late $188-$1CC sequence is the descending-circle attack setup.  Phase
 * $188 installs sixteen records (controller plus fifteen children) and palette;
 * $18C waits for the reveal timer, and $190-$198 rotate toward the player
 * target.  $19C advances the rank-scaled angle window before attempting a
 * RadialBurstSpawner child; $1A0-$1A4 place the parent on the circle or return to the
 * aim phase.  The remaining phases expand and collapse child 13's radius limit
 * and progress while cycling the record angles, then loop back through
 * $194 for the next attack pass.
 */
SevenForce_BlasterFormSetup:
    move.b  #0xb2, d0
    jsr  SoundCommandQueue_Enqueue.l
    movea.l  #SevenForce_AngleFollowPaletteBlock+0x18, a4
    jsr  PaletteFadePair_LoadFromStream.l
    addq.w  #0x4, SevenForce_LifecyclePhaseOffset(a5)
    move.w  #0xf, d7
    movea.l  #SevenForceBlaster_Descriptors, a0
    movea.l  #SevenForceBlaster_RadiusLimits, a1
    movea.l  #SevenForceBlaster_RecordParameters, a2
    movea.l  a5, a4
    jsr  AngleFollowRecordBatch_InitializeDefaults.l
    move.w  #ObjectSelector_SevenForce, recType(a5)
    move.w  #0x100, SevenForce_SequenceTimer(a5)
    bra.w  SevenForce_LoadBlasterJointAngles
SevenForce_WaitForDescendingCircleReveal:
    move.w  SevenForce_SequenceTimer(a5), d1
    bne.opt  SevenForce_WaitForDescendingCircleReveal_TickSequenceTimer
    move.b  #0xd1, d0
    jsr  SoundCommandQueue_Enqueue.l
    addq.w  #0x4, SevenForce_LifecyclePhaseOffset(a5)
    move.w  #0x40, SevenForce_SceneSpawnTimer.w
    jmp  AngleFollowRecord_SetE020RenderAttributes.l
SevenForce_WaitForDescendingCircleReveal_TickSequenceTimer:
    subq.w  #0x8, SevenForce_SequenceTimer(a5)
    rts
SevenForce_SweepDescendingCircleAngle:
    subq.w  #0x1, SevenForce_SceneSpawnTimer.w
    bpl.opt  SevenForce_SweepDescendingCircleAngle_WaitForAngleSweep
    subq.w  #0x2, (SevenForce_ChildRecordGrid+ObjectRecordSize*11+AngleFollowRecord_OrientationPhase).w
    andi.w  #TrigWave_OffsetMask, (SevenForce_ChildRecordGrid+ObjectRecordSize*11+AngleFollowRecord_OrientationPhase).w
    bne.opt  SevenForce_SweepDescendingCircleAngle_WaitForAngleSweep
    addq.w  #0x4, SevenForce_LifecyclePhaseOffset(a5)
    move.w  #0x3, SevenForce_SceneSpawnTimer.w
    move.w  #0xb, SevenForce_SceneRandomTimer.w
SevenForce_SweepDescendingCircleAngle_WaitForAngleSweep:
    rts
SevenForce_DescendDescendingCircleAngle:
    subi.w  #0x20, SevenForce_AnglePhase(a5)
    andi.w  #TrigWave_Mask32, SevenForce_AnglePhase(a5)
    bne.opt  SevenForce_DescendDescendingCircleAngle_ContinuePhaseDescent
    subq.w  #0x1, SevenForce_SceneSpawnTimer.w
    bpl.opt  SevenForce_DescendDescendingCircleAngle_ContinuePhaseDescent
    addq.w  #0x4, SevenForce_LifecyclePhaseOffset(a5)
    bsr.w  SevenForce_AimSceneAngleAtTarget
SevenForce_DescendDescendingCircleAngle_ContinuePhaseDescent:
    rts
SevenForce_ApproachDescendingCircleTargetAngle:
    move.w  SevenForce_SceneMode.w, d0
    move.w  d0, d1
    sub.w  SevenForce_AnglePhase(a5), d0
    andi.w  #TrigWave_OffsetMask, d0
    subi.w  #0x22, d0
    bpl.opt  SevenForce_ApproachDescendingCircleTargetAngle_ContinueAngleApproach
    addq.w  #0x4, SevenForce_LifecyclePhaseOffset(a5)
    subq.w  #0x8, d1
    andi.w  #TrigWave_OffsetMask, d1
    move.w  d1, SevenForce_AnglePhase(a5)
    rts
SevenForce_ApproachDescendingCircleTargetAngle_ContinueAngleApproach:
    subi.w  #0x20, SevenForce_AnglePhase(a5)
    andi.w  #TrigWave_Mask32, SevenForce_AnglePhase(a5)
    rts
SevenForce_ScheduleDescendingCircleProjectile:
    movea.l  #SevenForce_BlasterAngleStepByRank, a0
    move.w  RunningRank.w, d0
    move.w  (a0, d0.w), d0
    add.w  d0, (SevenForce_ChildRecordGrid+ObjectRecordSize*10+AngleFollowRecord_OrientationPhase).w
    andi.w  #TrigWave_OffsetMask, (SevenForce_ChildRecordGrid+ObjectRecordSize*10+AngleFollowRecord_OrientationPhase).w
    cmpi.w  #0x1c0, (SevenForce_ChildRecordGrid+ObjectRecordSize*10+AngleFollowRecord_OrientationPhase).w
    bpl.opt  SevenForce_ScheduleDescendingCircleProjectile_WaitForSpawnAngleWindow
    cmpi.w  #0x40, (SevenForce_ChildRecordGrid+ObjectRecordSize*10+AngleFollowRecord_OrientationPhase).w
    bmi.opt  SevenForce_ScheduleDescendingCircleProjectile_WaitForSpawnAngleWindow
    move.b  #0xc5, d0
    jsr  SoundCommandQueue_Enqueue.l
    addq.w  #0x4, SevenForce_LifecyclePhaseOffset(a5)
    move.w  recScreenX(a5), SevenForce_BlasterCircleCenterX.w
    move.w  recScreenY(a5), SevenForce_BlasterCircleCenterY.w
    move.w  #0x0, SevenForce_BlasterCircleRadius.w
    move.w  SevenForce_AnglePhase(a5), SevenForce_BlasterCircleAngle.w
    move.w  #0x10, (SevenForce_ChildRecordGrid+ObjectRecordSize*2+AngleFollowRecord_DistanceProgress).w
    move.w  #0x20, (SevenForce_ChildRecordGrid+ObjectRecordSize*3+AngleFollowRecord_DistanceProgress).w
    move.w  #0x2, (SevenForce_ChildRecordGrid+ObjectRecordSize*13+AngleFollowRecord_DistanceProgress).w
    move.w  #0x1c0, (SevenForce_ChildRecordGrid+ObjectRecordSize*10+AngleFollowRecord_OrientationPhase).w
    bra.w  SevenForce_SpawnRadialBurstSpawnerAtRecord
SevenForce_ScheduleDescendingCircleProjectile_WaitForSpawnAngleWindow:
    rts

/*
 * Indexed by RunningRank, the dynamic running-rank offset.
 */
SevenForce_BlasterAngleStepByRank:
    .2byte  0x0002,0x0004,0x0006,0x0008,0x000C,0x0028,0x0034,0x0040

SevenForce_PlaceParentOnDescendingCircle:
    addi.w  #0x20, SevenForce_AnglePhase(a5)
    andi.w  #TrigWave_OffsetMask, SevenForce_AnglePhase(a5)
    addi.w  #0x20, SevenForce_BlasterCircleRadius.w
    cmpi.w  #0x40, SevenForce_BlasterCircleRadius.w
    bmi.opt  SevenForce_PlaceParentOnDescendingCircle_PlaceOnCircle
    addq.w  #0x4, SevenForce_LifecyclePhaseOffset(a5)
SevenForce_PlaceParentOnDescendingCircle_PlaceOnCircle:
    bra.w  SevenForce_PlaceSelfOnCircle
SevenForce_CompleteDescendingCirclePlacement:
    subq.w  #0x2, SevenForce_AnglePhase(a5)
    andi.w  #TrigWave_OffsetMask, SevenForce_AnglePhase(a5)
    subq.w  #0x4, SevenForce_BlasterCircleRadius.w
    beq.opt  SevenForce_CompleteDescendingCirclePlacement_SnapToSceneCenter
    bpl.opt  SevenForce_CompleteDescendingCirclePlacement_ContinueCirclePlacement
SevenForce_CompleteDescendingCirclePlacement_SnapToSceneCenter:
    move.w  SevenForce_BlasterCircleCenterX.w, recScreenX(a5)
    move.w  SevenForce_BlasterCircleCenterY.w, recScreenY(a5)
    subq.w  #0x1, SevenForce_SceneRandomTimer.w
    bmi.opt  SevenForce_CompleteDescendingCirclePlacement_BeginPhaseDescent
    move.w  #SevenForce_Phase_DescendDescendingCircleAngle, SevenForce_LifecyclePhaseOffset(a5)
    move.w  #0x1, SevenForce_SceneSpawnTimer.w
    rts
SevenForce_CompleteDescendingCirclePlacement_ContinueCirclePlacement:
    bra.w  SevenForce_PlaceSelfOnCircle
SevenForce_CompleteDescendingCirclePlacement_BeginPhaseDescent:
    addq.w  #0x4, SevenForce_LifecyclePhaseOffset(a5)
    move.w  #0x5, SevenForce_SceneSpawnTimer.w
    rts
SevenForce_WaitDescendingCirclePhase:
    subi.w  #0x20, SevenForce_AnglePhase(a5)
    andi.w  #TrigWave_Mask32, SevenForce_AnglePhase(a5)
    bne.opt  SevenForce_WaitDescendingCirclePhase_WaitForPhaseWrap
    subq.w  #0x1, SevenForce_SceneSpawnTimer.w
    bpl.opt  SevenForce_WaitDescendingCirclePhase_WaitForPhaseWrap
    addq.w  #0x4, SevenForce_LifecyclePhaseOffset(a5)
    move.w  #0x30, SevenForce_SceneSpawnTimer.w
SevenForce_WaitDescendingCirclePhase_WaitForPhaseWrap:
    rts
SevenForce_WaitDescendingCircleExpansion:
    subq.w  #0x1, SevenForce_SceneSpawnTimer.w
    bpl.opt  SevenForce_WaitDescendingCircleExpansion_WaitForRampStart
    addq.w  #0x4, SevenForce_LifecyclePhaseOffset(a5)
    move.w  #0x1, SevenForce_SceneSpawnTimer.w
SevenForce_WaitDescendingCircleExpansion_WaitForRampStart:
    rts
SevenForce_ExpandDescendingCirclePair:
    addq.w  #0x4, (SevenForce_ChildRecordGrid+ObjectRecordSize*13+AngleFollowRecord_DistanceLimit).w
    addq.w  #0x4, (SevenForce_ChildRecordGrid+ObjectRecordSize*13+AngleFollowRecord_DistanceProgress).w
    subq.w  #0x1, SevenForce_SceneSpawnTimer.w
    bpl.opt  SevenForce_ExpandDescendingCirclePair_ContinuePairExpansion
    addq.w  #0x4, SevenForce_LifecyclePhaseOffset(a5)
    move.w  #0x20, SevenForce_SceneSpawnTimer.w
    move.l  #0x0, SevenForce_BlasterJointRadiusVelocity.w
    moveq  #0, d0
    move.w  (SevenForce_ChildRecordGrid+ObjectRecordSize*13+AngleFollowRecord_DistanceLimit).w, d0
    swap  d0
    move.l  d0, SevenForce_BlasterJointRadiusPosition.w
SevenForce_ExpandDescendingCirclePair_ContinuePairExpansion:
    rts
SevenForce_AdvanceDescendingCirclePair:
    cmpi.w  #0xf0, (SevenForce_ChildRecordGrid+ObjectRecordSize*13+AngleFollowRecord_DistanceLimit).w
    bmi.opt  SevenForce_AdvanceDescendingCirclePair_AdvancePairTowardLimit
    addq.w  #0x4, SevenForce_LifecyclePhaseOffset(a5)
    rts
SevenForce_AdvanceDescendingCirclePair_AdvancePairTowardLimit:
    addi.l  #0x2000, SevenForce_BlasterJointRadiusVelocity.w
    move.l  SevenForce_BlasterJointRadiusVelocity.w, d0
    add.l  d0, SevenForce_BlasterJointRadiusPosition.w
    move.w  SevenForce_BlasterJointRadiusPosition.w, (SevenForce_ChildRecordGrid+ObjectRecordSize*13+AngleFollowRecord_DistanceLimit).w
    move.w  (SevenForce_ChildRecordGrid+ObjectRecordSize*13+AngleFollowRecord_DistanceLimit).w, (SevenForce_ChildRecordGrid+ObjectRecordSize*13+AngleFollowRecord_DistanceProgress).w
    rts
SevenForce_DescendDescendingCircleAnglePhase:
    subi.w  #0x10, SevenForce_AnglePhase(a5)
    andi.w  #TrigWave_Mask16, SevenForce_AnglePhase(a5)
    cmpi.w  #0x1c0, SevenForce_AnglePhase(a5)
    bne.opt  SevenForce_DescendDescendingCircleAnglePhase_ContinueAngleDescent
    addq.w  #0x4, SevenForce_LifecyclePhaseOffset(a5)
    move.w  #0x80, (SevenForce_ChildRecordGrid+ObjectRecordSize*13+AngleFollowRecord_DistanceLimit).w
    move.w  #0x80, (SevenForce_ChildRecordGrid+ObjectRecordSize*13+AngleFollowRecord_DistanceProgress).w
SevenForce_DescendDescendingCircleAnglePhase_ContinueAngleDescent:
    rts
SevenForce_CollapseDescendingCirclePair:
    subq.w  #0x4, (SevenForce_ChildRecordGrid+ObjectRecordSize*13+AngleFollowRecord_DistanceLimit).w
    subq.w  #0x4, (SevenForce_ChildRecordGrid+ObjectRecordSize*13+AngleFollowRecord_DistanceProgress).w
    cmpi.w  #0x8, (SevenForce_ChildRecordGrid+ObjectRecordSize*13+AngleFollowRecord_DistanceLimit).w
    bpl.opt  SevenForce_CollapseDescendingCirclePair_ContinuePairCollapse
    addq.w  #0x4, SevenForce_LifecyclePhaseOffset(a5)
    move.w  #0x1a, (SevenForce_ChildRecordGrid+ObjectRecordSize*13+AngleFollowRecord_DistanceLimit).w
    move.w  #0x0, (SevenForce_ChildRecordGrid+ObjectRecordSize*13+AngleFollowRecord_DistanceProgress).w
    move.b  #0xb8, d0
    jmp  SoundCommandQueue_Enqueue.l
SevenForce_CollapseDescendingCirclePair_ContinuePairCollapse:
    rts
SevenForce_ReverseDescendingCircleAngle:
    subq.w  #0x8, SevenForce_AnglePhase(a5)
    andi.w  #TrigWave_OffsetMask, SevenForce_AnglePhase(a5)
    cmpi.w  #0x1a0, SevenForce_AnglePhase(a5)
    bpl.opt  SevenForce_ReverseDescendingCircleAngle_ContinueReverseAngle
    addq.w  #0x4, SevenForce_LifecyclePhaseOffset(a5)
SevenForce_ReverseDescendingCircleAngle_ContinueReverseAngle:
    rts
SevenForce_RaiseDescendingCircleAngle:
    addq.w  #0x4, SevenForce_AnglePhase(a5)
    andi.w  #TrigWave_Mask4, SevenForce_AnglePhase(a5)
    bne.opt  SevenForce_RaiseDescendingCircleAngle_ContinueAngleRise
    addq.w  #0x4, SevenForce_LifecyclePhaseOffset(a5)
    move.w  #0x20, SevenForce_SceneSpawnTimer.w
SevenForce_RaiseDescendingCircleAngle_ContinueAngleRise:
    rts
SevenForce_WaitBeforeDescendingCircleAttackCycle:
    subq.w  #0x1, SevenForce_SceneSpawnTimer.w
    bpl.opt  SevenForce_WaitBeforeDescendingCircleAttackCycle_WaitBeforeAngleCycle
    move.w  #SevenForce_Phase_DescendDescendingCircleAngle, SevenForce_LifecyclePhaseOffset(a5)
    move.w  #0x5, SevenForce_SceneSpawnTimer.w
    move.w  #0xb, SevenForce_SceneRandomTimer.w
SevenForce_WaitBeforeDescendingCircleAttackCycle_WaitBeforeAngleCycle:
    rts
/*
 * @output A0.l child-grid angle address+15*$60
 * @output A1.l end of the fifteen-WORD Blaster row
 * @output D7.w=$FFFF, high word retained
 * @effect fixed child slots 0..14 receive +$56 only, regardless of selector
 * @note No allocation/phase/other-field writes. All other GP/SP preserved;
 *       CCR from the last WORD store, X unchanged, not a completion result.
 */
SevenForce_LoadBlasterJointAngles:
    move.w  #0xe, d7
    movea.w  #SevenForce_ChildRecordGrid+AngleFollowRecord_OrientationPhase, a0
    movea.l  #SevenForce_BlasterJointAngleRow, a1
SevenForce_LoadBlasterJointAngles_NextRecord:
    move.w  (a1)+, (a0)
    lea.l  ObjectRecordSize(a0), a0
    dbra  d7, SevenForce_LoadBlasterJointAngles_NextRecord
    rts

/*
 * One +$56 angle per record, poured into fifteen records from $FFFFC9E0.
 */
SevenForce_BlasterJointAngleRow:
    .2byte  0x0120,0x0180,0x0100,0x0100,0x0180,0x0000,0x0000,0x0180
    .2byte  0x0180,0x0120,0x01C0,0x0040,0x0040,0x0040,0x00E0

SevenForce_AimSceneAngleAtTarget:
    jsr  PickTargetPlayerByFrameBit.l
    move.w  recScreenX(a0), d0
    move.w  recScreenY(a0), d1
    sub.w  recScreenX(a5), d0
    sub.w  recScreenY(a5), d1
    jsr  Angle_FromDeltaXY.l
    asr.w  #0x7, d2
    addi.w  #0x100, d2
    andi.w  #TrigWave_OffsetMask, d2
    move.w  d2, SevenForce_SceneMode.w
    rts
SevenForce_SpawnRadialBurstSpawnerAtRecord:
    jsr  FindFreeRecord_D400.l
    bne.opt  SevenForce_SpawnRadialBurstSpawnerAtRecord_NoFreeRecord
    move.w  #ObjectSelector_RadialBurstSpawner, recType(a0)
    move.w  (SevenForce_ChildRecordGrid+ObjectRecordSize*3+recScreenX).w, recScreenX(a0)
    move.w  (SevenForce_ChildRecordGrid+ObjectRecordSize*3+recScreenY).w, recScreenY(a0)
    move.w  SevenForce_AnglePhase(a5), d0
    addi.w  #0x100, d0
    andi.w  #TrigWave_OffsetMask, d0
    move.w  d0, RadialBurstSpawner_SpawnAngle(a0)
SevenForce_SpawnRadialBurstSpawnerAtRecord_NoFreeRecord:
    rts
SevenForce_PlaceSelfOnCircle:
    move.w  SevenForce_BlasterCircleRadius.w, d3
    movea.l  #SineTable, a0
    movea.l  #CosineTable, a1
    move.w  SevenForce_BlasterCircleAngle.w, d0
    andi.w  #TrigWave_OffsetMask, d0
    move.w  (a0, d0.w), d1
    move.w  (a1, d0.w), d2
    muls.w  d3, d1
    muls.w  d3, d2
    asl.l  #0x2, d1
    asl.l  #0x2, d2
    swap  d1
    swap  d2
    add.w  SevenForce_BlasterCircleCenterX.w, d2
    add.w  SevenForce_BlasterCircleCenterY.w, d1
    move.w  d2, recScreenX(a5)
    move.w  d1, recScreenY(a5)
    rts
SevenForce_UrchinFormSetup:
    movea.l  #SevenForce_AngleFollowPaletteBlock+0x24, a4
    jsr  PaletteFadePair_LoadFromStream.l
    addq.w  #0x4, SevenForce_LifecyclePhaseOffset(a5)
    move.w  #0x8, d7
    movea.l  #SevenForceUrchin_Descriptors, a0
    movea.l  #SevenForceUrchin_RadiusLimits, a1
    movea.l  #SevenForceUrchin_RecordParameters, a2
    movea.l  a5, a4
    jsr  AngleFollowRecordBatch_InitializeDefaults.l
    move.w  #0x7, d7
    movea.l  #SevenForceUrchin_SecondaryDescriptors, a0
    movea.l  #SevenForceUrchin_SecondaryRadiusLimits, a1
    movea.l  #SevenForceUrchin_SecondaryRecordParameters, a2
    jsr  AngleFollowRecordBatch_InitializeDefaults.l
    move.w  #ObjectSelector_SevenForce, recType(a5)
    move.w  #0x60, SevenForce_SequenceTimer(a5)
    move.w  #0x0, SevenForce_AngleBaseOrMotionPhase(a5)
    move.w  #0x0, SevenForce_AnglePhase(a5)
    move.w  DifficultySetting.w, d0
    movea.l  #SevenForce_LowThresholdByDifficultySetting, a0
    move.w  (a0, d0.w), SevenForce_SceneLowThreshold.w
    movea.l  #SevenForce_HighThresholdByDifficultySetting, a0
    move.w  (a0, d0.w), SevenForce_SceneHighThreshold.w
    move.b  #0xb5, d0
    jmp  SoundCommandQueue_Enqueue.l

/*
 * Indexed by DifficultySetting, the difficulty setting.
 */
SevenForce_LowThresholdByDifficultySetting:
    .2byte  0x00A0,0x00B0,0x00C0,0x00C0
/*
 * Indexed by DifficultySetting, the difficulty setting.
 */
SevenForce_HighThresholdByDifficultySetting:
    .2byte  0x0150,0x0140,0x0130,0x0130

SevenForce_FanAttackPrime:
    subq.w  #0x1, SevenForce_SequenceTimer(a5)
    bpl.opt  SevenForce_FanAttackPrime_UpdateFansWhileSequenceActive
    move.b  #0xd1, d0
    jsr  SoundCommandQueue_Enqueue.l
    move.w  #0x0, SevenForce_SequenceTimer(a5)
    addq.w  #0x4, SevenForce_LifecyclePhaseOffset(a5)
    move.w  #0x60, SevenForce_SceneSpawnTimer.w
    jsr  AngleFollowRecord_SetE020RenderAttributes.l
    move.b  #(1<<CollisionList2Bit|1<<CollisionList3Bit), recCollisionMembership(a5)
    move.l  #RecBounds(-32, 32, -32, 32), recSecondaryBoundsLocalTop(a5)
    move.w  #0x4, recDamage(a5)
SevenForce_FanAttackPrime_UpdateFansWhileSequenceActive:
    bsr.w  SevenForce_SetPrimaryJointAngleFan
    bra.w  SevenForce_SetSecondaryJointAngleFan
SevenForce_FanAttackSweep:
    subq.w  #0x1, SevenForce_SceneSpawnTimer.w
    bpl.opt  SevenForce_FanAttackSweep_ContinueFanSweep
    addq.w  #0x4, SevenForce_LifecyclePhaseOffset(a5)
SevenForce_FanAttackSweep_ContinueFanSweep:
    subq.w  #0x8, SevenForce_AnglePhase(a5)
    bsr.w  SevenForce_SetPrimaryJointAngleFan
    bsr.w  SevenForce_SetSecondaryJointAngleFan
    bra.w  SevenForce_TryUrchinLaunchBelowVitalityGate
SevenForce_FanAttackAscendToUpperGate:
    move.w  recScreenY(a5), d0
    cmp.w  SevenForce_SceneLowThreshold.w, d0
    bpl.opt  SevenForce_FanAttackAscendToUpperGate_ApplyVerticalAcceleration
    move.l  #0x0, recMotionY(a5)
    addq.w  #0x4, SevenForce_LifecyclePhaseOffset(a5)
    move.w  #0x4, SevenForce_SceneMode.w
    bra.opt  SevenForce_FanAttackAscendToUpperGate_ContinueFanSweep
SevenForce_FanAttackAscendToUpperGate_ApplyVerticalAcceleration:
    subi.l  #0x2000, recMotionY(a5)
SevenForce_FanAttackAscendToUpperGate_ContinueFanSweep:
    subq.w  #0x8, SevenForce_AnglePhase(a5)
    bsr.w  SevenForce_SetPrimaryJointAngleFan
    bsr.w  SevenForce_SetSecondaryJointAngleFan
    bra.w  SevenForce_TryUrchinLaunchBelowVitalityGate
SevenForce_FanAttackHorizontalSweep:
    move.w  #0x0, SevenForce_AngleBaseOrMotionPhase(a5)
    btst  #SevenForce_SweepNegBit, SevenForce_SceneFlagByte.w
    bne.opt  SevenForce_FanAttackHorizontalSweep_MoveTowardNegativeSide
    cmpi.w  #0x100, recScreenY(a5)
    bmi.opt  SevenForce_FanAttackHorizontalSweep_MoveTowardPositiveSide
    move.w  #0x100, SevenForce_AngleBaseOrMotionPhase(a5)
SevenForce_FanAttackHorizontalSweep_MoveTowardPositiveSide:
    addi.l  #0x2000, recMotionX(a5)
    cmpi.w  #0x150, recScreenX(a5)
    bmi.opt  SevenForce_FanAttackHorizontalSweep_ContinueFanSweep
    move.w  #0x150, recScreenX(a5)
    bra.opt  SevenForce_FanAttackHorizontalSweep_OnHorizontalBoundary
SevenForce_FanAttackHorizontalSweep_MoveTowardNegativeSide:
    cmpi.w  #0x100, recScreenY(a5)
    bpl.opt  SevenForce_FanAttackHorizontalSweep_ApplyNegativeHorizontalAcceleration
    move.w  #0x100, SevenForce_AngleBaseOrMotionPhase(a5)
SevenForce_FanAttackHorizontalSweep_ApplyNegativeHorizontalAcceleration:
    subi.l  #0x2000, recMotionX(a5)
    cmpi.w  #0xf0, recScreenX(a5)
    bpl.opt  SevenForce_FanAttackHorizontalSweep_ContinueFanSweep
    move.w  #0xf0, recScreenX(a5)
    bra.w  SevenForce_FanAttackHorizontalSweep_OnHorizontalBoundary
SevenForce_FanAttackHorizontalSweep_OnHorizontalBoundary:
    move.b  #0xa6, d0
    jsr  SoundCommandQueue_Enqueue.l
    move.l  #0x0, recMotionX(a5)
    subq.w  #0x1, SevenForce_SceneMode.w
    bpl.opt  SevenForce_FanAttackHorizontalSweep_ContinueFanSweep
    btst  #0x0, RandomState_Byte1.w
    bne.opt  SevenForce_FanAttackHorizontalSweep_ContinueFanSweep
    move.w  #0x10c, d0
    cmpi.w  #0x100, recScreenY(a5)
    bmi.opt  SevenForce_FanAttackHorizontalSweep_AdjustRestartHeight
    addq.w  #0x8, d0
SevenForce_FanAttackHorizontalSweep_AdjustRestartHeight:
    cmpi.w  #0x120, recScreenX(a5)
    bmi.opt  SevenForce_FanAttackHorizontalSweep_AdjustRestartPosition
    addq.w  #0x4, d0
SevenForce_FanAttackHorizontalSweep_AdjustRestartPosition:
    move.w  d0, SevenForce_SceneMode.w
    move.w  #0x8, SevenForce_SceneAngle.w
    move.w  #0xf, SevenForce_SceneStepTimer.w
    addq.w  #0x4, SevenForce_LifecyclePhaseOffset(a5)
SevenForce_FanAttackHorizontalSweep_ContinueFanSweep:
    subq.w  #0x8, SevenForce_AnglePhase(a5)
    bsr.w  SevenForce_SetPrimaryJointAngleFan
    bsr.w  SevenForce_SetSecondaryJointAngleFan
    bra.w  SevenForce_TryUrchinLaunchBelowVitalityGate
SevenForce_FanAttackAngleSweep:
    cmpi.w  #0x18, SevenForce_SceneAngle.w
    bpl.opt  SevenForce_FanAttackAngleSweep_ContinueAngleSweep
    move.w  SceneFrameCounter.w, d0
    andi.w  #0x1, d0
    bne.opt  SevenForce_FanAttackAngleSweep_ContinueAngleSweep
    addq.w  #0x2, SevenForce_SceneAngle.w
SevenForce_FanAttackAngleSweep_ContinueAngleSweep:
    addq.w  #0x4, SevenForce_AngleBaseOrMotionPhase(a5)
    andi.w  #TrigWave_OffsetMask, SevenForce_AngleBaseOrMotionPhase(a5)
    subq.w  #0x1, SevenForce_SceneStepTimer.w
    bpl.w  SevenForce_UpdateUrchinFansAndCheckVitality
    move.w  #0xf, SevenForce_SceneStepTimer.w
    move.w  SevenForce_SceneMode.w, SevenForce_LifecyclePhaseOffset(a5)
    bra.w  SevenForce_UpdateUrchinFansAndCheckVitality
/* Position selection supplies four entries; left/right copies are deliberately
 * identical. Positive Y descends toward the high-Y gate, negative Y ascends
 * toward the low-Y gate. Keep both native copies and their phase slots. */
SevenForce_FanAttackDescendLeftEntry:
    move.w  recScreenY(a5), d0
    cmp.w  SevenForce_SceneHighThreshold.w, d0
    bmi.opt  SevenForce_FanAttackDescendLeftEntry_ContinueDescent
    move.l  #0x0, recMotionY(a5)
    move.w  #SevenForce_Phase_FanAttackReverse, SevenForce_LifecyclePhaseOffset(a5)
    bra.w  SevenForce_UpdateUrchinFansAndCheckVitality
SevenForce_FanAttackDescendLeftEntry_ContinueDescent:
    addi.l  #0x2000, recMotionY(a5)
    bra.w  SevenForce_UpdateUrchinFansAndCheckVitality
SevenForce_FanAttackDescendRightEntry:
    move.w  recScreenY(a5), d0
    cmp.w  SevenForce_SceneHighThreshold.w, d0
    bmi.opt  SevenForce_FanAttackDescendRightEntry_ContinueDescent
    move.l  #0x0, recMotionY(a5)
    move.w  #SevenForce_Phase_FanAttackReverse, SevenForce_LifecyclePhaseOffset(a5)
    bra.w  SevenForce_UpdateUrchinFansAndCheckVitality
SevenForce_FanAttackDescendRightEntry_ContinueDescent:
    addi.l  #0x2000, recMotionY(a5)
    bra.w  SevenForce_UpdateUrchinFansAndCheckVitality
SevenForce_FanAttackAscendLeftEntry:
    move.w  recScreenY(a5), d0
    cmp.w  SevenForce_SceneLowThreshold.w, d0
    bpl.opt  SevenForce_FanAttackAscendLeftEntry_ContinueAscent
    move.l  #0x0, recMotionY(a5)
    move.w  #SevenForce_Phase_FanAttackReverse, SevenForce_LifecyclePhaseOffset(a5)
    bra.w  SevenForce_UpdateUrchinFansAndCheckVitality
SevenForce_FanAttackAscendLeftEntry_ContinueAscent:
    subi.l  #0x2000, recMotionY(a5)
    bra.w  SevenForce_UpdateUrchinFansAndCheckVitality
SevenForce_FanAttackAscendRightEntry:
    move.w  recScreenY(a5), d0
    cmp.w  SevenForce_SceneLowThreshold.w, d0
    bpl.opt  SevenForce_FanAttackAscendRightEntry_ContinueAscent
    move.l  #0x0, recMotionY(a5)
    move.w  #SevenForce_Phase_FanAttackReverse, SevenForce_LifecyclePhaseOffset(a5)
    bra.w  SevenForce_UpdateUrchinFansAndCheckVitality
SevenForce_FanAttackAscendRightEntry_ContinueAscent:
    subi.l  #0x2000, recMotionY(a5)
    bra.w  SevenForce_UpdateUrchinFansAndCheckVitality
SevenForce_FanAttackReverse:
    cmpi.w  #0xa, SevenForce_SceneAngle.w
    bmi.opt  SevenForce_FanAttackReverse_ContinueAngleSweep
    move.w  SceneFrameCounter.w, d0
    andi.w  #0x1, d0
    bne.opt  SevenForce_FanAttackReverse_ContinueAngleSweep
    subq.w  #0x2, SevenForce_SceneAngle.w
SevenForce_FanAttackReverse_ContinueAngleSweep:
    subq.w  #0x4, SevenForce_AngleBaseOrMotionPhase(a5)
    andi.w  #TrigWave_OffsetMask, SevenForce_AngleBaseOrMotionPhase(a5)
    subq.w  #0x1, SevenForce_SceneStepTimer.w
    bpl.w  SevenForce_UpdateUrchinFansAndCheckVitality
    move.w  #0x2, SevenForce_SceneMode.w
    move.w  #SevenForce_Phase_FanAttackHorizontalSweep, SevenForce_LifecyclePhaseOffset(a5)
    bra.w  SevenForce_UpdateUrchinFansAndCheckVitality
SevenForce_FanAttackLaunchCharge:
    addq.w  #0x4, SevenForce_SequenceTimer(a5)
    addq.w  #0x8, SevenForce_AnglePhase(a5)
    andi.w  #TrigWave_OffsetMask, SevenForce_AnglePhase(a5)
    move.w  SevenForce_AngleBaseOrMotionPhase(a5), d0
    add.w  SevenForce_SceneStepTimer.w, d0
    andi.w  #TrigWave_OffsetMask, d0
    move.w  d0, SevenForce_AngleBaseOrMotionPhase(a5)
    cmpi.w  #0x80, SevenForce_SequenceTimer(a5)
    bmi.opt  SevenForce_FanAttackLaunchCharge_ContinueLaunchCharge
    addq.w  #0x4, SevenForce_LifecyclePhaseOffset(a5)
    move.w  #0x120, recScreenX(a5)
    move.w  #0xa0, recScreenY(a5)
    move.l  SevenForce_SceneMode.w, recMotionY(a5)
    move.w  #0x60, SevenForce_SequenceTimer(a5)
    move.w  #0x0, SevenForce_AngleBaseOrMotionPhase(a5)
    move.w  #0x0, SevenForce_AnglePhase(a5)
SevenForce_FanAttackLaunchCharge_ContinueLaunchCharge:
    rts
SevenForce_FanAttackLaunchWindow:
    subq.w  #0x2, SevenForce_SequenceTimer(a5)
    bpl.opt  SevenForce_FanAttackLaunchWindow_WaitForLaunchWindow
    move.w  #0x0, SevenForce_SequenceTimer(a5)
    move.w  #0x20, SevenForce_SceneSpawnTimer.w
    addq.w  #0x4, SevenForce_LifecyclePhaseOffset(a5)
    move.b  #(1<<CollisionList2Bit|1<<CollisionList3Bit), recCollisionMembership(a5)
    clr.l  recMotionY(a5)
    move.b  #0xd1, d0
    jsr  SoundCommandQueue_Enqueue.l
SevenForce_FanAttackLaunchWindow_WaitForLaunchWindow:
    rts
SevenForce_FanAttackSpawnDelay:
    subq.w  #0x2, SevenForce_AnglePhase(a5)
    andi.w  #TrigWave_OffsetMask, SevenForce_AnglePhase(a5)
    subq.w  #0x1, SevenForce_SceneSpawnTimer.w
    bpl.opt  SevenForce_FanAttackSpawnDelay_ContinueSpawnDelay
    move.w  RandomState.w, d0
    andi.w  #0x7, d0
    bne.opt  SevenForce_FanAttackSpawnDelay_BeginEscapeVector
    bra.w  SevenForce_BeginUrchinLaunchWithRandomSpeed
SevenForce_FanAttackSpawnDelay_BeginEscapeVector:
    addq.w  #0x4, SevenForce_LifecyclePhaseOffset(a5)
    move.w  #0x58, SevenForce_SceneSpawnTimer.w
    move.w  #0x0, SevenForce_SceneRandomTimer.w
    move.w  #0x0, SevenForce_SceneHoldTimer.w
    bsr.w  SevenForce_SpawnUrchinLinkedFollowers
SevenForce_FanAttackSpawnDelay_ContinueSpawnDelay:
    rts
SevenForce_FanAttackOrbit:
    subq.w  #0x1, SevenForce_SceneSpawnTimer.w
    bpl.opt  SevenForce_FanAttackOrbit_ContinueOrbit
    addq.w  #0x4, SevenForce_LifecyclePhaseOffset(a5)
    move.w  #0x40, SevenForce_SceneSpawnTimer.w
    move.b  #0xba, d0
    jmp  SoundCommandQueue_Enqueue.l
SevenForce_FanAttackOrbit_ContinueOrbit:
    move.w  SevenForce_AnglePhase(a5), d0
    add.w  SevenForce_SceneHoldTimer.w, d0
    andi.w  #TrigWave_OffsetMask, d0
    move.w  d0, SevenForce_AnglePhase(a5)
    subq.w  #0x1, SevenForce_SceneRandomTimer.w
    bpl.opt  SevenForce_FanAttackOrbit_HoldRandomStep
    move.b  RandomState.w, d0
    andi.w  #0x1f, d0
    addq.w  #0x8, d0
    move.w  d0, SevenForce_SceneRandomTimer.w
    move.w  RandomState.w, d0
    andi.w  #0xe, d0
    movea.l  #SevenForce_AngleStepByRandom, a0
    move.w  (a0, d0.w), SevenForce_SceneHoldTimer.w
SevenForce_FanAttackOrbit_HoldRandomStep:
    rts

/*
 * Indexed by RandomState masked to $E.
 */
SevenForce_AngleStepByRandom:
    .2byte  0x0004,0x0010,0x000C,0x0002,0xFFFE,0xFFF8,0xFFF0,0xFFFA

SevenForce_FanAttackPatternDelay:
    subq.w  #0x1, SevenForce_SceneSpawnTimer.w
    bpl.opt  SevenForce_FanAttackPatternDelay_WaitForNextPattern
    move.w  #SevenForce_Phase_FanAttackSpawnDelay, SevenForce_LifecyclePhaseOffset(a5)
    move.w  #0x20, SevenForce_SceneSpawnTimer.w
SevenForce_FanAttackPatternDelay_WaitForNextPattern:
    rts
/*
 * Interleave two four-angle fans in child slots 8..15.
 * @output A0.l address just past the eighth angle at CFD6
 * @output D0.w=$240, high word zero
 * @output D1.w=$80
 * @output D2.w=$3C
 * @output D7.w=$FFFF
 * @effect +$56 WORDs only: $40/$3C, $C0/$BC, $140/$13C, $1C0/$1BC
 * @note D1/D2/D7 high words retained. Final AND sets N=Z=V=C=0; X is from
 *       the last addition. All other GP/SP preserved; no hardware submission.
 */
SevenForce_SetSecondaryJointAngleFan:
    moveq  #64, d0
    move.w  #0x3c, d2
    movea.w  #SevenForce_ChildRecordGrid+ObjectRecordSize*8+AngleFollowRecord_OrientationPhase, a0
    bra.opt  SevenForce_SetAngleFan_InitializePairLoop
/*
 * Interleave two four-angle fans in child slots 0..7.
 * @output A0.l address just past the eighth angle at CCD6
 * @output D0.w=$200, high word zero
 * @output D1.w=$80
 * @output D2.w=$1FC
 * @output D7.w=$FFFF
 * @effect +$56 WORDs only: $0/$1FC, $80/$7C, $100/$FC, $180/$17C
 * @note D1/D2/D7 high words retained. Final AND sets N=V=C=0, Z clear;
 *       X is from the last addition. All other GP/SP preserved; no allocation.
 */
SevenForce_SetPrimaryJointAngleFan:
    moveq  #0, d0
    move.w  #0x1fc, d2
    movea.w  #SevenForce_ChildRecordGrid+AngleFollowRecord_OrientationPhase, a0
SevenForce_SetAngleFan_InitializePairLoop:
    move.w  #0x80, d1
    move.w  #0x3, d7
SevenForce_SetAngleFan_StorePairAndAdvance:
    move.w  d0, (a0)
    lea.l  ObjectRecordSize(a0), a0
    move.w  d2, (a0)
    lea.l  ObjectRecordSize(a0), a0
    add.w  d1, d0
    add.w  d1, d2
    andi.w  #TrigWave_OffsetMask, d2
    dbra  d7, SevenForce_SetAngleFan_StorePairAndAdvance
    rts
/* Signed stored vitality below 1500 enters phase $120. Equality does not.
 * The health-gated entry overwrites the random launch speed with exactly +1;
 * the later random restart retains the selected speed. No elapsed-time test. */
SevenForce_TryUrchinLaunchBelowVitalityGate:
    cmpi.w  #SevenForce_UrchinLaunchVitalityGate, recVitality(a5)
    bpl.opt  SevenForce_TryUrchinLaunchBelowVitalityGate_KeepSequence
    bsr.opt  SevenForce_BeginUrchinLaunchWithRandomSpeed
    move.l  #0x10000, SevenForce_SceneMode.w
SevenForce_TryUrchinLaunchBelowVitalityGate_KeepSequence:
    rts
SevenForce_BeginUrchinLaunchWithRandomSpeed:
    move.w  #SevenForce_Phase_FanAttackLaunchCharge, SevenForce_LifecyclePhaseOffset(a5)
    move.b  #CollisionMembership_None, recCollisionMembership(a5)
    move.w  RandomState.w, d0
    andi.w  #0xc, d0
    movea.l  #SevenForce_UrchinLaunchSpeedByRandom, a0
    move.l  (a0, d0.w), SevenForce_SceneMode.w
    move.w  SceneFrameCounter.w, d0
    andi.w  #0x6, d0
    movea.l  #SevenForce_UrchinLaunchAngleStepByFrame, a0
    move.w  (a0, d0.w), SevenForce_SceneStepTimer.w
    move.l  #0x0, recMotionX(a5)
    move.l  #0x0, recMotionY(a5)
    move.w  #0x0, SevenForce_AngleBaseOrMotionPhase(a5)
    move.w  #0x0, SevenForce_AnglePhase(a5)
    rts

/*
 * Indexed by the scene frame counter SceneFrameCounter masked to $6.
 */
SevenForce_UrchinLaunchAngleStepByFrame:
    .2byte  0x0000,0x01F8,0x0004,0x00F8
/*
 * Indexed by RandomState masked to $C.
 */
SevenForce_UrchinLaunchSpeedByRandom:
    .4byte  0x00010000,0x00020000,0x00030000,0x00020000

SevenForce_UpdateUrchinFansAndCheckVitality:
    move.w  SceneFrameCounter.w, d0
    andi.w  #0x3, d0
    bne.opt  SevenForce_UpdateUrchinFansAndCheckVitality_ApplyTargetAngle
    move.b  #0xc7, d0
    jsr  SoundCommandQueue_Enqueue.l
SevenForce_UpdateUrchinFansAndCheckVitality_ApplyTargetAngle:
    move.w  SevenForce_AnglePhase(a5), d0
    sub.w  SevenForce_SceneAngle.w, d0
    andi.w  #TrigWave_OffsetMask, d0
    move.w  d0, SevenForce_AnglePhase(a5)
    bsr.w  SevenForce_SetPrimaryJointAngleFan
    bsr.w  SevenForce_SetSecondaryJointAngleFan
    bra.w  SevenForce_TryUrchinLaunchBelowVitalityGate
/* Attempt min((random&3)+difficultyOffset,7)+1 births, not one per player.
 * Stop at first full-pool result. Only selector and WORD link are written;
 * links walk CA40,CB00,... at a $C0 stride. The loaded A2 row is never read. */
SevenForce_SpawnUrchinLinkedFollowers:
    move.w  RandomState.w, d7
    andi.w  #0x3, d7
    add.w  DifficultySetting.w, d7
    cmpi.w  #0x7, d7
    bmi.opt  SevenForce_SpawnUrchinLinkedFollowers_ClampSpawnCount
    move.w  #0x7, d7
SevenForce_SpawnUrchinLinkedFollowers_ClampSpawnCount:
    movea.w  #FixedRecordC9E0+ObjectRecordSize, a1
    movea.l  #SevenForce_PolarFormationLinkedFollowerRecordAddressRow, a2
SevenForce_SpawnUrchinLinkedFollowers_NextRecord:
    jsr  FindFreeRecord_D400.l
    bne.opt  SevenForce_SpawnUrchinLinkedFollowers_Done
    move.w  #ObjectSelector_PolarFormationLinkedFollower, recType(a0)
    move.w  a1, PolarFormation_LinkedFollower_LinkedRecordPointer(a0)
    lea.l  SevenForce_PolarFormationLinkedFollowerRecordPoolStride(a1), a1
    dbra  d7, SevenForce_SpawnUrchinLinkedFollowers_NextRecord
SevenForce_SpawnUrchinLinkedFollowers_Done:
    rts

/*
 * Retained unused candidate-link row. The constructor loads its address into
 * A2 but derives every actual link by stepping A1, never reading this row.
 */
SevenForce_PolarFormationLinkedFollowerRecordAddressRow:
    .2byte  0xCA40,0xCBC0,0xCB00,0xCC80,0xCD40,0xCEC0,0xCE00,0xCF80

SevenForce_CrabFormSetup:
    move.b  #0xb2, d0
    jsr  SoundCommandQueue_Enqueue.l
    movea.l  #SharedAngleFollow_PaletteData+0x0C, a4
    jsr  PaletteFadePair_LoadFromStream.l
    addq.w  #0x4, SevenForce_LifecyclePhaseOffset(a5)
    move.w  #0x16, d7
    movea.l  #SevenForceCrab_Descriptors, a0
    movea.l  #SevenForceCrab_RadiusLimits, a1
    movea.l  #SevenForceCrab_RecordParameters, a2
    movea.l  a5, a4
    jsr  AngleFollowRecordBatch_InitializeDefaults.l
    move.w  #ObjectSelector_SevenForce, recType(a5)
    move.w  #0x100, SevenForce_SequenceTimer(a5)
    move.w  #0x0, SevenForce_AngleBaseOrMotionPhase(a5)
    move.w  #0x180, SevenForce_AnglePhase(a5)
    move.w  #0x0, SevenForce_SceneSpawnTimer.w
    move.w  #0x0, SevenForce_SceneRandomTimer.w
    move.w  #0x0, SevenForce_SceneMode.w
    move.w  #0x0, SevenForce_SceneAngleTarget.w
    move.w  #0x0, SevenForce_SceneHoldTimer.w
    move.w  #0x20, SevenForce_SceneDirection.w
    rts
SevenForce_RecordQueueReveal:
    subq.w  #0x2, SevenForce_SequenceTimer(a5)
    bpl.opt  SevenForce_RecordQueueReveal_DispatchAngleRowFill
    move.b  #0xd1, d0
    jsr  SoundCommandQueue_Enqueue.l
    move.w  #0x0, SevenForce_SequenceTimer(a5)
    addq.w  #0x4, SevenForce_LifecyclePhaseOffset(a5)
    move.w  #0x80, SevenForce_SceneSpawnTimer.w
    move.b  #(1<<CollisionList2Bit|1<<CollisionList3Bit), recCollisionMembership(a5)
    move.l  #RecBounds(-96, 96, -128, 12), recSecondaryBoundsLocalTop(a5)
    move.l  #RecBounds(-64, 64, -16, 16), recPrimaryBoundsLocalTop(a5)
    move.w  #0x8, recDamage(a5)
SevenForce_RecordQueueReveal_DispatchAngleRowFill:
    bra.opt  SevenForce_LoadCrabJointAngles
SevenForce_RecordQueuePulse:
    bsr.w  SevenForce_QueueFormationSelectorIntoD400Row
    bsr.w  SevenForce_OscillateHorizontalVelocity
    bra.opt  SevenForce_ApplyCrabRadiusWave
/*
 * @output A0.l child-grid angle address+22*$60
 * @output A1.l end of the twenty-two-WORD Crab row
 * @output D7.w=$FFFF, high word retained
 * @effect fixed child slots 0..21 receive +$56 only, regardless of selector
 * @note No allocation/phase/other-field writes. All other GP/SP preserved;
 *       CCR from the last WORD store, X unchanged, not a completion result.
 */
SevenForce_LoadCrabJointAngles:
    move.w  #0x15, d7
    movea.w  #SevenForce_ChildRecordGrid+AngleFollowRecord_OrientationPhase, a0
    movea.l  #SevenForce_CrabJointAngleRow, a1
SevenForce_LoadCrabJointAngles_NextRecord:
    move.w  (a1)+, (a0)
    lea.l  ObjectRecordSize(a0), a0
    dbra  d7, SevenForce_LoadCrabJointAngles_NextRecord
    rts

/*
 * One +$56 angle per record, poured into twenty-two records from $FFFFC9E0.
 */
SevenForce_CrabJointAngleRow:
    .2byte  0x0150,0x0100,0x00C0,0x0100,0x00C0,0x0140,0x0120,0x00A0
    .2byte  0x0090,0x0080,0x0180,0x01B0,0x0000,0x0040,0x0000,0x0040
    .2byte  0x01C0,0x01E0,0x0060,0x0070,0x0080,0x0180

/*
 * Advance the Crab radius waveform, then overwrite sixteen joint radii.
 * @trash D0 D1 D2 D3 D4
 * @effect scene waveform direction/phase and child radius-progress WORDs
 * @note Zero direction raises phase by 2 to $40, any nonzero lowers by 8 to 0.
 *       Descent resets direction only after underflow, so zero is written on
 *       two consecutive calls at that turn; a zero-seeded cycle takes 41 calls.
 *       Bases are eight joint radius limits (+$52), not saved coordinates.
 *       Signed shifts generate phase/4,/8,/16,/32; wrapped WORD sums go to
 *       radius progress (+$54), mirrored into eight paired slots. Coordinates
 *       remain untouched here; each follower consumes the new radius later.
 *       All address registers/SP preserved; no sound/allocation/VDP, CCR varies.
 */
SevenForce_ApplyCrabRadiusWave:
    move.w  SevenForce_CrabRadiusWaveDirection.w, d0
    bne.opt  SevenForce_ApplyCrabRadiusWave_LowerTiltPhase
    addq.w  #0x2, SevenForce_CrabRadiusWavePhase.w
    cmpi.w  #0x40, SevenForce_CrabRadiusWavePhase.w
    bmi.opt  SevenForce_ApplyCrabRadiusWave_ApplyScaledOffsets
    move.w  #0x2, SevenForce_CrabRadiusWaveDirection.w
    move.w  #0x40, SevenForce_CrabRadiusWavePhase.w
    bra.opt  SevenForce_ApplyCrabRadiusWave_ApplyScaledOffsets
SevenForce_ApplyCrabRadiusWave_LowerTiltPhase:
    subq.w  #0x8, SevenForce_CrabRadiusWavePhase.w
    bpl.opt  SevenForce_ApplyCrabRadiusWave_ApplyScaledOffsets
    move.w  #0x0, SevenForce_CrabRadiusWaveDirection.w
    move.w  #0x0, SevenForce_CrabRadiusWavePhase.w
SevenForce_ApplyCrabRadiusWave_ApplyScaledOffsets:
    move.w  SevenForce_CrabRadiusWavePhase.w, d0
    asr.w  #0x2, d0
    move.w  d0, d1
    asr.w  #0x1, d1
    move.w  d1, d2
    asr.w  #0x1, d2
    move.w  d2, d3
    asr.w  #0x1, d3
    move.w  (SevenForce_ChildRecordGrid+ObjectRecordSize*1+AngleFollowRecord_DistanceLimit).w, d4
    add.w  d1, d4
    move.w  d4, (SevenForce_ChildRecordGrid+ObjectRecordSize*1+AngleFollowRecord_DistanceProgress).w
    move.w  d4, (SevenForce_ChildRecordGrid+ObjectRecordSize*12+AngleFollowRecord_DistanceProgress).w
    move.w  (SevenForce_ChildRecordGrid+ObjectRecordSize*3+AngleFollowRecord_DistanceLimit).w, d4
    add.w  d2, d4
    move.w  d4, (SevenForce_ChildRecordGrid+ObjectRecordSize*3+AngleFollowRecord_DistanceProgress).w
    move.w  d4, (SevenForce_ChildRecordGrid+ObjectRecordSize*14+AngleFollowRecord_DistanceProgress).w
    move.w  (SevenForce_ChildRecordGrid+ObjectRecordSize*2+AngleFollowRecord_DistanceLimit).w, d4
    sub.w  d0, d4
    move.w  d4, (SevenForce_ChildRecordGrid+ObjectRecordSize*2+AngleFollowRecord_DistanceProgress).w
    move.w  d4, (SevenForce_ChildRecordGrid+ObjectRecordSize*13+AngleFollowRecord_DistanceProgress).w
    move.w  (SevenForce_ChildRecordGrid+ObjectRecordSize*4+AngleFollowRecord_DistanceLimit).w, d4
    sub.w  d1, d4
    move.w  d4, (SevenForce_ChildRecordGrid+ObjectRecordSize*4+AngleFollowRecord_DistanceProgress).w
    move.w  d4, (SevenForce_ChildRecordGrid+ObjectRecordSize*15+AngleFollowRecord_DistanceProgress).w
    move.w  (SevenForce_ChildRecordGrid+ObjectRecordSize*10+AngleFollowRecord_DistanceLimit).w, d4
    sub.w  d0, d4
    move.w  d4, (SevenForce_ChildRecordGrid+ObjectRecordSize*10+AngleFollowRecord_DistanceProgress).w
    move.w  d4, (SevenForce_ChildRecordGrid+ObjectRecordSize*21+AngleFollowRecord_DistanceProgress).w
    move.w  (SevenForce_ChildRecordGrid+ObjectRecordSize*5+AngleFollowRecord_DistanceLimit).w, d4
    sub.w  d3, d4
    move.w  d4, (SevenForce_ChildRecordGrid+ObjectRecordSize*5+AngleFollowRecord_DistanceProgress).w
    move.w  d4, (SevenForce_ChildRecordGrid+ObjectRecordSize*16+AngleFollowRecord_DistanceProgress).w
    move.w  (SevenForce_ChildRecordGrid+ObjectRecordSize*7+AngleFollowRecord_DistanceLimit).w, d4
    sub.w  d2, d4
    move.w  d4, (SevenForce_ChildRecordGrid+ObjectRecordSize*7+AngleFollowRecord_DistanceProgress).w
    move.w  d4, (SevenForce_ChildRecordGrid+ObjectRecordSize*18+AngleFollowRecord_DistanceProgress).w
    move.w  (SevenForce_ChildRecordGrid+ObjectRecordSize*9+AngleFollowRecord_DistanceLimit).w, d4
    sub.w  d1, d4
    move.w  d4, (SevenForce_ChildRecordGrid+ObjectRecordSize*9+AngleFollowRecord_DistanceProgress).w
    move.w  d4, (SevenForce_ChildRecordGrid+ObjectRecordSize*20+AngleFollowRecord_DistanceProgress).w
    rts
SevenForce_OscillateHorizontalVelocity:
    move.w  SevenForce_SceneMode.w, d0
    bne.opt  SevenForce_OscillateHorizontalVelocity_AccelerateRight
    btst  #0x7, recMotionX(a5)
    beq.opt  SevenForce_OscillateHorizontalVelocity_DecelerateLeft
    cmpi.l  #-0x10000, recMotionX(a5)
    bmi.opt  SevenForce_OscillateHorizontalVelocity_CheckLeftBoundary
SevenForce_OscillateHorizontalVelocity_DecelerateLeft:
    subi.l  #0x2000, recMotionX(a5)
SevenForce_OscillateHorizontalVelocity_CheckLeftBoundary:
    cmpi.w  #0xd0, recScreenX(a5)
    bpl.opt  SevenForce_OscillateHorizontalVelocity_ContinueCurrentSweep
    move.w  #0x2, SevenForce_SceneMode.w
SevenForce_OscillateHorizontalVelocity_ContinueCurrentSweep:
    rts
SevenForce_OscillateHorizontalVelocity_AccelerateRight:
    btst  #0x7, recMotionX(a5)
    bne.opt  SevenForce_OscillateHorizontalVelocity_AccelerateRightStep
    cmpi.l  #0x20000, recMotionX(a5)
    bpl.opt  SevenForce_OscillateHorizontalVelocity_CheckRightBoundary
SevenForce_OscillateHorizontalVelocity_AccelerateRightStep:
    addi.l  #0x1000, recMotionX(a5)
SevenForce_OscillateHorizontalVelocity_CheckRightBoundary:
    cmpi.w  #0xdc, recScreenX(a5)
    bmi.opt  SevenForce_OscillateHorizontalVelocity_ContinueCurrentSweep
    move.w  #0x0, SevenForce_SceneMode.w
    rts
SevenForce_QueueFormationSelectorIntoD400Row:
    cmpi.w  #0x8, SevenForce_SceneAngleTarget.w
    beq.opt  SevenForce_QueueFormationSelectorIntoD400Row_CheckPeriod
    subq.w  #0x1, SevenForce_SceneHoldTimer.w
    bpl.opt  SevenForce_QueueFormationSelectorIntoD400Row_CheckPeriod
    addq.w  #0x2, SevenForce_SceneAngleTarget.w
    movea.l  #SevenForce_QueuedFormationSelectorByStep, a0
    move.w  SevenForce_SceneAngleTarget.w, d0
    move.w  (a0, d0.w), SevenForce_SceneStepTimer.w
    movea.l  #SevenForce_CrabQueueDelayByRank, a0
    move.w  RunningRank.w, d0
    move.w  (a0, d0.w), SevenForce_SceneHoldTimer.w
SevenForce_QueueFormationSelectorIntoD400Row_CheckPeriod:
    subq.w  #0x1, SevenForce_SceneDirection.w
    bpl.opt  SevenForce_QueueFormationSelectorIntoD400Row_ReturnWithoutStore
    movea.l  #SevenForce_CrabQueuePeriodByRank, a0
    move.w  RunningRank.w, d0
    move.w  (a0, d0.w), SevenForce_SceneDirection.w
    movea.w  #ObjectPoolD400Start, a0
    move.w  recType(a0), d0
    beq.opt  SevenForce_QueueFormationSelectorIntoD400Row_StoreQueuedSelector
    lea.l  ObjectRecordSize(a0), a0
    move.w  recType(a0), d0
    beq.opt  SevenForce_QueueFormationSelectorIntoD400Row_StoreQueuedSelector
    lea.l  ObjectRecordSize(a0), a0
    move.w  recType(a0), d0
    beq.opt  SevenForce_QueueFormationSelectorIntoD400Row_StoreQueuedSelector
    lea.l  ObjectRecordSize(a0), a0
    move.w  recType(a0), d0
    bne.opt  SevenForce_QueueFormationSelectorIntoD400Row_ReturnWithoutStore
SevenForce_QueueFormationSelectorIntoD400Row_StoreQueuedSelector:
    cmpi.w  #0x8, SevenForce_SceneAngleTarget.w
    beq.opt  SevenForce_QueueFormationSelectorIntoD400Row_StoreRandomSelector
    move.w  SevenForce_SceneStepTimer.w, recType(a0)
    rts
SevenForce_QueueFormationSelectorIntoD400Row_StoreRandomSelector:
    movea.l  #SevenForce_QueuedFormationSelectorByStep, a1
    move.w  RandomState.w, d0
    andi.w  #0x6, d0
    move.w  (a1, d0.w), recType(a0)
SevenForce_QueueFormationSelectorIntoD400Row_ReturnWithoutStore:
    rts

/*
 * Indexed by $FFFF920E, and separately RandomState masked to $6.
 */
SevenForce_QueuedFormationSelectorByStep:
    .2byte  ObjectSelector_LinkedFormationThresholdController,ObjectSelector_LinkedFormationThresholdController,ObjectSelector_LinkedFormationAnimatedCarrier,ObjectSelector_LinkedFormationProfilePair,ObjectSelector_EmptyRecord
/*
 * Indexed by RunningRank, the dynamic running-rank offset.
 */
SevenForce_CrabQueueDelayByRank:
    .2byte  0x0140,0x0100,0x00C0,0x0080,0x0060,0x0040,0x0030,0x0020
/*
 * Indexed by RunningRank, the dynamic running-rank offset.
 */
SevenForce_CrabQueuePeriodByRank:
    .2byte  0x0048,0x0044,0x0042,0x0040,0x003C,0x0038,0x0034,0x0030

SevenForce_EagleFormSetup:
    move.b  #0xb2, d0
    jsr  SoundCommandQueue_Enqueue.l
    movea.l  #SevenForce_AngleFollowPaletteBlock, a4
    jsr  PaletteFadePair_LoadFromStream.l
    addq.w  #0x4, SevenForce_LifecyclePhaseOffset(a5)
    move.w  #0x1d, d7
    movea.l  #SevenForceEagle_Descriptors, a0
    movea.l  #SevenForceEagle_RadiusLimits, a1
    movea.l  #SevenForceEagle_RecordParameters, a2
    movea.l  a5, a4
    jsr  AngleFollowRecordBatch_InitializeDefaults.l
    move.w  #ObjectSelector_SevenForce, recType(a5)
    move.w  #0xf8f8, (SevenForce_ChildRecordGrid+ObjectRecordSize*3+recSingleSpriteOffsets).w
    move.w  #0xfffe, recMotionY(a5)
    move.w  #0x40, SevenForce_SceneSpawnTimer.w
    bra.w  SevenForce_LoadEagleJointAngles
SevenForce_TransitionDescentAcceleration:
    subq.w  #0x1, SevenForce_SceneSpawnTimer.w
    bpl.opt  SevenForce_TransitionDescentAcceleration_ContinueDescentAcceleration
    addq.w  #0x4, SevenForce_LifecyclePhaseOffset(a5)
    jsr  AngleFollowRecord_SetE020RenderAttributes.l
SevenForce_TransitionDescentAcceleration_ContinueDescentAcceleration:
    addi.l  #0xbb8, recMotionY(a5)
    rts
SevenForce_TransitionDescentImpact:
    addi.l  #0xbb8, recMotionY(a5)
    cmpi.w  #0x170, recScreenY(a5)
    bmi.opt  SevenForce_TransitionDescentImpact_ContinueDescending
    move.b  #0xa6, d0
    jsr  SoundCommandQueue_Enqueue.l
    addq.w  #0x4, SevenForce_LifecyclePhaseOffset(a5)
    move.l  #0x0, recMotionY(a5)
    move.w  #0xffff, SevenForce_SceneMode.w
    move.w  #0x8, SevenForce_SceneAngle.w
    move.w  recScreenY(a5), SevenForce_SceneStepTimer.w
    move.w  #0x168, SevenForce_SceneRandomTimer.w
SevenForce_TransitionDescentImpact_ContinueDescending:
    rts
SevenForce_ScrollDescentEntry:
    bsr.w  SevenForce_ScrollRecordAnglesTowardTargets
SevenForce_ScrollDescentStep:
    bsr.w  SevenForce_StepHeightByPhase
    bne.opt  SevenForce_ScrollDescentStep_WaitForStepPhase
    addq.w  #0x4, SevenForce_LifecyclePhaseOffset(a5)
    move.w  #0x20, SevenForce_SceneSpawnTimer.w
SevenForce_ScrollDescentStep_WaitForStepPhase:
    rts
SevenForce_ScrollDescentDelay:
    subq.w  #0x1, SevenForce_SceneSpawnTimer.w
    bpl.opt  SevenForce_ScrollDescentDelay_WaitForSpawnTimer
    move.w  SevenForce_SceneRandomTimer.w, SevenForce_LifecyclePhaseOffset(a5)
    move.w  #0x0, SevenForce_SceneSpawnTimer.w
SevenForce_ScrollDescentDelay_WaitForSpawnTimer:
    rts
SevenForce_ScrollDescentReset:
    subq.w  #0x4, recScreenY(a5)
    cmpi.w  #0x150, recScreenY(a5)
    bpl.opt  SevenForce_ScrollDescentReset_ResetRecordWindowWhileDescending
    move.b  #0xa6, d0
    jsr  SoundCommandQueue_Enqueue.l
    move.w  #SevenForce_Phase_ScrollDescentStep, SevenForce_LifecyclePhaseOffset(a5)
    move.w  #0xffff, SevenForce_SceneMode.w
    move.w  #0x8, SevenForce_SceneAngle.w
    move.w  recScreenY(a5), SevenForce_SceneStepTimer.w
    move.w  #0x16c, SevenForce_SceneRandomTimer.w
    rts
SevenForce_ScrollDescentReset_ResetRecordWindowWhileDescending:
    move.b  #0x10, d0
    move.b  d0, (SevenForce_ChildRecordGrid+ObjectRecordSize*8+recCollisionMembership).w
    move.b  d0, (SevenForce_ChildRecordGrid+ObjectRecordSize*13+recCollisionMembership).w
    move.b  d0, (SevenForce_ChildRecordGrid+ObjectRecordSize*19+recCollisionMembership).w
    move.b  d0, (SevenForce_ChildRecordGrid+ObjectRecordSize*22+recCollisionMembership).w
    move.b  d0, (SevenForce_ChildRecordGrid+ObjectRecordSize*25+recCollisionMembership).w
    move.b  d0, (SevenForce_ChildRecordGrid+ObjectRecordSize*28+recCollisionMembership).w
    move.l  #0xf808f002, d0
    move.l  d0, (SevenForce_ChildRecordGrid+ObjectRecordSize*8+recSecondaryBoundsLocalTop).w
    move.l  d0, (SevenForce_ChildRecordGrid+ObjectRecordSize*13+recSecondaryBoundsLocalTop).w
    move.l  #0xfc04fc04, d0
    move.l  d0, (SevenForce_ChildRecordGrid+ObjectRecordSize*19+recSecondaryBoundsLocalTop).w
    move.l  d0, (SevenForce_ChildRecordGrid+ObjectRecordSize*22+recSecondaryBoundsLocalTop).w
    move.l  d0, (SevenForce_ChildRecordGrid+ObjectRecordSize*25+recSecondaryBoundsLocalTop).w
    move.l  d0, (SevenForce_ChildRecordGrid+ObjectRecordSize*28+recSecondaryBoundsLocalTop).w
    move.w  #0x8, d0
    move.w  d0, (SevenForce_ChildRecordGrid+ObjectRecordSize*8+recDamage).w
    move.w  d0, (SevenForce_ChildRecordGrid+ObjectRecordSize*13+recDamage).w
    move.w  d0, (SevenForce_ChildRecordGrid+ObjectRecordSize*19+recDamage).w
    move.w  d0, (SevenForce_ChildRecordGrid+ObjectRecordSize*22+recDamage).w
    move.w  d0, (SevenForce_ChildRecordGrid+ObjectRecordSize*25+recDamage).w
    move.w  d0, (SevenForce_ChildRecordGrid+ObjectRecordSize*28+recDamage).w
    rts
SevenForce_ScrollDescentTargetSetup:
    subq.w  #0x1, SevenForce_SceneSpawnTimer.w
    bpl.opt  SevenForce_ScrollDescentTargetSetup_WaitForSpawnTimer
    move.w  RandomState.w, d0
    andi.w  #0x3, d0
    beq.w  SevenForce_ScrollDescentTargetSetup_BeginTargetScroll
SevenForce_ScrollDescentTargetSetup_BeginTargetScroll:
    addq.w  #0x4, SevenForce_LifecyclePhaseOffset(a5)
    move.w  #0x10, SevenForce_SceneSpawnTimer.w
    move.w  #0x0, SevenForce_SceneAngleSelection.w
    bra.w  SevenForce_PickScrollTargets
SevenForce_ScrollDescentTargetSetup_WaitForSpawnTimer:
    rts
SevenForce_ScrollDescentTargetSweep:
    bsr.w  SevenForce_ScrollRecordAnglesTowardTargets
    subq.w  #0x4, recScreenY(a5)
    cmpi.w  #0x30, recScreenY(a5)
    bpl.opt  SevenForce_ScrollDescentTargetSweep_CheckHoldTimer
    bsr.w  SevenForce_LoadEagleJointAngles
    move.w  RandomState.w, d0
    andi.w  #0x3, d0
    beq.w  SevenForce_ScrollDescentTargetSweep_ConfigureDepartureAngles
SevenForce_ScrollDescentTargetSweep_ConfigureDepartureAngles:
    move.w  #SevenForce_Phase_ScrollDescentApproach, SevenForce_LifecyclePhaseOffset(a5)
    move.w  #0x80, SevenForce_SceneTargetAngle.w
    move.w  #0x180, SevenForce_SceneSecondaryAngleTarget.w
    move.w  #0x0, SevenForce_SceneSecondaryDirection.w
    move.w  #0x180, SevenForce_SceneTertiaryAngleTarget.w
    move.w  #0x0, SevenForce_SceneTertiaryDirection.w
    move.w  #0x0, SevenForce_AnglePhase(a5)
    rts
SevenForce_ScrollDescentTargetSweep_CheckHoldTimer:
    subq.w  #0x4, SevenForce_SceneSpawnTimer.w
    bpl.opt  SevenForce_ScrollDescentTargetSweep_WaitForHoldTimer
    move.b  #0xa6, d0
    jsr  SoundCommandQueue_Enqueue.l
    move.w  #SevenForce_Phase_ScrollDescentEntry, SevenForce_LifecyclePhaseOffset(a5)
    move.w  #0xffff, SevenForce_SceneMode.w
    move.w  #0x8, SevenForce_SceneAngle.w
    move.w  recScreenY(a5), SevenForce_SceneStepTimer.w
    move.w  #0x174, SevenForce_SceneRandomTimer.w
    movea.l  #SevenForce_EagleHoldByRank, a0
    move.w  RunningRank.w, d0
    move.w  (a0, d0.w), SevenForce_SceneHoldTimer.w
SevenForce_ScrollDescentTargetSweep_WaitForHoldTimer:
    rts

/*
 * Indexed by RunningRank, the dynamic running-rank offset.
 */
SevenForce_EagleHoldByRank:
    .2byte  0x0028,0x0020,0x001C,0x0018,0x0010,0x000C,0x0004,0x0001

SevenForce_ScrollDescentTargetHold:
    bsr.w  SevenForce_ScrollRecordAnglesTowardTargets
    subq.w  #0x1, SevenForce_SceneHoldTimer.w
    bpl.opt  SevenForce_ScrollDescentTargetHold_WaitForHoldTimer
    bsr.w  SevenForce_PickScrollTargets
    subq.w  #0x4, SevenForce_LifecyclePhaseOffset(a5)
    cmpi.w  #0xe8, recScreenY(a5)
    bmi.opt  SevenForce_ScrollDescentTargetHold_BeginExtendedHold
    move.w  #0x10, SevenForce_SceneSpawnTimer.w
    rts
SevenForce_ScrollDescentTargetHold_BeginExtendedHold:
    move.w  #0x200, SevenForce_SceneSpawnTimer.w
    move.b  #0xb5, d0
    jsr  SoundCommandQueue_Enqueue.l
SevenForce_ScrollDescentTargetHold_WaitForHoldTimer:
    rts
SevenForce_ScrollDescentApproach:
    cmpi.w  #0x1e0, recScreenY(a5)
    bmi.opt  SevenForce_ScrollDescentApproach_ContinueDescent
    move.l  #0x0, recMotionY(a5)
    move.w  #SevenForce_Phase_ScrollDescentReset, SevenForce_LifecyclePhaseOffset(a5)
    bsr.w  SevenForce_RandomizeEagleAngleOutsideEasy
    bra.opt  SevenForce_LoadEagleJointAngles
SevenForce_ScrollDescentApproach_ContinueDescent:
    btst  #0x7, recMotionY(a5)
    bne.opt  SevenForce_ScrollDescentApproach_CorrectVerticalMotion
    cmpi.w  #0x4, recMotionY(a5)
    bpl.opt  SevenForce_ScrollDescentApproach_UpdateAnglesAboveLowerThreshold
SevenForce_ScrollDescentApproach_CorrectVerticalMotion:
    addi.l  #0x4000, recMotionY(a5)
SevenForce_ScrollDescentApproach_UpdateAnglesAboveLowerThreshold:
    cmpi.w  #0x120, recScreenY(a5)
    bpl.w  SevenForce_ScrollRecordAnglesTowardTargets
    rts
/*
 * @output A0.l child-grid angle address+29*$60
 * @output A1.l end of the twenty-nine-WORD Eagle row
 * @output D7.w=$FFFF, high word retained
 * @effect fixed child slots 0..28 receive +$56 only, regardless of selector
 * @note No allocation/phase/other-field writes. All other GP/SP preserved;
 *       CCR from the last WORD store, X unchanged, not a completion result.
 */
SevenForce_LoadEagleJointAngles:
    move.w  #0x1c, d7
    movea.w  #SevenForce_ChildRecordGrid+AngleFollowRecord_OrientationPhase, a0
    movea.l  #SevenForce_EagleJointAngleRow, a1
SevenForce_LoadEagleJointAngles_NextRecord:
    move.w  (a1)+, (a0)
    lea.l  ObjectRecordSize(a0), a0
    dbra  d7, SevenForce_LoadEagleJointAngles_NextRecord
    rts

/*
 * One +$56 angle per record, poured into twenty-nine records from
 * $FFFFC9E0.
 */
SevenForce_EagleJointAngleRow:
    .2byte  0x0180,0x0180,0x0180,0x0180,0x0080,0x0100,0x0000,0x0100
    .2byte  0x0100,0x0120,0x00F0,0x00A0,0x0000,0x0000,0x01E0,0x0020
    .2byte  0x0060,0x00D0,0x00D0,0x00D0,0x0098,0x0098,0x0098,0x0030
    .2byte  0x0030,0x0030,0x0068,0x0068,0x0068

/* Four-call height pattern. Callers consume the RETURNED Z, not a separate
 * completion flag: even slot 0 returns SUBQ's angle flags, slot 1 AND's flags,
 * and slots 2/3 MOVE.W's saved-height flags. Integer Y stores retain fraction. */
SevenForce_StepHeightByPhase:
    addq.w  #0x1, SevenForce_SceneMode.w
    move.w  SevenForce_SceneMode.w, d0
    btst  #SevenForce_HeightStepBit, d0
    bne.opt  SevenForce_StepHeightByPhase_ApplyStepTimer
    andi.w  #SevenForce_HeightHoldMask, d0
    bne.opt  SevenForce_StepHeightByPhase_HoldHeight
    move.w  SevenForce_SceneStepTimer.w, d0
    add.w  SevenForce_SceneAngle.w, d0
    move.w  d0, recScreenY(a5)
    subq.w  #0x1, SevenForce_SceneAngle.w
    rts
SevenForce_StepHeightByPhase_ApplyStepTimer:
    move.w  SevenForce_SceneStepTimer.w, recScreenY(a5)
SevenForce_StepHeightByPhase_HoldHeight:
    rts
SevenForce_PickScrollTargets:
    move.w  SevenForce_SceneAngleSelection.w, d0
    beq.opt  SevenForce_PickScrollTargets_SelectFirstPattern
    cmpi.w  #0x2, d0
    beq.opt  SevenForce_PickScrollTargets_SelectSecondPattern
    cmpi.w  #0x4, d0
    beq.opt  SevenForce_PickScrollTargets_SelectFinalPattern
    move.w  #0x0, SevenForce_SceneAngleSelection.w
    move.w  #0x0, SevenForce_SceneSecondaryDirection.w
    move.w  #0x2, SevenForce_SceneTertiaryDirection.w
    bra.opt  SevenForce_PickScrollTargets_ApplyMiddlePattern
SevenForce_PickScrollTargets_SelectFirstPattern:
    addq.w  #0x2, SevenForce_SceneAngleSelection.w
    move.w  #0x180, SevenForce_SceneSecondaryAngleTarget.w
    move.w  #0x80, SevenForce_SceneTertiaryAngleTarget.w
    move.w  #0x0, SevenForce_SceneSecondaryDirection.w
    move.w  #0x2, SevenForce_SceneTertiaryDirection.w
    bra.opt  SevenForce_PickScrollTargets_ChooseMainTargetAngle
SevenForce_PickScrollTargets_SelectSecondPattern:
    addq.w  #0x2, SevenForce_SceneAngleSelection.w
    move.w  #0x2, SevenForce_SceneSecondaryDirection.w
    move.w  #0x0, SevenForce_SceneTertiaryDirection.w
SevenForce_PickScrollTargets_ApplyMiddlePattern:
    move.w  #0x100, SevenForce_SceneSecondaryAngleTarget.w
    move.w  #0x0, SevenForce_SceneTertiaryAngleTarget.w
    bra.opt  SevenForce_PickScrollTargets_ChooseMainTargetAngle
SevenForce_PickScrollTargets_SelectFinalPattern:
    addq.w  #0x2, SevenForce_SceneAngleSelection.w
    move.w  #0x80, SevenForce_SceneSecondaryAngleTarget.w
    move.w  #0x180, SevenForce_SceneTertiaryAngleTarget.w
    move.w  #0x2, SevenForce_SceneSecondaryDirection.w
    move.w  #0x0, SevenForce_SceneTertiaryDirection.w
SevenForce_PickScrollTargets_ChooseMainTargetAngle:
    cmpi.w  #0x40, (SevenForce_ChildRecordGrid+ObjectRecordSize*4+AngleFollowRecord_OrientationPhase).w
    beq.opt  SevenForce_PickScrollTargets_SetCounterclockwiseTarget
    cmpi.w  #0xc0, (SevenForce_ChildRecordGrid+ObjectRecordSize*4+AngleFollowRecord_OrientationPhase).w
    beq.opt  SevenForce_PickScrollTargets_SetClockwiseTarget
    btst  #0x0, RandomState_Byte1.w
    bne.opt  SevenForce_PickScrollTargets_SetClockwiseTarget
SevenForce_PickScrollTargets_SetCounterclockwiseTarget:
    move.w  #0xc0, SevenForce_SceneTargetAngle.w
    move.w  #0x0, SevenForce_SceneTargetDirection.w
    rts
SevenForce_PickScrollTargets_SetClockwiseTarget:
    move.w  #0x40, SevenForce_SceneTargetAngle.w
    move.w  #0x2, SevenForce_SceneTargetDirection.w
    rts
SevenForce_ScrollRecordAnglesTowardTargets:
    move.w  SevenForce_SceneSecondaryAngleTarget.w, d0
    cmp.w  (SevenForce_ChildRecordGrid+ObjectRecordSize*8+AngleFollowRecord_OrientationPhase).w, d0
    beq.opt  SevenForce_ScrollRecordAnglesTowardTargets_UpdateTertiary
    move.w  SevenForce_SceneSecondaryDirection.w, d0
    bne.opt  SevenForce_ScrollRecordAnglesTowardTargets_SecondaryDecrease
    addq.w  #0x4, (SevenForce_ChildRecordGrid+ObjectRecordSize*7+AngleFollowRecord_OrientationPhase).w
    addi.w  #0x10, (SevenForce_ChildRecordGrid+ObjectRecordSize*8+AngleFollowRecord_OrientationPhase).w
    andi.w  #TrigWave_OffsetMask, (SevenForce_ChildRecordGrid+ObjectRecordSize*8+AngleFollowRecord_OrientationPhase).w
    addi.w  #0x10, (SevenForce_ChildRecordGrid+ObjectRecordSize*9+AngleFollowRecord_OrientationPhase).w
    addi.w  #0x10, (SevenForce_ChildRecordGrid+ObjectRecordSize*10+AngleFollowRecord_OrientationPhase).w
    addi.w  #0x10, (SevenForce_ChildRecordGrid+ObjectRecordSize*11+AngleFollowRecord_OrientationPhase).w
    bra.opt  SevenForce_ScrollRecordAnglesTowardTargets_UpdateTertiary
SevenForce_ScrollRecordAnglesTowardTargets_SecondaryDecrease:
    subq.w  #0x4, (SevenForce_ChildRecordGrid+ObjectRecordSize*7+AngleFollowRecord_OrientationPhase).w
    subi.w  #0x10, (SevenForce_ChildRecordGrid+ObjectRecordSize*8+AngleFollowRecord_OrientationPhase).w
    andi.w  #TrigWave_OffsetMask, (SevenForce_ChildRecordGrid+ObjectRecordSize*8+AngleFollowRecord_OrientationPhase).w
    subi.w  #0x10, (SevenForce_ChildRecordGrid+ObjectRecordSize*9+AngleFollowRecord_OrientationPhase).w
    subi.w  #0x10, (SevenForce_ChildRecordGrid+ObjectRecordSize*10+AngleFollowRecord_OrientationPhase).w
    subi.w  #0x10, (SevenForce_ChildRecordGrid+ObjectRecordSize*11+AngleFollowRecord_OrientationPhase).w
SevenForce_ScrollRecordAnglesTowardTargets_UpdateTertiary:
    move.w  SevenForce_SceneTertiaryAngleTarget.w, d0
    cmp.w  (SevenForce_ChildRecordGrid+ObjectRecordSize*13+AngleFollowRecord_OrientationPhase).w, d0
    beq.opt  SevenForce_ScrollRecordAnglesTowardTargets_UpdatePrimary
    move.w  SevenForce_SceneTertiaryDirection.w, d0
    beq.opt  SevenForce_ScrollRecordAnglesTowardTargets_TertiaryDecrease
    addq.w  #0x4, (SevenForce_ChildRecordGrid+ObjectRecordSize*12+AngleFollowRecord_OrientationPhase).w
    addi.w  #0x10, (SevenForce_ChildRecordGrid+ObjectRecordSize*13+AngleFollowRecord_OrientationPhase).w
    andi.w  #TrigWave_OffsetMask, (SevenForce_ChildRecordGrid+ObjectRecordSize*13+AngleFollowRecord_OrientationPhase).w
    addi.w  #0x10, (SevenForce_ChildRecordGrid+ObjectRecordSize*14+AngleFollowRecord_OrientationPhase).w
    addi.w  #0x10, (SevenForce_ChildRecordGrid+ObjectRecordSize*15+AngleFollowRecord_OrientationPhase).w
    addi.w  #0x10, (SevenForce_ChildRecordGrid+ObjectRecordSize*16+AngleFollowRecord_OrientationPhase).w
    bra.opt  SevenForce_ScrollRecordAnglesTowardTargets_UpdatePrimary
SevenForce_ScrollRecordAnglesTowardTargets_TertiaryDecrease:
    subq.w  #0x4, (SevenForce_ChildRecordGrid+ObjectRecordSize*12+AngleFollowRecord_OrientationPhase).w
    subi.w  #0x10, (SevenForce_ChildRecordGrid+ObjectRecordSize*13+AngleFollowRecord_OrientationPhase).w
    andi.w  #TrigWave_OffsetMask, (SevenForce_ChildRecordGrid+ObjectRecordSize*13+AngleFollowRecord_OrientationPhase).w
    subi.w  #0x10, (SevenForce_ChildRecordGrid+ObjectRecordSize*14+AngleFollowRecord_OrientationPhase).w
    subi.w  #0x10, (SevenForce_ChildRecordGrid+ObjectRecordSize*15+AngleFollowRecord_OrientationPhase).w
    subi.w  #0x10, (SevenForce_ChildRecordGrid+ObjectRecordSize*16+AngleFollowRecord_OrientationPhase).w
SevenForce_ScrollRecordAnglesTowardTargets_UpdatePrimary:
    move.w  SevenForce_SceneTargetAngle.w, d0
    cmp.w  (SevenForce_ChildRecordGrid+ObjectRecordSize*4+AngleFollowRecord_OrientationPhase).w, d0
    beq.opt  SevenForce_ScrollRecordAnglesTowardTargets_Done
    move.w  SevenForce_SceneTargetDirection.w, d0
    bne.opt  SevenForce_ScrollRecordAnglesTowardTargets_PrimaryDecrease
    addq.w  #0x8, (SevenForce_ChildRecordGrid+ObjectRecordSize*4+AngleFollowRecord_OrientationPhase).w
    addq.w  #0x8, (SevenForce_ChildRecordGrid+ObjectRecordSize*17+AngleFollowRecord_OrientationPhase).w
    addq.w  #0x8, (SevenForce_ChildRecordGrid+ObjectRecordSize*18+AngleFollowRecord_OrientationPhase).w
    addq.w  #0x8, (SevenForce_ChildRecordGrid+ObjectRecordSize*19+AngleFollowRecord_OrientationPhase).w
    addq.w  #0x8, (SevenForce_ChildRecordGrid+ObjectRecordSize*20+AngleFollowRecord_OrientationPhase).w
    addq.w  #0x8, (SevenForce_ChildRecordGrid+ObjectRecordSize*21+AngleFollowRecord_OrientationPhase).w
    addq.w  #0x8, (SevenForce_ChildRecordGrid+ObjectRecordSize*22+AngleFollowRecord_OrientationPhase).w
    addq.w  #0x8, (SevenForce_ChildRecordGrid+ObjectRecordSize*23+AngleFollowRecord_OrientationPhase).w
    addq.w  #0x8, (SevenForce_ChildRecordGrid+ObjectRecordSize*24+AngleFollowRecord_OrientationPhase).w
    addq.w  #0x8, (SevenForce_ChildRecordGrid+ObjectRecordSize*25+AngleFollowRecord_OrientationPhase).w
    addq.w  #0x8, (SevenForce_ChildRecordGrid+ObjectRecordSize*26+AngleFollowRecord_OrientationPhase).w
    addq.w  #0x8, (SevenForce_ChildRecordGrid+ObjectRecordSize*27+AngleFollowRecord_OrientationPhase).w
    addq.w  #0x8, (SevenForce_ChildRecordGrid+ObjectRecordSize*28+AngleFollowRecord_OrientationPhase).w
    rts
SevenForce_ScrollRecordAnglesTowardTargets_PrimaryDecrease:
    subq.w  #0x8, (SevenForce_ChildRecordGrid+ObjectRecordSize*4+AngleFollowRecord_OrientationPhase).w
    subq.w  #0x8, (SevenForce_ChildRecordGrid+ObjectRecordSize*17+AngleFollowRecord_OrientationPhase).w
    subq.w  #0x8, (SevenForce_ChildRecordGrid+ObjectRecordSize*18+AngleFollowRecord_OrientationPhase).w
    subq.w  #0x8, (SevenForce_ChildRecordGrid+ObjectRecordSize*19+AngleFollowRecord_OrientationPhase).w
    subq.w  #0x8, (SevenForce_ChildRecordGrid+ObjectRecordSize*20+AngleFollowRecord_OrientationPhase).w
    subq.w  #0x8, (SevenForce_ChildRecordGrid+ObjectRecordSize*21+AngleFollowRecord_OrientationPhase).w
    subq.w  #0x8, (SevenForce_ChildRecordGrid+ObjectRecordSize*22+AngleFollowRecord_OrientationPhase).w
    subq.w  #0x8, (SevenForce_ChildRecordGrid+ObjectRecordSize*23+AngleFollowRecord_OrientationPhase).w
    subq.w  #0x8, (SevenForce_ChildRecordGrid+ObjectRecordSize*24+AngleFollowRecord_OrientationPhase).w
    subq.w  #0x8, (SevenForce_ChildRecordGrid+ObjectRecordSize*25+AngleFollowRecord_OrientationPhase).w
    subq.w  #0x8, (SevenForce_ChildRecordGrid+ObjectRecordSize*26+AngleFollowRecord_OrientationPhase).w
    subq.w  #0x8, (SevenForce_ChildRecordGrid+ObjectRecordSize*27+AngleFollowRecord_OrientationPhase).w
    subq.w  #0x8, (SevenForce_ChildRecordGrid+ObjectRecordSize*28+AngleFollowRecord_OrientationPhase).w
SevenForce_ScrollRecordAnglesTowardTargets_Done:
    rts
/* Difficulty offset zero leaves the base unchanged; every nonzero setting
 * selects 0/$80/$100/$180 from current random bits. No player-count test. */
SevenForce_RandomizeEagleAngleOutsideEasy:
    tst.w  DifficultySetting.w
    beq.opt  SevenForce_RandomizeEagleAngleOutsideEasy_Done
    move.w  RandomState.w, d0
    andi.w  #0x180, d0
    move.w  d0, SevenForce_AnglePhase(a5)
SevenForce_RandomizeEagleAngleOutsideEasy_Done:
    rts
/*
 * @input A5.l fixed C980 controller; phase $000..$1CC, aligned to four bytes
 * @trash A0 A1 A2 A3 A4 A6 D0 D1 D2 D3 D4 D5 D6 D7
 * @preserve A5
 * @effect own record, fixed child/scene records and partial pool births; shared
 *         tween/history/scene workspace, palette buffers, sound queue, score/HUD,
 *         player encounter latches, Mine route and stage-clear request
 * @note Palette flash/restore precedes negative-vitality defeat selection, then
 *       the NEW phase dispatches in this same call. Phase $028 redispatches its
 *       saved form without repeating the prepasses. Native difficulty offsets
 *       0,2,4,6 and rank 0,2,...,$E index unchecked tables. Authored scripts and
 *       fixed-grid space are required; constructors neither allocate nor clear
 *       whole records. Pool failure may still consume timers/advance phase.
 *       Movement integration and sprite submission belong to the object engine;
 *       this handler publishes record/palette/queue state, no direct VDP I/O.
 *       Stage-clear phase remains active and repeats its latch until stage exit.
 *       SP balanced; CCR path-dependent, not a completion result.
 * @note not inputs: A3 - all thirteen authored batch starts have nonzero first
 *       descriptors; each seeds the builder's palette source before any retained
 *       descriptor. The generic builder's zero-first-descriptor fallback is not
 *       an incoming-register requirement of this controller.
 * @note not inputs: D1 - the scroll spawn masks the random byte with a small constant before RandomOffsetRecord_Spawn uses it
 */
SevenForce_Update:
    bsr.w  PaletteFadePair_TickOrRestore
    bsr.w  SevenForce_BeginDefeatSequenceIfDefeated
SevenForce_DispatchLifecyclePhase:
    movea.w  SevenForce_LifecyclePhaseOffset(a5), a0
    movea.l  SevenForce_LifecyclePhaseTable(pc, a0.w), a0
    jmp  (a0)

SevenForce_LifecyclePhaseTable:
    .4byte  SevenForce_IntroSetup /* phase $000 */
    .4byte  SevenForce_IntroApproach /* phase $004 */
    .4byte  SevenForce_IntroSpawnSecondary /* phase $008 */
    .4byte  SevenForce_IntroStreamSecondary /* phase $00C */
    .4byte  SevenForce_IntroAlignSceneRecords /* phase $010 */
    .4byte  SevenForce_IntroSpawnCornerRecords /* phase $014 */
    .4byte  SevenForce_IntroRetireAndFade /* phase $018 */
    .4byte  SevenForce_IntroFadeTick /* phase $01C */
    .4byte  SevenForce_IntroTrackAnchor /* phase $020 */
    .4byte  SevenForce_IntroSpawnCornerRecordsOrAdvance /* phase $024 */
    .4byte  SevenForce_IntroRestoreQueuedPhase /* phase $028 */
    .4byte  SevenForce_IntroFadeOut /* phase $02C */
    .4byte  SevenForce_IntroSpawnTransitionRecords /* phase $030 */
    .4byte  SevenForce_IntroScreenShakeFade /* phase $034 */
    .4byte  SevenForce_IntroRebuildAngleFollowRecords /* phase $038 */
    .4byte  SevenForce_ClearScrollSetup /* phase $03C */
    .4byte  SevenForce_ClearScrollAdvance /* phase $040 */
    .4byte  SevenForce_ClearScrollWait /* phase $044 */
    .4byte  SevenForce_ClearSpawnSecondary /* phase $048 */
    .4byte  SevenForce_ClearTrackSecondary /* phase $04C */
    .4byte  SevenForce_ClearLaunchTarget /* phase $050 */
    .4byte  SevenForce_ClearDescendTarget /* phase $054 */
    .4byte  SevenForce_ClearUpdateSecondary /* phase $058 */
    .4byte  SevenForce_RequestStageClear /* phase $05C */
    .4byte  SevenForce_SoldierFormSetup /* phase $060 */
    .4byte  SevenForce_ChaseTween /* phase $064 */
    .4byte  SevenForce_ChaseTargetSelection /* phase $068 */
    .4byte  SevenForce_ChaseAngleTurn /* phase $06C */
    .4byte  SevenForce_ChaseHalfTurnDescent /* phase $070 */
    .4byte  SevenForce_ChaseHalfTurnAscent /* phase $074 */
    .4byte  SevenForce_AimTarget /* phase $078 */
    .4byte  SevenForce_AimBurstSpawn /* phase $07C */
    .4byte  SevenForce_AimBurstCooldown /* phase $080 */
    .4byte  SevenForce_ChaseRetargetTween /* phase $084 */
    .4byte  SevenForce_ChaseRiseTween /* phase $088 */
    .4byte  SevenForce_ChaseRiseSpawnChildren /* phase $08C */
    .4byte  SevenForce_TailsFormSetup /* phase $090 */
    .4byte  SevenForce_ChasePatternTween /* phase $094 */
    .4byte  SevenForce_ChasePatternTarget /* phase $098 */
    .4byte  SevenForce_ChasePatternAngleSweep /* phase $09C */
    .4byte  SevenForce_ChasePatternTweenAdvance /* phase $0A0 */
    .4byte  SevenForce_ChasePatternAngleRise /* phase $0A4 */
    .4byte  SevenForce_ChasePatternAngleRotate /* phase $0A8 */
    .4byte  SevenForce_ChasePatternSpawnWindows /* phase $0AC */
    .4byte  SevenForce_ChasePatternRecovery /* phase $0B0 */
    .4byte  SevenForce_ChasePatternAimTransition /* phase $0B4 */
    .4byte  SevenForce_ChasePatternLateralBurst /* phase $0B8 */
    .4byte  SevenForce_ChasePatternDirectApproach /* phase $0BC */
    .4byte  SevenForce_ChasePatternRecoveryAt0C0 /* phase $0C0 */
    .4byte  SevenForce_ChasePatternSecondaryAim /* phase $0C4 */
    .4byte  SevenForce_ChasePatternOrbitSpawn /* phase $0C8 */
    .4byte  SevenForce_ChasePatternOrbitLoop /* phase $0CC */
    .4byte  SevenForce_TigerFormSetup /* phase $0D0 */
    .4byte  SevenForce_AdvanceTwentyRecordRevealTween /* phase $0D4 */
    .4byte  SevenForce_DriftTwentyRecordRevealParent /* phase $0D8 */
    .4byte  SevenForce_FillTwentyRecordRevealRing /* phase $0DC */
    .4byte  SevenForce_PlaceTwentyRecordRevealRing /* phase $0E0 */
    .4byte  SevenForce_BlinkTwentyRecordRevealRing /* phase $0E4 */
    .4byte  SevenForce_HoldTwentyRecordRevealRing /* phase $0E8 */
    .4byte  SevenForce_RampTwentyRecordRevealParent /* phase $0EC */
    .4byte  SevenForce_CompleteTwentyRecordRevealAndResumeChase /* phase $0F0 */
    .4byte  SevenForce_UrchinFormSetup /* phase $0F4 */
    .4byte  SevenForce_FanAttackPrime /* phase $0F8 */
    .4byte  SevenForce_FanAttackSweep /* phase $0FC */
    .4byte  SevenForce_FanAttackAscendToUpperGate /* phase $100 */
    .4byte  SevenForce_FanAttackHorizontalSweep /* phase $104 */
    .4byte  SevenForce_FanAttackAngleSweep /* phase $108 */
    .4byte  SevenForce_FanAttackDescendLeftEntry /* phase $10C */
    .4byte  SevenForce_FanAttackDescendRightEntry /* phase $110 */
    .4byte  SevenForce_FanAttackAscendLeftEntry /* phase $114 */
    .4byte  SevenForce_FanAttackAscendRightEntry /* phase $118 */
    .4byte  SevenForce_FanAttackReverse /* phase $11C */
    .4byte  SevenForce_FanAttackLaunchCharge /* phase $120 */
    .4byte  SevenForce_FanAttackLaunchWindow /* phase $124 */
    .4byte  SevenForce_FanAttackSpawnDelay /* phase $128 */
    .4byte  SevenForce_FanAttackOrbit /* phase $12C */
    .4byte  SevenForce_FanAttackPatternDelay /* phase $130 */
    .4byte  SevenForce_CrabFormSetup /* phase $134 */
    .4byte  SevenForce_RecordQueueReveal /* phase $138 */
    .4byte  SevenForce_RecordQueuePulse /* phase $13C */
    .4byte  SevenForce_LoadCrabJointAngles /* phase $140 */
    .4byte  SevenForce_LoadCrabJointAngles /* phase $144 */
    .4byte  SevenForce_LoadCrabJointAngles /* phase $148 */
    .4byte  SevenForce_LoadCrabJointAngles /* phase $14C */
    .4byte  SevenForce_LoadCrabJointAngles /* phase $150 */
    .4byte  SevenForce_EagleFormSetup /* phase $154 */
    .4byte  SevenForce_TransitionDescentAcceleration /* phase $158 */
    .4byte  SevenForce_TransitionDescentImpact /* phase $15C */
    .4byte  SevenForce_ScrollDescentStep /* phase $160 */
    .4byte  SevenForce_ScrollDescentDelay /* phase $164 */
    .4byte  SevenForce_ScrollDescentReset /* phase $168 */
    .4byte  SevenForce_ScrollDescentTargetSetup /* phase $16C */
    .4byte  SevenForce_ScrollDescentTargetSweep /* phase $170 */
    .4byte  SevenForce_ScrollDescentTargetHold /* phase $174 */
    .4byte  SevenForce_ScrollDescentApproach /* phase $178 */
    .4byte  SevenForce_ScrollDescentEntry /* phase $17C */
    .4byte  SevenForce_ScrollDescentDelay /* phase $180 */
    .4byte  SevenForce_LoadEagleJointAngles /* phase $184 */
    .4byte  SevenForce_BlasterFormSetup /* phase $188 */
    .4byte  SevenForce_WaitForDescendingCircleReveal /* phase $18C */
    .4byte  SevenForce_SweepDescendingCircleAngle /* phase $190 */
    .4byte  SevenForce_DescendDescendingCircleAngle /* phase $194 */
    .4byte  SevenForce_ApproachDescendingCircleTargetAngle /* phase $198 */
    .4byte  SevenForce_ScheduleDescendingCircleProjectile /* phase $19C */
    .4byte  SevenForce_PlaceParentOnDescendingCircle /* phase $1A0 */
    .4byte  SevenForce_CompleteDescendingCirclePlacement /* phase $1A4 */
    .4byte  SevenForce_WaitDescendingCirclePhase /* phase $1A8 */
    .4byte  SevenForce_WaitDescendingCircleExpansion /* phase $1AC */
    .4byte  SevenForce_ExpandDescendingCirclePair /* phase $1B0 */
    .4byte  SevenForce_WaitDescendingCircleExpansion /* phase $1B4 */
    .4byte  SevenForce_AdvanceDescendingCirclePair /* phase $1B8 */
    .4byte  SevenForce_DescendDescendingCircleAnglePhase /* phase $1BC */
    .4byte  SevenForce_CollapseDescendingCirclePair /* phase $1C0 */
    .4byte  SevenForce_ReverseDescendingCircleAngle /* phase $1C4 */
    .4byte  SevenForce_RaiseDescendingCircleAngle /* phase $1C8 */
    .4byte  SevenForce_WaitBeforeDescendingCircleAttackCycle /* phase $1CC */

SevenForce_IntroSetup:
    cmpi.w  #BannerMode_Idle, BannerMode.w
    bne.w  SevenForce_IntroSetup_SkipBannerMode
    move.b  #Sound_FadeOut, d0
    jsr  SoundCommandQueue_Enqueue.l
    addq.w  #0x4, SevenForce_LifecyclePhaseOffset(a5)
    movea.l  #SharedAngleFollow_PaletteData, a4
    jsr  PaletteFadePair_LoadFromStream(pc)
    vanilla_nop
    move.w  #0x0, SevenForce_SceneSetupScratchLow.w
    move.w  #0x0, SevenForce_SceneSetupScratchHigh.w
    move.w  RandomState.w, d0
    move.w  d0, d1
    andi.w  #0x1c, d0
    move.w  d0, SevenForce_SceneRandomPhase.w
    asr.w  #0x4, d1
    andi.w  #0x1c, d1
    move.w  d1, SevenForce_ScenePhaseOffset.w
    movea.l  #SevenForce_SpawnCountByDifficultySetting, a0
    move.w  DifficultySetting.w, d0
    move.w  (a0, d0.w), SevenForce_SceneSpawnCount.w
    move.w  #0x240, recScreenX(a5)
    move.l  #-0x20000, recMotionX(a5)
SevenForce_IntroInitializeAngleFollowRecords:
    move.w  #0x8, d7
    movea.l  #AngleFollowSetup5D8_Descriptors, a0
    movea.l  #AngleFollowSetup5D8_RadiusLimits, a1
    movea.l  #AngleFollowSetup5D8_RecordParameters, a2
    movea.l  a5, a4
    jsr  AngleFollowRecordBatch_InitializeDefaults(pc)
    vanilla_nop
    move.w  #ObjectSelector_SevenForce, recType(a5)
    movea.w  #SevenForce_ChildRecordGrid+AngleFollowRecord_OrientationPhase, a0
    movea.l  #SevenForce_IntroJointAngleRow, a1
    move.w  #0x7, d7
SevenForce_IntroSetup_CopyRecordAngles:
    move.w  (a1)+, (a0)
    lea.l  ObjectRecordSize(a0), a0
    dbra  d7, SevenForce_IntroSetup_CopyRecordAngles
    movea.w  #SevenForce_IntroPrimaryRecord, a0
    move.w  #ObjectSelector_InactiveRecord, recType(a0)
    move.w  #RecControl_RenderMovingTimedPacked, recRenderState(a0)
    move.w  #0x0, recWordMappingTimer(a0)
    move.l  #SevenForce_IntroEntryAnim, recMappingFrame(a0)
    move.b  #0x10, recRenderPriorityBucket(a0)
    move.w  #0x0B9|VDP_TileHFlip, recTileAttributes(a0)
SevenForce_IntroSetup_SkipBannerMode:
    rts

/*
 * One +$56 angle per record, poured into eight records from $FFFFC9E0;
 * $027832 in asm/objects/shared/angle_follow_system.s reads the same row.
 */
SevenForce_IntroJointAngleRow:
    .2byte  0x0100,0x0000,0x0100,0x00C0,0x0080,0x0080,0x0040,0x0000
/*
 * Indexed by DifficultySetting, the difficulty setting.
 */
SevenForce_SpawnCountByDifficultySetting:
    .2byte  0x0002,0x0004,0x0006,0x0006

SevenForce_IntroApproach:
    cmpi.w  #0x160, recScreenX(a5)
    bpl.opt  SevenForce_Intro_UpdatePrimaryScreenPosition
    addq.w  #0x4, SevenForce_LifecyclePhaseOffset(a5)
    move.l  #0x0, recMotionX(a5)
    move.w  #0x40, SevenForce_SceneSpawnTimer.w
    move.b  #0x88, d0
    jsr  SoundCommandQueue_Enqueue.l
SevenForce_Intro_UpdatePrimaryScreenPosition:
    move.w  SceneFrameCounter.w, d0
    andi.w  #0x2, d0
    asr.w  #0x1, d0
    addi.w  #0x108, d0
    move.w  d0, recScreenY(a5)
    move.w  #0xec, SevenForce_IntroPrimaryScreenY.w
    bra.w  SevenForce_Intro_PublishPrimaryScreenX
SevenForce_IntroSpawnSecondary:
    subq.w  #0x1, SevenForce_SceneSpawnTimer.w
    bpl.opt  SevenForce_Intro_UpdatePrimaryScreenPosition
    move.w  #0x40, SevenForce_SceneSpawnTimer.w
    addq.w  #0x4, SevenForce_LifecyclePhaseOffset(a5)
    move.l  #SevenForce_IntroSecLnchAnim, SevenForce_IntroPrimaryMapping.w
    move.w  #0x0, SevenForce_IntroPrimaryMappingTimer.w
    bsr.w  SevenForce_IntroInitializeSecondaryRecord
    move.w  #0x14c, recScreenX(a0)
    move.w  #0xe0, recScreenY(a0)
    bra.opt  SevenForce_Intro_UpdatePrimaryScreenPosition
SevenForce_IntroStreamSecondary:
    move.w  SevenForce_IntroSecondaryTargetX.w, d1
    move.w  SevenForce_IntroSecondaryTargetY.w, d2
    jsr  ImpactTrailRecord_SpawnEveryEightFramesNearPosition.l
    subq.w  #0x1, SevenForce_SceneSpawnTimer.w
    bpl.opt  SevenForce_Intro_UpdatePrimaryScreenPosition
    addq.w  #0x4, SevenForce_LifecyclePhaseOffset(a5)
    move.l  #SevenForce_IntroSecStrmAnim, SevenForce_IntroPrimaryMapping.w
    move.w  #0x0, SevenForce_IntroPrimaryMappingTimer.w
    move.w  #RecControl_Retire, SevenForce_IntroSecondaryRenderState.w
    rts
SevenForce_IntroAlignSceneRecords:
    subi.l  #0x2000, recMotionX(a5)
    addi.l  #0x400, recMotionY(a5)
    cmpi.w  #0xc0, recScreenX(a5)
    bpl.w  SevenForce_Intro_UpdatePrimaryScreenY
    addq.w  #0x4, SevenForce_LifecyclePhaseOffset(a5)
    andi.w  #VDP_TileHFlipClearMask, SevenForce_IntroPrimaryTileAttributes.w
    move.l  #SevenForce_IntroAlignAnim, SevenForce_IntroPrimaryMapping.w
    move.w  #0x0, SevenForce_IntroPrimaryMappingTimer.w
    move.l  #-0x40000, SevenForce_IntroPrimaryVelocityY.w
    move.l  #0xffffc000, SevenForce_IntroPrimaryVelocityX.w
    move.w  #0xc0, SevenForce_TargetAnchorX(a5)
    move.w  #0xf0, SevenForce_TargetAnchorY(a5)
    move.w  #SevenForce_FormPhase_Soldier, SevenForce_TransitionReturnPhase(a5)
    move.w  #0xa8, SevenForce_AngleOrSpawnTimer(a5)
    rts
SevenForce_IntroSpawnCornerRecords:
    addi.l  #0x3000, SevenForce_IntroPrimaryVelocityY.w
    subi.l  #0x2000, recMotionX(a5)
    addi.l  #0x400, recMotionY(a5)
    jsr  SevenForce_IntroSpawnCornerRecordsOrAdvance(pc)
    vanilla_nop
    cmpi.w  #SevenForce_Phase_IntroSpawnCornerRecords, SevenForce_LifecyclePhaseOffset(a5)
    beq.opt  SevenForce_IntroSpawnCornerRecords_PhaseComplete
    move.w  #0xc0, recScreenX(a5)
    move.w  #0xf0, recScreenY(a5)
    move.l  #0x0, recMotionX(a5)
    move.l  #0x0, recMotionY(a5)
    move.w  #RecControl_Retire, SevenForce_IntroPrimaryRenderState.w
    move.w  #0x0, (SevenForce_ChildRecordGrid+ObjectRecordSize*0+recRenderState).w
    move.w  #0x0, (SevenForce_ChildRecordGrid+ObjectRecordSize*1+recRenderState).w
    move.w  #0x0, (SevenForce_ChildRecordGrid+ObjectRecordSize*2+recRenderState).w
    move.w  #0x0, (SevenForce_ChildRecordGrid+ObjectRecordSize*3+recRenderState).w
    move.w  #0x0, (SevenForce_ChildRecordGrid+ObjectRecordSize*4+recRenderState).w
    move.w  #0x0, (SevenForce_ChildRecordGrid+ObjectRecordSize*5+recRenderState).w
    move.w  #0x0, (SevenForce_ChildRecordGrid+ObjectRecordSize*6+recRenderState).w
    move.w  #0x0, (SevenForce_ChildRecordGrid+ObjectRecordSize*7+recRenderState).w
SevenForce_IntroSpawnCornerRecords_PhaseComplete:
    rts
SevenForce_Intro_UpdatePrimaryScreenY:
    move.w  recScreenY(a5), d0
    subi.w  #0x1c, d0
    move.w  d0, SevenForce_IntroPrimaryScreenY.w
SevenForce_Intro_PublishPrimaryScreenX:
    move.w  recScreenX(a5), d0
    addi.w  #0x0, d0
    move.w  d0, SevenForce_IntroPrimaryScreenX.w
    rts
SevenForce_IntroInitializeSecondaryRecord:
    movea.w  #SevenForce_IntroSecondaryRecord, a0
    move.w  #ObjectSelector_InactiveRecord, recType(a0)
    move.w  #RecControl_RenderMoving, recRenderState(a0)
    move.b  #0x4, recRenderPriorityBucket(a0)
    move.w  #0x53b, recTileAttributes(a0)
    move.w  #SingleSprite_Size8x8, recSingleSpriteSizeAndLink(a0)
    move.w  #SingleSprite_Center8x8, recSingleSpriteXOffset(a0)
    move.l  #0x0, recMotionX(a0)
    move.l  #0x0, recMotionY(a0)
    rts
SevenForce_IntroRetireAndFade:
    move.b  #0xbe, d0
    jsr  SoundCommandQueue_Enqueue.l
    movea.l  #SharedAngleFollow_PaletteData, a4
    jsr  PaletteFadePair_LoadFromStream(pc)
    vanilla_nop
    move.w  #0x0, SevenForce_SceneFadePhase.w
    addq.w  #0x4, SevenForce_LifecyclePhaseOffset(a5)
    move.w  #0x30, SevenForce_AngleOrSpawnTimer(a5)
    move.w  recScreenY(a5), SevenForce_FadeOriginY(a5)
    move.w  #0x180, SevenForce_AnglePhase(a5)
    move.w  #0x6, PaletteEffectLine0Value.w
    move.w  #0x6, PaletteEffectLine1Value.w
    move.w  #0x6, PaletteEffectLine2Value.w
    move.w  #0x6, PaletteEffectLine3Value.w
    movea.w  #FixedRecordC9E0, a0
    moveq  #ObjectSelector_EmptyRecord, d0
    moveq  #ObjectSelector_EmptyRecord, d1
    jsr  RetireNonmatchingRecordsInAllPools.l
    bsr.w  AngleTween_Clear
SevenForce_IntroFade_ApplyRecordVisualAttributes:
    move.w  #RecControl_RenderMovingTimedPacked, recRenderState(a5)
    move.b  #0x4, recRenderPriorityBucket(a5)
    bra.w  SevenForce_IntroSelectMappingByPosition
SevenForce_IntroFadeTick:
    subq.w  #0x1, SevenForce_AngleOrSpawnTimer(a5)
    bpl.opt  SevenForce_IntroFadeTick_UpdateFadeCounters
    addq.w  #0x4, SevenForce_LifecyclePhaseOffset(a5)
    rts
SevenForce_IntroFadeTick_UpdateFadeCounters:
    jsr  Random_Next.l
    move.w  #0x8000, PaletteEffectStep.w
    move.w  #PaletteEffect_AllLines, PaletteEffectLineMask.w
    cmpi.w  #PaletteFade_Normal, PaletteEffectLine0Value.w
    beq.opt  SevenForce_IntroFadeTick_StepPalette
    move.w  SceneFrameCounter.w, d0
    andi.w  #0x1, d0
    bne.opt  SevenForce_IntroFadeTick_StepPalette
    cmpi.w  #0x18, SevenForce_AngleOrSpawnTimer(a5)
    bpl.opt  SevenForce_IntroFadeTick_StepPalette
    subq.w  #0x1, PaletteEffectLine0Value.w
    subq.w  #0x1, PaletteEffectLine1Value.w
    subq.w  #0x1, PaletteEffectLine2Value.w
    subq.w  #0x1, PaletteEffectLine3Value.w
SevenForce_IntroFadeTick_StepPalette:
    jsr  PaletteFade_Step.l
    cmpi.w  #0x18, SevenForce_AngleOrSpawnTimer(a5)
    bpl.opt  SevenForce_IntroFadeTick_PrepareShardSpawn
    move.w  SceneFrameCounter.w, d0
    andi.w  #0x7, d0
    bne.w  SevenForce_IntroFadeTick_PrepareShardSpawn
SevenForce_IntroFadeTick_PrepareShardSpawn:
    move.w  SevenForce_FadeOriginY(a5), d0
    btst  #SceneFrame_2FrameToggleBit, SceneFrameCounter_LowByte.w
    bne.opt  SevenForce_IntroFadeTick_AdvanceShardPhase
    addq.w  #0x2, d0
SevenForce_IntroFadeTick_AdvanceShardPhase:
    move.w  d0, recScreenY(a5)
    addi.w  #0x10e, SevenForce_AnglePhase(a5)
    andi.w  #TrigWave_OffsetMask, SevenForce_AnglePhase(a5)
    jsr  FindFreeRecord_C980.l
    bne.opt  SevenForce_IntroFadeTick_ShardComplete
    move.w  recScreenX(a5), recScreenX(a0)
    move.w  recScreenY(a5), recScreenY(a0)
    movea.l  #SineTable, a1
    movea.l  #CosineTable, a2
    move.w  SevenForce_AnglePhase(a5), d0
    move.w  (a1, d0.w), d1
    move.w  (a2, d0.w), d2
    ext.l  d1
    ext.l  d2
    asl.l  #0x5, d1
    asl.l  #0x5, d2
    move.l  d1, recMotionY(a0)
    move.l  d2, recMotionX(a0)
    btst  #0x0, RandomState_Byte1.w
    bne.opt  SevenForce_IntroFadeTick_UseAlternateAnimatedDriftShard
    move.w  #ObjectSelector_RenderOverrideScriptAppearance, recType(a0)
    move.w  #RecControl_RenderMoving, RenderOverrideRecord_RenderState(a0)
    btst  #SceneFrame_ParityBit, SceneFrameCounter_LowByte.w
    bne.opt  SevenForce_IntroFadeTick_SelectShardAppearanceScript
    move.l  #AppearanceScript_BurstPal0, AppearanceRecord_ScriptCursor(a0)
    rts
SevenForce_IntroFadeTick_SelectShardAppearanceScript:
    move.l  #AppearanceScript_BurstPal0Flicker, AppearanceRecord_ScriptCursor(a0)
    rts
SevenForce_IntroFadeTick_UseAlternateAnimatedDriftShard:
    move.w  #ObjectSelector_PolarFormationAnimatedDrift, recType(a0)
SevenForce_IntroFadeTick_ShardComplete:
    rts
SevenForce_IntroSelectMappingByPosition:
    clr.w  recWordMappingTimer(a5)
    cmpi.w  #0x120, recScreenX(a5)
    bpl.opt  SevenForce_IntroSelectMapping_RightSide
    move.w  #0x0B9|VDP_TileHFlip, recTileAttributes(a5)
    tst.w  UndergroundMine_RouteModeOffset.w
    bne.opt  SevenForce_IntroSelectMapping_LeftAlternate
    move.l  #SevenForce_IntroSideAltAnim, recMappingFrame(a5)
    rts
SevenForce_IntroSelectMapping_LeftAlternate:
    move.l  #SevenForce_IntroAlignAnim, recMappingFrame(a5)
    rts
SevenForce_IntroSelectMapping_RightSide:
    move.w  #0xb9, recTileAttributes(a5)
    tst.w  UndergroundMine_RouteModeOffset.w
    bne.opt  SevenForce_IntroSelectMapping_RightAlternate
    move.l  #SevenForce_IntroAlignAnim, recMappingFrame(a5)
    rts
SevenForce_IntroSelectMapping_RightAlternate:
    move.l  #SevenForce_IntroSideAltAnim, recMappingFrame(a5)
    rts
SevenForce_IntroTrackAnchor:
    move.w  SceneFrameCounter.w, d0
    andi.w  #0xf, d0
    bne.opt  SevenForce_IntroTrackAnchor_Continue
    bsr.opt  SevenForce_IntroSelectMappingByPosition
SevenForce_IntroTrackAnchor_Continue:
    btst  #SceneFrame_ParityBit, SceneFrameCounter_LowByte.w
    bne.opt  SevenForce_IntroTrackAnchor_AdjustX
    movea.l  #ObjectPoolD400Start+0x180, a0
    jsr  FindFreeRecord_C980_FromA0.l
    bne.opt  SevenForce_IntroTrackAnchor_AdjustX
    move.w  #ObjectSelector_PolarFormationTransientFlash, recType(a0)
    move.w  #RecControl_RenderPacked|RecControl_TimedMapping, recRenderState(a0)
    move.l  recMappingFrame(a5), recMappingFrame(a0)
    move.w  recWordMappingTimer(a5), recWordMappingTimer(a0)
    move.w  recScreenX(a5), recScreenX(a0)
    move.w  recScreenY(a5), recScreenY(a0)
    move.w  recTileAttributes(a5), recTileAttributes(a0)
SevenForce_IntroTrackAnchor_AdjustX:
    moveq  #0, d1
    move.w  recScreenX(a5), d0
    sub.w  SevenForce_TargetAnchorX(a5), d0
    cmpi.w  #0x8, d0
    bpl.opt  SevenForce_IntroTrackAnchor_MoveLeft
    cmpi.w  #0xfff8, d0
    bmi.opt  SevenForce_IntroTrackAnchor_MoveRight
    move.w  SevenForce_TargetAnchorX(a5), recScreenX(a5)
    addq.w  #0x1, d1
SevenForce_IntroTrackAnchor_AdjustY:
    move.w  recScreenY(a5), d0
    sub.w  SevenForce_TargetAnchorY(a5), d0
    cmpi.w  #0x8, d0
    bpl.opt  SevenForce_IntroTrackAnchor_MoveUp
    cmpi.w  #0xfff8, d0
    bmi.opt  SevenForce_IntroTrackAnchor_MoveDown
    move.w  SevenForce_TargetAnchorY(a5), recScreenY(a5)
    move.w  d1, d1
    beq.opt  SevenForce_IntroTrackAnchor_WaitForAlignment
    addq.w  #0x4, SevenForce_LifecyclePhaseOffset(a5)
    move.w  #0x80, SevenForce_AngleOrSpawnTimer(a5)
SevenForce_IntroTrackAnchor_WaitForAlignment:
    rts
SevenForce_IntroTrackAnchor_MoveLeft:
    subi.w  #0x8, recScreenX(a5)
    bra.opt  SevenForce_IntroTrackAnchor_AdjustY
SevenForce_IntroTrackAnchor_MoveRight:
    addi.w  #0x8, recScreenX(a5)
    bra.opt  SevenForce_IntroTrackAnchor_AdjustY
SevenForce_IntroTrackAnchor_MoveUp:
    subi.w  #0x8, recScreenY(a5)
    rts
SevenForce_IntroTrackAnchor_MoveDown:
    addi.w  #0x8, recScreenY(a5)
    rts
SevenForce_IntroSpawnCornerRecordsOrAdvance:
    subq.w  #0x4, SevenForce_AngleOrSpawnTimer(a5)
    cmpi.w  #0x8, SevenForce_AngleOrSpawnTimer(a5)
    bpl.opt  SevenForce_IntroSpawnCornerRecords_SpawnWindow
    move.w  #SevenForce_Phase_IntroRestoreQueuedPhase, SevenForce_LifecyclePhaseOffset(a5)
    move.w  #0x10, SevenForce_AngleOrSpawnTimer(a5)
    move.w  #RecControl_RenderEnabled|1<<RecRenderPosition_SuppressShakeBit, recRenderState(a5)
    move.w  #0x260|VDP_TilePalette3, recTileAttributes(a5)
    move.w  #SingleSprite_Size32x32, recSingleSpriteSizeAndLink(a5)
    move.w  #SingleSprite_Center32x32, recSingleSpriteXOffset(a5)
    rts
SevenForce_IntroSpawnCornerRecords_SpawnWindow:
    btst  #SceneFrame_ParityBit, SceneFrameCounter_LowByte.w
    bne.opt  SevenForce_IntroSpawnCornerRecords_Complete
    movea.l  #SevenForce_FlipBitsPerCorner, a1
    movea.l  #SevenForce_TileAttributePerCorner, a2
    moveq  #0, d1
    move.w  #0x3, d7
SevenForce_IntroSpawnCornerRecords_NextCorner:
    jsr  FindFreeRecord_D400.l
    bne.opt  SevenForce_IntroSpawnCornerRecords_Complete
    move.w  #ObjectSelector_TimedFlashRecord, recType(a0)
    move.w  (a1, d1.w), d2
    move.w  (a2, d1.w), recTileAttributes(a0)
    move.w  #RecControl_RenderPacked, recRenderState(a0)
    move.l  #SevenForce_IntroCornerFlashMappingFrame, recMappingFrame(a0)
    move.w  #TimedFlash_AltFrameMask, TimedFlashRecord_FlashMask(a0)
    move.w  #0x10, TimedFlashRecord_Lifetime(a0)
    move.w  SevenForce_AngleOrSpawnTimer(a5), d0
    btst  #0x0, d2
    beq.opt  SevenForce_IntroSpawnCornerRecords_StoreX
    eori.w  #0xffff, d0
    addq.w  #0x1, d0
SevenForce_IntroSpawnCornerRecords_StoreX:
    add.w  SevenForce_TargetAnchorX(a5), d0
    move.w  d0, recScreenX(a0)
    move.w  SevenForce_AngleOrSpawnTimer(a5), d0
    btst  #0x1, d2
    beq.opt  SevenForce_IntroSpawnCornerRecords_StoreY
    eori.w  #0xffff, d0
    addq.w  #0x1, d0
SevenForce_IntroSpawnCornerRecords_StoreY:
    add.w  SevenForce_TargetAnchorY(a5), d0
    move.w  d0, recScreenY(a0)
    addq.w  #0x2, d1
    dbra  d7, SevenForce_IntroSpawnCornerRecords_NextCorner
SevenForce_IntroSpawnCornerRecords_Complete:
    rts

/*
 * Indexed by the loop counter, two bytes per spawned type $0250.
 */
SevenForce_FlipBitsPerCorner:
    .2byte  0x0002,0x0003,0x0000,0x0001
/*
 * Indexed by the same loop counter.
 */
SevenForce_TileAttributePerCorner:
    .2byte  0x0200,0x0A00,0x1200,0x1A00

SevenForce_IntroRestoreQueuedPhase:
    subq.w  #0x1, SevenForce_AngleOrSpawnTimer(a5)
    bmi.opt  SevenForce_IntroRestoreQueuedPhase_ResetFields
    rts
SevenForce_IntroRestoreQueuedPhase_ResetFields:
    move.w  SevenForce_TransitionReturnPhase(a5), SevenForce_LifecyclePhaseOffset(a5)
    moveq  #0, d0
    move.w  d0, SevenForce_TransitionReturnPhase(a5)
    move.w  d0, SevenForce_AngleOrSpawnTimer(a5)
    move.w  d0, SevenForce_TargetAnchorX(a5)
    move.w  d0, SevenForce_TargetAnchorY(a5)
    move.w  d0, SevenForce_SequenceTimer(a5)
    move.w  d0, SevenForce_TransitionScratch(a5)
    move.w  d0, SevenForce_AngleBaseOrMotionPhase(a5)
    move.w  d0, SevenForce_AnglePhase(a5)
    move.w  d0, SevenForce_SceneMode.w
    move.w  d0, SevenForce_SceneAngle.w
    move.w  d0, SevenForce_SceneStepTimer.w
    move.w  d0, SevenForce_SceneAngleTarget.w
    move.w  d0, SevenForce_SceneSpawnTimer.w
    move.w  d0, SevenForce_SceneRandomTimer.w
    move.w  d0, SevenForce_SceneHoldTimer.w
    move.w  d0, SevenForce_SceneDirection.w
    move.w  d0, SevenForce_SceneTimer.w
    bsr.w  SevenForce_DispatchLifecyclePhase
    rts
SevenForce_IntroFadeOut:
    movea.l  #SharedAngleFollow_PaletteData, a4
    jsr  PaletteFadePair_LoadFromStream(pc)
    vanilla_nop
    addq.w  #0x4, SevenForce_LifecyclePhaseOffset(a5)
    move.w  #0x0, SevenForce_SceneFadePhase.w
    move.w  #0x6, PaletteEffectLine0Value.w
    move.w  #0x6, PaletteEffectLine1Value.w
    move.w  #0x6, PaletteEffectLine2Value.w
    move.w  #0x6, PaletteEffectLine3Value.w
    movea.w  #FixedRecordC9E0, a0
    moveq  #ObjectSelector_EmptyRecord, d0
    moveq  #ObjectSelector_EmptyRecord, d1
    jsr  RetireNonmatchingRecordsInAllPools.l
    bsr.w  AngleTween_Clear
    bra.w  SevenForce_IntroFade_ApplyRecordVisualAttributes
SevenForce_IntroSpawnTransitionRecords:
    bset  #PlayerEncounterTransitionLatchBit, Player1EncounterTransitionField.w
    bset  #PlayerEncounterTransitionLatchBit, Player2EncounterTransitionField.w
    addq.w  #0x4, SevenForce_LifecyclePhaseOffset(a5)
    move.w  #0xf0, SevenForce_SceneSpawnTimer.w
    move.w  #0x3, d7
SevenForce_IntroSpawnTransitionRecords_NextRecord:
    jsr  FindFreeRecord_D400.l
    bne.opt  SevenForce_IntroSpawnTransitionRecords_Complete
    move.w  #ObjectSelector_RetargetingOrbitEmitter, recType(a0)
    move.w  recScreenX(a5), recScreenX(a0)
    move.w  recScreenY(a5), recScreenY(a0)
    dbra  d7, SevenForce_IntroSpawnTransitionRecords_NextRecord
SevenForce_IntroSpawnTransitionRecords_Complete:
    rts
SevenForce_IntroScreenShakeFade:
    move.w  SceneFrameCounter.w, d0
    andi.w  #0x7, d0
    bne.opt  SevenForce_IntroScreenShakeFade_Advance
    move.b  #0xcb, d0
    jsr  SoundCommandQueue_Enqueue.l
SevenForce_IntroScreenShakeFade_Advance:
    move.w  #0x8, ScreenShakeXCountdown.w
    subq.w  #0x1, SevenForce_SceneSpawnTimer.w
    bpl.opt  SevenForce_IntroScreenShakeFade_UpdateFadeCounters
    move.w  #SevenForce_Phase_IntroRetireAndFade, SevenForce_LifecyclePhaseOffset(a5)
    move.w  #UndergroundMine_RouteModeUrchin, UndergroundMine_RouteModeOffset.w
    rts
SevenForce_IntroScreenShakeFade_UpdateFadeCounters:
    move.w  #0x8000, PaletteEffectStep.w
    move.w  #PaletteEffect_AllLines, PaletteEffectLineMask.w
    cmpi.w  #PaletteFade_Normal, PaletteEffectLine0Value.w
    beq.opt  SevenForce_IntroScreenShakeFade_StepPalette
    move.w  SceneFrameCounter.w, d0
    andi.w  #0x1, d0
    bne.opt  SevenForce_IntroScreenShakeFade_StepPalette
    cmpi.w  #0x48, SevenForce_SceneSpawnTimer.w
    bpl.opt  SevenForce_IntroScreenShakeFade_StepPalette
    subq.w  #0x1, PaletteEffectLine0Value.w
    subq.w  #0x1, PaletteEffectLine1Value.w
    subq.w  #0x1, PaletteEffectLine2Value.w
    subq.w  #0x1, PaletteEffectLine3Value.w
SevenForce_IntroScreenShakeFade_StepPalette:
    jmp  PaletteFade_Step.l
SevenForce_IntroRebuildAngleFollowRecords:
    addq.w  #0x4, SevenForce_LifecyclePhaseOffset(a5)
    bsr.w  SevenForce_IntroInitializeAngleFollowRecords
    move.w  #0x10, SevenForce_SceneSpawnTimer.w
    rts
SevenForce_ClearScrollSetup:
    bsr.w  SevenForce_ClearCueSoundAndSpawnScroll
    subq.w  #0x1, SevenForce_SceneSpawnTimer.w
    bpl.opt  SevenForce_ClearScrollSetup_WaitForTimer
    addq.w  #0x4, SevenForce_LifecyclePhaseOffset(a5)
    move.w  #0x8, (Player1Record+0x74).w
    move.w  #0x8, (Player2Record+0x74).w
    move.w  #0x10, SevenForce_IntroPrimaryRecord.w
    move.w  #RecControl_RenderMovingTimedPacked, SevenForce_IntroPrimaryRenderState.w
    move.w  recScreenX(a5), SevenForce_IntroPrimaryScreenX.w
    move.w  recScreenY(a5), SevenForce_IntroPrimaryScreenY.w
    subq.w  #0x8, SevenForce_IntroPrimaryScreenY.w
    move.l  #SevenForce_IntroAlignAnim, SevenForce_IntroPrimaryMapping.w
    move.w  #0x0, SevenForce_IntroPrimaryMappingTimer.w
    move.l  #-0x40000, SevenForce_IntroPrimaryVelocityY.w
SevenForce_ClearScrollSetup_WaitForTimer:
    rts
SevenForce_ClearScrollAdvance:
    bsr.w  SevenForce_ClearCueSoundAndSpawnScroll
    addi.l  #0x2000, SevenForce_IntroPrimaryVelocityY.w
    bmi.opt  SevenForce_ClearScrollAdvance_Continue
    move.w  recScreenY(a5), d0
    subi.w  #0x1c, d0
    cmp.w  SevenForce_IntroPrimaryScreenY.w, d0
    bpl.opt  SevenForce_ClearScrollAdvance_Continue
    addq.w  #0x4, SevenForce_LifecyclePhaseOffset(a5)
    move.w  #0x8, SevenForce_SceneSpawnTimer.w
    move.l  #0x0, SevenForce_IntroPrimaryVelocityY.w
    move.w  #0x0, SevenForce_IntroPrimaryMappingTimer.w
    move.l  #SevenForce_IntroSecStrmAnim, SevenForce_IntroPrimaryMapping.w
    move.w  #BannerMode_StageClearBegin, BannerMode.w
SevenForce_ClearScrollAdvance_Continue:
    rts
SevenForce_ClearScrollWait:
    bsr.w  SevenForce_ClearCueSoundAndSpawnScroll
    subq.w  #0x1, SevenForce_SceneSpawnTimer.w
    bpl.opt  SevenForce_ClearScrollWait_WaitForTimer
    addq.w  #0x4, SevenForce_LifecyclePhaseOffset(a5)
    move.w  #0x20, SevenForce_SceneSpawnTimer.w
    move.w  #0x0, SevenForce_IntroPrimaryMappingTimer.w
    move.l  #SevenForce_IntroEntryAnim, SevenForce_IntroPrimaryMapping.w
SevenForce_ClearScrollWait_WaitForTimer:
    rts
SevenForce_ClearSpawnSecondary:
    bsr.w  SevenForce_ClearCueSoundAndSpawnScroll
    subq.w  #0x1, SevenForce_SceneSpawnTimer.w
    bpl.opt  SevenForce_ClearSpawnSecondary_WaitForTimer
    addq.w  #0x4, SevenForce_LifecyclePhaseOffset(a5)
    move.w  #0x40, SevenForce_SceneSpawnTimer.w
    move.w  #0x0, SevenForce_IntroPrimaryMappingTimer.w
    move.l  #SevenForce_IntroSecLnchAnim, SevenForce_IntroPrimaryMapping.w
    bsr.w  SevenForce_IntroInitializeSecondaryRecord
    move.w  #0x140, recScreenX(a0)
    move.w  #0xae, recScreenY(a0)
    move.l  #-0x10000, recMotionY(a0)
SevenForce_ClearSpawnSecondary_WaitForTimer:
    rts
SevenForce_ClearTrackSecondary:
    bsr.w  SevenForce_ClearTrackSecondaryPosition
    addi.l  #0x1000, SevenForce_IntroSecondaryVelocityY.w
    move.w  SevenForce_IntroPrimaryScreenY.w, d0
    subq.w  #0x8, d0
    cmp.w  SevenForce_IntroSecondaryTargetY.w, d0
    bpl.opt  SevenForce_ClearTrackSecondary_Continue
    addq.w  #0x4, SevenForce_LifecyclePhaseOffset(a5)
    move.w  #0x8, SevenForce_SceneSpawnTimer.w
    clr.w  SevenForce_IntroPrimaryMappingTimer.w
    move.l  #SevenForce_IntroSecStrmAnim, SevenForce_IntroPrimaryMapping.w
    andi.w  #VDP_TileHFlipClearMask, SevenForce_IntroPrimaryTileAttributes.w
    clr.l  SevenForce_IntroSecondaryVelocityY.w
    move.w  #0x168, SevenForce_IntroSecondaryTargetX.w
    move.w  #0xba, SevenForce_IntroSecondaryTargetY.w
SevenForce_ClearTrackSecondary_Continue:
    rts
SevenForce_ClearLaunchTarget:
    bsr.w  SevenForce_ClearTrackSecondaryPosition
    subq.w  #0x1, SevenForce_SceneSpawnTimer.w
    bpl.w  SevenForce_ClearLaunchTarget_WaitForTimer
    addq.w  #0x4, SevenForce_LifecyclePhaseOffset(a5)
    move.w  #0x8, SevenForce_SceneSpawnTimer.w
    move.w  #0x0, SevenForce_IntroPrimaryMappingTimer.w
    move.l  #SevenForce_IntroTgtLnchAnim, SevenForce_IntroPrimaryMapping.w
    ori.w  #VDP_TileHFlip, SevenForce_IntroPrimaryTileAttributes.w
    move.l  #-0x20000, SevenForce_IntroPrimaryVelocityY.w
    move.w  #0x13c, SevenForce_IntroSecondaryTargetX.w
    move.w  #0xb0, SevenForce_IntroSecondaryTargetY.w
    move.l  #-0x18000, SevenForce_IntroSecondaryVelocityY.w
    move.l  #-0x20000, SevenForce_IntroSecondaryVelocityX.w
    move.w  #0x0, SevenForce_IntroSecondaryPhase.w
    move.w  #0x10, SevenForce_IntroTargetRecord.w
    move.w  #RecControl_RenderMovingTimedPacked, SevenForce_IntroTargetRenderState.w
    move.w  #0xb9, SevenForce_IntroTargetTileAttributes.w
    move.w  recScreenX(a5), SevenForce_IntroTargetScreenX.w
    move.w  recScreenY(a5), SevenForce_IntroTargetScreenY.w
    subi.w  #0x34, SevenForce_IntroTargetScreenY.w
    move.l  #SevenForce_TgtLaunchAnim, SevenForce_IntroTargetMapping.w
    move.w  #0x0, SevenForce_IntroTargetMappingTimer.w
    move.l  #-0xc000, SevenForce_IntroTargetVelocityX.w
    move.l  #-0x4000, SevenForce_IntroTargetVelocityY.w
SevenForce_ClearLaunchTarget_WaitForTimer:
    rts
SevenForce_ClearDescendTarget:
    bsr.w  SevenForce_ClearTrackSecondaryPosition
    addi.l  #0x2000, SevenForce_IntroSecondaryVelocityY.w
    addi.l  #0x2000, SevenForce_IntroPrimaryVelocityY.w
    bmi.opt  SevenForce_ClearDescendTarget_Continue
    move.w  recScreenY(a5), d0
    subi.w  #0x1c, d0
    cmp.w  SevenForce_IntroPrimaryScreenY.w, d0
    bpl.opt  SevenForce_ClearDescendTarget_Continue
    addq.w  #0x4, SevenForce_LifecyclePhaseOffset(a5)
    move.l  #0x28000, recMotionY(a5)
    move.l  #0x0, SevenForce_IntroPrimaryVelocityY.w
    move.w  #0x0, SevenForce_IntroPrimaryMappingTimer.w
    move.l  #SevenForce_IntroDescentAnim, SevenForce_IntroPrimaryMapping.w
SevenForce_ClearDescendTarget_Continue:
    rts
SevenForce_ClearUpdateSecondary:
    bsr.w  SevenForce_ClearCueSoundAndSpawnScroll
    bsr.opt  SevenForce_ClearAdvanceSecondaryRecord
    cmpi.w  #0x80, recScreenY(a5)
    bpl.opt  SevenForce_ClearUpdateSecondary_Continue
    addq.w  #0x4, SevenForce_LifecyclePhaseOffset(a5)
    move.w  #0x60, SevenForce_SceneSpawnTimer.w
    move.l  #0x0, recMotionY(a5)
    rts
SevenForce_ClearUpdateSecondary_Continue:
    subi.l  #0x4000, recMotionY(a5)
    move.w  recScreenY(a5), d0
    subi.w  #0x1c, d0
    move.w  d0, SevenForce_IntroPrimaryScreenY.w
    rts
SevenForce_RequestStageClear:
    bsr.opt  SevenForce_ClearCueSoundAndSpawnScroll
    bsr.opt  SevenForce_ClearAdvanceSecondaryRecord
    subq.w  #0x1, SevenForce_SceneSpawnTimer.w
    bpl.opt  SevenForce_RequestStageClear_WaitForTimer
    bset  #StageClear_RequestBit, StageClearRequestFlags.w
SevenForce_RequestStageClear_WaitForTimer:
    rts
SevenForce_ClearAdvanceSecondaryRecord:
    movea.w  #SevenForce_IntroSecondaryRecord, a0
    move.w  SevenForce_IntroSecondaryPhaseOffset(a0), d0
    bne.opt  SevenForce_ClearAdvanceSecondaryRecord_AlreadyComplete
    move.w  SevenForce_IntroSecondaryTargetX.w, d1
    move.w  SevenForce_IntroSecondaryTargetY.w, d2
    jsr  ImpactTrailRecord_SpawnEveryEightFramesNearPosition.l
    addi.l  #0x2000, recMotionY(a0)
    cmpi.w  #0x120, recScreenY(a0)
    bmi.opt  SevenForce_ClearAdvanceSecondaryRecord_ContinueMotion
    addq.w  #0x4, SevenForce_IntroSecondaryPhaseOffset(a0)
    move.w  #RecControl_Hidden, recRenderState(a0)
    move.l  #0x0, recMotionX(a0)
    move.l  #0x0, recMotionY(a0)
SevenForce_ClearAdvanceSecondaryRecord_ContinueMotion:
    rts
SevenForce_ClearAdvanceSecondaryRecord_AlreadyComplete:
    rts
SevenForce_ClearTrackSecondaryPosition:
    move.w  SevenForce_IntroSecondaryTargetX.w, d1
    move.w  SevenForce_IntroSecondaryTargetY.w, d2
    jsr  ImpactTrailRecord_SpawnEveryEightFramesNearPosition.l
SevenForce_ClearCueSoundAndSpawnScroll:
    btst  #StageClear_RequestBit, StageClearRequestFlags.w
    bne.opt  SevenForce_ClearCueSoundAndSpawnScroll_CheckSpawnFrame
    move.w  SceneFrameCounter.w, d0
    andi.w  #0x7, d0
    bne.opt  SevenForce_ClearCueSoundAndSpawnScroll_CheckSpawnFrame
    move.b  #0xc5, d0
    jsr  SoundCommandQueue_Enqueue.l
SevenForce_ClearCueSoundAndSpawnScroll_CheckSpawnFrame:
    btst  #SceneFrame_ParityBit, SceneFrameCounter_LowByte.w
    bne.opt  SevenForce_ClearCueSoundAndSpawnScroll_SkipSpawn
    move.w  #0x3f, d2
    move.w  #0x1f, d3
    moveq  #0, d4
    move.l  #-0x11f000, d5
    move.w  #0x120, d6
    move.w  #0x168, d7
    jmp  RandomOffsetRecord_Spawn.l
SevenForce_ClearCueSoundAndSpawnScroll_SkipSpawn:
    rts
