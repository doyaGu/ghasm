/* MODULE OWNERSHIP */
/* @module final_stage_duck_battalion $05188E $052FFE */
/* @region m68k_code duck_battalion_controller_update $05188E $051926 */
/* @region pointer_table duck_battalion_controller_lifecycle_phase_table $051926 $0519C6 */
/* @region m68k_code duck_battalion_controller_lifecycle $0519C6 $0528A4 */
/* @region structured_data duck_battalion_pattern_wait_by_difficulty $0528A4 $0528AC */
/* @region m68k_code duck_battalion_pattern_and_spawn_helpers $0528AC $052B06 */
/* @region structured_data duck_battalion_projectile_launch_profiles $052B06 $052B2E */
/* @region m68k_code duck_battalion_detached_body_update $052B2E $052CB0 */
/* @region pointer_table duck_battalion_detached_body_lifecycle_phase_table $052CB0 $052CE0 */
/* @region m68k_code duck_battalion_detached_body_lifecycle_and_handoff $052CE0 $052FFE */
/* @external AppearanceScript_BurstPal0 $05639C */
/* @external AppearanceScript_SmokePuffPal3Short $0564FC */
/* @external AppearanceScript_ImpactFlashPal0Fast $0565F6 */
/* @external AwardScore $0035D6 */
/* @external CosineTable $0297FC */
/* @external DeltaToNearerPlayer $029F7A */
/* @external FindFreeRecord_D400 $055FC0 */
/* @external MoveRecordsWithLeader $043906 */
/* @external SharedCombat_LoadVisibilityDuration $03146E */
/* @external SmashDaisaku_PostUpdate $030CF4 */
/* @external SmashDaisaku_UpdateFacingFromTarget $030962 */
/* @external DuckBattalion_FormationPairFrame $0E2A52 */
/* @external DuckBattalion_FormationPairDescendingFrame $0E2A3E */
/* @external DuckBattalion_MainBodyFrame $0E2838 */
/* @external DuckBattalion_MainBodyAlternateFrame $0E281C */
/* @external SharedCommandCompanionDuckBattalion_LaunchFrame $0E2846 */
/* @external DuckBattalion_MainBodyOrbitAlternateFrame $0E282A */
/* @external DuckBattalion_LinkedBodyFrame $0E286E */
/* @external DuckBattalion_LinkedBodyAlternateFrame $0E285A */
/* @external DuckBattalion_LinkedBodyBounceFrame $0E2888 */
/* @external DuckBattalion_LinkedBodySettledBounceFrame $0E28A8 */
/* @external DuckBattalion_LinkedBodyDescentFrame $0E28E8 */
/* @external DuckBattalion_LinkedBodySettledFrame $0E28C8 */
/* @external DuckBattalion_LinkedBodyDefeatFrame $0E29B6 */
/* @external DuckBattalion_LinkedBodyDefeatTransitionFrame $0E2910 */
/* @external DuckBattalion_EscortLeaderFrame $0E29F6 */
/* @external DuckBattalion_EscortFollowerFrame $0E2A16 */
/* @external DuckBattalionDetachedBody_ImpactFrame $0E2990 */
/* @external DuckBattalionDetachedBody_FireAttackFrame $0E29D6 */
/* @external DuckBattalionDetachedBody_AirborneDescentAnimation $0E2900 */
/* @external RequestSoundCAEveryEighthFrame $02A262 */
/* @external SineTable $02977C */
/* @external SoundCommandQueue_Enqueue $003196 */
/* @external FinalStageSceneRecords_ApplyVariantC $050136 */
/* END MODULE OWNERSHIP */
/*
 * Final Stage's Duck Battalion: CB60 controller, eighteen fixed parts,
 * four projectile launch profiles and a detached-body combat lifecycle.
 * Defeat reuses D0A0 in place; the command scene resumes after its retirement.
 * Shared graphics and appearances retain their owning interfaces. Births
 * are partial, and the scheduler supplies selector D0 to launch phase $40.
 */

    .section .rom.final_stage_duck_battalion,"ax",@progbits

    .global DuckBattalionController_Update
    .global DuckBattalionProjectile_Update
    .global DuckBattalionDetachedBody_Update

    .extern AppearanceScript_BurstPal0
    .extern AppearanceScript_SmokePuffPal3Short
    .extern AppearanceScript_ImpactFlashPal0Fast
    .extern AwardScore
    .extern CosineTable
    .extern DeltaToNearerPlayer
    .extern FindFreeRecord_D400
    .extern MoveRecordsWithLeader
    .extern SharedCombat_LoadVisibilityDuration
    .extern SmashDaisaku_PostUpdate
    .extern SmashDaisaku_UpdateFacingFromTarget
    .extern DuckBattalion_FormationPairFrame
    .extern DuckBattalion_FormationPairDescendingFrame
    .extern DuckBattalion_MainBodyFrame
    .extern DuckBattalion_MainBodyAlternateFrame
    .extern SharedCommandCompanionDuckBattalion_LaunchFrame
    .extern DuckBattalion_MainBodyOrbitAlternateFrame
    .extern DuckBattalion_LinkedBodyFrame
    .extern DuckBattalion_LinkedBodyAlternateFrame
    .extern DuckBattalion_LinkedBodyBounceFrame
    .extern DuckBattalion_LinkedBodySettledBounceFrame
    .extern DuckBattalion_LinkedBodyDescentFrame
    .extern DuckBattalion_LinkedBodySettledFrame
    .extern DuckBattalion_LinkedBodyDefeatFrame
    .extern DuckBattalion_LinkedBodyDefeatTransitionFrame
    .extern DuckBattalion_EscortLeaderFrame
    .extern DuckBattalion_EscortFollowerFrame
    .extern DuckBattalionDetachedBody_ImpactFrame
    .extern DuckBattalionDetachedBody_FireAttackFrame
    .extern DuckBattalionDetachedBody_AirborneDescentAnimation
    .extern RequestSoundCAEveryEighthFrame
    .extern SineTable
    .extern SoundCommandQueue_Enqueue
    .extern FinalStageSceneRecords_ApplyVariantC

    .include "../../gnu/shared_routines.inc"
    .include "../../gnu/game_ram.inc"
    .include "../../gnu/objects/record_fields.inc"
    .include "../../gnu/objects/selectors.inc"
    .include "../../gnu/objects/paired_radial_emitter_fields.inc"
#include "../../gnu/objects/render_fields.inc"
#include "../../gnu/objects/collision_fields.inc"
    .include "../../gnu/objects/appearance_record_fields.inc"
    .include "../../gnu/hardware/vdp.inc"
    .include "../../gnu/banner_modes.inc"
    .include "../../gnu/trig_wave.inc"
    /* CB60 and eighteen fixed parts, through D220; no allocator owns this chain. */
    .equ DuckBattalionController_RootRecord, FixedRecordC9E0+4*ObjectRecordSize
    .equ DuckBattalionController_FormationRecordA, DuckBattalionController_RootRecord+ObjectRecordSize
    .equ DuckBattalionController_FormationRecordB, DuckBattalionController_RootRecord+2*ObjectRecordSize
    .equ DuckBattalionController_RayABaseRecord, DuckBattalionController_RootRecord+3*ObjectRecordSize
    .equ DuckBattalionController_RayAEndRecord, DuckBattalionController_RootRecord+7*ObjectRecordSize
    .equ DuckBattalionController_RayBBaseRecord, DuckBattalionController_RootRecord+8*ObjectRecordSize
    .equ DuckBattalionController_RayBEndRecord, DuckBattalionController_RootRecord+12*ObjectRecordSize
    .equ DuckBattalionController_MainBodyRecord, DuckBattalionController_RootRecord+13*ObjectRecordSize
    .equ DuckBattalionController_LinkedBodyRecord, DuckBattalionController_RootRecord+14*ObjectRecordSize
    .equ DuckBattalionController_RayBFootA, DuckBattalionController_RootRecord+15*ObjectRecordSize
    .equ DuckBattalionController_RayBFootB, DuckBattalionController_RootRecord+16*ObjectRecordSize
    .equ DuckBattalionController_RayAFootA, DuckBattalionController_RootRecord+17*ObjectRecordSize
    .equ DuckBattalionController_RayAFootB, DuckBattalionController_RootRecord+18*ObjectRecordSize
    .equ DuckBattalionDetachedBody_BurstSetupRecord, ObjectPoolDE80Start+3*ObjectRecordSize
    .equ DuckCtrl_FormA_MapFrame, DuckBattalionController_FormationRecordA+recMappingFrame
    .equ DuckCtrl_FormB_MapFrame, DuckBattalionController_FormationRecordB+recMappingFrame
    .equ DuckCtrl_FormA_RenderState, DuckBattalionController_FormationRecordA+recRenderState
    .equ DuckCtrl_FormA_MotionX, DuckBattalionController_FormationRecordA+recMotionX
    .equ DuckCtrl_FormA_MotionY, DuckBattalionController_FormationRecordA+recMotionY
    .equ DuckCtrl_FormA_ScreenX, DuckBattalionController_FormationRecordA+recScreenX
    .equ DuckCtrl_FormA_ScreenY, DuckBattalionController_FormationRecordA+recScreenY
    .equ DuckCtrl_FormA_Priority, DuckBattalionController_FormationRecordA+recRenderPriorityBucket
    .equ DuckBattalionController_MainBody_RenderState, DuckBattalionController_MainBodyRecord+recRenderState
    .equ DuckCtrl_Main_MapFrame, DuckBattalionController_MainBodyRecord+recMappingFrame
    .equ DuckBattalionController_MainBody_MotionX, DuckBattalionController_MainBodyRecord+recMotionX
    .equ DuckBattalionController_MainBody_MotionY, DuckBattalionController_MainBodyRecord+recMotionY
    .equ DuckBattalionController_MainBody_ScreenX, DuckBattalionController_MainBodyRecord+recScreenX
    .equ DuckBattalionController_MainBody_ScreenY, DuckBattalionController_MainBodyRecord+recScreenY
    .equ DuckCtrl_Main_Priority, DuckBattalionController_MainBodyRecord+recRenderPriorityBucket
    .equ DuckCtrl_Linked_RenderState, DuckBattalionController_LinkedBodyRecord+recRenderState
    .equ DuckCtrl_Linked_TileAttr, DuckBattalionController_LinkedBodyRecord+recTileAttributes
    .equ DuckCtrl_Linked_MapFrame, DuckBattalionController_LinkedBodyRecord+recMappingFrame
    .equ DuckBattalionController_LinkedBody_MotionX, DuckBattalionController_LinkedBodyRecord+recMotionX
    .equ DuckBattalionController_LinkedBody_MotionY, DuckBattalionController_LinkedBodyRecord+recMotionY
    .equ DuckBattalionController_LinkedBody_ScreenX, DuckBattalionController_LinkedBodyRecord+recScreenX
    .equ DuckBattalionController_LinkedBody_ScreenY, DuckBattalionController_LinkedBodyRecord+recScreenY
    .equ DuckCtrl_Linked_Priority, DuckBattalionController_LinkedBodyRecord+recRenderPriorityBucket
    .equ DuckBattalionController_LimbChildRecord, DuckBattalionController_LinkedBodyRecord
    .equ DuckBattalionController_LimbChild_Selector, DuckBattalionController_LimbChildRecord+recType
    .equ DuckBattalionController_LimbChild_Vitality, DuckBattalionController_LimbChildRecord+recVitality
    .equ DuckBattalionController_RecordFlags, 0x07
    .equ DuckCtrl_NoBodyRefreshBit, 0 /* skip the living-body mapping refresh */
    .equ DuckCtrl_AwardLatchedBit, 1 /* the one-shot defeat award has already run, or combat has not opened */
    .equ DuckCtrl_Flags_Clear, 0
    .equ DuckCtrl_Boundary_Now, 0
    .equ DuckCtrl_Boundary_Delayed, 2
    .equ DuckCtrl_WaitAltAngleBit, 1
    .equ DuckCtrl_OrbitAltFrameBit, 6
    .equ DuckBattalionController_MainBodyBounceBudget, 0x48
    .equ DuckBattalionController_PairOffsetX, 0x4A
    .equ DuckBattalionController_PairOffsetY, 0x4E
    .equ DuckBattalionController_PatternBoundaryMode, 0x5C /* WORD 0/2, not a countdown */
    .equ DuckBattalionController_DefeatPhaseTimer, 0x5C /* WORD after defeat */
    .equ DuckBattalionController_LifecyclePhase, recState
    .equ DuckCtrl_Phase_RotRight, 0x18
    .equ DuckCtrl_Phase_RotRightPost, 0x54
    .equ DuckCtrl_Phase_SelRight, 0x1C
    .equ DuckCtrl_Phase_SelRightAlt, 0x20
    .equ DuckCtrl_Phase_RotLeft, 0x24
    .equ DuckCtrl_Phase_SelLeft, 0x28
    .equ DuckCtrl_Phase_SelLeftAlt, 0x2C
    .equ DuckCtrl_Phase_ConvRight, 0x30
    .equ DuckCtrl_Phase_ConvLeft, 0x34
    .equ DuckCtrl_Phase_EvalNext, 0x38
    .equ DuckCtrl_Phase_RetLaunch, 0x3C
    .equ DuckCtrl_Phase_LaunchForm, 0x40
    .equ DuckCtrl_Phase_PrepRaised, 0x60
    .equ DuckCtrl_Phase_LowerRaised, 0x64
    .equ DuckCtrl_Phase_AnimLimbs, 0x74
    .equ DuckBattalionController_PatternWaitCountdown, 0x52 /* signed WORD */
    .equ DuckBattalionController_RootBounceBudget, 0x52 /* WORD, three floor contacts */
    .equ DuckBattalionController_LimbConversionCursor, 0x52 /* short record cursor after defeat */
    .equ DuckBattalionController_RayAngleA, 0x54
    .equ DuckBattalionController_RayAngleALowByte, 0x55
    .equ DuckBattalionController_RaySpacingA, 0x56
    .equ DuckBattalionController_RayAngleB, 0x58
    .equ DuckBattalionController_RaySpacingB, 0x5A
    .equ DuckBattalionController_FormationAnchorRecord, 0x50
    .equ DuckBattalionController_CollisionCooldown, 0x5E
    .equ DuckBattalionController_PatternWaitLowByte, 0x53
    .equ DuckBattalionController_FollowerOffsetX, 0x48
    .equ DuckBattalionController_FollowerOffsetY, 0x4C
    .equ DuckBattalionProjectile_LifecyclePhase, recState
    .equ DuckBattalionProjectile_ActivationCountdown, 0x4A
    .equ DuckBattalionProjectile_LaunchProfileOffset, 0x48 /* signed WORD byte offset */
    .equ DuckBattalionDetachedBody_LifecyclePhase, recState
    /* DuckBattalionDetachedBody_LifecyclePhaseTable entries, by handler. */
    .equ DuckBody_Phase_Init, 0x00
    .equ DuckBody_Phase_ChooseAct, 0x04
    .equ DuckBattalionDetachedBody_Phase_HoldInAir, 0x08
    .equ DuckBody_Phase_DescDebris, 0x0C
    .equ DuckBody_Phase_PostAtkWait, 0x10
    .equ DuckBody_Phase_LandReturn, 0x14
    .equ DuckBody_Phase_WaitHit, 0x18
    .equ DuckBody_Phase_BounceHit, 0x1C
    .equ DuckBattalionDetachedBody_Phase_LandAndReset, 0x20
    .equ DuckBody_Phase_FireSpawn, 0x24
    .equ DuckBattalionDetachedBody_Phase_AimAndSpawn, 0x28
    .equ DuckBattalionDetachedBody_Phase_SpawnDebris, 0x2C
    .equ DuckCtrl_LimbChild_Phase, DuckBattalionController_LimbChildRecord+DuckBattalionDetachedBody_LifecyclePhase
    .equ DuckBattalionDetachedBody_PhaseTimer, 0x48
    .equ DuckBattalionDetachedBody_IntroDecisionTimer, DuckBattalionDetachedBody_PhaseTimer
    .equ DuckBattalionDetachedBody_AirborneHoldTimer, DuckBattalionDetachedBody_PhaseTimer
    .equ DuckBattalionDetachedBody_DescentDebrisTimer, DuckBattalionDetachedBody_PhaseTimer
    .equ DuckBody_LandRecovTimer, DuckBattalionDetachedBody_PhaseTimer
    .equ DuckBody_AtkRecovTimer, DuckBattalionDetachedBody_PhaseTimer
    .equ DuckBattalionDetachedBody_DefeatRiseTimer, DuckBattalionDetachedBody_PhaseTimer
    .equ DuckBody_AtkDelaySeed, DuckBattalionDetachedBody_PhaseTimer
    .equ DuckBody_HitRespTimer, DuckBattalionDetachedBody_PhaseTimer
    .equ DuckBattalionDetachedBody_BounceDamageTimer, DuckBattalionDetachedBody_PhaseTimer
    .equ DuckBattalionDetachedBody_AimBurstTimer, DuckBattalionDetachedBody_PhaseTimer
    .equ DuckBattalionDetachedBody_TargetGroundY, 0x4A
    .equ DuckBattalionDetachedBody_RecordFlags, 0x07
    .equ DuckBattalionDetachedBody_Flags_ReactingBit, 0 /* a contact reaction is running; new damage is ignored */
    .equ DuckBody_BounceDamagedBit, 1 /* set once the bounce damage has landed */
    .equ DuckBody_Flags_Clear, 0
    .equ DuckBody_Flags_BounceDmg, 1<<DuckBody_BounceDamagedBit
    .equ DuckBattalionDetachedBody_ActionTimer, 0x5C
    .equ DuckBattalionDetachedBody_ContactReactionCounter, DuckBattalionDetachedBody_ActionTimer
    .equ DuckBattalionDetachedBody_VisibilityCountdown, 0x5A

