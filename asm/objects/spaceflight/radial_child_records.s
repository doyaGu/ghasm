/* MODULE OWNERSHIP */
/* @module radial_child_records $04C610 $04C6A2 */
/* @region m68k_code radial_child_records $04C610 $04C6A2 */
/* @external RadialProjectile_SpawnEightShotRing $04C1A6 */
/* @external ArenaBounds_RetireOutside $04C3EA */
/* @external OrbitingInitializer_FullRecordAndAdvance $04C4A6 */
/* @external OrbitingInitializer_Record05 $04C52A */
/* @external SoundCommandQueue_Enqueue $003196 */
/* @external AppearanceScript_BurstPal3 $05663A */
/* @external ColorMazeBouncingOrb_TileAttributesByOrientation $0461CA */
/* END MODULE OWNERSHIP */
/*
 * Selectors $0454 and $0500 use one radial-child lifecycle. The $0500 variant
 * emits an eight-shot ring after its cooldown or on collision. Both variants
 * apply the same full descriptor, animate from Color Maze's tile/flip
 * table, then convert in place to the scripted defeat appearance. The same
 * conversion entry is also used by the angle/follow timed-release projectile
 * after a collision; it does not require a radial-child selector.
 */

    .section .rom.radial_child_records,"ax",@progbits

    .global RadialBurstChild_Update
    .global RadialChild_Update
    .global RadialChild_ConvertToDefeatEffect

    .extern RadialProjectile_SpawnEightShotRing
    .extern ArenaBounds_RetireOutside
    .extern OrbitingInitializer_FullRecordAndAdvance
    .extern OrbitingInitializer_Record05
    .extern SoundCommandQueue_Enqueue
    .extern AppearanceScript_BurstPal3
    .extern ColorMazeBouncingOrb_TileAttributesByOrientation

    .include "../../gnu/game_ram.inc"
    .include "../../gnu/objects/record_fields.inc"
    .include "../../gnu/objects/render_fields.inc"
    .include "../../gnu/objects/collision_fields.inc"
    .include "../../gnu/objects/selectors.inc"
    .include "../../gnu/objects/arena_orbit_fields.inc"

    .equ SharedRecord_AppearanceScript, 0x48
    .equ RadialChild_CollisionTriggeredBit, CollisionStatus_Damage3TargetBit
    .equ RadialChild_AnimationTable, ColorMazeBouncingOrb_TileAttributesByOrientation
    .equ RadialChild_DefeatSelector, ObjectSelector_ScriptedAppearance
    .equ RadialChild_DefeatAppearanceScript, AppearanceScript_BurstPal3
    .equ RadialChild_DefeatSoundCommand, 0xCA
    .equ RadialBurstChild_RingCooldownInitial, 0x30

/* @input A5.l current $0500 record; zero phase requires a scheduler-cleared slot
 * @effect initializes via common child entry or decrements the ring timer;
 *         expiry attempts up to eight D400 shots then converts this slot
 * @note seed 48 expires on the 49th active call; expiry precedes cull/collision
 *       and bypasses bounds that call. Full pool still consumes the parent.
 *       CCR depends on descriptor, animation or sound queue, not ring success.
 * @trash A0 A1 A2 D0 D1 D2 D4 D5 D6 D7
 * @preserve A5
 */
RadialBurstChild_Update:
RadialBurstChild_UpdateEntry:
    tst.w  RadialChild_LifecyclePhase(a5)
    beq.opt  RadialChild_Update
    subq.w  #0x1, RadialBurstChild_RingCooldownFrames(a5)
    bpl.opt  RadialChild_Update
RadialBurstChild_EmitEightShotRing:
    bsr.w  RadialProjectile_SpawnEightShotRing
    bra.opt  RadialChild_ConvertToDefeatEffect
/* @input A5.l current $0454 or $0500 object record
 * @effect bounds cull, staged initialization, animation, or in-place conversion
 * @note cull does not return early: phase zero's full descriptor overwrites
 *       $1000 with $8C00. Active phase keeps a cull mark through animation or
 *       conversion. Collision bit 4 converts; only selector $0500 adds a ring.
 *       Vitality is not a defeat gate. No local position integration/RNG advance.
 *       CCR is path-dependent. Position/fractions and unused collision fields
 *       survive birth; full velocity supplied by the orbit parent survives.
 * @trash A0 A1 A2 D0 D1 D2 D4 D5 D6 D7
 * @preserve A5
 */
RadialChild_Update:
RadialChild_UpdateEntry:
    bsr.w  ArenaBounds_RetireOutside
    tst.w  RadialChild_LifecyclePhase(a5)
    bne.opt  RadialChild_UpdateActivePhase
    move.w  #RadialBurstChild_RingCooldownInitial, RadialBurstChild_RingCooldownFrames(a5)
    movea.l  #OrbitingInitializer_Record05, a0
    bra.w  OrbitingInitializer_FullRecordAndAdvance
RadialChild_UpdateActivePhase:
    move.w  #SingleSprite_Size16x16, recSingleSpriteSizeAndLink(a5)
    move.w  #SingleSprite_Center16x16, recSingleSpriteOffsets(a5)
    btst  #RadialChild_CollisionTriggeredBit, recCollisionStatus(a5)
    beq.opt  RadialChild_Animate
    cmpi.w  #ObjectSelector_RadialBurstChild, recType(a5)
    beq.opt  RadialBurstChild_EmitEightShotRing
/* @input A5.l current object record, including angle/follow timed-release bodies
 * @effect converts this slot to scripted appearance $0100 and queues sound $CA
 * @note clears both full motion LONGs, phase and membership, but keeps render,
 *       positions/fractions, vitality, damage, policy and collision status.
 *       Deferred appearance uses the common 9000 preload; no allocation occurs.
 *       D0.l=$CA/NZVC=1000 if queued, zero/NZVC=0100 if queue full; X unchanged.
 * @trash D0
 * @preserve A0 A1 A2 A3 A4 A5 A6 D1 D2 D3 D4 D5 D6 D7
 */
RadialChild_ConvertToDefeatEffect:
    moveq  #0, d0
    move.w  #RadialChild_DefeatSelector, recType(a5)
    move.l  #RadialChild_DefeatAppearanceScript, SharedRecord_AppearanceScript(a5)
    move.l  d0, recMotionX(a5)
    move.l  d0, recMotionY(a5)
    move.w  d0, RadialChild_LifecyclePhase(a5)
    move.b  d0, recCollisionMembership(a5)
    move.b  #RadialChild_DefeatSoundCommand, d0
    jmp  SoundCommandQueue_Enqueue.l
RadialChild_Animate:
    /* Four flip variants of tile $546, 2x2, palette 2 with priority set.
     * Native initial descriptor is 3x3 tile $4B9; both fit the 9000 preload. */
    movea.l  #RadialChild_AnimationTable, a0
    move.w  SceneFrameCounter.w, d0
    asl.w  #0x1, d0
    andi.w  #0x6, d0
    move.w  (a0, d0.w), recTileAttributes(a5)
    rts
