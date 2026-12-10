/* MODULE OWNERSHIP */
/* @module linked_formation_controller $028ED4 $029466 */
/* @region m68k_code linked_formation_threshold_controller_dispatch $028ED4 $028EDE */
/* @region pointer_table linked_formation_threshold_controller_lifecycle_phase_table $028EDE $028EEE */
/* @region m68k_code linked_formation_threshold_controller_lifecycle_phases $028EEE $028F34 */
/* @region structured_data linked_formation_threshold_x_by_rank $028F34 $028F44 */
/* @region m68k_code linked_formation_threshold_controller_motion_and_exit $028F44 $028FCC */
/* @region m68k_code linked_formation_velocity_follower_update $028FCC $029038 */
/* @region m68k_code linked_formation_animated_carrier_dispatch $029038 $029042 */
/* @region pointer_table linked_formation_animated_carrier_lifecycle_phase_table $029042 $02904E */
/* @region m68k_code linked_formation_animated_carrier_lifecycle_phases $02904E $0290EE */
/* @region m68k_code linked_formation_profile_pair_lifecycle_phase_dispatch $0290EE $0290F8 */
/* @region pointer_table linked_formation_profile_pair_lifecycle_phase_table $0290F8 $029108 */
/* @region m68k_code linked_formation_profile_pair_lifecycle_phases_and_shared_helpers $029108 $029318 */
/* @region structured_data linked_formation_velocity_follower_initial_vertical_velocities $029318 $029328 */
/* @region m68k_code linked_formation_shared_exit_and_setup $029328 $029370 */
/* @region structured_data linked_formation_shared_lifetime_by_rank $029370 $029380 */
/* @region m68k_code linked_formation_animated_carrier_vertical_patrol_and_spawn_helpers $029380 $029466 */
/* @external AppearanceScript_StepLooping $056360 */
/* @external AppearanceScript_LinkedFormationController_01 $0566A2 */
/* @external AppearanceScript_BurstPal0Flicker $0563EE */
/* @external AppearanceScript_LinkedFormationController_02 $05674A */
/* @external FindFreeRecord_CheckCurrentAndNext23 $055FEC */
/* @external LinkedFormation_SharedAnchorMappingFrame $0E158E */
/* @external SoundCommandQueue_Enqueue $003196 */
/* END MODULE OWNERSHIP */
/*
 * Seven Force formation actors. SevenForce_QueueFormationSelectorIntoD400Row
 * queues the threshold controller ($023C), animated carrier ($0244) and profile
 * pair ($0248); the controller spawns up to three velocity followers ($0240).
 * Each tracks one of two fixed C980 anchor slots, $D160 (anchor Y $B0) or $CD40
 * (Y $140); their occupants are not identified, so the slots stay numeric.
 * Followers link back through +$58 and OR their collision status into the
 * controller's +$56 latch; bit 4 of either sends the controller to the shared
 * $01E4 appearance exit. Spawns search D400 from slot $D580 and keep partial
 * groups. Records retire with RecControl_Retire past X $1C4 ($1C0 for
 * followers) or at the end of the exit's appearance script.
 * Every entry takes A5 = own record, preserves D2-D6 and A2-A6, has no public
 * CCR result and makes no direct hardware writes.
 */

    .section .rom.linked_formation_controller,"ax",@progbits

    .global LinkedFormation_ThresholdController_Dispatch
    .global LinkedFormation_VelocityFollower_Update
    .global LinkedFormation_AnimatedCarrier_Dispatch
    .global LinkedFormation_ProfilePair_Dispatch

    .extern AppearanceScript_StepLooping
    .extern AppearanceScript_LinkedFormationController_01
    .extern AppearanceScript_BurstPal0Flicker
    .extern AppearanceScript_LinkedFormationController_02
    .extern FindFreeRecord_CheckCurrentAndNext23
    .extern LinkedFormation_SharedAnchorMappingFrame
    .extern SoundCommandQueue_Enqueue

    .include "../../gnu/game_ram.inc"
    .include "../../gnu/objects/render_fields.inc"
#include "../../gnu/objects/collision_fields.inc"
    .include "../../gnu/objects/record_fields.inc"
    .include "../../gnu/objects/selectors.inc"
    .include "../../gnu/hardware/vdp.inc"

