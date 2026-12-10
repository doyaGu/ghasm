/* MODULE OWNERSHIP */
/* @module ancient_ruins_bravoo_man_and_papaya_dance $03566C $037858 */
/* @region m68k_code multi_part_formation_approach_guide_dispatch $03566C $035676 */
/* @region pointer_table multi_part_formation_approach_guide_lifecycle_table $035676 $03567E */
/* @region m68k_code multi_part_formation_approach_guide_lifecycle $03567E $03570E */
/* @region pointer_table bravoo_man_lifecycle_table $03570E $03577E */
/* @region m68k_code bravoo_man_entry_trigger_update $03577E $0357B6 */
/* @region structured_data bravoo_man_start_offsets_by_difficulty $0357B6 $0357BE */
/* @region m68k_code bravoo_man_early_lifecycle_phases $0357BE $035C66 */
/* @region structured_data bravoo_man_defeat_scores_by_difficulty $035C66 $035C76 */
/* @region m68k_code bravoo_man_late_lifecycle_phases $035C76 $036140 */
/* @region structured_data bravoo_man_defeat_burst_velocity_bytes $036140 $036162 */
/* @region m68k_code bravoo_man_motion_and_phase_helpers $036162 $0369BA */
/* @region structured_data bravoo_man_phase_values $0369BA $0369C2 */
/* @region m68k_code bravoo_man_slot_layout_helpers $0369C2 $036AC2 */
/* @region structured_data bravoo_man_slot_address_tables $036AC2 $036B06 */
/* @region m68k_code bravoo_man_step_selected_slot_angles $036B06 $036B58 */
/* @region structured_data bravoo_man_target_angle_tables $036B58 $036BC8 */
/* @region m68k_code bravoo_man_apply_rotating_tile_attributes $036BC8 $036C22 */
/* @region structured_data bravoo_man_rotating_tile_attributes $036C22 $036C3A */
/* @region unknown bravoo_man_unreferenced_suffix $036C3A $036C62 */
/*
 * @local_asset assets/extracted/objects/bravoo_man_unreferenced_suffix.bin $036C3A $036C62
 */
/* @region m68k_code bravoo_man_advance_linked_record_motion $036C62 $036CC6 */
/* @region structured_data bravoo_man_slot_motion_position_blocks $036CC6 $036DD6 */
/* @region m68k_code bravoo_man_phase_and_slot_assignment_helpers $036DD6 $036E30 */
/* @region structured_data bravoo_man_defeat_burst_spawn_parameters $036E30 $036E54 */
/* @region m68k_code bravoo_man_defeat_burst_particle_update $036E54 $036E98 */
/* @region pointer_table papaya_dance_lifecycle_table $036E98 $036EB0 */
/* @region m68k_code papaya_dance_initial_lifecycle $036EB0 $03703E */
/* @region structured_data papaya_dance_horizontal_velocity_scales $03703E $03705E */
/* @region m68k_code papaya_dance_active_lifecycle $03705E $037308 */
/* @region structured_data papaya_dance_spawn_interval_masks $037308 $037318 */
/* @region m68k_code papaya_dance_falling_hazard_update $037318 $037322 */
/* @region pointer_table papaya_dance_falling_hazard_lifecycle_table $037322 $037332 */
/* @region m68k_code papaya_dance_falling_hazard_initial_lifecycle $037332 $0373EE */
/* @region structured_data papaya_dance_falling_hazard_spawn_offsets $0373EE $0373F6 */
/* @region m68k_code papaya_dance_falling_hazard_active_lifecycle $0373F6 $037444 */
/* @region pointer_table papaya_dance_arc_meter_lifecycle_table $037444 $03745C */
/* @region m68k_code papaya_dance_arc_meter_lifecycle $03745C $037728 */
/* @region structured_data papaya_dance_arc_meter_segment_positions $037728 $037736 */
/* @region m68k_code papaya_dance_arc_meter_sweep_helpers $037736 $037858 */
/* @external AppearanceScript_BurstPal0 $05639C */
/* @external AppearanceScript_SmokePuffPal3Large $05652E */
/* @external AwardScore $0035D6 */
/* @external BannerMessageList_BravooMan $039904 */
/* @external BannerMessageList_PapayaDance $0398F0 */
/* @external BannerText_EnergyRegeneration $03A519 */
/* @external FindFreeRecord_D400 $055FC0 */
/* @external MotionWave_Begin $0296DA */
/* @external MotionWave_BuildNextChunk $0296F6 */
/* @external MultiPartFormation_ApproachGuide_PackedAnimation $0E08DA */
/* @external Palette_WritePrimaryTripleFromA0 $02A13C */
/* @external PaletteTriple_Primary_BravooMan $02A1BC */
/* @external RetireNonmatchingRecordsInAllPools $02A0E0 */
/* @external SineTable $02977C */
/* @external CosineTable $0297FC */
/* @external SoundCommandQueue_Enqueue $003196 */
/* @external VdpDmaQueue_Append4x4BlockWithShadow $001AB8 */
/* @external SineCycleLong $05818C */
/* @external CosineCycleLong $0581AC */
/* END MODULE OWNERSHIP */
/*
 * Ancient Ruins encounters: Bravoo Man's fixed 17-record formation and
 * Papaya Dance's deforming arena, falling hazards and seven-segment arc.
 * Both use the vitality-forwarding segment service, but not the same geometry.
 * The shared approach guide also serves Underground Mine; its visible identity
 * is not encounter-specific. Banners establish the two encounter names.
 * Dispatch phases are unchecked WORD byte offsets (multiples of four).
 * Constructors partially overwrite reserved records; retained state is input,
 * not an implicit zero-initialized object. The scheduler owns motion, rendering,
 * collision traversal and retirement unless a phase explicitly overrides them.
 */

    .section .rom.ancient_ruins_bravoo_man_and_papaya_dance,"ax",@progbits
    .global MultiPartFormation_ApproachGuide_Update
    .global BravooMan_Update
    .global BravooMan_EntryTrigger_Update
    .global BravooMan_DefeatBurstParticle_Update
    .global PapayaDance_Update
    .global PapayaDance_FallingHazard_Update
    .global PapayaDance_ArcMeter_Update
    .global PapayaDance_ArcMeterSegment_Update

    .extern AppearanceScript_BurstPal0
    .extern AppearanceScript_SmokePuffPal3Large
    .extern AwardScore
    .extern BannerMessageList_BravooMan
    .extern BannerMessageList_PapayaDance
    .extern BannerText_EnergyRegeneration
    .extern FindFreeRecord_D400
    .extern MotionWave_Begin
    .extern MotionWave_BuildNextChunk
    .extern MultiPartFormation_ApproachGuide_PackedAnimation
    .extern Palette_WritePrimaryTripleFromA0
    .extern PaletteTriple_Primary_BravooMan
    .extern RetireNonmatchingRecordsInAllPools
    .extern SineTable
    .extern SoundCommandQueue_Enqueue
    .extern CosineTable
    .extern VdpDmaQueue_Append4x4BlockWithShadow
    .extern SineCycleLong
    .extern CosineCycleLong

    .include "../../gnu/shared_routines.inc"
#include "../../gnu/hardware/vdp.inc"
    .include "../../gnu/game_ram.inc"
    .include "../../gnu/objects/render_fields.inc"
#include "../../gnu/objects/collision_fields.inc"
    .include "../../gnu/objects/record_fields.inc"
    .include "../../gnu/objects/selectors.inc"
    .include "../../gnu/banner_modes.inc"
    .include "../../gnu/trig_wave.inc"
    .include "../../gnu/sound/sound_control.inc"
    .include "../../gnu/game_vdp.inc"

.equ TrigTable_CosineOffsetFromSineBytes, 0x80

    .equ ApproachGuide_Phase, 0x04
    /* External mapping data retains its ROM-facing symbol until that data bank is renamed. */
    .equ ApproachGuide_Anim, MultiPartFormation_ApproachGuide_PackedAnimation
    .equ BravooMan_LifecyclePhase, 0x04
    /* Selector $0018's lifecycle word is a byte offset into BravooMan_LifecycleDispatchTable. */
    .equ BravooMan_Phase_FormationEntry, 0x00
    .equ BravooMan_Phase_BannerWait, 0x04
    .equ BravooMan_Phase_InitializeFormation, 0x08
    .equ BravooMan_Phase_FormationWaveWait, 0x0C
    .equ BravooMan_Phase_AlignToTarget, 0x10
    .equ BravooMan_Phase_AdvanceMotion, 0x14
    .equ BravooMan_Phase_SweepAnglePositive, 0x18
    .equ BravooMan_Phase_SweepAngleNegative, 0x1C
    .equ BravooMan_Phase_AdvancePhaseAngle, 0x20
    .equ BravooMan_Phase_HoldPhaseA, 0x24
    .equ BravooMan_Phase_HoldPhaseB, 0x28
    .equ BravooMan_Phase_HoldPhaseC, 0x2C
    .equ BravooMan_Phase_DescendAfterPhase, 0x30
    .equ BravooMan_Phase_DriveSelectedGroup, 0x34
    .equ BravooMan_Phase_CenterAngle, 0x38
    .equ BravooMan_Phase_AlignForTransition, 0x3C
    .equ BravooMan_Phase_ApproachNextPhase, 0x40
    .equ BravooMan_Phase_RotateToPhase, 0x44
    .equ BravooMan_Phase_StopAndShowBanner, 0x48
    .equ BravooMan_Phase_DescendForBurst, 0x4C
    .equ BravooMan_Phase_BurstTrigger, 0x50
    .equ BravooMan_Phase_MoveToNextTarget, 0x54
    .equ BravooMan_Phase_BurstCountdown, 0x58
    .equ BravooMan_Phase_AdvanceIntoArena, 0x5C
    .equ BravooMan_Phase_RotateIntoEntry, 0x60
    .equ BravooMan_Phase_DescendSelectSide, 0x64
    .equ BravooMan_Phase_AdvanceTimedPhase, 0x68
    .equ BravooMan_Phase_ExitFormation, 0x6C
    .equ BravooMan_AnchorSelector, 0x50
    .equ BravooMan_Anchor_Primary, 0
    .equ BravooMan_Anchor_Alternate, 2
    .equ BravooMan_FormationPrimaryAngle, 0x52
    .equ BravooMan_FormationSecondaryAngle, 0x54
    .equ BravooMan_FormationSlotAngle, 0x56
    .equ BravooMan_TimerOrExtWord, 0x5C
    .equ BravooMan_BurstCountdownTimer, 0x48
    .equ BravooMan_FormationOffsetX, 0x4C
    .equ BravooMan_FormationOffsetY, 0x4E
    .equ BravooMan_Layout_OffsetX, 0x48
    .equ BravooMan_Layout_OffsetY, 0x4A
    .equ BravooMan_Layout_VectorX, 0x52
    .equ BravooMan_Layout_VectorY, 0x54
    .equ BravooMan_Layout_Angle, 0x56
    .equ BravooMan_Layout_ControllerLink, 0x58
    .equ BravooMan_Layout_AttackFlashFlag, 0x5C
    .equ BravooMan_AttackFlashLow, 0x5D
    .equ BravooMan_FlashOff, 0
    .equ BravooMan_FlashOn, 1
    .equ BravooMan_FlashBit, 0
    .equ BravooMan_FlashPal0, 0x0000
    /* One controller plus sixteen contiguous follower records share the
     * standard object-record stride; the vector helpers address eight of the
     * follower slots directly. */
    .equ BravooMan_RecordStride, ObjectRecordSize
    .equ BravooMan_RecordCount, 0x11
    .equ BravooMan_RecordLastIndex, BravooMan_RecordCount-1
    .equ BravooMan_FollowerCount, BravooMan_RecordCount-1
    .equ BravooMan_FollowerLastIndex, BravooMan_FollowerCount-1
    .equ BravooMan_VectorCount, 0x8
    .equ BravooMan_VectorLastIndex, BravooMan_VectorCount-1
    .equ BravooMan_RecordSlot1Offset, BravooMan_RecordStride
    .equ BravooMan_RecordSlot2Offset, BravooMan_RecordStride*2
    .equ BravooMan_RecordSlot3Offset, BravooMan_RecordStride*3
    .equ BravooMan_RecordSlot4Offset, BravooMan_RecordStride*4
    .equ BravooMan_RecordSlot5Offset, BravooMan_RecordStride*5
    .equ BravooMan_RecordSlot6Offset, BravooMan_RecordStride*6
    .equ BravooMan_RecordSlot7Offset, BravooMan_RecordStride*7
    .equ BravooBurst_Phase, 0x04
    .equ PapayaDance_LifecyclePhase, 0x04
    .equ PapayaDance_DeformationAmplitude, 0x4A
    .equ PapayaDance_DeformationDirection, 0x4C
    .equ PapayaDance_DeformationTarget, 0x4E
    .equ PapayaDance_SpawnTimer, 0x54
    .equ PapayaDance_EnemySpawnTimer, 0x48
    .equ PapayaApp_Script, 0x48
    .equ PapayaHazardApp_Script, 0x48
    .equ PapayaHazard_Phase, 0x04
    /* PapayaDance_FallingHazard_LifecycleDispatchTable entries, by handler. */
    .equ PapayaHazard_Init, 0x00
    .equ PapayaHazard_Fall, 0x04
    .equ PapayaHazard_Drift, 0x08
    .equ PapayaHazard_Retire, 0x0C
    .equ PapayaHazard_TimerOrScript, 0x48
    .equ PapayaDance_ArcMeter_LifecyclePhase, 0x04
    /* PapayaDance_ArcMeter_LifecycleDispatchTable entries, by handler. */
    .equ PapayaMeter_PhaseInit, 0x00
    .equ PapayaDance_ArcMeter_Phase_DropMeter, 0x04
    .equ PapayaDance_ArcMeter_Phase_HoldMeter, 0x08
    .equ PapayaMeter_PhaseSpawn, 0x0C
    .equ PapayaMeter_PhaseUpdate, 0x10
    .equ PapayaMeter_PhaseSweep, 0x14
    .equ PapayaDance_ArcMeter_ArcTimer, 0x48
    .equ PapayaDance_ArcMeter_ArcAmplitude, 0x4A
    .equ PapayaDance_ArcMeter_ArcDirection, 0x4C
    .equ PapayaDance_ArcMeter_ArcSide, 0x4E
    .equ PapayaMeter_SegLink, 0x58
    .equ PapayaMeterSeg_Parent, 0x58
    .equ PapayaMeter_TileBase, 0x04C2

    /* Reserved body slots. Some follower extension words double as controller
     * state; motion/geometry and attack membership still use the record views. */
    .equ FormationPart02Record, FixedRecordC9E0+0x60
    .equ FormationPart03Record, FixedRecordC9E0+0xC0
    .equ FormationPart04Record, FixedRecordC9E0+0x120
    .equ FormationPart05Record, FixedRecordC9E0+0x180
    .equ FormationPart06Record, FixedRecordC9E0+0x1E0
    .equ FormationPart07Record, FixedRecordC9E0+0x240
    .equ FormationPart08Record, FixedRecordC9E0+0x2A0
    .equ FormationPart09Record, FixedRecordC9E0+0x300
    .equ FormationPart10Record, FixedRecordC9E0+0x360
    .equ FormationPart11Record, FixedRecordC9E0+0x3C0
    .equ FormationPart12Record, ObjectPoolCE00Start
    .equ FormationPart13Record, ObjectPoolCE00Start+0x60
    .equ FormationPart15Record, ObjectPoolCE00Start+0x120
    .equ FormationTargetAngle, FixedRecordC9E0+0x4C
    .equ FormationTurnIncrement, FixedRecordC9E0+0xAC
    .equ FormationAngleStep, FixedRecordC9E0+0x16E
    .equ FormationBaseAngle, FixedRecordC9E0+0x1CC
    .equ FormationAnchorTablePtr, FixedRecordC9E0+0xAE
    .equ FormationPatternValue, FixedRecordC9E0+0x50
    .equ FormationPhaseTimer, FixedRecordC9E0+0x10C
    .equ FormationPhaseDuration, FixedRecordC9E0+0x10E
    .equ FormationMotionTimer, FixedRecordC9E0+0x16C
    .equ FormationTargetRecord, FixedRecordC9E0+0x1CE
    .equ FormationDescentTimer, FixedRecordC9E0+0x350
    .equ FormationSideSelector, FixedRecordC9E0+0x34E
    .equ FormationExitBoundaryY, ObjectPoolCE00Start+0x194
    .equ FormationControllerRecord, FixedRecordC980
    .equ FormationLeaderRecord, FixedRecordC9E0
    .equ FormationAnchorRecordA, ObjectPoolCE00Start+0xC0
    .equ FormationAnchorRecordB, ObjectPoolCE00Start+0x180
    .equ FormationBoundaryAngleA, FixedRecordC9E0+0x356
    .equ FormationBoundaryAngleB, FixedRecordC9E0+0x3B6
    .equ FormationBoundaryAngleC, FixedRecordC9E0+0x416
    .equ FormationBoundaryAngleD, ObjectPoolCE00Start+0x56
    .equ FormationPhaseAngleA, ObjectPoolCE00Start+0xB6
    .equ FormationPhaseAngleB, ObjectPoolCE00Start+0x116
    .equ FormationPhaseAngleC, ObjectPoolCE00Start+0x176
    .equ FormationPhaseAngleD, ObjectPoolCE00Start+0x1D6
    .equ FormationLeaderTileAttributes, FixedRecordC9E0+0xE
    .equ BravooMan_LeaderAttributeRowOffset, 0x0C
    .equ FormationWaveSamples, SceneWorkspace8000+0x1400
    .equ FormationWaveCosineSamples, FormationWaveSamples+0x80
    .equ FormationSavedSlotAngle, SceneWorkspace8000+0x40
    .equ PapayaDance_ControllerRecord, FixedRecordC980
    .equ PapayaDance_MeterRecord, ObjectPoolCE00Start
    .equ PapayaDance_FirstSegmentRecord, ObjectPoolCE00Start+0x60
    .equ PapayaDance_LastSegmentRecord, ObjectPoolCE00Start+0x2A0
    .equ PapayaDance_SegmentCount, 7
    .equ PapayaDance_SegmentLastIndex, PapayaDance_SegmentCount-1
/*
 * @input A5.l guide record; phase $00/$04; readable auxiliary record A800
 * @trash A0 D0
 * @preserve A1 A2 A3 A4 A5 A6 D1 D2 D3 D4 D5 D6 D7
 * @effect partial sprite initialization or horizontal acceleration toward A810-48
 * Init retains velocity and position fractions; scheduler integrates motion.
 * Packed animation consumes the resident shared sprite tiles. No queue/VDP writes.
 * SP balanced; CCR path-dependent, X/N/Z/V/C may change.
 */
MultiPartFormation_ApproachGuide_Update:
MultiPartFormation_ApproachGuide_Dispatch:
    movea.w  ApproachGuide_Phase(a5), a0
    movea.l  MultiPartFormation_ApproachGuide_LifecycleDispatchTable(pc, a0.w), a0
    jmp  (a0)

MultiPartFormation_ApproachGuide_LifecycleDispatchTable:
    .4byte  MultiPartFormation_ApproachGuide_Initialize /* phase $00 */
    .4byte  MultiPartFormation_ApproachGuide_TrackTargetX /* phase $04 */

MultiPartFormation_ApproachGuide_Initialize:
    addq.w  #0x4, ApproachGuide_Phase(a5)
    move.w  #GameVram_CommonActorTileBase|VDP_TilePriority, recTileAttributes(a5)
    move.w  #RecControl_RenderMovingTimedPacked, recRenderState(a5)
    move.l  #ApproachGuide_Anim, recMappingFrame(a5)
    move.w  #0x0, recWordMappingTimer(a5)
    move.b  #0x80, recRenderPriorityBucket(a5)
    move.w  #0x13f, recScreenY(a5)
    move.w  #0x60, recScreenX(a5)
    rts
MultiPartFormation_ApproachGuide_TrackTargetX:
    bsr.opt  MultiPartFormation_ApproachGuide_AdjustHorizontalVelocityTowardTargetX
    rts
/*
 * Auxiliary record X-48 is the target, not either player. Speed thresholds
 * gate BEFORE the $2000 acceleration; there is no clamp. Left equality at
 * -$22000 permits a step to -$24000; right equality at +$22000 does not.
 * WORD direction and LONG speed comparisons branch on native N only.
 */
MultiPartFormation_ApproachGuide_AdjustHorizontalVelocityTowardTargetX:
    move.w  AuxiliaryObjectRecord+recScreenX.w, d0
    subi.w  #0x30, d0
    sub.w  recScreenX(a5), d0
    bpl.opt  MultiPartFormation_ApproachGuide_AdjustHorizontalVelocity_TargetRight
    cmpi.l  #-0x22000, recMotionX(a5)
    bmi.opt  MultiPartFormation_ApproachGuide_AdjustHorizontalVelocity_Return
    subi.l  #0x2000, recMotionX(a5)
MultiPartFormation_ApproachGuide_AdjustHorizontalVelocity_Return:
    rts
MultiPartFormation_ApproachGuide_AdjustHorizontalVelocity_TargetRight:
    cmpi.l  #0x22000, recMotionX(a5)
    bpl.opt  MultiPartFormation_ApproachGuide_AdjustHorizontalVelocity_Return
    addi.l  #0x2000, recMotionX(a5)
    rts
