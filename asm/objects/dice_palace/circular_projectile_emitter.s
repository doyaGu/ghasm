/* MODULE OWNERSHIP */
/* @module circular_projectile_emitter $048328 $04841A */
/* @region m68k_code circular_projectile_emitter_update $048328 $048370 */
/* @region structured_data circular_projectile_emitter_speed_by_variant $048370 $048374 */
/* @region m68k_code circular_projectile_emitter_place_projectile_on_circle $048374 $048400 */
/* @region structured_data circular_projectile_emitter_animation_script $048400 $04841A */
/* @external FindFreeRecord_D400 $055FC0 */
/* @external SineTable $02977C */
/* @external CosineTable $0297FC */
/* END MODULE OWNERSHIP */
/*
 * Minion Soldier's moving circular/elliptic projectile emitter. The parent owns
 * cadence and placement; $0100 children own animation and retirement. This
 * lifecycle is independent of Gel, Phantom and the Spaceflight timeline.
 */

    .section .rom.circular_projectile_emitter,"ax",@progbits

    .global CircularProjectileEmitter_Update

    .extern FindFreeRecord_D400
    .extern SineTable
    .extern CosineTable

    .include "../../gnu/shared_routines.inc"
    .include "../../gnu/hardware/vdp.inc"
    .include "../../gnu/game_ram.inc"
    .include "../../gnu/objects/record_fields.inc"
    .include "../../gnu/objects/render_fields.inc"
#include "../../gnu/objects/collision_fields.inc"
    .include "../../gnu/objects/selectors.inc"
    .include "../../gnu/stages/dice_palace.inc"
    .include "../../gnu/objects/appearance_record_fields.inc"
    .include "../../gnu/trig_wave.inc"

/*
 * Moving, nonrendered emitter spawned by Minion Soldier's airborne phase $60.
 * The frame pipeline integrates X before updates; the object scheduler culls
 * control $0A00 outside its extended bounds, or board return retires it.
 * @input A5.l ordinary emitter; phase-zero +$48.w variant 0/1, X integer seed
 * 0/$FF00 from facing, fractions retained. Any nonzero phase treats +$48 as angle.
 * @trash A0 A1 A2 D0 D1 D2
 * @effect zero phase installs X-motion/extended-cull flags and damage 8/14;
 * OR signed speed 2/4 into X integer, retaining its fractional word and angle.
 * Installation returns without emitting. Later odd frames try one D400 slot;
 * full pool/even frames retain angle. Success partially constructs a $0100
 * appearance with integer XY, damage, tiny secondary box and script cursor;
 * retain child's phase, fractions, motion and other scratch. Angle then steps
 * +/-$22 by X sign. No RNG advance, queue or hardware write. SP balanced;
 * CCR internal. Children own the three-row animation/retirement below.
 * @evidence Confirmed
 */
CircularProjectileEmitter_Update:
    tst.w  CircularProjectileEmitter_LifecyclePhase(a5)
    bne.opt  CircularProjectileEmitter_EmitOnEllipse
    addq.w  #0x4, CircularProjectileEmitter_LifecyclePhase(a5)
    move.w  #RecControl_ApplyMotionX|RecControl_CullOutsideExtendedBounds, recRenderState(a5)
    moveq  #0, d1
    moveq  #0, d2
    movea.l  #CircularProjectileEmitter_SpeedByVariant, a0
    movea.l  #CircularProjectileEmitter_DamageByVariant, a1
    move.w  CircularProjectileEmitter_SpawnVariant(a5), d0
    move.b  (a0, d0.w), d1
    move.b  (a1, d0.w), d2
    btst  #0x7, recMotionX(a5)
    beq.opt  CircularProjectileEmitter_MergeInitialSpeedAndDamage
    eori.w  #0xffff, d1
    addq.w  #0x1, d1
CircularProjectileEmitter_MergeInitialSpeedAndDamage:
    or.w  d1, recMotionX(a5)
    move.w  d2, recDamage(a5)
    rts

/*
 * Byte tables indexed by the phase-zero variant word 0/1. No bounds check.
 */
CircularProjectileEmitter_SpeedByVariant:
    .byte  0x02,0x04
CircularProjectileEmitter_DamageByVariant:
    .byte  0x08,0x0E

CircularProjectileEmitter_EmitOnEllipse:
    btst  #SceneFrame_ParityBit, SceneFrameCounter_LowByte.w
    beq.opt  CircularProjectileEmitter_ReturnAfterProjectilePlacement
    jsr  FindFreeRecord_D400.l
    bne.opt  CircularProjectileEmitter_ReturnAfterProjectilePlacement
    move.w  #ObjectSelector_ScriptedAppearance, recType(a0)
    move.l  #CircularProjectileEmitter_ProjectileAnimationScriptData, AppearanceRecord_ScriptCursor(a0)
    move.b  #(1<<CollisionList3Bit), recCollisionMembership(a0)
    move.l  #RecBounds(-1, 1, -1, 1), recSecondaryBoundsLocalTop(a0)
    move.w  recDamage(a5), recDamage(a0)
    move.b  #CollisionPolicy_AttackTagMask, recCollisionPolicy(a0)
    move.w  CircularProjectileEmitter_CircleAngle(a5), d0
    andi.w  #TrigWave_OffsetMask, d0
    movea.l  #SineTable, a1
    movea.l  #CosineTable, a2
    move.w  (a1, d0.w), d1
    move.w  (a2, d0.w), d2
    ext.l  d1
    ext.l  d2
    /* Signed high-word projection: floor(sine/2048), floor(cosine/1024).
     * Extending before shift/swap keeps negative offsets rounded downward. */
    asl.l  #0x5, d1
    asl.l  #0x6, d2
    swap  d1
    swap  d2
    add.w  recScreenY(a5), d1
    add.w  recScreenX(a5), d2
    move.w  d1, recScreenY(a0)
    move.w  d2, recScreenX(a0)
    btst  #0x7, recMotionX(a5)
    beq.opt  CircularProjectileEmitter_AdvanceCircleAngleForward
    subi.w  #0x22, CircularProjectileEmitter_CircleAngle(a5)
    rts
CircularProjectileEmitter_AdvanceCircleAngleForward:
    addi.w  #0x22, CircularProjectileEmitter_CircleAngle(a5)
CircularProjectileEmitter_ReturnAfterProjectilePlacement:
    rts

/* Generic $0100 equality-timed rows: duration, attributes, size/link, XY offsets.
 * Tiles $351..$356 are the final six in the shared Minion/Phantom VRAM-$6000
 * overlay, replacing the earlier common tiles; palette 2/3, priority enabled.
 * A cleared child displays 2+7+2 calls, then requests scheduler retirement. */
CircularProjectileEmitter_ProjectileAnimationScriptData:
    .2byte  0x0002,0xC353,0x0500,0xF8F8 /* 2 frames */
    .2byte  0x0007,0xE352,0x0000,0xFCFC /* 7 frames */
    .2byte  0x0002,0xC351,0x0000,0xFCFC /* 2 frames */
    .2byte  0xFFFF /* end of script, destroy the object */
