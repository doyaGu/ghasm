/* MODULE OWNERSHIP */
/* @module mine_cart_player $012C7A $01567C */
/* @region m68k_code mine_cart_player_update_dispatch $012C7A $012CFC */
/* @region pointer_table mine_cart_player_control_phase_table $012CFC $012D48 */
/* @region m68k_code mine_cart_player_initialize_and_grounded_control $012D48 $012EC0 */
/* @region m68k_code mine_cart_player_control_phases $012EC0 $01478E */
/* @region m68k_code mine_cart_player_animation_phase_dispatch $01478E $01479C */
/* @region pointer_table mine_cart_player_animation_phase_table $01479C $0147E8 */
/* @region m68k_code mine_cart_player_animation_phase_handlers_0 $0147E8 $01487C */
/* @region structured_data mine_cart_player_down_track_attack_pose_table $01487C $01489C */
/* @region pointer_table mine_cart_player_down_track_attack_offset_pointers $01489C $0148AC */
/* @region structured_data mine_cart_player_down_track_attack_offsets $0148AC $01490C */
/* @region m68k_code mine_cart_player_animation_phase_handlers_1 $01490C $014A34 */
/* @region structured_data mine_cart_player_down_track_attack_transition_pose_table $014A34 $014A54 */
/* @region pointer_table mine_cart_player_down_track_attack_transition_offset_pointers $014A54 $014A64 */
/* @region structured_data mine_cart_player_down_track_attack_transition_offsets $014A64 $014AC4 */
/* @region m68k_code mine_cart_player_animation_phase_handlers_2 $014AC4 $014B44 */
/* @region structured_data mine_cart_player_down_and_along_attack_pose_table $014B44 $014B64 */
/* @region pointer_table mine_cart_player_down_and_along_attack_offset_pointers $014B64 $014B74 */
/* @region structured_data mine_cart_player_down_and_along_attack_offsets $014B74 $014BD4 */
/* @region m68k_code mine_cart_player_animation_phase_handlers_3 $014BD4 $014CC8 */
/* @region structured_data mine_cart_player_down_and_along_attack_transition_pose_table $014CC8 $014CE8 */
/* @region pointer_table mine_cart_player_down_and_along_attack_transition_offset_pointers $014CE8 $014CF8 */
/* @region structured_data mine_cart_player_down_and_along_attack_transition_offsets $014CF8 $014D58 */
/* @region m68k_code mine_cart_player_animation_phase_handlers_4 $014D58 $014DF0 */
/* @region structured_data mine_cart_player_back_track_attack_pose_table $014DF0 $014E10 */
/* @region pointer_table mine_cart_player_back_track_attack_offset_pointers $014E10 $014E20 */
/* @region structured_data mine_cart_player_back_track_attack_offsets $014E20 $014E80 */
/* @region m68k_code mine_cart_player_animation_phase_handlers_5 $014E80 $014FA8 */
/* @region structured_data mine_cart_player_back_track_attack_transition_pose_table $014FA8 $014FC8 */
/* @region pointer_table mine_cart_player_back_track_attack_transition_offset_pointers $014FC8 $014FD8 */
/* @region structured_data mine_cart_player_back_track_attack_transition_offsets $014FD8 $015038 */
/* @region m68k_code mine_cart_player_animation_phase_handlers_6 $015038 $0150CC */
/* @region structured_data mine_cart_player_along_up_attack_pose_table $0150CC $0150EC */
/* @region pointer_table mine_cart_player_along_up_attack_offset_pointers $0150EC $0150FC */
/* @region structured_data mine_cart_player_along_up_attack_offsets $0150FC $01515C */
/* @region m68k_code mine_cart_player_animation_phase_handlers_7 $01515C $015284 */
/* @region structured_data mine_cart_player_along_up_attack_transition_pose_table $015284 $0152A4 */
/* @region pointer_table mine_cart_player_along_up_attack_transition_offset_pointers $0152A4 $0152B4 */
/* @region structured_data mine_cart_player_along_up_attack_transition_offsets $0152B4 $015314 */
/* @region m68k_code mine_cart_player_animation_phase_helpers $015314 $01567C */
/* @external PlayerAPressModeCycle_Update $00F500 */
/* @external PlayerAnimation_SelectFromInput $012A96 */
/* @external PlayerAttack_SetDifficultyDamage $012C66 */
/* @external PlayerDamage_StartTimedProtection $012B78 */
/* @external PlayerBoundary_ResolveEnabledAxes $012BA0 */
/* @external PlayerGroundAttack_HandleContactTimer $010B7C */
/* @external PlayerHandlePickupInteraction $00F86A */
/* @external PlayerLowSlide_LaunchHorizontally $010AEA */
/* @external PlayerPose_InstallRequested $016BF6 */
/* @external PlayerPostState_ApplyMotion $0115CC */
/* @external PlayerPost_DecelerateHorizontalMotionFast $011EA0 */
/* @external PlayerPost_UpdateFrameGeometry $011964 */
/* @external PlayerShot_UpdateAndSelectHitbox $01776A */
/* @external PlayerSurfaceContact_UpdateClass $00F5D0 */
/* @external PlayerTimer7C_UpdateFlags $00F61A */
/* @external PlayfieldBoundary_QueryHorizontalPriority $00C1F6 */
/* @external PlayfieldBoundary_QueryVerticalPriority $00C31C */
/* @external SoundCommandQueue_Enqueue $003196 */
/* END MODULE OWNERSHIP */
/*
 * Underground Mine fixed-player controller: track handover, aim/fire, slides,
 * damage and delayed wreck retirement. One phase word drives control and
 * post-control animation tables. Visual track/pose identities stay bounded.
 * P1/P2 share the handler; the stage owns scene-linked motion.
 */

    .section .rom.mine_cart_player,"ax",@progbits

    .global MineCartPlayer_Update

    .extern PlayerAPressModeCycle_Update
    .extern PlayerAnimation_SelectFromInput
    .extern PlayerAttack_SetDifficultyDamage
    .extern PlayerDamage_StartTimedProtection
    .extern PlayerBoundary_ResolveEnabledAxes
    .extern PlayerGroundAttack_HandleContactTimer
    .extern PlayerHandlePickupInteraction
    .extern PlayerLowSlide_LaunchHorizontally
    .extern PlayerPose_InstallRequested
    .extern PlayerPostState_ApplyMotion
    .extern PlayerPost_DecelerateHorizontalMotionFast
    .extern PlayerPost_UpdateFrameGeometry
    .extern PlayerShot_UpdateAndSelectHitbox
    .extern PlayerSurfaceContact_UpdateClass
    .extern PlayerTimer7C_UpdateFlags
    .extern PlayfieldBoundary_QueryHorizontalPriority
    .extern PlayfieldBoundary_QueryVerticalPriority
    .extern SoundCommandQueue_Enqueue


    .include "../../gnu/game_ram.inc"
    .include "../../gnu/hardware/input.inc"
    .include "../../gnu/objects/record_fields.inc"
    .include "../../gnu/objects/render_fields.inc"
#include "../../gnu/objects/collision_fields.inc"
    .include "../../gnu/game/player_fields.inc"
    .include "../../gnu/system/vblank_tasks.inc"
    .include "../../gnu/hardware/vdp.inc"
    .include "../../gnu/sound/sound_control.inc"
    .include "../../gnu/game/hud.inc"

/* Stored byte offsets (four per row), not word-table byte indices. */
    .equ MineCartPhase_InitializeRecord, 0x00
    .equ MineCartPhase_GroundedControl, 0x04
    .equ MineCartPhase_DownTrackTravel, 0x08
    .equ MineCartPhase_DownTrackAttack, 0x0c
    .equ MineCartPhase_DownTrackAttackTransition, 0x10
    .equ MineCartPhase_DownTrackGroundedMotion, 0x14
    .equ MineCartPhase_DownTrackMovingAttack, 0x18
    .equ MineCartPhase_DownAndAlongTransition, 0x1c
    .equ MineCartPhase_DownAndAlongTravel, 0x20
    .equ MineCartPhase_DownAndAlongAttack, 0x24
    .equ MineCartPhase_DownAndAlongAttackTransition, 0x28
    .equ MineCartPhase_DownAndAlongGroundedMotion, 0x2c
    .equ MineCartPhase_DownAndAlongMovingAttack, 0x30
    .equ MineCartPhase_BackTrackTransition, 0x34
    .equ MineCartPhase_BackTrackTravel, 0x38
    .equ MineCartPhase_BackTrackAttack, 0x3c
    .equ MineCartPhase_BackTrackAttackTransition, 0x40
    .equ MineCartPhase_BackTrackGroundedMotion, 0x44
    .equ MineCartPhase_BackTrackMovingAttack, 0x48
    .equ MineCartPhase_AlongUpTransition, 0x4c
    .equ MineCartPhase_AlongUpTravel, 0x50
    .equ MineCartPhase_AlongUpAttack, 0x54
    .equ MineCartPhase_AlongUpAttackTransition, 0x58
    .equ MineCartPhase_AlongUpGroundedMotion, 0x5c
    .equ MineCartPhase_AlongUpMovingAttack, 0x60
    .equ MineCartPhase_LowSlideDownTrack, 0x64
    .equ MineCartPhase_LowSlideDownAndAlong, 0x68
    .equ MineCartPhase_ReservedNoOp6C, 0x6c
    .equ MineCartPhase_ReservedNoOp70, 0x70
    .equ MineCartPhase_DownTrackDamageHalt, 0x74
    .equ MineCartPhase_DownAndAlongDamageHalt, 0x78
    .equ MineCartPhase_BackTrackDamageHalt, 0x7c
    .equ MineCartPhase_AlongUpDamageHalt, 0x80
    .equ MineCartPhase_DownTrackDamageKnockback, 0x84
    .equ MineCartPhase_DownAndAlongDamageKnockback, 0x88
    .equ MineCartPhase_BackTrackDamageKnockback, 0x8c
    .equ MineCartPhase_AlongUpDamageKnockback, 0x90
    .equ MineCartPhase_DeathCleanup, 0x94

/* Low-five-bit track views; upper facing-correction bits survive entry. */
    .equ MineCartTrackView_DownTrackControl, 0x12
    .equ MineCartTrackView_DownTrackTravel, 0x02
    .equ MineCartTrackView_DownAndAlongControl, 0x11
    .equ MineCartTrackView_DownAndAlongTravel, 0x01
    .equ MineCartTrackView_BackTrackControl, 0x18
    .equ MineCartTrackView_BackTrackTravel, 0x08
    .equ MineCartTrackView_AlongUpControl, 0x14
    .equ MineCartTrackView_AlongUpTravel, 0x04
    .equ MineCartTrackView_ClearMask, 0xE0 /* keeps the bits above the five view bits */

/*
 * Update one fixed cart player; mode input still runs while paused.
 * On an active frame consume queued motion, resolve clamps/contact class, run
 * control, install its pose, run animation using the resulting phase, install
 * that pose, then update the shared timed effect. No common collision dispatch.
 * @input A5 fixed P1/P2 player record, with phase 0x00..0x94 in steps of four
 * @trash D0 D1 D2 D3 D4 D5 D6 D7 A0 A1 A2 A3 A4 A6
 * @effect Player RAM, contact/pickup records, weapon allocation and sound queue
 * @note A5 retained; CCR/X have no result. Callee scratches are not saved.
 * @note No direct VDP writes; mappings/bounds feed later rendering/collision.
 */
MineCartPlayer_Update:
    jsr  PlayerAPressModeCycle_Update.l
    tst.b  RuntimeControlFlags.w
    bpl.opt  MineCartPlayer_UpdateContinue
    rts
MineCartPlayer_UpdateContinue:
    jsr  PlayerPostState_ApplyMotion.l
    jsr  PlayerBoundary_ResolveEnabledAxes.l
    jsr  PlayerSurfaceContact_UpdateClass.l
    bsr.opt  MineCartPlayer_PrepareControlPhaseDispatch
    jsr  PlayerPose_InstallRequested.l
    bsr.w  MineCartPlayer_AnimationPhaseDispatch
    jsr  PlayerPose_InstallRequested.l
    jmp  PlayerTimer7C_UpdateFlags.l

/*
 * Publish changed vitality to the HUD. Damage contact takes priority over
 * pickup policy bit 3; keep contact bit 7 for the selected phase to consume.
 */
MineCartPlayer_PrepareControlPhaseDispatch:
    move.w  recVitality(a5), d0
    cmp.w  playerHealthMirror(a5), d0
    beq.opt  MineCartPlayer_HealthMirrorCurrent
    move.w  d0, playerHealthMirror(a5)
    bset  #HudRefresh_VitalityBit, playerHudUpdateFlags(a5)
MineCartPlayer_HealthMirrorCurrent:
/*
 * The linked-object side flags are refreshed before the control-phase dispatch.
 */
    btst  #CollisionStatus_Damage0SubjectBit, recCollisionStatus(a5)
    beq.opt  MineCartPlayer_CheckPickup
    bsr.opt  MineCartPlayer_UpdateAttachedRecordSideFlags
    bra.opt  MineCartPlayer_ControlPhaseDispatch
MineCartPlayer_CheckPickup:
    bclr  #CollisionPolicy_LinkOnlyBit, recCollisionPolicy(a5)
    beq.opt  MineCartPlayer_ControlPhaseDispatch
    jsr  PlayerHandlePickupInteraction.l

MineCartPlayer_ControlPhaseDispatch:
    move.w  playerState(a5), d0
    asr.w  #0x1, d0
    lea.l  MineCartPlayer_ControlPhaseTable(pc, d0.w), a0
    adda.w  (a0), a0
    jmp  (a0)

MineCartPlayer_ControlPhaseTable:
/*
 * Stored control phases advance by four. Each entry is a signed displacement from
 * its own address, matching the dispatcher's LEA/ADDA sequence.
 */
MineCartPlayer_ControlPhaseTable.initialize_record:
    .2byte  MineCartPlayer_InitializeRecordPhaseAt00-MineCartPlayer_ControlPhaseTable.initialize_record
MineCartPlayer_ControlPhaseTable.grounded_control:
    .2byte  MineCartPlayer_GroundedControlPhaseAt04-MineCartPlayer_ControlPhaseTable.grounded_control
MineCartPlayer_ControlPhaseTable.down_track_travel:
    .2byte  MineCartPlayer_DownTrackTravelPhaseAt08-MineCartPlayer_ControlPhaseTable.down_track_travel
MineCartPlayer_ControlPhaseTable.down_track_attack:
    .2byte  MineCartPlayer_DownTrackAttackPhaseAt0C-MineCartPlayer_ControlPhaseTable.down_track_attack
MineCartPlayer_ControlPhaseTable.down_track_attack_transition:
    .2byte  MineCartPlayer_DownTrackAttackTransitionPhaseAt10-MineCartPlayer_ControlPhaseTable.down_track_attack_transition
MineCartPlayer_ControlPhaseTable.down_track_grounded_motion:
    .2byte  MineCartPlayer_DownTrackGroundedMotionPhaseAt14-MineCartPlayer_ControlPhaseTable.down_track_grounded_motion
MineCartPlayer_ControlPhaseTable.down_track_moving_attack:
    .2byte  MineCartPlayer_DownTrackMovingAttackPhaseAt18-MineCartPlayer_ControlPhaseTable.down_track_moving_attack
MineCartPlayer_ControlPhaseTable.down_and_along_transition:
    .2byte  MineCartPlayer_DownAndAlongTransitionPhaseAt1C-MineCartPlayer_ControlPhaseTable.down_and_along_transition
MineCartPlayer_ControlPhaseTable.down_and_along_travel:
    .2byte  MineCartPlayer_DownAndAlongTravelPhaseAt20-MineCartPlayer_ControlPhaseTable.down_and_along_travel
MineCartPlayer_ControlPhaseTable.down_and_along_attack:
    .2byte  MineCartPlayer_DownAndAlongAttackPhaseAt24-MineCartPlayer_ControlPhaseTable.down_and_along_attack
MineCartPlayer_ControlPhaseTable.down_and_along_attack_transition:
    .2byte  MineCartPlayer_DownAndAlongAttackTransitionPhaseAt28-MineCartPlayer_ControlPhaseTable.down_and_along_attack_transition
MineCartPlayer_ControlPhaseTable.down_and_along_grounded_motion:
    .2byte  MineCartPlayer_DownAndAlongGroundedMotionPhaseAt2C-MineCartPlayer_ControlPhaseTable.down_and_along_grounded_motion
MineCartPlayer_ControlPhaseTable.down_and_along_moving_attack:
    .2byte  MineCartPlayer_DownAndAlongMovingAttackPhaseAt30-MineCartPlayer_ControlPhaseTable.down_and_along_moving_attack
MineCartPlayer_ControlPhaseTable.back_track_transition:
    .2byte  MineCartPlayer_BackTrackTransitionPhaseAt34-MineCartPlayer_ControlPhaseTable.back_track_transition
MineCartPlayer_ControlPhaseTable.back_track_travel:
    .2byte  MineCartPlayer_BackTrackTravelPhaseAt38-MineCartPlayer_ControlPhaseTable.back_track_travel
MineCartPlayer_ControlPhaseTable.back_track_attack:
    .2byte  MineCartPlayer_BackTrackAttackPhaseAt3C-MineCartPlayer_ControlPhaseTable.back_track_attack
MineCartPlayer_ControlPhaseTable.back_track_attack_transition:
    .2byte  MineCartPlayer_BackTrackAttackTransitionPhaseAt40-MineCartPlayer_ControlPhaseTable.back_track_attack_transition
MineCartPlayer_ControlPhaseTable.back_track_grounded_motion:
    .2byte  MineCartPlayer_BackTrackGroundedMotionPhaseAt44-MineCartPlayer_ControlPhaseTable.back_track_grounded_motion
MineCartPlayer_ControlPhaseTable.back_track_moving_attack:
    .2byte  MineCartPlayer_BackTrackMovingAttackPhaseAt48-MineCartPlayer_ControlPhaseTable.back_track_moving_attack
MineCartPlayer_ControlPhaseTable.along_up_transition:
    .2byte  MineCartPlayer_AlongUpTransitionPhaseAt4C-MineCartPlayer_ControlPhaseTable.along_up_transition
MineCartPlayer_ControlPhaseTable.along_up_travel:
    .2byte  MineCartPlayer_AlongUpTravelPhaseAt50-MineCartPlayer_ControlPhaseTable.along_up_travel
MineCartPlayer_ControlPhaseTable.along_up_attack:
    .2byte  MineCartPlayer_AlongUpAttackPhaseAt54-MineCartPlayer_ControlPhaseTable.along_up_attack
MineCartPlayer_ControlPhaseTable.along_up_attack_transition:
    .2byte  MineCartPlayer_AlongUpAttackTransitionPhaseAt58-MineCartPlayer_ControlPhaseTable.along_up_attack_transition
MineCartPlayer_ControlPhaseTable.along_up_grounded_motion:
    .2byte  MineCartPlayer_AlongUpGroundedMotionPhaseAt5C-MineCartPlayer_ControlPhaseTable.along_up_grounded_motion
MineCartPlayer_ControlPhaseTable.along_up_moving_attack:
    .2byte  MineCartPlayer_AlongUpMovingAttackPhaseAt60-MineCartPlayer_ControlPhaseTable.along_up_moving_attack
MineCartPlayer_ControlPhaseTable.low_slide_down_track:
    .2byte  MineCartPlayer_LowSlideDownTrackPhaseAt64-MineCartPlayer_ControlPhaseTable.low_slide_down_track
MineCartPlayer_ControlPhaseTable.low_slide_down_and_along:
    .2byte  MineCartPlayer_LowSlideDownAndAlongPhaseAt68-MineCartPlayer_ControlPhaseTable.low_slide_down_and_along
MineCartPlayer_ControlPhaseTable.reserved_noop_6c:
    .2byte  MineCartPlayer_ReservedNoOpPhaseAt6C-MineCartPlayer_ControlPhaseTable.reserved_noop_6c
MineCartPlayer_ControlPhaseTable.reserved_noop_70:
    .2byte  MineCartPlayer_ReservedNoOpPhaseAt70-MineCartPlayer_ControlPhaseTable.reserved_noop_70
MineCartPlayer_ControlPhaseTable.down_track_damage_halt:
    .2byte  MineCartPlayer_DownTrackDamageHaltPhaseAt74-MineCartPlayer_ControlPhaseTable.down_track_damage_halt
MineCartPlayer_ControlPhaseTable.down_and_along_damage_halt:
    .2byte  MineCartPlayer_DownAndAlongDamageHaltPhaseAt78-MineCartPlayer_ControlPhaseTable.down_and_along_damage_halt
MineCartPlayer_ControlPhaseTable.back_track_damage_halt:
    .2byte  MineCartPlayer_BackTrackDamageHaltPhaseAt7C-MineCartPlayer_ControlPhaseTable.back_track_damage_halt
MineCartPlayer_ControlPhaseTable.along_up_damage_halt:
    .2byte  MineCartPlayer_AlongUpDamageHaltPhaseAt80-MineCartPlayer_ControlPhaseTable.along_up_damage_halt
MineCartPlayer_ControlPhaseTable.down_track_damage_knockback:
    .2byte  MineCartPlayer_DownTrackDamageKnockbackPhaseAt84-MineCartPlayer_ControlPhaseTable.down_track_damage_knockback
MineCartPlayer_ControlPhaseTable.down_and_along_damage_knockback:
    .2byte  MineCartPlayer_DownAndAlongDamageKnockbackPhaseAt88-MineCartPlayer_ControlPhaseTable.down_and_along_damage_knockback
MineCartPlayer_ControlPhaseTable.back_track_damage_knockback:
    .2byte  MineCartPlayer_BackTrackDamageKnockbackPhaseAt8C-MineCartPlayer_ControlPhaseTable.back_track_damage_knockback
MineCartPlayer_ControlPhaseTable.along_up_damage_knockback:
    .2byte  MineCartPlayer_AlongUpDamageKnockbackPhaseAt90-MineCartPlayer_ControlPhaseTable.along_up_damage_knockback
MineCartPlayer_ControlPhaseTable.death_cleanup:
    .2byte  MineCartPlayer_DeathCleanupPhaseAt94-MineCartPlayer_ControlPhaseTable.death_cleanup


/*
 * Positive vitality decrements the contact timer unconditionally; a negative
 * result or nonpositive vitality sets sticky collision-policy bit 4. Compare
 * the short-linked contact record without checking its type/lifetime.
 */
MineCartPlayer_UpdateAttachedRecordSideFlags:
    tst.w  recVitality(a5)
    bmi.opt  MineCartPlayer_AttachedRecordSide_MarkTerminal
    bne.opt  MineCartPlayer_AttachedRecordSide_TickTimer
MineCartPlayer_AttachedRecordSide_MarkTerminal:
    bset  #CollisionPolicy_ReceivedAttackTagBit, recCollisionPolicy(a5)
    bra.opt  MineCartPlayer_AttachedRecordSide_ComparePosition
MineCartPlayer_AttachedRecordSide_TickTimer:
    subq.w  #0x1, mineCartAttachedRecordTimer(a5)
    bpl.opt  MineCartPlayer_AttachedRecordSide_ComparePosition
    bset  #CollisionPolicy_ReceivedAttackTagBit, recCollisionPolicy(a5)
MineCartPlayer_AttachedRecordSide_ComparePosition:
    movea.w  recCollisionLink42(a5), a0
    bsr.opt  MineCartPlayer_UpdateAttachedRecordHorizontalSideFlag
/*
 * Integer Y velocity chooses side bit 2 by sign. Zero (including
 * fractional-only motion) uses signed integer positions; equality clears it.
 */
    tst.w  recMotionY(a0)
    bmi.opt  MineCartPlayer_AttachedRecordSide_ClearVerticalFlag
    bne.opt  MineCartPlayer_AttachedRecordSide_SetVerticalFlag
    move.w  recScreenY(a5), d0
    cmp.w  recScreenY(a0), d0
    bgt.opt  MineCartPlayer_AttachedRecordSide_SetVerticalFlag
MineCartPlayer_AttachedRecordSide_ClearVerticalFlag:
    bclr  #PlayerLinkedSide_BelowBit, playerLinkedRecordSideFlags(a5)
    rts
MineCartPlayer_AttachedRecordSide_SetVerticalFlag:
    bset  #PlayerLinkedSide_BelowBit, playerLinkedRecordSideFlags(a5)
    rts

MineCartPlayer_UpdateAttachedRecordHorizontalSideFlag:
/*
 * Bit playerLinkedRecordSideFlags ($97).1 is the corresponding horizontal-side result.
 */
    tst.w  recMotionX(a0)
    bmi.opt  MineCartPlayer_AttachedRecordSide_ClearHorizontalFlag
    bne.opt  MineCartPlayer_AttachedRecordSide_SetHorizontalFlag
    move.w  recScreenX(a5), d0
    cmp.w  recScreenX(a0), d0
    bgt.opt  MineCartPlayer_AttachedRecordSide_SetHorizontalFlag
MineCartPlayer_AttachedRecordSide_ClearHorizontalFlag:
    bclr  #PlayerLinkedSide_FromBehindBit, playerLinkedRecordSideFlags(a5)
    rts
MineCartPlayer_AttachedRecordSide_SetHorizontalFlag:
    bset  #PlayerLinkedSide_FromBehindBit, playerLinkedRecordSideFlags(a5)
    rts

/*
 * Install the initial cart pose, then fall through the grounded reset and
 * controller this frame. The linked-Y word clear is followed by a long clear.
 */
MineCartPlayer_InitializeRecordPhaseAt00:
    ori.w  #(RecControl_RenderEnabled|RecControl_ApplyMotionX|RecControl_ApplyMotionY), recRenderState(a5)
    clr.b  playerAttackFlags(a5)
    clr.w  playerAttackStep(a5)
    clr.w  playerLinkedMotionY(a5)
    move.w  #PlayerPose_CartDownTrackRest, playerRequestedPose(a5)
    jsr  PlayerPose_InstallRequested.l

/*
 * Reset local motion and linked Y before running the grounded controller.
 * Linked X survives until the animation pass replaces it from the scene.
 */
MineCartPlayer_EnterGroundedControlPhaseAt04:
    move.w  #MineCartPhase_GroundedControl, playerState(a5)
    clr.l  recMotionX(a5)
    clr.l  recMotionY(a5)
    clr.l  playerLinkedMotionY(a5)
    ori.w  #(RecControl_ApplyMotionX|RecControl_ApplyMotionY), recRenderState(a5)
    move.b  #(1<<CollisionList0Bit), recCollisionMembership(a5)
    andi.b  #MineCartTrackView_ClearMask, mineCartTrackMotionFlags(a5)
    ori.b  #MineCartTrackView_DownTrackControl, mineCartTrackMotionFlags(a5)
    bclr  #VDP_TileVFlipHighByteBit, recTileAttributes(a5)

/*
 * Probe X first, then Y. A recognized perpendicular side nudges integer Y
 * by -1 and changes track group; no Y contact enters travel. Boundary exits
 * precede damage, then pressed C, held Down and held B in that priority.
 */
MineCartPlayer_GroundedControlPhaseAt04:
    bsr.w  MineCartPlayer_QueryHorizontalBoundary
    tst.w  d2
    beq.opt  MineCartPlayer_GroundedControlPhaseAt04_QueryVertical
    cmpi.w  #0x10, d2
    beq.opt  MineCartPlayer_GroundedControlPhaseAt04_NudgeIntoBackTrackTransitionPhaseAt34
    cmpi.w  #0x14, d2
    beq.opt  MineCartPlayer_GroundedControlPhaseAt04_NudgeIntoAlongUpTransitionPhaseAt4C
MineCartPlayer_GroundedControlPhaseAt04_QueryVertical:
    bsr.w  MineCartPlayer_QueryVerticalBoundary
    tst.w  d2
    beq.w  MineCartPlayer_EnterDownTrackTravelPhaseAt08
    cmpi.w  #0x28, d2
    beq.w  MineCartPlayer_EnterDownAndAlongTransitionPhaseAt1C
    bra.opt  MineCartPlayer_GroundedControlPhaseAt04_CheckDamage
MineCartPlayer_GroundedControlPhaseAt04_NudgeIntoBackTrackTransitionPhaseAt34:
    subq.w  #0x1, recScreenY(a5)
    bra.w  MineCartPlayer_EnterBackTrackTransitionPhaseAt34
MineCartPlayer_GroundedControlPhaseAt04_NudgeIntoAlongUpTransitionPhaseAt4C:
    subq.w  #0x1, recScreenY(a5)
    bra.w  MineCartPlayer_EnterAlongUpTransitionPhaseAt4C
MineCartPlayer_GroundedControlPhaseAt04_CheckDamage:
/*
 * Consume contact bit 7. Sticky policy bit 4 chooses knockback over halt;
 * the attached-record prepass sets it, not record initialization.
 */
    bclr  #CollisionStatus_Damage0SubjectBit, recCollisionStatus(a5)
    beq.opt  MineCartPlayer_GroundedControlPhaseAt04_CheckInput
    btst  #CollisionPolicy_ReceivedAttackTagBit, recCollisionPolicy(a5)
    beq.w  MineCartPlayer_EnterDownTrackDamageHaltPhaseAt74
    bra.w  MineCartPlayer_EnterDownTrackDamageKnockbackPhaseAt84
MineCartPlayer_GroundedControlPhaseAt04_CheckInput:
    btst  #PadButton_CBit, playerPressedInput(a5)
    bne.w  MineCartPlayer_EnterDownTrackTravelPhaseAt08_FromJumpInput
    btst  #PadButton_DownBit, playerHeldInput(a5)
    bne.w  MineCartPlayer_EnterDownTrackGroundedMotionPhaseAt14
    btst  #PadButton_BBit, playerHeldInput(a5)
    bne.opt  MineCartPlayer_EnterDownTrackAttackPhaseAt0C
    rts
