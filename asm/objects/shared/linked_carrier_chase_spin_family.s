/* MODULE OWNERSHIP */
/* @module linked_carrier_chase_spin_family $0325D8 $033004 */
/* @region m68k_code linked_carrier_update $0325D8 $0325EE */
/* @region pointer_table linked_carrier_phase_dispatch $0325EE $0325FA */
/* @region m68k_code linked_carrier_lifecycle $0325FA $032702 */
/* @region pointer_table chase_aim_carrier_phase_dispatch $032702 $032716 */
/* @region m68k_code chase_aim_carrier_lifecycle $032716 $0328BA */
/* @region pointer_table wall_rebound_spin_defeat_phase_dispatch $0328BA $0328E2 */
/* @region m68k_code wall_rebound_spin_defeat_lifecycle $0328E2 $032AE0 */
/* @region structured_data wall_rebound_spin_defeat_spin_animation_resources $032AE0 $032AF0 */
/* @region m68k_code wall_rebound_spin_defeat_spin_defeat_phases $032AF0 $032C78 */
/* @region structured_data wall_rebound_spin_defeat_spawn_animation_resources $032C78 $032C88 */
/* @region m68k_code linked_carrier_shared_motion_spawn_helpers $032C88 $032F22 */
/* @region structured_data chase_aim_carrier_difficulty_aim_masks $032F22 $032F32 */
/* @region m68k_code linked_carrier_motion_support $032F32 $032FFC */
/* @region structured_data wall_rebound_spin_defeat_contact_damage_table $032FFC $033004 */
/* @external Angle_FromDeltaXY $003202 */
/* @external AwardScore $0035D6 */
/* @external AppearanceScript_SmokePuffPal3Large $05652E */
/* @external FindFreeRecord_D400 $055FC0 */
/* @external MapCollision_SettleVerticalAtPlus16 $029B7E */
/* @external MeleeGrabEnemy_Initialize $02B1DC */
/* @external TargetingLaunchSupport_AimAndPlaceAtMuzzle $02A742 */
/* @external TargetingLaunchSupport_FaceTarget $02A6A8 */
/* @external LandingWalker_Start $02AB78 */
/* @external Palette_LoadStagePrimaryTriple $02A12E */
/* @external Palette_WritePrimaryTripleFromA0 $02A13C */
/* @external Palette_WriteSecondaryTripleFromA0 $02A1DA */
/* @external PaletteTriple_Primary_CarrierHit $02A1B6 */
/* @external PaletteTriple_Secondary_CarrierDefeated $02A228 */
/* @external PickTargetPlayerByFrameBit $029E9C */
/* @external PickTargetPlayerByRecordAddress $029F04 */
/* @external Random_Next $003630 */
/* @external SoundCommandQueue_Enqueue $003196 */
/* @external SpawnRisingDropDefaultVariant $05861A */
/* @external SineTable $02977C */
/* @external CosineTable $0297FC */
/* @external PackedSpriteAnimation_PackedBankA_48 $0DF4FC */
/* @external PackedSpriteFrame_LinkedCarrierChaseSpinFamily_01 $0DF826 */
/* @external PackedSpriteFrame_PackedBankA_135 $0DF9D2 */
/* @external PackedSpriteAnimation_PackedBankA_69 $0E06E4 */
/* @external WallReboundSpinDefeat_WallContactFrame $0DDB84 */
/* @external WallReboundSpinDefeat_OpeningBodyFrame $0DE258 */
/* @external WallReboundSpinDefeat_HitRecoveryFrame $0DE258 */
/* @external WallReboundSpinDefeat_SpinLaunchFrame $0DE808 */
/* @external WallReboundSpinDefeat_SpinArcFrame $0DE828 */
/* @external WallReboundSpinDefeat_SpinTurnFrame $0DE848 */
/* @external WallReboundSpinDefeat_SpinTerminalFrame $0DE868 */
/* @external WallReboundSpinDefeat_DefeatPresentationFrame $0DE980 */
/* @external TargetingLaunchSupport_AlternateDirectionPoses $02AD66 */
/* @external TargetingLaunchSupport_AlternateMuzzleOffsets $02ADA6 */
/* END MODULE OWNERSHIP */
/*
 * Linked-carrier family: $01BC LinkedCarrier, $01C0 ChaseAimCarrier and $02C0
 * WallReboundSpinDefeat share one companion mechanism, the motion and placement
 * helpers and the animation tail. LinkedCarrier_InitializeCompanionRecordAndAnimation
 * takes a D400 record for the companion, stores it at +$58 and types it
 * ObjectSelector_InactiveRecord ($0010: no handler; the carrier moves and draws it);
 * without a free record the carrier retires. Carrier and companion retire together
 * with render word $1000. All three queue cue $AF every eighth frame (LinkedCarrier
 * and WallReboundSpinDefeat skip it while StageEntryOption is nonzero). Producers:
 * BravooManApproachController places six $01BC carriers and later $01C0 records;
 * FlyingBattleship_LoadAlternateEntry installs $02C0 in AuxiliaryObjectRecord, and the
 * $02A4 auxiliary controller FlyingBattleship_Load installs there rewrites itself to $02C0
 * for the finale. Each update entry
 * describes its own phases; visual identities remain unknown.
 * Every entry takes A5 = own record, preserves A4-A6, has no public CCR result and
 * makes no direct hardware writes.
 */

    .section .rom.linked_carrier_chase_spin_family,"ax",@progbits

    .global LinkedCarrier_InitializeCompanionRecordAndAnimation
    .global LinkedCarrier_PositionCompanionFromOffsets
    .global LinkedCarrier_SpawnScriptedAppearanceFallingTrailOnEvenFrame
    .global LinkedCarrier_Update
    .global ChaseAimCarrier_Update
    .global WallReboundSpinDefeat_Update

    .extern Angle_FromDeltaXY
    .extern AwardScore
    .extern AppearanceScript_SmokePuffPal3Large
    .extern FindFreeRecord_D400
    .extern MapCollision_SettleVerticalAtPlus16
    .extern MeleeGrabEnemy_Initialize
    .extern TargetingLaunchSupport_AimAndPlaceAtMuzzle
    .extern TargetingLaunchSupport_FaceTarget
    .extern LandingWalker_Start
    .extern Palette_LoadStagePrimaryTriple
    .extern Palette_WritePrimaryTripleFromA0
    .extern Palette_WriteSecondaryTripleFromA0
    .extern PaletteTriple_Primary_CarrierHit
    .extern PaletteTriple_Secondary_CarrierDefeated
    .extern PickTargetPlayerByFrameBit
    .extern PickTargetPlayerByRecordAddress
    .extern Random_Next
    .extern SoundCommandQueue_Enqueue
    .extern SpawnRisingDropDefaultVariant
    .extern PackedSpriteAnimation_PackedBankA_48
    .extern PackedSpriteFrame_LinkedCarrierChaseSpinFamily_01
    .extern PackedSpriteFrame_PackedBankA_135
    .extern PackedSpriteAnimation_PackedBankA_69
    .extern WallReboundSpinDefeat_WallContactFrame
    .extern WallReboundSpinDefeat_OpeningBodyFrame
    .extern WallReboundSpinDefeat_HitRecoveryFrame
    .extern WallReboundSpinDefeat_SpinLaunchFrame
    .extern WallReboundSpinDefeat_SpinArcFrame
    .extern WallReboundSpinDefeat_SpinTurnFrame
    .extern WallReboundSpinDefeat_SpinTerminalFrame
    .extern WallReboundSpinDefeat_DefeatPresentationFrame

    .extern SineTable
    .extern CosineTable
    .extern TargetingLaunchSupport_AlternateDirectionPoses
    .extern TargetingLaunchSupport_AlternateMuzzleOffsets
    .include "../../gnu/shared_routines.inc"
    .include "../../gnu/game_ram.inc"
    .include "../../gnu/objects/record_fields.inc"
