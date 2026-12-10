/* MODULE OWNERSHIP */
/* @module swapping_reg_boss $03F774 $04050E */
/* @region m68k_code swapping_reg_boss_entry $03F774 $03F78A */
/* @region pointer_table swapping_reg_dispatch_table $03F78A $03F802 */
/* @region m68k_code swapping_reg_intro_and_ascent $03F802 $03FACC */
/* @region structured_data swapping_reg_boss_vulcan_wait_by_rank $03FACC $03FADC */
/* @region m68k_code swapping_reg_proj_turn_cycle $03FADC $03FE0E */
/* @region structured_data swapping_reg_boss_bend_hold_by_rank $03FE0E $03FE1E */
/* @region m68k_code swapping_reg_boss_swapping_reg_initialize_eighteen_segment_body $03FE1E $03FED8 */
/* @region structured_data swapping_reg_boss_swapping_reg_segmentanimationindices $03FED8 $03FF20 */
/* @region m68k_code swapping_reg_boss_swapping_reg_segment_support $03FF20 $040384 */
/* @region structured_data swapping_reg_boss_vulcan_launch_angles $040384 $040394 */
/* @region m68k_code swapping_reg_boss_swapping_reg_offset_and_reg_vulcan_projectile_support $040394 $040506 */
/* @region structured_data swapping_reg_boss_reg_vulcan_projectile_animation_cycle $040506 $04050E */
/* @external AwardScore $0035D6 */
/* @external AppearanceScript_SparkPal0Fade $056450 */
/* @external BannerMessageList_SwappingReg $03992C */
/* @external FindFreeRecord_D400 $055FC0 */
/* @external MoveRecordsWithLeader $043906 */
/* @external FlyingBattleshipOrbitingShooter_AddSceneCameraOffset $040AC6 */
/* @external FlyingBattleshipOrbitingShooter_CopyTileAttributesToRegBodyRecords $040A74 */
/* @external PackedSpriteAnimation_PackedBankA_62 $0DFF4E */
/* @external PackedSpriteAnimation_PackedBankA_52 $0DF81A */
/* @external PackedSpriteAnimation_PackedBankA_66 $0E00CC */
/* @external PackedSpriteAnimation_PackedBankA_64 $0E002A */
/* @external PackedSpriteAnimation_PackedBankA_67 $0E0108 */
/* @external PackedSpriteAnimation_PackedBankA_49 $0DF538 */
/* @external PackedSpriteAnimation_PackedBankA_57 $0DFC4E */
/* @external PackedSpriteAnimation_PackedBankA_59 $0DFC8E */
/* @external PickTargetPlayerByFrameBit $029E9C */
/* @external RetireNonmatchingRecordsInAllPools $02A0E0 */
/* @external SoundCommandQueue_Enqueue $003196 */
/* @external SineTable $02977C */
/* @external CosineTable $0297FC */
/* END MODULE OWNERSHIP */
/*
 * Swapping Reg's banner-gated, eighteen-record body and combat/defeat cycle.
 * Reg Vulcan is shared with the ranked and orbiting ship shooters; callers
 * choose its birth cadence and velocity, this owner installs and converts it.
 */

    .section .rom.swapping_reg_boss,"ax",@progbits

    .global SwappingReg_Update
    .global RegVulcanProjectile_Update

    .extern AwardScore
    .extern AppearanceScript_SparkPal0Fade
    .extern BannerMessageList_SwappingReg
    .extern FindFreeRecord_D400
    .extern MoveRecordsWithLeader
    .extern FlyingBattleshipOrbitingShooter_AddSceneCameraOffset
    .extern FlyingBattleshipOrbitingShooter_CopyTileAttributesToRegBodyRecords
    .extern PackedSpriteAnimation_PackedBankA_62
    .extern PackedSpriteAnimation_PackedBankA_52
    .extern PackedSpriteAnimation_PackedBankA_66
    .extern PackedSpriteAnimation_PackedBankA_64
    .extern PackedSpriteAnimation_PackedBankA_67
    .extern PackedSpriteAnimation_PackedBankA_49
    .extern PackedSpriteAnimation_PackedBankA_57
    .extern PackedSpriteAnimation_PackedBankA_59
    .extern PickTargetPlayerByFrameBit
    .extern RetireNonmatchingRecordsInAllPools
    .extern SineTable
    .extern CosineTable
    .extern SoundCommandQueue_Enqueue

    .include "../../gnu/shared_routines.inc"
    .include "../../gnu/game_ram.inc"
#include "../../gnu/objects/collision_fields.inc"
    .include "../../gnu/objects/render_fields.inc"
    .include "../../gnu/objects/record_fields.inc"
    .include "../../gnu/objects/selectors.inc"
    .include "../../gnu/objects/formation_translation_fields.inc"
    .include "../../gnu/banner_modes.inc"
    .include "../../gnu/hardware/vdp.inc"

    .equ SwappingReg_Phase_BeginIntroduction, 0x00
    .equ SwappingReg_Phase_TrackBody, 0x04
    .equ SwappingReg_Phase_Rise, 0x08
    .equ SwappingReg_Phase_Settle, 0x0C
    .equ SwappingReg_Phase_DefeatFall, 0x10
    .equ SwappingReg_Phase_RestoreMirroredBends, 0x14
    .equ SwappingReg_Phase_RampBends, 0x18
    .equ SwappingReg_Phase_WaitVulcan, 0x1C
    .equ SwappingReg_Phase_CenterVolley, 0x20
    .equ SwappingReg_Phase_SelectTurn, 0x24
    .equ SwappingReg_Phase_ResumeTurn, 0x28
    .equ SwappingReg_Phase_LeftNegativeStep, 0x2C
    .equ SwappingReg_Phase_LeftHold, 0x30
    .equ SwappingReg_Phase_LeftVolley, 0x34
    .equ SwappingReg_Phase_RestoreLeftBend, 0x38
    .equ SwappingReg_Phase_RightPositiveStep, 0x3C
    .equ SwappingReg_Phase_RightHold, 0x40
    .equ SwappingReg_Phase_RightVolley, 0x44
    .equ SwappingReg_Phase_RestoreRightAndResumeLeft, 0x48
    .equ SwappingReg_Phase_RightNegativeStep, 0x4C
    .equ SwappingReg_Phase_RightHoldRepeat, 0x50
    .equ SwappingReg_Phase_RightVolleyRepeat, 0x54
    .equ SwappingReg_Phase_RestoreRightBend, 0x58
    .equ SwappingReg_Phase_LeftPositiveStep, 0x5C
    .equ SwappingReg_Phase_LeftHoldRepeat, 0x60
    .equ SwappingReg_Phase_LeftVolleyRepeat, 0x64
    .equ SwappingReg_Phase_RestoreLeftAndResumeRight, 0x68
    .equ SwappingReg_Phase_StartBanner, 0x6C
    .equ SwappingReg_Phase_WaitBanner, 0x70
    .equ SwappingReg_Phase_BuildBody, 0x74

/* WORD private fields overlay the common $60-byte record. */
    .equ SwappingReg_LifecyclePhase, recState
    .equ SwappingReg_OffsetXInteger, FormationTranslation_OffsetX
    .equ SwappingReg_LeftChainExtentX, 0x4A
    .equ SwappingReg_OffsetYInteger, FormationTranslation_OffsetY
    .equ SwappingReg_RightChainExtentX, 0x4E
    .equ SwappingReg_RightChainOffsetY, 0x52
    .equ SwappingReg_LeftBendOffsetY, 0x54
    .equ SwappingReg_RightBendOffsetY, 0x56
    .equ SwappingReg_LeftChainOffsetY, 0x58
    .equ SwappingReg_OscillationPhase, 0x5A
    .equ SwappingReg_SegmentStepCountdown, 0x5C
    .equ SwappingReg_SegmentStepPatternByte, 0x5D /* BYTE low half of countdown */
    /* +5E is phase-owned: countdown, negative ramp, return phase, saved X. */
    .equ SwappingReg_PhaseCountdown, 0x5E
    .equ SwappingReg_BendRampCountdown, 0x5E
    .equ SwappingReg_ReturnPhase, 0x5E
    .equ SwappingReg_SavedDefeatX, 0x5E

    /* Root +4A/+4E reuse translation fractions as chain extents. Child offset
     * fractions survive; translation consumes only the high WORDs. */
    .equ SwappingReg_BendAcceleration, 0x5C /* LONG, in left band record */
    .equ SwappingReg_SceneHandoffFlags, SceneWorkspace8000+0x80 /* BYTE scene-local view */
    .equ SwapReg_HandoffActiveBit, 0
    .equ SwapReg_HandoffClear, 0
    .equ SwapReg_OscLower, 0
    .equ SwapReg_OscRaise, 2
    .equ SwapReg_StepNegateBit, 3
    .equ SwappingReg_LastBodyIndex, 17

    /* Root, two band edges, six members per chain, three packed displays.
     * The two contact/translation anchors are members, not extra records. */

    .equ SwappingReg_LeftBandRecord, FixedRecordC980+1*ObjectRecordSize
    .equ SwappingReg_RightBandRecord, FixedRecordC980+2*ObjectRecordSize
    .equ SwappingReg_LeftUpperJointRecord, FixedRecordC980+3*ObjectRecordSize
    .equ SwappingReg_LeftLowerJointRecord, FixedRecordC980+4*ObjectRecordSize
    .equ SwappingReg_LeftInnerLinkRecord, FixedRecordC980+5*ObjectRecordSize
    .equ SwappingReg_LeftMiddleLinkRecord, FixedRecordC980+6*ObjectRecordSize
    .equ SwappingReg_LeftOuterLinkRecord, FixedRecordC980+7*ObjectRecordSize
    .equ SwappingReg_LeftAnchorRecord, FixedRecordC980+8*ObjectRecordSize
    .equ SwappingReg_RightUpperJointRecord, FixedRecordC980+9*ObjectRecordSize
    .equ SwappingReg_RightLowerJointRecord, FixedRecordC980+10*ObjectRecordSize
    .equ SwappingReg_RightInnerLinkRecord, FixedRecordC980+11*ObjectRecordSize
    .equ SwappingReg_RightMiddleLinkRecord, FixedRecordC980+12*ObjectRecordSize
    .equ SwappingReg_RightOuterLinkRecord, FixedRecordC980+13*ObjectRecordSize
    .equ SwappingReg_RightAnchorRecord, FixedRecordC980+14*ObjectRecordSize
    .equ SwappingReg_CenterDisplayRecord, FixedRecordC980+15*ObjectRecordSize
    .equ SwappingReg_LeftDisplayRecord, FixedRecordC980+16*ObjectRecordSize
    .equ SwappingReg_RightDisplayRecord, FixedRecordC980+17*ObjectRecordSize

    .equ RegVulcanProjectile_LifecyclePhase, recState
    .equ RegVulcanProjectile_AppearanceScript, 0x48
    .equ SwappingReg_SegmentRiseMappingAnimation, PackedSpriteAnimation_PackedBankA_62
    .equ SwappingReg_SegmentNeutralMappingAnimation, PackedSpriteAnimation_PackedBankA_52
    .equ SwappingReg_ActiveTurnCenterMappingAnimation, PackedSpriteAnimation_PackedBankA_66
    .equ SwappingReg_ActiveTurnMappingAnimation, PackedSpriteAnimation_PackedBankA_64
    .equ SwappingReg_ActiveTurnOuterMappingAnimation, PackedSpriteAnimation_PackedBankA_67
    .equ SwappingReg_VulcanWaitMappingAnimation, PackedSpriteAnimation_PackedBankA_49
    .equ SwappingReg_LowDurAnimA, PackedSpriteAnimation_PackedBankA_57
    .equ SwappingReg_LowDurAnimB, PackedSpriteAnimation_PackedBankA_59

