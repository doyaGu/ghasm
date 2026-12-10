/* MODULE OWNERSHIP */
/* @module spaceflight_late_sequence_controller $05360A $055B4C */
/* @region m68k_code spaceflight_late_sequence_controller_entry $05360A $053614 */
/* @region pointer_table spaceflight_late_sequence_controller_phase_table $053614 $0536E4 */
/* @region m68k_code spaceflight_late_sequence_controller_formation_phases $0536E4 $053FF6 */
/* @region structured_data spaceflight_late_sequence_fade_rate_by_difficulty $053FF6 $053FFE */
/* @region m68k_code spaceflight_late_sequence_late_formation_phases $053FFE $0542AC */
/* @region structured_data spaceflight_late_sequence_plane_row_pointers $0542AC $0543AC */
/* @region m68k_code spaceflight_late_sequence_line_scroll_builder $0543AC $0544F0 */
/* @region structured_data spaceflight_late_sequence_frame_rows_by_counter $0544F0 $0545F0 */
/* @region m68k_code spaceflight_late_sequence_small_frame_loader $0545F0 $054624 */
/* @region structured_data spaceflight_late_sequence_small_frame_rows $054624 $054644 */
/* @region m68k_code spaceflight_late_sequence_formation_follower_builder $054644 $0546FA */
/* @region structured_data spaceflight_late_sequence_priority_bytes $0546FA $05470A */
/* @region m68k_code spaceflight_late_sequence_trail_leader_builder $05470A $054952 */
/* @region structured_data spaceflight_late_sequence_spawn_velocity_x $054952 $054972 */
/* @region m68k_code spaceflight_late_sequence_scripted_appearance_spawn_and_effects $054972 $054D68 */
/* @region pointer_table spaceflight_late_sequence_formation_angle_phase_table $054D68 $054D7C */
/* @region m68k_code spaceflight_late_sequence_formation_angle_phase_handlers $054D7C $05512C */
/* @region structured_data spaceflight_late_sequence_dim_palette_run $05512C $05513C */
/* @region m68k_code spaceflight_late_sequence_line_fade $05513C $0554B0 */
/* @region pointer_table spaceflight_late_sequence_trail_leader_lifecycle_phase_table $0554B0 $0554D0 */
/* @region m68k_code spaceflight_late_sequence_trail_leader_lifecycle $0554D0 $055716 */
/* @region structured_data spaceflight_late_sequence_trail_spawn_delay_by_difficulty $055716 $05571E */
/* @region m68k_code spaceflight_late_sequence_trail_swing $05571E $0559F6 */
/* @region structured_data spaceflight_late_sequence_debris_rise_speed_by_rank $0559F6 $055A1E */
/* @region m68k_code spaceflight_late_sequence_debris_follower_lifecycle $055A1E $055B4C */
/* @external AimAtRecordInA0 $056AC8 */
/* @external AppearanceScriptStep_SpaceflightLateSequenceController_02 $05639E */
/* @external AppearanceScriptStep_SpaceflightLateSequenceController_03 $056654 */
/* @external AppearanceScriptStep_SpaceflightLateSequenceController_01 $05666C */
/* @external AppearanceScript_BurstPal0 $05639C */
/* @external AppearanceScript_SparkPal0Fade $056450 */
/* @external AppearanceScript_ImpactFlashPal0 $0565D4 */
/* @external AwardScore $0035D6 */
/* @external BannerMessageLists $0398F0 */
/* @external SpaceflightLateSequence_Scale6000ResourceCommands $055B4C */
/* @external SpaceflightLateSequence_Scale8000ResourceCommands $055B56 */
/* @external SpaceflightLateSequence_VRAM8400ResourceCommands $055B60 */
/* @external CosineTable $0297FC */
/* @external FindFreeRecord_D400 $055FC0 */
/* @external ImmediateCommandInterpreter_Run $0022DE */
/* @external ScriptedAppearance_Update $0561F4 */
/* @external BouncingOrbAttack_ClearCameraLink_Update $056B2A */
/* @external SpaceflightLateSequence_StarfieldFrame $0E0AE0 */
/* @external TargetingMath_AimAtPlayerToAngle $04C11C */
/* @external OrbitingBank_AllocateFromFixedPool $04BF98 */
/* @external PaletteFade_SetTargetAndStep $00369E */
/* @external PaletteFade_Step $0036A4 */
/* @external PickTargetPlayerByFrameBit $029E9C */
/* @external PickTargetPlayerByVitality $02A038 */
/* @external Random_Next $003630 */
/* @external RequestSoundCAEveryEighthFrame $02A262 */
/* @external RetireNonmatchingRecordsInAllPools $02A0E0 */
/* @external TileResampler_BuildScaleSeries $020686 */
/* @external SineQuarterWave $055B6A */
/* @external SineTable $02977C */
/* @external SoundCommandQueue_Enqueue $003196 */
/* @external SpawnRecordFromD400AtOffset $056AF4 */
/* @external RandomOffsetEffectRecord_SpawnNearCurrentRecord $03D2F6 */
/* @external VdpDmaQueue_Append4x4Block $001AB0 */
/* END MODULE OWNERSHIP */
/*
 * Spaceflight late set piece. The stage installs the director at C980; it
 * builds fixed formation records from C9E0, then replaces them with a delayed
 * trail and a final priority mesh. Radial, descending and debris records own
 * their own update phases; ordinary formation members consume director poses.
 *
 * The director owns the 52-step scene script, five-step angle submachine,
 * line scroll, H-interrupt wedge, palette transitions and scale-series uploads.
 * Member handlers publish single-sprite descriptors, not mapping pointers.
 * The renderer consumes their priority buckets; the scheduler integrates
 * requested screen motion and clears records marked $1000 before publication.
 *
 * Formation +$48/+$4C are 16.16 radius/depth (projection reads integer words);
 * the trail leader reuses them as swing coordinates. Four shared 160-sample
 * histories hold integer X/Y, frame-byte offsets and priority/control bytes.
 * Constructors overwrite only their listed fields, not whole records.
 * The tile resampler uses $9800..$9A01 before trail ownership begins.
 */
    .section .rom.spaceflight_late_sequence_controller,"ax",@progbits
    .global SpaceflightLateSequenceController_Update
    .global SpaceflightLateSequenceFormationFollower_Update
    .global SpaceflightLateSequenceRadialTargetEffect_Update
    .global SpaceflightLateSequencePriorityFormationMember_Update
    .global SpaceflightLateSequenceDescendingFormationMember_Update
    .global SpaceflightLateSequenceTrailLeader_Update
    .global SpaceflightLateSequenceTrailFollower_Update
    .global SpaceflightLateSequenceRankDrivenDebrisSource_Update
    .global SpaceflightLateSequenceDebrisFollower_Update

    .extern AimAtRecordInA0
    .extern AppearanceScriptStep_SpaceflightLateSequenceController_02
    .extern AppearanceScriptStep_SpaceflightLateSequenceController_03
    .extern AppearanceScriptStep_SpaceflightLateSequenceController_01
    .extern AppearanceScript_BurstPal0
    .extern AppearanceScript_SparkPal0Fade
    .extern AppearanceScript_ImpactFlashPal0
    .extern AwardScore
    .extern BannerMessageLists
    .extern SpaceflightLateSequence_Scale6000ResourceCommands
    .extern SpaceflightLateSequence_Scale8000ResourceCommands
    .extern SpaceflightLateSequence_VRAM8400ResourceCommands
    .extern CosineTable
    .extern FindFreeRecord_D400
    .extern ImmediateCommandInterpreter_Run
    .extern ScriptedAppearance_Update
    .extern BouncingOrbAttack_ClearCameraLink_Update
    .extern SpaceflightLateSequence_StarfieldFrame
    .extern TargetingMath_AimAtPlayerToAngle
    .extern OrbitingBank_AllocateFromFixedPool
    .extern PaletteFade_SetTargetAndStep
    .extern PaletteFade_Step
    .extern PickTargetPlayerByFrameBit
    .extern PickTargetPlayerByVitality
    .extern Random_Next
    .extern RequestSoundCAEveryEighthFrame
    .extern RetireNonmatchingRecordsInAllPools
    .extern TileResampler_BuildScaleSeries
    .extern SineQuarterWave
    .extern SineTable
    .extern SoundCommandQueue_Enqueue
    .extern SpawnRecordFromD400AtOffset
    .extern RandomOffsetEffectRecord_SpawnNearCurrentRecord
    .extern VdpDmaQueue_Append4x4Block

    .include "../../gnu/shared_routines.inc"
#include "../../gnu/hardware/vdp.inc"
    .include "../../gnu/game_ram.inc"
    .include "../../gnu/objects/render_fields.inc"
#include "../../gnu/objects/collision_fields.inc"
    .include "../../gnu/objects/record_fields.inc"
    .include "../../gnu/objects/selectors.inc"

    .include "../../gnu/sprite_formats.inc"
    .include "../../gnu/tile_resampler.inc"
    .include "../../gnu/banner_modes.inc"
    .include "../../gnu/trig_wave.inc"
    .include "../../gnu/sound/sound_control.inc"
/* The director and its child records reuse the same 0x60-byte record union.
 * These aliases name only fields whose role is established by their readers
 * and writers; phase-specific words remain local to the routine that owns them. */
    .equ SpaceflightController_Phase, 0x04
    .equ SpaceflightController_PlaneOffsetA, 0x48
    .equ SpaceflightController_PlaneVelocity, 0x4C
    .equ SpaceflightController_PlaneOffsetB, 0x50
    .equ SpaceflightController_FormationAngle, 0x54
    .equ SpaceflightController_FormationOffset, 0x58
    .equ SpaceflightController_PhaseTimer, 0x5C
    .equ SpaceflightController_ResourceTimer, 0x48

    /* +$48 starts as a WORD resource delay; presentation replaces the full
     * LONG with plane offset A. +$5C is a phase union, not one timer:
     * countdown/shake writes retain +$5E; arc/descent writes replace it. */
    .equ SpaceflightController_Countdown, SpaceflightController_PhaseTimer
    .equ SpaceflightController_ShakeAmplitude, SpaceflightController_PhaseTimer
    .equ SpaceflightController_ArcTravel, SpaceflightController_PhaseTimer
    .equ SpaceflightController_DescentVelocity, SpaceflightController_PhaseTimer
    .equ SpaceflightController_FormationOffsetInteger, SpaceflightController_FormationOffset
    .equ SfCtrl_StarWedgePairsM1, SpaceflightController_PhaseTimer
    .equ SfCtrl_ClearFadeTimer, SpaceflightController_PhaseTimer
    .equ SpaceflightLateSequence_HIntStreamBase, 0x9600
    .equ SpaceflightLateSequence_HIntWedgeCenter, 0x96C0
    .equ SpaceflightLateSequence_HIntClearLongs, 128

    /* Byte offsets into the director's LONG-pointer table, not ordinal IDs. */
    .equ SfCtrl_Phase_InitRes, 0x00
    .equ SfCtrl_Phase_InitPres, 0x04
    .equ SfCtrl_Phase_WaitBanner, 0x08
    .equ SfCtrl_Phase_FadeInit, 0x0C
    .equ SfCtrl_Phase_AccelShake, 0x10
    .equ SfCtrl_Phase_ResumeShake, 0x14
    .equ SfCtrl_Phase_SelectPath, 0x18
    .equ SfCtrl_Phase_RaiseLeft, 0x1C
    .equ SfCtrl_Phase_RaiseRight, 0x20
    .equ SfCtrl_Phase_LowerLeft, 0x24
    .equ SfCtrl_Phase_LowerRight, 0x28
    .equ SfCtrl_Phase_WaitShake, 0x2C
    .equ SfCtrl_Phase_PauseRetarget, 0x30
    .equ SfCtrl_Phase_DriftPlayer, 0x34
    .equ SfCtrl_Phase_DescImpact, 0x38
    .equ SfCtrl_Phase_WaitImpact, 0x3C
    .equ SfCtrl_Phase_DriftTo, 0x40
    .equ SfCtrl_Phase_DropDebris, 0x44
    .equ SfCtrl_Phase_HoldDebris, 0x48
    .equ SfCtrl_Phase_DescRetire, 0x4C
    .equ SfCtrl_Phase_FadePal, 0x50
    .equ SfCtrl_Phase_WaitNext, 0x54
    .equ SfCtrl_Phase_AimPlayer, 0x58
    .equ SfCtrl_Phase_FadeRadial, 0x5C
    .equ SfCtrl_Phase_BeginRadial, 0x60
    .equ SfCtrl_Phase_SpawnRadial, 0x64
    .equ SfCtrl_Phase_EndRadial, 0x68
    .equ SfCtrl_Phase_FadeTrail, 0x6C
    .equ SfCtrl_Phase_BrightPal, 0x70
    .equ SfCtrl_Phase_WaitTrail, 0x74
    .equ SfCtrl_Phase_FadeRadial2, 0x78
    .equ SfCtrl_Phase_BeginRadial2, 0x7C
    .equ SfCtrl_Phase_SpawnRadial2, 0x80
    .equ SfCtrl_Phase_EndRadial2, 0x84
    .equ SfCtrl_Phase_FadeFinal, 0x88
    .equ SfCtrl_Phase_CueFinal, 0x8C
    .equ SfCtrl_Phase_EnterFinal, 0x90
    .equ SfCtrl_Phase_AdvFinal, 0x94
    .equ SfCtrl_Phase_SettleLead, 0x98
    .equ SfCtrl_Phase_WaitMesh, 0x9C
    .equ SfCtrl_Phase_RaiseMesh, 0xA0
    .equ SfCtrl_Phase_AdvMesh, 0xA4
    .equ SfCtrl_Phase_LowerMesh, 0xA8
    .equ SfCtrl_Phase_MeshDebris, 0xAC
    .equ SfCtrl_Phase_DefeatDebris, 0xB0
    .equ SfCtrl_Phase_RetireFinal, 0xB4
    .equ SfCtrl_Phase_DrainPal, 0xB8
    .equ SfCtrl_Phase_InitStars, 0xBC
    .equ SfCtrl_Phase_AnimStars, 0xC0
    .equ SfCtrl_Phase_FadeClear, 0xC4
    .equ SfCtrl_Phase_HoldClear, 0xC8
    .equ SfCtrl_Phase_ResetFinal, 0xCC

    .equ SpaceflightLeaderRecord, 0xC9E0
    .equ SpaceflightControllerRecord, 0xC980
    .equ SpaceflightLeaderMotionX, FixedRecordC9E0+0x18
    .equ SpaceflightLeaderMotionY, FixedRecordC9E0+0x1C
    .equ SpaceflightLeaderVitality, FixedRecordC9E0+0x24
    .equ SpaceflightLeaderCollisionPolicy, FixedRecordC9E0+0x23
    .equ SpaceflightLeaderScreenX, FixedRecordC9E0+0x10
    .equ SpaceflightLeaderScreenY, FixedRecordC9E0+0x14
    .equ SpaceflightLeaderPositionX, FixedRecordC9E0+0x48
    .equ SpaceflightLeaderPositionY, FixedRecordC9E0+0x4C
    .equ SpaceflightFormationRadiusFieldBase, 0xCA28
    .equ SpaceflightLeaderPositionXField, 0x48
    .equ SpaceflightLeaderPositionYField, 0x4C
    .equ SpaceflightFormationAnglePhase, SceneWorkspace8000+0x1010
    .equ SpaceflightLeanOffset, SceneWorkspace8000+0x1012
    .equ SpaceflightFlashTimer, SceneWorkspace8000+0x1014
    .equ SpaceflightFlashAttributes, SceneWorkspace8000+0x1016
    .equ SpaceflightAppearanceAttributesOr, SceneWorkspace8000+0x8A
    .equ SpaceflightControllerPhaseWord, FixedRecordC980+0x4
    .equ SfCtrl_FormOffsetInt, FixedRecordC980+0x58
    .equ SpaceflightLeaderSteeringLatch, SceneWorkspace8000+0x1018
    .equ SpaceflightFormationAngleSweepA, SceneWorkspace8000+0x101A
    .equ SpaceflightFormationAngleSweepB, SceneWorkspace8000+0x101C
    .equ SpaceflightFormationAnglePhaseFlags, SceneWorkspace8000+0x101E
    .equ SpaceflightEffectTimer, SceneWorkspace8000+0x1020
    .equ SpaceflightFormationSpawnToggle, SceneWorkspace8000+0x1024
    .equ SpaceflightPlaneScroll, SceneWorkspace8000+0x40
    /* Leader +$50 is the projection angle, fanned into member ranks. It is
     * NOT the later H-int wedge count at director +$5C. */
    .equ SpaceflightLeaderFormationAngle, FixedRecordC9E0+0x50
    .equ SpaceflightFormationMember8_ScreenX, FixedRecordC9E0+0x310
    .equ SpaceflightFormationMember8_ScreenY, FixedRecordC9E0+0x314
    .equ SpaceflightLeaderDisplayX, FixedRecordC9E0+0xA8
    .equ SpaceflightLeaderDisplayY, FixedRecordC9E0+0xAC
    .equ SpaceflightLeaderDisplayXFar, FixedRecordC9E0+0x108
    .equ SpaceflightLeaderDisplayYFar, FixedRecordC9E0+0x10C
    .equ SpaceflightRecord_MotionXFraction, recMotionX+0x2
    .equ SpaceflightRecord_MotionXLowByte, recMotionX+0x3
    .equ SpaceflightLineScrollEntryStride, 0x4

    /* Setup decodes 512 packed bytes at $9000, builds immediate commands at
     * $9200 and resamples through $9800..$9A01. Only after synchronous
     * uploads finish does the trail own $9800..$9C5F. */
    .equ SpaceflightLateSequence_ResamplerCommands, 0x9200
    .equ SpaceflightLateSequence_FormationVramBase, 0x6000
    .equ SfLate_SmallFormVram, 0x8000
    .equ SpaceflightLateSequence_FormationWidthStep, 0x1
    .equ SfLate_SmallWidthStep, 0x9
    .equ SpaceflightLateSequence_DecodedTiles, 0x9000
    .equ SpaceflightFormation_TrailScreenXBuffer, 0x9800
    .equ SpaceflightFormation_TrailScreenYBuffer, 0x9940
    .equ SpaceflightFormation_TrailFrameCursorBuffer, 0x9A80
    .equ SpaceflightFormation_TrailPriorityBuffer, 0x9BC0
    .equ SpaceflightFormation_TrailSamples, 160
    .equ SpaceflightFormation_TrailWordBytes, 320
    .equ SpaceflightFormation_TrailInitializeLongs, 256
    .equ SpaceflightFormation_FrameBytes, 8
    .equ SpaceflightFormation_Radius, 0x48
    .equ SpaceflightFormation_Depth, 0x4C
    .equ SpaceflightFormation_InitialRecords, 8
    .equ SpaceflightFormation_PriorityRecords, 15
    .equ SpaceflightFormation_TrailFollowers, 10

    /* The final formation writes the phase-specific +$48/+4C union of
     * follower records directly.  In the ordinary 0428 projection these
     * words are radius/depth; the late leader-mesh pass feeds the same words
     * with the next projected anchor before the child handler consumes them.
     * Keep the record slot visible in the name instead of presenting these
     * addresses as unrelated globals. */
    .equ SpaceflightFormationMember3_FormationRadius, FixedRecordC9E0+0x168
    .equ SpaceflightFormationMember3_FormationDepth, FixedRecordC9E0+0x16C
    .equ SpaceflightFormationMember1_FormationAngle, FixedRecordC9E0+0xB0
    .equ SpaceflightFormationMember2_FormationAngle, FixedRecordC9E0+0x110
    .equ SpaceflightFormationMember3_FormationAngle, FixedRecordC9E0+0x170
    .equ SpaceflightFormationMember4_FormationAngle, FixedRecordC9E0+0x1D0
    .equ SpaceflightFormationMember5_FormationAngle, FixedRecordC9E0+0x230
    .equ SpaceflightFormationMember4_FormationRadius, FixedRecordC9E0+0x1C8
    .equ SpaceflightFormationMember4_FormationDepth, FixedRecordC9E0+0x1CC
    .equ SpaceflightFormationMember5_FormationRadius, FixedRecordC9E0+0x228
    .equ SpaceflightFormationMember5_FormationDepth, FixedRecordC9E0+0x22C
    .equ SpaceflightFormationMember6_FormationRadius, FixedRecordC9E0+0x288
    .equ SpaceflightFormationMember6_FormationDepth, FixedRecordC9E0+0x28C
    .equ SpaceflightFormationMember6_FormationAngle, FixedRecordC9E0+0x290
    .equ SpaceflightFormationMember7_FormationAngle, FixedRecordC9E0+0x2F0
    .equ SpaceflightFormationMember8_FormationAngle, FixedRecordC9E0+0x350
    .equ SpaceflightFormationMember7_FormationRadius, FixedRecordC9E0+0x2E8
    .equ SpaceflightFormationMember7_FormationDepth, FixedRecordC9E0+0x2EC
    .equ SpaceflightFormationMember8_FormationRadius, FixedRecordC9E0+0x348
    .equ SpaceflightFormationMember8_FormationDepth, FixedRecordC9E0+0x34C
    .equ SpaceflightFormationMember9_FormationRadius, FixedRecordC9E0+0x3A8
    .equ SpaceflightFormationMember9_FormationDepth, FixedRecordC9E0+0x3AC
    .equ SpaceflightFormationMember9_FormationAngle, FixedRecordC9E0+0x3B0
    .equ SpaceflightFormationMember10_FormationAngle, FixedRecordC9E0+0x410
    .equ SpaceflightFormationMember11_FormationAngle, ObjectPoolCE00Start+0x50
    .equ SpaceflightFormationMember10_FormationRadius, FixedRecordC9E0+0x408
    .equ SpaceflightFormationMember10_FormationDepth, FixedRecordC9E0+0x40C
    .equ SpaceflightFormationMember11_FormationRadius, ObjectPoolCE00Start+0x48
    .equ SpaceflightFormationMember11_FormationDepth, ObjectPoolCE00Start+0x4C
    .equ SpaceflightFormationMember12_FormationRadius, ObjectPoolCE00Start+0xA8
    .equ SpaceflightFormationMember12_FormationDepth, ObjectPoolCE00Start+0xAC
    .equ SpaceflightFormationMember12_FormationAngle, ObjectPoolCE00Start+0xB0
    .equ SpaceflightFormationMember13_FormationAngle, ObjectPoolCE00Start+0x110
    .equ SpaceflightFormationMember14_FormationAngle, ObjectPoolCE00Start+0x170
    .equ SpaceflightFormationMember13_FormationRadius, ObjectPoolCE00Start+0x108
    .equ SpaceflightFormationMember13_FormationDepth, ObjectPoolCE00Start+0x10C
    .equ SpaceflightFormationMember14_FormationRadius, ObjectPoolCE00Start+0x168
    .equ SpaceflightFormationMember14_FormationDepth, ObjectPoolCE00Start+0x16C

    .equ SpaceflightFormationAngleTarget0, SceneWorkspace8000+0x1000
    .equ SpaceflightFormationAngleTarget1, SceneWorkspace8000+0x1002
    .equ SpaceflightFormationAngleTarget2, SceneWorkspace8000+0x1004
    .equ SpaceflightFormationAngleTarget3, SceneWorkspace8000+0x1006
    .equ SpaceflightFormationAngleTarget4, SceneWorkspace8000+0x1008
    .equ SpaceflightFormationAngleTarget5, SceneWorkspace8000+0x100A
    .equ SpaceflightFormationAngleTarget6, SceneWorkspace8000+0x100C
    .equ SpaceflightFormationAngleTarget7, SceneWorkspace8000+0x100E

    .equ SfFollow_RoleFlags, 0x06
    .equ SfFollow_RecordFlags, 0x07
    .equ SfFollow_Angle, 0x50
    .equ SfFollow_Radius, 0x48
    .equ SfFollow_Depth, 0x4C
    .equ SpaceflightRecord_FormationAngle, 0x50
    .equ SfRadial_Phase, 0x04
    .equ SfRadial_Phase_Track, 0x00
    .equ SfRadial_Phase_Retire, 0x04
    .equ SfRadial_Angle, 0x50
    .equ SfRadial_Radius, 0x48
    .equ SfRadial_Depth, 0x4C
    .equ SfRadial_RetireTimer, 0x5C
    .equ SfPrioMem_RoleFlags, 0x06
    .equ SfPrioMem_RecordFlags, 0x07
    .equ SfPrioMem_Angle, 0x50
    .equ SfDescMem_Phase, 0x04
    .equ SfDescMem_Phase_Descend, 0x00
    .equ SfDescMem_Phase_WaitLaunch, 0x04
    .equ SfDescMem_Angle, 0x50
    .equ SfDescMem_Radius, 0x48
    .equ SfDescMem_Depth, 0x4C
    .equ SfDescMem_LaunchTimer, 0x5C

    .equ SpaceflightPriorityRecordTail, 0xCC80
    .equ SpaceflightPriorityRecordLast, 0xCCE0

    .equ SfGravApp_Script, 0x48
    .equ SfScriptApp_Script, 0x48
    .equ SfPrioCopy_AnimTimer, 0x48
    .equ SfPrioCopy_AnimRow, 0x4A
    .equ SfRankDebris_Phase, 0x04
    .equ SfRankDebris_Phase_Init, 0x00
    .equ SfRankDebris_Phase_Emit, 0x04

    .equ SfTrailLead_Phase, 0x04
    .equ SfTrailLead_Phase_Init, 0x00
    .equ SfTrailLead_Phase_Swing, 0x04
    .equ SfTrailLead_Phase_Lower, 0x08
    .equ SfTrailLead_Phase_WaitPar, 0x0C
    .equ SfTrailLead_Phase_Raise, 0x10
    .equ SfTrailLead_Phase_WaitTurn, 0x14
    .equ SfTrailLead_Phase_Shake, 0x18
    .equ SfTrailLead_Phase_Fade, 0x1C
    .equ SfTrailLead_OffsetX, 0x48
    .equ SfTrailLead_OffsetY, 0x4C
    .equ SfTrailLead_AnimAngle, 0x50
    .equ SfTrailLead_AnimPhase, 0x52
    .equ SfTrailLead_AnimVariant, 0x5A
    .equ SfTrailLead_PhaseTimer, 0x5C
    .equ SfTrailLead_SpawnCD, 0x5E
    .equ SfTrailLead_SwingX, SfTrailLead_OffsetX
    .equ SfTrailLead_SwingY, SfTrailLead_OffsetY
    .equ SfTrailLead_TrailAngle, SfTrailLead_AnimAngle
    .equ SfTrailLead_MotionParity, SfTrailLead_AnimVariant
    .equ SfTrailLead_FollowerCD, SfTrailLead_SpawnCD
    .equ SfTrailLead_MotionXFrac, SpaceflightRecord_MotionXFraction
    .equ SfTrailLead_MotionXLow, SpaceflightRecord_MotionXLowByte
    .equ SfTrailFol_Phase, 0x04
    .equ SfTrailFol_TrailIndex, 0x5C
    .equ SfTrailFol_Phase_Init, 0x00
    .equ SfTrailFol_Phase_Active, 0x04
    .equ SfTrailFol_SampleOffset, SfTrailFol_TrailIndex
    .equ SfTrailPrio_CollBit, 0x0
    .equ SfTrailPrio_RetireBit, 0x1
    .equ SfForm_LeaderRecLimit, 0xCC20
    .equ SfDebrisFol_Phase, 0x04
    .equ SfDebrisFol_Phase_Init, 0x00
    .equ SfDebrisFol_Phase_Fly, 0x04
    .equ SfDebrisFol_DefeatSel, ObjectSelector_ScriptedAppearance
    .equ SfDebrisFol_DefeatScript, AppearanceScript_BurstPal0
    .equ SfDebrisFol_RetireY, 0x0148
    .equ SfDebrisFol_AimShift, 0x03
    .equ SfDebrisFol_FrameBit, 0x01
    .equ SfDebrisFol_FlipMask, 0x000C
    .equ SfDebrisFol_RetireVelY, -0x20000
    .equ SfRankDebris_AccelX, 0x48
    .equ SfRankDebris_AccelY, 0x4C
    .equ SfRankDebris_FrameOffset, 0x52
    .equ SfRankDebris_PaletteVar, 0x4E
    /* SpaceflightFormationAnglePhaseFlags byte bits:
     * bit 0: reset SweepA/SweepB pair on InitTargets (bclr)
     * bit 1: skip Member 8 +$70 angle offset
     * bit 7: project Members 6/7 from SweepA/SweepB & enable aux flash copies */
    .equ SfAngle_ResetSweepPairBit, 0
    .equ SfAngle_SkipM8OffsetBit, 1
    .equ SfAngle_SweepActiveBit, 7
    .equ SfAngle_SweepAndSkipM8, (1<<SfAngle_SweepActiveBit)|(1<<SfAngle_SkipM8OffsetBit)
    .equ SfAnglePhase_SweepA, 0x04
    .equ SfSpawn_ToggleMask, 0x01
    /* RoleFlags (+$06) / RecordFlags (+$07 low byte): 0=follower, bit0=leader, bit1=aux. */
    .equ SfRole_Follower, 0x00
    .equ SfRole_LeaderBit, 0
    .equ SfRole_AuxBit, 1
    .equ SfRole_Leader, 1<<SfRole_LeaderBit
    .equ SfRole_Aux, 1<<SfRole_AuxBit
    /* Trail leader MotionXLowByte bit 0: set when reversing/swinging right. */
    .equ SfTrail_SwingRightBit, 0
    /* High-byte bit 7 of 16.16 PlaneOffsetA (sign bit); bit 2 of ShakeAmplitude (+$4A) toggles velocity sign. */
    .equ SfPlane_SignByteBit, 7
    .equ SfShake_SignToggleBit, 2
