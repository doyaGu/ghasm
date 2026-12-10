/* MODULE OWNERSHIP */
/* @module smash_daisaku_controller $02F804 $031292 */
/* @region m68k_code smash_daisaku_controller_entry_and_dispatch $02F804 $02FA30 */
/* @region pointer_table smash_daisaku_combat_lifecycle_phase_table $02FA30 $02FB18 */
/* @region m68k_code smash_daisaku_combat_lifecycle_phase_handlers $02FB18 $02FF80 */
/* @region structured_data smash_daisaku_radial_burst_timing $02FF80 $02FF90 */
/* @region m68k_code smash_daisaku_attack_and_linked_record_phase_handlers $02FF90 $030354 */
/* @region structured_data smash_daisaku_spawn_types $030354 $030358 */
/* @region structured_data smash_daisaku_ranked_spawn_timing $030358 $030360 */
/* @region m68k_code smash_daisaku_banner_and_defeat_phase_handlers $030360 $030A4E */
/* @region m68k_code smash_daisaku_active_record_teardown $030A4E $030A6C */
/* @region m68k_code smash_daisaku_motion_reset $030A6C $030ABC */
/* @region m68k_code smash_daisaku_impulse_reset $030ABC $030AF0 */
/* @region m68k_code smash_daisaku_attack_spawn_helpers $030AF0 $030CF4 */
/* @region m68k_code smash_daisaku_post_update $030CF4 $030D2A */
/* @region m68k_code smash_daisaku_rank_timer_selection $030D2A $030D4A */
/* @region m68k_code smash_daisaku_pursuit_helpers $030D4A $031022 */
/* @region structured_data smash_daisaku_range_thresholds $031022 $031032 */
/* @region m68k_code smash_daisaku_arena_and_action_helpers $031032 $031292 */
/* @external Angle_FromDeltaXY $003202 */
/* @external AuxiliaryRecordPools_Clear $002D50 */
/* @external AwardScore $0035D6 */
/* @external AppearanceScript_BurstPal3 $05663A */
/* @external AppearanceScriptStep_BurstPal0FlickerMediumTail $0563F6 */
/* @external AppearanceScriptStep_SmashDaisakuController_01 $056642 */
/* @external BannerText_INeverDie $03A48C */
/* @external BannerMessageLists $0398F0 */
/* @external DeltaToNearerPlayer $029F7A */
/* @external FindFreeRecord_D400 $055FC0 */
/* @external SharedCombat_VisibilityDurationByDifficulty $031480 */
/* @external SineTable $02977C */
/* @external CosineTable $0297FC */
/* @external SceneRelativeRecord_SetYFromPlaneBOffsetD0 $03F75E */
/* @external Palette_LoadDefaultSecondaryTriple $02A1C2 */
/* @external PickTargetPlayerByFrameBit $029E9C */
/* @external SceneTiming_CompareRankSpeedPlusFramePhaseToRandomByte $02A2AA */
/* @external SharedWordTimedSpriteMapping_Final $0BFB62 */
/* @external SharedWordTimedSpriteMapping_FinalDescent $0BFC2E */
/* @external SharedCachedSpriteFrame_FinalTargetImpact $0BFF2E */
/* @external SharedWordTimedSpriteMapping_Idle $0C0022 */
/* @external SharedWordTimedSpriteMapping_Approach $0C007E */
/* @external SoundCommandQueue_Enqueue $003196 */
/* @external PackedSpriteAnimation_PackedBankA_68 $0E022C */
/* @external PackedSpriteAnimation_PackedBankA_48 $0DF4FC */
/* @external PackedSpriteAnimation_PackedBankA_47 $0DF4A4 */
/* @external SpriteAnimation_SmashDaisakuController_01 $0CFDFC */
/* @external SpriteAnimation_SmashDaisakuCached_05 $0CFE68 */
/* @external SpriteAnimation_SmashDaisakuController_02 $0CFF04 */
/* @external SpriteAnimation_SmashDaisakuCached_06 $0CFF2C */
/* @external SpriteAnimation_SmashDaisakuCached_07 $0CFF98 */
/* @external SpriteAnimation_SmashDaisakuController_03 $0D0004 */
/* @external SpriteAnimation_SmashDaisakuController_04 $0D003C */
/* @external SpriteAnimation_SmashDaisakuController_05 $0D0064 */
/* @external SpriteAnimation_SmashDaisakuController_06 $0D009C */
/* @external SpriteAnimation_SmashDaisakuCached_08 $0D00CC */
/* @external SpriteAnimation_SmashDaisakuCached_09 $0D013C */
/* @external SpriteAnimation_SmashDaisakuCached_10 $0D027C */
/* @external SpriteAnimation_SmashDaisakuCached_11 $0D0314 */
/* @external SpriteAnimation_SmashDaisakuController_07 $0D0380 */
/* @external SpriteAnimation_SmashDaisakuController_08 $0D03F4 */
/* @external SpriteAnimation_SmashDaisakuController_09 $0D0424 */
/* @external SpriteAnimation_SmashDaisakuController_10 $0D045C */
/* END MODULE OWNERSHIP */
/*
 * Smash Daisaku / Final Great Soldier controller (selector $0380, slot $E0).
 *
 * Stage 5 places selector $0380 in fixed A800: banners, two combat rounds,
 * then C980 post-defeat handoff and retirement. Flying Battleship instead
 * calls the alternate constructor on its existing finale record; final defeat
 * returns a high-byte completion latch to that outer controller for Orange.
 * Both use the shared lifecycle, boss record view and cached renderer, with
 * separate grab/captured-player links and appearance/escort child views.
 * Allocation does not clear unlisted fields. Gameplay_ApplyRecordMotion owns
 * movement; the pool scheduler clears contacts, culls and retires records.
 * The renderer owns SAT/DMA output.
 * This controller has no direct hardware writes.
 * The reset prefix at 030C6E has no identified maintained-source root. Capture
 * scratch $80E8 has a bounded write but no proved downstream meaning. Invalid
 * phase/table offsets and stale nonzero grab links are outside the caller domain.
 */

    .section .rom.smash_daisaku_controller,"ax",@progbits

    .global SmashDaisaku_Update
    .global SmashDaisaku_InitializeFlyingBattleshipPhase
    .global SmashDaisaku_Return
    .global SmashDaisaku_InitializeCombatRecord
    .global SmashDaisaku_UpdateFacingFromTarget
    .global SmashDaisaku_PostUpdate

    .extern Angle_FromDeltaXY
    .extern AuxiliaryRecordPools_Clear
    .extern AwardScore
    .extern AppearanceScript_BurstPal3
    .extern AppearanceScriptStep_BurstPal0FlickerMediumTail
    .extern AppearanceScriptStep_SmashDaisakuController_01
    .extern BannerText_INeverDie
    .extern BannerMessageLists
    .extern DeltaToNearerPlayer
    .extern FindFreeRecord_D400
    .extern SharedCombat_VisibilityDurationByDifficulty
    .extern SceneRelativeRecord_SetYFromPlaneBOffsetD0
    .extern Palette_LoadDefaultSecondaryTriple
    .extern PickTargetPlayerByFrameBit
    .extern SceneTiming_CompareRankSpeedPlusFramePhaseToRandomByte
    .extern SharedWordTimedSpriteMapping_Final
    .extern SharedWordTimedSpriteMapping_FinalDescent
    .extern SharedCachedSpriteFrame_FinalTargetImpact
    .extern SharedWordTimedSpriteMapping_Idle
    .extern SharedWordTimedSpriteMapping_Approach
    .extern SoundCommandQueue_Enqueue
    .extern PackedSpriteAnimation_PackedBankA_68
    .extern PackedSpriteAnimation_PackedBankA_48
    .extern PackedSpriteAnimation_PackedBankA_47
    .extern SpriteAnimation_SmashDaisakuController_01
    .extern SpriteAnimation_SmashDaisakuCached_05
    .extern SpriteAnimation_SmashDaisakuController_02
    .extern SpriteAnimation_SmashDaisakuCached_06
    .extern SpriteAnimation_SmashDaisakuCached_07
    .extern SpriteAnimation_SmashDaisakuController_03
    .extern SpriteAnimation_SmashDaisakuController_04
    .extern SpriteAnimation_SmashDaisakuController_05
    .extern SpriteAnimation_SmashDaisakuController_06
    .extern SpriteAnimation_SmashDaisakuCached_08
    .extern SpriteAnimation_SmashDaisakuCached_09
    .extern SpriteAnimation_SmashDaisakuCached_10
    .extern SpriteAnimation_SmashDaisakuCached_11
    .extern SpriteAnimation_SmashDaisakuController_07
    .extern SpriteAnimation_SmashDaisakuController_08
    .extern SpriteAnimation_SmashDaisakuController_09
    .extern SpriteAnimation_SmashDaisakuController_10

    .extern SineTable
    .extern CosineTable
    .include "../../gnu/game_ram.inc"
#include "../../gnu/objects/collision_fields.inc"
    .include "../../gnu/objects/render_fields.inc"
    .include "../../gnu/objects/record_fields.inc"
    .include "../../gnu/objects/selectors.inc"
    .include "../../gnu/objects/smash_daisaku_fields.inc"
    .include "../../gnu/objects/appearance_record_fields.inc"
    .include "../../gnu/hardware/vdp.inc"
    .include "../../gnu/banner_modes.inc"
    .include "../../gnu/trig_wave.inc"
    .include "../../gnu/sound/sound_control.inc"

/* DFA0's three packed streams use tile base $300 in the shared stage uploads
 * at VRAM $6000/$8000; all 12 frames fit those resident runs. Stage 5's two
 * map profiles do not replace them. This is separate from A800's cached blobs. */
    .equ SdAnim_AuxInit, PackedSpriteAnimation_PackedBankA_68
    .equ SdAnim_IntroBannerSlide, PackedSpriteAnimation_PackedBankA_48
    .equ SdAnim_IntroBannerExit, PackedSpriteAnimation_PackedBankA_47

/* Combat mapping streams are kept local to the lifecycle transitions that
 * select them.  Several streams recur in more than one phase, so each alias
 * describes the controller state rather than exposing the cache address. */
    .equ SdAnim_GroundRecovEntry, SpriteAnimation_SmashDaisakuController_05
    .equ SdAnim_GroundRecov, SpriteAnimation_SmashDaisakuController_06
    .equ SdAnim_AirRecov, SpriteAnimation_SmashDaisakuCached_08
    .equ SdAnim_Neutral, SpriteAnimation_SmashDaisakuCached_05
    .equ SdAnim_BattleshipEntry, SpriteAnimation_SmashDaisakuCached_07
    .equ SdAnim_NeutralRecov, SpriteAnimation_SmashDaisakuCached_07
    .equ SdAnim_AerialAttack, SpriteAnimation_SmashDaisakuController_08
    .equ SdAnim_AttackWindup, SpriteAnimation_SmashDaisakuController_04
    .equ SdAnim_LandingTrans, SpriteAnimation_SmashDaisakuController_03
    .equ SdAnim_GroundLanding, SpriteAnimation_SmashDaisakuCached_06
    .equ SdAnim_RadialCharge, SpriteAnimation_SmashDaisakuController_09
    .equ SdAnim_RadialLoop, SpriteAnimation_SmashDaisakuController_02
    .equ SdAnim_EdgeTurn, SpriteAnimation_SmashDaisakuController_02
    .equ SdAnim_EdgeLeap, SpriteAnimation_SmashDaisakuController_02
    .equ SdAnim_GrabSetup, SpriteAnimation_SmashDaisakuCached_09
    .equ SdAnim_GrabDisplay, SpriteAnimation_SmashDaisakuCached_10
    .equ SdAnim_BurstPrep, SpriteAnimation_SmashDaisakuController_10
    .equ SdAnim_BurstRecov, SpriteAnimation_SmashDaisakuController_02
    .equ SdAnim_BounceRecov, SpriteAnimation_SmashDaisakuController_06
    .equ SdAnim_MinionSpawn, SpriteAnimation_SmashDaisakuController_07

/* Opening banner phases drive the controller record itself; the auxiliary
 * banner record uses the packed streams named above. */
    .equ SdAnim_IntroBodySlide, SpriteAnimation_SmashDaisakuCached_07
    .equ SdAnim_IntroBodyHold, SpriteAnimation_SmashDaisakuCached_06
    .equ SdAnim_IntroBodyFade, SpriteAnimation_SmashDaisakuCached_05
    .equ SdAnim_IntroBodyExit, SpriteAnimation_SmashDaisakuCached_09
    .equ SdAnim_IntroBodyFlight, SpriteAnimation_SmashDaisakuController_01
    .equ SdAnim_IntroBodyRecov, SpriteAnimation_SmashDaisakuCached_07
    .equ SdAnim_IntroNameAdv, SpriteAnimation_SmashDaisakuCached_11

/* Defeat presentation and shared reset helpers use the same cached bank but represent
 * distinct lifecycle transitions in the controller. */
    .equ SdAnim_DefeatLaunch, SpriteAnimation_SmashDaisakuController_04
    .equ SdAnim_DefeatLaunchAlt, SpriteAnimation_SmashDaisakuController_06
    .equ SdAnim_DefeatLandRecov, SpriteAnimation_SmashDaisakuController_01
    .equ SdAnim_SecondReveal, SpriteAnimation_SmashDaisakuCached_10
    .equ SdAnim_SecondDefeatBan, SpriteAnimation_SmashDaisakuCached_10
    .equ SdAnim_SecondExitLaunch, SpriteAnimation_SmashDaisakuController_04
    .equ SdAnim_DefeatReset, SpriteAnimation_SmashDaisakuController_04
    .equ SdAnim_SetPieceChild, SpriteAnimation_SmashDaisakuController_09
    .equ SdAnim_BurstEntryReset, SpriteAnimation_SmashDaisakuController_02
    .equ SdAnim_NeutralSetup, SpriteAnimation_SmashDaisakuCached_07
    .equ SdAnim_BurstEntry, SpriteAnimation_SmashDaisakuController_02
    .equ SdAnim_JumpRise, SpriteAnimation_SmashDaisakuController_02
    /* PhaseTimer low-byte (+$1C03) cadence bits: bit 2 alternates defeat anims, bit 4 alternates facing. */
    .equ SdTimer_AnimToggleBit, 2
    .equ SdTimer_FacingToggleBit, 4
    /* Reset values for ArenaMotionFlags (+$1C14) and AttackPhase/ActionFlags (+$1C18). */
    .equ SdArena_Upward, 0x00
    .equ SdAction_None, 0x00
    /* High-byte bit 3 of BehaviourFlags (+$56) signals final defeat display complete to FlyingBattleshipFinale. */
    .equ SdBehav_FinalDefeatDoneBit, 3
    /* Outer FlyingBattleshipFinale phase $1C (AwaitSmashDaisakuDefeat) in DisplayRecordPhase (+$04). */
    .equ SdOuter_Phase_AwaitDefeat, 0x1C
    /* FramePhase (+$1C08): high-byte bit 2 ($0400) arms sweep; low-6-bit mask paces falling pieces. */
    .equ SdFrame_Reset, 0x00
    .equ SdFrame_SweepReadyBit, 2
    .equ SdFrame_PieceCadenceMask, 0x3F
    /* OpeningSceneFlags ($8080) bit 1: signals intro release / escort dismiss. */
    .equ SdScene_IntroReleaseBit, 1

/*
 * Shared encounter update; Flying Battleship reuses its A800 finale record.
 * @input A5.l controller with cached-render extension and valid record/player links
 * @note Shared lifecycle $9C00 in 0..$E4, stride 4; rank/difficulty table offsets
 * @trash A0 A1 A2 D0 D1 D2 D3 D4 D5 D6 D7
 * @effect advances shared frame phase; vitality/contact/linked-player preemption,
 *         arena constraints, phase dispatch, fixed/ordinary children, score,
 *         banner/palette/event/retirement requests, then flash/immunity epilogue.
 * @note A3-A6 preserved; no public CCR result or direct hardware writes. The
 *       Shared phase is independent of the record's +$04. The outer Flying
 *       controller owns final completion; the scheduler owns final retirement.
 */
SmashDaisaku_Update:
    bsr.opt  SmashDaisaku_DispatchPhase
    bra.w  SmashDaisaku_PostUpdate
/*
 * Increment the shared frame word, then preempt the current phase in order:
 * defeat unless low-byte bit 4 inhibits it; arena clamp unless low-byte bit 1
 * inhibits it; contact recovery; player-link capture. Defeat picks high-byte
 * bit 7 before bit 5. A chosen phase executes immediately through the long table.
 * Clamp changes integer words only; CMP/BPL thresholds use N, not N xor V.
 * Awards are packed BCD: 1, 99999, 23005. Credit policy bits 7/6 select
 * P1/P2 even when inactive; the shared adder clears D0.w after P1, so BOTH
 * credits give P2 respectively 0, 90000, 20000. Defeat skips arena/contact
 * handling; reset installs $60, then A8/C4 immediately decrement it to $5F.
 * B4 instead applies gravity to the reset impulse in this same call.
 */
SmashDaisaku_DispatchPhase:
    addq.w  #0x1, SmashDaisaku_FramePhase.w
    btst  #SmashDaisaku_Behaviour_DefeatSequenceBit, SmashDaisaku_BehaviourFlagsByte(a5)
    bne.opt  SmashDaisaku_ConstrainArenaPosition
    move.w  recVitality(a5), d0
    bpl.opt  SmashDaisaku_ConstrainArenaPosition
    btst  #SmashDaisaku_Behaviour_FlyingFormBit, SmashDaisaku_BehaviourFlags(a5)
    bne.opt  SmashDaisaku_HandleDefeatAfterFinalPhase
    btst  #SmashDaisaku_Behaviour_SecondaryFormBit, SmashDaisaku_BehaviourFlags(a5)
    bne.opt  SmashDaisaku_HandleDefeatAfterSecondaryPhase
    moveq  #1, d0 /* 1 pt (BCD) */
    jsr  AwardScore.l
    move.w  #SmashDaisaku_Phase_FirstDefeatLaunch, SmashDaisaku_LifecyclePhase.w
    move.w  #SmashDaisaku_Behaviour_FirstDefeat, SmashDaisaku_BehaviourFlags(a5)
    bsr.w  SmashDaisaku_ResetForDefeat
    bra.w  SmashDaisaku_DispatchCurrentPhase
