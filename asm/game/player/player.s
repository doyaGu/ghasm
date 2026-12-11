/* MODULE OWNERSHIP */
/* @module player $00F500 $012C7A */
/* @region m68k_code player_a_press_mode_cycle $00F500 $00F54A */
/* @region m68k_code debug_direction_hold_counters $00F54A $00F5AE */
/* @region m68k_code debug_refill_player_health $00F5AE $00F5D0 */
/* @region m68k_code player_field_76_from_82 $00F5D0 $00F61A */
/* @region m68k_code player_timer_7c_flags $00F61A $00F64E */
/* @region m68k_code player_health_damage_and_phase_dispatch $00F64E $00F72C */
/* @region pointer_table player_primary_phase_table $00F72C $00F782 */
/* @region m68k_code player_damage_event_flags $00F782 $00F830 */
/* @region m68k_code player_linked_record_handoff $00F830 $00F86A */
/* @region m68k_code player_pickup_interaction $00F86A $00F946 */
/* @region structured_data player_pickup_dropped_record_selectors $00F946 $00F94E */
/* @region m68k_code player_core_phases $00F94E $00FD0A */
/* @region m68k_code player_ground_phases_0c_14 $00FD0A $0100FA */
/* @region m68k_code player_phases_60_78_7c_9c_a0 $0100FA $01049C */
/* @region m68k_code player_jump_start_and_helper $01049C $01054E */
/* @region structured_data player_air_pose_flags $01054E $010552 */
/* @region m68k_code player_airborne_control $010552 $0106F2 */
/* @region m68k_code player_air_fire_phases_20_24 $0106F2 $010874 */
/* @region m68k_code player_jump_kick_phase_34 $010874 $010B08 */
/* @region m68k_code player_low_slide_phase_38 $010B08 $010BE2 */
/* @region m68k_code player_hanging_phases_3c_48 $010BE2 $010E6A */
/* @region m68k_code player_phases_6c_90_entry $010E6A $010EBE */
/* @region m68k_code player_phases_90_8c $010EBE $010F4E */
/* @region structured_data player_phase_30_pose_table $010F4E $010F56 */
/* @region m68k_code player_phases_30_a4_88_98_94 $010F56 $01115A */
/* @region m68k_code player_death_respawn_phases $01115A $0112AC */
/* @region m68k_code player_phases_4c_5c $0112AC $011560 */
/* @region m68k_code player_post_phase_dispatch $011560 $011576 */
/* @region pointer_table player_post_phase_table $011576 $0115CC */
/* @region m68k_code player_post_phase_common $0115CC $011606 */
/* @region structured_data player_post_pose_table $011606 $011616 */
/* @region m68k_code player_post_motion_select $011616 $011630 */
/* @region structured_data player_post_motion_table $011630 $011644 */
/* @region m68k_code player_post_animation_dispatch $011644 $011660 */
/* @region pointer_table player_post_animation_table $011660 $01166A */
/* @region m68k_code player_post_animation_variant_0 $01166A $0116D4 */
/* @region structured_data player_post_variant0_pose_tables $0116D4 $0116F4 */
/* @region pointer_table player_post_variant0_offset_pointers $0116F4 $011704 */
/* @region structured_data player_post_variant0_offsets $011704 $011764 */
/* @region m68k_code player_post_animation_variant_2 $011764 $0117E4 */
/* @region structured_data player_post_variant2_facing_flags $0117E4 $0117F4 */
/* @region structured_data player_post_variant2_pose_tables $0117F4 $011814 */
/* @region pointer_table player_post_variant2_offset_pointers $011814 $011824 */
/* @region structured_data player_post_variant2_offsets $011824 $011864 */
/* @region m68k_code player_post_animation_variant_3 $011864 $0118E4 */
/* @region structured_data player_post_variant3_facing_flags $0118E4 $0118F4 */
/* @region structured_data player_post_variant3_pose_tables $0118F4 $011914 */
/* @region pointer_table player_post_variant3_offset_pointers $011914 $011924 */
/* @region structured_data player_post_variant3_offsets $011924 $011964 */
/* @region m68k_code player_post_common_and_ground $011964 $011A90 */
/* @region pointer_table player_post_motion_projection_table $011A90 $011AA0 */
/* @region m68k_code player_post_projection_and_pose $011AA0 $011B10 */
/* @region structured_data player_post_ground_pose_table $011B10 $011B30 */
/* @region m68k_code player_post_moving_ground_fire_phase_and_pose_dispatch $011B30 $011B64 */
/* @region pointer_table player_post_pose_variant_table $011B64 $011B84 */
/* @region m68k_code player_post_pose_variants $011B84 $011BF4 */
/* @region structured_data player_post_moving_ground_fire_pose_tables $011BF4 $011C14 */
/* @region pointer_table player_post_moving_ground_fire_offset_pointers $011C14 $011C24 */
/* @region structured_data player_post_moving_ground_fire_offsets $011C24 $011C84 */
/* @region m68k_code player_post_air_phases_a $011C84 $011CDE */
/* @region structured_data player_post_jump_ascent_pose_table $011CDE $011CE6 */
/* @region m68k_code player_post_airborne_control_phase $011CE6 $011D0C */
/* @region structured_data player_post_airborne_control_pose_table $011D0C $011D14 */
/* @region m68k_code player_post_air_phases_b $011D14 $011DF8 */
/* @region structured_data player_post_air_fire_pose_tables $011DF8 $011E18 */
/* @region pointer_table player_post_air_fire_offset_pointers $011E18 $011E28 */
/* @region structured_data player_post_air_fire_offsets $011E28 $011E88 */
/* @region m68k_code player_post_attack_and_hanging $011E88 $011F96 */
/* @region structured_data player_post_hanging_pose_tables $011F96 $011FB6 */
/* @region pointer_table player_post_hanging_offset_pointers $011FB6 $011FC6 */
/* @region structured_data player_post_hanging_offsets $011FC6 $012026 */
/* @region m68k_code player_post_linked_phases $012026 $01207A */
/* @region structured_data player_post_linked_motion_tables $01207A $0120BA */
/* @region m68k_code player_post_linked_positioning $0120BA $01212A */
/* @region m68k_code player_collision_dispatch $01212A $012138 */
/* @region pointer_table player_collision_phase_table $012138 $01218E */
/* @region m68k_code player_collision_handlers $01218E $012558 */
/* @region m68k_code player_object_contact_entrypoints $012558 $01258C */
/* @region pointer_table player_object_contact_phase_policy_table $01258C $0125E2 */
/* @region m68k_code player_object_contact_handlers $0125E2 $012922 */
/* @region m68k_code player_directional_attack_setup $012922 $012950 */
/* @region structured_data player_directional_attack_angles $012950 $012970 */
/* @region m68k_code player_effect_and_animation_helpers $012970 $012AB6 */
/* @region structured_data player_input_animation_table $012AB6 $012AD6 */
/* @region m68k_code player_facing_boundary_attack_helpers $012AD6 $012C72 */
/* @region structured_data player_attack_damage_table $012C72 $012C7A */
/* @external MapCollision_QueryPointPreserveCoordinates $00B94A */
/* @external MapCollision_QueryPreserve_Keep20Plus $00BA4C */
/* @external MapCollision_QueryPreserve_Keep20To37 $00BA74 */
/* @external MapCollision_QueryPreserve_Keep28To2F $00BAA4 */
/* @external MapCollision_QueryPreserve_KeepLowBit2Clear $00BAFC */
/* @external MapCollision_QueryPreserve_KeepLowBit2Set $00BB34 */
/* @external MapCollision_ResolveSurfaceOffset $00BC2E */
/* @external PlayerAuxiliaryRecordPool_FindFree $0189C6 */
/* @external PlayerPose_InstallRequested $016BF6 */
/* @external PlayerShot_UpdateAndSelectHitbox $01776A */
/* @external Projectile_SpawnForegroundContactMarkAtD0D1 $01A1FE */
/* @external Random_Next $003630 */
/* @external SoundCommandQueue_Enqueue $003196 */
/* @external CosineTable $0297FC */
/* END MODULE OWNERSHIP */
/*
 * On-foot player actions, contact events, reactions and pose/motion policies.
 * One state word selects four passes: map collision before action, then primary
 * and post-state work; object-contact policy runs in the shared collision pass.
 * Linked-record reactions retain bounded mechanical names, not move identities.
 */

    .section .rom.player,"ax",@progbits

    .global PlayerAPressModeCycle_Update
    .global PlayerSurfaceContact_UpdateClass
    .global PlayerTimer7C_UpdateFlags
    .global PlayerHealthDamageAndStateDispatch
    .global PlayerHandlePickupInteraction
    .if GH_FIX_PICKUP_SHARE
    .extern PlayerPickup_ClaimOrShare
    .endif
    .global PlayerLowSlide_LaunchHorizontally
    .global PlayerGroundAttack_HandleContactTimer
    .global PlayerPostStateDispatch
    .global PlayerPostState_ApplyMotion
    .global PlayerPost_UpdateFrameGeometry
    .global PlayerPost_DecelerateHorizontalMotionFast
    .global PlayerCollisionStateDispatch
    .global PlayerSolidContact_LoadCustomBounds
    .global PlayerSolidContact_Dispatch
    .global PlayerAnimation_SelectFromInput
    .global PlayerAnimation_SelectFromInputKeepFacing
    .global PlayerFacing_UpdateFromInput
    .global PlayerDamage_StartTimedProtection
    .global PlayerDamage_RandomizeEventGrace
    .global PlayerBoundary_ResolveEnabledAxes
    .global PlayerAttack_SetDifficultyDamage

    .extern MapCollision_QueryPointPreserveCoordinates
    .extern MapCollision_QueryPreserve_Keep20Plus
    .extern MapCollision_QueryPreserve_Keep20To37
    .extern MapCollision_QueryPreserve_Keep28To2F
    .extern MapCollision_QueryPreserve_KeepLowBit2Clear
    .extern MapCollision_QueryPreserve_KeepLowBit2Set
    .extern MapCollision_ResolveSurfaceOffset
    .extern PlayerAuxiliaryRecordPool_FindFree
    .extern PlayerPose_InstallRequested
    .extern PlayerShot_UpdateAndSelectHitbox
    .extern Projectile_SpawnForegroundContactMarkAtD0D1
    .extern Random_Next
    .extern CosineTable
    .extern SoundCommandQueue_Enqueue

    .include "../../gnu/game_ram.inc"
    .include "../../gnu/trig_wave.inc"
    .include "../../gnu/hardware/input.inc"
    .include "../../gnu/objects/record_fields.inc"
    .include "../../gnu/objects/render_fields.inc"
#include "../../gnu/objects/collision_fields.inc"
    .include "../../gnu/objects/selectors.inc"
    .include "../../gnu/game/player_fields.inc"
    .include "../../gnu/game/player_states.inc"
    .include "../../gnu/system/vblank_tasks.inc"
    .include "../../gnu/hardware/vdp.inc"
    .include "../../gnu/game/hud.inc"
    .include "../../gnu/sound/sound_control.inc"

/* Player-created impact-mark records advance their mapping script through +$04. */
    .equ PlayerImpactMark_LifecyclePhase, 0x04
    /* Local control constants; motion is signed 16.16, bounds are four bytes. */
    .equ PlayerTurnControl_Ticks, 4
    .equ PlayerAttackContact_HoldUpdates, 4
    .equ PlayerJump_InitialMotionY, -0x68000
    .equ PlayerAir_GravityStep, 0x5000
    .equ PlayerAir_VerticalInputBias, 0x1000
    .equ PlayerAir_HorizontalStep, 0x2000
    .equ AirPoseLatch_Armed, 1
    .equ HorizContact_FaceRightBit, 2
    .equ PlayerAir_HorizontalThreshold, 0x1C000
    .equ PlayerContactAttempt_Bounds, RecBounds(-16, 16, -16, 24)

/*
 * A newly pressed A cancels attack progress and cycles equipped-weapon mode.
 * Fixed-player handlers call this before pause gating; mode zero stays disabled.
 * GH_FIX_WEAPON_MODE_A clears the attack only when the mode actually changes.
 * @input A5 player record; pressed input and weapon slot/mode fields
 * @preserve D0-D7 A0-A6
 * @effect Clears attack flags/step on A; missing weapon slots select mode 3,
 *         otherwise increment the byte and reset to 1 if unsigned result >3
 * @note Valid active modes 1..3. Byte overflow precedes comparison ($FF -> 0).
 *       No pause check; upper SR unchanged, CCR/X depend on the selected path.
 */
PlayerAPressModeCycle_Update:
    .if GH_EXTRA_CONTROLS
    jsr  ExtraControls_WeaponButtons.l  /* 6-button X/Y/Z pick the mode directly */
    .endif
    .if GH_FIX_WEAPON_MODE_A
/* Fix: clear the attack state only when A changes the weapon mode (or the mode
 * is disabled, as before). With one weapon the mode stays "both", and the
 * original still reset rapid fire, including on an A press while paused. */
.LFix_WeaponModeA:
    btst  #PadButton_ABit, playerPressedInput(a5)
    beq.s  PlayerAPressModeCycle_Return
    tst.b  playerWeaponSelectionMode(a5)
    beq.s  PlayerAPressModeCycle_ClearAttack
    tst.w  playerPrimaryWeapon(a5)
    beq.s  PlayerWeaponSelection_UseBothSlots
    tst.w  playerSecondaryWeapon(a5)
    beq.s  PlayerWeaponSelection_UseBothSlots
    addi.b  #0x1, playerWeaponSelectionMode(a5)
    cmpi.b  #PlayerWeaponMode_Both, playerWeaponSelectionMode(a5)
    bls.s  PlayerAPressModeCycle_ClearAttack
    move.b  #PlayerWeaponMode_Primary, playerWeaponSelectionMode(a5)
    bra.s  PlayerAPressModeCycle_ClearAttack
PlayerWeaponSelection_UseBothSlots:
    cmpi.b  #PlayerWeaponMode_Both, playerWeaponSelectionMode(a5)
    beq.s  PlayerAPressModeCycle_Return
    move.b  #PlayerWeaponMode_Both, playerWeaponSelectionMode(a5)
PlayerAPressModeCycle_ClearAttack:
    clr.b  playerAttackFlags(a5)
    clr.w  playerAttackStep(a5)
PlayerAPressModeCycle_Return:
    rts
    fix_pad .LFix_WeaponModeA, 74
    .else
    btst  #PadButton_ABit, playerPressedInput(a5)
    beq.opt  PlayerAPressModeCycle_Return
    clr.b  playerAttackFlags(a5)
    clr.w  playerAttackStep(a5)
    tst.b  playerWeaponSelectionMode(a5)
    beq.opt  PlayerAPressModeCycle_Return
    tst.w  playerPrimaryWeapon(a5)
    beq.opt  PlayerWeaponSelection_UseBothSlots
    tst.w  playerSecondaryWeapon(a5)
    beq.opt  PlayerWeaponSelection_UseBothSlots
    addi.b  #0x1, playerWeaponSelectionMode(a5)
    cmpi.b  #PlayerWeaponMode_Both, playerWeaponSelectionMode(a5)
    bls.opt  PlayerAPressModeCycle_Return
    move.b  #PlayerWeaponMode_Primary, playerWeaponSelectionMode(a5)
    rts
PlayerWeaponSelection_UseBothSlots:
    move.b  #PlayerWeaponMode_Both, playerWeaponSelectionMode(a5)
PlayerAPressModeCycle_Return:
    rts
    .endif

/*
 * Retained debug weapon editor; no static caller is established. Negative
 * runtime control with bit 6 and a fresh A press allows held Left/Right to cycle
 * the corresponding component by 4, resetting at unsigned result >=$14.
 * Both directions can edit in one call. These are weapon words, not counters.
 */
DebugDirectionHoldCounters_Update:
    move.b  RuntimeControlFlags.w, d0
    bpl.opt  DebugDirectionHoldCounters_Return
    btst  #VBlankControl_EnabledBit, d0
    beq.opt  DebugDirectionHoldCounters_Return
    btst  #PadButton_ABit, playerPressedInput(a5)
    beq.opt  DebugDirectionHoldCounters_Return
    btst  #PadButton_LeftBit, playerHeldInput(a5)
    beq.opt  DebugDirectionHoldCounters_CheckRight
    clr.b  playerAttackFlags(a5)
    clr.w  playerAttackStep(a5)
    addq.w  #0x4, playerPrimaryWeapon(a5)
    cmpi.w  #0x14, playerPrimaryWeapon(a5)
    bcs.opt  DebugDirectionHoldCounters_CheckRight
    clr.w  playerPrimaryWeapon(a5)
DebugDirectionHoldCounters_CheckRight:
    btst  #PadButton_RightBit, playerHeldInput(a5)
    beq.opt  DebugDirectionHoldCounters_Return
    clr.b  playerAttackFlags(a5)
    clr.w  playerAttackStep(a5)
    addq.w  #0x4, playerSecondaryWeapon(a5)
    cmpi.w  #0x14, playerSecondaryWeapon(a5)
    bcs.opt  DebugDirectionHoldCounters_Return
    clr.w  playerSecondaryWeapon(a5)
DebugDirectionHoldCounters_Return:
    rts

DebugRefillPlayerHealth999:
/*
 * Retained debug refill; no static caller is established. Negative runtime
 * control with bit 6 and a fresh B press writes decimal 999 to recVitality.
 */
    move.b  RuntimeControlFlags.w, d0
    bpl.opt  DebugRefillPlayerHealth_Return
    btst  #VBlankControl_EnabledBit, d0
    beq.opt  DebugRefillPlayerHealth_Return
    btst  #PadButton_BBit, playerPressedInput(a5)
    beq.opt  DebugRefillPlayerHealth_Return
    move.w  #0x3E7, recVitality(a5)
DebugRefillPlayerHealth_Return:
    rts

/*
 * Nonzero surface descriptors classify to 4/8/12; unsigned values >=$30
 * use 8/12 only for low bits 1/5. Zero clears class but retains the air selector
 * and latch; nonzero clears both. Cart consumes the same +78 union.
 * @input A5 fixed player record
 * @trash D0
 * @effect classify surface, reset nonzero-surface air selector/attack latch
 * @note D0 high word and X retained; CCR from the final MOVE/CLR.W
 */
PlayerSurfaceContact_UpdateClass:
    move.w  playerSurfaceContact(a5), d0
    beq.opt  PlayerSurfaceClass_Clear
    clr.w  playerAirDirectionSelector(a5)
    clr.b  playerAirborneAttackLatch(a5)
    cmpi.w  #PlayerSurface_Platform, d0
    bcs.opt  PlayerSurfaceClass_Select04
    andi.w  #PlayerSurface_SlopeMask, d0
    cmpi.w  #PlayerSurface_SlopeNegate, d0
    beq.opt  PlayerSurfaceClass_Select08
    cmpi.w  #PlayerSurface_SlopeCopy, d0
    beq.opt  PlayerSurfaceClass_Select0C
PlayerSurfaceClass_Select04:
    move.w  #0x4, playerSurfaceSideClass(a5)
    rts
PlayerSurfaceClass_Select08:
    move.w  #0x8, playerSurfaceSideClass(a5)
    rts
PlayerSurfaceClass_Select0C:
    move.w  #0xC, playerSurfaceSideClass(a5)
    rts
PlayerSurfaceClass_Clear:
    clr.w  playerSurfaceSideClass(a5)
    rts

/*
 * Active protection gates ordinary damage pairing and flashes render-enable
 * (word bit 15) with GameStateFrameCounter parity. Timer 1 expires immediately;
 * zero does nothing. Decrement wraps before the zero test, not a signed clamp.
 * @input A5 fixed player record; timed-effect word
 * @trash D0
 * @effect decrement nonzero timer, update collision policy and render-enable
 * @note D0 high word retained. Live path ROXR leaves X=C=V=0; expiry only
 *       changes Z after SUBQ.W, retaining its N/V/C/X. Zero leaves NZVC=4/X.
 */
PlayerTimer7C_UpdateFlags:
    tst.w  playerTimedEffectTimer(a5)
    beq.opt  PlayerTimer7C_Return
    subq.w  #0x1, playerTimedEffectTimer(a5)
    beq.opt  PlayerTimer7C_Expire
    bset  #CollisionPolicy_IgnoreDamageBit, recCollisionPolicy(a5)
    lsl.w  recRenderState(a5)
    move.w  GameStateFrameCounter.w, d0
    lsr.w  #0x1, d0
    roxr.w  recRenderState(a5)
    rts
PlayerTimer7C_Expire:
    bclr  #CollisionPolicy_IgnoreDamageBit, recCollisionPolicy(a5)
    bset  #RecControl_RenderEnabledBit, recRenderState(a5)
PlayerTimer7C_Return:
    rts

/*
 * Publish the entry health, then prioritize lower fall, crush, mutual target,
 * mutual subject, damage event and pickup before the selected action. Linked
 * entries and crush tail-return without running the ordinary state this call.
 * @input A5 on-foot player; state 0,4,...,A8 and valid short contact links
 * @trash D0 D1 D2 D3 D4 D5 D6 D7 A0 A1 A2 A3 A4
 * @effect mirror/HUD request before any penalty or pickup; action/reaction,
 *         referenced records, sound queue and selected state's side effects
 * @note A5/A6 and upper SR retained; CCR/X from selected path, no hit Boolean.
 *       This entry does not test pause or guard phase/links/selectors.
 */
PlayerHealthDamageAndStateDispatch:
    move.w  recVitality(a5), d0
    cmp.w  playerHealthMirror(a5), d0
    beq.opt  PlayerHealthDamage_HealthUnchanged
    move.w  d0, playerHealthMirror(a5)
    bset  #HudRefresh_VitalityBit, playerHudUpdateFlags(a5)
PlayerHealthDamage_HealthUnchanged:
/*
 * Death and respawn delay bypass the fall test. Other states compare the
 * wrapped Y+signed-bottom word against a nonzero signed lower boundary.
 */
    move.w  playerState(a5), d0
    cmpi.w  #PlayerState_FallRespawnDelay, d0
    beq.opt  PlayerHealthDamage_CheckContact
    cmpi.w  #PlayerState_Death, d0
    beq.opt  PlayerHealthDamage_CheckContact
    move.w  PlayerLowerFallBoundaryY.w, d1
    beq.opt  PlayerHealthDamage_CheckContact
    move.b  recPrimaryBoundsLocalBottom(a5), d2
    ext.w  d2
    add.w  recScreenY(a5), d2
    cmp.w  d1, d2
    bge.w  PlayerHandleLowerBoundaryFall
PlayerHealthDamage_CheckContact:
/*
 * Both horizontal or both vertical face flags crush a list-0 subject unless
 * pairing is disabled. Subtract 20 and enter knockback even at zero vitality;
 * the landing animation, not this test, chooses death.
 */
    btst  #CollisionPolicy_IgnoreDamageBit, recCollisionPolicy(a5)
    bne.opt  PlayerHealthDamage_ConsumeEvents
    btst  #CollisionList0Bit, recCollisionMembership(a5)
    beq.opt  PlayerHealthDamage_ConsumeEvents
    btst  #SolidContact_SubjectLeftBit, recSolidContactFlags(a5)
    beq.opt  PlayerHealthDamage_CheckAlternateContactPair
    btst  #SolidContact_SubjectRightBit, recSolidContactFlags(a5)
    beq.opt  PlayerHealthDamage_CheckAlternateContactPair
PlayerHealthDamage_ApplyContactHit:
    bset  #CollisionStatus_Damage0SubjectBit, recCollisionStatus(a5)
    subi.w  #0x14, recVitality(a5)
    bset  #CollisionPolicy_ReceivedAttackTagBit, recCollisionPolicy(a5)
    clr.b  playerLinkedRecordSideFlags(a5)
    bra.w  PlayerEnterDamageKnockbackPhase
PlayerHealthDamage_CheckAlternateContactPair:
    btst  #SolidContact_SubjectAboveBit, recSolidContactFlags(a5)
    beq.opt  PlayerHealthDamage_ConsumeEvents
    btst  #SolidContact_SubjectBelowBit, recSolidContactFlags(a5)
    bne.s  PlayerHealthDamage_ApplyContactHit
PlayerHealthDamage_ConsumeEvents:
/*
 * Membership list 7 is always withdrawn here. Mutual target has priority over
 * mutual subject; either early exit leaves lower-priority bits unconsumed.
 * Damage handling suppresses pickup this call. Pickup request is cleared on
 * the player even if Down+B rejects it; the referenced pickup remains intact.
 */
    bclr  #CollisionList7Bit, recCollisionMembership(a5)
    bclr  #CollisionStatus_MutualTargetBit, recCollisionStatus(a5)
    bne.w  PlayerBindField40RecordToPlayer
    bclr  #CollisionStatus_MutualSubjectBit, recCollisionStatus(a5)
    bne.w  PlayerEnterAttachedRecordControlPhase
    btst  #CollisionStatus_Damage0SubjectBit, recCollisionStatus(a5)
    beq.opt  PlayerHealthDamage_CheckPickup
    bsr.opt  PlayerProcessDamageEventFlags
    bra.opt  PlayerHealthDamage_DispatchPhase
PlayerHealthDamage_CheckPickup:
    .if GH_FIX_PICKUP_SHARE
/* Fix: P1 is the first collision subject, so it claims an item both players
 * stand on and P2's search skips it; P2 could not pick it up while P1 stood
 * there, even when P1 never pressed Down+B. PlayerPickup_ClaimOrShare runs
 * the player's own claim as before, and lets P2 share P1's claim (Z from the
 * BCLR still says whether this player claimed an item itself). */
.LFix_PickupShare:
    bclr  #CollisionPolicy_LinkOnlyBit, recCollisionPolicy(a5)
    jsr  PlayerPickup_ClaimOrShare.l
    fix_pad .LFix_PickupShare, 14
    .else
    bclr  #CollisionPolicy_LinkOnlyBit, recCollisionPolicy(a5)
    beq.opt  PlayerHealthDamage_DispatchPhase
    bsr.w  PlayerHandlePickupInteraction
    .endif
PlayerHealthDamage_DispatchPhase:
    move.w  playerState(a5), d0
    asr.w  #0x1, d0
    lea.l  PlayerPrimaryPhaseTable(pc, d0.w), a0
    adda.w  (a0), a0
    jmp  (a0)

PlayerPrimaryPhaseTable:
/*
 * Stored object phases are multiples of four. Each word is relative to its
 * own address, matching LEA table(PC,D0.W) / ADDA.W (A0),A0.
 */
PlayerPrimaryPhaseTable.phase00:	dc.w	PlayerInitializeForStagePhase-PlayerPrimaryPhaseTable.phase00
PlayerPrimaryPhaseTable.phase04:	dc.w	PlayerGroundControlPhase-PlayerPrimaryPhaseTable.phase04
PlayerPrimaryPhaseTable.phase08:	dc.w	PlayerGroundFiringPhase-PlayerPrimaryPhaseTable.phase08
PlayerPrimaryPhaseTable.phase0C:	dc.w	PlayerCrouchControlPhase-PlayerPrimaryPhaseTable.phase0C
PlayerPrimaryPhaseTable.phase10:	dc.w	PlayerCrouchFiringPhase-PlayerPrimaryPhaseTable.phase10
PlayerPrimaryPhaseTable.phase14:	dc.w	PlayerGroundMovementPhase-PlayerPrimaryPhaseTable.phase14
PlayerPrimaryPhaseTable.phase18:	dc.w	PlayerJumpAscentPhase-PlayerPrimaryPhaseTable.phase18
PlayerPrimaryPhaseTable.phase1C:	dc.w	PlayerAirborneControlPhase-PlayerPrimaryPhaseTable.phase1C
PlayerPrimaryPhaseTable.phase20:	dc.w	PlayerAirFireAscentPhase-PlayerPrimaryPhaseTable.phase20
PlayerPrimaryPhaseTable.phase24:	dc.w	PlayerAirFireDescentPhase-PlayerPrimaryPhaseTable.phase24
PlayerPrimaryPhaseTable.phase28:	dc.w	PlayerAirborneControlPhase-PlayerPrimaryPhaseTable.phase28
PlayerPrimaryPhaseTable.phase2C:	dc.w	PlayerDeathPhase-PlayerPrimaryPhaseTable.phase2C
PlayerPrimaryPhaseTable.phase30:	dc.w	PlayerDamageReactionLaunchPhase-PlayerPrimaryPhaseTable.phase30
PlayerPrimaryPhaseTable.phase34:	dc.w	PlayerJumpKickPhase-PlayerPrimaryPhaseTable.phase34
PlayerPrimaryPhaseTable.phase38:	dc.w	PlayerLowSlidePhase-PlayerPrimaryPhaseTable.phase38
PlayerPrimaryPhaseTable.phase3C:	dc.w	PlayerHangingControlPhase-PlayerPrimaryPhaseTable.phase3C
PlayerPrimaryPhaseTable.phase40:	dc.w	PlayerHangingFirePhase-PlayerPrimaryPhaseTable.phase40
PlayerPrimaryPhaseTable.phase44:	dc.w	PlayerHangingClimbFlipPhase-PlayerPrimaryPhaseTable.phase44
PlayerPrimaryPhaseTable.phase48:	dc.w	PlayerHangingDropFlipPhase-PlayerPrimaryPhaseTable.phase48
PlayerPrimaryPhaseTable.phase4C:	dc.w	PlayerAttachedGroundPhase-PlayerPrimaryPhaseTable.phase4C
PlayerPrimaryPhaseTable.phase50:	dc.w	PlayerAttachedAirbornePhase-PlayerPrimaryPhaseTable.phase50
PlayerPrimaryPhaseTable.phase54:	dc.w	PlayerAttachedRecordControlPhase-PlayerPrimaryPhaseTable.phase54
PlayerPrimaryPhaseTable.phase58:	dc.w	PlayerLinkedPlayerReleasePhase-PlayerPrimaryPhaseTable.phase58
PlayerPrimaryPhaseTable.phase5C:	dc.w	PlayerAttachedRecordReleasePhase-PlayerPrimaryPhaseTable.phase5C
PlayerPrimaryPhaseTable.phase60:	dc.w	PlayerMovingGroundFirePhase-PlayerPrimaryPhaseTable.phase60
PlayerPrimaryPhaseTable.phase64:	dc.w	PlayerFallRespawnDelayPhase-PlayerPrimaryPhaseTable.phase64
PlayerPrimaryPhaseTable.phase68:	dc.w	PlayerRespawnJumpPhase-PlayerPrimaryPhaseTable.phase68
PlayerPrimaryPhaseTable.phase6C:	dc.w	PlayerPhase_6C_StationaryReaction-PlayerPrimaryPhaseTable.phase6C
PlayerPrimaryPhaseTable.phase70:	dc.w	PlayerResetPhase-PlayerPrimaryPhaseTable.phase70
PlayerPrimaryPhaseTable.phase74:	dc.w	PlayerPhase_74_JumpKickRestart-PlayerPrimaryPhaseTable.phase74
PlayerPrimaryPhaseTable.phase78:	dc.w	PlayerPhase_78_TimedAttackContact-PlayerPrimaryPhaseTable.phase78
PlayerPrimaryPhaseTable.phase7C:	dc.w	PlayerPhase_7C_AirborneAttackContact-PlayerPrimaryPhaseTable.phase7C
PlayerPrimaryPhaseTable.phase80:	dc.w	PlayerTimedGroundControlPhase-PlayerPrimaryPhaseTable.phase80
PlayerPrimaryPhaseTable.phase84:	dc.w	PlayerTimedCrouchControlPhase-PlayerPrimaryPhaseTable.phase84
PlayerPrimaryPhaseTable.phase88:	dc.w	PlayerDamageKnockbackPhase-PlayerPrimaryPhaseTable.phase88
PlayerPrimaryPhaseTable.phase8C:	dc.w	PlayerPhase_8C_HangingReaction-PlayerPrimaryPhaseTable.phase8C
PlayerPrimaryPhaseTable.phase90:	dc.w	PlayerPhase_90_StationaryReaction-PlayerPrimaryPhaseTable.phase90
PlayerPrimaryPhaseTable.phase94:	dc.w	PlayerDamageRecoveryPhase-PlayerPrimaryPhaseTable.phase94
PlayerPrimaryPhaseTable.phase98:	dc.w	PlayerDamageLandingPhase-PlayerPrimaryPhaseTable.phase98
PlayerPrimaryPhaseTable.surfaceInputProtocol:	dc.w	PlayerSurfaceInputProtocol-PlayerPrimaryPhaseTable.surfaceInputProtocol
PlayerPrimaryPhaseTable.directionReversalBurst:	dc.w	PlayerDirectionReversalBurst-PlayerPrimaryPhaseTable.directionReversalBurst
PlayerPrimaryPhaseTable.phaseA4:	dc.w	PlayerPhase_A4_TimedAirReaction-PlayerPrimaryPhaseTable.phaseA4
PlayerPrimaryPhaseTable.phaseA8:	dc.w	PlayerLinkedPlayerControlPhase-PlayerPrimaryPhaseTable.phaseA8

PlayerProcessDamageEventFlags:
/*
 * Nonpositive entry health sets the sticky received-attack tag. Otherwise
 * decrement the event-grace word only on this damage-event call; negative N
 * after the wrapped decrement sets the tag. Never clear an existing tag.
 * Relative-side bits use linked integer velocity first, then positions.
 */
    tst.w  recVitality(a5)
    bmi.opt  PlayerDamageEvent_MarkTerminal
    bne.opt  PlayerDamageEvent_TickGraceTimer
PlayerDamageEvent_MarkTerminal:
    bset  #CollisionPolicy_ReceivedAttackTagBit, recCollisionPolicy(a5)
    bra.opt  PlayerDamageEvent_UpdateRelativeSide
PlayerDamageEvent_TickGraceTimer:
    subq.w  #0x1, playerDamageEventTimer(a5)
    bpl.opt  PlayerDamageEvent_UpdateRelativeSide
    bset  #CollisionPolicy_ReceivedAttackTagBit, recCollisionPolicy(a5)
PlayerDamageEvent_UpdateRelativeSide:
    movea.w  playerEventRecord(a5), a0
    bsr.opt  PlayerUpdateLinkedRecordHorizontalSide
    btst  #CollisionPolicy_ReceivedAttackTagBit, recCollisionPolicy(a5)
    beq.opt  PlayerDamageEvent_ClearBelowObjectFlag
    move.w  recScreenY(a5), d0
    cmp.w  recScreenY(a0), d0
    bgt.opt  PlayerDamageEvent_SetBelowObjectFlag
PlayerDamageEvent_ClearBelowObjectFlag:
    bclr  #PlayerLinkedSide_BelowBit, playerLinkedRecordSideFlags(a5)
    rts
PlayerDamageEvent_SetBelowObjectFlag:
    bset  #PlayerLinkedSide_BelowBit, playerLinkedRecordSideFlags(a5)
    rts

PlayerUpdateLinkedRecordHorizontalSide:
/*
 * Facing $0E.3 changes how zero/signed linked-object motion is interpreted.
 * The fallback comparison uses the two records' X positions.
 */
    btst  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    bne.opt  PlayerLinkedRecord_CheckMirroredSide
    tst.w  recMotionX(a0)
    bmi.opt  PlayerLinkedRecord_ClearHorizontalSideFlag
    bne.opt  PlayerLinkedRecord_SetHorizontalSideFlag
    tst.w  recMotionY(a0)
    bmi.opt  PlayerLinkedRecord_ClearHorizontalSideFlag
    bne.opt  PlayerLinkedRecord_SetHorizontalSideFlag
    move.w  recScreenX(a5), d0
    cmp.w  recScreenX(a0), d0
    bgt.opt  PlayerLinkedRecord_SetHorizontalSideFlag
PlayerLinkedRecord_ClearHorizontalSideFlag:
    bclr  #PlayerLinkedSide_FromBehindBit, playerLinkedRecordSideFlags(a5)
    rts
PlayerLinkedRecord_CheckMirroredSide:
    tst.w  recMotionX(a0)
    bmi.opt  PlayerLinkedRecord_SetHorizontalSideFlag
    bne.s  PlayerLinkedRecord_ClearHorizontalSideFlag
    tst.w  recMotionY(a0)
    bmi.s  PlayerLinkedRecord_ClearHorizontalSideFlag
    bne.opt  PlayerLinkedRecord_SetHorizontalSideFlag
    move.w  recScreenX(a5), d0
    cmp.w  recScreenX(a0), d0
    bge.s  PlayerLinkedRecord_ClearHorizontalSideFlag
PlayerLinkedRecord_SetHorizontalSideFlag:
    bset  #PlayerLinkedSide_FromBehindBit, playerLinkedRecordSideFlags(a5)
    rts

