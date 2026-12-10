/* MODULE OWNERSHIP */
/* @module final_stage_pink_lobster_attached_actors $05EF16 $05F3B4 */
/* @region m68k_code fixed_pair_side_attachment_update $05EF16 $05F0C2 */
/* @region structured_data fixed_pair_anchor_pose_script $05F0C2 $05F0E8 */
/* @region m68k_code final_stage_rising_child_spawn_support $05F0E8 $05F160 */
/* @region pointer_table final_stage_rising_child_lifecycle_phase_table $05F160 $05F170 */
/* @region m68k_code pink_lobster_rising_child_lifecycle $05F170 $05F300 */
/* @region structured_data pink_lobster_rising_child_acceleration_by_rank $05F300 $05F312 */
/* @region m68k_code pink_lobster_rising_child_row_loader $05F312 $05F34A */
/* @region structured_data final_stage_rising_child_appearance_rows $05F34A $05F362 */
/* @region m68k_code fixed_pair_anchor_mapping_helpers $05F362 $05F3B4 */
/* @external AwardScore $0035D6 */
/* @external AppearanceScript_BurstPal3 $05663A */
/* @external FindFreeRecord_D400 $055FC0 */
/* @external SoundCommandQueue_Enqueue $003196 */
/* @external FixedPairArena_AnchorFallbackFrame $0E49BA */
/* @external FixedPairArena_AnchorPoseFrame0 $0E497C */
/* END MODULE OWNERSHIP */
/*
 * Pink Lobster's fixed body collider, attack hitbox and animated part share
 * the controller's CB60/DEE0 poses. Selector $0594 aliases the hitbox handler
 * but has no separately rooted producer. Every sixteenth hold frame can birth
 * a D400 rising child that captures a player, then releases or converts.
 * Anchor lookup is an unchecked six-byte mapping-list search; its selected
 * packed frames must contain the requested $4800/$483E key.
 */

    .section .rom.final_stage_pink_lobster_attached_actors,"ax",@progbits

    .global PinkLobster_SpawnRisingChildEvery16Frames
    .global PinkLobsterSideHitbox_Update
    .global PinkLobsterBodyCollider_Update
    .global PinkLobsterAnimatedPart_Update
    .global PinkLobsterRisingChild_Update

    .extern AwardScore
    .extern AppearanceScript_BurstPal3
    .extern FindFreeRecord_D400
    .extern SoundCommandQueue_Enqueue

    .extern FixedPairArena_AnchorFallbackFrame
    .extern FixedPairArena_AnchorPoseFrame0
    .include "../../gnu/shared_routines.inc"
    .include "../../gnu/game_ram.inc"
    .include "../../gnu/objects/record_fields.inc"
    .include "../../gnu/objects/selectors.inc"
#include "../../gnu/objects/collision_fields.inc"
    .include "../../gnu/objects/render_fields.inc"
    .include "../../gnu/objects/appearance_record_fields.inc"
    .include "../../gnu/sprite_formats.inc"
    .include "../../gnu/game/player_fields.inc"
    .include "../../gnu/hardware/input.inc"
    .include "../../gnu/hardware/vdp.inc"

.equ PinkLobster_AnchorRootOffset, 0xCB60
.equ PinkLobster_AnchorPoseOffset, 0xDEE0
.equ PinkLobster_MappingEntryOffsets, 0x04
.equ PinkLobster_MappingEntryNext, 0x06
.equ PinkLobsterSideHitbox_LifecyclePhase, 0x04
.equ PinkLobsterBodyCollider_LifecyclePhase, 0x04
.equ PinkLobsterAnimatedPart_LifecyclePhase, 0x04
.equ PinkLobsterRisingChild_LifecyclePhase, 0x04
.equ PinkLobsterRisingChild_PlayerRecord, recCollisionLink40
.equ PinkLobsterRisingChild_ReleaseCountdown, 0x48
.equ PinkLobsterRisingChild_AppearanceTimer, 0x4A
.equ PinkLobsterRisingChild_AppearanceRowOffset, 0x4C
.equ PinkLobster_ParentCollisionFlashTimer, 0x58
.equ PinkLobster_AnchorPoseScriptTimer, 0x48
.equ PinkLobster_AnchorPoseScriptOffset, 0x4A
.equ PinkLobster_TileBase, 0x356

