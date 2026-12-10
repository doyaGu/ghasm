/* MODULE OWNERSHIP */
/* @module targeting_launch_support $02A68A $02AECE */
/* @region m68k_code targeting_noop_update $02A68A $02A68C */
/* @region m68k_code targeting_record_pool_scan $02A68C $02A6A8 */
/* @region m68k_code targeting_face_target $02A6A8 $02A742 */
/* @region m68k_code targeting_aim_place_muzzle $02A742 $02A79E */
/* @region m68k_code targeting_aim_by_difficulty $02A79E $02A84E */
/* @region m68k_code targeting_face_vertical_fold $02A84E $02A884 */
/* @region m68k_code targeting_lob_projectile $02A884 $02A906 */
/* @region m68k_code targeting_consume_target $02A906 $02A918 */
/* @region m68k_code airborne_launch_dispatch $02A918 $02A922 */
/* @region pointer_table airborne_launch_phase_table $02A922 $02A92A */
/* @region m68k_code airborne_launch_initialize $02A92A $02AA00 */
/* @region m68k_code airborne_launch_advance_land $02AA00 $02AA9E */
/* @region m68k_code landing_trans_seed_random $02AA9E $02AAC0 */
/* @region m68k_code landing_trans_interrupted $02AAC0 $02AAE2 */
/* @region m68k_code landing_trans_select_next $02AAE2 $02AB70 */
/* @region structured_data landing_trans_emitter_table $02AB70 $02AB78 */
/* @region m68k_code landing_walker_start $02AB78 $02AB94 */
/* @region m68k_code landing_walker_reset $02AB94 $02ABBA */
/* @region m68k_code landing_walker_dispatch $02ABBA $02ABE2 */
/* @region pointer_table landing_walker_phase_table $02ABE2 $02ABFA */
/* @region m68k_code landing_walker_stand $02ABFA $02AC1A */
/* @region m68k_code landing_walker_wait_release $02AC1A $02AC44 */
/* @region m68k_code landing_walker_prepare_rise $02AC44 $02AC5E */
/* @region m68k_code landing_walker_rise $02AC5E $02AC9A */
/* @region m68k_code landing_walker_fall $02AC9A $02ACF4 */
/* @region m68k_code landing_walker_bounce $02ACF4 $02AD16 */
/* @region pointer_table targeting_std_dir_poses $02AD16 $02AD56 */
/* @region structured_data targeting_std_muzzle_offsets $02AD56 $02AD66 */
/* @region pointer_table targeting_alt_dir_poses $02AD66 $02ADA6 */
/* @region structured_data targeting_alt_muzzle_offsets $02ADA6 $02ADB6 */
/* @region pointer_table targeting_diff_dir_poses $02ADB6 $02ADD6 */
/* @region structured_data targeting_diff_muzzle_offsets $02ADD6 $02ADE6 */
/* @region pointer_table targeting_mixed_dir_poses $02ADE6 $02AE06 */
/* @region structured_data targeting_mixed_muzzle_offsets $02AE06 $02AE16 */
/* @region pointer_table targeting_res_dir_poses $02AE16 $02AE36 */
/* @region structured_data targeting_res_muzzle_offsets $02AE36 $02AE46 */
/* @region pointer_table targeting_long_dir_poses $02AE46 $02AE86 */
/* @region structured_data targeting_long_muzzle_offsets $02AE86 $02AE96 */
/* @region unknown targeting_launch_support_unreferenced_suffix $02AE96 $02AEBE */
/*
 * @local_asset assets/extracted/objects/targeting_launch_support_unreferenced_suffix.bin $02AE96 $02AEBE
 */
