/* MODULE OWNERSHIP */
/* @module timed_radial_spawn_controller $04F74A $04FB72 */
/* @region m68k_code timed_radial_spawn_controller_arc_and_radial_effect_entries $04F74A $04F85C */
/* @region pointer_table polar_emitter_lifecycle_phase_table $04F85C $04F86C */
/* @region m68k_code timed_radial_spawn_controller_polar_and_trail_effect_entries $04F86C $04FA0A */
/* @region pointer_table timed_radial_spawn_controller_batch_lifecycle_phase_table $04FA0A $04FA1E */
/* @region m68k_code timed_radial_spawn_controller_lifecycle_phases_and_helpers $04FA1E $04FB72 */
/* @external AppearanceScript_BurstPal3 $05663A */
/* @external CosineTable $0297FC */
/* @external FindFreeRecord_C980 $0560DA */
/* @external FindFreeRecord_D400 $055FC0 */
/* @external RequestSoundCAEveryEighthFrame $02A262 */
/* @external SineTable $02977C */
/* @external SoundCommandQueue_Enqueue $003196 */
/* END MODULE OWNERSHIP */
/*
 * Linked-arena arc, expanding/shrinking radial, polar and falling-trail effects.
 * The arena controller constructs arc/polar records in D400 and the five-batch
 * controller in fixed DE80. Radius children use C980; trail siblings and
 * scripted fragments use D400. Artwork identities remain structural.
 * Output is inline single-sprite size/offset/attributes, not mapping pointers;
 * SharedStage_CommonResourceCommands loads the radius and appearance tiles.
 * Enabled motion is integrated after dispatch; retirement is deferred to the
 * scheduler.
 * All entries preserve A5/A6, have no public CCR result and perform no direct
 * hardware or DMA writes. Pools return uncleared slots; unwritten fields stay.
 * BMI/BPL thresholds test subtraction N only, including word-overflow edges.
 */

    .section .rom.timed_radial_spawn_controller,"ax",@progbits

    .global TimedRadialSpawnController_ArcEmitter_Update
    .global ExpandingRadialEffect_Update
    .global PolarEmitter_Update
    .global FallingTrail_Update
    .global ShrinkingRadialEffect_Update
    .global TimedRadialSpawnController_Update

    .extern SoundCommandQueue_Enqueue
    .extern RequestSoundCAEveryEighthFrame
    .extern SineTable
    .extern CosineTable
    .extern FindFreeRecord_D400
    .extern FindFreeRecord_C980
    .extern AppearanceScript_BurstPal3

    .include "../../gnu/game_ram.inc"
    .include "../../gnu/objects/record_fields.inc"
    .include "../../gnu/objects/render_fields.inc"
#include "../../gnu/objects/collision_fields.inc"
    .include "../../gnu/objects/selectors.inc"
    .include "../../gnu/objects/appearance_record_fields.inc"
    .include "../../gnu/objects/timed_radial_fields.inc"
    .include "../../gnu/hardware/vdp.inc"
    .include "../../gnu/trig_wave.inc"

    .equ RadialAngle_SecondHalfBit, 0
    .equ FallingTrail_DirRight, 1
    .equ RadialRadius_TileRowMask, 0x07F0

/*
 * Install and orbit in the same call; X centre stores only its integer word.
 * The full centre addition retains the previous low word at +$4E. Each live
 * update attempts one expanding child; allocation failure does not stop orbit.
 * @input A5.l arc record; phase zero supplies angle, position and tile style
 * @trash D0 D1 D2 D3 D7 A0
 * @effect accelerates Y, writes X/radius/priority/collision, requests B9 on install, attempts C980 child
 */