/*
 * Enter standing fire, clear attack flag 6 and reset down-track motion.
 */
MineCartPlayer_EnterDownTrackAttackPhaseAt0C:
    move.w  #MineCartPhase_DownTrackAttack, playerState(a5)
    bclr  #PlayerAttack_FacingAimBit, playerAttackFlags(a5)
    clr.l  recMotionX(a5)
    clr.l  recMotionY(a5)
    clr.l  playerLinkedMotionY(a5)
    ori.w  #(RecControl_ApplyMotionX|RecControl_ApplyMotionY), recRenderState(a5)
    move.b  #(1<<CollisionList0Bit), recCollisionMembership(a5)
    andi.b  #MineCartTrackView_ClearMask, mineCartTrackMotionFlags(a5)
    ori.b  #MineCartTrackView_DownTrackControl, mineCartTrackMotionFlags(a5)
    bclr  #VDP_TileVFlipHighByteBit, recTileAttributes(a5)

/*
 * Four track groups share reset, boundary handover, input and damage shapes.
 * Repetition and fall-through are original; do not factor them. Group names
 * describe motion, not unconfirmed scenery.
 */

/*
 * Both aim variants retain the boundary/contact path. Free aim also accepts
 * Down for moving fire; Fixed aim omits it. Attack-step zero returns through
 * the grounded reset; otherwise the shot helper owns attack progress.
 */
MineCartPlayer_DownTrackAttackPhaseAt0C:
    tst.w  playerShotVariant(a5)
    bne.opt  MineCartPlayer_DownTrackAttackPhaseAt0C.query_horizontal
    bsr.w  MineCartPlayer_QueryHorizontalBoundary
    tst.w  d2
    beq.opt  MineCartPlayer_DownTrackAttackPhaseAt0C.query_vertical
    cmpi.w  #0x10, d2
    beq.opt  MineCartPlayer_DownTrackAttackPhaseAt0C.back_off_y_for_phase3c
    cmpi.w  #0x14, d2
    beq.opt  MineCartPlayer_DownTrackAttackPhaseAt0C.back_off_y_for_phase54

MineCartPlayer_DownTrackAttackPhaseAt0C.query_vertical:
    bsr.w  MineCartPlayer_QueryVerticalBoundary
    tst.w  d2
    beq.w  MineCartPlayer_EnterDownTrackAttackTransitionPhaseAt10
    cmpi.w  #0x28, d2
    beq.w  MineCartPlayer_EnterDownAndAlongAttackPhaseAt24
    bra.opt  MineCartPlayer_DownTrackAttackPhaseAt0C.test_contact

MineCartPlayer_DownTrackAttackPhaseAt0C.back_off_y_for_phase3c:
    subq.w  #0x1, recScreenY(a5)
    bra.w  MineCartPlayer_EnterBackTrackAttackPhaseAt3C

MineCartPlayer_DownTrackAttackPhaseAt0C.back_off_y_for_phase54:
    subq.w  #0x1, recScreenY(a5)
    bra.w  MineCartPlayer_EnterAlongUpAttackPhaseAt54

MineCartPlayer_DownTrackAttackPhaseAt0C.test_contact:
    bclr  #CollisionStatus_Damage0SubjectBit, recCollisionStatus(a5)
    beq.opt  MineCartPlayer_DownTrackAttackPhaseAt0C.test_input
    btst  #CollisionPolicy_ReceivedAttackTagBit, recCollisionPolicy(a5)
    beq.w  MineCartPlayer_EnterDownTrackDamageHaltPhaseAt74
    bra.w  MineCartPlayer_EnterDownTrackDamageKnockbackPhaseAt84

MineCartPlayer_DownTrackAttackPhaseAt0C.test_input:
    btst  #PadButton_CBit, playerPressedInput(a5)
    bne.w  MineCartPlayer_EnterDownTrackAttackTransitionPhaseAt10_WithJumpSound
    btst  #PadButton_DownBit, playerHeldInput(a5)
    bne.w  MineCartPlayer_EnterDownTrackMovingAttackPhaseAt18
    jsr  PlayerShot_UpdateAndSelectHitbox.l
    tst.w  playerAttackStep(a5)
    beq.w  MineCartPlayer_EnterGroundedControlPhaseAt04
    rts

MineCartPlayer_DownTrackAttackPhaseAt0C.query_horizontal:
    bsr.w  MineCartPlayer_QueryHorizontalBoundary
    tst.w  d2
    beq.opt  MineCartPlayer_DownTrackAttackPhaseAt0C.query_vertical2
    cmpi.w  #0x10, d2
    beq.opt  MineCartPlayer_DownTrackAttackPhaseAt0C.back_off_y_for_phase3c2
    cmpi.w  #0x14, d2
    beq.opt  MineCartPlayer_DownTrackAttackPhaseAt0C.back_off_y_for_phase542

MineCartPlayer_DownTrackAttackPhaseAt0C.query_vertical2:
    bsr.w  MineCartPlayer_QueryVerticalBoundary
    tst.w  d2
    beq.w  MineCartPlayer_EnterDownTrackAttackTransitionPhaseAt10
    cmpi.w  #0x28, d2
    beq.w  MineCartPlayer_EnterDownAndAlongAttackPhaseAt24
    bra.opt  MineCartPlayer_DownTrackAttackPhaseAt0C.test_contact2

MineCartPlayer_DownTrackAttackPhaseAt0C.back_off_y_for_phase3c2:
    subq.w  #0x1, recScreenY(a5)
    bra.w  MineCartPlayer_EnterBackTrackAttackPhaseAt3C

MineCartPlayer_DownTrackAttackPhaseAt0C.back_off_y_for_phase542:
    subq.w  #0x1, recScreenY(a5)
    bra.w  MineCartPlayer_EnterAlongUpAttackPhaseAt54

MineCartPlayer_DownTrackAttackPhaseAt0C.test_contact2:
    bclr  #CollisionStatus_Damage0SubjectBit, recCollisionStatus(a5)
    beq.opt  MineCartPlayer_DownTrackAttackPhaseAt0C.test_input2
    btst  #CollisionPolicy_ReceivedAttackTagBit, recCollisionPolicy(a5)
    beq.w  MineCartPlayer_EnterDownTrackDamageHaltPhaseAt74
    bra.w  MineCartPlayer_EnterDownTrackDamageKnockbackPhaseAt84

MineCartPlayer_DownTrackAttackPhaseAt0C.test_input2:
    btst  #PadButton_CBit, playerPressedInput(a5)
    bne.w  MineCartPlayer_EnterDownTrackAttackTransitionPhaseAt10_WithJumpSound
    jsr  PlayerShot_UpdateAndSelectHitbox.l
    tst.w  playerAttackStep(a5)
    beq.w  MineCartPlayer_EnterGroundedControlPhaseAt04
    rts

MineCartPlayer_EnterDownTrackGroundedMotionPhaseAt14:
    move.w  #MineCartPhase_DownTrackGroundedMotion, playerState(a5)
    clr.l  recMotionX(a5)
    clr.l  recMotionY(a5)
    clr.l  playerLinkedMotionY(a5)
    ori.w  #(RecControl_ApplyMotionX|RecControl_ApplyMotionY), recRenderState(a5)
    move.b  #(1<<CollisionList0Bit), recCollisionMembership(a5)
    andi.b  #MineCartTrackView_ClearMask, mineCartTrackMotionFlags(a5)
    ori.b  #MineCartTrackView_DownTrackControl, mineCartTrackMotionFlags(a5)
    bclr  #VDP_TileVFlipHighByteBit, recTileAttributes(a5)

MineCartPlayer_DownTrackGroundedMotionPhaseAt14:
    bsr.w  MineCartPlayer_QueryHorizontalBoundary
    tst.w  d2
    beq.opt  MineCartPlayer_DownTrackGroundedMotionPhaseAt14.query_vertical
    cmpi.w  #0x10, d2
    beq.opt  MineCartPlayer_DownTrackGroundedMotionPhaseAt14.back_off_y_for_phase34
    cmpi.w  #0x14, d2
    beq.opt  MineCartPlayer_DownTrackGroundedMotionPhaseAt14.back_off_y_for_phase4c

MineCartPlayer_DownTrackGroundedMotionPhaseAt14.query_vertical:
    bsr.w  MineCartPlayer_QueryVerticalBoundary
    tst.w  d2
    beq.w  MineCartPlayer_EnterDownTrackTravelPhaseAt08
    cmpi.w  #0x28, d2
    beq.w  MineCartPlayer_EnterDownAndAlongTransitionPhaseAt1C
    bra.opt  MineCartPlayer_DownTrackGroundedMotionPhaseAt14.test_contact

MineCartPlayer_DownTrackGroundedMotionPhaseAt14.back_off_y_for_phase34:
    subq.w  #0x1, recScreenY(a5)
    bra.w  MineCartPlayer_EnterBackTrackTransitionPhaseAt34

MineCartPlayer_DownTrackGroundedMotionPhaseAt14.back_off_y_for_phase4c:
    subq.w  #0x1, recScreenY(a5)
    bra.w  MineCartPlayer_EnterAlongUpTransitionPhaseAt4C

MineCartPlayer_DownTrackGroundedMotionPhaseAt14.test_contact:
    bclr  #CollisionStatus_Damage0SubjectBit, recCollisionStatus(a5)
    beq.opt  MineCartPlayer_DownTrackGroundedMotionPhaseAt14.test_direction
    btst  #CollisionPolicy_ReceivedAttackTagBit, recCollisionPolicy(a5)
    beq.w  MineCartPlayer_EnterDownTrackDamageHaltPhaseAt74
    bra.w  MineCartPlayer_EnterDownTrackDamageKnockbackPhaseAt84

MineCartPlayer_DownTrackGroundedMotionPhaseAt14.test_direction:
    btst  #PadButton_DownBit, playerHeldInput(a5)
    beq.w  MineCartPlayer_EnterGroundedControlPhaseAt04
    btst  #PadButton_CBit, playerPressedInput(a5)
    bne.w  MineCartPlayer_EnterLowSlideDownTrackPhaseAt64
    btst  #PadButton_BBit, playerHeldInput(a5)
    bne.opt  MineCartPlayer_EnterDownTrackMovingAttackPhaseAt18
    rts

MineCartPlayer_EnterDownTrackMovingAttackPhaseAt18:
    move.w  #MineCartPhase_DownTrackMovingAttack, playerState(a5)
    clr.l  recMotionX(a5)
    clr.l  recMotionY(a5)
    clr.l  playerLinkedMotionY(a5)
    ori.w  #(RecControl_ApplyMotionX|RecControl_ApplyMotionY), recRenderState(a5)
    move.b  #(1<<CollisionList0Bit), recCollisionMembership(a5)
    andi.b  #MineCartTrackView_ClearMask, mineCartTrackMotionFlags(a5)
    ori.b  #MineCartTrackView_DownTrackControl, mineCartTrackMotionFlags(a5)
    bclr  #VDP_TileVFlipHighByteBit, recTileAttributes(a5)

MineCartPlayer_DownTrackMovingAttackPhaseAt18:
    tst.w  playerShotVariant(a5)
    bne.w  MineCartPlayer_DownTrackMovingAttackPhaseAt18.query_horizontal
    bsr.w  MineCartPlayer_QueryHorizontalBoundary
    tst.w  d2
    beq.opt  MineCartPlayer_DownTrackMovingAttackPhaseAt18.query_vertical
    cmpi.w  #0x10, d2
    beq.opt  MineCartPlayer_DownTrackMovingAttackPhaseAt18.back_off_y_for_phase3c
    cmpi.w  #0x14, d2
    beq.opt  MineCartPlayer_DownTrackMovingAttackPhaseAt18.back_off_y_for_phase54

MineCartPlayer_DownTrackMovingAttackPhaseAt18.query_vertical:
    bsr.w  MineCartPlayer_QueryVerticalBoundary
    tst.w  d2
    beq.w  MineCartPlayer_EnterDownTrackAttackTransitionPhaseAt10
    cmpi.w  #0x28, d2
    beq.w  MineCartPlayer_EnterDownAndAlongAttackPhaseAt24
    bra.opt  MineCartPlayer_DownTrackMovingAttackPhaseAt18.test_contact

MineCartPlayer_DownTrackMovingAttackPhaseAt18.back_off_y_for_phase3c:
    subq.w  #0x1, recScreenY(a5)
    bra.w  MineCartPlayer_EnterBackTrackAttackPhaseAt3C

MineCartPlayer_DownTrackMovingAttackPhaseAt18.back_off_y_for_phase54:
    subq.w  #0x1, recScreenY(a5)
    bra.w  MineCartPlayer_EnterAlongUpAttackPhaseAt54

MineCartPlayer_DownTrackMovingAttackPhaseAt18.test_contact:
    bclr  #CollisionStatus_Damage0SubjectBit, recCollisionStatus(a5)
    beq.opt  MineCartPlayer_DownTrackMovingAttackPhaseAt18.test_input
    btst  #CollisionPolicy_ReceivedAttackTagBit, recCollisionPolicy(a5)
    beq.w  MineCartPlayer_EnterDownTrackDamageHaltPhaseAt74
    bra.w  MineCartPlayer_EnterDownTrackDamageKnockbackPhaseAt84

MineCartPlayer_DownTrackMovingAttackPhaseAt18.test_input:
    btst  #PadButton_CBit, playerPressedInput(a5)
    beq.opt  MineCartPlayer_DownTrackMovingAttackPhaseAt18.test_direction
    btst  #PadButton_DownBit, playerHeldInput(a5)
    bne.w  MineCartPlayer_EnterLowSlideDownTrackPhaseAt64
    bra.w  MineCartPlayer_EnterDownTrackAttackTransitionPhaseAt10_WithJumpSound

MineCartPlayer_DownTrackMovingAttackPhaseAt18.test_direction:
    btst  #PadButton_DownBit, playerHeldInput(a5)
    beq.w  MineCartPlayer_EnterDownTrackAttackPhaseAt0C
    bset  #PlayerAttack_FacingAimBit, playerAttackFlags(a5)
    jsr  PlayerShot_UpdateAndSelectHitbox.l
    tst.w  playerAttackStep(a5)
    beq.w  MineCartPlayer_EnterDownTrackGroundedMotionPhaseAt14
    rts

MineCartPlayer_DownTrackMovingAttackPhaseAt18.query_horizontal:
    bsr.w  MineCartPlayer_QueryHorizontalBoundary
    tst.w  d2
    beq.opt  MineCartPlayer_DownTrackMovingAttackPhaseAt18.query_vertical2
    cmpi.w  #0x10, d2
    beq.opt  MineCartPlayer_DownTrackMovingAttackPhaseAt18.back_off_y_for_phase3c2
    cmpi.w  #0x14, d2
    beq.opt  MineCartPlayer_DownTrackMovingAttackPhaseAt18.back_off_y_for_phase542

MineCartPlayer_DownTrackMovingAttackPhaseAt18.query_vertical2:
    bsr.w  MineCartPlayer_QueryVerticalBoundary
    tst.w  d2
    beq.w  MineCartPlayer_EnterDownTrackAttackTransitionPhaseAt10
    cmpi.w  #0x28, d2
    beq.w  MineCartPlayer_EnterDownAndAlongAttackPhaseAt24
    bra.opt  MineCartPlayer_DownTrackMovingAttackPhaseAt18.test_contact2

MineCartPlayer_DownTrackMovingAttackPhaseAt18.back_off_y_for_phase3c2:
    subq.w  #0x1, recScreenY(a5)
    bra.w  MineCartPlayer_EnterBackTrackAttackPhaseAt3C

MineCartPlayer_DownTrackMovingAttackPhaseAt18.back_off_y_for_phase542:
    subq.w  #0x1, recScreenY(a5)
    bra.w  MineCartPlayer_EnterAlongUpAttackPhaseAt54

MineCartPlayer_DownTrackMovingAttackPhaseAt18.test_contact2:
    bclr  #CollisionStatus_Damage0SubjectBit, recCollisionStatus(a5)
    beq.opt  MineCartPlayer_DownTrackMovingAttackPhaseAt18.test_input2
    btst  #CollisionPolicy_ReceivedAttackTagBit, recCollisionPolicy(a5)
    beq.w  MineCartPlayer_EnterDownTrackDamageHaltPhaseAt74
    bra.w  MineCartPlayer_EnterDownTrackDamageKnockbackPhaseAt84

MineCartPlayer_DownTrackMovingAttackPhaseAt18.test_input2:
    btst  #PadButton_CBit, playerPressedInput(a5)
    beq.opt  MineCartPlayer_DownTrackAttackPhaseAt0C_UpdateAttack
    btst  #PadButton_DownBit, playerHeldInput(a5)
    bne.w  MineCartPlayer_EnterLowSlideDownTrackPhaseAt64
    bra.w  MineCartPlayer_EnterDownTrackAttackTransitionPhaseAt10_WithJumpSound
MineCartPlayer_DownTrackAttackPhaseAt0C_UpdateAttack:
    bset  #PlayerAttack_FacingAimBit, playerAttackFlags(a5)
    jsr  PlayerShot_UpdateAndSelectHitbox.l
    tst.w  playerAttackStep(a5)
    beq.w  MineCartPlayer_EnterDownTrackGroundedMotionPhaseAt14
    rts

/*
 * Pressed C launches perpendicular motion at -6.5 and pad-selected X,
 * requests AB, then enters travel without clearing those velocities.
 */
MineCartPlayer_EnterDownTrackTravelPhaseAt08_FromJumpInput:
    move.b  #Sfx_PlayerJump, d0
    jsr  SoundCommandQueue_Enqueue.l
    bsr.w  MineCartPlayer_SetHorizontalVelocityFromPad
    move.l  #-0x68000, recMotionY(a5)

/*
 * Enter detached down-track travel; retain incoming local/linked motion.
 */
MineCartPlayer_EnterDownTrackTravelPhaseAt08:
    ori.w  #(RecControl_ApplyMotionX|RecControl_ApplyMotionY), recRenderState(a5)
    move.b  #(1<<CollisionList0Bit), recCollisionMembership(a5)
    move.w  #MineCartPhase_DownTrackTravel, playerState(a5)
    andi.b  #MineCartTrackView_ClearMask, mineCartTrackMotionFlags(a5)
    ori.b  #MineCartTrackView_DownTrackTravel, mineCartTrackMotionFlags(a5)
    bclr  #VDP_TileVFlipHighByteBit, recTileAttributes(a5)
    rts

MineCartPlayer_DownTrackTravelPhaseAt08:
    bsr.w  MineCartPlayer_QueryBothAxisBoundaries
    cmpi.w  #0x20, d2
    beq.opt  MineCartPlayer_DownTrackTravelPhaseAt08_TransitionToGroundedControlPhaseAt04
    cmpi.w  #0x28, d2
    beq.opt  MineCartPlayer_DownTrackTravelPhaseAt08_TransitionToDownAndAlongTransitionPhaseAt1C
    cmpi.w  #0x10, d2
    beq.opt  MineCartPlayer_DownTrackTravelPhaseAt08_TransitionToBackTrackTransitionPhaseAt34
    cmpi.w  #0x14, d2
    bne.opt  MineCartPlayer_DownTrackTravelPhaseAt08_CheckDamageAndInput
    bsr.opt  MineCartPlayer_RequestSoundB1_DownTrackGroup
    bra.w  MineCartPlayer_EnterAlongUpTransitionPhaseAt4C
MineCartPlayer_DownTrackTravelPhaseAt08_TransitionToBackTrackTransitionPhaseAt34:
    bsr.opt  MineCartPlayer_RequestSoundB1_DownTrackGroup
    bra.w  MineCartPlayer_EnterBackTrackTransitionPhaseAt34
MineCartPlayer_DownTrackTravelPhaseAt08_TransitionToDownAndAlongTransitionPhaseAt1C:
    bsr.opt  MineCartPlayer_RequestSoundB1_DownTrackGroup
    bra.w  MineCartPlayer_EnterDownAndAlongTransitionPhaseAt1C
MineCartPlayer_DownTrackTravelPhaseAt08_TransitionToGroundedControlPhaseAt04:
    bsr.opt  MineCartPlayer_RequestSoundB1_DownTrackGroup
    bra.w  MineCartPlayer_EnterGroundedControlPhaseAt04

MineCartPlayer_RequestSoundB1_DownTrackGroup:
    move.b  #0xb1, d0
    jmp  SoundCommandQueue_Enqueue.l
MineCartPlayer_DownTrackTravelPhaseAt08_CheckDamageAndInput:
    bclr  #CollisionStatus_Damage0SubjectBit, recCollisionStatus(a5)
    bne.w  MineCartPlayer_EnterDownTrackDamageKnockbackPhaseAt84
    btst  #PadButton_CBit, playerPressedInput(a5)
    beq.opt  MineCartPlayer_DownTrackTravelPhaseAt08_CheckDamageAndInput.test_direction
    bsr.w  MineCartPlayer_QueryTrackLimitY0A0
    bne.w  MineCartPlayer_EnterDownAndAlongTravelPhaseAt20

MineCartPlayer_DownTrackTravelPhaseAt08_CheckDamageAndInput.test_direction:
    btst  #PadButton_BBit, playerHeldInput(a5)
    bne.opt  MineCartPlayer_EnterDownTrackAttackTransitionPhaseAt10
    rts

MineCartPlayer_EnterDownTrackAttackTransitionPhaseAt10_WithJumpSound:
    move.b  #Sfx_PlayerJump, d0
    jsr  SoundCommandQueue_Enqueue.l
    bsr.w  MineCartPlayer_SetHorizontalVelocityFromPad
    move.l  #-0x68000, recMotionY(a5)

MineCartPlayer_EnterDownTrackAttackTransitionPhaseAt10:
    ori.w  #(RecControl_ApplyMotionX|RecControl_ApplyMotionY), recRenderState(a5)
    bclr  #PlayerAttack_FacingAimBit, playerAttackFlags(a5)
    move.w  #MineCartPhase_DownTrackAttackTransition, playerState(a5)
    andi.b  #MineCartTrackView_ClearMask, mineCartTrackMotionFlags(a5)
    ori.b  #MineCartTrackView_DownTrackTravel, mineCartTrackMotionFlags(a5)
    bclr  #VDP_TileVFlipHighByteBit, recTileAttributes(a5)
    rts

MineCartPlayer_DownTrackAttackTransitionPhaseAt10:
    bsr.w  MineCartPlayer_QueryBothAxisBoundaries
    cmpi.w  #0x20, d2
    beq.w  MineCartPlayer_EnterDownTrackAttackPhaseAt0C
    cmpi.w  #0x28, d2
    beq.w  MineCartPlayer_EnterDownAndAlongAttackPhaseAt24
    cmpi.w  #0x10, d2
    beq.w  MineCartPlayer_EnterBackTrackAttackPhaseAt3C
    cmpi.w  #0x14, d2
    beq.w  MineCartPlayer_EnterAlongUpAttackPhaseAt54
    bclr  #CollisionStatus_Damage0SubjectBit, recCollisionStatus(a5)
    bne.w  MineCartPlayer_EnterDownTrackDamageKnockbackPhaseAt84
    btst  #PadButton_CBit, playerPressedInput(a5)
    beq.opt  MineCartPlayer_DownTrackAttackTransitionPhaseAt10_UpdateAttack
    bsr.w  MineCartPlayer_QueryTrackLimitY0A0
    bne.w  MineCartPlayer_EnterDownAndAlongAttackTransitionPhaseAt28
MineCartPlayer_DownTrackAttackTransitionPhaseAt10_UpdateAttack:
    jsr  PlayerShot_UpdateAndSelectHitbox.l
    tst.w  playerAttackStep(a5)
    beq.w  MineCartPlayer_EnterDownTrackTravelPhaseAt08
    rts

/* Down-track slide uses difficulty-scaled damage; the opposite slide's
 * otherwise parallel entry uses fixed damage 4. Both select pose 94 and
 * secondary attack bounds, set collision policy bit 5 and clear contact time. */
MineCartPlayer_EnterLowSlideDownTrackPhaseAt64:
    move.b  #0xa1, d0
    jsr  SoundCommandQueue_Enqueue.l
    clr.b  playerAttackFlags(a5)
    clr.w  playerAttackStep(a5)
    clr.l  recMotionY(a5)
    jsr  PlayerAnimation_SelectFromInput.l
    jsr  PlayerLowSlide_LaunchHorizontally.l
    ori.w  #(RecControl_ApplyMotionX|RecControl_ApplyMotionY), recRenderState(a5)
    move.b  #(1<<CollisionList0Bit|1<<CollisionList1Bit), recCollisionMembership(a5)
    bset  #CollisionPolicy_AttackTagBit, recCollisionPolicy(a5)
    move.l  #RecBounds(-8, 8, -8, 28), recSecondaryBoundsLocalTop(a5)
    jsr  PlayerAttack_SetDifficultyDamage.l
    move.w  #PlayerPose_CartLowSlide, playerRequestedPose(a5)
    move.w  #MineCartPhase_LowSlideDownTrack, playerState(a5)
    andi.b  #MineCartTrackView_ClearMask, mineCartTrackMotionFlags(a5)
    ori.b  #MineCartTrackView_DownTrackControl, mineCartTrackMotionFlags(a5)
    bclr  #VDP_TileVFlipHighByteBit, recTileAttributes(a5)
    clr.w  playerContactTimer(a5)
    rts

MineCartPlayer_LowSlideDownTrackPhaseAt64:
    bsr.w  MineCartPlayer_QueryHorizontalBoundary
    tst.w  d2
    beq.opt  MineCartPlayer_LowSlideDownTrackPhaseAt64.query_vertical
    cmpi.w  #0x10, d2
    beq.opt  MineCartPlayer_LowSlideDownTrackPhaseAt64.back_off_y_for_phase34
    cmpi.w  #0x14, d2
    beq.opt  MineCartPlayer_LowSlideDownTrackPhaseAt64.back_off_y_for_phase4c

MineCartPlayer_LowSlideDownTrackPhaseAt64.query_vertical:
    bsr.w  MineCartPlayer_QueryVerticalBoundary
    tst.w  d2
    beq.w  MineCartPlayer_EnterDownTrackTravelPhaseAt08
    cmpi.w  #0x28, d2
    beq.opt  MineCartPlayer_EnterDownAndAlongTransitionPhaseAt1C
    bra.opt  MineCartPlayer_LowSlideDownTrackPhaseAt64.test_contact

MineCartPlayer_LowSlideDownTrackPhaseAt64.back_off_y_for_phase34:
    subq.w  #0x1, recScreenY(a5)
    bra.w  MineCartPlayer_EnterBackTrackTransitionPhaseAt34

MineCartPlayer_LowSlideDownTrackPhaseAt64.back_off_y_for_phase4c:
    subq.w  #0x1, recScreenY(a5)
    bra.w  MineCartPlayer_EnterAlongUpTransitionPhaseAt4C

MineCartPlayer_LowSlideDownTrackPhaseAt64.test_contact:
    bclr  #CollisionStatus_Damage0SubjectBit, recCollisionStatus(a5)
    beq.opt  MineCartPlayer_LowSlideDownTrackPhaseAt64_UpdateContactTimer
    btst  #CollisionPolicy_ReceivedAttackTagBit, recCollisionPolicy(a5)
    beq.w  MineCartPlayer_EnterDownTrackDamageHaltPhaseAt74
    bra.w  MineCartPlayer_EnterDownTrackDamageKnockbackPhaseAt84
MineCartPlayer_LowSlideDownTrackPhaseAt64_UpdateContactTimer:
    tst.w  recMotionX(a5)
    beq.w  MineCartPlayer_EnterDownTrackGroundedMotionPhaseAt14
    jmp  PlayerGroundAttack_HandleContactTimer.l

/*
 * Reset local motion and linked Y for the opposite vertical group; set VFlip.
 */
MineCartPlayer_EnterDownAndAlongTransitionPhaseAt1C:
    move.w  #MineCartPhase_DownAndAlongTransition, playerState(a5)
    clr.l  recMotionX(a5)
    clr.l  recMotionY(a5)
    clr.l  playerLinkedMotionY(a5)
    ori.w  #(RecControl_ApplyMotionX|RecControl_ApplyMotionY), recRenderState(a5)
    move.b  #(1<<CollisionList0Bit), recCollisionMembership(a5)
    andi.b  #MineCartTrackView_ClearMask, mineCartTrackMotionFlags(a5)
    ori.b  #MineCartTrackView_DownAndAlongControl, mineCartTrackMotionFlags(a5)
    bset  #VDP_TileVFlipHighByteBit, recTileAttributes(a5)

MineCartPlayer_DownAndAlongTransitionPhaseAt1C:
    bsr.w  MineCartPlayer_QueryHorizontalBoundary
    tst.w  d2
    beq.opt  MineCartPlayer_DownAndAlongTransitionPhaseAt1C.query_vertical
    cmpi.w  #0x10, d2
    beq.opt  MineCartPlayer_DownAndAlongTransitionPhaseAt1C.advance_y_for_phase34
    cmpi.w  #0x14, d2
    beq.opt  MineCartPlayer_DownAndAlongTransitionPhaseAt1C.advance_y_for_phase4c

MineCartPlayer_DownAndAlongTransitionPhaseAt1C.query_vertical:
    bsr.w  MineCartPlayer_QueryVerticalBoundary
    tst.w  d2
    beq.w  MineCartPlayer_EnterDownAndAlongTravelPhaseAt20
    cmpi.w  #0x20, d2
    beq.w  MineCartPlayer_EnterGroundedControlPhaseAt04
    bra.opt  MineCartPlayer_DownAndAlongTransitionPhaseAt1C.test_contact

MineCartPlayer_DownAndAlongTransitionPhaseAt1C.advance_y_for_phase34:
    addq.w  #0x1, recScreenY(a5)
    bra.w  MineCartPlayer_EnterBackTrackTransitionPhaseAt34