PlayerBindField40RecordToPlayer:
/*
 * Snap the linked record to the player's 16.16 position and stop it. The
 * three airborne phases use phase $50; all other phases use phase $4C.
 */
    movea.w  playerPendingBoundRecord(a5), a2
    move.l  recScreenX(a5), recScreenX(a2)
    move.l  recScreenY(a5), recScreenY(a2)
    clr.l  recMotionX(a2)
    clr.l  recMotionY(a2)
    cmpi.w  #PlayerState_JumpAscent, playerState(a5)
    beq.w  PlayerEnterAttachedAirbornePhase
    cmpi.w  #PlayerState_AirborneControl, playerState(a5)
    beq.w  PlayerEnterAttachedAirbornePhase
    cmpi.w  #PlayerState_AirborneDescent, playerState(a5)
    beq.w  PlayerEnterAttachedAirbornePhase
    bra.w  PlayerEnterAttachedGroundPhase

/*
 * Down + fresh B exchanges the linked pickup in place, without allocation.
 * Modes 1/2 replace primary/secondary; 3 and neither low mode bit rotate.
 * Health adds wrap before the outer signed clamp. Fixed +50 is silent; record
 * health and weapon exchange queue A7. Direct replacement always reads the
 * dropped-selector table, including its preceding word for an empty old slot;
 * only rotation consumes an empty old secondary. No type/offset validation.
 * @input A5 fixed player; +42 valid pickup link, mode and weapon words
 * @trash D0 D1 D2 A2
 * @effect vitality or weapon fields; referenced selector/position/motion/policy
 * @effect sound queue on weapon exchange or record-valued health
 * @note A5/A6 retained, CCR/X path-dependent. Dropped replacements retain
 *       phase, fractions copied from player position, and target policy bit 3.
 */
PlayerHandlePickupInteraction:
    btst  #PadButton_DownBit, playerHeldInput(a5)
    beq.w  PlayerPickup_Return
    btst  #PadButton_BBit, playerPressedInput(a5)
    beq.w  PlayerPickup_Return
    movea.w  playerEventRecord(a5), a2
    cmpi.w  #ObjectSelector_RecordHealthPickup, recType(a2)
    beq.w  PlayerPickup_AddRecordHealth
    cmpi.w  #ObjectSelector_FixedHealthPickup, recType(a2)
    beq.w  PlayerPickup_AddFixedHealth
    move.b  #Sfx_Pickup, d0
    jsr  SoundCommandQueue_Enqueue.l
    clr.b  playerAttackFlags(a5)
    clr.w  playerAttackStep(a5)
    move.b  playerWeaponSelectionMode(a5), d0
    cmpi.b  #PlayerWeaponMode_Both, d0
    beq.opt  PlayerPickup_RotateWeaponComponents
    btst  #PlayerWeaponMode_SecondaryBit, playerWeaponSelectionMode(a5)
    bne.opt  PlayerPickup_ReplaceSecondWeapon
    btst  #PlayerWeaponMode_PrimaryBit, playerWeaponSelectionMode(a5)
    beq.opt  PlayerPickup_RotateWeaponComponents
    move.w  playerPrimaryWeapon(a5), d2
    move.w  recType(a2), d1
    subi.w  #0x54, d1
    move.w  d1, playerPrimaryWeapon(a5)
    bra.opt  PlayerPickup_DropReplacedWeapon
PlayerPickup_ReplaceSecondWeapon:
    move.w  playerSecondaryWeapon(a5), d2
    move.w  recType(a2), d1
    subi.w  #0x54, d1
    move.w  d1, playerSecondaryWeapon(a5)
    bra.opt  PlayerPickup_DropReplacedWeapon
PlayerPickup_RotateWeaponComponents:
/*
 * Preserve the old second component for a possible dropped pickup, shift
 * the first component into the second, and install the incoming component.
 */
    move.w  playerSecondaryWeapon(a5), d2
    move.w  playerPrimaryWeapon(a5), playerSecondaryWeapon(a5)
    move.w  recType(a2), d1
    subi.w  #0x54, d1
    move.w  d1, playerPrimaryWeapon(a5)
    tst.w  d2
    beq.opt  PlayerPickup_ConsumePickupRecord
PlayerPickup_DropReplacedWeapon:
/*
 * Weapon values are 4/8/12/16. Halving produces byte offsets 2/4/6/8,
 * hence the deliberate two-byte bias before the physical four-word table.
 */
    asr.w  #0x1, d2
    move.w  PlayerPickupDroppedRecordSelectorTable-2(pc, d2.w), recType(a2)
    move.l  recScreenX(a5), recScreenX(a2)
    move.l  recScreenY(a5), recScreenY(a2)
    clr.l  recMotionX(a2)
    move.l  #-0x40000, recMotionY(a2)
    rts

PlayerPickup_AddRecordHealth:
    move.b  #Sfx_Pickup, d0
    jsr  SoundCommandQueue_Enqueue.l
    move.w  PlayerHealthPickup_RecoveryAmount(a2), d0
    add.w  d0, recVitality(a5)
    bra.opt  PlayerPickup_ConsumePickupRecord
PlayerPickup_AddFixedHealth:
    addi.w  #0x32, recVitality(a5)
PlayerPickup_ConsumePickupRecord:
/*
 * Clearing the pickup record's flag $23.3 consumes pickups that did not become
 * a dropped replacement weapon.
 */
    bclr  #CollisionPolicy_LinkOnlyBit, recCollisionPolicy(a2)
PlayerPickup_Return:
    rts

PlayerPickupDroppedRecordSelectorTable:
    .2byte  ObjectSelector_ForcePickup
    .2byte  ObjectSelector_LightningPickup
    .2byte  ObjectSelector_ChaserPickup
    .2byte  ObjectSelector_FlamePickup

/* Ordinary actions. Enter labels may fall through into control in this call;
 * the post dispatcher later rereads the resulting state, not the entry state. */

PlayerResetPhase:
/*
 * Clear position, velocity, transient flags, and firing-related fields,
 * while leaving the object parked in phase $70.
 */
    move.w  #PlayerState_Reset, playerState(a5)
    andi.w  #~(RecControl_RenderEnabled|RecControl_ApplyMotionX|RecControl_ApplyMotionY)&0xFFFF, recRenderState(a5)
    clr.b  recCollisionMembership(a5)
    clr.b  recCollisionStatus(a5)
    clr.l  recScreenX(a5)
    clr.l  recScreenY(a5)
    clr.l  recMotionX(a5)
    clr.l  recMotionY(a5)
    clr.b  playerAttackFlags(a5)
    clr.w  playerAttackStep(a5)
    rts

PlayerInitializeForStagePhase:
/*
 * Enable the stage record, clear action/linked Y motion, then fall through
 * ground entry and its input gates in the same call.
 */
    ori.w  #RecControl_RenderMoving, recRenderState(a5)
    clr.b  playerAttackFlags(a5)
    clr.w  playerAttackStep(a5)
    clr.l  playerLinkedMotionY(a5)
PlayerEnterGroundControlPhase:
    move.w  #PlayerState_GroundControl, playerState(a5)
    ori.w  #RecControl_ApplyMotionX|RecControl_ApplyMotionY, recRenderState(a5)
    move.b  #(1<<CollisionList0Bit|1<<CollisionList4Bit|1<<CollisionList6Bit), recCollisionMembership(a5)
    bsr.w  PlayerPost_SelectPoseFromSurfaceAndFacing
    clr.l  recMotionX(a5)
    clr.l  recMotionY(a5)

PlayerGroundControlPhase:
/*
 * Stable normal-control phase after stage initialization. A held horizontal
 * direction transfers to phase $14 through the later movement helpers; B
 * enters phase $08 through PlayerEnterGroundFiringPhase; C selects jump/crouch
 * paths according to current direction and field $76.
 */
    move.w  playerSurfaceContact(a5), d0
    beq.w  PlayerEnterAirborneSpawnPhase
    bclr  #CollisionStatus_Damage0SubjectBit, recCollisionStatus(a5)
    beq.opt  PlayerGroundControl_CheckSideAttack
    cmpi.w  #0x8, playerSurfaceSideClass(a5)
    bge.opt  PlayerGroundControl_ChooseHighSideContactPhase
    btst  #CollisionPolicy_ReceivedAttackTagBit, recCollisionPolicy(a5)
    beq.w  PlayerEnterPhase_6C_StationaryReaction
    bra.w  PlayerEnterDamageReactionLaunchPhase
PlayerGroundControl_ChooseHighSideContactPhase:
    btst  #CollisionPolicy_ReceivedAttackTagBit, recCollisionPolicy(a5)
    beq.w  PlayerEnterPhase_90_StationaryReaction
    bra.w  PlayerEnterDamageReactionLaunchPhase
PlayerGroundControl_CheckSideAttack:
    cmpi.w  #0x4, playerSurfaceSideClass(a5)
    bne.opt  PlayerGroundControl_CheckJump
    btst  #PadButton_BBit, playerPressedInput(a5)
    beq.opt  PlayerGroundControl_CheckJump
    btst  #PadButton_CBit, playerHeldInput(a5)
    bne.w  PlayerEnterSurfaceInputProtocol
PlayerGroundControl_CheckJump:
    btst  #PadButton_CBit, playerPressedInput(a5)
    beq.opt  PlayerGroundControl_CheckFire
    btst  #PadButton_DownBit, playerHeldInput(a5)
    beq.w  PlayerEnterJumpAscentPhase
    move.b  playerHeldInput(a5), d0
    andi.b  #PadButton_HorizontalMask, d0
    bne.w  PlayerEnterLowSlidePhase
    cmpi.w  #PlayerSurface_Solid, playerSurfaceContact(a5)
    bcs.w  PlayerEnterHangingDropFlipPhase
    bra.w  PlayerEnterLowSlidePhase
PlayerGroundControl_CheckFire:
    btst  #PadButton_BBit, playerHeldInput(a5)
    beq.opt  PlayerGroundControl_CheckCrouch
    cmpi.w  #PlayerDirectionSequence_Ready, playerDirectionSequenceState(a5)
    beq.w  PlayerEnterDirectionReversalBurst
    bsr.w  PlayerContact_TryArmDirectionalAttempt
    bne.opt  PlayerGroundControl_CheckCrouch
    tst.w  playerWeaponSelectionMode(a5)
    beq.opt  PlayerGroundControl_TestWeaponAvailable
    move.w  playerPrimaryWeapon(a5), d0
    or.w  playerSecondaryWeapon(a5), d0
PlayerGroundControl_TestWeaponAvailable:
    beq.w  PlayerEnterPhase_78_TimedAttackContact
    bra.opt  PlayerEnterGroundFiringPhase
PlayerGroundControl_CheckCrouch:
    btst  #PadButton_DownBit, playerHeldInput(a5)
    beq.opt  PlayerGroundControl_SelectMovementPose
    cmpi.w  #0x4, playerSurfaceSideClass(a5)
    beq.w  PlayerEnterCrouchControlPhase
PlayerGroundControl_SelectMovementPose:
    bsr.w  PlayerAnimation_SelectFromInput
    cmpi.w  #0x4, playerSurfaceSideClass(a5)
    bne.opt  PlayerGroundControl_CheckHorizontalMovement
    tst.b  playerFacingTransitionFlags(a5)
    bmi.w  PlayerEnterTimedGroundControlPhase
PlayerGroundControl_CheckHorizontalMovement:
    move.b  playerHeldInput(a5), d0
    andi.b  #PadButton_HorizontalMask, d0
    bne.w  PlayerEnterGroundMovementPhase
    rts
PlayerEnterGroundFiringPhase:
/*
 * Ground-control and timed-recovery callers enter only when no directional
 * contact attempt was armed and weapon selection is enabled.
 */
    move.w  #PlayerState_GroundFiring, playerState(a5)
    move.b  #(1<<CollisionList0Bit|1<<CollisionList4Bit|1<<CollisionList6Bit), recCollisionMembership(a5)
    bclr  #PlayerAttack_FacingAimBit, playerAttackFlags(a5)
    ori.w  #RecControl_ApplyMotionX|RecControl_ApplyMotionY, recRenderState(a5)
    clr.l  recMotionX(a5)
    clr.l  recMotionY(a5)

PlayerGroundFiringPhase:
/*
 * Free Shot permits crouching and movement while firing; Fixed Shot omits
 * those gates. Both process surface/hit/C first, update the weapon owner,
 * then test attack step (not held B) to leave the firing state.
 */
    tst.w  playerShotVariant(a5)
    bne.w  PlayerFixedShot_Update
    move.w  playerSurfaceContact(a5), d0
    beq.w  PlayerEnterAirFireDescentPhase_Stationary
    bclr  #CollisionStatus_Damage0SubjectBit, recCollisionStatus(a5)
    beq.opt  PlayerFreeShot_CheckJump
    cmpi.w  #0x8, playerSurfaceSideClass(a5)
    bge.opt  PlayerFreeShot_ChooseHighSideContactPhase
    btst  #CollisionPolicy_ReceivedAttackTagBit, recCollisionPolicy(a5)
    beq.w  PlayerEnterPhase_6C_StationaryReaction
    bra.w  PlayerEnterDamageReactionLaunchPhase
PlayerFreeShot_ChooseHighSideContactPhase:
    btst  #CollisionPolicy_ReceivedAttackTagBit, recCollisionPolicy(a5)
    beq.w  PlayerEnterPhase_90_StationaryReaction
    bra.w  PlayerEnterDamageReactionLaunchPhase
PlayerFreeShot_CheckJump:
    btst  #PadButton_CBit, playerPressedInput(a5)
    beq.opt  PlayerFreeShot_CheckCrouch
    btst  #PadButton_DownBit, playerHeldInput(a5)
    beq.w  PlayerEnterAirFireAscentPhase
    move.b  playerHeldInput(a5), d0
    andi.b  #PadButton_HorizontalMask, d0
    bne.w  PlayerEnterLowSlidePhase
    cmpi.w  #PlayerSurface_Solid, playerSurfaceContact(a5)
    bcs.w  PlayerEnterHangingDropFlipPhase
    bra.w  PlayerEnterLowSlidePhase
PlayerFreeShot_CheckCrouch:
    btst  #PadButton_DownBit, playerHeldInput(a5)
    beq.opt  PlayerFreeShot_CheckHorizontalMovement
    cmpi.w  #0x4, playerSurfaceSideClass(a5)
    beq.w  PlayerEnterCrouchFiringPhase
PlayerFreeShot_CheckHorizontalMovement:
    btst  #PlayerAttack_AimMovedBit, playerAttackFlags(a5)
    bne.opt  PlayerFreeShot_UpdateAttack
    move.b  playerHeldInput(a5), d0
    andi.b  #PadButton_HorizontalMask, d0
    bne.w  PlayerEnterMovingGroundFirePhase
PlayerFreeShot_UpdateAttack:
    jsr  PlayerShot_UpdateAndSelectHitbox.l
    bsr.w  PlayerContact_TryArmDirectionalAttempt
    tst.w  playerAttackStep(a5)
    beq.w  PlayerEnterGroundControlPhase
    rts
PlayerFixedShot_Update:
    move.w  playerSurfaceContact(a5), d0
    beq.w  PlayerEnterAirFireDescentPhase_Stationary
    bclr  #CollisionStatus_Damage0SubjectBit, recCollisionStatus(a5)
    beq.opt  PlayerFixedShot_CheckJump
    cmpi.w  #0x8, playerSurfaceSideClass(a5)
    bge.opt  PlayerFixedShot_ChooseHighSideContactPhase
    btst  #CollisionPolicy_ReceivedAttackTagBit, recCollisionPolicy(a5)
    beq.w  PlayerEnterPhase_6C_StationaryReaction
    bra.w  PlayerEnterDamageReactionLaunchPhase
PlayerFixedShot_ChooseHighSideContactPhase:
    btst  #CollisionPolicy_ReceivedAttackTagBit, recCollisionPolicy(a5)
    beq.w  PlayerEnterPhase_90_StationaryReaction
    bra.w  PlayerEnterDamageReactionLaunchPhase
PlayerFixedShot_CheckJump:
    btst  #PadButton_CBit, playerPressedInput(a5)
    beq.opt  PlayerFixedShot_UpdateAttack
    btst  #PadButton_DownBit, playerHeldInput(a5)
    beq.w  PlayerEnterAirFireAscentPhase
    move.b  playerHeldInput(a5), d0
    andi.b  #PadButton_HorizontalMask, d0
    bne.w  PlayerEnterLowSlidePhase
    cmpi.w  #PlayerSurface_Solid, playerSurfaceContact(a5)
    bcs.w  PlayerEnterHangingDropFlipPhase
    bra.w  PlayerEnterLowSlidePhase
PlayerFixedShot_UpdateAttack:
    jsr  PlayerShot_UpdateAndSelectHitbox.l
    bsr.w  PlayerContact_TryArmDirectionalAttempt
    tst.w  playerAttackStep(a5)
    beq.w  PlayerEnterGroundControlPhase
    rts
PlayerEnterTimedGroundControlPhase:
/*
 * A newly recorded horizontal turn starts timer 4 and consumes its first tick
 * below. Post-state facing changes across timer 2; expiry tests zero on entry.
 */
    andi.b  #~(1<<PlayerFacingTransition_NewTurnBit)&0xFF, playerFacingTransitionFlags(a5)
    move.w  #PlayerTurnControl_Ticks, playerActionTimer(a5)
/*
 * Re-entry from phase $84 keeps its already prepared four-frame timer.
 */
PlayerReuseTimedGroundControlPhase:
    move.w  #PlayerState_TimedGroundControl, playerState(a5)
    move.b  #(1<<CollisionList0Bit|1<<CollisionList4Bit|1<<CollisionList6Bit), recCollisionMembership(a5)
    move.w  #PlayerPose_Turn, playerRequestedPose(a5)
    ori.w  #RecControl_ApplyMotionX|RecControl_ApplyMotionY, recRenderState(a5)
    clr.l  recMotionX(a5)
    clr.l  recMotionY(a5)

PlayerTimedGroundControlPhase:
/*
 * Count down field $92, then return to phase $04. While active this repeats
 * the same grounded input gates used by PlayerGroundControlPhase.
 */
    move.w  playerActionTimer(a5), d0
    beq.w  PlayerEnterGroundControlPhase
    subq.w  #0x1, d0
    move.w  d0, playerActionTimer(a5)
    move.w  playerSurfaceContact(a5), d0
    beq.w  PlayerEnterAirborneSpawnPhase
    bclr  #CollisionStatus_Damage0SubjectBit, recCollisionStatus(a5)
    beq.opt  PlayerTimedGround_CheckSideAttack
    cmpi.w  #0x8, playerSurfaceSideClass(a5)
    bge.opt  PlayerTimedGround_ChooseHighSideContactPhase
    btst  #CollisionPolicy_ReceivedAttackTagBit, recCollisionPolicy(a5)
    beq.w  PlayerEnterPhase_6C_StationaryReaction
    bra.w  PlayerEnterDamageReactionLaunchPhase
PlayerTimedGround_ChooseHighSideContactPhase:
    btst  #CollisionPolicy_ReceivedAttackTagBit, recCollisionPolicy(a5)
    beq.w  PlayerEnterPhase_90_StationaryReaction
    bra.w  PlayerEnterDamageReactionLaunchPhase
PlayerTimedGround_CheckSideAttack:
    cmpi.w  #0x4, playerSurfaceSideClass(a5)
    bne.opt  PlayerTimedGround_CheckJump
    btst  #PadButton_BBit, playerPressedInput(a5)
    beq.opt  PlayerTimedGround_CheckJump
    btst  #PadButton_CBit, playerHeldInput(a5)
    bne.w  PlayerEnterSurfaceInputProtocol
PlayerTimedGround_CheckJump:
    btst  #PadButton_CBit, playerPressedInput(a5)
    beq.opt  PlayerTimedGround_CheckFire
    btst  #PadButton_DownBit, playerHeldInput(a5)
    beq.w  PlayerEnterJumpAscentPhase
    move.b  playerHeldInput(a5), d0
    andi.b  #PadButton_HorizontalMask, d0
    bne.w  PlayerEnterLowSlidePhase
    cmpi.w  #PlayerSurface_Solid, playerSurfaceContact(a5)
    bcs.w  PlayerEnterHangingDropFlipPhase
    bra.w  PlayerEnterLowSlidePhase
PlayerTimedGround_CheckFire:
    btst  #PadButton_BBit, playerHeldInput(a5)
    beq.opt  PlayerTimedGround_CheckCrouch
    cmpi.w  #PlayerDirectionSequence_Ready, playerDirectionSequenceState(a5)
    beq.w  PlayerEnterDirectionReversalBurst
    bsr.w  PlayerContact_TryArmDirectionalAttempt
    bne.opt  PlayerTimedGround_CheckCrouch
    tst.w  playerWeaponSelectionMode(a5)
    beq.opt  PlayerTimedGround_TestWeaponAvailable
    move.w  playerPrimaryWeapon(a5), d0
    or.w  playerSecondaryWeapon(a5), d0
PlayerTimedGround_TestWeaponAvailable:
    beq.w  PlayerEnterPhase_78_TimedAttackContact
    bra.w  PlayerEnterGroundFiringPhase
PlayerTimedGround_CheckCrouch:
    btst  #PadButton_DownBit, playerHeldInput(a5)
    beq.opt  PlayerTimedGround_Return
    cmpi.w  #0x4, playerSurfaceSideClass(a5)
    beq.w  PlayerReuseTimedCrouchControlPhase
PlayerTimedGround_Return:
    rts
PlayerEnterCrouchControlPhase:
/*
 * Down on surface class 4 enters crouch, then runs its control gates immediately.
 */
    move.w  #PlayerState_CrouchControl, playerState(a5)
    move.b  #(1<<CollisionList0Bit|1<<CollisionList4Bit|1<<CollisionList6Bit), recCollisionMembership(a5)
    move.w  #PlayerPose_Crouch, playerRequestedPose(a5)
    ori.w  #RecControl_ApplyMotionX|RecControl_ApplyMotionY, recRenderState(a5)
    clr.l  recMotionX(a5)
    clr.l  recMotionY(a5)

PlayerCrouchControlPhase:
/*
 * Down from normal ground control enters this phase. Releasing Down returns
 * to phase $04; the usual C/B gates remain active while crouched.
 */
    move.w  playerSurfaceContact(a5), d0
    beq.w  PlayerEnterAirborneSpawnPhase
    bclr  #CollisionStatus_Damage0SubjectBit, recCollisionStatus(a5)
    beq.opt  PlayerCrouch_CheckInput
    cmpi.w  #0x8, playerSurfaceSideClass(a5)
    bge.opt  PlayerCrouch_ChooseHighSideContactPhase
    btst  #CollisionPolicy_ReceivedAttackTagBit, recCollisionPolicy(a5)
    beq.w  PlayerEnterPhase_6C_StationaryReaction
    bra.w  PlayerEnterDamageReactionLaunchPhase
PlayerCrouch_ChooseHighSideContactPhase:
    btst  #CollisionPolicy_ReceivedAttackTagBit, recCollisionPolicy(a5)
    beq.w  PlayerEnterPhase_90_StationaryReaction
    bra.w  PlayerEnterDamageReactionLaunchPhase
PlayerCrouch_CheckInput:
    btst  #PadButton_DownBit, playerHeldInput(a5)
    beq.w  PlayerEnterGroundControlPhase
    btst  #PadButton_CBit, playerPressedInput(a5)
    beq.opt  PlayerCrouch_CheckFire
    btst  #PadButton_DownBit, playerHeldInput(a5)
    beq.w  PlayerEnterJumpAscentPhase
    move.b  playerHeldInput(a5), d0
    andi.b  #PadButton_HorizontalMask, d0
    bne.w  PlayerEnterLowSlidePhase
    cmpi.w  #PlayerSurface_Solid, playerSurfaceContact(a5)
    bcs.w  PlayerEnterHangingDropFlipPhase
    bra.w  PlayerEnterLowSlidePhase
PlayerCrouch_CheckFire:
    btst  #PadButton_BBit, playerHeldInput(a5)
    beq.opt  PlayerCrouch_UpdatePose
    bsr.w  PlayerContact_TryArmDirectionalAttempt
    bne.opt  PlayerCrouch_UpdatePose
    tst.w  playerWeaponSelectionMode(a5)
    beq.opt  PlayerCrouch_TestWeaponAvailable
    move.w  playerPrimaryWeapon(a5), d0
    or.w  playerSecondaryWeapon(a5), d0
PlayerCrouch_TestWeaponAvailable:
    beq.w  PlayerEnterLowSlidePhase
    bra.opt  PlayerEnterCrouchFiringPhase
PlayerCrouch_UpdatePose:
    bsr.w  PlayerAnimation_SelectFromInput
    tst.b  playerFacingTransitionFlags(a5)
    bmi.w  PlayerEnterTimedCrouchControlPhase
    rts
PlayerEnterCrouchFiringPhase:
/*
 * Both shot modes can enter here. Free Shot later permits Down release to
 * ground fire; Fixed Shot keeps crouch until attack-step completion.
 */
    move.w  #PlayerState_CrouchFiring, playerState(a5)
    move.b  #(1<<CollisionList0Bit|1<<CollisionList4Bit|1<<CollisionList6Bit), recCollisionMembership(a5)
    ori.w  #RecControl_ApplyMotionX|RecControl_ApplyMotionY, recRenderState(a5)
    clr.l  recMotionX(a5)
    clr.l  recMotionY(a5)

PlayerCrouchFiringPhase:
/*
 * Shot mode selects the Down-release gate, not eligibility for crouch fire.
 * Attack flag bit 6 marks crouched firing; the weapon owner controls step $94.
 */
    tst.w  playerShotVariant(a5)
    bne.w  PlayerCrouchFixedShot_Update
    move.w  playerSurfaceContact(a5), d0
    beq.w  PlayerEnterAirFireDescentPhase_Stationary
    bclr  #CollisionStatus_Damage0SubjectBit, recCollisionStatus(a5)
    beq.opt  PlayerCrouchFreeShot_CheckJump
    cmpi.w  #0x8, playerSurfaceSideClass(a5)
    bge.opt  PlayerCrouchFreeShot_ChooseHighSideContactPhase
    btst  #CollisionPolicy_ReceivedAttackTagBit, recCollisionPolicy(a5)
    beq.w  PlayerEnterPhase_6C_StationaryReaction
    bra.w  PlayerEnterDamageReactionLaunchPhase
PlayerCrouchFreeShot_ChooseHighSideContactPhase:
    btst  #CollisionPolicy_ReceivedAttackTagBit, recCollisionPolicy(a5)
    beq.w  PlayerEnterPhase_90_StationaryReaction
    bra.w  PlayerEnterDamageReactionLaunchPhase
PlayerCrouchFreeShot_CheckJump:
    btst  #PadButton_CBit, playerPressedInput(a5)
    beq.opt  PlayerCrouchFreeShot_UpdateAttack
    btst  #PadButton_DownBit, playerHeldInput(a5)
    beq.w  PlayerEnterAirFireAscentPhase
    move.b  playerHeldInput(a5), d0
    andi.b  #PadButton_HorizontalMask, d0
    bne.w  PlayerEnterLowSlidePhase
    cmpi.w  #PlayerSurface_Solid, playerSurfaceContact(a5)
    bcs.w  PlayerEnterHangingDropFlipPhase
    bra.w  PlayerEnterLowSlidePhase
PlayerCrouchFreeShot_UpdateAttack:
    btst  #PadButton_DownBit, playerHeldInput(a5)
    beq.w  PlayerEnterGroundFiringPhase
    bset  #PlayerAttack_FacingAimBit, playerAttackFlags(a5)
    jsr  PlayerShot_UpdateAndSelectHitbox.l
    bsr.w  PlayerContact_TryArmDirectionalAttempt
    tst.w  playerAttackStep(a5)
    beq.w  PlayerEnterCrouchControlPhase
    rts
PlayerCrouchFixedShot_Update:
    move.w  playerSurfaceContact(a5), d0
    beq.w  PlayerEnterAirFireDescentPhase_Stationary
    bclr  #CollisionStatus_Damage0SubjectBit, recCollisionStatus(a5)
    beq.opt  PlayerCrouchFixedShot_CheckJump
    cmpi.w  #0x8, playerSurfaceSideClass(a5)
    bge.opt  PlayerCrouchFixedShot_ChooseHighSideContactPhase
    btst  #CollisionPolicy_ReceivedAttackTagBit, recCollisionPolicy(a5)
    beq.w  PlayerEnterPhase_6C_StationaryReaction
    bra.w  PlayerEnterDamageReactionLaunchPhase
PlayerCrouchFixedShot_ChooseHighSideContactPhase:
    btst  #CollisionPolicy_ReceivedAttackTagBit, recCollisionPolicy(a5)
    beq.w  PlayerEnterPhase_90_StationaryReaction
    bra.w  PlayerEnterDamageReactionLaunchPhase
PlayerCrouchFixedShot_CheckJump:
    btst  #PadButton_CBit, playerPressedInput(a5)
    beq.opt  PlayerCrouchFixedShot_UpdateAttack
    btst  #PadButton_DownBit, playerHeldInput(a5)
    beq.w  PlayerEnterAirFireAscentPhase
    move.b  playerHeldInput(a5), d0
    andi.b  #PadButton_HorizontalMask, d0
    bne.w  PlayerEnterLowSlidePhase
    cmpi.w  #PlayerSurface_Solid, playerSurfaceContact(a5)
    bcs.w  PlayerEnterHangingDropFlipPhase
    bra.w  PlayerEnterLowSlidePhase
PlayerCrouchFixedShot_UpdateAttack:
    bset  #PlayerAttack_FacingAimBit, playerAttackFlags(a5)
    jsr  PlayerShot_UpdateAndSelectHitbox.l
    bsr.w  PlayerContact_TryArmDirectionalAttempt
    tst.w  playerAttackStep(a5)
    beq.w  PlayerEnterCrouchControlPhase
    rts
PlayerEnterTimedCrouchControlPhase:
/*
 * Turn delay mirrors ground control; entry consumes timer 4's first tick.
 */
    andi.b  #~(1<<PlayerFacingTransition_NewTurnBit)&0xFF, playerFacingTransitionFlags(a5)
    move.w  #PlayerTurnControl_Ticks, playerActionTimer(a5)
/*
 * Re-entry from phase $80 keeps its already prepared four-frame timer.
 */
PlayerReuseTimedCrouchControlPhase:
    move.w  #PlayerState_TimedCrouchControl, playerState(a5)
    move.b  #(1<<CollisionList0Bit|1<<CollisionList4Bit|1<<CollisionList6Bit), recCollisionMembership(a5)
    move.w  #PlayerPose_CrouchTurn, playerRequestedPose(a5)
    ori.w  #RecControl_ApplyMotionX|RecControl_ApplyMotionY, recRenderState(a5)
    clr.l  recMotionX(a5)
    clr.l  recMotionY(a5)

PlayerTimedCrouchControlPhase:
/*
 * Crouching turnaround (native GH_PLAYER_CROUCH_TURNING): count down
 * playerActionTimer ($92) while retaining crouching input gates, flipping
 * facing via playerFacingTransitionFlags, then return to phase-$0C crouching.
 */
    move.w  playerActionTimer(a5), d0
    beq.w  PlayerEnterCrouchControlPhase
    subq.w  #0x1, d0
    move.w  d0, playerActionTimer(a5)
    move.w  playerSurfaceContact(a5), d0
    beq.w  PlayerEnterAirborneSpawnPhase
    bclr  #CollisionStatus_Damage0SubjectBit, recCollisionStatus(a5)
    beq.opt  PlayerTimedCrouch_CheckInput
    cmpi.w  #0x8, playerSurfaceSideClass(a5)
    bge.opt  PlayerTimedCrouch_ChooseHighSideContactPhase
    btst  #CollisionPolicy_ReceivedAttackTagBit, recCollisionPolicy(a5)
    beq.w  PlayerEnterPhase_6C_StationaryReaction
    bra.w  PlayerEnterDamageReactionLaunchPhase
PlayerTimedCrouch_ChooseHighSideContactPhase:
    btst  #CollisionPolicy_ReceivedAttackTagBit, recCollisionPolicy(a5)
    beq.w  PlayerEnterPhase_90_StationaryReaction
    bra.w  PlayerEnterDamageReactionLaunchPhase
PlayerTimedCrouch_CheckInput:
    btst  #PadButton_DownBit, playerHeldInput(a5)
    beq.w  PlayerReuseTimedGroundControlPhase
    btst  #PadButton_CBit, playerPressedInput(a5)
    beq.opt  PlayerTimedCrouch_CheckFire
    btst  #PadButton_DownBit, playerHeldInput(a5)
    beq.w  PlayerEnterJumpAscentPhase
    move.b  playerHeldInput(a5), d0
    andi.b  #PadButton_HorizontalMask, d0
    bne.w  PlayerEnterLowSlidePhase
    cmpi.w  #PlayerSurface_Solid, playerSurfaceContact(a5)
    bcs.w  PlayerEnterHangingDropFlipPhase
    bra.w  PlayerEnterLowSlidePhase
PlayerTimedCrouch_CheckFire:
    btst  #PadButton_BBit, playerHeldInput(a5)
    beq.opt  PlayerTimedCrouch_Return
    bsr.w  PlayerContact_TryArmDirectionalAttempt
    bne.opt  PlayerTimedCrouch_Return
    tst.w  playerWeaponSelectionMode(a5)
    beq.opt  PlayerTimedCrouch_TestWeaponAvailable
    move.w  playerPrimaryWeapon(a5), d0
    or.w  playerSecondaryWeapon(a5), d0
PlayerTimedCrouch_TestWeaponAvailable:
    beq.w  PlayerEnterLowSlidePhase
    bra.w  PlayerEnterCrouchFiringPhase
PlayerTimedCrouch_Return:
    rts

PlayerEnterGroundMovementPhase:
/*
 * Installs phase $14 and chooses signed horizontal velocity from Left/Right.
 */
    move.w  #PlayerState_GroundMovement, playerState(a5)
    move.b  #(1<<CollisionList0Bit|1<<CollisionList4Bit|1<<CollisionList6Bit), recCollisionMembership(a5)
    bsr.w  PlayerPost_SelectGroundPose
    ori.w  #RecControl_ApplyMotionX|RecControl_ApplyMotionY, recRenderState(a5)
    bsr.w  PlayerSetGroundMovementVelocity
    clr.l  recMotionY(a5)

PlayerGroundMovementPhase:
/*
 * Process support/hit, contact attempt, C, firing and crouch before movement.
 * No horizontal input returns to ground. Post-state selects pose/projection;
 * this ordinary movement state does not reseed horizontal velocity each frame.
 */
    move.w  playerSurfaceContact(a5), d0
    beq.w  PlayerEnterAirborneSpawnPhase
    bclr  #CollisionStatus_Damage0SubjectBit, recCollisionStatus(a5)
    beq.opt  PlayerGroundMovement_CheckSideAttack
    cmpi.w  #0x8, playerSurfaceSideClass(a5)
    bge.opt  PlayerGroundMovement_ChooseHighSideContactPhase
    btst  #CollisionPolicy_ReceivedAttackTagBit, recCollisionPolicy(a5)
    beq.w  PlayerEnterPhase_6C_StationaryReaction
    bra.w  PlayerEnterDamageReactionLaunchPhase
PlayerGroundMovement_ChooseHighSideContactPhase:
    btst  #CollisionPolicy_ReceivedAttackTagBit, recCollisionPolicy(a5)
    beq.w  PlayerEnterPhase_90_StationaryReaction
    bra.w  PlayerEnterDamageReactionLaunchPhase
PlayerGroundMovement_CheckSideAttack:
    cmpi.w  #0x4, playerSurfaceSideClass(a5)
    bne.opt  PlayerGroundMovement_CheckJump
    btst  #PadButton_BBit, playerPressedInput(a5)
    beq.opt  PlayerGroundMovement_CheckJump
    btst  #PadButton_CBit, playerHeldInput(a5)
    bne.w  PlayerEnterSurfaceInputProtocol
PlayerGroundMovement_CheckJump:
    btst  #PadButton_CBit, playerPressedInput(a5)
    beq.opt  PlayerGroundMovement_CheckFire
    btst  #PadButton_DownBit, playerHeldInput(a5)
    beq.w  PlayerEnterJumpAscentPhase
    move.b  playerHeldInput(a5), d0
    andi.b  #PadButton_HorizontalMask, d0
    bne.w  PlayerEnterLowSlidePhase
    cmpi.w  #PlayerSurface_Solid, playerSurfaceContact(a5)
    bcs.w  PlayerEnterHangingDropFlipPhase
    bra.w  PlayerEnterLowSlidePhase
PlayerGroundMovement_CheckFire:
    btst  #PadButton_BBit, playerHeldInput(a5)
    beq.opt  PlayerGroundMovement_CheckCrouch
    cmpi.w  #PlayerDirectionSequence_Ready, playerDirectionSequenceState(a5)
    beq.w  PlayerEnterDirectionReversalBurst
    bsr.w  PlayerContact_TryArmDirectionalAttempt
    bne.opt  PlayerGroundMovement_CheckCrouch
    tst.w  playerWeaponSelectionMode(a5)
    beq.opt  PlayerGroundMovement_TestWeaponAvailable
    move.w  playerPrimaryWeapon(a5), d0
    or.w  playerSecondaryWeapon(a5), d0
