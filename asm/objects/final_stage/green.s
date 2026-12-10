/* MODULE OWNERSHIP */
/* @module linked_combat_attached_body_family $05C94A $05E58E */
/* @region m68k_code linked_combat_controller_update $05C94A $05CB66 */
/* @region pointer_table linked_combat_lifecycle_phase_table $05CB66 $05CC02 */
/* @region m68k_code linked_combat_lifecycle_phases $05CC02 $05D9C8 */
/* @region structured_data linked_combat_step_pair_by_timer $05D9C8 $05D9D0 */
/* @region m68k_code linked_combat_late_lifecycle_phases $05D9D0 $05DF56 */
/* @region structured_data linked_combat_timer_by_difficulty $05DF56 $05DF66 */
/* @region m68k_code linked_combat_body_spawn_helpers $05DF66 $05DFFC */
/* @region structured_data linked_combat_spread_mask_by_difficulty $05DFFC $05E00C */
/* @region m68k_code linked_combat_fan_and_attached_body_handlers $05E00C $05E350 */
/* @region pointer_table falling_debris_anchor_lifecycle_phase_table $05E350 $05E368 */
/* @region m68k_code falling_debris_anchor_lifecycle_phases $05E368 $05E516 */
/* @region structured_data falling_debris_anchor_placement_script $05E516 $05E54A */
/* @region m68k_code falling_debris_anchor_late_lifecycle_phases $05E54A $05E58E */
/* @external AwardScore $0035D6 */
/* @external AppearanceScript_ImpactFlashPal0 $0565D4 */
/* @external AppearanceScript_BurstPal3 $05663A */
/* @external AppearanceScriptStep_LinkedCombatAttachedBodyFamily_01 $0566E0 */
/* @external CosineTable $0297FC */
/* @external DeltaToNearerPlayer $029F7A */
/* @external FindFreeRecord_D400 $055FC0 */
/* @external MapCollision_SettleVerticalAtYOffset $029B82 */
/* @external SmashDaisaku_PostUpdate $030CF4 */
/* @external LinkedArenaCombatPhaseController_LoadDifficultyLandingHeight $04F528 */
/* @external PaletteFade_SetTargetAndStep $00369E */
/* @external SineTable $02977C */
/* @external FinalStageSceneRecords_RetireExceptSelectorPair $0500E6 */
/* @external SoundCommandQueue_Enqueue $003196 */
/* @external SharedCommandDescendingLinkedCombat_ActiveAnimation $0E26FA */
/* @external SharedCommandDescendingLinkedCombat_InitialAnimation $0E26D2 */
/* @external PackedSpriteAnimation_SharedGreenNeutralDescent $0E1C6C */
/* @external PackedSpriteAnimation_SharedGreenDescendLaunch $0E1D60 */
/* @external PackedSpriteAnimation_SharedGreenLandingFall $0E1C46 */
/* @external PackedSpriteAnimation_SharedGreenIdleHold $0E1CA8 */
/* @external PackedSpriteAnimation_LinkedCombatAttachedBodyFamily_11 $0E20CC */
/* @external PackedSpriteAnimation_LinkedCombatAttachedBodyFamily_12 $0E20E6 */
/* @external PackedSpriteAnimation_LinkedCombatAttachedBodyFamily_03 $0E1D24 */
/* @external PackedSpriteAnimation_LinkedCombatAttachedBodyFamily_14 $0E2170 */
/* @external PackedSpriteAnimation_LinkedCombatAttachedBodyFamily_13 $0E2100 */
/* @external PackedSpriteAnimation_LinkedCombatAttachedBodyFamily_05 $0E1E96 */
/* @external PackedSpriteAnimation_LinkedCombatAttachedBodyFamily_10 $0E20B2 */
/* @external PackedSpriteAnimation_LinkedCombatAttachedBodyFamily_08 $0E1FE0 */
/* @external PackedSpriteAnimation_LinkedCombatAttachedBodyFamily_01 $0E1CC8 */
/* @external PackedSpriteAnimation_LinkedCombatAttachedBodyFamily_02 $0E1D04 */
/* @external PackedSpriteAnimation_LinkedCombatAttachedBodyFamily_06 $0E1EEE */
/* @external PackedSpriteAnimation_LinkedCombatAttachedBodyFamily_07 $0E1F82 */
/* @external PackedSpriteAnimation_LinkedCombatAttachedBodyFamily_04 $0E1E2E */
/* @external PackedSpriteAnimation_LinkedCombatAttachedBodyFamily_09 $0E2058 */
/* @external PackedSpriteFrame_LinkedCombatAttachedBodyFamily_03 $0E1DD6 */
/* @external PackedSpriteFrame_LinkedCombatAttachedBodyFamily_02 $0E1DC4 */
/* @external PackedSpriteFrame_LinkedCombatAttachedBodyFamily_01 $0E1DB2 */
/* @external PackedSpriteFrame_LinkedCombatAttachedBodyFamily_05 $0E1E0A */
/* @external PackedSpriteFrame_LinkedCombatAttachedBodyFamily_06 $0E1E1C */
/* @external PackedSpriteFrame_LinkedCombatAttachedBodyFamily_04 $0E1DF8 */
/* @external PackedSpriteFrame_LinkedCombatAttachedBodyFamily_10 $0E2190 */
/* @external PackedSpriteFrame_LinkedCombatAttachedBodyFamily_11 $0E219C */
/* @external PackedSpriteFrame_LinkedCombatAttachedBodyFamily_09 $0E209A */
/* @external PackedSpriteFrame_LinkedCombatAttachedBodyFamily_07 $0E2046 */
/* @external PackedSpriteFrame_LinkedCombatAttachedBodyFamily_08 $0E2060 */
/* END MODULE OWNERSHIP */
/*
 * Green, Final Stage: the C980 command controller creates $0564 at CB60
 * after the backdrop sequence. The $039B44 banner list names GREEN.
 * CB60 owns fixed DE80/DEE0 collision attachments and D400 fan/trail children.
 * Thirty-nine combat states include player capture/throw and the true defeat
 * chain $8C..$98. Defeat installs $0604 in the preceding CB00 slot, whose six
 * states drop the piece, flash/fade and finally retire both fixed records.
 * Common tiles supply entry/effects; CommandStream_BackdropTiles supplies
 * combat poses. Shared facing and appearance interfaces remain independently
 * reusable; source-unrooted fall/escape variants retain bounded behavior.
 */

    .section .rom.linked_combat_attached_body_family,"ax",@progbits

    .global LinkedCombatController_FaceTargetHorizontally
    .global LinkedCombatController_Update
    .global AttachedBodyEmitter_Update
    .global AttachedBodyFollower_Update
    .global EscapingDebris_Update
    .global FallingDebrisAnchorController_Update

    .extern AwardScore
    .extern AppearanceScript_ImpactFlashPal0
    .extern AppearanceScript_BurstPal3
    .extern AppearanceScriptStep_LinkedCombatAttachedBodyFamily_01
    .extern CosineTable
    .extern DeltaToNearerPlayer
    .extern FindFreeRecord_D400
    .extern MapCollision_SettleVerticalAtYOffset
    .extern SmashDaisaku_PostUpdate
    .extern LinkedArenaCombatPhaseController_LoadDifficultyLandingHeight
    .extern PaletteFade_SetTargetAndStep
    .extern SineTable
    .extern FinalStageSceneRecords_RetireExceptSelectorPair
    .extern SoundCommandQueue_Enqueue
    .extern SharedCommandDescendingLinkedCombat_ActiveAnimation
    .extern SharedCommandDescendingLinkedCombat_InitialAnimation
    .extern PackedSpriteAnimation_SharedGreenNeutralDescent
    .extern PackedSpriteAnimation_SharedGreenDescendLaunch
    .extern PackedSpriteAnimation_SharedGreenLandingFall
    .extern PackedSpriteAnimation_SharedGreenIdleHold
    .extern PackedSpriteAnimation_LinkedCombatAttachedBodyFamily_11
    .extern PackedSpriteAnimation_LinkedCombatAttachedBodyFamily_12
    .extern PackedSpriteAnimation_LinkedCombatAttachedBodyFamily_03
    .extern PackedSpriteAnimation_LinkedCombatAttachedBodyFamily_14
    .extern PackedSpriteAnimation_LinkedCombatAttachedBodyFamily_13
    .extern PackedSpriteAnimation_LinkedCombatAttachedBodyFamily_05
    .extern PackedSpriteAnimation_LinkedCombatAttachedBodyFamily_10
    .extern PackedSpriteAnimation_LinkedCombatAttachedBodyFamily_08
    .extern PackedSpriteAnimation_LinkedCombatAttachedBodyFamily_01
    .extern PackedSpriteAnimation_LinkedCombatAttachedBodyFamily_02
    .extern PackedSpriteAnimation_LinkedCombatAttachedBodyFamily_06
    .extern PackedSpriteAnimation_LinkedCombatAttachedBodyFamily_07
    .extern PackedSpriteAnimation_LinkedCombatAttachedBodyFamily_04
    .extern PackedSpriteAnimation_LinkedCombatAttachedBodyFamily_09
    .extern PackedSpriteFrame_LinkedCombatAttachedBodyFamily_03
    .extern PackedSpriteFrame_LinkedCombatAttachedBodyFamily_02
    .extern PackedSpriteFrame_LinkedCombatAttachedBodyFamily_01
    .extern PackedSpriteFrame_LinkedCombatAttachedBodyFamily_05
    .extern PackedSpriteFrame_LinkedCombatAttachedBodyFamily_06
    .extern PackedSpriteFrame_LinkedCombatAttachedBodyFamily_04
    .extern PackedSpriteFrame_LinkedCombatAttachedBodyFamily_10
    .extern PackedSpriteFrame_LinkedCombatAttachedBodyFamily_11
    .extern PackedSpriteFrame_LinkedCombatAttachedBodyFamily_09
    .extern PackedSpriteFrame_LinkedCombatAttachedBodyFamily_07
    .extern PackedSpriteFrame_LinkedCombatAttachedBodyFamily_08

    .include "../../gnu/shared_routines.inc"
    .include "../../gnu/game_ram.inc"
    .include "../../gnu/game/player_fields.inc"
    .include "../../gnu/objects/record_fields.inc"
    .include "../../gnu/objects/selectors.inc"
#include "../../gnu/objects/collision_fields.inc"
    .include "../../gnu/objects/render_fields.inc"
    .include "../../gnu/objects/appearance_record_fields.inc"
    .include "../../gnu/objects/effect_fields.inc"
    .include "../../gnu/hardware/input.inc"
    .include "../../gnu/hardware/vdp.inc"
    .include "../../gnu/banner_modes.inc"
    .include "../../gnu/trig_wave.inc"
    .include "../../gnu/sound/sound_control.inc"

/* Root unions: +48 WORD countdown / captured-player orbit or step offset /
 * defeat return Y, or LONG horizontal acceleration in $70 (overlaps +4A).
 * +4A is an idle/capture countdown or pattern budget; +4C saves full X motion.
 * +50 is the combat cycle, not the lifecycle; +5A is the shared visibility WORD.
 * +5C bits 0/1 inhibit defeat/reaction, 2 bypasses side clamps, 3 marks attack
 * arcs, 4/5 enable follower/emitter, 6/7 report attachment hits. +5D bits 0/1
 * report right/left clamp, 2 relative player height, 7 enables linked contact.
 * The CB00 defeat piece reuses +4A as target Y, flash timer or placement cursor. */
    .equ LinkedCombatController_RootRecordOffset, 0xCB60
    .equ LinkedCombatController_EmitterRecordOffset, 0xDE80
    .equ LinkedCombatController_FollowerRecordOffset, 0xDEE0
    /* Scene-local WORD view, mutually exclusive with angle-follow's seed. */
    .equ LinkedCombatController_FanAngleScratch, SceneWorkspace8000+0x40
    /* Common tiles retain $336..$341. Backdrop uploads fill $342..$435
     * (244 at $6840) and $436..$47F (74 at $86C0), including fan/piece $47C.
     * Entry $B00 uses tile base $300 with H flip. Common $9000/$B000 tiles
     * supply attached frame rows, the rising trail and shared appearances. */
    .equ LinkedCombatController_CombatTileBase, 0x336

    .equ AttachedBodyEmitter_LifecyclePhase, 0x04
    .equ AttachedBodyEmitter_Timer, 0x48
    .equ AttachedBodyFollower_LifecyclePhase, 0x04
    .equ EscapingDebris_LifecyclePhase, 0x04
    .equ EscapingDebris_ModeGate, 0x48

    .equ LinkedCombatController_LifecyclePhase, 0x04
    /* LinkedCombatController_LifecyclePhaseTable entries, by handler. */
    .equ Lcc_Phase_InitPlace, 0x00
    .equ Lcc_Phase_WaitTrigger, 0x04
    .equ LinkedCombatController_Phase_EnterCombat, 0x08
    .equ Lcc_Phase_ArmTrack, 0x0C
    .equ Lcc_Phase_SelectAction, 0x10
    .equ Lcc_Phase_CollRecover, 0x14
    .equ Lcc_Phase_WaitCollReact, 0x18
    .equ Lcc_Phase_ResolveLink, 0x1C
    .equ LinkedCombatController_Phase_LeapAndAim, 0x20
    .equ LinkedCombatController_Phase_FallFromCombat, 0x24
    .equ LinkedCombatController_Phase_DescendAfterAttack, 0x28
    .equ Lcc_Phase_LandDescent, 0x2C
    .equ Lcc_Phase_PrepFanAtk, 0x30
    .equ Lcc_Phase_LandFanAtk, 0x34
    .equ Lcc_Phase_ApproachLand, 0x38
    .equ LinkedCombatController_Phase_PrepareBodyRam, 0x3C
    .equ Lcc_Phase_BodyRamTrail, 0x40
    .equ LinkedCombatController_Phase_BodySyncWait, 0x44
    .equ LinkedCombatController_Phase_BodySyncAttack, 0x48
    .equ LinkedCombatController_Phase_BodySyncReturn, 0x4C
    .equ LinkedCombatController_Phase_BodySyncIdle, 0x50
    .equ LinkedCombatController_Phase_BounceRecovery, 0x54
    .equ Lcc_Phase_LeapTarget, 0x58
    .equ Lcc_Phase_LandTarget, 0x5C
    .equ Lcc_Phase_WallBounce, 0x60
    .equ LinkedCombatController_Phase_LinkedBodySetup, 0x64
    .equ LinkedCombatController_Phase_LinkedBodyOrbit, 0x68
    .equ Lcc_Phase_ProjSetup, 0x6C
    .equ LinkedCombatController_Phase_ProjectileArc, 0x70
    .equ LinkedCombatController_Phase_OrbitRecovery, 0x74
    .equ LinkedCombatController_Phase_LinkedBodyStep, 0x78
    .equ Lcc_Phase_PatternLoop, 0x7C
    .equ Lcc_Phase_PatternRecov, 0x80
    .equ Lcc_Phase_AerialCounter, 0x84
    .equ Lcc_Phase_ReturnGround, 0x88
    .equ LinkedCombatController_Phase_WallBreakLaunch, 0x8C
    .equ Lcc_Phase_WallBreakDesc, 0x90
    .equ Lcc_Phase_Finalize, 0x94
    .equ LinkedCombatController_Phase_Final, 0x98
    .equ PaletteFade_MaxWhite, 8
    .equ LinkedCombatController_IdleCountdown, 0x4A
    .equ LinkedCombatController_CaptureHoldTimer, 0x4A
    .equ LinkedCombatController_PatternBudget, 0x4A
    .equ LinkedCombatController_UnusedDefeatCapturedY, 0x4A
    .equ LinkedCombatController_SavedMotionX, 0x4C
    .equ LinkedCombatController_VisibilityCountdown, 0x5A
    .equ LinkedCombatController_FrameCountdown, 0x48
    .equ LinkedCombatController_GrabOrbitAngle, 0x48
    .equ LinkedCombatController_GrabStepOffset, 0x48
    .equ LinkedCombatController_DefeatReturnY, 0x48
    .equ LinkedCombatController_LaunchAcceleration, 0x48
    .equ LinkedCombatController_CombatCycle, 0x50
    .equ LinkedCombatController_AttackTargetY, 0x56
    .equ LinkedCombatController_CollisionHoldTimer, 0x58
    .equ LinkedCombatController_CombatEventBits, 0x5C
    .equ LccEvt_DefeatedBit, 0 /* the defeat check has run */
    .equ LccEvt_NoContactBit, 1 /* damage contact starts no collision reaction */
    .equ LccEvt_UnclampedBit, 2 /* skip the arena X clamp */
    .equ LccEvt_AttackArcBBit, 3 /* the second attack arc is running */
    .equ LccEvt_EmitterActBit, 5 /* the attached emitter runs while this is set */
    .equ LccEvt_FollowerActBit, 4 /* attached follower runs while this is set */
    .equ LccEvt_EmitterAtkBit, 6 /* emitter requests the body-sync attack */
    .equ LccEvt_FollowerHitBit, 7 /* attached follower reported player contact */
    .equ LccEvt_None, 0x00
    .equ LccEvt_FollowerAct, 1<<LccEvt_FollowerActBit
    .equ LinkedCombatController_BoundaryEventBits, 0x5D
    .equ LccBnd_RightWallBit, 0 /* X clamped at $192 */
    .equ LccBnd_LeftWallBit, 1 /* X clamped at $8E */
    .equ LccBnd_WallMask, (1<<LccBnd_RightWallBit)|(1<<LccBnd_LeftWallBit)
    .equ LccBnd_PlayerAboveBit, 2 /* captured/contacted player Y < attached body Y */
    .equ LccBnd_AirborneFallBit, 7 /* set for the airborne fall; cleared once the landing resolves */
    /* LinkedCombatController_CombatCycle (+$50) wrap, phase thresholds, and cadence masks. */
    .equ LccCycle_WrapLimit, 0x1600
    .equ LccCycle_MidPhase, 0x0600
    .equ LccCycle_FinalPhase, 0x0E00
    .equ LccCycle_Mask32, 0x001F
    .equ LccCycle_Half32, 0x0010
    .equ LccCycle_Mask128, 0x007F
    .equ LccCycle_LongRngGate, 0x0070
    .equ LccCycle_Mask512, 0x01FF
    .equ EscapeDebris_Phase_Fly, 0x04
    .equ LinkedCombatController_CollisionLaunchBudget, 0x5E
    .equ LccAnim_DefeatLaunch, PackedSpriteAnimation_LinkedCombatAttachedBodyFamily_12
    .equ LccAnim_GroundHold, PackedSpriteAnimation_LinkedCombatAttachedBodyFamily_11
    .equ LccFrame_ArcAInit, PackedSpriteFrame_LinkedCombatAttachedBodyFamily_03
    .equ LccFrame_ArcATarget, PackedSpriteFrame_LinkedCombatAttachedBodyFamily_02
    .equ LccFrame_ArcARecov, PackedSpriteFrame_LinkedCombatAttachedBodyFamily_01
    .equ LccFrame_ArcBInit, PackedSpriteFrame_LinkedCombatAttachedBodyFamily_05
    .equ LccFrame_ArcBTarget, PackedSpriteFrame_LinkedCombatAttachedBodyFamily_06
    .equ LccFrame_ArcBRecov, PackedSpriteFrame_LinkedCombatAttachedBodyFamily_04
    .equ LccAnim_Neutral, PackedSpriteAnimation_SharedGreenNeutralDescent
    .equ LccAnim_CollReact, PackedSpriteAnimation_LinkedCombatAttachedBodyFamily_03
    .equ LccAnim_WallBounce, PackedSpriteAnimation_LinkedCombatAttachedBodyFamily_14
    .equ LccAnim_BounceRecov, PackedSpriteAnimation_LinkedCombatAttachedBodyFamily_13
    .equ LccFrame_LeapTarget, PackedSpriteFrame_LinkedCombatAttachedBodyFamily_10
    .equ LccFrame_LandRecov, PackedSpriteFrame_LinkedCombatAttachedBodyFamily_11
    .equ LccAnim_DescendAtk, PackedSpriteAnimation_SharedGreenDescendLaunch
    .equ LccAnim_GroundLand, PackedSpriteAnimation_SharedGreenLandingFall
    .equ LccAnim_BodyRide, PackedSpriteAnimation_LinkedCombatAttachedBodyFamily_05
    .equ LccAnim_CounterLaunch, PackedSpriteAnimation_LinkedCombatAttachedBodyFamily_10
    .equ LccAnim_AerialCounter, PackedSpriteAnimation_LinkedCombatAttachedBodyFamily_08
    .equ LccAnim_SyncAttack, PackedSpriteAnimation_LinkedCombatAttachedBodyFamily_01
    .equ LccAnim_BodyIdle, PackedSpriteAnimation_SharedGreenIdleHold
    .equ LccAnim_SyncTrans, PackedSpriteAnimation_LinkedCombatAttachedBodyFamily_02
    .equ LccFrame_BodyOrbit, PackedSpriteFrame_LinkedCombatAttachedBodyFamily_09
    .equ LccAnim_BodyCarry, PackedSpriteAnimation_LinkedCombatAttachedBodyFamily_06
    .equ LccFrame_ProjLaunch, PackedSpriteFrame_LinkedCombatAttachedBodyFamily_07
    .equ LccFrame_OrbitHigh, PackedSpriteFrame_LinkedCombatAttachedBodyFamily_08
    .equ LccAnim_PatternSpawn, PackedSpriteAnimation_LinkedCombatAttachedBodyFamily_07
    .equ LccAnim_AirColl, PackedSpriteAnimation_LinkedCombatAttachedBodyFamily_04
    .equ LccAnim_BodySetup, PackedSpriteAnimation_LinkedCombatAttachedBodyFamily_09

    .equ FallingDebrisAnchorController_LifecyclePhase, 0x04
    .equ FallingDebrisAnchorController_Timer, 0x48
    .equ FallingDebrisAnchorController_TargetY, 0x4A
    .equ FallingDebrisAnchorController_FlashTimer, 0x4A
    .equ FallingDebrisAnchorController_PlacementCursor, 0x4A
    .equ FallingDebrisAnchorController_BounceCount, 0x4C

    /* $02CC motion-delta LOW WORDS, not another child's phase/delay. */
    .equ GreenAppearanceChild_DeltaXLowWord, AppearanceRecord_MotionDeltaX+2
    .equ GreenAppearanceChild_DeltaYLowWord, AppearanceRecord_MotionDeltaY+2
    .equ AttachedBodyEmitter_ControllerFlags, 0x5C
    .equ AttachedBodyFollower_ControllerFlags, 0x5C
    .equ AttachedBodyFollower_ControllerStatus, 0x5D