/* @input A5.l CB60 controller; phase $00..$9C step 4, reserved parts CBC0..D220
 * @input D0.w scheduler selector $039C on launch phase $40; other phases do not require it
 * @input DifficultySetting WORD offset 0/2/4/6; private fields not reset by producer
 * @trash A0 A1 A2 D0 D1 D2 D3 D4 D5 D6 D7
 * @preserve A3 A4 A5 A6
 * @effect fixed formation, D400 projectiles/appearances, collision, banner, shake/sound
 * @effect defeat awards packed BCD 39025 once, converts fourteen parts to $0054
 * @note RNG read only; child D0A0 retirement owns scene return, not stage clear
 * @note no hardware/DMA submission; SP balanced, no public CCR result
 */
DuckBattalionController_Update:
    tst.w  recVitality(a5)
    bpl.opt  DuckBattalionController_RunPhaseAndCollisionUpdate
    btst  #DuckCtrl_AwardLatchedBit, DuckBattalionController_RecordFlags(a5)
    bne.opt  DuckBattalionController_RunPhaseAndCollisionUpdate
    move.w  #DuckCtrl_Phase_AnimLimbs, DuckBattalionController_LifecyclePhase(a5)
    move.l  #0x39025, d0 /* 39,025 pts (BCD) */
    jsr  AwardScore.l
    bset  #DuckCtrl_AwardLatchedBit, DuckBattalionController_RecordFlags(a5)
    bset  #DuckCtrl_NoBodyRefreshBit, DuckBattalionController_RecordFlags(a5)
    clr.w  recVitality(a5)
    clr.b  recCollisionMembership(a5)
    clr.l  recMotionX(a5)
    clr.l  recMotionY(a5)
    move.w  #DuckBattalionController_RayAFootB, DuckBattalionController_LimbConversionCursor(a5)
    move.w  #0xffff, DuckBattalionController_DefeatPhaseTimer(a5)
DuckBattalionController_RunPhaseAndCollisionUpdate:
    bsr.opt  DuckBattalionController_Dispatch
    btst  #DuckCtrl_NoBodyRefreshBit, DuckBattalionController_RecordFlags(a5)
    bne.opt  DuckBattalionController_ReturnAfterControllerUpdate
    tst.w  DuckBattalionController_CollisionCooldown(a5)
    bmi.opt  DuckBattalionController_CheckContactMappingRefresh
    subq.w  #0x1, DuckBattalionController_CollisionCooldown(a5)
DuckBattalionController_RefreshBodyMappings:
    move.l  #DuckBattalion_MainBodyFrame, DuckCtrl_Main_MapFrame.w
    move.l  #DuckBattalion_LinkedBodyFrame, DuckCtrl_Linked_MapFrame.w
    rts
DuckBattalionController_CheckContactMappingRefresh:
    btst  #CollisionStatus_Damage2SubjectBit, recCollisionStatus(a5)
    beq.opt  DuckBattalionController_ReturnAfterControllerUpdate
    move.w  #0x3, DuckBattalionController_CollisionCooldown(a5)
    bra.opt  DuckBattalionController_RefreshBodyMappings
DuckBattalionController_ReturnAfterControllerUpdate:
    rts
DuckBattalionController_Dispatch:
    movea.w  DuckBattalionController_LifecyclePhase(a5), a0
    movea.l  DuckBattalionController_LifecyclePhaseTable(pc, a0.w), a0
    jmp  (a0)

DuckBattalionController_LifecyclePhaseTable:
    .4byte  DuckBattalionController_InitializeFormation /* Phase_InitializeFormation ($00) */
    .4byte  DuckBattalionController_DescendWithFormation /* Phase_DescendWithFormation ($04) */
    .4byte  DuckBattalionController_SweepOrbitInward /* Phase_SweepOrbitInward ($08) */
    .4byte  DuckBattalionController_ExpandOrbitPhase /* Phase_ExpandOrbitPhase ($0C) */
    .4byte  DuckBattalionController_ExpandOrbitOutward /* Phase_ExpandOrbitOutward ($10) */
    .4byte  DuckBattalionController_EnterCombat /* Phase_EnterCombat ($14) */
    .4byte  DuckBattalionController_RotateToRightPattern /* Phase_RotateToRightPattern ($18) */
    .4byte  DuckBattalionController_SelectRightPattern /* Phase_SelectRightPattern ($1C) */
    .4byte  DuckBattalionController_SelectRightPatternAlternate /* Phase_SelectRightPatternAlternate ($20) */
    .4byte  DuckBattalionController_RotateToLeftPattern /* Phase_RotateToLeftPattern ($24) */
    .4byte  DuckBattalionController_SelectLeftPattern /* Phase_SelectLeftPattern ($28) */
    .4byte  DuckBattalionController_SelectLeftPatternAlternate /* Phase_SelectLeftPatternAlternate ($2C) */
    .4byte  DuckBattalionController_ConvergeFromRight /* Phase_ConvergeFromRight ($30) */
    .4byte  DuckBattalionController_ConvergeFromLeft /* Phase_ConvergeFromLeft ($34) */
    .4byte  DuckBattalionController_EvaluateNextPattern /* Phase_EvaluateNextPattern ($38) */
    .4byte  DuckBattalionController_ReturnToLaunchAngle /* Phase_ReturnToLaunchAngle ($3C) */
    .4byte  DuckBattalionController_LaunchFormation /* Phase_LaunchFormation ($40) */
    .4byte  DuckBattalionController_DescendWithHorizontalPair /* Phase_DescendWithHorizontalPair ($44) */
    .4byte  DuckBattalionController_RotateToUpperExit /* Phase_RotateToUpperExit ($48) */
    .4byte  DuckBattalionController_WaitForExitPath /* Phase_WaitForExitPath ($4C) */
    .4byte  DuckBattalionController_ReturnToCombatPattern /* Phase_ReturnToCombatPattern ($50) */
    .4byte  DuckBattalionController_RotateToRightPattern /* Phase_RotateToRightPatternAfterCombat ($54, shared) */
    .4byte  DuckBattalionController_RetractOrbit /* Phase_RetractOrbit ($58) */
    .4byte  DuckBattalionController_SelectOrbitExit /* Phase_SelectOrbitExit ($5C) */
    .4byte  DuckBattalionController_PrepareRaisedPair /* Phase_PrepareRaisedPair ($60) */
    .4byte  DuckBattalionController_LowerRaisedPair /* Phase_LowerRaisedPair ($64) */
    .4byte  DuckBattalionController_WaitAfterLowering /* Phase_WaitAfterLowering ($68) */
    .4byte  DuckBattalionController_RaiseFollowerPair /* Phase_RaiseFollowerPair ($6C) */
    .4byte  DuckBattalionController_SweepRaisedPair /* Phase_SweepRaisedPair ($70) */
    .4byte  DuckBattalionController_AnimateLimbMappings /* Phase_AnimateLimbMappings ($74) */
    .4byte  DuckBattalionController_LaunchMainBody /* Phase_LaunchMainBody ($78) */
    .4byte  DuckBattalionController_BounceAndSpawn /* Phase_BounceAndSpawn ($7C) */
    .4byte  DuckBattalionController_ProcessBounceMotion /* Phase_ProcessBounceMotion ($80) */
    .4byte  DuckBattalionController_HoldAfterBounce /* Phase_HoldAfterBounce ($84) */
    .4byte  DuckBattalionController_DescendLinkedBody /* Phase_DescendLinkedBody ($88) */
    .4byte  DuckBattalionController_SettleLinkedBody /* Phase_SettleLinkedBody ($8C) */
    .4byte  DuckBattalionController_AnimateLinkedBody /* Phase_AnimateLinkedBody ($90) */
    .4byte  DuckBattalionController_ContinueLinkedBodyMotion /* Phase_ContinueLinkedBodyMotion ($94) */
    .4byte  DuckBattalionController_ConvertLinkedBodyToCombatant /* Phase_SpawnChildBody ($98) */
    .4byte  DuckBattalionController_WaitForChildCompletion /* Phase_WaitForChildCompletion ($9C) */

/*
 * The phase-specific views are deliberate: +$52 is a countdown while the
 * formation is being steered, a three-contact budget while the root bounces,
 * and a short record cursor during conversion. +$5C is a boundary-mode WORD
 * before defeat and the defeat timer afterwards. The +$50 anchor is the record
 * consumed by MoveRecordsWithLeader, not an object link in the
 * common record header.
 */

DuckBattalionController_InitializeFormation:
    tst.w  BannerMode.w
    bne.opt  DuckBattalionController_ReturnAfterPhaseCheck
    addq.w  #0x4, DuckBattalionController_LifecyclePhase(a5)
    move.b  #1<<DuckCtrl_NoBodyRefreshBit|1<<DuckCtrl_AwardLatchedBit, DuckBattalionController_RecordFlags(a5)
    moveq  #0, d0
    move.l  d0, DuckBattalionController_MainBodyBounceBudget(a5)
    move.l  d0, DuckBattalionController_FollowerOffsetY(a5)
    move.w  #0x80, DuckBattalionController_RayAngleA(a5)
    move.w  #0x18, DuckBattalionController_RaySpacingA(a5)
    move.w  #0x80, DuckBattalionController_RayAngleB(a5)
    move.w  #0x18, DuckBattalionController_RaySpacingB(a5)
    move.b  #SolidFace_AllFacesFullResponse, recSolidSideMask(a5)
    move.l  #RecBounds(-21, 8, -32, 32), recSecondaryBoundsLocalTop(a5)
    move.l  #RecBounds(-21, 8, -32, 32), recPrimaryBoundsLocalTop(a5)
    bsr.w  DuckBattalionController_BuildEscortRecords
    move.w  #ObjectSelector_DuckBattalion, recType(a5)
    move.w  #RecControl_RenderMovingPacked, recRenderState(a5)
    move.b  #(1<<CollisionList2Bit|1<<CollisionList5Bit), recCollisionMembership(a5)
    move.w  a5, DuckBattalionController_FormationAnchorRecord(a5)
    move.l  #0x0, recMotionX(a5)
    move.l  #0x0, recMotionY(a5)
    move.w  #0x170, recScreenX(a5)
    move.w  #0x60, recScreenY(a5)
DuckBattalionController_ReturnAfterPhaseCheck:
    rts
DuckBattalionController_DescendWithFormation:
    move.w  DuckBattalionController_RayAngleA(a5), d0
    subq.w  #0x2, d0
    andi.w  #TrigWave_OffsetMask, d0
    move.w  d0, DuckBattalionController_RayAngleA(a5)
    move.w  d0, DuckBattalionController_RayAngleB(a5)
    addi.l  #0x6000, recMotionY(a5)
    cmpi.w  #0x11a, (DuckBattalionController_RayAEndRecord+recScreenY).w
    bmi.opt  DuckBattalionController_UpdateFormationAndPresentation
    addq.w  #0x4, DuckBattalionController_LifecyclePhase(a5)
    move.l  #0x0, recMotionX(a5)
    move.l  #0x0, recMotionY(a5)
    move.w  #DuckBattalionController_RayAEndRecord, DuckBattalionController_FormationAnchorRecord(a5)
    move.w  #0x11a, (DuckBattalionController_RayAEndRecord+recScreenY).w
DuckBattalionController_EmitFormationImpactFeedback:
    move.b  #0xa6, d0
    jsr  SoundCommandQueue_Enqueue.l
    move.w  #0x8, ScreenShakeXCountdown.w
DuckBattalionController_UpdateFormationAndPresentation:
    bsr.w  DuckBattalionController_UpdateFollowerOffsets
    move.w  #0xe, d7
    jsr  MoveRecordsWithLeader.l
    bsr.w  DuckBattalionController_AlignFollowerPairs
    bra.w  DuckBattalionController_WriteBodyMappingsByOrbitPhase
DuckBattalionController_SweepOrbitInward:
    move.w  #0xc, ScreenShakeXCountdown.w
    tst.w  DuckBattalionController_RaySpacingA(a5)
    beq.opt  DuckBattalionController_ContinueInwardOrbitRotation
    subq.w  #0x1, DuckBattalionController_RaySpacingA(a5)
    move.w  DuckBattalionController_RaySpacingA(a5), DuckBattalionController_RaySpacingB(a5)
DuckBattalionController_ContinueInwardOrbitRotation:
    move.w  DuckBattalionController_RayAngleA(a5), d0
    subq.w  #0x4, d0
    andi.w  #TrigWave_Mask4, d0
    move.w  d0, DuckBattalionController_RayAngleA(a5)
    move.w  d0, DuckBattalionController_RayAngleB(a5)
    cmpi.w  #0x1c0, d0
    bne.opt  DuckBattalionController_UpdateFormationAndPresentation
    addq.w  #0x8, DuckBattalionController_LifecyclePhase(a5)
    move.w  #0x10, DuckBattalionController_PatternWaitCountdown(a5)
    bra.opt  DuckBattalionController_UpdateFormationAndPresentation
