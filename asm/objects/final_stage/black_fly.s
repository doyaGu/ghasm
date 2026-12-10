/* MODULE OWNERSHIP */
/* @module muzzle_escort_weapon_family $05BAE0 $05C94A */
/* @region m68k_code muzzle_escort_controller_entry $05BAE0 $05BB4E */
/* @region pointer_table muzzle_escort_lifecycle_phase_table $05BB4E $05BB92 */
/* @region m68k_code muzzle_escort_early_lifecycle_phases $05BB92 $05BC0E */
/* @region structured_data muzzle_escort_alert_palette_words $05BC0E $05BC14 */
/* @region m68k_code muzzle_escort_middle_lifecycle_phases $05BC14 $05BE44 */
/* @region structured_data muzzle_escort_aim_bias_by_difficulty $05BE44 $05BE4C */
/* @region m68k_code muzzle_escort_late_lifecycle_phases $05BE4C $05C25C */
/* @region structured_data muzzle_escort_mapping_attribute_rows $05C25C $05C274 */
/* @region m68k_code muzzle_escort_spread_spawn_helpers $05C274 $05C4B2 */
/* @region structured_data muzzle_escort_timer_by_difficulty $05C4B2 $05C4C2 */
/* @region m68k_code muzzle_escort_script_runner $05C4C2 $05C5A0 */
/* @region structured_data muzzle_escort_script_table $05C5A0 $05C6B8 */
/* @region m68k_code muzzle_escort_follower_and_weapon_children $05C6B8 $05C94A */
/* @external AwardScore $0035D6 */
/* @external AppearanceScript_BurstPal0Flicker $0563EE */
/* @external AppearanceScript_SparkPal0Fade $056450 */
/* @external AppearanceScript_ImpactFlashPal0Fast $0565F6 */
/* @external CosineTable $0297FC */
/* @external FindFreeRecord_CE00 $055F6A */
/* @external FindFreeRecord_D400 $055FC0 */
/* @external Random_Next $003630 */
/* @external RequestSoundC6EveryEighthFrame $02A292 */
/* @external RequestSoundCAEveryEighthFrame $02A262 */
/* @external SineTable $02977C */
/* @external FinalStageSceneRecords_RetireExceptSelectorPair $0500E6 */
/* @external SoundCommandQueue_Enqueue $003196 */
/* @external FinalStageSceneRecords_ApplyVariantC $050136 */
/* @external MuzzleEscort_BaseFrame $0E2B3A */
/* @external MuzzleEscort_MuzzleScriptFrame1 $0E2B76 */
/* @external MuzzleEscort_MuzzleScriptFrame2 $0E2BB2 */
/* @external MuzzleEscort_AttackFrame $0E2BEE */
/* @external MuzzleEscort_GuardFrame $0E2C2A */
/* @external MuzzleEscort_MuzzleCompleteFrame $0E2C66 */
/* @external AppearanceScriptStep_MuzzleEscortWeaponFamily_01 $05674C */
/* END MODULE OWNERSHIP */
/*
 * Black Fly, Final Stage: CommandInterpreterController phase $26 creates
 * selector $03A8 at CB60 after the $1280 camera threshold and banner sequence.
 * The $039B30 banner list names BLACK FLY. This owner drives seventeen phases,
 * fixed CBC0/CC20 escorts, D400 moving shots, trail dots and spoke emitters.
 * The parent prepares $360..$405 tiles through CommandStream_ArenaBackdropTiles;
 * common stage tiles supply the $4C2 projectile rows and shared appearances.
 * Finale marks root and escorts for retirement; the parent waits for CB60's
 * selector to clear before continuing. This owner does not signal stage clear.
 */

    .section .rom.muzzle_escort_weapon_family,"ax",@progbits

    .global MuzzleEscortController_Update
    .global MuzzleEscortFollower_Update
    .global MuzzleRadialBurstController_Update
    .global MuzzleRadialProjectile_Update
    .global MuzzleAnimatedProjectile_Update

    .extern AppearanceScriptStep_MuzzleEscortWeaponFamily_01

    .extern AwardScore
    .extern AppearanceScript_BurstPal0Flicker
    .extern AppearanceScript_SparkPal0Fade
    .extern AppearanceScript_ImpactFlashPal0Fast
    .extern CosineTable
    .extern FindFreeRecord_CE00
    .extern FindFreeRecord_D400
    .extern Random_Next
    .extern RequestSoundC6EveryEighthFrame
    .extern RequestSoundCAEveryEighthFrame
    .extern SineTable
    .extern FinalStageSceneRecords_RetireExceptSelectorPair
    .extern SoundCommandQueue_Enqueue
    .extern FinalStageSceneRecords_ApplyVariantC
    .extern MuzzleEscort_BaseFrame
    .extern MuzzleEscort_MuzzleScriptFrame1
    .extern MuzzleEscort_MuzzleScriptFrame2
    .extern MuzzleEscort_AttackFrame
    .extern MuzzleEscort_GuardFrame
    .extern MuzzleEscort_MuzzleCompleteFrame

    .include "../../gnu/shared_routines.inc"
    .include "../../gnu/game_ram.inc"
    .include "../../gnu/game/player_fields.inc"
    .include "../../gnu/objects/record_fields.inc"
    .include "../../gnu/objects/selectors.inc"
#include "../../gnu/objects/collision_fields.inc"
    .include "../../gnu/objects/render_fields.inc"
    .include "../../gnu/objects/appearance_record_fields.inc"
    .include "../../gnu/objects/effect_fields.inc"
    .include "../../gnu/stages/final_stage.inc"
    .include "../../gnu/hardware/vdp.inc"
    .include "../../gnu/banner_modes.inc"
    .include "../../gnu/trig_wave.inc"
    .include "../../gnu/sound/sound_control.inc"

/* Root unions: +48 timer / script cursor; +4A orbit phase / defeat X;
 * +4C longword X accumulator / defeat Y WORD; +5A aim correction / ten-dot
 * burst angle / script delay; +5C animation row offset / ten-dot angle step.
 * +54 is the animation countdown; +5E holds a hit pose. CBC0/CC20 read CB60
 * directly, so these fields are not a general relocatable parent interface. */
    .equ MuzzleEscortController_LeftEscortRecord, FixedRecordC9E0+0x1E0
    .equ MuzzleEscortController_RightEscortRecord, FixedRecordC9E0+0x240
    .equ MuzzleCtrl_LeftEscortOff, 0xCBC0
    .equ MuzzleCtrl_RightEscortOff, 0xCC20
    .equ MuzzleEscortController_RootRecord, FixedRecordC9E0+0x180
    .equ MuzzleCtrl_EscortPrioByte, MuzzleEscortController_RootRecord+recRenderPriorityBucket
    .equ MuzzleEscortController_RootVitality, MuzzleEscortController_RootRecord+recVitality
    .equ MuzzleEscortController_RootControlBits, MuzzleEscortController_RootRecord+0x07
    .equ MuzzleEscortController_SharedCadenceCounter, MuzzleEscortController_RootRecord+0x56
    .equ MuzzleEscortController_SharedCadenceLowByte, MuzzleEscortController_SharedCadenceCounter+1
    .equ MuzzleEscortController_LeftEscortRenderState, MuzzleEscortController_LeftEscortRecord+recRenderState
    .equ MuzzleCtrl_RightRenderState, MuzzleEscortController_RightEscortRecord+recRenderState

    .equ MuzzleEscortController_LifecyclePhase, 0x04
    /* MuzzleEscortController_LifecyclePhaseTable entries, by handler. */
    .equ MuzzleCtrl_Phase_InitDeploy, 0x00
    .equ MuzzleCtrl_Phase_EnterRest, 0x04
    .equ MuzzleEscortController_Phase_PrepareDrift, 0x08
    .equ MuzzleCtrl_Phase_CombatDrift, 0x0C
    .equ MuzzleCtrl_Phase_WaitAtk, 0x10
    .equ MuzzleCtrl_Phase_PrepAim, 0x14
    .equ MuzzleCtrl_Phase_AimPrep, 0x18
    .equ MuzzleEscortController_Phase_FireAimedBurst, 0x1C
    .equ MuzzleCtrl_Phase_RecovBurst, 0x20
    .equ MuzzleCtrl_Phase_PrepPatFire, 0x24
    .equ MuzzleEscortController_Phase_DelayAfterBurst, 0x28
    .equ MuzzleCtrl_Phase_AscendExit, 0x2C
    .equ MuzzleCtrl_Phase_PrepPattern, 0x30
    .equ MuzzleCtrl_Phase_RunPattern, 0x34
    .equ MuzzleCtrl_Phase_RecovPat, 0x38
    .equ MuzzleEscortController_Phase_DefeatShotPhase, 0x3C
    .equ MuzzleEscortController_Phase_DefeatFinale, 0x40
    .equ MuzzleEscortController_RecordFlags, 0x07
    /* RecordFlags bits, from MuzzleEscortController_Update and SelectMappingFrame. */
    .equ MuzzleEscort_Flags_NoHitReactionBit, 0 /* damage contact does not start the hit pose */
    .equ MuzzleEscort_Flags_DefeatHandledBit, 1 /* a later defeat only restores vitality */
    .equ MuzzleEscort_Flags_GuardPoseBit, 2 /* guard and muzzle-complete frames replace attack and base */
    .equ MuzzleEscort_Flags_MuzzleAnimatingBit, 3
    .equ MuzzleEscort_Flags_MuzzleRestartBit, 4 /* consumed to rewind the muzzle animation */
    .equ MuzzleEscort_Flags_AimMirroredSideBit, 6
    .equ MuzzleEscort_Flags_AimNormalSideBit, 7
    .equ MuzzleEscort_Flags_Clear, 0
    .equ MuzzleCadence_FlashBit, 2
    .equ MuzzleScript_OffsetMask, 0x0FFC
    .equ MuzzleEscortController_LifecyclePhaseTimer, 0x48
    .equ MuzzleEscortController_MuzzleScriptCursor, MuzzleEscortController_LifecyclePhaseTimer
    .equ MuzzleEscortController_OrbitPhase, 0x4A
    .equ MuzzleEscortController_DefeatOriginX, 0x4A
    .equ MuzzleEscortController_XAccumulator, 0x4C
    .equ MuzzleEscortController_DefeatOriginY, 0x4C
    .equ MuzzleEscortController_XAccumulatorFraction, 0x4E
    .equ MuzzleEscortController_YAccumulator, 0x50
    .equ MuzzleEscortController_YAccumulatorFraction, 0x52
    .equ MuzzleEscortController_MuzzleFrameTimer, 0x54
    .equ MuzzleEscortController_EscortCadenceCounter, 0x56
    .equ MuzzleEscortController_AimAngle, 0x58
    .equ MuzzleEscortController_AimAngleCorrection, 0x5A
    .equ MuzzleEscortController_BurstAngle, 0x5A
    .equ MuzzleEscortController_AnimationRowOffset, 0x5C
    .equ MuzzleEscortController_BurstAngleStep, 0x5C
    .equ MuzzleEscortController_HitPoseHoldTimer, 0x5E
    .equ MuzzleEscortController_MuzzleScriptDelay, 0x5A
    .equ MuzzleEscortController_SpawnedShotLifetime, 0x48
    .equ MuzzleProjectile_AnimationParameterRows, AppearanceScriptStep_MuzzleEscortWeaponFamily_01

    .equ MuzzleEscortFollower_LifecyclePhase, 0x04
    .equ MuzzleAnimatedProjectile_Lifetime, 0x48
    .equ MuzzleRadialProjectile_Lifetime, 0x48

    .equ MuzzleRadialBurstController_LifecyclePhase, 0x04
    .equ MuzzleRadialBurstController_PatternAngle, 0x48
    .equ MuzzleRadial_PrimLastIdx, 0x4A
    .equ MuzzleRadial_SecLastIdx, 0x4C
    .equ MuzzleRadialBurstController_PatternAngleStep, 0x50
    .equ MuzzleRadialBurstController_SpokeRemaining, 0x52
    .equ MuzzleRadialBurstController_SpokeAngle, 0x54

    .equ MuzzleOrbitChild_OrbitCenterX, OrbitingRing_OrbitCenterX
    .equ MuzzleOrbitChild_OrbitCenterY, OrbitingRing_OrbitCenterY
    .equ MuzzleOrbitChild_OrbitXScaleShift, OrbitingRing_OrbitXScaleShift
    .equ MuzzleOrbitChild_OrbitYScaleShift, OrbitingRing_OrbitYScaleShift

