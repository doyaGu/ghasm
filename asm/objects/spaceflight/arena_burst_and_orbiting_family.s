/* MODULE OWNERSHIP */
/* @module arena_burst_and_orbiting_family $04B282 $04B5BA */
/* @region m68k_code animation_retire_wrapper_update $04B282 $04B2C8 */
/* @region structured_data animation_retire_wrapper_frame_records $04B2C8 $04B2DA */
/* @region m68k_code aimed_burst_attacker_update $04B2DA $04B366 */
/* @region structured_data aimed_burst_attacker_attack_interval_by_rank $04B366 $04B376 */
/* @region structured_data orbiting_burst_controller_spawn_interval_by_rank $04B376 $04B386 */
/* @region m68k_code aimed_burst_attacker_ranked_burst_count_reader $04B386 $04B398 */
/* @region structured_data aimed_burst_attacker_burst_count_by_rank $04B398 $04B3A8 */
/* @region m68k_code orbiting_burst_controller_update $04B3A8 $04B458 */
/* @region m68k_code orbiting_satellite_controller_update $04B458 $04B488 */
/* @region pointer_table orbiting_satellite_controller_orbit_phase_table $04B488 $04B49C */
/* @region m68k_code orbiting_satellite_controller_orbit_phases $04B49C $04B5BA */
/* @external AwardScore $0035D6 */
/* @external FindFreeRecord_D400 $055FC0 */
/* @external ScriptedAppearance_Update $0561F4 */
/* @external OrbitingRadialBank_Return $04BFA2 */
/* @external TargetingMath_AimAtPlayerToAngle $04C11C */
/* @external OrbitingBank_AllocateFromFixedPool $04BF98 */
/* @external DefeatTransition_ConvertToAnimationWrapper $04C3B8 */
/* @external OrbitingEncounter_GrowOrbitRadius $04BFFE */
/* @external OrbitingEncounter_InitializeCompanionRecord $04C142 */
/* @external RecordLifecycle_RetireCurrent $04C414 */
/* @external ArenaBounds_RetireOutside $04C3EA */
/* @external OrbitingEncounter_SpawnRadialChild $04BFA4 */
/* @external DifficultyProjectile_SpawnAimedShotAtPlayer $04C16E */
/* @external AcceleratingBurstBody_SpawnFromRegisters $04C20C */
/* @external OrbitingEncounter_UpdateCompanionOrbit $04C01C */
/* @external TwoFrameAnimation_Update $04C39E */
/* @external OrbitingInitializer_Record00 $04C4E6 */
/* @external OrbitingInitializer_Record01 $04C4F6 */
/* @external OrbitingInitializer_Record02 $04C506 */
/* @external OrbitingInitializer_Record03 $04C510 */
/* @external OrbitingInitializer_Record04 $04C51A */
/* @external OrbitingInitializer_Apply $04C4AC */
/* @external OrbitingInitializer_ApplyAndAdvance $04C4A8 */
/* @external SoundCommandQueue_Enqueue $003196 */
/* END MODULE OWNERSHIP */
/*
 * Arena burst attacks and orbiting-body variants share the rank-indexed timer
 * loader, post-defeat animation wrapper, and orbit/child initialization.
 * $0448, $0450, $0480, and $0508 are constructed by scene events; $0484
 * reuses the orbit-child initializer from this module.
 * Timeline birth writes selector/integer XY only, plus the satellite delay:
 * X=$1CF, Y=event base + (vertical target Y - camera Y). The C800 allocator
 * does not clear a slot; phase, vitality, fractions and motion are inherited.
 */

    .section .rom.arena_burst_and_orbiting_family,"ax",@progbits

    .global OrbitingChildController_InitializeShared
    .global AnimationRetireWrapper_Update
    .global AimedBurstAttacker_Update
    .global OrbitingBurstController_Update
    .global OrbitingSatelliteController_Update

    .extern AwardScore
    .extern FindFreeRecord_D400
    .extern ScriptedAppearance_Update
    .extern OrbitingRadialBank_Return
    .extern TargetingMath_AimAtPlayerToAngle
    .extern OrbitingBank_AllocateFromFixedPool
    .extern DefeatTransition_ConvertToAnimationWrapper
    .extern OrbitingEncounter_GrowOrbitRadius
    .extern OrbitingEncounter_InitializeCompanionRecord
    .extern RecordLifecycle_RetireCurrent
    .extern ArenaBounds_RetireOutside
    .extern OrbitingEncounter_SpawnRadialChild
    .extern DifficultyProjectile_SpawnAimedShotAtPlayer
    .extern AcceleratingBurstBody_SpawnFromRegisters
    .extern OrbitingEncounter_UpdateCompanionOrbit
    .extern TwoFrameAnimation_Update
    .extern OrbitingInitializer_Record00
    .extern OrbitingInitializer_Record01
    .extern OrbitingInitializer_Record02
    .extern OrbitingInitializer_Record03
    .extern OrbitingInitializer_Record04
    .extern OrbitingInitializer_Apply
    .extern OrbitingInitializer_ApplyAndAdvance
    .extern SoundCommandQueue_Enqueue

    .include "../../gnu/game_ram.inc"
    .include "../../gnu/objects/record_fields.inc"
    .include "../../gnu/objects/selectors.inc"
    .include "../../gnu/objects/orbiting_initializer.inc"
    .include "../../gnu/objects/render_fields.inc"
    .include "../../gnu/objects/collision_fields.inc"
    .include "../../gnu/objects/arena_orbit_fields.inc"