/*
 * @input A5.l fixed C980 controller; phase $00..$6C; reserved C980..CF80 records
 * @trash A0 A1 A2 D0 D1 D2 D3 D4 D5 D6 D7
 * @preserve A3 A4 A5 A6
 * @effect constructs/poses the 17-record body, handles attacks or defeat
 * Negative vitality preempts ALL phases, including construction. Otherwise
 * tile attributes of all 17 records update before phase dispatch. Banner wait
 * also waits for the approach's deferred command stream; phase $08 waits for
 * BannerMode=0. Wave generation in 9400..967F is geometry, not VDP output.
 * Body records render single sprites from the approach's E40 tile upload;
 * sixteen followers use the shared vitality-forwarding service, linked to C980.
 * No allocation/clearing of those fixed slots; collision policy, unused fields
 * and follower angles survive construction. Valid retained angles and rank /
 * difficulty byte offsets are caller constraints. Damage enables live vitality
 * only after entry; negative vitality scores BCD 12046, scatters all records,
 * sets SceneTransitionFlags and eventually retires them plus emits D400 effects.
 * Writes palette RAM, wave scratch, formation records, banner/shake/scene state,
 * score/HUD scratch and sound queue. No direct VDP or DMA queue writes.
 * SP balanced; CCR path-dependent, X/N/Z/V/C may change.
 */
BravooMan_Update:
BravooMan_Dispatch:
    move.w  recVitality(a5), d0
    bmi.w  BravooMan_HandleDefeat
    movea.l  #BravooMan_Layout_RotatingTileAttributeRows, a1
    bsr.w  BravooMan_Layout_ApplyRotatingTileAttributes
    movea.w  BravooMan_LifecyclePhase(a5), a0
    movea.l  BravooMan_LifecycleDispatchTable(pc, a0.w), a0
    jmp  (a0)

BravooMan_LifecycleDispatchTable:
    .4byte  BravooMan_EntryTrigger_Update /* BravooMan_Phase_FormationEntry */
    .4byte  BravooMan_WaitForBannerAndPlayCue /* BravooMan_Phase_BannerWait */
    .4byte  BravooMan_InitializeFormation /* BravooMan_Phase_InitializeFormation */
    .4byte  BravooMan_WaitForFormationWave /* BravooMan_Phase_FormationWaveWait */
    .4byte  BravooMan_AlignFormationToTarget /* BravooMan_Phase_AlignToTarget */
    .4byte  BravooMan_AdvanceFormationMotion /* BravooMan_Phase_AdvanceMotion */
    .4byte  BravooMan_SweepFormationAnglePositive /* BravooMan_Phase_SweepAnglePositive */
    .4byte  BravooMan_SweepFormationAngleNegative /* BravooMan_Phase_SweepAngleNegative */
    .4byte  BravooMan_AdvancePhaseAngle /* BravooMan_Phase_AdvancePhaseAngle */
    .4byte  BravooMan_HoldFormation /* BravooMan_Phase_HoldPhaseA */
    .4byte  BravooMan_HoldFormation /* BravooMan_Phase_HoldPhaseB */
    .4byte  BravooMan_HoldFormation /* BravooMan_Phase_HoldPhaseC */
    .4byte  BravooMan_DescendAfterFormationPhase /* BravooMan_Phase_DescendAfterPhase */
    .4byte  BravooMan_DriveSelectedGroup /* BravooMan_Phase_DriveSelectedGroup */
    .4byte  BravooMan_MoveFormationAngleTowardCenter /* BravooMan_Phase_CenterAngle */
    .4byte  BravooMan_AlignFormationForTransition /* BravooMan_Phase_AlignForTransition */
    .4byte  BravooMan_ApproachNextFormationPhase /* BravooMan_Phase_ApproachNextPhase */
    .4byte  BravooMan_RotateFormationToPhase /* BravooMan_Phase_RotateToPhase */
    .4byte  BravooMan_StopFormationAndShowBanner /* BravooMan_Phase_StopAndShowBanner */
    .4byte  BravooMan_DescendFormationForBurst /* BravooMan_Phase_DescendForBurst */
    .4byte  BravooMan_DescendFormationForBurstTrigger /* BravooMan_Phase_BurstTrigger */
    .4byte  BravooMan_MoveFormationToNextTarget /* BravooMan_Phase_MoveToNextTarget */
    .4byte  BravooMan_CountdownBeforeBurst /* BravooMan_Phase_BurstCountdown */
    .4byte  BravooMan_AdvanceFormationIntoArena /* BravooMan_Phase_AdvanceIntoArena */
    .4byte  BravooMan_RotateFormationIntoEntry /* BravooMan_Phase_RotateIntoEntry */
    .4byte  BravooMan_DescendFormationAndSelectSide /* BravooMan_Phase_DescendSelectSide */
    .4byte  BravooMan_AdvanceTimedFormationPhase /* BravooMan_Phase_AdvanceTimedPhase */
    .4byte  BravooMan_ExitFormation /* BravooMan_Phase_ExitFormation */

/*
 * @input A5.l record whose phase is advanced by four (no dispatch/phase check)
 * @preserve A0 A1 A2 A3 A4 A5 A6 D0 D1 D2 D3 D4 D5 D6 D7
 * @effect installs Bravoo banner mode 8 and message-list cursor
 * Called as the fight's phase-zero state; registry selector $001C invokes this
 * entry directly on every update. No constructor publishing $001C is known;
 * alternate-selector branches in the fight are retained, not a second proven
 * encounter. SP balanced; final MOVE gives NZVC=0, X retained.
 */
BravooMan_EntryTrigger_Update:
BravooMan_EntryTrigger_Dispatch:
    addq.w  #0x4, BravooMan_LifecyclePhase(a5)
    move.w  #BannerMode_BeginMessage, BannerMode.w
    move.l  #BannerMessageList_BravooMan, BannerMessageListCursor.w
    rts
BravooMan_WaitForBannerAndPlayCue:
    btst  #SceneEvent_RequestBit, SceneEventFlags.w
    beq.opt  BravooMan_BannerWait_NotReady
    move.w  CommandInterpreterControl.w, d0
    bne.opt  BravooMan_BannerWait_NotReady
    addq.w  #0x4, BravooMan_LifecyclePhase(a5)
    move.b  #Song_BravooMan, d0
    jmp  SoundCommandQueue_Enqueue.l
BravooMan_BannerWait_NotReady:
    rts
BravooMan_ReturnFromBannerWait:
    rts

/*
 * difficulty-indexed offset returned in d2.
 */
BravooMan_StartOffsetsByDifficulty:
BravooMan_StartOffsetsByDifficulty_Data:
    .2byte  0x000C
    .2byte  0x0010
    .2byte  0x0014
    .2byte  0x0014

/* Partial fixed-slot construction, not allocation. The motion table replaces
 * all four position/velocity LONGs, but no loop clears the remaining record.
 * Follower +$56 angles and collision policy therefore remain producer inputs.
 * Palette helper also reads incoming D0.w: stage-$18 selects its extra triple. */
BravooMan_InitializeFormation:
    cmpi.w  #BannerMode_Idle, BannerMode.w
    bne.opt  BravooMan_ReturnFromBannerWait
    movea.l  #PaletteTriple_Primary_BravooMan, a0
    jsr  Palette_WritePrimaryTripleFromA0.l
    move.w  #0x7fff, recVitality(a5)
    move.w  DifficultySetting.w, d0
    movea.l  #BravooMan_StartOffsetsByDifficulty, a0
    move.w  (a0, d0.w), d2
    move.w  #0x40, recScreenX(a5)
    move.w  #0xc0, recScreenY(a5)
    move.w  #0x2, FormationBaseAngle.w
    addq.w  #0x4, BravooMan_LifecyclePhase(a5)
    move.b  #(1<<CollisionList2Bit), recCollisionMembership(a5)
    move.l  #RecBounds(-12, 11, -12, 12), recSecondaryBoundsLocalTop(a5)
    move.l  #RecBounds(-12, 11, -12, 12), recPrimaryBoundsLocalTop(a5)
    move.w  #RecControl_RenderEnabled, recRenderState(a5)
    move.w  #SingleSprite_Size24x24, recSingleSpriteSizeAndLink(a5)
    move.w  #0xf4f4, recSingleSpriteXOffset(a5)
    move.w  #0x0, BravooMan_FormationPrimaryAngle(a5)
    move.w  #0x0, BravooMan_FormationSecondaryAngle(a5)
    move.w  #0x0, BravooMan_FormationSlotAngle(a5)
    move.w  #0x0, FormationTurnIncrement.w
    move.w  #0x0, BravooMan_TimerOrExtWord(a5)
    movea.w  a5, a0
    move.w  #BravooMan_FollowerLastIndex, d6
BravooMan_InitializeFollowerRecords:
    lea.l  ObjectRecordSize(a0), a0
    move.b  #(1<<CollisionList2Bit), recCollisionMembership(a0)
    move.l  #RecBounds(-10, 9, -10, 10), recSecondaryBoundsLocalTop(a0)
    move.l  #RecBounds(-12, 11, -12, 12), recPrimaryBoundsLocalTop(a0)
    move.w  #ObjectSelector_PapayaDanceArcMeterSegment, recType(a0)
    move.w  #RecControl_RenderEnabled, recRenderState(a0)
    move.w  #0x4000, recVitality(a0)
    move.w  #0xa00, recMappingFrame(a0)
    move.w  #0xf4f4, recSingleSpriteXOffset(a0)
    move.w  #0x8, recDamage(a0)
    move.w  #BravooMan_FlashOff, BravooMan_Layout_AttackFlashFlag(a0)
    move.w  #FormationControllerRecord, BravooMan_Layout_ControllerLink(a0)
    dbra  d6, BravooMan_InitializeFollowerRecords
    move.w  #(FormationWaveSamples & 0xFFFF), d0
    move.w  d2, d1
    jsr  MotionWave_Begin.l
    move.w  #0x0, FormationPhaseTimer.w
    jmp  BravooMan_Layout_LoadFormationSlotMotion(pc)
    vanilla_nop
BravooMan_WaitForFormationWave:
    move.w  #0x7fff, recVitality(a5)
    jsr  MotionWave_BuildNextChunk.l
    bmi.opt  BravooMan_FormationWaveWait_Pending
    move.w  #BravooMan_Phase_AdvanceIntoArena, BravooMan_LifecyclePhase(a5)
    move.b  #0xba, d0
    jmp  SoundCommandQueue_Enqueue.l
BravooMan_FormationWaveWait_Pending:
    rts
BravooMan_AdvanceFormationIntoArena:
    move.w  #0x7fff, recVitality(a5)
    bsr.w  BravooMan_Layout_AdvanceFormationMotion
    cmpi.l  #-0x28000, recMotionY(a5)
    bne.opt  BravooMan_AdvanceIntoArena_Moving
    addq.w  #0x4, BravooMan_LifecyclePhase(a5)
    move.w  #RecControl_RenderMoving, recRenderState(a5)
    move.b  #Sfx_BravooManEntry, d0
    jmp  SoundCommandQueue_Enqueue.l
BravooMan_AdvanceIntoArena_Moving:
    rts
BravooMan_RotateFormationIntoEntry:
    move.w  #0x7fff, recVitality(a5)
    subq.w  #0x4, BravooMan_FormationSlotAngle(a5)
    andi.w  #0x1f8, BravooMan_FormationSlotAngle(a5)
    bne.opt  BravooMan_RotateIntoEntry_UpdatePrimaryAngle
    addq.w  #0x4, BravooMan_LifecyclePhase(a5)
    move.w  #0x180, d0
    move.w  d0, FormationBoundaryAngleA.w
    move.w  d0, FormationBoundaryAngleB.w
    move.w  #0x80, d0
    move.w  d0, FormationBoundaryAngleC.w
    move.w  d0, FormationBoundaryAngleD.w
BravooMan_RotateIntoEntry_UpdatePrimaryAngle:
    move.w  BravooMan_FormationSlotAngle(a5), d0
    addi.w  #0x40, d0
    andi.w  #0x1fe, d0
    move.w  d0, BravooMan_FormationPrimaryAngle(a5)
    bra.w  BravooMan_UpdateVelocityAndFormation
BravooMan_DescendFormationAndSelectSide:
    move.w  #0x7f00, recVitality(a5)
    addi.l  #0x1800, recMotionY(a5)
    bmi.opt  BravooMan_DescendSelectSide_UpdateFormation
    cmpi.w  #0x145, FormationExitBoundaryY.w
    bmi.opt  BravooMan_DescendSelectSide_UpdateFormation
    move.w  #0x10, ScreenShakeXCountdown.w
    move.b  #0xd0, d0
    jsr  SoundCommandQueue_Enqueue.l
    move.w  #BannerMode_BossBarBegin, BannerMode.w
    move.w  #FormationControllerRecord, BannerBossRecord.w
    move.w  #0xd5c, recVitality(a5)
    move.l  #0x0, recMotionY(a5)
    move.w  #0x80, BravooMan_FormationPrimaryAngle(a5)
    move.w  #0x0, BravooMan_FormationSecondaryAngle(a5)
    cmpi.w  #0x120, recScreenX(a5)
    bpl.opt  BravooMan_DescendSelectSide_RightOfCenter
    move.w  #BravooMan_Anchor_Alternate, BravooMan_AnchorSelector(a5)
    move.w  #BravooMan_Phase_SweepAngleNegative, BravooMan_LifecyclePhase(a5)
    bra.opt  BravooMan_DescendSelectSide_UpdateFormation
BravooMan_DescendSelectSide_RightOfCenter:
    move.w  #BravooMan_Anchor_Primary, BravooMan_AnchorSelector(a5)
    move.w  #BravooMan_Phase_SweepAnglePositive, BravooMan_LifecyclePhase(a5)
BravooMan_DescendSelectSide_UpdateFormation:
    movea.l  #BravooMan_Layout_TargetAngles_Neutral, a0
    bsr.w  BravooMan_Layout_StepEightSlotAnglesBy4
    bsr.w  BravooMan_Layout_RebuildFormationFromRawAngles
    bsr.w  BravooMan_Layout_TranslateFormationByController
    bra.w  BravooMan_Layout_AssignDrawPriorities
BravooMan_AlignFormationToTarget:
    movea.l  #BravooMan_Layout_TargetAngles_Neutral, a0
    bsr.w  BravooMan_Layout_StepEightSlotAnglesBy4
    move.w  BravooMan_FormationSecondaryAngle(a5), d0
    beq.opt  BravooMan_AlignTarget_AdvancePrimary
    subq.w  #0x4, BravooMan_FormationSecondaryAngle(a5)
    andi.w  #0x1fc, BravooMan_FormationSecondaryAngle(a5)
    moveq  #1, d3
BravooMan_AlignTarget_AdvancePrimary:
    move.w  BravooMan_FormationPrimaryAngle(a5), d0
    cmp.w  FormationTargetAngle.w, d0
    beq.opt  BravooMan_AlignTarget_PrimaryReached
    move.w  FormationAngleStep.w, d1
    add.w  d1, d0
    andi.w  #0x1f8, d0
    move.w  d0, BravooMan_FormationPrimaryAngle(a5)
    bra.opt  BravooMan_AlignTarget_UpdateFormation
BravooMan_AlignTarget_PrimaryReached:
    move.w  d3, d3
    bne.opt  BravooMan_AlignTarget_UpdateFormation
    addq.w  #0x4, BravooMan_LifecyclePhase(a5)
BravooMan_AlignTarget_UpdateFormation:
    bsr.w  BravooMan_Layout_RebuildFormationPreservingAngle56
    bsr.w  BravooMan_Layout_TranslateFormationAroundSelectedAnchor
    bsr.w  BravooMan_Layout_AssignDrawPriorities
    rts
BravooMan_SweepFormationAnglePositive:
    addi.w  #0x4, BravooMan_FormationPrimaryAngle(a5)
    andi.w  #0x1fe, BravooMan_FormationPrimaryAngle(a5)
    cmpi.w  #0x100, BravooMan_FormationPrimaryAngle(a5)
    bne.opt  BravooMan_AdvanceMotion_UpdateBoundaries
    move.w  #BravooMan_Phase_AdvanceMotion, BravooMan_LifecyclePhase(a5)
    move.w  RunningRank.w, FormationPatternValue.w
    bra.opt  BravooMan_AdvanceMotion_UpdateBoundaries
BravooMan_SweepFormationAngleNegative:
    subi.w  #0x4, BravooMan_FormationPrimaryAngle(a5)
    andi.w  #0x1fe, BravooMan_FormationPrimaryAngle(a5)
    bne.opt  BravooMan_AdvanceMotion_UpdateBoundaries
    move.w  #BravooMan_Phase_AdvanceMotion, BravooMan_LifecyclePhase(a5)
    move.w  RunningRank.w, FormationPatternValue.w
    bra.opt  BravooMan_AdvanceMotion_UpdateBoundaries
BravooMan_AdvanceFormationMotion:
    bsr.w  BravooMan_SelectBoundaryTurnResponse
BravooMan_AdvanceMotion_UpdateBoundaries:
    move.w  BravooMan_FormationSecondaryAngle(a5), d0
    move.w  FormationBoundaryAngleA.w, d1
    move.w  FormationBoundaryAngleB.w, d2
    move.w  FormationBoundaryAngleC.w, d3
    move.w  FormationBoundaryAngleD.w, d4
    moveq  #0, d1
    sub.w  d0, d1
    andi.w  #0x1fe, d1
    move.w  d1, d2
    move.w  d0, d3
    move.w  d3, d4
    move.w  BravooMan_FormationSlotAngle(a5), d5
    addi.w  #0x80, d5
    andi.w  #0x1fe, d5
    cmpi.w  #0x100, d5
    bpl.opt  BravooMan_AdvanceMotion_ResolveAnchor
    addi.w  #0x30, d2
    andi.w  #0x1fe, d2
    addi.w  #0x30, d4
    andi.w  #0x1fe, d4
BravooMan_AdvanceMotion_ResolveAnchor:
    move.w  BravooMan_AnchorSelector(a5), d5
    bne.opt  BravooMan_AdvanceMotion_ResolveAlternateAnchor
    add.w  FormationBaseAngle.w, d0
    andi.w  #0x1fe, d0
    cmpi.w  #0x100, d0
    bpl.opt  BravooMan_AdvanceMotion_CommitAngles
    cmpi.w  #0x3e, d0
    bmi.opt  BravooMan_AdvanceMotion_CommitAngles
    move.w  #0x8, ScreenShakeXCountdown.w
    move.l  d0, -(a7)
    move.b  #0xd0, d0
    jsr  SoundCommandQueue_Enqueue.l
    move.l  (a7)+, d0
    move.w  #BravooMan_Anchor_Alternate, BravooMan_AnchorSelector(a5)
    bra.opt  BravooMan_AdvanceMotion_CommitAngles
BravooMan_AdvanceMotion_ResolveAlternateAnchor:
    sub.w  FormationBaseAngle.w, d0
    andi.w  #0x1fe, d0
    cmpi.w  #0x100, d0
    bmi.opt  BravooMan_AdvanceMotion_CommitAngles
    cmpi.w  #0x1c4, d0
    bpl.opt  BravooMan_AdvanceMotion_CommitAngles
    move.w  #0x8, ScreenShakeXCountdown.w
    move.l  d0, -(a7)
    move.b  #0xd0, d0
    jsr  SoundCommandQueue_Enqueue.l
    move.l  (a7)+, d0
    move.w  #BravooMan_Anchor_Primary, BravooMan_AnchorSelector(a5)
BravooMan_AdvanceMotion_CommitAngles:
    move.w  d0, BravooMan_FormationSecondaryAngle(a5)
    move.w  d1, FormationBoundaryAngleA.w
    move.w  d2, FormationBoundaryAngleB.w
    move.w  d3, FormationBoundaryAngleC.w
    move.w  d4, FormationBoundaryAngleD.w
    move.w  d0, d3
    move.w  d0, d4
    move.w  BravooMan_AnchorSelector(a5), d5
    bne.opt  BravooMan_AdvanceMotion_ReflectSecondaryBoundary
    cmpi.w  #0x100, d4
    bmi.opt  BravooMan_AdvanceMotion_ReflectPrimaryBoundary
    eori.w  #0xffff, d4
    addq.w  #0x1, d4
BravooMan_AdvanceMotion_ReflectPrimaryBoundary:
    asl.w  #0x1, d4
    andi.w  #0xfe, d4
    addi.w  #0x180, d4
    add.w  d0, d4
    andi.w  #0x1fe, d4
BravooMan_AdvanceMotion_ReflectSecondaryBoundary:
    eori.w  #0xffff, d0
    addi.w  #0x1, d0
    andi.w  #0x1fe, d0
    move.w  d0, d1
    move.w  d0, d2
    move.w  BravooMan_AnchorSelector(a5), d5
    beq.opt  BravooMan_AdvanceMotion_CommitPhaseAngles
    cmpi.w  #0x100, d2
    bmi.opt  BravooMan_AdvanceMotion_ReflectSelectedBoundary
    eori.w  #0xffff, d2
    addq.w  #0x1, d2
BravooMan_AdvanceMotion_ReflectSelectedBoundary:
    asl.w  #0x1, d2
    andi.w  #0xfe, d2
    addi.w  #0x180, d2
    add.w  d0, d2
    andi.w  #0x1fe, d2
BravooMan_AdvanceMotion_CommitPhaseAngles:
    move.w  d1, FormationPhaseAngleA.w
    move.w  d2, FormationPhaseAngleB.w
    move.w  d3, FormationPhaseAngleC.w
    move.w  d4, FormationPhaseAngleD.w
    bsr.w  BravooMan_Layout_RebuildFormationPreservingAngle56
    move.w  BravooMan_FormationSlotAngle(a5), d0
    addi.w  #0x80, d0
    andi.w  #0x1fe, d0
    move.w  BravooMan_AnchorSelector(a5), d5
    beq.opt  BravooMan_AdvanceMotion_SelectPrimaryAnchor
    cmpi.w  #0x100, d0
    bmi.opt  BravooMan_AdvanceMotion_SelectFarAnchor
    movea.l  #FormationPart10Record, a1
    bra.opt  BravooMan_AdvanceMotion_TranslateFromAnchor