/* @region structured_data targeting_rank_random_masks $02AEBE $02AECE */
/* @external Angle_FromDeltaXY $003202 */
/* @external Angle_QuantizeD2To16 $02A252 */
/* @external Angle_QuantizeD2To32 $02A240 */
/* @external Angle_QuantizeD2To64 $02A22E */
/* @external Angle_QuantizeReducedD2To64 $02A234 */
/* @external FindFreeRecord_CE00 $055F6A */
/* @external FindFreeRecord_D400 $055FC0 */
/* @external MapCollision_QueryPoint $00B95A */
/* @external AirborneLaunch_ThrowPose $0E0882 */
/* @external AirborneLaunch_ThrowPoseMirrored $0E0896 */
/* @external PackedSpriteAnimation_TargetingLaunchSupport_01 $0DFFCE */
/* @external PackedSpriteAnimation_TargetingLaunchSupport_02 $0DFFEE */
/* @external PackedSpriteAnimation_PackedBankA_47 $0DF4A4 */
/* @external PackedSpriteFrame_TargetingLaunchSupport_01 $0DF884 */
/* @external PackedSpriteFrame_TargetingLaunchSupport_02 $0DF8AA */
/* @external PackedSpriteFrame_TargetingLaunchSupport_03 $0DF8D0 */
/* @external PackedSpriteFrame_TargetingLaunchSupport_04 $0DF8F6 */
/* @external PackedSpriteFrame_TargetingLaunchSupport_05 $0DF91C */
/* @external PackedSpriteFrame_TargetingLaunchSupport_06 $0DFA66 */
/* @external PackedSpriteFrame_TargetingLaunchSupport_07 $0DFA8C */
/* @external PackedSpriteFrame_TargetingLaunchSupport_08 $0DFAB2 */
/* @external PackedSpriteFrame_TargetingLaunchSupport_09 $0DFAD8 */
/* @external PackedSpriteFrame_TargetingLaunchSupport_10 $0DFAFE */
/* @external PackedSpriteFrame_TargetingLaunchSupport_11 $0DFB24 */
/* @external PackedSpriteFrame_TargetingLaunchSupport_12 $0DFB4A */
/* @external PackedSpriteFrame_TargetingLaunchSupport_13 $0DFB70 */
/* @external PackedSpriteFrame_TargetingLaunchSupport_14 $0DFCF2 */
/* @external PackedSpriteFrame_TargetingLaunchSupport_15 $0DFD18 */
/* @external PackedSpriteFrame_TargetingLaunchSupport_16 $0DFD3E */
/* @external PackedSpriteFrame_TargetingLaunchSupport_17 $0DFD64 */
/* @external PackedSpriteFrame_TargetingLaunchSupport_18 $0DFD8A */
/* @external PackedSpriteFrame_TargetingLaunchSupport_19 $0E0398 */
/* @external PackedSpriteFrame_TargetingLaunchSupport_20 $0E03BE */
/* @external PackedSpriteFrame_TargetingLaunchSupport_21 $0E03E4 */
/* @external PackedSpriteFrame_TargetingLaunchSupport_22 $0E040A */
/* @external PackedSpriteFrame_TargetingLaunchSupport_23 $0E0430 */
/* @external PackedSpriteFrame_TargetingLaunchSupport_24 $0E0512 */
/* @external PackedSpriteFrame_TargetingLaunchSupport_25 $0E0538 */
/* @external PackedSpriteFrame_TargetingLaunchSupport_26 $0E055E */
/* @external PackedSpriteFrame_TargetingLaunchSupport_27 $0E0584 */
/* @external PackedSpriteFrame_TargetingLaunchSupport_28 $0E05AA */
/* @external PackedSpriteFrame_TargetingLaunchSupport_29 $0E182E */
/* @external PackedSpriteFrame_TargetingLaunchSupport_30 $0E1842 */
/* @external PackedSpriteFrame_TargetingLaunchSupport_31 $0E1856 */
/* @external PackedSpriteFrame_TargetingLaunchSupport_32 $0E186A */
/* @external PackedSpriteFrame_PinkyPilotDown $0E187E */
/* @external PackedSpriteFrame_TargetingLaunchSupport_33 $0E1892 */
/* @external PackedSpriteFrame_TargetingLaunchSupport_34 $0E18A6 */
/* @external PackedSpriteFrame_TargetingLaunchSupport_35 $0E18BA */
/* @external SpriteMappingFrame_TargetingLaunchSupport_01 $0DE0B0 */
/* @external SpriteMappingFrame_TargetingLaunchSupport_02 $0DE0E0 */
/* @external SpriteMappingFrame_TargetingLaunchSupport_03 $0DE110 */
/* @external SpriteMappingFrame_TargetingLaunchSupport_04 $0DE140 */
/* @external SpriteMappingFrame_TargetingLaunchSupport_05 $0DE170 */
/* @external SpriteMappingFrame_TargetingLaunchSupport_06 $0DE314 */
/* @external SpriteMappingFrame_TargetingLaunchSupport_07 $0DE344 */
/* @external SpriteMappingFrame_TargetingLaunchSupport_08 $0DE374 */
/* @external SpriteMappingFrame_TargetingLaunchSupport_09 $0DE3A4 */
/* @external SpriteMappingFrame_TargetingLaunchSupport_10 $0DE3D4 */
/* @external SpriteMappingFrame_TargetingLaunchSupport_11 $0DE404 */
/* @external SpriteMappingFrame_TargetingLaunchSupport_12 $0DE434 */
/* @external SpriteMappingFrame_TargetingLaunchSupport_13 $0DE464 */
/* @external SpriteMappingFrame_TargetingLaunchSupport_14 $0DE64C */
/* @external SpriteMappingFrame_TargetingLaunchSupport_15 $0DE67C */
/* @external SpriteMappingFrame_TargetingLaunchSupport_16 $0DE6AC */
/* @external SpriteMappingFrame_TargetingLaunchSupport_17 $0DE6DC */
/* @external SpriteMappingFrame_TargetingLaunchSupport_18 $0DE70C */
/* @external SoundCommandQueue_Enqueue $003196 */
/* END MODULE OWNERSHIP */
/*
 * Shared directional poses, partial muzzle births and in-place throw/landing.
 * Callers choose packed or cached mapping profiles and supply a valid target;
 * this service neither selects a player nor uploads art. A5 owns the record.
 * +40 is consumed independently of the retained +42 throw partner. Landing
 * retypes that same record as an emitter; the scheduler integrates position.
 * Uncalled helpers/profiles remain bounded, and the unknown suffix stays raw.
 */

    .section .rom.targeting_launch_support,"ax",@progbits

    .global TargetingLaunchSupport_FaceTarget
    .global TargetingLaunchSupport_AimAndPlaceAtMuzzle
    .global TargetingLaunchSupport_AimAndPlaceByDifficulty
    .global TargetingLaunchSupport_AllocateAndPlaceAtMuzzle
    .global TargetingLaunchSupport_AimAndPlaceDefaultPrecision
    .global TargetingLaunchSupport_FaceTargetWithVerticalFold
    .global TargetingLaunchSupport_LobProjectile
    .global TargetingLaunchSupport_ConsumePendingTarget
    .global AirborneLaunch_Dispatch
    .global LandingTransition_SelectNextBehaviour
    .global LandingWalker_Start
    .global TargetingLaunchSupport_StandardDirectionPoses
    .global TargetingLaunchSupport_StandardCachedDirectionPoses
    .global TargetingLaunchSupport_StandardMuzzleOffsets
    .global TargetingLaunchSupport_AlternateDirectionPoses
    .global TargetingLaunchSupport_MineSoldierDirectionPoses
    .global TargetingLaunchSupport_MineSoldierMuzzleOffsets
    .global TargetingLaunchSupport_AlternateCachedDirectionPoses
    .global TargetingLaunchSupport_AlternateMuzzleOffsets
    .global TargetingLaunchSupport_PinkyPilotDirectionPoses
    .global TargetingLaunchSupport_PinkyPilotMuzzleOffsets
    .global TargetingLaunchSupport_LongReachDirectionPoses
    .global TargetingLaunchSupport_LongReachCachedDirectionPoses
    .global TargetingLaunchSupport_LongReachMuzzleOffsets
    .global TargetingLaunchSupport_NoopUpdate
    .global LandingWalker_Dispatch

    .extern Angle_FromDeltaXY
    .extern Angle_QuantizeD2To64
    .extern Angle_QuantizeReducedD2To64
    .extern Angle_QuantizeD2To32
    .extern Angle_QuantizeD2To16
    .extern MapCollision_QueryPoint
    .extern PackedSpriteAnimation_PackedBankA_47
    .extern PackedSpriteAnimation_TargetingLaunchSupport_01
    .extern PackedSpriteAnimation_TargetingLaunchSupport_02
    .extern PackedSpriteFrame_TargetingLaunchSupport_01
    .extern PackedSpriteFrame_TargetingLaunchSupport_02
    .extern PackedSpriteFrame_TargetingLaunchSupport_03
    .extern PackedSpriteFrame_TargetingLaunchSupport_04
    .extern PackedSpriteFrame_TargetingLaunchSupport_05
    .extern PackedSpriteFrame_TargetingLaunchSupport_06
    .extern PackedSpriteFrame_TargetingLaunchSupport_07
    .extern PackedSpriteFrame_TargetingLaunchSupport_08
    .extern PackedSpriteFrame_TargetingLaunchSupport_09
    .extern PackedSpriteFrame_TargetingLaunchSupport_10
    .extern PackedSpriteFrame_TargetingLaunchSupport_11
    .extern PackedSpriteFrame_TargetingLaunchSupport_12
    .extern PackedSpriteFrame_TargetingLaunchSupport_13
    .extern PackedSpriteFrame_TargetingLaunchSupport_14
    .extern PackedSpriteFrame_TargetingLaunchSupport_15
    .extern PackedSpriteFrame_TargetingLaunchSupport_16
    .extern PackedSpriteFrame_TargetingLaunchSupport_17
    .extern PackedSpriteFrame_TargetingLaunchSupport_18
    .extern PackedSpriteFrame_TargetingLaunchSupport_19
    .extern PackedSpriteFrame_TargetingLaunchSupport_20
    .extern PackedSpriteFrame_TargetingLaunchSupport_21
    .extern PackedSpriteFrame_TargetingLaunchSupport_22
    .extern PackedSpriteFrame_TargetingLaunchSupport_23
    .extern PackedSpriteFrame_TargetingLaunchSupport_24
    .extern PackedSpriteFrame_TargetingLaunchSupport_25
    .extern PackedSpriteFrame_TargetingLaunchSupport_26
    .extern PackedSpriteFrame_TargetingLaunchSupport_27
    .extern PackedSpriteFrame_TargetingLaunchSupport_28
    .extern PackedSpriteFrame_TargetingLaunchSupport_29
    .extern PackedSpriteFrame_TargetingLaunchSupport_30
    .extern PackedSpriteFrame_TargetingLaunchSupport_31
    .extern PackedSpriteFrame_TargetingLaunchSupport_32
    .extern PackedSpriteFrame_PinkyPilotDown
    .extern PackedSpriteFrame_TargetingLaunchSupport_33
    .extern PackedSpriteFrame_TargetingLaunchSupport_34
    .extern PackedSpriteFrame_TargetingLaunchSupport_35
    .extern SpriteMappingFrame_TargetingLaunchSupport_01
    .extern SpriteMappingFrame_TargetingLaunchSupport_02
    .extern SpriteMappingFrame_TargetingLaunchSupport_03
    .extern SpriteMappingFrame_TargetingLaunchSupport_04
    .extern SpriteMappingFrame_TargetingLaunchSupport_05
    .extern SpriteMappingFrame_TargetingLaunchSupport_06
    .extern SpriteMappingFrame_TargetingLaunchSupport_07
    .extern SpriteMappingFrame_TargetingLaunchSupport_08
    .extern SpriteMappingFrame_TargetingLaunchSupport_09
    .extern SpriteMappingFrame_TargetingLaunchSupport_10
    .extern SpriteMappingFrame_TargetingLaunchSupport_11
    .extern SpriteMappingFrame_TargetingLaunchSupport_12
    .extern SpriteMappingFrame_TargetingLaunchSupport_13
    .extern SpriteMappingFrame_TargetingLaunchSupport_14
    .extern SpriteMappingFrame_TargetingLaunchSupport_15
    .extern SpriteMappingFrame_TargetingLaunchSupport_16
    .extern SpriteMappingFrame_TargetingLaunchSupport_17
    .extern SpriteMappingFrame_TargetingLaunchSupport_18
    .extern AirborneLaunch_ThrowPose
    .extern AirborneLaunch_ThrowPoseMirrored
    .extern FindFreeRecord_D400
    .extern SoundCommandQueue_Enqueue
    .extern FindFreeRecord_CE00

    .include "../../gnu/game_ram.inc"
