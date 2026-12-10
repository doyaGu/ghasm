/* MODULE OWNERSHIP */
/* @module ancient_ruins_bee $05B396 $05B4DC */
/* @region m68k_code ancient_ruins_bee_update $05B396 $05B4DC */
/* @external AwardScore $0035D6 */
/* @external AppearanceScript_SparkPal0Fade $056450 */
/* @external PickTargetPlayerByRecordAddress $029F04 */
/* @external Random_Next $003630 */
/* END MODULE OWNERSHIP */
/*
 * Hive-emitted Ancient Ruins bee. Phase zero installs its one-damage contact
 * shape; any nonzero phase tracks a selected player with random acceleration.
 * The live bob counter's LOW BYTE bit2 selects +/-1 integer Y and common
 * tiles $6F5/$6F6 (one SAT tile, offsets Y=-4/X=-4). Common DAC0 supplies
 * the stage-entry profile; Bravoo Man's later D680 upload replaces it.
 * The cleanup countdown or contact bit5 converts to a gravity appearance;
 * there is no vitality test, parent link, or private motion integration.
 */

    .section .rom.ancient_ruins_bee,"ax",@progbits

    .global AncientRuinsBee_Update

    .extern AwardScore
    .extern AppearanceScript_SparkPal0Fade
    .extern Random_Next
    .extern PickTargetPlayerByRecordAddress

    .include "../../gnu/game_ram.inc"
#include "../../gnu/objects/collision_fields.inc"
    .include "../../gnu/objects/render_fields.inc"
    .include "../../gnu/objects/record_fields.inc"
    .include "../../gnu/objects/selectors.inc"
    .include "../../gnu/objects/appearance_record_fields.inc"
    .include "../../gnu/hardware/vdp.inc"

    .equ AncientRuinsBee_LifecyclePhase, 0x04
    .equ AncientRuinsBee_InitialLifecyclePhase, 0x00
    .equ AncientRuinsBee_TrackingLifecyclePhase, 0x01
    /* Live WORD at +$48; shared appearance cursor becomes LONG on defeat. */
    .equ AncientRuinsBee_BobbingCounter, 0x48
    .equ AncientRuinsBee_BobbingCounterLowByte, 0x49
    .equ AncientRuinsBee_BobbingDirectionBit, 0x02
    .equ AncientRuinsBee_SteeringRandomMask, 0x3F00
    .equ AncientRuinsBee_LeftSpeedLimit, 0xFFFEC000
    .equ AncientRuinsBee_RightSpeedLimit, 0x00014000
    .equ AncientRuinsBee_UpwardSpeedLimit, 0xFFFF2000 /* @numeric: Q16.16 upward velocity limit (-0.875 px/frame), not RAM */
    .equ AncientRuinsBee_DownwardSpeedLimit, 0x0000C000
    .equ AncientRuinsBee_TargetHeightOffset, 0x0020
    .equ AncientRuinsBee_DefeatReplacementSelector, ObjectSelector_GravityScriptAppearance
    .equ AncientRuinsBee_DefeatScore, 0x0001

/*
 * @input A5.l bee record; both player records remain readable for target service
 * @trash A0 A1 D0 D6 D7
 * @preserve A2 A3 A4 A5 A6 D1 D2 D3 D4 D5
 * @effect bobs/initializes/tracks or replaces self with scored gravity appearance
 * ObjectPoolRetirementCountdown >=0 (including zero) or contact bit5 preempts
 * bob/init/RNG. Otherwise bob occurs before phase-zero init. Init is partial:
 * phase becomes one but motion, fractions, vitality and bob storage survive.
 * Any nonzero phase draws Random_Next once, then uses the address-split target
 * service (neither active -> P1). D7/D6 = first/second RNG byte &63, times256.
 * Speed limits gate BEFORE acceleration, not clamps; equality accelerates
 * left/up but not right/down. All direction/limit branches test native N only.
 * Easy targets Y-32; other difficulties offset only when SceneFrameCounter
 * WORD bit9 is set (BTST on its addressed high BYTE, not alternating frames).
 * Defeat subtracts two from the INTEGER VY word, retaining its fraction,
 * clears membership/phase, installs script and tail-scores BCD one. Renderer
 * consumes the current DAC0-region profile; replacement consumes resident 9000
 * appearance frames and retires on the script terminator. No hardware writes.
 * SP balanced; CCR path-dependent (X/N/Z/V/C may change). Other fields retained.
 * @evidence Confirmed
 */