TimedRadialSpawnController_ArcEmitter_Update:
    tst.w  TimedRadialSpawnController_ArcEmitter_LifecyclePhase(a5)
    bne.opt  TimedRadialSpawnController_ArcEmitter_AdvanceArcOrbit
    addq.w  #0x4, TimedRadialSpawnController_ArcEmitter_LifecyclePhase(a5)
    move.w  #RecControl_RenderEnabled|RecControl_ApplyMotionY|1<<RecRenderPosition_SuppressShakeBit, recRenderState(a5)
    move.w  #SingleSprite_Size32x32, recSingleSpriteSizeAndLink(a5)
    move.w  #SingleSprite_Center32x32, recSingleSpriteOffsets(a5)
    move.w  #0xfff0, TimedRadialSpawnController_ArcEmitter_ArcRadius(a5)
    move.w  recScreenX(a5), TimedRadialSpawnController_ArcEmitter_ArcCenterXInteger(a5)
    move.w  #0x10, recDamage(a5)
    move.b  #(1<<CollisionList3Bit), recCollisionMembership(a5)
    move.l  #RecBounds(-12, 64, -8, 8), recSecondaryBoundsLocalTop(a5)
    move.b  #0xb9, d0
    jsr  SoundCommandQueue_Enqueue.l
TimedRadialSpawnController_ArcEmitter_AdvanceArcOrbit:
    subi.l  #0x2000, recMotionY(a5)
    cmpi.w  #0x40, recScreenY(a5)
    bmi.w  TimedRadialSpawnController_RetireCurrentRecord
    addq.w  #0x1, TimedRadialSpawnController_ArcEmitter_ArcRadius(a5)
    movea.l  #CosineTable, a0
    move.w  TimedRadialSpawnController_ArcEmitter_PolarAngle(a5), d0
    addi.w  #0x24, d0
    andi.w  #TrigWave_OffsetMask, d0
    move.w  d0, TimedRadialSpawnController_ArcEmitter_PolarAngle(a5)
    move.w  (a0, d0.w), d0
    muls.w  TimedRadialSpawnController_ArcEmitter_ArcRadius(a5), d0
    asl.l  #0x2, d0
    add.l  TimedRadialSpawnController_ArcEmitter_ArcCenterXFixed(a5), d0
    move.l  d0, recScreenX(a5)
    clr.l  d2
    move.l  #0x70000, d3
    bsr.w  TimedRadialSpawnController_SpawnExpandingRadialEffect
    btst  #RadialAngle_SecondHalfBit, TimedRadialSpawnController_ArcEmitter_AngleHighByte(a5)
    bne.opt  TimedRadialSpawnController_ArcEmitter_SelectSecondHalfPriority
    move.b  #0x8, recRenderPriorityBucket(a5)
    rts
TimedRadialSpawnController_ArcEmitter_SelectSecondHalfPriority:
    move.b  #0x14, recRenderPriorityBucket(a5)
    rts
/*
 * Radius encodes tile number and sprite geometry, not world-space scaling.
 * Install $380 then advance $10 in the same call; retire before storing $470.
 * @input A5.l expanding record with +$48 tile-style bits
 * @trash D0 D1
 * @effect installs/updates single output or marks retirement
 */
ExpandingRadialEffect_Update:
    tst.w  ExpandingRadialEffect_LifecyclePhase(a5)
    bne.opt  ExpandingRadialEffect_ExpandRadius
    addq.w  #0x4, ExpandingRadialEffect_LifecyclePhase(a5)
    move.w  #0x380, ExpandingRadialEffect_Radius(a5)
    move.w  #RecControl_RenderMoving|1<<RecRenderPosition_SuppressShakeBit, recRenderState(a5)
ExpandingRadialEffect_ExpandRadius:
    move.w  ExpandingRadialEffect_Radius(a5), d0
    addi.w  #0x10, d0
    cmpi.w  #0x470, d0
    bpl.w  TimedRadialSpawnController_RetireCurrentRecord
ExpandingRadialEffect_StoreRadiusAppearance:
    move.w  d0, ExpandingRadialEffect_Radius(a5)
    or.w  ExpandingRadialEffect_TileAttributeStyleBits(a5), d0
    move.w  d0, recTileAttributes(a5)
    bra.w  TimedRadialSpawnController_UpdateRadiusMapping
/*
 * The initial angle high-byte bit 0 selects positive/negative rotation. Orbit
 * reaches angle $80 before entering descent; at Y>=$128 retype in place and
 * attempt a sibling. Trail phase is unused, so the handoff need not clear it.
 * @input A5.l phase-zero polar record with angle/position, or valid phase $04/$08/$0C
 * @trash D0 D1 D2 D3 D7 A0 A1
 * @effect rotates/integrates position, attempts C980 trails, requests B9 on install, splits into FallingTrail
 */
