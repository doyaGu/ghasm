/* MODULE OWNERSHIP */
/* @module ancient_ruins_bee_hive $05B282 $05B396 */
/* @region m68k_code ancient_ruins_bee_hive_update $05B282 $05B2B8 */
/* @region pointer_table ancient_ruins_bee_hive_lifecycle_dispatch_table $05B2B8 $05B2C4 */
/* @region m68k_code ancient_ruins_bee_hive_initialize_phase $05B2C4 $05B302 */
/* @region m68k_code ancient_ruins_bee_hive_spawn_countdown_phase $05B302 $05B340 */
/* @region structured_data ancient_ruins_bee_hive_rank_base_countdowns $05B340 $05B350 */
/* @region m68k_code ancient_ruins_bee_hive_hit_reaction_phase $05B350 $05B376 */
/* @region m68k_code ancient_ruins_bee_hive_bee_spawn $05B376 $05B396 */
/* @external AwardScore $0035D6 */
/* @external AppearanceScript_BurstPal0Flicker $0563EE */
/* @external FindFreeRecord_CheckCurrentAndNext11 $056064 */
/* END MODULE OWNERSHIP */
/*
 * Ancient Ruins hive: placed four times in the final village, it emits bees
 * into a twelve-record sub-pool. Initialize -> countdown -> hit shake ->
 * countdown; negative vitality preempts every phase with a gravity appearance.
 * No parent link binds an emitted bee's lifetime to this record.
 * Single SAT tile $6F7, size $0E (4x3), offsets X=-16/Y=-12. The common
 * DAC0 upload initially supplies $6F7..$6FF; Bravoo Man's D680 stream later
 * replaces these patterns. Direct stage reload restores the common profile.
 * The last column $700..$702 reads the
 * Plane-B nametable at $E000..$E05F as patterns, not additional hive artwork.
 */

    .section .rom.ancient_ruins_bee_hive,"ax",@progbits

    .global AncientRuinsBeeHive_Update

    .extern AwardScore
    .extern AppearanceScript_BurstPal0Flicker
    .extern FindFreeRecord_CheckCurrentAndNext11

    .include "../../gnu/game_ram.inc"
#include "../../gnu/objects/collision_fields.inc"
    .include "../../gnu/objects/record_fields.inc"
    .include "../../gnu/objects/render_fields.inc"
    .include "../../gnu/objects/selectors.inc"
    .include "../../gnu/objects/appearance_record_fields.inc"
    .include "../../gnu/hardware/vdp.inc"

    .equ AncientRuinsBeeHive_LifecyclePhase, 0x04
    /* AncientRuinsBeeHive_LifecycleDispatchTable entries, by handler. */
    .equ BeeHive_PhaseInit, 0x00
    .equ BeeHive_PhaseCountdown, 0x04
    .equ BeeHive_PhaseHitShake, 0x08
    /* Live WORD timer; after conversion the shared appearance LONG owns +$48. */
    .equ AncientRuinsBeeHive_ShakeCountdown, 0x48
    .equ AncientRuinsBeeHive_SpawnCountdown, 0x56
    .equ AncientRuinsBeeHive_PhaseStride, 4
    .equ AncientRuinsBeeHive_BeePoolBase, 0xDA00
    .equ AncientRuinsBeeHive_DefeatScoreBcd, 0x6890
    .equ BeeHive_DefeatType, ObjectSelector_GravityScriptAppearance
    .equ BeeHive_BeeType, ObjectSelector_AncientRuinsBee

/*
 * @input A5.l hive record; live phase WORD is unchecked table offset $00/$04/$08
 * @trash A0 A1 D0 D1
 * @preserve A2 A3 A4 A5 A6 D2 D3 D4 D5 D6 D7
 * @effect partial record init, rank-timed bee births, hit shake, or defeat/BCD score
 * RunningRank must be even $00..$0E. RandomState is sampled, never advanced.
 * Negative vitality converts even an uninitialized hive. Expiry precedes hit
 * reaction and reloads before allocation; a full pool consumes the attempt.
 * Init retains motion, position fractions, policy and private shake storage.
 * No cleanup-gate check or direct hardware writes; engine moves/culls/renders.
 * Defeat clears membership, resets phase, replaces selector/script and credits
 * BCD $6890 through the shared scorer's collision-policy routing. Other fields
 * survive conversion. SP balanced, CCR path-dependent (X/N/Z/V/C may change).
 * @evidence Confirmed
 */
AncientRuinsBeeHive_Update:
    move.w  recVitality(a5), d0
    bpl.opt  AncientRuinsBeeHive_DispatchLivePhase
    move.w  #BeeHive_PhaseInit, AncientRuinsBeeHive_LifecyclePhase(a5)
    move.w  #BeeHive_DefeatType, recType(a5)
    move.l  #AppearanceScript_BurstPal0Flicker, AppearanceRecord_ScriptCursor(a5)
    move.b  #CollisionMembership_None, recCollisionMembership(a5)
    move.l  #AncientRuinsBeeHive_DefeatScoreBcd, d0
    jmp  AwardScore.l
AncientRuinsBeeHive_DispatchLivePhase:
    movea.w  AncientRuinsBeeHive_LifecyclePhase(a5), a0
    movea.l  AncientRuinsBeeHive_LifecycleDispatchTable(pc, a0.w), a0
    jmp  (a0)