MineCartPlayer_DownAndAlongTransitionPhaseAt1C.advance_y_for_phase4c:
    addq.w  #0x1, recScreenY(a5)
    bra.w  MineCartPlayer_EnterAlongUpTransitionPhaseAt4C

MineCartPlayer_DownAndAlongTransitionPhaseAt1C.test_contact:
    bclr  #CollisionStatus_Damage0SubjectBit, recCollisionStatus(a5)
    beq.opt  MineCartPlayer_DownAndAlongTransitionPhaseAt1C.test_input
    btst  #CollisionPolicy_ReceivedAttackTagBit, recCollisionPolicy(a5)
    beq.w  MineCartPlayer_EnterDownAndAlongDamageHaltPhaseAt78
    bra.w  MineCartPlayer_EnterDownAndAlongDamageKnockbackPhaseAt88

MineCartPlayer_DownAndAlongTransitionPhaseAt1C.test_input:
    btst  #PadButton_CBit, playerPressedInput(a5)
    bne.w  MineCartPlayer_EnterDownAndAlongTravelPhaseAt20_FromJump
    btst  #PadButton_UpBit, playerHeldInput(a5)
    bne.w  MineCartPlayer_EnterDownAndAlongGroundedMotionPhaseAt2C
    btst  #PadButton_BBit, playerHeldInput(a5)
    bne.opt  MineCartPlayer_EnterDownAndAlongAttackPhaseAt24
    rts

MineCartPlayer_EnterDownAndAlongAttackPhaseAt24:
    bclr  #PlayerAttack_FacingAimBit, playerAttackFlags(a5)
    clr.l  recMotionX(a5)
    clr.l  recMotionY(a5)
    clr.l  playerLinkedMotionY(a5)
    ori.w  #(RecControl_ApplyMotionX|RecControl_ApplyMotionY), recRenderState(a5)
    move.b  #(1<<CollisionList0Bit), recCollisionMembership(a5)
    move.w  #MineCartPhase_DownAndAlongAttack, playerState(a5)
    andi.b  #MineCartTrackView_ClearMask, mineCartTrackMotionFlags(a5)
    ori.b  #MineCartTrackView_DownAndAlongControl, mineCartTrackMotionFlags(a5)
    bset  #VDP_TileVFlipHighByteBit, recTileAttributes(a5)

MineCartPlayer_DownAndAlongAttackPhaseAt24:
    tst.w  playerShotVariant(a5)
    bne.opt  MineCartPlayer_DownAndAlongAttackPhaseAt24.query_horizontal
    bsr.w  MineCartPlayer_QueryHorizontalBoundary
    tst.w  d2
    beq.opt  MineCartPlayer_DownAndAlongAttackPhaseAt24.query_vertical
    cmpi.w  #0x10, d2
    beq.opt  MineCartPlayer_DownAndAlongAttackPhaseAt24.advance_y_for_phase3c
    cmpi.w  #0x14, d2
    beq.opt  MineCartPlayer_DownAndAlongAttackPhaseAt24.advance_y_for_phase54

MineCartPlayer_DownAndAlongAttackPhaseAt24.query_vertical:
    bsr.w  MineCartPlayer_QueryVerticalBoundary
    tst.w  d2
    beq.w  MineCartPlayer_EnterDownAndAlongAttackTransitionPhaseAt28
    cmpi.w  #0x20, d2
    beq.w  MineCartPlayer_EnterDownTrackAttackPhaseAt0C
    bra.opt  MineCartPlayer_DownAndAlongAttackPhaseAt24.test_contact

MineCartPlayer_DownAndAlongAttackPhaseAt24.advance_y_for_phase3c:
    addq.w  #0x1, recScreenY(a5)
    bra.w  MineCartPlayer_EnterBackTrackAttackPhaseAt3C

MineCartPlayer_DownAndAlongAttackPhaseAt24.advance_y_for_phase54:
    addq.w  #0x1, recScreenY(a5)
    bra.w  MineCartPlayer_EnterAlongUpAttackPhaseAt54

MineCartPlayer_DownAndAlongAttackPhaseAt24.test_contact:
    bclr  #CollisionStatus_Damage0SubjectBit, recCollisionStatus(a5)
    beq.opt  MineCartPlayer_DownAndAlongAttackPhaseAt24.test_input
    btst  #CollisionPolicy_ReceivedAttackTagBit, recCollisionPolicy(a5)
    beq.w  MineCartPlayer_EnterDownAndAlongDamageHaltPhaseAt78
    bra.w  MineCartPlayer_EnterDownAndAlongDamageKnockbackPhaseAt88

MineCartPlayer_DownAndAlongAttackPhaseAt24.test_input:
    btst  #PadButton_CBit, playerPressedInput(a5)
    bne.w  MineCartPlayer_EnterDownAndAlongAttackTransitionPhaseAt28_FromJump
    btst  #PadButton_UpBit, playerHeldInput(a5)
    bne.w  MineCartPlayer_EnterDownAndAlongMovingAttackPhaseAt30
    jsr  PlayerShot_UpdateAndSelectHitbox.l
    tst.w  playerAttackStep(a5)
    beq.w  MineCartPlayer_EnterDownAndAlongTransitionPhaseAt1C
    rts

MineCartPlayer_DownAndAlongAttackPhaseAt24.query_horizontal:
    bsr.w  MineCartPlayer_QueryHorizontalBoundary
    tst.w  d2
    beq.opt  MineCartPlayer_DownAndAlongAttackPhaseAt24.query_vertical2
    cmpi.w  #0x10, d2
    beq.opt  MineCartPlayer_DownAndAlongAttackPhaseAt24.advance_y_for_phase3c2
    cmpi.w  #0x14, d2
    beq.opt  MineCartPlayer_DownAndAlongAttackPhaseAt24.advance_y_for_phase542

MineCartPlayer_DownAndAlongAttackPhaseAt24.query_vertical2:
    bsr.w  MineCartPlayer_QueryVerticalBoundary
    tst.w  d2
    beq.w  MineCartPlayer_EnterDownAndAlongAttackTransitionPhaseAt28
    cmpi.w  #0x20, d2
    beq.w  MineCartPlayer_EnterDownTrackAttackPhaseAt0C
    bra.opt  MineCartPlayer_DownAndAlongAttackPhaseAt24.test_contact2

MineCartPlayer_DownAndAlongAttackPhaseAt24.advance_y_for_phase3c2:
    addq.w  #0x1, recScreenY(a5)
    bra.w  MineCartPlayer_EnterBackTrackAttackPhaseAt3C

MineCartPlayer_DownAndAlongAttackPhaseAt24.advance_y_for_phase542:
    addq.w  #0x1, recScreenY(a5)
    bra.w  MineCartPlayer_EnterAlongUpAttackPhaseAt54

MineCartPlayer_DownAndAlongAttackPhaseAt24.test_contact2:
    bclr  #CollisionStatus_Damage0SubjectBit, recCollisionStatus(a5)
    beq.opt  MineCartPlayer_DownAndAlongAttackPhaseAt24.test_input2
    btst  #CollisionPolicy_ReceivedAttackTagBit, recCollisionPolicy(a5)
    beq.w  MineCartPlayer_EnterDownAndAlongDamageHaltPhaseAt78
    bra.w  MineCartPlayer_EnterDownAndAlongDamageKnockbackPhaseAt88

MineCartPlayer_DownAndAlongAttackPhaseAt24.test_input2:
    btst  #PadButton_CBit, playerPressedInput(a5)
    bne.w  MineCartPlayer_EnterDownAndAlongAttackTransitionPhaseAt28_FromJump
    jsr  PlayerShot_UpdateAndSelectHitbox.l
    tst.w  playerAttackStep(a5)
    beq.w  MineCartPlayer_EnterDownAndAlongTransitionPhaseAt1C
    rts

MineCartPlayer_EnterDownAndAlongGroundedMotionPhaseAt2C:
    clr.l  recMotionX(a5)
    clr.l  recMotionY(a5)
    clr.l  playerLinkedMotionY(a5)
    ori.w  #(RecControl_ApplyMotionX|RecControl_ApplyMotionY), recRenderState(a5)
    move.b  #(1<<CollisionList0Bit), recCollisionMembership(a5)
    move.w  #MineCartPhase_DownAndAlongGroundedMotion, playerState(a5)
    andi.b  #MineCartTrackView_ClearMask, mineCartTrackMotionFlags(a5)
    ori.b  #MineCartTrackView_DownAndAlongControl, mineCartTrackMotionFlags(a5)
    bset  #VDP_TileVFlipHighByteBit, recTileAttributes(a5)

MineCartPlayer_DownAndAlongGroundedMotionPhaseAt2C:
    bsr.w  MineCartPlayer_QueryHorizontalBoundary
    tst.w  d2
    beq.opt  MineCartPlayer_DownAndAlongGroundedMotionPhaseAt2C.query_vertical
    cmpi.w  #0x10, d2
    beq.opt  MineCartPlayer_DownAndAlongGroundedMotionPhaseAt2C.advance_y_for_phase34
    cmpi.w  #0x14, d2
    beq.opt  MineCartPlayer_DownAndAlongGroundedMotionPhaseAt2C.advance_y_for_phase4c

MineCartPlayer_DownAndAlongGroundedMotionPhaseAt2C.query_vertical:
    bsr.w  MineCartPlayer_QueryVerticalBoundary
    tst.w  d2
    beq.w  MineCartPlayer_EnterDownAndAlongTravelPhaseAt20
    cmpi.w  #0x20, d2
    beq.w  MineCartPlayer_EnterGroundedControlPhaseAt04
    bra.opt  MineCartPlayer_DownAndAlongGroundedMotionPhaseAt2C.test_contact

MineCartPlayer_DownAndAlongGroundedMotionPhaseAt2C.advance_y_for_phase34:
    addq.w  #0x1, recScreenY(a5)
    bra.w  MineCartPlayer_EnterBackTrackTransitionPhaseAt34

MineCartPlayer_DownAndAlongGroundedMotionPhaseAt2C.advance_y_for_phase4c:
    addq.w  #0x1, recScreenY(a5)
    bra.w  MineCartPlayer_EnterAlongUpTransitionPhaseAt4C

MineCartPlayer_DownAndAlongGroundedMotionPhaseAt2C.test_contact:
    bclr  #CollisionStatus_Damage0SubjectBit, recCollisionStatus(a5)
    beq.opt  MineCartPlayer_DownAndAlongGroundedMotionPhaseAt2C.test_direction
    btst  #CollisionPolicy_ReceivedAttackTagBit, recCollisionPolicy(a5)
    beq.w  MineCartPlayer_EnterDownAndAlongDamageHaltPhaseAt78
    bra.w  MineCartPlayer_EnterDownAndAlongDamageKnockbackPhaseAt88

MineCartPlayer_DownAndAlongGroundedMotionPhaseAt2C.test_direction:
    btst  #PadButton_UpBit, playerHeldInput(a5)
    beq.w  MineCartPlayer_EnterDownAndAlongTransitionPhaseAt1C
    btst  #PadButton_CBit, playerPressedInput(a5)
    bne.w  MineCartPlayer_EnterLowSlideDownAndAlongPhaseAt68
    btst  #PadButton_BBit, playerHeldInput(a5)
    bne.opt  MineCartPlayer_EnterDownAndAlongMovingAttackPhaseAt30
    rts

MineCartPlayer_EnterDownAndAlongMovingAttackPhaseAt30:
    clr.l  recMotionX(a5)
    clr.l  recMotionY(a5)
    clr.l  playerLinkedMotionY(a5)
    ori.w  #(RecControl_ApplyMotionX|RecControl_ApplyMotionY), recRenderState(a5)
    move.b  #(1<<CollisionList0Bit), recCollisionMembership(a5)
    move.w  #MineCartPhase_DownAndAlongMovingAttack, playerState(a5)
    andi.b  #MineCartTrackView_ClearMask, mineCartTrackMotionFlags(a5)
    ori.b  #MineCartTrackView_DownAndAlongControl, mineCartTrackMotionFlags(a5)
    bset  #VDP_TileVFlipHighByteBit, recTileAttributes(a5)

MineCartPlayer_DownAndAlongMovingAttackPhaseAt30:
    tst.w  playerShotVariant(a5)
    bne.w  MineCartPlayer_DownAndAlongMovingAttackPhaseAt30.query_horizontal
    bsr.w  MineCartPlayer_QueryHorizontalBoundary
    tst.w  d2
    beq.opt  MineCartPlayer_DownAndAlongMovingAttackPhaseAt30.query_vertical
    cmpi.w  #0x10, d2
    beq.opt  MineCartPlayer_DownAndAlongMovingAttackPhaseAt30.advance_y_for_phase3c
    cmpi.w  #0x14, d2
    beq.opt  MineCartPlayer_DownAndAlongMovingAttackPhaseAt30.advance_y_for_phase54

MineCartPlayer_DownAndAlongMovingAttackPhaseAt30.query_vertical:
    bsr.w  MineCartPlayer_QueryVerticalBoundary
    tst.w  d2
    beq.w  MineCartPlayer_EnterDownAndAlongAttackTransitionPhaseAt28
    cmpi.w  #0x20, d2
    beq.w  MineCartPlayer_EnterDownTrackAttackPhaseAt0C
    bra.opt  MineCartPlayer_DownAndAlongMovingAttackPhaseAt30.test_contact

MineCartPlayer_DownAndAlongMovingAttackPhaseAt30.advance_y_for_phase3c:
    addq.w  #0x1, recScreenY(a5)
    bra.w  MineCartPlayer_EnterBackTrackAttackPhaseAt3C

MineCartPlayer_DownAndAlongMovingAttackPhaseAt30.advance_y_for_phase54:
    addq.w  #0x1, recScreenY(a5)
    bra.w  MineCartPlayer_EnterAlongUpAttackPhaseAt54

MineCartPlayer_DownAndAlongMovingAttackPhaseAt30.test_contact:
    bclr  #CollisionStatus_Damage0SubjectBit, recCollisionStatus(a5)
    beq.opt  MineCartPlayer_DownAndAlongMovingAttackPhaseAt30.test_input
    btst  #CollisionPolicy_ReceivedAttackTagBit, recCollisionPolicy(a5)
    beq.w  MineCartPlayer_EnterDownAndAlongDamageHaltPhaseAt78
    bra.w  MineCartPlayer_EnterDownAndAlongDamageKnockbackPhaseAt88

MineCartPlayer_DownAndAlongMovingAttackPhaseAt30.test_input:
    btst  #PadButton_CBit, playerPressedInput(a5)
    beq.opt  MineCartPlayer_DownAndAlongMovingAttackPhaseAt30.test_direction
    btst  #PadButton_UpBit, playerHeldInput(a5)
    bne.w  MineCartPlayer_EnterLowSlideDownAndAlongPhaseAt68
    bra.w  MineCartPlayer_EnterDownAndAlongAttackTransitionPhaseAt28_FromJump

MineCartPlayer_DownAndAlongMovingAttackPhaseAt30.test_direction:
    btst  #PadButton_UpBit, playerHeldInput(a5)
    beq.w  MineCartPlayer_EnterDownAndAlongAttackPhaseAt24
    bset  #PlayerAttack_FacingAimBit, playerAttackFlags(a5)
    jsr  PlayerShot_UpdateAndSelectHitbox.l
    tst.w  playerAttackStep(a5)
    beq.w  MineCartPlayer_EnterDownAndAlongGroundedMotionPhaseAt2C
    rts

MineCartPlayer_DownAndAlongMovingAttackPhaseAt30.query_horizontal:
    bsr.w  MineCartPlayer_QueryHorizontalBoundary
    tst.w  d2
    beq.opt  MineCartPlayer_DownAndAlongMovingAttackPhaseAt30.query_vertical2
    cmpi.w  #0x10, d2
    beq.opt  MineCartPlayer_DownAndAlongMovingAttackPhaseAt30.advance_y_for_phase3c2
    cmpi.w  #0x14, d2
    beq.opt  MineCartPlayer_DownAndAlongMovingAttackPhaseAt30.advance_y_for_phase542

MineCartPlayer_DownAndAlongMovingAttackPhaseAt30.query_vertical2:
    bsr.w  MineCartPlayer_QueryVerticalBoundary
    tst.w  d2
    beq.w  MineCartPlayer_EnterDownAndAlongAttackTransitionPhaseAt28
    cmpi.w  #0x20, d2
    beq.w  MineCartPlayer_EnterDownTrackAttackPhaseAt0C
    bra.opt  MineCartPlayer_DownAndAlongMovingAttackPhaseAt30.test_contact2

MineCartPlayer_DownAndAlongMovingAttackPhaseAt30.advance_y_for_phase3c2:
    addq.w  #0x1, recScreenY(a5)
    bra.w  MineCartPlayer_EnterBackTrackAttackPhaseAt3C

MineCartPlayer_DownAndAlongMovingAttackPhaseAt30.advance_y_for_phase542:
    addq.w  #0x1, recScreenY(a5)
    bra.w  MineCartPlayer_EnterAlongUpAttackPhaseAt54

MineCartPlayer_DownAndAlongMovingAttackPhaseAt30.test_contact2:
    bclr  #CollisionStatus_Damage0SubjectBit, recCollisionStatus(a5)
    beq.opt  MineCartPlayer_DownAndAlongMovingAttackPhaseAt30.test_input2
    btst  #CollisionPolicy_ReceivedAttackTagBit, recCollisionPolicy(a5)
    beq.w  MineCartPlayer_EnterDownAndAlongDamageHaltPhaseAt78
    bra.w  MineCartPlayer_EnterDownAndAlongDamageKnockbackPhaseAt88

MineCartPlayer_DownAndAlongMovingAttackPhaseAt30.test_input2:
    btst  #PadButton_CBit, playerPressedInput(a5)
    beq.opt  MineCartPlayer_DownAndAlongGroundedMotionPhaseAt2C_UpdateAttack
    btst  #PadButton_UpBit, playerHeldInput(a5)
    bne.w  MineCartPlayer_EnterLowSlideDownAndAlongPhaseAt68
    bra.w  MineCartPlayer_EnterDownAndAlongAttackTransitionPhaseAt28_FromJump
MineCartPlayer_DownAndAlongGroundedMotionPhaseAt2C_UpdateAttack:
    bset  #PlayerAttack_FacingAimBit, playerAttackFlags(a5)
    jsr  PlayerShot_UpdateAndSelectHitbox.l
    tst.w  playerAttackStep(a5)
    beq.w  MineCartPlayer_EnterDownAndAlongGroundedMotionPhaseAt2C
    rts
MineCartPlayer_EnterDownAndAlongTravelPhaseAt20_FromJump:
    move.b  #Sfx_PlayerJump, d0
    jsr  SoundCommandQueue_Enqueue.l
    bsr.w  MineCartPlayer_SetHorizontalVelocityFromPad
    move.l  #0x68000, recMotionY(a5)

MineCartPlayer_EnterDownAndAlongTravelPhaseAt20:
    ori.w  #(RecControl_ApplyMotionX|RecControl_ApplyMotionY), recRenderState(a5)
    move.b  #(1<<CollisionList0Bit), recCollisionMembership(a5)
    move.w  #MineCartPhase_DownAndAlongTravel, playerState(a5)
    andi.b  #MineCartTrackView_ClearMask, mineCartTrackMotionFlags(a5)
    ori.b  #MineCartTrackView_DownAndAlongTravel, mineCartTrackMotionFlags(a5)
    bset  #VDP_TileVFlipHighByteBit, recTileAttributes(a5)
    rts

MineCartPlayer_DownAndAlongTravelPhaseAt20:
    bsr.w  MineCartPlayer_QueryBothAxisBoundaries
    cmpi.w  #0x20, d2
    beq.opt  MineCartPlayer_DownAndAlongTravelPhaseAt20_TransitionToGroundedControlPhaseAt04
    cmpi.w  #0x28, d2
    beq.opt  MineCartPlayer_DownAndAlongTravelPhaseAt20_TransitionToDownAndAlongTransitionPhaseAt1C
    cmpi.w  #0x10, d2
    beq.opt  MineCartPlayer_DownAndAlongTravelPhaseAt20_TransitionToBackTrackTransitionPhaseAt34
    cmpi.w  #0x14, d2
    bne.opt  MineCartPlayer_DownAndAlongTravelPhaseAt20_CheckDamageAndInput
    bsr.opt  MineCartPlayer_RequestSoundB1_DownAndAlongGroup
    bra.w  MineCartPlayer_EnterAlongUpTransitionPhaseAt4C
MineCartPlayer_DownAndAlongTravelPhaseAt20_TransitionToBackTrackTransitionPhaseAt34:
    bsr.opt  MineCartPlayer_RequestSoundB1_DownAndAlongGroup
    bra.w  MineCartPlayer_EnterBackTrackTransitionPhaseAt34
MineCartPlayer_DownAndAlongTravelPhaseAt20_TransitionToDownAndAlongTransitionPhaseAt1C:
    bsr.opt  MineCartPlayer_RequestSoundB1_DownAndAlongGroup
    bra.w  MineCartPlayer_EnterDownAndAlongTransitionPhaseAt1C
MineCartPlayer_DownAndAlongTravelPhaseAt20_TransitionToGroundedControlPhaseAt04:
    bsr.opt  MineCartPlayer_RequestSoundB1_DownAndAlongGroup
    bra.w  MineCartPlayer_EnterGroundedControlPhaseAt04

MineCartPlayer_RequestSoundB1_DownAndAlongGroup:
    move.b  #0xb1, d0
    jmp  SoundCommandQueue_Enqueue.l
MineCartPlayer_DownAndAlongTravelPhaseAt20_CheckDamageAndInput:
    bclr  #CollisionStatus_Damage0SubjectBit, recCollisionStatus(a5)
    bne.w  MineCartPlayer_EnterDownAndAlongDamageKnockbackPhaseAt88
    btst  #PadButton_CBit, playerPressedInput(a5)
    beq.opt  MineCartPlayer_DownAndAlongTravelPhaseAt20_CheckDamageAndInput.test_direction
    bsr.w  MineCartPlayer_QueryTrackLimitY160
    bne.w  MineCartPlayer_EnterDownTrackTravelPhaseAt08

MineCartPlayer_DownAndAlongTravelPhaseAt20_CheckDamageAndInput.test_direction:
    btst  #PadButton_BBit, playerHeldInput(a5)
    bne.opt  MineCartPlayer_EnterDownAndAlongAttackTransitionPhaseAt28
    rts

MineCartPlayer_EnterDownAndAlongAttackTransitionPhaseAt28_FromJump:
    bsr.w  MineCartPlayer_SetHorizontalVelocityFromPad
    move.l  #0x68000, recMotionY(a5)
    move.b  #(1<<CollisionList0Bit), recCollisionMembership(a5)

MineCartPlayer_EnterDownAndAlongAttackTransitionPhaseAt28:
    ori.w  #(RecControl_ApplyMotionX|RecControl_ApplyMotionY), recRenderState(a5)
    bclr  #PlayerAttack_FacingAimBit, playerAttackFlags(a5)
    move.w  #MineCartPhase_DownAndAlongAttackTransition, playerState(a5)
    andi.b  #MineCartTrackView_ClearMask, mineCartTrackMotionFlags(a5)
    ori.b  #MineCartTrackView_DownAndAlongTravel, mineCartTrackMotionFlags(a5)
    bset  #VDP_TileVFlipHighByteBit, recTileAttributes(a5)
    rts

MineCartPlayer_DownAndAlongAttackTransitionPhaseAt28:
    bsr.w  MineCartPlayer_QueryBothAxisBoundaries
    cmpi.w  #0x20, d2
    beq.w  MineCartPlayer_EnterDownTrackAttackPhaseAt0C
    cmpi.w  #0x28, d2
    beq.w  MineCartPlayer_EnterDownAndAlongAttackPhaseAt24
    cmpi.w  #0x10, d2
    beq.w  MineCartPlayer_EnterBackTrackAttackPhaseAt3C
    cmpi.w  #0x14, d2
    beq.w  MineCartPlayer_EnterAlongUpAttackPhaseAt54
    bclr  #CollisionStatus_Damage0SubjectBit, recCollisionStatus(a5)
    bne.w  MineCartPlayer_EnterDownAndAlongDamageKnockbackPhaseAt88
    btst  #PadButton_CBit, playerPressedInput(a5)
    beq.opt  MineCartPlayer_DownAndAlongAttackTransitionPhaseAt28_UpdateAttack
    bsr.w  MineCartPlayer_QueryTrackLimitY160
    bne.w  MineCartPlayer_EnterDownTrackAttackTransitionPhaseAt10
MineCartPlayer_DownAndAlongAttackTransitionPhaseAt28_UpdateAttack:
    jsr  PlayerShot_UpdateAndSelectHitbox.l
    tst.w  playerAttackStep(a5)
    beq.w  MineCartPlayer_EnterDownAndAlongTravelPhaseAt20
    rts

MineCartPlayer_EnterLowSlideDownAndAlongPhaseAt68:
    move.b  #0xa1, d0
    jsr  SoundCommandQueue_Enqueue.l
    clr.b  playerAttackFlags(a5)
    clr.w  playerAttackStep(a5)
    clr.l  recMotionY(a5)
    jsr  PlayerAnimation_SelectFromInput.l
    jsr  PlayerLowSlide_LaunchHorizontally.l
    ori.w  #(RecControl_ApplyMotionX|RecControl_ApplyMotionY), recRenderState(a5)
    move.b  #(1<<CollisionList0Bit|1<<CollisionList1Bit), recCollisionMembership(a5)
    bset  #CollisionPolicy_AttackTagBit, recCollisionPolicy(a5)
    move.l  #RecBounds(-8, 8, -8, 28), recSecondaryBoundsLocalTop(a5)
    move.w  #0x4, recDamage(a5)
    move.w  #PlayerPose_CartLowSlide, playerRequestedPose(a5)
    move.w  #MineCartPhase_LowSlideDownAndAlong, playerState(a5)
    andi.b  #MineCartTrackView_ClearMask, mineCartTrackMotionFlags(a5)
    ori.b  #MineCartTrackView_DownAndAlongControl, mineCartTrackMotionFlags(a5)
    bset  #VDP_TileVFlipHighByteBit, recTileAttributes(a5)
    clr.w  playerContactTimer(a5)
    rts

MineCartPlayer_LowSlideDownAndAlongPhaseAt68:
    bsr.w  MineCartPlayer_QueryHorizontalBoundary
    tst.w  d2
    beq.opt  MineCartPlayer_LowSlideDownAndAlongPhaseAt68.query_vertical
    cmpi.w  #0x10, d2
    beq.opt  MineCartPlayer_LowSlideDownAndAlongPhaseAt68.advance_y_for_phase34
    cmpi.w  #0x14, d2
    beq.opt  MineCartPlayer_LowSlideDownAndAlongPhaseAt68.advance_y_for_phase4c

MineCartPlayer_LowSlideDownAndAlongPhaseAt68.query_vertical:
    bsr.w  MineCartPlayer_QueryVerticalBoundary
    tst.w  d2
    beq.w  MineCartPlayer_EnterDownAndAlongTravelPhaseAt20
    cmpi.w  #0x20, d2
    beq.w  MineCartPlayer_EnterGroundedControlPhaseAt04
    bra.opt  MineCartPlayer_LowSlideDownAndAlongPhaseAt68.test_contact

MineCartPlayer_LowSlideDownAndAlongPhaseAt68.advance_y_for_phase34:
    addq.w  #0x1, recScreenY(a5)
    bra.opt  MineCartPlayer_EnterBackTrackTransitionPhaseAt34

MineCartPlayer_LowSlideDownAndAlongPhaseAt68.advance_y_for_phase4c:
    addq.w  #0x1, recScreenY(a5)
    bra.w  MineCartPlayer_EnterAlongUpTransitionPhaseAt4C

MineCartPlayer_LowSlideDownAndAlongPhaseAt68.test_contact:
    bclr  #CollisionStatus_Damage0SubjectBit, recCollisionStatus(a5)
    beq.opt  MineCartPlayer_LowSlideDownAndAlongPhaseAt68_UpdateContactTimer
    btst  #CollisionPolicy_ReceivedAttackTagBit, recCollisionPolicy(a5)
    beq.w  MineCartPlayer_EnterDownAndAlongDamageHaltPhaseAt78
    bra.w  MineCartPlayer_EnterDownAndAlongDamageKnockbackPhaseAt88
MineCartPlayer_LowSlideDownAndAlongPhaseAt68_UpdateContactTimer:
    tst.w  recMotionX(a5)
    beq.w  MineCartPlayer_EnterDownAndAlongGroundedMotionPhaseAt2C
    jmp  PlayerGroundAttack_HandleContactTimer.l

/*
 * Reset local motion and linked X for the negative-X group; retain linked Y.
 */
MineCartPlayer_EnterBackTrackTransitionPhaseAt34:
    clr.l  recMotionX(a5)
    clr.l  recMotionY(a5)
    clr.l  playerLinkedMotionX(a5)
    ori.w  #(RecControl_ApplyMotionX|RecControl_ApplyMotionY), recRenderState(a5)
    move.b  #(1<<CollisionList0Bit), recCollisionMembership(a5)
    move.w  #MineCartPhase_BackTrackTransition, playerState(a5)
    andi.b  #MineCartTrackView_ClearMask, mineCartTrackMotionFlags(a5)
    ori.b  #MineCartTrackView_BackTrackControl, mineCartTrackMotionFlags(a5)
    bclr  #VDP_TileVFlipHighByteBit, recTileAttributes(a5)

MineCartPlayer_BackTrackTransitionPhaseAt34:
    bsr.w  MineCartPlayer_QueryVerticalBoundary
    tst.w  d2
    beq.opt  MineCartPlayer_BackTrackTransitionPhaseAt34.query_horizontal
    cmpi.w  #0x20, d2
    beq.opt  MineCartPlayer_BackTrackTransitionPhaseAt34.back_off_x_for_phase04
    cmpi.w  #0x28, d2
    beq.opt  MineCartPlayer_BackTrackTransitionPhaseAt34.back_off_x_for_phase1c