BravooMan_AdvanceMotion_SelectFarAnchor:
    movea.l  #FormationAnchorRecordB, a1
    bra.opt  BravooMan_AdvanceMotion_TranslateFromAnchor
BravooMan_AdvanceMotion_SelectPrimaryAnchor:
    cmpi.w  #0x100, d0
    bmi.opt  BravooMan_AdvanceMotion_SelectNearAnchor
    movea.l  #FormationPart12Record, a1
    bra.opt  BravooMan_AdvanceMotion_TranslateFromAnchor
BravooMan_AdvanceMotion_SelectNearAnchor:
    movea.l  #FormationAnchorRecordA, a1
BravooMan_AdvanceMotion_TranslateFromAnchor:
    move.w  #0x145, recScreenY(a1)
    bsr.w  BravooMan_Layout_TranslateFormationAroundAnchor
    bsr.w  BravooMan_Layout_AssignDrawPriorities
    bra.w  BravooMan_CheckPlayersAndChooseNextMotion
BravooMan_AdvancePhaseAngle:
    move.w  FormationTurnIncrement.w, d0
    add.w  d0, BravooMan_FormationSlotAngle(a5)
    andi.w  #0x1f8, BravooMan_FormationSlotAngle(a5)
    bne.w  BravooMan_AdvanceMotion_UpdateBoundaries
    cmpi.w  #ObjectSelector_BravooManEntryTrigger, recType(a5)
    beq.w  BravooMan_EnterRotatePhase
    move.w  #BravooMan_Phase_AdvanceMotion, BravooMan_LifecyclePhase(a5)
    bra.w  BravooMan_AdvanceMotion_UpdateBoundaries
BravooMan_HoldFormation:
    rts
BravooMan_DescendAfterFormationPhase:
    move.w  FormationAngleStep.w, d1
    add.w  d1, BravooMan_FormationPrimaryAngle(a5)
    andi.w  #0x1fe, BravooMan_FormationPrimaryAngle(a5)
    addi.l  #0x1800, recMotionY(a5)
    bmi.w  BravooMan_UpdateSelectedSlotGroup
    move.w  #BravooMan_Phase_AdvanceTimedPhase, BravooMan_LifecyclePhase(a5)
    move.l  #0x0, recMotionY(a5)
    movea.l  #BravooMan_DescentDurationByRank, a0
    move.w  RunningRank.w, d0
    move.w  (a0, d0.w), FormationDescentTimer.w
    bra.w  BravooMan_UpdateSelectedSlotGroup

/*
 * Rank-indexed duration written to FormationDescentTimer.
 */
BravooMan_DescentDurationByRank:
BravooMan_DescentDurationByRank_Data:
    .2byte  0x0040
    .2byte  0x003C
    .2byte  0x0038
    .2byte  0x0034
    .2byte  0x0030
    .2byte  0x0020
    .2byte  0x001C
    .2byte  0x0018

BravooMan_AdvanceTimedFormationPhase:
    move.w  FormationAngleStep.w, d1
    asl.w  #0x2, d1
    add.w  d1, BravooMan_FormationPrimaryAngle(a5)
    andi.w  #0x1fe, BravooMan_FormationPrimaryAngle(a5)
    subq.w  #0x1, FormationDescentTimer.w
    bpl.w  BravooMan_UpdateSelectedSlotGroup
    addq.w  #0x4, BravooMan_LifecyclePhase(a5)
    bra.w  BravooMan_UpdateSelectedSlotGroup
BravooMan_ExitFormation:
    movea.l  #BravooMan_Layout_TargetAngles_Orbit, a0
    bsr.w  BravooMan_Layout_StepEightSlotAnglesBy8
    move.w  FormationAngleStep.w, d1
    add.w  d1, BravooMan_FormationPrimaryAngle(a5)
    andi.w  #0x1fe, BravooMan_FormationPrimaryAngle(a5)
    addi.l  #0x1800, recMotionY(a5)
    cmpi.w  #0x145, FormationExitBoundaryY.w
    bmi.opt  BravooMan_UpdateSelectedSlotGroup_Rebuild
    move.w  #0x10, ScreenShakeXCountdown.w
    move.b  #0xd0, d0
    jsr  SoundCommandQueue_Enqueue.l
    bclr  #0x4, FormationPart07Record+recCollisionMembership.w
    move.w  #BravooMan_FlashOff, FormationPart07Record+BravooMan_Layout_AttackFlashFlag.w
    bclr  #0x4, FormationPart13Record+recCollisionMembership.w
    move.w  #BravooMan_FlashOff, FormationPart13Record+BravooMan_Layout_AttackFlashFlag.w
    bclr  #0x4, FormationAnchorRecordA+recCollisionMembership.w
    move.w  #BravooMan_FlashOff, FormationAnchorRecordA+BravooMan_Layout_AttackFlashFlag.w
    bclr  #0x4, FormationPart08Record+recCollisionMembership.w
    move.w  #BravooMan_FlashOff, FormationPart08Record+BravooMan_Layout_AttackFlashFlag.w
    bclr  #0x4, FormationPart15Record+recCollisionMembership.w
    move.w  #BravooMan_FlashOff, FormationPart15Record+BravooMan_Layout_AttackFlashFlag.w
    bclr  #0x4, FormationAnchorRecordB+recCollisionMembership.w
    move.w  #BravooMan_FlashOff, FormationAnchorRecordB+BravooMan_Layout_AttackFlashFlag.w
    move.l  #0x0, recMotionY(a5)
    move.w  #BravooMan_Phase_AlignToTarget, BravooMan_LifecyclePhase(a5)
    bra.opt  BravooMan_UpdateSelectedSlotGroup_Rebuild
BravooMan_UpdateSelectedSlotGroup:
    movea.l  FormationAnchorTablePtr.w, a0
    bsr.w  BravooMan_Layout_StepEightSlotAnglesBy8
BravooMan_UpdateSelectedSlotGroup_Rebuild:
    bsr.w  BravooMan_Layout_RebuildFormationPreservingAngle56
    bsr.w  BravooMan_Layout_TranslateFormationByController
    bsr.w  BravooMan_Layout_AssignDrawPriorities
    rts
BravooMan_DriveSelectedGroup:
    move.w  BravooMan_FormationPrimaryAngle(a5), d0
    move.w  FormationAngleStep.w, d1
    add.w  d1, d0
    andi.w  #0x1f8, d0
    move.w  d0, BravooMan_FormationPrimaryAngle(a5)
    cmp.w  FormationTargetAngle.w, d0
    bne.opt  BravooMan_DriveSelectedGroup_MapSlotAngle
    subq.w  #0x1, FormationMotionTimer.w
    bpl.opt  BravooMan_DriveSelectedGroup_MapSlotAngle
    bclr  #0x4, FormationPart07Record+recCollisionMembership.w
    move.w  #BravooMan_FlashOff, FormationPart07Record+BravooMan_Layout_AttackFlashFlag.w
    bclr  #0x4, FormationPart13Record+recCollisionMembership.w
    move.w  #BravooMan_FlashOff, FormationPart13Record+BravooMan_Layout_AttackFlashFlag.w
    bclr  #0x4, FormationAnchorRecordA+recCollisionMembership.w
    move.w  #BravooMan_FlashOff, FormationAnchorRecordA+BravooMan_Layout_AttackFlashFlag.w
    move.w  #BravooMan_Phase_AlignToTarget, BravooMan_LifecyclePhase(a5)
BravooMan_DriveSelectedGroup_MapSlotAngle:
    cmpi.w  #0x108, d0
    bpl.opt  BravooMan_DriveSelectedGroup_MapUpperHalf
    cmpi.w  #0x88, d0
    bmi.opt  BravooMan_DriveSelectedGroup_MapLowerHalf
    eori.w  #0xffff, d0
    addq.w  #0x1, d0
    andi.w  #0x70, d0
BravooMan_DriveSelectedGroup_MapLowerHalf:
    lsr.w  #0x2, d0
    move.w  d0, BravooMan_FormationSlotAngle(a5)
    bra.opt  BravooMan_DriveSelectedGroup_UpdateFormation
BravooMan_DriveSelectedGroup_MapUpperHalf:
    cmpi.w  #0x188, d0
    bmi.opt  BravooMan_DriveSelectedGroup_FoldUpperAngle
    eori.w  #0xffff, d0
    addq.w  #0x1, d0
BravooMan_DriveSelectedGroup_FoldUpperAngle:
    subi.w  #0x2, d0
    andi.w  #0x70, d0
    lsr.w  #0x2, d0
    move.w  #0x1fe, d1
    sub.w  d0, d1
    move.w  d1, BravooMan_FormationSlotAngle(a5)
BravooMan_DriveSelectedGroup_UpdateFormation:
    movea.l  FormationAnchorTablePtr.w, a0
    bsr.w  BravooMan_Layout_StepEightSlotAnglesBy8
    bsr.w  BravooMan_Layout_RebuildFormationPreservingAngle56
    bsr.w  BravooMan_Layout_TranslateFormationAroundCf80Anchor
    bra.w  BravooMan_Layout_AssignDrawPriorities
BravooMan_MoveFormationAngleTowardCenter:
    cmpi.w  #0x80, BravooMan_FormationPrimaryAngle(a5)
    beq.opt  BravooMan_MoveAngleTowardCenter_ReachedCenter
    cmpi.w  #0x80, BravooMan_FormationPrimaryAngle(a5)
    bmi.opt  BravooMan_MoveAngleTowardCenter_IncreaseAngle
    cmpi.w  #0x180, BravooMan_FormationPrimaryAngle(a5)
    bmi.opt  BravooMan_MoveAngleTowardCenter_DecreaseAngle
BravooMan_MoveAngleTowardCenter_IncreaseAngle:
    addi.w  #0x8, BravooMan_FormationPrimaryAngle(a5)
    bra.opt  BravooMan_MoveAngleTowardCenter_UpdateFormation
BravooMan_MoveAngleTowardCenter_DecreaseAngle:
    subi.w  #0x8, BravooMan_FormationPrimaryAngle(a5)
    bra.opt  BravooMan_MoveAngleTowardCenter_UpdateFormation
BravooMan_MoveAngleTowardCenter_ReachedCenter:
    addq.w  #0x4, BravooMan_LifecyclePhase(a5)
    move.w  #0x0, BravooMan_FormationSecondaryAngle(a5)
BravooMan_MoveAngleTowardCenter_UpdateFormation:
    andi.w  #0x1f8, BravooMan_FormationSecondaryAngle(a5)
    bsr.w  BravooMan_Layout_RebuildFormationPreservingAngle56
    movea.l  #BravooMan_Layout_TargetAngles_Neutral, a0
    bsr.w  BravooMan_Layout_StepEightSlotAnglesBy4
    bsr.w  BravooMan_Layout_TranslateFormationAroundSelectedAnchor
    bra.w  BravooMan_Layout_AssignDrawPriorities
BravooMan_AlignFormationForTransition:
    bsr.w  BravooMan_Layout_RebuildFormationFromRawAngles
    movea.l  #BravooMan_Layout_TargetAngles_InitialDrop, a0
    bsr.w  BravooMan_Layout_StepEightSlotAnglesBy4
    bne.opt  BravooMan_AlignFormationForTransition_Update
    addq.w  #0x4, BravooMan_LifecyclePhase(a5)
    move.w  #0x13, FormationPhaseTimer.w
    move.b  #0xb5, d0
    jsr  SoundCommandQueue_Enqueue.l
BravooMan_AlignFormationForTransition_Update:
    bsr.w  BravooMan_Layout_TranslateFormationByController
    bra.w  BravooMan_Layout_AssignDrawPriorities
BravooMan_ApproachNextFormationPhase:
    cmpi.w  #0x0, FormationPhaseTimer.w
    bmi.opt  BravooMan_ApproachNextPhase_AfterTimer
    subi.w  #0x1, FormationPhaseTimer.w
    bra.opt  BravooMan_ApproachNextPhase_UpdateMotion
BravooMan_ApproachNextPhase_AfterTimer:
    move.w  FormationTargetAngle.w, d0
    move.w  BravooMan_FormationSlotAngle(a5), d1
    move.w  FormationTurnIncrement.w, d2
    cmp.w  d0, d1
    beq.opt  BravooMan_ApproachNextPhase_TargetReached
    add.w  d2, BravooMan_FormationSlotAngle(a5)
    andi.w  #0x1fc, BravooMan_FormationSlotAngle(a5)
    bra.opt  BravooMan_ApproachNextPhase_UpdateMotion
BravooMan_ApproachNextPhase_TargetReached:
    move.w  d2, d2
    bmi.opt  BravooMan_ApproachNextPhase_CheckNegativeBoundary
    cmpi.w  #0x160, recScreenX(a5)
    bpl.opt  BravooMan_ApproachNextPhase_BeginRotation
    bra.opt  BravooMan_ApproachNextPhase_UpdateMotion
BravooMan_ApproachNextPhase_CheckNegativeBoundary:
    cmpi.w  #0xc0, recScreenX(a5)
    bpl.opt  BravooMan_ApproachNextPhase_UpdateMotion
BravooMan_ApproachNextPhase_BeginRotation:
    addq.w  #0x4, BravooMan_LifecyclePhase(a5)
    move.w  #0x80, FormationPhaseTimer.w
    bclr  #0x4, FormationPart09Record+recCollisionMembership.w
    move.w  #BravooMan_FlashOff, FormationPart09Record+BravooMan_Layout_AttackFlashFlag.w
    bclr  #0x4, FormationPart10Record+recCollisionMembership.w
    move.w  #BravooMan_FlashOff, FormationPart10Record+BravooMan_Layout_AttackFlashFlag.w
    bclr  #0x4, FormationPart11Record+recCollisionMembership.w
    move.w  #BravooMan_FlashOff, FormationPart11Record+BravooMan_Layout_AttackFlashFlag.w
    bclr  #0x4, FormationPart12Record+recCollisionMembership.w
    move.w  #BravooMan_FlashOff, FormationPart12Record+BravooMan_Layout_AttackFlashFlag.w
BravooMan_ApproachNextPhase_UpdateMotion:
    move.w  FormationPhaseDuration.w, d0
    sub.w  d0, BravooMan_FormationPrimaryAngle(a5)
    andi.w  #0x1fe, BravooMan_FormationPrimaryAngle(a5)
    bra.w  BravooMan_UpdateVelocityAndFormation
BravooMan_RotateFormationToPhase:
    move.w  FormationTurnIncrement.w, d0
    add.w  d0, BravooMan_FormationSlotAngle(a5)
    andi.w  #0x1fc, BravooMan_FormationSlotAngle(a5)
    bne.opt  BravooMan_RotateFormationToPhase_UpdateMotion
    addq.w  #0x4, BravooMan_LifecyclePhase(a5)
BravooMan_RotateFormationToPhase_UpdateMotion:
    move.w  FormationPhaseDuration.w, d0
    sub.w  d0, BravooMan_FormationPrimaryAngle(a5)
    andi.w  #0x1fe, BravooMan_FormationPrimaryAngle(a5)
    bra.w  BravooMan_UpdateVelocityAndFormation
BravooMan_StopFormationAndShowBanner:
    move.l  #0x0, recMotionY(a5)
    move.l  #0x0, recMotionX(a5)
    subq.w  #0x8, BravooMan_FormationPrimaryAngle(a5)
    andi.w  #0x1f8, BravooMan_FormationPrimaryAngle(a5)
    cmpi.w  #0x80, BravooMan_FormationPrimaryAngle(a5)
    bne.w  BravooMan_UpdateFormationFromCurrentVelocity
    move.w  #0x0, BravooMan_FormationSecondaryAngle(a5)
    move.w  #0x80, BravooMan_FormationPrimaryAngle(a5)
    move.w  #BravooMan_Phase_DescendSelectSide, BravooMan_LifecyclePhase(a5)
    move.w  #BannerMode_ShowUntilTimeout, BannerMode.w
    move.w  #0x60, BannerTimer.w
    move.l  #BannerText_EnergyRegeneration, BannerMessageListCursor.w
    move.w  #BannerTiming_Blink, BannerTimingMask.w
    bra.w  BravooMan_UpdateFormationFromCurrentVelocity
BravooMan_DescendFormationForBurst:
    movea.l  #BravooMan_Layout_TargetAngles_Exit, a0
    bsr.w  BravooMan_Layout_StepEightSlotAnglesBy4
    move.w  BravooMan_FormationPrimaryAngle(a5), d0
    add.w  FormationAngleStep.w, d0
    andi.w  #0x1f8, d0
    move.w  d0, BravooMan_FormationPrimaryAngle(a5)
    move.w  FormationTargetAngle.w, d1
    addi.w  #0x100, d1
    andi.w  #0x1fe, d1
    cmp.w  d1, d0
    bne.opt  BravooMan_DescendFormationForBurst_Update
    bclr  #0x4, FormationPart07Record+recCollisionMembership.w
    move.w  #BravooMan_FlashOff, FormationPart07Record+BravooMan_Layout_AttackFlashFlag.w
    bclr  #0x4, FormationPart13Record+recCollisionMembership.w
    move.w  #BravooMan_FlashOff, FormationPart13Record+BravooMan_Layout_AttackFlashFlag.w
    bclr  #0x4, FormationAnchorRecordA+recCollisionMembership.w
    move.w  #BravooMan_FlashOff, FormationAnchorRecordA+BravooMan_Layout_AttackFlashFlag.w
    move.w  #BravooMan_Phase_AlignToTarget, BravooMan_LifecyclePhase(a5)
BravooMan_DescendFormationForBurst_Update:
    bsr.w  BravooMan_Layout_RebuildFormationPreservingAngle56
    bsr.w  BravooMan_Layout_TranslateFormationAroundCf80Anchor
    bsr.w  BravooMan_Layout_AssignDrawPriorities
    rts
BravooMan_DescendFormationForBurstTrigger:
    cmpi.w  #0x168, recScreenY(a5)
    bmi.opt  BravooMan_BurstTrigger_ContinueDescent
    move.w  #0x40, BravooMan_BurstCountdownTimer(a5)
    move.w  #BravooMan_Phase_BurstCountdown, BravooMan_LifecyclePhase(a5)
BravooMan_CountdownBeforeBurst:
    subq.w  #0x1, BravooMan_BurstCountdownTimer(a5)
    bpl.opt  BravooMan_BurstTrigger_ContinueDescent
    bclr  #SceneEvent_RequestBit, SceneEventFlags.w
    movea.w  a5, a0
    move.w  #BravooMan_RecordLastIndex, d7
BravooMan_CountdownBeforeBurst_RetireRecords:
    move.w  #RecControl_Retire, recRenderState(a0)
    lea.l  ObjectRecordSize(a0), a0
    dbra  d7, BravooMan_CountdownBeforeBurst_RetireRecords
    bra.w  BravooMan_SpawnDefeatBurstRecords
BravooMan_BurstTrigger_ContinueDescent:
    addi.w  #0x10, BravooMan_FormationPrimaryAngle(a5)
    andi.w  #0x1f0, BravooMan_FormationPrimaryAngle(a5)
    movea.w  #FormationControllerRecord, a0
    move.w  #BravooMan_RecordLastIndex, d0
BravooMan_BurstTrigger_AdvanceRecordMotion:
    addi.l  #0x2000, recMotionY(a0)
    lea.l  ObjectRecordSize(a0), a0
    dbra  d0, BravooMan_BurstTrigger_AdvanceRecordMotion
    bra.w  BravooMan_Layout_AssignDrawPriorities
/* Uncalled alternate target entry; normal phase $54 selects angle $30. */
BravooMan_MoveFormationToZeroAngle:
    moveq  #0, d7
    bra.opt  BravooMan_MoveFormationToNextTarget_Update
BravooMan_MoveFormationToNextTarget:
    move.w  #0x30, d7
BravooMan_MoveFormationToNextTarget_Update:
    movea.l  #BravooMan_Layout_TargetAngles_Orbit, a0
    bsr.w  BravooMan_Layout_StepEightSlotAnglesBy4
    andi.w  #0x1f8, BravooMan_FormationSecondaryAngle(a5)
    move.w  BravooMan_FormationSecondaryAngle(a5), d0
    cmp.w  BravooMan_FormationSecondaryAngle(a5), d7
    beq.opt  BravooMan_MoveFormationToNextTarget_TargetReached
    cmpi.w  #0x130, BravooMan_FormationSecondaryAngle(a5)
    bpl.opt  BravooMan_MoveFormationToNextTarget_AdjustPositive
    cmpi.w  #0x30, BravooMan_FormationSecondaryAngle(a5)
    bmi.opt  BravooMan_MoveFormationToNextTarget_AdjustPositive
    subi.w  #0x8, BravooMan_FormationSecondaryAngle(a5)
    bra.opt  BravooMan_MoveFormationToNextTarget_ApplyAngle
BravooMan_MoveFormationToNextTarget_AdjustPositive:
    addi.w  #0x8, BravooMan_FormationSecondaryAngle(a5)
BravooMan_MoveFormationToNextTarget_ApplyAngle:
    andi.w  #0x1f8, BravooMan_FormationSecondaryAngle(a5)
    bra.opt  BravooMan_MoveFormationToNextTarget_UpdateFormation
