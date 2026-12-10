/* MODULE OWNERSHIP */
/* @module linked_attack_body_family $04A838 $04AD4E */
/* @region m68k_code linked_body_periodic_spawner_update $04A838 $04A842 */
/* @region pointer_table linked_body_periodic_spawner_spawn_phase_table $04A842 $04A84A */
/* @region m68k_code linked_body_periodic_spawner_spawn_phases $04A84A $04A89E */
/* @region structured_data linked_body_periodic_spawner_child_interval_by_rank $04A89E $04A8AE */
/* @region m68k_code linked_attack_body_update $04A8AE $04A92C */
/* @region pointer_table linked_attack_body_attack_phase_table $04A92C $04A96C */
/* @region m68k_code linked_attack_body_attack_phases $04A96C $04ABAC */
/* @region structured_data linked_attack_body_attack_interval_by_rank $04ABAC $04ABBC */
/* @region m68k_code linked_attack_body_follow_and_rising_child_phases $04ABBC $04AD4E */
/* @external AwardScore $0035D6 */
/* @external AppearanceScript_BurstPal0 $05639C */
/* @external FindFreeRecord_CE00 $055F6A */
/* @external FindFreeRecord_D400 $055FC0 */
/* @external OrbitingRadialBank_Return $04BFA2 */
/* @external DifficultyProjectile_SpawnAimedShotOnHardOrExpert $04C158 */
/* @external OrbitingBank_ReturnAfterSpawnAttempt $04C156 */
/* @external OrbitingInitializer_Record0E $04C5EA */
/* @external OrbitingInitializer_Apply $04C4AC */
/* @external PickTargetPlayerByFrameBit $029E9C */
/* @external SoundCommandQueue_Enqueue $003196 */
/* @external SpawnRisingPickupByRandomBits $0585DC */
/* @external SpawnRisingDropDefaultVariant $05861A */
/* END MODULE OWNERSHIP */
/*
 * $04D8 is one timed producer of $04D4 attack bodies; its initial phase
 * and lifetime come from scene events. Other scene and timed-burst paths
 * construct $04D4 directly with different entry phases and optional links.
 * The attack body owns its phase table, rank intervals, linked-record checks,
 * projectile/rising-child emission, defeat conversion, and arena culling.
 * Bodies use SharedStage14Ending_ObjectTiles loaded at VRAM $6000 by the
 * Spaceflight primary commands. Defeat and orb frames use the entry's $9000
 * tiles. This is a bounded mechanical identity, not a named enemy/encounter.
 */

    .section .rom.linked_attack_body_family,"ax",@progbits

    .global LinkedBodyPeriodicSpawner_Update
    .global LinkedAttackBody_Update

    .extern AwardScore
    .extern AppearanceScript_BurstPal0
    .extern FindFreeRecord_CE00
    .extern FindFreeRecord_D400
    .extern OrbitingRadialBank_Return
    .extern DifficultyProjectile_SpawnAimedShotOnHardOrExpert
    .extern OrbitingBank_ReturnAfterSpawnAttempt
    .extern OrbitingInitializer_Record0E
    .extern OrbitingInitializer_Apply
    .extern PickTargetPlayerByFrameBit
    .extern SoundCommandQueue_Enqueue
    .extern SpawnRisingPickupByRandomBits
    .extern SpawnRisingDropDefaultVariant

    .include "../../gnu/shared_routines.inc"
#include "../../gnu/hardware/vdp.inc"
    .include "../../gnu/game_ram.inc"
    .include "../../gnu/objects/record_fields.inc"
    .include "../../gnu/objects/selectors.inc"
    .include "../../gnu/objects/linked_attack_body_fields.inc"
    .include "../../gnu/objects/orbiting_initializer.inc"
    .include "../../gnu/objects/render_fields.inc"
    .include "../../gnu/objects/collision_fields.inc"

/* @input A5.l $04D8 producer; scene events select phase $04 at +$06 and
 *        seed its total lifetime at +$48 ($04F0 or $0140 frames)
 * @effect phase $00 clears the independent +$4A child timer; phase $04
 *         periodically allocates $04D4 at CE00 and retires on lifetime expiry
 * @trash A0 D0
 * @preserve A5
 * @note phase/rank indices are unchecked; allocation failure skips that child,
 *       but still advances the lifetime. CCR is path-dependent; no queue/VDP writes.
 */
