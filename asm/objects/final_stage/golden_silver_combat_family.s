/* MODULE OWNERSHIP */
/* @module final_stage_golden_silver_combat_family $05F3B4 $061D32 */
/* @region m68k_code golden_silver_controller_dispatch_and_palette $05F3B4 $05F418 */
/* @region structured_data golden_silver_palette_words $05F418 $05F424 */
/* @region m68k_code golden_silver_timer_and_cue $05F424 $05F546 */
/* @region structured_data golden_silver_lifecycle_phase_dispatch_offsets $05F546 $05F5B6 */
/* @region m68k_code golden_silver_initial_lifecycle_phases $05F5B6 $05F662 */
/* @region structured_data golden_silver_scene_palette_words $05F662 $05F66A */
/* @region m68k_code golden_silver_child_record_setup $05F66A $05F6EC */
/* @region structured_data golden_silver_entry_pickup_selectors $05F6EC $05F6F4 */
/* @region m68k_code golden_silver_intro_phases $05F6F4 $05F810 */
/* @region structured_data golden_silver_tile_script_table $05F810 $05F820 */
/* @region m68k_code golden_silver_core_phases $05F820 $05FB36 */
/* @region structured_data golden_silver_setup_command_list $05FB36 $05FB40 */
/* @region m68k_code golden_silver_reposition_and_clear_phases $05FB40 $05FCD6 */
/* @region structured_data golden_silver_random_pattern_flags $05FCD6 $05FCDA */
/* @region m68k_code golden_silver_pattern_selection $05FCDA $06008E */
/* @region structured_data golden_silver_timer_by_difficulty $06008E $060096 */
/* @region m68k_code golden_silver_movement_phases $060096 $0601B6 */
/* @region structured_data golden_silver_speed_by_difficulty $0601B6 $0601C6 */
/* @region m68k_code golden_silver_hazard_and_ring_phases $0601C6 $06069A */
/* @region structured_data golden_silver_speed_bytes_by_difficulty $06069A $06069E */
/* @region m68k_code golden_silver_pattern_transition_helpers $06069E $0606DA */
/* @region structured_data golden_silver_timer_table $0606DA $0606E2 */
/* @region m68k_code golden_silver_scroll_and_effect_helpers $0606E2 $060808 */
/* @region structured_data golden_silver_row_jitter_bytes $060808 $060818 */
/* @region m68k_code golden_silver_set_row_priority_bits $060818 $06083C */
/* @region structured_data golden_silver_tile_band_rows $06083C $060842 */
/* @region m68k_code golden_silver_queue_tile_bands $060842 $06087A */
/* @region structured_data golden_silver_tile_rows $06087A $06088C */
/* @region m68k_code golden_silver_transient_effect_spawn $06088C $060A20 */
/* @region structured_data golden_silver_damage_satellite_motion_phase_dispatch_offsets $060A20 $060A36 */
/* @region structured_data golden_silver_damage_satellite_contact_tile_attributes $060A36 $060A3E */
/* @region structured_data golden_silver_damage_satellite_attack_bit_offsets $060A3E $060A46 */
/* @region m68k_code golden_silver_damage_satellite_lifecycle $060A46 $061540 */
/* @region structured_data golden_silver_homing_burst_trail_appearance_rows $061540 $06155E */
/* @region m68k_code golden_silver_impact_burst_update $06155E $061574 */
/* @region structured_data golden_silver_impact_burst_phase_dispatch_offsets $061574 $06157A */
/* @region m68k_code golden_silver_impact_burst_lifecycle_phases $06157A $0616A4 */
/* @region structured_data golden_silver_phase_burst_phase_dispatch_offsets $0616A4 $0616AA */
/* @region m68k_code golden_silver_phase_burst_lifecycle_phases $0616AA $0618C6 */
/* @region structured_data golden_silver_bouncing_debris_appearance_script $0618C6 $0618F0 */
/* @region m68k_code golden_silver_phase_burst_ring_spawn_by_difficulty $0618F0 $061976 */
/* @region structured_data golden_silver_phase_burst_ring_count_by_difficulty $061976 $06197E */
/* @region structured_data golden_silver_phase_burst_ring_angles $06197E $061988 */
/* @region m68k_code golden_silver_phase_burst_impact_burst_spawn $061988 $0619D6 */
/* @region structured_data golden_silver_phase_burst_speed_by_difficulty $0619D6 $0619DA */
/* @region m68k_code golden_silver_phase_burst_mapped_projectile_spawn $0619DA $061B14 */
/* @region structured_data golden_silver_phase_burst_priority_words $061B14 $061B1C */
/* @region m68k_code golden_silver_phase_burst_pose_from_rotation_counter $061B1C $061B7A */
/* @region structured_data golden_silver_phase_burst_pose_byte_rows $061B7A $061B9A */
/* @region m68k_code golden_silver_phase_burst_cue_and_fragment_spawn $061B9A $061CB6 */
/* @region structured_data golden_silver_projection_appearance_rows $061CB6 $061CE6 */
/* @region m68k_code golden_silver_phase_burst_shared_flag_clear $061CE6 $061D32 */
/* @external Angle_FromDeltaXY $003202 */
/* @external AwardScore $0035D6 */
/* @external BannerMessageList_GoldenSilver $039B54 */
/* @external AppearanceScript_BurstPal0 $05639C */
/* @external AppearanceScript_FontSparkleOnce $0566BC */
/* @external AppearanceScriptStep_GoldenSilverCombatFamily_01 $0563A4 */
/* @external AppearanceScriptStep_BurstPal0LargeTail $0563AC */
/* @external AppearanceScriptStep_BurstPal0FlickerMediumTail $0563F6 */
/* @external AppearanceScriptStep_GoldenSilverCombatFamily_02 $056652 */
/* @external DeltaToNearerPlayer $029F7A */
/* @external FindFreeRecord_C980 $0560DA */
/* @external FindFreeRecord_CE00 $055F6A */
/* @external FindFreeRecord_D400 $055FC0 */
/* @external ScriptedAppearance_Update $0561F4 */
/* @external LinkedCombatController_FaceTargetHorizontally $05D0D8 */
/* @external PaletteFade_SetTargetAndStep $00369E */
/* @external PickTargetPlayerByVitality $02A038 */
/* @external Random_Next $003630 */
/* @external RequestSoundCAEveryEighthFrame $02A262 */
/* @external RetireNonmatchingRecordsInAllPools $02A0E0 */
/* @external SoundCommandQueue_Enqueue $003196 */
/* @external SineTable $02977C */
/* @external CosineTable $0297FC */
/* @external VdpDmaQueue_Append4x4Block $001AB0 */
/* @external FinalStageArena_VisibleIdleAnimation $0E4C1E */
/* @external FinalStageArena_TargetPatternMidVitalityAnimation $0E4C74 */
/* @external FinalStageArena_PostPursuitAnimation $0E4CCA */
/* @external FinalStageArena_TargetPatternLowVitalityAnimation $0E4D9A */
/* @external FinalStageArena_TargetPatternFinalTierAnimation $0E4E1E */
/* @external FinalStageArena_TargetPatternHighVitalityAnimation $0E4EBA */
/* @external FinalStageArena_ImpactPatternAnimation $0E4FB8 */
/* @external FinalStageArena_TrackingPatternAnimation $0E5008 */
/* @external FinalStageArena_RingLaunchAnimation $0E513C */
/* @external FinalStageArena_AlternateHazardAnimation $0E518C */
/* @external FinalStageArena_ActiveLaunchAnimation $0E51D6 */
/* @external FinalStageArena_BounceOrDescentAnimation $0E521A */
/* @external FinalStageArena_RingSpawnAnimation $0E52D4 */
/* @external FinalStageArena_RingPatternAnimation $0E5352 */
/* @external FinalStageArena_AnchorReleaseAnimation $0E541C */
/* @external FinalStageArena_LaunchSettleAnimation $0E5538 */
/* @external FinalStageArena_PatternHoldAnimation $0E55B0 */
/* @external FinalStageArena_PhaseTransitionAnimation $0E56C6 */
/* @external FinalStageArena_PursuitPatternAnimation $0E5420 */
/* @external FinalStageArena_TimedFlashFrameB $0E5144 */
/* @external FinalStageArena_TimedFlashFrameA $0E5194 */
/* @external FinalStageArena_CoreDescentFrame $0E5430 */
/* END MODULE OWNERSHIP */
/* Golden Silver: Final Stage installs $05B4 at C980 after Green, or via the
 * alternate arena entry. The $42 banner supplies the Golden Silver name.
 * Owns 56 root phases, four signed-damage satellites and their combat effects.
 * TickAndDispatch runs the phase before scroll/palette post-processing.
 * SatelliteTileAttributes is shared with $0608 formation and $0614 particles;
 * those callers own separate lifecycles. Common appearance/drift handlers and
 * FinalStageArena resource interfaces remain independently owned. */

    .section .rom.final_stage_golden_silver_combat_family,"ax",@progbits

    .global GoldenSilver_SatelliteTileAttributes
    .global GoldenSilver_Update
    .global GoldenSilverDamageSatellite_Update
    .global GoldenSilverProjection_Update
    .global GoldenSilverFallingFragment_Update
    .global GoldenSilverHomingBurst_Update
    .global GoldenSilverHomingBurstTrail_Update
    .global GoldenSilverExitTrail_Update
    .global GoldenSilverBouncingDebris_Update
    .global GoldenSilverAnimatedDebris_Update
    .global GoldenSilverImpactBurst_Update
    .global GoldenSilverPhaseBurst_Update

    .extern Angle_FromDeltaXY
    .extern AwardScore
    .extern BannerMessageList_GoldenSilver
    .extern AppearanceScript_BurstPal0
    .extern AppearanceScript_FontSparkleOnce
    .extern AppearanceScriptStep_GoldenSilverCombatFamily_01
    .extern AppearanceScriptStep_BurstPal0LargeTail
    .extern AppearanceScriptStep_BurstPal0FlickerMediumTail
    .extern AppearanceScriptStep_GoldenSilverCombatFamily_02
    .extern DeltaToNearerPlayer
    .extern FindFreeRecord_C980
    .extern FindFreeRecord_CE00
    .extern FindFreeRecord_D400
    .if GH_OPTIMIZE == 0
    .extern ImmediateCommandInterpreter_Run
    .endif
    .extern ScriptedAppearance_Update
    .extern LinkedCombatController_FaceTargetHorizontally
    .if GH_OPTIMIZE == 0
    .extern TileResampler_BuildScaleSeries
    .endif
    .extern PaletteFade_SetTargetAndStep
    .extern PickTargetPlayerByVitality
    .extern Random_Next
    .extern RequestSoundCAEveryEighthFrame
    .extern RetireNonmatchingRecordsInAllPools
    .extern SoundCommandQueue_Enqueue
    .extern SineTable
    .extern CosineTable
    .if GH_OPTIMIZE == 0
    .extern FinalStageArena_ScaleSourceTileBitstream
    .endif
    .extern VdpDmaQueue_Append4x4Block

    .extern FinalStageArena_VisibleIdleAnimation
    .extern FinalStageArena_TargetPatternMidVitalityAnimation
    .extern FinalStageArena_PostPursuitAnimation
    .extern FinalStageArena_TargetPatternLowVitalityAnimation
    .extern FinalStageArena_TargetPatternFinalTierAnimation
    .extern FinalStageArena_TargetPatternHighVitalityAnimation
    .extern FinalStageArena_ImpactPatternAnimation
    .extern FinalStageArena_TrackingPatternAnimation
    .extern FinalStageArena_RingLaunchAnimation
    .extern FinalStageArena_AlternateHazardAnimation
    .extern FinalStageArena_ActiveLaunchAnimation
    .extern FinalStageArena_BounceOrDescentAnimation
    .extern FinalStageArena_RingSpawnAnimation
    .extern FinalStageArena_RingPatternAnimation
    .extern FinalStageArena_AnchorReleaseAnimation
    .extern FinalStageArena_LaunchSettleAnimation
    .extern FinalStageArena_PatternHoldAnimation
    .extern FinalStageArena_PhaseTransitionAnimation
    .extern FinalStageArena_PursuitPatternAnimation
    .extern FinalStageArena_TimedFlashFrameB
    .extern FinalStageArena_TimedFlashFrameA
    .extern FinalStageArena_CoreDescentFrame
    .include "../../gnu/shared_routines.inc"
#include "../../gnu/hardware/vdp.inc"
    .if GH_OPTIMIZE
    .include "../../gnu/hardware/z80.inc"
    .endif
    .include "../../gnu/game_ram.inc"
    .include "../../gnu/tile_resampler.inc"
    .include "../../gnu/objects/record_fields.inc"
    .include "../../gnu/objects/selectors.inc"
#include "../../gnu/objects/collision_fields.inc"
#include "../../gnu/objects/render_fields.inc"
    .include "../../gnu/objects/appearance_record_fields.inc"
    .include "../../gnu/objects/effect_fields.inc"
    .include "../../gnu/sprite_formats.inc"
    .include "../../gnu/game/player_fields.inc"
    .include "../../gnu/banner_modes.inc"
    .include "../../gnu/trig_wave.inc"
    .include "../../gnu/sound/sound_control.inc"

.equ GsSat_DamageAccum, recVitality
.equ GoldenSilver_RowOffsetStride, 0x04
.equ GoldenSilver_AlternatingRowStride, 0x08
/* Encounter scratch is reused by other scenes; these are this owner's views.
 * The attack high byte carries four orbit bits and four satellite attack bits;
 * the low byte's bit 0 disables satellite collision in the defeat sequence. */
.equ GoldenSilver_DefeatLatch, SceneWorkspace8000+0x81
.equ GoldenSilver_RowPhaseA, SceneWorkspace8000+0x40
.equ GoldenSilver_RowPhaseB, SceneWorkspace8000+0x44
.equ GoldenSilver_ProjectionAngleHistory, SceneWorkspace8000+0x1800
.equ GoldenSilver_ScaleDescriptor, SceneWorkspace8000+0x1E00
.equ GoldenSilver_ScaleSource, SceneWorkspace8000+0x1C00
.equ GsScale_DmaChunkWords, 0x0100
.equ GsScale_DmaChunkCount, 15
.equ GsScale_VramBase, 0x6000
.equ GsScale_VramChunkStep, 0x02000000
.equ GoldenSilver_EntryPickups, MainObjectPoolStart
.equ GoldenSilver_EntryHealthRecovery, GoldenSilver_EntryPickups+3*ObjectRecordSize+PlayerHealthPickup_RecoveryAmount
.equ GoldenSilver_FirstSatellite, MainObjectPoolStart+0x240
.equ GoldenSilver_FirstProjection, MainObjectPoolStart+0x3C0
.equ GoldenSilver_RightPlatform, ObjectPoolDE80Start+0xC0
.equ GoldenSilver_LeftPlatform, ObjectPoolDE80Start+0x120
.equ GoldenSilver_LifecyclePhase, 0x04
/* Phase byte offsets into GoldenSilver_LifecyclePhaseOffsets; each names its handler. */
.equ GoldenSilver_Phase_SelectEncounterPattern, 0x02
.equ GoldenSilver_Phase_TrackPlayerAndSpawn, 0x04
.equ GoldenSilver_Phase_WaitForPlayerCapture, 0x06
.equ GoldenSilver_Phase_WaitForPlayerRelease, 0x0A
.equ GoldenSilver_Phase_DescendAfterLaunch, 0x0E
.equ GoldenSilver_Phase_TrackHorizontalMotion, 0x12
.equ GoldenSilver_Phase_LaunchImpactArc, 0x14
.equ GoldenSilver_Phase_SetupLandingArena, 0x18
.equ GoldenSilver_Phase_TrackTargetAndSpawn, 0x1A
.equ GoldenSilver_Phase_DeployFallingHazards, 0x1C
.equ GoldenSilver_Phase_SpawnRing, 0x24
.equ GoldenSilver_Phase_SpawnRing2, 0x26
.equ GoldenSilver_Phase_AdvanceRingSequence, 0x28
.equ GoldenSilver_Phase_SpawnMappingA, 0x2C
.equ GoldenSilver_Phase_WaitForPatternDecision, 0x2E
.equ GoldenSilver_Phase_PositionPlayerFacing, 0x30
.equ GoldenSilver_Phase_PulseVisibility, 0x34
.equ GoldenSilver_Phase_LoadDifficultyTimer, 0x3C
.equ GoldenSilver_Phase_InitializeChildRecords, 0x3E
.equ GoldenSilver_Phase_DescendArenaCore, 0x54
.equ GoldenSilver_WorldVitality, FixedRecordC9E0+recVitality
/* Root-private unions: countdown, captured facing, and scale pose are exclusive.
 * +4A is intro vscroll, pending jump X.l, finale satellite cursor, or exit timer.
 * +4E is pending jump Y.l or remaining finale satellite conversions.
 * Event bits 0/1/2: palette flash, hit knockback, defeat; bit 7 is finale setup.
 * Boundary bits 0/1 report X clamps; bit 7 enables line-scroll jitter.
 * +52 wraps to $1800 but has no other reader in this owner; +4C finale seed
 * is written once and never read here. Preserve both original stores. */
.equ GoldenSilver_PhaseCountdown, 0x48
.equ GoldenSilver_CapturedFacing, 0x48
.equ GoldenSilver_ScalePoseIndex, 0x48
.equ GoldenSilver_IntroVScroll, 0x4A
.equ GoldenSilver_PendingJumpMotionX, 0x4A
.equ GoldenSilver_FinaleSatelliteCursor, 0x4A
.equ GoldenSilver_StageClearCountdown, 0x4A
.equ GoldenSilver_PendingJumpMotionY, 0x4E
.equ GoldenSilver_FinaleSatellitesRemaining, 0x4E
.equ GoldenSilver_UnusedFinaleSeed, 0x4C
.equ GoldenSilver_UnusedSceneCountdown, 0x52
.equ GoldenSilver_PaletteFlashTimer, 0x58
.equ GoldenSilver_EventFlags, 0x5C
.equ GoldenSilverEvent_HitFlashBit, 0           /* satellite hits flash the palette */
.equ GoldenSilverEvent_PlayerHitResponseBit, 1  /* damage-2 contacts are handled */
.equ GoldenSilverEvent_DefeatCheckBit, 2        /* negative world vitality defeats the pair */
.equ GsEvent_None, 0
.equ GsPulse_VisibleParityBit, 0
.equ GsDefeatLatch_ActiveBit, 0
.equ TimedFlash_AltFrameMask, 1
.equ PaletteFade_MaxWhite, 8
.equ GoldenSilver_BoundaryAndScrollFlags, 0x5D
.equ GoldenSilverBoundary_RightClampBit, 0      /* X was clamped at the right edge (no reader found) */
.equ GoldenSilverBoundary_LeftClampBit, 1       /* X was clamped at the left edge (no reader found) */
.equ GoldenSilverBoundary_RowJitterBit, 7       /* row offsets jitter */
.equ GoldenSilver_SatelliteCollisionStatus, 0x5E
.equ GoldenSilver_PhaseCountdownLowByte, 0x49
.equ GoldenSilver_ChildPlacementPhase, 0x06
.equ GoldenSilver_SceneAttributeMask, SceneWorkspace8000+0x8A
.equ GoldenSilver_HIntVScrollBuffer, SceneWorkspace8000+0x1600
.equ GoldenSilver_HScrollBandTable, HScrollDefaultBuffer+0x60
.equ GoldenSilver_HScrollBandTail, HScrollDefaultBuffer+0x27C
.equ GoldenSilver_HScrollBandPlaneB, HScrollDefaultBuffer+0x280
.equ GoldenSilver_PaletteCycleLiveSlot, CurrentPaletteBuffer+0x16
.equ GoldenSilver_PaletteCycleTargetSlot, TargetPaletteBuffer+0x16
.equ GoldenSilver_PaletteCycleLiveEntry, CurrentPaletteBuffer+0x1C
.equ GoldenSilver_PaletteCycleTargetEntry, TargetPaletteBuffer+0x1C
.equ GoldenSilver_PatternSelectionScratch, SceneWorkspace8000+0x80
/* High byte (+$80) bit layout: bits 0..3 hold orbit-return flags for satellite steps 6/4/2/0;
 * bits 4..7 hold active attack/projection flags for steps 6/4/2/0. Low byte (+$81) is GoldenSilver_DefeatLatch. */
.equ GsPat_Step6OrbitBit, 0
.equ GsPat_Step4OrbitBit, 1
.equ GsPat_Step2OrbitBit, 2
.equ GsPat_Step0OrbitBit, 3
.equ GsPat_Step6AttackBit, 4
.equ GsPat_Step4AttackBit, 5
.equ GsPat_Step2AttackBit, 6
.equ GsPat_Step0AttackBit, 7
.equ GsPat_FreeTrack, 0x00
.equ GsPat_AllOrbitsMask, (1<<GsPat_Step6OrbitBit)|(1<<GsPat_Step4OrbitBit)|(1<<GsPat_Step2OrbitBit)|(1<<GsPat_Step0OrbitBit)
.equ GsPat_AnyAttackMask, (1<<GsPat_Step6AttackBit)|(1<<GsPat_Step4AttackBit)|(1<<GsPat_Step2AttackBit)|(1<<GsPat_Step0AttackBit)
.equ GsPat_InitAllOrbits, GsPat_AllOrbitsMask<<8
.equ GsPat_AllOrbitsDefeat, (GsPat_AllOrbitsMask<<8)|1
.equ GoldenSilver_TransientEffectSelector, ObjectSelector_TimedRetireEffect
.equ GoldenSilver_DamageSatelliteSelector, ObjectSelector_GoldenSilverDamageSatellite
.equ GoldenSilver_PhaseBurstSelector, 0x05FC
.equ GoldenSilver_VelocityDriftParticleSelector, 0x0600
.equ GoldenSilverDamageSatellite_MotionPhase, 0x04
.equ GsSatPhase_TrackPlayer, 0x08
.equ GsSatPhase_FireHoming, 0x0C
.equ GsSatPhase_ApproachCenter, 0x10
.equ GsSat_HitCooldown, 0x58
.equ GoldenSilverDamageSatellite_StepOffset, 0x06
.equ GoldenSilverDamageSatellite_PhaseCountdown, 0x48
.equ GoldenSilverDamageSatellite_OrbitAngle, 0x48
.equ GoldenSilverDamageSatellite_PhaseCounter, 0x4A
.equ GsSat_SavedTileAttr, 0x5A
.equ GoldenSilverPhaseBurst_BurstPhase, 0x04
.equ GoldenSilverPhaseBurst_InitialTileAttributes, 0x5A
.equ GoldenSilverPhaseBurst_PhaseOrSatelliteStep, 0x06
.equ VelDriftPart_AngleLife, 0x48
.equ FinalStageVelocityDriftParticle_MotionScaleX, 0x4C
.equ FinalStageVelocityDriftParticle_MotionScaleY, 0x50
.equ TimedFlashRecord_FlashMask, 0x48
.equ TimedFlashRecord_Lifetime, 0x4A
.equ GoldenSilverImpactBurst_ImpactBurstPhase, 0x04
.equ GoldenSilverImpactBurst_AppearanceTimer, 0x48
.equ GoldenSilverProjection_ProjectionPhase, 0x06
.equ GoldenSilverProjection_PreviousScreenY, 0x5C
.equ GoldenSilverProjection_PreviousScreenX, 0x5E
.equ GoldenSilverProjection_ProjectedCenterY, 0x48
.equ GoldenSilverProjection_ProjectedCenterX, 0x4A
.equ GoldenSilverFallingFragment_LifecyclePhase, 0x04
.equ GoldenSilverHomingBurst_LifecyclePhase, 0x04
.equ GoldenSilverHomingBurst_HeadingAngle, 0x4C
.equ GoldenSilverHomingBurst_AimRefreshTimer, 0x4E
.equ GoldenSilverHomingBurstTrail_AnimationTimer, 0x48
.equ GsHomingTrail_RowOffset, 0x4A
.equ GoldenSilverExitTrail_LifecyclePhase, 0x04
.equ GoldenSilverAnimatedDebris_LifecyclePhase, 0x04
.equ GoldenSilverAnimatedDebris_AppearanceTimer, 0x48
.equ GsDebris_RowOffset, 0x4A

/* Phase dispatch occurs inside the first BSR, not after the display helpers.
 * A newly entered defeat phase executes in this same call. All post-processing
 * still runs after terminal phase $6E; that phase does not retire the root.
 * @input A5.l fixed C980 root, phase $00..$6E in steps of 2; no caller CCR input
 * @trash A0 A1 A2 A3 A4 A6 D0 D1 D2 D3 D4 D5 D6 D7
 * @preserve A5
 * @effect root, C9E0 encounter vitality, CA40 satellites, pickups and effect pools
 * @effect player capture/release, banner, BCD score, shake, palettes and sound
 * @effect line/HInt buffers, DMA queue; finale synchronously writes VDP/VRAM
 * @note CCR path-dependent, not a result; SP balanced, including setup services
 * @note DifficultySetting 0/2/4/6, RunningRank 0..$E even; unchecked table reads
 * @note private fields, integer-only stores and allocator-retained bytes persist
 */
GoldenSilver_Update:
    bsr.opt  GoldenSilver_TickAndDispatch
    bsr.w  GoldenSilver_WriteRowOffsets
    bsr.w  GoldenSilver_JitterRowOffsets
    bsr.w  GoldenSilver_CyclePaletteEntry
    move.w  ScreenShakeXCountdown.w, ScreenShakeYCountdown.w
    btst  #GoldenSilverEvent_HitFlashBit, GoldenSilver_EventFlags(a5)
    beq.opt  GoldenSilver_SelectNormalPalette
    tst.w  GoldenSilver_PaletteFlashTimer(a5)
    bmi.opt  GoldenSilver_SelectBrightPalette
    subq.w  #0x1, GoldenSilver_PaletteFlashTimer(a5)
    bra.opt  GoldenSilver_SelectNormalPalette
GoldenSilver_SelectBrightPalette:
GoldenSilver_ResolveBrightPalettePulse:
    bclr  #CollisionStatus_Damage2SubjectBit, GoldenSilver_SatelliteCollisionStatus(a5)
    beq.opt  GoldenSilver_SelectNormalPalette
    move.w  #0x4, GoldenSilver_PaletteFlashTimer(a5)
    movea.l  #GoldenSilver_PaletteWordsBright, a0
    bra.opt  GoldenSilver_WritePaletteWords
GoldenSilver_SelectNormalPalette:
GoldenSilver_LoadNormalPalette:
    movea.l  #GoldenSilver_PaletteWords, a0
