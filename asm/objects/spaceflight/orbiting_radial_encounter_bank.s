/* MODULE OWNERSHIP */
/* @module orbiting_radial_encounter_bank $04B9B2 $04C11C */
/* @region m68k_code orbiting_encounter_update $04B9B2 $04BA26 */
/* @region pointer_table orbiting_encounter_primary_phase_dispatch_table $04BA26 $04BA3A */
/* @region m68k_code orbiting_encounter_primary_phase_handlers $04BA3A $04BC00 */
/* @region pointer_table orbiting_encounter_secondary_phase_dispatch_table $04BC00 $04BC48 */
/* @region m68k_code orbiting_encounter_secondary_phase_handlers $04BC48 $04BCEC */
/* @region structured_data orbiting_encounter_quadrant_spawn_offsets $04BCEC $04BCFC */
/* @region m68k_code orbiting_encounter_secondary_spawn_cadence_handlers $04BCFC $04C0DC */
/* @region structured_data orbiting_child_orbit_animation_records $04C0DC $04C11C */
/* @external AppearanceScript_BurstPal0 $05639C */
/* @external AppearanceScript_BurstPal0Flicker $0563EE */
/* @external AwardScore $0035D6 */
/* @external FindFreeRecord_CheckCurrentAndNext3 $0560B4 */
/* @external FindFreeRecord_D400 $055FC0 */
/* @external OrbitingChildController_InitializeShared $04B3F8 */
/* @external PickTargetPlayerByFrameBit $029E9C */
/* @external RequestSoundCAEveryEighthFrame $02A262 */
/* @external SoundCommandQueue_Enqueue $003196 */
/* @external SineTable $02977C */
/* @external CosineTable $0297FC */
/* @external OrbitingInitializer_ApplyAndAdvance $04C4A8 */
/* @external OrbitingInitializer_Record01 $04C4F6 */
/* @external TargetingMath_AimAtPlayerToAngle $04C11C */
/* @external DifficultyProjectile_SpawnAimedShotOnExpert $04C164 */
/* @external RadialProjectile_SpawnAimedAtPlayer $04C2B8 */
/* @external ArenaBounds_RetireOutside $04C3EA */
/* @external AimedProjectile_Allocate $04C41C */
/* END MODULE OWNERSHIP */
/*
 * OrbitingEncounter ($0484) owns a five-phase orbit/defeat lifecycle. This
 * physical bank also implements SceneCountdownPattern's independent
 * eighteen-phase spawn schedule and quadrant offsets for the countdown
 * controller. The encounter never dispatches that schedule.
 *
 * The shared targeting, projectile, motion, and retirement routines used by
 * this encounter and the Plane-B/angle-follow controllers live in
 * arena_pattern_record_support.s. The staged descriptor initializer and the
 * radial-child lifecycle also have separate owners.
 */

    .section .rom.orbiting_radial_encounter_bank,"ax",@progbits

    .global OrbitingBank_HandleDefeatOrCull
    .global OrbitingBank_PlayDefeatSoundAndSpawnExpertShot
    .global OrbitingBank_ConvertToDefeatAppearance
    .global SceneCountdownPattern_Update
    .global OrbitingBank_AllocateFromFixedPool
    .global OrbitingRadialBank_Return
    .global OrbitingEncounter_SpawnRadialChild
    .global OrbitingEncounter_GrowOrbitRadius
    .global OrbitingEncounter_UpdateCompanionOrbit
    .global OrbitingEncounter_Update


    .extern AppearanceScript_BurstPal0
    .extern AppearanceScript_BurstPal0Flicker
    .extern AwardScore
    .extern FindFreeRecord_CheckCurrentAndNext3
    .extern FindFreeRecord_D400
    .extern OrbitingChildController_InitializeShared
    .extern PickTargetPlayerByFrameBit
    .extern RequestSoundCAEveryEighthFrame
    .extern SoundCommandQueue_Enqueue
    .extern OrbitingInitializer_ApplyAndAdvance
    .extern OrbitingInitializer_Record01
    .extern TargetingMath_AimAtPlayerToAngle
    .extern DifficultyProjectile_SpawnAimedShotOnExpert
    .extern RadialProjectile_SpawnAimedAtPlayer
    .extern ArenaBounds_RetireOutside
    .extern AimedProjectile_Allocate

    .extern SineTable
    .extern CosineTable
    .include "../../gnu/shared_routines.inc"
    .include "../../gnu/game_ram.inc"
    .include "../../gnu/stages/spaceflight.inc"
    .include "../../gnu/objects/record_fields.inc"
    .include "../../gnu/objects/render_fields.inc"
#include "../../gnu/objects/collision_fields.inc"
    .include "../../gnu/objects/selectors.inc"
    .include "../../gnu/objects/orbiting_initializer.inc"
    .include "../../gnu/objects/arena_orbit_fields.inc"
    .include "../../gnu/objects/countdown_fields.inc"
    .include "../../gnu/objects/scene_projectile_fields.inc"
    .include "../../gnu/banner_modes.inc"
    .include "../../gnu/hardware/vdp.inc"
    .include "../../gnu/trig_wave.inc"

    .equ SharedRecord_LifecyclePhase, 0x04
    .equ SharedRecord_AppearanceScript, 0x48

    /* DE80 is the countdown display; DEE0 is the separately replaced support.
     * The word comparison includes the display's leading byte before minutes.
     */
    .equ SceneCountdownPattern_DisplayMinutesWord, ObjectPoolDE80Start+countdownDisplayCounterDigits
    .equ SceneCountdownPattern_DisplaySecondsBcd, ObjectPoolDE80Start+countdownDisplaySecondsBcd

/* @input A5.l $0484 parent; linked word pointer must address readable RAM
 * @input D7.w incoming target angle used in phase 4
 * @effect updates linked companion, allocates attacks/effects, publishes boss
 *         banner and score; defeat retypes companion and terminal phase marks
 *         parent for retirement and advances Spaceflight timeline to $3C
 * @note phase 4 forwards incoming D7.w to the orbit angle-correction helper;
 *       phase 8 computes a target angle first. No bounds cull at this entry.
 *       Defeat is checked only in phases >=8; terminal retirement releases
 *       the Spaceflight timeline rather than clearing the parent here.
 * @trash A0 A1 A2 A4 D0 D1 D2 D5 D6 D7
 * @preserve A5
 */
