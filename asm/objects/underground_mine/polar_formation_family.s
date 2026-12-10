/* MODULE OWNERSHIP */
/* @module polar_formation_family $0282DA $028ED4 */
/* @region m68k_code polar_formation_transient_flash_update $0282DA $028318 */
/* @region m68k_code polar_formation_animated_drift_update $028318 $0283B4 */
/* @region pointer_table polar_formation_animated_drift_mapping_table_pointers $0283B4 $0283C4 */
/* @region structured_data polar_formation_animated_drift_animation_delay_table $0283C4 $0283CC */
/* @region m68k_code polar_formation_radial_emitter_update $0283CC $0284B4 */
/* @region structured_data polar_formation_radial_emitter_animation_attribute_tables $0284B4 $0284CC */
/* @region m68k_code polar_formation_radial_emitter_position_helper $0284CC $028504 */
/* @region m68k_code polar_formation_bouncing_projectile_update $028504 $028642 */
/* @region m68k_code polar_formation_ring_controller_dispatch $028642 $02864C */
/* @region pointer_table polar_formation_ring_controller_lifecycle_phase_dispatch_table $02864C $028664 */
/* @region m68k_code polar_formation_ring_controller_initialize_phase $028664 $0286FE */
/* @region structured_data polar_formation_ring_controller_member_appearance_parameters $0286FE $02872E */
/* @region structured_data polar_formation_ring_controller_burst_pattern_masks $02872E $02873E */
/* @region m68k_code polar_formation_ring_controller_target_tracking_phase $02873E $028768 */
/* @region m68k_code polar_formation_ring_controller_visible_burst_phase $028768 $0287B2 */
/* @region m68k_code polar_formation_ring_controller_alternate_burst_phase $0287B2 $0287D0 */
/* @region m68k_code polar_formation_ring_controller_standard_burst_phase $0287D0 $0287F2 */
/* @region m68k_code polar_formation_ring_controller_advance_burst_cycle_phase $0287F2 $028838 */
/* @region m68k_code polar_formation_ring_controller_load_burst_interval $028838 $028856 */
/* @region structured_data polar_formation_ring_controller_burst_intervals_by_rank $028856 $028866 */
/* @region m68k_code polar_formation_ring_controller_target_motion_helper $028866 $0288F4 */
/* @region structured_data polar_formation_ring_controller_target_motion_thresholds $0288F4 $028904 */
/* @region m68k_code polar_formation_ring_controller_member_helpers $028904 $028A64 */
/* @region structured_data polar_formation_ring_controller_member_pulse_attributes $028A64 $028A94 */
/* @region m68k_code polar_formation_ring_controller_burst_spawn_helpers $028A94 $028B0A */
/* @region m68k_code polar_formation_ring_burst_dispatch $028B0A $028B14 */
/* @region pointer_table polar_formation_ring_burst_lifecycle_phase_dispatch_table $028B14 $028B24 */
/* @region m68k_code polar_formation_ring_burst_initialize_phase $028B24 $028B4C */
/* @region m68k_code polar_formation_ring_burst_approach_trigger_phase $028B4C $028BE6 */
/* @region m68k_code polar_formation_ring_burst_contact_variant_phase $028BE6 $028BEE */
/* @region m68k_code polar_formation_ring_burst_timed_burst_phase $028BEE $028D1E */
/* @region structured_data polar_formation_ring_burst_offset_pattern $028D1E $028D2A */
/* @region m68k_code polar_formation_ring_burst_appearance_spawn_helper $028D2A $028D8C */
/* @region m68k_code polar_formation_linked_follower_dispatch $028D8C $028D96 */
/* @region pointer_table polar_formation_linked_follower_lifecycle_phase_dispatch_table $028D96 $028DA6 */
/* @region m68k_code polar_formation_linked_follower_initialize_phase $028DA6 $028DE0 */
/* @region m68k_code polar_formation_linked_follower_follow_linked_record_phase $028DE0 $028E30 */
/* @region m68k_code polar_formation_linked_follower_bounds_check_phase $028E30 $028E5E */
/* @region m68k_code polar_formation_linked_follower_retirement_countdown_phase $028E5E $028E74 */
/* @region m68k_code polar_formation_linked_follower_motion_helper $028E74 $028EB2 */
/* @region m68k_code polar_formation_linked_follower_exit_phase_tail $028EB2 $028ED4 */
/* @external Angle_FromDeltaXY $003202 */
/* @external AngleFollowLinkedOrientationG_ForwardTable $0278F6 */
/* @external AngleFollowLinkedOrientationA_ForwardTable $027916 */
/* @external AngleFollowLinkedOrientationG_ReverseTable $0279B6 */
/* @external AngleFollowLinkedOrientationA_ReverseTable $0279D6 */
/* @external AppearanceScriptStep_DirectionalOrb16Frames $05647C */
/* @external AppearanceScript_BurstPal3 $05663A */
/* @external AppearanceScript_PulseFlareLoop $0566DE */
/* @external AppearanceScript_StepLooping $056360 */
/* @external CosineTable $0297FC */
/* @external FindFreeRecordAndClearOne_D400 $055F84 */
/* @external FindFreeRecord_D400 $055FC0 */
/* @external PickTargetPlayerByFrameBit $029E9C */
/* @external SineTable $02977C */
/* @external SoundCommandQueue_Enqueue $003196 */
/* END MODULE OWNERSHIP */
/*
 * Seven Force scene effects and formations: seven object-table selectors whose
 * dispatchers tile $0282DA..$028ED4 ($024C TransientFlash, $01EC AnimatedDrift,
 * $0204 RadialEmitter, $0208 BouncingProjectile, $0230 RingController, $0234
 * RingBurst, $0238 LinkedFollower). Each is produced in seven_force_controller.s
 * or by another member here; every entry names its producer. Roles are
 * behavioural; visual identities stay unknown.
 * The ring controller owns the eight records after it and the burst records it
 * allocates, the radial emitter its projectiles; the linked follower only reads
 * its linked record. Everything retires with render word $1000; no score write.
 * Every entry takes A5 = own record, preserves D5 and A4-A6, has no public CCR
 * result and makes no direct hardware writes.
 */

    .section .rom.polar_formation_family,"ax",@progbits

    .global PolarFormation_TransientFlash_Update
    .global PolarFormation_AnimatedDrift_Update
    .global PolarFormation_RadialEmitter_Update
    .global PolarFormation_BouncingProjectile_Update
    .global PolarFormation_RingController_Dispatch
    .global PolarFormation_RingBurst_Dispatch
    .global PolarFormation_LinkedFollower_Dispatch

    .extern Angle_FromDeltaXY
    .extern AngleFollowLinkedOrientationG_ForwardTable
    .extern AngleFollowLinkedOrientationA_ForwardTable
    .extern AngleFollowLinkedOrientationG_ReverseTable
    .extern AngleFollowLinkedOrientationA_ReverseTable
    .extern AppearanceScriptStep_DirectionalOrb16Frames
    .extern AppearanceScript_BurstPal3
    .extern AppearanceScript_PulseFlareLoop
    .extern AppearanceScript_StepLooping
    .extern FindFreeRecordAndClearOne_D400
    .extern FindFreeRecord_D400
    .extern PickTargetPlayerByFrameBit
    .extern SoundCommandQueue_Enqueue

    .extern SineTable
    .extern CosineTable
    .include "../../gnu/game_ram.inc"
    .include "../../gnu/objects/record_fields.inc"
    .include "../../gnu/objects/selectors.inc"