PlayerGroundMovement_TestWeaponAvailable:
    beq.w  PlayerEnterPhase_78_TimedAttackContact
    bra.w  PlayerEnterGroundFiringPhase
PlayerGroundMovement_CheckCrouch:
    btst  #PadButton_DownBit, playerHeldInput(a5)
    beq.opt  PlayerGroundMovement_Continue
    cmpi.w  #0x4, playerSurfaceSideClass(a5)
    beq.w  PlayerEnterCrouchControlPhase
PlayerGroundMovement_Continue:
    move.b  playerHeldInput(a5), d0
    andi.b  #PadButton_HorizontalMask, d0
    beq.w  PlayerEnterGroundControlPhase
    bsr.w  PlayerAnimation_SelectFromInput
    cmpi.w  #0x4, playerSurfaceSideClass(a5)
    bne.opt  PlayerGroundMovement_Return
    tst.b  playerFacingTransitionFlags(a5)
    bmi.w  PlayerEnterTimedGroundControlPhase
PlayerGroundMovement_Return:
    rts
PlayerSetGroundMovementVelocity:
    btst  #PadButton_LeftBit, playerHeldInput(a5)
    beq.opt  PlayerSetGroundMovementVelocity_Right
    move.l  #-0x1C000, recMotionX(a5)
    rts
PlayerSetGroundMovementVelocity_Right:
    move.l  #0x1C000, recMotionX(a5)
    rts

PlayerEnterMovingGroundFirePhase:
/*
 * Enter moving fire without reseeding X motion. Its post-state pass does
 * reseed speed from held Left/Right before surface projection.
 */
    move.w  #PlayerState_MovingGroundFiring, playerState(a5)
    move.b  #(1<<CollisionList0Bit|1<<CollisionList4Bit|1<<CollisionList6Bit), recCollisionMembership(a5)
    bsr.w  PlayerPost_SelectGroundPose
    ori.w  #RecControl_ApplyMotionX|RecControl_ApplyMotionY, recRenderState(a5)
    clr.l  recMotionY(a5)

PlayerMovingGroundFirePhase:
/*
 * phase $60 retains the normal grounded transition gates. It handles
 * crouch/jump/slide decisions and otherwise updates firing or movement.
 */
    move.w  playerSurfaceContact(a5), d0
    beq.w  PlayerEnterAirborneSpawnPhase
    bclr  #CollisionStatus_Damage0SubjectBit, recCollisionStatus(a5)
    beq.opt  PlayerMovingGroundFirePhase_CheckJump
    cmpi.w  #0x8, playerSurfaceSideClass(a5)
    bge.opt  PlayerMovingGroundFirePhase_ChooseHighSideContactPhase
    btst  #CollisionPolicy_ReceivedAttackTagBit, recCollisionPolicy(a5)
    beq.w  PlayerEnterPhase_6C_StationaryReaction
    bra.w  PlayerEnterDamageReactionLaunchPhase
PlayerMovingGroundFirePhase_ChooseHighSideContactPhase:
    btst  #CollisionPolicy_ReceivedAttackTagBit, recCollisionPolicy(a5)
    beq.w  PlayerEnterPhase_90_StationaryReaction
    bra.w  PlayerEnterDamageReactionLaunchPhase
PlayerMovingGroundFirePhase_CheckJump:
    btst  #PadButton_CBit, playerPressedInput(a5)
    beq.opt  PlayerMovingGroundFirePhase_CheckCrouch
    btst  #PadButton_DownBit, playerHeldInput(a5)
    beq.w  PlayerEnterAirFireAscentPhase
    move.b  playerHeldInput(a5), d0
    andi.b  #PadButton_HorizontalMask, d0
    bne.w  PlayerEnterLowSlidePhase
    cmpi.w  #PlayerSurface_Solid, playerSurfaceContact(a5)
    bcs.w  PlayerEnterHangingDropFlipPhase
    bra.w  PlayerEnterLowSlidePhase
PlayerMovingGroundFirePhase_CheckCrouch:
    btst  #PadButton_DownBit, playerHeldInput(a5)
    beq.opt  PlayerMovingGroundFirePhase_UpdateAttackOrMovement
    cmpi.w  #0x4, playerSurfaceSideClass(a5)
    beq.w  PlayerEnterCrouchFiringPhase
PlayerMovingGroundFirePhase_UpdateAttackOrMovement:
    btst  #PlayerAttack_AimMovedBit, playerAttackFlags(a5)
    bne.w  PlayerEnterGroundFiringPhase
    move.b  playerHeldInput(a5), d0
    andi.b  #PadButton_HorizontalMask, d0
    beq.w  PlayerEnterGroundFiringPhase
    jsr  PlayerShot_UpdateAndSelectHitbox.l
    bsr.w  PlayerContact_TryArmDirectionalAttempt
    tst.w  playerAttackStep(a5)
    beq.w  PlayerEnterGroundMovementPhase
    rts

PlayerEnterDirectionReversalBurst:
/*
 * Start timer 16 and execute its first tick below. The parser's accepted
 * input selects initial X motion; it also sets facing, not the reverse.
 */
    move.b  #0xA1, d0
    jsr  SoundCommandQueue_Enqueue.l
    move.w  #PlayerState_DirectionReversalBurst, playerState(a5)
    move.b  #(1<<CollisionList1Bit|1<<CollisionList4Bit|1<<CollisionList6Bit), recCollisionMembership(a5)
    bset  #CollisionPolicy_AttackTagBit, recCollisionPolicy(a5)
    move.l  #RecBounds(-16, 16, -8, 16), recSecondaryBoundsLocalTop(a5)
    bsr.w  PlayerAttack_SetDifficultyDamage
    clr.b  playerAttackFlags(a5)
    clr.w  playerAttackStep(a5)
    ori.w  #RecControl_ApplyMotionX|RecControl_ApplyMotionY, recRenderState(a5)
    bsr.opt  PlayerDirectionReversalBurst_SetHorizontalVelocityFromFacing
    clr.l  recMotionY(a5)
    clr.w  playerContactTimer(a5)
    clr.b  playerFacingTransitionFlags(a5)
    move.w  #0x10, playerActionTimer(a5)

PlayerDirectionReversalBurst:
/*
 * While the timer is nonnegative this phase selects pose behavior from
 * $92. Once expired it enters the shared contact-timer path and returns to
 * normal ground control when horizontal motion reaches zero.
 */
    move.w  playerSurfaceContact(a5), d0
    beq.w  PlayerEnterAirborneSpawnPhase
    bclr  #CollisionStatus_Damage0SubjectBit, recCollisionStatus(a5)
    beq.opt  PlayerDirectionReversalBurst_TickActionTimer
    cmpi.w  #0x8, playerSurfaceSideClass(a5)
    bge.opt  PlayerDirectionReversalBurst_ChooseHighSideContactPhase
    btst  #CollisionPolicy_ReceivedAttackTagBit, recCollisionPolicy(a5)
    beq.w  PlayerEnterPhase_6C_StationaryReaction
    bra.w  PlayerEnterDamageReactionLaunchPhase
PlayerDirectionReversalBurst_ChooseHighSideContactPhase:
    btst  #CollisionPolicy_ReceivedAttackTagBit, recCollisionPolicy(a5)
    beq.w  PlayerEnterPhase_90_StationaryReaction
    bra.w  PlayerEnterDamageReactionLaunchPhase
PlayerDirectionReversalBurst_TickActionTimer:
    subq.w  #0x1, playerActionTimer(a5)
    bmi.opt  PlayerDirectionReversalBurst_UpdateContactDeceleration
    beq.opt  PlayerDirectionReversalBurst_InstallFinishPose
    bsr.w  PlayerPost_SelectGroundPose
    andi.b  #~(1<<CollisionList0Bit|1<<CollisionList6Bit)&0xFF, recCollisionMembership(a5)
    bra.w  PlayerJumpKick_UpdateContactTimer
PlayerDirectionReversalBurst_InstallFinishPose:
    move.w  #PlayerPose_DirectionReversalFinish, playerRequestedPose(a5)
    ori.b  #(1<<CollisionList0Bit|1<<CollisionList6Bit), recCollisionMembership(a5)
PlayerDirectionReversalBurst_UpdateContactDeceleration:
    bsr.w  PlayerGroundAttack_HandleContactTimer
    tst.l  recMotionX(a5)
    beq.w  PlayerEnterGroundControlPhase
    rts

PlayerDirectionReversalBurst_SetHorizontalVelocityFromFacing:
/*
 * The parser's final accepted input bit 2 selects -4.0 or +4.0 motion and keeps display
 * orientation bit $0E.3 in sync with that direction.
 */
    btst  #PadButton_LeftBit, playerDirectionSequenceAcceptedInput(a5)
    beq.opt  PlayerDirectionReversalBurst_MoveRight
    move.l  #-0x40000, recMotionX(a5)
    bset  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    rts
PlayerDirectionReversalBurst_MoveRight:
    move.l  #0x40000, recMotionX(a5)
    bclr  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    rts

PlayerEnterSurfaceInputProtocol:
/*
 * Initialize phase $9C with pose $8C and a positive control byte at $CC.
 */
    move.w  #PlayerState_SurfaceInputProtocol, playerState(a5)
    move.b  #(1<<CollisionList0Bit|1<<CollisionList4Bit|1<<CollisionList6Bit), recCollisionMembership(a5)
    move.w  #PlayerPose_SurfaceHold, playerRequestedPose(a5)
    ori.w  #RecControl_ApplyMotionX|RecControl_ApplyMotionY, recRenderState(a5)
    clr.l  recMotionX(a5)
    clr.l  recMotionY(a5)
    move.b  #0x1, playerSurfaceInputProtocol(a5)
    rts

PlayerSurfaceInputProtocol:
/*
 * phase $9C only remains active on surface mode $76 == 4. Contact and
 * signed recByteMappingTimer(a5) drives a small three-value protocol in byte $CC.
 */
    move.w  playerSurfaceContact(a5), d0
    bne.opt  PlayerSurfaceInputProtocol_ValidateSurfaceSide
    clr.b  playerSurfaceInputProtocol(a5)
    bra.w  PlayerEnterAirborneSpawnPhase
PlayerSurfaceInputProtocol_ValidateSurfaceSide:
    cmpi.w  #0x4, playerSurfaceSideClass(a5)
    beq.opt  PlayerSurfaceInputProtocol_ProcessContact
    clr.b  playerSurfaceInputProtocol(a5)
    bra.w  PlayerEnterGroundControlPhase
PlayerSurfaceInputProtocol_ProcessContact:
    btst  #CollisionStatus_Damage0SubjectBit, recCollisionStatus(a5)
    beq.opt  PlayerSurfaceInputProtocol_UpdateControlProtocol
    tst.w  recVitality(a5)
    bmi.opt  PlayerSurfaceInputProtocol_ChooseDamageTransition
    beq.opt  PlayerSurfaceInputProtocol_ChooseDamageTransition
    tst.b  playerSurfaceInputProtocol(a5)
    bmi.opt  PlayerSurfaceInputProtocol_StartContactTimer
PlayerSurfaceInputProtocol_ChooseDamageTransition:
    btst  #CollisionPolicy_ReceivedAttackTagBit, recCollisionPolicy(a5)
    beq.w  PlayerEnterPhase_6C_StationaryReaction
    bra.w  PlayerEnterDamageReactionLaunchPhase
PlayerSurfaceInputProtocol_StartContactTimer:
    move.w  #0x10, playerTimedEffectTimer(a5)
PlayerSurfaceInputProtocol_UpdateControlProtocol:
    tst.b  recByteMappingTimer(a5)
    bpl.opt  PlayerSurfaceInputProtocol_Return
    tst.b  playerSurfaceInputProtocol(a5)
    beq.w  PlayerEnterGroundControlPhase
    bpl.opt  PlayerSurfaceInputProtocol_ArmControlProtocol
    move.b  playerHeldInput(a5), d0
    andi.b  #PadButton_BMask+PadButton_CMask, d0
    cmpi.b  #PadButton_BMask+PadButton_CMask, d0
    beq.opt  PlayerSurfaceInputProtocol_Return
    move.w  #PlayerPose_SurfaceRelease, playerRequestedPose(a5)
    clr.b  playerSurfaceInputProtocol(a5)
    rts
PlayerSurfaceInputProtocol_ArmControlProtocol:
    move.b  #0x80, playerSurfaceInputProtocol(a5)
PlayerSurfaceInputProtocol_Return:
    rts

PlayerEnterPhase_78_TimedAttackContact:
/*
 * Start timer 12; the 13th later primary update expires. Secondary bounds
 * are signed top/bottom/left/right bytes, independent of the animation cursor.
 */
    move.b  #Sfx_PlayerStrike, d0
    jsr  SoundCommandQueue_Enqueue.l
    move.w  #PlayerState_TimedAttackContact, playerState(a5)
    move.b  #(1<<CollisionList0Bit|1<<CollisionList4Bit|1<<CollisionList6Bit), recCollisionMembership(a5)
    bset  #CollisionPolicy_AttackTagBit, recCollisionPolicy(a5)
    move.l  #RecBounds(-8, 8, -8, 48), recSecondaryBoundsLocalTop(a5)
    bsr.w  PlayerAttack_SetDifficultyDamage
    move.w  #PlayerPose_TimedAttackContact, playerRequestedPose(a5)
    clr.w  playerInstalledPose(a5)
    ori.w  #RecControl_ApplyMotionX|RecControl_ApplyMotionY, recRenderState(a5)
    clr.l  recMotionX(a5)
    clr.l  recMotionY(a5)
    move.w  #0xC, playerActionTimer(a5)
    clr.w  playerContactTimer(a5)
    rts

PlayerPhase_78_TimedAttackContact:
/*
 * Count down $92, preserving the standard grounded damage transitions.
 * During the active interval a zero animation cursor uses contact hold;
 * nonzero cursors restore active collision/render flags.
 */
    move.w  playerSurfaceContact(a5), d0
    beq.w  PlayerEnterAirborneSpawnPhase
    bclr  #CollisionStatus_Damage0SubjectBit, recCollisionStatus(a5)
    beq.opt  PlayerPhase_78_TimedAttackContact_TickActionTimer
    cmpi.w  #0x8, playerSurfaceSideClass(a5)
    bge.opt  PlayerPhase_78_TimedAttackContact_ChooseHighSideContactPhase
    btst  #CollisionPolicy_ReceivedAttackTagBit, recCollisionPolicy(a5)
    beq.w  PlayerEnterPhase_6C_StationaryReaction
    bra.w  PlayerEnterDamageReactionLaunchPhase
PlayerPhase_78_TimedAttackContact_ChooseHighSideContactPhase:
    btst  #CollisionPolicy_ReceivedAttackTagBit, recCollisionPolicy(a5)
    beq.w  PlayerEnterPhase_90_StationaryReaction
    bra.w  PlayerEnterDamageReactionLaunchPhase
PlayerPhase_78_TimedAttackContact_TickActionTimer:
    subq.w  #0x1, playerActionTimer(a5)
    bmi.w  PlayerEnterGroundControlPhase
    tst.b  recByteMappingCursor(a5)
    beq.opt  PlayerPhase_78_TimedAttackContact_AnimationComplete
    ori.w  #RecControl_ApplyMotionX|RecControl_ApplyMotionY, recRenderState(a5)
    move.b  recCollisionMembership(a5), d0
    ori.b  #(1<<CollisionList0Bit|1<<CollisionList6Bit), d0
    bclr  #0x6, d0
    move.b  d0, recCollisionMembership(a5)
    rts
PlayerPhase_78_TimedAttackContact_AnimationComplete:
    andi.b  #~(1<<CollisionList0Bit|1<<CollisionList6Bit)&0xFF, recCollisionMembership(a5)
    bra.w  PlayerGroundAttack_HandleContactTimer

PlayerEnterPhase_7C_AirborneAttackContact:
/*
 * phase $7C shares phase $78's packed attack bounds but uses pose $AD and
 * marks playerAirborneAttackLatch ($AA) before entering its collision-sensitive handler.
 */
    move.b  #Sfx_PlayerStrike, d0
    jsr  SoundCommandQueue_Enqueue.l
    move.w  #PlayerState_AirborneAttackContact, playerState(a5)
    move.b  #(1<<CollisionList0Bit|1<<CollisionList4Bit|1<<CollisionList6Bit), recCollisionMembership(a5)
    ori.w  #RecControl_ApplyMotionX|RecControl_ApplyMotionY, recRenderState(a5)
    bset  #CollisionPolicy_AttackTagBit, recCollisionPolicy(a5)
    move.l  #RecBounds(-8, 8, -8, 48), recSecondaryBoundsLocalTop(a5)
    bsr.w  PlayerAttack_SetDifficultyDamage
    move.w  #PlayerPose_AirborneAttackContact, playerRequestedPose(a5)
    clr.w  playerInstalledPose(a5)
    move.b  #0x1, playerAirborneAttackLatch(a5)
    clr.w  playerContactTimer(a5)
    rts

PlayerPhase_7C_AirborneAttackContact:
/*
 * Collision field $82 selects hanging/phase-$04 exits. Otherwise signed
 * recByteMappingTimer(a5) and vertical motion choose airborne descent or display cleanup.
 */
    move.w  playerSurfaceContact(a5), d0
    beq.opt  PlayerPhase_7C_AirborneAttackContact_CheckAirborneDamage
    btst  #SolidContact_SubjectAboveBit, recSolidContactFlags(a5)
    bne.w  PlayerEnterGroundControlPhase
    bra.w  PlayerEnterHangingControlPhase
PlayerPhase_7C_AirborneAttackContact_CheckAirborneDamage:
    bclr  #CollisionStatus_Damage0SubjectBit, recCollisionStatus(a5)
    beq.opt  PlayerPhase_7C_AirborneAttackContact_ChooseVerticalExit
    btst  #CollisionPolicy_ReceivedAttackTagBit, recCollisionPolicy(a5)
    beq.w  PlayerEnterPhase_A4_TimedAirReaction
    bra.w  PlayerEnterDamageKnockbackPhase
PlayerPhase_7C_AirborneAttackContact_ChooseVerticalExit:
    tst.b  recByteMappingTimer(a5)
    bpl.opt  PlayerPhase_7C_AirborneAttackContact_UpdateAnimation
    tst.w  recMotionY(a5)
    bmi.opt  PlayerEnterJumpAscentPhase
    bra.w  PlayerEnterAirborneControlPhase
PlayerPhase_7C_AirborneAttackContact_UpdateAnimation:
    cmpi.b  #0x8, recByteMappingCursor(a5)
    beq.opt  PlayerPhase_7C_AirborneAttackContact_AnimationComplete
    ori.w  #RecControl_ApplyMotionX|RecControl_ApplyMotionY, recRenderState(a5)
    move.b  recCollisionMembership(a5), d0
    ori.b  #(1<<CollisionList0Bit|1<<CollisionList6Bit), d0
    bclr  #0x6, d0
    move.b  d0, recCollisionMembership(a5)
    rts
PlayerPhase_7C_AirborneAttackContact_AnimationComplete:
    andi.b  #~(1<<CollisionList0Bit|1<<CollisionList6Bit)&0xFF, recCollisionMembership(a5)
    bra.w  PlayerJumpKick_UpdateContactTimer

/* Air entry only launches when direction selector +78 is zero. Re-entry
 * retains velocity; all ascent/descent tests read the integer Y motion word. */

PlayerEnterJumpAscentPhase:
/*
 * Initialize horizontal air control once, install negative vertical motion,
 * then enter phase $18. Runtime reaches this path directly from C.
 */
    move.w  playerAirDirectionSelector(a5), d0
    bne.opt  PlayerCommitJumpAscentPhase
    move.b  #Sfx_PlayerJump, d0
    jsr  SoundCommandQueue_Enqueue.l
    bsr.w  PlayerAirInputDirectionHelper
    move.l  #PlayerJump_InitialMotionY, recMotionY(a5)
    clr.b  playerAirPoseTransitionLatch(a5)
PlayerCommitJumpAscentPhase:
    move.w  #PlayerState_JumpAscent, playerState(a5)
    bsr.opt  PlayerApplyAirPoseFlag
    ori.w  #RecControl_ApplyMotionX|RecControl_ApplyMotionY, recRenderState(a5)
    bsr.w  PlayerPost_SelectJumpPoseFromDirection
    bra.opt  PlayerJumpAscent_CheckFire

PlayerJumpAscentPhase:
/*
 * Continue the rising phase while signed motion field $1C is negative.
 * Nonnegative motion transfers to PlayerEnterAirborneControlPhase.
 */
    bclr  #CollisionStatus_Damage0SubjectBit, recCollisionStatus(a5)
    beq.opt  PlayerJumpAscent_CheckActions
    btst  #CollisionPolicy_ReceivedAttackTagBit, recCollisionPolicy(a5)
    beq.w  PlayerEnterPhase_A4_TimedAirReaction
    bra.w  PlayerEnterDamageKnockbackPhase
PlayerJumpAscent_CheckActions:
    tst.w  recMotionY(a5)
    bpl.w  PlayerEnterAirborneControlPhase
    btst  #PadButton_CBit, playerPressedInput(a5)
    beq.opt  PlayerJumpAscent_CheckFire
    tst.w  playerHorizontalContactCode(a5)
    bne.w  PlayerEnterPhase_74_JumpKickRestart
    tst.b  playerAirborneAttackLatch(a5)
    beq.w  PlayerEnterJumpKickPhase
PlayerJumpAscent_CheckFire:
    btst  #PadButton_BBit, playerHeldInput(a5)
    beq.opt  PlayerJumpAscent_Return
    bsr.w  PlayerContact_TryArmDirectionalAttempt
    bne.opt  PlayerJumpAscent_Return
    tst.w  playerWeaponSelectionMode(a5)
    beq.opt  PlayerJumpAscent_TestWeaponAvailable
    move.w  playerPrimaryWeapon(a5), d0
    or.w  playerSecondaryWeapon(a5), d0
PlayerJumpAscent_TestWeaponAvailable:
    bne.w  PlayerEnterAirFireAscentPhase
    tst.b  playerAirborneAttackLatch(a5)
    beq.w  PlayerEnterPhase_7C_AirborneAttackContact
PlayerJumpAscent_Return:
    rts
PlayerApplyAirPoseFlag:
/*
 * playerAirDirectionSelector ($78) uses values $00/$04/$08/$0C, hence division by four before the
 * adjacent four-byte lookup.
 */
    move.w  playerAirDirectionSelector(a5), d0
    asr.w  #0x2, d0
    move.b  PlayerAirPoseFlags(pc, d0.w), recCollisionMembership(a5)
    rts

PlayerAirPoseFlags:
/*
 * Indexed by playerAirDirectionSelector ($78)/4.
 */
    .byte  0x00,0x8A,0x8A,0x08

PlayerAirInputDirectionHelper:
/*
 * Convert held Left/Right into signed horizontal motion and playerAirDirectionSelector ($78).
 * Object flag $0E bit 3 reverses which directional pose selector is used.
 */
    move.b  playerHeldInput(a5), d0
    btst  #PadButton_LeftBit, d0
    beq.opt  PlayerAirInput_CheckRight
    move.l  #-0x10000, recMotionX(a5)
    btst  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    bne.opt  PlayerAirInput_SelectRightFacingPose
PlayerAirInput_SelectLeftFacingPose:
    move.w  #AirDirection_AgainstFlip, playerAirDirectionSelector(a5)
    rts
PlayerAirInput_CheckRight:
    btst  #PadButton_RightBit, d0
    beq.opt  PlayerAirInput_SelectNeutralPose
    move.l  #0x10000, recMotionX(a5)
    btst  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    bne.s  PlayerAirInput_SelectLeftFacingPose
PlayerAirInput_SelectRightFacingPose:
    move.w  #AirDirection_WithFlip, playerAirDirectionSelector(a5)
    rts
PlayerAirInput_SelectNeutralPose:
    clr.l  recMotionX(a5)
    move.w  #AirDirection_Neutral, playerAirDirectionSelector(a5)
    rts

PlayerEnterAirborneSpawnPhase:
/*
 * Loss of support enters $28, clears motion and configures an air pose. The
 * entry checks fire immediately; later updates share the $1C control handler.
 */
    move.w  #PlayerState_AirborneDescent, playerState(a5)
    move.b  #(1<<CollisionList0Bit|1<<CollisionList4Bit|1<<CollisionList6Bit), recCollisionMembership(a5)
    ori.w  #RecControl_ApplyMotionX|RecControl_ApplyMotionY, recRenderState(a5)
    clr.l  recMotionX(a5)
    clr.l  recMotionY(a5)
    bsr.w  PlayerConfigureAirPose
    bra.opt  PlayerAirborne_CheckFire

PlayerEnterAirborneControlPhase:
/*
 * Selected from phase $18 when signed vertical motion becomes nonnegative.
 */
    move.w  #PlayerState_AirborneControl, playerState(a5)
    move.b  #(1<<CollisionList0Bit|1<<CollisionList4Bit|1<<CollisionList6Bit), recCollisionMembership(a5)
    ori.w  #RecControl_ApplyMotionX|RecControl_ApplyMotionY, recRenderState(a5)
    bsr.opt  PlayerConfigureAirPose
    bra.opt  PlayerAirborne_CheckFire

PlayerAirborneControlPhase:
/*
 * Shared by normal jump descent ($1C) and the phase-$28 spawn path. Contact
 * field $82/$47 can return to grounded phase $04; air B/C gates remain live.
 */
    move.w  playerSurfaceContact(a5), d0
    beq.opt  PlayerAirborne_CheckDamage
    btst  #SolidContact_SubjectAboveBit, recSolidContactFlags(a5)
    bne.w  PlayerEnterGroundControlPhase
    bra.w  PlayerEnterHangingControlPhase
PlayerAirborne_CheckDamage:
    bclr  #CollisionStatus_Damage0SubjectBit, recCollisionStatus(a5)
    beq.opt  PlayerAirborne_CheckJumpKick
    btst  #CollisionPolicy_ReceivedAttackTagBit, recCollisionPolicy(a5)
    beq.w  PlayerEnterPhase_A4_TimedAirReaction
    bra.w  PlayerEnterDamageKnockbackPhase
PlayerAirborne_CheckJumpKick:
    btst  #PadButton_CBit, playerPressedInput(a5)
    beq.opt  PlayerAirborne_CheckFire
    tst.w  playerHorizontalContactCode(a5)
    bne.w  PlayerEnterPhase_74_JumpKickRestart
    tst.b  playerAirborneAttackLatch(a5)
    beq.w  PlayerEnterJumpKickPhase
PlayerAirborne_CheckFire:
    btst  #PadButton_BBit, playerHeldInput(a5)
    beq.opt  PlayerAirborne_Return
    bsr.w  PlayerContact_TryArmDirectionalAttempt
    bne.opt  PlayerAirborne_Return
    tst.w  playerWeaponSelectionMode(a5)
    beq.opt  PlayerAirborne_TestWeaponAvailable
    move.w  playerPrimaryWeapon(a5), d0
    or.w  playerSecondaryWeapon(a5), d0
PlayerAirborne_TestWeaponAvailable:
    bne.w  PlayerEnterAirFireDescentPhase
    tst.b  playerAirborneAttackLatch(a5)
    beq.w  PlayerEnterPhase_7C_AirborneAttackContact
PlayerAirborne_Return:
    rts
PlayerConfigureAirPose:
/*
 * Choose selector $78 and pose/control word $90 from Left/Right. Directional
 * choices arm playerAirPoseTransitionLatch(a5) for the post-airborne resync.
 */
    move.b  playerHeldInput(a5), d0
    btst  #PadButton_LeftBit, d0
    beq.opt  PlayerConfigureAirPose_CheckRight
    btst  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    bne.opt  PlayerConfigureAirPose_RightFacing
PlayerConfigureAirPose_LeftFacing:
    move.w  #AirDirection_AgainstFlip, playerAirDirectionSelector(a5)
    move.w  #PlayerPose_JumpBackward, playerRequestedPose(a5)
    move.b  #AirPoseLatch_Armed, playerAirPoseTransitionLatch(a5)
    rts
PlayerConfigureAirPose_CheckRight:
    btst  #PadButton_RightBit, d0
    beq.opt  PlayerConfigureAirPose_Neutral
    btst  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    bne.s  PlayerConfigureAirPose_LeftFacing
PlayerConfigureAirPose_RightFacing:
    move.w  #AirDirection_WithFlip, playerAirDirectionSelector(a5)
    move.w  #PlayerPose_JumpForward, playerRequestedPose(a5)
    move.b  #AirPoseLatch_Armed, playerAirPoseTransitionLatch(a5)
    rts
PlayerConfigureAirPose_Neutral:
    move.w  #AirDirection_Neutral, playerAirDirectionSelector(a5)
    move.w  #PlayerPose_JumpNeutral, playerRequestedPose(a5)
    rts

PlayerEnterAirFireAscentPhase:
/*
 * Enter air fire with a launch only when +78 is zero; otherwise retain motion.
 * Both Free and Fixed Shot use this state and update the weapon owner immediately.
 */
    move.w  playerAirDirectionSelector(a5), d0
    bne.opt  PlayerCommitAirFireAscentPhase
    move.b  #Sfx_PlayerJump, d0
    jsr  SoundCommandQueue_Enqueue.l
    bsr.w  PlayerAirInputDirectionHelper
    move.l  #PlayerJump_InitialMotionY, recMotionY(a5)
    clr.b  playerAirPoseTransitionLatch(a5)
PlayerCommitAirFireAscentPhase:
    move.w  #PlayerState_AirFiringAscent, playerState(a5)
    move.b  #(1<<CollisionList0Bit|1<<CollisionList4Bit|1<<CollisionList6Bit), recCollisionMembership(a5)
    ori.w  #RecControl_ApplyMotionX|RecControl_ApplyMotionY, recRenderState(a5)
    bclr  #PlayerAttack_FacingAimBit, playerAttackFlags(a5)
    bra.opt  PlayerAirFireAscentPhase_UpdateFire

PlayerAirFireAscentPhase:
/*
 * Both shot modes fire during ascent. Nonnegative integer Y motion enters
 * $24; attack-step completion returns to $18 without necessarily relaunching.
 */
    bclr  #CollisionStatus_Damage0SubjectBit, recCollisionStatus(a5)
    beq.opt  PlayerAirFireAscent_CheckActions
    btst  #CollisionPolicy_ReceivedAttackTagBit, recCollisionPolicy(a5)
    beq.w  PlayerEnterPhase_A4_TimedAirReaction
    bra.w  PlayerEnterDamageKnockbackPhase
PlayerAirFireAscent_CheckActions:
    tst.w  recMotionY(a5)
    bpl.opt  PlayerEnterAirFireDescentPhase
    btst  #PadButton_CBit, playerPressedInput(a5)
    beq.opt  PlayerAirFireAscentPhase_UpdateFire
    tst.w  playerHorizontalContactCode(a5)
    bne.w  PlayerEnterPhase_74_JumpKickRestart
    tst.b  playerAirborneAttackLatch(a5)
    beq.w  PlayerEnterJumpKickPhase
PlayerAirFireAscentPhase_UpdateFire:
    jsr  PlayerShot_UpdateAndSelectHitbox.l
    bsr.w  PlayerContact_TryArmDirectionalAttempt
    tst.w  playerAttackStep(a5)
    beq.w  PlayerEnterJumpAscentPhase
    rts

PlayerEnterAirFireDescentPhase_Stationary:
/*
 * Alternate phase-$24 setup: clear both motion components and install pose
 * $11 immediately rather than leaving it for the next dispatch boundary.
 */
    move.w  #PlayerState_AirFiringDescent, playerState(a5)
    move.b  #(1<<CollisionList0Bit|1<<CollisionList4Bit|1<<CollisionList6Bit), recCollisionMembership(a5)
    move.w  #PlayerPose_JumpForward, playerRequestedPose(a5)
    jsr  PlayerPose_InstallRequested.l
    ori.w  #RecControl_ApplyMotionX|RecControl_ApplyMotionY, recRenderState(a5)
    clr.l  recMotionX(a5)
    clr.l  recMotionY(a5)
    move.w  #AirDirection_Neutral, playerAirDirectionSelector(a5)
    bra.opt  PlayerAirFire_UpdateAttack
PlayerEnterAirFireDescentPhase:
/*
 * Normal transition from phase $20 when signed vertical motion becomes
 * nonnegative.
 */
    move.w  #PlayerState_AirFiringDescent, playerState(a5)
    move.b  #(1<<CollisionList0Bit|1<<CollisionList4Bit|1<<CollisionList6Bit), recCollisionMembership(a5)
    ori.w  #RecControl_ApplyMotionX|RecControl_ApplyMotionY, recRenderState(a5)
    bclr  #PlayerAttack_FacingAimBit, playerAttackFlags(a5)
    bra.opt  PlayerAirFire_UpdateAttack

PlayerAirFireDescentPhase:
/*
 * Maintain firing during descent. When attack step $94 clears,
 * return to the shared phase-$1C descent setup.
 */
    move.w  playerSurfaceContact(a5), d0
    beq.opt  PlayerAirFireDescent_CheckDamage
    btst  #SolidContact_SubjectAboveBit, recSolidContactFlags(a5)
    bne.w  PlayerEnterGroundFiringPhase
    bra.w  PlayerEnterHangingFirePhase
PlayerAirFireDescent_CheckDamage:
    bclr  #CollisionStatus_Damage0SubjectBit, recCollisionStatus(a5)
    beq.opt  PlayerAirFireDescent_CheckJumpKick
    btst  #CollisionPolicy_ReceivedAttackTagBit, recCollisionPolicy(a5)
    beq.w  PlayerEnterPhase_A4_TimedAirReaction
    bra.w  PlayerEnterDamageKnockbackPhase
PlayerAirFireDescent_CheckJumpKick:
    btst  #PadButton_CBit, playerPressedInput(a5)
    beq.opt  PlayerAirFire_UpdateAttack
    tst.w  playerHorizontalContactCode(a5)
    bne.w  PlayerEnterPhase_74_JumpKickRestart
    tst.b  playerAirborneAttackLatch(a5)
    beq.opt  PlayerEnterJumpKickPhase
PlayerAirFire_UpdateAttack:
    jsr  PlayerShot_UpdateAndSelectHitbox.l
    bsr.w  PlayerContact_TryArmDirectionalAttempt
    tst.w  playerAttackStep(a5)
    beq.w  PlayerEnterAirborneControlPhase
    rts
PlayerEnterJumpKickPhase:
/*
 * Fresh C in the air with latch +AA clear enters a kick in either shot mode.
 * Left wins over Right; neutral input retains old X motion. Y motion survives.
 */
    move.b  #0xA1, d0
    jsr  SoundCommandQueue_Enqueue.l
    move.w  #PlayerState_JumpKick, playerState(a5)
    move.b  #(1<<CollisionList0Bit|1<<CollisionList4Bit|1<<CollisionList6Bit), recCollisionMembership(a5)
    ori.w  #RecControl_ApplyMotionX|RecControl_ApplyMotionY, recRenderState(a5)
    bset  #CollisionPolicy_AttackTagBit, recCollisionPolicy(a5)
    clr.b  playerAttackFlags(a5)
    clr.w  playerAttackStep(a5)
    move.b  #0x1, playerAirborneAttackLatch(a5)
    bsr.w  PlayerAttack_SetDifficultyDamage
    bsr.w  PlayerJumpKick_SetHorizontalVelocityFromInput
    bsr.w  PlayerJumpKick_ConfigureAttackBox
    clr.w  playerContactTimer(a5)
    rts

PlayerEnterJumpKickWithVerticalMotionPhase:
/*
 * Alternate setup reached from numeric phase $74. It derives horizontal
 * speed from facing and installs negative signed motion in field $1C.
 */
    move.b  #0xA1, d0
    jsr  SoundCommandQueue_Enqueue.l
    move.w  #PlayerState_JumpKick, playerState(a5)
    move.b  #(1<<CollisionList0Bit|1<<CollisionList4Bit|1<<CollisionList6Bit), recCollisionMembership(a5)
    ori.w  #RecControl_ApplyMotionX|RecControl_ApplyMotionY, recRenderState(a5)
    bset  #CollisionPolicy_AttackTagBit, recCollisionPolicy(a5)
    clr.b  playerAttackFlags(a5)
    clr.w  playerAttackStep(a5)
    move.b  #0x1, playerAirborneAttackLatch(a5)
    bsr.w  PlayerAttack_SetDifficultyDamage
    bsr.w  PlayerJumpKick_SetHorizontalVelocityFromFacing
    move.l  #-0x50000, recMotionY(a5)
    bsr.w  PlayerJumpKick_ConfigureAttackBox
    clr.w  playerContactTimer(a5)
    rts

PlayerJumpKickPhase:
/*
 * Maintain the aerial attack until landing, another transition request, or
 * the signed motion field selects the normal ascent/descent handlers.
 */
    move.w  playerSurfaceContact(a5), d0
    beq.opt  PlayerJumpKick_CheckDamage
    btst  #SolidContact_SubjectAboveBit, recSolidContactFlags(a5)
    bne.w  PlayerEnterGroundControlPhase
    bra.w  PlayerEnterHangingControlPhase
