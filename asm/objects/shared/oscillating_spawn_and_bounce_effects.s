/* MODULE OWNERSHIP */
/* @module oscillating_spawn_and_bounce_effects $037858 $037DC2 */
/* @region m68k_code oscillating_spawn_controller_update $037858 $03790C */
/* @region pointer_table oscillating_spawn_controller_spawn_phase_dispatch_table $03790C $037910 */
/* @region m68k_code oscillating_spawn_controller_spawn_phase_dispatch_entry $037910 $03791A */
/* @region pointer_table oscillating_spawn_controller_spawn_phase_table $03791A $03792E */
/* @region m68k_code oscillating_spawn_controller_spawn_phases $03792E $037AEC */
/* @region structured_data oscillating_spawn_controller_spawn_count_by_rank $037AEC $037AFC */
/* @region m68k_code oscillating_spawn_controller_spawn_phase $037AFC $037BF4 */
/* @region pointer_table gravity_bounce_body_bounce_phase_table $037BF4 $037C08 */
/* @region m68k_code gravity_bounce_body_bounce_phases $037C08 $037D48 */
/* @region pointer_table blink_rise_effect_blink_phase_table $037D48 $037D54 */
/* @region m68k_code blink_rise_effect_blink_phases $037D54 $037DC2 */
/* @external Angle_FromDeltaXY $003202 */
/* @external AwardScore $0035D6 */
/* @external FindFreeRecord_CE00 $055F6A */
/* @external MapCollision_QueryPoint $00B95A */
/* @external PickTargetPlayerByFrameBit $029E9C */
/* @external SineCycleLong $05818C */
/* @external CosineCycleLong $0581AC */
/* @external PackedSpriteAnimation_PackedBankA_69 $0E06E4 */
/* @external PackedSpriteAnimation_OscillatingSpawnAndBounceEffects_02 $0E0718 */
/* @external PackedSpriteAnimation_OscillatingSpawnAndBounceEffects_03 $0E0760 */
/* @external PackedSpriteAnimation_OscillatingSpawnAndBounceEffects_04 $0E0774 */
/* @external PackedSpriteAnimation_OscillatingSpawnAndBounceEffects_01 $0E07A8 */
/* END MODULE OWNERSHIP */
/*
 * Oscillating spawn controller ($0088) and the two records it becomes in place,
 * GravityBounceBody ($00B0) and BlinkRiseEffect ($0200): a hand-off stores the
 * new selector, resets +$04 and jumps to the new update without returning to the
 * dispatcher. PlacementSpawnCycleController's tertiary pattern places $0088 with
 * every other field zero. The controller drifts, picks motions from
 * SineCycleLong/CosineCycleLong, and fires aimed BouncingOrbAttack ($0090)
 * rounds; with no rounds left it leaves as BlinkRiseEffect.
 * A player contact ($A400/$A600 link) awards packed-BCD $0030 (30 points) and becomes
 * GravityBounceBody; that path is read from the code only (a synthesized record
 * is released by the collision engine first). Defeat awards 30 points and
 * becomes PairedRadialEmitter, FourChildOrbitEmitter or BouncingChildBurstEmitter
 * by RandomState & $1E (13:1:2 of 16). Scene scratch $FFFF8080 stays numeric:
 * bit 0 defeats, bit 1 sends an unflagged record off as BlinkRiseEffect.
 * Entries take A5 = own record, preserve D3-D7 and A2-A6, have no public CCR
 * result and make no direct hardware writes.
 */

    .section .rom.oscillating_spawn_and_bounce_effects,"ax",@progbits
    .global OscillatingSpawnController_Update
    .global GravityBounceBody_Update
    .global BlinkRiseEffect_Update

    .extern Angle_FromDeltaXY
    .extern AwardScore
    .extern FindFreeRecord_CE00
    .extern MapCollision_QueryPoint
    .extern PickTargetPlayerByFrameBit
    .extern SineCycleLong
    .extern CosineCycleLong
    .extern PackedSpriteAnimation_PackedBankA_69
    .extern PackedSpriteAnimation_OscillatingSpawnAndBounceEffects_02
    .extern PackedSpriteAnimation_OscillatingSpawnAndBounceEffects_03
    .extern PackedSpriteAnimation_OscillatingSpawnAndBounceEffects_04
    .extern PackedSpriteAnimation_OscillatingSpawnAndBounceEffects_01

    .include "../../gnu/shared_routines.inc"
    .include "../../gnu/game_ram.inc"
    .include "../../gnu/objects/render_fields.inc"
