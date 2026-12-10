/* MODULE OWNERSHIP */
/* @module dice_palace_valvalion $042358 $0429F8 */
/* @region m68k_code valvalion_update $042358 $0423C6 */
/* @region pointer_table valvalion_lifecycle_phase_table $0423C6 $0423EA */
/* @region m68k_code valvalion_lifecycle_phases00_20 $0423EA $042916 */
/* @region structured_data valvalion_center_region_cadence_budget_by_rank $042916 $042926 */
/* @region m68k_code valvalion_motion_and_target_helpers $042926 $0429C8 */
/* @region structured_data valvalion_head_facing_tables $0429C8 $0429F8 */
/* @external Angle_FromDeltaXY $003202 */
/* @external AwardScore $0035D6 */
/* @external MotionWave_Begin $0296DA */
/* @external MotionWave_BuildNextChunk $0296F6 */
/* @external Valvalion_HeadFacing0Frame $0E15E2 */
/* @external Valvalion_HeadFacing1Frame $0E15EE */
/* @external Valvalion_HeadFacing2Frame $0E15F4 */
/* @external Valvalion_HeadFacing3Frame $0E1600 */
/* @external Valvalion_HeadFacing4Frame $0E15BE */
/* @external Valvalion_HeadFacing5Frame $0E15CA */
/* @external Valvalion_HeadFacing6Frame $0E15D0 */
/* @external Valvalion_HeadFacing7Frame $0E15DC */
/* @external Valvalion_HeadInitialMappingFrame $0E07F4 */
/* @external SoundCommandQueue_Enqueue $003196 */
/* @external DicePalaceEncounter_ReturnToBoard $041E10 */
/* END MODULE OWNERSHIP */
/*
 * Valvalion head and 31 fixed followers, rooted by Dice Palace encounter $02.
 * Three WORD histories drive the body; a separate Q8.8 wave drives motion.
 * The head aggregates eleven followers' vitality deficits, then scatters the
 * existing formation on defeat and returns its C980 record to the board.
 * Generic frame services integrate motion, publish collisions and render.
 * The final two initialized collision followers have no local damage reducer.
 */

    .section .rom.dice_palace_valvalion,"ax",@progbits
    .global Valvalion_Update

    .extern Angle_FromDeltaXY
    .extern AwardScore
    .extern MotionWave_Begin
    .extern MotionWave_BuildNextChunk
    .extern Valvalion_HeadFacing0Frame
    .extern Valvalion_HeadFacing1Frame
    .extern Valvalion_HeadFacing2Frame
    .extern Valvalion_HeadFacing3Frame
    .extern Valvalion_HeadFacing4Frame
    .extern Valvalion_HeadFacing5Frame
    .extern Valvalion_HeadFacing6Frame
    .extern Valvalion_HeadFacing7Frame
    .extern Valvalion_HeadInitialMappingFrame
    .extern SoundCommandQueue_Enqueue
    .extern DicePalaceEncounter_ReturnToBoard

    .include "../../gnu/shared_routines.inc"
    .include "../../gnu/game_ram.inc"
    .include "../../gnu/stages/dice_palace.inc"
    .include "../../gnu/objects/record_fields.inc"
    .include "../../gnu/objects/render_fields.inc"
    .include "../../gnu/objects/collision_fields.inc"
    .include "../../gnu/objects/selectors.inc"
    .include "../../gnu/banner_modes.inc"

    .equ ValvalionHeadRenderControl, RecControl_RenderEnabled+RecControl_PackedMapping+RecControl_ApplyMotionX+RecControl_ApplyMotionY
    .equ ValvalionFollowerRenderControl, RecControl_RenderEnabled+RecControl_ApplyMotionX+RecControl_ApplyMotionY
    .equ ValvalionDefeatFollowerRenderControl, ValvalionFollowerRenderControl+RecControl_CullOutsideExtendedBounds

/*
 * @input A5.l C980 head with writable 31 following $60-byte slots; valid board
 *        player/slot globals, phase $00..$20 by 4, rank even $00..$0E and
 *        readable $280-byte wave arena. Heading reads require even offsets
 *        $00..$1FE. Phase zero retains heading, delay, velocities and fractions.
 * @trash D0-D3 D7 A0-A5
 * @preserve D4-D6 A6
 * @effect frame before damage before phase; partial formation, histories/wave,
 *         motion, mapping, shake, score/sound and common board conversion
 * @note Nonzero active mask preempts invalid/disabled selection; zero bypasses
 *       only that gate (player-pointer reads still require valid globals).
 *       Defeat returns A5=C980, using whatever wave samples exist even before
 *       build completion. Local motion is integrated by frame services.
 *       No allocator/ports; RAM/queue work has no capacity guard or rollback.
 *       Normal board return needs a preterminal slot; abort suppresses stamp.
 *       CCR/X internal, upper SR retained and stack balanced.
 */
