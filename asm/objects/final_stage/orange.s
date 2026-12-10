/* MODULE OWNERSHIP */
/* @module linked_arena_combat_phase_controller $04E7C4 $04F74A */
/* @region m68k_code linked_arena_combat_phase_controller_update $04E7C4 $04E96C */
/* @region pointer_table linked_arena_combat_phase_controller_lifecycle_dispatch_table $04E96C $04E9D0 */
/* @region m68k_code linked_arena_combat_phase_controller_initialize $04E9D0 $04EA3C */
/* @region m68k_code linked_arena_combat_phase_controller_banner_wait $04EA3C $04EA5A */
/* @region m68k_code linked_arena_combat_phase_controller_timed_phase_entry $04EA5A $04EA98 */
/* @region m68k_code linked_arena_combat_phase_controller_animation_wait $04EA98 $04EAC6 */
/* @region m68k_code linked_arena_combat_phase_controller_phase_selection $04EAC6 $04ECB2 */
/* @region structured_data linked_arena_combat_phase_controller_phase_thresholds $04ECB2 $04ECBA */
/* @region m68k_code linked_arena_combat_phase_controller_impact_descent $04ECBA $04ECE8 */
/* @region m68k_code linked_arena_combat_phase_controller_timed_return $04ECE8 $04ECFA */
/* @region m68k_code linked_arena_combat_phase_controller_collision_release $04ECFA $04ED0A */
/* @region m68k_code linked_arena_combat_phase_controller_bounce_impulse $04ED0A $04ED7C */
/* @region m68k_code linked_arena_combat_phase_controller_floor_clamp $04ED7C $04EDC8 */
/* @region m68k_code linked_arena_combat_phase_controller_saved_motion_charge $04EDC8 $04EDF0 */
/* @region m68k_code linked_arena_combat_phase_controller_floor_descent $04EDF0 $04EE0E */
/* @region m68k_code linked_arena_combat_phase_controller_paired_record_spawn $04EE0E $04EE6E */
/* @region m68k_code linked_arena_combat_phase_controller_burst_animation_wait $04EE6E $04EEA4 */
/* @region m68k_code linked_arena_combat_phase_controller_linked_release_or_drive $04EEA4 $04EF12 */
/* @region m68k_code linked_arena_combat_phase_controller_linked_record_drive $04EF12 $04F024 */
/* @region structured_data linked_arena_combat_phase_controller_linked_motion_rows $04F024 $04F044 */
/* @region m68k_code linked_arena_combat_phase_controller_timed_record_spawn $04F044 $04F096 */
/* @region m68k_code linked_arena_combat_phase_controller_targeted_attack_prepare $04F096 $04F10A */
/* @region structured_data linked_arena_combat_phase_controller_linked_motion_table $04F10A $04F11A */
/* @region m68k_code linked_arena_combat_phase_controller_target_tracking_and_emit $04F11A $04F19E */
/* @region m68k_code linked_arena_combat_phase_controller_heavy_attack $04F19E $04F220 */
/* @region m68k_code linked_arena_combat_phase_controller_targeted_descent $04F220 $04F300 */
/* @region m68k_code linked_arena_combat_phase_controller_descent_bounce $04F300 $04F366 */
/* @region m68k_code linked_arena_combat_phase_controller_ground_burst $04F366 $04F3BE */
/* @region m68k_code linked_arena_combat_phase_controller_defeat_launch $04F3BE $04F426 */
/* @region m68k_code linked_arena_combat_phase_controller_retirement_motion $04F426 $04F518 */
/* @region structured_data linked_arena_combat_phase_controller_rank_thresholds $04F518 $04F528 */
/* @region m68k_code linked_arena_combat_phase_controller_spawn_helpers $04F528 $04F74A */
/* @external AppearanceScript_SmokePuffPal3Short $0564FC */
/* @external AppearanceScript_SmokePuffPal3Fast $056580 */
/* @external Angle_FromDeltaXY $003202 */
/* @external AwardScore $0035D6 */
/* @external CosineTable $0297FC */
/* @external DeltaToNearerPlayer $029F7A */
/* @external FindFreeRecord_D400 $055FC0 */
/* @external MapCollision_SettleVerticalAtYOffset $029B82 */
/* @external SmashDaisaku_PostUpdate $030CF4 */
/* @external SineTable $02977C */
/* @external OrangeBoss_ContactFlashDurationByDifficulty $03DEB8 */
/* @external SharedWordTimedSpriteMapping_Entry $0BFB06 */
/* @external SharedWordTimedSpriteMapping_Idle $0C0022 */
/* @external SharedWordTimedSpriteMapping_Approach $0C007E */
/* @external PickTargetPlayerByFrameBit $029E9C */
/* @external FinalStageSceneRecords_RetireExceptSelectorPair $0500E6 */
/* @external SharedWordTimedSpriteMapping_Final $0BFB62 */
/* @external SharedWordTimedSpriteMapping_FinalContinuation $0BFBF6 */
/* @external SharedWordTimedSpriteMapping_LinkedArenaAirborneImpact $0BFC66 */
/* @external SharedWordTimedSpriteMapping_LinkedArenaDefeatPresentation $0BFC96 */
/* @external SharedWordTimedSpriteMapping_LinkedArenaDescendingPhase $0BFCC6 */
/* @external SharedWordTimedSpriteMapping_LinkedArenaChargePhase $0BFCF6 */
/* @external SharedWordTimedSpriteMapping_LinkedArenaTargetedDescent $0BFD26 */
/* @external SharedWordTimedSpriteMapping_LinkedArenaLinkedRelease $0BFD56 */
/* @external SharedWordTimedSpriteMapping_LinkedArenaImpactRecovery $0BFF5E */
/* @external SharedWordTimedSpriteMapping_LinkedArenaImpact $0BFF72 */
/* @external CachedSpriteFrame_LinkedArenaCombatPhaseController_02 $0BFEB6 */
/* @external CachedSpriteFrame_LinkedArenaCombatPhaseController_01 $0BFE8E */
/* @external CachedSpriteFrame_LinkedArenaCombatPhaseController_03 $0BFEDE */
/* @external CachedSpriteFrame_LinkedArenaCombatPhaseController_04 $0BFF06 */
/* @external SoundCommandQueue_Enqueue $003196 */
/* @external SpawnScriptedAppearanceFallingTrailEveryFourFrames $03EB82 */
/* @external SpawnSceneMotionFlickerRecordEveryOtherFrame $03EA52 */
/* END MODULE OWNERSHIP */
/*
 * Linked arena combat phase controller (selector $0548). Final Stage's sequence
 * installs it in record $FFFFA800 once FinalStageEncounterSequence_EmitScaledFontWidths
 * finishes, and initialisation registers it as the banner's boss record. Each frame
 * runs a shared prologue (clock, defeat, arena X clamp, hit and release reactions),
 * one of 25 phase handlers, then SmashDaisaku_PostUpdate, which the encounter
 * shares. The phase value is the dispatch-table offset; the phase graph sits beside
 * the table. No character or encounter identity is inferred from the selector.
 * Bounded unknown: the exit of $14 DescendToImpact depends on arena state that was
 * not reproduced from a fresh record.
 * Entries take A5 = own record, preserve D6 and A3-A6, have no public CCR result and
 * make no direct hardware writes.
 */

    .section .rom.linked_arena_combat_phase_controller,"ax",@progbits

    .global LinkedArenaCombatPhaseController_LoadDifficultyLandingHeight
    .global LinkedArenaCombatPhaseController_Update

    .extern AppearanceScript_SmokePuffPal3Short
    .extern AppearanceScript_SmokePuffPal3Fast
    .extern Angle_FromDeltaXY
    .extern AwardScore
    .extern CosineTable
    .extern DeltaToNearerPlayer
    .extern FindFreeRecord_D400
    .extern MapCollision_SettleVerticalAtYOffset
    .extern SmashDaisaku_PostUpdate
    .extern SineTable
    .extern OrangeBoss_ContactFlashDurationByDifficulty
    .extern SharedWordTimedSpriteMapping_Entry
    .extern SharedWordTimedSpriteMapping_Idle
    .extern SharedWordTimedSpriteMapping_Approach
    .extern PickTargetPlayerByFrameBit
    .extern FinalStageSceneRecords_RetireExceptSelectorPair
    .extern SharedWordTimedSpriteMapping_Final
    .extern SharedWordTimedSpriteMapping_FinalContinuation
    .extern SharedWordTimedSpriteMapping_LinkedArenaAirborneImpact
    .extern SharedWordTimedSpriteMapping_LinkedArenaDefeatPresentation
    .extern SharedWordTimedSpriteMapping_LinkedArenaDescendingPhase
    .extern SharedWordTimedSpriteMapping_LinkedArenaChargePhase
    .extern SharedWordTimedSpriteMapping_LinkedArenaTargetedDescent
    .extern SharedWordTimedSpriteMapping_LinkedArenaLinkedRelease
    .extern SharedWordTimedSpriteMapping_LinkedArenaImpactRecovery
    .extern SharedWordTimedSpriteMapping_LinkedArenaImpact
    .extern CachedSpriteFrame_LinkedArenaCombatPhaseController_02
    .extern CachedSpriteFrame_LinkedArenaCombatPhaseController_01
    .extern CachedSpriteFrame_LinkedArenaCombatPhaseController_03
    .extern CachedSpriteFrame_LinkedArenaCombatPhaseController_04
    .extern SoundCommandQueue_Enqueue
    .extern SpawnScriptedAppearanceFallingTrailEveryFourFrames
    .extern SpawnSceneMotionFlickerRecordEveryOtherFrame

    .extern SineTable
    .extern CosineTable
    .include "../../gnu/game_ram.inc"
    .include "../../gnu/objects/record_fields.inc"
    .include "../../gnu/objects/render_fields.inc"
#include "../../gnu/objects/collision_fields.inc"
    .include "../../gnu/objects/selectors.inc"
    .include "../../gnu/objects/timed_radial_fields.inc"
    .include "../../gnu/objects/effect_fields.inc"
    .include "../../gnu/hardware/vdp.inc"
    .include "../../gnu/banner_modes.inc"
    .include "../../gnu/trig_wave.inc"
    .include "../../gnu/sound/sound_control.inc"