#include "../../gnu/objects/collision_fields.inc"
    .include "../../gnu/objects/record_fields.inc"
    .include "../../gnu/objects/selectors.inc"
    .include "../../gnu/objects/paired_radial_emitter_fields.inc"
    .include "../../gnu/hardware/vdp.inc"

    /* Type-specific views of the three phase machines and their record unions. */
    .equ OscSpawn_Phase, 0x04
    .equ OscSpawn_PhaseInit, 0x00
    .equ OscSpawn_PhaseSelProf, 0x04
    .equ OscSpawn_PhaseHoldProf, 0x08
    .equ OscSpawn_PhasePrepEmit, 0x0C
    .equ OscSpawn_PhaseEmit, 0x10
    .equ OscSpawn_DispatchOff, 0x06
    /* Frames to keep the chosen motion.  (The aimed angle goes into the child's own +$48.) */
    .equ OscSpawn_MotionTimer, 0x48
    /* Emission rounds still to fire, 0 or 1 at spawn; negative ends the controller. */
    .equ OscSpawn_RoundsLeft, 0x4A
    /* Delay before an emission round; the producer leaves it 0 and nothing reloads it, so it never delays. */
    .equ OscSpawn_EmitDelay, 0x4C
    .equ OscSpawn_SelTimer, 0x4E
    .equ OscSpawn_SpawnCount, 0x50
    .equ OscSpawn_SpawnInt, 0x52
    .equ OscSpawn_UpdateCnt, 0x54
    /* The word at +$56 overlaps OrientationFlags (+$57): storing $20 here also clears flag bits 0-2.
     * No reader of the word was found in this module. */
    .equ OscSpawn_ChildAnimPh, 0x56
    .equ OscSpawn_OrientFlags, 0x57
    .equ OscSpawn_NoBlinkBit, 0 /* set: ignore the global blink-rise conversion */
    .equ OscSpawn_NoVertBobBit, 1
    .equ OscSpawn_AltMapBit, 2 /* mid-angle motion uses the alternate frame */
    .equ OscSpawn_OscTimer, 0x58
    .equ OscSpawn_TileBase, 0x06D6
    .equ AimedChild_Angle, 0x48
    .equ GravityBounceBody_BouncePhase, 0x04
    .equ GravBounce_PhaseInit, 0x00
    .equ GravBounce_PhaseAwait, 0x04
    .equ GravityBounceBody_BouncePhase_Ascend, 0x08
    .equ GravBounce_PhaseDesc, 0x0C
    .equ GravBounce_PhaseFall, 0x10
    .equ BlinkRiseEffect_BlinkPhase, 0x04
    .equ BlinkRise_PhaseInit, 0x00
    .equ BlinkRise_PhaseCount, 0x04
    .equ BlinkRiseEffect_BlinkPhase_Rise, 0x08
    /* +$48 counts the visual hold; +$49 is its high-byte orientation view. */
    .equ BlinkRiseEffect_BlinkTimer, 0x48
    .equ BlinkRiseEffect_OrientationFlagsByte, 0x49
    .equ BlinkRiseEffect_OrientationFlagBit, 0x01

    /* Packed mapping assets selected by the oscillation, bounce, and rise phases. */
    .equ OscSpawn_DefAnim, PackedSpriteAnimation_PackedBankA_69
    .equ OscSpawn_AltAnim, PackedSpriteAnimation_OscillatingSpawnAndBounceEffects_01
    .equ OscSpawn_BaseAnim, PackedSpriteAnimation_OscillatingSpawnAndBounceEffects_04
    .equ OscSpawn_SelAnim, PackedSpriteAnimation_OscillatingSpawnAndBounceEffects_02
    .equ GravBounce_InitAnim, PackedSpriteAnimation_OscillatingSpawnAndBounceEffects_03