SmashDaisaku_HandleDefeatAfterSecondaryPhase:
    move.l  #0x99999, d0 /* 99,999 pts (BCD) */
    jsr  AwardScore.l
    move.w  #SmashDaisaku_Phase_SecondDefeatLanding, SmashDaisaku_LifecyclePhase.w
    move.w  #SmashDaisaku_Behaviour_SecondDefeat, SmashDaisaku_BehaviourFlags(a5)
    bsr.w  SmashDaisaku_ResetForSecondDefeatWithImpulse
    bsr.w  SmashDaisaku_RetireFixedBurstPieces
    bra.w  SmashDaisaku_DispatchCurrentPhase
SmashDaisaku_HandleDefeatAfterFinalPhase:
    move.l  #0x23005, d0 /* 23,005 pts (BCD) */
    jsr  AwardScore.l
    move.w  #SmashDaisaku_Phase_FinalDefeatLaunch, SmashDaisaku_LifecyclePhase.w
    move.w  #SmashDaisaku_Behaviour_FinalDefeat, SmashDaisaku_BehaviourFlags(a5)
    bsr.w  SmashDaisaku_ResetForDefeat
    bra.w  SmashDaisaku_DispatchCurrentPhase
SmashDaisaku_ConstrainArenaPosition:
    btst  #SmashDaisaku_Behaviour_ArenaUnclampedBit, SmashDaisaku_BehaviourFlagsByte(a5)
    bne.opt  SmashDaisaku_HandleContactCollision
    bclr  #SmashDaisaku_Behaviour_AtRightArenaEdgeBit, SmashDaisaku_BehaviourFlagsByte(a5)
    bclr  #SmashDaisaku_Behaviour_AtLeftArenaEdgeBit, SmashDaisaku_BehaviourFlagsByte(a5)
    cmpi.w  #0x94, recScreenX(a5)
    bpl.opt  SmashDaisaku_ClampRightArenaBoundary
    bset  #SmashDaisaku_Behaviour_AtLeftArenaEdgeBit, SmashDaisaku_BehaviourFlagsByte(a5)
    cmpi.w  #0x90, recScreenX(a5)
    bpl.opt  SmashDaisaku_ClampRightArenaBoundary
    move.w  #0x92, recScreenX(a5)
    bra.opt  SmashDaisaku_ClampArenaFloor
SmashDaisaku_ClampRightArenaBoundary:
    cmpi.w  #0x1AC, recScreenX(a5)
    bmi.opt  SmashDaisaku_ClampArenaFloor
    bset  #SmashDaisaku_Behaviour_AtRightArenaEdgeBit, SmashDaisaku_BehaviourFlagsByte(a5)
    cmpi.w  #0x1B0, recScreenX(a5)
    bmi.opt  SmashDaisaku_ClampArenaFloor
    move.w  #0x1AE, recScreenX(a5)
SmashDaisaku_ClampArenaFloor:
    cmpi.w  #0x140, recScreenY(a5)
    bmi.opt  SmashDaisaku_HandleContactCollision
    move.w  #0x13F, recScreenY(a5)
SmashDaisaku_HandleContactCollision:
/* Damage-list-2 status is a request, not a level-triggered new attack. A
 * positive +58 cooldown skips recovery; zero retries; negative also clears
 * vertical flip. Consuming policy bit 4 or exhausting +5C selects airborne
 * recovery. Countdown recoveries dispatch immediately and skip player capture;
 * falling recovery continues into capture handling before its phase executes. */
    btst  #CollisionStatus_Damage2SubjectBit, recCollisionStatus(a5)
    beq.w  SmashDaisaku_HandleLinkedCollision
    btst  #SmashDaisaku_Behaviour_CaptureActiveBit, SmashDaisaku_BehaviourFlagsByte(a5)
    bne.w  SmashDaisaku_HandleLinkedCollision
    move.w  SmashDaisaku_ContactCooldown(a5), d0
    beq.opt  SmashDaisaku_ResolveContactRecovery
    bpl.w  SmashDaisaku_HandleLinkedCollision
    bclr  #VDP_TileVFlipHighByteBit, recTileAttributes(a5)
SmashDaisaku_ResolveContactRecovery:
    bclr  #CollisionPolicy_ReceivedAttackTagBit, recCollisionPolicy(a5)
    bne.opt  SmashDaisaku_BeginAirborneRecovery
    subq.w  #0x1, SmashDaisaku_ContactBudget(a5)
    bmi.opt  SmashDaisaku_BeginAirborneRecovery
    move.w  #0x0, recWordMappingTimer(a5)
    btst  #SmashDaisaku_Behaviour_AirborneBit, SmashDaisaku_BehaviourFlagsByte(a5)
    bne.opt  SmashDaisaku_BeginGroundedRecovery
    move.w  #SmashDaisaku_Phase_LandingCountdown, SmashDaisaku_LifecyclePhase.w
    move.w  #0x3, SmashDaisaku_ContactCooldown(a5)
    move.l  #SdAnim_GroundRecovEntry, recMappingFrame(a5)
    move.l  #0x0, recMotionX(a5)
    move.l  #0x0, recMotionY(a5)
    bra.w  SmashDaisaku_DispatchCurrentPhase
SmashDaisaku_BeginGroundedRecovery:
    move.w  #SmashDaisaku_Phase_AttackCountdown, SmashDaisaku_LifecyclePhase.w
    move.w  #0x4, SmashDaisaku_ContactCooldown(a5)
    move.l  #SdAnim_GroundRecov, recMappingFrame(a5)
    bra.w  SmashDaisaku_DispatchCurrentPhase
SmashDaisaku_BeginAirborneRecovery:
    move.w  #SmashDaisaku_Phase_FallAndLand, SmashDaisaku_LifecyclePhase.w
    move.w  #SdArena_Upward, SmashDaisaku_ArenaMotionFlags.w
    move.l  #-0x30000, recMotionY(a5)
    move.w  #0xA, SmashDaisaku_PhaseTimer.w
    bsr.w  SmashDaisaku_ChooseRecoveryTimers
    move.w  #0x0, recWordMappingTimer(a5)
    move.l  #SdAnim_AirRecov, recMappingFrame(a5)
SmashDaisaku_HandleLinkedCollision:
/* Consume policy bit 1 even for an invalid link. Only fixed P1/P2 addresses
 * from collision target +42 become the shared pursuit/capture link; this is
 * independent of collision subject +40 used by the grab states below. */
    bclr  #CollisionPolicy_HeldBit, recCollisionPolicy(a5)
    beq.opt  SmashDaisaku_DispatchCurrentPhase
    move.w  recCollisionLink42(a5), d0
    cmpi.w  #Player1Record, d0
    beq.opt  SmashDaisaku_LinkCollisionTarget
    cmpi.w  #Player2Record, d0
    bne.opt  SmashDaisaku_DispatchCurrentPhase
SmashDaisaku_LinkCollisionTarget:
    move.w  d0, SmashDaisaku_CapturedPlayerLink.w
    bclr  #VDP_TileVFlipHighByteBit, recTileAttributes(a5)
    move.l  #SdAnim_AirRecov, recMappingFrame(a5)
    move.w  #0x0, recWordMappingTimer(a5)
    move.l  #0x0, recMotionX(a5)
    move.l  #0x0, recMotionY(a5)
    bset  #SmashDaisaku_Behaviour_CaptureActiveBit, SmashDaisaku_BehaviourFlagsByte(a5)
    move.b  #CollisionMembership_None, recCollisionMembership(a5)
    move.w  #0x10, (SceneWorkspace8000+0xE8).w /* @numeric: capture writes this scratch WORD; downstream meaning unproved */
    btst  #SmashDaisaku_Behaviour_AirborneBit, SmashDaisaku_BehaviourFlagsByte(a5)
    bne.opt  SmashDaisaku_SelectAerialImpactPhase
    move.w  #SmashDaisaku_Phase_ImpactLaunch, SmashDaisaku_LifecyclePhase.w
    bra.opt  SmashDaisaku_DispatchCurrentPhase
SmashDaisaku_SelectAerialImpactPhase:
    move.w  #SmashDaisaku_Phase_AerialImpact, SmashDaisaku_LifecyclePhase.w
SmashDaisaku_DispatchCurrentPhase:
    movea.w  SmashDaisaku_LifecyclePhase.w, a0
    movea.l  SmashDaisaku_LifecyclePhaseTable(pc, a0.w), a0
    jmp  (a0)

SmashDaisaku_LifecyclePhaseTable:
/*
 * Indexed directly by a four-byte table offset in shared $9C00 (0..$E4).
 * Flying Battleship installs $48/$8020. Negative vitality with high-byte bit 7
 * enters C4 (unless low-byte bit 4 inhibits defeat), then C8 -> CC -> D0 -> D4
 * -> D8 -> DC -> E0 -> E4. CC waits for record +$04 >= $1C: for finale this
 * is the OUTER phase, not a second Smash dispatcher. E0 sets high-byte bit 3
 * (word bit 11); E4 holds until the caller receives it. Other routes stay local.
 */
    .4byte  SmashDaisaku_InitializeCombatRecord /* $00: roadway ctor -> $74 */
    .4byte  SmashDaisaku_AttackAnimationCountdown /* $04: GH_SMASH_CONTACT_RECOIL */
    .4byte  SmashDaisaku_LandingAnimationCountdown /* $08: GH_SMASH_GROUNDED_CONTACT */
    .4byte  SmashDaisaku_FallAndLand /* $0C: GH_SMASH_FALL_RECOVERY / GROUNDED_FALL */
    .4byte  SmashDaisaku_ActiveCombatControl /* $10: GH_SMASH_HOVER / GROUNDED_IDLE */
    .4byte  SmashDaisaku_JumpRise /* $14: GH_SMASH_GROUNDED_JUMP_RISE */
    .4byte  SmashDaisaku_JumpFallAndRecover /* $18: GH_SMASH_GROUNDED_JUMP_FALL */
    .4byte  SmashDaisaku_ImpactRecoveryLaunch /* $1C: GH_SMASH_GROUNDED_IMPACT_LAUNCH */
    .4byte  SmashDaisaku_BounceAndDamage /* $20: GH_SMASH_GROUNDED_IMPACT_BOUNCE */
    .4byte  SmashDaisaku_ImpactBounceTransition /* $24: GH_SMASH_AERIAL_IMPACT */
    .4byte  SmashDaisaku_ChargeTowardRadialAttack /* $28: GH_SMASH_TARGET_CHARGE */
    .4byte  SmashDaisaku_RadialAttack /* $2C: GH_SMASH_TARGET_ATTACK */
    .4byte  SmashDaisaku_SpawnedAttackMotion /* $30: GH_SMASH_FLARE_FLIGHT */
    .4byte  SmashDaisaku_ContinuousAttackSpawn /* $34: GH_SMASH_DROP_HOLD */
    .4byte  SmashDaisaku_RadialBurstApproach /* $38: GH_SMASH_SWEEP_APPROACH */
    .4byte  SmashDaisaku_RadialBurstFire /* $3C: GH_SMASH_SWEEP_FIRE */
    .4byte  SmashDaisaku_RadialBurstFinish /* $40: GH_SMASH_SWEEP_HOLD */
    .4byte  SmashDaisaku_RadialBurstTraverse /* $44: GH_SMASH_SWEEP_TRAVERSE */
    .4byte  SmashDaisaku_LeapFromArenaEdge /* $48: GH_SMASH_EDGE_LEAP */
    .4byte  SmashDaisaku_LeapLanding /* $4C: GH_SMASH_LEAP_RISE */
    .4byte  SmashDaisaku_LinkedRecordSetup /* $50: GH_SMASH_GROUNDED_GRAB */
    .4byte  SmashDaisaku_LinkedRecordRelease /* $54: GH_SMASH_GROUNDED_LIFT */
    .4byte  SmashDaisaku_LinkedRecordAnimationHold /* $58: GH_SMASH_GROUNDED_GRAB_RECOVERY */
    .4byte  SmashDaisaku_MoveTowardTargetClose /* $5C: GH_SMASH_GROUNDED_APPROACH */
    .4byte  SmashDaisaku_RetreatFromTarget /* $60: GH_SMASH_GROUNDED_RETREAT */
    .4byte  SmashDaisaku_ChooseRadialBurst /* $64: GH_SMASH_GROUNDED_BURST_ENTRY */
    .4byte  SmashDaisaku_RadialBurstPreparation /* $68: GH_SMASH_GROUNDED_BURST_PREPARE */
    .4byte  SmashDaisaku_RadialBurstRecovery /* $6C: GH_SMASH_GROUNDED_BURST_RECOVER */
    .4byte  SmashDaisaku_SpawnRankedMinions /* $70: GH_SMASH_GROUNDED_ESCORT_WINDUP */
    .4byte  SmashDaisaku_OpeningBannerSetup /* $74: GH_SMASH_INTRO_SETUP */
    .4byte  SmashDaisaku_OpeningBannerWait /* $78: GH_SMASH_INTRO_WARNING_WAIT */
    .4byte  SmashDaisaku_OpeningBannerRelease /* $7C: GH_SMASH_INTRO_RELEASE_WAIT */
    .4byte  SmashDaisaku_OpeningBannerSlide /* $80: GH_SMASH_INTRO_SLIDE */
    .4byte  SmashDaisaku_OpeningBannerHold /* $84: GH_SMASH_INTRO_HOLD */
    .4byte  SmashDaisaku_OpeningBannerFade /* $88: GH_SMASH_INTRO_FADE */
    .4byte  SmashDaisaku_OpeningBannerExit /* $8C: GH_SMASH_INTRO_EXIT */
    .4byte  SmashDaisaku_IntroImpulseWait /* $90: GH_SMASH_INTRO_IMPULSE_WAIT */
    .4byte  SmashDaisaku_IntroFlightWait /* $94: GH_SMASH_INTRO_FLIGHT_WAIT */
    .4byte  SmashDaisaku_IntroCompanionWait /* $98: GH_SMASH_INTRO_COMPANION_WAIT */
    .4byte  SmashDaisaku_IntroRecovery /* $9C: GH_SMASH_INTRO_RECOVERY */
    .4byte  SmashDaisaku_IntroNameDelay /* $A0: GH_SMASH_INTRO_NAME_DELAY */
    .4byte  SmashDaisaku_IntroNameWait /* $A4: GH_SMASH_INTRO_NAME_WAIT */
    .4byte  SmashDaisaku_FirstDefeatLaunch /* $A8: GH_SMASH_FIRST_DEFEAT_LAUNCH */
    .4byte  SmashDaisaku_FirstDefeatLanding /* $AC: GH_SMASH_FIRST_DEFEAT_LANDING */
    .4byte  SmashDaisaku_SecondFormReveal /* $B0: GH_SMASH_SECOND_FORM_REVEAL */
    .4byte  SmashDaisaku_SecondDefeatLanding /* $B4: GH_SMASH_SECOND_DEFEAT_LANDING */
    .4byte  SmashDaisaku_SecondDefeatTaunt /* $B8: GH_SMASH_SECOND_DEFEAT_TAUNT */
    .4byte  SmashDaisaku_SecondDefeatExit /* $BC: GH_SMASH_SECOND_DEFEAT_EXIT */
    .4byte  SmashDaisaku_SecondDefeatBounce /* $C0: GH_SMASH_SECOND_DEFEAT_BOUNCE */
    .4byte  SmashDaisaku_FinalDefeatLaunch /* $C4: GH_SMASH_DEFEAT_LAUNCH */
    .4byte  SmashDaisaku_FinalDefeatFall /* $C8: GH_SMASH_DEFEAT_FALL */
    .4byte  SmashDaisaku_FinalDefeatSceneWait /* $CC: GH_SMASH_DEFEAT_SCENE_WAIT */
    .4byte  SmashDaisaku_FinalDefeatPlaneEntry /* $D0: GH_SMASH_DEFEAT_PLANE_ENTRY */
    .4byte  SmashDaisaku_FinalDefeatPlaneHold /* $D4: GH_SMASH_DEFEAT_PLANE_HOLD */
    .4byte  SmashDaisaku_FinalDefeatDescent /* $D8: GH_SMASH_DEFEAT_DESCENT */
    .4byte  SmashDaisaku_FinalDefeatTargetHold /* $DC: GH_SMASH_DEFEAT_TARGET_HOLD */
    .4byte  SmashDaisaku_FinalDefeatDisplayHold /* $E0: GH_SMASH_DEFEAT_DISPLAY_HOLD */
    .4byte  SmashDaisaku_FinalDefeatFinished /* $E4: GH_SMASH_FINISHED */

/*
 * Install the normal opening in A800; the placed one-shot caller separately
 * stamps selector $0380 and clears record +$04. This is a partial constructor.
 * @input A5.l controller record with cached-render extension through +$DA
 * @preserve D0 D1 D2 D3 D4 D5 D6 D7 A0 A1 A2 A3 A4 A5 A6
 * @effect installs shared phase $74/behaviour $4022, cached tile destination,
 *         mapping, XY integer words, vitality $896, collision bounds/policy,
 *         damage, aggression budget and three shared scratch words.
 * @note Selector, +$04, XY fractions, velocities, mapping cache, links, flash
 *       countdown, shared timer and banner boss pointer survive. All GP and X
 *       preserved; NZVC from final CLR-equivalent MOVE.W, no queue/hardware writes.
 */
SmashDaisaku_InitializeCombatRecord:
    move.w  #SmashDaisaku_Phase_BannerSetup, SmashDaisaku_LifecyclePhase.w
    move.w  #SmashDaisaku_Behaviour_Opening, SmashDaisaku_BehaviourFlags(a5)
    move.w  #RecControl_RenderMovingTimedPacked, recRenderState(a5)
    move.w  #AuxiliarySpriteCache_LowTileBase|VDP_TileHFlip, recTileAttributes(a5)
    move.w  #AuxiliarySpriteCache_LowVram, recCachedTileDestination(a5)
    move.l  #SdAnim_Neutral, recMappingFrame(a5)
    move.w  #0x0, recWordMappingTimer(a5)
    move.w  #0x13C, recScreenY(a5)
    move.w  #0x1E8, recScreenX(a5)
    move.w  #0x896, recVitality(a5)
    bra.opt  SmashDaisaku_CompleteInitialization
/*
 * Start Smash Daisaku's Flying Battleship encounter with vitality counter $207.
 * The caller deliberately reuses its selector-$0284 finale record;
 * this routine installs only Smash Daisaku's shared lifecycle phase and fields.
 * @input A5.l fixed A800 finale record with cached-render extension
 * @preserve D0 D1 D2 D3 D4 D5 D6 D7 A0 A1 A2 A3 A4 A5 A6
 * @effect installs shared phase $48, behavior $8020, active short link/banner,
 *         mapping/vitality/collision/damage, aggression budget and shared scratch.
 *         Selector, outer +$04, XY/motion/fractions/render/tiles/cache survive.
 * @note All GP preserved; no public CCR result, allocation or hardware writes.
 */
