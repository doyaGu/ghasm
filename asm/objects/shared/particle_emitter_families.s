/* MODULE OWNERSHIP */
/* @module particle_emitter_families $057574 $057F8E */
/* @region m68k_code scripted_and_configured_emitter_updates $057574 $057E0A */
/* @region structured_data radial_burst_speed_shifts $057E0A $057E18 */
/* @region m68k_code configured_radial_child_emitter_update $057E18 $057F8E */
/* @external AppearanceScriptStep_BurstPal0FlickerMediumTail $0563F6 */
/* @external AppearanceScript_BurstPal0 $05639C */
/* @external AppearanceScript_BurstPal0Flicker $0563EE */
/* @external AppearanceScript_SparkPal0Fade $056450 */
/* @external AppearanceScript_SmokePuffPal3Fast $056580 */
/* @external AppearanceScript_ImpactFlashPal0 $0565D4 */
/* @external AppearanceScript_Step $0560F4 */
/* @external FindFreeRecordAndClearOne_D400 $055F84 */
/* @external FindFreeRecord_D400 $055FC0 */
/* @external MapCollision_QueryPoint $00B95A */
/* @external Random_Next $003630 */
/* @external SoundCommandQueue_Enqueue $003196 */
/* @external SineTable $02977C */
/* @external CosineTable $0297FC */
/* @external SineCycleLong $05818C */
/* @external CosineCycleLong $0581AC */
/* END MODULE OWNERSHIP */
/*
 * This module owns reusable random, paired, radial, orbiting, configured and
 * airborne child emitters. Constructors allocate through the D400 pool
 * and copy record-specific motion, appearance script, lifetime and collision
 * fields; the shared longword waveform is owned by orbit_waveform_table.
 * Each emitter's timer and retirement stays with the producer lifecycle.
 */

    .section .rom.particle_emitter_families,"ax",@progbits

    .global RandomEmitter_SpawnConfiguredRecord
    .global RandomOffsetRecord_Spawn
    .global RandomFallingEmitter_SpawnConfiguredRecord
    .global RadialParticleEmitter_SpawnChild
    .global ConfiguredRadialChildEmitter_EmitChildren
    .global ScriptedRandomBurstEmitter_Update
    .global OrbitingChildEmitter_Update
    .global RadialBurstEmitterVariant_Update
    .global RadialBurstEmitter_Update
    .global ConfiguredRandomEmitter_Update
    .global BouncingChildBurstEmitter_Update
    .global PairedRadialEmitter_Update
    .global FourChildOrbitEmitter_Update
    .global FallingConfiguredEmitter_Update
    .global RadialParticleEmitter_Update
    .global RandomRadialSpreadEmitter_Update
    .global SevenChildBurstSetup_Update
    .global SevenChildBurstEmitter_Update
    .global ConfiguredRadialChildEmitter_Update
    .global CardinalChildBurstEmitter_Update
    .global AirborneSmokeEmitter_Update

    .extern AppearanceScriptStep_BurstPal0FlickerMediumTail
    .extern AppearanceScript_BurstPal0
    .extern AppearanceScript_BurstPal0Flicker
    .extern AppearanceScript_SparkPal0Fade
    .extern AppearanceScript_SmokePuffPal3Fast
    .extern AppearanceScript_ImpactFlashPal0
    .extern AppearanceScript_Step
    .extern FindFreeRecordAndClearOne_D400
    .extern FindFreeRecord_D400
    .extern MapCollision_QueryPoint
    .extern Random_Next
    .extern SoundCommandQueue_Enqueue
    .extern SineTable
    .extern CosineTable
    .extern SineCycleLong
    .extern CosineCycleLong

    .include "../../gnu/shared_routines.inc"

    .include "../../gnu/game_ram.inc"
    .include "../../gnu/objects/collision_fields.inc"
    .include "../../gnu/objects/configured_radial_child_emitter_fields.inc"
    .include "../../gnu/objects/configured_random_emitter_fields.inc"
    .include "../../gnu/objects/effect_fields.inc"
    .include "../../gnu/objects/orbit_waveform_fields.inc"
    .include "../../gnu/objects/paired_radial_emitter_fields.inc"
    .include "../../gnu/objects/render_fields.inc"
    .include "../../gnu/objects/record_fields.inc"
    .include "../../gnu/objects/selectors.inc"
    .include "../../gnu/objects/sprite_list_animation_fields.inc"
    .include "../../gnu/trig_wave.inc"

    .equ GenericEffect_AppearanceScript, 0x48
    .equ RadialBurstChild_AppearanceScript, 0x48
    .equ OrbitChild_AppearanceScript, 0x48
    .equ RadialParticleChild_AppearanceScript, 0x48
    .equ RadialParticleChild_Lifetime, 0x50
    .equ AlternateBurstChild_AppearanceScript, 0x48
    .equ ScriptedRandomBurstEmitter_LifecyclePhase, 0x04
    .equ ScriptedRandomBurstEmitter_AppearanceScript, 0x48
    .equ ScriptedRandomBurstEmitter_AppearanceTimer, 0x4C
    .equ ScriptedRandomBurstEmitter_SpawnCount, 0x4E
    .equ ScriptedRandomBurstEmitter_SpawnTimer, 0x50
    .equ OrbitingChildEmitter_LifecyclePhase, 0x04
    .equ OrbitingChildEmitter_EmissionCountdown, 0x48
    .equ OrbitingChildEmitter_SpawnTimer, 0x4A
    .equ OrbitingChildEmitter_AnglePhase, 0x4C
    .equ OrbitingChildEmitter_AngleStep, 0x4E
    .equ RadialBurstEmitter_LifecyclePhase, 0x04
    .equ RadialBurstEmitter_EmissionCountdown, 0x48
    .equ RadialBurstEmitter_SpawnTimer, 0x4A
    .equ RandomEmitter_LifecyclePhase, 0x04
    .equ RandomEmitter_Lifetime, 0x48
    .equ BouncingChildBurstEmitter_LifecyclePhase, 0x04
    .equ FourChildOrbitEmitter_LifecyclePhase, 0x04
    .equ FourChildOrbitEmitter_Lifetime, 0x4A
    .equ FourChildOrbitEmitter_AngleStep, 0x4C
    .equ FourChildOrbitEmitter_AnglePhase, 0x4E
    .equ FourChildOrbitEmitter_Child0Record, 0x50
    .equ FourChildOrbitEmitter_Child1Record, 0x52
    .equ FourChildOrbitEmitter_Child2Record, 0x54
    .equ FourChildOrbitEmitter_Child3Record, 0x56
    .equ FourChildOrbitEmitter_PulseCounter, 0x58
    .equ FallingConfiguredEmitter_LifecyclePhase, 0x04
    .equ FallingConfiguredEmitter_Lifetime, 0x48
    .equ RadialParticleEmitter_LifecyclePhase, 0x04
    .equ RadialParticleEmitter_Lifetime, 0x48
    .equ RadialParticleEmitter_SpawnInterval, 0x4A
    .equ RadialParticleEmitter_SpawnCooldown, 0x5A
    .equ RandomEmitter_ChildAppearanceScript, 0x48
    .equ RandomRadialSpreadEmitter_AnglePhase, 0x48
    .equ CardinalChildBurstEmitter_AppearanceScript, 0x48
    .equ AirborneSmokeEmitter_AppearanceScript, 0x48
    .equ SevenChildBurstEmitter_ChildAppearanceScript, 0x48

/*
 * Four-shot random spray (dispatch row $0054), the module's most-shared
 * effect across stage, arena and Dice Palace enemies. Phase $00 installs
 * its own flicker script and queues sound CE; every fourth frame it then
 * stamps one ScriptedAppearance child with the longword-cycle spark
 * script, at this position plus two random bytes masked to $1C and
 * ones-complemented per random sign. The child copies this record's Y
 * velocity, so producers installed with falling motion spread it into
 * their sparks. Exactly four attempts are made whether or not the pool
 * accepts them, then the producer retires.
 * @input A5.l producer record; +$04 zero selects the install phase
 * @trash D0 D1 D2 A0
 * @effect queues sound CE once; up to four D400 children; producer retires after four attempts
 */
