/* MODULE OWNERSHIP */
/* @module orbiting_ring_effect $0587CA $0588C2 */
/* @region m68k_code orbiting_ring_update $0587CA $0588C2 */
/* @external SineTable $02977C */
/* @external CosineTable $0297FC */
/* END MODULE OWNERSHIP */
/*
 * Shared shrinking ring effect ($02F8): arena, Dice Palace and muzzle
 * controllers seed centre and axis scale in +$48/+4A/+52/+54. The ring
 * chooses one of three radius-dependent tile bands, contracts each frame,
 * and retires when its remaining radius becomes negative. Its seeded angle
 * stays fixed: each record contracts along a ray, not a rotating orbit.
 */

    .section .rom.orbiting_ring_effect,"ax",@progbits

    .global OrbitingRing_Update

    .extern SineTable
    .extern CosineTable

    .include "../../gnu/shared_routines.inc"
    .include "../../gnu/game_ram.inc"
    .include "../../gnu/objects/record_fields.inc"
    .include "../../gnu/objects/render_fields.inc"
    .include "../../gnu/objects/selectors.inc"
    .include "../../gnu/objects/effect_fields.inc"
    .include "../../gnu/hardware/vdp.inc"
    .include "../../gnu/trig_wave.inc"

.equ OrbitingRing_LifecyclePhase, recState
.equ OrbitingRing_InitializePhase, 0x00
.equ OrbitingRing_ContractingPhase, 0x01
.equ OrbitingRing_RenderState, recRenderState
.equ OrbitingRing_ActiveRenderState, RecControl_RenderEnabled | RecControl_CameraLinked
.equ OrbitingRing_RenderPriority, 0xBC
.equ OrbitingRing_RadiusRandomMask, 0x001F
.equ OrbitingRing_MinimumInitialRadius, 0x0008
.equ OrbitingRing_OuterBandRadius, 0x0018
.equ OrbitingRing_MiddleBandRadius, 0x000C
.equ OrbitingRing_InnerTileAttributes, 0x058F
.equ OrbitingRing_MiddleTileAttributes, 0x07FD
.equ OrbitingRing_OuterTileAttributes, 0x07FE
.equ OrbitingRing_OuterSpriteSize, 0x0100
.equ OrbitingRing_OuterSpriteOffsets, 0xFCF8
.equ OrbitingRing_ShrinkAccelerationFrameMask, 0x0003

/*
 * @input A5.l ring; zero phase installs, nonzero contracts; valid centre WORDs,
 *        axis-shift WORDs, shrink step; nonzero phase needs even angle $000..$1FE
 * @trash D0 D1 D2 D3 D4 D5 A0 A1
 * @effect selects single-sprite band/palette, contracts radius, writes integer
 *         XY from signed sine/cosine products, or replaces render with retire
 * @note A5/SP preserved; no public CCR, queues or ports. Setup samples PRNG
 *       without advancing it, radius 8..39; no display payload or XY installed
 *       until the next call. Phase/shrink/other fields survive construction.
 *       Band uses OLD radius; shrink happens every call, with its step increased
 *       after surviving every fourth scene frame. Angle never advances. Scale
 *       shifts use the 68000 low-six-bit count and retain 32-bit wrap; integer
 *       position writes leave fractions intact. No motion, cull or collision
 *       reset; nonzero inherited phase skips random/render installation.
 * @evidence Confirmed
 */
OrbitingRing_Update:
    tst.w  OrbitingRing_LifecyclePhase(a5)
    bne.opt  OrbitingRing_Update_ContractingOrbit
    addq.w  #OrbitingRing_ContractingPhase, OrbitingRing_LifecyclePhase(a5)
    move.w  #OrbitingRing_ActiveRenderState, OrbitingRing_RenderState(a5)
    move.b  #OrbitingRing_RenderPriority, recRenderPriorityBucket(a5)
    move.w  RandomState.w, OrbitingRing_OrbitAngle(a5)
    andi.w  #TrigWave_OffsetMask, OrbitingRing_OrbitAngle(a5)
    move.b  RandomState.w, d0
    andi.w  #OrbitingRing_RadiusRandomMask, d0
    addq.w  #OrbitingRing_MinimumInitialRadius, d0
    move.w  d0, OrbitingRing_Radius(a5)
    rts
OrbitingRing_Update_ContractingOrbit:
    move.w  OrbitingRing_Radius(a5), d0
    cmpi.w  #OrbitingRing_OuterBandRadius, d0
    bpl.w  OrbitingRing_SelectOuterRadiusBand
    cmpi.w  #OrbitingRing_MiddleBandRadius, d0
    bpl.opt  OrbitingRing_SelectMiddleRadiusBand
OrbitingRing_SelectInnerRadiusBand:
    move.w  #OrbitingRing_InnerTileAttributes, recTileAttributes(a5)
    move.w  #SingleSprite_Size8x8, recSingleSpriteSizeAndLink(a5)
    move.w  #SingleSprite_Center8x8, recSingleSpriteOffsets(a5)
OrbitingRing_ApplyPaletteCycle:
    btst  #SceneFrame_4FrameToggleBit, SceneFrameCounter_LowByte.w
    bne.opt  OrbitingRing_ContractRadius
    ori.w  #VDP_TilePalette3, recTileAttributes(a5)
OrbitingRing_ContractRadius:
    sub.w  OrbitingRing_RadiusShrinkStep(a5), d0
    bpl.opt  OrbitingRing_StoreRemainingRadius
    move.w  #RecControl_Retire, OrbitingRing_RenderState(a5)
    rts
OrbitingRing_StoreRemainingRadius:
    move.w  d0, OrbitingRing_Radius(a5)
    move.w  SceneFrameCounter.w, d5
    andi.w  #OrbitingRing_ShrinkAccelerationFrameMask, d5
    bne.opt  OrbitingRing_ComputeOrbitPosition
    addq.w  #0x1, OrbitingRing_RadiusShrinkStep(a5)
OrbitingRing_ComputeOrbitPosition:
    movea.l  #SineTable, a0
    movea.l  #CosineTable, a1
    move.w  OrbitingRing_OrbitAngle(a5), d1
    move.w  (a0, d1.w), d2
    move.w  (a1, d1.w), d3
    muls.w  d0, d2
    muls.w  d0, d3
    move.w  OrbitingRing_OrbitYScaleShift(a5), d4
    move.w  OrbitingRing_OrbitXScaleShift(a5), d5
    asl.l  d4, d2
    asl.l  d5, d3
    swap  d2
    swap  d3
    add.w  OrbitingRing_OrbitCenterX(a5), d3
    add.w  OrbitingRing_OrbitCenterY(a5), d2
    move.w  d3, recScreenX(a5)
    move.w  d2, recScreenY(a5)
    rts
OrbitingRing_SelectMiddleRadiusBand:
    move.w  #OrbitingRing_MiddleTileAttributes, recTileAttributes(a5)
    move.w  #SingleSprite_Size8x8, recSingleSpriteSizeAndLink(a5)
    move.w  #SingleSprite_Center8x8, recSingleSpriteOffsets(a5)
    bra.opt  OrbitingRing_ApplyPaletteCycle
OrbitingRing_SelectOuterRadiusBand:
    move.w  #OrbitingRing_OuterTileAttributes, recTileAttributes(a5)
    move.w  #OrbitingRing_OuterSpriteSize, recSingleSpriteSizeAndLink(a5)
    move.w  #OrbitingRing_OuterSpriteOffsets, recSingleSpriteOffsets(a5)
    bra.w  OrbitingRing_ApplyPaletteCycle