SmashDaisaku_InitializeFlyingBattleshipPhase:
    move.w  #SmashDaisaku_Phase_EdgeLeap, SmashDaisaku_LifecyclePhase.w
    move.w  #SmashDaisaku_Behaviour_FlyingBattleship, SmashDaisaku_BehaviourFlags(a5)
    move.w  #BannerMode_BossBarBegin, BannerMode.w
    move.w  a5, SmashDaisaku_ActiveRecordPointer.w
    move.l  #SdAnim_BattleshipEntry, recMappingFrame(a5)
    move.w  #0x0, recWordMappingTimer(a5)
    move.w  #0x207, recVitality(a5)
SmashDaisaku_CompleteInitialization:
    move.b  #0x90, recRenderPriorityBucket(a5)
    move.b  #CollisionPolicy_AttackTagMask, recCollisionPolicy(a5)
    move.l  #RecBounds(-8, 8, -18, 18), recSecondaryBoundsLocalTop(a5)
    move.l  #RecBounds(-12, 16, -16, 16), recPrimaryBoundsLocalTop(a5)
    move.w  #0x12, recDamage(a5)
    move.w  #0x7, SmashDaisaku_ContactBudget(a5)
    move.w  RandomState.w, SmashDaisaku_FramePhase.w
    move.w  #SdArena_Upward, SmashDaisaku_ArenaMotionFlags.w
    move.w  #SdAction_None, SmashDaisaku_AttackPhase.w
/* Shared no-op return used by the placed scene effects.
 * @preserve D0 D1 D2 D3 D4 D5 D6 D7 A0 A1 A2 A3 A4 A5 A6
 * @note CCR/X unchanged; no RAM/queue/hardware writes; consumes return address.
 */
SmashDaisaku_Return:
    rts
/* Combat $10 chooses a grab (<26 pixels), then approach/retreat on timer
 * expiry; no-player $FFFF is rejected here, unlike the range helpers.
 * Grounded choice uses scene-frame HIGH-byte bit 3 (word bit 11), not bit 3
 * of the word. Vitality <$320 forces retreat. Airborne combat damps X but
 * overwrites the computed Y acceleration with alternating +/-0.75 pulses;
 * expiry enters spawned attack $30. Neither path integrates position. */
SmashDaisaku_ActiveCombatControl:
    btst  #SmashDaisaku_Behaviour_AirborneBit, SmashDaisaku_BehaviourFlagsByte(a5)
    bne.opt  SmashDaisaku_HandleAirborneMotion
    bsr.w  SmashDaisaku_UpdateFacingFromTarget
    tst.w  d0
    bmi.opt  SmashDaisaku_WaitForTargetWindow
    cmpi.w  #0x1A, d0
    bmi.w  SmashDaisaku_EnterLinkedRecordSetup
SmashDaisaku_WaitForTargetWindow:
    subq.w  #0x1, SmashDaisaku_PhaseTimer.w
    bpl.opt  SmashDaisaku_Return
    move.l  #SdAnim_Neutral, recMappingFrame(a5)
    move.w  #0x0, recWordMappingTimer(a5)
    cmpi.w  #0x320, recVitality(a5)
    bmi.opt  SmashDaisaku_EnterRetreatPhase
    btst  #0x3, SceneFrameCounter.w
    bne.opt  SmashDaisaku_ChooseRetreatOrApproachPhase
SmashDaisaku_EnterApproachPhase:
    move.w  #SmashDaisaku_Phase_Approach, SmashDaisaku_LifecyclePhase.w
    rts
SmashDaisaku_ChooseRetreatOrApproachPhase:
    move.w  SceneFrameCounter.w, d0
    andi.w  #0x1FF, d0
    beq.opt  SmashDaisaku_EnterApproachPhase
SmashDaisaku_EnterRetreatPhase:
    move.w  #SmashDaisaku_Phase_Retreat, SmashDaisaku_LifecyclePhase.w
    rts
SmashDaisaku_HandleAirborneMotion:
    bsr.w  SmashDaisaku_MaybeQueueFlightVoice
    bsr.w  SmashDaisaku_DampHoverVelocity
    subq.w  #0x1, SmashDaisaku_PhaseTimer.w
    bpl.opt  SmashDaisaku_SetUpwardPulse
    move.w  #SmashDaisaku_Phase_AttackMotion, SmashDaisaku_LifecyclePhase.w
    move.l  #SdAnim_AerialAttack, recMappingFrame(a5)
    move.w  #0x0, recWordMappingTimer(a5)
SmashDaisaku_SetUpwardPulse:
    btst  #SceneFrame_2FrameToggleBit, SceneFrameCounter_LowByte.w
    bne.opt  SmashDaisaku_SetDownwardPulse
    move.l  #-0xC000, recMotionY(a5)
    rts
SmashDaisaku_SetDownwardPulse:
    move.l  #0xC000, recMotionY(a5)
    rts
/* Contact recovery $04/$08 uses record +$58, not the shared phase timer.
 * $04 steers/spawns while waiting; pre-decrement 2 selects windup, negative
 * result returns to Combat with timer -1 and advances frame phase by four.
 * $08 instead selects landing on pre-decrement 1, holds motion, and returns
 * with the neutral mapping. The renderer owns each mapping's timing. */
SmashDaisaku_AttackAnimationCountdown:
    bsr.w  SmashDaisaku_SteerArenaVelocity
    bsr.w  SmashDaisaku_EmitFlare
    cmpi.w  #0x2, SmashDaisaku_ContactCooldown(a5)
    bne.opt  SmashDaisaku_SelectAttackAnimation
    move.l  #SdAnim_AttackWindup, recMappingFrame(a5)
    move.w  #0x0, recWordMappingTimer(a5)
SmashDaisaku_SelectAttackAnimation:
    subq.w  #0x1, SmashDaisaku_ContactCooldown(a5)
    bpl.opt  SmashDaisaku_CountDownAttackAnimation
    move.w  #SmashDaisaku_Phase_Combat, SmashDaisaku_LifecyclePhase.w
    move.w  #0xFFFF, SmashDaisaku_PhaseTimer.w
    move.l  #SdAnim_AerialAttack, recMappingFrame(a5)
    move.w  #0x0, recWordMappingTimer(a5)
    addq.w  #0x4, SmashDaisaku_FramePhase.w
SmashDaisaku_CountDownAttackAnimation:
    rts
SmashDaisaku_LandingAnimationCountdown:
    cmpi.w  #0x1, SmashDaisaku_ContactCooldown(a5)
    bne.opt  SmashDaisaku_SelectLandingAnimation
    move.l  #SdAnim_LandingTrans, recMappingFrame(a5)
    move.w  #0x0, recWordMappingTimer(a5)
SmashDaisaku_SelectLandingAnimation:
    subq.w  #0x1, SmashDaisaku_ContactCooldown(a5)
    bpl.opt  SmashDaisaku_CountDownLandingAnimation
    move.w  #SmashDaisaku_Phase_Combat, SmashDaisaku_LifecyclePhase.w
    move.w  #0xFFFF, SmashDaisaku_PhaseTimer.w
    move.l  #SdAnim_NeutralRecov, recMappingFrame(a5)
    move.w  #0x0, recWordMappingTimer(a5)
SmashDaisaku_CountDownLandingAnimation:
    rts
/* $0C applies +0.25 gravity; only nonnegative resulting Y motion can exit.
 * Airborne form expires its phase timer into Combat without a floor test.
 * Grounded form pins integer Y=$13C, clears both motions and waits 12 ticks.
 * Fractions survive; this handler does not integrate position. */
SmashDaisaku_FallAndLand:
    addi.l  #0x4000, recMotionY(a5)
    bmi.opt  SmashDaisaku_ContinueFalling
    btst  #SmashDaisaku_Behaviour_AirborneBit, SmashDaisaku_BehaviourFlagsByte(a5)
    beq.opt  SmashDaisaku_LandAtArenaFloor
    subq.w  #0x1, SmashDaisaku_PhaseTimer.w
    bpl.opt  SmashDaisaku_ContinueFalling
    move.w  #SmashDaisaku_Phase_Combat, SmashDaisaku_LifecyclePhase.w
    move.w  #0xFFFF, SmashDaisaku_PhaseTimer.w
    move.l  #SdAnim_AerialAttack, recMappingFrame(a5)
    move.w  #0x0, recWordMappingTimer(a5)
    rts
SmashDaisaku_LandAtArenaFloor:
    cmpi.w  #0x13C, recScreenY(a5)
    bmi.opt  SmashDaisaku_ContinueFalling
    move.w  #SmashDaisaku_Phase_Combat, SmashDaisaku_LifecyclePhase.w
    move.w  #0xC, SmashDaisaku_PhaseTimer.w
    move.w  #0x13C, recScreenY(a5)
    move.l  #0x0, recMotionX(a5)
    move.l  #0x0, recMotionY(a5)
    move.l  #SdAnim_GroundLanding, recMappingFrame(a5)
    move.w  #0x0, recWordMappingTimer(a5)
SmashDaisaku_ContinueFalling:
    rts
/* Impact chain: $1C->$20 (grounded) or $24->$28 (airborne).
 * Consume policy bit 1 and hold if it was set. Otherwise consume bit 4;
 * absent bit 4 installs Y=-4, then advance and face opposite X motion.
 * Airborne $24 sets timer 16 only after this launch actually advances.
 * Grounded $20 descends to $13C, loses vitality $17C, halves signed X motion,
 * installs Y=-3.140625 and returns through JumpRise with new flash/budget. */
/* @input A5.l boss; policy bits 1/4 and signed X motion
 * @effect consume impact policy and, unless held, launch/advance/face as above
 * @preserve D0 D1 D2 D3 D4 D5 D6 D7 A0 A1 A2 A3 A4 A5 A6
 * @note CCR internal; no allocation, queue or hardware writes.
 */
SmashDaisaku_ImpactRecoveryLaunch:
    bclr  #CollisionPolicy_HeldBit, recCollisionPolicy(a5)
    bne.opt  SmashDaisaku_FinishImpactTransition
    bclr  #CollisionPolicy_ReceivedAttackTagBit, recCollisionPolicy(a5)
    bne.opt  SmashDaisaku_AdvanceFromImpact
    move.l  #-0x40000, recMotionY(a5)
SmashDaisaku_AdvanceFromImpact:
    addq.w  #SmashDaisaku_LifecyclePhaseStride, SmashDaisaku_LifecyclePhase.w
    btst  #0x7, recMotionX(a5)
    beq.opt  SmashDaisaku_SetImpactFacingFlag
    bclr  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    rts
SmashDaisaku_SetImpactFacingFlag:
    bset  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
SmashDaisaku_FinishImpactTransition:
    rts
SmashDaisaku_BounceAndDamage:
    addi.l  #0x4000, recMotionY(a5)
    bmi.opt  SmashDaisaku_ContinueBounce
    cmpi.w  #0x13C, recScreenY(a5)
    bmi.opt  SmashDaisaku_ContinueBounce
    move.w  #SmashDaisaku_Phase_JumpRise, SmashDaisaku_LifecyclePhase.w
    move.b  #(1<<CollisionList2Bit|1<<CollisionList6Bit), recCollisionMembership(a5)
    bclr  #SmashDaisaku_Behaviour_CaptureActiveBit, SmashDaisaku_BehaviourFlagsByte(a5)
    move.w  #0x13C, recScreenY(a5)
    subi.w  #0x17C, recVitality(a5)
    move.l  recMotionX(a5), d0
    asr.l  #0x1, d0
    move.l  d0, recMotionX(a5)
    move.l  #-0x32400, recMotionY(a5)
    move.l  #SdAnim_BounceRecov, recMappingFrame(a5)
    move.w  #0x0, recWordMappingTimer(a5)
    bra.w  SmashDaisaku_ChooseRecoveryTimers
SmashDaisaku_ContinueBounce:
    rts
SmashDaisaku_ImpactBounceTransition:
    bsr.w  SmashDaisaku_ImpactRecoveryLaunch
    cmpi.w  #SmashDaisaku_Phase_AerialImpact, SmashDaisaku_LifecyclePhase.w
    beq.opt  SmashDaisaku_ResetBounceTimer
    move.w  #0x10, SmashDaisaku_PhaseTimer.w
SmashDaisaku_ResetBounceTimer:
    rts
/* Captured-player pursuit $28->$2C: steer only while pre-timer <12;
 * expiry installs the 26-tick radial attack. $2C steers and emits an
 * acceleration-script child every fourth scene frame; expiry resets Combat
 * with policy $20/timer 32 and reverses facing, retaining accumulated motion.
 * The captured-player short link is separate from the grab subject link. */
SmashDaisaku_ChargeTowardRadialAttack:
    cmpi.w  #0xC, SmashDaisaku_PhaseTimer.w
    bpl.opt  SmashDaisaku_CountDownChargeToRadialAttack
    bsr.w  SmashDaisaku_SteerTowardPursuitTarget
SmashDaisaku_CountDownChargeToRadialAttack:
    subq.w  #0x1, SmashDaisaku_PhaseTimer.w
    bpl.opt  SmashDaisaku_WaitForRadialAttackEntry
    addq.w  #SmashDaisaku_LifecyclePhaseStride, SmashDaisaku_LifecyclePhase.w
    move.w  #0x1A, SmashDaisaku_PhaseTimer.w
    move.b  #(1<<CollisionList2Bit|1<<CollisionList3Bit), recCollisionMembership(a5)
    move.w  #0x12, recDamage(a5)
    move.l  #SdAnim_RadialCharge, recMappingFrame(a5)
    move.w  #0x0, recWordMappingTimer(a5)
SmashDaisaku_WaitForRadialAttackEntry:
    rts
SmashDaisaku_RadialAttack:
    bsr.w  SmashDaisaku_MaybeQueueFlightVoice
    bsr.w  SmashDaisaku_SteerTowardPursuitTarget
    bsr.w  SmashDaisaku_MaybeEmitAcceleratingFlare
    subq.w  #0x1, SmashDaisaku_PhaseTimer.w
    bpl.w  SmashDaisaku_Return
    move.w  #0x20, SmashDaisaku_PhaseTimer.w
    move.l  #SdAnim_RadialLoop, recMappingFrame(a5)
    bsr.w  SmashDaisaku_ResetCombatWithDefaultPolicy
    eori.w  #VDP_TileHFlip, recTileAttributes(a5)
    rts
/* Jump $14 advances when gravity makes Y motion nonnegative. Recovery $18
 * tests integer Y >=$13C WITHOUT testing Y-motion sign, then pins Y, clears
 * motion/contact cooldown, restores membership and Combat with timer 4.
 * Edge leap $48/$4C instead returns as soon as Y motion is nonnegative;
 * it does not pin position or clear either velocity. */
SmashDaisaku_JumpRise:
    addi.l  #0x4000, recMotionY(a5)
    bmi.opt  SmashDaisaku_ContinueJumpRise
    addq.w  #SmashDaisaku_LifecyclePhaseStride, SmashDaisaku_LifecyclePhase.w
SmashDaisaku_ContinueJumpRise:
    rts
SmashDaisaku_JumpFallAndRecover:
    addi.l  #0x4000, recMotionY(a5)
    cmpi.w  #0x13C, recScreenY(a5)
    bmi.opt  SmashDaisaku_ContinueJumpFall
    move.w  #SmashDaisaku_Phase_Combat, SmashDaisaku_LifecyclePhase.w
    move.w  #0x13C, recScreenY(a5)
    move.l  #0x0, recMotionX(a5)
    move.l  #0x0, recMotionY(a5)
    move.w  #0x4, SmashDaisaku_PhaseTimer.w
    bclr  #SmashDaisaku_Behaviour_CaptureActiveBit, SmashDaisaku_BehaviourFlagsByte(a5)
    move.w  #0x0, SmashDaisaku_ContactCooldown(a5)
    move.b  #(1<<CollisionList2Bit|1<<CollisionList6Bit), recCollisionMembership(a5)
    move.l  #SdAnim_NeutralRecov, recMappingFrame(a5)
    move.w  #0x0, recWordMappingTimer(a5)
SmashDaisaku_ContinueJumpFall:
    rts
SmashDaisaku_SpawnedAttackMotion:
/* D0 parity after Variant4 is intentionally allocator-dependent: success
 * replaces it with the random Y offset, full pool with the last selector;
 * skipped allocation leaves frame&3. It is not simply scene-frame parity. */
    bsr.w  SmashDaisaku_MaybeQueueFlightVoice
    move.w  SceneFrameCounter.w, d0
    andi.w  #0xFF, d0
    cmpi.w  #0x3F, d0
    bpl.opt  SmashDaisaku_OffsetSpawnBelow
    bsr.w  SmashDaisaku_EmitWideFlare
    btst  #0x0, d0
    bne.opt  SmashDaisaku_OffsetSpawnAbove
    subq.w  #0x2, recScreenY(a5)
    bra.opt  SmashDaisaku_ContinueSpawnedAttack
SmashDaisaku_OffsetSpawnAbove:
    addq.w  #0x2, recScreenY(a5)
    bra.opt  SmashDaisaku_ContinueSpawnedAttack
SmashDaisaku_OffsetSpawnBelow:
    bsr.w  SmashDaisaku_EmitFlare
SmashDaisaku_ContinueSpawnedAttack:
    bsr.w  SmashDaisaku_SteerArenaVelocity
    bra.w  SmashDaisaku_ChooseFlightAttackTransition
/* $34 returns to $30 on negative timer, but still emits/steers that call.
 * $30 may choose radial approach $38 or allocate a falling-set-piece $0384;
 * see ChooseAttackTransition for mask, phase and allocation gates. */
SmashDaisaku_ContinuousAttackSpawn:
    subq.w  #0x1, SmashDaisaku_PhaseTimer.w
    bpl.opt  SmashDaisaku_ContinuousAttackSpawnUpdate
    subq.w  #SmashDaisaku_LifecyclePhaseStride, SmashDaisaku_LifecyclePhase.w
    move.l  #SdAnim_AerialAttack, recMappingFrame(a5)
    move.w  #0x0, recWordMappingTimer(a5)
SmashDaisaku_ContinuousAttackSpawnUpdate:
    bsr.w  SmashDaisaku_MaybeQueueFlightVoice
    bsr.w  SmashDaisaku_EmitFlare
    bra.w  SmashDaisaku_SteerArenaVelocity
