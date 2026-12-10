/* MODULE OWNERSHIP */
/* @module rising_drop_and_variant_particle $0585DC $0586E4 */
/* @region m68k_code rising_drop_spawn_by_random_bits $0585DC $058612 */
/* @region structured_data rising_drop_selector_table $058612 $05861A */
/* @region m68k_code rising_drop_spawn_default_variant $05861A $05864E */
/* @region m68k_code rising_variant_particle_update $05864E $0586E4 */
/* @external FindFreeRecord_C800 $01ABAC */
/* @external RisingVariantParticle_DefaultFrame $0E0B52 */
/* @external RisingVariantParticle_Variant0FFrame $0E0B5E */
/* @external RisingVariantParticle_Variant14Frame $0E0B6A */
/* @external RisingVariantParticle_Variant28Frame $0E0B76 */
/* END MODULE OWNERSHIP */
/*
 * Shared C800-pool release helpers create a random weapon pickup or a
 * variant-$0068 falling-debris record. The debris handler later converts
 * that slot to $0568, which selects a direct packed frame and applies downward
 * acceleration to its initial rise. Births retain phase and X motion; the
 * rising effect has a private underflow lifetime, not a bounds-cull flag.
 */

    .section .rom.rising_drop_and_variant_particle,"ax",@progbits

    .global SpawnRisingPickupByRandomBits
    .global SpawnRisingDropDefaultVariant
    .global SpawnRisingDropVariant
    .global RisingVariantParticle_Update

    .extern FindFreeRecord_C800
    .extern RisingVariantParticle_DefaultFrame
    .extern RisingVariantParticle_Variant0FFrame
    .extern RisingVariantParticle_Variant14Frame
    .extern RisingVariantParticle_Variant28Frame

    .include "../../gnu/shared_routines.inc"
    .include "../../gnu/game_ram.inc"
    .include "../../gnu/objects/record_fields.inc"
    .include "../../gnu/objects/render_fields.inc"
    .include "../../gnu/objects/selectors.inc"
    .include "../../gnu/objects/collision_fields.inc"
    .include "../../gnu/objects/effect_fields.inc"
    .include "../../gnu/hardware/vdp.inc"

.equ RisingDrop_Variant, RisingVariantParticle_Variant
.equ RisingDrop_RenderState, recRenderState
.equ RisingDrop_PickupMask, 0x0006
.equ RisingDrop_DefaultVariant, 0x000F
.equ RisingDrop_InitialMotionY, 0xFFFD0000
.equ RisingDrop_InitialRenderState, RecControl_RenderEnabled | RecControl_CameraLinked | RecControl_CullOutsideExtendedBounds | RecControl_ApplyMotionX | RecControl_ApplyMotionY
.equ RisingVariantParticle_LifecyclePhase, recState
.equ RisingVariantParticle_InitializePhase, 0x00
.equ RisingVariantParticle_RisingPhase, 0x04
.equ RisingVariantParticle_RenderState, recRenderState
.equ RisingVariantParticle_TileAttributes, recTileAttributes
.equ RisingVariantParticle_MappingFrame, recMappingFrame
.equ RisingVariantParticle_ActiveRenderState, RecControl_RenderEnabled | RecControl_PackedMapping | RecControl_ApplyMotionY | (1 << RecRenderPosition_SuppressShakeBit)
.equ RisingVariantParticle_FontTileAttributes, 0x7B4|VDP_TilePriority
.equ RisingVariantParticle_InitialMotionY, 0xFFFE4000
.equ RisingVariantParticle_Gravity, 0x00001000
.equ RisingVariantParticle_LifetimeReload, 0x001E
.equ RisingVariantParticle_InitialOffsetY, 0x0010
.equ RisingVariantParticle_FrameVariant0F, 0x000F
.equ RisingVariantParticle_FrameVariant14, 0x0014
.equ RisingVariantParticle_FrameVariant28, 0x0028

/*
 * Sample bits 1/2 of the PRNG's high WORD, without advancing it.
 * @input A5.l source record with integer XY
 * @output A0.l free C800 slot, or C980 endpoint on exhaustion
 * @trash D0 A0 A1
 * @effect may install one weapon pickup in the four-slot C800 pool
 * @note A5/SP and X preserved; Z=1 success, Z=0 exhaustion. No queues/ports.
 *       Only selector, integer XY, full Y motion, render and parameter are
 *       written; phase, X motion, fractions and collision fields survive.
 * @evidence Confirmed
 */
SpawnRisingPickupByRandomBits:
    jsr  FindFreeRecord_C800.l
    bne.opt  SpawnRisingPickupByRandomBits_Return
    move.w  RandomState.w, d0
    andi.w  #RisingDrop_PickupMask, d0
    move.w  RisingDropSelectorTable(pc, d0.w), recType(a0)
    move.w  recScreenX(a5), recScreenX(a0)
    move.w  recScreenY(a5), recScreenY(a0)
    move.l  #RisingDrop_InitialMotionY, recMotionY(a0)
    move.w  #RisingDrop_InitialRenderState, RisingDrop_RenderState(a0)
    clr.w  recObjectParameter(a0)
SpawnRisingPickupByRandomBits_Return:
    rts

