/* MODULE OWNERSHIP */
/* @module final_stage_pink_lobster $05E58E $05EF16 */
/* @region m68k_code final_stage_pink_lobster_update $05E58E $05E6B4 */
/* @region pointer_table fixed_pair_arena_lifecycle_phase_table $05E6B4 $05E714 */
/* @region m68k_code fixed_pair_arena_initial_lifecycle_phases $05E714 $05E7AA */
/* @region structured_data fixed_pair_arena_tile_load_commands $05E7AA $05E7B4 */
/* @region m68k_code fixed_pair_arena_attack_lifecycle_phases $05E7B4 $05E930 */
/* @region structured_data fixed_pair_arena_velocity_by_random $05E930 $05E938 */
/* @region m68k_code fixed_pair_arena_late_lifecycle_phases $05E938 $05EB98 */
/* @region structured_data fixed_pair_arena_timer_by_difficulty $05EB98 $05EBA8 */
/* @region m68k_code fixed_pair_arena_exit_lifecycle_phases $05EBA8 $05EDDE */
/* @region structured_data fixed_pair_arena_hold_by_difficulty $05EDDE $05EDEE */
/* @region m68k_code fixed_pair_arena_thunks_and_exit $05EDEE $05EF16 */
/* @external AwardScore $0035D6 */
/* @external AppearanceScript_BurstPal0 $05639C */
/* @external AppearanceScriptStep_BurstPal0FlickerMediumTail $0563F6 */
/* @external AppearanceScript_FontSparkleOnce $0566BC */
/* @external CommandStream_Setup $002478 */
/* @external FixedPairArenaController_Tiles_VRAM6AC0 $0FC86E */
/* @external DeltaToNearerPlayer $029F7A */
/* @external FindFreeRecord_D400 $055FC0 */
/* @external PinkLobster_SpawnRisingChildEvery16Frames $05F0E8 */
/* @external RequestSoundCAEveryEighthFrame $02A262 */
/* @external FinalStageSceneRecords_RetireExceptSelectorPair $0500E6 */
/* @external SoundCommandQueue_Enqueue $003196 */
/* @external FixedPairArena_VerticalFanAnchorAnimation $0E49CC */
/* @external FixedPairArena_ArcLaunchOrDefeatOwnerAnimation $0E3B20 */
/* @external FixedPairArena_EntrySteeringOwnerAnimation $0E2CC0 */
/* @external FixedPairArena_EntrySteeringFollowerAnimation $0E3F84 */
/* @external FixedPairArena_ArenaAdvanceOwnerAnimation $0E2F98 */
/* @external FixedPairArena_ArenaAdvanceFollowerAnimation $0E40E2 */
/* @external FixedPairArena_LowVitalityIdleOwnerAnimation $0E2F70 */
/* @external FixedPairArena_LowVitalityIdleFollowerAnimation $0E40BA */
/* @external FixedPairArena_AttackCueAOwnerAnimation $0E325C */
/* @external FixedPairArena_AttackCueAFollowerAnimation $0E42A4 */
/* @external FixedPairArena_AttackCueBOwnerAnimation $0E36D6 */
/* @external FixedPairArena_AttackCueBFollowerAnimation $0E44D8 */
/* @external FixedPairArena_StrikeOwnerFrame $0E3ABA */
/* @external FixedPairArena_StrikeFollowerFrame $0E46A6 */
/* @external FixedPairArena_AimResumeOwnerAnimation $0E3B08 */
/* @external FixedPairArena_AimResumeFollowerAnimation $0E46C4 */
/* @external FixedPairArena_ArcFlightOwnerAnimation $0E3C0C */
/* @external FixedPairArena_ArcFlightFollowerAnimation $0E474A */
/* @external FixedPairArena_ArcLandingOwnerAnimation $0E3CFA */
/* @external FixedPairArena_ArcLandingFollowerAnimation $0E47B4 */
/* @external FixedPairArena_TimedArcCompleteOwnerFrame $0E3F28 */
/* @external FixedPairArena_TimedArcCompleteFollowerFrame $0E48B6 */
/* @external FixedPairArena_PatternHoldOwnerAnimation $0E3F70 */
/* @external FixedPairArena_PatternHoldFollowerAnimation $0E48D4 */
/* @external FixedPairArena_CloseRangeAttackOwnerAnimation $0E30D4 */
/* @external FixedPairArena_CloseRangeAttackFollowerAnimation $0E41B2 */
/* @external FixedPairArena_AlternateCloseRangeOwnerAnimation $0E3536 */
/* @external FixedPairArena_AlternateCloseRangeFollowerAnimation $0E4404 */
/* @external FixedPairArena_LongRangeStrikeOwnerAnimation $0E39B8 */
/* @external FixedPairArena_LongRangeStrikeFollowerAnimation $0E4634 */
/* @external FixedPairArena_ArcLaunchFollowerAnimation $0E46DC */
/* @external FixedPairArena_ArcRecoveryOwnerAnimation $0E3E7E */
/* @external FixedPairArena_ArcRecoveryFollowerAnimation $0E4866 */
/* @external LinkedCombatController_FaceTargetHorizontally $05D0D8 */
/* END MODULE OWNERSHIP */
/*
 * Pink Lobster, Final Stage: the C980 command route creates $058C at CB60
 * after camera $A60's banner and the $AD0 scene handshake. CB60 owns DEE0's
 * paired pose, CBC0's body collider, DF40's attack hitbox and DE80's animated
 * part; its hold phase allocates rising player-capture children.
 * Twenty-four phases cover entry, paired strikes/arcs and the defeat finale.
 * CommandStream_Setup queues the dedicated tile sheet, not a synchronous load.
 * The parent waits for CB60 to retire before continuing; no stage-clear signal.
 */

    .section .rom.final_stage_pink_lobster,"ax",@progbits

    .global PinkLobster_Update

    .extern AwardScore
    .extern AppearanceScript_BurstPal0
    .extern AppearanceScriptStep_BurstPal0FlickerMediumTail
    .extern AppearanceScript_FontSparkleOnce
    .extern CommandStream_Setup
    .extern FixedPairArenaController_Tiles_VRAM6AC0
    .extern DeltaToNearerPlayer
    .extern FindFreeRecord_D400
    .extern PinkLobster_SpawnRisingChildEvery16Frames
    .extern RequestSoundCAEveryEighthFrame
    .extern FinalStageSceneRecords_RetireExceptSelectorPair
    .extern SoundCommandQueue_Enqueue
    .extern FixedPairArena_VerticalFanAnchorAnimation
    .extern FixedPairArena_ArcLaunchOrDefeatOwnerAnimation
    .extern FixedPairArena_EntrySteeringOwnerAnimation
    .extern FixedPairArena_EntrySteeringFollowerAnimation
    .extern FixedPairArena_ArenaAdvanceOwnerAnimation
    .extern FixedPairArena_ArenaAdvanceFollowerAnimation
    .extern FixedPairArena_LowVitalityIdleOwnerAnimation
    .extern FixedPairArena_LowVitalityIdleFollowerAnimation
    .extern FixedPairArena_AttackCueAOwnerAnimation
    .extern FixedPairArena_AttackCueAFollowerAnimation
    .extern FixedPairArena_AttackCueBOwnerAnimation
    .extern FixedPairArena_AttackCueBFollowerAnimation
    .extern FixedPairArena_StrikeOwnerFrame
    .extern FixedPairArena_StrikeFollowerFrame
    .extern FixedPairArena_AimResumeOwnerAnimation
    .extern FixedPairArena_AimResumeFollowerAnimation
    .extern FixedPairArena_ArcFlightOwnerAnimation
    .extern FixedPairArena_ArcFlightFollowerAnimation
    .extern FixedPairArena_ArcLandingOwnerAnimation
    .extern FixedPairArena_ArcLandingFollowerAnimation
    .extern FixedPairArena_TimedArcCompleteOwnerFrame
    .extern FixedPairArena_TimedArcCompleteFollowerFrame
    .extern FixedPairArena_PatternHoldOwnerAnimation
    .extern FixedPairArena_PatternHoldFollowerAnimation
    .extern FixedPairArena_CloseRangeAttackOwnerAnimation
    .extern FixedPairArena_CloseRangeAttackFollowerAnimation
    .extern FixedPairArena_AlternateCloseRangeOwnerAnimation
    .extern FixedPairArena_AlternateCloseRangeFollowerAnimation
    .extern FixedPairArena_LongRangeStrikeOwnerAnimation
    .extern FixedPairArena_LongRangeStrikeFollowerAnimation
    .extern FixedPairArena_ArcLaunchFollowerAnimation
    .extern FixedPairArena_ArcRecoveryOwnerAnimation
    .extern FixedPairArena_ArcRecoveryFollowerAnimation
    .extern LinkedCombatController_FaceTargetHorizontally

    .include "../../gnu/shared_routines.inc"
    .include "../../gnu/game_ram.inc"
    .include "../../gnu/game/player_fields.inc"
    .include "../../gnu/objects/record_fields.inc"
    .include "../../gnu/objects/selectors.inc"
