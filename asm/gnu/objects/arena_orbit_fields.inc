/* Shared $0450/$0484 orbit parent and $0480/$0508 satellite views. */
    .ifndef GUNSTAR_GNU_ARENA_ORBIT_FIELDS_INC
    .set GUNSTAR_GNU_ARENA_ORBIT_FIELDS_INC,1

    .equ OrbitingParent_LifecyclePhase, 0x04
    /* OrbitingEncounter_PrimaryPhaseDispatchTable entries, by handler. */
    .equ OrbitingEncounter_Phase_InitializeOrbitingChild, 0x00
    .equ OrbitingEncounter_Phase_WaitForSceneEvent, 0x04
    .equ OrbitingEncounter_Phase_ExpandOrbitAndSpawnRadial, 0x08
    .equ OrbitingEncounter_Phase_SpawnRandomBurstEffects, 0x0C
    .equ OrbitingEncounter_Phase_RetireAndSetScenePhase, 0x10
    .equ OrbitingParent_SpawnTimer, 0x48
    .equ OrbitingParent_ChildRecord, 0x4E
    .equ OrbitingParent_OrbitRadius, 0x54
    .equ OrbitingParent_OrbitAngle, 0x56
    /* The initializer also stamps +$4C=$180; neither primary owner reads it.
     * Do not confuse it with radius or the countdown record's pattern phase.
     */
    .equ OrbitingParent_UnconsumedInitializerStamp, 0x4C

    .equ AimedBurstAttacker_AttackPhase, 0x04
    .equ AimedBurstAttacker_AttackTimer, 0x48
    .equ AimedBurstAttacker_BurstAttemptsMinusOne, 0x4A
    .equ AimedBurstAttacker_FiringWindow, 0x4C
    /* Both rank-timer consumers use +$48, with separate gameplay meanings. */
    .equ BurstTiming_RecordTimer, 0x48
    .equ AnimationRetireWrapper_FrameOffset, 0x5C

    .equ OrbitingSatelliteController_OrbitPhase, 0x04
    /* OrbitingSatelliteLifecycle_OrbitPhaseTable entries, by handler. */
    .equ OrbitingSatelliteLifecycle_Phase_InitializeHiddenSatellite, 0x00
    .equ OrbitingSatelliteLifecycle_Phase_WaitInitialPhaseTimer, 0x04
    .equ OrbitingSatelliteLifecycle_Phase_AnimateSatellitePhase, 0x08
    .equ OrbitingSatelliteLifecycle_Phase_EmitChildEffect, 0x0C
    .equ OrbitingSatelliteLifecycle_Phase_RepeatOrRetireByDifficulty, 0x10
    /* +$48 is a countdown in phase 4, an animation index in phases 8/10. */
    .equ OrbitingSatelliteLifecycle_EntryDelay, 0x48
    .equ OrbitingSatelliteLifecycle_AnimationPhase, 0x48
    .equ OrbitingSatelliteLifecycle_AnimationTimer, 0x4A

    .equ RadialChild_LifecyclePhase, 0x04
    .equ RadialBurstChild_RingCooldownFrames, 0x56

    .endif
