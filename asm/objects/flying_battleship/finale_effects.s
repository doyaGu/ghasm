/* MODULE OWNERSHIP */
/* @module flying_battleship_finale_effects $03F564 $03F774 */
/* @region m68k_code flying_battleship_finale_effects $03F564 $03F774 */
/* @external AppearanceScript_BurstPal0Flicker $0563EE */
/* @external FindFreeRecord_D400 $055FC0 */
/* @external ScriptedAppearance_Update $0561F4 */
/* @external PackedSpriteFrame_FlyingBattleshipFinaleEffects_01 $0E0930 */
/* @external SineTable $02977C */
/* @external CosineTable $0297FC */
/* END MODULE OWNERSHIP */
/*
 * Flying Battleship finale effects: two scene-motion records created by the
 * finale controller, and two Orange boss radial records created in its battle
 * and defeat phases. The radial pair shares trajectory setup/integration, but
 * each owns its appearance and retirement policy. Their update entries take
 * A5 as the current $60-byte object record; the object engine retires records
 * after they set RecControl_RetireBit.
 * Birth is partial: the caller installs the drift display, copies the flicker
 * pose, or writes only the radial selector. Phase zero initializes the latter
 * three; retained nonzero phases continue their old state. Radial motion is
 * integrated by the next eligible gameplay motion pass, before record updates.
 */

    .section .rom.flying_battleship_finale_effects,"ax",@progbits

    .global SceneHorizontalDriftRecord_Update
    .global SceneMotionFlickerRecord_Update
    .global OrangeBossDefeatRadialProjectile_Update
    .global OrangeBossBattleRadialProjectile_Update
    .global OrangeBossBattleRadialProjectile_SpawnEvery16Frames
    .global OrangeBossDefeatRadialProjectile_SpawnWithTwoPlayerRateLimit
    .global SceneRelativeRecord_SetYFromPlaneBOffsetD0

    .extern AppearanceScript_BurstPal0Flicker
    .extern FindFreeRecord_D400
    .extern ScriptedAppearance_Update
    .extern PackedSpriteFrame_FlyingBattleshipFinaleEffects_01
    .extern SineTable
    .extern CosineTable

    .include "../../gnu/game_ram.inc"
    .include "../../gnu/objects/record_fields.inc"
    .include "../../gnu/objects/render_fields.inc"
    .include "../../gnu/objects/selectors.inc"
    .include "../../gnu/objects/flying_battleship_fields.inc"

    .equ SceneMotionFlickerRecord_InitializationPhase, 0x04
    .equ SceneMotionFlickerRecord_Lifetime, 0x48
    .equ RadialProjectile_InitializationPhase, 0x04
    .equ RadialProjectile_DecelerationUnitY, 0x50
    .equ RadialProjectile_DecelerationUnitX, 0x52
    .equ OrangeBossBattleRadialProjectile_Lifetime, 0x48
    .include "../../gnu/objects/appearance_record_fields.inc"
    .include "../../gnu/hardware/vdp.inc"

/*
 * The caller installs the packed projection display and retains its short link.
 * @input A5.l selector $028C record with caller-owned display/motion
 * @trash D0
 * @effect when CMP.W X-$90 leaves N set and frame & $3F is zero, add one to
 *         integer X only. No local retirement, allocation or hardware writes.
 * @note Other GP/stack preserved; CCR not a result. Test N, not N xor V.
 */
SceneHorizontalDriftRecord_Update:
    cmpi.w  #0x90, recScreenX(a5)
    bpl.opt  SceneHorizontalDriftRecord_HorizontalMove_Return
    move.w  SceneFrameCounter.w, d0
    andi.w  #0x3f, d0
    bne.opt  SceneHorizontalDriftRecord_HorizontalMove_Return
    addq.w  #0x1, recScreenX(a5)
SceneHorizontalDriftRecord_HorizontalMove_Return:
    rts
/* No static root reaches this reverse-drift entry; do not infer a live mode. */
SceneHorizontalDriftRecord_UnrootedReverseStep:
    move.w  SceneFrameCounter.w, d0
    andi.w  #0x3f, d0
    bne.opt  SceneHorizontalDriftRecord_HorizontalMove_Return
    subq.w  #0x1, recScreenX(a5)
    rts
