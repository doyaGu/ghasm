/* MODULE OWNERSHIP */
/* @module player_weapon_system $01776A $018BE6 */
/* @region m68k_code player_shot_hitbox_select $01776A $0177CC */
/* @region structured_data player_shot_hitbox_by_direction $0177CC $0177EC */
/* @region m68k_code weapon_fire_dispatch $0177EC $017806 */
/* @region pointer_table player_weapon_slot_a_table $017806 $01781A */
/* @region m68k_code weapon_fire_slot_b_only $01781A $01782E */
/* @region pointer_table player_weapon_slot_b_table_empty $01782E $017842 */
/* @region m68k_code weapon_fire_none $017842 $017860 */
/* @region pointer_table player_weapon_slot_b_table_force $017860 $017874 */
/* @region m68k_code weapon_fire_with_lightning $017874 $017888 */
/* @region pointer_table player_weapon_slot_b_table_lightning $017888 $01789C */
/* @region m68k_code weapon_fire_with_flame $01789C $0178B0 */
/* @region pointer_table player_weapon_slot_b_table_flame $0178B0 $0178C4 */
/* @region m68k_code weapon_fire_with_chaser $0178C4 $0178D8 */
/* @region pointer_table player_weapon_slot_b_table_chaser $0178D8 $0178EC */
/* @region m68k_code weapon_fire_force $0178EC $0178F6 */
/* @region pointer_table player_weapon_phase_table_force $0178F6 $017906 */
/* @region m68k_code weapon_fire_force_seq $017906 $017B2C */
/* @region pointer_table player_weapon_phase_table_force_force $017B2C $017B3C */
/* @region m68k_code weapon_fire_force_force_seq $017B3C $017C06 */
/* @region pointer_table player_weapon_phase_table_chaser $017C06 $017C16 */
/* @region m68k_code weapon_fire_chaser_seq $017C16 $017CE0 */
/* @region pointer_table player_weapon_phase_table_chaser_chaser $017CE0 $017CF0 */
/* @region m68k_code weapon_fire_chaser_chaser_seq $017CF0 $017DBA */
/* @region pointer_table player_weapon_phase_table_force_chaser $017DBA $017DCA */
/* @region m68k_code weapon_fire_force_chaser_seq $017DCA $017EDA */
/* @region pointer_table player_weapon_phase_table_lightning $017EDA $017EEE */
/* @region m68k_code weapon_fire_lightning_seq $017EEE $017FCC */
/* @region pointer_table player_weapon_phase_table_lightning_chaser $017FCC $017FE0 */
/* @region m68k_code weapon_fire_light_chaser_seq $017FE0 $018102 */
/* @region pointer_table player_weapon_phase_table_lightning_flame $018102 $018116 */
/* @region m68k_code weapon_fire_light_flame_seq $018116 $01820E */
/* @region pointer_table player_weapon_phase_table_lightning_lightning $01820E $01821E */
/* @region m68k_code weapon_fire_light_light_seq $01821E $0182F4 */
/* @region pointer_table player_weapon_phase_table_force_lightning $0182F4 $018304 */
/* @region m68k_code weapon_fire_force_light_seq $018304 $0183CE */
/* @region pointer_table player_weapon_phase_table_flame $0183CE $0183E2 */
/* @region m68k_code weapon_fire_flame_seq $0183E2 $01851C */
/* @region structured_data player_weapon_flame_reach_table $01851C $01852C */
/* @region m68k_code weapon_flame_sample_ring $01852C $018580 */
/* @region pointer_table player_weapon_phase_table_flame_flame $018580 $018594 */
/* @region m68k_code weapon_fire_flame_flame_seq $018594 $0186D0 */
/* @region pointer_table player_weapon_phase_table_force_flame $0186D0 $0186E0 */
/* @region m68k_code weapon_fire_force_flame_seq $0186E0 $018862 */
/* @region pointer_table player_weapon_phase_table_chaser_flame $018862 $01887A */
/* @region m68k_code weapon_fire_chaser_flame_seq $01887A $018942 */
/* @region structured_data player_weapon_chaser_flame_reach_table $018942 $018952 */
/* @region m68k_code weapon_chaser_flame_sustain $018952 $0189C6 */
/* @region m68k_code player_aux_object_pool $0189C6 $018B08 */
/* @region m68k_code player_muzzle_flash $018B08 $018BE6 */
/* @external CosineTable $0297FC */
/* @external PlayerAnimation_SelectFromInput $012A96 */
/* @external PlayerAnimation_SelectFromInputKeepFacing $012A9A */
/* @external PlayerFacing_UpdateFromInput $012AD6 */
/* @external SoundCommandQueue_Enqueue $003196 */
/* END MODULE OWNERSHIP */
/*
 * Equipped-weapon dispatch, attack sequences, auxiliary allocation and muzzle
 * flash. Four components select four singles and ten symmetric combinations.
 * Constructors install selectors consumed by player_projectile_bank; the
 * auxiliary scheduler owns their later updates and retirement.
 */

    .section .rom.player_weapon_system,"ax",@progbits

    .global PlayerShot_UpdateAndSelectHitbox
    .global PlayerAuxiliaryRecordPool_FindFree
    .global PlayerMuzzleFlash_Update

    .extern CosineTable
    .extern PlayerAnimation_SelectFromInput
    .extern PlayerAnimation_SelectFromInputKeepFacing
    .extern PlayerFacing_UpdateFromInput
    .extern SoundCommandQueue_Enqueue


    .include "../../gnu/game_ram.inc"
    .include "../../gnu/trig_wave.inc"
    .include "../../gnu/hardware/input.inc"
    .include "../../gnu/objects/record_fields.inc"
    .include "../../gnu/objects/render_fields.inc"
    .include "../../gnu/objects/collision_fields.inc"
    .include "../../gnu/objects/projectile_fields.inc"
    .include "../../gnu/objects/selectors.inc"
    .include "../../gnu/game/player_fields.inc"
    .include "../../gnu/game/muzzle_flash_fields.inc"
    .include "../../gnu/hardware/vdp.inc"
    .include "../../gnu/sound/sound_control.inc"

    .equ PlayerShotHitboxWindow_Ticks, 8
    .equ PlayerMuzzleFlash_VisibleUpdates, 4
    .equ PlayerLightning_BurstShots, 8
    .equ PlayerHomingChain_Links, 8
    .equ PlayerFlame_Links, 6
    .equ PlayerFlamePair_Links, 8
    .equ PlayerDirectionalChain_Links, 8
    .equ PlayerFusedBurst_RepeatDelay, 0xC
    .equ MuzzleFlash_TileEven, 0x584
    .equ MuzzleFlash_TileOdd, 0x588

/*
 * Age the geometry window, run the weapon sequence, then consume its emission
 * event. No event clears contact membership even while the window stays live.
 * @input A5 fixed player record; component offsets 0/4/8/C/10, mode high byte
 * @input A5 attack step is an unchecked long-pointer byte offset for its weapon
 * @trash D0 D1 D2 D7 A0 A1 A2 A4
 * @effect weapon/record/aim state and sound queue follow the selected sequence;
 *         emission rearms the window, enables contact, clears policy bit 5,
 *         sets damage 4 and installs the facing-mirrored eight-way bounds
 * @note A5/A6 retained; CCR/X path-dependent. No direct hardware submission.
 *       The no-event path retains bounds/damage; the timer drives pose geometry,
 *       not a continuously enabled collision window. Caller owns pause gating.
 */
PlayerShot_UpdateAndSelectHitbox:
    move.w  playerShotHitboxTimer(a5), d0
    beq.opt  PlayerShot_UpdateAndSelectHitbox.dispatch_fire
    subq.w  #0x1, d0
    move.w  d0, playerShotHitboxTimer(a5)
PlayerShot_UpdateAndSelectHitbox.dispatch_fire:
    bsr.opt  PlayerWeapon_FireDispatch
    bclr  #PlayerAttack_EmissionBit, playerAttackFlags(a5)
    bne.opt  PlayerShot_UpdateAndSelectHitbox.emission
    bclr  #CollisionList1Bit, recCollisionMembership(a5)
    rts
PlayerShot_UpdateAndSelectHitbox.emission:
    move.w  #PlayerShotHitboxWindow_Ticks, playerShotHitboxTimer(a5)
    bset  #CollisionList1Bit, recCollisionMembership(a5)
    bclr  #CollisionPolicy_AttackTagBit, recCollisionPolicy(a5)
    move.w  #0x4, recDamage(a5)
    move.b  playerWeaponAimAngle(a5), d0
    btst  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    beq.opt  PlayerShot_UpdateAndSelectHitbox.round_to_direction
    neg.b  d0
    addi.b  #0x80, d0
PlayerShot_UpdateAndSelectHitbox.round_to_direction:
    addi.b  #0x10, d0
    andi.w  #0xe0, d0
    lsr.w  #0x3, d0
    move.l  PlayerShot_HitboxByDirection(pc, d0.w), recSecondaryBoundsLocalTop(a5)
    rts

PlayerShot_HitboxByDirection:
    /* Signed local top, bottom, left, right; angle byte advances by $20. */
    .byte  0xFC,0x04,0x08,0x18 /* right */
    .byte  0x08,0x10,0x08,0x10 /* down-right */
    .byte  0x08,0x18,0xFC,0x04 /* down */
    .byte  0x08,0x10,0xF0,0xF8 /* down-left */
    .byte  0xFC,0x04,0xE8,0xF8 /* left */
    .byte  0xF0,0xF8,0xF0,0xF8 /* up-left */
    .byte  0xE8,0xF8,0xFC,0x04 /* up */
    .byte  0xF0,0xF8,0x08,0x10 /* up-right */

PlayerWeapon_FireDispatch:
/*
 * Mode byte selects enabled slots, not physical occupancy: primary/secondary
 * components can still be zero. Zero mode clears only attack flags and step.
 */
    move.b  playerWeaponSelectionMode(a5), d0
    beq.opt  PlayerWeapon_FireNone
    btst  #PlayerWeaponMode_PrimaryBit, d0
    beq.opt  PlayerWeapon_FireSlotBOnly
    move.w  playerPrimaryWeapon(a5), d0
    movea.l  PlayerWeaponSlotATable(pc, d0.w), a0
    jmp  (a0)

PlayerWeaponSlotATable:
    .4byte  PlayerWeapon_FireSlotBOnly
    .4byte  PlayerWeapon_FireWithForce
    .4byte  PlayerWeapon_FireWithLightning
    .4byte  PlayerWeapon_FireWithChaser
    .4byte  PlayerWeapon_FireWithFlame

PlayerWeapon_FireSlotBOnly:
/*
 * Slot-B enable gates the secondary lookup. The other four slot-A rows fall
 * back to their single weapon when disabled; zero secondary does the same.
 */
    btst  #PlayerWeaponMode_SecondaryBit, playerWeaponSelectionMode(a5)
    beq.opt  PlayerWeapon_FireNone
    move.w  playerSecondaryWeapon(a5), d0
    movea.l  PlayerWeaponSlotBTable_Empty(pc, d0.w), a0
    jmp  (a0)

PlayerWeaponSlotBTable_Empty:
    .4byte  PlayerWeapon_FireNone
    .4byte  PlayerWeapon_FireForce
    .4byte  PlayerWeapon_FireLightning
    .4byte  PlayerWeapon_FireChaser
    .4byte  PlayerWeapon_FireFlame

PlayerWeapon_FireNone:
    clr.b  playerAttackFlags(a5)
    clr.w  playerAttackStep(a5)
    rts

PlayerWeapon_FireWithForce:
    btst  #PlayerWeaponMode_SecondaryBit, playerWeaponSelectionMode(a5)
    beq.w  PlayerWeapon_FireForce
    move.w  playerSecondaryWeapon(a5), d0
    movea.l  PlayerWeaponSlotBTable_Force(pc, d0.w), a0
    jmp  (a0)

PlayerWeaponSlotBTable_Force:
    .4byte  PlayerWeapon_FireForce
    .4byte  PlayerWeapon_FireForceForce
    .4byte  PlayerWeapon_FireForceLightning
    .4byte  PlayerWeapon_FireForceChaser
    .4byte  PlayerWeapon_FireForceFlame

PlayerWeapon_FireWithLightning:
    btst  #PlayerWeaponMode_SecondaryBit, playerWeaponSelectionMode(a5)
    beq.w  PlayerWeapon_FireLightning
    move.w  playerSecondaryWeapon(a5), d0
    movea.l  PlayerWeaponSlotBTable_Lightning(pc, d0.w), a0
    jmp  (a0)

PlayerWeaponSlotBTable_Lightning:
    .4byte  PlayerWeapon_FireLightning
    .4byte  PlayerWeapon_FireForceLightning
    .4byte  PlayerWeapon_FireLightningLightning
    .4byte  PlayerWeapon_FireLightningChaser
    .4byte  PlayerWeapon_FireLightningFlame

PlayerWeapon_FireWithFlame:
    btst  #PlayerWeaponMode_SecondaryBit, playerWeaponSelectionMode(a5)
    beq.w  PlayerWeapon_FireFlame
    move.w  playerSecondaryWeapon(a5), d0
    movea.l  PlayerWeaponSlotBTable_Flame(pc, d0.w), a0
    jmp  (a0)

PlayerWeaponSlotBTable_Flame:
    .4byte  PlayerWeapon_FireFlame
    .4byte  PlayerWeapon_FireForceFlame
    .4byte  PlayerWeapon_FireLightningFlame
    .4byte  PlayerWeapon_FireChaserFlame
    .4byte  PlayerWeapon_FireFlameFlame

PlayerWeapon_FireWithChaser:
    btst  #PlayerWeaponMode_SecondaryBit, playerWeaponSelectionMode(a5)
    beq.w  PlayerWeapon_FireChaser
    move.w  playerSecondaryWeapon(a5), d0
    movea.l  PlayerWeaponSlotBTable_Chaser(pc, d0.w), a0
    jmp  (a0)

PlayerWeaponSlotBTable_Chaser:
    .4byte  PlayerWeapon_FireChaser
    .4byte  PlayerWeapon_FireForceChaser
    .4byte  PlayerWeapon_FireLightningChaser
    .4byte  PlayerWeapon_FireChaserChaser
    .4byte  PlayerWeapon_FireChaserFlame

PlayerWeapon_FireForce:
    /* Force/Force+Force/Chaser/Chaser+Chaser/Force+Chaser share four steps:
       0 -> readiness 4 -> repeat 8 -> release C. Readiness and release tick
       on entry; zero on entry advances immediately. Repeat countdown precedes
       the B test, so releasing during cooldown waits until its next zero entry.
       Successful construction writes selector/bucket/credit only; projectile
       initialization owns position, aim and owner links. A free slot is not
       cleared, whereas recycling clears its full record before these writes. */
    move.w  playerAttackStep(a5), d0
    movea.l  PlayerWeapon_FireForce_PhaseTable(pc, d0.w), a0
    jmp  (a0)