#include "../../gnu/objects/collision_fields.inc"
    .include "../../gnu/objects/render_fields.inc"
    .include "../../gnu/objects/effect_fields.inc"
    .include "../../gnu/hardware/vdp.inc"
    .include "../../gnu/trig_wave.inc"

    .equ PolarFlash_Phase, 0x04
    .equ PolarFlash_Timer, 0x48
    .equ PolarFlash_PhaseInit, 0x00
    .equ PolarFlash_PhaseActive, 0x04
    /* The timer drops once per even frame, so 16 ticks last about 32 frames. */
    .equ PolarFlash_Duration, 0x10
    .equ PolarFlash_VisBit, RecControl_RenderEnabledBit
    .equ PolarFlash_RetireState, RecControl_Retire

    .equ PolarDrift_Phase, 0x04
    .equ PolarDrift_PhaseInit, 0x00
    .equ PolarDrift_PhaseActive, 0x01
    .equ PolarDrift_FrameTimer, 0x48
    .equ PolarDrift_MapTablePtr, 0x4C
    .equ PolarDrift_FrameDelay, 0x50
    .equ PolarDrift_FrameIndex, 0x52
    .equ PolarDrift_FrameMask, 0x1C
    .equ PolarDrift_AccelX, 0x1000
    .equ PolarDrift_InitTileAttr, 0x0200
    .equ PolarDrift_InitRender, RecControl_PackedMapping|RecControl_ApplyMotionX|RecControl_ApplyMotionY|RecControl_CullOutsideExtendedBounds
    .equ PolarDrift_ActiveRender, RecControl_RenderMovingPackedCulled
    .equ PolarDrift_Priority, 0xC0

    .equ PolarEmit_Phase, 0x04
    .equ PolarEmit_PhaseInit, 0x00
    .equ PolarEmit_PhaseActive, 0x01
    .equ PolarEmit_LifeTimer, 0x48
    .equ PolarEmit_SpawnAngle, 0x56
    .equ PolarEmit_Lifetime, 0x38
    .equ PolarEmit_AnimMask, 0x06
    .equ PolarEmit_SpawnMask, 0x03
    .equ PolarEmit_ChildType, 0x0208
    .equ PolarEmit_SpawnSound, 0xB6
    .equ PolarEmit_RetireState, RecControl_Retire
    .equ PolarEmit_TileAttr, 0x04B5

    .equ PolarBurstApp_Script, 0x48
    .equ PolarBurstApp_Render, 0x54

    .equ PolarBounce_Phase, 0x04
    .equ PolarBounce_PhaseInit, 0x00
    .equ PolarBounce_PhaseMove, 0x01
    .equ PolarBounce_PhaseRetire, 0x02
    .equ PolarBounce_LifeTimer, 0x48
    .equ PolarBounce_RetireFrames, 0x08
    .equ PolarBounce_RetireMask, 0x06
    .equ PolarBounce_TopBound, 0x00B0
    .equ PolarBounce_BotBound, 0x0140
    .equ PolarBounce_LeftBound, 0x0090
    .equ PolarBounce_RightBound, 0x01B0
    .equ PolarBounce_CollMask, (1<<CollisionList3Bit)
    .equ PolarBounce_RetireState, RecControl_Retire

    .equ PolarRing_Phase, 0x04
    .equ PolarRing_PhaseInit, 0x00
    .equ PolarRing_PhaseTrack, 0x04
    .equ PolarRing_PhaseVisible, 0x08
    .equ PolarRing_PhaseAltBurst, 0x0C
    .equ PolarRing_PhaseStdBurst, 0x10
    .equ PolarRing_PhaseNextCycle, 0x14
    .equ PolarRing_StepTrackToVis, 0x04
    .equ PolarRing_StepVisToAlt, 0x04
    .equ PolarRing_StepVisToStd, 0x08
    .equ PolarRing_StepAltToNext, 0x08
    .equ PolarRing_StepStdToNext, 0x04
    /* Formation phase countdown; reloaded from the rank table between bursts. */
    .equ PolarRing_PhaseTimer, 0x48
    /* Rotating random mask selects the short/long radius on each cycle. */
    .equ PolarRing_RadiusMask, 0x4A
    .equ PolarRing_BurstsLeft, 0x4C
    .equ PolarRing_TargetRadius, 0x4E
    .equ PolarRing_CurrRadius, 0x50
    /* Word pointer to the most recently allocated selector-$0234 record. */
    .equ PolarRing_LastBurstPtr, 0x52

    .equ PolarBurst_Phase, 0x04
    .equ PolarBurst_PhaseInit, 0x00
    .equ PolarBurst_PhaseApproach, 0x04
    .equ PolarBurst_PhaseContact, 0x08
    .equ PolarBurst_PhaseTimed, 0x0C
    .equ PolarBurst_StepInitAppr, 0x04
    .equ PolarBurst_StepApprCont, 0x04
    .equ PolarBurst_StepApprTime, 0x08
    /* +$2C/$2E are a phase union: collision bounds before the trigger,
     * then signed X/Y offsets for each 01E4 burst member. */
    .equ PolarBurst_OffXOrBounds, 0x2C
    .equ PolarBurst_OffYOrBounds, 0x2E
    .equ PolarBurst_EntryScript, 0x48
    .equ PolarBurst_EntryTimer, 0x4C
    .equ PolarBurst_PhaseTimer, 0x48
    .equ PolarBurst_Step, 0x54
    .equ PolarBurst_StepStart, 6
    .equ PolarBurst_StepCue, 4
    .equ PolarBurst_Variant, 0x58

    .equ PolarFollow_Phase, 0x04
    .equ PolarFollow_PhaseInit, 0x00
    .equ PolarFollow_PhaseFollow, 0x04
    .equ PolarFollow_PhaseBounds, 0x08
    .equ PolarFollow_PhaseRetire, 0x0C
    .equ PolarFollow_StepInitFol, 0x04
    .equ PolarFollow_StepFolBnd, 0x04
    .equ PolarFollow_StepBndRet, 0x04
    .equ PolarFollow_AnimScript, 0x48
    .equ PolarFollow_AnimTimer, 0x4C
    /* $80 is the pre-launch follow lifetime; $10 is the exit lifetime. */
    .equ PolarFollow_ExitTimer, 0x4E

    /* The linked follower follows selector-$0028 angle/follow records during this scene. */
    .equ AngleFollowRecord_MappingPhaseOffset, 0x50
    .equ AngleFollowRecord_AnglePhase, 0x56

/*
 * Flicker marker spawned by SevenForce_IntroTrackAnchor every other frame with the
 * tracking record's frame, mapping timer, position and tile attributes. Render
 * bit 7 follows frame parity for 16 even-frame ticks (about 32 frames).
 * @input A5.l record, selector $024C, phase 0..4 in steps of 4
 * @trash D0
 * @effect own phase, flash timer and render word; retires with $1000
 * @evidence Observed
 */
PolarFormation_TransientFlash_Update:
PolarFormation_TransientFlash_Dispatch:
    move.w  PolarFlash_Phase(a5), d0
    bne.opt  PolarFormation_TransientFlash_UpdateFlashingPhase
PolarFormation_TransientFlash_InitializeFlashPhase:
    addq.w  #PolarFlash_PhaseActive, PolarFlash_Phase(a5)
    move.w  #PolarFlash_Duration, PolarFlash_Timer(a5)
    rts
PolarFormation_TransientFlash_UpdateFlashingPhase:
    btst  #SceneFrame_ParityBit, SceneFrameCounter_LowByte.w
    bne.opt  PolarFormation_TransientFlash_ShowOnOddFrame
    subq.w  #0x1, PolarFlash_Timer(a5)
    bpl.opt  PolarFormation_TransientFlash_HideOnEvenFrame
PolarFormation_TransientFlash_RetireAfterFlashDuration:
    move.w  #PolarFlash_RetireState, recRenderState(a5)
    rts
PolarFormation_TransientFlash_HideOnEvenFrame:
    bclr  #PolarFlash_VisBit, recRenderState(a5)
    rts
PolarFormation_TransientFlash_ShowOnOddFrame:
    bset  #PolarFlash_VisBit, recRenderState(a5)
    rts

/*
 * Shard from Seven Force's intro path. Phase 0 picks one of four mapping tables
 * and frame steps by RandomState & $C; later frames animate and move the
 * producer's X velocity one $1000 step toward zero.
 * @input A5.l record, selector $01EC, phase 0..1; recMotionX set by the producer
 * @trash A0 D0
 * @effect own mapping, render, tile and animation fields and recMotionX
 * @evidence Observed
 */
PolarFormation_AnimatedDrift_Update:
PolarFormation_AnimatedDrift_Dispatch:
    move.w  PolarDrift_Phase(a5), d0
    bne.opt  PolarFormation_AnimatedDrift_AdvanceAnimationAndDrift
    addq.w  #PolarDrift_PhaseActive, PolarDrift_Phase(a5)
    move.w  RandomState.w, d0
    andi.w  #0xC, d0
    movea.l  #PolarFormation_AnimatedDrift_AnimationMappingTablePointers, a0
    move.l  (a0, d0.w), PolarDrift_MapTablePtr(a5)
    move.l  (a0, d0.w), recMappingFrame(a5)
    asr.w  #0x1, d0
    movea.l  #PolarFormation_AnimatedDrift_FrameDelayTable, a0
    move.w  (a0, d0.w), PolarDrift_FrameDelay(a5)
    move.w  #PolarDrift_InitTileAttr, recTileAttributes(a5)
    move.w  #PolarDrift_InitRender, recRenderState(a5)
    move.b  RandomState.w, d0
    andi.w  #0x3, d0
    addq.w  #0x1, d0
    move.w  d0, PolarDrift_FrameTimer(a5)
    move.b  #PolarDrift_Priority, recRenderPriorityBucket(a5)
    rts