#include "../../gnu/objects/collision_fields.inc"
#include "../../gnu/objects/render_fields.inc"
    .include "../../gnu/objects/appearance_record_fields.inc"
    .include "../../gnu/hardware/vdp.inc"
    .include "../../gnu/banner_modes.inc"
    .include "../../gnu/sound/sound_control.inc"

/* +$4A LONG arc X / WORD saved defeat Y or timed-pose resume phase;
 * +$4E LONG arc Y. +$52 is separately cleared, not that LONG's low word.
 * +$58 is collision-flash time. Event bits 0/1/2 enable defeat/flash/clamps.
 * DEE0 is a fixed visual pose, not an independently active collider. */

    .equ PinkLobster_RootOffset, 0xCB60
    .equ PinkLobster_PoseOffset, 0xDEE0
    .equ PinkLobster_AttackHitboxOffset, 0xDF40
    .equ PinkLobster_BodyColliderOffset, 0xCBC0
    .equ PinkLobster_AnimatedPartOffset, 0xDE80
    .equ PinkLobster_AnimatedPartPriority, ObjectPoolDE80Start+recRenderPriorityBucket
    .equ PinkLobster_BodyColliderControl, MainObjectPoolStart+0x3C0+recRenderState
    /* 249 dedicated tiles: $356..$44E, including rising-child $431..$44E.
     * Common $9000/$B000 tiles supply defeat particles/$59C; the shared
     * text font's $7FD..$7FF supplies the final appearance. */
    .equ PinkLobster_TileBase, 0x356
    .equ PinkLobster_LifecyclePhase, 0x04
    /* PinkLobster_LifecyclePhaseTable entries, by handler. */
    .equ PinkLobster_Phase_InitializePairAndLoadTiles, 0x00
    .equ PinkLobster_Phase_EnterArenaFromBanner, 0x04
    .equ PinkLobster_Phase_SelectAttackPattern, 0x08
    .equ PinkLobster_Phase_SteerTowardTarget, 0x0C
    .equ PinkLobster_Phase_WaitForRankTimer10, 0x10
    .equ PinkLobster_Phase_PlayAttackCueA, 0x14
    .equ PinkLobster_Phase_RecoverAttackCueA, 0x18
    .equ PinkLobster_Phase_WaitForRankTimer1C, 0x1C
    .equ PinkLobster_Phase_PlayAttackCueB, 0x20
    .equ PinkLobster_Phase_RecoverAttackCueB, 0x24
    .equ PinkLobster_Phase_ExecuteStrike, 0x28
    .equ PinkLobster_Phase_AimAndResume, 0x2C
    .equ PinkLobster_Phase_LaunchArc, 0x30
    .equ PinkLobster_Phase_DescendAndLand, 0x34
    .equ PinkLobster_Phase_CompleteTimedArc, 0x38
    .equ PinkLobster_Phase_FaceTargetPause, 0x3C
    .equ PinkLobster_Phase_HoldBeforePattern, 0x40
    .equ PinkLobster_Phase_BoundaryTurnaround, 0x44
    .equ PinkLobster_Phase_AdvanceIntoArena, 0x48
    .equ PinkLobster_Phase_BeginEncounter, 0x4C
    .equ PinkLobster_Phase_DefeatShk, 0x50
    .equ PinkLobster_Phase_EmitDefeatColumns, 0x54
    .equ PinkLobster_Phase_PrepareExit, 0x58
    .equ PinkLobster_Phase_ExitConv, 0x5C
    .equ PinkLobster_Timer, 0x48
    .equ PinkLobster_ArcMotionX, 0x4A
    .equ PinkLobster_DefeatReturnY, 0x4A
    .equ PinkLobster_ResumePhase, 0x4A
    .equ PinkLobster_ArcMotionY, 0x4E
    /* Separate cleared WORD; no local read. Arc Y's low half is +$50. */
    .equ PinkLobster_UnusedConstructorWord52, 0x52
    .equ PinkLobster_CollisionFlashTimer, 0x58
    .equ PinkLobster_EventFlags, 0x5C
    .equ PinkLobster_Event_DefeatBit, 0 /* negative vitality awards and enters the defeat phase */
    .equ PinkLobster_Event_CollisionHoldBit, 1 /* a damage hit may start the palette flash */
    .equ PinkLobster_Event_ArenaClampBit, 2 /* keep X inside $B0..$190 */
    .equ PinkLobster_Event_EncounterMask, (1<<PinkLobster_Event_DefeatBit)|(1<<PinkLobster_Event_CollisionHoldBit)|(1<<PinkLobster_Event_ArenaClampBit)
    .equ PinkLobster_Event_None, 0
    .equ PinkLobster_PairActive, 4
    /* Imported Animation entries select word-timed streams. Strike and
     * TimedArcComplete Frame entries use direct rendering. Initial owner
     * timer is retained; follower entry and later sequence
     * changes clear it. CompleteTimedArc switches both records to direct mode. */

    .equ PinkLobster_PairedRecordPhase, 0x04