#include "../../gnu/objects/collision_fields.inc"
    .include "../../gnu/objects/render_fields.inc"
    .include "../../gnu/objects/placement_fields.inc"
    .include "../../gnu/objects/selectors.inc"
    .include "../../gnu/objects/paired_radial_emitter_fields.inc"
    .include "../../gnu/objects/placement_spawn_cycle_parameters.inc"
    .include "../../gnu/objects/flying_battleship_fields.inc"
    .include "../../gnu/hardware/vdp.inc"
    .include "../../gnu/banner_modes.inc"
    .include "../../gnu/trig_wave.inc"
    .include "../../gnu/sound/sound_control.inc"
    .include "../../gnu/game_vdp.inc"

    .equ ObjectPool_RetirementGate, ObjectPoolRetirementCountdown
    .equ LinkedCarrier_LifecyclePhase, 0x04
    .equ LinkedCarrier_Phase_Initialize, 0x00
    .equ LinkedCarrier_Phase_MoveLinkedRecord, 0x04
    .equ LinkCar_PhaseRiseTrail, 0x08
    .equ LinkedCarrier_MotionXFraction, recMotionX+0x2
    .equ LinkedCarrier_CompanionRecord, 0x58
    .equ LinkedCarrier_AnimationScript, 0x08
    .equ LinkedCarrier_AnimationTimer, 0x0C
    .equ LinkedCarrier_ExitCountdown, 0x48
    .equ LinkedCarrier_TrailAnimationScript, 0x48
    .equ ChaseAimCarrier_LifecyclePhase, 0x04
    .equ ChaseAimCarrier_Phase_Initialize, 0x00
    .equ ChaseAim_PhaseChase, 0x04
    .equ ChaseAim_PhaseDrift, 0x08
    .equ ChaseAimCarrier_Phase_AimAndFire, 0x0C
    .equ ChaseAim_PhaseExit, 0x10
    .equ ChaseAimCarrier_TargetX, 0x48
    .equ ChaseAimCarrier_TargetY, 0x4A
    .equ ChaseAimCarrier_TargetRefreshTimer, 0x50
    .equ ChaseAimCarrier_VelocityPhase, 0x52
    .equ ChaseAim_TimerOrMask, 0x54
    .equ ChaseAimCarrier_SteeringAngle, 0x56
    .equ WallReboundSpinDefeat_LifecyclePhase, 0x04
    .equ WallSpin_PhaseInit, 0x00
    .equ WallSpin_PhaseAdvSpawn, 0x04
    .equ WallSpin_PhaseChase, 0x08
    .equ WallSpin_PhaseWallHit, 0x0C
    .equ WallSpin_PhaseRebound, 0x10
    .equ WallSpin_PhaseLaunch, 0x14
    .equ WallSpin_PhaseLinkRecov, 0x18
    .equ WallSpin_PhaseSpinNegX, 0x1C
    .equ WallSpin_PhaseSpinPosX, 0x20
    .equ WallSpin_PhaseDefeat, 0x24
    .equ WallReboundSpinDefeat_ChaseTargetX, ChaseAimCarrier_TargetX
    .equ WallReboundSpinDefeat_ChaseTargetY, ChaseAimCarrier_TargetY
    .equ WallSpin_FlashFrames, 0x4C
    .equ WallReboundSpinDefeat_PhaseTimer, 0x50
    .equ WallReboundSpinDefeat_DefeatAnchorX, 0x52
    .equ WallReboundSpinDefeat_DefeatAnchorY, 0x54
    .equ WallSpin_IntroFrame, LinkedCarrier_AnimationScript
    .equ WallSpin_RecovFrame, LinkedCarrier_AnimationScript
    .equ WallSpin_WallFrame, LinkedCarrier_AnimationScript
    .equ WallSpin_LaunchFrame, LinkedCarrier_AnimationScript
    .equ WallSpin_SpinFrame, LinkedCarrier_AnimationScript
    .equ WallSpin_DefeatFrame, LinkedCarrier_AnimationScript
    .equ LinkCar_DescendFrame, PackedSpriteFrame_PackedBankA_135
    .equ LinkedCarrier_CompanionIdleAnimation, PackedSpriteAnimation_PackedBankA_69
    .equ LinkedCarrier_OpeningBodyFrame, PackedSpriteFrame_LinkedCarrierChaseSpinFamily_01
    .equ LinkCar_OpeningAnim, PackedSpriteAnimation_PackedBankA_48
    .equ LinkedCarrier_DescendingBodyFrame, PackedSpriteFrame_PackedBankA_135
    /* Type-$008C is the shared paired-radial-emitter defeat burst. */
    .equ WallSpin_NextSpawnParam, PlacementParameter
    .equ MeleeGrabEnemy_VariantOrReactionRow, 0x06
    .equ Mge_TimerOrFrameOrCol, 0x48
    .equ Mge_PhaseTimerOrVelAcc, 0x4C
    .equ MeleeGrabEnemy_ActionCounter, 0x50
    .equ MeleeGrabEnemy_RangeBias, 0x54
    .equ MeleeGrabEnemy_LinkedRecord, 0x58
    .equ MeleeGrabEnemy_AggressionBudget, 0x5C

/*
 * One frame of the linked carrier: $00 initialises, $04 keeps the companion beside
 * it until the camera reaches X $CA0 and an exit countdown ends, $08 climbs (Y motion
 * grows by -$1000 per frame to about -4 pixels per frame), leaving a falling-trail
 * record on early even frames; the pair retire above Y $80.
 * @input A5.l record, selector $01BC, phase 0..8 in steps of 4
 * @trash A0 A1 D0 D1 D2 D3 D4 D7
 * @effect may spawn falling-trail records; queues cue $AF
 * @evidence Observed
 */
LinkedCarrier_Update:
    tst.w  StageEntryOption.w
    bne.opt  LinkedCarrier_DispatchPhase
    bsr.w  LinkedCarrier_QueueSoundAFEveryEightFrames
LinkedCarrier_DispatchPhase:
    movea.w  LinkedCarrier_LifecyclePhase(a5), a0
    movea.l  LinkedCarrier_PhaseDispatchTable(pc, a0.w), a0
    jmp  (a0)

LinkedCarrier_PhaseDispatchTable:
    .4byte  LinkedCarrier_Initialize /* phase $00 */
    .4byte  LinkedCarrier_MoveLinkedRecord /* phase $04 */
    .4byte  LinkedCarrier_AccelerateUpwardWithTrail /* phase $08 */

LinkedCarrier_Initialize:
    move.b  #CollisionMembership_None, recCollisionMembership(a5)
    moveq  #0, d7
    bsr.w  LinkedCarrier_InitializeCompanionRecordAndAnimation
    move.w  #0x300|VDP_TileHFlip, recTileAttributes(a5)
    rts
LinkedCarrier_MoveLinkedRecord:
    moveq  #4, d2
    move.w  #0xfff8, d3
    bsr.w  LinkedCarrier_PositionCompanionFromOffsets
    movea.w  LinkedCarrier_CompanionRecord(a5), a0
    move.w  recScreenX(a5), d0
    move.w  recScreenY(a5), d1
    subq.w  #0x4, d0
    subi.w  #0x8, d1
    move.w  d0, recScreenX(a0)
    move.w  d1, recScreenY(a0)
    cmpi.w  #0xca0, SceneCamera_PlaneA_X.w
    bmi.opt  LinkedCarrier_ContinueCompanionMotion
    subq.w  #0x1, LinkedCarrier_ExitCountdown(a5)
    bpl.opt  LinkedCarrier_ContinueCompanionMotion
    addq.w  #0x4, LinkedCarrier_LifecyclePhase(a5)
    move.w  #0x2000, LinkedCarrier_MotionXFraction(a5)
LinkedCarrier_ContinueCompanionMotion:
    rts