BravooMan_MoveFormationToNextTarget_TargetReached:
    move.w  d3, d3
    bne.opt  BravooMan_MoveFormationToNextTarget_UpdateFormation
    bsr.w  BravooMan_ConfigureNextFormationPhase
BravooMan_MoveFormationToNextTarget_UpdateFormation:
    bsr.w  BravooMan_Layout_RebuildFormationPreservingAngle56
    bsr.w  BravooMan_Layout_SetSelectedAnchorY145
    move.w  #0x145, d0
    sub.w  BravooMan_Layout_OffsetY(a1), d0
    move.w  d0, recScreenY(a5)
    bsr.w  BravooMan_Layout_TranslateFormationByController
    bra.w  BravooMan_Layout_AssignDrawPriorities
/* One-shot: vitality is reset to zero before the next dispatch. No difficulty
 * score selection occurs here; 12046 is packed BCD. Scatter byte pairs are
 * signed (Y,X), each promoted to 16.16 then divided by sixteen. */
BravooMan_HandleDefeat:
    move.l  #0x12046, d0 /* 12,046 pts (BCD) */
    jsr  AwardScore.l
    movea.l  #FormationControllerRecord, a0
    movea.l  #BravooMan_DefeatBurstVelocityBytes, a1
    move.w  #0x10, d4
    move.w  #0x4, d1
    move.w  #0x0, recVitality(a5)
    move.b  #1<<SceneTransition_PrimaryEventCompleteBit, SceneTransitionFlags.w
BravooMan_HandleDefeat_InitializeNextScatterRecord:
    move.w  #RecControl_RenderMoving, recRenderState(a0)
    move.b  #CollisionMembership_None, recCollisionMembership(a0)
    move.w  #BravooMan_FlashOff, BravooMan_Layout_AttackFlashFlag(a0)
    moveq  #0, d0
    move.b  (a1)+, d0
    ext.w  d0
    swap  d0
    asr.l  d1, d0
    move.l  d0, recMotionY(a0)
    moveq  #0, d0
    move.b  (a1)+, d0
    ext.w  d0
    swap  d0
    asr.l  d1, d0
    move.l  d0, recMotionX(a0)
    lea.l  ObjectRecordSize(a0), a0
    dbra  d4, BravooMan_HandleDefeat_InitializeNextScatterRecord
    move.w  #RecControl_RenderMoving, recRenderState(a5)
    move.w  #BravooMan_Phase_BurstTrigger, BravooMan_LifecyclePhase(a5)
    move.b  #0xd2, d0
    jmp  SoundCommandQueue_Enqueue.l

/*
 * Seventeen signed (Y,X) velocity byte pairs, in contiguous record order.
 */
BravooMan_DefeatBurstVelocityBytes:
BravooMan_DefeatBurstVelocityBytes_Data:
    .byte  0xD8,0xF8,0xC0,0x00,0xC8,0xF4,0xD0,0x0C
    .byte  0xE0,0x08,0xB8,0xE8,0xB8,0x18,0xD8,0xE8
    .byte  0xD8,0x18,0xC0,0xE4,0xC8,0xE0,0xC0,0x1C
    .byte  0xC8,0x20,0xE0,0xE4,0xE8,0xE0,0xE0,0x1C
    .byte  0xE8,0x20

/*
 * Derive this object's 16.16 velocity from angle word $56, then run the
 * shared formation update below.
 */
BravooMan_UpdateVelocityAndFormation:
    movea.l  #SineTable, a0
    move.w  BravooMan_FormationSlotAngle(a5), d0
    addi.w  #0x180, d0
    andi.w  #0x1fe, d0
    adda.w  d0, a0
    move.w  (a0), d0
    ext.l  d0
    asl.l  #0x3, d0
    move.l  d0, recMotionY(a5)
    move.w  TrigTable_CosineOffsetFromSineBytes(a0), d0
    eori.w  #0xffff, d0
    addq.w  #0x1, d0
    ext.l  d0
    asl.l  #0x3, d0
    move.l  d0, recMotionX(a5)
/*
 * Rebuild the linked 17-record formation using the current velocity and
 * angular fields, without changing the controller's velocity first.
 */
BravooMan_UpdateFormationFromCurrentVelocity:
    bsr.opt  BravooMan_Layout_CalculateFormationOffsets
    bsr.w  BravooMan_Layout_TranslateFormationByController
    bsr.w  BravooMan_Layout_AssignDrawPriorities
    rts
/* Uncalled alternate rebuild entry; kept separate from the returning update. */
BravooMan_Layout_RebuildFormationWithSlotAngle:
    movem.l  d7/a0-a4, -(a7)
    bsr.w  BravooMan_Layout_UpdateEightFollowerScaledVectors
    bsr.w  BravooMan_Layout_LoadPrimaryAngleVectors
    bsr.w  BravooMan_Layout_CalculateSecondaryScaledVectors
    bra.w  BravooMan_Layout_StoreCalculatedSlotOffsets
/*
 * Rebuild the linked formation while temporarily removing controller angle $56
 * from the shared trigonometric placement calculation.
 */
BravooMan_Layout_RebuildFormationPreservingAngle56:
    movem.l  d7/a0-a4, -(a7)
    bsr.w  BravooMan_Layout_UpdateEightFollowerScaledVectors
    bsr.w  BravooMan_Layout_LoadPrimaryAngleVectors
    move.w  BravooMan_FormationSlotAngle(a5), FormationSavedSlotAngle.w
    move.w  #0x0, BravooMan_FormationSlotAngle(a5)
    bsr.w  BravooMan_Layout_CalculateSecondaryScaledVectors
    move.w  FormationSavedSlotAngle.w, BravooMan_FormationSlotAngle(a5)
    bra.opt  BravooMan_Layout_StoreCalculatedSlotOffsets
/*
 * Rebuild the formation after writing unscaled trig vectors into the eight
 * follower records and loading both the primary and quarter-turn basis vectors.
 */
BravooMan_Layout_RebuildFormationFromRawAngles:
    movem.l  d7/a0-a4, -(a7)
    bsr.w  BravooMan_Layout_UpdateEightFollowerRawVectors
    bsr.w  BravooMan_Layout_LoadPrimaryAndQuarterTurnVectors
    bra.opt  BravooMan_Layout_StoreCalculatedSlotOffsets
BravooMan_Layout_CalculateFormationOffsets:
    movem.l  d7/a0-a4, -(a7)
    bsr.w  BravooMan_Layout_LoadPrimaryAngleVectors
    bsr.w  BravooMan_Layout_CalculateSecondaryScaledVectors
    movea.l  #FormationPart09Record, a0
    move.w  a3, BravooMan_Layout_VectorX(a0)
    move.w  a4, BravooMan_Layout_VectorY(a0)
    move.w  a3, BravooMan_Layout_VectorX+BravooMan_RecordSlot1Offset(a0)
    move.w  a4, BravooMan_Layout_VectorY+BravooMan_RecordSlot1Offset(a0)
    move.w  d0, BravooMan_Layout_VectorX+BravooMan_RecordSlot2Offset(a0)
    move.w  d7, BravooMan_Layout_VectorY+BravooMan_RecordSlot2Offset(a0)
    move.w  d0, BravooMan_Layout_VectorX+BravooMan_RecordSlot3Offset(a0)
    move.w  d7, BravooMan_Layout_VectorY+BravooMan_RecordSlot3Offset(a0)
    move.w  a1, BravooMan_Layout_VectorX+BravooMan_RecordSlot4Offset(a0)
    move.w  a2, BravooMan_Layout_VectorY+BravooMan_RecordSlot4Offset(a0)
    move.w  a1, BravooMan_Layout_VectorX+BravooMan_RecordSlot5Offset(a0)
    move.w  a2, BravooMan_Layout_VectorY+BravooMan_RecordSlot5Offset(a0)
    move.w  a1, BravooMan_Layout_VectorX+BravooMan_RecordSlot6Offset(a0)
    move.w  a2, BravooMan_Layout_VectorY+BravooMan_RecordSlot6Offset(a0)
    move.w  a1, BravooMan_Layout_VectorX+BravooMan_RecordSlot7Offset(a0)
    move.w  a2, BravooMan_Layout_VectorY+BravooMan_RecordSlot7Offset(a0)
BravooMan_Layout_StoreCalculatedSlotOffsets:
    move.w  a1, d3
    move.w  a2, d4
    asr.w  #0x8, d3
    asr.w  #0x8, d4
    movea.l  #FormationPart04Record, a0
    move.w  d3, BravooMan_Layout_OffsetX(a0)
    move.w  d4, BravooMan_Layout_OffsetY(a0)
    move.w  a1, d5
    move.w  a2, d6
    asr.w  #0x1, d5
    asr.w  #0x1, d6
    add.w  a1, d5
    add.w  a2, d6
    move.w  d5, BravooMan_FormationOffsetX(a5)
    move.w  d6, BravooMan_FormationOffsetY(a5)
    move.w  a3, d3
    move.w  a4, d4
    add.w  d5, d3
    add.w  d6, d4
    move.w  d3, d5
    move.w  d4, d6
    asr.w  #0x8, d3
    asr.w  #0x8, d4
    movea.l  #FormationPart07Record, a0
    move.w  d3, BravooMan_Layout_OffsetX(a0)
    move.w  d4, BravooMan_Layout_OffsetY(a0)
    movea.l  #FormationPart13Record, a0
    move.w  BravooMan_Layout_VectorX(a0), d3
    move.w  BravooMan_Layout_VectorY(a0), d4
    add.w  d5, d3
    add.w  d6, d4
    move.w  d3, d5
    move.w  d4, d6
    asr.w  #0x8, d3
    asr.w  #0x8, d4
    move.w  d3, BravooMan_Layout_OffsetX(a0)
    move.w  d4, BravooMan_Layout_OffsetY(a0)
    movea.l  #FormationAnchorRecordA, a0
    move.w  BravooMan_Layout_VectorX(a0), d3
    move.w  BravooMan_Layout_VectorY(a0), d4
    add.w  d5, d3
    add.w  d6, d4
    asr.w  #0x8, d3
    asr.w  #0x8, d4
    move.w  d3, BravooMan_Layout_OffsetX(a0)
    move.w  d4, BravooMan_Layout_OffsetY(a0)
    move.w  BravooMan_FormationOffsetX(a5), d5
    move.w  BravooMan_FormationOffsetY(a5), d6
    move.w  d0, d3
    move.w  d7, d4
    add.w  d5, d3
    add.w  d6, d4
    move.w  d3, d5
    move.w  d4, d6
    asr.w  #0x8, d3
    asr.w  #0x8, d4
    movea.l  #FormationPart08Record, a0
    move.w  d3, BravooMan_Layout_OffsetX(a0)
    move.w  d4, BravooMan_Layout_OffsetY(a0)
    movea.l  #FormationPart15Record, a0
    move.w  BravooMan_Layout_VectorX(a0), d3
    move.w  BravooMan_Layout_VectorY(a0), d4
    add.w  d5, d3
    add.w  d6, d4
    move.w  d3, d5
    move.w  d4, d6
    asr.w  #0x8, d3
    asr.w  #0x8, d4
    move.w  d3, BravooMan_Layout_OffsetX(a0)
    move.w  d4, BravooMan_Layout_OffsetY(a0)
    movea.l  #FormationAnchorRecordB, a0
    move.w  BravooMan_Layout_VectorX(a0), d3
    move.w  BravooMan_Layout_VectorY(a0), d4
    add.w  d5, d3
    add.w  d6, d4
    asr.w  #0x8, d3
    asr.w  #0x8, d4
    move.w  d3, BravooMan_Layout_OffsetX(a0)
    move.w  d4, BravooMan_Layout_OffsetY(a0)
    move.w  d1, d3
    move.w  d2, d4
    add.w  d3, d3
    add.w  d4, d4
    asr.w  #0x8, d3
    asr.w  #0x8, d4
    movea.l  #FormationLeaderRecord, a0
    move.w  d3, BravooMan_Layout_OffsetX(a0)
    move.w  d4, BravooMan_Layout_OffsetY(a0)
    move.w  a3, d3
    move.w  a4, d4
    asr.w  #0x1, d3
    asr.w  #0x1, d4
    add.w  d1, d3
    add.w  d2, d4
    move.w  d3, d5
    move.w  d4, d6
    asr.w  #0x8, d3
    asr.w  #0x8, d4
    movea.l  #FormationPart02Record, a0
    move.w  d3, BravooMan_Layout_OffsetX(a0)
    move.w  d4, BravooMan_Layout_OffsetY(a0)
    move.w  d1, d3
    move.w  d2, d4
    asr.w  #0x1, d3
    asr.w  #0x1, d4
    add.w  d3, d5
    add.w  d4, d6
    move.w  a3, d3
    move.w  a4, d4
    add.w  d5, d3
    add.w  d6, d4
    move.w  d3, d5
    move.w  d4, d6
    asr.w  #0x8, d3
    asr.w  #0x8, d4
    movea.l  #FormationPart05Record, a0
    move.w  d3, BravooMan_Layout_OffsetX(a0)
    move.w  d4, BravooMan_Layout_OffsetY(a0)
    movea.l  #FormationPart09Record, a0
    move.w  BravooMan_Layout_VectorX(a0), d3
    move.w  BravooMan_Layout_VectorY(a0), d4
    add.w  d5, d3
    add.w  d6, d4
    move.w  d3, d5
    move.w  d4, d6
    asr.w  #0x8, d3
    asr.w  #0x8, d4
    move.w  d3, BravooMan_Layout_OffsetX(a0)
    move.w  d4, BravooMan_Layout_OffsetY(a0)
    movea.l  #FormationPart10Record, a0
    move.w  BravooMan_Layout_VectorX(a0), d3
    move.w  BravooMan_Layout_VectorY(a0), d4
    add.w  d5, d3
    add.w  d6, d4
    asr.w  #0x8, d3
    asr.w  #0x8, d4
    move.w  d3, BravooMan_Layout_OffsetX(a0)
    move.w  d4, BravooMan_Layout_OffsetY(a0)
    move.w  d0, d3
    move.w  d7, d4
    asr.w  #0x1, d3
    asr.w  #0x1, d4
    add.w  d1, d3
    add.w  d2, d4
    move.w  d3, d5
    move.w  d4, d6
    asr.w  #0x8, d3
    asr.w  #0x8, d4
    movea.l  #FormationPart03Record, a0
    move.w  d3, BravooMan_Layout_OffsetX(a0)
    move.w  d4, BravooMan_Layout_OffsetY(a0)
    move.w  d1, d3
    move.w  d2, d4
    asr.w  #0x1, d3
    asr.w  #0x1, d4
    add.w  d3, d5
    add.w  d4, d6
    move.w  d0, d3
    move.w  d7, d4
    add.w  d5, d3
    add.w  d6, d4
    move.w  d3, d5
    move.w  d4, d6
    asr.w  #0x8, d3
    asr.w  #0x8, d4
    movea.l  #FormationPart06Record, a0
    move.w  d3, BravooMan_Layout_OffsetX(a0)
    move.w  d4, BravooMan_Layout_OffsetY(a0)
    movea.l  #FormationPart11Record, a0
    move.w  BravooMan_Layout_VectorX(a0), d3
    move.w  BravooMan_Layout_VectorY(a0), d4
    add.w  d5, d3
    add.w  d6, d4
    move.w  d3, d5
    move.w  d4, d6
    asr.w  #0x8, d3
    asr.w  #0x8, d4
    move.w  d3, BravooMan_Layout_OffsetX(a0)
    move.w  d4, BravooMan_Layout_OffsetY(a0)
    movea.l  #FormationPart12Record, a0
    move.w  BravooMan_Layout_VectorX(a0), d3
    move.w  BravooMan_Layout_VectorY(a0), d4
    add.w  d5, d3
    add.w  d6, d4
    asr.w  #0x8, d3
    asr.w  #0x8, d4
    move.w  d3, BravooMan_Layout_OffsetX(a0)
    move.w  d4, BravooMan_Layout_OffsetY(a0)
    movem.l  (a7)+, d7/a0-a4
    rts
/*
 * Load the formation angle's two lookup values as the primary basis vector and
 * also return their ones-complement forms in D1/D2.
 */
BravooMan_Layout_LoadPrimaryAngleVectors:
    move.w  BravooMan_FormationSlotAngle(a5), d0
    movea.l  #FormationWaveSamples, a1
    movea.l  #FormationWaveCosineSamples, a2
    move.w  (a1, d0.w), d1
    move.w  (a2, d0.w), d2
    movea.w  d1, a1
    movea.w  d2, a2
    eori.w  #0xffff, d1
    eori.w  #0xffff, d2
    rts
/*
 * Load the primary basis vector plus the vector a quarter turn later, returning
 * both normal and ones-complement forms for the formation layout.
 */
BravooMan_Layout_LoadPrimaryAndQuarterTurnVectors:
    move.w  BravooMan_FormationSlotAngle(a5), d0
    movea.l  #FormationWaveSamples, a3
    movea.l  #FormationWaveCosineSamples, a4
    move.w  (a3, d0.w), d1
    move.w  (a4, d0.w), d2
    movea.w  d1, a1
    movea.w  d2, a2
    eori.w  #0xffff, d1
    eori.w  #0xffff, d2
    addi.w  #0x80, d0
    andi.w  #0x1fe, d0
    move.w  (a3, d0.w), d3
    move.w  (a4, d0.w), d4
    move.w  d3, d0
    move.w  d4, d7
    eori.w  #0xffff, d3
    eori.w  #0xffff, d4
    movea.w  d3, a3
    movea.w  d4, a4
    rts
/*
 * Derive the secondary basis vector from fields +$52/+54 and angle +$56,
 * scaling it by the generated lookup table at $FFFF9400.
 */
BravooMan_Layout_CalculateSecondaryScaledVectors:
    move.w  BravooMan_FormationSecondaryAngle(a5), d0
    add.w  BravooMan_FormationPrimaryAngle(a5), d0
    andi.w  #0x1fe, d0
    movea.l  #FormationWaveSamples, a3
    move.w  (a3, d0.w), d7
    asr.w  #0x8, d7
    move.w  BravooMan_FormationSlotAngle(a5), d0
    addi.w  #0x80, d0
    andi.w  #TrigWave_OffsetMask, d0
    movea.l  #SineTable, a3
    movea.l  #CosineTable, a4
    move.w  (a3, d0.w), d3
    move.w  (a4, d0.w), d4
    muls.w  d7, d3
    muls.w  d7, d4
    asr.l  #0x6, d3
    asr.l  #0x6, d4
    move.w  d3, d0
    move.w  d4, d7
    eori.w  #0xffff, d3
    eori.w  #0xffff, d4
    movea.w  d3, a3
    movea.w  d4, a4
    rts
/*
 * Recalculate scaled vector fields +$52/+54 for the eight followers beginning
 * at $FFFFCCE0.
 */
BravooMan_Layout_UpdateEightFollowerScaledVectors:
    movea.l  #FormationWaveSamples, a0
    movea.l  #FormationWaveCosineSamples, a1
    movea.l  #SineTable, a2
    movea.l  #FormationPart09Record, a3
    move.w  #BravooMan_VectorLastIndex, d6
BravooMan_Layout_UpdateEightFollowerScaledVectors_NextFollower:
    move.w  BravooMan_Layout_Angle(a3), d0
    bsr.opt  BravooMan_Layout_CalculateScaledFollowerVector
    move.w  d3, BravooMan_Layout_VectorX(a3)
    move.w  d4, BravooMan_Layout_VectorY(a3)
    lea.l  ObjectRecordSize(a3), a3
    dbra  d6, BravooMan_Layout_UpdateEightFollowerScaledVectors_NextFollower
    rts
/*
 * Copy raw generated trig vectors into fields +$52/+54 of eight followers.
 */
BravooMan_Layout_UpdateEightFollowerRawVectors:
    movea.l  #FormationWaveSamples, a0
    movea.l  #FormationWaveCosineSamples, a1
    movea.l  #FormationPart09Record, a2
    move.w  #BravooMan_VectorLastIndex, d6
BravooMan_Layout_UpdateEightFollowerRawVectors_NextFollower:
    move.w  BravooMan_Layout_Angle(a2), d0
    move.w  (a0, d0.w), d3
    move.w  (a1, d0.w), d4
    move.w  d3, BravooMan_Layout_VectorX(a2)
    move.w  d4, BravooMan_Layout_VectorY(a2)
    lea.l  ObjectRecordSize(a2), a2
    dbra  d6, BravooMan_Layout_UpdateEightFollowerRawVectors_NextFollower
    rts
BravooMan_Layout_CalculateScaledFollowerVector:
    move.w  (a0, d0.w), d3
    move.w  (a1, d0.w), d4
    asr.w  #0x8, d3
    move.w  BravooMan_FormationSecondaryAngle(a5), d0
    add.w  BravooMan_FormationPrimaryAngle(a5), d0
    andi.w  #0x1fe, d0
    addi.w  #0x80, d0
    andi.w  #0x1fe, d0
    move.w  (a2, d0.w), d7
    muls.w  d7, d3
    asr.l  #0x6, d3
    rts
/*
 * Select the `$CEC0` or `$CF80` anchor from controller field +$50 and force its
 * Y coordinate to $145.
 */
BravooMan_Layout_SetSelectedAnchorY145:
    move.w  BravooMan_AnchorSelector(a5), d5
    beq.opt  BravooMan_Layout_SetSelectedAnchorY145_UseCec0Anchor
    movea.l  #FormationAnchorRecordB, a1
    move.w  #0x145, recScreenY(a1)
    rts
BravooMan_Layout_SetSelectedAnchorY145_UseCec0Anchor:
    movea.l  #FormationAnchorRecordA, a1
    move.w  #0x145, recScreenY(a1)
    rts
