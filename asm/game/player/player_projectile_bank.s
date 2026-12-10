/* MODULE OWNERSHIP */
/* @module player_projectile_bank $018C58 $01A64C */
/* @region m68k_code player_projectile_basic_shot_update $018C58 $018CEA */
/* @region structured_data player_projectile_basic_shot_mapping_script $018CEA $018D1E */
/* @region m68k_code player_projectile_scatter_shot_update $018D1E $01904E */
/* @region structured_data projectile_mapping_by_angle_16 $01904E $0190AE */
/* @region m68k_code projectile_retarget_to_next_listed_record $0190AE $019122 */
/* @region m68k_code projectile_aim_at_linked_record_unreferenced $019122 $019142 */
/* @region m68k_code projectile_set_velocity_from_angle $019142 $019344 */
/* @region pointer_table player_projectile_homing_chain_turn_policy_by_octant $019344 $019364 */
/* @region m68k_code player_projectile_homing_chain_turn_policy_primitives $019364 $019634 */
/* @region structured_data projectile_mapping_by_angle_32 $019634 $0196F4 */
/* @region m68k_code player_projectile_held_chain_update $0196F4 $0197DE */
/* @region pointer_table projectile_mapping_script_by_size $0197DE $0197FE */
/* @region structured_data projectile_mapping_script_small $0197FE $019852 */
/* @region m68k_code player_projectile_releasing_chain_update $019852 $019ADC */
/* @region structured_data player_projectile_fused_burst_size_by_fuse_progress $019ADC $019AEC */
/* @region m68k_code player_projectile_fused_burst_advance_sized_mapping $019AEC $019AFC */
/* @region pointer_table player_projectile_fused_burst_mapping_script_by_size $019AFC $019B08 */
/* @region m68k_code player_projectile_fused_burst_place_on_radius_from_angle $019B08 $019CAE */
/* @region structured_data player_projectile_directional_chain_angle_by_selector $019CAE $019CCE */
/* @region m68k_code projectile_advance_position_with_map_test $019CCE $019D68 */
/* @region pointer_table player_projectile_directional_chain_mapping_script_by_size $019D68 $019D88 */
/* @region m68k_code projectile_select_owner_record $019D88 $019EA2 */
/* @region structured_data projectile_damage_by_setting_basic_scatter_burst $019EA2 $019EAA */
/* @region m68k_code projectile_damage_from_setting_continuous_homing $019EAA $019EB6 */
/* @region structured_data projectile_damage_by_setting_continuous_homing $019EB6 $019EBE */
/* @region m68k_code projectile_damage_from_setting_budgeted_homing $019EBE $019ECA */
/* @region structured_data projectile_damage_by_setting_budgeted_homing $019ECA $019ED2 */
/* @region m68k_code projectile_damage_from_setting_reaching_pair $019ED2 $019EDE */
/* @region structured_data projectile_damage_by_setting_reaching_pair $019EDE $019EE6 */
/* @region m68k_code projectile_damage_from_setting_homing_chain $019EE6 $019EF2 */
/* @region structured_data projectile_damage_by_setting_homing_chain $019EF2 $019EFA */
/* @region m68k_code projectile_damage_from_setting_reaching_family $019EFA $019F06 */
/* @region structured_data projectile_damage_by_setting_reaching_family $019F06 $019F0E */
/* @region m68k_code player_projectile_held_chain_bounds_and_damage_by_size $019F0E $019F2C */
/* @region structured_data player_projectile_held_chain_bounds_by_size $019F2C $019F4C */
/* @region structured_data player_projectile_held_chain_damage_by_size_and_setting $019F4C $019F8C */
/* @region m68k_code player_projectile_releasing_chain_bounds_and_damage_by_size $019F8C $019FAA */
/* @region structured_data player_projectile_releasing_chain_bounds_by_size $019FAA $019FCA */
/* @region structured_data player_projectile_releasing_chain_damage_by_size_and_setting $019FCA $01A00A */
/* @region m68k_code player_projectile_fused_burst_bounds_and_damage_by_size $01A00A $01A028 */
/* @region structured_data player_projectile_fused_burst_bounds_by_size $01A028 $01A034 */
/* @region structured_data player_projectile_fused_burst_damage_by_size_and_setting $01A034 $01A054 */
/* @region m68k_code player_projectile_directional_chain_bounds_and_damage_by_size $01A054 $01A078 */
/* @region structured_data player_projectile_directional_chain_bounds_by_size $01A078 $01A098 */
/* @region structured_data player_projectile_directional_chain_damage_by_size_and_setting $01A098 $01A0D8 */
/* @region m68k_code projectile_convert_to_impact_mark $01A0D8 $01A18A */
/* @region structured_data projectile_unreferenced_mapping_script $01A18A $01A1B4 */
/* @region structured_data projectile_impact_mark_alternate_mapping_script $01A1B4 $01A1CC */
/* @region structured_data projectile_impact_mark_mapping_script $01A1CC $01A1EA */
/* @region m68k_code projectile_spawn_contact_mark $01A1EA $01A284 */
/* @region structured_data projectile_contact_mark_foreground_mapping_script $01A284 $01A2A2 */
/* @region m68k_code falling_debris_update $01A2A2 $01A2C4 */
/* @region pointer_table falling_debris_dispatch_table $01A2C4 $01A2D0 */
/* @region m68k_code falling_debris_default_lifecycle $01A2D0 $01A410 */
/* @region pointer_table falling_debris_stage04_dispatch_table $01A410 $01A41C */
/* @region m68k_code falling_debris_stage04_lifecycle $01A41C $01A562 */
/* @region pointer_table falling_debris_spaceflight_dispatch_table $01A562 $01A56A */
/* @region m68k_code falling_debris_spaceflight_lifecycle $01A56A $01A610 */
/* @region pointer_table falling_debris_mapping_frame_by_selector $01A610 $01A628 */
/* @region structured_data falling_debris_mapping_frames $01A628 $01A64C */
/* @external Angle_FromDeltaXY $003202 */
/* @external CosineTable $0297FC */
/* @external MapCollision_QueryClass $00BB74 */
/* @external MapCollision_QueryPreserve_Keep20Plus $00BA4C */
/* @external MapCollision_ResolveSurfaceOffset $00BC2E */
/* @external PlayfieldBoundary_QueryVerticalPriority $00C31C */
/* @external Random_Next $003630 */
/* @external SpriteMapping_AdvanceReplaceTile $0021E8 */
/* END MODULE OWNERSHIP */
/*
 * Player weapon projectiles, impact marks, weapon/health pickups and drops.
 * player_weapon_system constructs the fourteen single/combined weapon types;
 * the registry dispatches them here. Behavioral handler names stay stable for
 * shared callers; each entry names its weapon producer below.
 *
 * Handlers take A5 as a valid $60-byte record, retain A5/A6, may clobber
 * D0-D7/A0-A4 and CCR/X, and write records/owner path RAM plus scatter RandomState. There are no
 * direct VDP, DMA or sound writes. The frame motion/collision passes precede
 * this update; the scheduler clears contacts afterwards and clears retired
 * records. Phase, size, difficulty and short-pointer domains are unchecked.
 *
 * Appearance rows are native size.b, delay.b, X.b, Y.b, attributes.w. Negative
 * first longwords link to a signed word offset; $FFFF0000 loops to row zero.
 * Delay $FF holds; zero reloads the current row. Angle/debris tables copy rows
 * directly, so their delay bytes are not timers. Single-sprite output uses the
 * stage command-loaded tiles, not cached tile DMA.
 * The unrooted snap helper/script retain bounded structural identities.
 */

    .section .rom.player_projectile_bank,"ax",@progbits

    .global Projectile_SpawnForegroundContactMarkAtD0D1
    .global Projectile_FindFreeRecordBelowOwnerPool
    .global PlayerProjectile_BasicShot_Update
    .global PlayerProjectile_ScatterShot_Update
    .global PlayerProjectile_HomingUntilAligned_Update
    .global PlayerProjectile_ContinuousHoming_Update
    .global PlayerProjectile_BudgetedHoming_Update
    .global PlayerProjectile_ReachingShot_Update
    .global PlayerProjectile_HomingChain_Update
    .global PlayerProjectile_ReachingPair_Update
    .global PlayerProjectile_ReachingShotVariant_Update
    .global PlayerProjectile_FreeFlyingDirectionalShot_Update
    .global PlayerProjectile_HeldChain_Update
    .global PlayerProjectile_ReleasingChain_Update
    .global PlayerProjectile_FusedBurst_Update
    .global PlayerProjectile_DirectionalChain_Update
    .global Projectile_ImpactMark_Update
    .global Projectile_ImpactMarkSharedScript_Update
    .global Projectile_ImpactMarkAlternateScript_Update
    .global Projectile_ContactMarkForeground_Update
    .global PickupAndDebris_Update

    .extern Angle_FromDeltaXY
    .extern CosineTable
    .extern MapCollision_QueryClass
    .extern MapCollision_QueryPreserve_Keep20Plus
    .extern MapCollision_ResolveSurfaceOffset
    .extern PlayfieldBoundary_QueryVerticalPriority
    .extern Random_Next
    .extern SpriteMapping_AdvanceReplaceTile

    .include "../../gnu/game_ram.inc"
    .include "../../gnu/trig_wave.inc"
    .include "../../gnu/objects/record_fields.inc"
    .include "../../gnu/objects/render_fields.inc"
#include "../../gnu/objects/collision_fields.inc"
    .include "../../gnu/objects/selectors.inc"
    .include "../../gnu/objects/projectile_fields.inc"
    .include "../../gnu/game/player_fields.inc"
    .include "../../gnu/hardware/input.inc"
    .include "../../gnu/hardware/vdp.inc"

/* Low render flag $40 protects these records from the weapon allocator
 * unprotected-reclaim scan; it is not a hardware sprite-size bit. */

/* Handler-local views of the record unions established by each call chain. */
    .equ HomingShot_FramesLeft, 0x48
    .equ ProjectileReachDistance, 0x48
    .equ PlayerProjectile_FusedBurst_BurstRadius, 0x48
    .equ PlayerProjectile_FusedBurst_BurstCenterX, 0x18
    .equ PlayerProjectile_FusedBurst_BurstCenterY, 0x1C
    .equ pickupDropPhase, recState
    .equ PickupAndDebris_MappedSelector, 0x48
    .equ ContactMarkFg_SourceRec, projectileOwnerRecord

/* Phase values are handler-local; equal numbers do not imply equal states. */
    .equ ProjectilePhase_Flight, 0x04
    .equ HomingShotPhase_Homing, 0x04
    .equ HomingShotPhase_Straight, 0x08
    .equ ReachingShotPhase_Extending, 0x04
    .equ ReachingShotPhase_Released, 0x08
    .equ ChainPhase_Attached, 0x04
    .equ ChainPhase_Released, 0x08
    .equ ImpactMarkPhase_Animating, 0x08
    .equ SpawnedMarkPhase_Animating, 0x04
    .equ DebrisPhase_Falling, 0x04
    .equ DebrisPhase_Settled, 0x08
    .equ DebrisPhase_SpaceflightAlive, 0x04

    .equ ProjectilePool_PrimaryEnd, AuxiliaryObjectPoolsStart+10*ObjectRecordSize
    .equ ProjectilePool_SecondaryEnd, ProjectilePool_PrimaryEnd+10*ObjectRecordSize
    .equ ProjectilePool_Records, 10
    .equ ProjectilePolicy_OwnerP1Bit, 7
    .equ ProjectilePolicy_SecondaryPoolBit, 6
    .equ ProjectileCollision_SingleList, (1<<CollisionList1Bit)
    .equ ProjectileCollision_PairedLists, (1<<CollisionList0Bit|1<<CollisionList1Bit)
    .equ ProjectileCollision_HitBit, 6
    .equ ProjectileTarget_MembershipBit, CollisionList2Bit
    .equ ProjectileScreen_Origin, 0x80
    .equ ProjectileScreen_Width, 0x140
    .equ ProjectileScreen_Height, 0xE0

/* Flame delta/position slots are shared with the weapon producer header. */
/* Lightning+Chaser: angle.w, unused.w, integer X.w, integer Y.w. */
    .equ HomingChainSample_Angle, 0
    .equ HomingChainSample_X, 4
    .equ HomingChainSample_Y, 6
/* Chaser+Flame: 16.16 X.l, Y.l. Both latter formats use 32 slots. */
    .equ DirectionalChainSample_X, 0
    .equ DirectionalChainSample_Y, 4
    .equ ChainSample_Bytes, 8
    .equ ChainSample_RingMask, 0xF8

    .equ PlayerProjectile_ScatterShot_LifecyclePhase, 0x04
    .equ ScatterShot_PhaseInit, 0x00
    .equ PlayerProjectile_ScatterShot_Phase_Flight, 0x04
    .equ ScatterShot_RenderState, 0x8C40
    .equ ScatterShot_SpriteSize, 0x0500F8F8
    .equ Proj_OrbTileAttr, 0x0546
    .equ ScatterShot_Bounds, RecBounds(-8, 8, -8, 8)
    .equ ScatterShot_AngleMask, 0x0F00
    .equ ScatterShot_AngleCenter, 0x0800
    .equ Proj_VelScaleShift6, 0x06
    .equ Proj_VelScaleShift5, 0x05
    .equ Proj_VelScaleShift4, 0x04
    .equ PlayerProjectile_ScatterShot_ScreenOriginX, 0x0080
    .equ PlayerProjectile_ScatterShot_ScreenExtentX, 0x0140
    .equ PlayerProjectile_ScatterShot_ScreenOriginY, 0x0080
    .equ PlayerProjectile_ScatterShot_ScreenExtentY, 0x00E0

    .equ PlayerProjectile_FusedBurst_LifecyclePhase, 0x04
    .equ PlayerProjectile_FusedBurst_Phase_Initialize, 0x00
    .equ PlayerProjectile_FusedBurst_Phase_LeaderWait, 0x04
    .equ FusedBurst_PhaseExpand, 0x08
    .equ FusedBurst_StateFollower, 0x0040
    .equ FusedBurst_StateLeader, 0x8C40
    .equ PlayerProjectile_FusedBurst_RenderStateBurst, 0x8040
    .equ PlayerProjectile_FusedBurst_BurstRadiusStep, 0x0008
    .equ PlayerProjectile_FusedBurst_BurstRadiusLimit, 0x0100
    .equ PlayerProjectile_FusedBurst_BurstAngleStep, 0x1000
    .equ FusedBurst_QuadrantMask, 0x00C0
    .equ FusedBurst_AngleByteMask, 0x00FF
    .equ FusedBurst_ProgressShift, 0x0004
    .equ FusedBurst_ProgressMask, 0x000E

/*
 * Type $0040, the plainest shot in the bank: it takes the owner's aim angle from
 * $9A once, converts it to a velocity, and from then on only tests for exits.
 * @input A5 Force projectile constructed by player_weapon_system
 * @trash D0 D1 D2 D3 D4 D5 D6 D7 A0 A1 A2 A3 A4
 * @effect Record fields and owner path/target RAM; common handler contract above
 */
PlayerProjectile_BasicShot_Update:
    tst.w  projectilePhase(a5)
    bne.opt  PlayerProjectile_BasicShot_FlyAndCheckImpact
    clr.b  recMappingAdvanceTimer(a5)
    clr.w  recMappingDescriptorOffset(a5)
    move.w  #(RecControl_RenderEnabled|RecControl_ApplyMotionX|RecControl_ApplyMotionY|0x40), recRenderState(a5)
    bsr.w  Projectile_DamageFromSetting_BasicScatterBurst
    move.l  #RecBounds(-4, 4, -4, 4), recSecondaryBoundsLocalTop(a5)
    bsr.w  Projectile_SelectOwnerRecord
    move.w  playerWeaponAimAngle(a0), projectileAimAngle(a5)
    bsr.w  Projectile_PlaceAtOwnerMuzzle
    moveq  #Proj_VelScaleShift6, d7
    bsr.w  Projectile_SetVelocityFromAngle
    move.w  #ProjectilePhase_Flight, projectilePhase(a5)
PlayerProjectile_BasicShot_FlyAndCheckImpact:
    bsr.w  Projectile_ApplyCollisionClassSingle
    lea.l  PlayerProjectile_BasicShot_MappingScript(pc), a0
    vanilla_nop
    jsr  SpriteMapping_AdvanceReplaceTile.l
    bsr.w  Projectile_InheritOwnerPriorityBit
    move.w  recScreenX(a5), d2
    move.w  d2, d0
    subi.w  #ProjectileScreen_Origin, d2
    cmpi.w  #ProjectileScreen_Width, d2
    bhi.opt  Projectile_RetireOffScreen
    move.w  recScreenY(a5), d2
    move.w  d2, d1
    subi.w  #ProjectileScreen_Origin, d2
    cmpi.w  #ProjectileScreen_Height, d2
    bhi.opt  Projectile_RetireOffScreen
    btst  #ProjectileCollision_HitBit, recCollisionStatus(a5)
    bne.w  Projectile_ConvertToImpactMark
    jsr  MapCollision_QueryClass.l
    bne.w  Projectile_ConvertToImpactMark
    rts

/*
 * The ordinary despawn - bit 12 of the flag word $2 - and the shared ordinary
 * retirement tail for projectile and mark handlers.  Compare Projectile_ConvertToImpactMark, which
 * leaves a mark behind instead of vanishing.
 */
Projectile_RetireOffScreen:
    ori.w  #RecControl_Retire, recRenderState(a5)
    rts

/*
 * Eight 1x1 frames three ticks apart, all at the same offset, so only the
 * attribute word changes: the shot flickers rather than moves.
 */
PlayerProjectile_BasicShot_MappingScript:
    .byte  0x00,0x03,0xFC,0xFB /* 1x1 at -4,-5, 3 frames */
    .2byte  0x0C81 /* tile $481, pal 0, Hflip */
    .byte  0x00,0x03,0xFC,0xFB
    .2byte  0x0C80 /* tile $480, pal 0, Hflip */
    .byte  0x00,0x03,0xFC,0xFB
    .2byte  0x0482 /* tile $482, pal 0 */
    .byte  0x00,0x03,0xFC,0xFB
    .2byte  0x1C80 /* tile $480, pal 0, VHflip */
    .byte  0x00,0x03,0xFC,0xFB
    .2byte  0x1C81 /* tile $481, pal 0, VHflip */
    .byte  0x00,0x03,0xFC,0xFB
    .2byte  0x1480 /* tile $480, pal 0, Vflip */
    .byte  0x00,0x03,0xFC,0xFB
    .2byte  0x0C82 /* tile $482, pal 0, Hflip */
    .byte  0x00,0x03,0xFC,0xFB
    .2byte  0x0480 /* tile $480, pal 0 */
    .4byte  0xFFFF0000 /* loop to offset $0 */

/*
 * Type $0154 is $0040 with scatter: Random_Next supplies a $F00-wide spread that
 * is centred by subtracting $800, so the shot leaves the muzzle up to a sixteenth
 * of a turn off the owner's aim.  Speed shift 6, one shared mapping frame.
 * @input A5 Force+Force projectile constructed by player_weapon_system
 * @trash D0 D1 D2 D3 D4 D5 D6 D7 A0 A1 A2 A3 A4
 * @effect Record fields and RandomState via Random_Next; common handler contract above
 */
PlayerProjectile_ScatterShot_Update:
    tst.w  PlayerProjectile_ScatterShot_LifecyclePhase(a5)
    bne.opt  PlayerProjectile_ScatterShot_FlightAndCheckImpact
PlayerProjectile_ScatterShot_InitializeAndAim:
    move.w  #ScatterShot_RenderState, recRenderState(a5)
    move.l  #ScatterShot_SpriteSize, recSingleSpriteSizeAndLink(a5)
    move.w  #Proj_OrbTileAttr, recTileAttributes(a5)
    bsr.w  Projectile_DamageFromSetting_BasicScatterBurst
    move.l  #ScatterShot_Bounds, recSecondaryBoundsLocalTop(a5)
    bsr.w  Projectile_SelectOwnerRecord
    move.w  playerWeaponAimAngle(a0), projectileAimAngle(a5)
    bsr.w  Projectile_PlaceAtOwnerMuzzle
    jsr  Random_Next.l
    andi.w  #ScatterShot_AngleMask, d0
    subi.w  #ScatterShot_AngleCenter, d0
    add.w  d0, projectileAimAngle(a5)
    moveq  #Proj_VelScaleShift6, d7
    bsr.w  Projectile_SetVelocityFromAngle
    move.w  #PlayerProjectile_ScatterShot_Phase_Flight, PlayerProjectile_ScatterShot_LifecyclePhase(a5)