/* The active lifecycle keeps the selected packed-mapping sequence moving while nudging
 * the inherited X velocity one $1000 fixed-point step toward zero.  The
 * animation-delay word is zero in the local phase table, but remains a
 * per-record gate for the original update path. */
PolarFormation_AnimatedDrift_AdvanceAnimationAndDrift:
    move.w  #PolarDrift_ActiveRender, recRenderState(a5)
    move.w  PolarDrift_FrameDelay(a5), d0
    bne.opt  PolarFormation_AnimatedDrift_ApplyHorizontalDeceleration
    movea.l  PolarDrift_MapTablePtr(a5), a0
    move.w  PolarDrift_FrameIndex(a5), d0
    add.w  PolarDrift_FrameTimer(a5), d0
    move.w  d0, PolarDrift_FrameIndex(a5)
    andi.w  #PolarDrift_FrameMask, d0
    move.l  (a0, d0.w), recMappingFrame(a5)

PolarFormation_AnimatedDrift_ApplyHorizontalDeceleration:
    btst  #0x7, recMotionX(a5)
    bne.opt  PolarFormation_AnimatedDrift_AcceleratePositiveHorizontalMotion
    subi.l  #PolarDrift_AccelX, recMotionX(a5)
    rts

PolarFormation_AnimatedDrift_AcceleratePositiveHorizontalMotion:
    addi.l  #PolarDrift_AccelX, recMotionX(a5)
    rts

PolarFormation_AnimatedDrift_AnimationMappingTablePointers:
    .4byte  AngleFollowLinkedOrientationG_ForwardTable
    .4byte  AngleFollowLinkedOrientationA_ForwardTable
    .4byte  AngleFollowLinkedOrientationG_ReverseTable
    .4byte  AngleFollowLinkedOrientationA_ReverseTable

PolarFormation_AnimatedDrift_FrameDelayTable:
    .2byte  0x0000,0x0000,0x0000,0x0000

/*
 * Seven Force's reveal-ring phases install it in fixed record $FFFFD0A0 with the
 * aim angle (from $FFFFD096) in +$56. It lives 56 frames; every fourth frame it
 * queues cue $B6 and tries one $0208 BouncingProjectile aimed by that angle.
 * @input A5.l record, selector $0204, phase 0..1; +$56 aim angle
 * @trash A0 A1 D0 D1 D2
 * @effect own render and attribute fields; may allocate one $0208 record in the D400 pool and queue cue $B6
 * @evidence Observed
 */
PolarFormation_RadialEmitter_Update:
PolarFormation_RadialEmitter_Dispatch:
    move.w  PolarEmit_Phase(a5), d0
    bne.opt  PolarFormation_RadialEmitter_AdvanceLifetime
    addq.w  #PolarEmit_PhaseActive, PolarEmit_Phase(a5)
    move.w  #RecControl_RenderEnabled, recRenderState(a5)
    move.w  #PolarEmit_TileAttr, recTileAttributes(a5)
    move.w  #SingleSprite_Size16x16, recSingleSpriteSizeAndLink(a5)
    move.w  #SingleSprite_Center16x16, recSingleSpriteXOffset(a5)
    move.b  #0x0, recRenderPriorityBucket(a5)
    move.w  #PolarEmit_Lifetime, PolarEmit_LifeTimer(a5)
    rts

/* The emitter's active lifetime gates both animation and child production.
 * Once the countdown expires, the shared render-retire bit makes this slot
 * available to the D400 allocator on the next scheduler pass. */
PolarFormation_RadialEmitter_AdvanceLifetime:
    subq.w  #0x1, PolarEmit_LifeTimer(a5)
    bpl.opt  PolarFormation_RadialEmitter_AnimateAndSpawnProjectile
    move.w  #PolarEmit_RetireState, recRenderState(a5)
    rts

/* Refresh the four-frame visual triplet, then on every fourth scene frame
 * queue cue $B6 and try to allocate one selector-$0208 child.  The child
 * inherits this record's position, receives sine/cosine-derived 16.16
 * velocity from the angle at +$56, and consumes the packed attribute triplet
 * rooted at $05647C.  A full D400 pool simply returns after the parent frame
 * update. */
PolarFormation_RadialEmitter_AnimateAndSpawnProjectile:
    move.w  SceneFrameCounter.w, d0
    andi.w  #PolarEmit_AnimMask, d0
    movea.l  #PolarFormation_RadialEmitter_AnimationAttributeTables, a0
    move.w  (a0, d0.w), recTileAttributes(a5)
    movea.l  #PolarFormation_RadialEmitter_AnimationAttributeTables+0x8, a0
    move.w  (a0, d0.w), recSingleSpriteSizeAndLink(a5)
    movea.l  #PolarFormation_RadialEmitter_AnimationAttributeTables+0x10, a0
    move.w  (a0, d0.w), recSingleSpriteXOffset(a5)
    move.w  SceneFrameCounter.w, d0
    andi.w  #PolarEmit_SpawnMask, d0
    bne.opt  PolarFormation_RadialEmitter_ReturnAfterOptionalSpawn
    move.b  #PolarEmit_SpawnSound, d0
    jsr  SoundCommandQueue_Enqueue.l
    jsr  FindFreeRecord_D400.l
    bne.opt  PolarFormation_RadialEmitter_ReturnAfterOptionalSpawn
    move.w  #PolarEmit_ChildType, recType(a0)
    move.w  recScreenX(a5), recScreenX(a0)
    move.w  recScreenY(a5), recScreenY(a0)
    move.w  PolarEmit_SpawnAngle(a5), d0
    movea.l  #SineTable, a1
    move.w  (a1, d0.w), d1
    movea.l  #CosineTable, a1
    move.w  (a1, d0.w), d2
    ext.l  d1
    ext.l  d2
    asl.l  #0x5, d1
    asl.l  #0x5, d2
    move.l  d1, recMotionY(a0)
    move.l  d2, recMotionX(a0)
    addi.w  #0x8, d0
    asr.w  #0x1, d0
    andi.l  #0x78, d0
    addi.l  #AppearanceScriptStep_DirectionalOrb16Frames, d0
    movea.l  d0, a1
    move.w  (a1)+, recTileAttributes(a0)
    move.w  (a1)+, recSingleSpriteSizeAndLink(a0)
    move.w  (a1)+, recSingleSpriteXOffset(a0)

PolarFormation_RadialEmitter_ReturnAfterOptionalSpawn:
    rts

PolarFormation_RadialEmitter_AnimationAttributeTableAnchor:
PolarFormation_RadialEmitter_AnimationAttributeTables:
    .2byte  0x64B5,0x64B9,0x64D2,0x64B9,0x0500,0x0A00,0x0F00,0x0A00
    .2byte  0xF8F8,0xF4F4,0xF0F0,0xF4F4

/* Position a newly installed record around the fixed D040 anchor using the
 * parent's angle field.  The helper is shared by callers that construct the
 * parent before its first active update. */
PolarFormation_RadialEmitter_PositionFromSpawnAngle:
    movea.l  #SineTable, a2
    movea.l  #CosineTable, a3
    movea.w  #ObjectPoolCE00Start+0x240, a1
    moveq  #16, d0
    move.w  PolarEmit_SpawnAngle(a5), d5
    move.w  (a2, d5.w), d2
    move.w  (a3, d5.w), d3
    muls.w  d0, d2
    muls.w  d0, d3
    asl.l  #0x2, d2
    asl.l  #0x2, d3
    add.l  recScreenY(a1), d2
    add.l  recScreenX(a1), d3
    move.l  d2, recScreenY(a5)
    move.l  d3, recScreenX(a5)
    rts

/*
 * The radial emitter's child: reflects at X $90..$1B0 and Y $B0..$140, flipping
 * its tiles and spending one of RunningRank/2+3 bounces each time, then plays an
 * eight-frame non-colliding animation and retires.
 * @input A5.l record, selector $0208, phase 0..2; velocity set by the emitter
 * @trash A0 D0
 * @effect own position, motion, collision, damage and render fields
 * @evidence Observed
 */
PolarFormation_BouncingProjectile_Update:
PolarFormation_BouncingProjectile_Dispatch:
    move.w  PolarBounce_Phase(a5), d0
    bne.opt  PolarFormation_BouncingProjectile_AdvanceBoundaryReflections
    addq.w  #PolarBounce_PhaseMove, PolarBounce_Phase(a5)
    move.w  #RecControl_RenderMoving, recRenderState(a5)
    move.b  #0x0, recRenderPriorityBucket(a5)
    move.w  #0xA, recDamage(a5)
    move.b  #PolarBounce_CollMask, recCollisionMembership(a5)
    move.l  #RecBounds(-4, 3, -4, 4), recSecondaryBoundsLocalTop(a5)
    move.w  RunningRank.w, d0
    asr.w  #0x1, d0
    addq.w  #0x3, d0
    move.w  d0, PolarBounce_LifeTimer(a5)
    rts