PlayerJumpKick_CheckDamage:
    bclr  #CollisionStatus_Damage0SubjectBit, recCollisionStatus(a5)
    beq.opt  PlayerJumpKick_ChooseVerticalExit
    btst  #CollisionPolicy_ReceivedAttackTagBit, recCollisionPolicy(a5)
    beq.w  PlayerEnterPhase_A4_TimedAirReaction
    bra.w  PlayerEnterDamageKnockbackPhase
PlayerJumpKick_ChooseVerticalExit:
    tst.b  recByteMappingTimer(a5)
    bpl.opt  PlayerJumpKick_CheckRestart
    tst.w  recMotionY(a5)
    bmi.w  PlayerEnterJumpAscentPhase
    bra.w  PlayerEnterAirborneControlPhase
PlayerJumpKick_CheckRestart:
/*
 * A fresh C edge can restart the attack. A nonzero
 * playerHorizontalContactCode(a5) diverts to phase $74.
 */
    btst  #PadButton_CBit, playerPressedInput(a5)
    beq.opt  PlayerJumpKick_UpdateDisplay
    tst.w  playerHorizontalContactCode(a5)
    bne.w  PlayerEnterPhase_74_JumpKickRestart
    tst.b  playerAirborneAttackLatch(a5)
    beq.w  PlayerEnterJumpKickPhase
PlayerJumpKick_UpdateDisplay:
/*
 * Animation cursor 4 uses contact hold. Other cursor values restore active
 * collision/render flags; these are animation positions, not object selectors.
 */
    cmpi.b  #0x4, recByteMappingCursor(a5)
    beq.opt  PlayerJumpKick_AnimationComplete
    ori.w  #RecControl_ApplyMotionX|RecControl_ApplyMotionY, recRenderState(a5)
    move.b  recCollisionMembership(a5), d0
    ori.b  #(1<<CollisionList0Bit|1<<CollisionList6Bit), d0
    bclr  #0x6, d0
    move.b  d0, recCollisionMembership(a5)
    rts
PlayerJumpKick_AnimationComplete:
    andi.b  #~(1<<CollisionList0Bit|1<<CollisionList6Bit)&0xFF, recCollisionMembership(a5)
PlayerJumpKick_UpdateContactTimer:
/*
 * Shared entry used by phase $A0: update the active contact countdown
 * without first changing the object's display flags.
 */
    move.w  playerContactTimer(a5), d0
    bne.opt  PlayerJumpKick_TickContactTimer
    bclr  #CollisionStatus_Damage1TargetBit, recCollisionStatus(a5)
    bne.opt  PlayerJumpKick_RegisterContact
    ori.w  #RecControl_ApplyMotionX|RecControl_ApplyMotionY, recRenderState(a5)
    bset  #CollisionList1Bit, recCollisionMembership(a5)
    rts
PlayerJumpKick_RegisterContact:
    bsr.opt  PlayerJumpKick_HandleContact
    move.w  #PlayerAttackContact_HoldUpdates, d0
PlayerJumpKick_TickContactTimer:
    subq.w  #0x1, d0
    move.w  d0, playerContactTimer(a5)
    andi.w  #~(RecControl_ApplyMotionX|RecControl_ApplyMotionY)&0xFFFF, recRenderState(a5)
    addq.b  #0x1, recByteMappingTimer(a5)
    bclr  #CollisionList1Bit, recCollisionMembership(a5)
    rts
PlayerJumpKick_HandleContact:
/*
 * Queue contact sound and tail-call the mark constructor with a midpoint.
 * Each position sum wraps at word width before signed halving, retaining
 * the original overflow behavior rather than a full-range average.
 */
    move.b  #0xAC, d0
    jsr  SoundCommandQueue_Enqueue.l
    movea.w  playerPendingBoundRecord(a5), a4
    move.w  recScreenX(a4), d0
    add.w  recScreenX(a5), d0
    asr.w  #0x1, d0
    move.w  recScreenY(a4), d1
    add.w  recScreenY(a5), d1
    asr.w  #0x1, d1
    jmp  Projectile_SpawnForegroundContactMarkAtD0D1.l

PlayerJumpKick_ConfigureAttackBox:
/*
 * Free Shot uses one box; Fixed Shot chooses rising/falling with Up before
 * Down, then integer Y motion. Packed bounds are signed top/bottom/left/right.
 */
    tst.w  playerShotVariant(a5)
    bne.opt  PlayerJumpKick_ConfigureDirectionalAttackBox
    move.w  #PlayerPose_JumpKickRising, playerRequestedPose(a5)
    move.l  #RecBounds(-8, 8, -24, 32), recSecondaryBoundsLocalTop(a5)
    rts
PlayerJumpKick_ConfigureDirectionalAttackBox:
    move.b  playerHeldInput(a5), d0
    btst  #PadButton_UpBit, d0
    bne.opt  PlayerJumpKick_UseRisingAttackBox
    btst  #PadButton_DownBit, d0
    bne.opt  PlayerJumpKick_UseFallingAttackBox
    tst.w  recMotionY(a5)
    bpl.opt  PlayerJumpKick_UseFallingAttackBox
PlayerJumpKick_UseRisingAttackBox:
    move.w  #PlayerPose_JumpKickRising, playerRequestedPose(a5)
    move.l  #RecBounds(-16, 8, -8, 28), recSecondaryBoundsLocalTop(a5)
    rts
PlayerJumpKick_UseFallingAttackBox:
    move.w  #PlayerPose_JumpKickFalling, playerRequestedPose(a5)
    move.l  #RecBounds(0, 24, -8, 28), recSecondaryBoundsLocalTop(a5)
    rts

PlayerJumpKick_SetHorizontalVelocityFromInput:
/*
 * Left/right input chooses a signed 16.16 horizontal speed of $30000.
 */
    move.b  playerHeldInput(a5), d0
    btst  #PadButton_LeftBit, d0
    beq.opt  PlayerJumpKickVelocity_CheckRight
    move.l  #-0x30000, recMotionX(a5)
    rts
PlayerJumpKickVelocity_CheckRight:
    btst  #PadButton_RightBit, d0
    beq.opt  PlayerJumpKickVelocity_Return
    move.l  #0x30000, recMotionX(a5)
PlayerJumpKickVelocity_Return:
    rts

PlayerJumpKick_SetHorizontalVelocityFromFacing:
/*
 * Facing bit $0E.3 selects the same speed without reading current input.
 */
    btst  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    bne.opt  PlayerJumpKickVelocity_MoveLeft
    move.l  #0x30000, recMotionX(a5)
    rts
PlayerJumpKickVelocity_MoveLeft:
    move.l  #-0x30000, recMotionX(a5)
    rts

PlayerJumpKick_AdjustHorizontalVelocity:
/*
 * Apply a signed $20000 horizontal impulse according to facing.
 */
    btst  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    bne.opt  PlayerJumpKickVelocity_ImpulseRight
    subi.l  #0x20000, recMotionX(a5)
    rts
PlayerJumpKickVelocity_ImpulseRight:
    addi.l  #0x20000, recMotionX(a5)
    rts
PlayerEnterPhase_74_JumpKickRestart:
/*
 * Numeric phase $74 entry. It plays sound $B0, clears both motion
 * components, and derives facing from field $85.2.
 */
    move.b  #0xB0, d0
    jsr  SoundCommandQueue_Enqueue.l
    move.w  #PlayerState_JumpKickRestart, playerState(a5)
    move.b  #(1<<CollisionList0Bit|1<<CollisionList4Bit|1<<CollisionList6Bit), recCollisionMembership(a5)
    ori.w  #RecControl_ApplyMotionX|RecControl_ApplyMotionY, recRenderState(a5)
    clr.b  playerAttackFlags(a5)
    clr.w  playerAttackStep(a5)
    move.w  #PlayerPose_JumpKickRestart, playerRequestedPose(a5)
    bsr.opt  PlayerPhase_74_JumpKickRestart_UpdateFacing
    clr.l  recMotionX(a5)
    clr.l  recMotionY(a5)
    rts

PlayerPhase_74_JumpKickRestart:
/*
 * phase $74 shares the usual landing/transition gates. A negative field
 * recByteMappingTimer(a5) re-enters the alternate jump-kick setup.
 */
    move.w  playerSurfaceContact(a5), d0
    beq.opt  PlayerPhase_74_JumpKickRestart_CheckDamage
    btst  #SolidContact_SubjectAboveBit, recSolidContactFlags(a5)
    bne.w  PlayerEnterGroundControlPhase
    bra.w  PlayerEnterHangingControlPhase
PlayerPhase_74_JumpKickRestart_CheckDamage:
    bclr  #CollisionStatus_Damage0SubjectBit, recCollisionStatus(a5)
    beq.opt  PlayerPhase_74_JumpKickRestart_CheckJumpKickRestart
    btst  #CollisionPolicy_ReceivedAttackTagBit, recCollisionPolicy(a5)
    beq.w  PlayerEnterPhase_A4_TimedAirReaction
    bra.w  PlayerEnterDamageKnockbackPhase
PlayerPhase_74_JumpKickRestart_CheckJumpKickRestart:
    tst.b  recByteMappingTimer(a5)
    bmi.w  PlayerEnterJumpKickWithVerticalMotionPhase
    rts

PlayerPhase_74_JumpKickRestart_UpdateFacing:
    btst  #HorizContact_FaceRightBit, playerHorizontalContactCodeLowByte(a5)
    beq.opt  PlayerPhase_74_JumpKickRestart_FaceLeft
    bclr  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    rts
PlayerPhase_74_JumpKickRestart_FaceLeft:
    bset  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    rts

PlayerEnterLowSlidePhase:
/*
 * Down+C from grounded control enters the Low Slide. Enable attack flag
 * $23.5, install packed collision data, clear vertical motion, and launch
 * horizontally at signed speed $50000.
 */
    move.b  #0xA1, d0
    jsr  SoundCommandQueue_Enqueue.l
    move.w  #PlayerState_LowSlide, playerState(a5)
    move.b  #(1<<CollisionList0Bit|1<<CollisionList4Bit|1<<CollisionList6Bit), recCollisionMembership(a5)
    ori.w  #RecControl_ApplyMotionX|RecControl_ApplyMotionY, recRenderState(a5)
    bset  #CollisionPolicy_AttackTagBit, recCollisionPolicy(a5)
    move.l  #RecBounds(0, 16, -8, 24), recSecondaryBoundsLocalTop(a5)
    bsr.w  PlayerAttack_SetDifficultyDamage
    move.w  #PlayerPose_LowSlide, playerRequestedPose(a5)
    clr.b  playerAttackFlags(a5)
    clr.w  playerAttackStep(a5)
    clr.l  recMotionY(a5)
    clr.w  playerContactTimer(a5)
    bsr.w  PlayerAnimation_SelectFromInput
/*
 * @input A5 on-foot or cart record; HFlip selects launch direction
 * @preserve D0-D7 A0-A6
 * @effect replace X motion with -5.0/+5.0; no pose/state/other velocity writes
 * @note Final MOVE.L leaves N from launch direction, Z=V=C=0, X retained.
 */
PlayerLowSlide_LaunchHorizontally:
    btst  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    beq.opt  PlayerLowSlide_LaunchRight
    move.l  #-0x50000, recMotionX(a5)
    rts
PlayerLowSlide_LaunchRight:
    move.l  #0x50000, recMotionX(a5)
    rts

PlayerLowSlidePhase:
/*
 * Resolve non-grounded objects through the spawn-airborne entry. The common
 * flag gates below are shared with other grounded attack phases.
 */
    move.w  playerSurfaceContact(a5), d0
    beq.w  PlayerEnterAirborneSpawnPhase
    bclr  #CollisionStatus_Damage0SubjectBit, recCollisionStatus(a5)
    beq.opt  PlayerLowSlide_CheckTermination
    cmpi.w  #0x8, playerSurfaceSideClass(a5)
    bge.opt  PlayerLowSlide_ChooseHighSideContactPhase
    btst  #CollisionPolicy_ReceivedAttackTagBit, recCollisionPolicy(a5)
    beq.w  PlayerEnterPhase_6C_StationaryReaction
    bra.w  PlayerEnterDamageReactionLaunchPhase
PlayerLowSlide_ChooseHighSideContactPhase:
    btst  #CollisionPolicy_ReceivedAttackTagBit, recCollisionPolicy(a5)
    beq.w  PlayerEnterPhase_90_StationaryReaction
    bra.w  PlayerEnterDamageReactionLaunchPhase
PlayerLowSlide_CheckTermination:
/*
 * A negative transition byte ends the slide in crouch or normal ground
 * control according to the sign of playerBoundarySurfaceFlags(a5).
 */
    tst.b  recByteMappingTimer(a5)
    bpl.opt  PlayerLowSlide_UpdateContact
    tst.b  playerBoundarySurfaceFlags(a5)
    bpl.w  PlayerEnterCrouchControlPhase
    bmi.w  PlayerEnterGroundControlPhase
PlayerLowSlide_UpdateContact:
/*
 * Signed animation cursors below 4 use active flags; 4 uses contact hold,
 * and greater values additionally widen the attack box before contact hold.
 */
    cmpi.b  #0x4, recByteMappingCursor(a5)
    blt.opt  PlayerLowSlide_SetActiveFlags
    beq.opt  PlayerGroundAttack_HandleContactTimer
    move.l  #RecBounds(-16, 16, -8, 16), recSecondaryBoundsLocalTop(a5)
    bra.opt  PlayerGroundAttack_HandleContactTimer
PlayerLowSlide_SetActiveFlags:
    ori.w  #RecControl_ApplyMotionX|RecControl_ApplyMotionY, recRenderState(a5)
    bclr  #CollisionList1Bit, recCollisionMembership(a5)
    rts
/*
 * @input A5 player/cart with contact timer +$0D2, status bit 6 and a valid +$040 link
 * @trash D0 D1 D2 A4
 * @effect zero timer consumes contact bit 6, queues sound/optional foreground
 *         mark, seeds hold 4 and immediately ticks to 3; live hold suppresses
 *         motion-enable bits 10/11 and membership bit 6 without consuming new hits
 * @note No-contact zero enables membership bit 6; return CCR/X are path-dependent.
 */
PlayerGroundAttack_HandleContactTimer:
    move.w  playerContactTimer(a5), d0
    bne.opt  PlayerGroundAttack_TickContactTimer
    bclr  #CollisionStatus_Damage1TargetBit, recCollisionStatus(a5)
    bne.opt  PlayerGroundAttack_RegisterContact
    ori.w  #RecControl_ApplyMotionX|RecControl_ApplyMotionY, recRenderState(a5)
    bset  #CollisionList1Bit, recCollisionMembership(a5)
    rts
PlayerGroundAttack_RegisterContact:
    bsr.w  PlayerJumpKick_HandleContact
    move.w  #PlayerAttackContact_HoldUpdates, d0
PlayerGroundAttack_TickContactTimer:
    subq.w  #0x1, d0
    move.w  d0, playerContactTimer(a5)
    andi.w  #~(RecControl_ApplyMotionX|RecControl_ApplyMotionY)&0xFFFF, recRenderState(a5)
    bclr  #CollisionList1Bit, recCollisionMembership(a5)
    rts

PlayerEnterHangingControlPhase:
/*
 * Enter underside platform control: sound $B1, no motion, hanging pose $16.
 */
    move.b  #0xB1, d0
    jsr  SoundCommandQueue_Enqueue.l
    move.w  #PlayerState_HangingControl, playerState(a5)
    move.b  #(1<<CollisionList0Bit|1<<CollisionList4Bit|1<<CollisionList6Bit), recCollisionMembership(a5)
    ori.w  #RecControl_ApplyMotionX|RecControl_ApplyMotionY, recRenderState(a5)
    move.w  #PlayerPose_Hang, playerRequestedPose(a5)
    clr.l  recMotionX(a5)
    clr.l  recMotionY(a5)

PlayerHangingControlPhase:
/*
 * Maintain the underside attachment referenced by field $82. Losing it
 * enters airborne phase $28; the contact flag can return to ground control.
 */
    move.w  playerSurfaceContact(a5), d0
    beq.w  PlayerEnterAirborneSpawnPhase
    btst  #SolidContact_SubjectAboveBit, recSolidContactFlags(a5)
    bne.w  PlayerEnterGroundControlPhase
    bclr  #CollisionStatus_Damage0SubjectBit, recCollisionStatus(a5)
    beq.opt  PlayerHanging_CheckInput
    btst  #CollisionPolicy_ReceivedAttackTagBit, recCollisionPolicy(a5)
    beq.w  PlayerEnterPhase_8C_HangingReaction
    bra.w  PlayerEnterDamageKnockbackPhase
PlayerHanging_CheckInput:
/*
 * C while hanging: Down drops to descent. On attachment subtype $30, Up
 * selects the attacking climb flip; other combinations jump or detach.
 */
    btst  #PadButton_CBit, playerPressedInput(a5)
    beq.opt  PlayerHanging_CheckFire
    btst  #PadButton_DownBit, playerHeldInput(a5)
    bne.w  PlayerEnterAirborneControlPhase
    move.w  playerSurfaceContact(a5), d0
    andi.w  #PlayerSurface_KindMask, d0
    cmpi.w  #PlayerSurface_Platform, d0
    bne.opt  PlayerHanging_CheckGenericAttachmentUp
    btst  #PadButton_UpBit, playerHeldInput(a5)
    bne.w  PlayerEnterHangingClimbFlipPhase
    bra.w  PlayerEnterJumpAscentPhase
PlayerHanging_CheckGenericAttachmentUp:
    btst  #PadButton_UpBit, playerHeldInput(a5)
    beq.w  PlayerEnterAirborneControlPhase
PlayerHanging_CheckFire:
/*
 * B enters hanging fire when the selected weapon fields allow it.
 */
    btst  #PadButton_BBit, playerHeldInput(a5)
    beq.opt  PlayerHanging_UpdatePose
    tst.w  playerWeaponSelectionMode(a5)
    beq.opt  PlayerHanging_TestWeaponAvailable
    move.w  playerPrimaryWeapon(a5), d0
    or.w  playerSecondaryWeapon(a5), d0
PlayerHanging_TestWeaponAvailable:
    bne.opt  PlayerEnterHangingFirePhase
    tst.b  playerAirborneAttackLatch(a5)
    beq.w  PlayerEnterPhase_7C_AirborneAttackContact
PlayerHanging_UpdatePose:
    bra.w  PlayerAnimation_SelectFromInput
PlayerEnterHangingFirePhase:
/*
 * Freeze both motion components while retaining the underside attachment.
 */
    move.w  #PlayerState_HangingFiring, playerState(a5)
    move.b  #(1<<CollisionList0Bit|1<<CollisionList4Bit|1<<CollisionList6Bit), recCollisionMembership(a5)
    ori.w  #RecControl_ApplyMotionX|RecControl_ApplyMotionY, recRenderState(a5)
    bclr  #PlayerAttack_FacingAimBit, playerAttackFlags(a5)
    clr.l  recMotionX(a5)
    clr.l  recMotionY(a5)

PlayerHangingFirePhase:
/*
 * Hanging counterpart of the airborne firing loop. Detaching chooses the
 * matching phase-$24 entry; releasing fire returns to hanging control.
 */
    move.w  playerSurfaceContact(a5), d0
    beq.w  PlayerEnterAirFireDescentPhase_Stationary
    btst  #SolidContact_SubjectAboveBit, recSolidContactFlags(a5)
    bne.w  PlayerEnterGroundFiringPhase
    bclr  #CollisionStatus_Damage0SubjectBit, recCollisionStatus(a5)
    beq.opt  PlayerHangingFire_CheckInput
    btst  #CollisionPolicy_ReceivedAttackTagBit, recCollisionPolicy(a5)
    beq.w  PlayerEnterPhase_8C_HangingReaction
    bra.w  PlayerEnterDamageKnockbackPhase
PlayerHangingFire_CheckInput:
    btst  #PadButton_CBit, playerPressedInput(a5)
    beq.opt  PlayerHangingFire_UpdateAttack
    btst  #PadButton_DownBit, playerHeldInput(a5)
    bne.w  PlayerEnterAirFireDescentPhase
    move.w  playerSurfaceContact(a5), d0
    andi.w  #PlayerSurface_KindMask, d0
    cmpi.w  #PlayerSurface_Platform, d0
    bne.opt  PlayerHangingFire_CheckGenericAttachmentUp
    btst  #PadButton_UpBit, playerHeldInput(a5)
    bne.opt  PlayerEnterHangingClimbFlipPhase
    bra.w  PlayerEnterAirFireAscentPhase
PlayerHangingFire_CheckGenericAttachmentUp:
    btst  #PadButton_UpBit, playerHeldInput(a5)
    beq.w  PlayerEnterAirFireDescentPhase
PlayerHangingFire_UpdateAttack:
    jsr  PlayerShot_UpdateAndSelectHitbox.l
    tst.w  playerAttackStep(a5)
    beq.w  PlayerEnterHangingControlPhase
    rts

PlayerEnterHangingClimbFlipPhase:
/*
 * Up+C on the supported attachment starts the attacking flip-up animation.
 */
    move.b  #0xA1, d0
    jsr  SoundCommandQueue_Enqueue.l
    move.w  #PlayerState_HangingClimbFlip, playerState(a5)
    move.b  #(1<<CollisionList4Bit), recCollisionMembership(a5)
    ori.w  #RecControl_ApplyMotionX|RecControl_ApplyMotionY, recRenderState(a5)
    bset  #CollisionPolicy_AttackTagBit, recCollisionPolicy(a5)
    bsr.w  PlayerAttack_SetDifficultyDamage
    move.w  #PlayerPose_HangClimbFlip, playerRequestedPose(a5)
    clr.l  recMotionX(a5)
    clr.l  recMotionY(a5)
    clr.b  playerAttackFlags(a5)
    clr.w  playerAttackStep(a5)
    clr.w  playerContactTimer(a5)
    rts

PlayerHangingClimbFlipPhase:
/*
 * On animation completion, move the player up by `$2A` pixels and resume
 * normal ground control, retaining Y fraction. Animation cursors 8/12 select
 * the two attack boxes; other cursors leave bounds and contact hold alone.
 */
    move.w  playerSurfaceContact(a5), d0
    beq.w  PlayerEnterAirborneSpawnPhase
    btst  #SolidContact_SubjectAboveBit, recSolidContactFlags(a5)
    bne.w  PlayerEnterGroundControlPhase
    tst.b  recByteMappingTimer(a5)
    bpl.opt  PlayerHangingClimbFlip_UpdateContact
    subi.w  #0x2A, recScreenY(a5)
    bra.w  PlayerEnterGroundControlPhase
PlayerHangingClimbFlip_UpdateContact:
    move.b  recByteMappingCursor(a5), d0
    cmpi.b  #0x8, d0
    beq.opt  PlayerHangingClimbFlip_UseDefaultCollisionBox
    cmpi.b  #0xC, d0
    bne.opt  PlayerHangingClimbFlip_Return
    move.l  #RecBounds(-40, 0, -16, 48), recSecondaryBoundsLocalTop(a5)
    bra.opt  PlayerHangingClimbFlip_UpdateContactTimer
PlayerHangingClimbFlip_UseDefaultCollisionBox:
    move.l  #RecBounds(0, 40, -16, 48), recSecondaryBoundsLocalTop(a5)
PlayerHangingClimbFlip_UpdateContactTimer:
    move.w  playerContactTimer(a5), d0
    bne.opt  PlayerHangingClimbFlip_TickContactTimer
    bclr  #CollisionStatus_Damage1TargetBit, recCollisionStatus(a5)
    bne.opt  PlayerHangingClimbFlip_RegisterContact
    bset  #CollisionList1Bit, recCollisionMembership(a5)
    rts
PlayerHangingClimbFlip_RegisterContact:
    bsr.w  PlayerJumpKick_HandleContact
    move.w  #PlayerAttackContact_HoldUpdates, d0
PlayerHangingClimbFlip_TickContactTimer:
    subq.w  #0x1, d0
    move.w  d0, playerContactTimer(a5)
    addq.b  #0x1, recByteMappingTimer(a5)
PlayerHangingClimbFlip_Return:
    bclr  #CollisionList1Bit, recCollisionMembership(a5)
    rts

PlayerEnterHangingDropFlipPhase:
/*
 * Start the inverse platform-edge animation from above the platform.
 */
    move.b  #Sfx_PlayerStrike, d0
    jsr  SoundCommandQueue_Enqueue.l
    move.w  #PlayerState_HangingDropFlip, playerState(a5)
    move.b  #(1<<CollisionList4Bit), recCollisionMembership(a5)
    ori.w  #RecControl_ApplyMotionX|RecControl_ApplyMotionY, recRenderState(a5)
    move.w  #PlayerPose_HangDropFlip, playerRequestedPose(a5)
    clr.l  recMotionX(a5)
    clr.l  recMotionY(a5)
    clr.b  playerAttackFlags(a5)
    clr.w  playerAttackStep(a5)
    rts

PlayerHangingDropFlipPhase:
/*
 * Completion moves the player down by `$2A`, clears the top-contact flag,
 * and transfers to hanging control beneath the platform, retaining Y fraction.
 */
    move.w  playerSurfaceContact(a5), d0
    beq.w  PlayerEnterAirborneSpawnPhase
    tst.b  recByteMappingTimer(a5)
    bpl.opt  PlayerHangingDropFlip_Return
    addi.w  #0x2A, recScreenY(a5)
    bclr  #SolidContact_SubjectAboveBit, recSolidContactFlags(a5)
    bra.w  PlayerEnterHangingControlPhase
PlayerHangingDropFlip_Return:
    rts

PlayerEnterPhase_6C_StationaryReaction:
/*
 * Numeric boundary entry. It clears both motion components and selects
 * field $90 from playerLinkedRecordSideFlags ($97).1.
 */
    move.b  #Dpcm_PlayerDamage, d0
    jsr  SoundCommandQueue_Enqueue.l
    move.w  #PlayerState_StationaryReaction, playerState(a5)
    clr.b  playerAttackFlags(a5)
    clr.w  playerAttackStep(a5)
    ori.w  #RecControl_ApplyMotionX|RecControl_ApplyMotionY, recRenderState(a5)
    move.b  #(1<<CollisionList4Bit), recCollisionMembership(a5)
    clr.b  recCollisionStatus(a5)
    clr.l  recMotionX(a5)
    clr.l  recMotionY(a5)
    btst  #PlayerLinkedSide_FromBehindBit, playerLinkedRecordSideFlags(a5)
    bne.opt  PlayerEnterPhase_6C_StationaryReaction_UseAlternatePose
    move.w  #PlayerPose_ContactReaction, playerRequestedPose(a5)
    rts
PlayerEnterPhase_6C_StationaryReaction_UseAlternatePose:
    move.w  #PlayerPose_ContactReactionFromBehind, playerRequestedPose(a5)
    rts

/*
 * Stationary grounded non-knockback contact flinch variants selected when
 * CollisionPolicy_ReceivedAttackTagBit is clear: phase $6C for level/upright
 * support (playerSurfaceSideClass < 8) and phase $90 for steep slopes (>= 8).
 */

PlayerPhase_6C_StationaryReaction:
/*
 * Negative animation timer resumes ground control. The entry chooses pose
 * $7E/$81 from linked-side bit 1 and stops both axes.
 */
    tst.b  recByteMappingTimer(a5)
    bmi.w  PlayerEnterGroundControlPhase
    rts

PlayerEnterPhase_90_StationaryReaction:
/*
 * Numeric phase-$90 entry. It shares sound $E7 and the stationary flag
 * setup with phase $6C, but selects pose $89/$88 from playerLinkedRecordSideFlags ($97).1.
 */
    move.b  #Dpcm_PlayerDamage, d0
    jsr  SoundCommandQueue_Enqueue.l
    move.w  #PlayerState_AlternateStationaryReaction, playerState(a5)
    clr.b  playerAttackFlags(a5)
    clr.w  playerAttackStep(a5)
    ori.w  #RecControl_ApplyMotionX|RecControl_ApplyMotionY, recRenderState(a5)
    move.b  #(1<<CollisionList4Bit), recCollisionMembership(a5)
    clr.b  recCollisionStatus(a5)
    clr.l  recMotionX(a5)
    clr.l  recMotionY(a5)
    btst  #PlayerLinkedSide_FromBehindBit, playerLinkedRecordSideFlags(a5)
    bne.opt  PlayerEnterPhase_90_StationaryReaction_UseAlternatePose
    move.w  #PlayerPose_HighSideContactReaction, playerRequestedPose(a5)
    rts
PlayerEnterPhase_90_StationaryReaction_UseAlternatePose:
    move.w  #PlayerPose_HighSideContactReactionFromBehind, playerRequestedPose(a5)
    rts

/*
 * Damage launch -> landing -> recovery; nonpositive health enters death.
 * Adjacent reaction variants retain structural names without a distinct move
 * identity. Their entry conditions, motion and animation remain explicit.
 */

PlayerPhase_90_StationaryReaction:
/*
 * Numeric stationary reaction; animation completion resumes ground control.
 */
    tst.b  recByteMappingTimer(a5)
    bmi.w  PlayerEnterGroundControlPhase
    rts

PlayerEnterPhase_8C_HangingReaction:
/*
 * Numeric hanging-related reaction variant selected by the same one-frame
 * flags that select the confirmed damage entry in other control modes.
 */
    move.b  #Dpcm_PlayerDamage, d0
    jsr  SoundCommandQueue_Enqueue.l
    move.w  #PlayerState_HangingReaction, playerState(a5)
    clr.b  playerAttackFlags(a5)
    clr.w  playerAttackStep(a5)
    ori.w  #RecControl_ApplyMotionX|RecControl_ApplyMotionY, recRenderState(a5)
    move.b  #(1<<CollisionList4Bit), recCollisionMembership(a5)
    clr.b  recCollisionStatus(a5)
    move.w  #PlayerPose_HangContactReaction, playerRequestedPose(a5)
    clr.l  recMotionX(a5)
    clr.l  recMotionY(a5)
    rts

PlayerPhase_8C_HangingReaction:
/*
 * Animation completion returns to underside hanging control.
 */
    tst.b  recByteMappingTimer(a5)
    bmi.w  PlayerEnterHangingControlPhase
    rts

PlayerEnterDamageReactionLaunchPhase:
/*
 * Numeric launched-reaction variant. It selects a pose through the four-word
 * table below and installs negative vertical motion.
 */
    move.b  #Dpcm_PlayerDamage, d0
    jsr  SoundCommandQueue_Enqueue.l
    move.w  #PlayerState_ReactionLaunch, playerState(a5)
    clr.b  playerAttackFlags(a5)
    clr.w  playerAttackStep(a5)
    ori.w  #RecControl_ApplyMotionX|RecControl_ApplyMotionY, recRenderState(a5)
    move.b  #(1<<CollisionList4Bit), recCollisionMembership(a5)
    clr.b  recCollisionStatus(a5)
    bsr.opt  PlayerDamage_SetHorizontalKnockback
    move.l  #-0x50000, recMotionY(a5)
    move.b  playerLinkedRecordSideFlags(a5), d0
    andi.w  #(1<<PlayerLinkedSide_FromBehindBit|1<<PlayerLinkedSide_BelowBit), d0
    move.w  PlayerDamageReactionPoseTable(pc, d0.w), playerRequestedPose(a5)
    rts

PlayerDamageReactionPoseTable:
/*
 * Indexed by bits 1-2 of playerLinkedRecordSideFlags ($97).
 */
    .2byte  PlayerPose_DamageLaunch,PlayerPose_DamageLaunchFromBehind,PlayerPose_DamageLaunchBelow,PlayerPose_DamageLaunchBelowFromBehind

PlayerDamageReactionLaunchPhase:
/*
 * On contact, choose death when health is nonpositive; otherwise enter the
 * common damage-recovery landing phase.
 */
    move.w  playerSurfaceContact(a5), d0
    beq.opt  PlayerDamageReactionLaunchPhase_Return
    tst.w  recVitality(a5)
    bmi.w  PlayerEnterDeathPhase
    beq.w  PlayerEnterDeathPhase
    bra.w  PlayerEnterDamageRecoveryPhase
PlayerDamageReactionLaunchPhase_Return:
    rts

PlayerDamage_SetHorizontalKnockback:
/*
 * Facing and playerLinkedRecordSideFlags ($97).1 select signed 16.16 horizontal speed `$10000`.
 */
    btst  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    bne.opt  PlayerDamageKnockback_CheckMirroredSide
    btst  #PlayerLinkedSide_FromBehindBit, playerLinkedRecordSideFlags(a5)
    beq.opt  PlayerDamageKnockback_MoveLeft
PlayerDamageKnockback_MoveRight:
    move.l  #0x10000, recMotionX(a5)
    rts
PlayerDamageKnockback_CheckMirroredSide:
    btst  #PlayerLinkedSide_FromBehindBit, playerLinkedRecordSideFlags(a5)
    beq.s  PlayerDamageKnockback_MoveRight
PlayerDamageKnockback_MoveLeft:
    move.l  #-0x10000, recMotionX(a5)
    rts

PlayerEnterPhase_A4_TimedAirReaction:
/*
 * Numeric timed airborne reaction variant. It shares the knockback setup
 * below but starts a 16-count timer in field $92 (17 primary updates to expiry).
 */
    move.b  #Dpcm_PlayerDamage, d0
    jsr  SoundCommandQueue_Enqueue.l
    move.w  #PlayerState_TimedAirReaction, playerState(a5)
    clr.b  playerAttackFlags(a5)
    clr.w  playerAttackStep(a5)
    ori.w  #RecControl_ApplyMotionX|RecControl_ApplyMotionY, recRenderState(a5)
    move.b  #(1<<CollisionList4Bit), recCollisionMembership(a5)
    clr.b  recCollisionStatus(a5)
    move.l  #-0x50000, recMotionY(a5)
    move.w  #0x10, playerActionTimer(a5)
    bra.opt  PlayerDamage_ConfigureAirborneKnockback

PlayerPhase_A4_TimedAirReaction:
/*
 * While airborne, count down field $92. After expiry, resume the normal
 * ascent/descent handler; ground contact enters damage landing.
 */
    tst.w  playerSurfaceContact(a5)
    beq.opt  PlayerPhase_A4_TimedAirReaction_TickTimer
    tst.w  recMotionY(a5)
    bpl.w  PlayerEnterDamageLandingPhase
PlayerPhase_A4_TimedAirReaction_TickTimer:
    subq.w  #0x1, playerActionTimer(a5)
    bpl.opt  PlayerPhase_A4_TimedAirReaction_Return
    tst.w  recMotionY(a5)
    bmi.w  PlayerEnterJumpAscentPhase
    bra.w  PlayerEnterAirborneControlPhase
PlayerPhase_A4_TimedAirReaction_Return:
    rts

PlayerEnterDamageKnockbackPhase:
/*
 * The health-damage front end transfers directly here. Launch upward with
 * negative vertical motion and clear transient action flags.
 */
    move.b  #Dpcm_PlayerDamage, d0
    jsr  SoundCommandQueue_Enqueue.l
    move.w  #PlayerState_DamageKnockback, playerState(a5)
    clr.b  playerAttackFlags(a5)
    clr.w  playerAttackStep(a5)
    ori.w  #RecControl_ApplyMotionX|RecControl_ApplyMotionY, recRenderState(a5)
    move.b  #(1<<CollisionList4Bit), recCollisionMembership(a5)
    clr.b  recCollisionStatus(a5)
    move.l  #-0x50000, recMotionY(a5)

PlayerDamage_ConfigureAirborneKnockback:
/*
 * Choose the damage pose and horizontal knockback direction from player
 * linked-record side bit $97.1 and facing bit $0E.3.
 */
    btst  #PlayerLinkedSide_FromBehindBit, playerLinkedRecordSideFlags(a5)
    bne.opt  PlayerDamageKnockback_UseAlternatePose
    move.w  #PlayerPose_DamageKnockback, playerRequestedPose(a5)
    btst  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    beq.opt  PlayerDamageKnockback_ConfigureMoveLeft
PlayerDamageKnockback_ConfigureMoveRight:
    move.l  #0x10000, recMotionX(a5)
    rts
PlayerDamageKnockback_UseAlternatePose:
    move.w  #PlayerPose_DamageKnockbackFromBehind, playerRequestedPose(a5)
    btst  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    beq.s  PlayerDamageKnockback_ConfigureMoveRight
PlayerDamageKnockback_ConfigureMoveLeft:
    move.l  #-0x10000, recMotionX(a5)
    rts

PlayerDamageKnockbackPhase:
/*
 * Continue airborne until contact with nonnegative vertical motion, then
 * enter the damage-landing phase.
 */
    tst.w  playerSurfaceContact(a5)
    beq.opt  PlayerDamageKnockback_Return
    tst.w  recMotionY(a5)
    bpl.opt  PlayerEnterDamageLandingPhase
PlayerDamageKnockback_Return:
    rts

