/* MODULE OWNERSHIP */
/* @module ancient_ruins_bravoo_man_approach_controller $032412 $0325D8 */
/* @region m68k_code BravooManApproachController_Update $032412 $03241C */
/* @region pointer_table BravooManApproachController_PhaseTable $03241C $032438 */
/* @region m68k_code BravooManApproachController_InitializeLinkedFormation $032438 $0324B0 */
/* @region structured_data BravooManApproachController_InitialOffsets $0324B0 $0324C8 */
/* @region m68k_code BravooManApproachController_WaitForHorizontalCameraThreshold $0324C8 $0324E8 */
/* @region m68k_code BravooManApproachController_UpdateLinkedMotion $0324E8 $03254E */
/* @region m68k_code BravooManApproachController_WaitForVerticalCameraThreshold $03254E $03255E */
/* @region m68k_code BravooManApproachController_SpawnTimedChaseAimRecord $03255E $032594 */
/* @region m68k_code BravooManApproachController_WaitForSceneEvent $032594 $0325BE */
/* @region m68k_code BravooManApproachController_CompleteLinkedFormation $0325BE $0325C6 */
/* @region structured_data BravooManApproachController_CommandStream $0325C6 $0325D8 */
/* @external CommandStream_Setup $002478 */
/* @external FindFreeRecord_D400 $055FC0 */
/* @external PlacementSpawnCycleController_FindFreeRecordFromPoolCursor $032288 */
/* @external LinkedCarrier_InitializeCompanionRecordAndAnimation $032C1A */
/* @external LinkedCarrier_PositionCompanionFromOffsets $032C96 */
/* @external LinkedCarrier_SpawnScriptedAppearanceFallingTrailOnEvenFrame $032CC0 */
/* @external PackedSpriteFrame_PackedBankA_135 $0DF9D2 */
/* @external BravooMan_ApproachTiles $08BB1C */
/* @external BravooMan_BodyTiles $0EDF50 */
/* END MODULE OWNERSHIP */
/*
 * Ancient Ruins Bravoo Man approach, placed in fixed DE80 at ($0C90,$078A).
 * A linked companion and six staggered carriers climb past the village; camera
 * gates then release chase/aim carriers before the scene event constructs the
 * fight in C980. The root retires on its next update, not at construction.
 * The event publishes two DEFERRED tile uploads, $0E40 then $D680. The latter
 * replaces $6B4..$6FF, including the whole common DAC0 tile region. Body-part
 * identities remain structural; the visible fight and banner belong to C980.
 */

    .section .rom.ancient_ruins_bravoo_man_approach_controller,"ax",@progbits

    .global BravooManApproachController_Update

    .extern PlacementSpawnCycleController_FindFreeRecordFromPoolCursor
    .extern CommandStream_Setup
    .extern FindFreeRecord_D400
    .extern LinkedCarrier_InitializeCompanionRecordAndAnimation
    .extern LinkedCarrier_PositionCompanionFromOffsets
    .extern LinkedCarrier_SpawnScriptedAppearanceFallingTrailOnEvenFrame
    .extern PackedSpriteFrame_PackedBankA_135
    .extern BravooMan_ApproachTiles
    .extern BravooMan_BodyTiles

    .include "../../gnu/game_ram.inc"
    .include "../../gnu/objects/collision_fields.inc"
    .include "../../gnu/objects/render_fields.inc"
    .include "../../gnu/objects/record_fields.inc"
    .include "../../gnu/objects/selectors.inc"
    .include "../../gnu/command_format.inc"
    .include "../../gnu/hardware/vdp.inc"

    .equ BravooManApproachController_Phase, 0x04
    .equ BravooAppr_AnimScript, 0x08
    .equ BravooAppr_AnimTimer, 0x0C
    .equ BravooAppr_MotionXFrac, 0x1A
    .equ BravooAppr_ChildExitCnt, 0x48
    /* Seeded only after all six births; this root never reads/decrements it. */
    .equ BravooAppr_UnusedExit, 0x48
    .equ BravooAppr_LinkedRec, 0x58

    .equ BravooAppr_PhaseInit, 0x00
    .equ BravooAppr_PhaseWaitCamX, 0x04
    .equ BravooAppr_PhaseMoveLink, 0x08
    .equ BravooAppr_PhaseWaitCamY, 0x0C
    .equ BravooAppr_PhaseSpawnAim, 0x10
    .equ BravooAppr_PhaseWaitEvt, 0x14
    .equ BravooAppr_PhaseDone, 0x18
    .equ BravooAppr_PhaseStride, 4
    .equ BravooAppr_ChildType, ObjectSelector_LinkedCarrier
    .equ BravooAppr_TimedChild, ObjectSelector_LinkedCarrierChaseAimController
    .equ BravooAppr_ChildCount, 0x0006
    .equ BravooAppr_ChildLastIdx, 0x0005
    .equ BravooAppr_InitChildCnt, 0x0020
    .equ BravooAppr_UnusedSeed, 0x0300
    .equ BravooAppr_InitOffX, 0x0100
    .equ BravooAppr_CamXThresh, 0x0CA0
    .equ BravooAppr_CamYThresh, 0x06C0
    .equ BravooAppr_SpawnCamY, 0x0328
    .equ BravooAppr_LinkYThresh, 0x0080
    .equ BravooAppr_MotionStep, 0x2000
    .equ BravooAppr_MotionLimit, -0x40000
    .equ BravooAppr_AltMapThresh, -0x8000 /* @numeric: Q16.16 velocity threshold (-0.5 px/frame), not RAM */
    .equ BravooAppr_ChildRender, RecControl_Retire
    .equ BravooAppr_BannerMode, 0x0060
    .equ BravooAppr_BossSelector, ObjectSelector_BravooMan
    .equ BravooAppr_AltAnim, PackedSpriteFrame_PackedBankA_135
    .equ BravooAppr_ChasePool, 0xCC80
    .equ BravooAppr_ApprTilesVram, 0x0E40
    .equ BravooAppr_BodyTilesVram, 0xD680