PlayerWeapon_FireForce_PhaseTable:
    .4byte  PlayerWeapon_FireForce_InitializeFireSequencePhase
    .4byte  PlayerWeapon_FireForce_WaitForShotReadyPhase
    .4byte  PlayerWeapon_FireForce_EmitShotPhase
    .4byte  PlayerWeapon_FireForce_WaitForReleasePhase

PlayerWeapon_FireForce_InitializeFireSequencePhase:
    bset  #PlayerAttack_TransitionBit, playerAttackFlags(a5)
    move.w  playerShotTransitionDelay(a5), playerWeaponSequenceCounter(a5)
    move.w  #0x4, playerAttackStep(a5)

PlayerWeapon_FireForce_WaitForShotReadyPhase:
    btst  #PadButton_BBit, playerHeldInput(a5)
    beq.opt  PlayerWeapon_FireForce_BeginReleasePhase
    move.w  playerWeaponSequenceCounter(a5), d0
    beq.opt  PlayerWeapon_FireForce_WaitForShotReadyPhase.enter_active_phase
    subq.w  #0x1, d0
    move.w  d0, playerWeaponSequenceCounter(a5)
    bra.w  PlayerWeapon_SelectPoseFromInput
PlayerWeapon_FireForce_WaitForShotReadyPhase.enter_active_phase:
    bclr  #PlayerAttack_TransitionBit, playerAttackFlags(a5)
    clr.w  playerWeaponSequenceCounter(a5)
    addq.w  #0x4, playerAttackStep(a5)

PlayerWeapon_FireForce_EmitShotPhase:
    bsr.opt  PlayerWeapon_SelectPoseFromInput
    tst.w  playerWeaponSequenceCounter(a5)
    beq.opt  PlayerWeapon_FireForce_EmitShotPhase.test_fire_button
    subq.w  #0x1, playerWeaponSequenceCounter(a5)
PlayerWeapon_FireForce_EmitShotPhase.return:
    rts
PlayerWeapon_FireForce_EmitShotPhase.test_fire_button:
    btst  #PadButton_BBit, playerHeldInput(a5)
    beq.opt  PlayerWeapon_FireForce_BeginReleasePhase
    bsr.w  PlayerAuxiliaryRecordPool_FindFreeOrRecycle
    bne.s  PlayerWeapon_FireForce_EmitShotPhase.return
    move.w  #0x2, playerWeaponSequenceCounter(a5)
    move.b  #Sfx_WeaponForce, d0
    jsr  SoundCommandQueue_Enqueue.l
    bsr.w  PlayerWeapon_RestartMuzzleFlash
    move.w  #ObjectSelector_PlayerProjectileBasicShot, recType(a0)
    bsr.w  PlayerWeapon_SetSpawnBucketOneBeforeOwner
    move.b  recCollisionPolicy(a5), d0
    andi.b  #CollisionPolicy_OwnerMask, d0
    move.b  d0, recCollisionPolicy(a0)
    rts

PlayerWeapon_FireForce_BeginReleasePhase:
    bset  #PlayerAttack_TransitionBit, playerAttackFlags(a5)
    move.w  playerShotTransitionDelay(a5), playerWeaponSequenceCounter(a5)
    move.w  #0xc, playerAttackStep(a5)

PlayerWeapon_FireForce_WaitForReleasePhase:
    btst  #PadButton_BBit, playerHeldInput(a5)
    bne.w  PlayerWeapon_FireForce_InitializeFireSequencePhase
    move.w  playerWeaponSequenceCounter(a5), d0
    beq.opt  PlayerWeapon_FireForce_WaitForReleasePhase.reset_sequence
    subq.w  #0x1, d0
    move.w  d0, playerWeaponSequenceCounter(a5)
    bra.opt  PlayerWeapon_SelectPoseFromInput
PlayerWeapon_FireForce_WaitForReleasePhase.reset_sequence:
    clr.w  playerAttackStep(a5)
    clr.b  playerAttackFlags(a5)
    rts

PlayerWeapon_SelectPoseFromInput:
/*
 * Flag priority: bit 2 selects input angle without facing or aim writes; bit 1
 * selects input angle without facing, then copies aim; bit 6 updates facing
 * and its 0/$8000 angle seed, then copies that seed. Plain mode selects both and
 * copies aim. All paths except bit 2 clear the moved-aim flag (bit 4).
 */
    move.b  playerAttackFlags(a5), d0
    btst  #PlayerAttack_KeepFacingAndAimBit, d0
    bne.opt  PlayerWeapon_SelectPoseFromInput.select_with_reset
    bclr  #PlayerAttack_AimMovedBit, playerAttackFlags(a5)
    btst  #PlayerAttack_KeepFacingBit, d0
    bne.opt  PlayerWeapon_SelectPoseFromInput.select_with_reset_and_aim
    btst  #PlayerAttack_FacingAimBit, d0
    bne.opt  PlayerWeapon_SelectPoseFromInput.turn_from_input
    jsr  PlayerAnimation_SelectFromInput.l
    move.w  playerInputAimAngle(a5), playerWeaponAimAngle(a5)
    rts
PlayerWeapon_SelectPoseFromInput.turn_from_input:
    jsr  PlayerFacing_UpdateFromInput.l
    move.w  playerInputAimAngle(a5), playerWeaponAimAngle(a5)
    rts
PlayerWeapon_SelectPoseFromInput.select_with_reset:
    jmp  PlayerAnimation_SelectFromInputKeepFacing.l
PlayerWeapon_SelectPoseFromInput.select_with_reset_and_aim:
    jsr  PlayerAnimation_SelectFromInputKeepFacing.l
    move.w  playerInputAimAngle(a5), playerWeaponAimAngle(a5)
    rts

PlayerWeapon_SelectPoseAndTurn:
/*
 * Bit 2 selects input angle only; bit 1 selects it then turns; bit 6 instead
 * snaps both angles to 0/$8000 from current HFlip without changing aim delta.
 * Plain mode selects input angle and turns. Turning records the signed step
 * and updates HFlip, retaining facing at exactly $4000/$C000.
 */
    move.b  playerAttackFlags(a5), d0
    btst  #PlayerAttack_KeepFacingAndAimBit, d0
    bne.opt  PlayerWeapon_SelectPoseAndTurn.select_with_reset
    bclr  #PlayerAttack_AimMovedBit, playerAttackFlags(a5)
    btst  #PlayerAttack_KeepFacingBit, d0
    bne.opt  PlayerWeapon_SelectPoseAndTurn.select_with_reset_and_aim
    btst  #PlayerAttack_FacingAimBit, d0
    beq.opt  PlayerWeapon_SelectPoseAndTurn.select_and_turn
    btst  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    bne.opt  PlayerWeapon_SelectPoseAndTurn.snap_aim_left
    moveq  #0, d0
    move.w  d0, playerInputAimAngle(a5)
    move.w  d0, playerWeaponAimAngle(a5)
    rts
PlayerWeapon_SelectPoseAndTurn.snap_aim_left:
    move.w  #0x8000, d0
    move.w  d0, playerInputAimAngle(a5)
    move.w  d0, playerWeaponAimAngle(a5)
    rts
PlayerWeapon_SelectPoseAndTurn.select_and_turn:
    jsr  PlayerAnimation_SelectFromInput.l
    bsr.opt  PlayerWeapon_AdvanceAimTowardTarget
    bra.opt  PlayerWeapon_SetFacingFromAim
PlayerWeapon_SelectPoseAndTurn.select_with_reset:
    jmp  PlayerAnimation_SelectFromInputKeepFacing.l
PlayerWeapon_SelectPoseAndTurn.select_with_reset_and_aim:
    jsr  PlayerAnimation_SelectFromInputKeepFacing.l
    bsr.opt  PlayerWeapon_AdvanceAimTowardTarget
    bra.opt  PlayerWeapon_SetFacingFromAim

PlayerWeapon_AdvanceAimTowardTarget:
/*
 * Wrapped target-minus-aim is clamped to positive D7.w (callers use
 * $600/$800/$1000). Backward turns negate D7 in place. An exact opposite
 * direction uses target+quarter-turn and HFlip to choose its sign. Zero delta
 * retains the old aim-delta word and moved flag; the caller clears that flag.
 */
    move.w  playerInputAimAngle(a5), d0
    sub.w  playerWeaponAimAngle(a5), d0
    beq.opt  PlayerWeapon_AdvanceAimTowardTarget.return
    bset  #PlayerAttack_AimMovedBit, playerAttackFlags(a5)
    bpl.opt  PlayerWeapon_AdvanceAimTowardTarget.turn_forward
    cmpi.w  #0x8000, d0
    bne.opt  PlayerWeapon_AdvanceAimTowardTarget.turn_backward
    move.w  playerInputAimAngle(a5), d1
    addi.w  #0x4000, d1
    beq.opt  PlayerWeapon_AdvanceAimTowardTarget.test_fire_button
    bpl.opt  PlayerWeapon_AdvanceAimTowardTarget.turn_forward
    cmpi.w  #0x8000, d1
    bne.opt  PlayerWeapon_AdvanceAimTowardTarget.turn_backward
PlayerWeapon_AdvanceAimTowardTarget.test_fire_button:
    btst  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    beq.opt  PlayerWeapon_AdvanceAimTowardTarget.turn_forward
PlayerWeapon_AdvanceAimTowardTarget.turn_backward:
    neg.w  d7
    cmp.w  d7, d0
    blt.opt  PlayerWeapon_AdvanceAimTowardTarget.clamp_aim
    add.w  d0, playerWeaponAimAngle(a5)
    move.w  d0, playerWeaponAimDelta(a5)
    rts
PlayerWeapon_AdvanceAimTowardTarget.clamp_aim:
    add.w  d7, playerWeaponAimAngle(a5)
    move.w  d7, playerWeaponAimDelta(a5)
    rts
PlayerWeapon_AdvanceAimTowardTarget.turn_forward:
    cmp.w  d7, d0
    bcc.opt  PlayerWeapon_AdvanceAimTowardTarget.clamp_aim2
    add.w  d0, playerWeaponAimAngle(a5)
    move.w  d0, playerWeaponAimDelta(a5)
    rts
PlayerWeapon_AdvanceAimTowardTarget.clamp_aim2:
    add.w  d7, playerWeaponAimAngle(a5)
    move.w  d7, playerWeaponAimDelta(a5)
PlayerWeapon_AdvanceAimTowardTarget.return:
    rts

PlayerWeapon_SetFacingFromAim:
    move.w  playerWeaponAimAngle(a5), d0
    cmpi.w  #0x4000, d0
    beq.opt  PlayerWeapon_SetFacingFromAim.return
    bcs.opt  PlayerWeapon_SetFacingFromAim.face_right
    cmpi.w  #0xc000, d0
    beq.opt  PlayerWeapon_SetFacingFromAim.return
    bcs.opt  PlayerWeapon_SetFacingFromAim.face_left
PlayerWeapon_SetFacingFromAim.face_right:
    bclr  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    rts
PlayerWeapon_SetFacingFromAim.face_left:
    bset  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
PlayerWeapon_SetFacingFromAim.return:
    rts

PlayerWeapon_FireForceForce:
    move.w  playerAttackStep(a5), d0
    movea.l  PlayerWeapon_FireForceForce_PhaseTable(pc, d0.w), a0
    jmp  (a0)

PlayerWeapon_FireForceForce_PhaseTable:
    .4byte  PlayerWeapon_FireForceForce_InitializeFireSequencePhase
    .4byte  PlayerWeapon_FireForceForce_WaitForShotReadyPhase
    .4byte  PlayerWeapon_FireForceForce_EmitShotPhase
    .4byte  PlayerWeapon_FireForceForce_WaitForReleasePhase

PlayerWeapon_FireForceForce_InitializeFireSequencePhase:
    bset  #PlayerAttack_TransitionBit, playerAttackFlags(a5)
    move.w  playerShotTransitionDelay(a5), playerWeaponSequenceCounter(a5)
    move.w  #0x4, playerAttackStep(a5)

PlayerWeapon_FireForceForce_WaitForShotReadyPhase:
    btst  #PadButton_BBit, playerHeldInput(a5)
    beq.opt  PlayerWeapon_FireForceForce_BeginReleasePhase
    move.w  playerWeaponSequenceCounter(a5), d0
    beq.opt  PlayerWeapon_FireForceForce_WaitForShotReadyPhase.enter_active_phase
    subq.w  #0x1, d0
    move.w  d0, playerWeaponSequenceCounter(a5)
    bra.w  PlayerWeapon_SelectPoseFromInput
PlayerWeapon_FireForceForce_WaitForShotReadyPhase.enter_active_phase:
    bclr  #PlayerAttack_TransitionBit, playerAttackFlags(a5)
    clr.w  playerWeaponSequenceCounter(a5)
    addq.w  #0x4, playerAttackStep(a5)

PlayerWeapon_FireForceForce_EmitShotPhase:
    bsr.w  PlayerWeapon_SelectPoseFromInput
    tst.w  playerWeaponSequenceCounter(a5)
    beq.opt  PlayerWeapon_FireForceForce_EmitShotPhase.test_fire_button
    subq.w  #0x1, playerWeaponSequenceCounter(a5)
PlayerWeapon_FireForceForce_EmitShotPhase.return:
    rts
PlayerWeapon_FireForceForce_EmitShotPhase.test_fire_button:
    btst  #PadButton_BBit, playerHeldInput(a5)
    beq.opt  PlayerWeapon_FireForceForce_BeginReleasePhase
    bsr.w  PlayerAuxiliaryRecordPool_FindFreeOrRecycle
    bne.s  PlayerWeapon_FireForceForce_EmitShotPhase.return
    bsr.w  PlayerWeapon_RestartMuzzleFlash
    move.b  #Sfx_WeaponForceForce, d0
    jsr  SoundCommandQueue_Enqueue.l
    move.w  #0x1, playerWeaponSequenceCounter(a5)
    move.w  #ObjectSelector_ScatterShot, recType(a0)
    bsr.w  PlayerWeapon_SetSpawnBucketOneBeforeOwner
    move.b  recCollisionPolicy(a5), d0
    andi.b  #CollisionPolicy_OwnerMask, d0
    move.b  d0, recCollisionPolicy(a0)
    rts