PlayerProjectile_ScatterShot_FlightAndCheckImpact:
    bsr.w  Projectile_ApplyCollisionClassSingle
    bsr.w  Projectile_InheritOwnerPriorityBit
    move.w  recScreenX(a5), d2
    move.w  d2, d0
    subi.w  #PlayerProjectile_ScatterShot_ScreenOriginX, d2
    cmpi.w  #PlayerProjectile_ScatterShot_ScreenExtentX, d2
    bhi.w  Projectile_RetireOffScreen
    move.w  recScreenY(a5), d2
    move.w  d2, d1
    subi.w  #PlayerProjectile_ScatterShot_ScreenOriginY, d2
    cmpi.w  #PlayerProjectile_ScatterShot_ScreenExtentY, d2
    bhi.w  Projectile_RetireOffScreen
    btst  #ProjectileCollision_HitBit, recCollisionStatus(a5)
    bne.w  Projectile_ConvertToImpactMark
    jsr  MapCollision_QueryClass.l
    bne.w  Projectile_ConvertToImpactMark
    rts

/*
 * Type $0148 homes, but only until it is aimed. State $4 turns at most $400 per
 * frame toward projectileTargetRecord and re-reads the direction frame each time;
 * Projectile_TurnTowardTargetLimited returns the pre-turn delta in D2, so D2 = 0
 * means "aligned before this call" and the shot drops into the straight-flight state $8.
 * It also gives up the moment the target leaves ObjectCollisionList2.
 * @input A5 Chaser projectile constructed by player_weapon_system
 * @trash D0 D1 D2 D3 D4 D5 D6 D7 A0 A1 A2 A3 A4
 * @effect Record fields and owner path/target RAM; common handler contract above
 */
PlayerProjectile_HomingUntilAligned_Update:
    move.w  projectilePhase(a5), d0
    subq.w  #HomingShotPhase_Homing, d0
    beq.opt  PlayerProjectile_HomingUntilAligned_HomingFlight
    bpl.w  PlayerProjectile_HomingUntilAligned_StraightFlight
    move.w  #(RecControl_RenderEnabled|RecControl_ApplyMotionX|RecControl_ApplyMotionY|0x40), recRenderState(a5)
    bsr.w  Projectile_DamageFromSetting_BasicScatterBurst
    move.l  #RecBounds(-4, 4, -4, 4), recSecondaryBoundsLocalTop(a5)
    bsr.w  Projectile_SelectOwnerRecord
    move.w  playerWeaponAimAngle(a0), projectileAimAngle(a5)
    bsr.w  Projectile_PlaceAtOwnerMuzzle
    moveq  #Proj_VelScaleShift4, d7
    bsr.w  Projectile_SetVelocityFromAngle
    bsr.w  Projectile_SelectMappingFromAngle16
    bsr.w  Projectile_RetargetToNextListedRecord
    move.w  playerWeaponTargetCursor(a0), projectileTargetRecord(a5)
    move.w  #HomingShotPhase_Homing, projectilePhase(a5)
PlayerProjectile_HomingUntilAligned_HomingFlight:
    bsr.w  Projectile_ApplyCollisionClassSingle
    movea.w  projectileTargetRecord(a5), a0
    btst  #ProjectileTarget_MembershipBit, recCollisionMembership(a0)
    beq.opt  PlayerProjectile_HomingUntilAligned_EnterStraightFlight
    move.w  #0x400, d7
    bsr.w  Projectile_TurnTowardTargetLimited
    tst.w  d2
    beq.opt  PlayerProjectile_HomingUntilAligned_EnterStraightFlight
    moveq  #Proj_VelScaleShift4, d7
    bsr.w  Projectile_SetVelocityFromAngle
    bsr.w  Projectile_SelectMappingFromAngle16
    bsr.w  Projectile_InheritOwnerPriorityBit
    move.w  recScreenX(a5), d2
    move.w  d2, d0
    subi.w  #ProjectileScreen_Origin, d2
    cmpi.w  #ProjectileScreen_Width, d2
    bhi.w  Projectile_RetireOffScreen
    move.w  recScreenY(a5), d2
    move.w  d2, d1
    subi.w  #ProjectileScreen_Origin, d2
    cmpi.w  #ProjectileScreen_Height, d2
    bhi.w  Projectile_RetireOffScreen
    btst  #ProjectileCollision_HitBit, recCollisionStatus(a5)
    bne.w  Projectile_ConvertToImpactMark
    jsr  MapCollision_QueryClass.l
    bne.w  Projectile_ConvertToImpactMark
    rts
PlayerProjectile_HomingUntilAligned_EnterStraightFlight:
    move.w  #HomingShotPhase_Straight, projectilePhase(a5)
PlayerProjectile_HomingUntilAligned_StraightFlight:
    bsr.w  Projectile_ApplyCollisionClassSingle
    bsr.w  Projectile_InheritOwnerPriorityBit
    move.w  recScreenX(a5), d2
    move.w  d2, d0
    subi.w  #ProjectileScreen_Origin, d2
    cmpi.w  #ProjectileScreen_Width, d2
    bhi.w  Projectile_RetireOffScreen
    move.w  recScreenY(a5), d2
    move.w  d2, d1
    subi.w  #ProjectileScreen_Origin, d2
    cmpi.w  #ProjectileScreen_Height, d2
    bhi.w  Projectile_RetireOffScreen
    btst  #ProjectileCollision_HitBit, recCollisionStatus(a5)
    bne.w  Projectile_ConvertToImpactMark
    jsr  MapCollision_QueryClass.l
    bne.w  Projectile_ConvertToImpactMark
    rts

/*
 * Type $014C homes for its whole life at $1000 per frame - four times $0148's
 * turn rate - and re-acquires a target whenever the current one leaves the list,
 * so it never stops steering.  Speed shift 5.
 * @input A5 Chaser+Chaser projectile constructed by player_weapon_system
 * @trash D0 D1 D2 D3 D4 D5 D6 D7 A0 A1 A2 A3 A4
 * @effect Record fields and owner path/target RAM; common handler contract above
 */
PlayerProjectile_ContinuousHoming_Update:
    tst.w  projectilePhase(a5)
    bne.opt  PlayerProjectile_ContinuousHoming_HomingFlight
    move.w  #(RecControl_RenderEnabled|RecControl_ApplyMotionX|RecControl_ApplyMotionY|0x40), recRenderState(a5)
    bsr.w  Projectile_DamageFromSetting_ContinuousHoming
    move.l  #RecBounds(-4, 4, -4, 4), recSecondaryBoundsLocalTop(a5)
    move.l  #SingleSprite_Size16x16<<16|SingleSprite_Center16x16, recSingleSpriteSizeAndLink(a5)
    move.w  #0x54a, recTileAttributes(a5)
    bsr.w  Projectile_SelectOwnerRecord
    move.w  playerWeaponAimAngle(a0), projectileAimAngle(a5)
    bsr.w  Projectile_PlaceAtOwnerMuzzle
    bsr.w  Projectile_RetargetToNextListedRecord
    move.w  playerWeaponTargetCursor(a0), projectileTargetRecord(a5)
    move.w  #ProjectilePhase_Flight, projectilePhase(a5)
PlayerProjectile_ContinuousHoming_HomingFlight:
    bsr.w  Projectile_ApplyCollisionClassSingle
    bsr.w  Projectile_InheritOwnerPriorityBit
    movea.w  projectileTargetRecord(a5), a0
    btst  #ProjectileTarget_MembershipBit, recCollisionMembership(a0)
    bne.opt  PlayerProjectile_ContinuousHoming_SteerTowardTarget
    bsr.w  Projectile_RetargetToNextListedRecord
    move.w  playerWeaponTargetCursor(a0), projectileTargetRecord(a5)
PlayerProjectile_ContinuousHoming_SteerTowardTarget:
    move.w  #0x1000, d7
    bsr.w  Projectile_TurnTowardTargetLimited
    moveq  #Proj_VelScaleShift5, d7
    bsr.w  Projectile_SetVelocityFromAngle
    move.w  recScreenX(a5), d2
    move.w  d2, d0
    subi.w  #ProjectileScreen_Origin, d2
    cmpi.w  #ProjectileScreen_Width, d2
    bhi.w  Projectile_RetireOffScreen
    move.w  recScreenY(a5), d2
    move.w  d2, d1
    subi.w  #ProjectileScreen_Origin, d2
    cmpi.w  #ProjectileScreen_Height, d2
    bhi.w  Projectile_RetireOffScreen
    btst  #ProjectileCollision_HitBit, recCollisionStatus(a5)
    bne.w  Projectile_ConvertToImpactMark
    jsr  MapCollision_QueryClass.l
    bne.w  Projectile_ConvertToImpactMark
    rts

/*
 * Type $0150 homes for a fixed budget instead of a fixed rate: $48 is loaded with
 * 4 at spawn and each steered frame spends one.  If no target exists at spawn the
 * budget is cleared immediately and the shot flies straight.
 * @input A5 Force+Chaser projectile constructed by player_weapon_system
 * @trash D0 D1 D2 D3 D4 D5 D6 D7 A0 A1 A2 A3 A4
 * @effect Record fields and owner path/target RAM; common handler contract above
 */
PlayerProjectile_BudgetedHoming_Update:
    move.w  projectilePhase(a5), d0
    bne.opt  PlayerProjectile_BudgetedHoming_Flight
    move.w  #(RecControl_RenderEnabled|RecControl_ApplyMotionX|RecControl_ApplyMotionY|0x40), recRenderState(a5)
    bsr.w  Projectile_DamageFromSetting_BudgetedHoming
    move.l  #RecBounds(-8, 8, -8, 8), recSecondaryBoundsLocalTop(a5)
    move.l  #SingleSprite_Size16x16<<16|SingleSprite_Center16x16, recSingleSpriteSizeAndLink(a5)
    move.w  #Proj_OrbTileAttr, recTileAttributes(a5)
    bsr.w  Projectile_SelectOwnerRecord
    move.w  playerWeaponAimAngle(a0), projectileAimAngle(a5)
    bsr.w  Projectile_PlaceAtOwnerMuzzle
    move.w  #0x4, HomingShot_FramesLeft(a5)
    movea.w  projectileOwnerRecord(a5), a0
    move.w  playerWeaponTargetCursor(a0), projectileTargetRecord(a5)
    movea.w  projectileTargetRecord(a5), a0
    btst  #ProjectileTarget_MembershipBit, recCollisionMembership(a0)
    bne.opt  PlayerProjectile_BudgetedHoming_EnterFlight
    moveq  #Proj_VelScaleShift6, d7
    bsr.w  Projectile_SetVelocityFromAngle
    clr.w  HomingShot_FramesLeft(a5)
PlayerProjectile_BudgetedHoming_EnterFlight:
    move.w  #ProjectilePhase_Flight, projectilePhase(a5)
PlayerProjectile_BudgetedHoming_Flight:
    bsr.w  Projectile_ApplyCollisionClassSingle
    bsr.w  Projectile_InheritOwnerPriorityBit
    tst.w  HomingShot_FramesLeft(a5)
    beq.opt  PlayerProjectile_BudgetedHoming_CheckBoundsAndImpact
    subq.w  #0x1, HomingShot_FramesLeft(a5)
    movea.w  projectileTargetRecord(a5), a0
    btst  #ProjectileTarget_MembershipBit, recCollisionMembership(a0)
    bne.opt  PlayerProjectile_BudgetedHoming_SteerTowardTarget
    clr.w  HomingShot_FramesLeft(a5)
    bra.opt  PlayerProjectile_BudgetedHoming_CheckBoundsAndImpact
PlayerProjectile_BudgetedHoming_SteerTowardTarget:
    move.w  #0x1000, d7
    bsr.w  Projectile_TurnTowardTargetLimited
    moveq  #Proj_VelScaleShift6, d7
    bsr.w  Projectile_SetVelocityFromAngle
PlayerProjectile_BudgetedHoming_CheckBoundsAndImpact:
    move.w  recScreenX(a5), d2
    move.w  d2, d0
    subi.w  #ProjectileScreen_Origin, d2
    cmpi.w  #ProjectileScreen_Width, d2
    bhi.w  Projectile_RetireOffScreen
    move.w  recScreenY(a5), d2
    move.w  d2, d1
    subi.w  #ProjectileScreen_Origin, d2
    cmpi.w  #ProjectileScreen_Height, d2
    bhi.w  Projectile_RetireOffScreen
    btst  #ProjectileCollision_HitBit, recCollisionStatus(a5)
    bne.w  Projectile_ConvertToImpactMark
    jsr  MapCollision_QueryClass.l
    bne.w  Projectile_ConvertToImpactMark
    rts

/*
 * Quantize projectileAimAngle to 16 directions and load that direction's frame.
 * The index arithmetic is a six-byte stride built without a multiply: the top
 * nibble is shifted to a byte offset, then offset + offset/2 gives offset * 3.
 * @input A5 projectile with angle word
 * @trash D0 D1 A0
 * @effect Direct size/delay/X/Y payload and tile word; no script advance
 */
Projectile_SelectMappingFromAngle16:
    move.b  projectileAimAngle(a5), d0
    andi.w  #0xf0, d0
    lsr.w  #0x2, d0
    move.w  d0, d1
    lsr.w  #0x1, d1
    add.w  d1, d0
    lea.l  Projectile_MappingByAngle16(pc, d0.w), a0
    move.l  (a0)+, recSingleSpriteSizeAndLink(a5)
    move.w  (a0), recTileAttributes(a5)
    rts

/*
 * One frame per 16th of a turn.  Projectile_SelectMappingFromAngle16 copies
 * an entry straight into $8..$B and $E rather than running it as a script, so
 * there is no terminator and the duration byte is never read.  Direction 0 is
 * rightward and the index increases clockwise on screen, as
 * Projectile_SetVelocityFromAngle's cosine-into-X, sine-into-Y pairing requires.
 *
 * Five tiles cover all sixteen directions by flipping.  $483 is the horizontal
 * streak and $487 the vertical one, so they appear twice each at the axes;
 * $484..$486 are the three intermediate angles of one quadrant and the other
 * three quadrants are the same three H-, VH- and V-flipped.  The offsets track
 * the flips: a tile drawn mirrored needs its centring offset mirrored too.
 */
Projectile_MappingByAngle16:
    .byte  0x00,0x00,0xFB,0xFB /* direction 0 of 16, 1x1 at -5,-5, per frame */
    .2byte  0x0483 /* tile $483, pal 0 */
    .byte  0x00,0x00,0xFC,0xFB /* direction 1 of 16, 1x1 at -4,-5, per frame */
    .2byte  0x1486 /* tile $486, pal 0, Vflip */
    .byte  0x00,0x00,0xFB,0xFB /* direction 2 of 16, 1x1 at -5,-5, per frame */
    .2byte  0x1485 /* tile $485, pal 0, Vflip */
    .byte  0x00,0x00,0xFB,0xFC /* direction 3 of 16, 1x1 at -5,-4, per frame */
    .2byte  0x1484 /* tile $484, pal 0, Vflip */
    .byte  0x00,0x00,0xFB,0xFB /* direction 4 of 16, 1x1 at -5,-5, per frame */
    .2byte  0x0487 /* tile $487, pal 0 */
    .byte  0x00,0x00,0xFB,0xFC /* direction 5 of 16, 1x1 at -5,-4, per frame */
    .2byte  0x1C84 /* tile $484, pal 0, VHflip */
    .byte  0x00,0x00,0xFC,0xFB /* direction 6 of 16, 1x1 at -4,-5, per frame */
    .2byte  0x1C85 /* tile $485, pal 0, VHflip */
    .byte  0x00,0x00,0xFB,0xFC /* direction 7 of 16, 1x1 at -5,-4, per frame */
    .2byte  0x1C86 /* tile $486, pal 0, VHflip */
    .byte  0x00,0x00,0xFC,0xFC /* direction 8 of 16, 1x1 at -4,-4, per frame */
    .2byte  0x0C83 /* tile $483, pal 0, Hflip */
    .byte  0x00,0x00,0xFB,0xFC /* direction 9 of 16, 1x1 at -5,-4, per frame */
    .2byte  0x0C86 /* tile $486, pal 0, Hflip */
    .byte  0x00,0x00,0xFC,0xFC /* direction A of 16, 1x1 at -4,-4, per frame */
    .2byte  0x0C85 /* tile $485, pal 0, Hflip */
    .byte  0x00,0x00,0xFC,0xFB /* direction B of 16, 1x1 at -4,-5, per frame */
    .2byte  0x0C84 /* tile $484, pal 0, Hflip */
    .byte  0x00,0x00,0xFB,0xFC /* direction C of 16, 1x1 at -5,-4, per frame */
    .2byte  0x1487 /* tile $487, pal 0, Vflip */
    .byte  0x00,0x00,0xFB,0xFB /* direction D of 16, 1x1 at -5,-5, per frame */
    .2byte  0x0484 /* tile $484, pal 0 */
    .byte  0x00,0x00,0xFB,0xFC /* direction E of 16, 1x1 at -5,-4, per frame */
    .2byte  0x0485 /* tile $485, pal 0 */
    .byte  0x00,0x00,0xFC,0xFC /* direction F of 16, 1x1 at -4,-4, per frame */
    .2byte  0x0486 /* tile $486, pal 0 */

/*
 * Advance playerWeaponTargetCursor through ObjectCollisionList2, wrapping
 * to the first. The collision engine publishes ObjectCollisionList2Count;
 * "next" means the first entry whose record address is greater than the current
 * cursor, which makes repeated calls walk the list round-robin rather than
 * always picking the same record. With an empty list the owner targets itself,
 * which is what makes the $21 bit 5 test in the
 * homing handlers fail immediately.
 *
 * Note that the cursor lives on the owner, not on the projectile: two shots from
 * the same player advance the same cursor, so a burst spreads across the listed
 * records instead of all homing on one.  A0 is reloaded from projectileOwnerRecord and returned as the owner, so callers read playerWeaponTargetCursor(a0) afterwards.
 * @input A5 projectile with owner link; published collision list 2/count
 * @output A0 owner record
 * @trash D0 D1 D2 A1
 * @effect Owner target cursor only; selects by unsigned record address, not distance
 */
Projectile_RetargetToNextListedRecord:
    movea.w  projectileOwnerRecord(a5), a0
    move.w  ObjectCollisionList2Count.w, d0
    beq.opt  Projectile_RetargetToOwnerWhenListEmpty
    subq.w  #0x1, d0
    beq.opt  Projectile_RetargetToFirstListedRecord
    move.w  playerWeaponTargetCursor(a0), d1
    lea.l  ObjectCollisionList2.w, a1
Projectile_ScanCollisionListForNextRecord:
    move.w  (a1)+, d2
    cmp.w  d1, d2
    bhi.opt  Projectile_CommitSelectedTargetCursor
    dbra  d0, Projectile_ScanCollisionListForNextRecord
Projectile_RetargetToFirstListedRecord:
    move.w  ObjectCollisionList2.w, d2
Projectile_CommitSelectedTargetCursor:
    move.w  d2, playerWeaponTargetCursor(a0)
    rts
Projectile_RetargetToOwnerWhenListEmpty:
    move.w  a0, playerWeaponTargetCursor(a0)
    rts

/*
 * Turn by at most D7.w toward the target using wrapped word-angle arithmetic.
 * D2.w is the PRE-TURN signed delta, not the post-turn residual; even a complete
 * residual turn returns nonzero until the next call. Negative turns negate D7.
 * @input A5 projectile
 * @input D7.w positive turn limit; valid target short pointer
 * @output D2.w original target-angle minus current-angle (wrapped word)
 * @trash D0 D1 D7 A0
 * @effect Updates projectileAimAngle; CCR/X follow the selected arithmetic tail
 */
Projectile_TurnTowardTargetLimited:
    movea.w  projectileTargetRecord(a5), a0
    move.w  recScreenX(a0), d0
    move.w  recScreenY(a0), d1
    sub.w  recScreenX(a5), d0
    sub.w  recScreenY(a5), d1
    jsr  Angle_FromDeltaXY.l
    sub.w  projectileAimAngle(a5), d2
    beq.opt  Projectile_TurnTowardTarget_AlignedReturn
    bmi.opt  Projectile_TurnTowardTarget_NegativeDelta
    cmp.w  d7, d2
    bcc.opt  Projectile_TurnTowardTarget_ApplyTurnLimit
Projectile_TurnTowardTarget_ApplyResidual:
    add.w  d2, projectileAimAngle(a5)
    rts