GoldenSilver_WritePaletteWords:
GoldenSilver_BeginPaletteCopy:
    moveq  #2, d7
    movea.w  #GoldenSilver_PaletteCycleLiveSlot, a1
    movea.w  #GoldenSilver_PaletteCycleTargetSlot, a2
GoldenSilver_CopyPalettePair:
    move.w  (a0), (a1)+
    move.w  (a0)+, (a2)+
    dbra  d7, GoldenSilver_CopyPalettePair
    rts

GoldenSilver_PaletteWords:
    .2byte  0x00AE,0x006A,0x0024
GoldenSilver_PaletteWordsBright:
    .2byte  0x0EEE,0x0EEE,0x0EEE

GoldenSilver_TickAndDispatch:
    subq.w  #0x1, GoldenSilver_UnusedSceneCountdown(a5)
    bpl.opt  GoldenSilver_CheckArenaClearCue
    move.w  #0x1800, GoldenSilver_UnusedSceneCountdown(a5)
GoldenSilver_CheckArenaClearCue:
GoldenSilver_CheckVitalityForDefeat:
    tst.w  GoldenSilver_WorldVitality.w
    bpl.opt  GoldenSilver_ClampArenaScreenX
    btst  #GoldenSilverEvent_DefeatCheckBit, GoldenSilver_EventFlags(a5)
    beq.opt  GoldenSilver_ClampArenaScreenX
    move.l  #0x3714126, d0 /* 3,714,126 pts (BCD) */
    jsr  AwardScore.l
    bsr.w  GoldenSilver_EnterCoreDescentContinuation
    bra.w  GoldenSilver_DispatchLifecyclePhase
GoldenSilver_ClampArenaScreenX:
    andi.b  #~(1<<GoldenSilverBoundary_RightClampBit|1<<GoldenSilverBoundary_LeftClampBit)&0xFF, GoldenSilver_BoundaryAndScrollFlags(a5)
    cmpi.w  #0x1a0, recScreenX(a5)
    bmi.opt  GoldenSilver_CheckArenaCollision
    move.w  #0x19e, recScreenX(a5)
    bset  #GoldenSilverBoundary_RightClampBit, GoldenSilver_BoundaryAndScrollFlags(a5)
    bra.opt  GoldenSilver_HandlePlayerCollision
GoldenSilver_CheckArenaCollision:
    cmpi.w  #0xa0, recScreenX(a5)
    bpl.opt  GoldenSilver_HandlePlayerCollision
    move.w  #0xa2, recScreenX(a5)
    bset  #GoldenSilverBoundary_LeftClampBit, GoldenSilver_BoundaryAndScrollFlags(a5)
GoldenSilver_HandlePlayerCollision:
    btst  #GoldenSilverEvent_PlayerHitResponseBit, GoldenSilver_EventFlags(a5)
    beq.opt  GoldenSilver_CheckAnchorCollision
    btst  #CollisionStatus_Damage2SubjectBit, recCollisionStatus(a5)
    beq.opt  GoldenSilver_CheckAnchorCollision
    bclr  #CollisionPolicy_ReceivedAttackTagBit, recCollisionPolicy(a5)
    beq.opt  GoldenSilver_CheckAnchorCollision
    move.w  #GoldenSilver_Phase_DescendAfterLaunch, GoldenSilver_LifecyclePhase(a5)
    move.l  #-0x18000, recMotionY(a5)
    btst  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    bne.opt  GoldenSilver_ApplyMirroredLaunchVelocity
    move.l  #-0x20000, recMotionX(a5)
    bra.opt  GoldenSilver_BeginLaunchTransition
GoldenSilver_ApplyMirroredLaunchVelocity:
    move.l  #0x20000, recMotionX(a5)
    bra.opt  GoldenSilver_BeginLaunchTransition
GoldenSilver_CheckAnchorCollision:
    bclr  #CollisionPolicy_HeldBit, recCollisionPolicy(a5)
    beq.opt  GoldenSilver_DispatchLifecyclePhase
    move.w  recCollisionLink42(a5), d0
    cmpi.w  #Player1Record, d0
    beq.opt  GoldenSilver_MatchAnchorCollisionRecord
    cmpi.w  #Player2Record, d0
    bne.opt  GoldenSilver_DispatchLifecyclePhase
GoldenSilver_MatchAnchorCollisionRecord:
    movea.w  d0, a0
    move.w  recTileAttributes(a0), d0
    andi.w  #VDP_TileHFlip, d0
    move.w  d0, GoldenSilver_CapturedFacing(a5)
    move.w  #GoldenSilver_Phase_WaitForPlayerRelease, GoldenSilver_LifecyclePhase(a5)
    clr.l  recMotionX(a5)
    clr.l  recMotionY(a5)
GoldenSilver_BeginLaunchTransition:
    clr.w  GoldenSilver_PaletteFlashTimer(a5)
    move.b  #1<<GoldenSilverEvent_DefeatCheckBit, GoldenSilver_EventFlags(a5)
    move.w  #RecControl_RenderMovingTimedPacked, recRenderState(a5)
    move.l  #FinalStageArena_LaunchSettleAnimation, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    clr.b  recCollisionMembership(a5)
GoldenSilver_DispatchLifecyclePhase:
    move.w  GoldenSilver_LifecyclePhase(a5), d0
    movea.w  GoldenSilver_LifecyclePhaseOffsets(pc, d0.w), a0
    adda.l  #GoldenSilver_InitializeArena, a0
    jmp  (a0)

GoldenSilver_LifecyclePhaseOffsets:
    .2byte  GoldenSilver_InitializeArena-GoldenSilver_InitializeArena /* phase $00 */
    .2byte  GoldenSilver_SelectEncounterPattern-GoldenSilver_InitializeArena /* phase $02 */
    .2byte  GoldenSilver_TrackPlayerAndSpawn-GoldenSilver_InitializeArena /* phase $04 */
    .2byte  GoldenSilver_WaitForPlayerCapture-GoldenSilver_InitializeArena /* phase $06 */
    .2byte  GoldenSilver_HoldAndLaunchPlayer-GoldenSilver_InitializeArena /* phase $08 */
    .2byte  GoldenSilver_WaitForPlayerRelease-GoldenSilver_InitializeArena /* phase $0A */
    .2byte  GoldenSilver_LaunchAfterPlayerRelease-GoldenSilver_InitializeArena /* phase $0C */
    .2byte  GoldenSilver_DescendAfterLaunch-GoldenSilver_InitializeArena /* phase $0E */
    .2byte  GoldenSilver_LandAndSettle-GoldenSilver_InitializeArena /* phase $10 */
    .2byte  GoldenSilver_TrackHorizontalMotion-GoldenSilver_InitializeArena /* phase $12 */
    .2byte  GoldenSilver_LaunchImpactArc-GoldenSilver_InitializeArena /* phase $14 */
    .2byte  GoldenSilver_BounceAndSpawn-GoldenSilver_InitializeArena /* phase $16 */
    .2byte  GoldenSilver_SetupLandingArena-GoldenSilver_InitializeArena /* phase $18 */
    .2byte  GoldenSilver_TrackTargetAndSpawn-GoldenSilver_InitializeArena /* phase $1A */
    .2byte  GoldenSilver_DeployFallingHazards-GoldenSilver_InitializeArena /* phase $1C */
    .2byte  GoldenSilver_AccelerateFallingHazards-GoldenSilver_InitializeArena /* phase $1E */
    .2byte  GoldenSilver_LandAndReverse-GoldenSilver_InitializeArena /* phase $20 */
    .2byte  GoldenSilver_SettleSecondLanding-GoldenSilver_InitializeArena /* phase $22 */
    .2byte  GoldenSilver_SpawnRing-GoldenSilver_InitializeArena /* phase $24 */
    .2byte  GoldenSilver_SpawnRing-GoldenSilver_InitializeArena /* phase $26 */
    .2byte  GoldenSilver_AdvanceRingSequence-GoldenSilver_InitializeArena /* phase $28 */
    .2byte  GoldenSilver_SpawnMappingB-GoldenSilver_InitializeArena /* phase $2A */
    .2byte  GoldenSilver_SpawnMappingA-GoldenSilver_InitializeArena /* phase $2C */
    .2byte  GoldenSilver_WaitForPatternDecision-GoldenSilver_InitializeArena /* phase $2E */
    .2byte  GoldenSilver_PositionPlayerFacing-GoldenSilver_InitializeArena /* phase $30 */
    .2byte  GoldenSilver_WaitForPlayerTarget-GoldenSilver_InitializeArena /* phase $32 */
    .2byte  GoldenSilver_PulseVisibility-GoldenSilver_InitializeArena /* phase $34 */
    .2byte  GoldenSilver_ResetArenaPosition-GoldenSilver_InitializeArena /* phase $36 */
    .2byte  GoldenSilver_PulseVisibility-GoldenSilver_InitializeArena /* phase $38 */
    .2byte  GoldenSilver_RandomizeEventFlags-GoldenSilver_InitializeArena /* phase $3A */
    .2byte  GoldenSilver_LoadDifficultyTimer-GoldenSilver_InitializeArena /* phase $3C */
    .2byte  GoldenSilver_InitializeChildRecords-GoldenSilver_InitializeArena /* phase $3E */
    .2byte  GoldenSilver_ShutdownChildRecords-GoldenSilver_InitializeArena /* phase $40 */
    .2byte  GoldenSilver_DisplayBanner-GoldenSilver_InitializeArena /* phase $42 */
    .2byte  GoldenSilver_WaitForBannerDismissal-GoldenSilver_InitializeArena /* phase $44 */
    .2byte  GoldenSilver_PlayTransitionCue-GoldenSilver_InitializeArena /* phase $46 */
    .2byte  GoldenSilver_WaitForTransitionCue-GoldenSilver_InitializeArena /* phase $48 */
    .2byte  GoldenSilver_ApplyMapScrollOffset-GoldenSilver_InitializeArena /* phase $4A */
    .2byte  GoldenSilver_SpawnVerticalHazards-GoldenSilver_InitializeArena /* phase $4C */
    .2byte  GoldenSilver_StopMapScroll-GoldenSilver_InitializeArena /* phase $4E */
    .2byte  GoldenSilver_AnimateTileBands-GoldenSilver_InitializeArena /* phase $50 */
    .2byte  GoldenSilver_SpawnArenaCore-GoldenSilver_InitializeArena /* phase $52 */
    .2byte  GoldenSilver_DescendArenaCore-GoldenSilver_InitializeArena /* phase $54 */
    .2byte  GoldenSilver_ShowPhaseBanner-GoldenSilver_InitializeArena /* phase $56 */
    .2byte  GoldenSilver_LaunchFinalSequence-GoldenSilver_InitializeArena /* phase $58 */
    .2byte  GoldenSilver_LandFinalSequence-GoldenSilver_InitializeArena /* phase $5A */
    .2byte  GoldenSilver_ResetAfterLanding-GoldenSilver_InitializeArena /* phase $5C */
    .2byte  GoldenSilver_SpawnPhaseBurst-GoldenSilver_InitializeArena /* phase $5E */
    .2byte  GoldenSilver_PlayPhaseTransition-GoldenSilver_InitializeArena /* phase $60 */
    .2byte  GoldenSilver_SpawnFinalHazards-GoldenSilver_InitializeArena /* phase $62 */
    .2byte  GoldenSilver_DismissPhaseActors-GoldenSilver_InitializeArena /* phase $64 */
    .2byte  GoldenSilver_FadeOutArena-GoldenSilver_InitializeArena /* phase $66 */
    .2byte  GoldenSilver_RepositionArena-GoldenSilver_InitializeArena /* phase $68 */
    .2byte  GoldenSilver_AdvanceToStageClear-GoldenSilver_InitializeArena /* phase $6A */
    .2byte  GoldenSilver_RequestStageClear-GoldenSilver_InitializeArena /* phase $6C */
    .2byte  GoldenSilver_Complete-GoldenSilver_InitializeArena /* phase $6E */
    .if .-GoldenSilver_LifecyclePhaseOffsets != 0x6E+2
        .error "Golden Silver requires word phase offsets $00..$6E"
    .endif

GoldenSilver_InitializeArena:
    movea.w  #FixedRecordC9E0, a0
    moveq  #ObjectSelector_EmptyRecord, d0
    moveq  #ObjectSelector_EmptyRecord, d1
    jsr  RetireNonmatchingRecordsInAllPools.l
    move.w  #HIntMode_VScrollPlaneAEvery8Lines, HIntModeTableOffset.w
    clr.w  HIntSetupPhase.w
    clr.w  GoldenSilver_IntroVScroll(a5)
    bclr  #PlayerEncounterTransitionLatchBit, Player1EncounterTransitionField.w
    bclr  #PlayerEncounterTransitionLatchBit, Player2EncounterTransitionField.w
    move.w  #GoldenSilver_Phase_InitializeChildRecords, GoldenSilver_LifecyclePhase(a5)
    move.w  #VDP_TilePriority, GoldenSilver_SceneAttributeMask.w
    move.w  #RecControl_RenderMovingTimedPacked, recRenderState(a5)
    move.w  #0x280|VDP_TilePalette2, recTileAttributes(a5)
    move.l  #FinalStageArena_VisibleIdleAnimation, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    move.b  #0xbc, recRenderPriorityBucket(a5)
    clr.b  recCollisionMembership(a5)
    move.l  #RecBounds(-34, 16, -20, 20), recPrimaryBoundsLocalTop(a5)
    move.b  #CollisionPolicy_AttackTagMask, recCollisionPolicy(a5)
    move.w  #0x120, recScreenX(a5)
    move.w  #0xde, recScreenY(a5)
    move.w  #0x120, GoldenSilver_PhaseCountdown(a5)
    move.b  #GsEvent_None, GoldenSilver_EventFlags(a5)
    bset  #PlaneScroll_ManualHorizontalBit, PlaneA_ScrollControlFlags.w
    move.b  #VDP_HScroll_PerLine+VDP_VScroll_WholePlane, VdpRegisterCache_ScrollModeValue.w
    movea.l  #GoldenSilver_ScenePaletteWords, a0
    movea.w  #CurrentPaletteBuffer+2, a1
    movea.w  #TargetPaletteBuffer+2, a2
    moveq  #3, d7
GoldenSilver_CopyScenePaletteWordsLoop:
    move.w  (a0), (a1)+
    move.w  (a0)+, (a2)+
    dbra  d7, GoldenSilver_CopyScenePaletteWordsLoop
    move.w  #GsPat_InitAllOrbits, GoldenSilver_PatternSelectionScratch.w
    bsr.w  GoldenSilver_ClearRowBuffer9600
GoldenSilver_ReturnFromLifecyclePhase:
    rts

GoldenSilver_ScenePaletteWords:
    .2byte  0x00E8,0x0ECC,0x0A88,0x0644

/* HInt owns $9600..$9A03 until phase $4E disables it. Projections then use
 * $9800..$9841; the finale resampler reuses that scratch only after defeat.
 * These buffers are serialized by root phases, not independent allocations. */
GoldenSilver_InitializeChildRecords:
    addq.w  #0x2, GoldenSilver_LifecyclePhase(a5)
    bsr.w  GoldenSilverPhaseBurst_PlaceTwoAnchorRecords
    bsr.w  GoldenSilverPhaseBurst_BuildFourDamageSatellites
    movea.w  #GoldenSilver_EntryPickups, a0
    movea.l  #GoldenSilver_EntryPickupSelectors, a1
    move.w  #0xd8, d0
    moveq  #3, d7
GoldenSilver_InitializeChildRecordLoop:
    move.w  (a1)+, recType(a0)
    move.w  d0, recScreenX(a0)
    move.w  #0x120, recScreenY(a0)
    move.l  #-0x2, recMotionY(a0) /* -2/65536, not -2 pixels per tick. */
    move.w  #RecControl_RenderEnabled|RecControl_ApplyMotionY, recRenderState(a0)
    clr.w  GoldenSilver_ChildPlacementPhase(a0)
    addi.w  #0x30, d0
    lea.l  ObjectRecordSize(a0), a0
    dbra  d7, GoldenSilver_InitializeChildRecordLoop
    move.w  #0x14, GoldenSilver_EntryHealthRecovery.w
    bra.w  GoldenSilver_FillRowBuffer9600
GoldenSilver_ShutdownChildRecords:
    bsr.w  GoldenSilver_FillRowBuffer9600
    subq.w  #0x1, GoldenSilver_PhaseCountdown(a5)
    bpl.opt  GoldenSilver_WaitForChildShutdown
    addq.w  #0x2, GoldenSilver_LifecyclePhase(a5)
    move.w  #0x40, GoldenSilver_PhaseCountdown(a5)
    movea.w  #GoldenSilver_EntryPickups, a0
    moveq  #3, d7
GoldenSilver_FadeChildRecordsLoop:
    tst.w  recType(a0)
    beq.opt  GoldenSilver_SkipEmptyChildRecord
    move.w  #RecControl_Retire, recRenderState(a0)
GoldenSilver_SkipEmptyChildRecord:
    lea.l  ObjectRecordSize(a0), a0
    dbra  d7, GoldenSilver_FadeChildRecordsLoop
GoldenSilver_WaitForChildShutdown:
    rts
/* Native selector stream consumed by InitializeChildRecords, not instructions. */
GoldenSilver_EntryPickupSelectors:
    .2byte ObjectSelector_ForcePickup,ObjectSelector_LightningPickup
    .2byte ObjectSelector_FlamePickup,ObjectSelector_RecordHealthPickup
GoldenSilver_DisplayBanner:
    subq.w  #0x1, GoldenSilver_PhaseCountdown(a5)
    bpl.w  GoldenSilver_FillRowBuffer9600
    addq.w  #0x2, GoldenSilver_LifecyclePhase(a5)
    move.w  #BannerMode_WarningBegin, BannerMode.w
    move.l  #BannerMessageList_GoldenSilver, BannerMessageListCursor.w
    bra.w  GoldenSilver_FillRowBuffer9600
GoldenSilver_WaitForBannerDismissal:
    tst.w  BannerMode.w
    bne.w  GoldenSilver_FillRowBuffer9600
    addq.w  #0x2, GoldenSilver_LifecyclePhase(a5)
    move.w  #0x60, GoldenSilver_PhaseCountdown(a5)
    bra.w  GoldenSilver_FillRowBuffer9600
GoldenSilver_PlayTransitionCue:
    subq.w  #0x1, GoldenSilver_PhaseCountdown(a5)
    bpl.w  GoldenSilver_FillRowBuffer9600
    addq.w  #0x2, GoldenSilver_LifecyclePhase(a5)
    move.w  #0x40, GoldenSilver_PhaseCountdown(a5)
    move.w  #0xa, ScreenShakeXCountdown.w
    move.b  #0xd1, d0
    jsr  SoundCommandQueue_Enqueue.l
    move.w  #0x4, GoldenSilver_IntroVScroll(a5)
    bra.w  GoldenSilver_FillRowBuffer9600
GoldenSilver_WaitForTransitionCue:
    subq.w  #0x1, GoldenSilver_PhaseCountdown(a5)
    bpl.w  GoldenSilver_FillRowBuffer9600
    addq.w  #0x2, GoldenSilver_LifecyclePhase(a5)
    move.b  #0xb5, d0
    jsr  SoundCommandQueue_Enqueue.l
    bra.w  GoldenSilver_FillRowBuffer9600
GoldenSilver_ApplyMapScrollOffset:
    addq.w  #0x1, GoldenSilver_IntroVScroll(a5)
    cmpi.w  #0x90, GoldenSilver_IntroVScroll(a5)
    bmi.w  GoldenSilver_FillRowBuffer9600
    addq.w  #0x2, GoldenSilver_LifecyclePhase(a5)
    bsr.w  GoldenSilver_SetHighBitOnThreeRows
    subi.w  #0x200, MapCamera_PlaneB_X.w
    move.w  #0x8, MapCamera_PlaneB_VelocityX.w
    bset  #VDP_TilePriorityHighByteBit, recTileAttributes(a5)
    bra.w  GoldenSilver_FillRowBuffer9600
GoldenSilver_SpawnVerticalHazards:
    bsr.w  GoldenSilver_SpawnTransientEffectEveryFourthFrame
    cmpi.w  #0x800, MapCamera_PlaneB_X.w
    bmi.w  GoldenSilver_FillRowBuffer9600
    addq.w  #0x2, GoldenSilver_LifecyclePhase(a5)
    clr.w  MapCamera_PlaneB_VelocityX.w
    move.w  #0x8, MapCamera_PlaneA_VelocityX.w
    bra.w  GoldenSilver_FillRowBuffer9600
GoldenSilver_StopMapScroll:
    bsr.w  GoldenSilver_SpawnTransientEffectEveryFourthFrame
    cmpi.w  #0x1c80, MapCamera_PlaneA_X.w
    bmi.w  GoldenSilver_FillRowBuffer9600
    addq.w  #0x2, GoldenSilver_LifecyclePhase(a5)
    move.w  #0x40, GoldenSilver_PhaseCountdown(a5)
    bset  #GoldenSilverBoundary_RowJitterBit, GoldenSilver_BoundaryAndScrollFlags(a5)
    clr.w  MapCamera_PlaneA_VelocityX.w
    clr.w  HIntModeTableOffset.w /* HIntMode_Disabled */
    clr.w  HIntSetupPhase.w
    rts
GoldenSilver_AnimateTileBands:
    bsr.w  GoldenSilver_SpawnTransientEffectEveryFourthFrame
    subq.w  #0x1, GoldenSilver_PhaseCountdown(a5)
    bpl.opt  GoldenSilver_QueueTileBandFromStep
    addq.w  #0x2, GoldenSilver_LifecyclePhase(a5)
    move.w  #0x40, GoldenSilver_PhaseCountdown(a5)
    rts
GoldenSilver_QueueTileBandFromStep:
    move.w  GoldenSilver_PhaseCountdown(a5), d0
    asl.w  #0x2, d0
    andi.w  #0xc, d0
    movea.l  GoldenSilver_TileScriptTable(pc, d0.w), a0
    bra.w  GoldenSilver_QueueThreeTileBands

/*
 * Indexed by bits 2-3 of the step word.
 */
GoldenSilver_TileScriptTable:
    .4byte  GoldenSilver_TileBandBlank,GoldenSilver_TileBandVariantA,GoldenSilver_TileBandBlank,GoldenSilver_TileBandVariantB

GoldenSilver_SpawnArenaCore:
    bsr.w  GoldenSilver_SpawnTransientEffectEveryFourthFrame
    subq.w  #0x1, GoldenSilver_PhaseCountdown(a5)
    bpl.w  GoldenSilver_ReturnFromLifecyclePhase
    movea.w  #FixedRecordC9E0, a0
    move.w  #ObjectSelector_InactiveRecord, recType(a0)
    clr.w  recRenderState(a0)
    clr.b  recCollisionMembership(a0)
    move.w  #0x270e, recVitality(a0)
    move.w  #BannerMode_BossBarBegin, BannerMode.w
    move.w  a0, BannerBossRecord.w
    bset  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    move.l  #0x34000, GoldenSilver_PendingJumpMotionX(a5)
    move.l  #-0x20000, GoldenSilver_PendingJumpMotionY(a5)
    bra.w  GoldenSilver_EnterImpactPattern
GoldenSilver_DescendArenaCore:
    addi.l  #0x5000, recMotionY(a5)
    bmi.w  GoldenSilver_ReturnFromLifecyclePhase
    cmpi.w  #0x140, recScreenY(a5)
    bmi.w  GoldenSilver_ReturnFromLifecyclePhase
    move.w  #0x12, ScreenShakeXCountdown.w
    clr.l  recMotionX(a5)
    clr.l  recMotionY(a5)
    bra.w  GoldenSilver_ContinueCoreDescent
GoldenSilver_ShowPhaseBanner:
    subq.w  #0x1, GoldenSilver_PhaseCountdown(a5)
    bpl.opt  GoldenSilver_SpawnPhaseBannerEffects
    addq.w  #0x2, GoldenSilver_LifecyclePhase(a5)
    move.w  #BannerMode_StageClearBegin, BannerMode.w
    move.w  #0xa0, GoldenSilver_PhaseCountdown(a5)
    move.b  #0x70, recRenderPriorityBucket(a5)
    bra.opt  GoldenSilver_ApplyFinalSequenceShake
GoldenSilver_LaunchFinalSequence:
    subq.w  #0x1, GoldenSilver_PhaseCountdown(a5)
    bpl.opt  GoldenSilver_AnimateFinalSequenceCue
    addq.w  #0x2, GoldenSilver_LifecyclePhase(a5)
    move.w  #0x70, GoldenSilver_PhaseCountdown(a5)
    move.w  #GoldenSilver_FirstSatellite, GoldenSilver_FinaleSatelliteCursor(a5)
    move.w  #0x4, GoldenSilver_FinaleSatellitesRemaining(a5)
    move.w  #0xfffe, recMotionX(a5)
    move.w  #0xfffb, recMotionY(a5)
    move.w  #RecControl_RenderMovingTimedPacked, recRenderState(a5)
    btst  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    beq.opt  GoldenSilver_LoadFinalSequenceMapping
    neg.l  recMotionX(a5)
GoldenSilver_LoadFinalSequenceMapping:
    move.l  #FinalStageArena_ActiveLaunchAnimation, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    rts
GoldenSilver_AnimateFinalSequenceCue:
    bsr.w  GoldenSilverPhaseBurst_CueEvery16Frames
    bra.opt  GoldenSilver_UpdateFinalSequencePriority
GoldenSilver_SpawnPhaseBannerEffects:
    bsr.w  GoldenSilverPhaseBurst_SpawnBoundaryFragmentOnOddFrames
GoldenSilver_UpdateFinalSequencePriority:
    move.b  #0x70, recRenderPriorityBucket(a5)
    btst  #SceneFrame_ParityBit, SceneFrameCounter_LowByte.w
    bne.opt  GoldenSilver_ApplyFinalSequenceShake
    move.b  #0xbc, recRenderPriorityBucket(a5)
GoldenSilver_ApplyFinalSequenceShake:
    move.w  #0x4, ScreenShakeXCountdown.w
    rts
GoldenSilver_LandFinalSequence:
    addi.l  #0x5000, recMotionY(a5)
    bmi.opt  GoldenSilver_ContinueFinalLanding
    cmpi.w  #0x140, recScreenY(a5)
    bmi.opt  GoldenSilver_ContinueFinalLanding
    addq.w  #0x2, GoldenSilver_LifecyclePhase(a5)
    move.w  #0xc, ScreenShakeXCountdown.w
    move.w  #0xfffd, recMotionY(a5)
    move.l  recMotionX(a5), d0
    asr.l  #0x1, d0
    move.l  d0, recMotionX(a5)
    move.l  #FinalStageArena_BounceOrDescentAnimation, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