/*
 * Root attack/recovery writes phase 4/0 to DF40. Disabled updates reset
 * render, membership, damage and policy without advancing phase. Active updates
 * resolve DEE0's $4800 point and mirror the contact bounds with its facing.
 * @input A5.l DF40 hitbox; zero phase disables it, nonzero activates anchor lookup
 * @trash A0 A1 D0 D1
 * @effect local contact bounds/status/membership, damage and screen shake
 * @note phase 0 does not advance itself; root attack/recovery switches 0/4
 * @note CCR path-dependent; SP balanced; no render or hardware submission
 */
PinkLobsterSideHitbox_Update:
    tst.w  PinkLobsterSideHitbox_LifecyclePhase(a5)
    bne.opt  PinkLobsterSideHitbox_RefreshAnchoredPose
    clr.w  recRenderState(a5)
    clr.b  recCollisionMembership(a5)
    move.w  #0x14, recDamage(a5)
    move.b  #CollisionPolicy_AttackTagMask, recCollisionPolicy(a5)
    rts
PinkLobsterSideHitbox_RefreshAnchoredPose:
    bclr  #CollisionStatus_Damage3TargetBit, recCollisionStatus(a5)
    beq.opt  PinkLobsterSideHitbox_ResolveAnchorAndApplyBounds
    move.w  #0xa, ScreenShakeXCountdown.w
PinkLobsterSideHitbox_ResolveAnchorAndApplyBounds:
    move.b  #(1<<CollisionList2Bit|1<<CollisionList3Bit), recCollisionMembership(a5)
    movea.w  #PinkLobster_AnchorPoseOffset, a0
    move.w  #0x4800, d1
    bsr.w  PinkLobster_ResolveAnchorPosition
    move.w  d0, recScreenX(a5)
    move.w  d1, recScreenY(a5)
    btst  #VDP_TileHFlipHighByteBit, recTileAttributes(a0)
    bne.opt  PinkLobsterSideHitbox_ApplyMirroredBounds
    move.l  #RecBounds(8, 32, 4, 52), recSecondaryBoundsLocalTop(a5)
    move.l  #RecBounds(-16, 16, -16, 16), recPrimaryBoundsLocalTop(a5)
    rts
PinkLobsterSideHitbox_ApplyMirroredBounds:
    move.l  #RecBounds(8, 32, -52, -4), recSecondaryBoundsLocalTop(a5)
    move.l  #RecBounds(-16, 16, -16, 16), recPrimaryBoundsLocalTop(a5)
    rts

/*
 * The fixed-pair body follower (selector $0598) uses the same anchoring shape against $FFFFCB60 with key $483E,
 * and it also inherits the anchor's $1C velocity less $10000.
 */
/* CBC0 follows the CB60 $483E anchor. Motion Y inherits root minus $10000;
 * the WORD X write keeps the old low half after constructor clears it once.
 * @input A5.l fixed CBC0 body collider; zero initializes, nonzero updates
 * @trash A0 A1 D0 D1
 * @effect local phase, XY, motion and both collision bounds; root is read only
 * @note valid root mapping must contain $483E; search has no sentinel/guard
 * @note CCR path-dependent; SP balanced
 */
PinkLobsterBodyCollider_Update:
    tst.w  PinkLobsterBodyCollider_LifecyclePhase(a5)
    bne.opt  PinkLobsterBodyCollider_ResolveAnchorAndInheritMotion
    addq.w  #0x4, PinkLobsterBodyCollider_LifecyclePhase(a5)
    clr.w  recRenderState(a5)
    move.b  #(1<<CollisionList2Bit|1<<CollisionList5Bit), recCollisionMembership(a5)
    move.b  #SolidFace_AllFacesFullResponse, recSolidSideMask(a5)
    clr.l  recMotionX(a5)
    clr.l  recMotionY(a5)
