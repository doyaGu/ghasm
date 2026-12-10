/* MODULE OWNERSHIP */
/* @module ancient_ruins_wave_hazards $031948 $031F3A */
/* @region m68k_code WaveHazardScheduler_Update $031948 $031952 */
/* @region pointer_table WaveHazardScheduler_LifecyclePhaseTable $031952 $03195E */
/* @region m68k_code wave_hazard_scheduler_handlers $03195E $031A16 */
/* @region structured_data WaveHazardScheduler_WaveIntervalByRank $031A16 $031A26 */
/* @region m68k_code WaveHazard_NoOp_Update $031A26 $031A28 */
/* @region m68k_code WaveHazardDiagonal_Update $031A28 $031A72 */
/* @region pointer_table WaveHazardDiagonal_LifecyclePhaseTable $031A72 $031A9E */
/* @region m68k_code wave_hazard_diagonal_handlers $031A9E $031E42 */
/* @region m68k_code WaveHazardFalling_Update $031E42 $031E6E */
/* @region pointer_table WaveHazardFalling_LifecyclePhaseTable $031E6E $031E76 */
/* @region m68k_code WaveHazardFalling_Initialize $031E76 $031EE4 */
/* @region structured_data WaveHazardFalling_BounceVelocityByRandomBits $031EE4 $031EF4 */
/* @region m68k_code WaveHazardFalling_AdvanceAndBounce $031EF4 $031F3A */
/* @external AppearanceScript_BurstPal0Flicker $0563EE */
/* @external AppearanceScript_SmokePuffPal3Fast $056580 */
/* @external AwardScore $0035D6 */
/* @external FindFreeRecord_CE00 $055F6A */
/* @external FindFreeRecord_D400 $055FC0 */
/* @external MapCollision_QueryPoint $00B95A */
/* @external PackedSpriteAnimation_PackedBankA_47 $0DF4A4 */
/* @external PackedSpriteAnimation_PackedBankA_53 $0DF9C6 */
/* @external PackedSpriteAnimation_AncientRuinsWaveHazards_01 $0DFAD0 */
/* @external PackedSpriteAnimation_PackedBankA_55 $0DFB8E */
/* @external Palette_LoadStagePrimaryTriple $02A12E */
/* @external RetireNonmatchingRecordsInAllPools $02A0E0 */
/* @external SoundCommandQueue_Enqueue $003196 */
/* END MODULE OWNERSHIP */
/*
 * Ancient Ruins camera-wave set piece. The scene script constructs selector
 * $0194 in fixed record C980. This controller owns a rank-scaled falling
 * hazard stream ($019C), a timed diagonal leader ($0198), shutdown flag $8044,
 * and the stage-local A980 completion signal. Selector $0190 is an adjacent
 * no-op registry entry and carries no inferred gameplay identity.
 *
 * Scheduler and actor state machines share this owner. Allocators, child
 * effects and engine retirement remain shared interfaces; the scene sees
 * only the C980 selector and completion signal.
 */

    .section .rom.ancient_ruins_wave_hazards,"ax",@progbits

    .global WaveHazard_NoOp_Update
    .global WaveHazardScheduler_Update
    .global WaveHazardDiagonal_Update
    .global WaveHazardFalling_Update

    .extern AppearanceScript_BurstPal0Flicker
    .extern AppearanceScript_SmokePuffPal3Fast
    .extern AwardScore
    .extern FindFreeRecord_CE00
    .extern FindFreeRecord_D400
    .extern MapCollision_QueryPoint
    .extern PackedSpriteAnimation_PackedBankA_47
    .extern PackedSpriteAnimation_PackedBankA_53
    .extern PackedSpriteAnimation_AncientRuinsWaveHazards_01
    .extern PackedSpriteAnimation_PackedBankA_55
    .extern Palette_LoadStagePrimaryTriple
    .extern RetireNonmatchingRecordsInAllPools
    .extern SoundCommandQueue_Enqueue

    .include "../../gnu/game_ram.inc"
    .include "../../gnu/objects/record_fields.inc"
    .include "../../gnu/objects/selectors.inc"
    .include "../../gnu/objects/render_fields.inc"
#include "../../gnu/objects/collision_fields.inc"
    .include "../../gnu/stages/ancient_ruins.inc"
    .include "../../gnu/hardware/vdp.inc"

    .equ WaveHazardScheduler_LifecyclePhase, recState
    .equ WaveHazardScheduler_PhaseStep, RecordHandlerEntrySize
    .equ WaveHazardScheduler_ActiveLifetime, 0x0630
    .equ WaveHazardScheduler_FirstSpawnDelay, 0x0080
    .equ WaveHazardScheduler_LeaderRetryDelay, 0x0100
    .equ WaveHazardScheduler_ShutdownDelay, 0x00C0
    .equ WaveSched_JitterMask, 0x001F
    .equ WaveSched_SceneTileMask, SceneWorkspace8000+0x8A
    .equ WaveSched_ShutTileMask, VDP_TilePriority
    .equ WaveHazardScheduler_WaveLifetime, 0x4A
    .equ WaveHazardScheduler_ShutdownTimer, 0x4C
    .equ WaveHazardScheduler_HazardSpawnTimer, 0x54
    .equ WaveHazardScheduler_LeaderSpawnTimer, 0x56
    .equ WaveHazardDiagonal_LifecyclePhase, recState
    .equ WaveHazardDiagonal_PhaseStep, RecordHandlerEntrySize
    .equ WaveHazardDiagonal_PhaseTimer, 0x48
    .equ WaveHazardDiagonal_DiagonalVelocity, 0x4C
    .equ WaveDiag_DefeatScript, 0x48
    .equ WaveDiag_SmokeScript, 0x48
    .equ WaveHazardDiagonal_PhaseInitialize, 0x00
    .equ WaveHazardDiagonal_PhaseStartupDelay, 0x04
    .equ WaveDiag_PhaseClimb, 0x08
    .equ WaveDiag_PhaseTraverse, 0x0C
    .equ WaveHazardDiagonal_PhaseDiagonalArm, 0x10
    .equ WaveDiag_PhaseOutbound, 0x14
    .equ WaveDiag_PhaseReturn, 0x18
    .equ WaveHazardDiagonal_PhaseHitRecovery, 0x1C
    .equ WaveDiag_PhaseBounce, 0x20
    .equ WaveHazardDiagonal_PhaseDefeatEffect, 0x24
    .equ WaveDiag_PhaseRetreat, 0x28
    .equ WaveHazard_WaveShutdownFlag, SceneWorkspace8000+0x44
    .equ WaveSched_ShutdownOn, 1
