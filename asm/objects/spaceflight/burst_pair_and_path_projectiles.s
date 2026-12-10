/* MODULE OWNERSHIP */
/* @module burst_pair_and_path_projectiles $049F52 $04A510 */
/* @region m68k_code burst_pair_scheduler_update $049F52 $049F5C */
/* @region pointer_table burst_pair_scheduler_burst_sequence_phase_table $049F5C $049F74 */
/* @region m68k_code burst_pair_scheduler_burst_sequence_phases $049F74 $04A0C4 */
/* @region pointer_table burst_path_projectile_path_phase_table $04A0C4 $04A148 */
/* @region m68k_code burst_path_projectile_entry_and_path_phases $04A148 $04A2DC */
/* @region structured_data burst_path_projectile_rotation_spawn_mask_by_rank $04A2DC $04A2EC */
/* @region m68k_code burst_path_projectile_sweep_phases $04A2EC $04A4B6 */
/* @region structured_data burst_path_projectile_wander_timer_by_difficulty $04A4B6 $04A4BE */
/* @region m68k_code burst_path_projectile_wander_phases $04A4BE $04A510 */
/* @external AwardScore $0035D6 */
/* @external FindFreeRecord_CE00 $055F6A */
/* @external FindFreeRecord_D400 $055FC0 */
/* @external OrbitingBank_ConvertToDefeatAppearance $04BBCC */
/* @external OrbitingBank_PlayDefeatSoundAndSpawnExpertShot $04BBBE */
/* @external RadialProjectile_SpawnAimedAtPlayer $04C2B8 */
/* @external OrbitingInitializer_Record0C $04C5BE */
/* @external OrbitingInitializer_Apply $04C4AC */
/* @external SineTable $02977C */
/* @external CosineTable $0297FC */
/* @external Random_Next $003630 */
/* END MODULE OWNERSHIP */
/*
 * The $04C0 scheduler allocates $04C4 path projectiles.
 * It writes the child's initial path phase to record word $06; phase $00
 * copies that word to $04 and installs the contact/display descriptor. Lane
 * setup starts on the next update. All trajectory phases share local motion,
 * resident two-frame graphics and in-place defeat; no proper artwork name is
 * established. The fixed extended scheduler also supplies the sweep target.
 */

    .section .rom.burst_pair_and_path_projectiles,"ax",@progbits

    .global BurstPairScheduler_Update
    .global BurstPathProjectile_Update

    .extern AwardScore
    .extern FindFreeRecord_CE00
    .extern FindFreeRecord_D400
    .extern OrbitingBank_ConvertToDefeatAppearance
    .extern OrbitingBank_PlayDefeatSoundAndSpawnExpertShot
    .extern RadialProjectile_SpawnAimedAtPlayer
    .extern OrbitingInitializer_Record0C
    .extern OrbitingInitializer_Apply
    .extern Random_Next
    .extern SineTable
    .extern CosineTable

    .include "../../gnu/game_ram.inc"
    .include "../../gnu/objects/record_fields.inc"
    .include "../../gnu/objects/selectors.inc"
    .include "../../gnu/objects/orbiting_initializer.inc"
    .include "../../gnu/objects/render_fields.inc"
    .include "../../gnu/objects/collision_fields.inc"
    .include "../../gnu/objects/scene_projectile_fields.inc"
    .include "../../gnu/hardware/vdp.inc"

/* @input A5.l $04C0 scheduler; scene-event constructor puts the requested
 *        sequence phase ($04/$08/$0C/$10/$14) in record +$06
 * @effect phase $00 installs the sequence at +$04, then timed bursts allocate
 *         $04C4 children from CE00 or D400; completion marks this record
 *         for retirement with recRenderState=$1000
 * @note first attempt is the update after initialization. Seeds 8/12/10/15
 *       give pair intervals 9/13/11/16; budgets are 4/5/5/80 pairs. Final
 *       phase permits 1536 updates and 47 attempts at 33-update intervals.
 *       Each failed attempt still spends its pair/lifetime; no retry/rollback.
 *       No vitality/contact gate or local position/cull work; retained render
 *       flags still reach scheduler policy. CCR is a timer/count comparison
 *       or retirement MOVE, never allocation status. No queue/hardware output.
 * @trash A0 D0 D6
 * @preserve A5
 */
BurstPairScheduler_Update:
    movea.w  BurstPairScheduler_BurstSequencePhase(a5), a0
    movea.l  BurstPairScheduler_BurstSequencePhaseTable(pc, a0.w), a0
    jmp  (a0)