PinkLobsterBodyCollider_ResolveAnchorAndInheritMotion:
    movea.w  #PinkLobster_AnchorRootOffset, a0
    move.w  #0x483e, d1
    bsr.w  PinkLobster_ResolveAnchorPosition
    move.w  d0, recScreenX(a5)
    move.w  d1, recScreenY(a5)
    move.l  recMotionY(a0), d0
    subi.l  #0x10000, d0
    move.l  d0, recMotionY(a5)
    btst  #VDP_TileHFlipHighByteBit, recTileAttributes(a0)
    bne.opt  PinkLobsterBodyCollider_ApplyMirroredCollisionBounds
    move.l  #RecBounds(8, 32, 4, 52), recSecondaryBoundsLocalTop(a5)
    move.l  #RecBounds(8, 32, 4, 52), recPrimaryBoundsLocalTop(a5)
    move.w  #0x1, recMotionX(a5)
    rts
PinkLobsterBodyCollider_ApplyMirroredCollisionBounds:
    move.l  #RecBounds(8, 32, -52, -4), recSecondaryBoundsLocalTop(a5)
    move.l  #RecBounds(8, 32, -52, -4), recPrimaryBoundsLocalTop(a5)
    move.w  #0xffff, recMotionX(a5)
    rts
/* DE80's independent nine-row direct-frame script uses $483E at CB60.
 * Parent collision flash >=2 overrides its mapping AFTER script advance.
 * @input A5.l fixed DE80 animated part; zero initializes, nonzero updates
 * @trash A0 A1 D0 D1 D6 D7
 * @effect local phase, XY, render/tile state, motion, script timer/cursor
 * @note attachment XY writes keep fractions; flip adds or subtracts 32 X pixels
 * @note CCR path-dependent; SP balanced; no sound, VDP or DMA submission
 */
PinkLobsterAnimatedPart_Update:
    tst.w  PinkLobsterAnimatedPart_LifecyclePhase(a5)
    bne.opt  PinkLobsterAnimatedPart_ResolveAnchorAndAnimate
    addq.w  #0x4, PinkLobsterAnimatedPart_LifecyclePhase(a5)
    move.w  #RecControl_RenderPacked, recRenderState(a5)
    move.w  #PinkLobster_TileBase, recTileAttributes(a5)
    move.b  #0x8, recRenderPriorityBucket(a5)
    clr.l  recMotionX(a5)
    clr.l  recMotionY(a5)
    clr.w  PinkLobster_AnchorPoseScriptTimer(a5)
    clr.w  PinkLobster_AnchorPoseScriptOffset(a5)
PinkLobsterAnimatedPart_ResolveAnchorAndAnimate:
    movea.w  #PinkLobster_AnchorRootOffset, a0
    move.w  #0x483e, d1
    bsr.w  PinkLobster_ResolveAnchorPosition
    bsr.opt  PinkLobster_AdvanceAnchorPoseScript
    cmpi.w  #0x2, PinkLobster_ParentCollisionFlashTimer(a0)
    bmi.opt  PinkLobsterAnimatedPart_ApplyAnchorPose
    move.l  #FixedPairArena_AnchorFallbackFrame, recMappingFrame(a5)
PinkLobsterAnimatedPart_ApplyAnchorPose:
    subq.w  #0x6, d1
    move.w  d0, recScreenX(a5)
    move.w  d1, recScreenY(a5)
    btst  #VDP_TileHFlipHighByteBit, recTileAttributes(a0)
    beq.opt  PinkLobsterAnimatedPart_ApplyUnmirroredAnchorOffset
    bset  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    subi.w  #0x20, recScreenX(a5)
    rts
PinkLobsterAnimatedPart_ApplyUnmirroredAnchorOffset:
    bclr  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    addi.w  #0x20, recScreenX(a5)
    rts
PinkLobster_RewindAnchorPoseScript:
    clr.w  PinkLobster_AnchorPoseScriptOffset(a5)
    bra.opt  PinkLobster_LoadAnchorPoseScriptEntry
