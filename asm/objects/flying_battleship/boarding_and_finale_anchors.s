/* MODULE OWNERSHIP */
/* @module flying_battleship_boarding_and_finale_anchors $031488 $031948 */
/* @region m68k_code flying_battleship_boarding_enemy_lifecycle_update $031488 $031554 */
/* @region pointer_table flying_battleship_boarding_enemy_lifecycle_table $031554 $031588 */
/* @region m68k_code flying_battleship_boarding_enemy_initialize $031588 $0315D4 */
/* @region structured_data flying_battleship_boarding_enemy_entry_parameters $0315D4 $0315E4 */
/* @region m68k_code flying_battleship_boarding_enemy_lifecycle_handlers $0315E4 $03182A */
/* @region structured_data flying_battleship_boarding_enemy_rank_timer $03182A $03183A */
/* @region m68k_code flying_battleship_boarding_enemy_parent_follow $03183A $03184C */
/* @region m68k_code SceneScrollAnchor_Update $03184C $0318BE */
/* @region pointer_table SceneScrollAnchor_AnimationByPlacementOption $0318BE $0318CE */
/* @region m68k_code SceneScrollAnchor_TrackScrollWord $0318CE $031940 */
/* @region structured_data SceneScrollAnchor_XOffsetByPlacementOption $031940 $031948 */
/* @external AwardScore $0035D6 */
/* @external MapCollision_ProbeDownwardSlope $029C48 */
/* @external MapCollision_SettleVerticalAtPlus16 $029B7E */
/* @external MapCollision_SettleSideEdges $029AA0 */
/* @external MapCollision_SettleSideEdgesAtYOffset $029AA2 */
/* @external MeleeGrabEnemy_EnterKnockback $02CA0A */
/* @external MeleeGrabEnemy_Initialize $02B1DC */
/* @external MineEncounterFormationSoldier_SpawnProjectileIfDue $034A28 */
/* @external FlyingBattleshipOrbitingShooter_AddSceneCameraOffset $040AC6 */
/* @external TargetingLaunchSupport_AimAndPlaceAtMuzzle $02A742 */
/* @external LandingTransition_SelectNextBehaviour $02AAE2 */
/* @external TargetingLaunchSupport_FaceTarget $02A6A8 */
/* @external LandingWalker_Start $02AB78 */
/* @external TargetingLaunchSupport_StandardDirectionPoses $02AD16 */
/* @external TargetingLaunchSupport_StandardMuzzleOffsets $02AD56 */
/* @external AirborneLaunch_Dispatch $02A918 */
/* @external SceneRelativeRecord_SetYFromPlaneBOffsetD0 $03F75E */
/* @external PickTargetPlayerByFrameBit $029E9C */
/* @external PackedSpriteAnimation_PackedBankA_46 $0DF468 */
/* @external PackedSpriteAnimation_PackedBankA_48 $0DF4FC */
/* @external PackedSpriteAnimation_PackedBankA_52 $0DF81A */
/* @external PackedSpriteAnimation_PackedBankA_56 $0DFC34 */
/* @external PackedSpriteAnimation_PackedBankA_57 $0DFC4E */
/* @external PackedSpriteAnimation_PackedBankA_59 $0DFC8E */
/* @external PackedSpriteAnimation_PackedBankA_63 $0DFF6E */
/* @external PackedSpriteAnimation_PackedBankA_66 $0E00CC */
/* @external PackedSpriteFrame_PackedBankA_136 $0DFF96 */
/* END MODULE OWNERSHIP */
/*
 * Flying Battleship's boarding Soldier and finale scene-scroll anchors.
 * The stage placement and auxiliary controller construct $037C in two
 * different modes; the finale constructs four $038C records. Each handler
 * owns its phase tables and record-local fields in this contiguous range.
 */

    .section .rom.flying_battleship_boarding_and_finale_anchors,"ax",@progbits

    .global FlyingBattleshipBoardingEnemy_Update
    .global SceneScrollAnchor_Update

    .extern AwardScore
    .extern MapCollision_ProbeDownwardSlope
    .extern MapCollision_SettleVerticalAtPlus16
    .extern MapCollision_SettleSideEdges
    .extern MapCollision_SettleSideEdgesAtYOffset
    .extern MeleeGrabEnemy_EnterKnockback
    .extern MeleeGrabEnemy_Initialize
    .extern MineEncounterFormationSoldier_SpawnProjectileIfDue
    .extern FlyingBattleshipOrbitingShooter_AddSceneCameraOffset
    .extern TargetingLaunchSupport_AimAndPlaceAtMuzzle
    .extern LandingTransition_SelectNextBehaviour
    .extern TargetingLaunchSupport_FaceTarget
    .extern LandingWalker_Start
    .extern TargetingLaunchSupport_StandardDirectionPoses
    .extern TargetingLaunchSupport_StandardMuzzleOffsets
    .extern AirborneLaunch_Dispatch
    .extern SceneRelativeRecord_SetYFromPlaneBOffsetD0
    .extern PickTargetPlayerByFrameBit
    .extern PackedSpriteAnimation_PackedBankA_46
    .extern PackedSpriteAnimation_PackedBankA_48
    .extern PackedSpriteAnimation_PackedBankA_52
    .extern PackedSpriteAnimation_PackedBankA_56
    .extern PackedSpriteAnimation_PackedBankA_57
    .extern PackedSpriteAnimation_PackedBankA_59
    .extern PackedSpriteAnimation_PackedBankA_63
    .extern PackedSpriteAnimation_PackedBankA_66
    .extern PackedSpriteFrame_PackedBankA_136

    .include "../../gnu/game_ram.inc"
    .include "../../gnu/objects/record_fields.inc"
    .include "../../gnu/objects/selectors.inc"
    .include "../../gnu/objects/render_fields.inc"