BurstPairScheduler_BurstSequencePhaseTable:
    .4byte  BurstPairScheduler_InitializeSpawnSchedule /* phase $00 */
    .4byte  BurstPairScheduler_SpawnShortBurstPairs /* phase $04 */
    .4byte  BurstPairScheduler_SpawnMediumBurstPairs /* phase $08 */
    .4byte  BurstPairScheduler_SpawnLongBurstPairs /* phase $0C */
    .4byte  BurstPairScheduler_SpawnExtendedBurstPairs /* phase $10 */
    .4byte  BurstPairScheduler_SpawnFinalSequence /* phase $14 */

BurstPairScheduler_InitializeSpawnSchedule:
    move.w  BurstPairScheduler_InitialLifecyclePhase(a5), BurstPairScheduler_BurstSequencePhase(a5)
    clr.w  BurstPairScheduler_BurstTimer(a5)
    clr.w  BurstPairScheduler_PairAttempts(a5)
    clr.w  BurstPairScheduler_ExtendedBurstOffset(a5)
    rts
BurstPairScheduler_SpawnShortBurstPairs:
    subq.w  #0x1, BurstPairScheduler_BurstTimer(a5)
    bpl.opt  BurstPairScheduler_ReturnWhileShortBurstTimerActive
    move.w  #0x8, BurstPairScheduler_BurstTimer(a5)
    moveq  #4, d6
    bsr.w  SpawnBurstPathProjectileFromCE00
    moveq  #28, d6
    bsr.w  SpawnBurstPathProjectileFromCE00
    addq.w  #0x1, BurstPairScheduler_PairAttempts(a5)
    cmpi.w  #0x4, BurstPairScheduler_PairAttempts(a5)
    bpl.w  BurstPathLifecycle_RetireAfterCompletion
BurstPairScheduler_ReturnWhileShortBurstTimerActive:
    rts
BurstPairScheduler_SpawnMediumBurstPairs:
    subq.w  #0x1, BurstPairScheduler_BurstTimer(a5)
    bpl.opt  BurstPairScheduler_ReturnWhileMediumBurstTimerActive
    move.w  #0xc, BurstPairScheduler_BurstTimer(a5)
    moveq  #52, d6
    bsr.w  SpawnBurstPathProjectileFromCE00
    moveq  #68, d6
    bsr.opt  SpawnBurstPathProjectileFromCE00
    addq.w  #0x1, BurstPairScheduler_PairAttempts(a5)
    cmpi.w  #0x5, BurstPairScheduler_PairAttempts(a5)
    bpl.w  BurstPathLifecycle_RetireAfterCompletion
BurstPairScheduler_ReturnWhileMediumBurstTimerActive:
    rts
BurstPairScheduler_SpawnLongBurstPairs:
    subq.w  #0x1, BurstPairScheduler_BurstTimer(a5)
    bpl.opt  BurstPairScheduler_ReturnWhileLongBurstTimerActive
    move.w  #0xa, BurstPairScheduler_BurstTimer(a5)
    moveq  #84, d6
    bsr.opt  SpawnBurstPathProjectileFromCE00
    moveq  #92, d6
    bsr.opt  SpawnBurstPathProjectileFromCE00
    addq.w  #0x1, BurstPairScheduler_PairAttempts(a5)
    cmpi.w  #0x5, BurstPairScheduler_PairAttempts(a5)
    bpl.w  BurstPathLifecycle_RetireAfterCompletion
BurstPairScheduler_ReturnWhileLongBurstTimerActive:
    rts
BurstPairScheduler_SpawnExtendedBurstPairs:
    subq.w  #0x1, BurstPairScheduler_BurstTimer(a5)
    bpl.opt  BurstPairScheduler_ReturnWhileExtendedBurstTimerActive
    subq.w  #0x4, BurstPairScheduler_ExtendedBurstOffset(a5)
    move.w  #0xf, BurstPairScheduler_BurstTimer(a5)
    moveq  #100, d6
    bsr.opt  SpawnBurstPathProjectileFromD400
    moveq  #108, d6
    bsr.opt  SpawnBurstPathProjectileFromD400
    addq.w  #0x1, BurstPairScheduler_PairAttempts(a5)
    cmpi.w  #0x50, BurstPairScheduler_PairAttempts(a5)
    bpl.w  BurstPathLifecycle_RetireAfterCompletion
BurstPairScheduler_ReturnWhileExtendedBurstTimerActive:
    rts