PlayerWeapon_FireForceForce_BeginReleasePhase:
    bset  #PlayerAttack_TransitionBit, playerAttackFlags(a5)
    move.w  playerShotTransitionDelay(a5), playerWeaponSequenceCounter(a5)
    move.w  #0xc, playerAttackStep(a5)

PlayerWeapon_FireForceForce_WaitForReleasePhase:
    btst  #PadButton_BBit, playerHeldInput(a5)
    bne.w  PlayerWeapon_FireForceForce_InitializeFireSequencePhase
    move.w  playerWeaponSequenceCounter(a5), d0
    beq.opt  PlayerWeapon_FireForceForce_WaitForReleasePhase.reset_sequence
    subq.w  #0x1, d0
    move.w  d0, playerWeaponSequenceCounter(a5)
    bra.w  PlayerWeapon_SelectPoseFromInput
PlayerWeapon_FireForceForce_WaitForReleasePhase.reset_sequence:
    clr.w  playerAttackStep(a5)
    clr.b  playerAttackFlags(a5)
    rts

PlayerWeapon_FireChaser:
    move.w  playerAttackStep(a5), d0
    movea.l  PlayerWeapon_FireChaser_PhaseTable(pc, d0.w), a0
    jmp  (a0)

PlayerWeapon_FireChaser_PhaseTable:
    .4byte  PlayerWeapon_FireChaser_InitializeFireSequencePhase
    .4byte  PlayerWeapon_FireChaser_WaitForShotReadyPhase
    .4byte  PlayerWeapon_FireChaser_EmitShotPhase
    .4byte  PlayerWeapon_FireChaser_WaitForReleasePhase

PlayerWeapon_FireChaser_InitializeFireSequencePhase:
    bset  #PlayerAttack_TransitionBit, playerAttackFlags(a5)
    move.w  playerShotTransitionDelay(a5), playerWeaponSequenceCounter(a5)
    move.w  #0x4, playerAttackStep(a5)

PlayerWeapon_FireChaser_WaitForShotReadyPhase:
    btst  #PadButton_BBit, playerHeldInput(a5)
    beq.opt  PlayerWeapon_FireChaser_BeginReleasePhase
    move.w  playerWeaponSequenceCounter(a5), d0
    beq.opt  PlayerWeapon_FireChaser_WaitForShotReadyPhase.enter_active_phase
    subq.w  #0x1, d0
    move.w  d0, playerWeaponSequenceCounter(a5)
    bra.w  PlayerWeapon_SelectPoseFromInput
PlayerWeapon_FireChaser_WaitForShotReadyPhase.enter_active_phase:
    bclr  #PlayerAttack_TransitionBit, playerAttackFlags(a5)
    clr.w  playerWeaponSequenceCounter(a5)
    addq.w  #0x4, playerAttackStep(a5)

PlayerWeapon_FireChaser_EmitShotPhase:
    bsr.w  PlayerWeapon_SelectPoseFromInput
    tst.w  playerWeaponSequenceCounter(a5)
    beq.opt  PlayerWeapon_FireChaser_EmitShotPhase.test_fire_button
    subq.w  #0x1, playerWeaponSequenceCounter(a5)
PlayerWeapon_FireChaser_EmitShotPhase.return:
    rts
PlayerWeapon_FireChaser_EmitShotPhase.test_fire_button:
    btst  #PadButton_BBit, playerHeldInput(a5)
    beq.opt  PlayerWeapon_FireChaser_BeginReleasePhase
    bsr.w  PlayerAuxiliaryRecordPool_FindFreeOrRecycle
    bne.s  PlayerWeapon_FireChaser_EmitShotPhase.return
    bsr.w  PlayerWeapon_RestartMuzzleFlash
    move.b  #Sfx_WeaponChaser, d0
    jsr  SoundCommandQueue_Enqueue.l
    move.w  #0x2, playerWeaponSequenceCounter(a5)
    move.w  #ObjectSelector_HomingUntilAligned, recType(a0)
    bsr.w  PlayerWeapon_SetSpawnBucketOneBeforeOwner
    move.b  recCollisionPolicy(a5), d0
    andi.b  #CollisionPolicy_OwnerMask, d0
    move.b  d0, recCollisionPolicy(a0)
    rts

PlayerWeapon_FireChaser_BeginReleasePhase:
    bset  #PlayerAttack_TransitionBit, playerAttackFlags(a5)
    move.w  playerShotTransitionDelay(a5), playerWeaponSequenceCounter(a5)
    move.w  #0xc, playerAttackStep(a5)

PlayerWeapon_FireChaser_WaitForReleasePhase:
    btst  #PadButton_BBit, playerHeldInput(a5)
    bne.w  PlayerWeapon_FireChaser_InitializeFireSequencePhase
    move.w  playerWeaponSequenceCounter(a5), d0
    beq.opt  PlayerWeapon_FireChaser_WaitForReleasePhase.reset_sequence
    subq.w  #0x1, d0
    move.w  d0, playerWeaponSequenceCounter(a5)
    bra.w  PlayerWeapon_SelectPoseFromInput
PlayerWeapon_FireChaser_WaitForReleasePhase.reset_sequence:
    clr.w  playerAttackStep(a5)
    clr.b  playerAttackFlags(a5)
    rts

PlayerWeapon_FireChaserChaser:
    move.w  playerAttackStep(a5), d0
    movea.l  PlayerWeapon_FireChaserChaser_PhaseTable(pc, d0.w), a0
    jmp  (a0)

PlayerWeapon_FireChaserChaser_PhaseTable:
    .4byte  PlayerWeapon_FireChaserChaser_InitializeFireSequencePhase
    .4byte  PlayerWeapon_FireChaserChaser_WaitForShotReadyPhase
    .4byte  PlayerWeapon_FireChaserChaser_EmitShotPhase
    .4byte  PlayerWeapon_FireChaserChaser_WaitForReleasePhase

PlayerWeapon_FireChaserChaser_InitializeFireSequencePhase:
    bset  #PlayerAttack_TransitionBit, playerAttackFlags(a5)
    move.w  playerShotTransitionDelay(a5), playerWeaponSequenceCounter(a5)
    move.w  #0x4, playerAttackStep(a5)

PlayerWeapon_FireChaserChaser_WaitForShotReadyPhase:
    btst  #PadButton_BBit, playerHeldInput(a5)
    beq.opt  PlayerWeapon_FireChaserChaser_BeginReleasePhase
    move.w  playerWeaponSequenceCounter(a5), d0
    beq.opt  PlayerWeapon_FireChaserChaser_WaitForShotReadyPhase.enter_active_phase
    subq.w  #0x1, d0
    move.w  d0, playerWeaponSequenceCounter(a5)
    bra.w  PlayerWeapon_SelectPoseFromInput
PlayerWeapon_FireChaserChaser_WaitForShotReadyPhase.enter_active_phase:
    bclr  #PlayerAttack_TransitionBit, playerAttackFlags(a5)
    clr.w  playerWeaponSequenceCounter(a5)
    addq.w  #0x4, playerAttackStep(a5)

PlayerWeapon_FireChaserChaser_EmitShotPhase:
    bsr.w  PlayerWeapon_SelectPoseFromInput
    tst.w  playerWeaponSequenceCounter(a5)
    beq.opt  PlayerWeapon_FireChaserChaser_EmitShotPhase.test_fire_button
    subq.w  #0x1, playerWeaponSequenceCounter(a5)
PlayerWeapon_FireChaserChaser_EmitShotPhase.return:
    rts
PlayerWeapon_FireChaserChaser_EmitShotPhase.test_fire_button:
    btst  #PadButton_BBit, playerHeldInput(a5)
    beq.opt  PlayerWeapon_FireChaserChaser_BeginReleasePhase
    bsr.w  PlayerAuxiliaryRecordPool_FindFreeOrRecycle
    bne.s  PlayerWeapon_FireChaserChaser_EmitShotPhase.return
    bsr.w  PlayerWeapon_RestartMuzzleFlash
    move.b  #Sfx_WeaponChaserChaser, d0
    jsr  SoundCommandQueue_Enqueue.l
    move.w  #0x2, playerWeaponSequenceCounter(a5)
    move.w  #ObjectSelector_ContinuousHoming, recType(a0)
    bsr.w  PlayerWeapon_SetSpawnBucketOneBeforeOwner
    move.b  recCollisionPolicy(a5), d0
    andi.b  #CollisionPolicy_OwnerMask, d0
    move.b  d0, recCollisionPolicy(a0)
    rts

PlayerWeapon_FireChaserChaser_BeginReleasePhase:
    bset  #PlayerAttack_TransitionBit, playerAttackFlags(a5)
    move.w  playerShotTransitionDelay(a5), playerWeaponSequenceCounter(a5)
    move.w  #0xc, playerAttackStep(a5)

PlayerWeapon_FireChaserChaser_WaitForReleasePhase:
    btst  #PadButton_BBit, playerHeldInput(a5)
    bne.w  PlayerWeapon_FireChaserChaser_InitializeFireSequencePhase
    move.w  playerWeaponSequenceCounter(a5), d0
    beq.opt  PlayerWeapon_FireChaserChaser_WaitForReleasePhase.reset_sequence
    subq.w  #0x1, d0
    move.w  d0, playerWeaponSequenceCounter(a5)
    bra.w  PlayerWeapon_SelectPoseFromInput
PlayerWeapon_FireChaserChaser_WaitForReleasePhase.reset_sequence:
    clr.w  playerAttackStep(a5)
    clr.b  playerAttackFlags(a5)
    rts

PlayerWeapon_FireForceChaser:
    move.w  playerAttackStep(a5), d0
    movea.l  PlayerWeapon_FireForceChaser_PhaseTable(pc, d0.w), a0
    jmp  (a0)

PlayerWeapon_FireForceChaser_PhaseTable:
    .4byte  PlayerWeapon_FireForceChaser_InitializeFireSequencePhase
    .4byte  PlayerWeapon_FireForceChaser_WaitForShotReadyPhase
    .4byte  PlayerWeapon_FireForceChaser_EmitShotPhase
    .4byte  PlayerWeapon_FireForceChaser_WaitForReleasePhase

PlayerWeapon_FireForceChaser_InitializeFireSequencePhase:
    bset  #PlayerAttack_TransitionBit, playerAttackFlags(a5)
    move.w  playerShotTransitionDelay(a5), playerWeaponSequenceCounter(a5)
    move.w  #0x4, playerAttackStep(a5)

PlayerWeapon_FireForceChaser_WaitForShotReadyPhase:
    btst  #PadButton_BBit, playerHeldInput(a5)
    beq.opt  PlayerWeapon_FireForceChaser_BeginReleasePhase
    move.w  playerWeaponSequenceCounter(a5), d0
    beq.opt  PlayerWeapon_FireForceChaser_WaitForShotReadyPhase.enter_active_phase
    subq.w  #0x1, d0
    move.w  d0, playerWeaponSequenceCounter(a5)
    bra.w  PlayerWeapon_SelectPoseFromInput
PlayerWeapon_FireForceChaser_WaitForShotReadyPhase.enter_active_phase:
    bclr  #PlayerAttack_TransitionBit, playerAttackFlags(a5)
    bsr.w  PlayerWeapon_AdvanceListedTarget
    clr.w  playerWeaponSequenceCounter(a5)
    addq.w  #0x4, playerAttackStep(a5)

PlayerWeapon_FireForceChaser_EmitShotPhase:
    bsr.w  PlayerWeapon_SelectPoseFromInput
    tst.w  playerWeaponSequenceCounter(a5)
    beq.opt  PlayerWeapon_FireForceChaser_EmitShotPhase.test_fire_button
    subq.w  #0x1, playerWeaponSequenceCounter(a5)
PlayerWeapon_FireForceChaser_EmitShotPhase.return:
    rts
PlayerWeapon_FireForceChaser_EmitShotPhase.test_fire_button:
    btst  #PadButton_BBit, playerHeldInput(a5)
    beq.opt  PlayerWeapon_FireForceChaser_BeginReleasePhase
    bsr.w  PlayerAuxiliaryRecordPool_FindFreeOrRecycle
    bne.s  PlayerWeapon_FireForceChaser_EmitShotPhase.return
    bsr.w  PlayerWeapon_RestartMuzzleFlash
    move.b  #Sfx_WeaponForceChaser, d0
    jsr  SoundCommandQueue_Enqueue.l
    move.w  #0x1, playerWeaponSequenceCounter(a5)
    move.w  #ObjectSelector_BudgetedHoming, recType(a0)
    bsr.w  PlayerWeapon_SetSpawnBucketOneBeforeOwner
    move.b  recCollisionPolicy(a5), d0
    andi.b  #CollisionPolicy_OwnerMask, d0
    move.b  d0, recCollisionPolicy(a0)
    movea.w  playerWeaponTargetCursor(a5), a1
    btst  #CollisionList2Bit, recCollisionMembership(a1)
    bne.s  PlayerWeapon_FireForceChaser_EmitShotPhase.return
    bsr.opt  PlayerWeapon_AdvanceListedTarget
    rts

PlayerWeapon_FireForceChaser_BeginReleasePhase:
    bset  #PlayerAttack_TransitionBit, playerAttackFlags(a5)
    move.w  playerShotTransitionDelay(a5), playerWeaponSequenceCounter(a5)
    move.w  #0xc, playerAttackStep(a5)

PlayerWeapon_FireForceChaser_WaitForReleasePhase:
    btst  #PadButton_BBit, playerHeldInput(a5)
    bne.w  PlayerWeapon_FireForceChaser_InitializeFireSequencePhase
    move.w  playerWeaponSequenceCounter(a5), d0
    beq.opt  PlayerWeapon_FireForceChaser_WaitForReleasePhase.reset_sequence
    subq.w  #0x1, d0
    move.w  d0, playerWeaponSequenceCounter(a5)
    bra.w  PlayerWeapon_SelectPoseFromInput
PlayerWeapon_FireForceChaser_WaitForReleasePhase.reset_sequence:
    clr.w  playerAttackStep(a5)
    clr.b  playerAttackFlags(a5)
    rts

PlayerWeapon_AdvanceListedTarget:
/*
 * Choose the first unsigned short address above the current cursor, wrapping
 * to the first list entry; no distance is measured or ordering imposed here.
 * Empty list selects self, singleton selects its only entry. An unordered list
 * keeps traversal order. D0-D2/A1 scratch; other GP registers survive.
 * Only the target cursor is written; CCR/X are path-dependent.
 */
    move.w  ObjectCollisionList2Count.w, d0
    beq.opt  PlayerWeapon_AdvanceListedTarget.target_self
    subq.w  #0x1, d0
    beq.opt  PlayerWeapon_AdvanceListedTarget.wrap_to_first
    move.w  playerWeaponTargetCursor(a5), d1
    lea.l  ObjectCollisionList2.w, a1
