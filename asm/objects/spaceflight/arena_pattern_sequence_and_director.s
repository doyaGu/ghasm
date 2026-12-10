/* MODULE OWNERSHIP */
/* @module arena_pattern_sequence_and_director $04ADEE $04B282 */
/* @region m68k_code arena_pattern_sequence_emitter_update $04ADEE $04AE38 */
/* @region structured_data arena_pattern_sequence_delay_by_step $04AE38 $04AE48 */
/* @region structured_data arena_pattern_sequence_spawn_records $04AE48 $04AE88 */
/* @region m68k_code arena_pattern_director_update $04AE88 $04AED4 */
/* @region pointer_table arena_pattern_director_arena_phase_table $04AED4 $04AF28 */
/* @region m68k_code arena_pattern_director_arena_phases $04AF28 $04B050 */
/* @region structured_data arena_pattern_director_rank_spawn_cooldowns $04B050 $04B060 */
/* @region m68k_code arena_pattern_director_fan_and_body_spawn_phases $04B060 $04B19C */
/* @region structured_data arena_pattern_director_aimed_spawn_delay_by_difficulty $04B19C $04B1A4 */
/* @region m68k_code arena_pattern_director_fan_spawn_timer_and_interval $04B1A4 $04B1D0 */
/* @region structured_data arena_pattern_director_fan_spawn_interval_by_difficulty $04B1D0 $04B1D8 */
/* @region m68k_code arena_pattern_director_radial_spawn_rank_gate $04B1D8 $04B206 */
/* @region structured_data arena_pattern_director_radial_spawn_interval_by_difficulty $04B206 $04B20E */
/* @region m68k_code arena_pattern_director_body_spawn_timer $04B20E $04B246 */
/* @region structured_data arena_pattern_director_body_spawn_interval_by_rank $04B246 $04B256 */
/* @region m68k_code arena_pattern_director_paired_body_spawn $04B256 $04B282 */
/* @external AwardScore $0035D6 */
/* @external PackedSpriteFrame_ArenaPatternSequenceAndDirector_01 $0E09AE */
/* @external SceneEventTimelineController_SpawnFromRecordCB00 $0496A8 */
/* @external TargetingMath_AimAtPlayerToAngle $04C11C */
/* @external ArenaBounds_RetireOutside $04C3EA */
/* @external ProjectileFan_SpawnAimedByDifficulty $04C23C */
/* @external MovingBody_SpawnAtPointWithVelocity $04C34E */
/* @external ProjectileFan_SpawnAtAngleAndPoint $04C260 */
/* @external OrbitingEncounter_SpawnRadialChild $04BFA4 */
/* @external RadialProjectile_SpawnAimedAtPlayer $04C2B8 */
/* @external AcceleratingBurstBody_SpawnWithDefaultDelay $04C20A */
/* @external SoundCommandQueue_Enqueue $003196 */
/* END MODULE OWNERSHIP */
/*
 * $0530 runs a timed sequence of eight authored $04A4 spawn records.
 * Each $04A4 director owns a phase-selected movement and attack cadence.
 * Native WORD delays and four-WORD births select paths, not animation frames.
 * The packed body uses resident common tiles; no local upload or child cleanup.
 * Artwork identity remains bounded to this arena movement/attack role.
 */

    .section .rom.arena_pattern_sequence_and_director,"ax",@progbits

    .global ArenaPatternSequenceEmitter_Update
    .global ArenaPatternDirector_Update

    .extern AwardScore
    .extern PackedSpriteFrame_ArenaPatternSequenceAndDirector_01
    .extern SceneEventTimelineController_SpawnFromRecordCB00
    .extern TargetingMath_AimAtPlayerToAngle
    .extern ArenaBounds_RetireOutside
    .extern ProjectileFan_SpawnAimedByDifficulty
    .extern MovingBody_SpawnAtPointWithVelocity
    .extern ProjectileFan_SpawnAtAngleAndPoint
    .extern OrbitingEncounter_SpawnRadialChild
    .extern RadialProjectile_SpawnAimedAtPlayer
    .extern AcceleratingBurstBody_SpawnWithDefaultDelay
    .extern SoundCommandQueue_Enqueue