GoldenSilver_ContinueFinalLanding:
    rts
GoldenSilver_ResetAfterLanding:
    addi.l  #0x4000, recMotionY(a5)
    bmi.opt  GoldenSilver_ContinueFinalSettle
    cmpi.w  #0x140, recScreenY(a5)
    bmi.opt  GoldenSilver_ContinueFinalSettle
    addq.w  #0x2, GoldenSilver_LifecyclePhase(a5)
    move.w  #0x80, GoldenSilver_PhaseCountdown(a5)
    move.w  #0x6, ScreenShakeXCountdown.w
    clr.l  recMotionX(a5)
    clr.l  recMotionY(a5)
    move.l  #FinalStageArena_LaunchSettleAnimation, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
GoldenSilver_ContinueFinalSettle:
    rts
GoldenSilver_SpawnPhaseBurst:
    subq.w  #0x1, GoldenSilver_PhaseCountdown(a5)
    bpl.opt  GoldenSilver_WaitForPhaseBurstCadence
    subq.w  #0x1, GoldenSilver_FinaleSatellitesRemaining(a5)
    bpl.opt  GoldenSilver_SpawnNextPhaseBurst
    addq.w  #0x2, GoldenSilver_LifecyclePhase(a5)
    move.w  #0x10, GoldenSilver_PhaseCountdown(a5)
    move.l  #FinalStageArena_PatternHoldAnimation, recMappingFrame(a5)
    bra.w  GoldenSilver_SetRenderFields
GoldenSilver_SpawnNextPhaseBurst:
    movea.w  GoldenSilver_FinaleSatelliteCursor(a5), a0
    move.w  #GoldenSilver_PhaseBurstSelector, recType(a0)
    clr.w  GoldenSilverPhaseBurst_BurstPhase(a0)
    move.w  #0x60, GoldenSilver_PhaseCountdown(a5)
    addi.w  #0x60, GoldenSilver_FinaleSatelliteCursor(a5)
GoldenSilver_WaitForPhaseBurstCadence:
    rts
GoldenSilver_PlayPhaseTransition:
    subq.w  #0x1, GoldenSilver_PhaseCountdown(a5)
    bpl.w  GoldenSilver_ReturnWithoutPatternTransition
    move.b  #0x9b, d0
    jsr  SoundCommandQueue_Enqueue.l
    addq.w  #0x2, GoldenSilver_LifecyclePhase(a5)
    move.w  #0xc0, GoldenSilver_PhaseCountdown(a5)
    move.l  #FinalStageArena_PhaseTransitionAnimation, recMappingFrame(a5)
    bsr.w  GoldenSilver_SetRenderFields
    bset  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    cmpi.w  #0x120, recScreenX(a5)
    bpl.opt  GoldenSilver_CompletePhaseTransitionSetup
    bclr  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
GoldenSilver_CompletePhaseTransitionSetup:
    rts
GoldenSilver_SpawnFinalHazards:
    bsr.w  GoldenSilver_SpawnTransientEffectEveryFourthFrame
    subq.w  #0x1, GoldenSilver_PhaseCountdown(a5)
    bpl.w  GoldenSilver_ReturnFromLifecyclePhase
    move.b  #0xa5, d0
    jsr  SoundCommandQueue_Enqueue.l
    move.w  #0x10, ScreenShakeXCountdown.w
    addq.w  #0x2, GoldenSilver_LifecyclePhase(a5)
    move.l  #-0x78000, recMotionY(a5)
    move.l  #FinalStageArena_RingLaunchAnimation, recMappingFrame(a5)
    bsr.w  GoldenSilver_SetRenderFields
    cmpi.w  #0x120, recScreenX(a5)
    bpl.opt  GoldenSilver_SetHazardMotionLeft
    move.w  #0x2, recMotionX(a5)
    bclr  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    rts
GoldenSilver_SetHazardMotionLeft:
    move.w  #0xfffe, recMotionX(a5)
    bset  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    rts
/* Render is cleared transiently, then SetRenderFields reinstates $EC00.
 * The fade is not a persistent hide request. */
GoldenSilver_DismissPhaseActors:
    bsr.w  GoldenSilverPhaseBurst_SpawnScriptedFallingDebris
    cmpi.w  #0x20, recScreenY(a5)
    bpl.w  GoldenSilver_ReturnFromLifecyclePhase
    addq.w  #0x2, GoldenSilver_LifecyclePhase(a5)
    clr.w  recRenderState(a5)
    move.w  #0xa0, GoldenSilver_PhaseCountdown(a5)
    move.w  #PaletteEffect_AllLines, PaletteEffectLineMask.w
    clr.w  PaletteEffectLine0Value.w
    clr.w  PaletteEffectLine1Value.w
    clr.w  PaletteEffectLine2Value.w
    clr.w  PaletteEffectLine3Value.w
    move.l  #FinalStageArena_PhaseTransitionAnimation, recMappingFrame(a5)
    bra.w  GoldenSilver_SetRenderFields
GoldenSilver_FadeOutArena:
    btst  #SceneFrame_ParityBit, SceneFrameCounter_LowByte.w
    bne.opt  GoldenSilver_ContinueArenaFade
    addq.w  #0x1, PaletteEffectLine0Value.w
    addq.w  #0x1, PaletteEffectLine1Value.w
    addq.w  #0x1, PaletteEffectLine2Value.w
    addq.w  #0x1, PaletteEffectLine3Value.w
    cmpi.w  #PaletteFade_MaxWhite, PaletteEffectLine0Value.w
    bmi.opt  GoldenSilver_ContinueArenaFade
    addq.w  #0x2, GoldenSilver_LifecyclePhase(a5)
    move.b  #0x80, GoldenSilver_EventFlags(a5)
    bsr.opt  GoldenSilver_RunSetupCommandList
    subq.w  #0x1, PaletteEffectLine0Value.w
    subq.w  #0x1, PaletteEffectLine1Value.w
    subq.w  #0x1, PaletteEffectLine2Value.w
    subq.w  #0x1, PaletteEffectLine3Value.w
GoldenSilver_ContinueArenaFade:
    jmp  PaletteFade_SetTargetAndStep.l
/* Upload the build-time pre-baked 240-tile (7,680-byte) scale series for
 * widths 32..1 directly to VRAM $6000..$7DFF in 15 x 512-byte DMA chunks.
 * Releasing the Z80 bus and restoring SR between chunks avoids blocking
 * VBlank or Z80 DPCM audio while preserving the synchronous VRAM contract
 * and leaving the VDP DMA queue untouched. The linker script asserts that
 * GoldenSilver_PrebakedScaleSeries stays within a single 128 KiB DMA bank,
 * so R23 and R21 remain constant while R22 increments by 1 per 512 B chunk. */
GoldenSilver_RunSetupCommandList:
    .if GH_OPTIMIZE
    lea.l  VDP_Control.l, a0
    move.l  #GoldenSilver_PrebakedScaleSeries, d1
    lsr.l  #0x1, d1
    move.w  #VDP_RegCommand_DmaSourceLow, d2
    move.b  d1, d2
    lsr.l  #0x8, d1
    move.w  #VDP_RegCommand_DmaSourceMid, d3
    move.b  d1, d3
    lsr.l  #0x8, d1
    andi.b  #0x7F, d1
    move.w  #VDP_RegCommand_DmaSourceHigh, d4
    move.b  d1, d4
    move.l  #VDP_Command_DmaWriteVRAM(GsScale_VramBase), d5
    moveq  #GsScale_DmaChunkCount-1, d6
GoldenSilver_UploadScaleChunk:
    move.w  sr, -(a7)
    move.w  #0x2700, sr
    move.w  #Z80_BusRequest_Take, Z80_BusRequest.l
GoldenSilver_WaitZ80Bus:
    btst  #Z80_BusRequest_GrantedBit, Z80_BusRequest.l
    bne.s  GoldenSilver_WaitZ80Bus
    move.w  VdpRegisterCache_Mode2Command.w, d0
    bset  #VDP_Mode2_DmaEnabledBit, d0
    move.w  d0, (a0)
    move.w  #VDP_AutoIncrement_2, (a0)
    move.l  #VDP_DmaLengthCommands_LowHigh(GsScale_DmaChunkWords), (a0)
    move.w  d2, (a0)
    move.w  d3, (a0)
    move.w  d4, (a0)
    move.l  d5, VdpControlCommandScratch.w
    move.w  VdpControlCommandScratch.w, (a0)
    move.w  VdpControlCommandScratch_LowWord.w, (a0)
    move.w  VdpRegisterCache_Mode2Command.w, d0
    bclr  #VDP_Mode2_DmaEnabledBit, d0
    move.w  d0, (a0)
    move.w  #Z80_BusRequest_Release, Z80_BusRequest.l
GoldenSilver_WaitZ80Release:
    btst  #Z80_BusRequest_GrantedBit, Z80_BusRequest.l
    beq.s  GoldenSilver_WaitZ80Release
    move.w  (a7)+, sr
    addq.w  #0x1, d3
    addi.l  #GsScale_VramChunkStep, d5
    dbra  d6, GoldenSilver_UploadScaleChunk
    .else
    movea.l  #GoldenSilver_SetupCommandList, a0
    movem.l  a5, -(a7)
    jsr  ImmediateCommandInterpreter_Run.l
    movem.l  (a7)+, a5
    movea.w  #GoldenSilver_ScaleDescriptor, a0
    movea.w  #GoldenSilver_ScaleSource, a1
    movea.w  #0x6000, a4
    move.w  #0x1, TileResampler_WidthStep.w
    movem.l  a5, -(a7)
    jsr  TileResampler_BuildScaleSeries.l
    movem.l  (a7)+, a5
    .endif
    rts
    .if GH_OPTIMIZE == 0

GoldenSilver_SetupCommandList:
/*
 * Decode 16 tiles / 512 packed bytes into the work-RAM staging buffer.
 */
    .2byte  0x0002
    .4byte  FinalStageArena_ScaleSourceTileBitstream
    .2byte  0x9C00 /* RAM $FFFF9C00 */
    .2byte  0xFFFF /* end of list */
    .endif

/* Fade-out tests line 0 >=8; this fade-in advances when line 3 reaches zero,
 * not when all four lines are independently checked. */
GoldenSilver_RepositionArena:
    btst  #SceneFrame_ParityBit, SceneFrameCounter_LowByte.w
    bne.opt  GoldenSilver_ContinueArenaReposition
    subq.w  #0x1, PaletteEffectLine0Value.w
    subq.w  #0x1, PaletteEffectLine1Value.w
    subq.w  #0x1, PaletteEffectLine2Value.w
    subq.w  #0x1, PaletteEffectLine3Value.w
    bne.opt  GoldenSilver_ContinueArenaReposition
    addq.w  #0x2, GoldenSilver_LifecyclePhase(a5)
    move.w  #RecControl_RenderMoving, recRenderState(a5)
    clr.l  recMotionX(a5)
    clr.l  recMotionY(a5)
    move.w  #0x108, recScreenX(a5)
    move.w  #0xac, recScreenY(a5)
    move.b  #0xbc, recRenderPriorityBucket(a5)
    move.w  #0x1e, GoldenSilver_ScalePoseIndex(a5)
    bsr.opt  GoldenSilver_PoseFromPhaseTimer
GoldenSilver_ContinueArenaReposition:
    jmp  PaletteFade_SetTargetAndStep.l
GoldenSilver_AdvanceToStageClear:
    btst  #SceneFrame_ParityBit, SceneFrameCounter_LowByte.w
    bne.w  GoldenSilver_ReturnFromLifecyclePhase
    addq.w  #0x1, recScreenX(a5)
    cmpi.w  #0x138, recScreenX(a5)
    bmi.w  GoldenSilver_ReturnFromLifecyclePhase
    move.b  #0xc8, d0
    jsr  SoundCommandQueue_Enqueue.l
    addq.w  #0x2, GoldenSilver_LifecyclePhase(a5)
    move.w  #0x80, GoldenSilver_StageClearCountdown(a5)
    move.w  #0x20, GoldenSilver_UnusedFinaleSeed(a5)
    move.l  #0x10000, recMotionX(a5)
    move.l  #0x10000, recMotionY(a5)
    rts
GoldenSilver_RequestStageClear:
    subi.l  #0x1c00, recMotionX(a5)
    subi.l  #0x800, recMotionY(a5)
    subq.w  #0x1, GoldenSilver_StageClearCountdown(a5)
    bpl.opt  GoldenSilver_UpdateStageClearPose
    addq.w  #0x2, GoldenSilver_LifecyclePhase(a5)
    clr.w  recRenderState(a5)
    bset  #StageClear_RequestBit, StageClearRequestFlags.w
    rts
GoldenSilver_UpdateStageClearPose:
    btst  #SceneFrame_ParityBit, SceneFrameCounter_LowByte.w
    bne.opt  GoldenSilver_PoseFromPhaseTimer
    subq.w  #0x1, GoldenSilver_ScalePoseIndex(a5)
GoldenSilver_PoseFromPhaseTimer:
    move.w  #0x6300, d1
    move.w  GoldenSilver_ScalePoseIndex(a5), d0
    bpl.w  GoldenSilver_SetScaledSpritePose
    moveq  #0, d0
    bra.w  GoldenSilver_SetScaledSpritePose
GoldenSilver_Complete:
    rts
GoldenSilver_SelectEncounterPattern:
    subq.w  #0x1, GoldenSilver_PhaseCountdown(a5)
    bpl.w  GoldenSilver_ReturnFromLifecyclePhase
GoldenSilver_EvaluatePatternByVitality:
    bsr.w  GoldenSilver_GetDeltaToNearerPlayer
    cmpi.w  #0x24b8, GoldenSilver_WorldVitality.w
    bpl.w  GoldenSilver_SelectPatternTierAtLeast24B8
    cmpi.w  #0x1e14, GoldenSilver_WorldVitality.w
    bpl.w  GoldenSilver_SelectPatternTierBelow1E14
    cmpi.w  #0x1964, GoldenSilver_WorldVitality.w
    bpl.w  GoldenSilver_SelectPatternTierBelow1964
    cmpi.w  #0x1068, GoldenSilver_WorldVitality.w
    bpl.opt  GoldenSilver_SelectPatternTierBelow1068
    move.b  #0xf, d7
    or.b  d7, GoldenSilver_PatternSelectionScratch.w
    bsr.opt  GoldenSilver_SetRandomFlagBits
    cmpi.w  #RunningRank_Level3, RunningRank.w
    bmi.w  GoldenSilver_EnterVisibilityPulse
    cmpi.w  #0x18, d0
    bmi.w  GoldenSilver_EnterContactPattern
    btst  #0x0, SceneFrameCounter.w
    beq.w  GoldenSilver_EnterTargetPattern
    cmpi.w  #RunningRank_Level4, RunningRank.w
    bmi.opt  GoldenSilver_EvaluateFrameCadencePattern
    move.w  SceneFrameCounter.w, d7
    andi.w  #0x7f, d7
    bne.opt  GoldenSilver_EvaluateFrameCadencePattern
    cmpi.w  #0xa0, d0
    bpl.w  GoldenSilver_EnterPlayerFacing
GoldenSilver_EvaluateFrameCadencePattern:
    btst  #SceneFrame_64FrameToggleBit, SceneFrameCounter_LowByte.w
    beq.w  GoldenSilver_EnterTrackingPattern
    cmpi.w  #0x50, d0
    bmi.w  GoldenSilver_EnterPursuitPattern
    bra.w  GoldenSilver_EnterTrackingPattern
GoldenSilver_SetRandomFlagBits:
    move.b  GoldenSilver_PatternSelectionScratch.w, d7
    andi.w  #GsPat_AnyAttackMask, d7
    bne.opt  GoldenSilver_RandomFlagsAlreadySet
    move.b  GoldenSilver_PatternSelectionScratch.w, d7
    andi.b  #GsPat_AllOrbitsMask, d7
    move.b  RandomState.w, d6
    andi.w  #0x3, d6
    or.b  GoldenSilver_FlagBitsByRandom(pc, d6.w), d7
    move.b  d7, GoldenSilver_PatternSelectionScratch.w
GoldenSilver_RandomFlagsAlreadySet:
    rts

/*
 * Indexed by the low two bits of the random byte RandomState.
 */
GoldenSilver_FlagBitsByRandom:
    .byte  0x80,0x40,0x20,0x10

GoldenSilver_SelectPatternTierBelow1068:
    move.b  #GsPat_FreeTrack, GoldenSilver_PatternSelectionScratch.w
    cmpi.w  #0x38, d0
    bmi.w  GoldenSilver_EnterContactPattern
    cmpi.w  #0x80, d0
    bmi.opt  GoldenSilver_SelectLowVitalityCloseRangePattern
    btst  #SceneFrame_16FrameToggleBit, SceneFrameCounter_LowByte.w
    bne.w  GoldenSilver_EnterMappingPattern
    btst  #0x1, RandomState_Byte1.w
    bne.w  GoldenSilver_EnterMappingWait
    cmpi.w  #RunningRank_Level2, RunningRank.w
    bpl.w  GoldenSilver_EnterPlayerFacing
    bra.w  GoldenSilver_EnterMappingWait
GoldenSilver_SelectLowVitalityCloseRangePattern:
    cmpi.w  #RunningRank_Level3, RunningRank.w
    bmi.w  GoldenSilver_EnterTrackingPattern
    cmpi.w  #0x50, d0
    bmi.w  GoldenSilver_EnterPursuitPattern
    bra.w  GoldenSilver_EnterTrackingPattern
GoldenSilver_SelectPatternTierBelow1964:
    move.b  #GsPat_FreeTrack, GoldenSilver_PatternSelectionScratch.w
    cmpi.w  #0x20, d0
    bmi.w  GoldenSilver_EnterContactPattern
    cmpi.w  #0x80, d0
    bmi.opt  GoldenSilver_SelectMidVitalityCloseRangePattern
    btst  #SceneFrame_32FrameToggleBit, SceneFrameCounter_LowByte.w
    bne.w  GoldenSilver_EnterMappingPattern
    move.w  RandomState.w, d7
    andi.w  #0x3, d7
    beq.w  GoldenSilver_EnterPlayerFacing
    move.w  SceneFrameCounter.w, d7
    andi.w  #0x1f, d7
    beq.w  GoldenSilver_EnterMappingWait
    bra.w  GoldenSilver_EnterTrackingPattern
GoldenSilver_SelectMidVitalityCloseRangePattern:
    tst.w  RunningRank.w
    beq.opt  GoldenSilver_EnterTargetPatternFromMidRange
    cmpi.w  #0x50, d0
    bmi.w  GoldenSilver_EnterPursuitPattern
GoldenSilver_EnterTargetPatternFromMidRange:
    bra.w  GoldenSilver_EnterTargetPattern
GoldenSilver_SelectPatternTierBelow1E14:
    move.b  #GsPat_AllOrbitsMask, GoldenSilver_PatternSelectionScratch.w
    cmpi.w  #0x30, d0
    bmi.w  GoldenSilver_EnterContactPattern
    cmpi.w  #0x80, d0
    bmi.opt  GoldenSilver_SelectHighVitalityCloseRangePattern
    btst  #SceneFrame_64FrameToggleBit, SceneFrameCounter_LowByte.w
    bne.w  GoldenSilver_EnterMappingPattern
    move.w  SceneFrameCounter.w, d7
    andi.w  #0x1f, d7
    bne.w  GoldenSilver_EnterTrackingPattern
    cmpi.w  #RunningRank_Level3, RunningRank.w
    bpl.w  GoldenSilver_EnterHazardDropPattern
    bra.w  GoldenSilver_EnterTrackingPattern
GoldenSilver_SelectHighVitalityCloseRangePattern:
    cmpi.w  #RunningRank_Level1, RunningRank.w
    bmi.opt  GoldenSilver_EnterTargetPatternFromNearRange
    move.w  SceneFrameCounter.w, d7
    andi.w  #0xff, d7
    beq.w  GoldenSilver_EnterMappingWait
GoldenSilver_EnterTargetPatternFromNearRange:
    bra.w  GoldenSilver_EnterTargetPattern
GoldenSilver_SelectPatternTierAtLeast24B8:
    move.b  #GsPat_AllOrbitsMask, GoldenSilver_PatternSelectionScratch.w
    cmpi.w  #0x80, d0
    bpl.w  GoldenSilver_EnterTrackingPattern
    cmpi.w  #0x18, d0
    bmi.w  GoldenSilver_EnterContactPattern
    bra.w  GoldenSilver_EnterTargetPattern
GoldenSilver_TrackTargetAndSpawn:
    bsr.w  GoldenSilver_SpawnTransientEffectEveryFourthFrame
    bsr.w  GoldenSilver_FaceTargetHorizontally
    bra.w  GoldenSilver_EvaluatePatternByVitality
GoldenSilver_TrackPlayerAndSpawn:
    bsr.w  GoldenSilver_SpawnTransientEffectEveryFourthFrame
    bsr.w  GoldenSilver_FaceTargetHorizontally
    btst  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    bne.opt  GoldenSilver_SetTrackingMotionLeft
    move.l  #0xe000, recMotionX(a5)
    bra.w  GoldenSilver_EvaluatePatternByVitality
GoldenSilver_SetTrackingMotionLeft:
    move.l  #-0xe000, recMotionX(a5)
    bra.w  GoldenSilver_EvaluatePatternByVitality
GoldenSilver_WaitForPlayerCapture:
    bclr  #CollisionStatus_MutualTargetBit, recCollisionStatus(a5)
    beq.opt  GoldenSilver_ContinueDamageRecovery
    move.w  recCollisionLink40(a5), d0
    cmpi.w  #Player1Record, d0
    beq.opt  GoldenSilver_BeginAnchorRelease
    cmpi.w  #Player2Record, d0
    beq.opt  GoldenSilver_BeginAnchorRelease
GoldenSilver_ContinueDamageRecovery:
    subq.w  #0x1, GoldenSilver_PhaseCountdown(a5)
    bpl.w  GoldenSilver_ReturnFromLifecyclePhase
    cmpi.w  #0x1068, GoldenSilver_WorldVitality.w
    bmi.w  GoldenSilver_EnterPursuitPattern
    bsr.w  GoldenSilver_GetDeltaToNearerPlayer
    tst.w  d5
    bpl.w  GoldenSilver_EnterRingPattern
    cmpi.w  #0xffd0, d5
    bmi.w  GoldenSilver_EnterRingWait
    move.w  RandomState.w, d0
    andi.w  #0x3, d0
    beq.w  GoldenSilver_EnterPlayerFacing
    bra.w  GoldenSilver_EnterPursuitPattern
GoldenSilver_BeginAnchorRelease:
    addq.w  #0x2, GoldenSilver_LifecyclePhase(a5)
    move.w  #RecControl_RenderMovingTimedPacked, recRenderState(a5)
    move.l  #FinalStageArena_AnchorReleaseAnimation, recMappingFrame(a5)
    move.w  #0xc, GoldenSilver_PhaseCountdown(a5)
    clr.w  recWordMappingTimer(a5)
    clr.b  recCollisionMembership(a5)
    clr.l  recMotionX(a5)
    clr.l  recMotionY(a5)
    movea.w  d0, a0
    bset  #CollisionPolicy_HeldBit, recCollisionPolicy(a0)
    move.w  recScreenX(a5), recScreenX(a0)
    move.w  recScreenY(a5), recScreenY(a0)
    subi.w  #0x16, recScreenY(a0)
    cmpi.w  #0x120, recScreenX(a5)
    bpl.opt  GoldenSilver_PositionLinkedAnchorOnLeft
    bclr  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    addi.w  #0x20, recScreenX(a0)
    rts
GoldenSilver_PositionLinkedAnchorOnLeft:
    bset  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    subi.w  #0x20, recScreenX(a0)
    rts
GoldenSilver_HoldAndLaunchPlayer:
    movea.w  recCollisionLink40(a5), a0
    bset  #CollisionPolicy_HeldBit, recCollisionPolicy(a0)
    clr.l  recMotionX(a0)
    clr.l  recMotionY(a0)
    move.w  recTileAttributes(a5), d0
    andi.w  #VDP_TileHFlip, d0
    andi.w  #VDP_TileHFlipClearMask, recTileAttributes(a0)
    or.w  d0, recTileAttributes(a0)
    subq.w  #0x1, GoldenSilver_PhaseCountdown(a5)
    bpl.opt  GoldenSilver_WaitForAnchorRelease
    move.w  #0x10, ScreenShakeXCountdown.w
    move.w  #GoldenSilver_Phase_SelectEncounterPattern, GoldenSilver_LifecyclePhase(a5)
    move.w  #0x20, GoldenSilver_PhaseCountdown(a5)
    bset  #CollisionPolicy_ReceivedAttackTagBit, recCollisionPolicy(a0)
    bclr  #CollisionPolicy_HeldBit, recCollisionPolicy(a0)
    move.l  #-0x38000, recMotionY(a0)
    clr.w  recCollisionLink40(a5)
    btst  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    bne.opt  GoldenSilver_LaunchLinkedAnchorLeft
    move.l  #0x64000, recMotionX(a0)
    rts
GoldenSilver_LaunchLinkedAnchorLeft:
    move.l  #-0x64000, recMotionX(a0)
GoldenSilver_WaitForAnchorRelease:
    rts
GoldenSilver_WaitForPlayerRelease:
    bclr  #CollisionPolicy_HeldBit, recCollisionPolicy(a5)
    bne.w  GoldenSilver_ReturnFromLifecyclePhase
    bclr  #CollisionPolicy_ReceivedAttackTagBit, recCollisionPolicy(a5)
    addq.w  #0x2, GoldenSilver_LifecyclePhase(a5)
    rts
GoldenSilver_LaunchAfterPlayerRelease:
    addq.w  #0x2, GoldenSilver_LifecyclePhase(a5)
    move.l  #0x20000, recMotionY(a5)
    andi.w  #VDP_TileHFlipClearMask, recTileAttributes(a5)
    move.w  GoldenSilver_CapturedFacing(a5), d0
    eori.w  #VDP_TileHFlip, d0
    or.w  d0, recTileAttributes(a5)
    btst  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    bne.opt  GoldenSilver_SetLaunchMotionRight
    move.l  #-0x88000, recMotionX(a5)
    bra.opt  GoldenSilver_DescendAfterLaunch
GoldenSilver_SetLaunchMotionRight:
    move.l  #0x88000, recMotionX(a5)
