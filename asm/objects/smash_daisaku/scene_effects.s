/* MODULE OWNERSHIP */
/* @module smash_daisaku_scene_effects $031292 $031488 */
/* @region m68k_code SmashDaisaku_EncounterInitializer_Update $031292 $0312BC */
/* @region m68k_code SmashDaisaku_FallingSetPiece_Update $0312BC $031308 */
/* @region structured_data SmashDaisaku_FallingSetPiece_FallSpeedBySetting $031308 $031310 */
/* @region m68k_code SmashDaisaku_FallingSetPiece_Fall $031310 $031356 */
/* @region m68k_code SmashDaisaku_ArcEscort_Update $031356 $031422 */
/* @region m68k_code SmashDaisaku_TargetedArcEscort_Update $031422 $031460 */
/* @region m68k_code SmashDaisaku_UnreferencedAppearanceJump $031460 $031466 */
/* @region structured_data SmashDaisaku_TargetedArcEscort_AccelerationBySetting $031466 $03146E */
/* @region m68k_code SharedCombat_LoadVisibilityDuration $03146E $031480 */
/* @region structured_data SharedCombat_VisibilityDurationByDifficulty $031480 $031488 */
/* @external AppearanceScript_SmashDaisakuArcTrail $0567C2 */
/* @external DeltaToNearerPlayer $029F7A */
/* @external FindFreeRecord_D400 $055FC0 */
/* @external SharedAlternatingWeaponAppearance_Update $03CD80 */
/* @external SmashDaisaku_Return $02FBBE */
/* @external SmashDaisaku_InitializeCombatRecord $02FB18 */
/* @external SineTable $02977C */
/* END MODULE OWNERSHIP */
/*
 * Smash Daisaku's scripted encounter pieces: the placed one-shot initializer,
 * falling piece, and two arc escorts. Their setting-indexed speed, acceleration,
 * and visibility-duration tables stay beside the handlers. Ordinary records
 * render resident single sprites; no graphics upload or sound is queued here.
 * Motion/culling/retirement belongs to the gameplay frame and pool scheduler.
 * D400 children use local bounds/script teardown, not the boss's auxiliary clear.
 * The appearance/aim helpers remain external. The jump at 031460 is unrooted.
 */

    .section .rom.smash_daisaku_scene_effects,"ax",@progbits

    .global SmashDaisaku_EncounterInitializer_Update
    .global SmashDaisaku_FallingSetPiece_Update
    .global SmashDaisaku_ArcEscort_Update
    .global SmashDaisaku_TargetedArcEscort_Update
    .global SharedCombat_LoadVisibilityDuration
    .global SharedCombat_VisibilityDurationByDifficulty

    .extern AppearanceScript_SmashDaisakuArcTrail
    .extern DeltaToNearerPlayer
    .extern FindFreeRecord_D400
    .extern SharedAlternatingWeaponAppearance_Update
    .extern SmashDaisaku_Return
    .extern SmashDaisaku_InitializeCombatRecord
    .extern SineTable

    .include "../../gnu/game_ram.inc"
    .include "../../gnu/objects/record_fields.inc"
    .include "../../gnu/objects/selectors.inc"
    .include "../../gnu/objects/smash_daisaku_fields.inc"
    .include "../../gnu/objects/render_fields.inc"
#include "../../gnu/objects/collision_fields.inc"
    .include "../../gnu/objects/appearance_record_fields.inc"
    .include "../../gnu/hardware/vdp.inc"
    .include "../../gnu/trig_wave.inc"

/*
 * The placed $0388 record is a one-shot encounter initializer.  It installs
 * selector $0380 in the fixed auxiliary record, clears the record-local display
 * phase and the separate global combat phase, runs the combat initializer with
 * A5 temporarily pointing at that fixed record, then leaves itself retired.
 * @input A5.l placed initializer record; A800 with cached extension available
 * @trash A0
 * @effect installs A800 selector/display phase plus normal partial constructor,
 *         replaces this record's render state with retire request $1000
 * @note A5 and other GP preserved, X unchanged, NZVC=$4 on return.
 *       No allocation, queue or hardware writes; unlisted A800 fields survive.
 */
SmashDaisaku_EncounterInitializer_Update:
    movea.w  #AuxiliaryObjectRecord, a0
    move.w  #ObjectSelector_SmashDaisaku, recType(a0)
    move.w  #0x0, SmashDaisaku_DisplayRecordPhase(a0)
    move.w  #0x0, SmashDaisaku_LifecyclePhase.w
    move.w  #RecControl_Retire, recRenderState(a5)
    movem.l  a5, -(a7)
    movea.w  a0, a5
    jsr  SmashDaisaku_InitializeCombatRecord(pc)
    movem.l  (a7)+, a5
    rts