#include "../../gnu/hardware/vdp.inc"
    .include "../../gnu/game_ram.inc"
    .include "../../gnu/objects/record_fields.inc"
    .include "../../gnu/objects/selectors.inc"
    .include "../../gnu/objects/arena_pattern_sequence_fields.inc"
    .include "../../gnu/objects/render_fields.inc"
#include "../../gnu/objects/collision_fields.inc"

    .equ ArenaPatternSequenceEmitter_StopDelay, 0x7650
    .equ ArenaPatternDirector_PatternBodyMappingFrame, PackedSpriteFrame_ArenaPatternSequenceAndDirector_01
    .equ ArenaPatternDirector_StaticPackedRender, RecControl_RenderEnabled|RecControl_PackedMapping
    .equ ArenaPatternDirector_EngineMotionRender, ArenaPatternDirector_StaticPackedRender|RecControl_ApplyMotionX|RecControl_ApplyMotionY
    /* Packed pieces supply palette 3; this XOR selects palette 2. */
    .equ ArenaPatternDirector_PaletteXor, 0x2000

/* @input A5.l fixed $DFA0 $0530 sequence record with zeroed +$48/+4A
 * @trash A0 A1 D0
 * @preserve A5
 * @effect emits eight $04A4 descriptors on authored delays while the scene
 *         is before primary step $14; step $14 retires the emitter
 * @note the last delay is a stop marker after its paired record is emitted;
 *       pool failure drops that record and does not retry the sequence step.
 *       First attempt is immediate; each later gap is the preceding delay+1.
 *       Birth writes selector, integer XY and +$06 only. No queue/hardware/RNG.
 *       GP preservation excludes A0/A1/D0; CCR is not a public result.
 */
ArenaPatternSequenceEmitter_Update:
    cmpi.w  #0x14, ScenePrimarySequenceStep.w
    bmi.opt  ArenaPatternSequenceEmitter_TickSpawnSchedule
    move.w  #RecControl_Retire, recRenderState(a5)
ArenaPatternSequenceEmitter_ReturnAfterSequenceStop:
    rts
ArenaPatternSequenceEmitter_TickSpawnSchedule:
    cmpi.w  #ArenaPatternSequenceEmitter_StopDelay, ArenaPatternSequenceEmitter_SpawnTimer(a5)
    beq.opt  ArenaPatternSequenceEmitter_ReturnAfterSequenceStop
    subq.w  #0x1, ArenaPatternSequenceEmitter_SpawnTimer(a5)
    bpl.opt  ArenaPatternSequenceEmitter_ReturnAfterSequenceStop
    movea.l  #ArenaPatternSequenceEmitter_DelayByStep, a0
    move.w  ArenaPatternSequenceEmitter_SequenceOffset(a5), d0
    move.w  (a0, d0.w), ArenaPatternSequenceEmitter_SpawnTimer(a5)
    asl.w  #0x2, d0
    ext.l  d0
    addi.l  #ArenaPatternSequenceEmitter_SpawnRecords, d0
    movea.l  d0, a1
    addq.w  #0x2, ArenaPatternSequenceEmitter_SequenceOffset(a5)
    jmp  SceneEventTimelineController_SpawnFromRecordCB00.l

/* +$4A is a byte offset: 0,2,...,14. The last delay is a stop sentinel,
 * but its paired descriptor is still emitted before the next update stops.
 */
ArenaPatternSequenceEmitter_DelayByStep:
    .2byte  0x0060,0x0080,0x00C0,0x0080,0x00A0,0x0080,0x00C0,ArenaPatternSequenceEmitter_StopDelay
/* Eight 8-byte descriptors: selector, X, Y, initial lifecycle phase.
 * SceneEventTimelineController_SpawnFromRecordCB00 consumes one per step.
 */
