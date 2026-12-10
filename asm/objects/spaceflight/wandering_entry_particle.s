/* MODULE OWNERSHIP */
/* @module wandering_entry_particle $04AD4E $04ADEE */
/* @region m68k_code wandering_entry_particle_update $04AD4E $04ADEE */
/* @external OrbitingInitializer_Record0E $04C5EA */
/* @external OrbitingInitializer_ApplyAndAdvance $04C4A8 */
/* END MODULE OWNERSHIP */
/*
 * $0520 scene-event particle: paused horizontal alternation and left-edge
 * retirement. Event $84 allocates a fixed-pool slot and supplies integer XY
 * only, retaining phase/fractions/motion/contact. It has no dependency on the
 * following arena pattern schedule; its artwork identity remains structural.
 */

    .section .rom.wandering_entry_particle,"ax",@progbits

    .global WanderingEntryParticle_Update

    .extern OrbitingInitializer_Record0E
    .extern OrbitingInitializer_ApplyAndAdvance

    .include "../../gnu/hardware/vdp.inc"
    .include "../../gnu/game_ram.inc"
    .include "../../gnu/objects/record_fields.inc"
    .include "../../gnu/objects/orbiting_initializer.inc"
    .include "../../gnu/objects/render_fields.inc"
    .include "../../gnu/objects/scene_projectile_fields.inc"

/* @input A5.l $0520 record from scene event $84, placed at X=$01C0
 * @effect phase $00 applies display-only initialization; later frames
 *         alternate half-pixel X steps and H-flip, separated by RNG-sampled
 *         pauses; pre-step X below $0080 retires, equality still runs
 * @note installs 2x2 tile $35D, palette 3, hardware priority cleared and bucket
 *       $BC, using the shared 6000 preload/later raw-blob tiles. Retains
 *       vitality, membership, bounds, damage, motion, fractions
 *       and status/policy. No vitality/collision gate or local Y movement.
 *       Startup returns without movement; first travel segment is 32 left
 *       steps. Underflow flips and moves once, then pauses 8..71 updates;
 *       pause expiry starts a further 32 steps. Samples RNG without advancing
 *       it. No allocation/queue/hardware writes. CCR depends on the path;
 *       active bit operations change only Z after full X arithmetic.
 * @trash A0 D0 D7
 * @preserve A5
 */
WanderingEntryParticle_Update:
    tst.w  WanderingEntryParticle_EntryPhase(a5)
    bne.opt  WanderingEntryParticle_UpdateActiveMovement
    movea.l  #OrbitingInitializer_Record0E, a0
    moveq  #OrbitingInitStage_DisplayOnly, d7
    bsr.w  OrbitingInitializer_ApplyAndAdvance
    move.w  #RecControl_RenderEnabled|RecControl_CameraLinked, recRenderState(a5)
    bclr  #VDP_TilePriorityHighByteBit, recTileAttributes(a5) /* clear hardware priority, high-byte bit */
    move.b  #0xbc, recRenderPriorityBucket(a5)
    clr.w  WanderingEntryParticle_PauseTimer(a5)
    clr.w  WanderingEntryParticle_TravelTimer(a5)
    clr.w  WanderingEntryParticle_MovingRight(a5)
    rts
WanderingEntryParticle_UpdateActiveMovement:
    cmpi.w  #0x80, recScreenX(a5)
    bpl.opt  WanderingEntryParticle_UpdatePauseAndTravel
    move.w  #RecControl_Retire, recRenderState(a5)
    rts
WanderingEntryParticle_UpdatePauseAndTravel:
    tst.w  WanderingEntryParticle_PauseTimer(a5)
    bmi.opt  WanderingEntryParticle_UpdateTravelTimer
    subq.w  #0x1, WanderingEntryParticle_PauseTimer(a5)
    bpl.opt  WanderingEntryParticle_ReturnDuringPause
    move.w  #0x20, WanderingEntryParticle_TravelTimer(a5)
WanderingEntryParticle_UpdateTravelTimer:
    subq.w  #0x1, WanderingEntryParticle_TravelTimer(a5)
    bpl.opt  WanderingEntryParticle_ApplyDirection
    move.w  RandomState.w, d0
    andi.w  #0x3f, d0
    addq.w  #0x8, d0
    move.w  d0, WanderingEntryParticle_PauseTimer(a5)
    eori.w  #0x1, WanderingEntryParticle_MovingRight(a5)
WanderingEntryParticle_ApplyDirection:
    tst.w  WanderingEntryParticle_MovingRight(a5)
    bne.opt  WanderingEntryParticle_MoveRightAndSetFlip
    subi.l  #0x8000, recScreenX(a5)
    bclr  #VDP_TileHFlipBit-8, recTileAttributes(a5)
    rts
WanderingEntryParticle_MoveRightAndSetFlip:
    addi.l  #0x8000, recScreenX(a5)
    bset  #VDP_TileHFlipBit-8, recTileAttributes(a5)
WanderingEntryParticle_ReturnDuringPause:
    rts