GoldenSilver_DescendAfterLaunch:
    addi.l  #0x5000, recMotionY(a5)
    bmi.w  GoldenSilver_ReturnFromLifecyclePhase
    cmpi.w  #0x140, recScreenY(a5)
    bmi.w  GoldenSilver_ReturnFromLifecyclePhase
    addq.w  #0x2, GoldenSilver_LifecyclePhase(a5)
    move.l  recMotionX(a5), d0
    asr.l  #0x1, d0
    move.l  d0, recMotionX(a5)
    move.l  #-0x14000, recMotionY(a5)
    move.w  #0x6, ScreenShakeXCountdown.w
    move.b  #0xac, d0
    jmp  SoundCommandQueue_Enqueue.l
GoldenSilver_LandAndSettle:
    addi.l  #0x5000, recMotionY(a5)
    bmi.w  GoldenSilver_ReturnFromLifecyclePhase
    cmpi.w  #0x140, recScreenY(a5)
    bmi.w  GoldenSilver_ReturnFromLifecyclePhase
    addq.w  #0x2, GoldenSilver_LifecyclePhase(a5)
    move.w  #0x140, recScreenY(a5)
    clr.l  recMotionY(a5)
    move.l  recMotionX(a5), d0
    asr.l  #0x1, d0
    move.l  d0, recMotionX(a5)
    move.w  #0x2, ScreenShakeXCountdown.w
    move.b  #0xac, d0
    jmp  SoundCommandQueue_Enqueue.l
GoldenSilver_WaitForPatternDecision:
    subq.w  #0x1, GoldenSilver_PhaseCountdown(a5)
    bpl.opt  GoldenSilver_TrackHorizontalMotion
    move.b  #(1<<CollisionList0Bit|1<<CollisionList2Bit|1<<CollisionList6Bit), recCollisionMembership(a5)
GoldenSilver_TrackHorizontalMotion:
    tst.w  recMotionX(a5)
    bpl.opt  GoldenSilver_DecelerateMotionTowardCenter
    addi.l  #0x1000, recMotionX(a5)
    cmpi.l  #-0x10000, recMotionX(a5)
    bpl.opt  GoldenSilver_FinishHorizontalDeceleration
    rts
GoldenSilver_DecelerateMotionTowardCenter:
    subi.l  #0x1000, recMotionX(a5)
    cmpi.l  #0x10000, recMotionX(a5)
    bpl.opt  GoldenSilver_ReturnAfterHorizontalMotion
GoldenSilver_FinishHorizontalDeceleration:
    clr.l  recMotionX(a5)
    cmpi.w  #GoldenSilver_Phase_WaitForPatternDecision, GoldenSilver_LifecyclePhase(a5)
    bne.opt  GoldenSilver_LoadPostPursuitTimer
    move.w  #GoldenSilver_Phase_SelectEncounterPattern, GoldenSilver_LifecyclePhase(a5)
    move.w  #0x10, GoldenSilver_PhaseCountdown(a5)
    move.l  #FinalStageArena_PostPursuitAnimation, recMappingFrame(a5)
    bra.w  GoldenSilver_ClearVelocity
GoldenSilver_LoadPostPursuitTimer:
    move.w  #GoldenSilver_Phase_LoadDifficultyTimer, GoldenSilver_LifecyclePhase(a5)
    move.w  DifficultySetting.w, d0
    move.w  GoldenSilver_TimerByDifficultySetting(pc, d0.w), GoldenSilver_PhaseCountdown(a5)
GoldenSilver_ReturnAfterHorizontalMotion:
    rts

/*
 * Indexed by DifficultySetting, the difficulty setting.
 */
GoldenSilver_TimerByDifficultySetting:
    .2byte  0x0020,0x0018,0x000C,0x0000

GoldenSilver_LoadDifficultyTimer:
    subq.w  #0x1, GoldenSilver_PhaseCountdown(a5)
    bpl.w  GoldenSilver_ReturnFromLifecyclePhase
    move.w  #GoldenSilver_Phase_SelectEncounterPattern, GoldenSilver_LifecyclePhase(a5)
    move.w  #0x18, GoldenSilver_PhaseCountdown(a5)
    move.l  #FinalStageArena_PatternHoldAnimation, recMappingFrame(a5)
    bra.w  GoldenSilver_ClearVelocity
GoldenSilver_LaunchImpactArc:
    subq.w  #0x1, GoldenSilver_PhaseCountdown(a5)
    bpl.w  GoldenSilver_ReturnFromLifecyclePhase
    addq.w  #0x2, GoldenSilver_LifecyclePhase(a5)
    move.l  GoldenSilver_PendingJumpMotionX(a5), recMotionX(a5)
    move.l  GoldenSilver_PendingJumpMotionY(a5), recMotionY(a5)
    move.l  #FinalStageArena_ActiveLaunchAnimation, recMappingFrame(a5)
    bra.w  GoldenSilver_SetRenderFields
GoldenSilver_SpawnMappingB:
    bsr.w  GoldenSilverPhaseBurst_SpawnMappedTimedFlashRecordB
GoldenSilver_BounceAndSpawn:
    addi.l  #0x5000, recMotionY(a5)
    bmi.w  GoldenSilver_ReturnFromLifecyclePhase
    move.w  #GoldenSilver_Phase_SetupLandingArena, GoldenSilver_LifecyclePhase(a5)
    move.b  #(1<<CollisionList0Bit|1<<CollisionList2Bit|1<<CollisionList6Bit), recCollisionMembership(a5)
    move.l  recMotionX(a5), d0
    asr.l  #0x1, d0
    move.l  d0, recMotionX(a5)
    move.l  #FinalStageArena_BounceOrDescentAnimation, recMappingFrame(a5)
    bra.w  GoldenSilver_SetRenderFields
GoldenSilver_SetupLandingArena:
    addi.l  #0x5000, recMotionY(a5)
    cmpi.w  #0x140, recScreenY(a5)
    bmi.w  GoldenSilver_ReturnFromLifecyclePhase
    move.w  #GoldenSilver_Phase_SelectEncounterPattern, GoldenSilver_LifecyclePhase(a5)
    move.w  #0x8, ScreenShakeXCountdown.w
    move.w  #0x140, recScreenY(a5)
    clr.l  recMotionY(a5)
    clr.l  recMotionX(a5)
    move.w  #0x20, GoldenSilver_PhaseCountdown(a5)
    move.b  #1<<GoldenSilverEvent_HitFlashBit|1<<GoldenSilverEvent_PlayerHitResponseBit|1<<GoldenSilverEvent_DefeatCheckBit, GoldenSilver_EventFlags(a5)
    move.l  #FinalStageArena_ImpactPatternAnimation, recMappingFrame(a5)
    bra.w  GoldenSilver_SetRenderFields
GoldenSilver_DeployFallingHazards:
    bsr.w  GoldenSilverPhaseBurst_SpawnFallingDebris
    move.w  #0x3, ScreenShakeXCountdown.w
    subq.w  #0x1, GoldenSilver_PhaseCountdown(a5)
    bpl.w  GoldenSilver_ReturnFromLifecyclePhase
    addq.w  #0x2, GoldenSilver_LifecyclePhase(a5)
    move.w  #0xc, GoldenSilver_PhaseCountdown(a5)
    move.w  #0x10, ScreenShakeXCountdown.w
    move.l  #FinalStageArena_ActiveLaunchAnimation, recMappingFrame(a5)
    bsr.w  GoldenSilver_SetRenderFields
    bsr.w  LinkedCombatController_FaceTargetHorizontally
    move.b  #Sfx_GoldenSilverHazardCharge, d0
    jsr  SoundCommandQueue_Enqueue.l
    move.w  #0xfffc, recMotionY(a5)
    move.w  DifficultySetting.w, d0
    asl.w  #0x1, d0
    btst  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    beq.opt  GoldenSilver_SetHazardMotionRight
    move.l  GoldenSilver_SpeedByDifficultySetting(pc, d0.w), d0
    neg.l  d0
    move.l  d0, recMotionX(a5)
    rts
GoldenSilver_SetHazardMotionRight:
    move.l  GoldenSilver_SpeedByDifficultySetting(pc, d0.w), recMotionX(a5)
    rts

/*
 * DifficultySetting 0/2/4/6 doubled gives byte offsets 0/4/8/12: one LONG each.
 */
GoldenSilver_SpeedByDifficultySetting:
    .4byte  0x00040000,0x00048000,0x00050000,0x00050000

GoldenSilver_AccelerateFallingHazards:
    bsr.w  GoldenSilverPhaseBurst_SpawnFallingDebris
    addi.l  #0x5000, recMotionY(a5)
    subq.w  #0x1, GoldenSilver_PhaseCountdown(a5)
    bpl.w  GoldenSilver_ReturnFromLifecyclePhase
    addq.w  #0x2, GoldenSilver_LifecyclePhase(a5)
    move.b  #(1<<CollisionList2Bit|1<<CollisionList3Bit), recCollisionMembership(a5)
    move.l  #RecBounds(-40, -4, -16, 16), recSecondaryBoundsLocalTop(a5)
    move.w  #0xa, recDamage(a5)
    move.l  #FinalStageArena_AlternateHazardAnimation, recMappingFrame(a5)
    bra.w  GoldenSilver_SetRenderFields
GoldenSilver_LandAndReverse:
    addi.l  #0x5000, recMotionY(a5)
    cmpi.w  #0x140, recScreenY(a5)
    bmi.w  GoldenSilver_ReturnFromLifecyclePhase
    addq.w  #0x2, GoldenSilver_LifecyclePhase(a5)
    move.w  #0xa, ScreenShakeXCountdown.w
    move.l  #-0x28000, recMotionY(a5)
    move.l  recMotionX(a5), d0
    asr.l  #0x2, d0
    move.l  d0, recMotionX(a5)
    move.l  #FinalStageArena_BounceOrDescentAnimation, recMappingFrame(a5)
    bra.w  GoldenSilver_SetRenderFields
GoldenSilver_SettleSecondLanding:
    addi.l  #0x5000, recMotionY(a5)
    bmi.w  GoldenSilver_ReturnFromLifecyclePhase
    cmpi.w  #0x140, recScreenY(a5)
    bmi.w  GoldenSilver_ReturnFromLifecyclePhase
    move.w  #GoldenSilver_Phase_TrackHorizontalMotion, GoldenSilver_LifecyclePhase(a5)
    move.w  #0x140, recScreenY(a5)
    move.w  #0x8, ScreenShakeXCountdown.w
    move.b  #(1<<CollisionList2Bit|1<<CollisionList6Bit), recCollisionMembership(a5)
    clr.l  recMotionY(a5)
    move.l  #FinalStageArena_ImpactPatternAnimation, recMappingFrame(a5)
    bra.w  GoldenSilver_SetRenderFields
GoldenSilver_SpawnRing:
    subq.w  #0x1, GoldenSilver_PhaseCountdown(a5)
    bpl.w  GoldenSilver_ReturnFromLifecyclePhase
    bsr.w  GoldenSilver_FaceTargetHorizontally
    bsr.w  GoldenSilverPhaseBurst_SpawnRingByDifficultySetting
    move.w  #GoldenSilver_Phase_SelectEncounterPattern, GoldenSilver_LifecyclePhase(a5)
    move.w  #0x8, ScreenShakeXCountdown.w
    move.w  #0x28, GoldenSilver_PhaseCountdown(a5)
    move.b  #1<<GoldenSilverEvent_HitFlashBit|1<<GoldenSilverEvent_PlayerHitResponseBit|1<<GoldenSilverEvent_DefeatCheckBit, GoldenSilver_EventFlags(a5)
    rts
GoldenSilver_AdvanceRingSequence:
    subq.w  #0x1, GoldenSilver_PhaseCountdown(a5)
    bpl.w  GoldenSilver_ReturnFromLifecyclePhase
    move.b  #Dpcm_GoldenSilverRingLaunch, d0
    jsr  SoundCommandQueue_Enqueue.l
    addq.w  #0x2, GoldenSilver_LifecyclePhase(a5)
    move.w  #0x8, ScreenShakeXCountdown.w
    move.l  #-0x80000, recMotionY(a5)
    move.b  #(1<<CollisionList3Bit), recCollisionMembership(a5)
    move.l  #RecBounds(-40, 8, -16, 16), recSecondaryBoundsLocalTop(a5)
    move.w  #0xe, recDamage(a5)
    move.b  #1<<GoldenSilverEvent_HitFlashBit|1<<GoldenSilverEvent_DefeatCheckBit, GoldenSilver_EventFlags(a5)
    move.l  #FinalStageArena_RingLaunchAnimation, recMappingFrame(a5)
    bsr.w  GoldenSilver_SetRenderFields
    bsr.w  GoldenSilver_FaceTargetHorizontally
    btst  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    bne.opt  GoldenSilver_SetRingLaunchMotionLeft
    move.l  #0x14000, recMotionX(a5)
    rts
GoldenSilver_SetRingLaunchMotionLeft:
    move.l  #-0x14000, recMotionX(a5)
    rts
GoldenSilver_SpawnMappingA:
    bsr.w  GoldenSilverPhaseBurst_SpawnMappedTimedFlashRecordA
    subq.w  #0x1, GoldenSilver_PhaseCountdown(a5)
    bmi.w  GoldenSilver_EnterTargetPattern
    bsr.w  GoldenSilver_GetDeltaToNearerPlayer
    cmpi.w  #0x40, d0
    bpl.opt  GoldenSilver_ReturnWhileMappingAActive
    move.w  SceneFrameCounter.w, d0
    andi.w  #0x3, d0
    beq.w  GoldenSilver_EnterRingWait
    bra.w  GoldenSilver_EnterPursuitPattern
GoldenSilver_ReturnWhileMappingAActive:
    rts
GoldenSilver_PositionPlayerFacing:
    subq.w  #0x1, GoldenSilver_PhaseCountdown(a5)
    bpl.w  GoldenSilver_ReturnWithoutPatternTransition
    jsr  PickTargetPlayerByVitality.l
    move.w  recScreenX(a0), d0
    cmpi.w  #0x120, d0
    bpl.opt  GoldenSilver_PositionTowardPlayerLeft
    bset  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    addi.w  #0x40, d0
    bra.opt  GoldenSilver_CommitPlayerFacingPosition
GoldenSilver_PositionTowardPlayerLeft:
    bclr  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    subi.w  #0x40, d0
GoldenSilver_CommitPlayerFacingPosition:
    move.w  d0, recScreenX(a5)
    move.w  #0x140, recScreenY(a5)
    bra.w  GoldenSilver_BeginPlayerFacingPattern
GoldenSilver_BeginPlayerFacingPattern:
    addq.w  #0x2, GoldenSilver_LifecyclePhase(a5)
    move.w  #0x8, GoldenSilver_PhaseCountdown(a5)
    move.b  #0xd4, d0
    jsr  SoundCommandQueue_Enqueue.l
    bra.w  GoldenSilverPhaseBurst_SpawnTimedFlashRecordPairAtOffsets
GoldenSilver_WaitForPlayerTarget:
    subq.w  #0x1, GoldenSilver_PhaseCountdown(a5)
    bpl.w  GoldenSilver_ReturnWithoutPatternTransition
    bra.w  GoldenSilver_EnterPursuitPattern
GoldenSilver_PulseVisibility:
    subq.w  #0x1, GoldenSilver_PhaseCountdown(a5)
    bpl.opt  GoldenSilver_UpdateVisibilityPulsePhase
    move.b  #0xdc, d0
    jsr  SoundCommandQueue_Enqueue.l
    addq.w  #0x2, GoldenSilver_LifecyclePhase(a5)
    move.w  #0x20, GoldenSilver_PhaseCountdown(a5)
    move.b  #0xc0, recRenderPriorityBucket(a5)
    bra.opt  GoldenSilver_SetVisibilityOn
GoldenSilver_UpdateVisibilityPulsePhase:
    btst  #GsPulse_VisibleParityBit, GoldenSilver_PhaseCountdownLowByte(a5)
    beq.opt  GoldenSilver_SetVisibilityOff
GoldenSilver_SetVisibilityOn:
    bset  #RecControl_RenderEnabledBit, recRenderState(a5)
    rts
GoldenSilver_SetVisibilityOff:
    bclr  #RecControl_RenderEnabledBit, recRenderState(a5)
    rts
GoldenSilver_ResetArenaPosition:
    bclr  #RecControl_RenderEnabledBit, recRenderState(a5)
    subq.w  #0x1, GoldenSilver_PhaseCountdown(a5)
    bpl.opt  GoldenSilver_WaitForArenaRecenter
    addq.w  #0x2, GoldenSilver_LifecyclePhase(a5)
    move.w  #0x40, GoldenSilver_PhaseCountdown(a5)
    move.w  #0x120, recScreenX(a5)
    move.w  #0xde, recScreenY(a5)
GoldenSilver_WaitForArenaRecenter:
    rts
GoldenSilver_RandomizeEventFlags:
    bsr.w  GoldenSilver_SetRandomFlagBits
    rts
GoldenSilver_EnterTrackingPattern:
    cmpi.w  #GoldenSilver_Phase_TrackPlayerAndSpawn, GoldenSilver_LifecyclePhase(a5)
    beq.w  GoldenSilver_ReturnWithoutPatternTransition
    move.w  #GoldenSilver_Phase_TrackPlayerAndSpawn, GoldenSilver_LifecyclePhase(a5)
    move.b  #(1<<CollisionList0Bit|1<<CollisionList2Bit|1<<CollisionList6Bit), recCollisionMembership(a5)
    move.b  #1<<GoldenSilverEvent_HitFlashBit|1<<GoldenSilverEvent_PlayerHitResponseBit|1<<GoldenSilverEvent_DefeatCheckBit, GoldenSilver_EventFlags(a5)
    move.l  #FinalStageArena_TrackingPatternAnimation, recMappingFrame(a5)
    bra.w  GoldenSilver_SetRenderFields
GoldenSilver_EnterTargetPattern:
    cmpi.w  #GoldenSilver_Phase_TrackTargetAndSpawn, GoldenSilver_LifecyclePhase(a5)
    beq.w  GoldenSilver_ReturnWithoutPatternTransition
    move.w  #GoldenSilver_Phase_TrackTargetAndSpawn, GoldenSilver_LifecyclePhase(a5)
    move.b  #(1<<CollisionList0Bit|1<<CollisionList2Bit|1<<CollisionList6Bit), recCollisionMembership(a5)
    move.b  #1<<GoldenSilverEvent_HitFlashBit|1<<GoldenSilverEvent_PlayerHitResponseBit|1<<GoldenSilverEvent_DefeatCheckBit, GoldenSilver_EventFlags(a5)
    movea.w  #FixedRecordC9E0, a4
    cmpi.w  #0x24b8, recVitality(a4)
    bmi.opt  GoldenSilver_SelectTargetMappingMidVitality
    move.l  #FinalStageArena_TargetPatternHighVitalityAnimation, recMappingFrame(a5)
    bra.w  GoldenSilver_ClearVelocity
GoldenSilver_SelectTargetMappingMidVitality:
    cmpi.w  #0x1a90, recVitality(a4)
    bmi.opt  GoldenSilver_SelectTargetMappingLowVitality
    move.l  #FinalStageArena_TargetPatternMidVitalityAnimation, recMappingFrame(a5)
    bra.w  GoldenSilver_ClearVelocity
GoldenSilver_SelectTargetMappingLowVitality:
    cmpi.w  #0xfa0, recVitality(a4)
    bmi.opt  GoldenSilver_SelectTargetMappingFinalTier
    move.l  #FinalStageArena_TargetPatternLowVitalityAnimation, recMappingFrame(a5)
    bra.w  GoldenSilver_ClearVelocity
GoldenSilver_SelectTargetMappingFinalTier:
    move.l  #FinalStageArena_TargetPatternFinalTierAnimation, recMappingFrame(a5)
    bra.w  GoldenSilver_ClearVelocity
GoldenSilver_EnterContactPattern:
    move.w  #GoldenSilver_Phase_WaitForPlayerCapture, GoldenSilver_LifecyclePhase(a5)
    move.b  #(1<<CollisionList0Bit|1<<CollisionList2Bit|1<<CollisionList6Bit|1<<CollisionList7Bit), recCollisionMembership(a5)
    move.l  #RecBounds(-32, 16, -16, 16), recSecondaryBoundsLocalTop(a5)
    move.w  #0x6, GoldenSilver_PhaseCountdown(a5)
    rts
GoldenSilver_EnterPursuitPattern:
    move.b  #0xdb, d0
    jsr  SoundCommandQueue_Enqueue.l
    move.w  #GoldenSilver_Phase_WaitForPatternDecision, GoldenSilver_LifecyclePhase(a5)
    move.w  #0x8, GoldenSilver_PhaseCountdown(a5)
    move.b  #1<<GoldenSilverEvent_HitFlashBit|1<<GoldenSilverEvent_PlayerHitResponseBit|1<<GoldenSilverEvent_DefeatCheckBit, GoldenSilver_EventFlags(a5)
    move.b  #(1<<CollisionList2Bit|1<<CollisionList3Bit), recCollisionMembership(a5)
    move.w  #0x9, recDamage(a5)
    move.l  #FinalStageArena_PursuitPatternAnimation, recMappingFrame(a5)
    bsr.w  GoldenSilver_ClearVelocity
    cmpi.w  #RunningRank_Level3, RunningRank.w
    bmi.opt  GoldenSilver_SetPursuitMotion
    bsr.w  GoldenSilver_FaceTargetHorizontally
GoldenSilver_SetPursuitMotion:
    move.w  #0x2, recMotionX(a5)
    move.l  #RecBounds(-32, -14, -1, 48), recSecondaryBoundsLocalTop(a5)
    btst  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    beq.opt  GoldenSilver_FinishPursuitMotionSetup
    neg.w  recMotionX(a5)
GoldenSilver_FinishPursuitMotionSetup:
    rts
GoldenSilver_EnterImpactPattern:
    move.w  #GoldenSilver_Phase_LaunchImpactArc, GoldenSilver_LifecyclePhase(a5)
    move.w  #0x10, GoldenSilver_PhaseCountdown(a5)
    move.b  #(1<<CollisionList0Bit|1<<CollisionList2Bit), recCollisionMembership(a5)
    move.b  #1<<GoldenSilverEvent_HitFlashBit|1<<GoldenSilverEvent_DefeatCheckBit, GoldenSilver_EventFlags(a5)
    move.l  #FinalStageArena_ImpactPatternAnimation, recMappingFrame(a5)
    bra.w  GoldenSilver_ClearVelocity
GoldenSilver_EnterHazardDropPattern:
    bsr.w  GoldenSilver_FaceTargetHorizontally
    move.w  #GoldenSilver_Phase_DeployFallingHazards, GoldenSilver_LifecyclePhase(a5)
    move.w  #0x20, GoldenSilver_PhaseCountdown(a5)
    move.b  #(1<<CollisionList2Bit), recCollisionMembership(a5)
    move.b  #1<<GoldenSilverEvent_HitFlashBit|1<<GoldenSilverEvent_DefeatCheckBit, GoldenSilver_EventFlags(a5)
    move.l  #FinalStageArena_ImpactPatternAnimation, recMappingFrame(a5)
    bra.w  GoldenSilver_ClearVelocity

/*
 * Phase entry: forces $FFFF8080 to $F01, moves to phase $54, and picks one
 * of two mapping pointers by whether recScreenY(a5) has passed $140.
 */
GoldenSilver_EnterCoreDescentContinuation:
    move.w  #GsPat_AllOrbitsDefeat, GoldenSilver_PatternSelectionScratch.w
    move.w  #GoldenSilver_Phase_DescendArenaCore, GoldenSilver_LifecyclePhase(a5)
    clr.b  recCollisionMembership(a5)
    clr.w  GoldenSilver_WorldVitality.w
    move.b  #GsEvent_None, GoldenSilver_EventFlags(a5)
    cmpi.w  #0x140, recScreenY(a5)
    bpl.opt  GoldenSilver_ContinueCoreDescent
    move.l  #-0x20000, recMotionY(a5)
    move.l  #FinalStageArena_BounceOrDescentAnimation, recMappingFrame(a5)
    bra.opt  GoldenSilver_SetRenderFields
GoldenSilver_ContinueCoreDescent:
    addq.w  #0x2, GoldenSilver_LifecyclePhase(a5)
    move.w  #0x60, GoldenSilver_PhaseCountdown(a5)
    move.w  #0x140, recScreenY(a5)
    move.w  #RecControl_RenderMovingPacked, recRenderState(a5)
    move.l  #FinalStageArena_CoreDescentFrame, recMappingFrame(a5)
    clr.l  recMotionX(a5)
    clr.l  recMotionY(a5)
    move.b  #0xa5, d0
    jmp  SoundCommandQueue_Enqueue.l
GoldenSilver_EnterRingPattern:
    move.w  #GoldenSilver_Phase_SpawnRing, GoldenSilver_LifecyclePhase(a5)
    move.w  #0x38, GoldenSilver_PhaseCountdown(a5)
    move.b  #(1<<CollisionList2Bit), recCollisionMembership(a5)
    move.b  #1<<GoldenSilverEvent_HitFlashBit|1<<GoldenSilverEvent_DefeatCheckBit, GoldenSilver_EventFlags(a5)
    move.l  #FinalStageArena_RingPatternAnimation, recMappingFrame(a5)
    bra.opt  GoldenSilver_ClearVelocity
GoldenSilver_EnterMappingPattern:
    move.w  #GoldenSilver_Phase_SpawnRing2, GoldenSilver_LifecyclePhase(a5)
    move.w  #0x10, GoldenSilver_PhaseCountdown(a5)
    move.b  #(1<<CollisionList2Bit), recCollisionMembership(a5)
    move.b  #1<<GoldenSilverEvent_HitFlashBit|1<<GoldenSilverEvent_DefeatCheckBit, GoldenSilver_EventFlags(a5)
    move.l  #FinalStageArena_RingSpawnAnimation, recMappingFrame(a5)
    bra.w  GoldenSilver_ClearVelocity
GoldenSilver_ClearVelocity:
    clr.l  recMotionX(a5)
    clr.l  recMotionY(a5)
GoldenSilver_SetRenderFields:
    move.w  #RecControl_RenderMovingTimedPacked, recRenderState(a5)
    clr.w  recWordMappingTimer(a5)
    move.b  #0x70, recRenderPriorityBucket(a5)
GoldenSilver_ReturnWithoutPatternTransition:
    rts