ScriptedRandomBurstEmitter_Update:
    move.w  ScriptedRandomBurstEmitter_LifecyclePhase(a5), d0
    bne.opt  ScriptedRandomBurstEmitter_AdvanceBurst
ScriptedRandomBurstEmitter_InitializeBurst:
    addq.w  #0x1, ScriptedRandomBurstEmitter_LifecyclePhase(a5)
    move.w  #RecControl_RenderEnabled|RecControl_ApplyMotionY|RecControl_CullOutsideExtendedBounds|RecControl_CameraLinked, recRenderState(a5)
    move.l  #AppearanceScript_BurstPal0Flicker, ScriptedRandomBurstEmitter_AppearanceScript(a5)
    move.w  #0x1, ScriptedRandomBurstEmitter_AppearanceTimer(a5)
    move.w  #0x4, ScriptedRandomBurstEmitter_SpawnCount(a5)
    move.w  #0x3, ScriptedRandomBurstEmitter_SpawnTimer(a5)
    move.b  d0, recCollisionMembership(a5)
    move.b  #0xac, recRenderPriorityBucket(a5)
    move.b  #0xce, d0
    jsr  SoundCommandQueue_Enqueue.l
ScriptedRandomBurstEmitter_AdvanceBurst:
    move.w  ScriptedRandomBurstEmitter_AppearanceTimer(a5), d0
    bmi.opt  ScriptedRandomBurstEmitter_CheckSpawnTimer
    bsr.w  AppearanceScript_Step
ScriptedRandomBurstEmitter_CheckSpawnTimer:
    subq.w  #0x1, ScriptedRandomBurstEmitter_SpawnTimer(a5)
    bpl.opt  ScriptedRandomBurstEmitter_Return
    subq.w  #0x1, ScriptedRandomBurstEmitter_SpawnCount(a5)
    bpl.opt  ScriptedRandomBurstEmitter_SpawnRandomChild
    move.w  #RecControl_Retire, recRenderState(a5)
    rts
ScriptedRandomBurstEmitter_SpawnRandomChild:
    move.w  #0x3, ScriptedRandomBurstEmitter_SpawnTimer(a5)
    bsr.w  FindFreeRecord_D400
    bne.opt  ScriptedRandomBurstEmitter_Return
    move.b  RandomState.w, d0
    move.b  RandomState_Byte1.w, d1
    andi.w  #0x1c, d0
    andi.w  #0x1c, d1
    move.b  RandomState_Byte2.w, d2
    bpl.opt  ScriptedRandomBurstEmitter_CheckYSign
    eori.w  #0xffff, d0
ScriptedRandomBurstEmitter_CheckYSign:
    move.b  RandomState_Byte3.w, d2
    bmi.opt  ScriptedRandomBurstEmitter_InstallChild
    eori.w  #0xffff, d1
ScriptedRandomBurstEmitter_InstallChild:
    add.w  recScreenX(a5), d0
    add.w  recScreenY(a5), d1
    move.w  #ObjectSelector_ScriptedAppearance, recType(a0)
    move.l  #AppearanceScript_BurstPal0, GenericEffect_AppearanceScript(a0)
    move.w  d0, recScreenX(a0)
    move.w  d1, recScreenY(a0)
    move.l  recMotionY(a5), recMotionY(a0)
ScriptedRandomBurstEmitter_Return:
    rts
/*
 * Circling spark release (dispatch row $0070). Every fourth frame this
 * stamps one child at this position plus the longword-cycle entry (scaled
 * eight) as a 16.16 position offset. The cycle peaks at 3.0, so the nominal
 * ring radius is 24 pixels, not 8. Meanwhile
 * the angle index advances by exactly +/-$0C each emission and wraps with
 * the cycle mask. Children are cleared ScriptedAppearance records with the
 * flicker script, so they hold position and expire on their own. The
 * emission countdown starts at 12 and decrements before each attempt; twelve
 * attempts occur before the next expiry retires the producer. Pool-full skips
 * that child only; it does not pause the countdown or angle advance.
 * @input A5.l producer record; +$04 zero selects the install phase
 * @trash D0 D1 D2 A0 A1
 * @effect queues sound CF once; twelve D400 attempts every fourth frame
 */
OrbitingChildEmitter_Update:
    move.w  OrbitingChildEmitter_LifecyclePhase(a5), d0
    bne.opt  OrbitingChildEmitter_AdvanceEmitter
OrbitingChildEmitter_InitializeEmitter:
    addq.w  #0x1, OrbitingChildEmitter_LifecyclePhase(a5)
    move.w  #0xc, OrbitingChildEmitter_EmissionCountdown(a5)
    move.w  d0, OrbitingChildEmitter_SpawnTimer(a5)
    move.w  RandomState.w, OrbitingChildEmitter_AnglePhase(a5)
    move.w  SceneFrameCounter.w, d1
    andi.w  #0x1, d1
    bne.opt  OrbitingChildEmitter_SelectNegativeStep
    move.w  #0xc, d1
    bra.opt  OrbitingChildEmitter_StoreAngleStep
OrbitingChildEmitter_SelectNegativeStep:
    move.w  #0xfff4, d1
OrbitingChildEmitter_StoreAngleStep:
    move.w  d1, OrbitingChildEmitter_AngleStep(a5)
    move.w  #RecControl_ApplyMotionX|RecControl_ApplyMotionY|RecControl_CullOutsideExtendedBounds|RecControl_CameraLinked, recRenderState(a5)
    move.b  d0, recCollisionMembership(a5)
    move.b  #0xcf, d0
    jmp  SoundCommandQueue_Enqueue.l
OrbitingChildEmitter_AdvanceEmitter:
    subq.w  #0x1, OrbitingChildEmitter_SpawnTimer(a5)
    bpl.opt  OrbitingChildEmitter_Return
    subq.w  #0x1, OrbitingChildEmitter_EmissionCountdown(a5)
    bpl.opt  OrbitingChildEmitter_EmitOrbitalChild
    move.w  #RecControl_Retire, recRenderState(a5)
    rts
OrbitingChildEmitter_EmitOrbitalChild:
    move.w  #0x3, OrbitingChildEmitter_SpawnTimer(a5)
    move.w  OrbitingChildEmitter_AngleStep(a5), d0
    add.w  d0, OrbitingChildEmitter_AnglePhase(a5)
    andi.w  #LongwordCycleIndexMask, OrbitingChildEmitter_AnglePhase(a5)
    bsr.w  FindFreeRecord_D400
    bne.opt  OrbitingChildEmitter_Return
    move.w  OrbitingChildEmitter_AnglePhase(a5), d0
    movea.l  #SineCycleLong, a1
    move.l  (a1, d0.w), d1
    asl.l  #0x3, d1
    movea.l  #CosineCycleLong, a1
    move.l  (a1, d0.w), d2
    asl.l  #0x3, d2
    add.l  recScreenX(a5), d2
    add.l  recScreenY(a5), d1
    move.w  #ObjectSelector_ScriptedAppearance, recType(a0)
    move.l  #AppearanceScript_BurstPal0Flicker, RadialBurstChild_AppearanceScript(a0)
    move.l  d2, recScreenX(a0)
    move.l  d1, recScreenY(a0)
OrbitingChildEmitter_Return:
    rts
/*
 * Authored-angle entry (dispatch row $0308). It retypes the record to the
 * plain radial burst row and joins the initializer directly, skipping the
 * random angle seed below - so the producer's +$4C word survives. The Dice
 * Palace timed demolition uses this with its three-entry angle/position
 * tables to place each explosion's direction.
 * @input A5.l source record with +$4C authored cycle byte index
 * @trash D0
 * @effect retypes to $0074 and initializes its six-attempt countdown, then queues sound CA
 */