MineCartPlayer_BackTrackTransitionPhaseAt34.query_horizontal:
    bsr.w  MineCartPlayer_QueryHorizontalBoundary
    tst.w  d2
    beq.w  MineCartPlayer_EnterBackTrackTravelPhaseAt38
    cmpi.w  #0x14, d2
    beq.w  MineCartPlayer_EnterAlongUpTransitionPhaseAt4C
    bra.opt  MineCartPlayer_BackTrackTransitionPhaseAt34.test_contact

MineCartPlayer_BackTrackTransitionPhaseAt34.back_off_x_for_phase04:
    subq.w  #0x1, recScreenX(a5)
    bra.w  MineCartPlayer_EnterGroundedControlPhaseAt04

MineCartPlayer_BackTrackTransitionPhaseAt34.back_off_x_for_phase1c:
    subq.w  #0x1, recScreenX(a5)
    bra.w  MineCartPlayer_EnterDownAndAlongTransitionPhaseAt1C

MineCartPlayer_BackTrackTransitionPhaseAt34.test_contact:
    bclr  #CollisionStatus_Damage0SubjectBit, recCollisionStatus(a5)
    beq.opt  MineCartPlayer_BackTrackTransitionPhaseAt34.test_input
    btst  #CollisionPolicy_ReceivedAttackTagBit, recCollisionPolicy(a5)
    beq.w  MineCartPlayer_EnterBackTrackDamageHaltPhaseAt7C
    bra.w  MineCartPlayer_EnterBackTrackDamageKnockbackPhaseAt8C

MineCartPlayer_BackTrackTransitionPhaseAt34.test_input:
    btst  #PadButton_CBit, playerPressedInput(a5)
    bne.w  MineCartPlayer_EnterBackTrackTravelPhaseAt38_FromJump
    btst  #PadButton_BBit, playerHeldInput(a5)
    bne.opt  MineCartPlayer_EnterBackTrackAttackPhaseAt3C
    rts

MineCartPlayer_EnterBackTrackAttackPhaseAt3C:
    bclr  #PlayerAttack_FacingAimBit, playerAttackFlags(a5)
    clr.l  recMotionX(a5)
    clr.l  recMotionY(a5)
    clr.l  playerLinkedMotionX(a5)
    ori.w  #(RecControl_ApplyMotionX|RecControl_ApplyMotionY), recRenderState(a5)
    move.b  #(1<<CollisionList0Bit), recCollisionMembership(a5)
    move.w  #MineCartPhase_BackTrackAttack, playerState(a5)
    andi.b  #MineCartTrackView_ClearMask, mineCartTrackMotionFlags(a5)
    ori.b  #MineCartTrackView_BackTrackControl, mineCartTrackMotionFlags(a5)
    bclr  #VDP_TileVFlipHighByteBit, recTileAttributes(a5)

MineCartPlayer_BackTrackAttackPhaseAt3C:
    bsr.w  MineCartPlayer_QueryVerticalBoundary
    tst.w  d2
    beq.opt  MineCartPlayer_BackTrackAttackPhaseAt3C.query_horizontal
    cmpi.w  #0x20, d2
    beq.opt  MineCartPlayer_BackTrackAttackPhaseAt3C.back_off_x_for_phase0cfrominput
    cmpi.w  #0x28, d2
    beq.opt  MineCartPlayer_BackTrackAttackPhaseAt3C.back_off_x_for_phase24

MineCartPlayer_BackTrackAttackPhaseAt3C.query_horizontal:
    bsr.w  MineCartPlayer_QueryHorizontalBoundary
    tst.w  d2
    beq.w  MineCartPlayer_EnterBackTrackAttackTransitionPhaseAt40
    cmpi.w  #0x14, d2
    beq.w  MineCartPlayer_EnterAlongUpAttackPhaseAt54
    bra.opt  MineCartPlayer_BackTrackAttackPhaseAt3C.test_contact

MineCartPlayer_BackTrackAttackPhaseAt3C.back_off_x_for_phase0cfrominput:
    subq.w  #0x1, recScreenX(a5)
    bra.w  MineCartPlayer_EnterDownTrackAttackPhaseAt0C

MineCartPlayer_BackTrackAttackPhaseAt3C.back_off_x_for_phase24:
    subq.w  #0x1, recScreenX(a5)
    bra.w  MineCartPlayer_EnterDownAndAlongAttackPhaseAt24

MineCartPlayer_BackTrackAttackPhaseAt3C.test_contact:
    bclr  #CollisionStatus_Damage0SubjectBit, recCollisionStatus(a5)
    beq.opt  MineCartPlayer_BackTrackAttackPhaseAt3C.test_input
    btst  #CollisionPolicy_ReceivedAttackTagBit, recCollisionPolicy(a5)
    beq.w  MineCartPlayer_EnterBackTrackDamageHaltPhaseAt7C
    bra.w  MineCartPlayer_EnterBackTrackDamageKnockbackPhaseAt8C

MineCartPlayer_BackTrackAttackPhaseAt3C.test_input:
    btst  #PadButton_CBit, playerPressedInput(a5)
    bne.w  MineCartPlayer_EnterBackTrackAttackTransitionPhaseAt40_FromJump
    jsr  PlayerShot_UpdateAndSelectHitbox.l
    tst.w  playerAttackStep(a5)
    beq.w  MineCartPlayer_EnterBackTrackTransitionPhaseAt34
    rts
/* This grounded/moving-fire pair has no incoming edge from the initial
 * control route in this owner. Its machine contract remains available; an
 * external phase producer has not been established. */
MineCartPlayer_EnterBackTrackGroundedMotionPhaseAt44:
    clr.l  recMotionX(a5)
    clr.l  recMotionY(a5)
    clr.l  playerLinkedMotionX(a5)
    ori.w  #(RecControl_ApplyMotionX|RecControl_ApplyMotionY), recRenderState(a5)
    move.b  #(1<<CollisionList0Bit), recCollisionMembership(a5)
    move.w  #MineCartPhase_BackTrackGroundedMotion, playerState(a5)
    andi.b  #MineCartTrackView_ClearMask, mineCartTrackMotionFlags(a5)
    ori.b  #MineCartTrackView_BackTrackControl, mineCartTrackMotionFlags(a5)
    bclr  #VDP_TileVFlipHighByteBit, recTileAttributes(a5)

MineCartPlayer_BackTrackGroundedMotionPhaseAt44:
    bsr.w  MineCartPlayer_QueryVerticalBoundary
    tst.w  d2
    beq.opt  MineCartPlayer_BackTrackGroundedMotionPhaseAt44.query_horizontal
    cmpi.w  #0x20, d2
    beq.opt  MineCartPlayer_BackTrackGroundedMotionPhaseAt44.back_off_x_for_phase04
    cmpi.w  #0x28, d2
    beq.opt  MineCartPlayer_BackTrackGroundedMotionPhaseAt44.back_off_x_for_phase1c

MineCartPlayer_BackTrackGroundedMotionPhaseAt44.query_horizontal:
    bsr.w  MineCartPlayer_QueryHorizontalBoundary
    tst.w  d2
    beq.w  MineCartPlayer_EnterBackTrackTravelPhaseAt38
    cmpi.w  #0x14, d2
    beq.w  MineCartPlayer_EnterAlongUpTransitionPhaseAt4C
    bra.opt  MineCartPlayer_BackTrackGroundedMotionPhaseAt44.test_contact

MineCartPlayer_BackTrackGroundedMotionPhaseAt44.back_off_x_for_phase04:
    subq.w  #0x1, recScreenX(a5)
    bra.w  MineCartPlayer_EnterGroundedControlPhaseAt04

MineCartPlayer_BackTrackGroundedMotionPhaseAt44.back_off_x_for_phase1c:
    subq.w  #0x1, recScreenX(a5)
    bra.w  MineCartPlayer_EnterDownAndAlongTransitionPhaseAt1C

MineCartPlayer_BackTrackGroundedMotionPhaseAt44.test_contact:
    bclr  #CollisionStatus_Damage0SubjectBit, recCollisionStatus(a5)
    beq.opt  MineCartPlayer_BackTrackGroundedMotionPhaseAt44.test_direction
    btst  #CollisionPolicy_ReceivedAttackTagBit, recCollisionPolicy(a5)
    beq.w  MineCartPlayer_EnterBackTrackDamageHaltPhaseAt7C
    bra.w  MineCartPlayer_EnterBackTrackDamageKnockbackPhaseAt8C

MineCartPlayer_BackTrackGroundedMotionPhaseAt44.test_direction:
    btst  #PadButton_RightBit, playerHeldInput(a5)
    beq.w  MineCartPlayer_EnterBackTrackTransitionPhaseAt34
    btst  #PadButton_CBit, playerPressedInput(a5)
    bne.w  MineCartPlayer_EnterBackTrackTravelPhaseAt38_FromJump
    btst  #PadButton_BBit, playerHeldInput(a5)
    bne.opt  MineCartPlayer_EnterBackTrackMovingAttackPhaseAt48
    rts
MineCartPlayer_EnterBackTrackMovingAttackPhaseAt48:
    clr.l  recMotionX(a5)
    clr.l  recMotionY(a5)
    clr.l  playerLinkedMotionX(a5)
    ori.w  #(RecControl_ApplyMotionX|RecControl_ApplyMotionY), recRenderState(a5)
    move.b  #(1<<CollisionList0Bit), recCollisionMembership(a5)
    bsr.w  MineCartPlayer_SelectBackTrackMovingAttackPose
    move.w  #MineCartPhase_BackTrackMovingAttack, playerState(a5)
    andi.b  #MineCartTrackView_ClearMask, mineCartTrackMotionFlags(a5)
    ori.b  #MineCartTrackView_BackTrackControl, mineCartTrackMotionFlags(a5)
    bclr  #VDP_TileVFlipHighByteBit, recTileAttributes(a5)

MineCartPlayer_BackTrackMovingAttackPhaseAt48:
    bsr.w  MineCartPlayer_QueryVerticalBoundary
    tst.w  d2
    beq.opt  MineCartPlayer_BackTrackMovingAttackPhaseAt48.query_horizontal
    cmpi.w  #0x20, d2
    beq.opt  MineCartPlayer_BackTrackMovingAttackPhaseAt48.back_off_x_for_phase0cfrominput
    cmpi.w  #0x28, d2
    beq.opt  MineCartPlayer_BackTrackMovingAttackPhaseAt48.back_off_x_for_phase24

MineCartPlayer_BackTrackMovingAttackPhaseAt48.query_horizontal:
    bsr.w  MineCartPlayer_QueryHorizontalBoundary
    tst.w  d2
    beq.w  MineCartPlayer_EnterBackTrackAttackTransitionPhaseAt40
    cmpi.w  #0x14, d2
    beq.w  MineCartPlayer_EnterAlongUpAttackPhaseAt54
    bra.opt  MineCartPlayer_BackTrackMovingAttackPhaseAt48.test_contact

MineCartPlayer_BackTrackMovingAttackPhaseAt48.back_off_x_for_phase0cfrominput:
    subq.w  #0x1, recScreenX(a5)
    bra.w  MineCartPlayer_EnterDownTrackAttackPhaseAt0C

MineCartPlayer_BackTrackMovingAttackPhaseAt48.back_off_x_for_phase24:
    subq.w  #0x1, recScreenX(a5)
    bra.w  MineCartPlayer_EnterDownAndAlongAttackPhaseAt24

MineCartPlayer_BackTrackMovingAttackPhaseAt48.test_contact:
    bclr  #CollisionStatus_Damage0SubjectBit, recCollisionStatus(a5)
    beq.opt  MineCartPlayer_BackTrackMovingAttackPhaseAt48.test_input
    btst  #CollisionPolicy_ReceivedAttackTagBit, recCollisionPolicy(a5)
    beq.w  MineCartPlayer_EnterBackTrackDamageHaltPhaseAt7C
    bra.w  MineCartPlayer_EnterBackTrackDamageKnockbackPhaseAt8C

MineCartPlayer_BackTrackMovingAttackPhaseAt48.test_input:
    btst  #PadButton_CBit, playerPressedInput(a5)
    bne.w  MineCartPlayer_EnterBackTrackAttackTransitionPhaseAt40_FromJump
    bset  #PlayerAttack_FacingAimBit, playerAttackFlags(a5)
    jsr  PlayerShot_UpdateAndSelectHitbox.l
    tst.w  playerAttackStep(a5)
    beq.w  MineCartPlayer_EnterBackTrackGroundedMotionPhaseAt44
    rts

MineCartPlayer_EnterBackTrackTravelPhaseAt38_FromJump:
    move.b  #Sfx_PlayerJump, d0
    jsr  SoundCommandQueue_Enqueue.l
    move.l  #-0x68000, recMotionX(a5)
    bsr.w  MineCartPlayer_SetVerticalVelocityFromPad

MineCartPlayer_EnterBackTrackTravelPhaseAt38:
    ori.w  #(RecControl_ApplyMotionX|RecControl_ApplyMotionY), recRenderState(a5)
    move.b  #(1<<CollisionList0Bit), recCollisionMembership(a5)
    move.w  #MineCartPhase_BackTrackTravel, playerState(a5)
    andi.b  #MineCartTrackView_ClearMask, mineCartTrackMotionFlags(a5)
    ori.b  #MineCartTrackView_BackTrackTravel, mineCartTrackMotionFlags(a5)
    bclr  #VDP_TileVFlipHighByteBit, recTileAttributes(a5)
    rts

MineCartPlayer_BackTrackTravelPhaseAt38:
    bsr.w  MineCartPlayer_QueryBothAxisBoundaries
    cmpi.w  #0x20, d2
    beq.opt  MineCartPlayer_BackTrackTravelPhaseAt38_TransitionToGroundedControlPhaseAt04
    cmpi.w  #0x28, d2
    beq.opt  MineCartPlayer_BackTrackTravelPhaseAt38_TransitionToDownAndAlongTransitionPhaseAt1C
    cmpi.w  #0x10, d2
    beq.opt  MineCartPlayer_BackTrackTravelPhaseAt38_TransitionToBackTrackTransitionPhaseAt34
    cmpi.w  #0x14, d2
    bne.opt  MineCartPlayer_BackTrackTravelPhaseAt38_CheckDamageAndInput
    bsr.opt  MineCartPlayer_RequestSoundB1_BackTrackGroup
    bra.w  MineCartPlayer_EnterAlongUpTransitionPhaseAt4C
MineCartPlayer_BackTrackTravelPhaseAt38_TransitionToBackTrackTransitionPhaseAt34:
    bsr.opt  MineCartPlayer_RequestSoundB1_BackTrackGroup
    bra.w  MineCartPlayer_EnterBackTrackTransitionPhaseAt34
MineCartPlayer_BackTrackTravelPhaseAt38_TransitionToDownAndAlongTransitionPhaseAt1C:
    bsr.opt  MineCartPlayer_RequestSoundB1_BackTrackGroup
    bra.w  MineCartPlayer_EnterDownAndAlongTransitionPhaseAt1C
MineCartPlayer_BackTrackTravelPhaseAt38_TransitionToGroundedControlPhaseAt04:
    bsr.opt  MineCartPlayer_RequestSoundB1_BackTrackGroup
    bra.w  MineCartPlayer_EnterGroundedControlPhaseAt04

MineCartPlayer_RequestSoundB1_BackTrackGroup:
    move.b  #0xb1, d0
    jmp  SoundCommandQueue_Enqueue.l
MineCartPlayer_BackTrackTravelPhaseAt38_CheckDamageAndInput:
    bclr  #CollisionStatus_Damage0SubjectBit, recCollisionStatus(a5)
    bne.w  MineCartPlayer_EnterBackTrackDamageKnockbackPhaseAt8C
    btst  #PadButton_CBit, playerPressedInput(a5)
    beq.opt  MineCartPlayer_BackTrackTravelPhaseAt38_CheckDamageAndInput.test_direction
    bsr.w  MineCartPlayer_QueryTrackLimitX080
    bne.w  MineCartPlayer_EnterAlongUpTravelPhaseAt50

MineCartPlayer_BackTrackTravelPhaseAt38_CheckDamageAndInput.test_direction:
    btst  #PadButton_BBit, playerHeldInput(a5)
    bne.opt  MineCartPlayer_EnterBackTrackAttackTransitionPhaseAt40
    rts

MineCartPlayer_EnterBackTrackAttackTransitionPhaseAt40_FromJump:
    move.l  #-0x68000, recMotionX(a5)
    bsr.w  MineCartPlayer_SetVerticalVelocityFromPad
    move.b  #(1<<CollisionList0Bit), recCollisionMembership(a5)

MineCartPlayer_EnterBackTrackAttackTransitionPhaseAt40:
    ori.w  #(RecControl_ApplyMotionX|RecControl_ApplyMotionY), recRenderState(a5)
    bclr  #PlayerAttack_FacingAimBit, playerAttackFlags(a5)
    move.w  #MineCartPhase_BackTrackAttackTransition, playerState(a5)
    andi.b  #MineCartTrackView_ClearMask, mineCartTrackMotionFlags(a5)
    ori.b  #MineCartTrackView_BackTrackTravel, mineCartTrackMotionFlags(a5)
    bclr  #VDP_TileVFlipHighByteBit, recTileAttributes(a5)
    rts

MineCartPlayer_BackTrackAttackTransitionPhaseAt40:
    bsr.w  MineCartPlayer_QueryBothAxisBoundaries
    cmpi.w  #0x20, d2
    beq.w  MineCartPlayer_EnterDownTrackAttackPhaseAt0C
    cmpi.w  #0x28, d2
    beq.w  MineCartPlayer_EnterDownAndAlongAttackPhaseAt24
    cmpi.w  #0x10, d2
    beq.w  MineCartPlayer_EnterBackTrackAttackPhaseAt3C
    cmpi.w  #0x14, d2
    beq.w  MineCartPlayer_EnterAlongUpAttackPhaseAt54
    bclr  #CollisionStatus_Damage0SubjectBit, recCollisionStatus(a5)
    bne.w  MineCartPlayer_EnterBackTrackDamageKnockbackPhaseAt8C
    btst  #PadButton_CBit, playerPressedInput(a5)
    beq.opt  MineCartPlayer_BackTrackAttackTransitionPhaseAt40_UpdateAttack
    bsr.w  MineCartPlayer_QueryTrackLimitX080
    bne.w  MineCartPlayer_EnterAlongUpAttackTransitionPhaseAt58
MineCartPlayer_BackTrackAttackTransitionPhaseAt40_UpdateAttack:
    jsr  PlayerShot_UpdateAndSelectHitbox.l
    tst.w  playerAttackStep(a5)
    beq.w  MineCartPlayer_EnterBackTrackTravelPhaseAt38
    rts

/*
 * No static root found. Up takes priority over Down and writes Y -1/+1;
 * no input clears the full component. This is not a horizontal-motion helper.
 */
MineCartPlayer_SetVerticalVelocityFromInput_Unreferenced:
    clr.l  recMotionY(a5)
    move.b  playerHeldInput(a5), d0
    btst  #PadButton_UpBit, d0
    beq.opt  MineCartPlayer_UnreferencedVerticalVelocity_CheckDown
    move.l  #-0x10000, recMotionY(a5)
    rts
MineCartPlayer_UnreferencedVerticalVelocity_CheckDown:
    btst  #PadButton_DownBit, d0
    beq.opt  MineCartPlayer_UnreferencedVerticalVelocity_CheckDown.return
    move.l  #0x10000, recMotionY(a5)

MineCartPlayer_UnreferencedVerticalVelocity_CheckDown.return:
    rts

/*
 * No static root found. Reserved control row 6C points at the RTS below,
 * not this call; its animation row is also a separate RTS.
 */
MineCartPlayer_SelectPose64Or54_Unreferenced:
    bsr.w  MineCartPlayer_SelectPose64Or54

MineCartPlayer_ReservedNoOpPhaseAt6C:
    rts

/*
 * Reset local motion and linked X for the positive-X group; retain linked Y.
 */
MineCartPlayer_EnterAlongUpTransitionPhaseAt4C:
    clr.l  recMotionX(a5)
    clr.l  recMotionY(a5)
    clr.l  playerLinkedMotionX(a5)
    ori.w  #(RecControl_ApplyMotionX|RecControl_ApplyMotionY), recRenderState(a5)
    move.b  #(1<<CollisionList0Bit), recCollisionMembership(a5)
    move.w  #MineCartPhase_AlongUpTransition, playerState(a5)
    andi.b  #MineCartTrackView_ClearMask, mineCartTrackMotionFlags(a5)
    ori.b  #MineCartTrackView_AlongUpControl, mineCartTrackMotionFlags(a5)
    bclr  #VDP_TileVFlipHighByteBit, recTileAttributes(a5)

MineCartPlayer_AlongUpTransitionPhaseAt4C:
    bsr.w  MineCartPlayer_QueryVerticalBoundary
    tst.w  d2
    beq.opt  MineCartPlayer_AlongUpTransitionPhaseAt4C.query_horizontal
    cmpi.w  #0x20, d2
    beq.opt  MineCartPlayer_AlongUpTransitionPhaseAt4C.advance_x_for_phase04
    cmpi.w  #0x28, d2
    beq.opt  MineCartPlayer_AlongUpTransitionPhaseAt4C.advance_x_for_phase1c

MineCartPlayer_AlongUpTransitionPhaseAt4C.query_horizontal:
    bsr.w  MineCartPlayer_QueryHorizontalBoundary
    tst.w  d2
    beq.w  MineCartPlayer_EnterAlongUpTravelPhaseAt50
    cmpi.w  #0x10, d2
    beq.w  MineCartPlayer_EnterBackTrackTransitionPhaseAt34
    bra.opt  MineCartPlayer_AlongUpTransitionPhaseAt4C.test_contact

MineCartPlayer_AlongUpTransitionPhaseAt4C.advance_x_for_phase04:
    addq.w  #0x1, recScreenX(a5)
    bra.w  MineCartPlayer_EnterGroundedControlPhaseAt04

MineCartPlayer_AlongUpTransitionPhaseAt4C.advance_x_for_phase1c:
    addq.w  #0x1, recScreenX(a5)
    bra.w  MineCartPlayer_EnterDownAndAlongTransitionPhaseAt1C

MineCartPlayer_AlongUpTransitionPhaseAt4C.test_contact:
    bclr  #CollisionStatus_Damage0SubjectBit, recCollisionStatus(a5)
    beq.opt  MineCartPlayer_AlongUpTransitionPhaseAt4C.test_input
    btst  #CollisionPolicy_ReceivedAttackTagBit, recCollisionPolicy(a5)
    beq.w  MineCartPlayer_EnterAlongUpDamageHaltPhaseAt80
    bra.w  MineCartPlayer_EnterAlongUpDamageKnockbackPhaseAt90

MineCartPlayer_AlongUpTransitionPhaseAt4C.test_input:
    btst  #PadButton_CBit, playerPressedInput(a5)
    bne.w  MineCartPlayer_EnterAlongUpTravelPhaseAt50_FromJump
    btst  #PadButton_BBit, playerHeldInput(a5)
    bne.opt  MineCartPlayer_EnterAlongUpAttackPhaseAt54
    rts

MineCartPlayer_EnterAlongUpAttackPhaseAt54:
    bclr  #PlayerAttack_FacingAimBit, playerAttackFlags(a5)
    clr.l  recMotionX(a5)
    clr.l  recMotionY(a5)
    clr.l  playerLinkedMotionX(a5)
    ori.w  #(RecControl_ApplyMotionX|RecControl_ApplyMotionY), recRenderState(a5)
    move.b  #(1<<CollisionList0Bit), recCollisionMembership(a5)
    move.w  #MineCartPhase_AlongUpAttack, playerState(a5)
    andi.b  #MineCartTrackView_ClearMask, mineCartTrackMotionFlags(a5)
    ori.b  #MineCartTrackView_AlongUpControl, mineCartTrackMotionFlags(a5)
    bclr  #VDP_TileVFlipHighByteBit, recTileAttributes(a5)

MineCartPlayer_AlongUpAttackPhaseAt54:
    bsr.w  MineCartPlayer_QueryVerticalBoundary
    tst.w  d2
    beq.opt  MineCartPlayer_AlongUpAttackPhaseAt54.query_horizontal
    cmpi.w  #0x20, d2
    beq.opt  MineCartPlayer_AlongUpAttackPhaseAt54.advance_x_for_phase0cfrominput
    cmpi.w  #0x28, d2
    beq.opt  MineCartPlayer_AlongUpAttackPhaseAt54.advance_x_for_phase24

MineCartPlayer_AlongUpAttackPhaseAt54.query_horizontal:
    bsr.w  MineCartPlayer_QueryHorizontalBoundary
    tst.w  d2
    beq.w  MineCartPlayer_EnterAlongUpAttackTransitionPhaseAt58
    cmpi.w  #0x10, d2
    beq.w  MineCartPlayer_EnterBackTrackAttackPhaseAt3C
    bra.opt  MineCartPlayer_AlongUpAttackPhaseAt54.test_contact

MineCartPlayer_AlongUpAttackPhaseAt54.advance_x_for_phase0cfrominput:
    addq.w  #0x1, recScreenX(a5)
    bra.w  MineCartPlayer_EnterDownTrackAttackPhaseAt0C

MineCartPlayer_AlongUpAttackPhaseAt54.advance_x_for_phase24:
    addq.w  #0x1, recScreenX(a5)
    bra.w  MineCartPlayer_EnterDownAndAlongAttackPhaseAt24

MineCartPlayer_AlongUpAttackPhaseAt54.test_contact:
    bclr  #CollisionStatus_Damage0SubjectBit, recCollisionStatus(a5)
    beq.opt  MineCartPlayer_AlongUpAttackPhaseAt54.test_input
    btst  #CollisionPolicy_ReceivedAttackTagBit, recCollisionPolicy(a5)
    beq.w  MineCartPlayer_EnterAlongUpDamageHaltPhaseAt80
    bra.w  MineCartPlayer_EnterAlongUpDamageKnockbackPhaseAt90

MineCartPlayer_AlongUpAttackPhaseAt54.test_input:
    btst  #PadButton_CBit, playerPressedInput(a5)
    bne.w  MineCartPlayer_EnterAlongUpAttackTransitionPhaseAt58_FromJump
    jsr  PlayerShot_UpdateAndSelectHitbox.l
    tst.w  playerAttackStep(a5)
    beq.w  MineCartPlayer_EnterAlongUpTransitionPhaseAt4C
    rts
/* This grounded/moving-fire pair has no incoming edge from the initial
 * control route in this owner. Its machine contract remains available; an
 * external phase producer has not been established. */
MineCartPlayer_EnterAlongUpGroundedMotionPhaseAt5C:
    clr.l  recMotionX(a5)
    clr.l  recMotionY(a5)
    clr.l  playerLinkedMotionX(a5)
    ori.w  #(RecControl_ApplyMotionX|RecControl_ApplyMotionY), recRenderState(a5)
    move.b  #(1<<CollisionList0Bit), recCollisionMembership(a5)
    move.w  #MineCartPhase_AlongUpGroundedMotion, playerState(a5)
    andi.b  #MineCartTrackView_ClearMask, mineCartTrackMotionFlags(a5)
    ori.b  #MineCartTrackView_AlongUpControl, mineCartTrackMotionFlags(a5)
    bclr  #VDP_TileVFlipHighByteBit, recTileAttributes(a5)

MineCartPlayer_AlongUpGroundedMotionPhaseAt5C:
    bsr.w  MineCartPlayer_QueryVerticalBoundary
    tst.w  d2
    beq.opt  MineCartPlayer_AlongUpGroundedMotionPhaseAt5C.query_horizontal
    cmpi.w  #0x20, d2
    beq.opt  MineCartPlayer_AlongUpGroundedMotionPhaseAt5C.advance_x_for_phase04
    cmpi.w  #0x28, d2
    beq.opt  MineCartPlayer_AlongUpGroundedMotionPhaseAt5C.advance_x_for_phase1c

MineCartPlayer_AlongUpGroundedMotionPhaseAt5C.query_horizontal:
    bsr.w  MineCartPlayer_QueryHorizontalBoundary
    tst.w  d2
    beq.w  MineCartPlayer_EnterAlongUpTravelPhaseAt50
    cmpi.w  #0x10, d2
    beq.w  MineCartPlayer_EnterBackTrackTransitionPhaseAt34
    bra.opt  MineCartPlayer_AlongUpGroundedMotionPhaseAt5C.test_contact

MineCartPlayer_AlongUpGroundedMotionPhaseAt5C.advance_x_for_phase04:
    addq.w  #0x1, recScreenX(a5)
    bra.w  MineCartPlayer_EnterGroundedControlPhaseAt04

MineCartPlayer_AlongUpGroundedMotionPhaseAt5C.advance_x_for_phase1c:
    addq.w  #0x1, recScreenX(a5)
    bra.w  MineCartPlayer_EnterDownAndAlongTransitionPhaseAt1C

MineCartPlayer_AlongUpGroundedMotionPhaseAt5C.test_contact:
    bclr  #CollisionStatus_Damage0SubjectBit, recCollisionStatus(a5)
    beq.opt  MineCartPlayer_AlongUpGroundedMotionPhaseAt5C.test_direction
    btst  #CollisionPolicy_ReceivedAttackTagBit, recCollisionPolicy(a5)
    beq.w  MineCartPlayer_EnterAlongUpDamageHaltPhaseAt80
    bra.w  MineCartPlayer_EnterAlongUpDamageKnockbackPhaseAt90