/*
 * One frame of the oscillating controller: drift, handle flags, hits and defeat, then run
 * the spawn phase.  May convert the record in place (GravityBounceBody, BlinkRiseEffect, a
 * defeat emitter) and then continue in the new handler.
 * @input A5.l record, selector $0088, spawn phase $00..$10 in steps of 4
 * @trash D0 D1 D2 A0 A1
 * @effect may allocate one BouncingOrbAttack record per emission interval; awards score on defeat or hit
 * @evidence Observed
 */
OscillatingSpawnController_Update:
    addq.w  #0x1, OscSpawn_UpdateCnt(a5)
    move.w  recVitality(a5), d0
    bmi.w  OscillatingSpawnController_HandleDefeat
    btst  #0x0, (SceneWorkspace8000+0x80).w
    beq.opt  OscillatingSpawnController_CheckGlobalModeFlags
    move.w  #0xffff, recVitality(a5)
    bra.opt  OscillatingSpawnController_HandleCollisionAndMotion
OscillatingSpawnController_CheckGlobalModeFlags:
    btst  #0x1, (SceneWorkspace8000+0x80).w
    beq.opt  OscillatingSpawnController_HandleCollisionAndMotion
    btst  #OscSpawn_NoBlinkBit, OscSpawn_OrientFlags(a5)
    beq.w  OscillatingSpawnController_ConvertToBlinkRiseEffect
OscillatingSpawnController_HandleCollisionAndMotion:
    btst  #CollisionStatus_MutualSubjectBit, recCollisionStatus(a5)
    beq.opt  OscillatingSpawnController_ApplyVerticalOscillation
    bclr  #CollisionStatus_MutualSubjectBit, recCollisionStatus(a5)
    move.w  recCollisionLink42(a5), d0
    beq.opt  OscillatingSpawnController_ApplyVerticalOscillation
    cmpi.w  #Player1Record, d0
    beq.opt  OscillatingSpawnController_AwardScoreAndConvertToGravityBounceBody
    cmpi.w  #Player2Record, d0
    bne.w  OscillatingSpawnController_HandleDefeat
OscillatingSpawnController_AwardScoreAndConvertToGravityBounceBody:
    moveq  #48, d0 /* 30 pts (BCD: 0x30) */
    jsr  AwardScore.l
    move.w  #ObjectSelector_GravityBounceBody, recType(a5)
    move.w  #GravBounce_PhaseInit, GravityBounceBody_BouncePhase(a5)
    jmp  GravityBounceBody_Update(pc)
    vanilla_nop
OscillatingSpawnController_ApplyVerticalOscillation:
    btst  #OscSpawn_NoVertBobBit, OscSpawn_OrientFlags(a5)
    bne.opt  OscillatingSpawnController_DispatchSpawnPhase
    subq.w  #0x1, OscSpawn_OscTimer(a5)
    bpl.opt  OscillatingSpawnController_OscillateDown
    cmpi.w  #0xfff8, OscSpawn_OscTimer(a5)
    bpl.opt  OscillatingSpawnController_OscillateUp
    move.w  #0x9, OscSpawn_OscTimer(a5)
OscillatingSpawnController_OscillateUp:
    subi.l  #0x8000, recScreenY(a5)
    bra.opt  OscillatingSpawnController_DispatchSpawnPhase
OscillatingSpawnController_OscillateDown:
    addi.l  #0x8000, recScreenY(a5)
OscillatingSpawnController_DispatchSpawnPhase:
    movea.w  OscSpawn_DispatchOff(a5), a0
    movea.l  OscillatingSpawnController_SpawnPhaseDispatchTable(pc, a0.w), a0
    jmp  (a0)

OscillatingSpawnController_SpawnPhaseDispatchTable:
    .4byte  OscillatingSpawnController_DispatchSpawnPhaseEntry /* spawn phase dispatch $00 */

OscillatingSpawnController_DispatchSpawnPhaseEntry:
    movea.w  OscSpawn_Phase(a5), a0
    movea.l  OscillatingSpawnController_SpawnPhaseTable(pc, a0.w), a0
    jmp  (a0)