PinkLobster_AdvanceAnchorPoseScript:
    subq.w  #0x1, PinkLobster_AnchorPoseScriptTimer(a5)
    bpl.opt  PinkLobster_ReturnFromAnchorPoseScript
PinkLobster_LoadAnchorPoseScriptEntry:
    move.w  PinkLobster_AnchorPoseScriptOffset(a5), d7
    addq.w  #0x4, PinkLobster_AnchorPoseScriptOffset(a5)
    move.w  PinkLobster_AnchorPoseScript(pc, d7.w), d6
    bmi.opt  PinkLobster_RewindAnchorPoseScript
    ext.l  d6
    addi.l  #FixedPairArena_AnchorPoseFrame0, d6
    move.l  d6, recMappingFrame(a5)
    addq.w  #0x2, d7
    move.w  PinkLobster_AnchorPoseScript(pc, d7.w), PinkLobster_AnchorPoseScriptTimer(a5)
PinkLobster_ReturnFromAnchorPoseScript:
    rts

    .macro PinkLobsterAnchorPose pose,last_tick
        .2byte (\pose)*18,\last_tick
    .endm
/* Each frame is 18 bytes from FixedPairArena_AnchorPoseFrame0.
 * Countdown N holds N+1 updates; the negative frame offset loops to row 0. */
PinkLobster_AnchorPoseScript:
    PinkLobsterAnchorPose 0,7
    PinkLobsterAnchorPose 1,7
    PinkLobsterAnchorPose 2,7
    PinkLobsterAnchorPose 1,7
    PinkLobsterAnchorPose 2,7
    PinkLobsterAnchorPose 1,7
    PinkLobsterAnchorPose 2,5
    PinkLobsterAnchorPose 0,5
    PinkLobsterAnchorPose 1,5
    .2byte 0xFFFF

/*
 * Fires one type $059C on every sixteenth frame of the frame counter, on
 * the side bit 3 of $0E faces. The $058C hold phase tail-branches here from
 * $05EDA4; A5 still names that controller record.
 * @input A5.l live CB60 owner, called from hold phase $40
 * @trash A0 D0
 * @effect on successful even-sixteenth cadence, writes one D400 selector/XY/motion
 * @note PRNG word low two bits supply Y motion 0/$8000/$10000/$18000, not advanced
 * @note allocator does not clear the slot; phase, vitality, links and fractions retain
 * @note failure emits no child/sound; CCR path-dependent, SP balanced
 */
PinkLobster_SpawnRisingChildEvery16Frames:
    move.w  SceneFrameCounter.w, d0
    andi.w  #0xf, d0
    bne.opt  PinkLobster_SpawnRisingChild_Return
    jsr  FindFreeRecord_D400.l
    bne.opt  PinkLobster_SpawnRisingChild_Return
    move.w  #ObjectSelector_PinkLobsterRisingChild, recType(a0)
    move.w  RandomState.w, d0
    andi.w  #0x3, d0
    ext.l  d0
    swap  d0
    asr.l  #0x1, d0
    move.l  d0, recMotionY(a0)
    move.w  recScreenY(a5), recScreenY(a0)
    addq.w  #0x4, recScreenY(a0)
    move.w  recScreenX(a5), recScreenX(a0)
    btst  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    bne.opt  PinkLobster_SpawnRisingChild_SetMirroredLaunch
    addi.w  #0x26, recScreenX(a0)
    move.l  #0x17000, recMotionX(a0)
    rts
PinkLobster_SpawnRisingChild_SetMirroredLaunch:
    subi.w  #0x26, recScreenX(a0)
    move.l  #-0x17000, recMotionX(a0)
PinkLobster_SpawnRisingChild_Return:
    rts

