/* MODULE OWNERSHIP */
/* @module ancient_ruins_pinky_roader_approach_controller $05B4DC $05BAE0 */
/* @region m68k_code ancient_ruins_pinky_roader_approach_controller_update $05B4DC $05B4E6 */
/* @region pointer_table ancient_ruins_pinky_roader_approach_controller_phase_dispatch_table $05B4E6 $05B51E */
/* @region m68k_code ancient_ruins_pinky_roader_approach_controller_initialize_records $05B51E $05B596 */
/* @region m68k_code ancient_ruins_pinky_roader_approach_controller_select_offset $05B596 $05B5DE */
/* @region m68k_code ancient_ruins_pinky_roader_approach_controller_emit_record $05B5DE $05B5EE */
/* @region m68k_code ancient_ruins_pinky_roader_approach_controller_begin_wave $05B5EE $05B616 */
/* @region m68k_code ancient_ruins_pinky_roader_approach_controller_advance_progress $05B616 $05B652 */
/* @region structured_data ancient_ruins_pinky_roader_approach_controller_progress_steps $05B652 $05B662 */
/* @region m68k_code ancient_ruins_pinky_roader_approach_controller_hold_progress $05B662 $05B67E */
/* @region m68k_code ancient_ruins_pinky_roader_approach_controller_emit_burst $05B67E $05B6AC */
/* @region m68k_code ancient_ruins_pinky_roader_approach_controller_begin_angle_sweep $05B6AC $05B6D6 */
/* @region m68k_code ancient_ruins_pinky_roader_approach_controller_advance_angle_sweep $05B6D6 $05B6E2 */
/* @region m68k_code ancient_ruins_pinky_roader_approach_controller_wait_scene_event $05B6E2 $05B766 */
/* @region m68k_code ancient_ruins_pinky_roader_approach_controller_wait_record_anchors $05B766 $05B7AA */
/* @region m68k_code ancient_ruins_pinky_roader_approach_controller_rewind_angle $05B7AA $05B7D4 */
/* @region m68k_code ancient_ruins_pinky_roader_approach_controller_complete_reset $05B7D4 $05B81C */
/* @region m68k_code ancient_ruins_pinky_roader_approach_controller_update_records $05B81C $05B8A2 */
/* @region m68k_code ancient_ruins_pinky_roader_approach_controller_advance_angle_history $05B8A2 $05B8C0 */
/* @region m68k_code ancient_ruins_pinky_roader_approach_controller_aim_records $05B8C0 $05B920 */
/* @region m68k_code ancient_ruins_pinky_roader_approach_controller_set_render_flag $05B920 $05B93C */
/* @region m68k_code ancient_ruins_pinky_roader_approach_controller_retire_records $05B93C $05B954 */
/* @region m68k_code ancient_ruins_pinky_roader_approach_controller_spawn_record $05B954 $05B9EC */
/* @region structured_data ancient_ruins_pinky_roader_approach_controller_spawn_parameters $05B9EC $05B9F8 */
/* @region m68k_code ancient_ruins_pinky_roader_approach_controller_enable_attack_anchor_collision $05B9F8 $05BA1C */
/* @region m68k_code ancient_ruins_pinky_roader_approach_controller_disable_attack_anchor_collision $05BA1C $05BA24 */
/* @region m68k_code ancient_ruins_pinky_roader_approach_controller_update_progress_timer $05BA24 $05BA58 */
/* @region structured_data ancient_ruins_pinky_roader_approach_controller_formation_tables $05BA58 $05BA76 */
/* @region m68k_code ancient_ruins_pinky_roader_approach_controller_advance_animation $05BA76 $05BA9C */
/* @region m68k_code ancient_ruins_pinky_roader_approach_controller_update_orientation_flags $05BA9C $05BAE0 */
/* @external Angle_FromDeltaXY $003202 */
/* @external SineTable $02977C */
/* @external CosineTable $0297FC */
/* @external FindFreeRecord_D400 $055FC0 */
/* @external PinkyRoaderApproachController_DefaultPackedFrame $0E1636 */
/* @external PinkyRoaderApproachController_BurstPackedFrame $0E163C */
/* @external PinkyRoaderApproachController_LatePhasePackedFrame $0E1642 */
/* @external PickTargetPlayerByFrameBit $029E9C */
/* @external SoundCommandQueue_Enqueue $003196 */
/* @external VdpVram_ClearPlaneB $002F18 */
/* END MODULE OWNERSHIP */
/*
 * Ancient Ruins Pinky Roader approach, placed in C980 at ($1AC0,$0730).
 * A radial trail grows, holds, bursts and sweeps; three fixed Soldiers gate
 * withdrawal, then the same root becomes the fight controller. Init, aim and
 * retirement cover CB00..CDA0; geometry covers CB60..CE00 instead. CE00 is a
 * retained-state input, not a ninth initialized/retired member.
 * Formation tiles reuse BravooMan_BodyTiles ($6B4..$6FF); two flashing debris
 * variants use the stage's shared $3FA0 upload ($1FD..$1FF). No tile upload is
 * submitted here. The init path directly clears Plane B VRAM.
 */

    .section .rom.ancient_ruins_pinky_roader_approach_controller,"ax",@progbits

    .global PinkyRoaderApproachController_Update

    .extern Angle_FromDeltaXY
    .extern VdpVram_ClearPlaneB
    .extern SoundCommandQueue_Enqueue
    .extern PinkyRoaderApproachController_DefaultPackedFrame
    .extern PinkyRoaderApproachController_BurstPackedFrame
    .extern PinkyRoaderApproachController_LatePhasePackedFrame
    .extern FindFreeRecord_D400
    .extern PickTargetPlayerByFrameBit

    .extern SineTable
    .extern CosineTable
    .include "../../gnu/game_ram.inc"
    .include "../../gnu/objects/record_fields.inc"
    .include "../../gnu/objects/render_fields.inc"
    .include "../../gnu/objects/collision_fields.inc"
    .include "../../gnu/objects/selectors.inc"
    .include "../../gnu/objects/effect_fields.inc"
    .include "../../gnu/hardware/vdp.inc"
    .include "../../gnu/sound/sound_control.inc"

    .equ PinkyAppr_FormAnchor, 0xCB00
    .equ PinkyAppr_FirstTrail, 0xCB60
    .equ PinkyAppr_AtkAnchor, 0xCDA0
    .equ PinkyAppr_PrevTrail, 0xCD40
    .equ PinkyAppr_SoldierL, 0xCE60
    .equ PinkyAppr_SoldierM, 0xCEC0
    .equ PinkyAppr_SoldierR, 0xCF20
    /* Soldier +06 selects the eight-byte variant row, not its update phase. */
    .equ PinkyAppr_SoldierVar, recObjectParameter

    .equ PinkyAppr_Phase, 0x04
    .equ PinkyAppr_PhaseInit, 0x00
    .equ PinkyAppr_PhaseSelOff, 0x04
    .equ PinkyAppr_PhaseEmitMov, 0x08
    .equ PinkyAppr_PhaseBeginWave, 0x0C
    .equ PinkyAppr_PhaseAdvProg, 0x10
    .equ PinkyAppr_PhaseHoldProg, 0x14
    .equ PinkyAppr_PhaseEmitBurst, 0x18
    .equ PinkyAppr_PhasePreSweep, 0x1C
    .equ PinkyAppr_PhaseBeginSwp, 0x20
    .equ PinkyAppr_PhaseAdvSwp, 0x24
    .equ PinkyAppr_PhaseWaitEvt, 0x28
    .equ PinkyAppr_PhaseWaitAnc, 0x2C
    .equ PinkyAppr_PhaseRewind, 0x30
    .equ PinkyAppr_PhaseComplete, 0x34
    .equ PinkyAppr_FormOffX, 0x48
    .equ PinkyAppr_FormOffY, 0x4A
    .equ PinkyAppr_FormIndex, 0x4C
    .equ PinkyAppr_ProgTimer, 0x4E
    .equ PinkyAppr_EmitAngle, 0x50
    .equ PinkyAppr_TargetRec, 0x52
    .equ PinkyAppr_ProgMode, 0x54