/* The child remains collidable while its position is reflected at the four
 * screen edges.  Each reflection advances the rank-scaled bounce timer;
 * exhaustion enters a non-colliding eight-frame animation before retirement. */
PolarFormation_BouncingProjectile_AdvanceBoundaryReflections:
    cmpi.w  #PolarBounce_PhaseRetire, PolarBounce_Phase(a5)
    beq.w  PolarFormation_BouncingProjectile_AdvanceRetirementAnimation
    btst  #0x7, recMotionY(a5)
    beq.opt  PolarFormation_BouncingProjectile_CheckVerticalBoundary
    cmpi.w  #PolarBounce_TopBound, recScreenY(a5)
    bmi.opt  PolarFormation_BouncingProjectile_ReflectFromVerticalBoundary
    btst  #0x7, recMotionY(a5)
    bne.opt  PolarFormation_BouncingProjectile_CheckHorizontalBoundary

PolarFormation_BouncingProjectile_CheckVerticalBoundary:
    cmpi.w  #PolarBounce_BotBound, recScreenY(a5)
    bpl.opt  PolarFormation_BouncingProjectile_ReflectFromVerticalBoundary

PolarFormation_BouncingProjectile_CheckHorizontalBoundary:
    btst  #0x7, recMotionX(a5)
    beq.opt  PolarFormation_BouncingProjectile_CheckRightBoundary
    cmpi.w  #PolarBounce_LeftBound, recScreenX(a5)
    bmi.opt  PolarFormation_BouncingProjectile_ReflectFromHorizontalBoundary
    btst  #0x7, recMotionX(a5)
    bne.w  PolarFormation_BouncingProjectile_ReturnFromUpdate

PolarFormation_BouncingProjectile_CheckRightBoundary:
    cmpi.w  #PolarBounce_RightBound, recScreenX(a5)
    bpl.opt  PolarFormation_BouncingProjectile_ReflectFromHorizontalBoundary
    rts

PolarFormation_BouncingProjectile_ReflectFromVerticalBoundary:
    move.l  recMotionX(a5), d0
    add.l  d0, recScreenX(a5)
    eori.w  #VDP_TileVFlip, recTileAttributes(a5)
    eori.l  #0xFFFFFFFF, recMotionY(a5)
    addq.l  #0x1, recMotionY(a5)
    subq.w  #0x1, PolarBounce_LifeTimer(a5)
    bpl.opt  PolarFormation_BouncingProjectile_CheckHorizontalBoundary
    bra.opt  PolarFormation_BouncingProjectile_BeginRetirementAnimation

PolarFormation_BouncingProjectile_ReflectFromHorizontalBoundary:
    move.l  recMotionY(a5), d0
    add.l  d0, recScreenY(a5)
    eori.w  #VDP_TileHFlip, recTileAttributes(a5)
    eori.l  #0xFFFFFFFF, recMotionX(a5)
    addq.l  #0x1, recMotionX(a5)
    subq.w  #0x1, PolarBounce_LifeTimer(a5)
    bmi.opt  PolarFormation_BouncingProjectile_BeginRetirementAnimation
    rts

PolarFormation_BouncingProjectile_BeginRetirementAnimation:
    addq.w  #PolarBounce_PhaseMove, PolarBounce_Phase(a5)
    move.l  #0x0, recMotionX(a5)
    move.l  #0x0, recMotionY(a5)
    move.w  #PolarBounce_RetireFrames, PolarBounce_LifeTimer(a5)
    move.b  #CollisionMembership_None, recCollisionMembership(a5)
    rts

PolarFormation_BouncingProjectile_AdvanceRetirementAnimation:
    move.w  PolarBounce_LifeTimer(a5), d0
    andi.w  #PolarBounce_RetireMask, d0
    movea.l  #PolarFormation_RadialEmitter_AnimationAttributeTables, a0
    move.w  (a0, d0.w), recTileAttributes(a5)
    movea.l  #PolarFormation_RadialEmitter_AnimationAttributeTables+0x8, a0
    move.w  (a0, d0.w), recSingleSpriteSizeAndLink(a5)
    movea.l  #PolarFormation_RadialEmitter_AnimationAttributeTables+0x10, a0
    move.w  (a0, d0.w), recSingleSpriteXOffset(a5)
    subq.w  #0x1, PolarBounce_LifeTimer(a5)
    bpl.opt  PolarFormation_BouncingProjectile_ReturnFromUpdate
    move.w  #PolarBounce_RetireState, recRenderState(a5)

PolarFormation_BouncingProjectile_ReturnFromUpdate:
    rts

/*
 * Eight-member polar formation Seven Force installs at $FFFFDCA0; the members are
 * the eight selector-$0010 records after it (no handler of their own), moved here.
 * $00 initialises, $04 tracks the player from PickTargetPlayerByFrameBit, $08
 * flashes the ring for 16 frames, then $10 (radius $12: three RingBurst records,
 * one per frame) or $0C (radius $38: one); both end in $14, which spends a burst,
 * reloads the countdown and picks the next radius from a rotating mask, or
 * retires the ring.
 * @input A5.l record, selector $0230, phase $00..$14 in steps of 4; the eight slots after A5 free
 * @trash A0 A1 A2 A3 D0 D1 D2 D3 D4 D7
 * @effect writes the eight member records after A5; allocates $0234 burst records in D400 (a full pool may reclaim an
 *         appearance record); writes the aim angle to $FFFFD036 and $FFFFD096; queues cues $C3/$CF/$D2
 * @evidence Observed
 */
PolarFormation_RingController_DispatchEntry:
PolarFormation_RingController_Dispatch:
    movea.w  PolarRing_Phase(a5), a0
    movea.l  .LGasPcTarget_02864C(pc, a0.w), a0
    jmp  (a0)

.LGasPcTarget_02864C:

PolarFormation_RingController_LifecyclePhaseTableAnchor:
PolarFormation_RingController_LifecyclePhaseDispatchTable:
    .4byte  PolarFormation_RingController_InitializeRingAndMembers
    .4byte  PolarFormation_RingController_TrackTargetAndAnimateRing
    .4byte  PolarFormation_RingController_ToggleRingAndWaitForBurst
    .4byte  PolarFormation_RingController_PrepareAlternateRadiusBurst
    .4byte  PolarFormation_RingController_SpawnStandardBurstProjectiles
    .4byte  PolarFormation_RingController_AdvanceBurstCycle

PolarFormation_RingController_InitializePhase:
PolarFormation_RingController_InitializeRingAndMembers:
    move.w  #RecControl_ApplyMotionX, recRenderState(a5)
    move.w  #0xC0, recScreenY(a5)
    move.w  #0x120, recScreenX(a5)
    move.l  #0x0, recMotionX(a5)
    move.w  RandomState.w, PolarRing_RadiusMask(a5)
    movea.l  #PolarFormation_RingController_BurstPatternMaskByRank, a0
    move.w  RunningRank.w, d0
    move.w  (a0, d0.w), d0
    and.w  d0, PolarRing_RadiusMask(a5)
    move.b  RandomState.w, d0
    andi.w  #0x3, d0
    addq.w  #0x4, d0
    move.w  d0, PolarRing_BurstsLeft(a5)
    moveq  #7, d7
    movea.w  a5, a0
    movea.l  #PolarFormation_RingController_MemberAppearanceParameterTable, a1
    movea.l  #PolarFormation_RingController_MemberAppearanceParameterTable+0x10, a2
    movea.l  #PolarFormation_RingController_MemberAppearanceParameterTable+0x20, a3
PolarFormation_RingController_InitializeMemberRecord:
    lea.l  ObjectRecordSize(a0), a0
    move.w  #ObjectSelector_InactiveRecord, recType(a0)
    move.w  #RecControl_RenderEnabled, recRenderState(a0)
    move.w  (a1)+, recTileAttributes(a0)
    move.w  (a2)+, recSingleSpriteSizeAndLink(a0)
    move.w  (a3)+, recSingleSpriteXOffset(a0)
    dbra  d7, PolarFormation_RingController_InitializeMemberRecord
    bsr.w  PolarFormation_RingController_LoadBurstCountdown
    addq.w  #PolarRing_PhaseTrack, PolarRing_Phase(a5)
    move.w  #0x12, PolarRing_CurrRadius(a5)
    ror.w  PolarRing_RadiusMask(a5)
    bcs.opt  PolarFormation_RingController_SelectExtendedBurstRadius
    move.w  #0x12, PolarRing_TargetRadius(a5)
    rts
PolarFormation_RingController_SelectExtendedBurstRadius:
    move.w  #0x38, PolarRing_TargetRadius(a5)
    rts