DuckBattalionController_ExpandOrbitPhase:
    addq.w  #0x1, DuckBattalionController_RaySpacingA(a5)
    move.w  DuckBattalionController_RaySpacingA(a5), DuckBattalionController_RaySpacingB(a5)
    move.w  #0x8, ScreenShakeXCountdown.w
    subq.w  #0x1, DuckBattalionController_PatternWaitCountdown(a5)
    bpl.opt  DuckBattalionController_UpdateFormationAndPresentation
    addq.w  #0x4, DuckBattalionController_LifecyclePhase(a5)
    rts
DuckBattalionController_ExpandOrbitOutward:
    cmpi.w  #0x18, DuckBattalionController_RaySpacingA(a5)
    bpl.opt  DuckBattalionController_ContinueOutwardOrbitRotation
    addq.w  #0x1, DuckBattalionController_RaySpacingA(a5)
    move.w  DuckBattalionController_RaySpacingA(a5), DuckBattalionController_RaySpacingB(a5)
DuckBattalionController_ContinueOutwardOrbitRotation:
    move.w  #0x2, ScreenShakeXCountdown.w
    move.w  DuckBattalionController_RayAngleA(a5), d0
    addq.w  #0x2, d0
    andi.w  #TrigWave_OffsetMask, d0
    move.w  d0, DuckBattalionController_RayAngleA(a5)
    move.w  d0, DuckBattalionController_RayAngleB(a5)
    cmpi.w  #0x50, d0
    bne.w  DuckBattalionController_UpdateFormationAndPresentation
    addq.w  #0x4, DuckBattalionController_LifecyclePhase(a5)
    move.w  #0x80, DuckBattalionController_PatternWaitCountdown(a5)
    bra.w  DuckBattalionController_UpdateFormationAndPresentation
DuckBattalionController_EnterCombat:
    subq.w  #0x1, DuckBattalionController_PatternWaitCountdown(a5)
    bpl.w  DuckBattalionController_UpdateFormationAndPresentation
    move.w  #DuckCtrl_Phase_EvalNext, DuckBattalionController_LifecyclePhase(a5)
    move.w  #0x40, DuckBattalionController_PatternWaitCountdown(a5)
    move.b  #DuckCtrl_Flags_Clear, DuckBattalionController_RecordFlags(a5)
    move.w  #0xb5d, recVitality(a5)
    move.w  #BannerMode_BossBarBegin, BannerMode.w
    move.w  a5, BannerBossRecord.w
    bra.w  DuckBattalionController_UpdateFormationAndPresentation
DuckBattalionController_RotateToRightPattern:
    move.w  #DuckBattalionController_RayAEndRecord, DuckBattalionController_FormationAnchorRecord(a5)
    moveq  #0, d0
    cmpi.w  #0x0, DuckBattalionController_RayAngleA(a5)
    bne.opt  DuckBattalionController_RightPatternLeaderAdvance
    bset  #0x0, d0
    bra.opt  DuckBattalionController_RightPatternFollowerCheck
DuckBattalionController_RightPatternLeaderAdvance:
    subq.w  #0x4, DuckBattalionController_RayAngleA(a5)
    andi.w  #TrigWave_Mask4, DuckBattalionController_RayAngleA(a5)
DuckBattalionController_RightPatternFollowerCheck:
    cmpi.w  #0x100, DuckBattalionController_RayAngleB(a5)
    bne.opt  DuckBattalionController_RightPatternFollowerAdvance
    bset  #0x1, d0
    bra.opt  DuckBattalionController_RightPatternPairCheck
DuckBattalionController_RightPatternFollowerAdvance:
    subi.w  #0x10, DuckBattalionController_RayAngleB(a5)
    andi.w  #TrigWave_Mask16, DuckBattalionController_RayAngleB(a5)
DuckBattalionController_RightPatternPairCheck:
    cmpi.w  #0x3, d0
    bne.w  DuckBattalionController_UpdateFormationAndPresentation
    addq.w  #0x4, DuckBattalionController_LifecyclePhase(a5)
    move.w  #DuckBattalionController_RayBEndRecord, DuckBattalionController_FormationAnchorRecord(a5)
    move.w  #0x11a, (DuckBattalionController_RayBEndRecord+recScreenY).w
    bra.w  DuckBattalionController_EmitFormationImpactFeedback
DuckBattalionController_SelectRightPattern:
    move.w  #DuckBattalionController_RayBEndRecord, DuckBattalionController_FormationAnchorRecord(a5)
    subq.w  #0x8, DuckBattalionController_RayAngleA(a5)
    andi.w  #TrigWave_Mask8, DuckBattalionController_RayAngleA(a5)
    subq.w  #0x8, DuckBattalionController_RayAngleB(a5)
    andi.w  #TrigWave_Mask8, DuckBattalionController_RayAngleB(a5)
    bne.w  DuckBattalionController_UpdateFormationAndPresentation
    bsr.w  DuckBattalionController_RollWhenPlayerRight
    bne.opt  DuckBattalionController_RightPatternAlternateSelect
    move.w  #DuckCtrl_Phase_SelLeftAlt, DuckBattalionController_LifecyclePhase(a5)
    bra.w  DuckBattalionController_EmitFormationImpactFeedback
DuckBattalionController_RightPatternAlternateSelect:
    addq.w  #0x4, DuckBattalionController_LifecyclePhase(a5)
    move.w  #DuckBattalionController_RayAEndRecord, DuckBattalionController_FormationAnchorRecord(a5)
    move.w  #0x11a, (DuckBattalionController_RayAEndRecord+recScreenY).w
    bra.w  DuckBattalionController_EmitFormationImpactFeedback
DuckBattalionController_SelectRightPatternAlternate:
    move.w  #DuckBattalionController_RayAEndRecord, DuckBattalionController_FormationAnchorRecord(a5)
    subq.w  #0x8, DuckBattalionController_RayAngleB(a5)
    andi.w  #TrigWave_Mask8, DuckBattalionController_RayAngleB(a5)
    subq.w  #0x8, DuckBattalionController_RayAngleA(a5)
    andi.w  #TrigWave_Mask8, DuckBattalionController_RayAngleA(a5)
    bne.w  DuckBattalionController_UpdateFormationAndPresentation
    bsr.w  DuckBattalionController_RollWhenPlayerRight
    bne.w  DuckBattalionController_SelectRightPatternContinuation
    move.w  #DuckCtrl_Phase_SelLeft, DuckBattalionController_LifecyclePhase(a5)
    bra.w  DuckBattalionController_EmitFormationImpactFeedback
DuckBattalionController_RotateToLeftPattern:
    move.w  #DuckBattalionController_RayBEndRecord, DuckBattalionController_FormationAnchorRecord(a5)
    moveq  #0, d0
    cmpi.w  #0x0, DuckBattalionController_RayAngleA(a5)
    bne.opt  DuckBattalionController_LeftPatternLeaderAdvance
    bset  #0x0, d0
    bra.opt  DuckBattalionController_LeftPatternFollowerCheck
DuckBattalionController_LeftPatternLeaderAdvance:
    addi.w  #0x10, DuckBattalionController_RayAngleA(a5)
    andi.w  #TrigWave_Mask16, DuckBattalionController_RayAngleA(a5)
DuckBattalionController_LeftPatternFollowerCheck:
    cmpi.w  #0x100, DuckBattalionController_RayAngleB(a5)
    bne.opt  DuckBattalionController_LeftPatternFollowerAdvance
    bset  #0x1, d0
    bra.opt  DuckBattalionController_LeftPatternPairCheck
DuckBattalionController_LeftPatternFollowerAdvance:
    addq.w  #0x8, DuckBattalionController_RayAngleB(a5)
    andi.w  #TrigWave_Mask8, DuckBattalionController_RayAngleB(a5)
DuckBattalionController_LeftPatternPairCheck:
    cmpi.w  #0x3, d0
    bne.w  DuckBattalionController_UpdateFormationAndPresentation
    addq.w  #0x4, DuckBattalionController_LifecyclePhase(a5)
    move.w  #DuckBattalionController_RayAEndRecord, DuckBattalionController_FormationAnchorRecord(a5)
    move.w  #0x11a, (DuckBattalionController_RayAEndRecord+recScreenY).w
    bra.w  DuckBattalionController_EmitFormationImpactFeedback
DuckBattalionController_SelectLeftPattern:
    move.w  #DuckBattalionController_RayAEndRecord, DuckBattalionController_FormationAnchorRecord(a5)
    addq.w  #0x8, DuckBattalionController_RayAngleA(a5)
    andi.w  #TrigWave_Mask8, DuckBattalionController_RayAngleA(a5)
    addq.w  #0x8, DuckBattalionController_RayAngleB(a5)
    andi.w  #TrigWave_Mask8, DuckBattalionController_RayAngleB(a5)
    bne.w  DuckBattalionController_UpdateFormationAndPresentation
    bsr.w  DuckBattalionController_RollWhenPlayerLeft
    bne.w  DuckBattalionController_SelectLeftPatternContinuation
    move.w  #DuckCtrl_Phase_SelRightAlt, DuckBattalionController_LifecyclePhase(a5)
    bra.w  DuckBattalionController_EmitFormationImpactFeedback
DuckBattalionController_SelectLeftPatternAlternate:
    move.w  #DuckBattalionController_RayBEndRecord, DuckBattalionController_FormationAnchorRecord(a5)
    addq.w  #0x8, DuckBattalionController_RayAngleB(a5)
    andi.w  #TrigWave_Mask8, DuckBattalionController_RayAngleB(a5)
    addq.w  #0x8, DuckBattalionController_RayAngleA(a5)
    andi.w  #TrigWave_Mask8, DuckBattalionController_RayAngleA(a5)
    bne.w  DuckBattalionController_UpdateFormationAndPresentation
    bsr.w  DuckBattalionController_RollWhenPlayerLeft
    bne.opt  DuckBattalionController_LeftPatternAlternateSelect
    move.w  #DuckCtrl_Phase_SelRight, DuckBattalionController_LifecyclePhase(a5)
    bra.w  DuckBattalionController_EmitFormationImpactFeedback
DuckBattalionController_LeftPatternAlternateSelect:
    subq.w  #0x4, DuckBattalionController_LifecyclePhase(a5)
    move.w  #DuckBattalionController_RayAEndRecord, DuckBattalionController_FormationAnchorRecord(a5)
    move.w  #0x11a, (DuckBattalionController_RayAEndRecord+recScreenY).w
    bra.w  DuckBattalionController_EmitFormationImpactFeedback
DuckBattalionController_ConvergeFromRight:
    move.w  #DuckBattalionController_RayBEndRecord, DuckBattalionController_FormationAnchorRecord(a5)
    moveq  #0, d0
    cmpi.w  #0x50, DuckBattalionController_RayAngleA(a5)
    bne.opt  DuckBattalionController_RightConvergenceLeaderAdvance
    bset  #0x0, d0
    bra.opt  DuckBattalionController_RightConvergenceFollowerCheck
DuckBattalionController_RightConvergenceLeaderAdvance:
    addq.w  #0x2, DuckBattalionController_RayAngleA(a5)
    andi.w  #TrigWave_OffsetMask, DuckBattalionController_RayAngleA(a5)
DuckBattalionController_RightConvergenceFollowerCheck:
    cmpi.w  #0x50, DuckBattalionController_RayAngleB(a5)
    bne.opt  DuckBattalionController_RightConvergenceFollowerAdvance
    bset  #0x1, d0
    bra.opt  DuckBattalionController_RightConvergencePairCheck
DuckBattalionController_RightConvergenceFollowerAdvance:
    subq.w  #0x4, DuckBattalionController_RayAngleB(a5)
    andi.w  #TrigWave_Mask4, DuckBattalionController_RayAngleB(a5)
DuckBattalionController_RightConvergencePairCheck:
    cmpi.w  #0x3, d0
    bne.w  DuckBattalionController_UpdateFormationAndPresentation
    addq.w  #0x8, DuckBattalionController_LifecyclePhase(a5)
    bsr.w  DuckBattalionController_RollPatternWait
    bra.w  DuckBattalionController_UpdateFormationAndPresentation
DuckBattalionController_ConvergeFromLeft:
    move.w  #DuckBattalionController_RayBEndRecord, DuckBattalionController_FormationAnchorRecord(a5)
    moveq  #0, d0
    cmpi.w  #0x50, DuckBattalionController_RayAngleA(a5)
    bne.opt  DuckBattalionController_LeftConvergenceLeaderAdvance
    bset  #0x0, d0
    bra.opt  DuckBattalionController_LeftConvergenceFollowerCheck
DuckBattalionController_LeftConvergenceLeaderAdvance:
    addq.w  #0x8, DuckBattalionController_RayAngleA(a5)
    andi.w  #TrigWave_Mask8, DuckBattalionController_RayAngleA(a5)
DuckBattalionController_LeftConvergenceFollowerCheck:
    cmpi.w  #0x50, DuckBattalionController_RayAngleB(a5)
    bne.opt  DuckBattalionController_LeftConvergenceFollowerAdvance
    bset  #0x1, d0
    bra.opt  DuckBattalionController_LeftConvergencePairCheck
DuckBattalionController_LeftConvergenceFollowerAdvance:
    addq.w  #0x2, DuckBattalionController_RayAngleB(a5)
    andi.w  #TrigWave_OffsetMask, DuckBattalionController_RayAngleB(a5)
DuckBattalionController_LeftConvergencePairCheck:
    cmpi.w  #0x3, d0
    bne.w  DuckBattalionController_UpdateFormationAndPresentation
    addq.w  #0x4, DuckBattalionController_LifecyclePhase(a5)
    bsr.w  DuckBattalionController_RollPatternWait
    bra.w  DuckBattalionController_UpdateFormationAndPresentation
DuckBattalionController_EvaluateNextPattern:
    tst.w  DuckBattalionController_PatternWaitCountdown(a5)
    bmi.opt  DuckBattalionController_PatternTimerExpired
    subq.w  #0x1, DuckBattalionController_PatternWaitCountdown(a5)
    bra.w  DuckBattalionController_UpdateFormationAndPresentation
DuckBattalionController_PatternTimerExpired:
    cmpi.w  #0x1c0, recScreenX(a5)
    bpl.w  DuckBattalionController_SelectRightPatternWithDelay
    cmpi.w  #0x80, recScreenX(a5)
    bpl.opt  DuckBattalionController_EvaluatePatternNearCenter
    cmpi.w  #Difficulty_Hard, DifficultySetting.w
    bmi.w  DuckBattalionController_SelectLeftPatternWithDelay
    bra.opt  DuckBattalionController_ReturnToLaunchFromPattern
DuckBattalionController_EvaluatePatternNearCenter:
    move.w  #0x50, DuckBattalionController_RayAngleA(a5)
    move.w  #0x50, DuckBattalionController_RayAngleB(a5)
    jsr  DeltaToNearerPlayer.l
    tst.w  d1
    bpl.opt  DuckBattalionController_EvaluatePatternDifficulty
    btst  #SolidContact_TargetTopBit, recSolidContactFlags(a5)
    beq.opt  DuckBattalionController_EvaluateClosePlayerBand
DuckBattalionController_EvaluatePatternDifficulty:
    move.w  DifficultySetting.w, d0
    beq.opt  DuckBattalionController_RestartLeftPattern
    cmpi.w  #Difficulty_Normal, d0
    bne.opt  DuckBattalionController_ReturnToLaunchFromPattern
    btst  #SceneFrame_64FrameToggleBit, SceneFrameCounter_LowByte.w
    beq.opt  DuckBattalionController_RestartLeftPattern