/*
 * The fixed-pair rising child (selector $059C) dispatches four phases through
 * the longword table at $05F160.
 * @input A5.l D400 child, phase 0/4/8/$C; captured +$40 must be a live player
 * @trash A0 A1 D0
 * @effect local lifecycle/appearance/motion; captured player's XY/motion/facing/policy
 * @effect score and sound queues on defeat or release/conversion
 * @note negative vitality wins before phase 0 initialization; award is BCD 8
 * @note RunningRank 0..$E even, unchecked; +$40 tested nonzero, never player-validated
 * @note CCR path-dependent; SP balanced; no direct VDP/DMA work
 */
PinkLobsterRisingChild_Update:
    tst.w  recVitality(a5)
    bmi.w  PinkLobsterRisingChild_EnterDefeatTransition
    movea.w  PinkLobsterRisingChild_LifecyclePhase(a5), a0
    movea.l  PinkLobsterRisingChild_LifecyclePhaseTable(pc, a0.w), a0
    jmp  (a0)

/* Phase 0 installs fields then runs phase 4 in the same call. Appearance rows
 * advance every 11 updates and hold on row four; attachment forces row four.
 * Attachment needs status bit 0 and a nonzero +$40 player link. Held control
 * is renewed every frame by mirroring XY and policy bit 1; the player's
 * attached-record phase consumes that bit before this child runs again.
 * Five pressed-input pulses masked by $7C launch the player and enter phase C.
 * Boundary release explicitly changes policy and clears the link; input release
 * and defeat conversion do not. Phase C stops renewing the player's hold and
 * subtracts $2000 from child Y motion each call: it eventually flies UP.
 */
PinkLobsterRisingChild_LifecyclePhaseTable:
    .4byte  PinkLobsterRisingChild_Initialize /* phase $00 */
    .4byte  PinkLobsterRisingChild_RiseAndAttach /* phase $04 */
    .4byte  PinkLobsterRisingChild_AccelerateWhileHoldingPlayer /* phase $08 */
    .4byte  PinkLobsterRisingChild_FlyAfterInputRelease /* phase $0C */

PinkLobsterRisingChild_Initialize:
    addq.w  #0x4, PinkLobsterRisingChild_LifecyclePhase(a5)
    move.w  #RecControl_RenderMovingCulled|1<<RecRenderPosition_SuppressShakeBit, recRenderState(a5)
    move.b  #(1<<CollisionList2Bit|1<<CollisionList7Bit), recCollisionMembership(a5)
    move.l  #RecBounds(-10, 10, -10, 10), recSecondaryBoundsLocalTop(a5)
    move.l  #RecBounds(-12, 12, -12, 12), recPrimaryBoundsLocalTop(a5)
    move.w  #0x50, recVitality(a5)
    move.w  #0x4, PinkLobsterRisingChild_ReleaseCountdown(a5)
    clr.w  PinkLobsterRisingChild_AppearanceTimer(a5)
    clr.w  PinkLobsterRisingChild_AppearanceRowOffset(a5)
PinkLobsterRisingChild_RiseAndAttach:
    bsr.w  PinkLobster_AdvanceRisingChildAppearanceRow
    subi.l  #0x800, recMotionY(a5)
    btst  #CollisionStatus_MutualTargetBit, recCollisionStatus(a5)
    beq.w  PinkLobsterRisingChild_ReturnToRisePhase
    tst.w  PinkLobsterRisingChild_PlayerRecord(a5)
    beq.w  PinkLobsterRisingChild_ReturnToRisePhase
    movea.l  #PinkLobster_RisingChildAttachedFrame, a0
    bsr.w  PinkLobster_LoadRisingChildAppearanceRow
    move.b  #0xac, d0
    jsr  SoundCommandQueue_Enqueue.l
    addq.w  #0x4, PinkLobsterRisingChild_LifecyclePhase(a5)
    move.b  #(1<<CollisionList2Bit), recCollisionMembership(a5)
    move.l  #0x10000, recMotionY(a5)
    move.l  recMotionX(a5), d0
    asr.l  #0x1, d0
    move.l  d0, recMotionX(a5)