/* Private record union.  The phase timer/target word at +$48 is reused for
 * countdowns and a selected target record, while trailing words hold
 * defeat/recovery phase and attack bookkeeping. */
    .equ LinkedArenaCombatPhaseController_CombatPhase, 0x04
    .equ ArenaPhase_Init, 0x00
    .equ ArenaPhase_WaitBanner, 0x04
    .equ ArenaPhase_EnterTimed, 0x08
    .equ ArenaPhase_WaitAnim, 0x0C
    .equ ArenaPhase_SelectBehavior, 0x10
    .equ ArenaPhase_DescendImpact, 0x14
    .equ ArenaPhase_WaitReturn, 0x18
    .equ ArenaPhase_WaitCollRel, 0x1C
    .equ ArenaPhase_BounceImpulse, 0x20
    .equ ArenaPhase_ClampFloor, 0x24
    .equ ArenaPhase_ChargeMotion, 0x28
    .equ ArenaPhase_DescendFloor, 0x2C
    .equ ArenaPhase_SpawnPaired, 0x30
    .equ ArenaPhase_WaitAnimBurst, 0x34
    .equ ArenaPhase_ReleaseOrLink, 0x38
    .equ ArenaPhase_DriveLinked, 0x3C
    .equ ArenaPhase_SpawnTimed, 0x40
    .equ ArenaPhase_PrepTargetAtk, 0x44
    .equ ArenaPhase_TrackAndEmit, 0x48
    .equ ArenaPhase_EmitBurst, 0x4C
    .equ ArenaPhase_StartHeavyAtk, 0x50
    .equ ArenaPhase_TargetDescent, 0x54
    .equ ArenaPhase_DescendBounce, 0x58
    .equ ArenaPhase_LaunchStoredY, 0x5C
    .equ ArenaPhase_MoveToRetire, 0x60
    .equ LinkedArenaCombatPhaseController_CurrentAnimationScript, 0x08
    .equ ArenaPhase_AnimTimer, 0x0C
    .equ LinkedArenaCombatPhaseController_PhaseTimerOrTargetRecord, 0x48
    .equ LinkedArenaCombatPhaseController_DefeatOriginY, 0x4A
    .equ LinkedArenaCombatPhaseController_SavedHorizontalVelocity, 0x4C
    .equ LinkedArenaCombatPhaseController_PhaseClock, 0x50
    /* The clock is a per-record frame counter that wraps; the selection thresholds below read it. */
    .equ ArenaPhase_ClockWrap, 0x1600
    .equ ArenaPhase_LateAirClock, 0x0700
    .equ ArenaPhase_LowVitClock, 0x0E00
    .equ ArenaPhase_LowVitThresh, 0x0514
    .equ ArenaPhase_FloorY, 0x0118
    .equ ArenaPhase_LeftBound, 0x88
    .equ ArenaPhase_LeftClampX, 0x8A
    .equ ArenaPhase_RightBound, 0x1B8
    .equ ArenaPhase_RightClampX, 0x1B6
    .equ ArenaPhase_DefeatScore, 0x54109
    .equ ArenaPhase_DescentCue, 0xEF
    /* PhaseStatusFlags (+$5C): bit 0 defeat in progress, bit 1 hit already handled
     * (suppresses collision response), bit 2 free horizontal motion (no arena clamp). */
    .equ ArenaPhase_StatusDefeat, 0
    .equ ArenaPhase_StatusHit, 1
    .equ ArenaPhase_StatusUnclamp, 2
    .equ ArenaPhase_StatusNone, 0
    .equ LinkedArenaCombatPhaseController_CollisionRecoveryTimer, 0x58
    .equ LinkedArenaCombatPhaseController_DifficultyLandingHeight, 0x5A
    .equ ArenaPhase_StatusFlags, 0x5C
    .equ LinkedArenaCombatPhaseController_CollisionRecoveryBudget, 0x5E

/* Private views used when this object seeds known child selectors. */
    .equ ArenaPhase_ImpactCenterX, OrbitingRing_OrbitCenterX
    .equ ArenaPhase_ImpactCenterY, OrbitingRing_OrbitCenterY
    .equ ArenaPhase_ImpactScaleX, OrbitingRing_OrbitXScaleShift
    .equ ArenaPhase_ImpactScaleY, OrbitingRing_OrbitYScaleShift
    .equ ArenaPhase_ChildScript, 0x48

/* Shared arena-motion workspace consumed by SceneMotionFlickerRecord effects. */
    .equ ArenaPhase_SceneDeltaX, SceneWorkspace8000+0x1834
    .equ ArenaPhase_SceneDeltaY, SceneWorkspace8000+0x1838
    .equ ArenaPhase_SceneMode, SceneWorkspace8000+0x183C
    .equ ArenaPhase_SceneDeltaOn, 1

/* Named animation entries used by the controller's phase transitions. */
    .equ ArenaPhase_AnimDefeat, SharedWordTimedSpriteMapping_LinkedArenaDefeatPresentation
    .equ ArenaPhase_AnimDescend, SharedWordTimedSpriteMapping_LinkedArenaDescendingPhase
    .equ ArenaPhase_AnimCharge, SharedWordTimedSpriteMapping_LinkedArenaChargePhase
    .equ ArenaPhase_AnimTargetDesc, SharedWordTimedSpriteMapping_LinkedArenaTargetedDescent
    .equ ArenaPhase_AnimLinkRel, SharedWordTimedSpriteMapping_LinkedArenaLinkedRelease
    .equ ArenaPhase_AnimAirImpact, SharedWordTimedSpriteMapping_LinkedArenaAirborneImpact
    .equ ArenaPhase_AnimRecover, SharedWordTimedSpriteMapping_LinkedArenaImpactRecovery
    .equ ArenaPhase_AnimAttack, SharedWordTimedSpriteMapping_FinalContinuation
    .equ ArenaPhase_AnimImpact, SharedWordTimedSpriteMapping_LinkedArenaImpact
    .equ ArenaPhase_AnimInit, SharedWordTimedSpriteMapping_Entry
    .equ ArenaPhase_AnimGroundBurst, SharedWordTimedSpriteMapping_Approach
    .equ ArenaPhase_PoseFrame0, CachedSpriteFrame_LinkedArenaCombatPhaseController_02
    .equ ArenaPhase_PoseFrame1, CachedSpriteFrame_LinkedArenaCombatPhaseController_01
    .equ ArenaPhase_PoseFrame2, CachedSpriteFrame_LinkedArenaCombatPhaseController_03
    .equ ArenaPhase_PoseFrame3, CachedSpriteFrame_LinkedArenaCombatPhaseController_04
    .equ ArenaPhase_DirScript, AppearanceScript_SmokePuffPal3Short
    .equ ArenaPhase_SmokeScript, AppearanceScript_SmokePuffPal3Fast

/*
 * One frame. PhaseClock (+$50) counts to $1600 and wraps. Negative vitality (status
 * bit 0 clear) awards the defeat score and enters $5C stopped and non-colliding. X is
 * held in $88..$1B8 unless status bit 2 is set. A hit (collision bit 5, status bit 1
 * clear) starts recovery ($18, timer 3, one point of the +$5E budget) or, with the
 * budget spent or policy bit 4 set, the descending attack (cue $EF, $14, landing
 * height +$5A, budget 12). A released linked record (policy bit 1 with a player link)
 * enters $1C. Then the phase handler runs, then the shared post-update.
 * @input A5.l record, selector $0548, phase $00..$60 in steps of 4
 * @trash A0 A1 A2 D0 D1 D2 D3 D4 D5 D7
 * @effect spawns, by phase, $0100 scripted appearance, $0288 flicker (through the arena motion workspace
 *         $FFFF9834-$FFFF983C), $054C ArcEmitter, $0558 PolarEmitter, $0560 TimedRadialSpawnController and
 *         falling-trail records; registers the banner boss record; awards score on defeat
 * @evidence Observed
 */
LinkedArenaCombatPhaseController_Update:
    bsr.opt  LinkedArenaCombatPhaseController_AdvancePhaseAndDispatch
    jmp  SmashDaisaku_PostUpdate.l
LinkedArenaCombatPhaseController_AdvancePhaseAndDispatch:
    addq.w  #0x1, LinkedArenaCombatPhaseController_PhaseClock(a5)
    cmpi.w  #ArenaPhase_ClockWrap, LinkedArenaCombatPhaseController_PhaseClock(a5)
    bmi.opt  LinkedArenaCombatPhaseController_HandleDefeatAndBoundary
    clr.w  LinkedArenaCombatPhaseController_PhaseClock(a5)
LinkedArenaCombatPhaseController_HandleDefeatAndBoundary:
    btst  #ArenaPhase_StatusDefeat, ArenaPhase_StatusFlags(a5)
    bne.opt  LinkedArenaCombatPhaseController_ClampHorizontalPosition
    tst.w  recVitality(a5)
    bpl.opt  LinkedArenaCombatPhaseController_ClampHorizontalPosition
    move.l  #ArenaPhase_DefeatScore, d0
    jsr  AwardScore.l
    move.w  #ArenaPhase_LaunchStoredY, LinkedArenaCombatPhaseController_CombatPhase(a5)
    move.w  #RecControl_RenderMovingTimedPacked, recRenderState(a5)
    clr.l  recMotionX(a5)
    clr.l  recMotionY(a5)
    move.l  #ArenaPhase_AnimDefeat, LinkedArenaCombatPhaseController_CurrentAnimationScript(a5)
    clr.w  ArenaPhase_AnimTimer(a5)
    move.w  #0x30, LinkedArenaCombatPhaseController_PhaseTimerOrTargetRecord(a5)
    move.w  recScreenY(a5), LinkedArenaCombatPhaseController_DefeatOriginY(a5)
    move.b  #1<<ArenaPhase_StatusDefeat|1<<ArenaPhase_StatusHit|1<<ArenaPhase_StatusUnclamp, ArenaPhase_StatusFlags(a5)
    clr.b  recCollisionMembership(a5)
    clr.w  recVitality(a5)
    bra.w  LinkedArenaCombatPhaseController_DispatchCombatPhase
LinkedArenaCombatPhaseController_ClampHorizontalPosition:
    btst  #ArenaPhase_StatusUnclamp, ArenaPhase_StatusFlags(a5)
    bne.opt  LinkedArenaCombatPhaseController_CheckCollisionResponse
    cmpi.w  #ArenaPhase_LeftBound, recScreenX(a5)
    bpl.opt  LinkedArenaCombatPhaseController_ClampRightBoundary
    move.w  #ArenaPhase_LeftClampX, recScreenX(a5)
    bra.opt  LinkedArenaCombatPhaseController_CheckCollisionResponse
LinkedArenaCombatPhaseController_ClampRightBoundary:
    cmpi.w  #ArenaPhase_RightBound, recScreenX(a5)
    bmi.opt  LinkedArenaCombatPhaseController_CheckCollisionResponse
    move.w  #ArenaPhase_RightClampX, recScreenX(a5)
LinkedArenaCombatPhaseController_CheckCollisionResponse:
    btst  #CollisionStatus_Damage2SubjectBit, recCollisionStatus(a5)
    beq.w  LinkedArenaCombatPhaseController_HandleReleasedLinkedRecord
    btst  #ArenaPhase_StatusHit, ArenaPhase_StatusFlags(a5)
    bne.w  LinkedArenaCombatPhaseController_HandleReleasedLinkedRecord
    tst.w  LinkedArenaCombatPhaseController_CollisionRecoveryTimer(a5)
    beq.opt  LinkedArenaCombatPhaseController_BeginCollisionRecovery
    bpl.w  LinkedArenaCombatPhaseController_HandleReleasedLinkedRecord