DuckBattalionController_ReturnToLaunchFromPattern:
    move.w  #DuckCtrl_Phase_RetLaunch, DuckBattalionController_LifecyclePhase(a5)
    bra.w  DuckBattalionController_UpdateFormationAndPresentation
DuckBattalionController_EvaluateClosePlayerBand:
    cmpi.w  #0x68, d0
    bpl.opt  DuckBattalionController_SelectRandomExitPattern
    move.w  SceneFrameCounter.w, d0
    andi.w  #0x3, d0
    beq.opt  DuckBattalionController_RestartRightPattern
    move.w  #DuckCtrl_Phase_PrepRaised, DuckBattalionController_LifecyclePhase(a5)
    move.w  #0x40, DuckBattalionController_PatternWaitCountdown(a5)
    bra.w  DuckBattalionController_UpdateFormationAndPresentation
DuckBattalionController_SelectRandomExitPattern:
    btst  #0x0, RandomState_Byte1.w
    bne.opt  DuckBattalionController_SelectRaisedExitPattern
    move.w  #DuckCtrl_Phase_RotRightPost, DuckBattalionController_LifecyclePhase(a5)
    bra.w  DuckBattalionController_UpdateFormationAndPresentation
DuckBattalionController_SelectRaisedExitPattern:
    move.w  #DuckCtrl_Phase_LowerRaised, DuckBattalionController_LifecyclePhase(a5)
    bra.w  DuckBattalionController_UpdateFormationAndPresentation
DuckBattalionController_RestartRightPattern:
    move.w  #DuckCtrl_Boundary_Now, DuckBattalionController_PatternBoundaryMode(a5)
    move.w  #DuckCtrl_Phase_RotRight, DuckBattalionController_LifecyclePhase(a5)
    rts
DuckBattalionController_SelectRightPatternWithDelay:
    move.w  #DuckCtrl_Boundary_Delayed, DuckBattalionController_PatternBoundaryMode(a5)
    move.w  #DuckCtrl_Phase_RotRight, DuckBattalionController_LifecyclePhase(a5)
    rts
DuckBattalionController_RestartLeftPattern:
    move.w  #DuckCtrl_Boundary_Now, DuckBattalionController_PatternBoundaryMode(a5)
    move.w  #DuckCtrl_Phase_RotLeft, DuckBattalionController_LifecyclePhase(a5)
    rts
DuckBattalionController_SelectLeftPatternWithDelay:
    move.w  #DuckCtrl_Boundary_Delayed, DuckBattalionController_PatternBoundaryMode(a5)
    move.w  #DuckCtrl_Phase_RotLeft, DuckBattalionController_LifecyclePhase(a5)
    rts
DuckBattalionController_ReturnToLaunchAngle:
    cmpi.w  #0x1c0, DuckBattalionController_RayAngleB(a5)
    beq.opt  DuckBattalionController_LaunchAngleReached
    subq.w  #0x4, DuckBattalionController_RayAngleA(a5)
    andi.w  #TrigWave_Mask4, DuckBattalionController_RayAngleA(a5)
    subq.w  #0x4, DuckBattalionController_RayAngleB(a5)
    andi.w  #TrigWave_Mask4, DuckBattalionController_RayAngleB(a5)
    bra.w  DuckBattalionController_UpdateFormationAndPresentation
DuckBattalionController_LaunchAngleReached:
    addq.w  #0x4, DuckBattalionController_LifecyclePhase(a5)
    move.w  #0x5, DuckBattalionController_PatternWaitCountdown(a5)
    bra.w  DuckBattalionController_UpdateFormationAndPresentation
/* @input A5.l controller
 * @input D0.w live scheduler selector $039C, not the stored angle
 * @trash A0 A1 A2 D0 D1 D2 D3 D4 D5 D6 D7
 * @preserve A3 A4 A5 A6
 * @effect pair angles/offsets/positions; timer expiry launches root and changes anchor
 * @note placement occurs twice before expiry; no hardware/DMA, SP balanced
 * @note no public CCR result
 */
DuckBattalionController_LaunchFormation:
    /* D0 is the scheduler's selector, not RayAngleA. This BSR already places
     * the formation; the later tail places it again while the timer is live. */
    bsr.w  DuckBattalionController_StepAnglePairUp
    subq.w  #0x1, DuckBattalionController_PatternWaitCountdown(a5)
    bpl.w  DuckBattalionController_UpdateFormationAndPresentation
    addq.w  #0x4, DuckBattalionController_LifecyclePhase(a5)
    move.w  a5, DuckBattalionController_FormationAnchorRecord(a5)
    move.l  #-0xa0000, recMotionY(a5)
    move.l  #0x12000, recMotionX(a5)
    move.l  #DuckBattalion_FormationPairFrame, DuckCtrl_FormA_MapFrame.w
    move.l  #DuckBattalion_FormationPairFrame, DuckCtrl_FormB_MapFrame.w
    bra.w  DuckBattalionController_UpdateFormationAndPresentation
DuckBattalionController_DescendWithHorizontalPair:
    bsr.w  DuckBattalionController_SetHorizontalPairFromFrameBit
    move.w  DuckBattalionController_RayAngleA(a5), d0
    addi.l  #0x6000, recMotionY(a5)
    bmi.opt  DuckBattalionController_StepAnglePairUp
    cmpi.w  #0x11a, (DuckBattalionController_RayAEndRecord+recScreenY).w
    bmi.opt  DuckBattalionController_StepPairAngleDown
    addq.w  #0x4, DuckBattalionController_LifecyclePhase(a5)
    moveq  #0, d0
    move.w  d0, DuckBattalionController_PairOffsetX(a5)
    move.w  d0, DuckBattalionController_PairOffsetY(a5)
    move.l  d0, recMotionX(a5)
    move.l  d0, recMotionY(a5)
    move.w  #DuckBattalionController_RayAEndRecord, DuckBattalionController_FormationAnchorRecord(a5)
    move.w  #0x11a, (DuckBattalionController_RayAEndRecord+recScreenY).w
    move.l  #DuckBattalion_FormationPairDescendingFrame, DuckCtrl_FormA_MapFrame.w
    move.l  #DuckBattalion_FormationPairDescendingFrame, DuckCtrl_FormB_MapFrame.w
    bra.w  DuckBattalionController_EmitFormationImpactFeedback
DuckBattalionController_StepAnglePairUp:
    cmpi.w  #0xc0, d0
    beq.w  DuckBattalionController_UpdateFormationAndPresentation
    addi.w  #0x20, d0
    andi.w  #TrigWave_Mask32, d0
DuckBattalionController_CommitPairAngles:
    move.w  d0, DuckBattalionController_RayAngleA(a5)
    move.w  d0, DuckBattalionController_RayAngleB(a5)
    bra.w  DuckBattalionController_UpdateFormationAndPresentation
DuckBattalionController_StepPairAngleDown:
    cmpi.w  #0x60, d0
    beq.w  DuckBattalionController_UpdateFormationAndPresentation
    subq.w  #0x4, d0
    andi.w  #TrigWave_Mask4, d0
    bra.opt  DuckBattalionController_CommitPairAngles
DuckBattalionController_RotateToUpperExit:
    move.w  DuckBattalionController_RayAngleA(a5), d0
    subq.w  #0x8, d0
    andi.w  #TrigWave_Mask8, d0
    move.w  d0, DuckBattalionController_RayAngleA(a5)
    move.w  d0, DuckBattalionController_RayAngleB(a5)
    cmpi.w  #0x1c0, d0
    bne.w  DuckBattalionController_UpdateFormationAndPresentation
    addq.w  #0x4, DuckBattalionController_LifecyclePhase(a5)
    move.w  #0x8, DuckBattalionController_PatternWaitCountdown(a5)
    bra.w  DuckBattalionController_UpdateFormationAndPresentation
DuckBattalionController_WaitForExitPath:
    subq.w  #0x1, DuckBattalionController_PatternWaitCountdown(a5)
    bpl.w  DuckBattalionController_UpdateFormationAndPresentation
    cmpi.w  #0x1c0, recScreenX(a5)
    bpl.opt  DuckBattalionController_EnterReturnPatternFromExitPath
    move.w  #DuckCtrl_Phase_LaunchForm, DuckBattalionController_LifecyclePhase(a5)
    move.w  #0x3, DuckBattalionController_PatternWaitCountdown(a5)
    move.l  #DuckBattalion_FormationPairFrame, DuckCtrl_FormA_MapFrame.w
    move.l  #DuckBattalion_FormationPairFrame, DuckCtrl_FormB_MapFrame.w
    rts
DuckBattalionController_EnterReturnPatternFromExitPath:
    addq.w  #0x4, DuckBattalionController_LifecyclePhase(a5)
    bra.w  DuckBattalionController_UpdateFormationAndPresentation
DuckBattalionController_ReturnToCombatPattern:
    move.w  DuckBattalionController_RayAngleA(a5), d0
    addq.w  #0x4, d0
    andi.w  #TrigWave_Mask4, d0
    move.w  d0, DuckBattalionController_RayAngleA(a5)
    move.w  d0, DuckBattalionController_RayAngleB(a5)
    cmpi.w  #0x50, d0
    bne.w  DuckBattalionController_UpdateFormationAndPresentation
    move.w  #DuckCtrl_Phase_EvalNext, DuckBattalionController_LifecyclePhase(a5)
    move.w  #0xffff, DuckBattalionController_PatternWaitCountdown(a5)
    bra.w  DuckBattalionController_UpdateFormationAndPresentation
DuckBattalionController_RetractOrbit:
    move.w  #DuckBattalionController_RayBEndRecord, DuckBattalionController_FormationAnchorRecord(a5)
    subi.w  #0x20, DuckBattalionController_RayAngleA(a5)
    andi.w  #TrigWave_Mask32, DuckBattalionController_RayAngleA(a5)
    subi.w  #0x20, DuckBattalionController_RayAngleB(a5)
    andi.w  #TrigWave_Mask32, DuckBattalionController_RayAngleB(a5)
    bne.w  DuckBattalionController_UpdateFormationAndPresentation
    addq.w  #0x4, DuckBattalionController_LifecyclePhase(a5)
    move.w  #DuckBattalionController_RayAEndRecord, DuckBattalionController_FormationAnchorRecord(a5)
    move.w  #0x11a, (DuckBattalionController_RayAEndRecord+recScreenY).w
    bra.w  DuckBattalionController_EmitFormationImpactFeedback
DuckBattalionController_SelectOrbitExit:
    move.w  #DuckBattalionController_RayAEndRecord, DuckBattalionController_FormationAnchorRecord(a5)
    subi.w  #0x20, DuckBattalionController_RayAngleB(a5)
    andi.w  #TrigWave_Mask32, DuckBattalionController_RayAngleB(a5)
    subi.w  #0x20, DuckBattalionController_RayAngleA(a5)
    andi.w  #TrigWave_Mask32, DuckBattalionController_RayAngleA(a5)
    bne.w  DuckBattalionController_UpdateFormationAndPresentation
    cmpi.w  #0x80, recScreenX(a5)
    bpl.opt  DuckBattalionController_SelectRightSideExitPhase
    move.w  #DuckCtrl_Phase_ConvRight, DuckBattalionController_LifecyclePhase(a5)
    bra.opt  DuckBattalionController_PrepareOrbitExitPattern
DuckBattalionController_SelectRightSideExitPhase:
    subq.w  #0x4, DuckBattalionController_LifecyclePhase(a5)
DuckBattalionController_PrepareOrbitExitPattern:
    move.w  #DuckBattalionController_RayBEndRecord, DuckBattalionController_FormationAnchorRecord(a5)
    move.w  #0x11a, (DuckBattalionController_RayBEndRecord+recScreenY).w
    bra.w  DuckBattalionController_EmitFormationImpactFeedback
DuckBattalionController_PrepareRaisedPair:
    move.l  #DuckBattalion_FormationPairFrame, DuckCtrl_FormA_MapFrame.w
    move.l  #DuckBattalion_FormationPairFrame, DuckCtrl_FormB_MapFrame.w
    bsr.w  DuckBattalionController_SetHorizontalPairFromFrameBit
    subq.w  #0x1, DuckBattalionController_PatternWaitCountdown(a5)
    bpl.opt  DuckBattalionController_SelectRaisedPairApproachAngles
    move.w  #0x0, DuckBattalionController_PairOffsetX(a5)
    move.w  #0x0, DuckBattalionController_PairOffsetY(a5)
    btst  #0x0, RandomState_Byte1.w
    bne.opt  DuckBattalionController_ReturnToPatternEvaluationAfterRaisedPair
    move.w  #DuckCtrl_Phase_RetLaunch, DuckBattalionController_LifecyclePhase(a5)
    bra.opt  DuckBattalionController_SetRaisedPairNormalAngles
DuckBattalionController_ReturnToPatternEvaluationAfterRaisedPair:
    move.w  #DuckCtrl_Phase_EvalNext, DuckBattalionController_LifecyclePhase(a5)
    move.w  #0x8, DuckBattalionController_PatternWaitCountdown(a5)
    move.l  #DuckBattalion_FormationPairDescendingFrame, DuckCtrl_FormA_MapFrame.w
    move.l  #DuckBattalion_FormationPairDescendingFrame, DuckCtrl_FormB_MapFrame.w
DuckBattalionController_SelectRaisedPairApproachAngles:
    btst  #DuckCtrl_WaitAltAngleBit, DuckBattalionController_PatternWaitLowByte(a5)
    bne.opt  DuckBattalionController_SetRaisedPairAlternateAngles
DuckBattalionController_SetRaisedPairNormalAngles:
    move.w  #0x50, DuckBattalionController_RayAngleA(a5)
    move.w  #0x50, DuckBattalionController_RayAngleB(a5)
    bra.w  DuckBattalionController_UpdateFormationAndPresentation
DuckBattalionController_SetRaisedPairAlternateAngles:
    move.w  #0x44, DuckBattalionController_RayAngleA(a5)
    move.w  #0x44, DuckBattalionController_RayAngleB(a5)
    bra.w  DuckBattalionController_UpdateFormationAndPresentation
DuckBattalionController_LowerRaisedPair:
    subq.w  #0x4, DuckBattalionController_RayAngleA(a5)
    andi.w  #TrigWave_OffsetMask, DuckBattalionController_RayAngleA(a5)
    subq.w  #0x4, DuckBattalionController_RayAngleB(a5)
    andi.w  #TrigWave_OffsetMask, DuckBattalionController_RayAngleB(a5)
    bne.w  DuckBattalionController_UpdateFormationAndPresentation
    addq.w  #0x4, DuckBattalionController_LifecyclePhase(a5)
    move.w  #0x20, DuckBattalionController_PatternWaitCountdown(a5)
    bra.w  DuckBattalionController_UpdateFormationAndPresentation
DuckBattalionController_WaitAfterLowering:
    subq.w  #0x1, DuckBattalionController_PatternWaitCountdown(a5)
    bpl.w  DuckBattalionController_UpdateFormationAndPresentation
    addq.w  #0x4, DuckBattalionController_LifecyclePhase(a5)
    move.w  #0x40, DuckBattalionController_PatternWaitCountdown(a5)
    bra.w  DuckBattalionController_UpdateFormationAndPresentation