BurstPairScheduler_SpawnFinalSequence:
    subq.w  #0x1, BurstPairScheduler_BurstTimer(a5)
    bpl.opt  BurstPairScheduler_AdvanceFinalSequenceIndex
    move.w  #0x20, BurstPairScheduler_BurstTimer(a5)
    moveq  #116, d6
    bsr.opt  SpawnBurstPathProjectileFromCE00
BurstPairScheduler_AdvanceFinalSequenceIndex:
    addq.w  #0x1, BurstPairScheduler_FinalLifetimeUpdates(a5)
    cmpi.w  #0x600, BurstPairScheduler_FinalLifetimeUpdates(a5)
    bpl.w  BurstPathLifecycle_RetireAfterCompletion
    rts
/* 04C0 child handoff shared by the CE00 and D400 allocators: each successful
 * allocation stamps selector $04C4 and passes d6 through child +$06.
 * BurstPathProjectile_InitializeFromSpawnPhase copies
 * BurstPathProjectile_InitialLifecyclePhase into the child's path phase
 * for next-update lane setup; pool exhaustion returns without writing a child.
 * Other fields, including phase/status/vitality/fractions, are not cleared.
 */
SpawnBurstPathProjectileFromCE00:
    jsr  FindFreeRecord_CE00.l
    bne.opt  BurstPairScheduler_ReturnAfterCE00ChildAllocationFailure
    move.w  #ObjectSelector_BurstPathProjectile, recType(a0)
    move.w  d6, BurstPathProjectile_InitialLifecyclePhase(a0)
BurstPairScheduler_ReturnAfterCE00ChildAllocationFailure:
    rts
SpawnBurstPathProjectileFromD400:
    jsr  FindFreeRecord_D400.l
    bne.opt  BurstPairScheduler_ReturnAfterD400ChildAllocationFailure
    move.w  #ObjectSelector_BurstPathProjectile, recType(a0)
    move.w  d6, BurstPathProjectile_InitialLifecyclePhase(a0)
BurstPairScheduler_ReturnAfterD400ChildAllocationFailure:
    rts
/* @input A5.l $04C4 child; creator puts its entry path phase in record +$06
 * @effect phase $00 copies that phase to +$04 and installs descriptor 0C;
 *         later phases own movement, optional aimed children, and retirement
 * @note collision bit 4 preempts vitality and phase-zero initialization, skips
 *       score/sound/Expert shot, and converts immediately. Negative vitality
 *       awards BCD 85 then queues DD, attempts the Expert shot and converts.
 *       Conversion keeps full motion/fractions/render and contact status/policy.
 *       No generic arena cull: each path owns its gates, comparing subtraction
 *       N rather than signed N xor V. Live difficulty is 0/2/4/6, rank 0..$E
 *       even; phase is an unchecked four-byte offset in $00..$80. Normal path
 *       animates before dispatch. No tile/DMA upload. CCR is path-dependent.
 * @trash A0 A1 A2 D0 D1 D2 D4 D5 D6 D7
 * @preserve A5
 */
BurstPathProjectile_Update:
    btst  #CollisionStatus_Damage3TargetBit, recCollisionStatus(a5)
    bne.opt  BurstPathProjectile_ConvertCollisionDefeat
    tst.w  recVitality(a5)
    bpl.opt  BurstPathProjectile_DispatchNormalUpdate
    moveq  #85, d0 /* 55 pts (BCD: 0x55) */
    jsr  AwardScore.l
    bra.w  OrbitingBank_PlayDefeatSoundAndSpawnExpertShot
BurstPathProjectile_ConvertCollisionDefeat:
    bra.w  OrbitingBank_ConvertToDefeatAppearance
BurstPathProjectile_DispatchNormalUpdate:
    bsr.w  BurstPathProjectile_UpdateTwoFrameAnimation
    movea.l  #SineTable, a1
    movea.l  #CosineTable, a2
    move.w  DifficultySetting.w, d5
    move.w  RunningRank.w, d6
    movea.w  BurstPathProjectile_PathPhase(a5), a0
    movea.l  BurstPathProjectile_PathPhaseTable(pc, a0.w), a0
    jmp  (a0)