/* CB60 is installed by CommandInterpreterController_WaitForMidpointFlag.
 * Nonzero phases stage A3=DEE0/A4=DF40 before dispatch; phase 0 uses neither.
 * Event bits 0/1/2 enable defeat, contact flash, and arena clamps respectively.
 * Post-phase flash and XY/attribute mirroring still run after a selector change.
 * @input A5.l fixed CB60 controller, phase 0..$5C in four-byte steps
 * @input A3.l scratch ignored on entry; nonzero-phase prepass stages DEE0
 * @input A4.l scratch ignored on entry; nonzero-phase prepass stages DF40
 * @trash A0 A1 A3 A4 D0 D1 D2 D3 D4 D5 D6 D7
 * @effect root, fixed companions, D400 effects, banner, score, shake and sound
 * @effect schedules dedicated VRAM $6AC0 tiles through command-stream service
 * @note CCR path-dependent, not a result; SP balanced; no direct VDP/DMA write
 * @note RunningRank 0..$E even, DifficultySetting 0/2/4/6; unchecked table reads
 * @note partial births retain private fields, mapping timer and motion fractions
 */
PinkLobster_Update:
    bsr.ps  PinkLobster_ClampAndDispatch
    bsr.ps  PinkLobster_UpdateCollisionFlash
    movea.w  #PinkLobster_PoseOffset, a0
    move.w  recTileAttributes(a5), d0
    andi.w  #VDP_TilePalette3|VDP_TileHFlip, d0
    andi.w  #VDP_TileIndexMask, recTileAttributes(a0)
    or.w  d0, recTileAttributes(a0)
    move.w  recScreenX(a5), recScreenX(a0)
    move.w  recScreenY(a5), recScreenY(a0)
    rts
PinkLobster_UpdateCollisionFlash:
    tst.w  PinkLobster_CollisionFlashTimer(a5)
    bmi.ps  PinkLobster_BeginCollisionHold
    subq.w  #0x1, PinkLobster_CollisionFlashTimer(a5)
    bra.ps  PinkLobster_ClearCollisionHold
/* CollisionStatus bit 5 is tested, not consumed. A negative flash countdown
 * can retrigger; nonnegative values decrement and clear both palette bits. */
PinkLobster_BeginCollisionHold:
    btst  #PinkLobster_Event_CollisionHoldBit, PinkLobster_EventFlags(a5)
    beq.ps  PinkLobster_ClearCollisionHold
    btst  #CollisionStatus_Damage2SubjectBit, recCollisionStatus(a5)
    beq.ps  PinkLobster_ClearCollisionHold
    move.w  #0x3, PinkLobster_CollisionFlashTimer(a5)
    ori.w  #VDP_TilePalette3, recTileAttributes(a5)
    rts
PinkLobster_ClearCollisionHold:
    andi.w  #VDP_TilePaletteClearMask, recTileAttributes(a5)
    rts

/*
 * Runs before the dispatch, not after: clamps X into $B0..$190 when bit 2
 * of $5C(a5) is set, and on bit 0 with recVitality(a5) negative awards BCD 47909
 * and forces the record into phase $50.  Then dispatches.
 */
PinkLobster_ClampAndDispatch:
    tst.w  PinkLobster_LifecyclePhase(a5)
    beq.w  PinkLobster_DispatchLifecyclePhase
    movea.w  #PinkLobster_PoseOffset, a3
    movea.w  #PinkLobster_AttackHitboxOffset, a4
    btst  #PinkLobster_Event_ArenaClampBit, PinkLobster_EventFlags(a5)
    beq.ps  PinkLobster_ProcessDefeatEvent
    cmpi.w  #0xb0, recScreenX(a5)
    bpl.ps  PinkLobster_CheckArenaRightBoundary
    move.w  #0xb2, recScreenX(a5)
    bra.ps  PinkLobster_StopAfterBoundaryClamp
PinkLobster_CheckArenaRightBoundary:
    cmpi.w  #0x190, recScreenX(a5)
    bmi.ps  PinkLobster_ProcessDefeatEvent
    move.w  #0x18e, recScreenX(a5)
PinkLobster_StopAfterBoundaryClamp:
    clr.l  recMotionX(a5)
/* Event bit 0 gates the one-way defeat transition. Mark CBC0/DEE0/DF40 for
 * retirement; DE80 is kept through the following resource/particle finale. */
PinkLobster_ProcessDefeatEvent:
    btst  #PinkLobster_Event_DefeatBit, PinkLobster_EventFlags(a5)
    beq.ps  PinkLobster_DispatchLifecyclePhase
    tst.w  recVitality(a5)
    bpl.ps  PinkLobster_DispatchLifecyclePhase
    move.l  #0x47909, d0 /* 47,909 pts (BCD) */
    jsr  AwardScore.l
    move.w  #PinkLobster_Phase_DefeatShk, PinkLobster_LifecyclePhase(a5)
    move.w  #RecControl_RenderMovingTimedPacked, recRenderState(a5)
    move.b  #0xbc, recRenderPriorityBucket(a5)
    move.b  #0xb8, PinkLobster_AnimatedPartPriority.w
    clr.w  recVitality(a5)
    clr.l  recMotionX(a5)
    clr.l  recMotionY(a5)
    clr.b  recCollisionMembership(a5)
    clr.b  PinkLobster_EventFlags(a5)
    move.w  #0xc0, PinkLobster_Timer(a5)
    move.w  recScreenY(a5), PinkLobster_DefeatReturnY(a5)
    move.l  #FixedPairArena_ArcLaunchOrDefeatOwnerAnimation, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    bset  #RecControl_RetireBit, PinkLobster_BodyColliderControl.w
    bset  #RecControl_RetireBit, recRenderState(a3)
    bset  #RecControl_RetireBit, recRenderState(a4)