/*
 * The post-WallReboundDefeat spawn profile installs only the root selector.
 * Negative vitality enters defeat before dispatch in the same call.
 * @input A5.l = fixed C980 root; phase $00..$74 in steps of 4
 * @input RunningRank.w even $00..$0E; retained body/union fields belong to phase
 * @trash D0 D1 D2 D3 D7 A0 A1 A2 A3
 * @preserve D4 D5 D6 A4 A5 A6
 * @effect C980..D03F body poses/collision/motion, banners and scene flags;
 *         optional D400 shot/burst, packed-BCD 6804 score, A6/B6/BE sound
 * @effect defeat retires nonmatching C980..DFA0, A800 and C800..C920 records;
 *         selector $02BC survives; the scheduler performs later full clearing
 * @note partial initialization retains phase/fractions/policy and scratch;
 *       no RNG advance, direct VDP/DMA or stage clear; CCR internal, SP balanced
 */
SwappingReg_Update:
    move.w  recVitality(a5), d0
    bpl.opt  SwappingReg_DispatchLifecyclePhaseAfterDamageCheck
    bsr.w  SwappingReg_BeginDefeatSequence
SwappingReg_DispatchLifecyclePhaseAfterDamageCheck:
    movea.w  SwappingReg_LifecyclePhase(a5), a0
    movea.l  SwappingReg_LifecyclePhaseTable(pc, a0.w), a0
    jmp  (a0)

SwappingReg_LifecyclePhaseTable:
    .4byte  SwappingReg_BeginIntroduction /* phase $00 */
    .4byte  SwappingReg_TrackAscentBody /* phase $04 */
    .4byte  SwappingReg_RiseSegmentsAndLoadAnimation /* phase $08 */
    .4byte  SwappingReg_CompleteAscentAndSettle /* phase $0C */
    .4byte  SwappingReg_DefeatFallAndFinish /* phase $10 */
    .4byte  SwappingReg_ApplyMirroredOffsetsDuringTurn /* phase $14 */
    .4byte  SwappingReg_RampBendsAndLoadVulcanWait /* phase $18 */
    .4byte  SwappingReg_WaitForVulcanPatternWindow /* phase $1C */
    .4byte  SwappingReg_FireRegVulcanProjectilePattern /* phase $20 */
    .4byte  SwappingReg_SelectTurnDirection /* phase $24 */
    .4byte  SwappingReg_SelectFacingAndResumeTurn /* phase $28 */
    .4byte  SwappingReg_RunNegativeSegmentStepPhase /* phase $2C */
    .4byte  SwappingReg_RebuildBodyOffsetsAfterPattern /* phase $30 */
    .4byte  SwappingReg_LeftAnchorProjectilePattern /* phase $34 */
    .4byte  SwappingReg_RestoreLeftBendForStep /* phase $38 */
    .4byte  SwappingReg_RunPositiveSegmentStepPhase /* phase $3C */
    .4byte  SwappingReg_RebuildBodyOffsetsAfterPattern /* phase $40 */
    .4byte  SwappingReg_RightAnchorProjectilePattern /* phase $44 */
    .4byte  SwappingReg_RestoreRightBendAndResumeLeftStep /* phase $48 */
    .4byte  SwappingReg_ReverseRearSegmentStep /* phase $4C */
    .4byte  SwappingReg_RebuildBodyOffsetsAfterPattern /* phase $50 */
    .4byte  SwappingReg_RightAnchorProjectilePattern /* phase $54 */
    .4byte  SwappingReg_RestoreRightBendForStep /* phase $58 */
    .4byte  SwappingReg_AdvanceRearSegmentStep /* phase $5C */
    .4byte  SwappingReg_RebuildBodyOffsetsAfterPattern /* phase $60 */
    .4byte  SwappingReg_LeftAnchorProjectilePattern /* phase $64 */
    .4byte  SwappingReg_RestoreLeftBendAndResumeRightStep /* phase $68 */
    .4byte  SwappingReg_IntroStartBossActionBanner /* phase $6C */
    .4byte  SwappingReg_IntroWaitForBossActionBanner /* phase $70 */
    .4byte  SwappingReg_IntroBuildSegmentBody /* phase $74 */

SwappingReg_BeginIntroduction:
    move.w  #SwappingReg_Phase_StartBanner, SwappingReg_LifecyclePhase(a5)
    move.w  #0x40, SwappingReg_PhaseCountdown(a5)
    rts
/*
 * Introduction sequence: wait, start the four-record boss/action banner,
 * wait for the banner engine, then construct the multipart body.
 */
SwappingReg_IntroStartBossActionBanner:
    subq.w  #0x1, SwappingReg_PhaseCountdown(a5)
    bpl.opt  SwappingReg_IntroStartBossActionBanner_WaitForIntroTimer
    addq.w  #0x4, SwappingReg_LifecyclePhase(a5)
    bset  #SwapReg_HandoffActiveBit, SwappingReg_SceneHandoffFlags.w
    move.w  #BannerMode_BeginMessage, BannerMode.w
    move.l  #BannerMessageList_SwappingReg, BannerMessageListCursor.w
SwappingReg_IntroStartBossActionBanner_WaitForIntroTimer:
    rts
SwappingReg_IntroWaitForBossActionBanner:
    cmpi.w  #BannerMode_Idle, BannerMode.w
    bne.opt  SwappingReg_IntroWaitForBossActionBanner_WaitForBannerCompletion
    addq.w  #0x4, SwappingReg_LifecyclePhase(a5)
    move.w  #0x20, SwappingReg_PhaseCountdown(a5)
SwappingReg_IntroWaitForBossActionBanner_WaitForBannerCompletion:
    rts
SwappingReg_IntroBuildSegmentBody:
    subq.w  #0x1, SwappingReg_PhaseCountdown(a5)
    bpl.opt  SwappingReg_IntroBuildSegmentBody_WaitBeforeBodyBuild
    move.w  #SwappingReg_Phase_TrackBody, SwappingReg_LifecyclePhase(a5)
    move.w  #BannerMode_BossBarBegin, BannerMode.w
    move.w  #FixedRecordC980, BannerBossRecord.w
    move.w  #FixedRecordC980, FormationTranslation_AnchorRecord(a5)
    move.w  #0x220, recScreenX(a5)
    move.w  #0xc0, recScreenY(a5)
    bsr.w  SwappingReg_InitializeEighteenSegmentBody
    bsr.w  SwappingReg_ConfigureCollisionAndOuterSegments
    bsr.w  SwappingReg_RebuildSegmentOffsets
    move.w  #SwappingReg_LastBodyIndex, d7
    jsr  MoveRecordsWithLeader.l
SwappingReg_IntroBuildSegmentBody_WaitBeforeBodyBuild:
    rts
SwappingReg_TrackAscentBody:
    bsr.w  SwappingReg_UpdateOscillatingOffsetsAndSelectTurnPhase
    move.w  #SwappingReg_LeftAnchorRecord, FormationTranslation_AnchorRecord(a5)
    bsr.w  SwappingReg_RebuildSegmentOffsets
    move.w  d1, (SwappingReg_LeftAnchorRecord+recScreenY).w
    move.w  #SwappingReg_LastBodyIndex, d7
    jmp  MoveRecordsWithLeader.l
SwappingReg_RiseSegmentsAndLoadAnimation:
    addi.l  #0x4000, recMotionY(a5)
    bmi.opt  SwappingReg_RiseSegmentsAndLoadAnimation_UpdateBody
    addq.w  #0x4, SwappingReg_LifecyclePhase(a5)
    move.l  #SwappingReg_SegmentRiseMappingAnimation, (SwappingReg_CenterDisplayRecord+recMappingFrame).w
    move.w  #0x0, (SwappingReg_CenterDisplayRecord+recWordMappingTimer).w
    move.l  #SwappingReg_SegmentRiseMappingAnimation, (SwappingReg_LeftDisplayRecord+recMappingFrame).w
    move.w  #0x0, (SwappingReg_LeftDisplayRecord+recWordMappingTimer).w
    move.l  #SwappingReg_SegmentRiseMappingAnimation, (SwappingReg_RightDisplayRecord+recMappingFrame).w
    move.w  #0x0, (SwappingReg_RightDisplayRecord+recWordMappingTimer).w