OrbitingEncounter_Update:
    cmpi.w  #OrbitingEncounter_Phase_ExpandOrbitAndSpawnRadial, OrbitingParent_LifecyclePhase(a5)
    bmi.opt  OrbitingEncounter_DispatchPrimaryPhase
    tst.w  recVitality(a5)
    bpl.opt  OrbitingEncounter_DispatchPrimaryPhase
    move.l  #0x21999, d0 /* 21,999 pts (BCD) */
    jsr  AwardScore.l
    move.w  #OrbitingEncounter_Phase_SpawnRandomBurstEffects, OrbitingParent_LifecyclePhase(a5)
    move.w  #0x7f, OrbitingParent_SpawnTimer(a5)
    moveq  #0, d0
    move.w  d0, recRenderState(a5)
    move.w  d0, recVitality(a5)
    move.b  d0, recCollisionMembership(a5)
    movea.w  OrbitingParent_ChildRecord(a5), a0
    move.w  recScreenX(a5), recScreenX(a0)
    move.w  recScreenY(a5), recScreenY(a0)
    movem.l  a5, -(a7)
    movea.w  OrbitingParent_ChildRecord(a5), a5
    movea.l  #OrbitingInitializer_Record01, a0
    moveq  #OrbitingInitStage_DisplayOnly, d7
    bsr.w  OrbitingInitializer_ApplyAndAdvance
    move.w  #0x470|VDP_TilePriority|VDP_TilePalette1, recTileAttributes(a5)
    move.w  #ObjectSelector_AnimationRetireWrapper, recType(a5)
    movem.l  (a7)+, a5
OrbitingEncounter_DispatchPrimaryPhase:
    movea.w  OrbitingParent_LifecyclePhase(a5), a0
    movea.l  OrbitingEncounter_PrimaryPhaseDispatchTable(pc, a0.w), a0
    jmp  (a0)

OrbitingEncounter_PrimaryPhaseDispatchTable:
    .4byte  OrbitingEncounter_InitializeOrbitingChild /* lifecycle phase $00 */
    .4byte  OrbitingEncounter_WaitForSceneEvent /* lifecycle phase $04 */
    .4byte  OrbitingEncounter_ExpandOrbitAndSpawnRadial /* lifecycle phase $08 */
    .4byte  OrbitingEncounter_SpawnRandomBurstEffects /* lifecycle phase $0C */
    .4byte  OrbitingEncounter_RetireAndSetScenePhase /* lifecycle phase $10 */

OrbitingEncounter_InitializeOrbitingChild:
    bra.w  OrbitingChildController_InitializeShared
OrbitingEncounter_WaitForSceneEvent:
    /* Any nonzero event byte qualifies, not specifically bit 7. */
    bsr.w  OrbitingEncounter_UpdateCompanionOrbit
    tst.b  SceneEventFlags.w
    beq.w  OrbitingEncounter_ReturnFromPrimaryPhase
    tst.w  BannerMode.w
    bne.w  OrbitingEncounter_ReturnFromPrimaryPhase
    addq.w  #0x4, OrbitingParent_LifecyclePhase(a5)
    move.w  #0x30, OrbitingParent_SpawnTimer(a5)
    move.w  #0x7ce, recVitality(a5)
    move.w  #BannerMode_BossBarBegin, BannerMode.w
    move.w  a5, BannerBossRecord.w
OrbitingEncounter_ReturnFromOrbitGrowth:
    rts
OrbitingEncounter_ExpandOrbitAndSpawnRadial:
    bsr.w  OrbitingEncounter_TrySpawnAimedRadialProjectile
    bsr.w  TargetingMath_AimAtPlayerToAngle
    bsr.w  OrbitingEncounter_UpdateCompanionOrbit
    bsr.w  OrbitingEncounter_GrowOrbitRadius
    bmi.opt  OrbitingEncounter_ReturnFromOrbitGrowth
    subq.w  #0x1, OrbitingParent_SpawnTimer(a5)
    bpl.w  OrbitingRadialBank_Return
    move.w  #0x40, OrbitingParent_SpawnTimer(a5)
    move.w  #0x10, OrbitingParent_OrbitRadius(a5)
    bsr.opt  OrbitingEncounter_SpawnDifficultySelectedRadialProjectile
    bra.w  OrbitingEncounter_SpawnTimedReleaseProjectileFan
OrbitingEncounter_SpawnRandomBurstEffects:
    /* Defeat seed $7F is decremented in the same update. 128 calls through
     * underflow; 127 nonexpired calls may burst, then a 65-call exit delay. */
    subq.w  #0x1, OrbitingParent_SpawnTimer(a5)
    bpl.opt  OrbitingEncounter_SpawnRandomBurst
    addq.w  #0x4, OrbitingParent_LifecyclePhase(a5)
    move.w  #0x40, OrbitingParent_SpawnTimer(a5)
    rts
OrbitingEncounter_SpawnRandomBurst:
    jsr  RequestSoundCAEveryEighthFrame.l
    btst  #SceneFrame_ParityBit, SceneFrameCounter_LowByte.w
    bne.opt  OrbitingEncounter_ReturnFromPrimaryPhase
    jsr  FindFreeRecord_D400.l
    bne.opt  OrbitingEncounter_ReturnFromPrimaryPhase
    move.w  #ObjectSelector_ScriptedAppearance, recType(a0)
    move.l  #AppearanceScript_BurstPal0, SharedRecord_AppearanceScript(a0)
    move.b  RandomState.w, d0
    andi.w  #0x1f, d0
    move.w  recScreenX(a5), d1
    subi.w  #0x10, d1
    add.w  d1, d0
    move.w  d0, recScreenX(a0)
    move.b  RandomState_Byte1.w, d0
    andi.w  #0x1f, d0
    move.w  recScreenY(a5), d1
    subi.w  #0x10, d1
    add.w  d1, d0
    move.w  d0, recScreenY(a0)