BurstPathProjectile_PathPhaseTable:
    .4byte  BurstPathProjectile_InitializeFromSpawnPhase /* phase $00 */
    .4byte  BurstPathProjectile_SetUpperEntryLane /* phase $04 */
    .4byte  BurstPathProjectile_MoveToUpperTurn /* phase $08 */
    .4byte  BurstPathProjectile_RotateTowardLowerArc /* phase $0C */
    .4byte  BurstPathProjectile_MoveToCenterline /* phase $10 */
    .4byte  BurstPathProjectile_RotateTowardCenter /* phase $14 */
    .4byte  BurstPathProjectile_MoveLeftUntilExit /* phase $18 */
    .4byte  BurstPathProjectile_SetLowerEntryLane /* phase $1C */
    .4byte  BurstPathProjectile_MoveToUpperTurn /* phase $20 */
    .4byte  BurstPathProjectile_RotateTowardUpperArc /* phase $24 */
    .4byte  BurstPathProjectile_MoveBackToCenterline /* phase $28 */
    .4byte  BurstPathProjectile_RotateTowardCenterFromUpper /* phase $2C */
    .4byte  BurstPathProjectile_MoveLeftUntilExit /* phase $30 */
    .4byte  BurstPathProjectile_SetSecondEntryLane /* phase $34 */
    .4byte  BurstPathProjectile_MoveToRightTurn /* phase $38 */
    .4byte  BurstPathProjectile_RotateAndMaybeSpawn /* phase $3C */
    .4byte  BurstPathProjectile_MoveRightUntilExit /* phase $40 */
    .4byte  BurstPathProjectile_SetLowerEntryLaneFromUpper /* phase $44 */
    .4byte  BurstPathProjectile_MoveToRightTurn /* phase $48 */
    .4byte  BurstPathProjectile_RotateAndMaybeSpawnReverse /* phase $4C */
    .4byte  BurstPathProjectile_MoveRightUntilExit /* phase $50 */
    .4byte  BurstPathProjectile_SetThirdEntryLane /* phase $54 */
    .4byte  BurstPathProjectile_RotateLeftWhileMoving /* phase $58 */
    .4byte  BurstPathProjectile_SetThirdEntryLane /* phase $5C */
    .4byte  BurstPathProjectile_RotateRightWhileMoving /* phase $60 */
    .4byte  BurstPathProjectile_SetUpperSweepTarget /* phase $64 */
    .4byte  BurstPathProjectile_AdvanceUpperSweep /* phase $68 */
    .4byte  BurstPathProjectile_SetLowerSweepTarget /* phase $6C */
    .4byte  BurstPathProjectile_AdvanceLowerSweep /* phase $70 */
    .4byte  BurstPathProjectile_InitializeWanderer /* phase $74 */
    .4byte  BurstPathProjectile_SteerWandererByAltitude /* phase $78 */
    .4byte  BurstPathProjectile_SpawnAimedChildAfterDelay /* phase $7C */
    .4byte  BurstPathProjectile_SteerWandererWithinBounds /* phase $80 */

BurstPathProjectile_InitializeFromSpawnPhase:
    /* Clear integers only; retain both fractional words and full velocities.
     * Descriptor 0C disables engine motion and supplies 4x4 E300, vitality 1,
     * membership $30 and damage 4. The selected entry runs next update. */
    move.w  BurstPathProjectile_InitialLifecyclePhase(a5), BurstPathProjectile_PathPhase(a5)
    clr.w  recScreenX(a5)
    clr.w  recScreenY(a5)
    movea.l  #OrbitingInitializer_Record0C, a0
    moveq  #OrbitingInitStage_WithDamage, d7
    bra.w  OrbitingInitializer_Apply
BurstPathProjectile_SetUpperEntryLane:
    addq.w  #0x4, BurstPathProjectile_PathPhase(a5)
    move.w  #0xb8, recScreenY(a5)
    move.w  #0x1c0, recScreenX(a5)
    move.w  #0x100, BurstPathProjectile_HeadingAngle(a5)
    rts
BurstPathProjectile_SetLowerEntryLane:
    addq.w  #0x4, BurstPathProjectile_PathPhase(a5)
    move.w  #0x148, recScreenY(a5)
    move.w  #0x1c0, recScreenX(a5)
    move.w  #0x100, BurstPathProjectile_HeadingAngle(a5)
    rts
BurstPathProjectile_MoveToUpperTurn:
    bsr.w  BurstPathProjectile_IntegrateLookupVelocity
    cmpi.w  #0x15c, recScreenX(a5)
    bpl.opt  BurstPathProjectile_ReturnWhileApproachingUpperTurn
    addq.w  #0x4, BurstPathProjectile_PathPhase(a5)
    tst.w  d5
    bne.w  RadialProjectile_SpawnAimedAtPlayer
BurstPathProjectile_ReturnWhileApproachingUpperTurn:
    rts