Valvalion_Update:
    tst.b  ActivePlayerMask.w
    beq.opt  Valvalion_ContinueActiveEncounter
    cmpi.w  #DicePalacePlayer1Record, DicePalaceActivePlayerRecord.w
    beq.opt  Valvalion_CheckPlayer1Active
    cmpi.w  #DicePalacePlayer2Record, DicePalaceActivePlayerRecord.w
    bne.opt  Valvalion_ReturnToBoardForInactivePlayer
    btst  #ActivePlayer2Bit, ActivePlayerMask.w
    bne.opt  Valvalion_ContinueActiveEncounter
    bra.opt  Valvalion_ReturnToBoardForInactivePlayer
Valvalion_CheckPlayer1Active:
    btst  #ActivePlayer1Bit, ActivePlayerMask.w
    bne.opt  Valvalion_ContinueActiveEncounter
Valvalion_ReturnToBoardForInactivePlayer:
    move.w  #0x1, DicePalaceSuppressBoardStamp.w
    jmp  DicePalaceEncounter_ReturnToBoard(pc)
Valvalion_ContinueActiveEncounter:
    cmpi.w  #0x4, ScreenShakeXCountdown.w
    bpl.opt  Valvalion_UpdateHeadFrameAndHealth
    move.w  #0x2, ScreenShakeXCountdown.w
Valvalion_UpdateHeadFrameAndHealth:
    bsr.w  Valvalion_SetHeadFrame
    bsr.w  Valvalion_CollectFollowerDamage
    bpl.opt  Valvalion_DispatchLifecyclePhase
    move.w  #0xffff, recVitality(a5)
    bra.w  Valvalion_EnterDefeatTrailHoldPhase
Valvalion_DispatchLifecyclePhase:
    movea.w  valvalionLifecyclePhase(a5), a0
    movea.l  Valvalion_LifecyclePhaseTable(pc, a0.w), a0
    jmp  (a0)

Valvalion_LifecyclePhaseTable:
    .4byte  Valvalion_InitializeTrailFormationPhase /* phase $00 */
    .4byte  Valvalion_BuildMotionLookupPhase /* phase $04 */
    .4byte  Valvalion_RoamingAndTargetSelectionPhase /* phase $08 */
    .4byte  Valvalion_TurnTowardTargetPhase /* phase $0C */
    .4byte  Valvalion_RotateTowardRightBoundaryPhase /* phase $10 */
    .4byte  Valvalion_TraverseAfterFloorContactPhase /* phase $14 */
    .4byte  Valvalion_CountRotationCyclesPhase /* phase $18 */
    .4byte  Valvalion_AlignHeadingAndTravelPhase /* phase $1C */
    .4byte  Valvalion_DefeatTrailHoldPhase /* phase $20 */

Valvalion_InitializeTrailFormationPhase:
    /* Banner wait still clears all three histories every update. Head/follower
     * initialization is partial; retained angle/motion fields are not reset. */
    moveq  #0, d0
    movea.w  #ValvalionTrailXBuffer, a0
    movea.w  #ValvalionTrailYBuffer, a1
    movea.w  #ValvalionTrailTileAttributeBuffer, a2
    move.w  #ValvalionTrailSampleCount-1, d7
Valvalion_ClearTrailHistoryLoop:
    move.w  d0, (a0)+
    move.w  d0, (a1)+
    move.w  d0, (a2)+
    dbra  d7, Valvalion_ClearTrailHistoryLoop
    tst.w  BannerMode.w
    bne.w  Valvalion_InitializeTrailFormationReturn
    addq.w  #ValvalionLifecyclePhase_Stride, valvalionLifecyclePhase(a5)
    move.w  #ValvalionHeadRenderControl, recRenderState(a5)
    move.l  #Valvalion_HeadInitialMappingFrame, recMappingFrame(a5)
    move.w  #ValvalionInitialVitality, recVitality(a5)
    move.w  #ValvalionContactDamage, recDamage(a5)
    move.b  #ValvalionContactMembership, recCollisionMembership(a5)
    move.l  #ValvalionSecondaryBounds, recSecondaryBoundsLocalTop(a5)
    move.l  #ValvalionPrimaryBounds, recPrimaryBoundsLocalTop(a5)
    move.w  #0x120, recScreenX(a5)
    move.w  #0x80, recScreenY(a5)
    clr.w  valvalionCenterRegionCadenceBudget(a5)
    move.w  #ValvalionTileBase, recTileAttributes(a5)
    move.b  #0x0, recRenderPriorityBucket(a5)
    movea.l  a5, a0
    move.w  #ValvalionFollowerCount-1, d0
    moveq  #0, d7