/* Current angle +48 followed by an eight-WORD backward shift register.
 * Each tick writes +48, then copies +56..+48 into +58..+4A; +4A equals
 * the new current angle. Geometry consumes +58 down to +4A across the trail. */
    .equ PinkyAppr_AngleNewest, 0x4A
    .equ PinkyAppr_AngleLag1, 0x4C
    .equ PinkyAppr_AngleLag2, 0x4E
    .equ PinkyAppr_AngleLag3, 0x50
    .equ PinkyAppr_AngleLag4, 0x52
    .equ PinkyAppr_AngleLag5, 0x54
    .equ PinkyAppr_AngleLag6, 0x56
    .equ PinkyAppr_AngleOldest, 0x58
    .equ PinkyAppr_DebrisFlash, 1

/*
 * @input A5.l C980 approach root; unchecked phase WORD $00..$34, stride four
 * @trash A0 A1 A2 D0 D1 D2 D3 D4 D5 D6 D7
 * @preserve A3 A4 A5 A6
 * @effect fixed formation/Soldier writes, partial D400 births, sound queue,
 *         scene/scratch/retirement state, Plane B clear and in-place fight birth
 * Root +48/+4A are integer offsets, +4C an even row offset 0..8, +4E
 * countdown/radius, +50 an even sine-table offset 0..$1FE, +52 the last
 * selected player short handle (stored only), +54 hold count or sweep mode.
 * Rank is an unchecked even offset 0..$E. Offset search must accept a row
 * before +4C exceeds 8; there is no end guard. Geometry expects radius 0..128
 * and valid retained angle history, including CE00 and the pre-aim first tick.
 * All arithmetic wraps; BMI/BPL after CMP test N alone. No blanket record
 * clearing: fixed motion, fractions, collision policy and unused fields persist.
 * Child allocation failure loses that frame's emission, not phase progress;
 * PRNG is sampled, never advanced. Writes $8080/$808A scene scratch and $808C
 * retirement countdown; init clears VRAM $E000..$EFFF, leaves auto-increment 2,
 * and restores helper-entry SR after masking interrupts. No DMA-queue output.
 * SP balanced; CCR path-dependent, X/N/Z/V/C may change.
 */