#include "../../gnu/objects/collision_fields.inc"
    .include "../../gnu/objects/flying_battleship_fields.inc"
    .include "../../gnu/stages/flying_battleship.inc"
    .include "../../gnu/hardware/vdp.inc"
    .include "../../gnu/game_vdp.inc"

.equ FlyingBattleshipBoardingEnemy_LifecyclePhase, recState
/* Free-slot phase is retained by the auxiliary constructor. +50 is a seed,
 * not elapsed lifetime; only its low two bits feed the priority cycle. */
.equ FbBoard_PriorityPhase, 0x50
.equ FbBoard_PhaseTimer, 0x48
.equ FlyingBattleshipBoardingEnemy_FallTimer, 0x4A
.equ FbBoard_Phase_Init, 0x00
.equ FbBoard_Phase_WallWait, 0x04
.equ FbBoard_Phase_AirSettle, 0x08
.equ FlyingBattleshipBoardingEnemy_PhaseDescend, 0x0C
.equ FbBoard_Phase_LandSettle, 0x10
.equ FbBoard_Phase_AimSetup, 0x20
.equ FbBoard_Phase_AimWait, 0x24
.equ FbBoard_Phase_FireWait, 0x28
.equ FbBoard_Phase_Reveal, 0x2C
.equ FbBoard_Phase_Approach, 0x30
.equ FlyingBattleshipBoardingEnemy_ParentYOffset, 0x000E
.equ FbBoard_ThrowerSubstate, 0x58
.equ FlyingBattleshipBoardingEnemy_MeleeSelector, ObjectSelector_MeleeGrabEnemy
.equ FbBoard_MeleeOption, 0x0028
.equ FbBoard_ApproachMaxX, 0x0140
.equ FbBoard_ApproachY, 0x0118
.equ FlyingBattleshipBoardingEnemy_DefeatScore, 0x0180 /* packed BCD 180 */
.equ FbBoard_PlayerHitBit, CollisionStatus_MutualSubjectBit
.equ FbBoard_DamageHitBit, CollisionStatus_Damage2SubjectBit
.equ FbBoard_ThrowDefeatBit, CollisionPolicy_ReceivedAttackTagBit
.equ FbBoard_WallTimerSeed, 0x0007
.equ FbBoard_AirTimerSeed, 0x0040 /* not decremented in $08 */
.equ FbBoard_LandTimerSeed, 0x000F
.equ FbBoard_PostFireTimer, 0x0010
.equ SceneScrollAnchor_RetirementTimer, 0x48
.equ SceneScrollAnchor_PhaseTracking, 0x04
.equ SceneScrollAnchor_PhaseRetirement, 0x08
.equ SceneScrollAnchor_RetirementTimerSeed, 0x0100
.equ SceneScrollAnchor_ScrollOrigin, 0xECA0
.equ FbBoardAnim_Initial, PackedSpriteAnimation_PackedBankA_48
.equ FbBoardAnim_LandSettle, PackedSpriteAnimation_PackedBankA_52
.equ FbBoardAnim_Reveal, PackedSpriteAnimation_PackedBankA_56
.equ FbBoardAnim_Descending, PackedSpriteAnimation_PackedBankA_46
.equ FbBoardFrame_WallSettle, PackedSpriteFrame_PackedBankA_136
.equ FbBoardAnim_AirSettle, PackedSpriteAnimation_PackedBankA_63
.equ SceneScrollAnchor_RetirementMappingAnimation, PackedSpriteAnimation_PackedBankA_57
.equ ScrollAnchorAnim_Default, PackedSpriteAnimation_PackedBankA_66
.equ ScrollAnchorAnim_Alt, PackedSpriteAnimation_PackedBankA_59