/*
 * @input A5.l approach root; unchecked phase WORD $00..$18, aligned by four
 * @trash A0 A1 A2 D0 D1 D2 D3 D4 D5 D6 D7
 * @preserve A3 A4 A5 A6
 * @effect partial companion/carrier births, camera gates, command publication,
 *         C980 selector replacement, scene/banner/cleanup scratch and retirement
 * Engine integrates positions before dispatch. +$1A is the LOW WORD of VX;
 * writes there retain the integer half. Position/threshold arithmetic wraps;
 * CMP/BMI/BPL test N only. Valid +$58 companion needed in phases $04/$08.
 * Init keeps earlier effects on allocation failure: root companion failure
 * leaves retirement set, while partial six-carrier birth proceeds to phase4
 * without seeding unused +$48. Child birth retains phase/motion/fractions.
 * Frame &63==0 tries CC80..CDA0 then returns on BOTH success/failure, bypassing
 * the Y gate. Other frames with camera Y<$328 publish cleanup countdown8.
 * Scene bit7 starts deferred uploads without checking/retrying an active
 * command; saved A5 survives setup. Only C980's selector is replaced, its
 * phase/vitality/fields survive. The fight owns banner/resource waits.
 * Live mappings use common 6000/8000 and companion DAC0 tiles. No VDP/queue
 * write here: setup clears $80 decode bytes and publishes interpreter state.
 * SP balanced, other GP preserved; CCR internal (X/N/Z/V/C may change).
 * @evidence Confirmed
 */
BravooManApproachController_Update:
    movea.w  BravooManApproachController_Phase(a5), a0
    movea.l  BravooManApproachController_PhaseTable(pc, a0.w), a0
    jmp  (a0)

/*
 * Seven longword phase targets indexed by record word $04.
 */

BravooManApproachController_PhaseTable:
    .4byte  BravooManApproachController_InitializeLinkedFormation /* phase $00 */
    .4byte  BravooManApproachController_WaitForHorizontalCameraThreshold /* phase $04 */
    .4byte  BravooManApproachController_UpdateLinkedMotion /* phase $08 */
    .4byte  BravooManApproachController_WaitForVerticalCameraThreshold /* phase $0C */
    .4byte  BravooManApproachController_SpawnTimedChaseAimRecord /* phase $10 */
    .4byte  BravooManApproachController_WaitForSceneEvent /* phase $14 */
    .4byte  BravooManApproachController_CompleteLinkedFormation /* phase $18 */