PolarEmitter_Update:
    tst.w  PolarEmitter_LifecyclePhase(a5)
    beq.opt  PolarEmitter_DispatchLifecyclePhase
    move.w  SceneFrameCounter.w, d0
    andi.w  #0x3, d0
    bne.opt  PolarEmitter_DispatchLifecyclePhase
    clr.l  d2
    move.l  #0x8000, d3
    bsr.w  TimedRadialSpawnController_SpawnExpandingRadialEffect
PolarEmitter_DispatchLifecyclePhase:
    move.w  PolarEmitter_PolarAngle(a5), d7
    movea.w  PolarEmitter_LifecyclePhase(a5), a0
    movea.l  PolarEmitter_LifecyclePhaseTable(pc, a0.w), a0
    jmp  (a0)
PolarEmitter_LifecyclePhaseTable:
    .4byte  PolarEmitter_InitializeLifecyclePhase       /* PolarEmitter_Phase_Initialize */
    .4byte  PolarEmitter_AdvancePositiveAngle        /* PolarEmitter_Phase_AdvancePositiveAngle */
    .4byte  PolarEmitter_AdvanceNegativeAngle        /* PolarEmitter_Phase_AdvanceNegativeAngle */
    .4byte  PolarEmitter_DescendAndSplit             /* PolarEmitter_Phase_DescendAndSplit */
PolarEmitter_InitializeLifecyclePhase:
    addq.w  #0x4, PolarEmitter_LifecyclePhase(a5)
    move.w  #RecControl_RenderEnabled|RecControl_ApplyMotionY|1<<RecRenderPosition_SuppressShakeBit, recRenderState(a5)
    move.w  #0x380|VDP_TilePalette3, recTileAttributes(a5)
    move.w  #SingleSprite_Size32x32, recSingleSpriteSizeAndLink(a5)
    move.w  #SingleSprite_Center32x32, recSingleSpriteOffsets(a5)
    move.w  #0x10, PolarEmitter_MotionTimer(a5)
    btst  #RadialAngle_SecondHalfBit, PolarEmitter_AngleHighByte(a5)
    bne.opt  PolarEmitter_QueueBurstSound
    addq.w  #0x4, PolarEmitter_LifecyclePhase(a5)
PolarEmitter_QueueBurstSound:
    move.b  #0xb9, d0
    jmp  SoundCommandQueue_Enqueue.l
PolarEmitter_AdvancePositiveAngle:
    addq.w  #0x8, d7
    bra.opt  PolarEmitter_CommitPolarAngle
PolarEmitter_AdvanceNegativeAngle:
    subq.w  #0x8, d7
PolarEmitter_CommitPolarAngle:
    andi.w  #0x1fe, d7
    move.w  d7, PolarEmitter_PolarAngle(a5)
    cmpi.w  #0x80, d7
    bne.opt  PolarEmitter_DecrementOrbitTimer
    move.w  #PolarEmitter_Phase_DescendAndSplit, PolarEmitter_LifecyclePhase(a5)
    rts
PolarEmitter_DecrementOrbitTimer:
    subq.w  #0x1, PolarEmitter_MotionTimer(a5)
    bpl.opt  PolarEmitter_IntegratePolarMotion
    move.b  #0x14, PolarEmitter_RenderPriority(a5)
PolarEmitter_IntegratePolarMotion:
    movea.l  #SineTable, a0
    movea.l  #CosineTable, a1
    move.w  (a0, d7.w), d0
    move.w  (a1, d7.w), d1
    ext.l  d0
    ext.l  d1
    asl.l  #0x2, d0
    asl.l  #0x4, d1
    add.l  d0, recScreenY(a5)
    add.l  d1, recScreenX(a5)
    rts
/* After the preceding polar phases reach Y=$128, this is a type handoff:
 * retype the current record as $055C, clamp Y, set its +$48 direction flag,
 * and attempt one same-position $055C sibling in the D400 pool. A full pool
 * leaves only the in-place handoff.
 */