LinkedCarrier_AccelerateUpwardWithTrail:
    moveq  #8, d2
    move.w  #0xfff0, d3
    bsr.w  LinkedCarrier_PositionCompanionFromOffsets
    cmpi.l  #-0x40000, recMotionY(a5)
    bmi.opt  LinkedCarrier_ClimbMotionContinue
    subi.l  #0x1000, recMotionY(a5)
    cmpi.l  #-0x8000, recMotionY(a5)
    bmi.opt  LinkedCarrier_InstallDescendAnimation
    bsr.w  LinkedCarrier_SpawnScriptedAppearanceFallingTrailOnEvenFrame
    bra.opt  LinkedCarrier_ClimbMotionContinue
LinkedCarrier_InstallDescendAnimation:
    move.l  #LinkCar_DescendFrame, LinkedCarrier_AnimationScript(a5)
LinkedCarrier_ClimbMotionContinue:
    cmpi.w  #0x80, recScreenY(a5)
    bpl.opt  LinkedCarrier_ClimbPhaseReturn
    move.w  #RecControl_Retire, recRenderState(a5)
    movea.w  LinkedCarrier_CompanionRecord(a5), a0
    move.w  #RecControl_Retire, recRenderState(a0)
LinkedCarrier_ClimbPhaseReturn:
    rts
/*
 * One frame of the chase-aim carrier: $00 initialises, $04 chases the assigned player
 * (refresh timer +$50 starts at 480), $08 drifts and faces the player, $0C aims and
 * fires two BouncingOrbAttack ($0090) records at the muzzle, then back to $04; once the
 * refresh timer runs out while visible (or the retirement gate is negative) $10 flies
 * up at 5 pixels per frame and retires above Y $80. Defeat awards score and, by
 * SceneFrameCounter & 3, becomes a MeleeGrabEnemy with a PairedRadialEmitter companion
 * (0, 1), a BouncingChildBurstEmitter with the companion hidden (2), or a
 * RadialBurstEmitter with an OrbitingChildEmitter companion (3). A hit (collision bit 1)
 * retires the companion and restarts the carrier as a landing walker; that path is read
 * from the code only (a synthesized record is released by the collision engine first).
 * On aiming frames that do not fire, TargetingLaunchSupport_FaceTarget receives
 * the incoming D7: whatever the previous record's handler left decides whether the H flip
 * is kept.
 * @input A5.l record, selector $01C0, phase 0..$10 in steps of 4
 * @input D7 bit 0 as left by the dispatcher's previous handler; read on non-firing aim frames
 * @trash A0 A1 A2 A3 D0 D1 D2 D3 D4 D5 D6 D7
 * @effect fires BouncingOrbAttack records; queues cue $AF; may convert the record in place on defeat or hit
 * @evidence Observed
 */
ChaseAimCarrier_Update:
    bsr.w  LinkedCarrier_QueueSoundAFEveryEightFrames
    move.w  recVitality(a5), d0
    bmi.w  ChaseAimCarrier_HandleDefeat
    btst  #CollisionStatus_MutualSubjectBit, recCollisionStatus(a5)
    beq.opt  ChaseAimCarrier_CheckVisibleExit
    bclr  #CollisionStatus_MutualSubjectBit, recCollisionStatus(a5)
    movea.w  LinkedCarrier_CompanionRecord(a5), a0
    move.w  #RecControl_Retire, recRenderState(a0)
    jmp  LandingWalker_Start.l
ChaseAimCarrier_CheckVisibleExit:
    btst  #RecControl_RenderEnabledBit, recRenderState(a5)
    beq.opt  ChaseAimCarrier_DispatchPhase
    subq.w  #0x1, ChaseAimCarrier_TargetRefreshTimer(a5)
    bmi.opt  ChaseAimCarrier_EnterExitPhase
    move.w  ObjectPool_RetirementGate.w, d0
    bmi.opt  ChaseAimCarrier_DispatchPhase
ChaseAimCarrier_EnterExitPhase:
    move.w  #ChaseAim_PhaseExit, ChaseAimCarrier_LifecyclePhase(a5)
    move.w  #0xfffb, recMotionY(a5)
ChaseAimCarrier_DispatchPhase:
    movea.w  ChaseAimCarrier_LifecyclePhase(a5), a0
    movea.l  ChaseAimCarrier_PhaseDispatchTable(pc, a0.w), a0
    jmp  (a0)

ChaseAimCarrier_PhaseDispatchTable:
    .4byte  ChaseAimCarrier_Initialize /* phase $00 */
    .4byte  ChaseAimCarrier_ChaseAssignedPlayer /* phase $04 */
    .4byte  ChaseAimCarrier_DriftAndFacePlayer /* phase $08 */
    .4byte  ChaseAimCarrier_AimAndFire /* phase $0C */
    .4byte  ChaseAimCarrier_ExitAboveScreen /* phase $10 */

ChaseAimCarrier_Initialize:
    moveq  #8, d7
    bsr.w  LinkedCarrier_InitializeCompanionRecordAndAnimation
    cmpi.w  #RecControl_Retire, recRenderState(a5)
    beq.opt  ChaseAimCarrier_InitializeReturn
    move.b  #(1<<CollisionList2Bit|1<<CollisionList6Bit), recCollisionMembership(a5)
    move.w  #0x20, recVitality(a5)
    move.w  RandomState.w, d0
    andi.w  #0x1ff, d0
    subi.w  #0x60, d0
    move.w  d0, recScreenX(a5)
    move.w  #0x80, recScreenY(a5)
    move.w  #0x1e0, ChaseAimCarrier_TargetRefreshTimer(a5)
    move.w  #0x80, ChaseAim_TimerOrMask(a5)
    move.w  #0x80, ChaseAimCarrier_SteeringAngle(a5)
ChaseAimCarrier_InitializeReturn:
    rts
ChaseAimCarrier_ChaseAssignedPlayer:
    bsr.w  LinkedCarrier_UpdateHorizontalMirrorFromX
    bsr.w  ChaseAimCarrier_RefreshRandomTargetEverySixteenTicks
    bsr.w  ChaseAimCarrier_SteerTowardTarget
    bsr.w  LinkedCarrier_PositionCompanionDefaultOffset
    bsr.w  ChaseAimCarrier_FaceAssignedPlayer
    subq.w  #0x1, ChaseAim_TimerOrMask(a5)
    bpl.opt  ChaseAimCarrier_ChasePhaseReturn
    addq.w  #0x4, ChaseAimCarrier_LifecyclePhase(a5)
    move.w  #0x20, ChaseAim_TimerOrMask(a5)
ChaseAimCarrier_ChasePhaseReturn:
    rts
ChaseAimCarrier_DriftAndFacePlayer:
    subq.w  #0x1, ChaseAim_TimerOrMask(a5)
    bpl.opt  ChaseAimCarrier_DriftMotionStart
    addq.w  #0x4, ChaseAimCarrier_LifecyclePhase(a5)
    move.w  #0x20, ChaseAim_TimerOrMask(a5)
ChaseAimCarrier_DriftMotionStart:
    bsr.w  LinkedCarrier_UpdateHorizontalMirrorFromX
    bsr.w  ChaseAimCarrier_UpdateOscillatingVelocity
    bsr.w  LinkedCarrier_PositionCompanionDefaultOffset
    bra.w  ChaseAimCarrier_FaceAssignedPlayer
    rts
ChaseAimCarrier_AimAndFire:
    subq.w  #0x1, ChaseAim_TimerOrMask(a5)
    bpl.opt  ChaseAimCarrier_AimMotionStart
    move.w  #ChaseAim_PhaseChase, ChaseAimCarrier_LifecyclePhase(a5)
    move.w  #0x40, ChaseAim_TimerOrMask(a5)
ChaseAimCarrier_AimMotionStart:
    bsr.w  LinkedCarrier_UpdateHorizontalMirrorFromX
    bsr.w  ChaseAimCarrier_UpdateOscillatingVelocity
    bsr.w  LinkedCarrier_PositionCompanionDefaultOffset
    bra.w  ChaseAimCarrier_AimAtAssignedPlayerAndMaybeFire
    rts