#include "../../gnu/objects/collision_fields.inc"
    .include "../../gnu/objects/render_fields.inc"
    .include "../../gnu/objects/record_fields.inc"
    .include "../../gnu/objects/selectors.inc"
    .include "../../gnu/objects/paired_radial_emitter_fields.inc"
    .include "../../gnu/hardware/vdp.inc"

    /* Shared targeting records use these private words as lifecycle phase,
     * partner links, and timers. */
    .equ TargetingLaunchSupport_LifecyclePhase, recState
    .equ AirborneLaunch_PartnerFacing, 0x06
    .equ LandingTransition_PendingTargetRecord, recCollisionLink40
    .equ AirborneLaunch_PartnerRecord, recCollisionLink42
    .equ LandingWalker_PreRiseTimer, recAngle
    .equ TargetingLaunchSupport_LobVariantFlags, 0x56
    .equ LobVariant_FlatFastBit, 3
    /* +58 holds the previous owner's reciprocal link to its active linked
     * melee/lunge hitbox (MeleeGrabEnemy_LinkedRecord / MeleeGrabEnemyVariant_LinkedHitboxRecord);
     * conversion clears it to cancel that strike (native melee_combat.c cancel_linked_strike). */
    .equ LandingTransition_RandomByte, 0x5C
    .equ LandingWalker_RiseMappingAnimation, PackedSpriteAnimation_TargetingLaunchSupport_01
    .equ LandingWalker_ApexMappingAnimation, PackedSpriteAnimation_TargetingLaunchSupport_02
    .equ LandingWalker_StandingMappingAnimation, PackedSpriteAnimation_PackedBankA_47
    .equ LaunchPhase_Initialize, 0x00
    .equ LaunchPhase_Motion, 0x04
    .equ WalkerPhase_Stand, 0x00
    .equ WalkerPhase_Wait, 0x04
    .equ WalkerPhase_PrepareRise, 0x08
    .equ WalkerPhase_Rise, 0x0C
    .equ WalkerPhase_Fall, 0x10
    .equ WalkerPhase_Bounce, 0x14
    .equ TargetingLaunchSupport_PhaseStride, 4
    .equ LaunchGravity, 0x4000
    .equ LaunchGravityThreshold, 0x60000

/*
 * Inert registry update: all GP/CCR preserved, no RAM/queue/hardware effects.
 * @preserve D0 D1 D2 D3 D4 D5 D6 D7 A0 A1 A2 A3 A4 A5 A6
 * @effect no memory or hardware writes; balanced stack
 */
TargetingLaunchSupport_NoopUpdate:
    rts

/*
 * Eight CB00 records: D0.w=0/Z=1 at the first free slot; D0.l=1/Z=0 only
 * when all are occupied. A0=free slot or CE00 endpoint. No writes; X retained.
 * No rooted caller is confirmed for this private entry.
 */
TargetingLaunchSupport_RecordPoolIsFull:
    movea.l  #FixedRecordC9E0+0x120, a0
RecordPoolScan_NextRecord:
    move.w  recType(a0), d0
    beq.w  RecordPoolScan_Return
    lea.l  ObjectRecordSize(a0), a0
    cmpa.w  #ObjectPoolCE00Start, a0
    bmi.w  RecordPoolScan_NextRecord
    moveq  #1, d0
RecordPoolScan_Return:
    rts

/*
 * A0=target, A1=eight mapping pointers, D7 bit 0=use existing owner H flip.
 * Integer word deltas feed the shared angle service. D5.w=rounded motion
 * index 0..112/16; D0.w=pose byte offset 0..28/4, D6.w=folded pose offset.
 * Writes owner mapping/H flip; retains V flip and mapping timer. D7 bit 0
 * is consumed. Scratch D0/D1/D2/D5/D6/D7/A0; A1/A2 preserved. CCR not a result.
 * @input A5.l owner with integer XY and tile flip attributes
 * @input A0.l readable target record with integer XY
 * @input A1.l eight compatible mapping pointers in clockwise direction order
 * @input D7.w bit 0 requests retained H flip; other bits survive
 * @output D5.w motion index 0..112 in steps of 16
 * @output D0.w unfurled pose byte offset 0..28 in steps of 4
 * @output D6.w H-folded pose byte offset
 * @trash D0 D1 D2 D5 D6 D7 A0
 * @effect writes owner mapping/H flip only; no queue or hardware output
 * @note CCR may change XNZVC; balanced stack; A5 and unlisted GP retained
 */
TargetingLaunchSupport_FaceTarget:
    move.w  recScreenX(a0), d0
    move.w  recScreenY(a0), d1
    sub.w  recScreenX(a5), d0
    sub.w  recScreenY(a5), d1
    jsr  Angle_FromDeltaXY.l
    jsr  Angle_QuantizeD2To64.l
    asr.w  #0x2, d0
    move.w  d0, d5
    asr.w  #0x2, d0

/*
 * Eight-direction pose selection. Vertical offsets $08/$18 retain H flip;
 * right-side poses clear it, left-side poses set it and fold D6. With D7.0,
 * retain the caller's H flip instead. Installs a mapping pointer, not a timer.
 */
TargetingLaunchSupport_SelectDirectionPose:
    move.w  d0, d6
    btst  #0x0, d7
    bne.opt  TargetingLaunchSupport_SelectDirectionPose_UseCallerDirection
    cmpi.w  #0x18, d0
    beq.opt  TargetingLaunchSupport_SelectDirectionPose_InstallPose
    cmpi.w  #0x8, d0
    beq.opt  TargetingLaunchSupport_SelectDirectionPose_InstallPose
    cmpi.w  #0x18, d0
    bpl.opt  TargetingLaunchSupport_SelectDirectionPose_InstallDirectPose
    cmpi.w  #0x8, d0
    bmi.opt  TargetingLaunchSupport_SelectDirectionPose_InstallDirectPose
    ori.w  #VDP_TileHFlip, recTileAttributes(a5)
    bra.opt  TargetingLaunchSupport_SelectDirectionPose_ResolveMirroredDirection
TargetingLaunchSupport_SelectDirectionPose_InstallDirectPose:
    andi.w  #VDP_TileHFlipClearMask, recTileAttributes(a5)
    move.l  (a1, d0.w), recMappingFrame(a5)
    rts
TargetingLaunchSupport_SelectDirectionPose_UseCallerDirection:
    bclr  #0x0, d7
    btst  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    beq.opt  TargetingLaunchSupport_SelectDirectionPose_InstallPose
TargetingLaunchSupport_SelectDirectionPose_ResolveMirroredDirection:
    btst  #0x2, d0
    bne.opt  TargetingLaunchSupport_SelectDirectionPose_QuarterTurn
    btst  #0x3, d0
    bne.opt  TargetingLaunchSupport_SelectDirectionPose_InstallPose
    eori.w  #0x10, d6 /* opposite half turn */
    move.l  (a1, d6.w), recMappingFrame(a5)
    rts
TargetingLaunchSupport_SelectDirectionPose_QuarterTurn:
    eori.w  #0x8, d6 /* quarter turn */
TargetingLaunchSupport_SelectDirectionPose_InstallPose:
    move.l  (a1, d6.w), recMappingFrame(a5)
    rts

/*
 * Face first, then find a CE00 slot. D7.w=child selector (bit 0 protocol above),
 * A2=muzzle pairs. Failure still changes owner pose; no child is written.
 * Success returns A0=child, writes type/angle/integer XY only: fractions and
 * other free-slot fields survive. Scratch as FaceTarget plus D3. CCR is not
 * an allocation result after placement; the internal branch consumes Z first.
 * @input A5.l owner; same facing inputs as FaceTarget
 * @input A0.l readable target record
 * @input A1.l eight compatible mapping pointers
 * @input A2.l eight signed X/Y byte pairs
 * @input D7.w child selector with optional bit 0 retained-H-flip request
 * @output A0.l child on success; D400 endpoint on failure
 * @trash D0 D1 D2 D3 D5 D6 D7 A0
 * @effect updates owner pose; success writes CE00 child type/angle/integer XY only
 * @note CCR may change XNZVC, not success; no queue/hardware; balanced stack
 */
TargetingLaunchSupport_AimAndPlaceAtMuzzle:
    bsr.w  TargetingLaunchSupport_FaceTarget
    movem.l  d0, -(a7)
    jsr  FindFreeRecord_CE00.l
    movem.l  (a7)+, d0
    bne.opt  TargetingLaunchSupport_AimAndPlace_NoFreeRecord

/*
 * Shared tail: store the fine direction in the new record's $48, then read the muzzle offset
 * for direction d6 from a2 - high byte X, low byte Y, both signed - negate each component the
 * display flags mirror, and add this object's own position to get an absolute placement.
 */
TargetingLaunchSupport_PlaceAllocatedRecordAtMuzzle:
    move.w  d5, recAngle(a0)
    asr.w  #0x1, d6
    move.w  (a2, d6.w), d1
    move.w  d1, d3
    ext.w  d1
    asr.w  #0x8, d3
    ext.w  d3
    move.w  d7, recType(a0)
    btst  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    beq.opt  TargetingLaunchSupport_PlaceAllocatedRecordAtMuzzle_AddXOffset
    eori.w  #0xFFFF, d3
    addq.w  #0x1, d3
TargetingLaunchSupport_PlaceAllocatedRecordAtMuzzle_AddXOffset:
    add.w  recScreenX(a5), d3
    move.w  d3, recScreenX(a0)
    btst  #VDP_TileVFlipHighByteBit, recTileAttributes(a5)
    beq.opt  TargetingLaunchSupport_PlaceAllocatedRecordAtMuzzle_AddYOffset
    eori.w  #0xFFFF, d1
    addq.w  #0x1, d1