/* @input A5.l record retyped from an arena attacker
 * @input +$5C.w byte offset $00/$06/$0C into the three frame records below
 * @effect advances scripted appearance, installs the selected final frame,
 *         and passes inactive animation records to arena-bounds retirement
 * @trash A0 D0
 * @preserve A5
 * @note End-of-script restores $8100 and the final sprite. Inside the arena it
 *       remains a stationary wrapper; completion alone does not clear its slot.
 *       Motion-X enable doubles as the appearance-running flag. The script
 *       enables both axes, with retained velocity, until the final frame.
 *       Final-frame install preserves vitality/membership and motion values;
 *       CCR is a script return or the bounds check, not completion status.
 */
AnimationRetireWrapper_Update:
    btst  #RecControl_ApplyMotionXBit, recRenderState(a5)
    beq.opt  AnimationRetireWrapper_RetireWhenAnimationInactive
    jsr  ScriptedAppearance_Update.l
    cmpi.w  #RecControl_Retire, recRenderState(a5)
    bne.opt  AnimationRetireWrapper_ReturnAfterAnimationUpdate
    move.w  #RecControl_RenderEnabled|RecControl_CameraLinked, recRenderState(a5)
    movea.l  #AnimationRetireWrapper_FrameRecords, a0
    move.w  AnimationRetireWrapper_FrameOffset(a5), d0
    ext.l  d0
    adda.l  d0, a0
    move.w  (a0)+, recTileAttributes(a5)
    move.w  (a0)+, recSingleSpriteSizeAndLink(a5)
    move.w  (a0)+, recSingleSpriteOffsets(a5)
    move.b  #0xbc, recRenderPriorityBucket(a5)
AnimationRetireWrapper_RetireWhenAnimationInactive:
    bra.w  ArenaBounds_RetireOutside
AnimationRetireWrapper_ReturnAfterAnimationUpdate:
    rts

/*
 * Indexed by $5C(a5), scaled to bytes. Spaceflight's primary resource commands
 * install TileSetA at $D6A0 (tiles $6B5..$6FA) and TileSetB at $8C00
 * (tiles $460..$47F). These final single-sprite frames use those resident runs.
 */
AnimationRetireWrapper_FrameRecords:
    .2byte  0xA6C7,0x0A00,0xF4F4 /* aimed burst: offset $00 */
    .2byte  0xA470,0x0F00,0xF0F0 /* orbiting burst: offset $06 */
    .2byte  0xA6E0,0x0D00,0xF0F8 /* satellite: offset $0C */

/* @input A5.l selector $0448 record constructed by the scene timeline
 * @effect initializes contact presentation, fires aimed bursts using the
 *         running-rank interval/count tables, then converts defeat to $044C
 * @trash A0 A1 D0 D1 D2 D4 D5 D6 D7
 * @preserve A5
 * @note +$4A stores attempts minus one. Full D400 still spends an attempt.
 *       Negative +$4C freezes both timers/count, but keeps animating/culling;
 *       zero allows one final tick/shot. The direct shot entry has no difficulty
 *       gate. Defeat precedes initialization and uses wrapper frame offset zero.
 *       Initial timer 32 fires on the 33rd active tick; intra-burst seed 10
 *       gives 11-tick spacing. Window 544 allows 545 ticks before freezing.
 *       No collision-bit defeat gate; both paths finish with a bounds cull.
 *       CCR is that cull's result, not spawn or defeat status.
 */