/*
 * @input A5.l fixed CB60 Black Fly root; phase WORD $00..$40 stride four
 * @trash A0 A1 A2 A3 A4 A6 D0 D1 D2 D3 D4 D5 D6 D7
 * @preserve A5
 * @effect root/escorts, D400 and CE00 births, command-record teardown, palette,
 *         camera drift, banner/score/shake/sound, PRNG and temporary frame word
 * @note CCR is path-dependent; SP balances, including A5 saves around child setup.
 * The parent resets selector/phase/render/membership/vitality/full motion only.
 * Flags, fractions and private fields survive that reset. Phase zero waits for
 * BannerMode; it does not wait on resource commands. Difficulty is 0/2/4/6,
 * RunningRank is an even byte offset $00..$0E; both tables are unchecked.
 * +56 decrements even while waiting and is read by escorts as WORD and low BYTE.
 * Negative vitality with flag bit1 clear awards BCD 61500 once, latches defeat
 * XY, enters $3C, and retires pool records except selectors $03B4/$0544.
 * With bit1 set it restores vitality to 1 instead. A6 is a cosine-table scratch.
 */
MuzzleEscortController_Update:
    subq.w  #0x1, MuzzleEscortController_EscortCadenceCounter(a5)
    tst.w  recVitality(a5)
    bpl.opt  MuzzleEscortController_DispatchLifecyclePhase
    btst  #MuzzleEscort_Flags_DefeatHandledBit, MuzzleEscortController_RecordFlags(a5)
    bne.opt  MuzzleEscortController_RestoreVitalityAfterDefeat
    move.l  #0x61500, d0 /* 61,500 pts (BCD) */
    jsr  AwardScore.l
    move.w  #MuzzleEscortController_Phase_DefeatShotPhase, MuzzleEscortController_LifecyclePhase(a5)
    move.w  recScreenX(a5), MuzzleEscortController_DefeatOriginX(a5)
    subq.w  #0x2, MuzzleEscortController_DefeatOriginX(a5)
    move.w  recScreenY(a5), MuzzleEscortController_DefeatOriginY(a5)
    clr.w  recVitality(a5)
    clr.b  recCollisionMembership(a5)
    move.w  #0xa0, MuzzleEscortController_LifecyclePhaseTimer(a5)
    move.b  #1<<MuzzleEscort_Flags_NoHitReactionBit|1<<MuzzleEscort_Flags_DefeatHandledBit, MuzzleEscortController_RecordFlags(a5)
    move.w  #ObjectSelector_MuzzleEscortFollower, d0
    move.w  #ObjectSelector_PassiveDisplayRecord, d1
    jsr  FinalStageSceneRecords_RetireExceptSelectorPair.l
    bra.opt  MuzzleEscortController_DispatchLifecyclePhase
MuzzleEscortController_RestoreVitalityAfterDefeat:
    move.w  #0x1, recVitality(a5)
MuzzleEscortController_DispatchLifecyclePhase:
    movea.w  MuzzleEscortController_LifecyclePhase(a5), a0
    movea.l  MuzzleEscortController_LifecyclePhaseTable(pc, a0.w), a0
    jmp  (a0)

MuzzleEscortController_LifecyclePhaseTable:
    .4byte  MuzzleEscortController_InitializeAndDeploy /* phase $00 */
    .4byte  MuzzleEscortController_EnterRestingDepth /* phase $04 */
    .4byte  MuzzleEscortController_PrepareDrift /* phase $08 */
    .4byte  MuzzleEscortController_BeginCombatDrift /* phase $0C */
    .4byte  MuzzleEscortController_WaitForAttackWindow /* phase $10 */
    .4byte  MuzzleEscortController_PrepareAimedFire /* phase $14 */
    .4byte  MuzzleEscortController_AimAndFirePreparation /* phase $18 */
    .4byte  MuzzleEscortController_FireAimedBurst /* phase $1C */
    .4byte  MuzzleEscortController_RecoverFromBurst /* phase $20 */
    .4byte  MuzzleEscortController_PrepareAimedFire /* phase $24 */
    .4byte  MuzzleEscortController_DelayAfterBurst /* phase $28 */
    .4byte  MuzzleEscortController_AscendToUpperExit /* phase $2C */
    .4byte  MuzzleEscortController_PrepareMuzzlePattern /* phase $30 */
    .4byte  MuzzleEscortController_RunMuzzlePattern /* phase $34 */
    .4byte  MuzzleEscortController_RecoverFromMuzzlePattern /* phase $38 */
    .4byte  MuzzleEscortController_DefeatShotPhase /* phase $3C */
    .4byte  MuzzleEscortController_DefeatFinale /* phase $40 */

/*
 * Phase $00 is the constructor gate: after BannerMode clears it initializes
 * the owner at ($120,$1E0), builds the two type-$03B4 escorts at $CBC0/$CC20,
 * and advances to Phase $04. On the later negative-vitality path, the update
 * routine preserves only types $03B4/$0544, enters Phase $3C, and lets the
 * Phase $3C/$40 shot phases run before setting the retire bit on the owner and
 * both escorts.
 */
MuzzleEscortController_InitializeAndDeploy:
    tst.w  BannerMode.w
    bne.opt  MuzzleEscortController_ReturnWithoutPhaseTransition
    addq.w  #0x4, MuzzleEscortController_LifecyclePhase(a5)
    move.b  #1<<MuzzleEscort_Flags_NoHitReactionBit|1<<MuzzleEscort_Flags_DefeatHandledBit|1<<MuzzleEscort_Flags_MuzzleRestartBit, MuzzleEscortController_RecordFlags(a5)
    move.w  #0xffff, MuzzleEscortController_HitPoseHoldTimer(a5)
    move.w  #RecControl_RenderPacked|1<<RecRenderPosition_SuppressShakeBit, recRenderState(a5)
    move.w  #0x360, recTileAttributes(a5)
    move.l  #MuzzleEscort_BaseFrame, recMappingFrame(a5)
    move.b  #0x8, recRenderPriorityBucket(a5)
    move.b  #SolidFace_AllFacesFullResponse, recSolidSideMask(a5)
    move.l  #RecBounds(-8, 18, -60, 60), recSecondaryBoundsLocalTop(a5)
    move.l  #RecBounds(-24, 24, -64, 64), recPrimaryBoundsLocalTop(a5)
    move.w  #0x120, recScreenX(a5)
    move.w  #0x1e0, recScreenY(a5)
    bsr.w  MuzzleEscortController_BuildTwoEscortRecords
    movea.w  #CurrentPaletteBuffer+PaletteBuffer_Line2Color9Offset, a0
    movea.w  #TargetPaletteBuffer+PaletteBuffer_Line2Color9Offset, a1
    movea.l  #MuzzleEscortController_AlertPaletteWords, a2
    moveq  #2, d7
MuzzleEscortController_CopyAlertPaletteWords:
    move.w  (a2), (a0)+
    move.w  (a2)+, (a1)+
    dbra  d7, MuzzleEscortController_CopyAlertPaletteWords
    move.b  #Sound_FadeOut, d0
    jmp  SoundCommandQueue_Enqueue.l
MuzzleEscortController_ReturnWithoutPhaseTransition:
    rts

MuzzleEscortController_AlertPaletteWords:
    .2byte  0x0A66,0x0CAA,0x0422

MuzzleEscortController_EnterRestingDepth:
    bsr.w  MuzzleEscortController_SinkTowardRestingDepth
    subq.w  #0x6, recScreenY(a5)
    cmpi.w  #0x70, recScreenY(a5)
    bpl.opt  MuzzleEscortController_UpdateEscortPositions
    addq.w  #0x4, MuzzleEscortController_LifecyclePhase(a5)
    move.w  #0x70, recScreenY(a5)
    move.w  #0x40, MuzzleEscortController_LifecyclePhaseTimer(a5)
MuzzleEscortController_UpdateEscortPositions:
    bra.w  MuzzleEscortController_PlaceEscortsBesideSelf
MuzzleEscortController_PrepareDrift:
    bsr.w  MuzzleEscortController_SinkTowardRestingDepth
    subq.w  #0x1, MuzzleEscortController_LifecyclePhaseTimer(a5)
    bpl.opt  MuzzleEscortController_ReturnWithoutPhaseTransition
    addq.w  #0x4, MuzzleEscortController_LifecyclePhase(a5)
    move.w  #0x40, MuzzleEscortController_LifecyclePhaseTimer(a5)
    move.w  #0x0, MuzzleEscortController_OrbitPhase(a5)
    move.w  #0x120, recScreenX(a5)
    move.w  #0x70, recScreenY(a5)
    move.w  recScreenX(a5), MuzzleEscortController_XAccumulator(a5)
    move.w  #0x0, MuzzleEscortController_XAccumulatorFraction(a5)
    move.w  recScreenY(a5), MuzzleEscortController_YAccumulator(a5)
    move.w  #0x0, MuzzleEscortController_YAccumulatorFraction(a5)
    move.l  #0x0, recMotionX(a5)
    move.l  #0x26000, recMotionY(a5)
    move.b  #1<<MuzzleEscort_Flags_DefeatHandledBit|1<<MuzzleEscort_Flags_MuzzleAnimatingBit|1<<MuzzleEscort_Flags_MuzzleRestartBit, MuzzleEscortController_RecordFlags(a5)
    move.b  #(1<<CollisionList2Bit|1<<CollisionList5Bit), recCollisionMembership(a5)
    move.b  #0x90, d0
    jmp  SoundCommandQueue_Enqueue.l