MineCartPlayer_AlongUpGroundedMotionPhaseAt5C.test_direction:
    btst  #PadButton_LeftBit, playerHeldInput(a5)
    beq.w  MineCartPlayer_EnterAlongUpTransitionPhaseAt4C
    btst  #PadButton_CBit, playerPressedInput(a5)
    bne.w  MineCartPlayer_EnterAlongUpTravelPhaseAt50_FromJump
    btst  #PadButton_BBit, playerHeldInput(a5)
    bne.opt  MineCartPlayer_EnterAlongUpMovingAttackPhaseAt60
    rts
MineCartPlayer_EnterAlongUpMovingAttackPhaseAt60:
    clr.l  recMotionX(a5)
    clr.l  recMotionY(a5)
    clr.l  playerLinkedMotionX(a5)
    ori.w  #(RecControl_ApplyMotionX|RecControl_ApplyMotionY), recRenderState(a5)
    move.b  #(1<<CollisionList0Bit), recCollisionMembership(a5)
    move.w  #MineCartPhase_AlongUpMovingAttack, playerState(a5)
    andi.b  #MineCartTrackView_ClearMask, mineCartTrackMotionFlags(a5)
    ori.b  #MineCartTrackView_AlongUpControl, mineCartTrackMotionFlags(a5)
    bclr  #VDP_TileVFlipHighByteBit, recTileAttributes(a5)

MineCartPlayer_AlongUpMovingAttackPhaseAt60:
    bsr.w  MineCartPlayer_QueryVerticalBoundary
    tst.w  d2
    beq.opt  MineCartPlayer_AlongUpMovingAttackPhaseAt60.query_horizontal
    cmpi.w  #0x20, d2
    beq.opt  MineCartPlayer_AlongUpMovingAttackPhaseAt60.advance_x_for_phase0cfrominput
    cmpi.w  #0x28, d2
    beq.opt  MineCartPlayer_AlongUpMovingAttackPhaseAt60.advance_x_for_phase24

MineCartPlayer_AlongUpMovingAttackPhaseAt60.query_horizontal:
    bsr.w  MineCartPlayer_QueryHorizontalBoundary
    tst.w  d2
    beq.w  MineCartPlayer_EnterAlongUpAttackTransitionPhaseAt58
    cmpi.w  #0x10, d2
    beq.w  MineCartPlayer_EnterBackTrackAttackPhaseAt3C
    bra.opt  MineCartPlayer_AlongUpMovingAttackPhaseAt60.test_contact

MineCartPlayer_AlongUpMovingAttackPhaseAt60.advance_x_for_phase0cfrominput:
    addq.w  #0x1, recScreenX(a5)
    bra.w  MineCartPlayer_EnterDownTrackAttackPhaseAt0C

MineCartPlayer_AlongUpMovingAttackPhaseAt60.advance_x_for_phase24:
    addq.w  #0x1, recScreenX(a5)
    bra.w  MineCartPlayer_EnterDownAndAlongAttackPhaseAt24

MineCartPlayer_AlongUpMovingAttackPhaseAt60.test_contact:
    bclr  #CollisionStatus_Damage0SubjectBit, recCollisionStatus(a5)
    beq.opt  MineCartPlayer_AlongUpMovingAttackPhaseAt60.test_input
    btst  #CollisionPolicy_ReceivedAttackTagBit, recCollisionPolicy(a5)
    beq.w  MineCartPlayer_EnterAlongUpDamageHaltPhaseAt80
    bra.w  MineCartPlayer_EnterAlongUpDamageKnockbackPhaseAt90

MineCartPlayer_AlongUpMovingAttackPhaseAt60.test_input:
    btst  #PadButton_CBit, playerPressedInput(a5)
    bne.w  MineCartPlayer_EnterAlongUpAttackTransitionPhaseAt58_FromJump
    bset  #PlayerAttack_FacingAimBit, playerAttackFlags(a5)
    jsr  PlayerShot_UpdateAndSelectHitbox.l
    tst.w  playerAttackStep(a5)
    beq.w  MineCartPlayer_EnterAlongUpGroundedMotionPhaseAt5C
    rts

MineCartPlayer_EnterAlongUpTravelPhaseAt50_FromJump:
    move.b  #Sfx_PlayerJump, d0
    jsr  SoundCommandQueue_Enqueue.l
    move.l  #0x68000, recMotionX(a5)
    bsr.w  MineCartPlayer_SetVerticalVelocityFromPad

MineCartPlayer_EnterAlongUpTravelPhaseAt50:
    ori.w  #(RecControl_ApplyMotionX|RecControl_ApplyMotionY), recRenderState(a5)
    move.b  #(1<<CollisionList0Bit), recCollisionMembership(a5)
    move.w  #MineCartPhase_AlongUpTravel, playerState(a5)
    andi.b  #MineCartTrackView_ClearMask, mineCartTrackMotionFlags(a5)
    ori.b  #MineCartTrackView_AlongUpTravel, mineCartTrackMotionFlags(a5)
    bclr  #VDP_TileVFlipHighByteBit, recTileAttributes(a5)
    rts

MineCartPlayer_AlongUpTravelPhaseAt50:
    bsr.w  MineCartPlayer_QueryBothAxisBoundaries
    cmpi.w  #0x20, d2
    beq.opt  MineCartPlayer_AlongUpTravelPhaseAt50_TransitionToGroundedControlPhaseAt04
    cmpi.w  #0x28, d2
    beq.opt  MineCartPlayer_AlongUpTravelPhaseAt50_TransitionToDownAndAlongTransitionPhaseAt1C
    cmpi.w  #0x10, d2
    beq.opt  MineCartPlayer_AlongUpTravelPhaseAt50_TransitionToBackTrackTransitionPhaseAt34
    cmpi.w  #0x14, d2
    bne.opt  MineCartPlayer_AlongUpTravelPhaseAt50_CheckDamageAndInput
    bsr.opt  MineCartPlayer_RequestSoundB1_AlongUpGroup
    bra.w  MineCartPlayer_EnterAlongUpTransitionPhaseAt4C
MineCartPlayer_AlongUpTravelPhaseAt50_TransitionToBackTrackTransitionPhaseAt34:
    bsr.opt  MineCartPlayer_RequestSoundB1_AlongUpGroup
    bra.w  MineCartPlayer_EnterBackTrackTransitionPhaseAt34
MineCartPlayer_AlongUpTravelPhaseAt50_TransitionToDownAndAlongTransitionPhaseAt1C:
    bsr.opt  MineCartPlayer_RequestSoundB1_AlongUpGroup
    bra.w  MineCartPlayer_EnterDownAndAlongTransitionPhaseAt1C
MineCartPlayer_AlongUpTravelPhaseAt50_TransitionToGroundedControlPhaseAt04:
    bsr.opt  MineCartPlayer_RequestSoundB1_AlongUpGroup
    bra.w  MineCartPlayer_EnterGroundedControlPhaseAt04

MineCartPlayer_RequestSoundB1_AlongUpGroup:
    move.b  #0xb1, d0
    jmp  SoundCommandQueue_Enqueue.l
MineCartPlayer_AlongUpTravelPhaseAt50_CheckDamageAndInput:
    bclr  #CollisionStatus_Damage0SubjectBit, recCollisionStatus(a5)
    bne.w  MineCartPlayer_EnterAlongUpDamageKnockbackPhaseAt90
    btst  #PadButton_CBit, playerPressedInput(a5)
    beq.opt  MineCartPlayer_AlongUpTravelPhaseAt50_CheckDamageAndInput.test_direction
    bsr.w  MineCartPlayer_QueryTrackLimitX1C0
    bne.w  MineCartPlayer_EnterBackTrackTravelPhaseAt38

MineCartPlayer_AlongUpTravelPhaseAt50_CheckDamageAndInput.test_direction:
    btst  #PadButton_BBit, playerHeldInput(a5)
    bne.opt  MineCartPlayer_EnterAlongUpAttackTransitionPhaseAt58
    rts

MineCartPlayer_EnterAlongUpAttackTransitionPhaseAt58_FromJump:
    move.l  #0x68000, recMotionX(a5)
    bsr.w  MineCartPlayer_SetVerticalVelocityFromPad
    move.b  #(1<<CollisionList0Bit), recCollisionMembership(a5)

MineCartPlayer_EnterAlongUpAttackTransitionPhaseAt58:
    ori.w  #(RecControl_ApplyMotionX|RecControl_ApplyMotionY), recRenderState(a5)
    bclr  #PlayerAttack_FacingAimBit, playerAttackFlags(a5)
    move.w  #MineCartPhase_AlongUpAttackTransition, playerState(a5)
    andi.b  #MineCartTrackView_ClearMask, mineCartTrackMotionFlags(a5)
    ori.b  #MineCartTrackView_AlongUpTravel, mineCartTrackMotionFlags(a5)
    bclr  #VDP_TileVFlipHighByteBit, recTileAttributes(a5)
    rts

MineCartPlayer_AlongUpAttackTransitionPhaseAt58:
    bsr.w  MineCartPlayer_QueryBothAxisBoundaries
    cmpi.w  #0x20, d2
    beq.w  MineCartPlayer_EnterDownTrackAttackPhaseAt0C
    cmpi.w  #0x28, d2
    beq.w  MineCartPlayer_EnterDownAndAlongAttackPhaseAt24
    cmpi.w  #0x10, d2
    beq.w  MineCartPlayer_EnterBackTrackAttackPhaseAt3C
    cmpi.w  #0x14, d2
    beq.w  MineCartPlayer_EnterAlongUpAttackPhaseAt54
    bclr  #CollisionStatus_Damage0SubjectBit, recCollisionStatus(a5)
    bne.w  MineCartPlayer_EnterAlongUpDamageKnockbackPhaseAt90
    btst  #PadButton_CBit, playerPressedInput(a5)
    beq.opt  MineCartPlayer_AlongUpAttackTransitionPhaseAt58_UpdateAttack
    bsr.w  MineCartPlayer_QueryTrackLimitX1C0
    bne.w  MineCartPlayer_EnterBackTrackAttackTransitionPhaseAt40
MineCartPlayer_AlongUpAttackTransitionPhaseAt58_UpdateAttack:
    jsr  PlayerShot_UpdateAndSelectHitbox.l
    tst.w  playerAttackStep(a5)
    beq.w  MineCartPlayer_EnterAlongUpTravelPhaseAt50
    rts

/*
 * No static root found; reserved control row 70 points past this call.
 */
MineCartPlayer_SelectPose54Or64_Unreferenced:
    bsr.w  MineCartPlayer_SelectPose54Or64

MineCartPlayer_ReservedNoOpPhaseAt70:
    rts

/*
 * Halt clears collision/attack fields and only the integer velocity halves.
 * Fractions and linked motion survive. Contact-side bit 1 chooses 3C/4C and
 * HFlip; the horizontal track groups use different pose pairs.
 */
MineCartPlayer_EnterDownTrackDamageHaltPhaseAt74:
    move.b  #Dpcm_PlayerDamage, d0
    jsr  SoundCommandQueue_Enqueue.l
    move.w  #MineCartPhase_DownTrackDamageHalt, playerState(a5)
    ori.w  #(RecControl_ApplyMotionX|RecControl_ApplyMotionY), recRenderState(a5)
    clr.b  recCollisionMembership(a5)
    clr.b  recCollisionStatus(a5)
    clr.b  playerAttackFlags(a5)
    clr.w  playerAttackStep(a5)
    clr.w  recMotionX(a5)
    clr.w  recMotionY(a5)
MineCartPlayer_DownTrackDamageHaltPhase_SelectPose:
    btst  #PlayerLinkedSide_FromBehindBit, playerLinkedRecordSideFlags(a5)
    bne.opt  MineCartPlayer_DownTrackDamageHaltPhase_SelectAlternatePose
    move.w  #PlayerPose_CartDownTrackDamageHalt, playerRequestedPose(a5)
    bclr  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    rts
MineCartPlayer_DownTrackDamageHaltPhase_SelectAlternatePose:
    move.w  #PlayerPose_CartDownTrackFlippedDamageHalt, playerRequestedPose(a5)
    bset  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    rts

/*
 * Boundary changes precede byte animation-timer expiry. Without one, a
 * negative byte timer returns to this group's grounded entry. The other three
 * halts return to their own groups, not all to phase 04.
 */
MineCartPlayer_DownTrackDamageHaltPhaseAt74:
    bsr.w  MineCartPlayer_QueryHorizontalBoundary
    tst.w  d2
    beq.opt  MineCartPlayer_DownTrackDamageHaltPhaseAt74.query_vertical
    cmpi.w  #0x10, d2
    beq.opt  MineCartPlayer_DownTrackDamageHaltPhaseAt74.back_off_y_for_phase34
    cmpi.w  #0x14, d2
    beq.opt  MineCartPlayer_DownTrackDamageHaltPhaseAt74.back_off_y_for_phase4c

MineCartPlayer_DownTrackDamageHaltPhaseAt74.query_vertical:
    bsr.w  MineCartPlayer_QueryVerticalBoundary
    tst.w  d2
    beq.w  MineCartPlayer_EnterDownTrackTravelPhaseAt08
    cmpi.w  #0x28, d2
    beq.w  MineCartPlayer_EnterDownAndAlongTransitionPhaseAt1C
    bra.opt  MineCartPlayer_DownTrackDamageHaltPhaseAt74.wait_animation

MineCartPlayer_DownTrackDamageHaltPhaseAt74.back_off_y_for_phase34:
    subq.w  #0x1, recScreenY(a5)
    bra.w  MineCartPlayer_EnterBackTrackTransitionPhaseAt34

MineCartPlayer_DownTrackDamageHaltPhaseAt74.back_off_y_for_phase4c:
    subq.w  #0x1, recScreenY(a5)
    bra.w  MineCartPlayer_EnterAlongUpTransitionPhaseAt4C

MineCartPlayer_DownTrackDamageHaltPhaseAt74.wait_animation:
    tst.b  recByteMappingTimer(a5)
    bmi.w  MineCartPlayer_EnterGroundedControlPhaseAt04
    rts

/*
 * Nonpositive vitality enters death. Otherwise request E7, disable contact
 * and attacks, launch Y -5, arm the action timer, and choose X -1/+1 plus
 * pose 3D/4D from contact-side bit 1.
 */
MineCartPlayer_EnterDownTrackDamageKnockbackPhaseAt84:
    tst.w  recVitality(a5)
    bmi.w  MineCartPlayer_EnterDeathCleanupPhaseAt94
    beq.w  MineCartPlayer_EnterDeathCleanupPhaseAt94
    move.b  #Dpcm_PlayerDamage, d0
    jsr  SoundCommandQueue_Enqueue.l
    move.w  #MineCartPhase_DownTrackDamageKnockback, playerState(a5)
    ori.w  #(RecControl_ApplyMotionX|RecControl_ApplyMotionY), recRenderState(a5)
    clr.b  recCollisionMembership(a5)
    clr.b  recCollisionStatus(a5)
    clr.b  playerAttackFlags(a5)
    clr.w  playerAttackStep(a5)
    move.l  #-0x50000, recMotionY(a5)
    bsr.w  MineCartPlayer_ArmKnockbackCountdown
MineCartPlayer_DownTrackDamageKnockbackPhase_SelectPose:
    btst  #PlayerLinkedSide_FromBehindBit, playerLinkedRecordSideFlags(a5)
    bne.opt  MineCartPlayer_DownTrackDamageKnockbackPhase_SelectAlternatePose
    move.w  #PlayerPose_CartDownTrackDamageKnockback, playerRequestedPose(a5)
    bclr  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    move.l  #-0x10000, recMotionX(a5)
    rts
MineCartPlayer_DownTrackDamageKnockbackPhase_SelectAlternatePose:
    move.w  #PlayerPose_CartDownTrackFlippedDamageKnockback, playerRequestedPose(a5)
    bset  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    move.l  #0x10000, recMotionX(a5)
    rts

/*
 * Boundary contact calls the auxiliary-effect timer before changing group.
 * Otherwise decrement the word action timer and resume this group's travel
 * on a negative result. Zero therefore takes one further control call.
 */
MineCartPlayer_DownTrackDamageKnockbackPhaseAt84:
    bsr.w  MineCartPlayer_QueryBothAxisBoundaries
    cmpi.w  #0x20, d2
    bne.opt  MineCartPlayer_DownTrackDamageKnockbackPhaseAt84_CheckBoundary28
    jsr  PlayerDamage_StartTimedProtection.l
    bra.w  MineCartPlayer_EnterGroundedControlPhaseAt04
MineCartPlayer_DownTrackDamageKnockbackPhaseAt84_CheckBoundary28:
    cmpi.w  #0x28, d2
    bne.opt  MineCartPlayer_DownTrackDamageKnockbackPhaseAt84_CheckBoundary10
    jsr  PlayerDamage_StartTimedProtection.l
    bra.w  MineCartPlayer_EnterDownAndAlongTransitionPhaseAt1C
MineCartPlayer_DownTrackDamageKnockbackPhaseAt84_CheckBoundary10:
    cmpi.w  #0x10, d2
    bne.opt  MineCartPlayer_DownTrackDamageKnockbackPhaseAt84_CheckBoundary14
    jsr  PlayerDamage_StartTimedProtection.l
    bra.w  MineCartPlayer_EnterBackTrackTransitionPhaseAt34
MineCartPlayer_DownTrackDamageKnockbackPhaseAt84_CheckBoundary14:
    cmpi.w  #0x14, d2
    bne.opt  MineCartPlayer_DownTrackDamageKnockbackPhaseAt84_CheckBoundary14.countdown
    jsr  PlayerDamage_StartTimedProtection.l
    bra.w  MineCartPlayer_EnterAlongUpTransitionPhaseAt4C

MineCartPlayer_DownTrackDamageKnockbackPhaseAt84_CheckBoundary14.countdown:
    subq.w  #0x1, playerActionTimer(a5)
    bmi.w  MineCartPlayer_EnterDownTrackTravelPhaseAt08
    rts

/*
 * Store 0x10, or 0x100 when sticky collision-policy bit 4 is set. These are
 * word countdown seeds, not durations: expiry uses decrement-then-BMI.
 */
MineCartPlayer_ArmKnockbackCountdown:
    btst  #CollisionPolicy_ReceivedAttackTagBit, recCollisionPolicy(a5)
    bne.opt  MineCartPlayer_UseLongKnockbackCountdown
    move.w  #0x10, playerActionTimer(a5)
    rts
MineCartPlayer_UseLongKnockbackCountdown:
    move.w  #0x100, playerActionTimer(a5)
    rts

MineCartPlayer_EnterDownAndAlongDamageHaltPhaseAt78:
    move.b  #Dpcm_PlayerDamage, d0
    jsr  SoundCommandQueue_Enqueue.l
    move.w  #MineCartPhase_DownAndAlongDamageHalt, playerState(a5)
    ori.w  #(RecControl_ApplyMotionX|RecControl_ApplyMotionY), recRenderState(a5)
    clr.b  recCollisionMembership(a5)
    clr.b  recCollisionStatus(a5)
    clr.b  playerAttackFlags(a5)
    clr.w  playerAttackStep(a5)
    clr.w  recMotionX(a5)
    clr.w  recMotionY(a5)
    bra.w  MineCartPlayer_DownTrackDamageHaltPhase_SelectPose

MineCartPlayer_DownAndAlongDamageHaltPhaseAt78:
    bsr.w  MineCartPlayer_QueryHorizontalBoundary
    tst.w  d2
    beq.opt  MineCartPlayer_DownAndAlongDamageHaltPhaseAt78.query_vertical
    cmpi.w  #0x10, d2
    beq.opt  MineCartPlayer_DownAndAlongDamageHaltPhaseAt78.advance_y_for_phase34
    cmpi.w  #0x14, d2
    beq.opt  MineCartPlayer_DownAndAlongDamageHaltPhaseAt78.advance_y_for_phase4c

MineCartPlayer_DownAndAlongDamageHaltPhaseAt78.query_vertical:
    bsr.w  MineCartPlayer_QueryVerticalBoundary
    tst.w  d2
    beq.w  MineCartPlayer_EnterDownAndAlongTravelPhaseAt20
    cmpi.w  #0x20, d2
    beq.w  MineCartPlayer_EnterGroundedControlPhaseAt04
    bra.opt  MineCartPlayer_DownAndAlongDamageHaltPhaseAt78.wait_animation

MineCartPlayer_DownAndAlongDamageHaltPhaseAt78.advance_y_for_phase34:
    addq.w  #0x1, recScreenY(a5)
    bra.w  MineCartPlayer_EnterBackTrackTransitionPhaseAt34

MineCartPlayer_DownAndAlongDamageHaltPhaseAt78.advance_y_for_phase4c:
    addq.w  #0x1, recScreenY(a5)
    bra.w  MineCartPlayer_EnterAlongUpTransitionPhaseAt4C

MineCartPlayer_DownAndAlongDamageHaltPhaseAt78.wait_animation:
    tst.b  recByteMappingTimer(a5)
    bmi.w  MineCartPlayer_EnterDownAndAlongTransitionPhaseAt1C
    rts

MineCartPlayer_EnterDownAndAlongDamageKnockbackPhaseAt88:
    tst.w  recVitality(a5)
    bmi.w  MineCartPlayer_EnterDeathCleanupPhaseAt94
    beq.w  MineCartPlayer_EnterDeathCleanupPhaseAt94
    move.b  #Dpcm_PlayerDamage, d0
    jsr  SoundCommandQueue_Enqueue.l
    move.w  #MineCartPhase_DownAndAlongDamageKnockback, playerState(a5)
    ori.w  #(RecControl_ApplyMotionX|RecControl_ApplyMotionY), recRenderState(a5)
    clr.b  recCollisionMembership(a5)
    clr.b  recCollisionStatus(a5)
    clr.b  playerAttackFlags(a5)
    clr.w  playerAttackStep(a5)
    move.l  #0x50000, recMotionY(a5)
    bsr.w  MineCartPlayer_ArmKnockbackCountdown
    bra.w  MineCartPlayer_DownTrackDamageKnockbackPhase_SelectPose

MineCartPlayer_DownAndAlongDamageKnockbackPhaseAt88:
    bsr.w  MineCartPlayer_QueryBothAxisBoundaries
    cmpi.w  #0x20, d2
    bne.opt  MineCartPlayer_DownAndAlongDamageKnockbackPhaseAt88_CheckBoundary28
    jsr  PlayerDamage_StartTimedProtection.l
    bra.w  MineCartPlayer_EnterGroundedControlPhaseAt04
MineCartPlayer_DownAndAlongDamageKnockbackPhaseAt88_CheckBoundary28:
    cmpi.w  #0x28, d2
    bne.opt  MineCartPlayer_DownAndAlongDamageKnockbackPhaseAt88_CheckBoundary10
    jsr  PlayerDamage_StartTimedProtection.l
    bra.w  MineCartPlayer_EnterDownAndAlongTransitionPhaseAt1C
MineCartPlayer_DownAndAlongDamageKnockbackPhaseAt88_CheckBoundary10:
    cmpi.w  #0x10, d2
    bne.opt  MineCartPlayer_DownAndAlongDamageKnockbackPhaseAt88_CheckBoundary14
    jsr  PlayerDamage_StartTimedProtection.l
    bra.w  MineCartPlayer_EnterBackTrackTransitionPhaseAt34
MineCartPlayer_DownAndAlongDamageKnockbackPhaseAt88_CheckBoundary14:
    cmpi.w  #0x14, d2
    bne.opt  MineCartPlayer_DownAndAlongDamageKnockbackPhaseAt88_CheckBoundary14.countdown
    jsr  PlayerDamage_StartTimedProtection.l
    bra.w  MineCartPlayer_EnterAlongUpTransitionPhaseAt4C

MineCartPlayer_DownAndAlongDamageKnockbackPhaseAt88_CheckBoundary14.countdown:
    subq.w  #0x1, playerActionTimer(a5)
    bmi.w  MineCartPlayer_EnterDownAndAlongTravelPhaseAt20
    rts

MineCartPlayer_EnterBackTrackDamageHaltPhaseAt7C:
    move.b  #Dpcm_PlayerDamage, d0
    jsr  SoundCommandQueue_Enqueue.l
    move.w  #MineCartPhase_BackTrackDamageHalt, playerState(a5)
    ori.w  #(RecControl_ApplyMotionX|RecControl_ApplyMotionY), recRenderState(a5)
    clr.b  recCollisionMembership(a5)
    clr.b  recCollisionStatus(a5)
    clr.b  playerAttackFlags(a5)
    clr.w  playerAttackStep(a5)
    clr.w  recMotionX(a5)
    clr.w  recMotionY(a5)
    btst  #PlayerLinkedSide_FromBehindBit, playerLinkedRecordSideFlags(a5)
    bne.opt  MineCartPlayer_BackTrackDamageHaltPhase_SelectAlternatePose
    move.w  #PlayerPose_CartBackTrackDamageHalt, playerRequestedPose(a5)
    bclr  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    rts
MineCartPlayer_BackTrackDamageHaltPhase_SelectAlternatePose:
    move.w  #PlayerPose_CartAlongUpDamageHalt, playerRequestedPose(a5)
    bset  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    rts

MineCartPlayer_BackTrackDamageHaltPhaseAt7C:
    bsr.w  MineCartPlayer_QueryVerticalBoundary
    tst.w  d2
    beq.opt  MineCartPlayer_BackTrackDamageHaltPhaseAt7C.query_horizontal
    cmpi.w  #0x20, d2
    beq.opt  MineCartPlayer_BackTrackDamageHaltPhaseAt7C.back_off_x_for_phase04
    cmpi.w  #0x28, d2
    beq.opt  MineCartPlayer_BackTrackDamageHaltPhaseAt7C.back_off_x_for_phase1c

MineCartPlayer_BackTrackDamageHaltPhaseAt7C.query_horizontal:
    bsr.w  MineCartPlayer_QueryHorizontalBoundary
    tst.w  d2
    beq.w  MineCartPlayer_EnterBackTrackTravelPhaseAt38
    cmpi.w  #0x14, d2
    beq.w  MineCartPlayer_EnterAlongUpTransitionPhaseAt4C
    bra.opt  MineCartPlayer_BackTrackDamageHaltPhaseAt7C.wait_animation

MineCartPlayer_BackTrackDamageHaltPhaseAt7C.back_off_x_for_phase04:
    subq.w  #0x1, recScreenX(a5)
    bra.w  MineCartPlayer_EnterGroundedControlPhaseAt04

MineCartPlayer_BackTrackDamageHaltPhaseAt7C.back_off_x_for_phase1c:
    subq.w  #0x1, recScreenX(a5)
    bra.w  MineCartPlayer_EnterDownAndAlongTransitionPhaseAt1C

MineCartPlayer_BackTrackDamageHaltPhaseAt7C.wait_animation:
    tst.b  recByteMappingTimer(a5)
    bmi.w  MineCartPlayer_EnterBackTrackTransitionPhaseAt34
    rts

MineCartPlayer_EnterBackTrackDamageKnockbackPhaseAt8C:
    tst.w  recVitality(a5)
    bmi.w  MineCartPlayer_EnterDeathCleanupPhaseAt94
    beq.w  MineCartPlayer_EnterDeathCleanupPhaseAt94
    move.b  #Dpcm_PlayerDamage, d0
    jsr  SoundCommandQueue_Enqueue.l
    move.w  #MineCartPhase_BackTrackDamageKnockback, playerState(a5)
    ori.w  #(RecControl_ApplyMotionX|RecControl_ApplyMotionY), recRenderState(a5)
    clr.b  recCollisionMembership(a5)
    clr.b  recCollisionStatus(a5)
    clr.b  playerAttackFlags(a5)
    clr.w  playerAttackStep(a5)
    move.l  #-0x50000, recMotionX(a5)
    bsr.w  MineCartPlayer_ArmKnockbackCountdown
    bsr.opt  MineCartPlayer_BackTrackDamageKnockbackPhase_SelectPose
    bra.opt  MineCartPlayer_BackTrackDamageKnockbackPhase_SelectVerticalMotion
MineCartPlayer_BackTrackDamageKnockbackPhase_SelectPose:
    btst  #PlayerLinkedSide_FromBehindBit, playerLinkedRecordSideFlags(a5)
    bne.opt  MineCartPlayer_BackTrackDamageKnockbackPhase_SelectAlternatePose
    move.w  #PlayerPose_CartBackTrackDamageKnockback, playerRequestedPose(a5)
    bclr  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    rts
MineCartPlayer_BackTrackDamageKnockbackPhase_SelectAlternatePose:
    move.w  #PlayerPose_CartAlongUpDamageKnockback, playerRequestedPose(a5)
    bset  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    rts
MineCartPlayer_BackTrackDamageKnockbackPhase_SelectVerticalMotion:
    btst  #PlayerLinkedSide_BelowBit, playerLinkedRecordSideFlags(a5)
    bne.opt  MineCartPlayer_BackTrackDamageKnockbackPhase_MoveDown
    move.l  #-0x10000, recMotionY(a5)
    rts
MineCartPlayer_BackTrackDamageKnockbackPhase_MoveDown:
    move.l  #0x10000, recMotionY(a5)
    rts

MineCartPlayer_BackTrackDamageKnockbackPhaseAt8C:
    bsr.w  MineCartPlayer_QueryBothAxisBoundaries
    cmpi.w  #0x20, d2
    bne.opt  MineCartPlayer_BackTrackDamageKnockbackPhaseAt8C_CheckBoundary28
    jsr  PlayerDamage_StartTimedProtection.l
    bra.w  MineCartPlayer_EnterGroundedControlPhaseAt04
MineCartPlayer_BackTrackDamageKnockbackPhaseAt8C_CheckBoundary28:
    cmpi.w  #0x28, d2
    bne.opt  MineCartPlayer_BackTrackDamageKnockbackPhaseAt8C_CheckBoundary10
    jsr  PlayerDamage_StartTimedProtection.l
    bra.w  MineCartPlayer_EnterDownAndAlongTransitionPhaseAt1C