RadialBurstEmitterVariant_Update:
    move.w  #ObjectSelector_RadialBurstEmitter, recType(a5)
    bra.opt  RadialBurstEmitter_InitializeEmitter
/*
 * Six-attempt radial release (dispatch row $0074). Phase $00 seeds +$4C from
 * RandomState before installing; the variant entry above skips that seed.
 * Each expiry advances the byte index by $08 (two longword entries), then
 * attempts a child with that cycle velocity. The countdown starts at six and
 * decrements before allocation: six attempts, every third frame, then retirement
 * on the seventh expiry. Pool-full consumes that attempt and angle step.
 * @input A5.l producer record; +$04 zero selects the install phase, +$4C angle when entered via $0308
 * @trash D0 A0 A1
 * @effect queues sound CA once; up to six D400 children; producer retires after its emission countdown
 */
RadialBurstEmitter_Update:
    move.w  RadialBurstEmitter_LifecyclePhase(a5), d0
    bne.opt  RadialBurstEmitter_AdvanceEmitter
    move.w  RandomState.w, RadialBurstEmitter_AnglePhase(a5)
RadialBurstEmitter_InitializeEmitter:
    addq.w  #0x1, RadialBurstEmitter_LifecyclePhase(a5)
    move.w  #RecControl_ApplyMotionX|RecControl_ApplyMotionY|RecControl_CullOutsideExtendedBounds|RecControl_CameraLinked, recRenderState(a5)
    move.w  #0x6, RadialBurstEmitter_EmissionCountdown(a5)
    move.w  #0x0, RadialBurstEmitter_SpawnTimer(a5)
    move.b  #CollisionMembership_None, recCollisionMembership(a5)
    move.b  #0xca, d0
    jmp  SoundCommandQueue_Enqueue.l
RadialBurstEmitter_AdvanceEmitter:
    subq.w  #0x1, RadialBurstEmitter_SpawnTimer(a5)
    bpl.opt  RadialBurstEmitter_Return
    subq.w  #0x1, RadialBurstEmitter_EmissionCountdown(a5)
    bpl.opt  RadialBurstEmitter_EmitRadialChild
    move.w  #RecControl_Retire, recRenderState(a5)
    rts
RadialBurstEmitter_EmitRadialChild:
    move.w  #0x2, RadialBurstEmitter_SpawnTimer(a5)
    addi.w  #0x8, RadialBurstEmitter_AnglePhase(a5)
    andi.w  #LongwordCycleIndexMask, RadialBurstEmitter_AnglePhase(a5)
    bsr.w  FindFreeRecord_D400
    bne.opt  RadialBurstEmitter_Return
    move.w  RadialBurstEmitter_AnglePhase(a5), d0
    movea.l  #SineCycleLong, a1
    move.l  (a1, d0.w), recMotionY(a0)
    movea.l  #CosineCycleLong, a1
    move.l  (a1, d0.w), recMotionX(a0)
    move.w  #ObjectSelector_ScriptedAppearance, recType(a0)
    move.l  #AppearanceScript_BurstPal0, GenericEffect_AppearanceScript(a0)
    move.w  recScreenX(a5), recScreenX(a0)
    move.w  recScreenY(a5), recScreenY(a0)
RadialBurstEmitter_Return:
    rts
/*
 * Configured random emitter update (dispatch row $0078). No rooted producer
 * is established in maintained source: house and shield keep their selectors and call
 * RandomEmitter_SpawnConfiguredRecord directly with their record as the
 * input view. A hypothetical constructor supplies +$48 lifetime and the shared
 * configured input view; initialization zeros cooldown and hides this record.
 * @input A5.l configured random record; +$04 zero initializes, +$48 signed countdown
 * @trash D0 D1 D2 A0
 * @effect decrements lifetime, delegates emission, or marks this record for retirement
 * @evidence Structural
 * @note not inputs: D1 - producers' +OffsetMask words are below $100 ($1F, $7, $3, $0), so AND clears the caller's upper byte
 */
ConfiguredRandomEmitter_Update:
    move.w  RandomEmitter_LifecyclePhase(a5), d0
    bne.opt  RandomEmitter_AdvanceLifetime
RandomEmitter_Initialize:
    addq.w  #0x1, RandomEmitter_LifecyclePhase(a5)
    move.w  d0, RandomEmitter_SpawnCooldown(a5)
    move.w  d0, recRenderState(a5)
    move.b  d0, recCollisionMembership(a5)
    rts
RandomEmitter_AdvanceLifetime:
    subq.w  #0x1, RandomEmitter_Lifetime(a5)
    bpl.opt  RandomEmitter_SpawnConfiguredRecord
    move.w  #RecControl_Retire, recRenderState(a5)
    rts
/*
 * Tick the configured spawn cooldown. On expiry, reload it even if the D400
 * pool is full. The child uses the source's selector/script, random X/Y masks,
 * and word-sized velocities; the sign choice complements the masked offset.
 * @input A5.l configured emitter record
 * @output A0.l child record only if allocation succeeded
 * @trash D0 D1 D2 A0
 * @effect decrements or reloads the spawn cooldown; may install one D400 child
 * @note CCR is not a success result: cooldown-only and child paths have different flag sources
 * @note not inputs: D1 - producers' +OffsetMask words are below $100 ($1F, $7, $3, $0), so AND clears the caller's upper byte
 */
RandomEmitter_SpawnConfiguredRecord:
    subq.w  #0x1, RandomEmitter_SpawnCooldown(a5)
    bpl.opt  RandomEmitter_Return
    move.w  RandomEmitter_SpawnInterval(a5), RandomEmitter_SpawnCooldown(a5)
    bsr.w  FindFreeRecord_D400
    bne.opt  RandomEmitter_Return
    move.b  RandomState.w, d0
    move.b  RandomState_Byte1.w, d1
    move.w  RandomEmitter_OffsetMaskX(a5), d2
    and.w  d2, d0
    move.w  RandomEmitter_OffsetMaskY(a5), d2
    and.w  d2, d1
    move.b  RandomState_Byte2.w, d2
    bpl.opt  RandomEmitter_CheckYSign
    eori.w  #0xffff, d0
RandomEmitter_CheckYSign:
    move.b  RandomState_Byte3.w, d2
    bmi.opt  RandomEmitter_InstallChild
    eori.w  #0xffff, d1
RandomEmitter_InstallChild:
    add.w  recScreenX(a5), d0
    add.w  recScreenY(a5), d1
    move.w  RandomEmitter_ChildSelector(a5), recType(a0)
    move.l  RandomEmitter_AppearanceScript(a5), RandomEmitter_ChildAppearanceScript(a0)
    move.w  d0, recScreenX(a0)
    move.w  d1, recScreenY(a0)
    move.w  RandomEmitter_VelocityX(a5), recMotionX(a0)
    move.w  RandomEmitter_VelocityY(a5), recMotionY(a0)
RandomEmitter_Return:
    rts

/*
 * Spawn one ScriptedAppearance record around a supplied point. Mask two random
 * bytes with D2/D3; the sign choice ones-complements, rather than negates, each
 * masked offset. The supplied longword velocities are copied unchanged.
 * @input D2.w X offset mask
 * @input D3.w Y offset mask
 * @input D4.l child X velocity
 * @input D5.l child Y velocity
 * @input D6.w base X coordinate
 * @input D7.w base Y coordinate
 * @output A0.l child record only if allocation succeeded
 * @trash D0 D1 D2 A0
 * @effect may install one D400 child; no source record is required
 * @note CCR is not a success result after child initialization
 * @note not inputs: D1 - with the D3 mask below $100, AND clears the caller's upper byte; a wider mask would expose it
 */