/*
 * The combat controller creates selector $0384. State $00 stamps the
 * record; any nonzero local state instead runs the gravity/conversion path.
 * Single tile $6A0 (2x2) uses the common VRAM $D180 run; no local upload.
 * @input A5.l ordinary record; DifficultySetting even offset 0..6; PRNG high word
 * @trash A0 D0
 * @effect state zero installs single sprite/collision and Y velocity whose
 *         integer part is difficulty-selected and fraction is PRNG high word;
 *         active state applies gravity and may retype in place to $0354
 * @note X motion/XY fractions/unlisted fields survive. No RNG advance, sound,
 *       allocation or hardware writes; other GP preserved, CCR internal.
 */
SmashDaisaku_FallingSetPiece_Update:
    tst.w  SmashDaisaku_FallingSetPiece_LifecyclePhase(a5)
    bne.opt  SmashDaisaku_FallingSetPiece_Fall
    addq.w  #0x4, SmashDaisaku_FallingSetPiece_LifecyclePhase(a5)
    move.w  #RecControl_RenderMoving, recRenderState(a5)
    move.b  #(1<<CollisionList2Bit), recCollisionMembership(a5)
    move.l  #RecBounds(-4, 4, -4, 4), recPrimaryBoundsLocalTop(a5)
    move.w  #0x6A0|VDP_TilePalette3, recTileAttributes(a5)
    move.w  #SingleSprite_Size16x16, recSingleSpriteSizeAndLink(a5)
    move.w  #SingleSprite_Center16x16, recSingleSpriteOffsets(a5)
    movea.l  #SmashDaisaku_FallingSetPiece_FallSpeedBySetting, a0
    move.w  DifficultySetting.w, d0
    move.w  (a0, d0.w), d0
    swap  d0
    move.w  RandomState.w, d0
    move.l  d0, recMotionY(a5)
    rts

/*
 * Four signed integer velocity words, Easy/Normal/Hard/Expert: -5/-3/-6/-7.
 * The constructor appends the PRNG high word as their unsigned fraction.
 */
SmashDaisaku_FallingSetPiece_FallSpeedBySetting:
    .2byte  0xFFFB,0xFFFD,0xFFFA,0xFFF9

/*
 * Apply +0.125 gravity, then only nonnegative resulting Y motion can convert.
 * Flying (stage offset $08) reads fixed A800's target Y +$48: Y at or above
 * target+16 waits; 1..16 pixels below converts; a larger overshoot falls back
 * to fixed Y >=$144. Other stages use only that fixed floor. CMP/BPL uses N
 * alone, so these distance interpretations apply to bounded coordinates.
 * Conversion changes only selector/state. OrbitingImpactBurst installs its
 * own output on NEXT dispatch; no allocation, pinning or motion clear here.
 */
SmashDaisaku_FallingSetPiece_Fall:
    addi.l  #0x2000, recMotionY(a5)
    bmi.w  SmashDaisaku_Return
    cmpi.w  #0x8, StageSelectionOffset.w
    bne.opt  SmashDaisaku_FallingSetPiece_CheckFixedFloor
    move.w  SmashDaisaku_FallingSetPiece_TrackedTargetY.w, d0
    addi.w  #0x10, d0
    sub.w  recScreenY(a5), d0
    bpl.w  SmashDaisaku_Return
    cmpi.w  #0xfff0, d0
    bmi.opt  SmashDaisaku_FallingSetPiece_CheckFixedFloor
    bra.opt  SmashDaisaku_FallingSetPiece_RetypeToImpactBurst
SmashDaisaku_FallingSetPiece_CheckFixedFloor:
    cmpi.w  #0x144, recScreenY(a5)
    bmi.w  SmashDaisaku_Return
SmashDaisaku_FallingSetPiece_RetypeToImpactBurst:
    move.w  #ObjectSelector_OrbitingImpactBurst, recType(a5)
    clr.w  SmashDaisaku_FallingSetPiece_LifecyclePhase(a5)
    rts