PolarFormation_RingController_MemberAppearanceParameterTable:
PolarFormation_RingController_MemberAppearanceParameters:
    .2byte  0x04AB,0x04AB,0x048A,0x048A,0x0C85,0x0485,0x1C85,0x1485
    .2byte  0x0200,0x0200,0x0800,0x0800,0x0000,0x0000,0x0000,0x0000
    .2byte  0xFFF7,0xFFF7,0xF7FF,0xF7FF,0xFCFC,0xFCFC,0xFCFC,0xFCFC

PolarFormation_RingController_BurstPatternMaskTable:
PolarFormation_RingController_BurstPatternMaskByRank:
    .2byte  0xAA00,0xFA00,0xFF00,0xFEA8,0xFF55,0xFFD5,0xFFEB,0xFFFF

PolarFormation_RingController_TargetTrackingPhase:
PolarFormation_RingController_TrackTargetAndAnimateRing:
    bsr.w  PolarFormation_RingController_AdjustHorizontalMotionTowardTarget
    subq.w  #0x1, PolarRing_PhaseTimer(a5)
    bpl.opt  PolarFormation_RingController_ContinueTargetTracking
    addq.w  #PolarRing_StepTrackToVis, PolarRing_Phase(a5)
    move.w  #0x10, PolarRing_PhaseTimer(a5)
    move.l  #0x0, recMotionX(a5)
PolarFormation_RingController_ContinueTargetTracking:
    bsr.w  PolarFormation_RingController_ApproachTargetRadius
    bsr.w  PolarFormation_RingController_UpdateInnerMemberAttributesByFrameBit
    bra.w  PolarFormation_RingController_PublishAimAngle

PolarFormation_RingController_VisibleBurstPhase:
PolarFormation_RingController_ToggleRingAndWaitForBurst:
    bsr.w  PolarFormation_RingController_UpdateMemberVisibility
    bsr.w  PolarFormation_RingController_ApproachTargetRadius
    bsr.w  PolarFormation_RingController_UpdateInnerMemberAttributesByFrameBit
    subq.w  #0x1, PolarRing_PhaseTimer(a5)
    bne.opt  PolarFormation_RingController_ContinueVisibleBurst
    move.w  #0x20, PolarRing_PhaseTimer(a5)
    cmpi.w  #0x38, PolarRing_TargetRadius(a5)
    beq.opt  PolarFormation_RingController_SpawnExtendedBurstAndQueueSound
    addq.w  #PolarRing_StepVisToStd, PolarRing_Phase(a5)
    move.b  #0xC3, d0
    jmp  SoundCommandQueue_Enqueue.l
    rts
PolarFormation_RingController_SpawnExtendedBurstAndQueueSound:
    addq.w  #PolarRing_StepVisToAlt, PolarRing_Phase(a5)
    bsr.w  PolarFormation_RingController_AllocateExtendedBurstChild
    move.b  #0xC3, d0
    jmp  SoundCommandQueue_Enqueue.l
PolarFormation_RingController_ContinueVisibleBurst:
    bra.w  PolarFormation_RingController_PublishAimAngle

PolarFormation_RingController_AlternateRadiusBurstPhase:
PolarFormation_RingController_PrepareAlternateRadiusBurst:
    subq.w  #0x1, PolarRing_PhaseTimer(a5)
    bpl.opt  PolarFormation_RingController_ContinueAlternateBurst
    addq.w  #PolarRing_StepAltToNext, PolarRing_Phase(a5)
    move.w  #0x0, PolarRing_TargetRadius(a5)
PolarFormation_RingController_ContinueAlternateBurst:
    bsr.w  PolarFormation_RingController_ApproachTargetRadius
    bsr.w  PolarFormation_RingController_UpdateInnerMemberAttributesByFrameBit
    bra.w  PolarFormation_RingController_PublishAimAngle

PolarFormation_RingController_StandardBurstPhase:
PolarFormation_RingController_SpawnStandardBurstProjectiles:
    subq.w  #0x1, PolarRing_PhaseTimer(a5)
    bpl.opt  PolarFormation_RingController_ContinueStandardBurstProjectileSpawn
    addq.w  #PolarRing_StepStdToNext, PolarRing_Phase(a5)
    move.w  #0x0, PolarRing_TargetRadius(a5)
PolarFormation_RingController_ContinueStandardBurstProjectileSpawn:
    bsr.w  PolarFormation_RingController_AllocateStandardBurstChild
    bsr.w  PolarFormation_RingController_ApproachTargetRadius
    bsr.w  PolarFormation_RingController_UpdateInnerMemberAttributesByFrameBit
    bra.w  PolarFormation_RingController_PublishAimAngle

PolarFormation_RingController_AdvanceBurstCyclePhase:
PolarFormation_RingController_AdvanceBurstCycle:
    move.w  PolarRing_CurrRadius(a5), d0
    cmp.w  PolarRing_TargetRadius(a5), d0
    bne.opt  PolarFormation_RingController_ContinueBurstCycle
    subq.w  #0x1, PolarRing_BurstsLeft(a5)
    bmi.w  PolarFormation_RingController_RetireRingAndMembers
    move.w  #PolarRing_PhaseTrack, PolarRing_Phase(a5)
    bsr.opt  PolarFormation_RingController_LoadBurstCountdown
    ror.w  PolarRing_RadiusMask(a5)
    bcs.opt  PolarFormation_RingController_SelectExtendedRadiusAfterCycle
    move.w  #0x12, PolarRing_TargetRadius(a5)
    bra.opt  PolarFormation_RingController_ContinueBurstCycle
PolarFormation_RingController_SelectExtendedRadiusAfterCycle:
    move.w  #0x38, PolarRing_TargetRadius(a5)
PolarFormation_RingController_ContinueBurstCycle:
    bsr.opt  PolarFormation_RingController_AdjustHorizontalMotionTowardTarget
    bsr.w  PolarFormation_RingController_ApproachTargetRadius
    bsr.w  PolarFormation_RingController_UpdateInnerMemberAttributesByFrameBit
    bra.w  PolarFormation_RingController_PublishAimAngle

PolarFormation_RingController_LoadBurstCountdownEntry:
PolarFormation_RingController_LoadBurstCountdown:
    movea.l  #PolarFormation_RingController_BurstIntervalByRank, a0
    move.w  RunningRank.w, d0
    move.w  (a0, d0.w), PolarRing_PhaseTimer(a5)
    move.w  RandomState.w, d0
    andi.w  #0x1F, d0
    add.w  d0, PolarRing_PhaseTimer(a5)
    rts

PolarFormation_RingController_BurstIntervalTableAnchor:
PolarFormation_RingController_BurstIntervalByRank:
    .2byte  0x0060,0x0058,0x0054,0x0050,0x0048,0x0044,0x0040,0x0038

PolarFormation_RingController_AdjustHorizontalMotionTowardTarget:
    cmpi.w  #0x88, recScreenX(a5)
    bmi.opt  PolarFormation_RingController_AccelerateRightTowardTarget
    cmpi.w  #0x1B8, recScreenX(a5)
    bpl.opt  PolarFormation_RingController_AccelerateLeftTowardTarget
    jsr  PickTargetPlayerByFrameBit.l
    movea.l  #PolarFormation_RingController_TargetMotionThresholdByDifficulty, a1
    move.w  DifficultySetting.w, d0
    asl.w  #0x1, d0
    move.l  (a1, d0.w), d1
    move.w  recScreenX(a0), d0
    cmp.w  recScreenX(a5), d0
    bpl.opt  PolarFormation_RingController_CompareTargetMotionTowardRight
    bmi.opt  PolarFormation_RingController_CompareTargetMotionTowardLeft
    move.w  SceneFrameCounter.w, d0
    andi.w  #0x1F, d0
    bne.opt  PolarFormation_RingController_KeepTargetMotion
    btst  #0x0, RandomState_Byte1.w
    bne.opt  PolarFormation_RingController_SetTargetMotionLeft
    move.l  #0x40000, recMotionX(a5)
    rts
PolarFormation_RingController_SetTargetMotionLeft:
    move.l  #-0x40000, recMotionX(a5)
    rts
PolarFormation_RingController_CompareTargetMotionTowardRight:
    cmp.l  recMotionX(a5), d1
    bmi.opt  PolarFormation_RingController_KeepTargetMotion
PolarFormation_RingController_AccelerateRightTowardTarget:
    addi.l  #0x8000, recMotionX(a5)
    rts
PolarFormation_RingController_CompareTargetMotionTowardLeft:
    eori.l  #0xFFFFFFFF, d1
    cmp.l  recMotionX(a5), d1
    bpl.opt  PolarFormation_RingController_KeepTargetMotion
PolarFormation_RingController_AccelerateLeftTowardTarget:
    subi.l  #0x8000, recMotionX(a5)