Valvalion_InitializeSegmentRecordLoop:
    lea.l  ObjectRecordSize(a0), a0
    clr.w  recScreenY(a0)
    clr.w  recScreenX(a0)
    move.w  #ObjectSelector_InactiveRecord, recType(a0)
    move.w  #ValvalionFollowerRenderControl, recRenderState(a0)
    move.w  #SingleSprite_Size24x24, recSingleSpriteSizeAndLink(a0)
    move.w  #SingleSprite_Center24x24, recSingleSpriteOffsets(a0)
    move.w  #ValvalionTileBase, recTileAttributes(a0)
    cmpi.w  #ValvalionCollisionTailExclusion, d0
    bmi.opt  Valvalion_InitializeSegmentRecordContinue
    addq.w  #0x1, d7
    btst  #0x0, d7
    bne.opt  Valvalion_InitializeSegmentRecordContinue
    move.w  #ValvalionInitialVitality, recVitality(a0)
    move.w  #ValvalionContactDamage, recDamage(a0)
    move.b  #ValvalionContactMembership, recCollisionMembership(a0)
    move.l  #ValvalionSecondaryBounds, recSecondaryBoundsLocalTop(a0)
    move.l  #ValvalionPrimaryBounds, recPrimaryBoundsLocalTop(a0)
Valvalion_InitializeSegmentRecordContinue:
    dbra  d0, Valvalion_InitializeSegmentRecordLoop
    move.w  #ValvalionMotionWaveTable, d0
    move.w  #0x4, d1
    jsr  MotionWave_Begin.l
Valvalion_InitializeTrailFormationReturn:
    rts
/* Motion lookup is a one-time transition gate: MotionWave_BuildNextChunk must
 * finish before live banner mode and the segment-record owner are published.
 */
Valvalion_BuildMotionLookupPhase:
    jsr  MotionWave_BuildNextChunk.l
    bmi.opt  Valvalion_BuildMotionLookupPhasePending
    addq.w  #ValvalionLifecyclePhase_Stride, valvalionLifecyclePhase(a5)
    move.w  #BannerMode_BossBarBegin, BannerMode.w
    move.w  #ValvalionHeadRecord, BannerBossRecord.w
Valvalion_BuildMotionLookupPhasePending:
    rts
Valvalion_RoamingAndTargetSelectionPhase:
    /* These choices do not short-circuit. Boundary selection can replace the
     * cadence phase, then the eight-frame random refresh can replace its target. */
    bsr.w  Valvalion_UpdateCenterRegionCadence
    bsr.w  Valvalion_ChooseLungeHeading
    bsr.w  Valvalion_PickTargetHeading
    bsr.w  Valvalion_StepHeadingTowardTarget
    bsr.w  Valvalion_SetMotionFromCurrentHeading
    bsr.w  Valvalion_PushTrailSample
    bra.w  Valvalion_DriveSegmentFollowers
Valvalion_TurnTowardTargetPhase:
    bsr.w  Valvalion_StepHeadingTowardTarget
    bne.opt  Valvalion_TurnTowardTargetPhaseContinue
    move.w  #ValvalionLifecyclePhase_RoamingAndTargetSelection, valvalionLifecyclePhase(a5)
Valvalion_TurnTowardTargetPhaseContinue:
    bsr.w  Valvalion_SetMotionFromCurrentHeading
    bsr.w  Valvalion_PushTrailSample
    bra.w  Valvalion_DriveSegmentFollowers
Valvalion_RotateTowardRightBoundaryPhase:
    subi.w  #ValvalionHeadingStep, valvalionCurrentHeadingAngle(a5)
    andi.w  #ValvalionHeadingTurnMask, valvalionCurrentHeadingAngle(a5)
    bsr.w  Valvalion_SetMotionFromCurrentHeading
    bsr.w  Valvalion_PushTrailSample
    bsr.w  Valvalion_DriveSegmentFollowers
    addi.w  #0x1, recScreenX(a5)
    cmpi.w  #0x1b0, recScreenX(a5)
    bmi.opt  Valvalion_RotateTowardRightBoundaryPhaseContinue
    addq.w  #ValvalionLifecyclePhase_Stride, valvalionLifecyclePhase(a5)
    move.w  #0x0, valvalionCurrentHeadingAngle(a5)
Valvalion_RotateTowardRightBoundaryPhaseContinue:
    rts
