/* MODULE OWNERSHIP */
/* @module linked_player_types $01567C $016BF6 */
/* @region m68k_code linked_player_driver_update $01567C $0156F0 */
/* @region pointer_table linkedplayerdriverlifecyclephasetable $0156F0 $01572C */
/* @region m68k_code linked_player_death_check $01572C $01580C */
/* @region structured_data playerlinked_carried_weapon_record_selector_table $01580C $015814 */
/* @region m68k_code linked_player_init_pair $015814 $015920 */
/* @region structured_data playerlinkedpadtables $015920 $015980 */
/* @region m68k_code linked_player_movement_states $015980 $015FBE */
/* @region structured_data playerlinkeddeceleration $015FBE $015FFE */
/* @region m68k_code linked_player_vel_from_angle $015FFE $01601A */
/* @region structured_data playerlinkedanglevelocity $01601A $01605A */
/* @region m68k_code linked_player_link_partner $01605A $016150 */
/* @region structured_data linkedplayercornersatellitecornerindextable $016150 $016170 */
/* @region m68k_code linked_player_spawn_satellites $016170 $0161EC */
/* @region pointer_table linkedplayerdriveranimationseta $0161EC $01620C */
/* @region m68k_code linked_player_upward_anim $01620C $016234 */
/* @region pointer_table linkedplayerdriveranimationsetb $016234 $016254 */
/* @region m68k_code linked_player_downward_anim $016254 $01627C */
/* @region pointer_table linkedplayerdriveranimationsetc $01627C $01629C */
/* @region m68k_code linked_player_level_shot_anim $01629C $0162CC */
/* @region pointer_table linkedplayerdriveranimationsetavariant $0162CC $0162EC */
/* @region m68k_code linked_player_up_shot_anim $0162EC $01631C */
/* @region pointer_table linkedplayerdriveranimationsetbvariant $01631C $01633C */
/* @region m68k_code linked_player_down_shot_anim $01633C $01636C */
/* @region pointer_table linkedplayerdriveranimationsetcvariant $01636C $01638C */
/* @region m68k_code linked_player_frame_offsets $01638C $016424 */
/* @region pointer_table linkedplayerorbitingpartnerlifecyclephasetable $016424 $016448 */
/* @region m68k_code orbit_partner_init_and_states $016448 $01693E */
/* @region structured_data playerlinkedpadsnapangletable $01693E $01695E */
/* @region m68k_code orbit_partner_position $01695E $016A50 */
/* @region pointer_table linkedplayerorbitingpartneranimationset $016A50 $016A70 */
/* @region m68k_code orbit_partner_shot_anim $016A70 $016A9E */
/* @region pointer_table linkedplayerorbitingpartneranimationsetvariant $016A9E $016ABE */
/* @region m68k_code corner_satellite_update $016ABE $016B3E */
/* @region structured_data linkedplayercornersatellitecornerradius8 $016B3E $016B56 */
/* @region m68k_code corner_satellite_position $016B56 $016B7A */
/* @region structured_data linkedplayercornersatellitecornerradius4 $016B7A $016B8A */
/* @region structured_data linkedplayercornersatelliteanimation $016B8A $016B9E */
/* @region m68k_code falling_child_update $016B9E $016BF0 */
/* @region structured_data linkedplayerfallingchildframe $016BF0 $016BF6 */
/* @external Angle_FromDeltaXY $003202 */
/* @external AppearanceScript_BurstPal0 $05639C */
/* @external AppearanceScript_BurstPal3 $05663A */
/* @external CosineTable $0297FC */
/* @external IntegerSquareRoot $003526 */
/* @external PlayerAPressModeCycle_Update $00F500 */
/* @external PlayerAuxiliaryRecordPool_FindFree $0189C6 */
/* @external PlayerBoundary_ResolveEnabledAxes $012BA0 */
/* @external PlayerShot_UpdateAndSelectHitbox $01776A */
/* @external PlayerTimer7C_UpdateFlags $00F61A */
/* @external LinkedPlayerDriver_LevelShotAnimation_Angle0 $0DCB50 */
/* @external LinkedPlayerDriver_LevelShotAnimation_Angle1 $0DCBF4 */
/* @external LinkedPlayerDriver_LevelShotAnimation_Angle2 $0DCC98 */
/* @external LinkedPlayerDriver_LevelShotAnimation_Angle3 $0DCD3C */
/* @external LinkedPlayerDriver_LevelShotAnimation_Angle4 $0DCDE0 */
/* @external LinkedPlayerDriver_LevelShotAnimation_Angle5 $0DCE84 */
/* @external LinkedPlayerDriver_LevelShotAnimation_Angle6 $0DCA08 */
/* @external LinkedPlayerDriver_LevelShotAnimation_Angle7 $0DCAAC */
/* @external LinkedPlayerDriver_LevelAnimation_Angle0 $0DCB18 */
/* @external LinkedPlayerDriver_LevelAnimation_Angle1 $0DCBBC */
/* @external LinkedPlayerDriver_LevelAnimation_Angle2 $0DCC60 */
/* @external LinkedPlayerDriver_LevelAnimation_Angle3 $0DCD04 */
/* @external LinkedPlayerDriver_LevelAnimation_Angle4 $0DCDA8 */
/* @external LinkedPlayerDriver_LevelAnimation_Angle5 $0DCE4C */
/* @external LinkedPlayerDriver_LevelAnimation_Angle6 $0DC9D0 */
/* @external LinkedPlayerDriver_LevelAnimation_Angle7 $0DCA74 */
/* @external LinkedPlayerDriver_UpwardShotAnimation_Angle0 $0DD090 */
/* @external LinkedPlayerDriver_UpwardShotAnimation_Angle1 $0DD134 */
/* @external LinkedPlayerDriver_UpwardShotAnimation_Angle2 $0DD1D8 */
/* @external LinkedPlayerDriver_UpwardShotAnimation_Angle3 $0DD27C */
/* @external LinkedPlayerDriver_UpwardShotAnimation_Angle4 $0DD320 */
/* @external LinkedPlayerDriver_UpwardShotAnimation_Angle5 $0DD3C4 */
/* @external LinkedPlayerDriver_UpwardShotAnimation_Angle6 $0DCF48 */
/* @external LinkedPlayerDriver_UpwardShotAnimation_Angle7 $0DCFEC */
/* @external LinkedPlayerDriver_UpwardAnimation_Angle0 $0DD058 */
/* @external LinkedPlayerDriver_UpwardAnimation_Angle1 $0DD0FC */
/* @external LinkedPlayerDriver_UpwardAnimation_Angle2 $0DD1A0 */
/* @external LinkedPlayerDriver_UpwardAnimation_Angle3 $0DD244 */
/* @external LinkedPlayerDriver_UpwardAnimation_Angle4 $0DD2E8 */
/* @external LinkedPlayerDriver_UpwardAnimation_Angle5 $0DD38C */
/* @external LinkedPlayerDriver_UpwardAnimation_Angle6 $0DCF10 */
/* @external LinkedPlayerDriver_UpwardAnimation_Angle7 $0DCFB4 */
/* @external LinkedPlayerDriver_DownwardShotAnimation_Angle0 $0DD5D0 */
/* @external LinkedPlayerDriver_DownwardShotAnimation_Angle1 $0DD674 */
/* @external LinkedPlayerDriver_DownwardShotAnimation_Angle2 $0DD718 */
/* @external LinkedPlayerDriver_DownwardShotAnimation_Angle3 $0DD7BC */
/* @external LinkedPlayerDriver_DownwardShotAnimation_Angle4 $0DD860 */
/* @external LinkedPlayerDriver_DownwardShotAnimation_Angle5 $0DD904 */
/* @external LinkedPlayerDriver_DownwardShotAnimation_Angle6 $0DD488 */
/* @external LinkedPlayerDriver_DownwardShotAnimation_Angle7 $0DD52C */
/* @external LinkedPlayerDriver_DownwardAnimation_Angle0 $0DD598 */
/* @external LinkedPlayerDriver_DownwardAnimation_Angle1 $0DD63C */
/* @external LinkedPlayerDriver_DownwardAnimation_Angle2 $0DD6E0 */
/* @external LinkedPlayerDriver_DownwardAnimation_Angle3 $0DD784 */
/* @external LinkedPlayerDriver_DownwardAnimation_Angle4 $0DD828 */
/* @external LinkedPlayerDriver_DownwardAnimation_Angle5 $0DD8CC */
/* @external LinkedPlayerDriver_DownwardAnimation_Angle6 $0DD450 */
/* @external LinkedPlayerDriver_DownwardAnimation_Angle7 $0DD4F4 */
/* @external LinkedPlayerDriver_AttachmentIntro_AnimationInitial $0DC600 */
/* @external LinkedPlayerDriver_AttachmentIntro_AnimationMidpoint $0DC628 */
/* @external LinkedPlayerDriver_PairTeardown_Animation $0DC9B0 */
/* @external LinkedPlayerDriver_StageHandoffWait_Animation $0DC688 */
/* @external LinkedPlayerDriver_StageHandoffFinish_AnimationMidpoint $0DC660 */
/* @external LinkedPlayerOrbitingPartner_OrbitShotAnimation_Angle0 $0DC7A8 */
/* @external LinkedPlayerOrbitingPartner_OrbitShotAnimation_Angle1 $0DC804 */
/* @external LinkedPlayerOrbitingPartner_OrbitShotAnimation_Angle2 $0DC860 */
/* @external LinkedPlayerOrbitingPartner_OrbitShotAnimation_Angle3 $0DC8BC */
/* @external LinkedPlayerOrbitingPartner_OrbitShotAnimation_Angle4 $0DC918 */
/* @external LinkedPlayerOrbitingPartner_OrbitShotAnimation_Angle5 $0DC974 */
/* @external LinkedPlayerOrbitingPartner_OrbitShotAnimation_Angle6 $0DC6F0 */
/* @external LinkedPlayerOrbitingPartner_OrbitShotAnimation_Angle7 $0DC74C */
/* @external LinkedPlayerOrbitingPartner_OrbitAnimation_Angle0 $0DC788 */
/* @external LinkedPlayerOrbitingPartner_OrbitAnimation_Angle1 $0DC7E4 */
/* @external LinkedPlayerOrbitingPartner_OrbitAnimation_Angle2 $0DC840 */
/* @external LinkedPlayerOrbitingPartner_OrbitAnimation_Angle3 $0DC89C */
/* @external LinkedPlayerOrbitingPartner_OrbitAnimation_Angle4 $0DC8F8 */
/* @external LinkedPlayerOrbitingPartner_OrbitAnimation_Angle5 $0DC954 */
/* @external LinkedPlayerOrbitingPartner_OrbitAnimation_Angle6 $0DC6D0 */
/* @external LinkedPlayerOrbitingPartner_OrbitAnimation_Angle7 $0DC72C */
/* @external Projectile_FindFreeRecordBelowOwnerPool $01A21C */
/* @external SineTable $02977C */
/* @external SoundCommandQueue_Enqueue $003196 */
/* @external SpawnVelocityScriptAppearance_WithScript0563EE $02A334 */
/* @external SpawnVelocityScriptAppearance_WithScript056450 $02A33E */
/* END MODULE OWNERSHIP */
/*
 * Spaceflight's fixed driver/orbiting-partner pair and its burst/debris children.
 * Player Select assigns the roles; each role owns a separate lifecycle table.
 * Cached animations use the shared bank; children use local packed pieces.
 * Visible craft/character identities and the unrooted partner reaction entries
 * remain structural. Phase/index offsets and short links are unchecked.
 */

    .section .rom.linked_player_types,"ax",@progbits

    .global LinkedPlayerDriver_Update
    .global LinkedPlayerOrbitingPartner_Update
    .global LinkedPlayerCornerSatellite_Update
    .global LinkedPlayerFallingChild_Update

    .extern Angle_FromDeltaXY
    .extern AppearanceScript_BurstPal0
    .extern AppearanceScript_BurstPal3
    .extern CosineTable
    .extern IntegerSquareRoot
    .extern PlayerAPressModeCycle_Update
    .extern PlayerAuxiliaryRecordPool_FindFree
    .extern PlayerBoundary_ResolveEnabledAxes
    .extern PlayerShot_UpdateAndSelectHitbox
    .extern PlayerTimer7C_UpdateFlags
    .extern LinkedPlayerDriver_LevelShotAnimation_Angle0
    .extern LinkedPlayerDriver_LevelShotAnimation_Angle1
    .extern LinkedPlayerDriver_LevelShotAnimation_Angle2
    .extern LinkedPlayerDriver_LevelShotAnimation_Angle3
    .extern LinkedPlayerDriver_LevelShotAnimation_Angle4
    .extern LinkedPlayerDriver_LevelShotAnimation_Angle5
    .extern LinkedPlayerDriver_LevelShotAnimation_Angle6
    .extern LinkedPlayerDriver_LevelShotAnimation_Angle7
    .extern LinkedPlayerDriver_LevelAnimation_Angle0
    .extern LinkedPlayerDriver_LevelAnimation_Angle1
    .extern LinkedPlayerDriver_LevelAnimation_Angle2
    .extern LinkedPlayerDriver_LevelAnimation_Angle3
    .extern LinkedPlayerDriver_LevelAnimation_Angle4
    .extern LinkedPlayerDriver_LevelAnimation_Angle5
    .extern LinkedPlayerDriver_LevelAnimation_Angle6
    .extern LinkedPlayerDriver_LevelAnimation_Angle7
    .extern LinkedPlayerDriver_UpwardShotAnimation_Angle0
    .extern LinkedPlayerDriver_UpwardShotAnimation_Angle1
    .extern LinkedPlayerDriver_UpwardShotAnimation_Angle2
    .extern LinkedPlayerDriver_UpwardShotAnimation_Angle3
    .extern LinkedPlayerDriver_UpwardShotAnimation_Angle4
    .extern LinkedPlayerDriver_UpwardShotAnimation_Angle5
    .extern LinkedPlayerDriver_UpwardShotAnimation_Angle6
    .extern LinkedPlayerDriver_UpwardShotAnimation_Angle7
    .extern LinkedPlayerDriver_UpwardAnimation_Angle0
    .extern LinkedPlayerDriver_UpwardAnimation_Angle1
    .extern LinkedPlayerDriver_UpwardAnimation_Angle2
    .extern LinkedPlayerDriver_UpwardAnimation_Angle3
    .extern LinkedPlayerDriver_UpwardAnimation_Angle4
    .extern LinkedPlayerDriver_UpwardAnimation_Angle5
    .extern LinkedPlayerDriver_UpwardAnimation_Angle6
    .extern LinkedPlayerDriver_UpwardAnimation_Angle7
    .extern LinkedPlayerDriver_DownwardShotAnimation_Angle0
    .extern LinkedPlayerDriver_DownwardShotAnimation_Angle1
    .extern LinkedPlayerDriver_DownwardShotAnimation_Angle2
    .extern LinkedPlayerDriver_DownwardShotAnimation_Angle3
    .extern LinkedPlayerDriver_DownwardShotAnimation_Angle4
    .extern LinkedPlayerDriver_DownwardShotAnimation_Angle5
    .extern LinkedPlayerDriver_DownwardShotAnimation_Angle6
    .extern LinkedPlayerDriver_DownwardShotAnimation_Angle7
    .extern LinkedPlayerDriver_DownwardAnimation_Angle0
    .extern LinkedPlayerDriver_DownwardAnimation_Angle1
    .extern LinkedPlayerDriver_DownwardAnimation_Angle2
    .extern LinkedPlayerDriver_DownwardAnimation_Angle3
    .extern LinkedPlayerDriver_DownwardAnimation_Angle4
    .extern LinkedPlayerDriver_DownwardAnimation_Angle5
    .extern LinkedPlayerDriver_DownwardAnimation_Angle6
    .extern LinkedPlayerDriver_DownwardAnimation_Angle7
    .extern LinkedPlayerDriver_AttachmentIntro_AnimationInitial
    .extern LinkedPlayerDriver_AttachmentIntro_AnimationMidpoint
    .extern LinkedPlayerDriver_PairTeardown_Animation
    .extern LinkedPlayerDriver_StageHandoffWait_Animation
    .extern LinkedPlayerDriver_StageHandoffFinish_AnimationMidpoint
    .extern LinkedPlayerOrbitingPartner_OrbitShotAnimation_Angle0
    .extern LinkedPlayerOrbitingPartner_OrbitShotAnimation_Angle1
    .extern LinkedPlayerOrbitingPartner_OrbitShotAnimation_Angle2
    .extern LinkedPlayerOrbitingPartner_OrbitShotAnimation_Angle3
    .extern LinkedPlayerOrbitingPartner_OrbitShotAnimation_Angle4
    .extern LinkedPlayerOrbitingPartner_OrbitShotAnimation_Angle5
    .extern LinkedPlayerOrbitingPartner_OrbitShotAnimation_Angle6
    .extern LinkedPlayerOrbitingPartner_OrbitShotAnimation_Angle7
    .extern LinkedPlayerOrbitingPartner_OrbitAnimation_Angle0
    .extern LinkedPlayerOrbitingPartner_OrbitAnimation_Angle1
    .extern LinkedPlayerOrbitingPartner_OrbitAnimation_Angle2
    .extern LinkedPlayerOrbitingPartner_OrbitAnimation_Angle3
    .extern LinkedPlayerOrbitingPartner_OrbitAnimation_Angle4
    .extern LinkedPlayerOrbitingPartner_OrbitAnimation_Angle5
    .extern LinkedPlayerOrbitingPartner_OrbitAnimation_Angle6
    .extern LinkedPlayerOrbitingPartner_OrbitAnimation_Angle7
    .extern Projectile_FindFreeRecordBelowOwnerPool
    .extern SineTable
    .extern SoundCommandQueue_Enqueue
    .extern SpawnVelocityScriptAppearance_WithScript0563EE
    .extern SpawnVelocityScriptAppearance_WithScript056450

    .include "../../gnu/shared_routines.inc"

    .include "../../gnu/game_ram.inc"
    .include "../../gnu/trig_wave.inc"
    .include "../../gnu/hardware/input.inc"
    .include "../../gnu/objects/record_fields.inc"
    .include "../../gnu/objects/render_fields.inc"
