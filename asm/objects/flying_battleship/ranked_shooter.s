/* MODULE OWNERSHIP */
/* @module flying_battleship_ranked_shooter $04050E $0406B4 */
/* @region m68k_code flying_battleship_ranked_shooter_variant_update $04050E $040542 */
/* @region pointer_table flying_battleship_ranked_shooter_variant_phase_table $040542 $04054A */
/* @region m68k_code flying_battleship_ranked_shooter_variant_lifecycle $04054A $04059A */
/* @region m68k_code flying_battleship_ranked_shooter_entry_and_dispatch $04059A $0405CA */
/* @region pointer_table flying_battleship_ranked_shooter_attack_phase_table $0405CA $0405D2 */
/* @region m68k_code flying_battleship_ranked_shooter_initialize_firing_cycle $0405D2 $04060E */
/* @region m68k_code flying_battleship_ranked_shooter_aim_and_fire_at_player $04060E $040628 */
/* @region m68k_code flying_battleship_ranked_shooter_reload_rank_scaled_countdown $040628 $04063E */
/* @region structured_data flying_battleship_ranked_shooter_delay_by_rank $04063E $04064E */
/* @region m68k_code flying_battleship_ranked_shooter_spawn_reg_vulcan_projectile $04064E $0406B4 */
/* @external Angle_FromDeltaXY $003202 */
/* @external AwardScore $0035D6 */
/* @external FindFreeRecord_CE00 $055F6A */
/* @external FlyingBattleshipOrbitingShooter_ApplyVerticalOffset $040AB8 */
/* @external FlyingBattleshipOrbitingShooter_SetSelfTileAttributesByFrameBit $040A6E */
/* @external PickTargetPlayerByFrameBit $029E9C */
/* @external SpawnRisingPickupByRandomBits $0585DC */
/* @external FlyingBattleshipOrbitingShooter_SetVariantTileAttributesByFrameBit $040A8E */
/* @external SoundCommandQueue_Enqueue $003196 */
/* @external SineTable $02977C */
/* @external CosineTable $0297FC */
/* END MODULE OWNERSHIP */
/*
 * Flying Battleship rank-scaled shooters (selectors $02B0 and $02C8).
 *
 * Five stage placements root $02B0; the $02C8 constructor remains unrooted.
 * Both use frame-bit player selection, rank-scaled cadence and the shared
 * Reg Vulcan projectile. Output is a single SAT sprite in the stage's $D800
 * tile load; tile animation helpers are shared with Swapping Reg's fixed body.
 * Negative vitality hands the same record to SevenChildBurstSetup. No direct
 * hardware or DMA writes; helpers preserve all GP registers outside their tags.
 */

    .section .rom.flying_battleship_ranked_shooter,"ax",@progbits

    .global FlyingBattleshipRankedShooter_Update
    .global FlyingBattleshipRankedShooterVariant_Update
    .global FlyingBattleshipRankedShooter_LoadFireCountdown
    .global FlyingBattleshipRankedShooter_SpawnProjectile

    .extern Angle_FromDeltaXY
    .extern AwardScore
    .extern PickTargetPlayerByFrameBit
    .extern FindFreeRecord_CE00
    .extern SpawnRisingPickupByRandomBits
    .extern FlyingBattleshipOrbitingShooter_SetSelfTileAttributesByFrameBit
    .extern FlyingBattleshipOrbitingShooter_ApplyVerticalOffset
    .extern FlyingBattleshipOrbitingShooter_SetVariantTileAttributesByFrameBit
    .extern SoundCommandQueue_Enqueue

    .extern SineTable
    .extern CosineTable
    .include "../../gnu/game_ram.inc"
#include "../../gnu/objects/collision_fields.inc"
    .include "../../gnu/objects/record_fields.inc"
    .include "../../gnu/objects/render_fields.inc"
    .include "../../gnu/objects/selectors.inc"
    .include "../../gnu/hardware/vdp.inc"
    .include "../../gnu/trig_wave.inc"

    .equ FlyingBattleshipRankedShooter_AttackPhase, 0x04
    /* FlyingBattleshipRankedShooter_AttackPhaseTable entries, by handler. */
    .equ FbRankShoot_Phase_Init, 0x00
    .equ FbRankShoot_Phase_Fire, 0x04
    .equ FlyingBattleshipRankedShooter_FireCountdown, 0x48

    .equ FbRankVar_Phase, 0x04
    .equ FbRankVar_FireTimer, 0x48

    .equ FbRankShoot_InitPhase, 0x00
    .equ FlyingBattleshipRankedShooter_PhaseFire, 0x04

/*
 * Registry $02C8, no rooted producer. Phase 0 installs without fixing Y;
 * phase 4 only fixes Y when the timer expires and a shot is attempted.
 * @input A5.l shooter record, phase 0..4 in steps of 4;
 *           nonnegative vitality for initialization
 * @trash D0 D1 D2 A0 A1 A2 A3
 * @effect initializes single-sprite/collision fields; decrements/reloads +$48;
 *         optional CE00 shot; defeat awards packed-BCD 460, converts to
 *         SevenChildBurstSetup, clears membership and queues sound $BE
 * @note RunningRank is an even table offset $00..$0E. No public CCR result.
 */