MuzzleEscortController_BeginCombatDrift:
    bsr.opt  MuzzleEscortController_SinkTowardRestingDepth
    subi.l  #0x800, recMotionY(a5)
    bpl.opt  MuzzleEscortController_DriftAndPlaceEscorts
    addq.w  #0x4, MuzzleEscortController_LifecyclePhase(a5)
    move.b  #1<<MuzzleEscort_Flags_MuzzleAnimatingBit|1<<MuzzleEscort_Flags_MuzzleRestartBit, MuzzleEscortController_RecordFlags(a5)
    move.l  #0x0, recMotionY(a5)
    move.w  #0x60, MuzzleEscortController_LifecyclePhaseTimer(a5)
    move.w  #0xf4f, recVitality(a5)
    move.w  #BannerMode_BossBarBegin, BannerMode.w
    move.w  a5, BannerBossRecord.w
    move.b  #0x20, MuzzleEscortController_LeftEscortRecord+recCollisionMembership.w
    move.b  #0x20, MuzzleEscortController_RightEscortRecord+recCollisionMembership.w
MuzzleEscortController_DriftAndPlaceEscorts:
    bsr.w  MuzzleEscortController_IntegrateVelocityIntoPosition
    bsr.w  MuzzleEscortController_PlaceEscortsBesideSelf
    bra.w  MuzzleEscortController_SelectMappingFrame

/*
 * Final Stage's Q16.16 vertical drift is copied to Plane A velocity by its
 * intro scene phases. Subtract $1000 while its signed high WORD is >= -5;
 * stop once that word is below -5. This is not a clamp toward zero.
 */
MuzzleEscortController_SinkTowardRestingDepth:
    tst.w  FinalStage_IntroVerticalDrift.w
    bpl.opt  MuzzleEscortController_SubtractDepthStep
    cmpi.w  #0xfffb, FinalStage_IntroVerticalDrift.w
    bmi.opt  MuzzleEscortController_ReturnAfterDepthStep
MuzzleEscortController_SubtractDepthStep:
    subi.l  #0x1000, FinalStage_IntroVerticalDrift.w
MuzzleEscortController_ReturnAfterDepthStep:
    rts

/* No maintained caller enters this upward variant. Its high-WORD threshold
 * is +5; retain it as a separate entry, not fall-through from the RTS. */
MuzzleEscortController_UncalledRaiseDrift:
    tst.w  FinalStage_IntroVerticalDrift.w
    bmi.opt  MuzzleEscortController_AddDepthStep
    cmpi.w  #0x5, FinalStage_IntroVerticalDrift.w
    bpl.opt  MuzzleEscortController_ReturnAfterDepthBandCheck
MuzzleEscortController_AddDepthStep:
    addi.l  #0x1000, FinalStage_IntroVerticalDrift.w
MuzzleEscortController_ReturnAfterDepthBandCheck:
    rts

/*
 * Hold Q16.16 drift in [$10000,$11000): subtract at the upper boundary,
 * add below the lower boundary. Shared tails step by $1000, without saturation.
 */
MuzzleEscortController_HoldWithinDepthBand:
    tst.w  FinalStage_IntroVerticalDrift.w
    bmi.opt  MuzzleEscortController_AddDepthStep
    cmpi.l  #0x11000, FinalStage_IntroVerticalDrift.w
    bpl.opt  MuzzleEscortController_SubtractDepthStep
    cmpi.l  #0x10000, FinalStage_IntroVerticalDrift.w
    bmi.opt  MuzzleEscortController_AddDepthStep
    rts
MuzzleEscortController_WaitForAttackWindow:
    bsr.opt  MuzzleEscortController_HoldWithinDepthBand
    bsr.opt  MuzzleEscortController_DriftAndPlaceEscorts
    subq.w  #0x1, MuzzleEscortController_LifecyclePhaseTimer(a5)
    bpl.w  MuzzleEscortController_ReturnWithoutPhaseTransition
    cmpi.w  #0xb54, recVitality(a5)
    bmi.opt  MuzzleEscortController_SelectAttackPattern
    move.w  #MuzzleCtrl_Phase_AscendExit, MuzzleEscortController_LifecyclePhase(a5)
    move.b  #MuzzleEscort_Flags_Clear, MuzzleEscortController_RecordFlags(a5)
    rts
MuzzleEscortController_SelectAttackPattern:
    move.w  #0x60, MuzzleEscortController_LifecyclePhaseTimer(a5)
    cmpi.w  #Difficulty_Normal, DifficultySetting.w
    bmi.opt  MuzzleEscortController_SelectAimedFire
    move.w  RandomState.w, d0
    andi.w  #0x3, d0
    beq.opt  MuzzleEscortController_SelectMuzzlePattern
MuzzleEscortController_SelectAimedFire:
    addq.w  #0x4, MuzzleEscortController_LifecyclePhase(a5)
    move.w  #0x80, MuzzleEscortController_AimAngle(a5)
    btst  #0x0, RandomState_Byte1.w
    bne.opt  MuzzleEscortController_SelectMirroredAimedFire
    move.b  #1<<MuzzleEscort_Flags_AimNormalSideBit|1<<MuzzleEscort_Flags_GuardPoseBit, MuzzleEscortController_RecordFlags(a5)
    rts
MuzzleEscortController_SelectMirroredAimedFire:
    move.b  #1<<MuzzleEscort_Flags_AimMirroredSideBit|1<<MuzzleEscort_Flags_GuardPoseBit, MuzzleEscortController_RecordFlags(a5)
    rts
MuzzleEscortController_SelectMuzzlePattern:
    move.w  #MuzzleCtrl_Phase_PrepPatFire, MuzzleEscortController_LifecyclePhase(a5)
    move.b  #1<<MuzzleEscort_Flags_AimNormalSideBit|1<<MuzzleEscort_Flags_AimMirroredSideBit|1<<MuzzleEscort_Flags_GuardPoseBit, MuzzleEscortController_RecordFlags(a5)
    rts
MuzzleEscortController_PrepareAimedFire:
    bsr.w  MuzzleEscortController_HoldWithinDepthBand
    move.b  #0xc0, recRenderPriorityBucket(a5)
    bsr.w  MuzzleEscortController_DriftAndPlaceEscorts
    subq.w  #0x1, MuzzleEscortController_LifecyclePhaseTimer(a5)
    bpl.opt  MuzzleEscortController_AimedFireFrameGate
    addq.w  #0x4, MuzzleEscortController_LifecyclePhase(a5)
    move.b  #0x8, recRenderPriorityBucket(a5)
    move.w  #0x40, MuzzleEscortController_LifecyclePhaseTimer(a5)
    cmpi.w  #MuzzleEscortController_Phase_DelayAfterBurst, MuzzleEscortController_LifecyclePhase(a5)
    bne.opt  MuzzleEscortController_AimedFireFrameGate
    move.w  #0x100, MuzzleEscortController_LifecyclePhaseTimer(a5)
MuzzleEscortController_AimedFireFrameGate:
    btst  #SceneFrame_ParityBit, SceneFrameCounter_LowByte.w
    beq.w  MuzzleEscortController_SpawnOrbitingMuzzleRecord
    rts
MuzzleEscortController_AimAndFirePreparation:
    bsr.w  MuzzleEscortController_HoldWithinDepthBand
    bsr.w  MuzzleEscortController_DriftAndPlaceEscorts
    subq.w  #0x1, MuzzleEscortController_LifecyclePhaseTimer(a5)
    bpl.opt  MuzzleEscortController_BeginTripleSpread
    addq.w  #0x4, MuzzleEscortController_LifecyclePhase(a5)
    move.w  #0x5ff, MuzzleEscortController_LifecyclePhaseTimer(a5)
    movea.l  #MuzzleEscortController_AimBiasByDifficultySetting, a0
    move.w  DifficultySetting.w, d0
    move.w  (a0, d0.w), MuzzleEscortController_AimAngleCorrection(a5)
    btst  #MuzzleEscort_Flags_AimMirroredSideBit, MuzzleEscortController_RecordFlags(a5)
    bne.opt  MuzzleEscortController_BeginTripleSpread
    eori.w  #0xffff, MuzzleEscortController_AimAngleCorrection(a5)
    addq.w  #0x1, MuzzleEscortController_AimAngleCorrection(a5)
MuzzleEscortController_BeginTripleSpread:
    bra.w  MuzzleEscortController_SpawnTripleSpreadAlternateFrames

/*
 * Indexed by DifficultySetting, the difficulty setting.
 */
MuzzleEscortController_AimBiasByDifficultySetting:
    .2byte  0x0001,0x0001,0x0001,0x0002

MuzzleEscortController_FireAimedBurst:
    bsr.w  MuzzleEscortController_HoldWithinDepthBand
    bsr.w  MuzzleEscortController_DriftAndPlaceEscorts
    move.w  MuzzleEscortController_AimAngleCorrection(a5), d0
    sub.w  d0, MuzzleEscortController_AimAngle(a5)
    subq.w  #0x1, MuzzleEscortController_LifecyclePhaseTimer(a5)
    bmi.opt  MuzzleEscortController_EndAimedBurst
    move.w  MuzzleEscortController_LifecyclePhaseTimer(a5), d0
    andi.w  #0xff, d0
    bne.w  MuzzleEscortController_SpawnTripleSpreadAlternateFrames
    cmpi.w  #Difficulty_Hard, DifficultySetting.w
    bmi.w  MuzzleEscortController_SpawnTripleSpreadAlternateFrames
    btst  #0x0, RandomState_Byte1.w
    bne.opt  MuzzleEscortController_TestMirroredAimFlag
    btst  #MuzzleEscort_Flags_AimNormalSideBit, MuzzleEscortController_RecordFlags(a5)
    beq.opt  MuzzleEscortController_ToggleAimSideForNextBurst
    bra.w  MuzzleEscortController_SpawnTripleSpreadAlternateFrames
MuzzleEscortController_TestMirroredAimFlag:
    btst  #MuzzleEscort_Flags_AimMirroredSideBit, MuzzleEscortController_RecordFlags(a5)
    beq.opt  MuzzleEscortController_ToggleAimSideForNextBurst
    bra.w  MuzzleEscortController_SpawnTripleSpreadAlternateFrames
MuzzleEscortController_ToggleAimSideForNextBurst:
    addq.w  #0x4, MuzzleEscortController_LifecyclePhase(a5)
    eori.b  #1<<MuzzleEscort_Flags_AimNormalSideBit|1<<MuzzleEscort_Flags_AimMirroredSideBit, MuzzleEscortController_RecordFlags(a5)
    eori.w  #0xffff, MuzzleEscortController_AimAngleCorrection(a5)
    addq.w  #0x1, MuzzleEscortController_AimAngleCorrection(a5)
    bra.w  MuzzleEscortController_SpawnTripleSpreadAlternateFrames
MuzzleEscortController_EndAimedBurst:
    move.w  #MuzzleCtrl_Phase_WaitAtk, MuzzleEscortController_LifecyclePhase(a5)
    move.b  #MuzzleEscort_Flags_Clear, MuzzleEscortController_RecordFlags(a5)
    bra.w  MuzzleEscortController_SetTimerByRunningRank