/*
 * Both lifecycles use packed mappings and base tile index $300. The boarding
 * branch shares the Soldier mapping family. The stage loader uploads common
 * tiles covering that base range at
 * VRAM $6000; the finale owns its later tile replacement command separately.
 */

/*
 * Parent-mounted fire loop (option 0) or placed boarding approach (option 8).
 * Damage/contact processing precedes phase dispatch and can tail-convert.
 * @input A5.l Soldier record; phase WORD $00..$30 in multiples of four,
 *        option WORD 0/8, valid short parent at +5C for $20/$24/$28
 * @input RunningRank.w even byte offset 0..$E; retained motion/priority seed,
 *        collision status/policy/links, frame word and PRNG high word
 * @trash A0 A1 A2 D0 D1 D2 D3 D4 D5 D6 D7
 * @effect updates own phase/render/collision/motion; shared exits may update
 *         player ownership, packed-BCD score, shake/sound queue and children
 * @note A5/A3/A4/A6 preserved, stack balanced; no public CCR result or ports.
 *       Init retains fractions/motion/policy/links/secondary bounds/+50.
 *       Negative vitality awards BCD 180. Mutual contact consumes bit 1 even
 *       for a rejected link; only Player2 contact awards that score. Damage
 *       bit 5 selects wall response or airborne escape, not a terrain flag.
 */
FlyingBattleshipBoardingEnemy_Update:
    subq.w  #0x1, FbBoard_PriorityPhase(a5)
    move.w  FbBoard_PriorityPhase(a5), d0
    asl.w  #0x2, d0
    andi.w  #0xc, d0
    addi.w  #0xa0, d0
    move.b  d0, recRenderPriorityBucket(a5)
    move.w  recVitality(a5), d0
    bpl.opt  FlyingBattleshipBoardingEnemy_CheckLiveContacts
    move.l  #FlyingBattleshipBoardingEnemy_DefeatScore, d0
    jsr  AwardScore.l
    btst  #FbBoard_ThrowDefeatBit, recCollisionPolicy(a5)
    beq.w  LandingTransition_SelectNextBehaviour
    move.w  #FbBoard_Phase_Init, FlyingBattleshipBoardingEnemy_LifecyclePhase(a5)
    move.w  #0x0, FbBoard_ThrowerSubstate(a5)
    move.w  #ObjectSelector_AirborneLaunch, recType(a5)
    jmp  AirborneLaunch_Dispatch.l
FlyingBattleshipBoardingEnemy_CheckLiveContacts:
    btst  #FbBoard_PlayerHitBit, recCollisionStatus(a5)
    beq.opt  FlyingBattleshipBoardingEnemy_CheckDamageContact
    bclr  #FbBoard_PlayerHitBit, recCollisionStatus(a5)
    move.w  recCollisionLink42(a5), d0
    beq.opt  FlyingBattleshipBoardingEnemy_CheckDamageContact
    cmpi.w  #Player1Record, d0
    beq.opt  FlyingBattleshipBoardingEnemy_ResumeAfterPlayerContact
    cmpi.w  #Player2Record, d0
    bne.opt  FlyingBattleshipBoardingEnemy_CheckDamageContact
    move.l  #FlyingBattleshipBoardingEnemy_DefeatScore, d0
    jsr  AwardScore.l
FlyingBattleshipBoardingEnemy_ResumeAfterPlayerContact:
    jmp  LandingWalker_Start.l
FlyingBattleshipBoardingEnemy_CheckDamageContact:
    btst  #FbBoard_DamageHitBit, recCollisionStatus(a5)
    beq.opt  FlyingBattleshipBoardingEnemy_DispatchLifecyclePhase
    btst  #FbBoard_ThrowDefeatBit, recCollisionPolicy(a5)
    bne.opt  FlyingBattleshipBoardingEnemy_StartAirborneEscape
    jsr  MapCollision_SettleVerticalAtPlus16.l
    beq.opt  FlyingBattleshipBoardingEnemy_StartAirborneEscape
    cmpi.w  #FbBoard_Phase_WallWait, FlyingBattleshipBoardingEnemy_LifecyclePhase(a5)
    beq.opt  FlyingBattleshipBoardingEnemy_DispatchLifecyclePhase
    jsr  FlyingBattleshipBoardingEnemy_EnterWallSettleWait(pc)
    .if GH_OPTIMIZE
    bra.s  FlyingBattleshipBoardingEnemy_DispatchLifecyclePhase
    .else
    nop
    bra.w  FlyingBattleshipBoardingEnemy_DispatchLifecyclePhase
    .endif