/*
 * Green's fixed root: cycle advance -> defeat/clamps/collision -> phase ->
 * shared visibility/immunity post-update. The last step can enable rendering
 * after a phase disabled it; it does not change the retirement bit.
 * @input A5.l CB60 root; phase WORD $00..$98 stride four
 * @trash A0 A1 A2 D0 D1 D2 D3 D4 D5 D6 D7
 * @effect root/captured player, DE80/DEE0 attachments, CB00 defeat piece,
 *         D400 children, score/banner/transition/shake/palette and sound queue
 * @note CCR is path-dependent; SP balances. A3/A4/A5/A6 are preserved.
 * Parent reset is partial: selector/phase/render/membership/vitality/full motion.
 * Constructor keeps position fractions/private scratch not explicitly set.
 * Difficulty 0/2/4/6 and even RunningRank $00..$0E index unchecked tables.
 * Capture phases $68/$78 require valid sign-extended +40 short links; only the
 * separate collision-link reaction validates +42 as P1/P2. Cycle +50 increments
 * before dispatch and wraps at $1600. Defeat requires flag bit0 clear, awards
 * BCD 77776 once and enters $8C. $3C/$40 are live body-ram attacks, not defeat.
 */
LinkedCombatController_Update:
    bsr.opt  LinkedCombatController_AdvancePhaseAndDispatch
    jmp  SmashDaisaku_PostUpdate.l
LinkedCombatController_AdvancePhaseAndDispatch:
    addq.w  #0x1, LinkedCombatController_CombatCycle(a5)
    cmpi.w  #LccCycle_WrapLimit, LinkedCombatController_CombatCycle(a5)
    bmi.opt  LinkedCombatController_CheckDefeatPhase
    clr.w  LinkedCombatController_CombatCycle(a5)
LinkedCombatController_CheckDefeatPhase:
    btst  #LccEvt_DefeatedBit, LinkedCombatController_CombatEventBits(a5)
    bne.w  LinkedCombatController_UpdateActiveBounds
    tst.w  recVitality(a5)
    bpl.opt  LinkedCombatController_UpdateActiveBounds
    move.l  #0x77776, d0 /* 77,776 pts (BCD) */
    jsr  AwardScore.l
    move.w  #LinkedCombatController_Phase_WallBreakLaunch, LinkedCombatController_LifecyclePhase(a5)
    move.w  #RecControl_RenderMovingTimedPacked, recRenderState(a5)
    move.l  #LccAnim_DefeatLaunch, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    move.w  recScreenY(a5), LinkedCombatController_UnusedDefeatCapturedY(a5)
    clr.w  LinkedCombatController_VisibilityCountdown(a5)
    move.b  #1<<LccEvt_DefeatedBit|1<<LccEvt_NoContactBit|1<<LccEvt_UnclampedBit, LinkedCombatController_CombatEventBits(a5)
    clr.b  recCollisionMembership(a5)
    clr.w  recVitality(a5)
    move.b  #0xc5, d0
    jsr  SoundCommandQueue_Enqueue.l
    move.l  #-0x44000, recMotionY(a5)
    cmpi.w  #0x120, recScreenX(a5)
    bpl.opt  LinkedCombatController_SetDefeatMotionRight
    bset  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    move.l  #0x28000, recMotionX(a5)
    bra.w  LinkedCombatController_DispatchLifecyclePhase
LinkedCombatController_SetDefeatMotionRight:
    bclr  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    move.l  #-0x28000, recMotionX(a5)
    bra.w  LinkedCombatController_DispatchLifecyclePhase
LinkedCombatController_UpdateActiveBounds:
    tst.w  LinkedCombatController_LifecyclePhase(a5)
    beq.opt  LinkedCombatController_CheckCollisionReaction
    cmpi.w  #0x88, recScreenY(a5)
    bpl.opt  LinkedCombatController_ClampUpperBoundary
    move.w  #0x8a, recScreenY(a5)
LinkedCombatController_ClampUpperBoundary:
    andi.b  #0xFF^LccBnd_WallMask, LinkedCombatController_BoundaryEventBits(a5)
    btst  #LccEvt_UnclampedBit, LinkedCombatController_CombatEventBits(a5)
    bne.opt  LinkedCombatController_CheckCollisionReaction
    cmpi.w  #0x8c, recScreenX(a5)
    bpl.opt  LinkedCombatController_ClampRightBoundary
    move.w  #0x8e, recScreenX(a5)
    bset  #LccBnd_LeftWallBit, LinkedCombatController_BoundaryEventBits(a5)
    bra.opt  LinkedCombatController_CheckCollisionReaction
LinkedCombatController_ClampRightBoundary:
    cmpi.w  #0x194, recScreenX(a5)
    bmi.opt  LinkedCombatController_CheckCollisionReaction
    move.w  #0x192, recScreenX(a5)
    bset  #LccBnd_RightWallBit, LinkedCombatController_BoundaryEventBits(a5)
LinkedCombatController_CheckCollisionReaction:
    btst  #CollisionStatus_Damage2SubjectBit, recCollisionStatus(a5)
    beq.w  LinkedCombatController_CheckCollisionLink
    btst  #LccEvt_NoContactBit, LinkedCombatController_CombatEventBits(a5)
    bne.w  LinkedCombatController_CheckCollisionLink
    tst.w  LinkedCombatController_CollisionHoldTimer(a5)
    beq.opt  LinkedCombatController_BeginCollisionReaction
    bpl.w  LinkedCombatController_CheckCollisionLink
LinkedCombatController_BeginCollisionReaction:
    move.b  #1<<LccEvt_NoContactBit, LinkedCombatController_CombatEventBits(a5)
    andi.b  #LccBnd_WallMask, LinkedCombatController_BoundaryEventBits(a5)
    move.w  #RecControl_RenderMovingTimedPacked, recRenderState(a5)
    clr.w  recWordMappingTimer(a5)
    bclr  #CollisionPolicy_ReceivedAttackTagBit, recCollisionPolicy(a5)
    bne.opt  LinkedCombatController_EnterWallCollisionPhase
    subq.w  #0x1, LinkedCombatController_CollisionLaunchBudget(a5)
    bmi.opt  LinkedCombatController_EnterGroundCollisionPhase
    move.w  #Lcc_Phase_WaitCollReact, LinkedCombatController_LifecyclePhase(a5)
    move.w  #0x3, LinkedCombatController_CollisionHoldTimer(a5)
    move.l  #LccAnim_GroundHold, recMappingFrame(a5)
    clr.l  recMotionX(a5)
    clr.l  recMotionY(a5)
    bra.w  LinkedCombatController_DispatchLifecyclePhase
LinkedCombatController_EnterGroundCollisionPhase:
    move.w  #Lcc_Phase_CollRecover, LinkedCombatController_LifecyclePhase(a5)
    bra.opt  LinkedCombatController_ConfigureCollisionLaunch
LinkedCombatController_EnterWallCollisionPhase:
    move.w  #LinkedCombatController_Phase_BounceRecovery, LinkedCombatController_LifecyclePhase(a5)
LinkedCombatController_ConfigureCollisionLaunch:
    clr.b  recCollisionMembership(a5)
    clr.w  LinkedCombatController_CollisionHoldTimer(a5)
    move.w  #0xe, LinkedCombatController_CollisionLaunchBudget(a5)
    move.l  #LccAnim_DefeatLaunch, recMappingFrame(a5)
    move.l  #-0x31000, recMotionY(a5)
    btst  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    bne.opt  LinkedCombatController_SetCollisionLaunchMotionRight
    move.l  #-0x18000, recMotionX(a5)
    bra.opt  LinkedCombatController_DispatchLifecyclePhase
LinkedCombatController_SetCollisionLaunchMotionRight:
    move.l  #0x18000, recMotionX(a5)
    bra.opt  LinkedCombatController_DispatchLifecyclePhase
LinkedCombatController_CheckCollisionLink:
    bclr  #CollisionPolicy_HeldBit, recCollisionPolicy(a5)
    beq.opt  LinkedCombatController_DispatchLifecyclePhase
    move.w  recCollisionLink42(a5), d0
    cmpi.w  #Player1Record, d0
    beq.opt  LinkedCombatController_EnterCollisionLinkReaction
    cmpi.w  #Player2Record, d0
    bne.opt  LinkedCombatController_DispatchLifecyclePhase
LinkedCombatController_EnterCollisionLinkReaction:
    move.w  #Lcc_Phase_ResolveLink, LinkedCombatController_LifecyclePhase(a5)
    clr.w  LinkedCombatController_CollisionHoldTimer(a5)
    move.b  #1<<LccEvt_NoContactBit, LinkedCombatController_CombatEventBits(a5)
    andi.b  #LccBnd_WallMask, LinkedCombatController_BoundaryEventBits(a5)
    move.w  #RecControl_RenderMovingTimedPacked, recRenderState(a5)
    move.l  #LccAnim_DefeatLaunch, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    clr.l  recMotionX(a5)
    clr.l  recMotionY(a5)
    clr.b  recCollisionMembership(a5)
    move.w  #0x10, LinkedCombatController_FrameCountdown(a5)
LinkedCombatController_DispatchLifecyclePhase:
    movea.w  LinkedCombatController_LifecyclePhase(a5), a0
    movea.l  LinkedCombatController_LifecyclePhaseTable(pc, a0.w), a0
    jmp  (a0)

LinkedCombatController_LifecyclePhaseTable:
    .4byte  LinkedCombatController_InitializeAndPlace /* phase $00 */
    .4byte  LinkedCombatController_WaitForSceneTrigger /* phase $04 */
    .4byte  LinkedCombatController_EnterCombat /* phase $08 */
    .4byte  LinkedCombatController_ArmCombatTracking /* phase $0C */
    .4byte  LinkedCombatController_SelectCombatAction /* phase $10 */
    .4byte  LinkedCombatController_RecoverFromCollision /* phase $14 */
    .4byte  LinkedCombatController_WaitCollisionReaction /* phase $18 */
    .4byte  LinkedCombatController_ResolveCollisionLink /* phase $1C */
    .4byte  LinkedCombatController_LeapAndAim /* phase $20 */
    .4byte  LinkedCombatController_FallFromCombat /* phase $24 */
    .4byte  LinkedCombatController_DescendAfterAttack /* phase $28 */
    .4byte  LinkedCombatController_LandAndResumeCombat /* phase $2C */
    .4byte  LinkedCombatController_PrepareFanAttack /* phase $30 */
    .4byte  LinkedCombatController_LandAndResumeCombat /* phase $34 */
    .4byte  LinkedCombatController_ApproachTargetAfterLanding /* phase $38 */
    .4byte  LinkedCombatController_PrepareBodyRam /* phase $3C */
    .4byte  LinkedCombatController_BodyRamWithTrail /* phase $40 */
    .4byte  LinkedCombatController_BodySyncWait /* phase $44 */
    .4byte  LinkedCombatController_BodySyncAttack /* phase $48 */
    .4byte  LinkedCombatController_BodySyncReturn /* phase $4C */
    .4byte  LinkedCombatController_BodySyncIdle /* phase $50 */
    .4byte  LinkedCombatController_BounceRecovery /* phase $54 */
    .4byte  LinkedCombatController_LeapTowardTarget /* phase $58 */
    .4byte  LinkedCombatController_LandTowardTarget /* phase $5C */
    .4byte  LinkedCombatController_ContinueWallBounce /* phase $60 */
    .4byte  LinkedCombatController_LinkedBodySetup /* phase $64 */
    .4byte  LinkedCombatController_LinkedBodyOrbit /* phase $68 */
    .4byte  LinkedCombatController_ProjectileLaunchSetup /* phase $6C */
    .4byte  LinkedCombatController_ProjectileArc /* phase $70 */
    .4byte  LinkedCombatController_OrbitRecovery /* phase $74 */
    .4byte  LinkedCombatController_LinkedBodyStep /* phase $78 */
    .4byte  LinkedCombatController_PatternSpawnLoop /* phase $7C */
    .4byte  LinkedCombatController_PatternSpawnRecovery /* phase $80 */
    .4byte  LinkedCombatController_AerialCounterattack /* phase $84 */
    .4byte  LinkedCombatController_ReturnToGroundCombat /* phase $88 */
    .4byte  LinkedCombatController_WallBreakLaunch /* phase $8C */
    .4byte  LinkedCombatController_WallBreakDescent /* phase $90 */
    .4byte  LinkedCombatController_FinalizeEncounter /* phase $94 */
    .4byte  LinkedCombatController_FinalLifecyclePhase /* phase $98 */