FlyingBattleshipRankedShooterVariant_Update:
    move.w  recVitality(a5), d0
    bpl.opt  FlyingBattleshipRankedShooterVariant_DispatchLifecyclePhaseWhenAlive
    move.l  #0x460, d0 /* 460 pts (BCD) */
    jsr  AwardScore.l
    move.w  #ObjectSelector_SevenChildBurstSetup, recType(a5)
    clr.w  FbRankVar_Phase(a5)
    clr.b  recCollisionMembership(a5)
    move.b  #0xbe, d0
    jmp  SoundCommandQueue_Enqueue.l
FlyingBattleshipRankedShooterVariant_DispatchLifecyclePhaseWhenAlive:
    movea.w  FbRankVar_Phase(a5), a0
    movea.l  FlyingBattleshipRankedShooterVariant_LifecyclePhaseTable(pc, a0.w), a0
    jmp  (a0)

FlyingBattleshipRankedShooterVariant_LifecyclePhaseTable:
    .4byte  FlyingBattleshipRankedShooterVariant_Initialize /* phase $00 */
    .4byte  FlyingBattleshipRankedShooterVariant_FireAndFollow /* phase $04 */

FlyingBattleshipRankedShooterVariant_Initialize:
    addq.w  #0x4, FbRankVar_Phase(a5)
    move.w  #RecControl_RenderEnabled|RecControl_CameraLinked, recRenderState(a5)
    move.w  #0x6C0|VDP_TilePalette1, recTileAttributes(a5)
    move.w  #SingleSprite_Size24x24, recSingleSpriteSizeAndLink(a5)
    move.w  #SingleSprite_Center24x24, recSingleSpriteOffsets(a5)
    move.w  #0x120, recVitality(a5)
    move.b  #(1<<CollisionList2Bit), recCollisionMembership(a5)
    move.l  #RecBounds(-16, 16, -16, 16), recPrimaryBoundsLocalTop(a5)
    move.b  #0xc0, recRenderPriorityBucket(a5)
    bsr.w  FlyingBattleshipRankedShooter_LoadFireCountdown
    rts
FlyingBattleshipRankedShooterVariant_FireAndFollow:
    subq.w  #0x1, FbRankVar_FireTimer(a5)
    bpl.opt  FlyingBattleshipRankedShooterVariant_FireAndFollow_RefreshTileAttributes
    bsr.w  FlyingBattleshipRankedShooter_SpawnProjectile
    bsr.w  FlyingBattleshipRankedShooter_LoadFireCountdown
FlyingBattleshipRankedShooterVariant_FireAndFollow_RefreshTileAttributes:
    bra.w  FlyingBattleshipOrbitingShooter_SetVariantTileAttributesByFrameBit

/*
 * Five FlyingBattleshipRankedShooterPlacement rows root this handler.
 * @input A5.l shooter record, phase 0..4 in steps of 4;
 *           nonnegative vitality for initialization
 * @trash D0 D1 D2 A0 A1 A2 A3
 * @effect sets Y=$100+$220-PlaneA_Y on installation and each subsequent live frame;
 *         initializes single-sprite/collision fields, rank timer and CE00 shots;
 *         defeat converts to SevenChildBurstSetup, awards packed-BCD 460 and
 *         attempts a C800 random pickup (membership is retained on this exit)
 * @note No public CCR result. Timer zero survives; decrement's N triggers fire.
 */
FlyingBattleshipRankedShooter_Update:
    move.w  recVitality(a5), d0
    bpl.opt  FlyingBattleshipRankedShooter_DispatchAttackPhase
FlyingBattleshipRankedShooter_RetireDefeatedShooter:
    move.w  #ObjectSelector_SevenChildBurstSetup, recType(a5)
    move.w  #FbRankShoot_Phase_Init, FlyingBattleshipRankedShooter_AttackPhase(a5)
    move.l  #0x460, d0 /* 460 pts (BCD) */
    jsr  AwardScore.l
    jsr  SpawnRisingPickupByRandomBits.l
    rts
FlyingBattleshipRankedShooter_DispatchAttackPhase:
    movea.w  FlyingBattleshipRankedShooter_AttackPhase(a5), a0
    movea.l  FlyingBattleshipRankedShooter_AttackPhaseTable(pc, a0.w), a0
    jmp  (a0)

/*
 * Two longword targets indexed by the attack phase word $04.
 */

FlyingBattleshipRankedShooter_AttackPhaseTable:
    .4byte  FlyingBattleshipRankedShooter_InitializeFiringCycle /* phase $00 */
    .4byte  FlyingBattleshipRankedShooter_AimAndFireAtPlayer /* phase $04 */