/* @input A5.l fixed director at C980; phase is a four-byte table offset 00..CC
 * @trash A0 A1 A2 A3 A4 A5 A6 D0 D1 D2 D3 D4 D5 D6 D7
 * @effect Owns fixed formation slots, shared angle/trail/raster workspaces,
 *         line-scroll rows, palette shadows/effect parameters, banner/boss HUD,
 *         sound and reverse DMA queues, score/retirement and stage-clear state.
 *         Resource setup decodes tiles and synchronously uploads VRAM; ordinary
 *         formation scrolling only queues DMA. Final phases install H-int data.
 * @note Phase-dependent register outputs and CCR/X are unspecified; stack is
 *       balanced. Pool and command/resampler scratch must be resident;
 *       allocation failure is nonblocking. WORD countdowns retain low halves.
 */
SpaceflightLateSequenceController_Update:
    movea.w  SpaceflightController_Phase(a5), a0
    movea.l  SpaceflightLateSequence_ControllerPhaseTable(pc, a0.w), a0
    jmp  (a0)

SpaceflightLateSequence_ControllerPhaseTable:
    .4byte  SpaceflightFormation_InitializeResources /* phase $00 */
    .4byte  SpaceflightFormation_InitializePresentation /* phase $04 */
    .4byte  SpaceflightFormation_WaitForBanner /* phase $08 */
    .4byte  SpaceflightFormation_FadeAndAnimate /* phase $0C */
    .4byte  SpaceflightFormation_AccelerateAndShake /* phase $10 */
    .4byte  SpaceflightFormation_ResumeAfterShake /* phase $14 */
    .4byte  SpaceflightFormation_SelectPath /* phase $18 */
    .4byte  SpaceflightFormation_RaiseLeftArc /* phase $1C */
    .4byte  SpaceflightFormation_RaiseRightArc /* phase $20 */
    .4byte  SpaceflightFormation_LowerLeftArc /* phase $24 */
    .4byte  SpaceflightFormation_LowerRightArc /* phase $28 */
    .4byte  SpaceflightFormation_WaitAfterShake /* phase $2C */
    .4byte  SpaceflightFormation_PauseBeforeRetarget /* phase $30 */
    .4byte  SpaceflightFormation_DriftTowardPlayer /* phase $34 */
    .4byte  SpaceflightFormation_DescendToImpact /* phase $38 */
    .4byte  SpaceflightFormation_WaitAfterImpact /* phase $3C */
    .4byte  SpaceflightFormation_DriftToPlayer /* phase $40 */
    .4byte  SpaceflightFormation_DropAndSpawnDebris /* phase $44 */
    .4byte  SpaceflightFormation_HoldAndSpawnDebris /* phase $48 */
    .4byte  SpaceflightFormation_DescendAndRetire /* phase $4C */
    .4byte  SpaceflightFormation_FadePalette /* phase $50 */
    .4byte  SpaceflightFormation_WaitForNextPattern /* phase $54 */
    .4byte  SpaceflightFormation_AimAtPlayer /* phase $58 */
    .4byte  SpaceflightFormation_FadeAndAnimate /* phase $5C */
    .4byte  SpaceflightFormation_BeginRadialTargetEffectWave /* phase $60 */
    .4byte  SpaceflightFormation_SpawnRadialTargetEffectWave /* phase $64 */
    .4byte  SpaceflightFormation_EndRadialTargetEffectWave /* phase $68 */
    .4byte  SpaceflightFormation_FadeAndAnimate /* phase $6C */
    .4byte  SpaceflightFormation_LoadBrightPalette /* phase $70 */
    .4byte  SpaceflightFormation_WaitForTrailLeader /* phase $74 */
    .4byte  SpaceflightFormation_FadeAndAnimate /* phase $78 */
    .4byte  SpaceflightFormation_BeginRadialTargetEffectWave /* phase $7C */
    .4byte  SpaceflightFormation_SpawnRadialTargetEffectWave /* phase $80 */
    .4byte  SpaceflightFormation_EndRadialTargetEffectWave /* phase $84 */
    .4byte  SpaceflightFormation_FadeAndAnimate /* phase $88 */
    .4byte  SpaceflightFormation_PlayFinalCue /* phase $8C */
    .4byte  SpaceflightFormation_AnimateFinalFormation /* phase $90 */
    .4byte  SpaceflightFormation_AccelerateFinalFormation /* phase $94 */
    .4byte  SpaceflightFormation_SettleLeader /* phase $98 */
    .4byte  SpaceflightFormation_WaitForMeshCycle /* phase $9C */
    .4byte  SpaceflightFormation_RaiseMeshProjectionAngle /* phase $A0 */
    .4byte  SpaceflightFormation_AdvanceMeshTargetSweep /* phase $A4 */
    .4byte  SpaceflightFormation_LowerMeshProjectionAngle /* phase $A8 */
    .4byte  SpaceflightFormation_SpawnRankDrivenDebrisSource /* phase $AC */
    .4byte  SpaceflightFormation_SpawnGravityScriptAppearanceAlternate /* phase $B0 */
    .4byte  SpaceflightFormation_FadeAndRetireRecords /* phase $B4 */
    .4byte  SpaceflightFormation_DrainPaletteFade /* phase $B8 */
    .4byte  SpaceflightFormation_RepositionAndInstallStarfield /* phase $BC */
    .4byte  SpaceflightFormation_AnimateStarfield /* phase $C0 */
    .4byte  SpaceflightFormation_RequestStageClearAfterFade /* phase $C4 */
    .4byte  SpaceflightFormation_ContinuePlaneScroll /* phase $C8 */
    .4byte  SpaceflightFormation_ResetFinalFormation /* phase $CC */

/*
 * Spaceflight_LoadLateSequence installs selector $041C at $C980.  This
 * entry waits for the immediate command interpreter, builds the two RAM
 * scale series plus VRAM $8400 tiles, then retires stale pool records before
 * the formation phases create their fixed $C9E0/$C9E0+ records.
 */
SpaceflightFormation_InitializeResources:
    bclr  #SceneScroll_ExternalHorizontalBufferBit, PlaneB_ScrollControlFlags.w
    clr.w  ScreenShakeXCountdown.w
    bsr.w  SpaceflightLateSequence_ClearLineScrollBuffer
    clr.b  VdpRegisterCache_ScrollModeValue.w
    tst.w  CommandInterpreterControl.w
    bne.opt  SpaceflightFormation_WaitForResourceInterpreter
    addq.w  #0x4, SpaceflightController_Phase(a5)
    move.w  #0x100, SpaceflightController_ResourceTimer(a5)
    move.w  #PaletteEffect_AllLines, PaletteEffectLineMask.w
    bsr.w  SpaceflightLateSequence_UploadTilesAndBuildScaleTables
    movea.w  #SpaceflightLeaderRecord, a0
    clr.w  d0
    clr.w  d1
    jsr  RetireNonmatchingRecordsInAllPools.l
SpaceflightFormation_WaitForResourceInterpreter:
    rts
SpaceflightFormation_InitializePresentation:
    /* Zero still waits. Waiting flickers palette entries only: no row DMA,
     * spiral update or appearance publication until the delay turns negative. */
    subq.w  #0x1, SpaceflightController_ResourceTimer(a5)
    bpl.w  SpaceflightFormation_RunPlaneScroll
    addq.w  #0x4, SpaceflightController_Phase(a5)
    bset  #SceneScroll_ExternalHorizontalBufferBit, PlaneB_ScrollControlFlags.w
    move.b  #VDP_HScroll_PerLine+VDP_VScroll_WholePlane, VdpRegisterCache_ScrollModeValue.w
    move.w  #VDP_TilePriority, SpaceflightAppearanceAttributesOr.w
    clr.w  SpaceflightFlashTimer.w
    moveq  #0, d0
    move.l  d0, SpaceflightController_PlaneOffsetA(a5)
    move.l  d0, SpaceflightController_PlaneVelocity(a5)
    move.l  d0, SpaceflightController_PlaneOffsetB(a5)
    move.w  #0x400, SpaceflightController_FormationAngle(a5)
    move.l  d0, SpaceflightController_FormationOffset(a5)
    move.w  #BannerMode_WarningBegin, BannerMode.w
    move.l  #BannerMessageLists+0x1E8, BannerMessageListCursor.w
    bsr.w  SpaceflightLateSequence_BuildFormationFollowerRecords
SpaceflightFormation_WaitForBanner:
    tst.w  BannerMode.w
    bne.opt  SpaceflightFormation_AnimateBannerFrame
    addq.w  #0x4, SpaceflightController_Phase(a5)
    move.w  #0x40, SpaceflightController_Countdown(a5)
SpaceflightFormation_AnimateBannerFrame:
    bsr.w  SpaceflightLateSequence_LoadFrameFromScriptSteps
SpaceflightFormation_UpdateFormation:
    bsr.w  SpaceflightLateSequence_ScrollPlanesByVelocity
    bra.w  SpaceflightLateSequence_PlaceRecordsOnSpiral
SpaceflightFormation_FadeAndAnimate:
    /* Fade uses the old countdown. Expiry advances without republishing the
     * director sprite, but still scrolls the planes and poses the members. */
    bsr.w  SpaceflightLateSequence_FadeAllLinesFromTimer
    subq.w  #0x1, SpaceflightController_Countdown(a5)
    bpl.opt  SpaceflightFormation_AnimateBannerFrame
    addq.w  #0x4, SpaceflightController_Phase(a5)
    clr.w  recRenderState(a5)
    bra.opt  SpaceflightFormation_UpdateFormation
SpaceflightFormation_AccelerateAndShake:
    cmpi.l  #0x3000, SpaceflightController_PlaneVelocity(a5)
    bpl.opt  SpaceflightFormation_CheckShakeThreshold
    addi.l  #0x400, SpaceflightController_PlaneVelocity(a5)
SpaceflightFormation_CheckShakeThreshold:
    cmpi.w  #0xc00, SpaceflightController_FormationAngle(a5)
    bmi.opt  SpaceflightFormation_UpdateFormationAfterShake
    addq.w  #0x4, SpaceflightController_Phase(a5)
    move.w  #0xc00, SpaceflightController_FormationAngle(a5)
    bsr.w  SpaceflightLateSequence_StartPlaneShakeWithSoundD1
    bra.opt  SpaceflightFormation_UpdateFormationAfterShake
SpaceflightFormation_CheckDefeatScore:
    bsr.w  SpaceflightLateSequence_AwardInitialFormationDefeat
SpaceflightFormation_UpdateFormationAfterShake:
    bsr.w  SpaceflightLateSequence_ScrollPlanesByVelocity
    bra.w  SpaceflightLateSequence_PlaceRecordsOnSpiral
SpaceflightFormation_ResumeAfterShake:
    bsr.w  SpaceflightLateSequence_StepPlaneShake
    bne.opt  SpaceflightFormation_UpdateFormationAfterShake
    move.w  #SfCtrl_Phase_PauseRetarget, SpaceflightController_Phase(a5)
    move.w  #0x80, SpaceflightController_Countdown(a5)
    move.w  #BannerMode_BossBarBegin, BannerMode.w
    move.w  #SpaceflightLeaderRecord, BannerBossRecord.w
    move.w  #0xa30, SpaceflightLeaderVitality.w
    bra.opt  SpaceflightFormation_UpdateFormationAfterShake
SpaceflightFormation_SelectPath:
    movea.w  #SpaceflightLeaderRecord, a0
    cmpi.w  #0x76c, recVitality(a0)
    bpl.opt  SpaceflightFormation_LeaderReadyForMovement
    cmpi.w  #0x320, recVitality(a0)
    bmi.opt  SpaceflightFormation_SelectPlayerTrackingPath
    move.w  RandomState.w, d0
    andi.w  #0x7, d0
    beq.opt  SpaceflightFormation_LeaderReadyForMovement
SpaceflightFormation_SelectPlayerTrackingPath:
    move.w  #SfCtrl_Phase_DriftPlayer, SpaceflightController_Phase(a5)
    bra.opt  SpaceflightFormation_CheckDefeatScore
SpaceflightFormation_LeaderReadyForMovement:
SpaceflightFormation_SelectArcByLeaderScreenX:
    clr.l  SpaceflightController_ArcTravel(a5)
    cmpi.w  #0x120, recScreenX(a0)
    bpl.opt  SpaceflightFormation_ChooseRightwardPath
    move.w  #SfCtrl_Phase_LowerLeft, SpaceflightController_Phase(a5)
    move.l  #0x400, SpaceflightController_PlaneVelocity(a5)
    bra.opt  SpaceflightFormation_CheckDefeatScore
SpaceflightFormation_ChooseRightwardPath:
SpaceflightFormation_SelectRightwardArc:
    addq.w  #0x4, SpaceflightController_Phase(a5)
    move.l  #-0x400, SpaceflightController_PlaneVelocity(a5)
    bra.w  SpaceflightFormation_CheckDefeatScore
SpaceflightFormation_RaiseLeftArc:
    /* Raise/lower arc pairs share travel, velocity and depth. Hard/Expert
     * random switches preserve all three. Accumulate travel BEFORE the common
     * scroll clamp; a triggered shake skips that frame's hazard/accumulation. */
    cmpi.w  #0x60, SpaceflightController_FormationOffsetInteger(a5)
    bpl.opt  SpaceflightFormation_UpdateArcMotion
    addq.w  #0x1, SpaceflightController_FormationOffsetInteger(a5)
    bra.opt  SpaceflightFormation_UpdateArcMotion
SpaceflightFormation_RaiseRightArc:
    cmpi.w  #0x30, SpaceflightController_FormationOffsetInteger(a5)
    bpl.opt  SpaceflightFormation_ReverseArcOffset
    addq.w  #0x1, SpaceflightController_FormationOffsetInteger(a5)
    bra.opt  SpaceflightFormation_UpdateArcMotion
SpaceflightFormation_ReverseArcOffset:
    subq.w  #0x1, SpaceflightController_FormationOffsetInteger(a5)
SpaceflightFormation_UpdateArcMotion:
    cmpi.l  #-0x2000, SpaceflightController_PlaneVelocity(a5)
    bmi.opt  SpaceflightFormation_CheckArcRandomization
    subi.l  #0x400, SpaceflightController_PlaneVelocity(a5)
SpaceflightFormation_CheckArcRandomization:
    cmpi.w  #Difficulty_Hard, DifficultySetting.w
    bmi.opt  SpaceflightFormation_CheckArcHazardSpawnTimer
    cmpi.l  #-0x80000, SpaceflightController_ArcTravel(a5)
    bmi.opt  SpaceflightFormation_CheckArcHazardSpawnTimer
    tst.b  RandomState_Byte1.w
    bpl.opt  SpaceflightFormation_CheckArcHazardSpawnTimer
    cmpi.w  #SfCtrl_Phase_RaiseLeft, SpaceflightController_Phase(a5)
    beq.opt  SpaceflightFormation_AdvanceRandomizedArcPhase
    subq.w  #0x8, SpaceflightController_Phase(a5)
SpaceflightFormation_AdvanceRandomizedArcPhase:
    addq.w  #0x4, SpaceflightController_Phase(a5)
SpaceflightFormation_CheckArcHazardSpawnTimer:
    cmpi.l  #-0x200000, SpaceflightController_ArcTravel(a5)
    bpl.opt  SpaceflightFormation_SpawnArcHazard
    clr.l  SpaceflightController_ArcTravel(a5)
    cmpi.l  #-0x5800, SpaceflightController_PlaneVelocity(a5)
    bpl.opt  SpaceflightFormation_ContinueArcMotion
    btst  #0x0, RandomState_Byte1.w
    bne.opt  SpaceflightFormation_ContinueArcMotion
SpaceflightFormation_TriggerArcShake:
    move.w  #SfCtrl_Phase_WaitShake, SpaceflightController_Phase(a5)
    bsr.w  SpaceflightLateSequence_StartPlaneShakeWithSoundD1
    bra.w  SpaceflightFormation_CheckDefeatScore
SpaceflightFormation_ContinueArcMotion:
    subi.l  #0x800, SpaceflightController_PlaneVelocity(a5)
SpaceflightFormation_SpawnArcHazard:
    bsr.w  SpaceflightLateSequence_SpawnDescendingFormationMemberAboveEasy
    move.l  SpaceflightController_PlaneVelocity(a5), d0
    add.l  d0, SpaceflightController_ArcTravel(a5)
    bra.w  SpaceflightFormation_CheckDefeatScore
SpaceflightFormation_LowerLeftArc:
    cmpi.w  #0x60, SpaceflightController_FormationOffsetInteger(a5)
    bpl.opt  SpaceflightFormation_UpdateLowerArcMotion
    addq.w  #0x1, SpaceflightController_FormationOffsetInteger(a5)
    bra.opt  SpaceflightFormation_UpdateLowerArcMotion
SpaceflightFormation_LowerRightArc:
    cmpi.w  #0x30, SpaceflightController_FormationOffsetInteger(a5)
    bpl.opt  SpaceflightFormation_ReverseLowerArcOffset
    addq.w  #0x1, SpaceflightController_FormationOffsetInteger(a5)
    bra.opt  SpaceflightFormation_UpdateLowerArcMotion
SpaceflightFormation_ReverseLowerArcOffset:
    subq.w  #0x1, SpaceflightController_FormationOffsetInteger(a5)
SpaceflightFormation_UpdateLowerArcMotion:
    cmpi.l  #0x2000, SpaceflightController_PlaneVelocity(a5)
    bpl.opt  SpaceflightFormation_CheckLowerArcRandomization
    addi.l  #0x400, SpaceflightController_PlaneVelocity(a5)
SpaceflightFormation_CheckLowerArcRandomization:
    cmpi.w  #Difficulty_Hard, DifficultySetting.w
    bmi.opt  SpaceflightFormation_CheckLowerArcHazardSpawnTimer
    cmpi.l  #0x80000, SpaceflightController_ArcTravel(a5)
    bpl.opt  SpaceflightFormation_CheckLowerArcHazardSpawnTimer
    tst.b  RandomState_Byte1.w
    bpl.opt  SpaceflightFormation_CheckLowerArcHazardSpawnTimer
    cmpi.w  #SfCtrl_Phase_LowerLeft, SpaceflightController_Phase(a5)
    beq.opt  SpaceflightFormation_AdvanceRandomizedLowerArcPhase
    subq.w  #0x8, SpaceflightController_Phase(a5)
SpaceflightFormation_AdvanceRandomizedLowerArcPhase:
    addq.w  #0x4, SpaceflightController_Phase(a5)
SpaceflightFormation_CheckLowerArcHazardSpawnTimer:
    cmpi.l  #0x200000, SpaceflightController_ArcTravel(a5)
    bmi.opt  SpaceflightFormation_SpawnArcHazard
    clr.l  SpaceflightController_ArcTravel(a5)
    cmpi.l  #0x5800, SpaceflightController_PlaneVelocity(a5)
    bmi.opt  SpaceflightFormation_AdvanceLowerArcVelocity
    btst  #0x0, RandomState_Byte1.w
    beq.w  SpaceflightFormation_TriggerArcShake
SpaceflightFormation_AdvanceLowerArcVelocity:
    addi.l  #0x800, SpaceflightController_PlaneVelocity(a5)
    bra.w  SpaceflightFormation_SpawnArcHazard
SpaceflightFormation_WaitAfterShake:
    bsr.w  SpaceflightLateSequence_StepPlaneShake
    bne.w  SpaceflightFormation_CheckDefeatScore
    addq.w  #0x4, SpaceflightController_Phase(a5)
    move.w  #0x40, SpaceflightController_Countdown(a5)
    bra.w  SpaceflightFormation_CheckDefeatScore
SpaceflightFormation_PauseBeforeRetarget:
    subq.w  #0x1, SpaceflightController_Countdown(a5)
    bpl.w  SpaceflightFormation_CheckDefeatScore
    move.w  #SfCtrl_Phase_AimPlayer, SpaceflightController_Phase(a5)
    move.w  #0xc0, SpaceflightController_Countdown(a5)
    bra.w  SpaceflightFormation_CheckDefeatScore
SpaceflightFormation_DriftTowardPlayer:
    bsr.w  SpaceflightLateSequence_SpawnDescendingFormationMemberWhenAdvanced
    bsr.opt  SpaceflightLateSequence_DriftUpAndAdvanceWhenPlayerNear
    bra.w  SpaceflightFormation_CheckDefeatScore

/* Oscillate the 16.16 depth between the -$30/-$20 bands. Frame bit 5 chooses
 * the drift half; Hard/Expert additionally allow a proximity test in the
 * returning half. Random low five bits zero bypass distance, not difficulty.
 * Distance is wrapped WORD subtraction/negation, not a widened ABS. */
SpaceflightLateSequence_DriftUpAndAdvanceWhenPlayerNear:
    bsr.opt  SpaceflightLateSequence_SteerTowardsTargetX
    tst.w  SpaceflightController_FormationOffsetInteger(a5)
    bpl.opt  SpaceflightFormation_DriftFormationOffset
    btst  #SceneFrame_32FrameToggleBit, SceneFrameCounter_LowByte.w
    bne.opt  SpaceflightFormation_ClampFormationOffset
    cmpi.w  #0xffd0, SpaceflightController_FormationOffsetInteger(a5)
    bmi.opt  SpaceflightFormation_CheckPlayerProximity
SpaceflightFormation_DriftFormationOffset:
    subi.l  #0x10000, SpaceflightController_FormationOffset(a5)
    rts
SpaceflightFormation_ClampFormationOffset:
    cmpi.w  #0xffe0, SpaceflightController_FormationOffsetInteger(a5)
    bpl.opt  SpaceflightFormation_CheckFormationOffsetLimit
    addi.l  #0x10000, SpaceflightController_FormationOffset(a5)
    rts
SpaceflightFormation_CheckFormationOffsetLimit:
    cmpi.w  #Difficulty_Hard, DifficultySetting.w
    bmi.opt  SpaceflightFormation_DriftUpReturn
SpaceflightFormation_CheckPlayerProximity:
    move.w  RandomState.w, d0
    andi.w  #0x1f, d0
    beq.opt  SpaceflightFormation_AdvanceAfterPlayerCheck
    jsr  PickTargetPlayerByFrameBit.l
    move.w  recScreenX(a0), d0
    sub.w  SpaceflightLeaderScreenX.w, d0
    bpl.opt  SpaceflightFormation_AbsolutePlayerDelta
    neg.w  d0
SpaceflightFormation_AbsolutePlayerDelta:
    cmpi.w  #0x18, d0
    bpl.opt  SpaceflightFormation_DriftUpReturn
SpaceflightFormation_AdvanceAfterPlayerCheck:
    addq.w  #0x4, SpaceflightController_Phase(a5)
    move.l  #-0x24000, SpaceflightController_DescentVelocity(a5)
SpaceflightFormation_DriftUpReturn:
    rts

/* Compare the selected player's integer X with the LEADER, not the director.
 * Add/subtract $400 only while reversing an opposing velocity (or starting
 * from zero toward the right); velocity already pointing toward the target
 * is retained. The later scroll helper clamps the full LONG to +/-$6000. */