DuckBattalionController_RaiseFollowerPair:
    move.l  #DuckBattalion_FormationPairDescendingFrame, DuckCtrl_FormA_MapFrame.w
    move.l  #DuckBattalion_FormationPairDescendingFrame, DuckCtrl_FormB_MapFrame.w
    bsr.w  DuckBattalionController_SetRaisedPairFromFrameBit
    subq.w  #0x1, DuckBattalionController_PatternWaitCountdown(a5)
    bpl.opt  DuckBattalionController_SelectRaisedFollowerOrbitAngles
    move.w  #0x0, DuckBattalionController_PairOffsetX(a5)
    move.w  #0x0, DuckBattalionController_PairOffsetY(a5)
    addq.w  #0x4, DuckBattalionController_LifecyclePhase(a5)
    bra.w  DuckBattalionController_UpdateFormationAndPresentation
DuckBattalionController_SelectRaisedFollowerOrbitAngles:
    btst  #DuckCtrl_WaitAltAngleBit, DuckBattalionController_PatternWaitLowByte(a5)
    bne.opt  DuckBattalionController_SetRaisedFollowerOrbitAnglesAlternate
    move.w  #0x0, DuckBattalionController_RayAngleA(a5)
    move.w  #0x0, DuckBattalionController_RayAngleB(a5)
    bra.w  DuckBattalionController_UpdateFormationAndPresentation
DuckBattalionController_SetRaisedFollowerOrbitAnglesAlternate:
    move.w  #0x1f4, DuckBattalionController_RayAngleA(a5)
    move.w  #0x1f4, DuckBattalionController_RayAngleB(a5)
    bra.w  DuckBattalionController_UpdateFormationAndPresentation
DuckBattalionController_SweepRaisedPair:
    addq.w  #0x4, DuckBattalionController_RayAngleA(a5)
    andi.w  #TrigWave_OffsetMask, DuckBattalionController_RayAngleA(a5)
    addq.w  #0x4, DuckBattalionController_RayAngleB(a5)
    andi.w  #TrigWave_OffsetMask, DuckBattalionController_RayAngleB(a5)
    cmpi.w  #0x50, DuckBattalionController_RayAngleB(a5)
    bne.w  DuckBattalionController_UpdateFormationAndPresentation
    btst  #0x2, SceneFrameCounter.w
    bne.w  DuckBattalionController_SelectRightPatternWithDelay
    move.w  #DuckCtrl_Phase_EvalNext, DuckBattalionController_LifecyclePhase(a5)
    move.w  #0x10, DuckBattalionController_PatternWaitCountdown(a5)
    bra.w  DuckBattalionController_UpdateFormationAndPresentation
DuckBattalionController_AnimateLimbMappings:
    move.w  #0x2, ScreenShakeXCountdown.w
    subq.w  #0x1, DuckBattalionController_DefeatPhaseTimer(a5)
    bpl.opt  DuckBattalionController_SetLimbMappingsByFrameBit
    move.w  #0x5, DuckBattalionController_DefeatPhaseTimer(a5)
    cmpi.w  #DuckBattalionController_LinkedBodyRecord, DuckBattalionController_LimbConversionCursor(a5)
    bne.opt  DuckBattalionController_WrapLimbConversionCursor
    subi.w  #0xc0, DuckBattalionController_LimbConversionCursor(a5)
DuckBattalionController_WrapLimbConversionCursor:
    /* Skip D0A0/D040 at the gap; convert fourteen parts, leaving CBC0/CC20. */
    movea.w  DuckBattalionController_LimbConversionCursor(a5), a0
    move.w  #ObjectSelector_ScriptedRandomBurstEmitter, recType(a0)
    move.w  #RecState_Init, recState(a0)
    subi.w  #0x60, DuckBattalionController_LimbConversionCursor(a5)
    cmpi.w  #DuckBattalionController_FormationRecordB, DuckBattalionController_LimbConversionCursor(a5)
    bne.opt  DuckBattalionController_SetLimbMappingsByFrameBit
    addq.w  #0x4, DuckBattalionController_LifecyclePhase(a5)
    move.w  #0x5, DuckBattalionController_DefeatPhaseTimer(a5)
DuckBattalionController_SetLimbMappingsByFrameBit:
    btst  #SceneFrame_4FrameToggleBit, SceneFrameCounter_LowByte.w
    bne.opt  DuckBattalionController_SetAlternateLimbMappings
    move.l  #DuckBattalion_MainBodyFrame, DuckCtrl_Main_MapFrame.w
    move.l  #DuckBattalion_LinkedBodyFrame, DuckCtrl_Linked_MapFrame.w
    rts
DuckBattalionController_SetAlternateLimbMappings:
    move.l  #DuckBattalion_MainBodyAlternateFrame, DuckCtrl_Main_MapFrame.w
    move.l  #DuckBattalion_LinkedBodyAlternateFrame, DuckCtrl_Linked_MapFrame.w
    rts
DuckBattalionController_LaunchMainBody:
    bsr.opt  DuckBattalionController_SetLimbMappingsByFrameBit
    subq.w  #0x1, DuckBattalionController_DefeatPhaseTimer(a5)
    bpl.w  DuckBattalionController_ReturnAfterPhaseCheck
    addq.w  #0x4, DuckBattalionController_LifecyclePhase(a5)
    move.w  #0x2, DuckBattalionController_RootBounceBudget(a5)
    move.w  #0xc0, DuckBattalionController_DefeatPhaseTimer(a5)
    move.w  #0x10, ScreenShakeXCountdown.w
    move.b  #0xbd, d0
    jsr  SoundCommandQueue_Enqueue.l
    movea.w  #DuckBattalionController_FormationRecordB, a0
    move.w  #ObjectSelector_PairedRadialEmitter, recType(a0)
    move.w  #RecState_Init, recState(a0)
    move.w  #0x0, PairedRadialEmitter_AnglePhase(a0)
    move.w  #0x10, PairedRadialEmitter_LastChildIndex(a0)
    move.w  #0x8, PairedRadialEmitter_AngleStep(a0)
    move.w  recScreenX(a5), recScreenX(a0)
    move.w  recScreenY(a5), recScreenY(a0)
    move.w  #RecControl_RenderPacked|RecControl_ApplyMotionY, DuckBattalionController_MainBody_RenderState.w
    move.w  #RecControl_RenderMovingPacked, DuckCtrl_Linked_RenderState.w
    move.w  #RecControl_RenderMovingPacked, DuckCtrl_FormA_RenderState.w
    move.l  #-0x50000, DuckBattalionController_MainBody_MotionY.w
    move.l  #-0x60000, DuckBattalionController_LinkedBody_MotionY.w
    move.l  #-0x48000, DuckCtrl_FormA_MotionY.w
    move.l  #0x9000, DuckBattalionController_LinkedBody_MotionX.w
    move.l  #0x4000, DuckCtrl_FormA_MotionX.w
    move.l  #SharedCommandCompanionDuckBattalion_LaunchFrame, DuckCtrl_Main_MapFrame.w
    move.l  #DuckBattalion_LinkedBodyFrame, DuckCtrl_Linked_MapFrame.w
    move.l  #DuckBattalion_FormationPairDescendingFrame, DuckCtrl_FormA_MapFrame.w
    move.l  #-0x18000, recMotionY(a5)
    cmpi.w  #0xb0, recScreenX(a5)
    bpl.opt  DuckBattalionController_SetMainBodyLaunchMotionLeft
    move.l  #0xc000, recMotionX(a5)
    rts
DuckBattalionController_SetMainBodyLaunchMotionLeft:
    move.l  #-0xc000, recMotionX(a5)
    rts
DuckBattalionController_BounceAndSpawn:
    bsr.w  DuckBattalionController_BounceAtFloor
    subq.w  #0x1, DuckBattalionController_DefeatPhaseTimer(a5)
    bpl.opt  DuckBattalionController_ReturnAfterBounceSetup
    addq.w  #0x4, DuckBattalionController_LifecyclePhase(a5)
    clr.w  DuckBattalionController_MainBodyBounceBudget(a5)
    move.l  #0x29000, DuckBattalionController_MainBody_MotionX.w
    move.l  #0x1a000, DuckBattalionController_LinkedBody_MotionX.w
    move.l  #0x40000, DuckBattalionController_MainBody_MotionY.w
    move.l  #0x20000, DuckBattalionController_LinkedBody_MotionY.w
    move.w  #0x80, DuckBattalionController_MainBody_ScreenY.w
    move.w  #0x10, DuckBattalionController_LinkedBody_ScreenY.w
    move.w  #0x190, DuckBattalionController_MainBody_ScreenX.w
    move.w  #0x12c, DuckBattalionController_LinkedBody_ScreenX.w
    move.b  #0x70, DuckCtrl_Main_Priority.w
    move.b  #0x74, DuckCtrl_Linked_Priority.w
    move.l  #DuckBattalion_LinkedBodyBounceFrame, DuckCtrl_Linked_MapFrame.w
DuckBattalionController_ReturnAfterBounceSetup:
    rts
DuckBattalionController_ProcessBounceMotion:
    bsr.w  DuckBattalionController_BounceAtFloor
    moveq  #0, d1
    addi.l  #0x4000, DuckBattalionController_MainBody_MotionY.w
    bmi.opt  DuckBattalionController_UpdateLinkedBodyBounce
    cmpi.w  #0x126, DuckBattalionController_MainBody_ScreenY.w
    bmi.opt  DuckBattalionController_UpdateLinkedBodyBounce
    move.w  #0x126, DuckBattalionController_MainBody_ScreenY.w
    tst.w  DuckBattalionController_MainBodyBounceBudget(a5)
    bpl.opt  DuckBattalionController_ApplyRemainingMainBodyBounce
    clr.l  DuckBattalionController_MainBody_MotionY.w
    clr.l  DuckBattalionController_MainBody_MotionX.w
    bset  #0x0, d1
    bra.opt  DuckBattalionController_PlayMainBodyBounceSound
DuckBattalionController_ApplyRemainingMainBodyBounce:
    move.l  #-0x2e000, DuckBattalionController_MainBody_MotionY.w
    subq.w  #0x1, DuckBattalionController_MainBodyBounceBudget(a5)
DuckBattalionController_PlayMainBodyBounceSound:
    move.b  #0xb0, d0
    jsr  SoundCommandQueue_Enqueue.l
DuckBattalionController_UpdateLinkedBodyBounce:
    addi.l  #0x3800, DuckBattalionController_LinkedBody_MotionY.w
    cmpi.w  #0x120, DuckBattalionController_LinkedBody_ScreenY.w
    bmi.opt  DuckBattalionController_ReturnAfterBounceIntegration
    move.l  #0x0, DuckBattalionController_LinkedBody_MotionY.w
    move.l  #0x0, DuckBattalionController_LinkedBody_MotionX.w
    move.w  #0x120, DuckBattalionController_LinkedBody_ScreenY.w
    move.l  #DuckBattalion_LinkedBodySettledBounceFrame, DuckCtrl_Linked_MapFrame.w
    bset  #0x1, d1
    cmpi.w  #0x3, d1
    bne.opt  DuckBattalionController_ReturnAfterBounceIntegration
    addq.w  #0x4, DuckBattalionController_LifecyclePhase(a5)
    move.w  #0x8, DuckBattalionController_DefeatPhaseTimer(a5)
DuckBattalionController_ReturnAfterBounceIntegration:
    rts
DuckBattalionController_HoldAfterBounce:
    subq.w  #0x1, DuckBattalionController_DefeatPhaseTimer(a5)
    bpl.opt  DuckBattalionController_ReturnAfterBounceHold
    addq.w  #0x4, DuckBattalionController_LifecyclePhase(a5)
    move.l  #DuckBattalion_LinkedBodyBounceFrame, DuckCtrl_Linked_MapFrame.w
    move.l  #-0x48000, DuckBattalionController_LinkedBody_MotionY.w
    move.l  #0x1a000, DuckCtrl_FormA_MotionX.w
    move.l  #0x20000, DuckCtrl_FormA_MotionY.w
    move.w  #0x70, DuckCtrl_FormA_ScreenY.w
    move.w  #0x138, DuckCtrl_FormA_ScreenX.w
    move.b  #0x70, DuckCtrl_FormA_Priority.w
DuckBattalionController_ReturnAfterBounceHold:
    rts
DuckBattalionController_DescendLinkedBody:
    addi.l  #0x4000, DuckCtrl_FormA_MotionY.w
    addi.l  #0x3800, DuckBattalionController_LinkedBody_MotionY.w
    bmi.opt  DuckBattalionController_ReturnAfterLinkedBodyDescent
    addq.w  #0x4, DuckBattalionController_LifecyclePhase(a5)
    move.w  #RecControl_Retire, DuckCtrl_FormA_RenderState.w
    move.l  #DuckBattalion_LinkedBodyDescentFrame, DuckCtrl_Linked_MapFrame.w
DuckBattalionController_ReturnAfterLinkedBodyDescent:
    rts
DuckBattalionController_SettleLinkedBody:
    addi.l  #0x3800, DuckBattalionController_LinkedBody_MotionY.w
    cmpi.w  #0x120, DuckBattalionController_LinkedBody_ScreenY.w
    bmi.opt  DuckBattalionController_ReturnAfterPhaseTick
    addq.w  #0x4, DuckBattalionController_LifecyclePhase(a5)
    move.w  #0x1f, DuckBattalionController_DefeatPhaseTimer(a5)
    move.w  #0x120, DuckBattalionController_LinkedBody_ScreenY.w
    move.l  #0x0, DuckBattalionController_LinkedBody_MotionY.w
    move.l  #DuckBattalion_LinkedBodySettledFrame, DuckCtrl_Linked_MapFrame.w
    rts
DuckBattalionController_AnimateLinkedBody:
    subq.w  #0x1, DuckBattalionController_DefeatPhaseTimer(a5)
    bpl.opt  DuckBattalionController_ReturnAfterPhaseTick
    addq.w  #0x4, DuckBattalionController_LifecyclePhase(a5)
    move.w  #0x20, DuckBattalionController_DefeatPhaseTimer(a5)
    move.l  #DuckBattalion_LinkedBodyDefeatFrame, DuckCtrl_Linked_MapFrame.w
    eori.w  #VDP_TileHFlip, DuckCtrl_Linked_TileAttr.w
    move.w  #RecControl_RenderMovingPackedCulled, DuckBattalionController_MainBody_RenderState.w
    move.l  #0x42000, DuckBattalionController_MainBody_MotionX.w
    move.l  #-0x42000, DuckBattalionController_MainBody_MotionY.w
DuckBattalionController_ReturnAfterPhaseTick:
    rts
DuckBattalionController_ContinueLinkedBodyMotion:
    cmpi.w  #0x1b, DuckBattalionController_DefeatPhaseTimer(a5)
    bne.opt  DuckBattalionController_AdvanceMainBodyDuringLinkedMotion
    move.l  #DuckBattalion_LinkedBodyDefeatTransitionFrame, DuckCtrl_Linked_MapFrame.w
DuckBattalionController_AdvanceMainBodyDuringLinkedMotion:
    addi.l  #0x4000, DuckBattalionController_MainBody_MotionY.w
    subq.w  #0x1, DuckBattalionController_DefeatPhaseTimer(a5)
    bpl.opt  DuckBattalionController_ReturnAfterPhaseTick
    addq.w  #0x4, DuckBattalionController_LifecyclePhase(a5)
    move.l  #DuckBattalion_LinkedBodyDefeatFrame, DuckCtrl_Linked_MapFrame.w
    eori.w  #VDP_TileHFlip, DuckCtrl_Linked_TileAttr.w
    move.w  #0x40, DuckBattalionController_DefeatPhaseTimer(a5)
    rts