LinkedCombatController_InitializeAndPlace:
    moveq  #0, d0
    addq.w  #0x4, LinkedCombatController_LifecyclePhase(a5)
    move.w  #RecControl_RenderPacked|RecControl_TimedMapping|RecControl_CameraLinked, recRenderState(a5)
    move.w  #0x300|VDP_TileHFlip, recTileAttributes(a5)
    move.b  #0x10, recRenderPriorityBucket(a5)
    move.w  SceneFrameCounter.w, d1
    andi.w  #0x1ff, d1
    move.w  d1, LinkedCombatController_CombatCycle(a5)
    move.l  #SharedCommandDescendingLinkedCombat_ActiveAnimation, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    clr.b  recCollisionMembership(a5)
    move.b  #CollisionPolicy_AttackTagMask, recCollisionPolicy(a5)
    move.l  #RecBounds(-16, 10, -12, 12), recPrimaryBoundsLocalTop(a5)
    move.w  #0x15eb, d1
    sub.w  MapCamera_PlaneA_X.w, d1
    move.w  d1, recScreenX(a5)
    move.w  #0x120, recScreenY(a5)
    move.w  d0, LinkedCombatController_CollisionHoldTimer(a5)
    move.w  d0, LinkedCombatController_VisibilityCountdown(a5)
    move.b  #1<<LccEvt_DefeatedBit|1<<LccEvt_NoContactBit|1<<LccEvt_UnclampedBit, LinkedCombatController_CombatEventBits(a5)
    move.w  #0x9, LinkedCombatController_CollisionLaunchBudget(a5)
    movea.w  #LinkedCombatController_EmitterRecordOffset, a0
    move.w  #ObjectSelector_AttachedBodyEmitter, recType(a0)
    clr.w  AttachedBodyEmitter_LifecyclePhase(a0)
    movea.w  #LinkedCombatController_FollowerRecordOffset, a0
    move.w  #ObjectSelector_AttachedBodyFollower, recType(a0)
    clr.w  AttachedBodyFollower_LifecyclePhase(a0)
LinkedCombatController_ReturnWithoutPhaseTransition:
    rts
LinkedCombatController_WaitForSceneTrigger:
    tst.w  BannerMode.w
    bne.opt  LinkedCombatController_ReturnWithoutPhaseTransition
    btst  #SceneEvent_RequestBit, SceneEventFlags.w
    beq.opt  LinkedCombatController_ReturnWithoutPhaseTransition
    addq.w  #0x4, LinkedCombatController_LifecyclePhase(a5)
    move.l  #SharedCommandDescendingLinkedCombat_InitialAnimation, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    move.w  #0x60, LinkedCombatController_FrameCountdown(a5)
    move.b  #Sound_FadeOut, d0
    jsr  SoundCommandQueue_Enqueue.l
LinkedCombatController_EnterCombat:
    subq.w  #0x1, LinkedCombatController_FrameCountdown(a5)
    bpl.opt  LinkedCombatController_ReturnWithoutPhaseTransition
    addq.w  #0x4, LinkedCombatController_LifecyclePhase(a5)
    move.l  #SharedCommandDescendingLinkedCombat_ActiveAnimation, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    move.w  #0x18, LinkedCombatController_FrameCountdown(a5)
    move.w  #0x11f9, recVitality(a5)
    move.w  #BannerMode_BossBarBegin, BannerMode.w
    move.w  a5, BannerBossRecord.w
    move.b  #0x88, d0
    jmp  SoundCommandQueue_Enqueue.l
LinkedCombatController_ArmCombatTracking:
    subq.w  #0x1, LinkedCombatController_FrameCountdown(a5)
    bpl.opt  LinkedCombatController_ReturnWithoutPhaseTransition
LinkedCombatController_InitializeCombatTracking:
    move.w  #Lcc_Phase_SelectAction, LinkedCombatController_LifecyclePhase(a5)
    move.w  recTileAttributes(a5), d0
    andi.w  #VDP_TileHFlip, d0
    move.w  #LinkedCombatController_CombatTileBase, recTileAttributes(a5)
    or.w  d0, recTileAttributes(a5)
    move.b  #LccEvt_None, LinkedCombatController_CombatEventBits(a5)
    move.b  #(1<<CollisionList2Bit|1<<CollisionList6Bit), recCollisionMembership(a5)
    move.l  #RecBounds(-18, 12, -16, 16), recPrimaryBoundsLocalTop(a5)
    bsr.w  LinkedCombatController_SettleVerticalAtOffset16
    move.w  recScreenY(a5), LinkedCombatController_AttackTargetY(a5)
    clr.w  LinkedCombatController_FrameCountdown(a5)
    clr.w  LinkedCombatController_IdleCountdown(a5)
    clr.l  recMotionX(a5)
    clr.l  recMotionY(a5)
    rts
LinkedCombatController_SelectCombatAction:
    bsr.w  LinkedCombatController_FaceTargetHorizontally
    clr.w  d2
    cmpi.w  #0x110, recScreenY(a5)
    bpl.opt  LinkedCombatController_CompareTargetHeightHigh
    cmpi.w  #0xf8, recScreenY(a0)
    bmi.opt  LinkedCombatController_ContinueTargetHeightCheck
    addq.w  #0x1, d2
    bra.opt  LinkedCombatController_ContinueTargetHeightCheck
LinkedCombatController_CompareTargetHeightHigh:
    cmpi.w  #0xd1, recScreenY(a0)
    bpl.opt  LinkedCombatController_ContinueTargetHeightCheck
    subq.w  #0x1, d2
LinkedCombatController_ContinueTargetHeightCheck:
    cmpi.b  #ActivePlayerBothMask, ActivePlayerMask.w
    beq.opt  LinkedCombatController_SelectCombatPhase
    cmpi.w  #0xf3c, recVitality(a5)
    bpl.opt  LinkedCombatController_CheckCombatEventPattern
LinkedCombatController_SelectCombatPhase:
    cmpi.w  #0x384, recVitality(a5)
    bmi.w  LinkedCombatController_SelectLowVitalityPattern
    cmpi.w  #LccCycle_FinalPhase, LinkedCombatController_CombatCycle(a5)
    bpl.w  LinkedCombatController_SelectLowVitalityPattern
    cmpi.w  #LccCycle_MidPhase, LinkedCombatController_CombatCycle(a5)
    bpl.w  LinkedCombatController_CheckLatePhasePattern
    bra.opt  LinkedCombatController_CheckAlternateCombatPhase
LinkedCombatController_CheckCombatEventPattern:
    btst  #LccEvt_AttackArcBBit, LinkedCombatController_CombatEventBits(a5)
    bne.w  LinkedCombatController_UpdateAttackArcB
    tst.w  d2
    beq.opt  LinkedCombatController_CheckCloseTargetAttack
    bmi.w  LinkedCombatController_BeginAirborneFall
    bra.w  LinkedCombatController_BeginDescendingFall
LinkedCombatController_CheckCloseTargetAttack:
    cmpi.w  #0x5f, d0
    bpl.opt  LinkedCombatController_CheckHorizontalAttackRange
    cmpi.w  #0x20, d0
    bmi.w  LinkedCombatController_EnterLinkedBodySetup
    cmpi.w  #RunningRank_Level3, RunningRank.w
    bmi.opt  LinkedCombatController_CheckPlayerCollisionOpportunity
    btst  #PadButton_BBit, playerHeldInput(a0)
    bne.w  LinkedCombatController_EnterPlayerCollisionAttack
LinkedCombatController_CheckPlayerCollisionOpportunity:
    cmpi.w  #RunningRank_Level4, RunningRank.w
    bmi.opt  LinkedCombatController_CheckHorizontalAttackRange
    btst  #CollisionPolicy_IgnoreDamageBit, recCollisionPolicy(a5)
    bne.opt  LinkedCombatController_CheckHorizontalAttackRange
    cmpi.w  #0x40, d0
    bpl.opt  LinkedCombatController_CheckHorizontalAttackRange
    btst  #CollisionList1Bit, recCollisionMembership(a0)
    beq.opt  LinkedCombatController_CheckHorizontalAttackRange
    btst  #CollisionPolicy_AttackTagBit, recCollisionPolicy(a0)
    bne.w  LinkedCombatController_EnterLinkedBodyOrbit
LinkedCombatController_CheckHorizontalAttackRange:
    cmpi.w  #0x188, recScreenX(a5)
    bpl.w  LinkedCombatController_EnterLinkedBodyWait
    cmpi.w  #0x98, recScreenX(a5)
    bmi.w  LinkedCombatController_EnterLinkedBodyWait
    cmpi.w  #0x60, d0
    bpl.w  LinkedCombatController_EnterLinkedBodyIdle
    bra.w  LinkedCombatController_UpdateAttackArcB
LinkedCombatController_CheckAlternateCombatPhase:
    btst  #LccEvt_AttackArcBBit, LinkedCombatController_CombatEventBits(a5)
    bne.w  LinkedCombatController_CheckActiveAttackAnimation
    tst.w  d2
    beq.opt  LinkedCombatController_CheckCloseTargetAvoidance
    bmi.w  LinkedCombatController_BeginAirborneFall
    bra.w  LinkedCombatController_BeginDescendingFall
LinkedCombatController_CheckCloseTargetAvoidance:
    btst  #CollisionPolicy_IgnoreDamageBit, recCollisionPolicy(a5)
    bne.w  LinkedCombatController_EnterPatternSpawnLoop
    cmpi.w  #0x34, d0
    bpl.opt  LinkedCombatController_CheckPlayerCollisionOpportunityAlt
    move.w  SceneFrameCounter.w, d7
    andi.w  #0x3, d7
    beq.w  LinkedCombatController_BeginShortFall
    bra.w  LinkedCombatController_EnterProjectileLaunchSetup
LinkedCombatController_CheckPlayerCollisionOpportunityAlt:
    cmpi.w  #RunningRank_Level3, RunningRank.w
    bmi.opt  LinkedCombatController_CheckMidRangeAttack
    cmpi.w  #0x80, d0
    bpl.opt  LinkedCombatController_CheckMidRangeAttack
    btst  #CollisionList1Bit, recCollisionMembership(a0)
    beq.opt  LinkedCombatController_CheckMidRangeAttack
    btst  #CollisionPolicy_AttackTagBit, recCollisionPolicy(a0)
    bne.w  LinkedCombatController_EnterLinkedBodyOrbit
LinkedCombatController_CheckMidRangeAttack:
    cmpi.w  #0x100, d0
    bpl.w  LinkedCombatController_BeginShortFall
    cmpi.w  #0x60, d0
    bpl.w  LinkedCombatController_UpdateAttackArcA
    bra.w  LinkedCombatController_UpdateAttackArcB
LinkedCombatController_CheckLatePhasePattern:
    btst  #LccEvt_AttackArcBBit, LinkedCombatController_CombatEventBits(a5)
    bne.w  LinkedCombatController_CheckActiveAttackAnimation
    move.w  LinkedCombatController_CombatCycle(a5), d7
    andi.w  #LccCycle_Mask32, d7
    cmpi.w  #LccCycle_Half32, d7
    bmi.opt  LinkedCombatController_CheckJumpOpportunity
    tst.w  d2
    beq.opt  LinkedCombatController_CheckJumpOpportunity
    bmi.w  LinkedCombatController_BeginLongFall
    bra.w  LinkedCombatController_BeginBoundedFall
LinkedCombatController_CheckJumpOpportunity:
    btst  #CollisionPolicy_IgnoreDamageBit, recCollisionPolicy(a5)
    bne.w  LinkedCombatController_EnterPatternSpawnLoop
    cmpi.w  #0x28, d0
    bmi.w  LinkedCombatController_EnterLinkedBodySetup
    cmpi.w  #RunningRank_Level2, RunningRank.w
    bmi.opt  LinkedCombatController_CheckLongRangeAttack
    cmpi.w  #0x68, d0
    bpl.opt  LinkedCombatController_CheckLongRangeAttack
    btst  #CollisionList1Bit, recCollisionMembership(a0)
    beq.opt  LinkedCombatController_CheckLongRangeAttack
    btst  #CollisionPolicy_AttackTagBit, recCollisionPolicy(a0)
    beq.opt  LinkedCombatController_CheckLongRangeAttack
    move.w  RandomState.w, d7
    andi.w  #0x3, d7
    beq.w  LinkedCombatController_EnterPlayerCollisionAttack
    bra.w  LinkedCombatController_BeginFanFall
LinkedCombatController_CheckLongRangeAttack:
    move.w  LinkedCombatController_CombatCycle(a5), d7
    andi.w  #LccCycle_Mask128, d7
    cmpi.w  #LccCycle_LongRngGate, d7
    bmi.opt  LinkedCombatController_CheckLongRangePattern
    cmpi.w  #0x60, d0
    bpl.w  LinkedCombatController_EnterPatternSpawnLoop
LinkedCombatController_CheckLongRangePattern:
    cmpi.w  #0x30, d0
    bpl.opt  LinkedCombatController_UpdateAttackArcA
    bra.w  LinkedCombatController_UpdateAttackArcB
LinkedCombatController_SelectLowVitalityPattern:
    tst.w  d2
    beq.opt  LinkedCombatController_CheckLowVitalityRange
    bmi.opt  LinkedCombatController_SelectLowVitalityVerticalPattern
    btst  #0x0, RandomState_Byte1.w
    beq.w  LinkedCombatController_BeginDescendingFall
    bra.w  LinkedCombatController_BeginBoundedFall
LinkedCombatController_SelectLowVitalityVerticalPattern:
    move.w  SceneFrameCounter.w, d7
    andi.w  #0x3, d7
    beq.w  LinkedCombatController_BeginAirborneFall
    bra.w  LinkedCombatController_BeginLongFall
LinkedCombatController_CheckLowVitalityRange:
    btst  #CollisionPolicy_IgnoreDamageBit, recCollisionPolicy(a5)
    bne.w  LinkedCombatController_EnterPatternSpawnLoop
    cmpi.w  #0x28, d0
    bmi.w  LinkedCombatController_EnterLinkedBodySetup
    move.w  RandomState.w, d7
    andi.w  #0x3, d7
    beq.w  LinkedCombatController_BeginFanFall
    bra.w  LinkedCombatController_BeginShortFall
LinkedCombatController_CheckActiveAttackAnimation:
    cmpi.l  #LccFrame_ArcBRecov, recMappingFrame(a5)
    beq.w  LinkedCombatController_UpdateAttackArcB
    cmpi.l  #LccFrame_ArcBInit, recMappingFrame(a5)
    beq.w  LinkedCombatController_UpdateAttackArcB
    cmpi.l  #LccFrame_ArcBTarget, recMappingFrame(a5)
    beq.w  LinkedCombatController_UpdateAttackArcB
LinkedCombatController_UpdateAttackArcA:
    move.w  #RecControl_RenderMovingPacked, recRenderState(a5)
    move.w  recScreenY(a5), d0
    tst.l  recMotionY(a5)
    bne.opt  LinkedCombatController_AdvanceAttackArcA
    cmp.w  LinkedCombatController_AttackTargetY(a5), d0
    bpl.opt  LinkedCombatController_CompleteAttackArcA
LinkedCombatController_AdvanceAttackArcA:
    move.l  #LccFrame_ArcAInit, recMappingFrame(a5)
    addi.l  #0x2200, recMotionY(a5)
    bmi.w  LinkedCombatController_ReturnFromAttackArc
    move.l  #LccFrame_ArcATarget, recMappingFrame(a5)
    cmp.w  LinkedCombatController_AttackTargetY(a5), d0
    bmi.w  LinkedCombatController_ReturnFromAttackArc
    move.w  #0x6, LinkedCombatController_FrameCountdown(a5)
    clr.l  recMotionY(a5)
    move.w  LinkedCombatController_AttackTargetY(a5), recScreenY(a5)
    move.l  recMotionX(a5), d0
    asr.l  #0x1, d0
    move.l  d0, recMotionX(a5)
LinkedCombatController_CompleteAttackArcA:
    bclr  #LccEvt_AttackArcBBit, LinkedCombatController_CombatEventBits(a5)
    move.l  #LccFrame_ArcARecov, recMappingFrame(a5)
    subq.w  #0x1, LinkedCombatController_FrameCountdown(a5)
    bpl.w  LinkedCombatController_ReturnFromAttackArc
    bset  #LccEvt_AttackArcBBit, LinkedCombatController_CombatEventBits(a5)
    move.l  #-0xe000, recMotionY(a5)
    tst.w  d1
    bpl.opt  LinkedCombatController_SetAttackArcAMotionRight
    move.l  #-0x20000, recMotionX(a5)
    bra.w  LinkedCombatController_ReturnFromAttackArc