ChaseAimCarrier_ExitAboveScreen:
    bsr.w  LinkedCarrier_UpdateHorizontalMirrorFromX
    bsr.w  LinkedCarrier_PositionCompanionDefaultOffset
    cmpi.w  #0x80, recScreenY(a5)
    bpl.opt  ChaseAimCarrier_ExitPhaseReturn
    move.w  #RecControl_Retire, recRenderState(a5)
    movea.w  LinkedCarrier_CompanionRecord(a5), a0
    move.w  #RecControl_Retire, recRenderState(a0)
ChaseAimCarrier_ExitPhaseReturn:
    rts
/*
 * One frame of the wall-rebound controller. It runs only while ScenePrimarySequenceStep
 * is $20-$23 (earlier it waits; from $24 it completes the sequence). $00 initialises
 * (vitality $186, position $1E0/$C0); $04 advance and $08 chase alternate, each timed,
 * the chase X chosen at random, while a $02C4 collision effect (lifetime $18 in its +$48)
 * is spawned beside the companion every other frame; a wall contact takes $0C, then $10
 * rebound and $04; $14 waits until Y is above $A0 and launches a spin, $1C with the H
 * flip bit set and $20 otherwise (bits 2-3 of +$50 pick the spin animation); a hit takes
 * $18 recovery back to $04. Negative vitality takes $24: the record shakes for $40
 * frames, the companion becomes a PairedRadialEmitter, and the controller converts in
 * place to PlacementSpawnCycleController ($01A8) with the post-defeat profile, spawning
 * a rising drop.
 * @input A5.l record, selector $02C0, phase 0..$24 in steps of 4; ScenePrimarySequenceStep $20..$23 to leave phase 0
 * @trash A0 A1 A2 D0 D1 D2 D3 D4 D7
 * @effect spawns $02C4 collision effects every other frame; queues cue $AF; converts the record in place on defeat
 * @evidence Observed
 */
WallReboundSpinDefeat_Update:
    tst.w  StageEntryOption.w
    bne.opt  WallReboundSpinDefeat_DispatchAfterStageSound
    bsr.w  LinkedCarrier_QueueSoundAFEveryEightFrames
WallReboundSpinDefeat_DispatchAfterStageSound:
    move.w  recVitality(a5), d0
    bpl.opt  WallReboundSpinDefeat_AliveRecordPath
    move.w  #WallSpin_PhaseDefeat, WallReboundSpinDefeat_LifecyclePhase(a5)
    move.b  #CollisionMembership_None, recCollisionMembership(a5)
    move.w  #0x0, recVitality(a5)
    move.l  #WallReboundSpinDefeat_DefeatPresentationFrame, WallSpin_DefeatFrame(a5)
    move.l  #0x0, recMotionX(a5)
    move.l  #0x0, recMotionY(a5)
    move.w  #0x40, WallReboundSpinDefeat_PhaseTimer(a5)
    move.w  recScreenX(a5), WallReboundSpinDefeat_DefeatAnchorX(a5)
    move.w  recScreenY(a5), WallReboundSpinDefeat_DefeatAnchorY(a5)
    move.b  #0x70, recRenderPriorityBucket(a5)
    bclr  #CollisionStatus_MutualSubjectBit, recCollisionStatus(a5)
    bra.opt  WallReboundSpinDefeat_DispatchPhase
WallReboundSpinDefeat_AliveRecordPath:
    bclr  #CollisionStatus_MutualSubjectBit, recCollisionStatus(a5)
    beq.opt  WallReboundSpinDefeat_NoCollisionEvent
    move.w  #WallSpin_PhaseLinkRecov, WallReboundSpinDefeat_LifecyclePhase(a5)
    move.l  #WallReboundSpinDefeat_HitRecoveryFrame, WallSpin_RecovFrame(a5)
    move.b  #0x70, recRenderPriorityBucket(a5)
    move.b  #(1<<CollisionList2Bit|1<<CollisionList6Bit), recCollisionMembership(a5)
    bra.opt  WallReboundSpinDefeat_DispatchPhase
WallReboundSpinDefeat_NoCollisionEvent:
    move.w  WallSpin_FlashFrames(a5), d0
    bmi.opt  WallReboundSpinDefeat_PaletteFlashExpired
    subq.w  #0x1, WallSpin_FlashFrames(a5)
    bpl.opt  WallReboundSpinDefeat_RestoreStagePalette
WallReboundSpinDefeat_PaletteFlashExpired:
    btst  #CollisionStatus_Damage2SubjectBit, recCollisionStatus(a5)
    beq.opt  WallReboundSpinDefeat_RestoreStagePalette
    move.w  #0x4, WallSpin_FlashFrames(a5)
    movea.l  #PaletteTriple_Primary_CarrierHit, a0
    jsr  Palette_WritePrimaryTripleFromA0.l
    bra.opt  WallReboundSpinDefeat_DispatchPhase
WallReboundSpinDefeat_RestoreStagePalette:
    jsr  Palette_LoadStagePrimaryTriple.l
WallReboundSpinDefeat_DispatchPhase:
    movea.w  WallReboundSpinDefeat_LifecyclePhase(a5), a0
    movea.l  WallReboundSpinDefeat_PhaseDispatchTable(pc, a0.w), a0
    jmp  (a0)

WallReboundSpinDefeat_PhaseDispatchTable:
    .4byte  WallReboundSpinDefeat_Initialize /* phase offset $00: scene gate and record setup */
    .4byte  WallReboundSpinDefeat_AdvanceAndSpawn /* phase offset $04: initial motion and child emission */
    .4byte  WallReboundSpinDefeat_ChaseAndSpawn /* phase offset $08: target steering and child emission */
    .4byte  WallReboundSpinDefeat_HandleWallCollision /* phase offset $0C: wall contact settle */
    .4byte  WallReboundSpinDefeat_ReboundFromWall /* phase offset $10: wall rebound */
    .4byte  WallReboundSpinDefeat_LaunchSpin /* phase offset $14: launch into spin */
    .4byte  WallReboundSpinDefeat_UpdateLinkedRecovery /* phase offset $18: linked-record recovery */
    .4byte  WallReboundSpinDefeat_SpinWithNegativeHorizontalMotion /* phase offset $1C: spin left */
    .4byte  WallReboundSpinDefeat_SpinWithPositiveHorizontalMotion /* phase offset $20: spin right */
    .4byte  WallReboundSpinDefeat_PresentDefeat /* phase offset $24: defeat presentation and teardown */

WallReboundSpinDefeat_Initialize:
    cmpi.w  #0x20, ScenePrimarySequenceStep.w
    bmi.opt  WallReboundSpinDefeat_WaitForSceneSequence
    cmpi.w  #0x24, ScenePrimarySequenceStep.w
    bpl.w  WallReboundSpinDefeat_CompleteSceneSequence
    move.w  #0xc, d7
    bsr.w  LinkedCarrier_InitializeCompanionRecordAndAnimation
    cmpi.w  #RecControl_Retire, recRenderState(a5)
    beq.opt  WallReboundSpinDefeat_FallbackLinkedRecordHandle
WallReboundSpinDefeat_InstallInitialRecordFields:
    move.w  #0x186, recVitality(a5)
    move.b  #(1<<CollisionList2Bit|1<<CollisionList6Bit), recCollisionMembership(a5)
    move.w  #0x0, WallSpin_FlashFrames(a5)
    move.w  #AuxiliarySpriteCache_LowVram, recCachedTileDestination(a5)
    move.w  #AuxiliarySpriteCache_LowTileBase, recTileAttributes(a5)
    move.w  #0x1e0, recScreenX(a5)
    move.w  #0xc0, recScreenY(a5)
    move.w  #0xe0, WallReboundSpinDefeat_ChaseTargetY(a5)
    move.w  #0x0, WallReboundSpinDefeat_PhaseTimer(a5)
    andi.w  #RecControl_CameraLinkedClearMask, recRenderState(a5)
    rts