AimedBurstAttacker_Update:
    bsr.opt  AimedBurstAttacker_UpdateLifecycleAndDefeat
    bra.w  ArenaBounds_RetireOutside
AimedBurstAttacker_UpdateLifecycleAndDefeat:
    tst.w  recVitality(a5)
    bpl.opt  AimedBurstAttacker_InitializeAttackLifecycle
    move.l  #0x1210, d0 /* 1,210 pts (BCD) */
    jsr  AwardScore.l
    clr.w  AnimationRetireWrapper_FrameOffset(a5)
    bra.w  DefeatTransition_ConvertToAnimationWrapper
AimedBurstAttacker_InitializeAttackLifecycle:
    tst.w  AimedBurstAttacker_AttackPhase(a5)
    bne.opt  AimedBurstAttacker_UpdateBurstTimers
    move.w  #0x220, AimedBurstAttacker_FiringWindow(a5)
    move.w  #0x20, AimedBurstAttacker_AttackTimer(a5)
    bsr.opt  AimedBurstAttacker_LoadBurstCount
    movea.l  #OrbitingInitializer_Record00, a0
    moveq  #OrbitingInitStage_WithContact, d7
    bra.w  OrbitingInitializer_ApplyAndAdvance
AimedBurstAttacker_UpdateBurstTimers:
    tst.w  AimedBurstAttacker_FiringWindow(a5)
    bmi.opt  AimedBurstAttacker_AnimateWhileAttacking
    subq.w  #0x1, AimedBurstAttacker_FiringWindow(a5)
    subq.w  #0x1, AimedBurstAttacker_AttackTimer(a5)
    bpl.opt  AimedBurstAttacker_AnimateWhileAttacking
    bsr.w  DifficultyProjectile_SpawnAimedShotAtPlayer
    move.w  #0xa, AimedBurstAttacker_AttackTimer(a5)
    subq.w  #0x1, AimedBurstAttacker_BurstAttemptsMinusOne(a5)
    bpl.opt  AimedBurstAttacker_AnimateWhileAttacking
    bsr.opt  AimedBurstAttacker_ReloadAttackTimer
    bsr.opt  AimedBurstAttacker_LoadBurstCount
AimedBurstAttacker_AnimateWhileAttacking:
    bra.w  TwoFrameAnimation_Update
AimedBurstAttacker_ReloadAttackTimer:
    movea.l  #AimedBurstAttacker_AttackIntervalByRank, a0
BurstTiming_LoadRankIndexedTimer:
    move.w  RunningRank.w, d0
    move.w  (a0, d0.w), BurstTiming_RecordTimer(a5)
    rts
/* Two parallel eight-entry curves, indexed by RunningRank's even byte offset
 * $00..$0E. Rank_UpdateFromSetting owns that domain; no local clamp is made.
 * Reloads are seeds, so an eligible countdown expires after seed+1 ticks.
 * The two 3x3 attack poses use resident TileSetA tiles $6B5..$6C6.
 */
AimedBurstAttacker_AttackIntervalByRank:
    .2byte  0x0040,0x0038,0x0030,0x002C,0x0028,0x0020,0x001C,0x0018
OrbitingBurstController_SpawnIntervalByRank:
    .2byte  0x0038,0x0034,0x0030,0x0028,0x0024,0x0018,0x0014,0x0010
AimedBurstAttacker_LoadBurstCount:
    movea.l  #AimedBurstAttacker_BurstCountByRank, a0
    move.w  RunningRank.w, d0
    move.w  (a0, d0.w), AimedBurstAttacker_BurstAttemptsMinusOne(a5)
    rts

/*
 * Attempts minus one, indexed by RunningRank's even byte offset $00..$0E.
 */
AimedBurstAttacker_BurstCountByRank:
    .2byte  0x0000,0x0000,0x0001,0x0001,0x0001,0x0002,0x0002,0x0002

/* @input A5.l selector $0450 record constructed by the scene timeline
 * @effect allocates a fixed-pool orbit child, expands its orbit and emits
 *         radial children; hides the linked child on cull or defeat
 * @trash A0 A1 A2 A4 D0 D1 D2 D4 D5 D6 D7
 * @preserve A5
 * @note phase-zero allocation precedes the vitality check. The hide path does
 *       not validate the child selector or pointer, including allocation failure.
 *       A negative vitality update scores BCD 3090, converts the parent, then
 *       hides its child; a final bounds cull may also retire the new wrapper.
 *       CCR is the render comparison or child-retire MOVE, not spawn status.
 */