GoldenSilver_EnterRingWait:
    move.w  #GoldenSilver_Phase_AdvanceRingSequence, GoldenSilver_LifecyclePhase(a5)
    move.w  #0x8, GoldenSilver_PhaseCountdown(a5)
    move.b  #(1<<CollisionList2Bit), recCollisionMembership(a5)
    move.b  #1<<GoldenSilverEvent_HitFlashBit|1<<GoldenSilverEvent_DefeatCheckBit, GoldenSilver_EventFlags(a5)
    move.l  #FinalStageArena_ImpactPatternAnimation, recMappingFrame(a5)
    bra.opt  GoldenSilver_ClearVelocity
GoldenSilver_EnterMappingWait:
    move.w  #GoldenSilver_Phase_SpawnMappingA, GoldenSilver_LifecyclePhase(a5)
    move.w  #0x28, GoldenSilver_PhaseCountdown(a5)
    move.b  #(1<<CollisionList2Bit), recCollisionMembership(a5)
    move.b  #1<<GoldenSilverEvent_HitFlashBit|1<<GoldenSilverEvent_DefeatCheckBit, GoldenSilver_EventFlags(a5)
    move.l  #FinalStageArena_AlternateHazardAnimation, recMappingFrame(a5)
    bsr.opt  GoldenSilver_ClearVelocity
    bsr.w  GoldenSilver_FaceTargetHorizontally
    moveq  #0, d0
    move.w  DifficultySetting.w, d1
    asr.w  #0x1, d1
    move.b  GoldenSilver_SpeedBytesByDifficultySetting(pc, d1.w), d0
    move.w  d0, recMotionX(a5)
    btst  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    beq.opt  GoldenSilver_MirrorMappingWaitVelocity
    neg.l  recMotionX(a5)
GoldenSilver_MirrorMappingWaitVelocity:
    rts

/*
 * Indexed by DifficultySetting halved, so one byte per difficulty step.
 */
GoldenSilver_SpeedBytesByDifficultySetting:
    .byte  0x05,0x06,0x07,0x07

GoldenSilver_EnterPlayerFacing:
    move.b  #0xd4, d0
    jsr  SoundCommandQueue_Enqueue.l
    bsr.w  GoldenSilverPhaseBurst_SpawnTimedFlashRecordPair
    move.w  #GoldenSilver_Phase_PositionPlayerFacing, GoldenSilver_LifecyclePhase(a5)
    clr.w  recRenderState(a5)
    clr.b  recCollisionMembership(a5)
    move.b  #1<<GoldenSilverEvent_DefeatCheckBit, GoldenSilver_EventFlags(a5)
    clr.l  recMotionX(a5)
    clr.l  recMotionY(a5)
    moveq  #0, d0
    move.w  RunningRank.w, d1
    asr.w  #0x1, d1
    move.b  GoldenSilver_TimerByDifficulty(pc, d1.w), d0
    move.w  d0, GoldenSilver_PhaseCountdown(a5)
    rts

/*
 * Indexed by RunningRank halved.
 */
GoldenSilver_TimerByDifficulty:
    .byte  0x40,0x38,0x34,0x2C,0x28,0x20,0x1C,0x18

GoldenSilver_EnterVisibilityPulse:
    move.w  #GoldenSilver_Phase_PulseVisibility, GoldenSilver_LifecyclePhase(a5)
    clr.b  recCollisionMembership(a5)
    move.b  #1<<GoldenSilverEvent_DefeatCheckBit, GoldenSilver_EventFlags(a5)
    move.w  #0x40, GoldenSilver_PhaseCountdown(a5)
    move.l  #FinalStageArena_VisibleIdleAnimation, recMappingFrame(a5)
    bra.w  GoldenSilver_ClearVelocity
GoldenSilver_FaceTargetHorizontally:
    jmp  LinkedCombatController_FaceTargetHorizontally.l
GoldenSilver_GetDeltaToNearerPlayer:
    jmp  DeltaToNearerPlayer.l
GoldenSilver_CyclePaletteEntry:
    move.w  SceneFrameCounter.w, d0
    asr.w  #0x1, d0
    andi.w  #0xe, d0
    move.w  d0, GoldenSilver_PaletteCycleLiveEntry.w
    move.w  d0, GoldenSilver_PaletteCycleTargetEntry.w
    rts
GoldenSilver_FillRowBuffer9600:
    movea.w  #GoldenSilver_HIntVScrollBuffer, a0
    move.w  GoldenSilver_IntroVScroll(a5), d2
    asr.w  #0x3, d2
    moveq  #17, d7
    sub.w  d2, d7
    bpl.opt  GoldenSilver_FillRowBuffer_WriteLeadingRows
    clr.w  d7
GoldenSilver_FillRowBuffer_WriteLeadingRows:
    move.w  GoldenSilver_IntroVScroll(a5), d0
GoldenSilver_FillRowBuffer_WriteLeadingRowsLoop:
    move.w  d0, (a0)+
    dbra  d7, GoldenSilver_FillRowBuffer_WriteLeadingRowsLoop
    move.w  d0, d1
    andi.w  #0xfff8, d1
    addi.w  #0x58, d1
GoldenSilver_FillRowBuffer_WriteDescendingRowsLoop:
    move.w  d1, (a0)+
    subq.w  #0x8, d1
    cmpa.w  #GoldenSilver_HIntVScrollBuffer+0x26, a0
    bmi.opt  GoldenSilver_FillRowBuffer_WriteDescendingRowsLoop
    clr.w  (a0)
    rts
GoldenSilver_ClearRowBuffer9600:
    movea.w  #GoldenSilver_HIntVScrollBuffer, a0
    moveq  #0, d0
    move.w  #0x100, d7
GoldenSilver_ClearRowBuffer9600_Loop:
    move.l  d0, (a0)+
    dbra  d7, GoldenSilver_ClearRowBuffer9600_Loop
    rts
GoldenSilver_WriteRowOffsets:
    movea.w  #GoldenSilver_HScrollBandPlaneB, a0
    movea.w  #GoldenSilver_HScrollBandTail, a1
    addi.l  #0x8000, GoldenSilver_RowPhaseA.w
    move.w  GoldenSilver_RowPhaseA.w, d0
    addq.w  #0x1, GoldenSilver_RowPhaseB.w
    move.w  GoldenSilver_RowPhaseB.w, d1
    btst  #SceneFrame_ParityBit, SceneFrameCounter_LowByte.w
    bne.opt  GoldenSilver_WriteRowOffsets_SelectPhase
    exg  d0, d1
GoldenSilver_WriteRowOffsets_SelectPhase:
    moveq  #16, d7
GoldenSilver_WriteRowOffsets_Loop:
    subq.w  #0x4, d0
    addq.w  #0x4, d1
    move.w  d0, (a0)
    move.w  d1, (a1)
    lea.l  GoldenSilver_AlternatingRowStride(a0), a0
    lea.l  GoldenSilver_AlternatingRowStride(a1), a1
    dbra  d7, GoldenSilver_WriteRowOffsets_Loop
    rts
GoldenSilver_JitterRowOffsets:
    btst  #GoldenSilverBoundary_RowJitterBit, GoldenSilver_BoundaryAndScrollFlags(a5)
    beq.opt  GoldenSilver_JitterRowOffsets_Return
    movea.w  #GoldenSilver_HScrollBandTable, a0
    moveq  #0, d0
    moveq  #23, d7
GoldenSilver_JitterRowOffsets_ApplyPatternLoop:
    move.b  GoldenSilver_RowJitterBytes(pc, d0.w), d1
    ext.w  d1
    add.w  d1, (a0)
    addq.w  #0x1, d0
    andi.w  #0xf, d0
    lea.l  GoldenSilver_RowOffsetStride(a0), a0
    dbra  d7, GoldenSilver_JitterRowOffsets_ApplyPatternLoop
    moveq  #15, d7
GoldenSilver_JitterRowOffsets_ResetTailLoop:
    btst  #SceneFrame_ParityBit, SceneFrameCounter_LowByte.w
    bne.opt  GoldenSilver_JitterRowOffsets_AdvanceTail
    move.w  #0x140, (a0)
GoldenSilver_JitterRowOffsets_AdvanceTail:
    lea.l  GoldenSilver_RowOffsetStride(a0), a0
    dbra  d7, GoldenSilver_JitterRowOffsets_ResetTailLoop
    move.w  SceneFrameCounter.w, d0
    andi.w  #0x3, d0
    bne.opt  GoldenSilver_JitterRowOffsets_Return
    moveq  #31, d7
GoldenSilver_JitterRowOffsets_AdvanceScrollLoop:
    addq.w  #0x1, (a0)
    lea.l  GoldenSilver_RowOffsetStride(a0), a0
    dbra  d7, GoldenSilver_JitterRowOffsets_AdvanceScrollLoop
GoldenSilver_JitterRowOffsets_Return:
    rts

/*
 * Indexed by a cursor wrapped to $F, one signed byte added per row.
 */
GoldenSilver_RowJitterBytes:
    .byte  0x01,0x04,0x02,0x01,0x03,0x05,0x02,0x04
    .byte  0x03,0x02,0x01,0x04,0x01,0x02,0x03,0x02

/*
 * Sets the high bit on three tile bands in $FFFF3000 - the tile indices
 * come from GoldenSilver_TileBandRows just below, and each band is $10 words
 * wide.
 */
GoldenSilver_SetHighBitOnThreeRows:
    moveq  #0, d0
    moveq  #2, d7
GoldenSilver_SetHighBitOnThreeRows_Loop:
    moveq  #0, d1
    move.w  GoldenSilver_TileBandRows(pc, d0.w), d1
    addi.l  #SceneMap_BackgroundMetatileDefinitions, d1
    movea.l  d1, a0
    moveq  #15, d6
GoldenSilver_SetHighBitOnThreeRows_WordLoop:
    ori.w  #0x8000, (a0)+
    dbra  d6, GoldenSilver_SetHighBitOnThreeRows_WordLoop
    addq.w  #0x2, d0
    dbra  d7, GoldenSilver_SetHighBitOnThreeRows_Loop
    rts

/*
 * Indexed by the band index, three words.
 */
GoldenSilver_TileBandRows:
    .2byte  0x0720,0x03C0,0x03E0

/*
 * Three calls to the row loader with destinations $E018, $E218 and $E418,
 * walking GoldenSilver_TileBandRows.  Also entered from $05F80C with A0
 * already pointing at one of the row blocks at $06087A.
 */
GoldenSilver_QueueThreeTileBands:
    move.w  #0xe018, d1
    bsr.opt  GoldenSilver_QueueRepeatedMetatileBand
    move.w  #0xe218, d1
    bsr.opt  GoldenSilver_QueueRepeatedMetatileBand
    move.w  #0xe418, d1

/*
 * One WORD selects a 32-byte background metatile. Submit that same 4x4
 * block four times, advancing the destination by eight bytes between blocks.
 * Each helper call publishes four row records: sixteen DMA records per band,
 * forty-eight for the three bands. Source and cursor are restored around it.
 */
GoldenSilver_QueueRepeatedMetatileBand:
    moveq  #3, d7
    moveq  #0, d0
    move.w  (a0)+, d0
    asl.w  #0x5, d0
    addi.l  #SceneMap_BackgroundMetatileDefinitions, d0
GoldenSilver_QueueRepeatedMetatileBand_Loop:
    movem.l  d0/a0, -(a7)
    jsr  VdpDmaQueue_Append4x4Block.l
    movem.l  (a7)+, d0/a0
    addq.w  #0x8, d1
    dbra  d7, GoldenSilver_QueueRepeatedMetatileBand_Loop
    rts

GoldenSilver_TileBandVariantA:
    .2byte  0x005C,0x005D,0x005E
GoldenSilver_TileBandVariantB:
    .2byte  0x005E,0x005F,0x005C
GoldenSilver_TileBandBlank:
    .2byte  0x0000,0x0000,0x0000

GoldenSilver_SpawnTransientEffectEveryFourthFrame:
    move.w  SceneFrameCounter.w, d0
    andi.w  #0x3, d0
    bne.opt  GoldenSilver_ReturnAfterTransientEffect
    jsr  FindFreeRecord_D400.l
    bne.opt  GoldenSilver_ReturnAfterTransientEffect
    move.w  #0x20, LifetimeEffect_Lifetime(a0)
    move.w  #GoldenSilver_TransientEffectSelector, recType(a0)
    move.w  #RecControl_RenderEnabled|RecControl_ApplyMotionY|1<<RecRenderPosition_SuppressShakeBit, recRenderState(a0)
    move.w  #0x59C|VDP_TilePriority|VDP_TilePalette3, recTileAttributes(a0)
    move.w  #SingleSprite_Size8x8, recSingleSpriteSizeAndLink(a0)
    move.w  #SingleSprite_Center8x8, recSingleSpriteOffsets(a0)
    move.b  #0x4, recRenderPriorityBucket(a0)
    moveq  #0, d0
    move.w  RandomState.w, d0
    addi.l  #-0x10000, d0
    move.l  d0, recMotionY(a0)
    move.w  RandomState.w, d0
    andi.w  #0x7f, d0
    subi.w  #0x40, d0
    add.w  recScreenX(a5), d0
    move.w  d0, recScreenX(a0)
    move.w  recScreenY(a5), recScreenY(a0)
    addi.w  #0x10, recScreenY(a0)
    btst  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    bne.opt  GoldenSilver_ApplyMirroredTransientEffectOffset
    addq.w  #0x4, recScreenX(a0)
    rts
GoldenSilver_ApplyMirroredTransientEffectOffset:
    subq.w  #0x8, recScreenX(a0)
GoldenSilver_ReturnAfterTransientEffect:
    rts

/* Signed WORD damage accumulates in +24, not local health. Root phase >=$54
 * resets attack state and skips damage publication; the low-byte defeat latch
 * disables collision only after motion dispatch. Bounds inspect motion high WORDs.
 * @effect own record, C980 collision status, C9E0 vitality, attack flags and effects
 * @input A5.l CA40..CB60 satellite; motion phase $00..$14 in steps of 2; step offset 0/2/4/6
 * @trash A0 A1 A2 D0 D1 D2 D6 D7
 * @preserve A5
 * @note CCR path-dependent, not a result; SP balanced; no direct VDP/DMA write
 */
GoldenSilverDamageSatellite_Update:
    bsr.opt  GoldenSilverDamageSatellite_ReactToOwnerPhase
    btst  #GsDefeatLatch_ActiveBit, GoldenSilver_DefeatLatch.w
    bne.opt  GoldenSilverDamageSatellite_DisableCollision
    tst.w  GsSat_HitCooldown(a5)
    bpl.opt  GoldenSilverDamageSatellite_CountdownActive
    btst  #CollisionStatus_Damage2SubjectBit, recCollisionStatus(a5)
    beq.opt  GoldenSilverDamageSatellite_ClearBurstFlag
    btst  #CollisionPolicy_ReceivedAttackTagBit, recCollisionPolicy(a5)
    beq.opt  GoldenSilverDamageSatellite_ClearBurstFlag
    move.w  #0x20, GsSat_HitCooldown(a5)
GoldenSilverDamageSatellite_ClearBurstFlag:
    bclr  #CollisionPolicy_IgnoreDamageBit, recCollisionPolicy(a5)
    rts
GoldenSilverDamageSatellite_CountdownActive:
    subq.w  #0x1, GsSat_HitCooldown(a5)
    bset  #CollisionPolicy_IgnoreDamageBit, recCollisionPolicy(a5)
    rts
GoldenSilverDamageSatellite_DisableCollision:
    clr.b  recCollisionPolicy(a5)
    clr.b  recCollisionMembership(a5)
    rts
GoldenSilverDamageSatellite_ReactToOwnerPhase:
    movea.w  #FixedRecordC980, a1
    cmpi.w  #GoldenSilver_Phase_DescendArenaCore, GoldenSilver_LifecyclePhase(a1)
    bmi.opt  GoldenSilverDamageSatellite_ApplyOwnerDamage
    bsr.w  GoldenSilverPhaseBurst_ClearFlagByStep
    bra.opt  GoldenSilverDamageSatellite_UpdateWorldDamage
GoldenSilverDamageSatellite_ApplyOwnerDamage:
    bclr  #CollisionStatus_MutualSubjectBit, recCollisionStatus(a5)
    beq.opt  GoldenSilverDamageSatellite_PublishStepFlags
    cmpi.w  #Player1Record, recCollisionLink42(a5)
    beq.opt  GoldenSilverDamageSatellite_SubtractDamage
    cmpi.w  #Player2Record, recCollisionLink42(a5)
    bne.opt  GoldenSilverDamageSatellite_PublishStepFlags
GoldenSilverDamageSatellite_SubtractDamage:
    subi.w  #0x50, GsSat_DamageAccum(a5)
    bsr.w  GoldenSilverPhaseBurst_ClearFlagByStep
GoldenSilverDamageSatellite_PublishStepFlags:
    move.b  recCollisionStatus(a5), d0
    or.b  d0, GoldenSilver_SatelliteCollisionStatus(a1)
    move.w  GsSat_SavedTileAttr(a5), recTileAttributes(a5)
    btst  #CollisionStatus_Damage2SubjectBit, recCollisionStatus(a5)
    beq.opt  GoldenSilverDamageSatellite_CommitDamage
    movea.l  #GoldenSilverDamageSatellite_ContactTileAttributesByStep, a0
    move.w  GoldenSilverDamageSatellite_StepOffset(a5), d0
    move.w  (a0, d0.w), recTileAttributes(a5)
GoldenSilverDamageSatellite_CommitDamage:
    move.w  GsSat_DamageAccum(a5), d0
    clr.w  GsSat_DamageAccum(a5)
    add.w  d0, GoldenSilver_WorldVitality.w
GoldenSilverDamageSatellite_UpdateWorldDamage:
    tst.w  recMotionY(a5)
    bmi.opt  GoldenSilverDamageSatellite_UpperVerticalLimit
    cmpi.w  #0x150, recScreenY(a5)
    bpl.opt  GoldenSilverDamageSatellite_ReverseVerticalAtBoundary
    bra.opt  GoldenSilverDamageSatellite_CheckHorizontalBounds
GoldenSilverDamageSatellite_UpperVerticalLimit:
    cmpi.w  #0x90, recScreenY(a5)
    bmi.opt  GoldenSilverDamageSatellite_ReverseVerticalAtBoundary
GoldenSilverDamageSatellite_CheckHorizontalBounds:
    tst.w  recMotionX(a5)
    bmi.opt  GoldenSilverDamageSatellite_LeftHorizontalLimit
    cmpi.w  #0x1b0, recScreenX(a5)
    bpl.opt  GoldenSilverDamageSatellite_ReverseHorizontalAtBoundary
    bra.opt  GoldenSilverDamageSatellite_DispatchMotionPhase
GoldenSilverDamageSatellite_LeftHorizontalLimit:
    cmpi.w  #0x90, recScreenX(a5)
    bmi.opt  GoldenSilverDamageSatellite_ReverseHorizontalAtBoundary
GoldenSilverDamageSatellite_DispatchMotionPhase:
    move.w  GoldenSilverDamageSatellite_MotionPhase(a5), d0
    movea.w  GoldenSilverDamageSatellite_MotionPhaseOffsets(pc, d0.w), a0
    adda.l  #GoldenSilverDamageSatellite_TrackOwnerAndAccelerate, a0
    jmp  (a0)

GoldenSilverDamageSatellite_MotionPhaseOffsets:
    .2byte  GoldenSilverDamageSatellite_TrackOwnerAndAccelerate-GoldenSilverDamageSatellite_TrackOwnerAndAccelerate /* phase $00 */
    .2byte  GoldenSilverDamageSatellite_DescendToSpawn-GoldenSilverDamageSatellite_TrackOwnerAndAccelerate /* phase $02 */
    .2byte  GoldenSilverDamageSatellite_AdvanceRight-GoldenSilverDamageSatellite_TrackOwnerAndAccelerate /* phase $04 */
    .2byte  GoldenSilverDamageSatellite_AdvanceLeft-GoldenSilverDamageSatellite_TrackOwnerAndAccelerate /* phase $06 */
    .2byte  GoldenSilverDamageSatellite_TrackPlayerAfterSpawn-GoldenSilverDamageSatellite_TrackOwnerAndAccelerate /* phase $08 */
    .2byte  GoldenSilverDamageSatellite_FireFallingFragment-GoldenSilverDamageSatellite_TrackOwnerAndAccelerate /* phase $0A */
    .2byte  GoldenSilverDamageSatellite_FireHomingBurst-GoldenSilverDamageSatellite_TrackOwnerAndAccelerate /* phase $0C */
    .2byte  GoldenSilverDamageSatellite_WaitBetweenBursts-GoldenSilverDamageSatellite_TrackOwnerAndAccelerate /* phase $0E */
    .2byte  GoldenSilverDamageSatellite_ApproachCenter-GoldenSilverDamageSatellite_TrackOwnerAndAccelerate /* phase $10 */
    .2byte  GoldenSilverDamageSatellite_SweepTowardRight-GoldenSilverDamageSatellite_TrackOwnerAndAccelerate /* phase $12 */
    .2byte  GoldenSilverDamageSatellite_SweepTowardLeft-GoldenSilverDamageSatellite_TrackOwnerAndAccelerate /* phase $14 */
    .if .-GoldenSilverDamageSatellite_MotionPhaseOffsets != 0x14+2
        .error "damage satellite requires word phase offsets $00..$14"
    .endif
/*
 * Indexed by $06(a5).
 */
GoldenSilverDamageSatellite_ContactTileAttributesByStep:
    .2byte  0x843D,0x843E,0x843B,0x843C
/*
 * Indexed by $06(a5).
 */
GoldenSilverDamageSatellite_AttackBitByStep:
    .2byte  0x0007,0x0006,0x0005,0x0004

GoldenSilverDamageSatellite_ReverseHorizontalAtBoundary:
    neg.l  recMotionX(a5)
    bra.opt  GoldenSilverDamageSatellite_DispatchMotionPhase
GoldenSilverDamageSatellite_ReverseVerticalAtBoundary:
    neg.l  recMotionY(a5)
    bra.opt  GoldenSilverDamageSatellite_CheckHorizontalBounds
GoldenSilverDamageSatellite_TrackOwnerAndAccelerate:
    bsr.w  GoldenSilverPhaseBurst_SpawnRandomAtPhase
    move.w  recScreenX(a1), d0
    move.w  recScreenY(a1), d1
    subi.w  #0x40, d1
    cmpi.w  #0x6, GoldenSilverDamageSatellite_StepOffset(a5)
    beq.w  GoldenSilverDamageSatellite_TrackStep6
    cmpi.w  #0x4, GoldenSilverDamageSatellite_StepOffset(a5)
    beq.w  GoldenSilverDamageSatellite_TrackStep4
    cmpi.w  #0x2, GoldenSilverDamageSatellite_StepOffset(a5)
    beq.w  GoldenSilverDamageSatellite_TrackStep2
    btst  #GsPat_Step0AttackBit, GoldenSilver_PatternSelectionScratch.w
    beq.opt  GoldenSilverDamageSatellite_TrackStep0
    move.w  #GsSatPhase_TrackPlayer, GoldenSilverDamageSatellite_MotionPhase(a5)
    move.w  #0xa0, GoldenSilverDamageSatellite_PhaseCountdown(a5)
    move.w  #0x4, GoldenSilverDamageSatellite_PhaseCounter(a5)
    rts
GoldenSilverDamageSatellite_TrackStep0:
    btst  #GsPat_Step0OrbitBit, GoldenSilver_PatternSelectionScratch.w
    bne.w  GoldenSilverDamageSatellite_SelectOrbitPhase0
    cmp.w  recScreenX(a5), d0
    bpl.opt  GoldenSilverDamageSatellite_Step0AccelerateRight
    tst.w  recMotionX(a5)
    bpl.opt  GoldenSilverDamageSatellite_Step0AccelerateLeft
    cmpi.l  #-0x50000, recMotionX(a5)
    bmi.opt  GoldenSilverDamageSatellite_Step0AccelerateVertical
GoldenSilverDamageSatellite_Step0AccelerateLeft:
    subi.l  #0x2800, recMotionX(a5)
    bra.opt  GoldenSilverDamageSatellite_Step0AccelerateVertical
GoldenSilverDamageSatellite_Step0AccelerateRight:
    tst.w  recMotionX(a5)
    bmi.opt  GoldenSilverDamageSatellite_Step0ContinueRightward
    cmpi.l  #0x50000, recMotionX(a5)
    bpl.opt  GoldenSilverDamageSatellite_Step0AccelerateVertical
GoldenSilverDamageSatellite_Step0ContinueRightward:
    addi.l  #0x2800, recMotionX(a5)
GoldenSilverDamageSatellite_Step0AccelerateVertical:
    cmp.w  recScreenY(a5), d1
    bpl.opt  GoldenSilverDamageSatellite_Step0AccelerateDown
    tst.w  recMotionY(a5)
    bpl.opt  GoldenSilverDamageSatellite_Step0AccelerateUp
    cmpi.l  #-0x10000, recMotionY(a5)
    bmi.opt  GoldenSilverDamageSatellite_Step0Return
GoldenSilverDamageSatellite_Step0AccelerateUp:
    subi.l  #0x800, recMotionY(a5)
    rts
GoldenSilverDamageSatellite_Step0AccelerateDown:
    tst.w  recMotionY(a5)
    bmi.opt  GoldenSilverDamageSatellite_Step0ContinueDownward
    cmpi.l  #0x10000, recMotionY(a5)
    bpl.opt  GoldenSilverDamageSatellite_Step0Return
GoldenSilverDamageSatellite_Step0ContinueDownward:
    addi.l  #0x8000, recMotionY(a5)
GoldenSilverDamageSatellite_Step0Return:
    rts
GoldenSilverDamageSatellite_TrackStep2:
    btst  #GsPat_Step2AttackBit, GoldenSilver_PatternSelectionScratch.w
    beq.opt  GoldenSilverDamageSatellite_Step2SteerTowardOwner
    move.w  #GsSatPhase_ApproachCenter, GoldenSilverDamageSatellite_MotionPhase(a5)
    move.w  #0x80, GoldenSilverDamageSatellite_PhaseCountdown(a5)
    rts
GoldenSilverDamageSatellite_Step2SteerTowardOwner:
    btst  #GsPat_Step2OrbitBit, GoldenSilver_PatternSelectionScratch.w
    bne.w  GoldenSilverDamageSatellite_SelectOrbitPhase90
    cmp.w  recScreenX(a5), d0
    bpl.opt  GoldenSilverDamageSatellite_Step2AccelerateRight
    tst.w  recMotionX(a5)
    bpl.opt  GoldenSilverDamageSatellite_Step2AccelerateLeft
    cmpi.l  #-0x30000, recMotionX(a5)
    bmi.opt  GoldenSilverDamageSatellite_Step2AccelerateVertical