/* Sweeping radial chain $38->$3C->$40->$44. Horizontal/vertical pursuit
 * must both latch a turn before $38 installs the rank-selected fire delay.
 * Fire expiry clears motion and waits 12 ticks, still emitting on each call;
 * finish expiry queues $B9. Traverse drives X at +/-6 until the facing-side
 * wall latch, then returns to Combat with policy $20 and flips facing.
 * These emissions use the D400 pool, not the later fixed sixteen-slot burst. */
SmashDaisaku_RadialBurstApproach:
    bsr.w  SmashDaisaku_EmitWideFlare
    bsr.w  SmashDaisaku_UpdateVerticalFlipFromFrameBit
    bsr.w  SmashDaisaku_UpdateSweepPursuit
    move.w  SmashDaisaku_AttackPhase.w, d0
    andi.w  #SmashDaisaku_Action_TurnLatchMask, d0
    cmpi.w  #SmashDaisaku_Action_TurnLatchMask, d0
    bne.opt  SmashDaisaku_WaitForRadialBurstWindow
    addq.w  #SmashDaisaku_LifecyclePhaseStride, SmashDaisaku_LifecyclePhase.w
    move.b  #(1<<CollisionList2Bit|1<<CollisionList3Bit), recCollisionMembership(a5)
    move.b  #0xBC, recRenderPriorityBucket(a5)
    move.w  #0x14, recDamage(a5)
    movea.l  #SmashDaisaku_RadialBurstDelayByRank, a0
    move.w  RunningRank.w, d0
    move.w  (a0, d0.w), SmashDaisaku_PhaseTimer.w
SmashDaisaku_WaitForRadialBurstWindow:
    rts

SmashDaisaku_RadialBurstDelayByRank:
/*
 * Eight delays selected by the even dynamic running-rank offset.
 */
    .2byte  0x0040,0x0034,0x0030,0x002C,0x0028,0x0020,0x0018,0x0010

SmashDaisaku_RadialBurstFire:
    bsr.w  SmashDaisaku_MaybeEmitAcceleratingFlare
    bsr.w  SmashDaisaku_UpdateSweepPursuit
    subq.w  #0x1, SmashDaisaku_PhaseTimer.w
    bpl.opt  SmashDaisaku_CountDownRadialBurst
    addq.w  #SmashDaisaku_LifecyclePhaseStride, SmashDaisaku_LifecyclePhase.w
    move.w  #0xC, SmashDaisaku_PhaseTimer.w
    move.l  #0x0, recMotionY(a5)
    move.l  #0x0, recMotionX(a5)
SmashDaisaku_CountDownRadialBurst:
    rts
SmashDaisaku_RadialBurstFinish:
    bsr.w  SmashDaisaku_MaybeEmitAcceleratingFlare
    subq.w  #0x1, SmashDaisaku_PhaseTimer.w
    bpl.w  SmashDaisaku_Return
    addq.w  #SmashDaisaku_LifecyclePhaseStride, SmashDaisaku_LifecyclePhase.w
    move.b  #0xB9, d0
    jmp  SoundCommandQueue_Enqueue.l
SmashDaisaku_RadialBurstTraverse:
    bsr.w  SmashDaisaku_MaybeEmitAcceleratingFlare
    btst  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    bne.opt  SmashDaisaku_AccelerateFromArenaEdge
    btst  #SmashDaisaku_Behaviour_AtRightArenaEdgeBit, SmashDaisaku_BehaviourFlagsByte(a5)
    bne.opt  SmashDaisaku_BeginEdgeTurnAnimation
    move.l  #0x60000, recMotionX(a5)
    rts
SmashDaisaku_AccelerateFromArenaEdge:
    btst  #SmashDaisaku_Behaviour_AtLeftArenaEdgeBit, SmashDaisaku_BehaviourFlagsByte(a5)
    bne.opt  SmashDaisaku_BeginEdgeTurnAnimation
    move.l  #-0x60000, recMotionX(a5)
    rts
SmashDaisaku_BeginEdgeTurnAnimation:
    move.w  #0x20, SmashDaisaku_PhaseTimer.w
    move.l  #SdAnim_EdgeTurn, recMappingFrame(a5)
    bsr.w  SmashDaisaku_ResetCombatWithDefaultPolicy
    eori.w  #VDP_TileHFlip, recTileAttributes(a5)
    rts
SmashDaisaku_LeapFromArenaEdge:
    addq.w  #SmashDaisaku_LifecyclePhaseStride, SmashDaisaku_LifecyclePhase.w
    move.l  #SdAnim_EdgeLeap, recMappingFrame(a5)
    move.w  #0x0, recWordMappingTimer(a5)
    move.l  #0x8000, recMotionX(a5)
    move.l  #-0x40000, recMotionY(a5)
    rts
SmashDaisaku_LeapLanding:
    addi.l  #0x4000, recMotionY(a5)
    bmi.opt  SmashDaisaku_ContinueLeapFall
    move.w  #SmashDaisaku_Phase_Combat, SmashDaisaku_LifecyclePhase.w
    move.b  #(1<<CollisionList2Bit|1<<CollisionList6Bit), recCollisionMembership(a5)
    move.w  #0x20, SmashDaisaku_PhaseTimer.w
SmashDaisaku_ContinueLeapFall:
    rts
/* @input A5.l boss
 * @effect enter GrabSetup, replace behaviour/membership, clear subject link/X
 * @preserve D0 D1 D2 D3 D4 D5 D6 D7 A0 A1 A2 A3 A4 A5 A6
 * @note Y motion, mapping, timers and other fields survive; CCR internal.
 */
SmashDaisaku_EnterLinkedRecordSetup:
    move.w  #SmashDaisaku_Phase_GrabSetup, SmashDaisaku_LifecyclePhase.w
    move.w  #SmashDaisaku_Behaviour_Grab, SmashDaisaku_BehaviourFlags(a5)
    move.b  #(1<<CollisionList2Bit|1<<CollisionList6Bit|1<<CollisionList7Bit), recCollisionMembership(a5)
    move.w  #0x0, recCollisionLink40(a5)
    move.l  #0x0, recMotionX(a5)
    rts
SmashDaisaku_LinkedRecordSetup:
/* +40 is the collision engine's subject link, not an allocated child. Zero
 * cancels the grab and tries the rank/random burst gate; nonzero pins only
 * its integer XY, clears both records' motion and holds policy bit 1.
 * The caller/collision system must supply a valid short RAM record address. */
    move.w  recCollisionLink40(a5), d0
    bne.opt  SmashDaisaku_AttachGrabSubject
    move.w  #SmashDaisaku_Behaviour_SecondCombat, SmashDaisaku_BehaviourFlags(a5)
    move.b  #(1<<CollisionList2Bit|1<<CollisionList6Bit), recCollisionMembership(a5)
    bra.w  SmashDaisaku_TryEnterRadialBurstDecision
SmashDaisaku_AttachGrabSubject:
    addq.w  #SmashDaisaku_LifecyclePhaseStride, SmashDaisaku_LifecyclePhase.w
    move.b  #(1<<CollisionList7Bit), recCollisionMembership(a5)
    movea.w  d0, a0
    bset  #CollisionPolicy_HeldBit, recCollisionPolicy(a0)
    move.w  recScreenX(a5), recScreenX(a0)
    move.w  recScreenY(a5), recScreenY(a0)
    addq.w  #0x8, recScreenY(a0)
    moveq  #0, d0
    move.l  d0, recMotionX(a0)
    move.l  d0, recMotionY(a0)
    move.l  d0, recMotionX(a5)
    move.l  d0, recMotionY(a5)
    move.l  #SdAnim_GrabSetup, recMappingFrame(a5)
    move.w  #0x0, recWordMappingTimer(a5)
    move.w  #0xA, SmashDaisaku_PhaseTimer.w
    move.b  #0x90, recRenderPriorityBucket(a5)
    move.b  #0xDF, d0
    jsr  SoundCommandQueue_Enqueue.l
    cmpi.w  #0x120, recScreenX(a5)
    bmi.opt  SmashDaisaku_FaceRightForGrab
    bset  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    rts
SmashDaisaku_FaceRightForGrab:
    bclr  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    rts
SmashDaisaku_LinkedRecordRelease:
/* Phase $54 dereferences +40 unconditionally, including the expiry call.
 * Each call lifts its integer Y by one. Expiry releases policy bit 1, tags
 * bit 4 and throws at Y=-15, X=+/-2 inward; link and fractions survive. */
    movea.w  recCollisionLink40(a5), a0
    bset  #CollisionPolicy_HeldBit, recCollisionPolicy(a0)
    subq.w  #0x1, recScreenY(a0)
    subq.w  #0x1, SmashDaisaku_PhaseTimer.w
    bpl.opt  SmashDaisaku_GrabLiftReturn
    addq.w  #SmashDaisaku_LifecyclePhaseStride, SmashDaisaku_LifecyclePhase.w
    move.w  #SmashDaisaku_Behaviour_SecondCombat, SmashDaisaku_BehaviourFlags(a5)
    move.b  #(1<<CollisionList2Bit|1<<CollisionList6Bit), recCollisionMembership(a5)
    move.w  #0x60, SmashDaisaku_PhaseTimer.w
    bset  #CollisionPolicy_ReceivedAttackTagBit, recCollisionPolicy(a0)
    bclr  #CollisionPolicy_HeldBit, recCollisionPolicy(a0)
    move.l  #-0xF0000, recMotionY(a0)
    cmpi.w  #0x120, recScreenX(a5)
    bpl.opt  SmashDaisaku_ThrowGrabSubjectLeft
    move.l  #0x20000, recMotionX(a0)
    rts
SmashDaisaku_ThrowGrabSubjectLeft:
    move.l  #-0x20000, recMotionX(a0)
SmashDaisaku_GrabLiftReturn:
    rts
SmashDaisaku_LinkedRecordAnimationHold:
/* Reload mapping/timer on EVERY remaining timer <=$40, not just at equality.
 * Facing flickers from timer low-byte bit 4. Wrapped negative expiry uses the
 * neutral reset, which deliberately retains the collision-policy byte. */
    subq.w  #0x1, SmashDaisaku_PhaseTimer.w
    bmi.w  SmashDaisaku_ResumeNeutralCombat
    cmpi.w  #0x40, SmashDaisaku_PhaseTimer.w
    beq.opt  SmashDaisaku_InstallLinkedRecordAnimation
    bpl.opt  SmashDaisaku_WaitForLinkedRecordAnimationTimer
SmashDaisaku_InstallLinkedRecordAnimation:
    move.l  #SdAnim_GrabDisplay, recMappingFrame(a5)
    move.w  #0x0, recWordMappingTimer(a5)
    btst  #SdTimer_FacingToggleBit, SmashDaisaku_PhaseTimerFlags.w
    bne.opt  SmashDaisaku_SetLinkedRecordRightFacing
    bset  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    rts
SmashDaisaku_SetLinkedRecordRightFacing:
    bclr  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
SmashDaisaku_WaitForLinkedRecordAnimationTimer:
    rts
SmashDaisaku_MoveTowardTargetClose:
/* Phase $5C approaches the nearer player at 1.125 pixels/frame. Unlike
 * Combat $10, this and Retreat do not reject the no-player $FFFF distance:
 * that sentinel passes the signed short-range test and enters GrabSetup. */
    jsr  DeltaToNearerPlayer.l
    tst.w  d1
    bpl.opt  SmashDaisaku_ApproachRight
    bset  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    move.l  #-0x12000, recMotionX(a5)
    bra.w  SmashDaisaku_SelectApproachActionByRange
SmashDaisaku_ApproachRight:
    bclr  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    move.l  #0x12000, recMotionX(a5)
    bra.w  SmashDaisaku_SelectApproachActionByRange
SmashDaisaku_RetreatFromTarget:
/* Keep facing the nearer target while moving away at 0.40625 pixels/frame.
 * Phase $5C instead approaches at 1.125; both use distinct range gates. */
    jsr  DeltaToNearerPlayer.l
    tst.w  d1
    bmi.opt  SmashDaisaku_RetreatRightFacingLeft
    bclr  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    move.l  #-0x6800, recMotionX(a5)
    bra.w  SmashDaisaku_SelectRetreatActionByRange
SmashDaisaku_RetreatRightFacingLeft:
    bset  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    move.l  #0x6800, recMotionX(a5)
    bra.w  SmashDaisaku_SelectRetreatActionByRange
/* Fixed burst $64->$68->$6C->$18. Once gravity reaches nonnegative Y,
 * random HIGH word &$1FF==0 skips to jump recovery; otherwise save full X
 * motion, stop both motions/membership and begin the 20-tick preparation.
 * Recovery restores saved X only and retires occupied fixed burst slots;
 * it does not clear their selectors or wait for scheduler retirement. */
SmashDaisaku_ChooseRadialBurst:
    addi.l  #0x4000, recMotionY(a5)
    bmi.w  SmashDaisaku_Return
    move.w  RandomState.w, d0
    andi.w  #0x1FF, d0
    bne.opt  SmashDaisaku_BeginBurstPrepare
    move.w  #SmashDaisaku_Phase_JumpRecovery, SmashDaisaku_LifecyclePhase.w
    rts
SmashDaisaku_BeginBurstPrepare:
    addq.w  #SmashDaisaku_LifecyclePhaseStride, SmashDaisaku_LifecyclePhase.w
    move.l  #SdAnim_BurstPrep, recMappingFrame(a5)
    move.w  #0x0, recWordMappingTimer(a5)
    move.w  #0x14, SmashDaisaku_PhaseTimer.w
    move.l  recMotionX(a5), SmashDaisaku_SavedMotionX.w
    clr.l  recMotionX(a5)
    clr.l  recMotionY(a5)
    clr.b  recCollisionMembership(a5)
    move.b  #0xDF, d0
    jmp  SoundCommandQueue_Enqueue.l
SmashDaisaku_RadialBurstPreparation:
/* The burst owns sixteen fixed ordinary slots, regardless of occupancy.
 * Recovery retires occupied slots only and restores saved X motion, not Y.
 * Normal A800 uploads cached pieces at VRAM $20 (tile base 1). Preparation's
 * 16/5/255 timing rows reach the terminal frame on this timer's expiry render:
 * SpriteTiles_SharedBankC_Blob067 supplies tile $1E; SpriteTiles_SharedBankC_Blob066 supplies $1F/$20.
 * The fixed records reuse those tiles; they do not queue independent graphics.
 * This requires unpaused timing and complete cache emission. Partial/full SAT
 * misses publish the frame without retrying absent uploads. Flying's retained
 * $D800 cache is a separate profile, not the source of these low tiles. */
    subq.w  #0x1, SmashDaisaku_PhaseTimer.w
    bpl.w  SmashDaisaku_Return
    bsr.w  SmashDaisaku_UpdateFacingFromTarget
    addq.w  #SmashDaisaku_LifecyclePhaseStride, SmashDaisaku_LifecyclePhase.w
    move.w  #0x10, SmashDaisaku_PhaseTimer.w
    bra.w  SmashDaisaku_SpawnFixedBurstPieces
SmashDaisaku_RadialBurstRecovery:
    subq.w  #0x1, SmashDaisaku_PhaseTimer.w
    bpl.w  SmashDaisaku_Return
    move.w  #SmashDaisaku_Phase_JumpRecovery, SmashDaisaku_LifecyclePhase.w
    move.b  #(1<<CollisionList2Bit|1<<CollisionList6Bit), recCollisionMembership(a5)
    move.l  #SdAnim_BurstRecov, recMappingFrame(a5)
    move.w  #0x0, recWordMappingTimer(a5)
    move.l  SmashDaisaku_SavedMotionX.w, recMotionX(a5)
    bra.w  SmashDaisaku_RetireFixedBurstPieces
SmashDaisaku_SpawnRankedMinions:
/* Expiry briefly adds one phase stride, then the neutral reset overwrites
 * it with Combat; this does NOT enter the opening banner at $74. Difficulty
 * selects the delay; RandomState high WORD selects $0390 (two opposite sine
 * steps) or $0394 (one). Each allocator failure leaves that child absent. */
    bsr.w  SmashDaisaku_UpdateFacingFromTarget
    subq.w  #0x1, SmashDaisaku_PhaseTimer.w
    bpl.w  SmashDaisaku_ReturnAfterRankedSpawnAttempt
    move.b  #0xB9, d0
    jsr  SoundCommandQueue_Enqueue.l
    addq.w  #SmashDaisaku_LifecyclePhaseStride, SmashDaisaku_LifecyclePhase.w
    movea.l  #SmashDaisaku_RankedSpawnDelayByDifficulty, a0
    move.w  DifficultySetting.w, d0
    move.w  (a0, d0.w), SmashDaisaku_PhaseTimer.w
    move.l  #SdAnim_MinionSpawn, recMappingFrame(a5)
    move.w  #0x0, recWordMappingTimer(a5)
    bsr.w  SmashDaisaku_ResetCombatRetainingPolicy
    movea.l  #SmashDaisaku_ArcEscortSelectors, a0
    move.w  RandomState.w, d0
    andi.w  #0x2, d0
    move.w  (a0, d0.w), d2
    move.w  recScreenX(a5), d3
    btst  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    bne.opt  SmashDaisaku_SetLeftwardEscortSpawn
    move.l  #0x30000, d1
    addi.w  #0x1C, d3
    bra.opt  SmashDaisaku_SelectSpawnOffset
SmashDaisaku_SetLeftwardEscortSpawn:
    move.l  #-0x30000, d1
    subi.w  #0x1C, d3
SmashDaisaku_SelectSpawnOffset:
    moveq  #8, d4
    bsr.opt  SmashDaisaku_InitializeSpawnedRecord
    cmpi.w  #0x390, d2
    bne.w  SmashDaisaku_Return
    moveq  #-8, d4
/* The same helper serves both attempts; $0390's second attempt is independent.
 * @input D1.l X motion
 * @input D2.w escort selector
 * @input D3.w integer X
 * @input D4.w sine step
 * @input A5.l boss supplies integer Y; D400 pool may be full
 * @trash A0 D0
 * @effect first zero selector receives type, sine step, integer XY/Y-8 and X
 *         motion only; phase, Y motion, fractions and other fields survive
 * @note Other GP preserved; allocation failure leaves RAM unchanged. CCR internal.
 */
SmashDaisaku_InitializeSpawnedRecord:
    jsr  FindFreeRecord_D400.l /* allocate one free object record */
    bne.opt  SmashDaisaku_ReturnAfterRankedSpawnAttempt
    move.w  d2, recType(a0)
    move.w  d4, SmashDaisaku_ArcEscort_SinePhaseStep(a0)
    move.w  d3, recScreenX(a0)
    move.w  recScreenY(a5), recScreenY(a0)
    subq.w  #0x8, recScreenY(a0)
    move.l  d1, recMotionX(a0)