/* The pre-dispatch pass owns arena clamps and the one-way defeat transition;
 * every live path now enters the lifecycle-phase table with the fixed records staged. */
PinkLobster_DispatchLifecyclePhase:
    movea.w  PinkLobster_LifecyclePhase(a5), a0
    movea.l  PinkLobster_LifecyclePhaseTable(pc, a0.w), a0
    jmp  (a0)

PinkLobster_LifecyclePhaseTable:
    .4byte  PinkLobster_InitializePairAndLoadTiles /* phase $00 */
    .4byte  PinkLobster_EnterArenaFromBanner /* phase $04 */
    .4byte  PinkLobster_SelectAttackPattern /* phase $08 */
    .4byte  PinkLobster_SteerTowardTarget /* phase $0C */
    .4byte  PinkLobster_WaitForRankTimer /* phase $10 */
    .4byte  PinkLobster_PlayAttackCueA /* phase $14 */
    .4byte  PinkLobster_RecoverAttackCueA /* phase $18 */
    .4byte  PinkLobster_WaitForRankTimer /* phase $1C */
    .4byte  PinkLobster_PlayAttackCueB /* phase $20 */
    .4byte  PinkLobster_RecoverAttackCueB /* phase $24 */
    .4byte  PinkLobster_ExecuteStrike /* phase $28 */
    .4byte  PinkLobster_AimAndResume /* phase $2C */
    .4byte  PinkLobster_LaunchArc /* phase $30 */
    .4byte  PinkLobster_DescendAndLand /* phase $34 */
    .4byte  PinkLobster_CompleteTimedArc /* phase $38 */
    .4byte  PinkLobster_FaceTargetPause /* phase $3C */
    .4byte  PinkLobster_HoldBeforePattern /* phase $40 */
    .4byte  PinkLobster_BoundaryTurnaround /* phase $44 */
    .4byte  PinkLobster_AdvanceIntoArena /* phase $48 */
    .4byte  PinkLobster_BeginEncounter /* phase $4C */
    .4byte  PinkLobster_ShakeAndEmitDefeatParticles /* phase $50 */
    .4byte  PinkLobster_EmitDefeatColumns /* phase $54 */
    .4byte  PinkLobster_PrepareExit /* phase $58 */
    .4byte  PinkLobster_FlyOutAndConvertToAppearance /* phase $5C */

/* Root word-mapping timer and all XY fractions are deliberately retained.
 * CBC0/DF40/DE80 births write selector+phase only; DEE0's phase is not reset.
 * The $6AC0 decode is asynchronous. Phase 4 waits on delay/banner, not its latch. */
PinkLobster_InitializePairAndLoadTiles:
    addq.w  #0x4, PinkLobster_LifecyclePhase(a5)
    clr.w  recRenderState(a5)
    move.w  #PinkLobster_TileBase+0x800, recTileAttributes(a5)
    move.l  #FixedPairArena_EntrySteeringOwnerAnimation, recMappingFrame(a5)
    move.b  #0x10, recRenderPriorityBucket(a5)
    move.w  #0x40, PinkLobster_Timer(a5)
    /* The constructor clears this low half of a later arc-velocity union;
     * no 058C phase reads +$52 independently. */
    clr.w  PinkLobster_UnusedConstructorWord52(a5)
    clr.w  PinkLobster_CollisionFlashTimer(a5)
    move.b  #PinkLobster_Event_None, PinkLobster_EventFlags(a5)
    move.b  #(1<<CollisionList2Bit), recCollisionMembership(a5)
    move.l  #RecBounds(-16, 16, -40, 40), recPrimaryBoundsLocalTop(a5)
    move.w  #0x100, recScreenY(a5)
    move.w  #0x200, recScreenX(a5)
    movea.l  #PinkLobster_TileLoadCommandList, a0
    movem.l  a5, -(a7)
    jsr  CommandStream_Setup.l
    movem.l  (a7)+, a5
    movea.w  #PinkLobster_BodyColliderOffset, a0
    move.w  #ObjectSelector_PinkLobsterBodyCollider, recType(a0)
    clr.w  PinkLobster_PairedRecordPhase(a0)
    movea.w  #PinkLobster_PoseOffset, a0
    move.w  #ObjectSelector_InactiveRecord, recType(a0)
    clr.w  recRenderState(a0)
    move.b  #0x4, recRenderPriorityBucket(a0)
    movea.w  #PinkLobster_AttackHitboxOffset, a0
    move.w  #ObjectSelector_PinkLobsterSideHitbox, recType(a0)
    clr.w  PinkLobster_PairedRecordPhase(a0)
    movea.w  #PinkLobster_AnimatedPartOffset, a0
    move.w  #ObjectSelector_PinkLobsterAnimatedPart, recType(a0)
    clr.w  PinkLobster_PairedRecordPhase(a0)
PinkLobster_ReturnWithoutPhaseTransition:
    rts

PinkLobster_TileLoadCommandList:
    .2byte  0x0003 /* decode 4bpp tiles to VRAM */
    .4byte  FixedPairArenaController_Tiles_VRAM6AC0
    .2byte  0x6AC0 /* VRAM destination */
    .2byte  0xFFFF /* end of list */

PinkLobster_EnterArenaFromBanner:
    subq.w  #0x1, PinkLobster_Timer(a5)
    bpl.ps  PinkLobster_ReturnWithoutPhaseTransition
    tst.w  BannerMode.w
    bne.ps  PinkLobster_ReturnWithoutPhaseTransition
    move.w  #PinkLobster_Phase_AdvanceIntoArena, PinkLobster_LifecyclePhase(a5)
    move.w  #RecControl_RenderMovingTimedPacked, recRenderState(a5)
    move.w  #RecControl_RenderPacked|RecControl_TimedMapping, recRenderState(a3)
    move.w  #PinkLobster_TileBase, recTileAttributes(a3)
    move.l  #FixedPairArena_EntrySteeringFollowerAnimation, recMappingFrame(a3)
    clr.w  recWordMappingTimer(a3)
    move.l  #-0xc000, recMotionX(a5)
    move.b  #Sound_FadeOut, d0
    jmp  SoundCommandQueue_Enqueue.l
PinkLobster_AdvanceIntoArena:
    cmpi.w  #0x190, recScreenX(a5)
    bpl.ps  PinkLobster_ReturnWithoutPhaseTransition
    addq.w  #0x4, PinkLobster_LifecyclePhase(a5)
    move.l  #FixedPairArena_ArenaAdvanceOwnerAnimation, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    move.l  #FixedPairArena_ArenaAdvanceFollowerAnimation, recMappingFrame(a3)
    clr.w  recWordMappingTimer(a3)
    move.w  #0x80, PinkLobster_Timer(a5)
    clr.l  recMotionX(a5)
    move.b  #0x91, d0
    jmp  SoundCommandQueue_Enqueue.l