TargetingLaunchSupport_PlaceAllocatedRecordAtMuzzle_AddYOffset:
    add.w  recScreenY(a5), d1
    move.w  d1, recScreenY(a0)
TargetingLaunchSupport_AimAndPlace_NoFreeRecord:
    rts

/*
 * The same placement, with aiming precision selected by DifficultySetting:
 * 16-unit quantization from setting 4 up, 32-unit quantization on setting 2,
 * and the plain 64-unit facing path otherwise, all using the D400 pool.
 * Valid difficulty domain is the game's nonnegative settings. Fine result in
 * D5 for projectile motion; both harder paths re-quantize the already reduced
 * D2 to 64 units for the coarser animation direction. Same writes/scratch as
 * AimAndPlaceAtMuzzle; precision does not change the eight-pose resource ABI.
 * @input A5.l owner; DifficultySetting is normally 0/2/4/6
 * @input A0.l readable target record
 * @input A1.l eight compatible mapping pointers
 * @input A2.l eight signed X/Y byte pairs
 * @input D7.w child selector with optional bit 0 retained-H-flip request
 * @output D5.w motion index: step 16/8/4 for difficulty 0/2/4-or-6
 * @output A0.l child on success; final D400 candidate on failure
 * @trash D0 D1 D2 D3 D5 D6 D7 A0
 * @effect updates owner pose; success partially constructs one D400 child
 * @note CCR may change XNZVC, not success; no queue/hardware; balanced stack
 */
TargetingLaunchSupport_AimAndPlaceByDifficulty:
    move.w  DifficultySetting.w, d0
    cmpi.w  #Difficulty_Hard, d0
    bpl.opt  TargetingLaunchSupport_AimWith16UnitPrecision
    cmpi.w  #Difficulty_Normal, d0
    beq.opt  TargetingLaunchSupport_AimWith32UnitPrecision
    bra.w  TargetingLaunchSupport_AimAndPlaceDefaultPrecision
TargetingLaunchSupport_AimWith16UnitPrecision:
    move.w  recScreenX(a0), d0
    move.w  recScreenY(a0), d1
    sub.w  recScreenX(a5), d0
    sub.w  recScreenY(a5), d1
    jsr  Angle_FromDeltaXY.l
    jsr  Angle_QuantizeD2To16.l
    asr.w  #0x2, d0
    move.w  d0, d5
    jsr  Angle_QuantizeReducedD2To64.l
    asr.w  #0x4, d0
    bsr.w  TargetingLaunchSupport_SelectDirectionPose
    movem.l  d0, -(a7)
    jsr  FindFreeRecord_D400.l
    movem.l  (a7)+, d0
    beq.w  TargetingLaunchSupport_PlaceAllocatedRecordAtMuzzle
    rts
TargetingLaunchSupport_AimWith32UnitPrecision:
    move.w  recScreenX(a0), d0
    move.w  recScreenY(a0), d1
    sub.w  recScreenX(a5), d0
    sub.w  recScreenY(a5), d1
    jsr  Angle_FromDeltaXY.l
    jsr  Angle_QuantizeD2To32.l
    asr.w  #0x2, d0
    move.w  d0, d5
    jsr  Angle_QuantizeReducedD2To64.l
    asr.w  #0x4, d0
    bsr.w  TargetingLaunchSupport_SelectDirectionPose
/*
 * Preselected entry: D5=motion index, D6=folded pose byte offset, D7=selector,
 * A2=muzzle pairs. Find a D400 slot without changing owner pose. D0 preserved
 * across search; success has the shared partial-write placement contract.
 * @input A5.l owner with current XY and H/V flip attributes
 * @input A2.l eight signed X/Y byte pairs
 * @input D5.w motion index for the child angle
 * @input D6.w folded pose byte offset 0..28 in steps of 4
 * @input D7.w final child selector; bit 0 is not consumed here
 * @output A0.l child on success; final D400 candidate on failure
 * @trash D1 D3 D6 A0
 * @effect success writes D400 child type/angle/integer XY; owner is not written
 * @note D0 preserved; CCR may change XNZVC, not success; no queue/hardware; balanced stack
 */
TargetingLaunchSupport_AllocateAndPlaceAtMuzzle:
    movem.l  d0, -(a7)
    jsr  FindFreeRecord_D400.l
    movem.l  (a7)+, d0
    beq.w  TargetingLaunchSupport_PlaceAllocatedRecordAtMuzzle
    rts
/*
 * FaceTarget + D400 search; same partial placement contract at default precision.
 * @input A5.l owner
 * @input A0.l readable target record
 * @input A1.l eight compatible mapping pointers
 * @input A2.l eight signed X/Y byte pairs
 * @input D7.w child selector with optional bit 0 retained-H-flip request
 * @output A0.l child on success; final D400 candidate on failure
 * @trash D0 D1 D2 D3 D5 D6 D7 A0
 * @effect updates owner pose; success partially constructs one D400 child
 * @note CCR may change XNZVC, not success; no queue/hardware; balanced stack
 */
TargetingLaunchSupport_AimAndPlaceDefaultPrecision:
    bsr.w  TargetingLaunchSupport_FaceTarget
    movem.l  d0, -(a7)
    jsr  FindFreeRecord_D400.l
    movem.l  (a7)+, d0
    beq.w  TargetingLaunchSupport_PlaceAllocatedRecordAtMuzzle
    rts

/*
 * FaceTarget contract, then fold D6 vertically when owner V flip is set and
 * reinstall the mapping. V flip itself stays set; no alternate sheet flag.
 * @input A5.l owner with integer XY and tile H/V attributes
 * @input A0.l readable target record
 * @input A1.l eight compatible mapping pointers
 * @input D7.w bit 0 requests retained H flip
 * @output D5.w unfurled motion index for subsequent preselected placement
 * @output D6.w H/V-folded pose byte offset
 * @trash D0 D1 D2 D5 D6 D7 A0
 * @effect writes owner pose/H flip only; no queue or hardware output
 * @note CCR may change XNZVC; balanced stack
 */
TargetingLaunchSupport_FaceTargetWithVerticalFold:
    bsr.w  TargetingLaunchSupport_FaceTarget
    btst  #VDP_TileVFlipHighByteBit, recTileAttributes(a5)
    beq.opt  TargetingLaunchSupport_FaceTargetWithVerticalFold_KeepSelectedPose
    btst  #0x2, d6
    bne.opt  TargetingLaunchSupport_FaceTargetWithVerticalFold_InstallDiagonalPose
    btst  #0x3, d6
    beq.opt  TargetingLaunchSupport_FaceTargetWithVerticalFold_InstallCardinalPose
    eori.w  #0x10, d6
TargetingLaunchSupport_FaceTargetWithVerticalFold_InstallCardinalPose:
    move.l  (a1, d6.w), recMappingFrame(a5)
    rts
TargetingLaunchSupport_FaceTargetWithVerticalFold_InstallDiagonalPose:
    eori.w  #0x18, d6
    move.l  (a1, d6.w), recMappingFrame(a5)
TargetingLaunchSupport_FaceTargetWithVerticalFold_KeepSelectedPose:
    rts

/*
 * A0=target, D7.w=child selector. X velocity = trunc((wrapped X delta >> 8)
 * /85)<<8; target velocity is not read. DIVS quotient must fit a signed word;
 * there is no overflow guard. CE00 failure writes neither child nor sound.
 * Success queues sound D4, writes child type/integer XY and full velocities,
 * retaining coordinate fractions, then faces owner along the shot. Y=-5, or
 * -2.5 with doubled X for the enabled nonzero-difficulty variant below.
 * Scratch D0/D1/D2/A0; other GP preserved. CCR is not a success predicate.
 * @input A5.l thrower with full X, integer Y, selector and +56 variant flags
 * @input A0.l readable target full X; target motion is unused
 * @input D7.w child selector, unchanged by this entry
 * @output A0.l child on success; D400 endpoint on failure
 * @trash D0 D1 D2 A0
 * @effect success writes CE00 child type/integer XY/full velocities, owner H flip and sound queue
 * @note CCR may change XNZVC, not success; balanced stack; no direct hardware output
 */
TargetingLaunchSupport_LobProjectile:
    moveq  #85, d2 /* frames of flight */
    move.l  recScreenX(a0), d1
    sub.l  recScreenX(a5), d1
    asr.l  #0x8, d1
    bne.opt  TargetingLaunchSupport_LobProjectile_DivideDistanceByFlightTime
    moveq  #0, d1
    bra.opt  TargetingLaunchSupport_LobProjectile_AllocateRecord