#include "../../gnu/objects/collision_fields.inc"
    .include "../../gnu/objects/selectors.inc"
    .include "../../gnu/game/player_fields.inc"
    .include "../../gnu/system/vblank_tasks.inc"
    .include "../../gnu/hardware/vdp.inc"
    .include "../../gnu/sound/sound_control.inc"
    .include "../../gnu/game/hud.inc"

    /* ScriptedAppearance records consume +$48 as their script cursor. */
    .equ ScriptedAppearanceRecord_ScriptCursor, 0x48

    /* Direct byte offsets into each role's long-pointer lifecycle table. */
    .equ LinkedDriverPhase_Initialize, 0x00
    .equ LinkedDriverPhase_AttachmentIntro, 0x04
    .equ LinkedDriverPhase_Movement, 0x08
    .equ LinkedDriverPhase_UpwardMovement, 0x0C
    .equ LinkedDriverPhase_DownwardMovement, 0x10
    .equ LinkedDriverPhase_LevelFire, 0x14
    .equ LinkedDriverPhase_UpwardFire, 0x18
    .equ LinkedDriverPhase_DownwardFire, 0x1C
    .equ LinkedDriverPhase_SatelliteBurst, 0x20
    .equ LinkedDriverPhase_DamageKnockback, 0x24
    .equ LinkedDriverPhase_DeathThrow, 0x28
    .equ LinkedDriverPhase_DeathAftermath, 0x2C
    .equ LinkedDriverPhase_PairTeardown, 0x30
    .equ LinkedDriverPhase_StageHandoffWait, 0x34
    .equ LinkedDriverPhase_StageHandoffFinish, 0x38
    .equ LinkedOrbitPhase_Initialize, 0x00
    .equ LinkedOrbitPhase_OrbitApproach, 0x04
    .equ LinkedOrbitPhase_OrbitControl, 0x08
    .equ LinkedOrbitPhase_OrbitAttack, 0x0C
    .equ LinkedOrbitPhase_SatelliteBurst, 0x10
    .equ LinkedOrbitPhase_DamageKnockback, 0x14
    .equ LinkedOrbitPhase_DeathThrow, 0x18
    .equ LinkedOrbitPhase_DeathFall, 0x1C
    .equ LinkedOrbitPhase_Reattachment, 0x20
    .equ LinkedChildPhase_Active, 0x04

/*
 * Fixed driver frame: mode input, pause gate, bounds, health/requests/phase,
 * clear HFlip, then shared timer. Pad synthesis and motion integration are external.
 * @input A5 fixed driver; phase 0..$38 in steps of 4; valid partner/item links
 * @trash D0-D7 A0-A4
 * @effect Player state/geometry, linked records, weapon/effect allocation, sound
 *         queue, HUD/active-player requests and stage handoff
 * @note A5/A6 and upper SR unchanged. Paused NZVC=$8, X from mode input;
 *       active CCR/X follow the final timer. No phase or short-link validation.
 */
LinkedPlayerDriver_Update:
    jsr  PlayerAPressModeCycle_Update.l
    tst.b  RuntimeControlFlags.w
    bpl.opt  LinkedPlayerDriver_RunFrame
    rts

LinkedPlayerDriver_RunFrame:
    jsr  PlayerBoundary_ResolveEnabledAxes.l
    bsr.opt  LinkedPlayerDriver_TrackHealthAndDispatch
    bclr  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    jmp  PlayerTimer7C_UpdateFlags.l

LinkedPlayerDriver_TrackHealthAndDispatch:
/*
 * Zero health publishes every frame; other values publish only on change.
 * Collision-status bit 7 consumes a reaction request and checks death; health
 * alone does not enter death. Policy bit 3 requests the B-gated item exchange.
 */
    move.w  recVitality(a5), d0
    beq.opt  LinkedPlayerDriver_PublishHealthChange
    cmp.w  playerHealthMirror(a5), d0
    beq.opt  LinkedPlayerDriver_CheckDeferredRequests
LinkedPlayerDriver_PublishHealthChange:
    move.w  d0, playerHealthMirror(a5)
    bset  #HudRefresh_VitalityBit, playerHudUpdateFlags(a5)
LinkedPlayerDriver_CheckDeferredRequests:
    bclr  #CollisionStatus_Damage0SubjectBit, recCollisionStatus(a5)
    beq.opt  LinkedPlayerDriver_CheckCarriedItemExchange
    bsr.opt  PlayerLinked_FlagDeathWhenHealthGone
    btst  #CollisionPolicy_ReceivedAttackTagBit, recCollisionPolicy(a5)
    beq.w  LinkedPlayerDriver_EnterDamageKnockback
    bra.w  LinkedPlayerDriver_EnterDeathThrow
LinkedPlayerDriver_CheckCarriedItemExchange:
    bclr  #CollisionPolicy_LinkOnlyBit, recCollisionPolicy(a5)
    beq.opt  LinkedPlayerDriver_DispatchLifecyclePhase
    bsr.opt  PlayerLinked_ExchangeContactPickup
LinkedPlayerDriver_DispatchLifecyclePhase:
    move.w  playerState(a5), d0
    movea.l  LinkedPlayerDriverLifecyclePhaseTable(pc, d0.w), a0
    jmp  (a0)

/*
 * Indexed by playerState(a5) used directly as a byte offset, so the lifecycle
 * phase values are $00, $04, ... $38.
 */
LinkedPlayerDriverLifecyclePhaseTable:
    .4byte  LinkedPlayerDriver_InitializeLinkedPair /* phase $00 */
    .4byte  LinkedPlayerDriver_AttachmentIntro /* phase $04 */
    .4byte  LinkedPlayerDriver_LinkedMovement /* phase $08 */
    .4byte  LinkedPlayerDriver_UpwardMovement /* phase $0C */
    .4byte  LinkedPlayerDriver_DownwardMovement /* phase $10 */
    .4byte  LinkedPlayerDriver_LevelFire /* phase $14 */
    .4byte  LinkedPlayerDriver_UpwardFire /* phase $18 */
    .4byte  LinkedPlayerDriver_DownwardFire /* phase $1C */
    .4byte  LinkedPlayerDriver_SatelliteBurst /* phase $20 */
    .4byte  LinkedPlayerDriver_DamageKnockback /* phase $24 */
    .4byte  LinkedPlayerDriver_DeathThrow /* phase $28 */
    .4byte  LinkedPlayerDriver_DeathAftermath /* phase $2C */
    .4byte  LinkedPlayerDriver_PairTeardownWait /* phase $30 */
    .4byte  LinkedPlayerDriver_StageHandoffWait /* phase $34 */
    .4byte  LinkedPlayerDriver_StageHandoffFinish /* phase $38 */

PlayerLinked_FlagDeathWhenHealthGone:
/*
 * Nonpositive health sets sticky policy bit 4. Positive health does not clear
 * it; the driver reaction request chooses damage/throw from this policy bit.
 */
    tst.w  recVitality(a5)
    bmi.opt  PlayerLinked_MarkDeath
    bne.opt  PlayerLinked_DeathCheckReturn
PlayerLinked_MarkDeath:
    bset  #CollisionPolicy_ReceivedAttackTagBit, recCollisionPolicy(a5)
PlayerLinked_DeathCheckReturn:
    rts

PlayerLinked_ExchangeContactPickup:
/*
 * B accepts the linked item. Health pickups add 20/50; the large pickup is
 * silent. Weapons replace the selected slot, or rotate primary into secondary
 * in combined mode. Selector-$54 gives the new weapon offset; the old offset
 * indexes the selector table and is dropped back into the same item record.
 * Only rotate with an empty old secondary consumes the item; direct slot
 * replacement still indexes the table with its old value, including zero.
 * Health addition wraps as a word before the scheduler's signed clamp.
 */
    btst  #PadButton_BBit, playerPressedInput(a5)
    beq.w  PlayerLinked_ExchangeReturn
    movea.w  recCollisionLink42(a5), a2
    cmpi.w  #ObjectSelector_RecordHealthPickup, recType(a2)
    beq.w  PlayerLinked_AddSmallHealth
    cmpi.w  #ObjectSelector_FixedHealthPickup, recType(a2)
    beq.w  PlayerLinked_AddLargeHealth
    move.b  #Sfx_Pickup, d0
    jsr  SoundCommandQueue_Enqueue.l
    clr.b  playerAttackFlags(a5)
    clr.w  playerAttackStep(a5)
    move.b  playerWeaponSelectionMode(a5), d0
    cmpi.b  #PlayerWeaponMode_Both, d0
    beq.opt  PlayerLinked_RotateWeapons
    btst  #PlayerWeaponMode_SecondaryBit, playerWeaponSelectionMode(a5)
    bne.opt  PlayerLinked_ExchangeSecondWeapon
    btst  #PlayerWeaponMode_PrimaryBit, playerWeaponSelectionMode(a5)
    beq.opt  PlayerLinked_RotateWeapons
    move.w  playerPrimaryWeapon(a5), d2
    move.w  recType(a2), d1
    subi.w  #0x54, d1
    move.w  d1, playerPrimaryWeapon(a5)
    bra.opt  PlayerLinked_DropReplacedWeapon
PlayerLinked_ExchangeSecondWeapon:
    move.w  playerSecondaryWeapon(a5), d2
    move.w  recType(a2), d1
    subi.w  #0x54, d1
    move.w  d1, playerSecondaryWeapon(a5)
    bra.opt  PlayerLinked_DropReplacedWeapon
PlayerLinked_RotateWeapons:
    move.w  playerSecondaryWeapon(a5), d2
    move.w  playerPrimaryWeapon(a5), playerSecondaryWeapon(a5)
    move.w  recType(a2), d1
    subi.w  #0x54, d1
    move.w  d1, playerPrimaryWeapon(a5)
    tst.w  d2
    beq.opt  PlayerLinked_ConsumeCarriedItem
PlayerLinked_DropReplacedWeapon:
    asr.w  #0x1, d2
    move.w  PlayerLinked_CarriedWeaponRecordSelectorTable-2(pc, d2.w), recType(a2)
    move.l  recScreenX(a5), recScreenX(a2)
    move.l  recScreenY(a5), recScreenY(a2)
    clr.l  recMotionX(a2)
    clr.l  recMotionY(a2)
    rts
PlayerLinked_AddSmallHealth:
    move.b  #Sfx_Pickup, d0
    jsr  SoundCommandQueue_Enqueue.l
    addi.w  #0x14, recVitality(a5)
    bra.opt  PlayerLinked_ConsumeCarriedItem
PlayerLinked_AddLargeHealth:
    addi.w  #0x32, recVitality(a5)
PlayerLinked_ConsumeCarriedItem:
    bclr  #CollisionPolicy_LinkOnlyBit, recCollisionPolicy(a2)
PlayerLinked_ExchangeReturn:
    rts

/*
 * The four weapon record selectors, indexed by the old weapon number.
 * A selector minus $54 is its weapon number, which is the mapping
 * PlayerLinked_ExchangeContactPickup applies in the other direction.
 */
PlayerLinked_CarriedWeaponRecordSelectorTable:
    .2byte  ObjectSelector_ForcePickup
    .2byte  ObjectSelector_LightningPickup
    .2byte  ObjectSelector_ChaserPickup
    .2byte  ObjectSelector_FlamePickup

LinkedPlayerDriver_InitializeLinkedPair:
    clr.b  recCollisionStatus(a5)
    clr.b  playerAttackFlags(a5)
    clr.w  playerAttackStep(a5)
    clr.l  recMotionX(a5)
    clr.l  recMotionY(a5)
    clr.l  linkedPlayerAnimationSelectionCache(a5)
    bsr.w  LinkedPlayerDriver_LinkPartnerRecord
    move.w  SpaceflightLinkedPlayerHandoff.w, d0
    bne.w  LinkedPlayerDriver_EnterStageHandoffWait

LinkedPlayerDriver_EnterAttachmentIntro:
    move.w  #LinkedDriverPhase_AttachmentIntro, playerState(a5)
    move.w  #RecControl_RenderMovingTimedPacked, recRenderState(a5)
    clr.b  recCollisionMembership(a5)
    move.l  #LinkedPlayerDriver_AttachmentIntro_AnimationInitial, recMappingFrame(a5)
    clr.w  recByteMappingPlaybackState(a5)
    move.w  #0x20, playerActionTimer(a5)