LinkedCombatController_SetAttackArcAMotionRight:
    move.l  #0x20000, recMotionX(a5)
    bra.w  LinkedCombatController_ReturnFromAttackArc
LinkedCombatController_UpdateAttackArcB:
    move.w  #RecControl_RenderMovingPacked, recRenderState(a5)
    move.w  recScreenY(a5), d0
    tst.l  recMotionY(a5)
    bne.opt  LinkedCombatController_AdvanceAttackArcB
    cmp.w  LinkedCombatController_AttackTargetY(a5), d0
    bpl.opt  LinkedCombatController_CompleteAttackArcB
LinkedCombatController_AdvanceAttackArcB:
    move.l  #LccFrame_ArcBInit, recMappingFrame(a5)
    addi.l  #0x2000, recMotionY(a5)
    bmi.opt  LinkedCombatController_ReturnFromAttackArc
    move.l  #LccFrame_ArcBTarget, recMappingFrame(a5)
    cmp.w  LinkedCombatController_AttackTargetY(a5), d0
    bmi.opt  LinkedCombatController_ReturnFromAttackArc
    move.w  #0x7, LinkedCombatController_FrameCountdown(a5)
    clr.l  recMotionY(a5)
    move.w  LinkedCombatController_AttackTargetY(a5), recScreenY(a5)
    move.l  recMotionX(a5), d0
    asr.l  #0x1, d0
    move.l  d0, recMotionX(a5)
LinkedCombatController_CompleteAttackArcB:
    bclr  #LccEvt_AttackArcBBit, LinkedCombatController_CombatEventBits(a5)
    move.l  #LccFrame_ArcBRecov, recMappingFrame(a5)
    subq.w  #0x1, LinkedCombatController_FrameCountdown(a5)
    bpl.opt  LinkedCombatController_ReturnFromAttackArc
    bset  #LccEvt_AttackArcBBit, LinkedCombatController_CombatEventBits(a5)
    move.l  #-0xd000, recMotionY(a5)
    tst.w  d1
    bmi.opt  LinkedCombatController_SetAttackArcBMotionRight
    move.l  #-0x14000, recMotionX(a5)
    bra.opt  LinkedCombatController_ReturnFromAttackArc
LinkedCombatController_SetAttackArcBMotionRight:
    move.l  #0x14000, recMotionX(a5)
    bra.w  LinkedCombatController_ReturnFromAttackArc
LinkedCombatController_ReturnFromAttackArc:
    rts

/*
 * Shared facing for Green, fixed-pair and adjacent arena handlers.
 * @input A5.l live record; active-player fields are read by the shared query
 * @output A0.l selected player (P1 even when no player is active)
 * @output D0.w absolute horizontal delta, or -1 with no active player
 * @output D1.w signed horizontal delta, or -1 with no active player
 * @output D5.w signed vertical delta, or zero with no active player
 * @trash A0 A1 D0 D1 D2 D5
 * @effect tile-attribute H flip reflects D1's sign; zero clears, no target sets
 * @note SP balances. Query keeps its path-dependent high-word ownership.
 * Final bit operation sets Z from the OLD flip; N/V/C follow TST.W D1,
 * X survives that TST/bit operation. CCR is not a targeting-success result.
 */
LinkedCombatController_FaceTargetHorizontally:
    jsr  DeltaToNearerPlayer.l
    tst.w  d1
    bpl.opt  LinkedCombatController_ClearFacingFlip
    bset  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    rts
LinkedCombatController_ClearFacingFlip:
    bclr  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    rts
LinkedCombatController_RecoverFromCollision:
    addi.l  #0x4000, recMotionY(a5)
    bmi.w  LinkedCombatController_ReturnWithoutPhaseTransition
    bsr.w  LinkedCombatController_SettleVerticalAtOffset16
    beq.w  LinkedCombatController_ReturnWithoutPhaseTransition
    clr.l  recMotionX(a5)
    clr.l  recMotionY(a5)
    /* This reused +5A writer seeds Green's visibility WORD, not target Y. */
    jsr  LinkedArenaCombatPhaseController_LoadDifficultyLandingHeight.l
    move.l  #LccAnim_Neutral, recMappingFrame(a5)
    bra.w  LinkedCombatController_EnterCombatWithRankTimer
LinkedCombatController_WaitCollisionReaction:
    subq.w  #0x1, LinkedCombatController_CollisionHoldTimer(a5)
    bpl.w  LinkedCombatController_ReturnWithoutPhaseTransition
    move.w  #Lcc_Phase_ArmTrack, LinkedCombatController_LifecyclePhase(a5)
    move.w  #RecControl_RenderMovingTimedPacked, recRenderState(a5)
    move.l  #LccAnim_CollReact, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    bra.w  LinkedCombatController_InitializeCombatTracking
LinkedCombatController_ResolveCollisionLink:
    bclr  #CollisionPolicy_HeldBit, recCollisionPolicy(a5)
    bne.w  LinkedCombatController_ReturnWithoutPhaseTransition
    addq.w  #0x4, LinkedCombatController_LifecyclePhase(a5)
    rts
LinkedCombatController_LeapAndAim:
    btst  #0x7, recMotionX(a5)
    beq.opt  LinkedCombatController_SetFacingFlipFromMotion
    bclr  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    bra.opt  LinkedCombatController_ContinueWallBounce
LinkedCombatController_SetFacingFlipFromMotion:
    bset  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
LinkedCombatController_ContinueWallBounce:
    bclr  #LccBnd_RightWallBit, LinkedCombatController_BoundaryEventBits(a5)
    beq.opt  LinkedCombatController_ContinueWallBounceAfterCollision
    move.w  #Lcc_Phase_WallBounce, LinkedCombatController_LifecyclePhase(a5)
    move.l  #-0x14000, recMotionX(a5)
    move.w  #0x4, ScreenShakeXCountdown.w
    move.l  #LccAnim_WallBounce, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    subi.w  #0x50, recVitality(a5)
    move.b  #0xac, d0
    jsr  SoundCommandQueue_Enqueue.l
LinkedCombatController_ContinueWallBounceAfterCollision:
    addi.l  #0x4000, recMotionY(a5)
    bmi.w  LinkedCombatController_ReturnWithoutPhaseTransition
    bsr.w  LinkedCombatController_SettleVerticalAtOffset16
    beq.w  LinkedCombatController_ReturnWithoutPhaseTransition
    move.w  #0xc, LinkedCombatController_CollisionLaunchBudget(a5)
    move.w  #LinkedCombatController_Phase_BounceRecovery, LinkedCombatController_LifecyclePhase(a5)
    subi.w  #0xf0, recVitality(a5)
    clr.b  recCollisionMembership(a5)
    move.l  recMotionX(a5), d0
    asr.l  #0x3, d0
    move.l  d0, recMotionX(a5)
    move.l  #-0x36000, recMotionY(a5)
    move.l  #LccAnim_WallBounce, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    move.w  #0x4, ScreenShakeXCountdown.w
    move.b  #0xac, d0
    jmp  SoundCommandQueue_Enqueue.l
LinkedCombatController_BounceRecovery:
    clr.b  recCollisionMembership(a5)
    addi.l  #0x4000, recMotionY(a5)
    bmi.w  LinkedCombatController_ReturnWithoutPhaseTransition
    bsr.w  LinkedCombatController_SettleVerticalAtOffset16
    beq.w  LinkedCombatController_ReturnWithoutPhaseTransition
    clr.l  recMotionX(a5)
    clr.l  recMotionY(a5)
    addq.w  #0x4, LinkedCombatController_LifecyclePhase(a5)
    move.l  #LccAnim_BounceRecov, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    move.w  #0x40, LinkedCombatController_FrameCountdown(a5)
    move.w  #0x2, ScreenShakeXCountdown.w
    move.b  #0xac, d0
    jmp  SoundCommandQueue_Enqueue.l
LinkedCombatController_LeapTowardTarget:
    subq.w  #0x1, LinkedCombatController_FrameCountdown(a5)
    bpl.w  LinkedCombatController_ReturnWithoutPhaseTransition
    addq.w  #0x4, LinkedCombatController_LifecyclePhase(a5)
    move.w  #RecControl_RenderMovingPacked, recRenderState(a5)
    move.l  #LccFrame_LeapTarget, recMappingFrame(a5)
    move.w  recScreenY(a5), LinkedCombatController_AttackTargetY(a5)
    move.l  #-0x12000, recMotionY(a5)
    bsr.w  LinkedCombatController_FaceTargetHorizontally
    btst  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    beq.opt  LinkedCombatController_SetLeapMotionRight
    move.l  #-0xc000, recMotionX(a5)
    rts
LinkedCombatController_SetLeapMotionRight:
    move.l  #0xc000, recMotionX(a5)
    rts
LinkedCombatController_LandTowardTarget:
    addi.l  #0x4000, recMotionY(a5)
    bmi.w  LinkedCombatController_ReturnFromDescent
    move.w  recScreenY(a5), d0
    cmp.w  LinkedCombatController_AttackTargetY(a5), d0
    bmi.w  LinkedCombatController_ReturnFromDescent
    move.w  LinkedCombatController_AttackTargetY(a5), recScreenY(a5)
    clr.l  recMotionX(a5)
    clr.l  recMotionY(a5)
    move.w  #Lcc_Phase_ArmTrack, LinkedCombatController_LifecyclePhase(a5)
    move.w  #0x10, LinkedCombatController_FrameCountdown(a5)
    move.l  #LccFrame_LandRecov, recMappingFrame(a5)
    jmp  LinkedArenaCombatPhaseController_LoadDifficultyLandingHeight.l
LinkedCombatController_FallFromCombat:
    addi.l  #0x4000, recMotionY(a5)
    bmi.w  LinkedCombatController_ReturnWithoutPhaseTransition
    cmpi.w  #0x100, recScreenY(a5)
    bmi.w  LinkedCombatController_ReturnWithoutPhaseTransition
    bsr.w  LinkedCombatController_SettleVerticalAtOffset16
    beq.opt  LinkedCombatController_SelectAttackOrFanPattern
    move.w  #0x8, LinkedCombatController_FrameCountdown(a5)
LinkedCombatController_EnterAttackPreparation:
    move.w  #Lcc_Phase_ArmTrack, LinkedCombatController_LifecyclePhase(a5)
    move.b  #(1<<CollisionList2Bit|1<<CollisionList6Bit), recCollisionMembership(a5)
    move.b  #LccEvt_None, LinkedCombatController_CombatEventBits(a5)
    move.l  #LccAnim_Neutral, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    clr.l  recMotionX(a5)
    clr.l  recMotionY(a5)
    move.b  #0xb1, d0
    jmp  SoundCommandQueue_Enqueue.l
LinkedCombatController_SelectAttackOrFanPattern:
    cmpi.w  #RunningRank_Level6, RunningRank.w
    bmi.w  LinkedCombatController_KeepGroundCollision
    bra.w  LinkedCombatController_CheckLinkedBodyCollision
LinkedCombatController_PrepareFanAttack:
    tst.w  LinkedCombatController_FrameCountdown(a5)
    bne.opt  LinkedCombatController_DescendAfterAttack
    bsr.w  LinkedCombatController_SpawnFanByRunningRank
LinkedCombatController_DescendAfterAttack:
    subq.w  #0x1, LinkedCombatController_FrameCountdown(a5)
    bpl.w  LinkedCombatController_ReturnWithoutPhaseTransition
    addq.w  #0x4, LinkedCombatController_LifecyclePhase(a5)
    move.l  LinkedCombatController_SavedMotionX(a5), recMotionX(a5)
    move.w  #RecControl_RenderMovingTimedPacked, recRenderState(a5)
    move.b  #0xb0, d0
    jsr  SoundCommandQueue_Enqueue.l
    clr.w  recWordMappingTimer(a5)
    cmpi.w  #Lcc_Phase_LandDescent, LinkedCombatController_LifecyclePhase(a5)
    bne.opt  LinkedCombatController_SelectLandingMapping
LinkedCombatController_SelectDescendMapping:
    move.l  #LccAnim_DescendAtk, recMappingFrame(a5)
    rts
LinkedCombatController_LandAndResumeCombat:
    addi.l  #0x4000, recMotionY(a5)
    bmi.opt  LinkedCombatController_CheckHighRankLanding
    move.b  #(1<<CollisionList2Bit|1<<CollisionList6Bit), recCollisionMembership(a5)
    move.w  LinkedCombatController_LifecyclePhase(a5), d0
    move.w  #Lcc_Phase_ApproachLand, LinkedCombatController_LifecyclePhase(a5)
    clr.w  recWordMappingTimer(a5)
    cmpi.w  #Lcc_Phase_LandDescent, d0
    bne.opt  LinkedCombatController_SelectDescendMapping
LinkedCombatController_SelectLandingMapping:
    move.l  #LccAnim_GroundLand, recMappingFrame(a5)
LinkedCombatController_ReturnFromDescent:
    rts
LinkedCombatController_CheckHighRankLanding:
    cmpi.w  #RunningRank_Level3, RunningRank.w
    bmi.w  LinkedCombatController_KeepGroundCollision
LinkedCombatController_CheckMidRankLanding:
    cmpi.w  #RunningRank_Level4, RunningRank.w
    bmi.w  LinkedCombatController_KeepGroundCollision
LinkedCombatController_CheckLinkedBodyCollision:
    btst  #LccBnd_AirborneFallBit, LinkedCombatController_BoundaryEventBits(a5)
    beq.opt  LinkedCombatController_KeepGroundCollision
    move.b  #(1<<CollisionList2Bit|1<<CollisionList6Bit|1<<CollisionList7Bit), recCollisionMembership(a5)
    move.l  #RecBounds(0, 12, -16, 16), recSecondaryBoundsLocalTop(a5)
    bclr  #CollisionStatus_MutualTargetBit, recCollisionStatus(a5)
    beq.opt  LinkedCombatController_ReturnFromDescent
    move.w  recCollisionLink40(a5), d0
    beq.opt  LinkedCombatController_ReturnFromDescent
LinkedCombatController_BeginLinkedBodyRide:
    move.w  #LinkedCombatController_Phase_LinkedBodyStep, LinkedCombatController_LifecyclePhase(a5)
    move.l  #LccAnim_BodyRide, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    move.w  #RecControl_RenderPacked|RecControl_TimedMapping, recRenderState(a5)
    clr.w  LinkedCombatController_GrabStepOffset(a5)
    clr.b  recCollisionMembership(a5)
    bclr  #LccBnd_AirborneFallBit, LinkedCombatController_BoundaryEventBits(a5)
    movea.w  d0, a0
    bset  #CollisionPolicy_HeldBit, recCollisionPolicy(a0)
    move.w  recScreenX(a5), recScreenX(a0)
    move.w  recScreenY(a5), recScreenY(a0)
    moveq  #0, d0
    move.l  d0, recMotionX(a5)
    move.l  d0, recMotionY(a5)
    cmpi.w  #0x120, recScreenX(a5)
    bpl.opt  LinkedCombatController_SetLinkedBodyFacingFlip
    bclr  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    rts
LinkedCombatController_SetLinkedBodyFacingFlip:
    bset  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    rts
LinkedCombatController_KeepGroundCollision:
    move.b  #(1<<CollisionList2Bit|1<<CollisionList6Bit), recCollisionMembership(a5)
    rts
LinkedCombatController_ApproachTargetAfterLanding:
    addi.l  #0x4000, recMotionY(a5)
    btst  #LccBnd_LeftWallBit, LinkedCombatController_BoundaryEventBits(a5)
    bne.opt  LinkedCombatController_SetFacingLeftAtBoundary
    btst  #LccBnd_RightWallBit, LinkedCombatController_BoundaryEventBits(a5)
    bne.opt  LinkedCombatController_SetFacingRightAtBoundary
    bsr.w  LinkedCombatController_SettleVerticalAtOffset16
    beq.w  LinkedCombatController_CheckMidRankLanding
    bclr  #CollisionStatus_MutualTargetBit, recCollisionStatus(a5)
    beq.opt  LinkedCombatController_ResumeGroundedAttack
    move.w  recCollisionLink40(a5), d0
    bne.w  LinkedCombatController_BeginLinkedBodyRide
LinkedCombatController_ResumeGroundedAttack:
    bclr  #LccBnd_AirborneFallBit, LinkedCombatController_BoundaryEventBits(a5)
    move.w  #0x4, LinkedCombatController_FrameCountdown(a5)
    bra.w  LinkedCombatController_EnterAttackPreparation
LinkedCombatController_SetFacingLeftAtBoundary:
    bclr  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    bra.opt  LinkedCombatController_BeginCounterattackLaunch
LinkedCombatController_SetFacingRightAtBoundary:
    bset  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