/* Type-specific views of the shared 0x60-byte record.  These names describe
 * values proven by the local lifecycle transitions; selector identity remains
 * structural where no route or artwork evidence exists. */
    .equ LfThresh_Phase, 0x04
    .equ LfThresh_PhaseInit, 0x00
    .equ LfThresh_PhaseFollow, 0x04
    .equ LfThresh_PhaseToThresh, 0x08
    .equ LfThresh_PhasePostThresh, 0x0C
    .equ LfThresh_ProfileSel, 0x4A
    .equ LfThresh_AnchorY, 0x4C
    .equ LfThresh_ThresholdX, 0x4E
    /* Collision latch written by the spawned $0240 followers. */
    .equ LfThresh_FolCollLatch, 0x56
    .equ LfThresh_AnchorRec, 0x58
    .equ LfThresh_Lifetime, 0x5C
    .equ LinkedFormation_Shared_AnchorRecord, 0x58
    .equ LfExit_Phase, 0x04
    .equ LfExit_PhaseInit, 0x00
    .equ LinkedFormation_Shared_Lifetime, 0x5C

    .equ LfVelFol_Phase, 0x04
    .equ LfVelFol_PhaseInit, 0x00
    .equ LfVelFol_PhaseFollow, 0x04
    .equ LfVelFol_ParentRec, 0x58
    .equ LfVelFol_ActDelay, 0x48

    .equ LfCarrier_Phase, 0x04
    .equ LfCarrier_PhaseInit, 0x00
    .equ LfCarrier_PhaseUpdate, 0x04
    .equ LfCarrier_PhaseAdvance, 0x08
    .equ LfCarrier_AnimScript, 0x48
    .equ LfCarrier_FrameTimer, 0x4C
    .equ LfCarrier_AnchorY, 0x50
    .equ LfCarrier_VertDir, 0x52
    .equ LfCarrier_AnchorRec, 0x58
    .equ LfCarrier_Lifetime, 0x5C

/* Type $01E4 is the shared short-lived appearance record used by the
 * conversion and random-child paths below. */
    .equ LfExit_AnimScript, 0x48
    .equ LfExit_RenderState, 0x54

    .equ LfPair_Phase, 0x04
    .equ LfPair_PhaseInit, 0x00
    .equ LfPair_PhaseAltInit, 0x04
    .equ LfPair_PhaseActivate, 0x08
    .equ LfPair_PhaseAdvance, 0x0C
    .equ LfPair_ProfileSel, 0x4A
    .equ LinkedFormation_ProfilePair_AnchorY, 0x4C
    .equ LfPair_AnchorRecord, 0x58
    .equ Lf_AnchorTileBase, 0x0200
    .equ Lf_PairTileBase, 0x04B5
    .equ Lf_PairAltTileBase, 0x04C2
    .equ LinkedFormation_ProfilePair_Lifetime, 0x5C

/*
 * Phase $00 picks an anchor profile, the rank threshold X and the rank lifetime;
 * $04 blinks beside the anchor until the lifetime ends, then arms collision;
 * $08 accelerates and, once X reaches the threshold, spawns the followers and
 * requests A6; $0C keeps accelerating. Phase values are table byte offsets.
 * @input A5.l threshold-controller record; phase $00..$0C in steps of 4
 * @trash D0 D7 A0 A1
 * @effect own render/motion/collision fields; up to three $0240 followers; sound A6, or C5 on conversion to $01E4
 */
LinkedFormation_ThresholdController_Dispatch:
    movea.w  LfThresh_Phase(a5), a0
    movea.l  LinkedFormation_ThresholdController_LifecyclePhaseTable(pc, a0.w), a0
    jmp  (a0)

LinkedFormation_ThresholdController_LifecyclePhaseTable:
    .4byte  LinkedFormation_ThresholdController_InitializeAnchorFrame
    .4byte  LinkedFormation_ThresholdController_FollowAnchorDuringLifetime
    .4byte  LinkedFormation_ThresholdController_AdvanceTowardThreshold
    .4byte  LinkedFormation_ThresholdController_AdvanceAfterThreshold

/*
 * The initialize-anchor phase seeds frame $0E158E, chooses an input-indexed threshold X, and
 * loads the rank-indexed pre-activation lifetime.
 */
LinkedFormation_ThresholdController_InitializeAnchorFrame:
    addq.w  #0x4, LfThresh_Phase(a5)
    move.w  #RecControl_RenderPacked|RecControl_ApplyMotionX, recRenderState(a5)
    move.w  #Lf_AnchorTileBase, recTileAttributes(a5)
    move.l  #LinkedFormation_SharedAnchorMappingFrame, recMappingFrame(a5)
    move.b  #0x0, recRenderPriorityBucket(a5)
    bsr.w  LinkedFormation_ThresholdController_SelectAnchorProfile
    movea.l  #LinkedFormation_ThresholdController_ThresholdXByRank, a0
    move.w  RunningRank.w, d0
    move.w  (a0, d0.w), LfThresh_ThresholdX(a5)
    bsr.w  LinkedFormation_Shared_InitializeRankLifetime
    move.w  LfThresh_ProfileSel(a5), d0
    bne.opt  LinkedFormation_ThresholdController_InitializeAnchorFrame_Return
    ori.w  #VDP_TileVFlip, recTileAttributes(a5)
