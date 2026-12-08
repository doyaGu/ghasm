/* Timeline birth/update contracts for shared projectile emitters.
 * Constructors write only their listed fields; an empty selector is not a
 * cleared record. Phase-zero consumers require the scheduler-cleared phase.
 */
    .ifndef GUNSTAR_GNU_SCENE_PROJECTILE_FIELDS_INC
    .set GUNSTAR_GNU_SCENE_PROJECTILE_FIELDS_INC,1

    .equ DifficultyProjectileEmitter_StartupTimer, 0x48
    .equ DifficultyProjectileEmitter_SpawnCooldown, 0x4A
    .equ AlternatingProjectileEmitter_SpawnCooldown, 0x4A
    .equ AlternatingProjectileEmitter_SpawnVariant, 0x4C

    /* Scene births select a schedule in +$06; only fixed DFA0 explicitly
     * clears +$04. Pair phases count attempts, final phase counts every call.
     * Extended pairs decrement the fixed parent's +$5C before allocating.
     * Sweep children sample that word on lane setup, not at birth, without
     * checking the parent selector; retirement/reuse can change their target.
     */
    .equ BurstPairScheduler_BurstSequencePhase, 0x04
    .equ BurstPairScheduler_InitialLifecyclePhase, 0x06
    .equ BurstPairScheduler_Phase_SpawnShort, 0x04
    .equ BurstPairScheduler_Phase_SpawnMedium, 0x08
    .equ BurstPairScheduler_Phase_SpawnLong, 0x0C
    .equ BurstPairScheduler_Phase_SpawnExtended, 0x10
    .equ BurstPairScheduler_Phase_SpawnFinal, 0x14
    .equ BurstPairScheduler_BurstTimer, 0x48
    .equ BurstPairScheduler_PairAttempts, 0x56
    .equ BurstPairScheduler_FinalLifetimeUpdates, 0x56
    .equ BurstPairScheduler_ExtendedBurstOffset, 0x5C
    .equ BurstPairScheduler_FixedExtendedRecord, ObjectPoolDE80Start+3*ObjectRecordSize
    .equ BurstPairScheduler_FixedSweepOffset, BurstPairScheduler_FixedExtendedRecord+BurstPairScheduler_ExtendedBurstOffset

    /* Birth writes selector/+06 only. Phase zero copies the requested path,
     * clears integer XY and installs descriptor 0C; it does not run the lane
     * setup yet. Fractions, motion, heading and collision status/policy survive.
     * Wander phase $7C counts down without moving; $80 resumes steering.
     */
    .equ BurstPathProjectile_PathPhase, 0x04
    .equ BurstPathProjectile_InitialLifecyclePhase, 0x06
    .equ BurstPathProjectile_SweepTargetX, 0x4E
    .equ BurstPathProjectile_HeadingAngle, 0x56
    .equ BurstPathProjectile_WanderTimer, 0x5C

    /* Fixed-pool birth supplies integer XY only. +48 pauses all local motion;
     * its underflow seeds +4A=32 and consumes the first travel tick. Travel
     * underflow flips direction, moves once and seeds a pause of 8..71 calls.
     * This consumer samples the shared PRNG but never advances it.
     */
    .equ WanderingEntryParticle_EntryPhase, 0x04
    .equ WanderingEntryParticle_PauseTimer, 0x48
    .equ WanderingEntryParticle_TravelTimer, 0x4A
    .equ WanderingEntryParticle_MovingRight, 0x4C

    /* Alternating emitter birth selects phase 4 in +$06 but keeps +$04.
     * Phase zero copies that selection and clears the launch timer. Active
     * launch checks the old timer: seed 64 gives 65 decrement-only calls,
     * then a ready call. Defeat later replaces +$48 with an appearance pointer.
     */
    .equ AlternatingSideLauncher_LifecyclePhase, 0x04
    .equ AlternatingSideLauncher_InitialLifecyclePhase, 0x06
    .equ AlternatingSideLauncher_ProjectileLaunchTimer, 0x48
    .equ AlternatingSideLauncher_Phase_Active, 0x04

    /* Fixed DE80 events reset phase/render, not the cooldown at +$50.
     * Phase zero clears that cooldown; +$4C selects the horizontal entry side.
     */
    .equ TimedBurstEmitter_LifecyclePhase, 0x04
    .equ TimedBurstEmitter_SpawnTimer, 0x48
    .equ TimedBurstEmitter_SpawnSide, 0x4C
    .equ TimedBurstEmitter_ChildSpawnGate, 0x4E
    .equ TimedBurstEmitter_SpawnCooldown, 0x50

    /* Birth seeds frame&3, consumed once to select startup record 08/09/0A.
     * It is not a delay: initialization advances phase on that same call.
     * Phase 4 may redirect on collision bit 5; phase 8 cannot redirect again.
     */
    .equ RandomTrajectoryBody_LifecyclePhase, 0x04
    .equ RandomTrajectoryBody_StartupFramePhase, 0x48

    /* Countdown support birth supplies startup delay and flight lifetime.
     * Flight replaces +$48 with the appearance script on expiry; +$4C is
     * an angular table index, not the orbit companion's radius.
     */
    .equ SineSteeringProjectile_LifecyclePhase, 0x04
    .equ SineSteeringProjectile_StartupOrAppearanceScript, 0x48
    .equ SineSteeringProjectile_VisibilityGateByte, 0x49
    .equ SineSteeringProjectile_ExpiryTimer, 0x4A
    .equ SineSteeringProjectile_MotionPhase, 0x4C

    /* Birth supplies initial full motion, then a startup delay at +$48 and
     * full LONG accelerations at +$4C/$50. Phase 4 underflow stops motion;
     * phase 8 adds acceleration on 17 calls, including timer 0 -> -1.
     * Defeat reuses +$48 as a pointer and retains the current motion.
     */
    .equ AcceleratingBurstBody_LifecyclePhase, 0x04
    .equ AcceleratingBurstBody_StartupDelay, 0x48
    .equ AcceleratingBurstBody_DefeatAppearance, 0x48
    .equ AcceleratingBurstBody_AccelerationTimer, 0x4A
    .equ AcceleratingBurstBody_AccelerationX, 0x4C
    .equ AcceleratingBurstBody_AccelerationY, 0x50
    .equ AcceleratingBurstBody_SpawnCooldown, 0x5E

    /* Satellite birth supplies integer XY and full X motion only. Phase zero
     * installs record 07 and seeds a 96-call targeting window, retaining Y
     * motion, fractions and contact status. Negative window values keep the
     * heading/vertical speed; the word still decrements and can wrap positive.
     * Defeat replaces +$48 with the shared appearance-script pointer.
     */
    .equ DelayedHomingChaser_TargetingDelayOrDefeatAppearance, 0x48
    .equ DelayedHomingChaser_LifecyclePhase, 0x04

    /* Hard/Expert fan birth seeds +$56=$1C and full XY motion. Descriptor
     * installation preserves that timer. Travel decrements by one; expiry
     * resets the same word to $18 for a stationary, two-per-call animation.
     * +$48 is unused until contact converts the record to an appearance.
     */
    .equ TimedReleaseProjectile_LifecyclePhase, 0x04
    .equ TimedReleaseProjectile_PhaseTimer, 0x56
    .equ TimedReleaseProjectile_TravelLifetime, TimedReleaseProjectile_PhaseTimer
    .equ TimedReleaseProjectile_PostFlightAnimationTimer, TimedReleaseProjectile_PhaseTimer
    .equ TimedReleaseProjectile_Phase_InstallInitialRecord, 0x00
    .equ TimedReleaseProjectile_Phase_TravelAndCollision, 0x04
    .equ TimedReleaseProjectile_Phase_PostFlightRelease, 0x08

    /* Phase zero installs visuals/contact/damage, preserving motion/lifetime.
     * Defeat converts +$48 into the shared appearance-script pointer.
     */
    .equ LifetimeBurstEmitter_LifecyclePhase, 0x04
    .equ LifetimeBurstEmitter_Lifetime, 0x48
    .equ LifetimeBurstEmitter_DefeatAppearance, 0x48

    /* Side-fragment birth seeds startup timer 2, but only the left
     * branch seeds the angle ($100); the right branch retains it. Activation
     * replaces these WORDs with sine/cosine >> 1 acceleration, not velocity.
     * Split children retain full motion and position fractions; their phase
     * is incremented by four, not reset. Contact reuses the pair as a pointer.
     */
    .equ AngleBurstFragment_LifecyclePhase, 0x04
    .equ AngleBurstFragment_StartupAngle, 0x48
    .equ AngleBurstFragment_StartupTimer, 0x4A
    .equ AngleBurstFragment_AccelerationY, 0x48
    .equ AngleBurstFragment_AccelerationX, 0x4A
    .equ AngleBurstFragment_DefeatAppearance, 0x48

    /* Reverse birth negates both full parent motions and seeds 64. Every
     * update ticks before contact; normal expiry is the 65th update. Birth
     * preserves phase/fractions, which this handler does not consume.
     */
    .equ ReversedBurstProjectile_Lifetime, 0x4A
    .equ ReversedBurstProjectile_LifecyclePhase, 0x04
    .equ ReversedBurstProjectile_DefeatAppearance, 0x48

    /* Timeline events select a formation phase; phase zero clears both clocks.
     * Column/side children request aim via +$06=1. Ring birth retains +$06;
     * a cleared zero preserves its supplied velocity at activation.
     */
    .equ FormationPatternSpawner_FormationPhase, 0x04
    /* FormationPatternSpawner_FormationPhaseTable entries, by handler. */
    .equ FormationPatternSpawner_FormationPhase_InitializeFormationSpawner, 0x00
    .equ FormationPatternSpawner_FormationPhase_SpawnLeftColumnFormation, 0x04
    .equ FormationPatternSpawner_FormationPhase_SpawnCenterColumnFormation, 0x08
    .equ FormationPatternSpawner_FormationPhase_SpawnRightColumnFormation, 0x0C
    .equ FormationPatternSpawner_FormationPhase_SpawnShortColumnFormation, 0x10
    .equ FormationPatternSpawner_FormationPhase_SpawnTargetedRingFormation, 0x14
    .equ FormationPatternSpawner_FormationPhase_SpawnRandomRingFormation, 0x18
    .equ FormationPatternSpawner_FormationPhase_SpawnFixedRingFormation, 0x1C
    .equ FormationPatternSpawner_FormationPhase_SpawnTimedSideEntries20, 0x20
    .equ FormationPatternSpawner_FormationPhase_SpawnTimedSideEntries24, 0x24
    .equ FormationPatternSpawner_InitialLifecyclePhase, 0x06
    .equ FormationPatternSpawner_SpawnCooldown, 0x48
    .equ FormationPatternSpawner_ElapsedFrames, 0x4A
    .equ AimedFormationProjectile_FormationPhase, 0x04
    .equ AimedFormationProjectile_AimOnActivation, 0x06
    .equ AimedFormationProjectile_ActivationTimer, 0x48
    .equ AimedFormationProjectile_ChildSpawnTimer, 0x56

    .endif
