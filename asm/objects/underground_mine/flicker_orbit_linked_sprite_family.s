/* MODULE OWNERSHIP */
/* @module flicker_orbit_linked_sprite_family $028016 $0282DA */
/* @region m68k_code direct_sprite_flicker_lifetime_update $028016 $028076 */
/* @region m68k_code dual_orbit_linked_records_update $028076 $0281E6 */
/* @region m68k_code animated_linked_body_update $0281E6 $028262 */
/* @region m68k_code attribute_variant_sprite_update $028262 $0282AA */
/* @region structured_data attribute_variant_sprite_tile_attribute_table $0282AA $0282B2 */
/* @region m68k_code attribute_variant_sprite_horizontal_bounds $0282B2 $0282DA */
/* @external AngleFollowLinkedOrientationA_ForwardTable $027916 */
/* @external AngleFollowLinkedOrientationA_ReverseTable $0279D6 */
/* @external AppearanceScript_BurstPal0 $05639C */
/* @external CosineTable $0297FC */
/* @external FindFreeRecord_C980 $0560DA */
/* @external FindFreeRecord_C980_FromA0 $0560DE */
/* @external SharedLinkedOrbitBody_StaticFrame $0E145C */
/* @external SineTable $02977C */
/* @external SoundCommandQueue_Enqueue $003196 */
/* END MODULE OWNERSHIP */
/*
 * Seven Force transient flicker, paired-orbit, descending-body and attribute
 * effects. Proper artwork identities remain unknown. Constructors supply
 * phase-zero records and motion; the scheduler integrates enabled axes and
 * clears records marked for retirement after dispatch.
 * Paired/body output uses direct six-byte packed frames with base tile $200;
 * flicker and attribute output use inline single-sprite payloads. Scene-loaded
 * SevenForce_ResourceCommandList supplies the packed/flicker tiles;
 * SharedStage_CommonResourceCommands supplies attribute/appearance tiles.
 * These handlers enqueue no graphics DMA themselves.
 * BMI/BPL thresholds use subtraction N only; word-overflow cases retain the
 * shipped result rather than a mathematical signed comparison.
 */

    .section .rom.flicker_orbit_linked_sprite_family,"ax",@progbits
    .global DirectSpriteFlickerLifetime_Update
    .global DualOrbitLinkedRecords_Update
    .global AnimatedLinkedBody_Update
    .global AttributeVariantSprite_Update

    .extern AngleFollowLinkedOrientationA_ForwardTable
    .extern AngleFollowLinkedOrientationA_ReverseTable
    .extern AppearanceScript_BurstPal0
    .extern SoundCommandQueue_Enqueue
    .extern FindFreeRecord_C980
    .extern FindFreeRecord_C980_FromA0
    .extern SharedLinkedOrbitBody_StaticFrame

    .extern SineTable
    .extern CosineTable
    .include "../../gnu/game_ram.inc"
    .include "../../gnu/objects/render_fields.inc"
#include "../../gnu/objects/collision_fields.inc"
    .include "../../gnu/objects/record_fields.inc"
    .include "../../gnu/objects/selectors.inc"

    .include "../../gnu/objects/appearance_record_fields.inc"
    .include "../../gnu/objects/flicker_orbit_fields.inc"
    .include "../../gnu/hardware/vdp.inc"

    .equ AnimLinked_Phase_Init, 0

/*
 * Direct single-sprite flicker/lifetime effect: initialize the renderer once,
 * then hide while (frame & mask) != 0. Installation does not tick lifetime;
 * subsequent updates retire when word decrement is negative, not at zero.
 * @input A5.l flicker record with phase, caller-supplied lifetime/mask and motion
 * @trash D0 D1
 * @effect installs/hides single output, decrements lifetime, marks retirement
 * @note No public CCR result; preserves A5/A6. No sound/DMA/hardware writes.
 */
