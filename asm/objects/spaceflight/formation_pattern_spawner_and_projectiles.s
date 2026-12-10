/* MODULE OWNERSHIP */
/* @module formation_pattern_spawner_and_projectiles $04A510 $04A838 */
/* @region m68k_code formation_pattern_spawner_update $04A510 $04A51A */
/* @region pointer_table formation_pattern_spawner_formation_phase_table $04A51A $04A542 */
/* @region m68k_code formation_pattern_spawner_formation_phases $04A542 $04A70E */
/* @region structured_data formation_pattern_spawner_spawn_delay_by_rank $04A70E $04A71E */
/* @region structured_data formation_pattern_spawner_ring_member_offset_x $04A71E $04A72E */
/* @region structured_data formation_pattern_spawner_ring_member_offset_y $04A72E $04A73E */
/* @region m68k_code aimed_formation_projectile_update $04A73E $04A828 */
/* @region structured_data aimed_formation_projectile_child_spawn_delay_by_rank $04A828 $04A838 */
/* @external FindFreeRecord_CE00 $055F6A */
/* @external TargetingMath_AimAtPlayerToAngle $04C11C */
/* @external OrbitingBank_HandleDefeatOrCull $04BB9E */
/* @external RadialProjectile_SpawnAimedAtPlayer $04C2B8 */
/* @external OrbitingInitializer_Record0D $04C5D4 */
/* @external OrbitingInitializer_FullRecordAndAdvance $04C4A6 */
/* @external PickTargetPlayerByFrameBit $029E9C */
/* @external SineTable $02977C */
/* @external CosineTable $0297FC */
/* @external SoundCommandQueue_Enqueue $003196 */
/* END MODULE OWNERSHIP */
/*
 * The scene-event timeline constructs $04D0 with one of nine phase offsets
 * in record +$06. This scheduler creates $04CC column, ring, or timed
 * side-entry projectiles; its own record retires after the chosen pattern.
 * The $04CC child owns activation, aimed motion, optional radial child,
 * collision handling, and arena culling. The two-frame tile helper is also
 * called by the alternating emitter's side launcher.
 * The shared $6000 atlas supplies its two 4x4 body poses; defeat/impact
 * appearances use the entry's $9000/$B000 tiles. No named enemy identity is claimed.
 */

    .section .rom.formation_pattern_spawner_and_projectiles,"ax",@progbits

    .global FormationPatternSpawner_Update
    .global SharedTwoFrameTileAnimation_Update
    .global AimedFormationProjectile_Update

    .extern FindFreeRecord_CE00
    .extern TargetingMath_AimAtPlayerToAngle
    .extern OrbitingBank_HandleDefeatOrCull
    .extern RadialProjectile_SpawnAimedAtPlayer
    .extern OrbitingInitializer_Record0D
    .extern OrbitingInitializer_FullRecordAndAdvance
    .extern PickTargetPlayerByFrameBit
    .extern SoundCommandQueue_Enqueue
    .extern SineTable
    .extern CosineTable

    .include "../../gnu/shared_routines.inc"
#include "../../gnu/hardware/vdp.inc"
    .include "../../gnu/game_ram.inc"
    .include "../../gnu/objects/record_fields.inc"
    .include "../../gnu/objects/selectors.inc"
    .include "../../gnu/objects/orbiting_initializer.inc"
    .include "../../gnu/objects/render_fields.inc"
    .include "../../gnu/objects/collision_fields.inc"
    .include "../../gnu/objects/scene_projectile_fields.inc"

/* @input A5.l $04D0 scheduler; scene event stores one of $04..$24 at +$06
 * @effect phase $00 activates that pattern and enqueues sound $C7; one-shot
 *         column/ring phases or the bounded timed side-entry phase create
 *         $04CC records, then mark this scheduler for retirement
 * @trash A0 A1 A2 A3 A4 D0 D1 D2 D4 D5 D6 D7
 * @preserve A5
 * @note phase/rank indices are unchecked. Allocation retains child phase,
 *       fractions and unrelated fields. CCR is path-dependent; no hardware writes.
 */