PinkLobsterRisingChild_MirrorPositionToAnchor:
    movea.w  PinkLobsterRisingChild_PlayerRecord(a5), a0
    bset  #CollisionPolicy_HeldBit, recCollisionPolicy(a0)
    bclr  #CollisionPolicy_ReceivedAttackTagBit, recCollisionPolicy(a0)
    move.w  recScreenX(a5), recScreenX(a0)
    move.w  recScreenY(a5), recScreenY(a0)
    clr.l  recMotionX(a0)
    clr.l  recMotionY(a0)
    btst  #PadButton_LeftBit, playerHeldInput(a0)
    bne.opt  PinkLobsterRisingChild_ClearAnchorFacingBit
    btst  #PadButton_RightBit, playerHeldInput(a0)
    beq.w  PinkLobsterRisingChild_ReturnToRisePhase
    bset  #VDP_TileHFlipHighByteBit, recTileAttributes(a0)
    rts
PinkLobsterRisingChild_ClearAnchorFacingBit:
    bclr  #VDP_TileHFlipHighByteBit, recTileAttributes(a0)
    rts
PinkLobsterRisingChild_AccelerateWhileHoldingPlayer:
    movea.l  #PinkLobsterRisingChild_AccelerationYByRunningRank, a0
    move.w  RunningRank.w, d0
    move.w  (a0, d0.w), d0
    ext.l  d0
    sub.l  d0, recMotionY(a5)
    cmpi.w  #0xa0, recScreenY(a5)
    bmi.opt  PinkLobsterRisingChild_ReleaseAnchor
    cmpi.w  #0x88, recScreenX(a5)
    bmi.opt  PinkLobsterRisingChild_ReleaseAnchor
    cmpi.w  #0x1b8, recScreenX(a5)
    bpl.opt  PinkLobsterRisingChild_ReleaseAnchor
    movea.w  PinkLobsterRisingChild_PlayerRecord(a5), a0
    move.b  playerPressedInput(a0), d0
    andi.b  #PadButton_HorizontalMask|PadButton_BCAndAMask, d0
    beq.opt  PinkLobsterRisingChild_MirrorPositionToAnchor
    subq.w  #0x1, PinkLobsterRisingChild_ReleaseCountdown(a5)
    bpl.w  PinkLobsterRisingChild_MirrorPositionToAnchor
    addq.w  #0x4, PinkLobsterRisingChild_LifecyclePhase(a5)
    move.l  #0x18000, recMotionY(a5)
    move.l  #-0x1c000, recMotionY(a0)
    move.b  #0xac, d0
    jmp  SoundCommandQueue_Enqueue.l
PinkLobsterRisingChild_ReleaseAnchor:
    clr.l  recMotionX(a5)
    move.l  #0x8000, recMotionY(a5)
    movea.w  PinkLobsterRisingChild_PlayerRecord(a5), a0
    bset  #CollisionPolicy_ReceivedAttackTagBit, recCollisionPolicy(a0)
    bclr  #CollisionPolicy_HeldBit, recCollisionPolicy(a0)
    move.l  #0x24000, recMotionY(a0)
    clr.w  PinkLobsterRisingChild_PlayerRecord(a5)
    bra.opt  PinkLobsterRisingChild_QueueDefeatEffects
PinkLobsterRisingChild_EnterDefeatTransition:
    moveq  #8, d0 /* 8 pts (BCD) */
    jsr  AwardScore.l
/* In-place $0100 conversion leaves old motion and player link untouched.
 * Sound CE is shared by boundary release and defeat; only defeat awards score. */
PinkLobsterRisingChild_QueueDefeatEffects:
    move.b  #0xce, d0
    jsr  SoundCommandQueue_Enqueue.l
    move.w  #ObjectSelector_ScriptedAppearance, recType(a5)
    move.l  #AppearanceScript_BurstPal3, AppearanceRecord_ScriptCursor(a5)
    clr.w  PinkLobsterRisingChild_LifecyclePhase(a5)
    clr.b  recCollisionMembership(a5)
PinkLobsterRisingChild_ReturnToRisePhase:
    rts
PinkLobsterRisingChild_FlyAfterInputRelease:
    subi.l  #0x2000, recMotionY(a5)
    rts