PlayerWeapon_AdvanceListedTarget.scan:
    move.w  (a1)+, d2
    cmp.w  d1, d2
    bhi.opt  PlayerWeapon_AdvanceListedTarget.store_cursor
    dbra  d0, PlayerWeapon_AdvanceListedTarget.scan
PlayerWeapon_AdvanceListedTarget.wrap_to_first:
    move.w  ObjectCollisionList2.w, d2
PlayerWeapon_AdvanceListedTarget.store_cursor:
    move.w  d2, playerWeaponTargetCursor(a5)
    rts
PlayerWeapon_AdvanceListedTarget.target_self:
    move.w  a5, playerWeaponTargetCursor(a5)
    rts

PlayerWeapon_FireLightning:
    /* Five steps: ready -> wait for no protected records -> eight-shot burst
       -> release. The emit step ignores B. Failure or completion falls back
       through the gate in the same call. Allocation precedes the sign test,
       so its ninth call may recycle a slot without firing. */
    move.w  playerAttackStep(a5), d0
    movea.l  PlayerWeapon_FireLightning_PhaseTable(pc, d0.w), a0
    jmp  (a0)

PlayerWeapon_FireLightning_PhaseTable:
    .4byte  PlayerWeapon_FireLightning_InitializeFireSequencePhase
    .4byte  PlayerWeapon_FireLightning_WaitForBurstReadyPhase
    .4byte  PlayerWeapon_FireLightning_WaitForBurstSlotPhase
    .4byte  PlayerWeapon_FireLightning_EmitBurstProjectilePhase
    .4byte  PlayerWeapon_FireLightning_WaitForReleasePhase

PlayerWeapon_FireLightning_InitializeFireSequencePhase:
    bset  #PlayerAttack_TransitionBit, playerAttackFlags(a5)
    move.w  playerShotTransitionDelay(a5), playerWeaponSequenceCounter(a5)
    move.w  #0x4, playerAttackStep(a5)

PlayerWeapon_FireLightning_WaitForBurstReadyPhase:
    btst  #PadButton_BBit, playerHeldInput(a5)
    beq.opt  PlayerWeapon_FireLightning_BeginReleasePhase
    move.w  playerWeaponSequenceCounter(a5), d0
    beq.opt  PlayerWeapon_FireLightning_EnterBurstSlotWaitPhase
    subq.w  #0x1, d0
    move.w  d0, playerWeaponSequenceCounter(a5)
    bra.w  PlayerWeapon_SelectPoseFromInput

PlayerWeapon_FireLightning_EnterBurstSlotWaitPhase:
    bclr  #PlayerAttack_TransitionBit, playerAttackFlags(a5)
    bset  #PlayerAttack_SustainedFireBit, playerAttackFlags(a5)
    move.w  #0x8, playerAttackStep(a5)

PlayerWeapon_FireLightning_WaitForBurstSlotPhase:
    btst  #PadButton_BBit, playerHeldInput(a5)
    beq.opt  PlayerWeapon_FireLightning_BeginReleasePhase
    bsr.w  PlayerWeapon_SelectPoseFromInput
    bsr.w  PlayerAuxiliaryRecordPool_FindProtected
    beq.opt  PlayerWeapon_FireLightning_WaitForBurstSlotPhase.begin_burst
    rts
PlayerWeapon_FireLightning_WaitForBurstSlotPhase.begin_burst:
    move.w  #PlayerLightning_BurstShots, playerWeaponSequenceCounter(a5)
    addq.w  #0x4, playerAttackStep(a5)

PlayerWeapon_FireLightning_EmitBurstProjectilePhase:
    bsr.w  PlayerWeapon_SelectPoseFromInput
    bsr.w  PlayerAuxiliaryRecordPool_FindFreeOrRecycle
    bne.s  PlayerWeapon_FireLightning_EnterBurstSlotWaitPhase
    subq.w  #0x1, playerWeaponSequenceCounter(a5)
    bmi.s  PlayerWeapon_FireLightning_EnterBurstSlotWaitPhase
    bsr.w  PlayerWeapon_RestartMuzzleFlash
    move.b  #Sfx_WeaponLightning, d0
    jsr  SoundCommandQueue_Enqueue.l
    move.w  #ObjectSelector_ReachingShot, recType(a0)
    bsr.w  PlayerWeapon_SetSpawnBucketOneBeforeOwner
    move.b  recCollisionPolicy(a5), d0
    andi.b  #CollisionPolicy_OwnerMask, d0
    move.b  d0, recCollisionPolicy(a0)
    rts

PlayerWeapon_FireLightning_BeginReleasePhase:
    bclr  #PlayerAttack_SustainedFireBit, playerAttackFlags(a5)
    bset  #PlayerAttack_TransitionBit, playerAttackFlags(a5)
    move.w  playerShotTransitionDelay(a5), playerWeaponSequenceCounter(a5)
    move.w  #0x10, playerAttackStep(a5)

PlayerWeapon_FireLightning_WaitForReleasePhase:
    btst  #PadButton_BBit, playerHeldInput(a5)
    bne.w  PlayerWeapon_FireLightning_InitializeFireSequencePhase
    move.w  playerWeaponSequenceCounter(a5), d0
    beq.opt  PlayerWeapon_FireLightning_WaitForReleasePhase.reset_sequence
    subq.w  #0x1, d0
    move.w  d0, playerWeaponSequenceCounter(a5)
    bra.w  PlayerWeapon_SelectPoseFromInput
PlayerWeapon_FireLightning_WaitForReleasePhase.reset_sequence:
    clr.w  playerAttackStep(a5)
    clr.b  playerAttackFlags(a5)
    rts

PlayerWeapon_FireLightningChaser:
    /* Five steps: ready -> wait for no protected records -> build eight links
       -> release. Successful construction ignores B, selects head index 0,
       then increments. Allocation and loop sound precede the cap/B checks. */
    move.w  playerAttackStep(a5), d0
    movea.l  PlayerWeapon_FireLightningChaser_PhaseTable(pc, d0.w), a0
    jmp  (a0)

PlayerWeapon_FireLightningChaser_PhaseTable:
    .4byte  PlayerWeapon_FireLightningChaser_InitializeFireSequencePhase
    .4byte  PlayerWeapon_FireLightningChaser_WaitForChainReadyPhase
    .4byte  PlayerWeapon_FireLightningChaser_WaitForChainSlotPhase
    .4byte  PlayerWeapon_FireLightningChaser_EmitChainLinkPhase
    .4byte  PlayerWeapon_FireLightningChaser_WaitForReleasePhase

PlayerWeapon_FireLightningChaser_InitializeFireSequencePhase:
    bset  #PlayerAttack_TransitionBit, playerAttackFlags(a5)
    move.w  playerShotTransitionDelay(a5), playerWeaponSequenceCounter(a5)
    move.w  #0x4, playerAttackStep(a5)

PlayerWeapon_FireLightningChaser_WaitForChainReadyPhase:
    btst  #PadButton_BBit, playerHeldInput(a5)
    beq.w  PlayerWeapon_FireLightningChaser_BeginReleasePhase
    move.w  playerWeaponSequenceCounter(a5), d0
    beq.opt  PlayerWeapon_FireLightningChaser_WaitForChainReadyPhase.enter_active_phase
    subq.w  #0x1, d0
    move.w  d0, playerWeaponSequenceCounter(a5)
    bra.w  PlayerWeapon_SelectPoseFromInput
PlayerWeapon_FireLightningChaser_WaitForChainReadyPhase.enter_active_phase:
    bclr  #PlayerAttack_TransitionBit, playerAttackFlags(a5)
    bset  #PlayerAttack_SustainedFireBit, playerAttackFlags(a5)
    clr.w  playerWeaponLoopSoundTimer(a5)
    move.w  #0x8, playerAttackStep(a5)

PlayerWeapon_FireLightningChaser_WaitForChainSlotPhase:
    btst  #PadButton_BBit, playerHeldInput(a5)
    beq.opt  PlayerWeapon_FireLightningChaser_BeginReleasePhase
    bsr.w  PlayerWeapon_SelectPoseFromInput
    bsr.w  PlayerAuxiliaryRecordPool_FindProtected
    beq.opt  PlayerWeapon_FireLightningChaser_WaitForChainSlotPhase.begin_chain
    rts
PlayerWeapon_FireLightningChaser_WaitForChainSlotPhase.begin_chain:
    bsr.w  PlayerWeapon_AdvanceListedTarget
    clr.w  playerWeaponSequenceCounter(a5)
    addq.w  #0x4, playerAttackStep(a5)

PlayerWeapon_FireLightningChaser_EmitChainLinkPhase:
    bsr.w  PlayerWeapon_SelectPoseFromInput
    bsr.w  PlayerWeapon_RetriggerLightningChaserLoopSound
    bsr.w  PlayerAuxiliaryRecordPool_FindFreeOrRecycle
    bne.opt  PlayerWeapon_FireLightningChaser_EmitChainLinkPhase.test_fire_button
    cmpi.w  #PlayerHomingChain_Links, playerWeaponSequenceCounter(a5)
    blt.opt  PlayerWeapon_FireLightningChaser_EmitChainLinkPhase.spawn_link
PlayerWeapon_FireLightningChaser_EmitChainLinkPhase.test_fire_button:
    btst  #PadButton_BBit, playerHeldInput(a5)
    beq.opt  PlayerWeapon_FireLightningChaser_BeginReleasePhase
    rts
PlayerWeapon_FireLightningChaser_EmitChainLinkPhase.spawn_link:
    bsr.w  PlayerWeapon_RestartMuzzleFlash
    move.b  #Sfx_WeaponLightning, d0
    jsr  SoundCommandQueue_Enqueue.l
    move.w  #ObjectSelector_HomingChain, recType(a0)
    bsr.w  PlayerWeapon_SetSpawnBucketOneBeforeOwner
    move.b  recCollisionPolicy(a5), d0
    andi.b  #CollisionPolicy_OwnerMask, d0
    move.b  d0, recCollisionPolicy(a0)
    move.w  playerWeaponSequenceCounter(a5), projectileChainIndex(a0)
    addq.w  #0x1, playerWeaponSequenceCounter(a5)
    rts

PlayerWeapon_FireLightningChaser_BeginReleasePhase:
    bclr  #PlayerAttack_SustainedFireBit, playerAttackFlags(a5)
    bset  #PlayerAttack_TransitionBit, playerAttackFlags(a5)
    move.w  playerShotTransitionDelay(a5), playerWeaponSequenceCounter(a5)
    move.w  #0x10, playerAttackStep(a5)

PlayerWeapon_FireLightningChaser_WaitForReleasePhase:
    btst  #PadButton_BBit, playerHeldInput(a5)
    bne.w  PlayerWeapon_FireLightningChaser_InitializeFireSequencePhase
    move.w  playerWeaponSequenceCounter(a5), d0
    beq.opt  PlayerWeapon_FireLightningChaser_WaitForReleasePhase.reset_sequence
    subq.w  #0x1, d0
    move.w  d0, playerWeaponSequenceCounter(a5)
    bra.w  PlayerWeapon_SelectPoseFromInput
PlayerWeapon_FireLightningChaser_WaitForReleasePhase.reset_sequence:
    clr.w  playerAttackStep(a5)
    clr.b  playerAttackFlags(a5)
    rts

PlayerWeapon_RetriggerLightningChaserLoopSound:
/*
 * The same three-call retrigger as
 * PlayerWeapon_RetriggerFlameLoopSound, with this combination's own effect.
 */
    tst.w  playerWeaponLoopSoundTimer(a5)
    bne.opt  PlayerWeapon_RetriggerLightningChaserLoopSound.sound_wait
    move.w  #0x2, playerWeaponLoopSoundTimer(a5)
    move.b  #Sfx_WeaponLightningChaserLoop, d0
    jmp  SoundCommandQueue_Enqueue.l
PlayerWeapon_RetriggerLightningChaserLoopSound.sound_wait:
    subq.w  #0x1, playerWeaponLoopSoundTimer(a5)
    rts

PlayerWeapon_FireLightningFlame:
    /* Five steps: ready -> wait for no protected records -> reaching pairs
       -> release. Active B is checked first; turn limit $1000, repeat delay 1.
       Bit 5 is set only after the protected-record gate opens. */
    move.w  playerAttackStep(a5), d0
    movea.l  PlayerWeapon_FireLightningFlame_PhaseTable(pc, d0.w), a0
    jmp  (a0)

PlayerWeapon_FireLightningFlame_PhaseTable:
    .4byte  PlayerWeapon_FireLightningFlame_InitializeFireSequencePhase
    .4byte  PlayerWeapon_FireLightningFlame_WaitForBeamReadyPhase
    .4byte  PlayerWeapon_FireLightningFlame_WaitForBeamSlotPhase
    .4byte  PlayerWeapon_FireLightningFlame_EmitBeamSegmentPhase
    .4byte  PlayerWeapon_FireLightningFlame_WaitForReleasePhase

PlayerWeapon_FireLightningFlame_InitializeFireSequencePhase:
    bset  #PlayerAttack_TransitionBit, playerAttackFlags(a5)
    move.w  playerShotTransitionDelay(a5), playerWeaponSequenceCounter(a5)
    move.w  #0x4, playerAttackStep(a5)

PlayerWeapon_FireLightningFlame_WaitForBeamReadyPhase:
    btst  #PadButton_BBit, playerHeldInput(a5)
    beq.w  PlayerWeapon_FireLightningFlame_BeginReleasePhase
    move.w  playerWeaponSequenceCounter(a5), d0
    beq.opt  PlayerWeapon_FireLightningFlame_WaitForBeamReadyPhase.enter_active_phase
    subq.w  #0x1, d0
    move.w  d0, playerWeaponSequenceCounter(a5)
    bra.w  PlayerWeapon_SelectPoseFromInput
PlayerWeapon_FireLightningFlame_WaitForBeamReadyPhase.enter_active_phase:
    bclr  #PlayerAttack_TransitionBit, playerAttackFlags(a5)
    move.w  #0x8, playerAttackStep(a5)

PlayerWeapon_FireLightningFlame_WaitForBeamSlotPhase:
    btst  #PadButton_BBit, playerHeldInput(a5)
    beq.opt  PlayerWeapon_FireLightningFlame_BeginReleasePhase
    bsr.w  PlayerWeapon_SelectPoseFromInput
    bsr.w  PlayerAuxiliaryRecordPool_FindProtected
    beq.opt  PlayerWeapon_FireLightningFlame_WaitForBeamSlotPhase.enter_active_phase
    rts