SpaceflightLateSequence_SteerTowardsTargetX:
    jsr  PickTargetPlayerByFrameBit.l
    move.w  recScreenX(a0), d0
    sub.w  SpaceflightLeaderScreenX.w, d0
    bpl.opt  SpaceflightFormation_TargetRightOfLeader
    tst.w  SpaceflightController_PlaneVelocity(a5)
    bmi.opt  SpaceflightFormation_SteerReturn
    subi.l  #0x400, SpaceflightController_PlaneVelocity(a5)
    rts
SpaceflightFormation_TargetRightOfLeader:
    tst.l  SpaceflightController_PlaneVelocity(a5)
    beq.opt  SpaceflightFormation_AdvanceSteeringVelocity
    bpl.opt  SpaceflightFormation_SteerReturn
SpaceflightFormation_AdvanceSteeringVelocity:
    addi.l  #0x400, SpaceflightController_PlaneVelocity(a5)
SpaceflightFormation_SteerReturn:
    rts
SpaceflightFormation_DescendToImpact:
    bsr.w  SpaceflightLateSequence_SpawnDescendingFormationMemberWhenAdvanced
    addi.l  #0x6000, SpaceflightController_DescentVelocity(a5)
    move.l  SpaceflightController_DescentVelocity(a5), d0
    add.l  d0, SpaceflightController_FormationOffset(a5)
    cmpi.w  #0x138, SpaceflightLeaderScreenY.w
    bmi.opt  SpaceflightFormation_ContinueImpactDescentPhase
    addq.w  #0x4, SpaceflightController_Phase(a5)
    move.w  #0x138, recScreenY(a5)
    clr.l  SpaceflightController_PlaneVelocity(a5)
    move.w  #0x20, SpaceflightController_Countdown(a5)
    move.w  #0x8, ScreenShakeXCountdown.w
    move.b  #0xd1, d0
    jsr  SoundCommandQueue_Enqueue.l
    bsr.w  SpaceflightLateSequence_SpawnFourWithVelocityPairs
SpaceflightFormation_ContinueImpactDescentPhase:
    bra.w  SpaceflightFormation_CheckDefeatScore
SpaceflightFormation_WaitAfterImpact:
    bsr.w  SpaceflightLateSequence_SpawnDescendingFormationMemberWhenAdvanced
    subq.w  #0x1, SpaceflightController_Countdown(a5)
    bpl.w  SpaceflightFormation_CheckDefeatScore
    addq.w  #0x4, SpaceflightController_Phase(a5)
    bra.w  SpaceflightFormation_CheckDefeatScore
SpaceflightFormation_DriftToPlayer:
    subq.w  #0x6, SpaceflightController_FormationOffsetInteger(a5)
    bpl.opt  SpaceflightFormation_UpdateDriftToPlayer
    move.w  #SfCtrl_Phase_SelectPath, SpaceflightController_Phase(a5)
SpaceflightFormation_UpdateDriftToPlayer:
    bsr.w  SpaceflightLateSequence_SteerTowardsTargetX
    bra.w  SpaceflightFormation_CheckDefeatScore
SpaceflightFormation_AimAtPlayer:
    bsr.w  SpaceflightLateSequence_SteerTowardsTargetX
    tst.w  SpaceflightController_FormationOffsetInteger(a5)
    bpl.opt  SpaceflightFormation_AimAndRetarget
    cmpi.w  #0xffe0, SpaceflightController_FormationOffsetInteger(a5)
    bpl.opt  SpaceflightFormation_AimAndRetarget
    cmpi.w  #0x20, SpaceflightController_Countdown(a5)
    bmi.opt  SpaceflightFormation_AimAndRetarget
    move.w  SceneFrameCounter.w, d0
    andi.w  #0xf, d0
    bne.opt  SpaceflightFormation_AimAndRetargetTimer
    jsr  PickTargetPlayerByVitality.l
    move.w  #0x438, d4
    moveq  #0, d6
    move.w  #0x10, d5
    movea.w  #SpaceflightLeaderRecord, a5
    jsr  AimAtRecordInA0.l
    movea.w  #SpaceflightControllerRecord, a5
    bra.opt  SpaceflightFormation_AimAndRetargetTimer
SpaceflightFormation_AimAndRetarget:
SpaceflightFormation_AdvanceAimOffset:
    subq.w  #0x2, SpaceflightController_FormationOffsetInteger(a5)
SpaceflightFormation_AimAndRetargetTimer:
SpaceflightFormation_CountdownAimRetarget:
    subq.w  #0x1, SpaceflightController_Countdown(a5)
    bpl.w  SpaceflightFormation_CheckDefeatScore
    move.w  #SfCtrl_Phase_SelectPath, SpaceflightController_Phase(a5)
    bra.w  SpaceflightFormation_CheckDefeatScore
SpaceflightFormation_DropAndSpawnDebris:
    clr.l  SpaceflightController_PlaneVelocity(a5)
    tst.w  SpaceflightController_FormationOffsetInteger(a5)
    bpl.opt  SpaceflightFormation_AdjustDebrisOffset
    cmpi.w  #0xffd0, SpaceflightController_FormationOffsetInteger(a5)
    bmi.opt  SpaceflightFormation_DropAndSpawnDebrisTick
SpaceflightFormation_AdjustDebrisOffset:
SpaceflightFormation_StepDebrisDropOffset:
    subq.w  #0x1, SpaceflightController_FormationOffsetInteger(a5)
SpaceflightFormation_DropAndSpawnDebrisTick:
SpaceflightFormation_CountdownDebrisDrop:
    subq.w  #0x1, SpaceflightController_Countdown(a5)
    bpl.opt  SpaceflightFormation_DropAndSpawnDebrisLoop
    cmpi.w  #0xffd0, SpaceflightController_FormationOffsetInteger(a5)
    bpl.opt  SpaceflightFormation_DropAndSpawnDebrisLoop
    addq.w  #0x4, SpaceflightController_Phase(a5)
    move.w  #0x80, SpaceflightController_Countdown(a5)
    bra.w  SpaceflightFormation_UpdateFormationAfterShake
SpaceflightFormation_DropAndSpawnDebrisLoop:
SpaceflightFormation_RunDebrisSpawnLoop:
    jsr  RequestSoundCAEveryEighthFrame.l
    move.w  #0x8, ScreenShakeXCountdown.w
    btst  #SceneFrame_ParityBit, SceneFrameCounter_LowByte.w
    bne.opt  SpaceflightFormation_DropAndSpawnContinue
    jsr  FindFreeRecord_D400.l
    bne.opt  SpaceflightFormation_DropAndSpawnContinue
    move.w  #ObjectSelector_ScriptedAppearance, recType(a0)
    move.l  #AppearanceScript_BurstPal0, SfScriptApp_Script(a0)
    movea.w  #SpaceflightLeaderRecord, a1
    move.w  RandomState.w, d0
    andi.w  #0x3f, d0
    subi.w  #0x20, d0
    add.w  recScreenX(a1), d0
    move.w  d0, recScreenX(a0)
    move.w  recScreenY(a1), recScreenY(a0)
    addq.w  #0x8, recScreenY(a0)
    move.l  #-0x28000, recMotionY(a0)
SpaceflightFormation_DropAndSpawnContinue:
SpaceflightFormation_ContinueDebrisDrop:
    bra.w  SpaceflightFormation_UpdateFormationAfterShake
SpaceflightFormation_HoldAndSpawnDebris:
    subq.w  #0x1, SpaceflightController_Countdown(a5)
    bpl.opt  SpaceflightFormation_DropAndSpawnDebrisLoop
    addq.w  #0x4, SpaceflightController_Phase(a5)
    move.l  #-0x20000, SpaceflightController_DescentVelocity(a5)
    bra.opt  SpaceflightFormation_DropAndSpawnDebrisLoop
SpaceflightFormation_DescendAndRetire:
    /* Retirement marks non-appearance records for scheduler clearing; this
     * call still runs the debris tail, poses eight slots and may replace the
     * $10 shake with $08. It does not clear records synchronously. */
    bsr.w  SpaceflightLateSequence_SteerTowardsTargetX
    addi.l  #0x4000, SpaceflightController_DescentVelocity(a5)
    move.l  SpaceflightController_DescentVelocity(a5), d0
    add.l  d0, SpaceflightController_FormationOffset(a5)
    cmpi.w  #0x138, SpaceflightLeaderScreenY.w
    bmi.opt  SpaceflightFormation_DescendAndRetireContinue
    addq.w  #0x4, SpaceflightController_Phase(a5)
    move.w  #0x10, ScreenShakeXCountdown.w
    move.b  #0xbd, d0
    jsr  SoundCommandQueue_Enqueue.l
    moveq  #7, d0
    move.w  d0, PaletteEffectLine0Value.w
    move.w  d0, PaletteEffectLine1Value.w
    move.w  d0, PaletteEffectLine2Value.w
    move.w  d0, PaletteEffectLine3Value.w
    movea.w  #SpaceflightLeaderRecord, a0
    move.w  #ObjectSelector_ScriptedAppearance, d0
    moveq  #ObjectSelector_EmptyRecord, d1
    jsr  RetireNonmatchingRecordsInAllPools.l
SpaceflightFormation_DescendAndRetireContinue:
SpaceflightFormation_ContinueDescendDebris:
    bra.w  SpaceflightFormation_RunDebrisSpawnLoop
SpaceflightFormation_FadePalette:
    btst  #SceneFrame_ParityBit, SceneFrameCounter_LowByte.w
    bne.opt  SpaceflightFormation_FadePaletteContinue
    subq.w  #0x1, PaletteEffectLine0Value.w
    subq.w  #0x1, PaletteEffectLine1Value.w
    subq.w  #0x1, PaletteEffectLine2Value.w
    subq.w  #0x1, PaletteEffectLine3Value.w
    bne.opt  SpaceflightFormation_FadePaletteContinue
    addq.w  #0x4, SpaceflightController_Phase(a5)
    move.w  #0x80, SpaceflightController_Countdown(a5)
SpaceflightFormation_FadePaletteContinue:
SpaceflightFormation_StepPaletteFade:
    jmp  PaletteFade_SetTargetAndStep.l
SpaceflightFormation_WaitForNextPattern:
    subq.w  #0x1, SpaceflightController_Countdown(a5)
    bpl.opt  SpaceflightFormation_WaitForNextPatternContinue
    move.w  #SfCtrl_Phase_FadeRadial, SpaceflightController_Phase(a5)
    cmpi.w  #Difficulty_Hard, DifficultySetting.w
    bpl.opt  SpaceflightFormation_StartNextPattern
    move.w  #SfCtrl_Phase_FadeTrail, SpaceflightController_Phase(a5)
SpaceflightFormation_StartNextPattern:
    move.l  #0x100, SpaceflightController_PlaneVelocity(a5)
    move.w  #0x80, SpaceflightController_Countdown(a5)
    move.b  #0xd9, d0
    jmp  SoundCommandQueue_Enqueue.l
SpaceflightFormation_WaitForNextPatternContinue:
SpaceflightFormation_HoldPatternDelay:
    rts
SpaceflightFormation_BeginRadialTargetEffectWave:
    /* Both difficulty paths reach the same spawn window. This comparison
     * does not gate the wave; the earlier pattern selection owns that choice. */
    cmpi.w  #Difficulty_Hard, DifficultySetting.w
    bpl.w  SpaceflightFormation_StartRadialTargetEffectSpawnWindow
SpaceflightFormation_StartRadialTargetEffectSpawnWindow:
    addq.w  #0x4, SpaceflightController_Phase(a5)
    move.w  #0x200, SpaceflightController_Countdown(a5)
SpaceflightFormation_SpawnRadialTargetEffectWave:
    subq.w  #0x1, SpaceflightController_Countdown(a5)
    bpl.opt  SpaceflightFormation_SpawnRadialTargetEffectWave_Continue
    addq.w  #0x4, SpaceflightController_Phase(a5)
    move.w  #0x80, SpaceflightController_Countdown(a5)
SpaceflightFormation_SpawnRadialTargetEffectWave_Continue:
SpaceflightFormation_SpawnRadialTargetEffectFrame:
    bsr.w  SpaceflightLateSequence_SpawnRadialTargetEffectEveryEighthFrame
    bra.w  SpaceflightFormation_UpdateFormationAfterShake
SpaceflightFormation_EndRadialTargetEffectWave:
    subq.w  #0x1, SpaceflightController_Countdown(a5)
    bpl.w  SpaceflightFormation_UpdateFormationAfterShake
    addq.w  #0x4, SpaceflightController_Phase(a5)
    move.w  #0x80, SpaceflightController_Countdown(a5)
    move.b  #0xd9, d0
    jmp  SoundCommandQueue_Enqueue.l
SpaceflightFormation_LoadBrightPalette:
    addq.w  #0x4, SpaceflightController_Phase(a5)
    movea.l  #SpaceflightLateSequence_PaletteRunBright, a0
    bsr.w  SpaceflightLateSequence_LoadPaletteRun
    bra.w  SpaceflightLateSequence_BuildTrailLeaderAndFollowers
SpaceflightFormation_WaitForTrailLeader:
    cmpi.w  #ObjectSelector_SpaceflightLateSequenceTrailLeader, SpaceflightLeaderRecord.w
    beq.opt  SpaceflightFormation_UpdatePlaneScrollDuringTrailLeader
    addq.w  #0x4, SpaceflightController_Phase(a5)
    tst.w  DifficultySetting.w
    bne.opt  SpaceflightFormation_SelectPostTrailLeaderPattern
    move.w  #SfCtrl_Phase_FadeFinal, SpaceflightController_Phase(a5)
SpaceflightFormation_SelectPostTrailLeaderPattern:
    move.w  #0x80, SpaceflightController_Countdown(a5)
    move.b  #0xd9, d0
    jsr  SoundCommandQueue_Enqueue.l
SpaceflightFormation_UpdatePlaneScrollDuringTrailLeader:
SpaceflightFormation_ScrollDuringTrailLeader:
    /* Scroll with the OLD velocity, then steer its next frame from the
     * leader's packed motion parity. No spiral pose overwrites the trail. */
    bsr.w  SpaceflightLateSequence_ScrollPlanesByVelocity
    movea.w  #SpaceflightLeaderRecord, a0
    btst  #SfTrail_SwingRightBit, SpaceflightRecord_MotionXLowByte(a0)
    beq.opt  SpaceflightFormation_ReverseTrailLeaderPlaneVelocity
    addi.l  #0x200, SpaceflightController_PlaneVelocity(a5)
    rts
SpaceflightFormation_ReverseTrailLeaderPlaneVelocity:
    subi.l  #0x200, SpaceflightController_PlaneVelocity(a5)
    rts
/* $8C jumps to $CC for the delayed constructor, not directly to $90. */
SpaceflightFormation_PlayFinalCue:
    bsr.w  SpaceflightLateSequence_ScrollPlanesByVelocity
    move.w  #SfCtrl_Phase_ResetFinal, SpaceflightController_Phase(a5)
    move.w  #0x80, SpaceflightController_Countdown(a5)
    move.b  #Sound_FadeOut, d0
    jmp  SoundCommandQueue_Enqueue.l
SpaceflightFormation_ResetFinalFormation:
    subq.w  #0x1, SpaceflightController_Countdown(a5)
    bpl.w  SpaceflightFormation_AccelerateFinalFormationScroll
    move.w  #SfCtrl_Phase_EnterFinal, SpaceflightController_Phase(a5)
    movea.l  #SpaceflightLateSequence_PaletteRunDim, a0
    bsr.w  SpaceflightLateSequence_LoadPaletteRun
    bsr.w  SpaceflightLateSequence_BuildFifteenPriorityRecords
    moveq  #0, d0
    move.w  d0, SpaceflightFormationAnglePhase.w
    move.w  d0, SpaceflightFlashAttributes.w
    move.w  #0xffff, SpaceflightFlashTimer.w
    move.w  d0, SpaceflightLeaderSteeringLatch.w
    move.l  d0, SpaceflightPlaneScroll.w
    move.w  d0, SpaceflightFormationAnglePhaseFlags.w
    move.w  d0, SpaceflightLeanOffset.w
    move.l  d0, SpaceflightLeaderMotionX.w
    move.l  d0, SpaceflightLeaderMotionY.w
    move.l  d0, SpaceflightLeaderPositionX.w
    move.l  d0, SpaceflightLeaderPositionY.w
    move.w  #0x110, SpaceflightLeaderFormationAngle.w
    move.w  #0x7fff, SpaceflightLeaderVitality.w
    move.b  #0x88, d0
    jsr  SoundCommandQueue_Enqueue.l
SpaceflightFormation_AnimateFinalFormation:
    movea.w  #SpaceflightLeaderRecord, a0
    cmpi.w  #0x190, recScreenX(a0)
    bpl.opt  SpaceflightFormation_ApplyFastFinalScroll
    subi.l  #0x20000, SpaceflightPlaneScroll.w
    bra.opt  SpaceflightFormation_CheckFinalFormationExit
SpaceflightFormation_ApplyFastFinalScroll:
    subi.l  #0x52000, SpaceflightPlaneScroll.w
SpaceflightFormation_CheckFinalFormationExit:
    cmpi.w  #0x1e0, recScreenX(a0)
    bmi.opt  SpaceflightFormation_UpdateFinalFormationEntry
    move.w  #0x8, SpaceflightRecord_FormationAngle(a0)
    move.l  #0x1000000, SpaceflightLeaderPositionXField(a0)
    addq.w  #0x4, SpaceflightController_Phase(a5)
    move.w  #0x100, SpaceflightController_Countdown(a5)
    rts
SpaceflightFormation_UpdateFinalFormationEntry:
    move.l  SpaceflightPlaneScroll.w, SpaceflightLeaderPositionXField(a0)
    bsr.w  SpaceflightLateSequence_DispatchFormationAnglePhase
    bsr.w  SpaceflightLateSequence_MoveLeaderRecord
    bsr.w  SpaceflightLateSequence_MirrorFormationX
SpaceflightFormation_AccelerateFinalFormationScroll:
    addi.l  #0x400, SpaceflightController_PlaneVelocity(a5)
    bra.w  SpaceflightLateSequence_ScrollPlanesByVelocity
SpaceflightFormation_AccelerateFinalFormation:
    move.w  #0x7fff, SpaceflightLeaderVitality.w
    subq.w  #0x1, SpaceflightController_Countdown(a5)
    bpl.opt  SpaceflightLateSequence_StepFormationAnglePhaseAndLeader
    addq.w  #0x4, SpaceflightController_Phase(a5)
    move.l  #-0x14000, SpaceflightLeaderMotionX.w
    move.w  #0x40, SpaceflightLeaderFormationAngle.w
SpaceflightLateSequence_StepFormationAnglePhaseAndLeader:
    bsr.w  SpaceflightLateSequence_DispatchFormationAnglePhase
    bsr.w  SpaceflightLateSequence_MoveLeaderRecord
SpaceflightLateSequence_AccelerateAndScrollPlanes:
    addi.l  #0x400, SpaceflightController_PlaneVelocity(a5)
    bra.w  SpaceflightLateSequence_ScrollPlanesByVelocity
/* The first screen-X test is the director's, the completion test the
 * leader's. Member projection runs later in the object scheduler. */
SpaceflightFormation_SettleLeader:
    movea.w  #SpaceflightLeaderRecord, a0
    move.w  #0x7fff, recVitality(a0)
    cmpi.w  #0x140, recScreenX(a5)
    bpl.opt  SpaceflightFormation_CheckLeaderSettleCompletion
    cmpi.w  #0x8, SpaceflightRecord_FormationAngle(a0)
    beq.opt  SpaceflightFormation_CheckLeaderSettleCompletion
    subq.w  #0x1, SpaceflightRecord_FormationAngle(a0)
    bra.opt  SpaceflightLateSequence_StepFormationAnglePhaseAndLeader
SpaceflightFormation_CheckLeaderSettleCompletion:
    cmpi.w  #0x120, recScreenX(a0)
    bpl.opt  SpaceflightLateSequence_StepFormationAnglePhaseAndLeader
    addq.w  #0x4, SpaceflightController_Phase(a5)
    move.w  #0x903, recVitality(a0)
    move.w  #BannerMode_BossBarBegin, BannerMode.w
    move.w  a0, BannerBossRecord.w
    move.w  #0x60, SpaceflightEffectTimer.w
    clr.w  SpaceflightFormationSpawnToggle.w
    bra.opt  SpaceflightLateSequence_StepFormationAnglePhaseAndLeader
SpaceflightFormation_WaitForMeshCycle:
    subq.w  #0x1, SpaceflightEffectTimer.w
    bpl.opt  SpaceflightFormation_StepMeshAndCheckDefeat
    addq.w  #0x4, SpaceflightController_Phase(a5)
SpaceflightFormation_StepMeshAndCheckDefeat:
    bsr.w  SpaceflightLateSequence_HoldLeaderXInWindow
    bsr.opt  SpaceflightLateSequence_StepFormationAnglePhaseAndLeader
    bra.w  SpaceflightLateSequence_AwardDefeatScore35008
/* $A0..$AC change projection/target angles, not H-int RAM or VDP state.
 * BYTE flags at $901E address the high byte; $901F survives these writes. */
SpaceflightFormation_RaiseMeshProjectionAngle:
    addq.w  #0x2, SpaceflightLeaderFormationAngle.w
    cmpi.w  #0x80, SpaceflightLeaderFormationAngle.w
    bmi.opt  SpaceflightFormation_StepMeshAndCheckDefeat
    addq.w  #0x4, SpaceflightController_Phase(a5)
    move.b  #SfAngle_SweepAndSkipM8, SpaceflightFormationAnglePhaseFlags.w
    move.w  #0x80, SpaceflightFormationAngleSweepA.w
    move.w  #0x80, SpaceflightFormationAngleSweepB.w
    move.w  #0x2c, SpaceflightEffectTimer.w
    bra.opt  SpaceflightFormation_StepMeshAndCheckDefeat
SpaceflightFormation_AdvanceMeshTargetSweep:
    subq.w  #0x1, SpaceflightEffectTimer.w
    bpl.opt  SpaceflightFormation_UpdateFinalFormationSequence
    addq.w  #0x4, SpaceflightController_Phase(a5)
SpaceflightFormation_UpdateFinalFormationSequence:
    addi.w  #0x10, SpaceflightFormationAngleSweepA.w
    addi.w  #0x10, SpaceflightFormationAngleSweepB.w
    cmpi.w  #TrigWave_OffsetMask, SpaceflightFormationAngleSweepB.w
    bmi.opt  SpaceflightFormation_StepMeshAndCheckDefeat
    andi.w  #TrigWave_OffsetMask, SpaceflightFormationAngleSweepB.w
    move.b  #0xdb, d0
    jsr  SoundCommandQueue_Enqueue.l
    bra.opt  SpaceflightFormation_StepMeshAndCheckDefeat
SpaceflightFormation_LowerMeshProjectionAngle:
    subq.w  #0x8, SpaceflightLeaderFormationAngle.w
    cmpi.w  #0x8, SpaceflightLeaderFormationAngle.w
    bpl.opt  SpaceflightFormation_UpdateFinalFormationSequence
    move.w  #0x8, SpaceflightLeaderFormationAngle.w
    addq.w  #0x4, SpaceflightController_Phase(a5)
    move.w  #0x24, SpaceflightEffectTimer.w
    move.w  #0x10, ScreenShakeXCountdown.w
    bra.opt  SpaceflightFormation_UpdateFinalFormationSequence
SpaceflightFormation_SpawnRankDrivenDebrisSource:
    subq.w  #0x1, SpaceflightEffectTimer.w
    bpl.opt  SpaceflightFormation_UpdateFinalFormationSequence
    movea.w  #ObjectPoolDE80Start, a0
    eori.w  #SfSpawn_ToggleMask, SpaceflightFormationSpawnToggle.w
    bne.opt  SpaceflightFormation_SelectRankDrivenDebrisSourceRecord
    movea.w  #ObjectPoolDE80Start+ObjectRecordSize, a0
SpaceflightFormation_SelectRankDrivenDebrisSourceRecord:
    move.w  #ObjectSelector_SpaceflightRankDrivenDebrisSource, recType(a0)
    move.w  SpaceflightFormationMember8_ScreenX.w, recScreenX(a0)
    move.w  SpaceflightFormationMember8_ScreenY.w, recScreenY(a0)
    clr.w  SfRankDebris_Phase(a0)
    move.w  #SfCtrl_Phase_WaitMesh, SpaceflightController_Phase(a5)
SpaceflightLateSequence_SetMeshCycleDelayByDifficulty:
    movea.l  #SpaceflightLateSequence_MeshCycleDelayByDifficulty, a0
    move.w  DifficultySetting.w, d0
    move.w  (a0, d0.w), SpaceflightEffectTimer.w
    clr.b  SpaceflightFormationAnglePhaseFlags.w
    bra.w  SpaceflightFormation_UpdateFinalFormationSequence

/*
 * WORD delay until the next mesh projection/sweep cycle, indexed by the
 * byte-offset difficulty setting. This is not a palette fade rate.
 */
SpaceflightLateSequence_MeshCycleDelayByDifficulty:
    .2byte  0x0070,0x0060,0x0050,0x0040

/*
 * Defeat teardown: B0 emits $00FC on even frames, including its expiry call.
 * B4 zeros VX and raises the leader projection angle to $F0; only that
 * boundary retires every nonzero type (D0/D1 keep selectors are both zero).
 * B8 drains four line offsets on even frames; line 3 alone controls exit.
 * BC moves the DIRECTOR to ($120,$E0), emits $0100 every call, then installs
 * its four-piece frame and requests Plane-A H-int. C0 hides that frame on
 * entry and grows the separate +$5C wedge count; it does not drain $CA30.
 */
SpaceflightFormation_SpawnGravityScriptAppearanceAlternate:
    clr.w  SpaceflightFormationAnglePhaseFlags.w
    subq.w  #0x1, SpaceflightController_Countdown(a5)
    bpl.opt  SpaceflightFormation_ContinueGravityScriptAppearanceAlternateEmission
    addq.w  #0x4, SpaceflightController_Phase(a5)
SpaceflightFormation_ContinueGravityScriptAppearanceAlternateEmission:
    bsr.w  SpaceflightLateSequence_SpawnGravityScriptAppearanceAlternateEveryOtherFrame
    bsr.w  SpaceflightLateSequence_HoldLeaderXInWindow
    bra.w  SpaceflightLateSequence_StepFormationAnglePhaseAndLeader