Valvalion_TraverseAfterFloorContactPhase:
    cmpi.w  #0x0, valvalionCurrentHeadingAngle(a5)
    beq.opt  Valvalion_HandleFloorContactMotion
    move.w  valvalionFloorContactAngleDelay(a5), d0
    beq.opt  Valvalion_AdvanceFloorContactAngle
    subq.w  #0x1, d0
    move.w  d0, valvalionFloorContactAngleDelay(a5)
    bra.opt  Valvalion_HandleFloorContactMotion
Valvalion_AdvanceFloorContactAngle:
    addi.w  #0x8, valvalionCurrentHeadingAngle(a5)
    andi.w  #ValvalionFloorHeadingMask, valvalionCurrentHeadingAngle(a5)
Valvalion_HandleFloorContactMotion:
    move.w  recMotionY(a5), d0
    bmi.opt  Valvalion_TraverseAfterFloorContactPhaseContinue
    cmpi.w  #0x140, recScreenY(a5)
    bmi.opt  Valvalion_TraverseAfterFloorContactPhaseContinue
    move.w  #0x10, ScreenShakeXCountdown.w
    move.b  #0xa6, d0
    jsr  SoundCommandQueue_Enqueue.l
    move.w  #0x140, recScreenY(a5)
    move.w  #ValvalionHeadingHalfTurn, valvalionCurrentHeadingAngle(a5)
    move.w  RunningRank.w, d0
    eori.w  #RunningRank_Max, d0
    move.w  d0, valvalionFloorContactAngleDelay(a5)
Valvalion_TraverseAfterFloorContactPhaseContinue:
    bsr.w  Valvalion_SetMotionFromCurrentHeading
    bsr.w  Valvalion_PushTrailSample
    bsr.w  Valvalion_DriveSegmentFollowers
    cmpi.w  #0x80, recScreenX(a5)
    bpl.opt  Valvalion_TraverseAfterFloorContactPhaseReturn
    move.w  #ValvalionLifecyclePhase_RoamingAndTargetSelection, valvalionLifecyclePhase(a5)
Valvalion_TraverseAfterFloorContactPhaseReturn:
    rts
Valvalion_CountRotationCyclesPhase:
    move.w  GameStateFrameCounter.w, d0
    andi.w  #0x3, d0
    bne.opt  Valvalion_CountRotationCyclesPhaseStep
    subi.w  #0x1, recScreenY(a5)
Valvalion_CountRotationCyclesPhaseStep:
    subi.w  #ValvalionHeadingStep, valvalionCurrentHeadingAngle(a5)
    andi.w  #ValvalionHeadingTurnMask, valvalionCurrentHeadingAngle(a5)
    bne.opt  Valvalion_CountRotationCyclesPhaseContinue
    /* Underflow, not zero, ends the counter: seeds 1..4 permit 2..5 turns. */
    subi.w  #0x1, valvalionRotationCycleCounter(a5)
    bpl.opt  Valvalion_CountRotationCyclesPhaseContinue
    addq.w  #ValvalionLifecyclePhase_Stride, valvalionLifecyclePhase(a5)
    move.w  #0x0, valvalionRotationCycleCounter(a5)
Valvalion_CountRotationCyclesPhaseContinue:
    bsr.w  Valvalion_SetMotionFromCurrentHeading
    bsr.w  Valvalion_PushTrailSample
    bra.w  Valvalion_DriveSegmentFollowers
Valvalion_AlignHeadingAndTravelPhase:
    cmpi.w  #0x80, recScreenX(a5)
    bmi.opt  Valvalion_ResetHeadingAfterBoundaryExit
    cmpi.w  #0x1c0, recScreenX(a5)
    bpl.opt  Valvalion_ResetHeadingAfterBoundaryExit
    cmpi.w  #0x60, recScreenY(a5)
    bmi.opt  Valvalion_ResetHeadingAfterBoundaryExit
    cmpi.w  #0x140, recScreenY(a5)
    bmi.opt  Valvalion_AlignHeadingAndTravelPhaseMotion
Valvalion_ResetHeadingAfterBoundaryExit:
    move.w  #0x10, ScreenShakeXCountdown.w
    move.b  #0xa6, d0
    jsr  SoundCommandQueue_Enqueue.l
    move.w  #ValvalionLifecyclePhase_RoamingAndTargetSelection, valvalionLifecyclePhase(a5)
    move.w  #ValvalionHeadingHalfTurn, valvalionCurrentHeadingAngle(a5)
Valvalion_AlignHeadingAndTravelPhaseMotion:
    /* +$50 is the heading-aligned latch. Boundary reset falls through here;
     * an unlatched head still turns and checks alignment in the same update. */
    move.w  valvalionHeadingAlignmentLatched(a5), d0
    bne.opt  Valvalion_AlignHeadingAndTravelPhaseContinue
    subi.w  #ValvalionHeadingStep, valvalionCurrentHeadingAngle(a5)
    andi.w  #ValvalionHeadingTurnMask, valvalionCurrentHeadingAngle(a5)
    bsr.w  Valvalion_AlignHeadingToPlayer