SmashDaisaku_ReturnAfterRankedSpawnAttempt:
    rts

SmashDaisaku_ArcEscortSelectors:
/*
 * Selectors for the two escort records spawned by lifecycle phase $70.
 */
    .2byte  ObjectSelector_SmashDaisakuArcEscort,ObjectSelector_SmashDaisakuTargetedArcEscort

SmashDaisaku_RankedSpawnDelayByDifficulty:
/*
 * Four delays selected by the even menu difficulty-setting offset.
 */
    .2byte  0x0040,0x0030,0x0020,0x0018

/* $74..$A4: presentation then publish the normal combat boss pointer.
 * The fixed DFA0 companion is an ordinary packed/moving pool record, not a
 * cached A800 extension. Timers advance on wrapped negative decrement results,
 * so zero takes one call and $8000 wraps positive. CMP/BPL tests use N alone.
 * @input A5.l cached controller; initialized banner/sound services and shared phase
 * @trash A0 D0
 * @effect installs companion in place without clearing retained fields, requests
 *         FINAL GREAT SOLDIER banner/sound and sets scene event bit 0.
 * @note Other GP preserved; CCR/X unspecified. No allocation or DMA/port write.
 */
SmashDaisaku_OpeningBannerSetup:
    addq.w  #SmashDaisaku_LifecyclePhaseStride, SmashDaisaku_LifecyclePhase.w
    bset  #SceneEvent_FixedCameraBit, SceneEventFlags.w
    move.w  #BannerMode_WarningBegin, BannerMode.w
    move.l  #BannerMessageLists+0x180, BannerMessageListCursor.w
    move.b  #Sound_FadeOut, d0
    jsr  SoundCommandQueue_Enqueue.l
    movea.w  #SmashDaisaku_OpeningCompanionRecord, a0
    move.w  #ObjectSelector_InactiveRecord, recType(a0)
    move.b  #(1<<CollisionList2Bit), recCollisionMembership(a0)
    move.l  #RecBounds(-16, 16, -16, 16), recPrimaryBoundsLocalTop(a0)
    move.w  #RecControl_RenderMovingTimedPackedCamera, recRenderState(a0)
    move.w  #0x300|VDP_TilePalette1|VDP_TileHFlip, recTileAttributes(a0)
    move.l  #SdAnim_AuxInit, recMappingFrame(a0)
    move.w  #0x220, recScreenX(a0)
    move.w  #0x141, recScreenY(a0)
    move.b  #0x70, recRenderPriorityBucket(a0)
    rts
/* Banner service owns dismissal; no local timeout or reset of its cursor. */
SmashDaisaku_OpeningBannerWait:
    tst.w  BannerMode.w
    bne.opt  SmashDaisaku_IntroWarningWaitReturn
    addq.w  #SmashDaisaku_LifecyclePhaseStride, SmashDaisaku_LifecyclePhase.w
    move.w  #0x40, SmashDaisaku_PhaseTimer.w
SmashDaisaku_IntroWarningWaitReturn:
    rts
SmashDaisaku_OpeningBannerRelease:
    subq.w  #0x1, SmashDaisaku_PhaseTimer.w
    bpl.opt  SmashDaisaku_IntroReleaseWaitReturn
    addq.w  #SmashDaisaku_LifecyclePhaseStride, SmashDaisaku_LifecyclePhase.w
    bset  #SdScene_IntroReleaseBit, SmashDaisaku_OpeningSceneFlags.w
SmashDaisaku_IntroReleaseWaitReturn:
    rts
/* X is decremented before testing < $168; landing exactly on $168 still waits.
 * Fractional coordinates and companion motion survive this mapping change. */
SmashDaisaku_OpeningBannerSlide:
    subq.w  #0x1, recScreenX(a5)
    cmpi.w  #0x168, recScreenX(a5)
    bpl.opt  SmashDaisaku_IntroSlideReturn
    addq.w  #SmashDaisaku_LifecyclePhaseStride, SmashDaisaku_LifecyclePhase.w
    move.w  #0x80, SmashDaisaku_PhaseTimer.w
    move.l  #SdAnim_IntroBodySlide, recMappingFrame(a5)
    move.w  #0x0, recWordMappingTimer(a5)
    eori.w  #VDP_TileHFlip, SmashDaisaku_OpeningCompanionTileAttributes.w
    move.l  #SdAnim_IntroBannerSlide, SmashDaisaku_OpeningCompanionMapping.w
    move.w  #0x0, SmashDaisaku_OpeningCompanionMappingTimer.w
    move.b  #CollisionStatus_None, SmashDaisaku_OpeningCompanionCollisionStatus.w
SmashDaisaku_IntroSlideReturn:
    rts
SmashDaisaku_OpeningBannerHold:
    subq.w  #0x1, SmashDaisaku_PhaseTimer.w
    bpl.opt  SmashDaisaku_IntroHoldReturn
    addq.w  #SmashDaisaku_LifecyclePhaseStride, SmashDaisaku_LifecyclePhase.w
    move.w  #0x30, SmashDaisaku_PhaseTimer.w
    move.l  #SdAnim_IntroBodyHold, recMappingFrame(a5)
    move.w  #0x0, recWordMappingTimer(a5)
SmashDaisaku_IntroHoldReturn:
    rts
SmashDaisaku_OpeningBannerFade:
    subq.w  #0x1, SmashDaisaku_PhaseTimer.w
    bpl.opt  SmashDaisaku_IntroFadeReturn
    addq.w  #SmashDaisaku_LifecyclePhaseStride, SmashDaisaku_LifecyclePhase.w
    move.l  #SdAnim_IntroBodyFade, recMappingFrame(a5)
    move.w  #0x0, recWordMappingTimer(a5)
SmashDaisaku_IntroFadeReturn:
    rts
/* X -= 2, then compare with the companion integer X. Only the companion is
 * marked for extended-bound culling; its selector is cleared by the scheduler. */
SmashDaisaku_OpeningBannerExit:
    subq.w  #0x2, recScreenX(a5)
    move.w  recScreenX(a5), d0
    cmp.w  SmashDaisaku_OpeningCompanionX.w, d0
    bpl.opt  SmashDaisaku_IntroExitReturn
    addq.w  #SmashDaisaku_LifecyclePhaseStride, SmashDaisaku_LifecyclePhase.w
    move.w  #0x13, SmashDaisaku_PhaseTimer.w
    move.l  #SdAnim_IntroBodyExit, recMappingFrame(a5)
    move.w  #0x0, recWordMappingTimer(a5)
    move.l  #SdAnim_IntroBannerExit, SmashDaisaku_OpeningCompanionMapping.w
    move.w  #0x0, SmashDaisaku_OpeningCompanionMappingTimer.w
    subi.w  #0x10, SmashDaisaku_OpeningCompanionY.w
    ori.w  #RecControl_CullOutsideExtendedBounds, SmashDaisaku_OpeningCompanionRenderState.w
SmashDaisaku_IntroExitReturn:
    rts
SmashDaisaku_IntroImpulseWait:
    subq.w  #0x1, SmashDaisaku_PhaseTimer.w
    bpl.w  SmashDaisaku_Return
    addq.w  #SmashDaisaku_LifecyclePhaseStride, SmashDaisaku_LifecyclePhase.w
    move.w  #0x20, SmashDaisaku_PhaseTimer.w
    move.l  #-0x80000, SmashDaisaku_OpeningCompanionMotionX.w
    move.l  #-0x40000, SmashDaisaku_OpeningCompanionMotionY.w
    move.b  #0xA3, d0
    jmp  SoundCommandQueue_Enqueue.l
SmashDaisaku_IntroFlightWait:
    subq.w  #0x1, SmashDaisaku_PhaseTimer.w
    bpl.opt  SmashDaisaku_UpdateExternalMotion
    addq.w  #SmashDaisaku_LifecyclePhaseStride, SmashDaisaku_LifecyclePhase.w
    move.l  #SdAnim_IntroBodyFlight, recMappingFrame(a5)
    move.w  #0x0, recWordMappingTimer(a5)
    bra.opt  SmashDaisaku_UpdateExternalMotion
/* Wait for scheduler-cleared companion selector, not animation completion.
 * Gravity is applied while occupied, even if its render-enabled bit is clear. */
SmashDaisaku_IntroCompanionWait:
    tst.w  SmashDaisaku_OpeningCompanionRecord.w
    bne.opt  SmashDaisaku_ApplyCompanionGravity
    addq.w  #SmashDaisaku_LifecyclePhaseStride, SmashDaisaku_LifecyclePhase.w
    move.w  #0x20, SmashDaisaku_PhaseTimer.w
    move.l  #SdAnim_IntroBodyRecov, recMappingFrame(a5)
    move.w  #0x0, recWordMappingTimer(a5)
    rts
/* @effect add +0.25 to companion Y motion only while its selector is nonzero
 * @preserve D0 D1 D2 D3 D4 D5 D6 D7 A0 A1 A2 A3 A4 A5 A6
 * @note No position integration, timer change, queue or hardware writes; CCR internal.
 */
SmashDaisaku_UpdateExternalMotion:
    tst.w  SmashDaisaku_OpeningCompanionRecord.w
    beq.opt  SmashDaisaku_CompanionGravityReturn
SmashDaisaku_ApplyCompanionGravity:
    addi.l  #0x4000, SmashDaisaku_OpeningCompanionMotionY.w
SmashDaisaku_CompanionGravityReturn:
    rts
SmashDaisaku_IntroRecovery:
    subq.w  #0x1, SmashDaisaku_PhaseTimer.w
    bpl.opt  SmashDaisaku_IntroRecoveryReturn
    addq.w  #SmashDaisaku_LifecyclePhaseStride, SmashDaisaku_LifecyclePhase.w
    move.w  #0x20, SmashDaisaku_PhaseTimer.w
    move.l  #SdAnim_IntroNameAdv, recMappingFrame(a5)
    move.w  #0x0, recWordMappingTimer(a5)
SmashDaisaku_IntroRecoveryReturn:
    rts
SmashDaisaku_IntroNameDelay:
    subq.w  #0x1, SmashDaisaku_PhaseTimer.w
    bpl.opt  SmashDaisaku_IntroNameDelayReturn
    addq.w  #SmashDaisaku_LifecyclePhaseStride, SmashDaisaku_LifecyclePhase.w
    move.w  #BannerMode_WarningBegin, BannerMode.w
    move.l  #BannerMessageLists+0x190, BannerMessageListCursor.w
    move.b  #0x91, d0
    jsr  SoundCommandQueue_Enqueue.l
SmashDaisaku_IntroNameDelayReturn:
    rts
SmashDaisaku_IntroNameWait:
    tst.w  BannerMode.w
    bne.opt  SmashDaisaku_IntroNameWaitReturn
    move.w  #SmashDaisaku_Phase_EdgeLeap, SmashDaisaku_LifecyclePhase.w
    move.w  #SmashDaisaku_Behaviour_InitialCombat, SmashDaisaku_BehaviourFlags(a5)
    move.w  #BannerMode_BossBarBegin, BannerMode.w
    move.w  a5, SmashDaisaku_ActiveRecordPointer.w
SmashDaisaku_IntroNameWaitReturn:
    rts
/* Flying final defeat $C4->$E4 leaves the retained outer phase untouched.
 * Launch expiry sets Y=-2/V-flip; $C8 exits at Y>=$180 regardless of Y-motion
 * sign. $CC waits for outer phase >=$1C BEFORE decrementing its timer, then
 * installs the shared final animation family and retirement countdown 4.
 * $D0/$D4 follow Plane B Y; entry increments integer X to $F0, hold launches
 * X=-0.5/Y=-8 on expiry. $D8 requires nonnegative Y motion and Y strictly
 * greater than target +$48, then pins target and selects a direct cached frame.
 * $DC/$E0 pin Y each call; expiry $E0 sets behaviour HIGH-byte bit 3 (word
 * bit 11). $E4 is inert; Flying's outer controller consumes the completion.
 * Shared flash still runs after every phase and can override render bit 15. */
SmashDaisaku_FinalDefeatLaunch:
    subq.w  #0x1, SmashDaisaku_PhaseTimer.w
    bpl.opt  SmashDaisaku_ApplyDirectionalAnimation
    addq.w  #SmashDaisaku_LifecyclePhaseStride, SmashDaisaku_LifecyclePhase.w
    bset  #VDP_TileVFlipHighByteBit, recTileAttributes(a5)
    move.l  #-0x20000, recMotionY(a5)
    move.b  #0xA5, d0
    jsr  SoundCommandQueue_Enqueue.l
/* @input A5.l boss; remaining phase-timer low-byte bit 2
 * @effect select one of two defeat mappings and reset mapping timer each call
 * @preserve D0 D1 D2 D3 D4 D5 D6 D7 A0 A1 A2 A3 A4 A5 A6
 * @note No public CCR result or queue/hardware writes.
 */
SmashDaisaku_ApplyDirectionalAnimation:
    move.w  #0x0, recWordMappingTimer(a5)
    btst  #SdTimer_AnimToggleBit, SmashDaisaku_PhaseTimerFlags.w
    bne.opt  SmashDaisaku_SelectDefeatContactAnimation
    move.l  #SdAnim_DefeatLaunch, recMappingFrame(a5)
    rts
SmashDaisaku_SelectDefeatContactAnimation:
    move.l  #SdAnim_DefeatLaunchAlt, recMappingFrame(a5)
    rts
SmashDaisaku_FinalDefeatFall:
    addi.l  #0x4000, recMotionY(a5)
    cmpi.w  #0x180, recScreenY(a5)
    bmi.opt  SmashDaisaku_FinalDefeatFallReturn
    addq.w  #SmashDaisaku_LifecyclePhaseStride, SmashDaisaku_LifecyclePhase.w
    move.w  #RecControl_RenderPacked|RecControl_TimedMapping, recRenderState(a5)
    move.w  #0x80, SmashDaisaku_PhaseTimer.w
    move.b  #Sound_FadeOut, d0
    jmp  SoundCommandQueue_Enqueue.l
SmashDaisaku_FinalDefeatFallReturn:
    rts
SmashDaisaku_FinalDefeatSceneWait:
/* The shared final family uses Flying's retained $D800 cache destination.
 * This palette call writes current/target RAM, not CRAM. The nonnegative
 * retirement countdown asks opt-in actors to exit/convert; the scheduler
 * only decrements it. It does not clear the pool or delay this phase. */
    cmpi.w  #SdOuter_Phase_AwaitDefeat, SmashDaisaku_DisplayRecordPhase(a5)
    bmi.opt  SmashDaisaku_FinalDefeatSceneWaitReturn
    subq.w  #0x1, SmashDaisaku_PhaseTimer.w
    bpl.opt  SmashDaisaku_FinalDefeatSceneWaitReturn
    jsr  Palette_LoadDefaultSecondaryTriple.l
    addq.w  #SmashDaisaku_LifecyclePhaseStride, SmashDaisaku_LifecyclePhase.w
    move.l  #SharedWordTimedSpriteMapping_Final, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    move.w  #0xA0, recScreenX(a5)
    move.w  #0x140, recScreenY(a5)
    move.w  #0x6C0|VDP_TilePalette1, recTileAttributes(a5)
    move.w  #0x4, SmashDaisaku_ObjectPoolRetirementCountdown.w
    move.b  #0x84, d0
    jmp  SoundCommandQueue_Enqueue.l
SmashDaisaku_FinalDefeatSceneWaitReturn:
    rts
SmashDaisaku_FinalDefeatPlaneEntry:
    bsr.w  SmashDaisaku_SetYFromPlaneOffset
    addq.w  #0x1, recScreenX(a5)
    cmpi.w  #0xF0, recScreenX(a5)
    bmi.opt  SmashDaisaku_FinalDefeatPlaneEntryReturn
    addq.w  #SmashDaisaku_LifecyclePhaseStride, SmashDaisaku_LifecyclePhase.w
    move.l  #SharedWordTimedSpriteMapping_Idle, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    move.w  #0x20, SmashDaisaku_PhaseTimer.w
SmashDaisaku_FinalDefeatPlaneEntryReturn:
    rts
SmashDaisaku_FinalDefeatPlaneHold:
    bsr.w  SmashDaisaku_SetYFromPlaneOffset
    subq.w  #0x1, SmashDaisaku_PhaseTimer.w
    bpl.w  SmashDaisaku_Return
    addq.w  #SmashDaisaku_LifecyclePhaseStride, SmashDaisaku_LifecyclePhase.w
    move.w  #RecControl_RenderMovingTimedPacked, recRenderState(a5)
    move.l  #-0x80000, recMotionY(a5)
    move.l  #-0x8000, recMotionX(a5)
    move.l  #SharedWordTimedSpriteMapping_FinalDescent, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    rts
SmashDaisaku_FinalDefeatDescent:
    addi.l  #0x4000, recMotionY(a5)
    bmi.opt  SmashDaisaku_FinalDefeatDescentReturn
    move.w  SmashDaisaku_TargetY(a5), d0
    cmp.w  recScreenY(a5), d0
    bpl.opt  SmashDaisaku_FinalDefeatDescentReturn
    addq.w  #SmashDaisaku_LifecyclePhaseStride, SmashDaisaku_LifecyclePhase.w
    move.w  #RecControl_RenderMovingPacked, recRenderState(a5)
    move.l  #SharedCachedSpriteFrame_FinalTargetImpact, recMappingFrame(a5)
    move.w  #0x0, recWordMappingTimer(a5)
    move.w  SmashDaisaku_TargetY(a5), recScreenY(a5)
    move.w  #0xC, SmashDaisaku_PhaseTimer.w
    move.l  #0x0, recMotionX(a5)
    move.l  #0x0, recMotionY(a5)
SmashDaisaku_FinalDefeatDescentReturn:
    rts
SmashDaisaku_FinalDefeatTargetHold:
    move.w  SmashDaisaku_TargetY(a5), recScreenY(a5)
    subq.w  #0x1, SmashDaisaku_PhaseTimer.w
    bpl.opt  SmashDaisaku_FinalDefeatTargetHoldReturn
    addq.w  #SmashDaisaku_LifecyclePhaseStride, SmashDaisaku_LifecyclePhase.w
    move.w  #RecControl_RenderMovingTimedPacked, recRenderState(a5)
    move.l  #SharedWordTimedSpriteMapping_Approach, recMappingFrame(a5)
    move.w  #0x0, recWordMappingTimer(a5)
    move.w  #0x20, SmashDaisaku_PhaseTimer.w