MuzzleEscortController_RecoverFromBurst:
    bsr.w  MuzzleEscortController_HoldWithinDepthBand
    bsr.w  MuzzleEscortController_DriftAndPlaceEscorts
    subq.w  #0x1, MuzzleEscortController_LifecyclePhaseTimer(a5)
    move.w  MuzzleEscortController_LifecyclePhaseTimer(a5), d0
    andi.w  #0xff, d0
    cmpi.w  #0xd0, d0
    bpl.w  MuzzleEscortController_SpawnTripleSpreadAlternateFrames
    subq.w  #0x4, MuzzleEscortController_LifecyclePhase(a5)
    bne.w  MuzzleEscortController_SpawnTripleSpreadAlternateFrames
MuzzleEscortController_DelayAfterBurst:
    bsr.w  MuzzleEscortController_HoldWithinDepthBand
    bsr.w  MuzzleEscortController_DriftAndPlaceEscorts
    subq.w  #0x1, MuzzleEscortController_LifecyclePhaseTimer(a5)
    bmi.opt  MuzzleEscortController_EndAimedBurst
    bra.w  MuzzleEscortController_RunMuzzleBurst
MuzzleEscortController_AscendToUpperExit:
    bsr.w  MuzzleEscortController_SinkTowardRestingDepth
    bsr.w  MuzzleEscortController_DriftAndPlaceEscorts
    subi.l  #0x400, recMotionY(a5)
    cmpi.w  #0x70, recScreenY(a5)
    bpl.opt  MuzzleEscortController_ContinueAscent
    addq.w  #0x4, MuzzleEscortController_LifecyclePhase(a5)
    move.b  #CollisionMembership_None, recCollisionMembership(a5)
    bclr  #RecControl_RenderEnabledBit, recRenderState(a5)
    move.l  #0x0, recMotionY(a5)
    move.w  #0x40, MuzzleEscortController_LifecyclePhaseTimer(a5)
    move.w  #0x20, recScreenY(a5)
    bra.w  MuzzleEscortController_PlaceEscortsBesideSelf
MuzzleEscortController_ContinueAscent:
    rts
MuzzleEscortController_PrepareMuzzlePattern:
    bsr.w  MuzzleEscortController_SinkTowardRestingDepth
    subq.w  #0x1, MuzzleEscortController_MuzzleScriptCursor(a5)
    bpl.opt  MuzzleEscortController_MuzzlePatternWait
    addq.w  #0x4, MuzzleEscortController_LifecyclePhase(a5)
    move.w  RandomState.w, d0
    andi.w  #0xc000, d0
    move.w  d0, MuzzleEscortController_MuzzleScriptCursor(a5)
    move.w  #0x10, MuzzleEscortController_MuzzleScriptDelay(a5)
MuzzleEscortController_MuzzlePatternWait:
    rts
MuzzleEscortController_RunMuzzlePattern:
    bsr.w  MuzzleEscortController_SinkTowardRestingDepth
    bsr.w  MuzzleEscortController_RunMuzzleScript
    beq.opt  MuzzleEscortController_MuzzlePatternComplete
    addq.w  #0x4, MuzzleEscortController_LifecyclePhase(a5)
    move.w  #0x80, MuzzleEscortController_LifecyclePhaseTimer(a5)
    bset  #RecControl_RenderEnabledBit, recRenderState(a5)
    move.b  #(1<<CollisionList2Bit|1<<CollisionList5Bit), recCollisionMembership(a5)
    move.w  #0x120, recScreenX(a5)
    move.w  #0x70, recScreenY(a5)
    move.w  #0x0, MuzzleEscortController_OrbitPhase(a5)
    move.w  recScreenX(a5), MuzzleEscortController_XAccumulator(a5)
    move.w  #0x0, MuzzleEscortController_XAccumulatorFraction(a5)
    move.w  recScreenY(a5), MuzzleEscortController_YAccumulator(a5)
    move.w  #0x0, MuzzleEscortController_YAccumulatorFraction(a5)
    move.l  #0x26000, recMotionY(a5)
MuzzleEscortController_MuzzlePatternComplete:
    rts
/* The $80 hold does not integrate the private position despite seeded VY.
 * Only after countdown underflow does VY -= $800 and drift resume. */
MuzzleEscortController_RecoverFromMuzzlePattern:
    bsr.w  MuzzleEscortController_SinkTowardRestingDepth
    subq.w  #0x1, MuzzleEscortController_LifecyclePhaseTimer(a5)
    bpl.w  MuzzleEscortController_ReturnWithoutPhaseTransition
    subi.l  #0x800, recMotionY(a5)
    bpl.w  MuzzleEscortController_DriftAndPlaceEscorts
    move.w  #MuzzleCtrl_Phase_WaitAtk, MuzzleEscortController_LifecyclePhase(a5)
    move.b  #1<<MuzzleEscort_Flags_MuzzleAnimatingBit|1<<MuzzleEscort_Flags_MuzzleRestartBit, MuzzleEscortController_RecordFlags(a5)
    move.l  #0x0, recMotionY(a5)
    bsr.w  MuzzleEscortController_SetTimerByRunningRank
    bra.w  MuzzleEscortController_DriftAndPlaceEscorts
MuzzleEscortController_DefeatShotPhase:
    bsr.w  MuzzleEscortController_HoldWithinDepthBand
    move.l  #AppearanceScript_SparkPal0Fade, d1
    bsr.w  MuzzleEscortController_SpawnShotEveryOtherFrame
    subq.w  #0x1, MuzzleEscortController_LifecyclePhaseTimer(a5)
    bpl.opt  MuzzleEscortController_DefeatShotFrame
    addq.w  #0x4, MuzzleEscortController_LifecyclePhase(a5)
    move.w  #0x80, MuzzleEscortController_LifecyclePhaseTimer(a5)
    move.b  #0xa3, d0
    jsr  SoundCommandQueue_Enqueue.l
    bsr.opt  MuzzleEscortController_ShakePositionByFramePhase
    jmp  FinalStageSceneRecords_ApplyVariantC.l
MuzzleEscortController_DefeatShotFrame:
    move.w  SceneFrameCounter.w, d0
    andi.w  #0xf, d0
    bne.opt  MuzzleEscortController_ShakePositionByFramePhase
    move.b  #0xc5, d0
    jsr  SoundCommandQueue_Enqueue.l
MuzzleEscortController_ShakePositionByFramePhase:
    move.w  MuzzleEscortController_DefeatOriginX(a5), d0
    btst  #SceneFrame_ParityBit, SceneFrameCounter_LowByte.w
    bne.opt  MuzzleEscortController_ShakePositionFrame0
    addq.w  #0x4, d0
MuzzleEscortController_ShakePositionFrame0:
    move.w  d0, recScreenX(a5)
    move.w  MuzzleEscortController_DefeatOriginY(a5), d0
    btst  #SceneFrame_2FrameToggleBit, SceneFrameCounter_LowByte.w
    bne.opt  MuzzleEscortController_ShakePositionFrame1
    move.l  #MuzzleEscort_BaseFrame, recMappingFrame(a5)
    move.w  d0, recScreenY(a5)
    bra.w  MuzzleEscortController_PlaceEscortsBesideSelf
MuzzleEscortController_ShakePositionFrame1:
    move.l  #MuzzleEscort_AttackFrame, recMappingFrame(a5)
    addq.w  #0x4, d0
    move.w  d0, recScreenY(a5)
    bra.opt  MuzzleEscortController_PlaceEscortsBesideSelf
MuzzleEscortController_DefeatFinale:
    bsr.w  MuzzleEscortController_HoldWithinDepthBand
    move.l  #AppearanceScript_BurstPal0Flicker, d1
    bsr.w  MuzzleEscortController_SpawnShotEveryOtherFrame
    bsr.opt  MuzzleEscortController_ShakePositionByFramePhase
    subq.w  #0x1, MuzzleEscortController_LifecyclePhaseTimer(a5)
    bpl.opt  MuzzleEscortController_DefeatFinaleWait
    jsr  RequestSoundCAEveryEighthFrame.l
    cmpi.w  #0xffc0, MuzzleEscortController_LifecyclePhaseTimer(a5)
    bpl.opt  MuzzleEscortController_DefeatFinaleWait
    move.w  #RecControl_Retire, recRenderState(a5)
    move.w  #RecControl_Retire, MuzzleEscortController_LeftEscortRenderState.w
    move.w  #RecControl_Retire, MuzzleCtrl_RightRenderState.w
MuzzleEscortController_DefeatFinaleWait:
    rts
MuzzleEscortController_BuildTwoEscortRecords:
    movea.w  #MuzzleCtrl_LeftEscortOff, a0
    bsr.opt  MuzzleEscortController_InitEscortRecord
    bclr  #VDP_TileHFlipHighByteBit, recTileAttributes(a0)
    lea.l  ObjectRecordSize(a0), a0

/*
 * Install the fixed $03B4 escort's single sprite, extents and vitality.
 * Phase/render/membership are reset; fractions, motion and other collision
 * fields are retained. The caller builds CBC0/CC20 and clears the left flip.
 */
MuzzleEscortController_InitEscortRecord:
    move.w  #ObjectSelector_MuzzleEscortFollower, recType(a0)
    clr.w  MuzzleEscortFollower_LifecyclePhase(a0)
    move.w  #RecControl_RenderEnabled, recRenderState(a0)
    move.w  #0x386|VDP_TilePalette2|VDP_TileHFlip, recTileAttributes(a0)
    move.w  #SingleSprite_Size16x24, recSingleSpriteSizeAndLink(a0)
    move.w  #SingleSprite_Center16x24, recSingleSpriteOffsets(a0)
    clr.b  recCollisionMembership(a0)
    move.l  #RecBounds(-16, 16, -16, 16), recPrimaryBoundsLocalTop(a0)
    move.w  #0x36f, recVitality(a0)
    rts

/*
 * Keeps the two escort records level with the owner: same Y plus $14, X
 * offset $18 to either side.
 */
MuzzleEscortController_PlaceEscortsBesideSelf:
    movea.w  #MuzzleCtrl_LeftEscortOff, a0
    movea.w  #MuzzleCtrl_RightEscortOff, a1
    move.w  recScreenY(a5), d0
    addi.w  #0x14, d0
    move.w  d0, recScreenY(a0)
    move.w  d0, recScreenY(a1)
    move.w  recScreenX(a5), d0
    move.w  d0, d1
    subi.w  #0x18, d0
    addi.w  #0x18, d1
    move.w  d0, recScreenX(a0)
    move.w  d1, recScreenX(a1)
    rts

/*
 * Integrates the $18/$1C velocities into the $4C/$50 sub-pixel
 * accumulators, advances $4A by six table bytes in the direction the
 * sign bit of recMotionX(a5) picks, then adds the sine and cosine of that phase
 * to give $10/$14.  So the record travels along its velocity with a
 * circular wobble superimposed.
 */
MuzzleEscortController_IntegrateVelocityIntoPosition:
    move.l  recMotionX(a5), d0
    add.l  d0, MuzzleEscortController_XAccumulator(a5)
    move.l  recMotionY(a5), d0
    add.l  d0, MuzzleEscortController_YAccumulator(a5)
    move.w  MuzzleEscortController_OrbitPhase(a5), d0
    btst  #0x7, recMotionX(a5)
    bne.opt  MuzzleEscortController_ReverseOrbitPhaseStep
    addi.w  #0x6, d0
    bra.opt  MuzzleEscortController_NormalizeOrbitPhase