LinkedCombatController_BeginCounterattackLaunch:
    move.w  #Lcc_Phase_AerialCounter, LinkedCombatController_LifecyclePhase(a5)
    move.w  #RecControl_RenderMovingTimedPacked, recRenderState(a5)
    move.l  #LccAnim_CounterLaunch, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    clr.l  recMotionX(a5)
    clr.l  recMotionY(a5)
    move.w  #0x14, LinkedCombatController_FrameCountdown(a5)
    move.b  #(1<<CollisionList6Bit), recCollisionMembership(a5)
    move.b  #1<<LccEvt_NoContactBit, LinkedCombatController_CombatEventBits(a5)
    bclr  #LccBnd_AirborneFallBit, LinkedCombatController_BoundaryEventBits(a5)
    move.b  #0xb0, d0
    jmp  SoundCommandQueue_Enqueue.l
LinkedCombatController_AerialCounterattack:
    subq.w  #0x1, LinkedCombatController_FrameCountdown(a5)
    bpl.w  LinkedCombatController_ReturnFromDescent
    cmpi.w  #RunningRank_Level2, RunningRank.w
    bmi.opt  LinkedCombatController_ReturnToGroundedCombat
    cmpi.w  #RunningRank_Level3, RunningRank.w
    bpl.opt  LinkedCombatController_BeginAerialCounterattack
    btst  #0x1, RandomState_Byte1.w
    bne.opt  LinkedCombatController_ReturnToGroundedCombat
LinkedCombatController_BeginAerialCounterattack:
    addq.w  #0x4, LinkedCombatController_LifecyclePhase(a5)
    move.b  #(1<<CollisionList3Bit), recCollisionMembership(a5)
    move.l  #LccAnim_AerialCounter, recMappingFrame(a5)
    move.l  #0x4c000, recMotionX(a5)
    move.l  #-0x1c000, recMotionY(a5)
    move.l  #RecBounds(-1, 8, -16, 16), recSecondaryBoundsLocalTop(a5)
    move.w  #0x12, recDamage(a5)
    bra.opt  LinkedCombatController_FinalizeCounterattackMotion
LinkedCombatController_ReturnToGroundedCombat:
    move.w  #Lcc_Phase_ApproachLand, LinkedCombatController_LifecyclePhase(a5)
    move.b  #(1<<CollisionList2Bit|1<<CollisionList6Bit), recCollisionMembership(a5)
    move.l  #LccAnim_GroundLand, recMappingFrame(a5)
    move.l  #0x18000, recMotionX(a5)
    move.l  #-0x10000, recMotionY(a5)
LinkedCombatController_FinalizeCounterattackMotion:
    clr.b  LinkedCombatController_BoundaryEventBits(a5)
    bclr  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    clr.w  recWordMappingTimer(a5)
    cmpi.w  #0x120, recScreenX(a5)
    bmi.opt  LinkedCombatController_ReturnFromCounterattackSetup
    bset  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    neg.l  recMotionX(a5)
LinkedCombatController_ReturnFromCounterattackSetup:
    rts
LinkedCombatController_ReturnToGroundCombat:
    addi.l  #0x4000, recMotionY(a5)
    bmi.w  LinkedCombatController_ReturnFromDescent
    bsr.w  LinkedCombatController_SettleVerticalAtOffset16
    beq.w  LinkedCombatController_ReturnFromDescent
    move.w  #0xc, LinkedCombatController_FrameCountdown(a5)
    bra.w  LinkedCombatController_EnterAttackPreparation
LinkedCombatController_PrepareBodyRam:
    subq.w  #0x1, LinkedCombatController_FrameCountdown(a5)
    bpl.w  LinkedCombatController_ReturnFromDescent
    addq.w  #0x4, LinkedCombatController_LifecyclePhase(a5)
    bsr.w  LinkedCombatController_FaceTargetHorizontally
    btst  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    beq.opt  LinkedCombatController_SetBodyRamMotionRight
    move.l  #-0x80000, recMotionX(a5)
    rts
LinkedCombatController_SetBodyRamMotionRight:
    move.l  #0x80000, recMotionX(a5)
    rts
LinkedCombatController_BodyRamWithTrail:
    bsr.w  LinkedCombatController_SpawnBodyEveryFourthFrame
    btst  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    beq.opt  LinkedCombatController_DecelerateBodyRamRight
    addi.l  #0x4000, recMotionX(a5)
    beq.opt  LinkedCombatController_FinishBodyRam
    cmpi.l  #-0x18000, recMotionX(a5)
    bpl.opt  LinkedCombatController_EnableContactNearRamEnd
    rts
LinkedCombatController_DecelerateBodyRamRight:
    subi.l  #0x4000, recMotionX(a5)
    beq.opt  LinkedCombatController_FinishBodyRam
    cmpi.l  #0x18000, recMotionX(a5)
    bmi.opt  LinkedCombatController_EnableContactNearRamEnd
    rts
LinkedCombatController_EnableContactNearRamEnd:
    move.b  #(1<<CollisionList2Bit|1<<CollisionList6Bit), recCollisionMembership(a5)
    move.b  #LccEvt_None, LinkedCombatController_CombatEventBits(a5)
    rts
LinkedCombatController_FinishBodyRam:
    move.l  #LccAnim_Neutral, recMappingFrame(a5)
    bsr.w  LinkedCombatController_FaceTargetHorizontally
    bra.w  LinkedCombatController_EnterCombatWithRankTimer
LinkedCombatController_BodySyncWait:
    subq.w  #0x1, LinkedCombatController_FrameCountdown(a5)
    bpl.opt  LinkedCombatController_UpdateLinkedBodyPosition
    addq.w  #0x4, LinkedCombatController_LifecyclePhase(a5)
    move.w  #0x40, LinkedCombatController_FrameCountdown(a5)
    move.l  #LccAnim_SyncAttack, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    bra.opt  LinkedCombatController_UpdateLinkedBodyPosition
LinkedCombatController_BodySyncAttack:
    subq.w  #0x1, LinkedCombatController_FrameCountdown(a5)
    bpl.opt  LinkedCombatController_UpdateLinkedBodyPosition
    subq.w  #0x4, LinkedCombatController_LifecyclePhase(a5)
    move.w  #0x60, LinkedCombatController_FrameCountdown(a5)
    move.l  #LccAnim_BodyIdle, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    bra.opt  LinkedCombatController_UpdateLinkedBodyPosition
LinkedCombatController_BodySyncReturn:
    bsr.w  LinkedCombatController_FaceTargetHorizontally
    subq.w  #0x1, LinkedCombatController_FrameCountdown(a5)
    bpl.opt  LinkedCombatController_PositionLinkedBody
    subq.w  #0x8, LinkedCombatController_LifecyclePhase(a5)
    move.w  #0x10, LinkedCombatController_FrameCountdown(a5)
    move.l  #LccAnim_BodyIdle, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    bra.opt  LinkedCombatController_PositionLinkedBody
LinkedCombatController_UpdateLinkedBodyPosition:
    bsr.w  LinkedCombatController_FaceTargetHorizontally
    cmpi.w  #0x110, recScreenY(a5)
    bpl.opt  LinkedCombatController_CheckLinkedBodyHeight
    cmpi.w  #0xf8, recScreenY(a0)
    bpl.w  LinkedCombatController_BeginDescendingFall
    bra.opt  LinkedCombatController_CheckLinkedBodyDistance
LinkedCombatController_CheckLinkedBodyHeight:
    cmpi.w  #0xd1, recScreenY(a0)
    bmi.w  LinkedCombatController_BeginAirborneFall
LinkedCombatController_CheckLinkedBodyDistance:
    cmpi.w  #0x60, d0
    bpl.opt  LinkedCombatController_CheckLinkedBodyRange
    bra.w  LinkedCombatController_InitializeCombatTracking
LinkedCombatController_CheckLinkedBodyRange:
    move.w  LinkedCombatController_CombatCycle(a5), d1
    andi.w  #LccCycle_Mask512, d1
    bne.opt  LinkedCombatController_CheckLinkedBodyCadence
    cmpi.w  #0x90, d0
    bpl.w  LinkedCombatController_EnterPatternSpawnLoop
LinkedCombatController_CheckLinkedBodyCadence:
    cmpi.w  #0x20, d0
    bpl.w  LinkedCombatController_StartLinkedBodyAnimation
LinkedCombatController_StartLinkedBodyAnimation:
    btst  #LccEvt_EmitterAtkBit, LinkedCombatController_CombatEventBits(a5)
    beq.opt  LinkedCombatController_PositionLinkedBody
    move.w  #LinkedCombatController_Phase_BodySyncAttack, LinkedCombatController_LifecyclePhase(a5)
    move.w  #0x8, LinkedCombatController_FrameCountdown(a5)
    move.l  #LccAnim_SyncTrans, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
LinkedCombatController_PositionLinkedBody:
    movea.w  #LinkedCombatController_EmitterRecordOffset, a0
    move.w  recScreenX(a5), recScreenX(a0)
    move.w  recScreenY(a5), recScreenY(a0)
    subi.w  #0xb, recScreenY(a0)
    btst  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    beq.opt  LinkedCombatController_OffsetLinkedBodyRight
    subi.w  #0x24, recScreenX(a0)
    rts
LinkedCombatController_OffsetLinkedBodyRight:
    addi.w  #0x24, recScreenX(a0)
    rts
LinkedCombatController_BodySyncIdle:
    move.w  #RecControl_RenderMovingPacked, recRenderState(a5)
    bsr.w  LinkedCombatController_FaceTargetHorizontally
    cmpi.w  #0x110, recScreenY(a5)
    bpl.opt  LinkedCombatController_CheckLinkedBodyHeightAlt
    cmpi.w  #0xf8, recScreenY(a0)
    bpl.w  LinkedCombatController_BeginDescendingFall
    bra.opt  LinkedCombatController_CheckLinkedBodyDistanceAlt
LinkedCombatController_CheckLinkedBodyHeightAlt:
    cmpi.w  #0xd0, recScreenY(a0)
    bmi.w  LinkedCombatController_BeginAirborneFall
LinkedCombatController_CheckLinkedBodyDistanceAlt:
    cmpi.w  #0x70, d0
    bpl.w  LinkedCombatController_BeginShortFall
    clr.l  recMotionX(a5)
    move.l  #LccFrame_BodyOrbit, recMappingFrame(a5)
    subq.w  #0x1, LinkedCombatController_IdleCountdown(a5)
    bpl.w  LinkedCombatController_CheckLinkedBodyInput
/* The preceding countdown branch reconverges here; it does not delay decisions. */
LinkedCombatController_CheckLinkedBodyInput:
    cmpi.w  #0x38, d0
    bmi.w  LinkedCombatController_EnterProjectileLaunchSetup
    btst  #PadButton_BBit, playerHeldInput(a0)
    bne.w  LinkedCombatController_EnterPlayerCollisionAttack
    rts
LinkedCombatController_LinkedBodySetup:
    bclr  #CollisionStatus_MutualTargetBit, recCollisionStatus(a5)
    beq.opt  LinkedCombatController_ContinueLinkedBodyWait
    move.w  recCollisionLink40(a5), d0
    bne.opt  LinkedCombatController_BeginLinkedBodyCarry
LinkedCombatController_ContinueLinkedBodyWait:
    subq.w  #0x1, LinkedCombatController_FrameCountdown(a5)
    bpl.w  LinkedCombatController_ReturnFromDescent
    btst  #SceneFrame_ParityBit, SceneFrameCounter_LowByte.w
    bne.w  LinkedCombatController_BeginShortFall
    bra.w  LinkedCombatController_EnterProjectileLaunchSetup
LinkedCombatController_BeginLinkedBodyCarry:
    move.w  #LinkedCombatController_Phase_LinkedBodyOrbit, LinkedCombatController_LifecyclePhase(a5)
    move.w  #RecControl_RenderMovingTimedPacked, recRenderState(a5)
    move.l  #LccAnim_BodyCarry, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    move.w  #0xc, LinkedCombatController_CaptureHoldTimer(a5)
    clr.b  recCollisionMembership(a5)
    movea.w  recCollisionLink40(a5), a0
    bset  #CollisionPolicy_HeldBit, recCollisionPolicy(a0)
    move.w  recScreenX(a5), recScreenX(a0)
    move.w  recScreenY(a5), recScreenY(a0)
    moveq  #0, d0
    move.l  d0, recMotionX(a5)
    move.l  d0, recMotionY(a5)
    cmpi.w  #0x120, recScreenX(a5)
    bpl.opt  LinkedCombatController_SetLinkedBodyCarryMotionRight
    bclr  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    move.w  #0x100, LinkedCombatController_GrabOrbitAngle(a5)
    move.l  #0xc000, recMotionX(a5)
    rts
LinkedCombatController_SetLinkedBodyCarryMotionRight:
    bset  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    move.w  #0x0, LinkedCombatController_GrabOrbitAngle(a5)
    move.l  #-0xc000, recMotionX(a5)
    rts
LinkedCombatController_LinkedBodyOrbit:
    movea.w  recCollisionLink40(a5), a0
    bset  #CollisionPolicy_HeldBit, recCollisionPolicy(a0)
    clr.l  recMotionX(a0)
    clr.l  recMotionY(a0)
    subq.w  #0x1, LinkedCombatController_CaptureHoldTimer(a5)
    bmi.opt  LinkedCombatController_ReleaseLinkedBodyAfterTimer
    bsr.w  LinkedCombatController_SpawnBodyEveryFourthFrame
    bra.opt  LinkedCombatController_UpdateLinkedBodyOrbit
LinkedCombatController_ReleaseLinkedBodyAfterTimer:
    clr.l  recMotionX(a5)
    btst  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    bne.opt  LinkedCombatController_AccelerateLinkedBodyLeft
    addi.w  #0x20, LinkedCombatController_GrabOrbitAngle(a5)
    cmpi.w  #0x1c0, LinkedCombatController_GrabOrbitAngle(a5)
    bne.opt  LinkedCombatController_UpdateLinkedBodyOrbit
    move.l  #0x64000, recMotionX(a0)
    bra.opt  LinkedCombatController_LaunchLinkedBody
LinkedCombatController_AccelerateLinkedBodyLeft:
    subi.w  #0x20, LinkedCombatController_GrabOrbitAngle(a5)
    andi.w  #TrigWave_OffsetMask, LinkedCombatController_GrabOrbitAngle(a5)
    cmpi.w  #0x140, LinkedCombatController_GrabOrbitAngle(a5)
    bne.opt  LinkedCombatController_UpdateLinkedBodyOrbit
    move.l  #-0x64000, recMotionX(a0)
LinkedCombatController_LaunchLinkedBody:
    bset  #CollisionPolicy_ReceivedAttackTagBit, recCollisionPolicy(a0)
    bclr  #CollisionPolicy_HeldBit, recCollisionPolicy(a0)
    move.l  #-0x38000, recMotionY(a0)
    clr.w  recCollisionLink40(a5)
    move.w  #Lcc_Phase_ArmTrack, LinkedCombatController_LifecyclePhase(a5)
    move.w  #0x10, LinkedCombatController_GrabOrbitAngle(a5)
    rts
LinkedCombatController_UpdateLinkedBodyOrbit:
    movea.l  #SineTable, a1
    movea.l  #CosineTable, a2
    move.w  LinkedCombatController_GrabOrbitAngle(a5), d2
    andi.w  #TrigWave_OffsetMask, d2
    move.w  (a1, d2.w), d0
    move.w  (a2, d2.w), d1
    ext.l  d0
    ext.l  d1
    asl.l  #0x6, d0
    asl.l  #0x7, d1
    add.l  recScreenY(a5), d0
    add.l  recScreenX(a5), d1
    move.l  d0, recScreenY(a0)
    move.l  d1, recScreenX(a0)
    subq.w  #0x8, recScreenY(a0)
    btst  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    bne.opt  LinkedCombatController_OffsetLinkedBodyLeft
    addi.w  #0x10, recScreenX(a0)
    rts
LinkedCombatController_OffsetLinkedBodyLeft:
    subi.w  #0x10, recScreenX(a0)
    rts
LinkedCombatController_LinkedBodyStep:
    movea.w  recCollisionLink40(a5), a0
    bset  #CollisionPolicy_HeldBit, recCollisionPolicy(a0)
    clr.l  recMotionX(a0)
    clr.l  recMotionY(a0)
    cmpi.w  #0x1, recWordMappingTimer(a5)
    bne.opt  LinkedCombatController_UpdateLinkedBodyStep
    addq.w  #0x4, LinkedCombatController_GrabStepOffset(a5)
    cmpi.w  #0x8, LinkedCombatController_GrabStepOffset(a5)
    bmi.opt  LinkedCombatController_UpdateLinkedBodyStep
    bset  #CollisionPolicy_ReceivedAttackTagBit, recCollisionPolicy(a0)
    bclr  #CollisionPolicy_HeldBit, recCollisionPolicy(a0)
    move.l  #-0x48000, recMotionY(a0)
    clr.w  recCollisionLink40(a5)
    move.w  #LinkedCombatController_Phase_DescendAfterAttack, LinkedCombatController_LifecyclePhase(a5)
    move.w  #RecControl_RenderMovingTimedPacked, recRenderState(a5)
    move.l  #LccAnim_DescendAtk, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    btst  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    bne.opt  LinkedCombatController_LaunchLinkedBodyReverse
    move.l  #0x54000, recMotionX(a0)
    rts