SmashDaisaku_FinalDefeatTargetHoldReturn:
    rts
SmashDaisaku_FinalDefeatDisplayHold:
    move.w  SmashDaisaku_TargetY(a5), recScreenY(a5)
    subq.w  #0x1, SmashDaisaku_PhaseTimer.w
    bpl.w  SmashDaisaku_Return
    addq.w  #SmashDaisaku_LifecyclePhaseStride, SmashDaisaku_LifecyclePhase.w
    bset  #SdBehav_FinalDefeatDoneBit, SmashDaisaku_BehaviourFlags(a5)
    rts
SmashDaisaku_FinalDefeatFinished:
    rts
/* @input A5.l boss; Plane B integer Y
 * @trash D0 D1
 * @effect write only integer Y = $358 - Plane B Y (WORD wrap)
 * @note Other GP preserved; Y fraction/motion untouched; no public CCR result.
 */
SmashDaisaku_SetYFromPlaneOffset:
    move.w  #0x10, d0
    jmp  SceneRelativeRecord_SetYFromPlaneBOffsetD0.l
SmashDaisaku_FirstDefeatLaunch:
/* Normal defeat is a two-combat lifecycle: A8 -> AC -> B0 returns to Combat
 * with vitality $0EE1 and second-combat flags. A later defeat runs B4 -> B8
 * -> BC <-> C0 until X reaches $1E0, then publishes C980 and retires A800.
 * Timers test wrapped decrement N; Gameplay_ApplyRecordMotion integrates motion. */
    subq.w  #0x1, SmashDaisaku_PhaseTimer.w
    bpl.w  SmashDaisaku_ApplyDirectionalAnimation
    addq.w  #SmashDaisaku_LifecyclePhaseStride, SmashDaisaku_LifecyclePhase.w
    move.l  #-0x48000, recMotionY(a5)
    move.b  #0xA5, d0
    jsr  SoundCommandQueue_Enqueue.l
    cmpi.w  #0x120, recScreenX(a5)
    bpl.opt  SmashDaisaku_FirstDefeatLaunchLeft
    move.l  #0xC000, recMotionX(a5)
    bra.w  SmashDaisaku_ApplyDirectionalAnimation
SmashDaisaku_FirstDefeatLaunchLeft:
    move.l  #-0xC000, recMotionX(a5)
    bra.w  SmashDaisaku_ApplyDirectionalAnimation
SmashDaisaku_FirstDefeatLanding:
    addi.l  #0x3E00, recMotionY(a5)
    bmi.opt  SmashDaisaku_FirstDefeatLandingReturn
    cmpi.w  #0x13C, recScreenY(a5)
    bmi.opt  SmashDaisaku_FirstDefeatLandingReturn
    addq.w  #SmashDaisaku_LifecyclePhaseStride, SmashDaisaku_LifecyclePhase.w
    move.l  #0x0, recMotionX(a5)
    move.l  #0x0, recMotionY(a5)
    move.w  #0x13C, recScreenY(a5)
    move.w  #0x8C, SmashDaisaku_PhaseTimer.w
    move.l  #SdAnim_DefeatLandRecov, recMappingFrame(a5)
    move.w  #0x0, recWordMappingTimer(a5)
SmashDaisaku_FirstDefeatLandingReturn:
    rts
SmashDaisaku_SecondFormReveal:
    bsr.w  SmashDaisaku_UpdateFacingFromTarget
    cmpi.w  #0x20, SmashDaisaku_PhaseTimer.w
    bne.opt  SmashDaisaku_SecondFormRevealCountdown
    move.l  #SdAnim_SecondReveal, recMappingFrame(a5)
    move.w  #0x0, recWordMappingTimer(a5)
SmashDaisaku_SecondFormRevealCountdown:
    subq.w  #0x1, SmashDaisaku_PhaseTimer.w
    bpl.opt  SmashDaisaku_SecondFormRevealReturn
    move.w  #SmashDaisaku_Phase_Combat, SmashDaisaku_LifecyclePhase.w
    move.w  #SmashDaisaku_Behaviour_SecondCombat, SmashDaisaku_BehaviourFlags(a5)
    move.b  #(1<<CollisionList2Bit|1<<CollisionList6Bit), recCollisionMembership(a5)
    move.w  #0xFFFF, SmashDaisaku_PhaseTimer.w
    move.w  #RecControl_RenderMovingTimedPacked, recRenderState(a5)
    move.w  #0xEE1, recVitality(a5)
    move.w  #0x7, SmashDaisaku_ContactBudget(a5)
    move.w  #BannerMode_BossBarBegin, BannerMode.w
    move.w  a5, SmashDaisaku_ActiveRecordPointer.w
SmashDaisaku_SecondFormRevealReturn:
    rts
SmashDaisaku_SecondDefeatLanding:
/* Landing stops motion but does not pin Y. Publish both player transition
 * latches even when inactive; banner mode $28 owns the "I NEVER DIE" cursor. */
    addi.l  #0x4000, recMotionY(a5)
    bmi.opt  SmashDaisaku_SecondDefeatLandingReturn
    cmpi.w  #0x13C, recScreenY(a5)
    bmi.opt  SmashDaisaku_SecondDefeatLandingReturn
    addq.w  #SmashDaisaku_LifecyclePhaseStride, SmashDaisaku_LifecyclePhase.w
    clr.l  recMotionX(a5)
    clr.l  recMotionY(a5)
    move.l  #SdAnim_SecondDefeatBan, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    move.w  #0xC8, SmashDaisaku_PhaseTimer.w
    move.l  #BannerText_INeverDie, BannerMessageListCursor.w
    move.w  #BannerMode_ShowUntilTimeout, BannerMode.w
    move.w  #BannerTiming_Steady, BannerTimingMask.w
    move.w  #0xB8, BannerTimer.w
    bset  #PlayerEncounterTransitionLatchBit, Player1EncounterTransitionField.w
    bset  #PlayerEncounterTransitionLatchBit, Player2EncounterTransitionField.w
SmashDaisaku_SecondDefeatLandingReturn:
    rts
SmashDaisaku_SecondDefeatTaunt:
/* Flicker H-flip, not visibility. On expiry force H-flip and advance to Exit. */
    subq.w  #0x1, SmashDaisaku_PhaseTimer.w
    bpl.opt  SmashDaisaku_SecondDefeatTauntSelectFacing
    addq.w  #SmashDaisaku_LifecyclePhaseStride, SmashDaisaku_LifecyclePhase.w
    bra.opt  SmashDaisaku_SecondDefeatTauntFaceLeft
SmashDaisaku_SecondDefeatTauntSelectFacing:
    btst  #SdTimer_FacingToggleBit, SmashDaisaku_PhaseTimerFlags.w
    bne.opt  SmashDaisaku_SecondDefeatTauntFaceRight
SmashDaisaku_SecondDefeatTauntFaceLeft:
    bset  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    rts
SmashDaisaku_SecondDefeatTauntFaceRight:
    bclr  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    rts
SmashDaisaku_SecondDefeatExit:
/* X gate precedes the timer. Publish selector/phase only in fixed C980;
 * clear exactly BFC0..C73F auxiliary RAM, not players/main pool/A800. The
 * outer flash epilogue may re-enable rendering but retains retire bit 12. */
    cmpi.w  #0x1E0, recScreenX(a5)
    bmi.opt  SmashDaisaku_SecondDefeatExitHopCountdown
    bclr  #SceneEvent_RequestBit, SceneEventFlags.w
    move.w  #RecControl_Retire, recRenderState(a5)
    movea.w  #FixedRecordC980, a0
    move.w  #ObjectSelector_SmashDaisakuExitScene, recType(a0)
    clr.w  SmashDaisaku_DisplayRecordPhase(a0)
    move.b  #Sound_FadeOut, d0
    jsr  SoundCommandQueue_Enqueue.l
    bset  #SceneTransition_PrimaryEventCompleteBit, SceneTransitionFlags.w
    jmp  AuxiliaryRecordPools_Clear.l
SmashDaisaku_SecondDefeatExitHopCountdown:
    subq.w  #0x1, SmashDaisaku_PhaseTimer.w
    bpl.opt  SmashDaisaku_SecondDefeatExitReturn
    addq.w  #SmashDaisaku_LifecyclePhaseStride, SmashDaisaku_LifecyclePhase.w
    move.l  #-0x3E000, recMotionY(a5)
    move.l  #0x32000, recMotionX(a5)
    move.l  #SdAnim_SecondExitLaunch, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    move.b  #0xDF, d0
    jmp  SoundCommandQueue_Enqueue.l
SmashDaisaku_SecondDefeatExitReturn:
    rts
SmashDaisaku_SecondDefeatBounce:
    addi.l  #0x4000, recMotionY(a5)
    bmi.opt  SmashDaisaku_SecondDefeatBounceReturn
    cmpi.w  #0x13C, recScreenY(a5)
    bmi.opt  SmashDaisaku_SecondDefeatBounceReturn
    move.w  #0x13C, recScreenY(a5)
    subq.w  #SmashDaisaku_LifecyclePhaseStride, SmashDaisaku_LifecyclePhase.w
    move.w  #0xA, SmashDaisaku_PhaseTimer.w
    clr.l  recMotionX(a5)
    clr.l  recMotionY(a5)
    move.l  #SdAnim_DefeatLandRecov, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
SmashDaisaku_SecondDefeatBounceReturn:
    rts
/* Shared by circular formations as well as the controller. Inherit the nearer
 * player's eligibility/tie and wrapped WORD-distance rules. With no player,
 * the helper returns D1.w=$FFFF, so this still selects left facing.
 * @input A5.l record with screen XY and tile attributes; active player records
 * @output A0.l selected player (P1 fallback); D0.w magnitude or no-player $FFFF
 * @output D1.w signed horizontal delta; D5.w signed vertical delta
 * @trash A0 A1 D0 D1 D2 D5
 * @effect sets tile word bit 11 iff D1.w is negative, clears it otherwise
 * @note A2-A6/D3/D4/D6/D7 preserved. Upper data words and CCR/X path-dependent;
 *       Z from BSET/BCLR is set iff the old facing bit was clear, not a target result.
 *       No queue/hardware writes.
 */
SmashDaisaku_UpdateFacingFromTarget:
    jsr  DeltaToNearerPlayer.l
    tst.w  d1
    bmi.opt  SmashDaisaku_FaceLeftFromTarget
    bclr  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    rts
SmashDaisaku_FaceLeftFromTarget:
    bset  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    rts
/*
 * @input A5.l boss with screen XY and facing; C9E0..CF80 reserved by this attack
 * @trash A0 D0 D1 D2 D3 D4 D5 D6 D7
 * @effect stamps 16 ordinary single-sprite records WITHOUT allocation or clearing;
 *         last slot alone gets collision boxes/policy/damage and a two-tile size
 * @note Fractions/unlisted fields survive. Left X increment is $FFFFBFFF,
 *       not exactly -$4000. No queues/hardware; other GP preserved, no CCR result.
 */
SmashDaisaku_SpawnFixedBurstPieces:
    move.w  recScreenX(a5), d0
    move.w  recScreenY(a5), d1
    addi.w  #0x10, d1
    move.l  #0x4000, d4
    btst  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    bne.opt  SmashDaisaku_ConfigureLeftwardFixedBurst
    addi.w  #0x14, d0
    move.l  #0x4000, d2
    move.w  #0x481F, d3
    bra.opt  SmashDaisaku_ConfigureRadialBurst
SmashDaisaku_ConfigureLeftwardFixedBurst:
    subi.w  #0x14, d0
    move.l  #-0x4001, d2
    move.w  #0x401F, d3
SmashDaisaku_ConfigureRadialBurst:
    movea.w  #FixedRecordC9E0, a0
    moveq  #0, d5
    moveq  #0, d6
    move.w  #SmashDaisaku_RadialRecordCount-1, d7
SmashDaisaku_InitializeFixedBurstPieceLoop:
    move.w  #ObjectSelector_InactiveRecord, recType(a0)
    move.w  #RecControl_RenderMoving, recRenderState(a0)
    move.b  #0x4, recRenderPriorityBucket(a0)
    move.w  d3, recTileAttributes(a0)
    subq.w  #0x1, recTileAttributes(a0)
    move.w  #0x0, recMappingFrame(a0)
    move.w  #SingleSprite_Center8x8, recSingleSpriteXOffset(a0)
    move.w  #0x0, recWordMappingTimer(a0)
    move.b  #CollisionMembership_None, recCollisionMembership(a0)
    move.w  d0, recScreenX(a0)
    move.w  d1, recScreenY(a0)
    add.l  d2, d5
    move.l  d5, recMotionX(a0)
    add.l  d4, d6
    move.l  d6, recMotionY(a0)
    lea.l  ObjectRecordSize(a0), a0
    dbra  d7, SmashDaisaku_InitializeFixedBurstPieceLoop
    suba.w  #ObjectRecordSize, a0
    move.w  d3, recTileAttributes(a0)
    clr.b  recRenderPriorityBucket(a0)
    move.w  #0x100, recMappingFrame(a0)
    move.w  #0xFCF3, recSingleSpriteXOffset(a0)
    move.b  #(1<<CollisionList2Bit|1<<CollisionList3Bit), recCollisionMembership(a0)
    move.b  #CollisionPolicy_AttackTagMask, recCollisionPolicy(a0)
    move.l  #RecBounds(-4, 4, -4, 4), recSecondaryBoundsLocalTop(a0)
    move.l  #RecBounds(-8, 8, -8, 8), recPrimaryBoundsLocalTop(a0)
    move.w  #0x9, recDamage(a0)
    rts

/*
 * @trash A0 D7
 * @effect marks occupied C9E0..CF80 (16 slots) with retire request $1000;
 *         empty-slot render state and all other fields survive
 * @note Other GP preserved; no public CCR result, queue or hardware writes.
 */
SmashDaisaku_RetireFixedBurstPieces:
    movea.w  #FixedRecordC9E0, a0
    move.w  #SmashDaisaku_RadialRecordCount-1, d7
SmashDaisaku_RetireFixedBurstPieceLoop:
    tst.w  recType(a0)
    beq.opt  SmashDaisaku_RetireFixedBurstPieceNext
    move.w  #RecControl_Retire, recRenderState(a0)
SmashDaisaku_RetireFixedBurstPieceNext:
    lea.l  ObjectRecordSize(a0), a0
    dbra  d7, SmashDaisaku_RetireFixedBurstPieceLoop
    rts

/*
 * @input A5.l boss
 * @trash D0
 * @effect Disable collision membership, zero vitality/motion, clear V-flip,
 *         disable timed flashing and set a $60 defeat delay/reset mapping.
 * @note Facing points outward; integer XY/fractions/link, collision policy
 *       and behaviour retained. Other GP preserved; CCR internal.
 */
SmashDaisaku_ResetForDefeat:
    move.b  #0x4, recRenderPriorityBucket(a5)
    bclr  #VDP_TileVFlipHighByteBit, recTileAttributes(a5)
    move.w  #0xFFFF, SmashDaisaku_VisibilityCountdown(a5)
    move.w  #0x60, SmashDaisaku_PhaseTimer.w
    moveq  #0, d0
    move.b  d0, recCollisionMembership(a5)
    move.w  d0, recVitality(a5)
    move.l  d0, recMotionX(a5)
    move.l  d0, recMotionY(a5)
    move.l  #SdAnim_DefeatReset, recMappingFrame(a5)
    move.w  d0, recWordMappingTimer(a5)
    cmpi.w  #0x120, recScreenX(a5)
    bpl.opt  SmashDaisaku_ResetForDefeatFaceRight
    bset  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    rts
SmashDaisaku_ResetForDefeatFaceRight:
    bclr  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    rts

/*
 * @input A5.l boss
 * @trash D0
 * @effect Apply defeat reset, set Y=-2.5 and X=+/-1 inward, enqueue sound $A5.
 * @note Reset faces outward despite the inward impulse. Other GP preserved;
 *       CCR internal; sound queue may be full. No direct hardware writes.
 */
SmashDaisaku_ResetForSecondDefeatWithImpulse:
    bsr.opt  SmashDaisaku_ResetForDefeat
    move.l  #-0x28000, recMotionY(a5)
    move.b  #0xA5, d0
    jsr  SoundCommandQueue_Enqueue.l
    cmpi.w  #0x120, recScreenX(a5)
    bpl.opt  SmashDaisaku_SecondDefeatImpulseLeft
    move.l  #0x10000, recMotionX(a5)
    rts
SmashDaisaku_SecondDefeatImpulseLeft:
    move.l  #-0x10000, recMotionX(a5)
    rts

/*
 * @input A5.l boss; SceneFrameCounter, RandomState high WORD; D400 pool
 * @trash A0 A1 A2 D0 D1 D2
 * @effect every fourth scene frame stamps a VelocityScriptAppearance child with script,
 *         integer XY and sine/cosine-derived signed acceleration at +58/+5C;
 *         always updates boss V-flip from scene-frame low-byte bit 1
 * @note Allocate first zero selector in D400..DE20 (28 slots), no clearing.
 *       Child base motion/fractions/phase survive. No queues/hardware or CCR result.
 */
SmashDaisaku_MaybeEmitAcceleratingFlare:
    move.w  SceneFrameCounter.w, d0
    andi.w  #0x3, d0
    bne.opt  SmashDaisaku_UpdateVerticalFlipFromFrameBit
    jsr  FindFreeRecord_D400.l /* allocate one free object record */
    bne.opt  SmashDaisaku_UpdateVerticalFlipFromFrameBit
    move.w  #ObjectSelector_VelocityScriptAppearance, recType(a0)
    move.l  #AppearanceScript_BurstPal3, AppearanceRecord_ScriptCursor(a0)
    move.w  recScreenX(a5), recScreenX(a0)
    move.w  recScreenY(a5), recScreenY(a0)
    subq.w  #0x7, recScreenY(a0)
    move.w  RandomState.w, d0
    andi.w  #0xF, d0
    add.w  d0, recScreenY(a0)
    btst  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    bne.opt  SmashDaisaku_SelectFlareAngleFacingLeft
    move.w  #0xC0, d0
    bra.opt  SmashDaisaku_SelectRadialVelocityAngle
SmashDaisaku_SelectFlareAngleFacingLeft:
    move.w  #0xFFC0, d0