LinkedPlayerDriver_AttachmentIntro:
    move.w  playerActionTimer(a5), d0
    subq.w  #0x1, d0
    move.w  d0, playerActionTimer(a5)
    beq.opt  LinkedPlayerDriver_EnterLinkedMovement
    cmpi.w  #0x10, d0
    bne.opt  LinkedPlayerDriver_AttachmentIntro_UpdateVelocity
    move.l  #LinkedPlayerDriver_AttachmentIntro_AnimationMidpoint, recMappingFrame(a5)
    clr.w  recByteMappingPlaybackState(a5)
LinkedPlayerDriver_AttachmentIntro_UpdateVelocity:
    bra.opt  PlayerLinked_SetVelocityFromPad

LinkedPlayerDriver_EnterLinkedMovement:
    move.w  #RecControl_RenderMovingTimedPacked, recRenderState(a5)
    move.b  #(1<<CollisionList0Bit), recCollisionMembership(a5)
    move.l  #RecBounds(-6, 6, -4, 8), recPrimaryBoundsLocalTop(a5)
    move.w  #LinkedDriverPhase_Movement, playerState(a5)
    clr.w  linkedPlayerSatelliteBurstLatch(a5)

LinkedPlayerDriver_LinkedMovement:
    btst  #PadButton_CBit, playerPressedInput(a5)
    beq.opt  LinkedPlayerDriver_LinkedMovement_CheckVerticalInput
    move.b  playerHeldInput(a5), d0
    andi.b  #PadButton_DirectionMask, d0
    bne.w  LinkedPlayerDriver_EnterSatelliteBurst
LinkedPlayerDriver_LinkedMovement_CheckVerticalInput:
    move.b  playerHeldInput(a5), d0
    btst  #PadButton_UpBit, d0
    bne.w  LinkedPlayerDriver_EnterUpwardMovement
    btst  #PadButton_DownBit, d0
    bne.w  LinkedPlayerDriver_EnterDownwardMovement
    btst  #PadButton_BBit, d0
    bne.w  LinkedPlayerDriver_EnterLevelFire
    move.w  playerWeaponAimAngle(a5), d0
    bsr.w  PlayerLinked_SnapAngleToPad
    move.w  d0, playerInputAimAngle(a5)
    move.w  d0, playerWeaponAimAngle(a5)
    bsr.opt  PlayerLinked_SetVelocityFromPad
    bsr.w  PlayerLinked_AimVelocityAtPartner
    bra.w  LinkedPlayerDriver_SelectLevelAnimation

PlayerLinked_SetVelocityFromPad:
/*
 * Eight-way velocity from pad nibble playerHeldInput(a5).  PlayerLinkedPadAngleTable
 * maps the nibble to an angle or to $FFFF for no direction held, in which
 * case both components are cleared; otherwise the angle rounds to one of
 * eight directions and indexes the two 16.16 component tables.
 */
    move.b  playerHeldInput(a5), d0
    andi.w  #PadButton_DirectionMask, d0
    asl.w  #0x1, d0
    move.w  PlayerLinkedPadAngleTable(pc, d0.w), d0
    bpl.opt  PlayerLinked_SetVelocityFromDirection
    clr.l  recMotionX(a5)
    clr.l  recMotionY(a5)
    rts
PlayerLinked_SetVelocityFromDirection:
    addi.w  #0x10, d0
    andi.w  #0xe0, d0
    asr.w  #0x3, d0
    move.l  PlayerLinkedPadVelocityX(pc, d0.w), recMotionX(a5)
    move.l  PlayerLinkedPadVelocityY(pc, d0.w), recMotionY(a5)
    rts

/*
 * Pad nibble playerHeldInput(a5) to angle; $FFFF means no direction held, which
 * clears both velocity components instead of indexing the pairs below.
 */
PlayerLinkedPadAngleTable:
    .2byte  0xFFFF,0x00C0,0x0040,0xFFFF,0x0080,0x00A0,0x0060,0xFFFF
    .2byte  0x0000,0x00E0,0x0020,0xFFFF,0xFFFF,0xFFFF,0xFFFF,0xFFFF

/*
 * The eight 16.16 component pairs, by rounded angle.
 */
PlayerLinkedPadVelocityX:
    .4byte  0x00028000,0x00020000,0x00000000,0xFFFE0000
    .4byte  0xFFFD8000,0xFFFE0000,0x00000000,0x00020000
PlayerLinkedPadVelocityY:
    .4byte  0x00000000,0x00020000,0x00028000,0x00020000
    .4byte  0x00000000,0xFFFE0000,0xFFFD8000,0xFFFE0000

LinkedPlayerDriver_EnterUpwardMovement:
    move.w  #RecControl_RenderMovingTimedPacked, recRenderState(a5)
    move.b  #(1<<CollisionList0Bit), recCollisionMembership(a5)
    move.l  #RecBounds(-6, 6, -4, 8), recPrimaryBoundsLocalTop(a5)
    move.w  #LinkedDriverPhase_UpwardMovement, playerState(a5)

LinkedPlayerDriver_UpwardMovement:
    btst  #PadButton_CBit, playerPressedInput(a5)
    beq.opt  LinkedPlayerDriver_UpwardMovement_CheckFire
    move.b  playerHeldInput(a5), d0
    andi.b  #PadButton_DirectionMask, d0
    bne.w  LinkedPlayerDriver_EnterSatelliteBurst
LinkedPlayerDriver_UpwardMovement_CheckFire:
    move.b  playerHeldInput(a5), d0
    btst  #PadButton_UpBit, d0
    beq.w  LinkedPlayerDriver_EnterLinkedMovement
    btst  #PadButton_BBit, d0
    bne.opt  LinkedPlayerDriver_EnterLevelFire
    move.w  playerInputAimAngle(a5), d0
    bsr.w  PlayerLinked_SnapAngleToPad
    move.w  d0, playerInputAimAngle(a5)
    move.w  d0, playerWeaponAimAngle(a5)
    bsr.w  PlayerLinked_SetVelocityFromPad
    bsr.w  PlayerLinked_AimVelocityAtPartner
    bra.w  LinkedPlayerDriver_SelectUpwardAnimation

LinkedPlayerDriver_EnterDownwardMovement:
/* Preserve the original $0C write: next frame dispatches UpwardMovement. */
    move.w  #RecControl_RenderMovingTimedPacked, recRenderState(a5)
    move.b  #(1<<CollisionList0Bit), recCollisionMembership(a5)
    move.l  #RecBounds(-6, 6, -4, 8), recPrimaryBoundsLocalTop(a5)
    move.w  #LinkedDriverPhase_UpwardMovement, playerState(a5)

LinkedPlayerDriver_DownwardMovement:
    btst  #PadButton_CBit, playerPressedInput(a5)
    beq.opt  LinkedPlayerDriver_DownwardMovement_CheckFire
    move.b  playerHeldInput(a5), d0
    andi.b  #PadButton_DirectionMask, d0
    bne.w  LinkedPlayerDriver_EnterSatelliteBurst
LinkedPlayerDriver_DownwardMovement_CheckFire:
    move.b  playerHeldInput(a5), d0
    btst  #PadButton_DownBit, d0
    beq.w  LinkedPlayerDriver_EnterLinkedMovement
    btst  #PadButton_BBit, d0
    bne.opt  LinkedPlayerDriver_EnterLevelFire
    move.w  playerInputAimAngle(a5), d0
    bsr.w  PlayerLinked_SnapAngleToPad
    move.w  d0, playerInputAimAngle(a5)
    move.w  d0, playerWeaponAimAngle(a5)
    bsr.w  PlayerLinked_SetVelocityFromPad
    bsr.w  PlayerLinked_AimVelocityAtPartner
    bra.w  LinkedPlayerDriver_SelectDownwardAnimation

LinkedPlayerDriver_EnterLevelFire:
    move.w  #RecControl_RenderMovingTimedPacked, recRenderState(a5)
    move.b  #(1<<CollisionList0Bit), recCollisionMembership(a5)
    move.l  #RecBounds(-6, 6, -4, 8), recPrimaryBoundsLocalTop(a5)
    clr.w  playerFrameOffsetX(a5)
    clr.w  playerFrameOffsetY(a5)
    move.w  #LinkedDriverPhase_LevelFire, playerState(a5)
    bsr.opt  PlayerLinked_SetKeepFacingAndAim

LinkedPlayerDriver_LevelFire:
    btst  #PadButton_CBit, playerPressedInput(a5)
    beq.opt  LinkedPlayerDriver_LevelFire_CheckVerticalInput
    move.b  playerHeldInput(a5), d0
    andi.b  #PadButton_DirectionMask, d0
    bne.w  LinkedPlayerDriver_EnterSatelliteBurst
LinkedPlayerDriver_LevelFire_CheckVerticalInput:
    move.b  playerHeldInput(a5), d0
    btst  #PadButton_UpBit, d0
    bne.opt  LinkedPlayerDriver_EnterUpwardFire
    btst  #PadButton_DownBit, d0
    bne.w  LinkedPlayerDriver_EnterDownwardFire
    jsr  PlayerShot_UpdateAndSelectHitbox.l
    tst.w  playerAttackStep(a5)
    beq.w  LinkedPlayerDriver_EnterLinkedMovement
    bsr.opt  PlayerLinked_SetVelocityFromPadTail
    bsr.w  PlayerLinked_AimVelocityAtPartner
    bsr.w  LinkedPlayerDriver_SelectLevelShotAnimation
    bra.w  PlayerLinked_SetFrameOffsetsFromAngle

PlayerLinked_SetVelocityFromPadTail:
    bra.w  PlayerLinked_SetVelocityFromPad

PlayerLinked_ClearVelocity:
/*
 * No static root found for this helper or ClearKeepFacingAndAim below. Keep their
 * separate contracts: velocity clear versus PlayerAttack_KeepFacingAndAimBit clear.
 */
    clr.l  recMotionX(a5)
    clr.l  recMotionY(a5)
    rts

PlayerLinked_SetKeepFacingAndAim:
    bset  #PlayerAttack_KeepFacingBit, playerAttackFlags(a5)
    bset  #PlayerAttack_KeepFacingAndAimBit, playerAttackFlags(a5)
    rts

PlayerLinked_ClearKeepFacingAndAim:
    bclr  #PlayerAttack_KeepFacingAndAimBit, playerAttackFlags(a5)
    rts

LinkedPlayerDriver_EnterUpwardFire:
    move.w  #RecControl_RenderMovingTimedPacked, recRenderState(a5)
    move.b  #(1<<CollisionList0Bit), recCollisionMembership(a5)
    move.l  #RecBounds(-6, 6, -4, 8), recPrimaryBoundsLocalTop(a5)
    clr.w  playerFrameOffsetX(a5)
    move.w  #0xfffc, playerFrameOffsetY(a5)
    move.w  #LinkedDriverPhase_UpwardFire, playerState(a5)
    bsr.s  PlayerLinked_SetKeepFacingAndAim

LinkedPlayerDriver_UpwardFire:
    btst  #PadButton_CBit, playerPressedInput(a5)
    beq.opt  LinkedPlayerDriver_UpwardFire_UpdateAttack
    move.b  playerHeldInput(a5), d0
    andi.b  #PadButton_DirectionMask, d0
    bne.w  LinkedPlayerDriver_EnterSatelliteBurst
LinkedPlayerDriver_UpwardFire_UpdateAttack:
    move.b  playerHeldInput(a5), d0
    btst  #PadButton_UpBit, d0
    beq.w  LinkedPlayerDriver_EnterLevelFire
    jsr  PlayerShot_UpdateAndSelectHitbox.l
    tst.w  playerAttackStep(a5)
    beq.w  LinkedPlayerDriver_EnterUpwardMovement
    bsr.s  PlayerLinked_SetVelocityFromPadTail
    bsr.w  PlayerLinked_AimVelocityAtPartner
    bsr.w  LinkedPlayerDriver_SelectUpwardShotAnimation
    bra.w  PlayerLinked_SetFrameOffsetsFromAngle

LinkedPlayerDriver_EnterDownwardFire:
/* Preserve the original $18 write: next frame dispatches UpwardFire. */
    move.w  #RecControl_RenderMovingTimedPacked, recRenderState(a5)
    move.b  #(1<<CollisionList0Bit), recCollisionMembership(a5)
    move.l  #RecBounds(-6, 6, -4, 8), recPrimaryBoundsLocalTop(a5)
    clr.w  playerFrameOffsetX(a5)
    move.w  #0x4, playerFrameOffsetY(a5)
    move.w  #LinkedDriverPhase_UpwardFire, playerState(a5)
    bsr.w  PlayerLinked_SetKeepFacingAndAim

LinkedPlayerDriver_DownwardFire:
    btst  #PadButton_CBit, playerPressedInput(a5)
    beq.opt  LinkedPlayerDriver_DownwardFire_UpdateAttack
    move.b  playerHeldInput(a5), d0
    andi.b  #PadButton_DirectionMask, d0
    bne.opt  LinkedPlayerDriver_EnterSatelliteBurst
LinkedPlayerDriver_DownwardFire_UpdateAttack:
    move.b  playerHeldInput(a5), d0
    btst  #PadButton_DownBit, d0
    beq.w  LinkedPlayerDriver_EnterLevelFire
    jsr  PlayerShot_UpdateAndSelectHitbox.l
    tst.w  playerAttackStep(a5)
    beq.w  LinkedPlayerDriver_EnterDownwardMovement
    bsr.w  PlayerLinked_SetVelocityFromPadTail
    bsr.w  PlayerLinked_AimVelocityAtPartner
    bsr.w  LinkedPlayerDriver_SelectDownwardShotAnimation
    bra.w  PlayerLinked_SetFrameOffsetsFromAngle

LinkedPlayerDriver_EnterSatelliteBurst:
    move.w  #RecControl_RenderMovingTimedPacked, recRenderState(a5)
    move.b  #(1<<CollisionList0Bit|1<<CollisionList1Bit), recCollisionMembership(a5)
    move.l  #RecBounds(-6, 6, -4, 8), recPrimaryBoundsLocalTop(a5)
    move.l  #RecBounds(-8, 8, -8, 8), recSecondaryBoundsLocalTop(a5)
    move.w  #0x4, recDamage(a5)
    bsr.w  LinkedPlayerDriver_SelectLevelAnimation
    move.w  #LinkedDriverPhase_SatelliteBurst, playerState(a5)
    clr.b  playerAttackFlags(a5)
    clr.w  playerAttackStep(a5)
    bsr.w  PlayerLinked_SetVelocityFromAngleTable
    move.w  #0xc, playerActionTimer(a5)
    bsr.w  PlayerLinked_SpawnCornerSatellitePair
    move.w  #0x1, linkedPlayerSatelliteBurstLatch(a5)

LinkedPlayerDriver_SatelliteBurst:
    subq.w  #0x1, playerActionTimer(a5)
    beq.w  LinkedPlayerDriver_EnterLinkedMovement
    bsr.w  PlayerLinked_DecelerateByAngleTable
    bsr.w  PlayerLinked_AimVelocityAtPartner
    movea.w  linkedRecordAssociatedPlayer(a5), a4
    tst.w  linkedPlayerSatelliteBurstLatch(a4)
    beq.opt  LinkedPlayerDriver_SatelliteBurst_Return
    move.w  playerInputAimAngle(a4), d0
    cmp.w  playerInputAimAngle(a5), d0
    bne.opt  LinkedPlayerDriver_SatelliteBurst_Return
    move.b  #(1<<CollisionList1Bit), recCollisionMembership(a5)