PolarEmitter_DescendAndSplit:
    addi.l  #0x4000, recMotionY(a5)
    cmpi.w  #0x128, recScreenY(a5)
    bmi.opt  PolarEmitter_ReturnAfterDescendAndSplit
    move.w  #ObjectSelector_FallingTrail, recType(a5)
    move.w  #0x128, recScreenY(a5)
    clr.w  recRenderState(a5)
    move.w  #FallingTrail_DirRight, FallingTrail_DirectionFlag(a5)
    jsr  FindFreeRecord_D400.l
    bne.opt  PolarEmitter_ReturnAfterDescendAndSplit
    move.w  #ObjectSelector_FallingTrail, recType(a0)
    move.w  recScreenX(a5), recScreenX(a0)
    move.w  recScreenY(a5), recScreenY(a0)
PolarEmitter_ReturnAfterDescendAndSplit:
    rts
/*
 * Walk X directly by one pixel; render state is zero after the polar handoff.
 * Shake and gated CA request precede bounds/allocation checks. A sibling's
 * direction, fractions and phase are not initialized by DescendAndSplit.
 * @input A5.l trail record; +$48=0 moves left, any nonzero value moves right
 * @trash D0 D7 A0
 * @effect moves X, writes shake countdown, requests CA, attempts D400 gravity-script child or retires
 */
FallingTrail_Update:
    jsr  RequestSoundCAEveryEighthFrame.l
    move.w  #0x4, ScreenShakeXCountdown.w
    tst.w  FallingTrail_DirectionFlag(a5)
    bne.opt  FallingTrail_MoveRight
    subi.l  #0x10000, recScreenX(a5)
    cmpi.w  #0x80, recScreenX(a5)
    bmi.w  TimedRadialSpawnController_RetireCurrentRecord
    move.l  #0x4000, d7
    bra.opt  FallingTrail_TrySpawnFallingTrail
FallingTrail_MoveRight:
    addi.l  #0x10000, recScreenX(a5)
    cmpi.w  #0x1c0, recScreenX(a5)
    bpl.w  TimedRadialSpawnController_RetireCurrentRecord
    move.l  #0xffffc000, d7
FallingTrail_TrySpawnFallingTrail:
    move.w  SceneFrameCounter.w, d0
    andi.w  #0x7, d0
    bne.opt  FallingTrail_Return
    jsr  FindFreeRecord_D400.l
    bne.opt  FallingTrail_Return
    move.w  #ObjectSelector_GravityScriptAppearance, recType(a0)
    move.l  #AppearanceScript_BurstPal3, AppearanceRecord_ScriptCursor(a0)
    move.w  recScreenX(a5), recScreenX(a0)
    move.w  recScreenY(a5), recScreenY(a0)
    move.l  d7, recMotionX(a0)
    move.l  #-0x48000, recMotionY(a0)
    move.b  #(1<<CollisionList3Bit), recCollisionMembership(a0)
    move.w  #0xc, recDamage(a0)
    move.l  #RecBounds(-8, 8, -8, 8), recSecondaryBoundsLocalTop(a0)
FallingTrail_Return:
    rts
/*
 * Install $460 then subtract $10 in the same call; $380 is displayed, $370 is not.
 * @input A5.l shrinking record with +$48 tile-style bits
 * @trash D0 D1
 * @effect installs/updates single output or marks retirement
 */
ShrinkingRadialEffect_Update:
    tst.w  ShrinkingRadialEffect_LifecyclePhase(a5)
    bne.opt  ShrinkingRadialEffect_AdvanceShrinkingRadius
    addq.w  #0x4, ShrinkingRadialEffect_LifecyclePhase(a5)
    move.w  #0x460, ShrinkingRadialEffect_Radius(a5)
    move.w  #RecControl_RenderMoving|1<<RecRenderPosition_SuppressShakeBit, recRenderState(a5)
ShrinkingRadialEffect_AdvanceShrinkingRadius:
    move.w  ShrinkingRadialEffect_Radius(a5), d0
    subi.w  #0x10, d0
    cmpi.w  #0x380, d0
    bmi.w  TimedRadialSpawnController_RetireCurrentRecord
    bra.w  ExpandingRadialEffect_StoreRadiusAppearance