OrbitingEncounter_ReturnFromPrimaryPhase:
    rts
OrbitingEncounter_RetireAndSetScenePhase:
    subq.w  #0x1, OrbitingParent_SpawnTimer(a5)
    bpl.w  OrbitingEncounter_ReturnFromOrbitGrowth
    move.w  #RecControl_Retire, recRenderState(a5)
    /* Release Spaceflight's timeline wait after this encounter retires. */
    move.w  #SceneEventTimelineController_PhaseAfterOrbitingEncounter, Spaceflight_TimelinePhase.w
    rts
/*
 * Spawn the radial type-$0454 record on Easy, or randomly alternate between
 * type $0454 and type $0500 on higher difficulties.
 */
OrbitingEncounter_SpawnDifficultySelectedRadialProjectile:
    tst.w  DifficultySetting.w
    beq.w  OrbitingEncounter_SpawnRadialChild
    btst  #0x0, RandomState_Byte1.w
    bne.w  OrbitingEncounter_SpawnRadialChild
    move.w  #ObjectSelector_RadialBurstChild, d7
    bra.w  OrbitingEncounter_SpawnRadialRecordAtAngle
/*
 * While the selected player remains left of X=$0100, spawn an aimed RadialProjectile
 * record once every sixteen frames.
 */
OrbitingEncounter_TrySpawnAimedRadialProjectile:
    jsr  PickTargetPlayerByFrameBit.l
    cmpi.w  #0x100, recScreenX(a0)
    bpl.opt  OrbitingEncounter_TrySpawnAimedRadialProjectile_Return
    move.w  SceneFrameCounter.w, d0
    andi.w  #0xf, d0
    beq.w  RadialProjectile_SpawnAimedAtPlayer
OrbitingEncounter_TrySpawnAimedRadialProjectile_Return:
    rts
/* Hard/Expert only: four D400 attempts, stop at first failure with no rollback.
 * Full X motion is -0.5; Y motion is -3/-1/+1/+3. Birth writes only selector,
 * timer and integer XY/motion; phase/fractions remain allocator-slot data.
 * A scheduler-cleared phase is required for record-0F installation.
 */
OrbitingEncounter_SpawnTimedReleaseProjectileFan:
    cmpi.w  #Difficulty_Hard, DifficultySetting.w
    bmi.opt  OrbitingEncounter_ReturnAfterTimedReleaseProjectileFan
    move.l  #-0x30000, d5
    moveq  #3, d7
OrbitingEncounter_SpawnTimedReleaseProjectileFanLoop:
    jsr  FindFreeRecord_D400.l
    bne.opt  OrbitingEncounter_ReturnAfterTimedReleaseProjectileFan
    move.w  #ObjectSelector_TimedReleaseProjectile, recType(a0)
    move.w  #0x1c, TimedReleaseProjectile_TravelLifetime(a0)
    move.w  recScreenX(a5), recScreenX(a0)
    move.w  recScreenY(a5), recScreenY(a0)
    move.l  d5, recMotionY(a0)
    move.l  #-0x8000, recMotionX(a0)
    addi.l  #0x20000, d5
    dbra  d7, OrbitingEncounter_SpawnTimedReleaseProjectileFanLoop
OrbitingEncounter_ReturnAfterTimedReleaseProjectileFan:
    rts
/* Collision bit 4 converts immediately, even with nonnegative vitality, and
 * skips score, DD and the Expert shot. Otherwise negative vitality awards
 * score then takes that sound/shot/conversion route; living records only cull.
 * @input A5.l current record
 * @input D0.l packed-BCD award used on unsuppressed defeat
 * @effect may award score, publish sound, allocate Expert shot, convert A5
 *         to scripted appearance or mark it for scheduler retirement
 * @note CCR depends on cull/conversion, not a shared defeat result
 * @trash A0 A1 D0 D1 D2 D4 D5 D6 D7
 * @preserve A5
 */
OrbitingBank_HandleDefeatOrCull:
    btst  #CollisionStatus_Damage3TargetBit, recCollisionStatus(a5)
    bne.opt  OrbitingBank_HandleDefeatWithoutScore
    tst.w  recVitality(a5)
    bpl.w  ArenaBounds_RetireOutside
    jsr  AwardScore.l
    bra.opt  OrbitingBank_PlayDefeatSoundAndSpawnExpertShot
OrbitingBank_HandleDefeatWithoutScore:
    bra.opt  OrbitingBank_ConvertToDefeatAppearance
/* @input A5.l current record
 * @effect queues DD, attempts one Expert shot, then converts A5 in place
 * @note returns D0.l=0, NZVC=0100; X depends on the attempted shot
 * @trash A0 D0 D1 D2 D4 D5 D6 D7
 * @preserve A5
 */
OrbitingBank_PlayDefeatSoundAndSpawnExpertShot:
    move.b  #0xdd, d0
    jsr  SoundCommandQueue_Enqueue.l
    bsr.w  DifficultyProjectile_SpawnAimedShotOnExpert
/* @input A5.l current record (no radial selector required)
 * @output D0.l zero
 * @effect installs $0100/$563EE, phase 0 and membership 0; retains render,
 *         position, fractions, motion, collision status and policy
 * @note NZVC=0100; X unchanged. Appearance is deferred to the scheduler.
 * @preserve D1 D2 D3 D4 D5 D6 D7 A0 A1 A2 A3 A4 A5 A6
 */
OrbitingBank_ConvertToDefeatAppearance:
    move.w  #ObjectSelector_ScriptedAppearance, recType(a5)
    move.l  #AppearanceScript_BurstPal0Flicker, SharedRecord_AppearanceScript(a5)
    moveq  #0, d0
    move.w  d0, SharedRecord_LifecyclePhase(a5)
    move.b  d0, recCollisionMembership(a5)
    rts