DirectSpriteFlickerLifetime_Update:
    move.w  DirectSpriteFlickerLifetime_FlickerPhase(a5), d0
    bne.opt  DirectSpriteFlickerLifetime_UpdateFlickerFrame
    move.w  #RecControl_RenderMovingCulled, recRenderState(a5)
    move.w  #0x260|VDP_TilePalette2, recTileAttributes(a5)
    move.w  #SingleSprite_Size32x32, recSingleSpriteSizeAndLink(a5)
    move.w  #SingleSprite_Center32x32, recSingleSpriteXOffset(a5)
    addq.w  #0x1, DirectSpriteFlickerLifetime_FlickerPhase(a5)
    rts
DirectSpriteFlickerLifetime_UpdateFlickerFrame:
    move.w  SceneFrameCounter.w, d0
    move.w  DirectSpriteFlickerLifetime_FrameFlickerMask(a5), d1
    and.w  d1, d0
    beq.opt  DirectSpriteFlickerLifetime_ShowAlternateFrame
    move.w  #RecControl_ApplyMotionX|RecControl_ApplyMotionY|RecControl_CullOutsideExtendedBounds, recRenderState(a5)
    subq.w  #0x1, DirectSpriteFlickerLifetime_LifetimeTimer(a5)
    bpl.opt  DirectSpriteFlickerLifetime_ReturnWhileAlive
    move.w  #RecControl_Retire, recRenderState(a5)
    rts
DirectSpriteFlickerLifetime_ShowAlternateFrame:
    move.w  #RecControl_RenderMovingCulled, recRenderState(a5)
    subq.w  #0x1, DirectSpriteFlickerLifetime_LifetimeTimer(a5)
    bpl.opt  DirectSpriteFlickerLifetime_ReturnWhileAlive
    move.w  #RecControl_Retire, recRenderState(a5)
DirectSpriteFlickerLifetime_ReturnWhileAlive:
    rts

/*
 * Allocate two later-order records (not necessarily adjacent), then rotate
 * their packed poses a quarter-turn apart. Only both-success installs children;
 * second failure retains the first pointer but leaves that slot untouched.
 * Phase advances before allocation, so failure retires without retry.
 * @input A5.l phase-zero parent, or initialized parent with two live long links
 * @trash D0 D1 D4 D5 D6 D7 A0 A1 A2 A3
 * @effect configures parent collision/motion; writes passive child poses or retires all three
 * @note Links are unchecked; no public CCR result. A5/A6 preserved; no DMA.
 */
DualOrbitLinkedRecords_Update:
    move.w  DualOrbitLinkedRecords_LifecyclePhase(a5), d0
    bne.w  DualOrbitLinkedRecords_UpdateLifecycle
    move.w  #RecControl_ApplyMotionX|RecControl_ApplyMotionY, recRenderState(a5)
    move.l  #0x40000, recMotionX(a5)
    addq.w  #0x1, DualOrbitLinkedRecords_LifecyclePhase(a5)
    jsr  FindFreeRecord_C980.l
    bne.opt  DualOrbitLinkedRecords_AllocationFailed
    move.l  a0, DualOrbitLinkedRecords_FirstOrbitRecord(a5)
    /* If the first slot is DFA0, this becomes E000. The continuation allocator
     * probes that address before its stop check; no bound repair in shipped code. */
    lea.l  ObjectRecordSize(a0), a0
    jsr  FindFreeRecord_C980_FromA0.l
    bne.opt  DualOrbitLinkedRecords_AllocationFailed
    move.l  a0, DualOrbitLinkedRecords_SecondOrbitRecord(a5)
    movea.l  DualOrbitLinkedRecords_FirstOrbitRecord(a5), a1
    move.w  #ObjectSelector_InactiveRecord, recType(a1)
    move.w  #RecControl_RenderMovingPacked, recRenderState(a1)
    move.w  #0x200|VDP_TileHFlip, DualOrbitChild_BaseTileAttributes(a1)
    move.l  #SharedLinkedOrbitBody_StaticFrame, recMappingFrame(a1)
    move.w  #ObjectSelector_InactiveRecord, recType(a0)
    move.w  #RecControl_RenderMovingPacked, recRenderState(a0)
    move.w  #0x200|VDP_TilePalette1, DualOrbitChild_BaseTileAttributes(a0)
    move.l  #SharedLinkedOrbitBody_StaticFrame, recMappingFrame(a0)
    move.w  #0x6, recDamage(a5)
    move.l  #RecBounds(-12, 11, -12, 12), recSecondaryBoundsLocalTop(a5)
    move.b  #(1<<CollisionList3Bit), recCollisionMembership(a5)
    rts