LinkedBodyPeriodicSpawner_Update:
    movea.w  LinkedBodyPeriodicSpawner_SpawnPhase(a5), a0
    movea.l  LinkedBodyPeriodicSpawner_SpawnPhaseTable(pc, a0.w), a0
    jmp  (a0)

LinkedBodyPeriodicSpawner_SpawnPhaseTable:
    .4byte  LinkedBodyPeriodicSpawner_InitializeSpawnTimer /* phase $00 */
    .4byte  LinkedBodyPeriodicSpawner_SpawnPeriodicChild /* phase $04 */

LinkedBodyPeriodicSpawner_InitializeSpawnTimer:
    move.w  LinkedBodyPeriodicSpawner_InitialLifecyclePhase(a5), LinkedBodyPeriodicSpawner_SpawnPhase(a5)
    clr.w  LinkedBodyPeriodicSpawner_ChildSpawnTimer(a5)
    rts
LinkedBodyPeriodicSpawner_SpawnPeriodicChild:
    subq.w  #0x1, LinkedBodyPeriodicSpawner_ChildSpawnTimer(a5)
    bpl.opt  LinkedBodyPeriodicSpawner_UpdateLifetimeAfterSpawnAttempt
    movea.l  #LinkedBodyPeriodicSpawner_ChildIntervalByRank, a0
    move.w  RunningRank.w, d0
    move.w  (a0, d0.w), LinkedBodyPeriodicSpawner_ChildSpawnTimer(a5)
    jsr  FindFreeRecord_CE00.l
    bne.opt  LinkedBodyPeriodicSpawner_UpdateLifetimeAfterSpawnAttempt
    move.w  #ObjectSelector_LinkedAttackBody, recType(a0)
    move.w  #LinkedAttackBody_Phase_Approach, LinkedAttackBody_InitialLifecyclePhase(a0)
    move.w  #0x1cf, recScreenX(a0)
    move.w  #0x16f, recScreenY(a0)
LinkedBodyPeriodicSpawner_UpdateLifetimeAfterSpawnAttempt:
    subq.w  #0x1, LinkedBodyPeriodicSpawner_LifetimeTimer(a5)
    bpl.opt  LinkedBodyPeriodicSpawner_ReturnAfterLifetimeCheck
    move.w  #RecControl_Retire, recRenderState(a5)
LinkedBodyPeriodicSpawner_ReturnAfterLifetimeCheck:
    rts

/*
 * Indexed by RunningRank, the dynamic running-rank offset.
 */
LinkedBodyPeriodicSpawner_ChildIntervalByRank:
    .2byte  0x0040,0x0038,0x0034,0x0030,0x002C,0x0024,0x0020,0x001C

/* @input A5.l $04D4 body; constructor's +$06 selects phase $18, $2C,
 *        $34, or $3C, and follow phase $2C also needs +$58/+5A offsets,
 *        a linked-record pointer at +$5C, and its expected selector at +$5E
 * @effect updates the attack/linked/rising-child path, including score and
 *         appearance on defeat; retires outside the arena bounds
 * @trash A0 A1 D0 D1 D2 D4 D5 D6 D7
 * @preserve A5
 * @note linked word pointers sign-extend into RAM. Only selector equality is
 *       checked: same-selector reuse or render retirement does not detach.
 *       Negative vitality preempts every phase. Sound and score/HUD scratch
 *       may change; no direct hardware writes. CCR is not a result contract.
 */
LinkedAttackBody_Update:
    bsr.opt  LinkedAttackBody_HandleDefeatAndDispatch
    cmpi.w  #0x58, recScreenX(a5)
    bmi.opt  LinkedAttackBody_RetireOutsideArena
    cmpi.w  #0x1e8, recScreenX(a5)
    bpl.opt  LinkedAttackBody_RetireOutsideArena
    cmpi.w  #0x70, recScreenY(a5)
    bmi.opt  LinkedAttackBody_RetireOutsideArena
    cmpi.w  #0x188, recScreenY(a5)
    bmi.opt  LinkedAttackBody_ReturnAfterBoundsCheck