LinkedPlayerDriver_SatelliteBurst_Return:
    rts

LinkedPlayerDriver_EnterDamageKnockback:
    cmpi.w  #LinkedDriverPhase_DamageKnockback, playerState(a5)
    beq.opt  LinkedPlayerDriver_DamageKnockback
    move.w  #LinkedDriverPhase_DamageKnockback, playerState(a5)
    move.b  #Sfx_FlightPlayerHurt, d0
    jsr  SoundCommandQueue_Enqueue.l
    clr.b  playerAttackFlags(a5)
    clr.w  playerAttackStep(a5)
    clr.b  recCollisionMembership(a5)
    clr.b  recCollisionStatus(a5)
    clr.w  linkedPlayerSatelliteBurstLatch(a5)
    move.w  #0x8, playerActionTimer(a5)

LinkedPlayerDriver_DamageKnockback:
    subq.w  #0x1, playerActionTimer(a5)
    bmi.w  LinkedPlayerDriver_EnterLinkedMovement
    bra.w  PlayerLinked_ScaleVelocityByThreeQuarters

PlayerLinked_ScaleVelocityByThreeQuarters:
/*
 * Apply signed drag with two separate arithmetic shifts. For ordinary values,
 * magnitude becomes (m >> 1) + (m >> 2), not floor(3*m/4). MIN_LONG's negation
 * wraps and this path returns +$60000000. Keep those truncation points.
 */
    move.l  recMotionX(a5), d0
    bsr.opt  PlayerLinked_ScaleLongByThreeQuarters
    move.l  d0, recMotionX(a5)
    move.l  recMotionY(a5), d0
    bsr.opt  PlayerLinked_ScaleLongByThreeQuarters
    move.l  d0, recMotionY(a5)
    rts

PlayerLinked_ScaleLongByThreeQuarters:
/* D0.l and entry N/Z must agree (the caller's MOVE supplies them). */
    beq.opt  PlayerLinked_ScaleMotionReturn
    bpl.opt  PlayerLinked_ScaleMotionThreeQuarters
    neg.l  d0
    bsr.opt  PlayerLinked_ScaleMotionThreeQuarters
    neg.l  d0
    rts
PlayerLinked_ScaleMotionThreeQuarters:
    asr.l  #0x1, d0
    move.l  d0, d1
    asr.l  #0x1, d1
    add.l  d1, d0
PlayerLinked_ScaleMotionReturn:
    rts

LinkedPlayerDriver_EnterDeathThrow:
    cmpi.w  #LinkedDriverPhase_DeathThrow, playerState(a5)
    beq.opt  LinkedPlayerDriver_DeathThrow
    move.w  #LinkedDriverPhase_DeathThrow, playerState(a5)
    move.b  #Sfx_FlightPlayerHurt, d0
    jsr  SoundCommandQueue_Enqueue.l
    clr.b  playerAttackFlags(a5)
    clr.w  playerAttackStep(a5)
    clr.b  recCollisionMembership(a5)
    clr.b  recCollisionStatus(a5)
    clr.w  linkedPlayerSatelliteBurstLatch(a5)
    bsr.opt  PlayerLinked_SetThrowVelocityAwayFromContact
    move.w  #0x10, playerActionTimer(a5)

LinkedPlayerDriver_DeathThrow:
    subq.w  #0x1, playerActionTimer(a5)
    bmi.opt  LinkedPlayerDriver_DeathThrow_CountdownExpired
    bra.opt  PlayerLinked_DecelerateAlongOwnAngle
LinkedPlayerDriver_DeathThrow_CountdownExpired:
    tst.w  recVitality(a5)
    beq.w  LinkedPlayerDriver_EnterDeathAftermath
    bmi.w  LinkedPlayerDriver_EnterDeathAftermath
    move.w  #0x40, playerTimedEffectTimer(a5)
    bra.w  LinkedPlayerDriver_EnterLinkedMovement

PlayerLinked_SetThrowVelocityAwayFromContact:
/*
 * Death-policy bit 4 gates a throw AWAY from the contact: player minus contact
 * integer coordinates choose the angle. Store the full angle and sine/cosine
 * velocity shifted left five (nominal 8.0 with this table's $4000 amplitude).
 */
    btst  #CollisionPolicy_ReceivedAttackTagBit, recCollisionPolicy(a5)
    beq.opt  PlayerLinked_SetVelocityReturn
    movea.w  recCollisionLink42(a5), a0
    move.w  recScreenX(a5), d0
    move.w  recScreenY(a5), d1
    sub.w  recScreenX(a0), d0
    sub.w  recScreenY(a0), d1
    jsr  Angle_FromDeltaXY.l
    move.w  d2, playerInputAimAngle(a5)
    move.w  d2, playerWeaponAimAngle(a5)
    addi.w  #0x80, d2
    asr.w  #0x7, d2
    andi.w  #0x1fe, d2
    lea.l  CosineTable.l, a0
    lea.l  SineTable.l, a1
    move.w  (a0, d2.w), d0
    move.w  (a1, d2.w), d1
    ext.l  d0
    ext.l  d1
    asl.l  #0x5, d0
    asl.l  #0x5, d1
    move.l  d0, recMotionX(a5)
    move.l  d1, recMotionY(a5)
PlayerLinked_SetVelocityReturn:
    rts

PlayerLinked_DecelerateAlongOwnAngle:
    move.w  playerWeaponAimAngle(a5), d2
    addi.w  #0x80, d2
    asr.w  #0x7, d2
    andi.w  #0x1fe, d2
    lea.l  CosineTable.l, a0
    lea.l  SineTable.l, a1
    move.w  (a0, d2.w), d0
    move.w  (a1, d2.w), d1
    ext.l  d0
    ext.l  d1
    asl.l  #0x1, d0
    asl.l  #0x1, d1
    sub.l  d0, recMotionX(a5)
    sub.l  d1, recMotionY(a5)
    rts

LinkedPlayerDriver_EnterDeathAftermath:
    cmpi.w  #LinkedDriverPhase_DeathAftermath, playerState(a5)
    beq.opt  LinkedPlayerDriver_DeathAftermath
    cmpi.w  #LinkedDriverPhase_PairTeardown, playerState(a5)
    beq.w  LinkedPlayerDriver_PairTeardownWait
    move.w  #LinkedDriverPhase_DeathAftermath, playerState(a5)
    move.b  #Sfx_PlayerDeath, d0
    jsr  SoundCommandQueue_Enqueue.l
    clr.b  playerAttackFlags(a5)
    clr.w  playerAttackStep(a5)
    clr.w  recVitality(a5)
    clr.l  recMotionX(a5)
    clr.l  recMotionY(a5)
    clr.b  recCollisionMembership(a5)
    clr.b  recCollisionStatus(a5)
    move.b  #0xc0, recRenderPriorityBucket(a5)
    clr.w  linkedPlayerSatelliteBurstLatch(a5)
    move.w  #0x80, playerActionTimer(a5)

LinkedPlayerDriver_DeathAftermath:
    subq.w  #0x1, playerActionTimer(a5)
    bmi.opt  LinkedPlayerDriver_DeathAftermath_CountdownExpired
    bra.w  PlayerLinked_SpawnVelocityScriptAppearanceForActivePlayers
LinkedPlayerDriver_DeathAftermath_CountdownExpired:
    cmpi.b  #ActivePlayerBothMask, ActivePlayerMask.w
    beq.opt  LinkedPlayerDriver_EnterPairTeardownWait
    bra.opt  LinkedPlayerDriver_Retire

LinkedPlayerDriver_EnterPairTeardownWait:
    cmpi.w  #LinkedDriverPhase_PairTeardown, playerState(a5)
    beq.opt  LinkedPlayerDriver_PairTeardownWait
    move.w  #LinkedDriverPhase_PairTeardown, playerState(a5)
    clr.b  playerAttackFlags(a5)
    clr.w  playerAttackStep(a5)
    clr.w  recVitality(a5)
    clr.l  recMotionX(a5)
    clr.l  recMotionY(a5)
    clr.b  recCollisionMembership(a5)
    clr.b  recCollisionStatus(a5)
    clr.w  linkedPlayerSatelliteBurstLatch(a5)
    move.l  #LinkedPlayerDriver_PairTeardown_Animation, d0
    move.l  d0, recMappingFrame(a5)
    move.l  d0, linkedPlayerAnimationSelectionCache(a5)
    clr.w  recByteMappingPlaybackState(a5)

LinkedPlayerDriver_PairTeardownWait:
    cmpi.b  #ActivePlayerBothMask, ActivePlayerMask.w
    bne.opt  LinkedPlayerDriver_Retire
    movea.w  linkedRecordAssociatedPlayer(a5), a4
    tst.w  linkedOrbitDistance(a4)
    beq.opt  LinkedPlayerDriver_Retire
    rts

LinkedPlayerDriver_Retire:
/*
 * Request prefix retirement and HUD removal, choose the next role arrangement,
 * then clear this player's active/control bits. Fixed-player scheduler clears
 * the prefix after this return; it does not clear the extension.
 */
    bsr.w  PlayerLinked_SwapLinkedPlayerRecordAssignment
    move.w  #RecControl_Retire, recRenderState(a5)
    bset  #HudRefresh_RemoveBit, playerHudUpdateFlags(a5)
    cmpa.w  #Player1Record, a5
    bne.opt  LinkedPlayerDriver_RetirePlayer2
    bclr  #ActivePlayer1Bit, ActivePlayerMask.w
    bclr  #VBlankControl_Player1Bit, RuntimeControlFlags.w
    rts
LinkedPlayerDriver_RetirePlayer2:
    bclr  #ActivePlayer2Bit, ActivePlayerMask.w
    bclr  #VBlankControl_Player2Bit, RuntimeControlFlags.w
    rts

/*
 * The stage-side handoff word at $FFFFA98C selects this two-phase sequence.
 * Its visible identity is not established here: phase $34 waits for value
 * $8 to spawn the score record, and phase $38 plays the timed midpoint,
 * spawns the falling pair, then clears the handoff before restarting phase
 * $04.  Keep the structural phase names until a scene-specific consumer
 * proves a stronger role.
 */
LinkedPlayerDriver_EnterStageHandoffWait:
    move.w  #LinkedDriverPhase_StageHandoffWait, playerState(a5)
    move.w  #RecControl_RenderMovingTimedPacked, recRenderState(a5)
    clr.b  recCollisionMembership(a5)
    move.l  #LinkedPlayerDriver_StageHandoffWait_Animation, recMappingFrame(a5)
    clr.w  recByteMappingPlaybackState(a5)

LinkedPlayerDriver_StageHandoffWait:
    move.w  SpaceflightLinkedPlayerHandoff.w, d0
    cmpi.w  #0x8, d0
    blt.opt  LinkedPlayerDriver_StageHandoffWait_Return
    bgt.opt  LinkedPlayerDriver_EnterStageHandoffFinish
    bsr.opt  PlayerLinked_SpawnScoreScriptedAppearance
LinkedPlayerDriver_StageHandoffWait_Return:
    rts

LinkedPlayerDriver_EnterStageHandoffFinish:
    move.w  #LinkedDriverPhase_StageHandoffFinish, playerState(a5)
    move.w  #RecControl_RenderMovingTimedPacked, recRenderState(a5)
    clr.b  recCollisionMembership(a5)
    move.w  #0x80, playerActionTimer(a5)

LinkedPlayerDriver_StageHandoffFinish:
    move.w  playerActionTimer(a5), d0
    subq.w  #0x1, d0
    move.w  d0, playerActionTimer(a5)
    beq.opt  LinkedPlayerDriver_StageHandoffFinish_ResetSequence
    cmpi.w  #0x40, d0
    blt.opt  LinkedPlayerDriver_StageHandoffFinish_NoResetReturn
    bgt.opt  LinkedPlayerDriver_StageHandoffFinish_Return
    move.l  #LinkedPlayerDriver_StageHandoffFinish_AnimationMidpoint, recMappingFrame(a5)
    clr.w  recByteMappingPlaybackState(a5)
    bsr.w  PlayerLinked_SpawnFallingChildPair
    bsr.opt  PlayerLinked_SpawnDebrisPair
    move.b  #0xd2, d0
    jsr  SoundCommandQueue_Enqueue.l
LinkedPlayerDriver_StageHandoffFinish_Return:
    rts
LinkedPlayerDriver_StageHandoffFinish_ResetSequence:
    clr.w  SpaceflightLinkedPlayerHandoff.w
    bra.w  LinkedPlayerDriver_EnterAttachmentIntro
LinkedPlayerDriver_StageHandoffFinish_NoResetReturn:
    rts

PlayerLinked_SpawnScoreScriptedAppearance:
/*
 * Spawn one score ScriptedAppearance record running AppearanceScript_BurstPal3, $20 pixels
 * left of this one, but only on the frame where the low two bits of the
 * frame counter are zero.
 */
    move.w  SceneFrameCounter.w, d0
    andi.w  #0x3, d0
    bne.opt  PlayerLinked_SpawnScoreScriptedAppearanceReturn
    move.b  #0xcb, d0
    jsr  SoundCommandQueue_Enqueue.l
    bsr.w  PlayerAuxiliaryRecordPool_FindFree
    bne.opt  PlayerLinked_SpawnScoreScriptedAppearanceReturn
    move.w  #ObjectSelector_ScriptedAppearance, recType(a0)
    move.l  #AppearanceScript_BurstPal3, ScriptedAppearanceRecord_ScriptCursor(a0)
    clr.w  recState(a0)
    move.w  recScreenX(a5), d0
    subi.w  #0x20, d0
    move.w  d0, recScreenX(a0)
    move.w  recScreenY(a5), recScreenY(a0)
PlayerLinked_SpawnScoreScriptedAppearanceReturn:
    rts

PlayerLinked_SpawnDebrisPair:
    bsr.w  PlayerAuxiliaryRecordPool_FindFree
    bne.opt  PlayerLinked_SpawnDebrisPairReturn
    move.w  #ObjectSelector_ScriptedAppearance, recType(a0)
    move.l  #AppearanceScript_BurstPal0, ScriptedAppearanceRecord_ScriptCursor(a0)
    clr.w  recState(a0)
    move.w  recScreenX(a5), d0
    subi.w  #0x8, d0
    move.w  d0, recScreenX(a0)
    move.w  recScreenY(a5), d1
    subi.w  #0x8, d1
    move.w  d1, recScreenY(a0)
    bsr.w  PlayerAuxiliaryRecordPool_FindFree
    bne.opt  PlayerLinked_SpawnDebrisPairReturn
    move.w  #ObjectSelector_ScriptedAppearance, recType(a0)
    move.l  #AppearanceScript_BurstPal0, ScriptedAppearanceRecord_ScriptCursor(a0)
    clr.w  recState(a0)
    move.w  recScreenX(a5), d0
    subi.w  #0x8, d0
    move.w  d0, recScreenX(a0)
    move.w  recScreenY(a5), d1
    addi.w  #0x8, d1
    move.w  d1, recScreenY(a0)