DualOrbitLinkedRecords_AllocationFailed:
    move.w  #RecControl_Retire, recRenderState(a5)
    rts
DualOrbitLinkedRecords_UpdateLifecycle:
    cmpi.w  #DualOrbitLinkedRecords_Phase_Decelerate, d0
    beq.opt  DualOrbitLinkedRecords_DecelerateAndRetire
    cmpi.w  #0x1A0, recScreenX(a5)
    bmi.opt  DualOrbitLinkedRecords_UpdateOrbit
    addq.w  #0x1, DualOrbitLinkedRecords_LifecyclePhase(a5)
    bra.opt  DualOrbitLinkedRecords_UpdateOrbit
DualOrbitLinkedRecords_DecelerateAndRetire:
    subi.l  #0x8000, recMotionX(a5)
    cmpi.w  #0x70, recScreenX(a5)
    bpl.opt  DualOrbitLinkedRecords_UpdateOrbit
    movea.l  DualOrbitLinkedRecords_FirstOrbitRecord(a5), a0
    move.w  #RecControl_Retire, recRenderState(a0)
    movea.l  DualOrbitLinkedRecords_SecondOrbitRecord(a5), a0
    move.w  #RecControl_Retire, recRenderState(a0)
    move.w  #RecControl_Retire, recRenderState(a5)
    rts
DualOrbitLinkedRecords_UpdateOrbit:
    move.w  DualOrbitLinkedRecords_OrbitPhase(a5), d6
    addi.w  #0x18, d6
    andi.w  #0x1FE, d6
    move.w  d6, DualOrbitLinkedRecords_OrbitPhase(a5)
    movea.l  DualOrbitLinkedRecords_FirstOrbitRecord(a5), a0
    movea.l  #SineTable, a1
    movea.l  #CosineTable, a2
    movea.l  #AngleFollowLinkedOrientationA_ForwardTable, a3
    move.w  #0x80, d4
    move.w  #0x1, d7
DualOrbitLinkedRecords_UpdateOrbitRecordLoop:
    addi.w  #0x80, d6
    andi.w  #0x1FE, d6
    move.w  d6, d5
    sub.w  d4, d5
    andi.w  #0x1FE, d5
    cmpi.w  #0x100, d5
    bpl.opt  DualOrbitLinkedRecords_SelectReverseMapping
    move.w  DualOrbitChild_BaseTileAttributes(a0), recTileAttributes(a0)
    bra.opt  DualOrbitLinkedRecords_UpdateOrbitRecordPosition
DualOrbitLinkedRecords_SelectReverseMapping:
    move.w  DualOrbitChild_BaseTileAttributes(a0), d0
    eori.w  #VDP_TileFlipMask, d0
    move.w  d0, recTileAttributes(a0)
DualOrbitLinkedRecords_UpdateOrbitRecordPosition:
    asr.w  #0x3, d5
    andi.w  #0x1C, d5
    move.w  (a1, d6.w), d0
    move.w  (a2, d6.w), d1
    move.l  (a3, d5.w), recMappingFrame(a0)
    asr.w  #0x8, d0
    asr.w  #0x8, d1
    asr.w  #0x2, d0
    asr.w  #0x2, d1
    add.w  recScreenY(a5), d0
    move.w  d0, recScreenY(a0)
    add.w  recScreenX(a5), d1
    move.w  d1, recScreenX(a0)
    move.w  #0x180, d4
    movea.l  #AngleFollowLinkedOrientationA_ReverseTable, a3
    movea.l  DualOrbitLinkedRecords_SecondOrbitRecord(a5), a0
    dbra  d7, DualOrbitLinkedRecords_UpdateOrbitRecordLoop
    rts