MineCartPlayer_BackTrackDamageKnockbackPhaseAt8C_CheckBoundary10:
    cmpi.w  #0x10, d2
    bne.opt  MineCartPlayer_BackTrackDamageKnockbackPhaseAt8C_CheckBoundary14
    jsr  PlayerDamage_StartTimedProtection.l
    bra.w  MineCartPlayer_EnterBackTrackTransitionPhaseAt34
MineCartPlayer_BackTrackDamageKnockbackPhaseAt8C_CheckBoundary14:
    cmpi.w  #0x14, d2
    bne.opt  MineCartPlayer_BackTrackDamageKnockbackPhaseAt8C_CheckBoundary14.countdown
    jsr  PlayerDamage_StartTimedProtection.l
    bra.w  MineCartPlayer_EnterAlongUpTransitionPhaseAt4C

MineCartPlayer_BackTrackDamageKnockbackPhaseAt8C_CheckBoundary14.countdown:
    subq.w  #0x1, playerActionTimer(a5)
    bmi.w  MineCartPlayer_EnterBackTrackTravelPhaseAt38
    rts

MineCartPlayer_EnterAlongUpDamageHaltPhaseAt80:
    move.b  #Dpcm_PlayerDamage, d0
    jsr  SoundCommandQueue_Enqueue.l
    move.w  #MineCartPhase_AlongUpDamageHalt, playerState(a5)
    ori.w  #(RecControl_ApplyMotionX|RecControl_ApplyMotionY), recRenderState(a5)
    clr.b  recCollisionMembership(a5)
    clr.b  recCollisionStatus(a5)
    clr.b  playerAttackFlags(a5)
    clr.w  playerAttackStep(a5)
    clr.w  recMotionX(a5)
    clr.w  recMotionY(a5)
    btst  #PlayerLinkedSide_FromBehindBit, playerLinkedRecordSideFlags(a5)
    bne.opt  MineCartPlayer_AlongUpDamageHaltPhase_SelectAlternatePose
    move.w  #PlayerPose_CartAlongUpDamageHalt, playerRequestedPose(a5)
    bclr  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    rts
MineCartPlayer_AlongUpDamageHaltPhase_SelectAlternatePose:
    move.w  #PlayerPose_CartBackTrackDamageHalt, playerRequestedPose(a5)
    bset  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    rts

MineCartPlayer_AlongUpDamageHaltPhaseAt80:
    bsr.w  MineCartPlayer_QueryVerticalBoundary
    tst.w  d2
    beq.opt  MineCartPlayer_AlongUpDamageHaltPhaseAt80.query_horizontal
    cmpi.w  #0x20, d2
    beq.opt  MineCartPlayer_AlongUpDamageHaltPhaseAt80.advance_x_for_phase04
    cmpi.w  #0x28, d2
    beq.opt  MineCartPlayer_AlongUpDamageHaltPhaseAt80.advance_x_for_phase1c

MineCartPlayer_AlongUpDamageHaltPhaseAt80.query_horizontal:
    bsr.w  MineCartPlayer_QueryHorizontalBoundary
    tst.w  d2
    beq.w  MineCartPlayer_EnterAlongUpTravelPhaseAt50
    cmpi.w  #0x10, d2
    beq.w  MineCartPlayer_EnterBackTrackTransitionPhaseAt34
    bra.opt  MineCartPlayer_AlongUpDamageHaltPhaseAt80.wait_animation

MineCartPlayer_AlongUpDamageHaltPhaseAt80.advance_x_for_phase04:
    addq.w  #0x1, recScreenX(a5)
    bra.w  MineCartPlayer_EnterGroundedControlPhaseAt04

MineCartPlayer_AlongUpDamageHaltPhaseAt80.advance_x_for_phase1c:
    addq.w  #0x1, recScreenX(a5)
    bra.w  MineCartPlayer_EnterDownAndAlongTransitionPhaseAt1C

MineCartPlayer_AlongUpDamageHaltPhaseAt80.wait_animation:
    tst.b  recByteMappingTimer(a5)
    bmi.w  MineCartPlayer_EnterAlongUpTransitionPhaseAt4C
    rts

MineCartPlayer_EnterAlongUpDamageKnockbackPhaseAt90:
    tst.w  recVitality(a5)
    bmi.w  MineCartPlayer_EnterDeathCleanupPhaseAt94
    beq.w  MineCartPlayer_EnterDeathCleanupPhaseAt94
    move.b  #Dpcm_PlayerDamage, d0
    jsr  SoundCommandQueue_Enqueue.l
    move.w  #MineCartPhase_AlongUpDamageKnockback, playerState(a5)
    ori.w  #(RecControl_ApplyMotionX|RecControl_ApplyMotionY), recRenderState(a5)
    clr.b  recCollisionMembership(a5)
    clr.b  recCollisionStatus(a5)
    clr.b  playerAttackFlags(a5)
    clr.w  playerAttackStep(a5)
    move.l  #0x50000, recMotionX(a5)
    bsr.w  MineCartPlayer_ArmKnockbackCountdown
    bsr.opt  MineCartPlayer_AlongUpDamageKnockbackPhase_SelectPose
    bra.opt  MineCartPlayer_AlongUpDamageKnockbackPhase_SelectVerticalMotion
MineCartPlayer_AlongUpDamageKnockbackPhase_SelectPose:
    btst  #PlayerLinkedSide_FromBehindBit, playerLinkedRecordSideFlags(a5)
    bne.opt  MineCartPlayer_AlongUpDamageKnockbackPhase_SelectAlternatePose
    move.w  #PlayerPose_CartAlongUpDamageHalt, playerRequestedPose(a5)
    bclr  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    rts
MineCartPlayer_AlongUpDamageKnockbackPhase_SelectAlternatePose:
    move.w  #PlayerPose_CartBackTrackDamageHalt, playerRequestedPose(a5)
    bset  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    rts
MineCartPlayer_AlongUpDamageKnockbackPhase_SelectVerticalMotion:
    btst  #PlayerLinkedSide_BelowBit, playerLinkedRecordSideFlags(a5)
    bne.opt  MineCartPlayer_AlongUpDamageKnockbackPhase_MoveDown
    move.l  #-0x10000, recMotionY(a5)
    rts
MineCartPlayer_AlongUpDamageKnockbackPhase_MoveDown:
    move.l  #0x10000, recMotionY(a5)
    rts

MineCartPlayer_AlongUpDamageKnockbackPhaseAt90:
    bsr.w  MineCartPlayer_QueryBothAxisBoundaries
    cmpi.w  #0x20, d2
    bne.opt  MineCartPlayer_AlongUpDamageKnockbackPhaseAt90_CheckBoundary28
    jsr  PlayerDamage_StartTimedProtection.l
    bra.w  MineCartPlayer_EnterGroundedControlPhaseAt04
MineCartPlayer_AlongUpDamageKnockbackPhaseAt90_CheckBoundary28:
    cmpi.w  #0x28, d2
    bne.opt  MineCartPlayer_AlongUpDamageKnockbackPhaseAt90_CheckBoundary10
    jsr  PlayerDamage_StartTimedProtection.l
    bra.w  MineCartPlayer_EnterDownAndAlongTransitionPhaseAt1C
MineCartPlayer_AlongUpDamageKnockbackPhaseAt90_CheckBoundary10:
    cmpi.w  #0x10, d2
    bne.opt  MineCartPlayer_AlongUpDamageKnockbackPhaseAt90_CheckBoundary14
    jsr  PlayerDamage_StartTimedProtection.l
    bra.w  MineCartPlayer_EnterBackTrackTransitionPhaseAt34
MineCartPlayer_AlongUpDamageKnockbackPhaseAt90_CheckBoundary14:
    cmpi.w  #0x14, d2
    bne.opt  MineCartPlayer_AlongUpDamageKnockbackPhaseAt90_CheckBoundary14.countdown
    jsr  PlayerDamage_StartTimedProtection.l
    bra.w  MineCartPlayer_EnterAlongUpTransitionPhaseAt4C

MineCartPlayer_AlongUpDamageKnockbackPhaseAt90_CheckBoundary14.countdown:
    subq.w  #0x1, playerActionTimer(a5)
    bmi.w  MineCartPlayer_EnterAlongUpTravelPhaseAt50
    rts

/*
 * Request BC and enter the wreck pose with a 0x80 action countdown. Start Y
 * at -5 only if old VFlip was clear; otherwise clear Y. Clear boundaries,
 * contact and attacks, but retain linked motion, playback and active masks.
 * Disable/retirement is delayed until the death control phase expires.
 */
MineCartPlayer_EnterDeathCleanupPhaseAt94:
    move.b  #Sfx_PlayerDeath, d0
    jsr  SoundCommandQueue_Enqueue.l
    clr.b  playerBoundarySurfaceFlags(a5)
    clr.b  playerAttackFlags(a5)
    clr.w  playerAttackStep(a5)
    clr.w  recVitality(a5)
    clr.l  recMotionX(a5)
    move.l  #-0x50000, recMotionY(a5)
    bclr  #VDP_TileVFlipHighByteBit, recTileAttributes(a5)
    beq.opt  MineCartPlayer_EnterDeathCleanupPhaseAt94Commit
    clr.l  recMotionY(a5)
MineCartPlayer_EnterDeathCleanupPhaseAt94Commit:
    ori.w  #(RecControl_ApplyMotionX|RecControl_ApplyMotionY), recRenderState(a5)
    clr.b  recCollisionMembership(a5)
    clr.b  recCollisionStatus(a5)
    /* Legacy player-extension flag; no active cart reader is established. */
    clr.b  0x6c(a5)
    move.w  #PlayerPose_CartWreck, playerRequestedPose(a5)
    move.w  #MineCartPhase_DeathCleanup, playerState(a5)
    move.w  #0x80, playerActionTimer(a5)
    rts

/*
 * Wait for negative byte playback timing, then decrement the word timer.
 * A negative result publishes retirement and HUD bit 6; clear the P1 bit for
 * A5=FFFFA400, otherwise P2, in both active/control masks. The animation
 * pass still runs this frame; scheduler prefix cleanup is subsequent.
 */
MineCartPlayer_DeathCleanupPhaseAt94:
    tst.b  recByteMappingTimer(a5)
    bpl.opt  MineCartPlayer_DeathCleanupPhaseAt94_Return
    subq.w  #0x1, playerActionTimer(a5)
    bpl.opt  MineCartPlayer_DeathCleanupPhaseAt94_Return
    move.w  #RecControl_Retire, recRenderState(a5)
    bset  #HudRefresh_RemoveBit, playerHudUpdateFlags(a5)
    cmpa.w  #Player1Record, a5
    bne.opt  MineCartPlayer_DeathCleanupPhaseAt94_DisablePlayer2
    bclr  #ActivePlayer1Bit, ActivePlayerMask.w
    bclr  #VBlankControl_Player1Bit, RuntimeControlFlags.w
    rts
MineCartPlayer_DeathCleanupPhaseAt94_DisablePlayer2:
    bclr  #ActivePlayer2Bit, ActivePlayerMask.w
    bclr  #VBlankControl_Player2Bit, RuntimeControlFlags.w
MineCartPlayer_DeathCleanupPhaseAt94_Return:
    rts

/*
 * Post-control output: phase-selected pose/geometry, pad acceleration and
 * scene-linked motion. Native descriptors below are not graphics assets.
 */

/*
 * Reread the phase after control/pose installation. The second table selects
 * pose, local acceleration and scene-linked motion for that resulting phase.
 */
MineCartPlayer_AnimationPhaseDispatch:
    move.w  playerState(a5), d0
    asr.w  #0x1, d0
    lea.l  MineCartPlayer_AnimationPhaseTable(pc, d0.w), a0
    adda.w  (a0), a0
    jmp  (a0)

MineCartPlayer_AnimationPhaseTable:
/*
 * Each signed word is relative to its own entry, like the control phase
 * table this dispatcher shares its selector with.
 */
MineCartPlayer_AnimationPhaseTable.initialize_record:
    .2byte  MineCartPlayer_AnimateInitializeRecordPhaseAt00-MineCartPlayer_AnimationPhaseTable.initialize_record
MineCartPlayer_AnimationPhaseTable.grounded_control:
    .2byte  MineCartPlayer_AnimateGroundedControlPhaseAt04-MineCartPlayer_AnimationPhaseTable.grounded_control
MineCartPlayer_AnimationPhaseTable.down_track_travel:
    .2byte  MineCartPlayer_AnimateDownTrackTravelPhaseAt08-MineCartPlayer_AnimationPhaseTable.down_track_travel
MineCartPlayer_AnimationPhaseTable.down_track_attack:
    .2byte  MineCartPlayer_AnimateDownTrackAttackPhaseAt0C-MineCartPlayer_AnimationPhaseTable.down_track_attack
MineCartPlayer_AnimationPhaseTable.down_track_attack_transition:
    .2byte  MineCartPlayer_AnimateDownTrackAttackTransitionPhaseAt10-MineCartPlayer_AnimationPhaseTable.down_track_attack_transition
MineCartPlayer_AnimationPhaseTable.down_track_grounded_motion:
    .2byte  MineCartPlayer_AnimateDownTrackGroundedMotionPhaseAt14-MineCartPlayer_AnimationPhaseTable.down_track_grounded_motion
MineCartPlayer_AnimationPhaseTable.down_track_moving_attack:
    .2byte  MineCartPlayer_AnimateDownTrackMovingAttackPhaseAt18-MineCartPlayer_AnimationPhaseTable.down_track_moving_attack
MineCartPlayer_AnimationPhaseTable.down_and_along_transition:
    .2byte  MineCartPlayer_AnimateDownAndAlongTransitionPhaseAt1C-MineCartPlayer_AnimationPhaseTable.down_and_along_transition
MineCartPlayer_AnimationPhaseTable.down_and_along_travel:
    .2byte  MineCartPlayer_AnimateDownAndAlongTravelPhaseAt20-MineCartPlayer_AnimationPhaseTable.down_and_along_travel
MineCartPlayer_AnimationPhaseTable.down_and_along_attack:
    .2byte  MineCartPlayer_AnimateDownAndAlongAttackPhaseAt24-MineCartPlayer_AnimationPhaseTable.down_and_along_attack
MineCartPlayer_AnimationPhaseTable.down_and_along_attack_transition:
    .2byte  MineCartPlayer_AnimateDownAndAlongAttackTransitionPhaseAt28-MineCartPlayer_AnimationPhaseTable.down_and_along_attack_transition
MineCartPlayer_AnimationPhaseTable.down_and_along_grounded_motion:
    .2byte  MineCartPlayer_AnimateDownAndAlongGroundedMotionPhaseAt2C-MineCartPlayer_AnimationPhaseTable.down_and_along_grounded_motion
MineCartPlayer_AnimationPhaseTable.down_and_along_moving_attack:
    .2byte  MineCartPlayer_AnimateDownAndAlongMovingAttackPhaseAt30-MineCartPlayer_AnimationPhaseTable.down_and_along_moving_attack
MineCartPlayer_AnimationPhaseTable.back_track_transition:
    .2byte  MineCartPlayer_AnimateBackTrackTransitionPhaseAt34-MineCartPlayer_AnimationPhaseTable.back_track_transition
MineCartPlayer_AnimationPhaseTable.back_track_travel:
    .2byte  MineCartPlayer_AnimateBackTrackTravelPhaseAt38-MineCartPlayer_AnimationPhaseTable.back_track_travel
MineCartPlayer_AnimationPhaseTable.back_track_attack:
    .2byte  MineCartPlayer_AnimateBackTrackAttackPhaseAt3C-MineCartPlayer_AnimationPhaseTable.back_track_attack
MineCartPlayer_AnimationPhaseTable.back_track_attack_transition:
    .2byte  MineCartPlayer_AnimateBackTrackAttackTransitionPhaseAt40-MineCartPlayer_AnimationPhaseTable.back_track_attack_transition
MineCartPlayer_AnimationPhaseTable.back_track_grounded_motion:
    .2byte  MineCartPlayer_AnimateBackTrackGroundedMotionPhaseAt44-MineCartPlayer_AnimationPhaseTable.back_track_grounded_motion
MineCartPlayer_AnimationPhaseTable.back_track_moving_attack:
    .2byte  MineCartPlayer_AnimateBackTrackMovingAttackPhaseAt48-MineCartPlayer_AnimationPhaseTable.back_track_moving_attack
MineCartPlayer_AnimationPhaseTable.along_up_transition:
    .2byte  MineCartPlayer_AnimateAlongUpTransitionPhaseAt4C-MineCartPlayer_AnimationPhaseTable.along_up_transition
MineCartPlayer_AnimationPhaseTable.along_up_travel:
    .2byte  MineCartPlayer_AnimateAlongUpTravelPhaseAt50-MineCartPlayer_AnimationPhaseTable.along_up_travel
MineCartPlayer_AnimationPhaseTable.along_up_attack:
    .2byte  MineCartPlayer_AnimateAlongUpAttackPhaseAt54-MineCartPlayer_AnimationPhaseTable.along_up_attack
MineCartPlayer_AnimationPhaseTable.along_up_attack_transition:
    .2byte  MineCartPlayer_AnimateAlongUpAttackTransitionPhaseAt58-MineCartPlayer_AnimationPhaseTable.along_up_attack_transition
MineCartPlayer_AnimationPhaseTable.along_up_grounded_motion:
    .2byte  MineCartPlayer_AnimateAlongUpGroundedMotionPhaseAt5C-MineCartPlayer_AnimationPhaseTable.along_up_grounded_motion
MineCartPlayer_AnimationPhaseTable.along_up_moving_attack:
    .2byte  MineCartPlayer_AnimateAlongUpMovingAttackPhaseAt60-MineCartPlayer_AnimationPhaseTable.along_up_moving_attack
MineCartPlayer_AnimationPhaseTable.low_slide_down_track:
    .2byte  MineCartPlayer_AnimateLowSlideDownTrackPhaseAt64-MineCartPlayer_AnimationPhaseTable.low_slide_down_track
MineCartPlayer_AnimationPhaseTable.low_slide_down_and_along:
    .2byte  MineCartPlayer_AnimateLowSlideDownAndAlongPhaseAt68-MineCartPlayer_AnimationPhaseTable.low_slide_down_and_along
MineCartPlayer_AnimationPhaseTable.reserved_noop_6c:
    .2byte  MineCartPlayer_AnimateReservedNoOpPhaseAt6C-MineCartPlayer_AnimationPhaseTable.reserved_noop_6c
MineCartPlayer_AnimationPhaseTable.reserved_noop_70:
    .2byte  MineCartPlayer_AnimateReservedNoOpPhaseAt70-MineCartPlayer_AnimationPhaseTable.reserved_noop_70
MineCartPlayer_AnimationPhaseTable.down_track_damage_halt:
    .2byte  MineCartPlayer_AnimateDamageHaltLinkedMotionXPhaseAt74-MineCartPlayer_AnimationPhaseTable.down_track_damage_halt
MineCartPlayer_AnimationPhaseTable.down_and_along_damage_halt:
    .2byte  MineCartPlayer_AnimateDamageHaltLinkedMotionXPhaseAt78-MineCartPlayer_AnimationPhaseTable.down_and_along_damage_halt
MineCartPlayer_AnimationPhaseTable.back_track_damage_halt:
    .2byte  MineCartPlayer_AnimateDamageHaltLinkedMotionYPhaseAt7C-MineCartPlayer_AnimationPhaseTable.back_track_damage_halt
MineCartPlayer_AnimationPhaseTable.along_up_damage_halt:
    .2byte  MineCartPlayer_AnimateDamageHaltLinkedMotionYPhaseAt80-MineCartPlayer_AnimationPhaseTable.along_up_damage_halt
MineCartPlayer_AnimationPhaseTable.down_track_damage_knockback:
    .2byte  MineCartPlayer_AnimateDamageKnockbackVerticalDriftPhaseAt84-MineCartPlayer_AnimationPhaseTable.down_track_damage_knockback
MineCartPlayer_AnimationPhaseTable.down_and_along_damage_knockback:
    .2byte  MineCartPlayer_AnimateDamageKnockbackVerticalDriftPhaseAt88-MineCartPlayer_AnimationPhaseTable.down_and_along_damage_knockback
MineCartPlayer_AnimationPhaseTable.back_track_damage_knockback:
    .2byte  MineCartPlayer_AnimateDamageKnockbackHorizontalDriftPhaseAt8C-MineCartPlayer_AnimationPhaseTable.back_track_damage_knockback
MineCartPlayer_AnimationPhaseTable.along_up_damage_knockback:
    .2byte  MineCartPlayer_AnimateDamageKnockbackHorizontalDriftPhaseAt90-MineCartPlayer_AnimationPhaseTable.along_up_damage_knockback
MineCartPlayer_AnimationPhaseTable.death_cleanup:
    .2byte  MineCartPlayer_AnimateDeathCleanupPhaseAt94-MineCartPlayer_AnimationPhaseTable.death_cleanup

MineCartPlayer_AnimateInitializeRecordPhaseAt00:
    rts

MineCartPlayer_AnimateGroundedControlPhaseAt04:
    jsr  PlayerAnimation_SelectFromInput.l
    bsr.opt  MineCartPlayer_SelectPose2EOr3E
    bsr.w  MineCartPlayer_SnapHorizontalVelocityFromPad

MineCartPlayer_AnimateDamageHaltLinkedMotionXPhaseAt74:
    move.l  MineCartLinkedMotionX.w, playerLinkedMotionX(a5)
    rts

/*
 * HFlip selects the resting pose pair; all selectors feed the common paired
 * Free/Fixed animation and bounds installer.
 */
MineCartPlayer_SelectPose2EOr3E:
    btst  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    bne.opt  MineCartPlayer_SelectPose2EOr3E.flipped
    move.w  #PlayerPose_CartDownTrackRest, playerRequestedPose(a5)
    rts
MineCartPlayer_SelectPose2EOr3E.flipped:
    move.w  #PlayerPose_CartDownTrackFlippedRest, playerRequestedPose(a5)
    rts

MineCartPlayer_AnimateDownTrackAttackPhaseAt0C:
    bsr.opt  MineCartPlayer_ApplyDownTrackAttackPoseDescriptor
    tst.w  playerShotVariant(a5)
    bne.opt  MineCartPlayer_AnimateDownTrackAttackPhaseAt0C.store_linked_motion
    bsr.w  MineCartPlayer_SnapHorizontalVelocityFromPad
MineCartPlayer_AnimateDownTrackAttackPhaseAt0C.store_linked_motion:
    move.l  MineCartLinkedMotionX.w, playerLinkedMotionX(a5)
    rts

/*
 * Eight direction words per facing, then Free/Fixed X/Y offset pointers.
 * Direction is ((aim + 0x10) & 0xe0) / 16; HFlip adds 16 to X/pose indexing.
 * Attack flag 4 delegates offsets to shared geometry after pose selection.
 * Otherwise CA must be the byte column offset 0 or 4; there are no guards.
 */
MineCartPlayer_ApplyDownTrackAttackPoseDescriptor:
    move.b  playerWeaponAimAngle(a5), d0
    addi.b  #0x10, d0
    andi.w  #0xe0, d0
    asr.w  #0x4, d0
    move.b  recTileAttributes(a5), d1
    andi.w  #1<<VDP_TileHFlipHighByteBit, d1
    lsl.w  #0x1, d1
    add.w  d0, d1
    move.w  MineCartPlayer_DownTrackAttackPoseTable(pc, d1.w), playerRequestedPose(a5)
    btst  #PlayerAttack_AimMovedBit, playerAttackFlags(a5)
    beq.opt  MineCartPlayer_ApplyDownTrackAttackPoseDescriptor.apply_offsets
    jmp  PlayerPost_UpdateFrameGeometry.l
MineCartPlayer_ApplyDownTrackAttackPoseDescriptor.apply_offsets:
    move.w  playerShotVariant(a5), d2
    movea.l  MineCartPlayer_DownTrackAttackFrameOffsetYPointers(pc, d2.w), a0
    move.w  (a0, d0.w), playerFrameOffsetY(a5)
    movea.l  MineCartPlayer_DownTrackAttackFrameOffsetXPointers(pc, d2.w), a0
    move.w  (a0, d1.w), playerFrameOffsetX(a5)
    rts

MineCartPlayer_DownTrackAttackPoseTable:
/*
 * Eight directions, then the same eight for the flipped facing.
 */
    .2byte  PlayerPose_CartDownTrackAimHorizontal,PlayerPose_CartDownTrackAimDownDiagonal,PlayerPose_CartDownTrackAimDown,PlayerPose_CartDownTrackAimDownDiagonal
    .2byte  PlayerPose_CartDownTrackAimHorizontal,PlayerPose_CartDownTrackAimUpDiagonal,PlayerPose_CartDownTrackAimUp,PlayerPose_CartDownTrackAimUpDiagonal
    .2byte  PlayerPose_CartDownTrackFlippedAimHorizontal,PlayerPose_CartDownTrackFlippedAimDownDiagonal,PlayerPose_CartDownTrackFlippedAimDown,PlayerPose_CartDownTrackFlippedAimDownDiagonal
    .2byte  PlayerPose_CartDownTrackFlippedAimHorizontal,PlayerPose_CartDownTrackFlippedAimUpDiagonal,PlayerPose_CartDownTrackFlippedAimUp,PlayerPose_CartDownTrackFlippedAimUpDiagonal

MineCartPlayer_DownTrackAttackFrameOffsetXPointers:
    .4byte  MineCartPlayer_DownTrackAttackFrameOffsetX_FreeAim
    .4byte  MineCartPlayer_DownTrackAttackFrameOffsetX_FixedAim
MineCartPlayer_DownTrackAttackFrameOffsetYPointers:
    .4byte  MineCartPlayer_DownTrackAttackFrameOffsetY_FreeAim
    .4byte  MineCartPlayer_DownTrackAttackFrameOffsetY_FixedAim

MineCartPlayer_DownTrackAttackFrameOffsetY_FreeAim:
    .2byte  0xFFFB,0x0006,0x0010,0x0006,0xFFFB,0xFFEC,0xFFE2,0xFFEC
MineCartPlayer_DownTrackAttackFrameOffsetX_FreeAim:
    .2byte  0x0016,0x0010,0x0002,0xFFF0,0xFFEA,0xFFF0,0xFFF6,0x0010
    .2byte  0x0016,0x0010,0xFFFE,0xFFF0,0xFFEA,0xFFF0,0x000A,0x0010
MineCartPlayer_DownTrackAttackFrameOffsetY_FixedAim:
    .2byte  0xFFFB,0x0008,0x0010,0x0008,0xFFFB,0xFFE9,0xFFE4,0xFFE9
MineCartPlayer_DownTrackAttackFrameOffsetX_FixedAim:
    .2byte  0x001A,0x0014,0x0006,0xFFEC,0xFFE6,0xFFEE,0xFFF8,0x0012
    .2byte  0x001A,0x0014,0xFFFA,0xFFEC,0xFFE6,0xFFEE,0x0008,0x0012

MineCartPlayer_AnimateDownTrackGroundedMotionPhaseAt14:
    jsr  PlayerAnimation_SelectFromInput.l
    bsr.opt  MineCartPlayer_SelectPose34Or44
    bsr.w  MineCartPlayer_SnapHorizontalVelocityFromPad
    move.l  MineCartLinkedMotionX.w, playerLinkedMotionX(a5)
    rts

MineCartPlayer_SelectPose34Or44:
    btst  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    bne.opt  MineCartPlayer_SelectPose34Or44.flipped
    move.w  #PlayerPose_CartDownTrackGroundedMotion, playerRequestedPose(a5)
    rts
MineCartPlayer_SelectPose34Or44.flipped:
    move.w  #PlayerPose_CartDownTrackFlippedGroundedMotion, playerRequestedPose(a5)
    rts

MineCartPlayer_AnimateDownTrackMovingAttackPhaseAt18:
    bsr.opt  MineCartPlayer_SelectDownTrackMovingAttackPose
    move.l  MineCartLinkedMotionX.w, playerLinkedMotionX(a5)
    rts

/*
 * Moving fire uses inline offsets rather than the direction descriptor.
 * HFlip selects pose/X sign; any nonzero shot variant uses alternate offsets.
 */
MineCartPlayer_SelectDownTrackMovingAttackPose:
    btst  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    bne.opt  MineCartPlayer_SelectDownTrackMovingAttackPose.flipped
    move.w  #PlayerPose_CartDownTrackMovingAttack, playerRequestedPose(a5)
    tst.w  playerShotVariant(a5)
    bne.opt  MineCartPlayer_SelectDownTrackMovingAttackPose.offsets_alt
    move.w  #0x1c, playerFrameOffsetX(a5)
    move.w  #0x2, playerFrameOffsetY(a5)
    rts
MineCartPlayer_SelectDownTrackMovingAttackPose.offsets_alt:
    move.w  #0x1d, playerFrameOffsetX(a5)
    move.w  #0xffff, playerFrameOffsetY(a5)
    rts
MineCartPlayer_SelectDownTrackMovingAttackPose.flipped:
    move.w  #PlayerPose_CartDownTrackFlippedMovingAttack, playerRequestedPose(a5)
    tst.w  playerShotVariant(a5)
    bne.opt  MineCartPlayer_SelectDownTrackMovingAttackPose.offsets_alt2
    move.w  #0xffe4, playerFrameOffsetX(a5)
    move.w  #0x2, playerFrameOffsetY(a5)
    rts
MineCartPlayer_SelectDownTrackMovingAttackPose.offsets_alt2:
    move.w  #0xffe3, playerFrameOffsetX(a5)
    move.w  #0xffff, playerFrameOffsetY(a5)
    rts

MineCartPlayer_AnimateDownTrackTravelPhaseAt08:
    jsr  PlayerAnimation_SelectFromInput.l
    bsr.opt  MineCartPlayer_SelectPose36Or46
    bsr.w  MineCartPlayer_AccelerateHorizontalToFixedLimit
    bsr.w  MineCartPlayer_AccelerateVerticalToLoaderLimit