PlayerWeapon_FireLightningFlame_WaitForBeamSlotPhase.enter_active_phase:
    bset  #PlayerAttack_SustainedFireBit, playerAttackFlags(a5)
    clr.w  playerWeaponSequenceCounter(a5)
    addq.w  #0x4, playerAttackStep(a5)

PlayerWeapon_FireLightningFlame_EmitBeamSegmentPhase:
    btst  #PadButton_BBit, playerHeldInput(a5)
    beq.opt  PlayerWeapon_FireLightningFlame_BeginReleasePhase
    move.w  #0x1000, d7
    bsr.w  PlayerWeapon_SelectPoseAndTurn
    tst.w  playerWeaponSequenceCounter(a5)
    beq.opt  PlayerWeapon_FireLightningFlame_EmitBeamSegmentPhase.countdown_expired
    subq.w  #0x1, playerWeaponSequenceCounter(a5)
PlayerWeapon_FireLightningFlame_EmitBeamSegmentPhase.return:
    rts
PlayerWeapon_FireLightningFlame_EmitBeamSegmentPhase.countdown_expired:
    bsr.w  PlayerAuxiliaryRecordPool_FindFreeOrRecycle
    bne.s  PlayerWeapon_FireLightningFlame_EmitBeamSegmentPhase.return
    bsr.w  PlayerWeapon_RestartMuzzleFlash
    move.b  #Sfx_WeaponLightningFlame, d0
    jsr  SoundCommandQueue_Enqueue.l
    move.w  #0x1, playerWeaponSequenceCounter(a5)
    move.w  #ObjectSelector_ReachingPair, recType(a0)
    bsr.w  PlayerWeapon_SetSpawnBucketOneBeforeOwner
    move.b  recCollisionPolicy(a5), d0
    andi.b  #CollisionPolicy_OwnerMask, d0
    move.b  d0, recCollisionPolicy(a0)
    rts

PlayerWeapon_FireLightningFlame_BeginReleasePhase:
    bclr  #PlayerAttack_SustainedFireBit, playerAttackFlags(a5)
    bset  #PlayerAttack_TransitionBit, playerAttackFlags(a5)
    move.w  playerShotTransitionDelay(a5), playerWeaponSequenceCounter(a5)
    move.w  #0x10, playerAttackStep(a5)

PlayerWeapon_FireLightningFlame_WaitForReleasePhase:
    btst  #PadButton_BBit, playerHeldInput(a5)
    bne.w  PlayerWeapon_FireLightningFlame_InitializeFireSequencePhase
    move.w  playerWeaponSequenceCounter(a5), d0
    beq.opt  PlayerWeapon_FireLightningFlame_WaitForReleasePhase.reset_sequence
    subq.w  #0x1, d0
    move.w  d0, playerWeaponSequenceCounter(a5)
    bra.w  PlayerWeapon_SelectPoseFromInput
PlayerWeapon_FireLightningFlame_WaitForReleasePhase.reset_sequence:
    clr.w  playerAttackStep(a5)
    clr.b  playerAttackFlags(a5)
    rts

PlayerWeapon_FireLightningLightning:
    /* Four-step sustained sequence: B is checked before repeat countdown.
       Active bit 5 spans emission work; countdown 1 permits one shot per two
       updates. Allocation failure leaves zero countdown and retries next call. */
    move.w  playerAttackStep(a5), d0
    movea.l  PlayerWeapon_FireLightningLightning_PhaseTable(pc, d0.w), a0
    jmp  (a0)

PlayerWeapon_FireLightningLightning_PhaseTable:
    .4byte  PlayerWeapon_FireLightningLightning_InitializeFireSequencePhase
    .4byte  PlayerWeapon_FireLightningLightning_PrepareContinuousFirePhase
    .4byte  PlayerWeapon_FireLightningLightning_EmitContinuousShotPhase
    .4byte  PlayerWeapon_FireLightningLightning_WaitForReleasePhase

PlayerWeapon_FireLightningLightning_InitializeFireSequencePhase:
    bset  #PlayerAttack_TransitionBit, playerAttackFlags(a5)
    move.w  playerShotTransitionDelay(a5), playerWeaponSequenceCounter(a5)
    move.w  #0x4, playerAttackStep(a5)

PlayerWeapon_FireLightningLightning_PrepareContinuousFirePhase:
    btst  #PadButton_BBit, playerHeldInput(a5)
    beq.opt  PlayerWeapon_FireLightningLightning_BeginReleasePhase
    move.w  playerWeaponSequenceCounter(a5), d0
    beq.opt  PlayerWeapon_FireLightningLightning_PrepareContinuousFirePhase.enter_active_phase
    subq.w  #0x1, d0
    move.w  d0, playerWeaponSequenceCounter(a5)
    bra.w  PlayerWeapon_SelectPoseFromInput
PlayerWeapon_FireLightningLightning_PrepareContinuousFirePhase.enter_active_phase:
    bclr  #PlayerAttack_TransitionBit, playerAttackFlags(a5)
    bset  #PlayerAttack_SustainedFireBit, playerAttackFlags(a5)
    clr.w  playerWeaponSequenceCounter(a5)
    addq.w  #0x4, playerAttackStep(a5)

PlayerWeapon_FireLightningLightning_EmitContinuousShotPhase:
    btst  #PadButton_BBit, playerHeldInput(a5)
    beq.opt  PlayerWeapon_FireLightningLightning_BeginReleasePhase
    bsr.w  PlayerWeapon_SelectPoseFromInput
    tst.w  playerWeaponSequenceCounter(a5)
    beq.opt  PlayerWeapon_FireLightningLightning_EmitContinuousShotPhase.countdown_expired
    subq.w  #0x1, playerWeaponSequenceCounter(a5)
PlayerWeapon_FireLightningLightning_EmitContinuousShotPhase.return:
    rts
PlayerWeapon_FireLightningLightning_EmitContinuousShotPhase.countdown_expired:
    bsr.w  PlayerAuxiliaryRecordPool_FindFreeOrRecycle
    bne.s  PlayerWeapon_FireLightningLightning_EmitContinuousShotPhase.return
    bsr.w  PlayerWeapon_RestartMuzzleFlash
    move.b  #Sfx_WeaponLightningLightning, d0
    jsr  SoundCommandQueue_Enqueue.l
    move.w  #0x1, playerWeaponSequenceCounter(a5)
    move.w  #ObjectSelector_ReachingShotVariant, recType(a0)
    bsr.w  PlayerWeapon_SetSpawnBucketOneBeforeOwner
    move.b  recCollisionPolicy(a5), d0
    andi.b  #CollisionPolicy_OwnerMask, d0
    move.b  d0, recCollisionPolicy(a0)
    rts

PlayerWeapon_FireLightningLightning_BeginReleasePhase:
    bclr  #PlayerAttack_SustainedFireBit, playerAttackFlags(a5)
    bset  #PlayerAttack_TransitionBit, playerAttackFlags(a5)
    move.w  playerShotTransitionDelay(a5), playerWeaponSequenceCounter(a5)
    move.w  #0xc, playerAttackStep(a5)

PlayerWeapon_FireLightningLightning_WaitForReleasePhase:
    btst  #PadButton_BBit, playerHeldInput(a5)
    bne.w  PlayerWeapon_FireLightningLightning_InitializeFireSequencePhase
    move.w  playerWeaponSequenceCounter(a5), d0
    beq.opt  PlayerWeapon_FireLightningLightning_WaitForReleasePhase.reset_sequence
    subq.w  #0x1, d0
    move.w  d0, playerWeaponSequenceCounter(a5)
    bra.w  PlayerWeapon_SelectPoseFromInput
PlayerWeapon_FireLightningLightning_WaitForReleasePhase.reset_sequence:
    clr.w  playerAttackStep(a5)
    clr.b  playerAttackFlags(a5)
    rts

PlayerWeapon_FireForceLightning:
    /* Four-step sustained sequence with no repeat cooldown. Held B turns aim
       by at most $600 and attempts one construction per update. */
    move.w  playerAttackStep(a5), d0
    movea.l  PlayerWeapon_FireForceLightning_PhaseTable(pc, d0.w), a0
    jmp  (a0)

PlayerWeapon_FireForceLightning_PhaseTable:
    .4byte  PlayerWeapon_FireForceLightning_InitializeFireSequencePhase
    .4byte  PlayerWeapon_FireForceLightning_PrepareContinuousFirePhase
    .4byte  PlayerWeapon_FireForceLightning_AimAndEmitShotPhase
    .4byte  PlayerWeapon_FireForceLightning_WaitForReleasePhase

PlayerWeapon_FireForceLightning_InitializeFireSequencePhase:
    bset  #PlayerAttack_TransitionBit, playerAttackFlags(a5)
    move.w  playerShotTransitionDelay(a5), playerWeaponSequenceCounter(a5)
    move.w  #0x4, playerAttackStep(a5)

PlayerWeapon_FireForceLightning_PrepareContinuousFirePhase:
    btst  #PadButton_BBit, playerHeldInput(a5)
    beq.opt  PlayerWeapon_FireForceLightning_BeginReleasePhase
    move.w  playerWeaponSequenceCounter(a5), d0
    beq.opt  PlayerWeapon_FireForceLightning_PrepareContinuousFirePhase.enter_active_phase
    subq.w  #0x1, d0
    move.w  d0, playerWeaponSequenceCounter(a5)
    bra.w  PlayerWeapon_SelectPoseFromInput
PlayerWeapon_FireForceLightning_PrepareContinuousFirePhase.enter_active_phase:
    bclr  #PlayerAttack_TransitionBit, playerAttackFlags(a5)
    bsr.w  PlayerWeapon_SelectPoseFromInput
    bset  #PlayerAttack_SustainedFireBit, playerAttackFlags(a5)
    addq.w  #0x4, playerAttackStep(a5)

PlayerWeapon_FireForceLightning_AimAndEmitShotPhase:
    btst  #PadButton_BBit, playerHeldInput(a5)
    beq.opt  PlayerWeapon_FireForceLightning_BeginReleasePhase
    move.w  #0x600, d7
    bsr.w  PlayerWeapon_SelectPoseAndTurn
    bsr.w  PlayerAuxiliaryRecordPool_FindFreeOrRecycle
    beq.opt  PlayerWeapon_FireForceLightning_AimAndEmitShotPhase.spawn_shot
    rts
PlayerWeapon_FireForceLightning_AimAndEmitShotPhase.spawn_shot:
    bsr.w  PlayerWeapon_RestartMuzzleFlash
    move.b  #Sfx_WeaponForceLightning, d0
    jsr  SoundCommandQueue_Enqueue.l
    move.w  #ObjectSelector_FreeFlyingDirectionalShot, recType(a0)
    bsr.w  PlayerWeapon_SetSpawnBucketOneBeforeOwner
    move.b  recCollisionPolicy(a5), d0
    andi.b  #CollisionPolicy_OwnerMask, d0
    move.b  d0, recCollisionPolicy(a0)
    rts

PlayerWeapon_FireForceLightning_BeginReleasePhase:
    bclr  #PlayerAttack_SustainedFireBit, playerAttackFlags(a5)
    bset  #PlayerAttack_TransitionBit, playerAttackFlags(a5)
    move.w  playerShotTransitionDelay(a5), playerWeaponSequenceCounter(a5)
    move.w  #0xc, playerAttackStep(a5)

PlayerWeapon_FireForceLightning_WaitForReleasePhase:
    btst  #PadButton_BBit, playerHeldInput(a5)
    bne.w  PlayerWeapon_FireForceLightning_InitializeFireSequencePhase
    move.w  playerWeaponSequenceCounter(a5), d0
    beq.opt  PlayerWeapon_FireForceLightning_WaitForReleasePhase.reset_sequence
    subq.w  #0x1, d0
    move.w  d0, playerWeaponSequenceCounter(a5)
    bra.w  PlayerWeapon_SelectPoseFromInput
PlayerWeapon_FireForceLightning_WaitForReleasePhase.reset_sequence:
    clr.w  playerAttackStep(a5)
    clr.b  playerAttackFlags(a5)
    rts

PlayerWeapon_FireFlame:
    /* Five steps: ready -> wait for no protected records -> build/sustain six
       held links -> release. Active B is checked first. Every held call turns
       by $800, advances the ring and emits a muzzle event, even without a new
       record. Spawn a link only when cursor > its reach; do not clear samples. */
    move.w  playerAttackStep(a5), d0
    movea.l  PlayerWeapon_FireFlame_PhaseTable(pc, d0.w), a0
    jmp  (a0)

PlayerWeapon_FireFlame_PhaseTable:
    .4byte  PlayerWeapon_FireFlame_InitializeFireSequencePhase
    .4byte  PlayerWeapon_FireFlame_WaitForBeamReadyPhase
    .4byte  PlayerWeapon_FireFlame_WaitForBeamSlotPhase
    .4byte  PlayerWeapon_FireFlame_EmitBeamSegmentPhase
    .4byte  PlayerWeapon_FireFlame_WaitForReleasePhase

PlayerWeapon_FireFlame_InitializeFireSequencePhase:
    bset  #PlayerAttack_TransitionBit, playerAttackFlags(a5)
    move.w  playerShotTransitionDelay(a5), playerWeaponSequenceCounter(a5)
    move.w  #0x4, playerAttackStep(a5)

PlayerWeapon_FireFlame_WaitForBeamReadyPhase:
    btst  #PadButton_BBit, playerHeldInput(a5)
    beq.w  PlayerWeapon_FireFlame_BeginReleasePhase
    move.w  playerWeaponSequenceCounter(a5), d0
    beq.opt  PlayerWeapon_FireFlame_WaitForBeamReadyPhase.enter_active_phase
    subq.w  #0x1, d0
    move.w  d0, playerWeaponSequenceCounter(a5)
    bra.w  PlayerWeapon_SelectPoseFromInput
PlayerWeapon_FireFlame_WaitForBeamReadyPhase.enter_active_phase:
    bclr  #PlayerAttack_TransitionBit, playerAttackFlags(a5)
    move.w  #0x8, playerAttackStep(a5)

PlayerWeapon_FireFlame_WaitForBeamSlotPhase:
    btst  #PadButton_BBit, playerHeldInput(a5)
    beq.w  PlayerWeapon_FireFlame_BeginReleasePhase
    bsr.w  PlayerWeapon_SelectPoseFromInput
    bsr.w  PlayerAuxiliaryRecordPool_FindProtected
    beq.opt  PlayerWeapon_FireFlame_WaitForBeamSlotPhase.enter_active_phase
    rts