/*
 * Combat phase $70 chooses $0390 or $0394 and passes signed phase step +$48.
 * Both carrier and trail are visible resident single sprites, not cached pieces.
 * Shared appearance selects tile $572/$57B (4x3), V-flip and priority 0/$B0.
 * Carrier/trail tiles use the common VRAM $9000/$B000 runs: the 4x3 frame
 * starting at $57B crosses their boundary. No local graphics upload.
 * @input A5.l ordinary escort; +$48.w signed even sine step from combat phase $70
 * @trash A0 D0
 * @effect state zero saves centre Y and stamps sprite/collision, then shared
 *         appearance; any nonzero state rides the arc, emits trails and animates
 * @note Local active X gate retires outside [$7C,$1C4); fractions and base
 *       motion survive. Other GP preserved; CCR internal, no hardware/sound.
 */
SmashDaisaku_ArcEscort_Update:
    tst.w  SmashDaisaku_ArcEscort_LifecyclePhase(a5)
    bne.opt  SmashDaisaku_ArcEscort_RideSineArc
/*
 * Shared installation for $0390 and $0394; no arc step or child this call.
 * @input A5.l phase-zero escort with integer spawn Y and motion already supplied
 * @trash A0 D0
 * @effect phase +4, render $8800, centre Y/phase and sprite/collision/appearance
 * @note Motion, XY fractions and unlisted fields survive; CCR internal.
 */
SmashDaisaku_ArcEscort_InitializeArc:
    addq.w  #0x4, SmashDaisaku_ArcEscort_LifecyclePhase(a5)
    move.w  #RecControl_RenderEnabled|RecControl_ApplyMotionX, recRenderState(a5)
    move.w  recScreenY(a5), SmashDaisaku_ArcEscort_ArcCenterY(a5)
    move.w  #SingleSprite_Size24x24, recSingleSpriteSizeAndLink(a5)
    move.w  #SingleSprite_Center24x24, recSingleSpriteOffsets(a5)
    move.w  #0x0, SmashDaisaku_ArcEscort_SinePhase(a5)
    movea.w  a5, a0
    bsr.opt  SmashDaisaku_ArcEscort_StampEscortRecord
    jmp  SharedAlternatingWeaponAppearance_Update.l

/*
 * Nonzero state: ride a sine arc around the Y this object was spawned at, kept
 * in $4A, with $56 as the phase and $48 as the per-frame phase step.  On
 * even scene frames stamp a scripted trail at its integer XY in the first
 * free D400..DE20 slot. Allocation does not clear phase, frame timer, fractions
 * or motion; all survive the partial constructor. The same trail-spawn
 * continuation is reached by selector $0394 after its target-directed
 * vertical-velocity adjustment.
 */
SmashDaisaku_ArcEscort_RideSineArc:
    cmpi.w  #0x7c, recScreenX(a5)
    bmi.opt  SmashDaisaku_ArcEscort_Retire
    cmpi.w  #0x1c4, recScreenX(a5)
    bpl.opt  SmashDaisaku_ArcEscort_Retire
    move.w  SmashDaisaku_ArcEscort_SinePhase(a5), d0
    add.w  SmashDaisaku_ArcEscort_SinePhaseStep(a5), d0
    andi.w  #TrigWave_OffsetMask, d0
    move.w  d0, SmashDaisaku_ArcEscort_SinePhase(a5)
    movea.l  #SineTable, a0
    move.w  (a0, d0.w), d0
    ext.l  d0
    asl.l  #0x8, d0
    swap  d0
    add.w  SmashDaisaku_ArcEscort_ArcCenterY(a5), d0
    move.w  d0, recScreenY(a5)
/*
 * Shared continuation from the arc and targeted-acceleration paths.
 * @input A5.l escort with current integer XY; scene frame parity
 * @trash A0 D0
 * @effect on even frames partially construct one $0100 trail if allocation
 *         succeeds, then animate the parent on every path
 * @note No child-slot clear; other GP preserved, CCR internal, no queues/hardware.
 */
SmashDaisaku_ArcEscort_TrySpawnEscortRecord:
    btst  #SceneFrame_ParityBit, SceneFrameCounter_LowByte.w
    bne.opt  SmashDaisaku_ArcEscort_ContinueSharedAnimation
    jsr  FindFreeRecord_D400.l
    bne.opt  SmashDaisaku_ArcEscort_ContinueSharedAnimation
    move.w  #ObjectSelector_ScriptedAppearance, recType(a0)
    move.l  #AppearanceScript_SmashDaisakuArcTrail, AppearanceRecord_ScriptCursor(a0)
    move.w  recScreenX(a5), recScreenX(a0)
    move.w  recScreenY(a5), recScreenY(a0)
    bsr.opt  SmashDaisaku_ArcEscort_StampEscortRecord
SmashDaisaku_ArcEscort_ContinueSharedAnimation:
    jmp  SharedAlternatingWeaponAppearance_Update.l