Projectile_TurnTowardTarget_NegativeDelta:
    neg.w  d7
    cmp.w  d7, d2
    bcc.s  Projectile_TurnTowardTarget_ApplyResidual
Projectile_TurnTowardTarget_ApplyTurnLimit:
    add.w  d7, projectileAimAngle(a5)
Projectile_TurnTowardTarget_AlignedReturn:
    rts

/*
 * Snap aim directly to a valid linked target. No static caller is established.
 * @input A5 projectile with target pointer
 * @trash D0 D1 D2 A0
 * @effect Aim word only; keeps original callable shape
 */
Projectile_AimAtLinkedRecord_Unreferenced:
    movea.w  projectileTargetRecord(a5), a0
    move.w  recScreenX(a0), d0
    move.w  recScreenY(a0), d1
    sub.w  recScreenX(a5), d0
    sub.w  recScreenY(a5), d1
    jsr  Angle_FromDeltaXY.l
    move.w  d2, projectileAimAngle(a5)
    rts

/*
 * Turn projectileAimAngle into the 16.16 recMotionX/recMotionY velocity pair,
 * with D7 as the speed: the table word is sign-extended and shifted left by D7,
 * so a caller picks its speed in powers of two and the handlers use 4, 5 or 6.
 *
 * Only one table address is loaded.  CosineTable is SineTable read a quarter
 * cycle in - $0297FC is exactly $80 past $02977C - so -$80(a1, d0.w) reaches the
 * sine word for the same angle from the cosine base, and one `lea` serves both
 * components.  That is the whole reason shared_math_and_object_support's sine table carries
 * a 65-word overrun past its cycle.
 * @input A5 projectile
 * @input D7.l speed shift (callers use 4/5/6)
 * @trash D0 D2 D3 A1
 * @effect 16.16 motion words only; no position integration
 */
Projectile_SetVelocityFromAngle:
    move.b  projectileAimAngle(a5), d0
    andi.w  #0xff, d0
    lsl.w  #0x1, d0
    lea.l  CosineTable.l, a1
    move.w  (a1, d0.w), d2
    ext.l  d2
    asl.l  d7, d2
    move.l  d2, recMotionX(a5)
    move.w  -TrigWave_QuarterCycleBytes(a1, d0.w), d3
    ext.l  d3
    asl.l  d7, d3
    move.l  d3, recMotionY(a5)
    rts

/*
 * Type $0158 is a reaching shot: while the owner holds fire ($96 bit 5) it is
 * drawn at ProjectileReachDistance along the owner's current aim, stepping $40 per frame,
 * so it extends out of the muzzle rather than travelling.  When fire is released
 * it converts to an ordinary free-flying projectile at speed shift 6.
 * @input A5 Lightning projectile constructed by player_weapon_system
 * @trash D0 D1 D2 D3 D4 D5 D6 D7 A0 A1 A2 A3 A4
 * @effect Record fields and owner path/target RAM; common handler contract above
 */
PlayerProjectile_ReachingShot_Update:
    bsr.w  Projectile_SpawnContactMark
    move.w  projectilePhase(a5), d0
    subq.w  #ReachingShotPhase_Extending, d0
    beq.opt  PlayerProjectile_ReachingShot_ExtendWhileFiring
    bpl.opt  PlayerProjectile_ReachingShot_FlyAfterRelease
    bsr.w  Projectile_DamageFromSetting_ReachingFamily
    move.l  #RecBounds(-4, 4, -4, 4), recSecondaryBoundsLocalTop(a5)
    bsr.w  Projectile_SelectOwnerRecord
    move.w  #(RecControl_RenderEnabled|RecControl_CullOutsideExtendedBounds|0x40), recRenderState(a5)
    move.w  #ReachingShotPhase_Extending, projectilePhase(a5)
PlayerProjectile_ReachingShot_ExtendWhileFiring:
    bsr.w  Projectile_ApplyCollisionClassSingle
    movea.w  projectileOwnerRecord(a5), a0
    btst  #PlayerAttack_SustainedFireBit, playerAttackFlags(a0)
    beq.opt  PlayerProjectile_ReachingShot_ReleaseIntoFlight
    move.w  playerWeaponAimAngle(a0), projectileAimAngle(a5)
    bsr.w  Projectile_SelectMappingFromAngle32
    bsr.w  Projectile_InheritOwnerPriorityBit
    move.w  ProjectileReachDistance(a5), d0
    bsr.w  Projectile_PlaceAtOwnerMuzzleWithReach
    addi.w  #0x40, ProjectileReachDistance(a5)
    rts
PlayerProjectile_ReachingShot_ReleaseIntoFlight:
    move.w  #(RecControl_RenderEnabled|RecControl_ApplyMotionX|RecControl_ApplyMotionY|0x40), recRenderState(a5)
    moveq  #Proj_VelScaleShift6, d7
    bsr.w  Projectile_SetVelocityFromAngle
    move.w  #ReachingShotPhase_Released, projectilePhase(a5)
PlayerProjectile_ReachingShot_FlyAfterRelease:
    bsr.w  Projectile_ApplyCollisionClassSingle
    bsr.w  Projectile_InheritOwnerPriorityBit
    move.w  recScreenX(a5), d0
    subi.w  #ProjectileScreen_Origin, d0
    cmpi.w  #ProjectileScreen_Width, d0
    bhi.w  Projectile_RetireOffScreen
    move.w  recScreenY(a5), d0
    subi.w  #ProjectileScreen_Origin, d0
    cmpi.w  #ProjectileScreen_Height, d0
    bhi.w  Projectile_RetireOffScreen
    rts

/*
 * Type $0188 is the chained homing shot. A chain is several records of this same
 * type: projectileChainIndex zero is the head and steers, and every other record
 * is a segment that replays a sample the head wrote earlier. The ring buffer is
 * playerFlamePathSamples(owner), and projectilePathOffset is the record's cursor
 * into it, advanced eight bytes per frame. The distance between head and segment
 * in the ring is therefore the delay.
 *
 * While the owner holds fire the head steers and writes; on release the whole
 * chain converts to straight flight.
 * @input A5 Lightning+Chaser projectile constructed by player_weapon_system
 * @trash D0 D1 D2 D3 D4 D5 D6 D7 A0 A1 A2 A3 A4
 * @effect Record fields and owner path/target RAM; common handler contract above
 */
PlayerProjectile_HomingChain_Update:
    bsr.w  Projectile_SpawnContactMark
    move.w  projectilePhase(a5), d0
    subq.w  #ChainPhase_Attached, d0
    beq.opt  PlayerProjectile_HomingChain_ChainWhileFiring
    bpl.opt  PlayerProjectile_HomingChain_FlyAfterRelease
    bsr.w  Projectile_DamageFromSetting_HomingChain
    move.l  #RecBounds(-4, 4, -4, 4), recSecondaryBoundsLocalTop(a5)
    clr.w  projectilePathOffset(a5)
    bsr.opt  PlayerProjectile_HomingChain_SelectFlagsAndOrigin
    move.w  #ChainPhase_Attached, projectilePhase(a5)
PlayerProjectile_HomingChain_ChainWhileFiring:
    bsr.w  Projectile_ApplyCollisionClassSingle
    movea.w  projectileOwnerRecord(a5), a0
    btst  #PlayerAttack_SustainedFireBit, playerAttackFlags(a0)
    beq.opt  PlayerProjectile_HomingChain_ReleaseIntoFlight
    bsr.opt  PlayerProjectile_HomingChain_AdvanceChainSample
    bsr.w  Projectile_SelectMappingFromAngle32
    bsr.w  Projectile_InheritOwnerPriorityBit
    addq.w  #ChainSample_Bytes, projectilePathOffset(a5)
    rts
PlayerProjectile_HomingChain_ReleaseIntoFlight:
    move.w  #(RecControl_RenderEnabled|RecControl_ApplyMotionX|RecControl_ApplyMotionY|0x40), recRenderState(a5)
    moveq  #Proj_VelScaleShift6, d7
    bsr.w  Projectile_SetVelocityFromAngle
    move.w  #ChainPhase_Released, projectilePhase(a5)
PlayerProjectile_HomingChain_FlyAfterRelease:
    bsr.w  Projectile_ApplyCollisionClassSingle
    bsr.w  Projectile_InheritOwnerPriorityBit
    move.w  recScreenX(a5), d0
    subi.w  #ProjectileScreen_Origin, d0
    cmpi.w  #ProjectileScreen_Width, d0
    bhi.w  Projectile_RetireOffScreen
    move.w  recScreenY(a5), d0
    subi.w  #ProjectileScreen_Origin, d0
    cmpi.w  #ProjectileScreen_Height, d0
    bhi.w  Projectile_RetireOffScreen
    rts
PlayerProjectile_HomingChain_SelectFlagsAndOrigin:
    bsr.w  Projectile_SelectOwnerRecord
    tst.w  projectileChainIndex(a5)
    beq.opt  PlayerProjectile_HomingChain_InitializeHeadOrigin
    move.w  #(RecControl_RenderEnabled|0x40), recRenderState(a5)
    rts
PlayerProjectile_HomingChain_InitializeHeadOrigin:
    move.w  #(RecControl_RenderEnabled|RecControl_ApplyMotionX|RecControl_ApplyMotionY|0x40), recRenderState(a5)
    move.w  playerWeaponAimAngle(a0), projectileAimAngle(a5)
    bra.w  Projectile_PlaceAtOwnerMuzzle

/*
 * One frame of the chain. The head (projectileChainIndex = 0) computes an angle,
 * stores angle, X and Y into its ring slot and sets its velocity; a segment
 * (nonzero) only reads the slot its cursor points at. A segment therefore
 * follows the head's exact past path without storing a path of its own.
 */
PlayerProjectile_HomingChain_AdvanceChainSample:
    tst.w  projectileChainIndex(a5)
    beq.opt  PlayerProjectile_HomingChain_AdvanceHeadSample
    movea.w  projectileOwnerRecord(a5), a0
    lea.l  playerFlamePathSamples(a0), a1
    move.w  projectilePathOffset(a5), d0
    andi.w  #ChainSample_RingMask, d0
    move.w  (a1, d0.w), projectileAimAngle(a5)
    move.w  HomingChainSample_X(a1, d0.w), recScreenX(a5)
    move.w  HomingChainSample_Y(a1, d0.w), recScreenY(a5)
    rts
PlayerProjectile_HomingChain_AdvanceHeadSample:
    bsr.opt  PlayerProjectile_HomingChain_AcquireTarget
    bsr.opt  PlayerProjectile_HomingChain_ApplyTurnPolicyForOctant
    movea.w  projectileOwnerRecord(a5), a0
    lea.l  playerFlamePathSamples(a0), a1
    move.w  projectilePathOffset(a5), d0
    andi.w  #ChainSample_RingMask, d0
    move.w  projectileAimAngle(a5), (a1, d0.w)
    move.w  recScreenX(a5), HomingChainSample_X(a1, d0.w)
    move.w  recScreenY(a5), HomingChainSample_Y(a1, d0.w)
    moveq  #Proj_VelScaleShift6, d7
    bra.w  Projectile_SetVelocityFromAngle

/*
 * Point projectileTargetRecord at the owner's target cursor, retargeting first
 * if the named record has left ObjectCollisionList2 - bit 5 of
 * recCollisionMembership is its membership flag, so target acquisition and
 * target loss are the same test read twice.
 */
PlayerProjectile_HomingChain_AcquireTarget:
    movea.w  projectileOwnerRecord(a5), a0
    movea.w  playerWeaponTargetCursor(a0), a1
    btst  #ProjectileTarget_MembershipBit, recCollisionMembership(a1)
    bne.opt  PlayerProjectile_HomingChain_UseCurrentTarget
    bsr.w  Projectile_RetargetToNextListedRecord
PlayerProjectile_HomingChain_UseCurrentTarget:
    move.w  playerWeaponTargetCursor(a0), projectileTargetRecord(a5)
    rts

/*
 * Steering for the chain head: the top three bits of the angle select one of
 * eight rules, each of which decides from the sign of the X and Y difference to
 * the target whether to add or subtract a quarter turn, or hold.  The result is
 * coarse eight-way pursuit rather than a rate-limited turn.  A1 is the target.
 */
PlayerProjectile_HomingChain_ApplyTurnPolicyForOctant:
    movea.w  projectileTargetRecord(a5), a1
    move.b  projectileAimAngle(a5), d0
    andi.w  #0xe0, d0
    asr.w  #0x3, d0
    movea.l  PlayerProjectile_HomingChain_TurnPolicyByOctant(pc, d0.w), a0
    jmp  (a0)

/*
 * Eight steering rules, one per octant of the head's current angle, and the
 * table is what makes the design legible: the four even octants - the ones
 * centred on an axis - get a gated rule and the four odd ones a diagonal rule,
 * alternating all the way round.  Within each group the entries pair up as
 * mirror images four apart, so octant n and octant n+4 run the same test with
 * the sense reversed.  The routines below are in a different physical order,
 * which is why the pattern is only visible here.
 */
PlayerProjectile_HomingChain_TurnPolicyByOctant:
    .4byte  PlayerProjectile_HomingChain_TurnPolicy_GateXThenY /* angle $00..$1F */
    .4byte  PlayerProjectile_HomingChain_TurnPolicy_DiagonalTowardTarget /* angle $20..$3F */
    .4byte  PlayerProjectile_HomingChain_TurnPolicy_GateYThenX /* angle $40..$5F */
    .4byte  PlayerProjectile_HomingChain_TurnPolicy_DiagonalMirrorX /* angle $60..$7F */
    .4byte  PlayerProjectile_HomingChain_TurnPolicy_GateXThenYMirrored /* angle $80..$9F */
    .4byte  PlayerProjectile_HomingChain_TurnPolicy_DiagonalAwayFromTarget /* angle $A0..$BF */
    .4byte  PlayerProjectile_HomingChain_TurnPolicy_GateYThenXMirrored /* angle $C0..$DF */
    .4byte  PlayerProjectile_HomingChain_TurnPolicy_DiagonalMirrorY /* angle $E0..$FF */

/*
 * The two primitives every policy below ends in.  They are placed ahead of their
 * callers so the gated policies can reach them with `bra.s`, which is why the
 * region opens on them rather than on a policy.
 */
PlayerProjectile_HomingChain_TurnPolicy_AddQuarter:
    addi.w  #0x4000, projectileAimAngle(a5)
    rts
PlayerProjectile_HomingChain_TurnPolicy_SubQuarter:
    subi.w  #0x4000, projectileAimAngle(a5)
    rts

/*
 * Four gated policies: check one axis, return unchanged if the shot is already on
 * the correct side of the target, otherwise turn according to the other axis.
 * The mirrored variants swap which side counts as "correct".
 */
PlayerProjectile_HomingChain_TurnPolicy_GateXThenY:
    move.w  recScreenX(a5), d0
    cmp.w  recScreenX(a1), d0
    blt.opt  PlayerProjectile_HomingChain_GateXThenY_NoTurn
    move.w  recScreenY(a5), d0
    cmp.w  recScreenY(a1), d0
    bgt.s  PlayerProjectile_HomingChain_TurnPolicy_SubQuarter
    bra.s  PlayerProjectile_HomingChain_TurnPolicy_AddQuarter
PlayerProjectile_HomingChain_GateXThenY_NoTurn:
    rts
PlayerProjectile_HomingChain_TurnPolicy_GateXThenYMirrored:
    move.w  recScreenX(a5), d0
    cmp.w  recScreenX(a1), d0
    bgt.opt  PlayerProjectile_HomingChain_GateXThenYMirrored_NoTurn
    move.w  recScreenY(a5), d0
    cmp.w  recScreenY(a1), d0
    bgt.s  PlayerProjectile_HomingChain_TurnPolicy_AddQuarter
    bra.s  PlayerProjectile_HomingChain_TurnPolicy_SubQuarter
PlayerProjectile_HomingChain_GateXThenYMirrored_NoTurn:
    rts
PlayerProjectile_HomingChain_TurnPolicy_GateYThenX:
    move.w  recScreenY(a5), d0
    cmp.w  recScreenY(a1), d0
    blt.opt  PlayerProjectile_HomingChain_GateYThenX_NoTurn
    move.w  recScreenX(a5), d0
    cmp.w  recScreenX(a1), d0
    bgt.s  PlayerProjectile_HomingChain_TurnPolicy_AddQuarter
    bra.s  PlayerProjectile_HomingChain_TurnPolicy_SubQuarter
PlayerProjectile_HomingChain_GateYThenX_NoTurn:
    rts
PlayerProjectile_HomingChain_TurnPolicy_GateYThenXMirrored:
    move.w  recScreenY(a5), d0
    cmp.w  recScreenY(a1), d0
    bgt.opt  PlayerProjectile_HomingChain_GateYThenXMirrored_NoTurn
    move.w  recScreenX(a5), d0
    cmp.w  recScreenX(a1), d0
    bgt.s  PlayerProjectile_HomingChain_TurnPolicy_SubQuarter
    bra.s  PlayerProjectile_HomingChain_TurnPolicy_AddQuarter
PlayerProjectile_HomingChain_GateYThenXMirrored_NoTurn:
    rts

/*
 * Four diagonal policies: compare the two axis distances and turn toward the
 * larger, with `add.w d0, d1` acting as the quadrant test that decides whether to
 * turn at all.  The four differ only in which of the two subtractions is
 * reversed, which is what makes them the diagonal octants' mirror images.
 */
PlayerProjectile_HomingChain_TurnPolicy_DiagonalTowardTarget:
    move.w  recScreenX(a1), d0
    sub.w  recScreenX(a5), d0
    move.w  d0, d2
    bpl.opt  PlayerProjectile_HomingChain_DiagonalTowardTarget_AfterAbsX
    neg.w  d2
PlayerProjectile_HomingChain_DiagonalTowardTarget_AfterAbsX:
    move.w  recScreenY(a1), d1
    sub.w  recScreenY(a5), d1
    move.w  d1, d3
    bpl.opt  PlayerProjectile_HomingChain_DiagonalTowardTarget_AfterAbsY
    neg.w  d3
PlayerProjectile_HomingChain_DiagonalTowardTarget_AfterAbsY:
    add.w  d0, d1
    bpl.opt  PlayerProjectile_HomingChain_DiagonalTowardTarget_NoTurn
    cmp.w  d2, d3
    bgt.w  PlayerProjectile_HomingChain_TurnPolicy_SubQuarter
    bra.w  PlayerProjectile_HomingChain_TurnPolicy_AddQuarter
PlayerProjectile_HomingChain_DiagonalTowardTarget_NoTurn:
    rts
PlayerProjectile_HomingChain_TurnPolicy_DiagonalMirrorX:
    move.w  recScreenX(a5), d0
    sub.w  recScreenX(a1), d0
    move.w  d0, d2
    bpl.opt  PlayerProjectile_HomingChain_DiagonalMirrorX_AfterAbsX
    neg.w  d2
PlayerProjectile_HomingChain_DiagonalMirrorX_AfterAbsX:
    move.w  recScreenY(a1), d1
    sub.w  recScreenY(a5), d1
    move.w  d1, d3
    bpl.opt  PlayerProjectile_HomingChain_DiagonalMirrorX_AfterAbsY
    neg.w  d3
PlayerProjectile_HomingChain_DiagonalMirrorX_AfterAbsY:
    add.w  d0, d1
    bpl.opt  PlayerProjectile_HomingChain_DiagonalMirrorX_NoTurn
    cmp.w  d2, d3
    bgt.w  PlayerProjectile_HomingChain_TurnPolicy_AddQuarter
    bra.w  PlayerProjectile_HomingChain_TurnPolicy_SubQuarter
PlayerProjectile_HomingChain_DiagonalMirrorX_NoTurn:
    rts
PlayerProjectile_HomingChain_TurnPolicy_DiagonalAwayFromTarget:
    move.w  recScreenX(a5), d0
    sub.w  recScreenX(a1), d0
    move.w  d0, d2
    bpl.opt  PlayerProjectile_HomingChain_DiagonalAwayFromTarget_AfterAbsX
    neg.w  d2
PlayerProjectile_HomingChain_DiagonalAwayFromTarget_AfterAbsX:
    move.w  recScreenY(a5), d1
    sub.w  recScreenY(a1), d1
    move.w  d1, d3
    bpl.opt  PlayerProjectile_HomingChain_DiagonalAwayFromTarget_AfterAbsY
    neg.w  d3