/*
 * Countdown controller's active-phase pattern dispatcher. Its +$4C is a
 * four-byte table offset $00..$44, and +$50 counts to zero before replacing
 * DEE0 with the support body. Zero reloads $EA60; negative values are not expiry.
 * @input A5.l countdown controller, not an OrbitingEncounter parent
 * @effect allocates pattern children; may overwrite DEE0 and publish sound
 * @trash A0 A1 A6 D0 D1 D2
 * @preserve A5
 * @note no rollback on failure; preserves original countdown render/lifecycle
 *       schedule uses elapsed BCD digits, not remaining time. Threshold
 *       comparisons use subtraction N. A transition normally keeps the old
 *       cadence that call, except phases $24/$38/$3C which return immediately.
 *       Birth writes selector/integer XY only; motion/fractions/phase survive.
 *       CCR is path-dependent; RandomState is sampled without advancing it.
 */
SceneCountdownPattern_Update:
    subq.w  #0x1, SceneCountdownPattern_SupportSpawnTimer(a5)
    bne.opt  SceneCountdownPattern_DispatchPhase
    move.w  #0xea60, SceneCountdownPattern_SupportSpawnTimer(a5)
    bsr.w  SceneCountdownPattern_InitializeFixedSupportRecord
SceneCountdownPattern_DispatchPhase:
    movea.w  SceneCountdownPattern_Phase(a5), a0
    movea.l  SceneCountdownPattern_PhaseTable(pc, a0.w), a0
    jmp  (a0)

SceneCountdownPattern_PhaseTable:
    .4byte  SceneCountdownPattern_WaitForCollisionMarkedProjectileWindow /* lifecycle phase $00 */
    .4byte  SceneCountdownPattern_WaitForAimedStartupSpreadProjectileWindow /* lifecycle phase $04 */
    .4byte  SceneCountdownPattern_WaitForAimedStartupSpreadProjectileWindow16Frames /* lifecycle phase $08 */
    .4byte  SceneCountdownPattern_WaitForAimedStartupSpreadProjectileWindow8Frames /* lifecycle phase $0C */
    .4byte  SceneCountdownPattern_WaitForAimedStartupSpreadProjectileWindowBit3 /* lifecycle phase $10 */
    .4byte  SceneCountdownPattern_WaitForThreeWayStartupSpreadProjectileWindow /* lifecycle phase $14 */
    .4byte  SceneCountdownPattern_WaitForFiveWayStartupSpreadProjectileWindow /* lifecycle phase $18 */
    .4byte  SceneCountdownPattern_MixAimedStartupSpreadProjectileAndThreeWayStartupSpreadProjectileSpawns /* lifecycle phase $1C */
    .4byte  SceneCountdownPattern_WaitForAimedStartupSpreadProjectileWindow4Frames /* lifecycle phase $20 */
    .4byte  SceneCountdownPattern_ContinueFiveWayStartupSpreadProjectileWindow /* lifecycle phase $24 */
    .4byte  SceneCountdownPattern_MixAimedStartupSpreadProjectileAndDirectionalChaserProjectileSpawns /* lifecycle phase $28 */
    .4byte  SceneCountdownPattern_AlternateDirectionalChaserProjectileSpawns /* lifecycle phase $2C */
    .4byte  SceneCountdownPattern_WaitForDirectionalChaserProjectileWindow16Frames /* lifecycle phase $30 */
    .4byte  SceneCountdownPattern_MixAimedStartupSpreadProjectileAndFiveWayStartupSpreadProjectileSpawns /* lifecycle phase $34 */
    .4byte  SceneCountdownPattern_ContinueFiveWayStartupSpreadProjectileWindowAfterDelay /* lifecycle phase $38 */
    .4byte  SceneCountdownPattern_ContinueAimedStartupSpreadProjectileWindowAfterDelay /* lifecycle phase $3C */
    .4byte  SceneCountdownPattern_WaitForDirectionalChaserProjectileWindow8Frames /* lifecycle phase $40 */
    .4byte  SceneCountdownPattern_ContinueFiveWayStartupSpreadProjectileWindowFinal /* lifecycle phase $44 */

SceneCountdownPattern_WaitForCollisionMarkedProjectileWindow:
    cmpi.b  #0x10, SceneCountdownPattern_DisplaySecondsBcd.w
    bmi.opt  SceneCountdownPattern_CheckCollisionMarkedProjectileCadence
    addq.w  #0x4, SceneCountdownPattern_Phase(a5)
SceneCountdownPattern_CheckCollisionMarkedProjectileCadence:
    move.w  SceneFrameCounter.w, d0
    andi.w  #0xf, d0
    beq.w  AimedProjectile_Allocate
    rts
SceneCountdownPattern_WaitForAimedStartupSpreadProjectileWindow:
    cmpi.w  #0x1, SceneCountdownPattern_DisplayMinutesWord.w
    bmi.opt  SceneCountdownPattern_CheckAimedStartupSpreadProjectileCadence32Frames
    addq.w  #0x4, SceneCountdownPattern_Phase(a5)
SceneCountdownPattern_CheckAimedStartupSpreadProjectileCadence32Frames:
    move.w  SceneFrameCounter.w, d0
    andi.w  #0x1f, d0
    bne.w  OrbitingRadialBank_Return
SceneCountdownPattern_SpawnAimedStartupSpreadProjectileAtRandomOffset:
    jsr  FindFreeRecord_D400.l
    bne.w  OrbitingRadialBank_Return
    movea.w  a0, a6
    move.w  #ObjectSelector_StartupSpreadProjectile_Aimed, recType(a6)
SceneCountdownPattern_SelectRandomSpawnPosition:
    jsr  PickTargetPlayerByFrameBit.l
    moveq  #0, d0
    cmpi.w  #0x120, recScreenX(a0)
    bmi.opt  SceneCountdownPattern_SelectSpawnQuadrantX
    moveq  #4, d0
SceneCountdownPattern_SelectSpawnQuadrantX:
    cmpi.w  #0x100, recScreenY(a0)
    bmi.opt  SceneCountdownPattern_SelectSpawnQuadrantY
    addq.w  #0x8, d0