MuzzleEscortController_ReverseOrbitPhaseStep:
    subi.w  #0x6, d0
MuzzleEscortController_NormalizeOrbitPhase:
    andi.w  #TrigWave_OffsetMask, d0
    move.w  d0, MuzzleEscortController_OrbitPhase(a5)
    movea.l  #SineTable, a0
    movea.l  #CosineTable, a1
    move.w  (a0, d0.w), d1
    move.w  (a1, d0.w), d2
    ext.l  d1
    ext.l  d2
    asl.l  #0x6, d1
    asl.l  #0x5, d2
    swap  d1
    swap  d2
    add.w  MuzzleEscortController_YAccumulator(a5), d1
    add.w  MuzzleEscortController_XAccumulator(a5), d2
    move.w  d1, recScreenY(a5)
    move.w  d2, recScreenX(a5)
    rts
MuzzleEscortController_SelectMappingFrame:
    tst.w  MuzzleEscortController_HitPoseHoldTimer(a5)
    bmi.opt  MuzzleEscortController_CheckCollisionReaction
    subq.w  #0x1, MuzzleEscortController_HitPoseHoldTimer(a5)
    cmpi.w  #0x2, MuzzleEscortController_HitPoseHoldTimer(a5)
    bmi.opt  MuzzleEscortController_SelectBaseMapping
MuzzleEscortController_SelectAttackMapping:
    btst  #MuzzleEscort_Flags_GuardPoseBit, MuzzleEscortController_RecordFlags(a5)
    bne.opt  MuzzleEscortController_SelectGuardMapping
    move.l  #MuzzleEscort_AttackFrame, recMappingFrame(a5)
    rts
MuzzleEscortController_SelectGuardMapping:
    move.l  #MuzzleEscort_GuardFrame, recMappingFrame(a5)
    rts
MuzzleEscortController_CheckCollisionReaction:
    btst  #MuzzleEscort_Flags_NoHitReactionBit, MuzzleEscortController_RecordFlags(a5)
    bne.opt  MuzzleEscortController_SelectBaseMapping
    btst  #CollisionStatus_Damage2SubjectBit, recCollisionStatus(a5)
    beq.opt  MuzzleEscortController_SelectBaseMapping
    move.w  #0x5, MuzzleEscortController_HitPoseHoldTimer(a5)
    bra.opt  MuzzleEscortController_SelectAttackMapping
MuzzleEscortController_SelectBaseMapping:
    btst  #MuzzleEscort_Flags_GuardPoseBit, MuzzleEscortController_RecordFlags(a5)
    beq.opt  MuzzleEscortController_SelectMuzzleMapping
    move.l  #MuzzleEscort_MuzzleCompleteFrame, recMappingFrame(a5)
    rts
MuzzleEscortController_SelectMuzzleMapping:
    btst  #MuzzleEscort_Flags_MuzzleAnimatingBit, MuzzleEscortController_RecordFlags(a5)
    bne.opt  MuzzleEscortController_AdvanceMuzzleAnimation
    move.l  #MuzzleEscort_BaseFrame, recMappingFrame(a5)
    rts
MuzzleEscortController_AdvanceMuzzleAnimation:
    bclr  #MuzzleEscort_Flags_MuzzleRestartBit, MuzzleEscortController_RecordFlags(a5)
    beq.opt  MuzzleEscortController_AdvanceMuzzleFrame
    move.w  #0x0, MuzzleEscortController_MuzzleFrameTimer(a5)
    move.w  #0x0, MuzzleEscortController_AnimationRowOffset(a5)
MuzzleEscortController_AdvanceMuzzleFrame:
    subq.w  #0x1, MuzzleEscortController_MuzzleFrameTimer(a5)
    bpl.opt  MuzzleEscortController_MuzzleFrameWait
    addq.w  #0x6, MuzzleEscortController_AnimationRowOffset(a5)
    cmpi.w  #0x18, MuzzleEscortController_AnimationRowOffset(a5)
    bmi.opt  MuzzleEscortController_WrapMuzzlePhase
    move.w  #0x0, MuzzleEscortController_AnimationRowOffset(a5)
MuzzleEscortController_WrapMuzzlePhase:
    movea.l  #MuzzleEscortController_MuzzleAnimationRows, a0
    move.w  MuzzleEscortController_AnimationRowOffset(a5), d0
    ext.l  d0
    adda.l  d0, a0
    move.l  (a0)+, recMappingFrame(a5)
    move.w  (a0)+, MuzzleEscortController_MuzzleFrameTimer(a5)
MuzzleEscortController_MuzzleFrameWait:
    rts

MuzzleEscortController_MuzzleAnimationRows:
    .4byte  MuzzleEscort_BaseFrame
    .2byte  0x0007 /* frame countdown -> +$54 */
    .4byte  MuzzleEscort_MuzzleScriptFrame1
    .2byte  0x000C /* frame countdown -> +$54 */
    .4byte  MuzzleEscort_BaseFrame
    .2byte  0x0007 /* frame countdown -> +$54 */
    .4byte  MuzzleEscort_MuzzleScriptFrame2
    .2byte  0x000C /* frame countdown -> +$54 */

MuzzleEscortController_SpawnTripleSpreadAlternateFrames:
    btst  #SceneFrame_ParityBit, SceneFrameCounter_LowByte.w
    bne.w  MuzzleEscortController_ReturnWithoutPhaseTransition
    move.w  #0xc, d2
    movea.l  #SineTable, a4
    movea.l  #CosineTable, a6
    move.w  MuzzleEscortController_AimAngle(a5), d0
    bsr.opt  MuzzleEscortController_VelocityFromAngleTable
    move.w  MuzzleEscortController_AimAngle(a5), d0
    addi.w  #0xaa, d0
    bsr.opt  MuzzleEscortController_VelocityFromAngleTable
    move.w  MuzzleEscortController_AimAngle(a5), d0
    addi.w  #0x154, d0
MuzzleEscortController_VelocityFromAngleTable:
    andi.w  #TrigWave_OffsetMask, d0
    move.w  (a4, d0.w), d5
    move.w  (a6, d0.w), d4
    ext.l  d5
    ext.l  d4
    asl.l  #0x6, d5
    asl.l  #0x6, d4
    move.w  #0x0, d6
    move.w  #0x10, d7
    move.w  #ObjectSelector_MuzzleAnimatedProjectile, d1
    jsr  RequestSoundC6EveryEighthFrame.l
    add.w  recScreenX(a5), d6
    add.w  recScreenY(a5), d7
/* D1 selector, D2 lifetime, D4/D5 full velocity, D6/D7 integer XY.
 * Success writes render $8C00, single row, damage/priority/membership/bounds/
 * policy and those inputs. It does not reset phase, fractions or vitality.
 * D400 failure writes no child. A5 is restored after the child row load. */
MuzzleEscortController_SpawnWeaponRecord:
    jsr  FindFreeRecord_D400.l
    bne.opt  MuzzleEscortController_WeaponPoolUnavailable
    move.w  #RecControl_RenderMoving, recRenderState(a0)
    movem.l  a5, -(a7)
    movea.w  a0, a5
    bsr.w  MuzzleProjectile_LoadFrameParameters
    movem.l  (a7)+, a5
    move.w  #0xc, recDamage(a0)
    move.b  #0x4, recRenderPriorityBucket(a0)
    move.b  #(1<<CollisionList3Bit), recCollisionMembership(a0)
    move.l  #RecBounds(-1, 1, -1, 1), recSecondaryBoundsLocalTop(a0)
    move.b  #CollisionPolicy_AttackTagMask, recCollisionPolicy(a0)
    move.w  d1, recType(a0)
    move.w  d2, MuzzleEscortController_SpawnedShotLifetime(a0)
    move.l  d4, recMotionX(a0)
    move.l  d5, recMotionY(a0)
    move.w  d6, recScreenX(a0)
    move.w  d7, recScreenY(a0)
MuzzleEscortController_WeaponPoolUnavailable:
    rts
/* Ten stationary trail dots on a reflected, randomly stepped path.
 * Bounds reverse the NEXT angle step; the current angle is not clamped.
 * SceneFrameCounter increments per attempt to pick a different sprite row,
 * even when the pool is full, then subtracts ten to restore the original WORD.
 * Births therefore sample intermediate frame values; final RAM is unchanged. */
MuzzleEscortController_RunMuzzleBurst:
    jsr  RequestSoundC6EveryEighthFrame.l
    jsr  Random_Next.l
    move.w  #ObjectSelector_MuzzleRadialProjectile, d1
    moveq  #1, d2
    movea.l  #SineTable, a3
    movea.l  #CosineTable, a4
    bsr.w  MuzzleEscortController_PickRandomMuzzleOffset
    eori.w  #0xffff, MuzzleEscortController_BurstAngleStep(a5)
    addq.w  #0x1, MuzzleEscortController_BurstAngleStep(a5)
    move.w  #0x100, d0
    sub.w  MuzzleEscortController_BurstAngle(a5), d0
    move.w  d0, MuzzleEscortController_BurstAngle(a5)
    moveq  #0, d6
    moveq  #0, d7
    move.w  recScreenX(a5), d6
    move.w  recScreenY(a5), d7
    addi.w  #0x10, d7
MuzzleEscortController_ConvergeMuzzleAngle:
    move.w  MuzzleEscortController_BurstAngle(a5), d0
    add.w  MuzzleEscortController_BurstAngleStep(a5), d0
    andi.w  #0x1fe, d0
    cmpi.w  #0xa0, d0
    bmi.opt  MuzzleEscortController_CheckLowerBurstAngleBoundary
MuzzleEscortController_ReflectMuzzleOffset:
    eori.w  #0xffff, MuzzleEscortController_BurstAngleStep(a5)
    addq.w  #0x1, MuzzleEscortController_BurstAngleStep(a5)
    bra.opt  MuzzleEscortController_SpawnMuzzleShot
MuzzleEscortController_CheckLowerBurstAngleBoundary:
    cmpi.w  #0x60, d0
    bmi.opt  MuzzleEscortController_ReflectMuzzleOffset
MuzzleEscortController_SpawnMuzzleShot:
    move.w  d0, MuzzleEscortController_BurstAngle(a5)
    moveq  #0, d4
    moveq  #0, d5
    addq.w  #0x1, SceneFrameCounter.w
    bsr.w  MuzzleEscortController_SpawnWeaponRecord
    swap  d6
    swap  d7
    move.w  MuzzleEscortController_BurstAngle(a5), d0
    move.w  (a3, d0.w), d5
    move.w  (a4, d0.w), d4
    ext.l  d5
    ext.l  d4
    asl.l  #0x6, d5
    asl.l  #0x6, d4
    add.l  d5, d7
    add.l  d4, d6
    swap  d6
    swap  d7
    dbra  d3, MuzzleEscortController_ConvergeMuzzleAngle
    subi.w  #0xa, SceneFrameCounter.w
    rts