OscillatingSpawnController_SpawnPhaseTable:
    .4byte  OscillatingSpawnController_InitializeSpawnPattern /* initialize phase $00 */
    .4byte  OscillatingSpawnController_SelectOscillationProfile /* select phase $04 */
    .4byte  OscillatingSpawnController_HoldOscillationProfile /* hold phase $08 */
    .4byte  OscillatingSpawnController_PrepareChildEmission /* prepare phase $0C */
    .4byte  OscillatingSpawnController_EmitAimedChildren /* emit phase $10 */

OscillatingSpawnController_InitializeSpawnPattern:
    addq.w  #0x4, OscSpawn_Phase(a5)
    move.w  #RecControl_RenderMovingTimedPackedCameraCulled|1<<RecRenderPosition_SuppressShakeBit, recRenderState(a5)
    move.w  #OscSpawn_TileBase, recTileAttributes(a5)
    move.l  #OscSpawn_DefAnim, recMappingFrame(a5)
    move.b  #0x84, recRenderPriorityBucket(a5)
    move.l  #RecBounds(-8, 8, -4, 4), recSecondaryBoundsLocalTop(a5)
    move.l  #RecBounds(-8, 8, -4, 4), recPrimaryBoundsLocalTop(a5)
    move.b  #(1<<CollisionList2Bit|1<<CollisionList4Bit|1<<CollisionList6Bit), recCollisionMembership(a5)
    move.w  RandomState.w, d0
    move.w  d0, d1
    andi.w  #0x3, d0
    addq.w  #0x2, d0
    move.w  d0, OscSpawn_SelTimer(a5)
    andi.w  #0x1, d1
    move.w  d1, OscSpawn_RoundsLeft(a5)
    move.w  SceneFrameCounter.w, d0
    move.w  d0, d1
    andi.w  #0x3f, d0
    addi.w  #0xa0, d0
    move.w  d0, recScreenY(a5)
    andi.w  #0x2, d1
    bne.opt  OscillatingSpawnController_InitializeAtLeftEdge
    move.w  #0x1c0, recScreenX(a5)
    rts
OscillatingSpawnController_InitializeAtLeftEdge:
    move.w  #0x80, recScreenX(a5)
    rts
/*
 * Near an edge take a fixed quarter turn for 8 frames (X >= $180 -> $40,
 * X < $C0 -> $00, Y < $B8 -> $20, Y >= $110 -> $60); otherwise count down the
 * selection timer and pick a random motion for 20..27 frames, or start an
 * emission round once the timer runs out.
 */
OscillatingSpawnController_SelectOscillationProfile:
    move.w  #0x8, OscSpawn_MotionTimer(a5)
    cmpi.w  #0x180, recScreenX(a5)
    bpl.w  OscillatingSpawnController_SelectMotionIndex_40
    cmpi.w  #0xc0, recScreenX(a5)
    bmi.w  OscillatingSpawnController_SelectMotionIndex_00
    cmpi.w  #0xb8, recScreenY(a5)
    bmi.w  OscillatingSpawnController_SelectMotionIndex_20
    cmpi.w  #0x110, recScreenY(a5)
    bpl.w  OscillatingSpawnController_SelectMotionIndex_60
    subq.w  #0x1, OscSpawn_SelTimer(a5)
    bpl.opt  OscillatingSpawnController_ChooseRandomMotion
    subq.w  #0x1, OscSpawn_RoundsLeft(a5)
    bmi.w  OscillatingSpawnController_ConvertToBlinkRiseEffect
    move.w  #OscSpawn_PhasePrepEmit, OscSpawn_Phase(a5)
    move.w  OscSpawn_UpdateCnt(a5), d0
    andi.w  #0x7, d0
    move.w  d0, OscSpawn_SelTimer(a5)
    move.w  #0x20, OscSpawn_ChildAnimPh(a5)
    move.w  #0x0, recWordMappingTimer(a5)
    btst  #OscSpawn_AltMapBit, OscSpawn_OrientFlags(a5)
    beq.opt  OscillatingSpawnController_SelectBaseMappingFrame
    move.l  #OscSpawn_AltAnim, recMappingFrame(a5)
    rts
