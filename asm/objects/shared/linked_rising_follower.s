/* MODULE OWNERSHIP */
/* @module linked_rising_follower $0586E4 $0587CA */
/* @region m68k_code linked_rising_follower_update $0586E4 $0587CA */
/* END MODULE OWNERSHIP */
/*
 * The melee-grab variant constructs $0570 with a parent record handle in
 * +$48. It pursues that parent with native asymmetric 16.16 gates, then hands
 * its slot to the shared scripted burst when the scene latch is set. There is
 * no parent-validity check, bounds cull or private damage/expiry path.
 */

    .section .rom.linked_rising_follower,"ax",@progbits

    .global LinkedRisingFollower_Update

    .include "../../gnu/shared_routines.inc"
    .include "../../gnu/game_ram.inc"
    .include "../../gnu/objects/record_fields.inc"
    .include "../../gnu/objects/render_fields.inc"
    .include "../../gnu/objects/selectors.inc"
#include "../../gnu/objects/collision_fields.inc"
    .include "../../gnu/objects/effect_fields.inc"
    .include "../../gnu/hardware/vdp.inc"

.equ LinkedRisingFollower_LifecyclePhase, recState
.equ LinkedRisingFollower_InitializePhase, 0x00
.equ LinkedRisingFollower_FollowTargetPhase, 0x04
.equ LinkedRisingFollower_RenderState, recRenderState
.equ LinkedRisingFollower_TileAttributes, recTileAttributes
.equ LinkedRisingFollower_CollisionMembership, recCollisionMembership
.equ LinkedRisingFollower_SceneHandoffFlags, SceneWorkspace8000+0x80 /* BYTE scene-local view */
.equ LinkedRisingFollower_SceneTileAttributeMask, SceneWorkspace8000+0x8A
.equ LinkedRisingFollower_HandoffBit, 0
.equ LinkedRisingFollower_ActiveRenderState, RecControl_RenderEnabled | RecControl_CameraLinked | RecControl_ApplyMotionX | RecControl_ApplyMotionY | (1 << RecRenderPosition_SuppressShakeBit)
.equ LinkedRisingFollower_BaseTileAttributes, 0x6A0|VDP_TilePalette2
.equ LinkedRisingFollower_ActiveMembership, (1<<CollisionList2Bit)
.equ LinkedRisingFollower_PrimaryBounds, RecBounds(-14, 14, -14, 14)
.equ LinkedRisingFollower_Acceleration, 0x00004000
.equ LinkedRisingFollower_LeftGate, 0xFFF80000
.equ LinkedRisingFollower_RightGate, 0x00080000 /* @numeric: Q16.16 rightward velocity cap (+8.0 px/frame), not ROM */
.equ LinkedRisingFollower_UpGate, 0xFFFC0000
.equ LinkedRisingFollower_DownGate, 0x00040000

/*
 * @input A5.l follower; zero phase installs, nonzero follows; +$48 valid even
 *        sign-extended record handle while scene handoff bit is clear
 * @trash D0 D1 A0
 * @effect updates XY velocities or converts in place to shared burst $0054
 * @note A5/SP preserved; no public CCR, queues or ports. Init falls through
 *       into latch/chase without clearing motion, fractions or priority.
 *       No link generation/selector test. Comparisons use N, not signed LT:
 *       negative gates allow an extra step at equality and overshoot is kept.
 *       The downward branch tests X sign, intentionally not Y; it can exceed
 *       +4 while X is negative. A set latch clears phase/membership and returns;
 *       the burst owns sound, script, children and retirement on later dispatch.
 * @evidence Confirmed
 */
