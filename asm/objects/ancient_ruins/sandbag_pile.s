/* MODULE OWNERSHIP */
/* @module ancient_ruins_sandbag_pile $058366 $0583D2 */
/* @region m68k_code ancient_ruins_sandbag_pile_dispatch $058366 $058370 */
/* @region pointer_table ancient_ruins_sandbag_pile_phase_dispatch_table $058370 $058378 */
/* @region m68k_code ancient_ruins_sandbag_pile_initialize $058378 $0583B8 */
/* @region m68k_code ancient_ruins_sandbag_pile_update_contact_pose $0583B8 $0583D2 */
/* END MODULE OWNERSHIP */
/*
 * Ancient Ruins sandbag piles for selector $02A0 (routine slot $A8).
 *
 * The primary stage list contains the selector's only three placements, at
 * world X $0510, $0610, and $0A9C in the opening village. Initialization
 * installs a 4x4 single-sprite body and enables its top, left, and right solid
 * faces. The steady phase selects the normal or two-pixel-shifted
 * sprite offset from reciprocal top-contact flag bit 4, giving the pile its
 * small contact pose while a player stands on it.
 *
 * The handler has no vitality, damage reaction, timer, child-record link, or
 * retirement override. `Sandbag pile` therefore names the visible static
 * obstacle; it does not imply a destructible-object lifecycle.
 */

    .section .rom.ancient_ruins_sandbag_pile,"ax",@progbits

#include "../../gnu/objects/collision_fields.inc"
    .include "../../gnu/objects/render_fields.inc"
    .include "../../gnu/objects/record_fields.inc"
    .include "../../gnu/hardware/vdp.inc"

    .equ AncientRuinsSandbagPile_LifecyclePhase, recState
    .equ AncientRuinsSandbagPile_InitializePhase, 0x00
    .equ AncientRuinsSandbagPile_ContactPosePhase, 0x04
    .equ AncientRuinsSandbagPile_PhaseStep, RecordHandlerEntrySize
    .equ AncientRuinsSandbagPile_RenderState, RecControl_RenderEnabled | RecControl_CameraLinked | RecControl_CullOutsideExtendedBounds
    .equ AncientRuinsSandbagPile_TileAttributes, 0x6B5|VDP_TilePalette2
    .equ AncientRuinsSandbagPile_UnoccupiedOffsets, 0xF0E8
    .equ AncientRuinsSandbagPile_OccupiedOffsets, 0xF0EA
    .equ AncientRuinsSandbagPile_CollisionMembership, (1<<CollisionList0Bit|1<<CollisionList2Bit|1<<CollisionList5Bit)
    .equ AncientRuinsSandbagPile_SecondaryBounds, RecBounds(-20, 8, -24, 24)
    .equ AncientRuinsSandbagPile_PrimaryBounds, RecBounds(-20, 16, -28, 28)
    .equ AncientRuinsSandbagPile_SolidSides, (1<<SolidFace_FullResponseBit) | (1<<SolidFace_TopBit) | (1<<SolidFace_LeftBit) | (1<<SolidFace_RightBit)
    .equ AncientRuinsSandbagPile_RenderPriority, 0xA4

    .global AncientRuinsSandbagPile_Update

/*
 * @input A5.l sandbag record; phase $00/$04, reciprocal solid-contact flags
 * @trash A0
 * @effect initializes top/side solidity or moves sprite Y offset down two pixels
 * @note A5/SP and all D registers preserved; no public CCR, queues or ports.
 *       Initialization returns before contact pose. Motion/vitality are not
 *       initialized or consumed; camera and cull belong to engine passes.
 * @evidence Confirmed
 */
AncientRuinsSandbagPile_Update:
    movea.w  AncientRuinsSandbagPile_LifecyclePhase(a5), a0
    movea.l  AncientRuinsSandbagPile_PhaseDispatchTable(pc, a0.w), a0
    jmp  (a0)

/*
 * Two longword phase targets indexed by object word $04.
 */

AncientRuinsSandbagPile_PhaseDispatchTable:
    .4byte  AncientRuinsSandbagPile_Initialize
    .4byte  AncientRuinsSandbagPile_UpdateContactPose

/* Bottom face is disabled; the sign bit requests the standard solid response. */
AncientRuinsSandbagPile_Initialize:
    addq.w  #AncientRuinsSandbagPile_PhaseStep, AncientRuinsSandbagPile_LifecyclePhase(a5)
    move.w  #AncientRuinsSandbagPile_RenderState, recRenderState(a5)
    move.w  #AncientRuinsSandbagPile_TileAttributes, recTileAttributes(a5)
    move.w  #SingleSprite_Size32x32, recSingleSpriteSizeAndLink(a5)
    move.w  #AncientRuinsSandbagPile_UnoccupiedOffsets, recSingleSpriteOffsets(a5)
    move.b  #AncientRuinsSandbagPile_CollisionMembership, recCollisionMembership(a5)
    move.l  #AncientRuinsSandbagPile_SecondaryBounds, recSecondaryBoundsLocalTop(a5)
    move.l  #AncientRuinsSandbagPile_PrimaryBounds, recPrimaryBoundsLocalTop(a5)
    move.b  #AncientRuinsSandbagPile_SolidSides, recSolidSideMask(a5)
    move.b  #AncientRuinsSandbagPile_RenderPriority, recRenderPriorityBucket(a5)
    rts

/* Shift the pile's packed sprite position two pixels while its top face is occupied. */
AncientRuinsSandbagPile_UpdateContactPose:
    btst  #SolidContact_TargetTopBit, recSolidContactFlags(a5)
    beq.opt  AncientRuinsSandbagPile_UseUnoccupiedPose
    move.w  #AncientRuinsSandbagPile_OccupiedOffsets, recSingleSpriteOffsets(a5)
    rts
AncientRuinsSandbagPile_UseUnoccupiedPose:
    move.w  #AncientRuinsSandbagPile_UnoccupiedOffsets, recSingleSpriteOffsets(a5)
    rts