RandomOffsetRecord_Spawn:
    bsr.w  FindFreeRecord_D400
    bne.opt  RandomOffsetRecord_Return
    move.b  RandomState.w, d0
    move.b  RandomState_Byte1.w, d1
    and.w  d2, d0
    and.w  d3, d1
    move.b  RandomState_Byte2.w, d2
    bpl.opt  RandomOffsetRecord_CheckYSign
    eori.w  #0xffff, d0
RandomOffsetRecord_CheckYSign:
    move.b  RandomState_Byte3.w, d2
    bmi.opt  RandomOffsetRecord_InstallChild
    eori.w  #0xffff, d1
RandomOffsetRecord_InstallChild:
    add.w  d6, d0
    add.w  d7, d1
    move.w  #ObjectSelector_ScriptedAppearance, recType(a0)
    move.l  #AppearanceScript_BurstPal0, GenericEffect_AppearanceScript(a0)
    move.w  d0, recScreenX(a0)
    move.w  d1, recScreenY(a0)
    move.l  d4, recMotionX(a0)
    move.l  d5, recMotionY(a0)
RandomOffsetRecord_Return:
    rts
/*
 * Ground-impact bounce shell (dispatch row $007C). Phase $00 keeps or rolls
 * this record's horizontal direction (left/right of screen centre at $120)
 * and queues sound C6. While airborne it applies gravity, sheds one rising
 * scripted child every fourth frame, and on terrain contact retires the
 * shell and falls through into the four-gravity-children fan shared with
 * SevenChildBurstSetup - impact sound C5, screen shake, and four debris
 * records whose word velocities count 3,1,-1,-3.
 * @input A5.l shell record; +$04 zero selects the install phase
 * @trash D0 D1 D2 D3 D4 D5 D6 D7 A0
 * @effect queues sounds C6/C5; smoke children while airborne; debris fan at impact
 */
BouncingChildBurstEmitter_Update:
    move.w  BouncingChildBurstEmitter_LifecyclePhase(a5), d0
    bne.opt  BouncingChildBurstEmitter_AdvanceBounce
BouncingChildBurstEmitter_InitializeBounce:
    addq.w  #0x1, BouncingChildBurstEmitter_LifecyclePhase(a5)
    move.w  #RecControl_ApplyMotionX|RecControl_ApplyMotionY|RecControl_CullOutsideExtendedBounds|RecControl_CameraLinked, recRenderState(a5)
    move.b  d0, recCollisionMembership(a5)
    move.l  recMotionX(a5), d0
    bne.opt  BouncingChildBurstEmitter_QueueLaunchSound
    move.w  RandomState.w, d0
    andi.w  #0x7, d0
    beq.opt  BouncingChildBurstEmitter_QueueLaunchSound
    cmpi.w  #0x120, recScreenX(a5)
    bmi.opt  BouncingChildBurstEmitter_SetRightwardVelocity
    move.l  #-0x28000, recMotionX(a5)
    bra.opt  BouncingChildBurstEmitter_QueueLaunchSound
BouncingChildBurstEmitter_SetRightwardVelocity:
    move.l  #0x28000, recMotionX(a5)
BouncingChildBurstEmitter_QueueLaunchSound:
    move.b  #0xc6, d0
    jmp  SoundCommandQueue_Enqueue.l
BouncingChildBurstEmitter_AdvanceBounce:
    move.w  recMotionY(a5), d0
    bmi.opt  BouncingChildBurstEmitter_ApplyGravity
    cmpi.w  #0x6, d0
    bpl.opt  BouncingChildBurstEmitter_CheckGround
BouncingChildBurstEmitter_ApplyGravity:
    addi.l  #0x3800, recMotionY(a5)
BouncingChildBurstEmitter_CheckGround:
    move.w  d0, d0
    bmi.opt  BouncingChildBurstEmitter_EmitFallbackChild
    move.w  recScreenX(a5), d0
    move.w  recScreenY(a5), d1
    addi.w  #0x8, d1
    jsr  MapCollision_QueryPoint.l
    beq.opt  BouncingChildBurstEmitter_EmitFallbackChild
    move.b  #0xc5, d0
    jsr  SoundCommandQueue_Enqueue.l
    move.w  #0x10, ScreenShakeXCountdown.w
    move.w  #RecControl_Retire, recRenderState(a5)

/*
 * Stamps four GravityScriptAppearance records in one go, each with a decreasing
 * horizontal speed - D2 drops by two per record - all sharing the
 * appearance script at $056450.  The loop gives up the moment the pool is
 * full, leaving any already installed children active.
 *
 * Two entries reach this loop: the bouncing emitter falls through into it
 * when its ground contact retires the shell, and SevenChildBurstSetup calls
 * it directly as the opening wave of its defeat burst.
 */
BouncingChildBurstEmitter_SpawnFourGravityScriptAppearanceChildren:
    move.w  #0x3, d1
    move.w  #0x3, d2
    move.w  #0xfffd, d3
    move.w  #ObjectSelector_GravityScriptAppearance, d4
    move.l  #AppearanceScript_SparkPal0Fade, d5
    move.w  recScreenX(a5), d6
    move.w  recScreenY(a5), d7
BouncingChildBurstEmitter_EmitGravityScriptAppearanceChild:
    bsr.w  FindFreeRecord_D400
    bne.opt  BouncingChildBurstEmitter_Return
    move.w  d2, recMotionX(a0)
    subq.w  #0x2, d2
    move.w  d3, recMotionY(a0)
    move.w  d4, recType(a0)
    move.l  d5, RadialBurstChild_AppearanceScript(a0)
    move.w  d6, recScreenX(a0)
    move.w  d7, recScreenY(a0)
    dbra  d1, BouncingChildBurstEmitter_EmitGravityScriptAppearanceChild
    rts
BouncingChildBurstEmitter_EmitFallbackChild:
    move.w  SceneFrameCounter.w, d0
    andi.w  #0x3, d0
    bne.opt  BouncingChildBurstEmitter_Return
    bsr.w  FindFreeRecord_D400
    bne.opt  BouncingChildBurstEmitter_Return
    move.w  #0x0, recMotionX(a0)
    move.w  #0xfffe, recMotionY(a0)
    move.w  #ObjectSelector_ScriptedAppearance, recType(a0)
    move.l  #AppearanceScriptStep_BurstPal0FlickerMediumTail, GenericEffect_AppearanceScript(a0)
    move.w  recScreenX(a5), recScreenX(a0)
    move.w  recScreenY(a5), recScreenY(a0)
BouncingChildBurstEmitter_Return:
    rts
/*
 * One-shot burst in the order angle, angle+step, angle-step, angle+2*step,
 * angle-2*step, ... . The DBRA counter requests LastChildIndex+1 children,
 * not pairs. Every child receives the longword cycle velocity with -2 added
 * to its Y speed and enters GravityScriptAppearance_Update. Script end owns
 * child retirement; this producer retires after the burst or first failed
 * allocation, keeping any children already installed.
 * @input A5.l paired radial input record
 * @trash D0 D1 D2 D4 D5 D6 D7 A0 A1
 * @effect queues sound CE, may install D400 children, marks A5 for retirement
 * @note CCR does not report burst completion
 */
PairedRadialEmitter_Update:
    move.b  #0xce, d0
    jsr  SoundCommandQueue_Enqueue.l
    move.w  PairedRadialEmitter_LastChildIndex(a5), d7
    move.w  PairedRadialEmitter_AnglePhase(a5), d6
    move.w  PairedRadialEmitter_AngleStep(a5), d4
    move.w  d6, d5
PairedRadialEmitter_EmitPrimaryChild:
    bsr.w  FindFreeRecord_D400
    bne.opt  PairedRadialEmitter_Retire
    movea.l  #SineCycleLong, a1
    move.l  (a1, d6.w), d1
    movea.l  #CosineCycleLong, a1
    move.l  (a1, d6.w), d2
    addi.l  #0xfffe0000, d1
    move.l  d2, recMotionX(a0)
    move.l  d1, recMotionY(a0)
    move.w  #ObjectSelector_GravityScriptAppearance, recType(a0)
    move.l  #AppearanceScript_BurstPal0, RadialBurstChild_AppearanceScript(a0)
    move.w  recScreenX(a5), recScreenX(a0)
    move.w  recScreenY(a5), recScreenY(a0)
    sub.w  d4, d6
    andi.w  #LongwordCycleIndexMask, d6
    dbra  d7, PairedRadialEmitter_EmitSecondaryChild