/*
 * Explicit lifecycle-phase pointer table; each entry owns one proven behavior.
 */

AncientRuinsBeeHive_LifecycleDispatchTable:
    .4byte  AncientRuinsBeeHive_InitializeRecord /* phase $00 */
    .4byte  AncientRuinsBeeHive_CountdownAndCheckTrigger /* phase $04 */
    .4byte  AncientRuinsBeeHive_HitReactionShakePhase /* phase $08 */

/*
 * Advance lifecycle phase to $04 and initialize the controller record fields.
 */
AncientRuinsBeeHive_InitializeRecord:
    addq.w  #AncientRuinsBeeHive_PhaseStride, AncientRuinsBeeHive_LifecyclePhase(a5)
    move.b  #0xB0, recRenderPriorityBucket(a5)
    move.w  #0x6F7|VDP_TilePriority|VDP_TilePalette2, recTileAttributes(a5)
    move.w  #RecControl_RenderMovingCameraCulled, recRenderState(a5)
    move.w  #SingleSprite_Size32x24, recSingleSpriteSizeAndLink(a5)
    move.w  #SingleSprite_Center32x24, recSingleSpriteOffsets(a5)
    move.w  #0xC0, recVitality(a5)
    move.w  #0x30, AncientRuinsBeeHive_SpawnCountdown(a5)
    move.b  #(1<<CollisionList2Bit), recCollisionMembership(a5)
    move.l  #RecBounds(-12, 11, -12, 12), recPrimaryBoundsLocalTop(a5)
    rts

/*
 * Count down word $56; when expired, reload it from the rank-indexed base table
 * plus five low bits of the RandomState HIGH WORD (no generator call).
 */
AncientRuinsBeeHive_CountdownAndCheckTrigger:
    subq.w  #0x1, AncientRuinsBeeHive_SpawnCountdown(a5)
    bpl.opt  AncientRuinsBeeHive_CheckTrigger
    movea.l  #AncientRuinsBeeHive_RankBaseCountdowns, a0
    move.w  RunningRank.w, d0
    move.w  (a0, d0.w), d0
    move.w  RandomState.w, d1
    andi.w  #0x1F, d1
    add.w  d1, d0
    move.w  d0, AncientRuinsBeeHive_SpawnCountdown(a5)
    bra.opt  AncientRuinsBeeHive_SpawnBeeRecord
AncientRuinsBeeHive_CheckTrigger:
    btst  #CollisionStatus_Damage2SubjectBit, recCollisionStatus(a5)
    beq.opt  AncientRuinsBeeHive_ReturnAfterTriggerCheck
/*
 * When record flag bit 5 is set, advance lifecycle phase to $08 and initialize
 * countdown word $48.
 */
    addq.w  #AncientRuinsBeeHive_PhaseStride, AncientRuinsBeeHive_LifecyclePhase(a5)
    move.w  #0x10, AncientRuinsBeeHive_ShakeCountdown(a5)
AncientRuinsBeeHive_ReturnAfterTriggerCheck:
    rts

/*
 * Base values selected by the even word index at $FFFF_A20C.
 */

AncientRuinsBeeHive_RankBaseCountdowns:
    .2byte  0x0078,0x0068,0x0060,0x0048
    .2byte  0x0038,0x0018,0x0008,0x0008

/*
 * Sixteen emission attempts and a net-zero -1/-1/-1/+3 integer-Y shake;
 * call seventeen returns to countdown without emission. SpawnCountdown pauses.
 * WORD wrap/N gates are native; Y fractions never change here.
 */
AncientRuinsBeeHive_HitReactionShakePhase:
    subq.w  #0x1, AncientRuinsBeeHive_ShakeCountdown(a5)
    bpl.opt  AncientRuinsBeeHive_UpdateHitReactionShake
    subq.w  #AncientRuinsBeeHive_PhaseStride, AncientRuinsBeeHive_LifecyclePhase(a5)
    rts
AncientRuinsBeeHive_UpdateHitReactionShake:
    move.w  AncientRuinsBeeHive_ShakeCountdown(a5), d0
    andi.w  #0x3, d0
    beq.opt  AncientRuinsBeeHive_ShakeDown
    subq.w  #0x1, recScreenY(a5)
    bra.opt  AncientRuinsBeeHive_SpawnBeeRecord
AncientRuinsBeeHive_ShakeDown:
    addq.w  #0x3, recScreenY(a5)

/*
 * First free selector among twelve $60-byte slots, $DA00..$DE20. Partial
 * birth writes ONLY selector and integer X/Y: phase, velocities, fractions,
 * bob counter and all other storage survive reuse. Failure leaves slots intact.
 */
AncientRuinsBeeHive_SpawnBeeRecord:
    movea.w  #AncientRuinsBeeHive_BeePoolBase, a0
    jsr  FindFreeRecord_CheckCurrentAndNext11.l
    bne.opt  AncientRuinsBeeHive_ReturnAfterBeeSpawn
    move.w  #BeeHive_BeeType, recType(a0)
    move.w  recScreenX(a5), recScreenX(a0)
    move.w  recScreenY(a5), recScreenY(a0)
AncientRuinsBeeHive_ReturnAfterBeeSpawn:
    rts