TargetingLaunchSupport_LobProjectile_DivideDistanceByFlightTime:
    divs.w  d2, d1
    ext.l  d1
    asl.l  #0x8, d1
TargetingLaunchSupport_LobProjectile_AllocateRecord:
    jsr  FindFreeRecord_CE00.l
    bne.opt  TargetingLaunchSupport_LobProjectile_Return
    move.b  #0xD4, d0
    jsr  SoundCommandQueue_Enqueue.l
    move.w  d7, recType(a0)
    move.w  recScreenX(a5), recScreenX(a0)
    move.w  recScreenY(a5), recScreenY(a0)
    move.l  #-0x50000, recMotionY(a0)
/*
 * MeleeGrabEnemyVariant with record bit $56.3 set throws flatter and twice as fast, but only when the
 * difficulty word is non-zero.
 */
    cmpi.w  #ObjectSelector_MeleeGrabEnemyVariant, recType(a5)
    bne.opt  TargetingLaunchSupport_LobProjectile_StoreHorizontalVelocity
    btst  #LobVariant_FlatFastBit, TargetingLaunchSupport_LobVariantFlags(a5)
    beq.opt  TargetingLaunchSupport_LobProjectile_StoreHorizontalVelocity
    tst.w  DifficultySetting.w
    beq.opt  TargetingLaunchSupport_LobProjectile_StoreHorizontalVelocity
    move.l  #-0x28000, recMotionY(a0)
    asl.l  #0x1, d1
TargetingLaunchSupport_LobProjectile_StoreHorizontalVelocity:
    move.l  d1, recMotionX(a0)
    bpl.opt  TargetingLaunchSupport_LobProjectile_ClearOwnerMirror
    bset  #VDP_TileHFlipHighByteBit, recTileAttributes(a5) /* throwing left: mirror the thrower */
    rts
TargetingLaunchSupport_LobProjectile_ClearOwnerMirror:
    bclr  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
TargetingLaunchSupport_LobProjectile_Return:
    rts

/*
 * D0.w=old +40. Nonzero: sign-extend RAM link into A0 and clear +40; zero:
 * retain A0. No validity/type check and no change to partner +42. D0 upper
 * word and other GP preserved. Z=1/N=V=C=0 on BOTH paths; X retained.
 * @input A5.l owner with consumable +40 RAM link
 * @output D0.w old link; D0 upper word retained
 * @output A0.l sign-extended old link if nonzero, otherwise unchanged
 * @trash D0 A0
 * @effect clears nonzero +40 only; no queue/hardware output; balanced stack
 * @note X retained; Z=1 and NVC=0 regardless of whether a link was consumed
 */
TargetingLaunchSupport_ConsumePendingTarget:
    move.w  LandingTransition_PendingTargetRecord(a5), d0
    beq.opt  TargetingLaunchSupport_ConsumePendingTarget_None
    movea.w  d0, a0
    move.w  #0x0, LandingTransition_PendingTargetRecord(a5)
TargetingLaunchSupport_ConsumePendingTarget_None:
    rts

/*
 * A5=live thrown record, +42=valid sign-extended partner, +04=phase 0 or 4.
 * Dispatch is unchecked. Initialize may allocate D400; motion probes the map
 * and converts in place on contact. Scratch D0/D1/D2/A0/A1 through services;
 * CCR/X not a public result. No position integration or partner unlink here.
 * @input A5.l thrown record with phase 0/4 and valid retained +42 partner
 * @trash D0 D1 D2 A0 A1
 * @effect changes owner motion/mapping/collision or selector; optional D400 type/integer XY birth
 * @note CCR may change XNZVC; balanced stack; no queue/hardware output
 */
AirborneLaunch_Dispatch:
    movea.w  TargetingLaunchSupport_LifecyclePhase(a5), a0
    movea.l  AirborneLaunch_PhaseTable(pc, a0.w), a0
    jmp  (a0)

/*
 * Indexed by LaunchPhase_* byte offsets.
 */

AirborneLaunch_PhaseTable:
    .4byte  AirborneLaunch_Initialize /* LaunchPhase_Initialize */
    .4byte  AirborneLaunch_AdvanceAndLand /* LaunchPhase_Motion */

/*
 * Optional CardinalChildBurstEmitter allocation does not gate the launch.
 * Partner +06 sign chooses integer X acceleration +/-4; a wrong-sign result
 * is replaced by +/-1. Otherwise the fractional word survives (no speed cap).
 */
AirborneLaunch_Initialize:
    jsr  FindFreeRecord_D400.l
    bne.opt  AirborneLaunch_AfterProjectileAllocation
    move.w  #ObjectSelector_CardinalChildBurstEmitter, recType(a0)
    move.w  recScreenX(a5), recScreenX(a0)
    move.w  recScreenY(a5), recScreenY(a0)
AirborneLaunch_AfterProjectileAllocation:
    movea.w  AirborneLaunch_PartnerRecord(a5), a0
    move.w  AirborneLaunch_PartnerFacing(a0), d0
    bmi.opt  AirborneLaunch_AccelerateLeft
    addi.w  #0x4, recMotionX(a5)
    bpl.opt  AirborneLaunch_SelectPoseAfterRightAcceleration
    move.l  #0x10000, recMotionX(a5)
AirborneLaunch_SelectPoseAfterRightAcceleration:
    btst  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    bne.opt  AirborneLaunch_InstallThrowPoseMirrored
    bra.opt  AirborneLaunch_InstallThrowPose
AirborneLaunch_AccelerateLeft:
    subi.w  #0x4, recMotionX(a5)
    bmi.opt  AirborneLaunch_SelectPoseAfterLeftAcceleration
    move.l  #-0x10000, recMotionX(a5)
AirborneLaunch_SelectPoseAfterLeftAcceleration:
    btst  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    beq.opt  AirborneLaunch_InstallThrowPoseMirrored
AirborneLaunch_InstallThrowPose:
    move.l  #AirborneLaunch_ThrowPose, recMappingFrame(a5)
    bra.opt  AirborneLaunch_ConfigureAirborneThrowMotion
AirborneLaunch_InstallThrowPoseMirrored:
    move.l  #AirborneLaunch_ThrowPoseMirrored, recMappingFrame(a5)
AirborneLaunch_ConfigureAirborneThrowMotion:
    move.w  #0x1, recDamage(a5)
    move.w  #RecControl_RenderMovingTimedPackedCameraCulled, recRenderState(a5)
    move.l  #-0x48000, recMotionY(a5)

/*
 * Shared tail: advance the lifecycle phase and install the collision boxes for
 * the airborne frames. LandingWalker branches here with damage/timer prepared;
 * that entry retains its mapping and velocities.
 */
AirborneLaunch_EnterMotionPhase:
    addq.w  #TargetingLaunchSupport_PhaseStride, TargetingLaunchSupport_LifecyclePhase(a5)
    move.w  #0x0, recWordMappingTimer(a5)
/*
 * Fixed player partners: secondary bounds, membership $40, policy $20;
 * primary bounds retained. Other partners: both bounds, membership $02,
 * policy retained. Neither path clears the partner link.
 */
    move.w  AirborneLaunch_PartnerRecord(a5), d0
    cmpi.w  #Player1Record, d0
    beq.opt  AirborneLaunch_InstallPlayerCollision
    cmpi.w  #Player2Record, d0
    beq.opt  AirborneLaunch_InstallPlayerCollision
    move.l  #RecBounds(-8, 8, -8, 8), recSecondaryBoundsLocalTop(a5)
    move.l  #RecBounds(-8, 8, -8, 8), recPrimaryBoundsLocalTop(a5)
    move.b  #(1<<CollisionList6Bit), recCollisionMembership(a5)
    rts
AirborneLaunch_InstallPlayerCollision:
    move.l  #RecBounds(-8, 8, -8, 8), recSecondaryBoundsLocalTop(a5)
    move.b  #(1<<CollisionList1Bit), recCollisionMembership(a5)
    move.b  #CollisionPolicy_AttackTagMask, recCollisionPolicy(a5)
    rts

/*
 * Boundary reversal is one's complement, not negation: it differs by one
 * fractional unit. Gravity increments only below the threshold and can
 * overshoot it; it is not a clamp. Floor probe runs even during ascent.
 */
AirborneLaunch_AdvanceAndLand:
    btst  #0x7, recMotionX(a5)
    beq.opt  AirborneLaunch_CheckRightBoundary
    cmpi.w  #0x88, recScreenX(a5)
    bpl.opt  AirborneLaunch_CheckRightBoundary
    eori.l  #0xFFFFFFFF, recMotionX(a5)
    bra.opt  AirborneLaunch_ApplyGravity