BravooManApproachController_InitializeLinkedFormation:
    bset  #SceneEvent_FixedCameraBit, SceneEventFlags.w
    move.w  #0x0, (SceneWorkspace8000+0x80).w /* @numeric: reset-only scene scratch; later meaning unproven */
    addi.w  #BravooAppr_InitOffX, recScreenX(a5)
    moveq  #0x4, d7
    bsr.w  LinkedCarrier_InitializeCompanionRecordAndAnimation
    move.w  #0x300|VDP_TilePalette1|VDP_TileHFlip, recTileAttributes(a5)
    ori.w  #RecControl_TimedMapping, recRenderState(a5)
/*
 * Six partial carrier births, timers 32/48/64/80/96/112. D400 allocation
 * does not clear slots. A failure retains prior births and root phase4;
 * companion failure still falls through here with root retirement bit set.
 */
    movea.l  #BravooManApproachController_InitialXOffsets, a1
    movea.l  #BravooManApproachController_InitialYOffsets, a2
    move.w  #0x0, d4
    move.w  #BravooAppr_InitChildCnt, d5
    move.w  #BravooAppr_ChildLastIdx, d7
BravooManApproachController_SpawnLinkedRecordsLoop:
    jsr  FindFreeRecord_D400.l
    bne.opt  BravooManApproachController_ReturnFromInitialization
    move.w  #BravooAppr_ChildType, recType(a0)
    move.w  d5, BravooAppr_ChildExitCnt(a0)
    move.w  (a1, d4.w), d0
    add.w  recScreenX(a5), d0
    move.w  d0, recScreenX(a0)
    move.w  (a2, d4.w), d0
    add.w  recScreenY(a5), d0
    move.w  d0, recScreenY(a0)
    addq.w  #0x2, d4
    addi.w  #0x10, d5
    dbra  d7, BravooManApproachController_SpawnLinkedRecordsLoop
    move.w  #BravooAppr_UnusedSeed, BravooAppr_UnusedExit(a5)
BravooManApproachController_ReturnFromInitialization:
    rts

/*
 * Parallel signed integer X/Y offsets, indexed by the same even WORD cursor.
 */

BravooManApproachController_InitialXOffsets:
    .2byte  0xFFC0,0xFFE0,0xFFE0,0x0040,0x0020,0x0020

BravooManApproachController_InitialYOffsets:
    .2byte  0xFFF8,0xFFD8,0x0020,0x0008,0xFFE0,0x0028

BravooManApproachController_WaitForHorizontalCameraThreshold:
    moveq  #0x4, d2
    move.w  #0xFFF0, d3
    bsr.w  LinkedCarrier_PositionCompanionFromOffsets
    cmpi.w  #BravooAppr_CamXThresh, SceneCamera_PlaneA_X.w
    bmi.opt  BravooManApproachController_ReturnFromHorizontalCameraWait
    addq.w  #BravooAppr_PhaseStride, BravooManApproachController_Phase(a5)
    move.w  #BravooAppr_MotionStep, BravooAppr_MotionXFrac(a5)
BravooManApproachController_ReturnFromHorizontalCameraWait:
    rts

/* Pre-limit subtraction can reach -4.125 from -4.0. Early calls trail;
 * VY strictly below -0.5 switches timed animation to a direct packed frame.
 * Mapping timer resets repeatedly while accelerating; engine moves first. */
BravooManApproachController_UpdateLinkedMotion:
    moveq  #0x8, d2
    move.w  #0xFFF0, d3
    bsr.w  LinkedCarrier_PositionCompanionFromOffsets
    cmpi.l  #BravooAppr_MotionLimit, recMotionY(a5)
    bmi.opt  BravooManApproachController_CheckLinkedVerticalThreshold
    subi.l  #BravooAppr_MotionStep, recMotionY(a5)
    cmpi.l  #BravooAppr_AltMapThresh, recMotionY(a5)
    bmi.opt  BravooManApproachController_InstallAlternateMapping
    bsr.w  LinkedCarrier_SpawnScriptedAppearanceFallingTrailOnEvenFrame
    bra.opt  BravooManApproachController_CheckLinkedVerticalThreshold