MineCartPlayer_AnimateDamageKnockbackVerticalDriftPhaseAt84:
    addi.l  #0x5000, recMotionY(a5)
    rts

MineCartPlayer_SelectPose36Or46:
    btst  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    bne.opt  MineCartPlayer_SelectPose36Or46.flipped
    move.w  #PlayerPose_CartDownTrackTravel, playerRequestedPose(a5)
    rts
MineCartPlayer_SelectPose36Or46.flipped:
    move.w  #PlayerPose_CartDownTrackFlippedTravel, playerRequestedPose(a5)
    rts

MineCartPlayer_AnimateDownTrackAttackTransitionPhaseAt10:
    bsr.opt  MineCartPlayer_ApplyDownTrackAttackTransitionPoseDescriptor
    addi.l  #0x5000, recMotionY(a5)
    rts

MineCartPlayer_ApplyDownTrackAttackTransitionPoseDescriptor:
    move.b  playerWeaponAimAngle(a5), d0
    addi.b  #0x10, d0
    andi.w  #0xe0, d0
    asr.w  #0x4, d0
    move.b  recTileAttributes(a5), d1
    andi.w  #1<<VDP_TileHFlipHighByteBit, d1
    lsl.w  #0x1, d1
    add.w  d0, d1
    move.w  MineCartPlayer_DownTrackAttackTransitionPoseTable(pc, d1.w), playerRequestedPose(a5)
    btst  #PlayerAttack_AimMovedBit, playerAttackFlags(a5)
    beq.opt  MineCartPlayer_ApplyDownTrackAttackTransitionPoseDescriptor.apply_offsets
    jmp  PlayerPost_UpdateFrameGeometry.l
MineCartPlayer_ApplyDownTrackAttackTransitionPoseDescriptor.apply_offsets:
    move.w  playerShotVariant(a5), d2
    movea.l  MineCartPlayer_DownTrackAttackTransitionFrameOffsetYPointers(pc, d2.w), a0
    move.w  (a0, d0.w), playerFrameOffsetY(a5)
    movea.l  MineCartPlayer_DownTrackAttackTransitionFrameOffsetXPointers(pc, d2.w), a0
    move.w  (a0, d1.w), playerFrameOffsetX(a5)
    rts

MineCartPlayer_DownTrackAttackTransitionPoseTable:
/*
 * Eight directions, then the same eight for the flipped facing.
 */
    .2byte  PlayerPose_CartDownTrackTransitionAimHorizontal,PlayerPose_CartDownTrackTransitionAimDownDiagonal,PlayerPose_CartDownTrackTransitionAimDown,PlayerPose_CartDownTrackTransitionAimDownDiagonal
    .2byte  PlayerPose_CartDownTrackTransitionAimHorizontal,PlayerPose_CartDownTrackTransitionAimUpDiagonal,PlayerPose_CartDownTrackTransitionAimUp,PlayerPose_CartDownTrackTransitionAimUpDiagonal
    .2byte  PlayerPose_CartDownTrackFlippedTransitionAimHorizontal,PlayerPose_CartDownTrackFlippedTransitionAimDownDiagonal,PlayerPose_CartDownTrackFlippedTransitionAimDown,PlayerPose_CartDownTrackFlippedTransitionAimDownDiagonal
    .2byte  PlayerPose_CartDownTrackFlippedTransitionAimHorizontal,PlayerPose_CartDownTrackFlippedTransitionAimUpDiagonal,PlayerPose_CartDownTrackFlippedTransitionAimUp,PlayerPose_CartDownTrackFlippedTransitionAimUpDiagonal

MineCartPlayer_DownTrackAttackTransitionFrameOffsetXPointers:
    .4byte  MineCartPlayer_DownTrackAttackTransitionFrameOffsetX_FreeAim
    .4byte  MineCartPlayer_DownTrackAttackTransitionFrameOffsetX_FixedAim
MineCartPlayer_DownTrackAttackTransitionFrameOffsetYPointers:
    .4byte  MineCartPlayer_DownTrackAttackTransitionFrameOffsetY_FreeAim
    .4byte  MineCartPlayer_DownTrackAttackTransitionFrameOffsetY_FixedAim

MineCartPlayer_DownTrackAttackTransitionFrameOffsetY_FreeAim:
    .2byte  0xFFF9,0x0004,0x000E,0x0004,0xFFF9,0xFFEA,0xFFE0,0xFFEA
MineCartPlayer_DownTrackAttackTransitionFrameOffsetX_FreeAim:
    .2byte  0x0016,0x0010,0x0002,0xFFF0,0xFFEA,0xFFF0,0xFFF6,0x0010
    .2byte  0x0016,0x0010,0xFFFE,0xFFF0,0xFFEA,0xFFF0,0x000A,0x0010
MineCartPlayer_DownTrackAttackTransitionFrameOffsetY_FixedAim:
    .2byte  0xFFFB,0x0008,0x0010,0x0008,0xFFFB,0xFFE9,0xFFE4,0xFFE9
MineCartPlayer_DownTrackAttackTransitionFrameOffsetX_FixedAim:
    .2byte  0x001A,0x0014,0x0006,0xFFEC,0xFFE6,0xFFEE,0xFFF8,0x0012
    .2byte  0x001A,0x0014,0xFFFA,0xFFEC,0xFFE6,0xFFEE,0x0008,0x0012

MineCartPlayer_AnimateLowSlideDownTrackPhaseAt64:
    jsr  PlayerPost_DecelerateHorizontalMotionFast.l
    rts

MineCartPlayer_AnimateDownAndAlongTransitionPhaseAt1C:
    jsr  PlayerAnimation_SelectFromInput.l
    bsr.w  MineCartPlayer_SelectPose2EOr3E
    bsr.w  MineCartPlayer_SnapHorizontalVelocityFromPad

MineCartPlayer_AnimateDamageHaltLinkedMotionXPhaseAt78:
    move.l  MineCartLinkedMotionX.w, playerLinkedMotionX(a5)
    rts

MineCartPlayer_AnimateDownAndAlongAttackPhaseAt24:
    bsr.opt  MineCartPlayer_ApplyDownAndAlongAttackPoseDescriptor
    tst.w  playerShotVariant(a5)
    bne.opt  MineCartPlayer_AnimateDownAndAlongAttackPhaseAt24.store_linked_motion
    bsr.w  MineCartPlayer_SnapHorizontalVelocityFromPad
MineCartPlayer_AnimateDownAndAlongAttackPhaseAt24.store_linked_motion:
    move.l  MineCartLinkedMotionX.w, playerLinkedMotionX(a5)
    rts

MineCartPlayer_ApplyDownAndAlongAttackPoseDescriptor:
    move.b  playerWeaponAimAngle(a5), d0
    addi.b  #0x10, d0
    andi.w  #0xe0, d0
    asr.w  #0x4, d0
    move.b  recTileAttributes(a5), d1
    andi.w  #1<<VDP_TileHFlipHighByteBit, d1
    lsl.w  #0x1, d1
    add.w  d0, d1
    move.w  MineCartPlayer_DownAndAlongAttackPoseTable(pc, d1.w), playerRequestedPose(a5)
    btst  #PlayerAttack_AimMovedBit, playerAttackFlags(a5)
    beq.opt  MineCartPlayer_ApplyDownAndAlongAttackPoseDescriptor.apply_offsets
    jmp  PlayerPost_UpdateFrameGeometry.l
MineCartPlayer_ApplyDownAndAlongAttackPoseDescriptor.apply_offsets:
    move.w  playerShotVariant(a5), d2
    movea.l  MineCartPlayer_DownAndAlongAttackFrameOffsetYPointers(pc, d2.w), a0
    move.w  (a0, d0.w), playerFrameOffsetY(a5)
    movea.l  MineCartPlayer_DownAndAlongAttackFrameOffsetXPointers(pc, d2.w), a0
    move.w  (a0, d1.w), playerFrameOffsetX(a5)
    rts

MineCartPlayer_DownAndAlongAttackPoseTable:
/*
 * Eight directions, then the same eight for the flipped facing.
 */
    .2byte  PlayerPose_CartDownTrackAimHorizontal,PlayerPose_CartDownTrackAimUpDiagonal,PlayerPose_CartDownTrackAimUp,PlayerPose_CartDownTrackAimUpDiagonal
    .2byte  PlayerPose_CartDownTrackAimHorizontal,PlayerPose_CartDownTrackAimDownDiagonal,PlayerPose_CartDownTrackAimDown,PlayerPose_CartDownTrackAimDownDiagonal
    .2byte  PlayerPose_CartDownTrackFlippedAimHorizontal,PlayerPose_CartDownTrackFlippedAimUpDiagonal,PlayerPose_CartDownTrackFlippedAimUp,PlayerPose_CartDownTrackFlippedAimUpDiagonal
    .2byte  PlayerPose_CartDownTrackFlippedAimHorizontal,PlayerPose_CartDownTrackFlippedAimDownDiagonal,PlayerPose_CartDownTrackFlippedAimDown,PlayerPose_CartDownTrackFlippedAimDownDiagonal

MineCartPlayer_DownAndAlongAttackFrameOffsetXPointers:
    .4byte  MineCartPlayer_DownAndAlongAttackFrameOffsetX_FreeAim
    .4byte  MineCartPlayer_DownAndAlongAttackFrameOffsetX_FixedAim
MineCartPlayer_DownAndAlongAttackFrameOffsetYPointers:
    .4byte  MineCartPlayer_DownAndAlongAttackFrameOffsetY_FreeAim
    .4byte  MineCartPlayer_DownAndAlongAttackFrameOffsetY_FixedAim

MineCartPlayer_DownAndAlongAttackFrameOffsetY_FreeAim:
    .2byte  0x0005,0x0014,0x001E,0x0014,0x0005,0xFFFA,0xFFF0,0xFFFA
MineCartPlayer_DownAndAlongAttackFrameOffsetX_FreeAim:
    .2byte  0x0016,0x0010,0xFFF6,0xFFF0,0xFFEA,0xFFF0,0x0002,0x0010
    .2byte  0x0016,0x0010,0x000A,0xFFF0,0xFFEA,0xFFF0,0xFFFE,0x0010
MineCartPlayer_DownAndAlongAttackFrameOffsetY_FixedAim:
    .2byte  0x0005,0x0017,0x001C,0x0017,0x0005,0xFFF8,0xFFF0,0xFFF8
MineCartPlayer_DownAndAlongAttackFrameOffsetX_FixedAim:
    .2byte  0x001A,0x0012,0xFFF8,0xFFEE,0xFFE6,0xFFEC,0x0006,0x0014
    .2byte  0x001A,0x0012,0x0008,0xFFEE,0xFFE6,0xFFEC,0x0006,0x0014

MineCartPlayer_AnimateDownAndAlongGroundedMotionPhaseAt2C:
    jsr  PlayerAnimation_SelectFromInput.l
    bsr.w  MineCartPlayer_SelectPose34Or44
    bsr.w  MineCartPlayer_SnapHorizontalVelocityFromPad
    move.l  MineCartLinkedMotionX.w, playerLinkedMotionX(a5)
    rts

MineCartPlayer_AnimateDownAndAlongMovingAttackPhaseAt30:
    bsr.opt  MineCartPlayer_SelectDownAndAlongMovingAttackPose
    move.l  MineCartLinkedMotionX.w, playerLinkedMotionX(a5)
    rts

MineCartPlayer_SelectDownAndAlongMovingAttackPose:
    btst  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    bne.opt  MineCartPlayer_SelectDownAndAlongMovingAttackPose.flipped
    move.w  #PlayerPose_CartDownTrackMovingAttack, playerRequestedPose(a5)
    tst.w  playerShotVariant(a5)
    bne.opt  MineCartPlayer_SelectDownAndAlongMovingAttackPose.offsets_alt
    move.w  #0x1c, playerFrameOffsetX(a5)
    move.w  #0xfffe, playerFrameOffsetY(a5)
    rts
MineCartPlayer_SelectDownAndAlongMovingAttackPose.offsets_alt:
    move.w  #0x1c, playerFrameOffsetX(a5)
    move.w  #0x1, playerFrameOffsetY(a5)
    rts
MineCartPlayer_SelectDownAndAlongMovingAttackPose.flipped:
    move.w  #PlayerPose_CartDownTrackFlippedMovingAttack, playerRequestedPose(a5)
    tst.w  playerShotVariant(a5)
    bne.opt  MineCartPlayer_SelectDownAndAlongMovingAttackPose.offsets_alt2
    move.w  #0xffe4, playerFrameOffsetX(a5)
    move.w  #0xfffe, playerFrameOffsetY(a5)
    rts
MineCartPlayer_SelectDownAndAlongMovingAttackPose.offsets_alt2:
    move.w  #0xffe4, playerFrameOffsetX(a5)
    move.w  #0x1, playerFrameOffsetY(a5)
    rts

MineCartPlayer_AnimateDownAndAlongTravelPhaseAt20:
    jsr  PlayerAnimation_SelectFromInput.l
    bsr.w  MineCartPlayer_SelectPose36Or46
    bsr.w  MineCartPlayer_AccelerateHorizontalToFixedLimit
    bsr.w  MineCartPlayer_AccelerateVerticalToLoaderLimit

MineCartPlayer_AnimateDamageKnockbackVerticalDriftPhaseAt88:
    subi.l  #0x5000, recMotionY(a5)
    rts

MineCartPlayer_AnimateDownAndAlongAttackTransitionPhaseAt28:
    bsr.opt  MineCartPlayer_ApplyDownAndAlongAttackTransitionPoseDescriptor
    subi.l  #0x5000, recMotionY(a5)
    rts

MineCartPlayer_ApplyDownAndAlongAttackTransitionPoseDescriptor:
    move.b  playerWeaponAimAngle(a5), d0
    addi.b  #0x10, d0
    andi.w  #0xe0, d0
    asr.w  #0x4, d0
    move.b  recTileAttributes(a5), d1
    andi.w  #1<<VDP_TileHFlipHighByteBit, d1
    lsl.w  #0x1, d1
    add.w  d0, d1
    move.w  MineCartPlayer_DownAndAlongAttackTransitionPoseTable(pc, d1.w), playerRequestedPose(a5)
    btst  #PlayerAttack_AimMovedBit, playerAttackFlags(a5)
    beq.opt  MineCartPlayer_ApplyDownAndAlongAttackTransitionPoseDescriptor.apply_offsets
    jmp  PlayerPost_UpdateFrameGeometry.l
MineCartPlayer_ApplyDownAndAlongAttackTransitionPoseDescriptor.apply_offsets:
    move.w  playerShotVariant(a5), d2
    movea.l  MineCartPlayer_DownAndAlongAttackTransitionFrameOffsetYPointers(pc, d2.w), a0
    move.w  (a0, d0.w), playerFrameOffsetY(a5)
    movea.l  MineCartPlayer_DownAndAlongAttackTransitionFrameOffsetXPointers(pc, d2.w), a0
    move.w  (a0, d1.w), playerFrameOffsetX(a5)
    rts

MineCartPlayer_DownAndAlongAttackTransitionPoseTable:
/*
 * Eight directions, then the same eight for the flipped facing.
 */
    .2byte  PlayerPose_CartDownTrackTransitionAimHorizontal,PlayerPose_CartDownTrackTransitionAimUpDiagonal,PlayerPose_CartDownTrackTransitionAimUp,PlayerPose_CartDownTrackTransitionAimUpDiagonal
    .2byte  PlayerPose_CartDownTrackTransitionAimHorizontal,PlayerPose_CartDownTrackTransitionAimDownDiagonal,PlayerPose_CartDownTrackTransitionAimDown,PlayerPose_CartDownTrackTransitionAimDownDiagonal
    .2byte  PlayerPose_CartDownTrackFlippedTransitionAimHorizontal,PlayerPose_CartDownTrackFlippedTransitionAimUpDiagonal,PlayerPose_CartDownTrackFlippedTransitionAimUp,PlayerPose_CartDownTrackFlippedTransitionAimUpDiagonal
    .2byte  PlayerPose_CartDownTrackFlippedTransitionAimHorizontal,PlayerPose_CartDownTrackFlippedTransitionAimDownDiagonal,PlayerPose_CartDownTrackFlippedTransitionAimDown,PlayerPose_CartDownTrackFlippedTransitionAimDownDiagonal

MineCartPlayer_DownAndAlongAttackTransitionFrameOffsetXPointers:
    .4byte  MineCartPlayer_DownAndAlongAttackTransitionFrameOffsetX_FreeAim
    .4byte  MineCartPlayer_DownAndAlongAttackTransitionFrameOffsetX_FixedAim
MineCartPlayer_DownAndAlongAttackTransitionFrameOffsetYPointers:
    .4byte  MineCartPlayer_DownAndAlongAttackTransitionFrameOffsetY_FreeAim
    .4byte  MineCartPlayer_DownAndAlongAttackTransitionFrameOffsetY_FixedAim

MineCartPlayer_DownAndAlongAttackTransitionFrameOffsetY_FreeAim:
    .2byte  0x0007,0x0016,0x0020,0x0016,0x0007,0xFFFC,0xFFF2,0xFFFC
MineCartPlayer_DownAndAlongAttackTransitionFrameOffsetX_FreeAim:
    .2byte  0x0016,0x0010,0xFFF6,0xFFF0,0xFFEA,0xFFF0,0x0002,0x0010
    .2byte  0x0016,0x0010,0x000A,0xFFF0,0xFFEA,0xFFF0,0xFFFE,0x0010
MineCartPlayer_DownAndAlongAttackTransitionFrameOffsetY_FixedAim:
    .2byte  0x0005,0x0017,0x001C,0x0017,0x0005,0xFFF8,0xFFF0,0xFFF8
MineCartPlayer_DownAndAlongAttackTransitionFrameOffsetX_FixedAim:
    .2byte  0x001A,0x0012,0xFFF8,0xFFEE,0xFFE6,0xFFEC,0x0006,0x0014
    .2byte  0x001A,0x0012,0x0008,0xFFEE,0xFFE6,0xFFEC,0x0006,0x0014

MineCartPlayer_AnimateLowSlideDownAndAlongPhaseAt68:
    jmp  PlayerPost_DecelerateHorizontalMotionFast.l

MineCartPlayer_AnimateBackTrackTransitionPhaseAt34:
    jsr  PlayerAnimation_SelectFromInput.l
    bsr.opt  MineCartPlayer_SelectPose5EOr4E
    bsr.w  MineCartPlayer_SnapVerticalVelocityFromPad

MineCartPlayer_AnimateDamageHaltLinkedMotionYPhaseAt7C:
    move.l  MineCartLinkedMotionY.w, playerLinkedMotionY(a5)
    rts

MineCartPlayer_SelectPose5EOr4E:
    btst  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    bne.opt  MineCartPlayer_SelectPose5EOr4E.flipped
    move.w  #PlayerPose_CartBackTrackRest, playerRequestedPose(a5)
    rts
MineCartPlayer_SelectPose5EOr4E.flipped:
    move.w  #PlayerPose_CartAlongUpRest, playerRequestedPose(a5)
    rts

MineCartPlayer_AnimateBackTrackAttackPhaseAt3C:
    bsr.opt  MineCartPlayer_ApplyBackTrackAttackPoseDescriptor
    tst.w  playerShotVariant(a5)
    bne.opt  MineCartPlayer_AnimateBackTrackAttackPhaseAt3C.store_linked_motion
    bsr.w  MineCartPlayer_SnapVerticalVelocityFromPad
MineCartPlayer_AnimateBackTrackAttackPhaseAt3C.store_linked_motion:
    move.l  MineCartLinkedMotionY.w, playerLinkedMotionY(a5)
    rts

MineCartPlayer_ApplyBackTrackAttackPoseDescriptor:
    move.b  playerWeaponAimAngle(a5), d0
    addi.b  #0x10, d0
    andi.w  #0xe0, d0
    asr.w  #0x4, d0
    move.b  recTileAttributes(a5), d1
    andi.w  #1<<VDP_TileHFlipHighByteBit, d1
    lsl.w  #0x1, d1
    add.w  d0, d1
    move.w  MineCartPlayer_BackTrackAttackPoseTable(pc, d1.w), playerRequestedPose(a5)
    btst  #PlayerAttack_AimMovedBit, playerAttackFlags(a5)
    beq.opt  MineCartPlayer_ApplyBackTrackAttackPoseDescriptor.apply_offsets
    jmp  PlayerPost_UpdateFrameGeometry.l
MineCartPlayer_ApplyBackTrackAttackPoseDescriptor.apply_offsets:
    move.w  playerShotVariant(a5), d2
    movea.l  MineCartPlayer_BackTrackAttackFrameOffsetYPointers(pc, d2.w), a0
    move.w  (a0, d0.w), playerFrameOffsetY(a5)
    movea.l  MineCartPlayer_BackTrackAttackFrameOffsetXPointers(pc, d2.w), a0
    move.w  (a0, d1.w), playerFrameOffsetX(a5)
    rts

MineCartPlayer_BackTrackAttackPoseTable:
/*
 * Eight directions, then the same eight for the flipped facing.
 */
    .2byte  PlayerPose_CartBackTrackAimHorizontal,PlayerPose_CartBackTrackAimDownDiagonal,PlayerPose_CartBackTrackAimDown,PlayerPose_CartBackTrackAimDownDiagonal
    .2byte  PlayerPose_CartBackTrackAimHorizontal,PlayerPose_CartBackTrackAimUpDiagonal,PlayerPose_CartBackTrackAimUp,PlayerPose_CartBackTrackAimUpDiagonal
    .2byte  PlayerPose_CartAlongUpAimHorizontal,PlayerPose_CartAlongUpAimDownDiagonal,PlayerPose_CartAlongUpAimDown,PlayerPose_CartAlongUpAimDownDiagonal
    .2byte  PlayerPose_CartAlongUpAimHorizontal,PlayerPose_CartAlongUpAimUpDiagonal,PlayerPose_CartAlongUpAimUp,PlayerPose_CartAlongUpAimUpDiagonal

MineCartPlayer_BackTrackAttackFrameOffsetXPointers:
    .4byte  MineCartPlayer_BackTrackAttackFrameOffsetX_FreeAim
    .4byte  MineCartPlayer_BackTrackAttackFrameOffsetX_FixedAim
MineCartPlayer_BackTrackAttackFrameOffsetYPointers:
    .4byte  MineCartPlayer_BackTrackAttackFrameOffsetY_FreeAim
    .4byte  MineCartPlayer_BackTrackAttackFrameOffsetY_FixedAim

MineCartPlayer_BackTrackAttackFrameOffsetY_FreeAim:
    .2byte  0xFFFB,0x0006,0x0010,0x0006,0xFFFB,0xFFEC,0xFFE2,0xFFEC
MineCartPlayer_BackTrackAttackFrameOffsetX_FreeAim:
    .2byte  0x0016,0x0010,0x0002,0xFFF0,0xFFEA,0xFFF0,0xFFF6,0x0010
    .2byte  0x0016,0x0010,0xFFFE,0xFFF0,0xFFEA,0xFFF0,0x000A,0x0010
MineCartPlayer_BackTrackAttackFrameOffsetY_FixedAim:
    .2byte  0xFFFB,0x0008,0x0010,0x0008,0xFFFB,0xFFE9,0xFFE4,0xFFE9
MineCartPlayer_BackTrackAttackFrameOffsetX_FixedAim:
    .2byte  0x001A,0x0014,0x0002,0xFFEC,0xFFE6,0xFFEE,0xFFF8,0x0012
    .2byte  0x001A,0x0014,0xFFFE,0xFFEC,0xFFE6,0xFFEE,0x0008,0x0012

MineCartPlayer_AnimateBackTrackGroundedMotionPhaseAt44:
    jsr  PlayerAnimation_SelectFromInput.l
    bsr.opt  MineCartPlayer_SelectPose64Or54
    bsr.w  MineCartPlayer_SnapVerticalVelocityFromPad
    move.l  MineCartLinkedMotionY.w, playerLinkedMotionY(a5)
    rts

MineCartPlayer_SelectPose64Or54:
    btst  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    bne.opt  MineCartPlayer_SelectPose64Or54.flipped
    move.w  #PlayerPose_CartBackTrackGroundedMotion, playerRequestedPose(a5)
    rts
MineCartPlayer_SelectPose64Or54.flipped:
    move.w  #PlayerPose_CartAlongUpGroundedMotion, playerRequestedPose(a5)
    rts

MineCartPlayer_AnimateBackTrackMovingAttackPhaseAt48:
    bsr.opt  MineCartPlayer_SelectBackTrackMovingAttackPose
    move.l  MineCartLinkedMotionY.w, playerLinkedMotionY(a5)
    rts

MineCartPlayer_SelectBackTrackMovingAttackPose:
    btst  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    bne.opt  MineCartPlayer_SelectBackTrackMovingAttackPose.flipped
    move.w  #PlayerPose_CartDownTrackFlippedMovingAttack, playerRequestedPose(a5)
    tst.w  playerShotVariant(a5)
    bne.opt  MineCartPlayer_SelectBackTrackMovingAttackPose.offsets_alt
    move.w  #0x1d, playerFrameOffsetX(a5)
    move.w  #0x3, playerFrameOffsetY(a5)
    rts
MineCartPlayer_SelectBackTrackMovingAttackPose.offsets_alt:
    move.w  #0x1d, playerFrameOffsetX(a5)
    move.w  #0x1, playerFrameOffsetY(a5)
    rts
MineCartPlayer_SelectBackTrackMovingAttackPose.flipped:
    move.w  #PlayerPose_CartDownTrackMovingAttack, playerRequestedPose(a5)
    tst.w  playerShotVariant(a5)
    bne.opt  MineCartPlayer_SelectBackTrackMovingAttackPose.offsets_alt2
    move.w  #0xffe3, playerFrameOffsetX(a5)
    move.w  #0x3, playerFrameOffsetY(a5)
    rts
MineCartPlayer_SelectBackTrackMovingAttackPose.offsets_alt2:
    move.w  #0xffe3, playerFrameOffsetX(a5)
    move.w  #0x1, playerFrameOffsetY(a5)
    rts

MineCartPlayer_AnimateBackTrackTravelPhaseAt38:
    jsr  PlayerAnimation_SelectFromInput.l
    bsr.opt  MineCartPlayer_SelectPose66Or56
    bsr.w  MineCartPlayer_AccelerateVerticalToFixedLimit
    bsr.w  MineCartPlayer_AccelerateHorizontalToLoaderLimit

MineCartPlayer_AnimateDamageKnockbackHorizontalDriftPhaseAt8C:
    addi.l  #0x5000, recMotionX(a5)
    rts

MineCartPlayer_SelectPose66Or56:
    btst  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    bne.opt  MineCartPlayer_SelectPose66Or56.flipped
    move.w  #PlayerPose_CartBackTrackTravel, playerRequestedPose(a5)
    rts
MineCartPlayer_SelectPose66Or56.flipped:
    move.w  #PlayerPose_CartAlongUpTravel, playerRequestedPose(a5)
    rts

MineCartPlayer_AnimateBackTrackAttackTransitionPhaseAt40:
    bsr.opt  MineCartPlayer_ApplyBackTrackAttackTransitionPoseDescriptor
    addi.l  #0x5000, recMotionX(a5)
    rts

MineCartPlayer_ApplyBackTrackAttackTransitionPoseDescriptor:
    move.b  playerWeaponAimAngle(a5), d0
    addi.b  #0x10, d0
    andi.w  #0xe0, d0
    asr.w  #0x4, d0
    move.b  recTileAttributes(a5), d1
    andi.w  #1<<VDP_TileHFlipHighByteBit, d1
    lsl.w  #0x1, d1
    add.w  d0, d1
    move.w  MineCartPlayer_BackTrackAttackTransitionPoseTable(pc, d1.w), playerRequestedPose(a5)
    btst  #PlayerAttack_AimMovedBit, playerAttackFlags(a5)
    beq.opt  MineCartPlayer_ApplyBackTrackAttackTransitionPoseDescriptor.apply_offsets
    jmp  PlayerPost_UpdateFrameGeometry.l
MineCartPlayer_ApplyBackTrackAttackTransitionPoseDescriptor.apply_offsets:
    move.w  playerShotVariant(a5), d2
    movea.l  MineCartPlayer_BackTrackAttackTransitionFrameOffsetYPointers(pc, d2.w), a0
    move.w  (a0, d0.w), playerFrameOffsetY(a5)
    movea.l  MineCartPlayer_BackTrackAttackTransitionFrameOffsetXPointers(pc, d2.w), a0
    move.w  (a0, d1.w), playerFrameOffsetX(a5)
    rts

MineCartPlayer_BackTrackAttackTransitionPoseTable:
/*
 * Eight directions, then the same eight for the flipped facing.
 */
    .2byte  PlayerPose_CartBackTrackTransitionAimHorizontal,PlayerPose_CartBackTrackTransitionAimDownDiagonal,PlayerPose_CartBackTrackTransitionAimDown,PlayerPose_CartBackTrackTransitionAimDownDiagonal
    .2byte  PlayerPose_CartBackTrackTransitionAimHorizontal,PlayerPose_CartBackTrackTransitionAimUpDiagonal,PlayerPose_CartBackTrackTransitionAimUp,PlayerPose_CartBackTrackTransitionAimUpDiagonal
    .2byte  PlayerPose_CartAlongUpTransitionAimHorizontal,PlayerPose_CartAlongUpTransitionAimDownDiagonal,PlayerPose_CartAlongUpTransitionAimDown,PlayerPose_CartAlongUpTransitionAimDownDiagonal
    .2byte  PlayerPose_CartAlongUpTransitionAimHorizontal,PlayerPose_CartAlongUpTransitionAimUpDiagonal,PlayerPose_CartAlongUpTransitionAimUp,PlayerPose_CartAlongUpTransitionAimUpDiagonal