Valvalion_AlignHeadingAndTravelPhaseContinue:
    bsr.w  Valvalion_SetMotionFromCurrentHeading
    bsr.w  Valvalion_PushTrailSample
    bra.w  Valvalion_DriveSegmentFollowers
Valvalion_DefeatTrailHoldPhase:
    subq.w  #0x1, valvalionDefeatHoldTimer(a5)
    bmi.opt  Valvalion_DefeatTrailHoldPhaseExpired
    addi.w  #ValvalionHeadingStep, valvalionCurrentHeadingAngle(a5)
    andi.w  #ValvalionHeadingWordMask, valvalionCurrentHeadingAngle(a5)
    bsr.w  Valvalion_PushTrailSample
    movea.l  #ValvalionTrailTileAttributeBuffer, a2
    movea.l  #ValvalionFormationBaseRecord, a3
    move.w  #ValvalionFollowerCount-1, d0
Valvalion_UpdateDefeatTrailAttributeLoop:
    lea.l  ValvalionTrailSampleStride(a2), a2
    lea.l  ObjectRecordSize(a3), a3
    move.w  (a2), recTileAttributes(a3)
    dbra  d0, Valvalion_UpdateDefeatTrailAttributeLoop
    rts
Valvalion_DefeatTrailHoldPhaseExpired:
    jsr  DicePalaceEncounter_ReturnToBoard(pc)
    rts
/* @input A5 head plus 22 following records; phases zero/$20 skip the reducer
 * @trash D0 D1 D7 A0
 * @preserve D2-D6 A1-A6
 * @effect subtracts eleven alternating vitality deficits from head at WORD
 *         width, resets each sampled vitality to $B04; zero is not defeat
 * @note Returned N describes final vitality in phases $04..$1C; skip paths
 *       describe the phase compare instead. X from last subtraction (retained
 *       on skip), NZVC
 *       from final MOVE or CMP. No ports/queue; upper SR retained, SP balanced.
 *       Followers 24/26 have contact fields but are not sampled here. */
Valvalion_CollectFollowerDamage:
    cmpi.w  #ValvalionLifecyclePhase_InitializeTrailFormation, valvalionLifecyclePhase(a5)
    beq.opt  Valvalion_CollectFollowerDamageDone
    cmpi.w  #ValvalionLifecyclePhase_DefeatTrailHold, valvalionLifecyclePhase(a5)
    bpl.opt  Valvalion_CollectFollowerDamageDone
    move.w  recVitality(a5), d0
    movea.l  a5, a0
    move.w  #ValvalionDamageFollowerCount-1, d7
Valvalion_CollectFollowerDamageLoop:
    lea.l  ObjectRecordSize(a0), a0
    lea.l  ObjectRecordSize(a0), a0
    move.w  #ValvalionInitialVitality, d1
    sub.w  recVitality(a0), d1
    sub.w  d1, d0
    move.w  #ValvalionInitialVitality, recVitality(a0)
    dbra  d7, Valvalion_CollectFollowerDamageLoop
    move.w  d0, recVitality(a5)
Valvalion_CollectFollowerDamageDone:
    rts
/* Scatter the existing 32-record formation; no records are allocated here.
 * Motion is initialized at 16 headings, repeated twice. Clear membership,
 * enable follower culling, retain coordinates/fractions/payload and reset A5
 * to C980. Hold copies attributes for 96 updates, returns on decrement 97.
 */
Valvalion_EnterDefeatTrailHoldPhase:
    move.l  #0x23080, d0 /* 23,080 pts (BCD) */
    jsr  AwardScore.l
    move.b  #0xd2, d0
    jsr  SoundCommandQueue_Enqueue.l
    move.w  #ValvalionDefeatHoldTicks, valvalionDefeatHoldTimer(a5)
    move.w  #ValvalionLifecyclePhase_DefeatTrailHold, valvalionLifecyclePhase(a5)
    movea.l  #ValvalionMotionWaveTable, a0
    movea.l  #ValvalionMotionWaveQuarterPhaseView, a1
    move.w  #ValvalionFollowerCount, d2
    moveq  #0, d0
Valvalion_InitializeDefeatSegmentLoop:
    bsr.opt  Valvalion_SetMotionFromHeadingAngle
    addi.w  #0x20, d0
    andi.w  #ValvalionHeadingWordMask, d0
    move.w  #ValvalionDefeatFollowerRenderControl, recRenderState(a5)
    move.b  #CollisionMembership_None, recCollisionMembership(a5)
    lea.l  ObjectRecordSize(a5), a5
    dbra  d2, Valvalion_InitializeDefeatSegmentLoop
    movea.l  #ValvalionHeadRecord, a5
    move.w  #ValvalionHeadRenderControl, recRenderState(a5)
    rts