FlyingBattleshipBoardingEnemy_StartAirborneEscape:
    bclr  #FbBoard_ThrowDefeatBit, recCollisionPolicy(a5)
    jsr  FlyingBattleshipBoardingEnemy_EnterAirborneSettle(pc)
    vanilla_nop
FlyingBattleshipBoardingEnemy_DispatchLifecyclePhase:
    movea.w  FlyingBattleshipBoardingEnemy_LifecyclePhase(a5), a0
    movea.l  FlyingBattleshipBoardingEnemy_LifecyclePhaseTable(pc, a0.w), a0
    jmp  (a0)

/*
 * Thirteen slots, nine distinct bodies: $14/$18/$1C all re-run state $00 and
 * $10 shares $04's body, so the object can re-enter its chain at those points
 * without a state of its own for each.
 */
FlyingBattleshipBoardingEnemy_LifecyclePhaseTable:
    .4byte  FlyingBattleshipBoardingEnemy_InitializeFromPlacementOption /* state $00 */
    .4byte  FlyingBattleshipBoardingEnemy_WaitForWallSettle /* state $04 */
    .4byte  FlyingBattleshipBoardingEnemy_SettleAndAccelerate /* state $08 */
    .4byte  FlyingBattleshipBoardingEnemy_DescendAfterAirborneSettle /* state $0C */
    .4byte  FlyingBattleshipBoardingEnemy_WaitForWallSettle /* state $10 */
    .4byte  FlyingBattleshipBoardingEnemy_InitializeFromPlacementOption /* state $14 */
    .4byte  FlyingBattleshipBoardingEnemy_InitializeFromPlacementOption /* state $18 */
    .4byte  FlyingBattleshipBoardingEnemy_InitializeFromPlacementOption /* state $1C */
    .4byte  FlyingBattleshipBoardingEnemy_FollowParentAndStartAim /* state $20 */
    .4byte  FlyingBattleshipBoardingEnemy_FollowParentAndWaitToFire /* state $24 */
    .4byte  FlyingBattleshipBoardingEnemy_FollowParentAndHoldAfterFire /* state $28 */
    .4byte  FlyingBattleshipBoardingEnemy_BeginBoardingReveal /* state $2C */
    .4byte  FlyingBattleshipBoardingEnemy_ApproachAndBecomeMeleeEnemy /* state $30 */

/*
 * State $00 loads one row of four words from
 * FlyingBattleshipBoardingEnemy_EntryParametersByOption, indexed by the
 * placement option $06: the phase to resume in, recVitality, the renderer's
 * tile/priority word at $0E, and the phase timer at $48.  This is why a
 * placement can start the object part-way through its own state chain.
 */
FlyingBattleshipBoardingEnemy_InitializeFromPlacementOption:
    move.w  #RecControl_RenderMovingTimedPackedCameraCulled, recRenderState(a5)
    movea.l  #FlyingBattleshipBoardingEnemy_EntryParametersByOption, a0
    move.w  FlyingBattleshipBoardingEnemy_PlacementOption(a5), d0
    move.w  (a0, d0.w), FlyingBattleshipBoardingEnemy_LifecyclePhase(a5)
    addq.w  #0x2, d0
    move.w  (a0, d0.w), recVitality(a5)
    addq.w  #0x2, d0
    move.w  (a0, d0.w), recTileAttributes(a5)
    addq.w  #0x2, d0
    move.w  (a0, d0.w), FbBoard_PhaseTimer(a5)
    move.l  #FbBoardAnim_Initial, recMappingFrame(a5)
    move.w  #0x0, recWordMappingTimer(a5)
    move.l  #RecBounds(-12, 16, -8, 8), recPrimaryBoundsLocalTop(a5)
    move.b  #(1<<CollisionList2Bit|1<<CollisionList4Bit|1<<CollisionList6Bit), recCollisionMembership(a5)
    rts

/*
 * Two rows of four words, indexed by record option +$06: resume state,
 * vitality, tile attributes, and phase timer. The auxiliary constructor
 * leaves its cleared option at 0 and installs a parent handle at +$5C;
 * the placed option 8 begins at the boarding reveal phase $2C. Both
 * entry rows use base tile index $300 from the shared stage tiles.
 */