PinkyRoaderApproachController_Update:
    movea.w  PinkyAppr_Phase(a5), a0
    movea.l  PinkyRoaderApproachController_PhaseDispatchTable(pc, a0.w), a0
    jmp  (a0)

/*
 * Fourteen longword phase targets indexed by object word $04.
 * Phase $1C intentionally shares the phase-$08 moving-record target.
 */

PinkyRoaderApproachController_PhaseDispatchTable:
    .4byte  PinkyRoaderApproachController_InitializeFixedFormationRecords
    .4byte  PinkyRoaderApproachController_SelectFormationOffset
    .4byte  PinkyRoaderApproachController_EmitMovingRecord
    .4byte  PinkyRoaderApproachController_BeginFormationWave
    .4byte  PinkyRoaderApproachController_AdvanceFormationProgress
    .4byte  PinkyRoaderApproachController_HoldFormationProgress
    .4byte  PinkyRoaderApproachController_EmitFormationBurst
    .4byte  PinkyRoaderApproachController_EmitMovingRecord              /* shared phase $1C */
    .4byte  PinkyRoaderApproachController_BeginAngleSweep
    .4byte  PinkyRoaderApproachController_AdvanceAngleSweep
    .4byte  PinkyRoaderApproachController_WaitForSceneEvent
    .4byte  PinkyRoaderApproachController_WaitForRecordAnchors
    .4byte  PinkyRoaderApproachController_RewindEmissionAngle
    .4byte  PinkyRoaderApproachController_CompleteAndReset

PinkyRoaderApproachController_InitializeFixedFormationRecords:
    addq.w  #0x4, PinkyAppr_Phase(a5)
    move.w  #0x8000, (SceneWorkspace8000+0x8A).w
    move.w  #RecControl_CameraLinked, recRenderState(a5)
    move.w  #0x0, PinkyAppr_FormIndex(a5)
/*
 * Initialize eight CB00..CDA0 slots without clearing their retained state.
 * Anchor is one direct 3x3 sprite; CDA0 switches to a packed-frame attack tip.
 */
    movea.w  #PinkyAppr_FormAnchor, a0
    move.b  #0x70, d0
    move.w  #0x7, d7
PinkyRoaderApproachController_InitializeFixedFormationRecords_Loop:
    move.w  #ObjectSelector_InactiveRecord, recType(a0)
    move.w  #RecControl_CameraLinked, recRenderState(a0)
    move.w  #0x6B4|VDP_TilePriority|VDP_TilePalette2, recTileAttributes(a0)
    move.w  #SingleSprite_Size24x24, recSingleSpriteSizeAndLink(a0)
    move.w  #0xF4F4, recSingleSpriteXOffset(a0)
    move.b  d0, recRenderPriorityBucket(a0)
    move.w  recScreenX(a5), recScreenX(a0)
    move.w  recScreenY(a5), recScreenY(a0)
    subq.w  #0x4, d0
    lea.l  ObjectRecordSize(a0), a0
    dbra  d7, PinkyRoaderApproachController_InitializeFixedFormationRecords_Loop
    move.w  #0x46B4, (PinkyAppr_FormAnchor+recTileAttributes).w
    move.w  #0x86BD, (PinkyAppr_AtkAnchor+recTileAttributes).w
    move.w  #0x4100, (PinkyAppr_AtkAnchor+recRenderState).w
    move.l  #PinkyRoaderApproachController_DefaultPackedFrame, (PinkyAppr_AtkAnchor+recMappingFrame).w
/*
 * Direct Plane B clear, not a queued graphics/resource upload.
 */
    jmp  VdpVram_ClearPlaneB.l

/*
 * Select parallel X/Y/phase rows. Native WORD (root X + offset - $E0).N
 * rejects the row; retry immediately at index+2 without a bounds guard.
 */
PinkyRoaderApproachController_SelectFormationOffset:
    move.w  PinkyAppr_FormIndex(a5), d0
    movea.l  #PinkyRoaderApproachController_FormationOffsetXByIndex, a0
    move.w  (a0, d0.w), PinkyAppr_FormOffX(a5)
    movea.l  #PinkyRoaderApproachController_FormationOffsetYByIndex, a0
    move.w  (a0, d0.w), PinkyAppr_FormOffY(a5)
    movea.l  #PinkyRoaderApproachController_NextPhaseByFormationIndex, a0
    move.w  (a0, d0.w), PinkyAppr_Phase(a5)
    move.w  recScreenX(a5), d0
    add.w  PinkyAppr_FormOffX(a5), d0
    cmpi.w  #0xE0, d0
    bpl.opt  PinkyRoaderApproachController_FormationOffsetSelected
    addq.w  #0x2, PinkyAppr_FormIndex(a5)
    bra.opt  PinkyRoaderApproachController_SelectFormationOffset
PinkyRoaderApproachController_FormationOffsetSelected:
    move.w  #0x20, PinkyAppr_ProgTimer(a5)
    rts

/*
 * Count down the progress timer, advance the phase on expiry, then run the
 * moving-record spawn helper.
 */
PinkyRoaderApproachController_EmitMovingRecord:
    subq.w  #0x1, PinkyAppr_ProgTimer(a5)
    bpl.opt  PinkyRoaderApproachController_EmitMovingRecordAfterTimer
    addq.w  #0x4, PinkyAppr_Phase(a5)