OscillatingSpawnController_SelectBaseMappingFrame:
    move.l  #OscSpawn_BaseAnim, recMappingFrame(a5)
    rts
OscillatingSpawnController_ChooseRandomMotion:
    move.w  RandomState.w, d0
    move.w  d0, d1
    andi.w  #0x7c, d0
    andi.w  #0x7, d1
    addi.w  #0x14, d1
    move.w  d1, OscSpawn_MotionTimer(a5)
OscillatingSpawnController_ApplySelectedMotion:
    addq.w  #0x4, OscSpawn_Phase(a5)
    movea.l  #SineCycleLong, a0
    movea.l  #CosineCycleLong, a1
    move.l  (a0, d0.w), d1
    move.l  (a1, d0.w), d2
    move.l  d1, recMotionY(a5)
    move.l  d2, recMotionX(a5)
    move.w  #0x0, recWordMappingTimer(a5)
    cmpi.w  #0x20, d0
    bmi.opt  OscillatingSpawnController_SelectDefaultMappingFrame
    cmpi.w  #0x60, d0
    bpl.opt  OscillatingSpawnController_SelectDefaultMappingFrame
    move.l  #OscSpawn_SelAnim, recMappingFrame(a5)
    bset  #OscSpawn_AltMapBit, OscSpawn_OrientFlags(a5)
    rts
OscillatingSpawnController_SelectDefaultMappingFrame:
    move.l  #OscSpawn_DefAnim, recMappingFrame(a5)
    bclr  #OscSpawn_AltMapBit, OscSpawn_OrientFlags(a5)
    rts
OscillatingSpawnController_SelectMotionIndex_00:
    move.w  #0x0, d0
    bra.opt  OscillatingSpawnController_ApplySelectedMotion
OscillatingSpawnController_SelectMotionIndex_40:
    move.w  #0x40, d0
    bra.opt  OscillatingSpawnController_ApplySelectedMotion
OscillatingSpawnController_SelectMotionIndex_60:
    move.w  #0x60, d0
    bra.opt  OscillatingSpawnController_ApplySelectedMotion
OscillatingSpawnController_SelectMotionIndex_20:
    move.w  #0x20, d0
    bra.opt  OscillatingSpawnController_ApplySelectedMotion
OscillatingSpawnController_HoldOscillationProfile:
    subq.w  #0x1, OscSpawn_MotionTimer(a5)
    bne.opt  OscillatingSpawnController_HoldOscillationProfile_Return
    subq.w  #0x4, OscSpawn_Phase(a5)
    move.l  #0x0, recMotionX(a5)
    move.l  #0x0, recMotionY(a5)
OscillatingSpawnController_HoldOscillationProfile_Return:
    rts
OscillatingSpawnController_PrepareChildEmission:
    subq.w  #0x1, OscSpawn_EmitDelay(a5)
    bpl.opt  OscillatingSpawnController_PrepareChildEmission_Return
    addq.w  #0x4, OscSpawn_Phase(a5)
    movea.l  #OscillatingSpawnController_ChildSpawnCountByRunningRank, a0
    move.w  RunningRank.w, d0
    move.w  (a0, d0.w), OscSpawn_SpawnCount(a5)
    move.w  #0xf, OscSpawn_SpawnInt(a5)
OscillatingSpawnController_PrepareChildEmission_Return:
    rts

/*
 * RunningRank selects the number of aimed children one emission phase fires:
 * one for the four lowest ranks, then two through five.
 */
OscillatingSpawnController_ChildSpawnCountByRunningRank:
    .2byte  0x0001
    .2byte  0x0001
    .2byte  0x0001
    .2byte  0x0001
    .2byte  0x0002
    .2byte  0x0003
    .2byte  0x0004
    .2byte  0x0005

/*
 * One aimed child at the end of each 16-frame interval; the round ends one
 * interval after the last child, back in the select phase.
 */