/*
 * Advance to the recurring aim-and-fire phase, initialize record fields, and
 * load the first rank-scaled firing countdown.
 */
FlyingBattleshipRankedShooter_InitializeFiringCycle:
    addq.w  #0x4, FlyingBattleshipRankedShooter_AttackPhase(a5)
    move.w  #RecControl_RenderEnabled|RecControl_CullOutsideExtendedBounds|RecControl_CameraLinked, recRenderState(a5)
    move.w  #0x6C0|VDP_TilePalette1, recTileAttributes(a5)
    move.w  #SingleSprite_Size32x32, recSingleSpriteSizeAndLink(a5)
    move.w  #SingleSprite_Center32x32, recSingleSpriteOffsets(a5)
    move.w  #0x30, recVitality(a5)
    move.b  #(1<<CollisionList2Bit), recCollisionMembership(a5)
    move.l  #RecBounds(-16, 16, -16, 16), recPrimaryBoundsLocalTop(a5)
    move.b  #0xC0, recRenderPriorityBucket(a5)
    bsr.opt  FlyingBattleshipRankedShooter_ReloadFireCountdown
    rts

FlyingBattleshipRankedShooter_AimAndFireAtPlayer:
    bsr.w  FlyingBattleshipOrbitingShooter_ApplyVerticalOffset
    subq.w  #0x1, FlyingBattleshipRankedShooter_FireCountdown(a5)
    bpl.opt  FlyingBattleshipRankedShooter_AimAndFireAtPlayer_RefreshTileAttributes
    bsr.opt  FlyingBattleshipRankedShooter_SpawnProjectile
    bsr.opt  FlyingBattleshipRankedShooter_ReloadFireCountdown
FlyingBattleshipRankedShooter_AimAndFireAtPlayer_RefreshTileAttributes:
    bsr.w  FlyingBattleshipOrbitingShooter_SetSelfTileAttributesByFrameBit
    rts

/*
 * The placed variant also establishes ship-relative Y before loading the timer.
 */
FlyingBattleshipRankedShooter_ReloadFireCountdown:
    bsr.w  FlyingBattleshipOrbitingShooter_ApplyVerticalOffset
/*
 * Shared by both shooter selectors; deliberately does not update Y.
 * @input A5.l shooter record
 * @trash D0 A0
 * @effect writes +$48 countdown from RunningRank (even offset $00..$0E)
 * @note No public CCR result; delay T expires after T+1 subsequent updates.
 */
FlyingBattleshipRankedShooter_LoadFireCountdown:
    movea.l  #FlyingBattleshipRankedShooter_FireDelayByRank, a0
    move.w  RunningRank.w, d0
    move.w  (a0, d0.w), FlyingBattleshipRankedShooter_FireCountdown(a5)
    rts

/*
 * Eight word delays indexed directly by the even RunningRank offset.
 */

FlyingBattleshipRankedShooter_FireDelayByRank:
    .2byte  0x0080,0x0070,0x0060,0x0050,0x0040,0x0020,0x0018,0x0014

/*
 * Both selectors call here on timer expiry, even if the CE00 pool is full.
 * @input A5.l shooter record
 * @trash D0 D1 D2 A0 A2 A3
 * @effect fixes parent Y, selects a player by frame bit/fallback, attempts one
 *         CE00 Reg Vulcan shot with integer XY and Q14 sine/cosine <<3 motion;
 *         child fractions, phase and other fields are retained (allocator clears none)
 * @note No public CCR success result or sound request. Parent timer is reloaded
 *       by the caller even on failure; target selection is not nearest-player.
 */
FlyingBattleshipRankedShooter_SpawnProjectile:
    bsr.w  FlyingBattleshipOrbitingShooter_ApplyVerticalOffset
    jsr  PickTargetPlayerByFrameBit.l
    move.w  recScreenX(a0), d0
    move.w  recScreenY(a0), d1
    sub.w  recScreenX(a5), d0
    sub.w  recScreenY(a5), d1
    jsr  Angle_FromDeltaXY.l
    asr.w  #0x7, d2
    andi.w  #TrigWave_OffsetMask, d2
    jsr  FindFreeRecord_CE00.l
    bne.opt  FlyingBattleshipRankedShooter_SpawnProjectileReturn
/*
 * The projectile owns its sprite/collision initialization and impact handoff.
 */
    move.w  #ObjectSelector_RegVulcanProjectile, recType(a0)
    move.w  recScreenX(a5), recScreenX(a0)
    move.w  recScreenY(a5), recScreenY(a0)
    movea.l  #SineTable, a2
    movea.l  #CosineTable, a3
    move.w  (a2, d2.w), d1
    move.w  (a3, d2.w), d2
    ext.l  d1
    ext.l  d2
    asl.l  #0x3, d1
    asl.l  #0x3, d2
    move.l  d1, recMotionY(a0)
    move.l  d2, recMotionX(a0)
FlyingBattleshipRankedShooter_SpawnProjectileReturn:
    rts