PinkyRoaderApproachController_EmitMovingRecordAfterTimer:
    bra.w  PinkyRoaderApproachController_SpawnMovingRecord

PinkyRoaderApproachController_BeginFormationWave:
    move.b  #0xB7, d0
    jsr  SoundCommandQueue_Enqueue.l
    addq.w  #0x4, PinkyAppr_Phase(a5)
    move.w  #0x0, PinkyAppr_ProgTimer(a5)
    /* Geometry runs before aim: existing history is consumed on this tick. */
    bsr.w  PinkyRoaderApproachController_UpdateFixedFormationRecords
    bsr.w  PinkyRoaderApproachController_AimFixedFormationAtSelectedPlayer
    bsr.w  PinkyRoaderApproachController_EnableAttackAnchorCollision
    move.w  #0x8000, d0
    bra.w  PinkyRoaderApproachController_SetFixedFormationRenderFlag

PinkyRoaderApproachController_AdvanceFormationProgress:
    move.l  #PinkyRoaderApproachController_DefaultPackedFrame, (PinkyAppr_AtkAnchor+recMappingFrame).w
    bsr.w  PinkyRoaderApproachController_UpdateFixedFormationOrientationFlags
/*
 * Use global even index $FFFF_A20C to add one of eight words to object word $4E, saturating at $0070.
 */
    movea.l  #PinkyRoaderApproachController_ProgressStepByRunningRank, a0
    move.w  RunningRank.w, d0
    move.w  (a0, d0.w), d0
    add.w  d0, PinkyAppr_ProgTimer(a5)
    cmpi.w  #0x70, PinkyAppr_ProgTimer(a5)
    bmi.opt  PinkyRoaderApproachController_AdvanceFormationProgressFrame
    move.w  #0x70, PinkyAppr_ProgTimer(a5)
    addq.w  #0x4, PinkyAppr_Phase(a5)
    move.w  #0x20, PinkyAppr_ProgMode(a5)
PinkyRoaderApproachController_AdvanceFormationProgressFrame:
    bra.w  PinkyRoaderApproachController_UpdateFixedFormationRecords

/*
 * Eight word-$4E increments indexed by global even index $FFFF_A20C.
 */

PinkyRoaderApproachController_ProgressStepByRunningRank:
    .2byte  0x0002,0x0002,0x0003,0x0003,0x0003,0x0004,0x0004,0x0004

PinkyRoaderApproachController_HoldFormationProgress:
    move.l  #PinkyRoaderApproachController_DefaultPackedFrame, (PinkyAppr_AtkAnchor+recMappingFrame).w
    bsr.w  PinkyRoaderApproachController_AdvanceAnimationAndMaybePlaySound
    subq.w  #0x1, PinkyAppr_ProgMode(a5)
    bpl.opt  PinkyRoaderApproachController_HoldFormationProgressFrame
    addq.w  #0x4, PinkyAppr_Phase(a5)
PinkyRoaderApproachController_HoldFormationProgressFrame:
    bra.w  PinkyRoaderApproachController_UpdateFixedFormationRecords

PinkyRoaderApproachController_EmitFormationBurst:
    move.l  #PinkyRoaderApproachController_BurstPackedFrame, (PinkyAppr_AtkAnchor+recMappingFrame).w
    bsr.w  PinkyRoaderApproachController_UpdateFixedFormationOrientationFlags
    bsr.w  PinkyRoaderApproachController_SpawnMovingRecord
    subq.w  #0x8, PinkyAppr_ProgTimer(a5)
    bpl.opt  PinkyRoaderApproachController_EmitFormationBurstFrame
    move.w  #0x4, PinkyAppr_Phase(a5)
    bsr.w  PinkyRoaderApproachController_DisableAttackAnchorCollision
    move.w  #0x0, d0
    bra.w  PinkyRoaderApproachController_SetFixedFormationRenderFlag
PinkyRoaderApproachController_EmitFormationBurstFrame:
    bra.w  PinkyRoaderApproachController_UpdateFixedFormationRecords

PinkyRoaderApproachController_BeginAngleSweep:
    move.b  #0xB7, d0
    jsr  SoundCommandQueue_Enqueue.l
    addq.w  #0x4, PinkyAppr_Phase(a5)
    move.w  #0x0, PinkyAppr_ProgTimer(a5)
    move.w  #0xC0, PinkyAppr_EmitAngle(a5)
    bsr.w  PinkyRoaderApproachController_UpdateFixedFormationRecords
    bsr.w  PinkyRoaderApproachController_EnableAttackAnchorCollision
    move.w  #0x8000, d0
    bra.w  PinkyRoaderApproachController_SetFixedFormationRenderFlag

PinkyRoaderApproachController_AdvanceAngleSweep:
    bsr.w  PinkyRoaderApproachController_AdvanceFormationProgress
    move.w  #0x0, PinkyAppr_ProgMode(a5)
    rts