/* Countdown loads expire on the following negative result, not at zero. */
    .equ WaveHazardDiagonal_InitialDelay, 0x0100
    .equ WaveHazardDiagonal_DiagonalArmDelay, 0x0020
    .equ WaveHazardDiagonal_DiagonalTurnDelay, 0x0010
    .equ WaveHazardDiagonal_HitRecoveryDelay, 0x0010
    .equ WaveHazardDiagonal_DefeatEffectDelay, 0x0040
    .equ WaveDiag_DefeatScore, 0x0520
    .equ WaveDiag_DefeatSound, 0x00BE
    .equ WaveDiag_SpeedStart, 0x00010000
    .equ WaveDiag_SpeedAccel, 0x00001000
    .equ WaveDiag_OutboundMax, 0x00010000
    .equ WaveDiag_ReturnMax, -0x20000
    .equ WaveDiag_ReturnDecel, 0x00002000
    .equ WaveHazardDiagonal_DiagonalTurnY, 0x00B0
    .equ WaveHazardDiagonal_RetreatExitY, 0x0080
    .equ WaveDiag_BounceMaxX, 0xFFFA
    .equ WaveHazardDiagonal_PlayfieldLeft, 0x0080
    .equ WaveHazardDiagonal_PlayfieldRight, 0x01C0
    .equ WaveHazardDiagonal_PlayfieldTop, 0x0080
    .equ WaveHazardDiagonal_PlayfieldBottom, 0x0180
    .equ WaveHazardDiagonal_OrbAttackOffsetX, 0x0018
    .equ WaveHazardDiagonal_OrbAttackOffsetY, 0x0008
    .equ WaveDiag_OrbAngleField, 0x48
    .equ WaveDiag_OrbAnglePhase, 0x0010
    .equ WaveHazardDiagonal_OrbAttackSelector, ObjectSelector_BouncingOrbAttackClearShadow
    .equ WaveDiag_OrbFrameMask, 0x007F
    .equ WaveHazardDiagonal_EffectSelector, ObjectSelector_ScriptedAppearance
    .equ WaveDiag_SmokeAppScr, AppearanceScript_SmokePuffPal3Fast
    .equ WaveDiag_DefeatAppScr, AppearanceScript_BurstPal0Flicker
    .equ WaveHazardDiagonal_EffectJitterMask, 0x001F
    .equ WaveHazardDiagonal_EffectJitterBias, 0x0010
    .equ WaveHazardFalling_LifecyclePhase, recState
    .equ WaveHazardFalling_PhaseStep, RecordHandlerEntrySize
    .equ WaveFall_BounceSample, 0x48
    .equ WaveHazardFalling_PhaseInitialize, 0x00
    .equ WaveFall_PhaseTraverse, 0x04
    .equ WaveFall_ReplaceType, ObjectSelector_ScriptedRandomBurstEmitter
    .equ WaveFall_DefeatScore, 0x0003
    .equ WaveHazardFalling_SpawnX, 0x00B0
    .equ WaveHazardFalling_SpawnY, 0x0070
    .equ WaveHazardFalling_HorizontalVelocity, 0x00018000
    .equ WaveHazardFalling_ForwardXLimit, 0x01B8
    .equ WaveHazardFalling_GroundProbeYOffset, 0x0004
    .equ WaveHazardFalling_GravityPerFrame, 0x00002000
    .equ WaveHazard_ActiveRenderState, RecControl_RenderEnabled | RecControl_PackedMapping | RecControl_TimedMapping | RecControl_ApplyMotionX | RecControl_ApplyMotionY
    .equ WaveHazard_RetiredRenderState, RecControl_Retire
    .equ WaveHazard_RenderPriority, 0x90
    .equ WaveHazardDiagonal_TileAttributes, 0x300|VDP_TilePalette1
    .equ WaveHazardDiagonal_InitialVitality, 0x0190
    .equ WaveHazardDiagonal_Damage, 0x000A
    .equ WaveHazardDiagonal_SpawnX, 0x0160
    .equ WaveHazardDiagonal_SpawnY, 0x0186
    .equ WaveHazardDiagonal_ClimbMotion, 0xFFFE0000
    .equ WaveHazardDiagonal_ClimbEndY, 0x0100
    .equ WaveHazardDiagonal_TraverseEndX, 0x0080
    .equ WaveHazardDiagonal_DiagonalStartX, 0x0080
    .equ WaveHazardDiagonal_DiagonalStartY, 0x0060
    .equ WaveDiag_FlightBounds, RecBounds(-12, 16, -8, 8)
    .equ WaveHazardDiagonal_FlightMembership, (1<<CollisionList2Bit|1<<CollisionList4Bit|1<<CollisionList6Bit)
    .equ WaveDiag_BounceBounds, RecBounds(-8, 8, -8, 8)
    .equ WaveHazardDiagonal_BounceMembership, (1<<CollisionList1Bit)
    .equ WaveDiag_BounceCollPol, CollisionPolicy_AttackTagMask
    .equ WaveHazardDiagonal_BounceMotionY, 0xFFFA0000
    .equ WaveHazardDiagonal_BounceGravity, 0x00004000
    .equ WaveHazardDiagonal_BounceMotionXStep, 0x00001000
    .equ WaveDiag_DefeatVelInt, 0x0004
    .equ WaveHazardDiagonal_SmokeJitterMask, 0x0007
    .equ WaveHazardDiagonal_SmokeJitterBias, 0x0004
    .equ WaveHazardFalling_TileAttributes, 0x0300
    .equ WaveHazardFalling_InitialVitality, 0x0004
    .equ WaveHazardFalling_Damage, 0x0002
    .equ WaveFall_SampleMask, 0x000C
    .equ WaveHazardFalling_SecondaryBounds, RecBounds(-8, 7, -8, 8)
    .equ WaveHazardFalling_PrimaryBounds, RecBounds(-12, 11, -12, 12)
    .equ WaveFall_CollMask, (1<<CollisionList2Bit|1<<CollisionList3Bit)
    .equ WaveDiag_InitAnim, PackedSpriteAnimation_PackedBankA_53
    .equ WaveDiag_ClimbAnim, PackedSpriteAnimation_PackedBankA_55
    .equ WaveDiag_TravAnim, PackedSpriteAnimation_AncientRuinsWaveHazards_01
    .equ WaveDiag_RecovAnim, PackedSpriteAnimation_PackedBankA_47
    .equ WaveFall_InitAnim, PackedSpriteAnimation_PackedBankA_47