BurstPathProjectile_RotateTowardLowerArc:
    /* Arc states integrate the old angle before turning by eight. A leftward
     * $100 entry reaches $80/$180 after sixteen updates. Normal/Hard/Expert
     * shoot at the entry turn; only Hard/Expert also shoot at center alignment. */
    bsr.w  BurstPathProjectile_IntegrateLookupVelocity
    subq.w  #0x8, BurstPathProjectile_HeadingAngle(a5)
    andi.w  #0x1f8, BurstPathProjectile_HeadingAngle(a5)
    cmpi.w  #0x80, BurstPathProjectile_HeadingAngle(a5)
    bne.opt  BurstPathProjectile_ReturnWhileLowerArcRotationActive
    addq.w  #0x4, BurstPathProjectile_PathPhase(a5)
BurstPathProjectile_ReturnWhileLowerArcRotationActive:
    rts
BurstPathProjectile_RotateTowardUpperArc:
    bsr.w  BurstPathProjectile_IntegrateLookupVelocity
    addq.w  #0x8, BurstPathProjectile_HeadingAngle(a5)
    andi.w  #0x1f8, BurstPathProjectile_HeadingAngle(a5)
    cmpi.w  #0x180, BurstPathProjectile_HeadingAngle(a5)
    bne.opt  BurstPathProjectile_ReturnWhileUpperArcRotationActive
    addq.w  #0x4, BurstPathProjectile_PathPhase(a5)
BurstPathProjectile_ReturnWhileUpperArcRotationActive:
    rts
BurstPathProjectile_MoveToCenterline:
    bsr.w  BurstPathProjectile_IntegrateLookupVelocity
    cmpi.w  #0x100, recScreenY(a5)
    bmi.opt  BurstPathProjectile_ReturnWhileCenterlineApproachActive
    addq.w  #0x4, BurstPathProjectile_PathPhase(a5)
BurstPathProjectile_ReturnWhileCenterlineApproachActive:
    rts
BurstPathProjectile_MoveBackToCenterline:
    bsr.w  BurstPathProjectile_IntegrateLookupVelocity
    cmpi.w  #0x100, recScreenY(a5)
    bpl.opt  BurstPathProjectile_ReturnWhileReverseCenterlineApproachActive
    addq.w  #0x4, BurstPathProjectile_PathPhase(a5)
BurstPathProjectile_ReturnWhileReverseCenterlineApproachActive:
    rts
BurstPathProjectile_RotateTowardCenter:
    bsr.w  BurstPathProjectile_IntegrateLookupVelocity
    addq.w  #0x8, BurstPathProjectile_HeadingAngle(a5)
    andi.w  #0x1f8, BurstPathProjectile_HeadingAngle(a5)
    cmpi.w  #0x100, BurstPathProjectile_HeadingAngle(a5)
    bne.opt  BurstPathProjectile_ReturnAfterCenterRotation
BurstPathProjectile_AdvanceAfterCenterAlignment:
    addq.w  #0x4, BurstPathProjectile_PathPhase(a5)
    cmpi.w  #0x4, d5
    bpl.w  RadialProjectile_SpawnAimedAtPlayer
BurstPathProjectile_ReturnAfterCenterRotation:
    rts
BurstPathProjectile_RotateTowardCenterFromUpper:
    bsr.w  BurstPathProjectile_IntegrateLookupVelocity
    subq.w  #0x8, BurstPathProjectile_HeadingAngle(a5)
    andi.w  #0x1f8, BurstPathProjectile_HeadingAngle(a5)
    cmpi.w  #0x100, BurstPathProjectile_HeadingAngle(a5)
    beq.opt  BurstPathProjectile_AdvanceAfterCenterAlignment
    rts
BurstPathProjectile_MoveLeftUntilExit:
    bsr.w  BurstPathProjectile_IntegrateLookupVelocity
    cmpi.w  #0x78, recScreenX(a5)
    bpl.opt  BurstPathProjectile_ReturnWhileMovingLeft
    move.w  #RecControl_Retire, recRenderState(a5)
BurstPathProjectile_ReturnWhileMovingLeft:
    rts
BurstPathProjectile_SetSecondEntryLane:
    addq.w  #0x4, BurstPathProjectile_PathPhase(a5)
    move.w  #0x1c0, recScreenX(a5)
    move.w  #0xe8, recScreenY(a5)
    move.w  #0x100, BurstPathProjectile_HeadingAngle(a5)
    rts