AirborneLaunch_CheckRightBoundary:
    btst  #0x7, recMotionX(a5)
    bne.opt  AirborneLaunch_ApplyGravity
    cmpi.w  #0x1B8, recScreenX(a5)
    bmi.opt  AirborneLaunch_ApplyGravity
    eori.l  #0xFFFFFFFF, recMotionX(a5)
AirborneLaunch_ApplyGravity:
    move.l  recMotionY(a5), d0
    cmpi.l  #LaunchGravityThreshold, d0
    bpl.opt  AirborneLaunch_ProbeFloor
    addi.l  #LaunchGravity, d0
    move.l  d0, recMotionY(a5)
AirborneLaunch_ProbeFloor:
    move.w  recScreenX(a5), d0
    move.w  recScreenY(a5), d1
    addi.w  #0xC, d1 /* probe below the feet */
    jsr  MapCollision_QueryPoint.l
    beq.opt  AirborneLaunch_NoFloorCollision
    move.l  #0x0, recMotionX(a5)
    move.l  #0x0, recMotionY(a5)
    jmp  LandingTransition_SelectNextBehaviour(pc)
/*
 * Unreachable from the JMP above; retained conversion bytes have no rooted
 * entry. Their historical purpose is unconfirmed.
 */
    nop
    move.w  #ObjectSelector_SevenChildBurstSetup, recType(a5)
    move.w  #0x0, TargetingLaunchSupport_LifecyclePhase(a5)
    move.w  #RecControl_Hidden, recRenderState(a5)
    move.b  #CollisionMembership_None, recCollisionMembership(a5)
    move.b  #CollisionPolicy_None, recCollisionPolicy(a5)
AirborneLaunch_NoFloorCollision:
    rts

/*
 * Unrooted helper: +5C=(PRNG high byte + scene high byte - game-state high
 * byte) & rank mask low byte. RunningRank is an unchecked even offset 0..14.
 * Does not advance PRNG. Scratch D0.w/D1.b/A0; no other RAM writes.
 */
LandingTransition_SeedRandomByte:
    movea.l  #LandingTransition_RankRandomMasks, a0
    move.w  RunningRank.w, d0
    move.w  (a0, d0.w), d0
    move.b  RandomState.w, d1
    add.b  SceneFrameCounter.w, d1
    sub.b  GameStateFrameCounter.w, d1
    and.b  d0, d1
    move.b  d1, LandingTransition_RandomByte(a5)
    rts

/*
 * Unrooted helper: consume +40, then policy bit 4 alone decides whether to
 * restart AirborneLaunch. Consumed target is NOT assigned to partner +42.
 */
LandingTransition_HandleInterrupted:
    jsr  TargetingLaunchSupport_ConsumePendingTarget(pc)
    btst  #CollisionPolicy_ReceivedAttackTagBit, recCollisionPolicy(a5)
    beq.opt  LandingTransition_SelectNextBehaviour
    move.w  #0x0, TargetingLaunchSupport_LifecyclePhase(a5)
    move.w  #0x0, 0x58(a5) /* previous owner's scratch/link word */
    move.w  #ObjectSelector_AirborneLaunch, recType(a5)
    jmp  AirborneLaunch_Dispatch(pc)

/*
 * A5=record converted in place. Clear +58/+04/render/membership; retain
 * collision policy, links and unmentioned fields. Residual Y motion selects
 * BouncingChildBurstEmitter directly. Otherwise use the UPPER PRNG word
 * without advancing it: optional -3.5 Y, then default burst/recovery hop or
 * table offsets 2/4/6 (offset 0 is not reached here). Positive table path
 * clears X only when PRNG word & $7000 is zero. Scratch D0/D1/A1; A0 retained.
 * CCR/X path-dependent, not a conversion result. No queue/hardware writes.
 * @input A5.l record with motion and retained fields for the next emitter
 * @trash D0 D1 A1
 * @effect clears phase/render/membership/+58, selects emitter and may change motion
 * @note CCR may change XNZVC; balanced stack; no queue/hardware output
 */
LandingTransition_SelectNextBehaviour:
    moveq  #0, d0
    move.w  d0, 0x58(a5) /* previous owner's scratch/link word */
    move.w  d0, TargetingLaunchSupport_LifecyclePhase(a5)
    move.w  d0, recRenderState(a5)
    move.b  d0, recCollisionMembership(a5)
    move.l  recMotionY(a5), d0
    beq.opt  LandingTransition_SelectRandomOutcome
    move.w  #ObjectSelector_BouncingChildBurstEmitter, recType(a5)
    rts
LandingTransition_SelectRandomOutcome:
    move.w  RandomState.w, d0
    move.w  d0, d1
    andi.w  #0xF00, d0
    bne.opt  LandingTransition_SelectOutcomeByRandomWord
    move.l  #-0x38000, recMotionY(a5)
LandingTransition_SelectOutcomeByRandomWord:
    andi.w  #0x1E, d1
    subi.w  #0x18, d1
    beq.opt  LandingTransition_StartRecoveryHop
    bmi.opt  LandingTransition_AssignDefaultScriptedBurstEmitter
    move.w  RandomState.w, d0
    andi.w  #0x7000, d0
    bne.opt  LandingTransition_AssignRandomWordSelectedEmitter
    move.l  #0x0, recMotionX(a5) /* upper PRNG word & $7000 == 0 */
LandingTransition_AssignRandomWordSelectedEmitter:
    movea.l  #LandingTransition_RandomWordSelectedEmitterTable, a1
    move.w  (a1, d1.w), recType(a5)
    rts
LandingTransition_AssignDefaultScriptedBurstEmitter:
    move.w  #ObjectSelector_ScriptedRandomBurstEmitter, recType(a5)
    rts
LandingTransition_StartRecoveryHop:
/*
 * Scene word &7: values 0..2 become 5, then one's complement gives -6;
 * values 3..7 give -4..-8. Only velocity's integer word is overwritten.
 */
    move.w  SceneFrameCounter.w, d0
    andi.w  #0x7, d0
    cmpi.w  #0x3, d0
    bpl.opt  LandingTransition_SetRecoveryHopVelocity
    move.w  #0x5, d0
LandingTransition_SetRecoveryHopVelocity:
    eori.w  #0xFFFF, d0
    move.w  d0, recMotionY(a5)
    move.w  #ObjectSelector_BouncingChildBurstEmitter, recType(a5)
    rts

/*
 * Indexed by (upper PRNG word & $1E)-$18. Only offsets 2/4/6 reach this
 * table; offset 0 goes to the recovery-hop branch instead.
 */

LandingTransition_RandomWordSelectedEmitterTable:
    .2byte  ObjectSelector_BouncingChildBurstEmitter, ObjectSelector_OrbitingChildEmitter
    .2byte  ObjectSelector_RadialBurstEmitter, ObjectSelector_RadialBurstEmitter

/*
 * A5=live record. Consume +40, clear +58/+04, install LandingWalker and enter
 * dispatch immediately. Partner +42 and motion survive. Same scratch/side
 * effects as dispatcher; no success CCR.
 * @input A5.l record with collision status/policy and retained +42 partner
 * @trash D0 D1 D2 A0 A1
 * @effect consumes +40 and enters walker phase 0, or immediately converts on status bit 6
 * @note CCR may change XNZVC; balanced stack; no queue/hardware output
 */
LandingWalker_Start:
    move.w  #0x0, 0x58(a5) /* previous owner's scratch/link word */
    bsr.w  TargetingLaunchSupport_ConsumePendingTarget
    move.w  #0x0, TargetingLaunchSupport_LifecyclePhase(a5)
    move.w  #ObjectSelector_LandingWalker, recType(a5)
    jmp  LandingWalker_Dispatch(pc)
/*
 * Unreachable tail of the JMP above.
 */
    nop
    rts

/*
 * Convert to paired radial defeat burst (angle $68, last child 7, step $10).
 * Clear +58/+04/render only; membership, policy, links and motion survive.
 */
LandingWalker_Reset:
    moveq  #0, d0
    move.w  d0, 0x58(a5) /* previous owner's scratch/link word */
    move.w  d0, TargetingLaunchSupport_LifecyclePhase(a5)
    move.w  d0, recRenderState(a5)
    move.w  #ObjectSelector_PairedRadialEmitter, recType(a5)
    move.w  #0x68, PairedRadialEmitter_AnglePhase(a5)
    move.w  #0x7, PairedRadialEmitter_LastChildIndex(a5)
    move.w  #0x10, PairedRadialEmitter_AngleStep(a5)
    rts