LinkedCombatController_LaunchLinkedBodyReverse:
    move.l  #-0x54000, recMotionX(a0)
    rts
LinkedCombatController_UpdateLinkedBodyStep:
    movea.l  #LinkedCombatController_CapturedPlayerStepOffsets, a1
    move.w  LinkedCombatController_GrabStepOffset(a5), d0
    move.w  (a1, d0.w), d1
    addq.w  #0x2, d0
    move.w  (a1, d0.w), d2
    btst  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    beq.opt  LinkedCombatController_ApplyLinkedBodyStepOffset
    neg.w  d1
LinkedCombatController_ApplyLinkedBodyStepOffset:
    add.w  recScreenX(a5), d1
    add.w  recScreenY(a5), d2
    move.w  d1, recScreenX(a0)
    move.w  d2, recScreenY(a0)
    rts

/*
 * Captured player integer XY pairs; +48 byte offsets 0/4 advance by four
 * when the mapping timer equals 1. The second pair is mirrored with facing.
 */
LinkedCombatController_CapturedPlayerStepOffsets:
    .2byte  0, 0
    .2byte  16, -16

LinkedCombatController_ProjectileLaunchSetup:
    subq.w  #0x1, LinkedCombatController_FrameCountdown(a5)
    bpl.opt  LinkedCombatController_ReturnFromProjectileLaunch
    addq.w  #0x4, LinkedCombatController_LifecyclePhase(a5)
    move.w  #0x4, ScreenShakeXCountdown.w
    move.l  #LccFrame_ProjLaunch, recMappingFrame(a5)
    move.b  #(1<<CollisionList3Bit), recCollisionMembership(a5)
    move.l  #RecBounds(-8, 8, -8, 8), recSecondaryBoundsLocalTop(a5)
    move.w  #0xe, recDamage(a5)
    move.l  #-0x58000, recMotionY(a5)
    btst  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    beq.opt  LinkedCombatController_SetProjectileLaunchMotionRight
    move.l  #-0x40000, recMotionX(a5)
    move.l  #0x4000, LinkedCombatController_LaunchAcceleration(a5)
    rts
LinkedCombatController_SetProjectileLaunchMotionRight:
    move.l  #0x40000, recMotionX(a5)
    move.l  #-0x4000, LinkedCombatController_LaunchAcceleration(a5)
LinkedCombatController_ReturnFromProjectileLaunch:
    rts
LinkedCombatController_ProjectileArc:
    tst.l  recMotionX(a5)
    beq.opt  LinkedCombatController_ApplyProjectileArcAcceleration
    move.l  LinkedCombatController_LaunchAcceleration(a5), d0
    add.l  d0, recMotionX(a5)
LinkedCombatController_ApplyProjectileArcAcceleration:
    addi.l  #0x4000, recMotionY(a5)
    bmi.opt  LinkedCombatController_ReturnFromProjectileArc
    move.w  #Lcc_Phase_ApproachLand, LinkedCombatController_LifecyclePhase(a5)
    move.w  #RecControl_RenderMovingTimedPacked, recRenderState(a5)
    move.l  #LccAnim_GroundLand, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    move.b  #(1<<CollisionList2Bit|1<<CollisionList6Bit), recCollisionMembership(a5)
    move.b  #1<<LccEvt_NoContactBit, LinkedCombatController_CombatEventBits(a5)
LinkedCombatController_ReturnFromProjectileArc:
    rts
/* Positive/negative speed branches adjust D0 only and return WITHOUT storing
 * it. Only the low-speed branch clears recMotionX. Do not add a writeback. */
LinkedCombatController_OrbitRecovery:
    subq.w  #0x1, LinkedCombatController_FrameCountdown(a5)
    bmi.w  LinkedCombatController_InitializeCombatTracking
    bclr  #LccEvt_FollowerHitBit, LinkedCombatController_CombatEventBits(a5)
    beq.opt  LinkedCombatController_ReturnFromOrbitUpdate
    addq.w  #0x1, LinkedCombatController_FrameCountdown(a5)
    move.l  #LccFrame_BodyOrbit, recMappingFrame(a5)
    btst  #LccBnd_PlayerAboveBit, LinkedCombatController_BoundaryEventBits(a5)
    beq.opt  LinkedCombatController_ApplyOrbitHorizontalDeceleration
    move.l  #LccFrame_OrbitHigh, recMappingFrame(a5)
LinkedCombatController_ApplyOrbitHorizontalDeceleration:
    move.l  recMotionX(a5), d0
    beq.opt  LinkedCombatController_ReturnFromOrbitUpdate
    tst.l  d0
    bpl.opt  LinkedCombatController_ApplyOrbitHorizontalAcceleration
    bclr  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    cmpi.l  #-0x3000, d0
    bpl.opt  LinkedCombatController_StopOrbitHorizontalMotion
    addi.l  #0x2000, d0
    rts
LinkedCombatController_ApplyOrbitHorizontalAcceleration:
    bset  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    cmpi.l  #0x3000, d0
    bmi.opt  LinkedCombatController_StopOrbitHorizontalMotion
    subi.l  #0x2000, d0
    rts
LinkedCombatController_StopOrbitHorizontalMotion:
    clr.l  recMotionX(a5)
LinkedCombatController_ReturnFromOrbitUpdate:
    rts
LinkedCombatController_PatternSpawnLoop:
    bclr  #CollisionStatus_MutualTargetBit, recCollisionStatus(a5)
    beq.opt  LinkedCombatController_ContinuePatternSpawn
    tst.w  recCollisionLink40(a5)
    bne.w  LinkedCombatController_BeginLinkedBodyCarry
LinkedCombatController_ContinuePatternSpawn:
    subq.w  #0x1, LinkedCombatController_FrameCountdown(a5)
    bpl.w  LinkedCombatController_ReturnFromDescent
    move.w  #0x8, LinkedCombatController_FrameCountdown(a5)
    cmpi.w  #Difficulty_Hard, DifficultySetting.w
    bmi.opt  LinkedCombatController_SelectPatternSpawnCadence
    move.w  #0x4, LinkedCombatController_FrameCountdown(a5)
LinkedCombatController_SelectPatternSpawnCadence:
    subq.w  #0x1, LinkedCombatController_PatternBudget(a5)
    bpl.opt  LinkedCombatController_BeginPatternSpawn
    move.w  #LinkedCombatController_Phase_EnterCombat, LinkedCombatController_LifecyclePhase(a5)
    move.w  #0x8, LinkedCombatController_FrameCountdown(a5)
LinkedCombatController_BeginPatternSpawn:
    addq.w  #0x4, LinkedCombatController_LifecyclePhase(a5)
    moveq  #-16, d5
    moveq  #-7, d6
    moveq  #0, d7
    bra.w  LinkedCombatController_SelectSpreadAngleAndVelocity
LinkedCombatController_PatternSpawnRecovery:
    bclr  #CollisionStatus_MutualTargetBit, recCollisionStatus(a5)
    beq.opt  LinkedCombatController_ContinuePatternRecovery
    tst.w  recCollisionLink40(a5)
    bne.w  LinkedCombatController_BeginLinkedBodyCarry
LinkedCombatController_ContinuePatternRecovery:
    subq.w  #0x1, LinkedCombatController_FrameCountdown(a5)
    bpl.w  LinkedCombatController_ReturnFromDescent
    subq.w  #0x4, LinkedCombatController_LifecyclePhase(a5)
    move.w  #0x8, LinkedCombatController_FrameCountdown(a5)
    move.l  #LccAnim_PatternSpawn, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    bra.w  LinkedCombatController_FaceTargetHorizontally
LinkedCombatController_WallBreakLaunch:
    addi.l  #0x4000, recMotionY(a5)
    bmi.opt  LinkedCombatController_BusyWaitForTransition
    bsr.w  LinkedCombatController_SettleVerticalAtOffset16
    beq.opt  LinkedCombatController_BusyWaitForTransition
    addq.w  #0x4, LinkedCombatController_LifecyclePhase(a5)
    bset  #PlayerEncounterTransitionLatchBit, Player1EncounterTransitionField.w
    bset  #PlayerEncounterTransitionLatchBit, Player2EncounterTransitionField.w
    move.w  #0xa, ScreenShakeXCountdown.w
    move.b  #0xac, d0
    jsr  SoundCommandQueue_Enqueue.l
    move.w  recScreenY(a5), LinkedCombatController_DefeatReturnY(a5)
    move.l  #LccAnim_WallBounce, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    move.l  #-0x34000, recMotionY(a5)
    move.l  recMotionX(a5), d0
    asr.l  #0x2, d0
    move.l  d0, recMotionX(a5)
LinkedCombatController_BusyWaitForTransition:
    move.w  #0x6000, d7
LinkedCombatController_BusyWaitLoop:
    dbra  d7, LinkedCombatController_BusyWaitLoop
    rts
LinkedCombatController_WallBreakDescent:
    addi.l  #0x4000, recMotionY(a5)
    bmi.opt  LinkedCombatController_BusyWaitForTransition
    move.w  LinkedCombatController_DefeatReturnY(a5), d0
    cmp.w  recScreenY(a5), d0
    bpl.opt  LinkedCombatController_BusyWaitForTransition
    addq.w  #0x4, LinkedCombatController_LifecyclePhase(a5)
    move.w  LinkedCombatController_DefeatReturnY(a5), recScreenY(a5)
    move.l  #LccAnim_BounceRecov, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    move.b  #0xac, d0
    jsr  SoundCommandQueue_Enqueue.l
    move.w  #0x6, ScreenShakeXCountdown.w
    move.w  #0x13, LinkedCombatController_DefeatReturnY(a5)
    clr.l  recMotionX(a5)
    clr.l  recMotionY(a5)
    bra.opt  LinkedCombatController_BusyWaitForTransition
/* Install CB00 $0604 without clearing its other fields. Retire the CBC0..E000,
 * A800 and C800..C980 populations with selectors 0/0; CB00 and CB60 survive.
 * CB60 waits at $98 for its defeat piece to mark it retired. */
LinkedCombatController_FinalizeEncounter:
    subq.w  #0x1, LinkedCombatController_FrameCountdown(a5)
    bpl.opt  LinkedCombatController_BusyWaitForTransition
    addq.w  #0x4, LinkedCombatController_LifecyclePhase(a5)
    movea.w  a5, a0
    suba.w  #ObjectRecordSize, a0
    move.w  #ObjectSelector_FallingDebrisAnchorController, recType(a0)
    clr.w  FallingDebrisAnchorController_LifecyclePhase(a0)
    bsr.opt  LinkedCombatController_BusyWaitForTransition
    clr.w  d0
    clr.w  d1
    jmp  FinalStageSceneRecords_RetireExceptSelectorPair.l
LinkedCombatController_FinalLifecyclePhase:
    rts

/* Retained entry with no maintained caller; enables contact before shared fall. */
LinkedCombatController_UncalledAirborneContactFall:
    move.b  #(1<<CollisionList2Bit|1<<CollisionList7Bit), recCollisionMembership(a5)
    bra.opt  LinkedCombatController_ApplyAirborneFallSetup
LinkedCombatController_BeginAirborneFall:
    clr.b  recCollisionMembership(a5)
LinkedCombatController_ApplyAirborneFallSetup:
    move.l  #-0x62000, recMotionY(a5)
    move.w  #LinkedCombatController_Phase_DescendAfterAttack, LinkedCombatController_LifecyclePhase(a5)
    move.w  #0xc, LinkedCombatController_FrameCountdown(a5)
LinkedCombatController_StoreFallMotionAndAnimate:
    move.w  #RecControl_RenderPacked|RecControl_TimedMapping|RecControl_ApplyMotionX, recRenderState(a5)
    move.l  recMotionX(a5), LinkedCombatController_SavedMotionX(a5)
    clr.l  recMotionX(a5)
    move.l  #LccAnim_AirColl, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    move.b  #1<<LccEvt_NoContactBit, LinkedCombatController_CombatEventBits(a5)
    move.b  #1<<LccBnd_AirborneFallBit, LinkedCombatController_BoundaryEventBits(a5)
    rts
LinkedCombatController_BeginShortFall:
    clr.b  recCollisionMembership(a5)
    move.w  #LinkedCombatController_Phase_DescendAfterAttack, LinkedCombatController_LifecyclePhase(a5)
    move.l  #-0x30000, recMotionY(a5)
    move.w  #0x4, LinkedCombatController_FrameCountdown(a5)
    btst  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    beq.opt  LinkedCombatController_SetShortFallMotionRight
    move.l  #-0x30000, recMotionX(a5)
    bra.opt  LinkedCombatController_StoreFallMotionAndAnimate
LinkedCombatController_SetShortFallMotionRight:
    move.l  #0x30000, recMotionX(a5)
    bra.opt  LinkedCombatController_StoreFallMotionAndAnimate
LinkedCombatController_BeginLongFall:
    bsr.opt  LinkedCombatController_BeginAirborneFall
    btst  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    beq.opt  LinkedCombatController_SetLongFallMotionRight
    move.l  #-0x32000, LinkedCombatController_SavedMotionX(a5)
    rts
LinkedCombatController_SetLongFallMotionRight:
    move.l  #0x32000, LinkedCombatController_SavedMotionX(a5)
    rts
LinkedCombatController_BeginFanFall:
    bsr.w  LinkedCombatController_BeginAirborneFall
    move.w  #Lcc_Phase_PrepFanAtk, LinkedCombatController_LifecyclePhase(a5)
    move.l  #-0x30000, recMotionY(a5)
    btst  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    beq.opt  LinkedCombatController_SetFanFallMotionLeft
    move.l  #0x30000, LinkedCombatController_SavedMotionX(a5)
    rts
LinkedCombatController_SetFanFallMotionLeft:
    move.l  #-0x30000, LinkedCombatController_SavedMotionX(a5)
    rts

/* Retained entry with no maintained caller; descending contact variant. */
LinkedCombatController_UncalledDescendingContactFall:
    move.b  #(1<<CollisionList2Bit|1<<CollisionList7Bit), recCollisionMembership(a5)
    bra.opt  LinkedCombatController_ApplyDescendingFallSetup
LinkedCombatController_BeginDescendingFall:
    clr.b  recCollisionMembership(a5)
LinkedCombatController_ApplyDescendingFallSetup:
    move.w  #LinkedCombatController_Phase_FallFromCombat, LinkedCombatController_LifecyclePhase(a5)
    move.l  recMotionX(a5), d0
    asr.l  #0x1, d0
    move.l  d0, recMotionX(a5)
    move.l  #-0x10000, recMotionY(a5)
    move.w  #RecControl_RenderMovingTimedPacked, recRenderState(a5)
    move.l  #LccAnim_GroundLand, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    move.b  #1<<LccEvt_NoContactBit, LinkedCombatController_CombatEventBits(a5)
    rts
LinkedCombatController_BeginBoundedFall:
    bsr.opt  LinkedCombatController_BeginDescendingFall
    move.b  #1<<LccBnd_AirborneFallBit, LinkedCombatController_BoundaryEventBits(a5)
    btst  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    beq.opt  LinkedCombatController_SetBoundedFallMotionRight
    move.l  #-0x20000, recMotionX(a5)
    rts
LinkedCombatController_SetBoundedFallMotionRight:
    move.l  #0x20000, recMotionX(a5)
    rts
LinkedCombatController_EnterPlayerCollisionAttack:
    move.b  #0xb9, d0
    jsr  SoundCommandQueue_Enqueue.l
    move.w  #LinkedCombatController_Phase_PrepareBodyRam, LinkedCombatController_LifecyclePhase(a5)
    move.l  #LccAnim_AirColl, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    move.w  #RecControl_RenderMovingTimedPacked, recRenderState(a5)
    move.b  #(1<<CollisionList3Bit), recCollisionMembership(a5)
    move.l  #RecBounds(-1, 16, -12, 28), recSecondaryBoundsLocalTop(a5)
    move.w  #0x8, recDamage(a5)
    move.b  #1<<LccEvt_NoContactBit, LinkedCombatController_CombatEventBits(a5)
    move.w  #0x12, LinkedCombatController_FrameCountdown(a5)
    bsr.w  LinkedCombatController_FaceTargetHorizontally
    btst  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    beq.opt  LinkedCombatController_SetPlayerCollisionMotionLeft
    move.l  #-0xc000, recMotionX(a5)
    rts
LinkedCombatController_SetPlayerCollisionMotionLeft:
    move.l  #0xc000, recMotionX(a5)
    rts
LinkedCombatController_EnterLinkedBodyIdle:
    move.w  #LinkedCombatController_Phase_BodySyncWait, LinkedCombatController_LifecyclePhase(a5)
    move.l  #LccAnim_BodyIdle, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    clr.l  recMotionX(a5)
    move.w  #RecControl_RenderMovingTimedPacked, recRenderState(a5)
    clr.b  recCollisionMembership(a5)
    move.b  #1<<LccEvt_EmitterActBit, LinkedCombatController_CombatEventBits(a5)
    move.w  #0x80, LinkedCombatController_FrameCountdown(a5)
    bra.w  LinkedCombatController_FaceTargetHorizontally