PairedRadialEmitter_Retire:
    move.w  #RecControl_Retire, recRenderState(a5)
    rts
PairedRadialEmitter_EmitSecondaryChild:
    bsr.w  FindFreeRecord_D400
    bne.opt  PairedRadialEmitter_Retire
    add.w  d4, d5
    andi.w  #LongwordCycleIndexMask, d5
    movea.l  #SineCycleLong, a1
    move.l  (a1, d5.w), d1
    movea.l  #CosineCycleLong, a1
    move.l  (a1, d5.w), d2
    addi.l  #0xfffe0000, d1
    move.l  d2, recMotionX(a0)
    move.l  d1, recMotionY(a0)
    move.w  #ObjectSelector_GravityScriptAppearance, recType(a0)
    move.l  #AppearanceScript_BurstPal0, RadialBurstChild_AppearanceScript(a0)
    move.w  recScreenX(a5), recScreenX(a0)
    move.w  recScreenY(a5), recScreenY(a0)
    dbra  d7, PairedRadialEmitter_EmitPrimaryChild
    move.w  #RecControl_Retire, recRenderState(a5)
    rts
/*
 * Parent-dragged four-petal orbit (dispatch row $00D4). The defeat router
 * shared by OscillatingSpawnController and GravityBounceBody rolls
 * RandomState&$1E-$1A and converts the record in place on the $00 outcome;
 * the negative roll becomes PairedRadialEmitter
 * and the positive rolls become BouncingChildBurstEmitter.  The conversion
 * only retypes the record, so this initialize phase runs because +$04 was
 * left at zero.  Initialize allocates four $00F8 display children at the
 * emitter's position and keeps the partial set if the pool fills mid-way.
 * Each frame the emitter drags every child to the parent position plus the
 * rotating (sine, cosine) word scaled by the pulse counter, which grows one
 * pixel per frame: child 0 rides at r, child 1 at r+2r=3r, child 2 at -r
 * and child 3 at -r-2r=-3r. The second child on each side adds to the previous
 * absolute position rather than starting over at the parent. All partial
 * allocation sets are prefixes, with unused slots zeroed on initialization.
 * The child slots at +$50..+$56 are never revalidated,
 * so a child whose appearance script ends during this emitter's run
 * leaves its slot to be dragged by whoever reuses the record. The
 * $1F countdown permits 31 position updates; the next update retires only A5.
 * @input A5.l orbit record; +$04 zero selects the initialize phase
 * @input D1.w as the dispatcher left it: with child slot 0 empty and slot 1 live, child 1's X is D1 plus its
 *        offset (and its Y the pulse counter plus its offset); the original reads them unset
 * @trash D0 D1 D2 D3 D4 D5 D7 A0 A1
 * @effect queues sound CA once, allocates four D400 children, repositions them per frame
 * @note children retire through their own appearance scripts, not through this record
 */
FourChildOrbitEmitter_Update:
    move.w  FourChildOrbitEmitter_LifecyclePhase(a5), d0
    bne.w  FourChildOrbitEmitter_AdvanceOrbit
    addq.w  #0x1, FourChildOrbitEmitter_LifecyclePhase(a5)
    move.w  #RecControl_ApplyMotionX|RecControl_ApplyMotionY|RecControl_CullOutsideExtendedBounds|RecControl_CameraLinked, recRenderState(a5)
    move.b  d0, recCollisionMembership(a5)
    move.w  #0x1f, FourChildOrbitEmitter_Lifetime(a5)
    move.w  #0x80, FourChildOrbitEmitter_AnglePhase(a5)
    move.w  d0, FourChildOrbitEmitter_Child0Record(a5)
    move.w  d0, FourChildOrbitEmitter_Child1Record(a5)
    move.w  d0, FourChildOrbitEmitter_Child2Record(a5)
    move.w  d0, FourChildOrbitEmitter_Child3Record(a5)
    move.w  d0, FourChildOrbitEmitter_PulseCounter(a5)
    move.w  RandomState.w, d0
    andi.w  #0xe, d0
    btst  #0x0, SceneFrameCounter.w
    beq.opt  FourChildOrbitEmitter_StoreAngleStep
    eori.w  #0xffff, d0
FourChildOrbitEmitter_StoreAngleStep:
    move.w  d0, FourChildOrbitEmitter_AngleStep(a5)
    move.b  #0xca, d0
    jsr  SoundCommandQueue_Enqueue.l
    movea.l  a5, a1
    adda.w  #FourChildOrbitEmitter_Child0Record, a1
    move.w  #0x3, d7
FourChildOrbitEmitter_AllocateOrbitChild:
    bsr.w  FindFreeRecord_D400
    bne.opt  FourChildOrbitEmitter_ReturnAfterAllocationFailure
    move.w  a0, (a1)+
    move.w  #ObjectSelector_OrbitChildAppearance, recType(a0)
    move.l  #AppearanceScript_BurstPal0Flicker, OrbitChild_AppearanceScript(a0)
    move.w  recScreenX(a5), recScreenX(a0)
    move.w  recScreenY(a5), recScreenY(a0)
    dbra  d7, FourChildOrbitEmitter_AllocateOrbitChild
FourChildOrbitEmitter_ReturnAfterAllocationFailure:
    rts
FourChildOrbitEmitter_AdvanceOrbit:
    subq.w  #0x1, FourChildOrbitEmitter_Lifetime(a5)
    bmi.w  FourChildOrbitEmitter_RetireAfterLifetime
    addq.w  #0x1, FourChildOrbitEmitter_PulseCounter(a5)
    move.w  FourChildOrbitEmitter_AnglePhase(a5), d0
    add.w  FourChildOrbitEmitter_AngleStep(a5), d0
    andi.w  #TrigWave_OffsetMask, d0
    move.w  d0, FourChildOrbitEmitter_AnglePhase(a5)
    movea.l  #SineTable, a0
    movea.l  #CosineTable, a1
    move.w  (a0, d0.w), d2
    move.w  (a1, d0.w), d3
    move.w  FourChildOrbitEmitter_PulseCounter(a5), d0
    muls.w  d0, d2
    muls.w  d0, d3
    asl.l  #0x2, d2
    asl.l  #0x2, d3
    swap  d2
    swap  d3
    move.w  d2, d4
    move.w  d3, d5
    move.w  FourChildOrbitEmitter_Child0Record(a5), d7
    beq.opt  FourChildOrbitEmitter_CheckChild1
    movea.w  d7, a0
    move.w  recScreenY(a5), d0
    move.w  recScreenX(a5), d1
    add.w  d2, d0
    add.w  d3, d1
    move.w  d0, recScreenY(a0)
    move.w  d1, recScreenX(a0)
FourChildOrbitEmitter_CheckChild1:
    move.w  FourChildOrbitEmitter_Child1Record(a5), d7
    beq.opt  FourChildOrbitEmitter_CheckChild2
    movea.w  d7, a0
    asl.w  #0x1, d2
    asl.w  #0x1, d3
    add.w  d2, d0
    add.w  d3, d1
    move.w  d0, recScreenY(a0)
    move.w  d1, recScreenX(a0)
FourChildOrbitEmitter_CheckChild2:
    move.w  FourChildOrbitEmitter_Child2Record(a5), d7
    beq.opt  FourChildOrbitEmitter_CheckChild3
    movea.w  d7, a0
    move.w  recScreenY(a5), d0
    move.w  recScreenX(a5), d1
    sub.w  d4, d0
    sub.w  d5, d1
    move.w  d0, recScreenY(a0)
    move.w  d1, recScreenX(a0)