PlayerEnterDamageLandingPhase:
/*
 * Stop both motion components, select landing pose $85, and remember the
 * alternate pose side in playerLinkedRecordSideFlags ($97).1.
 */
    move.w  #PlayerState_DamageLanding, playerState(a5)
    clr.b  playerAttackFlags(a5)
    clr.w  playerAttackStep(a5)
    ori.w  #RecControl_ApplyMotionX|RecControl_ApplyMotionY, recRenderState(a5)
    move.b  #(1<<CollisionList4Bit), recCollisionMembership(a5)
    clr.b  recCollisionStatus(a5)
    clr.l  recMotionX(a5)
    clr.l  recMotionY(a5)
    move.w  #PlayerPose_DamageLanding, playerRequestedPose(a5)
    bset  #PlayerLinkedSide_FromBehindBit, playerLinkedRecordSideFlags(a5)
    rts

PlayerDamageLandingPhase:
/*
 * Wait for the landing animation, then choose death or normal recovery from
 * the authoritative recVitality word.
 */
    tst.b  recByteMappingTimer(a5)
    bpl.opt  PlayerDamageLanding_Return
    tst.w  recVitality(a5)
    bmi.opt  PlayerEnterDeathPhase
    beq.opt  PlayerEnterDeathPhase
    bra.opt  PlayerEnterDamageRecoveryPhase
PlayerDamageLanding_Return:
    rts

PlayerEnterDamageRecoveryPhase:
/*
 * Stationary post-hit recovery; pose $86/$87 depends on playerLinkedRecordSideFlags ($97).1.
 */
    move.w  #PlayerState_DamageRecovery, playerState(a5)
    clr.b  playerAttackFlags(a5)
    clr.w  playerAttackStep(a5)
    ori.w  #RecControl_ApplyMotionX|RecControl_ApplyMotionY, recRenderState(a5)
    move.b  #(1<<CollisionList4Bit), recCollisionMembership(a5)
    clr.b  recCollisionStatus(a5)
    clr.l  recMotionX(a5)
    clr.l  recMotionY(a5)
    btst  #PlayerLinkedSide_FromBehindBit, playerLinkedRecordSideFlags(a5)
    bne.opt  PlayerDamageRecovery_UseAlternatePose
    move.w  #PlayerPose_DamageRecovery, playerRequestedPose(a5)
    rts
PlayerDamageRecovery_UseAlternatePose:
    move.w  #PlayerPose_DamageRecoveryFromBehind, playerRequestedPose(a5)
    rts

PlayerDamageRecoveryPhase:
/*
 * Animation completion starts tagged-hit protection, then enters ground
 * control. The main frame's final timer pass consumes its first tick immediately.
 */
    tst.b  recByteMappingTimer(a5)
    bpl.opt  PlayerDamageRecovery_Return
    bsr.w  PlayerDamage_StartTimedProtection
    bra.w  PlayerEnterGroundControlPhase
PlayerDamageRecovery_Return:
    rts

PlayerEnterDeathPhase:
/*
 * Clear motion/vitality and install death with timer 128. SUBQ/BPL below takes
 * 129 later primary updates to retire; entry itself does not run the countdown.
 * Pose/mapping, position, links and player extension remain until scheduler work.
 */
    move.b  #Sfx_PlayerDeath, d0
    jsr  SoundCommandQueue_Enqueue.l
    clr.b  playerAttackFlags(a5)
    clr.w  playerAttackStep(a5)
    move.b  #(1<<CollisionList4Bit), recCollisionMembership(a5)
    ori.w  #RecControl_ApplyMotionX|RecControl_ApplyMotionY, recRenderState(a5)
    clr.l  recMotionX(a5)
    clr.l  recMotionY(a5)
    clr.w  recVitality(a5)
    clr.b  0x6C(a5) /* Selection/death both reset this byte; no reader established. */
    move.w  #PlayerState_Death, playerState(a5)
    move.w  #0x80, playerActionTimer(a5)
    rts

/*
 * Player death and lower-boundary respawn phases.
 *
 * The main player dispatcher branches to PlayerHandleLowerBoundaryFall when
 * the player's signed lower extent reaches the active lower boundary. Surviving
 * the 20-point penalty leads through phases $64 and $68; zero health enters the
 * ordinary phase-$2C death countdown.
 */

PlayerDeathPhase:
/*
 * Expiry sets the common retire bit, requests HUD removal and clears active/
 * control bit 0 for P1, bit 1 for every other address (valid domain is P1/P2).
 */
    subq.w  #0x1, playerActionTimer(a5)
    bpl.opt  PlayerDeathPhase.deathCountdownActive
    move.w  #RecControl_Retire, recRenderState(a5)
    bset  #HudRefresh_RemoveBit, playerHudUpdateFlags(a5)
    cmpa.w  #Player1Record, a5
    bne.opt  PlayerDeathPhase.disablePlayer2
    bclr  #ActivePlayer1Bit, ActivePlayerMask.w
    bclr  #VBlankControl_Player1Bit, RuntimeControlFlags.w
    rts
PlayerDeathPhase.disablePlayer2:
    bclr  #ActivePlayer2Bit, ActivePlayerMask.w
    bclr  #VBlankControl_Player2Bit, RuntimeControlFlags.w
PlayerDeathPhase.deathCountdownActive:
    rts

PlayerHandleLowerBoundaryFall:
/*
 * Place integer Y at boundary+16, retaining its fraction. Subtract 20 at word
 * width; post-subtraction Z/N choose death, not a clamped signed health test.
 */
    move.w  PlayerLowerFallBoundaryY.w, d0
    addi.w  #0x10, d0
    move.w  d0, recScreenY(a5)
    subi.w  #0x14, recVitality(a5)
    beq.w  PlayerEnterDeathPhase
    bmi.w  PlayerEnterDeathPhase
    move.b  #Dpcm_PlayerDamage, d0
    jsr  SoundCommandQueue_Enqueue.l
    move.w  #PlayerState_FallRespawnDelay, playerState(a5)
    move.w  #0x20, playerActionTimer(a5)
    clr.b  recCollisionMembership(a5)
    clr.b  recCollisionStatus(a5)
    clr.b  playerAttackFlags(a5)
    clr.w  playerAttackStep(a5)
    ori.w  #RecControl_ApplyMotionX|RecControl_ApplyMotionY, recRenderState(a5)
    move.w  #PlayerPose_LowerBoundaryFall, playerRequestedPose(a5)
    clr.l  recMotionX(a5)
    clr.l  recMotionY(a5)
    rts

PlayerFallRespawnDelayPhase:
/*
 * Timer 32 reaches negative N on the 33rd primary update and starts relaunch.
 */
    subq.w  #0x1, playerActionTimer(a5)
    bmi.opt  PlayerEnterRespawnJumpPhase
    rts

PlayerEnterRespawnJumpPhase:
/*
 * Reintroduce the player at Y=$0160 with a -12.0-pixel/frame upward
 * velocity. The common air-input helper supplies the horizontal component.
 */
    move.b  #0xA1, d0
    jsr  SoundCommandQueue_Enqueue.l
    move.w  #PlayerState_RespawnJump, playerState(a5)
    clr.b  recCollisionMembership(a5)
    clr.b  playerAttackFlags(a5)
    clr.w  playerAttackStep(a5)
    ori.w  #RecControl_ApplyMotionX|RecControl_ApplyMotionY, recRenderState(a5)
    clr.b  playerAirborneAttackLatch(a5)
    move.w  #0x40, playerTimedEffectTimer(a5)
    move.w  #0x160, recScreenY(a5)
    clr.w  recScreenYFraction(a5)
    bsr.w  PlayerAnimation_SelectFromInput
    move.w  #PlayerPose_JumpStillRise, playerRequestedPose(a5)
    bsr.w  PlayerAirInputDirectionHelper
    move.l  #-0xC0000, recMotionY(a5)
    rts

PlayerRespawnJumpPhase:
/*
 * Nonnegative integer Y velocity joins the ordinary airborne-control entry;
 * its post-state gravity begins that same frame. Fractions do not affect test.
 */
    tst.w  recMotionY(a5)
    bpl.w  PlayerEnterAirborneControlPhase
    rts

PlayerEnterAttachedGroundPhase:
/*
 * Grounded object-grab entry (phase $4C, native GH_PLAYER_OBJECT_GRAB_GROUND):
 * plays the shot-mode grab voice (Dpcm_PlayerGrabFree / Dpcm_PlayerFixedShotVoice),
 * retains playerPendingBoundRecord ($40) in playerBoundRecord ($AE), and marks
 * CollisionPolicy_HeldBit on the grabbed record.
 */
    move.b  #Dpcm_PlayerGrabFree, d0
    tst.w  playerShotVariant(a5)
    beq.opt  PlayerEnterAttachedGroundPhase.selectSound
    move.b  #Dpcm_PlayerFixedShotVoice, d0
PlayerEnterAttachedGroundPhase.selectSound:
    jsr  SoundCommandQueue_Enqueue.l
    move.w  #PlayerState_AttachedGround, playerState(a5)
    move.w  playerPendingBoundRecord(a5), playerBoundRecord(a5)
    movea.w  playerBoundRecord(a5), a2
    bset  #CollisionPolicy_HeldBit, recCollisionPolicy(a2)
    bclr  #CollisionPolicy_ReceivedAttackTagBit, recCollisionPolicy(a2)
    clr.b  playerAttackFlags(a5)
    clr.w  playerAttackStep(a5)
    ori.w  #RecControl_ApplyMotionX|RecControl_ApplyMotionY, recRenderState(a5)
    move.b  #(1<<CollisionList4Bit), recCollisionMembership(a5)
    clr.b  recCollisionStatus(a5)
    move.w  #PlayerPose_AttachEntry, playerRequestedPose(a5)
    move.w  #0x11, playerActionTimer(a5)
    clr.l  recMotionX(a5)
    clr.l  recMotionY(a5)
    bra.w  PlayerAnimation_SelectFromInput

/*
 * Numeric player-phase cluster $4C/$50/$54/$58/$5C/$A8.
 *
 * These phases share linked-object fields $40/$42/$82/$AE and collision flags.
 * The code proves two variants selected according to whether field $42 points
 * at either player record, but current traces do not establish a safe gameplay
 * term such as "grabbed" or "thrown"; numeric names are intentional.
 */

PlayerAttachedGroundPhase:
/*
 * Field $82 selects the active linked-object path. Contact and animation
 * flags then return through existing airborne, reaction, or ground entries.
 */
    move.w  playerSurfaceContact(a5), d0
    beq.w  PlayerEnterAirborneSpawnPhase
    bclr  #CollisionStatus_Damage0SubjectBit, recCollisionStatus(a5)
    beq.opt  PlayerAttachedGroundPhase_CheckAnimationComplete
    cmpi.w  #0x8, playerSurfaceSideClass(a5)
    bge.opt  PlayerAttachedGroundPhase_ChooseHighSideContactPhase
    btst  #CollisionPolicy_ReceivedAttackTagBit, recCollisionPolicy(a5)
    beq.w  PlayerEnterPhase_6C_StationaryReaction
    bra.w  PlayerEnterDamageReactionLaunchPhase
PlayerAttachedGroundPhase_ChooseHighSideContactPhase:
    btst  #CollisionPolicy_ReceivedAttackTagBit, recCollisionPolicy(a5)
    beq.w  PlayerEnterPhase_90_StationaryReaction
    bra.w  PlayerEnterDamageReactionLaunchPhase
PlayerAttachedGroundPhase_CheckAnimationComplete:
    tst.b  recByteMappingTimer(a5)
    bmi.w  PlayerEnterGroundControlPhase
    rts

PlayerEnterAttachedAirbornePhase:
/*
 * Airborne object-grab entry (phase $50, native GH_PLAYER_OBJECT_GRAB_AIR):
 * mirrors phase $4C while preserving airborne control resume after the throw/drop.
 */
    move.b  #Dpcm_PlayerGrabFree, d0
    tst.w  playerShotVariant(a5)
    beq.opt  PlayerEnterAttachedAirbornePhase_PlaySelectedSound
    move.b  #Dpcm_PlayerFixedShotVoice, d0
PlayerEnterAttachedAirbornePhase_PlaySelectedSound:
    jsr  SoundCommandQueue_Enqueue.l
    move.w  #PlayerState_AttachedAirborne, playerState(a5)
    move.w  playerPendingBoundRecord(a5), playerBoundRecord(a5)
    movea.w  playerBoundRecord(a5), a2
    bset  #CollisionPolicy_HeldBit, recCollisionPolicy(a2)
    bclr  #CollisionPolicy_ReceivedAttackTagBit, recCollisionPolicy(a2)
    clr.b  playerAttackFlags(a5)
    clr.w  playerAttackStep(a5)
    ori.w  #RecControl_ApplyMotionX|RecControl_ApplyMotionY, recRenderState(a5)
    move.b  #(1<<CollisionList4Bit), recCollisionMembership(a5)
    clr.b  recCollisionStatus(a5)
    move.w  #PlayerPose_AttachEntry, playerRequestedPose(a5)
    move.w  #0x11, playerActionTimer(a5)
    clr.l  recMotionX(a5)
    clr.l  recMotionY(a5)
    bra.w  PlayerAnimation_SelectFromInput

PlayerAttachedAirbornePhase:
    move.w  playerSurfaceContact(a5), d0
    beq.opt  PlayerAttachedAirbornePhase_CheckDamage
    btst  #SolidContact_SubjectAboveBit, recSolidContactFlags(a5)
    bne.w  PlayerEnterGroundControlPhase
    bra.w  PlayerEnterHangingControlPhase
PlayerAttachedAirbornePhase_CheckDamage:
    bclr  #CollisionStatus_Damage0SubjectBit, recCollisionStatus(a5)
    beq.opt  PlayerAttachedAirbornePhase_CheckAnimationComplete
    btst  #CollisionPolicy_ReceivedAttackTagBit, recCollisionPolicy(a5)
    beq.w  PlayerEnterPhase_A4_TimedAirReaction
    bra.w  PlayerEnterDamageKnockbackPhase
PlayerAttachedAirbornePhase_CheckAnimationComplete:
    tst.b  recByteMappingTimer(a5)
    bmi.w  PlayerEnterAirborneSpawnPhase
    rts

PlayerEnterAttachedRecordControlPhase:
/*
 * Field $42 chooses the phase-$A8 variant when it points at either fixed
 * player record; all other linked objects use phase $54.
 */
    cmpi.w  #Player1Record, playerEventRecord(a5)
    beq.opt  PlayerEnterLinkedPlayerControlPhase
    cmpi.w  #Player2Record, playerEventRecord(a5)
    beq.opt  PlayerEnterLinkedPlayerControlPhase
    move.w  #PlayerState_AttachedRecordControl, playerState(a5)
    clr.b  playerAttackFlags(a5)
    clr.w  playerAttackStep(a5)
    ori.w  #RecControl_ApplyMotionX|RecControl_ApplyMotionY, recRenderState(a5)
    move.b  #(1<<CollisionList0Bit|1<<CollisionList4Bit), recCollisionMembership(a5)
    clr.b  recCollisionStatus(a5)
    move.w  #PlayerPose_AttachedControl, playerRequestedPose(a5)
    rts

PlayerAttachedRecordControlPhase:
    bclr  #CollisionStatus_Damage0SubjectBit, recCollisionStatus(a5)
    beq.opt  PlayerAttachedRecordControlPhase_ProcessAttachedRecord
    btst  #CollisionPolicy_ReceivedAttackTagBit, recCollisionPolicy(a5)
    beq.w  PlayerEnterPhase_A4_TimedAirReaction
    bra.w  PlayerEnterDamageKnockbackPhase
PlayerAttachedRecordControlPhase_ProcessAttachedRecord:
    bclr  #CollisionPolicy_HeldBit, recCollisionPolicy(a5)
    beq.opt  PlayerAttachedRecordControlPhase_CheckRelease
    move.b  playerPressedInput(a5), d0
    andi.b  #PadButton_DirectionMask, d0
    beq.opt  PlayerAttachedRecordControlPhase_Return
    cmpi.w  #PlayerPose_AttachedControl, playerInstalledPose(a5)
    beq.opt  PlayerAttachedRecordControlPhase_UseAlternatePose
    move.w  #PlayerPose_AttachedControl, playerRequestedPose(a5)
    rts
PlayerAttachedRecordControlPhase_UseAlternatePose:
    move.w  #PlayerPose_CapturedStruggle, playerRequestedPose(a5)
    rts
PlayerAttachedRecordControlPhase_CheckRelease:
    btst  #CollisionPolicy_ReceivedAttackTagBit, recCollisionPolicy(a5)
    beq.w  PlayerEnterGroundControlPhase
    bra.w  PlayerEnterAttachedRecordReleasePhase
PlayerAttachedRecordControlPhase_Return:
    rts
PlayerEnterLinkedPlayerControlPhase:
    move.w  #PlayerState_PlayerLinkedControl, playerState(a5)
    clr.b  playerAttackFlags(a5)
    clr.w  playerAttackStep(a5)
    ori.w  #RecControl_ApplyMotionX|RecControl_ApplyMotionY, recRenderState(a5)
    move.b  #(1<<CollisionList0Bit|1<<CollisionList4Bit), recCollisionMembership(a5)
    clr.b  recCollisionStatus(a5)
    move.w  #PlayerPose_AttachedControl, playerRequestedPose(a5)
    rts

PlayerLinkedPlayerControlPhase:
/*
 * This player-linked variant parallels phase $54 but releases to $58 when
 * bound-control policy bit 1 is clear and received-attack bit 4 is set.
 */
    bclr  #CollisionStatus_Damage0SubjectBit, recCollisionStatus(a5)
    beq.opt  PlayerLinkedPlayerControlPhase_ProcessLinkedPlayer
    btst  #CollisionPolicy_ReceivedAttackTagBit, recCollisionPolicy(a5)
    beq.w  PlayerEnterPhase_A4_TimedAirReaction
    bra.w  PlayerEnterDamageKnockbackPhase
PlayerLinkedPlayerControlPhase_ProcessLinkedPlayer:
    bclr  #CollisionPolicy_HeldBit, recCollisionPolicy(a5)
    beq.opt  PlayerLinkedPlayerControlPhase_CheckRelease
    move.b  playerPressedInput(a5), d0
    andi.b  #PadButton_DirectionMask, d0
    beq.opt  PlayerLinkedPlayerControlPhase_Return
    cmpi.w  #PlayerPose_AttachedControl, playerInstalledPose(a5)
    beq.opt  PlayerLinkedPlayerControlPhase_UseAlternatePose
    move.w  #PlayerPose_AttachedControl, playerRequestedPose(a5)
    rts
PlayerLinkedPlayerControlPhase_UseAlternatePose:
    move.w  #PlayerPose_CapturedStruggle, playerRequestedPose(a5)
    rts
PlayerLinkedPlayerControlPhase_CheckRelease:
    btst  #CollisionPolicy_ReceivedAttackTagBit, recCollisionPolicy(a5)
    beq.w  PlayerEnterGroundControlPhase
    bra.opt  PlayerEnterLinkedPlayerReleasePhase
PlayerLinkedPlayerControlPhase_Return:
    rts
PlayerEnterLinkedPlayerReleasePhase:
    move.w  #PlayerState_PlayerLinkedRelease, playerState(a5)
    clr.b  playerAttackFlags(a5)
    clr.w  playerAttackStep(a5)
    ori.w  #RecControl_ApplyMotionX|RecControl_ApplyMotionY, recRenderState(a5)
    move.b  #(1<<CollisionList1Bit|1<<CollisionList4Bit|1<<CollisionList6Bit), recCollisionMembership(a5)
    bset  #CollisionPolicy_AttackTagBit, recCollisionPolicy(a5)
    move.l  #RecBounds(-16, 16, -16, 16), recSecondaryBoundsLocalTop(a5)
    bsr.w  PlayerAttack_SetDifficultyDamage
    move.w  #PlayerPose_DamageKnockback, playerRequestedPose(a5)
    rts

PlayerLinkedPlayerReleasePhase:
    move.w  playerSurfaceContact(a5), d0
    beq.opt  PlayerLinkedPlayerReleasePhase_Return
    btst  #SolidContact_SubjectAboveBit, recSolidContactFlags(a5)
    bne.w  PlayerEnterGroundControlPhase
    bra.w  PlayerEnterHangingControlPhase
PlayerLinkedPlayerReleasePhase_Return:
    rts
PlayerEnterAttachedRecordReleasePhase:
/*
 * The non-player-linked variant sets phase $5C and chooses facing bit $0E.3
 * from the sign of horizontal motion.
 */
    move.b  #Dpcm_PlayerDamage, d0
    jsr  SoundCommandQueue_Enqueue.l
    move.w  #PlayerState_AttachedRecordRelease, playerState(a5)
    clr.b  playerAttackFlags(a5)
    clr.w  playerAttackStep(a5)
    ori.w  #RecControl_ApplyMotionX|RecControl_ApplyMotionY, recRenderState(a5)
    move.b  #(1<<CollisionList0Bit|1<<CollisionList3Bit|1<<CollisionList4Bit|1<<CollisionList6Bit), recCollisionMembership(a5)
    move.l  #RecBounds(-16, 16, -16, 16), recSecondaryBoundsLocalTop(a5)
    move.w  #0x4, recDamage(a5)
    move.w  #PlayerPose_DamageKnockback, playerRequestedPose(a5)
    tst.w  recMotionX(a5)
    bmi.opt  PlayerEnterAttachedRecordReleasePhase_FaceLeft
    bset  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    rts
PlayerEnterAttachedRecordReleasePhase_FaceLeft:
    bclr  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    rts

PlayerAttachedRecordReleasePhase:
/*
 * A nonzero $82 applies a 20-point penalty and joins the established
 * damage-landing entry. Otherwise only the ordinary hit flags are handled.
 */
    tst.w  playerSurfaceContact(a5)
    bne.opt  PlayerAttachedRecordReleasePhase_ApplyContactPenalty
    bclr  #CollisionStatus_Damage0SubjectBit, recCollisionStatus(a5)
    beq.opt  PlayerAttachedRecordReleasePhase_Return
    btst  #CollisionPolicy_ReceivedAttackTagBit, recCollisionPolicy(a5)
    beq.w  PlayerEnterPhase_A4_TimedAirReaction
    bra.w  PlayerEnterDamageKnockbackPhase
PlayerAttachedRecordReleasePhase_Return:
    rts
PlayerAttachedRecordReleasePhase_ApplyContactPenalty:
    subi.w  #0x14, recVitality(a5)
    bra.w  PlayerEnterDamageLandingPhase

/*
 * Consume queued position deltas, attempt the periodic support mark, then
 * dispatch the resulting primary state. Effects do not postpone state work.
 * @input A5 on-foot player; state 0,4,...,A8; valid pose/shot/surface/link views
 * @trash D0 D1 D2 D3 A0 A1 A2
 * @effect position/queued motion, next velocity, requested pose/shot geometry,
 *         referenced record motion and optional auxiliary effect allocation
 * @note A5/A6 retained; CCR/X follow the selected path, not a success Boolean.
 *       No pause or index/link validation; hardware submission belongs elsewhere.
 */
PlayerPostStateDispatch:
    bsr.opt  PlayerPostState_ApplyMotion
    bsr.w  PlayerEffect_TrySpawnSharedImpactMark
    move.w  playerState(a5), d0
    asr.w  #0x1, d0
    lea.l  PlayerPostUpdatePhaseTable(pc, d0.w), a0
    adda.w  (a0), a0
    jmp  (a0)

PlayerPostUpdatePhaseTable:
/*
 * Like the primary table, each signed word is relative to its own address.
 */
PlayerPostUpdatePhaseTable.phase00:	dc.w	PlayerPostPhase_NoUpdate-PlayerPostUpdatePhaseTable.phase00
PlayerPostUpdatePhaseTable.groundControl:	dc.w	PlayerPostGroundControlPhase-PlayerPostUpdatePhaseTable.groundControl
PlayerPostUpdatePhaseTable.groundFiring:	dc.w	PlayerPostGroundFiringPhase-PlayerPostUpdatePhaseTable.groundFiring
PlayerPostUpdatePhaseTable.crouchControl:	dc.w	PlayerPostCrouchControlPhase-PlayerPostUpdatePhaseTable.crouchControl
PlayerPostUpdatePhaseTable.crouchFiring:	dc.w	PlayerPostCrouchFiringPhase-PlayerPostUpdatePhaseTable.crouchFiring
PlayerPostUpdatePhaseTable.groundMovement:	dc.w	PlayerPostGroundMovementPhase-PlayerPostUpdatePhaseTable.groundMovement
PlayerPostUpdatePhaseTable.jumpAscent:	dc.w	PlayerPostJumpAscentPhase-PlayerPostUpdatePhaseTable.jumpAscent
PlayerPostUpdatePhaseTable.airborneControl:	dc.w	PlayerPostAirborneControlPhase-PlayerPostUpdatePhaseTable.airborneControl
PlayerPostUpdatePhaseTable.airFireAscent:	dc.w	PlayerPostAirFirePhase-PlayerPostUpdatePhaseTable.airFireAscent
PlayerPostUpdatePhaseTable.airFireDescent:	dc.w	PlayerPostAirFirePhase-PlayerPostUpdatePhaseTable.airFireDescent
PlayerPostUpdatePhaseTable.airborneDescent:	dc.w	PlayerPostAirborneDescentPhase-PlayerPostUpdatePhaseTable.airborneDescent
PlayerPostUpdatePhaseTable.death:	dc.w	PlayerPostDeathPhase-PlayerPostUpdatePhaseTable.death
PlayerPostUpdatePhaseTable.reactionMotion30:	dc.w	PlayerPostPhase_30_88_A4_ReactionMotion-PlayerPostUpdatePhaseTable.reactionMotion30
PlayerPostUpdatePhaseTable.jumpKick:	dc.w	PlayerPostJumpKickPhase-PlayerPostUpdatePhaseTable.jumpKick
PlayerPostUpdatePhaseTable.lowSlide:	dc.w	PlayerPostLowSlidePhase-PlayerPostUpdatePhaseTable.lowSlide
PlayerPostUpdatePhaseTable.hangingControl:	dc.w	PlayerPostHangingControlPhase-PlayerPostUpdatePhaseTable.hangingControl
PlayerPostUpdatePhaseTable.hangingFiring:	dc.w	PlayerPostHangingFirePhase-PlayerPostUpdatePhaseTable.hangingFiring
PlayerPostUpdatePhaseTable.hangingClimbFlip:	dc.w	PlayerPostHangingClimbFlipPhase-PlayerPostUpdatePhaseTable.hangingClimbFlip
PlayerPostUpdatePhaseTable.hangingDropFlip:	dc.w	PlayerPostHangingDropFlipPhase-PlayerPostUpdatePhaseTable.hangingDropFlip
PlayerPostUpdatePhaseTable.attachedGround:	dc.w	PlayerPostAttachedPhase-PlayerPostUpdatePhaseTable.attachedGround
PlayerPostUpdatePhaseTable.attachedAirborne:	dc.w	PlayerPostAttachedPhase-PlayerPostUpdatePhaseTable.attachedAirborne
PlayerPostUpdatePhaseTable.attachedRecordControl:	dc.w	PlayerPostAttachedRecordControlPhase-PlayerPostUpdatePhaseTable.attachedRecordControl
PlayerPostUpdatePhaseTable.linkedPlayerRelease:	dc.w	PlayerPostAttachedRecordReleasePhase-PlayerPostUpdatePhaseTable.linkedPlayerRelease
PlayerPostUpdatePhaseTable.attachedRecordRelease:	dc.w	PlayerPostAttachedRecordReleasePhase-PlayerPostUpdatePhaseTable.attachedRecordRelease
PlayerPostUpdatePhaseTable.movingGroundFire:	dc.w	PlayerPostMovingGroundFirePhase-PlayerPostUpdatePhaseTable.movingGroundFire
PlayerPostUpdatePhaseTable.noUpdateRespawnDelay:	dc.w	PlayerPostPhase_NoUpdate-PlayerPostUpdatePhaseTable.noUpdateRespawnDelay
PlayerPostUpdatePhaseTable.respawnJump:	dc.w	PlayerPostRespawnJumpPhase-PlayerPostUpdatePhaseTable.respawnJump
PlayerPostUpdatePhaseTable.phase6C:	dc.w	PlayerPostPhase_6C_90_StationaryReaction-PlayerPostUpdatePhaseTable.phase6C
PlayerPostUpdatePhaseTable.phase70:	dc.w	PlayerPostPhase_NoUpdate-PlayerPostUpdatePhaseTable.phase70
PlayerPostUpdatePhaseTable.phase74:	dc.w	PlayerPostPhase_NoUpdate-PlayerPostUpdatePhaseTable.phase74
PlayerPostUpdatePhaseTable.phase78:	dc.w	PlayerPostPhase_NoUpdate-PlayerPostUpdatePhaseTable.phase78
PlayerPostUpdatePhaseTable.phase7C_airborneAttackContact:	dc.w	PlayerPostPhase_7C_AirborneAttackContact-PlayerPostUpdatePhaseTable.phase7C_airborneAttackContact
PlayerPostUpdatePhaseTable.timedGroundControl:	dc.w	PlayerPostTimedGroundCrouchPhase-PlayerPostUpdatePhaseTable.timedGroundControl
PlayerPostUpdatePhaseTable.timedCrouchControl:	dc.w	PlayerPostTimedGroundCrouchPhase-PlayerPostUpdatePhaseTable.timedCrouchControl
PlayerPostUpdatePhaseTable.reactionMotion88:	dc.w	PlayerPostPhase_30_88_A4_ReactionMotion-PlayerPostUpdatePhaseTable.reactionMotion88
PlayerPostUpdatePhaseTable.phase8C:	dc.w	PlayerPostPhase_NoUpdate-PlayerPostUpdatePhaseTable.phase8C
PlayerPostUpdatePhaseTable.phase90_stationaryReaction:	dc.w	PlayerPostPhase_6C_90_StationaryReaction-PlayerPostUpdatePhaseTable.phase90_stationaryReaction
PlayerPostUpdatePhaseTable.phase94:	dc.w	PlayerPostPhase_NoUpdate-PlayerPostUpdatePhaseTable.phase94
PlayerPostUpdatePhaseTable.phase98:	dc.w	PlayerPostPhase_NoUpdate-PlayerPostUpdatePhaseTable.phase98
PlayerPostUpdatePhaseTable.surfaceInputProtocol:	dc.w	PlayerPostPhase_NoUpdate-PlayerPostUpdatePhaseTable.surfaceInputProtocol
PlayerPostUpdatePhaseTable.directionReversalBurst:	dc.w	PlayerPostDirectionReversalBurst-PlayerPostUpdatePhaseTable.directionReversalBurst
PlayerPostUpdatePhaseTable.reactionMotionA4:	dc.w	PlayerPostPhase_30_88_A4_ReactionMotion-PlayerPostUpdatePhaseTable.reactionMotionA4
PlayerPostUpdatePhaseTable.linkedPlayerControl:	dc.w	PlayerPostAttachedRecordControlPhase-PlayerPostUpdatePhaseTable.linkedPlayerControl

/*
 * @input A5 player with queued 16.16 deltas +B0/+B4
 * @trash D0
 * @effect add both full deltas to position with long wrap, then clear both
 * @note Other GP retained; final CLR.L leaves NZVC=4, X from the Y addition.
 */
PlayerPostState_ApplyMotion:
    move.l  playerQueuedMotionX(a5), d0
    add.l  d0, recScreenX(a5)
    move.l  playerQueuedMotionY(a5), d0
    add.l  d0, recScreenY(a5)
    clr.l  playerQueuedMotionX(a5)
    clr.l  playerQueuedMotionY(a5)
    rts

PlayerPostPhase_NoUpdate:
    rts

PlayerPostGroundControlPhase:
    bsr.opt  PlayerPost_SelectSurfaceMotion
    bsr.w  PlayerEffect_TrySpawnAlternateImpactMarkForPose

PlayerPost_SelectPoseFromSurfaceAndFacing:
/*
 * Shared setup entry used by phase $04 initialization. Field $76 selects
 * the surface pair and HFlip (high-byte $0E.3) selects within that pair.
 */
    move.b  recTileAttributes(a5), d0
    lsr.b  #0x2, d0
    andi.w  #0x2, d0
    add.w  playerSurfaceSideClass(a5), d0
    move.w  PlayerPostPoseTable(pc, d0.w), playerRequestedPose(a5)
    rts

PlayerPostPoseTable:
/*
 * Field $76 selects a pair; HFlip selects within that pair.
 */
    .2byte  0x0000,0x0000,0x0001,0x0001,0x001D,0x0023,0x0023,0x001D

PlayerPost_SelectSurfaceMotion:
/*
 * Field $76 is a byte offset into the five-longword motion table.
 */
    move.w  playerSurfaceSideClass(a5), d0
    move.l  PlayerPostMotionTable(pc, d0.w), recMotionX(a5)
    tst.w  playerBoundarySurfaceFlags(a5)
    bpl.opt  PlayerPost_ProjectSelectedMotion
    clr.l  recMotionX(a5)
PlayerPost_ProjectSelectedMotion:
    bra.w  PlayerPost_ProjectMotionForSurface

PlayerPostMotionTable:
/*
 * 16.16 horizontal motion: still, still, -0.5, +0.5, still.
 */
    .4byte  0x00000000,0x00000000,0xFFFF8000,0x00008000
    .4byte  0x00000000

PlayerPostPhase_6C_90_StationaryReaction:
    bsr.s  PlayerPost_SelectSurfaceMotion
    bra.w  PlayerEffect_TrySpawnAlternateImpactMarkForPose

PlayerPostDeathPhase:
    rts

PlayerPostGroundFiringPhase:
    bsr.s  PlayerPost_SelectSurfaceMotion
    bsr.w  PlayerEffect_TrySpawnAlternateImpactMarkForPose
    move.w  playerSurfaceSideClass(a5), d0
    asr.w  #0x1, d0
    lea.l  PlayerPostAnimationTable(pc, d0.w), a0
    adda.w  (a0), a0
    jmp  (a0)

PlayerPostAnimationTable:
PlayerPostAnimationTable.variant0:	dc.w	PlayerPostAnimationVariant0_1_4-PlayerPostAnimationTable.variant0
PlayerPostAnimationTable.variant1:	dc.w	PlayerPostAnimationVariant0_1_4-PlayerPostAnimationTable.variant1
PlayerPostAnimationTable.variant2:	dc.w	PlayerPostAnimationVariant2-PlayerPostAnimationTable.variant2
PlayerPostAnimationTable.variant3:	dc.w	PlayerPostAnimationVariant3-PlayerPostAnimationTable.variant3
PlayerPostAnimationTable.variant4:	dc.w	PlayerPostAnimationVariant0_1_4-PlayerPostAnimationTable.variant4

/*
 * Player post-phase animation variants selected by field $76.
 *
 * Each variant rounds the high angle byte $9A to an octant and selects pose
 * $90 and signed shot offsets $9E/$A0. Field $CA selects two pointer columns;
 * $A8 selects the alternate pose bank. Names remain structural because these
 * variants are shared by several primary player phases.
 */

PlayerPostAnimationVariant0_1_4:
/*
 * Eight animation buckets select poses and frame geometry. A negative $96
 * uses the fixed fallback pose instead.
 */
    tst.b  playerAttackFlags(a5)
    bpl.opt  PlayerPostVariant0_UpdateAnimation
    move.w  #PlayerPose_StandWeaponTransition, playerRequestedPose(a5)
    rts
PlayerPostVariant0_UpdateAnimation:
    move.b  playerWeaponAimAngle(a5), d0
    addi.b  #0x10, d0
    andi.w  #0xE0, d0
    asr.w  #0x4, d0
    bsr.opt  PlayerPostVariant0_SelectPose
    btst  #PlayerAttack_AimMovedBit, playerAttackFlags(a5)
    bne.w  PlayerPost_UpdateFrameGeometry
    move.w  playerShotVariant(a5), d2
    movea.l  PlayerPostVariant0ShotOffsetYPointers(pc, d2.w), a0
    move.w  (a0, d0.w), playerFrameOffsetY(a5)
    movea.l  PlayerPostVariant0ShotOffsetXPointers(pc, d2.w), a0
    move.b  recTileAttributes(a5), d1
    andi.w  #1<<VDP_TileHFlipHighByteBit, d1
    lsl.w  #0x1, d1
    add.w  d1, d0
    move.w  (a0, d0.w), playerFrameOffsetX(a5)
    rts
PlayerPostVariant0_SelectPose:
    tst.w  playerShotHitboxTimer(a5)
    bne.opt  PlayerPostVariant0_SelectAlternatePose
    move.w  PlayerPostVariant0PoseTables(pc, d0.w), playerRequestedPose(a5)
    rts
PlayerPostVariant0_SelectAlternatePose:
    move.w  PlayerPostVariant0PoseTables+0x10(pc, d0.w), playerRequestedPose(a5)
    rts