SceneCountdownPattern_SelectSpawnQuadrantY:
    move.b  RandomState_Byte2.w, d1
    andi.w  #0xc, d1
    cmp.w  d1, d0
    bne.opt  SceneCountdownPattern_AdvanceConflictingSpawnQuadrant
    addq.w  #0x4, d1
    andi.w  #0xc, d1
SceneCountdownPattern_AdvanceConflictingSpawnQuadrant:
    movea.l  #SceneCountdownPattern_QuadrantSpawnOffsets, a1
    move.b  RandomState.w, d0
    andi.w  #0x3f, d0
    add.w  (a1, d1.w), d0
    move.w  d0, recScreenX(a6)
    addq.w  #0x2, d1
    move.b  RandomState_Byte1.w, d0
    andi.w  #0x3f, d0
    add.w  (a1, d1.w), d0
    move.w  d0, recScreenY(a6)
    rts

/* Four interleaved XY pairs. RNG selects a quadrant different from the player's
 * X=$120/Y=$100 quadrant, then adds low-six-bit offsets. No RNG advance;
 * selector and integer XY are the only birth writes, so cleared phase matters.
 */
SceneCountdownPattern_QuadrantSpawnOffsets:
    .2byte  0x00B0,0x00A0 /* pair 0: X, Y */
    .2byte  0x0150,0x00A0 /* pair 1: X, Y */
    .2byte  0x00B0,0x0120 /* pair 2: X, Y */
    .2byte  0x0150,0x0120 /* pair 3: X, Y */

SceneCountdownPattern_WaitForAimedStartupSpreadProjectileWindow16Frames:
    cmpi.w  #0x2, SceneCountdownPattern_DisplayMinutesWord.w
    bmi.opt  SceneCountdownPattern_CheckAimedStartupSpreadProjectileCadence16Frames
    addq.w  #0x4, SceneCountdownPattern_Phase(a5)
SceneCountdownPattern_CheckAimedStartupSpreadProjectileCadence16Frames:
    move.w  SceneFrameCounter.w, d0
    andi.w  #0xf, d0
    beq.w  SceneCountdownPattern_SpawnAimedStartupSpreadProjectileAtRandomOffset
    rts
SceneCountdownPattern_WaitForAimedStartupSpreadProjectileWindow8Frames:
    cmpi.w  #0x8, SceneCountdownPattern_DisplayMinutesWord.w
    bmi.opt  SceneCountdownPattern_CheckAimedStartupSpreadProjectileCadence8Frames
    addq.w  #0x4, SceneCountdownPattern_Phase(a5)
SceneCountdownPattern_CheckAimedStartupSpreadProjectileCadence8Frames:
    move.w  SceneFrameCounter.w, d0
    andi.w  #0x7, d0
    beq.w  SceneCountdownPattern_SpawnAimedStartupSpreadProjectileAtRandomOffset
    rts
SceneCountdownPattern_WaitForAimedStartupSpreadProjectileWindowBit3:
    cmpi.w  #0x12, SceneCountdownPattern_DisplayMinutesWord.w
    bmi.opt  SceneCountdownPattern_CheckAimedStartupSpreadProjectileCadenceBit3
    addq.w  #0x4, SceneCountdownPattern_Phase(a5)
SceneCountdownPattern_CheckAimedStartupSpreadProjectileCadenceBit3:
    move.w  SceneFrameCounter.w, d0
    andi.w  #0x8, d0
    beq.w  SceneCountdownPattern_SpawnAimedStartupSpreadProjectileAtRandomOffset
SceneCountdownPattern_Return:
    rts
SceneCountdownPattern_WaitForThreeWayStartupSpreadProjectileWindow:
    cmpi.w  #0x22, SceneCountdownPattern_DisplayMinutesWord.w
    bmi.opt  SceneCountdownPattern_CheckThreeWayStartupSpreadProjectileSpawnCadence
    addq.w  #0x4, SceneCountdownPattern_Phase(a5)
SceneCountdownPattern_CheckThreeWayStartupSpreadProjectileSpawnCadence:
    move.w  SceneFrameCounter.w, d0
    andi.w  #0x1f, d0
    bne.opt  SceneCountdownPattern_Return
    jsr  FindFreeRecord_D400.l
    bne.opt  SceneCountdownPattern_Return
    movea.w  a0, a6
    move.w  #ObjectSelector_StartupSpreadProjectile_ThreeWay, recType(a6)
    bra.w  SceneCountdownPattern_SelectRandomSpawnPosition
SceneCountdownPattern_WaitForFiveWayStartupSpreadProjectileWindow:
    cmpi.w  #0x30, SceneCountdownPattern_DisplayMinutesWord.w
    bmi.opt  SceneCountdownPattern_SpawnFiveWayStartupSpreadProjectileAtCadence
    addq.w  #0x4, SceneCountdownPattern_Phase(a5)
SceneCountdownPattern_SpawnFiveWayStartupSpreadProjectileAtCadence:
    move.w  SceneFrameCounter.w, d0
    andi.w  #0x1f, d0
    bne.opt  SceneCountdownPattern_Return
    jsr  FindFreeRecord_D400.l
    bne.opt  SceneCountdownPattern_Return
    movea.w  a0, a6
    move.w  #ObjectSelector_StartupSpreadProjectile_FiveWay, recType(a6)
    bra.w  SceneCountdownPattern_SelectRandomSpawnPosition
SceneCountdownPattern_MixAimedStartupSpreadProjectileAndThreeWayStartupSpreadProjectileSpawns:
    cmpi.w  #0x37, SceneCountdownPattern_DisplayMinutesWord.w
    bmi.opt  SceneCountdownPattern_CheckMixedAimedStartupSpreadProjectileAndThreeWayStartupSpreadProjectile
    addq.w  #0x4, SceneCountdownPattern_Phase(a5)
SceneCountdownPattern_CheckMixedAimedStartupSpreadProjectileAndThreeWayStartupSpreadProjectile:
    move.w  SceneFrameCounter.w, d0
    andi.w  #0x7, d0
    bne.opt  SceneCountdownPattern_Return
    move.w  RandomState.w, d0
    andi.w  #0x3, d0
    bne.w  SceneCountdownPattern_SpawnAimedStartupSpreadProjectileAtRandomOffset
    jsr  FindFreeRecord_D400.l
    bne.opt  SceneCountdownPattern_Return
    movea.w  a0, a6
    move.w  #ObjectSelector_StartupSpreadProjectile_ThreeWay, recType(a6)
    bra.w  SceneCountdownPattern_SelectRandomSpawnPosition