Valvalion_SetMotionFromCurrentHeading:
    movea.l  #ValvalionMotionWaveTable, a0
    movea.l  #ValvalionMotionWaveQuarterPhaseView, a1
    move.w  valvalionCurrentHeadingAngle(a5), d0
/* @input A0/A1 readable base/quarter-phase wave views
 * @input D0.w even lookup byte offset $00..$1FE
 * @input A5 writable record
 * @trash D1
 * @preserve D0 D2-D7 A0-A6
 * @effect full XY velocities = signed Q8.8 samples <<8, coordinates retained
 * @note Final NZ from X velocity, V=C=0; X from X-sample shift. Upper SR
 *       retained, no ports/queue and balanced stack. */
Valvalion_SetMotionFromHeadingAngle:
    move.w  (a1, d0.w), d1
    ext.l  d1
    asl.l  #0x8, d1
    move.l  d1, recMotionY(a5)
    move.w  (a0, d0.w), d1
    ext.l  d1
    asl.l  #0x8, d1
    move.l  d1, recMotionX(a5)
    rts
Valvalion_PickTargetHeading:
    move.w  GameStateFrameCounter.w, d0
    andi.w  #0x7, d0
    bne.opt  Valvalion_PickTargetHeadingDone
    move.w  RandomState.w, d0
    andi.w  #ValvalionHeadingTurnMask, d0
    move.w  d0, valvalionTargetHeadingAngle(a5)
Valvalion_PickTargetHeadingDone:
    rts
/* @input A5 readable integer XY/sample-attributes; three writable 125-WORD histories
 * @trash D0 A0-A4
 * @preserve D1-D7 A5 A6
 * @effect write sample zero BEFORE reverse copy of slots 0..123 to 1..124;
 *         slots zero/one therefore both hold the new sample, old zero is lost
 * @note Does not integrate motion or change records; padding survives.
 *       Final NZ from new attributes, V=C=0, X/upper SR retained, SP balanced. */
Valvalion_PushTrailSample:
    move.w  recScreenX(a5), ValvalionTrailXBuffer.w
    move.w  recScreenY(a5), ValvalionTrailYBuffer.w
    move.w  valvalionTrailSampleTileAttributes(a5), ValvalionTrailTileAttributeBuffer.w
    movem.l  a5, -(a7)
    movea.w  #ValvalionTrailXBuffer+ValvalionTrailLastSampleOffset, a0
    movea.w  a0, a1
    adda.w  #0x2, a1
    movea.w  #ValvalionTrailYBuffer+ValvalionTrailLastSampleOffset, a2
    movea.w  a2, a3
    adda.w  #0x2, a3
    movea.w  #ValvalionTrailTileAttributeBuffer+ValvalionTrailLastSampleOffset, a4
    movea.w  a4, a5
    adda.w  #0x2, a5
    move.w  #ValvalionTrailSampleCount-2, d0
Valvalion_ShiftTrailHistoryLoop:
    move.w  -(a0), -(a1)
    move.w  -(a2), -(a3)
    move.w  -(a4), -(a5)
    dbra  d0, Valvalion_ShiftTrailHistoryLoop
    movem.l  (a7)+, a5
    rts
/* @trash D0 A0-A3
 * @preserve D1-D7 A4-A6
 * @effect writes only integer XY/tile attributes in fixed followers 1..31
 *         from history slots 4,8,...,124; fractions/motion/other fields survive
 * @note No ports/queue, X/upper SR retained, NZ from last attribute WORD,
 *       V=C=0 and balanced stack. This base is the head, advanced before use. */
Valvalion_DriveSegmentFollowers:
    movea.l  #ValvalionTrailXBuffer, a0
    movea.l  #ValvalionTrailYBuffer, a1
    movea.l  #ValvalionTrailTileAttributeBuffer, a2
    movea.l  #ValvalionFormationBaseRecord, a3
    move.w  #ValvalionFollowerCount-1, d0
Valvalion_DriveSegmentRecordLoop:
    lea.l  ValvalionTrailSampleStride(a0), a0
    lea.l  ValvalionTrailSampleStride(a1), a1
    lea.l  ValvalionTrailSampleStride(a2), a2
    lea.l  ObjectRecordSize(a3), a3
    move.w  (a0), recScreenX(a3)
    move.w  (a1), recScreenY(a3)
    move.w  (a2), recTileAttributes(a3)
    dbra  d0, Valvalion_DriveSegmentRecordLoop
    rts