PolarFormation_RingController_KeepTargetMotion:
    rts

PolarFormation_RingController_TargetMotionThresholdTableAnchor:
PolarFormation_RingController_TargetMotionThresholdByDifficulty:
    .2byte  0x0002,0xC000,0x0002,0xE000,0x0003,0x0000,0x0003,0x2000

PolarFormation_RingController_ApproachTargetRadius:
    move.w  PolarRing_CurrRadius(a5), d0
    cmp.w  PolarRing_TargetRadius(a5), d0
    beq.opt  PolarFormation_RingController_ApplyRingMemberPositions
    bpl.opt  PolarFormation_RingController_DecreaseRingRadius
    addq.w  #0x2, PolarRing_CurrRadius(a5)
    bra.opt  PolarFormation_RingController_ApplyRingMemberPositions
PolarFormation_RingController_DecreaseRingRadius:
    subq.w  #0x2, PolarRing_CurrRadius(a5)
PolarFormation_RingController_ApplyRingMemberPositions:
    movea.w  a5, a0
    move.w  PolarRing_CurrRadius(a5), d0
    move.w  d0, d4
    asr.w  #0x1, d4
    move.w  recScreenX(a5), d1
    move.w  recScreenY(a5), d2
    lea.l  ObjectRecordSize(a0), a0
    move.w  d2, d3
    sub.w  d4, d3
    move.w  d3, recScreenY(a0)
    move.w  d1, recScreenX(a0)
    lea.l  ObjectRecordSize(a0), a0
    move.w  d2, d3
    add.w  d4, d3
    move.w  d3, recScreenY(a0)
    move.w  d1, recScreenX(a0)
    lea.l  ObjectRecordSize(a0), a0
    move.w  d1, d3
    sub.w  d4, d3
    move.w  d3, recScreenX(a0)
    move.w  d2, recScreenY(a0)
    lea.l  ObjectRecordSize(a0), a0
    move.w  d1, d3
    add.w  d4, d3
    move.w  d3, recScreenX(a0)
    move.w  d2, recScreenY(a0)
    lea.l  ObjectRecordSize(a0), a0
    move.w  d1, d3
    sub.w  d0, d3
    move.w  d3, recScreenX(a0)
    move.w  d2, d3
    sub.w  d0, d3
    move.w  d3, recScreenY(a0)
    lea.l  ObjectRecordSize(a0), a0
    move.w  d1, d3
    add.w  d0, d3
    move.w  d3, recScreenX(a0)
    move.w  d2, d3
    sub.w  d0, d3
    move.w  d3, recScreenY(a0)
    lea.l  ObjectRecordSize(a0), a0
    move.w  d1, d3
    sub.w  d0, d3
    move.w  d3, recScreenX(a0)
    move.w  d2, d3
    add.w  d0, d3
    move.w  d3, recScreenY(a0)
    lea.l  ObjectRecordSize(a0), a0
    move.w  d1, d3
    add.w  d0, d3
    move.w  d3, recScreenX(a0)
    move.w  d2, d3
    add.w  d0, d3
    move.w  d3, recScreenY(a0)
    rts
/*
 * Convert the vector from the fixed CFF0/CFF4 anchor to this object into a
 * table angle, and publish it for the two linked records at D000/D060.
 */
PolarFormation_RingController_UpdateAimAngleEntry:
PolarFormation_RingController_PublishAimAngle:
    move.w  recScreenX(a5), d0
    move.w  recScreenY(a5), d1
    sub.w  (ObjectPoolCE00Start+0x1F0).w, d0
    sub.w  (ObjectPoolCE00Start+0x1F4).w, d1
    jsr  Angle_FromDeltaXY.l
    asr.w  #0x7, d2
    andi.w  #0x1FE, d2
    move.w  d2, (ObjectPoolCE00Start+0x236).w
    move.w  d2, (ObjectPoolCE00Start+0x296).w
    rts
/*
 * Toggle display bit 15 on all eight child records from countdown bit 1.
 */
PolarFormation_RingController_UpdateMemberVisibility:
    movea.w  a5, a0
    move.w  #0x7, d7
    move.w  PolarRing_PhaseTimer(a5), d0
    andi.w  #0x2, d0
    bne.opt  PolarFormation_RingController_DisableMemberVisibility
PolarFormation_RingController_EnableMemberVisibility:
    lea.l  ObjectRecordSize(a0), a0
    ori.w  #RecControl_RenderEnabled, recRenderState(a0)
    dbra  d7, PolarFormation_RingController_EnableMemberVisibility
    rts
PolarFormation_RingController_DisableMemberVisibility:
    lea.l  ObjectRecordSize(a0), a0
    andi.w  #RecControl_RenderEnabledClearMask, recRenderState(a0)
    dbra  d7, PolarFormation_RingController_DisableMemberVisibility
    rts
/*
 * Apply one of two four-record attribute sets, selected by frame bit 0, to
 * the first four child records.
 */
PolarFormation_RingController_UpdateInnerMemberAttributesByFrameBit:
    moveq  #3, d7
    movea.w  a5, a0
    movea.l  #PolarFormation_RingController_MemberPulseAttributeTable, a1
    movea.l  #PolarFormation_RingController_MemberPulseSizeAndLinkTable, a2
    movea.l  #PolarFormation_RingController_MemberPulseOffsetTable, a3
    btst  #SceneFrame_ParityBit, SceneFrameCounter_LowByte.w
    bne.opt  PolarFormation_RingController_ApplyMemberAttributeRow
    adda.l  #0x8, a1
    adda.l  #0x8, a2
    adda.l  #0x8, a3
PolarFormation_RingController_ApplyMemberAttributeRow:
    lea.l  ObjectRecordSize(a0), a0
    move.w  (a1)+, recTileAttributes(a0)
    move.w  (a2)+, recSingleSpriteSizeAndLink(a0)
    move.w  (a3)+, recSingleSpriteXOffset(a0)
    dbra  d7, PolarFormation_RingController_ApplyMemberAttributeRow
    rts

PolarFormation_RingController_MemberPulseAttributeTable:
    .2byte  0x04AB,0x04AB,0x048A,0x048A,0x648A,0x648A,0x64AB,0x64AB
PolarFormation_RingController_MemberPulseSizeAndLinkTable:
    .2byte  0x0200,0x0200,0x0800,0x0800,0x0800,0x0800,0x0200,0x0200
PolarFormation_RingController_MemberPulseOffsetTable:
    .2byte  0xFFF7,0xFFF7,0xF7FF,0xF7FF,0xF7F7,0xF707,0xF7F7,0x07F7

PolarFormation_RingController_RetireRingAndMembers:
    movea.w  a5, a0
    move.w  #0x1000, d0
    move.w  d0, recRenderState(a5)
    move.w  #0x7, d7
PolarFormation_RingController_RetireMemberRecord:
    lea.l  ObjectRecordSize(a0), a0
    move.w  d0, recRenderState(a0)
    dbra  d7, PolarFormation_RingController_RetireMemberRecord
    rts
/*
 * Spawn a PolarFormationRingBurst with child variant 2 in record word $58.
 */
PolarFormation_RingController_AllocateExtendedBurstChild:
    moveq  #2, d7
    bra.opt  PolarFormation_RingController_AllocateBurstChildRecord
/*
 * Alternate spawn entry with child variant 0.
 */
PolarFormation_RingController_AllocateStandardBurstChild:
    moveq  #0, d7
PolarFormation_RingController_AllocateBurstChildRecord:
    jsr  FindFreeRecordAndClearOne_D400.l
    bne.opt  PolarFormation_RingController_BurstChildAllocationFailed
    move.w  #ObjectSelector_PolarFormationRingBurst, recType(a0)
    move.w  (ObjectPoolCE00Start+0x250).w, recScreenX(a0)
    move.w  (ObjectPoolCE00Start+0x254).w, recScreenY(a0)
    move.w  #PolarBurst_PhaseInit, PolarBurst_Phase(a0)
    move.w  a0, PolarRing_LastBurstPtr(a5)
    movea.l  #SineTable, a1
    movea.l  #CosineTable, a2
    move.w  (ObjectPoolCE00Start+0x236).w, d0
    move.w  (a1, d0.w), d1
    move.w  (a2, d0.w), d2
    ext.l  d1
    ext.l  d2
    asl.l  #0x6, d1
    asl.l  #0x6, d2
    move.l  d1, recMotionY(a0)
    move.l  d2, recMotionX(a0)
    move.w  d7, PolarBurst_Variant(a0)
PolarFormation_RingController_BurstChildAllocationFailed:
    rts