MuzzleEscortController_PickRandomMuzzleOffset:
    move.b  RandomState_Byte1.w, d0
    move.b  RandomState.w, d3
    andi.w  #0x3e, d0
    andi.w  #0x28, d3
    addi.w  #0x20, d3
    addi.w  #0x62, d0
    btst  #0x7, RandomState_Byte1.w
    bne.opt  MuzzleEscortController_ReflectRandomMuzzleOffset
    eori.w  #0xffff, d3
    addq.w  #0x1, d3
MuzzleEscortController_ReflectRandomMuzzleOffset:
    move.w  d0, MuzzleEscortController_BurstAngle(a5)
    move.w  d3, MuzzleEscortController_BurstAngleStep(a5)
    move.w  #0x9, d3
    rts
/* Shared $02F8 birth seeds only selector, centre and axis shifts. Its own
 * initializer owns radius/angle/render; phase and shrink step are retained. */
MuzzleEscortController_SpawnOrbitingMuzzleRecord:
    jsr  FindFreeRecord_D400.l
    bne.opt  MuzzleEscortController_NoOrbitRecordAvailable
    move.w  #ObjectSelector_OrbitingRing, recType(a0)
    move.w  recScreenX(a5), MuzzleOrbitChild_OrbitCenterX(a0)
    move.w  recScreenY(a5), MuzzleOrbitChild_OrbitCenterY(a0)
    addi.w  #0x10, MuzzleOrbitChild_OrbitCenterY(a0)
    move.w  #0x2, MuzzleOrbitChild_OrbitXScaleShift(a0)
    move.w  #0x3, MuzzleOrbitChild_OrbitYScaleShift(a0)
MuzzleEscortController_NoOrbitRecordAvailable:
    rts

/*
 * Even-frame D400 appearance birth: integer X offset -$38..+$47 (including
 * the +8 bias), Y offset -$10..+$0F. Failed allocation drops the appearance;
 * only selector, script cursor and integer XY are installed. Root priority
 * alternates $10/$BC independently of allocation; this is not a mapping field.
 */
MuzzleEscortController_SpawnShotEveryOtherFrame:
    btst  #SceneFrame_ParityBit, SceneFrameCounter_LowByte.w
    bne.opt  MuzzleEscortController_AlternateDefeatShotFrame
    jsr  FindFreeRecord_D400.l
    bne.opt  MuzzleEscortController_AlternateDefeatShotFrame
    move.w  #ObjectSelector_ScriptedAppearance, recType(a0)
    move.l  d1, AppearanceRecord_ScriptCursor(a0)
    move.b  RandomState_Byte1.w, d0
    andi.w  #0x7f, d0
    subi.w  #0x40, d0
    add.w  recScreenX(a5), d0
    addq.w  #0x8, d0
    move.w  d0, recScreenX(a0)
    move.b  RandomState.w, d0
    andi.w  #0x1f, d0
    subi.w  #0x10, d0
    add.w  recScreenY(a5), d0
    move.w  d0, recScreenY(a0)
MuzzleEscortController_AlternateDefeatShotFrame:
    btst  #SceneFrame_ParityBit, SceneFrameCounter_LowByte.w
    bne.opt  MuzzleEscortController_SetDefeatShotPriority
    move.b  #0x10, recRenderPriorityBucket(a5)
    rts
MuzzleEscortController_SetDefeatShotPriority:
    move.b  #0xbc, recRenderPriorityBucket(a5)
    rts
MuzzleEscortController_SetTimerByRunningRank:
    movea.l  #MuzzleEscortController_TimerByRunningRank, a0
    move.w  RunningRank.w, d0
    move.w  (a0, d0.w), MuzzleEscortController_LifecyclePhaseTimer(a5)
    rts

/*
 * Indexed by RunningRank, the dynamic running-rank offset.
 */
MuzzleEscortController_TimerByRunningRank:
    .2byte  0x0060,0x0058,0x0054,0x0050,0x0048,0x0020,0x0018,0x0010

/*
 * +48 cursor bits 14..15 select one of four scripts; bits 2..11 select an
 * unchecked four-byte record offset. A record is consumed BEFORE difficulty
 * filtering or D400 allocation. Byte0: delay high nibble, angle-step code low
 * nibble (0..7 => 0..14; 8..15 => -14..0). Byte1: final bit7, initial-angle
 * bits4..6, minimum difficulty bits1..2. Byte2: two last-child indices; nibble
 * bit3 means disabled, otherwise 0..7 means 1..8 children. Byte3 is UNSIGNED
 * screen X minus $80, not relative to the root. Zero delay consumes another
 * row in this call; nonzero delay waits through underflow on later calls.
 * Birth writes selector, counts, angle/step, integer XY and Y motion's high
 * word only; phase, fractions and other fields are retained. Final-marker D7.w
 * remains set even for a skipped/failed birth; TST returns Z=0 on completion.
 */
MuzzleEscortController_RunMuzzleScript:
    moveq  #0, d7
    subq.w  #0x1, MuzzleEscortController_MuzzleScriptDelay(a5)
    bpl.w  MuzzleEscortController_ReturnMuzzleStepStatus
MuzzleEscortController_MuzzleScriptAdvance:
    movea.l  #MuzzleEscortController_MuzzleScriptTable, a0
    moveq  #0, d0
    move.w  MuzzleEscortController_MuzzleScriptCursor(a5), d0
    addi.w  #0x4, MuzzleEscortController_MuzzleScriptCursor(a5)
    move.w  d0, d1
    rol.w  #0x4, d1
    andi.w  #0xc, d1
    movea.l  (a0, d1.w), a3
    andi.w  #MuzzleScript_OffsetMask, d0
    adda.l  d0, a3
    moveq  #0, d0
    moveq  #0, d1
    moveq  #0, d3
    move.b  (a3)+, d1
    move.w  d1, d5
    andi.w  #0xf, d5
    asl.w  #0x1, d5
    btst  #0x4, d5
    beq.opt  MuzzleEscortController_DecodeMuzzleTiming
    eori.w  #0xffe0, d5
    addq.w  #0x2, d5
MuzzleEscortController_DecodeMuzzleTiming:
    andi.w  #0xf0, d1
    move.w  d1, MuzzleEscortController_MuzzleScriptDelay(a5)
    move.b  (a3)+, d0
    bpl.opt  MuzzleEscortController_DecodeMuzzleFlags
    moveq  #1, d7
    bclr  #0x7, d0
MuzzleEscortController_DecodeMuzzleFlags:
    move.w  d0, d4
    andi.w  #0x6, d0
    cmp.w  DifficultySetting.w, d0
    beq.opt  MuzzleEscortController_DecodeMuzzleVelocity
    bpl.opt  MuzzleEscortController_SkipMuzzleStep
MuzzleEscortController_DecodeMuzzleVelocity:
    asl.w  #0x2, d4
    andi.w  #0x1c0, d4
    move.b  (a3)+, d1
    move.w  d1, d2
    asr.w  #0x4, d1
    andi.w  #0xf, d1
    andi.w  #0xf, d2
    btst  #0x3, d1
    beq.opt  MuzzleEscortController_DecodeMuzzleOffsets
    move.w  #0xffff, d1
MuzzleEscortController_DecodeMuzzleOffsets:
    btst  #0x3, d2
    beq.opt  MuzzleEscortController_SpawnBurstController
    move.w  #0xffff, d2
MuzzleEscortController_SpawnBurstController:
    move.b  (a3)+, d3
    addi.w  #0x80, d3
    jsr  FindFreeRecord_D400.l
    bne.opt  MuzzleEscortController_SkipMuzzleStep
    move.w  #ObjectSelector_MuzzleRadialBurstController, recType(a0)
    move.w  d1, MuzzleRadial_PrimLastIdx(a0)
    move.w  d2, MuzzleRadial_SecLastIdx(a0)
    move.w  d3, recScreenX(a0)
    move.w  d4, MuzzleRadialBurstController_PatternAngle(a0)
    move.w  d5, MuzzleRadialBurstController_PatternAngleStep(a0)
    move.w  #0x98, recScreenY(a0)
    move.w  #0x1, recMotionY(a0)
MuzzleEscortController_SkipMuzzleStep:
    tst.w  MuzzleEscortController_MuzzleScriptDelay(a5)
    beq.w  MuzzleEscortController_MuzzleScriptAdvance
MuzzleEscortController_ReturnMuzzleStepStatus:
    tst.w  d7
    rts

/* Native four-byte muzzle records. Delay is the literal countdown (multiple
 * of sixteen); angle_code retains the two different zero encodings. Orientation
 * index * $40 gives the initial angle. Primary/secondary are last-child indices,
 * not counts; -1 disables a spoke. screen_x is absolute, encoded minus $80.
 * The last marker ends phase $34 when consumed, not when its delay expires. */
    .equ MuzzleStep_Still, 0x0
    .equ MuzzleStep_Forward2, 0x1
    .equ MuzzleStep_Forward4, 0x2
    .equ MuzzleStep_Forward6, 0x3
    .equ MuzzleStep_Forward8, 0x4
    .equ MuzzleStep_Forward10, 0x5
    .equ MuzzleStep_Forward12, 0x6
    .equ MuzzleStep_Forward14, 0x7
    .equ MuzzleStep_Back14, 0x8
    .equ MuzzleStep_Back12, 0x9
    .equ MuzzleStep_Back10, 0xA
    .equ MuzzleStep_Back8, 0xB
    .equ MuzzleStep_Back6, 0xC
    .equ MuzzleStep_Back4, 0xD
    .equ MuzzleStep_Back2, 0xE
    .equ MuzzleStep_StillAlternate, 0xF
    .equ MuzzleSpoke_Disabled, -1
    .macro MuzzlePatternStep delay, angle_code, orientation, difficulty, primary, secondary, screen_x, last=0
    .byte (\delay | \angle_code), ((\orientation << 4) | \difficulty | (\last << 7))
    .byte (((\primary & 0xF) << 4) | (\secondary & 0xF)), (\screen_x - 0x80)
    .endm

MuzzleEscortController_MuzzleScriptTable:
    .4byte MuzzleEscortController_MuzzleScript_AlternatingPairs
    .4byte MuzzleEscortController_MuzzleScript_StaggeredSpokes
    .4byte MuzzleEscortController_MuzzleScript_SweepingDots
    .4byte MuzzleEscortController_MuzzleScript_MixedSpokes