SpaceflightFormation_FadeAndRetireRecords:
    bsr.w  SpaceflightLateSequence_SpawnGravityScriptAppearanceAlternateEveryOtherFrame
    move.l  #0x0, SpaceflightLeaderMotionX.w
    addq.w  #0x2, SpaceflightLeaderFormationAngle.w
    cmpi.w  #0xf0, SpaceflightLeaderFormationAngle.w
    bmi.w  SpaceflightLateSequence_StepFormationAnglePhaseAndLeader
    addq.w  #0x4, SpaceflightController_Phase(a5)
    move.b  #0xbd, d0
    jsr  SoundCommandQueue_Enqueue.l
    moveq  #7, d0
    move.w  d0, PaletteEffectLine0Value.w
    move.w  d0, PaletteEffectLine1Value.w
    move.w  d0, PaletteEffectLine2Value.w
    move.w  d0, PaletteEffectLine3Value.w
    movea.w  #SpaceflightLeaderRecord, a0
    moveq  #ObjectSelector_EmptyRecord, d0
    moveq  #ObjectSelector_EmptyRecord, d1
    jsr  RetireNonmatchingRecordsInAllPools.l
    bra.w  SpaceflightLateSequence_AccelerateAndScrollPlanes
SpaceflightFormation_DrainPaletteFade:
    btst  #SceneFrame_ParityBit, SceneFrameCounter_LowByte.w
    bne.opt  SpaceflightFormation_ContinueFadeAndScroll
    subq.w  #0x1, PaletteEffectLine0Value.w
    subq.w  #0x1, PaletteEffectLine1Value.w
    subq.w  #0x1, PaletteEffectLine2Value.w
    subq.w  #0x1, PaletteEffectLine3Value.w
    bne.opt  SpaceflightFormation_ContinueFadeAndScroll
    addq.w  #0x4, SpaceflightController_Phase(a5)
    move.w  #0x80, SpaceflightController_Countdown(a5)
    move.b  #Sound_FadeOut, d0
    jsr  SoundCommandQueue_Enqueue.l
SpaceflightFormation_ContinueFadeAndScroll:
    jsr  PaletteFade_SetTargetAndStep.l
    bra.w  SpaceflightLateSequence_AccelerateAndScrollPlanes
SpaceflightFormation_RepositionAndInstallStarfield:
    move.w  #0x120, recScreenX(a5)
    move.w  #0xe0, recScreenY(a5)
    jsr  RandomOffsetEffectRecord_SpawnNearCurrentRecord.l
    jsr  RequestSoundCAEveryEighthFrame.l
    move.w  #0x6, ScreenShakeXCountdown.w
    subq.w  #0x1, SpaceflightController_Countdown(a5)
    bpl.w  SpaceflightLateSequence_AccelerateAndScrollPlanes
    addq.w  #0x4, SpaceflightController_Phase(a5)
    move.w  #0x80, SpaceflightController_Countdown(a5)
    move.w  #0xe3, recScreenY(a5)
    move.w  #RecControl_RenderPacked, recRenderState(a5)
    move.w  #VDP_TilePriority, recTileAttributes(a5)
    move.l  #SpaceflightLateSequence_StarfieldFrame, recMappingFrame(a5)
    movea.w  #SpaceflightLeaderRecord, a0
    moveq  #ObjectSelector_EmptyRecord, d0
    move.w  d0, d1
    jsr  RetireNonmatchingRecordsInAllPools.l
    move.w  #BannerMode_StageClearBegin, BannerMode.w
    bsr.w  SpaceflightLateSequence_AccelerateAndScrollPlanes
    move.w  #0xeee, (CurrentPaletteBuffer+0x1A).w
    move.w  #0xeee, (TargetPaletteBuffer+0x1A).w
    move.w  #HIntMode_VScrollPlaneA, HIntModeTableOffset.w
    clr.w  HIntSetupPhase.w
    clr.w  SfCtrl_StarWedgePairsM1(a5)
    bsr.w  SpaceflightLateSequence_ClearHIntLineTable
    bra.w  SpaceflightLateSequence_BuildHIntLineWedge
SpaceflightFormation_AnimateStarfield:
    clr.w  recRenderState(a5)
    bsr.opt  SpaceflightLateSequence_ScrollPlanesByVelocity
    addq.w  #0x8, SfCtrl_StarWedgePairsM1(a5)
    cmpi.w  #0x80, SfCtrl_StarWedgePairsM1(a5)
    bmi.w  SpaceflightLateSequence_BuildHIntLineWedge
    addq.w  #0x4, SpaceflightController_Phase(a5)
    clr.w  HIntModeTableOffset.w /* HIntMode_Disabled */
    clr.w  HIntSetupPhase.w
    clr.w  SfCtrl_StarWedgePairsM1(a5)
    moveq  #7, d0
    move.w  d0, PaletteEffectLine0Value.w
    move.w  d0, PaletteEffectLine1Value.w
    move.w  d0, PaletteEffectLine2Value.w
    move.w  d0, PaletteEffectLine3Value.w
    jmp  PaletteFade_SetTargetAndStep.l
/* Request, not an immediate game-state transition: set byte bit 7 while
 * retaining other flags. Gameplay_RunFrame consumes it after its transition
 * delay, provided palette transition and runtime controls permit. */
SpaceflightFormation_RequestStageClearAfterFade:
    subq.w  #0x1, SfCtrl_ClearFadeTimer(a5)
    bpl.opt  SpaceflightFormation_StepStageClearFade
    move.w  #0xc, SfCtrl_ClearFadeTimer(a5)
    move.w  PaletteEffectLine0Value.w, d0
    subq.w  #0x1, d0
    bpl.opt  SpaceflightFormation_StoreFadeCounters
    addq.w  #0x4, SpaceflightController_Phase(a5)
    bset  #StageClear_RequestBit, StageClearRequestFlags.w
SpaceflightFormation_StoreFadeCounters:
    move.w  d0, PaletteEffectLine0Value.w
    move.w  d0, PaletteEffectLine1Value.w
    move.w  d0, PaletteEffectLine2Value.w
    move.w  d0, PaletteEffectLine3Value.w
SpaceflightFormation_StepStageClearFade:
    jsr  PaletteFade_SetTargetAndStep.l
SpaceflightFormation_ContinuePlaneScroll:
    bra.w  SpaceflightLateSequence_ScrollPlanesByVelocity

/*
 * Clamps $4C(a5) to $6000/-$6000, adds it to $48(a5) and subtracts it
 * from $50(a5), then rebuilds the line-scroll rows and re-uploads the
 * plane through eight reverse-queue 4x4 block submissions. Offsets move in
 * opposite directions; no VDP port is touched until the queue is drained.
 */
SpaceflightLateSequence_ScrollPlanesByVelocity:
    btst  #0x7, SpaceflightController_PlaneVelocity(a5)
    bne.opt  SpaceflightFormation_ClampNegativePlaneVelocity
    cmpi.l  #0x6000, SpaceflightController_PlaneVelocity(a5)
    bmi.opt  SpaceflightFormation_ApplyPlaneScroll
    move.l  #0x6000, SpaceflightController_PlaneVelocity(a5)
    bra.opt  SpaceflightFormation_ApplyPlaneScroll
SpaceflightFormation_ClampNegativePlaneVelocity:
SpaceflightFormation_CheckNegativeVelocityClamp:
    cmpi.l  #-0x6000, SpaceflightController_PlaneVelocity(a5)
    bpl.opt  SpaceflightFormation_ApplyPlaneScroll
    move.l  #-0x6000, SpaceflightController_PlaneVelocity(a5)
SpaceflightFormation_ApplyPlaneScroll:
SpaceflightFormation_ApplyCounterRotation:
    move.l  SpaceflightController_PlaneOffsetA(a5), d0
    add.l  SpaceflightController_PlaneVelocity(a5), d0
    move.l  d0, SpaceflightController_PlaneOffsetA(a5)
    move.l  SpaceflightController_PlaneOffsetB(a5), d0
    sub.l  SpaceflightController_PlaneVelocity(a5), d0
    move.l  d0, SpaceflightController_PlaneOffsetB(a5)
    bsr.w  SpaceflightLateSequence_BuildLineScrollRows
    bsr.opt  SpaceflightLateSequence_UploadPlaneRows
SpaceflightFormation_RunPlaneScroll:
SpaceflightFormation_FlickerPlanePalette:
    bsr.opt  SpaceflightLateSequence_FlickerPaletteEntry12
    bra.opt  SpaceflightLateSequence_FlickerPaletteEntry10
SpaceflightLateSequence_FlickerPaletteEntry12:
    btst  #SceneFrame_8FrameToggleBit, SceneFrameCounter_LowByte.w
    bne.opt  SpaceflightLateSequence_SetFlickerPaletteEntry12Bright
    move.w  #0x6ce, (CurrentPaletteBuffer+0x24).w
    move.w  #0x6ce, (TargetPaletteBuffer+0x24).w
    rts
SpaceflightLateSequence_SetFlickerPaletteEntry12Bright:
    move.w  #0xeee, (CurrentPaletteBuffer+0x24).w
    move.w  #0xeee, (TargetPaletteBuffer+0x24).w
    rts
SpaceflightLateSequence_FlickerPaletteEntry10:
    btst  #SceneFrame_2FrameToggleBit, SceneFrameCounter_LowByte.w
    bne.opt  SpaceflightLateSequence_SetFlickerPaletteEntry10Bright
    move.w  #0xcee, (CurrentPaletteBuffer+0x22).w
    move.w  #0xcee, (TargetPaletteBuffer+0x22).w
    rts
SpaceflightLateSequence_SetFlickerPaletteEntry10Bright:
    move.w  #0xe0a, (CurrentPaletteBuffer+0x22).w
    move.w  #0xe0a, (TargetPaletteBuffer+0x22).w
    rts
SpaceflightLateSequence_UploadPlaneRows:
    movea.l  #SpaceflightLateSequence_PlaneRowPointers, a0
    move.l  SpaceflightController_PlaneOffsetB(a5), d0
    asl.l  #0x3, d0
    swap  d0
    andi.w  #0x1c, d0
    movea.l  (a0, d0.w), a0
    move.l  #0xc220, d1
    move.w  #0x3, d7
SpaceflightLateSequence_UploadPlaneRowPairs:
    bsr.opt  SpaceflightLateSequence_UploadOneRow
    addq.l  #0x8, d1
    bsr.opt  SpaceflightLateSequence_UploadOneRow
    addi.l  #0x1f8, d1
    dbra  d7, SpaceflightLateSequence_UploadPlaneRowPairs
    rts
SpaceflightLateSequence_UploadOneRow:
    move.l  #0xffff4000, d0
    cmpi.w  #SfCtrl_Phase_ResetFinal, SpaceflightController_Phase(a5)
    beq.opt  SpaceflightLateSequence_LoadPlaneRowSource
    cmpi.w  #SfCtrl_Phase_FadeClear, SpaceflightController_Phase(a5)
    bpl.opt  SpaceflightLateSequence_QueuePlaneRowDma
SpaceflightLateSequence_LoadPlaneRowSource:
    move.l  (a0)+, d0
SpaceflightLateSequence_QueuePlaneRowDma:
    movem.l  d7/a0, -(a7)
    jsr  VdpDmaQueue_Append4x4Block.l
    movem.l  (a7)+, d7/a0
    rts

/*
 * Eight pointers into SpaceflightLateSequence_PlaneRows, indexed by bits 2-4 of the
 * counter at $50(a5) after `asl.l #3 / swap` - so one row set per eighth
 * of the animation.  Entries $08 and $18 are the same row: the sequence
 * is not a simple cycle.
 */
SpaceflightLateSequence_PlaneRowPointers:
    .4byte  SpaceflightLateSequence_PlaneRows0
    .4byte  SpaceflightLateSequence_PlaneRows1
    .4byte  SpaceflightLateSequence_PlaneRows2
    .4byte  SpaceflightLateSequence_PlaneRows3
    .4byte  SpaceflightLateSequence_PlaneRows4
    .4byte  SpaceflightLateSequence_PlaneRows5
    .4byte  SpaceflightLateSequence_PlaneRows2
    .4byte  SpaceflightLateSequence_PlaneRows6

/*
 * Seven rows of eight longwords, each a $FFFF4000-based plane address.
 * SpaceflightLateSequence_UploadOneRow hands each to VdpDmaQueue_Append4x4Block with D1 walking the
 * VDP side in $8-byte steps and $1F8 between quarters.
 */
SpaceflightLateSequence_PlaneRows0:
    .4byte  SceneMap_ForegroundMetatileDefinitions+0x400,SceneMap_ForegroundMetatileDefinitions+0x420,SceneMap_ForegroundMetatileDefinitions+0x520,SceneMap_ForegroundMetatileDefinitions+0x540,SceneMap_ForegroundMetatileDefinitions+0x620,SceneMap_ForegroundMetatileDefinitions+0x640,SceneMap_ForegroundMetatileDefinitions+0x720,SceneMap_ForegroundMetatileDefinitions+0x740
SpaceflightLateSequence_PlaneRows1:
    .4byte  SceneMap_ForegroundMetatileDefinitions+0x440,SceneMap_ForegroundMetatileDefinitions+0x460,SceneMap_ForegroundMetatileDefinitions+0x560,SceneMap_ForegroundMetatileDefinitions+0x580,SceneMap_ForegroundMetatileDefinitions+0x660,SceneMap_ForegroundMetatileDefinitions+0x680,SceneMap_ForegroundMetatileDefinitions+0x760,SceneMap_ForegroundMetatileDefinitions+0x780
SpaceflightLateSequence_PlaneRows2:
    .4byte  SceneMap_ForegroundMetatileDefinitions+0x480,SceneMap_ForegroundMetatileDefinitions+0x4A0,SceneMap_ForegroundMetatileDefinitions+0x5A0,SceneMap_ForegroundMetatileDefinitions+0x5C0,SceneMap_ForegroundMetatileDefinitions+0x6A0,SceneMap_ForegroundMetatileDefinitions+0x6C0,SceneMap_ForegroundMetatileDefinitions+0x7A0,SceneMap_ForegroundMetatileDefinitions+0x7C0
SpaceflightLateSequence_PlaneRows3:
    .4byte  SceneMap_ForegroundMetatileDefinitions+0x4C0,SceneMap_ForegroundMetatileDefinitions+0x4E0,SceneMap_ForegroundMetatileDefinitions+0x5E0,SceneMap_ForegroundMetatileDefinitions+0x600,SceneMap_ForegroundMetatileDefinitions+0x6E0,SceneMap_ForegroundMetatileDefinitions+0x700,SceneMap_ForegroundMetatileDefinitions+0x7E0,SceneMap_ForegroundMetatileDefinitions+0x800
SpaceflightLateSequence_PlaneRows4:
    .4byte  SceneMap_ForegroundMetatileDefinitions+0x400,SceneMap_ForegroundMetatileDefinitions+0x420,SceneMap_ForegroundMetatileDefinitions+0x820,SceneMap_ForegroundMetatileDefinitions+0x840,SceneMap_ForegroundMetatileDefinitions+0x900,SceneMap_ForegroundMetatileDefinitions+0x920,SceneMap_ForegroundMetatileDefinitions+0x720,SceneMap_ForegroundMetatileDefinitions+0x740
SpaceflightLateSequence_PlaneRows5:
    .4byte  SceneMap_ForegroundMetatileDefinitions+0x440,SceneMap_ForegroundMetatileDefinitions+0x460,SceneMap_ForegroundMetatileDefinitions+0x860,SceneMap_ForegroundMetatileDefinitions+0x880,SceneMap_ForegroundMetatileDefinitions+0x940,SceneMap_ForegroundMetatileDefinitions+0x960,SceneMap_ForegroundMetatileDefinitions+0x760,SceneMap_ForegroundMetatileDefinitions+0x780
SpaceflightLateSequence_PlaneRows6:
    .4byte  SceneMap_ForegroundMetatileDefinitions+0x4C0,SceneMap_ForegroundMetatileDefinitions+0x4E0,SceneMap_ForegroundMetatileDefinitions+0x8A0,SceneMap_ForegroundMetatileDefinitions+0x8C0,SceneMap_ForegroundMetatileDefinitions+0x980,SceneMap_ForegroundMetatileDefinitions+0x9A0,SceneMap_ForegroundMetatileDefinitions+0x7E0,SceneMap_ForegroundMetatileDefinitions+0x800

/* Normalize plane offset A into [-$10000,-1], retaining its fractional word.
 * Emit 41 mirrored pairs at E602/E502, then 23 forward rows; the other
 * interleaved lane receives 47 copies of highword(offset B << 5) at E506.
 * All 152 WORD writes use a four-byte stride; other lanes remain intact. */
SpaceflightLateSequence_BuildLineScrollRows:
    btst  #SfPlane_SignByteBit, SpaceflightController_PlaneOffsetA(a5)
    bne.opt  SpaceflightFormation_WrapPositivePlaneOffset
SpaceflightFormation_WrapNegativePlaneOffset:
SpaceflightLateSequence_BuildLineScrollRows_WrapNegativeOffset:
    subi.l  #0x10000, SpaceflightController_PlaneOffsetA(a5)
    bpl.opt  SpaceflightLateSequence_BuildLineScrollRows_WrapNegativeOffset
    bra.opt  SpaceflightLateSequence_BuildLineScrollRows_EmitPrimaryRows
SpaceflightFormation_WrapPositivePlaneOffset:
SpaceflightLateSequence_BuildLineScrollRows_WrapPositiveOffset:
    cmpi.l  #-0x10000, SpaceflightController_PlaneOffsetA(a5)
    bpl.opt  SpaceflightLateSequence_BuildLineScrollRows_EmitPrimaryRows
    addi.l  #0x10000, SpaceflightController_PlaneOffsetA(a5)
    bra.opt  SpaceflightLateSequence_BuildLineScrollRows_WrapPositiveOffset
SpaceflightLateSequence_BuildLineScrollRows_EmitPrimaryRows:
    movea.w  #HScrollDefaultBuffer+0x202, a0
    movea.w  #HScrollDefaultBuffer+0x102, a1
    move.w  #0x28, d7
    moveq  #0, d0
    move.l  SpaceflightController_PlaneOffsetA(a5), d1
SpaceflightLateSequence_BuildLineScrollRows_EmitMirroredRows:
    add.l  d1, d0
    swap  d0
    move.w  d0, (a0)
    move.w  d0, (a1)
    swap  d0
    lea.l  SpaceflightLineScrollEntryStride(a0), a0
    suba.w  #SpaceflightLineScrollEntryStride, a1
    dbra  d7, SpaceflightLateSequence_BuildLineScrollRows_EmitMirroredRows
    move.w  #0x16, d7
SpaceflightLateSequence_BuildLineScrollRows_EmitTrailingRows:
    add.l  d1, d0
    swap  d0
    move.w  d0, (a0)
    swap  d0
    lea.l  SpaceflightLineScrollEntryStride(a0), a0
    dbra  d7, SpaceflightLateSequence_BuildLineScrollRows_EmitTrailingRows
    move.l  SpaceflightController_PlaneOffsetB(a5), d0
    asl.l  #0x5, d0
    swap  d0
    movea.w  #HScrollDefaultBuffer+0x106, a0
    move.w  #0x2e, d7
SpaceflightLateSequence_BuildLineScrollRows_EmitPlaneOffsetBRows:
    move.w  d0, (a0)
    lea.l  SpaceflightLineScrollEntryStride(a0), a0
    dbra  d7, SpaceflightLateSequence_BuildLineScrollRows_EmitPlaneOffsetBRows
    rts
SpaceflightLateSequence_ClearLineScrollBuffer:
    movea.w  #HScrollDefaultBuffer, a0
    moveq  #0, d0
    move.w  #0x7f, d7
SpaceflightLateSequence_ClearLineScrollBuffer_Loop:
    move.l  d0, (a0)+
    dbra  d7, SpaceflightLateSequence_ClearLineScrollBuffer_Loop
    rts
SpaceflightLateSequence_SetPriorityAndProject:
    move.w  SpaceflightRecord_FormationAngle(a5), d0
    asr.w  #0x1, d0
    andi.w  #0x7c, d0
    addq.w  #0x4, d0
    move.b  d0, recRenderPriorityBucket(a5)

/*
 * D5.w is 0 or 1: sample byte offset = (angle & $1FE) << D5.
 * Scale is the wrapped word $4000 - sample. Signed integer radius/depth
 * products are shifted left twice before their high words become screen X/Y
 * about ($120,$E0); screen fractions survive. Below angle $100, set the
 * VDP tile-priority bit, not a facing flag. Other attributes stay intact.
 */
SpaceflightLateSequence_ProjectFromScreenCentre:
    cmpi.w  #0x100, SpaceflightRecord_FormationAngle(a5)
    bpl.opt  SpaceflightLateSequence_ProjectFromScreenCentre_AfterTilePriority
    bset  #VDP_TilePriorityHighByteBit, recTileAttributes(a5)
SpaceflightLateSequence_ProjectFromScreenCentre_AfterTilePriority:
    movea.l  #SineQuarterWave, a0
    move.w  SpaceflightRecord_FormationAngle(a5), d0
    andi.w  #TrigWave_OffsetMask, d0
    asl.w  d5, d0
    move.w  (a0, d0.w), d1
    eori.w  #0xffff, d1
    addi.w  #0x4001, d1
    move.w  SpaceflightFormation_Radius(a5), d2
    muls.w  d1, d2
    asl.l  #0x2, d2
    swap  d2
    move.w  SpaceflightFormation_Depth(a5), d3
    muls.w  d1, d3
    asl.l  #0x2, d3
    swap  d3
    addi.w  #0x120, d2
    move.w  d2, recScreenX(a5)
    addi.w  #0xe0, d3
    move.w  d3, recScreenY(a5)
    rts
SpaceflightLateSequence_LoadFrameFromCounter:
    move.w  SpaceflightRecord_FormationAngle(a5), d0
    asr.w  d5, d0
    andi.w  #0xf8, d0
SpaceflightLateSequence_LoadFrameFromCounter_Index:
    ext.l  d0
    movea.l  #SpaceflightLateSequence_FrameRowsByCounter, a0
    adda.l  d0, a0
SpaceflightLateSequence_LoadFrameFromA0:
    move.w  (a0)+, recTileAttributes(a5)
    move.w  (a0)+, recSingleSpriteSizeAndLink(a5)
    move.w  (a0)+, recSingleSpriteOffsets(a5)
    rts
/* Below $100 the row offset is (angle & $F8) - $28 at D5=0.
 * Angles below $28 read preceding ROM code. Only nonzero role below $20
 * overwrites that descriptor; other prefix reads survive. Do not move/clamp. */
SpaceflightLateSequence_LoadFormationFollowerFrame:
    move.w  SpaceflightRecord_FormationAngle(a5), d0
    cmpi.w  #0x100, d0
    bmi.opt  SpaceflightLateSequence_LoadFormationFollowerFrame_LowerHalf
    movea.l  #SpaceflightLateSequence_FrameRowsHigh, a0
    bra.opt  SpaceflightLateSequence_LoadFrameFromA0
SpaceflightLateSequence_LoadFormationFollowerFrame_LowerHalf:
    asr.w  d5, d0
    andi.w  #0xf8, d0
    subi.w  #0x28, d0
    bra.opt  SpaceflightLateSequence_LoadFrameFromCounter_Index

/*
 * Thirty-two eight-byte single-sprite rows: attributes, SAT size/link,
 * signed X/Y offsets, unused pad. Scale6000 uploads tile $300..$3EF;
 * these rows select its 4x4, 3x3, 2x2 and 1x1 shrink frames.
 */
SpaceflightLateSequence_FrameRowsByCounter:
    PaddedSingleSpriteFrame 0x2300,0x0F00,-16,-16
    PaddedSingleSpriteFrame 0x2310,0x0F00,-16,-16
    PaddedSingleSpriteFrame 0x2320,0x0F00,-15,-15
    PaddedSingleSpriteFrame 0x2330,0x0F00,-15,-15
    PaddedSingleSpriteFrame 0x2340,0x0F00,-14,-14
    PaddedSingleSpriteFrame 0x2350,0x0F00,-14,-14
    PaddedSingleSpriteFrame 0x2360,0x0F00,-13,-13
    PaddedSingleSpriteFrame 0x2370,0x0F00,-13,-13
    PaddedSingleSpriteFrame 0x2380,0x0A00,-12,-12
    PaddedSingleSpriteFrame 0x2389,0x0A00,-12,-12
    PaddedSingleSpriteFrame 0x2392,0x0A00,-11,-11
    PaddedSingleSpriteFrame 0x239B,0x0A00,-11,-11
    PaddedSingleSpriteFrame 0x23A4,0x0A00,-10,-10
    PaddedSingleSpriteFrame 0x23AD,0x0A00,-10,-10
    PaddedSingleSpriteFrame 0x23B6,0x0A00,-9,-9
    PaddedSingleSpriteFrame 0x23BF,0x0A00,-9,-9
    PaddedSingleSpriteFrame 0x23C8,0x0500,-8,-8
    PaddedSingleSpriteFrame 0x23CC,0x0500,-8,-8
    PaddedSingleSpriteFrame 0x23D0,0x0500,-7,-7
    PaddedSingleSpriteFrame 0x23D4,0x0500,-7,-7
    PaddedSingleSpriteFrame 0x23D8,0x0500,-6,-6
    PaddedSingleSpriteFrame 0x23DC,0x0500,-6,-6
    PaddedSingleSpriteFrame 0x23E0,0x0500,-5,-5
    PaddedSingleSpriteFrame 0x23E4,0x0500,-5,-5
    PaddedSingleSpriteFrame 0x23E8,0x0000,-4,-4
    PaddedSingleSpriteFrame 0x23E9,0x0000,-4,-4
SpaceflightLateSequence_FrameRowsTail:
    PaddedSingleSpriteFrame 0x23EA,0x0000,-3,-3
    PaddedSingleSpriteFrame 0x23EB,0x0000,-3,-3
SpaceflightLateSequence_FrameRowsHigh:
    PaddedSingleSpriteFrame 0x23EC,0x0000,-2,-2
    PaddedSingleSpriteFrame 0x23ED,0x0000,-2,-2
    PaddedSingleSpriteFrame 0x23EE,0x0000,-1,-1
    PaddedSingleSpriteFrame 0x23EF,0x0000,-1,-1