/*
 * A ring controller burst; +$58 picks the variant: 0 arms a contact box (damage
 * 8) for one frame, 2 runs a 28-frame timed burst that spawns 13 appearance
 * records, four every seven frames after the first.
 * @input A5.l record, selector $0234, phase $00..$0C in steps of 4; variant word in +$58
 * @trash A0 D0 D1 D2 D3 D6
 * @effect own collision and burst fields; the timed variant allocates $01E4 appearance records
 * @evidence Observed
 */
PolarFormation_RingBurst_DispatchEntry:
PolarFormation_RingBurst_Dispatch:
    movea.w  PolarBurst_Phase(a5), a0
    movea.l  .LGasPcTarget_028B14(pc, a0.w), a0
    jmp  (a0)

.LGasPcTarget_028B14:

PolarFormation_RingBurst_LifecyclePhaseTableAnchor:
PolarFormation_RingBurst_LifecyclePhaseDispatchTable:
    .4byte  PolarFormation_RingBurst_InitializeBurstRecord
    .4byte  PolarFormation_RingBurst_ApproachBurstTriggerHeight
    .4byte  PolarFormation_RingBurst_RetireContactBurstVariant
    .4byte  PolarFormation_RingBurst_EmitBurstMembersAndRetire

/* The formation controller writes +$58 as variant 0 or 2 before dispatch.
 * Variant 0 becomes a short-lived contact member at Y=$C0; variant 2 starts
 * the timed burst path, emits selector-$01E4 appearance records, and then
 * retires itself.  Both variants share the approach phase and the generic
 * AppearanceScript_StepLooping consumer; burst phases own retirement. */
PolarFormation_RingBurst_InitializePhase:
PolarFormation_RingBurst_InitializeBurstRecord:
    addq.w  #PolarBurst_StepInitAppr, PolarBurst_Phase(a5)
    move.b  #CollisionMembership_None, recCollisionMembership(a5)
    move.l  #0x0, PolarBurst_OffXOrBounds(a5)
    move.w  #RecControl_RenderMoving, recRenderState(a5)
    move.l  #AppearanceScript_PulseFlareLoop, PolarBurst_EntryScript(a5)
    move.w  #0x0, PolarBurst_EntryTimer(a5)
    rts

PolarFormation_RingBurst_ApproachTriggerPhase:
PolarFormation_RingBurst_ApproachBurstTriggerHeight:
    cmpi.w  #0xC0, recScreenY(a5)
    bpl.w  PolarFormation_RingBurst_StepEntryAppearanceAnimation
    move.b  #(1<<CollisionList3Bit), recCollisionMembership(a5)
    move.l  #0xF40CF40C, PolarBurst_OffXOrBounds(a5)
    move.w  PolarBurst_Variant(a5), d0
    bne.opt  PolarFormation_RingBurst_StartExtendedBurstVariant
    addq.w  #PolarBurst_StepApprCont, PolarBurst_Phase(a5)
    move.w  #0xC0, recScreenY(a5)
    move.w  #RecControl_RenderEnabled, recRenderState(a5)
    move.w  #0x8, recDamage(a5)
    rts
PolarFormation_RingBurst_StartExtendedBurstVariant:
    move.b  #0xCF, d0
    jsr  SoundCommandQueue_Enqueue.l
    addq.w  #PolarBurst_StepApprTime, PolarBurst_Phase(a5)
    move.w  #0xC0, recScreenY(a5)
    move.w  (ObjectPoolD400Start+0x8B0).w, recScreenX(a5)
    move.w  #RecControl_Hidden, recRenderState(a5)
    move.w  #0x6, PolarBurst_PhaseTimer(a5)
    move.w  #PolarBurst_StepStart, PolarBurst_Step(a5)
    move.w  #0x14, recDamage(a5)
    jsr  FindFreeRecord_D400.l
    bne.opt  PolarFormation_RingBurst_EntryAppearanceSpawnFailed
    move.w  #ObjectSelector_RenderOverrideScriptAppearance, recType(a0)
    move.l  #AppearanceScript_BurstPal3, PolarBurstApp_Script(a0)
    move.w  #RecControl_RenderEnabled, PolarBurstApp_Render(a0)
    move.w  recScreenX(a5), recScreenX(a0)
    move.w  recScreenY(a5), recScreenY(a0)
PolarFormation_RingBurst_EntryAppearanceSpawnFailed:
    rts
PolarFormation_RingBurst_StepEntryAppearanceAnimation:
    jmp  AppearanceScript_StepLooping.l

PolarFormation_RingBurst_ContactVariantPhase:
PolarFormation_RingBurst_RetireContactBurstVariant:
    move.w  #RecControl_Retire, recRenderState(a5)
    rts

PolarFormation_RingBurst_TimedBurstPhase:
/* Burst step values 6,4,2,0 index the overlapping offset words below.  At
 * step 4 the $D2 cue is queued; each selected offset emits up to four D400
 * selector-$01E4 records with the shared appearance script. */
PolarFormation_RingBurst_EmitBurstMembersAndRetire:
    subq.w  #0x1, PolarBurst_PhaseTimer(a5)
    bpl.w  PolarFormation_RingBurst_ReturnAfterBurstStep
    subq.w  #0x2, PolarBurst_Step(a5)
    bpl.opt  PolarFormation_RingBurst_AdvanceBurstStep
    move.w  #RecControl_Retire, recRenderState(a5)
    rts
PolarFormation_RingBurst_AdvanceBurstStep:
    cmpi.w  #PolarBurst_StepCue, PolarBurst_Step(a5)
    bne.opt  PolarFormation_RingBurst_SelectOffsetPattern
    move.b  #0xD2, d0
    jsr  SoundCommandQueue_Enqueue.l
PolarFormation_RingBurst_SelectOffsetPattern:
    move.w  #0x6, PolarBurst_PhaseTimer(a5)
    movea.l  #PolarFormation_RingBurst_BurstOffsetPattern, a0
    move.w  PolarBurst_Step(a5), d0
    move.w  (a0, d0.w), d1
    move.w  d1, d2
    movea.l  #PolarFormation_RingBurst_BurstCollisionBoundsTable, a0
    move.w  (a0, d0.w), PolarBurst_OffXOrBounds(a5)
    move.w  PolarBurst_OffXOrBounds(a5), PolarBurst_OffYOrBounds(a5)
    move.l  #AppearanceScript_BurstPal3, d3
    btst  #0x0, d1
    beq.w  PolarFormation_RingBurst_EmitDiagonalBurstMembers
    bclr  #0x0, d0
    bclr  #0x0, d1
    jsr  FindFreeRecord_D400.l
    bne.w  PolarFormation_RingBurst_ReturnAfterBurstStep
    move.w  #ObjectSelector_RenderOverrideScriptAppearance, recType(a0)
    move.l  d3, PolarBurstApp_Script(a0)
    move.w  #RecControl_RenderEnabled, PolarBurstApp_Render(a0)
    move.w  recScreenX(a5), recScreenX(a0)
    move.w  recScreenY(a5), d6
    add.w  d1, d6
    move.w  d6, recScreenY(a0)
    jsr  FindFreeRecord_D400.l
    bne.w  PolarFormation_RingBurst_ReturnAfterBurstStep
    move.w  #ObjectSelector_RenderOverrideScriptAppearance, recType(a0)
    move.l  d3, PolarBurstApp_Script(a0)
    move.w  #RecControl_RenderEnabled, PolarBurstApp_Render(a0)
    move.w  recScreenY(a5), recScreenY(a0)
    move.w  recScreenX(a5), d6
    add.w  d1, d6
    move.w  d6, recScreenX(a0)
    jsr  FindFreeRecord_D400.l
    bne.opt  PolarFormation_RingBurst_ReturnAfterBurstStep
    move.w  #ObjectSelector_RenderOverrideScriptAppearance, recType(a0)
    move.l  d3, PolarBurstApp_Script(a0)
    move.w  #RecControl_RenderEnabled, PolarBurstApp_Render(a0)
    move.w  recScreenX(a5), recScreenX(a0)
    move.w  recScreenY(a5), d6
    sub.w  d1, d6
    move.w  d6, recScreenY(a0)
    jsr  FindFreeRecord_D400.l
    bne.opt  PolarFormation_RingBurst_ReturnAfterBurstStep
    move.w  #ObjectSelector_RenderOverrideScriptAppearance, recType(a0)
    move.l  d3, PolarBurstApp_Script(a0)
    move.w  #RecControl_RenderEnabled, PolarBurstApp_Render(a0)
    move.w  recScreenY(a5), recScreenY(a0)
    move.w  recScreenX(a5), d6
    sub.w  d1, d6
    move.w  d6, recScreenX(a0)
    rts