DuckBattalionController_ConvertLinkedBodyToCombatant:
    /* The fixed linked body becomes the direct limb/debris controller.  It
     * is initialized in place, so the child inherits its current position
     * and render chain rather than being allocated from either object pool. */
    subq.w  #0x1, DuckBattalionController_DefeatPhaseTimer(a5)
    bpl.opt  DuckBattalionController_ReturnAfterPhaseTick
    addq.w  #0x4, DuckBattalionController_LifecyclePhase(a5)
    move.w  #ObjectSelector_DuckBattalionDetachedBody, DuckBattalionController_LimbChild_Selector.w
    move.w  #DuckBody_Phase_Init, DuckCtrl_LimbChild_Phase.w
    move.w  #0x0, DuckBattalionController_LimbChild_Vitality.w
    rts
DuckBattalionController_WaitForChildCompletion:
    /* The child owns its own collision/defeat/debris lifecycle.  Its type
     * word is the completion latch: the shared scheduler clears it when the
     * $03A4 chain retires, after which the controller may return to the
     * presentation layer. */
    tst.w  DuckBattalionController_LimbChild_Selector.w
    bne.opt  DuckBattalionController_ReturnAfterChildCompletionCheck
    move.w  #RecControl_Retire, recRenderState(a5)
    move.w  #BannerMode_LabelAt188E8Begin, BannerMode.w
DuckBattalionController_ReturnAfterChildCompletionCheck:
    rts
DuckBattalionController_BuildEscortRecords:
    /* Stamps CB60 and eighteen parts without clearing old fields or fractions.
     * The D0 writes before both single-sprite quartets do not set priority;
     * those quartets inherit the preceding D2 ($98 and $1C respectively). */
    moveq  #0, d1
    movea.w  a5, a0
    move.l  #DuckBattalion_EscortLeaderFrame, d0
    moveq  #20, d2
    bsr.w  DuckBattalionController_StampPackedRecord
    movea.w  #DuckBattalionController_FormationRecordA, a0
    move.l  #DuckBattalion_FormationPairDescendingFrame, d0
    moveq  #16, d2
    bsr.w  DuckBattalionController_StampPackedRecord
    move.w  #0x98, d2
    bsr.opt  DuckBattalionController_StampPackedRecord
    move.w  #0xa8, d0
    bsr.w  DuckBattalionController_StampFourSingleSprites
    move.l  #DuckBattalion_EscortFollowerFrame, d0
    moveq  #28, d2
    bsr.opt  DuckBattalionController_StampPackedRecord
    moveq  #32, d0
    bsr.w  DuckBattalionController_StampFourSingleSprites
    move.l  #DuckBattalion_EscortFollowerFrame, d0
    move.w  #0xa4, d2
    bsr.opt  DuckBattalionController_StampPackedRecord
    move.l  #DuckBattalion_MainBodyAlternateFrame, d0
    move.w  #0x98, d2
    bsr.opt  DuckBattalionController_StampPackedRecord
    move.l  #DuckBattalion_LinkedBodyAlternateFrame, d0
    moveq  #16, d2
    bsr.opt  DuckBattalionController_StampPackedRecord
    move.w  #0xa0, d2
    bsr.opt  DuckBattalionController_StampFootA
    move.w  #0xa8, d2
    bsr.opt  DuckBattalionController_StampFootB
    move.w  #0x18, d2
    bsr.opt  DuckBattalionController_StampFootA
    move.w  #0x20, d2
    bra.opt  DuckBattalionController_StampFootB
DuckBattalionController_StampFootA:
    move.w  #0x45A|VDP_TilePalette2, recTileAttributes(a0)
    move.w  #SingleSprite_Size16x8, recSingleSpriteSizeAndLink(a0)
    move.w  #SingleSprite_Offset(-8, 0), recSingleSpriteOffsets(a0)
    bra.opt  DuckBattalionController_StampSingleSpriteRecord
DuckBattalionController_StampFootB:
    move.w  #0x45D|VDP_TilePalette2, recTileAttributes(a0)
    move.w  #SingleSprite_Size16x8, recSingleSpriteSizeAndLink(a0)
    move.w  #SingleSprite_Offset(-8, 0), recSingleSpriteOffsets(a0)
    bra.opt  DuckBattalionController_StampSingleSpriteRecord
DuckBattalionController_StampPackedRecord:
    move.w  #ObjectSelector_InactiveRecord, recType(a0)
    move.w  #RecControl_RenderPacked, recRenderState(a0)
    move.w  #0x300|VDP_TileHFlip, recTileAttributes(a0)
    move.l  d0, recMappingFrame(a0)
    move.w  d1, recScreenY(a0)
    move.b  d2, recRenderPriorityBucket(a0)
    move.b  d1, recCollisionMembership(a0)
    lea.l  ObjectRecordSize(a0), a0
    rts
DuckBattalionController_StampFourSingleSprites:
    move.w  #0x3, d7
DuckBattalionController_StampFourRecordsLoop:
    move.w  #0x44D|VDP_TilePalette2, recTileAttributes(a0)
    move.w  #SingleSprite_Size8x8, recSingleSpriteSizeAndLink(a0)
    move.w  #SingleSprite_Center8x8, recSingleSpriteOffsets(a0)
    bsr.opt  DuckBattalionController_StampSingleSpriteRecord
    dbra  d7, DuckBattalionController_StampFourRecordsLoop
    rts
DuckBattalionController_StampSingleSpriteRecord:
    move.w  #ObjectSelector_InactiveRecord, recType(a0)
    move.w  #RecControl_RenderEnabled, recRenderState(a0)
    move.w  d1, recScreenY(a0)
    move.b  d1, recCollisionMembership(a0)
    move.b  d2, recRenderPriorityBucket(a0)
    lea.l  ObjectRecordSize(a0), a0
    rts
DuckBattalionController_UpdateFollowerOffsets:
    /* Q14 sample * signed spacing, high WORD only; each ray has four offsets.
     * Shared translation updates root..D0A0; the four feet are aligned separately. */
    movea.l  #SineTable, a1
    movea.l  #CosineTable, a2
    moveq  #12, d0
    add.w  DuckBattalionController_PairOffsetY(a5), d0
    move.w  d0, (DuckBattalionController_FormationRecordA+DuckBattalionController_FollowerOffsetY).w
    move.w  d0, (DuckBattalionController_FormationRecordB+DuckBattalionController_FollowerOffsetY).w
    moveq  #4, d0
    add.w  DuckBattalionController_PairOffsetX(a5), d0
    move.w  d0, (DuckBattalionController_FormationRecordA+DuckBattalionController_FollowerOffsetX).w
    move.w  #0xffe8, d0
    add.w  DuckBattalionController_PairOffsetX(a5), d0
    move.w  d0, (DuckBattalionController_FormationRecordB+DuckBattalionController_FollowerOffsetX).w
    move.w  #0x4, (DuckBattalionController_MainBodyRecord+DuckBattalionController_FollowerOffsetX).w
    move.w  #0xffe9, (DuckBattalionController_MainBodyRecord+DuckBattalionController_FollowerOffsetY).w
    move.w  #0x14, (DuckBattalionController_LinkedBodyRecord+DuckBattalionController_FollowerOffsetX).w
    move.w  #0xffea, (DuckBattalionController_LinkedBodyRecord+DuckBattalionController_FollowerOffsetY).w
    moveq  #32, d0
    moveq  #16, d1
    move.w  DuckBattalionController_RayAngleA(a5), d2
    move.w  DuckBattalionController_RaySpacingA(a5), d3
    move.w  d0, (DuckBattalionController_RayABaseRecord+DuckBattalionController_FollowerOffsetX).w
    move.w  d1, (DuckBattalionController_RayABaseRecord+DuckBattalionController_FollowerOffsetY).w
    movea.w  #DuckBattalionController_RayABaseRecord+ObjectRecordSize, a0
    bsr.opt  DuckBattalionController_PlaceFourRayOffsets
    move.w  #0xfff8, d0
    move.w  #0x10, d1
    move.w  DuckBattalionController_RayAngleB(a5), d2
    move.w  DuckBattalionController_RaySpacingB(a5), d3
    move.w  d0, (DuckBattalionController_RayBBaseRecord+DuckBattalionController_FollowerOffsetX).w
    move.w  d1, (DuckBattalionController_RayBBaseRecord+DuckBattalionController_FollowerOffsetY).w
    movea.w  #DuckBattalionController_RayBBaseRecord+ObjectRecordSize, a0
DuckBattalionController_PlaceFourRayOffsets:
    move.w  d3, d4
    moveq  #2, d7
DuckBattalionController_PlaceFourAlongRayLoop:
    move.w  (a1, d2.w), d5
    move.w  (a2, d2.w), d6
    muls.w  d4, d5
    muls.w  d4, d6
    swap  d5
    swap  d6
    add.w  d1, d5
    add.w  d0, d6
    move.w  d5, DuckBattalionController_FollowerOffsetY(a0)
    move.w  d6, DuckBattalionController_FollowerOffsetX(a0)
    add.w  d3, d4
    lea.l  ObjectRecordSize(a0), a0
    dbra  d7, DuckBattalionController_PlaceFourAlongRayLoop
    move.w  d5, DuckBattalionController_FollowerOffsetY(a0)
    subi.w  #0x8, d6
    move.w  d6, DuckBattalionController_FollowerOffsetX(a0)
    rts
DuckBattalionController_AlignFollowerPairs:
    movea.w  #DuckBattalionController_RayAEndRecord, a0
    movea.w  #DuckBattalionController_RayAFootA, a1
    movea.w  #DuckBattalionController_RayAFootB, a2
    bsr.opt  DuckBattalionController_AlignFollowerPair
    movea.w  #DuckBattalionController_RayBEndRecord, a0
    movea.w  #DuckBattalionController_RayBFootA, a1
    movea.w  #DuckBattalionController_RayBFootB, a2
DuckBattalionController_AlignFollowerPair:
    move.w  recScreenX(a0), recScreenX(a1)
    subi.w  #0x10, recScreenX(a1)
    move.w  recScreenX(a0), recScreenX(a2)
    addi.w  #0xa, recScreenX(a2)
    move.w  recScreenY(a0), d0
    addi.w  #0x12, d0
    cmpi.w  #0x128, d0
    bmi.opt  DuckBattalionController_ClampFollowerPairY
    move.w  #0x128, d0
DuckBattalionController_ClampFollowerPairY:
    move.w  d0, recScreenY(a1)
    move.w  d0, recScreenY(a2)
    rts
DuckBattalionController_WriteBodyMappingsByOrbitPhase:
    move.l  #DuckBattalion_LinkedBodyAlternateFrame, DuckCtrl_Linked_MapFrame.w
    btst  #DuckCtrl_OrbitAltFrameBit, DuckBattalionController_RayAngleALowByte(a5)
    bne.opt  DuckBattalionController_WriteAlternateMainBodyMapping
    move.l  #DuckBattalion_MainBodyAlternateFrame, DuckCtrl_Main_MapFrame.w
    rts
DuckBattalionController_WriteAlternateMainBodyMapping:
    move.l  #DuckBattalion_MainBodyOrbitAlternateFrame, DuckCtrl_Main_MapFrame.w
    rts
DuckBattalionController_RollWhenPlayerRight:
    jsr  DeltaToNearerPlayer.l
    tst.w  d1
    bmi.opt  DuckBattalionController_ReturnPatternRollFailure
    bra.opt  DuckBattalionController_ReturnPatternRandomRoll
DuckBattalionController_RollWhenPlayerLeft:
    jsr  DeltaToNearerPlayer.l
    tst.w  d1
    bpl.opt  DuckBattalionController_ReturnPatternRollFailure
DuckBattalionController_ReturnPatternRandomRoll:
    move.w  RandomState.w, d0
    add.w  recScreenX(a5), d0
    andi.w  #0xf, d0
    rts
DuckBattalionController_ReturnPatternRollFailure:
    moveq  #1, d0
    rts
DuckBattalionController_SelectRightPatternContinuation:
    move.w  #DuckBattalionController_RayBEndRecord, DuckBattalionController_FormationAnchorRecord(a5)
    move.w  #0x11a, (DuckBattalionController_RayBEndRecord+recScreenY).w
    tst.w  DuckBattalionController_PatternBoundaryMode(a5)
    bne.opt  DuckBattalionController_RightPatternContinuationWithTimer
    tst.w  d1
    bpl.opt  DuckBattalionController_ReturnToRightConvergence
    cmpi.w  #0xff88, d1
    bmi.opt  DuckBattalionController_ReturnToRightConvergence
    cmpi.w  #0x90, recScreenX(a5)
    bmi.opt  DuckBattalionController_ReturnToRightConvergence
    bra.opt  DuckBattalionController_RetryRightPatternSelection
DuckBattalionController_RightPatternContinuationWithTimer:
    cmpi.w  #0x1a0, recScreenX(a5)
    bpl.opt  DuckBattalionController_RetryRightPatternSelection
DuckBattalionController_ReturnToRightConvergence:
    move.w  #DuckCtrl_Phase_ConvRight, DuckBattalionController_LifecyclePhase(a5)
    bra.w  DuckBattalionController_EmitFormationImpactFeedback
DuckBattalionController_RetryRightPatternSelection:
    subq.w  #0x4, DuckBattalionController_LifecyclePhase(a5)
    bra.w  DuckBattalionController_EmitFormationImpactFeedback
DuckBattalionController_SelectLeftPatternContinuation:
    move.w  #DuckBattalionController_RayBEndRecord, DuckBattalionController_FormationAnchorRecord(a5)
    move.w  #0x11a, (DuckBattalionController_RayBEndRecord+recScreenY).w
    tst.w  DuckBattalionController_PatternBoundaryMode(a5)
    bne.opt  DuckBattalionController_LeftPatternContinuationWithTimer
    tst.w  d1
    bpl.opt  DuckBattalionController_AdvanceLeftPatternSelection
    bra.opt  DuckBattalionController_ProceedToLeftConvergence
DuckBattalionController_LeftPatternContinuationWithTimer:
    cmpi.w  #0x1c0, recScreenX(a5)
    bmi.opt  DuckBattalionController_AdvanceLeftPatternSelection
DuckBattalionController_ProceedToLeftConvergence:
    move.w  #DuckCtrl_Phase_ConvLeft, DuckBattalionController_LifecyclePhase(a5)
    bra.w  DuckBattalionController_EmitFormationImpactFeedback
DuckBattalionController_AdvanceLeftPatternSelection:
    addq.w  #0x4, DuckBattalionController_LifecyclePhase(a5)
    bra.w  DuckBattalionController_EmitFormationImpactFeedback
DuckBattalionController_RollPatternWait:
    movea.l  #DuckBattalionController_PatternWaitByDifficulty, a0
    move.w  DifficultySetting.w, d0
    move.w  (a0, d0.w), d0
    move.w  RandomState.w, d1
    andi.w  #0xf, d1
    add.w  d1, d0
    move.w  d0, DuckBattalionController_PatternWaitCountdown(a5)
    rts

/*
 * Difficulty offsets 0/2/4/6 select this WORD wait base; add PRNG & $F.
 * This schedules the next pattern decision, not geometry or projectile spread.
 */
DuckBattalionController_PatternWaitByDifficulty:
    .2byte  0x0040,0x0028,0x0010,0x000C

DuckBattalionController_SetHorizontalPairFromFrameBit:
    moveq  #0, d5
    move.w  #0xfff0, d6
    moveq  #16, d7
    btst  #SceneFrame_4FrameToggleBit, SceneFrameCounter_LowByte.w
    bne.opt  DuckBattalionController_UseRaisedPairOffset