FormationPatternSpawner_Update:
    movea.w  FormationPatternSpawner_FormationPhase(a5), a0
    movea.l  FormationPatternSpawner_FormationPhaseTable(pc, a0.w), a0
    jmp  (a0)

FormationPatternSpawner_FormationPhaseTable:
    .4byte  FormationPatternSpawner_InitializeFormationSpawner /* phase $00 */
    .4byte  FormationPatternSpawner_SpawnLeftColumnFormation /* phase $04 */
    .4byte  FormationPatternSpawner_SpawnCenterColumnFormation /* phase $08 */
    .4byte  FormationPatternSpawner_SpawnRightColumnFormation /* phase $0C */
    .4byte  FormationPatternSpawner_SpawnShortColumnFormation /* phase $10 */
    .4byte  FormationPatternSpawner_SpawnTargetedRingFormation /* phase $14 */
    .4byte  FormationPatternSpawner_SpawnRandomRingFormation /* phase $18 */
    .4byte  FormationPatternSpawner_SpawnFixedRingFormation /* phase $1C */
    .4byte  FormationPatternSpawner_SpawnTimedSideEntries /* phase $20 */
    .4byte  FormationPatternSpawner_SpawnTimedSideEntries /* phase $24 */

FormationPatternSpawner_InitializeFormationSpawner:
    move.w  FormationPatternSpawner_InitialLifecyclePhase(a5), FormationPatternSpawner_FormationPhase(a5)
    clr.w  FormationPatternSpawner_SpawnCooldown(a5)
    clr.w  FormationPatternSpawner_ElapsedFrames(a5)
    move.b  #0xc7, d0
    jmp  SoundCommandQueue_Enqueue.l
FormationPatternSpawner_SpawnLeftColumnFormation:
    move.w  #0x1a0, d5
    bra.opt  FormationPatternSpawner_SpawnColumnFormationRows
FormationPatternSpawner_SpawnCenterColumnFormation:
    move.w  #0x170, d5
    bra.opt  FormationPatternSpawner_SpawnColumnFormationRows
FormationPatternSpawner_SpawnRightColumnFormation:
    move.w  #0x140, d5
    bra.opt  FormationPatternSpawner_SpawnColumnFormationRows
FormationPatternSpawner_SpawnShortColumnFormation:
    move.w  #0xa0, d5
FormationPatternSpawner_SpawnColumnFormationRows:
    move.w  #0xd0, d6
    moveq  #4, d7
FormationPatternSpawner_SpawnColumnFormationRow:
    jsr  FindFreeRecord_CE00.l
    bne.opt  FormationPatternSpawner_FinishColumnFormationSpawn
    move.w  #ObjectSelector_AimedFormationProjectile, recType(a0)
    move.w  d5, recScreenX(a0)
    move.w  d6, recScreenY(a0)
    move.w  #0x1, AimedFormationProjectile_AimOnActivation(a0)
    addi.w  #0x18, d6
    dbra  d7, FormationPatternSpawner_SpawnColumnFormationRow
FormationPatternSpawner_FinishColumnFormationSpawn:
    move.w  #RecControl_Retire, recRenderState(a5)
    rts
FormationPatternSpawner_SpawnTargetedRingFormation:
/* The selected player is sampled once. Eight outward members; full pools
 * keep the allocated prefix. Ring birth never writes +$06 or clears phase.
 */
    movea.l  #FormationPatternSpawner_RingMemberOffsetXTable, a1
    movea.l  #FormationPatternSpawner_RingMemberOffsetYTable, a2
    moveq  #0, d4
    moveq  #7, d7
FormationPatternSpawner_PrepareRingFormationMember:
    jsr  PickTargetPlayerByFrameBit.l
    movea.l  #SineTable, a3
    movea.l  #CosineTable, a4
    move.w  recScreenX(a0), d5
    move.w  recScreenY(a0), d6