OrbitingBurstController_Update:
    bsr.opt  OrbitingBurstController_UpdateLifecycleAndDefeat
    bsr.w  ArenaBounds_RetireOutside
    cmpi.w  #RecControl_Retire, recRenderState(a5)
    bne.w  OrbitingRadialBank_Return
OrbitingBurstController_HideOrbitingChild:
    movea.w  OrbitingParent_ChildRecord(a5), a0
    move.w  #RecControl_Retire, recRenderState(a0)
    rts
OrbitingBurstController_UpdateLifecycleAndDefeat:
    tst.w  OrbitingParent_LifecyclePhase(a5)
    beq.opt  OrbitingChildController_InitializeShared
    tst.w  recVitality(a5)
    bpl.opt  OrbitingBurstController_UpdateAliveOrbitLifecycle
    move.l  #0x3090, d0 /* 3,090 pts (BCD) */
    jsr  AwardScore.l
    move.w  #0x6, AnimationRetireWrapper_FrameOffset(a5)
    bsr.w  DefeatTransition_ConvertToAnimationWrapper
    bra.opt  OrbitingBurstController_HideOrbitingChild
OrbitingBurstController_UpdateAliveOrbitLifecycle:
    tst.w  OrbitingParent_LifecyclePhase(a5)
    bne.opt  OrbitingBurstController_UpdateOrbitAndSpawn
/*
 * @input A5.l selector $0450 or $0484 parent record in its initial phase
 * @effect sets orbit fields, allocates and links its fixed-pool child, then
 *         applies initializer record 01; allocation failure retires parent
 * @note +$54 is radius, not an angular step; the effective timer is $20.
 *       Failure keeps the old child pointer. The $0450 public cull/hide tail
 *       still dereferences that pointer, so its caller must seed readable RAM.
 *       GH_FIX_ORBIT_SPAWN_FAILURE points it at the parent first.
 *       Success advances parent phase by four, preserves inherited motion and
 *       writes only child selector/render/priority. Descriptor 01 configures
 *       the PARENT, not that inactive companion. No command/hardware output.
 *       Success returns XNZVC=11001 from descriptor count 1; failure returns
 *       retirement MOVE NZVC=0000 with input X. D0.w is zero only on success.
 * @trash A0 D0 D7
 * @preserve A5
 */
OrbitingChildController_InitializeShared:
    move.w  #0x180, OrbitingParent_UnconsumedInitializerStamp(a5)
    .if GH_FIX_ORBIT_SPAWN_FAILURE
/* Fix: point the child link at the parent itself until a child is allocated.
 * On a full pool the original kept the previous record's link, and the cull
 * tail then retired that unrelated record. This replaces a dead timer store
 * (the timer is set to $20 below). */
.LFix_OrbitSpawnFailure:
    move.w  a5, OrbitingParent_ChildRecord(a5)
    fix_pad .LFix_OrbitSpawnFailure, 6
    .else
    move.w  #0x30, OrbitingParent_SpawnTimer(a5)
    .endif
    move.w  #0x16, OrbitingParent_OrbitRadius(a5)
    clr.w  OrbitingParent_OrbitAngle(a5)
    move.w  #0x20, OrbitingParent_SpawnTimer(a5)
    bsr.w  OrbitingBank_AllocateFromFixedPool
    bne.w  RecordLifecycle_RetireCurrent
    bsr.w  OrbitingEncounter_InitializeCompanionRecord
    movea.l  #OrbitingInitializer_Record01, a0
    moveq  #OrbitingInitStage_WithContact, d7
    bra.w  OrbitingInitializer_ApplyAndAdvance
OrbitingBurstController_UpdateOrbitAndSpawn:
    /* Radius growth suspends the timer. First seed 32 waits 33 ready ticks;
     * later attempts use the live rank curve. CE and reset/reload are consumed
     * on a full D400 pool as well as on a successful partial child birth. */
    bsr.w  TargetingMath_AimAtPlayerToAngle
    bsr.w  OrbitingEncounter_UpdateCompanionOrbit
    bsr.w  OrbitingEncounter_GrowOrbitRadius
    bmi.w  OrbitingRadialBank_Return
    subq.w  #0x1, OrbitingParent_SpawnTimer(a5)
    bpl.w  OrbitingRadialBank_Return
    move.w  #0x10, OrbitingParent_OrbitRadius(a5)
    bsr.w  OrbitingEncounter_SpawnRadialChild
    movea.l  #OrbitingBurstController_SpawnIntervalByRank, a0
    bra.w  BurstTiming_LoadRankIndexedTimer