/*
 * The $0198 record reuses +$48 by phase: the wave-spawn delay, diagonal
 * turn window, hit-recovery window, and defeat-effect lifetime all occupy the
 * same word. The same offset is an angle parameter for the emitted $01A0
 * bouncing-orb record and an appearance-script pointer for D400 effects. The
 * signed long at +$4C is a diagonal speed accumulator. Only acceleration/
 * deceleration publishes it; turn and shutdown transitions retain motion.
 */

/*
 * @input A5.l fixed C980 scheduler; phase $00/$04/$08, RunningRank $00..$0E step 2
 * @trash D0 D1 A0
 * @effect loads stage palette RAM, attempts leader/falling births, publishes
 *         shutdown and scene completion, then marks nonzero records retired
 * @note A5/SP preserved; no public CCR. Unchecked phase/rank tables. The scene
 *       writes only the selector; initialization falls through active update.
 *       Failed/occupied births consume their reload, and allocators do not
 *       clear slots. Shutdown pauses only for selector $0198 in fixed CE00.
 *       No direct hardware ports or sound queue writes.
 * @evidence Confirmed
 */
WaveHazardScheduler_Update:
    movea.w  WaveHazardScheduler_LifecyclePhase(a5), a0
    movea.l  WaveHazardScheduler_LifecyclePhaseTable(pc, a0.w), a0
    jmp  (a0)

WaveHazardScheduler_LifecyclePhaseTable:
    .4byte  WaveHazardScheduler_InitializeWave /* state $00 */
    .4byte  WaveHazardScheduler_RunActiveWave /* state $04 */
    .4byte  WaveHazardScheduler_ShutdownWave /* state $08 */

/* Initialization is active call 1: first births occur on call 129 and the
 * wave expires on call 1585. Both transitions fall through in this update. */
WaveHazardScheduler_InitializeWave:
    jsr  Palette_LoadStagePrimaryTriple.l
    addq.w  #WaveHazardScheduler_PhaseStep, WaveHazardScheduler_LifecyclePhase(a5)
    move.w  #WaveHazardScheduler_ActiveLifetime, WaveHazardScheduler_WaveLifetime(a5)
    move.w  #WaveHazardScheduler_FirstSpawnDelay, WaveHazardScheduler_HazardSpawnTimer(a5)
    move.w  #WaveHazardScheduler_FirstSpawnDelay, WaveHazardScheduler_LeaderSpawnTimer(a5)
    clr.w  WaveHazard_WaveShutdownFlag.w
WaveHazardScheduler_RunActiveWave:
    bsr.opt  WaveHazardScheduler_SpawnWaveRecords
    subq.w  #0x1, WaveHazardScheduler_WaveLifetime(a5)
    bpl.opt  WaveHazardScheduler_ReturnAfterPhaseUpdate
    addq.w  #WaveHazardScheduler_PhaseStep, WaveHazardScheduler_LifecyclePhase(a5)
    move.w  #WaveHazardScheduler_ShutdownDelay, WaveHazardScheduler_ShutdownTimer(a5)

/*
 * Fixed CE00 blocks the countdown while its selector is $0198. After 193
 * eligible calls, publish completion and mark all nonzero C980..DFA0 records,
 * fixed A800 and C800..C920 retired. This includes self, not just wave births;
 * actual slot clearing belongs to the object engine.
 */
WaveHazardScheduler_ShutdownWave:
    move.w  #WaveSched_ShutdownOn, WaveHazard_WaveShutdownFlag.w
    cmpi.w  #ObjectSelector_WaveHazardDiagonal, ObjectPoolCE00Start.w
    beq.opt  WaveHazardScheduler_ReturnAfterPhaseUpdate
    subq.w  #0x1, WaveHazardScheduler_ShutdownTimer(a5)
    bpl.opt  WaveHazardScheduler_ReturnAfterPhaseUpdate
    move.w  #0x1, AncientRuins_WaveCompletionSignal.w
    move.w  #WaveSched_ShutTileMask, WaveSched_SceneTileMask.w
    movea.w  #FixedRecordC980, a0
    moveq  #ObjectSelector_EmptyRecord, d0
    move.l  d0, d1
    jmp  RetireNonmatchingRecordsInAllPools.l
WaveHazardScheduler_ReturnAfterPhaseUpdate:
    rts