FormationPatternSpawner_SpawnRingFormationMember:
    jsr  FindFreeRecord_CE00.l
    bne.opt  FormationPatternSpawner_FinishRingFormationSpawn
    move.w  #ObjectSelector_AimedFormationProjectile, recType(a0)
    move.w  (a1)+, d1
    move.w  (a2)+, d2
    add.w  d5, d1
    add.w  d6, d2
    move.w  d1, recScreenX(a0)
    move.w  d2, recScreenY(a0)
    move.w  (a3, d4.w), d1
    move.w  (a4, d4.w), d2
    ext.l  d1
    ext.l  d2
    asl.l  #0x4, d1
    asl.l  #0x4, d2
    move.l  d2, recMotionX(a0)
    move.l  d1, recMotionY(a0)
    cmpa.l  #FormationPatternSpawner_RingMemberOffsetXEnd, a1
    bmi.opt  FormationPatternSpawner_ResetRingOffsetXTable
    movea.l  #FormationPatternSpawner_RingMemberOffsetXTable, a1
FormationPatternSpawner_ResetRingOffsetXTable:
    cmpa.l  #FormationPatternSpawner_RingMemberOffsetYEnd, a2
    bmi.opt  FormationPatternSpawner_ResetRingOffsetYTable
    movea.l  #FormationPatternSpawner_RingMemberOffsetYTable, a2
FormationPatternSpawner_ResetRingOffsetYTable:
    addi.w  #0x40, d4
    andi.w  #0x1fe, d4
    dbra  d7, FormationPatternSpawner_SpawnRingFormationMember
FormationPatternSpawner_FinishRingFormationSpawn:
    move.w  #RecControl_Retire, recRenderState(a5)
    rts
FormationPatternSpawner_SpawnRandomRingFormation:
/* Existing RNG bits select the first offset and opposite velocity index.
 * Seven attempts omit one ring position; no RNG advance or retry.
 */
    move.w  RandomState.w, d4
    andi.w  #0x1c0, d4
    move.w  d4, d0
    addi.w  #0x100, d4
    andi.w  #0x1fe, d4
    lsr.w  #0x5, d0
    ext.l  d0
    move.l  d0, d1
    addi.l  #FormationPatternSpawner_RingMemberOffsetXTable, d0
    movea.l  d0, a1
    addi.l  #FormationPatternSpawner_RingMemberOffsetYTable, d1
    movea.l  d1, a2
    moveq  #6, d7
    bra.w  FormationPatternSpawner_PrepareRingFormationMember
FormationPatternSpawner_SpawnFixedRingFormation:
    movea.l  #FormationPatternSpawner_RingMemberOffsetXTable, a1
    movea.l  #FormationPatternSpawner_RingMemberOffsetYTable, a2
    move.w  #0x120, d4
    moveq  #7, d7
    bra.w  FormationPatternSpawner_PrepareRingFormationMember
FormationPatternSpawner_SpawnTimedSideEntries:
/* Increment elapsed time before testing the $200 cutoff; its terminal call
 * neither decrements cooldown nor spawns. Cooldown underflow is spent on
 * failure. The selected player's Y chooses a lane, not the projectile aim.
 */
    addq.w  #0x1, FormationPatternSpawner_ElapsedFrames(a5)
    cmpi.w  #0x200, FormationPatternSpawner_ElapsedFrames(a5)
    bmi.opt  FormationPatternSpawner_UpdateTimedSideEntry
    move.w  #RecControl_Retire, recRenderState(a5)
    rts
FormationPatternSpawner_UpdateTimedSideEntry:
    subq.w  #0x1, FormationPatternSpawner_SpawnCooldown(a5)
    bpl.opt  FormationPatternSpawner_ReturnAfterTimedSideEntry
    movea.l  #FormationPatternSpawner_SpawnDelayByRank, a0
    move.w  RunningRank.w, d0
    move.w  (a0, d0.w), FormationPatternSpawner_SpawnCooldown(a5)
    clr.w  d7
    jsr  PickTargetPlayerByFrameBit.l
    cmpi.w  #0x100, recScreenY(a0)
    bmi.opt  FormationPatternSpawner_SelectUpperSideEntryLane
    addq.w  #0x1, d7