LinkedFormation_ThresholdController_InitializeAnchorFrame_Return:
    rts

/*
 * Eight screen-X thresholds indexed by RunningRank (higher rank, earlier
 * trigger).  The initialize-anchor phase copies one into +$4E; the
 * advance-toward-threshold phase releases the followers when screen X reaches it.
 */
LinkedFormation_ThresholdController_ThresholdXByRank:
    .2byte  0x0160,0x0158,0x0150,0x0148,0x0140,0x0138,0x0130,0x012C

LinkedFormation_ThresholdController_FollowAnchorDuringLifetime:
    subq.w  #0x1, LfThresh_Lifetime(a5)
    bpl.opt  LinkedFormation_ThresholdController_FollowAnchorDuringLifetime_Update
    addq.w  #0x4, LfThresh_Phase(a5)
    move.w  LfThresh_AnchorY(a5), recScreenY(a5)
    move.w  #RecControl_RenderPacked|RecControl_ApplyMotionX, recRenderState(a5)
    move.b  #(1<<CollisionList3Bit), recCollisionMembership(a5)
    move.l  #RecBounds(-8, 8, -8, 8), recSecondaryBoundsLocalTop(a5)
    move.w  #0x6, recDamage(a5)
    rts
LinkedFormation_ThresholdController_FollowAnchorDuringLifetime_Update:
    bra.w  LinkedFormation_Shared_UpdateBlinkAndFollowAnchor

/*
 * The advance-toward-threshold and advance-after-threshold phases terminate through the common type-$01E4 exit and otherwise
 * accelerate horizontally before applying the shared right-edge lifetime check.
 */
LinkedFormation_ThresholdController_AdvanceTowardThreshold:
    btst  #CollisionStatus_Damage3TargetBit, recCollisionStatus(a5)
    bne.w  LinkedFormation_Shared_ConvertToAppearanceExit
    btst  #CollisionStatus_Damage3TargetBit, LfThresh_FolCollLatch(a5)
    bne.w  LinkedFormation_Shared_ConvertToAppearanceExit
    move.w  recScreenX(a5), d0
    cmp.w  LfThresh_ThresholdX(a5), d0
    bmi.opt  LinkedFormation_ThresholdController_AdvanceTowardThreshold_Continue
    addq.w  #0x4, LfThresh_Phase(a5)
    bsr.w  LinkedFormation_ThresholdController_SpawnVelocityFollowers
    move.b  #0xA6, d0
    jsr  SoundCommandQueue_Enqueue.l
LinkedFormation_ThresholdController_AdvanceTowardThreshold_Continue:
    bsr.w  LinkedFormation_Shared_AccelerateHorizontalMotion
    bra.w  LinkedFormation_Shared_RetirePastRightBoundary
LinkedFormation_ThresholdController_AdvanceAfterThreshold:
    btst  #CollisionStatus_Damage3TargetBit, recCollisionStatus(a5)
    bne.w  LinkedFormation_Shared_ConvertToAppearanceExit
    btst  #CollisionStatus_Damage3TargetBit, LfThresh_FolCollLatch(a5)
    bne.w  LinkedFormation_Shared_ConvertToAppearanceExit
    bsr.w  LinkedFormation_Shared_AccelerateHorizontalMotion
    bra.w  LinkedFormation_Shared_RetirePastRightBoundary

/*
 * Phase $00 installs frame $0E158E and a seven-frame activation delay; later
 * calls copy the parent's X. The parent handle at +$58 comes from
 * LinkedFormation_ThresholdController_SpawnVelocityFollowers; once that record is
 * no longer a $023C controller (retired or converted), the follower nudges X by
 * 3 and takes the $01E4 exit.
 * @input A5.l follower record; phase $00..$04 in steps of 4; +$58 parent record address word
 * @trash D0 A0
 * @effect own render/collision fields; ORs its collision status into the parent's +$56 latch; sound C5 on conversion
 */
LinkedFormation_VelocityFollower_Update:
    move.w  LfVelFol_Phase(a5), d0
    bne.opt  LinkedFormation_VelocityFollower_FollowParentRecord
    addq.w  #0x4, LfVelFol_Phase(a5)
    move.w  #RecControl_RenderPacked|RecControl_ApplyMotionY, recRenderState(a5)
    move.l  #LinkedFormation_SharedAnchorMappingFrame, recMappingFrame(a5)
    move.b  #0x0, recRenderPriorityBucket(a5)
    move.w  #0x7, LfVelFol_ActDelay(a5)
    move.b  #(1<<CollisionList3Bit), recCollisionMembership(a5)
    move.l  #RecBounds(-8, 8, -8, 8), recSecondaryBoundsLocalTop(a5)
    move.w  #0x6, recDamage(a5)
    rts