PlayerPostVariant0PoseTables:
    .2byte  PlayerPose_StandAimHorizontal,PlayerPose_StandAimDownDiagonal,PlayerPose_StandAimDown,PlayerPose_StandAimDownDiagonal
    .2byte  PlayerPose_StandAimHorizontal,PlayerPose_StandAimUpDiagonal,PlayerPose_StandAimUp,PlayerPose_StandAimUpDiagonal
    .2byte  PlayerPose_StandFireHorizontal,PlayerPose_StandFireDownDiagonal,PlayerPose_StandFireDown,PlayerPose_StandFireDownDiagonal
    .2byte  PlayerPose_StandFireHorizontal,PlayerPose_StandFireUpDiagonal,PlayerPose_StandFireUp,PlayerPose_StandFireUpDiagonal

PlayerPostVariant0OffsetPointers:
PlayerPostVariant0ShotOffsetXPointers:
    .4byte  PlayerPostVariant0ShotOffsetX_Free
    .4byte  PlayerPostVariant0ShotOffsetX_Fixed
PlayerPostVariant0ShotOffsetYPointers:
    .4byte  PlayerPostVariant0ShotOffsetY_Free
    .4byte  PlayerPostVariant0ShotOffsetY_Fixed

PlayerPostVariant0ShotOffsetY_Free:
    .2byte  0xFFF8,0x0007,0x0010,0x0007,0xFFF8,0xFFEA,0xFFDA,0xFFEA
PlayerPostVariant0ShotOffsetX_Free:
    .2byte  0x0022,0x0014,0x0005,0xFFEC,0xFFE2,0xFFE8,0x0000,0x0018
    .2byte  0x001E,0x0014,0xFFFB,0xFFEC,0xFFDE,0xFFE8,0xFFFF,0x0018
PlayerPostVariant0ShotOffsetY_Fixed:
    .2byte  0xFFFB,0x0008,0x0010,0x0008,0xFFFB,0xFFE9,0xFFE4,0xFFE9
PlayerPostVariant0ShotOffsetX_Fixed:
    .2byte  0x001A,0x0014,0x0006,0xFFEC,0xFFE6,0xFFEE,0xFFFE,0x0012
    .2byte  0x001A,0x0014,0xFFFA,0xFFEC,0xFFE6,0xFFEE,0x0002,0x0012

PlayerPostAnimationVariant2:
/*
 * Variant 2 also updates flag word $0E from an eight-word phase table.
 */
    tst.b  playerAttackFlags(a5)
    bpl.opt  PlayerPostVariant2_UpdateAnimation
    btst  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    bne.opt  PlayerPostVariant2_FallbackFacingLeft
    move.w  #PlayerPose_SteepUphillWeaponTransition, playerRequestedPose(a5)
    rts
PlayerPostVariant2_FallbackFacingLeft:
    move.w  #PlayerPose_SteepDownhillWeaponTransition, playerRequestedPose(a5)
    rts
PlayerPostVariant2_UpdateAnimation:
    move.b  playerWeaponAimAngle(a5), d0
    addi.b  #0x10, d0
    andi.w  #0xE0, d0
    asr.w  #0x4, d0
    move.w  recTileAttributes(a5), d1
    bclr  #VDP_TileHFlipBit, d1
    or.w  PlayerPostVariant2FacingFlags(pc, d0.w), d1
    move.w  d1, recTileAttributes(a5)
    bsr.opt  PlayerPostVariant2_SelectPose
    btst  #PlayerAttack_AimMovedBit, playerAttackFlags(a5)
    bne.w  PlayerPost_UpdateFrameGeometry
    move.w  playerShotVariant(a5), d2
    movea.l  PlayerPostVariant2ShotOffsetYPointers(pc, d2.w), a0
    move.w  (a0, d0.w), playerFrameOffsetY(a5)
    movea.l  PlayerPostVariant2ShotOffsetXPointers(pc, d2.w), a0
    move.w  (a0, d0.w), playerFrameOffsetX(a5)
    rts
PlayerPostVariant2_SelectPose:
    tst.w  playerShotHitboxTimer(a5)
    bne.opt  PlayerPostVariant2_SelectAlternatePose
    move.w  PlayerPostVariant2PoseTables(pc, d0.w), playerRequestedPose(a5)
    rts
PlayerPostVariant2_SelectAlternatePose:
    move.w  PlayerPostVariant2PoseTables+0x10(pc, d0.w), playerRequestedPose(a5)
    rts

PlayerPostVariant2FacingFlags:
    .2byte  0x0000,0x0000,0x0800,0x0800,0x0800,0x0800,0x0000,0x0000

PlayerPostVariant2PoseTables:
    .2byte  0x0026,0x0027,0x0028,0x0021,0x0020,0x001F,0x0024,0x0025
    .2byte  0x00AA,0x00A9,0x00A8,0x00A7,0x00A6,0x00A5,0x00A4,0x00AB

PlayerPostVariant2OffsetPointers:
PlayerPostVariant2ShotOffsetXPointers:
    .4byte  PlayerPostVariant2ShotOffsetX_Free
    .4byte  PlayerPostVariant2ShotOffsetX_Fixed
PlayerPostVariant2ShotOffsetYPointers:
    .4byte  PlayerPostVariant2ShotOffsetY_Free
    .4byte  PlayerPostVariant2ShotOffsetY_Fixed

PlayerPostVariant2ShotOffsetY_Free:
    .2byte  0xFFF6,0x0008,0x0014,0x000A,0xFFF7,0xFFE8,0xFFDA,0xFFEA
PlayerPostVariant2ShotOffsetX_Free:
    .2byte  0x001C,0x000C,0xFFF8,0xFFE4,0xFFD8,0xFFE0,0xFFFC,0x000C
PlayerPostVariant2ShotOffsetY_Fixed:
    .2byte  0xFFFB,0x0008,0x0010,0x0008,0xFFFB,0xFFE9,0xFFE4,0xFFE9
PlayerPostVariant2ShotOffsetX_Fixed:
    .2byte  0x0012,0x0014,0xFFF6,0xFFE2,0xFFE0,0xFFE0,0xFFFA,0x0012

PlayerPostAnimationVariant3:
/*
 * Variant 3 mirrors variant 2 with its phase/facing tables reversed.
 */
    tst.b  playerAttackFlags(a5)
    bpl.opt  PlayerPostVariant3_UpdateAnimation
    btst  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    bne.opt  PlayerPostVariant3_FallbackFacingRight
    move.w  #PlayerPose_SteepDownhillWeaponTransition, playerRequestedPose(a5)
    rts
PlayerPostVariant3_FallbackFacingRight:
    move.w  #PlayerPose_SteepUphillWeaponTransition, playerRequestedPose(a5)
    rts
PlayerPostVariant3_UpdateAnimation:
    move.b  playerWeaponAimAngle(a5), d0
    addi.b  #0x10, d0
    andi.w  #0xE0, d0
    asr.w  #0x4, d0
    move.w  recTileAttributes(a5), d1
    bclr  #VDP_TileHFlipBit, d1
    or.w  PlayerPostVariant3FacingFlags(pc, d0.w), d1
    move.w  d1, recTileAttributes(a5)
    bsr.opt  PlayerPostVariant3_SelectPose
    btst  #PlayerAttack_AimMovedBit, playerAttackFlags(a5)
    bne.w  PlayerPost_UpdateFrameGeometry
    move.w  playerShotVariant(a5), d2
    movea.l  PlayerPostVariant3ShotOffsetYPointers(pc, d2.w), a0
    move.w  (a0, d0.w), playerFrameOffsetY(a5)
    movea.l  PlayerPostVariant3ShotOffsetXPointers(pc, d2.w), a0
    move.w  (a0, d0.w), playerFrameOffsetX(a5)
    rts
PlayerPostVariant3_SelectPose:
    tst.w  playerShotHitboxTimer(a5)
    bne.opt  PlayerPostVariant3_SelectAlternatePose
    move.w  PlayerPostVariant3PoseTables(pc, d0.w), playerRequestedPose(a5)
    rts
PlayerPostVariant3_SelectAlternatePose:
    move.w  PlayerPostVariant3PoseTables+0x10(pc, d0.w), playerRequestedPose(a5)
    rts

PlayerPostVariant3FacingFlags:
    .2byte  0x0000,0x0000,0x0000,0x0800,0x0800,0x0800,0x0800,0x0000

PlayerPostVariant3PoseTables:
    .2byte  0x0020,0x0021,0x0022,0x0027,0x0026,0x0025,0x001E,0x001F
    .2byte  0x00A6,0x00A7,0x00A8,0x00A9,0x00AA,0x00AB,0x00A4,0x00A5

PlayerPostVariant3OffsetPointers:
PlayerPostVariant3ShotOffsetXPointers:
    .4byte  PlayerPostVariant3ShotOffsetX_Free
    .4byte  PlayerPostVariant3ShotOffsetX_Fixed
PlayerPostVariant3ShotOffsetYPointers:
    .4byte  PlayerPostVariant3ShotOffsetY_Free
    .4byte  PlayerPostVariant3ShotOffsetY_Fixed

PlayerPostVariant3ShotOffsetY_Free:
    .2byte  0xFFF6,0x0008,0x0014,0x0009,0xFFF7,0xFFE8,0xFFDA,0xFFE8
PlayerPostVariant3ShotOffsetX_Free:
    .2byte  0x0024,0x001A,0x0008,0xFFF4,0xFFE2,0xFFEC,0x0004,0x0020
PlayerPostVariant3ShotOffsetY_Fixed:
    .2byte  0xFFFB,0x0008,0x0010,0x0008,0xFFFB,0xFFE9,0xFFE4,0xFFE9
PlayerPostVariant3ShotOffsetX_Fixed:
    .2byte  0x0024,0x001A,0x0006,0xFFEC,0xFFE6,0xFFEE,0x0006,0x001E

/*
 * Player post-phase handlers and their pose/geometry tables.
 *
 * These routines are the 27 targets of PlayerPostUpdatePhaseTable. They project
 * motion onto surfaces, apply directional air/hanging movement, choose poses,
 * and update linked objects. phase names remain numeric where the primary
 * action is not independently identified.
 */

/*
 * @input A5 player; high aim byte +9A and VFlip; shared sine/cosine tables
 * @trash D0 D2 D3 A1
 * @effect X=high16(cos*96), Y=high16(sin*96)+8 under VFlip, otherwise -8
 * @note Signed MULS/high-word extraction rounds toward negative infinity.
 *       Other GP/D0 high word retained; CCR from final MOVE.W, X from Y bias.
 */
PlayerPost_UpdateFrameGeometry:
    move.b  playerWeaponAimAngle(a5), d0
    andi.w  #0xFF, d0
    lsl.w  #0x1, d0
    lea.l  CosineTable.l, a1
    move.w  (a1, d0.w), d2
    muls.w  #0x60, d2
    swap  d2
    move.w  d2, playerFrameOffsetX(a5)
    move.w  -TrigWave_QuarterCycleBytes(a1, d0.w), d3
    muls.w  #0x60, d3
    swap  d3
    btst  #VDP_TileVFlipHighByteBit, recTileAttributes(a5)
    bne.opt  PlayerPostGeometry_ApplyMirroredHorizontalOffset
    subq.w  #0x8, d3
    move.w  d3, playerFrameOffsetY(a5)
    rts
PlayerPostGeometry_ApplyMirroredHorizontalOffset:
    addq.w  #0x8, d3
    move.w  d3, playerFrameOffsetY(a5)
    rts

PlayerPostCrouchControlPhase:
    rts

PlayerPostCrouchFiringPhase:
    tst.b  playerAttackFlags(a5)
    bpl.opt  PlayerPostCrouchFiringPhase_SelectNormalPose
    move.w  #PlayerPose_CrouchWeaponTransition, playerRequestedPose(a5)
    rts
PlayerPostCrouchFiringPhase_SelectNormalPose:
    move.w  #PlayerPose_CrouchFire, playerRequestedPose(a5)
    btst  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    bne.opt  PlayerPostCrouchFiringPhase_SelectFacingLeftGeometry
    tst.w  playerShotVariant(a5)
    bne.opt  PlayerPostCrouchFiringPhase_FacingRightFixedShot
    move.w  #0x2A, playerFrameOffsetX(a5)
    move.w  #0x7, playerFrameOffsetY(a5)
    rts
PlayerPostCrouchFiringPhase_FacingRightFixedShot:
    move.w  #0x2A, playerFrameOffsetX(a5)
    move.w  #0x7, playerFrameOffsetY(a5)
    rts
PlayerPostCrouchFiringPhase_SelectFacingLeftGeometry:
    tst.w  playerShotVariant(a5)
    bne.opt  PlayerPostCrouchFiringPhase_FacingLeftFixedShot
    move.w  #0xFFD6, playerFrameOffsetX(a5)
    move.w  #0x7, playerFrameOffsetY(a5)
    rts
PlayerPostCrouchFiringPhase_FacingLeftFixedShot:
    move.w  #0xFFD6, playerFrameOffsetX(a5)
    move.w  #0x7, playerFrameOffsetY(a5)
    rts

PlayerPostTimedGroundCrouchPhase:
/*
 * Timer $92 and playerFacingTransitionFlags ($87).3 determine facing bit $0E.3.
 */
    cmpi.w  #0x2, playerActionTimer(a5)
    ble.opt  PlayerPostTimedControlPhase_CheckLateFacing
    btst  #PlayerFacingTransition_PriorHFlipBit, playerFacingTransitionFlags(a5)
    bne.opt  PlayerPostTimedControlPhase_SetFacing
PlayerPostTimedControlPhase_ClearFacing:
    bclr  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    rts
PlayerPostTimedControlPhase_CheckLateFacing:
    btst  #PlayerFacingTransition_PriorHFlipBit, playerFacingTransitionFlags(a5)
    bne.s  PlayerPostTimedControlPhase_ClearFacing
PlayerPostTimedControlPhase_SetFacing:
    bset  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    rts

PlayerPostDirectionReversalBurst:
    tst.w  playerActionTimer(a5)
    bpl.opt  PlayerPostDirectionReversalBurst_ProjectMotion
    bsr.opt  PlayerPost_DecelerateHorizontalMotion
    bsr.w  PlayerEffect_TrySpawnAlternateImpactMarkEvery4Frames
PlayerPostDirectionReversalBurst_ProjectMotion:
    bra.opt  PlayerPost_ProjectMotionForSurface

PlayerPost_DecelerateHorizontalMotion:
/*
 * Move horizontal 16.16 motion $18 toward zero by $2000.
 */
    move.l  #0x2000, d1
    move.l  recMotionX(a5), d0
    beq.opt  PlayerPostDeceleration_Return
    bmi.opt  PlayerPostDeceleration_Negative
    sub.l  d1, d0
    bpl.opt  PlayerPostDeceleration_Store
    bra.opt  PlayerPostDeceleration_ClampZero
PlayerPostDeceleration_Negative:
    add.l  d1, d0
    bmi.opt  PlayerPostDeceleration_Store
PlayerPostDeceleration_ClampZero:
    moveq  #0, d0
PlayerPostDeceleration_Store:
    move.l  d0, recMotionX(a5)
PlayerPostDeceleration_Return:
    rts

PlayerPostGroundMovementPhase:
    bsr.opt  PlayerPost_SelectGroundPose

PlayerPost_ProjectMotionForSurface:
/*
 * The low three bits of field $82 select how horizontal motion projects
 * into vertical motion on the current surface.
 */
    move.w  playerSurfaceContact(a5), d0
    andi.w  #PlayerSurface_SlopeMask, d0
    asl.w  #0x1, d0
    lea.l  PlayerPostMotionProjectionTable(pc, d0.w), a0
    adda.w  (a0), a0
    jmp  (a0)

PlayerPostMotionProjectionTable:
PlayerPostMotionProjectionTable.surface0:	dc.w	PlayerPostMotionProjection_ZeroVertical-PlayerPostMotionProjectionTable.surface0
PlayerPostMotionProjectionTable.surface1:	dc.w	PlayerPostMotionProjection_Negate-PlayerPostMotionProjectionTable.surface1
PlayerPostMotionProjectionTable.surface2:	dc.w	PlayerPostMotionProjection_NegativeHalf-PlayerPostMotionProjectionTable.surface2
PlayerPostMotionProjectionTable.surface3:	dc.w	PlayerPostMotionProjection_NegativeHalf-PlayerPostMotionProjectionTable.surface3
PlayerPostMotionProjectionTable.surface4:	dc.w	PlayerPostMotionProjection_ZeroVertical-PlayerPostMotionProjectionTable.surface4
PlayerPostMotionProjectionTable.surface5:	dc.w	PlayerPostMotionProjection_Copy-PlayerPostMotionProjectionTable.surface5
PlayerPostMotionProjectionTable.surface6:	dc.w	PlayerPostMotionProjection_Half-PlayerPostMotionProjectionTable.surface6
PlayerPostMotionProjectionTable.surface7:	dc.w	PlayerPostMotionProjection_Half-PlayerPostMotionProjectionTable.surface7

PlayerPostMotionProjection_ZeroVertical:
    clr.l  recMotionY(a5)
    rts

PlayerPostMotionProjection_Negate:
    move.l  recMotionX(a5), d2
    neg.l  d2
    move.l  d2, recMotionY(a5)
    rts

PlayerPostMotionProjection_NegativeHalf:
    move.l  recMotionX(a5), d2
    neg.l  d2
    asr.l  #0x1, d2
    move.l  d2, recMotionY(a5)
    rts

PlayerPostMotionProjection_Copy:
    move.l  recMotionX(a5), recMotionY(a5)
    rts

PlayerPostMotionProjection_Half:
    move.l  recMotionX(a5), d2
    asr.l  #0x1, d2
    move.l  d2, recMotionY(a5)
    rts

PlayerPost_SelectGroundPose:
    move.w  playerSurfaceSideClass(a5), d1
    cmpi.w  #0x4, d1
    bne.opt  PlayerPostGroundPose_UseTable
    tst.b  playerFacingTransitionFlags(a5)
    beq.opt  PlayerPostGroundPose_UseTable
    move.w  #PlayerPose_Turn, playerRequestedPose(a5)
    rts
PlayerPostGroundPose_UseTable:
    move.b  recTileAttributes(a5), d0
    lsr.b  #0x2, d0
    andi.w  #0x2, d0
    add.w  d1, d0
    tst.b  playerBoundarySurfaceFlags(a5)
    bpl.opt  PlayerPostGroundPose_ReadTable
    addi.w  #0x10, d0
PlayerPostGroundPose_ReadTable:
    move.w  PlayerPostGroundPoseTable(pc, d0.w), playerRequestedPose(a5)
    rts

PlayerPostGroundPoseTable:
    .2byte  0x0000,0x0000,0x0007,0x0007,0x0007,0x0023,0x0023,0x0007
    .2byte  0x0000,0x0000,0x0007,0x0007,0x001D,0x0073,0x0073,0x001D

PlayerPostMovingGroundFirePhase:
    bsr.opt  PlayerPostMovingGroundFirePhase_DispatchPoseVariant
    bsr.w  PlayerSetGroundMovementVelocity
    bra.w  PlayerPost_ProjectMotionForSurface

PlayerPostMovingGroundFirePhase_DispatchPoseVariant:
/*
 * Field $76, HFlip (high-byte $0E.3), and negative boundary flags form an even index into the
 * 16-entry post-pose table.
 */
    move.w  playerSurfaceSideClass(a5), d1
    asl.w  #0x1, d1
    move.b  recTileAttributes(a5), d0
    lsr.b  #0x1, d0
    andi.w  #0x4, d0
    add.w  d1, d0
    tst.b  playerBoundarySurfaceFlags(a5)
    bpl.opt  PlayerPostMovingGroundFirePhase_DispatchPose
    addi.w  #0x20, d0
PlayerPostMovingGroundFirePhase_DispatchPose:
    asr.w  #0x1, d0
    lea.l  PlayerPostPoseVariantTable(pc, d0.w), a0
    adda.w  (a0), a0
    jmp  (a0)

PlayerPostPoseVariantTable:
PlayerPostPoseVariantTable.slot00:	dc.w	PlayerPostPoseVariant_NoUpdate-PlayerPostPoseVariantTable.slot00
PlayerPostPoseVariantTable.slot01:	dc.w	PlayerPostPoseVariant_NoUpdate-PlayerPostPoseVariantTable.slot01
PlayerPostPoseVariantTable.slot02:	dc.w	PlayerPostPoseVariant_Animated-PlayerPostPoseVariantTable.slot02
PlayerPostPoseVariantTable.slot03:	dc.w	PlayerPostPoseVariant_Animated-PlayerPostPoseVariantTable.slot03
PlayerPostPoseVariantTable.slot04:	dc.w	PlayerPostPoseVariant_Animated-PlayerPostPoseVariantTable.slot04
PlayerPostPoseVariantTable.slot05:	dc.w	PlayerPostAnimationVariant2-PlayerPostPoseVariantTable.slot05
PlayerPostPoseVariantTable.slot06:	dc.w	PlayerPostAnimationVariant3-PlayerPostPoseVariantTable.slot06
PlayerPostPoseVariantTable.slot07:	dc.w	PlayerPostPoseVariant_Animated-PlayerPostPoseVariantTable.slot07
PlayerPostPoseVariantTable.slot08:	dc.w	PlayerPostPoseVariant_NoUpdate-PlayerPostPoseVariantTable.slot08
PlayerPostPoseVariantTable.slot09:	dc.w	PlayerPostPoseVariant_NoUpdate-PlayerPostPoseVariantTable.slot09
PlayerPostPoseVariantTable.slot0A:	dc.w	PlayerPostPoseVariant_Animated-PlayerPostPoseVariantTable.slot0A
PlayerPostPoseVariantTable.slot0B:	dc.w	PlayerPostPoseVariant_Animated-PlayerPostPoseVariantTable.slot0B
PlayerPostPoseVariantTable.slot0C:	dc.w	PlayerPostAnimationVariant2-PlayerPostPoseVariantTable.slot0C
PlayerPostPoseVariantTable.slot0D:	dc.w	PlayerPostAnimationVariant2-PlayerPostPoseVariantTable.slot0D
PlayerPostPoseVariantTable.slot0E:	dc.w	PlayerPostAnimationVariant3-PlayerPostPoseVariantTable.slot0E
PlayerPostPoseVariantTable.slot0F:	dc.w	PlayerPostAnimationVariant3-PlayerPostPoseVariantTable.slot0F

PlayerPostPoseVariant_NoUpdate:
    rts

PlayerPostPoseVariant_Animated:
    tst.b  playerAttackFlags(a5)
    bpl.opt  PlayerPostPoseVariant_UpdateAnimation
    move.w  #PlayerPose_Run, playerRequestedPose(a5)
    rts
PlayerPostPoseVariant_UpdateAnimation:
    move.b  playerWeaponAimAngle(a5), d0
    addi.b  #0x10, d0
    andi.w  #0xE0, d0
    asr.w  #0x4, d0
    bsr.opt  PlayerPostMovingGroundFirePhase_SelectPose
    bsr.w  PlayerPostMovingGroundFirePhase_SynchronizePose
    btst  #PlayerAttack_AimMovedBit, playerAttackFlags(a5)
    bne.w  PlayerPost_UpdateFrameGeometry
    move.w  playerShotVariant(a5), d2
    movea.l  PlayerPostMovingGroundFirePhaseShotOffsetYPointers(pc, d2.w), a0
    move.w  (a0, d0.w), playerFrameOffsetY(a5)
    movea.l  PlayerPostMovingGroundFirePhaseShotOffsetXPointers(pc, d2.w), a0
    move.b  recTileAttributes(a5), d1
    andi.w  #1<<VDP_TileHFlipHighByteBit, d1
    lsl.w  #0x1, d1
    add.w  d1, d0
    move.w  (a0, d0.w), playerFrameOffsetX(a5)
    rts
PlayerPostMovingGroundFirePhase_SelectPose:
    tst.w  playerShotHitboxTimer(a5)
    bne.opt  PlayerPostMovingGroundFirePhase_SelectAlternatePose
    move.w  PlayerPostMovingGroundFirePhasePoseTables(pc, d0.w), playerRequestedPose(a5)
    rts
PlayerPostMovingGroundFirePhase_SelectAlternatePose:
    move.w  PlayerPostMovingGroundFirePhasePoseTables+0x10(pc, d0.w), playerRequestedPose(a5)
    rts

PlayerPostMovingGroundFirePhasePoseTables:
    .2byte  PlayerPose_RunAimHorizontal,PlayerPose_StandAimDownDiagonal,PlayerPose_StandAimDown,PlayerPose_StandAimDownDiagonal
    .2byte  PlayerPose_RunAimHorizontal,PlayerPose_RunAimUpDiagonal,PlayerPose_StandAimUp,PlayerPose_RunAimUpDiagonal
    .2byte  PlayerPose_RunAimHorizontal,PlayerPose_StandFireDownDiagonal,PlayerPose_StandFireDown,PlayerPose_StandFireDownDiagonal
    .2byte  PlayerPose_RunAimHorizontal,PlayerPose_RunAimUpDiagonal,PlayerPose_StandFireUp,PlayerPose_RunAimUpDiagonal

PlayerPostMovingGroundFirePhaseOffsetPointers:
PlayerPostMovingGroundFirePhaseShotOffsetXPointers:
    .4byte  PlayerPostMovingGroundFirePhaseShotOffsetX_Free
    .4byte  PlayerPostMovingGroundFirePhaseShotOffsetX_Fixed
PlayerPostMovingGroundFirePhaseShotOffsetYPointers:
    .4byte  PlayerPostMovingGroundFirePhaseShotOffsetY_Free
    .4byte  PlayerPostMovingGroundFirePhaseShotOffsetY_Fixed

PlayerPostMovingGroundFirePhaseShotOffsetY_Free:
    .2byte  0xFFFA,0x0007,0x0010,0x0007,0xFFFA,0xFFEA,0xFFE0,0xFFEA
PlayerPostMovingGroundFirePhaseShotOffsetX_Free:
    .2byte  0x0020,0x0014,0x0005,0xFFEC,0xFFE2,0xFFE8,0xFFFC,0x001C
    .2byte  0x001E,0x0014,0xFFFB,0xFFEC,0xFFDE,0xFFE2,0x0004,0x0018
PlayerPostMovingGroundFirePhaseShotOffsetY_Fixed:
    .2byte  0xFFFB,0x0008,0x0010,0x0008,0xFFFB,0xFFE9,0xFFE4,0xFFE9
PlayerPostMovingGroundFirePhaseShotOffsetX_Fixed:
    .2byte  0x001A,0x0014,0x0006,0xFFEC,0xFFE6,0xFFEE,0xFFFE,0x0012
    .2byte  0x001A,0x0014,0xFFFA,0xFFEC,0xFFE6,0xFFEE,0x0002,0x0012

PlayerPostMovingGroundFirePhase_SynchronizePose:
    cmpi.w  #PlayerPose_RunAimHorizontal, playerRequestedPose(a5)
    beq.opt  PlayerPostMovingGroundFirePhase_SyncPose8F
    cmpi.w  #PlayerPose_RunAimUpDiagonal, playerRequestedPose(a5)
    beq.opt  PlayerPostMovingGroundFirePhase_SyncPose90
PlayerPostMovingGroundFirePhase_PoseSyncReturn:
    rts
PlayerPostMovingGroundFirePhase_SyncPose8F:
    cmpi.w  #PlayerPose_RunAimUpDiagonal, playerInstalledPose(a5)
    bne.s  PlayerPostMovingGroundFirePhase_PoseSyncReturn
    move.w  #PlayerPose_RunAimHorizontal, playerInstalledPose(a5)
    rts
PlayerPostMovingGroundFirePhase_SyncPose90:
    cmpi.w  #PlayerPose_RunAimHorizontal, playerInstalledPose(a5)
    bne.s  PlayerPostMovingGroundFirePhase_PoseSyncReturn
    move.w  #PlayerPose_RunAimUpDiagonal, playerInstalledPose(a5)
    rts

PlayerPostPhase_7C_AirborneAttackContact:
    bra.opt  PlayerPostAirborneDescentPhase

PlayerPostRespawnJumpPhase:
    bsr.opt  PlayerPost_ApplyHorizontalAirInput
    addi.l  #PlayerAir_GravityStep, recMotionY(a5)
    rts

PlayerPostJumpAscentPhase:
    bsr.opt  PlayerPostAirborneDescentPhase

PlayerPost_SelectJumpPoseFromDirection:
/*
 * playerAirDirectionSelector ($78) is an even byte offset into the four jump poses.
 */
    move.w  playerAirDirectionSelector(a5), d0
    asr.w  #0x1, d0
    move.w  PlayerPostJumpAscentPoseTable(pc, d0.w), playerRequestedPose(a5)
    rts

PlayerPostJumpAscentPoseTable:
    .2byte  0x0000,0x0008,0x000A,0x008A

PlayerPostAirborneControlPhase:
    bsr.opt  PlayerPostAirborneDescentPhase
    tst.b  recByteMappingTimer(a5)
    bpl.opt  PlayerPostAirborneControlPhase_Return
    tst.b  playerAirPoseTransitionLatch(a5)
    beq.opt  PlayerPostAirborneControlPhase_Return
    clr.b  playerAirPoseTransitionLatch(a5)
    move.w  playerAirDirectionSelector(a5), d0
    asr.w  #0x1, d0
    move.w  PlayerPostAirborneControlPoseTable(pc, d0.w), playerRequestedPose(a5)
PlayerPostAirborneControlPhase_Return:
    rts

PlayerPostAirborneControlPoseTable:
    .2byte  0x0000,0x0009,0x000B,0x008B

PlayerPostAirborneDescentPhase:
    bsr.opt  PlayerPost_ApplyHorizontalAirInput

PlayerPost_ApplyVerticalAirInput:
/*
 * Gravity adds $5000 to vertical motion; processed Up/Down bits $69.0/.1
 * bias it by one smaller step.
 */
    addi.l  #PlayerAir_GravityStep, recMotionY(a5)
    move.b  playerHeldInput(a5), d0
    btst  #PadButton_UpBit, d0
    beq.opt  PlayerPostVerticalAir_CheckDown
    addi.l  #-PlayerAir_VerticalInputBias, recMotionY(a5)
    bra.opt  PlayerPostVerticalAir_Return
PlayerPostVerticalAir_CheckDown:
    btst  #PadButton_DownBit, d0
    beq.opt  PlayerPostVerticalAir_Return
    addi.l  #PlayerAir_VerticalInputBias, recMotionY(a5)
PlayerPostVerticalAir_Return:
    rts

PlayerPost_ApplyHorizontalAirInput:
/*
 * Left wins over Right. Test old signed X against +/-$1C000, then add $2000
 * toward that direction. Equality still steps; no post-add clamp, so the
 * threshold may be overshot by one step. No input retains motion.
 */
    move.b  playerHeldInput(a5), d0
    btst  #PadButton_LeftBit, d0
    beq.opt  PlayerPostHorizontalAir_CheckRight
    cmpi.l  #-PlayerAir_HorizontalThreshold, recMotionX(a5)
    blt.opt  PlayerPostHorizontalAir_Return
    addi.l  #-PlayerAir_HorizontalStep, recMotionX(a5)
    bra.opt  PlayerPostHorizontalAir_Return
PlayerPostHorizontalAir_CheckRight:
    btst  #PadButton_RightBit, d0
    beq.opt  PlayerPostHorizontalAir_Return
    cmpi.l  #PlayerAir_HorizontalThreshold, recMotionX(a5)
    bgt.opt  PlayerPostHorizontalAir_Return
    addi.l  #PlayerAir_HorizontalStep, recMotionX(a5)
PlayerPostHorizontalAir_Return:
    rts

PlayerPostAirFirePhase:
    bsr.s  PlayerPost_ApplyVerticalAirInput
    tst.b  playerAttackFlags(a5)
    bpl.opt  PlayerPostAirFire_UpdateAnimation
    move.w  #PlayerPose_AirWeaponTransition, playerRequestedPose(a5)
    rts
PlayerPostAirFire_UpdateAnimation:
    move.b  playerWeaponAimAngle(a5), d0
    addi.b  #0x10, d0
    andi.w  #0xE0, d0
    asr.w  #0x4, d0
    bsr.opt  PlayerPostAirFire_SelectPose
    btst  #PlayerAttack_AimMovedBit, playerAttackFlags(a5)
    bne.w  PlayerPost_UpdateFrameGeometry
    move.w  playerShotVariant(a5), d2
    movea.l  PlayerPostAirFireShotOffsetYPointers(pc, d2.w), a0
    move.w  (a0, d0.w), playerFrameOffsetY(a5)
    movea.l  PlayerPostAirFireShotOffsetXPointers(pc, d2.w), a0
    move.b  recTileAttributes(a5), d1
    andi.w  #1<<VDP_TileHFlipHighByteBit, d1
    lsl.w  #0x1, d1
    add.w  d1, d0
    move.w  (a0, d0.w), playerFrameOffsetX(a5)
    rts
PlayerPostAirFire_SelectPose:
    tst.w  playerShotHitboxTimer(a5)
    bne.opt  PlayerPostAirFire_SelectAlternatePose
    move.w  PlayerPostAirFirePoseTables(pc, d0.w), playerRequestedPose(a5)
    rts
PlayerPostAirFire_SelectAlternatePose:
    move.w  PlayerPostAirFirePoseTables+0x10(pc, d0.w), playerRequestedPose(a5)
    rts

PlayerPostAirFirePoseTables:
    .2byte  PlayerPose_AirAimHorizontal,PlayerPose_AirAimDownDiagonal,PlayerPose_AirAimDown,PlayerPose_AirAimDownDiagonal
    .2byte  PlayerPose_AirAimHorizontal,PlayerPose_AirAimUpDiagonal,PlayerPose_AirAimUp,PlayerPose_AirAimUpDiagonal
    .2byte  PlayerPose_AirFireHorizontal,PlayerPose_AirFireDownDiagonal,PlayerPose_AirFireDown,PlayerPose_AirFireDownDiagonal
    .2byte  PlayerPose_AirFireHorizontal,PlayerPose_AirFireUpDiagonal,PlayerPose_AirFireUp,PlayerPose_AirFireUpDiagonal

PlayerPostAirFireOffsetPointers:
PlayerPostAirFireShotOffsetYPointers:
    .4byte  PlayerPostAirFireShotOffsetY_Free
    .4byte  PlayerPostAirFireShotOffsetY_Fixed
PlayerPostAirFireShotOffsetXPointers:
    .4byte  PlayerPostAirFireShotOffsetX_Free
    .4byte  PlayerPostAirFireShotOffsetX_Fixed

PlayerPostAirFireShotOffsetY_Free:
    .2byte  0xFFF8,0x000C,0x0013,0x000C,0xFFF8,0xFFE6,0xFFDA,0xFFE6
PlayerPostAirFireShotOffsetX_Free:
    .2byte  0x0021,0x0016,0x0003,0xFFE8,0xFFE4,0xFFEB,0x0001,0x001C
    .2byte  0x001C,0x000E,0xFFFD,0xFFE8,0xFFDE,0xFFE4,0xFFFF,0x0015
PlayerPostAirFireShotOffsetY_Fixed:
    .2byte  0xFFFD,0x0008,0x0014,0x0008,0xFFFD,0xFFE9,0xFFE0,0xFFE9
PlayerPostAirFireShotOffsetX_Fixed:
    .2byte  0x001B,0x0014,0x0004,0xFFEC,0xFFE5,0xFFEC,0x0000,0x0014
    .2byte  0x001B,0x0014,0xFFFC,0xFFEC,0xFFE5,0xFFEC,0x0000,0x0014

PlayerPostJumpKickPhase:
    addi.l  #PlayerAir_GravityStep, recMotionY(a5)
    rts

PlayerPostLowSlidePhase:
    jsr  PlayerPost_DecelerateHorizontalMotionFast(pc)
    vanilla_nop
    bsr.w  PlayerPost_ProjectMotionForSurface
    bra.w  PlayerEffect_TrySpawnAlternateImpactMarkEvery4Frames

/*
 * @input A5 record with signed 16.16 X motion
 * @preserve D0-D7 A0-A6
 * @effect step X motion toward zero by $2000, clamping a crossing to zero
 * @note Tests the integer word's sign; final arithmetic/CLR supplies CCR/X.
 *       No D-register scratch, unlike the private burst deceleration helper.
 */
PlayerPost_DecelerateHorizontalMotionFast:
    tst.w  recMotionX(a5)
    bmi.opt  PlayerPostFastDeceleration_Negative
    subi.l  #0x2000, recMotionX(a5)
    bpl.opt  PlayerPostFastDeceleration_Return
PlayerPostFastDeceleration_Clear:
    clr.l  recMotionX(a5)
    rts
PlayerPostFastDeceleration_Negative:
    addi.l  #PlayerAir_HorizontalStep, recMotionX(a5)
    bpl.s  PlayerPostFastDeceleration_Clear
PlayerPostFastDeceleration_Return:
    rts

PlayerPostHangingControlPhase:
    bsr.opt  PlayerPost_SelectHangingPose
    bsr.opt  PlayerPost_ApplyHangingHorizontalInput
    bra.w  PlayerPost_ProjectMotionForSurface