ArenaPatternSequenceEmitter_SpawnRecords:
    .2byte  ObjectSelector_ArenaPatternDirector,0x0071,0x00AC,ArenaPatternDirector_Entry_RightThenRise
    .2byte  ObjectSelector_ArenaPatternDirector,0x01CF,0x00F8,ArenaPatternDirector_Entry_LeftThenWait
    .2byte  ObjectSelector_ArenaPatternDirector,0x01A0,0x0088,ArenaPatternDirector_Entry_DescendingFan
    .2byte  ObjectSelector_ArenaPatternDirector,0x0071,0x0138,ArenaPatternDirector_Entry_RightBodies
    .2byte  ObjectSelector_ArenaPatternDirector,0x0120,0x0088,ArenaPatternDirector_Entry_DescendThenWait
    .2byte  ObjectSelector_ArenaPatternDirector,0x01CF,0x00A0,ArenaPatternDirector_Entry_LeftRadial
    .2byte  ObjectSelector_ArenaPatternDirector,0x0071,0x012E,ArenaPatternDirector_Entry_RightRadial
    .2byte  ObjectSelector_ArenaPatternDirector,0x01CF,0x0100,ArenaPatternDirector_Entry_PairedBodies

/* @input A5.l $04A4 director; +$06 contains the descriptor's initial phase
 * @input phase +$04 is a valid LONG-table byte offset $00..$50;
 *        difficulty/rank are even WORD offsets $00..$06/$00..$0E
 * @trash A0 A1 A2 D0 D1 D2 D3 D4 D5 D6 D7
 * @preserve A3 A4 A5 A6
 * @effect phase $00 installs render/collision resources, then the selected
 *         path drives aimed, fan, radial, and moving-body spawn cadences
 * @note phase runs before vitality/cull; phase zero installs vitality 345.
 *       Negative vitality awards BCD 5000, attempts a fan and converts to
 *       $0054, disabling membership and full motion but retaining position,
 *       render and other collision fields. Queues BE; no cull on that path.
 *       Attacks consume reloads on pool failure. CE radial/C7 body sounds also
 *       survive failure. No direct hardware write/RNG advance or CCR result.
 */
ArenaPatternDirector_Update:
    bsr.opt  ArenaPatternDirector_DispatchArenaPhase
    tst.w  recVitality(a5)
    bpl.w  ArenaBounds_RetireOutside
    move.l  #0x5000, d0 /* 5,000 pts (BCD) */
    jsr  AwardScore.l
    move.w  recScreenX(a5), d6
    move.w  recScreenY(a5), d7
    bsr.w  ProjectileFan_SpawnAimedByDifficulty
    move.w  #ObjectSelector_ScriptedRandomBurstEmitter, recType(a5)
    clr.w  ArenaPatternDirector_ArenaPhase(a5)
    clr.b  recCollisionMembership(a5)
    clr.l  recMotionX(a5)
    clr.l  recMotionY(a5)
    move.b  #0xbe, d0
    jmp  SoundCommandQueue_Enqueue.l
ArenaPatternDirector_DispatchArenaPhase:
    movea.w  ArenaPatternDirector_ArenaPhase(a5), a0
    movea.l  ArenaPatternDirector_ArenaPhaseTable(pc, a0.w), a0
    jmp  (a0)

ArenaPatternDirector_ArenaPhaseTable:
    .4byte  ArenaPatternDirector_InitializePatternRecord /* phase $00 */
    .4byte  ArenaPatternDirector_MoveLeftEntryAndSpawnFans /* phase $04 */
    .4byte  ArenaPatternDirector_MoveUpAndSpawnBodyPair /* phase $08 */
    .4byte  ArenaPatternDirector_AdvanceIntoCenterLane /* phase $0C */
    .4byte  ArenaPatternDirector_MoveToCenterline /* phase $10 */
    .4byte  ArenaPatternDirector_SweepVerticallyAndSpawnBodies /* phase $14 */
    .4byte  ArenaPatternDirector_ExitLeftOnEngineMotion /* phase $18 */
    .4byte  ArenaPatternDirector_MoveLeftPatternSegment /* phase $1C */
    .4byte  ArenaPatternDirector_MoveRightAndRise /* phase $20 */
    .4byte  ArenaPatternDirector_ApproachLeftwardWait /* phase $24 */
    .4byte  ArenaPatternDirector_WaitAndDoubleTickAimedTimer /* phase $28 */
    .4byte  ArenaPatternDirector_ExitLeftward /* phase $2C */
    .4byte  ArenaPatternDirector_DescendPatternSegment /* phase $30 */
    .4byte  ArenaPatternDirector_WaitAndDoubleTickAimedTimer /* phase $34 */
    .4byte  ArenaPatternDirector_MoveRightPatternSegment /* phase $38 */
    .4byte  ArenaPatternDirector_DescendForFanSpawn /* phase $3C */
    .4byte  ArenaPatternDirector_MoveLeftThenDescendRadial /* phase $40 */
    .4byte  ArenaPatternDirector_DescendRadialPhase /* phase $44 */
    .4byte  ArenaPatternDirector_MoveRightThenWaitRadial /* phase $48 */
    .4byte  ArenaPatternDirector_WaitThenExitLeftRadial /* phase $4C */
    .4byte  ArenaPatternDirector_ExitRightwardAndSpawnBody /* phase $50 */