BravooManApproachController_InstallAlternateMapping:
    move.w  #0x0, BravooAppr_AnimTimer(a5)
    andi.w  #RecControl_TimedMappingClearMask, recRenderState(a5)
    move.l  #BravooAppr_AltAnim, BravooAppr_AnimScript(a5)
BravooManApproachController_CheckLinkedVerticalThreshold:
    cmpi.w  #BravooAppr_LinkYThresh, recScreenY(a5)
    bpl.opt  BravooManApproachController_ReturnFromLinkedMotionUpdate
    movea.w  BravooAppr_LinkedRec(a5), a0
    move.w  #BravooAppr_ChildRender, recRenderState(a0)
    addq.w  #BravooAppr_PhaseStride, BravooManApproachController_Phase(a5)
    move.w  #BravooAppr_BannerMode, BannerMode.w
BravooManApproachController_ReturnFromLinkedMotionUpdate:
    rts

BravooManApproachController_WaitForVerticalCameraThreshold:
    cmpi.w  #BravooAppr_CamYThresh, SceneCamera_PlaneA_Y.w
    bpl.opt  BravooManApproachController_ReturnFromVerticalCameraWait
    addq.w  #BravooAppr_PhaseStride, BravooManApproachController_Phase(a5)
BravooManApproachController_ReturnFromVerticalCameraWait:
    rts

BravooManApproachController_SpawnTimedChaseAimRecord:
    move.w  SceneFrameCounter.w, d0
    andi.w  #0x3F, d0
    bne.opt  BravooManApproachController_CheckTimedSpawnCameraThreshold
/*
 * First free CC80/CCE0/CD40/CDA0. ONLY the selector is written; every other
 * child field survives reuse. Cadence frames always return without a Y test.
 */
    movea.w  #BravooAppr_ChasePool, a0
    jsr  PlacementSpawnCycleController_FindFreeRecordFromPoolCursor.l
    bne.opt  BravooManApproachController_ReturnFromTimedSpawn
    move.w  #BravooAppr_TimedChild, recType(a0)
BravooManApproachController_ReturnFromTimedSpawn:
    rts
BravooManApproachController_CheckTimedSpawnCameraThreshold:
    cmpi.w  #BravooAppr_SpawnCamY, SceneCamera_PlaneA_Y.w
    bpl.opt  BravooManApproachController_ReturnFromTimedSpawn
    move.w  #0x8, ObjectPoolRetirementCountdown.w
    addq.w  #BravooAppr_PhaseStride, BravooManApproachController_Phase(a5)
    rts

BravooManApproachController_WaitForSceneEvent:
    btst  #SceneEvent_RequestBit, SceneEventFlags.w
    beq.opt  BravooManApproachController_ReturnFromSceneEventWait
    addq.w  #BravooAppr_PhaseStride, BravooManApproachController_Phase(a5)
/*
 * Publish the FIRST compressed upload; MainLoop advances to the second and
 * terminator later. No synchronous upload, active-command guard or C980 clear.
 */
    movea.l  #BravooManApproachController_CommandStream, a0
    movem.l  a5, -(a7)
    jsr  CommandStream_Setup.l
    movem.l  (a7)+, a5
    move.w  #BravooAppr_BossSelector, FixedRecordC980.w
BravooManApproachController_ReturnFromSceneEventWait:
    rts

BravooManApproachController_CompleteLinkedFormation:
    move.w  #BravooAppr_ChildRender, recRenderState(a5)
    rts

/*
 * Deferred descriptors: opcode WORD, symbolic source LONG, destination WORD.
 * 90 tiles at $0E40..$197F, then 76 at $D680..$DFFF. The fight waits for the
 * interpreter to reach the terminal; publishing this list does not finish it.
 */

BravooManApproachController_CommandStream:
    .2byte  CommandOpcode_BitstreamToVram
    .4byte  BravooMan_ApproachTiles
    .2byte  BravooAppr_ApprTilesVram
    .2byte  CommandOpcode_BitstreamToVram
    .4byte  BravooMan_BodyTiles
    .2byte  BravooAppr_BodyTilesVram
    .2byte  CommandList_End