SmashDaisaku_SelectRadialVelocityAngle:
    move.w  RandomState.w, d1
    andi.w  #0x78, d1
    add.w  d1, d0
    andi.w  #TrigWave_OffsetMask, d0
    movea.l  #SineTable, a1
    movea.l  #CosineTable, a2
    move.w  (a1, d0.w), d1
    move.w  (a2, d0.w), d2
    ext.l  d1
    ext.l  d2
    asr.l  #0x1, d1
    asr.l  #0x1, d2
    move.l  d1, AppearanceRecord_MotionDeltaY(a0)
    move.l  d2, AppearanceRecord_MotionDeltaX(a0)
/* @input A5.l boss; scene-frame low-byte bit 1
 * @effect copy that bit to boss V-flip
 * @preserve D0 D1 D2 D3 D4 D5 D6 D7 A0 A1 A2 A3 A4 A5 A6
 * @note CCR internal; no allocation, queue or hardware writes.
 */
SmashDaisaku_UpdateVerticalFlipFromFrameBit:
    btst  #SceneFrame_2FrameToggleBit, SceneFrameCounter_LowByte.w
    bne.opt  SmashDaisaku_SetVerticalFlipFromFrameBit
    bclr  #VDP_TileVFlipHighByteBit, recTileAttributes(a5)
    rts
SmashDaisaku_SetVerticalFlipFromFrameBit:
    bset  #VDP_TileVFlipHighByteBit, recTileAttributes(a5)
    rts
SmashDaisaku_ChooseFlightAttackTransition:
/*
 * ActivePlayerMask gates both choices. Except in the Flying form, frame-phase
 * HIGH-byte bit 2 (word bit 10) or random high-word & $1FF == 0 starts $38.
 * Otherwise every 64 frame-phase ticks, with Y >= $90 and a free D400 slot,
 * stamp $0384 integer XY/full X motion and advance phase. Allocation does not
 * clear child Y motion, phase or fractions; full pool leaves boss unchanged.
 */
    tst.b  ActivePlayerMask.w
    beq.w  SmashDaisaku_Return
    btst  #SmashDaisaku_Behaviour_FlyingFormBit, SmashDaisaku_BehaviourFlags(a5)
    bne.opt  SmashDaisaku_TryEmitFallingPiece
    btst  #SdFrame_SweepReadyBit, SmashDaisaku_FramePhase.w
    beq.opt  SmashDaisaku_CheckRandomSweepGate
SmashDaisaku_EnterSweepApproach:
    move.w  #SmashDaisaku_Phase_RadialApproach, SmashDaisaku_LifecyclePhase.w
    move.b  #(1<<CollisionList2Bit), recCollisionMembership(a5)
    bset  #SmashDaisaku_Action_VerticalDescendingBit, SmashDaisaku_ActionFlags.w
    bclr  #SmashDaisaku_Action_HorizontalTurnedBit, SmashDaisaku_ActionFlags.w
    bclr  #SmashDaisaku_Action_VerticalTurnedBit, SmashDaisaku_ActionFlags.w
    bset  #SmashDaisaku_Behaviour_CaptureActiveBit, SmashDaisaku_BehaviourFlagsByte(a5)
    move.w  #SdFrame_Reset, SmashDaisaku_FramePhase.w
    cmpi.w  #0x120, recScreenX(a5)
    bmi.opt  SmashDaisaku_FaceRightForSweep
    bset  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    rts
SmashDaisaku_FaceRightForSweep:
    bclr  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    rts
SmashDaisaku_CheckRandomSweepGate:
    move.w  RandomState.w, d0
    andi.w  #0x1FF, d0
    beq.opt  SmashDaisaku_EnterSweepApproach
SmashDaisaku_TryEmitFallingPiece:
    move.w  SmashDaisaku_FramePhase.w, d0
    andi.w  #SdFrame_PieceCadenceMask, d0
    bne.w  SmashDaisaku_Return
    cmpi.w  #0x90, recScreenY(a5)
    bmi.w  SmashDaisaku_Return
    jsr  FindFreeRecord_D400.l /* allocate one free object record */
    bne.w  SmashDaisaku_Return
    addq.w  #SmashDaisaku_LifecyclePhaseStride, SmashDaisaku_LifecyclePhase.w
    move.w  #0x4, SmashDaisaku_PhaseTimer.w
    move.l  #SdAnim_SetPieceChild, recMappingFrame(a5)
    move.w  #0x0, recWordMappingTimer(a5)
    move.w  #ObjectSelector_SmashDaisakuFallingSetPiece, recType(a0)
    move.w  recScreenY(a5), recScreenY(a0)
    move.w  recScreenX(a5), recScreenX(a0)
    btst  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    bne.opt  SmashDaisaku_SetFallingPieceLeftward
    move.l  #0xA000, recMotionX(a0)
    addi.w  #0x18, recScreenX(a0)
    rts
SmashDaisaku_SetFallingPieceLeftward:
    move.l  #-0xA000, recMotionX(a0)
    addi.w  #0xFFE8, recScreenX(a0)
    rts
SmashDaisaku_UnusedResetCombatPrefix:
/*
 * Probable unreferenced prefix for the following common reset body.
 */
    move.w  #0x10, SmashDaisaku_PhaseTimer.w
    move.l  #SdAnim_BurstEntryReset, recMappingFrame(a5)
/* @input A5.l boss; caller supplies mapping and shared timer
 * @effect restore Combat/render/membership/budget and policy $20; clear V-flip
 *         and low behaviour bits except airborne; reset mapping timer
 * @preserve D0 D1 D2 D3 D4 D5 D6 D7 A0 A1 A2 A3 A4 A5 A6
 * @note Mapping pointer, motion, XY/fractions, links, flash and timer survive.
 *       CCR internal; no allocation, queue or hardware writes.
 */
SmashDaisaku_ResetCombatWithDefaultPolicy:
    move.w  #SmashDaisaku_Phase_Combat, SmashDaisaku_LifecyclePhase.w
    bclr  #VDP_TileVFlipHighByteBit, recTileAttributes(a5)
    move.w  #RecControl_RenderMovingTimedPacked, recRenderState(a5)
    move.b  #0x4, recRenderPriorityBucket(a5)
    move.w  #0x0, recWordMappingTimer(a5)
    move.b  #(1<<CollisionList2Bit|1<<CollisionList6Bit), recCollisionMembership(a5)
    move.b  #CollisionPolicy_AttackTagMask, recCollisionPolicy(a5)
    move.w  #0x7, SmashDaisaku_ContactBudget(a5)
    andi.b  #(1<<SmashDaisaku_Behaviour_AirborneBit), SmashDaisaku_BehaviourFlagsByte(a5)
    rts
/* @input A5.l boss
 * @effect install neutral mapping/timer 16, then the policy-retaining reset
 * @preserve D0 D1 D2 D3 D4 D5 D6 D7 A0 A1 A2 A3 A4 A5 A6
 * @note No public CCR result, allocation, queue or hardware writes.
 */
SmashDaisaku_ResumeNeutralCombat:
    move.w  #0x10, SmashDaisaku_PhaseTimer.w
    move.l  #SdAnim_NeutralSetup, recMappingFrame(a5)
/* @input A5.l boss; caller supplies mapping and shared timer
 * @effect restore Combat/render/membership/budget, clear V-flip and low
 *         behaviour bits except airborne; reset mapping timer
 * @preserve D0 D1 D2 D3 D4 D5 D6 D7 A0 A1 A2 A3 A4 A5 A6
 * @note Unlike DefaultPolicy reset, retain collision policy. Mapping pointer,
 *       motion, XY/fractions, links, flash and timer also survive. CCR internal.
 */
SmashDaisaku_ResetCombatRetainingPolicy:
    move.w  #SmashDaisaku_Phase_Combat, SmashDaisaku_LifecyclePhase.w
    bclr  #VDP_TileVFlipHighByteBit, recTileAttributes(a5)
    move.w  #RecControl_RenderMovingTimedPacked, recRenderState(a5)
    move.b  #0x4, recRenderPriorityBucket(a5)
    move.w  #0x0, recWordMappingTimer(a5)
    move.b  #(1<<CollisionList2Bit|1<<CollisionList6Bit), recCollisionMembership(a5)
    move.w  #0x7, SmashDaisaku_ContactBudget(a5)
    andi.b  #(1<<SmashDaisaku_Behaviour_AirborneBit), SmashDaisaku_BehaviourFlagsByte(a5)
    rts

/*
 * Shared flash epilogue, also used by the linked-arena owner.
 * @input A5.l record with signed flash countdown +$5A
 * @trash D0
 * @effect clears immunity bit 2; positive countdown sets immunity and decrements,
 *         enabling render bit 15 on odd results, disabling it on even results.
 *         Zero/negative countdown enables rendering without decrement.
 * @note Other GP preserved; no public CCR result, queue or hardware writes.
 *       Countdown 1 reaches zero with immunity still set for this call. Final
 *       render writes can override a phase's hiding/retirement presentation.
 */
SmashDaisaku_PostUpdate:
    bclr  #CollisionPolicy_IgnoreDamageBit, recCollisionPolicy(a5)
    move.w  SmashDaisaku_VisibilityCountdown(a5), d0
    beq.opt  SmashDaisaku_EnableRenderAfterFlash
    bmi.opt  SmashDaisaku_EnableRenderAfterFlash
    bset  #CollisionPolicy_IgnoreDamageBit, recCollisionPolicy(a5)
    subq.w  #0x1, SmashDaisaku_VisibilityCountdown(a5)
    btst  #0x0, SmashDaisaku_VisibilityCountdownByte(a5)
    bne.opt  SmashDaisaku_EnableRenderAfterFlash
    andi.w  #RecControl_RenderEnabledClearMask, recRenderState(a5)
    rts
SmashDaisaku_EnableRenderAfterFlash:
    ori.w  #RecControl_RenderEnabled, recRenderState(a5)
    rts

/*
 * @input A5.l boss; DifficultySetting even offset 0..6; SceneFrameCounter
 * @trash A0 D0
 * @effect load flash duration from four-row difficulty table and contact
 *         budget 7+(scene frame &3); shared timer and all other fields survive
 * @note Other GP preserved; no public CCR result, allocation or queue writes.
 */
SmashDaisaku_ChooseRecoveryTimers:
    movea.l  #SharedCombat_VisibilityDurationByDifficulty, a0
    move.w  DifficultySetting.w, d0
    move.w  (a0, d0.w), SmashDaisaku_VisibilityCountdown(a5)
    move.w  SceneFrameCounter.w, d0
    andi.w  #0x3, d0
    addq.w  #0x7, d0
    move.w  d0, SmashDaisaku_ContactBudget(a5)
    rts

/*
 * @input A5.l boss; shared captured-player short address must be valid
 * @trash A0 A1 D0 D1 D2
 * @effect Quantize integer XY delta through Angle_FromDeltaXY, double the
 *         signed sine/cosine samples and add them to 16.16 Y/X motion.
 *         Y<$90 overrides Y acceleration with +$6000; Y>=$140 with -$6000.
 * @note Uses $9C16, not collision subject +40; no velocity cap or position
 *       integration. Other GP preserved, CCR internal, no hardware writes.
 */
SmashDaisaku_SteerTowardPursuitTarget:
    movea.w  SmashDaisaku_CapturedPlayerLink.w, a0
    move.w  recScreenX(a0), d0
    move.w  recScreenY(a0), d1
    sub.w  recScreenX(a5), d0
    sub.w  recScreenY(a5), d1
    jsr  Angle_FromDeltaXY.l
    movea.l  #SineTable, a0
    movea.l  #CosineTable, a1
    asr.w  #0x7, d2
    andi.w  #TrigWave_OffsetMask, d2
    move.w  (a0, d2.w), d0
    move.w  (a1, d2.w), d1
    ext.l  d0
    ext.l  d1
    asl.l  #0x1, d0
    asl.l  #0x1, d1
    add.l  d1, recMotionX(a5)
    cmpi.w  #0x140, recScreenY(a5)
    bpl.opt  SmashDaisaku_PursuitPushUpAtFloor
    cmpi.w  #0x90, recScreenY(a5)
    bmi.opt  SmashDaisaku_PursuitPushDownAtCeiling
    add.l  d0, recMotionY(a5)
    rts
SmashDaisaku_PursuitPushDownAtCeiling:
    addi.l  #0x6000, recMotionY(a5)
    rts
SmashDaisaku_PursuitPushUpAtFloor:
    subi.l  #0x6000, recMotionY(a5)
    rts
/*
 * @input A5.l boss; shared action bits and player records
 * @trash A0 D0
 * @effect horizontal pursuit first, then Y acceleration +/-$1000; direction
 *         changes latch bit 3 and bypass the +/-1 limit for that call.
 * @note Target picker uses frame WORD bit 10 and unchecked opposite-player
 *       fallback; no players defaults to P1. Ascending turns at targetY-12,
 *       descending at targetY-4. Negative-limit equality overshoots by $1000.
 *       Other GP preserved; no caller CCR contract or direct hardware writes.
 */
SmashDaisaku_UpdateSweepPursuit:
    bsr.opt  SmashDaisaku_UpdateSweepHorizontalPursuit
    jsr  PickTargetPlayerByFrameBit.l
    move.w  recScreenY(a0), d0
    btst  #SmashDaisaku_Action_VerticalDescendingBit, SmashDaisaku_ActionFlags.w
    bne.opt  SmashDaisaku_SweepPursuitCheckDescending
    subi.w  #0xC, d0
    cmp.w  recScreenY(a5), d0
    bmi.opt  SmashDaisaku_SweepPursuitCapUpward
    bset  #SmashDaisaku_Action_VerticalDescendingBit, SmashDaisaku_ActionFlags.w
    bset  #SmashDaisaku_Action_VerticalTurnedBit, SmashDaisaku_ActionFlags.w
    bra.opt  SmashDaisaku_SweepPursuitAccelerateDown
SmashDaisaku_SweepPursuitCapUpward:
    btst  #0x7, recMotionY(a5)
    beq.opt  SmashDaisaku_SweepPursuitAccelerateUp
    cmpi.l  #-0x10000, recMotionY(a5)
    bmi.opt  SmashDaisaku_SweepPursuitReturn
SmashDaisaku_SweepPursuitAccelerateUp:
    subi.l  #0x1000, recMotionY(a5)
    rts
SmashDaisaku_SweepPursuitCheckDescending:
    subq.w  #0x4, d0
    cmp.w  recScreenY(a5), d0
    bpl.opt  SmashDaisaku_SweepPursuitCapDownward
    bclr  #SmashDaisaku_Action_VerticalDescendingBit, SmashDaisaku_ActionFlags.w
    bset  #SmashDaisaku_Action_VerticalTurnedBit, SmashDaisaku_ActionFlags.w
    bra.opt  SmashDaisaku_SweepPursuitAccelerateUp
SmashDaisaku_SweepPursuitCapDownward:
    btst  #0x7, recMotionY(a5)
    bne.opt  SmashDaisaku_SweepPursuitAccelerateDown
    cmpi.l  #0x10000, recMotionY(a5)
    bpl.opt  SmashDaisaku_SweepPursuitReturn
SmashDaisaku_SweepPursuitAccelerateDown:
    addi.l  #0x1000, recMotionY(a5)
    rts
/*
 * @input A5.l boss; H-flip chooses the right ($190/$1A0) or left ($B0/$A0) leg
 * @preserve D0-D7 A0-A6
 * @effect +/-$1000 X acceleration, shared return-leg bit and turn latch bit 2.
 * @note H-flip is retained. Rightward motion holds at +2; leftward motion
 *       at exactly -2 takes one more step, holding only below -2. Integer
 *       coordinate comparisons use N alone. All GP preserved; CCR internal.
 */
SmashDaisaku_UpdateSweepHorizontalPursuit:
    btst  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    beq.opt  SmashDaisaku_SweepLeftSidePursuit
    btst  #SmashDaisaku_Action_HorizontalReturnLegBit, SmashDaisaku_ActionFlags.w
    bne.opt  SmashDaisaku_SweepRightSideReturnLeg
    cmpi.w  #0x190, recScreenX(a5)
    bpl.opt  SmashDaisaku_SweepRightSideCapLeft
    bset  #SmashDaisaku_Action_HorizontalReturnLegBit, SmashDaisaku_ActionFlags.w
    bra.opt  SmashDaisaku_SweepRightSideCapRight
SmashDaisaku_SweepRightSideCapLeft:
    btst  #0x7, recMotionX(a5)
    beq.opt  SmashDaisaku_SweepRightSideAccelerateLeft
    cmpi.l  #-0x20000, recMotionX(a5)
    bmi.opt  SmashDaisaku_SweepPursuitReturn
SmashDaisaku_SweepRightSideAccelerateLeft:
    subi.l  #0x1000, recMotionX(a5)
SmashDaisaku_SweepPursuitReturn:
    rts
SmashDaisaku_SweepRightSideReturnLeg:
    cmpi.w  #0x1A0, recScreenX(a5)
    bmi.opt  SmashDaisaku_SweepRightSideCapRight
    bclr  #SmashDaisaku_Action_HorizontalReturnLegBit, SmashDaisaku_ActionFlags.w
    bset  #SmashDaisaku_Action_HorizontalTurnedBit, SmashDaisaku_ActionFlags.w
    bra.opt  SmashDaisaku_SweepRightSideCapLeft
SmashDaisaku_SweepRightSideCapRight:
    btst  #0x7, recMotionX(a5)
    bne.opt  SmashDaisaku_SweepRightSideAccelerateRight
    cmpi.l  #0x20000, recMotionX(a5)
    bpl.opt  SmashDaisaku_SweepPursuitReturn
SmashDaisaku_SweepRightSideAccelerateRight:
    addi.l  #0x1000, recMotionX(a5)
    rts
SmashDaisaku_SweepLeftSidePursuit:
    btst  #SmashDaisaku_Action_HorizontalReturnLegBit, SmashDaisaku_ActionFlags.w
    bne.opt  SmashDaisaku_SweepLeftSideReturnLeg
    cmpi.w  #0xB0, recScreenX(a5)
    bmi.opt  SmashDaisaku_SweepLeftSideCapRight
    bset  #SmashDaisaku_Action_HorizontalReturnLegBit, SmashDaisaku_ActionFlags.w
    bra.opt  SmashDaisaku_SweepLeftSideCapLeft
SmashDaisaku_SweepLeftSideCapRight:
    btst  #0x7, recMotionX(a5)
    bne.opt  SmashDaisaku_SweepLeftSideAccelerateRight
    cmpi.l  #0x20000, recMotionX(a5)
    bpl.opt  SmashDaisaku_SweepPursuitReturn