/* Positive 16.16 acceleration words, sign-extended then SUB.L from Y motion.
 * RunningRank 0..$E even selects the first eight; the ninth authored row is
 * outside the maintained rank domain, not a sentinel or executable tail. */
PinkLobsterRisingChild_AccelerationYByRunningRank:
    .2byte  0x2000,0x2800,0x2C00,0x3000,0x3400,0x3800,0x3C00,0x4000,0x4200
PinkLobster_AdvanceRisingChildAppearanceRow:
    cmpi.w  #0x18, PinkLobsterRisingChild_AppearanceRowOffset(a5)
    bpl.opt  PinkLobsterRisingChild_ReturnToRisePhase
    subq.w  #0x1, PinkLobsterRisingChild_AppearanceTimer(a5)
    bpl.opt  PinkLobsterRisingChild_ReturnToRisePhase
    move.w  PinkLobsterRisingChild_AppearanceRowOffset(a5), d0
    ext.l  d0
    addi.l  #PinkLobster_RisingChildAppearanceRows, d0
    movea.l  d0, a0
    move.w  #0xa, PinkLobsterRisingChild_AppearanceTimer(a5)
    addq.w  #0x6, PinkLobsterRisingChild_AppearanceRowOffset(a5)
PinkLobster_LoadRisingChildAppearanceRow:
    move.w  (a0)+, recTileAttributes(a5)
    move.w  (a0)+, recSingleSpriteSizeAndLink(a5)
    move.w  (a0)+, recSingleSpriteOffsets(a5)
    rts

PinkLobster_RisingChildAppearanceRows:
    SingleSpriteFrame 0x6431,0x0000,-4,-4
    SingleSpriteFrame 0x6432,0x0500,-8,-8
    SingleSpriteFrame 0x6436,0x0A00,-12,-12
PinkLobster_RisingChildAttachedFrame:
    SingleSpriteFrame 0x643F,0x0F00,-16,-16

/*
 * A0 = the record to anchor to, D1 = a mapping key.  Finds D1's entry
 * through PinkLobster_FindMappingEntry, then reads the entry's two signed
 * bytes as an offset from the anchor's $14 and $10, mirroring the
 * horizontal one when bit 3 of the anchor's $0E is set.  Returns the
 * resolved point in D0/D1.
 */
PinkLobster_ResolveAnchorPosition:
    bsr.opt  PinkLobster_FindMappingEntry
    lea.l  PinkLobster_MappingEntryOffsets(a1), a1
    move.b  (a1)+, d1
    ext.w  d1
    add.w  recScreenY(a0), d1
    move.b  (a1), d0
    ext.w  d0
    btst  #VDP_TileHFlipHighByteBit, recTileAttributes(a0)
    beq.opt  PinkLobster_AddResolvedHorizontalOffset
    neg.w  d0
PinkLobster_AddResolvedHorizontalOffset:
    add.w  recScreenX(a0), d0
    rts

/*
 * Search exact attribute WORD D1, six bytes per packed piece, with no bound
 * or sentinel. Timed mode resolves a SIGNED WORD displacement from the current
 * mapping cursor; direct mode starts at that cursor. A missing key cannot return.
 */
PinkLobster_FindMappingEntry:
    btst  #RecControl_TimedMappingBit, recRenderState(a0)
    bne.opt  PinkLobster_LoadIndirectMappingList
    movea.l  recMappingFrame(a0), a1
    bra.opt  PinkLobster_SearchMappingEntries
PinkLobster_LoadIndirectMappingList:
    movea.l  recMappingFrame(a0), a1
    movea.w  (a1), a1
    adda.l  recMappingFrame(a0), a1
PinkLobster_SearchMappingEntries:
    cmp.w  (a1), d1
    beq.opt  PinkLobster_MappingEntryFound
    lea.l  PinkLobster_MappingEntryNext(a1), a1
    bra.opt  PinkLobster_SearchMappingEntries
PinkLobster_MappingEntryFound:
    rts