FormationPatternSpawner_SelectUpperSideEntryLane:
    jsr  FindFreeRecord_CE00.l
    bne.opt  FormationPatternSpawner_ReturnAfterTimedSideEntry
    move.w  #ObjectSelector_AimedFormationProjectile, recType(a0)
    move.w  #0x71, recScreenX(a0)
    cmpi.w  #FormationPatternSpawner_FormationPhase_SpawnTimedSideEntries24, FormationPatternSpawner_FormationPhase(a5)
    bne.opt  FormationPatternSpawner_KeepLeftSideEntryX
    move.w  #0x1cf, recScreenX(a0)
FormationPatternSpawner_KeepLeftSideEntryX:
    move.w  #0x1, AimedFormationProjectile_AimOnActivation(a0)
    move.w  RandomState.w, d0
    andi.w  #0x3f, d0
    tst.w  d7
    bne.opt  FormationPatternSpawner_SetLowerSideEntryY
    addi.w  #0x98, d0
    move.w  d0, recScreenY(a0)
    rts
FormationPatternSpawner_SetLowerSideEntryY:
    addi.w  #0x118, d0
    move.w  d0, recScreenY(a0)
FormationPatternSpawner_ReturnAfterTimedSideEntry:
    rts

/* RunningRank is a word offset into this eight-entry cooldown curve. */
FormationPatternSpawner_SpawnDelayByRank:
    .2byte  0x0040,0x003C,0x0038,0x0030,0x002C,0x0020,0x001C,0x001C
/* Ring positions are parallel signed X/Y offsets from the selected player. */
FormationPatternSpawner_RingMemberOffsetXTable:
    .2byte  0x0040,0x002D,0x0000,0xFFD3,0xFFC0,0xFFD3,0x0000,0x002D
FormationPatternSpawner_RingMemberOffsetXEnd:
FormationPatternSpawner_RingMemberOffsetYTable:
    .2byte  0x0000,0x002D,0x0040,0x002D,0x0000,0xFFD3,0xFFC0,0xFFD3
FormationPatternSpawner_RingMemberOffsetYEnd:

/* @input A5.l $04CC child; +$06 selects aimed motion when nonzero
 * @effect initializes its record from OrbitingInitializer_Record0D, pulses
 *         during activation, moves with 16.16 velocity, and may spawn one
 *         aimed radial child after its rank-selected timer expires
 * @note final defeat/cull handling is delegated to OrbitingBank_HandleDefeatOrCull
 *       AFTER this state update, including activation and radial emission.
 *       Phase $08 integrates full 16.16 XY here, not in the shared motion pass.
 *       +$06 zero retains supplied motion; nonzero aims once on activation.
 *       Score input is packed BCD $28 (decimal literal 40), not 40 points.
 *       Sound, score/HUD scratch and child records may change; no hardware writes.
 * @trash A0 A1 A2 D0 D1 D2 D4 D5 D6 D7
 * @preserve A5
 */
AimedFormationProjectile_Update:
    bsr.opt  AimedFormationProjectile_UpdateLifecycleAndMotion
    moveq  #40, d0
    bra.w  OrbitingBank_HandleDefeatOrCull
AimedFormationProjectile_UpdateLifecycleAndMotion:
    move.w  AimedFormationProjectile_FormationPhase(a5), d0
    bne.opt  AimedFormationProjectile_UpdateActiveLifecycle
    move.w  #0x35, d0
    sub.w  RunningRank.w, d0
    move.w  d0, AimedFormationProjectile_ActivationTimer(a5)
    movea.l  #OrbitingInitializer_Record0D, a0
    bra.w  OrbitingInitializer_FullRecordAndAdvance