MuzzleEscortController_MuzzleScript_AlternatingPairs:
    MuzzlePatternStep 0x30, MuzzleStep_Still, 0, 0, 2, 2, 0x120, 0
    MuzzlePatternStep 0x30, MuzzleStep_Still, 6, 2, 2, 2, 0x120, 0
    MuzzlePatternStep 0x30, MuzzleStep_Still, 0, 0, 2, 2, 0xF0, 0
    MuzzlePatternStep 0x30, MuzzleStep_Forward4, 6, 4, 2, 2, 0x120, 0
    MuzzlePatternStep 0x30, MuzzleStep_Still, 0, 0, 2, 2, 0x150, 0
    MuzzlePatternStep 0x30, MuzzleStep_Back2, 5, 2, 2, 2, 0x120, 0
    MuzzlePatternStep 0x30, MuzzleStep_Still, 0, 0, 2, 2, 0xF0, 0
    MuzzlePatternStep 0x30, MuzzleStep_Forward4, 6, 2, 2, 2, 0x120, 0
    MuzzlePatternStep 0x30, MuzzleStep_Still, 0, 0, 2, 2, 0x150, 0
    MuzzlePatternStep 0x30, MuzzleStep_Still, 6, 2, 0, 2, 0x120, 0
    MuzzlePatternStep 0x30, MuzzleStep_Still, 0, 0, 2, 2, 0xF0, 0
    MuzzlePatternStep 0x30, MuzzleStep_Still, 6, 4, 2, 2, 0x120, 0
    MuzzlePatternStep 0x60, MuzzleStep_Still, 0, 0, 2, 2, 0x150, 0
    MuzzlePatternStep 0xA0, MuzzleStep_Forward12, 0, 0, 2, 2, 0x120, 0
    MuzzlePatternStep 0x00, MuzzleStep_Back2, 0, 2, 3, 3, 0x120, 0
    MuzzlePatternStep 0x80, MuzzleStep_Back2, 2, 0, 3, 3, 0x120, 1

MuzzleEscortController_MuzzleScript_StaggeredSpokes:
    MuzzlePatternStep 0x00, MuzzleStep_Still, 1, 2, 4, MuzzleSpoke_Disabled, 0xF8, 0
    MuzzlePatternStep 0x60, MuzzleStep_Still, 1, 2, 4, MuzzleSpoke_Disabled, 0x148, 0
    MuzzlePatternStep 0x00, MuzzleStep_Still, 2, 0, 4, MuzzleSpoke_Disabled, 0xF8, 0
    MuzzlePatternStep 0x30, MuzzleStep_Still, 2, 0, 4, MuzzleSpoke_Disabled, 0x148, 0
    MuzzlePatternStep 0x00, MuzzleStep_Still, 1, 0, 2, MuzzleSpoke_Disabled, 0xC8, 0
    MuzzlePatternStep 0x60, MuzzleStep_Still, 1, 0, 2, MuzzleSpoke_Disabled, 0x118, 0
    MuzzlePatternStep 0x00, MuzzleStep_Still, 2, 0, 4, MuzzleSpoke_Disabled, 0xC8, 0
    MuzzlePatternStep 0x30, MuzzleStep_Still, 2, 0, 4, MuzzleSpoke_Disabled, 0x118, 0
    MuzzlePatternStep 0x00, MuzzleStep_Still, 3, 0, 2, MuzzleSpoke_Disabled, 0xF8, 0
    MuzzlePatternStep 0x30, MuzzleStep_Still, 3, 0, 2, MuzzleSpoke_Disabled, 0x148, 0
    MuzzlePatternStep 0x00, MuzzleStep_Still, 3, 0, 2, MuzzleSpoke_Disabled, 0x128, 0
    MuzzlePatternStep 0x30, MuzzleStep_Still, 3, 0, 2, MuzzleSpoke_Disabled, 0x178, 0
    MuzzlePatternStep 0x00, MuzzleStep_Still, 1, 0, 2, MuzzleSpoke_Disabled, 0xF8, 0
    MuzzlePatternStep 0x30, MuzzleStep_Still, 1, 0, 2, MuzzleSpoke_Disabled, 0x148, 0
    MuzzlePatternStep 0x00, MuzzleStep_Still, 1, 0, 2, MuzzleSpoke_Disabled, 0xC8, 0
    MuzzlePatternStep 0x30, MuzzleStep_Still, 1, 0, 2, MuzzleSpoke_Disabled, 0x118, 0
    MuzzlePatternStep 0x60, MuzzleStep_Back8, 0, 4, 3, 3, 0xF0, 0
    MuzzlePatternStep 0x80, MuzzleStep_StillAlternate, 2, 0, 5, 5, 0x138, 1

MuzzleEscortController_MuzzleScript_SweepingDots:
    MuzzlePatternStep 0x40, MuzzleStep_Forward14, 0, 0, 0, 0, 0x120, 0
    MuzzlePatternStep 0x00, MuzzleStep_Forward14, 0, 2, 0, 0, 0x120, 0
    MuzzlePatternStep 0x00, MuzzleStep_Forward14, 0, 0, 0, 0, 0x170, 0
    MuzzlePatternStep 0x40, MuzzleStep_Forward14, 0, 0, 0, 0, 0xD0, 0
    MuzzlePatternStep 0x00, MuzzleStep_Forward14, 0, 0, 0, 0, 0xF0, 0
    MuzzlePatternStep 0x30, MuzzleStep_Forward14, 0, 0, 0, 0, 0x150, 0
    MuzzlePatternStep 0x00, MuzzleStep_Forward14, 0, 2, 0, 0, 0x108, 0
    MuzzlePatternStep 0x40, MuzzleStep_Forward14, 0, 2, 0, 0, 0x138, 0
    MuzzlePatternStep 0x60, MuzzleStep_Still, 0, 4, 3, 3, 0x120, 0
    MuzzlePatternStep 0x00, MuzzleStep_Forward6, 0, 0, 2, 2, 0x150, 0
    MuzzlePatternStep 0x20, MuzzleStep_Back6, 0, 0, 2, 2, 0xF0, 0
    MuzzlePatternStep 0x80, MuzzleStep_Still, 2, 4, 3, 3, 0x120, 0
    MuzzlePatternStep 0x00, MuzzleStep_Back2, 6, 4, 3, MuzzleSpoke_Disabled, 0xF0, 0
    MuzzlePatternStep 0x30, MuzzleStep_Forward2, 6, 4, 3, MuzzleSpoke_Disabled, 0x150, 0
    MuzzlePatternStep 0x00, MuzzleStep_Forward6, 2, 0, 3, MuzzleSpoke_Disabled, 0xF0, 0
    MuzzlePatternStep 0x80, MuzzleStep_Back6, 2, 0, 3, MuzzleSpoke_Disabled, 0x150, 1

MuzzleEscortController_MuzzleScript_MixedSpokes:
    MuzzlePatternStep 0x00, MuzzleStep_Forward4, 0, 4, 4, MuzzleSpoke_Disabled, 0xE8, 0
    MuzzlePatternStep 0x50, MuzzleStep_Back4, 4, 4, 4, MuzzleSpoke_Disabled, 0x158, 0
    MuzzlePatternStep 0x50, MuzzleStep_Still, 2, 0, 3, 3, 0x120, 0
    MuzzlePatternStep 0x50, MuzzleStep_Still, 0, 4, 2, 2, 0xF0, 0
    MuzzlePatternStep 0x00, MuzzleStep_Still, 2, 0, 3, 3, 0xF0, 0
    MuzzlePatternStep 0x50, MuzzleStep_Still, 2, 0, 3, 3, 0x150, 0
    MuzzlePatternStep 0x50, MuzzleStep_Still, 0, 2, 2, 2, 0x120, 0
    MuzzlePatternStep 0x50, MuzzleStep_Still, 2, 0, 3, 3, 0x120, 0
    MuzzlePatternStep 0x50, MuzzleStep_Back8, 0, 4, 2, 2, 0x120, 0
    MuzzlePatternStep 0x00, MuzzleStep_Still, 2, 0, 3, 3, 0xF0, 0
    MuzzlePatternStep 0x50, MuzzleStep_Still, 2, 0, 3, 3, 0x150, 0
    MuzzlePatternStep 0x00, MuzzleStep_Forward4, 0, 2, 0, 0, 0xF0, 0
    MuzzlePatternStep 0x80, MuzzleStep_Forward4, 0, 2, 0, 0, 0x150, 0
    MuzzlePatternStep 0x50, MuzzleStep_Back8, 6, 4, 2, 2, 0x120, 0
    MuzzlePatternStep 0x00, MuzzleStep_Still, 3, 0, 5, MuzzleSpoke_Disabled, 0x110, 0
    MuzzlePatternStep 0x80, MuzzleStep_Still, 1, 0, 5, MuzzleSpoke_Disabled, 0x130, 1

/*
 * @input A5.l fixed CBC0/CC20 escort; phase WORD 0/4, CB60 root remains live
 * @trash A0 A1 D0 D1
 * @preserve A2 A3 A4 A5 A6 D2 D3 D4 D5 D6 D7
 * @effect copies root priority, changes own phase/collision/tiles, score/sound,
 *         optional D400 $0054 child with integer XY and full Y velocity -$4000
 * @note CCR is path-dependent; SP balances. Position/motion remain parent-owned.
 * Root flag bit7/6 enables left/right tiles. Root +56 low BYTE bit2 suppresses
 * them; this is the same cadence WORD whose low three bits gate cue $AD.
 * Root-negative vitality converts without score; own defeat awards BCD 10000.
 * Conversion clears membership and selects phase 4, NOT record retirement.
 * Successful child allocation returns before applying the retiring tile row;
 * failure applies that row immediately. Parent finale retires both records.
 */
MuzzleEscortFollower_Update:
    move.b  MuzzleCtrl_EscortPrioByte.w, recRenderPriorityBucket(a5)
    tst.w  MuzzleEscortFollower_LifecyclePhase(a5)
    bne.w  MuzzleEscortFollower_ApplyRetiringMode
    tst.w  MuzzleEscortController_RootVitality.w
    bmi.opt  MuzzleEscortFollower_EnterRetirementPhase
    tst.w  recVitality(a5)
    bpl.opt  MuzzleEscortFollower_UpdateLiveEscort
    move.l  #0x10000, d0 /* 10,000 pts (BCD) */
    jsr  AwardScore.l
MuzzleEscortFollower_EnterRetirementPhase:
    addq.w  #0x4, MuzzleEscortFollower_LifecyclePhase(a5)
    clr.b  recCollisionMembership(a5)
    jsr  FindFreeRecord_D400.l
    bne.opt  MuzzleEscortFollower_ApplyRetiringMode
    move.w  #ObjectSelector_ScriptedRandomBurstEmitter, recType(a0)
    move.w  recScreenX(a5), recScreenX(a0)
    move.w  recScreenY(a5), recScreenY(a0)
    move.l  #-0x4000, recMotionY(a0)
    rts
MuzzleEscortFollower_UpdateLiveEscort:
    cmpa.w  #MuzzleCtrl_LeftEscortOff, a5
    bne.opt  MuzzleEscortFollower_CheckRightEscortControl
    btst  #MuzzleEscort_Flags_AimNormalSideBit, MuzzleEscortController_RootControlBits.w
    beq.opt  MuzzleEscortFollower_ApplySuppressedMode
    bra.opt  MuzzleEscortFollower_ApplyCadenceAndMode
MuzzleEscortFollower_CheckRightEscortControl:
    btst  #MuzzleEscort_Flags_AimMirroredSideBit, MuzzleEscortController_RootControlBits.w
    beq.opt  MuzzleEscortFollower_ApplySuppressedMode