LinkedArenaCombatPhaseController_BeginCollisionRecovery:
    move.b  #1<<ArenaPhase_StatusHit, ArenaPhase_StatusFlags(a5)
    clr.w  ArenaPhase_AnimTimer(a5)
    bclr  #CollisionPolicy_ReceivedAttackTagBit, recCollisionPolicy(a5)
    bne.opt  LinkedArenaCombatPhaseController_BeginDescendingAttack
    subq.w  #0x1, LinkedArenaCombatPhaseController_CollisionRecoveryBudget(a5)
    bmi.opt  LinkedArenaCombatPhaseController_BeginDescendingAttack
    move.w  #ArenaPhase_WaitReturn, LinkedArenaCombatPhaseController_CombatPhase(a5)
    move.w  #0x3, LinkedArenaCombatPhaseController_CollisionRecoveryTimer(a5)
    move.l  #ArenaPhase_AnimDefeat, LinkedArenaCombatPhaseController_CurrentAnimationScript(a5)
    clr.l  recMotionX(a5)
    clr.l  recMotionY(a5)
    bra.w  LinkedArenaCombatPhaseController_DispatchCombatPhase
LinkedArenaCombatPhaseController_BeginDescendingAttack:
    move.b  #ArenaPhase_DescentCue, d0
    jsr  SoundCommandQueue_Enqueue.l
    move.w  #ArenaPhase_DescendImpact, LinkedArenaCombatPhaseController_CombatPhase(a5)
    bsr.w  LinkedArenaCombatPhaseController_LoadDifficultyLandingHeight
    clr.w  LinkedArenaCombatPhaseController_CollisionRecoveryTimer(a5)
    move.w  #0xc, LinkedArenaCombatPhaseController_CollisionRecoveryBudget(a5)
    move.l  #ArenaPhase_AnimDescend, LinkedArenaCombatPhaseController_CurrentAnimationScript(a5)
    move.l  #-0x28000, recMotionY(a5)
    btst  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    bne.opt  LinkedArenaCombatPhaseController_SetLeftwardDescent
    move.l  #0xc000, recMotionX(a5)
    bra.opt  LinkedArenaCombatPhaseController_DispatchCombatPhase
LinkedArenaCombatPhaseController_SetLeftwardDescent:
    move.l  #-0xc000, recMotionX(a5)
    bra.opt  LinkedArenaCombatPhaseController_DispatchCombatPhase
LinkedArenaCombatPhaseController_HandleReleasedLinkedRecord:
    bclr  #CollisionPolicy_HeldBit, recCollisionPolicy(a5)
    beq.opt  LinkedArenaCombatPhaseController_DispatchCombatPhase
    move.w  recCollisionLink42(a5), d0
    cmpi.w  #Player1Record, d0
    beq.opt  LinkedArenaCombatPhaseController_BeginLinkedTransition
    cmpi.w  #Player2Record, d0
    bne.opt  LinkedArenaCombatPhaseController_DispatchCombatPhase
LinkedArenaCombatPhaseController_BeginLinkedTransition:
    move.w  #ArenaPhase_WaitCollRel, LinkedArenaCombatPhaseController_CombatPhase(a5)
    clr.w  LinkedArenaCombatPhaseController_CollisionRecoveryTimer(a5)
    move.b  #1<<ArenaPhase_StatusHit, ArenaPhase_StatusFlags(a5)
    move.l  #ArenaPhase_AnimDescend, LinkedArenaCombatPhaseController_CurrentAnimationScript(a5)
    clr.w  ArenaPhase_AnimTimer(a5)
    clr.l  recMotionX(a5)
    clr.l  recMotionY(a5)
    clr.b  recCollisionMembership(a5)
    move.w  #0x10, LinkedArenaCombatPhaseController_PhaseTimerOrTargetRecord(a5)
LinkedArenaCombatPhaseController_DispatchCombatPhase:
    movea.w  LinkedArenaCombatPhaseController_CombatPhase(a5), a0
    movea.l  LinkedArenaCombatPhaseController_CombatPhaseDispatchTable(pc, a0.w), a0
    jmp  (a0)

/*
 * Phase graph (the stores to +$04; twelve are "next entry"):
 *   intro      $00 -> $04 wait for banner -> $08 -> $0C wait for animation -> $10
 *   $10 chooses from vitality (below $514), the phase clock ($700, $E00), both records'
 *       Y against the arena floor ($118) and the gap to the nearer player:
 *       $24 airborne impact -> $0C        $28 saved motion -> $2C descend -> $0C
 *       $30 paired records -> $34 -> $0C  $38 linked record -> $28, or $3C drive it -> $0C
 *       $40 timed record -> $0C           $44 targeted attack -> $48 track and emit -> $0C
 *       $4C ground burst -> $0C           $50 heavy attack -> $54 -> $2C ($58 bounce at high difficulty)
 *   reactions  $18 timed return -> $0C; $1C wait for release -> $20 bounce impulse -> $14
 *   defeat     $5C launch from stored height -> $60 move until the record is released
 * Every phase was entered in the shipped game from a fresh record.
 */
LinkedArenaCombatPhaseController_CombatPhaseDispatchTable:
    .4byte  LinkedArenaCombatPhaseController_Initialize /* phase $00 */
    .4byte  LinkedArenaCombatPhaseController_WaitForBanner /* phase $04 */
    .4byte  LinkedArenaCombatPhaseController_EnterTimedPhase /* phase $08 */
    .4byte  LinkedArenaCombatPhaseController_WaitForAnimation /* phase $0C */
    .4byte  LinkedArenaCombatPhaseController_SelectBehaviorPhase /* phase $10 */
    .4byte  LinkedArenaCombatPhaseController_DescendToImpact /* phase $14 */
    .4byte  LinkedArenaCombatPhaseController_WaitForTimedReturn /* phase $18 */
    .4byte  LinkedArenaCombatPhaseController_WaitForCollisionRelease /* phase $1C */
    .4byte  LinkedArenaCombatPhaseController_ApplyBounceImpulse /* phase $20 */
    .4byte  LinkedArenaCombatPhaseController_ClampAtArenaFloor /* phase $24 */
    .4byte  LinkedArenaCombatPhaseController_ChargeSavedMotion /* phase $28 */
    .4byte  LinkedArenaCombatPhaseController_DescendToFloor /* phase $2C */
    .4byte  LinkedArenaCombatPhaseController_SpawnPairedRecords /* phase $30 */
    .4byte  LinkedArenaCombatPhaseController_WaitAndAnimateBurst /* phase $34 */
    .4byte  LinkedArenaCombatPhaseController_ReleaseOrLinkRecord /* phase $38 */
    .4byte  LinkedArenaCombatPhaseController_DriveLinkedRecord /* phase $3C */
    .4byte  LinkedArenaCombatPhaseController_SpawnTimedRecord /* phase $40 */
    .4byte  LinkedArenaCombatPhaseController_PrepareTargetedAttack /* phase $44 */
    .4byte  LinkedArenaCombatPhaseController_TrackTargetAndEmit /* phase $48 */
    .4byte  LinkedArenaCombatPhaseController_EmitGroundBurst /* phase $4C */
    .4byte  LinkedArenaCombatPhaseController_StartHeavyAttack /* phase $50 */
    .4byte  LinkedArenaCombatPhaseController_DescendWithTargetedMotion /* phase $54 */
    .4byte  LinkedArenaCombatPhaseController_DescendAndBounce /* phase $58 */
    .4byte  LinkedArenaCombatPhaseController_LaunchFromStoredHeight /* phase $5C */
    .4byte  LinkedArenaCombatPhaseController_MoveUntilRetirement /* phase $60 */

LinkedArenaCombatPhaseController_Initialize:
    moveq  #0, d0
    addq.w  #0x4, LinkedArenaCombatPhaseController_CombatPhase(a5)
    move.w  #RecControl_RenderMovingTimedPacked, recRenderState(a5)
    move.w  #AuxiliarySpriteCache_HighTileBase|VDP_TileHFlip, recTileAttributes(a5)
    move.w  #AuxiliarySpriteCache_HighVram, recCachedTileDestination(a5)
    move.b  #0x10, recRenderPriorityBucket(a5)
    move.w  SceneFrameCounter.w, d1
    andi.w  #0x3ff, d1
    move.w  d1, LinkedArenaCombatPhaseController_PhaseClock(a5)
    move.l  #SharedWordTimedSpriteMapping_Final, LinkedArenaCombatPhaseController_CurrentAnimationScript(a5)
    clr.w  ArenaPhase_AnimTimer(a5)
    move.b  #(1<<CollisionList2Bit), recCollisionMembership(a5)
    move.b  #CollisionPolicy_AttackTagMask, recCollisionPolicy(a5)
    move.l  #RecBounds(-18, 12, -16, 16), recPrimaryBoundsLocalTop(a5)
    move.w  #0x220, recScreenX(a5)
    move.w  #0x118, recScreenY(a5)
    move.w  d0, LinkedArenaCombatPhaseController_CollisionRecoveryTimer(a5)
    move.w  d0, LinkedArenaCombatPhaseController_DifficultyLandingHeight(a5)
    move.b  #1<<ArenaPhase_StatusDefeat|1<<ArenaPhase_StatusHit|1<<ArenaPhase_StatusUnclamp, ArenaPhase_StatusFlags(a5)
    move.w  #0x9, LinkedArenaCombatPhaseController_CollisionRecoveryBudget(a5)
LinkedArenaCombatPhaseController_ReturnFromPhase:
    rts

LinkedArenaCombatPhaseController_WaitForBanner:
    tst.w  BannerMode.w
    bne.opt  LinkedArenaCombatPhaseController_ReturnFromPhase
    addq.w  #0x4, LinkedArenaCombatPhaseController_CombatPhase(a5)
    move.l  #-0x10000, recMotionX(a5)
    move.b  #Sound_FadeOut, d0
    jmp  SoundCommandQueue_Enqueue.l

LinkedArenaCombatPhaseController_EnterTimedPhase:
    cmpi.w  #0x168, recScreenX(a5)
    bpl.opt  LinkedArenaCombatPhaseController_ReturnFromPhase
    addq.w  #0x4, LinkedArenaCombatPhaseController_CombatPhase(a5)
    clr.l  recMotionX(a5)
    move.w  #0x80, LinkedArenaCombatPhaseController_PhaseTimerOrTargetRecord(a5)
    move.l  #SharedWordTimedSpriteMapping_Idle, LinkedArenaCombatPhaseController_CurrentAnimationScript(a5)
    clr.w  ArenaPhase_AnimTimer(a5)
    move.w  #0x157e, recVitality(a5)
    move.w  #BannerMode_BossBarBegin, BannerMode.w
    move.w  a5, BannerBossRecord.w
    move.b  #0x84, d0
    jmp  SoundCommandQueue_Enqueue.l

LinkedArenaCombatPhaseController_WaitForAnimation:
    subq.w  #0x1, LinkedArenaCombatPhaseController_PhaseTimerOrTargetRecord(a5)
    bpl.opt  LinkedArenaCombatPhaseController_ReturnFromPhase