PlayerProjectile_HomingChain_DiagonalAwayFromTarget_AfterAbsY:
    add.w  d0, d1
    bpl.opt  PlayerProjectile_HomingChain_DiagonalAwayFromTarget_NoTurn
    cmp.w  d2, d3
    bgt.w  PlayerProjectile_HomingChain_TurnPolicy_SubQuarter
    bra.w  PlayerProjectile_HomingChain_TurnPolicy_AddQuarter
PlayerProjectile_HomingChain_DiagonalAwayFromTarget_NoTurn:
    rts
PlayerProjectile_HomingChain_TurnPolicy_DiagonalMirrorY:
    move.w  recScreenX(a1), d0
    sub.w  recScreenX(a5), d0
    move.w  d0, d2
    bpl.opt  PlayerProjectile_HomingChain_DiagonalMirrorY_AfterAbsX
    neg.w  d2
PlayerProjectile_HomingChain_DiagonalMirrorY_AfterAbsX:
    move.w  recScreenY(a5), d1
    sub.w  recScreenY(a1), d1
    move.w  d1, d3
    bpl.opt  PlayerProjectile_HomingChain_DiagonalMirrorY_AfterAbsY
    neg.w  d3
PlayerProjectile_HomingChain_DiagonalMirrorY_AfterAbsY:
    add.w  d0, d1
    bpl.opt  PlayerProjectile_HomingChain_DiagonalMirrorY_NoTurn
    cmp.w  d2, d3
    bgt.w  PlayerProjectile_HomingChain_TurnPolicy_AddQuarter
    bra.w  PlayerProjectile_HomingChain_TurnPolicy_SubQuarter
PlayerProjectile_HomingChain_DiagonalMirrorY_NoTurn:
    rts

/*
 * Type $015C is $0158's two-list cousin: it reaches out of the muzzle the same
 * way, $20 per frame, but registers in both collision lists
 * (Projectile_ApplyCollisionClassPair, bounds in $28 as well as $2C) and retires
 * at a hard reach limit of $100 instead of converting to free flight.
 * @input A5 Lightning+Flame projectile constructed by player_weapon_system
 * @trash D0 D1 D2 D3 D4 D5 D6 D7 A0 A1 A2 A3 A4
 * @effect Record fields and owner path/target RAM; common handler contract above
 */
PlayerProjectile_ReachingPair_Update:
    bsr.w  Projectile_SpawnContactMark
    move.w  projectilePhase(a5), d0
    bne.opt  PlayerProjectile_ReachingPair_ExtendUntilRelease
    move.w  #(RecControl_RenderEnabled|RecControl_ApplyMotionX|RecControl_ApplyMotionY|RecControl_CullOutsideExtendedBounds|0x40), recRenderState(a5)
    bsr.w  Projectile_DamageFromSetting_ReachingPair
    move.l  #RecBounds(-8, 8, -8, 8), recSecondaryBoundsLocalTop(a5)
    move.l  #RecBounds(-10, 10, -10, 10), recPrimaryBoundsLocalTop(a5)
    bsr.w  Projectile_SelectOwnerRecord
    clr.l  recMotionX(a5)
    clr.l  recMotionY(a5)
    move.w  #ReachingShotPhase_Extending, projectilePhase(a5)
PlayerProjectile_ReachingPair_ExtendUntilRelease:
    bsr.w  Projectile_ApplyCollisionClassPair
    movea.w  projectileOwnerRecord(a5), a0
    btst  #PlayerAttack_SustainedFireBit, playerAttackFlags(a0)
    beq.w  Projectile_RetireOffScreen
    cmpi.w  #0x100, ProjectileReachDistance(a5)
    bge.w  Projectile_RetireOffScreen
    move.w  playerWeaponAimAngle(a0), projectileAimAngle(a5)
    move.w  ProjectileReachDistance(a5), d0
    bsr.w  Projectile_PlaceAtOwnerMuzzleWithReach
    bsr.w  Projectile_SelectMappingFromAngle32
    bsr.w  Projectile_InheritOwnerPriorityBit
    addi.w  #0x20, ProjectileReachDistance(a5)
    rts

/*
 * Lightning+Lightning retains the same $40 reach step and damage row as
 * Lightning. This copy places before selecting mapping; the other selects
 * mapping before placing. Keep both original instruction sequences.
 * @input A5 Lightning+Lightning projectile constructed by player_weapon_system
 * @trash D0 D1 D2 D3 D4 D5 D6 D7 A0 A1 A2 A3 A4
 * @effect Record fields and owner path/target RAM; common handler contract above
 */
PlayerProjectile_ReachingShotVariant_Update:
    bsr.w  Projectile_SpawnContactMark
    move.w  projectilePhase(a5), d0
    subq.w  #ReachingShotPhase_Extending, d0
    beq.opt  PlayerProjectile_ReachingShotVariant_ExtendWhileFiring
    bpl.opt  PlayerProjectile_ReachingShotVariant_FlyAfterRelease
    bsr.w  Projectile_DamageFromSetting_ReachingFamily
    move.l  #RecBounds(-4, 4, -4, 4), recSecondaryBoundsLocalTop(a5)
    bsr.w  Projectile_SelectOwnerRecord
    move.w  #(RecControl_RenderEnabled|RecControl_CullOutsideExtendedBounds|0x40), recRenderState(a5)
    move.w  #ReachingShotPhase_Extending, projectilePhase(a5)
PlayerProjectile_ReachingShotVariant_ExtendWhileFiring:
    bsr.w  Projectile_ApplyCollisionClassSingle
    movea.w  projectileOwnerRecord(a5), a0
    btst  #PlayerAttack_SustainedFireBit, playerAttackFlags(a0)
    beq.opt  PlayerProjectile_ReachingShotVariant_ReleaseIntoFlight
    move.w  playerWeaponAimAngle(a0), projectileAimAngle(a5)
    move.w  ProjectileReachDistance(a5), d0
    bsr.w  Projectile_PlaceAtOwnerMuzzleWithReach
    bsr.w  Projectile_SelectMappingFromAngle32
    bsr.w  Projectile_InheritOwnerPriorityBit
    addi.w  #0x40, ProjectileReachDistance(a5)
    rts
PlayerProjectile_ReachingShotVariant_ReleaseIntoFlight:
    move.w  #(RecControl_RenderEnabled|RecControl_ApplyMotionX|RecControl_ApplyMotionY|0x40), recRenderState(a5)
    moveq  #Proj_VelScaleShift6, d7
    bsr.w  Projectile_SetVelocityFromAngle
    move.w  #ReachingShotPhase_Released, projectilePhase(a5)
PlayerProjectile_ReachingShotVariant_FlyAfterRelease:
    bsr.w  Projectile_ApplyCollisionClassSingle
    bsr.w  Projectile_InheritOwnerPriorityBit
    move.w  recScreenX(a5), d0
    subi.w  #ProjectileScreen_Origin, d0
    cmpi.w  #ProjectileScreen_Width, d0
    bhi.w  Projectile_RetireOffScreen
    move.w  recScreenY(a5), d0
    subi.w  #ProjectileScreen_Origin, d0
    cmpi.w  #ProjectileScreen_Height, d0
    bhi.w  Projectile_RetireOffScreen
    rts

/*
 * Type $0160 is the free-flying member of the $0158 family: it takes the owner's
 * aim once, picks a 32-direction frame and never steers.
 * @input A5 Force+Lightning projectile constructed by player_weapon_system
 * @trash D0 D1 D2 D3 D4 D5 D6 D7 A0 A1 A2 A3 A4
 * @effect Record fields and owner path/target RAM; common handler contract above
 */
PlayerProjectile_FreeFlyingDirectionalShot_Update:
    bsr.w  Projectile_SpawnContactMark
    move.w  projectilePhase(a5), d0
    bne.opt  PlayerProjectile_FreeFlyingDirectionalShot_FlyAndCheckBounds
    move.w  #(RecControl_RenderEnabled|RecControl_ApplyMotionX|RecControl_ApplyMotionY|0x40), recRenderState(a5)
    bsr.w  Projectile_DamageFromSetting_ReachingFamily
    move.l  #RecBounds(-4, 4, -4, 4), recSecondaryBoundsLocalTop(a5)
    bsr.w  Projectile_SelectOwnerRecord
    move.w  playerWeaponAimAngle(a0), projectileAimAngle(a5)
    bsr.w  Projectile_PlaceAtOwnerMuzzle
    moveq  #Proj_VelScaleShift6, d7
    bsr.w  Projectile_SetVelocityFromAngle
    bsr.opt  Projectile_SelectMappingFromAngle32
    move.w  #ProjectilePhase_Flight, projectilePhase(a5)
PlayerProjectile_FreeFlyingDirectionalShot_FlyAndCheckBounds:
    bsr.w  Projectile_ApplyCollisionClassSingle
    bsr.w  Projectile_InheritOwnerPriorityBit
    move.w  recScreenX(a5), d0
    subi.w  #ProjectileScreen_Origin, d0
    cmpi.w  #ProjectileScreen_Width, d0
    bhi.w  Projectile_RetireOffScreen
    move.w  recScreenY(a5), d0
    subi.w  #ProjectileScreen_Origin, d0
    cmpi.w  #ProjectileScreen_Height, d0
    bhi.w  Projectile_RetireOffScreen
    rts

/*
 * Projectile_SelectMappingFromAngle16 at twice the resolution: five bits of angle
 * instead of four, same six-byte stride arithmetic.
 * @input A5 projectile with angle word
 * @trash D0 D1 A0
 * @effect Direct size/delay/X/Y payload and tile word; no script advance
 */
Projectile_SelectMappingFromAngle32:
    move.b  projectileAimAngle(a5), d0
    andi.w  #0xf8, d0
    lsr.w  #0x1, d0
    move.w  d0, d1
    lsr.w  #0x1, d1
    add.w  d1, d0
    lea.l  Projectile_MappingByAngle32(pc, d0.w), a0
    move.l  (a0)+, recSingleSpriteSizeAndLink(a5)
    move.w  (a0), recTileAttributes(a5)
    rts

/*
 * One frame per 32nd of a turn, copied wholesale the same way.  Here the
 * sprite size and the centring offsets change around the circle as well, since
 * a diagonal streak needs a different bounding box from a horizontal one - but
 * the tile numbers still only cover a quarter turn ($48A..$4AB) and the other
 * three quadrants are the flip bits, so the eight directions of each quadrant
 * read as one group of eight geometries with a shared flip.
 */
Projectile_MappingByAngle32:
    .byte  0x08,0x00,0xFF,0xFE /* direction 00 of 32, 3x1 at -1,-2, per frame */
    .2byte  0x648A /* tile $48A, pal 3 */
    .byte  0x08,0x00,0xFF,0xFF /* direction 01 of 32, 3x1 at -1,-1, per frame */
    .2byte  0x648D /* tile $48D, pal 3 */
    .byte  0x09,0x00,0xFF,0xFF /* direction 02 of 32, 3x2 at -1,-1, per frame */
    .2byte  0x6490 /* tile $490, pal 3 */
    .byte  0x05,0x00,0xFF,0xFF /* direction 03 of 32, 2x2 at -1,-1, per frame */
    .2byte  0x6496 /* tile $496, pal 3 */
    .byte  0x05,0x00,0xFF,0xFF /* direction 04 of 32, 2x2 at -1,-1, per frame */
    .2byte  0x649A /* tile $49A, pal 3 */
    .byte  0x05,0x00,0xFF,0xFF /* direction 05 of 32, 2x2 at -1,-1, per frame */
    .2byte  0x649E /* tile $49E, pal 3 */
    .byte  0x06,0x00,0xFF,0xFF /* direction 06 of 32, 2x3 at -1,-1, per frame */
    .2byte  0x64A2 /* tile $4A2, pal 3 */
    .byte  0x02,0x00,0xFF,0xFF /* direction 07 of 32, 1x3 at -1,-1, per frame */
    .2byte  0x64A8 /* tile $4A8, pal 3 */
    .byte  0x02,0x00,0xFE,0xFF /* direction 08 of 32, 1x3 at -2,-1, per frame */
    .2byte  0x64AB /* tile $4AB, pal 3 */
    .byte  0x02,0x00,0xF8,0xFF /* direction 09 of 32, 1x3 at -8,-1, per frame */
    .2byte  0x6CA8 /* tile $4A8, pal 3, Hflip */
    .byte  0x06,0x00,0xF0,0xFF /* direction 0A of 32, 2x3 at -16,-1, per frame */
    .2byte  0x6CA2 /* tile $4A2, pal 3, Hflip */
    .byte  0x05,0x00,0xF0,0xFF /* direction 0B of 32, 2x2 at -16,-1, per frame */
    .2byte  0x6C9E /* tile $49E, pal 3, Hflip */
    .byte  0x05,0x00,0xF0,0xFF /* direction 0C of 32, 2x2 at -16,-1, per frame */
    .2byte  0x6C9A /* tile $49A, pal 3, Hflip */
    .byte  0x05,0x00,0xF0,0xFF /* direction 0D of 32, 2x2 at -16,-1, per frame */
    .2byte  0x6C96 /* tile $496, pal 3, Hflip */
    .byte  0x09,0x00,0xE8,0xFF /* direction 0E of 32, 3x2 at -24,-1, per frame */
    .2byte  0x6C90 /* tile $490, pal 3, Hflip */
    .byte  0x08,0x00,0xE8,0xFF /* direction 0F of 32, 3x1 at -24,-1, per frame */
    .2byte  0x6C8D /* tile $48D, pal 3, Hflip */
    .byte  0x08,0x00,0xE8,0xFE /* direction 10 of 32, 3x1 at -24,-2, per frame */
    .2byte  0x6C8A /* tile $48A, pal 3, Hflip */
    .byte  0x08,0x00,0xE8,0xF8 /* direction 11 of 32, 3x1 at -24,-8, per frame */
    .2byte  0x7C8D /* tile $48D, pal 3, VHflip */
    .byte  0x09,0x00,0xE8,0xF0 /* direction 12 of 32, 3x2 at -24,-16, per frame */
    .2byte  0x7C90 /* tile $490, pal 3, VHflip */
    .byte  0x05,0x00,0xF0,0xF0 /* direction 13 of 32, 2x2 at -16,-16, per frame */
    .2byte  0x7C96 /* tile $496, pal 3, VHflip */
    .byte  0x05,0x00,0xF0,0xF0 /* direction 14 of 32, 2x2 at -16,-16, per frame */
    .2byte  0x7C9A /* tile $49A, pal 3, VHflip */
    .byte  0x05,0x00,0xF0,0xF0 /* direction 15 of 32, 2x2 at -16,-16, per frame */
    .2byte  0x7C9E /* tile $49E, pal 3, VHflip */
    .byte  0x06,0x00,0xF0,0xE8 /* direction 16 of 32, 2x3 at -16,-24, per frame */
    .2byte  0x7CA2 /* tile $4A2, pal 3, VHflip */
    .byte  0x02,0x00,0xF8,0xE8 /* direction 17 of 32, 1x3 at -8,-24, per frame */
    .2byte  0x7CA8 /* tile $4A8, pal 3, VHflip */
    .byte  0x02,0x00,0xFE,0xE8 /* direction 18 of 32, 1x3 at -2,-24, per frame */
    .2byte  0x74AB /* tile $4AB, pal 3, Vflip */
    .byte  0x02,0x00,0xFF,0xE8 /* direction 19 of 32, 1x3 at -1,-24, per frame */
    .2byte  0x74A8 /* tile $4A8, pal 3, Vflip */
    .byte  0x06,0x00,0xFF,0xE8 /* direction 1A of 32, 2x3 at -1,-24, per frame */
    .2byte  0x74A2 /* tile $4A2, pal 3, Vflip */
    .byte  0x05,0x00,0xFF,0xF0 /* direction 1B of 32, 2x2 at -1,-16, per frame */
    .2byte  0x749E /* tile $49E, pal 3, Vflip */
    .byte  0x05,0x00,0xFF,0xF0 /* direction 1C of 32, 2x2 at -1,-16, per frame */
    .2byte  0x749A /* tile $49A, pal 3, Vflip */
    .byte  0x05,0x00,0xFF,0xF0 /* direction 1D of 32, 2x2 at -1,-16, per frame */
    .2byte  0x7496 /* tile $496, pal 3, Vflip */
    .byte  0x09,0x00,0xFF,0xF0 /* direction 1E of 32, 3x2 at -1,-16, per frame */
    .2byte  0x7490 /* tile $490, pal 3, Vflip */
    .byte  0x08,0x00,0xFF,0xF8 /* direction 1F of 32, 3x1 at -1,-8, per frame */
    .2byte  0x748D /* tile $48D, pal 3, Vflip */

/*
 * Type $0178 is a chain whose links are drawn from the owner's per-frame muzzle
 * geometry rather than from an angle. projectileChainIndex zero is the head,
 * which writes the muzzle position into the ring, and nonzero is a segment that
 * reads the slot selected by projectilePathOffset. The same word's
 * projectileSizeClass view selects the link's size, so a chain tapers or
 * thickens purely by index.
 *
 * The map-contact branch is the interesting part: on contact it clears the ring
 * slot it was replaying, per axis according to the class bits in D1, so the chain
 * is cut at the point of contact instead of the whole chain dying.
 * @input A5 Flame projectile constructed by player_weapon_system
 * @trash D0 D1 D2 D3 D4 D5 D6 D7 A0 A1 A2 A3 A4
 * @effect Record fields and owner path/target RAM; common handler contract above
 */
PlayerProjectile_HeldChain_Update:
    bsr.w  Projectile_SpawnContactMark
    move.w  projectilePhase(a5), d0
    bne.opt  PlayerProjectile_HeldChain_FireHeldChainFlight
    bsr.w  Projectile_SelectOwnerRecord
    move.w  #(RecControl_RenderEnabled|0x40), recRenderState(a5)
    clr.b  recMappingAdvanceTimer(a5)
    clr.w  recMappingDescriptorOffset(a5)
    bsr.w  PlayerProjectile_HeldChain_BoundsAndDamageBySize
    move.w  #ChainPhase_Attached, projectilePhase(a5)
PlayerProjectile_HeldChain_FireHeldChainFlight:
    bsr.w  Projectile_ApplyCollisionClassSingle
    movea.w  projectileOwnerRecord(a5), a0
    btst  #PlayerAttack_SustainedFireBit, playerAttackFlags(a0)
    beq.w  Projectile_RetireOffScreen
    bsr.w  Projectile_AdvanceMappingBySize
    bsr.w  Projectile_InheritOwnerPriorityBit
    bsr.opt  Projectile_ExchangeChainSampleWords
    jsr  MapCollision_QueryClass.l
    beq.opt  PlayerProjectile_HeldChain_ReturnAfterContactSampleClear
    movea.w  projectileOwnerRecord(a5), a0
    move.w  playerWeaponPathProgress(a0), d2
    lea.l  playerFlamePathSamples(a0), a0
    sub.w  projectilePathOffset(a5), d2
    andi.w  #FlamePathSample_RingMask, d2
    btst  #0x0, d1
    beq.opt  PlayerProjectile_HeldChain_CheckSecondContactSampleWord
    clr.w  FlamePathSample_DeltaX(a0, d2.w)
PlayerProjectile_HeldChain_CheckSecondContactSampleWord:
    btst  #0x1, d1
    beq.opt  PlayerProjectile_HeldChain_ReturnAfterContactSampleClear
    clr.w  FlamePathSample_DeltaY(a0, d2.w)
PlayerProjectile_HeldChain_ReturnAfterContactSampleClear:
    rts

/*
 * Flame head seeds the current slot POSITION from the owner muzzle, scaled
 * left four bits; the weapon pass separately integrates/refreshes the delta
 * words. Segments read positions at owner cursor minus their delay (16 slots).
 * @input A5 Flame/Flame+Flame record with valid owner and constructor delay
 * @trash D0 D1 D2 D3 A0 A1
 * @effect Integer X/Y only; fractions survive; head writes two position words
 */
Projectile_ExchangeChainSampleWords:
    movea.w  projectileOwnerRecord(a5), a0
    lea.l  playerFlamePathSamples(a0), a1
    move.w  playerWeaponPathProgress(a0), d2
    tst.w  projectileChainIndex(a5)
    bne.opt  Projectile_ExchangeChainSampleWords_ReadSegment
    move.w  playerFrameOffsetX(a0), d3
    add.w  recScreenX(a0), d3
    move.w  d3, d0
    move.w  d0, recScreenX(a5)
    asl.w  #0x4, d3
    move.w  d3, FlamePathSample_PositionX(a1, d2.w)
    move.w  playerFrameOffsetY(a0), d3
    add.w  recScreenY(a0), d3
    move.w  d3, d1
    move.w  d1, recScreenY(a5)
    asl.w  #0x4, d3
    move.w  d3, FlamePathSample_PositionY(a1, d2.w)
    rts