FlyingBattleshipBoardingEnemy_EntryParametersByOption:
    .2byte  FbBoard_Phase_AimSetup,0,0x0300,0
    .2byte  FbBoard_Phase_Reveal,0,0x0300,0

/*
 * Recovery dispatch runs on the hit call too. Waits expire on WORD underflow:
 * seed 7 needs eight calls; seed $F needs sixteen. Reload restores only the
 * entry phase/render/animation, not vitality, collision membership or motion.
 */
FlyingBattleshipBoardingEnemy_WaitForWallSettle:
    subq.w  #0x1, FbBoard_PhaseTimer(a5)
    bmi.w  FlyingBattleshipBoardingEnemy_ReloadLifecyclePhaseFromPlacementOption
    rts
FlyingBattleshipBoardingEnemy_SettleAndAccelerate:
    /* +48's $40 seed does not time this phase; Y motion reaching zero does. */
    move.w  #0xfff8, d1
    jsr  MapCollision_SettleSideEdgesAtYOffset.l
    jsr  MapCollision_SettleSideEdges.l
    move.w  #0xfff0, d1
    jsr  MapCollision_ProbeDownwardSlope.l
    addi.l  #0x4000, recMotionY(a5)
    bpl.w  FlyingBattleshipBoardingEnemy_EnterDescendingPhase
    rts

/*
 * Add 1/4 pixel while Y motion is negative or below +6; do not clamp an
 * overshoot. +4A starts at zero, so the first call probes after underflow.
 * Failed probes keep decrementing, including WORD wrap. Successful response
 * installs $10 and a sixteen-call animation wait; shared response owns Y.
 */
FlyingBattleshipBoardingEnemy_DescendAfterAirborneSettle:
    move.l  recMotionY(a5), d0
    bmi.opt  FlyingBattleshipBoardingEnemy_ApplyDescentAcceleration
    cmpi.l  #0x60000, d0
    bpl.opt  FlyingBattleshipBoardingEnemy_CheckLandingCountdown
FlyingBattleshipBoardingEnemy_ApplyDescentAcceleration:
    addi.l  #0x4000, d0
    move.l  d0, recMotionY(a5)
FlyingBattleshipBoardingEnemy_CheckLandingCountdown:
    subq.w  #0x1, FlyingBattleshipBoardingEnemy_FallTimer(a5)
    bpl.opt  FlyingBattleshipBoardingEnemy_DescendReturn
    jsr  MapCollision_SettleVerticalAtPlus16.l
    beq.opt  FlyingBattleshipBoardingEnemy_DescendReturn
    move.w  #FbBoard_Phase_LandSettle, FlyingBattleshipBoardingEnemy_LifecyclePhase(a5)
    move.w  #FbBoard_LandTimerSeed, FbBoard_PhaseTimer(a5)
    move.l  #FbBoardAnim_LandSettle, recMappingFrame(a5)
    move.w  #0x0, recWordMappingTimer(a5)
    move.l  #0x0, recMotionX(a5)
    move.l  #RecBounds(0, 16, -8, 8), recPrimaryBoundsLocalTop(a5)
    move.b  #(1<<CollisionList2Bit|1<<CollisionList4Bit|1<<CollisionList6Bit), recCollisionMembership(a5)
FlyingBattleshipBoardingEnemy_DescendReturn:
    rts

/*
 * States $20-$28 are the parent-riding attack loop.  Each frame copies the
 * parent Y from +$5C, aims at the selected player, and waits through a
 * rank-jittered firing window.  The shared aim/place helper runs at the end
 * of $24; $28 holds the parent-relative pose briefly before returning to $20.
 */
FlyingBattleshipBoardingEnemy_FollowParentAndStartAim:
    bsr.w  FlyingBattleshipBoardingEnemy_FollowParentVertically
    addq.w  #0x4, FlyingBattleshipBoardingEnemy_LifecyclePhase(a5)
    bsr.w  FlyingBattleshipBoardingEnemy_TimerByRank
    bsr.w  FlyingBattleshipBoardingEnemy_AimAtTargetPlayer
    jmp  TargetingLaunchSupport_FaceTarget.l
FlyingBattleshipBoardingEnemy_FollowParentAndWaitToFire:
    bsr.w  FlyingBattleshipBoardingEnemy_FollowParentVertically
    bsr.w  FlyingBattleshipBoardingEnemy_AimAtTargetPlayer
    subq.w  #0x1, FbBoard_PhaseTimer(a5)
    bmi.opt  FlyingBattleshipBoardingEnemy_BeginAimedAttack
    jmp  TargetingLaunchSupport_FaceTarget.l