LinkedArenaCombatPhaseController_CompleteAnimation:
    move.b  #ArenaPhase_StatusNone, ArenaPhase_StatusFlags(a5)
    move.b  #(1<<CollisionList2Bit|1<<CollisionList6Bit), recCollisionMembership(a5)
    move.l  #RecBounds(-18, 12, -16, 16), recPrimaryBoundsLocalTop(a5)
    addq.w  #0x4, LinkedArenaCombatPhaseController_CombatPhase(a5)
    move.l  #SharedWordTimedSpriteMapping_Final, LinkedArenaCombatPhaseController_CurrentAnimationScript(a5)
    clr.w  ArenaPhase_AnimTimer(a5)
    rts

LinkedArenaCombatPhaseController_SelectBehaviorPhase:
    bsr.w  LinkedArenaCombatPhaseController_SettleAgainstArenaAtYOffset24
    jsr  DeltaToNearerPlayer.l
    tst.w  d1
    bpl.opt  LinkedArenaCombatPhaseController_SetFacingTowardTargetRight
    bset  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    move.l  #-0x10000, recMotionX(a5)
    bra.opt  LinkedArenaCombatPhaseController_EvaluatePhaseSelection
LinkedArenaCombatPhaseController_SetFacingTowardTargetRight:
    bclr  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    move.l  #0x10000, recMotionX(a5)
LinkedArenaCombatPhaseController_EvaluatePhaseSelection:
    movea.l  #LinkedArenaCombatPhaseController_PhaseSelectionThresholdsByDifficulty, a1
    move.w  DifficultySetting.w, d7
    move.w  (a1, d7.w), d7
    cmpi.w  #ArenaPhase_LowVitThresh, recVitality(a5)
    bmi.w  LinkedArenaCombatPhaseController_SelectLowVitalityPhase
    cmpi.w  #ArenaPhase_LowVitClock, LinkedArenaCombatPhaseController_PhaseClock(a5)
    bpl.w  LinkedArenaCombatPhaseController_SelectLowVitalityPhase
    cmpi.w  #ArenaPhase_LateAirClock, LinkedArenaCombatPhaseController_PhaseClock(a5)
    bpl.w  LinkedArenaCombatPhaseController_SelectLateAirbornePhase
    cmpi.w  #ArenaPhase_FloorY, recScreenY(a5)
    bpl.opt  LinkedArenaCombatPhaseController_SelectGroundedPhaseByFrame
    cmpi.w  #ArenaPhase_FloorY, recScreenY(a0)
    bmi.opt  LinkedArenaCombatPhaseController_CheckCloseTargetVerticalSeparation
    btst  #0x1, RandomState_Byte1.w
    beq.opt  LinkedArenaCombatPhaseController_SelectAirborneImpactByHorizontalRange
    cmpi.w  #0x48, d0
    bmi.w  LinkedArenaCombatPhaseController_EnterAirborneImpactPhase
    move.w  SceneFrameCounter.w, d1
    andi.w  #0x7f, d1
    beq.w  LinkedArenaCombatPhaseController_EnterAirborneImpactPhase
    bra.w  LinkedArenaCombatPhaseController_EnterTimedSpawnPhase
LinkedArenaCombatPhaseController_SelectAirborneImpactByHorizontalRange:
    cmpi.w  #0x58, d0
    bpl.w  LinkedArenaCombatPhaseController_ReturnAfterTargetDecision
    bra.w  LinkedArenaCombatPhaseController_EnterAirborneImpactPhase
LinkedArenaCombatPhaseController_SelectGroundedPhaseByFrame:
    move.w  SceneFrameCounter.w, d1
    andi.w  #0x3ff, d1
    beq.w  LinkedArenaCombatPhaseController_EnterGroundBurstPhase
    cmpi.w  #0xf8, recScreenY(a0)
    bpl.opt  LinkedArenaCombatPhaseController_SelectTimedSpawnByFrame
    cmpi.w  #0x20, d0
    bpl.w  LinkedArenaCombatPhaseController_ReturnAfterTargetDecision
    btst  #0x0, RandomState_Byte1.w
    beq.w  LinkedArenaCombatPhaseController_EnterSavedMotionPhase
    bra.w  LinkedArenaCombatPhaseController_EnterBurstPhase
LinkedArenaCombatPhaseController_SelectTimedSpawnByFrame:
    move.w  SceneFrameCounter.w, d1
    andi.w  #0xff, d1
    beq.w  LinkedArenaCombatPhaseController_EnterTimedSpawnPhase
    bra.opt  LinkedArenaCombatPhaseController_CheckLinkedPhaseRange
LinkedArenaCombatPhaseController_CheckCloseTargetVerticalSeparation:
    cmpi.w  #0x20, d0
    bpl.opt  LinkedArenaCombatPhaseController_SelectTargetedAttackByThreshold
    tst.w  d5
    bmi.opt  LinkedArenaCombatPhaseController_CheckLinkedPhaseRange
    cmpi.w  #0x20, d5
    bpl.w  LinkedArenaCombatPhaseController_EnterAirborneImpactPhase
LinkedArenaCombatPhaseController_CheckLinkedPhaseRange:
    cmpi.w  #0x1f, d0
    bmi.w  LinkedArenaCombatPhaseController_EnterLinkedRecordPhase
LinkedArenaCombatPhaseController_SelectTargetedAttackByThreshold:
    cmp.w  d7, d0
    bpl.w  LinkedArenaCombatPhaseController_EnterTargetedAttackPhase
    rts
LinkedArenaCombatPhaseController_SelectLateAirbornePhase:
    cmpi.w  #ArenaPhase_FloorY, recScreenY(a5)
    bpl.opt  LinkedArenaCombatPhaseController_SelectLateGroundedPhase
    cmpi.w  #ArenaPhase_FloorY, recScreenY(a0)
    bpl.w  LinkedArenaCombatPhaseController_EnterTimedSpawnPhase
    cmpi.w  #0x1f, d0
    bmi.w  LinkedArenaCombatPhaseController_EnterLinkedRecordPhase
    move.w  RandomState.w, d1
    andi.w  #0x3, d1
    beq.w  LinkedArenaCombatPhaseController_EnterTimedSpawnPhase
    bra.w  LinkedArenaCombatPhaseController_EnterAirborneImpactPhase
LinkedArenaCombatPhaseController_SelectLateGroundedPhase:
    cmpi.w  #0xf8, recScreenY(a0)
    bmi.opt  LinkedArenaCombatPhaseController_SelectBurstForCloseTarget
    cmpi.w  #0x1f, d0
    bmi.w  LinkedArenaCombatPhaseController_EnterBurstPhase
    cmpi.w  #0x104, recScreenX(a5)
    bmi.opt  LinkedArenaCombatPhaseController_SetRightwardDrift
    cmpi.w  #0x170, recScreenX(a5)
    bpl.opt  LinkedArenaCombatPhaseController_SetLeftwardDrift
    bra.w  LinkedArenaCombatPhaseController_EnterSavedMotionPhase
LinkedArenaCombatPhaseController_SelectBurstForCloseTarget:
    cmpi.w  #0x20, d0
    bmi.w  LinkedArenaCombatPhaseController_EnterBurstPhase
    rts
LinkedArenaCombatPhaseController_SetRightwardDrift:
    bclr  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    move.l  #0x15000, recMotionX(a5)
    rts
LinkedArenaCombatPhaseController_SetLeftwardDrift:
    bset  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    move.l  #-0x15000, recMotionX(a5)
    rts
LinkedArenaCombatPhaseController_SelectLowVitalityPhase:
    cmpi.w  #ArenaPhase_FloorY, recScreenY(a5)
    bpl.opt  LinkedArenaCombatPhaseController_SelectLowVitalityGroundedPhase
    cmpi.w  #ArenaPhase_FloorY, recScreenY(a0)
    bmi.opt  LinkedArenaCombatPhaseController_SelectLowVitalityAirbornePhase
    cmpi.w  #0x32, d0
    bpl.w  LinkedArenaCombatPhaseController_EnterTargetedAttackPhase
    cmpi.w  #0x30, d0
    bmi.w  LinkedArenaCombatPhaseController_EnterAirborneImpactPhase
    rts
LinkedArenaCombatPhaseController_SelectLowVitalityGroundedPhase:
    cmpi.w  #0xf8, recScreenY(a0)
    bmi.w  LinkedArenaCombatPhaseController_EnterHeavyAttackPhase
    cmpi.w  #0x20, d0
    bmi.w  LinkedArenaCombatPhaseController_EnterBurstPhase
    cmpi.w  #0x40, d0
    bpl.w  LinkedArenaCombatPhaseController_EnterTargetedAttackPhase
    cmpi.w  #0x20, d0
    bpl.w  LinkedArenaCombatPhaseController_EnterSavedMotionPhase
    rts
LinkedArenaCombatPhaseController_SelectLowVitalityAirbornePhase:
    tst.w  d5
    bmi.opt  LinkedArenaCombatPhaseController_SelectLowVitalityClosePhase
    cmpi.w  #0x20, d5
    bpl.w  LinkedArenaCombatPhaseController_EnterAirborneImpactPhase
LinkedArenaCombatPhaseController_SelectLowVitalityClosePhase:
    cmpi.w  #0x30, d0
    bmi.w  LinkedArenaCombatPhaseController_EnterGroundBurstPhase
    subi.w  #0x30, d7
    cmp.w  d7, d0
    bpl.w  LinkedArenaCombatPhaseController_EnterTargetedAttackPhase
    rts

LinkedArenaCombatPhaseController_PhaseSelectionThresholdsByDifficulty:
    .2byte  0x90, 0x80, 0x70, 0x68

LinkedArenaCombatPhaseController_DescendToImpact:
    addi.l  #0x4000, recMotionY(a5)
    bmi.w  LinkedArenaCombatPhaseController_ReturnFromPhase
    bsr.w  LinkedArenaCombatPhaseController_SettleAgainstArenaAtYOffset24
    beq.w  LinkedArenaCombatPhaseController_ReturnFromPhase
    move.w  #0x4, ScreenShakeXCountdown.w
    clr.l  recMotionX(a5)
    clr.l  recMotionY(a5)
    move.l  #ArenaPhase_AnimImpact, LinkedArenaCombatPhaseController_CurrentAnimationScript(a5)
    bra.w  LinkedArenaCombatPhaseController_EnterTimedAnimation

LinkedArenaCombatPhaseController_WaitForTimedReturn:
    subq.w  #0x1, LinkedArenaCombatPhaseController_CollisionRecoveryTimer(a5)
    bpl.w  LinkedArenaCombatPhaseController_ReturnFromPhase
    move.w  #ArenaPhase_WaitAnim, LinkedArenaCombatPhaseController_CombatPhase(a5)
    bra.w  LinkedArenaCombatPhaseController_CompleteAnimation

