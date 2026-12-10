/* MODULE OWNERSHIP */
/* @module shared_effect_record_updates $056824 $056FBA */
/* @region m68k_code shared_effect_and_bouncing_orb_updates $056824 $056FBA */
/* @external Angle_FromDeltaXY $003202 */
/* @external Angle_QuantizeD2To32 $02A240 */
/* @external AppearanceScript_SparkPal0Fade $056450 */
/* @external AppearanceScript_SharedEffectRecordUpdates_01 $05647A */
/* @external AppearanceScript_ImpactFlashPal0 $0565D4 */
/* @external AppearanceScript_ImpactFlashPal0Fast $0565F6 */
/* @external AppearanceScript_StepFromA0 $056100 */
/* @external FindFreeRecord_CE00 $055F6A */
/* @external FindFreeRecord_D400 $055FC0 */
/* @external MapCollision_QueryPoint $00B95A */
/* @external AirborneTerrainEffect_PackedAnimation $0E085E */
/* @external ScriptedAppearance_Install $056206 */
/* @external ColorMazeBouncingOrb_TileAttributesByOrientation $0461CA */
/* @external LandingTransition_SelectNextBehaviour $02AAE2 */
/* @external SoundCommandQueue_Enqueue $003196 */
/* @external SineTable $02977C */
/* @external CosineTable $0297FC */
/* @external SineCycleLong $05818C */
/* @external CosineCycleLong $0581AC */
/* END MODULE OWNERSHIP */
/*
 * Shared short-lived record updates use A5 as the active object record and
 * preserve the engine's render/cull handoff. Timed, parent-linked, gravity,
 * visibility, and velocity-drift variants retain distinct +$48 unions.
 * The bouncing-orb attack entries share the angle/appearance lifecycle but
 * differ in startup, bounds, and contact policy. Consumers of the longword
 * sine/cosine cycle use the public orbit_waveform_table data interface.
 * Update entries return no public CCR result and preserve A5. Constructors
 * supply timers, links, motion and resources before dispatch; clearing an
 * allocated record is not this module's responsibility. Retirement flags are
 * consumed by the common record scheduler, not immediate pool deallocation.
 */

    .section .rom.shared_effect_record_updates,"ax",@progbits

    .global AimAtRecordInA0
    .global SpawnRecordFromD400AtOffset
    .global SpawnRecordFromCE00AtOffset
    .global BouncingOrbAttack_ClearCameraLink_Update
    .global TimedFlashRecord_Update
    .global ParentLinkedOffsetEffect_Update
    .global GravityFallingChild_Update
    .global FallingChild_Update
    .global GravityLifetimeEffect_Update
    .global LifetimeEffect_Update
    .global FlashingGravityEffect_Update
    .global VelocityDriftParticle_Update
    .global TimedRetireEffect_Update
    .global ParentVisibilityFlashEffect_Update
    .global ParentRelativeOrbitEffect_Update
    .global GravityLandingEffect_Update
    .global BouncingOrbAttack_ClearPriority_Update
    .global BouncingOrbAttack_Update
    .global BouncingOrbAttack_Bounded_Update
    .global BouncingOrbAttack_Contact_Update
    .global AirborneTerrainEffect_Update

    .extern Angle_FromDeltaXY
    .extern Angle_QuantizeD2To32
    .extern AppearanceScript_SparkPal0Fade
    .extern AppearanceScript_SharedEffectRecordUpdates_01
    .extern AppearanceScript_ImpactFlashPal0
    .extern AppearanceScript_ImpactFlashPal0Fast
    .extern AppearanceScript_StepFromA0
    .extern FindFreeRecord_CE00
    .extern FindFreeRecord_D400
    .extern MapCollision_QueryPoint
    .extern AirborneTerrainEffect_PackedAnimation
    .extern ScriptedAppearance_Install
    .extern ColorMazeBouncingOrb_TileAttributesByOrientation
    .extern LandingTransition_SelectNextBehaviour
    .extern SoundCommandQueue_Enqueue
    .extern SineTable
    .extern CosineTable
    .extern SineCycleLong
    .extern CosineCycleLong

    .include "../../gnu/shared_routines.inc"

    .include "../../gnu/game_ram.inc"
#include "../../gnu/objects/collision_fields.inc"
    .include "../../gnu/objects/effect_fields.inc"
    .include "../../gnu/objects/orbit_waveform_fields.inc"
#include "../../gnu/objects/render_fields.inc"
    .include "../../gnu/objects/record_fields.inc"
    .include "../../gnu/objects/selectors.inc"
    .include "../../gnu/objects/sprite_list_animation_fields.inc"
    .include "../../gnu/hardware/vdp.inc"
    .include "../../gnu/trig_wave.inc"
    .include "../../gnu/sound/sound_control.inc"

    .equ VelocityDriftParticle_MotionDeltaX, 0x4C
    .equ VelocityDriftParticle_MotionDeltaY, 0x50
    .equ TimedRetireEffect_Lifetime, 0x48
    .equ GravityLandingEffect_Lifetime, 0x48
    .equ BouncingOrbAttack_LifecyclePhase, 0x04
    .equ BouncingOrbAttack_StartupTimer, 0x4A
    .equ BouncingOrbAttack_AnglePhase, 0x48
    .equ BouncingOrbAttack_AppearanceScript, 0x48
    .equ BouncingOrbAttack_Bounded_LifecyclePhase, 0x04
    .equ BouncingOrbAttack_Bounded_StartupTimer, 0x4A
    .equ BouncingOrbAttack_Bounded_AnglePhase, 0x48
    .equ BouncingOrbAttack_Bounded_AppearanceScript, 0x48
    .equ BouncingOrbAttack_Contact_LifecyclePhase, 0x04
    .equ BouncingOrbAttack_Contact_StartupTimer, 0x4A
    .equ BouncingOrbAttack_Contact_AppearanceScript, 0x48
    .equ AirborneTerrainEffect_LifecyclePhase, 0x04
    .equ AirborneTerrainEffect_AnglePhase, 0x48
    .equ ParentOffset_Phase_Active, 1
    .equ OrbAttack_Phase_Init, 0
    .equ OrbAttack_Phase_Startup, 1
    .equ OrbAttack_Phase_Active, 2
    .equ OrbAttack_ScriptAngleMask, 0x3C