WallReboundSpinDefeat_FallbackLinkedRecordHandle:
    movea.w  #ObjectPoolDE80Start+0xC0, a0
    bra.opt  WallReboundSpinDefeat_InstallInitialRecordFields
WallReboundSpinDefeat_WaitForSceneSequence:
    rts
WallReboundSpinDefeat_AdvanceAndSpawn:
    subq.w  #0x1, WallReboundSpinDefeat_PhaseTimer(a5)
    bpl.opt  WallReboundSpinDefeat_AdvanceMotionFrame
    addq.w  #0x4, WallReboundSpinDefeat_LifecyclePhase(a5)
    move.w  #0x18, WallReboundSpinDefeat_PhaseTimer(a5)
    bsr.w  WallReboundSpinDefeat_SelectRandomTargetX
WallReboundSpinDefeat_AdvanceMotionFrame:
    bsr.w  LinkedCarrier_UpdateHorizontalMirrorFromX
    bsr.w  ChaseAimCarrier_UpdateOscillatingVelocity
    bsr.w  LinkedCarrier_PositionCompanionDefaultOffset
    bsr.w  WallReboundSpinDefeat_SpawnCompanionCollisionEffectsOnEvenFrame
    jsr  MapCollision_SettleVerticalAtPlus16.l
    bne.w  WallReboundSpinDefeat_EnterWallCollision
    rts
WallReboundSpinDefeat_ChaseAndSpawn:
    subq.w  #0x1, WallReboundSpinDefeat_PhaseTimer(a5)
    bpl.opt  WallReboundSpinDefeat_ChaseMotionFrame
    subq.w  #0x4, WallReboundSpinDefeat_LifecyclePhase(a5)
    move.w  #0x40, WallReboundSpinDefeat_PhaseTimer(a5)
WallReboundSpinDefeat_ChaseMotionFrame:
    bsr.w  ChaseAimCarrier_SteerTowardTarget
    bsr.w  LinkedCarrier_UpdateHorizontalMirrorFromX
    bsr.w  LinkedCarrier_PositionCompanionDefaultOffset
    bsr.w  WallReboundSpinDefeat_SpawnCompanionCollisionEffectsOnEvenFrame
    jsr  MapCollision_SettleVerticalAtPlus16.l
    bne.w  WallReboundSpinDefeat_EnterWallCollision
    rts
WallReboundSpinDefeat_HandleWallCollision:
    move.l  #0x0, recMotionX(a5)
    moveq  #2, d2
    move.w  #0xfff0, d3
    bsr.w  LinkedCarrier_PositionCompanionFromOffsets
    bsr.w  WallReboundSpinDefeat_SpawnCompanionCollisionEffectsOnEvenFrame
    jsr  MapCollision_SettleVerticalAtPlus16.l
    beq.w  WallReboundSpinDefeat_EnterWallRebound
    subq.w  #0x1, WallReboundSpinDefeat_PhaseTimer(a5)
    bmi.w  WallReboundSpinDefeat_EnterLaunch
    btst  #SceneFrame_2FrameToggleBit, SceneFrameCounter_LowByte.w
    bne.opt  WallReboundSpinDefeat_WallContactBobFrame
    addq.w  #0x2, recScreenY(a5)
WallReboundSpinDefeat_WallContactBobFrame:
    rts
WallReboundSpinDefeat_ReboundFromWall:
    subq.w  #0x1, WallReboundSpinDefeat_PhaseTimer(a5)
    bpl.opt  WallReboundSpinDefeat_ReboundMotionFrame
    move.w  #WallSpin_PhaseAdvSpawn, WallReboundSpinDefeat_LifecyclePhase(a5)
    move.w  #0x0, WallReboundSpinDefeat_PhaseTimer(a5)
WallReboundSpinDefeat_ReboundMotionFrame:
    subi.l  #0x4000, recMotionY(a5)
    bsr.w  ChaseAimCarrier_UpdateOscillatingVelocity
    bsr.w  LinkedCarrier_UpdateHorizontalMirrorFromX
    bsr.w  LinkedCarrier_PositionCompanionDefaultOffset
    bsr.w  WallReboundSpinDefeat_SpawnCompanionCollisionEffectsOnEvenFrame
    rts
WallReboundSpinDefeat_LaunchSpin:
    bsr.w  LinkedCarrier_PositionCompanionDefaultOffset
    bsr.w  WallReboundSpinDefeat_SpawnCompanionCollisionEffectsOnEvenFrame
    cmpi.w  #0xa0, recScreenY(a5)
    bpl.opt  WallReboundSpinDefeat_WaitForLaunchHeight
    move.b  #0x78, recRenderPriorityBucket(a5)
    move.l  #WallReboundSpinDefeat_SpinLaunchFrame, WallSpin_LaunchFrame(a5)
    move.w  #0xc, WallReboundSpinDefeat_PhaseTimer(a5)
    move.l  #0x68000, recMotionY(a5)
    move.b  #(1<<CollisionList2Bit|1<<CollisionList3Bit), recCollisionMembership(a5)
    move.b  #CollisionPolicy_AttackTagMask, recCollisionPolicy(a5)
    move.w  #0xa, recDamage(a5)
    move.l  #RecBounds(-16, 8, -16, 16), recSecondaryBoundsLocalTop(a5)
    btst  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    beq.opt  WallReboundSpinDefeat_SelectSpinDirectionPositive
    addq.w  #0x8, WallReboundSpinDefeat_LifecyclePhase(a5)
    rts
WallReboundSpinDefeat_SelectSpinDirectionPositive:
    addi.w  #0xc, WallReboundSpinDefeat_LifecyclePhase(a5)
WallReboundSpinDefeat_WaitForLaunchHeight:
    rts
WallReboundSpinDefeat_UpdateLinkedRecovery:
    bclr  #CollisionPolicy_HeldBit, recCollisionPolicy(a5)
    bne.opt  WallReboundSpinDefeat_LinkedRecordStillColliding
    bra.w  WallReboundSpinDefeat_EnterRecoveryPhase
WallReboundSpinDefeat_LinkedRecordStillColliding:
    bsr.w  LinkedCarrier_PositionCompanionDefaultOffset
    rts
WallReboundSpinDefeat_SpinWithPositiveHorizontalMotion:
    addi.l  #0x2000, recMotionX(a5)
    bra.opt  WallReboundSpinDefeat_SpinMotionFrame
WallReboundSpinDefeat_SpinWithNegativeHorizontalMotion:
    subi.l  #0x2000, recMotionX(a5)
WallReboundSpinDefeat_SpinMotionFrame:
    subq.w  #0x1, WallReboundSpinDefeat_PhaseTimer(a5)
    bmi.opt  WallReboundSpinDefeat_SpinAnimationExpired
    movea.l  #WallReboundSpinDefeat_SpinFrameTable, a0
    move.w  WallReboundSpinDefeat_PhaseTimer(a5), d0
    andi.w  #0xc, d0
    move.l  (a0, d0.w), WallSpin_SpinFrame(a5)
WallReboundSpinDefeat_SpinAnimationExpired:
    subi.l  #0x4000, recMotionY(a5)
    bsr.w  LinkedCarrier_PositionCompanionDefaultOffset
    bsr.w  WallReboundSpinDefeat_SpawnCompanionCollisionEffectsOnEvenFrame
    btst  #0x7, recMotionY(a5)
    beq.opt  WallReboundSpinDefeat_SpinContinue
    cmpi.w  #0xb0, recScreenY(a5)
    bmi.w  WallReboundSpinDefeat_EnterRecoveryPhase
WallReboundSpinDefeat_SpinContinue:
    rts

/*
 * Post-decrement +$50 bits 2-3 select a direct eight-byte cached frame at +$08.
 * Order is terminal, turn, arc, launch; timer 12 starts selection at index 8
 * on its first spin tick. This is not a word-timed animation stream.
 */
WallReboundSpinDefeat_SpinFrameTable:
    .4byte  WallReboundSpinDefeat_SpinTerminalFrame
    .4byte  WallReboundSpinDefeat_SpinTurnFrame
    .4byte  WallReboundSpinDefeat_SpinArcFrame
    .4byte  WallReboundSpinDefeat_SpinLaunchFrame