/*
 * Five timer expiries emit 5/4/5/4/5 children. Reset timer 4 means five calls
 * between batches; phase/timer advance even on a full pool. Final retirement
 * precedes the final allocation loop. The DE80 constructor clears phase only:
 * first expiry uses the retained +$48 timer, not an invented startup delay.
 * @input A5.l batch controller with phase $00/$04/$08/$0C/$10, timer and 16.16 position
 * @trash D0 D1 D2 D3 D4 D5 D6 D7 A0 A1 A2
 * @effect attempts C980 polar batches; advances phase/timer; marks final retirement
 * @note Dispatch is unchecked; no sound request or direct graphics transfer.
 */
TimedRadialSpawnController_Update:
    movea.w  TimedRadialSpawnController_LifecyclePhase(a5), a0
    movea.l  TimedRadialSpawnController_LifecyclePhaseTable(pc, a0.w), a0
    jmp  (a0)
TimedRadialSpawnController_LifecyclePhaseTable:
    .4byte  TimedRadialSpawnController_WaitForBatch1Five /* TimedRadialSpawnController_Phase_FirstFiveRecordBatch */
    .4byte  TimedRadialSpawnController_WaitForBatch2Four /* TimedRadialSpawnController_Phase_SecondFourRecordBatch */
    .4byte  TimedRadialSpawnController_WaitForBatch3Five /* TimedRadialSpawnController_Phase_ThirdFiveRecordBatch */
    .4byte  TimedRadialSpawnController_WaitForBatch4Four /* TimedRadialSpawnController_Phase_FourthFourRecordBatch */
    .4byte  TimedRadialSpawnController_WaitForBatch5Five /* TimedRadialSpawnController_Phase_FinalFiveRecordBatch */
TimedRadialSpawnController_WaitForBatch1Five:
    move.w  #0x40, d3
    moveq  #0x0, d4
    bra.opt  TimedRadialSpawnController_WaitThenSpawnFive
TimedRadialSpawnController_WaitForBatch2Four:
    move.w  #0x80, d3
TimedRadialSpawnController_WaitThenSpawnFour:
    subq.w  #0x1, TimedRadialSpawnController_BatchTimer(a5)
    bpl.w  TimedRadialSpawnController_ReturnAfterBatchPhase
    move.w  #ObjectSelector_ShrinkingRadialEffect, d1
    move.w  #0x1e0, d2
    move.w  #0x4000, d4
    moveq  #0x3, d7
    bra.opt  TimedRadialSpawnController_AdvanceBatchPhase
TimedRadialSpawnController_WaitForBatch3Five:
    move.w  #0xc0, d3
    move.w  #0x6000, d4
TimedRadialSpawnController_WaitThenSpawnFive:
    subq.w  #0x1, TimedRadialSpawnController_BatchTimer(a5)
    bpl.w  TimedRadialSpawnController_ReturnAfterBatchPhase
TimedRadialSpawnController_PrepareFiveRecordBatch:
    move.w  #ObjectSelector_ShrinkingRadialEffect, d1
    moveq  #0x0, d2
    moveq  #0x4, d7
    bra.opt  TimedRadialSpawnController_AdvanceBatchPhase
TimedRadialSpawnController_WaitForBatch4Four:
    move.w  #0x100, d3
    bra.opt  TimedRadialSpawnController_WaitThenSpawnFour
/* Final timer expiry marks the controller for common-pool retirement before
 * its last five-record polar batch.  The spawn loop still runs in this update;
 * the object engine clears this record after observing RecControl_Retire.
 */
TimedRadialSpawnController_WaitForBatch5Five:
    move.w  #0x140, d3
    subq.w  #0x1, TimedRadialSpawnController_BatchTimer(a5)
    bpl.w  TimedRadialSpawnController_ReturnAfterBatchPhase
    move.w  #RecControl_Retire, recRenderState(a5)
    move.w  #0x6000, d4
    bra.opt  TimedRadialSpawnController_PrepareFiveRecordBatch