/* @input A5.l selector $0480 or $0508 record from the scene timeline
 * @effect runs the five-phase animation and attack lifecycle. $0480 spawns
 *         delayed homing chasers; $0508 attempts one accelerating body.
 *         Defeat converts either variant to wrapper frame offset $0C.
 * @note startup preserves the constructor's +$48 delay. Phase 8 installs
 *       display-only records until frame 12 enables contact; phase 10 removes
 *       membership before playing those display frames backward. Hard/Expert
 *       repeat after a fresh $100 delay; Easy/Normal retire. Allocation failure
 *       still advances the active timer. Public bounds run after every phase.
 *       Contact descriptor also restamps vitality, while display-only poses
 *       keep retained contact fields. Defeat precedes initialization, awards
 *       BCD 2424 and does not test collision bit 4. CCR is the final bounds check.
 * @trash A0 A1 D0 D1 D2 D3 D4 D5 D6 D7
 * @preserve A5
 */
OrbitingSatelliteController_Update:
    bsr.opt  OrbitingSatelliteController_HandleDefeatAndDispatch
    bra.w  ArenaBounds_RetireOutside
OrbitingSatelliteController_HandleDefeatAndDispatch:
    tst.w  recVitality(a5)
    bpl.opt  OrbitingSatelliteController_DispatchOrbitPhaseWhenAlive
    move.l  #0x2424, d0 /* 2,424 pts (BCD) */
    jsr  AwardScore.l
    move.w  #0xc, AnimationRetireWrapper_FrameOffset(a5)
    bra.w  DefeatTransition_ConvertToAnimationWrapper
OrbitingSatelliteController_DispatchOrbitPhaseWhenAlive:
    movea.w  OrbitingSatelliteController_OrbitPhase(a5), a0
    movea.l  OrbitingSatelliteLifecycle_OrbitPhaseTable(pc, a0.w), a0
    jmp  (a0)

OrbitingSatelliteLifecycle_OrbitPhaseTable:
    .4byte  OrbitingSatelliteLifecycle_InitializeHiddenSatellite /* phase $00 */
    .4byte  OrbitingSatelliteLifecycle_WaitInitialPhaseTimer /* phase $04 */
    .4byte  OrbitingSatelliteLifecycle_AnimateSatellitePhase /* phase $08 */
    .4byte  OrbitingSatelliteLifecycle_EmitChildEffect /* phase $0C */
    .4byte  OrbitingSatelliteLifecycle_RepeatOrRetireByDifficulty /* phase $10 */

OrbitingSatelliteLifecycle_InitializeHiddenSatellite:
    /* Partial scene birth supplies selector/XY/+48 only. Phase, vitality,
     * membership and motion remain slot data; hidden does not disable contact. */
    addq.w  #0x4, OrbitingSatelliteController_OrbitPhase(a5)
    move.w  #RecControl_CameraLinked, recRenderState(a5)
OrbitingSatelliteLifecycle_ReturnWhilePhaseTimerActive:
    rts
OrbitingSatelliteLifecycle_WaitInitialPhaseTimer:
    subq.w  #0x1, OrbitingSatelliteLifecycle_EntryDelay(a5)
    bpl.opt  OrbitingSatelliteLifecycle_ReturnWhilePhaseTimerActive
    addq.w  #0x4, OrbitingSatelliteController_OrbitPhase(a5)
    clr.w  OrbitingSatelliteLifecycle_AnimationPhase(a5)
    rts
OrbitingSatelliteLifecycle_AnimateSatellitePhase:
    /* Forward indices 1..5 use 02, 6..11 use 03, 12 installs contact 04.
     * The active timer starts next update, not in this phase-changing call. */
    addq.w  #0x1, OrbitingSatelliteLifecycle_AnimationPhase(a5)
    cmpi.w  #0xc, OrbitingSatelliteLifecycle_AnimationPhase(a5)
    bmi.opt  OrbitingSatelliteLifecycle_ApplyPhaseAnimationRecord
    addq.w  #0x4, OrbitingSatelliteController_OrbitPhase(a5)
    move.w  #0x100, OrbitingSatelliteLifecycle_AnimationTimer(a5)