LinkedFormation_VelocityFollower_FollowParentRecord:
    subq.w  #0x1, LfVelFol_ActDelay(a5)
    bpl.opt  LinkedFormation_VelocityFollower_FollowParentRecord_UpdatePosition
    move.w  #RecControl_RenderPacked, recRenderState(a5)
LinkedFormation_VelocityFollower_FollowParentRecord_UpdatePosition:
    movea.w  LfVelFol_ParentRec(a5), a0
    move.w  recScreenX(a0), recScreenX(a5)
    cmpi.w  #ObjectSelector_LinkedFormationThresholdController, recType(a0)
    bne.w  LinkedFormation_VelocityFollower_NudgeXBeforeExit
    move.b  LfThresh_FolCollLatch(a0), d0
    or.b  recCollisionStatus(a5), d0
    move.b  d0, LfThresh_FolCollLatch(a0)
    bra.w  LinkedFormation_VelocityFollower_RetirePastRightBoundary

/*
 * Phase $00 starts appearance script $05674A, the rank lifetime and a random
 * vertical profile; $04 blinks beside the anchor, scatters $01E4 children on
 * even frames and arms collision with sound C3 when the lifetime ends; $08
 * accelerates, patrols between Y $B3 and $13D and keeps scattering children.
 * @input A5.l animated-carrier record; phase $00..$08 in steps of 4
 * @trash D0 D1 A0
 * @effect own render/motion/collision fields; $01E4 children in D400 from $D580; sound C3, or C5 on conversion
 */
LinkedFormation_AnimatedCarrier_Dispatch:
    movea.w  LfCarrier_Phase(a5), a0
    movea.l  LinkedFormation_AnimatedCarrier_LifecyclePhaseTable(pc, a0.w), a0
    jmp  (a0)

LinkedFormation_AnimatedCarrier_LifecyclePhaseTable:
    .4byte  LinkedFormation_AnimatedCarrier_InitializeAppearanceCarrier
    .4byte  LinkedFormation_AnimatedCarrier_UpdateDuringLifetime
    .4byte  LinkedFormation_AnimatedCarrier_AdvanceAndSpawn

LinkedFormation_AnimatedCarrier_InitializeAppearanceCarrier:
    addq.w  #0x4, LfCarrier_Phase(a5)
    move.w  #RecControl_RenderMoving, recRenderState(a5)
    move.b  #0xB8, recRenderPriorityBucket(a5)
    move.l  #AppearanceScript_LinkedFormationController_02, LfCarrier_AnimScript(a5)
    move.w  #0x0, LfCarrier_FrameTimer(a5)
    jsr  AppearanceScript_StepLooping.l
    bsr.w  LinkedFormation_Shared_InitializeRankLifetime
    bra.w  LinkedFormation_AnimatedCarrier_SelectVerticalProfile
LinkedFormation_AnimatedCarrier_UpdateDuringLifetime:
    bsr.w  LinkedFormation_AnimatedCarrier_UpdateAlternatingFrameAttributes
    bsr.w  LinkedFormation_AnimatedCarrier_TrySpawnAppearanceExit
    subq.w  #0x1, LfCarrier_Lifetime(a5)
    bpl.opt  LinkedFormation_AnimatedCarrier_UpdateDuringLifetime_Blink
    addq.w  #0x4, LfCarrier_Phase(a5)
    move.b  #(1<<CollisionList3Bit), recCollisionMembership(a5)
    move.l  #RecBounds(-8, 8, -8, 8), recSecondaryBoundsLocalTop(a5)
    move.w  #0x4, recDamage(a5)
    move.w  #RecControl_RenderMoving, recRenderState(a5)
    move.b  #0xC3, d0
    jmp  SoundCommandQueue_Enqueue.l
LinkedFormation_AnimatedCarrier_UpdateDuringLifetime_Blink:
    move.w  SceneFrameCounter.w, d0
    andi.w  #0x8, d0
    bne.opt  LinkedFormation_AnimatedCarrier_UpdateDuringLifetime_Visible
    move.w  #RecControl_Hidden, recRenderState(a5)
    rts
LinkedFormation_AnimatedCarrier_UpdateDuringLifetime_Visible:
    move.w  #RecControl_RenderMoving, recRenderState(a5)
    bra.w  LinkedFormation_Shared_CopyAnchorPositionWithXOffset