SpaceflightLateSequence_LoadSmallFrameFromCounter:
    movea.l  #SpaceflightLateSequence_SmallFrameRows, a0
    move.w  SpaceflightRecord_FormationAngle(a5), d0
    cmpi.w  #0x100, d0
    bmi.opt  SpaceflightLateSequence_LoadSmallFrameFromCounter_LowerHalf
    movea.l  #SpaceflightLateSequence_SmallFrameRowHigh, a0
    bra.opt  SpaceflightLateSequence_LoadSmallFrameFromCounter_Indexed
SpaceflightLateSequence_LoadSmallFrameFromCounter_LowerHalf:
    asr.w  #0x3, d0
    andi.w  #0x18, d0
    ext.l  d0
    adda.l  d0, a0
SpaceflightLateSequence_LoadSmallFrameFromCounter_Indexed:
    move.w  (a0)+, recTileAttributes(a5)
    move.w  (a0)+, recSingleSpriteSizeAndLink(a5)
    move.w  (a0)+, recSingleSpriteOffsets(a5)
    rts

/*
 * Four eight-byte rows over Scale8000 tiles $400..$41D. Each loader reads
 * the first six bytes; angle >= $100 selects the last row directly.
 */
SpaceflightLateSequence_SmallFrameRows:
    PaddedSingleSpriteFrame 0x2400,0x0F00,-16,-16
    PaddedSingleSpriteFrame 0x2410,0x0A00,-12,-12
    PaddedSingleSpriteFrame 0x2419,0x0500,-8,-8
SpaceflightLateSequence_SmallFrameRowHigh:
    PaddedSingleSpriteFrame 0x241D,0x0000,-4,-4

/* Eight fixed records C9E0..CC80. Only the leader role is written.
 * The seven loop-back writes deliberately target A5's director parameter,
 * not A0's follower role. Other fields and follower roles are retained. */
SpaceflightLateSequence_BuildFormationFollowerRecords:
    movea.w  #SpaceflightLeaderRecord, a0
    move.w  #SfRole_Leader, SfFollow_RoleFlags(a0)
    move.w  #0x577, recVitality(a0)
    move.w  #0x9, recDamage(a0)
    move.b  #CollisionPolicy_AttackTagMask, recCollisionPolicy(a0)
    move.l  #RecBounds(-16, 16, -14, 14), recSecondaryBoundsLocalTop(a0)
    move.l  #RecBounds(-16, 16, -16, 16), recPrimaryBoundsLocalTop(a0)
    move.w  #SpaceflightFormation_InitialRecords-1, d7
    bra.opt  SpaceflightLateSequence_BuildFormationFollowerRecords_InitializeRecord
SpaceflightLateSequence_BuildFormationFollowerRecords_ClearDirectorParameter:
    move.w  #0x0, recObjectParameter(a5)
SpaceflightLateSequence_BuildFormationFollowerRecords_InitializeRecord:
    move.w  #ObjectSelector_SpaceflightFormationFollower, recType(a0)
    move.w  #RecControl_RenderEnabled, recRenderState(a0)
    lea.l  ObjectRecordSize(a0), a0
    dbra  d7, SpaceflightLateSequence_BuildFormationFollowerRecords_ClearDirectorParameter
    rts
/* Fifteen records C9E0..CF20; CC80/CCE0 receive auxiliary role 2.
 * Only integer screen X is cleared; fractions, vitality and phases survive. */
SpaceflightLateSequence_BuildFifteenPriorityRecords:
    movea.w  #SpaceflightLeaderRecord, a0
    movea.l  #SpaceflightLateSequence_PriorityBytes, a1
    move.w  #SfRole_Leader, SfPrioMem_RoleFlags(a0)
    move.l  #RecBounds(-8, 40, -16, 16), recPrimaryBoundsLocalTop(a0)
    move.w  #SpaceflightFormation_PriorityRecords-1, d7
    bra.opt  SpaceflightLateSequence_BuildFifteenPriorityRecords_InitializeRecord
SpaceflightLateSequence_BuildFifteenPriorityRecords_MarkFollower:
    move.w  #SfRole_Follower, SfPrioMem_RoleFlags(a0)
SpaceflightLateSequence_BuildFifteenPriorityRecords_InitializeRecord:
    move.w  #ObjectSelector_SpaceflightPriorityFormationMember, recType(a0)
    move.w  #RecControl_RenderEnabled, recRenderState(a0)
    move.b  (a1)+, recRenderPriorityBucket(a0)
    clr.w  recScreenX(a0)
    lea.l  ObjectRecordSize(a0), a0
    dbra  d7, SpaceflightLateSequence_BuildFifteenPriorityRecords_MarkFollower
    movea.w  #SpaceflightPriorityRecordTail, a0
    bsr.opt  SpaceflightLateSequence_StampPriorityRecord
    movea.w  #SpaceflightPriorityRecordLast, a0
SpaceflightLateSequence_StampPriorityRecord:
    move.w  #SfRole_Aux, SfPrioMem_RoleFlags(a0)
    move.b  #CollisionMembership_None, recCollisionMembership(a0)
    move.l  #RecBounds(-14, 14, -14, 14), recSecondaryBoundsLocalTop(a0)
    move.w  #0xb, recDamage(a0)
    rts

/*
 * Fifteen priority buckets consumed by the fixed-record builder. The final
 * zero is unused padding, not a sentinel tested by the constructor.
 */
SpaceflightLateSequence_PriorityBytes:
    .byte  0x88,0x88,0x88,0x90,0x90,0x90,0x80,0x80,0x80,0x84,0x84,0x84,0x8C,0x8C,0x8C,0x00

/* Replace the leader and ten following slots CA40..CDA0 in place.
 * Followers retain their phases/vitality; +$5C is a byte offset into the
 * word histories ($10,$20,...,$A0), not a sample number. */
SpaceflightLateSequence_BuildTrailLeaderAndFollowers:
    movea.w  #SpaceflightLeaderRecord, a0
    move.w  #ObjectSelector_SpaceflightLateSequenceTrailLeader, recType(a0)
    clr.w  SfTrailLead_Phase(a0)
    clr.w  recVitality(a0)
    moveq  #0, d0
    move.w  #SpaceflightFormation_TrailFollowers-1, d7
SpaceflightLateSequence_BuildTrailLeaderAndFollowers_NextFollower:
    lea.l  ObjectRecordSize(a0), a0
    addi.w  #0x10, d0
    move.w  #ObjectSelector_SpaceflightLateSequenceTrailFollower, recType(a0)
    move.w  d0, SfTrailFol_TrailIndex(a0)
    dbra  d7, SpaceflightLateSequence_BuildTrailLeaderAndFollowers_NextFollower
    rts
SpaceflightLateSequence_SpawnRadialTargetEffectEveryEighthFrame:
    move.w  SceneFrameCounter.w, d0
    andi.w  #0x7, d0
    bne.opt  SpaceflightLateSequence_SpawnRadialTargetEffectEveryEighthFrame_Return
    jsr  FindFreeRecord_D400.l
    bne.opt  SpaceflightLateSequence_SpawnRadialTargetEffectEveryEighthFrame_Return
    move.w  #ObjectSelector_SpaceflightRadialTargetEffect, recType(a0)
    move.w  #RecControl_RenderEnabled, recRenderState(a0)
    move.w  #0x1e0, SpaceflightRecord_FormationAngle(a0)
    move.w  RandomState.w, d0
    andi.w  #0xff, d0
    subi.w  #0x80, d0
    move.w  d0, SfRadial_Radius(a0)
    movem.l  a0, -(a7)
    jsr  Random_Next.l
    movem.l  (a7)+, a0
    move.w  RandomState.w, d0
    andi.w  #0xff, d0
    subi.w  #0x80, d0
    move.w  d0, SfRadial_Depth(a0)
SpaceflightLateSequence_SpawnRadialTargetEffectEveryEighthFrame_Return:
    rts
SpaceflightLateSequence_SpawnDescendingFormationMemberWhenAdvanced:
    cmpi.w  #0x1f4, SpaceflightLeaderVitality.w
    bpl.opt  SpaceflightLateSequence_SpawnDescendingFormationMemberWhenAdvanced_Return
SpaceflightLateSequence_SpawnDescendingFormationMemberAboveEasy:
    tst.w  DifficultySetting.w
    beq.opt  SpaceflightLateSequence_SpawnDescendingFormationMemberWhenAdvanced_Return
    move.w  SceneFrameCounter.w, d0
    andi.w  #0x3f, d0
    bne.opt  SpaceflightLateSequence_SpawnDescendingFormationMemberWhenAdvanced_Return
    jsr  FindFreeRecord_D400.l
    bne.opt  SpaceflightLateSequence_SpawnDescendingFormationMemberWhenAdvanced_Return
    move.w  #ObjectSelector_SpaceflightDescendingFormationMember, recType(a0)
    move.w  #RecControl_RenderEnabled, recRenderState(a0)
    move.w  #0x1e0, SpaceflightRecord_FormationAngle(a0)
    move.w  RandomState.w, d0
    andi.w  #0xe0, d0
    subi.w  #0x70, d0
    move.w  d0, SfDescMem_Radius(a0)
    move.w  #0xffd0, SfDescMem_Depth(a0)
SpaceflightLateSequence_SpawnDescendingFormationMemberWhenAdvanced_Return:
    rts

/*
 * Advances the formation angle in $54(a5) by $4C(a5) << 7 and then walks
 * the eight records from $FFFFC9E0 laying each one on a spiral: the sine
 * gives its own angle word, the cosine its radius, and both the radius
 * scale in D4 and the angle scale in D6 shrink by $20 per record, so the
 * eight sit on a converging curve rather than a circle.
 */
SpaceflightLateSequence_PlaceRecordsOnSpiral:
    bsr.w  SpaceflightLateSequence_StepFlashOverride
    move.l  SpaceflightController_PlaneVelocity(a5), d0
    asl.l  #0x7, d0
    swap  d0
    add.w  d0, SpaceflightController_FormationAngle(a5)
    andi.w  #0xffe, SpaceflightController_FormationAngle(a5)
    movea.w  #SpaceflightLeaderRecord, a2
    move.l  SpaceflightController_FormationOffset(a5), d3
    move.l  d3, d5
    asr.l  #0x3, d5
    move.w  #0x100, d4
    move.w  #0xf0, d6
    move.w  #0x7, d7
SpaceflightLateSequence_PlaceRecordsOnSpiral_Loop:
    move.w  SpaceflightController_FormationAngle(a5), d0
    bsr.opt  SineFromAngle
    muls.w  d6, d1
    asl.l  #0x2, d1
    swap  d1
    addi.w  #0x100, d1
    andi.w  #TrigWave_OffsetMask, d1
    move.w  d1, SfFollow_Angle(a2)
    move.w  SpaceflightController_FormationAngle(a5), d0
    bsr.opt  CosineFromAngle
    muls.w  d4, d1
    asl.l  #0x3, d1
    move.l  d1, SfFollow_Radius(a2)
    move.l  d3, SfFollow_Depth(a2)
    sub.l  d5, d3
    subi.w  #0x20, d4
    subi.w  #0x20, d6
    lea.l  ObjectRecordSize(a2), a2
    dbra  d7, SpaceflightLateSequence_PlaceRecordsOnSpiral_Loop
    rts

/* D0.W even 12-bit angle -> D1.W signed quarter-wave amplitude; trash A0/D0.
 * Reflection is index XOR $3FE, not a lookup of the absent $400 endpoint. */
SineFromAngle:
    movea.l  #SineQuarterWave, a0
    move.w  d0, d1
    andi.w  #0xffe, d0
    andi.w  #0x3fe, d1
    cmpi.w  #0x400, d0
    bpl.opt  SpaceflightLateSequence_SineFromAngle_ReflectAt0400
    move.w  (a0, d1.w), d1
    rts
SpaceflightLateSequence_SineFromAngle_ReflectAt0400:
    cmpi.w  #0x800, d0
    bpl.opt  SpaceflightLateSequence_SineFromAngle_NegateAt0800
    eori.w  #0x3fe, d1
    move.w  (a0, d1.w), d1
    rts
SpaceflightLateSequence_SineFromAngle_NegateAt0800:
    cmpi.w  #0xc00, d0
    bpl.opt  SpaceflightLateSequence_SineFromAngle_ReflectNegateAt0C00
    move.w  (a0, d1.w), d1
    eori.w  #0xffff, d1
    addq.w  #0x1, d1
    rts
SpaceflightLateSequence_SineFromAngle_ReflectNegateAt0C00:
    eori.w  #0x3fe, d1
    move.w  (a0, d1.w), d0
    moveq  #0, d1
    sub.w  d0, d1
    rts

/* D0.W -> D1.W cosine fold. Uses the same discrete $3FE reflection as sine;
 * do not replace it with continuous trigonometry or an endpoint sample. */
CosineFromAngle:
    movea.l  #SineQuarterWave, a0
    move.w  d0, d1
    andi.w  #0xffe, d0
    andi.w  #0x3fe, d1
    cmpi.w  #0x400, d0
    bpl.opt  SpaceflightLateSequence_CosineFromAngle_ReflectAt0400
    eori.w  #0x3fe, d1
    move.w  (a0, d1.w), d1
    rts
SpaceflightLateSequence_CosineFromAngle_ReflectAt0400:
    cmpi.w  #0x800, d0
    bpl.opt  SpaceflightLateSequence_CosineFromAngle_ReflectNegateAt0800
    move.w  (a0, d1.w), d1
    eori.w  #0xffff, d1
    addq.w  #0x1, d1
    rts
SpaceflightLateSequence_CosineFromAngle_ReflectNegateAt0800:
    cmpi.w  #0xc00, d0
    bpl.opt  SpaceflightLateSequence_CosineFromAngle_DirectAt0C00
    eori.w  #0x3fe, d1
    move.w  (a0, d1.w), d0
    moveq  #0, d1
    sub.w  d0, d1
    rts
SpaceflightLateSequence_CosineFromAngle_DirectAt0C00:
    move.w  (a0, d1.w), d1
    rts
SpaceflightLateSequence_SetFacingFromFrameBit:
    btst  #SceneFrame_ParityBit, SceneFrameCounter_LowByte.w
    bne.opt  SpaceflightLateSequence_SetFacingFromFrameBitSet
    bclr  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    rts
SpaceflightLateSequence_SetFacingFromFrameBitSet:
    bset  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    rts
SpaceflightLateSequence_SpawnFourWithVelocityPairs:
    movea.l  #SpaceflightLateSequence_SpawnVelocityX, a1
    movea.l  #SpaceflightLateSequence_SpawnVelocityY, a2
    moveq  #0, d6
    move.w  #0x3, d7
SpaceflightLateSequence_SpawnFourWithVelocityPairs_Loop:
    jsr  FindFreeRecord_D400.l
    bne.opt  SpaceflightLateSequence_SpawnFourWithVelocityPairs_Return
    move.w  #ObjectSelector_ScriptedAppearance, recType(a0)
    move.l  #AppearanceScript_ImpactFlashPal0, SfScriptApp_Script(a0)
    move.l  (a1, d6.w), recMotionX(a0)
    move.l  (a2, d6.w), recMotionY(a0)
    move.w  SpaceflightLeaderScreenX.w, recScreenX(a0)
    move.w  SpaceflightLeaderScreenY.w, recScreenY(a0)
    addq.w  #0x4, d6
    dbra  d7, SpaceflightLateSequence_SpawnFourWithVelocityPairs_Loop
SpaceflightLateSequence_SpawnFourWithVelocityPairs_Return:
    rts

/*
 * Four X velocities followed by four Y velocities, read as two separate
 * base pointers (A1 and A2) indexed by the same D6, so the pair at index
 * n is one spawn direction: the four corners of a diagonal spread.
 */
SpaceflightLateSequence_SpawnVelocityX:
    .4byte  0x0001C000,0xFFFE4000,0x0001C000,0xFFFE4000
SpaceflightLateSequence_SpawnVelocityY:
    .4byte  0x00010000,0x00010000,0xFFFF0000,0xFFFF0000

SpaceflightLateSequence_SpawnScriptedAppearanceAtSelf:
    cmpi.w  #0x60, SfCtrl_FormOffsetInt.w
    bmi.opt  SpaceflightLateSequence_SpawnScriptedAppearanceAtSelf_Return
    btst  #SceneFrame_ParityBit, SceneFrameCounter_LowByte.w
    bne.opt  SpaceflightLateSequence_SpawnScriptedAppearanceAtSelf_Return
    cmpi.w  #0x80, recScreenX(a5)
    bmi.opt  SpaceflightLateSequence_SpawnScriptedAppearanceAtSelf_Return
    cmpi.w  #0x1c0, recScreenX(a5)
    bpl.opt  SpaceflightLateSequence_SpawnScriptedAppearanceAtSelf_Return
    jsr  FindFreeRecord_D400.l
    bne.opt  SpaceflightLateSequence_SpawnScriptedAppearanceAtSelf_Return
    move.w  #ObjectSelector_ScriptedAppearance, recType(a0)
    move.l  #AppearanceScript_ImpactFlashPal0, SfScriptApp_Script(a0)
    move.l  #-0x48000, recMotionY(a0)
    move.w  recScreenX(a5), recScreenX(a0)
    move.w  recScreenY(a5), recScreenY(a0)
    addi.w  #0x10, recScreenY(a0)
SpaceflightLateSequence_SpawnScriptedAppearanceAtSelf_Return:
    rts
SpaceflightLateSequence_StepFlashOverride:
    movea.w  #SpaceflightLeaderRecord, a0
    tst.w  SpaceflightFlashTimer.w
    bpl.opt  SpaceflightLateSequence_StepFlashOverride_StepActiveFlash
    btst  #CollisionStatus_Damage2SubjectBit, recCollisionStatus(a0)
    beq.opt  SpaceflightLateSequence_StepFlashOverride_ClearAttributes
    move.w  #0x2, SpaceflightFlashTimer.w
SpaceflightLateSequence_StepFlashOverride_ClearAttributes:
    clr.w  SpaceflightFlashAttributes.w
    rts
SpaceflightLateSequence_StepFlashOverride_StepActiveFlash:
    subq.w  #0x1, SpaceflightFlashTimer.w
    move.w  #VDP_TilePalette3, SpaceflightFlashAttributes.w
    rts
SpaceflightLateSequence_StepLeanOffset:
    move.w  SceneFrameCounter.w, d0
    andi.w  #0x3, d0
    bne.opt  SpaceflightLateSequence_StepLeanOffset_Return
    btst  #0x7, SpaceflightLeaderMotionX.w
    bne.opt  SpaceflightLateSequence_StepLeanOffset_MotionXNegative
    tst.l  SpaceflightLeaderMotionX.w
    bne.opt  SpaceflightLateSequence_StepLeanOffset_MotionXNonzero
    cmpi.w  #0xa, SpaceflightLeanOffset.w
    beq.opt  SpaceflightLateSequence_StepLeanOffset_Return
    bpl.opt  SpaceflightLateSequence_StepLeanOffset_Decrement
    bra.opt  SpaceflightLateSequence_StepLeanOffset_Increment
SpaceflightLateSequence_StepLeanOffset_MotionXNonzero:
    tst.w  SpaceflightLeanOffset.w
    bpl.opt  SpaceflightLateSequence_StepLeanOffset_Decrement
    cmpi.w  #0xfffe, SpaceflightLeanOffset.w
    bmi.opt  SpaceflightLateSequence_StepLeanOffset_Return
SpaceflightLateSequence_StepLeanOffset_Decrement:
    subq.w  #0x1, SpaceflightLeanOffset.w
    rts
SpaceflightLateSequence_StepLeanOffset_MotionXNegative:
    tst.w  SpaceflightLeanOffset.w
    bmi.opt  SpaceflightLateSequence_StepLeanOffset_Increment
    cmpi.w  #0xe, SpaceflightLeanOffset.w
    bpl.opt  SpaceflightLateSequence_StepLeanOffset_Return
SpaceflightLateSequence_StepLeanOffset_Increment:
    addq.w  #0x1, SpaceflightLeanOffset.w
SpaceflightLateSequence_StepLeanOffset_Return:
    rts
/* Integrate the leader's 16.16 position, fan projection angles and publish
 * dependent integer anchors. Member low fractions survive WORD writes;
 * member handlers project those anchors into screen coordinates later.
 * The final full Y-position overwrite affects the next call, not these anchors.
 */
SpaceflightLateSequence_MoveLeaderRecord:
    movea.w  #SpaceflightLeaderRecord, a0
    move.l  recMotionX(a0), d0
    add.l  d0, SpaceflightLeaderPositionXField(a0)
    move.l  recMotionY(a0), d1
    add.l  d1, SpaceflightLeaderPositionYField(a0)
    bsr.w  SpaceflightLateSequence_StepFlashOverride
    bsr.w  SpaceflightLateSequence_FanAngleToFollowers
    bsr.opt  SpaceflightLateSequence_StepLeanOffset
    movea.w  #SpaceflightLeaderRecord, a0
    move.w  SpaceflightLeanOffset.w, d0
    move.w  SpaceflightLeaderPositionXField(a0), SpaceflightLeaderDisplayX.w
    add.w  d0, SpaceflightLeaderDisplayX.w
    move.w  SpaceflightLeaderPositionYField(a0), SpaceflightLeaderDisplayY.w
    addi.w  #0x1c, SpaceflightLeaderDisplayY.w
    asl.w  #0x1, d0
    move.w  SpaceflightLeaderPositionXField(a0), SpaceflightLeaderDisplayXFar.w
    add.w  d0, SpaceflightLeaderDisplayXFar.w
    move.w  SpaceflightLeaderPositionYField(a0), SpaceflightLeaderDisplayYFar.w
    addi.w  #0x38, SpaceflightLeaderDisplayYFar.w
    movea.l  #SineTable, a0
    movea.l  #CosineTable, a1
    move.w  SpaceflightFormationAngleTarget3.w, d0
    andi.w  #TrigWave_OffsetMask, d0
    move.w  (a0, d0.w), d1
    move.w  (a1, d0.w), d2
    ext.l  d1
    ext.l  d2
    asl.l  #0x5, d1
    asl.l  #0x5, d2
    swap  d1
    swap  d2
    add.w  SpaceflightLeaderDisplayY.w, d1
    add.w  SpaceflightLeaderDisplayX.w, d2
    subi.w  #0xa, d1
    move.w  d1, SpaceflightFormationMember3_FormationDepth.w
    move.w  d2, SpaceflightFormationMember3_FormationRadius.w
    move.w  SpaceflightFormationAngleTarget7.w, d0
    andi.w  #TrigWave_OffsetMask, d0
    move.w  (a0, d0.w), d1
    move.w  (a1, d0.w), d2
    ext.l  d1
    ext.l  d2
    asl.l  #0x7, d1
    asl.l  #0x7, d2
    swap  d1
    swap  d2
    add.w  SpaceflightFormationMember3_FormationDepth.w, d1
    add.w  SpaceflightFormationMember3_FormationRadius.w, d2
    move.w  d1, SpaceflightFormationMember4_FormationDepth.w
    move.w  d2, SpaceflightFormationMember4_FormationRadius.w
    addi.w  #0x70, d0
    andi.w  #TrigWave_OffsetMask, d0
    move.w  (a0, d0.w), d1
    move.w  (a1, d0.w), d2
    ext.l  d1
    ext.l  d2
    asl.l  #0x7, d1
    asl.l  #0x7, d2
    swap  d1
    swap  d2
    add.w  SpaceflightFormationMember4_FormationDepth.w, d1
    add.w  SpaceflightFormationMember4_FormationRadius.w, d2
    move.w  d1, SpaceflightFormationMember5_FormationDepth.w
    move.w  d2, SpaceflightFormationMember5_FormationRadius.w
    btst  #SfAngle_SweepActiveBit, SpaceflightFormationAnglePhaseFlags.w
    beq.opt  SpaceflightLateSequence_MoveLeaderRecord_Member6UseBaseAngle
    move.w  SpaceflightFormationAngleSweepA.w, d0
    bra.opt  SpaceflightLateSequence_MoveLeaderRecord_Member6Project
SpaceflightLateSequence_MoveLeaderRecord_Member6UseBaseAngle:
    move.w  SpaceflightFormationAngleTarget2.w, d0
SpaceflightLateSequence_MoveLeaderRecord_Member6Project:
    andi.w  #TrigWave_OffsetMask, d0
    move.w  (a0, d0.w), d1
    move.w  (a1, d0.w), d2
    ext.l  d1
    ext.l  d2
    asl.l  #0x5, d1
    asl.l  #0x5, d2
    swap  d1
    swap  d2
    add.w  SpaceflightLeaderDisplayY.w, d1
    add.w  SpaceflightLeaderDisplayX.w, d2
    subi.w  #0xa, d1
    move.w  d1, SpaceflightFormationMember6_FormationDepth.w
    move.w  d2, SpaceflightFormationMember6_FormationRadius.w
    btst  #SfAngle_SweepActiveBit, SpaceflightFormationAnglePhaseFlags.w
    beq.opt  SpaceflightLateSequence_MoveLeaderRecord_Member7UseBaseAngle
    move.w  SpaceflightFormationAngleSweepB.w, d0
    bra.opt  SpaceflightLateSequence_MoveLeaderRecord_Member7Project
SpaceflightLateSequence_MoveLeaderRecord_Member7UseBaseAngle:
    move.w  SpaceflightFormationAngleTarget6.w, d0
SpaceflightLateSequence_MoveLeaderRecord_Member7Project:
    andi.w  #TrigWave_OffsetMask, d0
    move.w  (a0, d0.w), d1
    move.w  (a1, d0.w), d2
    ext.l  d1
    ext.l  d2
    asl.l  #0x7, d1
    asl.l  #0x7, d2
    swap  d1
    swap  d2
    add.w  SpaceflightFormationMember6_FormationDepth.w, d1
    add.w  SpaceflightFormationMember6_FormationRadius.w, d2
    move.w  d1, SpaceflightFormationMember7_FormationDepth.w
    move.w  d2, SpaceflightFormationMember7_FormationRadius.w
    btst  #SfAngle_SkipM8OffsetBit, SpaceflightFormationAnglePhaseFlags.w
    bne.opt  SpaceflightLateSequence_MoveLeaderRecord_Member8Project
    addi.w  #0x70, d0
    andi.w  #TrigWave_OffsetMask, d0