BurstPathProjectile_SetLowerEntryLaneFromUpper:
    addq.w  #0x4, BurstPathProjectile_PathPhase(a5)
    move.w  #0x1c0, recScreenX(a5)
    move.w  #0x118, recScreenY(a5)
    move.w  #0x100, BurstPathProjectile_HeadingAngle(a5)
    rts
BurstPathProjectile_MoveToRightTurn:
    bsr.w  BurstPathProjectile_IntegrateLookupVelocity
    cmpi.w  #0x140, recScreenX(a5)
    bpl.opt  BurstPathProjectile_ReturnWhileApproachingRightTurn
    addq.w  #0x4, BurstPathProjectile_PathPhase(a5)
BurstPathProjectile_ReturnWhileApproachingRightTurn:
    rts
BurstPathProjectile_RotateAndMaybeSpawn:
    bsr.w  BurstPathProjectile_IntegrateLookupVelocity
    subq.w  #0x8, BurstPathProjectile_HeadingAngle(a5)
    andi.w  #0x1f8, BurstPathProjectile_HeadingAngle(a5)
    bne.opt  BurstPathProjectile_CheckRankedSpawnDuringRotation
    addq.w  #0x4, BurstPathProjectile_PathPhase(a5)
    rts
BurstPathProjectile_CheckRankedSpawnDuringRotation:
    movea.l  #BurstPathProjectile_RotationSpawnMaskByRank, a0
    move.w  RunningRank.w, d0
    move.w  (a0, d0.w), d1
    move.w  SceneFrameCounter.w, d0
    and.w  d1, d0
    beq.w  RadialProjectile_SpawnAimedAtPlayer
    rts

/*
 * Live even RunningRank offset $00..$0E selects scene-frame cadence
 * 256/256/128/128/64/16/8/8. Alignment at angle zero advances without shooting.
 */
BurstPathProjectile_RotationSpawnMaskByRank:
    .2byte  0x00FF,0x00FF,0x007F,0x007F,0x003F,0x000F,0x0007,0x0007

BurstPathProjectile_RotateAndMaybeSpawnReverse:
    bsr.w  BurstPathProjectile_IntegrateLookupVelocity
    addq.w  #0x8, BurstPathProjectile_HeadingAngle(a5)
    andi.w  #0x1f8, BurstPathProjectile_HeadingAngle(a5)
    bne.opt  BurstPathProjectile_CheckRankedSpawnDuringRotation
    addq.w  #0x4, BurstPathProjectile_PathPhase(a5)
    rts
BurstPathProjectile_MoveRightUntilExit:
    bsr.w  BurstPathProjectile_IntegrateLookupVelocity
    cmpi.w  #0x1c8, recScreenX(a5)
    bmi.opt  BurstPathProjectile_ReturnWhileMovingRight
    move.w  #RecControl_Retire, recRenderState(a5)
BurstPathProjectile_ReturnWhileMovingRight:
    rts
BurstPathProjectile_SetThirdEntryLane:
    addq.w  #0x4, BurstPathProjectile_PathPhase(a5)
    move.w  #0x100, recScreenY(a5)
    move.w  #0x1c0, recScreenX(a5)
    move.w  #0x100, BurstPathProjectile_HeadingAngle(a5)
    rts
BurstPathProjectile_RotateLeftWhileMoving:
    subq.w  #0x8, BurstPathProjectile_HeadingAngle(a5)
    bra.opt  BurstPathProjectile_AdvanceLeftwardSweep
BurstPathProjectile_RotateRightWhileMoving:
    addq.w  #0x8, BurstPathProjectile_HeadingAngle(a5)
BurstPathProjectile_AdvanceLeftwardSweep:
    /* These loops turn BEFORE integrating, then subtract two integer pixels
     * from X while retaining its fraction. Left-edge cull uses the old X. */
    andi.w  #0x1fe, BurstPathProjectile_HeadingAngle(a5)
    cmpi.w  #0x78, recScreenX(a5)
    bmi.opt  BurstPathLifecycle_RetireAfterCompletion
    bsr.w  BurstPathProjectile_IntegrateLookupVelocity
    subq.w  #0x2, recScreenX(a5)
    rts
BurstPathProjectile_SetUpperSweepTarget:
    move.w  #0xa8, recScreenY(a5)
    bra.opt  BurstPathProjectile_BeginSweepTowardTarget
BurstPathProjectile_SetLowerSweepTarget:
    move.w  #0x14c, recScreenY(a5)