/*
 * Leader first, every 257 active calls after its first attempt. Only its
 * selector is written. Falling births clear phase but retain other fields,
 * including vitality; their interval is rank word + sampled PRNG jitter + 1.
 * Neither channel advances the PRNG or rolls back a failed reload.
 */
WaveHazardScheduler_SpawnWaveRecords:
    subq.w  #0x1, WaveHazardScheduler_LeaderSpawnTimer(a5)
    bpl.opt  WaveHazardScheduler_ProcessHazardSpawnTimer
    movea.w  #ObjectPoolCE00Start, a0
    move.w  #WaveHazardScheduler_LeaderRetryDelay, WaveHazardScheduler_LeaderSpawnTimer(a5)
    tst.w  recType(a0)
    bne.opt  WaveHazardScheduler_ProcessHazardSpawnTimer
    move.w  #ObjectSelector_WaveHazardDiagonal, recType(a0)
WaveHazardScheduler_ProcessHazardSpawnTimer:
    subq.w  #0x1, WaveHazardScheduler_HazardSpawnTimer(a5)
    bpl.opt  WaveHazardScheduler_ReturnAfterSpawnChecks
    move.w  RunningRank.w, d0
    move.w  WaveHazardScheduler_WaveIntervalByRank(pc, d0.w), WaveHazardScheduler_HazardSpawnTimer(a5)
    move.w  RandomState.w, d1
    andi.w  #WaveSched_JitterMask, d1
    add.w  d1, WaveHazardScheduler_HazardSpawnTimer(a5)
    jsr  FindFreeRecord_CE00.l
    bne.opt  WaveHazardScheduler_ReturnAfterSpawnChecks
    move.w  #ObjectSelector_WaveHazardFalling, recType(a0)
    clr.w  WaveHazardScheduler_LifecyclePhase(a0)
WaveHazardScheduler_ReturnAfterSpawnChecks:
    rts

/*
 * Eight words indexed by the running rank RunningRank: $40, $38, $30, $28, $20,
 * $20, $18, $10.
 */
WaveHazardScheduler_WaveIntervalByRank:
    .2byte  0x0040,0x0038,0x0030,0x0028,0x0020,0x0020,0x0018,0x0010
/*
 * @preserve D0 D1 D2 D3 D4 D5 D6 D7 A0 A1 A2 A3 A4 A5 A6
 * @effect no writes
 * @note SP balanced; preserves NZVC and X. Selector $0190 has no established
 *       producer; no lifecycle inferred from adjacency.
 * @evidence Confirmed
 */
WaveHazard_NoOp_Update:
    rts

/*
 * @input A5.l diagonal leader; aligned phase $00..$28, current collision/vitality
 * @trash D0 D1 D2 A0 A1
 * @effect updates movement, collision and display fields; awards BCD 520,
 *         queues defeat sound, attempts shared orb/smoke/fragment births
 * @note A5/SP preserved; no public CCR or direct hardware ports. Mutual-contact
 *       bit preempts vitality and returns after installing hit recovery.
 *       Negative vitality installs and dispatches defeat effect in this call.
 *       Terrain bounds and effect expiry restart phase zero, not retirement.
 *       Shutdown is checked only in $00/$04/$10/$14/$18; other phases continue.
 *       Children receive partial writes into uncleared allocator slots.
 * @evidence Confirmed
 */
WaveHazardDiagonal_Update:
    btst  #CollisionStatus_MutualSubjectBit, recCollisionStatus(a5)
    bne.w  WaveHazardDiagonal_EnterHitRecovery
    move.w  recVitality(a5), d0
    bpl.opt  WaveHazardDiagonal_DispatchLifecyclePhase
    move.w  #WaveHazardDiagonal_PhaseDefeatEffect, WaveHazardDiagonal_LifecyclePhase(a5)
    clr.w  recVitality(a5)
    clr.b  recCollisionMembership(a5)
    clr.w  recRenderState(a5)
    move.w  #WaveHazardDiagonal_DefeatEffectDelay, WaveHazardDiagonal_PhaseTimer(a5)
    move.l  #WaveDiag_DefeatScore, d0
    jsr  AwardScore.l
    move.b  #WaveDiag_DefeatSound, d0
    jsr  SoundCommandQueue_Enqueue.l
WaveHazardDiagonal_DispatchLifecyclePhase:
    movea.w  WaveHazardDiagonal_LifecyclePhase(a5), a0
    movea.l  WaveHazardDiagonal_LifecyclePhaseTable(pc, a0.w), a0
    jmp  (a0)

/*
 * Eleven state-table slots, each with its own phase body.  State values are
 * four-byte offsets into this table, not ordinal counters.
 */
WaveHazardDiagonal_LifecyclePhaseTable:
    .4byte  WaveHazardDiagonal_InitializeFromWaveSpawn /* state $00 */
    .4byte  WaveHazardDiagonal_WaitForStartupDelay /* state $04 */
    .4byte  WaveHazardDiagonal_ClimbAndEmitSmoke /* state $08 */
    .4byte  WaveHazardDiagonal_TraverseAndEmitSmoke /* state $0C */
    .4byte  WaveHazardDiagonal_ArmDiagonalFlight /* state $10 */
    .4byte  WaveHazardDiagonal_FlyDiagonalOutbound /* state $14 */
    .4byte  WaveHazardDiagonal_FlyDiagonalReturn /* state $18 */
    .4byte  WaveHazardDiagonal_HandleHitRecovery /* state $1C */
    .4byte  WaveHazardDiagonal_BounceFromTerrain /* state $20 */
    .4byte  WaveHazardDiagonal_PlayDefeatEffect /* state $24 */
    .4byte  WaveHazardDiagonal_RetreatAndRetire /* state $28 */