PinkyRoaderApproachController_WaitForSceneEvent:
    btst  #SceneEvent_RequestBit, SceneEventFlags.w
    beq.w  PinkyRoaderApproachController_RunLateFormationWave
    addq.w  #0x4, PinkyAppr_Phase(a5)
    move.w  #0x0, (SceneWorkspace8000+0x80).w
    /* Partial Soldier births: phase/render, integer XY and variant row $20.
     * Motion, fractions, links and other private state are not reset. */
    move.w  #ObjectSelector_MeleeGrabEnemy, (PinkyAppr_SoldierL+recType).w
    move.w  #ObjectSelector_MeleeGrabEnemy, (PinkyAppr_SoldierM+recType).w
    move.w  #ObjectSelector_MeleeGrabEnemy, (PinkyAppr_SoldierR+recType).w
    move.w  #0x0, (PinkyAppr_SoldierL+recState).w
    move.w  #0x0, (PinkyAppr_SoldierM+recState).w
    move.w  #0x0, (PinkyAppr_SoldierR+recState).w
    move.w  #0x0, (PinkyAppr_SoldierL+recRenderState).w
    move.w  #0x0, (PinkyAppr_SoldierM+recRenderState).w
    move.w  #0x0, (PinkyAppr_SoldierR+recRenderState).w
    move.w  #0x90, (PinkyAppr_SoldierL+recScreenY).w
    move.w  #0x90, (PinkyAppr_SoldierM+recScreenY).w
    move.w  #0x90, (PinkyAppr_SoldierR+recScreenY).w
    move.w  #0xA0, (PinkyAppr_SoldierL+recScreenX).w
    move.w  #0x120, (PinkyAppr_SoldierM+recScreenX).w
    move.w  #0x1A0, (PinkyAppr_SoldierR+recScreenX).w
    move.w  #0x20, (PinkyAppr_SoldierL+PinkyAppr_SoldierVar).w
    move.w  #0x20, (PinkyAppr_SoldierM+PinkyAppr_SoldierVar).w
    move.w  #0x20, (PinkyAppr_SoldierR+PinkyAppr_SoldierVar).w
    bra.opt  PinkyRoaderApproachController_RunLateFormationWave

PinkyRoaderApproachController_WaitForRecordAnchors:
    /* Continue while ANY slot still has the Soldier selector; a different
     * selector is enough to release the gate, not a vitality/defeat check.
     * The release tick still runs the late wave before entering rewind. */
    cmpi.w  #ObjectSelector_MeleeGrabEnemy, (PinkyAppr_SoldierL+recType).w
    beq.opt  PinkyRoaderApproachController_RunLateFormationWave
    cmpi.w  #ObjectSelector_MeleeGrabEnemy, (PinkyAppr_SoldierM+recType).w
    beq.opt  PinkyRoaderApproachController_RunLateFormationWave
    cmpi.w  #ObjectSelector_MeleeGrabEnemy, (PinkyAppr_SoldierR+recType).w
    beq.opt  PinkyRoaderApproachController_RunLateFormationWave
    addq.w  #0x4, PinkyAppr_Phase(a5)
PinkyRoaderApproachController_RunLateFormationWave:
    move.l  #PinkyRoaderApproachController_LatePhasePackedFrame, (PinkyAppr_AtkAnchor+recMappingFrame).w
    bsr.w  PinkyRoaderApproachController_AdvanceAnimationAndMaybePlaySound
    bsr.w  PinkyRoaderApproachController_UpdateProgressTimer
    bsr.w  PinkyRoaderApproachController_SpawnMovingRecord
    addq.w  #0x6, PinkyAppr_EmitAngle(a5)
    andi.w  #0x1FE, PinkyAppr_EmitAngle(a5)
    bra.opt  PinkyRoaderApproachController_UpdateFixedFormationRecords

PinkyRoaderApproachController_RewindEmissionAngle:
    subq.w  #0x8, PinkyAppr_EmitAngle(a5)
    andi.w  #0x1FE, PinkyAppr_EmitAngle(a5)
    subq.w  #0x8, PinkyAppr_ProgTimer(a5)
    bpl.opt  PinkyRoaderApproachController_UpdateFixedFormationRecords
    addq.w  #0x4, PinkyAppr_Phase(a5)
    move.w  #0x80, PinkyAppr_ProgTimer(a5)
    move.b  #Sound_FadeOut, d0
    jsr  SoundCommandQueue_Enqueue.l
    bra.w  PinkyRoaderApproachController_RetireFixedFormationRecords

PinkyRoaderApproachController_CompleteAndReset:
    subq.w  #0x1, PinkyAppr_ProgTimer(a5)
    bpl.opt  PinkyRoaderApproachController_CompleteAndResetReturn
    move.b  #Song_PinkyRoader, d0
    jsr  SoundCommandQueue_Enqueue.l
/*
 * In-place C980 selector change: fight phase zero runs on the next dispatch.
 * Only integer XY, phase, type, membership and vitality change; fractions and
 * all other record state survive. Fight init owns its resources/banner gates.
 * Publishing retirement countdown 2 cleans up eligible pool records later.
 */
    move.w  #0x0, PinkyAppr_Phase(a5)
    move.w  #ObjectSelector_PinkyRoader, recType(a5)
    move.b  #CollisionMembership_None, recCollisionMembership(a5)
    move.w  #0x7FFF, recVitality(a5)
    addi.w  #0x380, recScreenX(a5)
    addi.w  #0x40, recScreenY(a5)
    bclr  #SceneEvent_RequestBit, SceneEventFlags.w
    bset  #SceneEvent_FixedCameraBit, SceneEventFlags.w
    move.w  #0x2, ObjectPoolRetirementCountdown.w