/*
 * Packed afterimage of the caller's pose; tile memory remains shared with A800.
 * @input A5.l selector $0288 record, phase zero or retained nonzero phase
 * @trash D0
 * @effect zero projection mode retires immediately. Phase zero installs packed
 *         frame/priority and seed 7, then decrements in this same call. Counts
 *         6..0 select visibility and add full scene delta XY; negative retires.
 *         Hidden calls still move. No allocation, queue or hardware writes.
 * @note GP other than D0/stack preserved; CCR not a result. Tile attributes,
 *       XY fractions, motion and contact fields survive initialization.
 */
SceneMotionFlickerRecord_Update:
    move.w  FlyingBattleshipFinale_ProjectionMode.w, d0
    beq.opt  SceneMotionFlickerRecord_RetireAfterLifetime
    move.w  SceneMotionFlickerRecord_InitializationPhase(a5), d0
    bne.opt  SceneMotionFlickerRecord_UpdateActiveLifetimeAndMotion
    addq.w  #0x1, SceneMotionFlickerRecord_InitializationPhase(a5)
    move.b  #0x80, recRenderPriorityBucket(a5)
    move.w  #0x7, SceneMotionFlickerRecord_Lifetime(a5)
    move.w  #RecControl_RenderPacked, recRenderState(a5)
    move.l  #PackedSpriteFrame_FlyingBattleshipFinaleEffects_01, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
SceneMotionFlickerRecord_UpdateActiveLifetimeAndMotion:
    subq.w  #0x1, SceneMotionFlickerRecord_Lifetime(a5)
    bmi.opt  SceneMotionFlickerRecord_RetireAfterLifetime
    bsr.opt  SceneMotionFlickerRecord_UpdateInterlacedVisibility
    move.l  FlyingBattleshipFinale_SceneDeltaX.w, d0
    add.l  d0, recScreenX(a5)
    move.l  FlyingBattleshipFinale_SceneDeltaY.w, d0
    add.l  d0, recScreenY(a5)
    rts
SceneMotionFlickerRecord_RetireAfterLifetime:
    move.w  #RecControl_Retire, recRenderState(a5)
    rts
/*
 * Alternate the object's display-enable word by frame parity and object-slot
 * bit 5, producing an interlaced flicker across adjacent $60-byte records.
 * Visible iff record address bit 5 equals frame parity. Hide writes the whole
 * render word to zero; this is visibility suppression, not record retirement.
 */
SceneMotionFlickerRecord_UpdateInterlacedVisibility:
    move.w  a5, d0
    btst  #0x5, d0
    bne.opt  SceneMotionFlickerRecord_InterlacedVisibility_CheckOddSlotPhase
    btst  #SceneFrame_ParityBit, SceneFrameCounter_LowByte.w
    bne.opt  SceneMotionFlickerRecord_InterlacedVisibility_Hide
SceneMotionFlickerRecord_InterlacedVisibility_Show:
    move.w  #RecControl_RenderPacked, recRenderState(a5)
    rts
SceneMotionFlickerRecord_InterlacedVisibility_CheckOddSlotPhase:
    btst  #SceneFrame_ParityBit, SceneFrameCounter_LowByte.w
    bne.opt  SceneMotionFlickerRecord_InterlacedVisibility_Show
SceneMotionFlickerRecord_InterlacedVisibility_Hide:
    move.w  #RecControl_Hidden, recRenderState(a5)
    rts
/*
 * Allocate selector $0294 once every sixteen frames.
 * @trash D0 A0
 * @effect may allocate one D400-pool record; success writes ONLY selector.
 *         Failed/cadence-skipped calls publish nothing; no hardware/queue writes.
 * @note No A5 input or public CCR result; other GP/stack preserved. The child
 *       owns initialization; this emitter does not clear phase or payload.
 * @evidence Confirmed
 */
OrangeBossBattleRadialProjectile_SpawnEvery16Frames:
    move.w  SceneFrameCounter.w, d0
    andi.w  #0xf, d0
    bne.opt  OrangeBossBattleRadialProjectile_Spawn_ReturnWithoutAllocation
    jsr  FindFreeRecord_D400.l
    bne.opt  OrangeBossBattleRadialProjectile_Spawn_ReturnWithoutAllocation
    move.w  #ObjectSelector_OrangeBossBattleRadialProjectile, recType(a0)