WaveHazardDiagonal_InitializeFromWaveSpawn:
    addq.w  #WaveHazardDiagonal_PhaseStep, WaveHazardDiagonal_LifecyclePhase(a5)
    move.w  #WaveHazardDiagonal_TileAttributes, recTileAttributes(a5)
    move.w  #WaveHazard_ActiveRenderState, recRenderState(a5)
    move.l  #WaveDiag_InitAnim, recMappingFrame(a5)
    move.b  #WaveHazard_RenderPriority, recRenderPriorityBucket(a5)
    clr.w  recWordMappingTimer(a5)
    clr.b  recCollisionMembership(a5)
    move.w  #WaveHazardDiagonal_InitialVitality, recVitality(a5)
    move.w  #WaveHazardDiagonal_Damage, recDamage(a5)
    move.w  #WaveHazardDiagonal_SpawnX, recScreenX(a5)
    move.w  #WaveHazardDiagonal_SpawnY, recScreenY(a5)
    clr.l  recMotionY(a5)
    clr.l  recMotionX(a5)
    move.w  #WaveHazardDiagonal_InitialDelay, WaveHazardDiagonal_PhaseTimer(a5)
    bra.w  WaveHazardDiagonal_RetireOnStageFlag
WaveHazardDiagonal_WaitForStartupDelay:
    subq.w  #0x1, WaveHazardDiagonal_PhaseTimer(a5)
    bpl.opt  WaveHazardDiagonal_StartupDelayReturn
    addq.w  #WaveHazardDiagonal_PhaseStep, WaveHazardDiagonal_LifecyclePhase(a5)
    move.l  #WaveHazardDiagonal_ClimbMotion, recMotionY(a5)
    move.l  #WaveHazardDiagonal_ClimbMotion, recMotionX(a5)
WaveHazardDiagonal_StartupDelayReturn:
    bra.w  WaveHazardDiagonal_RetireOnStageFlag
WaveHazardDiagonal_ClimbAndEmitSmoke:
    bsr.w  WaveHazardDiagonal_SpawnSmokeOnEvenFrames
    cmpi.w  #WaveHazardDiagonal_ClimbEndY, recScreenY(a5)
    bpl.opt  WaveHazardDiagonal_ClimbReturn
    addq.w  #WaveHazardDiagonal_PhaseStep, WaveHazardDiagonal_LifecyclePhase(a5)
    move.l  #WaveDiag_ClimbAnim, recMappingFrame(a5)
    move.w  #0x0, recWordMappingTimer(a5)
WaveHazardDiagonal_ClimbReturn:
    rts
WaveHazardDiagonal_TraverseAndEmitSmoke:
    bsr.w  WaveHazardDiagonal_SpawnSmokeOnEvenFrames
    cmpi.w  #WaveHazardDiagonal_TraverseEndX, recScreenX(a5)
    bpl.opt  WaveHazardDiagonal_TraverseReturn
    addq.w  #WaveHazardDiagonal_PhaseStep, WaveHazardDiagonal_LifecyclePhase(a5)
    move.l  #WaveDiag_TravAnim, recMappingFrame(a5)
    move.w  #0x0, recWordMappingTimer(a5)
    move.w  #WaveHazardDiagonal_DiagonalArmDelay, WaveHazardDiagonal_PhaseTimer(a5)
    move.w  #0x0, recScreenY(a5)
WaveHazardDiagonal_TraverseReturn:
    rts
WaveHazardDiagonal_ArmDiagonalFlight:
    subq.w  #0x1, WaveHazardDiagonal_PhaseTimer(a5)
    bpl.opt  WaveHazardDiagonal_DiagonalArmReturn
    addq.w  #WaveHazardDiagonal_PhaseStep, WaveHazardDiagonal_LifecyclePhase(a5)
    move.w  #WaveHazardDiagonal_DiagonalStartX, recScreenX(a5)
    move.w  #WaveHazardDiagonal_DiagonalStartY, recScreenY(a5)
    move.l  #WaveDiag_SpeedStart, WaveHazardDiagonal_DiagonalVelocity(a5)
    move.w  #WaveHazardDiagonal_DiagonalTurnDelay, WaveHazardDiagonal_PhaseTimer(a5)
    move.l  #WaveDiag_FlightBounds, recPrimaryBoundsLocalTop(a5)
    move.b  #WaveHazardDiagonal_FlightMembership, recCollisionMembership(a5)
WaveHazardDiagonal_DiagonalArmReturn:
    bra.w  WaveHazardDiagonal_RetireOnStageFlag

/*
 * Below Y $B0, return flight re-arms the outbound turn window with sampled
 * PRNG bits. Turning and entering retreat return before publishing velocity.
 */
WaveHazardDiagonal_FlyDiagonalOutbound:
    move.w  WaveHazard_WaveShutdownFlag.w, d0
    beq.opt  WaveHazardDiagonal_OutboundFlight
    move.w  #WaveDiag_PhaseRetreat, WaveHazardDiagonal_LifecyclePhase(a5)
    rts
WaveHazardDiagonal_OutboundFlight:
    bsr.w  WaveHazardDiagonal_SpawnSmokeOnEvenFrames
    bsr.w  WaveHazardDiagonal_SpawnOrbAttackEvery128Frames
    cmpi.w  #WaveHazardDiagonal_DiagonalTurnY, recScreenY(a5)
    bmi.w  WaveHazardDiagonal_AccelerateAlongDiagonal
    subq.w  #0x1, WaveHazardDiagonal_PhaseTimer(a5)
    bpl.w  WaveHazardDiagonal_AccelerateAlongDiagonal
    addq.w  #WaveHazardDiagonal_PhaseStep, WaveHazardDiagonal_LifecyclePhase(a5)
    rts
WaveHazardDiagonal_FlyDiagonalReturn:
    move.w  WaveHazard_WaveShutdownFlag.w, d0
    beq.opt  WaveHazardDiagonal_ReturnFlight
    move.w  #WaveDiag_PhaseRetreat, WaveHazardDiagonal_LifecyclePhase(a5)
    rts