LinkedCombatController_EnterLinkedBodyWait:
    move.w  #LinkedCombatController_Phase_BodySyncIdle, LinkedCombatController_LifecyclePhase(a5)
    clr.l  recMotionX(a5)
    move.b  #(1<<CollisionList2Bit|1<<CollisionList6Bit), recCollisionMembership(a5)
    move.b  #LccEvt_None, LinkedCombatController_CombatEventBits(a5)
    clr.w  LinkedCombatController_FrameCountdown(a5)
    move.w  RandomState.w, d1
    andi.w  #0xff, d1
    addi.w  #0x80, d1
    move.w  d1, LinkedCombatController_IdleCountdown(a5)
    bra.w  LinkedCombatController_FaceTargetHorizontally
LinkedCombatController_EnterLinkedBodySetup:
    move.w  #LinkedCombatController_Phase_LinkedBodySetup, LinkedCombatController_LifecyclePhase(a5)
    move.l  #LccAnim_BodySetup, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    clr.l  recMotionX(a5)
    move.w  #RecControl_RenderMovingTimedPacked, recRenderState(a5)
    move.b  #(1<<CollisionList7Bit), recCollisionMembership(a5)
    move.l  #RecBounds(0, 16, -22, 22), recSecondaryBoundsLocalTop(a5)
    move.b  #1<<LccEvt_NoContactBit, LinkedCombatController_CombatEventBits(a5)
    move.w  #0x8, LinkedCombatController_FrameCountdown(a5)
    bra.w  LinkedCombatController_FaceTargetHorizontally
LinkedCombatController_EnterProjectileLaunchSetup:
    move.w  #Lcc_Phase_ProjSetup, LinkedCombatController_LifecyclePhase(a5)
    move.l  #LccFrame_LandRecov, recMappingFrame(a5)
    clr.l  recMotionX(a5)
    move.w  #RecControl_RenderMovingPacked, recRenderState(a5)
    clr.b  recCollisionMembership(a5)
    move.b  #LccEvt_None, LinkedCombatController_CombatEventBits(a5)
    move.w  #0x8, LinkedCombatController_FrameCountdown(a5)
    bra.w  LinkedCombatController_FaceTargetHorizontally
LinkedCombatController_EnterLinkedBodyOrbit:
    move.w  #LinkedCombatController_Phase_OrbitRecovery, LinkedCombatController_LifecyclePhase(a5)
    move.l  #LccFrame_BodyOrbit, recMappingFrame(a5)
    clr.l  recMotionX(a5)
    move.w  #RecControl_RenderMovingPacked, recRenderState(a5)
    move.b  #(1<<CollisionList6Bit), recCollisionMembership(a5)
    move.b  #LccEvt_FollowerAct, LinkedCombatController_CombatEventBits(a5)
    move.w  #0xa, LinkedCombatController_FrameCountdown(a5)
    bra.w  LinkedCombatController_FaceTargetHorizontally
LinkedCombatController_EnterPatternSpawnLoop:
    move.w  #Lcc_Phase_PatternLoop, LinkedCombatController_LifecyclePhase(a5)
    move.l  #LccAnim_PatternSpawn, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    clr.l  recMotionX(a5)
    move.w  #RecControl_RenderMovingTimedPacked, recRenderState(a5)
    move.b  #1<<LccEvt_NoContactBit, LinkedCombatController_CombatEventBits(a5)
    move.w  #0x8, LinkedCombatController_FrameCountdown(a5)
    move.w  #0x6, LinkedCombatController_PatternBudget(a5)
    cmpi.w  #RunningRank_Level4, RunningRank.w
    bmi.opt  LinkedCombatController_ConfigureAdvancedCollision
    move.b  #(1<<CollisionList6Bit|1<<CollisionList7Bit), recCollisionMembership(a5)
    move.l  #RecBounds(-4, 8, -12, 12), recSecondaryBoundsLocalTop(a5)
    rts
LinkedCombatController_ConfigureAdvancedCollision:
    move.b  #(1<<CollisionList6Bit), recCollisionMembership(a5)
    rts
/* Vertical map response at Y+16, despite the shared historical Walls name.
 * Z=0 iff settlement/bypass applied; callers retain this CCR-dependent branch. */
LinkedCombatController_SettleVerticalAtOffset16:
    moveq  #16, d1
    jmp  MapCollision_SettleVerticalAtYOffset.l
LinkedCombatController_EnterCombatWithRankTimer:
    move.w  #Lcc_Phase_ArmTrack, LinkedCombatController_LifecyclePhase(a5)
    clr.w  recWordMappingTimer(a5)
    movea.l  #LinkedCombatController_TimerByRunningRank, a0
    move.w  RunningRank.w, d0
    move.w  (a0, d0.w), LinkedCombatController_FrameCountdown(a5)
    rts

/*
 * Indexed by RunningRank, the dynamic running-rank offset.
 */
LinkedCombatController_TimerByRunningRank:
    .2byte  0x003C,0x0037,0x0032,0x002C,0x0026,0x001E,0x0012,0x0008

LinkedCombatController_SpawnBodyEveryFourthFrame:
    move.w  SceneFrameCounter.w, d0
    andi.w  #0x3, d0
    bne.opt  LinkedCombatController_ReturnFromTimedBodySpawn
    jsr  FindFreeRecord_D400.l
    bne.opt  LinkedCombatController_ReturnFromTimedBodySpawn
    move.w  #ObjectSelector_TimedRetireEffect, recType(a0)
    move.w  #0xc, LifetimeEffect_Lifetime(a0)
    move.w  #RecControl_RenderEnabled|RecControl_ApplyMotionY, recRenderState(a0)
    move.w  #0x565|VDP_TilePalette2, recTileAttributes(a0)
    move.w  #SingleSprite_Size8x8, recSingleSpriteSizeAndLink(a0)
    move.w  #SingleSprite_Center8x8, recSingleSpriteOffsets(a0)
    move.b  #0x88, recRenderPriorityBucket(a0)
    move.w  recScreenX(a5), recScreenX(a0)
    move.w  recScreenY(a5), recScreenY(a0)
    addi.w  #0x10, recScreenY(a0)
    move.l  #-0xc000, recMotionY(a0)
LinkedCombatController_ReturnFromTimedBodySpawn:
    rts
LinkedCombatController_SelectSpreadAngleAndVelocity:
    movea.l  #LinkedCombatController_SpreadMaskByDifficultySetting, a0
    movea.l  #LinkedCombatController_SpreadBaseByDifficultySetting, a1
    move.w  RandomState.w, d0
    move.w  DifficultySetting.w, d1
    and.w  (a0, d1.w), d0
    add.w  (a1, d1.w), d0
LinkedCombatController_VelocityFromAngleTable:
    movea.l  #SineTable, a0
    movea.l  #CosineTable, a1
    move.w  (a0, d0.w), d4
    move.w  (a1, d0.w), d3
    ext.l  d4
    ext.l  d3
    asl.l  #0x4, d4
    asl.l  #0x4, d3
    bra.opt  LinkedCombatController_InitializeFanRecord

/*
 * Indexed by DifficultySetting, the difficulty setting; masks RandomState.
 */
LinkedCombatController_SpreadMaskByDifficultySetting:
    .2byte  0x0000,0x001E,0x003E,0x007E
/*
 * Indexed by DifficultySetting, the difficulty setting; added to the masked random.
 */
LinkedCombatController_SpreadBaseByDifficultySetting:
    .2byte  0x0100,0x00F0,0x00E0,0x00D0

/* Rank <4: no attempts/scratch write; <8: one angle $100; otherwise three
 * angles $E0/$100/$120. Scratch advances $20 even on allocation failure. */
LinkedCombatController_SpawnFanByRunningRank:
    cmpi.w  #RunningRank_Level2, RunningRank.w
    bmi.opt  LinkedCombatController_ReturnWithoutFanSpawn
    cmpi.w  #RunningRank_Level4, RunningRank.w
    bpl.opt  LinkedCombatController_SelectTripleFanBase
    move.w  #0x100, LinkedCombatController_FanAngleScratch.w
    moveq  #0, d2
    bra.opt  LinkedCombatController_EmitFanVelocity
LinkedCombatController_SelectTripleFanBase:
    move.w  #0xe0, LinkedCombatController_FanAngleScratch.w
    moveq  #2, d2
LinkedCombatController_EmitFanVelocity:
    moveq  #-16, d5
    moveq  #-16, d6
    moveq  #0, d7
    move.w  LinkedCombatController_FanAngleScratch.w, d0
    bsr.opt  LinkedCombatController_VelocityFromAngleTable
    addi.w  #0x20, LinkedCombatController_FanAngleScratch.w
    dbra  d2, LinkedCombatController_EmitFanVelocity
LinkedCombatController_ReturnWithoutFanSpawn:
    rts
/* D3/D4 full velocity, D5/D6 integer offsets, D7 mode gate. Success mutates
 * D5/D6 by adding root XY (and negates D5 for clear H flip); later fan children
 * reuse those mutated registers. Failure leaves offsets unchanged and emits
 * no sound. Phase, fractions, render and collision are left for the child. */
LinkedCombatController_InitializeFanRecord:
    jsr  FindFreeRecord_D400.l
    bne.opt  LinkedCombatController_ReturnFromFanSpawn
    move.b  #0xdb, d0
    jsr  SoundCommandQueue_Enqueue.l
    move.w  #ObjectSelector_EscapingDebris, recType(a0)
    btst  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    bne.opt  LinkedCombatController_ApplyFanVelocityAndPosition
    neg.w  d5
    neg.l  d3
LinkedCombatController_ApplyFanVelocityAndPosition:
    move.l  d3, recMotionX(a0)
    move.l  d4, recMotionY(a0)
    add.w  recScreenX(a5), d5
    move.w  d5, recScreenX(a0)
    add.w  recScreenY(a5), d6
    move.w  d6, recScreenY(a0)
    move.w  d7, EscapingDebris_ModeGate(a0)
LinkedCombatController_ReturnFromFanSpawn:
    rts

/*
 * DE80 collision emitter is enabled by CB60 +5C bit5 and reports bit6.
 * A collision starts a seven-count hold; that first tick returns before drawing.
 * Subsequent hold ticks emit even-frame accelerating appearances. Clearing the
 * root enable bit clears membership/render and resets the timer, not the slot.
 * @input A5.l fixed DE80; phase WORD zero/nonzero; valid +42 short link for births
 * @trash A0 A1 D0
 * @effect own hitbox/render/timer/rows, root bit6, shake/sound and D400 $02CC births
 * @note SP balances; CCR path-dependent. Frame rows cycle every four ticks.
 * Child WORD motion writes retain fractions; +5A/+5E are low words of full
 * acceleration fields +58/+5C, not phase/delay. Unwritten halves survive.
 */
AttachedBodyEmitter_Update:
    tst.w  AttachedBodyEmitter_LifecyclePhase(a5)
    bne.opt  AttachedBodyEmitter_UpdateControllerDrivenPhase
    addq.w  #0x4, AttachedBodyEmitter_LifecyclePhase(a5)
    clr.w  recRenderState(a5)
    move.w  #0xffff, AttachedBodyEmitter_Timer(a5)
    move.l  #RecBounds(-20, 32, -20, 20), recPrimaryBoundsLocalTop(a5)
AttachedBodyEmitter_UpdateControllerDrivenPhase:
    movea.w  #LinkedCombatController_RootRecordOffset, a0
    btst  #LccEvt_EmitterActBit, AttachedBodyEmitter_ControllerFlags(a0)
    beq.w  AttachedBodyEmitter_ResetWhenControllerInactive
    move.b  #(1<<CollisionList2Bit), recCollisionMembership(a5)
    tst.w  AttachedBodyEmitter_Timer(a5)
    bmi.opt  AttachedBodyEmitter_HandleCollisionAfterTimer
    subq.w  #0x1, AttachedBodyEmitter_Timer(a5)
    bra.opt  AttachedBodyEmitter_UpdateActiveFrameTiming
AttachedBodyEmitter_HandleCollisionAfterTimer:
    bclr  #CollisionStatus_Damage2SubjectBit, recCollisionStatus(a5)
    beq.w  AttachedBodyEmitter_ClearControllerActivation
    move.w  #0x7, AttachedBodyEmitter_Timer(a5)
    bset  #LccEvt_EmitterAtkBit, AttachedBodyEmitter_ControllerFlags(a0)
    rts
AttachedBodyEmitter_UpdateActiveFrameTiming:
    move.w  SceneFrameCounter.w, d0
    andi.w  #0xf, d0
    bne.opt  AttachedBodyEmitter_RenderAndSpawnActiveFrame
    move.b  #0xb7, d0
    jsr  SoundCommandQueue_Enqueue.l
AttachedBodyEmitter_RenderAndSpawnActiveFrame:
    move.b  #1<<LccEvt_EmitterActBit, AttachedBodyEmitter_ControllerFlags(a5)
    bset  #LccEvt_EmitterAtkBit, AttachedBodyEmitter_ControllerFlags(a0)
    move.w  #RecControl_RenderEnabled|1<<RecRenderPosition_SuppressShakeBit, recRenderState(a5)
    move.w  #0x2, ScreenShakeXCountdown.w
    move.w  SceneFrameCounter.w, d0
    asl.w  #0x3, d0
    andi.w  #0x18, d0
    movea.l  #AppearanceScriptStep_LinkedCombatAttachedBodyFamily_01, a0
    move.w  (a0, d0.w), recTileAttributes(a5)
    addq.w  #0x2, d0
    move.w  (a0, d0.w), recSingleSpriteSizeAndLink(a5)
    addq.w  #0x2, d0
    move.w  (a0, d0.w), recSingleSpriteOffsets(a5)
    bsr.opt  AttachedBodyEmitter_SpawnBodyEveryOtherFrame
    btst  #SceneFrame_ParityBit, SceneFrameCounter_LowByte.w
    bne.opt  AttachedBodyEmitter_SetOddFramePriority
    move.b  #0x8, recRenderPriorityBucket(a5)
    rts
AttachedBodyEmitter_SetOddFramePriority:
    move.b  #0x88, recRenderPriorityBucket(a5)
    rts
AttachedBodyEmitter_ResetWhenControllerInactive:
    clr.b  recCollisionMembership(a5)
    move.w  #0xffff, AttachedBodyEmitter_Timer(a5)
AttachedBodyEmitter_ClearControllerActivation:
    bclr  #LccEvt_EmitterAtkBit, AttachedBodyEmitter_ControllerFlags(a0)
    clr.w  recRenderState(a5)
    rts
AttachedBodyEmitter_SpawnBodyEveryOtherFrame:
    btst  #SceneFrame_ParityBit, SceneFrameCounter_LowByte.w
    bne.opt  AttachedBodyEmitter_ReturnFromBodySpawn
    jsr  FindFreeRecord_D400.l
    bne.opt  AttachedBodyEmitter_ReturnFromBodySpawn
    move.w  #ObjectSelector_VelocityScriptAppearance, recType(a0)
    move.l  #AppearanceScript_BurstPal3, AppearanceRecord_ScriptCursor(a0)
    move.w  recScreenX(a5), recScreenX(a0)
    move.w  recScreenY(a5), recScreenY(a0)
    move.w  #0x2, recMotionX(a0)
    move.w  #0x1000, GreenAppearanceChild_DeltaXLowWord(a0)
    movea.w  recCollisionLink42(a5), a1
    tst.w  recMotionX(a1)
    bpl.opt  AttachedBodyEmitter_SelectBodyVerticalMotion
    move.w  #0xfffe, recMotionX(a0)
    move.l  #-0x1000, AppearanceRecord_MotionDeltaX(a0)
AttachedBodyEmitter_SelectBodyVerticalMotion:
    tst.w  RandomState.w
    bmi.opt  AttachedBodyEmitter_SetBodyMotionVariantB
    move.w  #0xfffc, recMotionY(a0)
    move.w  #0x3000, GreenAppearanceChild_DeltaYLowWord(a0)
    rts
AttachedBodyEmitter_SetBodyMotionVariantB:
    move.w  #0x4, recMotionY(a0)
    move.l  #-0x3000, AppearanceRecord_MotionDeltaY(a0)
AttachedBodyEmitter_ReturnFromBodySpawn:
    rts
/*
 * Invisible DEE0 contact follower, enabled by CB60 +5C bit4; reports bit7.
 * @input A5.l fixed DEE0; phase WORD zero/nonzero, CB60 root remains live
 * @trash A0 A1 D0
 * @effect own integer XY/membership/status; root full X motion and relative-Y bit
 * @note SP balances; CCR path-dependent. A hit consumes status bit5, validates
 * +42 against P1/P2, then copies X motion and sets +5D bit2 only if player Y is
 * above this follower. Inactive/no valid hit clears root bit7, retaining bit2.
 * Rendering stays disabled; motion/fractions and other private fields survive.
 */
AttachedBodyFollower_Update:
    tst.w  AttachedBodyFollower_LifecyclePhase(a5)
    bne.opt  AttachedBodyFollower_UpdateAttachedBody
    addq.w  #0x4, AttachedBodyFollower_LifecyclePhase(a5)
    clr.w  recRenderState(a5)
    move.l  #RecBounds(-12, 16, -16, 16), recPrimaryBoundsLocalTop(a5)