WallReboundSpinDefeat_PresentDefeat:
    subq.w  #0x1, WallReboundSpinDefeat_PhaseTimer(a5)
    bmi.opt  WallReboundSpinDefeat_DefeatPresentationComplete
    btst  #SceneFrame_ParityBit, SceneFrameCounter_LowByte.w
    bne.opt  WallReboundSpinDefeat_DefeatOddFrame
    move.w  #0x240, recScreenX(a5)
    bra.opt  WallReboundSpinDefeat_PositionDefeatLinkedRecord
WallReboundSpinDefeat_DefeatOddFrame:
    move.w  WallReboundSpinDefeat_DefeatAnchorX(a5), recScreenX(a5)
    move.w  WallReboundSpinDefeat_DefeatAnchorY(a5), d0
    btst  #SceneFrame_2FrameToggleBit, SceneFrameCounter_LowByte.w
    beq.opt  WallReboundSpinDefeat_DefeatVerticalOffsetReady
    addq.w  #0x3, d0
WallReboundSpinDefeat_DefeatVerticalOffsetReady:
    move.w  d0, recScreenY(a5)
WallReboundSpinDefeat_PositionDefeatLinkedRecord:
    moveq  #2, d2
    move.w  #0xfff0, d3
    bra.w  LinkedCarrier_PositionCompanionFromOffsets
WallReboundSpinDefeat_DefeatPresentationComplete:
    movea.w  LinkedCarrier_CompanionRecord(a5), a0
    move.w  #ObjectSelector_PairedRadialEmitter, recType(a0)
    move.w  #0x60, PairedRadialEmitter_AnglePhase(a0)
    move.w  #0x10, PairedRadialEmitter_LastChildIndex(a0)
    move.w  #0x8, PairedRadialEmitter_AngleStep(a0)
    move.w  WallReboundSpinDefeat_DefeatAnchorX(a5), recScreenX(a0)
    move.w  recScreenY(a5), recScreenY(a0)
    bclr  #SceneEvent_RequestBit, SceneEventFlags.w
    move.w  #BannerMode_LabelAt188E8Begin, BannerMode.w
WallReboundSpinDefeat_CompleteSceneSequence:
    movea.l  #PaletteTriple_Secondary_CarrierDefeated, a0
    jsr  Palette_WriteSecondaryTripleFromA0.l
    move.w  #ObjectSelector_PlacementSpawnCycleController, recType(a5)
    clr.w  WallReboundSpinDefeat_LifecyclePhase(a5)
    move.w  #PlacementSpawnCycleProfile_PostWallReboundDefeat, WallSpin_NextSpawnParam(a5)
    clr.w  recRenderState(a5)
    move.w  WallReboundSpinDefeat_DefeatAnchorX(a5), recScreenX(a5)
    jmp  SpawnRisingDropDefaultVariant.l
WallReboundSpinDefeat_EnterWallCollision:
    move.w  #WallSpin_PhaseWallHit, WallReboundSpinDefeat_LifecyclePhase(a5)
    move.l  #WallReboundSpinDefeat_WallContactFrame, WallSpin_WallFrame(a5)
    move.l  #0x0, recMotionX(a5)
    move.w  #0x20, WallReboundSpinDefeat_PhaseTimer(a5)
    jsr  PickTargetPlayerByFrameBit.l
    move.w  recScreenX(a0), d0
    cmp.w  recScreenX(a5), d0
    bmi.opt  WallReboundSpinDefeat_MirrorTowardLeftTarget
    bclr  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    rts
WallReboundSpinDefeat_MirrorTowardLeftTarget:
    bset  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    rts
WallReboundSpinDefeat_EnterWallRebound:
    move.w  #WallSpin_PhaseRebound, WallReboundSpinDefeat_LifecyclePhase(a5)
    move.l  #WallReboundSpinDefeat_HitRecoveryFrame, WallSpin_RecovFrame(a5)
    move.w  #0x8, WallReboundSpinDefeat_PhaseTimer(a5)
    rts
WallReboundSpinDefeat_EnterLaunch:
    move.w  #WallSpin_PhaseLaunch, WallReboundSpinDefeat_LifecyclePhase(a5)
    move.l  #WallReboundSpinDefeat_HitRecoveryFrame, WallSpin_RecovFrame(a5)
    move.l  #-0x48000, recMotionY(a5)
    rts
/*
 * Returns type $02C0 to phase $04 with its recovery animation and default
 * renderer fields.
 */
WallReboundSpinDefeat_EnterRecoveryPhase:
    move.w  #WallSpin_PhaseAdvSpawn, WallReboundSpinDefeat_LifecyclePhase(a5)
    move.l  #WallReboundSpinDefeat_HitRecoveryFrame, WallSpin_RecovFrame(a5)
    move.w  #0x0, WallReboundSpinDefeat_PhaseTimer(a5)
    move.b  #0x70, recRenderPriorityBucket(a5)
    move.b  #(1<<CollisionList2Bit|1<<CollisionList6Bit), recCollisionMembership(a5)
    rts
/*
 * Allocates and links a type-$0010 companion through $58(a5), then initializes
 * this controller's display fields and selects its mapping by longword index
 * D7. Allocation failure retires the controller. D7=12 is the A800 cached
 * WallRebound body; 0/4/8 are normal-pool six-byte packed mappings. The new
 * companion always uses its own packed stream, not the cached frame table.
 */
/*
 * Allocate the companion record and select the opening animation.  Allocation failure retires the carrier.
 * @input A5.l carrier record
 * @input D7.l opening animation index (0, 4, 8 or 12)
 * @output A0 companion record (also stored at +$58)
 * @trash A0 A1 D0
 * @effect types the D400 companion $0010 and links it at +$58; installs the opening animation and advances the phase,
 *         or writes $1000 to retire the carrier when no record is free
 * @evidence Observed
 */
LinkedCarrier_InitializeCompanionRecordAndAnimation:
    jsr  FindFreeRecord_D400.l
    bne.opt  LinkedCarrier_RetireAfterCompanionAllocationFailure
    move.w  a0, LinkedCarrier_CompanionRecord(a5)
    move.w  #RecControl_RenderPacked|RecControl_TimedMapping|RecControl_CameraLinked, recRenderState(a0)
    move.w  #0x6D6|VDP_TileHFlip, recTileAttributes(a0)
    move.l  #LinkedCarrier_CompanionIdleAnimation, LinkedCarrier_AnimationScript(a0)
    move.w  #ObjectSelector_InactiveRecord, recType(a0)
    move.b  #0x74, recRenderPriorityBucket(a0)
    movea.l  #LinkedCarrier_OpeningBodyMappings, a1
    move.l  (a1, d7.w), LinkedCarrier_AnimationScript(a5)
    move.w  #0x0, LinkedCarrier_AnimationTimer(a5)
    move.w  #GameVram_CommonActorTileBase, recTileAttributes(a5)
    move.w  #RecControl_RenderMovingPacked|RecControl_CameraLinked, recRenderState(a5)
    move.l  #RecBounds(-12, 14, -8, 8), recPrimaryBoundsLocalTop(a5)
    move.b  #0x70, recRenderPriorityBucket(a5)
    addq.w  #0x4, LinkedCarrier_LifecyclePhase(a5)
    rts

/*
 * D7 is a byte offset into owner-body mappings, not companion mappings.
 */
LinkedCarrier_OpeningBodyMappings:
    .4byte  LinkedCarrier_OpeningBodyFrame
    .4byte  LinkCar_OpeningAnim
    .4byte  LinkedCarrier_DescendingBodyFrame
    .4byte  WallReboundSpinDefeat_OpeningBodyFrame

LinkedCarrier_RetireAfterCompanionAllocationFailure:
    move.w  #RecControl_Retire, recRenderState(a5)
    rts