PlayerWeapon_FireFlame_WaitForBeamSlotPhase.enter_active_phase:
    bset  #PlayerAttack_SustainedFireBit, playerAttackFlags(a5)
    clr.w  playerWeaponLoopSoundTimer(a5)
    clr.w  playerWeaponPathProgress(a5)
    clr.w  playerWeaponSequenceCounter(a5)
    addq.w  #0x4, playerAttackStep(a5)

PlayerWeapon_FireFlame_EmitBeamSegmentPhase:
    btst  #PadButton_BBit, playerHeldInput(a5)
    beq.opt  PlayerWeapon_FireFlame_BeginReleasePhase
    move.w  #0x800, d7
    bsr.w  PlayerWeapon_SelectPoseAndTurn
    bsr.w  PlayerWeapon_AdvanceFlameSampleRing
    bsr.w  PlayerWeapon_RestartMuzzleFlash
    bsr.w  PlayerWeapon_RetriggerFlameLoopSound
    move.w  playerWeaponSequenceCounter(a5), d0
    cmpi.w  #PlayerFlame_Links, d0
    bge.opt  PlayerWeapon_FireFlame_EmitBeamSegmentPhase.return
    bsr.w  PlayerWeapon_FlameReachBySegmentIndex
    cmp.w  playerWeaponPathProgress(a5), d0
    bge.opt  PlayerWeapon_FireFlame_EmitBeamSegmentPhase.return
    move.w  d0, playerWeaponSpawnParameter(a5)
    bsr.w  PlayerAuxiliaryRecordPool_FindFreeOrRecycle
    beq.opt  PlayerWeapon_FireFlame_EmitBeamSegmentPhase.install_type
PlayerWeapon_FireFlame_EmitBeamSegmentPhase.return:
    rts
PlayerWeapon_FireFlame_EmitBeamSegmentPhase.install_type:
    move.w  #ObjectSelector_HeldChain, recType(a0)
    bsr.w  PlayerWeapon_SetSpawnBucketOneBeforeOwner
    move.b  recCollisionPolicy(a5), d0
    andi.b  #CollisionPolicy_OwnerMask, d0
    move.b  d0, recCollisionPolicy(a0)
    move.w  playerWeaponSpawnParameter(a5), projectilePathOffset(a0)
    move.w  playerWeaponSequenceCounter(a5), d0
    move.w  d0, projectileChainIndex(a0)
    addq.w  #0x1, d0
    move.w  d0, playerWeaponSequenceCounter(a5)
    rts

PlayerWeapon_FireFlame_BeginReleasePhase:
    bclr  #PlayerAttack_SustainedFireBit, playerAttackFlags(a5)
    bset  #PlayerAttack_TransitionBit, playerAttackFlags(a5)
    move.w  playerShotTransitionDelay(a5), playerWeaponSequenceCounter(a5)
    move.w  #0x10, playerAttackStep(a5)

PlayerWeapon_FireFlame_WaitForReleasePhase:
    btst  #PadButton_BBit, playerHeldInput(a5)
    bne.w  PlayerWeapon_FireFlame_InitializeFireSequencePhase
    move.w  playerWeaponSequenceCounter(a5), d0
    beq.opt  PlayerWeapon_FireFlame_WaitForReleasePhase.reset_sequence
    subq.w  #0x1, d0
    move.w  d0, playerWeaponSequenceCounter(a5)
    bra.w  PlayerWeapon_SelectPoseFromInput
PlayerWeapon_FireFlame_WaitForReleasePhase.reset_sequence:
    clr.w  playerAttackStep(a5)
    clr.b  playerAttackFlags(a5)
    rts

PlayerWeapon_RetriggerFlameLoopSound:
/*
 * Zero on entry requests $C0 and reloads 2; the next two calls only decrement.
 * Retrigger every three calls. Counts tick only while the active handler calls
 * this helper. Other sustained weapons keep separate copies and sound IDs.
 */
    tst.w  playerWeaponLoopSoundTimer(a5)
    bne.opt  PlayerWeapon_RetriggerFlameLoopSound.sound_wait
    move.w  #0x2, playerWeaponLoopSoundTimer(a5)
    move.b  #Sfx_WeaponFlameLoop, d0
    jmp  SoundCommandQueue_Enqueue.l
PlayerWeapon_RetriggerFlameLoopSound.sound_wait:
    subq.w  #0x1, playerWeaponLoopSoundTimer(a5)
    rts

PlayerWeapon_FlameReachBySegmentIndex:
/*
 * @input D0.w unchecked link index (Flame 0..5, Flame+Flame 0..7)
 * @output D0.w delayed ring byte offset; high word retained
 * @note Spawn requires this offset strictly below the advanced cursor.
 */
    asl.w  #0x1, d0
    move.w  PlayerWeapon_FlameSegmentReachTable(pc, d0.w), d0
    rts

PlayerWeapon_FlameSegmentReachTable:
    .2byte  0x0000,0x0008,0x0010,0x0020,0x0030,0x0040 /* Flame links 0..5 */
    .2byte  0x0050,0x0060 /* Flame+Flame adds links 6/7 */

PlayerWeapon_AdvanceFlameSampleRing:
/*
 * Integrate all sixteen delta/position slots with word wrapping, then advance
 * the cursor and replace only that slot's deltas (cos/sin >> 7, 1/16 pixel).
 * The projectile head later seeds its positions from the muzzle; links read
 * positions at cursor minus their constructor delay. Starting a chain clears
 * its cursor, not this payload. A reused slot keeps its old position words.
 * @input A5 Flame/Flame+Flame owner with path cursor and aim
 * @trash D0 D1 D2 A0 A1
 * @effect all position words, current delta words and playerWeaponPathProgress
 */
    lea.l  playerFlamePathSamples(a5), a0
    movea.l  a0, a1
    move.w  #FlamePathSample_Count-1, d0
PlayerWeapon_AdvanceFlameSampleRing.advance_samples:
    move.w  (a1)+, d1
    add.w  d1, (a1)+
    move.w  (a1)+, d1
    add.w  d1, (a1)+
    dbra  d0, PlayerWeapon_AdvanceFlameSampleRing.advance_samples
    move.w  playerWeaponPathProgress(a5), d0
    addq.w  #FlamePathSample_Bytes, d0
    andi.w  #FlamePathSample_RingMask, d0
    move.w  d0, playerWeaponPathProgress(a5)
    move.b  playerWeaponAimAngle(a5), d1
    andi.w  #0xff, d1
    lsl.w  #0x1, d1
    lea.l  CosineTable.l, a1
    move.w  (a1, d1.w), d2
    asr.w  #0x7, d2
    move.w  d2, FlamePathSample_DeltaX(a0, d0.w)
    move.w  -TrigWave_QuarterCycleBytes(a1, d1.w), d2
    asr.w  #0x7, d2
    move.w  d2, FlamePathSample_DeltaY(a0, d0.w)
    rts

PlayerWeapon_FireFlameFlame:
    /* Same five-step/ring contract as Flame, with eight links. Their bank
       handler converts delayed delta words to velocity when bit 5 is cleared. */
    move.w  playerAttackStep(a5), d0
    movea.l  PlayerWeapon_FireFlameFlame_PhaseTable(pc, d0.w), a0
    jmp  (a0)

PlayerWeapon_FireFlameFlame_PhaseTable:
    .4byte  PlayerWeapon_FireFlameFlame_InitializeFireSequencePhase
    .4byte  PlayerWeapon_FireFlameFlame_WaitForBeamReadyPhase
    .4byte  PlayerWeapon_FireFlameFlame_WaitForBeamSlotPhase
    .4byte  PlayerWeapon_FireFlameFlame_EmitBeamSegmentPhase
    .4byte  PlayerWeapon_FireFlameFlame_WaitForReleasePhase

PlayerWeapon_FireFlameFlame_InitializeFireSequencePhase:
    bset  #PlayerAttack_TransitionBit, playerAttackFlags(a5)
    move.w  playerShotTransitionDelay(a5), playerWeaponSequenceCounter(a5)
    move.w  #0x4, playerAttackStep(a5)

PlayerWeapon_FireFlameFlame_WaitForBeamReadyPhase:
    btst  #PadButton_BBit, playerHeldInput(a5)
    beq.w  PlayerWeapon_FireFlameFlame_BeginReleasePhase
    move.w  playerWeaponSequenceCounter(a5), d0
    beq.opt  PlayerWeapon_FireFlameFlame_WaitForBeamReadyPhase.enter_active_phase
    subq.w  #0x1, d0
    move.w  d0, playerWeaponSequenceCounter(a5)
    bra.w  PlayerWeapon_SelectPoseFromInput
PlayerWeapon_FireFlameFlame_WaitForBeamReadyPhase.enter_active_phase:
    bclr  #PlayerAttack_TransitionBit, playerAttackFlags(a5)
    move.w  #0x8, playerAttackStep(a5)

PlayerWeapon_FireFlameFlame_WaitForBeamSlotPhase:
    btst  #PadButton_BBit, playerHeldInput(a5)
    beq.w  PlayerWeapon_FireFlameFlame_BeginReleasePhase
    bsr.w  PlayerWeapon_SelectPoseFromInput
    bsr.w  PlayerAuxiliaryRecordPool_FindProtected
    beq.opt  PlayerWeapon_FireFlameFlame_WaitForBeamSlotPhase.enter_active_phase
    rts
PlayerWeapon_FireFlameFlame_WaitForBeamSlotPhase.enter_active_phase:
    bset  #PlayerAttack_SustainedFireBit, playerAttackFlags(a5)
    clr.w  playerWeaponLoopSoundTimer(a5)
    clr.w  playerWeaponPathProgress(a5)
    clr.w  playerWeaponSequenceCounter(a5)
    addq.w  #0x4, playerAttackStep(a5)

PlayerWeapon_FireFlameFlame_EmitBeamSegmentPhase:
    btst  #PadButton_BBit, playerHeldInput(a5)
    beq.opt  PlayerWeapon_FireFlameFlame_BeginReleasePhase
    move.w  #0x800, d7
    bsr.w  PlayerWeapon_SelectPoseAndTurn
    bsr.w  PlayerWeapon_AdvanceFlameSampleRing
    bsr.w  PlayerWeapon_RestartMuzzleFlash
    bsr.w  PlayerWeapon_RetriggerFlameFlameLoopSound
    move.w  playerWeaponSequenceCounter(a5), d0
    cmpi.w  #PlayerFlamePair_Links, d0
    bge.opt  PlayerWeapon_FireFlameFlame_EmitBeamSegmentPhase.return
    bsr.w  PlayerWeapon_FlameReachBySegmentIndex
    cmp.w  playerWeaponPathProgress(a5), d0
    bge.opt  PlayerWeapon_FireFlameFlame_EmitBeamSegmentPhase.return
    move.w  d0, playerWeaponSpawnParameter(a5)
    bsr.w  PlayerAuxiliaryRecordPool_FindFreeOrRecycle
    beq.opt  PlayerWeapon_FireFlameFlame_EmitBeamSegmentPhase.install_type
PlayerWeapon_FireFlameFlame_EmitBeamSegmentPhase.return:
    rts
PlayerWeapon_FireFlameFlame_EmitBeamSegmentPhase.install_type:
    move.w  #ObjectSelector_ReleasingChain, recType(a0)
    bsr.w  PlayerWeapon_SetSpawnBucketOneBeforeOwner
    move.b  recCollisionPolicy(a5), d0
    andi.b  #CollisionPolicy_OwnerMask, d0
    move.b  d0, recCollisionPolicy(a0)
    move.w  playerWeaponSpawnParameter(a5), projectilePathOffset(a0)
    move.w  playerWeaponSequenceCounter(a5), d0
    move.w  d0, projectileChainIndex(a0)
    addq.w  #0x1, d0
    move.w  d0, playerWeaponSequenceCounter(a5)
    rts

PlayerWeapon_FireFlameFlame_BeginReleasePhase:
    bclr  #PlayerAttack_SustainedFireBit, playerAttackFlags(a5)
    bset  #PlayerAttack_TransitionBit, playerAttackFlags(a5)
    move.w  playerShotTransitionDelay(a5), playerWeaponSequenceCounter(a5)
    move.w  #0x10, playerAttackStep(a5)

PlayerWeapon_FireFlameFlame_WaitForReleasePhase:
    btst  #PadButton_BBit, playerHeldInput(a5)
    bne.w  PlayerWeapon_FireFlameFlame_InitializeFireSequencePhase
    move.w  playerWeaponSequenceCounter(a5), d0
    beq.opt  PlayerWeapon_FireFlameFlame_WaitForReleasePhase.reset_sequence
    subq.w  #0x1, d0
    move.w  d0, playerWeaponSequenceCounter(a5)
    bra.w  PlayerWeapon_SelectPoseFromInput
PlayerWeapon_FireFlameFlame_WaitForReleasePhase.reset_sequence:
    clr.w  playerAttackStep(a5)
    clr.b  playerAttackFlags(a5)
    rts

PlayerWeapon_RetriggerFlameFlameLoopSound:
/*
 * The same three-call retrigger as
 * PlayerWeapon_RetriggerFlameLoopSound, with this combination's own effect.
 */
    tst.w  playerWeaponLoopSoundTimer(a5)
    bne.opt  PlayerWeapon_RetriggerFlameFlameLoopSound.sound_wait
    move.w  #0x2, playerWeaponLoopSoundTimer(a5)
    move.b  #Sfx_WeaponFlameFlameLoop, d0
    jmp  SoundCommandQueue_Enqueue.l
PlayerWeapon_RetriggerFlameFlameLoopSound.sound_wait:
    subq.w  #0x1, playerWeaponLoopSoundTimer(a5)
    rts

PlayerWeapon_FireForceFlame:
    /* Four steps: ready -> repeat four-record bursts -> release. B precedes
       countdown. Four unprotected slots gate an unchecked allocation quartet;
       render $40 protects each newly written record from the next reclaim.
       Delay $C gives thirteen calls between successful bursts. */
    move.w  playerAttackStep(a5), d0
    movea.l  PlayerWeapon_FireForceFlame_PhaseTable(pc, d0.w), a0
    jmp  (a0)

PlayerWeapon_FireForceFlame_PhaseTable:
    .4byte  PlayerWeapon_FireForceFlame_InitializeFireSequencePhase
    .4byte  PlayerWeapon_FireForceFlame_PrepareBurstRingPhase
    .4byte  PlayerWeapon_FireForceFlame_EmitBurstRingPhase
    .4byte  PlayerWeapon_FireForceFlame_WaitForReleasePhase