AimedFormationProjectile_UpdateActiveLifecycle:
    bsr.opt  SharedTwoFrameTileAnimation_Update
    cmpi.w  #0x8, d0
    beq.opt  AimedFormationProjectile_IntegrateMovingFrame
    subq.w  #0x1, AimedFormationProjectile_ActivationTimer(a5)
    bpl.opt  AimedFormationProjectile_PulseVisibilityWhileActivating
    addq.w  #0x4, AimedFormationProjectile_FormationPhase(a5)
    move.b  #(1<<CollisionList2Bit|1<<CollisionList3Bit), recCollisionMembership(a5)
    bsr.opt  AimedFormationProjectile_InitializeAimedVelocity
    bra.opt  AimedFormationProjectile_ShowDuringActivationPulse
AimedFormationProjectile_PulseVisibilityWhileActivating:
    btst  #SceneFrame_ParityBit, SceneFrameCounter_LowByte.w
    bne.opt  AimedFormationProjectile_HideDuringActivationPulse
AimedFormationProjectile_ShowDuringActivationPulse:
    bset  #RecControl_RenderEnabledBit, recRenderState(a5)
    rts
AimedFormationProjectile_HideDuringActivationPulse:
    bclr  #RecControl_RenderEnabledBit, recRenderState(a5)
    rts
AimedFormationProjectile_IntegrateMovingFrame:
/* Pre-negative timer is frozen. Underflow attempts the only radial child,
 * before XY integration; even failure leaves the timer negative, without retry.
 */
    tst.w  AimedFormationProjectile_ChildSpawnTimer(a5)
    bmi.opt  AimedFormationProjectile_IntegrateMotion
    subq.w  #0x1, AimedFormationProjectile_ChildSpawnTimer(a5)
    bpl.opt  AimedFormationProjectile_IntegrateMotion
    bsr.w  RadialProjectile_SpawnAimedAtPlayer
AimedFormationProjectile_IntegrateMotion:
    move.l  recMotionX(a5), d0
    add.l  d0, recScreenX(a5)
    move.l  recMotionY(a5), d0
    add.l  d0, recScreenY(a5)
    rts
/* @input A5.l object using the shared $E320/$E330 two-frame tile pair
 * @effect updates recTileAttributes from scene-frame bit 3 for both the
 *         formation projectile and alternating emitter's side launcher
 * @preserve D0 D1 D2 D3 D4 D5 D6 D7 A0 A1 A2 A3 A4 A5 A6
 * @note preserves D0 (the caller's phase); CCR NZVC change, X is unchanged.
 *       No RAM effect beyond the current record's tile word; no hardware writes.
 */
SharedTwoFrameTileAnimation_Update:
    btst  #SceneFrame_8FrameToggleBit, SceneFrameCounter_LowByte.w
    bne.opt  AimedFormationProjectile_SetSecondAnimationFrame
    move.w  #0x320|VDP_TilePriority|VDP_TilePalette3, recTileAttributes(a5)
    rts
AimedFormationProjectile_SetSecondAnimationFrame:
    move.w  #0x330|VDP_TilePriority|VDP_TilePalette3, recTileAttributes(a5)
    rts
AimedFormationProjectile_InitializeAimedVelocity:
    movea.l  #AimedFormationProjectile_ChildSpawnDelayByRank, a0
    move.w  RunningRank.w, d0
    move.w  (a0, d0.w), AimedFormationProjectile_ChildSpawnTimer(a5)
    tst.w  AimedFormationProjectile_AimOnActivation(a5)
    beq.opt  AimedFormationProjectile_ReturnAfterDefaultVelocity
    bsr.w  TargetingMath_AimAtPlayerToAngle
    movea.l  #SineTable, a0
    movea.l  #CosineTable, a1
    move.w  (a0, d2.w), d0
    move.w  (a1, d2.w), d1
    ext.l  d0
    ext.l  d1
    asl.l  #0x4, d0
    asl.l  #0x4, d1
    move.l  d0, recMotionY(a5)
    move.l  d1, recMotionX(a5)
AimedFormationProjectile_ReturnAfterDefaultVelocity:
    rts

/*
 * Indexed by RunningRank, the dynamic running-rank offset.
 */
AimedFormationProjectile_ChildSpawnDelayByRank:
    .2byte  0x0100,0x0060,0x003C,0x002C,0x0011,0x0010,0x0008,0x0000