PinkLobster_BeginEncounter:
    subq.w  #0x1, PinkLobster_Timer(a5)
    bpl.w  PinkLobster_ReturnWithoutPhaseTransition
    move.w  #PinkLobster_Phase_SelectAttackPattern, PinkLobster_LifecyclePhase(a5)
    move.w  #0x1387, recVitality(a5)
    move.b  #PinkLobster_Event_EncounterMask, PinkLobster_EventFlags(a5)
    move.w  #BannerMode_BossBarBegin, BannerMode.w
    move.w  a5, BannerBossRecord.w
    rts
/* Phase $50 is defeat, not a live roar attack. After 193 countdown updates,
 * retire nonmatching command records except DE80's selector and $03D4.
 * The helper's scan begins at CBC0 and therefore excludes root CB60. */
PinkLobster_ShakeAndEmitDefeatParticles:
    jsr  RequestSoundCAEveryEighthFrame.l
    bsr.ps  PinkLobster_SpawnBodyEveryOtherFrame
    move.w  #0x8, ScreenShakeXCountdown.w
    subq.w  #0x1, PinkLobster_Timer(a5)
    bpl.ps  PinkLobster_UpdateRoarHeightPulse
    addq.w  #0x4, PinkLobster_LifecyclePhase(a5)
    clr.w  recRenderState(a5)
    move.w  #0x10, ScreenShakeXCountdown.w
    move.w  #ObjectSelector_PinkLobsterAnimatedPart, d0
    move.w  #ObjectSelector_FinalStageCachedExitActor, d1
    jsr  FinalStageSceneRecords_RetireExceptSelectorPair.l
    move.b  #0xbe, d0
    jmp  SoundCommandQueue_Enqueue.l
PinkLobster_UpdateRoarHeightPulse:
    btst  #SceneFrame_4FrameToggleBit, SceneFrameCounter_LowByte.w
    bne.ps  PinkLobster_SetRoarRaisedHeight
    move.w  PinkLobster_DefeatReturnY(a5), recScreenY(a5)
    move.w  #0x8, PinkLobster_CollisionFlashTimer(a5)
    rts
PinkLobster_SetRoarRaisedHeight:
    move.w  PinkLobster_DefeatReturnY(a5), d0
    addq.w  #0x3, d0
    move.w  d0, recScreenY(a5)
    move.w  #0xffff, PinkLobster_CollisionFlashTimer(a5)
    rts
PinkLobster_SpawnBodyEveryOtherFrame:
    btst  #SceneFrame_ParityBit, SceneFrameCounter_LowByte.w
    bne.ps  PinkLobster_ReturnFromBodySpawn
    jsr  FindFreeRecord_D400.l
    bne.ps  PinkLobster_ReturnFromBodySpawn
    move.w  #ObjectSelector_GravityScriptAppearance, recType(a0)
    move.l  #AppearanceScript_BurstPal0, AppearanceRecord_ScriptCursor(a0)
    move.b  RandomState_Byte1.w, d0
    andi.w  #0x1f, d0
    addi.w  #0x10, d0
    add.w  recScreenX(a5), d0
    move.w  d0, recScreenX(a0)
    move.b  RandomState.w, d0
    andi.w  #0xf, d0
    addq.w  #0x8, d0
    add.w  recScreenY(a5), d0
    move.w  d0, recScreenY(a0)
    move.l  #-0x48000, recMotionY(a0)
    move.w  SceneFrameCounter.w, d0
    asr.w  #0x1, d0
    andi.w  #0x7, d0
    move.b  PinkLobster_DefeatMotionXByFrame(pc, d0.w), d0
    ext.w  d0
    ext.l  d0
    swap  d0
    move.l  d0, recMotionX(a0)
    subi.w  #0x1c, recScreenX(a0)
PinkLobster_ReturnFromBodySpawn:
    rts

/*
 * Indexed by (SceneFrameCounter ASR 1)&7, not RandomState. Signed bytes
 * become whole-pixel 16.16 X motion; particles are emitted on even frames.
 */
PinkLobster_DefeatMotionXByFrame:
    .byte  0xF8,0xFA,0xFC,0xFE,0x02,0x04,0x06,0x08

PinkLobster_EmitDefeatColumns:
    addq.w  #0x4, PinkLobster_LifecyclePhase(a5)
    move.w  #0x10, ScreenShakeXCountdown.w
    move.w  #0x80, PinkLobster_Timer(a5)
    movea.w  #PinkLobster_AnimatedPartOffset, a0
    move.w  #ObjectSelector_InactiveRecord, recType(a0)
    move.w  #0xfff9, recMotionY(a0)
    move.w  #RecControl_RenderMovingTimedPacked|RecControl_CullOutsideExtendedBounds, recRenderState(a0)
    move.l  #FixedPairArena_VerticalFanAnchorAnimation, recMappingFrame(a0)
    clr.w  recWordMappingTimer(a0)
    move.w  recScreenY(a5), d5
    addi.w  #0x20, d5
    move.w  recScreenX(a5), d6
    btst  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    bne.ps  PinkLobster_SetVerticalFanMotionPositive
    move.l  #-0xc000, recMotionX(a0)
    bra.ps  PinkLobster_EmitVerticalFan
PinkLobster_SetVerticalFanMotionPositive:
    move.l  #0xc000, recMotionX(a0)
/* Three six-child columns. Failure ends only the current column; callers
 * still try the following columns. Child X motion and private fields survive. */
PinkLobster_EmitVerticalFan:
    moveq  #5, d7
    move.l  #-0x8000, d4
    bsr.ps  PinkLobster_SpawnRecordAtPoint
    subi.w  #0x10, d6
    moveq  #5, d7
    move.l  #0x10000, d4
    bsr.ps  PinkLobster_SpawnRecordAtPoint
    addi.w  #0x20, d6
    moveq  #5, d7
    move.l  #0x10000, d4
PinkLobster_SpawnRecordAtPoint:
    jsr  FindFreeRecord_D400.l
    bne.ps  PinkLobster_ReturnFromVerticalFanSpawn
    move.w  #ObjectSelector_ScriptedAppearance, recType(a0)
    move.l  #AppearanceScriptStep_BurstPal0FlickerMediumTail, AppearanceRecord_ScriptCursor(a0)
    move.w  d6, recScreenX(a0)
    move.w  d5, recScreenY(a0)
    move.l  d4, recMotionY(a0)
    subi.l  #0x20000, d4
    dbra  d7, PinkLobster_SpawnRecordAtPoint