/*
 * Phase-free countdown/visibility record. Even after expiry the flash mask
 * updates visibility; the retirement bit remains set in either result.
 * @input A5.l record with lifetime +$4A and frame mask +$48
 * @trash D0
 * @effect decrements lifetime; toggles visibility; marks expired record retired
 */
TimedFlashRecord_Update:
    subq.w  #0x1, TimedFlashRecord_Lifetime(a5)
    bpl.opt  TimedFlashRecord_UpdateRenderVisibility
    move.w  #RecControl_Retire, recRenderState(a5)
TimedFlashRecord_UpdateRenderVisibility:
    move.w  SceneFrameCounter.w, d0
    and.w  TimedFlashRecord_FlashMask(a5), d0
    bne.opt  TimedFlashRecord_DisableRenderingForFlashFrame
    ori.w  #RecControl_RenderEnabled, recRenderState(a5)
    rts
TimedFlashRecord_DisableRenderingForFlashFrame:
    andi.w  #RecControl_RenderEnabledClearMask, recRenderState(a5)
    rts
/*
 * Melee/mine constructors supply a reciprocal +$58 link and signed word
 * offsets. Phase 0 installs collision policy; nonzero phase follows the
 * parent. Link loss retires only this child; expiry also clears the backlink.
 * Contact converts to ScriptedAppearance in phase 1 and installs its first
 * row immediately, overwriting the lifetime/offset union at +$48.
 * @input A5.l linked record, parent +$58, lifetime +$48, offsets +$4A/+$4C
 * @trash D0 A0
 * @effect follows parent, retires, or installs AppearanceScript_ImpactFlashPal0
 */
ParentLinkedOffsetEffect_Update:
    move.w  ParentLinkedOffsetEffect_LifecyclePhase(a5), d0
    bne.opt  ParentLinkedOffsetEffect_UpdateLinkedChild
    addq.w  #0x1, ParentLinkedOffsetEffect_LifecyclePhase(a5)
    move.w  #RecControl_ApplyMotionX|RecControl_ApplyMotionY|RecControl_CameraLinked, recRenderState(a5)
    move.b  #CollisionPolicy_AttackTagMask, recCollisionPolicy(a5)
    rts
ParentLinkedOffsetEffect_UpdateLinkedChild:
    movea.w  ParentLinkedOffsetEffect_ParentRecord(a5), a0
    move.w  ParentLinkedOffsetEffect_ParentRecord(a0), d0
    cmpa.w  d0, a5
    bne.opt  ParentLinkedOffsetEffect_RetireAfterParentLoss
    subq.w  #0x1, ParentLinkedOffsetEffect_Lifetime(a5)
    bpl.opt  ParentLinkedOffsetEffect_ApplyParentOffset
    move.w  #0x0, ParentLinkedOffsetEffect_ParentRecord(a0)
ParentLinkedOffsetEffect_RetireAfterParentLoss:
    move.w  #RecControl_Retire, recRenderState(a5)
ParentLinkedOffsetEffect_ReturnAfterRetire:
    rts
ParentLinkedOffsetEffect_ApplyParentOffset:
    move.w  recScreenX(a0), d0
    add.w  ParentLinkedOffsetEffect_OffsetX(a5), d0
    move.w  d0, recScreenX(a5)
    move.w  recScreenY(a0), d0
    add.w  ParentLinkedOffsetEffect_OffsetY(a5), d0
    move.w  d0, recScreenY(a5)
    btst  #CollisionStatus_Damage3TargetBit, recCollisionStatus(a5)
    beq.opt  ParentLinkedOffsetEffect_ReturnAfterRetire
    move.w  #ParentOffset_Phase_Active, ParentLinkedOffsetEffect_LifecyclePhase(a5)
    move.w  #ObjectSelector_ScriptedAppearance, recType(a5)
    move.l  #AppearanceScript_ImpactFlashPal0, ParentLinkedOffsetEffect_AppearanceScript(a5)
    move.b  #0x60, recRenderPriorityBucket(a5)
    jmp  ScriptedAppearance_Install(pc)
/*
 * Banner/emitter children share the supplied packed mapping and +$48 lifetime.
 * Phase 0 initializes render fields without consuming a tick or adding gravity.
 * @input A5.l falling child with mapping, motion and lifetime supplied
 * @trash D0
 * @effect later phases add $4000 to Y motion, then decrement lifetime/retire
 */
GravityFallingChild_Update:
    move.w  FallingChild_LifecyclePhase(a5), d0
    beq.opt  FallingChild_InitializeFallingChild
    addi.l  #0x4000, recMotionY(a5)
    bra.opt  FallingChild_UpdateLifetime
/*
 * Same initialize/countdown contract without gravity; motion remains supplied.
 * @input A5.l falling child with mapping, motion and lifetime supplied
 * @trash D0
 * @effect installs phase 1 or decrements +$48 and marks retirement on negative
 */
FallingChild_Update:
    move.w  FallingChild_LifecyclePhase(a5), d0
    bne.opt  FallingChild_UpdateLifetime
FallingChild_InitializeFallingChild:
    addq.w  #0x1, FallingChild_LifecyclePhase(a5)
    move.w  #RecControl_RenderMovingTimedPackedCameraCulled, recRenderState(a5)
    move.b  #0xb0, recRenderPriorityBucket(a5)
    move.w  #0x480, recTileAttributes(a5)
    move.w  d0, recWordMappingTimer(a5)
    rts