PlayerPost_SelectHangingPose:
    move.b  playerHeldInput(a5), d0
    andi.w  #PadButton_HorizontalMask, d0
    beq.opt  PlayerPostHangingPose_CheckStopped
    tst.l  recMotionX(a5)
    bne.opt  PlayerPostHangingPose_Return
    move.w  #PlayerPose_HangMove, playerRequestedPose(a5)
    rts
PlayerPostHangingPose_CheckStopped:
    tst.l  recMotionX(a5)
    beq.opt  PlayerPostHangingPose_Return
    move.w  #PlayerPose_Hang, playerRequestedPose(a5)
PlayerPostHangingPose_Return:
    rts

PlayerPost_ApplyHangingHorizontalInput:
/*
 * Hanging movement is discrete: Left/Right selects -1.0/+1.0 horizontal
 * motion, while no direction leaves it zero.
 */
    clr.l  recMotionX(a5)
    move.b  playerHeldInput(a5), d0
    btst  #PadButton_LeftBit, d0
    beq.opt  PlayerPostHangingInput_CheckRight
    move.l  #-0x10000, recMotionX(a5)
    bra.opt  PlayerPostHangingInput_Return
PlayerPostHangingInput_CheckRight:
    btst  #PadButton_RightBit, d0
    beq.opt  PlayerPostHangingInput_Return
    move.l  #0x10000, recMotionX(a5)
PlayerPostHangingInput_Return:
    rts

PlayerPostHangingFirePhase:
    tst.b  playerAttackFlags(a5)
    bpl.opt  PlayerPostHangingFire_UpdateAnimation
    move.w  #PlayerPose_HangWeaponTransition, playerRequestedPose(a5)
    rts
PlayerPostHangingFire_UpdateAnimation:
    move.b  playerWeaponAimAngle(a5), d0
    addi.b  #0x10, d0
    andi.w  #0xE0, d0
    asr.w  #0x4, d0
    bsr.opt  PlayerPostHangingFire_SelectPose
    btst  #PlayerAttack_AimMovedBit, playerAttackFlags(a5)
    bne.w  PlayerPost_UpdateFrameGeometry
    move.w  playerShotVariant(a5), d2
    movea.l  PlayerPostHangingShotOffsetYPointers(pc, d2.w), a0
    move.w  (a0, d0.w), playerFrameOffsetY(a5)
    movea.l  PlayerPostHangingShotOffsetXPointers(pc, d2.w), a0
    move.b  recTileAttributes(a5), d1
    andi.w  #1<<VDP_TileHFlipHighByteBit, d1
    lsl.w  #0x1, d1
    add.w  d1, d0
    move.w  (a0, d0.w), playerFrameOffsetX(a5)
    rts
PlayerPostHangingFire_SelectPose:
    tst.w  playerShotHitboxTimer(a5)
    bne.opt  PlayerPostHangingFire_SelectAlternatePose
    move.w  PlayerPostHangingPoseTables(pc, d0.w), playerRequestedPose(a5)
    rts
PlayerPostHangingFire_SelectAlternatePose:
    move.w  PlayerPostHangingPoseTables+0x10(pc, d0.w), playerRequestedPose(a5)
    rts

PlayerPostHangingPoseTables:
    .2byte  PlayerPose_HangAimHorizontal,PlayerPose_HangAimDownDiagonal,PlayerPose_HangAimDown,PlayerPose_HangAimDownDiagonal
    .2byte  PlayerPose_HangAimHorizontal,PlayerPose_HangAimUpDiagonal,PlayerPose_HangAimUp,PlayerPose_HangAimUpDiagonal
    .2byte  PlayerPose_HangFireHorizontal,PlayerPose_HangFireDownDiagonal,PlayerPose_HangFireDown,PlayerPose_HangFireDownDiagonal
    .2byte  PlayerPose_HangFireHorizontal,PlayerPose_HangFireUpDiagonal,PlayerPose_HangFireUp,PlayerPose_HangFireUpDiagonal

PlayerPostHangingOffsetPointers:
PlayerPostHangingShotOffsetXPointers:
    .4byte  PlayerPostHangingShotOffsetX_Free
    .4byte  PlayerPostHangingShotOffsetX_Fixed
PlayerPostHangingShotOffsetYPointers:
    .4byte  PlayerPostHangingShotOffsetY_Free
    .4byte  PlayerPostHangingShotOffsetY_Fixed

PlayerPostHangingShotOffsetY_Free:
    .2byte  0xFFFA,0x0008,0x0012,0x0008,0xFFFA,0xFFEC,0xFFE2,0xFFEC
PlayerPostHangingShotOffsetX_Free:
    .2byte  0x0018,0x000E,0xFFFF,0xFFF2,0xFFE8,0xFFEC,0xFFFB,0x0014
    .2byte  0x0018,0x000E,0x0001,0xFFF2,0xFFE8,0xFFEC,0x0005,0x0014
PlayerPostHangingShotOffsetY_Fixed:
    .2byte  0xFFFB,0x0008,0x0010,0x0008,0xFFFB,0xFFE9,0xFFE4,0xFFE9
PlayerPostHangingShotOffsetX_Fixed:
    .2byte  0x001A,0x000C,0x0000,0xFFEC,0xFFE6,0xFFEE,0xFFFA,0x0012
    .2byte  0x001A,0x0014,0x0000,0xFFF0,0xFFE6,0xFFEA,0x0006,0x0012

PlayerPostHangingClimbFlipPhase:
    rts

PlayerPostHangingDropFlipPhase:
    rts

PlayerPostPhase_30_88_A4_ReactionMotion:
    addi.l  #PlayerAir_GravityStep, recMotionY(a5)
    rts

PlayerPostAttachedPhase:
/*
 * Decrement timer 17 during post-state work, including the attachment-entry
 * frame. Positive result keeps the short-linked record following and stopped;
 * zero launches once, negative N does nothing. Target links have no generation
 * check. Position changes retain target fractions; launch tag does not clear
 * its existing bound-control bit. Angle high byte selects eight vector pairs.
 */
    movea.w  playerBoundRecord(a5), a2
    subq.w  #0x1, playerActionTimer(a5)
    bmi.opt  PlayerPostLinkedRecord_Return
    bne.opt  PlayerPostLinkedRecord_FollowPlayer
    bset  #CollisionPolicy_ReceivedAttackTagBit, recCollisionPolicy(a2)
    bsr.opt  PlayerPostLinkedRecordPosition
    move.b  playerAttackDirectionAngle(a5), d0
    asr.w  #0x3, d0
    andi.w  #0x1C, d0
    move.l  PlayerPostLinkedHorizontalMotion(pc, d0.w), recMotionX(a2)
    move.l  PlayerPostLinkedVerticalMotion(pc, d0.w), recMotionY(a2)
PlayerPostLinkedRecord_Return:
    rts
PlayerPostLinkedRecord_FollowPlayer:
    bsr.opt  PlayerPostLinkedRecordPosition
    clr.l  recMotionX(a2)
    clr.l  recMotionY(a2)
    bset  #CollisionPolicy_HeldBit, recCollisionPolicy(a2)
    rts

PlayerPostLinkedMotionTables:
PlayerPostLinkedHorizontalMotion:
    .4byte  0x00070000,0x00060000,0x00000000,0xFFFA0000
    .4byte  0xFFF90000,0xFFFB0000,0x00000000,0x00050000
PlayerPostLinkedVerticalMotion:
    .4byte  0xFFFE0000,0x00040000,0x00070000,0x00040000
    .4byte  0xFFFE0000,0xFFFA0000,0xFFF80000,0xFFFA0000

PlayerPostLinkedRecordPosition:
    move.w  recScreenX(a5), recScreenX(a2)
    move.w  recScreenY(a5), recScreenY(a2)
    move.w  playerActionTimer(a5), d0
    beq.opt  PlayerPostLinkedPosition_FinalFrame
    cmpi.w  #0x7, d0
    ble.opt  PlayerPostLinkedPosition_LatePhase
    addi.w  #0x8, recScreenY(a2)
    btst  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    bne.opt  PlayerPostLinkedPosition_UpperRight
    subi.w  #0x1C, recScreenX(a2)
    rts
PlayerPostLinkedPosition_UpperRight:
    addi.w  #0x1C, recScreenX(a2)
    rts
PlayerPostLinkedPosition_LatePhase:
    subi.w  #0x6, recScreenY(a2)
    btst  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    bne.opt  PlayerPostLinkedPosition_LowerRight
    subi.w  #0x10, recScreenX(a2)
    rts
PlayerPostLinkedPosition_LowerRight:
    addi.w  #0x10, recScreenX(a2)
    rts
PlayerPostLinkedPosition_FinalFrame:
    subi.w  #0x8, recScreenY(a2)
    rts

PlayerPostAttachedRecordControlPhase:
    rts

PlayerPostAttachedRecordReleasePhase:
    addi.l  #PlayerAir_GravityStep, recMotionY(a5)
    rts

/*
 * Terrain policy for the state at frame entry, before boundary and action work.
 * Self-relative words are indexed by state/2; the five policies do not clear
 * prior solid-object contacts, surface codes or queued platform motion.
 * @input A5 standard player record; unchecked state offsets 0,4,...,A8
 * @trash D0 D1 D2 D3 A0
 * @effect selected probes publish surface/side codes and contact bits
 * @effect accepted surfaces snap integer coordinates and clear that fraction;
 *         ceiling contact also clears Y motion, while surface $60 retains Y fraction
 * @note Other GP registers retained; data-register high words survive.
 *       CCR/X are path-dependent, not a hit result. No queue or hardware writes.
 */
PlayerCollisionStateDispatch:
    move.w  playerState(a5), d0
    asr.w  #0x1, d0
    lea.l  PlayerCollisionPhaseTable(pc, d0.w), a0
    adda.w  (a0), a0
    jmp  (a0)

PlayerCollisionPhaseTable:
PlayerCollisionPhaseTable.phase00:	dc.w	PlayerCollisionPolicy_NoUpdate-PlayerCollisionPhaseTable.phase00
PlayerCollisionPhaseTable.phase04:	dc.w	PlayerCollisionPolicy_FullSurface-PlayerCollisionPhaseTable.phase04
PlayerCollisionPhaseTable.phase08:	dc.w	PlayerCollisionPolicy_FullSurface-PlayerCollisionPhaseTable.phase08
PlayerCollisionPhaseTable.phase0C:	dc.w	PlayerCollisionPolicy_FullSurface-PlayerCollisionPhaseTable.phase0C
PlayerCollisionPhaseTable.phase10:	dc.w	PlayerCollisionPolicy_FullSurface-PlayerCollisionPhaseTable.phase10
PlayerCollisionPhaseTable.phase14:	dc.w	PlayerCollisionPolicy_FullSurface-PlayerCollisionPhaseTable.phase14
PlayerCollisionPhaseTable.phase18:	dc.w	PlayerCollisionPolicy_Airborne-PlayerCollisionPhaseTable.phase18
PlayerCollisionPhaseTable.phase1C:	dc.w	PlayerCollisionPolicy_Airborne-PlayerCollisionPhaseTable.phase1C
PlayerCollisionPhaseTable.phase20:	dc.w	PlayerCollisionPolicy_Airborne-PlayerCollisionPhaseTable.phase20
PlayerCollisionPhaseTable.phase24:	dc.w	PlayerCollisionPolicy_Airborne-PlayerCollisionPhaseTable.phase24
PlayerCollisionPhaseTable.phase28:	dc.w	PlayerCollisionPolicy_Airborne-PlayerCollisionPhaseTable.phase28
PlayerCollisionPhaseTable.phase2C:	dc.w	PlayerCollisionPolicy_FullSurface-PlayerCollisionPhaseTable.phase2C
PlayerCollisionPhaseTable.phase30:	dc.w	PlayerCollisionPolicy_AirborneSimple-PlayerCollisionPhaseTable.phase30
PlayerCollisionPhaseTable.phase34:	dc.w	PlayerCollisionPolicy_Airborne-PlayerCollisionPhaseTable.phase34
PlayerCollisionPhaseTable.phase38:	dc.w	PlayerCollisionPolicy_FullSurface-PlayerCollisionPhaseTable.phase38
PlayerCollisionPhaseTable.phase3C:	dc.w	PlayerCollisionPolicy_Linked-PlayerCollisionPhaseTable.phase3C
PlayerCollisionPhaseTable.phase40:	dc.w	PlayerCollisionPolicy_Linked-PlayerCollisionPhaseTable.phase40
PlayerCollisionPhaseTable.phase44:	dc.w	PlayerCollisionPolicy_Linked-PlayerCollisionPhaseTable.phase44
PlayerCollisionPhaseTable.phase48:	dc.w	PlayerCollisionPolicy_FullSurface-PlayerCollisionPhaseTable.phase48
PlayerCollisionPhaseTable.phase4C:	dc.w	PlayerCollisionPolicy_FullSurface-PlayerCollisionPhaseTable.phase4C
PlayerCollisionPhaseTable.phase50:	dc.w	PlayerCollisionPolicy_NoUpdate-PlayerCollisionPhaseTable.phase50
PlayerCollisionPhaseTable.phase54:	dc.w	PlayerCollisionPolicy_NoUpdate-PlayerCollisionPhaseTable.phase54
PlayerCollisionPhaseTable.phase58:	dc.w	PlayerCollisionPolicy_Airborne-PlayerCollisionPhaseTable.phase58
PlayerCollisionPhaseTable.phase5C:	dc.w	PlayerCollisionPolicy_AirborneSimple-PlayerCollisionPhaseTable.phase5C
PlayerCollisionPhaseTable.phase60:	dc.w	PlayerCollisionPolicy_FullSurface-PlayerCollisionPhaseTable.phase60
PlayerCollisionPhaseTable.phase64:	dc.w	PlayerCollisionPolicy_NoUpdate-PlayerCollisionPhaseTable.phase64
PlayerCollisionPhaseTable.phase68:	dc.w	PlayerCollisionPolicy_NoUpdate-PlayerCollisionPhaseTable.phase68
PlayerCollisionPhaseTable.phase6C:	dc.w	PlayerCollisionPolicy_FullSurface-PlayerCollisionPhaseTable.phase6C
PlayerCollisionPhaseTable.phase70:	dc.w	PlayerCollisionPolicy_NoUpdate-PlayerCollisionPhaseTable.phase70
PlayerCollisionPhaseTable.phase74:	dc.w	PlayerCollisionPolicy_Airborne-PlayerCollisionPhaseTable.phase74
PlayerCollisionPhaseTable.phase78:	dc.w	PlayerCollisionPolicy_FullSurface-PlayerCollisionPhaseTable.phase78
PlayerCollisionPhaseTable.phase7C:	dc.w	PlayerCollisionPolicy_Airborne-PlayerCollisionPhaseTable.phase7C
PlayerCollisionPhaseTable.phase80:	dc.w	PlayerCollisionPolicy_FullSurface-PlayerCollisionPhaseTable.phase80
PlayerCollisionPhaseTable.phase84:	dc.w	PlayerCollisionPolicy_FullSurface-PlayerCollisionPhaseTable.phase84
PlayerCollisionPhaseTable.phase88:	dc.w	PlayerCollisionPolicy_AirborneSimple-PlayerCollisionPhaseTable.phase88
PlayerCollisionPhaseTable.phase8C:	dc.w	PlayerCollisionPolicy_Linked-PlayerCollisionPhaseTable.phase8C
PlayerCollisionPhaseTable.phase90:	dc.w	PlayerCollisionPolicy_FullSurface-PlayerCollisionPhaseTable.phase90
PlayerCollisionPhaseTable.phase94:	dc.w	PlayerCollisionPolicy_FullSurface-PlayerCollisionPhaseTable.phase94
PlayerCollisionPhaseTable.phase98:	dc.w	PlayerCollisionPolicy_FullSurface-PlayerCollisionPhaseTable.phase98
PlayerCollisionPhaseTable.surfaceInputProtocol:	dc.w	PlayerCollisionPolicy_FullSurface-PlayerCollisionPhaseTable.surfaceInputProtocol
PlayerCollisionPhaseTable.directionReversalBurst:	dc.w	PlayerCollisionPolicy_FullSurface-PlayerCollisionPhaseTable.directionReversalBurst
PlayerCollisionPhaseTable.phaseA4:	dc.w	PlayerCollisionPolicy_AirborneSimple-PlayerCollisionPhaseTable.phaseA4
PlayerCollisionPhaseTable.phaseA8:	dc.w	PlayerCollisionPolicy_NoUpdate-PlayerCollisionPhaseTable.phaseA8

PlayerCollisionPolicy_NoUpdate:
    rts

PlayerCollisionPolicy_FullSurface:
/*
 * Horizontal contact, lower support, then upper/vertical obstruction.
 */
    bsr.opt  PlayerCollision_CheckHorizontalTwoPoint
    bsr.w  PlayerCollision_CheckSupportThreePoint
    bra.w  PlayerCollision_CheckVerticalObstruction

PlayerCollisionPolicy_Airborne:
    /* Y's integer word selects ascent. Up probes the upper support band only
       while descending and without a lower contact, including object support. */
    bsr.w  PlayerCollision_CheckHorizontalTwoPointEntry
    tst.w  recMotionY(a5)
    bmi.w  PlayerCollision_CheckVerticalObstruction
    bsr.w  PlayerCollision_CheckSupportTwoPoint
    btst  #SolidContact_SubjectAboveBit, recSolidContactFlags(a5)
    bne.opt  PlayerCollisionAirborne_Return
    btst  #PadButton_UpBit, playerHeldInput(a5)
    beq.opt  PlayerCollisionAirborne_Return
    bra.w  PlayerCollision_CheckAirborneVerticalOnePoint
PlayerCollisionAirborne_Return:
    rts

PlayerCollisionPolicy_AirborneSimple:
    bsr.w  PlayerCollision_CheckHorizontalTwoPointEntry
    tst.w  recMotionY(a5)
    bmi.w  PlayerCollision_CheckVerticalObstruction
    bra.w  PlayerCollision_CheckSupportTwoPoint

PlayerCollisionPolicy_Linked:
    bsr.w  PlayerCollision_CheckLinkedHorizontal
    bsr.w  PlayerCollision_CheckSupportOnePoint
    btst  #SolidContact_SubjectAboveBit, recSolidContactFlags(a5)
    beq.w  PlayerCollision_CheckLinkedVerticalThreePoint
    rts

PlayerCollision_ResolveCurrentPoint:
/*
 * Unrooted point resolver: no contact publication, fraction or velocity clear.
 * It preserves the same coordinate-frame contract as the active terrain probes.
 */
    move.w  recScreenX(a5), d0
    move.w  recScreenY(a5), d1
    jsr  MapCollision_QueryPointPreserveCoordinates
    beq.opt  PlayerCollisionResolvePoint_Return
    jsr  MapCollision_ResolveSurfaceOffset
    move.w  d0, recScreenX(a5)
    move.w  d1, recScreenY(a5)
PlayerCollisionResolvePoint_Return:
    rts

PlayerCollision_CheckHorizontalTwoPoint:
/*
 * Select one side from full X velocity, then prior right/left contact, then
 * HFlip (high byte bit 3). Probe center X before X +/-8, at bottom minus 4.
 * Resolve with the selected +/-8 radius even when the center probe hits.
 * A hit sets the selected side bit; neither path clears X velocity.
 */
    move.b  recPrimaryBoundsLocalBottom(a5), d1
    ext.w  d1
    add.w  recScreenY(a5), d1
    subq.w  #0x4, d1
    move.w  recScreenX(a5), d0
    tst.l  recMotionX(a5)
    bne.opt  PlayerCollisionHorizontal_ChooseDirection
    btst  #SolidContact_SubjectLeftBit, recSolidContactFlags(a5)
    bne.opt  PlayerCollisionHorizontal_ProbeLeft
    btst  #SolidContact_SubjectRightBit, recSolidContactFlags(a5)
    bne.opt  PlayerCollisionHorizontal_ProbeRight
    btst  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    bne.opt  PlayerCollisionHorizontal_ProbeLeft
PlayerCollisionHorizontal_ChooseDirection:
    bpl.opt  PlayerCollisionHorizontal_ProbeRight
PlayerCollisionHorizontal_ProbeLeft:
    move.w  #0xFFF8, d3
    jsr  MapCollision_QueryPreserve_KeepLowBit2Set
    bne.opt  PlayerCollisionHorizontal_LeftContact
    add.w  d3, d0
    jsr  MapCollision_QueryPreserve_KeepLowBit2Set
    beq.opt  PlayerCollisionHorizontal_Return
PlayerCollisionHorizontal_LeftContact:
    bset  #SolidContact_SubjectRightBit, recSolidContactFlags(a5)
PlayerCollisionHorizontal_ResolveContact:
    move.w  d2, playerHorizontalContactCode(a5)
    jsr  MapCollision_ResolveSurfaceOffset
    sub.w  d3, d0
    move.w  d0, recScreenX(a5)
    clr.w  recScreenXFraction(a5)
    rts
PlayerCollisionHorizontal_ProbeRight:
    move.w  #0x8, d3
    jsr  MapCollision_QueryPreserve_KeepLowBit2Clear
    bne.opt  PlayerCollisionHorizontal_RightContact
    add.w  d3, d0
    jsr  MapCollision_QueryPreserve_KeepLowBit2Clear
    beq.opt  PlayerCollisionHorizontal_Return
PlayerCollisionHorizontal_RightContact:
    bset  #SolidContact_SubjectLeftBit, recSolidContactFlags(a5)
    bra.s  PlayerCollisionHorizontal_ResolveContact
PlayerCollisionHorizontal_Return:
    rts
PlayerCollision_CheckHorizontalTwoPointEntry:
    bra.w  PlayerCollision_CheckHorizontalTwoPoint

PlayerCollision_CheckHorizontalSinglePoint:
    /* Unrooted single sample at X +/-8; uses the same side priority. */
    move.b  recPrimaryBoundsLocalBottom(a5), d1
    ext.w  d1
    add.w  recScreenY(a5), d1
    subq.w  #0x4, d1
    move.w  recScreenX(a5), d0
    tst.l  recMotionX(a5)
    bne.opt  PlayerCollisionSingleHorizontal_ChooseDirection
    btst  #SolidContact_SubjectLeftBit, recSolidContactFlags(a5)
    bne.opt  PlayerCollisionSingleHorizontal_ProbeLeft
    btst  #SolidContact_SubjectRightBit, recSolidContactFlags(a5)
    bne.opt  PlayerCollisionSingleHorizontal_ProbeRight
    btst  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    bne.opt  PlayerCollisionSingleHorizontal_ProbeLeft
PlayerCollisionSingleHorizontal_ChooseDirection:
    bpl.opt  PlayerCollisionSingleHorizontal_ProbeRight
PlayerCollisionSingleHorizontal_ProbeLeft:
    move.w  #0xFFF8, d3
    add.w  d3, d0
    jsr  MapCollision_QueryPreserve_KeepLowBit2Set
    beq.opt  PlayerCollisionSingleHorizontal_Return
    bset  #SolidContact_SubjectRightBit, recSolidContactFlags(a5)
PlayerCollisionSingleHorizontal_ResolveContact:
    move.w  d2, playerHorizontalContactCode(a5)
    jsr  MapCollision_ResolveSurfaceOffset
    sub.w  d3, d0
    move.w  d0, recScreenX(a5)
    clr.w  recScreenXFraction(a5)
    rts
PlayerCollisionSingleHorizontal_ProbeRight:
    move.w  #0x8, d3
    add.w  d3, d0
    jsr  MapCollision_QueryPreserve_KeepLowBit2Clear
    beq.opt  PlayerCollisionSingleHorizontal_Return
    bset  #SolidContact_SubjectLeftBit, recSolidContactFlags(a5)
    bra.s  PlayerCollisionSingleHorizontal_ResolveContact
PlayerCollisionSingleHorizontal_Return:
    rts
PlayerCollision_CheckLinkedHorizontal:
/*
 * The linked policy probes X +/-8 at top minus 10, then eight pixels lower.
 * Its first right hit snaps X without setting the right-contact bit; the
 * second right hit and both left hits publish their side. Keep this asymmetry.
 */
    move.b  recPrimaryBoundsLocalTop(a5), d1
    ext.w  d1
    add.w  recScreenY(a5), d1
    subi.w  #0xA, d1
    move.w  recScreenX(a5), d0
    tst.l  recMotionX(a5)
    bne.opt  PlayerCollisionLinkedHorizontal_ChooseDirection
    btst  #SolidContact_SubjectLeftBit, recSolidContactFlags(a5)
    bne.opt  PlayerCollisionLinkedHorizontal_ProbeLeft
    btst  #SolidContact_SubjectRightBit, recSolidContactFlags(a5)
    bne.opt  PlayerCollisionLinkedHorizontal_ProbeRight
    btst  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    bne.opt  PlayerCollisionLinkedHorizontal_ProbeLeft
PlayerCollisionLinkedHorizontal_ChooseDirection:
    bpl.opt  PlayerCollisionLinkedHorizontal_ProbeRight
PlayerCollisionLinkedHorizontal_ProbeLeft:
    move.w  #0xFFF8, d3
    add.w  d3, d0
    jsr  MapCollision_QueryPreserve_KeepLowBit2Set
    bne.opt  PlayerCollisionLinkedHorizontal_LeftContact
    addq.w  #0x8, d1
    jsr  MapCollision_QueryPreserve_KeepLowBit2Set
    beq.opt  PlayerCollisionLinkedHorizontal_Return
PlayerCollisionLinkedHorizontal_LeftContact:
    bset  #SolidContact_SubjectRightBit, recSolidContactFlags(a5)
PlayerCollisionLinkedHorizontal_ResolveContact:
    move.w  d2, playerHorizontalContactCode(a5)
    jsr  MapCollision_ResolveSurfaceOffset
    sub.w  d3, d0
    move.w  d0, recScreenX(a5)
    clr.w  recScreenXFraction(a5)
    rts
PlayerCollisionLinkedHorizontal_ProbeRight:
    move.w  #0x8, d3
    add.w  d3, d0
    jsr  MapCollision_QueryPreserve_KeepLowBit2Clear
    .if GH_FIX_HANG_WALL_CONTACT
    /* Fix: an upper-probe hit records the wall contact like a lower-probe hit;
     * the original resolved the position without setting the contact bit. */
    bne.s  PlayerCollisionLinkedHorizontal_RightContact
    .else
    bne.s  PlayerCollisionLinkedHorizontal_ResolveContact
    .endif
    addq.w  #0x8, d1
    jsr  MapCollision_QueryPreserve_KeepLowBit2Clear
    beq.opt  PlayerCollisionLinkedHorizontal_Return
PlayerCollisionLinkedHorizontal_RightContact:
    bset  #SolidContact_SubjectLeftBit, recSolidContactFlags(a5)
    bra.s  PlayerCollisionLinkedHorizontal_ResolveContact
PlayerCollisionLinkedHorizontal_Return:
    rts
PlayerCollision_CheckSupportThreePoint:
/*
 * Support probes at bottom -8, bottom, bottom +8; first accepted type wins.
 * Types $20..$3F snap Y and clear its fraction. $60 instead increments integer
 * Y once, retaining the fraction and velocity. Both publish lower contact.
 */
    move.w  recScreenX(a5), d0
    move.w  recScreenY(a5), d1
    move.b  recPrimaryBoundsLocalBottom(a5), d3
    ext.w  d3
    add.w  d3, d1
    subq.w  #0x8, d1
    jsr  MapCollision_QueryPreserve_Keep20Plus
    bne.opt  PlayerCollisionSupportThreePoint_Hit
    addq.w  #0x8, d1
    jsr  MapCollision_QueryPreserve_Keep20Plus
    bne.opt  PlayerCollisionSupportThreePoint_Hit
    addq.w  #0x8, d1
    jsr  MapCollision_QueryPreserve_Keep20Plus
    beq.opt  PlayerCollisionSupportThreePoint_Return
PlayerCollisionSupportThreePoint_Hit:
    bset  #SolidContact_SubjectAboveBit, recSolidContactFlags(a5)
    move.w  d2, playerSurfaceContact(a5)
    cmpi.w  #0x60, d2
    beq.opt  PlayerCollision_NudgeDown
    jsr  MapCollision_ResolveSurfaceOffset
    sub.w  d3, d1
    move.w  d1, recScreenY(a5)
    clr.w  recScreenYFraction(a5)
PlayerCollisionSupportThreePoint_Return:
    rts
PlayerCollision_NudgeDown:
    /* This player path bypasses the map resolver's frame-parity treatment. */
    addq.w  #0x1, recScreenY(a5)
    rts
PlayerCollision_CheckSupportTwoPoint:
/*
 * Two-sample form of the support probe.
 */
    move.w  recScreenX(a5), d0
    move.w  recScreenY(a5), d1
    move.b  recPrimaryBoundsLocalBottom(a5), d3
    ext.w  d3
    add.w  d3, d1
    subq.w  #0x4, d1
    jsr  MapCollision_QueryPreserve_Keep20Plus
    bne.opt  PlayerCollisionSupportTwoPoint_Hit
    addq.w  #0x8, d1
    jsr  MapCollision_QueryPreserve_Keep20Plus
    beq.opt  PlayerCollisionSupportTwoPoint_Return
PlayerCollisionSupportTwoPoint_Hit:
    bset  #SolidContact_SubjectAboveBit, recSolidContactFlags(a5)
    move.w  d2, playerSurfaceContact(a5)
    cmpi.w  #0x60, d2
    beq.s  PlayerCollision_NudgeDown
    jsr  MapCollision_ResolveSurfaceOffset
    sub.w  d3, d1
    move.w  d1, recScreenY(a5)
    clr.w  recScreenYFraction(a5)
PlayerCollisionSupportTwoPoint_Return:
    rts
PlayerCollision_CheckSupportOnePoint:
/*
 * Single-sample form of the support probe.
 */
    move.w  recScreenX(a5), d0
    move.w  recScreenY(a5), d1
    move.b  recPrimaryBoundsLocalBottom(a5), d3
    ext.w  d3
    add.w  d3, d1
    jsr  MapCollision_QueryPreserve_Keep20Plus
    beq.opt  PlayerCollisionSupportOnePoint_Return
    bset  #SolidContact_SubjectAboveBit, recSolidContactFlags(a5)
    move.w  d2, playerSurfaceContact(a5)
    cmpi.w  #0x60, d2
    beq.s  PlayerCollision_NudgeDown
    jsr  MapCollision_ResolveSurfaceOffset
    sub.w  d3, d1
    move.w  d1, recScreenY(a5)
    clr.w  recScreenYFraction(a5)
PlayerCollisionSupportOnePoint_Return:
    rts
PlayerCollision_CheckVerticalObstruction:
/*
 * A vertical obstruction clears vertical motion $1C and sets $47.0.
 */
    move.w  recScreenX(a5), d0
    move.w  recScreenY(a5), d1
    move.b  recPrimaryBoundsLocalTop(a5), d3
    ext.w  d3
    add.w  d3, d1
    jsr  MapCollision_QueryPreserve_Keep28To2F
    beq.opt  PlayerCollisionVerticalObstruction_Return
    bset  #SolidContact_SubjectBelowBit, recSolidContactFlags(a5)
    jsr  MapCollision_ResolveSurfaceOffset
    sub.w  d3, d1
    move.w  d1, recScreenY(a5)
    clr.w  recScreenYFraction(a5)
    clr.l  recMotionY(a5)
PlayerCollisionVerticalObstruction_Return:
    rts
PlayerCollision_CheckLinkedVerticalThreePoint:
/*
 * When no lower contact exists, probe top -2, -10, -18 in that order for
 * $20..$37. Publish a surface and snap Y, but set no ceiling/support flag
 * and retain Y velocity; the origin correction always uses top minus 10.
 */
    move.w  recScreenX(a5), d0
    move.w  recScreenY(a5), d1
    move.b  recPrimaryBoundsLocalTop(a5), d3
    ext.w  d3
    subi.w  #0xA, d3
    add.w  d3, d1
    addq.w  #0x8, d1
    jsr  MapCollision_QueryPreserve_Keep20To37
    bne.opt  PlayerCollisionLinkedVertical_Hit
    subq.w  #0x8, d1
    jsr  MapCollision_QueryPreserve_Keep20To37
    bne.opt  PlayerCollisionLinkedVertical_Hit
    subq.w  #0x8, d1
    jsr  MapCollision_QueryPreserve_Keep20To37
    beq.opt  PlayerCollisionLinkedVertical_Return
PlayerCollisionLinkedVertical_Hit:
    move.w  d2, playerSurfaceContact(a5)
    jsr  MapCollision_ResolveSurfaceOffset
    sub.w  d3, d1
    move.w  d1, recScreenY(a5)
    clr.w  recScreenYFraction(a5)
PlayerCollisionLinkedVertical_Return:
    rts
PlayerCollision_CheckAirborneVerticalOnePoint:
/*
 * Up-held descending fallback: sample top minus 10 for $20..$37. Like the
 * linked form, it publishes no contact flag and retains Y velocity.
 */
    move.w  recScreenX(a5), d0
    move.w  recScreenY(a5), d1
    move.b  recPrimaryBoundsLocalTop(a5), d3
    ext.w  d3
    subi.w  #0xA, d3
    add.w  d3, d1
    jsr  MapCollision_QueryPreserve_Keep20To37
    beq.opt  PlayerCollisionAirborneVertical_Return
    move.w  d2, playerSurfaceContact(a5)
    jsr  MapCollision_ResolveSurfaceOffset
    sub.w  d3, d1
    move.w  d1, recScreenY(a5)
    clr.w  recScreenYFraction(a5)
PlayerCollisionAirborneVertical_Return:
    rts

/*
 * Player-specific response to solid object contacts.
 *
 * ObjectCollision_RunCustomSolidCallback enters here with A5 = player and
 * A4 = contacted solid object.  The phase selector in player word $04 uses
 * the same 43-phase grouping as the map-collision dispatcher at $01212A.
 * Object byte $46 enables individual faces and changes one-way/platform
 * tests.  Successful contacts set player bits $47.0-$47.3, reciprocal object
 * bits $47.4-$47.7, and surface identifiers in playerSurfaceContact(a5) and
 * playerHorizontalContactCode(a5).
 */

/*
 * Player bounds mode 4: expand vertical bounds and use an eight-pixel X radius.
 * @input A5 player record with current primary box
 * @output D0.w top minus 18, wrapped
 * @output D1.w bottom plus 8, wrapped
 * @output D2.w center X minus 8, wrapped
 * @output D3.w center X plus 8, wrapped
 * @note High register words survive; CCR/X follow final ADDQ.W
 */
PlayerSolidContact_LoadCustomBounds:
    move.w  recPrimaryBoundsTop(a5), d0
    subi.w  #0x12, d0
    move.w  recPrimaryBoundsBottom(a5), d1
    addq.w  #0x8, d1
    move.w  recScreenX(a5), d2
    move.w  recScreenX(a5), d3
    subq.w  #0x8, d2
    addq.w  #0x8, d3
    rts
/*
 * Run the standard player's phase-selected solid response. A nonzero record
 * set suppresses all face handling; the engine still marks broad-phase overlap.
 * @input A5 player record; standard state offsets 0,4,...,A8 are unchecked
 * @input A4 solid record with secondary box and enabled-face mask
 * @trash D0 A0
 * @effect accepted faces snap position/fractions and publish reciprocal contacts
 * @effect vertical support replaces queued platform motion; ceiling clears Y motion
 * @note A4/A5/A6 retained; CCR/X path-dependent, no Boolean contact result
 */
PlayerSolidContact_Dispatch:
    move.w  PlayerRecordTypeTableOffset.w, d0
    beq.opt  PlayerSolidContact_DispatchByPhase
    rts
PlayerSolidContact_DispatchByPhase:
    move.w  playerState(a5), d0
    asr.w  #0x1, d0
    lea.l  PlayerSolidContactPhasePolicyTable(pc, d0.w), a0
    adda.w  (a0), a0
    jmp  (a0)