PinkLobster_ReturnFromVerticalFanSpawn:
    rts
PinkLobster_PrepareExit:
    subq.w  #0x1, PinkLobster_Timer(a5)
    bpl.ps  PinkLobster_ReturnFromExitPreparation
    addq.w  #0x4, PinkLobster_LifecyclePhase(a5)
    move.w  #RecControl_RenderEnabled|RecControl_ApplyMotionY, recRenderState(a5)
    move.w  #0x59C|VDP_TilePalette3, recTileAttributes(a5)
    move.w  #SingleSprite_Size8x8, recSingleSpriteSizeAndLink(a5)
    move.w  #SingleSprite_Offset(-7, -8), recSingleSpriteOffsets(a5)
    move.b  #0xbc, recRenderPriorityBucket(a5)
    move.w  #0x120, recScreenX(a5)
    move.w  #0x80, recScreenY(a5)
    move.l  #0x30000, recMotionY(a5)
PinkLobster_ReturnFromExitPreparation:
    rts
/* Test the newly subtracted FULL Y velocity, not the position or high word.
 * On negative motion convert CB60 to $0100; its script owns final retirement. */
PinkLobster_FlyOutAndConvertToAppearance:
    subi.l  #0x1000, recMotionY(a5)
    bpl.w  PinkLobster_ReturnWithoutPhaseTransition
    move.w  #ObjectSelector_ScriptedAppearance, recType(a5)
    move.l  #AppearanceScript_FontSparkleOnce, AppearanceRecord_ScriptCursor(a5)
    clr.w  PinkLobster_LifecyclePhase(a5)
    clr.l  recMotionY(a5)
    move.b  #0xdc, d0
    jmp  SoundCommandQueue_Enqueue.l
PinkLobster_SelectAttackPattern:
    subq.w  #0x1, PinkLobster_Timer(a5)
    bpl.w  PinkLobster_ReturnWithoutPhaseTransition
    bsr.w  PinkLobster_FaceTargetHorizontally
/* D0.w is the absolute X delta from PinkLobster_AimAtTarget (or -1 when
 * neither player is active).  The branches
 * below choose an arc, strike, or timed pose while keeping the paired record's
 * phase and mapping updates synchronized. */
PinkLobster_EvaluateTargetAttackPattern:
    jsr  PinkLobster_AimAtTarget(pc)
    .if GH_PERF == 0
    nop
    .endif
    cmpi.w  #0x960, recVitality(a5)
    bmi.ps  PinkLobster_SelectLowVitalityAttack
    cmpi.w  #0x40, d0
    bpl.ps  PinkLobster_SelectLongRangeAttack
    move.w  SceneFrameCounter.w, d7
    andi.w  #0x3, d7
    beq.w  PinkLobster_BeginFallingArcLaunch
    tst.w  DifficultySetting.w
    beq.w  PinkLobster_BeginCloseRangeAttack
PinkLobster_SelectCloseRangeAttack:
    btst  #0x0, RandomState_Byte1.w
    bne.w  PinkLobster_BeginAlternateCloseRangeAttack
    bra.w  PinkLobster_BeginCloseRangeAttack
PinkLobster_SelectLongRangeAttack:
    move.w  SceneFrameCounter.w, d7
    andi.w  #0x7f, d7
    beq.w  PinkLobster_BeginRisingArcLaunch
    move.w  RandomState.w, d7
    andi.w  #0xff, d7
    beq.w  PinkLobster_BeginTimedArcRecovery
    cmpi.w  #PinkLobster_Phase_SteerTowardTarget, PinkLobster_LifecyclePhase(a5)
    beq.ps  PinkLobster_ReturnFromExistingSteeringPhase
    move.w  #PinkLobster_Phase_SteerTowardTarget, PinkLobster_LifecyclePhase(a5)
    move.l  #FixedPairArena_EntrySteeringOwnerAnimation, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    move.l  #FixedPairArena_EntrySteeringFollowerAnimation, recMappingFrame(a3)
    clr.w  recWordMappingTimer(a3)
PinkLobster_ReturnFromExistingSteeringPhase:
    rts
PinkLobster_SelectLowVitalityAttack:
    cmpi.w  #RunningRank_Level3, RunningRank.w
    bmi.ps  PinkLobster_CheckLowVitalityRange
    cmpi.w  #0xc0, d0
    bpl.w  PinkLobster_BeginLongRangeStrike
PinkLobster_CheckLowVitalityRange:
    cmpi.w  #0x5c, d0
    bmi.ps  PinkLobster_SelectCloseRangeAttack
    cmpi.w  #0xb3, recScreenX(a5)
    bmi.w  PinkLobster_BeginTimedArcRecovery
    cmpi.w  #0x18d, recScreenX(a5)
    bpl.w  PinkLobster_BeginTimedArcRecovery
    move.w  #PinkLobster_Phase_BoundaryTurnaround, PinkLobster_LifecyclePhase(a5)
    move.l  #FixedPairArena_LowVitalityIdleOwnerAnimation, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    move.l  #FixedPairArena_LowVitalityIdleFollowerAnimation, recMappingFrame(a3)
    clr.w  recWordMappingTimer(a3)
    rts
PinkLobster_SteerTowardTarget:
    move.l  #0xc000, recMotionX(a5)
    btst  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    beq.ps  PinkLobster_EvaluateTargetWithFacingMotion
    neg.l  recMotionX(a5)
PinkLobster_EvaluateTargetWithFacingMotion:
    bra.w  PinkLobster_EvaluateTargetAttackPattern
PinkLobster_BoundaryTurnaround:
    cmpi.w  #0xb3, recScreenX(a5)
    bmi.ps  PinkLobster_ReenterAttackSelectionAtBoundary
    cmpi.w  #0x18d, recScreenX(a5)
    bpl.ps  PinkLobster_ReenterAttackSelectionAtBoundary
    move.l  #-0xb000, recMotionX(a5)
    btst  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    beq.ps  PinkLobster_ReturnAfterBoundaryTurn
    neg.l  recMotionX(a5)
PinkLobster_ReturnAfterBoundaryTurn:
    rts
PinkLobster_ReenterAttackSelectionAtBoundary:
    move.w  #PinkLobster_Phase_SelectAttackPattern, PinkLobster_LifecyclePhase(a5)
    clr.w  PinkLobster_Timer(a5)
    rts