DuckBattalionController_UseCenteredPairOffset:
    move.w  #0x0, DuckBattalionController_PairOffsetX(a5)
    move.w  #0x0, DuckBattalionController_PairOffsetY(a5)
    bra.opt  DuckBattalionController_SpawnFormationProjectileEveryFourthFrame
DuckBattalionController_UseRaisedPairOffset:
    move.w  #0x5, DuckBattalionController_PairOffsetX(a5)
    move.w  #0xfffb, DuckBattalionController_PairOffsetY(a5)
    bra.opt  DuckBattalionController_SpawnFormationProjectileEveryFourthFrame
DuckBattalionController_SetRaisedPairFromFrameBit:
    moveq  #10, d5
    move.w  #0xffe8, d6
    moveq  #0, d7
    btst  #SceneFrame_4FrameToggleBit, SceneFrameCounter_LowByte.w
    beq.opt  DuckBattalionController_UseCenteredPairOffset
    move.w  #0x5, DuckBattalionController_PairOffsetX(a5)
    move.w  #0xffff, DuckBattalionController_PairOffsetY(a5)
    bra.w  DuckBattalionController_SpawnFormationProjectileEveryFourthFrame
DuckBattalionController_SpawnFormationProjectileEveryFourthFrame:
    move.w  SceneFrameCounter.w, d0
    andi.w  #0x3, d0
    bne.w  DuckBattalionController_ReturnAfterPhaseCheck
    btst  #SceneFrame_4FrameToggleBit, SceneFrameCounter_LowByte.w
    bne.opt  DuckBattalionController_SpawnFormationProjectileFromRecordB
    movea.w  #DuckBattalionController_FormationRecordA, a1
    bra.opt  DuckBattalionProjectile_SpawnNearSourceRecord
DuckBattalionController_SpawnFormationProjectileFromRecordB:
    movea.w  #DuckBattalionController_FormationRecordB, a1
DuckBattalionProjectile_SpawnNearSourceRecord:
    /* Only selector/profile/countdown/pose/integer XY are supplied. Old phase,
     * collision and both motion longs survive until activation writes them. */
    jsr  FindFreeRecord_D400.l
    bne.w  DuckBattalionController_ReturnAfterPhaseCheck
    move.w  #ObjectSelector_DuckBattalionProjectile, recType(a0)
    move.w  d5, DuckBattalionProjectile_LaunchProfileOffset(a0)
    move.w  #0x1, DuckBattalionProjectile_ActivationCountdown(a0)
    move.w  recScreenX(a1), recScreenX(a0)
    add.w  d6, recScreenX(a0)
    move.w  recScreenY(a1), recScreenY(a0)
    add.w  d7, recScreenY(a0)
    move.w  #RecControl_RenderMoving, recRenderState(a0)
    move.w  #0x546, recTileAttributes(a0)
    move.w  #SingleSprite_Size16x16, recSingleSpriteSizeAndLink(a0)
    move.w  #SingleSprite_Center16x16, recSingleSpriteOffsets(a0)
    move.b  #0xb6, d0
    jmp  SoundCommandQueue_Enqueue.l
DuckBattalionProjectile_SpawnFromControllerEveryFourthFrame:
    move.w  SceneFrameCounter.w, d0
    andi.w  #0x3, d0
    bne.w  DuckBattalionController_ReturnAfterPhaseTick
    btst  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    bne.opt  DuckBattalionController_ContinueSelfSpawnWithRandomOffset
    addi.w  #0x14, d5
    eori.w  #0xffff, d6
    addq.w  #0x1, d6
DuckBattalionController_ContinueSelfSpawnWithRandomOffset:
    movea.w  a5, a1
    move.b  RandomState.w, d0
    andi.w  #0x7, d0
    add.w  d0, d6
    move.b  RandomState_Byte1.w, d0
    andi.w  #0x7, d0
    add.w  d0, d7
    bra.w  DuckBattalionProjectile_SpawnNearSourceRecord
DuckBattalionController_BounceAtFloor:
    tst.w  DuckBattalionController_RootBounceBudget(a5)
    bmi.w  DuckBattalionController_ReturnAfterBounceMotion
    btst  #SceneFrame_ParityBit, SceneFrameCounter_LowByte.w
    bne.opt  DuckBattalionController_SetBounceRenderFlag
    bclr  #RecControl_RenderEnabledBit, recRenderState(a5)
    bra.opt  DuckBattalionController_ContinueBounceMotion
DuckBattalionController_SetBounceRenderFlag:
    bset  #RecControl_RenderEnabledBit, recRenderState(a5)
DuckBattalionController_ContinueBounceMotion:
    jsr  RequestSoundCAEveryEighthFrame.l
    addi.l  #0x4000, recMotionY(a5)
    bmi.opt  DuckBattalionController_SpawnBounceParticleOrContinue
    cmpi.w  #0x124, recScreenY(a5)
    bmi.opt  DuckBattalionController_SpawnBounceParticleOrContinue
    move.w  #0xa, ScreenShakeXCountdown.w
    move.l  #-0x34000, recMotionY(a5)
    subq.w  #0x1, DuckBattalionController_RootBounceBudget(a5)
    bpl.opt  DuckBattalionController_SpawnBounceParticleOrContinue
    move.w  #RecControl_Hidden, recRenderState(a5)
DuckBattalionController_SpawnBounceParticleOrContinue:
    btst  #SceneFrame_ParityBit, SceneFrameCounter_LowByte.w
    bne.opt  DuckBattalionController_ReturnAfterBounceMotion
    jsr  FindFreeRecord_D400.l
    bne.opt  DuckBattalionController_ReturnAfterBounceMotion
    move.w  #ObjectSelector_ScriptedAppearance, recType(a0)
    move.l  #AppearanceScript_BurstPal0, AppearanceRecord_ScriptCursor(a0)
    move.b  RandomState.w, d0
    andi.w  #0x3f, d0
    subi.w  #0x1f, d0
    add.w  recScreenX(a5), d0
    move.w  d0, recScreenX(a0)
    move.b  RandomState.w, d0
    andi.w  #0x3f, d0
    subi.w  #0x1f, d0
    add.w  recScreenY(a5), d0
    move.w  d0, recScreenY(a0)
    move.w  #0x8000, recMotionXFraction(a0)
    move.w  #0xfffe, recMotionY(a0)
DuckBattalionController_ReturnAfterBounceMotion:
    rts
/* @input A5.l $03A0 projectile; +48 profile offset 0/10/20/30, phase zero waits
 * @trash A0 D0 D1
 * @preserve D2 D3 D4 D5 D6 D7 A1 A2 A3 A4 A5 A6
 * @effect record pose, integer velocity, collision/damage and appearance conversion
 * @note delayed birth retains phase/motion fractions; activation adds integer XY
 *       after the frame's ordinary motion pass; X cull wins over collision
 * @note no allocation/queue/hardware; SP balanced, no public CCR result
 */
DuckBattalionProjectile_Update:
    tst.w  DuckBattalionProjectile_LifecyclePhase(a5)
    bne.opt  DuckBattalionProjectile_UpdateActiveFlight
    subq.w  #0x1, DuckBattalionProjectile_ActivationCountdown(a5)
    bpl.w  DuckBattalionProjectile_ReturnWithinBounds
    addq.w  #0x4, DuckBattalionProjectile_LifecyclePhase(a5)
    movea.l  #DuckBattalionProjectile_LaunchProfiles, a0
    move.w  DuckBattalionProjectile_LaunchProfileOffset(a5), d0
    ext.l  d0
    adda.l  d0, a0
    move.w  (a0)+, recTileAttributes(a5)
    move.w  (a0)+, recSingleSpriteSizeAndLink(a5)
    move.w  (a0)+, recSingleSpriteOffsets(a5)
    move.w  (a0)+, d0
    move.w  (a0)+, d1
    move.w  d0, recMotionX(a5)
    move.w  d1, recMotionY(a5)
    add.w  d0, recScreenX(a5)
    add.w  d1, recScreenY(a5)
    move.b  #(1<<CollisionList3Bit), recCollisionMembership(a5)
    move.l  #RecBounds(-4, 4, -4, 4), recSecondaryBoundsLocalTop(a5)
    move.w  #0x3, recDamage(a5)
DuckBattalionProjectile_UpdateActiveFlight:
    cmpi.w  #0x80, recScreenX(a5)
    bmi.opt  DuckBattalionProjectile_RetireOffscreen
    cmpi.w  #0x1c0, recScreenX(a5)
    bpl.opt  DuckBattalionProjectile_RetireOffscreen
    btst  #CollisionStatus_Damage3TargetBit, recCollisionStatus(a5)
    bne.opt  DuckBattalionProjectile_EnterDebrisLifecycle
    cmpi.w  #0x129, recScreenY(a5)
    bmi.opt  DuckBattalionProjectile_ReturnWithinBounds
DuckBattalionProjectile_EnterDebrisLifecycle:
    move.w  #ObjectSelector_ScriptedAppearance, recType(a5)
    move.l  #AppearanceScript_ImpactFlashPal0Fast, AppearanceRecord_ScriptCursor(a5)
    move.w  #0x0, DuckBattalionProjectile_LifecyclePhase(a5)
    move.b  #CollisionMembership_None, recCollisionMembership(a5)
    move.w  #0x0, recMotionX(a5)
    move.w  #0xfffd, recMotionY(a5)
DuckBattalionProjectile_ReturnWithinBounds:
    rts
DuckBattalionProjectile_RetireOffscreen:
    move.w  #RecControl_Retire, recRenderState(a5)
    rts

/* Four ten-byte rows: tile attributes, SAT size/link, signed packed offsets,
 * then signed integer X/Y velocity. Fractions are not part of the profile. */
DuckBattalionProjectile_LaunchProfiles:
    .2byte  0x0C9A,0x0500,0xF8F8,0xFFFA,0x0006 /* offset 0: down-left */
    .2byte  0x048A,0x0800,0xF6FC,0xFFF8,0x0000 /* offset 10: left */
    .2byte  0x049A,0x0500,0xF8F8,0x0006,0x0006 /* offset 20: down-right */
    .2byte  0x048A,0x0800,0xF6FC,0x0008,0x0000 /* offset 30: right */

/* @input A5.l D0A0 in-place $03A4 body; phase $00..$2C step 4
 * @input retained render/base, phase timer, XY fractions and collision-policy bits
 * @trash A0 A1 A2 D0 D1 D2 D5 D6 D7
 * @preserve D3 D4 A3 A4 A5 A6
 * @effect record/contact, D400 appearances, DFA0 burst setup and command variants
 * @effect banner, shake/sound; defeat awards packed BCD 3210 and arms ascent exit
 * @note shared +5A flash epilogue can override phase rendering; PRNG read only
 * @note scheduler culls phase $2C; no stage-clear/DMA/hardware write, SP balanced
 * @note no public CCR result
 */
DuckBattalionDetachedBody_Update:
    bsr.opt  DuckBattalionDetachedBody_Setup
    jmp  SmashDaisaku_PostUpdate.l
DuckBattalionDetachedBody_Setup:
    move.w  recVitality(a5), d0
    bpl.opt  DuckBattalionDetachedBody_ClampScreenXMinimum
    move.l  #0x3210, d0 /* 3,210 pts (BCD) */
    jsr  AwardScore.l
    move.l  #DuckBattalionDetachedBody_ImpactFrame, recMappingFrame(a5)
    move.w  #0x40, DuckBattalionDetachedBody_DefeatRiseTimer(a5)
    move.w  recScreenY(a5), DuckBattalionDetachedBody_TargetGroundY(a5)
    clr.w  recVitality(a5)
    clr.b  recCollisionMembership(a5)
    clr.w  DuckBattalionDetachedBody_VisibilityCountdown(a5)
    btst  #DuckBody_BounceDamagedBit, DuckBattalionDetachedBody_RecordFlags(a5)
    bne.opt  DuckBattalionDetachedBody_StartDefeatHoldInAir
    move.w  #DuckBattalionDetachedBody_Phase_LandAndReset, DuckBattalionDetachedBody_LifecyclePhase(a5)
    move.l  #-0x20000, recMotionY(a5)
    move.l  #0x18000, recMotionX(a5)
    bset  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    bra.w  DuckBattalionDetachedBody_DispatchLifecyclePhase
DuckBattalionDetachedBody_StartDefeatHoldInAir:
    move.w  #DuckBattalionDetachedBody_Phase_HoldInAir, DuckBattalionDetachedBody_LifecyclePhase(a5)
    clr.l  recMotionY(a5)
    clr.l  recMotionX(a5)
    bra.w  DuckBattalionDetachedBody_DispatchLifecyclePhase
DuckBattalionDetachedBody_ClampScreenXMinimum:
    cmpi.w  #0x88, recScreenX(a5)
    bpl.opt  DuckBattalionDetachedBody_ClampScreenXMaximum
    move.w  #0x89, recScreenX(a5)
DuckBattalionDetachedBody_ClampScreenXMaximum:
    cmpi.w  #0x1b8, recScreenX(a5)
    bmi.opt  DuckBattalionDetachedBody_ProcessCollisionStatus
    move.w  #0x1b7, recScreenX(a5)
DuckBattalionDetachedBody_ProcessCollisionStatus:
    btst  #CollisionStatus_Damage2SubjectBit, recCollisionStatus(a5)
    beq.w  DuckBattalionDetachedBody_CheckSecondaryCollision
    btst  #DuckBattalionDetachedBody_Flags_ReactingBit, DuckBattalionDetachedBody_RecordFlags(a5)
    bne.w  DuckBattalionDetachedBody_CheckSecondaryCollision
    bclr  #CollisionPolicy_ReceivedAttackTagBit, recCollisionPolicy(a5)
    bne.opt  DuckBattalionDetachedBody_ApplyCollisionImpact
    btst  #DuckBody_BounceDamagedBit, DuckBattalionDetachedBody_RecordFlags(a5)
    beq.opt  DuckBattalionDetachedBody_CheckSecondaryCollision
    subq.w  #0x1, DuckBattalionDetachedBody_ContactReactionCounter(a5)
    bmi.opt  DuckBattalionDetachedBody_ApplyCollisionImpact
    move.l  #DuckBattalionDetachedBody_ImpactFrame, recMappingFrame(a5)
    move.w  #DuckBody_Phase_PostAtkWait, DuckBattalionDetachedBody_LifecyclePhase(a5)
    bset  #DuckBattalionDetachedBody_Flags_ReactingBit, DuckBattalionDetachedBody_RecordFlags(a5)
    move.w  #0x3, DuckBody_HitRespTimer(a5)
    clr.l  recMotionX(a5)
    bra.w  DuckBattalionDetachedBody_DispatchLifecyclePhase
DuckBattalionDetachedBody_ApplyCollisionImpact:
    move.l  #DuckBattalionDetachedBody_ImpactFrame, recMappingFrame(a5)
    move.b  #0xac, d0
    jsr  SoundCommandQueue_Enqueue.l
    jsr  SharedCombat_LoadVisibilityDuration.l
    move.w  #0x6, DuckBattalionDetachedBody_ContactReactionCounter(a5)
    move.w  #DuckBody_Phase_LandReturn, DuckBattalionDetachedBody_LifecyclePhase(a5)
    bset  #DuckBattalionDetachedBody_Flags_ReactingBit, DuckBattalionDetachedBody_RecordFlags(a5)
    move.l  #-0x38000, recMotionY(a5)
    btst  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    beq.opt  DuckBattalionDetachedBody_SetCollisionMotionLeft
    move.l  #0x23000, recMotionX(a5)
    bra.opt  DuckBattalionDetachedBody_DispatchLifecyclePhase