SceneCountdownPattern_WaitForAimedStartupSpreadProjectileWindow4Frames:
    cmpi.w  #0x45, SceneCountdownPattern_DisplayMinutesWord.w
    bmi.opt  SceneCountdownPattern_CheckAimedStartupSpreadProjectileCadence4Frames
    addq.w  #0x4, SceneCountdownPattern_Phase(a5)
SceneCountdownPattern_CheckAimedStartupSpreadProjectileCadence4Frames:
    move.w  SceneFrameCounter.w, d0
    andi.w  #0x3, d0
    beq.w  SceneCountdownPattern_SpawnAimedStartupSpreadProjectileAtRandomOffset
    rts
SceneCountdownPattern_ContinueFiveWayStartupSpreadProjectileWindow:
    cmpi.w  #0x50, SceneCountdownPattern_DisplayMinutesWord.w
    bmi.opt  SceneCountdownPattern_SpawnFiveWayStartupSpreadProjectileAtCadence
    addq.w  #0x4, SceneCountdownPattern_Phase(a5)
    rts
SceneCountdownPattern_MixAimedStartupSpreadProjectileAndDirectionalChaserProjectileSpawns:
    cmpi.w  #0x52, SceneCountdownPattern_DisplayMinutesWord.w
    bmi.opt  SceneCountdownPattern_CheckMixedAimedStartupSpreadProjectileAndDirectionalChaserProjectile
    addq.w  #0x4, SceneCountdownPattern_Phase(a5)
SceneCountdownPattern_CheckMixedAimedStartupSpreadProjectileAndDirectionalChaserProjectile:
    move.w  SceneFrameCounter.w, d0
    andi.w  #0x7, d0
    bne.w  SceneCountdownPattern_Return
    move.w  RandomState.w, d0
    andi.w  #0x3, d0
    bne.w  SceneCountdownPattern_SpawnAimedStartupSpreadProjectileAtRandomOffset
    jsr  FindFreeRecord_D400.l
    bne.w  SceneCountdownPattern_Return
    movea.w  a0, a6
    move.w  #ObjectSelector_StartupSpreadProjectile_DirectionalChaser, recType(a6)
    bra.w  SceneCountdownPattern_SelectRandomSpawnPosition
SceneCountdownPattern_AlternateDirectionalChaserProjectileSpawns:
    cmpi.w  #0x60, SceneCountdownPattern_DisplayMinutesWord.w
    bmi.opt  SceneCountdownPattern_CheckAlternateDirectionalChaserProjectileCadence
    addq.w  #0x4, SceneCountdownPattern_Phase(a5)
SceneCountdownPattern_CheckAlternateDirectionalChaserProjectileCadence:
    move.w  SceneFrameCounter.w, d0
    andi.w  #0x7, d0
    bne.w  SceneCountdownPattern_Return
    btst  #SceneFrame_8FrameToggleBit, SceneFrameCounter_LowByte.w
    bne.w  SceneCountdownPattern_SpawnAimedStartupSpreadProjectileAtRandomOffset
    jsr  FindFreeRecord_D400.l
    bne.w  SceneCountdownPattern_Return
    movea.w  a0, a6
    move.w  #ObjectSelector_StartupSpreadProjectile_DirectionalChaser, recType(a6)
    bra.w  SceneCountdownPattern_SelectRandomSpawnPosition
SceneCountdownPattern_WaitForDirectionalChaserProjectileWindow16Frames:
    cmpi.w  #0x64, SceneCountdownPattern_DisplayMinutesWord.w
    bmi.opt  SceneCountdownPattern_CheckDirectionalChaserProjectileCadence16Frames
    addq.w  #0x4, SceneCountdownPattern_Phase(a5)
SceneCountdownPattern_CheckDirectionalChaserProjectileCadence16Frames:
    move.w  SceneFrameCounter.w, d0
    andi.w  #0xf, d0
    bne.w  SceneCountdownPattern_Return
    jsr  FindFreeRecord_D400.l
    bne.w  SceneCountdownPattern_Return
    movea.w  a0, a6
    move.w  #ObjectSelector_StartupSpreadProjectile_DirectionalChaser, recType(a6)
    bra.w  SceneCountdownPattern_SelectRandomSpawnPosition
SceneCountdownPattern_MixAimedStartupSpreadProjectileAndFiveWayStartupSpreadProjectileSpawns:
    cmpi.w  #0x70, SceneCountdownPattern_DisplayMinutesWord.w
    bmi.opt  SceneCountdownPattern_CheckMixedAimedStartupSpreadProjectileAndFiveWayStartupSpreadProjectile
    addq.w  #0x4, SceneCountdownPattern_Phase(a5)
SceneCountdownPattern_CheckMixedAimedStartupSpreadProjectileAndFiveWayStartupSpreadProjectile:
    move.w  SceneFrameCounter.w, d0
    andi.w  #0xf, d0
    bne.w  SceneCountdownPattern_Return
    btst  #SceneFrame_16FrameToggleBit, SceneFrameCounter_LowByte.w
    bne.w  SceneCountdownPattern_SpawnAimedStartupSpreadProjectileAtRandomOffset
    jsr  FindFreeRecord_D400.l
    bne.w  SceneCountdownPattern_Return
    movea.w  a0, a6
    move.w  #ObjectSelector_StartupSpreadProjectile_FiveWay, recType(a6)
    bra.w  SceneCountdownPattern_SelectRandomSpawnPosition
SceneCountdownPattern_ContinueFiveWayStartupSpreadProjectileWindowAfterDelay:
    cmpi.w  #0x75, SceneCountdownPattern_DisplayMinutesWord.w
    bmi.w  SceneCountdownPattern_SpawnFiveWayStartupSpreadProjectileAtCadence
    addq.w  #0x4, SceneCountdownPattern_Phase(a5)
    rts