WaveHazardDiagonal_ReturnFlight:
    bsr.w  WaveHazardDiagonal_SpawnSmokeOnEvenFrames
    bsr.w  WaveHazardDiagonal_SpawnOrbAttackEvery128Frames
    cmpi.w  #WaveHazardDiagonal_DiagonalTurnY, recScreenY(a5)
    bpl.w  WaveHazardDiagonal_DecelerateAlongDiagonal
    subq.w  #WaveHazardDiagonal_PhaseStep, WaveHazardDiagonal_LifecyclePhase(a5)
    move.w  RandomState.w, d0
    andi.w  #WaveHazardDiagonal_EffectJitterMask, d0
    addi.w  #WaveHazardDiagonal_DiagonalTurnDelay, d0
    move.w  d0, WaveHazardDiagonal_PhaseTimer(a5)
    rts
WaveHazardDiagonal_HandleHitRecovery:
    btst  #CollisionPolicy_ReceivedAttackTagBit, recCollisionPolicy(a5)
    beq.opt  WaveHazardDiagonal_HitRecoveryCountdown
    addq.w  #WaveHazardDiagonal_PhaseStep, WaveHazardDiagonal_LifecyclePhase(a5)
    move.l  #WaveDiag_BounceBounds, recSecondaryBoundsLocalTop(a5)
    move.b  #WaveHazardDiagonal_BounceMembership, recCollisionMembership(a5)
    move.b  #WaveDiag_BounceCollPol, recCollisionPolicy(a5)
    rts
WaveHazardDiagonal_HitRecoveryCountdown:
    subq.w  #0x1, WaveHazardDiagonal_PhaseTimer(a5)
    bpl.opt  WaveHazardDiagonal_HitRecoveryReturn
    move.w  #WaveHazardDiagonal_PhaseInitialize, WaveHazardDiagonal_LifecyclePhase(a5)
WaveHazardDiagonal_HitRecoveryReturn:
    rts

/*
 * Descending includes zero Y motion. Any nonzero terrain response bounces
 * to -6 before this call's +0.25 gravity; smoke still obeys even-frame gating.
 * The strict horizontal comparison steps once past -6 to -6.0625 on the
 * normal profile. Bounds below reset the actor for a fresh entrance.
 */
WaveHazardDiagonal_BounceFromTerrain:
    btst  #0x7, recMotionY(a5)
    bne.opt  WaveHazardDiagonal_ApplyBounceAcceleration
    move.w  recScreenX(a5), d0
    move.w  recScreenY(a5), d1
    jsr  MapCollision_QueryPoint.l
    beq.opt  WaveHazardDiagonal_ApplyBounceAcceleration
    move.l  #WaveHazardDiagonal_BounceMotionY, recMotionY(a5)
    bsr.w  WaveHazardDiagonal_SpawnSmokeOnEvenFrames
WaveHazardDiagonal_ApplyBounceAcceleration:
    addi.l  #WaveHazardDiagonal_BounceGravity, recMotionY(a5)
    cmpi.w  #WaveDiag_BounceMaxX, recMotionX(a5)
    bmi.w  WaveHazardDiagonal_RestartOutsidePlayfield
    subi.l  #WaveHazardDiagonal_BounceMotionXStep, recMotionX(a5)
    bra.w  WaveHazardDiagonal_RestartOutsidePlayfield
WaveHazardDiagonal_PlayDefeatEffect:
    subq.w  #0x1, WaveHazardDiagonal_PhaseTimer(a5)
    bpl.opt  WaveHazardDiagonal_DefeatEffectSpawnGate
    move.w  #WaveHazardDiagonal_PhaseInitialize, WaveHazardDiagonal_LifecyclePhase(a5)
    rts
WaveHazardDiagonal_DefeatEffectSpawnGate:
    btst  #SceneFrame_ParityBit, SceneFrameCounter_LowByte.w
    bne.opt  WaveHazardDiagonal_DefeatEffectSpawnReturn
    jsr  FindFreeRecord_D400.l
    bne.opt  WaveHazardDiagonal_DefeatEffectSpawnReturn
    move.w  #WaveHazardDiagonal_EffectSelector, recType(a0)
    move.l  #WaveDiag_DefeatAppScr, WaveDiag_DefeatScript(a0)
    move.w  recScreenX(a5), recScreenX(a0)
    move.w  recScreenY(a5), recScreenY(a0)
    move.b  RandomState.w, d0
    andi.w  #WaveHazardDiagonal_EffectJitterMask, d0
    subi.w  #WaveHazardDiagonal_EffectJitterBias, d0
    add.w  d0, recScreenX(a0)
    move.w  RandomState.w, d0
    andi.w  #WaveHazardDiagonal_EffectJitterMask, d0
    subi.w  #WaveHazardDiagonal_EffectJitterBias, d0
    add.w  d0, recScreenY(a0)
    move.w  #WaveDiag_DefeatVelInt, recMotionX(a0)
    move.w  #WaveDiag_DefeatVelInt, recMotionY(a0)
WaveHazardDiagonal_DefeatEffectSpawnReturn:
    rts
/* Retreat still emits attacks and participates in collision until retirement. */
WaveHazardDiagonal_RetreatAndRetire:
    bsr.w  WaveHazardDiagonal_SpawnSmokeOnEvenFrames
    bsr.w  WaveHazardDiagonal_SpawnOrbAttackEvery128Frames
    cmpi.w  #WaveHazardDiagonal_RetreatExitY, recScreenY(a5)
    bpl.opt  WaveHazardDiagonal_DecelerateAlongDiagonal
    move.w  #WaveHazard_RetiredRenderState, recRenderState(a5)
    rts

/*
 * Equal X/Y velocity comes from the +$4C accumulator. Return deceleration
 * tests strictly below -2, so equality steps to -2.125 before stopping on the
 * normal profile. All comparisons use native N, not a general signed clamp.
 */