FourChildOrbitEmitter_CheckChild3:
    move.w  FourChildOrbitEmitter_Child3Record(a5), d7
    beq.opt  FourChildOrbitEmitter_ReturnAfterOrbitUpdate
    movea.w  d7, a0
    asl.w  #0x1, d4
    asl.w  #0x1, d5
    sub.w  d4, d0
    sub.w  d5, d1
    move.w  d0, recScreenY(a0)
    move.w  d1, recScreenX(a0)
FourChildOrbitEmitter_ReturnAfterOrbitUpdate:
    rts
FourChildOrbitEmitter_RetireAfterLifetime:
    move.w  #RecControl_Retire, recRenderState(a5)
    rts
/*
 * Falling configured emitter update (dispatch row $00E0). Like $0078, no
 * rooted producer is established: the Ancient Ruins house's falling phase keeps its
 * own selector and calls RandomFallingEmitter_SpawnConfiguredRecord
 * directly. This row's hypothetical constructor supplies +$48 lifetime and the
 * configured input view; initialization hides it and zeros cooldown.
 * @input A5.l falling configured record; +$04 zero initializes, +$48 signed countdown
 * @trash D0 D1 D2 D3 A0
 * @effect decrements lifetime, delegates falling-child emission, or retires A5
 * @evidence Structural
 * @note not inputs: D1 - producers' +OffsetMask words are below $100, so AND clears the caller's upper byte
 */
FallingConfiguredEmitter_Update:
    move.w  FallingConfiguredEmitter_LifecyclePhase(a5), d0
    bne.opt  FallingConfiguredEmitter_AdvanceEmitter
    addq.w  #0x1, FallingConfiguredEmitter_LifecyclePhase(a5)
    move.w  d0, RandomEmitter_SpawnCooldown(a5)
    move.b  d0, recCollisionMembership(a5)
    move.w  #RecControl_ApplyMotionX|RecControl_ApplyMotionY|RecControl_CameraLinked, recRenderState(a5)
    rts
FallingConfiguredEmitter_AdvanceEmitter:
    subq.w  #0x1, FallingConfiguredEmitter_Lifetime(a5)
    bpl.opt  RandomFallingEmitter_SpawnConfiguredRecord
    move.w  #RecControl_Retire, recRenderState(a5)
    rts
/*
 * Falling variant of the configured emitter. Reloads cooldown before trying
 * D400; derives horizontal speed from the random sign byte, fixes vertical
 * speed at -4, and occasionally enqueues sound CE after a successful spawn.
 * @input A5.l configured falling emitter record
 * @output A0.l child record only if allocation succeeded
 * @trash D0 D1 D2 D3 A0
 * @effect decrements or reloads cooldown; may install one child and enqueue sound CE
 * @note CCR is not a stable spawn-success result across all return paths
 * @note not inputs: D1 - producers' +OffsetMask words are below $100, so AND clears the caller's upper byte
 */
RandomFallingEmitter_SpawnConfiguredRecord:
    subq.w  #0x1, RandomEmitter_SpawnCooldown(a5)
    bpl.opt  RandomFallingEmitter_Return
    move.w  RandomEmitter_SpawnInterval(a5), RandomEmitter_SpawnCooldown(a5)
    bsr.w  FindFreeRecord_D400
    bne.opt  RandomFallingEmitter_Return
    move.b  RandomState.w, d0
    move.b  RandomState_Byte1.w, d1
    move.w  RandomEmitter_OffsetMaskX(a5), d2
    and.w  d2, d0
    move.w  RandomEmitter_OffsetMaskY(a5), d2
    and.w  d2, d1
    move.l  #0x18000, d3
    move.b  RandomState_Byte2.w, d2
    bpl.opt  RandomFallingEmitter_CheckVerticalSign
    eori.w  #0xffff, d0
    eori.l  #0xffffffff, d3
RandomFallingEmitter_CheckVerticalSign:
    move.b  RandomState_Byte3.w, d2
    bmi.opt  RandomFallingEmitter_InstallChild
    eori.w  #0xffff, d1
RandomFallingEmitter_InstallChild:
    add.w  recScreenX(a5), d0
    add.w  recScreenY(a5), d1
    move.w  RandomEmitter_ChildSelector(a5), recType(a0)
    move.l  RandomEmitter_AppearanceScript(a5), RandomEmitter_ChildAppearanceScript(a0)
    move.w  d0, recScreenX(a0)
    move.w  d1, recScreenY(a0)
    move.l  d3, recMotionX(a0)
    move.w  #0xfffc, recMotionY(a0)
    move.w  SceneFrameCounter.w, d0
    andi.w  #0x7, d0
    bne.opt  RandomFallingEmitter_Return
    move.b  #0xce, d0
    jmp  SoundCommandQueue_Enqueue.l
RandomFallingEmitter_Return:
    rts
/*
 * Radial particle emitter (dispatch row $00F0). No rooted producer installs
 * this selector in maintained source, so the update row is unrooted. Its
 * cooldown tick between the lifetime branch and the child entry below is
 * unreachable: the live advance path spawns a child every frame while the
 * decremented +$48 lifetime stays nonnegative, and +$4A is reloaded only
 * by that dead fragment. The shared child entry below is live.
 * @input A5.l radial-particle record; +$04 zero initializes, +$48 signed countdown
 * @trash D0 A0 A1
 * @effect clears membership and sets a hidden motion policy on init; later emits each surviving frame or retires
 * @evidence Structural
 */
RadialParticleEmitter_Update:
    move.w  RadialParticleEmitter_LifecyclePhase(a5), d0
    bne.opt  RadialParticleEmitter_AdvanceEmitter
    addq.w  #0x1, RadialParticleEmitter_LifecyclePhase(a5)
    move.w  #RecControl_ApplyMotionX|RecControl_ApplyMotionY|RecControl_CullOutsideExtendedBounds|RecControl_CameraLinked, recRenderState(a5)
    move.b  d0, recCollisionMembership(a5)
    move.w  #0x0, RadialParticleEmitter_SpawnCooldown(a5)
    rts
RadialParticleEmitter_AdvanceEmitter:
    subq.w  #0x1, RadialParticleEmitter_Lifetime(a5)
    bpl.opt  RadialParticleEmitter_EmitRadialChild
    move.w  #RecControl_Retire, recRenderState(a5)
    rts
    subq.w  #0x1, RadialParticleEmitter_SpawnCooldown(a5)
    bpl.opt  RadialParticleEmitter_Return
    move.w  RadialParticleEmitter_SpawnInterval(a5), RadialParticleEmitter_SpawnCooldown(a5)
/*
 * Spawn one LifetimeRetirement child at the source position. It travels
 * hidden until its lifetime ends, then converts to ScriptedAppearance and
 * retires when that script ends. The child's
 * script and lifetime come from the caller's +$4C and +$50, so a caller only
 * configures those two fields; velocity is a random 32-entry longword-cycle
 * direction, copied unchanged.  Z=1 with D0=0 on success; D400 exhaustion
 * returns Z=0 with the occupied selector in D0 and no child.  The banner
 * engine's radial launch effect configures its own record's +$4C/+$50 and
 * calls this entry every eighth frame for the length of its burst phase.
 * @input A5.l emitter input record (+$4C script, +$50 child lifetime)
 * @output A0.l installed child only when Z=1
 * @output D0.w zero on success, nonzero occupied selector when D400 is full
 * @trash D0 A0 A1
 * @effect Z=1 only on success; installs one D400 child
 */