BravooMan_Layout_TranslateFormationAroundSelectedAnchor:
    move.w  BravooMan_AnchorSelector(a5), d5
    beq.opt  BravooMan_Layout_TranslateFormationAroundSelectedAnchor_UseCec0Anchor
BravooMan_Layout_TranslateFormationAroundCf80Anchor:
    movea.l  #FormationAnchorRecordB, a1
    move.w  #0x145, recScreenY(a1)
    bra.opt  BravooMan_Layout_TranslateFormationAroundAnchor
BravooMan_Layout_TranslateFormationAroundSelectedAnchor_UseCec0Anchor:
    movea.l  #FormationAnchorRecordA, a1
    move.w  #0x145, recScreenY(a1)
    bra.opt  BravooMan_Layout_TranslateFormationAroundAnchor
BravooMan_Layout_TranslateFormationByController:
    movea.l  #0x0, a1
    bra.opt  BravooMan_Layout_TranslateFormation_ApplyFollowerOffsets
BravooMan_Layout_TranslateFormationAroundAnchor:
    move.w  recScreenX(a1), d0
    sub.w  BravooMan_Layout_OffsetX(a1), d0
    move.w  d0, recScreenX(a5)
    move.w  #0x145, d0
    sub.w  BravooMan_Layout_OffsetY(a1), d0
    move.w  d0, recScreenY(a5)
BravooMan_Layout_TranslateFormation_ApplyFollowerOffsets:
    movea.l  #FormationLeaderRecord, a0
    moveq  #BravooMan_FollowerLastIndex, d6
BravooMan_Layout_TranslateFormation_UpdateFollowerPosition:
    cmpa.w  a0, a1
    beq.opt  BravooMan_Layout_TranslateFormation_SkipSelectedFollower
    move.w  BravooMan_Layout_OffsetX(a0), d0
    add.w  recScreenX(a5), d0
    move.w  d0, recScreenX(a0)
    move.w  BravooMan_Layout_OffsetY(a0), d0
    add.w  recScreenY(a5), d0
    move.w  d0, recScreenY(a0)
BravooMan_Layout_TranslateFormation_SkipSelectedFollower:
    lea.l  ObjectRecordSize(a0), a0
    dbra  d6, BravooMan_Layout_TranslateFormation_UpdateFollowerPosition
    rts
/*
 * Choose a boundary-response phase from the record selector, current phase, facing,
 * X position, and two random bits.
 */
BravooMan_SelectBoundaryTurnResponse:
    move.w  RandomState.w, d2
    andi.w  #0x3, d2
    cmpi.w  #ObjectSelector_BravooManEntryTrigger, recType(a5)
    beq.opt  BravooMan_SelectBoundaryTurnResponse_CheckEntryTrigger
    cmpi.w  #BravooMan_Phase_AdvanceMotion, BravooMan_LifecyclePhase(a5)
    bne.opt  BravooMan_SelectBoundaryTurnResponse_ReturnWithoutChange
    move.w  BravooMan_FormationPrimaryAngle(a5), d1
    bne.opt  BravooMan_SelectBoundaryTurnResponse_CheckPrimaryAngleNonzero
    cmpi.w  #0x180, recScreenX(a5)
    bmi.opt  BravooMan_SelectBoundaryTurnResponse_ReturnWithoutChange
    move.w  d2, d2
    beq.w  BravooMan_ConfigureNextFormationPhase_InstallCenteringPhase
    move.w  #BravooMan_Phase_SweepAnglePositive, BravooMan_LifecyclePhase(a5)
    rts
BravooMan_SelectBoundaryTurnResponse_CheckPrimaryAngleNonzero:
    cmpi.w  #0xa0, recScreenX(a5)
    bpl.opt  BravooMan_SelectBoundaryTurnResponse_ReturnWithoutChange
    move.w  d2, d2
    beq.w  BravooMan_ConfigureNextFormationPhase_InstallCenteringPhase
    move.w  #BravooMan_Phase_SweepAngleNegative, BravooMan_LifecyclePhase(a5)
BravooMan_SelectBoundaryTurnResponse_ReturnWithoutChange:
    rts
/* The entry-trigger selector uses the target-relative threshold path below. */
BravooMan_SelectBoundaryTurnResponse_CheckEntryTrigger:
    cmpi.w  #BravooMan_Phase_AdvanceMotion, BravooMan_LifecyclePhase(a5)
    bne.opt  BravooMan_SelectBoundaryTurnResponse_ReturnEntryTrigger
    move.w  RunningRank.w, d2
    eori.w  #RunningRank_Max, d2
    asl.w  #0x4, d2
    movea.l  FormationTargetRecord.w, a0
    move.w  recScreenX(a0), d0
    move.w  BravooMan_FormationPrimaryAngle(a5), d1
    bne.opt  BravooMan_SelectBoundaryTurnResponse_CheckEntryTriggerAngleNonzero
    eori.w  #0xffff, d2
    cmpi.w  #0x1a0, recScreenX(a5)
    bmi.opt  BravooMan_SelectBoundaryTurnResponse_CheckEntryTriggerTargetDeltaNegative
    move.w  #BravooMan_Phase_SweepAnglePositive, BravooMan_LifecyclePhase(a5)
    rts
BravooMan_SelectBoundaryTurnResponse_CheckEntryTriggerAngleNonzero:
    cmpi.w  #0x80, recScreenX(a5)
    bpl.opt  BravooMan_SelectBoundaryTurnResponse_CheckEntryTriggerTargetDeltaPositive
    move.w  #BravooMan_Phase_SweepAngleNegative, BravooMan_LifecyclePhase(a5)
BravooMan_SelectBoundaryTurnResponse_ReturnEntryTrigger:
    rts
BravooMan_SelectBoundaryTurnResponse_CheckEntryTriggerTargetDeltaNegative:
    sub.w  recScreenX(a5), d0
    bpl.opt  BravooMan_SelectBoundaryTurnResponse_ReturnEntryTrigger
    cmp.w  d2, d0
    bpl.opt  BravooMan_SelectBoundaryTurnResponse_ReturnEntryTrigger
    move.w  #BravooMan_Phase_SweepAnglePositive, BravooMan_LifecyclePhase(a5)
    rts
BravooMan_SelectBoundaryTurnResponse_CheckEntryTriggerTargetDeltaPositive:
    sub.w  recScreenX(a5), d0
    bmi.opt  BravooMan_SelectBoundaryTurnResponse_ReturnEntryTrigger
    cmp.w  d2, d0
    bmi.opt  BravooMan_SelectBoundaryTurnResponse_ReturnEntryTrigger
    move.w  #BravooMan_Phase_SweepAngleNegative, BravooMan_LifecyclePhase(a5)
    rts
/*
 * While phase $14 is active, test both players against the controller's
 * facing side and choose the next motion globals/phase when one is close.
 */
BravooMan_CheckPlayersAndChooseNextMotion:
    cmpi.w  #BravooMan_Phase_AdvanceMotion, BravooMan_LifecyclePhase(a5)
    bne.opt  BravooMan_CheckPlayers_ReturnNoTrigger
    cmpi.w  #ObjectSelector_BravooMan, recType(a5)
    beq.opt  BravooMan_CheckPlayers_SetProximityThresholds
    move.w  #0x30, d1
    move.w  #0xffd0, d2
    bra.w  BravooMan_CheckPlayers_SetProximityThresholds
BravooMan_CheckPlayers_SetProximityThresholds:
    move.w  #0x40, d1
    move.w  #0xffc0, d2
    movea.l  #Player1Record+0x10, a0
    move.w  #0x1, d4
BravooMan_CheckPlayers_TestNextPlayer:
    move.w  (a0), d0
    cmpi.w  #0x100, BravooMan_FormationPrimaryAngle(a5)
    beq.opt  BravooMan_CheckPlayers_CheckPrimaryAngle100
    sub.w  recScreenX(a5), d0
    bmi.opt  BravooMan_CheckPlayers_AdvanceToNextPlayer
    cmp.w  d1, d0
    bpl.opt  BravooMan_CheckPlayers_AdvanceToNextPlayer
    bra.opt  BravooMan_CheckPlayers_SetTurnIncrementPositive
BravooMan_CheckPlayers_CheckPrimaryAngle100:
    sub.w  recScreenX(a5), d0
    bpl.opt  BravooMan_CheckPlayers_AdvanceToNextPlayer
    cmp.w  d2, d0
    bpl.opt  BravooMan_CheckPlayers_SetTurnIncrementNegative
BravooMan_CheckPlayers_AdvanceToNextPlayer:
    movea.l  #Player2Record+0x10, a0
    dbra  d4, BravooMan_CheckPlayers_TestNextPlayer
BravooMan_CheckPlayers_ReturnNoTrigger:
    rts
BravooMan_CheckPlayers_SetTurnIncrementPositive:
    move.w  #0x8, FormationTurnIncrement.w
    bra.opt  BravooMan_CheckPlayers_SetAngleStepFromSecondaryAngle
BravooMan_CheckPlayers_SetTurnIncrementNegative:
    move.w  #0xfff8, FormationTurnIncrement.w
BravooMan_CheckPlayers_SetAngleStepFromSecondaryAngle:
    cmpi.w  #0x100, BravooMan_FormationSecondaryAngle(a5)
    bpl.opt  BravooMan_CheckPlayers_SetAngleStepPositive
    move.w  #0xfff8, FormationAngleStep.w
    bra.opt  BravooMan_CheckPlayers_CommitPhaseSelection
BravooMan_CheckPlayers_SetAngleStepPositive:
    move.w  #0x8, FormationAngleStep.w
BravooMan_CheckPlayers_CommitPhaseSelection:
    move.w  BravooMan_FormationPrimaryAngle(a5), FormationTargetAngle.w
    cmpi.w  #0xa0, recScreenX(a5)
    bmi.opt  BravooMan_CheckPlayers_FallbackToMoveToTarget
    cmpi.w  #0x180, recScreenX(a5)
    bpl.opt  BravooMan_CheckPlayers_FallbackToMoveToTarget
    move.w  RandomState.w, d0
    andi.w  #0x1, d0
    move.w  d0, FormationSideSelector.w
    move.w  RandomState_Byte2.w, d0
    andi.w  #0x30, d0
    bne.opt  BravooMan_CheckPlayers_FallbackToMoveToTarget
    move.w  RunningRank.w, FormationPatternValue.w
    move.w  #BravooMan_Phase_AdvancePhaseAngle, BravooMan_LifecyclePhase(a5)
    rts
BravooMan_CheckPlayers_FallbackToMoveToTarget:
    move.l  #0x0, recMotionX(a5)
    move.w  #BravooMan_Phase_MoveToNextTarget, BravooMan_LifecyclePhase(a5)
    rts
/*
 * Configure the next formation phase: choose a target-angle row and lifecycle phase,
 * enable the participating slot records, and install phase velocity.
 */
BravooMan_ConfigureNextFormationPhase:
    cmpi.w  #ObjectSelector_BravooManEntryTrigger, recType(a5)
    beq.w  BravooMan_ConfigurePhaseFromSlot
    move.w  FormationPatternValue.w, d1
    beq.opt  BravooMan_ConfigureNextFormationPhase_InstallAttackPattern
    move.w  RandomState.w, d1
    move.w  d1, d2
    andi.w  #0x3, d1
    cmpi.w  #0x2, d1
    bmi.w  BravooMan_ConfigureNextFormationPhase_InstallBurstDescentPhase
    cmpi.w  #0x2, d1
    beq.w  BravooMan_ConfigureNextFormationPhase_InstallSelectedGroupPhase
BravooMan_ConfigureNextFormationPhase_InstallAttackPattern:
    bset  #0x4, FormationPart13Record+recCollisionMembership.w
    bset  #0x5, FormationPart13Record+recCollisionPolicy.w
    move.w  #BravooMan_FlashOn, FormationPart13Record+BravooMan_Layout_AttackFlashFlag.w
    bset  #0x4, FormationAnchorRecordA+recCollisionMembership.w
    bset  #0x5, FormationAnchorRecordA+recCollisionPolicy.w
    move.w  #BravooMan_FlashOn, FormationAnchorRecordA+BravooMan_Layout_AttackFlashFlag.w
    bset  #0x4, FormationPart15Record+recCollisionMembership.w
    bset  #0x5, FormationPart15Record+recCollisionPolicy.w
    move.w  #BravooMan_FlashOn, FormationPart15Record+BravooMan_Layout_AttackFlashFlag.w
    bset  #0x4, FormationAnchorRecordB+recCollisionMembership.w
    bset  #0x5, FormationAnchorRecordB+recCollisionPolicy.w
    move.w  #BravooMan_FlashOn, FormationAnchorRecordB+BravooMan_Layout_AttackFlashFlag.w
    movea.l  #BravooMan_Layout_TargetAngles_AttackPatterns, a0
    move.w  #BravooMan_Phase_DescendAfterPhase, BravooMan_LifecyclePhase(a5)
    andi.w  #0x30, d2
    adda.w  d2, a0
    move.l  a0, FormationAnchorTablePtr.w
    move.w  #BravooMan_Anchor_Alternate, BravooMan_AnchorSelector(a5)
    move.l  #-0x34000, recMotionY(a5)
    cmpi.w  #0x100, BravooMan_FormationPrimaryAngle(a5)
    beq.opt  BravooMan_ConfigureNextFormationPhase_SetMotionForPrimaryAngle100
    move.l  #0x8000, recMotionX(a5)
    rts
BravooMan_ConfigureNextFormationPhase_SetMotionForPrimaryAngle100:
    move.l  #-0x8000, recMotionX(a5)
    rts
BravooMan_ConfigureNextFormationPhase_InstallSelectedGroupPhase:
    bset  #0x4, FormationPart13Record+recCollisionMembership.w
    bset  #0x5, FormationPart13Record+recCollisionPolicy.w
    move.w  #BravooMan_FlashOn, FormationPart13Record+BravooMan_Layout_AttackFlashFlag.w
    bset  #0x4, FormationAnchorRecordA+recCollisionMembership.w
    bset  #0x5, FormationAnchorRecordA+recCollisionPolicy.w
    move.w  #BravooMan_FlashOn, FormationAnchorRecordA+BravooMan_Layout_AttackFlashFlag.w
    subi.w  #0x2, FormationPatternValue.w
    movea.l  #BravooMan_Layout_TargetAngles_AttackPatterns, a0
    move.w  #BravooMan_Phase_DriveSelectedGroup, BravooMan_LifecyclePhase(a5)
    andi.w  #0x10, d2
    adda.w  d2, a0
    move.l  a0, FormationAnchorTablePtr.w
    move.w  #BravooMan_Anchor_Alternate, BravooMan_AnchorSelector(a5)
    move.w  RandomState.w, d1
    andi.w  #0x1, d1
    addq.w  #0x1, d1
    move.w  d1, FormationMotionTimer.w
    rts
BravooMan_ConfigureNextFormationPhase_InstallBurstDescentPhase:
    bset  #0x4, FormationPart13Record+recCollisionMembership.w
    bset  #0x5, FormationPart13Record+recCollisionPolicy.w
    move.w  #BravooMan_FlashOn, FormationPart13Record+BravooMan_Layout_AttackFlashFlag.w
    bset  #0x4, FormationAnchorRecordA+recCollisionMembership.w
    bset  #0x5, FormationAnchorRecordA+recCollisionPolicy.w
    move.w  #BravooMan_FlashOn, FormationAnchorRecordA+BravooMan_Layout_AttackFlashFlag.w
    subi.w  #0x2, FormationPatternValue.w
    move.w  #BravooMan_Phase_DescendForBurst, BravooMan_LifecyclePhase(a5)
    move.w  #BravooMan_Anchor_Alternate, BravooMan_AnchorSelector(a5)
    rts
BravooMan_ConfigureNextFormationPhase_InstallCenteringPhase:
    move.w  #BravooMan_Phase_CenterAngle, BravooMan_LifecyclePhase(a5)
    bset  #0x4, FormationPart09Record+recCollisionMembership.w
    bset  #0x5, FormationPart09Record+recCollisionPolicy.w
    move.w  #BravooMan_FlashOn, FormationPart09Record+BravooMan_Layout_AttackFlashFlag.w
    bset  #0x4, FormationPart10Record+recCollisionMembership.w
    bset  #0x5, FormationPart10Record+recCollisionPolicy.w
    move.w  #BravooMan_FlashOn, FormationPart10Record+BravooMan_Layout_AttackFlashFlag.w
    bset  #0x4, FormationPart11Record+recCollisionMembership.w
    bset  #0x5, FormationPart11Record+recCollisionPolicy.w
    move.w  #BravooMan_FlashOn, FormationPart11Record+BravooMan_Layout_AttackFlashFlag.w
    bset  #0x4, FormationPart12Record+recCollisionMembership.w
    bset  #0x5, FormationPart12Record+recCollisionPolicy.w
    move.w  #BravooMan_FlashOn, FormationPart12Record+BravooMan_Layout_AttackFlashFlag.w
    move.w  DifficultySetting.w, d0
    movea.l  #BravooMan_PhaseDurationByDifficulty, a0
    move.w  (a0, d0.w), FormationPhaseDuration.w
    move.l  #0x0, recMotionX(a5)
    move.w  BravooMan_FormationPrimaryAngle(a5), d0
    beq.opt  BravooMan_SetPhaseMotion80Minus4
    move.w  #0x180, FormationTargetAngle.w
    move.w  #0x4, FormationTurnIncrement.w
    rts

/*
 * difficulty-indexed value written to $FFFFCAEE.
 */
BravooMan_PhaseDurationByDifficulty:
    .2byte  0x0002
    .2byte  0x0004
    .2byte  0x0006
    .2byte  0x0010

BravooMan_SetPhaseMotion80Minus4:
    move.w  #0x80, FormationTargetAngle.w
    move.w  #0xfffc, FormationTurnIncrement.w
    rts
BravooMan_ConfigurePhaseFromSlot:
    move.w  #0x10, FormationAngleStep.w
    move.w  #BravooMan_Anchor_Alternate, BravooMan_AnchorSelector(a5)
    move.w  FormationSideSelector.w, d0
    bne.opt  BravooMan_ConfigurePhaseFromSlot_InstallHoldPhaseC
    move.w  #BravooMan_Phase_HoldPhaseB, BravooMan_LifecyclePhase(a5)
    move.w  #0x0, BravooMan_FormationSlotAngle(a5)
    move.l  #-0x5e000, recMotionY(a5)
    cmpi.w  #0x100, BravooMan_FormationPrimaryAngle(a5)
    beq.opt  BravooMan_ConfigurePhaseFromSlot_SetMotionForPrimaryAngle100
    move.l  #0x28000, recMotionX(a5)
    rts
BravooMan_ConfigurePhaseFromSlot_SetMotionForPrimaryAngle100:
    move.l  #-0x28000, recMotionX(a5)
    rts
BravooMan_ConfigurePhaseFromSlot_InstallHoldPhaseC:
    move.w  #BravooMan_Phase_HoldPhaseC, BravooMan_LifecyclePhase(a5)
    move.l  #-0x20000, recMotionY(a5)
    cmpi.w  #0x100, BravooMan_FormationPrimaryAngle(a5)
    beq.opt  BravooMan_ConfigurePhaseFromSlot_SetMotionForPrimaryAngle100_Alt
    move.l  #0x28000, recMotionX(a5)
    rts
BravooMan_ConfigurePhaseFromSlot_SetMotionForPrimaryAngle100_Alt:
    move.l  #-0x28000, recMotionX(a5)
    rts
BravooMan_EnterRotatePhase:
    move.w  #BravooMan_Phase_RotateToPhase, BravooMan_LifecyclePhase(a5)
    moveq  #0, d0
    move.l  d0, recMotionY(a5)
    move.l  #-0x20000, recMotionY(a5)
    cmpi.w  #0x100, BravooMan_FormationPrimaryAngle(a5)
    beq.opt  BravooMan_EnterRotatePhase_SetMotionForPrimaryAngle100
    move.l  #0x58000, recMotionX(a5)
    move.w  #0xfff0, FormationTurnIncrement.w
    rts
BravooMan_EnterRotatePhase_SetMotionForPrimaryAngle100:
    move.l  #-0x58000, recMotionX(a5)
    move.w  #0x10, FormationTurnIncrement.w
    rts
BravooMan_Layout_AssignFormationDrawOrder:
BravooMan_Layout_AssignDrawPriorities:
/*
 * Choose one of the two fixed slot orders from the controller's angular phase,
 * then assign drawing priorities 0,4,...,$40 to byte $20 of all 17 members.
 * This orders overlapping sprites; it does not change their lifecycle phase.
 */
    move.w  BravooMan_FormationSecondaryAngle(a5), d0
    addi.w  #0x80, d0
    add.w  BravooMan_FormationPrimaryAngle(a5), d0
    andi.w  #0x1fe, d0
    cmpi.w  #0x100, d0
    bpl.opt  BravooMan_Layout_AssignDrawPriorities_SelectReverseOrder
    movea.l  #BravooMan_Layout_SlotOrderPrimary, a1
    bra.opt  BravooMan_Layout_AssignDrawPriorities_Begin
BravooMan_Layout_AssignDrawPriorities_SelectReverseOrder:
    movea.l  #BravooMan_Layout_SlotOrderReversed, a1
BravooMan_Layout_AssignDrawPriorities_Begin:
    moveq  #0, d0
    move.w  #BravooMan_RecordLastIndex, d5
    movea.l  #SceneMap_ForegroundExpandedTileMap, a2