MuzzleEscortFollower_ApplyCadenceAndMode:
    move.w  MuzzleEscortController_SharedCadenceCounter.w, d0
    move.w  d0, d1
    andi.w  #0x7, d0
    bne.opt  MuzzleEscortFollower_CheckModeFlag
    move.b  #Sfx_MenuCursor, d0
    jsr  SoundCommandQueue_Enqueue.l
MuzzleEscortFollower_CheckModeFlag:
    btst  #MuzzleCadence_FlashBit, MuzzleEscortController_SharedCadenceLowByte.w
    bne.opt  MuzzleEscortFollower_ApplySuppressedMode
    move.w  #0x386|VDP_TilePalette2|VDP_TileHFlip, recTileAttributes(a5)
    cmpa.w  #MuzzleCtrl_LeftEscortOff, a5
    beq.opt  MuzzleEscortFollower_ClearLeftEscortFlip
    rts
MuzzleEscortFollower_ApplySuppressedMode:
    move.w  #0x378|VDP_TilePalette2|VDP_TileHFlip, recTileAttributes(a5)
    cmpa.w  #MuzzleCtrl_LeftEscortOff, a5
    beq.opt  MuzzleEscortFollower_ClearLeftEscortFlip
    rts
MuzzleEscortFollower_ApplyRetiringMode:
    move.w  #0x38C|VDP_TilePalette2|VDP_TileHFlip, recTileAttributes(a5)
    cmpa.w  #MuzzleCtrl_LeftEscortOff, a5
    beq.opt  MuzzleEscortFollower_ClearLeftEscortFlip
    rts
MuzzleEscortFollower_ClearLeftEscortFlip:
    bclr  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    rts
/*
 * @input A5.l D400 script-born spoke emitter; phase WORD 0 or active nonzero
 * @trash A0 A1 A3 A4 D0 D1 D2 D4 D5 D6 D7
 * @preserve A2 A5 A6 D3
 * @effect own render/collision/vitality/angles; even-frame D400 trail dots;
 *         BCD 500 on defeat, then in-place selector $0054 phase/render reset
 * @note CCR is path-dependent; SP balances. Birth retains +54 and Y fraction.
 * Each enabled last-index N emits N+1 stationary dots along ONE angle, spaced
 * by sine/cosine Q14 <<6 (16 pixels). The secondary spoke is opposite.
 * If primary is disabled, secondary uses retained +54 plus $100, not +48.
 * Angle advances only after an even-frame pulse. Allocation failure drops a
 * dot but still advances placement/count. Y >= $122 retires without score.
 */
MuzzleRadialBurstController_Update:
    tst.w  MuzzleRadialBurstController_LifecyclePhase(a5)
    bne.opt  MuzzleRadialBurstController_UpdateActiveBurst
    addq.w  #0x4, MuzzleRadialBurstController_LifecyclePhase(a5)
    move.w  #RecControl_RenderEnabled|RecControl_ApplyMotionY, recRenderState(a5)
    move.w  #0x402|VDP_TilePalette2, recTileAttributes(a5)
    move.w  #SingleSprite_Size16x16, recSingleSpriteSizeAndLink(a5)
    move.w  #SingleSprite_Center16x16, recSingleSpriteOffsets(a5)
    move.w  #0x64, recVitality(a5)
    move.b  #(1<<CollisionList2Bit), recCollisionMembership(a5)
    move.l  #RecBounds(-4, 4, -4, 4), recPrimaryBoundsLocalTop(a5)
    rts
MuzzleRadialBurstController_UpdateActiveBurst:
    tst.w  recVitality(a5)
    bpl.opt  MuzzleRadialBurstController_CheckHeightLimit
    move.l  #0x500, d0 /* 500 pts (BCD) */
    jsr  AwardScore.l
    move.w  #ObjectSelector_ScriptedRandomBurstEmitter, recType(a5)
    move.w  #0x0, MuzzleRadialBurstController_LifecyclePhase(a5)
    move.w  #RecControl_Hidden, recRenderState(a5)
    rts
MuzzleRadialBurstController_CheckHeightLimit:
    cmpi.w  #0x122, recScreenY(a5)
    bmi.opt  MuzzleRadialBurstController_EmitConfiguredSpokes
    move.w  #RecControl_Retire, recRenderState(a5)
    rts
MuzzleRadialBurstController_EmitConfiguredSpokes:
    btst  #SceneFrame_ParityBit, SceneFrameCounter_LowByte.w
    bne.w  MuzzleRadialBurstController_ReturnWithoutSpoke
    move.w  MuzzleRadial_PrimLastIdx(a5), MuzzleRadialBurstController_SpokeRemaining(a5)
    bmi.opt  MuzzleRadialBurstController_EmitSecondarySpoke
    move.w  MuzzleRadialBurstController_PatternAngle(a5), MuzzleRadialBurstController_SpokeAngle(a5)
    bsr.opt  MuzzleRadialBurstController_EmitSpoke
MuzzleRadialBurstController_EmitSecondarySpoke:
    move.w  MuzzleRadial_SecLastIdx(a5), MuzzleRadialBurstController_SpokeRemaining(a5)
    bmi.opt  MuzzleRadialBurstController_AdvancePatternAngle
    addi.w  #0x100, MuzzleRadialBurstController_SpokeAngle(a5)
    bsr.opt  MuzzleRadialBurstController_EmitSpoke
MuzzleRadialBurstController_AdvancePatternAngle:
    move.w  MuzzleRadialBurstController_PatternAngle(a5), d0
    add.w  MuzzleRadialBurstController_PatternAngleStep(a5), d0
    move.w  d0, MuzzleRadialBurstController_PatternAngle(a5)
    rts
MuzzleRadialBurstController_EmitSpoke:
    andi.w  #TrigWave_OffsetMask, MuzzleRadialBurstController_SpokeAngle(a5)
    movea.l  #SineTable, a3
    movea.l  #CosineTable, a4
    move.w  #ObjectSelector_MuzzleRadialProjectile, d1
    moveq  #1, d2
    moveq  #0, d6
    moveq  #0, d7
    move.w  recScreenX(a5), d6
    move.w  recScreenY(a5), d7
MuzzleRadialBurstController_EmitSpokeChild:
    swap  d6
    swap  d7
    move.w  MuzzleRadialBurstController_SpokeAngle(a5), d0
    move.w  (a3, d0.w), d5
    move.w  (a4, d0.w), d4
    ext.l  d5
    ext.l  d4
    asl.l  #0x6, d5
    asl.l  #0x6, d4
    add.l  d5, d7
    add.l  d4, d6
    swap  d6
    swap  d7
    moveq  #0, d4
    moveq  #0, d5
    bsr.w  MuzzleEscortController_SpawnWeaponRecord
    subq.w  #0x1, MuzzleRadialBurstController_SpokeRemaining(a5)
    bpl.opt  MuzzleRadialBurstController_EmitSpokeChild
MuzzleRadialBurstController_ReturnWithoutSpoke:
    rts

/*
 * @input A5.l $03BC trail dot; signed WORD lifetime +48, renderer-owned XY
 * @trash A0 A1 A2 D0 D1 D2
 * @preserve A3 A4 A5 A6 D3 D4 D5 D6 D7
 * @effect decrements lifetime; retirement, optional CE00 appearance and cue $C7
 * @note CCR is path-dependent; SP balances. Timer expiry wins over Y >= $120
 * and makes no body or sound. Otherwise below that Y the dot returns unchanged.
 * Its births install zero velocity and lifetime 1, giving two update calls.
 */
MuzzleRadialProjectile_Update:
    subq.w  #0x1, MuzzleRadialProjectile_Lifetime(a5)
    bpl.opt  MuzzleRadialProjectile_CheckTravelExpiry
    move.w  #RecControl_Retire, recRenderState(a5)
    rts
MuzzleRadialProjectile_CheckTravelExpiry:
    cmpi.w  #0x120, recScreenY(a5)
    bpl.opt  MuzzleProjectile_RetireAtBottom
    rts
/*
 * @input A5.l $03B8 moving shot; signed WORD lifetime +48, renderer-owned XY
 * @trash A0 A1 A2 D0 D1 D2
 * @preserve A3 A4 A5 A6 D3 D4 D5 D6 D7
 * @effect lifetime/retirement, single-sprite row, optional CE00 body and cue $C7
 * @note CCR is path-dependent; SP balances. Same expiry order as the trail dot;
 * below Y=$120 it reloads global-frame appearance, not lifetime animation.
 * Birth lifetime $C lasts thirteen calls; full velocities use Q14 <<6.
 */
MuzzleAnimatedProjectile_Update:
    subq.w  #0x1, MuzzleAnimatedProjectile_Lifetime(a5)
    bpl.opt  MuzzleAnimatedProjectile_CheckTravelExpiry
    move.w  #RecControl_Retire, recRenderState(a5)
    rts
MuzzleAnimatedProjectile_CheckTravelExpiry:
    cmpi.w  #0x120, recScreenY(a5)
    bmi.opt  MuzzleProjectile_LoadFrameParameters

/*
 * Retires the record and leaves a ScriptedAppearance body at the line $120,
 * launched along a random angle from the upper half of the circle.
 */
MuzzleProjectile_RetireAtBottom:
    move.w  #RecControl_Retire, recRenderState(a5)
    jsr  FindFreeRecord_CE00.l
    bne.opt  MuzzleProjectile_QueueBodySound
    move.w  #ObjectSelector_ScriptedAppearance, recType(a0)
    move.w  recScreenX(a5), recScreenX(a0)
    move.w  #0x120, recScreenY(a0)
    move.l  #AppearanceScript_ImpactFlashPal0Fast, AppearanceRecord_ScriptCursor(a0)
    movea.l  #SineTable, a1
    movea.l  #CosineTable, a2
    move.w  RandomState.w, d0
    andi.w  #0xfe, d0
    addi.w  #0x100, d0
    move.w  (a1, d0.w), d1
    move.w  (a2, d0.w), d2
    ext.l  d1
    ext.l  d2
    asl.l  #0x5, d1
    asl.l  #0x5, d2
    move.l  d1, recMotionY(a0)
    move.l  d2, recMotionX(a0)
MuzzleProjectile_QueueBodySound:
    move.b  #0xc7, d0
    jmp  SoundCommandQueue_Enqueue.l

/*
 * Reads tile attributes, single-sprite size/link and combined XY offsets
 * from the first four native frames of AppearanceScriptStep_MuzzleEscortWeaponFamily_01. Rows are
 * eight bytes (six-byte descriptor, skipped duration); (frame <<1)&$18 gives
 * four frames held for two scene ticks each, an eight-tick cycle. A1/D0 scratch.
 */
MuzzleProjectile_LoadFrameParameters:
    movea.l  #MuzzleProjectile_AnimationParameterRows, a1
    moveq  #0, d0
    move.w  SceneFrameCounter.w, d0
    asl.w  #0x1, d0
    andi.w  #0x18, d0
    adda.l  d0, a1
    move.w  (a1)+, recTileAttributes(a5)
    move.w  (a1)+, recSingleSpriteSizeAndLink(a5)
    move.w  (a1)+, recSingleSpriteOffsets(a5)
    rts