RadialParticleEmitter_SpawnChild:
RadialParticleEmitter_EmitRadialChild:
    bsr.w  FindFreeRecord_D400
    bne.opt  RadialParticleEmitter_Return
    move.w  RandomState.w, d0
    andi.w  #LongwordCycleIndexMask, d0
    movea.l  #SineCycleLong, a1
    move.l  (a1, d0.w), recMotionY(a0)
    movea.l  #CosineCycleLong, a1
    move.l  (a1, d0.w), recMotionX(a0)
    move.w  #ObjectSelector_LifetimeRetirement, recType(a0)
    move.l  RadialParticleEmitter_AppearanceScript(a5), RadialParticleChild_AppearanceScript(a0)
    move.w  RadialParticleEmitter_ChildLifetime(a5), RadialParticleChild_Lifetime(a0)
    move.w  recScreenX(a5), recScreenX(a0)
    move.w  recScreenY(a5), recScreenY(a0)
    moveq  #0, d0
RadialParticleEmitter_Return:
    rts
/*
 * One-shot seven-child spread (dispatch row $01D8). Seven children leave at
 * word-table angles starting +$40 below the seeded +$48 centre, stepping
 * $18 (a third of a quadrant) per child. Each child advances the RNG, picks
 * a two-tier speed by shifting the word sine/cosine four or five places,
 * and alternates between the two spark scripts by random bit 2 as a masked
 * ScriptedAppearance record. The producer always retires itself - after the
 * last child or at the first pool failure, keeping what was installed.
 * @input A5.l producer record; +$48 pre-seeded centre angle
 * @trash D0 D1 D2 D6 D7 A0 A2 A3
 * @effect queues sound CE once; up to seven D400 children; always retires
 */
RandomRadialSpreadEmitter_Update:
    move.b  #0xce, d0
    jsr  SoundCommandQueue_Enqueue.l
    move.w  #0x6, d7
    move.w  RandomRadialSpreadEmitter_AnglePhase(a5), d6
    subi.w  #0x40, d6
    andi.w  #TrigWave_OffsetMask, d6
RandomRadialSpreadEmitter_EmitNextChild:
    jsr  Random_Next.l
    bsr.w  FindFreeRecord_D400
    bne.opt  RandomRadialSpreadEmitter_RetireEmitter
    move.b  RandomState_Byte1.w, d0
    andi.w  #0x1, d0
    addq.w  #0x4, d0
    movea.l  #SineTable, a2
    movea.l  #CosineTable, a3
    move.w  (a2, d6.w), d1
    move.w  (a3, d6.w), d2
    ext.l  d1
    ext.l  d2
    asl.l  d0, d1
    asl.l  d0, d2
    move.l  d2, recMotionX(a0)
    move.l  d1, recMotionY(a0)
    move.w  #ObjectSelector_MaskedScriptAppearance, recType(a0)
    btst  #0x2, RandomState_Byte1.w
    bne.opt  RandomRadialSpreadEmitter_SelectAlternateAppearance
    move.l  #AppearanceScript_BurstPal0, AlternateBurstChild_AppearanceScript(a0)
    bra.opt  RandomRadialSpreadEmitter_InstallChild
RandomRadialSpreadEmitter_SelectAlternateAppearance:
    move.l  #AppearanceScript_BurstPal0Flicker, AlternateBurstChild_AppearanceScript(a0)
RandomRadialSpreadEmitter_InstallChild:
    move.w  recScreenX(a5), recScreenX(a0)
    move.w  recScreenY(a5), recScreenY(a0)
    addi.w  #0x18, d6
    andi.w  #0x1fe, d6
    dbra  d7, RandomRadialSpreadEmitter_EmitNextChild
RandomRadialSpreadEmitter_RetireEmitter:
    move.w  #RecControl_Retire, recRenderState(a5)
    rts
/*
 * One-shot defeat-burst conversion (dispatch row $02F4), reached in place
 * from defeated or impacted records and freshly constructed by several
 * stage and Dice Palace producers.  This entry replays the bouncing
 * emitter's ground-impact fan, seeds the burst view (centre cycle entry
 * $60 in +$48, child selector in +$4A), raises the record 16 pixels, and
 * falls through; it never reads or branches on +$04.
 * @input A5.l burst record, positioned and membership-cleared by its producer
 * @trash D0 D1 D2 D3 D4 D5 D6 D7 A0 A2 A3 A4
 * @effect may install the four GravityScriptAppearance children, retypes A5 into its first burst child
 * @note CCR does not report whether either wave completed
 */
SevenChildBurstSetup_Update:
    bsr.w  BouncingChildBurstEmitter_SpawnFourGravityScriptAppearanceChildren
    move.w  #0x60, SevenChildBurstEmitter_AnglePhase(a5)
    move.w  #ObjectSelector_ScriptedAppearance, SevenChildBurstEmitter_ChildSelector(a5)
    subi.w  #0x10, recScreenY(a5)
/*
 * One-shot seven-child burst (dispatch row $01E0, also reached by falling
 * through the setup above; the underground-mine formation Soldier converts
 * straight to this row on defeat).  The record itself becomes the first
 * child: A0 starts on A5, so recType takes the selector stored in +$4A and
 * +$04 is zeroed so the record's next dispatch runs its appearance install.
 * Six further children are allocated from D400; a full pool keeps the
 * partial burst and the already-converted record, so no producer is ever
 * left behind as an emitter.  Child angles walk the 32-entry longword cycle
 * from six entries below the +$48 entry to six above in two-entry steps, and
 * the speed shifts below separate them by speed, not angle.
 * @input A5.l burst record; +$48 centre cycle entry, +$4A child selector
 * @trash D0 D1 D2 D3 D4 D5 D6 D7 A0 A2 A3 A4
 * @effect queues sound C5 once, retypes A5 into its first child, installs D400 children
 * @note CCR does not report burst completion
 */
SevenChildBurstEmitter_Update:
    move.b  #0xc5, d0
    jsr  SoundCommandQueue_Enqueue.l
    move.w  #RecControl_Hidden, recRenderState(a5)
    move.w  #0x0, SevenChildBurstEmitter_LifecyclePhase(a5)
    movea.l  #SineCycleLong, a2
    movea.l  #CosineCycleLong, a3
    movea.l  #BurstSpeedShifts, a4
    move.w  #0x6, d7
    move.w  SevenChildBurstEmitter_ChildSelector(a5), d4
    move.w  SevenChildBurstEmitter_AnglePhase(a5), d6
    subi.w  #0x18, d6
    andi.w  #LongwordCycleIndexMask, d6
    moveq  #0, d5
    movea.w  a5, a0
    bra.opt  SevenChildBurstEmitter_InstallBurstChild
SevenChildBurstEmitter_AllocateBurstChild:
    jsr  FindFreeRecord_D400(pc)
    bne.opt  SevenChildBurstEmitter_Return
SevenChildBurstEmitter_InstallBurstChild:
    move.l  (a2, d6.w), d1
    move.l  (a3, d6.w), d2
    move.w  (a4, d5.w), d3
    asl.l  d3, d1
    asl.l  d3, d2
    asr.l  #0x2, d1
    asr.l  #0x2, d2
    move.l  d2, recMotionX(a0)
    move.l  d1, recMotionY(a0)
    move.w  d4, recType(a0)
    move.l  #AppearanceScript_BurstPal0, SevenChildBurstEmitter_ChildAppearanceScript(a0)
    move.w  recScreenX(a5), recScreenX(a0)
    move.w  recScreenY(a5), recScreenY(a0)
    addq.w  #0x8, d6
    andi.w  #LongwordCycleIndexMask, d6
    addq.w  #0x2, d5
    dbra  d7, SevenChildBurstEmitter_AllocateBurstChild
SevenChildBurstEmitter_Return:
    rts

/*
 * Speed shift per burst child, walked two bytes per child in D5.  A child's
 * velocity is (longword cycle entry << shift) >> 2, so the middle child's
 * $0003 makes it the fastest and the two $0000 edge children the slowest:
 * the seven records share one angle fan and spread apart in flight.
 */
BurstSpeedShifts:
    .2byte  0x0000,0x0001,0x0002,0x0003,0x0002,0x0001,0x0000