WaveHazardDiagonal_AccelerateAlongDiagonal:
    btst  #0x7, WaveHazardDiagonal_DiagonalVelocity(a5)
    bne.opt  WaveHazardDiagonal_AccelerateOutboundStep
    cmpi.l  #WaveDiag_OutboundMax, WaveHazardDiagonal_DiagonalVelocity(a5)
    bpl.opt  WaveHazardDiagonal_PublishDiagonalVelocity
WaveHazardDiagonal_AccelerateOutboundStep:
    addi.l  #WaveDiag_SpeedAccel, WaveHazardDiagonal_DiagonalVelocity(a5)
WaveHazardDiagonal_PublishDiagonalVelocity:
    move.l  WaveHazardDiagonal_DiagonalVelocity(a5), recMotionX(a5)
    move.l  WaveHazardDiagonal_DiagonalVelocity(a5), recMotionY(a5)
    rts
WaveHazardDiagonal_DecelerateAlongDiagonal:
    btst  #0x7, WaveHazardDiagonal_DiagonalVelocity(a5)
    beq.opt  WaveHazardDiagonal_DecelerateReturnStep
    cmpi.l  #WaveDiag_ReturnMax, WaveHazardDiagonal_DiagonalVelocity(a5)
    bmi.opt  WaveHazardDiagonal_PublishReturnVelocity
WaveHazardDiagonal_DecelerateReturnStep:
    subi.l  #WaveDiag_ReturnDecel, WaveHazardDiagonal_DiagonalVelocity(a5)
WaveHazardDiagonal_PublishReturnVelocity:
    move.l  WaveHazardDiagonal_DiagonalVelocity(a5), recMotionX(a5)
    move.l  WaveHazardDiagonal_DiagonalVelocity(a5), recMotionY(a5)
    rts
WaveHazardDiagonal_EnterHitRecovery:
    move.l  #WaveDiag_DefeatScore, d0
    jsr  AwardScore.l
    move.w  #WaveHazardDiagonal_PhaseHitRecovery, WaveHazardDiagonal_LifecyclePhase(a5)
    move.l  #WaveDiag_RecovAnim, recMappingFrame(a5)
    move.w  #0x0, recWordMappingTimer(a5)
    move.w  #0x0, recVitality(a5)
    move.b  #CollisionMembership_None, recCollisionMembership(a5)
    move.w  #WaveHazardDiagonal_HitRecoveryDelay, WaveHazardDiagonal_PhaseTimer(a5)
    rts

/*
 * Inside means lower bounds inclusive, upper bounds exclusive on the native
 * coordinate domain. Outside resets only phase and membership; selector and
 * render state survive, so phase zero reinstalls the leader next update.
 */
WaveHazardDiagonal_RestartOutsidePlayfield:
    cmpi.w  #WaveHazardDiagonal_PlayfieldRight, recScreenX(a5)
    bpl.opt  WaveHazardDiagonal_ResetForRestart
    cmpi.w  #WaveHazardDiagonal_PlayfieldLeft, recScreenX(a5)
    bmi.opt  WaveHazardDiagonal_ResetForRestart
    cmpi.w  #WaveHazardDiagonal_PlayfieldBottom, recScreenY(a5)
    bpl.opt  WaveHazardDiagonal_ResetForRestart
    cmpi.w  #WaveHazardDiagonal_PlayfieldTop, recScreenY(a5)
    bmi.opt  WaveHazardDiagonal_ResetForRestart
    rts
WaveHazardDiagonal_ResetForRestart:
    clr.w  WaveHazardDiagonal_LifecyclePhase(a5)
    clr.b  recCollisionMembership(a5)
    rts

/*
 * Every $80 frames (the low seven frame bits all clear), put the shared
 * bouncing-orb selector $01A0 into a free CE00 pool record at offset $18,$8.
 * The value $10 written at +$48 is its angle phase, not a lifetime: the
 * dispatched BouncingOrbAttack_ClearCameraLink_Update reads it as a four-byte
 * aligned offset into long sine/cosine cycles. Phase/motion are not cleared.
 */
WaveHazardDiagonal_SpawnOrbAttackEvery128Frames:
    move.w  SceneFrameCounter.w, d0
    andi.w  #WaveDiag_OrbFrameMask, d0
    bne.opt  WaveHazardDiagonal_OrbAttackSpawnReturn
    jsr  FindFreeRecord_CE00.l
    bne.opt  WaveHazardDiagonal_OrbAttackSpawnReturn
    move.w  #WaveHazardDiagonal_OrbAttackSelector, recType(a0)
    move.w  recScreenX(a5), recScreenX(a0)
    move.w  recScreenY(a5), recScreenY(a0)
    move.w  #WaveDiag_OrbAnglePhase, WaveDiag_OrbAngleField(a0)
    addi.w  #WaveHazardDiagonal_OrbAttackOffsetX, recScreenX(a0)
    addi.w  #WaveHazardDiagonal_OrbAttackOffsetY, recScreenY(a0)
WaveHazardDiagonal_OrbAttackSpawnReturn:
    rts

/*
 * Even-frame smoke writes selector, appearance pointer and integer position
 * only. Both old motion longs and fractions survive the allocator handoff.
 */
WaveHazardDiagonal_SpawnSmokeOnEvenFrames:
    btst  #SceneFrame_ParityBit, SceneFrameCounter_LowByte.w
    bne.opt  WaveHazardDiagonal_SmokeSpawnReturn
    jsr  FindFreeRecord_D400.l
    bne.opt  WaveHazardDiagonal_SmokeSpawnReturn
    move.w  #WaveHazardDiagonal_EffectSelector, recType(a0)
    move.l  #WaveDiag_SmokeAppScr, WaveDiag_SmokeScript(a0)
    move.w  recScreenX(a5), recScreenX(a0)
    move.w  recScreenY(a5), recScreenY(a0)
    move.w  RandomState.w, d0
    andi.w  #WaveHazardDiagonal_SmokeJitterMask, d0
    addq.w  #WaveHazardDiagonal_SmokeJitterBias, d0
    add.w  d0, recScreenY(a0)