Valvalion_ChooseLungeHeading:
    move.w  RunningRank.w, d3
    asl.w  #0x2, d3
    addi.w  #0xe0, d3
    move.w  recScreenX(a5), d0
    move.w  recScreenY(a5), d1
    move.w  RandomState.w, d2
    andi.w  #0x70, d2
    cmpi.w  #0x0, recMotionX(a5)
    bpl.opt  Valvalion_CheckRightLungeBoundary
    cmpi.w  #0xa0, d0
    bmi.opt  Valvalion_SelectLeftBoundaryLunge
    bra.opt  Valvalion_CheckVerticalLungeLane
Valvalion_CheckRightLungeBoundary:
    cmpi.w  #0x1a0, d0
    bpl.opt  Valvalion_SelectRightBoundaryLunge
Valvalion_CheckVerticalLungeLane:
    cmpi.w  #0x0, recMotionY(a5)
    bpl.opt  Valvalion_CheckRankLungeLane
    cmpi.w  #0xb0, d1
    bmi.opt  Valvalion_SelectUpperBoundaryLunge
    rts
Valvalion_CheckRankLungeLane:
    cmp.w  d3, d1
    bpl.opt  Valvalion_SelectLowerBoundaryLunge
    rts
Valvalion_SelectLeftBoundaryLunge:
    addi.w  #0x40, d2
    bra.opt  Valvalion_CommitLungeHeadingTarget
Valvalion_SelectRightBoundaryLunge:
    addi.w  #0x140, d2
    bra.opt  Valvalion_CommitLungeHeadingTarget
Valvalion_SelectUpperBoundaryLunge:
    addi.w  #0x1c0, d2
    bra.opt  Valvalion_CommitLungeHeadingTarget
Valvalion_SelectLowerBoundaryLunge:
    addi.w  #0xc0, d2
Valvalion_CommitLungeHeadingTarget:
    move.w  d2, valvalionTargetHeadingAngle(a5)
    move.w  #ValvalionLifecyclePhase_TurnTowardTarget, valvalionLifecyclePhase(a5)
    rts
Valvalion_UpdateCenterRegionCadence:
    cmpi.w  #0xe0, recScreenX(a5)
    bmi.opt  Valvalion_CenterRegionCadenceDone
    cmpi.w  #0x160, recScreenX(a5)
    bpl.opt  Valvalion_CenterRegionCadenceDone
    cmpi.w  #0xb8, recScreenY(a5)
    bmi.opt  Valvalion_CenterRegionCadenceDone
    cmpi.w  #0xd0, recScreenY(a5)
    bpl.opt  Valvalion_CenterRegionCadenceDone
    subq.w  #0x1, valvalionCenterRegionCadenceBudget(a5)
    bpl.opt  Valvalion_CenterRegionCadenceDone
    movea.l  #Valvalion_CenterRegionCadenceBudgetByRank, a0
    move.w  RunningRank.w, d0
    move.w  (a0, d0.w), valvalionCenterRegionCadenceBudget(a5)
    btst  #0x1, RandomState_Byte1.w
    bne.opt  Valvalion_EnterRotationCyclePhase
    move.w  #ValvalionLifecyclePhase_RotateTowardRightBoundary, valvalionLifecyclePhase(a5)
Valvalion_CenterRegionCadenceDone:
    rts
Valvalion_EnterRotationCyclePhase:
    move.w  RandomState.w, d0
    andi.w  #0x3, d0
    addq.w  #0x1, d0
    /* Lifecycle phases $18/$1C reuse +$50 as a phase-union word. */
    move.w  d0, valvalionRotationCycleCounter(a5)
    move.w  #ValvalionLifecyclePhase_CountRotationCycles, valvalionLifecyclePhase(a5)
    rts

/*
 * Indexed by the even RunningRank byte offset. Entries $00-$08 provide the
 * center-region cadence budgets $20,$18,$10,$0C,$08; ranks $0A-$0E read the
 * explicit zero tail. A zero means the next qualifying center-region update
 * immediately selects the next phase.
 */
Valvalion_CenterRegionCadenceBudgetByRank:
    .2byte  0x0020,0x0018,0x0010,0x000C,0x0008,0x0000,0x0000,0x0000

/*
 * @input A5 heading/target WORDs in $00..$1FE; mask ignores the low target bit
 * @trash D0-D2
 * @preserve D3-D7 A0-A6
 * @effect step $10 along shorter masked delta, backward at half-turn tie;
 *         stepped heading rounds to $10 boundary. Already aligned retains it.
 * @note Z=1 only for zero ENTRY delta, not a step arriving at the target.
 *       Otherwise final self-MOVE $1FE forces NZVC=0. X from step ADD/SUB or
 *       retained on equality; upper SR retained, no ports/queue, SP balanced.
 */