PlayerSolidContactPhasePolicyTable:
PlayerSolidContactPhasePolicyTable.phase00:	dc.w	PlayerSolidContactPolicy_NoUpdate-PlayerSolidContactPhasePolicyTable.phase00
PlayerSolidContactPhasePolicyTable.phase04:	dc.w	PlayerSolidContactPolicy_FullSurface-PlayerSolidContactPhasePolicyTable.phase04
PlayerSolidContactPhasePolicyTable.phase08:	dc.w	PlayerSolidContactPolicy_FullSurface-PlayerSolidContactPhasePolicyTable.phase08
PlayerSolidContactPhasePolicyTable.phase0C:	dc.w	PlayerSolidContactPolicy_FullSurface-PlayerSolidContactPhasePolicyTable.phase0C
PlayerSolidContactPhasePolicyTable.phase10:	dc.w	PlayerSolidContactPolicy_FullSurface-PlayerSolidContactPhasePolicyTable.phase10
PlayerSolidContactPhasePolicyTable.phase14:	dc.w	PlayerSolidContactPolicy_FullSurface-PlayerSolidContactPhasePolicyTable.phase14
PlayerSolidContactPhasePolicyTable.phase18:	dc.w	PlayerSolidContactPolicy_Airborne-PlayerSolidContactPhasePolicyTable.phase18
PlayerSolidContactPhasePolicyTable.phase1C:	dc.w	PlayerSolidContactPolicy_Airborne-PlayerSolidContactPhasePolicyTable.phase1C
PlayerSolidContactPhasePolicyTable.phase20:	dc.w	PlayerSolidContactPolicy_Airborne-PlayerSolidContactPhasePolicyTable.phase20
PlayerSolidContactPhasePolicyTable.phase24:	dc.w	PlayerSolidContactPolicy_Airborne-PlayerSolidContactPhasePolicyTable.phase24
PlayerSolidContactPhasePolicyTable.phase28:	dc.w	PlayerSolidContactPolicy_Airborne-PlayerSolidContactPhasePolicyTable.phase28
PlayerSolidContactPhasePolicyTable.phase2C:	dc.w	PlayerSolidContactPolicy_FullSurface-PlayerSolidContactPhasePolicyTable.phase2C
PlayerSolidContactPhasePolicyTable.phase30:	dc.w	PlayerSolidContactPolicy_AirborneSimple-PlayerSolidContactPhasePolicyTable.phase30
PlayerSolidContactPhasePolicyTable.phase34:	dc.w	PlayerSolidContactPolicy_Airborne-PlayerSolidContactPhasePolicyTable.phase34
PlayerSolidContactPhasePolicyTable.phase38:	dc.w	PlayerSolidContactPolicy_FullSurface-PlayerSolidContactPhasePolicyTable.phase38
PlayerSolidContactPhasePolicyTable.phase3C:	dc.w	PlayerSolidContactPolicy_Linked-PlayerSolidContactPhasePolicyTable.phase3C
PlayerSolidContactPhasePolicyTable.phase40:	dc.w	PlayerSolidContactPolicy_Linked-PlayerSolidContactPhasePolicyTable.phase40
PlayerSolidContactPhasePolicyTable.phase44:	dc.w	PlayerSolidContactPolicy_Linked-PlayerSolidContactPhasePolicyTable.phase44
PlayerSolidContactPhasePolicyTable.phase48:	dc.w	PlayerSolidContactPolicy_FullSurface-PlayerSolidContactPhasePolicyTable.phase48
PlayerSolidContactPhasePolicyTable.phase4C:	dc.w	PlayerSolidContactPolicy_FullSurface-PlayerSolidContactPhasePolicyTable.phase4C
PlayerSolidContactPhasePolicyTable.phase50:	dc.w	PlayerSolidContactPolicy_NoUpdate-PlayerSolidContactPhasePolicyTable.phase50
PlayerSolidContactPhasePolicyTable.phase54:	dc.w	PlayerSolidContactPolicy_NoUpdate-PlayerSolidContactPhasePolicyTable.phase54
PlayerSolidContactPhasePolicyTable.phase58:	dc.w	PlayerSolidContactPolicy_Airborne-PlayerSolidContactPhasePolicyTable.phase58
PlayerSolidContactPhasePolicyTable.phase5C:	dc.w	PlayerSolidContactPolicy_AirborneSimple-PlayerSolidContactPhasePolicyTable.phase5C
PlayerSolidContactPhasePolicyTable.phase60:	dc.w	PlayerSolidContactPolicy_FullSurface-PlayerSolidContactPhasePolicyTable.phase60
PlayerSolidContactPhasePolicyTable.phase64:	dc.w	PlayerSolidContactPolicy_NoUpdate-PlayerSolidContactPhasePolicyTable.phase64
PlayerSolidContactPhasePolicyTable.phase68:	dc.w	PlayerSolidContactPolicy_NoUpdate-PlayerSolidContactPhasePolicyTable.phase68
PlayerSolidContactPhasePolicyTable.phase6C:	dc.w	PlayerSolidContactPolicy_FullSurface-PlayerSolidContactPhasePolicyTable.phase6C
PlayerSolidContactPhasePolicyTable.phase70:	dc.w	PlayerSolidContactPolicy_NoUpdate-PlayerSolidContactPhasePolicyTable.phase70
PlayerSolidContactPhasePolicyTable.phase74:	dc.w	PlayerSolidContactPolicy_Airborne-PlayerSolidContactPhasePolicyTable.phase74
PlayerSolidContactPhasePolicyTable.phase78:	dc.w	PlayerSolidContactPolicy_FullSurface-PlayerSolidContactPhasePolicyTable.phase78
PlayerSolidContactPhasePolicyTable.phase7C:	dc.w	PlayerSolidContactPolicy_Airborne-PlayerSolidContactPhasePolicyTable.phase7C
PlayerSolidContactPhasePolicyTable.phase80:	dc.w	PlayerSolidContactPolicy_FullSurface-PlayerSolidContactPhasePolicyTable.phase80
PlayerSolidContactPhasePolicyTable.phase84:	dc.w	PlayerSolidContactPolicy_FullSurface-PlayerSolidContactPhasePolicyTable.phase84
PlayerSolidContactPhasePolicyTable.phase88:	dc.w	PlayerSolidContactPolicy_AirborneSimple-PlayerSolidContactPhasePolicyTable.phase88
PlayerSolidContactPhasePolicyTable.phase8C:	dc.w	PlayerSolidContactPolicy_Linked-PlayerSolidContactPhasePolicyTable.phase8C
PlayerSolidContactPhasePolicyTable.phase90:	dc.w	PlayerSolidContactPolicy_FullSurface-PlayerSolidContactPhasePolicyTable.phase90
PlayerSolidContactPhasePolicyTable.phase94:	dc.w	PlayerSolidContactPolicy_FullSurface-PlayerSolidContactPhasePolicyTable.phase94
PlayerSolidContactPhasePolicyTable.phase98:	dc.w	PlayerSolidContactPolicy_FullSurface-PlayerSolidContactPhasePolicyTable.phase98
PlayerSolidContactPhasePolicyTable.surfaceInputProtocol:	dc.w	PlayerSolidContactPolicy_FullSurface-PlayerSolidContactPhasePolicyTable.surfaceInputProtocol
PlayerSolidContactPhasePolicyTable.directionReversalBurst:	dc.w	PlayerSolidContactPolicy_FullSurface-PlayerSolidContactPhasePolicyTable.directionReversalBurst
PlayerSolidContactPhasePolicyTable.phaseA4:	dc.w	PlayerSolidContactPolicy_AirborneSimple-PlayerSolidContactPhasePolicyTable.phaseA4
PlayerSolidContactPhasePolicyTable.phaseA8:	dc.w	PlayerSolidContactPolicy_NoUpdate-PlayerSolidContactPhasePolicyTable.phaseA8

PlayerSolidContactPolicy_NoUpdate:
    rts
PlayerSolidContactPolicy_FullSurface:
/*
 * Resolve horizontal, floor/platform, and ceiling faces.
 */
    bsr.opt  PlayerSolidContact_ResolveHorizontal
    bsr.w  PlayerSolidContact_ResolvePlatformTop
    bra.w  PlayerSolidContact_ResolveCeiling
PlayerSolidContactPolicy_Airborne:
    bsr.opt  PlayerSolidContact_ResolveHorizontal
    tst.w  recMotionY(a5)
    bmi.w  PlayerSolidContact_ResolveCeiling
    bsr.w  PlayerSolidContact_ResolvePlatformTop
    btst  #SolidContact_SubjectAboveBit, recSolidContactFlags(a5)
    bne.opt  PlayerSolidContactAirborne_Return
    btst  #PadButton_UpBit, playerHeldInput(a5)
    beq.opt  PlayerSolidContactAirborne_Return
    bra.w  PlayerSolidContact_ResolveLinkedVertical
PlayerSolidContactAirborne_Return:
    rts
PlayerSolidContactPolicy_AirborneSimple:
    bsr.opt  PlayerSolidContact_ResolveHorizontal
    tst.w  recMotionY(a5)
    bmi.w  PlayerSolidContact_ResolveCeiling
    bra.w  PlayerSolidContact_ResolvePlatformTop
PlayerSolidContactPolicy_Linked:
    bsr.opt  PlayerSolidContact_ResolveHorizontal
    bsr.w  PlayerSolidContact_ResolvePlatformTop
    tst.w  playerSurfaceContact(a5)
    beq.w  PlayerSolidContact_ResolveLinkedVertical
    rts
PlayerSolidContact_ResolveHorizontal:
/*
 * Snap the player to an enabled left/right face.  playerHorizontalContactCode(a5)
 * records $18 or $1C
 * to distinguish the contacted side for the player phase handlers.
 */
    tst.b  recSolidSideMask(a4)
    bpl.w  PlayerSolidContactHorizontal_Return
    btst  #SolidFace_TopBit, recSolidSideMask(a4)
    bne.opt  PlayerSolidContactHorizontal_CheckVerticalOverlap
    btst  #SolidFace_BottomBit, recSolidSideMask(a4)
    bne.opt  PlayerSolidContactHorizontal_CheckVerticalOverlap
    btst  #SolidFace_RightBit, recSolidSideMask(a4)
    beq.opt  PlayerSolidContactHorizontal_ResolveLeftFace
    btst  #SolidFace_LeftBit, recSolidSideMask(a4)
    beq.opt  PlayerSolidContactHorizontal_ResolveRightFace
    move.w  recScreenX(a5), d0
    cmp.w  recScreenX(a4), d0
    bge.opt  PlayerSolidContactHorizontal_ResolveRightFace
    bra.opt  PlayerSolidContactHorizontal_ResolveLeftFace
PlayerSolidContactHorizontal_CheckVerticalOverlap:
    move.b  recPrimaryBoundsLocalBottom(a5), d0
    ext.w  d0
    add.w  recScreenY(a5), d0
    cmp.w  recSecondaryBoundsTop(a4), d0
    ble.opt  PlayerSolidContactHorizontal_Return
    move.b  recPrimaryBoundsLocalTop(a5), d0
    ext.w  d0
    add.w  recScreenY(a5), d0
    subi.w  #0xA, d0
    cmp.w  recSecondaryBoundsBottom(a4), d0
    bge.opt  PlayerSolidContactHorizontal_Return
    move.w  recScreenX(a5), d0
    cmp.w  recSecondaryBoundsRight(a4), d0
    bgt.opt  PlayerSolidContactHorizontal_ResolveRightFace
    cmp.w  recSecondaryBoundsLeft(a4), d0
    bge.opt  PlayerSolidContactHorizontal_Return
PlayerSolidContactHorizontal_ResolveLeftFace:
    btst  #SolidFace_LeftBit, recSolidSideMask(a4)
    beq.opt  PlayerSolidContactHorizontal_Return
    move.w  recSecondaryBoundsLeft(a4), d0
    subq.w  #0x8, d0
    move.w  d0, recScreenX(a5)
    clr.w  recScreenXFraction(a5)
    bset  #SolidContact_SubjectLeftBit, recSolidContactFlags(a5)
    bset  #SolidContact_TargetLeftBit, recSolidContactFlags(a4)
    move.w  #0x18, playerHorizontalContactCode(a5)
    rts
PlayerSolidContactHorizontal_ResolveRightFace:
    btst  #SolidFace_RightBit, recSolidSideMask(a4)
    beq.opt  PlayerSolidContactHorizontal_Return
    move.w  recSecondaryBoundsRight(a4), d0
    addq.w  #0x8, d0
    move.w  d0, recScreenX(a5)
    clr.w  recScreenXFraction(a5)
    bset  #SolidContact_SubjectRightBit, recSolidContactFlags(a5)
    bset  #SolidContact_TargetRightBit, recSolidContactFlags(a4)
    move.w  #0x1C, playerHorizontalContactCode(a5)
PlayerSolidContactHorizontal_Return:
    rts
PlayerSolidContact_ResolvePlatformTop:
/*
 * Accept a narrow crossing of the object's top edge, inherit its 16.16
 * motion into $B0/$B4, and mark the player as supported.
 */
    btst  #SolidFace_TopBit, recSolidSideMask(a4)
    beq.w  PlayerSolidContactPlatform_Return
    move.w  recScreenX(a5), d0
    cmp.w  recSecondaryBoundsRight(a4), d0
    bgt.w  PlayerSolidContactPlatform_Return
    cmp.w  recSecondaryBoundsLeft(a4), d0
    blt.w  PlayerSolidContactPlatform_Return
    tst.b  recSolidSideMask(a4)
    bmi.opt  PlayerSolidContactPlatform_CheckSolidTop
    move.b  recPrimaryBoundsLocalBottom(a5), d0
    ext.w  d0
    add.w  recScreenY(a5), d0
    addq.w  #0x4, d0
    sub.w  recSecondaryBoundsTop(a4), d0
    cmpi.w  #0x8, d0
    bcc.opt  PlayerSolidContactPlatform_Return
    move.w  #PlayerSurface_Platform, playerSurfaceContact(a5)
    bra.opt  PlayerSolidContactPlatform_SnapToTop
PlayerSolidContactPlatform_CheckSolidTop:
    move.b  recPrimaryBoundsLocalBottom(a5), d0
    ext.w  d0
    add.w  recScreenY(a5), d0
    addq.w  #0x4, d0
    sub.w  recSecondaryBoundsTop(a4), d0
    bmi.opt  PlayerSolidContactPlatform_Return
    btst  #SolidFace_BottomBit, recSolidSideMask(a4)
    beq.opt  PlayerSolidContactPlatform_UseSolidSurface
    move.w  recScreenY(a5), d0
    cmp.w  recScreenY(a4), d0
    bgt.opt  PlayerSolidContactPlatform_Return
PlayerSolidContactPlatform_UseSolidSurface:
    move.w  #PlayerSurface_Solid, playerSurfaceContact(a5)
PlayerSolidContactPlatform_SnapToTop:
    move.b  recPrimaryBoundsLocalBottom(a5), d0
    ext.w  d0
    neg.w  d0
    add.w  recSecondaryBoundsTop(a4), d0
    move.w  d0, recScreenY(a5)
    clr.w  recScreenYFraction(a5)
    bset  #SolidContact_SubjectAboveBit, recSolidContactFlags(a5)
    bset  #SolidContact_TargetTopBit, recSolidContactFlags(a4)
    move.l  recMotionX(a4), playerQueuedMotionX(a5)
    move.l  recMotionY(a4), playerQueuedMotionY(a5)
    btst  #RecControl_CameraLinkedBit, recRenderState(a4)
    bne.opt  PlayerSolidContactPlatform_Return
    bset  #CollisionPolicy_SkipLinkedCompensationBit, recCollisionPolicy(a5)
PlayerSolidContactPlatform_Return:
    rts
PlayerSolidContact_ResolveCeiling:
/*
 * Resolve the enabled lower face and cancel vertical velocity.
 */
    tst.b  recSolidSideMask(a4)
    bpl.opt  PlayerSolidContactCeiling_Return
    btst  #SolidFace_BottomBit, recSolidSideMask(a4)
    beq.opt  PlayerSolidContactCeiling_Return
    move.w  recScreenX(a5), d0
    cmp.w  recSecondaryBoundsRight(a4), d0
    bgt.opt  PlayerSolidContactCeiling_Return
    cmp.w  recSecondaryBoundsLeft(a4), d0
    blt.opt  PlayerSolidContactCeiling_Return
    btst  #SolidFace_TopBit, recSolidSideMask(a4)
    beq.opt  PlayerSolidContactCeiling_Snap
    move.b  recPrimaryBoundsLocalTop(a5), d0
    ext.w  d0
    add.w  recScreenY(a5), d0
    sub.w  recSecondaryBoundsBottom(a4), d0
    cmpi.w  #0xFFF8, d0
    bcs.opt  PlayerSolidContactCeiling_Return
PlayerSolidContactCeiling_Snap:
    move.b  recPrimaryBoundsLocalTop(a5), d0
    ext.w  d0
    neg.w  d0
    add.w  recSecondaryBoundsBottom(a4), d0
    move.w  d0, recScreenY(a5)
    clr.w  recScreenYFraction(a5)
    bset  #SolidContact_SubjectBelowBit, recSolidContactFlags(a5)
    bset  #SolidContact_TargetBottomBit, recSolidContactFlags(a4)
    clr.l  recMotionY(a5)
PlayerSolidContactCeiling_Return:
    rts
PlayerSolidContact_ResolveLinkedVertical:
/*
 * Linked player phases also accept the object's upper or lower vertical
 * edge and record the resulting surface code in $82.
 */
    move.w  recScreenX(a5), d0
    cmp.w  recSecondaryBoundsRight(a4), d0
    bgt.w  PlayerSolidContact_Return
    cmp.w  recSecondaryBoundsLeft(a4), d0
    blt.w  PlayerSolidContact_Return
    tst.b  recSolidSideMask(a4)
    bmi.opt  PlayerSolidContactLinked_TryLowerEdge
    btst  #SolidFace_TopBit, recSolidSideMask(a4)
    beq.opt  PlayerSolidContactLinked_TryLowerEdge
    move.b  recPrimaryBoundsLocalTop(a5), d0
    ext.w  d0
    add.w  recScreenY(a5), d0
    subi.w  #0xA, d0
    addq.w  #0x4, d0
    sub.w  recSecondaryBoundsTop(a4), d0
    cmpi.w  #0x8, d0
    bcs.opt  PlayerSolidContactLinked_ResolveUpperEdge
PlayerSolidContactLinked_TryLowerEdge:
    btst  #SolidFace_BottomBit, recSolidSideMask(a4)
    beq.w  PlayerSolidContact_Return
    move.b  recPrimaryBoundsLocalTop(a5), d0
    ext.w  d0
    add.w  recScreenY(a5), d0
    subi.w  #0xA, d0
    addq.w  #0x4, d0
    sub.w  recSecondaryBoundsBottom(a4), d0
    cmpi.w  #0x8, d0
    bcc.w  PlayerSolidContact_Return
    move.b  recPrimaryBoundsLocalTop(a5), d0
    ext.w  d0
    neg.w  d0
    add.w  recSecondaryBoundsBottom(a4), d0
    addi.w  #0xA, d0
    move.w  d0, recScreenY(a5)
    clr.w  recScreenYFraction(a5)
    move.l  recMotionX(a4), playerQueuedMotionX(a5)
    move.l  recMotionY(a4), playerQueuedMotionY(a5)
    btst  #RecControl_CameraLinkedBit, recRenderState(a4)
    bne.opt  PlayerSolidContactLinked_SelectLowerSurface
    bset  #CollisionPolicy_SkipLinkedCompensationBit, recCollisionPolicy(a5)
PlayerSolidContactLinked_SelectLowerSurface:
    tst.b  recSolidSideMask(a4)
    bpl.opt  PlayerSolidContactLinked_UseLowerSurface20
    move.w  #PlayerSurface_LowerFullResponse, playerSurfaceContact(a5)
    rts
PlayerSolidContactLinked_UseLowerSurface20:
    move.w  #PlayerSurface_Lower, playerSurfaceContact(a5)
    rts
PlayerSolidContactLinked_ResolveUpperEdge:
    move.b  recPrimaryBoundsLocalTop(a5), d0
    ext.w  d0
    neg.w  d0
    add.w  recSecondaryBoundsTop(a4), d0
    addi.w  #0xA, d0
    move.w  d0, recScreenY(a5)
    clr.w  recScreenYFraction(a5)
    move.l  recMotionX(a4), playerQueuedMotionX(a5)
    move.l  recMotionY(a4), playerQueuedMotionY(a5)
    btst  #RecControl_CameraLinkedBit, recRenderState(a4)
    bne.opt  PlayerSolidContactLinked_UseUpperSurface30
    bset  #CollisionPolicy_SkipLinkedCompensationBit, recCollisionPolicy(a5)
PlayerSolidContactLinked_UseUpperSurface30:
    move.w  #PlayerSurface_Platform, playerSurfaceContact(a5)
PlayerSolidContact_Return:
    rts

/*
 * Shared player helpers for aiming, transient effect records, facing,
 * playfield limits, and attack damage.
 *
 * Input byte $69 uses its low nibble as Up/Down/Left/Right.  The aiming and
 * animation tables below preserve the game's exact direction encodings.
 * playerBoundarySurfaceFlags(a5) controls the two playfield-limit axes through
 * bits 0/1; its sign is also consumed by the surface pose and effect gates.
 */

/*
 * Fresh B plus any nonzero direction arms mutual-contact list 7, writes +AC
 * direction and the secondary contact bounds. This does not set weapon aim.
 * @input A5 player; pressed B and held direction nibble
 * @trash D0
 * @effect contact membership/angle/bounds only on a fresh directional attempt
 * @note Z=0 armed, Z=1 no attempt; armed MOVE.L leaves N=1,V=C=X=0.
 *       Other GP/D0 high word retained. Opposing-direction masks still arm.
 */
PlayerContact_TryArmDirectionalAttempt:
    btst  #PadButton_BBit, playerPressedInput(a5)
    beq.opt  PlayerAttackDirectionalAim_Return
    move.b  playerHeldInput(a5), d0
    andi.w  #PadButton_DirectionMask, d0
    beq.opt  PlayerAttackDirectionalAim_Return
    asl.w  #0x1, d0
    move.w  PlayerAttack_DirectionAngleTable(pc, d0.w), playerAttackDirectionAngle(a5)
    bset  #CollisionList7Bit, recCollisionMembership(a5)
    move.l  #PlayerContactAttempt_Bounds, recSecondaryBoundsLocalTop(a5)
PlayerAttackDirectionalAim_Return:
    rts

PlayerAttack_DirectionAngleTable:
/*
 * Indices are UDLR masks. $0000 points right, then quarter turns advance
 * clockwise: down $4000, left $8000, up $C000.
 */
    .2byte  0x0000,0xC000,0x4000,0x0000,0x8000,0xA000,0x6000,0x0000
    .2byte  0x0000,0xE000,0x2000,0x0000,0x0000,0x0000,0x0000,0x0000

PlayerEffect_TrySpawnAlternateImpactMarkEvery4Frames:
/*
 * Allocate from the current player's auxiliary pool every fourth frame.
 */
    tst.b  playerBoundarySurfaceFlags(a5)
    bmi.opt  PlayerEffectAlternateImpactMarkEvery4Frames_Return
    move.w  SceneFrameCounter.w, d0
    andi.w  #0x3, d0
    bne.opt  PlayerEffectAlternateImpactMarkEvery4Frames_Return
    jsr  PlayerAuxiliaryRecordPool_FindFree.l
    bne.opt  PlayerEffectAlternateImpactMarkEvery4Frames_Return
    bsr.opt  PlayerEffect_InitializeAlternateImpactMark
    addi.w  #0x10, recScreenY(a0)
PlayerEffectAlternateImpactMarkEvery4Frames_Return:
    rts
PlayerEffect_TrySpawnAlternateImpactMarkForPose:
/*
 * Surface classes 8..12 use the alternate mark every eighth scene frame;
 * class 8 offsets left six pixels, the others right. Negative boundary flags
 * or a full auxiliary pool suppress allocation without changing state work.
 */
    move.w  playerSurfaceSideClass(a5), d0
    cmpi.w  #0x8, d0
    blt.opt  PlayerEffectAlternateImpactMarkPose_Return
    cmpi.w  #0xC, d0
    bgt.opt  PlayerEffectAlternateImpactMarkPose_Return
    tst.b  playerBoundarySurfaceFlags(a5)
    bmi.opt  PlayerEffectAlternateImpactMarkPose_Return
    move.w  SceneFrameCounter.w, d0
    andi.w  #0x7, d0
    bne.opt  PlayerEffectAlternateImpactMarkPose_Return
    jsr  PlayerAuxiliaryRecordPool_FindFree.l
    bne.opt  PlayerEffectAlternateImpactMarkPose_Return
    bsr.opt  PlayerEffect_InitializeAlternateImpactMark
    addi.w  #0x10, recScreenY(a0)
    cmpi.w  #0x8, playerSurfaceSideClass(a5)
    bne.opt  PlayerEffectAlternateImpactMarkPose_OffsetRight
    subq.w  #0x6, recScreenX(a0)
    rts
PlayerEffectAlternateImpactMarkPose_OffsetRight:
    addq.w  #0x6, recScreenX(a0)
PlayerEffectAlternateImpactMarkPose_Return:
    rts
PlayerEffect_InitializeAlternateImpactMark:
/*
 * A0 is the free $60-byte record returned by the auxiliary allocator.
 */
    move.w  #ObjectSelector_ProjectileImpactMarkAlternateScript, recType(a0)
    clr.w  PlayerImpactMark_LifecyclePhase(a0)
    move.w  recScreenX(a5), recScreenX(a0)
    move.w  recScreenY(a5), recScreenY(a0)
    clr.l  recMotionX(a0)
    move.l  #-0x8000, recMotionY(a0)
    move.w  #RecControl_RenderMovingCameraCulled, recRenderState(a0)
    move.b  recRenderPriorityBucket(a5), recRenderPriorityBucket(a0)
    move.w  recTileAttributes(a5), recTileAttributes(a0)
    clr.b  recCollisionMembership(a0)
    rts
PlayerEffect_TrySpawnSharedImpactMark:
/*
 * The negative playerBoundarySurfaceFlags(a5) branch creates the shared impact-mark record at the
 * player's lower extent with a small signed random vertical velocity.
 */
    tst.b  playerBoundarySurfaceFlags(a5)
    bpl.opt  PlayerEffectSharedImpactMark_Return
    tst.w  playerSurfaceContact(a5)
    beq.opt  PlayerEffectSharedImpactMark_Return
    move.w  SceneFrameCounter.w, d0
    andi.w  #0x3, d0
    bne.opt  PlayerEffectSharedImpactMark_Return
    jsr  PlayerAuxiliaryRecordPool_FindFree.l
    bne.opt  PlayerEffectSharedImpactMark_Return
    move.w  #ObjectSelector_ProjectileImpactMarkSharedScript, recType(a0)
    clr.w  PlayerImpactMark_LifecyclePhase(a0)
    move.w  recScreenX(a5), recScreenX(a0)
    move.w  recScreenY(a5), recScreenY(a0)
    clr.l  recMotionX(a0)
    move.w  #RecControl_RenderMovingCameraCulled, recRenderState(a0)
    move.b  #0xB0, recRenderPriorityBucket(a0)
    clr.b  recCollisionMembership(a0)
    jsr  Random_Next.l
    andi.l  #0xFFFF, d0
    lsl.l  #0x2, d0
    subi.l  #0x20000, d0
    move.l  d0, recMotionY(a0)
    move.b  recPrimaryBoundsLocalBottom(a5), d0
    ext.w  d0
    add.w  d0, recScreenY(a0)
PlayerEffectSharedImpactMark_Return:
    rts
/*
 * @input A5 player; held direction nibble, surface class and current HFlip
 * @trash D0
 * @effect update facing/turn byte, seed input angle from facing, then apply
 *         a valid direction-table angle; invalid combinations keep the seed
 * @note D0 high word/other GP retained; final valid CLR.B leaves NZVC=4,
 *       invalid MOVE.W leaves NZVC=8, both X=0 after nibble shift.
 */
PlayerAnimation_SelectFromInput:
    bsr.opt  PlayerFacing_UpdateFromInput
/*
 * @input A5 player; held direction nibble and existing input angle
 * @trash D0
 * @effect valid input replaces the angle's high byte and clears its low byte;
 *         invalid input retains the complete word and all facing/turn fields
 * @note Same CCR/X as the full selection entry. Weapon aiming callers own
 *       facing and deliberately enter past PlayerFacing_UpdateFromInput.
 */
PlayerAnimation_SelectFromInputKeepFacing:
    move.b  playerHeldInput(a5), d0
    andi.w  #PadButton_DirectionMask, d0
    asl.w  #0x1, d0
    move.w  PlayerAnimation_InputDirectionTable(pc, d0.w), d0
    bmi.opt  PlayerAnimationInput_Return
    move.b  d0, playerInputAimAngle(a5)
    clr.b  playerInputAimAngleLowByte(a5)
PlayerAnimationInput_Return:
    rts

PlayerAnimation_InputDirectionTable:
/*
 * $FFFF means that the input combination does not replace animation $06.
 * Valid directions advance in $20 steps around the same eight directions.
 */
    .2byte  0xFFFF,0x00C0,0x0040,0xFFFF,0x0080,0x00A0,0x0060,0xFFFF
    .2byte  0x0000,0x00E0,0x0020,0xFFFF,0xFFFF,0xFFFF,0xFFFF,0xFFFF

/*
 * @input A5 player; held direction nibble, surface class and HFlip
 * @trash D0
 * @effect replace turn byte +87, update HFlip and seed input angle 0/$8000
 * @note Horizontal input compares exact Left, so simultaneous Left/Right
 *       faces Right. Only horizontal turns write 80/88; vertical surface
 *       facing changes leave turn byte zero. Other GP/D0 high/X retained;
 *       final seed leaves N from HFlip, Z opposite N, V=C=0.
 */
PlayerFacing_UpdateFromInput:
    bsr.opt  PlayerFacing_RecordTurnTransition
    btst  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    bne.opt  PlayerFacing_UseMirroredAnimation
    clr.w  playerInputAimAngle(a5)
    rts
PlayerFacing_UseMirroredAnimation:
    move.w  #0x8000, playerInputAimAngle(a5)
    rts
PlayerFacing_RecordTurnTransition:
    clr.b  playerFacingTransitionFlags(a5)
    move.b  playerHeldInput(a5), d0
    andi.b  #PadButton_HorizontalMask, d0
    beq.opt  PlayerFacingTurn_FromSurface
    cmpi.b  #PadButton_LeftMask, d0
    beq.opt  PlayerFacingTurn_InputLeft
    bclr  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    beq.opt  PlayerFacingTurn_Return
    move.b  #1<<PlayerFacingTransition_NewTurnBit|1<<PlayerFacingTransition_PriorHFlipBit, playerFacingTransitionFlags(a5)
    rts
PlayerFacingTurn_InputLeft:
    bset  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    bne.opt  PlayerFacingTurn_Return
    move.b  #1<<PlayerFacingTransition_NewTurnBit, playerFacingTransitionFlags(a5)
PlayerFacingTurn_Return:
    rts
PlayerFacingTurn_FromSurface:
    cmpi.w  #0x8, playerSurfaceSideClass(a5)
    beq.opt  PlayerFacingTurn_Surface08
    cmpi.w  #0xC, playerSurfaceSideClass(a5)
    bne.opt  PlayerFacingTurn_SurfaceReturn
    btst  #PadButton_UpBit, playerHeldInput(a5)
    bne.opt  PlayerFacingTurn_SetFacing
    btst  #PadButton_DownBit, playerHeldInput(a5)
    beq.opt  PlayerFacingTurn_SurfaceReturn
PlayerFacingTurn_ClearFacing:
    bclr  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    rts
PlayerFacingTurn_Surface08:
    btst  #PadButton_UpBit, playerHeldInput(a5)
    bne.s  PlayerFacingTurn_ClearFacing
    btst  #PadButton_DownBit, playerHeldInput(a5)
    beq.opt  PlayerFacingTurn_SurfaceReturn
PlayerFacingTurn_SetFacing:
    bset  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
PlayerFacingTurn_SurfaceReturn:
    rts
/*
 * Received-attack tag gates restarting timer 64 and event grace 4..7. This
 * helper does not immediately set immunity/render flags: the final player
 * timer pass does that, consuming the first tick in the same frame.
 * @input A5 fixed player record
 * @trash D0
 * @effect tagged calls advance RandomState and replace protection/event timers
 * @note Clear tag changes only Z. Tagged CCR/X follow final MOVE.W (NZVC=0),
 *       with X from the grace-helper ADDQ.W; all other GP registers retained.
 */
PlayerDamage_StartTimedProtection:
    btst  #CollisionPolicy_ReceivedAttackTagBit, recCollisionPolicy(a5)
    beq.opt  PlayerDamageProtection_Return
    bsr.opt  PlayerDamage_RandomizeEventGrace
    move.w  #0x40, playerTimedEffectTimer(a5)
PlayerDamageProtection_Return:
    rts
/*
 * @input A5 fixed player record
 * @output D0.w new event grace 4..7
 * @trash D0
 * @effect advance RandomState and replace damage-event grace word
 * @note D0 high word comes from Random_Next; other GP registers retained.
 *       Final MOVE.W leaves NZVC=0; ADDQ.W leaves X=0. This is an event count,
 *       not a per-frame or periodic timer; only damage-event handling ticks it.
 */
PlayerDamage_RandomizeEventGrace:
    jsr  Random_Next.l
    andi.w  #0x3, d0
    addq.w  #0x4, d0
    move.w  d0, playerDamageEventTimer(a5)
    rts
/*
 * Apply signed inclusive player-space edges, vertical before horizontal.
 * Top/left win if endpoints or wrapped extents make both edges eligible.
 * @input A5 fixed player record; boundary flags bit 0 vertical, bit 1 horizontal
 * @trash D0 D1 D3
 * @effect accepted edges snap the corresponding position/fraction and OR contacts;
 *         bottom publishes surface $38, left/right publish side codes $14/$10
 * @note State $70 bypasses both axes. Velocities, queued motion and other codes
 *       remain untouched. Data-register high words survive; CCR/X follow the
 *       final horizontal path (or bypass CMP), not a Boolean clamp result.
 */
PlayerBoundary_ResolveEnabledAxes:
    cmpi.w  #PlayerState_Reset, playerState(a5)
    beq.opt  PlayerBoundary_Return
    bsr.opt  PlayerBoundary_ResolveVertical
    bsr.opt  PlayerBoundary_ResolveHorizontal
PlayerBoundary_Return:
    rts
PlayerBoundary_ResolveHorizontal:
/*
 * playerBoundarySurfaceFlags(a5).1 enables the left/right boundary pair.
 */
    btst  #PlayerBoundary_HorizontalClampBit, playerBoundarySurfaceFlags(a5)
    beq.opt  PlayerBoundaryHorizontal_Return
    move.w  recScreenX(a5), d0
    cmp.w  PlayerBoundaryLeftX.w, d0
    bgt.opt  PlayerBoundaryHorizontal_CheckRight
    move.w  #0x14, playerHorizontalContactCode(a5)
    move.w  PlayerBoundaryLeftX.w, recScreenX(a5)
    clr.w  recScreenXFraction(a5)
    bset  #SolidContact_SubjectRightBit, recSolidContactFlags(a5)
    rts
PlayerBoundaryHorizontal_CheckRight:
    cmp.w  PlayerBoundaryRightX.w, d0
    blt.opt  PlayerBoundaryHorizontal_Return
    move.w  #0x10, playerHorizontalContactCode(a5)
    move.w  PlayerBoundaryRightX.w, recScreenX(a5)
    clr.w  recScreenXFraction(a5)
    bset  #SolidContact_SubjectLeftBit, recSolidContactFlags(a5)
PlayerBoundaryHorizontal_Return:
    rts
PlayerBoundary_ResolveVertical:
/*
 * playerBoundarySurfaceFlags(a5).0 enables the top/bottom boundary pair. Extent bytes $28/$29
 * are included before snapping the player and setting contact bits.
 */
    btst  #PlayerBoundary_VerticalClampBit, playerBoundarySurfaceFlags(a5)
    beq.opt  PlayerBoundaryVertical_Return
    move.w  recScreenY(a5), d1
    move.b  recPrimaryBoundsLocalTop(a5), d3
    ext.w  d3
    add.w  d3, d1
    cmp.w  PlayerBoundaryTopY.w, d1
    bgt.opt  PlayerBoundaryVertical_CheckBottom
    move.w  PlayerBoundaryTopY.w, recScreenY(a5)
    sub.w  d3, recScreenY(a5)
    clr.w  recScreenYFraction(a5)
    bset  #SolidContact_SubjectBelowBit, recSolidContactFlags(a5)
    rts
PlayerBoundaryVertical_CheckBottom:
    move.w  recScreenY(a5), d1
    move.b  recPrimaryBoundsLocalBottom(a5), d3
    ext.w  d3
    add.w  d3, d1
    cmp.w  PlayerBoundaryBottomY.w, d1
    blt.opt  PlayerBoundaryVertical_Return
    move.w  #PlayerSurface_Solid, playerSurfaceContact(a5)
    move.w  PlayerBoundaryBottomY.w, recScreenY(a5)
    sub.w  d3, recScreenY(a5)
    clr.w  recScreenYFraction(a5)
    bset  #SolidContact_SubjectAboveBit, recSolidContactFlags(a5)
PlayerBoundaryVertical_Return:
    rts
/*
 * @input A5 player record
 * @trash D0
 * @effect replace recDamage with 100/50/20/20 for DifficultySetting 0/2/4/6
 * @note Unchecked signed word byte offset, not a difficulty ordinal. D0 high
 *       word and all other GP registers survive; NZVC=0, X retained in-domain.
 *       No queue or hardware effects.
 */
PlayerAttack_SetDifficultyDamage:
    move.w  DifficultySetting.w, d0
    move.w  PlayerAttack_DamageByDifficulty(pc, d0.w), recDamage(a5)
    rts

PlayerAttack_DamageByDifficulty:
    .2byte  0x0064,0x0032,0x0014,0x0014