AncientRuinsBee_Update:
    move.w  ObjectPoolRetirementCountdown.w, d0
    bpl.w  AncientRuinsBee_ConvertToDefeatEffect
    btst  #CollisionStatus_Damage2SubjectBit, recCollisionStatus(a5)
    bne.w  AncientRuinsBee_ConvertToDefeatEffect
    addq.w  #0x1, AncientRuinsBee_BobbingCounter(a5)
    btst  #AncientRuinsBee_BobbingDirectionBit, AncientRuinsBee_BobbingCounterLowByte(a5)
    bne.opt  AncientRuinsBee_BobUpward
    addq.w  #0x1, recScreenY(a5)
    move.w  #0x6F5|VDP_TilePriority|VDP_TilePalette2, recTileAttributes(a5)
    bra.opt  AncientRuinsBee_DispatchLifecycle
AncientRuinsBee_BobUpward:
    subq.w  #0x1, recScreenY(a5)
    move.w  #0x6F6|VDP_TilePriority|VDP_TilePalette2, recTileAttributes(a5)
AncientRuinsBee_DispatchLifecycle:
    move.w  AncientRuinsBee_LifecyclePhase(a5), d0
    bne.opt  AncientRuinsBee_TrackTarget
    addq.w  #AncientRuinsBee_TrackingLifecyclePhase, AncientRuinsBee_LifecyclePhase(a5)
    move.b  #0x70, recRenderPriorityBucket(a5)
    move.w  #RecControl_RenderMovingCameraCulled, recRenderState(a5)
    move.w  #SingleSprite_Size8x8, recSingleSpriteSizeAndLink(a5)
    move.w  #SingleSprite_Center8x8, recSingleSpriteOffsets(a5)
    move.w  #0x1, recDamage(a5)
    move.b  #(1<<CollisionList2Bit|1<<CollisionList3Bit), recCollisionMembership(a5)
    move.l  #RecBounds(-2, -1, -1, 0), recSecondaryBoundsLocalTop(a5)
    move.l  #RecBounds(-6, 5, -6, 6), recPrimaryBoundsLocalTop(a5)
    move.b  #CollisionPolicy_AttackTagMask, recCollisionPolicy(a5)
    rts
AncientRuinsBee_TrackTarget:
    jsr  Random_Next.l
    jsr  PickTargetPlayerByRecordAddress.l
    move.b  RandomState.w, d7
    asl.w  #0x8, d7
    andi.l  #AncientRuinsBee_SteeringRandomMask, d7
    move.b  RandomState_Byte1.w, d6
    asl.w  #0x8, d6
    andi.l  #AncientRuinsBee_SteeringRandomMask, d6
    move.w  recScreenX(a0), d0
    cmp.w  recScreenX(a5), d0
    bpl.opt  AncientRuinsBee_AccelerateRight
    andi.w  #VDP_TileHFlipClearMask, recTileAttributes(a5)
    cmpi.l  #AncientRuinsBee_LeftSpeedLimit, recMotionX(a5)
    bmi.opt  AncientRuinsBee_AdjustVerticalTarget
    sub.l  d7, recMotionX(a5)
    bra.opt  AncientRuinsBee_AdjustVerticalTarget
AncientRuinsBee_AccelerateRight:
    ori.w  #VDP_TileHFlip, recTileAttributes(a5)
    cmpi.l  #AncientRuinsBee_RightSpeedLimit, recMotionX(a5)
    bpl.opt  AncientRuinsBee_AdjustVerticalTarget
    add.l  d7, recMotionX(a5)
AncientRuinsBee_AdjustVerticalTarget:
    move.w  recScreenY(a0), d0
    tst.w  DifficultySetting.w
    beq.opt  AncientRuinsBee_OffsetTargetHeight
    btst  #0x1, SceneFrameCounter.w
    beq.opt  AncientRuinsBee_AccelerateVertical
AncientRuinsBee_OffsetTargetHeight:
    subi.w  #AncientRuinsBee_TargetHeightOffset, d0
AncientRuinsBee_AccelerateVertical:
    cmp.w  recScreenY(a5), d0
    bpl.opt  AncientRuinsBee_AccelerateDown
    cmpi.l  #AncientRuinsBee_UpwardSpeedLimit, recMotionY(a5)
    bmi.opt  AncientRuinsBee_ReturnAfterMotionUpdate
    sub.l  d6, recMotionY(a5)
    rts
AncientRuinsBee_AccelerateDown:
    cmpi.l  #AncientRuinsBee_DownwardSpeedLimit, recMotionY(a5)
    bpl.opt  AncientRuinsBee_ReturnAfterMotionUpdate
    add.l  d6, recMotionY(a5)
AncientRuinsBee_ReturnAfterMotionUpdate:
    rts
AncientRuinsBee_ConvertToDefeatEffect:
    subq.w  #0x2, recMotionY(a5)
    clr.w  AncientRuinsBee_LifecyclePhase(a5)
    move.w  #AncientRuinsBee_DefeatReplacementSelector, recType(a5)
    move.l  #AppearanceScript_SparkPal0Fade, AppearanceRecord_ScriptCursor(a5)
    clr.b  recCollisionMembership(a5)
    moveq  #AncientRuinsBee_DefeatScore, d0
    jmp  AwardScore.l