PlayerWeapon_FireForceFlame_InitializeFireSequencePhase:
    bset  #PlayerAttack_TransitionBit, playerAttackFlags(a5)
    move.w  playerShotTransitionDelay(a5), playerWeaponSequenceCounter(a5)
    move.w  #0x4, playerAttackStep(a5)

PlayerWeapon_FireForceFlame_PrepareBurstRingPhase:
    btst  #PadButton_BBit, playerHeldInput(a5)
    beq.w  PlayerWeapon_FireForceFlame_BeginReleasePhase
    move.w  playerWeaponSequenceCounter(a5), d0
    beq.opt  PlayerWeapon_FireForceFlame_PrepareBurstRingPhase.enter_active_phase
    subq.w  #0x1, d0
    move.w  d0, playerWeaponSequenceCounter(a5)
    bra.w  PlayerWeapon_SelectPoseFromInput
PlayerWeapon_FireForceFlame_PrepareBurstRingPhase.enter_active_phase:
    bclr  #PlayerAttack_TransitionBit, playerAttackFlags(a5)
    clr.w  playerWeaponSpawnParameter(a5)
    clr.w  playerWeaponSequenceCounter(a5)
    bset  #PlayerAttack_SustainedFireBit, playerAttackFlags(a5)
    move.w  #0x8, playerAttackStep(a5)

PlayerWeapon_FireForceFlame_EmitBurstRingPhase:
    btst  #PadButton_BBit, playerHeldInput(a5)
    beq.w  PlayerWeapon_FireForceFlame_BeginReleasePhase
    bsr.w  PlayerWeapon_SelectPoseFromInput
    move.w  playerWeaponSequenceCounter(a5), d0
    beq.opt  PlayerWeapon_FireForceFlame_EmitBurstRingPhase.countdown_expired
    subq.w  #0x1, d0
    move.w  d0, playerWeaponSequenceCounter(a5)
    rts
/* Force+Flame burst gate: require four unprotected auxiliary records before
 * flashing, then install one leader plus three linked $0180 records. Each
 * record gets allocator protection $40, owner bucket/credit bits, the leader link,
 * and a burst angle stepped by $4000 from the owner's aim.
 */
PlayerWeapon_FireForceFlame_EmitBurstRingPhase.countdown_expired:
    bsr.w  PlayerAuxiliaryRecordPool_FindFourthUnprotected
    bne.w  PlayerWeapon_FireForceFlame_EmitBurstRingPhase.return
    tst.w  playerWeaponSpawnParameter(a5)
    beq.w  PlayerWeapon_FireForceFlame_EmitBurstRingPhase.spawn_ring
PlayerWeapon_FireForceFlame_EmitBurstRingPhase.spawn_ring:
    bsr.w  PlayerWeapon_RestartMuzzleFlash
    move.b  #0xa9, d0
    jsr  SoundCommandQueue_Enqueue.l
    move.w  #PlayerFusedBurst_RepeatDelay, playerWeaponSequenceCounter(a5)
    bsr.w  PlayerAuxiliaryRecordPool_FindFreeOrRecycle
    move.w  #1<<RecRenderPosition_NoRecycleBit, recRenderState(a0)
    movea.l  a0, a2
    move.w  a2, playerWeaponSpawnParameter(a5)
    move.w  #ObjectSelector_FusedBurst, recType(a0)
    bsr.w  PlayerWeapon_SetSpawnBucketOneBeforeOwner
    move.b  recCollisionPolicy(a5), d0
    andi.b  #CollisionPolicy_OwnerMask, d0
    move.b  d0, recCollisionPolicy(a0)
    move.w  a2, projectileLeaderRecord(a0)
    move.w  playerWeaponAimAngle(a5), d2
    move.w  d2, projectileBurstStartAngle(a0)
    bsr.w  PlayerAuxiliaryRecordPool_FindFreeOrRecycle
    move.w  #1<<RecRenderPosition_NoRecycleBit, recRenderState(a0)
    move.w  #ObjectSelector_FusedBurst, recType(a0)
    bsr.w  PlayerWeapon_SetSpawnBucketOneBeforeOwner
    move.b  recCollisionPolicy(a5), d0
    andi.b  #CollisionPolicy_OwnerMask, d0
    move.b  d0, recCollisionPolicy(a0)
    move.w  a2, projectileLeaderRecord(a0)
    addi.w  #0x4000, d2
    move.w  d2, projectileBurstStartAngle(a0)
    bsr.w  PlayerAuxiliaryRecordPool_FindFreeOrRecycle
    move.w  #1<<RecRenderPosition_NoRecycleBit, recRenderState(a0)
    move.w  #ObjectSelector_FusedBurst, recType(a0)
    bsr.w  PlayerWeapon_SetSpawnBucketOneBeforeOwner
    move.b  recCollisionPolicy(a5), d0
    andi.b  #CollisionPolicy_OwnerMask, d0
    move.b  d0, recCollisionPolicy(a0)
    move.w  a2, projectileLeaderRecord(a0)
    addi.w  #0x4000, d2
    move.w  d2, projectileBurstStartAngle(a0)
    bsr.w  PlayerAuxiliaryRecordPool_FindFreeOrRecycle
    move.w  #1<<RecRenderPosition_NoRecycleBit, recRenderState(a0)
    move.w  #ObjectSelector_FusedBurst, recType(a0)
    bsr.w  PlayerWeapon_SetSpawnBucketOneBeforeOwner
    move.b  recCollisionPolicy(a5), d0
    andi.b  #CollisionPolicy_OwnerMask, d0
    move.b  d0, recCollisionPolicy(a0)
    move.w  a2, projectileLeaderRecord(a0)
    addi.w  #0x4000, d2
    move.w  d2, projectileBurstStartAngle(a0)
PlayerWeapon_FireForceFlame_EmitBurstRingPhase.return:
    rts

PlayerWeapon_FireForceFlame_BeginReleasePhase:
    bclr  #PlayerAttack_SustainedFireBit, playerAttackFlags(a5)
    bset  #PlayerAttack_TransitionBit, playerAttackFlags(a5)
    move.w  playerShotTransitionDelay(a5), playerWeaponSequenceCounter(a5)
    move.w  #0xc, playerAttackStep(a5)

PlayerWeapon_FireForceFlame_WaitForReleasePhase:
    btst  #PadButton_BBit, playerHeldInput(a5)
    bne.w  PlayerWeapon_FireForceFlame_InitializeFireSequencePhase
    move.w  playerWeaponSequenceCounter(a5), d0
    beq.opt  PlayerWeapon_FireForceFlame_WaitForReleasePhase.reset_sequence
    subq.w  #0x1, d0
    move.w  d0, playerWeaponSequenceCounter(a5)
    bra.w  PlayerWeapon_SelectPoseFromInput
PlayerWeapon_FireForceFlame_WaitForReleasePhase.reset_sequence:
    clr.w  playerAttackStep(a5)
    clr.b  playerAttackFlags(a5)
    rts

PlayerWeapon_FireChaserFlame:
    /* Six steps: ready -> wait for no protected records -> build eight links
       -> sustain -> release. Building ignores B and pose input; cursor +8 must
       equal the next reach. Allocation failure ends construction permanently,
       and cap testing follows allocation (a spare slot may be recycled).
       Sustain resumes B/pose checks and sound; it does not fill missing links. */
    move.w  playerAttackStep(a5), d0
    movea.l  PlayerWeapon_FireChaserFlame_PhaseTable(pc, d0.w), a0
    jmp  (a0)

PlayerWeapon_FireChaserFlame_PhaseTable:
    .4byte  PlayerWeapon_FireChaserFlame_InitializeFireSequencePhase
    .4byte  PlayerWeapon_FireChaserFlame_WaitForChainReadyPhase
    .4byte  PlayerWeapon_FireChaserFlame_WaitForChainStartPhase
    .4byte  PlayerWeapon_FireChaserFlame_EmitChainSegmentPhase
    .4byte  PlayerWeapon_FireChaserFlame_SustainChainBeamPhase
    .4byte  PlayerWeapon_FireChaserFlame_WaitForReleasePhase

PlayerWeapon_FireChaserFlame_InitializeFireSequencePhase:
    bset  #PlayerAttack_TransitionBit, playerAttackFlags(a5)
    move.w  playerShotTransitionDelay(a5), playerWeaponSequenceCounter(a5)
    move.w  #0x4, playerAttackStep(a5)

PlayerWeapon_FireChaserFlame_WaitForChainReadyPhase:
    btst  #PadButton_BBit, playerHeldInput(a5)
    beq.w  PlayerWeapon_FireChaserFlame_BeginReleasePhase
    move.w  playerWeaponSequenceCounter(a5), d0
    beq.opt  PlayerWeapon_FireChaserFlame_WaitForChainReadyPhase.enter_active_phase
    subq.w  #0x1, d0
    move.w  d0, playerWeaponSequenceCounter(a5)
    bra.w  PlayerWeapon_SelectPoseFromInput
PlayerWeapon_FireChaserFlame_WaitForChainReadyPhase.enter_active_phase:
    bclr  #PlayerAttack_TransitionBit, playerAttackFlags(a5)
    move.w  #0x8, playerAttackStep(a5)

PlayerWeapon_FireChaserFlame_WaitForChainStartPhase:
    btst  #PadButton_BBit, playerHeldInput(a5)
    beq.w  PlayerWeapon_FireChaserFlame_BeginReleasePhase
    bsr.w  PlayerWeapon_SelectPoseFromInput
    bsr.w  PlayerAuxiliaryRecordPool_FindProtected
    beq.opt  PlayerWeapon_ChaserFlame_BeginChainBeamPhase
    rts

PlayerWeapon_ChaserFlame_BeginChainBeamPhase:
    bset  #PlayerAttack_SustainedFireBit, playerAttackFlags(a5)
    clr.w  playerWeaponLoopSoundTimer(a5)
    clr.w  playerWeaponSequenceCounter(a5)
    clr.w  playerWeaponPathProgress(a5)
    addq.w  #0x4, playerAttackStep(a5)

PlayerWeapon_FireChaserFlame_EmitChainSegmentPhase:
    bsr.w  PlayerAuxiliaryRecordPool_FindFreeOrRecycle
    bne.opt  PlayerWeapon_ChaserFlame_BeginChainSustainPhase
    move.w  a0, playerWeaponSpawnParameter(a5)
    move.w  playerWeaponSequenceCounter(a5), d0
    cmpi.w  #PlayerDirectionalChain_Links, d0
    bge.opt  PlayerWeapon_ChaserFlame_BeginChainSustainPhase
    addq.w  #0x8, playerWeaponPathProgress(a5)
    move.w  playerWeaponSequenceCounter(a5), d0
    asl.w  #0x1, d0
    lea.l  PlayerWeapon_ChaserFlameSegmentReachTable(pc), a0
    vanilla_nop
    move.w  (a0, d0.w), d0
    cmp.w  playerWeaponPathProgress(a5), d0
    bne.opt  PlayerWeapon_FireChaserFlame_EmitChainSegmentPhase.return
    bsr.w  PlayerWeapon_RestartMuzzleFlash
    bsr.w  PlayerWeapon_RetriggerChaserFlameLoopSound
    movea.w  playerWeaponSpawnParameter(a5), a0
    move.w  #ObjectSelector_DirectionalChain, recType(a0)
    bsr.w  PlayerWeapon_SetSpawnBucketOneBeforeOwner
    move.b  recCollisionPolicy(a5), d0
    andi.b  #CollisionPolicy_OwnerMask, d0
    move.b  d0, recCollisionPolicy(a0)
    move.w  playerWeaponSequenceCounter(a5), projectileChainIndex(a0)
    addq.w  #0x1, playerWeaponSequenceCounter(a5)
PlayerWeapon_FireChaserFlame_EmitChainSegmentPhase.return:
    rts

PlayerWeapon_ChaserFlameSegmentReachTable:
    .2byte  0x0008,0x0018,0x0028,0x0038,0x0048 /* links 0..4: two-call gaps */
    .2byte  0x0050,0x0058,0x0060 /* links 5..7: one-call gaps */

PlayerWeapon_ChaserFlame_BeginChainSustainPhase:
    move.w  #0x10, playerAttackStep(a5)

PlayerWeapon_FireChaserFlame_SustainChainBeamPhase:
    btst  #PadButton_BBit, playerHeldInput(a5)
    beq.opt  PlayerWeapon_FireChaserFlame_BeginReleasePhase
    bsr.w  PlayerWeapon_SelectPoseFromInput
    bra.opt  PlayerWeapon_RetriggerChaserFlameLoopSound

PlayerWeapon_FireChaserFlame_BeginReleasePhase:
    bclr  #PlayerAttack_SustainedFireBit, playerAttackFlags(a5)
    bset  #PlayerAttack_TransitionBit, playerAttackFlags(a5)
    move.w  playerShotTransitionDelay(a5), playerWeaponSequenceCounter(a5)
    move.w  #0x14, playerAttackStep(a5)

PlayerWeapon_FireChaserFlame_WaitForReleasePhase:
    btst  #PadButton_BBit, playerHeldInput(a5)
    bne.w  PlayerWeapon_FireChaserFlame_InitializeFireSequencePhase
    move.w  playerWeaponSequenceCounter(a5), d0
    beq.opt  PlayerWeapon_FireChaserFlame_WaitForReleasePhase.reset_sequence
    subq.w  #0x1, d0
    move.w  d0, playerWeaponSequenceCounter(a5)
    bra.w  PlayerWeapon_SelectPoseFromInput
PlayerWeapon_FireChaserFlame_WaitForReleasePhase.reset_sequence:
    clr.w  playerAttackStep(a5)
    clr.b  playerAttackFlags(a5)
    rts

PlayerWeapon_RetriggerChaserFlameLoopSound:
/*
 * The same three-call retrigger as
 * PlayerWeapon_RetriggerFlameLoopSound, with this combination's own effect.
 */
    tst.w  playerWeaponLoopSoundTimer(a5)
    bne.opt  PlayerWeapon_RetriggerChaserFlameLoopSound.sound_wait
    move.w  #0x2, playerWeaponLoopSoundTimer(a5)
    move.b  #Sfx_WeaponChaserFlameLoop, d0
    jmp  SoundCommandQueue_Enqueue.l
PlayerWeapon_RetriggerChaserFlameLoopSound.sound_wait:
    subq.w  #0x1, playerWeaponLoopSoundTimer(a5)
    rts

/*
 * Player-owned auxiliary-record pool allocation and search helpers.
 *
 * Player 1 ($FFFFA400) owns eight $60-byte records at
 * $FFFFBFC0-$FFFFC2BF; player 2 uses $FFFFC380-$FFFFC67F. Record word $00 is
 * the occupied/type field. Bit 6 of byte $03 marks a record that the recycling
 * path must preserve.
 */