PinkyRoaderApproachController_CompleteAndResetReturn:
    rts

PinkyRoaderApproachController_UpdateFixedFormationRecords:
    /* Anchor integer XY is root+offset. Radius/8 is Q8.8: for radius 0..128,
     * (r << 8) / 8 is exact as r << 5 without DIVS overhead. */
    move.w  PinkyAppr_FormOffX(a5), d0
    add.w  recScreenX(a5), d0
    move.w  PinkyAppr_FormOffY(a5), d1
    add.w  recScreenY(a5), d1
    move.w  d0, (PinkyAppr_FormAnchor+recScreenX).w
    move.w  d1, (PinkyAppr_FormAnchor+recScreenY).w
    move.w  PinkyAppr_ProgTimer(a5), d2
    .if GH_OPTIMIZE
    lsl.w  #0x5, d2
    .else
    andi.l  #0xFFFF, d2
    asl.l  #0x8, d2
    divs.w  #0x8, d2
    .endif
    move.w  d2, d3
/*
 * Eight trail writes CB60..CE00, NOT init's CB00..CDA0 set. CE00 history is
 * retained input. Sine/cosine are Q14; increasing Q8.8 radii become integer
 * distances, then products shift left two/swap to recover integer XY.
 */
    .if GH_OPTIMIZE
    moveq  #0x7, d7
    .else
    move.w  #0x7, d7
    .endif
    movea.w  #PinkyAppr_FirstTrail, a0
    .if GH_OPTIMIZE
    moveq  #0x58, d4
    move.w  PinkyAppr_EmitAngle(a5), d6
    lea.l  SineTable.l, a1
    lea.l  CosineTable.l, a2
    .else
    move.w  #0x58, d4
    .endif
PinkyRoaderApproachController_UpdateFixedFormationRecords_Loop:
    .if GH_OPTIMIZE
    /* Shift eight angle-history words backward (+48..+56 -> +4A..+58) inline. */
    move.w  d6, recAngle(a0)
    move.l  PinkyAppr_AngleLag5(a0), PinkyAppr_AngleLag6(a0)
    move.l  PinkyAppr_AngleLag3(a0), PinkyAppr_AngleLag4(a0)
    move.l  PinkyAppr_AngleLag1(a0), PinkyAppr_AngleLag2(a0)
    move.l  recAngle(a0), PinkyAppr_AngleNewest(a0)
    move.w  (a0, d4.w), d5
    .else
    bsr.w  PinkyRoaderApproachController_AdvanceFixedRecordAngleHistory
    movea.w  a0, a1
    adda.w  d4, a1
    move.w  (a1), d5
    movea.l  #SineTable, a1
    .endif
    move.w  (a1, d5.w), d0
    .if GH_OPTIMIZE
    move.w  (a2, d5.w), d1
    .else
    movea.l  #CosineTable, a1
    move.w  (a1, d5.w), d1
    ext.l  d0
    ext.l  d1
    .endif
    move.w  d3, d5
    add.w  d2, d3
    asr.w  #0x8, d5
    muls.w  d5, d0
    muls.w  d5, d1
    asl.l  #0x2, d0
    asl.l  #0x2, d1
    swap  d0
    swap  d1
    add.w  (PinkyAppr_FormAnchor+recScreenY).w, d0
    add.w  (PinkyAppr_FormAnchor+recScreenX).w, d1
    move.w  d0, recScreenY(a0)
    move.w  d1, recScreenX(a0)
    subq.w  #0x2, d4
    lea.l  ObjectRecordSize(a0), a0
    dbra  d7, PinkyRoaderApproachController_UpdateFixedFormationRecords_Loop
    .if GH_OPTIMIZE == 0
    rts

PinkyRoaderApproachController_AdvanceFixedRecordAngleHistory:
    move.w  PinkyAppr_EmitAngle(a5), recAngle(a0)
    movea.w  a0, a1
    adda.w  #PinkyAppr_AngleOldest, a1
    movea.w  a1, a2
    adda.w  #0x2, a2
    move.w  #0x7, d6
PinkyRoaderApproachController_AdvanceFixedRecordAngleHistory_Loop:
    move.w  -(a1), -(a2)
    dbra  d6, PinkyRoaderApproachController_AdvanceFixedRecordAngleHistory_Loop
    .endif
    rts

PinkyRoaderApproachController_AimFixedFormationAtSelectedPlayer:
    jsr  PickTargetPlayerByFrameBit.l
    move.w  a0, PinkyAppr_TargetRec(a5)
    move.w  recScreenX(a0), d0
    move.w  recScreenY(a0), d1
    sub.w  (PinkyAppr_AtkAnchor+recScreenX).w, d0
    sub.w  (PinkyAppr_AtkAnchor+recScreenY).w, d1
    jsr  Angle_FromDeltaXY.l
    asr.w  #0x7, d2
    andi.w  #0x1FE, d2
    move.w  d2, PinkyAppr_EmitAngle(a5)
/*
 * Seed all nine angle/history WORDs with the selected angle, not zero.
 * Eight slots CB00..CDA0 only; CE00 is not seeded by this owner.
 */
    movea.w  #PinkyAppr_FormAnchor, a0
    move.w  #0x7, d7