OrangeBossBattleRadialProjectile_Spawn_ReturnWithoutAllocation:
    rts
/*
 * Allocate selector $0298 every call unless active-player mask is exactly 3;
 * in that case skip even frames. Mask zero also attempts allocation.
 * @trash D0 A0
 * @effect success writes ONLY selector; full pool/parity skip publishes nothing.
 *         No sound, queue, hardware or source-record writes.
 * @note No A5 input or public CCR result; other GP/stack preserved. Child phase
 *       and payload are retained, including a previously nonzero phase.
 * @evidence Confirmed
 */
OrangeBossDefeatRadialProjectile_SpawnWithTwoPlayerRateLimit:
    cmpi.b  #ActivePlayerBothMask, ActivePlayerMask.w
    bne.opt  OrangeBossDefeatRadialProjectile_Spawn_AllocateOnThisFrame
    btst  #SceneFrame_ParityBit, SceneFrameCounter_LowByte.w
    bne.opt  OrangeBossDefeatRadialProjectile_Spawn_AllocateOnThisFrame
    rts
OrangeBossDefeatRadialProjectile_Spawn_AllocateOnThisFrame:
    jsr  FindFreeRecord_D400.l
    bne.opt  OrangeBossDefeatRadialProjectile_Spawn_ReturnWithoutAllocation
    move.w  #ObjectSelector_OrangeBossDefeatRadialProjectile, recType(a0)
OrangeBossDefeatRadialProjectile_Spawn_ReturnWithoutAllocation:
    rts
/*
 * Orange defeat particle: phase-zero radius samples fixed A800 +$50, even
 * though the parent may have advanced its restore progress after allocation.
 * @input A5.l selector $0298 record with zero or valid appearance phase
 * @trash A0 A1 D0 D1 D2 D3 D4 D7
 * @effect phase zero seeds integer XY/full velocity/unit vectors and installs
 *         the appearance script (which advances phase), then overrides $8D00
 *         with $8C00. Active calls change velocity, then step/retire appearance.
 *         No local XY integration, allocation, queue or hardware writes.
 * @note Other GP/stack preserved; CCR not a result. Fractions/contact survive.
 *       No cull or camera-linked bit; the next motion pass applies XY velocity.
 */
OrangeBossDefeatRadialProjectile_Update:
    move.w  RadialProjectile_InitializationPhase(a5), d0
    bne.opt  OrangeBossDefeatRadialProjectile_UpdateActive
    move.w  FlyingBattleshipFinale_RadialBirthRadius.w, d7
    bsr.opt  RadialProjectile_InitializeRandomDirectionAndPlacement
    move.l  #AppearanceScript_BurstPal0Flicker, AppearanceRecord_ScriptCursor(a5)
    jsr  ScriptedAppearance_Update.l
    move.w  #RecControl_RenderMoving, recRenderState(a5)
    rts
OrangeBossDefeatRadialProjectile_UpdateActive:
    bsr.w  RadialProjectile_ApplyDecelerationAndSceneMotionCompensation
    jmp  ScriptedAppearance_Update.l
/*
 * @input A5.l selector $0294 record, zero or retained nonzero phase
 * @trash A0 A1 D0 D1 D2 D3 D4 D7
 * @effect phase zero installs one-tile motion-enabled display, phase 1, seed
 *         32 and radius $B0 trajectory; no same-call decrement/deceleration.
 *         Subsequent counts 31..0 adjust velocity; the 33rd active call retires.
 *         No local XY integration, allocation, queue or hardware writes.
 * @note Other GP/stack preserved; CCR not a result. Priority, XY fractions,
 *       contact fields and unrelated payload survive initialization.
 */
OrangeBossBattleRadialProjectile_Update:
    move.w  RadialProjectile_InitializationPhase(a5), d0
    bne.opt  OrangeBossBattleRadialProjectile_UpdateLifetime
    addq.w  #0x1, RadialProjectile_InitializationPhase(a5)
    move.w  #RecControl_RenderMoving, recRenderState(a5)
    move.w  #0x7FD|VDP_TilePriority|VDP_TilePalette3, recTileAttributes(a5)
    move.w  #0x0, recMappingFrame(a5)
    move.w  #SingleSprite_Center8x8, recSingleSpriteOffsets(a5)
    move.w  #0x20, OrangeBossBattleRadialProjectile_Lifetime(a5)
    move.w  #0xb0, d7
    bsr.opt  RadialProjectile_InitializeRandomDirectionAndPlacement
    rts