PlayerLinked_SpawnDebrisPairReturn:
    rts

PlayerLinked_DecelerateByAngleTable:
    move.b  playerInputAimAngle(a5), d0
    addi.b  #0x10, d0
    andi.w  #0xe0, d0
    asr.w  #0x3, d0
    move.l  PlayerLinkedDecelerationX(pc, d0.w), d1
    sub.l  d1, recMotionX(a5)
    move.l  PlayerLinkedDecelerationY(pc, d0.w), d1
    sub.l  d1, recMotionY(a5)
    rts

/*
 * Read as `move.l table(pc,d0.w),d1` and subtracted from the velocity,
 * so these are per-frame drag vectors by rounded angle.
 */
PlayerLinkedDecelerationX:
    .4byte  0x00010000,0x0000B500,0x00000000,0xFFFF4B00
    .4byte  0xFFFF0000,0xFFFF4B00,0x00000000,0x0000B500
PlayerLinkedDecelerationY:
    .4byte  0x00000000,0x0000B500,0x00010000,0x0000B500
    .4byte  0x00000000,0xFFFF4B00,0xFFFF0000,0xFFFF4B00

PlayerLinked_SetVelocityFromAngleTable:
    move.b  playerInputAimAngle(a5), d0
    addi.b  #0x10, d0
    andi.w  #0xe0, d0
    asr.w  #0x3, d0
    move.l  PlayerLinkedAngleVelocityX(pc, d0.w), recMotionX(a5)
    move.l  PlayerLinkedAngleVelocityY(pc, d0.w), recMotionY(a5)
    rts

/*
 * Installed straight into $18/$1C, so these are absolute 16.16
 * velocities by rounded angle - sixteen times the drag pair above.
 */
PlayerLinkedAngleVelocityX:
    .4byte  0x00100000,0x000B5000,0x00000000,0xFFF4B000
    .4byte  0xFFF00000,0xFFF4B000,0x00000000,0x000B5000
PlayerLinkedAngleVelocityY:
    .4byte  0x00000000,0x000B5000,0x00100000,0x000B5000
    .4byte  0x00000000,0xFFF4B000,0xFFF00000,0xFFF4B000

LinkedPlayerDriver_LinkPartnerRecord:
/*
 * linkedRecordAssociatedPlayer(a5) is the partner back-pointer: the record
 * that is not this one.
 * Both fixed player records exist whether or not two players are active,
 * so this never needs a player-count test.
 */
    cmpa.w  #Player2Record, a5
    beq.opt  PlayerLinked_SelectPlayer1Partner
    move.w  #Player2Record, linkedRecordAssociatedPlayer(a5)
    rts
PlayerLinked_SelectPlayer1Partner:
    move.w  #Player1Record, linkedRecordAssociatedPlayer(a5)
    rts

PlayerLinked_SwapLinkedPlayerRecordAssignment:
/*
 * Swap which player gets which linked-player role next time by rewriting the
 * arrangement selector PlayerSelect_SelectLinkedPlayerRecordSelector reads. Only meaningful
 * in two-player play, hence the ActivePlayerMask test.
 */
    cmpi.b  #ActivePlayerBothMask, ActivePlayerMask.w
    bne.opt  PlayerLinked_SwapAssignmentReturn
    cmpa.w  #Player2Record, a5
    beq.opt  PlayerLinked_ClearPairArrangement
    move.w  #0x4, PlayerPairArrangementOffset.w
    rts
PlayerLinked_ClearPairArrangement:
    clr.w  PlayerPairArrangementOffset.w
PlayerLinked_SwapAssignmentReturn:
    rts

PlayerLinked_SpawnFallingChildPair:
/*
 * Two children start 16 pixels left and 4 above/below, both with X=-2.0,
 * and Y=-2.0/+2.0 respectively. Allocation may leave only the first child;
 * integer-only position writes retain each reused slot's fractions.
 */
    move.w  recScreenX(a5), d0
    move.w  recScreenY(a5), d1
    jsr  Projectile_FindFreeRecordBelowOwnerPool.l
    bne.opt  PlayerLinked_SpawnFallingChildPairReturn
    move.w  #ObjectSelector_LinkedPlayerFallingChild, recType(a4)
    clr.w  recState(a4)
    moveq  #-16, d2
    moveq  #-4, d3
    add.w  d0, d2
    add.w  d1, d3
    move.w  d2, recScreenX(a4)
    move.w  d3, recScreenY(a4)
    move.l  #-0x20000, recMotionX(a4)
    move.l  #-0x20000, recMotionY(a4)
    jsr  Projectile_FindFreeRecordBelowOwnerPool.l
    bne.opt  PlayerLinked_SpawnFallingChildPairReturn
    move.w  #ObjectSelector_LinkedPlayerFallingChild, recType(a4)
    clr.w  recState(a4)
    moveq  #-16, d2
    moveq  #4, d3
    add.w  d0, d2
    add.w  d1, d3
    move.w  d2, recScreenX(a4)
    move.w  d3, recScreenY(a4)
    move.l  #-0x20000, recMotionX(a4)
    move.l  #0x20000, recMotionY(a4)
PlayerLinked_SpawnFallingChildPairReturn:
    rts

PlayerLinked_SpawnCornerSatellitePair:
/*
 * Spawn two corner-satellite records and hand each a corner index in linkedCornerSatelliteIndex(a4)
 * and this record in linkedRecordAssociatedPlayer(a4).  linkedCornerSatelliteRadius(a4) selects the corner radius: clear
 * here, $4 in the variant below, which is what makes one pair sit eight
 * pixels out and the other four.
 */
    move.b  playerInputAimAngle(a5), d0
    addi.b  #0x10, d0
    asr.w  #0x4, d0
    andi.w  #0xe, d0
    jsr  Projectile_FindFreeRecordBelowOwnerPool.l
    bne.opt  PlayerLinked_SpawnCornerSatellitePairReturn
    move.w  #ObjectSelector_LinkedPlayerCornerSatellite, recType(a4)
    clr.w  recState(a4)
    move.w  LinkedPlayerCornerSatelliteCornerIndexTable(pc, d0.w), linkedCornerSatelliteIndex(a4)
    move.w  a5, linkedRecordAssociatedPlayer(a4)
    clr.w  linkedCornerSatelliteRadius(a4)
    jsr  Projectile_FindFreeRecordBelowOwnerPool.l
    bne.opt  PlayerLinked_SpawnCornerSatellitePairReturn
    move.w  #ObjectSelector_LinkedPlayerCornerSatellite, recType(a4)
    clr.w  recState(a4)
    move.w  LinkedPlayerCornerSatelliteCornerIndexTableOffset(pc, d0.w), linkedCornerSatelliteIndex(a4)
    move.w  a5, linkedRecordAssociatedPlayer(a4)
    clr.w  linkedCornerSatelliteRadius(a4)
PlayerLinked_SpawnCornerSatellitePairReturn:
    rts

/*
 * Word byte-offset corner indices by rounded angle. The second table is a
 * one-entry rotation; cardinal directions get adjacent corners, diagonals
 * duplicate a corner. Do not deduplicate the two allocations.
 */
LinkedPlayerCornerSatelliteCornerIndexTable:
    .2byte  0x0004,0x0004,0x0006,0x0006,0x0000,0x0000,0x0002,0x0002
LinkedPlayerCornerSatelliteCornerIndexTableOffset:
    .2byte  0x0002,0x0004,0x0004,0x0006,0x0006,0x0000,0x0000,0x0002

PlayerLinked_SpawnCornerSatellitePairAtRadius4:
    move.b  playerInputAimAngle(a5), d0
    addi.b  #0x10, d0
    asr.w  #0x4, d0
    andi.w  #0xe, d0
    jsr  Projectile_FindFreeRecordBelowOwnerPool.l
    bne.opt  PlayerLinked_SpawnCornerSatelliteRadius4PairReturn
    move.w  #ObjectSelector_LinkedPlayerCornerSatellite, recType(a4)
    clr.w  recState(a4)
    move.w  LinkedPlayerCornerSatelliteCornerIndexTable(pc, d0.w), linkedCornerSatelliteIndex(a4)
    move.w  a5, linkedRecordAssociatedPlayer(a4)
    move.w  #0x4, linkedCornerSatelliteRadius(a4)
    jsr  Projectile_FindFreeRecordBelowOwnerPool.l
    bne.opt  PlayerLinked_SpawnCornerSatelliteRadius4PairReturn
    move.w  #ObjectSelector_LinkedPlayerCornerSatellite, recType(a4)
    clr.w  recState(a4)
    move.w  LinkedPlayerCornerSatelliteCornerIndexTableOffset(pc, d0.w), linkedCornerSatelliteIndex(a4)
    move.w  a5, linkedRecordAssociatedPlayer(a4)
    move.w  #0x4, linkedCornerSatelliteRadius(a4)
PlayerLinked_SpawnCornerSatelliteRadius4PairReturn:
    rts

LinkedPlayerDriver_SelectLevelAnimation:
/*
 * Eight-way animation index from the angle's HIGH byte, rounded modulo 256.
 * Level/upward/downward tables follow the movement/fire state, not a guessed
 * visible pose. Shot forms use their table while the hitbox timer is nonzero,
 * else the base table. Cache only pointer selection at +$50; a changed pointer
 * clears byte cursor/timer, not the renderer's cached frame at +$DC.
 * Angle low byte is ignored; ($high+$10) wraps before quantization. Every
 * selected frame fits the fixed player's 32-tile cache; SAT misses do not retry.
 */
    move.b  playerWeaponAimAngle(a5), d0
    addi.b  #0x10, d0
    asr.w  #0x3, d0
    andi.w  #0x1c, d0
    move.l  LinkedPlayerDriverLevelAnimation(pc, d0.w), d1
    cmp.l  linkedPlayerAnimationSelectionCache(a5), d1
    beq.opt  LinkedPlayerDriver_SelectLevelAnimationReturn
    move.l  d1, recMappingFrame(a5)
    move.l  d1, linkedPlayerAnimationSelectionCache(a5)
    clr.w  recByteMappingPlaybackState(a5)
LinkedPlayerDriver_SelectLevelAnimationReturn:
    rts

/*
 * Eight animations by rounded angle, in the shared bank at $0D73B0.
 */
LinkedPlayerDriverLevelAnimation:
    .4byte  LinkedPlayerDriver_LevelAnimation_Angle0
    .4byte  LinkedPlayerDriver_LevelAnimation_Angle1
    .4byte  LinkedPlayerDriver_LevelAnimation_Angle2
    .4byte  LinkedPlayerDriver_LevelAnimation_Angle3
    .4byte  LinkedPlayerDriver_LevelAnimation_Angle4
    .4byte  LinkedPlayerDriver_LevelAnimation_Angle5
    .4byte  LinkedPlayerDriver_LevelAnimation_Angle6
    .4byte  LinkedPlayerDriver_LevelAnimation_Angle7

LinkedPlayerDriver_SelectUpwardAnimation:
    move.b  playerWeaponAimAngle(a5), d0
    addi.b  #0x10, d0
    asr.w  #0x3, d0
    andi.w  #0x1c, d0
    move.l  LinkedPlayerDriverUpwardAnimation(pc, d0.w), d1
    cmp.l  linkedPlayerAnimationSelectionCache(a5), d1
    beq.opt  LinkedPlayerDriver_SelectUpwardAnimationReturn
    move.l  d1, recMappingFrame(a5)
    move.l  d1, linkedPlayerAnimationSelectionCache(a5)
    clr.w  recByteMappingPlaybackState(a5)
LinkedPlayerDriver_SelectUpwardAnimationReturn:
    rts

/*
 * Eight animations by rounded angle, in the shared bank at $0D73B0.
 */
LinkedPlayerDriverUpwardAnimation:
    .4byte  LinkedPlayerDriver_UpwardAnimation_Angle0
    .4byte  LinkedPlayerDriver_UpwardAnimation_Angle1
    .4byte  LinkedPlayerDriver_UpwardAnimation_Angle2
    .4byte  LinkedPlayerDriver_UpwardAnimation_Angle3
    .4byte  LinkedPlayerDriver_UpwardAnimation_Angle4
    .4byte  LinkedPlayerDriver_UpwardAnimation_Angle5
    .4byte  LinkedPlayerDriver_UpwardAnimation_Angle6
    .4byte  LinkedPlayerDriver_UpwardAnimation_Angle7

LinkedPlayerDriver_SelectDownwardAnimation:
    move.b  playerWeaponAimAngle(a5), d0
    addi.b  #0x10, d0
    asr.w  #0x3, d0
    andi.w  #0x1c, d0
    move.l  LinkedPlayerDriverDownwardAnimation(pc, d0.w), d1
    cmp.l  linkedPlayerAnimationSelectionCache(a5), d1
    beq.opt  LinkedPlayerDriver_SelectDownwardAnimationReturn
    move.l  d1, recMappingFrame(a5)
    move.l  d1, linkedPlayerAnimationSelectionCache(a5)
    clr.w  recByteMappingPlaybackState(a5)
LinkedPlayerDriver_SelectDownwardAnimationReturn:
    rts

/*
 * Eight animations by rounded angle, in the shared bank at $0D73B0.
 */
LinkedPlayerDriverDownwardAnimation:
    .4byte  LinkedPlayerDriver_DownwardAnimation_Angle0
    .4byte  LinkedPlayerDriver_DownwardAnimation_Angle1
    .4byte  LinkedPlayerDriver_DownwardAnimation_Angle2
    .4byte  LinkedPlayerDriver_DownwardAnimation_Angle3
    .4byte  LinkedPlayerDriver_DownwardAnimation_Angle4
    .4byte  LinkedPlayerDriver_DownwardAnimation_Angle5
    .4byte  LinkedPlayerDriver_DownwardAnimation_Angle6
    .4byte  LinkedPlayerDriver_DownwardAnimation_Angle7

LinkedPlayerDriver_SelectLevelShotAnimation:
    tst.w  playerShotHitboxTimer(a5)
    beq.w  LinkedPlayerDriver_SelectLevelAnimation
    move.b  playerWeaponAimAngle(a5), d0
    addi.b  #0x10, d0
    asr.w  #0x3, d0
    andi.w  #0x1c, d0
    move.l  LinkedPlayerDriverLevelShotAnimation(pc, d0.w), d1
    cmp.l  linkedPlayerAnimationSelectionCache(a5), d1
    beq.opt  LinkedPlayerDriver_SelectLevelShotAnimationReturn
    move.l  d1, recMappingFrame(a5)
    move.l  d1, linkedPlayerAnimationSelectionCache(a5)
    clr.w  recByteMappingPlaybackState(a5)
LinkedPlayerDriver_SelectLevelShotAnimationReturn:
    rts

/*
 * Eight animations by rounded angle, in the shared bank at $0D73B0.
 */
LinkedPlayerDriverLevelShotAnimation:
    .4byte  LinkedPlayerDriver_LevelShotAnimation_Angle0
    .4byte  LinkedPlayerDriver_LevelShotAnimation_Angle1
    .4byte  LinkedPlayerDriver_LevelShotAnimation_Angle2
    .4byte  LinkedPlayerDriver_LevelShotAnimation_Angle3
    .4byte  LinkedPlayerDriver_LevelShotAnimation_Angle4
    .4byte  LinkedPlayerDriver_LevelShotAnimation_Angle5
    .4byte  LinkedPlayerDriver_LevelShotAnimation_Angle6
    .4byte  LinkedPlayerDriver_LevelShotAnimation_Angle7