OscillatingSpawnController_EmitAimedChildren:
    subq.w  #0x1, OscSpawn_SpawnInt(a5)
    bpl.opt  OscillatingSpawnController_EmitAimedChildren_Return
    subq.w  #0x1, OscSpawn_SpawnCount(a5)
    bpl.opt  OscillatingSpawnController_EmitAimedChildren_SpawnOne
    move.w  #OscSpawn_PhaseSelProf, OscSpawn_Phase(a5)
    move.w  #0x0, recWordMappingTimer(a5)
    btst  #OscSpawn_AltMapBit, OscSpawn_OrientFlags(a5)
    beq.opt  OscillatingSpawnController_EmitAimedChildren_SelectDefaultFrame
    move.l  #OscSpawn_SelAnim, recMappingFrame(a5)
    rts
OscillatingSpawnController_EmitAimedChildren_SelectDefaultFrame:
    move.l  #OscSpawn_DefAnim, recMappingFrame(a5)
    rts
OscillatingSpawnController_EmitAimedChildren_SpawnOne:
    move.w  #0xf, OscSpawn_SpawnInt(a5)
    jsr  PickTargetPlayerByFrameBit.l
    move.w  recScreenX(a0), d0
    move.w  recScreenY(a0), d1
    sub.w  recScreenX(a5), d0
    sub.w  recScreenY(a5), d1
    jsr  Angle_FromDeltaXY.l
    asr.w  #0x8, d2
    asr.w  #0x1, d2
    andi.w  #0x7c, d2
    jsr  FindFreeRecord_CE00.l
    bne.opt  OscillatingSpawnController_EmitAimedChildren_Return
    move.w  #ObjectSelector_BouncingOrbAttack, recType(a0)
    move.w  d2, AimedChild_Angle(a0)
    move.w  recScreenX(a5), recScreenX(a0)
    move.w  recScreenY(a5), recScreenY(a0)
    addq.w  #0x4, recScreenY(a0)
OscillatingSpawnController_EmitAimedChildren_Return:
    rts
OscillatingSpawnController_HandleDefeat:
    moveq  #48, d0 /* 30 pts (BCD: 0x30) */
    jsr  AwardScore.l
    moveq  #0, d0
    move.w  d0, OscSpawn_Phase(a5)
    move.w  d0, recRenderState(a5)
    move.b  d0, recCollisionMembership(a5)
    move.b  #CollisionPolicy_None, recCollisionPolicy(a5)
    move.w  RandomState.w, d1
    andi.w  #0x1e, d1
    subi.w  #0x1a, d1
    bmi.opt  OscillatingSpawnController_ConvertDefeatToPairedRadialBurst
    beq.opt  OscillatingSpawnController_ConvertDefeatToBurstTail
    move.w  #ObjectSelector_BouncingChildBurstEmitter, recType(a5)
    rts
OscillatingSpawnController_ConvertDefeatToPairedRadialBurst:
    move.w  #ObjectSelector_PairedRadialEmitter, recType(a5)
    move.w  #0x60, PairedRadialEmitter_AnglePhase(a5)
    move.w  #0x6, PairedRadialEmitter_LastChildIndex(a5)
    move.w  RandomState.w, d0
    andi.w  #0x4, d0
    addi.w  #0xc, d0
    move.w  d0, PairedRadialEmitter_AngleStep(a5)
    rts
OscillatingSpawnController_ConvertDefeatToBurstTail:
    move.w  #ObjectSelector_FourChildOrbitEmitter, recType(a5)
    rts
/*
 * One frame of the bouncing body: wait for the activation contact (collision
 * policy bit 4; without it the body defeats itself next frame), rise under
 * +0.25 per frame, fall until the map is hit, bounce with X motion halved and
 * Y motion -3, then defeat once the last rise ends.
 * @input A5.l record, selector $00B0, bounce phase $00..$10 in steps of 4
 * @trash A0 A1 D0 D1 D2
 * @effect map queries above and below the record; no allocation; negative vitality takes the controller's defeat path (30 points, in-place defeat emitter)
 * @evidence Observed
 */
GravityBounceBody_Update:
    move.w  recVitality(a5), d0
    bmi.opt  OscillatingSpawnController_HandleDefeat
    movea.w  GravityBounceBody_BouncePhase(a5), a0
    movea.l  GravityBounceBody_BouncePhaseTable(pc, a0.w), a0
    jmp  (a0)