WaveHazardDiagonal_SmokeSpawnReturn:
    rts
WaveHazardDiagonal_RetireOnStageFlag:
    move.w  WaveHazard_WaveShutdownFlag.w, d0
    beq.opt  WaveHazardDiagonal_StageActiveReturn
    move.w  #WaveHazard_RetiredRenderState, recRenderState(a5)
WaveHazardDiagonal_StageActiveReturn:
    rts

/*
 * @input A5.l falling hazard; phase $00/$04, retained vitality/Y motion
 * @trash D0 D1 D2 A0 A1
 * @effect initializes traversal/bounce sample or updates gravity; negative
 *         vitality awards BCD 3 and converts to shared burst selector $0054
 * @note A5/SP preserved; no public CCR, queues or direct hardware ports.
 *       Vitality is tested before initialization; replacement begins on the
 *       next dispatch with position/Y motion retained. Initialization never
 *       writes Y motion. Terrain contact copies only the sample's high word,
 *       clears its fraction, then adds gravity. No wave-shutdown check.
 * @evidence Confirmed
 */
WaveHazardFalling_Update:
    move.w  recVitality(a5), d0
    bpl.opt  WaveHazardFalling_DispatchLifecyclePhase
    move.w  #WaveFall_ReplaceType, recType(a5)
    clr.w  WaveHazardFalling_LifecyclePhase(a5)
    clr.w  recVitality(a5)
    clr.b  recCollisionMembership(a5)
    moveq  #WaveFall_DefeatScore, d0
    jsr  AwardScore.l
    rts
WaveHazardFalling_DispatchLifecyclePhase:
    movea.w  WaveHazardFalling_LifecyclePhase(a5), a0
    movea.l  WaveHazardFalling_LifecyclePhaseTable(pc, a0.w), a0
    jmp  (a0)

WaveHazardFalling_LifecyclePhaseTable:
    .4byte  WaveHazardFalling_InitializeFromWaveSpawn /* state $00 */
    .4byte  WaveHazardFalling_AdvanceAndBounce /* state $04 */

/*
 * Store a bounce sample, not initial Y motion. A cleared slot starts with
 * zero Y motion; a reused slot keeps its previous long and position fractions.
 */
WaveHazardFalling_InitializeFromWaveSpawn:
    addq.w  #WaveHazardFalling_PhaseStep, WaveHazardFalling_LifecyclePhase(a5)
    move.w  #WaveHazardFalling_TileAttributes, recTileAttributes(a5)
    move.w  #WaveHazard_ActiveRenderState, recRenderState(a5)
    move.l  #WaveFall_InitAnim, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    move.b  #WaveHazard_RenderPriority, recRenderPriorityBucket(a5)
    move.w  #WaveHazardFalling_InitialVitality, recVitality(a5)
    move.w  #WaveHazardFalling_Damage, recDamage(a5)
    move.w  #WaveHazardFalling_SpawnX, recScreenX(a5)
    move.w  #WaveHazardFalling_SpawnY, recScreenY(a5)
    move.l  #WaveHazardFalling_HorizontalVelocity, recMotionX(a5)
    move.w  RandomState.w, d0
    andi.w  #WaveFall_SampleMask, d0
    movea.l  #WaveHazardFalling_BounceVelocityByRandomBits, a0
    move.l  (a0, d0.w), WaveFall_BounceSample(a5)
    move.l  #WaveHazardFalling_SecondaryBounds, recSecondaryBoundsLocalTop(a5)
    move.l  #WaveHazardFalling_PrimaryBounds, recPrimaryBoundsLocalTop(a5)
    move.b  #WaveFall_CollMask, recCollisionMembership(a5)
    rts

/*
 * Four 16.16 samples selected by bits 2/3 of the PRNG high word, without
 * advancing it. Bounce uses only the integer word: -1, -3, -4 or -5; stored
 * fractions are unused by this owner, but must remain in the native table.
 */
WaveHazardFalling_BounceVelocityByRandomBits:
    .4byte  0xFFFF8000 /* -0.50 pixels per frame */
    .4byte  0xFFFDC000 /* -2.25 pixels per frame */
    .4byte  0xFFFC6C00 /* -3.58 pixels per frame */
    .4byte  0xFFFBB000 /* -4.31 pixels per frame */

/*
 * At X >= $01B8, set retirement and return before gravity. Otherwise probe
 * below the record only when Y motion is nonnegative. Any terrain response
 * installs the sample's integer word with zero fraction, then adds +0.125.
 */
WaveHazardFalling_AdvanceAndBounce:
    cmpi.w  #WaveHazardFalling_ForwardXLimit, recScreenX(a5)
    bmi.opt  WaveHazardFalling_ProbeGroundBelow
    bset  #RecControl_RetireBit, recRenderState(a5)
    rts
WaveHazardFalling_ProbeGroundBelow:
    btst  #0x7, recMotionY(a5)
    bne.opt  WaveHazardFalling_ApplyGravity
    move.w  recScreenX(a5), d0
    move.w  recScreenY(a5), d1
    addq.w  #WaveHazardFalling_GroundProbeYOffset, d1
    jsr  MapCollision_QueryPoint.l
    beq.opt  WaveHazardFalling_ApplyGravity
    move.w  WaveFall_BounceSample(a5), recMotionY(a5)
    move.w  #0x0, recMotionYFraction(a5)
WaveHazardFalling_ApplyGravity:
    addi.l  #WaveHazardFalling_GravityPerFrame, recMotionY(a5)
    rts