ArenaPatternDirector_InitializePatternRecord:
    /* CB00 birth retained phase/fractions/motion. Install display/contact,
     * then run the selected path next update; motion stays disabled until $0C.
     */
    move.w  ArenaPatternDirector_InitialLifecyclePhase(a5), ArenaPatternDirector_ArenaPhase(a5)
    move.w  #ArenaPatternDirector_StaticPackedRender, recRenderState(a5)
    move.w  #VDP_TilePriority, recTileAttributes(a5)
    move.l  #ArenaPatternDirector_PatternBodyMappingFrame, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    move.b  #0x7c, recRenderPriorityBucket(a5)
    move.b  #(1<<CollisionList2Bit|1<<CollisionList3Bit), recCollisionMembership(a5)
    move.b  #CollisionPolicy_AttackTagMask, recCollisionPolicy(a5)
    move.l  #RecBounds(-16, 16, -16, 16), recSecondaryBoundsLocalTop(a5)
    move.l  #RecBounds(-14, 14, -14, 14), recPrimaryBoundsLocalTop(a5)
    move.w  #0x159, recVitality(a5)
    move.w  #0x1e, recDamage(a5)
    move.w  #0x40, ArenaPatternDirector_SpawnTimer(a5)
    clr.w  ArenaPatternDirector_MovementTimer(a5)
ArenaPatternDirector_ReturnAfterLifecyclePhase:
    rts
ArenaPatternDirector_MoveLeftEntryAndSpawnFans:
    subi.l  #0xd000, recScreenX(a5)
    cmpi.w  #0xc0, recScreenX(a5)
    bpl.w  ArenaPatternDirector_TickFanSpawnTimer
    rts
ArenaPatternDirector_DescendForFanSpawn:
    addi.l  #0xa000, recScreenY(a5)
    cmpi.w  #0xa0, recScreenY(a5)
    bpl.w  ArenaPatternDirector_TickFanSpawnTimer
    rts
ArenaPatternDirector_MoveUpAndSpawnBodyPair:
    cmpi.w  #0x140, recScreenX(a5)
    bmi.opt  ArenaPatternDirector_MoveUpAndSpawn
    subi.l  #0x4000, recScreenX(a5)
    bra.w  ArenaPatternDirector_SpawnPairedAcceleratingBurstBodies
ArenaPatternDirector_MoveUpAndSpawn:
    subi.l  #0xc000, recScreenY(a5)
    bra.w  ArenaPatternDirector_SpawnPairedAcceleratingBurstBodies
ArenaPatternDirector_AdvanceIntoCenterLane:
    /* Enable engine XY integration from the next frame; retain full Y motion. */
    addq.w  #0x4, ArenaPatternDirector_ArenaPhase(a5)
    move.w  #(VDP_TilePriority|ArenaPatternDirector_PaletteXor|(1<<VDP_TileHFlipBit)), recTileAttributes(a5)
    move.l  #0x8000, recMotionX(a5)
    move.w  #ArenaPatternDirector_EngineMotionRender, recRenderState(a5)
    rts