Projectile_ExchangeChainSampleWords_ReadSegment:
    sub.w  projectilePathOffset(a5), d2
    andi.w  #FlamePathSample_RingMask, d2
    move.w  FlamePathSample_PositionX(a1, d2.w), d0
    asr.w  #0x4, d0
    move.w  d0, recScreenX(a5)
    move.w  FlamePathSample_PositionY(a1, d2.w), d1
    asr.w  #0x4, d1
    move.w  d1, recScreenY(a5)
    rts

/*
 * Select one of eight link-size scripts; share the record timer/cursor across
 * size changes rather than restarting animation.
 * @input A5 projectile; projectileSizeClass 0..7
 * @trash D0 D1 A0
 * @effect Appearance payload/timer/cursor/tile word; no hardware submission
 */
Projectile_AdvanceMappingBySize:
    move.w  projectileSizeClass(a5), d0
    asl.w  #0x2, d0
    movea.l  Projectile_MappingScriptBySize(pc, d0.w), a0
    jmp  SpriteMapping_AdvanceReplaceTile.l

/*
 * Eight size classes onto three scripts, so a chain's links thicken toward
 * its far end: links 0 and 1 small, link 2 medium, links 3 upward large.
 */
Projectile_MappingScriptBySize:
    .4byte  Projectile_MappingScriptSmall /* size class 0 */
    .4byte  Projectile_MappingScriptSmall /* size class 1 */
    .4byte  Projectile_MappingScriptMedium /* size class 2 */
    .4byte  Projectile_MappingScriptLarge /* size class 3 */
    .4byte  Projectile_MappingScriptLarge /* size class 4 */
    .4byte  Projectile_MappingScriptLarge /* size class 5 */
    .4byte  Projectile_MappingScriptLarge /* size class 6 */
    .4byte  Projectile_MappingScriptLarge /* size class 7 */

/*
 * The three sized scripts, four frames each and each looping forever.  Size
 * shows in all three fields at once: the sprite size byte, the centring offset
 * and the tile number all step together.
 */
Projectile_MappingScriptSmall:
    .byte  0x00,0x02,0xFC,0xFC /* 1x1 at -4,-4, 2 frames */
    .2byte  0x1569 /* tile $569, pal 0, Vflip */
    .byte  0x00,0x02,0xFC,0xFC
    .2byte  0x1568 /* tile $568, pal 0, Vflip */
    .byte  0x00,0x02,0xFC,0xFC
    .2byte  0x0568 /* tile $568, pal 0 */
    .byte  0x00,0x02,0xFC,0xFC
    .2byte  0x0569 /* tile $569, pal 0 */
    .4byte  0xFFFF0000 /* loop to offset $0 */
Projectile_MappingScriptMedium:
    .byte  0x05,0x02,0xF8,0xF8 /* 2x2 at -8,-8, 2 frames */
    .2byte  0x156E /* tile $56E, pal 0, Vflip */
    .byte  0x05,0x02,0xF8,0xF8
    .2byte  0x156A /* tile $56A, pal 0, Vflip */
    .byte  0x05,0x02,0xF8,0xF8
    .2byte  0x056A /* tile $56A, pal 0 */
    .byte  0x05,0x02,0xF8,0xF8
    .2byte  0x056E /* tile $56E, pal 0 */
    .4byte  0xFFFF0000 /* loop to offset $0 */
Projectile_MappingScriptLarge:
    .byte  0x0A,0x02,0xF4,0xF4 /* 3x3 at -12,-12, 2 frames */
    .2byte  0x157B /* tile $57B, pal 0, Vflip */
    .byte  0x0A,0x02,0xF4,0xF4
    .2byte  0x1572 /* tile $572, pal 0, Vflip */
    .byte  0x0A,0x02,0xF4,0xF4
    .2byte  0x0572 /* tile $572, pal 0 */
    .byte  0x0A,0x02,0xF4,0xF4
    .2byte  0x057B /* tile $57B, pal 0 */
    .4byte  0xFFFF0000 /* loop to offset $0 */

/*
 * Type $017C is $0178 that survives release.  Attached, it behaves exactly like
 * $0178.  On release it reads the two DELTA words, not the position words, from
 * its delayed ring slot. Sign-preserving conversion makes a 16.16 velocity - and then
 * grows its size class by one per frame, clamped at 7, while flying free.
 * @input A5 Flame+Flame projectile constructed by player_weapon_system
 * @trash D0 D1 D2 D3 D4 D5 D6 D7 A0 A1 A2 A3 A4
 * @effect Record fields and owner path/target RAM; common handler contract above
 */
PlayerProjectile_ReleasingChain_Update:
    bsr.w  Projectile_SpawnContactMark
    move.w  projectilePhase(a5), d0
    subq.w  #ChainPhase_Attached, d0
    beq.opt  PlayerProjectile_ReleasingChain_FireHeldChainFlight
    bpl.w  PlayerProjectile_ReleasingChain_FlyAfterRelease
    bsr.w  Projectile_SelectOwnerRecord
    move.w  #(RecControl_RenderEnabled|0x40), recRenderState(a5)
    clr.b  recMappingAdvanceTimer(a5)
    clr.w  recMappingDescriptorOffset(a5)
    bsr.w  PlayerProjectile_ReleasingChain_BoundsAndDamageBySize
    move.w  #ChainPhase_Attached, projectilePhase(a5)
PlayerProjectile_ReleasingChain_FireHeldChainFlight:
    bsr.w  Projectile_ApplyCollisionClassSingle
    movea.w  projectileOwnerRecord(a5), a0
    btst  #PlayerAttack_SustainedFireBit, playerAttackFlags(a0)
    beq.opt  PlayerProjectile_ReleasingChain_ReleaseIntoFlight
    bsr.w  Projectile_AdvanceMappingBySize
    bsr.w  Projectile_InheritOwnerPriorityBit
    bsr.w  Projectile_ExchangeChainSampleWords
    jsr  MapCollision_QueryClass.l
    beq.opt  PlayerProjectile_ReleasingChain_ReturnAfterContactSampleClear
    movea.w  projectileOwnerRecord(a5), a0
    move.w  playerWeaponPathProgress(a0), d2
    lea.l  playerFlamePathSamples(a0), a0
    sub.w  projectilePathOffset(a5), d2
    andi.w  #FlamePathSample_RingMask, d2
    btst  #0x0, d1
    beq.opt  PlayerProjectile_ReleasingChain_CheckSecondContactSampleWord
    clr.w  FlamePathSample_DeltaX(a0, d2.w)
PlayerProjectile_ReleasingChain_CheckSecondContactSampleWord:
    btst  #0x1, d1
    beq.opt  PlayerProjectile_ReleasingChain_ReturnAfterContactSampleClear
    clr.w  FlamePathSample_DeltaY(a0, d2.w)
PlayerProjectile_ReleasingChain_ReturnAfterContactSampleClear:
    rts
PlayerProjectile_ReleasingChain_ReleaseIntoFlight:
    move.w  #(RecControl_RenderEnabled|RecControl_ApplyMotionX|RecControl_ApplyMotionY|0x40), recRenderState(a5)
    movea.w  projectileOwnerRecord(a5), a0
    move.w  playerWeaponPathProgress(a0), d0
    lea.l  playerFlamePathSamples(a0), a0
    sub.w  projectilePathOffset(a5), d0
    andi.w  #FlamePathSample_RingMask, d0
    move.w  FlamePathSample_DeltaX(a0, d0.w), d1
    or.w  FlamePathSample_DeltaY(a0, d0.w), d1
    beq.w  Projectile_RetireOffScreen
    move.w  FlamePathSample_DeltaX(a0, d0.w), d1
    swap  d1
    clr.w  d1
    asr.l  #0x4, d1
    move.l  d1, recMotionX(a5)
    move.w  FlamePathSample_DeltaY(a0, d0.w), d1
    swap  d1
    clr.w  d1
    asr.l  #0x4, d1
    move.l  d1, recMotionY(a5)
    move.w  #ChainPhase_Released, projectilePhase(a5)
PlayerProjectile_ReleasingChain_FlyAfterRelease:
    bsr.w  Projectile_ApplyCollisionClassSingle
    addq.w  #0x1, projectileSizeClass(a5)
    cmpi.w  #0x8, projectileSizeClass(a5)
    bcs.opt  PlayerProjectile_ReleasingChain_CheckBoundsAndImpact
    move.w  #0x7, projectileSizeClass(a5)
PlayerProjectile_ReleasingChain_CheckBoundsAndImpact:
    bsr.w  PlayerProjectile_ReleasingChain_BoundsAndDamageBySize
    bsr.w  Projectile_AdvanceMappingBySize
    bsr.w  Projectile_InheritOwnerPriorityBit
    move.w  recScreenX(a5), d2
    move.w  d2, d0
    subi.w  #ProjectileScreen_Origin, d2
    cmpi.w  #ProjectileScreen_Width, d2
    bhi.w  Projectile_RetireOffScreen
    move.w  recScreenY(a5), d2
    move.w  d2, d1
    subi.w  #ProjectileScreen_Origin, d2
    cmpi.w  #ProjectileScreen_Height, d2
    bhi.w  Projectile_RetireOffScreen
    btst  #ProjectileCollision_HitBit, recCollisionStatus(a5)
    bne.w  Projectile_RetireOffScreen
    jsr  MapCollision_QueryClass.l
    bne.w  Projectile_RetireOffScreen
    rts

/*
 * Type $0180 is a fused burst. Records of this type come in groups that share
 * one leader named by projectileLeaderRecord; only the record that is its own
 * leader initialises a trajectory, and the rest just watch it. The group waits while the leader is live, in bounds, clear of hits/map and
 * the owner holds the attached-fire flag. Release also detonates the group.
 *
 * Detonation (the burst-expansion phase) takes the leader's position as the burst centre,
 * and projectileBurstStartAngle from each record - whose top two bits also pick
 * the initial frame. Each frame then advances the angle a sixteenth of a turn
 * and places the record on a radius that grows $8 per frame, so the group draws
 * an expanding spiral of debris. It ends at radius $100.
 * @input A5 Force+Flame projectile constructed by player_weapon_system
 * @trash D0 D1 D2 D3 D4 D5 D6 D7 A0 A1 A2 A3 A4
 * @effect Record fields and owner path/target RAM; common handler contract above
 */
PlayerProjectile_FusedBurst_Update:
    bsr.w  Projectile_SpawnContactMark
    move.w  PlayerProjectile_FusedBurst_LifecyclePhase(a5), d0
    subq.w  #0x4, d0
    beq.opt  PlayerProjectile_FusedBurst_LeaderWait
    bpl.w  PlayerProjectile_FusedBurst_BurstExpansion
    bsr.w  Projectile_SelectOwnerRecord
    move.w  #FusedBurst_StateFollower, recRenderState(a5)
    cmpa.w  projectileLeaderRecord(a5), a5
    bne.opt  PlayerProjectile_FusedBurst_TransitionToLeaderWait
    move.w  #FusedBurst_StateLeader, recRenderState(a5)
    bsr.w  Projectile_DamageFromSetting_BasicScatterBurst
    move.l  #RecBounds(-8, 8, -8, 8), recSecondaryBoundsLocalTop(a5)
    move.l  #SingleSprite_Size16x16<<16|SingleSprite_Center16x16, recSingleSpriteSizeAndLink(a5)
    move.w  #Proj_OrbTileAttr, recTileAttributes(a5)
    clr.w  projectileSizeClass(a5)
    movea.w  projectileOwnerRecord(a5), a0
    move.w  playerWeaponAimAngle(a0), projectileAimAngle(a5)
    bsr.w  Projectile_PlaceAtOwnerMuzzle
    moveq  #Proj_VelScaleShift5, d7
    bsr.w  Projectile_SetVelocityFromAngle
PlayerProjectile_FusedBurst_TransitionToLeaderWait:
    move.w  #PlayerProjectile_FusedBurst_Phase_LeaderWait, PlayerProjectile_FusedBurst_LifecyclePhase(a5)
PlayerProjectile_FusedBurst_LeaderWait:
    movea.w  projectileLeaderRecord(a5), a1
    cmpa.w  a1, a5
    bne.opt  PlayerProjectile_FusedBurst_LeaderWait_CheckLeaderStatus
    bsr.w  Projectile_ApplyCollisionClassSingle
    bsr.w  Projectile_InheritOwnerPriorityBit
PlayerProjectile_FusedBurst_LeaderWait_CheckLeaderStatus:
    tst.w  recType(a1)
    beq.w  Projectile_RetireOffScreen
    move.w  recScreenX(a1), d0
    subi.w  #ProjectileScreen_Origin, d0
    cmpi.w  #ProjectileScreen_Width, d0
    bhi.w  Projectile_RetireOffScreen
    move.w  recScreenY(a1), d0
    subi.w  #ProjectileScreen_Origin, d0
    cmpi.w  #ProjectileScreen_Height, d0
    bhi.w  Projectile_RetireOffScreen
    cmpi.w  #FusedBurst_PhaseExpand, PlayerProjectile_FusedBurst_LifecyclePhase(a1)
    beq.opt  PlayerProjectile_FusedBurst_BeginBurstExpansion
    btst  #ProjectileCollision_HitBit, recCollisionStatus(a1)
    bne.opt  PlayerProjectile_FusedBurst_BeginBurstExpansion
    move.w  recScreenX(a1), d0
    move.w  recScreenY(a1), d1
    jsr  MapCollision_QueryClass.l
    bne.opt  PlayerProjectile_FusedBurst_BeginBurstExpansion
    movea.w  projectileOwnerRecord(a5), a0
    btst  #PlayerAttack_SustainedFireBit, playerAttackFlags(a0)
    beq.opt  PlayerProjectile_FusedBurst_BeginBurstExpansion
    rts
PlayerProjectile_FusedBurst_BeginBurstExpansion:
    move.w  #PlayerProjectile_FusedBurst_RenderStateBurst, recRenderState(a5)
    clr.b  recMappingAdvanceTimer(a5)
    move.w  projectileBurstStartAngle(a5), projectileAimAngle(a5)
    move.b  projectileBurstStartAngle(a5), d0
    andi.w  #FusedBurst_QuadrantMask, d0
    lsr.w  #0x4, d0
    move.w  d0, d1
    lsr.w  #0x1, d0
    add.w  d1, d0
    move.w  d0, recMappingDescriptorOffset(a5)
    movea.w  projectileLeaderRecord(a5), a0
    move.w  recScreenX(a0), recScreenX(a5)
/*
 * Type $0180 reuses recMotionX/recMotionY as the stationary burst centre,
 * exposed here as PlayerProjectile_FusedBurst_BurstCenterX/PlayerProjectile_FusedBurst_BurstCenterY.
 */
    move.w  recScreenX(a0), PlayerProjectile_FusedBurst_BurstCenterX(a5)
    move.w  recScreenY(a0), recScreenY(a5)
    move.w  recScreenY(a0), PlayerProjectile_FusedBurst_BurstCenterY(a5)
    clr.w  PlayerProjectile_FusedBurst_BurstRadius(a5)
    clr.w  projectileSizeClass(a5)
    move.w  #FusedBurst_PhaseExpand, PlayerProjectile_FusedBurst_LifecyclePhase(a5)
PlayerProjectile_FusedBurst_BurstExpansion:
    addi.w  #PlayerProjectile_FusedBurst_BurstRadiusStep, PlayerProjectile_FusedBurst_BurstRadius(a5)
    cmpi.w  #PlayerProjectile_FusedBurst_BurstRadiusLimit, PlayerProjectile_FusedBurst_BurstRadius(a5)
    bge.w  Projectile_RetireOffScreen
    bsr.w  Projectile_ApplyCollisionClassSingle
    bsr.opt  PlayerProjectile_FusedBurst_SizeFromFuseProgress
    bsr.w  PlayerProjectile_FusedBurst_BoundsAndDamageBySize
    bsr.opt  PlayerProjectile_FusedBurst_AdvanceSizedMapping
    bsr.w  Projectile_InheritOwnerPriorityBit
    bsr.opt  PlayerProjectile_FusedBurst_PlaceOnRadiusFromAngle
    addi.w  #PlayerProjectile_FusedBurst_BurstAngleStep, projectileAimAngle(a5)
    rts

/*
 * The burst's size class comes from how far the radius has grown, not from a link
 * index: eight steps of the fuse, large for the first five and small after.
 */
PlayerProjectile_FusedBurst_SizeFromFuseProgress:
    move.w  PlayerProjectile_FusedBurst_BurstRadius(a5), d0
    asr.w  #FusedBurst_ProgressShift, d0
    andi.w  #FusedBurst_ProgressMask, d0
    move.w  PlayerProjectile_FusedBurst_SizeByFuseProgress(pc, d0.w), projectileSizeClass(a5)
    rts

/*
 * Eight steps of the burst's fuse onto a size class.  These are byte offsets
 * into the tables below, not indices, which is why they are 4 and 2.
 */
PlayerProjectile_FusedBurst_SizeByFuseProgress:
    .2byte  0x0004,0x0004,0x0004,0x0004,0x0004,0x0002,0x0002,0x0002 /* radius bands: 0/32/64/96/128 -> 4; 160/192/224 -> 2 */

PlayerProjectile_FusedBurst_AdvanceSizedMapping:
    move.w  projectileSizeClass(a5), d0
    add.w  d0, d0
    movea.l  PlayerProjectile_FusedBurst_MappingScriptBySize(pc, d0.w), a0
    jmp  SpriteMapping_AdvanceReplaceTile.l

/*
 * Indexed by twice the size class, so only entries 1 and 2 are ever reached;
 * entry 0 exists because the index arithmetic is a doubling, not a lookup.
 */
PlayerProjectile_FusedBurst_MappingScriptBySize:
    .4byte  Projectile_MappingScriptSmall
    .4byte  Projectile_MappingScriptMedium
    .4byte  Projectile_MappingScriptLarge

/*
 * Place the record at PlayerProjectile_FusedBurst_BurstRadius and angle $6 around the centre kept
 * in PlayerProjectile_FusedBurst_BurstCenterX/PlayerProjectile_FusedBurst_BurstCenterY. This is the only place in
 * the bank where the common motion slots hold a position rather than velocity.
 */
PlayerProjectile_FusedBurst_PlaceOnRadiusFromAngle:
    move.w  PlayerProjectile_FusedBurst_BurstRadius(a5), d1
    move.b  projectileAimAngle(a5), d0
    andi.w  #FusedBurst_AngleByteMask, d0
    lsl.w  #0x1, d0
    lea.l  CosineTable.l, a1
    move.w  (a1, d0.w), d2
    muls.w  d1, d2
    swap  d2
    add.w  PlayerProjectile_FusedBurst_BurstCenterX(a5), d2
    move.w  d2, recScreenX(a5)
    move.w  -TrigWave_QuarterCycleBytes(a1, d0.w), d3
    muls.w  d1, d3
    swap  d3
    add.w  PlayerProjectile_FusedBurst_BurstCenterY(a5), d3
    move.w  d3, recScreenY(a5)
    rts

/*
 * Type $0184 is the chained shot the player steers. Like $0178 it is a head
 * (projectileChainIndex = 0) plus segments that replay the head's ring samples,
 * but the ring
 * format is longword-sized here because the head integrates a real 16.16
 * position, and the head's direction comes from the owner's direction nibble
 * rather than from a target.
 * @input A5 Chaser+Flame projectile constructed by player_weapon_system
 * @trash D0 D1 D2 D3 D4 D5 D6 D7 A0 A1 A2 A3 A4
 * @effect Record fields and owner path/target RAM; common handler contract above
 */
PlayerProjectile_DirectionalChain_Update:
    bsr.w  Projectile_SpawnContactMark
    move.w  projectilePhase(a5), d0
    subq.w  #ChainPhase_Attached, d0
    beq.opt  PlayerProjectile_DirectionalChain_FireHeldSteering
    bpl.opt  PlayerProjectile_DirectionalChain_FlyAfterRelease
    move.w  #(RecControl_RenderEnabled|0x40), recRenderState(a5)
    clr.b  recMappingAdvanceTimer(a5)
    clr.w  recMappingDescriptorOffset(a5)
    /* Type-$0184 clears its private +$48 word; no reader here proves a stronger role. */
    clr.w  0x48(a5)
    clr.w  projectilePathOffset(a5)
    /* Pair collision treats this record as a damage subject through recVitality. */
    clr.w  recVitality(a5)
    bsr.w  PlayerProjectile_DirectionalChain_SelectOriginAndTarget
    bsr.w  PlayerProjectile_DirectionalChain_BoundsAndDamageBySize
    move.w  #ChainPhase_Attached, projectilePhase(a5)