LinkedArenaCombatPhaseController_WaitForCollisionRelease:
    bclr  #CollisionPolicy_HeldBit, recCollisionPolicy(a5)
    bne.w  LinkedArenaCombatPhaseController_ReturnFromPhase
    addq.w  #0x4, LinkedArenaCombatPhaseController_CombatPhase(a5)
    rts

LinkedArenaCombatPhaseController_ApplyBounceImpulse:
    btst  #0x7, recMotionX(a5)
    beq.opt  LinkedArenaCombatPhaseController_SetBounceOrientationWhenMotionBitClear
    bclr  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    bra.opt  LinkedArenaCombatPhaseController_ApplyBounceGravityAfterOrientation
LinkedArenaCombatPhaseController_SetBounceOrientationWhenMotionBitClear:
    bset  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
LinkedArenaCombatPhaseController_ApplyBounceGravityAfterOrientation:
    addi.l  #0x4000, recMotionY(a5)
    bmi.w  LinkedArenaCombatPhaseController_ReturnFromPhase
    bsr.w  LinkedArenaCombatPhaseController_SettleAgainstArenaAtYOffset24
    beq.w  LinkedArenaCombatPhaseController_ReturnFromPhase
    bsr.w  LinkedArenaCombatPhaseController_LoadDifficultyLandingHeight
    move.w  #0x14, LinkedArenaCombatPhaseController_CollisionRecoveryBudget(a5)
    move.w  #ArenaPhase_DescendImpact, LinkedArenaCombatPhaseController_CombatPhase(a5)
    subi.w  #0x1a4, recVitality(a5)
    move.l  #ArenaPhase_AnimDefeat, LinkedArenaCombatPhaseController_CurrentAnimationScript(a5)
    clr.w  ArenaPhase_AnimTimer(a5)
    move.l  recMotionX(a5), d0
    asr.l  #0x2, d0
    move.l  d0, recMotionX(a5)
    move.l  #-0x28000, recMotionY(a5)
    move.w  #0x8, ScreenShakeXCountdown.w
    move.b  #ArenaPhase_DescentCue, d0
    jmp  SoundCommandQueue_Enqueue.l

LinkedArenaCombatPhaseController_ClampAtArenaFloor:
    addi.l  #0x4000, recMotionY(a5)
    bmi.w  LinkedArenaCombatPhaseController_ReturnFromPhase
    cmpi.w  #ArenaPhase_FloorY, recScreenY(a5)
    bmi.w  LinkedArenaCombatPhaseController_ReturnFromPhase
    move.w  #0x118, recScreenY(a5)
    move.w  #0xc, ScreenShakeXCountdown.w
LinkedArenaCombatPhaseController_CompleteFloorLanding:
    move.w  #ArenaPhase_WaitAnim, LinkedArenaCombatPhaseController_CombatPhase(a5)
    move.b  #(1<<CollisionList2Bit|1<<CollisionList6Bit), recCollisionMembership(a5)
    move.w  #0x10, LinkedArenaCombatPhaseController_PhaseTimerOrTargetRecord(a5)
    move.l  #ArenaPhase_AnimImpact, LinkedArenaCombatPhaseController_CurrentAnimationScript(a5)
    clr.w  ArenaPhase_AnimTimer(a5)
    clr.l  recMotionX(a5)
    clr.l  recMotionY(a5)
    bra.w  LinkedArenaCombatPhaseController_SpawnDirectionalScriptedAppearanceEffects

LinkedArenaCombatPhaseController_ChargeSavedMotion:
    subq.w  #0x1, LinkedArenaCombatPhaseController_PhaseTimerOrTargetRecord(a5)
    bpl.w  LinkedArenaCombatPhaseController_ReturnFromPhase
    addq.w  #0x4, LinkedArenaCombatPhaseController_CombatPhase(a5)
    move.l  LinkedArenaCombatPhaseController_SavedHorizontalVelocity(a5), recMotionX(a5)
    move.l  #-0x68000, recMotionY(a5)
    move.l  #ArenaPhase_AnimCharge, LinkedArenaCombatPhaseController_CurrentAnimationScript(a5)
    clr.w  ArenaPhase_AnimTimer(a5)
    rts

LinkedArenaCombatPhaseController_DescendToFloor:
    addi.l  #0x4000, recMotionY(a5)
    bmi.w  LinkedArenaCombatPhaseController_ReturnFromPhase
    bsr.w  LinkedArenaCombatPhaseController_SettleAgainstArenaAtYOffset24
    beq.w  LinkedArenaCombatPhaseController_ReturnFromPhase
    move.w  #0x6, ScreenShakeXCountdown.w
    bra.opt  LinkedArenaCombatPhaseController_CompleteFloorLanding

LinkedArenaCombatPhaseController_SpawnPairedRecords:
    move.w  #0x2, ScreenShakeXCountdown.w
    subq.w  #0x1, LinkedArenaCombatPhaseController_PhaseTimerOrTargetRecord(a5)
    bpl.w  LinkedArenaCombatPhaseController_ReturnFromPhase
    addq.w  #0x4, LinkedArenaCombatPhaseController_CombatPhase(a5)
    move.l  #ArenaPhase_AnimAttack, LinkedArenaCombatPhaseController_CurrentAnimationScript(a5)
    clr.w  ArenaPhase_AnimTimer(a5)
    move.w  #0x40, LinkedArenaCombatPhaseController_PhaseTimerOrTargetRecord(a5)
    move.w  #0x6380, d1
    clr.w  d2
    bsr.opt  LinkedArenaCombatPhaseController_SpawnTimedRadialSpawnArcEmitterChild
    move.w  #0x380, d1
    move.w  #0x100, d2
LinkedArenaCombatPhaseController_SpawnTimedRadialSpawnArcEmitterChild:
    jsr  FindFreeRecord_D400.l
    bne.opt  LinkedArenaCombatPhaseController_ReturnAfterTimedRadialSpawnArcEmitterSpawn
    move.w  #ObjectSelector_TimedRadialSpawnArcEmitter, recType(a0)
    move.w  d1, recTileAttributes(a0)
    move.w  d2, TimedRadialSpawnController_ArcEmitter_PolarAngle(a0)
    move.w  recScreenX(a5), recScreenX(a0)
    move.w  recScreenY(a5), recScreenY(a0)
    addi.w  #0xc, recScreenY(a0)
LinkedArenaCombatPhaseController_ReturnAfterTimedRadialSpawnArcEmitterSpawn:
    rts

LinkedArenaCombatPhaseController_WaitAndAnimateBurst:
    subq.w  #0x1, LinkedArenaCombatPhaseController_PhaseTimerOrTargetRecord(a5)
    bpl.opt  LinkedArenaCombatPhaseController_BurstSetOrientationFromFrameClear
    bsr.w  LinkedArenaCombatPhaseController_EnterTimedAnimation
    move.l  #ArenaPhase_AnimInit, LinkedArenaCombatPhaseController_CurrentAnimationScript(a5)
    move.b  #ArenaPhase_StatusNone, ArenaPhase_StatusFlags(a5)
    rts
LinkedArenaCombatPhaseController_BurstSetOrientationFromFrameClear:
    btst  #SceneFrame_4FrameToggleBit, SceneFrameCounter_LowByte.w
    bne.opt  LinkedArenaCombatPhaseController_BurstSetOrientationFromFrameSet
    bclr  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    rts
LinkedArenaCombatPhaseController_BurstSetOrientationFromFrameSet:
    bset  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    rts

LinkedArenaCombatPhaseController_ReleaseOrLinkRecord:
    btst  #CollisionStatus_MutualTargetBit, recCollisionStatus(a5)
    beq.opt  LinkedArenaCombatPhaseController_ReleaseChildAndChooseFallback
    move.w  recCollisionLink40(a5), d0
    bne.opt  LinkedArenaCombatPhaseController_BeginLinkedChildDrive
LinkedArenaCombatPhaseController_ReleaseChildAndChooseFallback:
    move.b  #(1<<CollisionList2Bit|1<<CollisionList6Bit), recCollisionMembership(a5)
    move.b  #ArenaPhase_StatusNone, ArenaPhase_StatusFlags(a5)
    move.w  #RecControl_RenderMovingTimedPacked, recRenderState(a5)
    cmpi.w  #RunningRank_Level3, RunningRank.w
    bmi.w  LinkedArenaCombatPhaseController_EnterSavedMotionPhase
    bra.w  LinkedArenaCombatPhaseController_EnterGroundBurstPhase
LinkedArenaCombatPhaseController_BeginLinkedChildDrive:
    addq.w  #0x4, LinkedArenaCombatPhaseController_CombatPhase(a5)
    clr.b  recCollisionMembership(a5)
    movea.w  d0, a0
    bset  #CollisionPolicy_HeldBit, recCollisionPolicy(a0)
    move.w  recScreenX(a5), recScreenX(a0)
    move.w  recScreenY(a5), recScreenY(a0)
    moveq  #0, d0
    move.w  d0, LinkedArenaCombatPhaseController_PhaseTimerOrTargetRecord(a5)
    move.l  d0, recMotionX(a5)
    move.l  d0, recMotionY(a5)
    move.b  #0xdf, d0
    jsr  SoundCommandQueue_Enqueue.l
    bclr  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    rts

LinkedArenaCombatPhaseController_DriveLinkedRecord:
    movea.w  recCollisionLink40(a5),a0
    bset  #CollisionPolicy_HeldBit,recCollisionPolicy(a0)
    clr.l  recMotionX(a0)
    clr.l  recMotionY(a0)
    move.w  #RecControl_RenderMovingPacked,recRenderState(a5)
    addq.w  #0x1,LinkedArenaCombatPhaseController_PhaseTimerOrTargetRecord(a5)
    move.w  LinkedArenaCombatPhaseController_PhaseTimerOrTargetRecord(a5),d7
    cmpi.w  #0x68,d7
    bpl.opt  LinkedArenaCombatPhaseController_ReleaseLinkedChildAfterDrive
    bset  #VDP_TileHFlipHighByteBit,recTileAttributes(a5)
    bclr  #VDP_TileHFlipHighByteBit,recTileAttributes(a0)
    btst  #0x5,d7
    bne.opt  LinkedArenaCombatPhaseController_UpdateLinkedOrientation
    bclr  #VDP_TileHFlipHighByteBit,recTileAttributes(a5)
    bset  #VDP_TileHFlipHighByteBit,recTileAttributes(a0)
LinkedArenaCombatPhaseController_UpdateLinkedOrientation:
    andi.w  #0x1f,d7
    bne.opt  LinkedArenaCombatPhaseController_UpdateLinkedChildPose
    move.w  #0xc,ScreenShakeXCountdown.w
    bsr.w  LinkedArenaCombatPhaseController_SpawnMirroredScriptedAppearanceEffects