MineCartPlayer_BackTrackAttackTransitionFrameOffsetXPointers:
    .4byte  MineCartPlayer_BackTrackAttackTransitionFrameOffsetX_FreeAim
    .4byte  MineCartPlayer_BackTrackAttackTransitionFrameOffsetX_FixedAim
MineCartPlayer_BackTrackAttackTransitionFrameOffsetYPointers:
    .4byte  MineCartPlayer_BackTrackAttackTransitionFrameOffsetY_FreeAim
    .4byte  MineCartPlayer_BackTrackAttackTransitionFrameOffsetY_FixedAim

MineCartPlayer_BackTrackAttackTransitionFrameOffsetY_FreeAim:
    .2byte  0xFFFB,0x0006,0x0010,0x0006,0xFFFB,0xFFEC,0xFFE2,0xFFEC
MineCartPlayer_BackTrackAttackTransitionFrameOffsetX_FreeAim:
    .2byte  0x0016,0x0010,0x0002,0xFFF0,0xFFEA,0xFFF0,0xFFF6,0x0010
    .2byte  0x0016,0x0010,0xFFFE,0xFFF0,0xFFEA,0xFFF0,0x000A,0x0010
MineCartPlayer_BackTrackAttackTransitionFrameOffsetY_FixedAim:
    .2byte  0xFFFB,0x0008,0x0010,0x0008,0xFFFB,0xFFE9,0xFFE4,0xFFE9
MineCartPlayer_BackTrackAttackTransitionFrameOffsetX_FixedAim:
    .2byte  0x001A,0x0014,0x0006,0xFFEC,0xFFE6,0xFFEE,0xFFF8,0x0012
    .2byte  0x001A,0x0014,0xFFFA,0xFFEC,0xFFE6,0xFFEE,0x0008,0x0012

MineCartPlayer_AnimateReservedNoOpPhaseAt6C:
    rts

MineCartPlayer_AnimateAlongUpTransitionPhaseAt4C:
    jsr  PlayerAnimation_SelectFromInput.l
    bsr.opt  MineCartPlayer_SelectPose4EOr5E
    bsr.w  MineCartPlayer_SnapVerticalVelocityFromPad

MineCartPlayer_AnimateDamageHaltLinkedMotionYPhaseAt80:
    move.l  MineCartLinkedMotionY.w, playerLinkedMotionY(a5)
    rts

MineCartPlayer_SelectPose4EOr5E:
    btst  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    bne.opt  MineCartPlayer_SelectPose4EOr5E.flipped
    move.w  #PlayerPose_CartAlongUpRest, playerRequestedPose(a5)
    rts
MineCartPlayer_SelectPose4EOr5E.flipped:
    move.w  #PlayerPose_CartBackTrackRest, playerRequestedPose(a5)
    rts

MineCartPlayer_AnimateAlongUpAttackPhaseAt54:
    bsr.opt  MineCartPlayer_ApplyAlongUpAttackPoseDescriptor
    tst.w  playerShotVariant(a5)
    bne.opt  MineCartPlayer_AnimateAlongUpAttackPhaseAt54.store_linked_motion
    bsr.w  MineCartPlayer_SnapVerticalVelocityFromPad
MineCartPlayer_AnimateAlongUpAttackPhaseAt54.store_linked_motion:
    move.l  MineCartLinkedMotionY.w, playerLinkedMotionY(a5)
    rts

MineCartPlayer_ApplyAlongUpAttackPoseDescriptor:
    move.b  playerWeaponAimAngle(a5), d0
    addi.b  #0x10, d0
    andi.w  #0xe0, d0
    asr.w  #0x4, d0
    move.b  recTileAttributes(a5), d1
    andi.w  #1<<VDP_TileHFlipHighByteBit, d1
    lsl.w  #0x1, d1
    add.w  d0, d1
    move.w  MineCartPlayer_AlongUpAttackPoseTable(pc, d1.w), playerRequestedPose(a5)
    btst  #PlayerAttack_AimMovedBit, playerAttackFlags(a5)
    beq.opt  MineCartPlayer_ApplyAlongUpAttackPoseDescriptor.apply_offsets
    jmp  PlayerPost_UpdateFrameGeometry.l
MineCartPlayer_ApplyAlongUpAttackPoseDescriptor.apply_offsets:
    move.w  playerShotVariant(a5), d2
    movea.l  MineCartPlayer_AlongUpAttackFrameOffsetYPointers(pc, d2.w), a0
    move.w  (a0, d0.w), playerFrameOffsetY(a5)
    movea.l  MineCartPlayer_AlongUpAttackFrameOffsetXPointers(pc, d2.w), a0
    move.w  (a0, d1.w), playerFrameOffsetX(a5)
    rts

MineCartPlayer_AlongUpAttackPoseTable:
/*
 * Eight directions, then the same eight for the flipped facing.
 */
    .2byte  PlayerPose_CartAlongUpAimHorizontal,PlayerPose_CartAlongUpAimDownDiagonal,PlayerPose_CartAlongUpAimDown,PlayerPose_CartAlongUpAimDownDiagonal
    .2byte  PlayerPose_CartAlongUpAimHorizontal,PlayerPose_CartAlongUpAimUpDiagonal,PlayerPose_CartAlongUpAimUp,PlayerPose_CartAlongUpAimUpDiagonal
    .2byte  PlayerPose_CartBackTrackAimHorizontal,PlayerPose_CartBackTrackAimDownDiagonal,PlayerPose_CartBackTrackAimDown,PlayerPose_CartBackTrackAimDownDiagonal
    .2byte  PlayerPose_CartBackTrackAimHorizontal,PlayerPose_CartBackTrackAimUpDiagonal,PlayerPose_CartBackTrackAimUp,PlayerPose_CartBackTrackAimUpDiagonal

MineCartPlayer_AlongUpAttackFrameOffsetXPointers:
    .4byte  MineCartPlayer_AlongUpAttackFrameOffsetX_FreeAim
    .4byte  MineCartPlayer_AlongUpAttackFrameOffsetX_FixedAim
MineCartPlayer_AlongUpAttackFrameOffsetYPointers:
    .4byte  MineCartPlayer_AlongUpAttackFrameOffsetY_FreeAim
    .4byte  MineCartPlayer_AlongUpAttackFrameOffsetY_FixedAim

MineCartPlayer_AlongUpAttackFrameOffsetY_FreeAim:
    .2byte  0xFFFB,0x0006,0x0010,0x0006,0xFFFB,0xFFEC,0xFFE2,0xFFEC
MineCartPlayer_AlongUpAttackFrameOffsetX_FreeAim:
    .2byte  0x0016,0x0010,0x0002,0xFFF0,0xFFEA,0xFFF0,0xFFF6,0x0010
    .2byte  0x0016,0x0010,0xFFFE,0xFFF0,0xFFEA,0xFFF0,0x000A,0x0010
MineCartPlayer_AlongUpAttackFrameOffsetY_FixedAim:
    .2byte  0xFFFB,0x0008,0x0010,0x0008,0xFFFB,0xFFE9,0xFFE4,0xFFE9
MineCartPlayer_AlongUpAttackFrameOffsetX_FixedAim:
    .2byte  0x001A,0x0014,0x0000,0xFFEC,0xFFE6,0xFFEE,0xFFF8,0x0012
    .2byte  0x001A,0x0014,0xFFFC,0xFFEC,0xFFE6,0xFFEE,0x0008,0x0012

MineCartPlayer_AnimateAlongUpGroundedMotionPhaseAt5C:
    jsr  PlayerAnimation_SelectFromInput.l
    bsr.opt  MineCartPlayer_SelectPose54Or64
    bsr.w  MineCartPlayer_SnapVerticalVelocityFromPad
    move.l  MineCartLinkedMotionY.w, playerLinkedMotionY(a5)
    rts

MineCartPlayer_SelectPose54Or64:
    btst  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    bne.opt  MineCartPlayer_SelectPose54Or64.flipped
    move.w  #PlayerPose_CartAlongUpGroundedMotion, playerRequestedPose(a5)
    rts
MineCartPlayer_SelectPose54Or64.flipped:
    move.w  #PlayerPose_CartBackTrackGroundedMotion, playerRequestedPose(a5)
    rts

MineCartPlayer_AnimateAlongUpMovingAttackPhaseAt60:
    bsr.opt  MineCartPlayer_SelectAlongUpMovingAttackPose
    move.l  MineCartLinkedMotionY.w, playerLinkedMotionY(a5)
    rts

MineCartPlayer_SelectAlongUpMovingAttackPose:
    btst  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    bne.opt  MineCartPlayer_SelectAlongUpMovingAttackPose.flipped
    move.w  #PlayerPose_CartDownTrackMovingAttack, playerRequestedPose(a5)
    tst.w  playerShotVariant(a5)
    bne.opt  MineCartPlayer_SelectAlongUpMovingAttackPose.offsets_alt
    move.w  #0x1d, playerFrameOffsetX(a5)
    move.w  #0x3, playerFrameOffsetY(a5)
    rts
MineCartPlayer_SelectAlongUpMovingAttackPose.offsets_alt:
    move.w  #0x1d, playerFrameOffsetX(a5)
    move.w  #0x1, playerFrameOffsetY(a5)
    rts
MineCartPlayer_SelectAlongUpMovingAttackPose.flipped:
    move.w  #PlayerPose_CartDownTrackFlippedMovingAttack, playerRequestedPose(a5)
    tst.w  playerShotVariant(a5)
    bne.opt  MineCartPlayer_SelectAlongUpMovingAttackPose.offsets_alt2
    move.w  #0xffe3, playerFrameOffsetX(a5)
    move.w  #0x3, playerFrameOffsetY(a5)
    rts
MineCartPlayer_SelectAlongUpMovingAttackPose.offsets_alt2:
    move.w  #0xffe3, playerFrameOffsetX(a5)
    move.w  #0x1, playerFrameOffsetY(a5)
    rts

MineCartPlayer_AnimateAlongUpTravelPhaseAt50:
    jsr  PlayerAnimation_SelectFromInput.l
    bsr.opt  MineCartPlayer_SelectPose56Or66
    bsr.w  MineCartPlayer_AccelerateVerticalToFixedLimit
    bsr.w  MineCartPlayer_AccelerateHorizontalToLoaderLimit

MineCartPlayer_AnimateDamageKnockbackHorizontalDriftPhaseAt90:
    subi.l  #0x5000, recMotionX(a5)
    rts

MineCartPlayer_SelectPose56Or66:
    btst  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    bne.opt  MineCartPlayer_SelectPose56Or66.flipped
    move.w  #PlayerPose_CartAlongUpTravel, playerRequestedPose(a5)
    rts
MineCartPlayer_SelectPose56Or66.flipped:
    move.w  #PlayerPose_CartBackTrackTravel, playerRequestedPose(a5)
    rts

MineCartPlayer_AnimateAlongUpAttackTransitionPhaseAt58:
    bsr.opt  MineCartPlayer_ApplyAlongUpAttackTransitionPoseDescriptor
    subi.l  #0x5000, recMotionX(a5)
    rts

MineCartPlayer_ApplyAlongUpAttackTransitionPoseDescriptor:
    move.b  playerWeaponAimAngle(a5), d0
    addi.b  #0x10, d0
    andi.w  #0xe0, d0
    asr.w  #0x4, d0
    move.b  recTileAttributes(a5), d1
    andi.w  #1<<VDP_TileHFlipHighByteBit, d1
    lsl.w  #0x1, d1
    add.w  d0, d1
    move.w  MineCartPlayer_AlongUpAttackTransitionPoseTable(pc, d1.w), playerRequestedPose(a5)
    btst  #PlayerAttack_AimMovedBit, playerAttackFlags(a5)
    beq.opt  MineCartPlayer_ApplyAlongUpAttackTransitionPoseDescriptor.apply_offsets
    jmp  PlayerPost_UpdateFrameGeometry.l
MineCartPlayer_ApplyAlongUpAttackTransitionPoseDescriptor.apply_offsets:
    move.w  playerShotVariant(a5), d2
    movea.l  MineCartPlayer_AlongUpAttackTransitionFrameOffsetYPointers(pc, d2.w), a0
    move.w  (a0, d0.w), playerFrameOffsetY(a5)
    movea.l  MineCartPlayer_AlongUpAttackTransitionFrameOffsetXPointers(pc, d2.w), a0
    move.w  (a0, d1.w), playerFrameOffsetX(a5)
    rts

MineCartPlayer_AlongUpAttackTransitionPoseTable:
/*
 * Eight directions, then the same eight for the flipped facing.
 */
    .2byte  PlayerPose_CartAlongUpTransitionAimHorizontal,PlayerPose_CartAlongUpTransitionAimDownDiagonal,PlayerPose_CartAlongUpTransitionAimDown,PlayerPose_CartAlongUpTransitionAimDownDiagonal
    .2byte  PlayerPose_CartAlongUpTransitionAimHorizontal,PlayerPose_CartAlongUpTransitionAimUpDiagonal,PlayerPose_CartAlongUpTransitionAimUp,PlayerPose_CartAlongUpTransitionAimUpDiagonal
    .2byte  PlayerPose_CartBackTrackTransitionAimHorizontal,PlayerPose_CartBackTrackTransitionAimDownDiagonal,PlayerPose_CartBackTrackTransitionAimDown,PlayerPose_CartBackTrackTransitionAimDownDiagonal
    .2byte  PlayerPose_CartBackTrackTransitionAimHorizontal,PlayerPose_CartBackTrackTransitionAimUpDiagonal,PlayerPose_CartBackTrackTransitionAimUp,PlayerPose_CartBackTrackTransitionAimUpDiagonal

MineCartPlayer_AlongUpAttackTransitionFrameOffsetXPointers:
    .4byte  MineCartPlayer_AlongUpAttackTransitionFrameOffsetX_FreeAim
    .4byte  MineCartPlayer_AlongUpAttackTransitionFrameOffsetX_FixedAim
MineCartPlayer_AlongUpAttackTransitionFrameOffsetYPointers:
    .4byte  MineCartPlayer_AlongUpAttackTransitionFrameOffsetY_FreeAim
    .4byte  MineCartPlayer_AlongUpAttackTransitionFrameOffsetY_FixedAim

MineCartPlayer_AlongUpAttackTransitionFrameOffsetY_FreeAim:
    .2byte  0xFFFB,0x0006,0x0010,0x0006,0xFFFB,0xFFEC,0xFFE2,0xFFEC
MineCartPlayer_AlongUpAttackTransitionFrameOffsetX_FreeAim:
    .2byte  0x0016,0x0010,0x0002,0xFFF0,0xFFEA,0xFFF0,0xFFF6,0x0010
    .2byte  0x0016,0x0010,0xFFFE,0xFFF0,0xFFEA,0xFFF0,0x000A,0x0010
MineCartPlayer_AlongUpAttackTransitionFrameOffsetY_FixedAim:
    .2byte  0xFFFB,0x0008,0x0010,0x0008,0xFFFB,0xFFE9,0xFFE4,0xFFE9
MineCartPlayer_AlongUpAttackTransitionFrameOffsetX_FixedAim:
    .2byte  0x001A,0x0014,0x0000,0xFFEC,0xFFE6,0xFFEE,0xFFF8,0x0012
    .2byte  0x001A,0x0014,0xFFFC,0xFFEC,0xFFE6,0xFFEE,0x0008,0x0012

MineCartPlayer_AnimateReservedNoOpPhaseAt70:
    rts

MineCartPlayer_AnimateDeathCleanupPhaseAt94:
    addi.l  #0x5000, recMotionY(a5)
    rts

/*
 * Clear X even when attack flag 4 blocks restoration. Left precedes Right:
 * -3/+3, or zero with neither. The Y twin uses Up/Down.
 */
MineCartPlayer_SnapHorizontalVelocityFromPad:
    clr.l  recMotionX(a5)
    btst  #PlayerAttack_AimMovedBit, playerAttackFlags(a5)
    bne.opt  MineCartPlayer_SnapHorizontalVelocityFromPad.return
    move.b  playerHeldInput(a5), d0
    btst  #PadButton_LeftBit, d0
    beq.opt  MineCartPlayer_SnapHorizontalVelocityFromPad.test_other_direction
    move.l  #-0x30000, recMotionX(a5)
    rts
MineCartPlayer_SnapHorizontalVelocityFromPad.test_other_direction:
    btst  #PadButton_RightBit, d0
    beq.opt  MineCartPlayer_SnapHorizontalVelocityFromPad.return
    move.l  #0x30000, recMotionX(a5)
MineCartPlayer_SnapHorizontalVelocityFromPad.return:
    rts

MineCartPlayer_SnapVerticalVelocityFromPad:
    clr.l  recMotionY(a5)
    btst  #PlayerAttack_AimMovedBit, playerAttackFlags(a5)
    bne.opt  MineCartPlayer_SnapVerticalVelocityFromPad.return
    move.b  playerHeldInput(a5), d0
    btst  #PadButton_UpBit, d0
    beq.opt  MineCartPlayer_SnapVerticalVelocityFromPad.test_other_direction
    move.l  #-0x30000, recMotionY(a5)
    rts
MineCartPlayer_SnapVerticalVelocityFromPad.test_other_direction:
    btst  #PadButton_DownBit, d0
    beq.opt  MineCartPlayer_SnapVerticalVelocityFromPad.return
    move.l  #0x30000, recMotionY(a5)
MineCartPlayer_SnapVerticalVelocityFromPad.return:
    rts

/*
 * Set X from Left/Right (-3/+3, Left priority). Seed shared +78 with 0x0c
 * opposing HFlip, 0x08 agreeing, or 0x04 without input on this axis.
 * This owner never counts that word down; surface-class update may clear it.
 */
MineCartPlayer_SetHorizontalVelocityFromPad:
    move.b  playerHeldInput(a5), d0
    btst  #PadButton_LeftBit, d0
    beq.opt  MineCartPlayer_SetHorizontalVelocityFromPad.test_other_direction
    move.l  #-0x30000, recMotionX(a5)
    btst  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    bne.opt  MineCartPlayer_SetHorizontalVelocityFromPad.timer_8
MineCartPlayer_SetHorizontalVelocityFromPad.timer_c:
    move.w  #AirDirection_AgainstFlip, mineCartDirectionSeed(a5)
    rts
MineCartPlayer_SetHorizontalVelocityFromPad.test_other_direction:
    btst  #PadButton_RightBit, d0
    beq.opt  MineCartPlayer_SetHorizontalVelocityFromPad.release_horizontal
    move.l  #0x30000, recMotionX(a5)
    btst  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    bne.s  MineCartPlayer_SetHorizontalVelocityFromPad.timer_c
MineCartPlayer_SetHorizontalVelocityFromPad.timer_8:
    move.w  #AirDirection_WithFlip, mineCartDirectionSeed(a5)
    rts
MineCartPlayer_SetHorizontalVelocityFromPad.release_horizontal:
    clr.l  recMotionX(a5)
    move.w  #AirDirection_Neutral, mineCartDirectionSeed(a5)
    rts

MineCartPlayer_SetVerticalVelocityFromPad:
    move.b  playerHeldInput(a5), d0
    btst  #PadButton_UpBit, d0
    beq.opt  MineCartPlayer_SetVerticalVelocityFromPad.test_other_direction
    move.l  #-0x30000, recMotionY(a5)
    btst  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    bne.opt  MineCartPlayer_SetVerticalVelocityFromPad.timer_8
MineCartPlayer_SetVerticalVelocityFromPad.timer_c:
    move.w  #AirDirection_AgainstFlip, mineCartDirectionSeed(a5)
    rts
MineCartPlayer_SetVerticalVelocityFromPad.test_other_direction:
    btst  #PadButton_DownBit, d0
    beq.opt  MineCartPlayer_SetVerticalVelocityFromPad.release_vertical
    move.l  #0x30000, recMotionY(a5)
    btst  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    bne.s  MineCartPlayer_SetVerticalVelocityFromPad.timer_c
MineCartPlayer_SetVerticalVelocityFromPad.timer_8:
    move.w  #AirDirection_WithFlip, mineCartDirectionSeed(a5)
    rts
MineCartPlayer_SetVerticalVelocityFromPad.release_vertical:
    clr.l  recMotionY(a5)
    move.w  #AirDirection_Neutral, mineCartDirectionSeed(a5)
    rts

/*
 * Step X by 0x2000 toward Left/Right, then clamp that side at -3/+3. No
 * input retains motion; addition wraps before signed comparison. Loader-limit
 * variants step by 0x1000 and both use PlayerVelocityClampY, even for X.
 * The opposite-side limit is not checked here.
 */
MineCartPlayer_AccelerateHorizontalToFixedLimit:
    move.b  playerHeldInput(a5), d0
    btst  #PadButton_LeftBit, d0
    beq.opt  MineCartPlayer_AccelerateHorizontalToFixedLimit.test_other_direction
    addi.l  #-0x2000, recMotionX(a5)
    cmpi.l  #-0x30000, recMotionX(a5)
    bge.opt  MineCartPlayer_AccelerateHorizontalToFixedLimit.return
    move.l  #-0x30000, recMotionX(a5)
    rts
MineCartPlayer_AccelerateHorizontalToFixedLimit.test_other_direction:
    btst  #PadButton_RightBit, d0
    beq.opt  MineCartPlayer_AccelerateHorizontalToFixedLimit.return
    addi.l  #0x2000, recMotionX(a5)
    cmpi.l  #0x30000, recMotionX(a5)
    ble.opt  MineCartPlayer_AccelerateHorizontalToFixedLimit.return
    move.l  #0x30000, recMotionX(a5)
MineCartPlayer_AccelerateHorizontalToFixedLimit.return:
    rts

MineCartPlayer_AccelerateVerticalToLoaderLimit:
    move.l  PlayerVelocityClampY.w, d2
    move.l  d2, d3
    neg.l  d3
    move.b  playerHeldInput(a5), d0
    btst  #PadButton_UpBit, d0
    beq.opt  MineCartPlayer_AccelerateVerticalToLoaderLimit.test_other_direction
    addi.l  #-0x1000, recMotionY(a5)
    cmp.l  recMotionY(a5), d3
    blt.opt  MineCartPlayer_AccelerateVerticalToLoaderLimit.return
    move.l  d3, recMotionY(a5)
    rts
MineCartPlayer_AccelerateVerticalToLoaderLimit.test_other_direction:
    btst  #PadButton_DownBit, d0
    beq.opt  MineCartPlayer_AccelerateVerticalToLoaderLimit.return
    addi.l  #0x1000, recMotionY(a5)
    cmp.l  recMotionY(a5), d2
    bgt.opt  MineCartPlayer_AccelerateVerticalToLoaderLimit.return
    move.l  d2, recMotionY(a5)
MineCartPlayer_AccelerateVerticalToLoaderLimit.return:
    rts

MineCartPlayer_AccelerateVerticalToFixedLimit:
    move.b  playerHeldInput(a5), d0
    btst  #PadButton_UpBit, d0
    beq.opt  MineCartPlayer_AccelerateVerticalToFixedLimit.test_other_direction
    addi.l  #-0x2000, recMotionY(a5)
    cmpi.l  #-0x30000, recMotionY(a5)
    bge.opt  MineCartPlayer_AccelerateVerticalToFixedLimit.return
    move.l  #-0x30000, recMotionY(a5)
    rts
MineCartPlayer_AccelerateVerticalToFixedLimit.test_other_direction:
    btst  #PadButton_DownBit, d0
    beq.opt  MineCartPlayer_AccelerateVerticalToFixedLimit.return
    addi.l  #0x2000, recMotionY(a5)
    cmpi.l  #0x30000, recMotionY(a5)
    ble.opt  MineCartPlayer_AccelerateVerticalToFixedLimit.return
    move.l  #0x30000, recMotionY(a5)
MineCartPlayer_AccelerateVerticalToFixedLimit.return:
    rts

MineCartPlayer_AccelerateHorizontalToLoaderLimit:
    move.l  PlayerVelocityClampY.w, d2
    move.l  d2, d3
    neg.l  d3
    move.b  playerHeldInput(a5), d0
    btst  #PadButton_LeftBit, d0
    beq.opt  MineCartPlayer_AccelerateHorizontalToLoaderLimit.test_other_direction
    addi.l  #-0x1000, recMotionX(a5)
    cmp.l  recMotionX(a5), d3
    blt.opt  MineCartPlayer_AccelerateHorizontalToLoaderLimit.return
    move.l  d3, recMotionX(a5)
    rts
MineCartPlayer_AccelerateHorizontalToLoaderLimit.test_other_direction:
    btst  #PadButton_RightBit, d0
    beq.opt  MineCartPlayer_AccelerateHorizontalToLoaderLimit.return
    addi.l  #0x1000, recMotionX(a5)
    cmp.l  recMotionX(a5), d2
    bgt.opt  MineCartPlayer_AccelerateHorizontalToLoaderLimit.return
    move.l  d2, recMotionX(a5)
MineCartPlayer_AccelerateHorizontalToLoaderLimit.return:
    rts

/*
 * Query X first and Y only for D2=0. Extent probes publish the final class
 * in +82 even if not the requested side. Accepted sides copy both integer
 * coordinates; position fractions are retained.
 */
MineCartPlayer_QueryBothAxisBoundaries:
    bsr.opt  MineCartPlayer_QueryHorizontalBoundary
    tst.w  d2
    bne.opt  MineCartPlayer_QueryBothAxisBoundaries.return
    bsr.opt  MineCartPlayer_QueryVerticalBoundary
MineCartPlayer_QueryBothAxisBoundaries.return:
    rts

MineCartPlayer_QueryVerticalBoundary:
    move.b  recPrimaryBoundsLocalBottom(a5), d3
    ext.w  d3
    addq.w  #0x4, d3
    move.w  recScreenX(a5), d0
    move.w  recScreenY(a5), d1
    add.w  d3, d1
    jsr  PlayfieldBoundary_QueryVerticalPriority.l
    move.w  d2, playerSurfaceContact(a5)
    beq.opt  MineCartPlayer_QueryVerticalBoundary.probe_opposite_side
    cmpi.w  #0x20, d2
    bne.opt  MineCartPlayer_QueryVerticalBoundary.probe_opposite_side
    sub.w  d3, d1
    move.w  d0, recScreenX(a5)
    move.w  d1, recScreenY(a5)
    rts
MineCartPlayer_QueryVerticalBoundary.probe_opposite_side:
    move.w  recScreenY(a5), d1
    sub.w  d3, d1
    jsr  PlayfieldBoundary_QueryVerticalPriority.l
    move.w  d2, playerSurfaceContact(a5)
    beq.opt  MineCartPlayer_QueryVerticalBoundary.return
    cmpi.w  #0x28, d2
    bne.opt  MineCartPlayer_QueryVerticalBoundary.return
    add.w  d3, d1
    move.w  d0, recScreenX(a5)
    move.w  d1, recScreenY(a5)
MineCartPlayer_QueryVerticalBoundary.return:
    rts

/* Accept only the requested X side and then copy both returned coordinates.
 * The ascending-X query route can also clamp Y. The opposite probe reloads X
 * but deliberately reuses the first probe's D1; do not assume Y was preserved.
 * D3 retains the signed record extent across the shared query. */
MineCartPlayer_QueryHorizontalBoundary:
    move.w  recScreenY(a5), d1
    move.b  recPrimaryBoundsLocalRight(a5), d3
    ext.w  d3
    addi.w  #0xa, d3
    move.w  recScreenX(a5), d0
    add.w  d3, d0
    jsr  PlayfieldBoundary_QueryHorizontalPriority.l
    move.w  d2, playerSurfaceContact(a5)
    beq.opt  MineCartPlayer_QueryHorizontalBoundary.probe_opposite_side
    cmpi.w  #0x10, d2
    bne.opt  MineCartPlayer_QueryHorizontalBoundary.probe_opposite_side
    sub.w  d3, d0
    move.w  d0, recScreenX(a5)
    move.w  d1, recScreenY(a5)
    rts
MineCartPlayer_QueryHorizontalBoundary.probe_opposite_side:
    move.b  recPrimaryBoundsLocalLeft(a5), d3
    ext.w  d3
    subi.w  #0xa, d3
    move.w  recScreenX(a5), d0
    add.w  d3, d0
    jsr  PlayfieldBoundary_QueryHorizontalPriority.l
    move.w  d2, playerSurfaceContact(a5)
    beq.opt  MineCartPlayer_QueryHorizontalBoundary.return
    cmpi.w  #0x14, d2
    bne.opt  MineCartPlayer_QueryHorizontalBoundary.return
    sub.w  d3, d0
    move.w  d0, recScreenX(a5)
    move.w  d1, recScreenY(a5)
MineCartPlayer_QueryHorizontalBoundary.return:
    rts

/*
 * Fixed probes leave D2 and TST.W flags (Z iff no contact), without writing
 * contact/position fields. Returned coordinates are scratch. Each name gives
 * the fixed input coordinate, not a rectangular clamp.
 */
MineCartPlayer_QueryTrackLimitY160:
    move.w  recScreenX(a5), d0
    move.w  #0x160, d1
    jsr  PlayfieldBoundary_QueryVerticalPriority.l
    tst.w  d2
    rts

MineCartPlayer_QueryTrackLimitY0A0:
    move.w  recScreenX(a5), d0
    move.w  #0xa0, d1
    jsr  PlayfieldBoundary_QueryVerticalPriority.l
    tst.w  d2
    rts

MineCartPlayer_QueryTrackLimitX1C0:
    move.w  #0x1c0, d0
    move.w  recScreenY(a5), d1
    jsr  PlayfieldBoundary_QueryHorizontalPriority.l
    tst.w  d2
    rts

MineCartPlayer_QueryTrackLimitX080:
    move.w  #0x80, d0
    move.w  recScreenY(a5), d1
    jsr  PlayfieldBoundary_QueryHorizontalPriority.l
    tst.w  d2
    rts