PolarFormation_RingBurst_EmitDiagonalBurstMembers:
    bsr.opt  PolarFormation_RingBurst_EmitAppearanceRecordAtOffset
    eori.w  #0xFFFF, d1
    addq.w  #0x1, d1
    bsr.opt  PolarFormation_RingBurst_EmitAppearanceRecordAtOffset
    eori.w  #0xFFFF, d2
    addq.w  #0x1, d2
    bsr.opt  PolarFormation_RingBurst_EmitAppearanceRecordAtOffset
    eori.w  #0xFFFF, d1
    addq.w  #0x1, d2
    bsr.opt  PolarFormation_RingBurst_EmitAppearanceRecordAtOffset
PolarFormation_RingBurst_ReturnAfterBurstStep:
    rts

PolarFormation_RingBurst_BurstOffsetPatternAnchor:
PolarFormation_RingBurst_BurstOffsetPattern:
    .2byte  0x0020,0x0021,0x0010
PolarFormation_RingBurst_BurstCollisionBoundsTable:
    .2byte  0xDC24,0xE020,0xE818

PolarFormation_RingBurst_EmitAppearanceRecordAtOffset:
    jsr  FindFreeRecord_D400.l
    bne.opt  PolarFormation_RingBurst_EmitAppearanceRecordAtOffset_Return
    move.w  #ObjectSelector_RenderOverrideScriptAppearance, recType(a0)
    move.l  d3, PolarBurstApp_Script(a0)
    move.w  #RecControl_RenderEnabled, PolarBurstApp_Render(a0)
    move.w  recScreenX(a5), d6
    add.w  d1, d6
    move.w  d6, recScreenX(a0)
    move.w  recScreenY(a5), d6
    add.w  d2, d6
    move.w  d6, recScreenY(a0)
PolarFormation_RingBurst_EmitAppearanceRecordAtOffset_Return:
    rts
    move.w  SceneFrameCounter.w, d0
    asl.w  #0x3, d0
    andi.l  #0x18, d0
    adda.l  d0, a0
    bra.opt  PolarFormation_RingBurst_ApplyAnimationFrameFromTable
    move.w  SceneFrameCounter.w, d0
    asl.w  #0x3, d0
    andi.l  #0x38, d0
    adda.l  d0, a0
    bra.w  PolarFormation_RingBurst_ApplyAnimationFrameFromTable
PolarFormation_RingBurst_ApplyAnimationFrameFromTable:
    move.w  (a0)+, d0
    move.w  (a0)+, recTileAttributes(a5)
    move.w  (a0)+, recSingleSpriteSizeAndLink(a5)
    move.w  (a0)+, recSingleSpriteXOffset(a5)
    rts

/*
 * Seven Force's difficulty/random-count constructor links it by a WORD at +$58 to one of the
 * fixed angle-follow records (not the ring controller). $00 initialises, $04
 * follows the linked record and arms collision with cue $C3, $08 checks bounds,
 * $0C runs a short exit timer and retires.
 * @input A5.l record, selector $0238, phase $00..$0C in steps of 4; word link to a fixed record in +$58
 * @trash A0 A1 A2 D0 D1 D2
 * @effect own position, motion, collision and animation fields; queues cue $C3; leaving bounds clears collision before the exit
 * @evidence Observed
 */
PolarFormation_LinkedFollower_DispatchEntry:
PolarFormation_LinkedFollower_Dispatch:
    movea.w  PolarFollow_Phase(a5), a0
    movea.l  .LGasPcTarget_028D96(pc, a0.w), a0
    jmp  (a0)

.LGasPcTarget_028D96:

PolarFormation_LinkedFollower_LifecyclePhaseTableAnchor:
PolarFormation_LinkedFollower_LifecyclePhaseDispatchTable:
    .4byte  PolarFormation_LinkedFollower_InitializeLinkedAppearance
    .4byte  PolarFormation_LinkedFollower_FollowLinkedRecord
    .4byte  PolarFormation_LinkedFollower_CheckBoundsAndAnimate
    .4byte  PolarFormation_LinkedFollower_CountDownToRetirement

PolarFormation_LinkedFollower_InitializePhase:
PolarFormation_LinkedFollower_InitializeLinkedAppearance:
    addq.w  #PolarFollow_StepInitFol, PolarFollow_Phase(a5)
    move.b  #CollisionMembership_None, recCollisionMembership(a5)
    move.l  #RecBounds(-2, 2, -2, 2), recSecondaryBoundsLocalTop(a5)
    move.w  #0x8, recDamage(a5)
    move.w  #RecControl_RenderMoving, recRenderState(a5)
    move.l  #AppearanceScript_PulseFlareLoop, PolarFollow_AnimScript(a5)
    move.w  #0x0, PolarFollow_AnimTimer(a5)
    move.w  #0x80, PolarFollow_ExitTimer(a5)
    move.b  #0x0, recRenderPriorityBucket(a5)
    rts

PolarFormation_LinkedFollower_FollowLinkedRecordPhase:
PolarFormation_LinkedFollower_FollowLinkedRecord:
    btst  #SceneFrame_ParityBit, SceneFrameCounter_LowByte.w
    bne.opt  PolarFormation_LinkedFollower_SelectAlternatePriority
    move.b  #0x0, recRenderPriorityBucket(a5)
    bra.opt  PolarFormation_LinkedFollower_CopyLinkedPosition
PolarFormation_LinkedFollower_SelectAlternatePriority:
    move.b  #0x70, recRenderPriorityBucket(a5)
PolarFormation_LinkedFollower_CopyLinkedPosition:
    movea.w  PolarFormation_LinkedFollower_LinkedRecordPointer(a5), a0
    move.w  recScreenX(a0), recScreenX(a5)
    move.w  recScreenY(a0), recScreenY(a5)
    subq.w  #0x1, PolarFollow_ExitTimer(a5)
    bpl.opt  PolarFormation_LinkedFollower_StepLinkedAppearanceAnimation
    addq.w  #PolarFollow_StepFolBnd, PolarFollow_Phase(a5)
    move.b  #(1<<CollisionList3Bit), recCollisionMembership(a5)
    bsr.opt  PolarFormation_LinkedFollower_SetMotionFromLinkedAngle
    move.b  #0xC3, d0
    jsr  SoundCommandQueue_Enqueue.l
PolarFormation_LinkedFollower_StepLinkedAppearanceAnimation:
    jmp  AppearanceScript_StepLooping.l

PolarFormation_LinkedFollower_BoundsCheckPhase:
PolarFormation_LinkedFollower_CheckBoundsAndAnimate:
    cmpi.w  #0xC0, recScreenX(a5)
    bmi.opt  PolarFormation_LinkedFollower_EnterTimedExit
    cmpi.w  #0x180, recScreenX(a5)
    bpl.opt  PolarFormation_LinkedFollower_EnterTimedExit
    cmpi.w  #0xA0, recScreenY(a5)
    bmi.opt  PolarFormation_LinkedFollower_Retire
    cmpi.w  #0x170, recScreenY(a5)
    bpl.opt  PolarFormation_LinkedFollower_Retire
    jmp  AppearanceScript_StepLooping.l

PolarFormation_LinkedFollower_RetirementCountdownPhase:
PolarFormation_LinkedFollower_CountDownToRetirement:
    subq.w  #0x1, PolarFollow_ExitTimer(a5)
    bpl.opt  PolarFormation_LinkedFollower_StepExitAppearance
PolarFormation_LinkedFollower_Retire:
    move.w  #RecControl_Retire, recRenderState(a5)
    rts
PolarFormation_LinkedFollower_StepExitAppearance:
    jmp  AppearanceScript_StepLooping.l

PolarFormation_LinkedFollower_SetMotionFromLinkedAngle:
    movea.w  PolarFormation_LinkedFollower_LinkedRecordPointer(a5), a0
    move.w  AngleFollowRecord_AnglePhase(a0), d0
    add.w  (FixedRecordC980+0x56).w, d0
    add.w  AngleFollowRecord_MappingPhaseOffset(a0), d0
    subi.w  #0x60, d0
    andi.w  #TrigWave_OffsetMask, d0
    movea.l  #SineTable, a1
    movea.l  #CosineTable, a2
    move.w  (a1, d0.w), d1
    move.w  (a2, d0.w), d2
    ext.l  d1
    ext.l  d2
    asl.l  #0x4, d1
    asl.l  #0x4, d2
    move.l  d1, recMotionY(a5)
    move.l  d2, recMotionX(a5)
    rts

PolarFormation_LinkedFollower_EnterTimedExit:
    addq.w  #PolarFollow_StepBndRet, PolarFollow_Phase(a5)
    move.l  #0x0, recMotionX(a5)
    move.l  #0x0, recMotionY(a5)
    move.w  #0x10, PolarFollow_ExitTimer(a5)
    move.b  #CollisionMembership_None, recCollisionMembership(a5)
    rts