Valvalion_StepHeadingTowardTarget:
    move.w  valvalionCurrentHeadingAngle(a5), d0
    move.w  valvalionTargetHeadingAngle(a5), d1
    move.w  #ValvalionHeadingWordMask, d2
    sub.w  d0, d1
    and.w  d2, d1
    beq.opt  Valvalion_HeadingAlreadyAtTarget
    cmpi.w  #ValvalionHeadingHalfTurn, d1
    bpl.opt  Valvalion_StepHeadingBackward
    addi.w  #ValvalionHeadingStep, d0
    bra.opt  Valvalion_StoreSteppedHeading
Valvalion_StepHeadingBackward:
    subi.w  #ValvalionHeadingStep, d0
Valvalion_StoreSteppedHeading:
    andi.w  #ValvalionHeadingTurnMask, d0
    move.w  d0, valvalionCurrentHeadingAngle(a5)
    move.w  d2, d2
Valvalion_HeadingAlreadyAtTarget:
    rts
/* @input A5 head and valid selected player pointer; heading in $00..$1FE
 * @trash D0-D3 A0
 * @preserve D4-D7 A1-A6
 * @effect sets phase-$1C latch only when unwrapped target-current is -16..+15
 * @note Negative error is one's complement, not absolute value; no seam wrap.
 *       Existing latch is never cleared here. No ports/queue, upper SR retained,
 *       CCR/X internal and stack balanced. Shared angle worker owns zero delta. */
Valvalion_AlignHeadingToPlayer:
    movea.w  DicePalaceActivePlayerRecord.w, a0
    move.w  recScreenX(a5), d0
    move.w  recScreenY(a0), d1
    sub.w  recScreenX(a0), d0
    sub.w  recScreenY(a5), d1
    jsr  Angle_FromDeltaXY.l
    move.w  d2, d3
    asr.w  #0x7, d2
    addi.w  #0x180, d2
    andi.w  #ValvalionHeadingWordMask, d2
    sub.w  valvalionCurrentHeadingAngle(a5), d2
    bpl.opt  Valvalion_NormalizeHeadingError
    eori.w  #0xffff, d2
Valvalion_NormalizeHeadingError:
    cmpi.w  #0x10, d2
    bpl.opt  Valvalion_HeadingAlignmentCheckDone
    /* A near-enough heading sets the phase-$1C alignment latch. */
    move.w  #0x1, valvalionHeadingAlignmentLatched(a5)
Valvalion_HeadingAlignmentCheckDone:
    rts
/* @input A5 writable heading/sample-attributes/mapping; any heading WORD
 * @trash D0 D1 A0 A1
 * @preserve D2-D7 A2-A6
 * @effect sample attributes=(heading>>5)&7, head frame=(heading>>6)&7;
 *         head tile base is retained, these tables are not paired frames
 * @note Final NZVC=0 from nonzero ROM pointer, X from last ASR.W. Upper SR
 *       retained, no ports/queue and balanced stack. */
Valvalion_SetHeadFrame:
    move.w  valvalionCurrentHeadingAngle(a5), d0
    move.w  d0, d1
    asr.w  #ValvalionCollisionTailExclusion, d0
    andi.w  #0xe, d0
    movea.l  #Valvalion_HeadFacingMappingTable, a0
    movea.l  #Valvalion_TrailTileAttributesByHeading, a1
    move.w  (a1, d0.w), valvalionTrailSampleTileAttributes(a5)
    asr.w  #0x4, d1
    andi.w  #0x1c, d1
    move.l  (a0, d1.w), recMappingFrame(a5)
    rts

/*
 * Follower tile attributes: (heading >> 5) & 7 selects the trail sample word.
 * This table repeats at heading $100; it is not paired one-to-one with the
 * head mappings below. The head retains its own tile base $300.
 */
Valvalion_TrailTileAttributesByHeading:
    .2byte  0x2324,0x231B,0x2312,0x2309,0x2300,0x2B09,0x2B12,0x2B1B

/*
 * Head mapping slots: (heading >> 6) & 7, over the full $200 heading cycle.
 */
Valvalion_HeadFacingMappingTable:
    .4byte  Valvalion_HeadFacing0Frame
    .4byte  Valvalion_HeadFacing1Frame
    .4byte  Valvalion_HeadFacing2Frame
    .4byte  Valvalion_HeadFacing3Frame
    .4byte  Valvalion_HeadFacing4Frame
    .4byte  Valvalion_HeadFacing5Frame
    .4byte  Valvalion_HeadFacing6Frame
    .4byte  Valvalion_HeadFacing7Frame