PinkLobster_WaitForRankTimer:
    subq.w  #0x1, PinkLobster_Timer(a5)
    bpl.w  PinkLobster_ReturnWithoutPhaseTransition
    addq.w  #0x4, PinkLobster_LifecyclePhase(a5)
    movea.l  #PinkLobster_AttackTimerByRunningRank, a0
    move.w  RunningRank.w, d0
    move.w  (a0, d0.w), PinkLobster_Timer(a5)
    rts

/*
 * Indexed by RunningRank, the dynamic running-rank offset.
 */
PinkLobster_AttackTimerByRunningRank:
    .2byte  0x0020,0x001C,0x0018,0x0012,0x000E,0x000A,0x0005,0x0002

PinkLobster_PlayAttackCueA:
    subq.w  #0x1, PinkLobster_Timer(a5)
    bpl.w  PinkLobster_ReturnWithoutPhaseTransition
    addq.w  #0x4, PinkLobster_LifecyclePhase(a5)
    move.l  #FixedPairArena_AttackCueAOwnerAnimation, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    move.l  #FixedPairArena_AttackCueAFollowerAnimation, recMappingFrame(a3)
    clr.w  recWordMappingTimer(a3)
    move.w  #0x20, PinkLobster_Timer(a5)
    move.w  #PinkLobster_PairActive, PinkLobster_PairedRecordPhase(a4)
    move.b  #0xdb, d0
    jsr  SoundCommandQueue_Enqueue.l
    cmpi.w  #RunningRank_Level4, RunningRank.w
    bpl.w  PinkLobster_FaceTargetHorizontally
    rts
PinkLobster_RecoverAttackCueA:
    subq.w  #0x1, PinkLobster_Timer(a5)
    bpl.w  PinkLobster_ReturnWithoutPhaseTransition
    move.w  #PinkLobster_Phase_SelectAttackPattern, PinkLobster_LifecyclePhase(a5)
    move.w  #0x10, PinkLobster_Timer(a5)
    clr.w  PinkLobster_PairedRecordPhase(a4)
    rts
PinkLobster_PlayAttackCueB:
    subq.w  #0x1, PinkLobster_Timer(a5)
    bpl.w  PinkLobster_ReturnWithoutPhaseTransition
    addq.w  #0x4, PinkLobster_LifecyclePhase(a5)
    move.l  #FixedPairArena_AttackCueBOwnerAnimation, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    move.l  #FixedPairArena_AttackCueBFollowerAnimation, recMappingFrame(a3)
    clr.w  recWordMappingTimer(a3)
    move.b  #0xdb, d0
    jsr  SoundCommandQueue_Enqueue.l
    move.w  #0x20, PinkLobster_Timer(a5)
    move.w  #PinkLobster_PairActive, PinkLobster_PairedRecordPhase(a4)
    cmpi.w  #RunningRank_Level5, RunningRank.w
    bpl.w  PinkLobster_FaceTargetHorizontally
    rts
PinkLobster_RecoverAttackCueB:
    subq.w  #0x1, PinkLobster_Timer(a5)
    bpl.w  PinkLobster_ReturnWithoutPhaseTransition
    move.w  #PinkLobster_Phase_SelectAttackPattern, PinkLobster_LifecyclePhase(a5)
    move.w  #0x18, PinkLobster_Timer(a5)
    clr.w  PinkLobster_PairedRecordPhase(a4)
    rts
PinkLobster_ExecuteStrike:
    subq.w  #0x1, PinkLobster_Timer(a5)
    bpl.w  PinkLobster_ReturnWithoutPhaseTransition
    addq.w  #0x4, PinkLobster_LifecyclePhase(a5)
    move.w  #RecControl_RenderMovingPacked, recRenderState(a5)
    move.w  #RecControl_RenderPacked, recRenderState(a3)
    move.l  #FixedPairArena_StrikeOwnerFrame, recMappingFrame(a5)
    move.l  #FixedPairArena_StrikeFollowerFrame, recMappingFrame(a3)
    rts
PinkLobster_AimAndResume:
    jsr  PinkLobster_AimAtTarget(pc)
    .if GH_PERF == 0
    nop
    .endif
    cmpi.w  #0xc0, d0
    bpl.w  PinkLobster_ReturnWithoutPhaseTransition
    move.w  #PinkLobster_Phase_SelectAttackPattern, PinkLobster_LifecyclePhase(a5)
    move.b  #(1<<CollisionList2Bit), recCollisionMembership(a5)
    move.w  #RecControl_RenderMovingTimedPacked, recRenderState(a5)
    move.w  #RecControl_RenderPacked|RecControl_TimedMapping, recRenderState(a3)
    clr.w  PinkLobster_PairedRecordPhase(a4)
    move.w  #0x20, PinkLobster_Timer(a5)
    move.l  #FixedPairArena_AimResumeOwnerAnimation, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    move.l  #FixedPairArena_AimResumeFollowerAnimation, recMappingFrame(a3)
    clr.w  recWordMappingTimer(a3)
    rts
PinkLobster_LaunchArc:
    subq.w  #0x1, PinkLobster_Timer(a5)
    bpl.w  PinkLobster_ReturnWithoutPhaseTransition
    addq.w  #0x4, PinkLobster_LifecyclePhase(a5)
    move.l  PinkLobster_ArcMotionX(a5), recMotionX(a5)
    move.l  PinkLobster_ArcMotionY(a5), recMotionY(a5)
    move.l  #FixedPairArena_ArcFlightOwnerAnimation, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    move.l  #FixedPairArena_ArcFlightFollowerAnimation, recMappingFrame(a3)
    clr.w  recWordMappingTimer(a3)
    rts
PinkLobster_DescendAndLand:
    addi.l  #0x5000, recMotionY(a5)
    bmi.w  PinkLobster_ReturnWithoutPhaseTransition
    cmpi.w  #0x100, recScreenY(a5)
    bmi.w  PinkLobster_ReturnWithoutPhaseTransition
    move.w  #PinkLobster_Phase_SelectAttackPattern, PinkLobster_LifecyclePhase(a5)
    clr.l  recMotionX(a5)
    clr.l  recMotionY(a5)
    move.w  #0x20, PinkLobster_Timer(a5)
    move.w  #0x100, recScreenY(a5)
    move.w  #0xc, ScreenShakeXCountdown.w
    move.l  #FixedPairArena_ArcLandingOwnerAnimation, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    move.l  #FixedPairArena_ArcLandingFollowerAnimation, recMappingFrame(a3)
    clr.w  recWordMappingTimer(a3)
    move.b  #0xd1, d0
    jmp  SoundCommandQueue_Enqueue.l