LinkedCarrier_PositionCompanionDefaultOffset:
    moveq  #8, d2
    move.w  #0xfff0, d3
/*
 * Writes the linked record at $58(a5) to source position minus horizontal D2
 * and plus vertical D3.  Mirrored sources negate D2 first.
 */
/*
 * Place the companion at the carrier's position plus signed offsets.
 * @input A5.l carrier record
 * @input D2.w X offset, subtracted from the carrier's X (added when its H flip is set)
 * @input D3.w Y offset
 * @trash A0 D0 D1 D2
 * @effect writes the companion's (+$58) screen position
 * @evidence Observed
 */
LinkedCarrier_PositionCompanionFromOffsets:
    btst  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    beq.opt  LinkedCarrier_WriteCompanionPosition
    eori.w  #0xffff, d2
    addq.w  #0x1, d2
LinkedCarrier_WriteCompanionPosition:
    movea.w  LinkedCarrier_CompanionRecord(a5), a0
    move.w  recScreenX(a5), d0
    move.w  recScreenY(a5), d1
    sub.w  d2, d0
    add.w  d3, d1
    move.w  d0, recScreenX(a0)
    move.w  d1, recScreenY(a0)
    rts
/*
 * On even frames, emits a ScriptedAppearance falling trail eight pixels below
 * the source.  Frame bit 1 alternates its horizontal velocity.
 */
/*
 * On even frames allocate a falling-trail appearance record at the carrier.
 * @input A5.l carrier record
 * @trash A0 D0 D1 D2 D3 D4
 * @effect may allocate one D400 falling-trail appearance record at the carrier's position
 * @evidence Observed
 */
LinkedCarrier_SpawnScriptedAppearanceFallingTrailOnEvenFrame:
    move.w  SceneFrameCounter.w, d0
    btst  #0x0, d0
    bne.opt  LinkedCarrier_TrailSpawnSkipped
    andi.w  #0x2, d0
    bne.opt  LinkedCarrier_TrailVelocityPositive
    move.l  #0xffff4000, d1
    bra.opt  LinkedCarrier_PrepareTrailSpawn
LinkedCarrier_TrailVelocityPositive:
    move.l  #0xc000, d1
LinkedCarrier_PrepareTrailSpawn:
    moveq  #0, d2
    move.w  #0x8, d3
    move.l  #AppearanceScript_SmokePuffPal3Large, d4
    jsr  FindFreeRecord_D400.l
    bne.opt  LinkedCarrier_TrailSpawnSkipped
    move.w  #ObjectSelector_ScriptedAppearance, recType(a0)
    move.l  d4, LinkedCarrier_TrailAnimationScript(a0)
    move.l  d1, recMotionX(a0)
    move.w  d2, recMotionY(a0)
    move.w  recScreenX(a5), recScreenX(a0)
    add.w  recScreenY(a5), d3
    move.w  d3, recScreenY(a0)
LinkedCarrier_TrailSpawnSkipped:
    rts
/*
 * On even frames, spawn a FlyingBattleshipAuxiliaryCollisionEffect record at the
 * linked companion and give it
 * a random trig-table velocity plus an $18-frame lifetime.
 */
WallReboundSpinDefeat_SpawnCompanionCollisionEffectsOnEvenFrame:
    btst  #SceneFrame_ParityBit, SceneFrameCounter_LowByte.w
    bne.opt  WallReboundSpinDefeat_ChildEmissionSkipped
    jsr  FindFreeRecord_D400.l
    bne.opt  WallReboundSpinDefeat_ChildEmissionSkipped
    move.w  #ObjectSelector_FlyingBattleshipAuxiliaryCollisionEffect, recType(a0)
    movea.w  LinkedCarrier_CompanionRecord(a5), a1
    move.w  recScreenX(a1), recScreenX(a0)
    move.w  recScreenY(a1), recScreenY(a0)
    move.w  RandomState.w, d0
    andi.w  #0x3e, d0
    addi.w  #0x64, d0
    movea.l  #SineTable, a1
    movea.l  #CosineTable, a2
    move.w  (a1, d0.w), d1
    move.w  (a2, d0.w), d2
    ext.l  d1
    ext.l  d2
    asl.l  #0x4, d1
    asl.l  #0x4, d2
    move.l  d1, recMotionY(a0)
    move.l  d2, recMotionX(a0)
    move.w  #0x18, FlyingBattleshipAuxiliaryCollisionEffect_ImpactLifetime(a0)
WallReboundSpinDefeat_ChildEmissionSkipped:
    rts
ChaseAimCarrier_HandleDefeat:
    move.l  #0x240, d0 /* 240 pts (BCD) */
    jsr  AwardScore.l
    movea.w  LinkedCarrier_CompanionRecord(a5), a0
    move.w  SceneFrameCounter.w, d0
    andi.w  #0x3, d0
    cmpi.w  #0x2, d0
    bmi.opt  ChaseAimCarrier_DefeatInitializeMeleeGrabEnemy
    cmpi.w  #0x2, d0
    beq.opt  ChaseAimCarrier_DefeatHideLinkedRecord
    move.w  #ObjectSelector_OrbitingChildEmitter, recType(a0)
    move.w  #ObjectSelector_RadialBurstEmitter, recType(a5)
    move.w  #0x0, ChaseAimCarrier_LifecyclePhase(a5)
    move.b  #CollisionMembership_None, recCollisionMembership(a5)
    rts
ChaseAimCarrier_DefeatHideLinkedRecord:
    move.w  #RecControl_Retire, recRenderState(a0)
    move.w  #ObjectSelector_BouncingChildBurstEmitter, recType(a5)
    move.w  #0x0, ChaseAimCarrier_LifecyclePhase(a5)
    rts
ChaseAimCarrier_DefeatInitializeMeleeGrabEnemy:
    move.w  #ObjectSelector_PairedRadialEmitter, recType(a0)
    move.w  #0x60, PairedRadialEmitter_AnglePhase(a0)
    move.w  #0x4, PairedRadialEmitter_LastChildIndex(a0)
    move.w  #0xc, PairedRadialEmitter_AngleStep(a0)
    move.w  #ObjectSelector_MeleeGrabEnemy, recType(a5)
    move.w  #0x0, ChaseAimCarrier_LifecyclePhase(a5)
    moveq  #0, d0
    move.l  d0, Mge_TimerOrFrameOrCol(a5)
    move.l  d0, Mge_PhaseTimerOrVelAcc(a5)
    move.l  d0, MeleeGrabEnemy_ActionCounter(a5)
    move.l  d0, MeleeGrabEnemy_RangeBias(a5)
    move.l  d0, MeleeGrabEnemy_LinkedRecord(a5)
    move.l  d0, MeleeGrabEnemy_AggressionBudget(a5)
    move.w  #0x28, MeleeGrabEnemy_VariantOrReactionRow(a5)
    jsr  MeleeGrabEnemy_Initialize.l
    rts
/*
 * Every sixteen frames, mirror both the controller and linked record according
 * to whether controller X is below $120.
 */
LinkedCarrier_UpdateHorizontalMirrorFromX:
    move.w  SceneFrameCounter.w, d0
    andi.w  #0xf, d0
    bne.opt  LinkedCarrier_MirrorUpdateNotDue
    movea.w  LinkedCarrier_CompanionRecord(a5), a0
    cmpi.w  #0x120, recScreenX(a5)
    bmi.opt  LinkedCarrier_ClearHorizontalMirrorBits
    ori.w  #VDP_TileHFlip, recTileAttributes(a5)
    ori.w  #VDP_TileHFlip, recTileAttributes(a0)
    rts
LinkedCarrier_ClearHorizontalMirrorBits:
    andi.w  #VDP_TileHFlipClearMask, recTileAttributes(a5)
    andi.w  #VDP_TileHFlipClearMask, recTileAttributes(a0)
LinkedCarrier_MirrorUpdateNotDue:
    rts
/*
 * Every sixteen ticks of field +$50, choose a new target X in $A0..$19F and
 * reset target Y to $C0.
 */