GoldenSilverDamageSatellite_Step2AccelerateLeft:
    subi.l  #0x1800, recMotionX(a5)
    bra.opt  GoldenSilverDamageSatellite_Step2AccelerateVertical
GoldenSilverDamageSatellite_Step2AccelerateRight:
    tst.w  recMotionX(a5)
    bmi.opt  GoldenSilverDamageSatellite_Step2ContinueRightward
    cmpi.l  #0x30000, recMotionX(a5)
    bpl.opt  GoldenSilverDamageSatellite_Step2AccelerateVertical
GoldenSilverDamageSatellite_Step2ContinueRightward:
    addi.l  #0x1800, recMotionX(a5)
GoldenSilverDamageSatellite_Step2AccelerateVertical:
    cmp.w  recScreenY(a5), d1
    bpl.opt  GoldenSilverDamageSatellite_Step2AccelerateDown
    tst.w  recMotionY(a5)
    bpl.opt  GoldenSilverDamageSatellite_Step2AccelerateUp
    cmpi.l  #-0x40000, recMotionY(a5)
    bmi.opt  GoldenSilverDamageSatellite_Step2Return
GoldenSilverDamageSatellite_Step2AccelerateUp:
    subi.l  #0x2000, recMotionY(a5)
    rts
GoldenSilverDamageSatellite_Step2AccelerateDown:
    tst.w  recMotionY(a5)
    bmi.opt  GoldenSilverDamageSatellite_Step2ContinueDownward
    cmpi.l  #0x40000, recMotionY(a5)
    bpl.opt  GoldenSilverDamageSatellite_Step2Return
GoldenSilverDamageSatellite_Step2ContinueDownward:
    addi.l  #0x2000, recMotionY(a5)
GoldenSilverDamageSatellite_Step2Return:
    rts
GoldenSilverDamageSatellite_TrackStep4:
    btst  #GsPat_Step4AttackBit, GoldenSilver_PatternSelectionScratch.w
    beq.opt  GoldenSilverDamageSatellite_Step4SteerTowardOwner
    move.w  #GsSatPhase_FireHoming, GoldenSilverDamageSatellite_MotionPhase(a5)
    move.w  #0x80, GoldenSilverDamageSatellite_PhaseCountdown(a5)
    move.w  #0x5, GoldenSilverDamageSatellite_PhaseCounter(a5)
    rts
GoldenSilverDamageSatellite_Step4SteerTowardOwner:
    btst  #GsPat_Step4OrbitBit, GoldenSilver_PatternSelectionScratch.w
    bne.w  GoldenSilverDamageSatellite_SelectOrbitPhase180
    cmp.w  recScreenX(a5), d0
    bpl.opt  GoldenSilverDamageSatellite_Step4AccelerateRight
    tst.w  recMotionX(a5)
    bpl.opt  GoldenSilverDamageSatellite_Step4AccelerateLeft
    cmpi.l  #-0x20000, recMotionX(a5)
    bmi.opt  GoldenSilverDamageSatellite_Step4AccelerateVertical
GoldenSilverDamageSatellite_Step4AccelerateLeft:
    subi.l  #0x1000, recMotionX(a5)
    bra.opt  GoldenSilverDamageSatellite_Step4AccelerateVertical
GoldenSilverDamageSatellite_Step4AccelerateRight:
    tst.w  recMotionX(a5)
    bmi.opt  GoldenSilverDamageSatellite_Step4ContinueRightward
    cmpi.l  #0x20000, recMotionX(a5)
    bpl.opt  GoldenSilverDamageSatellite_Step4AccelerateVertical
GoldenSilverDamageSatellite_Step4ContinueRightward:
    addi.l  #0x1000, recMotionX(a5)
GoldenSilverDamageSatellite_Step4AccelerateVertical:
    cmp.w  recScreenY(a5), d1
    bpl.opt  GoldenSilverDamageSatellite_Step4AccelerateDown
    tst.w  recMotionY(a5)
    bpl.opt  GoldenSilverDamageSatellite_Step4AccelerateUp
    cmpi.l  #-0x20000, recMotionY(a5)
    bmi.opt  GoldenSilverDamageSatellite_Step4Return
GoldenSilverDamageSatellite_Step4AccelerateUp:
    subi.l  #0x1000, recMotionY(a5)
    rts
GoldenSilverDamageSatellite_Step4AccelerateDown:
    tst.w  recMotionY(a5)
    bmi.opt  GoldenSilverDamageSatellite_Step4ContinueDownward
    cmpi.l  #0x20000, recMotionY(a5)
    bpl.opt  GoldenSilverDamageSatellite_Step4Return
GoldenSilverDamageSatellite_Step4ContinueDownward:
    addi.l  #0x1000, recMotionY(a5)
GoldenSilverDamageSatellite_Step4Return:
    rts
GoldenSilverDamageSatellite_TrackStep6:
    btst  #GsPat_Step6AttackBit, GoldenSilver_PatternSelectionScratch.w
    beq.opt  GoldenSilverDamageSatellite_Step6SteerTowardOwner
    addq.w  #0x2, GoldenSilverDamageSatellite_MotionPhase(a5)
    move.w  #0x40, GoldenSilverDamageSatellite_PhaseCountdown(a5)
    rts
GoldenSilverDamageSatellite_Step6SteerTowardOwner:
    btst  #GsPat_Step6OrbitBit, GoldenSilver_PatternSelectionScratch.w
    bne.w  GoldenSilverDamageSatellite_SelectOrbitPhase270
    cmp.w  recScreenX(a5), d0
    bpl.opt  GoldenSilverDamageSatellite_Step6AccelerateRight
    tst.w  recMotionX(a5)
    bpl.opt  GoldenSilverDamageSatellite_Step6AccelerateLeft
    cmpi.l  #-0x10000, recMotionX(a5)
    bmi.opt  GoldenSilverDamageSatellite_Step6AccelerateVertical
GoldenSilverDamageSatellite_Step6AccelerateLeft:
    subi.l  #0x2000, recMotionX(a5)
    bra.opt  GoldenSilverDamageSatellite_Step6AccelerateVertical
GoldenSilverDamageSatellite_Step6AccelerateRight:
    tst.w  recMotionX(a5)
    bmi.opt  GoldenSilverDamageSatellite_Step6ContinueRightward
    cmpi.l  #0x10000, recMotionX(a5)
    bpl.opt  GoldenSilverDamageSatellite_Step6AccelerateVertical
GoldenSilverDamageSatellite_Step6ContinueRightward:
    addi.l  #0x2000, recMotionX(a5)
GoldenSilverDamageSatellite_Step6AccelerateVertical:
    cmp.w  recScreenY(a5), d1
    bpl.opt  GoldenSilverDamageSatellite_Step6AccelerateDown
    tst.w  recMotionY(a5)
    bpl.opt  GoldenSilverDamageSatellite_Step6AccelerateUp
    cmpi.l  #-0x40000, recMotionY(a5)
    bmi.opt  GoldenSilverDamageSatellite_Step6Return
GoldenSilverDamageSatellite_Step6AccelerateUp:
    subi.l  #0x2000, recMotionY(a5)
    rts
GoldenSilverDamageSatellite_Step6AccelerateDown:
    tst.w  recMotionY(a5)
    bmi.opt  GoldenSilverDamageSatellite_Step6ContinueDownward
    cmpi.l  #0x40000, recMotionY(a5)
    bpl.opt  GoldenSilverDamageSatellite_Step6Return
GoldenSilverDamageSatellite_Step6ContinueDownward:
    addi.l  #0x2000, recMotionY(a5)
GoldenSilverDamageSatellite_Step6Return:
    rts
GoldenSilverDamageSatellite_SelectOrbitPhase0:
    move.w  #0x0, d0
    bra.opt  GoldenSilverDamageSatellite_BuildOrbitTarget
GoldenSilverDamageSatellite_SelectOrbitPhase90:
    move.w  #0x80, d0
    bra.opt  GoldenSilverDamageSatellite_BuildOrbitTarget
GoldenSilverDamageSatellite_SelectOrbitPhase180:
    move.w  #0x100, d0
    bra.opt  GoldenSilverDamageSatellite_BuildOrbitTarget
GoldenSilverDamageSatellite_SelectOrbitPhase270:
    move.w  #0x180, d0
GoldenSilverDamageSatellite_BuildOrbitTarget:
    movea.l  #SineTable, a0
    movea.l  #CosineTable, a1
    move.w  SceneFrameCounter.w, d1
    asl.w  #0x2, d1
    add.w  d1, d0
    andi.w  #TrigWave_OffsetMask, d0
    move.w  (a0, d0.w), d1
    move.w  (a1, d0.w), d2
    ext.l  d1
    ext.l  d2
    asl.l  #0x8, d1
    asl.l  #0x8, d2
    swap  d1
    swap  d2
    addi.w  #0xc8, d1
    addi.w  #0x120, d2
GoldenSilverDamageSatellite_AccelerateTowardTarget:
    cmp.w  recScreenX(a5), d2
    bpl.opt  GoldenSilverDamageSatellite_HandleRightwardTarget
    tst.w  recMotionX(a5)
    bpl.opt  GoldenSilverDamageSatellite_ApplyLeftwardAcceleration
    cmpi.l  #-0x10001, recMotionX(a5)
    bmi.opt  GoldenSilverDamageSatellite_SteerVerticalTowardTarget
GoldenSilverDamageSatellite_ApplyLeftwardAcceleration:
    subi.l  #0x1000, recMotionX(a5)
    bra.opt  GoldenSilverDamageSatellite_SteerVerticalTowardTarget
GoldenSilverDamageSatellite_HandleRightwardTarget:
    tst.w  recMotionX(a5)
    bmi.opt  GoldenSilverDamageSatellite_ApplyRightwardAcceleration
    cmpi.l  #0x10000, recMotionX(a5)
    bpl.opt  GoldenSilverDamageSatellite_SteerVerticalTowardTarget
GoldenSilverDamageSatellite_ApplyRightwardAcceleration:
    addi.l  #0x1000, recMotionX(a5)
GoldenSilverDamageSatellite_SteerVerticalTowardTarget:
    cmp.w  recScreenY(a5), d1
    bpl.opt  GoldenSilverDamageSatellite_HandleDownwardTarget
    tst.w  recMotionY(a5)
    bpl.opt  GoldenSilverDamageSatellite_ApplyUpwardAcceleration
    cmpi.l  #-0x10001, recMotionY(a5)
    bmi.opt  GoldenSilverDamageSatellite_FinishTargetAcceleration
GoldenSilverDamageSatellite_ApplyUpwardAcceleration:
    subi.l  #0x1000, recMotionY(a5)
    rts
GoldenSilverDamageSatellite_HandleDownwardTarget:
    tst.w  recMotionY(a5)
    bmi.opt  GoldenSilverDamageSatellite_ApplyDownwardAcceleration
    cmpi.l  #0x10000, recMotionY(a5)
    bpl.opt  GoldenSilverDamageSatellite_FinishTargetAcceleration
GoldenSilverDamageSatellite_ApplyDownwardAcceleration:
    addi.l  #0x1000, recMotionY(a5)
GoldenSilverDamageSatellite_FinishTargetAcceleration:
    rts
GoldenSilverDamageSatellite_DescendToSpawn:
    bsr.w  GoldenSilverPhaseBurst_SetPoseOnOddFrames
    subq.w  #0x1, GoldenSilverDamageSatellite_PhaseCountdown(a5)
    bpl.opt  GoldenSilverDamageSatellite_ContinueDescentTowardCenter
    addq.w  #0x2, GoldenSilverDamageSatellite_MotionPhase(a5)
    move.w  #0x2, GoldenSilverDamageSatellite_PhaseCounter(a5)
    move.l  #-0x20000, recMotionY(a5)
    bra.w  GoldenSilverPhaseBurst_ResetProjectionPhaseBuffer
GoldenSilverDamageSatellite_ContinueDescentTowardCenter:
    move.w  #0xc8, d1
    move.w  #0x120, d2
    bra.w  GoldenSilverDamageSatellite_AccelerateTowardTarget
GoldenSilverDamageSatellite_AdvanceRight:
    bsr.w  GoldenSilverPhaseBurst_SetPoseOnOddFrames
    addq.w  #0x6, GoldenSilverDamageSatellite_OrbitAngle(a5)
    move.w  #0x1a0, d2
    cmpi.w  #0x190, recScreenX(a5)
    bmi.opt  GoldenSilverDamageSatellite_UpdateSweepTrailAndTarget
    cmpi.w  #0x118, recScreenY(a5)
    bmi.opt  GoldenSilverDamageSatellite_UpdateSweepTrailAndTarget
    addq.w  #0x2, GoldenSilverDamageSatellite_MotionPhase(a5)
    bra.opt  GoldenSilverDamageSatellite_UpdateSweepTrailAndTarget
GoldenSilverDamageSatellite_AdvanceLeft:
    bsr.w  GoldenSilverPhaseBurst_SetPoseOnOddFrames
    subq.w  #0x6, GoldenSilverDamageSatellite_OrbitAngle(a5)
    move.w  #0xa0, d2
    cmpi.w  #0xb0, recScreenX(a5)
    bpl.opt  GoldenSilverDamageSatellite_UpdateSweepTrailAndTarget
    cmpi.w  #0x118, recScreenY(a5)
    bmi.opt  GoldenSilverDamageSatellite_UpdateSweepTrailAndTarget
    subq.w  #0x1, GoldenSilverDamageSatellite_PhaseCounter(a5)
    bmi.w  GoldenSilverPhaseBurst_ClearFlagByStep
    subq.w  #0x2, GoldenSilverDamageSatellite_MotionPhase(a5)
GoldenSilverDamageSatellite_UpdateSweepTrailAndTarget:
    andi.w  #0x1fe, GoldenSilverDamageSatellite_OrbitAngle(a5)
    movea.w  #GoldenSilver_ProjectionAngleHistory+0x40, a0
    movea.w  #GoldenSilver_ProjectionAngleHistory+0x42, a1
    moveq  #31, d7
    move.w  GoldenSilverDamageSatellite_OrbitAngle(a5), GoldenSilver_ProjectionAngleHistory.w
GoldenSilverDamageSatellite_CopySweepHistoryLoop:
    move.w  -(a0), -(a1)
    dbra  d7, GoldenSilverDamageSatellite_CopySweepHistoryLoop
    move.w  #0x120, d1
    bra.w  GoldenSilverDamageSatellite_AccelerateTowardTarget
GoldenSilverDamageSatellite_TrackPlayerAfterSpawn:
    bsr.w  GoldenSilverPhaseBurst_SetPoseOnOddFrames
    subq.w  #0x1, GoldenSilverDamageSatellite_PhaseCountdown(a5)
    bpl.opt  GoldenSilverDamageSatellite_TrackPlayerDuringSpawnDelay
    addq.w  #0x2, GoldenSilverDamageSatellite_MotionPhase(a5)
    move.w  #0x80, GoldenSilverDamageSatellite_PhaseCountdown(a5)
    clr.l  recMotionX(a5)
    clr.l  recMotionY(a5)
    rts
GoldenSilverDamageSatellite_TrackPlayerDuringSpawnDelay:
    jsr  PickTargetPlayerByVitality.l
    move.w  #0xc8, d1
    move.w  recScreenX(a0), d2
    bra.w  GoldenSilverDamageSatellite_AccelerateTowardTarget
GoldenSilverDamageSatellite_FireFallingFragment:
    bsr.w  GoldenSilverPhaseBurst_SetPoseOnOddFrames
    subq.w  #0x1, GoldenSilverDamageSatellite_PhaseCountdown(a5)
    bpl.opt  GoldenSilverDamageSatellite_SpawnFallingFragmentBurst
    subq.w  #0x1, GoldenSilverDamageSatellite_PhaseCounter(a5)
    bmi.w  GoldenSilverPhaseBurst_ClearFlagByStep
    subq.w  #0x2, GoldenSilverDamageSatellite_MotionPhase(a5)
    move.w  #0x60, GoldenSilverDamageSatellite_PhaseCountdown(a5)
    rts
GoldenSilverDamageSatellite_SpawnFallingFragmentBurst:
    move.w  SceneFrameCounter.w, d0
    andi.w  #0x7, d0
    bne.opt  GoldenSilverDamageSatellite_InitializeFallingFragmentChild
    move.b  #0xb6, d0
    jsr  SoundCommandQueue_Enqueue.l
GoldenSilverDamageSatellite_InitializeFallingFragmentChild:
    jsr  FindFreeRecord_D400.l
    bne.opt  GoldenSilverDamageSatellite_FinishFallingFragmentBurst
    move.w  #ObjectSelector_GoldenSilverFallingFragment, recType(a0)
    move.w  #RecControl_RenderEnabled|RecControl_ApplyMotionY|1<<RecRenderPosition_SuppressShakeBit, recRenderState(a0)
    move.w  #0x4AB|VDP_TilePriority|VDP_TilePalette2, recTileAttributes(a0)
    move.w  #SingleSprite_Size8x24, recSingleSpriteSizeAndLink(a0)
    move.w  #SingleSprite_Offset(-2, -10), recSingleSpriteOffsets(a0)
    move.b  #(1<<CollisionList3Bit), recCollisionMembership(a0)
    move.l  #RecBounds(-16, 16, -1, 1), recSecondaryBoundsLocalTop(a0)
    move.w  #0xc, recDamage(a0)
    move.w  recScreenX(a5), recScreenX(a0)
    move.w  recScreenY(a5), recScreenY(a0)
    addi.w  #0xc, recScreenY(a0)
    move.w  #0x10, recMotionY(a0)
    move.b  #0x4, recRenderPriorityBucket(a0)
GoldenSilverDamageSatellite_FinishFallingFragmentBurst:
    rts
GoldenSilverDamageSatellite_FireHomingBurst:
    bsr.w  GoldenSilverPhaseBurst_SetPoseOnOddFrames
    subq.w  #0x1, GoldenSilverDamageSatellite_PhaseCountdown(a5)
    bpl.w  GoldenSilverDamageSatellite_TrackPlayerForHomingBurst
    addq.w  #0x2, GoldenSilverDamageSatellite_MotionPhase(a5)
    move.w  #0x20, GoldenSilverDamageSatellite_PhaseCountdown(a5)
    clr.l  recMotionX(a5)
    move.l  #-0x8000, recMotionY(a5)
    move.b  #0xc7, d0
    jsr  SoundCommandQueue_Enqueue.l
    jsr  FindFreeRecord_D400.l
    bne.opt  GoldenSilverDamageSatellite_FinishHomingBurst
    move.w  #ObjectSelector_GoldenSilverHomingBurst, recType(a0)
    move.w  #RecControl_RenderEnabled|1<<RecRenderPosition_SuppressShakeBit, recRenderState(a0)
    move.w  #0x44C|VDP_TilePriority, recTileAttributes(a0)
    move.w  #SingleSprite_Size24x24, recSingleSpriteSizeAndLink(a0)
    move.w  #SingleSprite_Center24x24, recSingleSpriteOffsets(a0)
    move.b  #(1<<CollisionList2Bit|1<<CollisionList3Bit), recCollisionMembership(a0)
    move.b  #CollisionPolicy_AttackTagMask, recCollisionPolicy(a0)
    move.l  #RecBounds(-8, 8, -8, 8), recSecondaryBoundsLocalTop(a0)
    move.l  #RecBounds(-4, 4, -4, 4), recPrimaryBoundsLocalTop(a0)
    move.w  #0x32, recVitality(a0)
    move.w  #0xb, recDamage(a0)
    move.w  recScreenX(a5), recScreenX(a0)
    move.w  recScreenY(a5), recScreenY(a0)
    move.w  #0x80, GoldenSilverHomingBurst_HeadingAngle(a0)
    move.w  #0x1b, GoldenSilverHomingBurst_AimRefreshTimer(a0)
    move.b  #0x4, recRenderPriorityBucket(a0)
GoldenSilverDamageSatellite_FinishHomingBurst:
    rts
GoldenSilverDamageSatellite_TrackPlayerForHomingBurst:
    jsr  PickTargetPlayerByVitality.l
    move.w  recScreenX(a0), d2
    subi.w  #0x120, d2
    neg.w  d2
    addi.w  #0x120, d2
    move.w  #0xc0, d1
    bra.w  GoldenSilverDamageSatellite_AccelerateTowardTarget
GoldenSilverDamageSatellite_WaitBetweenBursts:
    bsr.w  GoldenSilverPhaseBurst_SetPoseOnOddFrames
    subq.w  #0x1, GoldenSilverDamageSatellite_PhaseCountdown(a5)
    bpl.opt  GoldenSilverDamageSatellite_ContinueBurstPause
    subq.w  #0x1, GoldenSilverDamageSatellite_PhaseCounter(a5)
    bmi.w  GoldenSilverPhaseBurst_ClearFlagByStep
    subq.w  #0x2, GoldenSilverDamageSatellite_MotionPhase(a5)
    move.w  #0x80, GoldenSilverDamageSatellite_PhaseCountdown(a5)
GoldenSilverDamageSatellite_ContinueBurstPause:
    rts
GoldenSilverDamageSatellite_ApproachCenter:
    bsr.w  GoldenSilverPhaseBurst_SetPoseOnOddFrames
    subq.w  #0x1, GoldenSilverDamageSatellite_PhaseCountdown(a5)
    bpl.opt  GoldenSilverDamageSatellite_ContinueCenterApproach
    move.w  #0x180, GoldenSilverDamageSatellite_PhaseCountdown(a5)
    addq.w  #0x2, GoldenSilverDamageSatellite_MotionPhase(a5)
    btst  #0x2, RandomState_Byte1.w
    bne.opt  GoldenSilverDamageSatellite_ContinueCenterApproach
    addq.w  #0x2, GoldenSilverDamageSatellite_MotionPhase(a5)
GoldenSilverDamageSatellite_ContinueCenterApproach:
    move.w  #0xf0, d1
    move.w  #0x120, d2
    bra.w  GoldenSilverDamageSatellite_AccelerateTowardTarget
GoldenSilverDamageSatellite_SweepTowardRight:
    move.w  #0x19e, d2
    moveq  #-10, d7
    bra.opt  GoldenSilverDamageSatellite_SpawnExitTrail
GoldenSilverDamageSatellite_SweepTowardLeft:
    move.w  #0xa2, d2
    moveq  #10, d7
GoldenSilverDamageSatellite_SpawnExitTrail:
    subq.w  #0x1, GoldenSilverDamageSatellite_PhaseCountdown(a5)
    bmi.w  GoldenSilverPhaseBurst_ClearFlagByStep
    move.w  #0x128, d1
    bsr.w  GoldenSilverDamageSatellite_AccelerateTowardTarget
    move.w  SceneFrameCounter.w, d0
    andi.w  #0x3, d0
    bne.w  GoldenSilverPhaseBurst_SetPoseOnOddFrames
    move.b  #0xc3, d0
    jsr  SoundCommandQueue_Enqueue.l
    jsr  FindFreeRecord_D400.l
    bne.w  GoldenSilverPhaseBurst_SetPoseOnOddFrames
    move.w  #ObjectSelector_GoldenSilverExitTrail, recType(a0)
    move.w  recScreenX(a5), recScreenX(a0)
    move.w  recScreenY(a5), recScreenY(a0)
    move.w  d7, recMotionX(a0)
    move.w  #RecControl_RenderEnabled|RecControl_ApplyMotionX|1<<RecRenderPosition_SuppressShakeBit, recRenderState(a0)
    move.w  #0x546|VDP_TilePriority, recTileAttributes(a0)
    move.w  #SingleSprite_Size16x16, recSingleSpriteSizeAndLink(a0)
    move.w  #SingleSprite_Center16x16, recSingleSpriteOffsets(a0)
    move.b  #(1<<CollisionList2Bit|1<<CollisionList3Bit), recCollisionMembership(a0)
    move.l  #RecBounds(-1, 1, -8, 8), recSecondaryBoundsLocalTop(a0)
    move.l  #RecBounds(-16, 16, -32, 32), recPrimaryBoundsLocalTop(a0)
    move.w  #0x5, recDamage(a0)
    bra.w  GoldenSilverPhaseBurst_SetPoseOnOddFrames
/* Previous record supplies the center; ten WORDs shift two places backward
 * before the old tail becomes the visible position. Ceiling is not clamped.
 * @effect own history/render/XY, PRNG, sound and D400 boundary effects
 * @input A5.l eight slots CBC0..CE60; +06 history offset $08/$10/../$40
 * @trash A0 A1 A2 A4 D0 D1 D2 D7
 * @preserve A5
 * @note CCR path-dependent, not a result; SP balanced; no direct VDP/DMA write
 */
GoldenSilverProjection_Update:
    jsr  Random_Next.l
    btst  #GsPat_Step6AttackBit, GoldenSilver_PatternSelectionScratch.w
    bne.opt  GoldenSilverProjection_ProcessActiveProjectionFrame
    bset  #RecControl_RetireBit, recRenderState(a5)
    rts
GoldenSilverProjection_ProcessActiveProjectionFrame:
    movea.w  a5, a4
    suba.w  #ObjectRecordSize, a4
    bset  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    btst  #SceneFrame_2FrameToggleBit, SceneFrameCounter_LowByte.w
    bne.opt  GoldenSilverProjection_CopyPreviousProjectionFields
    bclr  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
GoldenSilverProjection_CopyPreviousProjectionFields:
    movea.w  a5, a0
    adda.w  #GoldenSilverProjection_PreviousScreenY, a0
    movea.w  a5, a1
    adda.w  #ObjectRecordSize, a1
    moveq  #9, d7
GoldenSilverProjection_CopyPreviousProjectionFieldsLoop:
    move.w  -(a0), -(a1)
    dbra  d7, GoldenSilverProjection_CopyPreviousProjectionFieldsLoop
    move.w  GoldenSilverProjection_PreviousScreenY(a5), recScreenY(a5)
    move.w  GoldenSilverProjection_PreviousScreenX(a5), recScreenX(a5)
    moveq  #0, d2
    cmpi.w  #0x148, recScreenY(a5)
    bmi.opt  GoldenSilverProjection_ClampLeftArenaWall
    addq.w  #0x1, d2
    move.w  #0x150, recScreenY(a5)
GoldenSilverProjection_ClampLeftArenaWall:
    cmpi.w  #0x90, recScreenX(a5)
    bpl.opt  GoldenSilverProjection_ClampRightArenaWall
    addq.w  #0x2, d2
    move.w  #0x90, recScreenX(a5)