LinkedArenaCombatPhaseController_UpdateLinkedChildPose:
    movea.l  #LinkedArenaCombatPhaseController_LinkedChildPoseRows,a1
    andi.w  #0x18,d7
    move.l  (a1,d7.w),LinkedArenaCombatPhaseController_CurrentAnimationScript(a5)
    addq.w  #0x4,d7
    move.w  (a1,d7.w),d1
    btst  #VDP_TileHFlipHighByteBit,recTileAttributes(a5)
    bne.opt  LinkedArenaCombatPhaseController_ApplyLinkedChildHorizontalOffset
    neg.w  d1
LinkedArenaCombatPhaseController_ApplyLinkedChildHorizontalOffset:
    add.w  recScreenX(a5),d1
    move.w  d1,recScreenX(a0)
    addq.w  #0x2,d7
    move.w  recScreenY(a5),d1
    add.w  (a1,d7.w),d1
    move.w  d1,recScreenY(a0)
    rts
LinkedArenaCombatPhaseController_ReleaseLinkedChildAfterDrive:
    move.w  #ArenaPhase_WaitAnim, LinkedArenaCombatPhaseController_CombatPhase(a5)
    clr.w  recCollisionLink40(a5)
    move.b  #(1<<CollisionList2Bit|1<<CollisionList6Bit),recCollisionMembership(a5)
    move.b  #ArenaPhase_StatusNone, ArenaPhase_StatusFlags(a5)
    move.w  #RecControl_RenderMovingTimedPacked,recRenderState(a5)
    move.w  recScreenX(a5),recScreenX(a0)
    move.w  recScreenY(a5),recScreenY(a0)
    subi.w  #0x10,recScreenY(a0)
    bset  #CollisionPolicy_ReceivedAttackTagBit,recCollisionPolicy(a0)
    bclr  #CollisionPolicy_HeldBit,recCollisionPolicy(a0)
    move.l  #ArenaPhase_AnimLinkRel,LinkedArenaCombatPhaseController_CurrentAnimationScript(a5)
    clr.w  ArenaPhase_AnimTimer(a5)
    move.w  #0x30,LinkedArenaCombatPhaseController_PhaseTimerOrTargetRecord(a5)
    move.l  #-0x48000,recMotionY(a0)
    cmpi.w  #0x120,recScreenX(a5)
    bmi.opt  LinkedArenaCombatPhaseController_LaunchLinkedChildPositiveX
    bset  #VDP_TileHFlipHighByteBit,recTileAttributes(a5)
    move.l  #-0x48000,recMotionX(a0)
    rts
LinkedArenaCombatPhaseController_LaunchLinkedChildPositiveX:
    bclr  #VDP_TileHFlipHighByteBit,recTileAttributes(a5)
    move.l  #0x48000,recMotionX(a0)
    rts
LinkedArenaCombatPhaseController_LinkedChildPoseRows:
    .4byte  ArenaPhase_PoseFrame0
    .2byte  0xFFE8,0xFFE8
    .4byte  ArenaPhase_PoseFrame1
    .2byte  0x0000,0xFFD8
    .4byte  ArenaPhase_PoseFrame2
    .2byte  0x0018,0xFFF0
    .4byte  ArenaPhase_PoseFrame3
    .2byte  0x0028,0x0010

LinkedArenaCombatPhaseController_SpawnTimedRecord:
    subq.w  #0x1,LinkedArenaCombatPhaseController_PhaseTimerOrTargetRecord(a5)
    bpl.w  LinkedArenaCombatPhaseController_ReturnFromPhase
    move.w  #ArenaPhase_WaitAnim, LinkedArenaCombatPhaseController_CombatPhase(a5)
    move.w  #0x40,LinkedArenaCombatPhaseController_PhaseTimerOrTargetRecord(a5)
    move.b  #ArenaPhase_StatusNone, ArenaPhase_StatusFlags(a5)
    jsr  FindFreeRecord_D400.l
    bne.opt  LinkedArenaCombatPhaseController_ReturnAfterPolarEmitterSpawn
    move.w  #ObjectSelector_PolarEmitter,recType(a0)
    move.w  recScreenX(a5),recScreenX(a0)
    move.w  recScreenY(a5),recScreenY(a0)
    addi.w  #0x10,recScreenX(a0)
    btst  #VDP_TileHFlipHighByteBit,recTileAttributes(a5)
    beq.opt  LinkedArenaCombatPhaseController_ReturnAfterPolarEmitterSpawn
    move.w  #0x100,PolarEmitter_PolarAngle(a0)
    subi.w  #0x20,recScreenX(a0)
LinkedArenaCombatPhaseController_ReturnAfterPolarEmitterSpawn:
    rts
LinkedArenaCombatPhaseController_PrepareTargetedAttack:
    subq.w  #0x1,LinkedArenaCombatPhaseController_PhaseTimerOrTargetRecord(a5)
    bpl.w  LinkedArenaCombatPhaseController_ReturnFromPhase
    move.b  #0xb9,d0
    jsr  SoundCommandQueue_Enqueue.l
    addq.w  #0x4,LinkedArenaCombatPhaseController_CombatPhase(a5)
    move.l  #ArenaPhase_AnimAttack,LinkedArenaCombatPhaseController_CurrentAnimationScript(a5)
    clr.w  ArenaPhase_AnimTimer(a5)
    move.w  #ArenaPhase_SceneDeltaOn, ArenaPhase_SceneMode.w
    clr.l  ArenaPhase_SceneDeltaY.w
    move.w  #0x7,recDamage(a5)
    move.b  #(1<<CollisionList2Bit|1<<CollisionList3Bit),recCollisionMembership(a5)
    move.l  #RecBounds(-16, 16, -16, 16),recSecondaryBoundsLocalTop(a5)
    jsr  PickTargetPlayerByFrameBit.l
    move.w  a0,LinkedArenaCombatPhaseController_PhaseTimerOrTargetRecord(a5)
    bclr  #VDP_TileHFlipHighByteBit,recTileAttributes(a5)
    move.w  DifficultySetting.w,d0
    asl.w  #0x1,d0
    move.l  .LLinkedArenaCombatPhaseController_TargetedAttackSpeedByDifficulty(pc,d0.w),recMotionX(a5)
    move.w  recScreenX(a0),d0
    sub.w  recScreenX(a5),d0
    bpl.opt  LinkedArenaCombatPhaseController_ReturnAfterTargetDecision
    bset  #VDP_TileHFlipHighByteBit,recTileAttributes(a5)
    neg.l  recMotionX(a5)
LinkedArenaCombatPhaseController_ReturnAfterTargetDecision:
    rts
.LLinkedArenaCombatPhaseController_TargetedAttackSpeedByDifficulty:
    .4byte  0x0004C000,0x00052200,0x00066000,0x0006A000

LinkedArenaCombatPhaseController_TrackTargetAndEmit:
    move.w  #0x1, ScreenShakeXCountdown.w
    bsr.w  LinkedArenaCombatPhaseController_SettleAgainstArenaAtYOffset24
    jsr  SpawnSceneMotionFlickerRecordEveryOtherFrame.l
    movea.w  LinkedArenaCombatPhaseController_PhaseTimerOrTargetRecord(a5), a0
    move.w  recScreenX(a0), d0
    btst  #0x7, recMotionX(a5)
    bne.opt  LinkedArenaCombatPhaseController_TrackTargetWithNegativeFacing
    move.l  #-0x40000, ArenaPhase_SceneDeltaX.w
    cmpi.w  #ArenaPhase_RightBound, recScreenX(a5)
    bpl.opt  LinkedArenaCombatPhaseController_CompleteTargetedAttack
    sub.w  recScreenX(a5), d0
    bmi.opt  LinkedArenaCombatPhaseController_CompleteTargetedAttack
    bra.w  LinkedArenaCombatPhaseController_SpawnScriptedAppearanceEffectNegativeMotion
LinkedArenaCombatPhaseController_TrackTargetWithNegativeFacing:
    move.l  #0x40000, ArenaPhase_SceneDeltaX.w
    cmpi.w  #ArenaPhase_LeftBound, recScreenX(a5)
    bmi.opt  LinkedArenaCombatPhaseController_CompleteTargetedAttack
    sub.w  recScreenX(a5), d0
    bpl.opt  LinkedArenaCombatPhaseController_CompleteTargetedAttack
    bra.w  LinkedArenaCombatPhaseController_SpawnScriptedAppearanceEffectPositiveMotion
LinkedArenaCombatPhaseController_CompleteTargetedAttack:
    move.w  #0xa, ScreenShakeXCountdown.w
    move.b  #ArenaPhase_StatusNone, ArenaPhase_StatusFlags(a5)
    move.l  #ArenaPhase_AnimInit, LinkedArenaCombatPhaseController_CurrentAnimationScript(a5)
    move.b  #(1<<CollisionList2Bit|1<<CollisionList6Bit), recCollisionMembership(a5)
    clr.w  ArenaPhase_SceneMode.w
    clr.l  recMotionX(a5)
    bra.w  LinkedArenaCombatPhaseController_EnterTimedAnimation

LinkedArenaCombatPhaseController_StartHeavyAttack:
    move.w  SceneFrameCounter.w, d0
    andi.w  #0x7, d0
    bne.opt  LinkedArenaCombatPhaseController_HeavyAttackContinue
    bsr.w  LinkedArenaCombatPhaseController_SpawnDirectionalScriptedAppearanceEffects
LinkedArenaCombatPhaseController_HeavyAttackContinue:
    btst  #SceneFrame_8FrameToggleBit, SceneFrameCounter_LowByte.w
    bne.opt  LinkedArenaCombatPhaseController_HeavyAttackSetOrientationFromFrameSet
    bclr  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    bra.opt  LinkedArenaCombatPhaseController_AdvanceHeavyAttackTimer
LinkedArenaCombatPhaseController_HeavyAttackSetOrientationFromFrameSet:
    bset  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
LinkedArenaCombatPhaseController_AdvanceHeavyAttackTimer:
    move.w  #0x2, ScreenShakeXCountdown.w
    subq.w  #0x1, LinkedArenaCombatPhaseController_PhaseTimerOrTargetRecord(a5)
    bpl.w  LinkedArenaCombatPhaseController_ReturnFromPhase
    move.b  #0xca, d0
    jsr  SoundCommandQueue_Enqueue.l
    addq.w  #0x4, LinkedArenaCombatPhaseController_CombatPhase(a5)
    move.l  #ArenaPhase_AnimAttack, LinkedArenaCombatPhaseController_CurrentAnimationScript(a5)
    clr.w  ArenaPhase_AnimTimer(a5)
    move.w  #ArenaPhase_SceneDeltaOn, ArenaPhase_SceneMode.w
    clr.l  ArenaPhase_SceneDeltaX.w
    move.l  #0x38000, ArenaPhase_SceneDeltaY.w
    move.w  #0x9, recDamage(a5)
    move.b  #(1<<CollisionList2Bit|1<<CollisionList3Bit), recCollisionMembership(a5)
    move.l  #RecBounds(-8, 16, -16, 16), recSecondaryBoundsLocalTop(a5)
    move.l  #-0x70000, recMotionY(a5)
    rts