SwappingReg_RiseSegmentsAndLoadAnimation_UpdateBody:
    bsr.w  SwappingReg_CopyVelocityToOuterSegments
    bsr.w  SwappingReg_UpdateMirroredSegmentOffsets
    move.w  #FixedRecordC980, FormationTranslation_AnchorRecord(a5)
    bsr.w  SwappingReg_RebuildSegmentOffsets
    move.w  #SwappingReg_LastBodyIndex, d7
    jmp  MoveRecordsWithLeader.l
SwappingReg_CompleteAscentAndSettle:
    addi.l  #0x4000, recMotionY(a5)
    move.w  #FixedRecordC980, FormationTranslation_AnchorRecord(a5)
    bsr.w  SwappingReg_RebuildSegmentOffsets
    subq.w  #0x8, d1
    cmp.w  (SwappingReg_LeftAnchorRecord+recScreenY).w, d1
    bpl.opt  SwappingReg_CompleteAscentAndSettle_ContinueBodyUpdate
    move.b  #0xa6, d0
    jsr  SoundCommandQueue_Enqueue.l
    move.w  #SwappingReg_Phase_TrackBody, SwappingReg_LifecyclePhase(a5)
    move.l  #0x0, recMotionX(a5)
    move.l  #0x0, recMotionY(a5)
    move.w  #SwapReg_OscLower, SwappingReg_OscillationPhase(a5)
    move.l  #SwappingReg_SegmentNeutralMappingAnimation, (SwappingReg_CenterDisplayRecord+recMappingFrame).w
    move.w  #0x0, (SwappingReg_CenterDisplayRecord+recWordMappingTimer).w
    move.l  #SwappingReg_SegmentNeutralMappingAnimation, (SwappingReg_LeftDisplayRecord+recMappingFrame).w
    move.w  #0x0, (SwappingReg_LeftDisplayRecord+recWordMappingTimer).w
    move.l  #SwappingReg_SegmentNeutralMappingAnimation, (SwappingReg_RightDisplayRecord+recMappingFrame).w
    move.w  #0x0, (SwappingReg_RightDisplayRecord+recWordMappingTimer).w
SwappingReg_CompleteAscentAndSettle_ContinueBodyUpdate:
    move.w  #SwappingReg_LastBodyIndex, d7
    jsr  MoveRecordsWithLeader.l
    bra.w  SwappingReg_CopyVelocityToOuterSegments
SwappingReg_DefeatFallAndFinish:
    btst  #SceneFrame_ParityBit, SceneFrameCounter_LowByte.w
    bne.opt  SwappingReg_DefeatFallAndFinish_UseFallbackScreenX
    move.w  SwappingReg_SavedDefeatX(a5), recScreenX(a5)
    bra.opt  SwappingReg_DefeatFallAndFinish_UpdateBodyMotion
SwappingReg_DefeatFallAndFinish_UseFallbackScreenX:
    move.w  #0x300, recScreenX(a5)
SwappingReg_DefeatFallAndFinish_UpdateBodyMotion:
    addi.l  #0x4000, recMotionY(a5)
    subq.w  #0x4, SwappingReg_LeftChainExtentX(a5)
    addq.w  #0x4, SwappingReg_RightChainExtentX(a5)
    bsr.w  SwappingReg_UpdateMirroredSegmentOffsets
    move.w  #FixedRecordC980, FormationTranslation_AnchorRecord(a5)
    bsr.w  SwappingReg_RebuildSegmentOffsets
    move.w  #SwappingReg_LastBodyIndex, d7
    jsr  MoveRecordsWithLeader.l
    cmpi.w  #0x160, recScreenY(a5)
    bpl.w  SwappingReg_FinishDefeat
    rts
SwappingReg_ApplyMirroredOffsetsDuringTurn:
    bsr.w  SwappingReg_UpdateMirroredSegmentOffsets
    cmpi.w  #0x0, SwappingReg_LeftBendOffsetY(a5)
    bne.opt  SwappingReg_ApplyOffsetsAndMoveBody
    addq.w  #0x4, SwappingReg_LifecyclePhase(a5)
    move.l  #SwappingReg_SegmentNeutralMappingAnimation, (SwappingReg_CenterDisplayRecord+recMappingFrame).w
    move.w  #0x0, (SwappingReg_CenterDisplayRecord+recWordMappingTimer).w
    move.l  #SwappingReg_SegmentNeutralMappingAnimation, (SwappingReg_LeftDisplayRecord+recMappingFrame).w
    move.w  #0x0, (SwappingReg_LeftDisplayRecord+recWordMappingTimer).w
    move.l  #SwappingReg_SegmentNeutralMappingAnimation, (SwappingReg_RightDisplayRecord+recMappingFrame).w
    move.w  #0x0, (SwappingReg_RightDisplayRecord+recWordMappingTimer).w
    move.w  #0xfff6, SwappingReg_BendRampCountdown(a5)
SwappingReg_ApplyOffsetsAndMoveBody:
    move.w  #SwappingReg_LeftAnchorRecord, FormationTranslation_AnchorRecord(a5)
    bsr.w  SwappingReg_RebuildSegmentOffsets
    move.w  d1, (SwappingReg_LeftAnchorRecord+recScreenY).w
    move.w  #SwappingReg_LastBodyIndex, d7
    jmp  MoveRecordsWithLeader.l
SwappingReg_WaitForVulcanPatternWindow:
    subq.w  #0x1, SwappingReg_PhaseCountdown(a5)
    bpl.opt  SwappingReg_ApplyOffsetsAndMoveBody
    addq.w  #0x4, SwappingReg_LifecyclePhase(a5)
    move.w  #0x60, SwappingReg_PhaseCountdown(a5)
    move.l  #SwappingReg_ActiveTurnCenterMappingAnimation, (SwappingReg_CenterDisplayRecord+recMappingFrame).w
    move.w  #0x0, (SwappingReg_CenterDisplayRecord+recWordMappingTimer).w
    move.l  #SwappingReg_ActiveTurnMappingAnimation, (SwappingReg_LeftDisplayRecord+recMappingFrame).w
    move.w  #0x0, (SwappingReg_LeftDisplayRecord+recWordMappingTimer).w
    move.l  #SwappingReg_ActiveTurnOuterMappingAnimation, (SwappingReg_RightDisplayRecord+recMappingFrame).w
    move.w  #0x0, (SwappingReg_RightDisplayRecord+recWordMappingTimer).w
    bra.opt  SwappingReg_ApplyOffsetsAndMoveBody
SwappingReg_RampBendsAndLoadVulcanWait:
    move.w  #0x0, SwappingReg_LeftBendOffsetY(a5)
    move.w  #0x0, SwappingReg_RightBendOffsetY(a5)
    btst  #SceneFrame_ParityBit, SceneFrameCounter_LowByte.w
    bne.opt  SwappingReg_ApplyOffsetsAndMoveBody
    move.w  SwappingReg_BendRampCountdown(a5), SwappingReg_LeftBendOffsetY(a5)
    move.w  SwappingReg_BendRampCountdown(a5), SwappingReg_RightBendOffsetY(a5)
    addq.w  #0x1, SwappingReg_BendRampCountdown(a5)
    bne.opt  SwappingReg_ApplyOffsetsAndMoveBody
    addq.w  #0x4, SwappingReg_LifecyclePhase(a5)
    move.l  #SwappingReg_VulcanWaitMappingAnimation, (SwappingReg_CenterDisplayRecord+recMappingFrame).w
    move.w  #0x0, (SwappingReg_CenterDisplayRecord+recWordMappingTimer).w
    move.l  #SwappingReg_VulcanWaitMappingAnimation, (SwappingReg_LeftDisplayRecord+recMappingFrame).w
    move.w  #0x0, (SwappingReg_LeftDisplayRecord+recWordMappingTimer).w
    move.l  #SwappingReg_VulcanWaitMappingAnimation, (SwappingReg_RightDisplayRecord+recMappingFrame).w
    move.w  #0x0, (SwappingReg_RightDisplayRecord+recWordMappingTimer).w
    movea.l  #SwappingReg_VulcanWaitByRank, a0
    move.w  RunningRank.w, d0
    move.w  (a0, d0.w), SwappingReg_PhaseCountdown(a5)
    bra.w  SwappingReg_ApplyOffsetsAndMoveBody

/*
 * Eight WORD waits before the center volley; RunningRank is a byte offset.
 */
SwappingReg_VulcanWaitByRank:
    .2byte  0x0020
    .2byte  0x001C
    .2byte  0x0018
    .2byte  0x0014
    .2byte  0x0010
    .2byte  0x0008
    .2byte  0x0006
    .2byte  0x0004

/* Countdown expiry changes the next phase, but still attempts this frame's shot. */
SwappingReg_FireRegVulcanProjectilePattern:
    subq.w  #0x1, SwappingReg_PhaseCountdown(a5)
    bpl.opt  SwappingReg_FireRegVulcanProjectilePattern_UpdateProjectilePattern
    move.w  #SwappingReg_Phase_TrackBody, SwappingReg_LifecyclePhase(a5)
SwappingReg_FireRegVulcanProjectilePattern_UpdateProjectilePattern:
    move.w  #0x0, SwappingReg_LeftBendOffsetY(a5)
    btst  #SceneFrame_2FrameToggleBit, SceneFrameCounter_LowByte.w
    bne.opt  SwappingReg_FireRegVulcanProjectilePattern_SpawnProjectileIfDue
    move.w  #0xfffc, SwappingReg_LeftBendOffsetY(a5)
SwappingReg_FireRegVulcanProjectilePattern_SpawnProjectileIfDue:
    move.w  SwappingReg_LeftBendOffsetY(a5), SwappingReg_RightBendOffsetY(a5)
    movea.w  #FixedRecordC980, a1
    bsr.w  SwappingReg_SpawnRegVulcanProjectileFromAnchorEveryFourFrames
    bra.w  SwappingReg_ApplyOffsetsAndMoveBody