ArenaPatternDirector_MoveToCenterline:
    cmpi.w  #0x9c, recScreenX(a5)
    bmi.opt  ArenaPatternDirector_ReturnWhileEnteringCenter
    addq.w  #0x4, ArenaPatternDirector_ArenaPhase(a5)
    clr.l  recMotionX(a5)
    /* Integer-half writes deliberately retain the fractional Y velocity. */
    move.w  #0xffff, recMotionY(a5)
    move.w  #0x200, ArenaPatternDirector_MovementTimer(a5)
ArenaPatternDirector_ReturnWhileEnteringCenter:
    rts
ArenaPatternDirector_SweepVerticallyAndSpawnBodies:
    subq.w  #0x1, ArenaPatternDirector_MovementTimer(a5)
    bpl.opt  ArenaPatternDirector_UpdateTimedBodySpawns
    addq.w  #0x4, ArenaPatternDirector_ArenaPhase(a5)
    move.l  #-0xc000, recMotionX(a5)
    clr.l  recMotionY(a5)
ArenaPatternDirector_ExitLeftOnEngineMotion:
    rts
ArenaPatternDirector_UpdateTimedBodySpawns:
    bsr.w  ArenaPatternDirector_SpawnBodyWhenTimerExpires
    btst  #0x7, recMotionY(a5)
    bne.opt  ArenaPatternDirector_CheckUpperVerticalLimit
    cmpi.w  #0x140, recScreenY(a5)
    bmi.opt  ArenaPatternDirector_ReturnAfterVerticalLimitCheck
    move.w  #0xffff, recMotionY(a5)
    rts
ArenaPatternDirector_CheckUpperVerticalLimit:
    cmpi.w  #0xb0, recScreenY(a5)
    bpl.opt  ArenaPatternDirector_ReturnAfterVerticalLimitCheck
    move.w  #0x1, recMotionY(a5)
ArenaPatternDirector_ReturnAfterVerticalLimitCheck:
    rts

/* Same rank curve as body cadence; no source-closed consumer roots this copy. */
ArenaPatternDirector_RankCooldownWords:
    .2byte  0x0060,0x005E,0x005A,0x0054,0x0050,0x0044,0x0034,0x0020

ArenaPatternDirector_ExitRightwardAndSpawnBody:
    move.w  #(VDP_TilePriority|ArenaPatternDirector_PaletteXor|(1<<VDP_TileHFlipBit)), recTileAttributes(a5)
    addi.l  #0xa000, recScreenX(a5)
    bra.w  ArenaPatternDirector_SpawnBodyWhenTimerExpires
ArenaPatternDirector_MoveLeftPatternSegment:
    subi.l  #0xc000, recScreenX(a5)
    cmpi.w  #0xc0, recScreenX(a5)
    bpl.w  ArenaPatternDirector_TickAimedChildSpawnTimer
ArenaPatternDirector_ReturnAfterPathMotion:
    rts
ArenaPatternDirector_MoveRightAndRise:
    move.w  #(VDP_TilePriority|(1<<VDP_TileHFlipBit)), recTileAttributes(a5)
    cmpi.w  #0x100, recScreenX(a5)
    bpl.opt  ArenaPatternDirector_MoveUpAfterRightBoundary
    addi.l  #0xa000, recScreenX(a5)
    bra.w  ArenaPatternDirector_TickAimedChildSpawnTimer
ArenaPatternDirector_MoveUpAfterRightBoundary:
    subi.l  #0x8000, recScreenY(a5)
    bra.w  ArenaPatternDirector_TickAimedChildSpawnTimer
ArenaPatternDirector_ApproachLeftwardWait:
    subi.l  #0xe000, recScreenX(a5)
    cmpi.w  #0x120, recScreenX(a5)
    bpl.w  ArenaPatternDirector_TickAimedChildSpawnTimer
    addq.w  #0x4, ArenaPatternDirector_ArenaPhase(a5)
    move.w  #0x80, ArenaPatternDirector_MovementTimer(a5)
    rts