BurstPathProjectile_BeginSweepTowardTarget:
    /* Snapshot fixed DFA0 +$5C at lane setup, without validating its selector.
     * Parent retirement clears that word; replacement can supply another view.
     * Equality at the target still takes a horizontal step, not a vertical one. */
    addq.w  #0x4, BurstPathProjectile_PathPhase(a5)
    move.w  BurstPairScheduler_FixedSweepOffset.w, d0
    addi.w  #0x1f0, d0
    move.w  d0, BurstPathProjectile_SweepTargetX(a5)
    move.w  #0x71, recScreenX(a5)
    rts
BurstPathProjectile_AdvanceUpperSweep:
    /* X +6.25 until past the sampled target, then Y +6.5 to $170;
     * lower path uses Y -6.5 to below $88. Horizontal exit is X >= $1C8.
     * LONG steps carry fractions across the turns; no snap to the target. */
    move.w  BurstPathProjectile_SweepTargetX(a5), d0
    cmp.w  recScreenX(a5), d0
    bpl.opt  BurstPathProjectile_AdvanceSweepHorizontally
    addi.l  #0x68000, recScreenY(a5)
    cmpi.w  #0x170, recScreenY(a5)
    bpl.opt  BurstPathLifecycle_RetireAfterCompletion
    rts
BurstPathProjectile_AdvanceLowerSweep:
    move.w  BurstPathProjectile_SweepTargetX(a5), d0
    cmp.w  recScreenX(a5), d0
    bmi.opt  BurstPathProjectile_AdvanceLowerSweepVertically
BurstPathProjectile_AdvanceSweepHorizontally:
    addi.l  #0x64000, recScreenX(a5)
    cmpi.w  #0x1c8, recScreenX(a5)
    bpl.opt  BurstPathLifecycle_RetireAfterCompletion
    rts
BurstPathProjectile_AdvanceLowerSweepVertically:
    subi.l  #0x68000, recScreenY(a5)
    cmpi.w  #0x88, recScreenY(a5)
    bpl.opt  BurstPathProjectile_ReturnAfterMotionStep
/* Shared lifetime terminal for 04C0 schedules and 04C4 trajectories: phase or
 * arena-bound exits branch here and write $1000 to +$02, retiring the record.
 */
BurstPathLifecycle_RetireAfterCompletion:
    move.w  #RecControl_Retire, recRenderState(a5)
    rts
BurstPathProjectile_UpdateTwoFrameAnimation:
    /* Two 4x4 pages at tile $300/$310, palette 3, hardware priority set.
     * Both fit the shared 6000 preload and later raw-blob installation. */
    btst  #SceneFrame_8FrameToggleBit, SceneFrameCounter_LowByte.w
    bne.opt  BurstPathProjectile_ApplyAlternateAnimationFrame
    move.w  #0x300|VDP_TilePriority|VDP_TilePalette3, recTileAttributes(a5)
    rts
BurstPathProjectile_ApplyAlternateAnimationFrame:
    move.w  #0x310|VDP_TilePriority|VDP_TilePalette3, recTileAttributes(a5)
    rts
BurstPathProjectile_NormalizeHeadingBeforeIntegration:
    andi.w  #0x1fe, BurstPathProjectile_HeadingAngle(a5)
BurstPathProjectile_IntegrateLookupVelocity:
/*
 * A1/A2 are signed Q14 sine/cosine tables; an even byte angle $00..$1FE
 * selects them. Sign-extension then <<4 gives 16.16 speed 4.0, directly
 * integrated into full XY. No velocity field or camera offset is written.
 */
    move.w  BurstPathProjectile_HeadingAngle(a5), d0
    move.w  (a1, d0.w), d1
    move.w  (a2, d0.w), d2
    ext.l  d1
    ext.l  d2
    asl.l  #0x4, d1
    asl.l  #0x4, d2
    add.l  d1, recScreenY(a5)
    add.l  d2, recScreenX(a5)
BurstPathProjectile_ReturnAfterMotionStep:
    rts
BurstPathProjectile_InitializeWanderer:
    /* Samples existing RNG for Y $C0..$13F; no draw on installation. */
    addq.w  #0x4, BurstPathProjectile_PathPhase(a5)
    move.w  #0x14, recVitality(a5)
    move.w  #0x4, recDamage(a5)
    move.w  #0x100, BurstPathProjectile_HeadingAngle(a5)
    move.w  #0x28, BurstPathProjectile_WanderTimer(a5)
    move.w  #0x1c8, recScreenX(a5)
    move.w  RandomState.w, d0
    andi.w  #0x7f, d0
    addi.w  #0xc0, d0
    move.w  d0, recScreenY(a5)
    rts
