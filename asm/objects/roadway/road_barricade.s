/* MODULE OWNERSHIP */
/* @module stage5_road_barricade $058CCC $058D7A */
/* @region m68k_code stage5_road_barricade_update $058CCC $058D7A */
/* @external AwardScore $0035D6 */
/* @external Stage5RoadBarricade_Frame $0E2AC2 */
/* @external SharedRecordUpdate_ReturnWithoutTransition $0584AC */
/* END MODULE OWNERSHIP */
/*
 * Stage 5 road barricade. It begins as a top-and-side solid obstacle. The first
 * received attack tag or list-2 damage contact awards its score, removes
 * collision, and knocks the barricade
 * upward and to the right. Gravity then pulls it down while the renderer
 * blinks on alternating frames; the normal extended-bounds cull retires it.
 */

    .section .rom.stage5_road_barricade,"ax",@progbits

    .global Stage5RoadBarricade_Update

    .extern AwardScore
    .extern Stage5RoadBarricade_Frame
    .extern SharedRecordUpdate_ReturnWithoutTransition

    .include "../../gnu/game_ram.inc"
    .include "../../gnu/objects/record_fields.inc"
    .include "../../gnu/objects/render_fields.inc"
#include "../../gnu/objects/collision_fields.inc"
    .include "../../gnu/hardware/vdp.inc"

    .equ Stage5RoadBarricade_LifecyclePhase, recState
    .equ Stage5RoadBarricade_PhaseInitialize, 0x00
    .equ Stage5RoadBarricade_PhaseStanding, 0x04
    .equ Stage5RoadBarricade_PhaseKnockedAway, 0x08
    .equ Stage5RoadBarricade_PhaseStep, RecordHandlerEntrySize


    .equ Stage5RoadBarricade_StandingRenderState, RecControl_RenderEnabled | RecControl_PackedMapping | RecControl_CullOutsideExtendedBounds | RecControl_CameraLinked
    .equ Stage5RoadBarricade_KnockedAwayRenderState, Stage5RoadBarricade_StandingRenderState | RecControl_ApplyMotionX | RecControl_ApplyMotionY
    .equ Stage5RoadBarricade_TileAttributes, 0x280|VDP_TileHFlip
    .equ Stage5RoadBarricade_CollisionMembership, (1<<CollisionList0Bit|1<<CollisionList2Bit|1<<CollisionList5Bit)
    .equ Stage5RoadBarricade_SecondaryBounds, RecBounds(-10, 2, -4, 18)
    .equ Stage5RoadBarricade_PrimaryBounds, RecBounds(-20, 16, -4, 18)
    .equ Stage5RoadBarricade_SolidSideMask, 0x8D
    .equ Stage5RoadBarricade_RenderPriority, 0xA4

    .equ Stage5RoadBarricade_ScorePackedBcd, 0x30
    .equ Stage5RoadBarricade_InitialMotionY, 0xFFFE0000
    .equ Stage5RoadBarricade_InitialMotionX, 0x00038000
    .equ Stage5RoadBarricade_Gravity, 0x00004000

/*
 * @input A5.l Stage 5 road-barricade record
 * @trash D0 A0 A1
 * @effect initializes or updates one barricade; a damage contact awards score
 *         and converts the record to a blinking, gravity-driven cull state
 * @note Phases $00/$04/$08; A5/SP preserved, no public CCR. Phase zero returns
 *       before checking contacts; only exact $08 selects flight. Vitality is
 *       never read. Scores follow policy owner bits, including dual-owner
 *       asymmetry; initialization retains policy, motion and fractions.
 *       Render/motion/cull operate in separate engine passes; no queues/ports.
 * @evidence Confirmed
 */
Stage5RoadBarricade_Update:
    tst.w  Stage5RoadBarricade_LifecyclePhase(a5)
    bne.opt  Stage5RoadBarricade_UpdateStandingOrKnockedAway
    addq.w  #Stage5RoadBarricade_PhaseStep, Stage5RoadBarricade_LifecyclePhase(a5)
    move.w  #Stage5RoadBarricade_StandingRenderState, recRenderState(a5)
    move.w  #Stage5RoadBarricade_TileAttributes, recTileAttributes(a5)
    move.l  #Stage5RoadBarricade_Frame, recMappingFrame(a5)
    move.b  #Stage5RoadBarricade_CollisionMembership, recCollisionMembership(a5)
    move.l  #Stage5RoadBarricade_SecondaryBounds, recSecondaryBoundsLocalTop(a5)
    move.l  #Stage5RoadBarricade_PrimaryBounds, recPrimaryBoundsLocalTop(a5)
    move.b  #Stage5RoadBarricade_SolidSideMask, recSolidSideMask(a5)
    move.b  #Stage5RoadBarricade_RenderPriority, recRenderPriorityBucket(a5)
    rts

Stage5RoadBarricade_UpdateStandingOrKnockedAway:
    cmpi.w  #Stage5RoadBarricade_PhaseKnockedAway, Stage5RoadBarricade_LifecyclePhase(a5)
    beq.opt  Stage5RoadBarricade_ApplyGravityAndBlink
    btst  #CollisionPolicy_ReceivedAttackTagBit, recCollisionPolicy(a5)
    bne.opt  Stage5RoadBarricade_BeginKnockAway
    btst  #CollisionStatus_Damage2SubjectBit, recCollisionStatus(a5)
    beq.w  SharedRecordUpdate_ReturnWithoutTransition

Stage5RoadBarricade_BeginKnockAway:
    moveq  #Stage5RoadBarricade_ScorePackedBcd, d0
    jsr  AwardScore.l
    addq.w  #Stage5RoadBarricade_PhaseStep, Stage5RoadBarricade_LifecyclePhase(a5)
    move.l  #Stage5RoadBarricade_InitialMotionY, recMotionY(a5)
    move.l  #Stage5RoadBarricade_InitialMotionX, recMotionX(a5)
    move.b  #CollisionMembership_None, recCollisionMembership(a5)
    move.w  #Stage5RoadBarricade_KnockedAwayRenderState, recRenderState(a5)
    rts

/* Knock-away returns before gravity/blink. Later updates wrap full 16.16 Y
 * motion, render on even frame parity, and hide on odd parity. The scheduler
 * culls the current position before the next pipeline's motion pass; blink
 * changes only display enable, not movement or camera compensation. */
Stage5RoadBarricade_ApplyGravityAndBlink:
    addi.l  #Stage5RoadBarricade_Gravity, recMotionY(a5)
    btst  #SceneFrame_ParityBit, SceneFrameCounter_LowByte.w
    bne.opt  Stage5RoadBarricade_DisableRenderForFrame
Stage5RoadBarricade_EnableRenderForFrame:
    bset  #RecControl_RenderEnabledBit, recRenderState(a5)
    rts
Stage5RoadBarricade_DisableRenderForFrame:
    bclr  #RecControl_RenderEnabledBit, recRenderState(a5)
    rts