OrbitingSatelliteLifecycle_ApplyPhaseAnimationRecord:
    moveq  #OrbitingInitStage_DisplayOnly, d7
    movea.l  #OrbitingInitializer_Record02, a0
    cmpi.w  #0x6, OrbitingSatelliteLifecycle_AnimationPhase(a5)
    bmi.w  OrbitingInitializer_Apply
    movea.l  #OrbitingInitializer_Record03, a0
    cmpi.w  #0xc, OrbitingSatelliteLifecycle_AnimationPhase(a5)
    bmi.w  OrbitingInitializer_Apply
    moveq  #OrbitingInitStage_WithContact, d7
    movea.l  #OrbitingInitializer_Record04, a0
    bra.w  OrbitingInitializer_Apply
OrbitingSatelliteLifecycle_EmitChildEffect:
    /* Old timer 151..128 is a 24-update window. $0480 gets three eighth-frame
     * attempts; $0508 gets only timer 151. Its initial motion/vertical accel
     * are zero, X acceleration +$6000, startup delay zero. Failure is spent. */
    cmpi.w  #0x80, OrbitingSatelliteLifecycle_AnimationTimer(a5)
    bmi.opt  OrbitingSatelliteLifecycle_AdvanceAnimationTimer
    cmpi.w  #0x98, OrbitingSatelliteLifecycle_AnimationTimer(a5)
    bpl.opt  OrbitingSatelliteLifecycle_AdvanceAnimationTimer
    cmpi.w  #ObjectSelector_OrbitingSatelliteController, recType(a5)
    beq.opt  OrbitingSatelliteLifecycle_SpawnDelayedHomingChaserForOrbitingSatellite
    cmpi.w  #0x97, OrbitingSatelliteLifecycle_AnimationTimer(a5)
    bne.opt  OrbitingSatelliteLifecycle_AdvanceAnimationTimer
    moveq  #0, d7
    move.l  d7, d3
    move.l  d7, d4
    move.l  #0x6000, d5
    move.l  d7, d6
    bsr.w  AcceleratingBurstBody_SpawnFromRegisters
    bra.opt  OrbitingSatelliteLifecycle_AdvanceAnimationTimer
/* Every eighth scene frame: one D400 attempt. Birth seeds selector/integer XY
 * and full X motion +2, retaining phase, fractions and Y motion. No retry or
 * queue write on failure; success queues $CA before the parent's timer tick.
 */
OrbitingSatelliteLifecycle_SpawnDelayedHomingChaserForOrbitingSatellite:
    move.w  SceneFrameCounter.w, d0
    andi.w  #0x7, d0
    bne.opt  OrbitingSatelliteLifecycle_AdvanceAnimationTimer
    jsr  FindFreeRecord_D400.l
    bne.opt  OrbitingSatelliteLifecycle_AdvanceAnimationTimer
    move.w  #ObjectSelector_DelayedHomingChaser, recType(a0)
    move.w  recScreenX(a5), recScreenX(a0)
    move.w  recScreenY(a5), recScreenY(a0)
    move.l  #0x20000, recMotionX(a0)
    move.b  #0xca, d0
    jsr  SoundCommandQueue_Enqueue.l
OrbitingSatelliteLifecycle_AdvanceAnimationTimer:
    subq.w  #0x1, OrbitingSatelliteLifecycle_AnimationTimer(a5)
    bpl.w  OrbitingSatelliteLifecycle_ReturnWhilePhaseTimerActive
    addq.w  #0x4, OrbitingSatelliteController_OrbitPhase(a5)
    move.w  #0xb, OrbitingSatelliteLifecycle_AnimationPhase(a5)
    clr.b  recCollisionMembership(a5)
    rts
OrbitingSatelliteLifecycle_RepeatOrRetireByDifficulty:
    /* Entry index 11 is decremented before display: reverse indices 10..0,
     * then one underflow call. Seed $100 on repeat waits 257 updates. */
    subq.w  #0x1, OrbitingSatelliteLifecycle_AnimationPhase(a5)
    bpl.w  OrbitingSatelliteLifecycle_ApplyPhaseAnimationRecord
    cmpi.w  #Difficulty_Hard, DifficultySetting.w
    bmi.opt  OrbitingSatelliteLifecycle_RetireAfterLowDifficultySequence
    move.w  #OrbitingSatelliteLifecycle_Phase_WaitInitialPhaseTimer, OrbitingSatelliteController_OrbitPhase(a5)
    move.w  #RecControl_CameraLinked, recRenderState(a5)
    move.w  #0x100, OrbitingSatelliteLifecycle_EntryDelay(a5)
    rts
OrbitingSatelliteLifecycle_RetireAfterLowDifficultySequence:
    move.w  #RecControl_Retire, recRenderState(a5)
    rts