FallingChild_UpdateLifetime:
    subq.w  #0x1, FallingChild_Lifetime(a5)
    bpl.opt  FallingChild_ReturnAlive
    move.w  #RecControl_Retire, recRenderState(a5)
FallingChild_ReturnAlive:
    rts
/*
 * Unlike GravityFallingChild, gravity is added even on the install frame.
 * @input A5.l record with +$04 phase and +$48 lifetime
 * @trash D0
 * @effect adds $4000 Y motion, then runs LifetimeEffect's install/countdown
 */
GravityLifetimeEffect_Update:
    addi.l  #0x4000, recMotionY(a5)
    move.w  LifetimeEffect_LifecyclePhase(a5), d0
    bne.opt  LifetimeEffect_UpdateLifetime
/*
 * Phase 0 installs $CF00 render/motion flags; later ticks retire on negative.
 * @input A5.l record with producer-supplied packed mapping and +$48 lifetime
 * @trash D0
 * @effect advances phase to 1 or decrements lifetime; never allocates children
 */
LifetimeEffect_Update:
    move.w  LifetimeEffect_LifecyclePhase(a5), d0
    bne.opt  LifetimeEffect_UpdateLifetime
    addq.w  #0x1, LifetimeEffect_LifecyclePhase(a5)
    move.w  #RecControl_RenderMovingPackedCameraCulled, recRenderState(a5)
    rts
LifetimeEffect_UpdateLifetime:
    subq.w  #0x1, LifetimeEffect_Lifetime(a5)
    bpl.opt  LifetimeEffect_ReturnAlive
    move.w  #RecControl_Retire, recRenderState(a5)
LifetimeEffect_ReturnAlive:
    rts
/*
 * Constructor owns render flags and mapping. Install sets priority/timer only;
 * later ticks test lifetime before gravity and frame-mask visibility changes.
 * @input A5.l record with phase +$04, lifetime +$48, flash mask +$4A
 * @trash D0
 * @effect expires to retirement or adds $4000 Y motion and toggles visibility
 */
FlashingGravityEffect_Update:
    move.w  FlashingGravityEffect_LifecyclePhase(a5), d0
    bne.opt  FlashingGravityEffect_UpdateLifetime
    addq.w  #0x1, FlashingGravityEffect_LifecyclePhase(a5)
    move.b  #0x80, recRenderPriorityBucket(a5)
    move.w  d0, recWordMappingTimer(a5)
    rts
FlashingGravityEffect_UpdateLifetime:
    subq.w  #0x1, FlashingGravityEffect_Lifetime(a5)
    bpl.opt  FlashingGravityEffect_UpdateFallingFlash
    move.w  #RecControl_Retire, recRenderState(a5)
    rts
FlashingGravityEffect_UpdateFallingFlash:
    addi.l  #0x4000, recMotionY(a5)
    move.w  SceneFrameCounter.w, d0
    and.w  FlashingGravityEffect_FlashMask(a5), d0
    beq.opt  FlashingGravityEffect_EnableRenderingForFlashFrame
FlashingGravityEffect_DisableRenderingForFlashFrame:
    andi.w  #RecControl_RenderEnabledClearMask, recRenderState(a5)
    rts
FlashingGravityEffect_EnableRenderingForFlashFrame:
    ori.w  #RecControl_RenderEnabled, recRenderState(a5)
    rts
/*
 * Final-stage phase-burst and post-defeat constructors supply per-frame
 * 16.16 motion deltas, not velocities. This entry falls through to retirement
 * after applying both, including the expiry frame; it has no install phase.
 * @input A5.l record with +$4C/+$50 motion deltas and +$48 lifetime
 * @trash D0
 * @effect accelerates X/Y motion, decrements lifetime, marks expiry retired
 */
VelocityDriftParticle_Update:
    move.l  VelocityDriftParticle_MotionDeltaX(a5), d0
    add.l  d0, recMotionX(a5)
    move.l  VelocityDriftParticle_MotionDeltaY(a5), d0
    add.l  d0, recMotionY(a5)
/*
 * No general register changes. Preserve other render flags when retiring.
 * @input A5.l record with +$48 lifetime; no lifecycle install required
 * @preserve A0-A6 D0-D7
 * @effect decrements lifetime and sets the high-byte retirement bit on negative
 */
TimedRetireEffect_Update:
    subq.w  #0x1, TimedRetireEffect_Lifetime(a5)
    bpl.opt  TimedRetireEffect_ReturnAlive
    bset  #RecControl_RetireBit, recRenderState(a5)
TimedRetireEffect_ReturnAlive:
    rts
/*
 * Melee beam constructors seed a parent, expected phase, timer and frame mask.
 * Parent phase mismatch hides the child until expiry; it does not validate the
 * parent's selector or backlink and must not be used with an invalid pointer.
 * @input A5.l record with parent +$58 and expected parent phase +$4C
 * @trash D0 A0
 * @effect installs priority/timer or flashes while parent matches; expires
 */
ParentVisibilityFlashEffect_Update:
    move.w  ParentVisibilityFlashEffect_LifecyclePhase(a5), d0
    bne.opt  ParentVisibilityFlashEffect_UpdateLifetime
    addq.w  #0x1, ParentVisibilityFlashEffect_LifecyclePhase(a5)
    move.b  #0x80, recRenderPriorityBucket(a5)
    move.w  d0, recWordMappingTimer(a5)
    rts
ParentVisibilityFlashEffect_UpdateLifetime:
    subq.w  #0x1, ParentVisibilityFlashEffect_Lifetime(a5)
    bpl.opt  ParentVisibilityFlashEffect_UpdateParentVisibility
    move.w  #RecControl_Retire, recRenderState(a5)
    rts