PinkyRoaderApproachController_AimFixedFormationRecords_Loop:
    move.w  d2, recAngle(a0)
    move.w  d2, PinkyAppr_AngleNewest(a0)
    move.w  d2, PinkyAppr_AngleLag1(a0)
    move.w  d2, PinkyAppr_AngleLag2(a0)
    move.w  d2, PinkyAppr_AngleLag3(a0)
    move.w  d2, PinkyAppr_AngleLag4(a0)
    move.w  d2, PinkyAppr_AngleLag5(a0)
    move.w  d2, PinkyAppr_AngleLag6(a0)
    move.w  d2, PinkyAppr_AngleOldest(a0)
    lea.l  ObjectRecordSize(a0), a0
    dbra  d7, PinkyRoaderApproachController_AimFixedFormationRecords_Loop
    rts

PinkyRoaderApproachController_SetFixedFormationRenderFlag:
    movea.w  #PinkyAppr_FormAnchor, a0
    move.w  #0x7, d7
PinkyRoaderApproachController_SetFixedFormationRenderFlag_Loop:
    andi.w  #RecControl_RenderEnabledClearMask, recRenderState(a0)
    or.w  d0, recRenderState(a0)
    lea.l  ObjectRecordSize(a0), a0
    dbra  d7, PinkyRoaderApproachController_SetFixedFormationRenderFlag_Loop
    rts

PinkyRoaderApproachController_RetireFixedFormationRecords:
    movea.w  #PinkyAppr_FormAnchor, a0
    move.w  #0x7, d7
PinkyRoaderApproachController_RetireFixedFormationRecords_Loop:
    move.w  #RecControl_Retire, recRenderState(a0)
    lea.l  ObjectRecordSize(a0), a0
    dbra  d7, PinkyRoaderApproachController_RetireFixedFormationRecords_Loop
    rts

/*
 * One D400 birth on frame&3==0; a full pool consumes the opportunity.
 * The allocator only finds an empty selector. Phase, motion/position fractions
 * and other fields survive: child phase zero installs priority/cache state,
 * while a retained nonzero phase enters its lifetime/gravity path immediately.
 * Sample RNG WORD for variant/flips; its addressed HIGH BYTE for VX/sign.
 */
PinkyRoaderApproachController_SpawnMovingRecord:
    move.w  SceneFrameCounter.w, d0
    andi.w  #0x3, d0
    bne.w  PinkyRoaderApproachController_ReturnAfterMovingRecordSpawn
    jsr  FindFreeRecord_D400.l
    bne.opt  PinkyRoaderApproachController_ReturnAfterMovingRecordSpawn
/* Initialize the returned record as a FlashingGravityEffect. */
    move.w  #ObjectSelector_FlashingGravityEffect, recType(a0)
    move.w  #RecControl_RenderMovingCamera, recRenderState(a0)
    move.w  RandomState.w, d0
    andi.w  #0x2, d0
    movea.l  #PinkyRoaderApproachController_MovingRecordRenderParameters, a1
    move.w  (a1, d0.w), recTileAttributes(a0)
    addq.w  #0x4, d0
    move.w  (a1, d0.w), recSingleSpriteSizeAndLink(a0)
    addq.w  #0x4, d0
    move.w  (a1, d0.w), recSingleSpriteXOffset(a0)
    move.w  RandomState.w, d0
    andi.w  #0x1800, d0
    or.w  d0, recTileAttributes(a0)
    move.w  #0x20, FlashingGravityEffect_Lifetime(a0)
    move.w  #PinkyAppr_DebrisFlash, FlashingGravityEffect_FlashMask(a0)
    move.w  #0xFFFE, recMotionY(a0)
    move.b  RandomState.w, d0
    andi.w  #0x3, d0
    btst  #0x5, RandomState.w
    beq.opt  PinkyRoaderApproachController_StoreMovingRecordHorizontalMotion
    eori.w  #0xFFFF, d0
    addq.w  #0x1, d0
PinkyRoaderApproachController_StoreMovingRecordHorizontalMotion:
    move.w  d0, recMotionX(a0)
    move.w  PinkyAppr_FormOffX(a5), d0
    add.w  recScreenX(a5), d0
    move.w  PinkyAppr_FormOffY(a5), d1
    add.w  recScreenY(a5), d1
    move.w  d0, recScreenX(a0)
    move.w  d1, recScreenY(a0)
PinkyRoaderApproachController_ReturnAfterMovingRecordSpawn:
    rts

/*
 * Three parallel two-WORD rows selected by RNG WORD &2: tiles $1FD/$1FF,
 * 2x1/1x1 size-link, then signed X/Y offsets. Tiles $1FD..$1FF stay resident
 * from SharedAncientRuinsOpeningForest_Tiles_VRAM3FA0; the later $3800 refresh
 * ends at tile $1F8 and does not overwrite this debris strip.
 */

PinkyRoaderApproachController_MovingRecordRenderParameters:
    .2byte  0xA1FD,0xA1FF
    .2byte  0x0400,0x0000
    .2byte  0xF8FC,0xFCFC