LinkedFormation_AnimatedCarrier_AdvanceAndSpawn:
    bsr.w  LinkedFormation_AnimatedCarrier_UpdateAlternatingFrameAttributes
    btst  #CollisionStatus_Damage3TargetBit, recCollisionStatus(a5)
    bne.w  LinkedFormation_Shared_ConvertToAppearanceExit
    bsr.w  LinkedFormation_Shared_AccelerateHorizontalMotion
    bsr.w  LinkedFormation_AnimatedCarrier_UpdateVerticalPatrol
    bsr.w  LinkedFormation_AnimatedCarrier_TrySpawnAppearanceExit
    bra.w  LinkedFormation_Shared_RetirePastRightBoundary

/*
 * Phase $00 takes the $D160 profile and allocates a sibling that starts in phase
 * $04 with the $CD40 profile; both wait the rank lifetime in $08 blinking beside
 * the anchor, arm collision with sound C7, then accelerate in $0C with
 * alternating tile attributes.
 * @input A5.l profile-pair record; phase $00..$0C in steps of 4
 * @trash D0 A0
 * @effect own render/motion/collision fields; one sibling in D400 from $D580; sound C7, or C5 on conversion
 */
LinkedFormation_ProfilePair_Dispatch:
    movea.w  LfPair_Phase(a5), a0
    movea.l  LinkedFormation_ProfilePair_LifecyclePhaseTable(pc, a0.w), a0
    jmp  (a0)

LinkedFormation_ProfilePair_LifecyclePhaseTable:
    .4byte  LinkedFormation_ProfilePair_InitializeAndSpawnSibling
    .4byte  LinkedFormation_ProfilePair_InitializeAlternateProfile
    .4byte  LinkedFormation_ProfilePair_ActivateAfterLifetime
    .4byte  LinkedFormation_ProfilePair_AdvanceWithAlternateTileAttributes

/*
 * The initialize-and-spawn-sibling phase initializes the primary anchor profile and, when the allocator
 * succeeds, installs a sibling record in the initialize-alternate-profile phase.  That sibling selects the
 * alternate anchor profile; both paths share the motion and lifetime setup.
 */
LinkedFormation_ProfilePair_InitializeAndSpawnSibling:
    addq.w  #0x8, LfPair_Phase(a5)
    move.w  #0x2, LfPair_ProfileSel(a5)
    move.w  #0xB0, LinkedFormation_ProfilePair_AnchorY(a5)
    move.w  #0xD160, LfPair_AnchorRecord(a5)
    movea.w  #ObjectPoolD400Start+0x180, a0
    jsr  FindFreeRecord_CheckCurrentAndNext23.l
    bne.opt  LinkedFormation_ProfilePair_InitializeMotion
    move.w  #ObjectSelector_LinkedFormationProfilePair, recType(a0)
    move.w  #LfPair_PhaseAltInit, LfPair_Phase(a0)
    bra.opt  LinkedFormation_ProfilePair_InitializeMotion
LinkedFormation_ProfilePair_InitializeAlternateProfile:
    addq.w  #0x4, LfPair_Phase(a5)
    move.w  #0x0, LfPair_ProfileSel(a5)
    move.w  #0x140, LinkedFormation_ProfilePair_AnchorY(a5)
    move.w  #0xCD40, LfPair_AnchorRecord(a5)
LinkedFormation_ProfilePair_InitializeMotion:
    move.w  #RecControl_RenderEnabled|RecControl_ApplyMotionX, recRenderState(a5)
    move.w  #0x260|VDP_TilePalette3, recTileAttributes(a5)
    move.w  #0xF00, recMappingFrame(a5)
    move.w  #SingleSprite_Center32x32, recSingleSpriteXOffset(a5)
    move.b  #0x0, recRenderPriorityBucket(a5)
    bra.w  LinkedFormation_Shared_InitializeRankLifetime
LinkedFormation_ProfilePair_ActivateAfterLifetime:
    subq.w  #0x1, LinkedFormation_ProfilePair_Lifetime(a5)
    bpl.opt  LinkedFormation_ProfilePair_ActivateAfterLifetime_Blink
    addq.w  #0x4, LfPair_Phase(a5)
    move.b  #(1<<CollisionList3Bit), recCollisionMembership(a5)
    move.l  #RecBounds(-8, 8, -8, 8), recSecondaryBoundsLocalTop(a5)
    move.w  #0xA, recDamage(a5)
    move.w  #RecControl_RenderEnabled|RecControl_ApplyMotionX, recRenderState(a5)
    move.w  LinkedFormation_ProfilePair_AnchorY(a5), recScreenY(a5)
    move.b  #0xC7, d0
    jmp  SoundCommandQueue_Enqueue.l
LinkedFormation_ProfilePair_ActivateAfterLifetime_Blink:
    move.w  SceneFrameCounter.w, d0
    andi.w  #0x8, d0
    bne.opt  LinkedFormation_ProfilePair_ActivateAfterLifetime_Visible
    move.w  #RecControl_Hidden, recRenderState(a5)
    rts
