/* MODULE OWNERSHIP */
/* @module retargeting_orbit_emitter $05822C $058366 */
/* @region m68k_code retargeting_orbit_emitter_update $05822C $058366 */
/* @external AppearanceScriptStep_RetargetingOrbitEmitter_01 $0563FE */
/* @external FindFreeRecord_D400 $055FC0 */
/* @external Random_Next $003630 */
/* @external SineTable $02977C */
/* @external CosineTable $0297FC */
/* END MODULE OWNERSHIP */
/*
 * Selector-dispatched retargeting orbit emitter: A5 owns target/phase words,
 * random initialization, sine/cosine motion, and D400 child production.
 * It consumes the engine's short SineTable/CosineTable, not the adjacent
 * longword orbit_waveform_table resource.
 */

    .section .rom.retargeting_orbit_emitter,"ax",@progbits

    .global RetargetingOrbitEmitter_Update

    .extern AppearanceScriptStep_RetargetingOrbitEmitter_01
    .extern FindFreeRecord_D400
    .extern Random_Next
    .extern SineTable
    .extern CosineTable

    .include "../../gnu/shared_routines.inc"

    .include "../../gnu/game_ram.inc"
    .include "../../gnu/objects/collision_fields.inc"
    .include "../../gnu/objects/effect_fields.inc"
    .include "../../gnu/objects/render_fields.inc"
    .include "../../gnu/objects/record_fields.inc"
    .include "../../gnu/objects/appearance_record_fields.inc"
    .include "../../gnu/objects/selectors.inc"
    .include "../../gnu/objects/sprite_list_animation_fields.inc"
    .include "../../gnu/trig_wave.inc"

    .equ RetargetingOrbitEmitter_LifecyclePhase, 0x04
    .equ RetargetingOrbitEmitter_TargetAngle, 0x4A
    .equ RetargetingOrbitEmitter_AnglePhase, 0x56

/*
 * SevenForce_IntroSpawnTransitionRecords creates up to four $029C records at
 * its own position. Phase 0 seeds both angles and enables hidden XY motion;
 * any nonzero phase runs. Short-table peak $4000 gives parent speed 8. Children
 * travel at the opposite angle with nominal Y/X scales 4/2, every fourth frame.
 * Allocation failure skips the child but still retargets/steers the parent.
 * Boundary targets take Y precedence over X; interior targets use this frame's
 * RNG. Steering always steps +/-$10, including +$10 when angles already match.
 * No local TTL/cull: Seven Force's $F0 transition countdown returns to its
 * IntroRetireAndFade pool sweep, which retires these parents and their children.
 * @input A5.l current emitter, phase +$04, even target +$4A and angle +$56
 * @trash D0 D1 D2 A0 A1
 * @effect advances RNG every call, writes motion/angles, attempts D400 script child
 * @note A5 is preserved; CCR does not report allocation success
 */
RetargetingOrbitEmitter_Update:
    jsr  Random_Next.l
    move.w  RetargetingOrbitEmitter_LifecyclePhase(a5), d0
    bne.opt  RetargetingOrbitEmitter_UpdateOrbitAndSpawnChild
    addq.w  #0x4, RetargetingOrbitEmitter_LifecyclePhase(a5)
    move.w  #RecControl_ApplyMotionX|RecControl_ApplyMotionY, recRenderState(a5)
    move.w  RandomState.w, d0
    andi.w  #0x1fe, d0
    move.w  d0, RetargetingOrbitEmitter_TargetAngle(a5)
    move.w  d0, RetargetingOrbitEmitter_AnglePhase(a5)
    rts