DuckBattalionDetachedBody_SetCollisionMotionLeft:
    move.l  #-0x23000, recMotionX(a5)
    bra.opt  DuckBattalionDetachedBody_DispatchLifecyclePhase
DuckBattalionDetachedBody_CheckSecondaryCollision:
    bclr  #CollisionPolicy_HeldBit, recCollisionPolicy(a5)
    beq.opt  DuckBattalionDetachedBody_DispatchLifecyclePhase
    move.l  #DuckBattalionDetachedBody_ImpactFrame, recMappingFrame(a5)
    move.w  #DuckBody_Phase_WaitHit, DuckBattalionDetachedBody_LifecyclePhase(a5)
    move.l  #0x0, recMotionX(a5)
    move.l  #0x0, recMotionY(a5)
    bclr  #DuckBattalionDetachedBody_Flags_ReactingBit, DuckBattalionDetachedBody_RecordFlags(a5)
    move.b  #CollisionMembership_None, recCollisionMembership(a5)
    bra.w  DuckBattalionDetachedBody_DispatchLifecyclePhase
DuckBattalionDetachedBody_DispatchLifecyclePhase:
    movea.w  DuckBattalionDetachedBody_LifecyclePhase(a5), a0
    movea.l  DuckBattalionDetachedBody_LifecyclePhaseTable(pc, a0.w), a0
    jmp  (a0)

DuckBattalionDetachedBody_LifecyclePhaseTable:
    .4byte  DuckBattalionDetachedBody_InitializeCombatant /* phase $00 */
    .4byte  DuckBattalionDetachedBody_ChooseAttackOrLeap /* phase $04 */
    .4byte  DuckBattalionDetachedBody_HoldInAir /* phase $08 */
    .4byte  DuckBattalionDetachedBody_DescendAndSpawnDebris /* phase $0C */
    .4byte  DuckBattalionDetachedBody_WaitAfterAttack /* phase $10 */
    .4byte  DuckBattalionDetachedBody_LandAndReturnToAttack /* phase $14 */
    .4byte  DuckBattalionDetachedBody_WaitForCollisionResponse /* phase $18 */
    .4byte  DuckBattalionDetachedBody_BounceAndApplyDamage /* phase $1C */
    .4byte  DuckBattalionDetachedBody_LandAndReset /* phase $20 */
    .4byte  DuckBattalionDetachedBody_FireSpawnPattern /* phase $24 */
    .4byte  DuckBattalionDetachedBody_AimAndSpawn /* phase $28 */
    .4byte  DuckBattalionDetachedBody_SpawnDebris /* phase $2C */

/* Phase $24/$28 use the same +$48 storage as the intro and airborne phases,
 * but their writes are attack cadence, not a global object timer. */

DuckBattalionDetachedBody_InitializeCombatant:
    addq.w  #0x4, DuckBattalionDetachedBody_LifecyclePhase(a5)
    move.w  #0xffff, DuckBattalionDetachedBody_VisibilityCountdown(a5)
    move.w  #0x6, DuckBattalionDetachedBody_ContactReactionCounter(a5)
    move.b  #DuckBody_Flags_BounceDmg, DuckBattalionDetachedBody_RecordFlags(a5)
    move.b  #(1<<CollisionList2Bit|1<<CollisionList6Bit), recCollisionMembership(a5)
    move.l  #RecBounds(-16, 16, -8, 8), recPrimaryBoundsLocalTop(a5)
    move.w  #0x33b, recVitality(a5)
    move.w  #BannerMode_BossBarBegin, BannerMode.w
    move.w  a5, BannerBossRecord.w
    move.l  #DuckBattalion_LinkedBodySettledFrame, recMappingFrame(a5)
    rts
DuckBattalionDetachedBody_ChooseAttackOrLeap:
    move.b  #DuckBody_Flags_BounceDmg, DuckBattalionDetachedBody_RecordFlags(a5)
    subq.w  #0x1, DuckBattalionDetachedBody_IntroDecisionTimer(a5)
    bpl.opt  DuckBattalionDetachedBody_ReturnAfterAttackDecision
    jsr  SmashDaisaku_UpdateFacingFromTarget.l
    btst  #0x0, RandomState_Byte1.w
    bne.opt  DuckBattalionDetachedBody_SelectFireAttack
    move.w  #DuckBattalionDetachedBody_Phase_AimAndSpawn, DuckBattalionDetachedBody_LifecyclePhase(a5)
    move.w  #0x18, DuckBattalionDetachedBody_AimBurstTimer(a5)
    rts
DuckBattalionDetachedBody_SelectFireAttack:
    move.w  #DuckBody_Phase_FireSpawn, DuckBattalionDetachedBody_LifecyclePhase(a5)
    move.l  #DuckBattalionDetachedBody_FireAttackFrame, recMappingFrame(a5)
    move.b  #DuckBody_Flags_Clear, DuckBattalionDetachedBody_RecordFlags(a5)
    move.l  #-0x53000, recMotionY(a5)
    tst.w  d1
    bpl.opt  DuckBattalionDetachedBody_SetRightwardLeapMotion
    move.l  #-0x24000, recMotionX(a5)
    rts
DuckBattalionDetachedBody_SetRightwardLeapMotion:
    move.l  #0x24000, recMotionX(a5)
DuckBattalionDetachedBody_ReturnAfterAttackDecision:
    rts
DuckBattalionDetachedBody_HoldInAir:
    subq.w  #0x1, DuckBattalionDetachedBody_AirborneHoldTimer(a5)
    bpl.opt  DuckBattalionDetachedBody_HoldAirbornePosition
    move.w  DuckBattalionDetachedBody_TargetGroundY(a5), recScreenY(a5)
    move.w  #RecControl_RenderPacked|RecControl_TimedMapping, recRenderState(a5)
    move.l  #DuckBattalionDetachedBody_AirborneDescentAnimation, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    addq.w  #0x4, DuckBattalionDetachedBody_LifecyclePhase(a5)
    move.w  #0x20, DuckBattalionDetachedBody_DescentDebrisTimer(a5)
    rts
DuckBattalionDetachedBody_HoldAirbornePosition:
    btst  #SceneFrame_ParityBit, SceneFrameCounter_LowByte.w
    bne.opt  DuckBattalionDetachedBody_ApplyAirborneFrameOffset
    move.w  #0x240, recScreenY(a5)
    rts
DuckBattalionDetachedBody_ApplyAirborneFrameOffset:
    move.w  DuckBattalionDetachedBody_TargetGroundY(a5), d0
    btst  #SceneFrame_2FrameToggleBit, SceneFrameCounter_LowByte.w
    beq.opt  DuckBattalionDetachedBody_StoreAirborneScreenY
    subq.w  #0x3, d0
DuckBattalionDetachedBody_StoreAirborneScreenY:
    move.w  d0, recScreenY(a5)
    rts
DuckBattalionDetachedBody_DescendAndSpawnDebris:
    subq.w  #0x1, DuckBattalionDetachedBody_DescentDebrisTimer(a5)
    bpl.w  DuckBattalionController_ReturnAfterPhaseTick
    move.w  #DuckBattalionDetachedBody_Phase_SpawnDebris, DuckBattalionDetachedBody_LifecyclePhase(a5)
    move.l  #DuckBattalionDetachedBody_ImpactFrame, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    move.w  #RecControl_RenderPacked|RecControl_ApplyMotionY|RecControl_CullOutsideExtendedBounds|RecControl_CameraLinked, recRenderState(a5)
    move.w  #0xfff8, recMotionY(a5)
    movea.w  #DuckBattalionDetachedBody_BurstSetupRecord, a0
    move.w  #ObjectSelector_SevenChildBurstSetup, recType(a0)
    clr.w  recRenderState(a0)
    clr.w  recState(a0)
    move.w  recScreenX(a5), recScreenX(a0)
    move.w  recScreenY(a5), recScreenY(a0)
    addi.w  #0x10, recScreenY(a0)
    move.w  #0x10, ScreenShakeXCountdown.w
    move.b  #0xa5, d0
    jsr  SoundCommandQueue_Enqueue.l
    jmp  FinalStageSceneRecords_ApplyVariantC.l
DuckBattalionDetachedBody_SpawnDebris:
    jsr  FindFreeRecord_D400.l
    bne.opt  DuckBattalionDetachedBody_ReturnAfterDebrisSpawnAttempt
    move.w  #ObjectSelector_ScriptedAppearance, recType(a0)
    move.l  #AppearanceScript_SmokePuffPal3Short, AppearanceRecord_ScriptCursor(a0)
    move.w  RandomState.w, d0
    andi.w  #0x3, d0
    subq.w  #0x2, d0
    add.w  recScreenX(a5), d0
    move.w  d0, recScreenX(a0)
    move.w  recScreenY(a5), recScreenY(a0)
    move.w  #0xffff, recMotionY(a0)
DuckBattalionDetachedBody_ReturnAfterDebrisSpawnAttempt:
    rts
DuckBattalionDetachedBody_LandAndReset:
    addi.l  #0x3800, recMotionY(a5)
    bmi.w  DuckBattalionController_ReturnAfterPhaseTick
    cmpi.w  #0x120, recScreenY(a5)
    bmi.w  DuckBattalionController_ReturnAfterPhaseTick
    move.w  #0x120, recScreenY(a5)
    clr.l  recMotionX(a5)
    clr.l  recMotionY(a5)
    move.w  #DuckBattalionDetachedBody_Phase_HoldInAir, DuckBattalionDetachedBody_LifecyclePhase(a5)
    move.w  recScreenY(a5), DuckBattalionDetachedBody_TargetGroundY(a5)
    move.w  #0x40, DuckBody_LandRecovTimer(a5)
    rts
DuckBattalionDetachedBody_WaitAfterAttack:
    subq.w  #0x1, DuckBody_AtkRecovTimer(a5)
    bpl.opt  DuckBattalionDetachedBody_ReturnFromAttackRecovery
DuckBattalionDetachedBody_ResetToAttackDecision:
    move.w  #DuckBody_Phase_ChooseAct, DuckBattalionDetachedBody_LifecyclePhase(a5)
    move.w  #0xffff, DuckBattalionDetachedBody_IntroDecisionTimer(a5)
    move.b  #DuckBody_Flags_BounceDmg, DuckBattalionDetachedBody_RecordFlags(a5)
    move.l  #DuckBattalion_LinkedBodySettledFrame, recMappingFrame(a5)
DuckBattalionDetachedBody_ReturnFromAttackRecovery:
    rts
DuckBattalionDetachedBody_FireSpawnPattern:
    move.w  SceneFrameCounter.w, d0
    andi.w  #0x3f, d0
    bne.opt  DuckBattalionDetachedBody_CheckFirePatternConditions
    jsr  SmashDaisaku_UpdateFacingFromTarget.l
DuckBattalionDetachedBody_CheckFirePatternConditions:
    tst.w  DifficultySetting.w
    beq.opt  DuckBattalionDetachedBody_SeedAttackCountdown
    cmpi.w  #0x102, recScreenY(a5)
    bpl.opt  DuckBattalionDetachedBody_SeedAttackCountdown
    cmpi.w  #Difficulty_Hard, DifficultySetting.w
    bpl.opt  DuckBattalionDetachedBody_SpawnFireBurst
    btst  #0x7, recMotionY(a5)
    bne.opt  DuckBattalionDetachedBody_SeedAttackCountdown
DuckBattalionDetachedBody_SpawnFireBurst:
    moveq  #0, d5
    moveq  #-40, d6
    moveq  #6, d7
    bsr.w  DuckBattalionProjectile_SpawnFromControllerEveryFourthFrame
/* Frame masking paces births; this shared countdown is seeded on every call. */
DuckBattalionDetachedBody_SeedAttackCountdown:
    move.w  #0x14, DuckBody_AtkDelaySeed(a5)
DuckBattalionDetachedBody_LandAndReturnToAttack:
    addi.l  #0x3800, recMotionY(a5)
    bmi.w  DuckBattalionController_ReturnAfterPhaseTick
    cmpi.w  #0x120, recScreenY(a5)
    bmi.w  DuckBattalionController_ReturnAfterPhaseTick
    move.l  #0x0, recMotionX(a5)
    move.l  #0x0, recMotionY(a5)
    move.w  #0x120, recScreenY(a5)
    bra.w  DuckBattalionDetachedBody_ResetToAttackDecision
DuckBattalionDetachedBody_WaitForCollisionResponse:
    bclr  #CollisionPolicy_HeldBit, recCollisionPolicy(a5)
    bne.opt  DuckBattalionDetachedBody_ReturnWhileCollisionPolicyActive
    addq.w  #0x4, DuckBattalionDetachedBody_LifecyclePhase(a5)
    move.w  #0x1, DuckBody_HitRespTimer(a5)
    btst  #0x7, recMotionX(a5)
    beq.opt  DuckBattalionDetachedBody_SetCollisionTileOrientation
    bclr  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    rts
DuckBattalionDetachedBody_SetCollisionTileOrientation:
    bset  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
DuckBattalionDetachedBody_ReturnWhileCollisionPolicyActive:
    rts
DuckBattalionDetachedBody_BounceAndApplyDamage:
    addi.l  #0x3800, recMotionY(a5)
    bmi.opt  DuckBattalionDetachedBody_ReturnDuringBounceDescent
    cmpi.w  #0x120, recScreenY(a5)
    bmi.opt  DuckBattalionDetachedBody_ReturnDuringBounceDescent
    move.l  #0x0, recMotionX(a5)
    subq.w  #0x1, DuckBattalionDetachedBody_BounceDamageTimer(a5)
    bmi.opt  DuckBattalionDetachedBody_CompleteBounceDamage
    move.l  #-0x28000, recMotionY(a5)
    jmp  SharedCombat_LoadVisibilityDuration.l
DuckBattalionDetachedBody_CompleteBounceDamage:
    move.w  #DuckBody_Phase_ChooseAct, DuckBattalionDetachedBody_LifecyclePhase(a5)
    move.l  #0x0, recMotionY(a5)
    subi.w  #0x126, recVitality(a5)
    move.b  #(1<<CollisionList2Bit|1<<CollisionList6Bit), recCollisionMembership(a5)
    bclr  #DuckBattalionDetachedBody_Flags_ReactingBit, DuckBattalionDetachedBody_RecordFlags(a5)
    bset  #DuckBody_BounceDamagedBit, DuckBattalionDetachedBody_RecordFlags(a5)
    move.w  #0x120, recScreenY(a5)
    move.l  #DuckBattalion_LinkedBodySettledFrame, recMappingFrame(a5)
DuckBattalionDetachedBody_ReturnDuringBounceDescent:
    rts
DuckBattalionDetachedBody_AimAndSpawn:
    jsr  SmashDaisaku_UpdateFacingFromTarget.l
    subq.w  #0x1, DuckBattalionDetachedBody_AimBurstTimer(a5)
    bpl.opt  DuckBattalionDetachedBody_ContinueAimBurst
    move.w  #DuckBody_Phase_ChooseAct, DuckBattalionDetachedBody_LifecyclePhase(a5)
    move.w  #0x20, DuckBattalionDetachedBody_IntroDecisionTimer(a5)
    rts
DuckBattalionDetachedBody_ContinueAimBurst:
    moveq  #10, d5
    move.w  #0xffdc, d6
    move.w  #0xfff2, d7
    bra.w  DuckBattalionProjectile_SpawnFromControllerEveryFourthFrame