SwappingReg_SelectTurnDirection:
    bsr.w  SwappingReg_UpdateMirroredSegmentOffsets
    cmpi.w  #0x0, SwappingReg_LeftBendOffsetY(a5)
    bne.w  SwappingReg_ApplyOffsetsAndMoveBody
    addq.w  #0x4, SwappingReg_LifecyclePhase(a5)
    move.w  #0xffff, SwappingReg_SegmentStepCountdown(a5)
    cmpi.w  #0x120, recScreenX(a5)
    bpl.opt  SwappingReg_SelectTurnDirection_ChooseRightwardMotion
    move.w  #SwappingReg_Phase_RightNegativeStep, SwappingReg_LifecyclePhase(a5)
    rts
SwappingReg_SelectTurnDirection_ChooseRightwardMotion:
    move.w  #SwappingReg_Phase_LeftNegativeStep, SwappingReg_LifecyclePhase(a5)
    rts
/* $28 sets H-flip on the three packed displays, not visibility. In the
 * middle X band it restores the saved $2C/$4C phase without moving the body. */
SwappingReg_SelectFacingAndResumeTurn:
    bsr.w  FlyingBattleshipOrbitingShooter_CopyTileAttributesToRegBodyRecords
    move.w  #0xf, SwappingReg_SegmentStepCountdown(a5)
    cmpi.w  #0x160, recScreenX(a5)
    bpl.opt  SwappingReg_SelectFacingAndResumeTurn_SetHorizontalFlip
    cmpi.w  #0x100, recScreenX(a5)
    bmi.opt  SwappingReg_SelectFacingAndResumeTurn_ClearHorizontalFlip
    move.w  SwappingReg_ReturnPhase(a5), SwappingReg_LifecyclePhase(a5)
    rts
SwappingReg_SelectFacingAndResumeTurn_ClearHorizontalFlip:
    andi.w  #0xf7ff, (SwappingReg_CenterDisplayRecord+recTileAttributes).w
    andi.w  #0xf7ff, (SwappingReg_LeftDisplayRecord+recTileAttributes).w
    andi.w  #0xf7ff, (SwappingReg_RightDisplayRecord+recTileAttributes).w
    move.w  #SwappingReg_Phase_RightNegativeStep, SwappingReg_LifecyclePhase(a5)
    bra.w  SwappingReg_ApplyOffsetsAndMoveBody
SwappingReg_SelectFacingAndResumeTurn_SetHorizontalFlip:
    ori.w  #0x800, (SwappingReg_CenterDisplayRecord+recTileAttributes).w
    ori.w  #0x800, (SwappingReg_LeftDisplayRecord+recTileAttributes).w
    ori.w  #0x800, (SwappingReg_RightDisplayRecord+recTileAttributes).w
    addq.w  #0x4, SwappingReg_LifecyclePhase(a5)
    bra.w  SwappingReg_ApplyOffsetsAndMoveBody
SwappingReg_RunNegativeSegmentStepPhase:
    bsr.w  FlyingBattleshipOrbitingShooter_CopyTileAttributesToRegBodyRecords
    subq.w  #0x1, SwappingReg_SegmentStepCountdown(a5)
    bpl.opt  SwappingReg_RunNegativeSegmentStepPhase_ApplyCountdownOffsets
    bsr.w  SwappingReg_StepSegmentOffsetsNegative
    bsr.w  SwappingReg_AccelerateLeftBend
    cmpi.w  #0xfff4, SwappingReg_LeftChainExtentX(a5)
    beq.opt  SwappingReg_RunNegativeSegmentStepPhase_ApplyCompletedNegativeStep
    move.w  #SwappingReg_Phase_LeftNegativeStep, SwappingReg_LifecyclePhase(a5)
SwappingReg_RunNegativeSegmentStepPhase_ApplyCompletedNegativeStep:
    move.w  #SwappingReg_RightAnchorRecord, FormationTranslation_AnchorRecord(a5)
    bra.w  SwappingReg_RefreshBodyAfterPhaseAction
SwappingReg_RunNegativeSegmentStepPhase_ApplyCountdownOffsets:
    bsr.w  SwappingReg_SetPairedSegmentOffsetsFromCountdown
    move.w  #SwappingReg_RightAnchorRecord, FormationTranslation_AnchorRecord(a5)
    bra.w  SwappingReg_RefreshBodyAfterPhaseAction
SwappingReg_RebuildBodyOffsetsAfterPattern:
    subq.w  #0x1, SwappingReg_PhaseCountdown(a5)
    bpl.opt  SwappingReg_RebuildBodyOffsetsAfterPattern_RebuildBodyOffsets
    addq.w  #0x4, SwappingReg_LifecyclePhase(a5)
    move.w  #0x40, SwappingReg_PhaseCountdown(a5)
SwappingReg_RebuildBodyOffsetsAfterPattern_RebuildBodyOffsets:
    bsr.w  SwappingReg_RebuildSegmentOffsets
    movea.w  FormationTranslation_AnchorRecord(a5), a0
    move.w  d1, recScreenY(a0)
    move.w  #SwappingReg_LastBodyIndex, d7
    jmp  MoveRecordsWithLeader.l
SwappingReg_LeftAnchorProjectilePattern:
    move.w  #0xffe0, SwappingReg_LeftBendOffsetY(a5)
    move.w  #0x0, SwappingReg_RightBendOffsetY(a5)
    move.w  #0x4, SwappingReg_LeftChainOffsetY(a5)
    move.w  #0x2, SwappingReg_RightChainOffsetY(a5)
    btst  #SceneFrame_2FrameToggleBit, SceneFrameCounter_LowByte.w
    bne.opt  SwappingReg_LeftAnchorProjectilePattern_TickPatternTimer
    move.w  #0xffe4, SwappingReg_LeftBendOffsetY(a5)
    move.w  #0xfffe, SwappingReg_RightBendOffsetY(a5)
    move.w  #0x0, SwappingReg_LeftChainOffsetY(a5)
    move.w  #0x4, SwappingReg_RightChainOffsetY(a5)
SwappingReg_LeftAnchorProjectilePattern_TickPatternTimer:
    subq.w  #0x1, SwappingReg_PhaseCountdown(a5)
    bpl.opt  SwappingReg_LeftAnchorProjectilePattern_SpawnCurrentProjectile
    addq.w  #0x4, SwappingReg_LifecyclePhase(a5)
    move.w  #0xffe0, SwappingReg_LeftBendOffsetY(a5)
    move.w  #0x0, SwappingReg_RightBendOffsetY(a5)
    move.w  #0x0, SwappingReg_LeftChainOffsetY(a5)
    move.w  #0x0, SwappingReg_RightChainOffsetY(a5)
SwappingReg_LeftAnchorProjectilePattern_SpawnCurrentProjectile:
    movea.w  #SwappingReg_LeftAnchorRecord, a1
SwappingReg_TriggerAnchorProjectile:
    bsr.w  SwappingReg_SpawnRegVulcanProjectileFromAnchorEveryFourFrames
SwappingReg_RefreshBodyAfterPhaseAction:
    bsr.w  SwappingReg_RebuildSegmentOffsets
    movea.w  FormationTranslation_AnchorRecord(a5), a0
    move.w  d1, recScreenY(a0)
    move.w  #SwappingReg_LastBodyIndex, d7
    jmp  MoveRecordsWithLeader.l
SwappingReg_RestoreLeftBendForStep:
    bsr.w  FlyingBattleshipOrbitingShooter_CopyTileAttributesToRegBodyRecords
    move.w  #0xf, SwappingReg_SegmentStepCountdown(a5)
    bsr.w  SwappingReg_RestoreLeftBendTowardZero
    move.w  #SwappingReg_RightAnchorRecord, FormationTranslation_AnchorRecord(a5)
    bra.opt  SwappingReg_RefreshBodyAfterPhaseAction
SwappingReg_RunPositiveSegmentStepPhase:
    bsr.w  FlyingBattleshipOrbitingShooter_CopyTileAttributesToRegBodyRecords
    subq.w  #0x1, SwappingReg_SegmentStepCountdown(a5)
    bpl.opt  SwappingReg_RunPositiveSegmentStepPhase_ApplyCountdownOffsets
    bsr.w  SwappingReg_StepSegmentOffsetsPositive
    bsr.w  SwappingReg_AccelerateRightBend
    cmpi.w  #0x2, SwappingReg_LeftChainExtentX(a5)
    beq.opt  SwappingReg_RunPositiveSegmentStepPhase_ApplyCompletedPositiveStep
    move.w  #SwappingReg_Phase_RightPositiveStep, SwappingReg_LifecyclePhase(a5)
SwappingReg_RunPositiveSegmentStepPhase_ApplyCompletedPositiveStep:
    move.w  #SwappingReg_LeftAnchorRecord, FormationTranslation_AnchorRecord(a5)
    bra.opt  SwappingReg_RefreshBodyAfterPhaseAction
SwappingReg_RunPositiveSegmentStepPhase_ApplyCountdownOffsets:
    bsr.w  SwappingReg_SetPairedSegmentOffsetsFromCountdown
    move.w  #SwappingReg_LeftAnchorRecord, FormationTranslation_AnchorRecord(a5)
    bra.opt  SwappingReg_RefreshBodyAfterPhaseAction
SwappingReg_RightAnchorProjectilePattern:
    move.w  #0xffe0, SwappingReg_RightBendOffsetY(a5)
    move.w  #0x0, SwappingReg_LeftBendOffsetY(a5)
    move.w  #0x2, SwappingReg_LeftChainOffsetY(a5)
    move.w  #0x4, SwappingReg_RightChainOffsetY(a5)
    btst  #SceneFrame_2FrameToggleBit, SceneFrameCounter_LowByte.w
    bne.opt  SwappingReg_RightAnchorProjectilePattern_AdvanceSpawnPhase
    move.w  #0xffe4, SwappingReg_RightBendOffsetY(a5)
    move.w  #0xfffe, SwappingReg_LeftBendOffsetY(a5)
    move.w  #0x4, SwappingReg_LeftChainOffsetY(a5)
    move.w  #0x0, SwappingReg_RightChainOffsetY(a5)