FlyingBattleshipBoardingEnemy_BeginAimedAttack:
    addq.w  #0x4, FlyingBattleshipBoardingEnemy_LifecyclePhase(a5)
    move.w  #FbBoard_PostFireTimer, FbBoard_PhaseTimer(a5)
    jmp  TargetingLaunchSupport_AimAndPlaceAtMuzzle.l
FlyingBattleshipBoardingEnemy_FollowParentAndHoldAfterFire:
    bsr.w  FlyingBattleshipBoardingEnemy_FollowParentVertically
    subq.w  #0x1, FbBoard_PhaseTimer(a5)
    bpl.w  FlyingBattleshipBoardingEnemy_PhaseReturn
    move.w  #FbBoard_Phase_AimSetup, FlyingBattleshipBoardingEnemy_LifecyclePhase(a5)
    rts
FlyingBattleshipBoardingEnemy_BeginBoardingReveal:
    addq.w  #0x4, FlyingBattleshipBoardingEnemy_LifecyclePhase(a5)
    move.b  #CollisionMembership_None, recCollisionMembership(a5)
    move.l  #FbBoardAnim_Reveal, recMappingFrame(a5)
    move.w  #0x0, recWordMappingTimer(a5)
    rts

/*
 * Preserve inherited X motion; set integer Y from the scene offset. Every
 * sixteenth scene frame attempts the shared D400 lifetime projectile birth.
 * Below X $140, initialize MeleeGrabEnemy option $28 and enter knockback in
 * this call. The CMP branch tests N alone, not a general signed comparison.
 */
FlyingBattleshipBoardingEnemy_ApproachAndBecomeMeleeEnemy:
    move.w  #FbBoard_ApproachY, d1
    jsr  FlyingBattleshipOrbitingShooter_AddSceneCameraOffset.l
    move.w  d1, recScreenY(a5)
    jsr  MineEncounterFormationSoldier_SpawnProjectileIfDue.l
    cmpi.w  #FbBoard_ApproachMaxX, recScreenX(a5)
    bpl.opt  FlyingBattleshipBoardingEnemy_ApproachReturn
    move.w  #FlyingBattleshipBoardingEnemy_MeleeSelector, recType(a5)
    move.w  #FbBoard_Phase_Init, FlyingBattleshipBoardingEnemy_LifecyclePhase(a5)
    move.w  #FbBoard_MeleeOption, FlyingBattleshipBoardingEnemy_PlacementOption(a5)
    jsr  MeleeGrabEnemy_Initialize.l
    jmp  MeleeGrabEnemy_EnterKnockback.l
FlyingBattleshipBoardingEnemy_ApproachReturn:
    rts
FlyingBattleshipBoardingEnemy_ReloadLifecyclePhaseFromPlacementOption:
    move.w  #RecControl_RenderMovingTimedPackedCameraCulled, recRenderState(a5)
    movea.l  #FlyingBattleshipBoardingEnemy_EntryParametersByOption, a0
    move.w  FlyingBattleshipBoardingEnemy_PlacementOption(a5), d0
    move.w  (a0, d0.w), FlyingBattleshipBoardingEnemy_LifecyclePhase(a5)
    move.l  #FbBoardAnim_Initial, recMappingFrame(a5)
    move.w  #0x0, recWordMappingTimer(a5)
    rts
FlyingBattleshipBoardingEnemy_EnterDescendingPhase:
    move.w  #0x0, FbBoard_PhaseTimer(a5)
    move.w  #0x0, FlyingBattleshipBoardingEnemy_FallTimer(a5)
    move.w  #FlyingBattleshipBoardingEnemy_PhaseDescend, FlyingBattleshipBoardingEnemy_LifecyclePhase(a5)
    move.w  #RecControl_RenderMovingTimedPackedCameraCulled, recRenderState(a5)
    move.l  #FbBoardAnim_Descending, recMappingFrame(a5)
    move.w  #0x0, recWordMappingTimer(a5)
    rts
FlyingBattleshipBoardingEnemy_EnterWallSettleWait:
    move.w  #FbBoard_Phase_WallWait, FlyingBattleshipBoardingEnemy_LifecyclePhase(a5)
    move.w  #RecControl_RenderMovingPackedCameraCulled, recRenderState(a5)
    move.l  #FbBoardFrame_WallSettle, recMappingFrame(a5)
    move.w  #0x0, recWordMappingTimer(a5)
    move.w  #FbBoard_WallTimerSeed, FbBoard_PhaseTimer(a5)
    move.l  #0x0, recMotionX(a5)
    rts