LinkedPlayerDriver_SelectUpwardShotAnimation:
    tst.w  playerShotHitboxTimer(a5)
    beq.w  LinkedPlayerDriver_SelectUpwardAnimation
    move.b  playerWeaponAimAngle(a5), d0
    addi.b  #0x10, d0
    asr.w  #0x3, d0
    andi.w  #0x1c, d0
    move.l  LinkedPlayerDriverUpwardShotAnimation(pc, d0.w), d1
    cmp.l  linkedPlayerAnimationSelectionCache(a5), d1
    beq.opt  LinkedPlayerDriver_SelectUpwardShotAnimationReturn
    move.l  d1, recMappingFrame(a5)
    move.l  d1, linkedPlayerAnimationSelectionCache(a5)
    clr.w  recByteMappingPlaybackState(a5)
LinkedPlayerDriver_SelectUpwardShotAnimationReturn:
    rts

/*
 * Eight animations by rounded angle, in the shared bank at $0D73B0.
 */
LinkedPlayerDriverUpwardShotAnimation:
    .4byte  LinkedPlayerDriver_UpwardShotAnimation_Angle0
    .4byte  LinkedPlayerDriver_UpwardShotAnimation_Angle1
    .4byte  LinkedPlayerDriver_UpwardShotAnimation_Angle2
    .4byte  LinkedPlayerDriver_UpwardShotAnimation_Angle3
    .4byte  LinkedPlayerDriver_UpwardShotAnimation_Angle4
    .4byte  LinkedPlayerDriver_UpwardShotAnimation_Angle5
    .4byte  LinkedPlayerDriver_UpwardShotAnimation_Angle6
    .4byte  LinkedPlayerDriver_UpwardShotAnimation_Angle7

LinkedPlayerDriver_SelectDownwardShotAnimation:
    tst.w  playerShotHitboxTimer(a5)
    beq.w  LinkedPlayerDriver_SelectDownwardAnimation
    move.b  playerWeaponAimAngle(a5), d0
    addi.b  #0x10, d0
    asr.w  #0x3, d0
    andi.w  #0x1c, d0
    move.l  LinkedPlayerDriverDownwardShotAnimation(pc, d0.w), d1
    cmp.l  linkedPlayerAnimationSelectionCache(a5), d1
    beq.opt  LinkedPlayerDriver_SelectDownwardShotAnimationReturn
    move.l  d1, recMappingFrame(a5)
    move.l  d1, linkedPlayerAnimationSelectionCache(a5)
    clr.w  recByteMappingPlaybackState(a5)
LinkedPlayerDriver_SelectDownwardShotAnimationReturn:
    rts

/*
 * Eight animations by rounded angle, in the shared bank at $0D73B0.
 */
LinkedPlayerDriverDownwardShotAnimation:
    .4byte  LinkedPlayerDriver_DownwardShotAnimation_Angle0
    .4byte  LinkedPlayerDriver_DownwardShotAnimation_Angle1
    .4byte  LinkedPlayerDriver_DownwardShotAnimation_Angle2
    .4byte  LinkedPlayerDriver_DownwardShotAnimation_Angle3
    .4byte  LinkedPlayerDriver_DownwardShotAnimation_Angle4
    .4byte  LinkedPlayerDriver_DownwardShotAnimation_Angle5
    .4byte  LinkedPlayerDriver_DownwardShotAnimation_Angle6
    .4byte  LinkedPlayerDriver_DownwardShotAnimation_Angle7

PlayerLinked_SetFrameOffsetsFromAngle:
/*
 * Muzzle offsets from angle high byte: high word of signed cosine/sine *48
 * gives X/Y. The sine view is 128 bytes before CosineTable. No rounding or
 * angle-low-byte contribution; nominal radius is 12 pixels, not 48.
 */
    move.b  playerWeaponAimAngle(a5), d0
    andi.w  #0xff, d0
    lsl.w  #0x1, d0
    lea.l  CosineTable.l, a1
    move.w  (a1, d0.w), d2
    muls.w  #0x30, d2
    swap  d2
    move.w  d2, playerFrameOffsetX(a5)
    move.w  -TrigWave_QuarterCycleBytes(a1, d0.w), d3
    muls.w  #0x30, d3
    swap  d3
    move.w  d3, playerFrameOffsetY(a5)
    rts

/*
 * Fixed partner frame has the driver's pass order, but its own pad selects
 * orbit/aim, fire and burst; nonpositive health enters DeathFall directly.
 * @input A5 fixed orbiting partner; phase 0..$20 in steps of 4; valid links
 * @trash D0-D7 A0-A4
 * @effect Orbit/player state, linked records, shots/effects/sound, HUD/active bits;
 *         reattachment converts this same record into a driver
 * @note A5/A6 and upper SR unchanged. Paused NZVC=$8, X from mode input;
 *       active CCR/X follow the final timer. Links and phase offsets unchecked.
 */
LinkedPlayerOrbitingPartner_Update:
    jsr  PlayerAPressModeCycle_Update.l
    tst.b  RuntimeControlFlags.w
    bpl.opt  LinkedPlayerOrbitingPartner_RunFrame
    rts

LinkedPlayerOrbitingPartner_RunFrame:
    jsr  PlayerBoundary_ResolveEnabledAxes.l
    bsr.opt  LinkedPlayerOrbitingPartner_TrackHealthAndDispatch
    bclr  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    jmp  PlayerTimer7C_UpdateFlags.l

LinkedPlayerOrbitingPartner_TrackHealthAndDispatch:
    move.w  recVitality(a5), d0
    beq.w  LinkedPlayerOrbitingPartner_EnterDeathFall
    bmi.w  LinkedPlayerOrbitingPartner_EnterDeathFall
    cmp.w  playerHealthMirror(a5), d0
    beq.opt  LinkedPlayerOrbitingPartner_CheckCarriedItemExchange
    move.w  d0, playerHealthMirror(a5)
    bset  #HudRefresh_VitalityBit, playerHudUpdateFlags(a5)
LinkedPlayerOrbitingPartner_CheckCarriedItemExchange:
    bclr  #CollisionPolicy_LinkOnlyBit, recCollisionPolicy(a5)
    beq.opt  LinkedPlayerOrbitingPartner_DispatchLifecyclePhase
    bsr.w  PlayerLinked_ExchangeContactPickup
LinkedPlayerOrbitingPartner_DispatchLifecyclePhase:
    movea.w  linkedRecordAssociatedPlayer(a5), a4
    cmpi.w  #LinkedDriverPhase_PairTeardown, recState(a4)
    beq.w  LinkedPlayerOrbitingPartner_EnterLandingReattachment
    move.w  playerState(a5), d0
    movea.l  LinkedPlayerOrbitingPartnerLifecyclePhaseTable(pc, d0.w), a0
    jmp  (a0)

/*
 * Direct long-pointer offsets, separate from driver phases. No static root
 * found for the $14/$18 enter routines; their table handlers remain present.
 */
LinkedPlayerOrbitingPartnerLifecyclePhaseTable:
    .4byte  LinkedPlayerOrbitingPartner_InitializeLinkedPairOrbit /* phase $00 */
    .4byte  LinkedPlayerOrbitingPartner_OrbitApproach /* phase $04 */
    .4byte  LinkedPlayerOrbitingPartner_OrbitControl /* phase $08 */
    .4byte  LinkedPlayerOrbitingPartner_OrbitAttack /* phase $0C */
    .4byte  LinkedPlayerOrbitingPartner_SatelliteBurst /* phase $10 */
    .4byte  LinkedPlayerOrbitingPartner_DamageKnockbackVariant /* phase $14 */
    .4byte  LinkedPlayerOrbitingPartner_DeathThrow /* phase $18 */
    .4byte  LinkedPlayerOrbitingPartner_DeathFall /* phase $1C */
    .4byte  LinkedPlayerOrbitingPartner_LandingReattachment /* phase $20 */

LinkedPlayerOrbitingPartner_InitializeLinkedPairOrbit:
    clr.b  recCollisionStatus(a5)
    clr.b  playerAttackFlags(a5)
    clr.w  playerAttackStep(a5)
    clr.l  recMotionX(a5)
    clr.l  recMotionY(a5)
    clr.l  linkedPlayerAnimationSelectionCache(a5)
    bsr.w  LinkedPlayerOrbitingPartner_LinkPartnerRecord
    tst.w  SpaceflightLinkedPlayerHandoff.w
    beq.opt  LinkedPlayerOrbitingPartner_EnterOrbitApproach
    rts

LinkedPlayerOrbitingPartner_EnterOrbitApproach:
    cmpi.w  #LinkedOrbitPhase_OrbitApproach, playerState(a5)
    beq.opt  LinkedPlayerOrbitingPartner_OrbitApproach
    move.w  #LinkedOrbitPhase_OrbitApproach, playerState(a5)
    move.w  #RecControl_RenderMovingTimedPacked, recRenderState(a5)
    clr.b  recCollisionMembership(a5)
    clr.w  linkedPlayerSatelliteBurstLatch(a5)
    clr.l  recMotionX(a5)
    clr.l  recMotionY(a5)
    clr.w  linkedOrbitAngle(a5)
    clr.w  linkedOrbitDistance(a5)

LinkedPlayerOrbitingPartner_OrbitApproach:
    addi.w  #0x400, linkedOrbitAngle(a5)
    move.w  SceneFrameCounter.w, d1
    andi.w  #0x3, d1
    bne.opt  LinkedPlayerOrbitingPartner_OrbitApproach_UpdatePosition
    move.w  linkedOrbitDistance(a5), d0
    addq.w  #0x1, d0
    move.w  d0, linkedOrbitDistance(a5)
    cmpi.w  #0x18, d0
    bge.opt  LinkedPlayerOrbitingPartner_EnterOrbitControl
LinkedPlayerOrbitingPartner_OrbitApproach_UpdatePosition:
    bsr.w  LinkedPlayerOrbitingPartner_PositionOnOrbit
    bsr.w  LinkedPlayerOrbitingPartner_CarryPartnerVelocity
    bra.w  LinkedPlayerOrbitingPartner_SelectOrbitAnimation

LinkedPlayerOrbitingPartner_EnterOrbitControl:
    move.w  #RecControl_RenderMovingTimedPacked, recRenderState(a5)
    move.b  #(1<<CollisionList0Bit), recCollisionMembership(a5)
    move.l  #RecBounds(-8, 8, -8, 8), recPrimaryBoundsLocalTop(a5)
    move.w  #LinkedOrbitPhase_OrbitControl, playerState(a5)
    clr.w  linkedPlayerSatelliteBurstLatch(a5)
    clr.l  recMotionX(a5)
    clr.l  recMotionY(a5)

LinkedPlayerOrbitingPartner_OrbitControl:
    btst  #PadButton_CBit, playerPressedInput(a5)
    beq.opt  LinkedPlayerOrbitingPartner_OrbitControl_CheckFire
    move.b  playerHeldInput(a5), d0
    andi.b  #PadButton_DirectionMask, d0
    bne.w  LinkedPlayerOrbitingPartner_EnterSatelliteBurst
LinkedPlayerOrbitingPartner_OrbitControl_CheckFire:
    move.b  playerHeldInput(a5), d0
    btst  #PadButton_BBit, d0
    bne.opt  LinkedPlayerOrbitingPartner_EnterOrbitAttack
    tst.w  playerShotVariant(a5)
    bne.opt  LinkedPlayerOrbitingPartner_OrbitControl_FixedShot
    bsr.w  LinkedPlayerOrbitingPartner_MeasureAngleToPartner
    move.w  linkedOrbitAngle(a5), d0
    bsr.w  PlayerLinked_SnapAngleToPad
    bsr.w  LinkedPlayerOrbitingPartner_StepAngleToward
    move.w  linkedOrbitAngle(a5), d0
    move.w  d0, playerInputAimAngle(a5)
    move.w  d0, playerWeaponAimAngle(a5)
    bsr.w  LinkedPlayerOrbitingPartner_MeasureDistanceToPartner
    bsr.w  LinkedPlayerOrbitingPartner_StepDistanceToward18
    bsr.w  LinkedPlayerOrbitingPartner_PositionOnOrbit
    bsr.w  LinkedPlayerOrbitingPartner_CarryPartnerVelocity
    bra.w  LinkedPlayerOrbitingPartner_SelectOrbitAnimation
LinkedPlayerOrbitingPartner_OrbitControl_FixedShot:
    bsr.w  LinkedPlayerOrbitingPartner_MeasureAngleToPartner
    move.w  linkedOrbitAngle(a5), d0
    bsr.w  PlayerLinked_SnapAngleToPad
    bsr.w  LinkedPlayerOrbitingPartner_StepAngleToward
    move.w  playerWeaponAimAngle(a5), d0
    bsr.w  PlayerLinked_SnapAngleToPad
    move.w  d0, playerWeaponAimAngle(a5)
    move.w  d0, playerInputAimAngle(a5)
    bsr.w  LinkedPlayerOrbitingPartner_MeasureDistanceToPartner
    bsr.w  LinkedPlayerOrbitingPartner_StepDistanceToward18
    bsr.w  LinkedPlayerOrbitingPartner_PositionOnOrbit
    bsr.w  LinkedPlayerOrbitingPartner_CarryPartnerVelocity
    bra.w  LinkedPlayerOrbitingPartner_SelectOrbitAnimation

LinkedPlayerOrbitingPartner_EnterOrbitAttack:
    move.w  #RecControl_RenderMovingTimedPacked, recRenderState(a5)
    move.b  #(1<<CollisionList0Bit), recCollisionMembership(a5)
    move.l  #RecBounds(-8, 8, -8, 8), recPrimaryBoundsLocalTop(a5)
    clr.w  linkedPlayerSatelliteBurstLatch(a5)
    clr.w  playerFrameOffsetX(a5)
    clr.w  playerFrameOffsetY(a5)
    move.w  #LinkedOrbitPhase_OrbitAttack, playerState(a5)
    bclr  #PlayerAttack_KeepFacingAndAimBit, playerAttackFlags(a5)
    bset  #PlayerAttack_KeepFacingBit, playerAttackFlags(a5)

LinkedPlayerOrbitingPartner_OrbitAttack:
    btst  #PadButton_CBit, playerPressedInput(a5)
    beq.opt  LinkedPlayerOrbitingPartner_OrbitAttack_Update
    move.b  playerHeldInput(a5), d0
    andi.b  #PadButton_DirectionMask, d0
    bne.opt  LinkedPlayerOrbitingPartner_EnterSatelliteBurst
LinkedPlayerOrbitingPartner_OrbitAttack_Update:
    tst.w  playerShotVariant(a5)
    bne.opt  LinkedPlayerOrbitingPartner_OrbitAttack_FixedShot
    jsr  PlayerShot_UpdateAndSelectHitbox.l
    tst.w  playerAttackStep(a5)
    beq.w  LinkedPlayerOrbitingPartner_EnterOrbitControl
    move.w  playerWeaponAimAngle(a5), linkedOrbitAngle(a5)
    bsr.w  LinkedPlayerOrbitingPartner_PositionOnOrbit
    bsr.w  LinkedPlayerOrbitingPartner_CarryPartnerVelocity
    bsr.w  LinkedPlayerOrbitingPartner_SelectOrbitShotAnimation
    bra.w  PlayerLinked_SetFrameOffsetsFromAngle