SceneCountdownPattern_ContinueAimedStartupSpreadProjectileWindowAfterDelay:
    cmpi.w  #0x80, SceneCountdownPattern_DisplayMinutesWord.w
    bmi.w  SceneCountdownPattern_CheckAimedStartupSpreadProjectileCadence8Frames
    addq.w  #0x4, SceneCountdownPattern_Phase(a5)
    rts
SceneCountdownPattern_WaitForDirectionalChaserProjectileWindow8Frames:
    cmpi.w  #0x90, SceneCountdownPattern_DisplayMinutesWord.w
    bmi.opt  SceneCountdownPattern_CheckDirectionalChaserProjectileCadence8Frames
    addq.w  #0x4, SceneCountdownPattern_Phase(a5)
SceneCountdownPattern_CheckDirectionalChaserProjectileCadence8Frames:
    move.w  SceneFrameCounter.w, d0
    andi.w  #0x7, d0
    bne.w  SceneCountdownPattern_Return
    jsr  FindFreeRecord_D400.l
    bne.w  SceneCountdownPattern_Return
    movea.w  a0, a6
    move.w  #ObjectSelector_StartupSpreadProjectile_DirectionalChaser, recType(a6)
    bra.w  SceneCountdownPattern_SelectRandomSpawnPosition
    /* Unrooted physical return retained after the unconditional branch. */
    rts
SceneCountdownPattern_ContinueFiveWayStartupSpreadProjectileWindowFinal:
    bra.w  SceneCountdownPattern_SpawnFiveWayStartupSpreadProjectileAtCadence
/*
 * Overwrite DEE0 without an allocation test as a SineSteeringProjectile and
 * issue DF. Phase is zeroed; fractions/motion/priority and contact bounds survive.
 * The 2x2 sprite at tile $5BC fits the 64-tile common preload at B000.
 */
SceneCountdownPattern_InitializeFixedSupportRecord:
    movea.w  #ObjectPoolDE80Start+ObjectRecordSize, a0
    move.w  #ObjectSelector_SineSteeringProjectile, recType(a0)
    clr.w  SineSteeringProjectile_LifecyclePhase(a0)
    move.w  #RecControl_RenderEnabled, recRenderState(a0)
    move.w  #0x5BC|VDP_TilePriority, recTileAttributes(a0)
    move.w  #SingleSprite_Size16x16, recSingleSpriteSizeAndLink(a0)
    move.w  #SingleSprite_Center16x16, recSingleSpriteOffsets(a0)
    move.b  #(1<<CollisionList3Bit), recCollisionMembership(a0)
    move.l  #RecBounds(-3, 3, -3, 3), recSecondaryBoundsLocalTop(a0)
    move.w  #0x3e8, recDamage(a0)
    move.w  #0x120, recScreenX(a0)
    move.w  #0xf0, recScreenY(a0)
    move.w  #0x80, SineSteeringProjectile_StartupOrAppearanceScript(a0)
    move.w  #0x1770, SineSteeringProjectile_ExpiryTimer(a0)
    move.b  #0xdf, d0
    jmp  SoundCommandQueue_Enqueue.l
/* @output A0.l first empty slot on success; scan cursor on failure
 * @output D0.w selector test (zero on success, nonzero on failure)
 * @effect probes exactly DE80/DEE0/DF40/DFA0 without reserving or clearing
 * @note CCR.Z=1 success, Z=0 full; N follows last selector, V=C=0, X unchanged.
 *       No GP input; other registers preserved, including D0's upper word.
 * @trash A0 D0
 */
OrbitingBank_AllocateFromFixedPool:
    movea.w  #ObjectPoolDE80Start, a0
    jsr  FindFreeRecord_CheckCurrentAndNext3.l
/* @effect none
 * @note shared tail-return; CCR unchanged
 * @preserve D0 D1 D2 D3 D4 D5 D6 D7 A0 A1 A2 A3 A4 A5 A6
 */
OrbitingRadialBank_Return:
    rts
/*
 * Shared radial allocator.  The public $0454 entry supplies d7 = $0454;
 * OrbitingEncounter's higher-difficulty branch jumps here with d7 = $0500.  Both
 * variants receive the same angle-derived motion and parent-relative spawn
 * point. The two child lifecycles live in radial_child_records.s.
 * @input A5.l orbit parent with even angle +$56 in $000..$1FE
 * @effect attempts $0454 in D400; stores full motion (signed sine/cosine <<4)
 *         and integer XY offset (same products <<3, high words); queues CE
 *         even on allocation failure. Phase/fractions remain slot data.
 *         Q14 trig makes speed 4.0 and spawn radius 32, not the current radius.
 * @note no CCR success result; sound enqueue replaces the allocator flags
 * @trash A0 A1 A2 D0 D1 D2 D7
 * @preserve A5
 */
OrbitingEncounter_SpawnRadialChild:
    move.w  #ObjectSelector_RadialChild, d7
OrbitingEncounter_SpawnRadialRecordAtAngle:
    jsr  FindFreeRecord_D400.l
    bne.opt  OrbitingEncounter_PlayRadialSpawnSound
    move.w  d7, recType(a0)
    movea.l  #SineTable, a1
    movea.l  #CosineTable, a2
    move.w  OrbitingParent_OrbitAngle(a5), d0
    move.w  (a1, d0.w), d1
    move.w  (a2, d0.w), d2
    ext.l  d1
    ext.l  d2
    asl.l  #0x4, d1
    asl.l  #0x4, d2
    move.l  d1, recMotionY(a0)
    move.l  d2, recMotionX(a0)
    asl.l  #0x3, d1
    asl.l  #0x3, d2
    swap  d1
    swap  d2
    add.w  recScreenY(a5), d1
    add.w  recScreenX(a5), d2
    move.w  d1, recScreenY(a0)
    move.w  d2, recScreenX(a0)
OrbitingEncounter_PlayRadialSpawnSound:
    move.b  #0xce, d0
    jmp  SoundCommandQueue_Enqueue.l