RisingDropSelectorTable:
/*
 * Object selectors $0058-$0064 (routine slots $16-$19).
 */
    .2byte  ObjectSelector_ForcePickup,ObjectSelector_LightningPickup,ObjectSelector_ChaserPickup,ObjectSelector_FlamePickup

/*
 * Default drop wrapper; D7 is set even when the pool is full.
 * @input A5.l source record with integer XY
 * @output A0.l free C800 slot, or C980 endpoint on exhaustion
 * @output D7.l default variant $0F
 * @trash D7 A0 A1
 * @effect may install one falling-debris record in C800
 * @note A5/SP and X preserved; Z=1 success, Z=0 exhaustion. Partial birth as below.
 * @evidence Confirmed
 */
SpawnRisingDropDefaultVariant:
    moveq  #RisingDrop_DefaultVariant, d7
/*
 * @input A5.l source record with integer XY
 * @input D7.w retained drop value; $0F/$14/$28 select special rising frames
 * @output A0.l free C800 slot, or C980 endpoint on exhaustion
 * @trash A0 A1
 * @effect may install selector $0068 and its +$50 value in C800
 * @note D7/A5/SP and X preserved; Z=1 success, Z=0 exhaustion. No queues/ports.
 *       Phase, X motion, coordinate fractions and collision fields survive;
 *       the pickup/debris consumer owns later initialization and conversion.
 * @evidence Confirmed
 */
SpawnRisingDropVariant:
    jsr  FindFreeRecord_C800.l
    bne.opt  SpawnRisingDropVariant_Return
    move.w  #ObjectSelector_FallingDebris, recType(a0)
    move.w  d7, RisingDrop_Variant(a0)
    move.w  recScreenX(a5), recScreenX(a0)
    move.w  recScreenY(a5), recScreenY(a0)
    move.l  #RisingDrop_InitialMotionY, recMotionY(a0)
    move.w  #RisingDrop_InitialRenderState, RisingDrop_RenderState(a0)
    clr.w  recObjectParameter(a0)
SpawnRisingDropVariant_Return:
    rts

/*
 * The falling-debris handler converts $0068 to $0568 in place and clears +$04.
 * The retained variant at +$50 chooses a packed frame. This handler sets the
 * initial rising motion. Thirty active calls apply gravity; call 31 retires.
 * @input A5.l effect record; zero phase installs, any nonzero phase runs
 * @trash D0
 * @effect installs font-backed packed frame, clears membership/X motion;
 *         changes integer Y, Y motion and lifetime, then requests retirement
 * @note A5/SP preserved; no public CCR, queues or ports. Low render byte
 *       suppresses shake; no camera-link/cull or mapping timer. Fractions and
 *       variant survive; positive gravity slows/reverses the initial rise.
 * @evidence Confirmed
 */
RisingVariantParticle_Update:
    tst.w  RisingVariantParticle_LifecyclePhase(a5)
    bne.opt  RisingVariantParticle_AdvanceLifetime
    addq.w  #RisingVariantParticle_RisingPhase, RisingVariantParticle_LifecyclePhase(a5)
    move.w  #RisingVariantParticle_ActiveRenderState, RisingVariantParticle_RenderState(a5)
    move.w  #RisingVariantParticle_FontTileAttributes, RisingVariantParticle_TileAttributes(a5)
    clr.b  recRenderPriorityBucket(a5)
    clr.b  recCollisionMembership(a5)
    clr.l  recMotionX(a5)
    move.l  #RisingVariantParticle_InitialMotionY, recMotionY(a5)
    move.w  #RisingVariantParticle_LifetimeReload, RisingVariantParticle_Lifetime(a5)
    subi.w  #RisingVariantParticle_InitialOffsetY, recScreenY(a5)
    move.w  RisingVariantParticle_Variant(a5), d0
    cmpi.w  #RisingVariantParticle_FrameVariant28, d0
    beq.opt  RisingVariantParticle_SelectVariant28Frame
    cmpi.w  #RisingVariantParticle_FrameVariant14, d0
    beq.opt  RisingVariantParticle_SelectVariant14Frame
    cmpi.w  #RisingVariantParticle_FrameVariant0F, d0
    beq.opt  RisingVariantParticle_SelectVariant0FFrame
    move.l  #RisingVariantParticle_DefaultFrame, RisingVariantParticle_MappingFrame(a5)
    rts
RisingVariantParticle_SelectVariant0FFrame:
    move.l  #RisingVariantParticle_Variant0FFrame, RisingVariantParticle_MappingFrame(a5)
    rts
RisingVariantParticle_SelectVariant14Frame:
    move.l  #RisingVariantParticle_Variant14Frame, RisingVariantParticle_MappingFrame(a5)
    rts
RisingVariantParticle_SelectVariant28Frame:
    move.l  #RisingVariantParticle_Variant28Frame, RisingVariantParticle_MappingFrame(a5)
    rts
RisingVariantParticle_AdvanceLifetime:
    subq.w  #0x1, RisingVariantParticle_Lifetime(a5)
    bpl.opt  RisingVariantParticle_ApplyGravity
    bset  #RecControl_RetireBit, RisingVariantParticle_RenderState(a5)
    rts
RisingVariantParticle_ApplyGravity:
    addi.l  #RisingVariantParticle_Gravity, recMotionY(a5)
    rts