SwappingReg_RightAnchorProjectilePattern_AdvanceSpawnPhase:
    subq.w  #0x1, SwappingReg_PhaseCountdown(a5)
    bpl.opt  SwappingReg_RightAnchorProjectilePattern_TriggerRearAnchorProjectile
    addq.w  #0x4, SwappingReg_LifecyclePhase(a5)
    move.w  #0xffe0, SwappingReg_RightBendOffsetY(a5)
    move.w  #0x0, SwappingReg_LeftBendOffsetY(a5)
    move.w  #0x0, SwappingReg_LeftChainOffsetY(a5)
    move.w  #0x0, SwappingReg_RightChainOffsetY(a5)
SwappingReg_RightAnchorProjectilePattern_TriggerRearAnchorProjectile:
    movea.w  #SwappingReg_RightAnchorRecord, a1
    bra.w  SwappingReg_TriggerAnchorProjectile
SwappingReg_RestoreRightBendAndResumeLeftStep:
    bsr.w  FlyingBattleshipOrbitingShooter_CopyTileAttributesToRegBodyRecords
    bsr.w  SwappingReg_RestoreRightBendTowardZero
    cmpi.w  #0x0, SwappingReg_RightBendOffsetY(a5)
    bne.opt  SwappingReg_RestoreRightBendAndResumeLeftStep_ContinueBodyUpdate
    move.w  #SwappingReg_Phase_ResumeTurn, SwappingReg_LifecyclePhase(a5)
    move.w  #SwappingReg_Phase_LeftNegativeStep, SwappingReg_ReturnPhase(a5)
SwappingReg_RestoreRightBendAndResumeLeftStep_ContinueBodyUpdate:
    bra.w  SwappingReg_RefreshBodyAfterPhaseAction
SwappingReg_ReverseRearSegmentStep:
    bsr.w  FlyingBattleshipOrbitingShooter_CopyTileAttributesToRegBodyRecords
    subq.w  #0x1, SwappingReg_SegmentStepCountdown(a5)
    bpl.opt  SwappingReg_ReverseRearSegmentStep_ApplyCountdownOffsets
    bsr.w  SwappingReg_StepSegmentOffsetsNegative
    bsr.w  SwappingReg_AccelerateRightBend
    cmpi.w  #0xfff4, SwappingReg_LeftChainExtentX(a5)
    beq.opt  SwappingReg_ReverseRearSegmentStep_CompleteStep
    move.w  #SwappingReg_Phase_RightNegativeStep, SwappingReg_LifecyclePhase(a5)
SwappingReg_ReverseRearSegmentStep_CompleteStep:
    move.w  #SwappingReg_LeftAnchorRecord, FormationTranslation_AnchorRecord(a5)
    bra.w  SwappingReg_RefreshBodyAfterPhaseAction
SwappingReg_ReverseRearSegmentStep_ApplyCountdownOffsets:
    bsr.w  SwappingReg_SetPairedSegmentOffsetsFromCountdown
    move.w  #SwappingReg_LeftAnchorRecord, FormationTranslation_AnchorRecord(a5)
    bra.w  SwappingReg_RefreshBodyAfterPhaseAction
SwappingReg_RestoreRightBendForStep:
    bsr.w  FlyingBattleshipOrbitingShooter_CopyTileAttributesToRegBodyRecords
    move.w  #0xf, SwappingReg_SegmentStepCountdown(a5)
    bsr.w  SwappingReg_RestoreRightBendTowardZero
    move.w  #SwappingReg_LeftAnchorRecord, FormationTranslation_AnchorRecord(a5)
    bra.w  SwappingReg_RefreshBodyAfterPhaseAction
SwappingReg_AdvanceRearSegmentStep:
    bsr.w  FlyingBattleshipOrbitingShooter_CopyTileAttributesToRegBodyRecords
    subq.w  #0x1, SwappingReg_SegmentStepCountdown(a5)
    bpl.opt  SwappingReg_AdvanceRearSegmentStep_ApplyCountdownOffsets
    bsr.w  SwappingReg_StepSegmentOffsetsPositive
    bsr.w  SwappingReg_AccelerateLeftBend
    cmpi.w  #0x2, SwappingReg_LeftChainExtentX(a5)
    beq.opt  SwappingReg_AdvanceRearSegmentStep_CompleteStep
    move.w  #SwappingReg_Phase_LeftPositiveStep, SwappingReg_LifecyclePhase(a5)
SwappingReg_AdvanceRearSegmentStep_CompleteStep:
    move.w  #SwappingReg_RightAnchorRecord, FormationTranslation_AnchorRecord(a5)
    bra.w  SwappingReg_RefreshBodyAfterPhaseAction
SwappingReg_AdvanceRearSegmentStep_ApplyCountdownOffsets:
    bsr.w  SwappingReg_SetPairedSegmentOffsetsFromCountdown
    move.w  #SwappingReg_RightAnchorRecord, FormationTranslation_AnchorRecord(a5)
    bra.w  SwappingReg_RefreshBodyAfterPhaseAction
SwappingReg_RestoreLeftBendAndResumeRightStep:
    bsr.w  FlyingBattleshipOrbitingShooter_CopyTileAttributesToRegBodyRecords
    bsr.w  SwappingReg_RestoreLeftBendTowardZero
    cmpi.w  #0x0, SwappingReg_LeftBendOffsetY(a5)
    bne.opt  SwappingReg_RestoreLeftBendAndResumeRightStep_ContinueBodyUpdate
    move.w  #SwappingReg_Phase_ResumeTurn, SwappingReg_LifecyclePhase(a5)
    move.w  #SwappingReg_Phase_RightNegativeStep, SwappingReg_ReturnPhase(a5)
SwappingReg_RestoreLeftBendAndResumeRightStep_ContinueBodyUpdate:
    bra.w  SwappingReg_RefreshBodyAfterPhaseAction

/*
 * Eight WORD holds after the bend ramp; RunningRank is a byte offset.
 */
SwappingReg_BendHoldByRank:
    .2byte  0x0040
    .2byte  0x0038
    .2byte  0x0030
    .2byte  0x0028
    .2byte  0x0020
    .2byte  0x0014
    .2byte  0x0010
    .2byte  0x000C

/*
 * Configure root plus seventeen adjacent records without clearing them.
 * Child type/render change, but phase/motion/fractions/collision policy retain
 * their previous values. Three displays switch to shared word-timed poses.
 */
SwappingReg_InitializeEighteenSegmentBody:
    move.w  #RecControl_RenderMoving, recRenderState(a5)
    movea.w  a5, a0
    movea.l  #SwappingReg_BodyPoseOffsets, a1
    movea.l  #SwappingReg_BodySingleSpritePoses, a2
    movea.l  #SwappingReg_BodyPriorityBuckets, a3
    moveq  #0, d0
    move.w  #SwappingReg_LastBodyIndex, d7
    bra.opt  SwappingReg_InitializeSegmentAppearanceFields
SwappingReg_PrepareChildRecordForReuse:
    move.w  #ObjectSelector_InactiveRecord, recType(a0)
    move.w  #RecControl_RenderEnabled, recRenderState(a0)
SwappingReg_InitializeSegmentAppearanceFields:
    move.b  (a3, d0.w), recRenderPriorityBucket(a0)
    move.b  (a1, d0.w), d1
    andi.w  #0xff, d1
    move.w  (a2, d1.w), recTileAttributes(a0)
    addq.w  #0x2, d1
    move.w  (a2, d1.w), recSingleSpriteSizeAndLink(a0)
    addq.w  #0x2, d1
    move.w  (a2, d1.w), recSingleSpriteOffsets(a0)
    lea.l  ObjectRecordSize(a0), a0
    addq.w  #0x1, d0
    dbra  d7, SwappingReg_PrepareChildRecordForReuse
    move.w  #0xe000, (SwappingReg_CenterDisplayRecord+recRenderState).w
    move.l  #SwappingReg_ActiveTurnMappingAnimation, (SwappingReg_CenterDisplayRecord+recMappingFrame).w
    move.w  #0x0, (SwappingReg_CenterDisplayRecord+recWordMappingTimer).w
    move.w  #0xe000, (SwappingReg_LeftDisplayRecord+recRenderState).w
    move.l  #SwappingReg_ActiveTurnMappingAnimation, (SwappingReg_LeftDisplayRecord+recMappingFrame).w
    move.w  #0x0, (SwappingReg_LeftDisplayRecord+recWordMappingTimer).w
    /* Original constructor repeats these three left-display writes. */
    move.w  #0xe000, (SwappingReg_LeftDisplayRecord+recRenderState).w
    move.l  #SwappingReg_ActiveTurnMappingAnimation, (SwappingReg_LeftDisplayRecord+recMappingFrame).w
    move.w  #0x0, (SwappingReg_LeftDisplayRecord+recWordMappingTimer).w
    move.w  #0xe000, (SwappingReg_RightDisplayRecord+recRenderState).w
    move.l  #SwappingReg_ActiveTurnMappingAnimation, (SwappingReg_RightDisplayRecord+recMappingFrame).w
    move.w  #0x0, (SwappingReg_RightDisplayRecord+recWordMappingTimer).w
    bset  #0x3, (SwappingReg_RightLowerJointRecord+recTileAttributes).w
    move.w  #0xf6f2, (SwappingReg_RightLowerJointRecord+recSingleSpriteOffsets).w
    rts

/*
 * Parallel eighteen-byte pose offsets and priority buckets, in body order.
 * Each pose is attributes.w, size/link.w, signed X/Y offsets packed in a WORD.
 * The last three records use word-timed packed animation after these poses.
 */
SwappingReg_BodyPoseOffsets:
    .byte  0x00,0x06,0x06,0x12,0x18,0x0C,0x0C,0x0C,0x00,0x12,0x18,0x0C,0x0C,0x0C,0x00,0x1E,0x1E,0x1E
SwappingReg_BodyPriorityBuckets:
    .byte  0x70,0x74,0x74,0x84,0x80,0x84,0x84,0x84,0x74,0x84,0x80,0x84,0x84,0x84,0x74,0x88,0x88,0x88