GoldenSilverProjection_ClampRightArenaWall:
    cmpi.w  #0x1b0, recScreenX(a5)
    bmi.opt  GoldenSilverProjection_HandleBoundaryCorrection
    addq.w  #0x4, d2
    move.w  #0x1b0, recScreenX(a5)
GoldenSilverProjection_HandleBoundaryCorrection:
    bset  #RecControl_RenderEnabledBit, recRenderState(a5)
    tst.w  d2
    beq.opt  GoldenSilverProjection_UpdateProjectedCenter
    bclr  #RecControl_RenderEnabledBit, recRenderState(a5)
    btst  #SceneFrame_ParityBit, SceneFrameCounter_LowByte.w
    bne.opt  GoldenSilverProjection_UpdateProjectedCenter
    move.b  #Sfx_GoldenSilverProjection, d0
    jsr  SoundCommandQueue_Enqueue.l
    jsr  FindFreeRecord_D400.l
    bne.opt  GoldenSilverProjection_UpdateProjectedCenter
    move.w  #ObjectSelector_GravityScriptAppearance, recType(a0)
    move.l  #AppearanceScriptStep_BurstPal0LargeTail, AppearanceRecord_ScriptCursor(a0)
    move.w  recScreenX(a5), recScreenX(a0)
    move.w  recScreenY(a5), recScreenY(a0)
    moveq  #0, d0
    move.w  RandomState.w, d0
    asl.l  #0x2, d0
    andi.l  #0x3ffff, d0
    addi.l  #-0x50000, d0
    move.l  d0, recMotionY(a0)
    btst  #0x2, d2
    beq.opt  GoldenSilverProjection_SelectRightwardBoundaryDrift
    move.w  #0xfffe, recMotionX(a0)
    bra.opt  GoldenSilverProjection_UpdateProjectedCenter
GoldenSilverProjection_SelectRightwardBoundaryDrift:
    btst  #0x1, d2
    beq.opt  GoldenSilverProjection_SelectRandomBoundaryDrift
    move.w  #0x2, recMotionX(a0)
    bra.opt  GoldenSilverProjection_UpdateProjectedCenter
GoldenSilverProjection_SelectRandomBoundaryDrift:
    move.b  RandomState.w, d0
    andi.w  #0x3, d0
    subq.w  #0x2, d0
    move.w  d0, recMotionX(a0)
GoldenSilverProjection_UpdateProjectedCenter:
    movea.w  #GoldenSilver_ProjectionAngleHistory, a0
    adda.w  GoldenSilverProjection_ProjectionPhase(a5), a0
    move.w  (a0), d0
    movea.l  #SineTable, a1
    movea.l  #CosineTable, a2
    move.w  (a1, d0.w), d1
    move.w  (a2, d0.w), d2
    ext.l  d1
    ext.l  d2
    asl.l  #0x5, d1
    asl.l  #0x5, d2
    add.l  recScreenY(a4), d1
    add.l  recScreenX(a4), d2
    swap  d1
    swap  d2
    move.w  d1, GoldenSilverProjection_ProjectedCenterY(a5)
    move.w  d2, GoldenSilverProjection_ProjectedCenterX(a5)
    rts
/* At Y >=$140 converts in place to shared GravityScriptAppearance.
 * @effect own selector, appearance cursor, render/collision and motion
 * @input A5.l live falling fragment with engine-integrated XY motion
 * @trash D0
 * @preserve A5
 * @note CCR path-dependent, not a result; SP balanced; no direct VDP/DMA write
 */
GoldenSilverFallingFragment_Update:
    cmpi.w  #0x140, recScreenY(a5)
    bmi.opt  GoldenSilverFallingFragment_ContinueFalling
    move.w  #ObjectSelector_GravityScriptAppearance, recType(a5)
    move.l  #AppearanceScriptStep_GoldenSilverCombatFamily_02, AppearanceRecord_ScriptCursor(a5)
    move.w  #0x140, recScreenY(a5)
    clr.w  recRenderState(a5)
    clr.w  GoldenSilverFallingFragment_LifecyclePhase(a5)
    clr.b  recCollisionMembership(a5)
    moveq  #0, d0
    move.w  RandomState.w, d0
    asl.l  #0x3, d0
    andi.l  #0x7ffff, d0
    addi.l  #-0x60000, d0
    move.l  d0, recMotionY(a5)
    move.b  RandomState.w, d0
    andi.w  #0x3, d0
    subq.w  #0x2, d0
    move.w  d0, recMotionX(a5)
GoldenSilverFallingFragment_ContinueFalling:
    rts
/* Integrates sine/cosine XY internally. Trail birth precedes all exit tests.
 * Below Y $80 retires; other exit tests convert to OrbitingImpactBurst.
 * Aim timer decrements before tracking; equality turns +8, exact +/-$100 turns -8.
 * @effect own XY/heading/timer/type, D400 trail birth; inherited trail timer retained
 * @input A5.l homing burst; even heading 0..$1FE, initial aim timer $1B
 * @trash A0 A1 D0 D1 D2
 * @preserve A5
 * @note CCR path-dependent, not a result; SP balanced; no direct VDP/DMA write
 */
GoldenSilverHomingBurst_Update:
    move.w  SceneFrameCounter.w, d1
    andi.w  #0x3, d1
    bne.opt  GoldenSilverHomingBurst_CheckArenaBounds
    jsr  FindFreeRecord_D400.l
    bne.opt  GoldenSilverHomingBurst_CheckArenaBounds
    move.w  #ObjectSelector_GoldenSilverHomingBurstTrail, recType(a0)
    move.b  #0x8, recRenderPriorityBucket(a0)
    move.w  #0x1e, GsHomingTrail_RowOffset(a0)
    move.w  recScreenX(a5), recScreenX(a0)
    move.w  recScreenY(a5), recScreenY(a0)
GoldenSilverHomingBurst_CheckArenaBounds:
    cmpi.w  #0x80, recScreenY(a5)
    bmi.opt  GoldenSilverHomingBurst_RetireAboveArena
    move.w  recVitality(a5), d0
    bmi.opt  GoldenSilverHomingBurst_RetireOutsideArena
    btst  #CollisionStatus_Damage3TargetBit, recCollisionStatus(a5)
    bne.opt  GoldenSilverHomingBurst_RetireOutsideArena
    cmpi.w  #0x150, recScreenY(a5)
    bpl.opt  GoldenSilverHomingBurst_RetireOutsideArena
    cmpi.w  #0x90, recScreenX(a5)
    bmi.opt  GoldenSilverHomingBurst_RetireOutsideArena
    cmpi.w  #0x1b0, recScreenX(a5)
    bmi.opt  GoldenSilverHomingBurst_TrackTargetInsideArena
GoldenSilverHomingBurst_RetireOutsideArena:
    move.w  #ObjectSelector_OrbitingImpactBurst, recType(a5)
    clr.w  GoldenSilverHomingBurst_LifecyclePhase(a5)
    clr.b  recCollisionMembership(a5)
    clr.l  recMotionX(a5)
    clr.l  recMotionY(a5)
    rts
GoldenSilverHomingBurst_RetireAboveArena:
    bset  #RecControl_RetireBit, recRenderState(a5)
    rts
GoldenSilverHomingBurst_TrackTargetInsideArena:
    movea.l  #SineTable, a0
    movea.l  #CosineTable, a1
    move.w  GoldenSilverHomingBurst_HeadingAngle(a5), d2
    move.w  (a0, d2.w), d0
    move.w  (a1, d2.w), d1
    ext.l  d0
    ext.l  d1
    asl.l  #0x4, d0
    asl.l  #0x4, d1
    add.l  d0, recScreenY(a5)
    add.l  d1, recScreenX(a5)
    subq.w  #0x1, GoldenSilverHomingBurst_AimRefreshTimer(a5)
    bmi.opt  GoldenSilverHomingBurst_CompleteSteeringTick
    jsr  PickTargetPlayerByVitality.l
    move.w  recScreenX(a0), d0
    move.w  recScreenY(a0), d1
    addi.w  #0x10, d1
    sub.w  recScreenX(a5), d0
    sub.w  recScreenY(a5), d1
    jsr  Angle_FromDeltaXY.l
    asr.w  #0x7, d2
    andi.w  #0x1fe, d2
    sub.w  GoldenSilverHomingBurst_HeadingAngle(a5), d2
    bmi.opt  GoldenSilverHomingBurst_TurnHeadingCounterclockwiseThreshold
    cmpi.w  #0x100, d2
    bpl.opt  GoldenSilverHomingBurst_TurnHeadingCounterclockwise
GoldenSilverHomingBurst_TurnHeadingClockwise:
    addq.w  #0x8, GoldenSilverHomingBurst_HeadingAngle(a5)
    andi.w  #TrigWave_OffsetMask, GoldenSilverHomingBurst_HeadingAngle(a5)
    rts
GoldenSilverHomingBurst_TurnHeadingCounterclockwiseThreshold:
    cmpi.w  #0xff00, d2
    bmi.opt  GoldenSilverHomingBurst_TurnHeadingClockwise
GoldenSilverHomingBurst_TurnHeadingCounterclockwise:
    subq.w  #0x8, GoldenSilverHomingBurst_HeadingAngle(a5)
    andi.w  #TrigWave_OffsetMask, GoldenSilverHomingBurst_HeadingAngle(a5)
GoldenSilverHomingBurst_CompleteSteeringTick:
    rts
/* Birth sets cursor $1E but not timer. A nonnegative first decremented timer
 * reads six bytes beyond the five-row stream (the following update opcodes).
 * A negative timer first selects row $18; do not silently initialize or clamp it.
 * @effect own direct-sprite descriptor/timer/cursor; retire when cursor becomes negative
 * @input A5.l trail with inherited +48 timer and six-byte row cursor at +4A
 * @trash A0 D0
 * @preserve A5
 * @note CCR path-dependent, not a result; SP balanced; no direct VDP/DMA write
 */
GoldenSilverHomingBurstTrail_Update:
    subq.w  #0x1, GoldenSilverHomingBurstTrail_AnimationTimer(a5)
    bpl.opt  GoldenSilverHomingBurstTrail_ApplyAnimationFrame
    subq.w  #0x6, GsHomingTrail_RowOffset(a5)
    bpl.opt  GoldenSilverHomingBurstTrail_ResetAnimationTimer
    bset  #RecControl_RetireBit, recRenderState(a5)
    rts
GoldenSilverHomingBurstTrail_ResetAnimationTimer:
    move.w  #0x7, GoldenSilverHomingBurstTrail_AnimationTimer(a5)
GoldenSilverHomingBurstTrail_ApplyAnimationFrame:
    move.w  #RecControl_RenderEnabled|1<<RecRenderPosition_SuppressShakeBit, recRenderState(a5)
    movea.l  #GoldenSilverHomingBurstTrail_AppearanceRows, a0
    move.w  GsHomingTrail_RowOffset(a5), d0
    move.w  (a0, d0.w), recTileAttributes(a5)
    addq.w  #0x2, d0
    move.w  (a0, d0.w), recSingleSpriteSizeAndLink(a5)
    addq.w  #0x2, d0
    move.w  (a0, d0.w), recSingleSpriteOffsets(a5)
    rts
/* Exit/death converts in place to GravityScriptAppearance and reverses/quarters X.
 * Y is replaced only in the high WORD, retaining its fraction.
 * @effect own selector/cursor/lifecycle/collision and motion
 * @input A5.l live horizontal trail; signed vitality and collision status
 * @trash D0
 * @preserve A5
 * @note CCR path-dependent, not a result; SP balanced; no direct VDP/DMA write
 */
GoldenSilverExitTrail_Update:
    tst.w  recVitality(a5)
    bmi.opt  GoldenSilverExitTrail_RetireAndSpawnDrift
    btst  #CollisionStatus_Damage3TargetBit, recCollisionStatus(a5)
    bne.opt  GoldenSilverExitTrail_RetireAndSpawnDrift
    cmpi.w  #0x1a8, recScreenX(a5)
    bpl.opt  GoldenSilverExitTrail_RetireAndSpawnDrift
    cmpi.w  #0x98, recScreenX(a5)
    bpl.opt  GoldenSilverExitTrail_ContinueInsideBounds
GoldenSilverExitTrail_RetireAndSpawnDrift:
    move.l  recMotionX(a5), d0
    asr.l  #0x2, d0
    neg.l  d0
    move.l  d0, recMotionX(a5)
    move.w  #ObjectSelector_GravityScriptAppearance, recType(a5)
    move.l  #AppearanceScriptStep_BurstPal0LargeTail, AppearanceRecord_ScriptCursor(a5)
    move.w  RandomState.w, d0
    andi.w  #0x3, d0
    subq.w  #0x2, d0
    move.w  d0, recMotionY(a5)
    clr.w  GoldenSilverExitTrail_LifecyclePhase(a5)
    clr.b  recCollisionMembership(a5)
GoldenSilverExitTrail_ContinueInsideBounds:
    rts

/* Floor $148 bounce adds a PRNG-derived LONG without advancing the PRNG.
 * Wall test clears full X motion; common engine integrates the motion.
 * @effect own appearance, render and motion
 * @input A5.l appearance-driven debris with valid shared appearance cursor
 * @trash A0 D0
 * @preserve A5
 * @note CCR path-dependent, not a result; SP balanced; no direct VDP/DMA write
 */
GoldenSilverBouncingDebris_Update:
    jsr  ScriptedAppearance_Update.l
    tst.w  recMotionY(a5)
    bmi.opt  GoldenSilverBouncingDebris_UpdateHorizontalMotion
    cmpi.w  #0x148, recScreenY(a5)
    bmi.opt  GoldenSilverBouncingDebris_UpdateHorizontalMotion
    neg.l  recMotionY(a5)
    move.w  RandomState.w, d0
    asl.l  #0x3, d0
    andi.l  #0x7ffff, d0
    add.l  d0, recMotionY(a5)
GoldenSilverBouncingDebris_UpdateHorizontalMotion:
    tst.w  recMotionX(a5)
    bpl.opt  GoldenSilverBouncingDebris_CheckRightWall
    cmpi.w  #0x9c, recScreenX(a5)
    bmi.opt  GoldenSilverBouncingDebris_StopAtWall
    rts
GoldenSilverBouncingDebris_CheckRightWall:
    cmpi.w  #0x1a4, recScreenX(a5)
    bmi.opt  GoldenSilver_ContinueWithoutEffect
GoldenSilverBouncingDebris_StopAtWall:
    clr.l  recMotionX(a5)
GoldenSilver_ContinueWithoutEffect:
    rts
/* After the fifth row converts to ScriptedAppearance, clears motion/collision,
 * requests shake and sound. Initial Y/X and motion remain constructor-owned.
 * @effect own record, shake and sound queue
 * @input A5.l animated debris; zero initializes, nonzero animates five six-byte rows
 * @trash A0 D0
 * @preserve A5
 * @note CCR path-dependent, not a result; SP balanced; no direct VDP/DMA write
 */
GoldenSilverAnimatedDebris_Update:
    tst.w  GoldenSilverAnimatedDebris_LifecyclePhase(a5)
    bne.opt  GoldenSilverAnimatedDebris_AnimateAppearance
    addq.w  #0x4, GoldenSilverAnimatedDebris_LifecyclePhase(a5)
    move.w  #RecControl_RenderMoving, recRenderState(a5)
    move.b  #(1<<CollisionList3Bit), recCollisionMembership(a5)
    move.b  #CollisionPolicy_AttackTagMask, recCollisionPolicy(a5)
    move.l  #RecBounds(-4, 4, -4, 4), recSecondaryBoundsLocalTop(a5)
    move.w  #0x10, recDamage(a5)
    clr.w  GoldenSilverAnimatedDebris_AppearanceTimer(a5)
    clr.w  GsDebris_RowOffset(a5)
GoldenSilverAnimatedDebris_AnimateAppearance:
    subq.w  #0x1, GoldenSilverAnimatedDebris_AppearanceTimer(a5)
    bpl.opt  GoldenSilver_ContinueWithoutEffect
    move.w  #0x4, GoldenSilverAnimatedDebris_AppearanceTimer(a5)
    movea.w  GsDebris_RowOffset(a5), a0
    adda.l  #GoldenSilverHomingBurstTrail_AppearanceRows, a0
    move.w  (a0)+, recTileAttributes(a5)
    move.w  (a0)+, recSingleSpriteSizeAndLink(a5)
    move.w  (a0)+, recSingleSpriteOffsets(a5)
    addq.w  #0x6, GsDebris_RowOffset(a5)
    cmpi.w  #0x1e, GsDebris_RowOffset(a5)
    bmi.opt  GoldenSilver_ContinueWithoutEffect
    move.w  #ObjectSelector_ScriptedAppearance, recType(a5)
    move.l  #AppearanceScript_BurstPal0, AppearanceRecord_ScriptCursor(a5)
    clr.w  GoldenSilverAnimatedDebris_LifecyclePhase(a5)
    move.w  #0xa, ScreenShakeXCountdown.w
    clr.l  recMotionX(a5)
    clr.l  recMotionY(a5)
    clr.b  recCollisionMembership(a5)
    move.b  #0xc5, d0
    jmp  SoundCommandQueue_Enqueue.l

/*
 * Indexed by $4A(a5) two ways: indexed at $0613E6, and walked as a cursor
 * at $0614F0 that converts the record after its fifth row.
 */
GoldenSilverHomingBurstTrail_AppearanceRows:
    SingleSpriteFrame 0x8442,0x0000,-4,-4
    SingleSpriteFrame 0x8443,0x0000,-4,-4
    SingleSpriteFrame 0x8444,0x0500,-8,-8
    SingleSpriteFrame 0x8448,0x0500,-8,-8
    SingleSpriteFrame 0x844C,0x0A00,-12,-12

/* Tracks horizontal bounds $98..$1A8, then holds a $20 WORD countdown.
 * Even-frame D400 births can fail; retirement follows signed timer expiry.
 * @effect own collision/motion/phase/timer, D400 appearance effects, shake and sound
 * @input A5.l impact burst, phase $00..$04 in steps of 2
 * @trash A0 D0
 * @preserve A5
 * @note CCR path-dependent, not a result; SP balanced; no direct VDP/DMA write
 */
GoldenSilverImpactBurst_Update:
    move.w  #0x4, ScreenShakeXCountdown.w
    move.w  GoldenSilverImpactBurst_ImpactBurstPhase(a5), d0
    movea.w  GoldenSilverImpactBurst_ImpactBurstPhaseOffsets(pc, d0.w), a0
    adda.l  #GoldenSilverImpactBurst_Initialize, a0
    jmp  (a0)

GoldenSilverImpactBurst_ImpactBurstPhaseOffsets:
    .2byte  GoldenSilverImpactBurst_Initialize-GoldenSilverImpactBurst_Initialize /* phase $00 */
    .2byte  GoldenSilverImpactBurst_TrackArenaWall-GoldenSilverImpactBurst_Initialize /* phase $02 */
    .2byte  GoldenSilverImpactBurst_RetireAfterSpawnWindow-GoldenSilverImpactBurst_Initialize /* phase $04 */
    .if .-GoldenSilverImpactBurst_ImpactBurstPhaseOffsets != 0x04+2
        .error "impact burst requires word phase offsets $00..$04"
    .endif

GoldenSilverImpactBurst_Initialize:
    addq.w  #0x2, GoldenSilverImpactBurst_ImpactBurstPhase(a5)
    move.w  #RecControl_ApplyMotionX, recRenderState(a5)
    move.b  #(1<<CollisionList3Bit), recCollisionMembership(a5)
    move.b  #CollisionPolicy_AttackTagMask, recCollisionPolicy(a5)
    move.l  #RecBounds(-4, 4, -8, 8), recSecondaryBoundsLocalTop(a5)
    move.w  #0x6, recDamage(a5)
GoldenSilverImpactBurst_TrackArenaWall:
    jsr  RequestSoundCAEveryEighthFrame.l
    cmpi.w  #0x1a8, recScreenX(a5)
    bpl.opt  GoldenSilverImpactBurst_BeginSpawnWindow
    cmpi.w  #0x98, recScreenX(a5)
    bpl.opt  GoldenSilverImpactBurst_SpawnBoundaryDebris
GoldenSilverImpactBurst_BeginSpawnWindow:
    addq.w  #0x2, GoldenSilverImpactBurst_ImpactBurstPhase(a5)
    clr.l  recMotionX(a5)
    move.w  #0x20, GoldenSilverImpactBurst_AppearanceTimer(a5)
    move.w  #0x10, ScreenShakeXCountdown.w
    rts
GoldenSilverImpactBurst_SpawnBoundaryDebris:
    btst  #SceneFrame_ParityBit, SceneFrameCounter_LowByte.w
    bne.opt  GoldenSilverImpactBurst_ReturnAfterBoundaryDebris
    jsr  FindFreeRecord_D400.l
    bne.opt  GoldenSilverImpactBurst_ReturnAfterBoundaryDebris
    move.w  #ObjectSelector_GravityScriptAppearance, recType(a0)
    move.l  #AppearanceScriptStep_GoldenSilverCombatFamily_02, AppearanceRecord_ScriptCursor(a0)
    move.w  recScreenX(a5), recScreenX(a0)
    move.w  recScreenY(a5), recScreenY(a0)
    moveq  #0, d0
    move.w  RandomState.w, d0
    asl.l  #0x2, d0
    andi.l  #0x3ffff, d0
    addi.l  #-0x50000, d0
    move.l  d0, recMotionY(a0)
    move.l  recMotionX(a5), d0
    neg.l  d0
    asr.l  #0x2, d0
    move.l  d0, recMotionX(a0)
GoldenSilverImpactBurst_ReturnAfterBoundaryDebris:
    rts
GoldenSilverImpactBurst_RetireAfterSpawnWindow:
    subq.w  #0x1, GoldenSilverImpactBurst_AppearanceTimer(a5)
    bpl.opt  GoldenSilverImpactBurst_SpawnRetirementDebris
    bset  #RecControl_RetireBit, recRenderState(a5)
GoldenSilverImpactBurst_ReturnAfterRetireOrSkippedDebris:
    rts
GoldenSilverImpactBurst_SpawnRetirementDebris:
    btst  #SceneFrame_ParityBit, SceneFrameCounter_LowByte.w
    bne.opt  GoldenSilverImpactBurst_ReturnAfterRetireOrSkippedDebris
    jsr  FindFreeRecord_D400.l
    bne.opt  GoldenSilverImpactBurst_ReturnAfterRetireOrSkippedDebris
    move.w  #ObjectSelector_GravityScriptAppearance, recType(a0)
    move.l  #AppearanceScript_BurstPal0, AppearanceRecord_ScriptCursor(a0)
    move.w  recScreenX(a5), recScreenX(a0)
    move.w  recScreenY(a5), recScreenY(a0)
    moveq  #0, d0
    move.w  RandomState.w, d0
    asl.l  #0x3, d0
    andi.l  #0x7ffff, d0
    addi.l  #-0x80000, d0
    move.l  d0, recMotionY(a0)
    move.l  #0x24000, recMotionX(a0)
    cmpi.w  #0x120, recScreenX(a5)
    bmi.opt  GoldenSilverImpactBurst_ReturnAfterRetireOrSkippedDebris
    neg.l  recMotionX(a0)
    rts

/* Adds $4000 to Y motion before dispatch. Landing at $150 bounces; above
 * $13C retires and attempts 4+8+16 drift-particle births. Pool failure stops
 * only that ring. The final BSR falls through into the spawner with D7=$FFFF;
 * further births continue until allocation fails or that WORD loop expires.
 * @effect own descriptor/motion/phase, C980-pool drift births and sound
 * @input A5.l converted satellite; phase $00..$04 in steps of 2; saved tile attributes at +5A
 * @trash A0 A1 A2 D0 D1 D4 D5 D6 D7
 * @preserve A5
 * @note CCR path-dependent, not a result; SP balanced; no direct VDP/DMA write
 */
GoldenSilverPhaseBurst_Update:
    addi.l  #0x4000, recMotionY(a5)
    move.w  GoldenSilverPhaseBurst_BurstPhase(a5), d0
    movea.w  GoldenSilverPhaseBurst_BurstPhaseOffsets(pc, d0.w), a0
    adda.l  #GoldenSilverPhaseBurst_Initialize, a0
    jmp  (a0)

GoldenSilverPhaseBurst_BurstPhaseOffsets:
    .2byte  GoldenSilverPhaseBurst_Initialize-GoldenSilverPhaseBurst_Initialize /* phase $00 */
    .2byte  GoldenSilverPhaseBurst_DescendToImpact-GoldenSilverPhaseBurst_Initialize /* phase $02 */
    .2byte  GoldenSilverPhaseBurst_SpawnRadialParticles-GoldenSilverPhaseBurst_Initialize /* phase $04 */
    .if .-GoldenSilverPhaseBurst_BurstPhaseOffsets != 0x04+2
        .error "phase burst requires word phase offsets $00..$04"
    .endif

GoldenSilverPhaseBurst_Initialize:
    addq.w  #0x2, GoldenSilverPhaseBurst_BurstPhase(a5)
    move.w  #RecControl_RenderEnabled|RecControl_ApplyMotionY|1<<RecRenderPosition_SuppressShakeBit, recRenderState(a5)
    move.w  GoldenSilverPhaseBurst_InitialTileAttributes(a5), recTileAttributes(a5)
    ori.w  #VDP_TilePriority, recTileAttributes(a5)
    move.w  #SingleSprite_Size8x8, recSingleSpriteSizeAndLink(a5)
    move.w  #SingleSprite_Center8x8, recSingleSpriteOffsets(a5)
    clr.b  recRenderPriorityBucket(a5)
    clr.b  recCollisionMembership(a5)
    clr.l  recMotionX(a5)
    move.l  #-0x10000, recMotionX(a5)
GoldenSilverPhaseBurst_DescendToImpact:
    cmpi.w  #0x150, recScreenY(a5)
    bmi.w  GoldenSilver_ContinueWithoutEffect
    addq.w  #0x2, GoldenSilverPhaseBurst_BurstPhase(a5)
    move.w  #0x150, recScreenY(a5)
    move.l  #-0x40000, recMotionY(a5)
    move.b  #0xdc, d0
    jmp  SoundCommandQueue_Enqueue.l