FlyingBattleshipBoardingEnemy_EnterAirborneSettle:
    move.w  #FbBoard_Phase_AirSettle, FlyingBattleshipBoardingEnemy_LifecyclePhase(a5)
    move.w  #RecControl_RenderMovingTimedPackedCameraCulled, recRenderState(a5)
    move.l  #FbBoardAnim_AirSettle, recMappingFrame(a5)
    move.w  #0x0, recWordMappingTimer(a5)
    move.l  #RecBounds(-12, 16, -8, 8), recPrimaryBoundsLocalTop(a5)
    move.b  #(1<<CollisionList2Bit|1<<CollisionList4Bit|1<<CollisionList6Bit), recCollisionMembership(a5)
    move.w  #FbBoard_AirTimerSeed, FbBoard_PhaseTimer(a5)
    move.w  #0x0, FlyingBattleshipBoardingEnemy_FallTimer(a5)
    move.l  #-0x38000, recMotionY(a5)
    btst  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    bne.opt  FlyingBattleshipBoardingEnemy_SetLeftwardEscapeVelocity
    move.l  #0xc000, recMotionX(a5)
    rts
FlyingBattleshipBoardingEnemy_SetLeftwardEscapeVelocity:
    move.l  #-0xc000, recMotionX(a5)
    rts
FlyingBattleshipBoardingEnemy_AimAtTargetPlayer:
    move.w  #RecControl_RenderMovingPackedCameraCulled, recRenderState(a5)
    move.w  #0x90, d7
    movea.l  #TargetingLaunchSupport_StandardDirectionPoses, a1
    movea.l  #TargetingLaunchSupport_StandardMuzzleOffsets, a2
    jsr  PickTargetPlayerByFrameBit.l
FlyingBattleshipBoardingEnemy_PhaseReturn:
    rts

/*
 * Rank supplies a WORD byte offset; jitter is the PRNG high word & $1F,
 * not the frame counter. The fire/hold waits expire on negative decrement.
 */
FlyingBattleshipBoardingEnemy_TimerByRank:
    movea.l  #FlyingBattleshipBoardingEnemy_TimerBaseByRank, a0
    move.w  RunningRank.w, d0
    move.w  (a0, d0.w), d0
    move.w  RandomState.w, d1
    andi.w  #0x1f, d1
    add.w  d1, d0
    move.w  d0, FbBoard_PhaseTimer(a5)
    rts

/*
 * Eight countdown seeds indexed by even RunningRank offsets 0..$E.
 */
FlyingBattleshipBoardingEnemy_TimerBaseByRank:
    .2byte  0x0060,0x0058,0x0050,0x0048,0x0044,0x0020,0x0018,0x0014

/*
 * Copy the parent record's Y (parent handle in $5C) and sit $E pixels above
 * it.  The three parent-riding states call this, which is what makes the type a
 * rider rather than an independent object.
 */
FlyingBattleshipBoardingEnemy_FollowParentVertically:
    movea.w  FlyingBattleshipBoardingEnemy_ParentRecord(a5), a0
    move.w  recScreenY(a0), recScreenY(a5)
    subi.w  #FlyingBattleshipBoardingEnemy_ParentYOffset, recScreenY(a5)
    rts

/*
 * Finale projection anchors: integer Y = $360 - scene Plane B Y; init alone
 * replaces that result with zero. Only X motion is enabled; fractions survive.
 * @input A5.l fixed CB00/CB60/CBC0/CC20 record; option WORD 0/2/4/6,
 *        phase WORD 0/4/8; retained X motion/fractions and timer for phase 8
 * @input first Plane B HScroll WORD, finale Plane B motion X.l, Plane B Y.w,
 *        scene frame WORD and scene-record exit countdown WORD
 * @trash A0 D0 D1
 * @effect writes own priority/phase/render/mapping/integer XY/X motion/timer
 * @note Other GP preserved, balanced stack; no public CCR result, allocation,
 *       queue or ports. Zero HScroll skips placement, retaining X motion.
 *       Exit seed $100 retires on the 257th subsequent phase-8 call.
 */