SwappingReg_BodySingleSpritePoses:
    .2byte  0x26C0,0x0F00,0xF0F0 /* root and contact anchors */
    .2byte  0x26D0,0x0F00,0xF0F0 /* band edges */
    .2byte  0x26E4,0x0300,0xFCF0 /* chain links */
    .2byte  0x26E0,0x0C00,0xF0FC /* upper joints */
    .2byte  0x26E8,0x0A00,0xF1F2 /* lower joints */
    .2byte  0x0B00,0x0500,0xF8F8 /* packed display tile base after conversion */

/*
 * Configure the controller's collision fields and the two outer segment groups.
 * $07F8 is the game's zero-based representation of the displayed 2041 vitality.
 */
SwappingReg_ConfigureCollisionAndOuterSegments:
    move.w  #0x7f8, recVitality(a5)
    move.b  #(1<<CollisionList2Bit), recCollisionMembership(a5)
    move.l  #RecBounds(-16, 16, -48, 48), recPrimaryBoundsLocalTop(a5)
    move.b  #0x24, (SwappingReg_LeftAnchorRecord+recCollisionMembership).w
    move.b  #0x24, (SwappingReg_RightAnchorRecord+recCollisionMembership).w
    move.l  #0xf410f010, (SwappingReg_LeftAnchorRecord+recSecondaryBoundsLocalTop).w
    move.l  #0xf410f010, (SwappingReg_RightAnchorRecord+recSecondaryBoundsLocalTop).w
    move.l  #0xe818e818, (SwappingReg_LeftAnchorRecord+recPrimaryBoundsLocalTop).w
    move.l  #0xe818e818, (SwappingReg_RightAnchorRecord+recPrimaryBoundsLocalTop).w
    move.b  #0x8f, (SwappingReg_LeftAnchorRecord+recSolidSideMask).w
    move.b  #0x8f, (SwappingReg_RightAnchorRecord+recSolidSideMask).w
    rts
/*
 * Rebuild high-WORD offsets; +4A/+4E are root-only X extents, +58/+52 are
 * chain Y shifts and +54/+56 bend each chain twice. Fractions survive.
 * Return D1.w = $140+$220-PlaneA camera Y for the chosen anchor, not a DMA Y.
 */
SwappingReg_RebuildSegmentOffsets:
    move.w  #0x0, SwappingReg_OffsetXInteger(a5)
    move.w  #0x0, SwappingReg_OffsetYInteger(a5)
    move.w  #0xffe4, (SwappingReg_LeftBandRecord+FormationTranslation_OffsetX).w
    move.w  #0x0, (SwappingReg_LeftBandRecord+FormationTranslation_OffsetY).w
    move.w  #0x1c, (SwappingReg_RightBandRecord+FormationTranslation_OffsetX).w
    move.w  #0x0, (SwappingReg_RightBandRecord+FormationTranslation_OffsetY).w
    move.w  (SwappingReg_LeftBandRecord+FormationTranslation_OffsetX).w, d0
    subi.w  #0xc, d0
    add.w  SwappingReg_LeftChainExtentX(a5), d0
    move.w  d0, (SwappingReg_LeftUpperJointRecord+FormationTranslation_OffsetX).w
    subi.w  #0x10, d0
    move.w  d0, (SwappingReg_LeftLowerJointRecord+FormationTranslation_OffsetX).w
    move.w  d0, (SwappingReg_LeftInnerLinkRecord+FormationTranslation_OffsetX).w
    move.w  d0, (SwappingReg_LeftMiddleLinkRecord+FormationTranslation_OffsetX).w
    move.w  d0, (SwappingReg_LeftOuterLinkRecord+FormationTranslation_OffsetX).w
    move.w  d0, (SwappingReg_LeftAnchorRecord+FormationTranslation_OffsetX).w
    move.w  (SwappingReg_LeftBandRecord+FormationTranslation_OffsetY).w, d0
    add.w  SwappingReg_LeftChainOffsetY(a5), d0
    move.w  d0, (SwappingReg_LeftUpperJointRecord+FormationTranslation_OffsetY).w
    move.w  d0, (SwappingReg_LeftLowerJointRecord+FormationTranslation_OffsetY).w
    addi.w  #0x10, d0
    move.w  d0, (SwappingReg_LeftInnerLinkRecord+FormationTranslation_OffsetY).w
    addi.w  #0x20, d0
    add.w  SwappingReg_LeftBendOffsetY(a5), d0
    move.w  d0, (SwappingReg_LeftMiddleLinkRecord+FormationTranslation_OffsetY).w
    addi.w  #0x20, d0
    add.w  SwappingReg_LeftBendOffsetY(a5), d0
    move.w  d0, (SwappingReg_LeftOuterLinkRecord+FormationTranslation_OffsetY).w
    addi.w  #0x18, d0
    move.w  d0, (SwappingReg_LeftAnchorRecord+FormationTranslation_OffsetY).w
    move.w  (SwappingReg_RightBandRecord+FormationTranslation_OffsetX).w, d0
    addi.w  #0xc, d0
    add.w  SwappingReg_RightChainExtentX(a5), d0
    move.w  d0, (SwappingReg_RightUpperJointRecord+FormationTranslation_OffsetX).w
    addi.w  #0x10, d0
    move.w  d0, (SwappingReg_RightLowerJointRecord+FormationTranslation_OffsetX).w
    move.w  d0, (SwappingReg_RightInnerLinkRecord+FormationTranslation_OffsetX).w
    move.w  d0, (SwappingReg_RightMiddleLinkRecord+FormationTranslation_OffsetX).w
    move.w  d0, (SwappingReg_RightOuterLinkRecord+FormationTranslation_OffsetX).w
    move.w  d0, (SwappingReg_RightAnchorRecord+FormationTranslation_OffsetX).w
    move.w  (SwappingReg_RightBandRecord+FormationTranslation_OffsetY).w, d0
    add.w  SwappingReg_RightChainOffsetY(a5), d0
    move.w  d0, (SwappingReg_RightUpperJointRecord+FormationTranslation_OffsetY).w
    move.w  d0, (SwappingReg_RightLowerJointRecord+FormationTranslation_OffsetY).w
    addi.w  #0x10, d0
    move.w  d0, (SwappingReg_RightInnerLinkRecord+FormationTranslation_OffsetY).w
    addi.w  #0x20, d0
    add.w  SwappingReg_RightBendOffsetY(a5), d0
    move.w  d0, (SwappingReg_RightMiddleLinkRecord+FormationTranslation_OffsetY).w
    addi.w  #0x20, d0
    add.w  SwappingReg_RightBendOffsetY(a5), d0
    move.w  d0, (SwappingReg_RightOuterLinkRecord+FormationTranslation_OffsetY).w
    addi.w  #0x18, d0
    move.w  d0, (SwappingReg_RightAnchorRecord+FormationTranslation_OffsetY).w
    move.w  SwappingReg_OffsetXInteger(a5), d0
    move.w  SwappingReg_OffsetYInteger(a5), d1
    subi.w  #0x10, d1
    move.w  d1, (SwappingReg_CenterDisplayRecord+FormationTranslation_OffsetY).w
    addq.w  #0x4, d1
    move.w  d1, (SwappingReg_LeftDisplayRecord+FormationTranslation_OffsetY).w
    move.w  d1, (SwappingReg_RightDisplayRecord+FormationTranslation_OffsetY).w
    move.w  d0, (SwappingReg_CenterDisplayRecord+FormationTranslation_OffsetX).w
    subi.w  #0x18, d0
    move.w  d0, (SwappingReg_LeftDisplayRecord+FormationTranslation_OffsetX).w
    addi.w  #0x30, d0
    move.w  d0, (SwappingReg_RightDisplayRecord+FormationTranslation_OffsetX).w
    move.w  #0x140, d1
    bra.w  FlyingBattleshipOrbitingShooter_AddSceneCameraOffset
/*
 * Advance one offset pair and mirror it into the second side of the body.
 */
SwappingReg_UpdateMirroredSegmentOffsets:
    cmpi.w  #0x0, SwappingReg_LeftChainOffsetY(a5)
    bmi.opt  SwappingReg_MirrorOffsets_AtLowerPairBound
    subq.w  #0x1, SwappingReg_LeftChainOffsetY(a5)
SwappingReg_MirrorOffsets_AtLowerPairBound:
    addq.w  #0x4, SwappingReg_LeftBendOffsetY(a5)
    bmi.w  SwappingReg_SynchronizeMirroredOffsets
    move.w  #0x0, SwappingReg_LeftBendOffsetY(a5)
    bra.w  SwappingReg_SynchronizeMirroredOffsets
/* Retained compression tail: no dispatch row or source branch enters here. */
SwappingReg_UnrootedLowerBendTail:
    cmpi.w  #0x6, SwappingReg_LeftChainOffsetY(a5)
    bpl.opt  SwappingReg_MirrorOffsets_AtUpperPairBound
    addq.w  #0x1, SwappingReg_LeftChainOffsetY(a5)
SwappingReg_MirrorOffsets_AtUpperPairBound:
    subq.w  #0x2, SwappingReg_LeftBendOffsetY(a5)
    cmpi.w  #0xffe8, SwappingReg_LeftBendOffsetY(a5)
    bpl.w  SwappingReg_SynchronizeMirroredOffsets
    move.w  #0xffe8, SwappingReg_LeftBendOffsetY(a5)
    bra.w  SwappingReg_SynchronizeMirroredOffsets
/*
 * Oscillate the paired segment offsets. At the negative extreme, choose the
 * next lifecycle phase from player position and the controller's remaining durability.
 */
SwappingReg_UpdateOscillatingOffsetsAndSelectTurnPhase:
    move.w  SwappingReg_OscillationPhase(a5), d0
    bne.opt  SwappingReg_Oscillation_RaiseOffset
    cmpi.w  #0x6, SwappingReg_LeftChainOffsetY(a5)
    bpl.opt  SwappingReg_Oscillation_LowerOffset
    addq.w  #0x1, SwappingReg_LeftChainOffsetY(a5)