LinkedPlayerOrbitingPartner_OrbitAttack_FixedShot:
    jsr  PlayerShot_UpdateAndSelectHitbox.l
    tst.w  playerAttackStep(a5)
    beq.w  LinkedPlayerOrbitingPartner_EnterOrbitControl
    bsr.w  LinkedPlayerOrbitingPartner_PositionOnOrbit
    bsr.w  LinkedPlayerOrbitingPartner_CarryPartnerVelocity
    bsr.w  LinkedPlayerOrbitingPartner_SelectOrbitShotAnimation
    bra.w  PlayerLinked_SetFrameOffsetsFromAngle

LinkedPlayerOrbitingPartner_EnterSatelliteBurst:
    move.w  #RecControl_RenderMovingTimedPacked, recRenderState(a5)
    move.b  #(1<<CollisionList1Bit), recCollisionMembership(a5)
    move.l  #RecBounds(-8, 8, -8, 8), recSecondaryBoundsLocalTop(a5)
    move.w  #0x4, recDamage(a5)
    bsr.w  LinkedPlayerOrbitingPartner_SelectOrbitAnimation
    move.w  #LinkedOrbitPhase_SatelliteBurst, playerState(a5)
    clr.b  playerAttackFlags(a5)
    clr.w  playerAttackStep(a5)
    move.w  playerInputAimAngle(a5), d0
    bsr.w  PlayerLinked_SnapAngleToPad
    move.w  d0, playerInputAimAngle(a5)
    move.w  d0, playerWeaponAimAngle(a5)
    bsr.w  PlayerLinked_SetVelocityFromAngleTable
    move.w  #0xc, playerActionTimer(a5)
    bsr.w  PlayerLinked_SpawnCornerSatellitePairAtRadius4
    move.w  #0x1, linkedPlayerSatelliteBurstLatch(a5)

LinkedPlayerOrbitingPartner_SatelliteBurst:
    subq.w  #0x1, playerActionTimer(a5)
    beq.w  LinkedPlayerOrbitingPartner_EnterOrbitControl
    bsr.w  PlayerLinked_DecelerateByAngleTable
    bsr.w  LinkedPlayerOrbitingPartner_MeasureAngleToPartner
    bsr.w  LinkedPlayerOrbitingPartner_MeasureDistanceToPartner
    bsr.w  LinkedPlayerOrbitingPartner_CarryPartnerVelocity
    movea.w  linkedRecordAssociatedPlayer(a5), a4
    tst.w  linkedPlayerSatelliteBurstLatch(a4)
    beq.opt  LinkedPlayerOrbitingPartner_SatelliteBurst_Return
    move.w  playerInputAimAngle(a4), d0
    cmp.w  playerInputAimAngle(a5), d0
    bne.opt  LinkedPlayerOrbitingPartner_SatelliteBurst_Return
    move.b  #(1<<CollisionList1Bit), recCollisionMembership(a5)
LinkedPlayerOrbitingPartner_SatelliteBurst_Return:
    rts

LinkedPlayerOrbitingPartner_EnterDamageKnockbackVariant:
/*
 * No static root found for this enter routine or EnterDeathThrow. They install
 * the table's reaction phases; absence of a root is not a dynamic impossibility
 * proof. Their original sound, timer and velocity effects remain available.
 */
    cmpi.w  #LinkedOrbitPhase_DamageKnockback, playerState(a5)
    beq.opt  LinkedPlayerOrbitingPartner_DamageKnockbackVariant
    move.w  #LinkedOrbitPhase_DamageKnockback, playerState(a5)
    move.b  #Sfx_FlightPlayerHurt, d0
    jsr  SoundCommandQueue_Enqueue.l
    clr.b  playerAttackFlags(a5)
    clr.w  playerAttackStep(a5)
    clr.b  recCollisionMembership(a5)
    clr.b  recCollisionStatus(a5)
    clr.l  recMotionX(a5)
    clr.l  recMotionY(a5)
    clr.w  linkedPlayerSatelliteBurstLatch(a5)
    move.w  #0x8, playerActionTimer(a5)

LinkedPlayerOrbitingPartner_DamageKnockbackVariant:
    subq.w  #0x1, playerActionTimer(a5)
    bmi.w  LinkedPlayerOrbitingPartner_EnterOrbitControl
    bsr.w  PlayerLinked_ScaleVelocityByThreeQuarters
    bsr.w  LinkedPlayerOrbitingPartner_MeasureAngleToPartner
    bra.w  LinkedPlayerOrbitingPartner_MeasureDistanceToPartner

LinkedPlayerOrbitingPartner_EnterDeathThrow:
    cmpi.w  #LinkedOrbitPhase_DeathThrow, playerState(a5)
    beq.opt  LinkedPlayerOrbitingPartner_DeathThrow
    move.w  #LinkedOrbitPhase_DeathThrow, playerState(a5)
    move.b  #Sfx_FlightPlayerHurt, d0
    jsr  SoundCommandQueue_Enqueue.l
    clr.b  playerAttackFlags(a5)
    clr.w  playerAttackStep(a5)
    clr.b  recCollisionMembership(a5)
    clr.b  recCollisionStatus(a5)
    clr.w  linkedPlayerSatelliteBurstLatch(a5)
    bsr.w  PlayerLinked_SetThrowVelocityAwayFromContact
    move.w  #0x10, playerActionTimer(a5)

LinkedPlayerOrbitingPartner_DeathThrow:
    subq.w  #0x1, playerActionTimer(a5)
    bmi.opt  LinkedPlayerOrbitingPartner_DeathThrow_CountdownExpired
    bsr.w  PlayerLinked_DecelerateAlongOwnAngle
    bsr.w  LinkedPlayerOrbitingPartner_MeasureAngleToPartner
    bra.w  LinkedPlayerOrbitingPartner_MeasureDistanceToPartner
LinkedPlayerOrbitingPartner_DeathThrow_CountdownExpired:
    tst.w  recVitality(a5)
    beq.opt  LinkedPlayerOrbitingPartner_EnterDeathFall
    bmi.opt  LinkedPlayerOrbitingPartner_EnterDeathFall
    move.w  #0x40, playerTimedEffectTimer(a5)
    bra.w  LinkedPlayerOrbitingPartner_EnterOrbitControl

LinkedPlayerOrbitingPartner_EnterDeathFall:
    cmpi.w  #LinkedOrbitPhase_DeathFall, playerState(a5)
    beq.opt  LinkedPlayerOrbitingPartner_DeathFall
    move.w  #LinkedOrbitPhase_DeathFall, playerState(a5)
    move.b  #Sfx_PlayerDeath, d0
    jsr  SoundCommandQueue_Enqueue.l
    clr.b  playerAttackFlags(a5)
    clr.w  playerAttackStep(a5)
    clr.w  recVitality(a5)
    clr.w  linkedPlayerSatelliteBurstLatch(a5)
    move.l  #-0x8000, recMotionX(a5)
    move.l  #0x10000, recMotionY(a5)
    bclr  #PlayerBoundary_VerticalClampBit, playerBoundarySurfaceFlags(a5)
    bclr  #PlayerBoundary_HorizontalClampBit, playerBoundarySurfaceFlags(a5)
    clr.b  recCollisionMembership(a5)
    clr.b  recCollisionStatus(a5)
    move.b  #0xc0, recRenderPriorityBucket(a5)

LinkedPlayerOrbitingPartner_DeathFall:
    cmpi.w  #0x160, recScreenY(a5)
    bgt.opt  LinkedPlayerOrbitingPartner_Retire
    bsr.w  PlayerLinked_SpawnVelocityScriptAppearance
    bsr.w  LinkedPlayerOrbitingPartner_MeasureAngleToPartner
    bra.w  LinkedPlayerOrbitingPartner_MeasureDistanceToPartner

LinkedPlayerOrbitingPartner_Retire:
    move.w  #RecControl_Retire, recRenderState(a5)
    bset  #HudRefresh_RemoveBit, playerHudUpdateFlags(a5)
    cmpa.w  #Player1Record, a5
    bne.opt  LinkedPlayerOrbitingPartner_RetirePlayer2
    bclr  #ActivePlayer1Bit, ActivePlayerMask.w
    bclr  #VBlankControl_Player1Bit, RuntimeControlFlags.w
    rts
LinkedPlayerOrbitingPartner_RetirePlayer2:
    bclr  #ActivePlayer2Bit, ActivePlayerMask.w
    bclr  #VBlankControl_Player2Bit, RuntimeControlFlags.w
    rts

LinkedPlayerOrbitingPartner_EnterLandingReattachment:
    cmpi.w  #LinkedOrbitPhase_Reattachment, playerState(a5)
    beq.opt  LinkedPlayerOrbitingPartner_LandingReattachment
    move.w  #LinkedOrbitPhase_Reattachment, playerState(a5)
    move.w  #RecControl_RenderMovingTimedPacked, recRenderState(a5)
    clr.b  recCollisionMembership(a5)
    clr.w  linkedPlayerSatelliteBurstLatch(a5)
    clr.l  recMotionX(a5)
    clr.l  recMotionY(a5)

LinkedPlayerOrbitingPartner_LandingReattachment:
/* Predecrement before zero test: entering with radius zero wraps, not completes. */
    addi.w  #0x400, linkedOrbitAngle(a5)
    subq.w  #0x1, linkedOrbitDistance(a5)
    beq.opt  LinkedPlayerOrbitingPartner_CompleteLandingReattachment
    move.w  #0x2, playerTimedEffectTimer(a5)
    bra.w  LinkedPlayerOrbitingPartner_PositionOnOrbit
LinkedPlayerOrbitingPartner_CompleteLandingReattachment:
    move.w  #ObjectSelector_LinkedPlayerDriver, recType(a5)
    clr.w  playerState(a5)
    rts

PlayerLinked_SpawnVelocityScriptAppearanceForActivePlayers:
/*
 * Both spawners request the shared VelocityScriptAppearance record ($02CC) in
 * asm/engine/shared_math_and_object_support.s, and only on the frame where
 * the low two bits of the frame counter are zero.  Which of the two
 * scripts depends on whether both players are active.
 */
    move.w  SceneFrameCounter.w, d0
    andi.w  #0x3, d0
    bne.opt  PlayerLinked_SpawnVelocityScriptAppearanceReturn
    cmpi.b  #ActivePlayerBothMask, ActivePlayerMask.w
    beq.opt  PlayerLinked_SpawnVelocityScriptAppearanceForTwoPlayers
    jmp  SpawnVelocityScriptAppearance_WithScript0563EE.l
PlayerLinked_SpawnVelocityScriptAppearanceForTwoPlayers:
    jmp  SpawnVelocityScriptAppearance_WithScript056450.l
PlayerLinked_SpawnVelocityScriptAppearanceReturn:
    rts

PlayerLinked_SpawnVelocityScriptAppearance:
    move.w  SceneFrameCounter.w, d0
    andi.w  #0x3, d0
    bne.opt  PlayerLinked_SpawnVelocityScriptAppearanceFrameReturn
    jmp  SpawnVelocityScriptAppearance_WithScript056450.l
PlayerLinked_SpawnVelocityScriptAppearanceFrameReturn:
    rts

LinkedPlayerOrbitingPartner_LinkPartnerRecord:
    cmpa.w  #Player2Record, a5
    beq.opt  LinkedPlayerOrbitingPartner_LinkPlayer1
    move.w  #Player2Record, linkedRecordAssociatedPlayer(a5)
    rts
LinkedPlayerOrbitingPartner_LinkPlayer1:
    move.w  #Player1Record, linkedRecordAssociatedPlayer(a5)
    rts

LinkedPlayerOrbitingPartner_MeasureAngleToPartner:
/*
 * Measure partner-to-self angle from wrapped integer coordinate differences.
 * Control then chases the pad-selected target by $800; radius measurement and
 * correction are separate. These helpers are not all used in every phase.
 */
    movea.w  linkedRecordAssociatedPlayer(a5), a4
    move.w  recScreenX(a5), d0
    move.w  recScreenY(a5), d1
    sub.w  recScreenX(a4), d0
    sub.w  recScreenY(a4), d1
    jsr  Angle_FromDeltaXY.l
    move.w  d2, linkedOrbitAngle(a5)
    rts

LinkedPlayerOrbitingPartner_StepAngleToward:
/* D0.w target; N of wrapped CMP difference chooses direction, not signed BLT. */
    move.w  #0x800, d2
    move.w  linkedOrbitAngle(a5), d1
    cmp.w  d1, d0
    beq.opt  LinkedPlayerOrbitingPartner_StepAngleReturn
    bpl.opt  LinkedPlayerOrbitingPartner_StepAngleForward
    sub.w  d2, d1
    cmp.w  d1, d0
    bmi.opt  LinkedPlayerOrbitingPartner_StoreSteppedAngle
LinkedPlayerOrbitingPartner_StoreMeasuredAngle:
    move.w  d0, linkedOrbitAngle(a5)
    rts
LinkedPlayerOrbitingPartner_StepAngleForward:
    add.w  d2, d1
    cmp.w  d1, d0
    bmi.s  LinkedPlayerOrbitingPartner_StoreMeasuredAngle
LinkedPlayerOrbitingPartner_StoreSteppedAngle:
    move.w  d1, linkedOrbitAngle(a5)
LinkedPlayerOrbitingPartner_StepAngleReturn:
    rts

LinkedPlayerOrbitingPartner_MeasureDistanceToPartner:
/*
 * Unsigned integer root of squared SIGNED WORD coordinate deltas; coordinate
 * subtraction wraps before squaring. Store the root word, without a range guard.
 */
    movea.w  linkedRecordAssociatedPlayer(a5), a4
    move.w  recScreenX(a4), d0
    move.w  recScreenY(a4), d1
    sub.w  recScreenX(a5), d0
    sub.w  recScreenY(a5), d1
    muls.w  d0, d0
    muls.w  d1, d1
    add.l  d1, d0
    jsr  IntegerSquareRoot.l
    move.w  d0, linkedOrbitDistance(a5)
    rts

LinkedPlayerOrbitingPartner_StepDistanceToward18:
    move.w  linkedOrbitDistance(a5), d0
    cmpi.w  #0x18, d0
    beq.opt  LinkedPlayerOrbitingPartner_StepRadiusReturn
    blt.opt  LinkedPlayerOrbitingPartner_StepRadiusOutward
    subi.w  #0x4, d0
    cmpi.w  #0x18, d0
    bge.opt  LinkedPlayerOrbitingPartner_StoreRadius
LinkedPlayerOrbitingPartner_ClampRadius18:
    move.w  #0x18, linkedOrbitDistance(a5)
    rts
LinkedPlayerOrbitingPartner_StepRadiusOutward:
    addi.w  #0x4, d0
    cmpi.w  #0x18, d0
    bgt.s  LinkedPlayerOrbitingPartner_ClampRadius18