SceneScrollAnchor_Update:
    move.w  a5, d0
    move.w  SceneFrameCounter.w, d1
    asr.w  #0x3, d0
    asl.w  #0x2, d1
    add.w  d1, d0
    andi.w  #0xc, d0
    addi.w  #0xb0, d0
    move.b  d0, recRenderPriorityBucket(a5)
    move.w  #0x18, d0
    jsr  SceneRelativeRecord_SetYFromPlaneBOffsetD0.l
    tst.w  SceneScrollAnchor_LifecyclePhase(a5)
    bne.opt  SceneScrollAnchor_TrackScrollWord
    addq.w  #SceneScrollAnchor_PhaseTracking, SceneScrollAnchor_LifecyclePhase(a5)
    move.w  #0x0, recScreenY(a5)
    move.b  #0xbc, recRenderPriorityBucket(a5)
    move.w  #RecControl_RenderPacked|RecControl_TimedMapping|RecControl_ApplyMotionX, recRenderState(a5)
    movea.l  #SceneScrollAnchor_AnimationByPlacementOption, a0
    move.w  SceneScrollAnchor_PlacementOption(a5), d0
    asl.w  #0x1, d0
    move.l  (a0, d0.w), recMappingFrame(a5)
    move.w  #0x0, recWordMappingTimer(a5)
    move.w  a5, d0
    btst  #0x5, d0
    bne.opt  SceneScrollAnchor_ApplyAlternateTileAttributes
    move.w  #0x300|VDP_TileHFlip, recTileAttributes(a5)
    rts
SceneScrollAnchor_ApplyAlternateTileAttributes:
    move.w  #GameVram_CommonActorTileBase, recTileAttributes(a5)
    rts

/*
 * Four animation pointers. The finale constructor writes option words
 * $00/$02/$04/$06; doubling them addresses the four longword rows at
 * offsets $00/$04/$08/$0C. Only option $04 selects the alternate animation.
 */
SceneScrollAnchor_AnimationByPlacementOption:
    .4byte  ScrollAnchorAnim_Default /* option $00 */
    .4byte  ScrollAnchorAnim_Default /* option $02 */
    .4byte  ScrollAnchorAnim_Alt /* option $04 */
    .4byte  ScrollAnchorAnim_Default /* option $06 */

/*
 * Track the first Plane B HScroll sample while nonzero. X motion is ones'
 * complement of finale Plane B motion X: -VX minus one 16.16 unit.
 * The exit signal installs the retirement animation without decrementing its
 * seed on that call; scroll placement continues during retirement.
 */
SceneScrollAnchor_TrackScrollWord:
    tst.w  FlyingBattleship_PlaneBHScrollSample.w
    beq.opt  SceneScrollAnchor_CheckScrollTrackingRetirement
    bsr.opt  SceneScrollAnchor_PlaceFromScrollWord
    move.l  FlyingBattleship_FinalePlaneBMotionX.w, d0
    eori.l  #0xffffffff, d0
    move.l  d0, recMotionX(a5)
SceneScrollAnchor_CheckScrollTrackingRetirement:
    cmpi.w  #SceneScrollAnchor_PhaseRetirement, SceneScrollAnchor_LifecyclePhase(a5)
    beq.opt  SceneScrollAnchor_CountdownRetirementTimer
    tst.w  FlyingBattleship_SceneRecordExitCountdown.w
    bmi.opt  SceneScrollAnchor_ReturnFromTrackingStep
    addq.w  #0x4, SceneScrollAnchor_LifecyclePhase(a5)
    move.l  #SceneScrollAnchor_RetirementMappingAnimation, recMappingFrame(a5)
    move.w  #0x0, recWordMappingTimer(a5)
    move.w  #SceneScrollAnchor_RetirementTimerSeed, SceneScrollAnchor_RetirementTimer(a5)
SceneScrollAnchor_ReturnFromTrackingStep:
    rts
SceneScrollAnchor_CountdownRetirementTimer:
    subq.w  #0x1, SceneScrollAnchor_RetirementTimer(a5)
    bpl.opt  SceneScrollAnchor_ReturnFromTrackingStep
    move.w  #RecControl_Retire, recRenderState(a5)
    rts

/*
 * Integer X = (Plane B HScroll - $ECA0) + option's WORD offset, modulo 65536.
 */
SceneScrollAnchor_PlaceFromScrollWord:
    movea.l  #SceneScrollAnchor_XOffsetByPlacementOption, a0
    move.w  SceneScrollAnchor_PlacementOption(a5), d0
    move.w  FlyingBattleship_PlaneBHScrollSample.w, d1
    subi.w  #SceneScrollAnchor_ScrollOrigin, d1
    add.w  (a0, d0.w), d1
    move.w  d1, recScreenX(a5)
    rts

/*
 * Four X offsets from the scroll-derived origin: $50, $98, $C8, $100.
 */
SceneScrollAnchor_XOffsetByPlacementOption:
    .2byte  0x0050,0x0098,0x00C8,0x0100