ParentVisibilityFlashEffect_UpdateParentVisibility:
    movea.w  ParentVisibilityFlashEffect_ParentRecord(a5), a0
    move.w  ParentVisibilityFlashEffect_LifecyclePhase(a0), d0
    cmp.w  ParentVisibilityFlashEffect_ParentLifecyclePhase(a5), d0
    bne.opt  ParentVisibilityFlashEffect_DisableRendering
    move.w  SceneFrameCounter.w, d0
    and.w  ParentVisibilityFlashEffect_FlashMask(a5), d0
    beq.opt  ParentVisibilityFlashEffect_EnableRendering
ParentVisibilityFlashEffect_DisableRendering:
    andi.w  #RecControl_RenderEnabledClearMask, recRenderState(a5)
    rts
ParentVisibilityFlashEffect_EnableRendering:
    ori.w  #RecControl_RenderEnabled, recRenderState(a5)
    rts
/*
 * Banner's companion uses Y/X radius scales 3/8 and offsets 0/-12. Phase 0
 * installs packed rendering; later ticks position the child on a short-table
 * ellipse. Parent +$58 must point back here. Either mismatch or expiry clears
 * that parent word unconditionally, even if another child has replaced it.
 * Offsets use EXT.L then SWAP: a negative offset keeps $FFFF in the fractional
 * half, so do not replace this with a clean integer-to-16.16 conversion.
 * @input A5.l reciprocal linked record, lifetime, offsets, scales, angle/step
 * @trash D0 D1 D2 D3 A0 A1
 * @effect updates absolute 16.16 position or clears parent backlink and retires
 */
ParentRelativeOrbitEffect_Update:
    move.w  ParentRelativeOrbitEffect_LifecyclePhase(a5), d0
    bne.opt  ParentRelativeOrbitEffect_UpdateOrbitMotion
    addq.w  #0x1, ParentRelativeOrbitEffect_LifecyclePhase(a5)
    move.w  #0x480, recTileAttributes(a5)
    move.w  #RecControl_RenderMovingTimedPackedCamera, recRenderState(a5)
    move.b  #0x80, recRenderPriorityBucket(a5)
    move.w  d0, recWordMappingTimer(a5)
    rts
ParentRelativeOrbitEffect_UpdateOrbitMotion:
    move.w  ParentRelativeOrbitEffect_Angle(a5), d0
    add.w  ParentRelativeOrbitEffect_AngleStep(a5), d0
    andi.w  #TrigWave_OffsetMask, d0
    move.w  d0, ParentRelativeOrbitEffect_Angle(a5)
    movea.l  #SineTable, a0
    movea.l  #CosineTable, a1
    move.w  (a0, d0.w), d2
    move.w  (a1, d0.w), d3
    move.w  ParentRelativeOrbitEffect_YRadiusScale(a5), d0
    move.w  ParentRelativeOrbitEffect_XRadiusScale(a5), d1
    muls.w  d0, d2
    muls.w  d1, d3
    asl.l  #0x2, d2
    asl.l  #0x2, d3
    movea.w  ParentRelativeOrbitEffect_ParentRecord(a5), a0
    move.w  ParentRelativeOrbitEffect_ParentRecord(a0), d0
    cmpa.w  d0, a5
    bne.opt  ParentRelativeOrbitEffect_RetireAfterParentLoss
    subq.w  #0x1, ParentRelativeOrbitEffect_Lifetime(a5)
    bpl.opt  ParentRelativeOrbitEffect_ApplyParentRelativeMotion
ParentRelativeOrbitEffect_RetireAfterParentLoss:
    move.w  #0x0, ParentRelativeOrbitEffect_ParentRecord(a0)
    move.w  #RecControl_Retire, recRenderState(a5)
    rts
ParentRelativeOrbitEffect_ApplyParentRelativeMotion:
    move.w  ParentRelativeOrbitEffect_OffsetX(a5), d0
    ext.l  d0
    swap  d0
    add.l  d0, d3
    add.l  recScreenX(a0), d3
    move.l  d3, recScreenX(a5)
    move.w  ParentRelativeOrbitEffect_OffsetY(a5), d0
    ext.l  d0
    swap  d0
    add.l  d0, d2
    add.l  recScreenY(a0), d2
    move.l  d2, recScreenY(a5)
    rts
/*
 * Expiry is a behavior handoff, not retirement: clear Y motion before entering
 * the targeting/launch router's random-outcome branch. No RNG advance here.
 * @input A5.l record with producer-supplied +$48 lifetime and motion
 * @trash D0 D1 A1
 * @effect adds gravity/counts down; expiry resets phase/control and retypes A5
 */
GravityLandingEffect_Update:
    addi.l  #0x4000, recMotionY(a5)
    subq.w  #0x1, GravityLandingEffect_Lifetime(a5)
    bpl.opt  GravityLandingEffect_ReturnWhileFalling
    move.l  #0x0, recMotionY(a5)
    jmp  LandingTransition_SelectNextBehaviour.l
GravityLandingEffect_ReturnWhileFalling:
    rts

/*
 * Aim from the source record at the target, then fall through to the D400
 * spawn entry. Save the child selector and offsets across the angle calculation;
 * the spawn tail adds the offsets to the source coordinates only on success.
 * @input A0.l target record
 * @input A5.l source record
 * @input D4.w child selector
 * @input D5.w child Y offset
 * @input D6.w child X offset
 * @output D7.w quantized child angle
 * @output A0.l child record only when Z=1
 * @output D0.w zero on success, nonzero occupied selector when D400 is full
 * @trash D0 D1 D2 D5 D6 D7 A0
 * @effect Z=1 only when the child was installed; no record is changed on failure
 */
AimAtRecordInA0:
    move.w  recScreenX(a0), d0
    move.w  recScreenY(a0), d1
    sub.w  recScreenX(a5), d0
    sub.w  recScreenY(a5), d1
    movem.l  d4-d6, -(a7)
    jsr  Angle_FromDeltaXY.l
    jsr  Angle_QuantizeD2To32.l
    movem.l  (a7)+, d4-d6
    asr.w  #0x2, d0
    andi.w  #LongwordCycleIndexMask, d0
    move.w  d0, d7

