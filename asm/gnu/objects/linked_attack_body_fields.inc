    .ifndef GH_LINKED_ATTACK_BODY_FIELDS_INC
    .equ GH_LINKED_ATTACK_BODY_FIELDS_INC, 1

/* $04D8 periodic producer: +$48 is total lifetime, +$4A is next child. */
    .equ LinkedBodyPeriodicSpawner_SpawnPhase, 0x04
    .equ LinkedBodyPeriodicSpawner_InitialLifecyclePhase, 0x06
    .equ LinkedBodyPeriodicSpawner_LifetimeTimer, 0x48
    .equ LinkedBodyPeriodicSpawner_ChildSpawnTimer, 0x4A

/* $04D4 attack body. Word pointers sign-extend into high work RAM.
 * Link validity is selector equality, not a generation/retirement check.
 * A same-selector replacement remains a valid parent; a mismatch detaches.
 */
    .equ LinkedAttackBody_AttackPhase, 0x04
    /* LinkedAttackBody_AttackPhaseTable entries, by handler. */
    .equ LinkedAttackBody_AttackPhase_Initialize, 0x00
    .equ LinkedAttackBody_AttackPhase_AdvanceDefeatRise, 0x04
    .equ LinkedAttackBody_AttackPhase_AdvanceDefeatHold, 0x08
    .equ LinkedAttackBody_AttackPhase_ResetAnimationAndSelectPath, 0x0C
    .equ LinkedAttackBody_AttackPhase_AccelerateLeft, 0x10
    .equ LinkedAttackBody_AttackPhase_AccelerateRight, 0x14
    .equ LinkedAttackBody_AttackPhase_EnterAimedApproach, 0x18
    .equ LinkedAttackBody_AttackPhase_WaitForAttackBurst, 0x1C
    .equ LinkedAttackBody_AttackPhase_EmitAttackBurst, 0x20
    .equ LinkedAttackBody_AttackPhase_EnterReturnApproach, 0x24
    .equ LinkedAttackBody_AttackPhase_HoldReturnMotion, 0x28
    .equ LinkedAttackBody_AttackPhase_FollowLinkedRecordAndFire, 0x2C
    .equ LinkedAttackBody_AttackPhase_FollowLinkedRecord, 0x30
    .equ LinkedAttackBody_AttackPhase_SpawnRisingChild, 0x34
    .equ LinkedAttackBody_AttackPhase_FollowRisingChild, 0x38
    .equ LinkedAttackBody_AttackPhase_SpawnDefaultChild, 0x3C
    .equ LinkedAttackBody_InitialLifecyclePhase, 0x06
    .equ LinkedAttackBody_PhaseTimer, 0x48
    .equ LinkedAttackBody_AttackTimer, 0x4A
/* Phase $38 reuses the two timers as integer steering targets. Motion belongs
 * to the carrier (A5); the linked child's integer XY is copied before steering.
 */
    .equ LinkedAttackBody_CarrierTargetX, 0x48
    .equ LinkedAttackBody_CarrierTargetY, 0x4A
    .equ LinkedAttackBody_CarrierSteeringTimer, 0x4C
    .equ LinkedAttackBody_LinkOffsetX, 0x58
    .equ LinkedAttackBody_LinkOffsetY, 0x5A
    .equ LinkedAttackBody_LinkedRecord, 0x5C
    .equ LinkedAttackBody_LinkedSelector, 0x5E

    .equ LinkedAttackBody_Phase_Detached, 0x0C
    .equ LinkedAttackBody_Phase_Approach, 0x18
    .equ LinkedAttackBody_Phase_FollowAndFire, 0x2C
    .equ LinkedAttackBody_Phase_FollowBurstHold, 0x30

    .endif