LinkedAttackBody_RetireOutsideArena:
    move.w  #RecControl_Retire, recRenderState(a5)
LinkedAttackBody_ReturnAfterBoundsCheck:
    rts
LinkedAttackBody_HandleDefeatAndDispatch:
    tst.w  recVitality(a5)
    bpl.opt  LinkedAttackBody_DispatchAfterDefeatCheck
    moveq  #5, d0 /* 5 pts (BCD) */
    jsr  AwardScore.l
    move.w  #LinkedAttackBody_AttackPhase_AdvanceDefeatRise, LinkedAttackBody_AttackPhase(a5)
    clr.w  recVitality(a5)
    clr.b  recCollisionMembership(a5)
    move.l  #-0x28000, recMotionY(a5)
    move.l  #0xc000, recMotionX(a5)
    move.w  #0x36F|VDP_TilePriority|VDP_TilePalette3, recTileAttributes(a5)
    move.w  #SingleSprite_Size16x16, recSingleSpriteSizeAndLink(a5)
    move.w  #SingleSprite_Center16x16, recSingleSpriteOffsets(a5)
LinkedAttackBody_DispatchAfterDefeatCheck:
    movea.w  LinkedAttackBody_AttackPhase(a5), a0
    movea.l  LinkedAttackBody_AttackPhaseTable(pc, a0.w), a0
    jmp  (a0)

LinkedAttackBody_AttackPhaseTable:
    .4byte  LinkedAttackBody_Initialize /* phase $00 */
    .4byte  LinkedAttackBody_AdvanceDefeatRise /* phase $04 */
    .4byte  LinkedAttackBody_AdvanceDefeatHold /* phase $08 */
    .4byte  LinkedAttackBody_ResetAnimationAndSelectPath /* phase $0C */
    .4byte  LinkedAttackBody_AccelerateLeft /* phase $10 */
    .4byte  LinkedAttackBody_AccelerateRight /* phase $14 */
    .4byte  LinkedAttackBody_EnterAimedApproach /* phase $18 */
    .4byte  LinkedAttackBody_WaitForAttackBurst /* phase $1C */
    .4byte  LinkedAttackBody_EmitAttackBurst /* phase $20 */
    .4byte  LinkedAttackBody_EnterReturnApproach /* phase $24 */
    .4byte  LinkedAttackBody_HoldReturnMotion /* phase $28 */
    .4byte  LinkedAttackBody_FollowLinkedRecordAndFire /* phase $2C */
    .4byte  LinkedAttackBody_FollowLinkedRecord /* phase $30 */
    .4byte  LinkedAttackBody_SpawnRisingChild /* phase $34 */
    .4byte  LinkedAttackBody_FollowRisingChild /* phase $38 */
    .4byte  LinkedAttackBody_SpawnDefaultChild /* phase $3C */

LinkedAttackBody_Initialize:
    move.w  LinkedAttackBody_InitialLifecyclePhase(a5), LinkedAttackBody_AttackPhase(a5)
    move.w  #0x40, LinkedAttackBody_AttackTimer(a5)
    movea.l  #OrbitingInitializer_Record0E, a0
    moveq  #OrbitingInitStage_WithContact, d7
    bra.w  OrbitingInitializer_Apply
/* Defeat enters phase $04 and immediately applies this first gravity step.
 * Nonnegative Y motion selects the second pose and a word countdown of eight.
 * Linked children are neither retired nor cleared by this conversion chain.
 */
LinkedAttackBody_AdvanceDefeatRise:
    addi.l  #0x4000, recMotionY(a5)
    bmi.w  OrbitingBank_ReturnAfterSpawnAttempt
    addq.w  #0x4, LinkedAttackBody_AttackPhase(a5)
    move.w  #0x373|VDP_TilePriority|VDP_TilePalette3, recTileAttributes(a5)
    move.w  #0x8, LinkedAttackBody_PhaseTimer(a5)
    rts