/*
 * Install a child at a word-coordinate offset from A5. The two entries differ
 * only in record pool; both leave a failed allocation untouched. D5 and D6
 * become absolute coordinates on success, so reuse them only after reloading.
 * @input A5.l source record
 * @input D4.w child selector
 * @input D5.w child Y offset
 * @input D6.w child X offset
 * @input D7.w child angle for recAngle
 * @output A0.l installed child only when Z=1
 * @output D0.w zero on success, nonzero occupied selector when D400 is full
 * @trash D0 D5 D6 A0
 * @effect Z=1 only on success; writes child type, position, and angle
 */
SpawnRecordFromD400AtOffset:
    jsr  FindFreeRecord_D400(pc)
    beq.opt  SpawnRecord_InstallOffsetRecord
    rts
/*
 * Same child layout as SpawnRecordFromD400AtOffset, using the CE00 pool.
 * @input A5.l source record
 * @input D4.w child selector
 * @input D5.w child Y offset
 * @input D6.w child X offset
 * @input D7.w child angle for recAngle
 * @output A0.l installed child only when Z=1
 * @output D0.w zero on success, one when CE00 is full
 * @trash D0 D5 D6 A0
 * @effect Z=1 only on success; writes child type, position, and angle
 */
SpawnRecordFromCE00AtOffset:
    jsr  FindFreeRecord_CE00(pc)
    bne.opt  SpawnRecord_Return
SpawnRecord_InstallOffsetRecord:
    move.w  d4, recType(a0)
    add.w  recScreenX(a5), d6
    move.w  d6, recScreenX(a0)
    add.w  recScreenY(a5), d5
    move.w  d5, recScreenY(a0)
    move.w  d7, recAngle(a0)
    moveq  #0, d0
SpawnRecord_Return:
    rts
/*
 * Same lifecycle and clobbers as BouncingOrbAttack_Update, then priority zero.
 * @input A5.l current orb attack record
 * @trash D0 D1 D2 A0
 * @effect updates the orb and clears its render priority, including conversion
 */
BouncingOrbAttack_ClearPriority_Update:
    bsr.opt  BouncingOrbAttack_Update
    clr.b  recRenderPriorityBucket(a5)
    rts
/*
 * Same lifecycle, then clear the camera-linked control bit (not an art shadow).
 * @input A5.l current orb attack record
 * @trash D0 D1 D2 A0
 * @effect updates the orb and removes camera displacement on the resulting type
 */
BouncingOrbAttack_ClearCameraLink_Update:
    bsr.opt  BouncingOrbAttack_Update
    andi.w  #RecControl_CameraLinkedClearMask, recRenderState(a5)
    rts
/*
 * Phase 0 installs a seven-count startup; phase 1 decrements until negative;
 * phase 2 flashes and alternates collision membership by slot/frame parity.
 * The producer's +$48 angle must be a longword byte index $00..$7C aligned to 4:
 * velocity lookup precedes the appearance mask. Activation reuses +$48 as the
 * directional script cursor. Contact or terrain bit 3 converts to the four-row
 * shrink script; motion becomes one's-complement then arithmetic half-speed.
 * @input A5.l orb with phase +$04 and aligned angle +$48
 * @trash D0 D1 D2 A0
 * @effect installs/animates orb, probes terrain, queues sound, or retypes to $0100
 */
BouncingOrbAttack_Update:
    move.w  BouncingOrbAttack_LifecyclePhase(a5), d0
    cmpi.w  #OrbAttack_Phase_Active, d0
    beq.w  BouncingOrbAttack_UpdateActiveTileFlash
    cmpi.w  #OrbAttack_Phase_Startup, d0
    beq.opt  BouncingOrbAttack_UpdateStartupAnimation
    addq.w  #0x1, BouncingOrbAttack_LifecyclePhase(a5)
    move.w  #0x7, BouncingOrbAttack_StartupTimer(a5)
    move.w  #RecControl_RenderMovingCameraCulled, recRenderState(a5)
    move.b  #0x80, recRenderPriorityBucket(a5)
    move.w  #0x4b5, recTileAttributes(a5)
    move.w  #SingleSprite_Size16x16, recSingleSpriteSizeAndLink(a5)
    move.w  #SingleSprite_Center16x16, recSingleSpriteOffsets(a5)
    move.w  (SceneWorkspace8000+0x8A).w, d0
    or.w  d0, recTileAttributes(a5)
    rts
BouncingOrbAttack_UpdateStartupAnimation:
    subq.w  #0x1, BouncingOrbAttack_StartupTimer(a5)
    bmi.opt  BouncingOrbAttack_ActivateOrbAttack
    cmpi.w  #0x3, BouncingOrbAttack_StartupTimer(a5)
    bpl.w  BouncingOrbAttack_Return
    move.w  #0x546, recTileAttributes(a5)
    move.w  (SceneWorkspace8000+0x8A).w, d0
    or.w  d0, recTileAttributes(a5)
    rts
BouncingOrbAttack_ActivateOrbAttack:
    addq.w  #0x1, BouncingOrbAttack_LifecyclePhase(a5)
    move.w  BouncingOrbAttack_AnglePhase(a5), d0
    movea.l  #SineCycleLong, a0
    move.l  (a0, d0.w), recMotionY(a5)
    movea.l  #CosineCycleLong, a0
    move.l  (a0, d0.w), recMotionX(a5)
    andi.l  #OrbAttack_ScriptAngleMask, d0
    asl.w  #0x1, d0
    addi.l  #AppearanceScript_SharedEffectRecordUpdates_01, d0
    movea.l  d0, a0
    bsr.w  AppearanceScript_StepFromA0
    move.w  (SceneWorkspace8000+0x8A).w, d0
    or.w  d0, recTileAttributes(a5)
    move.w  #0x3, recDamage(a5)
    move.l  #RecBounds(-2, 1, -2, 2), recSecondaryBoundsLocalTop(a5)
    move.b  #Sfx_OrbLaunch, d0
    jmp  SoundCommandQueue_Enqueue.l