/*
 * A5=live walker, +04=WalkerPhase_* (unchecked), +42=valid partner when Wait
 * enters motion. Status bit 6 converts to paired radial burst, starting an
 * eight-tick X shake only if none is active. Otherwise six phases change
 * mapping, motion, damage and collision records; map contacts tail to the
 * landing router. Scratch D0/D1/D2/A0/A1; CCR/X not a public result.
 * @input A5.l live walker with valid phase and retained partner on motion entry
 * @trash D0 D1 D2 A0 A1
 * @effect writes owner fields; status-bit-6 conversion may start ScreenShakeXCountdown
 * @note CCR may change XNZVC; balanced stack; no queue/hardware output
 */
LandingWalker_Dispatch:
    btst  #CollisionStatus_Damage1TargetBit, recCollisionStatus(a5)
    beq.opt  LandingWalker_DispatchPhase
    cmpi.w  #0x0, ScreenShakeXCountdown.w
    bne.opt  LandingWalker_Reset
    move.w  #0x8, ScreenShakeXCountdown.w
    bra.opt  LandingWalker_Reset
LandingWalker_DispatchPhase:
    movea.w  TargetingLaunchSupport_LifecyclePhase(a5), a0
    movea.l  LandingWalker_PhaseTable(pc, a0.w), a0
    jmp  (a0)

/*
 * Indexed by WalkerPhase_* byte offsets.
 */

LandingWalker_PhaseTable:
    .4byte  LandingWalker_Stand /* WalkerPhase_Stand */
    .4byte  LandingWalker_WaitForHoldRelease /* WalkerPhase_Wait */
    .4byte  LandingWalker_PrepareRise /* WalkerPhase_PrepareRise */
    .4byte  LandingWalker_Rise /* WalkerPhase_Rise */
    .4byte  LandingWalker_Fall /* WalkerPhase_Fall */
    .4byte  LandingWalker_Bounce /* WalkerPhase_Bounce */

/*
 * Install the standing animation and advance.
 */
LandingWalker_Stand:
    addq.w  #TargetingLaunchSupport_PhaseStride, TargetingLaunchSupport_LifecyclePhase(a5)
    move.w  #0x0, recWordMappingTimer(a5)
    move.l  #LandingWalker_StandingMappingAnimation, recMappingFrame(a5)
    move.w  #RecControl_RenderMovingTimedPackedCameraCulled, recRenderState(a5)
    move.b  #CollisionMembership_None, recCollisionMembership(a5)
    rts

/*
 * Consume policy bit 1 as a one-call hold: if previously set, return.
 * Otherwise bit 4 enters motion with damage 40 and timer 12; current velocity
 * is retained, unlike AirborneLaunch initialization. Without bit 4, retype.
 */
LandingWalker_WaitForHoldRelease:
    bclr  #CollisionPolicy_HeldBit, recCollisionPolicy(a5)
    bne.opt  LandingWalker_HoldConsumed
    btst  #CollisionPolicy_ReceivedAttackTagBit, recCollisionPolicy(a5)
    beq.opt  LandingWalker_ChooseLanding
    move.w  #0x28, recDamage(a5)
    move.w  #0xC, LandingWalker_PreRiseTimer(a5)
    bra.w  AirborneLaunch_EnterMotionPhase
LandingWalker_ChooseLanding:
    jmp  LandingTransition_SelectNextBehaviour(pc)
LandingWalker_HoldConsumed:
    rts

/*
 * Decrement timer but run Rise gravity/probe on EVERY call. Timer underflow
 * additionally advances phase and installs Rise mapping; an apex on the same
 * call can advance again. This is not a motion-free waiting state.
 */
LandingWalker_PrepareRise:
    subq.w  #0x1, LandingWalker_PreRiseTimer(a5)
    bpl.opt  LandingWalker_Rise
    addq.w  #TargetingLaunchSupport_PhaseStride, TargetingLaunchSupport_LifecyclePhase(a5)
    move.l  #LandingWalker_RiseMappingAnimation, recMappingFrame(a5)
    move.w  #0x0, recWordMappingTimer(a5)

/*
 * Rise: gravity turns $1C positive at the apex, which switches to the $0DFFEE animation and
 * advances.  Probing eight pixels above the origin and finding a ceiling with collision bit 3
 * drops straight into the stop-and-land code at $02AD00.
 */
LandingWalker_Rise:
    addi.l  #LaunchGravity, recMotionY(a5)
    bmi.opt  LandingWalker_Rise_ProbeCeiling
    addq.w  #TargetingLaunchSupport_PhaseStride, TargetingLaunchSupport_LifecyclePhase(a5)
    move.w  #0x0, recWordMappingTimer(a5)
    move.l  #LandingWalker_ApexMappingAnimation, recMappingFrame(a5)
LandingWalker_Rise_ProbeCeiling:
    move.w  recScreenX(a5), d0
    move.w  recScreenY(a5), d1
    subq.w  #0x8, d1
    jsr  MapCollision_QueryPoint.l
    beq.opt  LandingWalker_Rise_NoCeilingCollision
    btst  #0x3, d2
    bne.opt  LandingWalker_StopAtCeiling
LandingWalker_Rise_NoCeilingCollision:
    rts

/*
 * Fall until the floor probe hits, then halve the horizontal speed, bounce upward, restore the
 * standing animation and advance.
 */
LandingWalker_Fall:
    move.l  recMotionY(a5), d0
    cmpi.l  #LaunchGravityThreshold, d0
    bpl.opt  LandingWalker_Fall_ProbeFloor
    addi.l  #LaunchGravity, d0
    move.l  d0, recMotionY(a5)
LandingWalker_Fall_ProbeFloor:
    move.w  recScreenX(a5), d0
    move.w  recScreenY(a5), d1
    addi.w  #0xC, d1
    jsr  MapCollision_QueryPoint.l
    beq.opt  LandingWalker_Fall_NoFloorCollision
    addq.w  #TargetingLaunchSupport_PhaseStride, TargetingLaunchSupport_LifecyclePhase(a5)
    move.w  #0x0, recDamage(a5)
    move.l  recMotionX(a5), d0
    asr.l  #0x1, d0
    move.l  d0, recMotionX(a5)
    move.l  #-0x30000, recMotionY(a5)
    move.w  #0x0, recWordMappingTimer(a5)
    move.l  #LandingWalker_StandingMappingAnimation, recMappingFrame(a5)
LandingWalker_Fall_NoFloorCollision:
    rts

/*
 * The bounce: once gravity turns $1C positive again, stop dead and choose a landing behaviour.
 */
LandingWalker_Bounce:
    addi.l  #LaunchGravity, recMotionY(a5)
    bmi.opt  LandingWalker_Bounce_Continue
LandingWalker_StopAtCeiling:
    move.l  #0x0, recMotionX(a5)
    move.l  #0x0, recMotionY(a5)
    jmp  LandingTransition_SelectNextBehaviour(pc)
LandingWalker_Bounce_Continue:
    rts

/*
 * The six blocks below are the (a1, a2) argument pairs the launch profiles load before jumping into
 * TargetingLaunchSupport_FaceTarget or TargetingLaunchSupport_AimAndPlaceAtMuzzle.  A block is eight
 * packed animation pointers - the eight clockwise directions - optionally followed by a second eight
 * cached-mapping pointers for MeleeGrabEnemyVariant (Leader), and then eight muzzle offsets with
 * X in the high byte and Y in the low byte of each word.
 *
 * Slots are clockwise: right, down-right, down, down-left, left, up-left, up,
 * up-right. H-flip folding chooses the effective slot. A second bank is a
 * distinct cached-mapping resource route, not a new flag in the tile word.
 */

/*
 * Standard packed bank; variant caller selects the cached bank below.
 */

TargetingLaunchSupport_StandardDirectionPoses:
    .4byte  PackedSpriteFrame_TargetingLaunchSupport_03, PackedSpriteFrame_TargetingLaunchSupport_04, PackedSpriteFrame_TargetingLaunchSupport_05, PackedSpriteFrame_TargetingLaunchSupport_01
    .4byte  PackedSpriteFrame_TargetingLaunchSupport_01, PackedSpriteFrame_TargetingLaunchSupport_01, PackedSpriteFrame_TargetingLaunchSupport_01, PackedSpriteFrame_TargetingLaunchSupport_02
TargetingLaunchSupport_StandardCachedDirectionPoses:
    .4byte  SpriteMappingFrame_TargetingLaunchSupport_03, SpriteMappingFrame_TargetingLaunchSupport_04, SpriteMappingFrame_TargetingLaunchSupport_05, SpriteMappingFrame_TargetingLaunchSupport_01
    .4byte  SpriteMappingFrame_TargetingLaunchSupport_01, SpriteMappingFrame_TargetingLaunchSupport_01, SpriteMappingFrame_TargetingLaunchSupport_01, SpriteMappingFrame_TargetingLaunchSupport_02