SmashDaisaku_ArcEscort_Retire:
    move.w  #RecControl_Retire, recRenderState(a5)
    rts

/*
 * The constructor uses this on the escort itself as well as its trail child.
 * @input A0.l ordinary record
 * @effect install collision membership $10, policy $20, secondary box and damage 7
 * @preserve D0 D1 D2 D3 D4 D5 D6 D7 A0 A1 A2 A3 A4 A5 A6
 * @note No lifetime field is written; seven is damage, not script duration.
 *       CCR internal; no allocation, queue or hardware writes.
 */
SmashDaisaku_ArcEscort_StampEscortRecord:
    move.b  #(1<<CollisionList3Bit), recCollisionMembership(a0)
    move.b  #CollisionPolicy_AttackTagMask, recCollisionPolicy(a0)
    move.l  #RecBounds(-4, 4, -4, 4), recSecondaryBoundsLocalTop(a0)
    move.w  #0x7, recDamage(a0)
    rts

/*
 * @input A5.l ordinary escort; DifficultySetting even offset 0..6; player records
 * @trash A0 A1 D0 D1 D2 D5
 * @effect state zero shares arc installation; active state enables XY motion/
 *         extended-bound culling, accelerates Y by sign of nearer-player delta,
 *         then attempts trail and shared appearance
 * @note No local arc/X gate. Equal-height/no-player delta zero accelerates down;
 *       velocity wraps without a cap. Other GP preserved; no hardware/sound.
 *       X/Y motion, fractions and unlisted fields survive installation.
 */
SmashDaisaku_TargetedArcEscort_Update:
    tst.w  SmashDaisaku_TargetedArcEscort_LifecyclePhase(a5)
    beq.w  SmashDaisaku_ArcEscort_InitializeArc
    move.w  #RecControl_RenderMovingCulled, recRenderState(a5)
    jsr  DeltaToNearerPlayer.l
    movea.l  #SmashDaisaku_TargetedArcEscort_AccelerationBySetting, a0
    move.w  DifficultySetting.w, d0
    move.w  (a0, d0.w), d0
    ext.l  d0
    tst.w  d5
    bpl.opt  SmashDaisaku_TargetedArcEscort_AddTargetVerticalAcceleration
    sub.l  d0, recMotionY(a5)
    bra.opt  SmashDaisaku_TargetedArcEscort_ContinueAfterTargetAcceleration
SmashDaisaku_TargetedArcEscort_AddTargetVerticalAcceleration:
    add.l  d0, recMotionY(a5)
    bra.w  SmashDaisaku_TargetedArcEscort_ContinueAfterTargetAcceleration
SmashDaisaku_TargetedArcEscort_ContinueAfterTargetAcceleration:
    bra.w  SmashDaisaku_ArcEscort_TrySpawnEscortRecord

/*
 * Original unconditional jump preserved after the branch to the shared
 * trail-spawn path. No source branch or registered entry reaches this address;
 * keep it as code without inventing a live control-flow purpose.
 */
SmashDaisaku_UnreferencedAppearanceJump:
    jmp  SharedAlternatingWeaponAppearance_Update.l

/*
 * Four words indexed by the difficulty setting DifficultySetting: the per-frame
 * 16.16 acceleration $0394 adds to or subtracts from vertical velocity:
 * $1000, $2000, $2800, and $3000 from Easy through Expert.
 */
SmashDaisaku_TargetedArcEscort_AccelerationBySetting:
    .2byte  0x1000,0x2000,0x2800,0x3000

/*
 * @input A5.l Smash Daisaku or formation-limb combatant record
 * @input DifficultySetting even offset 0..6
 * @trash A0 D0
 * @effect load the DifficultySetting-indexed visible duration into +$5A.w
 * @note callers consume +$5A as a visibility/activity countdown; the jump
 *       above is not a fallthrough into this public entry. Other GP preserved;
 *       final N/Z from duration, V=C=0/X retained; no queues/hardware writes.
 */
SharedCombat_LoadVisibilityDuration:
    movea.l  #SharedCombat_VisibilityDurationByDifficulty, a0
    move.w  DifficultySetting.w, d0
    move.w  (a0, d0.w), SharedCombat_VisibilityCountdown(a5)
    rts

/*
 * Four visibility durations shared by this loader and the Smash Daisaku
 * controller's direct table read: $40, $50, $58, $60 frames.
 */
SharedCombat_VisibilityDurationByDifficulty:
    .2byte  0x0040,0x0050,0x0058,0x0060