PinkyRoaderApproachController_EnableAttackAnchorCollision:
    /* CDA0: primary [-32,+32] square; secondary [-8,+8] square.
     * Membership $30 selects lists 2/3, attack-tag policy, damage WORD 10.
     * This is collision state, not a renderer or hardware register setup. */
    move.l  #0xF808F808, (PinkyAppr_AtkAnchor+recSecondaryBoundsLocalTop).w
    move.l  #0xE020E020, (PinkyAppr_AtkAnchor+recPrimaryBoundsLocalTop).w
    move.b  #0x30, (PinkyAppr_AtkAnchor+recCollisionMembership).w
    move.b  #0x20, (PinkyAppr_AtkAnchor+recCollisionPolicy).w
    move.w  #0xA, (PinkyAppr_AtkAnchor+recDamage).w
    rts

PinkyRoaderApproachController_DisableAttackAnchorCollision:
    move.b  #0x0, (PinkyAppr_AtkAnchor+recCollisionMembership).w
    rts

PinkyRoaderApproachController_UpdateProgressTimer:
    /* Mode 0 decrements through $20 to $1F before switching to mode 2.
     * Any nonzero mode increments to $7E, then selects decrement mode. */
    move.w  PinkyAppr_ProgMode(a5), d0
    bne.opt  PinkyRoaderApproachController_IncreaseProgressTimer
    subq.w  #0x1, PinkyAppr_ProgTimer(a5)
    cmpi.w  #0x20, PinkyAppr_ProgTimer(a5)
    bpl.opt  PinkyRoaderApproachController_ReturnAfterProgressTimerUpdate
    move.w  #0x2, PinkyAppr_ProgMode(a5)
    rts
PinkyRoaderApproachController_IncreaseProgressTimer:
    addq.w  #0x1, PinkyAppr_ProgTimer(a5)
    cmpi.w  #0x7E, PinkyAppr_ProgTimer(a5)
    bmi.opt  PinkyRoaderApproachController_ReturnAfterProgressTimerUpdate
    move.w  #0x0, PinkyAppr_ProgMode(a5)
PinkyRoaderApproachController_ReturnAfterProgressTimerUpdate:
    rts

/*
 * Three parallel five-word tables indexed by object word $4C.
 */

PinkyRoaderApproachController_FormationOffsetXByIndex:
    .2byte  0xFFE1,0x007C,0x017E,0x0278,0x0358

PinkyRoaderApproachController_FormationOffsetYByIndex:
    .2byte  0x0002,0x0036,0x0036,0xFFFE,0x0012

PinkyRoaderApproachController_NextPhaseByFormationIndex:
    .2byte  PinkyAppr_PhaseEmitMov
    .2byte  PinkyAppr_PhaseEmitMov
    .2byte  PinkyAppr_PhaseEmitMov
    .2byte  PinkyAppr_PhaseEmitMov
    .2byte  PinkyAppr_PhasePreSweep

PinkyRoaderApproachController_AdvanceAnimationAndMaybePlaySound:
    /* Callers reload the base every tick. Frame bit3 selects base+6 once:
     * Default -> Burst, Late -> PinkyRoader_TrailAnchorAttackFrame. Both are
     * adjacent one-piece packed frames, not an unbounded animation stream.
     * With bit3 set and low three frame bits clear, queue B8. */
    move.w  SceneFrameCounter.w, d0
    andi.w  #0x8, d0
    beq.opt  PinkyRoaderApproachController_UpdateFixedFormationOrientationFlags
    move.w  SceneFrameCounter.w, d0
    andi.w  #0x7, d0
    bne.opt  PinkyRoaderApproachController_AdvanceAnimationFrame
    move.b  #0xB8, d0
    jsr  SoundCommandQueue_Enqueue.l
PinkyRoaderApproachController_AdvanceAnimationFrame:
    addq.l  #0x6, (PinkyAppr_AtkAnchor+recMappingFrame).w

PinkyRoaderApproachController_UpdateFixedFormationOrientationFlags:
    /* Native N-only comparison to CD40; equality sets each corresponding flip. */
    movea.w  #PinkyAppr_AtkAnchor, a0
    movea.w  #PinkyAppr_PrevTrail, a1
    bra.w  PinkyRoaderApproachController_CompareFixedFormationRecordOrientation
PinkyRoaderApproachController_CompareFixedFormationRecordOrientation:
    move.w  recScreenX(a1), d2
    cmp.w  recScreenX(a0), d2
    bmi.opt  PinkyRoaderApproachController_ClearHorizontalOrientationFlag
    ori.w  #VDP_TileHFlip, recTileAttributes(a0)
    bra.opt  PinkyRoaderApproachController_CompareVerticalOrientation
PinkyRoaderApproachController_ClearHorizontalOrientationFlag:
    andi.w  #VDP_TileHFlipClearMask, recTileAttributes(a0)
PinkyRoaderApproachController_CompareVerticalOrientation:
    move.w  recScreenY(a1), d2
    cmp.w  recScreenY(a0), d2
    bmi.opt  PinkyRoaderApproachController_ClearVerticalOrientationFlag
    ori.w  #VDP_TileVFlip, recTileAttributes(a0)
    rts
PinkyRoaderApproachController_ClearVerticalOrientationFlag:
    andi.w  #VDP_TileVFlipClearMask, recTileAttributes(a0)
    rts