LinkedRisingFollower_Update:
    tst.w  LinkedRisingFollower_LifecyclePhase(a5)
    bne.opt  LinkedRisingFollower_AdvanceFollowPhase
    addq.w  #LinkedRisingFollower_FollowTargetPhase, LinkedRisingFollower_LifecyclePhase(a5)
    move.w  #LinkedRisingFollower_ActiveRenderState, LinkedRisingFollower_RenderState(a5)
    move.w  #LinkedRisingFollower_BaseTileAttributes, LinkedRisingFollower_TileAttributes(a5)
    move.w  LinkedRisingFollower_SceneTileAttributeMask.w, d0
    or.w  d0, LinkedRisingFollower_TileAttributes(a5)
    move.w  #SingleSprite_Size16x16, recSingleSpriteSizeAndLink(a5) /* common D180 upload */
    move.w  #SingleSprite_Center16x16, recSingleSpriteOffsets(a5)
    move.b  #LinkedRisingFollower_ActiveMembership, LinkedRisingFollower_CollisionMembership(a5)
    move.l  #LinkedRisingFollower_PrimaryBounds, recPrimaryBoundsLocalTop(a5)
LinkedRisingFollower_AdvanceFollowPhase:
    btst  #LinkedRisingFollower_HandoffBit, LinkedRisingFollower_SceneHandoffFlags.w
    beq.opt  LinkedRisingFollower_ChaseFollowRecord
    move.w  #ObjectSelector_ScriptedRandomBurstEmitter, recType(a5)
    clr.w  LinkedRisingFollower_LifecyclePhase(a5)
    clr.b  LinkedRisingFollower_CollisionMembership(a5)
    rts
LinkedRisingFollower_ChaseFollowRecord:
    movea.w  LinkedRisingFollower_FollowRecord(a5), a0
    move.w  recScreenX(a0), d0
    move.w  recScreenY(a0), d1
    cmp.w  recScreenX(a5), d0
    bpl.opt  LinkedRisingFollower_TargetIsRight
    tst.w  recMotionX(a5)
    bpl.opt  LinkedRisingFollower_AccelerateLeft
    cmpi.l  #LinkedRisingFollower_LeftGate, recMotionX(a5)
    bmi.opt  LinkedRisingFollower_AdjustVerticalVelocity
LinkedRisingFollower_AccelerateLeft:
    subi.l  #LinkedRisingFollower_Acceleration, recMotionX(a5)
    bra.opt  LinkedRisingFollower_AdjustVerticalVelocity
LinkedRisingFollower_TargetIsRight:
    tst.w  recMotionX(a5)
    bmi.opt  LinkedRisingFollower_AccelerateRight
    cmpi.l  #LinkedRisingFollower_RightGate, recMotionX(a5)
    bpl.opt  LinkedRisingFollower_AdjustVerticalVelocity
LinkedRisingFollower_AccelerateRight:
    addi.l  #LinkedRisingFollower_Acceleration, recMotionX(a5)
LinkedRisingFollower_AdjustVerticalVelocity:
    cmp.w  recScreenY(a5), d1
    bpl.opt  LinkedRisingFollower_TargetIsBelow
    tst.w  recMotionY(a5)
    bpl.opt  LinkedRisingFollower_AccelerateUp
    cmpi.l  #LinkedRisingFollower_UpGate, recMotionY(a5)
    bmi.opt  LinkedRisingFollower_ReturnAfterVelocityAdjustment
LinkedRisingFollower_AccelerateUp:
    subi.l  #LinkedRisingFollower_Acceleration, recMotionY(a5)
    rts
LinkedRisingFollower_TargetIsBelow:
/* Native cross-axis gate: negative X bypasses the positive Y threshold. */
    tst.w  recMotionX(a5)
    bmi.opt  LinkedRisingFollower_AccelerateDown
    cmpi.l  #LinkedRisingFollower_DownGate, recMotionY(a5)
    bpl.opt  LinkedRisingFollower_ReturnAfterVelocityAdjustment
LinkedRisingFollower_AccelerateDown:
    addi.l  #LinkedRisingFollower_Acceleration, recMotionY(a5)
LinkedRisingFollower_ReturnAfterVelocityAdjustment:
    rts