SmashDaisaku_SweepLeftSideAccelerateRight:
    addi.l  #0x1000, recMotionX(a5)
    rts
SmashDaisaku_SweepLeftSideReturnLeg:
    cmpi.w  #0xA0, recScreenX(a5)
    bpl.opt  SmashDaisaku_SweepLeftSideCapLeft
    bclr  #SmashDaisaku_Action_HorizontalReturnLegBit, SmashDaisaku_ActionFlags.w
    bset  #SmashDaisaku_Action_HorizontalTurnedBit, SmashDaisaku_ActionFlags.w
    bra.opt  SmashDaisaku_SweepLeftSideCapRight
SmashDaisaku_SweepLeftSideCapLeft:
    btst  #0x7, recMotionX(a5)
    beq.opt  SmashDaisaku_SweepLeftSideAccelerateLeft
    cmpi.l  #-0x20000, recMotionX(a5)
    bmi.w  SmashDaisaku_SweepPursuitReturn
SmashDaisaku_SweepLeftSideAccelerateLeft:
    subi.l  #0x1000, recMotionX(a5)
    rts
/*
 * @input A5.l boss; rank even offset 0..14
 * @input D0.w nearer-player X distance (including the no-player $FFFF sentinel)
 * @trash A0 D1 D6 D7
 * @effect Select grab, burst, jump or ranked escort; no motion integration.
 * @note Wall flags override distance: vitality below $800 selects escort,
 *       otherwise only every 64th frame. Away from walls, <26 grabs, 26..63
 *       holds, 64..79 tries burst; beyond rank threshold the 2048-frame
 *       window selects jump (<$180), 64-frame or 128-frame escort cadence.
 *       D0 and other GP preserved; no public CCR or direct hardware writes.
 */
SmashDaisaku_SelectRetreatActionByRange:
    move.w  SmashDaisaku_BehaviourFlags(a5), d1
    andi.w  #SmashDaisaku_Behaviour_ArenaEdgeMask, d1
    beq.opt  SmashDaisaku_SelectRetreatActionAwayFromEdge
    cmpi.w  #0x800, recVitality(a5)
    bmi.w  SmashDaisaku_EnterEscortWindup
    bra.opt  SmashDaisaku_CheckEscortSpawn64FrameGate
SmashDaisaku_SelectRetreatActionAwayFromEdge:
    cmpi.w  #0x1A, d0
    bmi.w  SmashDaisaku_EnterLinkedRecordSetup
    cmpi.w  #0x40, d0
    bmi.w  SmashDaisaku_Return
    cmpi.w  #0x50, d0
    bmi.w  SmashDaisaku_TryEnterRadialBurstDecision
    movea.l  #SmashDaisaku_PursuitRangeThresholdsByRank, a0
    move.w  RunningRank.w, d1
    cmp.w  (a0, d1.w), d0
    bmi.w  SmashDaisaku_Return
    move.w  SceneFrameCounter.w, d1
    andi.w  #0x7FF, d1
    cmpi.w  #0x400, d1
    bpl.opt  SmashDaisaku_CheckEscortSpawn128FrameGate
    cmpi.w  #0x180, d1
    bmi.w  SmashDaisaku_EnterJumpRise
    bra.opt  SmashDaisaku_CheckEscortSpawn64FrameGate
/*
 * @input A5.l boss; rank even offset 0..14
 * @input D0.w nearer-player X distance (including the no-player $FFFF sentinel)
 * @trash A0 D1 D6 D7
 * @effect <26 grabs, 26..87 holds, 88..95 tries burst; ranked escort only
 *         beyond threshold, in the last half of the 2048-frame window and
 *         on a 128-frame boundary. No wall override or jump route here.
 * @note D0 and other GP preserved; N-only range comparisons, CCR internal.
 */
SmashDaisaku_SelectApproachActionByRange:
    cmpi.w  #0x1A, d0
    bmi.w  SmashDaisaku_EnterLinkedRecordSetup
    cmpi.w  #0x58, d0
    bmi.w  SmashDaisaku_Return
    cmpi.w  #0x60, d0
    bmi.opt  SmashDaisaku_TryEnterRadialBurstDecision
    movea.l  #SmashDaisaku_PursuitRangeThresholdsByRank, a0
    move.w  RunningRank.w, d1
    cmp.w  (a0, d1.w), d0
    bmi.w  SmashDaisaku_Return
    move.w  SceneFrameCounter.w, d1
    andi.w  #0x7FF, d1
    cmpi.w  #0x400, d1
    bmi.w  SmashDaisaku_Return
    bra.opt  SmashDaisaku_CheckEscortSpawn128FrameGate
SmashDaisaku_CheckEscortSpawn64FrameGate:
    move.w  SceneFrameCounter.w, d1
    andi.w  #0x3F, d1
    beq.opt  SmashDaisaku_EnterEscortWindup
    rts
SmashDaisaku_CheckEscortSpawn128FrameGate:
    move.w  SceneFrameCounter.w, d1
    andi.w  #0x7F, d1
    bne.w  SmashDaisaku_Return
SmashDaisaku_EnterEscortWindup:
    move.w  #SmashDaisaku_Phase_EscortSpawn, SmashDaisaku_LifecyclePhase.w
    move.l  #0x0, recMotionX(a5)
    move.l  #SdAnim_MinionSpawn, recMappingFrame(a5)
    move.w  #0x0, recWordMappingTimer(a5)
    bset  #SmashDaisaku_Behaviour_CaptureActiveBit, SmashDaisaku_BehaviourFlagsByte(a5)
    move.w  #0x30, SmashDaisaku_PhaseTimer.w
    rts

SmashDaisaku_PursuitRangeThresholdsByRank:
/*
 * Eight minimum-distance thresholds indexed by even RunningRank offset.
 */
    .2byte  0x00A0,0x0098,0x008C,0x007C,0x0078,0x0070,0x006A,0x0064

/* Carry rejects when unsigned ((frame ASR 1)&31)+rankSpeed < PRNG byte 1.
 * Accepted burst sets Y=-5.5 and behaviour bit 0, but retains BOTH timers;
 * JumpRise below likewise retains timers and sets Y=-3.25. Neither advances
 * the RNG. Range entry into GrabSetup instead clears X motion and subject
 * link, installs behaviour $6001/membership $23, retaining Y and timers.
 * @input A5.l boss; RunningRankSpeed/SceneFrameCounter/PRNG byte 1
 * @trash D6 D7
 * @effect optionally enter BurstDecision with Y=-5.5 and busy behaviour bit
 * @note Other GP preserved; public CCR result unspecified; no queue writes.
 */
SmashDaisaku_TryEnterRadialBurstDecision:
    jsr  SceneTiming_CompareRankSpeedPlusFramePhaseToRandomByte.l
    bcs.opt  SmashDaisaku_RadialBurstDecisionRejected
    move.w  #SmashDaisaku_Phase_BurstDecision, SmashDaisaku_LifecyclePhase.w
    move.l  #-0x58000, recMotionY(a5)
    move.l  #SdAnim_BurstEntry, recMappingFrame(a5)
    bset  #SmashDaisaku_Behaviour_CaptureActiveBit, SmashDaisaku_BehaviourFlagsByte(a5)
    rts
SmashDaisaku_EnterJumpRise:
    move.w  #SmashDaisaku_Phase_JumpRise, SmashDaisaku_LifecyclePhase.w
    move.l  #-0x34000, recMotionY(a5)
    move.l  #SdAnim_JumpRise, recMappingFrame(a5)
    bset  #SmashDaisaku_Behaviour_CaptureActiveBit, SmashDaisaku_BehaviourFlagsByte(a5)
    rts
SmashDaisaku_RadialBurstDecisionRejected:
    rts
/*
 * @input A5.l boss; scene frame, PRNG upper WORD and persistent arena flags
 * @trash D0
 * @effect Horizontal steering first; +/-$1800 Y acceleration with +/-1.125
 *         limits. Every 32 frames Y<$C8 sets downward, Y>=$F0 clears it;
 *         middle-band random bit 1 is ORed in, not assigned.
 * @note Between samples the stored direction persists. Negative-limit
 *       equality overshoots once. Other GP preserved; CCR internal.
 */
SmashDaisaku_SteerArenaVelocity:
    bsr.opt  SmashDaisaku_SteerArenaHorizontal
    move.w  SceneFrameCounter.w, d0
    andi.w  #0x1F, d0
    bne.opt  SmashDaisaku_SteerArenaApplyVerticalDirection
    cmpi.w  #0xC8, recScreenY(a5)
    bpl.opt  SmashDaisaku_SteerArenaCheckLowerYBand
    ori.w  #1<<SmashDaisaku_ArenaDownwardBit, SmashDaisaku_ArenaMotionFlags.w
    bra.opt  SmashDaisaku_SteerArenaCapDownward
SmashDaisaku_SteerArenaCheckLowerYBand:
    cmpi.w  #0xF0, recScreenY(a5)
    bmi.opt  SmashDaisaku_SteerArenaSampleMiddleYDirection
    andi.w  #0xFFFF^(1<<SmashDaisaku_ArenaDownwardBit), SmashDaisaku_ArenaMotionFlags.w
    bra.opt  SmashDaisaku_SteerArenaCapUpward
SmashDaisaku_SteerArenaSampleMiddleYDirection:
    move.w  RandomState.w, d0
    andi.w  #0x2, d0
    or.w  d0, SmashDaisaku_ArenaMotionFlags.w
SmashDaisaku_SteerArenaApplyVerticalDirection:
    btst  #SmashDaisaku_ArenaDownwardBit, SmashDaisaku_ArenaMotionFlagsByte.w
    bne.opt  SmashDaisaku_SteerArenaCapDownward
SmashDaisaku_SteerArenaCapUpward:
    btst  #0x7, recMotionY(a5)
    beq.opt  SmashDaisaku_SteerArenaAccelerateUp
    cmpi.l  #-0x12000, recMotionY(a5)
    bmi.opt  SmashDaisaku_SteerArenaReturn
SmashDaisaku_SteerArenaAccelerateUp:
    subi.l  #0x1800, recMotionY(a5)
    rts
SmashDaisaku_SteerArenaCapDownward:
    btst  #0x7, recMotionY(a5)
    bne.opt  SmashDaisaku_SteerArenaAccelerateDown
    cmpi.l  #0x12000, recMotionY(a5)
    bpl.opt  SmashDaisaku_SteerArenaReturn
SmashDaisaku_SteerArenaAccelerateDown:
    addi.l  #0x1800, recMotionY(a5)
SmashDaisaku_SteerArenaReturn:
    rts
/*
 * @input A5.l boss; scene frame and PRNG byte 1
 * @trash D0
 * @effect X<$B0 steers right, X>=$190 left. Between walls, every 64 frames
 *         random bit 2 chooses direction, otherwise current H-flip does.
 *         Set H-flip and accelerate +/-$3000 within +/-4.25 limits.
 * @note Negative-limit equality overshoots once. No RNG advance; other GP
 *       preserved, CCR internal. This does not clamp coordinates.
 */
SmashDaisaku_SteerArenaHorizontal:
    cmpi.w  #0xB0, recScreenX(a5)
    bmi.opt  SmashDaisaku_SteerArenaCapRight
    cmpi.w  #0x190, recScreenX(a5)
    bpl.opt  SmashDaisaku_SteerArenaCapLeft
    move.w  SceneFrameCounter.w, d0
    andi.w  #0x3F, d0
    beq.opt  SmashDaisaku_SteerArenaSampleHorizontalDirection
    btst  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    bne.opt  SmashDaisaku_SteerArenaCapLeft
    bra.opt  SmashDaisaku_SteerArenaCapRight
SmashDaisaku_SteerArenaSampleHorizontalDirection:
    btst  #0x2, RandomState_Byte1.w
    bne.opt  SmashDaisaku_SteerArenaCapRight
SmashDaisaku_SteerArenaCapLeft:
    bset  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    btst  #0x7, recMotionX(a5)
    beq.opt  SmashDaisaku_SteerArenaAccelerateLeft
    cmpi.l  #-0x44000, recMotionX(a5)
    bmi.opt  SmashDaisaku_SteerArenaReturn
SmashDaisaku_SteerArenaAccelerateLeft:
    subi.l  #0x3000, recMotionX(a5)
    rts
SmashDaisaku_SteerArenaCapRight:
    bclr  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    btst  #0x7, recMotionX(a5)
    bne.opt  SmashDaisaku_SteerArenaAccelerateRight
    cmpi.l  #0x44000, recMotionX(a5)
    bpl.opt  SmashDaisaku_SteerArenaReturn
SmashDaisaku_SteerArenaAccelerateRight:
    addi.l  #0x3000, recMotionX(a5)
    rts
/*
 * @input A5.l boss with 16.16 motion and integer screen Y
 * @preserve D0-D7 A0-A6
 * @effect Damp X toward zero by $8000 without crossing it. Add $6000 to Y
 *         when Y is negative or <$90; subtract at Y>=$150. In the middle
 *         band accelerate against the current Y sign; no vertical cap.
 * @note All GP preserved; CCR internal. Combat $10 later overwrites this
 *       helper's Y output with +/-0.75, retaining only its X damping.
 */
SmashDaisaku_DampHoverVelocity:
    btst  #0x7, recMotionX(a5)
    bne.opt  SmashDaisaku_DampHoverNegativeX
    cmpi.l  #0x8000, recMotionX(a5)
    bmi.opt  SmashDaisaku_ZeroHoverX
    subi.l  #0x8000, recMotionX(a5)
    bra.opt  SmashDaisaku_AdjustHoverVerticalVelocity
SmashDaisaku_DampHoverNegativeX:
    cmpi.l  #-0x8000, recMotionX(a5)
    bpl.opt  SmashDaisaku_ZeroHoverX
    addi.l  #0x8000, recMotionX(a5)
    bra.opt  SmashDaisaku_AdjustHoverVerticalVelocity
SmashDaisaku_ZeroHoverX:
    move.l  #0x0, recMotionX(a5)
SmashDaisaku_AdjustHoverVerticalVelocity:
    btst  #0x7, recScreenY(a5)
    bne.opt  SmashDaisaku_HoverAccelerateDown
    cmpi.w  #0x150, recScreenY(a5)
    bpl.opt  SmashDaisaku_HoverAccelerateUp
    cmpi.w  #0x90, recScreenY(a5)
    bmi.opt  SmashDaisaku_HoverAccelerateDown
    btst  #0x7, recMotionY(a5)
    bne.opt  SmashDaisaku_HoverAccelerateDown
SmashDaisaku_HoverAccelerateUp:
    subi.l  #0x6000, recMotionY(a5)
    rts
SmashDaisaku_HoverAccelerateDown:
    addi.l  #0x6000, recMotionY(a5)
    rts
/* @input A5.l boss; scene frame, random high word and D400 pool
 * @trash A0 D0 D1 D7
 * @effect attempt scripted appearance with direction magnitude 2/alternate cursor
 * @note Common spawn contract below; other GP preserved, CCR internal.
 */
SmashDaisaku_UnusedEmitFlareSpeed2:
    move.l  #AppearanceScriptStep_SmashDaisakuController_01, d7
    moveq  #2, d1
    bra.opt  SmashDaisaku_EmitFlareCommon
/* @input A5.l boss; scene frame, random high word and D400 pool
 * @trash A0 D0 D1 D7
 * @effect attempt scripted appearance with direction magnitude 1
 * @note Common spawn contract below; other GP preserved, CCR internal.
 */
SmashDaisaku_EmitFlare:
    move.l  #AppearanceScriptStep_BurstPal0FlickerMediumTail, d7
    moveq  #1, d1
    bra.opt  SmashDaisaku_EmitFlareCommon
/* @input A5.l boss; scene frame, random high word and D400 pool
 * @trash A0 D0 D1 D7
 * @effect attempt scripted appearance with direction magnitude 4
 * @note Common spawn contract below; other GP preserved, CCR internal.
 */
SmashDaisaku_EmitWideFlare:
    move.l  #AppearanceScriptStep_BurstPal0FlickerMediumTail, d7
    moveq  #4, d1
/*
 * @input A5.l boss
 * @input D1.w direction magnitude
 * @input D7.l appearance script cursor
 * @trash A0 D0 D1
 * @effect every fourth scene frame allocate ScriptedAppearance in D400..DE20;
 *         stamp script/integer XY and facing-signed high WORD of base X motion
 * @note Child X fraction, Y motion, phase and all other fields survive; full
 *       pool has no RAM effect. D0.w returns frame&3 when skipped, final
 *       occupied selector when full, random high word&7 on success; $30 uses
 *       this parity. Other GP preserved; no queue/hardware writes or CCR result.
 * Three variants supply TWO script cursors with direction magnitudes 2/1/4.
 * All three script entrypoints sample tile $4B5..$53A from common VRAM $9000
 * (StageResource_SpaceflightEntryTiles_VRAM9000), not the boss's cache. Stage 5
 * and Flying resource profiles leave that resident run intact. The velocity
 * appearance helper above starts one row earlier in the same graphics family.
 */
SmashDaisaku_EmitFlareCommon:
    move.w  SceneFrameCounter.w, d0
    andi.w  #0x3, d0
    bne.opt  SmashDaisaku_EmitFlareReturn
    jsr  FindFreeRecord_D400.l /* allocate one free object record */
    bne.opt  SmashDaisaku_EmitFlareReturn
    move.w  #ObjectSelector_ScriptedAppearance, recType(a0)
    move.l  d7, AppearanceRecord_ScriptCursor(a0)
    move.w  recScreenX(a5), recScreenX(a0)
    move.w  recScreenY(a5), recScreenY(a0)
    move.w  RandomState.w, d0
    andi.w  #0x7, d0
    addi.w  #0xFFF8, recScreenY(a0)
    add.w  d0, recScreenY(a0)
    btst  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    bne.opt  SmashDaisaku_StoreFlareVelocityX
    eori.w  #0xFFFF, d1
    addq.w  #0x1, d1
SmashDaisaku_StoreFlareVelocityX:
    move.w  d1, recMotionX(a0)
SmashDaisaku_EmitFlareReturn:
    rts
/* @input SceneFrameCounter; sound queue may be full
 * @trash D0
 * @effect attempt sound $DF every 128 scene frames; never advance RNG
 * @note Other GP preserved; no public CCR result or direct hardware writes.
 */
SmashDaisaku_MaybeQueueFlightVoice:
    move.w  SceneFrameCounter.w, d0
    andi.w  #0x7F, d0
    bne.w  SmashDaisaku_Return
    move.b  #0xDF, d0
    jmp  SoundCommandQueue_Enqueue.l