LinkedFormation_ProfilePair_ActivateAfterLifetime_Visible:
    move.w  #RecControl_RenderEnabled|RecControl_ApplyMotionX, recRenderState(a5)
    bra.w  LinkedFormation_Shared_CopyAnchorPositionWithXOffset
LinkedFormation_ProfilePair_AdvanceWithAlternateTileAttributes:
    btst  #CollisionStatus_Damage3TargetBit, recCollisionStatus(a5)
    bne.w  LinkedFormation_Shared_ConvertToAppearanceExit
    bsr.w  LinkedFormation_Shared_AccelerateHorizontalMotion
    bsr.w  LinkedFormation_Shared_RetirePastRightBoundary
    btst  #SceneFrame_ParityBit, SceneFrameCounter_LowByte.w
    bne.opt  LinkedFormation_ProfilePair_AdvanceWithAlternateTileAttributes_Alternate
    move.w  #0x260|VDP_TilePalette2, recTileAttributes(a5)
    rts
LinkedFormation_ProfilePair_AdvanceWithAlternateTileAttributes_Alternate:
    move.w  #0x260|VDP_TilePalette3, recTileAttributes(a5)
    rts

/*
 * Anchor-profile selection.  A random bit picks one of two fixed object-pool
 * slots to track: $D160 with anchor Y $B0 (profile 2), or $CD40 with anchor Y
 * $140 (profile 0); with the $80 hardware bias these are the upper and lower
 * parts of the screen.  Static evidence does not identify which actor
 * occupies either slot, so the slots stay numeric.  The carrier reuses the
 * same pair, storing the profile as its vertical patrol direction.
 */
LinkedFormation_ThresholdController_SelectAnchorProfile:
    btst  #0x0, RandomState_Byte1.w
    bne.opt  LinkedFormation_ThresholdController_SelectAnchorProfile_Alternate
    move.w  #0x2, LfThresh_ProfileSel(a5)
    move.w  #0xB0, LfThresh_AnchorY(a5)
    move.w  #0xD160, LfThresh_AnchorRec(a5)
    rts
LinkedFormation_ThresholdController_SelectAnchorProfile_Alternate:
    move.w  #0x0, LfThresh_ProfileSel(a5)
    move.w  #0x140, LfThresh_AnchorY(a5)
    move.w  #0xCD40, LfThresh_AnchorRec(a5)
    rts
LinkedFormation_AnimatedCarrier_SelectVerticalProfile:
    btst  #0x0, RandomState_Byte1.w
    bne.opt  LinkedFormation_AnimatedCarrier_SelectVerticalProfile_Alternate
    move.w  #0x2, LfCarrier_VertDir(a5)
    move.w  #0xB0, LfCarrier_AnchorY(a5)
    move.w  #0xD160, LfCarrier_AnchorRec(a5)
    rts
LinkedFormation_AnimatedCarrier_SelectVerticalProfile_Alternate:
    move.w  #0x0, LfCarrier_VertDir(a5)
    move.w  #0x140, LfCarrier_AnchorY(a5)
    move.w  #0xCD40, LfCarrier_AnchorRec(a5)
    rts
LinkedFormation_Shared_UpdateBlinkAndFollowAnchor:
    move.w  SceneFrameCounter.w, d0
    andi.w  #0x8, d0
    bne.opt  LinkedFormation_Shared_UpdateBlinkAndFollowAnchor_Visible
    move.w  #RecControl_PackedMapping|RecControl_ApplyMotionX, recRenderState(a5)
    rts
LinkedFormation_Shared_UpdateBlinkAndFollowAnchor_Visible:
    move.w  #RecControl_RenderPacked|RecControl_ApplyMotionX, recRenderState(a5)
LinkedFormation_Shared_CopyAnchorPositionWithXOffset:
    movea.w  LinkedFormation_Shared_AnchorRecord(a5), a0
    move.w  recScreenY(a0), recScreenY(a5)
    move.w  recScreenX(a0), d0
    addi.w  #0x18, d0
    move.w  d0, recScreenX(a5)
    rts
LinkedFormation_Shared_AccelerateHorizontalMotion:
    cmpi.l  #0x30000, recMotionX(a5)
    bpl.opt  LinkedFormation_Shared_AccelerateHorizontalMotion_Return
    addi.l  #0x2000, recMotionX(a5)
LinkedFormation_Shared_AccelerateHorizontalMotion_Return:
    rts