/*
 * Descending linked-body effect: start at the shared direct packed frame,
 * accelerate downward, then convert to the shared type-$0100 appearance at
 * the vertical threshold and queue sound command $A6.
 * @input A5.l phase-zero body with motion, or initialized descending body
 * @trash D0
 * @effect installs packed/collision output, adds Y motion, or installs scripted appearance and requests A6
 * @note No public CCR result; all address registers preserved. No direct DMA.
 */
AnimatedLinkedBody_Update:
    move.w  AnimatedLinkedBody_LifecyclePhase(a5), d0
    bne.opt  AnimatedLinkedBody_UpdateDescent
    move.w  #RecControl_RenderMovingPackedCulled, recRenderState(a5)
    move.w  #0x200, recTileAttributes(a5)
    move.l  #SharedLinkedOrbitBody_StaticFrame, recMappingFrame(a5)
    addq.w  #0x1, AnimatedLinkedBody_LifecyclePhase(a5)
    move.w  #0x8, recDamage(a5)
    move.l  #RecBounds(-12, 11, -12, 12), recSecondaryBoundsLocalTop(a5)
    move.b  #(1<<CollisionList3Bit), recCollisionMembership(a5)
    rts
AnimatedLinkedBody_UpdateDescent:
    addi.l  #0x8000, recMotionY(a5)
    cmpi.w  #0x140, recScreenY(a5)
    bmi.opt  AnimatedLinkedBody_ReturnWhileDescending
    move.b  #CollisionMembership_None, recCollisionMembership(a5)
    move.w  #ObjectSelector_ScriptedAppearance, recType(a5)
    move.l  #AppearanceScript_BurstPal0, AppearanceRecord_ScriptCursor(a5)
    move.w  #AnimLinked_Phase_Init, AnimatedLinkedBody_LifecyclePhase(a5)
    move.l  #-0x40000, recMotionY(a5)
    move.l  #-0x60000, recMotionX(a5)
    move.b  #0xA6, d0
    jmp  SoundCommandQueue_Enqueue.l
AnimatedLinkedBody_ReturnWhileDescending:
    rts

/*
 * Choose one of four tile-attribute words from the table below, then retire
 * the variant at X<$C0 for a negative motion integer, or X>=$180 otherwise.
 * @input A5.l phase-zero or initialized attribute-variant record
 * @trash D0 A0
 * @effect installs single/collision output or marks retirement; does not integrate motion
 * @note No public CCR result; A5/A6 preserved. No sound/DMA/hardware writes.
 */
AttributeVariantSprite_Update:
    move.w  AttributeVariantSprite_LifecyclePhase(a5), d0
    bne.opt  AttributeVariantSprite_CheckHorizontalBounds
    addq.w  #0x1, AttributeVariantSprite_LifecyclePhase(a5)
    move.w  #RecControl_RenderMovingCulled, recRenderState(a5)
    movea.l  #AttributeVariantSprite_TileAttributeTable, a0
    move.w  SceneFrameCounter.w, d0
    andi.w  #0x6, d0
    move.w  (a0, d0.w), recTileAttributes(a5)
    move.w  #SingleSprite_Size8x8, recSingleSpriteSizeAndLink(a5)
    move.w  #SingleSprite_Center8x8, recSingleSpriteXOffset(a5)
    move.w  #0x1, recDamage(a5)
    move.l  #RecBounds(-2, 1, -2, 2), recSecondaryBoundsLocalTop(a5)
    move.b  #(1<<CollisionList3Bit), recCollisionMembership(a5)
    rts

AttributeVariantSprite_TileAttributeTable:
    .2byte  0x4482,0x6482,0x0482,0x6482

AttributeVariantSprite_CheckHorizontalBounds:
    move.w  AttributeVariantSprite_MotionXInteger(a5), d0
    bpl.opt  AttributeVariantSprite_CheckRightBound
    cmpi.w  #0xC0, recScreenX(a5)
    bmi.opt  AttributeVariantSprite_RetireOutsideBounds
    rts
AttributeVariantSprite_CheckRightBound:
    cmpi.w  #0x180, recScreenX(a5)
    bpl.opt  AttributeVariantSprite_RetireOutsideBounds
    rts
AttributeVariantSprite_RetireOutsideBounds:
    move.w  #RecControl_Retire, recRenderState(a5)
    rts