/*
 * Standard Soldier/boarding/formation profile; variants use cached poses.
 */

TargetingLaunchSupport_StandardMuzzleOffsets:
    .byte   26, -4   /* right: signed X, Y */
    .byte   16,  4   /* down-right */
    .byte    0,  8   /* down */
    .byte  -18,  6   /* down-left */
    .byte  -24, -4   /* left */
    .byte  -16,-20   /* up-left */
    .byte    0,-24   /* up */
    .byte   16,-19   /* up-right */

/*
 * Alternate packed bank; variant caller selects the cached bank below.
 */

TargetingLaunchSupport_AlternateDirectionPoses:
    .4byte  PackedSpriteFrame_TargetingLaunchSupport_08, PackedSpriteFrame_TargetingLaunchSupport_09, PackedSpriteFrame_TargetingLaunchSupport_10, PackedSpriteFrame_TargetingLaunchSupport_11
    .4byte  PackedSpriteFrame_TargetingLaunchSupport_12, PackedSpriteFrame_TargetingLaunchSupport_13, PackedSpriteFrame_TargetingLaunchSupport_06, PackedSpriteFrame_TargetingLaunchSupport_07
TargetingLaunchSupport_AlternateCachedDirectionPoses:
    .4byte  SpriteMappingFrame_TargetingLaunchSupport_08, SpriteMappingFrame_TargetingLaunchSupport_09, SpriteMappingFrame_TargetingLaunchSupport_10, SpriteMappingFrame_TargetingLaunchSupport_11
    .4byte  SpriteMappingFrame_TargetingLaunchSupport_12, SpriteMappingFrame_TargetingLaunchSupport_13, SpriteMappingFrame_TargetingLaunchSupport_06, SpriteMappingFrame_TargetingLaunchSupport_07

/*
 * Forced-H-flip Soldier shots and ChaseAimCarrier use this muzzle profile.
 */

TargetingLaunchSupport_AlternateMuzzleOffsets:
    .byte   22, -4   /* right: signed X, Y */
    .byte   16,  4   /* down-right */
    .byte    0,  8   /* down */
    .byte  -18,  6   /* down-left */
    .byte  -24, -4   /* left */
    .byte  -16,-20   /* up-left */
    .byte    0,-24   /* up */
    .byte   16,-19   /* up-right */

/*
 * PinkyRoader_FireFromCompanion uses this packed profile at every difficulty.
 */

TargetingLaunchSupport_PinkyPilotDirectionPoses:
    .4byte  PackedSpriteFrame_TargetingLaunchSupport_31, PackedSpriteFrame_TargetingLaunchSupport_32, PackedSpriteFrame_PinkyPilotDown, PackedSpriteFrame_TargetingLaunchSupport_33
    .4byte  PackedSpriteFrame_TargetingLaunchSupport_34, PackedSpriteFrame_TargetingLaunchSupport_35, PackedSpriteFrame_TargetingLaunchSupport_29, PackedSpriteFrame_TargetingLaunchSupport_30

/*
 * Paired with DifficultyDirectionPoses for Pinky's retained DEE0 companion.
 */

TargetingLaunchSupport_PinkyPilotMuzzleOffsets:
    .byte   26, -4   /* right: signed X, Y */
    .byte   18, 10   /* down-right */
    .byte   -2, 24   /* down */
    .byte  -18,  6   /* down-left */
    .byte  -24, -4   /* left */
    .byte  -16,-20   /* up-left */
    .byte    0,-24   /* up */
    .byte   16,-19   /* up-right */

/*
 * Mine horizontal/vertical-pass Soldiers use this packed profile. Both callers
 * pass d7 = 0x1A0 (automatic facing, bit 0 clear), so SelectDirectionPose sets
 * HFlip and folds slots 3/4/5 (down-left/left/up-left) onto slots 1/0/7; the
 * three slots reusing the Standard frame are unreachable filler (mine_targeting.c).
 */

TargetingLaunchSupport_MineSoldierDirectionPoses:
    .4byte  PackedSpriteFrame_TargetingLaunchSupport_21, PackedSpriteFrame_TargetingLaunchSupport_22, PackedSpriteFrame_TargetingLaunchSupport_23, PackedSpriteFrame_TargetingLaunchSupport_01
    .4byte  PackedSpriteFrame_TargetingLaunchSupport_01, PackedSpriteFrame_TargetingLaunchSupport_01, PackedSpriteFrame_TargetingLaunchSupport_19, PackedSpriteFrame_TargetingLaunchSupport_20

/*
 * Mixed profile, including the vertical-fold/preselected-D400 call pair.
 */

TargetingLaunchSupport_MineSoldierMuzzleOffsets:
    .byte   16, -5   /* right: signed X, Y */
    .byte   16,  4   /* down-right */
    .byte    0,  8   /* down */
    .byte  -18,  6   /* down-left */
    .byte  -24, -4   /* left */
    .byte  -16,-20   /* up-left */
    .byte    0,-24   /* up */
    .byte   16,-19   /* up-right */

/*
 * No load site is confirmed for this pair; it sits between two that are used and has the same shape.
 */

TargetingLaunchSupport_ReservedDirectionPoses:
    .4byte  PackedSpriteFrame_TargetingLaunchSupport_26, PackedSpriteFrame_TargetingLaunchSupport_27, PackedSpriteFrame_TargetingLaunchSupport_28, PackedSpriteFrame_TargetingLaunchSupport_01
    .4byte  PackedSpriteFrame_TargetingLaunchSupport_01, PackedSpriteFrame_TargetingLaunchSupport_01, PackedSpriteFrame_TargetingLaunchSupport_24, PackedSpriteFrame_TargetingLaunchSupport_25

/*
 * No confirmed load site; see the note above.
 */

TargetingLaunchSupport_ReservedMuzzleOffsets:
    .byte   16, -4   /* right: signed X, Y */
    .byte   16,  4   /* down-right */
    .byte    0,  8   /* down */
    .byte  -18,  6   /* down-left */
    .byte  -24, -4   /* left */
    .byte  -16,-20   /* up-left */
    .byte    0,-24   /* up */
    .byte   16,-19   /* up-right */

/*
 * Long-reach packed bank; variant caller selects the cached bank below.
 */

TargetingLaunchSupport_LongReachDirectionPoses:
    .4byte  PackedSpriteFrame_TargetingLaunchSupport_16, PackedSpriteFrame_TargetingLaunchSupport_17, PackedSpriteFrame_TargetingLaunchSupport_18, PackedSpriteFrame_TargetingLaunchSupport_14
    .4byte  PackedSpriteFrame_TargetingLaunchSupport_14, PackedSpriteFrame_TargetingLaunchSupport_14, PackedSpriteFrame_TargetingLaunchSupport_14, PackedSpriteFrame_TargetingLaunchSupport_15
TargetingLaunchSupport_LongReachCachedDirectionPoses:
    .4byte  SpriteMappingFrame_TargetingLaunchSupport_16, SpriteMappingFrame_TargetingLaunchSupport_17, SpriteMappingFrame_TargetingLaunchSupport_18, SpriteMappingFrame_TargetingLaunchSupport_14
    .4byte  SpriteMappingFrame_TargetingLaunchSupport_14, SpriteMappingFrame_TargetingLaunchSupport_14, SpriteMappingFrame_TargetingLaunchSupport_14, SpriteMappingFrame_TargetingLaunchSupport_15

/*
 * Soldier/variant grab-shot phases use this muzzle profile. The diagonal/down
 * offsets are lower than Standard; leftward offsets are deliberately unchanged.
 */

TargetingLaunchSupport_LongReachMuzzleOffsets:
    .byte   26,  8   /* right: signed X, Y */
    .byte   16, 16   /* down-right */
    .byte    0, 20   /* down */
    .byte  -18, 18   /* down-left */
    .byte  -24, -4   /* left */
    .byte  -16,-20   /* up-left */
    .byte    0,-12   /* up */
    .byte   16, -7   /* up-right */

/*
 * No confirmed reader or native format. Do not infer timing/difficulty rows
 * from these values; this 40-byte suffix remains raw debt.
 */

TargetingLaunchSupport_UnreferencedSuffix:
    .incbin "../../../assets/extracted/objects/targeting_launch_support_unreferenced_suffix.bin"

/*
 * Eight rank rows; only the low byte is consumed by SeedRandomByte. Effective
 * masks are $0F, $3F, then $FF for all remaining rows.
 */

LandingTransition_RankRandomMasks:
    .2byte  0x000F, 0x003F, 0x00FF, 0x03FF
    .2byte  0x0FFF, 0x3FFF, 0x7FFF, 0xFFFF