RetargetingOrbitEmitter_UpdateOrbitAndSpawnChild:
    move.w  RetargetingOrbitEmitter_AnglePhase(a5), d0
    movea.l  #SineTable, a0
    movea.l  #CosineTable, a1
    move.w  (a0, d0.w), d1
    move.w  (a1, d0.w), d2
    ext.l  d1
    ext.l  d2
    asl.l  #0x5, d1
    asl.l  #0x5, d2
    move.l  d1, recMotionY(a5)
    move.l  d2, recMotionX(a5)
    addi.w  #0x100, d0
    andi.w  #TrigWave_OffsetMask, d0
    move.w  (a0, d0.w), d1
    move.w  (a1, d0.w), d2
    ext.l  d1
    ext.l  d2
    asl.l  #0x4, d1
    asl.l  #0x3, d2
    move.w  SceneFrameCounter.w, d0
    andi.w  #0x3, d0
    bne.opt  RetargetingOrbitEmitter_CheckBoundsAndRetarget
    jsr  FindFreeRecord_D400.l
    bne.opt  RetargetingOrbitEmitter_CheckBoundsAndRetarget
    move.w  #ObjectSelector_RenderOverrideScriptAppearance, recType(a0)
    move.l  #AppearanceScriptStep_RetargetingOrbitEmitter_01, AppearanceRecord_ScriptCursor(a0)
    move.w  #RecControl_RenderMoving, RenderOverrideRecord_RenderState(a0)
    move.w  recScreenX(a5), recScreenX(a0)
    move.w  recScreenY(a5), recScreenY(a0)
    move.l  d1, recMotionY(a0)
    move.l  d2, recMotionX(a0)
RetargetingOrbitEmitter_CheckBoundsAndRetarget:
    cmpi.w  #0x120, recScreenY(a5)
    bpl.opt  RetargetingOrbitEmitter_SetTargetAngleForLowerYBoundary
    cmpi.w  #0xe0, recScreenY(a5)
    bmi.opt  RetargetingOrbitEmitter_SetTargetAngleForUpperYBoundary
    cmpi.w  #0x160, recScreenX(a5)
    bpl.opt  RetargetingOrbitEmitter_SetTargetAngleForRightXBoundary
    cmpi.w  #0xe0, recScreenX(a5)
    bmi.opt  RetargetingOrbitEmitter_SetTargetAngleForLeftXBoundary
    move.w  RandomState.w, d0
    andi.w  #0x1fe, d0
    move.w  d0, RetargetingOrbitEmitter_TargetAngle(a5)
RetargetingOrbitEmitter_SteerTowardTargetAngle:
    move.w  RetargetingOrbitEmitter_TargetAngle(a5), d0
    sub.w  RetargetingOrbitEmitter_AnglePhase(a5), d0
    bmi.opt  RetargetingOrbitEmitter_CheckWrappedAngleDifference
    cmpi.w  #0x100, d0
    bpl.opt  RetargetingOrbitEmitter_RotateAngleBackward
RetargetingOrbitEmitter_RotateAngleForward:
    addi.w  #0x10, RetargetingOrbitEmitter_AnglePhase(a5)
    andi.w  #TrigWave_OffsetMask, RetargetingOrbitEmitter_AnglePhase(a5)
    rts
RetargetingOrbitEmitter_CheckWrappedAngleDifference:
    cmpi.w  #0xff00, d0
    bmi.opt  RetargetingOrbitEmitter_RotateAngleForward
RetargetingOrbitEmitter_RotateAngleBackward:
    subi.w  #0x10, RetargetingOrbitEmitter_AnglePhase(a5)
    andi.w  #TrigWave_OffsetMask, RetargetingOrbitEmitter_AnglePhase(a5)
    rts
RetargetingOrbitEmitter_SetTargetAngleForLowerYBoundary:
    move.w  #0x180, RetargetingOrbitEmitter_TargetAngle(a5)
    bra.opt  RetargetingOrbitEmitter_SteerTowardTargetAngle
RetargetingOrbitEmitter_SetTargetAngleForUpperYBoundary:
    move.w  #0x80, RetargetingOrbitEmitter_TargetAngle(a5)
    bra.opt  RetargetingOrbitEmitter_SteerTowardTargetAngle
RetargetingOrbitEmitter_SetTargetAngleForRightXBoundary:
    move.w  #0x100, RetargetingOrbitEmitter_TargetAngle(a5)
    bra.opt  RetargetingOrbitEmitter_SteerTowardTargetAngle
RetargetingOrbitEmitter_SetTargetAngleForLeftXBoundary:
    move.w  #0x0, RetargetingOrbitEmitter_TargetAngle(a5)
    bra.opt  RetargetingOrbitEmitter_SteerTowardTargetAngle