LinkedFormation_Shared_RetirePastRightBoundary:
    /* The object engine clears this record after the retire bit is observed. */
    cmpi.w  #0x1C4, recScreenX(a5)
    bmi.opt  LinkedFormation_Shared_RetirePastRightBoundary_Return
    move.w  #RecControl_Retire, recRenderState(a5)
LinkedFormation_Shared_RetirePastRightBoundary_Return:
    rts
LinkedFormation_VelocityFollower_RetirePastRightBoundary:
    /* The follower uses a three-pixel earlier edge after its X nudge. */
    cmpi.w  #0x1C0, recScreenX(a5)
    bmi.opt  LinkedFormation_VelocityFollower_RetirePastRightBoundary_Return
    move.w  #RecControl_Retire, recRenderState(a5)
LinkedFormation_VelocityFollower_RetirePastRightBoundary_Return:
    rts

/*
 * Allocate and initialize three velocity-follower records, each linked back to
 * this controller through its parent field and seeded with the controller's
 * position and tile attributes.  An allocation failure ends the loop without
 * rollback: the controller has already advanced its phase and queued sound $A6,
 * so a partial group is a valid outcome.
 */
LinkedFormation_ThresholdController_SpawnVelocityFollowers:
    move.w  #0x2, d7
    movea.l  #LinkedFormation_VelocityFollower_InitialVerticalVelocityTable, a1
LinkedFormation_ThresholdController_SpawnVelocityFollowers_Loop:
    movea.w  #ObjectPoolD400Start+0x180, a0
    jsr  FindFreeRecord_CheckCurrentAndNext23.l
    bne.opt  LinkedFormation_ThresholdController_SpawnVelocityFollowers_Return
    move.w  #ObjectSelector_LinkedFormationVelocityFollower, recType(a0)
    move.l  (a1)+, d0
    cmpi.w  #0x100, recScreenY(a5)
    bmi.opt  LinkedFormation_ThresholdController_SpawnVelocityFollowers_StoreVerticalMotion
    eori.l  #0xFFFFFFFF, d0
    addq.l  #0x1, d0
LinkedFormation_ThresholdController_SpawnVelocityFollowers_StoreVerticalMotion:
    move.l  d0, recMotionY(a0)
    move.w  a5, LfVelFol_ParentRec(a0)
    move.w  recScreenX(a5), recScreenX(a0)
    move.w  recScreenY(a5), recScreenY(a0)
    move.w  recTileAttributes(a5), recTileAttributes(a0)
    ori.w  #VDP_TilePalette1, recTileAttributes(a0)
    dbra  d7, LinkedFormation_ThresholdController_SpawnVelocityFollowers_Loop
LinkedFormation_ThresholdController_SpawnVelocityFollowers_Return:
    rts

/*
 * Four 16.16 vertical speeds (4, 8, 12 and 16 pixels per frame).  The spawn
 * loop runs DBRA from 2, so only the first three tuples are consumed; the
 * fourth is never read.  A follower spawned from a lower-anchor controller
 * (screen Y at or above $100) negates its tuple, so the group fans toward the
 * screen centre from either edge.
 */
LinkedFormation_VelocityFollower_InitialVerticalVelocityTable:
    .2byte  0x0004,0x0000,0x0008,0x0000,0x000C,0x0000,0x0010,0x0000

LinkedFormation_VelocityFollower_NudgeXBeforeExit:
    /* A stale/non-controller parent target gets a final X nudge before conversion. */
    addi.w  #0x3, recScreenX(a5)
LinkedFormation_Shared_ConvertToAppearanceExit:
/*
 * Reuse the current record as a short-lived appearance exit.  The shared
 * appearance updater consumes +$48/$54 on its next dispatch, while clearing
 * collision membership removes the record from combat during the animation;
 * the appearance stepper eventually sets the renderer retire bit.
 */
    move.l  #0x40000, recMotionX(a5)
    move.w  #ObjectSelector_RenderOverrideScriptAppearance, recType(a5)
    move.w  #RecControl_RenderEnabled|RecControl_ApplyMotionX, LfExit_RenderState(a5)
    move.l  #AppearanceScript_BurstPal0Flicker, LfExit_AnimScript(a5)
    move.w  #LfExit_PhaseInit, LfExit_Phase(a5)
    move.b  #CollisionMembership_None, recCollisionMembership(a5)
    move.b  #0xC5, d0
    jmp  SoundCommandQueue_Enqueue.l

/*
 * Load the RunningRank-indexed pre-activation lifetime into +$5C.
 */
LinkedFormation_Shared_InitializeRankLifetime:
    movea.l  #LinkedFormation_Shared_RankLifetimeByRank, a0
    move.w  RunningRank.w, d0
    move.w  (a0, d0.w), LinkedFormation_Shared_Lifetime(a5)
    rts