GravityBounceBody_BouncePhaseTable:
    .4byte  GravityBounceBody_InitializeBounceShell /* initialize phase $00 */
    .4byte  GravityBounceBody_AwaitActivationContact /* contact-wait phase $04 */
    .4byte  GravityBounceBody_AscendAndCheckCollision /* arc-up phase $08 */
    .4byte  GravityBounceBody_DescendAndCheckCollision /* arc-down phase $0C */
    .4byte  GravityBounceBody_FinalFallAfterBounce /* final-fall phase $10 */

GravityBounceBody_InitializeBounceShell:
    addq.w  #0x4, GravityBounceBody_BouncePhase(a5)
    move.w  #0x0, recWordMappingTimer(a5)
    move.l  #GravBounce_InitAnim, recMappingFrame(a5)
    move.w  #RecControl_RenderMovingTimedPackedCameraCulled|1<<RecRenderPosition_SuppressShakeBit, recRenderState(a5)
    ori.w  #VDP_TileVFlip, recTileAttributes(a5)
    move.b  #CollisionMembership_None, recCollisionMembership(a5)
    rts
GravityBounceBody_AwaitActivationContact:
    bclr  #CollisionPolicy_HeldBit, recCollisionPolicy(a5)
    bne.opt  GravityBounceBody_AwaitActivationContact_Return
    btst  #CollisionPolicy_ReceivedAttackTagBit, recCollisionPolicy(a5)
    bne.opt  GravityBounceBody_ActivateBounceAfterContact
    move.w  #0xffff, recVitality(a5)
    rts
GravityBounceBody_ActivateBounceAfterContact:
    addq.w  #0x4, GravityBounceBody_BouncePhase(a5)
    move.w  #0xa, recDamage(a5)
    move.w  recCollisionLink42(a5), d0
    cmpi.w  #Player1Record, d0
    beq.opt  GravityBounceBody_SelectAlternateContactFlags
    cmpi.w  #Player2Record, d0
    beq.opt  GravityBounceBody_SelectAlternateContactFlags
    move.l  #RecBounds(-8, 8, -4, 4), recSecondaryBoundsLocalTop(a5)
    move.l  #RecBounds(-8, 8, -4, 4), recPrimaryBoundsLocalTop(a5)
    move.b  #(1<<CollisionList3Bit|1<<CollisionList6Bit), recCollisionMembership(a5)
    rts
GravityBounceBody_SelectAlternateContactFlags:
    move.l  #RecBounds(-8, 8, -4, 4), recSecondaryBoundsLocalTop(a5)
    move.l  #RecBounds(-8, 8, -4, 4), recPrimaryBoundsLocalTop(a5)
    move.b  #(1<<CollisionList1Bit|1<<CollisionList6Bit), recCollisionMembership(a5)
GravityBounceBody_AwaitActivationContact_Return:
    rts
GravityBounceBody_AscendAndCheckCollision:
    addi.l  #0x4000, recMotionY(a5)
    bmi.opt  GravityBounceBody_AscendAndCheckCollision_CheckMap
    addq.w  #0x4, GravityBounceBody_BouncePhase(a5)
GravityBounceBody_AscendAndCheckCollision_CheckMap:
    move.w  recScreenX(a5), d0
    move.w  recScreenY(a5), d1
    subq.w  #0x8, d1
    jsr  MapCollision_QueryPoint.l
    beq.opt  GravityBounceBody_AscendAndCheckCollision_Return
    cmpi.w  #0x30, d2
    bmi.opt  GravityBounceBody_MarkBounceBodyDefeated
GravityBounceBody_AscendAndCheckCollision_Return:
    rts
GravityBounceBody_DescendAndCheckCollision:
    move.l  recMotionY(a5), d0
    cmpi.l  #0x60000, d0
    bpl.opt  GravityBounceBody_DescendAndCheckCollision_CheckMap
    addi.l  #0x4000, d0
    move.l  d0, recMotionY(a5)