AttachedBodyFollower_UpdateAttachedBody:
    movea.w  #LinkedCombatController_RootRecordOffset, a0
    btst  #LccEvt_FollowerActBit, AttachedBodyFollower_ControllerFlags(a0)
    beq.opt  AttachedBodyFollower_ResetInactiveAttachment
    move.b  #(1<<CollisionList2Bit), recCollisionMembership(a5)
    move.w  recScreenX(a0), recScreenX(a5)
    move.w  recScreenY(a0), recScreenY(a5)
    bclr  #CollisionStatus_Damage2SubjectBit, recCollisionStatus(a5)
    beq.opt  AttachedBodyFollower_ClearAttachmentTrigger
    cmpi.w  #Player1Record, recCollisionLink42(a5)
    beq.opt  AttachedBodyFollower_PropagateLinkedMotion
    cmpi.w  #Player2Record, recCollisionLink42(a5)
    bne.opt  AttachedBodyFollower_ClearAttachmentTrigger
AttachedBodyFollower_PropagateLinkedMotion:
    bset  #LccEvt_FollowerHitBit, AttachedBodyFollower_ControllerFlags(a0)
    movea.w  recCollisionLink42(a5), a1
    move.l  recMotionX(a1), recMotionX(a0)
    move.w  recScreenY(a1), d0
    cmp.w  recScreenY(a5), d0
    bpl.opt  AttachedBodyFollower_ClearRelativeHeightFlag
    bset  #LccBnd_PlayerAboveBit, AttachedBodyFollower_ControllerStatus(a0)
    rts
AttachedBodyFollower_ClearRelativeHeightFlag:
    bclr  #LccBnd_PlayerAboveBit, AttachedBodyFollower_ControllerStatus(a0)
    rts
AttachedBodyFollower_ResetInactiveAttachment:
    clr.b  recCollisionMembership(a5)
AttachedBodyFollower_ClearAttachmentTrigger:
    bclr  #LccEvt_FollowerHitBit, AttachedBodyFollower_ControllerFlags(a0)
    rts
/*
 * Green fan projectile: install and same-call flight check, then optional escape.
 * @input A5.l D400 projectile; phase WORD 0/4/8; birth +48 WORD is a mode gate
 * @trash A0 A1 D0
 * @effect own render/collision/damage/motion; in-place $02C8 appearance and sound
 * @note SP balances; CCR path-dependent. +48 is tested, NEVER decremented.
 * In phase 4, Y >= $12C or X >= $1A0 wins over hit bit4 and starts escape:
 * Y velocity -$28000, X negated/arithmetic-divided by four, membership cleared.
 * Otherwise bit4 converts to AppearanceScript_ImpactFlashPal0 and negates both velocities.
 * Phase 8 adds Y gravity $4000. No live path reaches the following score thunk.
 */
EscapingDebris_Update:
    tst.w  EscapingDebris_LifecyclePhase(a5)
    bne.opt  EscapingDebris_UpdateFlightPhase
    addq.w  #0x4, EscapingDebris_LifecyclePhase(a5)
    move.w  #RecControl_RenderMovingCulled|1<<RecRenderPosition_SuppressShakeBit, recRenderState(a5)
    move.w  #0x47C|VDP_TilePalette3, recTileAttributes(a5)
    move.w  #SingleSprite_Size16x16, recSingleSpriteSizeAndLink(a5)
    move.w  #SingleSprite_Center16x16, recSingleSpriteOffsets(a5)
    move.b  #(1<<CollisionList2Bit|1<<CollisionList3Bit), recCollisionMembership(a5)
    move.l  #RecBounds(-1, 1, -1, 1), recSecondaryBoundsLocalTop(a5)
    move.l  #RecBounds(-2, 2, -2, 2), recPrimaryBoundsLocalTop(a5)
    move.w  #0x2, recDamage(a5)
EscapingDebris_UpdateFlightPhase:
    cmpi.w  #EscapeDebris_Phase_Fly, EscapingDebris_LifecyclePhase(a5)
    bne.opt  EscapingDebris_ApplyGravity
    cmpi.w  #0x12c, recScreenY(a5)
    bpl.opt  EscapingDebris_BeginEscapeFlight
    cmpi.w  #0x1a0, recScreenX(a5)
    bpl.opt  EscapingDebris_BeginEscapeFlight
    btst  #CollisionStatus_Damage3TargetBit, recCollisionStatus(a5)
    bne.opt  EscapingDebris_ConvertCollisionToExplosion
    tst.w  EscapingDebris_ModeGate(a5)
    beq.opt  EscapingDebris_ReturnAfterTimerCheck
    rts

/* No maintained caller: award BCD 1 then join escape. Not ordinary expiry. */
EscapingDebris_UncalledAwardAndEscape:
    moveq  #1, d0 /* 1 pt (BCD) */
    jsr  AwardScore.l
EscapingDebris_BeginEscapeFlight:
    addq.w  #0x4, EscapingDebris_LifecyclePhase(a5)
    move.l  #-0x28000, recMotionY(a5)
    move.l  recMotionX(a5), d0
    neg.l  d0
    asr.l  #0x2, d0
    move.l  d0, recMotionX(a5)
    clr.b  recCollisionMembership(a5)
    move.b  #0xdc, d0
    jmp  SoundCommandQueue_Enqueue.l
EscapingDebris_ConvertCollisionToExplosion:
    move.w  #ObjectSelector_ScriptedAppearance, recType(a5)
    move.l  #AppearanceScript_ImpactFlashPal0, AppearanceRecord_ScriptCursor(a5)
    clr.w  EscapingDebris_LifecyclePhase(a5)
    clr.b  recCollisionMembership(a5)
    neg.l  recMotionX(a5)
    neg.l  recMotionY(a5)
EscapingDebris_ReturnAfterTimerCheck:
    rts
EscapingDebris_ApplyGravity:
    addi.l  #0x4000, recMotionY(a5)
    rts

/*
 * CB00 defeat piece, born by CB60 $94; the root remains present until phase $10.
 * @input A5.l CB00 piece; phase WORD $00..$14 stride four, CB60 retained for drop
 * @trash A0 A1 A2 D0 D1 D7
 * @effect own bounce/flash/retirement, CB60 retirement, D400 appearances,
 *         palette levels/mask/current palette, shake and sound queue
 * @note SP balances; CCR path-dependent. Initial X/Y motion WORD writes retain
 * fractions. Bounce count 2 gives two rebounds, then a third contact settles.
 * Fade clears all four levels, increments on even frames, then holds $40 ticks.
 * Final even-frame decrement retires this piece when LINE3 reaches zero, not
 * after testing all four levels. No scene-clear flag or VDP/DMA submission.
 */
FallingDebrisAnchorController_Update:
    movea.w  #LinkedCombatController_RootRecordOffset, a1
    movea.w  FallingDebrisAnchorController_LifecyclePhase(a5), a0
    movea.l  FallingDebrisAnchorController_LifecyclePhaseTable(pc, a0.w), a0
    jmp  (a0)

FallingDebrisAnchorController_LifecyclePhaseTable:
    .4byte  FallingDebrisAnchorController_InitializeDrop /* phase $00 */
    .4byte  FallingDebrisAnchorController_ApplyGravityAndBounce /* phase $04 */
    .4byte  FallingDebrisAnchorController_FlashAndShake /* phase $08 */
    .4byte  FallingDebrisAnchorController_SpawnFadeDebris /* phase $0C */
    .4byte  FallingDebrisAnchorController_RetireCombatRoot /* phase $10 */
    .4byte  FallingDebrisAnchorController_CompleteFade /* phase $14 */

FallingDebrisAnchorController_InitializeDrop:
    addq.w  #0x4, FallingDebrisAnchorController_LifecyclePhase(a5)
    move.w  #RecControl_RenderMoving, recRenderState(a5)
    move.w  #0x47C|VDP_TilePalette2, recTileAttributes(a5)
    move.w  #SingleSprite_Size16x16, recSingleSpriteSizeAndLink(a5)
    move.w  #SingleSprite_Center16x16, recSingleSpriteOffsets(a5)
    move.w  recScreenY(a1), FallingDebrisAnchorController_TargetY(a5)
    addi.w  #0xe, FallingDebrisAnchorController_TargetY(a5)
    move.w  #0x2, FallingDebrisAnchorController_BounceCount(a5)
    move.w  #0xfffd, recMotionY(a5)
    move.w  recScreenX(a1), recScreenX(a5)
    move.w  recScreenY(a1), recScreenY(a5)
    addi.w  #0xc, recScreenY(a5)
    move.w  #0xffff, recMotionX(a5)
    subi.w  #0x18, recScreenX(a5)
    btst  #VDP_TileHFlipHighByteBit, recTileAttributes(a1)
    beq.opt  FallingDebrisAnchorController_ApplyGravityAndBounce
    move.w  #0x1, recMotionX(a5)
    addi.w  #0x30, recScreenX(a5)
FallingDebrisAnchorController_ApplyGravityAndBounce:
    addi.l  #0x4000, recMotionY(a5)
    bmi.opt  FallingDebrisAnchorController_ReturnWithoutPhaseTransition
    move.w  recScreenY(a5), d0
    cmp.w  FallingDebrisAnchorController_TargetY(a5), d0
    bmi.opt  FallingDebrisAnchorController_ReturnWithoutPhaseTransition
    subq.w  #0x1, FallingDebrisAnchorController_BounceCount(a5)
    bpl.opt  FallingDebrisAnchorController_ApplyBounceDamping
    addq.w  #0x4, FallingDebrisAnchorController_LifecyclePhase(a5)
    clr.l  recMotionX(a5)
    clr.l  recMotionY(a5)
    move.w  FallingDebrisAnchorController_TargetY(a5), recScreenY(a5)
    move.w  #0x80, FallingDebrisAnchorController_FlashTimer(a5)
    rts
FallingDebrisAnchorController_ApplyBounceDamping:
    move.l  #-0x1c000, recMotionY(a5)
    move.l  recMotionX(a5), d0
    asr.l  #0x1, d0
    move.l  d0, recMotionX(a5)
FallingDebrisAnchorController_ReturnWithoutPhaseTransition:
    rts
FallingDebrisAnchorController_FlashAndShake:
    cmpi.w  #0x30, FallingDebrisAnchorController_FlashTimer(a5)
    bpl.opt  FallingDebrisAnchorController_AdvanceFlashTimer
    btst  #SceneFrame_ParityBit, SceneFrameCounter_LowByte.w
    beq.opt  FallingDebrisAnchorController_ClearFlashFrame
    bset  #RecControl_RenderEnabledBit, recRenderState(a5)
    bra.opt  FallingDebrisAnchorController_AdvanceFlashTimer
FallingDebrisAnchorController_ClearFlashFrame:
    bclr  #RecControl_RenderEnabledBit, recRenderState(a5)
FallingDebrisAnchorController_AdvanceFlashTimer:
    subq.w  #0x1, FallingDebrisAnchorController_FlashTimer(a5)
    bpl.opt  FallingDebrisAnchorController_ReturnWithoutPhaseTransition
    addq.w  #0x4, FallingDebrisAnchorController_LifecyclePhase(a5)
    bclr  #RecControl_RenderEnabledBit, recRenderState(a5)
    clr.w  FallingDebrisAnchorController_Timer(a5)
    clr.w  FallingDebrisAnchorController_PlacementCursor(a5)
    move.w  #PaletteEffect_AllLines, PaletteEffectLineMask.w
    moveq  #0, d0
    move.l  d0, PaletteEffectLine0Value.w
    move.l  d0, PaletteEffectLine2Value.w
    move.w  #0x10, ScreenShakeXCountdown.w
    move.b  #0xbe, d0
    jmp  SoundCommandQueue_Enqueue.l
FallingDebrisAnchorController_SpawnFadeDebris:
    btst  #SceneFrame_ParityBit, SceneFrameCounter_LowByte.w
    bne.opt  FallingDebrisAnchorController_AnimateDebrisFade
    addq.w  #0x1, PaletteEffectLine0Value.w
    addq.w  #0x1, PaletteEffectLine1Value.w
    addq.w  #0x1, PaletteEffectLine2Value.w
    addq.w  #0x1, PaletteEffectLine3Value.w
    cmpi.w  #PaletteFade_MaxWhite, PaletteEffectLine0Value.w
    bmi.opt  FallingDebrisAnchorController_AnimateDebrisFade
    addq.w  #0x4, FallingDebrisAnchorController_LifecyclePhase(a5)
    move.w  #0x40, FallingDebrisAnchorController_Timer(a5)
    jmp  PaletteFade_SetTargetAndStep.l
FallingDebrisAnchorController_AnimateDebrisFade:
    jsr  PaletteFade_SetTargetAndStep.l
    subq.w  #0x1, FallingDebrisAnchorController_Timer(a5)
    bpl.w  FallingDebrisAnchorController_ReturnWithoutPhaseTransition
    move.w  #0x4, FallingDebrisAnchorController_Timer(a5)
    movea.w  FallingDebrisAnchorController_PlacementCursor(a5), a2
    adda.l  #FallingDebrisAnchorController_PlacementScript, a2
    move.w  (a2)+, d7
    addq.w  #0x2, FallingDebrisAnchorController_PlacementCursor(a5)
/* Cursor accounts for each attempted offset. A2 advances ONLY on success:
 * a later success in this burst reuses the failed offset. Next burst rebuilds
 * A2 from the advanced cursor. Do not normalize failure to pointer advancement. */
FallingDebrisAnchorController_SpawnDebrisFromPlacement:
    jsr  FindFreeRecord_D400.l
    bne.opt  FallingDebrisAnchorController_AdvanceDebrisPlacementCursor
    move.w  #ObjectSelector_ScriptedAppearance, recType(a0)
    move.l  #AppearanceScript_BurstPal3, AppearanceRecord_ScriptCursor(a0)
    move.w  (a2)+, d0
    move.w  d0, d1
    andi.w  #0xff00, d0
    andi.w  #0xff, d1
    asr.w  #0x8, d0
    ext.w  d0
    ext.w  d1
    add.w  recScreenX(a5), d0
    add.w  recScreenY(a5), d1
    move.w  d0, recScreenX(a0)
    move.w  d1, recScreenY(a0)
FallingDebrisAnchorController_AdvanceDebrisPlacementCursor:
    addq.w  #0x2, FallingDebrisAnchorController_PlacementCursor(a5)
    dbra  d7, FallingDebrisAnchorController_SpawnDebrisFromPlacement
    rts

/* Five count-prefixed offset bursts; count is the last index, not a sentinel.
 * Normal fade levels start at zero and reach 8 before the fifth burst is read.
 * Placement has no runtime bounds check; preserve the authored final burst. */
    .macro GreenFadeBurst last_index
    .2byte \last_index
    .endm
    .macro GreenFadeOffset dx, dy
    .2byte (((\dx & 0xFF) << 8) | (\dy & 0xFF))
    .endm
FallingDebrisAnchorController_PlacementScript:
    GreenFadeBurst 0
    GreenFadeOffset   0,   0
    GreenFadeBurst 3
    GreenFadeOffset -32, -32
    GreenFadeOffset  32, -32
    GreenFadeOffset -32,  32
    GreenFadeOffset  32,  32
    GreenFadeBurst 3
    GreenFadeOffset -64,   0
    GreenFadeOffset  64,   0
    GreenFadeOffset   0, -64
    GreenFadeOffset   0,  64
    GreenFadeBurst 3
    GreenFadeOffset -64, -64
    GreenFadeOffset  64, -64
    GreenFadeOffset -64,  64
    GreenFadeOffset  64,  64
    GreenFadeBurst 7
    GreenFadeOffset -96, -32
    GreenFadeOffset -96,  32
    GreenFadeOffset -32,  96
    GreenFadeOffset  32,  96
    GreenFadeOffset  96,  32
    GreenFadeOffset  96, -32
    GreenFadeOffset  32, -96
    GreenFadeOffset -32, -96

FallingDebrisAnchorController_RetireCombatRoot:
    jsr  PaletteFade_SetTargetAndStep.l
    subq.w  #0x1, FallingDebrisAnchorController_Timer(a5)
    bpl.w  FallingDebrisAnchorController_ReturnWithoutPhaseTransition
    addq.w  #0x4, FallingDebrisAnchorController_LifecyclePhase(a5)
    move.w  #RecControl_Retire, recRenderState(a1)
    rts
FallingDebrisAnchorController_CompleteFade:
    btst  #SceneFrame_ParityBit, SceneFrameCounter_LowByte.w
    bne.opt  FallingDebrisAnchorController_AnimateFinalPaletteFade
    subq.w  #0x1, PaletteEffectLine0Value.w
    subq.w  #0x1, PaletteEffectLine1Value.w
    subq.w  #0x1, PaletteEffectLine2Value.w
    subq.w  #0x1, PaletteEffectLine3Value.w
    bne.opt  FallingDebrisAnchorController_AnimateFinalPaletteFade
    bset  #RecControl_RetireBit, recRenderState(a5)
FallingDebrisAnchorController_AnimateFinalPaletteFade:
    jmp  PaletteFade_SetTargetAndStep.l