/*
 * @input A5 fixed player owner; exact Player1Record selects P1, all others P2
 * @output A0 first zero-selector slot, or half-open pool end when full
 * @output A1 half-open pool end
 * @trash A0 A1
 * @note Z=1 success, NZVC=4; full NZVC=0 after clearing CMPA's Z. X retained.
 *       All data registers survive. Neither path initializes or clears RAM.
 */
PlayerAuxiliaryRecordPool_FindFree:
    cmpa.w  #Player1Record, a5
    bne.opt  PlayerAuxiliaryRecordPool_FindFree_UsePlayer2Pool
    lea.l  AuxiliaryObjectPoolsStart.w, a0
    lea.l  Player1AuxiliaryPoolEnd.w, a1
    bra.opt  PlayerAuxiliaryRecordPool_FindFree_Scan
PlayerAuxiliaryRecordPool_FindFree_UsePlayer2Pool:
    lea.l  Player2AuxiliaryPoolStart.w, a0
    lea.l  Player2AuxiliaryPoolEnd.w, a1
PlayerAuxiliaryRecordPool_FindFree_Scan:
    tst.w  recType(a0)
    beq.opt  PlayerAuxiliaryRecordPool_FindFree_Return
    lea.l  ObjectRecordSize(a0), a0
    cmpa.l  a1, a0
    bcs.s  PlayerAuxiliaryRecordPool_FindFree_Scan
    andi.b  #0xFB, ccr
PlayerAuxiliaryRecordPool_FindFree_Return:
    rts
PlayerAuxiliaryRecordPool_FindFreeOrRecycle:
/*
 * Prefer the first zero selector, retaining its stale fields. A full pool
 * instead clears all 24 longwords of the first slot without byte $03 bit 6.
 * @input A5 fixed player owner
 * @output A0 selected slot, or pool end on all-protected failure
 * @output A1 pool end on free/failure; selected slot +$60 on recycle
 * @trash D0 A0 A1
 * @effect only the recycle path clears the selected record
 * @note Z=1 success; D0=pool start for free, 0 for recycle, 1 for failure.
 *       Failure Z=0; other NZVC=0, X retained. No selector is installed here.
 */
    cmpa.w  #Player1Record, a5
    bne.opt  PlayerAuxiliaryRecordPool_FindFreeOrRecycle_UsePlayer2Pool
    lea.l  AuxiliaryObjectPoolsStart.w, a0
    lea.l  Player1AuxiliaryPoolEnd.w, a1
    bra.opt  PlayerAuxiliaryRecordPool_FindFreeOrRecycle_Initialize
PlayerAuxiliaryRecordPool_FindFreeOrRecycle_UsePlayer2Pool:
    lea.l  Player2AuxiliaryPoolStart.w, a0
    lea.l  Player2AuxiliaryPoolEnd.w, a1
PlayerAuxiliaryRecordPool_FindFreeOrRecycle_Initialize:
    move.l  a0, d0
PlayerAuxiliaryRecordPool_FindFreeOrRecycle_ScanFree:
    tst.w  recType(a0)
    beq.opt  PlayerAuxiliaryRecordPool_FindFreeOrRecycle_Return
    lea.l  ObjectRecordSize(a0), a0
    cmpa.l  a1, a0
    bcs.s  PlayerAuxiliaryRecordPool_FindFreeOrRecycle_ScanFree
    movea.l  d0, a0
PlayerAuxiliaryRecordPool_FindFreeOrRecycle_ScanRecyclable:
    btst  #RecRenderPosition_NoRecycleBit, recRenderPositionFlags(a0)
    beq.opt  PlayerAuxiliaryRecordPool_RecycleRecord
    lea.l  ObjectRecordSize(a0), a0
    cmpa.l  a1, a0
    bcs.s  PlayerAuxiliaryRecordPool_FindFreeOrRecycle_ScanRecyclable
    moveq  #1, d0
PlayerAuxiliaryRecordPool_FindFreeOrRecycle_Return:
    rts
PlayerAuxiliaryRecordPool_RecycleRecord:
/*
 * Clear exactly one complete $60-byte record (24 longwords).
 */
    movea.l  a0, a1
    moveq  #0, d0
    move.l  d0, (a1)+
    move.l  d0, (a1)+
    move.l  d0, (a1)+
    move.l  d0, (a1)+
    move.l  d0, (a1)+
    move.l  d0, (a1)+
    move.l  d0, (a1)+
    move.l  d0, (a1)+
    move.l  d0, (a1)+
    move.l  d0, (a1)+
    move.l  d0, (a1)+
    move.l  d0, (a1)+
    move.l  d0, (a1)+
    move.l  d0, (a1)+
    move.l  d0, (a1)+
    move.l  d0, (a1)+
    move.l  d0, (a1)+
    move.l  d0, (a1)+
    move.l  d0, (a1)+
    move.l  d0, (a1)+
    move.l  d0, (a1)+
    move.l  d0, (a1)+
    move.l  d0, (a1)+
    move.l  d0, (a1)+
    rts
PlayerAuxiliaryRecordPool_FindProtected:
/*
 * Return first byte $03 bit-6 slot regardless of selector, or pool end.
 * A0/A1 scratch; other GP registers retained. Found Z=0; absent Z=1 from
 * endpoint equality. No record writes; X retained, other CCR path-dependent.
 */
    cmpa.w  #Player1Record, a5
    bne.opt  PlayerAuxiliaryRecordPool_FindProtected_UsePlayer2Pool
    lea.l  AuxiliaryObjectPoolsStart.w, a0
    lea.l  Player1AuxiliaryPoolEnd.w, a1
    bra.opt  PlayerAuxiliaryRecordPool_FindProtected_Scan
PlayerAuxiliaryRecordPool_FindProtected_UsePlayer2Pool:
    lea.l  Player2AuxiliaryPoolStart.w, a0
    lea.l  Player2AuxiliaryPoolEnd.w, a1
PlayerAuxiliaryRecordPool_FindProtected_Scan:
    btst  #RecRenderPosition_NoRecycleBit, recRenderPositionFlags(a0)
    bne.opt  PlayerAuxiliaryRecordPool_FindProtected_Return
    lea.l  ObjectRecordSize(a0), a0
    cmpa.l  a1, a0
    bne.s  PlayerAuxiliaryRecordPool_FindProtected_Scan
PlayerAuxiliaryRecordPool_FindProtected_Return:
    rts
PlayerAuxiliaryRecordPool_FindOccupied:
/*
 * Unrooted helper: first nonzero selector, or pool end. A0/A1 scratch; other
 * GP registers retained. Found Z=0, absent Z=1; X retained. No record writes.
 */
    cmpa.w  #Player1Record, a5
    bne.opt  PlayerAuxiliaryRecordPool_FindOccupied_UsePlayer2Pool
    lea.l  AuxiliaryObjectPoolsStart.w, a0
    lea.l  Player1AuxiliaryPoolEnd.w, a1
    bra.opt  PlayerAuxiliaryRecordPool_FindOccupied_Scan
PlayerAuxiliaryRecordPool_FindOccupied_UsePlayer2Pool:
    lea.l  Player2AuxiliaryPoolStart.w, a0
    lea.l  Player2AuxiliaryPoolEnd.w, a1
PlayerAuxiliaryRecordPool_FindOccupied_Scan:
    tst.w  recType(a0)
    bne.opt  PlayerAuxiliaryRecordPool_FindOccupied_Return
    lea.l  ObjectRecordSize(a0), a0
    cmpa.l  a1, a0
    bne.s  PlayerAuxiliaryRecordPool_FindOccupied_Scan
PlayerAuxiliaryRecordPool_FindOccupied_Return:
    rts
PlayerAuxiliaryRecordPool_FindFourthUnprotected:
/*
 * Return the fourth byte $03 bit-6-clear slot, whether occupied or free.
 * D0/A0/A1 scratch; Z=1 success with D0 low word 0, high word retained.
 * Exhaustion returns full D0=1/Z=0. No RAM writes, CCR/X path-dependent.
 */
    cmpa.w  #Player1Record, a5
    bne.opt  PlayerAuxiliaryRecordPool_FindFourth_UsePlayer2Pool
    lea.l  AuxiliaryObjectPoolsStart.w, a0
    lea.l  Player1AuxiliaryPoolEnd.w, a1
    bra.opt  PlayerAuxiliaryRecordPool_FindFourth_Initialize
PlayerAuxiliaryRecordPool_FindFourth_UsePlayer2Pool:
    lea.l  Player2AuxiliaryPoolStart.w, a0
    lea.l  Player2AuxiliaryPoolEnd.w, a1
PlayerAuxiliaryRecordPool_FindFourth_Initialize:
    move.w  #0x4, d0
PlayerAuxiliaryRecordPool_FindFourth_Scan:
    btst  #RecRenderPosition_NoRecycleBit, recRenderPositionFlags(a0)
    bne.opt  PlayerAuxiliaryRecordPool_FindFourth_Next
    subq.w  #0x1, d0
    beq.opt  PlayerAuxiliaryRecordPool_FindFourth_Return
PlayerAuxiliaryRecordPool_FindFourth_Next:
    lea.l  ObjectRecordSize(a0), a0
    cmpa.l  a1, a0
    bne.s  PlayerAuxiliaryRecordPool_FindFourth_Scan
    moveq  #1, d0
PlayerAuxiliaryRecordPool_FindFourth_Return:
    rts

/* Fixed muzzle slots restart on emission; the auxiliary scheduler updates them.
 * Position is captured once from the owner's integer muzzle offset. Four
 * visible updates alternate two 2x2 frames; the fifth requests retirement. */

PlayerWeapon_RestartMuzzleFlash:
/*
 * Marks an emission event in playerAttackFlags.3, then installs the fixed
 * record. The lifecycle word is cleared before the type word is written, so an
 * already-live record restarts from its initialization branch.
 */
    bset  #PlayerAttack_EmissionBit, playerAttackFlags(a5)
    cmpa.w  #Player1Record, a5
    bne.opt  PlayerWeapon_RestartMuzzleFlash.player_two
    lea.l  Player1MuzzleFlashRecord.w, a4
    bra.opt  PlayerWeapon_RestartMuzzleFlash.configure
PlayerWeapon_RestartMuzzleFlash.player_two:
    lea.l  Player2MuzzleFlashRecord.w, a4
PlayerWeapon_RestartMuzzleFlash.configure:
    clr.w  recState(a4)
    move.w  #ObjectSelector_PlayerMuzzleFlash, recType(a4)
    move.w  a5, muzzleFlashOwnerRecord(a4)
    bsr.w  PlayerWeapon_SetSpawnBucketTwoBeforeOwner
    move.w  recTileAttributes(a5), recTileAttributes(a4)
    rts

/*
 * @input A5 muzzle record; valid short owner link, zero/nonzero lifecycle word
 * @trash D0 D1 A0
 * @effect zero state captures integer owner position plus offset, credit bits,
 *         single-sprite descriptor, render-enable and countdown; fractions survive
 * @effect every update decrements the countdown; negative requests retirement,
 *         otherwise frame parity selects $584/$588 with only owner priority retained
 * @note Initialization ticks immediately (4 -> 3). Four visible updates, then
 *       retirement on the fifth. Later updates do not follow owner position.
 *       Data-register high words survive; CCR/X path-dependent. No direct VDP writes.
 */
PlayerMuzzleFlash_Update:
    move.w  recState(a5), d0
    bne.opt  PlayerMuzzleFlash_Update.countdown
    move.w  #RecControl_RenderEnabled, recRenderState(a5)
    move.l  #SingleSprite_Size16x16<<16|SingleSprite_Center16x16, recSingleSpriteSizeAndLink(a5)
    move.w  #PlayerMuzzleFlash_VisibleUpdates, muzzleFlashCountdown(a5)
    movea.w  muzzleFlashOwnerRecord(a5), a0
    move.b  recCollisionPolicy(a0), d0
    andi.b  #CollisionPolicy_OwnerMask, d0
    move.b  d0, recCollisionPolicy(a5)
    move.w  recScreenX(a0), d0
    move.w  recScreenY(a0), d1
    add.w  playerFrameOffsetX(a0), d0
    add.w  playerFrameOffsetY(a0), d1
    move.w  d0, recScreenX(a5)
    move.w  d1, recScreenY(a5)
    move.w  #RecState_Active, recState(a5)
PlayerMuzzleFlash_Update.countdown:
    subq.w  #0x1, muzzleFlashCountdown(a5)
    bmi.opt  PlayerMuzzleFlash_Update.expire
    movea.w  muzzleFlashOwnerRecord(a5), a0
    bra.opt  PlayerMuzzleFlash_Update.set_attribute
PlayerMuzzleFlash_Update.expire:
    move.w  #RecControl_Retire, recRenderState(a5)
    rts
PlayerMuzzleFlash_Update.set_attribute:
/*
 * Only the owner's priority bit survives; the flip bit is deliberately not
 * carried over, so the sprite never mirrors with the player.
 */
    move.w  recTileAttributes(a0), d0
    andi.w  #VDP_TilePriority, d0
    btst  #SceneFrame_ParityBit, SceneFrameCounter_LowByte.w
    bne.opt  PlayerMuzzleFlash_Update.alternate_frame
    ori.w  #MuzzleFlash_TileEven, d0
    move.w  d0, recTileAttributes(a5)
    rts
PlayerMuzzleFlash_Update.alternate_frame:
    ori.w  #MuzzleFlash_TileOdd, d0
    move.w  d0, recTileAttributes(a5)
    rts

PlayerWeapon_SetSpawnBucketTwoBeforeOwner:
    /* Byte subtraction followed by a sign test, not unsigned saturation.
       Authored bucket offsets 0..$7C saturate at zero; out-of-domain bytes wrap. */
    move.b  recRenderPriorityBucket(a5), d0
    subq.b  #0x8, d0
    bpl.opt  PlayerWeapon_SetSpawnBucketTwoBeforeOwner.store
    clr.b  d0
PlayerWeapon_SetSpawnBucketTwoBeforeOwner.store:
    move.b  d0, recRenderPriorityBucket(a4)
    rts

PlayerWeapon_SetSpawnBucketOneBeforeOwner:
    move.b  recRenderPriorityBucket(a5), d0
    subq.b  #0x4, d0
    bpl.opt  PlayerWeapon_SetSpawnBucketOneBeforeOwner.store
    clr.b  d0
PlayerWeapon_SetSpawnBucketOneBeforeOwner.store:
    move.b  d0, recRenderPriorityBucket(a0)
    rts