/* @input A5.l orbit parent, normal radius $10..$16
 * @effect increments radius on even frames while below $16
 * @note CCR.N=1 while growing, including the call that reaches $16; D0.w=$FFFF
 *       then (upper word preserved), NZVC=1000, X from increment if performed.
 *       At/above limit D0 unchanged, CCR from CMP; readiness is tested next call.
 * @trash D0
 * @preserve A5
 */
OrbitingEncounter_GrowOrbitRadius:
    cmpi.w  #0x16, OrbitingParent_OrbitRadius(a5)
    bpl.opt  OrbitingEncounter_OrbitRadiusReachedLimit
    btst  #SceneFrame_ParityBit, SceneFrameCounter_LowByte.w
    bne.opt  OrbitingEncounter_OrbitRadiusStillGrowing
    addq.w  #0x1, OrbitingParent_OrbitRadius(a5)
OrbitingEncounter_OrbitRadiusStillGrowing:
    move.w  #0xffff, d0
OrbitingEncounter_OrbitRadiusReachedLimit:
    rts
/* @input A5.l orbit parent; +$4E word pointer to companion; even +$56 < $200
 * @input D7.w target angle used only when radius >= $16
 * @effect restamps companion display/integer XY; adjusts the parent's angle
 * @trash A0 A1 A4 D0 D1 D2 D7
 * @preserve A5
 * @note no selector or retirement validation; fractions/motion survive.
 *       CCR is not an interface. Radius < $16 suppresses angle correction.
 */
OrbitingEncounter_UpdateCompanionOrbit:
    movea.w  OrbitingParent_ChildRecord(a5), a4
    move.w  OrbitingParent_OrbitAngle(a5), d0
    addi.w  #0x10, d0
    andi.w  #0xe0, d0
    asr.w  #0x2, d0
    movea.w  d0, a0
    adda.l  #OrbitingEncounter_OrbitAngleAnimationRecords, a0
    move.w  (a0)+, recTileAttributes(a4)
    move.w  (a0)+, recSingleSpriteSizeAndLink(a4)
    move.w  (a0)+, recSingleSpriteOffsets(a4)
    cmpi.w  #0xf0, OrbitingParent_OrbitAngle(a5)
    bmi.opt  OrbitingEncounter_ApplyCompanionOrbitPosition
    cmpi.w  #0x1f0, OrbitingParent_OrbitAngle(a5)
    bpl.opt  OrbitingEncounter_ApplyCompanionOrbitPosition
    eori.w  #VDP_TileFlipMask, recTileAttributes(a4)
OrbitingEncounter_ApplyCompanionOrbitPosition:
    movea.l  #SineTable, a0
    movea.l  #CosineTable, a1
    move.w  OrbitingParent_OrbitAngle(a5), d0
    move.w  (a0, d0.w), d1
    move.w  (a1, d0.w), d2
    muls.w  OrbitingParent_OrbitRadius(a5), d1
    muls.w  OrbitingParent_OrbitRadius(a5), d2
    asl.l  #0x2, d1
    asl.l  #0x2, d2
    swap  d1
    swap  d2
    add.w  recScreenY(a5), d1
    add.w  recScreenX(a5), d2
    move.w  d1, recScreenY(a4)
    move.w  d2, recScreenX(a4)
    cmpi.w  #0x16, OrbitingParent_OrbitRadius(a5)
    bmi.w  OrbitingRadialBank_Return
    sub.w  d0, d7
    bmi.opt  OrbitingEncounter_CheckCompanionOrbitAngleCorrection
    cmpi.w  #0x100, d7
    bpl.opt  OrbitingEncounter_ReverseCompanionOrbitAngle
    cmpi.w  #0x4, d7
    bmi.opt  OrbitingEncounter_NormalizeCompanionOrbitAngle
OrbitingEncounter_AdvanceCompanionOrbitAngle:
    addq.w  #0x2, OrbitingParent_OrbitAngle(a5)
    andi.w  #TrigWave_OffsetMask, OrbitingParent_OrbitAngle(a5)
    rts
OrbitingEncounter_CheckCompanionOrbitAngleCorrection:
    cmpi.w  #0xff00, d7
    bmi.opt  OrbitingEncounter_AdvanceCompanionOrbitAngle
    cmpi.w  #0xfffc, d7
    bpl.opt  OrbitingEncounter_NormalizeCompanionOrbitAngle
OrbitingEncounter_ReverseCompanionOrbitAngle:
    subq.w  #0x2, OrbitingParent_OrbitAngle(a5)
OrbitingEncounter_NormalizeCompanionOrbitAngle:
    andi.w  #TrigWave_OffsetMask, OrbitingParent_OrbitAngle(a5)
    rts

/*
 * Eight four-word records indexed by the angle in $56(a5) after $10 is added and
 * the result folded to $E0 and shifted right 2.  $04C036 copies the first three
 * words to $0E, $08 and $0A of the companion object in $4E(a5) - the same three
 * single-sprite fields tile/size-link/signed XY offsets. The fourth word is
 * unread padding. Rounded indexing wraps: row zero includes $1F0..$1FE;
 * do not interpret rows as unrounded $20-wide angle intervals.
 * All footprints fit TileSetA's 70 tiles at VRAM D6A0 (tile $6B5..$6FA).
 */
OrbitingEncounter_OrbitAngleAnimationRecords:
    .2byte  0xAEF6,0x0400,0xF8FC,0x0000 /* pose 0 */
    .2byte  0xAEF2,0x0500,0xF8F8,0x0000 /* pose 1 */
    .2byte  0xAEEE,0x0500,0xF8F8,0x0000 /* pose 2 */
    .2byte  0xAEEA,0x0500,0xF8F8,0x0000 /* pose 3 */
    .2byte  0xAEE8,0x0100,0xFCF8,0x0000 /* pose 4 */
    .2byte  0xA6EA,0x0500,0xF8F8,0x0000 /* pose 5 */
    .2byte  0xA6EE,0x0500,0xF8F8,0x0000 /* pose 6 */
    .2byte  0xA6F2,0x0500,0xF8F8,0x0000 /* pose 7 */