LinkedArenaCombatPhaseController_DescendWithTargetedMotion:
    jsr  SpawnSceneMotionFlickerRecordEveryOtherFrame.l
    addi.l  #0x4000, recMotionY(a5)
    bmi.w  LinkedArenaCombatPhaseController_ReturnAfterTargetDecision
    cmpi.w  #Difficulty_Hard, DifficultySetting.w
    bpl.opt  LinkedArenaCombatPhaseController_ComputeHighDifficultyTargetedDescentVector
    move.w  #ArenaPhase_DescendFloor, LinkedArenaCombatPhaseController_CombatPhase(a5)
    clr.w  ArenaPhase_SceneMode.w
    move.l  #ArenaPhase_AnimTargetDesc, LinkedArenaCombatPhaseController_CurrentAnimationScript(a5)
    clr.w  ArenaPhase_AnimTimer(a5)
    move.b  #(1<<CollisionList2Bit|1<<CollisionList6Bit), recCollisionMembership(a5)
    clr.l  recMotionY(a5)
    jsr  PickTargetPlayerByFrameBit.l
    move.w  recScreenX(a0), d0
    sub.w  recScreenX(a5), d0
    bpl.opt  LinkedArenaCombatPhaseController_SetLowDifficultyTargetedMotionPositiveX
    move.l  #-0x10000, recMotionX(a5)
    bset  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    rts
LinkedArenaCombatPhaseController_SetLowDifficultyTargetedMotionPositiveX:
    move.l  #0x10000, recMotionX(a5)
    bclr  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    rts
LinkedArenaCombatPhaseController_ComputeHighDifficultyTargetedDescentVector:
    addq.w  #0x4, LinkedArenaCombatPhaseController_CombatPhase(a5)
    addq.w  #0x2, recDamage(a5)
    clr.l  ArenaPhase_SceneDeltaY.w
    jsr  PickTargetPlayerByFrameBit.l
    move.w  recScreenX(a0), d0
    move.w  recScreenY(a0), d1
    sub.w  recScreenX(a5), d0
    sub.w  recScreenY(a5), d1
    jsr  Angle_FromDeltaXY.l
    asr.w  #0x7, d2
    andi.w  #TrigWave_OffsetMask, d2
    movea.l  #SineTable, a1
    movea.l  #CosineTable, a2
    move.w  (a1, d2.w), d3
    move.w  (a2, d2.w), d4
    ext.l  d3
    ext.l  d4
    asl.l  #0x5, d3
    asl.l  #0x5, d4
    move.l  d3, recMotionY(a5)
    move.l  d4, recMotionX(a5)
    subi.l  #0x38000, recMotionY(a5)
    tst.w  recMotionX(a5)
    bpl.opt  LinkedArenaCombatPhaseController_SetFacingFromTargetVectorPositiveX
    bset  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    rts
LinkedArenaCombatPhaseController_SetFacingFromTargetVectorPositiveX:
    bclr  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    rts

LinkedArenaCombatPhaseController_DescendAndBounce:
    jsr  SpawnSceneMotionFlickerRecordEveryOtherFrame.l
    tst.w  recMotionY(a5)
    bmi.opt  LinkedArenaCombatPhaseController_AdvanceDescentBeforeBounce
    cmpi.l  #0x70000, recMotionY(a5)
    bpl.opt  LinkedArenaCombatPhaseController_CompleteDescentLanding
LinkedArenaCombatPhaseController_AdvanceDescentBeforeBounce:
    addi.l  #0x4000, recMotionY(a5)
    bmi.w  LinkedArenaCombatPhaseController_ReturnAfterTargetDecision
LinkedArenaCombatPhaseController_CompleteDescentLanding:
    bsr.w  LinkedArenaCombatPhaseController_SettleAgainstArenaAtYOffset24
    beq.w  LinkedArenaCombatPhaseController_ReturnFromPhase
    move.w  #ArenaPhase_DescendFloor, LinkedArenaCombatPhaseController_CombatPhase(a5)
    clr.w  ArenaPhase_SceneMode.w
    move.l  #-0x28000, recMotionY(a5)
    move.l  recMotionX(a5), d0
    asr.l  #0x2, d0
    move.l  d0, recMotionX(a5)
    move.l  #ArenaPhase_AnimCharge, LinkedArenaCombatPhaseController_CurrentAnimationScript(a5)
    clr.w  ArenaPhase_AnimTimer(a5)
    move.w  #0xa, ScreenShakeXCountdown.w
    move.b  #0xce, d0
    jmp  SoundCommandQueue_Enqueue.l

LinkedArenaCombatPhaseController_EmitGroundBurst:
    bsr.w  LinkedArenaCombatPhaseController_SpawnImpactParticles
    subq.w  #0x1, LinkedArenaCombatPhaseController_PhaseTimerOrTargetRecord(a5)
    bpl.w  LinkedArenaCombatPhaseController_ReturnAfterTargetDecision
    move.w  #0x10, ScreenShakeXCountdown.w
    move.b  #0xbd, d0
    jsr  SoundCommandQueue_Enqueue.l
    move.b  #ArenaPhase_StatusNone, ArenaPhase_StatusFlags(a5)
    move.b  #(1<<CollisionList2Bit|1<<CollisionList6Bit), recCollisionMembership(a5)
    move.l  #ArenaPhase_AnimImpact, LinkedArenaCombatPhaseController_CurrentAnimationScript(a5)
    bsr.w  LinkedArenaCombatPhaseController_EnterTimedAnimation
    addq.w  #0x8, LinkedArenaCombatPhaseController_PhaseTimerOrTargetRecord(a5)
    movea.w  #ObjectPoolDE80Start, a0
    move.w  #ObjectSelector_TimedRadialSpawnController, recType(a0)
    /* Fixed DE80 handoff resets phase, but retains the first batch timer. */
    clr.w  recState(a0)
    move.w  recScreenX(a5), recScreenX(a0)
    move.w  recScreenY(a5), recScreenY(a0)
    addi.w  #0xc, recScreenY(a0)
    rts

LinkedArenaCombatPhaseController_LaunchFromStoredHeight:
    move.w  LinkedArenaCombatPhaseController_DefeatOriginY(a5), d0
    btst  #SceneFrame_2FrameToggleBit, SceneFrameCounter_LowByte.w
    bne.opt  LinkedArenaCombatPhaseController_ApplyStoredHeightFrameStep
    addq.w  #0x4, d0
LinkedArenaCombatPhaseController_ApplyStoredHeightFrameStep:
    move.w  d0, recScreenY(a5)
    subq.w  #0x1, LinkedArenaCombatPhaseController_PhaseTimerOrTargetRecord(a5)
    bpl.w  LinkedArenaCombatPhaseController_ReturnAfterTargetDecision
    addq.w  #0x4, LinkedArenaCombatPhaseController_CombatPhase(a5)
    move.w  #0x13, LinkedArenaCombatPhaseController_PhaseTimerOrTargetRecord(a5)
    move.l  #ArenaPhase_AnimDescend, LinkedArenaCombatPhaseController_CurrentAnimationScript(a5)
    clr.w  ArenaPhase_AnimTimer(a5)
    move.w  #0xfff9, recMotionY(a5)
    move.b  #0xa3, d0
    jsr  SoundCommandQueue_Enqueue.l
    cmpi.w  #0x120, recScreenX(a5)
    bpl.opt  LinkedArenaCombatPhaseController_SetStoredHeightLaunchNegativeX
    bclr  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    move.w  #0x5, recMotionX(a5)
    rts
LinkedArenaCombatPhaseController_SetStoredHeightLaunchNegativeX:
    bset  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    move.w  #0xfffb, recMotionX(a5)
    rts

LinkedArenaCombatPhaseController_MoveUntilRetirement:
    move.w  #0x8, ScreenShakeXCountdown.w
    jsr  SpawnScriptedAppearanceFallingTrailEveryFourFrames.l
    tst.w  LinkedArenaCombatPhaseController_PhaseTimerOrTargetRecord(a5)
    bmi.opt  LinkedArenaCombatPhaseController_RetireAfterMotionWindow
    cmpi.w  #0x80, recScreenY(a5)
    bpl.opt  LinkedArenaCombatPhaseController_MoveRetirementUpward
    move.w  #0x7, recMotionY(a5)
    bset  #VDP_TileVFlipHighByteBit, recTileAttributes(a5)
    subq.w  #0x1, LinkedArenaCombatPhaseController_PhaseTimerOrTargetRecord(a5)
    rts
LinkedArenaCombatPhaseController_MoveRetirementUpward:
    cmpi.w  #0x140, recScreenY(a5)
    bmi.opt  LinkedArenaCombatPhaseController_AdjustRetirementHorizontalMotion
    move.w  #0xfff9, recMotionY(a5)
    bclr  #VDP_TileVFlipHighByteBit, recTileAttributes(a5)
    subq.w  #0x1, LinkedArenaCombatPhaseController_PhaseTimerOrTargetRecord(a5)
    rts
LinkedArenaCombatPhaseController_AdjustRetirementHorizontalMotion:
    cmpi.w  #0x7c, recScreenX(a5)
    bpl.opt  LinkedArenaCombatPhaseController_MoveRetirementLeftFromRightBoundary
    move.w  #0x5, recMotionX(a5)
    bset  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    subq.w  #0x1, LinkedArenaCombatPhaseController_PhaseTimerOrTargetRecord(a5)
    rts
LinkedArenaCombatPhaseController_MoveRetirementLeftFromRightBoundary:
    cmpi.w  #0x1c4, recScreenX(a5)
    bmi.opt  LinkedArenaCombatPhaseController_HoldRetirementMotionInsideArenaCenter
    move.w  #0xfffb, recMotionX(a5)
    bclr  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    subq.w  #0x1, LinkedArenaCombatPhaseController_PhaseTimerOrTargetRecord(a5)
LinkedArenaCombatPhaseController_HoldRetirementMotionInsideArenaCenter:
    rts
LinkedArenaCombatPhaseController_RetireAfterMotionWindow:
    move.b  #0xa3, d0
    jsr  SoundCommandQueue_Enqueue.l
    move.w  #0x10, ScreenShakeXCountdown.w
    bset  #RecControl_RetireBit, recRenderState(a5)
    clr.w  d0
    clr.w  d1
    jmp  FinalStageSceneRecords_RetireExceptSelectorPair.l
LinkedArenaCombatPhaseController_SpawnImpactParticles:
    btst  #SceneFrame_ParityBit, SceneFrameCounter_LowByte.w
    bne.opt  LinkedArenaCombatPhaseController_ReturnAfterImpactParticleSpawn
    jsr  FindFreeRecord_D400.l
    bne.opt  LinkedArenaCombatPhaseController_ReturnAfterImpactParticleSpawn
    move.w  #ObjectSelector_OrbitingRing, recType(a0)
    move.w  recScreenX(a5), ArenaPhase_ImpactCenterX(a0)
    move.w  recScreenY(a5), ArenaPhase_ImpactCenterY(a0)
    move.w  #0x2, ArenaPhase_ImpactScaleX(a0)
    move.w  #0x2, ArenaPhase_ImpactScaleY(a0)