LinkedAttackBody_AdvanceDefeatHold:
    addi.l  #0x4000, recMotionY(a5)
    subq.w  #0x1, LinkedAttackBody_PhaseTimer(a5)
    bpl.w  OrbitingBank_ReturnAfterSpawnAttempt
    bsr.w  DifficultyProjectile_SpawnAimedShotOnHardOrExpert
    move.w  #ObjectSelector_ScriptedAppearance, recType(a5)
    move.l  #AppearanceScript_BurstPal0, LinkedAttackBody_PhaseTimer(a5)
    clr.w  LinkedAttackBody_AttackPhase(a5)
    clr.l  recMotionX(a5)
    clr.l  recMotionY(a5)
    move.b  #0xdd, d0
    jmp  SoundCommandQueue_Enqueue.l
LinkedAttackBody_ResetAnimationAndSelectPath:
    bclr  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    movea.l  #OrbitingInitializer_Record0E, a0
    moveq  #OrbitingInitStage_WithContact, d7
    bsr.w  OrbitingInitializer_Apply
    cmpi.w  #0x120, recScreenX(a5)
    bpl.opt  LinkedAttackBody_SelectRightAcceleration
    addq.w  #0x4, LinkedAttackBody_AttackPhase(a5)
    rts
LinkedAttackBody_SelectRightAcceleration:
    addq.w  #0x8, LinkedAttackBody_AttackPhase(a5)
    rts
LinkedAttackBody_AccelerateLeft:
    subi.l  #0x2000, recMotionX(a5)
    rts
LinkedAttackBody_AccelerateRight:
    addi.l  #0x2000, recMotionX(a5)
    rts
LinkedAttackBody_EnterAimedApproach:
/* One approach/burst/exit, not a repeated attack loop. Existing RNG bytes
 * select delay 16..47 and integer Y $E0..$11F; no RNG advance. Equality
 * chooses downward approach, while the return phase chooses upward escape.
 * These handlers set motion; Gameplay_ApplyRecordMotion integrates it later.
 */
    addq.w  #0x4, LinkedAttackBody_AttackPhase(a5)
    move.b  RandomState.w, d0
    andi.w  #0x1f, d0
    addi.w  #0x10, d0
    move.w  d0, LinkedAttackBody_PhaseTimer(a5)
    move.w  #0x1c4, recScreenX(a5)
    move.w  RandomState.w, d0
    andi.w  #0x3f, d0
    addi.w  #0xe0, d0
    move.w  d0, recScreenY(a5)
    move.l  #-0x22000, recMotionX(a5)
    jsr  PickTargetPlayerByFrameBit.l
    move.w  recScreenY(a0), d0
    cmp.w  recScreenY(a5), d0
    bpl.opt  LinkedAttackBody_SetDownwardApproachVelocity
    move.l  #-0xe000, recMotionY(a5)
    rts
LinkedAttackBody_SetDownwardApproachVelocity:
    move.l  #0xe000, recMotionY(a5)
    rts
LinkedAttackBody_WaitForAttackBurst:
    subq.w  #0x1, LinkedAttackBody_PhaseTimer(a5)
    bpl.opt  LinkedAttackBody_AttackBurstDelayActive
    addq.w  #0x4, LinkedAttackBody_AttackPhase(a5)
    move.w  #0x14, LinkedAttackBody_PhaseTimer(a5)
    clr.l  recMotionX(a5)
    clr.l  recMotionY(a5)
    move.w  #0x365|VDP_TilePriority|VDP_TilePalette3, recTileAttributes(a5)
LinkedAttackBody_AttackBurstDelayActive:
    rts
LinkedAttackBody_EmitAttackBurst:
/* Only post-decrement timer 8 fires. A full pool spends this single attempt;
 * zero transitions on the following call. Size/offset changes remain for hold.
 */
    subq.w  #0x1, LinkedAttackBody_PhaseTimer(a5)
    bpl.opt  LinkedAttackBody_UpdateAttackBurstWindow
    addq.w  #0x4, LinkedAttackBody_AttackPhase(a5)
    move.w  #0x8, LinkedAttackBody_PhaseTimer(a5)
    rts