BouncingOrbAttack_UpdateActiveTileFlash:
    btst  #SceneFrame_4FrameToggleBit, SceneFrameCounter_LowByte.w
    bne.opt  BouncingOrbAttack_EnableTileFlash
    andi.w  #VDP_TilePaletteClearMask, recTileAttributes(a5)
    bra.opt  BouncingOrbAttack_UpdateCollisionMembership
BouncingOrbAttack_EnableTileFlash:
    ori.w  #VDP_TilePalette3, recTileAttributes(a5)
BouncingOrbAttack_UpdateCollisionMembership:
    btst  #CollisionStatus_Damage3TargetBit, recCollisionStatus(a5)
    bne.opt  BouncingOrbAttack_ConvertToReboundEffect
    move.w  a5, d0
    btst  #0x5, d0
    bne.opt  BouncingOrbAttack_CheckCollisionPhase
    btst  #SceneFrame_ParityBit, SceneFrameCounter_LowByte.w
    bne.opt  BouncingOrbAttack_EnableCollisionMembership
BouncingOrbAttack_DisableCollisionMembership:
    move.b  #CollisionMembership_None, recCollisionMembership(a5)
    rts
BouncingOrbAttack_CheckCollisionPhase:
    btst  #SceneFrame_ParityBit, SceneFrameCounter_LowByte.w
    bne.opt  BouncingOrbAttack_DisableCollisionMembership
BouncingOrbAttack_EnableCollisionMembership:
    move.b  #(1<<CollisionList3Bit), recCollisionMembership(a5)
    move.w  recScreenX(a5), d0
    move.w  recScreenY(a5), d1
    jsr  MapCollision_QueryPoint.l
    btst  #0x3, d2
    beq.opt  BouncingOrbAttack_Return
BouncingOrbAttack_ConvertToReboundEffect:
    move.w  #OrbAttack_Phase_Init, BouncingOrbAttack_LifecyclePhase(a5)
    move.w  #ObjectSelector_ScriptedAppearance, recType(a5)
    move.l  #AppearanceScript_ImpactFlashPal0, BouncingOrbAttack_AppearanceScript(a5)
    move.b  #CollisionMembership_None, recCollisionMembership(a5)
    move.l  recMotionX(a5), d0
    move.l  recMotionY(a5), d1
    eori.l  #0xffffffff, d0
    eori.l  #0xffffffff, d1
    asr.l  #0x1, d0
    asr.l  #0x1, d1
    move.l  d0, recMotionX(a5)
    move.l  d1, recMotionY(a5)
BouncingOrbAttack_Return:
    rts
/* Selectors $0490 and $0498 share startup, arena bounds, collision, and
 * defeat conversion. Only $0498 doubles its initial velocity above Easy;
 * $0490 always uses the base sine/cosine velocity.
 * @input A5.l current orb attack record
 * @trash D0 D1 D2 A0
 * @effect initializes, animates, activates, or retires the shared orb body
 * Phase 0 falls through to the first countdown tick (4 -> 3). Active bounds
 * are $80 <= X < $1C0 and $98 <= Y < $160; no terrain query. Contact stops
 * motion and installs AppearanceScript_ImpactFlashPal0Fast in phase 0. The aligned angle
 * input and +$48 script union are the same as BouncingOrbAttack_Update.
 */
BouncingOrbAttack_Bounded_Update:
    move.w  BouncingOrbAttack_Bounded_LifecyclePhase(a5), d0
    cmpi.w  #OrbAttack_Phase_Active, d0
    beq.w  BouncingOrbAttack_Bounded_UpdateActiveTileFlash
    cmpi.w  #OrbAttack_Phase_Startup, d0
    beq.opt  BouncingOrbAttack_Bounded_UpdateStartupAnimation
    addq.w  #0x1, BouncingOrbAttack_Bounded_LifecyclePhase(a5)
    move.w  #0x4, BouncingOrbAttack_Bounded_StartupTimer(a5)
    move.w  #RecControl_RenderEnabled|RecControl_CameraLinked, recRenderState(a5)
    move.b  #0x80, recRenderPriorityBucket(a5)
    move.w  #SingleSprite_Size16x16, recSingleSpriteSizeAndLink(a5)
    move.w  #SingleSprite_Center16x16, recSingleSpriteOffsets(a5)
    move.w  (SceneWorkspace8000+0x8A).w, d0
    or.w  d0, recTileAttributes(a5)
BouncingOrbAttack_Bounded_UpdateStartupAnimation:
    subq.w  #0x1, BouncingOrbAttack_Bounded_StartupTimer(a5)
    bmi.opt  BouncingOrbAttack_Bounded_ActivateOrbAttack
    move.w  BouncingOrbAttack_Bounded_StartupTimer(a5), d0
    asl.w  #0x1, d0
    andi.w  #0x6, d0
    movea.l  #ColorMazeBouncingOrb_TileAttributesByOrientation, a0
    move.w  (a0, d0.w), recTileAttributes(a5)
    ori.w  #VDP_TilePalette3, recTileAttributes(a5)
    rts
BouncingOrbAttack_Bounded_ActivateOrbAttack:
    addq.w  #0x1, BouncingOrbAttack_Bounded_LifecyclePhase(a5)
    move.w  #RecControl_RenderMoving, recRenderState(a5)
    move.w  BouncingOrbAttack_Bounded_AnglePhase(a5), d0
    movea.l  #SineCycleLong, a0
    move.l  (a0, d0.w), d2
    movea.l  #CosineCycleLong, a0
    move.l  (a0, d0.w), d1
    cmpi.w  #ObjectSelector_BouncingOrbAttackBounded, recType(a5)
    bne.opt  BouncingOrbAttack_Bounded_InstallOrbAttackProperties
    tst.w  DifficultySetting.w
    beq.opt  BouncingOrbAttack_Bounded_InstallOrbAttackProperties
    asl.l  #0x1, d1
    asl.l  #0x1, d2