/*
 * Selector $0214 is a one-shot constructor, not a recurring emitter update.
 * It converts A5 itself to selector $00F8, then attempts the configured number
 * of additional D400 children. All children enter ScriptedAppearance_Update;
 * a terminating appearance script retires them through that shared handler.
 * @input A5.l configured radial input record
 * @trash A0 A1 A2 D0 D1 D2 D3 D4 D5 D6 D7
 * @effect converts A5 to a moving scripted child and may create more D400 children
 * @note the source conversion succeeds even if later child allocation fails
 */
ConfiguredRadialChildEmitter_Update:
    movea.l  #SineTable, a1
    movea.l  #CosineTable, a2
    move.w  ConfiguredRadialChildEmitter_AnglePhase(a5), d1
    move.w  ConfiguredRadialChildEmitter_AngleStep(a5), d2
    move.w  ConfiguredRadialChildEmitter_VelocityXScale(a5), d3
    move.w  ConfiguredRadialChildEmitter_VelocityYScale(a5), d4
    move.l  ConfiguredRadialChildEmitter_AppearanceScript(a5), d5
    move.w  #0x1fe, d6
    move.w  ConfiguredRadialChildEmitter_AdditionalChildCount(a5), d7
    movea.w  a5, a0
    bra.opt  ConfiguredRadialChildEmitter_InstallChild
/*
 * Emit D7+1 configured radial children from A5, advancing D1 by D2 after
 * each child. An exhausted D400 pool stops the remaining burst, without
 * rollback. The reclaiming allocator can overwrite A1 and D1 when it reuses
 * an existing appearance record; this entry does not save either register.
 * @input A5.l source record
 * @input A1.l sine table
 * @input A2.l cosine table
 * @input D1.w starting table index
 * @input D2.w angular step
 * @input D3.w X velocity scale
 * @input D4.w Y velocity scale
 * @input D5.l child appearance script
 * @input D6.w table-index mask
 * @input D7.w last child index, producing D7+1 children
 * @trash A0 A1 D0 D1 D7
 * @effect may reclaim an appearance record; installs children until count or pool failure
 * @note CCR does not report whether the whole burst completed
 */
ConfiguredRadialChildEmitter_EmitChildren:
    /* On reclaim, A1 becomes the cleared-record end and D1 becomes zero. */
    jsr  FindFreeRecordAndClearOne_D400(pc)
    bne.opt  ConfiguredRadialChildEmitter_Return
ConfiguredRadialChildEmitter_InstallChild:
    move.w  #ObjectSelector_OrbitChildAppearance, recType(a0)
    move.l  d5, OrbitChild_AppearanceScript(a0)
    move.w  recScreenX(a5), recScreenX(a0)
    move.w  recScreenY(a5), recScreenY(a0)
    move.w  (a1, d1.w), d0
    muls.w  d4, d0
    move.l  d0, recMotionY(a0)
    move.w  (a2, d1.w), d0
    muls.w  d3, d0
    move.l  d0, recMotionX(a0)
    add.w  d2, d1
    and.w  d6, d1
    dbra  d7, ConfiguredRadialChildEmitter_EmitChildren
ConfiguredRadialChildEmitter_Return:
    rts
/*
 * Four-corner diagonal burst (dispatch row $011C). Converts this record in
 * place into the up-right quarter ((-1,+1) word velocities), then stamps
 * three children at the remaining corners: up-left, down-right, down-left.
 * All four run the same four-row appearance script as $0100 records and retire
 * through it; a full pool keeps whatever corners were installed. Its one
 * producer is the airborne-launch initializer, which stamps a fresh record
 * at the launcher's position as the throw begins.
 * @input A5.l record to convert; position preserved
 * @trash D0 D1 D2 A0
 * @effect converts A5 and up to three D400 children into the four corners
 */
CardinalChildBurstEmitter_Update:
    move.w  #0x100, d2
    move.l  #AppearanceScript_ImpactFlashPal0, d1
    move.w  d2, recType(a5)
    move.l  d1, CardinalChildBurstEmitter_AppearanceScript(a5)
    move.w  #0xffff, recMotionY(a5)
    move.w  #0x1, recMotionX(a5)
    bsr.w  FindFreeRecord_D400
    bne.opt  CardinalChildBurstEmitter_ReturnAfterChildBurst
    move.w  d2, recType(a0)
    move.l  d1, GenericEffect_AppearanceScript(a0)
    move.w  #0xffff, recMotionY(a0)
    move.w  #0xffff, recMotionX(a0)
    move.w  recScreenX(a5), recScreenX(a0)
    move.w  recScreenY(a5), recScreenY(a0)
    bsr.w  FindFreeRecord_D400
    bne.opt  CardinalChildBurstEmitter_ReturnAfterChildBurst
    move.w  d2, recType(a0)
    move.l  d1, GenericEffect_AppearanceScript(a0)
    move.w  #0x1, recMotionY(a0)
    move.w  #0x1, recMotionX(a0)
    move.w  recScreenX(a5), recScreenX(a0)
    move.w  recScreenY(a5), recScreenY(a0)
    bsr.w  FindFreeRecord_D400
    bne.opt  CardinalChildBurstEmitter_ReturnAfterChildBurst
    move.w  d2, recType(a0)
    move.l  d1, GenericEffect_AppearanceScript(a0)
    move.w  #0x1, recMotionY(a0)
    move.w  #0xffff, recMotionX(a0)
    move.w  recScreenX(a5), recScreenX(a0)
    move.w  recScreenY(a5), recScreenY(a0)
CardinalChildBurstEmitter_ReturnAfterChildBurst:
    rts
/*
 * Trailing-smoke projectile (dispatch row $01A4). No lifecycle phase: each
 * frame it re-asserts its render word, retires on its first terrain
 * contact, applies gravity below Y velocity +4, bleeds $400 per frame from
 * its horizontal velocity toward zero, and sheds one static smoke child
 * every fourth frame. Producers supply the initial motion at throw time.
 * @input A5.l projectile record with producer-supplied motion
 * @trash D0 D1 D2 A0
 * @effect smoke children every fourth frame until terrain contact
 */
AirborneSmokeEmitter_Update:
    move.w  #RecControl_ApplyMotionX|RecControl_ApplyMotionY|RecControl_CullOutsideExtendedBounds|RecControl_CameraLinked, recRenderState(a5)
    move.w  recScreenX(a5), d0
    move.w  recScreenY(a5), d1
    jsr  MapCollision_QueryPoint.l
    beq.opt  AirborneSmokeEmitter_ApplyAirborneMotion
    move.w  #RecControl_Retire, recRenderState(a5)
    rts
AirborneSmokeEmitter_ApplyAirborneMotion:
    cmpi.w  #0x4, recMotionY(a5)
    bpl.opt  AirborneSmokeEmitter_ApplyVerticalGravity
    addi.l  #0x4000, recMotionY(a5)
AirborneSmokeEmitter_ApplyVerticalGravity:
    btst  #0x7, recMotionX(a5)
    bne.opt  AirborneSmokeEmitter_AccelerateRight
    subi.l  #0x400, recMotionX(a5)
    bra.opt  AirborneSmokeEmitter_EmitSmoke
AirborneSmokeEmitter_AccelerateRight:
    addi.l  #0x400, recMotionX(a5)
AirborneSmokeEmitter_EmitSmoke:
    move.w  SceneFrameCounter.w, d0
    andi.w  #0x3, d0
    bne.opt  AirborneSmokeEmitter_Return
    jsr  FindFreeRecord_D400(pc)
    bne.opt  AirborneSmokeEmitter_Return
    move.w  #ObjectSelector_ScriptedAppearance, recType(a0)
    move.l  #AppearanceScript_SmokePuffPal3Fast, AirborneSmokeEmitter_AppearanceScript(a0)
    move.w  recScreenX(a5), recScreenX(a0)
    move.w  recScreenY(a5), recScreenY(a0)
AirborneSmokeEmitter_Return:
    rts