BurstPathProjectile_SteerWandererByAltitude:
    /* Seed 40 steers/integrates on all 41 calls, including underflow. That
     * call enters $7C and installs the difficulty delay; it does not shoot.
     * Only the mid-altitude band explicitly advances the shared PRNG. */
    subq.w  #0x1, BurstPathProjectile_WanderTimer(a5)
    bpl.opt  BurstPathProjectile_SelectWanderHeadingBand
    addq.w  #0x4, BurstPathProjectile_PathPhase(a5)
    movea.l  #BurstPathProjectile_WanderTimerByDifficulty, a0
    move.w  DifficultySetting.w, d0
    move.w  (a0, d0.w), BurstPathProjectile_WanderTimer(a5)
BurstPathProjectile_SelectWanderHeadingBand:
    cmpi.w  #0xa0, recScreenY(a5)
    bpl.opt  BurstPathProjectile_SteerHeadingForMidAltitude
BurstPathProjectile_SteerHeadingTowardUpperBoundary:
    cmpi.w  #0xc0, BurstPathProjectile_HeadingAngle(a5)
    bmi.w  BurstPathProjectile_NormalizeHeadingBeforeIntegration
    subi.w  #0x10, BurstPathProjectile_HeadingAngle(a5)
    bra.w  BurstPathProjectile_NormalizeHeadingBeforeIntegration
BurstPathProjectile_SteerHeadingForMidAltitude:
    cmpi.w  #0x160, recScreenY(a5)
    bmi.opt  BurstPathProjectile_SteerHeadingFromRandomPolarity
BurstPathProjectile_SteerHeadingTowardLowerBoundary:
    cmpi.w  #0x140, BurstPathProjectile_HeadingAngle(a5)
    bpl.w  BurstPathProjectile_NormalizeHeadingBeforeIntegration
    addi.w  #0x10, BurstPathProjectile_HeadingAngle(a5)
    bra.w  BurstPathProjectile_NormalizeHeadingBeforeIntegration
BurstPathProjectile_SteerHeadingFromRandomPolarity:
    jsr  Random_Next.l
    tst.w  RandomState.w
    bpl.opt  BurstPathProjectile_SteerHeadingTowardLowerBoundary
    bra.opt  BurstPathProjectile_SteerHeadingTowardUpperBoundary

/*
 * Difficulty offsets 0/2/4/6: 41/34/25/21 stationary calls through the single
 * aimed attempt. Failure still advances phase; steering resumes next update.
 */
BurstPathProjectile_WanderTimerByDifficulty:
    .2byte  0x0028,0x0021,0x0018,0x0014

BurstPathProjectile_SpawnAimedChildAfterDelay:
    /* No integration or steering here, even on expiry/failed allocation. */
    subq.w  #0x1, BurstPathProjectile_WanderTimer(a5)
    bpl.w  BurstPathProjectile_ReturnAfterMotionStep
    addq.w  #0x4, BurstPathProjectile_PathPhase(a5)
    bra.w  RadialProjectile_SpawnAimedAtPlayer
BurstPathProjectile_SteerWandererWithinBounds:
    /* Pre-step Y cull [$88,$168), no X cull. Below center turn toward $180;
     * at/above center turn toward $80 in four-index steps before integrating. */
    cmpi.w  #0x100, recScreenY(a5)
    bpl.opt  BurstPathProjectile_SteerWandererLowerHalfBounds
    cmpi.w  #0x88, recScreenY(a5)
    bmi.w  BurstPathLifecycle_RetireAfterCompletion
    cmpi.w  #0x180, BurstPathProjectile_HeadingAngle(a5)
    bpl.w  BurstPathProjectile_NormalizeHeadingBeforeIntegration
    addq.w  #0x4, BurstPathProjectile_HeadingAngle(a5)
    bra.w  BurstPathProjectile_NormalizeHeadingBeforeIntegration
BurstPathProjectile_SteerWandererLowerHalfBounds:
    cmpi.w  #0x168, recScreenY(a5)
    bpl.w  BurstPathLifecycle_RetireAfterCompletion
    cmpi.w  #0x80, BurstPathProjectile_HeadingAngle(a5)
    bmi.w  BurstPathProjectile_NormalizeHeadingBeforeIntegration
    subq.w  #0x4, BurstPathProjectile_HeadingAngle(a5)
    bra.w  BurstPathProjectile_NormalizeHeadingBeforeIntegration