ArenaPatternDirector_WaitAndDoubleTickAimedTimer:
    /* Nonexpired wait calls tick +$48 twice. The phase-advance call ticks once
     * without checking spawn expiry; this is not a regular one-tick cadence.
     */
    subq.w  #0x1, ArenaPatternDirector_SpawnTimer(a5)
    subq.w  #0x1, ArenaPatternDirector_MovementTimer(a5)
    bpl.w  ArenaPatternDirector_TickAimedChildSpawnTimer
    addq.w  #0x4, ArenaPatternDirector_ArenaPhase(a5)
    rts
ArenaPatternDirector_ExitLeftward:
    subi.l  #0xa000, recScreenX(a5)
    bra.w  ArenaPatternDirector_TickAimedChildSpawnTimer
ArenaPatternDirector_DescendPatternSegment:
    addi.l  #0xc800, recScreenY(a5)
    cmpi.w  #0xec, recScreenY(a5)
    bmi.opt  ArenaPatternDirector_TickAimedChildSpawnTimer
    addq.w  #0x4, ArenaPatternDirector_ArenaPhase(a5)
    move.w  #0xc0, ArenaPatternDirector_MovementTimer(a5)
    rts
ArenaPatternDirector_MoveRightPatternSegment:
    addi.l  #0x8000, recScreenX(a5)
    bra.opt  ArenaPatternDirector_TickAimedChildSpawnTimer
ArenaPatternDirector_MoveLeftThenDescendRadial:
    move.w  #(VDP_TilePriority|ArenaPatternDirector_PaletteXor), recTileAttributes(a5)
    subi.l  #0xf200, recScreenX(a5)
    cmpi.w  #0xac, recScreenX(a5)
    bpl.w  ArenaPatternDirector_TickRadialSpawnTimer
    addq.w  #0x4, ArenaPatternDirector_ArenaPhase(a5)
    rts
ArenaPatternDirector_DescendRadialPhase:
    /* Rank below 8 pauses the attack clock, not the descent. */
    addi.l  #0xc000, recScreenY(a5)
    cmpi.w  #RunningRank_Level4, RunningRank.w
    bmi.w  ArenaPatternDirector_ReturnAfterPathMotion
    bra.w  ArenaPatternDirector_TickRadialSpawnTimer
ArenaPatternDirector_MoveRightThenWaitRadial:
    move.w  #(VDP_TilePriority|ArenaPatternDirector_PaletteXor), recTileAttributes(a5)
    addi.l  #0x8000, recScreenX(a5)
    cmpi.w  #0x120, recScreenX(a5)
    bmi.opt  ArenaPatternDirector_CheckRankBeforeRadialSpawn
    addq.w  #0x4, ArenaPatternDirector_ArenaPhase(a5)
    move.w  #0xb0, ArenaPatternDirector_MovementTimer(a5)
    rts
ArenaPatternDirector_WaitThenExitLeftRadial:
    /* Expired +$4A keeps counting down: every negative result also moves X.
     * No phase advance or timer saturation; normal arena cull ends this path.
     */
    subq.w  #0x1, ArenaPatternDirector_MovementTimer(a5)
    bpl.opt  ArenaPatternDirector_TickRadialSpawnTimer
    subi.l  #0xc000, recScreenX(a5)
    bra.opt  ArenaPatternDirector_TickRadialSpawnTimer
ArenaPatternDirector_TickAimedChildSpawnTimer:
    subq.w  #0x1, ArenaPatternDirector_SpawnTimer(a5)
    bpl.w  ArenaPatternDirector_ReturnAfterLifecyclePhase
    movea.l  #ArenaPatternDirector_AimedSpawnDelayByDifficulty, a0
    move.w  DifficultySetting.w, d0
    move.w  (a0, d0.w), ArenaPatternDirector_SpawnTimer(a5)
    bra.w  RadialProjectile_SpawnAimedAtPlayer

/*
 * Easy/Normal/Hard/Expert byte offsets 0/2/4/6. Reloads count to underflow;
 * ordinary eligible-call intervals are 49/41/37/33; waits tick twice per call.
 */
ArenaPatternDirector_AimedSpawnDelayByDifficulty:
    .2byte  0x0030,0x0028,0x0024,0x0020