SpaceflightLateSequence_MoveLeaderRecord_Member8Project:
    move.w  (a0, d0.w), d1
    move.w  (a1, d0.w), d2
    ext.l  d1
    ext.l  d2
    asl.l  #0x7, d1
    asl.l  #0x7, d2
    swap  d1
    swap  d2
    add.w  SpaceflightFormationMember7_FormationDepth.w, d1
    add.w  SpaceflightFormationMember7_FormationRadius.w, d2
    move.w  d1, SpaceflightFormationMember8_FormationDepth.w
    move.w  d2, SpaceflightFormationMember8_FormationRadius.w
    move.w  SpaceflightFormationAngleTarget0.w, d0
    andi.w  #TrigWave_OffsetMask, d0
    move.w  (a0, d0.w), d1
    move.w  (a1, d0.w), d2
    ext.l  d1
    ext.l  d2
    asl.l  #0x6, d1
    asl.l  #0x6, d2
    move.l  d1, d3
    move.l  d2, d4
    swap  d1
    swap  d2
    add.w  SpaceflightLeaderDisplayYFar.w, d1
    add.w  SpaceflightLeaderDisplayXFar.w, d2
    move.w  d1, SpaceflightFormationMember9_FormationDepth.w
    move.w  d2, SpaceflightFormationMember9_FormationRadius.w
    asl.l  #0x1, d3
    asl.l  #0x1, d4
    swap  d3
    swap  d4
    add.w  SpaceflightFormationMember9_FormationDepth.w, d3
    add.w  SpaceflightFormationMember9_FormationRadius.w, d4
    move.w  d3, SpaceflightFormationMember10_FormationDepth.w
    move.w  d4, SpaceflightFormationMember10_FormationRadius.w
    move.w  SpaceflightFormationAngleTarget4.w, d0
    andi.w  #TrigWave_OffsetMask, d0
    move.w  (a0, d0.w), d1
    move.w  (a1, d0.w), d2
    ext.l  d1
    ext.l  d2
    asl.l  #0x7, d1
    asl.l  #0x7, d2
    swap  d1
    swap  d2
    add.w  SpaceflightFormationMember10_FormationDepth.w, d1
    add.w  SpaceflightFormationMember10_FormationRadius.w, d2
    move.w  d1, SpaceflightFormationMember11_FormationDepth.w
    move.w  d2, SpaceflightFormationMember11_FormationRadius.w
    move.w  SpaceflightFormationAngleTarget1.w, d0
    andi.w  #TrigWave_OffsetMask, d0
    move.w  (a0, d0.w), d1
    move.w  (a1, d0.w), d2
    ext.l  d1
    ext.l  d2
    asl.l  #0x6, d1
    asl.l  #0x6, d2
    move.l  d1, d3
    move.l  d2, d4
    swap  d1
    swap  d2
    add.w  SpaceflightLeaderDisplayYFar.w, d1
    add.w  SpaceflightLeaderDisplayXFar.w, d2
    move.w  d1, SpaceflightFormationMember12_FormationDepth.w
    move.w  d2, SpaceflightFormationMember12_FormationRadius.w
    asl.l  #0x1, d3
    asl.l  #0x1, d4
    swap  d3
    swap  d4
    add.w  SpaceflightFormationMember12_FormationDepth.w, d3
    add.w  SpaceflightFormationMember12_FormationRadius.w, d4
    move.w  d3, SpaceflightFormationMember13_FormationDepth.w
    move.w  d4, SpaceflightFormationMember13_FormationRadius.w
    move.w  SpaceflightFormationAngleTarget5.w, d0
    andi.w  #TrigWave_OffsetMask, d0
    move.w  (a0, d0.w), d1
    move.w  (a1, d0.w), d2
    ext.l  d1
    ext.l  d2
    asl.l  #0x7, d1
    asl.l  #0x7, d2
    swap  d1
    swap  d2
    add.w  SpaceflightFormationMember13_FormationDepth.w, d1
    add.w  SpaceflightFormationMember13_FormationRadius.w, d2
    move.w  d1, SpaceflightFormationMember14_FormationDepth.w
    move.w  d2, SpaceflightFormationMember14_FormationRadius.w
    /* Publish this call's anchors first, then overwrite the leader's full
     * Y POSITION for the next integration. MotionY is unchanged. */
    btst  #SceneFrame_4FrameToggleBit, SceneFrameCounter_LowByte.w
    bne.opt  SpaceflightLateSequence_SetLeaderVerticalPositionPositive
    move.l  #-0x10000, SpaceflightLeaderPositionY.w
    rts
SpaceflightLateSequence_SetLeaderVerticalPositionPositive:
    move.l  #0x20000, SpaceflightLeaderPositionY.w
    rts

/*
 * Fans the leader's angle in $50(a0) out to the fifteen formation records
 * in five groups, each offset by $8, -$4 or $8 from the last - so the
 * followers trail the leader in staggered ranks instead of sharing its
 * phase.  The `SpaceflightFormationMemberN_FormationAngle` aliases are the
 * shared-record +$50 fields; their write order is RAM order, not rank order.
 */
SpaceflightLateSequence_FanAngleToFollowers:
    movea.w  #SpaceflightLeaderRecord, a0
    move.w  SpaceflightRecord_FormationAngle(a0), d0
    move.w  d0, SpaceflightFormationMember1_FormationAngle.w
    move.w  d0, SpaceflightFormationMember2_FormationAngle.w
    subq.w  #0x8, d0
    move.w  d0, SpaceflightFormationMember6_FormationAngle.w
    move.w  d0, SpaceflightFormationMember7_FormationAngle.w
    move.w  d0, SpaceflightFormationMember8_FormationAngle.w
    addq.w  #0x4, d0
    move.w  d0, SpaceflightFormationMember9_FormationAngle.w
    move.w  d0, SpaceflightFormationMember10_FormationAngle.w
    move.w  d0, SpaceflightFormationMember11_FormationAngle.w
    addq.w  #0x8, d0
    move.w  d0, SpaceflightFormationMember12_FormationAngle.w
    move.w  d0, SpaceflightFormationMember13_FormationAngle.w
    move.w  d0, SpaceflightFormationMember14_FormationAngle.w
    addq.w  #0x4, d0
    move.w  d0, SpaceflightFormationMember3_FormationAngle.w
    move.w  d0, SpaceflightFormationMember4_FormationAngle.w
    move.w  d0, SpaceflightFormationMember5_FormationAngle.w
    rts
SpaceflightLateSequence_MirrorFormationX:
    movea.w  #SpaceflightFormationRadiusFieldBase, a0
    move.w  #0xe, d7
SpaceflightLateSequence_MirrorFormationRadiiLoop:
    neg.l  (a0)
    lea.l  ObjectRecordSize(a0), a0
    dbra  d7, SpaceflightLateSequence_MirrorFormationRadiiLoop
    rts
/* Five LONG-pointer offsets: initialize -> A -> B -> C -> D -> initialize.
 * All eight targets wrap with $1FE. A/C advance only on equality to $60;
 * B/D on equality to $C0, not a crossing test. D re-enters initialization,
 * leaving phase A; B seeds the exchanged pair layout before phase C. */
SpaceflightLateSequence_DispatchFormationAnglePhase:
    movea.w  SpaceflightFormationAnglePhase.w, a0
    movea.l  SpaceflightLateSequence_FormationAnglePhaseTable(pc, a0.w), a0
    jmp  (a0)

SpaceflightLateSequence_FormationAnglePhaseTable:
    .4byte  SpaceflightLateSequence_InitializeFormationAngleTargets /* phase $00 */
    .4byte  SpaceflightLateSequence_AdvanceFormationAngleSweepA /* phase $04 */
    .4byte  SpaceflightLateSequence_AdvanceFormationAngleSweepB /* phase $08 */
    .4byte  SpaceflightLateSequence_AdvanceFormationAngleSweepC /* phase $0C */
    .4byte  SpaceflightLateSequence_AdvanceFormationAngleSweepD /* phase $10 */

SpaceflightLateSequence_InitializeFormationAngleTargets:
    /* BCLR tests byte bit 0 (WORD bit 8); conditional pair reset keeps the
     * other flag bits and low byte. */
    move.w  #SfAnglePhase_SweepA, SpaceflightFormationAnglePhase.w
    move.w  #0x1c0, SpaceflightFormationAngleTarget2.w
    move.w  #0x1e0, SpaceflightFormationAngleTarget6.w
    move.w  #0xc0, SpaceflightFormationAngleTarget3.w
    move.w  #0xc0, SpaceflightFormationAngleTarget7.w
    move.w  #0xc0, SpaceflightFormationAngleTarget0.w
    move.w  #0x40, SpaceflightFormationAngleTarget4.w
    move.w  #0x20, SpaceflightFormationAngleTarget1.w
    move.w  #0x1c0, SpaceflightFormationAngleTarget5.w
    bclr  #SfAngle_ResetSweepPairBit, SpaceflightFormationAnglePhaseFlags.w
    beq.opt  SpaceflightLateSequence_InitializeFormationAngleTargets_KeepDefaultPair
    move.w  #0x1c0, SpaceflightFormationAngleSweepA.w
    move.w  #0x1e0, SpaceflightFormationAngleSweepB.w
SpaceflightLateSequence_InitializeFormationAngleTargets_KeepDefaultPair:
    rts
SpaceflightLateSequence_AdvanceFormationAngleSweepA:
    addi.w  #0x14, SpaceflightFormationAngleTarget2.w
    addi.w  #0x10, SpaceflightFormationAngleTarget6.w
    subi.w  #0xc, SpaceflightFormationAngleTarget3.w
    subi.w  #0xc, SpaceflightFormationAngleTarget7.w
    subi.w  #0xc, SpaceflightFormationAngleTarget0.w
    addq.w  #0x4, SpaceflightFormationAngleTarget4.w
    addi.w  #0x1c, SpaceflightFormationAngleTarget1.w
    addi.w  #0xc, SpaceflightFormationAngleTarget5.w
    bsr.w  SpaceflightLateSequence_WrapFormationAngleTargets
    cmpi.w  #0x60, SpaceflightFormationAngleTarget2.w
    bne.opt  SpaceflightLateSequence_AdvanceFormationAngleSweepA_WaitForThreshold
    addq.w  #0x4, SpaceflightFormationAnglePhase.w
SpaceflightLateSequence_AdvanceFormationAngleSweepA_WaitForThreshold:
    rts
SpaceflightLateSequence_AdvanceFormationAngleSweepB:
    subi.w  #0x10, SpaceflightFormationAngleTarget3.w
    subi.w  #0x14, SpaceflightFormationAngleTarget7.w
    addi.w  #0xc, SpaceflightFormationAngleTarget2.w
    addi.w  #0x10, SpaceflightFormationAngleTarget6.w
    subq.w  #0x8, SpaceflightFormationAngleTarget0.w
    subi.w  #0x14, SpaceflightFormationAngleTarget4.w
    subq.w  #0x8, SpaceflightFormationAngleTarget1.w
    addi.w  #0x10, SpaceflightFormationAngleTarget5.w
    bsr.w  SpaceflightLateSequence_WrapFormationAngleTargets
    cmpi.w  #0xc0, SpaceflightFormationAngleTarget2.w
    bne.opt  SpaceflightLateSequence_AdvanceFormationAngleSweepB_WaitForThreshold
    addq.w  #0x4, SpaceflightFormationAnglePhase.w
    move.w  #0x1c0, SpaceflightFormationAngleTarget3.w
    move.w  #0x1e0, SpaceflightFormationAngleTarget7.w
    move.w  #0xc0, SpaceflightFormationAngleTarget2.w
    move.w  #0xc0, SpaceflightFormationAngleTarget6.w
    move.w  #0xc0, SpaceflightFormationAngleTarget1.w
    move.w  #0x40, SpaceflightFormationAngleTarget5.w
    move.w  #0x20, SpaceflightFormationAngleTarget0.w
    move.w  #0x1c0, SpaceflightFormationAngleTarget4.w
SpaceflightLateSequence_AdvanceFormationAngleSweepB_WaitForThreshold:
    rts
SpaceflightLateSequence_AdvanceFormationAngleSweepC:
    addi.w  #0x14, SpaceflightFormationAngleTarget3.w
    addi.w  #0x10, SpaceflightFormationAngleTarget7.w
    subi.w  #0xc, SpaceflightFormationAngleTarget2.w
    subi.w  #0xc, SpaceflightFormationAngleTarget6.w
    subi.w  #0xc, SpaceflightFormationAngleTarget1.w
    addq.w  #0x4, SpaceflightFormationAngleTarget5.w
    addi.w  #0x1c, SpaceflightFormationAngleTarget0.w
    addi.w  #0xc, SpaceflightFormationAngleTarget4.w
    bsr.opt  SpaceflightLateSequence_WrapFormationAngleTargets
    cmpi.w  #0x60, SpaceflightFormationAngleTarget3.w
    bne.opt  SpaceflightLateSequence_AdvanceFormationAngleSweepC_WaitForThreshold
    addq.w  #0x4, SpaceflightFormationAnglePhase.w
SpaceflightLateSequence_AdvanceFormationAngleSweepC_WaitForThreshold:
    rts
SpaceflightLateSequence_AdvanceFormationAngleSweepD:
    subi.w  #0x10, SpaceflightFormationAngleTarget2.w
    subi.w  #0x14, SpaceflightFormationAngleTarget6.w
    addi.w  #0xc, SpaceflightFormationAngleTarget3.w
    addi.w  #0x10, SpaceflightFormationAngleTarget7.w
    subq.w  #0x8, SpaceflightFormationAngleTarget1.w
    subi.w  #0x14, SpaceflightFormationAngleTarget5.w
    subq.w  #0x8, SpaceflightFormationAngleTarget0.w
    addi.w  #0x10, SpaceflightFormationAngleTarget4.w
    bsr.opt  SpaceflightLateSequence_WrapFormationAngleTargets
    cmpi.w  #0xc0, SpaceflightFormationAngleTarget3.w
    beq.w  SpaceflightLateSequence_InitializeFormationAngleTargets
    rts
SpaceflightLateSequence_WrapFormationAngleTargets:
    move.w  #TrigWave_OffsetMask, d0
    and.w  d0, SpaceflightFormationAngleTarget2.w
    and.w  d0, SpaceflightFormationAngleTarget6.w
    and.w  d0, SpaceflightFormationAngleTarget3.w
    and.w  d0, SpaceflightFormationAngleTarget7.w
    and.w  d0, SpaceflightFormationAngleTarget0.w
    and.w  d0, SpaceflightFormationAngleTarget4.w
    and.w  d0, SpaceflightFormationAngleTarget1.w
    and.w  d0, SpaceflightFormationAngleTarget5.w
    rts

/*
 * Steering window is formation X integer [0,$80); the added $200 only
 * biases the comparisons. Accelerate by $800 using the signed +$9018 latch
 * and VX's high-byte sign bit. This is not the trail swing's low-bit latch.
 */
SpaceflightLateSequence_HoldLeaderXInWindow:
    movea.w  #SpaceflightLeaderRecord, a0
    move.w  SpaceflightLeaderPositionXField(a0), d0
    addi.w  #0x200, d0
    cmpi.w  #0x280, d0
    bpl.opt  SpaceflightLateSequence_HoldLeaderX_CorrectAboveWindow
    cmpi.w  #0x200, d0
    bmi.opt  SpaceflightLateSequence_HoldLeaderX_CorrectBelowWindow
    tst.w  SpaceflightLeaderSteeringLatch.w
    bmi.opt  SpaceflightLateSequence_HoldLeaderX_NegativeSteering
    btst  #0x7, recMotionX(a0)
    bne.opt  SpaceflightLateSequence_HoldLeaderX_AcceleratePositive
    subq.w  #0x1, SpaceflightLeaderSteeringLatch.w
    beq.opt  SpaceflightLateSequence_HoldLeaderX_RandomizeSteering
SpaceflightLateSequence_HoldLeaderX_AcceleratePositive:
    cmpi.l  #0x20000, recMotionX(a0)
    bpl.opt  SpaceflightLateSequence_HoldLeaderX_ReturnAtLimit
    addi.l  #0x800, recMotionX(a0)
    rts
SpaceflightLateSequence_HoldLeaderX_NegativeSteering:
    btst  #0x7, recMotionX(a0)
    beq.opt  SpaceflightLateSequence_HoldLeaderX_AccelerateNegative
    addq.w  #0x1, SpaceflightLeaderSteeringLatch.w
    beq.opt  SpaceflightLateSequence_HoldLeaderX_RandomizeSteering
SpaceflightLateSequence_HoldLeaderX_AccelerateNegative:
    cmpi.l  #-0x20000, recMotionX(a0)
    bmi.opt  SpaceflightLateSequence_HoldLeaderX_ReturnAtLimit
    subi.l  #0x800, recMotionX(a0)
    rts
SpaceflightLateSequence_HoldLeaderX_CorrectBelowWindow:
    move.w  #0x1, SpaceflightLeaderSteeringLatch.w
    addi.l  #0x800, recMotionX(a0)
    rts
SpaceflightLateSequence_HoldLeaderX_CorrectAboveWindow:
    move.w  #0xffff, SpaceflightLeaderSteeringLatch.w
    subi.l  #0x800, recMotionX(a0)
    rts
SpaceflightLateSequence_HoldLeaderX_RandomizeSteering:
    btst  #0x0, RandomState_Byte1.w
    bne.opt  SpaceflightLateSequence_HoldLeaderX_SetNegativeSteering
    move.w  #0x18, SpaceflightLeaderSteeringLatch.w
    rts
SpaceflightLateSequence_HoldLeaderX_SetNegativeSteering:
    move.w  #0xffe8, SpaceflightLeaderSteeringLatch.w
SpaceflightLateSequence_HoldLeaderX_ReturnAtLimit:
    rts
SpaceflightLateSequence_AwardInitialFormationDefeat:
    /* D0 is packed BCD 12504, not binary points. Credit uses the leader's
     * collision-policy player bits; a negative vitality overrides movement. */
    tst.w  SpaceflightLeaderVitality.w
    bpl.opt  SpaceflightLateSequence_AwardInitialFormationDefeat_NotDefeated
    move.b  SpaceflightLeaderCollisionPolicy.w, recCollisionPolicy(a5)
    move.l  #0x12504, d0 /* 12,504 pts (BCD) */
    jsr  AwardScore.l
    move.w  #SfCtrl_Phase_DropDebris, SpaceflightController_Phase(a5)
    move.w  #0xc0, SpaceflightController_Countdown(a5)
SpaceflightLateSequence_AwardInitialFormationDefeat_NotDefeated:
    rts
SpaceflightLateSequence_AwardDefeatScore35008:
    tst.w  SpaceflightLeaderVitality.w
    bpl.opt  SpaceflightLateSequence_AwardDefeatScore35008_NotDefeated
    move.b  SpaceflightLeaderCollisionPolicy.w, recCollisionPolicy(a5)
    move.l  #0x35008, d0 /* 35,008 pts (BCD) */
    jsr  AwardScore.l
    move.w  #SfCtrl_Phase_DefeatDebris, SpaceflightController_Phase(a5)
    move.w  #0xc0, SpaceflightController_Countdown(a5)
SpaceflightLateSequence_AwardDefeatScore35008_NotDefeated:
    rts
SpaceflightLateSequence_SpawnGravityScriptAppearanceAlternateEveryOtherFrame:
    jsr  RequestSoundCAEveryEighthFrame.l
    btst  #SceneFrame_ParityBit, SceneFrameCounter_LowByte.w
    bne.opt  SpaceflightLateSequence_ReturnAfterGravityScriptAppearanceAlternateSpawn
    jsr  FindFreeRecord_D400.l
    bne.opt  SpaceflightLateSequence_ReturnAfterGravityScriptAppearanceAlternateSpawn
    movea.w  #SpaceflightLeaderRecord, a1
    move.w  #ObjectSelector_GravityScriptAppearanceAlternate, recType(a0)
    move.l  #AppearanceScript_BurstPal0, SfGravApp_Script(a0)
    cmpi.w  #0x80, SpaceflightLeaderFormationAngle.w
    bmi.opt  SpaceflightLateSequence_InitializeGravityScriptAppearanceAlternateSpawn
    move.l  #AppearanceScript_SparkPal0Fade, SfGravApp_Script(a0)
SpaceflightLateSequence_InitializeGravityScriptAppearanceAlternateSpawn:
    move.w  recScreenX(a1), recScreenX(a0)
    move.w  recScreenY(a1), recScreenY(a0)
    subi.w  #0xc, recScreenY(a0)
    move.w  RandomState.w, d0
    ext.l  d0
    addi.l  #-0x20000, d0
    move.l  d0, recMotionY(a0)
    move.l  #0x68000, recMotionX(a0)
    movem.l  a5, -(a7)
    movea.w  a0, a5
    jsr  ScriptedAppearance_Update.l
    move.b  #0x8, recRenderPriorityBucket(a5)
    movem.l  (a7)+, a5
SpaceflightLateSequence_ReturnAfterGravityScriptAppearanceAlternateSpawn:
    rts
SpaceflightLateSequence_LoadFrameFromScriptSteps:
    move.w  #RecControl_RenderEnabled, recRenderState(a5)
    movea.l  #AppearanceScriptStep_SpaceflightLateSequenceController_02, a0
    move.w  SceneFrameCounter.w, d0
    asl.w  #0x2, d0
    andi.w  #0x18, d0
    ext.l  d0
    adda.l  d0, a0
    move.w  (a0)+, recTileAttributes(a5)
    move.w  (a0)+, recSingleSpriteSizeAndLink(a5)
    move.w  (a0)+, recSingleSpriteOffsets(a5)
    move.w  #0x120, recScreenX(a5)
    move.w  #0xe0, recScreenY(a5)
    move.b  #0x8, recRenderPriorityBucket(a5)
    rts

/*
 * Subtract $400 from the word timer, then publish its signed amplitude as
 * plane velocity. BTST on the high byte tests word bit 10, toggling sign
 * each normal decrement. Zero and negative expiry both return Z=1 after
 * writing zero velocity; callers use that flag to advance the scene.
 */
SpaceflightLateSequence_StepPlaneShake:
    subi.w  #0x400, SpaceflightController_ShakeAmplitude(a5)
    bpl.opt  SpaceflightLateSequence_StepPlaneShake_ApplyPhase
    clr.l  SpaceflightController_PlaneVelocity(a5)
    rts
SpaceflightLateSequence_StepPlaneShake_ApplyPhase:
    move.w  SpaceflightController_ShakeAmplitude(a5), d0
    ext.l  d0
    moveq  #0, d1
    btst  #SfShake_SignToggleBit, SpaceflightController_ShakeAmplitude(a5)
    bne.opt  SpaceflightLateSequence_StepPlaneShake_SetPositiveVelocity
    sub.l  d0, d1
    move.l  d1, SpaceflightController_PlaneVelocity(a5)
    rts
SpaceflightLateSequence_StepPlaneShake_SetPositiveVelocity:
    move.l  d0, SpaceflightController_PlaneVelocity(a5)
    rts
SpaceflightLateSequence_StartPlaneShakeWithSoundD1:
    move.l  #-0x2000, SpaceflightController_PlaneVelocity(a5)
    move.w  #0x4000, SpaceflightController_ShakeAmplitude(a5)
    move.b  #0xd1, d0
    jmp  SoundCommandQueue_Enqueue.l
SpaceflightLateSequence_LoadPaletteRun:
    movea.w  #CurrentPaletteBuffer+0x38, a1
    moveq  #3, d7
SpaceflightLateSequence_LoadPaletteRun_CopyLoop:
    move.w  (a0)+, (a1)+
    dbra  d7, SpaceflightLateSequence_LoadPaletteRun_CopyLoop
    rts

/* Two four-color runs for current palette line 1, entries C..F. Bright
 * selects the trail handoff; dim selects the final mesh. Neither updates
 * the target palette or submits CRAM directly.
 * @developer_asset assets/source/palettes/standalone/spaceflight_late_sequence_palette_runs.json $05512C $05513C
 */
SpaceflightLateSequence_PaletteRunDim:
    .incbin "../../../assets/generated/palettes/spaceflight_late_sequence_palette_runs.bin",0x0,0x8
SpaceflightLateSequence_PaletteRunBright:
    .incbin "../../../assets/generated/palettes/spaceflight_late_sequence_palette_runs.bin",0x8,0x8

/*
 * Set all four signed line offsets from countdown bits 2-4, then fade LOW
 * channels only ($8000). PaletteFade_SetTargetAndStep would overwrite the
 * CHANNEL mask with $E000, not the target palette or line offsets.
 */
SpaceflightLateSequence_FadeAllLinesFromTimer:
    move.w  SpaceflightController_Countdown(a5), d0
    andi.w  #0x1c, d0
    asr.w  #0x2, d0
    move.w  d0, PaletteEffectLine0Value.w
    move.w  d0, PaletteEffectLine1Value.w
    move.w  d0, PaletteEffectLine2Value.w
    move.w  d0, PaletteEffectLine3Value.w
    move.w  #0x8000, PaletteEffectStep.w
    jmp  PaletteFade_Step.l
SpaceflightLateSequence_ClearHIntLineTable:
    movea.w  #SpaceflightLateSequence_HIntStreamBase, a0
    moveq  #0, d0
    move.w  #SpaceflightLateSequence_HIntClearLongs-1, d7
SpaceflightLateSequence_ClearHIntLineTable_Loop:
    move.l  d0, (a0)+
    dbra  d7, SpaceflightLateSequence_ClearHIntLineTable_Loop
    rts

/*
 * Write count+1 WORD pairs from $96C0 outwards (DBRA is inclusive):
 * left predecrements with $48+j; right postincrements with $47-j. A
 * negative count writes nothing. The normal $C0 count reaches $78, so
 * writes extend left to $95CE, OUTSIDE the $9600..$97FF clear window.
 * The interrupt owner installs Plane-A VScroll and starts A6 at $9600;
 * the director only prepares RAM and requests/clears the mode.
 */
SpaceflightLateSequence_BuildHIntLineWedge:
    move.w  SfCtrl_StarWedgePairsM1(a5), d7
    bmi.opt  SpaceflightLateSequence_BuildHIntLineWedge_NoRows
    move.w  #0x48, d0
    move.w  #0x47, d1
    movea.w  #SpaceflightLateSequence_HIntWedgeCenter, a0
    movea.w  a0, a1
SpaceflightLateSequence_BuildHIntLineWedge_Loop:
    move.w  d0, -(a0)
    move.w  d1, (a1)+
    addq.w  #0x1, d0
    subq.w  #0x1, d1
    dbra  d7, SpaceflightLateSequence_BuildHIntLineWedge_Loop