ChaseAimCarrier_RefreshRandomTargetEverySixteenTicks:
    move.w  ChaseAimCarrier_TargetRefreshTimer(a5), d0
    andi.w  #0xf, d0
    bne.opt  ChaseAimCarrier_TargetRefreshNotDue
    jsr  Random_Next.l
    move.b  RandomState.w, d0
    andi.w  #0xff, d0
    addi.w  #0xa0, d0
    move.w  d0, ChaseAimCarrier_TargetX(a5)
    move.w  #0xc0, ChaseAimCarrier_TargetY(a5)
ChaseAimCarrier_TargetRefreshNotDue:
    rts
/*
 * Derive velocity from angle +$56, then rotate that angle by eight units toward
 * the family target point in fields +$48/+4A.  Both $01C0 and $02C0 use this
 * shared target/velocity routine.
 */
ChaseAimCarrier_SteerTowardTarget:
    movea.l  #SineTable, a0
    movea.l  #CosineTable, a1
    move.w  ChaseAimCarrier_SteeringAngle(a5), d0
    move.w  (a0, d0.w), d1
    move.w  (a1, d0.w), d2
    ext.l  d1
    ext.l  d2
    asl.l  #0x3, d1
    asl.l  #0x4, d2
    move.l  d1, recMotionY(a5)
    move.l  d2, recMotionX(a5)
    move.w  ChaseAimCarrier_TargetX(a5), d0
    move.w  ChaseAimCarrier_TargetY(a5), d1
    sub.w  recScreenX(a5), d0
    sub.w  recScreenY(a5), d1
    jsr  Angle_FromDeltaXY.l
    move.w  #0x8, d0
    asr.w  #0x7, d2
    andi.w  #0x1fe, d2
    sub.w  ChaseAimCarrier_SteeringAngle(a5), d2
    bmi.opt  ChaseAimCarrier_CheckSteeringWraparound
    cmpi.w  #0x100, d2
    bpl.opt  ChaseAimCarrier_RetreatSteeringAngle
ChaseAimCarrier_AdvanceSteeringAngle:
    add.w  d0, ChaseAimCarrier_SteeringAngle(a5)
    andi.w  #TrigWave_OffsetMask, ChaseAimCarrier_SteeringAngle(a5)
    rts
ChaseAimCarrier_CheckSteeringWraparound:
    cmpi.w  #0xff00, d2
    bmi.opt  ChaseAimCarrier_AdvanceSteeringAngle
ChaseAimCarrier_RetreatSteeringAngle:
    sub.w  d0, ChaseAimCarrier_SteeringAngle(a5)
    andi.w  #TrigWave_OffsetMask, ChaseAimCarrier_SteeringAngle(a5)
    rts
/*
 * Selects the player assigned by this record's pool address, installs the
 * family-specific aiming tables, and fires type $0091 only when the
 * rank-dependent mask and countdown permit it; otherwise it only updates facing.
 */
ChaseAimCarrier_AimAtAssignedPlayerAndMaybeFire:
    jsr  PickTargetPlayerByRecordAddress.l
    movea.l  #TargetingLaunchSupport_AlternateDirectionPoses, a1
    movea.l  #TargetingLaunchSupport_AlternateMuzzleOffsets, a2
    movea.l  #ChaseAimCarrier_DifficultyAimMasks, a3
    move.w  RunningRank.w, d0
    move.w  (a3, d0.w), d0
    and.w  ChaseAim_TimerOrMask(a5), d0
    bne.opt  ChaseAimCarrier_SuppressFireAndFaceTarget
    move.w  #ObjectSelector_BouncingOrbAttack|1, d7
    jmp  TargetingLaunchSupport_AimAndPlaceAtMuzzle.l
ChaseAimCarrier_SuppressFireAndFaceTarget:
    jmp  TargetingLaunchSupport_FaceTarget.l

/*
 * AND-ed with the range bias $54; nonzero keeps the coarse aim.
 */
ChaseAimCarrier_DifficultyAimMasks:
    .2byte  0x003F
    .2byte  0x003F
    .2byte  0x001F
    .2byte  0x000F
    .2byte  0x000F
    .2byte  0x0007
    .2byte  0x0007
    .2byte  0x0007

/*
 * Face the player assigned by this record's pool address without firing.
 */
ChaseAimCarrier_FaceAssignedPlayer:
    jsr  PickTargetPlayerByRecordAddress.l
    movea.l  #TargetingLaunchSupport_AlternateDirectionPoses, a1
    movea.l  #TargetingLaunchSupport_AlternateMuzzleOffsets, a2
    moveq  #1, d7
    jmp  TargetingLaunchSupport_FaceTarget.l
/*
 * Converge horizontal velocity toward zero while alternating vertical
 * acceleration between approximately -$20000 and +$24000.
 */
ChaseAimCarrier_UpdateOscillatingVelocity:
    btst  #0x7, recMotionX(a5)
    bne.opt  ChaseAimCarrier_ApproachZeroFromNegativeHorizontalVelocity
    cmpi.l  #0x1000, recMotionX(a5)
    bmi.opt  ChaseAimCarrier_ClampHorizontalVelocityToZero
    subi.l  #0x2000, recMotionX(a5)
    bra.opt  ChaseAimCarrier_UpdateVerticalVelocityPhase
ChaseAimCarrier_ApproachZeroFromNegativeHorizontalVelocity:
    cmpi.l  #-0x1000, recMotionX(a5)
    bpl.opt  ChaseAimCarrier_ClampHorizontalVelocityToZero
    addi.l  #0x2000, recMotionX(a5)
ChaseAimCarrier_UpdateVerticalVelocityPhase:
    move.w  ChaseAimCarrier_VelocityPhase(a5), d0
    bne.opt  ChaseAimCarrier_AdvancePositiveVerticalVelocity
    addi.l  #-0x4000, recMotionY(a5)
    cmpi.l  #-0x20000, recMotionY(a5)
    bpl.opt  ChaseAimCarrier_ReturnAfterVelocityPhaseUpdate
    move.w  #0x2, ChaseAimCarrier_VelocityPhase(a5)
    rts
ChaseAimCarrier_AdvancePositiveVerticalVelocity:
    addi.l  #0x4000, recMotionY(a5)
    cmpi.l  #0x24000, recMotionY(a5)
    bmi.opt  ChaseAimCarrier_ReturnAfterVelocityPhaseUpdate
    move.w  #0x0, ChaseAimCarrier_VelocityPhase(a5)
ChaseAimCarrier_ReturnAfterVelocityPhaseUpdate:
    rts
ChaseAimCarrier_ClampHorizontalVelocityToZero:
    move.l  #0x0, recMotionX(a5)
    bra.opt  ChaseAimCarrier_UpdateVerticalVelocityPhase
/*
 * Queue sound command $AF once every eight frames.
 */
LinkedCarrier_QueueSoundAFEveryEightFrames:
    move.w  SceneFrameCounter.w, d0
    andi.w  #0x7, d0
    bne.opt  LinkedCarrier_SoundFrameGateReturn
    move.b  #Sfx_CarrierLoop, d0
    jmp  SoundCommandQueue_Enqueue.l
LinkedCarrier_SoundFrameGateReturn:
    rts
/*
 * Select target X from the four-entry table using random bits 1-2.  The
 * resulting X is consumed by the shared target-steering routine in phase $08.
 */
WallReboundSpinDefeat_SelectRandomTargetX:
    move.w  RandomState.w, d0
    andi.w  #0x6, d0
    movea.l  #WallReboundSpinDefeat_TargetXByRandomBits, a0
    move.w  (a0, d0.w), WallReboundSpinDefeat_ChaseTargetX(a5)
    rts

/*
 * Candidate target-X coordinates for the wall-rebound/spin chase phase.
 */
WallReboundSpinDefeat_TargetXByRandomBits:
    .2byte  0x0160
    .2byte  0x0140
    .2byte  0x0100
    .2byte  0x00E0