BouncingOrbAttack_Bounded_InstallOrbAttackProperties:
    move.l  d1, recMotionX(a5)
    move.l  d2, recMotionY(a5)
    andi.l  #OrbAttack_ScriptAngleMask, d0
    asl.w  #0x1, d0
    addi.l  #AppearanceScript_SharedEffectRecordUpdates_01, d0
    movea.l  d0, a0
    bsr.w  AppearanceScript_StepFromA0
    move.w  (SceneWorkspace8000+0x8A).w, d0
    or.w  d0, recTileAttributes(a5)
    move.w  #0x4, recDamage(a5)
    move.l  #RecBounds(-2, 1, -2, 2), recSecondaryBoundsLocalTop(a5)
    move.b  #Sfx_OrbLaunch, d0
    jmp  SoundCommandQueue_Enqueue.l
BouncingOrbAttack_Bounded_UpdateActiveTileFlash:
    cmpi.w  #0x1c0, recScreenX(a5)
    bpl.w  BouncingOrbAttack_Bounded_RetireOutOfBounds
    cmpi.w  #0x80, recScreenX(a5)
    bmi.opt  BouncingOrbAttack_Bounded_RetireOutOfBounds
    cmpi.w  #0x98, recScreenY(a5)
    bmi.opt  BouncingOrbAttack_Bounded_RetireOutOfBounds
    cmpi.w  #0x160, recScreenY(a5)
    bpl.opt  BouncingOrbAttack_Bounded_RetireOutOfBounds
    btst  #SceneFrame_4FrameToggleBit, SceneFrameCounter_LowByte.w
    bne.opt  BouncingOrbAttack_Bounded_EnableTileFlash
    andi.w  #~VDP_TilePalette1&0xFFFF, recTileAttributes(a5)
    bra.opt  BouncingOrbAttack_Bounded_UpdateCollisionMembership
BouncingOrbAttack_Bounded_EnableTileFlash:
    ori.w  #VDP_TilePalette3, recTileAttributes(a5)
BouncingOrbAttack_Bounded_UpdateCollisionMembership:
    btst  #CollisionStatus_Damage3TargetBit, recCollisionStatus(a5)
    bne.opt  BouncingOrbAttack_Bounded_ConvertToDefeatEffect
    move.w  a5, d0
    btst  #0x5, d0
    bne.opt  BouncingOrbAttack_Bounded_CheckCollisionPhase
    btst  #SceneFrame_ParityBit, SceneFrameCounter_LowByte.w
    bne.opt  BouncingOrbAttack_Bounded_EnableCollisionMembership
BouncingOrbAttack_Bounded_DisableCollisionMembership:
    move.b  #CollisionMembership_None, recCollisionMembership(a5)
    rts
BouncingOrbAttack_Bounded_CheckCollisionPhase:
    btst  #SceneFrame_ParityBit, SceneFrameCounter_LowByte.w
    bne.opt  BouncingOrbAttack_Bounded_DisableCollisionMembership
BouncingOrbAttack_Bounded_EnableCollisionMembership:
    move.b  #(1<<CollisionList3Bit), recCollisionMembership(a5)
    rts
BouncingOrbAttack_Bounded_ConvertToDefeatEffect:
    move.w  #ObjectSelector_ScriptedAppearance, recType(a5)
    move.l  #AppearanceScript_ImpactFlashPal0Fast, BouncingOrbAttack_Bounded_AppearanceScript(a5)
    clr.w  BouncingOrbAttack_Bounded_LifecyclePhase(a5)
    clr.b  recCollisionMembership(a5)
    clr.l  recMotionX(a5)
    clr.l  recMotionY(a5)
    /* Absolute-short read: the sound byte comes from ROM $AC (which holds
       $00), not the immediate $AC the sibling conversions use.  Shipped
       form - preserved byte for byte. */
    move.b  0xac.w, d0
    jmp  SoundCommandQueue_Enqueue.l
BouncingOrbAttack_Bounded_RetireOutOfBounds:
    move.w  #RecControl_Retire, recRenderState(a5)
    rts
/*
 * Four-count startup includes the install frame. Activation uses supplied
 * motion (halved on Easy), not an angle table. Active X must stay [$80,$1C0);
 * contact stops motion and converts to AppearanceScript_SparkPal0Fade in phase 0.
 * @input A5.l orb with phase +$04 and producer-supplied X/Y motion
 * @trash D0 D1 D2 A0
 * @effect installs, bounds-retires, or converts to a stationary appearance
 */
BouncingOrbAttack_Contact_Update:
    move.w  BouncingOrbAttack_Contact_LifecyclePhase(a5), d0
    cmpi.w  #OrbAttack_Phase_Active, d0
    beq.w  BouncingOrbAttack_Contact_UpdateActiveCollision
    cmpi.w  #OrbAttack_Phase_Startup, d0
    beq.opt  BouncingOrbAttack_Contact_UpdateStartupAnimation
    addq.w  #0x1, BouncingOrbAttack_Contact_LifecyclePhase(a5)
    move.w  #0x4, BouncingOrbAttack_Contact_StartupTimer(a5)
    move.w  #RecControl_RenderEnabled|RecControl_CameraLinked, recRenderState(a5)
    move.b  #0x78, recRenderPriorityBucket(a5)
    move.w  #SingleSprite_Size16x16, recSingleSpriteSizeAndLink(a5)
    move.w  #SingleSprite_Center16x16, recSingleSpriteOffsets(a5)
    move.w  (SceneWorkspace8000+0x8A).w, d0
    or.w  d0, recTileAttributes(a5)