SpaceflightLateSequence_BuildHIntLineWedge_NoRows:
    rts
/* @input A5.l fixed $0420 member; +$48/+$4C 16.16, +$50 angle $000..$1FE
 * @trash A0 D0 D1 D2 D3 D5
 * @preserve D4 D6 D7 A1 A2 A3 A4 A5 A6
 * @effect projects integer X/Y, frame/priority and role collision; may emit $0100
 * @note Role zero retains collision membership. Cleanup belongs to director.
 *       Low-angle role frame uses VRAM $420..$42F; no public CCR result.
 */
SpaceflightLateSequenceFormationFollower_Update:
    moveq  #0, d5
    bsr.w  SpaceflightLateSequence_LoadFormationFollowerFrame
    clr.w  d5
    bsr.w  SpaceflightLateSequence_SetPriorityAndProject
    tst.w  SfFollow_RoleFlags(a5)
    beq.opt  SpaceflightLateSequenceFormationFollower_Update_FinalizeTileAttributes
    cmpi.w  #0x20, SfFollow_Angle(a5)
    bpl.opt  SpaceflightLateSequenceFormationFollower_Update_DisableCollision
    move.b  #(1<<CollisionList2Bit|1<<CollisionList3Bit), recCollisionMembership(a5)
    move.w  #0x420|VDP_TilePriority|VDP_TilePalette1, recTileAttributes(a5)
    move.w  #SingleSprite_Size32x32, recSingleSpriteSizeAndLink(a5)
    move.w  #SingleSprite_Center32x32, recSingleSpriteOffsets(a5)
    move.w  SpaceflightFlashAttributes.w, d0
    or.w  d0, recTileAttributes(a5)
    cmpi.w  #SfCtrl_Phase_LowerRight, SpaceflightControllerPhaseWord.w
    bpl.opt  SpaceflightLateSequenceFormationFollower_Update_AfterSpawnAttempt
    bsr.w  SpaceflightLateSequence_SpawnScriptedAppearanceAtSelf
SpaceflightLateSequenceFormationFollower_Update_AfterSpawnAttempt:
    rts
SpaceflightLateSequenceFormationFollower_Update_DisableCollision:
    move.b  #CollisionMembership_None, recCollisionMembership(a5)
SpaceflightLateSequenceFormationFollower_Update_FinalizeTileAttributes:
    move.w  SpaceflightFlashAttributes.w, d0
    or.w  d0, recTileAttributes(a5)
    rts
/* @input A5.l $0424 record; phase 0 or 4, valid radius/depth/angle and timer
 * @trash A0 D0 D1 D2 D3 D5
 * @preserve D4 D6 D7 A1 A2 A3 A4 A5 A6
 * @effect phase 0 decrements angle by 8, steers radius toward old screen X target
 *         phase 4 flashes, arms collision only at timer zero, then retypes $0100
 * @note Timer decrements through zero to negative; conversion queues $CE and
 *       retains velocity. Word comparisons test N alone; no public CCR result.
 */
SpaceflightLateSequenceRadialTargetEffect_Update:
    tst.w  SfRadial_Phase(a5)
    bne.opt  SpaceflightLateSequenceRadialTargetEffect_Update_Retire
    subq.w  #0x8, SfRadial_Angle(a5)
    bpl.opt  SpaceflightLateSequenceRadialTargetEffect_Update_TrackTargetAndRadius
    addq.w  #0x4, SfRadial_Phase(a5)
    move.w  #0x20, SfRadial_RetireTimer(a5)
    rts
SpaceflightLateSequenceRadialTargetEffect_Update_TrackTargetAndRadius:
    jsr  PickTargetPlayerByFrameBit.l
    move.w  recScreenX(a0), d0
    sub.w  recScreenX(a5), d0
    bpl.opt  SpaceflightLateSequenceRadialTargetEffect_Update_ExpandRadiusForTarget
    subi.l  #0x8000, SfRadial_Radius(a5)
    bra.opt  SpaceflightLateSequenceRadialTargetEffect_Update_RenderActive
SpaceflightLateSequenceRadialTargetEffect_Update_ExpandRadiusForTarget:
    addi.l  #0x8000, SfRadial_Radius(a5)
SpaceflightLateSequenceRadialTargetEffect_Update_RenderActive:
    moveq  #1, d5
    bsr.w  SpaceflightLateSequence_LoadSmallFrameFromCounter
    bra.w  SpaceflightLateSequence_SetPriorityAndProject
SpaceflightLateSequenceRadialTargetEffect_Update_Retire:
    subq.w  #0x1, SfRadial_RetireTimer(a5)
    bpl.opt  SpaceflightLateSequenceRadialTargetEffect_Update_ArmRetireCollision
    move.w  #ObjectSelector_ScriptedAppearance, recType(a5)
    move.l  #AppearanceScript_BurstPal0, SfScriptApp_Script(a5)
    move.w  #0x0, SfRadial_Phase(a5)
    move.b  #CollisionMembership_None, recCollisionMembership(a5)
    move.b  #0xce, d0
    jmp  SoundCommandQueue_Enqueue.l
SpaceflightLateSequenceRadialTargetEffect_Update_ArmRetireCollision:
    bne.opt  SpaceflightLateSequenceRadialTargetEffect_Update_FlashOn
    move.b  #(1<<CollisionList3Bit), recCollisionMembership(a5)
    move.l  #RecBounds(-12, 12, -12, 12), recSecondaryBoundsLocalTop(a5)
    move.w  #0xc, recDamage(a5)
    move.b  #CollisionPolicy_AttackTagMask, recCollisionPolicy(a5)
    rts
SpaceflightLateSequenceRadialTargetEffect_Update_FlashOn:
    btst  #SceneFrame_ParityBit, SceneFrameCounter_LowByte.w
    bne.opt  SpaceflightLateSequenceRadialTargetEffect_Update_FlashOff
    bset  #RecControl_RenderEnabledBit, recRenderState(a5)
    rts
SpaceflightLateSequenceRadialTargetEffect_Update_FlashOff:
    bclr  #RecControl_RenderEnabledBit, recRenderState(a5)
    rts
/* @input A5.l fixed $0428 member; director radius/depth/angle and role flags
 * @trash A0 D0 D1 D2 D3 D5
 * @preserve D4 D6 D7 A1 A2 A3 A4 A5 A6
 * @effect projects single frame, flash attributes, role-specific collision bits
 *         role 2 at CCE0 may emit a timed-flash copy from D400 on even frames
 * @note Role zero retains collision. Tile bit 15 is priority, not facing.
 *       Copy constructor retains child phase/motion/fractions; no public CCR.
 */
SpaceflightLateSequencePriorityFormationMember_Update:
    move.w  SfPrioMem_Angle(a5), d0
    cmpi.w  #0x100, d0
    bmi.opt  SpaceflightLateSequencePriorityFormationMember_Update_LoadIndexedFrame
    movea.l  #SpaceflightLateSequence_FrameRowsTail, a0
    bsr.w  SpaceflightLateSequence_LoadFrameFromA0
    bra.opt  SpaceflightLateSequencePriorityFormationMember_Update_Project
SpaceflightLateSequencePriorityFormationMember_Update_LoadIndexedFrame:
    moveq  #0, d5
    bsr.w  SpaceflightLateSequence_LoadFrameFromCounter
SpaceflightLateSequencePriorityFormationMember_Update_Project:
    moveq  #1, d5
    bsr.w  SpaceflightLateSequence_ProjectFromScreenCentre
    move.w  SpaceflightFlashAttributes.w, d0
    or.w  d0, recTileAttributes(a5)
    cmpi.w  #0x118, recScreenY(a5)
    bmi.opt  SpaceflightLateSequencePriorityFormationMember_Update_HandleRole
    bclr  #VDP_TilePriorityHighByteBit, recTileAttributes(a5)
SpaceflightLateSequencePriorityFormationMember_Update_HandleRole:
    tst.w  SfPrioMem_RoleFlags(a5)
    beq.w  SpaceflightLateSequencePriorityFormationMember_Update_Return
    btst  #SfRole_LeaderBit, SfPrioMem_RecordFlags(a5)
    bne.opt  SpaceflightLateSequencePriorityFormationMember_Update_HandleSecondaryRole
    cmpi.w  #0x8, SfPrioMem_Angle(a5)
    bpl.opt  SpaceflightLateSequencePriorityFormationMember_Update_CheckAuxiliarySpawn
    bset  #VDP_TilePriorityHighByteBit, recTileAttributes(a5)
SpaceflightLateSequencePriorityFormationMember_Update_CheckAuxiliarySpawn:
    btst  #SfRole_AuxBit, SfPrioMem_RecordFlags(a5)
    beq.opt  SpaceflightLateSequencePriorityFormationMember_Update_ClearPrimaryCollision
    btst  #SfAngle_SweepActiveBit, SpaceflightFormationAnglePhaseFlags.w
    beq.opt  SpaceflightLateSequencePriorityFormationMember_Update_ClearPrimaryCollision
    bsr.opt  SpaceflightLateSequencePriorityFormationMember_SpawnTimedFlashRecordCopy
    cmpi.w  #0x8, SfPrioMem_Angle(a5)
    bpl.opt  SpaceflightLateSequencePriorityFormationMember_Update_ClearPrimaryCollision
    tst.w  recVitality(a5)
    bmi.opt  SpaceflightLateSequencePriorityFormationMember_Update_ClearPrimaryCollision
    bset  #CollisionList3Bit, recCollisionMembership(a5)
    rts
SpaceflightLateSequencePriorityFormationMember_Update_ClearPrimaryCollision:
    bclr  #CollisionList3Bit, recCollisionMembership(a5)
    rts
SpaceflightLateSequencePriorityFormationMember_Update_HandleSecondaryRole:
    tst.w  recVitality(a5)
    bmi.opt  SpaceflightLateSequencePriorityFormationMember_Update_ClearSecondaryCollision
    cmpi.w  #0xa, SfPrioMem_Angle(a5)
    bpl.opt  SpaceflightLateSequencePriorityFormationMember_Update_ClearSecondaryCollision
    bset  #CollisionList2Bit, recCollisionMembership(a5)
    rts
SpaceflightLateSequencePriorityFormationMember_Update_ClearSecondaryCollision:
    bclr  #CollisionList2Bit, recCollisionMembership(a5)
    rts
SpaceflightLateSequencePriorityFormationMember_SpawnTimedFlashRecordCopy:
    cmpa.w  #SpaceflightPriorityRecordLast, a5
    bne.opt  SpaceflightLateSequencePriorityFormationMember_Update_Return
    btst  #SceneFrame_ParityBit, SceneFrameCounter_LowByte.w
    bne.opt  SpaceflightLateSequencePriorityFormationMember_Update_Return
    jsr  FindFreeRecord_D400.l
    bne.opt  SpaceflightLateSequencePriorityFormationMember_Update_Return
    move.w  #ObjectSelector_TimedFlashRecord, recType(a0)
    move.w  #RecControl_RenderEnabled, recRenderState(a0)
    move.b  recRenderPriorityBucket(a5), recRenderPriorityBucket(a0)
    move.w  recTileAttributes(a5), recTileAttributes(a0)
    move.w  recSingleSpriteSizeAndLink(a5), recSingleSpriteSizeAndLink(a0)
    move.w  recSingleSpriteOffsets(a5), recSingleSpriteOffsets(a0)
    move.w  recScreenX(a5), recScreenX(a0)
    move.w  recScreenY(a5), recScreenY(a0)
    move.w  #0x1, SfPrioCopy_AnimTimer(a0)
    move.w  #0xc, SfPrioCopy_AnimRow(a0)
    ori.w  #VDP_TilePriority|VDP_TilePalette2, recTileAttributes(a0)
SpaceflightLateSequencePriorityFormationMember_Update_Return:
    rts
/* @input A5.l $042C record; phase 0 or 4, vitality, radius/depth/angle and timer
 * @trash A0 A1 D0 D1 D2 D3 D4 D5 D6 D7
 * @preserve A2 A3 A4 A5 A6
 * @effect negative vitality awards packed-BCD $50 then retypes $0100/sound $CA
 *         descent ends at negative angle; Y >= $78 enables delayed orb attempts
 * @note Expired timer is not reloaded: live phase 4 retries each eligible frame.
 *       Writes VY integer -16 retaining fraction, render $8680 (Y motion/cull).
 *       Orb child is initialized immediately; no public CCR result.
 */
SpaceflightLateSequenceDescendingFormationMember_Update:
    tst.w  recVitality(a5)
    bpl.opt  SpaceflightLateSequenceDescendingFormationMember_Update_AnimateAlive
    moveq  #80, d0 /* 50 pts (BCD: 0x50) */
    jsr  AwardScore.l
    move.w  #ObjectSelector_ScriptedAppearance, recType(a5)
    move.l  #AppearanceScript_BurstPal0, SfScriptApp_Script(a5)
    move.w  #0x0, SfDescMem_Phase(a5)
    move.b  #CollisionMembership_None, recCollisionMembership(a5)
    move.b  #0xca, d0
    jmp  SoundCommandQueue_Enqueue.l
SpaceflightLateSequenceDescendingFormationMember_Update_AnimateAlive:
    tst.w  SfDescMem_Phase(a5)
    bne.opt  SpaceflightLateSequenceDescendingFormationMember_Update_WaitAndLaunch
    subq.w  #0x4, SfDescMem_Angle(a5)
    bpl.opt  SpaceflightLateSequenceDescendingFormationMember_Update_RenderActive
    addq.w  #0x4, SfDescMem_Phase(a5)
    move.l  #RecBounds(-16, 16, -16, 16), recPrimaryBoundsLocalTop(a5)
    move.b  #(1<<CollisionList2Bit), recCollisionMembership(a5)
    move.w  #0x8, recVitality(a5)
    move.w  #0x20, SfDescMem_LaunchTimer(a5)
    move.b  #0x8, recRenderPriorityBucket(a5)
    rts
SpaceflightLateSequenceDescendingFormationMember_Update_RenderActive:
    moveq  #1, d5
    bsr.w  SpaceflightLateSequence_LoadSmallFrameFromCounter
    bra.w  SpaceflightLateSequence_SetPriorityAndProject
SpaceflightLateSequenceDescendingFormationMember_Update_WaitAndLaunch:
    cmpi.w  #0x78, recScreenY(a5)
    bmi.opt  SpaceflightLateSequenceDescendingFormationMember_Update_Return
    subq.w  #0x1, SfDescMem_LaunchTimer(a5)
    bpl.opt  SpaceflightLateSequenceDescendingFormationMember_Update_Return
    move.w  #RecControl_RenderEnabled|RecControl_ApplyMotionY|RecControl_CullOutsideExtendedBounds|1<<RecRenderPosition_SuppressShakeBit, recRenderState(a5)
    move.w  #0xfff0, recMotionY(a5)
    move.w  #ObjectSelector_BouncingOrbAttackClearShadow, d4
    move.w  #0x10, d5
    clr.w  d6
    move.w  #0x20, d7
    jsr  SpawnRecordFromD400AtOffset.l
    bne.opt  SpaceflightLateSequenceDescendingFormationMember_Update_Return
    movem.l  a5, -(a7)
    movea.w  a0, a5
    jsr  BouncingOrbAttack_ClearCameraLink_Update.l
    move.b  #0x4, recRenderPriorityBucket(a5)
    movem.l  (a7)+, a5
SpaceflightLateSequenceDescendingFormationMember_Update_Return:
    rts
/* @input A5.l C9E0 $0534 leader; phase $00..$1C aligned to 4, valid trail RAM
 * @trash A0 A1 A2 A3 D0 D1 D2 D3 D5 D7
 * @preserve D4 D6 A4 A5 A6
 * @effect owns swing/angle phases, 160 samples, flash/collision, DE80 debris pool
 *         defeat publishes retire samples in shake, then stops and requests $1000
 * @note Scheduler clears $1000 records, releasing director's selector wait.
 *       Difficulty is byte offset 0/2/4/6; no public CCR result.
 */
SpaceflightLateSequenceTrailLeader_Update:
    clr.w  SpaceflightFlashAttributes.w
    tst.w  recVitality(a5)
    bpl.opt  SpaceflightLateSequenceTrailLeader_DispatchLifecyclePhase
    cmpi.w  #SfTrailLead_Phase_Shake, SfTrailLead_Phase(a5)
    bpl.opt  SpaceflightLateSequenceTrailLeader_DispatchLifecyclePhase
    move.w  #SfTrailLead_Phase_Shake, SfTrailLead_Phase(a5)
    move.w  #0x90, SfTrailLead_PhaseTimer(a5)
    clr.w  recRenderState(a5)
SpaceflightLateSequenceTrailLeader_DispatchLifecyclePhase:
    movea.w  SfTrailLead_Phase(a5), a0
    movea.l  SpaceflightLateSequenceTrailLeader_LifecyclePhaseTable(pc, a0.w), a0
    jmp  (a0)

SpaceflightLateSequenceTrailLeader_LifecyclePhaseTable:
    .4byte  SpaceflightLateSequenceTrailLeader_InitializeTrailLeader       /* SfTrailLead_Phase_Init */
    .4byte  SpaceflightLateSequenceTrailLeader_SustainSwingAndSpawns       /* SfTrailLead_Phase_Swing */
    .4byte  SpaceflightLateSequenceTrailLeader_LowerTrailAngle            /* SfTrailLead_Phase_Lower */
    .4byte  SpaceflightLateSequenceTrailLeader_WaitForMotionParity        /* SfTrailLead_Phase_WaitPar */
    .4byte  SpaceflightLateSequenceTrailLeader_RaiseTrailAngle            /* SfTrailLead_Phase_Raise */
    .4byte  SpaceflightLateSequenceTrailLeader_WaitForMotionTurn          /* SfTrailLead_Phase_WaitTurn */
    .4byte  SpaceflightLateSequenceTrailLeader_DefeatShake                /* SfTrailLead_Phase_Shake */
    .4byte  SpaceflightLateSequenceTrailLeader_DefeatFade                 /* SfTrailLead_Phase_Fade */

/* The trail leader owns the four shared trail buffers.  Its normal path
 * oscillates the record angle, samples the resulting position into slot zero,
 * and emits debris followers only while the angle reaches the low spawn window.  A defeated
 * head keeps publishing trail samples during shake, then stops publication
 * and requests scheduler retirement after the fade timer expires. Initialization
 * clears 1024 bytes, not the full 1120-byte history: priority samples 64..159
 * survive and are shifted normally. Vertical fraction and velocities survive. */
SpaceflightLateSequenceTrailLeader_InitializeTrailLeader:
    move.w  #BannerMode_BossBarBegin, BannerMode.w
    move.w  a5, BannerBossRecord.w
    move.w  #0x95d, recVitality(a5)
    addq.w  #0x4, SfTrailLead_Phase(a5)
    move.w  #RecControl_RenderEnabled, recRenderState(a5)
    move.l  #RecBounds(-16, 16, -16, 16), recPrimaryBoundsLocalTop(a5)
    clr.l  SfTrailLead_SwingX(a5)
    move.w  #0x20, SfTrailLead_SwingY(a5)
    move.w  #0xec, SfTrailLead_TrailAngle(a5)
    move.w  #0x200, SfTrailLead_PhaseTimer(a5)
    movea.w  #SpaceflightFormation_TrailScreenXBuffer, a0
    moveq  #0, d0
    move.w  #SpaceflightFormation_TrailInitializeLongs-1, d7
SpaceflightLateSequenceTrailLeader_ClearTrailBuffersLoop:
    move.l  d0, (a0)+
    dbra  d7, SpaceflightLateSequenceTrailLeader_ClearTrailBuffersLoop
    bra.w  SpaceflightLateSequenceTrailLeader_SwingAndPushTrail
SpaceflightLateSequenceTrailLeader_SustainSwingAndSpawns:
    bsr.w  SpaceflightLateSequenceTrailLeader_SwingAndPushTrail
    subq.w  #0x1, SfTrailLead_PhaseTimer(a5)
    bpl.opt  SpaceflightLateSequenceTrailLeader_SustainSwingAndSpawnsAfterTimer
    addq.w  #0x4, SfTrailLead_Phase(a5)
    move.w  #0x40, SfTrailLead_FollowerCD(a5)
SpaceflightLateSequenceTrailLeader_SustainSwingAndSpawnsAfterTimer:
    btst  #SfTrail_SwingRightBit, SfTrailLead_MotionXLow(a5)
    beq.opt  SpaceflightLateSequenceTrailLeader_SustainSwingAndSpawnsReverse
    cmpi.w  #0xe0, SfTrailLead_TrailAngle(a5)
    bpl.opt  SpaceflightLateSequenceTrailLeader_SustainSwingAndSpawnsReturn
    addq.w  #0x2, SfTrailLead_TrailAngle(a5)
    rts
SpaceflightLateSequenceTrailLeader_SustainSwingAndSpawnsReverse:
    cmpi.w  #0x80, SfTrailLead_TrailAngle(a5)
    bmi.opt  SpaceflightLateSequenceTrailLeader_SustainSwingAndSpawnsReturn
    subq.w  #0x2, SfTrailLead_TrailAngle(a5)
SpaceflightLateSequenceTrailLeader_SustainSwingAndSpawnsReturn:
    rts
SpaceflightLateSequenceTrailLeader_LowerTrailAngle:
    subq.w  #0x4, SfTrailLead_TrailAngle(a5)
    cmpi.w  #0x2, SfTrailLead_TrailAngle(a5)
    bpl.w  SpaceflightLateSequenceTrailLeader_SwingAndPushTrail
    addq.w  #0x4, SfTrailLead_Phase(a5)
    move.w  #0x2, SfTrailLead_TrailAngle(a5)
    move.w  SfTrailLead_MotionXFrac(a5), d0
    andi.w  #0x1, d0
    move.w  d0, SfTrailLead_MotionParity(a5)
    move.w  RandomState.w, d0
    andi.w  #0x3, d0
    subq.w  #0x1, d0
    move.w  d0, SfTrailLead_PhaseTimer(a5)
    bra.w  SpaceflightLateSequenceTrailLeader_SwingAndPushTrail
SpaceflightLateSequenceTrailLeader_WaitForMotionParity:
    btst  #CollisionStatus_Damage2SubjectBit, recCollisionStatus(a5)
    beq.opt  SpaceflightLateSequenceTrailLeader_WaitForMotionParityAfterFlash
    move.w  #VDP_TilePalette3, SpaceflightFlashAttributes.w
SpaceflightLateSequenceTrailLeader_WaitForMotionParityAfterFlash:
    bsr.w  SpaceflightLateSequenceTrailLeader_SwingAndPushTrail
    move.w  SfTrailLead_MotionXFrac(a5), d0
    andi.w  #0x1, d0
    cmp.w  SfTrailLead_MotionParity(a5), d0
    beq.opt  SpaceflightLateSequenceTrailLeader_WaitForMotionParityKeepPhase
    subq.w  #0x1, SfTrailLead_PhaseTimer(a5)
    bmi.opt  SpaceflightLateSequenceTrailLeader_WaitForMotionParityAdvance
SpaceflightLateSequenceTrailLeader_WaitForMotionParityKeepPhase:
    move.w  d0, SfTrailLead_MotionParity(a5)
    rts
SpaceflightLateSequenceTrailLeader_WaitForMotionParityAdvance:
    addq.w  #0x4, SfTrailLead_Phase(a5)
    rts
SpaceflightLateSequenceTrailLeader_RaiseTrailAngle:
    addq.w  #0x4, SfTrailLead_TrailAngle(a5)
    cmpi.w  #0xd0, SfTrailLead_TrailAngle(a5)
    bmi.opt  SpaceflightLateSequenceTrailLeader_SwingAndPushTrail
    addq.w  #0x4, SfTrailLead_Phase(a5)
    move.w  SfTrailLead_MotionXFrac(a5), d0
    andi.w  #0x1, d0
    move.w  d0, SfTrailLead_MotionParity(a5)
    bra.opt  SpaceflightLateSequenceTrailLeader_SwingAndPushTrail
SpaceflightLateSequenceTrailLeader_WaitForMotionTurn:
    bsr.opt  SpaceflightLateSequenceTrailLeader_SwingAndPushTrail
    move.w  SfTrailLead_MotionXFrac(a5), d0
    andi.w  #0x1, d0
    cmp.w  SfTrailLead_MotionParity(a5), d0
    bne.opt  SpaceflightLateSequenceTrailLeader_WaitForMotionTurnRestart
    move.w  d0, SfTrailLead_MotionParity(a5)
    rts
SpaceflightLateSequenceTrailLeader_WaitForMotionTurnRestart:
    move.w  #SfTrailLead_Phase_Lower, SfTrailLead_Phase(a5)
    rts
SpaceflightLateSequenceTrailLeader_DefeatShake:
    move.w  #0x4, ScreenShakeXCountdown.w
    subq.w  #0x1, SfTrailLead_PhaseTimer(a5)
    bpl.opt  SpaceflightLateSequenceTrailLeader_PushTrailAndDraw
    addq.w  #0x4, SfTrailLead_Phase(a5)
    move.w  #0x20, SfTrailLead_PhaseTimer(a5)
    rts
SpaceflightLateSequenceTrailLeader_DefeatFade:
    subq.w  #0x1, SfTrailLead_PhaseTimer(a5)
    bpl.opt  SpaceflightLateSequenceTrailLeader_DefeatFadeWaiting
    move.w  #RecControl_Retire, recRenderState(a5)
SpaceflightLateSequenceTrailLeader_DefeatFadeWaiting:
    rts

/*
 * Pushes the whole trail one slot along - 159 words of X/Y and frame cursor,
 * plus 159 priority bytes - then writes the head from the record's own
 * position.  The four phase-local buffers begin at $9800/$9940/$9A80/$9BC0
 * and are read back by SpaceflightLateSequenceTrailFollower_Update, so the trail records do not each
 * own their history; the head object shifts it for them.  These addresses
 * overlap the earlier resampler's $9800..$9A01 staging area after synchronous
 * uploads finish. Fade phase stops publication; shake expiry publishes no row.
 */
SpaceflightLateSequenceTrailLeader_SwingAndPushTrail:
    bsr.w  SpaceflightLateSequenceTrailLeader_SwingHorizontally
    bsr.w  SpaceflightLateSequenceTrailLeader_SwingVertically