LinkedAttackBody_UpdateAttackBurstWindow:
    cmpi.w  #0x8, LinkedAttackBody_PhaseTimer(a5)
    bne.opt  LinkedAttackBody_ReturnAfterAttackProjectile
    move.w  #0x369|VDP_TilePriority|VDP_TilePalette3, recTileAttributes(a5)
    move.w  #SingleSprite_Size24x16, recSingleSpriteSizeAndLink(a5)
    move.w  #SingleSprite_Center24x16, recSingleSpriteOffsets(a5)
LinkedAttackBody_SpawnAttackProjectile:
/* A fresh pool slot starts at phase zero; allocation itself does not clear it.
 * The contact orb retains phase, fractions and Y motion. Its handler delays
 * activation and halves BOTH motion fields on Easy, then owns contact/culling.
 */
    jsr  FindFreeRecord_D400.l
    bne.opt  LinkedAttackBody_ReturnAfterAttackProjectile
    move.b  #0xb6, d0
    jsr  SoundCommandQueue_Enqueue.l
    move.w  #ObjectSelector_BouncingOrbAttack_Contact, recType(a0)
    move.w  recScreenX(a5), recScreenX(a0)
    move.w  recScreenY(a5), recScreenY(a0)
    subq.w  #0x2, recScreenY(a0)
    subq.w  #0x6, recScreenX(a0)
    move.l  #-0x68000, recMotionX(a0)
LinkedAttackBody_ReturnAfterAttackProjectile:
    rts
LinkedAttackBody_EnterReturnApproach:
    subq.w  #0x1, LinkedAttackBody_PhaseTimer(a5)
    bpl.opt  LinkedAttackBody_HoldReturnMotion
    addq.w  #0x4, LinkedAttackBody_AttackPhase(a5)
    move.w  #0x361|VDP_TilePriority|VDP_TilePalette3, recTileAttributes(a5)
    move.w  #SingleSprite_Size16x16, recSingleSpriteSizeAndLink(a5)
    move.w  #SingleSprite_Center16x16, recSingleSpriteOffsets(a5)
    move.l  #0x26000, recMotionX(a5)
    jsr  PickTargetPlayerByFrameBit.l
    move.w  recScreenY(a0), d0
    cmp.w  recScreenY(a5), d0
    bmi.opt  LinkedAttackBody_SetDownwardReturnVelocity
    move.l  #-0x10000, recMotionY(a5)
    rts
LinkedAttackBody_SetDownwardReturnVelocity:
    move.l  #0x10000, recMotionY(a5)
LinkedAttackBody_HoldReturnMotion:
    rts
/* Follow uses integer XY only, with wrapping word offsets; fractions/motion
 * stay local. Facing tests the parent's signed 16.16 X-motion high byte.
 * Attack underflow enters the burst hold even if projectile allocation fails.
 * Successful allocation publishes B6, but never writes hardware here.
 * @input A5.l phase-$2C body with a readable linked word pointer
 * @trash A0 A1 D0
 * @preserve A5
 * @note CCR is not a caller interface; the public update runs bounds afterward
 */
LinkedAttackBody_FollowLinkedRecordAndFire:
    movea.w  LinkedAttackBody_LinkedRecord(a5), a0
    move.w  recType(a0), d0
    cmp.w  LinkedAttackBody_LinkedSelector(a5), d0
    bne.w  LinkedAttackBody_HandleLinkedRecordReplacement
    move.w  recScreenX(a0), d0
    add.w  LinkedAttackBody_LinkOffsetX(a5), d0
    move.w  d0, recScreenX(a5)
    move.w  recScreenY(a0), d0
    add.w  LinkedAttackBody_LinkOffsetY(a5), d0
    move.w  d0, recScreenY(a5)
    btst  #0x7, recMotionX(a0)
    bne.opt  LinkedAttackBody_SelectAlternateLinkedTile
    move.w  #0x361|VDP_TilePriority|VDP_TilePalette3, recTileAttributes(a5)
    bra.opt  LinkedAttackBody_UpdateLinkedAttackTimer
LinkedAttackBody_SelectAlternateLinkedTile:
    move.w  #0x35D|VDP_TilePriority|VDP_TilePalette3, recTileAttributes(a5)