GoldenSilverPhaseBurst_SpawnRadialParticles:
    cmpi.w  #0x13c, recScreenY(a5)
    bpl.w  GoldenSilver_ContinueWithoutEffect
    bset  #RecControl_RetireBit, recRenderState(a5)
    movea.l  #SineTable, a1
    movea.l  #CosineTable, a2
    moveq  #2, d4
    move.w  #0x80, d5
    moveq  #0, d6
    moveq  #3, d7
    bsr.opt  GoldenSilverPhaseBurst_SpawnVelocityDriftParticle
    moveq  #4, d4
    move.w  #0x40, d5
    moveq  #0, d6
    moveq  #7, d7
    bsr.opt  GoldenSilverPhaseBurst_SpawnVelocityDriftParticle
    moveq  #6, d4
    move.w  #0x20, d5
    moveq  #0, d6
    moveq  #15, d7
    bsr.w  GoldenSilverPhaseBurst_SpawnVelocityDriftParticle
GoldenSilverPhaseBurst_SpawnVelocityDriftParticle:
    jsr  FindFreeRecord_C980.l
    bne.opt  GoldenSilverPhaseBurst_ReturnAfterVelocityDriftParticle
    move.w  #0x2c, VelDriftPart_AngleLife(a0)
    move.w  #GoldenSilver_VelocityDriftParticleSelector, recType(a0)
    move.w  #RecControl_RenderEnabled|RecControl_ApplyMotionX|RecControl_ApplyMotionY|1<<RecRenderPosition_SuppressShakeBit, recRenderState(a0)
    move.w  #0x59C|VDP_TilePriority|VDP_TilePalette3, recTileAttributes(a0)
    move.w  #SingleSprite_Size8x8, recSingleSpriteSizeAndLink(a0)
    move.w  #SingleSprite_Offset(-7, -8), recSingleSpriteOffsets(a0)
    move.b  #0x4, recRenderPriorityBucket(a0)
    move.w  recScreenX(a5), recScreenX(a0)
    move.w  recScreenY(a5), recScreenY(a0)
    move.w  (a1, d6.w), d0
    move.w  (a2, d6.w), d1
    muls.w  d4, d0
    muls.w  d4, d1
    move.l  d0, recMotionY(a0)
    move.l  d1, recMotionX(a0)
    neg.l  d0
    neg.l  d1
    asr.l  #0x7, d0
    asr.l  #0x7, d1
    move.l  d0, FinalStageVelocityDriftParticle_MotionScaleY(a0)
    move.l  d1, FinalStageVelocityDriftParticle_MotionScaleX(a0)
    add.w  d5, d6
    andi.w  #0x1fe, d6
    dbra  d7, GoldenSilverPhaseBurst_SpawnVelocityDriftParticle
GoldenSilverPhaseBurst_ReturnAfterVelocityDriftParticle:
    rts
GoldenSilverPhaseBurst_SpawnRandomAtPhase:
    move.w  SceneFrameCounter.w, d0
    andi.w  #0x7, d0
    cmp.w  GoldenSilverPhaseBurst_PhaseOrSatelliteStep(a5), d0
    bne.opt  GoldenSilverPhaseBurst_ReturnAfterRandomPhaseSpawn
    jsr  FindFreeRecord_D400.l
    bne.opt  GoldenSilverPhaseBurst_ReturnAfterRandomPhaseSpawn
    move.w  #ObjectSelector_ScriptedAppearance, recType(a0)
    move.l  #AppearanceScript_FontSparkleOnce, AppearanceRecord_ScriptCursor(a0)
    move.b  RandomState_Byte1.w, d0
    andi.w  #0xf, d0
    subq.w  #0x8, d0
    add.w  recScreenX(a5), d0
    move.w  d0, recScreenX(a0)
    move.b  RandomState.w, d0
    andi.w  #0xf, d0
    subq.w  #0x8, d0
    add.w  recScreenY(a5), d0
    move.w  d0, recScreenY(a0)
GoldenSilverPhaseBurst_ReturnAfterRandomPhaseSpawn:
    rts
GoldenSilverPhaseBurst_SpawnFallingDebris:
    btst  #SceneFrame_ParityBit, SceneFrameCounter_LowByte.w
    bne.opt  GoldenSilverPhaseBurst_ReturnAfterFallingDebris
    jsr  FindFreeRecord_D400.l
    bne.opt  GoldenSilverPhaseBurst_ReturnAfterFallingDebris
    move.w  #ObjectSelector_GoldenSilverBouncingDebris, recType(a0)
    move.l  #AppearanceScriptStep_GoldenSilverCombatFamily_01, AppearanceRecord_ScriptCursor(a0)
    move.w  recScreenX(a5), recScreenX(a0)
    move.w  recScreenY(a5), recScreenY(a0)
    subi.w  #0x10, recScreenY(a0)
    move.l  #0x50000, recMotionY(a0)
    btst  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    bne.opt  GoldenSilverPhaseBurst_SetFallingDebrisRightwardMotion
    move.l  #-0x50000, recMotionX(a0)
    rts
GoldenSilverPhaseBurst_SetFallingDebrisRightwardMotion:
    move.l  #0x50000, recMotionX(a0)
GoldenSilverPhaseBurst_ReturnAfterFallingDebris:
    rts
GoldenSilverPhaseBurst_SpawnScriptedFallingDebris:
    move.w  #0x8, ScreenShakeXCountdown.w
    cmpi.w  #0x78, recScreenY(a5)
    bmi.opt  GoldenSilverPhaseBurst_ReturnAfterScriptedFallingDebris
    jsr  FindFreeRecord_D400.l
    bne.opt  GoldenSilverPhaseBurst_ReturnAfterScriptedFallingDebris
    move.w  #ObjectSelector_GoldenSilverBouncingDebris, recType(a0)
    move.l  #GoldenSilverBouncingDebris_AppearanceScript, AppearanceRecord_ScriptCursor(a0)
    move.w  recScreenX(a5), recScreenX(a0)
    move.w  recScreenY(a5), recScreenY(a0)
    subi.w  #0x10, recScreenY(a0)
    move.b  RandomState.w, d0
    andi.w  #0x1, d0
    addq.w  #0x2, d0
    move.w  d0, recMotionY(a0)
    move.w  #0x8000, recMotionXFraction(a0)
    move.b  RandomState_Byte2.w, d0
    andi.w  #0x3, d0
    move.w  d0, recMotionX(a0)
    btst  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    bne.opt  GoldenSilverPhaseBurst_ReturnAfterScriptedFallingDebris
    neg.l  recMotionX(a0)
GoldenSilverPhaseBurst_ReturnAfterScriptedFallingDebris:
    rts

/*
 * Indexed by nothing - it is installed whole as a longword into $48(a0) of
 * a freshly spawned GoldenSilverBouncingDebris record at $06187C, and that record walks it.
 */
GoldenSilverBouncingDebris_AppearanceScript:
    .2byte  0x0008 /* step count */
    SingleSpriteFrame 0x844C,0x0A00,-12,-12
    .2byte  0x0006 /* step count */
    SingleSpriteFrame 0x8448,0x0500,-8,-8
    .2byte  0x0004 /* step count */
    SingleSpriteFrame 0x8444,0x0500,-8,-8
    .2byte  0x0002 /* step count */
    SingleSpriteFrame 0x8443,0x0000,-4,-4
    .2byte  0x0001 /* step count */
    SingleSpriteFrame 0x8442,0x0000,-4,-4
    .2byte  0xFFFF /* end of script */

GoldenSilverPhaseBurst_SpawnRingByDifficultySetting:
    cmpi.w  #GoldenSilver_Phase_SpawnRing2, GoldenSilver_LifecyclePhase(a5)
    beq.w  GoldenSilverPhaseBurst_SpawnImpactBurstByDifficulty
    movea.l  #SineTable, a1
    movea.l  #CosineTable, a2
    clr.w  d2
    move.w  DifficultySetting.w, d1
    move.w  GoldenSilverPhaseBurst_CountByDifficultySetting(pc, d1.w), d7
GoldenSilverPhaseBurst_SpawnNextDifficultyRing:
    jsr  FindFreeRecord_D400.l
    bne.opt  GoldenSilverPhaseBurst_ReturnAfterRingSpawn
    move.w  #ObjectSelector_GoldenSilverAnimatedDebris, recType(a0)
    move.w  recScreenX(a5), recScreenX(a0)
    move.w  recScreenY(a5), recScreenY(a0)
    subi.w  #0x1e, recScreenY(a0)
    move.w  GoldenSilverPhaseBurst_SpawnPoints(pc, d2.w), d6
    btst  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    bne.opt  GoldenSilverPhaseBurst_MirrorRingSpawnPoint
    addi.w  #0x23, recScreenX(a0)
    bra.opt  GoldenSilverPhaseBurst_ApplyRingSpawnVelocity
GoldenSilverPhaseBurst_MirrorRingSpawnPoint:
    subi.w  #0x23, recScreenX(a0)
    addi.w  #0x100, d6
    andi.w  #TrigWave_OffsetMask, d6
GoldenSilverPhaseBurst_ApplyRingSpawnVelocity:
    move.w  (a1, d6.w), d4
    move.w  (a2, d6.w), d5
    ext.l  d4
    ext.l  d5
    asl.l  #0x4, d4
    asl.l  #0x4, d5
    move.l  d4, recMotionY(a0)
    move.l  d5, recMotionX(a0)
    addq.w  #0x2, d2
    dbra  d7, GoldenSilverPhaseBurst_SpawnNextDifficultyRing
GoldenSilverPhaseBurst_ReturnAfterRingSpawn:
    rts

/*
 * Indexed by DifficultySetting, the difficulty setting.
 */
GoldenSilverPhaseBurst_CountByDifficultySetting:
    .2byte  0x0002,0x0004,0x0004,0x0004
/*
 * D2 visits three or five WORD angles: DBRA starts at 2 or 4, not a count.
 */
GoldenSilverPhaseBurst_SpawnPoints:
    .2byte  0x0000,0x0030,0x01D0,0x0060,0x01A0

GoldenSilverPhaseBurst_SpawnImpactBurstByDifficulty:
    jsr  FindFreeRecord_D400.l
    bne.opt  GoldenSilverPhaseBurst_ReturnAfterImpactBurst
    move.w  #ObjectSelector_GoldenSilverImpactBurst, recType(a0)
    move.w  recScreenX(a5), recScreenX(a0)
    move.w  recScreenY(a5), recScreenY(a0)
    addq.w  #0x8, recScreenY(a0)
GoldenSilverPhaseBurst_SpeedFromDifficultySetting:
    moveq  #0, d0
    move.w  DifficultySetting.w, d0
    asr.w  #0x1, d0
    move.b  GoldenSilverPhaseBurst_SpeedByDifficultySetting(pc, d0.w), d0
    swap  d0
    move.l  d0, recMotionX(a0)
    btst  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    bne.opt  GoldenSilverPhaseBurst_MirrorImpactBurstVelocity
    addi.w  #0x10, recScreenX(a0)
    rts
GoldenSilverPhaseBurst_MirrorImpactBurstVelocity:
    subi.w  #0x10, recScreenX(a0)
    neg.l  recMotionX(a0)
GoldenSilverPhaseBurst_ReturnAfterImpactBurst:
    rts

/*
 * Indexed by DifficultySetting halved.
 */
GoldenSilverPhaseBurst_SpeedByDifficultySetting:
    .byte  0x04,0x05,0x06,0x07

GoldenSilverPhaseBurst_SpawnMappedTimedFlashRecordA:
    move.l  #FinalStageArena_TimedFlashFrameA, d1
    bra.opt  GoldenSilverPhaseBurst_CommitMappedTimedFlashRecord
GoldenSilverPhaseBurst_SpawnMappedTimedFlashRecordB:
    move.l  #FinalStageArena_TimedFlashFrameB, d1
GoldenSilverPhaseBurst_CommitMappedTimedFlashRecord:
    move.w  SceneFrameCounter.w, d0
    andi.w  #0x3, d0
    bne.opt  GoldenSilverPhaseBurst_ReturnAfterMappedTimedFlashRecord
    jsr  FindFreeRecord_D400.l
    bne.opt  GoldenSilverPhaseBurst_ReturnAfterMappedTimedFlashRecord
    move.w  #ObjectSelector_TimedFlashRecord, recType(a0)
    move.w  #RecControl_RenderMovingPacked, recRenderState(a0)
    move.w  recTileAttributes(a5), recTileAttributes(a0)
    move.l  d1, recMappingFrame(a0)
    move.b  #0xa4, recRenderPriorityBucket(a0)
    move.w  #TimedFlash_AltFrameMask, TimedFlashRecord_FlashMask(a0)
    move.w  #0xe, TimedFlashRecord_Lifetime(a0)
    move.w  recScreenX(a5), recScreenX(a0)
    move.w  recScreenY(a5), recScreenY(a0)
    move.l  recMotionX(a5), d0
    neg.l  d0
    asr.l  #0x3, d0
    move.l  d0, recMotionX(a0)
    move.l  recMotionY(a5), d0
    neg.l  d0
    asr.l  #0x3, d0
    move.l  d0, recMotionY(a0)
GoldenSilverPhaseBurst_ReturnAfterMappedTimedFlashRecord:
    rts
GoldenSilverPhaseBurst_SpawnTimedFlashRecordPairAtOffsets:
    moveq  #4, d1
    moveq  #-24, d2
    bsr.opt  GoldenSilverPhaseBurst_SpawnTimedFlashRecordAtOffset
    moveq  #-4, d1
    bra.opt  GoldenSilverPhaseBurst_SpawnTimedFlashRecordAtOffset
GoldenSilverPhaseBurst_SpawnTimedFlashRecordPair:
    moveq  #4, d1
    moveq  #0, d2
    bsr.opt  GoldenSilverPhaseBurst_SpawnTimedFlashRecordAtOffset
    move.w  #0xfffc, d1
GoldenSilverPhaseBurst_SpawnTimedFlashRecordAtOffset:
    jsr  FindFreeRecord_CE00.l
    bne.opt  GoldenSilverPhaseBurst_ReturnAfterTimedFlashRecordOffset
    move.w  #ObjectSelector_TimedFlashRecord, recType(a0)
    move.w  #RecControl_RenderEnabled|RecControl_PackedMapping|RecControl_ApplyMotionX, recRenderState(a0)
    move.w  recTileAttributes(a5), recTileAttributes(a0)
    move.l  #FinalStageArena_TimedFlashFrameB, recMappingFrame(a0)
    move.b  #0x80, recRenderPriorityBucket(a0)
    move.w  #TimedFlash_AltFrameMask, TimedFlashRecord_FlashMask(a0)
    move.w  #0x7, TimedFlashRecord_Lifetime(a0)
    move.w  recScreenX(a5), recScreenX(a0)
    move.w  recScreenY(a5), recScreenY(a0)
    add.w  d2, recScreenX(a0)
    move.w  d1, recMotionX(a0)
    neg.w  d2
GoldenSilverPhaseBurst_ReturnAfterTimedFlashRecordOffset:
    rts
/* Body mappings use arena $5000/$7000 tiles ($280..$454); these satellite
 * poses also retain shared $9000 tiles and the $D060/$D0E0/$D160 HUD-gap tiles
 * installed by SelectionScreen_ResourceCommands. Full attributes are shared
 * with the independent formation/transition constructors, not local art data. */
GoldenSilverPhaseBurst_BuildFourDamageSatellites:
    movea.w  #GoldenSilver_FirstSatellite, a0
    moveq  #0, d1
    moveq  #3, d7
GoldenSilverPhaseBurst_InitializeNextDamageSatellite:
    move.w  #GoldenSilver_DamageSatelliteSelector, recType(a0)
    move.w  #RecControl_RenderEnabled|RecControl_ApplyMotionX|RecControl_ApplyMotionY|1<<RecRenderPosition_SuppressShakeBit, recRenderState(a0)
    clr.w  GoldenSilverDamageSatellite_MotionPhase(a0)
    clr.w  GsSat_DamageAccum(a0)
    move.w  d1, GoldenSilverDamageSatellite_StepOffset(a0)
    move.w  #SingleSprite_Size8x8, recSingleSpriteSizeAndLink(a0)
    move.w  #SingleSprite_Center8x8, recSingleSpriteOffsets(a0)
    move.b  #0x4, recRenderPriorityBucket(a0)
    move.b  #(1<<CollisionList2Bit|1<<CollisionList6Bit), recCollisionMembership(a0)
    move.l  #RecBounds(-8, 8, -8, 8), recPrimaryBoundsLocalTop(a0)
    move.w  recScreenX(a5), recScreenX(a0)
    move.w  recScreenY(a5), recScreenY(a0)
    move.w  GoldenSilver_SatelliteTileAttributes(pc, d1.w), recTileAttributes(a0)
    move.w  recTileAttributes(a0), GsSat_SavedTileAttr(a0)
    addq.w  #0x2, d1
    lea.l  ObjectRecordSize(a0), a0
    dbra  d7, GoldenSilverPhaseBurst_InitializeNextDamageSatellite
    rts

/*
 * Full SAT tile attributes, indexed by satellite WORD offset 0/2/4/6.
 * Also walked by $0608 formation setup and $0614's four-particle constructor.
 */
GoldenSilver_SatelliteTileAttributes:
    .2byte  0xE687,0xC68B,0x853B,0xC683

GoldenSilver_SetScaledSpritePose:
    move.b  d0, d2
    asr.w  #0x1, d2
    andi.w  #0xf, d2
    or.w  0xf0.w, d2 /* Immutable ROM WORD at $F0, not immediate #$F0. */
    move.w  d2, d3
    asl.w  #0x8, d3
    or.w  d3, d2
    move.w  d2, recSingleSpriteOffsets(a5)
    cmpi.w  #0x18, d0
    bpl.opt  GoldenSilver_SetScaledSpritePose_UseFrameBand24Plus
    cmpi.w  #0x10, d0
    bpl.opt  GoldenSilver_SetScaledSpritePose_UseFrameBand16To23
    cmpi.w  #0x8, d0
    bpl.opt  GoldenSilver_SetScaledSpritePose_UseFrameBand8To15
    move.w  #SingleSprite_Size32x32, recSingleSpriteSizeAndLink(a5)
    bra.opt  GoldenSilver_SetScaledSpritePose_ApplyTilePose
GoldenSilver_SetScaledSpritePose_UseFrameBand8To15:
    move.w  #SingleSprite_Size24x24, recSingleSpriteSizeAndLink(a5)
    bra.opt  GoldenSilver_SetScaledSpritePose_ApplyTilePose
GoldenSilver_SetScaledSpritePose_UseFrameBand16To23:
    move.w  #SingleSprite_Size16x16, recSingleSpriteSizeAndLink(a5)
    bra.opt  GoldenSilver_SetScaledSpritePose_ApplyTilePose
GoldenSilver_SetScaledSpritePose_UseFrameBand24Plus:
    move.w  #SingleSprite_Size8x8, recSingleSpriteSizeAndLink(a5)
GoldenSilver_SetScaledSpritePose_ApplyTilePose:
    move.b  GoldenSilverPhaseBurst_PoseByteRow(pc, d0.w), d0
    add.w  d1, d0
    move.w  d0, recTileAttributes(a5)
    rts

/*
 * Indexed by D0.
 */
GoldenSilverPhaseBurst_PoseByteRow:
    .byte  0x00,0x10,0x20,0x30,0x40,0x50,0x60,0x70
    .byte  0x80,0x89,0x92,0x9B,0xA4,0xAD,0xB6,0xBF
    .byte  0xC8,0xCC,0xD0,0xD4,0xD8,0xDC,0xE0,0xE4
    .byte  0xE8,0xE9,0xEA,0xEB,0xEC,0xED,0xEE,0xEF

GoldenSilverPhaseBurst_CueEvery16Frames:
    move.w  SceneFrameCounter.w, d0
    andi.w  #0xf, d0
    bne.opt  GoldenSilverPhaseBurst_SpawnBoundaryFragmentOnOddFrames
    move.b  #0xbe, d0
    jsr  SoundCommandQueue_Enqueue.l
GoldenSilverPhaseBurst_SpawnBoundaryFragmentOnOddFrames:
    btst  #SceneFrame_ParityBit, SceneFrameCounter_LowByte.w
    beq.opt  GoldenSilverPhaseBurst_ReturnAfterBoundaryFragment
    jsr  FindFreeRecord_D400.l
    bne.opt  GoldenSilverPhaseBurst_ReturnAfterBoundaryFragment
    move.w  #ObjectSelector_GravityScriptAppearance, recType(a0)
    move.l  #AppearanceScriptStep_BurstPal0FlickerMediumTail, AppearanceRecord_ScriptCursor(a0)
    move.w  recScreenX(a5), recScreenX(a0)
    move.w  recScreenY(a5), recScreenY(a0)
    move.w  SceneFrameCounter.w, d0
    andi.w  #0xf, d0
    subq.w  #0x8, d0
    add.w  d0, recScreenX(a0)
    move.b  RandomState.w, d0
    andi.w  #0x7, d0
    subq.w  #0x4, d0
    move.w  d0, recMotionX(a0)
    move.w  #0x8000, recMotionXFraction(a0)
    move.b  RandomState_Byte1.w, d0
    andi.w  #0x3, d0
    subq.w  #0x4, d0
    move.w  d0, recMotionY(a0)
GoldenSilverPhaseBurst_ReturnAfterBoundaryFragment:
    rts
GoldenSilverPhaseBurst_PlaceTwoAnchorRecords:
    movea.w  #GoldenSilver_RightPlatform, a0
    move.w  #0x180, recScreenX(a0)
    bsr.opt  GoldenSilverPhaseBurst_InitializeAnchorRecord
    movea.w  #GoldenSilver_LeftPlatform, a0
    move.w  #0xc0, recScreenX(a0)
GoldenSilverPhaseBurst_InitializeAnchorRecord:
    move.w  #ObjectSelector_InactiveRecord, recType(a0)
    clr.w  recRenderState(a0)
    move.b  #(1<<CollisionList5Bit), recCollisionMembership(a0)
    move.b  #SolidFace_AllFacesFullResponse, recSolidSideMask(a0)
    move.l  #RecBounds(-16, 16, -128, 127), recSecondaryBoundsLocalTop(a0)
    move.w  #0x160, recScreenY(a0)
    rts
/* Initialize 32 WORDs; sweep shift subsequently writes the 33rd WORD at +$40,
 * which the last projection samples. The newly inserted head is duplicated. */
GoldenSilverPhaseBurst_ResetProjectionPhaseBuffer:
    movea.w  #GoldenSilver_ProjectionAngleHistory, a0
    move.w  #0x1f, d7
GoldenSilverPhaseBurst_ResetProjectionPhaseBufferLoop:
    move.w  #0x180, (a0)+
    dbra  d7, GoldenSilverPhaseBurst_ResetProjectionPhaseBufferLoop
    movea.w  #GoldenSilver_FirstProjection, a0
    movea.l  #GoldenSilverProjection_AppearanceRows, a1
    moveq  #0, d1
    moveq  #0, d2
    moveq  #7, d7
GoldenSilverPhaseBurst_InitializeNextProjectionRecord:
    move.w  #ObjectSelector_GoldenSilverProjection, recType(a0)
    move.w  #RecControl_RenderEnabled|1<<RecRenderPosition_SuppressShakeBit, recRenderState(a0)
    move.b  #(1<<CollisionList3Bit), recCollisionMembership(a0)
    move.l  #RecBounds(-4, 4, -4, 4), recSecondaryBoundsLocalTop(a0)
    move.w  #0x12, recDamage(a0)
    clr.b  recCollisionPolicy(a0)
    move.w  (a1)+, recTileAttributes(a0)
    move.w  (a1)+, recSingleSpriteSizeAndLink(a0)
    move.w  (a1)+, recSingleSpriteOffsets(a0)
    moveq  #5, d6
    movea.w  a0, a2
    adda.w  #GoldenSilverProjection_ProjectedCenterY, a2
GoldenSilverPhaseBurst_ClearProjectionHistoryLoop:
    move.l  d1, (a2)+
    dbra  d6, GoldenSilverPhaseBurst_ClearProjectionHistoryLoop
    addq.w  #0x8, d2
    move.w  d2, GoldenSilverProjection_ProjectionPhase(a0)
    lea.l  ObjectRecordSize(a0), a0
    dbra  d7, GoldenSilverPhaseBurst_InitializeNextProjectionRecord
    rts

/*
 * Indexed by nothing - walked as (a1) at $061C5E while stamping eight type
 * GoldenSilverProjection records from $FFFFCBC0.
 */
GoldenSilverProjection_AppearanceRows:
    SingleSpriteFrame 0x8569,0x0000,-4,-4
    SingleSpriteFrame 0x8569,0x0000,-4,-4
    SingleSpriteFrame 0x8569,0x0000,-4,-4
    SingleSpriteFrame 0x856E,0x0500,-8,-8
    SingleSpriteFrame 0x856E,0x0500,-8,-8
    SingleSpriteFrame 0x856E,0x0500,-8,-8
    SingleSpriteFrame 0x857B,0x0A00,-12,-12
    SingleSpriteFrame 0x857B,0x0A00,-12,-12

GoldenSilverPhaseBurst_ClearFlagByStep:
    clr.w  GoldenSilverDamageSatellite_MotionPhase(a5)
    movea.l  #GoldenSilverDamageSatellite_AttackBitByStep, a0
    move.w  GoldenSilverDamageSatellite_StepOffset(a5), d0
    move.w  (a0, d0.w), d0
    bclr  d0, GoldenSilver_PatternSelectionScratch.w
    bra.opt  GoldenSilverPhaseBurst_RestoreDamageSatellitePose
GoldenSilverPhaseBurst_SetPoseOnOddFrames:
    btst  #SceneFrame_ParityBit, SceneFrameCounter_LowByte.w
    beq.opt  GoldenSilverPhaseBurst_RestoreDamageSatellitePose
    move.w  #0x4B9|VDP_TilePriority, recTileAttributes(a5)
    move.w  #SingleSprite_Size24x24, recSingleSpriteSizeAndLink(a5)
    move.w  #SingleSprite_Center24x24, recSingleSpriteOffsets(a5)
    rts
GoldenSilverPhaseBurst_RestoreDamageSatellitePose:
    move.w  GsSat_SavedTileAttr(a5), recTileAttributes(a5)
    move.w  #SingleSprite_Size8x8, recSingleSpriteSizeAndLink(a5)
    move.w  #SingleSprite_Center8x8, recSingleSpriteOffsets(a5)
    rts
    .if GH_OPTIMIZE

/* Build-time pre-baked 240-tile (7,680-byte) scale series (widths 32..1).
 * Linked into existing pre-DPCM alignment slack right before 0x078000. */
    .section .rodata.golden_silver_scale_series,"a",@progbits
GoldenSilver_PrebakedScaleSeries:
    .incbin "../../../assets/generated/golden_silver_scale_series.bin"
    .endif