SpaceflightLateSequenceTrailLeader_PushTrailAndDraw:
    movea.w  #SpaceflightFormation_TrailScreenXBuffer+SpaceflightFormation_TrailWordBytes-2, a0
    movea.w  #SpaceflightFormation_TrailScreenYBuffer+SpaceflightFormation_TrailWordBytes-2, a1
    movea.w  #SpaceflightFormation_TrailScreenYBuffer, a2
    movea.w  #SpaceflightFormation_TrailFrameCursorBuffer, a3
    move.w  #SpaceflightFormation_TrailSamples-2, d7
SpaceflightLateSequenceTrailLeader_ShiftTrailPositionAndFrameHistory:
    move.w  -(a0), -(a2)
    move.w  -(a1), -(a3)
    dbra  d7, SpaceflightLateSequenceTrailLeader_ShiftTrailPositionAndFrameHistory
    movea.w  #SpaceflightFormation_TrailFrameCursorBuffer+SpaceflightFormation_TrailWordBytes-2, a0
    movea.w  #SpaceflightFormation_TrailPriorityBuffer+SpaceflightFormation_TrailSamples-1, a1
    movea.w  #SpaceflightFormation_TrailPriorityBuffer, a2
    movea.w  #SpaceflightFormation_TrailPriorityBuffer+SpaceflightFormation_TrailSamples, a3
    move.w  #SpaceflightFormation_TrailSamples-2, d7
SpaceflightLateSequenceTrailLeader_ShiftTrailPriorityHistory:
    move.w  -(a0), -(a2)
    move.b  -(a1), -(a3)
    dbra  d7, SpaceflightLateSequenceTrailLeader_ShiftTrailPriorityHistory
    moveq  #0, d5
    bsr.w  SpaceflightLateSequence_LoadFrameFromCounter
    suba.l  #SpaceflightLateSequence_FrameRowsByCounter+0x6, a0
    move.w  a0, SpaceflightFormation_TrailFrameCursorBuffer.w
    move.w  SpaceflightFlashAttributes.w, d0
    or.w  d0, recTileAttributes(a5)
    moveq  #1, d5
    bsr.w  SpaceflightLateSequence_SetPriorityAndProject
    move.w  recScreenX(a5), SpaceflightFormation_TrailScreenXBuffer.w
    move.w  recScreenY(a5), SpaceflightFormation_TrailScreenYBuffer.w
    move.b  recRenderPriorityBucket(a5), SpaceflightFormation_TrailPriorityBuffer.w
    tst.w  recVitality(a5)
    bpl.opt  SpaceflightLateSequenceTrailLeader_PublishLiveTrailSample
    bset  #SfTrailPrio_RetireBit, SpaceflightFormation_TrailPriorityBuffer.w
    bra.opt  SpaceflightLateSequenceTrailLeader_ClearCollisionAndReturn
SpaceflightLateSequenceTrailLeader_PublishLiveTrailSample:
    cmpi.w  #0x8, SfTrailLead_TrailAngle(a5)
    bpl.opt  SpaceflightLateSequenceTrailLeader_ClearCollisionAndReturn
    bset  #SfTrailPrio_CollBit, SpaceflightFormation_TrailPriorityBuffer.w
    move.b  #(1<<CollisionList2Bit), recCollisionMembership(a5)
    subq.w  #0x1, SfTrailLead_FollowerCD(a5)
    bpl.opt  SpaceflightLateSequenceTrailLeader_TrailSampleReturn
SpaceflightLateSequenceTrailLeader_LoadFollowerSpawnCooldown:
    movea.l  #SpaceflightLateSequenceTrailLeader_TimerByDifficultySetting, a0
    move.w  DifficultySetting.w, d0
    move.w  (a0, d0.w), SfTrailLead_FollowerCD(a5)
    jsr  OrbitingBank_AllocateFromFixedPool.l
    bne.opt  SpaceflightLateSequenceTrailLeader_TrailSampleReturn
    move.w  #ObjectSelector_SpaceflightLateSequenceDebrisFollower, recType(a0)
    clr.w  SfDebrisFol_Phase(a0)
    move.w  recScreenX(a5), recScreenX(a0)
    move.w  recScreenY(a5), recScreenY(a0)
    move.b  #0xb6, d0
    jmp  SoundCommandQueue_Enqueue.l
SpaceflightLateSequenceTrailLeader_ClearCollisionAndReturn:
    clr.b  recCollisionMembership(a5)
SpaceflightLateSequenceTrailLeader_TrailSampleReturn:
    rts

/*
 * Indexed by DifficultySetting: the follower-spawn delay reloaded into the
 * head's +$5E cooldown when the low-angle window expires, even if allocation
 * from DE80/DEE0/DF40/DFA0 fails. Sound $B6 is emitted only on success.
 */
SpaceflightLateSequenceTrailLeader_TimerByDifficultySetting:
    .2byte  0x0030,0x0028,0x0020,0x001E

/*
 * Velocity low bit is the direction latch. Horizontal integer position
 * thresholds are -$40/+$40, acceleration $2000, speed comparisons +/-$40000.
 * Switching a latch still executes the old direction's acceleration that
 * call. Vertical thresholds are full-long -$C000/-$6000 with $1000 steps;
 * nonnegative Y always takes the subtract path, even with latch 1.
 * Comparisons branch on N alone, and one-step overshoot is retained.
 */
SpaceflightLateSequenceTrailLeader_SwingHorizontally:
    move.l  recMotionX(a5), d0
    btst  #0x0, d0
    bne.opt  SpaceflightLateSequenceTrailLeader_SwingHorizontallyReversing
    tst.w  SfTrailLead_SwingX(a5)
    bpl.opt  SpaceflightLateSequenceTrailLeader_SwingHorizontallyAccelerateLeft
    cmpi.w  #0xffc0, SfTrailLead_SwingX(a5)
    bpl.opt  SpaceflightLateSequenceTrailLeader_SwingHorizontallyAccelerateLeft
    bset  #0x0, d0
SpaceflightLateSequenceTrailLeader_SwingHorizontallyAccelerateLeft:
    cmpi.l  #-0x40000, d0
    bmi.opt  SpaceflightLateSequenceTrailLeader_SwingHorizontallyStore
    subi.l  #0x2000, d0
    bra.opt  SpaceflightLateSequenceTrailLeader_SwingHorizontallyStore
SpaceflightLateSequenceTrailLeader_SwingHorizontallyReversing:
    tst.w  SfTrailLead_SwingX(a5)
    bmi.opt  SpaceflightLateSequenceTrailLeader_SwingHorizontallyAccelerateRight
    cmpi.w  #0x40, SfTrailLead_SwingX(a5)
    bmi.opt  SpaceflightLateSequenceTrailLeader_SwingHorizontallyAccelerateRight
    bclr  #0x0, d0
SpaceflightLateSequenceTrailLeader_SwingHorizontallyAccelerateRight:
    cmpi.l  #0x40000, d0
    bpl.opt  SpaceflightLateSequenceTrailLeader_SwingHorizontallyStore
    addi.l  #0x2000, d0
SpaceflightLateSequenceTrailLeader_SwingHorizontallyStore:
    move.l  d0, recMotionX(a5)
    add.l  d0, SfTrailLead_SwingX(a5)
    rts
SpaceflightLateSequenceTrailLeader_SwingVertically:
    move.l  recMotionY(a5), d0
    btst  #0x0, d0
    bne.opt  SpaceflightLateSequenceTrailLeader_SwingVerticallyReversing
    tst.w  SfTrailLead_SwingY(a5)
    bpl.opt  SpaceflightLateSequenceTrailLeader_SwingVerticallyAccelerateDown
    cmpi.l  #-0xc000, SfTrailLead_SwingY(a5)
    bpl.opt  SpaceflightLateSequenceTrailLeader_SwingVerticallyFlipToDown
    bset  #0x0, d0
SpaceflightLateSequenceTrailLeader_SwingVerticallyFlipToDown:
    cmpi.l  #-0x20000, d0
    bmi.opt  SpaceflightLateSequenceTrailLeader_SwingVerticallyStore
SpaceflightLateSequenceTrailLeader_SwingVerticallyAccelerateDown:
    subi.l  #0x1000, d0
    bra.opt  SpaceflightLateSequenceTrailLeader_SwingVerticallyStore
SpaceflightLateSequenceTrailLeader_SwingVerticallyReversing:
    tst.w  SfTrailLead_SwingY(a5)
    bpl.opt  SpaceflightLateSequenceTrailLeader_SwingVerticallyAccelerateDown
    cmpi.l  #-0x6000, SfTrailLead_SwingY(a5)
    bmi.opt  SpaceflightLateSequenceTrailLeader_SwingVerticallyFlipToUp
    bclr  #0x0, d0
SpaceflightLateSequenceTrailLeader_SwingVerticallyFlipToUp:
    cmpi.l  #0x20000, d0
    bpl.opt  SpaceflightLateSequenceTrailLeader_SwingVerticallyStore
    addi.l  #0x1000, d0
SpaceflightLateSequenceTrailLeader_SwingVerticallyStore:
    move.l  d0, recMotionY(a5)
    add.l  d0, SfTrailLead_SwingY(a5)
    rts
/* A trail-follower record is a view onto one byte-offset sample in the leader's shared
 * trail arrays.  It initializes once, renders the selected sample, and uses
 * the two priority bits written by the leader to either contribute damage or retire
 * into the common ScriptedAppearance defeat effect. */
/* @input A5.l $0538 fixed follower; +$5C even word-history byte offset $10..$00A0
 * @trash A0 A1 D0 D1 D2
 * @preserve D3 D4 D5 D6 D7 A2 A3 A4 A5 A6
 * @effect samples X/Y/frame/priority; before CC20, transfers vitality to live head
 *         retire bit wins and retypes $0100 with sine/cosine motion and sound $CA
 * @note Collision sample bit at/after CC20 leaves old membership unchanged.
 *       Frame cursor is a byte offset 0..$F8 aligned to 8; no public CCR result.
 */
SpaceflightLateSequenceTrailFollower_Update:
    btst  #CollisionStatus_Damage2SubjectBit, recCollisionStatus(a5)
    beq.opt  SpaceflightLateSequenceTrailFollower_InitializeFollowerIfNeeded
    move.w  #VDP_TilePalette3, SpaceflightFlashAttributes.w
SpaceflightLateSequenceTrailFollower_InitializeFollowerIfNeeded:
    tst.w  SfTrailFol_Phase(a5)
    bne.opt  SpaceflightLateSequenceTrailFollower_LoadTrailSample
    addq.w  #0x4, SfTrailFol_Phase(a5)
    move.w  #RecControl_RenderEnabled, recRenderState(a5)
    move.l  #RecBounds(-16, 16, -16, 16), recPrimaryBoundsLocalTop(a5)
SpaceflightLateSequenceTrailFollower_LoadTrailSample:
    move.w  SfTrailFol_SampleOffset(a5), d0
    movea.w  #SpaceflightFormation_TrailScreenXBuffer, a0
    move.w  (a0, d0.w), recScreenX(a5)
    movea.w  #SpaceflightFormation_TrailScreenYBuffer, a0
    move.w  (a0, d0.w), recScreenY(a5)
    movea.w  #SpaceflightFormation_TrailFrameCursorBuffer, a0
    movea.w  (a0, d0.w), a0
    adda.l  #SpaceflightLateSequence_FrameRowsByCounter, a0
    move.w  (a0)+, recTileAttributes(a5)
    move.w  (a0)+, recSingleSpriteSizeAndLink(a5)
    move.w  (a0)+, recSingleSpriteOffsets(a5)
    move.w  SpaceflightFlashAttributes.w, d1
    or.w  d1, recTileAttributes(a5)
    cmpa.l  #SpaceflightLateSequence_FrameRowsByCounter+22*SpaceflightFormation_FrameBytes+6, a0
    bpl.opt  SpaceflightLateSequenceTrailFollower_LoadTrailPriority
    ori.w  #VDP_TilePriority, recTileAttributes(a5)
SpaceflightLateSequenceTrailFollower_LoadTrailPriority:
    asr.w  #0x1, d0
    movea.w  #SpaceflightFormation_TrailPriorityBuffer, a0
    move.b  (a0, d0.w), recRenderPriorityBucket(a5)
    btst  #SfTrailPrio_RetireBit, recRenderPriorityBucket(a5)
    bne.opt  SpaceflightLateSequenceTrailFollower_RetireTrailFollower
    btst  #SfTrailPrio_CollBit, recRenderPriorityBucket(a5)
    beq.opt  SpaceflightLateSequenceTrailFollower_ClearCollisionMembership
    cmpa.w  #SfForm_LeaderRecLimit, a5
    bpl.opt  SpaceflightLateSequenceTrailFollower_ReturnAfterSample
    move.b  #(1<<CollisionList2Bit), recCollisionMembership(a5)
    movea.w  #SpaceflightLeaderVitality, a0
    tst.w  (a0)
    bmi.opt  SpaceflightLateSequenceTrailFollower_ReturnAfterSample
    move.w  recVitality(a5), d0
    add.w  d0, (a0)
    clr.w  recVitality(a5)
    rts
SpaceflightLateSequenceTrailFollower_ClearCollisionMembership:
    clr.b  recCollisionMembership(a5)
SpaceflightLateSequenceTrailFollower_ReturnAfterSample:
    rts
SpaceflightLateSequenceTrailFollower_RetireTrailFollower:
    move.w  #ObjectSelector_ScriptedAppearance, recType(a5)
    move.l  #AppearanceScript_BurstPal0, SfScriptApp_Script(a5)
    clr.w  SfTrailFol_Phase(a5)
    clr.b  recCollisionMembership(a5)
    movea.l  #SineTable, a0
    movea.l  #CosineTable, a1
    move.w  RandomState.w, d0
    andi.w  #0x1c0, d0
    addi.w  #0x20, d0
    move.w  (a0, d0.w), d1
    move.w  (a1, d0.w), d2
    ext.l  d1
    ext.l  d2
    asl.l  #0x3, d1
    asl.l  #0x4, d2
    move.l  d1, recMotionY(a5)
    move.l  d2, recMotionX(a5)
    move.b  #0xca, d0
    jmp  SoundCommandQueue_Enqueue.l
/* @input A5.l DE80/DEE0 $0434 source; phase 0/4, rank even byte offset $00..$0E
 * @trash A0 D0 D1
 * @preserve D2 D3 D4 D5 D6 D7 A1 A2 A3 A4 A5 A6
 * @effect installs drift/collision/sound $B9, advances four six-byte sprite rows
 *         every fourth frame may emit $0100 with retained child VY/fractions
 * @note +$48/+$4C are accelerations; +$4E tests acceleration Y's low word for
 *       palette selection. Scheduler applies motion/cull; no public CCR result.
 */
SpaceflightLateSequenceRankDrivenDebrisSource_Update:
    tst.w  SfRankDebris_Phase(a5)
    bne.opt  SpaceflightLateSequenceRankDrivenDebrisSource_AdvanceMotionAndFrames
    move.b  #0xb9, d0
    jsr  SoundCommandQueue_Enqueue.l
    addq.w  #0x4, SfRankDebris_Phase(a5)
    move.w  #RecControl_RenderMovingCulled|1<<RecRenderPosition_SuppressShakeBit, recRenderState(a5)
    move.b  #(1<<CollisionList3Bit), recCollisionMembership(a5)
    move.l  #RecBounds(-8, 16, -8, 16), recSecondaryBoundsLocalTop(a5)
    move.w  #0x7, recDamage(a5)
    clr.l  recMotionX(a5)
    clr.l  recMotionY(a5)
    move.b  #0x4, recRenderPriorityBucket(a5)
    moveq  #0, d0
SpaceflightLateSequenceRankDrivenDebrisSource_InitializeDrift:
    movea.l  #SpaceflightLateSequenceRankDrivenDebrisSource_AccelerationXByRank, a0
    move.w  RunningRank.w, d0
    move.w  (a0, d0.w), d0
    move.l  d0, SfRankDebris_AccelX(a5)
    clr.l  SfRankDebris_AccelY(a5)
    clr.w  SfRankDebris_FrameOffset(a5)
    cmpa.w  #ObjectPoolDE80Start, a5
    bne.opt  SpaceflightLateSequenceRankDrivenDebrisSource_AdvanceMotionAndFrames
    move.l  #0x1800, SfRankDebris_AccelY(a5)
/*
 * The initialized $0434 record follows the rank-selected horizontal drift
 * and, for the fixed record at $DE80, an upward component.  Its six-unit
 * phase selects one of four six-byte frame rows; every fourth scene frame then
 * attempts a generic ScriptedAppearance child with the shared $0565D4 appearance
 * sequence and a small vertical position jitter.
 */
SpaceflightLateSequenceRankDrivenDebrisSource_AdvanceMotionAndFrames:
    move.l  SfRankDebris_AccelX(a5), d0
    sub.l  d0, recMotionX(a5)
    move.l  SfRankDebris_AccelY(a5), d0
    sub.l  d0, recMotionY(a5)
    addq.w  #0x6, SfRankDebris_FrameOffset(a5)
    cmpi.w  #0x18, SfRankDebris_FrameOffset(a5)
    bmi.opt  SpaceflightLateSequenceRankDrivenDebrisSource_LoadFrameFromOffset
    clr.w  SfRankDebris_FrameOffset(a5)
SpaceflightLateSequenceRankDrivenDebrisSource_LoadFrameFromOffset:
    movea.l  #SpaceflightLateSequenceRankDrivenDebrisSource_FrameRows, a0
    moveq  #0, d0
    move.w  SfRankDebris_FrameOffset(a5), d0
    adda.l  d0, a0
    move.w  (a0)+, recTileAttributes(a5)
    move.w  (a0)+, recSingleSpriteSizeAndLink(a5)
    move.w  (a0)+, recSingleSpriteOffsets(a5)
    tst.w  SfRankDebris_PaletteVar(a5)
    beq.opt  SpaceflightLateSequenceRankDrivenDebrisSource_TrySpawnScriptedAppearanceChild
    ori.w  #VDP_TilePalette3, recTileAttributes(a5)
SpaceflightLateSequenceRankDrivenDebrisSource_TrySpawnScriptedAppearanceChild:
    move.w  SceneFrameCounter.w, d0
    andi.w  #0x3, d0
    bne.opt  SpaceflightLateSequenceRankDrivenDebrisSource_ReturnAfterChildSpawn
    jsr  FindFreeRecord_D400.l
    bne.opt  SpaceflightLateSequenceRankDrivenDebrisSource_ReturnAfterChildSpawn
    move.w  #ObjectSelector_ScriptedAppearance, recType(a0)
    move.l  #AppearanceScript_ImpactFlashPal0, SfScriptApp_Script(a0)
    move.l  #0x4e20, recMotionX(a0)
    move.w  recScreenX(a5), recScreenX(a0)
    move.w  recScreenY(a5), d0
    subi.w  #0x10, d0
    move.w  RandomState.w, d1
    andi.w  #0x1f, d1
    add.w  d1, d0
    move.w  d0, recScreenY(a0)
SpaceflightLateSequenceRankDrivenDebrisSource_ReturnAfterChildSpawn:
    rts

/*
 * RunningRank is an even byte offset $00..$0E. Initialization zero-extends
 * each word into the horizontal acceleration longword, not a rise velocity.
 */
SpaceflightLateSequenceRankDrivenDebrisSource_AccelerationXByRank:
    .2byte  0x2000,0x2800,0x2E00,0x3200
    .2byte  0x3800,0x3C00,0x4000,0x4200
/* Both stage-entry routes install shared streams at VRAM $9000/$B000,
 * tile runs $450..$54F/$580..$5BF. These rank frames, the follower below
 * and spawned appearance scripts consume those resident runs. The preceding
 * Plane-B upload ends at $8FDF; our scale/direct uploads end at $865F.
 * Neither overwrites the banks. RAM $9000 is decoder/command scratch,
 * unrelated to the identically numbered VRAM bank. Editable pixels/recipes
 * remain in the shared graphics banks; geometry here uses native macros. */
SpaceflightLateSequenceRankDrivenDebrisSource_FrameRows:
    SingleSpriteFrame 0x84B5,0x0500,-8,-8
    SingleSpriteFrame 0x84B9,0x0A00,-12,-12
    SingleSpriteFrame 0x84C2,0x0F00,-16,-16
    SingleSpriteFrame 0x84B9,0x0A00,-12,-12

/* A debris-follower record is emitted by the trail leader at the sampled trail
 * position.  Its first update installs the collision/render fields and aims
 * once at the player; subsequent updates fly on that fixed trajectory while
 * frame-counter bit 1 selects the $4D2/$502 resident 4x4 frame. Bits 2/3
 * become horizontal/vertical flip flags after shifting; they do not select
 * tiles. Crossing the lower screen boundary converts
 * the record into the shared rising ScriptedAppearance defeat effect. */
/* @input A5.l $053C debris from DE80..DFA0; phase 0/4, initialized screen X/Y
 * @trash A0 A1 D0 D1 D2 D7
 * @preserve D3 D4 D5 D6 A2 A3 A4 A5 A6
 * @effect installs collision and aimed velocity once, alternates shared frames
 *         Y >= $148 retypes $0100, clears collision and sets VY -2 retaining VX
 * @note Render $8E80 delegates X/Y integration and extended culling to engine.
 *       No local vitality defeat test and no public CCR result.
 */
SpaceflightLateSequenceDebrisFollower_Update:
    tst.w  SfDebrisFol_Phase(a5)
    bne.opt  SpaceflightLateSequenceDebrisFollower_FlyAndAnimate
    addq.w  #0x4, SfDebrisFol_Phase(a5)
    move.w  #RecControl_RenderMovingCulled|1<<RecRenderPosition_SuppressShakeBit, recRenderState(a5)
    move.b  #(1<<CollisionList3Bit), recCollisionMembership(a5)
    move.l  #RecBounds(-4, 4, -7, 7), recSecondaryBoundsLocalTop(a5)
    move.w  #0x8, recDamage(a5)
    jsr  TargetingMath_AimAtPlayerToAngle.l
    movea.l  #SineTable, a0
    movea.l  #CosineTable, a1
    move.w  (a0, d7.w), d0
    move.w  (a1, d7.w), d1
    ext.l  d0
    ext.l  d1
    asl.l  #SfDebrisFol_AimShift, d0
    asl.l  #SfDebrisFol_AimShift, d1
    move.l  d0, recMotionY(a5)
    move.l  d1, recMotionX(a5)
SpaceflightLateSequenceDebrisFollower_FlyAndAnimate:
    cmpi.w  #SfDebrisFol_RetireY, recScreenY(a5)
    bmi.opt  SpaceflightLateSequenceDebrisFollower_UpdateFlightAppearance
    move.w  #SfDebrisFol_DefeatSel, recType(a5)
    move.l  #SfDebrisFol_DefeatScript, SfScriptApp_Script(a5)
    clr.w  SfDebrisFol_Phase(a5)
    clr.b  recCollisionMembership(a5)
    move.l  #SfDebrisFol_RetireVelY, recMotionY(a5)
    rts
SpaceflightLateSequenceDebrisFollower_UpdateFlightAppearance:
    movea.l  #AppearanceScriptStep_SpaceflightLateSequenceController_01, a0
    btst  #SfDebrisFol_FrameBit, SceneFrameCounter_LowByte.w
    bne.opt  SpaceflightLateSequenceDebrisFollower_LoadSelectedFrameSet
    movea.l  #AppearanceScriptStep_SpaceflightLateSequenceController_03, a0
SpaceflightLateSequenceDebrisFollower_LoadSelectedFrameSet:
    move.w  (a0)+, recTileAttributes(a5)
    move.w  (a0)+, recSingleSpriteSizeAndLink(a5)
    move.w  (a0)+, recSingleSpriteOffsets(a5)
    move.w  SceneFrameCounter.w, d0
    andi.w  #SfDebrisFol_FlipMask, d0
    asl.w  #0x8, d0
    asl.w  #0x1, d0
    ori.w  #0x8000, d0
    or.w  d0, recTileAttributes(a5)
    rts

/*
 * Decode two distinct 16-tile images at $9000. Immediate command scratch is
 * $9200; resampling stages pixels at $9800. Width steps 1 and 9 upload the
 * shrink series to VRAM $6000/$8000. The third list uploads 19 tiles to
 * $8400 directly, supplying the formation leader's $420..$42F frame.
 * @input A5 director record retained across the shared services
 * @trash D0-D7 A0-A4 A6
 * @preserve A5
 * @effect Shared decoder workspace; packed pixels $9000..$91FF; descriptor
 *         $9200..$9209; resampler words $8040..$8047 and staging $9800..$9A01;
 *         synchronous VRAM $6000..$7DFF/$8000..$83BF/$8400..$865F.
 * @note No RAM length prefix at $9000. Work staging has a word prefix at $9800.
 *       A6 is a resampler cursor, not preserved. Upper SR restored; no CCR result.
 */
SpaceflightLateSequence_UploadTilesAndBuildScaleTables:
    movea.l  #SpaceflightLateSequence_Scale6000ResourceCommands, a0
    movem.l  a5, -(a7)
    jsr  ImmediateCommandInterpreter_Run.l
    movem.l  (a7)+, a5
    movea.w  #SpaceflightLateSequence_ResamplerCommands, a0
    movea.w  #SpaceflightLateSequence_DecodedTiles, a1
    movea.w  #SpaceflightLateSequence_FormationVramBase, a4
    move.w  #SpaceflightLateSequence_FormationWidthStep, TileResampler_WidthStep.w
    movem.l  a5, -(a7)
    jsr  TileResampler_BuildScaleSeries.l
    movem.l  (a7)+, a5
    movea.l  #SpaceflightLateSequence_Scale8000ResourceCommands, a0
    movem.l  a5, -(a7)
    jsr  ImmediateCommandInterpreter_Run.l
    movem.l  (a7)+, a5
    movea.w  #SpaceflightLateSequence_ResamplerCommands, a0
    movea.w  #SpaceflightLateSequence_DecodedTiles, a1
    movea.w  #SfLate_SmallFormVram, a4
    move.w  #SfLate_SmallWidthStep, TileResampler_WidthStep.w
    movem.l  a5, -(a7)
    jsr  TileResampler_BuildScaleSeries.l
    movem.l  (a7)+, a5
    movea.l  #SpaceflightLateSequence_VRAM8400ResourceCommands, a0
    movem.l  a5, -(a7)
    jsr  ImmediateCommandInterpreter_Run.l
    movem.l  (a7)+, a5
    rts