LinkedAttackBody_UpdateLinkedAttackTimer:
    subq.w  #0x1, LinkedAttackBody_AttackTimer(a5)
    bpl.w  OrbitingRadialBank_Return
    movea.l  #LinkedAttackBody_AttackIntervalByRank, a1
    move.w  RunningRank.w, d0
    move.w  (a1, d0.w), LinkedAttackBody_AttackTimer(a5)
    addq.w  #0x4, LinkedAttackBody_AttackPhase(a5)
    move.w  #0x8, LinkedAttackBody_PhaseTimer(a5)
    move.w  #0x365|VDP_TilePriority|VDP_TilePalette3, recTileAttributes(a5)
    bra.w  LinkedAttackBody_SpawnAttackProjectile

/*
 * Indexed by RunningRank, the dynamic running-rank offset.
 */
LinkedAttackBody_AttackIntervalByRank:
    .2byte  0x0050,0x004C,0x0048,0x0044,0x0040,0x0020,0x0018,0x0014

/* Hold follows without changing facing or firing. Timer underflow returns to
 * follow/fire; a mismatch in either phase defers detached startup one call.
 * @input A5.l phase-$30 body with a readable linked word pointer
 * @trash A0 D0
 * @preserve A5
 * @note CCR is not a caller interface; the public update runs bounds afterward
 */
LinkedAttackBody_FollowLinkedRecord:
    movea.w  LinkedAttackBody_LinkedRecord(a5), a0
    move.w  recType(a0), d0
    cmp.w  LinkedAttackBody_LinkedSelector(a5), d0
    bne.opt  LinkedAttackBody_HandleLinkedRecordReplacement
    move.w  recScreenX(a0), d0
    add.w  LinkedAttackBody_LinkOffsetX(a5), d0
    move.w  d0, recScreenX(a5)
    move.w  recScreenY(a0), d0
    add.w  LinkedAttackBody_LinkOffsetY(a5), d0
    move.w  d0, recScreenY(a5)
    subq.w  #0x1, LinkedAttackBody_PhaseTimer(a5)
    bpl.opt  LinkedAttackBody_ReturnWhileFollowingLinkedRecord
    subq.w  #0x4, LinkedAttackBody_AttackPhase(a5)
LinkedAttackBody_ReturnWhileFollowingLinkedRecord:
    rts
LinkedAttackBody_HandleLinkedRecordReplacement:
    move.w  #LinkedAttackBody_Phase_Detached, LinkedAttackBody_AttackPhase(a5)
    move.w  #0x361|VDP_TilePriority|VDP_TilePalette3, recTileAttributes(a5)
    move.w  #SingleSprite_Size16x16, recSingleSpriteSizeAndLink(a5)
    move.w  #SingleSprite_Center16x16, recSingleSpriteOffsets(a5)
    rts
LinkedAttackBody_SpawnRisingChild:
/* C800 exhaustion retires this carrier; no retry or child cleanup. Success
 * retains the child's phase/fractions and overrides its constructor motion.
 */
    jsr  SpawnRisingPickupByRandomBits.l
    bne.w  LinkedAttackBody_RetireOutsideArena
LinkedAttackBody_InitializeRisingChildLink:
    move.w  #0x35D|VDP_TilePriority|VDP_TilePalette2, recTileAttributes(a5)
    move.w  #LinkedAttackBody_AttackPhase_FollowRisingChild, LinkedAttackBody_AttackPhase(a5)
    move.w  a0, LinkedAttackBody_LinkedRecord(a5)
    move.w  recType(a0), LinkedAttackBody_LinkedSelector(a5)
    move.l  #-0x8000, recMotionX(a0)
    clr.l  recMotionY(a0)
    move.w  #0x100, recScreenY(a5)
    move.w  #0x1c0, recScreenX(a5)
    move.w  #0x120, LinkedAttackBody_CarrierTargetX(a5)
    move.w  #0x100, LinkedAttackBody_CarrierTargetY(a5)
    move.w  #0x200, LinkedAttackBody_CarrierSteeringTimer(a5)
    move.w  #0x1e, recVitality(a5)