PinkLobster_CompleteTimedArc:
    subq.w  #0x1, PinkLobster_Timer(a5)
    bpl.w  PinkLobster_ReturnWithoutPhaseTransition
    move.w  #RecControl_RenderPacked, recRenderState(a5)
    move.w  #RecControl_RenderPacked, recRenderState(a3)
    move.l  #FixedPairArena_TimedArcCompleteOwnerFrame, recMappingFrame(a5)
    move.w  PinkLobster_ResumePhase(a5), PinkLobster_LifecyclePhase(a5)
    move.l  #FixedPairArena_TimedArcCompleteFollowerFrame, recMappingFrame(a3)
    rts
PinkLobster_FaceTargetPause:
    addq.w  #0x4, PinkLobster_LifecyclePhase(a5)
    move.w  #0x80, PinkLobster_Timer(a5)
    bra.w  PinkLobster_FaceTargetHorizontally
PinkLobster_HoldBeforePattern:
    subq.w  #0x1, PinkLobster_Timer(a5)
    bpl.w  PinkLobster_SpawnRisingChildEvery16Frames
    move.w  #PinkLobster_Phase_SelectAttackPattern, PinkLobster_LifecyclePhase(a5)
    move.w  #RecControl_RenderMovingTimedPacked, recRenderState(a5)
    move.w  #RecControl_RenderPacked|RecControl_TimedMapping, recRenderState(a3)
    move.l  #FixedPairArena_PatternHoldOwnerAnimation, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    move.l  #FixedPairArena_PatternHoldFollowerAnimation, recMappingFrame(a3)
    clr.w  recWordMappingTimer(a3)
    move.w  RunningRank.w, d0
    move.w  PinkLobster_PostHoldTimerByRunningRank(pc, d0.w), PinkLobster_Timer(a5)
    rts

/*
 * Indexed by RunningRank, the dynamic running-rank offset.
 */
PinkLobster_PostHoldTimerByRunningRank:
    .2byte  0x0038,0x0036,0x0034,0x002E,0x0028,0x0020,0x001E,0x001C

/*
 * Attack-entry bank.  Each routine selects a lifecycle phase and installs
 * into recState(a5) plus one mapping pointer for the owner and one for the
 * record in A3, which is what pairs them; PinkLobster_SelectAttackPattern's decision
 * tree above is the only caller of any of them.
 */
PinkLobster_BeginCloseRangeAttack:
    move.w  #PinkLobster_Phase_WaitForRankTimer10, PinkLobster_LifecyclePhase(a5)
    move.l  #FixedPairArena_CloseRangeAttackOwnerAnimation, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    move.l  #FixedPairArena_CloseRangeAttackFollowerAnimation, recMappingFrame(a3)
    clr.w  recWordMappingTimer(a3)
    move.w  #0x12, PinkLobster_Timer(a5)
    clr.l  recMotionX(a5)
    rts
PinkLobster_BeginAlternateCloseRangeAttack:
    move.w  #PinkLobster_Phase_WaitForRankTimer1C, PinkLobster_LifecyclePhase(a5)
    move.l  #FixedPairArena_AlternateCloseRangeOwnerAnimation, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    move.l  #FixedPairArena_AlternateCloseRangeFollowerAnimation, recMappingFrame(a3)
    clr.w  recWordMappingTimer(a3)
    move.w  #0x28, PinkLobster_Timer(a5)
    clr.l  recMotionX(a5)
    rts
PinkLobster_BeginLongRangeStrike:
    move.w  #PinkLobster_Phase_ExecuteStrike, PinkLobster_LifecyclePhase(a5)
    clr.b  recCollisionMembership(a5)
    move.l  #FixedPairArena_LongRangeStrikeOwnerAnimation, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    move.l  #FixedPairArena_LongRangeStrikeFollowerAnimation, recMappingFrame(a3)
    clr.w  recWordMappingTimer(a3)
    move.w  #0x12, PinkLobster_Timer(a5)
    clr.l  recMotionX(a5)
    move.w  #PinkLobster_PairActive, PinkLobster_PairedRecordPhase(a4)
    rts
PinkLobster_BeginArcLaunch:
    move.w  #PinkLobster_Phase_LaunchArc, PinkLobster_LifecyclePhase(a5)
    clr.l  recMotionX(a5)
    move.l  #FixedPairArena_ArcLaunchOrDefeatOwnerAnimation, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    move.l  #FixedPairArena_ArcLaunchFollowerAnimation, recMappingFrame(a3)
    clr.w  recWordMappingTimer(a3)
    move.w  #0x14, PinkLobster_Timer(a5)
    btst  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    beq.ps  PinkLobster_FinishArcVelocitySetup
    neg.l  PinkLobster_ArcMotionX(a5)
PinkLobster_FinishArcVelocitySetup:
    rts

/*
 * The two arc-launch entries differ only in the velocity pair they preload, and
 * the arc-launch update itself negates $4A(a5) when bit 3 of $0E(a5) says the owner
 * faces the other way.
 */
PinkLobster_BeginRisingArcLaunch:
    move.l  #0x33000, PinkLobster_ArcMotionX(a5)
    move.l  #-0x38000, PinkLobster_ArcMotionY(a5)
    bra.ps  PinkLobster_BeginArcLaunch
PinkLobster_BeginFallingArcLaunch:
    move.l  #-0x20000, PinkLobster_ArcMotionX(a5)
    move.l  #-0x44000, PinkLobster_ArcMotionY(a5)
    bra.ps  PinkLobster_BeginArcLaunch
PinkLobster_BeginTimedArcRecovery:
    move.w  #PinkLobster_Phase_FaceTargetPause, PinkLobster_ResumePhase(a5)
    bra.w  PinkLobster_BeginArcRecovery
PinkLobster_BeginArcRecovery:
    move.w  #PinkLobster_Phase_CompleteTimedArc, PinkLobster_LifecyclePhase(a5)
    clr.l  recMotionX(a5)
    move.w  #0x20, PinkLobster_Timer(a5)
    move.l  #FixedPairArena_ArcRecoveryOwnerAnimation, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    move.l  #FixedPairArena_ArcRecoveryFollowerAnimation, recMappingFrame(a3)
    clr.w  recWordMappingTimer(a3)
    rts

/*
 * Two one-instruction thunks at the very end of the range, so the fixed pair
 * arena lifecycle phases can reach both routines with a short bsr.
 */
PinkLobster_FaceTargetHorizontally:
    jmp  LinkedCombatController_FaceTargetHorizontally.l
PinkLobster_AimAtTarget:
    jmp  DeltaToNearerPlayer.l