PlayerProjectile_DirectionalChain_FireHeldSteering:
    bsr.w  Projectile_ApplyCollisionClassPair
    movea.w  projectileOwnerRecord(a5), a0
    btst  #PlayerAttack_SustainedFireBit, playerAttackFlags(a0)
    beq.opt  PlayerProjectile_DirectionalChain_ReleaseIntoFlight
    bsr.w  PlayerProjectile_DirectionalChain_AdvanceSizedMapping
    bsr.w  Projectile_InheritOwnerPriorityBit
    bsr.w  Projectile_AdvancePositionWithMapTest
    bsr.w  Projectile_ExchangeChainSampleLongs
    bsr.w  PlayerProjectile_DirectionalChain_SteerByOwnerSelector
    addq.w  #ChainSample_Bytes, projectilePathOffset(a5)
    rts
PlayerProjectile_DirectionalChain_ReleaseIntoFlight:
    moveq  #Proj_VelScaleShift5, d7
    bsr.w  Projectile_SetVelocityFromAngle
    move.w  #ChainPhase_Released, projectilePhase(a5)
PlayerProjectile_DirectionalChain_FlyAfterRelease:
    bsr.w  Projectile_ApplyCollisionClassPair
    bsr.w  PlayerProjectile_DirectionalChain_AdvanceSizedMapping
    bsr.w  Projectile_InheritOwnerPriorityBit
    bsr.w  Projectile_AdvancePosition
    bsr.w  Projectile_ExchangeChainSampleLongs
    addq.w  #ChainSample_Bytes, projectilePathOffset(a5)
    move.w  recScreenX(a5), d2
    move.w  d2, d0
    subi.w  #ProjectileScreen_Origin, d2
    cmpi.w  #ProjectileScreen_Width, d2
    bhi.opt  PlayerProjectile_DirectionalChain_ClearChainSampleAndRetire
    move.w  recScreenY(a5), d2
    move.w  d2, d1
    subi.w  #ProjectileScreen_Origin, d2
    cmpi.w  #ProjectileScreen_Height, d2
    bhi.opt  PlayerProjectile_DirectionalChain_ClearChainSampleAndRetire
    jsr  MapCollision_QueryClass.l
    bne.opt  PlayerProjectile_DirectionalChain_ClearChainSampleAndRetire
    rts

/*
 * A segment just retires; the head clears the NEXT slot because the update already advanced
 * projectilePathOffset. The just-published sample remains; preserve that order.
 */
PlayerProjectile_DirectionalChain_ClearChainSampleAndRetire:
    tst.w  projectileChainIndex(a5)
    bne.w  Projectile_RetireOffScreen
    movea.w  projectileOwnerRecord(a5), a0
    lea.l  playerFlamePathSamples(a0), a1
    move.w  projectilePathOffset(a5), d0
    andi.w  #ChainSample_RingMask, d0
    clr.l  (a1, d0.w)
    clr.l  DirectionalChainSample_Y(a1, d0.w)
    bra.w  Projectile_RetireOffScreen

/*
 * Head-only spawn: start at the owner's muzzle with a zero fraction, take the
 * owner's aim, and acquire a target for the frames where no direction is held.
 */
PlayerProjectile_DirectionalChain_SelectOriginAndTarget:
    bsr.w  Projectile_SelectOwnerRecord
    move.w  projectileChainIndex(a5), d0
    bne.opt  PlayerProjectile_DirectionalChain_SegmentOriginReady
    move.w  recScreenX(a0), d1
    add.w  playerFrameOffsetX(a0), d1
    move.w  d1, recScreenX(a5)
    clr.w  recScreenXFraction(a5)
    move.w  recScreenY(a0), d1
    add.w  playerFrameOffsetY(a0), d1
    move.w  d1, recScreenY(a5)
    clr.w  recScreenYFraction(a5)
    move.w  playerWeaponAimAngle(a0), projectileAimAngle(a5)
    moveq  #Proj_VelScaleShift5, d7
    bsr.w  Projectile_SetVelocityFromAngle
    bsr.w  Projectile_RetargetToNextListedRecord
    move.w  playerWeaponTargetCursor(a0), projectileTargetRecord(a5)
PlayerProjectile_DirectionalChain_SegmentOriginReady:
    rts

/*
 * Head-only steering, and the one place in the bank that reads a control input.
 * The low nibble of $69(owner) is a direction bitfield - bit 0 up, bit 1 down,
 * bit 2 left, bit 3 right, the Mega Drive pad's own bit order - and
 * PlayerProjectile_DirectionalChain_AngleBySelector turns it into an absolute angle.  With no direction
 * held (nibble 0) the shot falls back to homing at $400 per frame.
 */
PlayerProjectile_DirectionalChain_SteerByOwnerSelector:
    move.w  projectileChainIndex(a5), d0
    bne.opt  PlayerProjectile_DirectionalChain_SegmentSkipSteering
    movea.w  projectileOwnerRecord(a5), a0
    move.b  playerHeldInput(a0), d0
    andi.w  #PadButton_DirectionMask, d0
    beq.opt  PlayerProjectile_DirectionalChain_HomeWhenNoDirection
    asl.w  #0x1, d0
    move.w  PlayerProjectile_DirectionalChain_AngleBySelector(pc, d0.w), projectileAimAngle(a5)
    moveq  #Proj_VelScaleShift5, d7
    bra.w  Projectile_SetVelocityFromAngle
PlayerProjectile_DirectionalChain_HomeWhenNoDirection:
    movea.w  projectileTargetRecord(a5), a0
    btst  #ProjectileTarget_MembershipBit, recCollisionMembership(a0)
    bne.opt  PlayerProjectile_DirectionalChain_HomingTowardTarget
    bsr.w  Projectile_RetargetToNextListedRecord
    move.w  playerWeaponTargetCursor(a0), projectileTargetRecord(a5)
PlayerProjectile_DirectionalChain_HomingTowardTarget:
    move.w  #0x400, d7
    bsr.w  Projectile_TurnTowardTargetLimited
    moveq  #Proj_VelScaleShift5, d7
    bra.w  Projectile_SetVelocityFromAngle
PlayerProjectile_DirectionalChain_SegmentSkipSteering:
    rts

/*
 * The owner's direction nibble onto an absolute angle.  The eight reachable
 * entries are the eight compass points with right at angle $0000, and their
 * values are the exact midpoints of their neighbours - which is what confirms
 * the index is a Mega Drive direction bitfield rather than a direction number.
 * The opposing combinations hold zero and the all-clear entry is never read,
 * because PlayerProjectile_DirectionalChain_SteerByOwnerSelector sends nibble 0 down the homing path.
 */
PlayerProjectile_DirectionalChain_AngleBySelector:
    .2byte  0x0000 /* $0: no direction - homing instead */
    .2byte  0xC000 /* $1: up */
    .2byte  0x4000 /* $2: down */
    .2byte  0x0000 /* $3: up+down, opposing directions */
    .2byte  0x8000 /* $4: left */
    .2byte  0xA000 /* $5: up-left */
    .2byte  0x6000 /* $6: down-left */
    .2byte  0x0000 /* $7: left+up+down, opposing directions */
    .2byte  0x0000 /* $8: right */
    .2byte  0xE000 /* $9: up-right */
    .2byte  0x2000 /* $A: down-right */
    .2byte  0x0000 /* $B: right+up+down, opposing directions */
    .2byte  0x0000 /* $C: left+right, opposing directions */
    .2byte  0x0000 /* $D: opposing directions */
    .2byte  0x0000 /* $E: opposing directions */
    .2byte  0x0000 /* $F: opposing directions */

/*
 * Integrate the head's 16.16 position and undo the step if it would enter the
 * map; segments never move themselves.  The variant below skips the map test.
 */
Projectile_AdvancePositionWithMapTest:
    tst.w  projectileChainIndex(a5)
    bne.opt  Projectile_AdvancePositionWithMapTest_Return
    move.l  recScreenX(a5), d3
    move.l  recScreenY(a5), d4
    move.l  recMotionX(a5), d0
    add.l  d0, recScreenX(a5)
    move.l  recMotionY(a5), d0
    add.l  d0, recScreenY(a5)
    move.w  recScreenX(a5), d0
    move.w  recScreenY(a5), d1
    jsr  MapCollision_QueryClass.l
    beq.opt  Projectile_AdvancePositionWithMapTest_Return
    move.l  d3, recScreenX(a5)
    move.l  d4, recScreenY(a5)
Projectile_AdvancePositionWithMapTest_Return:
    rts
Projectile_AdvancePosition:
    tst.w  projectileChainIndex(a5)
    bne.opt  Projectile_AdvancePosition_SegmentReturn
    move.l  recMotionX(a5), d0
    add.l  d0, recScreenX(a5)
    move.l  recMotionY(a5), d0
    add.l  d0, recScreenY(a5)
Projectile_AdvancePosition_SegmentReturn:
    rts

/*
 * The head/segment split for the longword ring format: the head stores its whole
 * 16.16 X and Y, a segment loads them.  Compare
 * Projectile_ExchangeChainSampleWords, which uses 16 delta/position slots rather than 32 full-position slots.
 * @input A5 Chaser+Flame record; valid owner, chain index and path offset
 * @trash D0 A0 A1
 * @effect Head writes full X/Y sample; segment loads full X/Y including fractions
 */
Projectile_ExchangeChainSampleLongs:
    movea.w  projectileOwnerRecord(a5), a0
    lea.l  playerFlamePathSamples(a0), a1
    move.w  projectilePathOffset(a5), d0
    andi.w  #ChainSample_RingMask, d0
    tst.w  projectileChainIndex(a5)
    beq.opt  Projectile_ExchangeChainSampleLongs_WriteHead
    move.l  (a1, d0.w), recScreenX(a5)
    move.l  DirectionalChainSample_Y(a1, d0.w), recScreenY(a5)
    rts
Projectile_ExchangeChainSampleLongs_WriteHead:
    move.l  recScreenX(a5), (a1, d0.w)
    move.l  recScreenY(a5), DirectionalChainSample_Y(a1, d0.w)
    rts

/*
 * @input A5 Chaser+Flame record with size index 0..7
 * @trash D0 D1 A0
 * @effect Native appearance playback; size changes retain timer/cursor
 */
PlayerProjectile_DirectionalChain_AdvanceSizedMapping:
    move.w  projectileSizeClass(a5), d0
    asl.w  #0x2, d0
    movea.l  PlayerProjectile_DirectionalChain_MappingScriptBySize(pc, d0.w), a0
    jmp  SpriteMapping_AdvanceReplaceTile.l

/*
 * The reverse of Projectile_MappingScriptBySize: this chain tapers, large at
 * the head and small at the tail.
 */
PlayerProjectile_DirectionalChain_MappingScriptBySize:
    .4byte  Projectile_MappingScriptLarge /* size class 0 */
    .4byte  Projectile_MappingScriptLarge /* size class 1 */
    .4byte  Projectile_MappingScriptLarge /* size class 2 */
    .4byte  Projectile_MappingScriptLarge /* size class 3 */
    .4byte  Projectile_MappingScriptMedium /* size class 4 */
    .4byte  Projectile_MappingScriptMedium /* size class 5 */
    .4byte  Projectile_MappingScriptSmall /* size class 6 */
    .4byte  Projectile_MappingScriptSmall /* size class 7 */

/*
 * Policy bit 7 selects fixed P1 when set, P2 when clear. Pool selection uses
 * bit 6 independently; this helper does not normalize either bit.
 * @input A5 projectile
 * @output A0 sign-extended fixed-player pointer
 * @effect Stores the low-word owner link; NZVC from that MOVE, X unchanged
 */
Projectile_SelectOwnerRecord:
    btst  #ProjectilePolicy_OwnerP1Bit, recCollisionPolicy(a5)
    beq.opt  Projectile_SelectOwnerRecord_UseAlternateSlot
    movea.w  #Player1Record, a0
    move.w  a0, projectileOwnerRecord(a5)
    rts
Projectile_SelectOwnerRecord_UseAlternateSlot:
    movea.w  #Player2Record, a0
    move.w  a0, projectileOwnerRecord(a5)
    rts

/*
 * Place at the owner integer position plus current frame offsets.
 * @input A5 projectile
 * @input A0 owner
 * @trash D0 D1
 * @effect Integer X/Y only; existing fractions survive
 */
Projectile_PlaceAtOwnerMuzzle:
    move.w  playerFrameOffsetX(a0), d0
    add.w  recScreenX(a0), d0
    move.w  d0, recScreenX(a5)
    move.w  playerFrameOffsetY(a0), d1
    add.w  recScreenY(a0), d1
    move.w  d1, recScreenY(a5)
    rts

/*
 * Place D0 signed pixels along the aim from the owner muzzle. MULS/SWAP
 * uses the high product word; no rounding or fraction reset.
 * @input A5 projectile
 * @input A0 owner
 * @input D0.w signed reach
 * @trash D1 D2 D3 A1
 * @effect Integer X/Y only; existing fractions survive
 */
Projectile_PlaceAtOwnerMuzzleWithReach:
    move.b  projectileAimAngle(a5), d1
    andi.w  #0xff, d1
    lsl.w  #0x1, d1
    lea.l  CosineTable.l, a1
    move.w  (a1, d1.w), d2
    muls.w  d0, d2
    swap  d2
    add.w  playerFrameOffsetX(a0), d2
    add.w  recScreenX(a0), d2
    move.w  d2, recScreenX(a5)
    move.w  -TrigWave_QuarterCycleBytes(a1, d1.w), d3
    muls.w  d0, d3
    swap  d3
    add.w  playerFrameOffsetY(a0), d3
    add.w  recScreenY(a0), d3
    move.w  d3, recScreenY(a5)
    rts

/*
 * Copy tile priority from the linked source record. For a foreground contact
 * mark the link names its source projectile, not a fixed player.
 * @input A5 record with valid owner/source short link
 * @trash A0
 * @effect Tile bit 15 only; Z from its previous value, X unchanged
 */
Projectile_InheritOwnerPriorityBit:
    movea.w  projectileOwnerRecord(a5), a0
    tst.w  recTileAttributes(a0)
    bmi.opt  Projectile_InheritOwnerPriorityBit_Enable
    bclr  #VDP_TilePriorityHighByteBit, recTileAttributes(a5)
    rts
Projectile_InheritOwnerPriorityBit_Enable:
    bset  #VDP_TilePriorityHighByteBit, recTileAttributes(a5)
    rts

/*
 * Publish list 1 membership and render-enable together. When ActivePlayerMask
 * is exactly 3, P1 is enabled on odd frames and P2 on even frames. Disabling
 * clears ALL membership bits. Motion flags remain set, so flight still moves.
 * Release/alignment fall-through may call this twice in one update.
 * @input A5 projectile; ActivePlayerMask and SceneFrameCounter_LowByte
 * @effect Collision membership and render-enable only; Z is old render bit 7
 */
Projectile_ApplyCollisionClassSingle:
    cmpi.b  #ActivePlayerBothMask, ActivePlayerMask.w
    bne.opt  Projectile_ApplyCollisionClassSingle_Enable
    btst  #ProjectilePolicy_OwnerP1Bit, recCollisionPolicy(a5)
    beq.opt  Projectile_ApplyCollisionClassSingle_CheckFrameParity
    btst  #SceneFrame_ParityBit, SceneFrameCounter_LowByte.w
    beq.opt  Projectile_ApplyCollisionClassSingle_Disable
Projectile_ApplyCollisionClassSingle_Enable:
    move.b  #ProjectileCollision_SingleList, recCollisionMembership(a5)
    bset  #RecControl_RenderEnabledBit, recRenderState(a5)
    rts
Projectile_ApplyCollisionClassSingle_CheckFrameParity:
    btst  #SceneFrame_ParityBit, SceneFrameCounter_LowByte.w
    beq.s  Projectile_ApplyCollisionClassSingle_Enable
Projectile_ApplyCollisionClassSingle_Disable:
    clr.b  recCollisionMembership(a5)
    bclr  #RecControl_RenderEnabledBit, recRenderState(a5)
    rts

/*
 * Same parity gate, publishing lists 0 and 1 for paired bounds.
 * @input A5 projectile; ActivePlayerMask and SceneFrameCounter_LowByte
 * @effect Collision membership and render-enable only; Z is old render bit 7
 */
Projectile_ApplyCollisionClassPair:
    cmpi.b  #ActivePlayerBothMask, ActivePlayerMask.w
    bne.opt  Projectile_ApplyCollisionClassPair_Enable
    btst  #ProjectilePolicy_OwnerP1Bit, recCollisionPolicy(a5)
    beq.opt  Projectile_ApplyCollisionClassPair_CheckFrameParity
    btst  #SceneFrame_ParityBit, SceneFrameCounter_LowByte.w
    beq.opt  Projectile_ApplyCollisionClassPair_Disable
Projectile_ApplyCollisionClassPair_Enable:
    move.b  #ProjectileCollision_PairedLists, recCollisionMembership(a5)
    bset  #RecControl_RenderEnabledBit, recRenderState(a5)
    rts
Projectile_ApplyCollisionClassPair_CheckFrameParity:
    btst  #SceneFrame_ParityBit, SceneFrameCounter_LowByte.w
    beq.s  Projectile_ApplyCollisionClassPair_Enable
Projectile_ApplyCollisionClassPair_Disable:
    clr.b  recCollisionMembership(a5)
    bclr  #RecControl_RenderEnabledBit, recRenderState(a5)
    rts

/*
 * Difficulty offsets 0/2/4/6 index four-word EASY/NORMAL/HARD/EXPERT rows.
 * The six entry points keep separate PC-relative rows, including shared callers.
 * @input A5 projectile; DifficultySetting.w in 0/2/4/6
 * @trash D0
 * @effect recDamage word only; unchecked difficulty index
 */
Projectile_DamageFromSetting_BasicScatterBurst:
    move.w  DifficultySetting.w, d0
    move.w  Projectile_DamageBySetting_BasicScatterBurst(pc, d0.w), recDamage(a5)
    rts

/*
 * Force, Chaser, Force+Force and the Force+Flame leader share this row.
 */
Projectile_DamageBySetting_BasicScatterBurst:
    .2byte  0x0006,0x0005,0x0005,0x0004 /* EASY,NORMAL,HARD,EXPERT */

Projectile_DamageFromSetting_ContinuousHoming:
    move.w  DifficultySetting.w, d0
    move.w  Projectile_DamageBySetting_ContinuousHoming(pc, d0.w), recDamage(a5)
    rts

/*
 * Type $014C.
 */
Projectile_DamageBySetting_ContinuousHoming:
    .2byte  0x0004,0x0004,0x0003,0x0002 /* EASY,NORMAL,HARD,EXPERT */

Projectile_DamageFromSetting_BudgetedHoming:
    move.w  DifficultySetting.w, d0
    move.w  Projectile_DamageBySetting_BudgetedHoming(pc, d0.w), recDamage(a5)
    rts

/*
 * Type $0150.
 */
Projectile_DamageBySetting_BudgetedHoming:
    .2byte  0x0004,0x0003,0x0002,0x0001 /* EASY,NORMAL,HARD,EXPERT */

Projectile_DamageFromSetting_ReachingPair:
    move.w  DifficultySetting.w, d0
    move.w  Projectile_DamageBySetting_ReachingPair(pc, d0.w), recDamage(a5)
    rts

/*
 * Type $015C, the strongest row in the bank.
 */
Projectile_DamageBySetting_ReachingPair:
    .2byte  0x0008,0x0006,0x0005,0x0004 /* EASY,NORMAL,HARD,EXPERT */

Projectile_DamageFromSetting_HomingChain:
    move.w  DifficultySetting.w, d0
    move.w  Projectile_DamageBySetting_HomingChain(pc, d0.w), recDamage(a5)
    rts

/*
 * Type $0188, the chained homing shot - weak per link, and there are many.
 */
Projectile_DamageBySetting_HomingChain:
    .2byte  0x0003,0x0003,0x0002,0x0001 /* EASY,NORMAL,HARD,EXPERT */


/*
 * @input A5 projectile; DifficultySetting.w in 0/2/4/6
 * @trash D0
 * @effect Damage word only; same row for both reaching variants and free flight
 */