SwappingReg_Oscillation_LowerOffset:
    subq.w  #0x1, SwappingReg_LeftBendOffsetY(a5)
    cmpi.w  #0xffe8, SwappingReg_LeftBendOffsetY(a5)
    bpl.w  SwappingReg_SynchronizeMirroredOffsets
    move.w  #0xffe8, SwappingReg_LeftBendOffsetY(a5)
    move.w  #SwapReg_OscRaise, SwappingReg_OscillationPhase(a5)
    move.l  #SwappingReg_ActiveTurnMappingAnimation, (SwappingReg_CenterDisplayRecord+recMappingFrame).w
    move.w  #0x0, (SwappingReg_CenterDisplayRecord+recWordMappingTimer).w
    move.l  #SwappingReg_ActiveTurnMappingAnimation, (SwappingReg_LeftDisplayRecord+recMappingFrame).w
    move.w  #0x0, (SwappingReg_LeftDisplayRecord+recWordMappingTimer).w
    move.l  #SwappingReg_ActiveTurnMappingAnimation, (SwappingReg_RightDisplayRecord+recMappingFrame).w
    move.w  #0x0, (SwappingReg_RightDisplayRecord+recWordMappingTimer).w
    bsr.opt  SwappingReg_SelectTurnPhaseFromTargetAndDurability
    bra.opt  SwappingReg_SynchronizeMirroredOffsets
SwappingReg_Oscillation_RaiseOffset:
    cmpi.w  #0x0, SwappingReg_LeftChainOffsetY(a5)
    bmi.opt  SwappingReg_Oscillation_AtLowerPairBound
    subq.w  #0x1, SwappingReg_LeftChainOffsetY(a5)
SwappingReg_Oscillation_AtLowerPairBound:
    addq.w  #0x1, SwappingReg_LeftBendOffsetY(a5)
    bmi.opt  SwappingReg_SynchronizeMirroredOffsets
    move.w  #0x0, SwappingReg_LeftBendOffsetY(a5)
    move.w  #SwapReg_OscLower, SwappingReg_OscillationPhase(a5)
    move.l  #SwappingReg_SegmentRiseMappingAnimation, (SwappingReg_CenterDisplayRecord+recMappingFrame).w
    move.w  #0x0, (SwappingReg_CenterDisplayRecord+recWordMappingTimer).w
    move.l  #SwappingReg_SegmentRiseMappingAnimation, (SwappingReg_LeftDisplayRecord+recMappingFrame).w
    move.w  #0x0, (SwappingReg_LeftDisplayRecord+recWordMappingTimer).w
    move.l  #SwappingReg_SegmentRiseMappingAnimation, (SwappingReg_RightDisplayRecord+recMappingFrame).w
    move.w  #0x0, (SwappingReg_RightDisplayRecord+recWordMappingTimer).w
SwappingReg_SynchronizeMirroredOffsets:
    move.w  SwappingReg_LeftBendOffsetY(a5), SwappingReg_RightBendOffsetY(a5)
    move.w  SwappingReg_LeftChainOffsetY(a5), SwappingReg_RightChainOffsetY(a5)
    rts
SwappingReg_SelectTurnPhaseFromTargetAndDurability:
    jsr  PickTargetPlayerByFrameBit.l
    move.w  recScreenX(a0), d0
    cmpi.w  #0x3e8, recVitality(a5)
    bmi.w  SwappingReg_SelectTurnPhase_LowDurabilityPattern
    cmp.w  (SwappingReg_LeftBandRecord+recScreenX).w, d0
    bmi.opt  SwappingReg_SelectTurnPhase_TargetLeftOfBand
    cmp.w  (SwappingReg_RightBandRecord+recScreenX).w, d0
    bpl.opt  SwappingReg_SelectTurnPhase_TargetRightOfBand
    move.w  RandomState.w, d0
    andi.w  #0x1, d0
    bne.opt  SwappingReg_SelectTurnPhase_KeepCurrentPhase
    move.w  #SwappingReg_Phase_RestoreMirroredBends, SwappingReg_LifecyclePhase(a5)
    rts
SwappingReg_SelectTurnPhase_TargetLeftOfBand:
    cmpi.w  #0x80, recScreenX(a5)
    bmi.opt  SwappingReg_SelectTurnPhase_KeepCurrentPhase
    move.l  #-0xc000, recMotionX(a5)
    ori.w  #0x800, (SwappingReg_CenterDisplayRecord+recTileAttributes).w
    ori.w  #0x800, (SwappingReg_LeftDisplayRecord+recTileAttributes).w
    ori.w  #0x800, (SwappingReg_RightDisplayRecord+recTileAttributes).w
    bra.opt  SwappingReg_SelectTurnPhase_ApplyDirectedMotion
SwappingReg_SelectTurnPhase_TargetRightOfBand:
    move.l  #0xc000, recMotionX(a5)
    andi.w  #0xf7ff, (SwappingReg_CenterDisplayRecord+recTileAttributes).w
    andi.w  #0xf7ff, (SwappingReg_LeftDisplayRecord+recTileAttributes).w
    andi.w  #0xf7ff, (SwappingReg_RightDisplayRecord+recTileAttributes).w
SwappingReg_SelectTurnPhase_ApplyDirectedMotion:
    addq.w  #0x4, SwappingReg_LifecyclePhase(a5)
    move.l  #-0x70000, recMotionY(a5)
    move.l  #SwappingReg_ActiveTurnMappingAnimation, (SwappingReg_CenterDisplayRecord+recMappingFrame).w
    move.w  #0x0, (SwappingReg_CenterDisplayRecord+recWordMappingTimer).w
    move.l  #SwappingReg_ActiveTurnMappingAnimation, (SwappingReg_LeftDisplayRecord+recMappingFrame).w
    /* Original directed-rise path resets the right display's timer here,
     * not the left timer whose stream was just installed. */
    move.w  #0x0, (SwappingReg_RightDisplayRecord+recWordMappingTimer).w
    bra.opt  SwappingReg_CopyVelocityToOuterSegments
SwappingReg_SelectTurnPhase_KeepCurrentPhase:
    rts
SwappingReg_SelectTurnPhase_LowDurabilityPattern:
    move.w  #SwappingReg_Phase_SelectTurn, SwappingReg_LifecyclePhase(a5)
    move.l  #SwappingReg_ActiveTurnCenterMappingAnimation, (SwappingReg_CenterDisplayRecord+recMappingFrame).w
    move.w  #0x0, (SwappingReg_CenterDisplayRecord+recWordMappingTimer).w
    move.l  #SwappingReg_LowDurAnimA, (SwappingReg_LeftDisplayRecord+recMappingFrame).w
    move.w  #0x0, (SwappingReg_LeftDisplayRecord+recWordMappingTimer).w
    move.l  #SwappingReg_LowDurAnimB, (SwappingReg_RightDisplayRecord+recMappingFrame).w
    move.w  #0x0, (SwappingReg_RightDisplayRecord+recWordMappingTimer).w
    rts
/*
 * Copy the controller's X/Y velocities to the two outer segment records.
 */
SwappingReg_CopyVelocityToOuterSegments:
    move.l  recMotionX(a5), (SwappingReg_LeftAnchorRecord+recMotionX).w
    move.l  recMotionX(a5), (SwappingReg_RightAnchorRecord+recMotionX).w
    move.l  recMotionY(a5), (SwappingReg_LeftAnchorRecord+recMotionY).w
    move.l  recMotionY(a5), (SwappingReg_RightAnchorRecord+recMotionY).w
    rts
/*
 * Convert the controller to its defeat phase, clear child collision/display
 * fields, award score, queue sound $BE, and spawn a SevenChildBurstSetup child.
 */
SwappingReg_BeginDefeatSequence:
    move.b  #0xbe, d0
    jsr  SoundCommandQueue_Enqueue.l
    move.l  #0x6804, d0 /* 6,804 pts (BCD) */
    jsr  AwardScore.l
    moveq  #0, d0
    move.w  #SwappingReg_Phase_DefeatFall, SwappingReg_LifecyclePhase(a5)
    move.w  #0x0, recVitality(a5)
    move.l  #-0x38000, recMotionY(a5)
    move.l  d0, recMotionX(a5)
    move.w  #RecControl_ApplyMotionY, recRenderState(a5)
    move.w  d0, (SwappingReg_LeftBandRecord+recRenderState).w
    move.w  d0, (SwappingReg_RightBandRecord+recRenderState).w
    move.b  d0, recCollisionMembership(a5)
    move.b  d0, (SwappingReg_LeftAnchorRecord+recCollisionMembership).w
    move.b  d0, (SwappingReg_RightAnchorRecord+recCollisionMembership).w
    move.w  recScreenX(a5), SwappingReg_SavedDefeatX(a5)
    move.w  d0, (SwappingReg_CenterDisplayRecord+recRenderState).w
    move.w  d0, (SwappingReg_LeftDisplayRecord+recRenderState).w
    move.w  d0, (SwappingReg_RightDisplayRecord+recRenderState).w
    jsr  FindFreeRecord_D400.l
    bne.opt  SwappingReg_DefeatChildSpawnAttemptComplete
    move.w  #ObjectSelector_SevenChildBurstSetup, recType(a0)
    move.w  recScreenX(a5), recScreenX(a0)
    move.w  recScreenY(a5), recScreenY(a0)
SwappingReg_DefeatChildSpawnAttemptComplete:
    rts
/*
 * Release the scene gate at Y >= $160, close the banner and clear the whole
 * handoff BYTE (not just bit 0). Retain the $02BC camera wave; all other
 * nonempty selectors in the helper's scanned ranges are marked for retirement.
 * Player-auxiliary pools are outside that shared sweep.
 */
SwappingReg_FinishDefeat:
    bclr  #SceneEvent_RequestBit, SceneEventFlags.w
    move.w  #BannerMode_LabelAt188E8Begin, BannerMode.w
    move.b  #SwapReg_HandoffClear, SwappingReg_SceneHandoffFlags.w
    movea.w  #FixedRecordC980, a0
    move.w  #ObjectSelector_FlyingBattleshipCameraWaveController, d0
    moveq  #ObjectSelector_EmptyRecord, d1
    jmp  RetireNonmatchingRecordsInAllPools.l
    rts