OrangeBossBattleRadialProjectile_UpdateLifetime:
    subq.w  #0x1, OrangeBossBattleRadialProjectile_Lifetime(a5)
    bpl.opt  RadialProjectile_ApplyDecelerationAndSceneMotionCompensation
    move.w  #RecControl_Retire, recRenderState(a5)
    rts
/*
 * Choose one of the 32 random trig-table directions, retain its unit vector,
 * derive 16.16 velocity (signed Q14 unit << 5), and place integer XY using
 * (~unit * signed D7.w) >> 14 around (X=$120+scene X,Y=$100-scene Y).
 * Bitwise complement is -unit-1, not exact negation. RandomState is sampled
 * without advancing the RNG; XY fractions and unrelated record fields survive.
 */
RadialProjectile_InitializeRandomDirectionAndPlacement:
    movea.l  #SineTable, a0
    movea.l  #CosineTable, a1
    move.w  RandomState.w, d0
    andi.w  #0x1f0, d0
    move.w  (a0, d0.w), d1
    move.w  (a1, d0.w), d2
    move.w  d1, RadialProjectile_DecelerationUnitY(a5)
    move.w  d2, RadialProjectile_DecelerationUnitX(a5)
    move.w  d1, d3
    move.w  d2, d4
    ext.l  d1
    ext.l  d2
    asl.l  #0x5, d1
    asl.l  #0x5, d2
    move.l  d1, recMotionY(a5)
    move.l  d2, recMotionX(a5)
    eori.w  #0xffff, d3
    eori.w  #0xffff, d4
    muls.w  d7, d3
    muls.w  d7, d4
    asl.l  #0x2, d3
    asl.l  #0x2, d4
    swap  d3
    swap  d4
    addi.w  #0x100, d3
    addi.w  #0x120, d4
    sub.w  FlyingBattleshipFinale_SceneOffsetY.w, d3
    add.w  FlyingBattleshipFinale_SceneOffsetX.w, d4
    move.w  d3, recScreenY(a5)
    move.w  d4, recScreenX(a5)
    rts
/*
 * Reduce the radial velocity by the saved unit vector, then compensate for
 * arithmetic one eighth of the current scene delta XY. This changes velocity
 * only; the next eligible gameplay motion pass integrates XY. No sign clamp stops the
 * velocity reversing after 32 decelerations. Caller owns lifetime/retirement.
 */
RadialProjectile_ApplyDecelerationAndSceneMotionCompensation:
    move.w  RadialProjectile_DecelerationUnitY(a5), d0
    move.w  RadialProjectile_DecelerationUnitX(a5), d1
    ext.l  d0
    ext.l  d1
    sub.l  d0, recMotionY(a5)
    sub.l  d1, recMotionX(a5)
    move.l  FlyingBattleshipFinale_SceneDeltaX.w, d0
    move.l  FlyingBattleshipFinale_SceneDeltaY.w, d1
    asr.l  #0x3, d0
    asr.l  #0x3, d1
    sub.l  d0, recMotionX(a5)
    sub.l  d1, recMotionY(a5)
    rts

/*
 * @input A5.l record
 * @input D0.w caller's Plane B Y offset
 * @output D0.w offset + $348 - Plane B Y (WORD wrap)
 * @trash D1
 * @effect store only the result's integer Y word, retaining fraction/motion
 * @note D0/D1 high words and other GP preserved; no public CCR result or
 *       allocation/queue/hardware writes. Shared with Smash's finale phases.
 */
SceneRelativeRecord_SetYFromPlaneBOffsetD0:
    bsr.opt  SceneRelativeRecord_CalculateScreenYFromPlaneBOffsetD0
    move.w  d0, recScreenY(a5)
    rts
SceneRelativeRecord_CalculateScreenYFromPlaneBOffsetD0:
    move.w  #0x348, d1
    sub.w  SceneCamera_PlaneB_Y.w, d1
    add.w  d1, d0
    rts