BravooMan_Layout_AssignDrawPriorities_AssignNext:
    movea.w  (a1)+, a2
    move.b  d0, recRenderPriorityBucket(a2)
    addq.w  #0x4, d0
    dbra  d5, BravooMan_Layout_AssignDrawPriorities_AssignNext
    rts

/*
 * Seventeen sign-extended short record addresses, each used exactly once.
 * These two permutations set sprite overlap order for opposite orientations.
 */
BravooMan_Layout_SlotOrderPrimary:
    .2byte  (FormationPart10Record & 0xFFFF)
    .2byte  (FormationPart09Record & 0xFFFF)
    .2byte  (FormationPart05Record & 0xFFFF)
    .2byte  (FormationAnchorRecordA & 0xFFFF)
    .2byte  (FormationPart13Record & 0xFFFF)
    .2byte  (FormationPart07Record & 0xFFFF)
    .2byte  (FormationPart02Record & 0xFFFF)
    .2byte  (FormationPart03Record & 0xFFFF)
    .2byte  (FormationLeaderRecord & 0xFFFF)
    .2byte  (FormationPart04Record & 0xFFFF)
    .2byte  (FormationControllerRecord & 0xFFFF)
    .2byte  (FormationPart06Record & 0xFFFF)
    .2byte  (FormationPart11Record & 0xFFFF)
    .2byte  (FormationPart12Record & 0xFFFF)
    .2byte  (FormationPart08Record & 0xFFFF)
    .2byte  (FormationPart15Record & 0xFFFF)
    .2byte  (FormationAnchorRecordB & 0xFFFF)
BravooMan_Layout_SlotOrderReversed:
    .2byte  (FormationPart12Record & 0xFFFF)
    .2byte  (FormationPart11Record & 0xFFFF)
    .2byte  (FormationPart06Record & 0xFFFF)
    .2byte  (FormationAnchorRecordB & 0xFFFF)
    .2byte  (FormationPart15Record & 0xFFFF)
    .2byte  (FormationPart08Record & 0xFFFF)
    .2byte  (FormationPart03Record & 0xFFFF)
    .2byte  (FormationPart02Record & 0xFFFF)
    .2byte  (FormationLeaderRecord & 0xFFFF)
    .2byte  (FormationPart04Record & 0xFFFF)
    .2byte  (FormationControllerRecord & 0xFFFF)
    .2byte  (FormationPart05Record & 0xFFFF)
    .2byte  (FormationPart09Record & 0xFFFF)
    .2byte  (FormationPart10Record & 0xFFFF)
    .2byte  (FormationPart07Record & 0xFFFF)
    .2byte  (FormationPart13Record & 0xFFFF)
    .2byte  (FormationAnchorRecordA & 0xFFFF)

/*
 * Move eight current slot angles toward the A0 target list by four units.
 * D3 returns nonzero when at least one slot changed.
 */
BravooMan_Layout_StepEightSlotAnglesBy4:
    move.w  #0x4, d4
    move.w  #0x1fc, d5
    bra.opt  BravooMan_Layout_StepEightSlotAngles_Begin
/*
 * Alternate entry using an eight-unit step and eight-unit alignment.
 */
BravooMan_Layout_StepEightSlotAnglesBy8:
    move.w  #0x8, d4
    move.w  #0x1f8, d5
BravooMan_Layout_StepEightSlotAngles_Begin:
    moveq  #0, d3
    movea.l  #FormationPart09Record+BravooMan_Layout_Angle, a1
    move.w  #BravooMan_VectorLastIndex, d0
BravooMan_Layout_StepEightSlotAngles_AdjustNext:
    move.w  (a0)+, d1
    move.w  (a1), d2
    cmp.w  d2, d1
    beq.opt  BravooMan_Layout_StepEightSlotAngles_Advance
    sub.w  d2, d1
    andi.w  #0x1fe, d1
    cmpi.w  #0x100, d1
    bpl.opt  BravooMan_Layout_StepEightSlotAngles_StepBackward
    add.w  d4, d2
    bra.opt  BravooMan_Layout_StepEightSlotAngles_Commit
BravooMan_Layout_StepEightSlotAngles_StepBackward:
    sub.w  d4, d2
BravooMan_Layout_StepEightSlotAngles_Commit:
    and.w  d5, d2
    move.w  d2, (a1)
    moveq  #1, d3
BravooMan_Layout_StepEightSlotAngles_Advance:
    lea.l  ObjectRecordSize(a1), a1
    dbra  d0, BravooMan_Layout_StepEightSlotAngles_AdjustNext
    move.w  d3, d3
    rts

/*
 * target angle lists consumed by BravooMan_Layout_StepEightSlotAnglesBy4/By8.
 */
BravooMan_Layout_TargetAngles_Neutral:
BravooMan_Layout_TargetAngles_Neutral_Data:
    .2byte  0x0000
    .2byte  0x0000
    .2byte  0x0000
    .2byte  0x0000
    .2byte  0x0000
    .2byte  0x0000
    .2byte  0x0000
    .2byte  0x0000
BravooMan_Layout_TargetAngles_InitialDrop:
BravooMan_Layout_TargetAngles_InitialDrop_Data:
    .2byte  0x0180
    .2byte  0x0180
    .2byte  0x0080
    .2byte  0x0080
    .2byte  0x0000
    .2byte  0x0000
    .2byte  0x0000
    .2byte  0x0000
BravooMan_Layout_TargetAngles_Orbit:
BravooMan_Layout_TargetAngles_Orbit_Data:
    .2byte  0x01C0
    .2byte  0x0060
    .2byte  0x01C0
    .2byte  0x0060
    .2byte  0x0050
    .2byte  0x01D0
    .2byte  0x0050
    .2byte  0x01D0
BravooMan_Layout_TargetAngles_AttackPatterns:
BravooMan_Layout_TargetAngles_AttackPatterns_Data:
    /* Four eight-WORD rows start here at $00/$10/$20/$30. The final two rows
     * are also the named Exit table below: these views intentionally overlap. */
    .2byte  0x00E0
    .2byte  0x0100
    .2byte  0x01C0
    .2byte  0x0040
    .2byte  0x0090
    .2byte  0x0000
    .2byte  0x01E0
    .2byte  0x01E0
    .2byte  0x00E0
    .2byte  0x00F0
    .2byte  0x00E0
    .2byte  0x00F0
    .2byte  0x0090
    .2byte  0x0078
    .2byte  0x01F0
    .2byte  0x01A0
BravooMan_Layout_TargetAngles_Exit:
BravooMan_Layout_TargetAngles_Exit_Data:
    .2byte  0x01E0
    .2byte  0x0060
    .2byte  0x0020
    .2byte  0x00A0
    .2byte  0x01A0
    .2byte  0x0160
    .2byte  0x00A0
    .2byte  0x0060
    .2byte  0x0060
    .2byte  0x0080
    .2byte  0x0060
    .2byte  0x0080
    .2byte  0x00C0
    .2byte  0x0060
    .2byte  0x00C0
    .2byte  0x0060

/*
 * Select an even byte index 0..$0A from the low seven bits of the summed angles.
 * A1 has six body attributes followed by six leader attributes (not interleaved
 * pairs). Odd frame + odd attack flag clears palette bits for attack flashing.
 */
BravooMan_Layout_ApplyRotatingTileAttributes:
    move.w  BravooMan_FormationSecondaryAngle(a5), d0
    add.w  BravooMan_FormationPrimaryAngle(a5), d0
    andi.l  #0x7e, d0
    move.w  #0xc, d1
    divu.w  d1, d0
    andi.w  #0xe, d0
    move.w  (a1, d0.w), d2
    movea.w  #FormationControllerRecord, a0
    move.w  #BravooMan_RecordLastIndex, d1
BravooMan_Layout_ApplyRotatingTileAttributes_ApplyNextRecord:
    move.w  d2, recTileAttributes(a0)
    btst  #SceneFrame_ParityBit, SceneFrameCounter_LowByte.w
    beq.opt  BravooMan_Layout_ApplyRotatingTileAttributes_CommitLeader
    btst  #BravooMan_FlashBit, BravooMan_AttackFlashLow(a0)
    beq.opt  BravooMan_Layout_ApplyRotatingTileAttributes_CommitLeader
    andi.w  #VDP_TilePaletteClearMask, recTileAttributes(a0)
    ori.w  #BravooMan_FlashPal0, recTileAttributes(a0)
BravooMan_Layout_ApplyRotatingTileAttributes_CommitLeader:
    lea.l  ObjectRecordSize(a0), a0
    dbra  d1, BravooMan_Layout_ApplyRotatingTileAttributes_ApplyNextRecord
    move.w  BravooMan_LeaderAttributeRowOffset(a1, d0.w), d2
    move.w  d2, FormationLeaderTileAttributes.w
    rts

/*
 * Six body WORDs then six leader WORDs, consumed by the angle-derived index.
 * Tiles $72..$CB belong to the 90-tile approach upload at VRAM E40.
 */
BravooMan_Layout_RotatingTileAttributeRows:
BravooMan_Layout_RotatingAttributeTable_Data:
    .2byte  0x2072
    .2byte  0x209F
    .2byte  0x2096
    .2byte  0x208D
    .2byte  0x2084
    .2byte  0x207B
    .2byte  0x60A8
    .2byte  0x68B1
    .2byte  0x68BA
    .2byte  0x60C3
    .2byte  0x60BA
    .2byte  0x60B1
/* No known consumer. Retained verbatim, not part of the live attribute rows.
 * A valid decode of its tail does not establish a code entry. */
BravooMan_UnreferencedAttributeSuffix:
    .incbin "../../../assets/extracted/objects/bravoo_man_unreferenced_suffix.bin"

/*
 * Apply acceleration to each linked record and integrate position backward by
 * its motion vector.
 */
BravooMan_Layout_AdvanceFormationMotion:
    addq.w  #0x4, BravooMan_FormationSecondaryAngle(a5)
    andi.w  #0x1fe, BravooMan_FormationSecondaryAngle(a5)
    movea.w  #FormationControllerRecord, a0
    move.w  #BravooMan_RecordLastIndex, d7
BravooMan_Layout_AdvanceFormationMotion_UpdateNextRecord:
    subi.l  #0x2000, recMotionY(a0)
    move.l  recScreenX(a0), d0
    sub.l  recMotionX(a0), d0
    move.l  d0, recScreenX(a0)
    move.l  recScreenY(a0), d0
    sub.l  recMotionY(a0), d0
    move.l  d0, recScreenY(a0)
    lea.l  ObjectRecordSize(a0), a0
    dbra  d7, BravooMan_Layout_AdvanceFormationMotion_UpdateNextRecord
    rts
/*
 * Restore velocity and position longwords for all seventeen formation records
 * from the fixed 16-byte-per-record motion/position block table.
 */
BravooMan_Layout_LoadFormationSlotMotion:
BravooMan_Layout_LoadSlotMotionAndPositionBlocks:
    movea.w  #FormationControllerRecord, a0
    movea.l  #BravooMan_Layout_SlotMotionAndPositionTable, a1
    move.w  #BravooMan_RecordLastIndex, d7
BravooMan_Layout_LoadSlotMotionAndPositionBlocks_LoadNextRecord:
    move.l  (a1)+, recMotionX(a0)
    move.l  (a1)+, recMotionY(a0)
    move.l  (a1)+, recScreenX(a0)
    move.l  (a1)+, recScreenY(a0)
    lea.l  ObjectRecordSize(a0), a0
    dbra  d7, BravooMan_Layout_LoadSlotMotionAndPositionBlocks_LoadNextRecord
    rts

/*
 * Seventeen 16-byte blocks: $18, $1C, $10 and $14 per slot.
 */
BravooMan_Layout_SlotMotionAndPositionTable:
BravooMan_Layout_SlotMotionAndPositionTable_Data:
    .4byte  0xFFFF8000, 0x000B0000, 0x00E90000, 0x029CC000 /* slot 0: VX,VY,X,Y */
    .4byte  0x00000000, 0x0009A000, 0x011F0000, 0x01D86000 /* slot 1: VX,VY,X,Y */
    .4byte  0xFFFF4000, 0x000A2000, 0x00C1C000, 0x0223E000 /* slot 2: VX,VY,X,Y */
    .4byte  0x0000C000, 0x000AA000, 0x017C4000, 0x025B6000 /* slot 3: VX,VY,X,Y */
    .4byte  0x00008000, 0x000BA000, 0x01578000, 0x02F36000 /* slot 4: VX,VY,X,Y */
    .4byte  0xFFFE8000, 0x00092000, 0x005A8000, 0x01AAE000 /* slot 5: VX,VY,X,Y */
    .4byte  0x00018000, 0x00092000, 0x01E38000, 0x01AAE000 /* slot 6: VX,VY,X,Y */
    .4byte  0xFFFE8000, 0x000B2000, 0x00648000, 0x02C4E000 /* slot 7: VX,VY,X,Y */
    .4byte  0x00018000, 0x000B2000, 0x01DA8000, 0x02C5E000 /* slot 8: VX,VY,X,Y */
    .4byte  0xFFFE4000, 0x0009A000, 0x002AC000, 0x01E26000 /* slot 9: VX,VY,X,Y */
    .4byte  0xFFFB0000, 0x000A2000, 0xFFFD0000, 0x0219E000 /* slot 10: VX,VY,X,Y */
    .4byte  0x0001C000, 0x0009A000, 0x02134000, 0x01E26000 /* slot 11: VX,VY,X,Y */
    .4byte  0x00020000, 0x000A2000, 0x02430000, 0x0219E000 /* slot 12: VX,VY,X,Y */
    .4byte  0xFFFE4000, 0x000BA000, 0x0048C000, 0x03116000 /* slot 13: VX,VY,X,Y */
    .4byte  0xFFFE0000, 0x000C2000, 0x002D0000, 0x035CE000 /* slot 14: VX,VY,X,Y */
    .4byte  0x0001C000, 0x000BA000, 0x01F64000, 0x03116000 /* slot 15: VX,VY,X,Y */
    .4byte  0x00020000, 0x000C2000, 0x02120000, 0x035CE000 /* slot 16: VX,VY,X,Y */

/*
 * Emit up to nine type-$04EC records across X $00A0..$01A0, using the
 * velocity sequence below for their vertical motion.
 */
BravooMan_SpawnDefeatBurstRecords:
BravooMan_SpawnDefeatBurstParticles:
    move.b  #0xca, d0
    jsr  SoundCommandQueue_Enqueue.l
    move.w  #0x10, ScreenShakeXCountdown.w
    move.w  #0x10, ScreenShakeYCountdown.w
    movea.l  #BravooMan_Layout_BurstVerticalVelocities, a1
    move.l  #-0x10000, d5
    move.w  #0xa0, d6
    move.w  #0x8, d7
BravooMan_BurstSpawnLoop:
    jsr  FindFreeRecord_D400.l
    bne.opt  BravooMan_BurstSpawnComplete
    move.w  #ObjectSelector_BravooManDefeatBurstParticle, recType(a0)
    move.w  d6, recScreenX(a0)
    move.w  #0x140, recScreenY(a0)
    move.l  d5, recMotionX(a0)
    move.l  (a1)+, recMotionY(a0)
    addi.l  #0x4000, d5
    addi.w  #0x20, d6
    dbra  d7, BravooMan_BurstSpawnLoop
BravooMan_BurstSpawnComplete:
    rts

/*
 * spawn parameters for the type-$4EC helper.
 */
BravooMan_Layout_BurstVerticalVelocities:
BravooMan_DefeatBurstSpawnParameters_Data:
    /* Nine signed 16.16 VY LONGs, one per attempted D400 birth. */
    .4byte  0xFFFE0000, 0xFFFD8000, 0xFFFF0000
    .4byte  0xFFFD0000, 0xFFFEC000, 0xFFFDC000
    .4byte  0xFFFEE000, 0xFFFE4000, 0xFFFE8000

/*
 * @input A5.l D400 particle; zero phase initializes, any nonzero phase accelerates
 * @preserve A0 A1 A2 A3 A4 A5 A6 D0 D1 D2 D3 D4 D5 D6 D7
 * @effect partial single-sprite setup or adds $1800 to VY; scheduler moves/culls
 * Retains spawn motion, fractions and unused fields. Tile $1AB uses resident
 * stage artwork; render $8E00 supplies extended-bounds culling, not a timer.
 * No sound/queue/VDP writes. SP balanced; CCR path-dependent (including X).
 */
BravooMan_DefeatBurstParticle_InitializeAndRise:
BravooMan_DefeatBurstParticle_Update:
    tst.w  BravooBurst_Phase(a5)
    bne.opt  BravooMan_DefeatBurstParticle_ApplyRiseVelocity
    addq.w  #0x4, BravooBurst_Phase(a5)
    move.w  #RecControl_RenderMovingCulled, recRenderState(a5)
    move.w  #0x1AB|VDP_TilePalette1, recTileAttributes(a5)
    move.w  #0xf00, recMappingFrame(a5)
    move.w  #SingleSprite_Center32x32, recSingleSpriteXOffset(a5)
    clr.b  recRenderPriorityBucket(a5)
    rts
BravooMan_DefeatBurstParticle_ApplyRiseVelocity:
    addi.l  #0x1800, recMotionY(a5)
    rts
/*
 * @input A5.l fixed C980 root; phase $00/$04/$08/$0C/$10/$14
 * @trash A0 A1 D0 D1 D2 D7
 * @preserve A2 A3 A4 A5 A6 D3 D4 D5 D6
 * @effect runs arena deformation, hazards, restoration and terminal presentation
 * Init clears +$48 LONG (timer and amplitude), NOT direction/target +$4C/+4E.
 * Position fractions, motion and collision policy survive. Phase $04 waits on
 * both banner and event bit7, then installs vitality $4D1. Negative vitality is
 * tested only in phase $08; cleanup preserves C980 but retires other live slots.
 * That call still attempts the normal hazard spawns, including CE00 reuse.
 * Phase $0C waits for deformation target AND amplitude zero, scores BCD 29400,
 * clears external Plane-A scroll control and queues nine 4x4 restoration blocks
 * (36 reverse-filled DMA row records, no capacity guard), updating map shadow.
 * Later countdowns progress regardless of D400 allocation success; terminal
 * clears event bit7, sets banner mode $58 and requests scheduler retirement.
 * Writes scroll buffer, record pools, banner/shake/scene state, score/HUD scratch,
 * sound and DMA queues. No direct VDP access. Valid rank/difficulty/phase, queue
 * capacity and retained-slot state are input constraints. SP balanced;
 * CCR path-dependent, X/N/Z/V/C may change.
 */
PapayaDance_UpdateArena:
PapayaDance_Update:
    move.w  #0x3, ScreenShakeXCountdown.w
    movea.w  PapayaDance_LifecyclePhase(a5), a0
    movea.l  PapayaDance_LifecycleDispatchTable(pc, a0.w), a0
    jmp  (a0)

PapayaDance_LifecycleDispatchTable:
    .4byte  PapayaDance_InitializeArenaSequence /* phase $00 */
    .4byte  PapayaDance_WaitForSceneCue /* phase $04 */
    .4byte  PapayaDance_SpawnArenaHazards /* phase $08 */
    .4byte  PapayaDance_WaitForHazardsToClear /* phase $0C */
    .4byte  PapayaDance_SpawnFallingEnemies /* phase $10 */
    .4byte  PapayaDance_SpawnFinalProjectiles /* phase $14 */

PapayaDance_InitializeArenaSequence:
    addq.w  #0x4, PapayaDance_LifecyclePhase(a5)
    move.w  #BannerMode_BeginMessage, BannerMode.w
    move.l  #BannerMessageList_PapayaDance, BannerMessageListCursor.w
    bset  #SceneEvent_FixedCameraBit, SceneEventFlags.w
    move.w  #0x7fff, recVitality(a5)
    clr.l  PapayaDance_EnemySpawnTimer(a5)
    move.w  #0x40, PapayaDance_SpawnTimer(a5)
    move.w  #RecControl_CameraLinked, recRenderState(a5)
    move.w  #0xb8, recScreenY(a5)
    move.l  #RecBounds(-16, 28, -32, 32), recPrimaryBoundsLocalTop(a5)
    move.b  #(1<<CollisionList2Bit), recCollisionMembership(a5)
    bra.opt  PapayaDance_UpdateArenaScrollAndDeformation
PapayaDance_WaitForSceneCue:
    move.w  #0x7fff, recVitality(a5)
    bset  #PlaneScroll_ManualHorizontalBit, PlaneA_ScrollControlFlags.w
    tst.w  BannerMode.w
    bne.opt  PapayaDance_SetArenaShakeForFrame
    btst  #SceneEvent_RequestBit, SceneEventFlags.w
    beq.opt  PapayaDance_SetArenaShakeForFrame
    move.w  #BannerMode_BossBarBegin, BannerMode.w
    move.w  a5, BannerBossRecord.w
    addq.w  #0x4, PapayaDance_LifecyclePhase(a5)
    move.w  #0x4d1, recVitality(a5)
PapayaDance_SetArenaShakeForFrame:
    move.w  #0x3, ScreenShakeXCountdown.w
PapayaDance_UpdateArenaScrollAndDeformation:
    bsr.w  PapayaDance_FillPlaneALineScrollBase
    bra.opt  PapayaDance_UpdateArenaVisualEffects
PapayaDance_SpawnArenaHazards:
    move.w  recVitality(a5), d0
    bpl.opt  PapayaDance_SpawnDifficultyRecordsAndContinue
    clr.b  recCollisionMembership(a5)
    clr.w  recVitality(a5)
    addq.w  #0x4, PapayaDance_LifecyclePhase(a5)
    movea.w  #FormationLeaderRecord, a0
    moveq  #ObjectSelector_EmptyRecord, d0
    move.w  d0, d1
    jsr  RetireNonmatchingRecordsInAllPools.l