LinkedAttackBody_FollowRisingChild:
/* Phase $38 carries the child at (parent X-16,parent Y), without copying
 * fractions or velocity. Only selector equality keeps the link alive.
 * Every 32 scene frames refreshes targets from existing RNG bytes, including
 * after timer expiry. Zero still gets one steering step; negative skips X and
 * target-Y steering and adds uncapped downward acceleration to the carrier.
 */
    movea.w  LinkedAttackBody_LinkedRecord(a5), a0
    move.w  recType(a0), d0
    cmp.w  LinkedAttackBody_LinkedSelector(a5), d0
    bne.opt  LinkedAttackBody_HandleLinkedRecordReplacement
    move.w  recScreenX(a5), recScreenX(a0)
    move.w  recScreenY(a5), recScreenY(a0)
    subi.w  #0x10, recScreenX(a0)
    move.w  SceneFrameCounter.w, d0
    andi.w  #0x1f, d0
    bne.opt  LinkedAttackBody_SteerCarrierMotion
    move.b  RandomState.w, d0
    andi.w  #0x3f, d0
    addi.w  #0x100, d0
    move.w  d0, LinkedAttackBody_CarrierTargetX(a5)
    move.b  RandomState_Byte1.w, d0
    andi.w  #0x3f, d0
    addi.w  #0xe0, d0
    move.w  d0, LinkedAttackBody_CarrierTargetY(a5)
LinkedAttackBody_SteerCarrierMotion:
/* These are pre-step limits, not clamps: exact negative limits take another
 * subtraction; positive equality holds. Keep the asymmetric overshoot.
 */
    tst.w  LinkedAttackBody_CarrierSteeringTimer(a5)
    bmi.opt  LinkedAttackBody_AccelerateCarrierDownward
    subq.w  #0x1, LinkedAttackBody_CarrierSteeringTimer(a5)
    move.w  LinkedAttackBody_CarrierTargetX(a5), d0
    cmp.w  recScreenX(a5), d0
    bpl.opt  LinkedAttackBody_AccelerateCarrierRightward
    tst.w  recMotionX(a5)
    bpl.opt  LinkedAttackBody_AccelerateCarrierLeftward
    cmpi.l  #-0x23000, recMotionX(a5)
    bmi.opt  LinkedAttackBody_SteerCarrierVerticalVelocity
LinkedAttackBody_AccelerateCarrierLeftward:
    subi.l  #0x1400, recMotionX(a5)
    bra.opt  LinkedAttackBody_SteerCarrierVerticalVelocity
LinkedAttackBody_AccelerateCarrierRightward:
    tst.w  recMotionX(a5)
    bmi.opt  LinkedAttackBody_AccelerateCarrierRightwardFromNegative
    cmpi.l  #0x23000, recMotionX(a5)
    bpl.opt  LinkedAttackBody_SteerCarrierVerticalVelocity
LinkedAttackBody_AccelerateCarrierRightwardFromNegative:
    addi.l  #0x1400, recMotionX(a5)
LinkedAttackBody_SteerCarrierVerticalVelocity:
    move.w  LinkedAttackBody_CarrierTargetY(a5), d0
    cmp.w  recScreenY(a5), d0
    bpl.opt  LinkedAttackBody_AccelerateCarrierDownwardFromTarget
    tst.w  recMotionY(a5)
    bpl.opt  LinkedAttackBody_AccelerateCarrierUpward
    cmpi.l  #-0x20000, recMotionY(a5)
    bmi.opt  LinkedAttackBody_ReturnAfterCarrierSteering
LinkedAttackBody_AccelerateCarrierUpward:
    subi.l  #0x1400, recMotionY(a5)
    rts
LinkedAttackBody_AccelerateCarrierDownwardFromTarget:
    tst.w  recMotionY(a5)
    bmi.opt  LinkedAttackBody_AccelerateCarrierDownward
    cmpi.l  #0x20000, recMotionY(a5)
    bpl.opt  LinkedAttackBody_ReturnAfterCarrierSteering
LinkedAttackBody_AccelerateCarrierDownward:
    addi.l  #0x1400, recMotionY(a5)
LinkedAttackBody_ReturnAfterCarrierSteering:
    rts
LinkedAttackBody_SpawnDefaultChild:
    jsr  SpawnRisingDropDefaultVariant.l
    bne.w  LinkedAttackBody_RetireOutsideArena
    bra.w  LinkedAttackBody_InitializeRisingChildLink