LinkedArenaCombatPhaseController_ReturnAfterImpactParticleSpawn:
    rts
LinkedArenaCombatPhaseController_EnterTimedAnimation:
    move.w  #ArenaPhase_WaitAnim, LinkedArenaCombatPhaseController_CombatPhase(a5)
LinkedArenaCombatPhaseController_LoadRunningRankCountdown:
    clr.w  ArenaPhase_AnimTimer(a5)
    movea.l  #LinkedArenaCombatPhaseController_RunningRankPhaseDelays, a0
    move.w  RunningRank.w, d0
    move.w  (a0, d0.w), LinkedArenaCombatPhaseController_PhaseTimerOrTargetRecord(a5)
    rts

LinkedArenaCombatPhaseController_RunningRankPhaseDelays:
    .2byte  0x24,0x1e,0x18,0x14,0x10,0x10,0x0c,0x08

/*
 * Copy the difficulty's landing height into +$5A.
 * @input A5.l record
 * @trash A0 D0
 * @effect writes +$5A from OrangeBoss_ContactFlashDurationByDifficulty by DifficultySetting
 * @evidence Observed
 */
LinkedArenaCombatPhaseController_LoadDifficultyLandingHeight:
/*
 * Reuse Orange's contact-flash duration table as this owner's landing-height
 * view of +$5A. The table's Orange consumer is a timer, not a bounce height.
 */
    movea.l  #OrangeBoss_ContactFlashDurationByDifficulty, a0
    move.w  DifficultySetting.w, d0
    move.w  (a0, d0.w), LinkedArenaCombatPhaseController_DifficultyLandingHeight(a5)
    rts
LinkedArenaCombatPhaseController_SettleAgainstArenaAtYOffset24:
    moveq  #24, d1
    jmp  MapCollision_SettleVerticalAtYOffset.l
LinkedArenaCombatPhaseController_EnterAirborneImpactPhase:
    move.w  #ArenaPhase_ClampFloor, LinkedArenaCombatPhaseController_CombatPhase(a5)
    move.b  #(1<<CollisionList2Bit|1<<CollisionList3Bit|1<<CollisionList6Bit), recCollisionMembership(a5)
    move.l  #RecBounds(-16, 16, -16, 16), recSecondaryBoundsLocalTop(a5)
    move.w  #0x8, recDamage(a5)
    move.l  recMotionX(a5), d0
    asr.l  #0x1, d0
    move.l  d0, recMotionX(a5)
    move.l  #-0x18000, recMotionY(a5)
    move.b  #1<<ArenaPhase_StatusHit, ArenaPhase_StatusFlags(a5)
    move.l  #ArenaPhase_AnimAirImpact, LinkedArenaCombatPhaseController_CurrentAnimationScript(a5)
    clr.w  ArenaPhase_AnimTimer(a5)
    rts
LinkedArenaCombatPhaseController_EnterSavedMotionPhase:
    move.w  #ArenaPhase_ChargeMotion, LinkedArenaCombatPhaseController_CombatPhase(a5)
    move.w  #0x10, LinkedArenaCombatPhaseController_PhaseTimerOrTargetRecord(a5)
    move.l  recMotionX(a5), LinkedArenaCombatPhaseController_SavedHorizontalVelocity(a5)
    clr.l  recMotionX(a5)
    clr.l  recMotionY(a5)
    move.b  #1<<ArenaPhase_StatusHit, ArenaPhase_StatusFlags(a5)
    move.l  #ArenaPhase_AnimImpact, LinkedArenaCombatPhaseController_CurrentAnimationScript(a5)
    clr.w  ArenaPhase_AnimTimer(a5)
    move.b  #Dpcm_OrangeBossAction, d0
    jmp  SoundCommandQueue_Enqueue.l
LinkedArenaCombatPhaseController_EnterLinkedRecordPhase:
    move.w  #ArenaPhase_ReleaseOrLink, LinkedArenaCombatPhaseController_CombatPhase(a5)
    move.b  #1<<ArenaPhase_StatusHit, ArenaPhase_StatusFlags(a5)
    move.b  #(1<<CollisionList2Bit|1<<CollisionList7Bit), recCollisionMembership(a5)
    move.l  #RecBounds(-28, 20, -30, 30), recSecondaryBoundsLocalTop(a5)
    clr.w  recCollisionLink40(a5)
    rts
LinkedArenaCombatPhaseController_EnterTargetedAttackPhase:
    move.w  #ArenaPhase_PrepTargetAtk, LinkedArenaCombatPhaseController_CombatPhase(a5)
    bra.opt  LinkedArenaCombatPhaseController_BeginRankTimedAttackSetup
LinkedArenaCombatPhaseController_EnterBurstPhase:
    move.w  #ArenaPhase_SpawnPaired, LinkedArenaCombatPhaseController_CombatPhase(a5)
LinkedArenaCombatPhaseController_BeginRankTimedAttackSetup:
    bsr.w  LinkedArenaCombatPhaseController_LoadRunningRankCountdown
    clr.l  recMotionX(a5)
    move.b  #(1<<CollisionList2Bit), recCollisionMembership(a5)
    move.b  #1<<ArenaPhase_StatusHit, ArenaPhase_StatusFlags(a5)
    move.l  #ArenaPhase_AnimGroundBurst, LinkedArenaCombatPhaseController_CurrentAnimationScript(a5)
    rts
LinkedArenaCombatPhaseController_EnterTimedSpawnPhase:
    move.w  #ArenaPhase_SpawnTimed, LinkedArenaCombatPhaseController_CombatPhase(a5)
    move.w  #0x18, LinkedArenaCombatPhaseController_PhaseTimerOrTargetRecord(a5)
    clr.l  recMotionX(a5)
    move.b  #1<<ArenaPhase_StatusHit, ArenaPhase_StatusFlags(a5)
    move.l  #ArenaPhase_AnimRecover, LinkedArenaCombatPhaseController_CurrentAnimationScript(a5)
    clr.w  ArenaPhase_AnimTimer(a5)
    rts
LinkedArenaCombatPhaseController_EnterGroundBurstPhase:
    move.w  #ArenaPhase_EmitBurst, LinkedArenaCombatPhaseController_CombatPhase(a5)
    move.w  #0x2c, LinkedArenaCombatPhaseController_PhaseTimerOrTargetRecord(a5)
    clr.l  recMotionX(a5)
    move.b  #(1<<CollisionList2Bit), recCollisionMembership(a5)
    move.b  #1<<ArenaPhase_StatusHit, ArenaPhase_StatusFlags(a5)
    move.l  #SharedWordTimedSpriteMapping_Idle, LinkedArenaCombatPhaseController_CurrentAnimationScript(a5)
    clr.w  ArenaPhase_AnimTimer(a5)
    rts
LinkedArenaCombatPhaseController_EnterHeavyAttackPhase:
    move.w  #ArenaPhase_StartHeavyAtk, LinkedArenaCombatPhaseController_CombatPhase(a5)
    move.w  #0x20, LinkedArenaCombatPhaseController_PhaseTimerOrTargetRecord(a5)
    clr.l  recMotionX(a5)
    move.b  #1<<ArenaPhase_StatusHit, ArenaPhase_StatusFlags(a5)
    move.l  #ArenaPhase_AnimImpact, LinkedArenaCombatPhaseController_CurrentAnimationScript(a5)
    clr.w  ArenaPhase_AnimTimer(a5)
    rts
LinkedArenaCombatPhaseController_SpawnDirectionalScriptedAppearanceEffects:
    move.l  #-0xc000, d7
    bsr.opt  LinkedArenaCombatPhaseController_SpawnScriptedAppearanceEffectWithMotion
    move.l  #0xc000, d7
LinkedArenaCombatPhaseController_SpawnScriptedAppearanceEffectWithMotion:
    jsr  FindFreeRecord_D400.l
    bne.opt  LinkedArenaCombatPhaseController_ReturnAfterScriptedAppearanceEffectSpawn
    move.w  #ObjectSelector_ScriptedAppearance, recType(a0)
    move.l  #ArenaPhase_DirScript, ArenaPhase_ChildScript(a0)
    move.w  recScreenX(a5), recScreenX(a0)
    move.w  recScreenY(a5), recScreenY(a0)
    addi.w  #0x18, recScreenY(a0)
    move.l  d7, recMotionX(a0)
LinkedArenaCombatPhaseController_ReturnAfterScriptedAppearanceEffectSpawn:
    rts
LinkedArenaCombatPhaseController_SpawnScriptedAppearanceEffectPositiveMotion:
    move.l  #0x20000, d7
    bra.opt  LinkedArenaCombatPhaseController_SpawnScriptedAppearanceEffectWithMotionD7
LinkedArenaCombatPhaseController_SpawnScriptedAppearanceEffectNegativeMotion:
    move.l  #-0x20000, d7
LinkedArenaCombatPhaseController_SpawnScriptedAppearanceEffectWithMotionD7:
    jsr  FindFreeRecord_D400.l
    bne.opt  LinkedArenaCombatPhaseController_ReturnAfterScriptedAppearanceSmokeSpawn
    move.w  #ObjectSelector_ScriptedAppearance, recType(a0)
    move.l  #ArenaPhase_SmokeScript, ArenaPhase_ChildScript(a0)
    move.w  recScreenX(a5), recScreenX(a0)
    move.w  recScreenY(a5), recScreenY(a0)
    addi.w  #0x18, recScreenY(a0)
    move.l  d7, recMotionX(a0)
LinkedArenaCombatPhaseController_ReturnAfterScriptedAppearanceSmokeSpawn:
    rts
LinkedArenaCombatPhaseController_SpawnMirroredScriptedAppearanceEffects:
    movea.w  a0, a1
    movem.l  a0, -(a7)
    move.l  #-0x10000, d7
    bsr.opt  LinkedArenaCombatPhaseController_SpawnScriptedAppearanceEffectAtLinkedRecord
    move.l  #0x10000, d7
    bsr.opt  LinkedArenaCombatPhaseController_SpawnScriptedAppearanceEffectAtLinkedRecord
    movem.l  (a7)+, a0
    rts
LinkedArenaCombatPhaseController_SpawnScriptedAppearanceEffectAtLinkedRecord:
    jsr  FindFreeRecord_D400.l
    bne.opt  LinkedArenaCombatPhaseController_ReturnAfterLinkedScriptedAppearanceSpawn
    move.w  #ObjectSelector_ScriptedAppearance, recType(a0)
    move.l  #ArenaPhase_DirScript, ArenaPhase_ChildScript(a0)
    move.w  recScreenX(a1), recScreenX(a0)
    move.w  recScreenY(a1), recScreenY(a0)
    addi.w  #0x10, recScreenY(a0)
    move.l  d7, recMotionX(a0)
    move.l  #-0xc000, recMotionY(a0)
LinkedArenaCombatPhaseController_ReturnAfterLinkedScriptedAppearanceSpawn:
    rts