/*
 * Eight pre-activation lifetimes in frames, indexed by RunningRank (higher rank,
 * shorter warning).  The surrounding bytes can decode as instructions, but this
 * table is directly indexed as words by the helper above.
 */
LinkedFormation_Shared_RankLifetimeByRank:
    .2byte  0x0040,0x003C,0x0038,0x0034,0x0030,0x0028,0x0020,0x001C

LinkedFormation_AnimatedCarrier_UpdateVerticalPatrol:
    move.l  recMotionX(a5), d1
    move.w  LfCarrier_VertDir(a5), d0
    bne.opt  LinkedFormation_AnimatedCarrier_UpdateVerticalPatrol_MoveDown
    eori.l  #0xFFFFFFFF, d1
    addq.l  #0x1, d1
    move.l  d1, recMotionY(a5)
    cmpi.w  #0xB3, recScreenY(a5)
    bpl.opt  LinkedFormation_AnimatedCarrier_UpdateVerticalPatrol_Return
    move.w  #0xB3, recScreenY(a5)
    move.w  #0x2, LfCarrier_VertDir(a5)
    rts
LinkedFormation_AnimatedCarrier_UpdateVerticalPatrol_MoveDown:
    move.l  d1, recMotionY(a5)
    cmpi.w  #0x13D, recScreenY(a5)
    bmi.opt  LinkedFormation_AnimatedCarrier_UpdateVerticalPatrol_Return
    move.w  #0x13D, recScreenY(a5)
    move.w  #0x0, LfCarrier_VertDir(a5)
LinkedFormation_AnimatedCarrier_UpdateVerticalPatrol_Return:
    rts

/*
 * Every other frame (SceneFrameCounter bit 0 clear), try to spawn a short-lived
 * appearance child scattered up to 15 pixels either side of the carrier, using
 * the low five bits of RandomState and RandomState_Byte1 for X and Y.
 */
LinkedFormation_AnimatedCarrier_TrySpawnAppearanceExit:
    move.w  SceneFrameCounter.w, d0
    andi.w  #0x1, d0
    bne.opt  LinkedFormation_AnimatedCarrier_TrySpawnAppearanceExit_Return
    movea.w  #ObjectPoolD400Start+0x180, a0
    jsr  FindFreeRecord_CheckCurrentAndNext23.l
    bne.opt  LinkedFormation_AnimatedCarrier_TrySpawnAppearanceExit_Return
    move.w  #ObjectSelector_RenderOverrideScriptAppearance, recType(a0)
    move.w  #RecControl_RenderEnabled, LfExit_RenderState(a0)
    move.l  #AppearanceScript_LinkedFormationController_01, LfExit_AnimScript(a0)
    move.b  RandomState.w, d0
    andi.w  #0x1F, d0
    add.w  recScreenX(a5), d0
    subi.w  #0xF, d0
    move.w  d0, recScreenX(a0)
    move.b  RandomState_Byte1.w, d0
    andi.w  #0x1F, d0
    add.w  recScreenY(a5), d0
    subi.w  #0xF, d0
    move.w  d0, recScreenY(a0)
LinkedFormation_AnimatedCarrier_TrySpawnAppearanceExit_Return:
    rts
LinkedFormation_AnimatedCarrier_UpdateAlternatingFrameAttributes:
    btst  #SceneFrame_ParityBit, SceneFrameCounter_LowByte.w
    bne.opt  LinkedFormation_AnimatedCarrier_UpdateAlternatingFrameAttributes_Alternate
    move.w  #Lf_PairTileBase, recTileAttributes(a5)
    move.w  #SingleSprite_Size16x16, recSingleSpriteSizeAndLink(a5)
    move.w  #SingleSprite_Center16x16, recSingleSpriteXOffset(a5)
    bra.opt  LinkedFormation_AnimatedCarrier_UpdateAlternatingFrameAttributes_ApplyOrientation
LinkedFormation_AnimatedCarrier_UpdateAlternatingFrameAttributes_Alternate:
    move.w  #Lf_PairAltTileBase, recTileAttributes(a5)
    move.w  #SingleSprite_Size32x32, recSingleSpriteSizeAndLink(a5)
    move.w  #SingleSprite_Center32x32, recSingleSpriteXOffset(a5)
LinkedFormation_AnimatedCarrier_UpdateAlternatingFrameAttributes_ApplyOrientation:
    btst  #SceneFrame_4FrameToggleBit, SceneFrameCounter_LowByte.w
    bne.opt  LinkedFormation_AnimatedCarrier_UpdateAlternatingFrameAttributes_Return
    ori.w  #VDP_TilePalette3, recTileAttributes(a5)
LinkedFormation_AnimatedCarrier_UpdateAlternatingFrameAttributes_Return:
    rts