GravityBounceBody_DescendAndCheckCollision_CheckMap:
    move.w  recScreenX(a5), d0
    move.w  recScreenY(a5), d1
    addi.w  #0xc, d1
    jsr  MapCollision_QueryPoint.l
    beq.opt  GravityBounceBody_DescendAndCheckCollision_Return
    addq.w  #0x4, GravityBounceBody_BouncePhase(a5)
    move.b  #CollisionMembership_None, recCollisionMembership(a5)
    move.l  recMotionX(a5), d0
    asr.l  #0x1, d0
    move.l  d0, recMotionX(a5)
    move.l  #-0x30000, recMotionY(a5)
    move.w  #0x0, recWordMappingTimer(a5)
    move.l  #OscSpawn_DefAnim, recMappingFrame(a5)
GravityBounceBody_DescendAndCheckCollision_Return:
    rts
GravityBounceBody_FinalFallAfterBounce:
    addi.l  #0x4000, recMotionY(a5)
    bmi.opt  GravityBounceBody_FinalFallAfterBounce_Return
GravityBounceBody_MarkBounceBodyDefeated:
    move.w  #0xffff, recVitality(a5)
GravityBounceBody_FinalFallAfterBounce_Return:
    rts
OscillatingSpawnController_ConvertToBlinkRiseEffect:
    move.w  #ObjectSelector_BlinkRiseEffect, recType(a5)
    move.w  #BlinkRise_PhaseInit, BlinkRiseEffect_BlinkPhase(a5)
/*
 * One frame of the blink-and-rise effect: hold and flicker for 16 frames, then
 * rise 6 pixels per frame until the object engine culls the record.
 * @input A5.l record, selector $0200, blink phase $00..$08 in steps of 4
 * @trash A0
 * @effect own render, mapping, motion and orientation fields; no allocation
 * @evidence Observed
 */
BlinkRiseEffect_Update:
    movea.w  BlinkRiseEffect_BlinkPhase(a5), a0
    movea.l  BlinkRiseEffect_BlinkPhaseTable(pc, a0.w), a0
    jmp  (a0)

BlinkRiseEffect_BlinkPhaseTable:
    .4byte  BlinkRiseEffect_InitializeBlinkHold /* initialize-hold phase */
    .4byte  BlinkRiseEffect_BlinkCountdownAndOrient /* blink-countdown phase */
    .4byte  BlinkRiseEffect_RiseUntilOffscreen /* rise phase */

BlinkRiseEffect_InitializeBlinkHold:
    move.w  #BlinkRise_PhaseCount, BlinkRiseEffect_BlinkPhase(a5)
    move.b  #CollisionMembership_None, recCollisionMembership(a5)
    move.w  #0x0, recWordMappingTimer(a5)
    move.l  #GravBounce_InitAnim, recMappingFrame(a5)
    move.w  #RecControl_RenderPacked|RecControl_TimedMapping|RecControl_ApplyMotionY|RecControl_CullOutsideExtendedBounds|RecControl_CameraLinked|1<<RecRenderPosition_SuppressShakeBit, recRenderState(a5)
    move.l  #0x0, recMotionY(a5)
    move.w  #0x10, BlinkRiseEffect_BlinkTimer(a5)
BlinkRiseEffect_RiseUntilOffscreen:
    rts
BlinkRiseEffect_BlinkCountdownAndOrient:
    subq.w  #0x1, BlinkRiseEffect_BlinkTimer(a5)
    bpl.opt  BlinkRiseEffect_ApplyBlinkOrientation
    addq.w  #0x4, BlinkRiseEffect_BlinkPhase(a5)
    move.l  #-0x60000, recMotionY(a5)
    move.l  #OscSpawn_DefAnim, recMappingFrame(a5)
    move.w  #0x0, recWordMappingTimer(a5)
    rts
BlinkRiseEffect_ApplyBlinkOrientation:
    btst  #BlinkRiseEffect_OrientationFlagBit, BlinkRiseEffect_OrientationFlagsByte(a5)
    bne.opt  BlinkRiseEffect_ClearHorizontalFlip
    bset  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    rts
BlinkRiseEffect_ClearHorizontalFlip:
    bclr  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    rts