ArenaPatternDirector_TickFanSpawnTimer:
    subq.w  #0x1, ArenaPatternDirector_SpawnTimer(a5)
    bpl.w  ArenaPatternDirector_ReturnAfterLifecyclePhase
    movea.l  #ArenaPatternDirector_FanSpawnIntervalByDifficulty, a0
    move.w  DifficultySetting.w, d0
    move.w  (a0, d0.w), ArenaPatternDirector_SpawnTimer(a5)
    move.w  #0x100, d5
    move.w  recScreenX(a5), d6
    move.w  recScreenY(a5), d7
    subi.w  #0x10, d6
    bra.w  ProjectileFan_SpawnAtAngleAndPoint

/*
 * Difficulty reloads: fan attempts 65/53/45/41 eligible calls apart.
 */
ArenaPatternDirector_FanSpawnIntervalByDifficulty:
    .2byte  0x0040,0x0034,0x002C,0x0028

ArenaPatternDirector_CheckRankBeforeRadialSpawn:
    cmpi.w  #RunningRank_Level3, RunningRank.w
    bmi.w  ArenaPatternDirector_ReturnAfterPathMotion
ArenaPatternDirector_TickRadialSpawnTimer:
    subq.w  #0x1, ArenaPatternDirector_SpawnTimer(a5)
    bpl.w  ArenaPatternDirector_ReturnAfterLifecyclePhase
    movea.l  #ArenaPatternDirector_RadialSpawnIntervalByDifficulty, a0
    move.w  DifficultySetting.w, d0
    move.w  (a0, d0.w), ArenaPatternDirector_SpawnTimer(a5)
    bsr.w  TargetingMath_AimAtPlayerToAngle
    move.w  d7, ArenaPatternDirector_AimAngle(a5)
    bra.w  OrbitingEncounter_SpawnRadialChild

/*
 * Difficulty reloads: radial attempts 67/57/49/45 eligible calls apart.
 */
ArenaPatternDirector_RadialSpawnIntervalByDifficulty:
    .2byte  0x0042,0x0038,0x0030,0x002C

ArenaPatternDirector_SpawnBodyWhenTimerExpires:
    subq.w  #0x1, ArenaPatternDirector_SpawnTimer(a5)
    bpl.w  ArenaPatternDirector_ReturnAfterLifecyclePhase
    movea.l  #ArenaPatternDirector_BodySpawnIntervalByRank, a0
    move.w  RunningRank.w, d0
    move.w  (a0, d0.w), ArenaPatternDirector_SpawnTimer(a5)
    move.l  #0x84000, d5
    move.w  recScreenX(a5), d6
    move.w  recScreenY(a5), d7
    addi.w  #0x18, d6
    move.b  #0xc7, d0
    jsr  SoundCommandQueue_Enqueue.l
    bra.w  MovingBody_SpawnAtPointWithVelocity

/*
 * RunningRank byte offsets 0/2/.../14. Body intervals 97/95/91/85/81/69/53/33.
 */
ArenaPatternDirector_BodySpawnIntervalByRank:
    .2byte  0x0060,0x005E,0x005A,0x0054,0x0050,0x0044,0x0034,0x0020

ArenaPatternDirector_SpawnPairedAcceleratingBurstBodies:
    subq.w  #0x1, ArenaPatternDirector_SpawnTimer(a5)
    bpl.w  ArenaPatternDirector_ReturnAfterLifecyclePhase
    move.w  #0x60, ArenaPatternDirector_SpawnTimer(a5)
    /* -1 is the full LONG $FFFFFFFF: X speed -1/65536, acceleration -3/8.
     * Y speeds are -/+9/8. Each birth has default delay 32; first failure
     * does not cancel the second attempt, and no spawn sound is queued here.
     */
    moveq  #-1, d3
    move.l  #0xfffee000, d4
    move.l  #0xffffa000, d5
    moveq  #0, d6
    bsr.w  AcceleratingBurstBody_SpawnWithDefaultDelay
    move.l  #0x12000, d4
    bra.w  AcceleratingBurstBody_SpawnWithDefaultDelay