PapayaDance_SpawnDifficultyRecordsAndContinue:
    bsr.w  PapayaDance_SpawnDifficultyGatedRecords
PapayaDance_UpdateArenaVisualEffects:
    bsr.w  PapayaDance_UpdateDeformationAmplitude
    bsr.w  PapayaDance_BuildPlaneALineScrollGradient
    bsr.w  PapayaDance_UpdateXFromScrollBuffer
    rts
PapayaDance_WaitForHazardsToClear:
    bsr.w  PapayaDance_UpdateDeformationAmplitude
    bsr.w  PapayaDance_BuildPlaneALineScrollGradient
    move.w  PapayaDance_DeformationTarget(a5), d0
    bne.opt  PapayaDance_DeformationStillActive
    move.w  PapayaDance_DeformationAmplitude(a5), d0
    bne.opt  PapayaDance_DeformationStillActive
    move.l  #0x29400, d0 /* 29,400 pts (BCD) */
    jsr  AwardScore.l
    bclr  #PlaneScroll_ManualHorizontalBit, PlaneA_ScrollControlFlags.w
    clr.b  VdpRegisterCache_ScrollModeValue.w
    addq.w  #0x4, PapayaDance_LifecyclePhase(a5)
    move.w  #0x80, PapayaDance_EnemySpawnTimer(a5)
    bra.w  PapayaDance_QueueArenaTileTransfers
PapayaDance_DeformationStillActive:
    rts
PapayaDance_SpawnFallingEnemies:
    move.w  SceneFrameCounter.w, d0
    andi.w  #0x7, d0
    bne.opt  PapayaDance_UpdateFallingEnemyTimer
    move.b  #0xc8, d0
    jsr  SoundCommandQueue_Enqueue.l
PapayaDance_UpdateFallingEnemyTimer:
    move.w  #0xa, ScreenShakeXCountdown.w
    subq.w  #0x1, PapayaDance_EnemySpawnTimer(a5)
    bpl.opt  PapayaDance_InitializeFallingEnemyRecord
    addq.w  #0x4, PapayaDance_LifecyclePhase(a5)
    move.w  #0x40, PapayaDance_EnemySpawnTimer(a5)
PapayaDance_InitializeFallingEnemyRecord:
    jsr  FindFreeRecord_D400.l
    bne.opt  PapayaDance_FallingEnemySpawnComplete
    move.w  #ObjectSelector_GravityScriptAppearance, recType(a0)
    move.l  #AppearanceScript_BurstPal0, PapayaHazardApp_Script(a0)
    move.w  #0x120, recScreenX(a0)
    move.w  #0x128, recScreenY(a0)
    move.w  RandomState.w, d0
    andi.w  #0xe, d0
    move.b  RandomState.w, d1
    andi.w  #0xe, d1
    movea.l  #PapayaDance_HazardVelocityScaleX, a1
    move.w  (a1, d0.w), d2
    ext.l  d2
    asl.l  #0x4, d2
    btst  #SceneFrame_ParityBit, SceneFrameCounter_LowByte.w
    bne.opt  PapayaDance_SetFallingEnemyHorizontalVelocity
    eori.l  #0xffffffff, d2
PapayaDance_SetFallingEnemyHorizontalVelocity:
    move.l  d2, recMotionX(a0)
    movea.l  #PapayaDance_HazardVelocityScaleY, a1
    move.w  (a1, d1.w), d2
    ext.l  d2
    asl.l  #0x4, d2
    move.l  d2, recMotionY(a0)
PapayaDance_FallingEnemySpawnComplete:
    rts

/*
 * X velocity scale (<<4); the Y scale table is at $03704E.
 */
PapayaDance_HazardVelocityScaleX:
    .2byte  0x0000
    .2byte  0x1100
    .2byte  0x2200
    .2byte  0x3300
    .2byte  0x4400
    .2byte  0x5500
    .2byte  0x6600
    .2byte  0x7700
PapayaDance_HazardVelocityScaleY:
    .2byte  0x0000
    .2byte  0xE000
    .2byte  0xD000
    .2byte  0xC000
    .2byte  0xB000
    .2byte  0xA000
    .2byte  0x9000
    .2byte  0x8000

PapayaDance_SpawnFinalProjectiles:
    subq.w  #0x1, PapayaDance_EnemySpawnTimer(a5)
    bpl.opt  PapayaDance_SpawnProjectileOnCadence
    bclr  #SceneEvent_RequestBit, SceneEventFlags.w
    move.w  #RecControl_Retire, recRenderState(a5)
    move.w  #BannerMode_LabelAt188E8Begin, BannerMode.w
    rts
PapayaDance_SpawnProjectileOnCadence:
    move.w  SceneFrameCounter.w, d0
    andi.w  #0x3, d0
    bne.opt  PapayaDance_ProjectilesNotDue
    jsr  FindFreeRecord_D400.l
    bne.opt  PapayaDance_ProjectilesNotDue
    move.w  #ObjectSelector_AirborneSmokeEmitter, recType(a0)
    move.w  #0x118, recScreenX(a0)
    move.w  #0x118, recScreenY(a0)
    move.w  #0xfffd, recMotionY(a0)
    moveq  #0, d0
    move.w  RandomState.w, d0
    btst  #0x0, RandomState.w
    bne.opt  PapayaDance_CommitProjectileHorizontalVelocity
    eori.l  #0xffffffff, d0
PapayaDance_CommitProjectileHorizontalVelocity:
    move.l  d0, recMotionX(a0)
    subi.l  #0x10000, recMotionX(a0)
PapayaDance_ProjectilesNotDue:
    rts
/*
 * Collision bit5 with a nonzero linked record charges target by $600 while
 * target<$C00 (precheck, not clamp). Linked INTEGER VX selects direction;
 * zero VX uses arena X relative to $120. Amplitude moves in $200 steps between
 * signed target and its negation, masking to $FE00, and drains target by $200
 * on each crossing. All signed-looking comparisons use native N only.
 */
PapayaDance_UpdateDeformationAmplitude:
    btst  #CollisionStatus_Damage2SubjectBit, recCollisionStatus(a5)
    beq.opt  PapayaDance_ApplyDeformationTarget
    move.w  recCollisionLink42(a5), d0
    beq.opt  PapayaDance_ApplyDeformationTarget
    movea.w  d0, a0
    move.w  recMotionX(a0), d0
    bpl.opt  PapayaDance_DeformationMotionAtOrRight
PapayaDance_SetDeformationDirectionNegative:
    move.w  #0xffff, PapayaDance_DeformationDirection(a5)
    bra.opt  PapayaDance_AccumulateDeformationTarget
PapayaDance_DeformationMotionAtOrRight:
    bne.opt  PapayaDance_ResetDeformationDirection
    cmpi.w  #0x120, recScreenX(a5)
    bpl.opt  PapayaDance_SetDeformationDirectionNegative
PapayaDance_ResetDeformationDirection:
    move.w  #0x0, PapayaDance_DeformationDirection(a5)
PapayaDance_AccumulateDeformationTarget:
    cmpi.w  #0xc00, PapayaDance_DeformationTarget(a5)
    bpl.opt  PapayaDance_ApplyDeformationTarget
    addi.w  #0x600, PapayaDance_DeformationTarget(a5)
PapayaDance_ApplyDeformationTarget:
    move.w  PapayaDance_DeformationTarget(a5), d0
    bne.opt  PapayaDance_AdvanceDeformationAmplitude
    move.w  PapayaDance_DeformationAmplitude(a5), d0
    beq.opt  PapayaDance_DeformationUpdateComplete
PapayaDance_AdvanceDeformationAmplitude:
    move.w  PapayaDance_DeformationAmplitude(a5), d0
    move.w  PapayaDance_DeformationDirection(a5), d1
    bmi.opt  PapayaDance_DeformationDecreaseAmplitude
    cmpi.w  #0x1200, d0
    bpl.opt  PapayaDance_DeformationApplyDownwardStep
PapayaDance_DeformationApplyUpwardStep:
    addi.w  #0x200, d0
    andi.w  #0xfe00, d0
    move.w  d0, PapayaDance_DeformationAmplitude(a5)
    cmp.w  PapayaDance_DeformationTarget(a5), d0
    beq.opt  PapayaDance_DeformationReachedAscendingTarget
    bmi.opt  PapayaDance_DeformationUpdateComplete
PapayaDance_DeformationReachedAscendingTarget:
    move.w  PapayaDance_DeformationTarget(a5), d0
    beq.opt  PapayaDance_ResetDeformationAfterTargetReached
    subi.w  #0x200, PapayaDance_DeformationTarget(a5)
PapayaDance_ResetDeformationAfterTargetReached:
    move.w  #0xffff, PapayaDance_DeformationDirection(a5)
PapayaDance_DeformationStepComplete:
    rts
PapayaDance_DeformationDecreaseAmplitude:
    cmpi.w  #0xee00, d0
    bmi.opt  PapayaDance_DeformationApplyUpwardStep
PapayaDance_DeformationApplyDownwardStep:
    move.w  PapayaDance_DeformationTarget(a5), d1
    eori.w  #0xffff, d1
    addq.w  #0x1, d1
    subi.w  #0x200, d0
    andi.w  #0xfe00, d0
    move.w  d0, PapayaDance_DeformationAmplitude(a5)
    cmp.w  d1, d0
    beq.opt  PapayaDance_DeformationReachedDescendingTarget
    bpl.opt  PapayaDance_DeformationUpdateComplete
PapayaDance_DeformationReachedDescendingTarget:
    move.w  PapayaDance_DeformationTarget(a5), d0
    beq.opt  PapayaDance_ResetDeformationAfterTargetReached
    subi.w  #0x200, PapayaDance_DeformationTarget(a5)
    clr.w  PapayaDance_DeformationDirection(a5)
    bra.opt  PapayaDance_DeformationStepComplete
PapayaDance_DeformationUpdateComplete:
    rts
/*
 * Fill 48 Plane A line-scroll entries with the negated camera X position.
 */
PapayaDance_FillPlaneALineScrollBase:
    movea.l  #HScrollDefaultBuffer+0x2A0, a0
    move.w  #0x2f, d7
    move.w  SceneCamera_PlaneA_X.w, d0
    neg.w  d0
PapayaDance_FillPlaneALineScrollLoop:
    move.w  d0, (a0)
    adda.w  #0x4, a0
    dbra  d7, PapayaDance_FillPlaneALineScrollLoop
    rts
/*
 * Build 72 interleaved Plane A line-scroll entries from the current deformation
 * amplitude, alternating the starting lane each frame.
 */
PapayaDance_BuildPlaneALineScrollGradient:
    lea.l  (HScrollDefaultBuffer+0x2A0).w, a0
    move.w  SceneFrameCounter.w, d0
    btst  #0x0, d0
    beq.opt  PapayaDance_BuildGradientSelectStartLane
    suba.w  #0x4, a0
PapayaDance_BuildGradientSelectStartLane:
    move.w  #0x47, d7
    move.l  SceneCamera_PlaneA_X.w, d0
    neg.l  d0
    move.w  PapayaDance_DeformationAmplitude(a5), d1
    ext.l  d1
    moveq  #0, d2
PapayaDance_BuildGradientLoop:
    add.l  d2, d0
    add.l  d1, d2
    swap  d0
    move.w  d0, (a0)
    swap  d0
    suba.w  #0x8, a0
    dbra  d7, PapayaDance_BuildGradientLoop
    rts
/*
 * Derive object X from the first word of the alternate scroll buffer.
 */
PapayaDance_UpdateXFromScrollBuffer:
    move.w  (HScrollDefaultBuffer+0xC0).w, d0
    subi.w  #0xf7f0, d0
    move.w  d0, recScreenX(a5)
    rts
/*
 * Queue nine 4x4 block copies that restore the arena tiles and their shadow
 * data after this object's sequence completes.
 */
PapayaDance_QueueArenaTileTransfers:
    move.w  #GameVram_NameTableRowBytes*4+0x60, d1
    move.l  #SceneMap_ForegroundMetatileDefinitions, d0
    jsr  VdpDmaQueue_Append4x4BlockWithShadow.l
    move.w  #GameVram_NameTableRowBytes*8+0x60, d1
    move.l  #SceneMap_ForegroundMetatileDefinitions, d0
    jsr  VdpDmaQueue_Append4x4BlockWithShadow.l
    move.w  #GameVram_NameTableRowBytes*12+0x60, d1
    move.l  #SceneMap_ForegroundMetatileDefinitions, d0
    jsr  VdpDmaQueue_Append4x4BlockWithShadow.l
    move.w  #GameVram_NameTableRowBytes*8+0x58, d1
    move.l  #SceneMap_ForegroundMetatileDefinitions, d0
    jsr  VdpDmaQueue_Append4x4BlockWithShadow.l
    move.w  #GameVram_NameTableRowBytes*8+0x68, d1
    move.l  #SceneMap_ForegroundMetatileDefinitions, d0
    jsr  VdpDmaQueue_Append4x4BlockWithShadow.l
    move.w  #GameVram_NameTableRowBytes*4+0x58, d1
    move.l  #SceneMap_ForegroundMetatileDefinitions, d0
    jsr  VdpDmaQueue_Append4x4BlockWithShadow.l
    move.w  #GameVram_NameTableRowBytes*4+0x68, d1
    move.l  #SceneMap_ForegroundMetatileDefinitions, d0
    jsr  VdpDmaQueue_Append4x4BlockWithShadow.l
    move.w  #GameVram_PlaneA+0xA60, d1
    move.l  #SceneMap_ForegroundMetatileDefinitions+0x7C0, d0
    jsr  VdpDmaQueue_Append4x4BlockWithShadow.l
    move.w  #GameVram_PlaneA+0x860, d1
    move.l  #SceneMap_ForegroundMetatileDefinitions+0x780, d0
    jmp  VdpDmaQueue_Append4x4BlockWithShadow.l
/*
 * Non-easy: predecrement timer; after expiry try fixed CE00 whenever empty.
 * No reload here: failed or successful attempts keep the negative timer.
 * Independently attempt a D400 hazard on the rank-selected frame cadence.
 */
PapayaDance_SpawnDifficultyGatedRecords:
    cmpi.w  #Difficulty_Easy, DifficultySetting.w
    beq.opt  PapayaDance_SpawnDifficultyGatedRecords_CheckCadence
    subq.w  #0x1, PapayaDance_SpawnTimer(a5)
    bpl.opt  PapayaDance_SpawnDifficultyGatedRecords_CheckCadence
    movea.l  #PapayaDance_MeterRecord, a0
    move.w  recType(a0), d0
    bne.opt  PapayaDance_SpawnDifficultyGatedRecords_CheckCadence
    move.w  #ObjectSelector_PapayaDanceArcMeter, recType(a0)
    move.w  #0x100, recScreenX(a0)
    move.w  #0x100, recScreenY(a0)
    move.w  #PapayaMeter_PhaseInit, PapayaDance_ArcMeter_LifecyclePhase(a0)
PapayaDance_SpawnDifficultyGatedRecords_CheckCadence:
    move.w  RunningRank.w, d1
    movea.l  #PapayaDance_SpawnIntervalMasksByRank, a0
    move.w  (a0, d1.w), d1
    move.w  SceneFrameCounter.w, d0
    and.w  d1, d0
    bne.opt  PapayaDance_SpawnDifficultyGatedRecords_Return
    jsr  FindFreeRecord_D400.l
    bne.opt  PapayaDance_SpawnDifficultyGatedRecords_Return
    move.w  #ObjectSelector_PapayaDanceFallingHazard, recType(a0)
    move.w  recScreenX(a5), recScreenX(a0)
    move.w  recScreenY(a5), recScreenY(a0)
    move.w  #PapayaHazard_Init, PapayaHazard_Phase(a0)
PapayaDance_SpawnDifficultyGatedRecords_Return:
    rts

/*
 * Eight WORD masks indexed by even RunningRank $00..$0E; frame & mask == 0
 * permits one falling hazard. RNG is sampled, never advanced by this owner.
 */
PapayaDance_SpawnIntervalMasksByRank:
    .2byte  0x001F
    .2byte  0x001F
    .2byte  0x001F
    .2byte  0x000F
    .2byte  0x000F
    .2byte  0x0007
    .2byte  0x0003
    .2byte  0x0003

/*
 * @input A5.l D400 hazard; phase $00/$04/$08/$0C; retained motion fractions/vitality
 * @trash A0 A1 D0 D1
 * @preserve A2 A3 A4 A5 A6 D2 D3 D4 D5 D6 D7
 * @effect launches up, waits at Y<$88, repositions and falls with contact damage
 * Init writes INTEGER VX=7-(RNG&15), VY=-1-(frame&7); fractions survive.
 * Drift expiry relocates X using a rank-independent four-row cadence, installs
 * VY=2+(RNG/65536), VX integer zero (fraction survives), membership $10/damage2.
 * Negative vitality, Y>=$148 or contact bit4 scores BCD one, clears membership,
 * resets phase and converts in place to ScriptedAppearance (no gravity helper).
 * It retains fractional VY and uses resident 9000 appearance frames afterward.
 * Scheduler integrates/culls; no queue/VDP writes. SP balanced; CCR variable.
 */
PapayaDance_FallingHazard_Update:
PapayaDance_FallingHazard_Dispatch:
    movea.w  PapayaHazard_Phase(a5), a0
    movea.l  PapayaDance_FallingHazard_LifecycleDispatchTable(pc, a0.w), a0
    jmp  (a0)

PapayaDance_FallingHazard_LifecycleDispatchTable:
    .4byte  PapayaDance_FallingHazard_InitializeSpawn /* phase $00 */
    .4byte  PapayaDance_FallingHazard_FallIntoArena /* phase $04 */
    .4byte  PapayaDance_FallingHazard_DriftBeforeExit /* phase $08 */
    .4byte  PapayaDance_FallingHazard_HandleDefeatOrRetire /* phase $0C */

PapayaDance_FallingHazard_InitializeSpawn:
    addq.w  #0x4, PapayaHazard_Phase(a5)
    move.w  #RecControl_RenderMoving, recRenderState(a5)
    move.b  #0xb0, recRenderPriorityBucket(a5)
    move.w  #0x16D|VDP_TilePalette3, recTileAttributes(a5)
    move.w  #0x500, recMappingFrame(a5)
    move.w  #SingleSprite_Center16x16, recSingleSpriteXOffset(a5)
    move.w  RandomState.w, d0
    andi.w  #0xf, d0
    move.w  #0x7, d1
    sub.w  d0, d1
    move.w  d1, recMotionX(a5)
    move.w  SceneFrameCounter.w, d0
    andi.w  #0x7, d0
    move.w  #0xffff, d1
    sub.w  d0, d1
    move.w  d1, recMotionY(a5)
PapayaDance_FallingHazard_LifecycleReturn:
    rts
PapayaDance_FallingHazard_FallIntoArena:
    cmpi.w  #0x88, recScreenY(a5)
    bpl.opt  PapayaDance_FallingHazard_LifecycleReturn
    addq.w  #0x4, PapayaHazard_Phase(a5)
    move.b  RandomState.w, d0
    andi.w  #0x1f, d0
    addq.w  #0x8, d0
    move.w  d0, PapayaHazard_TimerOrScript(a5)
    rts
PapayaDance_FallingHazard_DriftBeforeExit:
    subq.w  #0x1, PapayaHazard_TimerOrScript(a5)
    bpl.opt  PapayaDance_FallingHazard_LifecycleReturn
    addq.w  #0x4, PapayaHazard_Phase(a5)
    move.w  RandomState.w, d0
    andi.w  #0x7f, d0
    move.w  SceneFrameCounter.w, d1
    asr.w  #0x6, d1
    andi.w  #0x6, d1
    movea.l  #PapayaDance_FallingHazard_XSpawnOffsets, a0
    move.w  (a0, d1.w), d1
    add.w  d1, d0
    move.w  d0, recScreenX(a5)
    move.w  #0x2, recMotionY(a5)
    move.w  RandomState.w, recMotionYFraction(a5)
    move.w  #0x0, recMotionX(a5)
    move.l  #RecBounds(-2, 1, -2, 2), recSecondaryBoundsLocalTop(a5)
    move.b  #(1<<CollisionList3Bit), recCollisionMembership(a5)
    move.w  #0x2, recDamage(a5)
    rts

/*
 * Frame-selected X base added to RandomState & $7F, then stored to recScreenX.
 */
PapayaDance_FallingHazard_XSpawnOffsets:
    .2byte  0x0080
    .2byte  0x00E0
    .2byte  0x0140
    .2byte  0x00E0

PapayaDance_FallingHazard_HandleDefeatOrRetire:
    move.w  recVitality(a5), d0
    bmi.opt  PapayaDance_FallingHazard_RetireAfterHitOrBoundary
    cmpi.w  #0x148, recScreenY(a5)
    bpl.opt  PapayaDance_FallingHazard_RetireAfterHitOrBoundary
    btst  #CollisionStatus_Damage3TargetBit, recCollisionStatus(a5)
    beq.w  PapayaDance_FallingHazard_LifecycleReturn
PapayaDance_FallingHazard_RetireAfterHitOrBoundary:
    moveq  #1, d0 /* 1 pt (BCD) */
    jsr  AwardScore.l
    move.w  #PapayaHazard_Init, PapayaHazard_Phase(a5)
    move.w  #ObjectSelector_ScriptedAppearance, recType(a5)
    move.l  #AppearanceScript_SmokePuffPal3Large, PapayaHazard_TimerOrScript(a5)
    move.b  #CollisionMembership_None, recCollisionMembership(a5)
    move.w  #0xffff, recMotionY(a5)
    rts