Projectile_DamageFromSetting_ReachingFamily:
    move.w  DifficultySetting.w, d0
    move.w  Projectile_DamageBySetting_ReachingFamily(pc, d0.w), recDamage(a5)
    rts

/*
 * Lightning, Force+Lightning and Lightning+Lightning share this damage row.
 */
Projectile_DamageBySetting_ReachingFamily:
    .2byte  0x0006,0x0005,0x0003,0x0003 /* EASY */

/*
 * Bounds and damage for the sized types. Both are indexed by
 * projectileSizeClass, and damage additionally by the difficulty setting: the
 * setting picks a row of eight and the size class picks the column, so the
 * tables read as "damage per link per difficulty".
 */
PlayerProjectile_HeldChain_BoundsAndDamageBySize:
    move.w  projectileSizeClass(a5), d0
    asl.w  #0x2, d0
    move.l  PlayerProjectile_HeldChain_BoundsBySize(pc, d0.w), recSecondaryBoundsLocalTop(a5)
    asr.w  #0x1, d0
    move.w  DifficultySetting.w, d1
    asl.w  #0x3, d1
    add.w  d1, d0
    move.w  PlayerProjectile_HeldChain_DamageBySizeAndSetting(pc, d0.w), recDamage(a5)
    rts

/*
 * Collision half-extents per size class, packed as two signed byte pairs -
 * the same $2C layout the fixed-size handlers write as an immediate.
 */
PlayerProjectile_HeldChain_BoundsBySize:
    .4byte  0xFC04FC04 /* size class 0 */
    .4byte  0xF808F808 /* size class 1 */
    .4byte  0xF808F808 /* size class 2 */
    .4byte  0xF40CF40C /* size class 3 */
    .4byte  0xF40CF40C /* size class 4 */
    .4byte  0xF40CF40C /* size class 5 */
    .4byte  0xF40CF40C /* size class 6 */
    .4byte  0xF40CF40C /* size class 7 */

/*
 * Four rows of eight: the difficulty setting picks the row, the size class
 * picks the column.
 */
PlayerProjectile_HeldChain_DamageBySizeAndSetting:
    .2byte  0x0004,0x0005,0x0005,0x0006,0x0006,0x0006,0x0006,0x0006 /* EASY */
    .2byte  0x0003,0x0004,0x0004,0x0005,0x0005,0x0005,0x0005,0x0005 /* NORMAL */
    .2byte  0x0002,0x0003,0x0003,0x0004,0x0004,0x0004,0x0004,0x0004 /* HARD */
    .2byte  0x0002,0x0003,0x0003,0x0004,0x0004,0x0004,0x0004,0x0004 /* EXPERT */


/*
 * @input A5 Flame+Flame record; size 0..7; difficulty offset 0/2/4/6
 * @trash D0 D1
 * @effect Secondary bounds and damage only; no index validation
 */
PlayerProjectile_ReleasingChain_BoundsAndDamageBySize:
    move.w  projectileSizeClass(a5), d0
    asl.w  #0x2, d0
    move.l  PlayerProjectile_ReleasingChain_BoundsBySize(pc, d0.w), recSecondaryBoundsLocalTop(a5)
    asr.w  #0x1, d0
    move.w  DifficultySetting.w, d1
    asl.w  #0x3, d1
    add.w  d1, d0
    move.w  PlayerProjectile_ReleasingChain_DamageBySizeAndSetting(pc, d0.w), recDamage(a5)
    rts

/*
 * Byte-for-byte the same progression as PlayerProjectile_HeldChain_BoundsBySize, but its own
 * copy - the two handlers are separate routines with separate pc-relative
 * bases, and nothing shares a table across them.
 */
PlayerProjectile_ReleasingChain_BoundsBySize:
    .4byte  0xFC04FC04 /* size class 0 */
    .4byte  0xF808F808 /* size class 1 */
    .4byte  0xF808F808 /* size class 2 */
    .4byte  0xF40CF40C /* size class 3 */
    .4byte  0xF40CF40C /* size class 4 */
    .4byte  0xF40CF40C /* size class 5 */
    .4byte  0xF40CF40C /* size class 6 */
    .4byte  0xF40CF40C /* size class 7 */

/*
 * EASY sizes 3..7 equal the held-chain row; all other cells are one lower.
 */
PlayerProjectile_ReleasingChain_DamageBySizeAndSetting:
    .2byte  0x0003,0x0004,0x0004,0x0006,0x0006,0x0006,0x0006,0x0006 /* EASY */
    .2byte  0x0002,0x0003,0x0003,0x0004,0x0004,0x0004,0x0004,0x0004 /* NORMAL */
    .2byte  0x0001,0x0002,0x0002,0x0003,0x0003,0x0003,0x0003,0x0003 /* HARD */
    .2byte  0x0001,0x0002,0x0002,0x0003,0x0003,0x0003,0x0003,0x0003 /* EXPERT */

PlayerProjectile_FusedBurst_BoundsAndDamageBySize:
    move.w  projectileSizeClass(a5), d0
    move.w  d0, d1
    add.w  d1, d1
    move.l  PlayerProjectile_FusedBurst_BoundsBySize(pc, d1.w), recSecondaryBoundsLocalTop(a5)
    move.w  DifficultySetting.w, d1
    asl.w  #0x2, d1
    add.w  d0, d1
    move.w  PlayerProjectile_FusedBurst_DamageBySizeAndSetting(pc, d1.w), recDamage(a5)
    rts

/*
 * Three entries, of which the burst only ever selects the middle and the
 * last.
 */
PlayerProjectile_FusedBurst_BoundsBySize:
    .4byte  0xFC04FC04
    .4byte  0xF808F808
    .4byte  0xF40CF40C

/*
 * Four rows of four, indexed by the setting and the size class byte offset,
 * so only columns 1 and 2 of each row are reachable.
 */
PlayerProjectile_FusedBurst_DamageBySizeAndSetting:
    .2byte  0x0002,0x0003,0x0006,0x0006 /* EASY */
    .2byte  0x0001,0x0002,0x0004,0x0004 /* NORMAL */
    .2byte  0x0001,0x0002,0x0003,0x0003 /* HARD */
    .2byte  0x0001,0x0002,0x0003,0x0003 /* EXPERT */

PlayerProjectile_DirectionalChain_BoundsAndDamageBySize:
    move.w  projectileSizeClass(a5), d0
    asl.w  #0x2, d0
    move.l  PlayerProjectile_DirectionalChain_BoundsBySize(pc, d0.w), recSecondaryBoundsLocalTop(a5)
    move.l  PlayerProjectile_DirectionalChain_BoundsBySize(pc, d0.w), recPrimaryBoundsLocalTop(a5)
    asr.w  #0x1, d0
    move.w  DifficultySetting.w, d1
    asl.w  #0x3, d1
    add.w  d1, d0
    move.w  PlayerProjectile_DirectionalChain_DamageBySizeAndSetting(pc, d0.w), recDamage(a5)
    rts

/*
 * Large at the head and small at the tail, matching
 * PlayerProjectile_DirectionalChain_MappingScriptBySize.  The handler loads this one table into both
 * bounds fields $2C and $28, with two different displacements onto the same
 * address - the shot collides on both lists with identical extents.
 */
PlayerProjectile_DirectionalChain_BoundsBySize:
    .4byte  0xF40CF40C /* size class 0 */
    .4byte  0xF40CF40C /* size class 1 */
    .4byte  0xF40CF40C /* size class 2 */
    .4byte  0xF40CF40C /* size class 3 */
    .4byte  0xF808F808 /* size class 4 */
    .4byte  0xF808F808 /* size class 5 */
    .4byte  0xFC04FC04 /* size class 6 */
    .4byte  0xFC04FC04 /* size class 7 */

/*
 * The bank's steepest table: the head does eight points on EASY and the tail
 * two on EXPERT.
 */
PlayerProjectile_DirectionalChain_DamageBySizeAndSetting:
    .2byte  0x0008,0x0008,0x0008,0x0008,0x0006,0x0006,0x0004,0x0004 /* EASY */
    .2byte  0x0006,0x0006,0x0006,0x0006,0x0005,0x0004,0x0003,0x0003 /* NORMAL */
    .2byte  0x0004,0x0004,0x0004,0x0004,0x0003,0x0003,0x0002,0x0002 /* HARD */
    .2byte  0x0004,0x0004,0x0004,0x0004,0x0003,0x0003,0x0002,0x0002 /* EXPERT */

/*
 * The other way a projectile dies: rewrite its own type word to $018C and reset
 * its state, so the record continues as the impact mark in place.  The object
 * system converts types rather than deallocating, so this costs no allocation -
 * which is why the types that should leave a mark convert and the rest retire.
 */
Projectile_ConvertToImpactMark:
    move.w  #ObjectSelector_ProjectileImpactMark, recType(a5)
    clr.w  projectilePhase(a5)
    rts

/*
 * Type $018C, the impact mark itself.  It backs out the last frame's motion so
 * the mark sits where the contact was rather than a step past it, drops all
 * collision, and lives exactly as long as its mapping script: a duration byte of
 * $FF is the script's hold-forever marker, so the handler treats reaching it as
 * end-of-life.
 * @input A5 valid mark/debris record for this selector
 * @trash D0 D1 D2 D3 D4 D5 D6 D7 A0 A1 A2 A3 A4
 * @effect Record fields; common handler ABI above
 */
Projectile_ImpactMark_Update:
    tst.w  projectilePhase(a5)
    bne.opt  Projectile_ImpactMark_AnimateImpactMark
    move.l  recMotionX(a5), d0
    sub.l  d0, recScreenX(a5)
    move.l  recMotionY(a5), d0
    sub.l  d0, recScreenY(a5)
    move.w  #(RecControl_RenderEnabled|RecControl_CullOutsideExtendedBounds|RecControl_CameraLinked), recRenderState(a5)
    clr.b  recCollisionMembership(a5)
    clr.b  recCollisionStatus(a5)
    clr.b  recMappingAdvanceTimer(a5)
    clr.w  recMappingDescriptorOffset(a5)
    move.w  #ImpactMarkPhase_Animating, projectilePhase(a5)
Projectile_ImpactMark_AnimateImpactMark:
    lea.l  Projectile_ImpactMark_MappingScript(pc), a0
    vanilla_nop
    jsr  SpriteMapping_AdvanceReplaceTile.l
    bsr.w  Projectile_InheritOwnerPriorityBit
    cmpi.b  #0xff, recMappingAdvanceTimer(a5)
    beq.w  Projectile_RetireOffScreen
    rts

/*
 * Types $013C and $0140 are the same mark without the motion fixup - they are
 * spawned already in place - and differ only in which script they play.  $013C
 * shares $018C's script.
 * @input A5 valid mark/debris record for this selector
 * @trash D0 D1 D2 D3 D4 D5 D6 D7 A0 A1 A2 A3 A4
 * @effect Record fields; common handler ABI above
 */
Projectile_ImpactMarkSharedScript_Update:
    move.w  projectilePhase(a5), d0
    bne.opt  Projectile_ImpactMarkSharedScript_AnimateImpactMark
    clr.b  recMappingAdvanceTimer(a5)
    clr.w  recMappingDescriptorOffset(a5)
    addq.w  #SpawnedMarkPhase_Animating, projectilePhase(a5)
Projectile_ImpactMarkSharedScript_AnimateImpactMark:
    lea.l  Projectile_ImpactMark_MappingScript(pc), a0
    vanilla_nop
    jsr  SpriteMapping_AdvanceReplaceTile.l
    cmpi.b  #0xff, recMappingAdvanceTimer(a5)
    beq.w  Projectile_RetireOffScreen
    rts/*
 * @input A5 valid mark/debris record for this selector
 * @trash D0 D1 D2 D3 D4 D5 D6 D7 A0 A1 A2 A3 A4
 * @effect Record fields; common handler ABI above
 */
Projectile_ImpactMarkAlternateScript_Update:
    move.w  projectilePhase(a5), d0
    bne.opt  Projectile_ImpactMarkAlternateScript_AnimateImpactMark
    clr.b  recMappingAdvanceTimer(a5)
    clr.w  recMappingDescriptorOffset(a5)
    addq.w  #SpawnedMarkPhase_Animating, projectilePhase(a5)
Projectile_ImpactMarkAlternateScript_AnimateImpactMark:
    lea.l  Projectile_ImpactMarkAlternateScript_MappingScript(pc), a0
    vanilla_nop
    jsr  SpriteMapping_AdvanceReplaceTile.l
    cmpi.b  #0xff, recMappingAdvanceTimer(a5)
    beq.w  Projectile_RetireOffScreen
    rts

/*
 * Seven frames ending in a hold, and nothing in the ROM points at it -
 * checked as a longword and as a pc-relative displacement.  It is left as its
 * own region rather than folded into a neighbour because that is what it is: a
 * complete mapping script with no reader, the data counterpart of
 * Projectile_AimAtLinkedRecord_Unreferenced.
 */
Projectile_MappingScript_Unreferenced:
    .byte  0x00,0x02,0xFC,0xFC /* 1x1 at -4,-4, 2 frames */
    .2byte  0x454F /* tile $54F, pal 2 */
    .byte  0x05,0x04,0xF8,0xF8 /* 2x2 at -8,-8, 4 frames */
    .2byte  0x4550 /* tile $550, pal 2 */
    .byte  0x05,0x04,0xF8,0xF8
    .2byte  0x4D50 /* tile $550, pal 2, Hflip */
    .byte  0x05,0x04,0xF8,0xF8
    .2byte  0x455D /* tile $55D, pal 2 */
    .byte  0x05,0x02,0xF8,0xF8 /* 2x2 at -8,-8, 2 frames */
    .2byte  0x4561 /* tile $561, pal 2 */
    .byte  0x05,0x02,0xF8,0xF8
    .2byte  0x4D61 /* tile $561, pal 2, Hflip */
    .byte  0x05,0xFF,0xF8,0xF8 /* 2x2 at -8,-8, hold */
    .2byte  0x4D61 /* tile $561, pal 2, Hflip */

/*
 * Four frames; the last holds forever, which is how Projectile_ImpactMarkAlternateScript_Update knows
 * the mark is finished.
 */
Projectile_ImpactMarkAlternateScript_MappingScript:
    .byte  0x00,0x04,0xFC,0xFC /* 1x1 at -4,-4, 4 frames */
    .2byte  0x4565 /* tile $565, pal 2 */
    .byte  0x00,0x04,0xFC,0xFC
    .2byte  0x4566 /* tile $566, pal 2 */
    .byte  0x00,0x04,0xFC,0xFC
    .2byte  0x4D67 /* tile $567, pal 2, Hflip */
    .byte  0x00,0xFF,0xFC,0xFC /* 1x1 at -4,-4, hold */
    .2byte  0x4567 /* tile $567, pal 2 */

/*
 * Shared by types $018C and $013C: five frames that grow from 2x2 to 3x3, then hold.
 */
Projectile_ImpactMark_MappingScript:
    .byte  0x05,0x02,0xF8,0xF8 /* 2x2 at -8,-8, 2 frames */
    .2byte  0x0584 /* tile $584, pal 0 */
    .byte  0x05,0x03,0xF8,0xF8 /* 2x2 at -8,-8, 3 frames */
    .2byte  0x0588 /* tile $588, pal 0 */
    .byte  0x0A,0x04,0xF4,0xF4 /* 3x3 at -12,-12, 4 frames */
    .2byte  0x058C /* tile $58C, pal 0 */
    .byte  0x0A,0x06,0xF4,0xF4 /* 3x3 at -12,-12, 6 frames */
    .2byte  0x0595 /* tile $595, pal 0 */
    .byte  0x0A,0xFF,0xF4,0xF4 /* 3x3 at -12,-12, hold */
    .2byte  0x0595 /* tile $595, pal 0 */

/*
 * Previous object-hit bit 6 requests a separate contact mark at the current
 * position. Only the reaching/chain families call this, before initialization.
 * @input A5 source projectile
 * @trash D0 D1 D2 A4
 * @effect Best-effort auxiliary record allocation; no source/contact clear
 */
Projectile_SpawnContactMark:
    btst  #ProjectileCollision_HitBit, recCollisionStatus(a5)
    bne.opt  Projectile_SpawnContactMark_WhenContacted
    rts
Projectile_SpawnContactMark_WhenContacted:
    move.w  recScreenX(a5), d0
    move.w  recScreenY(a5), d1

/*
 * Allocate a mark without recycling, clearing or reserving a failed slot.
 * @input A5 source record (pool policy and subsequent priority link)
 * @input D0.w X
 * @input D1.w Y
 * @trash D2 A4
 * @effect Success writes selector/phase/integer position/source link only
 * @note Preserves D0/D1; no callable CCR success result after the field writes.
 */
Projectile_SpawnForegroundContactMarkAtD0D1:
    bsr.opt  Projectile_FindFreeRecordBelowOwnerPool
    bne.opt  Projectile_SpawnForegroundContactMark_Return
    clr.w  projectilePhase(a4)
    move.w  #ObjectSelector_ForegroundContactMark, recType(a4)
    move.w  d0, recScreenX(a4)
    move.w  d1, recScreenY(a4)
    /* Projectile_ContactMarkForeground_Update inherits priority through the source projectile link. */
    move.w  a5, ContactMarkFg_SourceRec(a4)
Projectile_SpawnForegroundContactMark_Return:
    rts

/*
 * Scan ten slots DOWNWARD in [BFC0,C380) or [C380,C740). Policy bit 6
 * selects the second window. These windows include the fixed muzzle-flash
 * slots C320/C6E0; the search neither clears nor protects nor claims a slot.
 * @input A5 source with pool-policy byte
 * @output A4 first free record, or the lowest occupied slot on failure
 * @trash D2
 * @effect No RAM writes; Z=1 iff recType(A4)=0, X unchanged
 * @note D2.w=9-index on success; $FFFF after ten occupied slots.
 */
Projectile_FindFreeRecordBelowOwnerPool:
    btst  #ProjectilePolicy_SecondaryPoolBit, recCollisionPolicy(a5)
    bne.opt  Projectile_FindFreeRecord_SelectSecondaryPool
    lea.l  ProjectilePool_PrimaryEnd.w, a4
    bra.opt  Projectile_FindFreeRecord_ScanPool
Projectile_FindFreeRecord_SelectSecondaryPool:
    lea.l  ProjectilePool_SecondaryEnd.w, a4
Projectile_FindFreeRecord_ScanPool:
    move.w  #ProjectilePool_Records-1, d2
Projectile_FindFreeRecord_CheckNextSlot:
    lea.l  -ObjectRecordSize(a4), a4
    tst.w  recType(a4)
    beq.opt  Projectile_FindFreeRecord_Return
    dbra  d2, Projectile_FindFreeRecord_CheckNextSlot
Projectile_FindFreeRecord_Return:
    rts

/*
 * ForegroundContactMark: no collision, no motion, one script, and it dies
 * when the script's duration byte goes negative.
 * @input A5 valid mark/debris record for this selector
 * @trash D0 D1 D2 D3 D4 D5 D6 D7 A0 A1 A2 A3 A4
 * @effect Record fields; common handler ABI above
 */
Projectile_ContactMarkForeground_Update:
    move.w  projectilePhase(a5), d0
    bne.opt  Projectile_ContactMarkForeground_AnimateContactMark
    move.w  #(RecControl_RenderEnabled|RecControl_CameraLinked), recRenderState(a5)
    clr.b  recCollisionMembership(a5)
    clr.b  recMappingAdvanceTimer(a5)
    clr.w  recMappingDescriptorOffset(a5)
    clr.b  recRenderPriorityBucket(a5)
    move.w  #SpawnedMarkPhase_Animating, projectilePhase(a5)
Projectile_ContactMarkForeground_AnimateContactMark:
    lea.l  Projectile_ContactMarkForeground_MappingScript(pc), a0
    vanilla_nop
    jsr  SpriteMapping_AdvanceReplaceTile.l
    bsr.w  Projectile_InheritOwnerPriorityBit
    tst.b  recMappingAdvanceTimer(a5)
    bmi.w  Projectile_RetireOffScreen
    rts

/*
 * Priority-set variant of the impact script; its final hold uses size $05
 * instead of $0A. The handler then copies priority from its source projectile.
 */