/*
 * Every fourth frame, attempt an ordinary D400 allocation at anchor A1.
 * Write only type/integer XY/full motion, then queue $B6 on success. A full
 * pool skips both birth and sound, but does not stop the owner's phase timer.
 */
SwappingReg_SpawnRegVulcanProjectileFromAnchorEveryFourFrames:
    move.w  SceneFrameCounter.w, d0
    andi.w  #0x3, d0
    bne.opt  SwappingReg_SpawnRegVulcanProjectile_Return
    jsr  FindFreeRecord_D400.l
    bne.opt  SwappingReg_SpawnRegVulcanProjectile_Return
    move.w  #ObjectSelector_RegVulcanProjectile, recType(a0)
    move.w  recScreenX(a1), recScreenX(a0)
    move.w  recScreenY(a1), recScreenY(a0)
    movea.l  #SwappingReg_VulcanLaunchAnglesByFrameCycle, a1
    movea.l  #SineTable, a2
    movea.l  #CosineTable, a3
    move.w  SceneFrameCounter.w, d0
    asr.w  #0x1, d0
    andi.w  #0xe, d0
    move.w  (a1, d0.w), d0
    move.w  (a2, d0.w), d1
    move.w  (a3, d0.w), d2
    ext.l  d1
    ext.l  d2
    asl.l  #0x4, d1
    asl.l  #0x4, d2
    move.l  d1, recMotionY(a0)
    move.l  d2, recMotionX(a0)
    move.b  #0xb6, d0
    jsr  SoundCommandQueue_Enqueue.l
SwappingReg_SpawnRegVulcanProjectile_Return:
    rts

/*
 * Eight angle WORDs, indexed by (frame >> 1) & $E on each successful fourth
 * frame birth. Signed Q14 sin/cos shifted left four make radius-4 motion;
 * these are trig-table byte offsets, not height samples.
 */
SwappingReg_VulcanLaunchAnglesByFrameCycle:
    .2byte  0x00A0
    .2byte  0x0090
    .2byte  0x0080
    .2byte  0x0070
    .2byte  0x0060
    .2byte  0x0070
    .2byte  0x0080
    .2byte  0x0090

SwappingReg_StepSegmentOffsetsNegative:
    btst  #SceneFrame_ParityBit, SceneFrameCounter_LowByte.w
    bne.opt  SwappingReg_StepSegmentOffsetsNegative_NoStep
    cmpi.w  #0xfff4, SwappingReg_LeftChainExtentX(a5)
    beq.opt  SwappingReg_StepSegmentOffsetsNegative_NoStep
    subq.w  #0x1, SwappingReg_LeftChainExtentX(a5)
    addq.w  #0x1, SwappingReg_RightChainExtentX(a5)
SwappingReg_StepSegmentOffsetsNegative_NoStep:
    rts
SwappingReg_StepSegmentOffsetsPositive:
    btst  #SceneFrame_ParityBit, SceneFrameCounter_LowByte.w
    bne.opt  SwappingReg_StepSegmentOffsetsPositive_NoStep
    cmpi.w  #0x2, SwappingReg_LeftChainExtentX(a5)
    beq.opt  SwappingReg_StepSegmentOffsetsPositive_NoStep
    addq.w  #0x1, SwappingReg_LeftChainExtentX(a5)
    subq.w  #0x1, SwappingReg_RightChainExtentX(a5)
SwappingReg_StepSegmentOffsetsPositive_NoStep:
    rts
SwappingReg_RestoreRightBendTowardZero:
    movea.w  #FixedRecordC980+SwappingReg_RightBendOffsetY, a0
    bra.opt  SwappingReg_RestoreSelectedBendTowardZero
SwappingReg_RestoreLeftBendTowardZero:
    movea.w  #FixedRecordC980+SwappingReg_LeftBendOffsetY, a0
SwappingReg_RestoreSelectedBendTowardZero:
    addq.w  #0x4, (a0)
    cmpi.w  #0x0, (a0)
    bmi.opt  SwappingReg_RestoreSelectedBendTowardZero_StillNegative
    move.w  #0x0, (a0)
    addq.w  #0x4, SwappingReg_LifecyclePhase(a5)
    move.w  #0x10, SwappingReg_PhaseCountdown(a5)
    move.b  #0xa6, d0
    jmp  SoundCommandQueue_Enqueue.l
SwappingReg_RestoreSelectedBendTowardZero_StillNegative:
    rts
SwappingReg_AccelerateRightBend:
    movea.w  #FixedRecordC980+SwappingReg_RightBendOffsetY, a0
    bra.opt  SwappingReg_AccelerateSelectedBend
SwappingReg_AccelerateLeftBend:
    movea.w  #FixedRecordC980+SwappingReg_LeftBendOffsetY, a0
SwappingReg_AccelerateSelectedBend:
    cmpi.w  #0xffe0, (a0)
    bpl.opt  SwappingReg_AccelerateSelectedBend_ApplyRamp
    addq.w  #0x4, SwappingReg_LifecyclePhase(a5)
    movea.l  #SwappingReg_BendHoldByRank, a0
    move.w  RunningRank.w, d0
    move.w  (a0, d0.w), SwappingReg_PhaseCountdown(a5)
    rts
SwappingReg_AccelerateSelectedBend_ApplyRamp:
    addi.l  #0x2000, (SwappingReg_LeftBandRecord+SwappingReg_BendAcceleration).w
    move.w  (SwappingReg_LeftBandRecord+SwappingReg_BendAcceleration).w, d0
    sub.w  d0, (a0)
    rts
/*
 * Derive both paired segment offsets from countdown +$5C, alternating their
 * signed step pattern every eight ticks.
 */
SwappingReg_SetPairedSegmentOffsetsFromCountdown:
    move.l  #0x0, (SwappingReg_LeftBandRecord+SwappingReg_BendAcceleration).w
    move.w  SwappingReg_SegmentStepCountdown(a5), d0
    asr.w  #0x1, d0
    beq.opt  SwappingReg_SetPairedOffsets_UseZeroStep
    btst  #SwapReg_StepNegateBit, SwappingReg_SegmentStepPatternByte(a5)
    bne.opt  SwappingReg_SetPairedOffsets_UseStepValue
    eori.w  #0x3, d0
    addq.w  #0x1, d0
SwappingReg_SetPairedOffsets_UseStepValue:
    ori.w  #0xfffc, d0
SwappingReg_SetPairedOffsets_StoreBoth:
    move.w  d0, SwappingReg_LeftBendOffsetY(a5)
    move.w  d0, SwappingReg_RightBendOffsetY(a5)
    rts
SwappingReg_SetPairedOffsets_UseZeroStep:
    moveq  #0, d0
    bra.opt  SwappingReg_SetPairedOffsets_StoreBoth
/*
 * Shared $02AC endpoint: boss D400 births use Q14 << 4; ship CE00 births use
 * Q14 << 3. All callers write only selector, integer XY and motion, retaining
 * phase/fractions and other fields. Zero phase installs and returns immediately.
 * @input A5.l projectile record; phase 0 installs, any nonzero phase is active
 * @trash D0 A0
 * @preserve D1-D7 A1 A2 A3 A4 A5 A6
 * @effect sprite/collision/damage install or frame-selected tile attributes;
 *         damage-3 contact converts in place to ScriptedAppearance, clears
 *         phase/membership and stores AppearanceScript_SparkPal0Fade at +48
 * @note impact motion is ~(ASR.L(v,1)), not NEG(v/2): one fixed-point LSB bias;
 *       retained $8F00 control delegates motion/camera/cull to the scheduler
 * @note no allocation, score, sound, RNG or VDP/DMA; CCR internal, SP balanced
 */
RegVulcanProjectile_Update:
    move.w  RegVulcanProjectile_LifecyclePhase(a5), d0
    bne.opt  RegVulcanProjectile_UpdateActive
    addq.w  #0x4, RegVulcanProjectile_LifecyclePhase(a5)
    move.w  #RecControl_RenderMovingCameraCulled, recRenderState(a5)
    move.w  #0x1E0|VDP_TilePalette2, recTileAttributes(a5)
    move.w  #SingleSprite_Size8x8, recSingleSpriteSizeAndLink(a5)
    move.w  #SingleSprite_Center8x8, recSingleSpriteOffsets(a5)
    move.b  #(1<<CollisionList3Bit), recCollisionMembership(a5)
    move.l  #RecBounds(-4, 4, -4, 4), recSecondaryBoundsLocalTop(a5)
    move.w  #0x1, recDamage(a5)
    rts
RegVulcanProjectile_UpdateActive:
    btst  #CollisionStatus_Damage3TargetBit, recCollisionStatus(a5)
    bne.opt  RegVulcanProjectile_HandleCollision
    movea.l  #RegVulcanProjectile_TileAttributesByFrame, a0
    move.w  SceneFrameCounter.w, d0
    asl.w  #0x1, d0
    andi.w  #0x6, d0
    move.w  (a0, d0.w), recTileAttributes(a5)
    rts
RegVulcanProjectile_HandleCollision:
    move.l  recMotionX(a5), d0
    asr.l  #0x1, d0
    eori.l  #0xffffffff, d0
    move.l  d0, recMotionX(a5)
    move.l  recMotionY(a5), d0
    asr.l  #0x1, d0
    eori.l  #0xffffffff, d0
    move.l  d0, recMotionY(a5)
    move.w  #ObjectSelector_ScriptedAppearance, recType(a5)
    move.l  #AppearanceScript_SparkPal0Fade, RegVulcanProjectile_AppearanceScript(a5)
    move.w  #0x0, RegVulcanProjectile_LifecyclePhase(a5)
    move.b  #CollisionMembership_None, recCollisionMembership(a5)
    rts

/* Four tile-attribute WORDs at (frame << 1) & 6: tile $480, palette/flip
 * cycling. The first installation frame instead uses tile attributes $41E0. */
RegVulcanProjectile_TileAttributesByFrame:
    .2byte  0x4480
    .2byte  0x6C80
    .2byte  0x5C80
    .2byte  0x7480