/*
 * @input A5.l fixed CE00 meter; six phases $00..$14; reserved CE60..D0A0 segments
 * @trash A0 A1 A2 A3 D0 D1 D2 D3 D4 D5 D6 D7
 * @preserve A4 A5 A6
 * @effect drops/holds a single sprite, builds seven segments, opens/sweeps arc
 * Fixed-slot partial writes preserve phases/motion/fractions and unused fields;
 * segment service ignores phase, links vitality to CE00, and resets it to $4000.
 * Opening/sweep stop when C980 phase >=$10 (native N-only), or meter vitality
 * becomes negative. Defeat retires CE00 and converts seven segments to scripted
 * appearances with LONG sine/cosine motion, scores BCD $64 and queues sound.
 * Screen-X outside [$40,$200) retires all eight instead and resets root spawn
 * timer to (RNG&127)+64; hit defeat also resets that timer, phase stop does not.
 * Arc amplitude/direction +$4A/+4C and velocity fractions are retained inputs.
 * Writes fixed records, root timer, score/HUD scratch and sound queue; no VDP.
 * SP balanced; CCR path-dependent, X/N/Z/V/C may change.
 */
PapayaDance_ArcMeter_Update:
PapayaDance_ArcMeter_Dispatch:
    movea.w  PapayaDance_ArcMeter_LifecyclePhase(a5), a0
    movea.l  PapayaDance_ArcMeter_LifecycleDispatchTable(pc, a0.w), a0
    jmp  (a0)

PapayaDance_ArcMeter_LifecycleDispatchTable:
    .4byte  PapayaDance_ArcMeter_InitializeMeter /* phase $00 */
    .4byte  PapayaDance_ArcMeter_DropMeter /* phase $04 */
    .4byte  PapayaDance_ArcMeter_HoldMeter /* phase $08 */
    .4byte  PapayaDance_ArcMeter_SpawnMeterSegments /* phase $0C */
    .4byte  PapayaDance_ArcMeter_UpdateMeterArc /* phase $10 */
    .4byte  PapayaDance_ArcMeter_SweepMeterArc /* phase $14 */

PapayaDance_ArcMeter_InitializeMeter:
    addq.w  #0x4, PapayaDance_ArcMeter_LifecyclePhase(a5)
    move.w  #RecControl_RenderEnabled|RecControl_ApplyMotionY, recRenderState(a5)
    move.b  #0x70, recRenderPriorityBucket(a5)
    move.w  #PapayaMeter_TileBase, recTileAttributes(a5)
    move.w  #0xf00, recMappingFrame(a5)
    move.w  #SingleSprite_Center32x32, recSingleSpriteXOffset(a5)
    move.w  RandomState.w, d0
    move.w  #0x2, recMotionY(a5)
    move.w  #0x88, recScreenY(a5)
    andi.w  #0x2, d0
    beq.opt  PapayaDance_ArcMeter_InitializeMeter_SelectRightSide
    move.w  #0xb0, recScreenX(a5)
    move.w  #0x0, PapayaDance_ArcMeter_ArcSide(a5)
    rts
PapayaDance_ArcMeter_InitializeMeter_SelectRightSide:
    move.w  #0x190, recScreenX(a5)
    move.w  #0x1, PapayaDance_ArcMeter_ArcSide(a5)
    rts
PapayaDance_ArcMeter_DropMeter:
    cmpi.w  #0x142, recScreenY(a5)
    bmi.w  PapayaDance_ArcMeter_LifecycleFrameDone
    move.w  #0x40, PapayaDance_ArcMeter_ArcTimer(a5)
    move.w  #0x0, recMotionY(a5)
    addq.w  #0x4, PapayaDance_ArcMeter_LifecyclePhase(a5)
    rts
PapayaDance_ArcMeter_HoldMeter:
    subq.w  #0x1, PapayaDance_ArcMeter_ArcTimer(a5)
    bpl.w  PapayaDance_ArcMeter_LifecycleFrameDone
    addq.w  #0x4, PapayaDance_ArcMeter_LifecyclePhase(a5)
    rts
PapayaDance_ArcMeter_SpawnMeterSegments:
    addq.w  #0x4, PapayaDance_ArcMeter_LifecyclePhase(a5)
    move.w  #RecControl_Hidden, recRenderState(a5)
    move.w  #0x50, recVitality(a5)
    move.w  #0x0, PapayaDance_ArcMeter_ArcTimer(a5)
    movea.l  #PapayaDance_FirstSegmentRecord, a0
    move.w  #0xce00, d0
    move.w  #PapayaDance_SegmentLastIndex, d7
    move.w  PapayaDance_ArcMeter_ArcSide(a5), d3
    beq.opt  PapayaDance_ArcMeter_SpawnMeterSegments_SelectLeftTileAttributes
    move.w  #0x4181, d3
    bra.opt  PapayaDance_ArcMeter_SpawnMeterSegments_InitializeNextSegment
PapayaDance_ArcMeter_SpawnMeterSegments_SelectLeftTileAttributes:
    move.w  #0x4981, d3
PapayaDance_ArcMeter_SpawnMeterSegments_InitializeNextSegment:
    move.w  #ObjectSelector_PapayaDanceArcMeterSegment, recType(a0)
    move.w  #RecControl_RenderEnabled, recRenderState(a0)
    move.b  #0x70, recRenderPriorityBucket(a0)
    move.w  d3, recTileAttributes(a0)
    move.w  #0xf00, recMappingFrame(a0)
    move.w  #SingleSprite_Center32x32, recSingleSpriteXOffset(a0)
    move.w  recScreenX(a5), recScreenX(a0)
    move.w  recScreenY(a5), recScreenY(a0)
    move.w  d0, PapayaMeter_SegLink(a0)
    move.w  #0x4000, recVitality(a0)
    move.w  #0x8, recDamage(a0)
    move.l  #RecBounds(-8, 7, -8, 8), recSecondaryBoundsLocalTop(a0)
    move.l  #RecBounds(-8, 7, -8, 8), recPrimaryBoundsLocalTop(a0)
    move.b  #(1<<CollisionList2Bit|1<<CollisionList3Bit), recCollisionMembership(a0)
    move.b  #CollisionPolicy_AttackTagMask, recCollisionPolicy(a0)
    lea.l  ObjectRecordSize(a0), a0
    dbra  d7, PapayaDance_ArcMeter_SpawnMeterSegments_InitializeNextSegment
    subi.w  #0x10, PapayaDance_FirstSegmentRecord+recTileAttributes.w
    addi.w  #0x10, PapayaDance_LastSegmentRecord+recTileAttributes.w
    move.w  #0xb00, PapayaDance_LastSegmentRecord+recSingleSpriteSizeAndLink.w
    move.w  PapayaDance_ArcMeter_ArcSide(a5), d3
    beq.opt  PapayaDance_ArcMeter_SpawnMeterSegments_ConfigureLeftEndpointOffsets
    move.w  #0xe0f0, PapayaDance_FirstSegmentRecord+recSingleSpriteOffsets.w
    move.w  #0x1f0, PapayaDance_LastSegmentRecord+recSingleSpriteOffsets.w
    rts
PapayaDance_ArcMeter_SpawnMeterSegments_ConfigureLeftEndpointOffsets:
    move.w  #0xf0, PapayaDance_FirstSegmentRecord+recSingleSpriteOffsets.w
    move.w  #0xe6f0, PapayaDance_LastSegmentRecord+recSingleSpriteOffsets.w
PapayaDance_ArcMeter_LifecycleFrameDone:
    rts
PapayaDance_ArcMeter_UpdateMeterArc:
    cmpi.w  #0x10, PapayaDance_ControllerRecord+PapayaDance_LifecyclePhase.w
    bpl.w  PapayaDance_ArcMeter_HandleDefeat
    move.w  recVitality(a5), d0
    bmi.w  PapayaDance_ArcMeter_HandleDefeatWithRandomDelay
    movea.l  #SineTable, a0
    movea.l  #CosineTable, a1
    movea.l  #PapayaDance_ArcMeter_MeterArcAngleIndices, a2
    movea.l  #PapayaDance_FirstSegmentRecord, a3
    move.w  PapayaDance_ArcMeter_ArcTimer(a5), d5
    move.w  #0x0, d6
    move.w  #0x6, d7
PapayaDance_ArcMeter_UpdateMeterArc_UpdateNextSegment:
    move.w  (a2, d6.w), d0
    move.w  (a0, d0.w), d2
    move.w  (a1, d0.w), d3
    muls.w  d5, d3
    asl.l  #0x2, d3
    swap  d3
    add.w  recScreenX(a5), d3
    move.w  d3, recScreenX(a3)
    addq.w  #0x2, d6
    lea.l  ObjectRecordSize(a3), a3
    dbra  d7, PapayaDance_ArcMeter_UpdateMeterArc_UpdateNextSegment
    move.w  PapayaDance_ArcMeter_ArcSide(a5), d0
    bne.opt  PapayaDance_ArcMeter_UpdateMeterArc_AdvanceRightSideTimer
    addq.w  #0x2, PapayaDance_ArcMeter_ArcTimer(a5)
    cmpi.w  #0x20, PapayaDance_ArcMeter_ArcTimer(a5)
    bmi.opt  PapayaDance_ArcMeter_LifecycleFrameDone
PapayaDance_ArcMeter_UpdateMeterArc_EnterSweepPhase:
    addq.w  #0x4, PapayaDance_ArcMeter_LifecyclePhase(a5)
    rts
PapayaDance_ArcMeter_UpdateMeterArc_AdvanceRightSideTimer:
    subq.w  #0x2, PapayaDance_ArcMeter_ArcTimer(a5)
    cmpi.w  #0xffe0, PapayaDance_ArcMeter_ArcTimer(a5)
    bmi.opt  PapayaDance_ArcMeter_UpdateMeterArc_EnterSweepPhase
    rts
PapayaDance_ArcMeter_SweepMeterArc:
    cmpi.w  #0x10, PapayaDance_ControllerRecord+PapayaDance_LifecyclePhase.w
    bpl.w  PapayaDance_ArcMeter_HandleDefeat
    move.w  recVitality(a5), d0
    bmi.w  PapayaDance_ArcMeter_HandleDefeatWithRandomDelay
    cmpi.w  #0x200, recScreenX(a5)
    bpl.w  PapayaDance_ArcMeter_RetireMeterRecords
    cmpi.w  #0x40, recScreenX(a5)
    bmi.w  PapayaDance_ArcMeter_RetireMeterRecords
    bsr.opt  PapayaDance_ArcMeter_UpdateSevenRecordArc
    move.w  PapayaDance_ArcMeter_ArcDirection(a5), d0
    bne.opt  PapayaDance_ArcMeter_SweepMeterArc_ExpandAmplitude
    subq.w  #0x1, PapayaDance_ArcMeter_ArcAmplitude(a5)
    bmi.opt  PapayaDance_ArcMeter_SweepMeterArc_ReverseAtMinimum
    bne.w  PapayaDance_ArcMeter_LifecycleFrameDone
PapayaDance_ArcMeter_SweepMeterArc_ReverseAtMinimum:
    move.w  #0x1, PapayaDance_ArcMeter_ArcDirection(a5)
    rts
PapayaDance_ArcMeter_SweepMeterArc_ExpandAmplitude:
    addq.w  #0x1, PapayaDance_ArcMeter_ArcAmplitude(a5)
    bmi.w  PapayaDance_ArcMeter_LifecycleFrameDone
    cmpi.w  #0x12, PapayaDance_ArcMeter_ArcAmplitude(a5)
    bmi.w  PapayaDance_ArcMeter_LifecycleFrameDone
    move.w  #0x0, PapayaDance_ArcMeter_ArcDirection(a5)
    rts
/*
 * Position the seven records at $CE60..$D0A0 along a trig-table arc whose
 * horizontal opening is controlled by fields +$4A/+4E.
 */
PapayaDance_ArcMeter_UpdateSevenRecordArc:
    movea.l  #SineTable, a0
    movea.l  #CosineTable, a1
    movea.l  #PapayaDance_ArcMeter_MeterArcAngleIndices, a2
    movea.l  #PapayaDance_FirstSegmentRecord, a3
    move.w  PapayaDance_ArcMeter_ArcAmplitude(a5), d4
    move.w  d4, d1
    move.w  PapayaDance_ArcMeter_ArcSide(a5), d0
    bne.opt  PapayaDance_ArcMeter_UpdateSevenRecordArc_SelectRightOpening
    move.w  #0x20, d5
    sub.w  d1, d5
    bra.opt  PapayaDance_ArcMeter_UpdateSevenRecordArc_InitializeLoop
PapayaDance_ArcMeter_UpdateSevenRecordArc_SelectRightOpening:
    move.w  #0xffe0, d5
    add.w  d1, d5
PapayaDance_ArcMeter_UpdateSevenRecordArc_InitializeLoop:
    move.w  #0x0, d6
    move.w  #0x6, d7
PapayaDance_ArcMeter_UpdateSevenRecordArc_UpdateNextSegment:
    move.w  (a2, d6.w), d0
    move.w  (a0, d0.w), d2
    move.w  (a1, d0.w), d3
    muls.w  d4, d2
    muls.w  d5, d3
    asl.l  #0x2, d2
    asl.l  #0x2, d3
    swap  d2
    swap  d3
    move.w  PapayaDance_ArcMeter_ArcDirection(a5), d1
    beq.opt  PapayaDance_ArcMeter_UpdateSevenRecordArc_CheckTrailingEndpoint
    cmpa.w  #PapayaDance_FirstSegmentRecord, a3
    bne.opt  PapayaDance_ArcMeter_UpdateSevenRecordArc_ApplySegmentX
PapayaDance_ArcMeter_UpdateSevenRecordArc_AnchorControllerToEndpoint:
    move.w  recScreenX(a3), d1
    sub.w  d3, d1
    move.w  d1, recScreenX(a5)
    bra.opt  PapayaDance_ArcMeter_UpdateSevenRecordArc_ApplySegmentYAndAdvance
PapayaDance_ArcMeter_UpdateSevenRecordArc_CheckTrailingEndpoint:
    cmpa.w  #PapayaDance_LastSegmentRecord, a3
    beq.opt  PapayaDance_ArcMeter_UpdateSevenRecordArc_AnchorControllerToEndpoint
PapayaDance_ArcMeter_UpdateSevenRecordArc_ApplySegmentX:
    add.w  recScreenX(a5), d3
    move.w  d3, recScreenX(a3)
PapayaDance_ArcMeter_UpdateSevenRecordArc_ApplySegmentYAndAdvance:
    add.w  recScreenY(a5), d2
    move.w  d2, recScreenY(a3)
    addq.w  #0x2, d6
    lea.l  ObjectRecordSize(a3), a3
    dbra  d7, PapayaDance_ArcMeter_UpdateSevenRecordArc_UpdateNextSegment
    rts

/*
 * Seven even sine/cosine BYTE indices (not screen positions), in segment order.
 */
PapayaDance_ArcMeter_MeterArcAngleIndices:
    .2byte  0x0000
    .2byte  0x01D6
    .2byte  0x01AA
    .2byte  0x0180
    .2byte  0x0156
    .2byte  0x012A
    .2byte  0x0100

PapayaDance_ArcMeter_RetireMeterRecords:
    move.w  #RecControl_Retire, recRenderState(a5)
    move.w  #0x1000, PapayaDance_FirstSegmentRecord+0*ObjectRecordSize+recRenderState.w
    move.w  #0x1000, PapayaDance_FirstSegmentRecord+1*ObjectRecordSize+recRenderState.w
    move.w  #0x1000, PapayaDance_FirstSegmentRecord+2*ObjectRecordSize+recRenderState.w
    move.w  #0x1000, PapayaDance_FirstSegmentRecord+3*ObjectRecordSize+recRenderState.w
    move.w  #0x1000, PapayaDance_FirstSegmentRecord+4*ObjectRecordSize+recRenderState.w
    move.w  #0x1000, PapayaDance_FirstSegmentRecord+5*ObjectRecordSize+recRenderState.w
    move.w  #0x1000, PapayaDance_FirstSegmentRecord+6*ObjectRecordSize+recRenderState.w
    move.w  RandomState.w, d0
    andi.w  #0x7f, d0
    addi.w  #0x40, d0
    move.w  d0, PapayaDance_ControllerRecord+PapayaDance_SpawnTimer.w
    rts
PapayaDance_ArcMeter_HandleDefeatWithRandomDelay:
    move.w  RandomState.w, d0
    andi.w  #0x7f, d0
    addi.w  #0x40, d0
    move.w  d0, PapayaDance_ControllerRecord+PapayaDance_SpawnTimer.w
PapayaDance_ArcMeter_HandleDefeat:
    moveq  #100, d0 /* 64 pts (BCD: 0x64) */
    jsr  AwardScore.l
    move.w  #RecControl_Retire, recRenderState(a5)
    movea.l  #PapayaDance_FirstSegmentRecord, a0
    movea.l  #SineCycleLong, a1
    movea.l  #CosineCycleLong, a2
    move.w  #0x100, d0
    move.l  #AppearanceScript_BurstPal0, d1
    move.w  #0x0, d2
    move.w  #0x6, d7
PapayaDance_ArcMeter_HandleDefeat_InstallAppearanceEffects:
    move.w  d0, recType(a0)
    move.l  d1, PapayaApp_Script(a0)
    move.l  (a1, d2.w), recMotionY(a0)
    move.l  (a2, d2.w), recMotionX(a0)
    move.b  #CollisionMembership_None, recCollisionMembership(a0)
    subi.w  #0xc, d2
    andi.w  #0x7c, d2
    lea.l  ObjectRecordSize(a0), a0
    dbra  d7, PapayaDance_ArcMeter_HandleDefeat_InstallAppearanceEffects
    move.b  #0xcf, d0
    jmp  SoundCommandQueue_Enqueue.l
/*
 * @input A5.l Bravoo follower or Papaya segment; +$58 valid parent short pointer
 * @trash A0 D0
 * @preserve A1 A2 A3 A4 A5 A6 D1 D2 D3 D4 D5 D6 D7
 * @effect subtracts WORD ($4000-child vitality) from parent, restores child $4000
 * No phase/type/link validation or saturation: WORD arithmetic wraps, including
 * negative transfer if child vitality exceeds $4000. Shared by both encounters.
 * No resource/queue/VDP effect. SP balanced; final MOVE gives NZVC=0, X from SUB.
 */
    .if GH_FIX_PAPAYA_SCORE
/* Fix: pass the segment's player credit (owner bits) to the parent along with
 * the damage. The original passed only damage, so AwardScore found no player
 * when the arc meter broke and its 64 points were lost. Bravoo Man's followers
 * share this routine. Room comes from LineScroll_IntegrateBuffers below, which
 * nothing calls; this build drops it. */
PapayaDance_ArcMeterSegment_TransferVitalityToParent:
PapayaDance_ArcMeterSegment_Update:
.LFix_PapayaScore:
    move.w  #0x4000, d0
    sub.w  recVitality(a5), d0
    movea.w  PapayaMeterSeg_Parent(a5), a0
    sub.w  d0, recVitality(a0)
    move.w  #0x4000, recVitality(a5)
    move.b  recCollisionPolicy(a5), d0
    andi.b  #CollisionPolicy_OwnerMask, d0
    or.b  d0, recCollisionPolicy(a0)
    rts
    fix_pad .LFix_PapayaScore, 108
    .else
PapayaDance_ArcMeterSegment_TransferVitalityToParent:
PapayaDance_ArcMeterSegment_Update:
    move.w  #0x4000, d0
    sub.w  recVitality(a5), d0
    movea.w  PapayaMeterSeg_Parent(a5), a0
    sub.w  d0, recVitality(a0)
    move.w  #0x4000, recVitality(a5)
    rts
/* Uncalled wave/scroll service, NOT a fallthrough from the segment handler.
 * D0.w incoming sample: shift 144 words in 9240..9361, integrate backwards into
 * 9040..915F, then publish 144 Plane-A entries E484..E6C0 at stride four.
 * Trash A0/A1/D0/D1/D7, preserve other GP; balanced stack, no VDP submission. */
LineScroll_IntegrateBuffers:
    move.w  d0, (SceneWorkspace8000+0x1360).w
    lea.l  (SceneWorkspace8000+0x1240).w, a0
    lea.l  (SceneWorkspace8000+0x1242).w, a1
    move.w  #0x8f, d7
LineScroll_IntegrateBuffers_CopyNextSample:
    move.w  (a1)+, (a0)+
    dbra  d7, LineScroll_IntegrateBuffers_CopyNextSample
    lea.l  (SceneWorkspace8000+0x1160).w, a0
    lea.l  (SceneWorkspace8000+0x1360).w, a1
    move.w  #0x8f, d7
    move.w  #0x0, d1
LineScroll_IntegrateBuffers_AccumulateNextSample:
    move.w  -(a1), d0
    add.w  d0, d1
    move.w  d1, -(a0)
    dbra  d7, LineScroll_IntegrateBuffers_AccumulateNextSample
    lea.l  (HScrollDefaultBuffer+0x2C0).w, a0
    lea.l  (SceneWorkspace8000+0x1160).w, a1
    move.w  SceneCamera_PlaneA_X.w, d1
    neg.w  d1
    move.w  #0x8f, d7
LineScroll_IntegrateBuffers_WriteNextSample:
    move.w  -(a1), d0
    asr.w  #0x7, d0
    add.w  d1, d0
    move.w  d0, (a0)
    suba.w  #0x4, a0
    dbra  d7, LineScroll_IntegrateBuffers_WriteNextSample
    rts
    .endif