Projectile_ContactMarkForeground_MappingScript:
    .byte  0x05,0x02,0xF8,0xF8 /* 2x2 at -8,-8, 2 frames */
    .2byte  0x8584 /* tile $584, pal 0, front */
    .byte  0x05,0x03,0xF8,0xF8 /* 2x2 at -8,-8, 3 frames */
    .2byte  0x8588 /* tile $588, pal 0, front */
    .byte  0x0A,0x04,0xF4,0xF4 /* 3x3 at -12,-12, 4 frames */
    .2byte  0x858C /* tile $58C, pal 0, front */
    .byte  0x0A,0x06,0xF4,0xF4 /* 3x3 at -12,-12, 6 frames */
    .2byte  0x8595 /* tile $595, pal 0, front */
    .byte  0x05,0xFF,0xF8,0xF8 /* 2x2 at -8,-8, hold */
    .2byte  0x8595 /* tile $595, pal 0, front */

/*
 * Selectors $58/$5C/$60/$64 are Force/Lightning/Chaser/Flame pickups;
 * $68/$6C are record-valued/fixed-50 health pickups. Item Bug, enemy-drop,
 * player replacement and Dice Palace constructors share this lifecycle.
 * Stage $04 uses a settled drift variant; Spaceflight $14 with entry option
 * zero skips gravity/settling. All other routes use the default machine.
 * Player pickup consumption clears policy bit 3. The next monitor pass retires
 * all but $68, which converts in place to RisingVariantParticle, retaining its
 * +$50 recovery/variant word. No weapon, health or score is awarded here.
 * @input A5 pickup/drop record with constructor-selected type/control/motion
 * @trash D0 D1 D2 D3 D4 D5 D6 D7 A0 A1 A2 A3 A4
 * @effect Record fields only; common handler ABI above
 */
PickupAndDebris_Update:
    move.w  StageSelectionOffset.w, d0
    cmpi.w  #0x4, d0
    beq.w  PickupAndDebris_DispatchStage04
    cmpi.w  #0x14, d0
    beq.w  PickupAndDebris_DispatchStage14
PickupAndDebris_DispatchDefault:
    bsr.w  PickupAndDebris_SelectMappingForSelector
    move.w  pickupDropPhase(a5), d0
    movea.l  PickupAndDebris_DispatchTable(pc, d0.w), a0
    jmp  (a0)

/*
 * Indexed by the state word $4 directly, so the entries are four bytes apart
 * and the states are numbered $0, $4, $8.
 */
PickupAndDebris_DispatchTable:
    .4byte  PickupAndDebris_Initialize /* state $00 */
    .4byte  PickupAndDebris_FallAndCheckSurface /* state $04 */
    .4byte  PickupAndDebris_MonitorSettledSurface /* state $08 */

/*
 * The default machine: register, fall under a gravity of $4000 per frame capped
 * at $70000, and on touching a surface snap to it and stop.  State $8 then only
 * re-tests, and restarts the fall if the ground has gone.
 */
PickupAndDebris_Initialize:
    move.b  #(1<<CollisionList4Bit), recCollisionMembership(a5)
    bset  #CollisionPolicy_LinkOnlyBit, recCollisionPolicy(a5)
    move.l  #RecBounds(-8, 8, -8, 8), recPrimaryBoundsLocalTop(a5)
    move.l  #RecBounds(-8, 8, -8, 8), recSecondaryBoundsLocalTop(a5)
    clr.w  recDamage(a5)
    move.w  #DebrisPhase_Falling, pickupDropPhase(a5)
PickupAndDebris_FallAndCheckSurface:
    addi.l  #0x4000, recMotionY(a5)
    cmpi.l  #0x70000, recMotionY(a5)
    blt.opt  PickupAndDebris_Falling_GravityReady
    move.l  #0x70000, recMotionY(a5)
PickupAndDebris_Falling_GravityReady:
    tst.w  recMotionY(a5)
    bmi.opt  PickupAndDebris_Falling_NoSurfaceContact
    btst  #CollisionStatus_SolidSubjectBit, recCollisionStatus(a5)
    beq.opt  PickupAndDebris_Falling_CheckMapSurface
    btst  #SolidContact_SubjectAboveBit, recSolidContactFlags(a5)
    bne.opt  PickupAndDebris_Falling_EnterSettled
PickupAndDebris_Falling_CheckMapSurface:
    move.w  recScreenX(a5), d0
    move.w  recScreenY(a5), d1
    addq.w  #0x4, d1
    jsr  MapCollision_QueryPreserve_Keep20Plus.l
    bne.opt  PickupAndDebris_Falling_ResolveSurfaceOffset
    jsr  PlayfieldBoundary_QueryVerticalPriority.l
    tst.w  d2
    bne.opt  PickupAndDebris_Falling_SnapToSurface
    addq.w  #0x8, d1
    jsr  MapCollision_QueryPreserve_Keep20Plus.l
    bne.opt  PickupAndDebris_Falling_ResolveSurfaceOffset
    jsr  PlayfieldBoundary_QueryVerticalPriority.l
    tst.w  d2
    bne.opt  PickupAndDebris_Falling_SnapToSurface
PickupAndDebris_Falling_NoSurfaceContact:
    rts
PickupAndDebris_Falling_ResolveSurfaceOffset:
    jsr  MapCollision_ResolveSurfaceOffset.l
PickupAndDebris_Falling_SnapToSurface:
    subq.w  #0x8, d1
    move.w  d1, recScreenY(a5)
    clr.w  recScreenYFraction(a5)
    clr.l  recMotionX(a5)
    clr.l  recMotionY(a5)
PickupAndDebris_Falling_EnterSettled:
    move.b  #(1<<CollisionList3Bit|1<<CollisionList4Bit), recCollisionMembership(a5)
    move.w  #(RecControl_RenderEnabled|RecControl_ApplyMotionX|RecControl_ApplyMotionY|RecControl_CullOutsideExtendedBounds|RecControl_CameraLinked), recRenderState(a5)
    move.w  #DebrisPhase_Settled, pickupDropPhase(a5)
PickupAndDebris_MonitorSettledSurface:
    btst  #CollisionPolicy_LinkOnlyBit, recCollisionPolicy(a5)
    beq.w  PickupAndDebris_RecycleOrRetire
    btst  #CollisionStatus_SolidSubjectBit, recCollisionStatus(a5)
    beq.opt  PickupAndDebris_Settled_CheckMapSurface
    btst  #SolidContact_SubjectAboveBit, recSolidContactFlags(a5)
    bne.opt  PickupAndDebris_Settled_StaySettled
PickupAndDebris_Settled_CheckMapSurface:
    move.w  recScreenX(a5), d0
    move.w  recScreenY(a5), d1
    addq.w  #0x4, d1
    jsr  MapCollision_QueryPreserve_Keep20Plus.l
    bne.opt  PickupAndDebris_Settled_ResolveSurfaceOffset
    jsr  PlayfieldBoundary_QueryVerticalPriority.l
    tst.w  d2
    bne.opt  PickupAndDebris_Settled_SnapToSurface
    addq.w  #0x8, d1
    jsr  MapCollision_QueryPreserve_Keep20Plus.l
    bne.opt  PickupAndDebris_Settled_ResolveSurfaceOffset
    jsr  PlayfieldBoundary_QueryVerticalPriority.l
    tst.w  d2
    bne.opt  PickupAndDebris_Settled_SnapToSurface
    bra.w  PickupAndDebris_Initialize
PickupAndDebris_Settled_ResolveSurfaceOffset:
    jsr  MapCollision_ResolveSurfaceOffset.l
PickupAndDebris_Settled_SnapToSurface:
    subq.w  #0x8, d1
    move.w  d1, recScreenY(a5)
    clr.w  recScreenYFraction(a5)
    clr.l  recMotionY(a5)
PickupAndDebris_Settled_StaySettled:
    rts

/*
 * Stage $04's machine is the default one plus PickupAndDebris_AdjustCameraDrift in the
 * settled state, preserving the original signed wrapped velocity rule.
 */
PickupAndDebris_DispatchStage04:
    bsr.w  PickupAndDebris_SelectMappingForSelector
    move.w  pickupDropPhase(a5), d0
    movea.l  PickupAndDebris_Stage04_DispatchTable(pc, d0.w), a0
    jmp  (a0)

PickupAndDebris_Stage04_DispatchTable:
    .4byte  PickupAndDebris_Stage04_Initialize /* state $00 */
    .4byte  PickupAndDebris_Stage04_FallAndCheckSurface /* state $04 */
    .4byte  PickupAndDebris_Stage04_MonitorSettledSurface /* state $08 */

PickupAndDebris_Stage04_Initialize:
    move.b  #(1<<CollisionList4Bit), recCollisionMembership(a5)
    bset  #CollisionPolicy_LinkOnlyBit, recCollisionPolicy(a5)
    move.l  #RecBounds(-8, 8, -8, 8), recPrimaryBoundsLocalTop(a5)
    move.l  #RecBounds(-8, 8, -8, 8), recSecondaryBoundsLocalTop(a5)
    clr.w  recDamage(a5)
    move.w  #DebrisPhase_Falling, pickupDropPhase(a5)
PickupAndDebris_Stage04_FallAndCheckSurface:
    addi.l  #0x4000, recMotionY(a5)
    cmpi.l  #0x70000, recMotionY(a5)
    blt.opt  PickupAndDebris_Stage04_Falling_GravityReady
    move.l  #0x70000, recMotionY(a5)
PickupAndDebris_Stage04_Falling_GravityReady:
    tst.w  recMotionY(a5)
    bmi.opt  PickupAndDebris_Stage04_Falling_NoSurfaceContact
    btst  #CollisionStatus_SolidSubjectBit, recCollisionStatus(a5)
    beq.opt  PickupAndDebris_Stage04_Falling_CheckMapSurface
    btst  #SolidContact_SubjectAboveBit, recSolidContactFlags(a5)
    bne.opt  PickupAndDebris_Stage04_Falling_EnterSettled
PickupAndDebris_Stage04_Falling_CheckMapSurface:
    move.w  recScreenX(a5), d0
    move.w  recScreenY(a5), d1
    addq.w  #0x4, d1
    jsr  MapCollision_QueryPreserve_Keep20Plus.l
    bne.opt  PickupAndDebris_Stage04_Falling_ResolveSurfaceOffset
    jsr  PlayfieldBoundary_QueryVerticalPriority.l
    tst.w  d2
    bne.opt  PickupAndDebris_Stage04_Falling_SnapToSurface
    addq.w  #0x8, d1
    jsr  MapCollision_QueryPreserve_Keep20Plus.l
    bne.opt  PickupAndDebris_Stage04_Falling_ResolveSurfaceOffset
    jsr  PlayfieldBoundary_QueryVerticalPriority.l
    tst.w  d2
    bne.opt  PickupAndDebris_Stage04_Falling_SnapToSurface
PickupAndDebris_Stage04_Falling_NoSurfaceContact:
    rts
PickupAndDebris_Stage04_Falling_ResolveSurfaceOffset:
    jsr  MapCollision_ResolveSurfaceOffset.l
PickupAndDebris_Stage04_Falling_SnapToSurface:
    subq.w  #0x8, d1
    move.w  d1, recScreenY(a5)
    clr.w  recScreenYFraction(a5)
    clr.l  recMotionX(a5)
    clr.l  recMotionY(a5)
PickupAndDebris_Stage04_Falling_EnterSettled:
    move.b  #(1<<CollisionList3Bit|1<<CollisionList4Bit), recCollisionMembership(a5)
    move.w  #DebrisPhase_Settled, pickupDropPhase(a5)
PickupAndDebris_Stage04_MonitorSettledSurface:
    btst  #CollisionPolicy_LinkOnlyBit, recCollisionPolicy(a5)
    beq.w  PickupAndDebris_RecycleOrRetire
    bsr.w  PickupAndDebris_AdjustCameraDrift
    btst  #CollisionStatus_SolidSubjectBit, recCollisionStatus(a5)
    beq.opt  PickupAndDebris_Stage04_Settled_CheckMapSurface
    btst  #SolidContact_SubjectAboveBit, recSolidContactFlags(a5)
    bne.opt  PickupAndDebris_Stage04_Settled_StaySettled
PickupAndDebris_Stage04_Settled_CheckMapSurface:
    move.w  recScreenX(a5), d0
    move.w  recScreenY(a5), d1
    addq.w  #0x4, d1
    jsr  MapCollision_QueryPreserve_Keep20Plus.l
    bne.opt  PickupAndDebris_Stage04_Settled_ResolveSurfaceOffset
    jsr  PlayfieldBoundary_QueryVerticalPriority.l
    tst.w  d2
    bne.opt  PickupAndDebris_Stage04_Settled_SnapToSurface
    addq.w  #0x8, d1
    jsr  MapCollision_QueryPreserve_Keep20Plus.l
    bne.opt  PickupAndDebris_Stage04_Settled_ResolveSurfaceOffset
    jsr  PlayfieldBoundary_QueryVerticalPriority.l
    tst.w  d2
    bne.opt  PickupAndDebris_Stage04_Settled_SnapToSurface
    bra.w  PickupAndDebris_Stage04_Initialize
PickupAndDebris_Stage04_Settled_ResolveSurfaceOffset:
    jsr  MapCollision_ResolveSurfaceOffset.l
PickupAndDebris_Stage04_Settled_SnapToSurface:
    subq.w  #0x8, d1
    move.w  d1, recScreenY(a5)
    clr.w  recScreenYFraction(a5)
    clr.l  recMotionY(a5)
PickupAndDebris_Stage04_Settled_StaySettled:
    rts

/*
 * Spaceflight $14 with StageEntryOption zero skips local gravity and support
 * probes. Phase 4 only checks policy bit 3; the $8F00 control still enables
 * pre-update motion/camera integration, and constructor velocities survive.
 */
PickupAndDebris_DispatchStage14:
    tst.w  StageEntryOption.w
    bne.w  PickupAndDebris_DispatchDefault
    bsr.w  PickupAndDebris_SelectMappingForSelector
    move.w  pickupDropPhase(a5), d0
    movea.l  PickupAndDebris_Spaceflight_DispatchTable(pc, d0.w), a0
    jmp  (a0)

/*
 * Two phases, with no local gravity or settling. Shared motion still runs.
 */
PickupAndDebris_Spaceflight_DispatchTable:
    .4byte  PickupAndDebris_Spaceflight_Initialize /* state $00 */
    .4byte  PickupAndDebris_Spaceflight_MonitorAlive /* state $04 */

PickupAndDebris_Spaceflight_Initialize:
    move.w  #(RecControl_RenderEnabled|RecControl_ApplyMotionX|RecControl_ApplyMotionY|RecControl_CullOutsideExtendedBounds|RecControl_CameraLinked), recRenderState(a5)
    move.b  #(1<<CollisionList3Bit), recCollisionMembership(a5)
    bset  #CollisionPolicy_LinkOnlyBit, recCollisionPolicy(a5)
    move.l  #RecBounds(-8, 8, -8, 8), recPrimaryBoundsLocalTop(a5)
    move.l  #RecBounds(-8, 8, -8, 8), recSecondaryBoundsLocalTop(a5)
    clr.w  recDamage(a5)
    move.w  #DebrisPhase_SpaceflightAlive, pickupDropPhase(a5)
PickupAndDebris_Spaceflight_MonitorAlive:
    btst  #CollisionPolicy_LinkOnlyBit, recCollisionPolicy(a5)
    beq.opt  PickupAndDebris_RecycleOrRetire
    rts

/*
 * Shared end-of-life.  ObjectSelector_FallingDebris alone is recycled into
 * ObjectSelector_RisingVariantParticle with a fresh phase instead of being retired. Health/weapon differences belong
 * to PlayerHandlePickupInteraction; +$50 survives for the rising variant.
 */
PickupAndDebris_RecycleOrRetire:
    cmpi.w  #ObjectSelector_FallingDebris, recType(a5)
    bne.opt  PickupAndDebris_RecycleOrRetire_Retire
    move.w  #ObjectSelector_RisingVariantParticle, recType(a5)
    clr.w  pickupDropPhase(a5)
    clr.b  recCollisionMembership(a5)
    rts
PickupAndDebris_RecycleOrRetire_Retire:
    bset  #RecControl_RetireBit, recRenderState(a5)
    rts

/*
 * Signed wrapped drift rule: camera > velocity subtracts $800; camera <
 * velocity adds $800; equality holds. This is NOT a clamp toward the camera.
 * @input A5 settled debris; SceneCamera_PlaneA_VelocityX.l
 * @trash D0
 * @effect X velocity only; wrap and overshoot are retained
 */
PickupAndDebris_AdjustCameraDrift:
    move.l  SceneCamera_PlaneA_VelocityX.w, d0
    cmp.l  recMotionX(a5), d0
    beq.opt  PickupAndDebris_AdjustCameraDrift_TargetReached
    blt.opt  PickupAndDebris_AdjustCameraDrift_IncreaseVelocity
    subi.l  #0x800, recMotionX(a5)
    rts
PickupAndDebris_AdjustCameraDrift_IncreaseVelocity:
    addi.l  #0x800, recMotionX(a5)
PickupAndDebris_AdjustCameraDrift_TargetReached:
    rts

/*
 * One frame per selector word, cached in PickupAndDebris_MappedSelector so the table is only
 * read when the selector changes.  The pc-relative base is $58 below the table because the selector word
 * itself ($58..$6C) is the index, which saves the subtraction; the address the
 * displacement names is not a data address.
 *
 * The tail is shared by all three machines: CLEAR tile priority, then OR the
 * additional scene tile flags at $FFFF808A (shared view remains numeric).
 * @input A5 selector $58..$6C, step 4; valid cached-selector word
 * @trash D0 A0
 * @effect Load direct appearance only on selector change; always apply $808A flags
 */
PickupAndDebris_SelectMappingForSelector:
    move.w  recType(a5), d0
    cmp.w  PickupAndDebris_MappedSelector(a5), d0
    beq.opt  PickupAndDebris_SelectMappingForSelector_ApplySceneAttributes
    move.w  d0, PickupAndDebris_MappedSelector(a5)
    movea.l  PickupAndDebris_MappingFrameBySelector-0x58(pc, d0.w), a0
    move.l  (a0)+, recSingleSpriteSizeAndLink(a5)
    move.w  (a0), recTileAttributes(a5)
PickupAndDebris_SelectMappingForSelector_ApplySceneAttributes:
    move.w  recTileAttributes(a5), d0
    andi.w  #VDP_TilePriorityClearMask, d0
    or.w  (SceneWorkspace8000+0x8A).w, d0
    move.w  d0, recTileAttributes(a5)
    rts

/*
 * One frame per selector word $0058..$006C.  PickupAndDebris_SelectMappingForSelector
 * indexes it with the selector word itself and subtracts $58 from the base instead.
 */
PickupAndDebris_MappingFrameBySelector:
    .4byte  PickupAndDebris_ForceFrame /* selector $0058 */
    .4byte  PickupAndDebris_LightningFrame /* selector $005C */
    .4byte  PickupAndDebris_ChaserFrame /* selector $0060 */
    .4byte  PickupAndDebris_FlameFrame /* selector $0064 */
    .4byte  PickupAndDebris_RecordHealthFrame /* selector $0068 */
    .4byte  PickupAndDebris_FixedHealthFrame /* selector $006C */

/*
 * Six direct single-sprite rows. The delay byte is copied but never advanced
 * by this handler; the six rows differ in tile and attribute bits.
 */
PickupAndDebris_ForceFrame:
    .byte  0x05,0x00,0xF8,0xF8 /* selector $0058, 2x2 at -8,-8, per frame */
    .2byte  0x0E8C /* tile $68C, pal 0, Hflip */
PickupAndDebris_LightningFrame:
    .byte  0x05,0x00,0xF8,0xF8 /* selector $005C, 2x2 at -8,-8, per frame */
    .2byte  0x6E90 /* tile $690, pal 3, Hflip */
PickupAndDebris_ChaserFrame:
    .byte  0x05,0x00,0xF8,0xF8 /* selector $0060, 2x2 at -8,-8, per frame */
    .2byte  0x0E94 /* tile $694, pal 0, Hflip */
PickupAndDebris_FlameFrame:
    .byte  0x05,0x00,0xF8,0xF8 /* selector $0064, 2x2 at -8,-8, per frame */
    .2byte  0x0E98 /* tile $698, pal 0, Hflip */
PickupAndDebris_RecordHealthFrame:
    .byte  0x05,0x00,0xF8,0xF8 /* selector $0068, 2x2 at -8,-8, per frame */
    .2byte  0x4E9C /* tile $69C, pal 2, Hflip */
PickupAndDebris_FixedHealthFrame:
    .byte  0x05,0x00,0xF8,0xF8 /* selector $006C, 2x2 at -8,-8, per frame */
    .2byte  0x4EA0 /* tile $6A0, pal 2, Hflip */