TimedRadialSpawnController_AdvanceBatchPhase:
    addq.w  #0x4, TimedRadialSpawnController_LifecyclePhase(a5)
    move.w  #0x4, TimedRadialSpawnController_BatchTimer(a5)
TimedRadialSpawnController_SpawnPolarBatchLoop:
    jsr  FindFreeRecord_C980.l
    bne.opt  TimedRadialSpawnController_ReturnAfterBatchPhase
    move.w  d1, recType(a0)
    move.w  d4, ShrinkingRadialEffect_TileAttributeStyleBits(a0)
    move.b  #(1<<CollisionList3Bit), recCollisionMembership(a0)
    move.l  #RecBounds(-4, 4, -4, 4), recSecondaryBoundsLocalTop(a0)
    move.w  #0x18, recDamage(a0)
    movea.l  #SineTable, a1
    movea.l  #CosineTable, a2
    move.w  (a1, d2.w), d5
    move.w  (a2, d2.w), d6
    ext.l  d5
    ext.l  d6
    asl.l  #0x2, d5
    asl.l  #0x2, d6
    move.l  d5, recMotionY(a0)
    move.l  d6, recMotionX(a0)
    asr.l  #0x2, d5
    asr.l  #0x2, d6
    muls.w  d3, d5
    muls.w  d3, d6
    add.l  recScreenY(a5), d5
    add.l  recScreenX(a5), d6
    move.l  d5, recScreenY(a0)
    move.l  d6, recScreenX(a0)
    subi.w  #0x40, d2
    andi.w  #0x1fe, d2
    dbra  d7, TimedRadialSpawnController_SpawnPolarBatchLoop
TimedRadialSpawnController_ReturnAfterBatchPhase:
    rts
TimedRadialSpawnController_RetireCurrentRecord:
    /* The object engine clears the record after observing the retire bit. */
    move.w  #RecControl_Retire, recRenderState(a5)
    rts
TimedRadialSpawnController_UpdateRadiusMapping:
    move.w  recTileAttributes(a5), d0
    andi.w  #RadialRadius_TileRowMask, d0
    cmpi.w  #0x3f0, d0
    bpl.opt  TimedRadialSpawnController_SelectHighRadiusMapping
    move.w  #SingleSprite_Size32x32, recSingleSpriteSizeAndLink(a5)
    bra.opt  TimedRadialSpawnController_EncodeRadiusAttributes
TimedRadialSpawnController_SelectHighRadiusMapping:
    move.w  #SingleSprite_Size24x24, recSingleSpriteSizeAndLink(a5)
TimedRadialSpawnController_EncodeRadiusAttributes:
    subi.w  #0x370, d0
    asr.w  #0x5, d0
    ori.w  #0xf0, d0
    move.w  d0, d1
    asl.w  #0x8, d1
    or.w  d1, d0
    move.w  d0, recSingleSpriteOffsets(a5)
    rts
/* Shared $0550 child allocator used by $054C and $0558. On success it stamps
 * selector $0550, source position, source +$20 byte, and the masked source
 * +$0E bits into a C980 record, then passes d2/d3 as child X/Y motion. A full
 * pool leaves the caller's path unchanged.
 */
TimedRadialSpawnController_SpawnExpandingRadialEffect:
    move.w  #ObjectSelector_ExpandingRadialEffect, d7
    jsr  FindFreeRecord_C980.l
    bne.opt  TimedRadialSpawnController_ReturnAfterExpandingRadialSpawn
    move.w  d7, recType(a0)
    move.b  recRenderPriorityBucket(a5), recRenderPriorityBucket(a0)
    move.w  recScreenX(a5), recScreenX(a0)
    move.w  recScreenY(a5), recScreenY(a0)
    move.w  recTileAttributes(a5), d1
    andi.w  #VDP_TilePalette3, d1
    move.w  d1, ExpandingRadialEffect_TileAttributeStyleBits(a0)
    move.l  d2, recMotionX(a0)
    move.l  d3, recMotionY(a0)
TimedRadialSpawnController_ReturnAfterExpandingRadialSpawn:
    rts