LinkedPlayerOrbitingPartner_StoreRadius:
    move.w  d0, linkedOrbitDistance(a5)
LinkedPlayerOrbitingPartner_StepRadiusReturn:
    rts

PlayerLinked_SnapAngleToPad:
/*
 * A valid pad nibble REPLACES D0.w with its exact eight-way angle, not a rounded
 * version of D0. The odd sentinel leaves D0 unchanged for conflicting/no input.
 */
    move.b  playerHeldInput(a5), d1
    andi.w  #PadButton_DirectionMask, d1
    asl.w  #0x1, d1
    move.w  PlayerLinkedPadSnapAngleTable(pc, d1.w), d1
    btst  #0x0, d1
    bne.opt  PlayerLinked_SnapAngleReturn
    move.w  d1, d0
PlayerLinked_SnapAngleReturn:
    rts

/*
 * Pad nibble to angle, for the snap in PlayerLinked_SnapAngleToPad.
 * $0001 has bit 0 set and marks a nibble with no usable direction.
 */
PlayerLinkedPadSnapAngleTable:
    .2byte  0x0001,0xC000,0x4000,0x0001,0x8000,0xA000,0x6000,0x0001
    .2byte  0x0000,0xE000,0x2000,0x0001,0x0001,0x0001,0x0001,0x0001

LinkedPlayerOrbitingPartner_PositionOnOrbit:
/*
 * Partner integer position plus high words of signed trig*(radius<<2).
 * Radius shift wraps as a word, products are signed; at ordinary radii this
 * compensates the trig table's $4000 amplitude. Keep position fractions intact.
 */
    lea.l  CosineTable.l, a0
    lea.l  SineTable.l, a1
    movea.w  linkedRecordAssociatedPlayer(a5), a4
    move.w  linkedOrbitDistance(a5), d3
    asl.w  #0x2, d3
    move.w  linkedOrbitAngle(a5), d2
    addi.w  #0x80, d2
    asr.w  #0x7, d2
    andi.w  #0x1fe, d2
    move.w  (a0, d2.w), d0
    move.w  (a1, d2.w), d1
    muls.w  d3, d0
    muls.w  d3, d1
    swap  d0
    swap  d1
    add.w  recScreenX(a4), d0
    add.w  recScreenY(a4), d1
    move.w  d0, recScreenX(a5)
    move.w  d1, recScreenY(a5)
    rts

LinkedPlayerOrbitingPartner_CarryPartnerVelocity:
/*
 * Carry the partner's motion.  In two-player play, and only while the
 * partner's linkedPlayerSatelliteBurstLatch(a4) is set, the partner's 16.16 velocity is added straight
 * into this record's 16.16 position, so the pair moves as one body.
 */
    cmpi.b  #ActivePlayerBothMask, ActivePlayerMask.w
    bne.opt  LinkedPlayerOrbitingPartner_CarryVelocityReturn
    movea.w  linkedRecordAssociatedPlayer(a5), a4
    tst.w  linkedPlayerSatelliteBurstLatch(a4)
    beq.opt  LinkedPlayerOrbitingPartner_CarryVelocityReturn
    move.l  recMotionX(a4), d0
    move.l  recMotionY(a4), d1
    add.l  d0, recScreenX(a5)
    add.l  d1, recScreenY(a5)
LinkedPlayerOrbitingPartner_CarryVelocityReturn:
    rts

PlayerLinked_AimVelocityAtPartner:
    cmpi.b  #ActivePlayerBothMask, ActivePlayerMask.w
    bne.opt  PlayerLinked_AimVelocityReturn
    movea.w  linkedRecordAssociatedPlayer(a5), a4
    tst.w  linkedPlayerSatelliteBurstLatch(a4)
    beq.opt  PlayerLinked_AimVelocityReturn
    move.w  recScreenX(a4), d0
    move.w  recScreenY(a4), d1
    sub.w  recScreenX(a5), d0
    sub.w  recScreenY(a5), d1
    jsr  Angle_FromDeltaXY.l
    lea.l  CosineTable.l, a0
    lea.l  SineTable.l, a1
    addi.w  #0x80, d2
    asr.w  #0x7, d2
    andi.w  #0x1fe, d2
    move.w  (a0, d2.w), d0
    move.w  (a1, d2.w), d1
    ext.l  d0
    ext.l  d1
    asl.l  #0x4, d0
    asl.l  #0x4, d1
    move.l  d0, recMotionX(a5)
    move.l  d1, recMotionY(a5)
PlayerLinked_AimVelocityReturn:
    rts

LinkedPlayerOrbitingPartner_SelectOrbitAnimation:
    move.b  playerWeaponAimAngle(a5), d0
    addi.b  #0x10, d0
    asr.w  #0x3, d0
    andi.w  #0x1c, d0
    move.l  LinkedPlayerOrbitingPartnerOrbitAnimation(pc, d0.w), d1
    cmp.l  linkedPlayerAnimationSelectionCache(a5), d1
    beq.opt  LinkedPlayerOrbitingPartner_SelectOrbitAnimationReturn
    move.l  d1, recMappingFrame(a5)
    move.l  d1, linkedPlayerAnimationSelectionCache(a5)
    clr.w  recByteMappingPlaybackState(a5)
LinkedPlayerOrbitingPartner_SelectOrbitAnimationReturn:
    rts

/*
 * Eight animations by rounded angle, in the shared bank at $0D73B0.
 */
LinkedPlayerOrbitingPartnerOrbitAnimation:
    .4byte  LinkedPlayerOrbitingPartner_OrbitAnimation_Angle0
    .4byte  LinkedPlayerOrbitingPartner_OrbitAnimation_Angle1
    .4byte  LinkedPlayerOrbitingPartner_OrbitAnimation_Angle2
    .4byte  LinkedPlayerOrbitingPartner_OrbitAnimation_Angle3
    .4byte  LinkedPlayerOrbitingPartner_OrbitAnimation_Angle4
    .4byte  LinkedPlayerOrbitingPartner_OrbitAnimation_Angle5
    .4byte  LinkedPlayerOrbitingPartner_OrbitAnimation_Angle6
    .4byte  LinkedPlayerOrbitingPartner_OrbitAnimation_Angle7

LinkedPlayerOrbitingPartner_SelectOrbitShotAnimation:
    tst.w  playerShotHitboxTimer(a5)
    beq.s  LinkedPlayerOrbitingPartner_SelectOrbitAnimation
    move.b  playerWeaponAimAngle(a5), d0
    addi.b  #0x10, d0
    asr.w  #0x3, d0
    andi.w  #0x1c, d0
    move.l  LinkedPlayerOrbitingPartnerOrbitShotAnimation(pc, d0.w), d1
    cmp.l  linkedPlayerAnimationSelectionCache(a5), d1
    beq.opt  LinkedPlayerOrbitingPartner_SelectOrbitShotAnimationReturn
    move.l  d1, recMappingFrame(a5)
    move.l  d1, linkedPlayerAnimationSelectionCache(a5)
    clr.w  recByteMappingPlaybackState(a5)
LinkedPlayerOrbitingPartner_SelectOrbitShotAnimationReturn:
    rts

/*
 * Eight animations by rounded angle, in the shared bank at $0D73B0.
 */
LinkedPlayerOrbitingPartnerOrbitShotAnimation:
    .4byte  LinkedPlayerOrbitingPartner_OrbitShotAnimation_Angle0
    .4byte  LinkedPlayerOrbitingPartner_OrbitShotAnimation_Angle1
    .4byte  LinkedPlayerOrbitingPartner_OrbitShotAnimation_Angle2
    .4byte  LinkedPlayerOrbitingPartner_OrbitShotAnimation_Angle3
    .4byte  LinkedPlayerOrbitingPartner_OrbitShotAnimation_Angle4
    .4byte  LinkedPlayerOrbitingPartner_OrbitShotAnimation_Angle5
    .4byte  LinkedPlayerOrbitingPartner_OrbitShotAnimation_Angle6
    .4byte  LinkedPlayerOrbitingPartner_OrbitShotAnimation_Angle7

/*
 * Burst child follows a living owner's integer corner while its burst latch is
 * nonzero; otherwise mark retirement for the general object scheduler.
 * @input A5 child; owner short-link; corner word offset 0/2/4/6, radius view 0/4
 * @trash D0 D1 D2 A4
 * @effect Initializes packed word-timed mapping/bounds/damage; updates integer
 *         X/Y and attributes or sets retire. Fractions and velocities untouched.
 * @note D0-D2 high words and upper SR unchanged; CCR/X path-dependent.
 *       Any nonzero radius view selects radius 4; no owner/phase/index validation.
 */
LinkedPlayerCornerSatellite_Update:
    move.w  recState(a5), d0
    bne.opt  LinkedPlayerCornerSatellite_UpdateFromOwner
    move.w  #RecControl_RenderPacked|RecControl_TimedMapping, recRenderState(a5)
    move.b  #(1<<CollisionList1Bit), recCollisionMembership(a5)
    move.l  #RecBounds(-8, 8, -8, 8), recSecondaryBoundsLocalTop(a5)
    move.w  #0x2, recDamage(a5)
    move.l  #LinkedPlayerCornerSatelliteAnimation, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    move.w  #LinkedChildPhase_Active, recState(a5)
LinkedPlayerCornerSatellite_UpdateFromOwner:
    movea.w  linkedRecordAssociatedPlayer(a5), a4
    tst.w  recVitality(a4)
    beq.opt  LinkedPlayerCornerSatellite_Remove
    bmi.opt  LinkedPlayerCornerSatellite_Remove
    tst.w  linkedPlayerSatelliteBurstLatch(a4)
    bne.opt  LinkedPlayerCornerSatellite_PositionAtCornerRadius8
LinkedPlayerCornerSatellite_Remove:
    bset  #RecControl_RetireBit, recRenderState(a5)
    rts

LinkedPlayerCornerSatellite_PositionAtCornerRadius8:
    tst.w  linkedCornerSatelliteRadius(a5)
    bne.opt  LinkedPlayerCornerSatellite_PositionAtCornerRadius4
    move.w  linkedCornerSatelliteIndex(a5), d2
    move.w  recScreenX(a4), d0
    move.w  recScreenY(a4), d1
    add.w  LinkedPlayerCornerSatelliteCornerOffsetX8(pc, d2.w), d0
    add.w  LinkedPlayerCornerSatelliteCornerOffsetY8(pc, d2.w), d1
    move.w  d0, recScreenX(a5)
    move.w  d1, recScreenY(a5)
    move.w  LinkedPlayerCornerSatelliteCornerAttribute(pc, d2.w), recTileAttributes(a5)
    rts

/*
 * Four corners at radius 8, indexed by linkedCornerSatelliteIndex(a5), and the attribute word
 * each corner installs into $E(a5).  The radius-4 routine reads this
 * same attribute table at a different displacement.
 */
LinkedPlayerCornerSatelliteCornerOffsetX8:
    .2byte  0x0008,0xFFF8,0xFFF8,0x0008
LinkedPlayerCornerSatelliteCornerOffsetY8:
    .2byte  0x0008,0x0008,0xFFF8,0xFFF8
LinkedPlayerCornerSatelliteCornerAttribute:
    .2byte  0x9B00,0x9300,0x8300,0x8B00

LinkedPlayerCornerSatellite_PositionAtCornerRadius4:
    move.w  linkedCornerSatelliteIndex(a5), d2
    move.w  recScreenX(a4), d0
    move.w  recScreenY(a4), d1
    add.w  LinkedPlayerCornerSatelliteCornerOffsetX4(pc, d2.w), d0
    add.w  LinkedPlayerCornerSatelliteCornerOffsetY4(pc, d2.w), d1
    move.w  d0, recScreenX(a5)
    move.w  d1, recScreenY(a5)
    move.w  LinkedPlayerCornerSatelliteCornerAttribute(pc, d2.w), recTileAttributes(a5)
    rts

/*
 * The same four corners at radius 4.
 */
LinkedPlayerCornerSatelliteCornerOffsetX4:
    .2byte  0x0004,0xFFFC,0xFFFC,0x0004
LinkedPlayerCornerSatelliteCornerOffsetY4:
    .2byte  0x0004,0x0004,0xFFFC,0xFFFC

/*
 * General active-list packed path uses WORD timing: frame-relative word offset
 * and signed duration word. Duration 2 shows frame 0 for two unpaused reads,
 * then $FFFF holds frame 1. This is not the fixed-player
 * byte-timing view used by the driver/partner's shared animation bank.
 */
LinkedPlayerCornerSatelliteAnimation:
    .2byte  LinkedPlayerCornerSatelliteFrame0-LinkedPlayerCornerSatelliteAnimation,0x0002
LinkedPlayerCornerSatelliteTiming1:
    .2byte  LinkedPlayerCornerSatelliteFrame1-LinkedPlayerCornerSatelliteTiming1,0xFFFF
LinkedPlayerCornerSatelliteFrame0:
    .2byte  0x88B4,0x0500 /* 16x16 ; final piece */
    .byte  0xF0,0xF0 /* y -16, x -16 */
LinkedPlayerCornerSatelliteFrame1:
    .2byte  0x88B0,0x0500 /* 16x16 ; final piece */
    .byte  0xF0,0xF0 /* y -16, x -16 */

/*
 * Debris child damps Y by $1000 toward zero; X is retained. General motion and
 * boundary culling own its integration/exit; this handler has no lifetime timer.
 * @input A5 child; state zero initializes, any nonzero state damps
 * @trash D0 D1
 * @effect Mapping/render/collision initialization and Y velocity only
 * @note Upper SR unchanged; CCR/X depend on zero/sign/clamp path. No links.
 */
LinkedPlayerFallingChild_Update:
    move.w  recState(a5), d0
    bne.opt  LinkedPlayerFallingChild_Decelerate
    move.w  #LinkedChildPhase_Active, recState(a5)
    move.w  #RecControl_RenderMovingPackedCulled, recRenderState(a5)
    clr.b  recCollisionMembership(a5)
    move.l  #LinkedPlayerFallingChildFrame, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    move.w  #0x45C|VDP_TilePriority, recTileAttributes(a5)
LinkedPlayerFallingChild_Decelerate:
    move.l  #0x1000, d1
    move.l  recMotionY(a5), d0
    beq.opt  LinkedPlayerFallingChild_Return
    bmi.opt  LinkedPlayerFallingChild_NegativeVelocity
    sub.l  d1, d0
    bpl.opt  LinkedPlayerFallingChild_StoreVerticalVelocity
LinkedPlayerFallingChild_ClearVerticalVelocity:
    clr.l  recMotionY(a5)
    rts
LinkedPlayerFallingChild_NegativeVelocity:
    add.l  d1, d0
    bpl.s  LinkedPlayerFallingChild_ClearVerticalVelocity
LinkedPlayerFallingChild_StoreVerticalVelocity:
    move.l  d0, recMotionY(a5)
LinkedPlayerFallingChild_Return:
    rts

/*
 * One packed piece with no timing stream. $CE00 has bit 13 clear, so the
 * general active-list packed path reads recMappingFrame(a5) as a frame.
 */
LinkedPlayerFallingChildFrame:
    .2byte  0xE800,0x0C00 /* 32x8 ; final piece */
    .byte  0xFB,0xEE /* y -5, x -18 */