BouncingOrbAttack_Contact_UpdateStartupAnimation:
    subq.w  #0x1, BouncingOrbAttack_Contact_StartupTimer(a5)
    bmi.opt  BouncingOrbAttack_Contact_ActivateOrbAttack
    move.w  BouncingOrbAttack_Contact_StartupTimer(a5), d0
    asl.w  #0x1, d0
    andi.w  #0x6, d0
    movea.l  #ColorMazeBouncingOrb_TileAttributesByOrientation, a0
    move.w  (a0, d0.w), recTileAttributes(a5)
    andi.w  #~VDP_TilePalette2&0xFFFF, recTileAttributes(a5)
    rts
BouncingOrbAttack_Contact_ActivateOrbAttack:
    addq.w  #0x1, BouncingOrbAttack_Contact_LifecyclePhase(a5)
    move.w  #RecControl_RenderMoving, recRenderState(a5)
    tst.w  DifficultySetting.w
    bne.opt  BouncingOrbAttack_Contact_InstallOrbAttackProperties
    move.l  recMotionX(a5), d1
    move.l  recMotionY(a5), d2
    asr.l  #0x1, d1
    asr.l  #0x1, d2
    move.l  d1, recMotionX(a5)
    move.l  d2, recMotionY(a5)
BouncingOrbAttack_Contact_InstallOrbAttackProperties:
    move.w  (SceneWorkspace8000+0x8A).w, d0
    move.w  #0x48a, recTileAttributes(a5)
    or.w  d0, recTileAttributes(a5)
    move.w  #SingleSprite_Size24x8, recSingleSpriteSizeAndLink(a5)
    move.w  #SingleSprite_Offset(-10, -2), recSingleSpriteOffsets(a5)
    move.b  #(1<<CollisionList3Bit), recCollisionMembership(a5)
    move.l  #RecBounds(-1, 1, -4, 4), recSecondaryBoundsLocalTop(a5)
    move.w  #0x5, recDamage(a5)
    move.b  #Sfx_OrbLaunch, d0
    jmp  SoundCommandQueue_Enqueue.l
BouncingOrbAttack_Contact_UpdateActiveCollision:
    cmpi.w  #0x1c0, recScreenX(a5)
    bpl.opt  BouncingOrbAttack_Contact_RetireOutOfBounds
    cmpi.w  #0x80, recScreenX(a5)
    bmi.opt  BouncingOrbAttack_Contact_RetireOutOfBounds
    btst  #CollisionStatus_Damage3TargetBit, recCollisionStatus(a5)
    beq.opt  BouncingOrbAttack_Contact_Return
    move.w  #ObjectSelector_ScriptedAppearance, recType(a5)
    move.l  #AppearanceScript_SparkPal0Fade, BouncingOrbAttack_Contact_AppearanceScript(a5)
    clr.w  BouncingOrbAttack_Contact_LifecyclePhase(a5)
    clr.b  recCollisionMembership(a5)
    clr.l  recMotionX(a5)
    clr.l  recMotionY(a5)
    /* Same ROM $AC read as the bounded variant's defeat conversion. */
    move.b  0xac.w, d0
    jmp  SoundCommandQueue_Enqueue.l
BouncingOrbAttack_Contact_RetireOutOfBounds:
    move.w  #RecControl_Retire, recRenderState(a5)
BouncingOrbAttack_Contact_Return:
    rts
/*
 * House-burning particle constructor supplies an angle and initial position.
 * Install masks that angle, selects the owned packed animation and enables a
 * damage hitbox on alternating record slots. Later frames accelerate upward;
 * renderer-ended word timing or terrain bit 3 retires the record.
 * @input A5.l record with phase +$04 and longword-cycle angle +$48
 * @trash D0 D1 D2 A0
 * @effect installs animation/motion/collision, then subtracts $1800 Y motion
 */
AirborneTerrainEffect_Update:
    move.w  AirborneTerrainEffect_LifecyclePhase(a5), d0
    bne.opt  AirborneTerrainEffect_UpdateMotionAndTerrain
    addq.w  #0x1, AirborneTerrainEffect_LifecyclePhase(a5)
    move.w  AirborneTerrainEffect_AnglePhase(a5), d0
    andi.w  #LongwordCycleIndexMask, d0
    movea.l  #SineCycleLong, a0
    move.l  (a0, d0.w), recMotionY(a5)
    movea.l  #CosineCycleLong, a0
    move.l  (a0, d0.w), recMotionX(a5)
    move.l  #AirborneTerrainEffect_PackedAnimation, recMappingFrame(a5)
    move.w  #RecControl_RenderMovingTimedPackedCameraCulled, recRenderState(a5)
    move.b  #0x80, recRenderPriorityBucket(a5)
    move.w  #0x480, recTileAttributes(a5)
    move.w  #0x0, recWordMappingTimer(a5)
    move.w  a5, d0
    btst  #0x5, d0
    beq.opt  AirborneTerrainEffect_ReturnAfterInitialization
    move.w  #0x6, recDamage(a5)
    move.b  #(1<<CollisionList3Bit), recCollisionMembership(a5)
    move.l  #RecBounds(-4, 3, -4, 4), recSecondaryBoundsLocalTop(a5)
AirborneTerrainEffect_ReturnAfterInitialization:
    rts
AirborneTerrainEffect_UpdateMotionAndTerrain:
    subi.l  #0x1800, recMotionY(a5)
    move.w  recWordMappingTimer(a5), d0
    bpl.opt  AirborneTerrainEffect_CheckTerrainCollision
AirborneTerrainEffect_Retire:
    move.w  #RecControl_Retire, recRenderState(a5)
    rts
AirborneTerrainEffect_CheckTerrainCollision:
    move.w  recScreenX(a5), d0
    move.w  recScreenY(a5), d1
    jsr  MapCollision_QueryPoint.l
    btst  #0x3, d2
    bne.opt  AirborneTerrainEffect_Retire
    rts
