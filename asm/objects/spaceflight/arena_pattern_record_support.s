/* MODULE OWNERSHIP */
/* @module arena_pattern_record_support $04C11C $04C4A6 */
/* @region m68k_code arena_pattern_record_support $04C11C $04C4A6 */
/* @external Angle_FromDeltaXY $003202 */
/* @external Angle_QuantizeD2To16 $02A252 */
/* @external AppearanceScript_BurstPal0Flicker $0563EE */
/* @external FindFreeRecord_D400 $055FC0 */
/* @external PackedSpriteFrame_SharedPackedTiming_01 $0E09C6 */
/* @external PickTargetPlayerByFrameBit $029E9C */
/* @external SoundCommandQueue_Enqueue $003196 */
/* @external SpawnRecordFromD400AtOffset $056AF4 */
/* @external SineTable $02977C */
/* @external CosineTable $0297FC */
/* END MODULE OWNERSHIP */
/*
 * Shared arena attack services: aim, partial birth, resident presentation and
 * cull/appearance handoff. Callers own the attack clock and child lifecycle.
 * Q14 sine/cosine produce speed 2 radial shots or speed 1 contact shots;
 * the bouncing-orb constructor instead stores a LONG-cycle byte index.
 * All entries preserve A5 and balance SP. D400 searches D400..DE20 without
 * clearing slots; retained fields are part of each constructor's contract.
 * No graphics upload, direct hardware write or RNG advance. Only defeat
 * conversion queues sound BE. Artwork identities remain structural.
 */

    .section .rom.arena_pattern_record_support,"ax",@progbits

    .global TargetingMath_AimAtPlayerToAngle
    .global DifficultyProjectile_SpawnAimedShotOnExpert
    .global AimedProjectile_Allocate
    .global OrbitingEncounter_InitializeCompanionRecord
    .global OrbitingBank_ReturnAfterSpawnAttempt
    .global DifficultyProjectile_SpawnAimedShotOnHardOrExpert
    .global DifficultyProjectile_SpawnAimedShotAtPlayer
    .global RadialProjectile_SpawnEightShotRing
    .global RadialProjectile_SpawnSixteenShotRing
    .global AcceleratingBurstBody_SpawnWithDefaultDelay
    .global AcceleratingBurstBody_SpawnFromRegisters
    .global ProjectileFan_SpawnAimedByDifficulty
    .global ProjectileFan_SpawnAtAngleAndPoint
    .global RadialProjectile_SpawnAimedAtPlayer
    .global MovingBody_SpawnAtPointWithVelocity
    .global MovingBody_InitializeInPlaceWithVelocity
    .global TwoFrameAnimation_Update
    .global DefeatTransition_ConvertToAnimationWrapper
    .global ArenaBounds_RetireOutside
    .global RecordLifecycle_RetireCurrent
    .global AimedProjectile_AimAtPlayer
    .global AimedProjectile_InitializeAtAngle

    .extern Angle_FromDeltaXY
    .extern Angle_QuantizeD2To16
    .extern AppearanceScript_BurstPal0Flicker
    .extern FindFreeRecord_D400
    .extern PackedSpriteFrame_SharedPackedTiming_01
    .extern PickTargetPlayerByFrameBit
    .extern SoundCommandQueue_Enqueue
    .extern SpawnRecordFromD400AtOffset
    .extern SineTable
    .extern CosineTable

    .include "../../gnu/game_ram.inc"
    .include "../../gnu/objects/record_fields.inc"
    .include "../../gnu/objects/render_fields.inc"
#include "../../gnu/objects/collision_fields.inc"
    .include "../../gnu/objects/selectors.inc"
    .include "../../gnu/objects/arena_orbit_fields.inc"
    .include "../../gnu/objects/scene_projectile_fields.inc"
    .include "../../gnu/objects/appearance_record_fields.inc"
    .include "../../gnu/hardware/vdp.inc"
    .include "../../gnu/trig_wave.inc"

    .equ MovingBody_SpawnMappingFrame, PackedSpriteFrame_SharedPackedTiming_01
    .equ ArenaBounds_MinX, 0x70
    .equ ArenaBounds_MaxX, 0x1D0
    .equ ArenaBounds_MinY, 0x88
    .equ ArenaBounds_MaxY, 0x1B0

/* @input A5.l source object record
 * @output D2.w even trig-table angle index ($000-$1FE) toward selected player
 * @output D7.w same angle index for orbit callers
 * @effect chooses target via the frame-bit player selector
 * @note picker fallback need not name a living player; CCR from final angle
 *       MOVE has N=V=C=0 and Z iff angle zero; X is from angle calculation
 *       D7's high word survives. D2/D7 are fine indices, not the rounded
 *       multiples of $10 used by the aimed-shot constructors. No RAM writes.
 * @trash A0 D0 D1
 */
TargetingMath_AimAtPlayerToAngle:
    jsr  PickTargetPlayerByFrameBit.l
    move.w  recScreenX(a0), d0
    move.w  recScreenY(a0), d1
    sub.w  recScreenX(a5), d0
    sub.w  recScreenY(a5), d1
    jsr  Angle_FromDeltaXY.l
    asr.w  #0x7, d2
    andi.w  #0x1fe, d2
    move.w  d2, d7
    rts
/*
 * Initialize the caller-supplied A0 record as the orbiting type-$0010 child and
 * retain its address in the parent at $4E.
 * @input A0.l caller-owned child record
 * @input A5.l parent record
 * @effect stamps child selector/render/priority and parent word pointer only;
 *         child position, motion, phase, display payload and contact survive
 * @note preserves all GP registers; NZ from the stored low word of A0,
 *       V/C clear, X unchanged. This single-sprite child does not integrate
 *       motion; the parent supplies its later coordinates and display payload.
 * @preserve A0 A5
 */
OrbitingEncounter_InitializeCompanionRecord:
    move.w  #ObjectSelector_InactiveRecord, recType(a0)
    move.w  #RecControl_RenderEnabled, recRenderState(a0)
    move.b  #0xb8, recRenderPriorityBucket(a0)
    move.w  a0, OrbitingParent_ChildRecord(a5)
/* Shared tail-return target for callers that skip a spawn attempt.
 * @note CCR unchanged
 * @effect none
 * @preserve D0 D1 D2 D3 D4 D5 D6 D7 A0 A1 A2 A3 A4 A5 A6
 */
OrbitingBank_ReturnAfterSpawnAttempt:
    rts

/*
 * DifficultySetting uses the even values 0/2/4/6.  These two wrappers share
 * one aimed-shot body: the first enables it on Hard and Expert, while the
 * second enables it only on Expert.
 * @input A5.l firing record
 * @note CCR.Z=1 only when a base-velocity orb attack was spawned
 *       Suppressed native 0/2 settings preserve GP/X, NZVC=$9. Tests use N,
 *       not N xor V; arbitrary difficulty words are outside the caller domain.
 * @effect conditionally spawns from D400; no slot leaves the record unchanged
 * @trash A0 D0 D1 D2 D4 D5 D6 D7
 */
DifficultyProjectile_SpawnAimedShotOnHardOrExpert:
    cmpi.w  #Difficulty_Hard, DifficultySetting.w
    bpl.opt  DifficultyProjectile_SpawnAimedShotAtPlayer
    rts
/* @input A5.l firing record
 * @note suppressed native 0/2/4 settings preserve GP/X, NZVC=$9;
 *       otherwise Z=1 only if a shot spawned
 * @effect attempts one base-velocity orb attack only on Expert
 * @trash A0 D0 D1 D2 D4 D5 D6 D7
 */
DifficultyProjectile_SpawnAimedShotOnExpert:
    cmpi.w  #Difficulty_Expert, DifficultySetting.w
    bmi.opt  OrbitingBank_ReturnAfterSpawnAttempt
/* @input A5.l firing record
 * @note direct entry has no difficulty gate; Z=1 only if a shot spawned.
 *       The rounded short-table angle is divided by four into the orb's
 *       LONG-cycle index $00..$7C (step four), not a 16.16 velocity.
 *       Birth writes selector, integer XY and angle only; all other fields
 *       survive. D5/D6 become integer Y/X on success, remain zero on failure.
 * @effect attempts one aimed base-velocity orb attack from D400
 * @trash A0 D0 D1 D2 D4 D5 D6 D7
 */
DifficultyProjectile_SpawnAimedShotAtPlayer:
    jsr  PickTargetPlayerByFrameBit.l
    move.w  recScreenX(a0), d0
    move.w  recScreenY(a0), d1
    sub.w  recScreenX(a5), d0
    sub.w  recScreenY(a5), d1
    jsr  Angle_FromDeltaXY.l
    jsr  Angle_QuantizeD2To16.l
    asr.w  #0x2, d0
    andi.w  #0x7c, d0
    move.w  d0, d7
    move.w  #ObjectSelector_BouncingOrbAttackBaseVelocity, d4
    moveq  #0, d5
    moveq  #0, d6
    jmp  SpawnRecordFromD400AtOffset.l
/* @input A5.l source object record
 * @note CCR.Z=1 only if all eight attempts allocated a record
 * @effect attempts up to eight radial projectiles at $40 angular intervals;
 *         stops on D400 failure without rolling back prior shots
 * @note samples RandomState without advancing it; D6/D7 remain integer XY.
 *       Full output leaves D4.w=$FFFF; first failure leaves its prior value.
 * @trash A0 A1 A2 D0 D1 D2 D4 D5 D6 D7
 */
RadialProjectile_SpawnEightShotRing:
    move.w  RandomState.w, d5
    andi.w  #0x1e0, d5
    move.w  recScreenX(a5), d6
    move.w  recScreenY(a5), d7
    bsr.w  RadialProjectile_SpawnAtAngle
    bne.opt  RadialProjectile_SpawnEightShotRing_Return
    move.w  #0x6, d4
RadialProjectile_SpawnEightShotRing_Loop:
    addi.w  #0x40, d5
    andi.w  #TrigWave_OffsetMask, d5
    bsr.w  RadialProjectile_SpawnUsingTrigTables
    bne.opt  RadialProjectile_SpawnEightShotRing_Return
    dbra  d4, RadialProjectile_SpawnEightShotRing_Loop
RadialProjectile_SpawnEightShotRing_Return:
    rts

/* @input A5.l source object record
 * @note CCR.Z=1 only if all sixteen attempts allocated a record
 * @effect attempts up to sixteen radial projectiles at $20 angular intervals;
 *         stops on D400 failure without rolling back prior shots
 * @note samples RandomState without advancing it; D6/D7 remain integer XY.
 *       Full output leaves D4.w=$FFFF; first failure leaves its prior value.
 * @trash A0 A1 A2 D0 D1 D2 D4 D5 D6 D7
 */
RadialProjectile_SpawnSixteenShotRing:
    move.w  RandomState.w, d5
    andi.w  #0x1f0, d5
    move.w  recScreenX(a5), d6
    move.w  recScreenY(a5), d7
    bsr.w  RadialProjectile_SpawnAtAngle
    bne.opt  RadialProjectile_SpawnSixteenShotRing_Return
    move.w  #0xe, d4
RadialProjectile_SpawnSixteenShotRing_Loop:
    addi.w  #0x20, d5
    andi.w  #TrigWave_OffsetMask, d5
    bsr.w  RadialProjectile_SpawnUsingTrigTables
    bne.opt  RadialProjectile_SpawnSixteenShotRing_Return
    dbra  d4, RadialProjectile_SpawnSixteenShotRing_Loop
RadialProjectile_SpawnSixteenShotRing_Return:
    rts

/*
 * Birth supplies full initial motion and full LONG acceleration, with startup
 * delay 32. Phase, fractions, vitality/contact and unrelated fields survive.
 * @input A5.l firing record
 * @input D3.l horizontal motion
 * @input D4.l vertical motion
 * @input D5.l horizontal acceleration
 * @input D6.l vertical acceleration
 * @note supplies startup delay 32; D3-D6 remain live for a second shot
 * @effect allocates and initializes one type-$04B0 body if a slot exists
 * @note D7.l=32 even on failure; D3-D6 and input X survive.
 *       Success CCR.N/Z follows parent integer Y, V/C clear; full pool has
 *       Z=0 and N from the final occupied selector, so Z is not success.
 * @trash A0 D0 D7
 */
AcceleratingBurstBody_SpawnWithDefaultDelay:
    moveq  #32, d7
/* @input A5.l firing record
 * @input D3.l horizontal motion
 * @input D4.l vertical motion
 * @input D5.l horizontal acceleration
 * @input D6.l vertical acceleration
 * @input D7.w startup delay
 * @effect partial $04B0 birth: full XY motion, full accelerations, delay WORD
 *         and parent integer XY. Phase/fractions/vitality/contact survive.
 * @note all D3-D7 bits and input X survive. Success CCR.N/Z follows parent
 *       integer Y, V/C clear; full pool returns Z=0. No sound or display install.
 * @trash A0 D0
 */
AcceleratingBurstBody_SpawnFromRegisters:
    jsr  FindFreeRecord_D400.l
    bne.opt  AcceleratingBurstBody_Spawn_Return
    move.w  #ObjectSelector_AcceleratingBurstBody, recType(a0)
    move.l  d3, recMotionX(a0)
    move.l  d4, recMotionY(a0)
    move.l  d5, AcceleratingBurstBody_AccelerationX(a0)
    move.l  d6, AcceleratingBurstBody_AccelerationY(a0)
    move.w  d7, AcceleratingBurstBody_StartupDelay(a0)
    move.w  recScreenX(a5), recScreenX(a0)
    move.w  recScreenY(a5), recScreenY(a0)
AcceleratingBurstBody_Spawn_Return:
    rts

/*
 * Aim a spread of RadialProjectile bodies at the selected player. The
 * DifficultySetting word, not player count, selects one shot at Easy,
 * three at Normal, and five at Hard/Expert. Each pair has its own threshold.
 * @input A5.l firing record for SpawnAimedByDifficulty
 * @input D6.w shot origin X
 * @input D7.w shot origin Y
 * @effect attempts the difficulty-selected fan from D400, stops on failure;
 *         partial output remains and no spawn count/CCR status is promised
 * @note D6/D7 retain the caller-supplied spawn point
 *       Aim uses A5, not that point. The resulting angle is rounded to $10.
 * @trash A0 A1 A2 D0 D1 D2 D5
 */
ProjectileFan_SpawnAimedByDifficulty:
    jsr  PickTargetPlayerByFrameBit.l
    move.w  recScreenX(a0), d0
    move.w  recScreenY(a0), d1
    sub.w  recScreenX(a5), d0
    sub.w  recScreenY(a5), d1
    jsr  Angle_FromDeltaXY.l
    jsr  Angle_QuantizeD2To16.l
    move.w  d0, d5
/* @input D5.w initial even trig-table byte index $000..$1FE
 * @input D6.w shot origin X
 * @input D7.w shot origin Y
 * @effect attempts a one-, three-, or five-shot fan by difficulty from D400;
 *         stops on failure and retains any earlier shots
 * @note no CCR/spawn-count status; D6/D7 preserve the caller's origin
 *       Order is base, -$30, +$30, -$60, +$60. Earlier output remains on
 *       failure; D5 is not restored. No queue or RNG write.
 * @trash A0 A1 A2 D0 D1 D2 D5
 */
ProjectileFan_SpawnAtAngleAndPoint:
    bsr.opt  RadialProjectile_SpawnAtAngle
    bne.opt  ProjectileFan_SpawnAtAngleAndPoint_Return
    tst.w  DifficultySetting.w
    beq.opt  ProjectileFan_SpawnAtAngleAndPoint_Return
    subi.w  #0x30, d5
    andi.w  #TrigWave_OffsetMask, d5
    bsr.opt  RadialProjectile_SpawnUsingTrigTables
    bne.opt  ProjectileFan_SpawnAtAngleAndPoint_Return
    addi.w  #0x60, d5
    andi.w  #TrigWave_OffsetMask, d5
    bsr.opt  RadialProjectile_SpawnUsingTrigTables
    bne.opt  ProjectileFan_SpawnAtAngleAndPoint_Return
    cmpi.w  #Difficulty_Hard, DifficultySetting.w
    bmi.opt  ProjectileFan_SpawnAtAngleAndPoint_Return
    subi.w  #0x90, d5
    andi.w  #TrigWave_OffsetMask, d5
    bsr.opt  RadialProjectile_SpawnUsingTrigTables
    bne.opt  ProjectileFan_SpawnAtAngleAndPoint_Return
    addi.w  #0xc0, d5
    andi.w  #TrigWave_OffsetMask, d5
    bsr.opt  RadialProjectile_SpawnUsingTrigTables
ProjectileFan_SpawnAtAngleAndPoint_Return:
    rts
/* @input A5.l firing record
 * @note rounded $10-step angle; CCR.Z=1 if allocated, Z=0 if D400 is full.
 *       Position fractions/unused fields survive; no sound or RNG write.
 * @effect selects a player, uses the source position, and attempts one
 *         type-$04A8 radial projectile
 * @trash A0 A1 A2 D0 D1 D2 D5 D6 D7
 */
RadialProjectile_SpawnAimedAtPlayer:
    jsr  PickTargetPlayerByFrameBit.l
    move.w  recScreenX(a0), d0
    move.w  recScreenY(a0), d1
    sub.w  recScreenX(a5), d0
    sub.w  recScreenY(a5), d1
    jsr  Angle_FromDeltaXY.l
    jsr  Angle_QuantizeD2To16.l
    move.w  d0, d5
    move.w  recScreenX(a5), d6
    move.w  recScreenY(a5), d7
/*
 * Load the standard sine/cosine tables, then spawn a RadialProjectile at D6/D7 with
 * angle D5.
 */
RadialProjectile_SpawnAtAngle:
    movea.l  #SineTable, a1
    movea.l  #CosineTable, a2
/*
 * Allocate a RadialProjectile at D6/D7 and derive its 16.16 velocity from angle D5
 * through the caller-supplied trig tables A1/A2.
 * @input D5.w even trig-table byte index $000..$1FE
 * @input D6.w origin X
 * @input D7.w origin Y
 * @input A1.l sine table
 * @input A2.l cosine table
 * @note success D0.l=0, NZVC=$4, X from final cosine shift; full pool
 *       D0.w=last occupied selector, NZVC=$0/$8, X unchanged by the search.
 * @trash A0 D0 D1 D2
 * @effect initializes a single-sprite $04A8 record at speed 2, with damage 6
 *         and integer XY. Retains phase/fractions/tile/vitality/status/policy;
 *         its update copies the C980 pulse tile word without owner validation.
 */
RadialProjectile_SpawnUsingTrigTables:
    jsr  FindFreeRecord_D400.l
    bne.opt  RadialProjectile_Spawn_Return
    move.w  #ObjectSelector_RadialProjectile, recType(a0)
    move.w  #(RecControl_RenderEnabled|RecControl_ApplyMotionX|RecControl_ApplyMotionY), recRenderState(a0)
    move.w  #SingleSprite_Size8x8, recSingleSpriteSizeAndLink(a0)
    move.w  #SingleSprite_Center8x8, recSingleSpriteOffsets(a0)
    move.b  #0x80, recRenderPriorityBucket(a0)
    move.b  #(1<<CollisionList3Bit), recCollisionMembership(a0)
    move.l  #RecBounds(-1, 1, -1, 1), recSecondaryBoundsLocalTop(a0)
    move.w  #0x6, recDamage(a0)
    move.w  d6, recScreenX(a0)
    move.w  d7, recScreenY(a0)
    move.w  (a1, d5.w), d1
    move.w  (a2, d5.w), d2
    ext.l  d1
    ext.l  d2
    asl.l  #0x3, d1
    asl.l  #0x3, d2
    move.l  d1, recMotionY(a0)
    move.l  d2, recMotionX(a0)
    moveq  #0, d0
RadialProjectile_Spawn_Return:
    rts

/*
 * Passive $0010 packed body: the registry does no local update; shared X
 * integration and extended cull carry it. The in-place entry also releases a
 * TimedReleaseProjectile without allocating. Its retained Y motion is disabled.
 * @input D5.l horizontal 16.16 motion
 * @input D6.w spawn X
 * @input D7.w spawn Y
 * @effect allocates and configures one $0010 moving body if D400 has a slot
 * @note success CCR.N/Z follows D5.l, V/C clear, X unchanged; failure returns
 *       Z=0 from the occupied selector. No allocation status in CCR or sound.
 * @trash A0 D0
 */
MovingBody_SpawnAtPointWithVelocity:
    jsr  FindFreeRecord_D400.l
    bne.opt  MovingBody_Spawn_Return
/* @input A0.l caller-owned destination record
 * @input D5.l horizontal 16.16 motion
 * @input D6.w spawn X
 * @input D7.w spawn Y
 * @effect installs resident packed frame/contact/damage, integer XY and full
 *         X motion. Keeps phase, fractions, Y motion, vitality and status.
 * @note preserves every GP register and X; NZ from D5.l, V/C clear. Engine
 *       motion starts at the next pre-update motion pass, not inside this entry.
 * @preserve A0 D5 D6 D7
 */
MovingBody_InitializeInPlaceWithVelocity:
    move.w  #ObjectSelector_InactiveRecord, recType(a0)
    move.w  #(RecControl_RenderEnabled|RecControl_PackedMapping|RecControl_ApplyMotionX|RecControl_CullOutsideExtendedBounds), recRenderState(a0)
    move.w  #VDP_TilePriority|VDP_TilePalette3, recTileAttributes(a0)
    move.l  #MovingBody_SpawnMappingFrame, recMappingFrame(a0)
    move.b  #0x80, recRenderPriorityBucket(a0)
    move.b  #(1<<CollisionList3Bit), recCollisionMembership(a0)
    move.l  #RecBounds(-1, 1, -14, 14), recSecondaryBoundsLocalTop(a0)
    move.b  #CollisionPolicy_AttackTagMask, recCollisionPolicy(a0)
    move.w  #0x2, recDamage(a0)
    move.w  d6, recScreenX(a0)
    move.w  d7, recScreenY(a0)
    move.l  d5, recMotionX(a0)
MovingBody_Spawn_Return:
    rts
/* @input A5.l current record
 * @effect alternates tile attributes every eight scene frames ($A6B5/$A6BE);
 *         3x3 callers use TileSetA's first two nine-tile pages, no upload here
 * @note preserves all data and address registers
 *       Bit 3 selects the page; only tile attributes change. X unchanged,
 *       NZVC=$8 from either negative tile word, not animation completion.
 * @preserve A5
 */
TwoFrameAnimation_Update:
    btst  #SceneFrame_8FrameToggleBit, SceneFrameCounter_LowByte.w
    bne.opt  TwoFrameAnimation_UseAlternateFrame
    move.w  #0x6B5|VDP_TilePriority|VDP_TilePalette1, recTileAttributes(a5)
    rts
TwoFrameAnimation_UseAlternateFrame:
    move.w  #0x6BE|VDP_TilePriority|VDP_TilePalette1, recTileAttributes(a5)
    rts
/*
 * Convert $0448/$0450/$0480/$0508 to $044C. Hard/Expert first attempt a base
 * orb; failure does not cancel conversion. Caller supplies final-frame +$5C.
 * @input A5.l current object record
 * @effect sets selector/phase/script and disables membership, enables X motion,
 *         queues BE. Keeps full motion/render/payload and other collision fields.
 * @note CCR reflects sound enqueue, not whether an aimed shot was allocated
 * @trash A0 D0 D1 D2 D4 D5 D6 D7
 */
DefeatTransition_ConvertToAnimationWrapper:
    cmpi.w  #Difficulty_Hard, DifficultySetting.w
    bmi.opt  DefeatTransition_ApplyAnimationWrapperConversion
    bsr.w  DifficultyProjectile_SpawnAimedShotAtPlayer
DefeatTransition_ApplyAnimationWrapperConversion:
    move.w  #ObjectSelector_AnimationRetireWrapper, recType(a5)
    move.l  #AppearanceScript_BurstPal0Flicker, AppearanceRecord_ScriptCursor(a5)
    clr.w  AppearanceRecord_LifecyclePhase(a5)
    clr.b  recCollisionMembership(a5)
    bset  #RecControl_ApplyMotionXBit, recRenderState(a5)
    move.b  #0xbe, d0
    jmp  SoundCommandQueue_Enqueue.l
/* @input A5.l current record
 * @effect marks render state $1000 outside X [$70,$1D0), Y [$88,$1B0);
 *         the caller remains responsible for the rest of its update
 * @note preserves all data and address registers; CCR is not a cull status
 *       Bounds use subtraction N, not signed N xor V, outside normal screen
 *       coordinates. Retirement changes only render, not selector or membership.
 * @preserve A5
 */
ArenaBounds_RetireOutside:
    cmpi.w  #ArenaBounds_MinY, recScreenY(a5)
    bmi.opt  RecordLifecycle_RetireCurrent
    cmpi.w  #ArenaBounds_MaxY, recScreenY(a5)
    bpl.opt  RecordLifecycle_RetireCurrent
    cmpi.w  #ArenaBounds_MinX, recScreenX(a5)
    bmi.opt  RecordLifecycle_RetireCurrent
    cmpi.w  #ArenaBounds_MaxX, recScreenX(a5)
    bpl.opt  RecordLifecycle_RetireCurrent
    rts
/* @input A5.l current record
 * @effect sets render state $1000 for later object-engine retirement
 * @note preserves all data and address registers
 *       NZVC=$0, X unchanged. Does not clear the record or any child pointer.
 * @preserve A5
 */
RecordLifecycle_RetireCurrent:
    move.w  #RecControl_Retire, recRenderState(a5)
    rts
/*
 * $0460 contact shot: allocate and aim, aim into A6, or initialize A6 with a
 * supplied angle. Native spread callers use the last two entries with A6=A5
 * as well as fresh D400/CE00 children; no entry clears the destination first.
 * @input A5.l firing record
 * @output A6.l allocated destination on success only
 * @effect allocates and configures a type-$0460 body at the source position;
 *         no slot leaves all records unchanged
 * @note success has no stable CCR indicator because final coordinate writes
 *       replace the allocator's condition codes. Failure leaves A6 unchanged;
 *       success overwrites it and D0.w becomes the rounded angle, not a status.
 * @trash A0 A1 D0 D1 D2
 */
AimedProjectile_Allocate:
    jsr  FindFreeRecord_D400.l
    bne.opt  AimedProjectile_InitializeAtAngle_Return
    movea.w  a0, a6
/* @input A5.l firing record
 * @input A6.l caller-owned destination
 * @output D0.w quantized angle toward the selected player
 * @effect configures the destination in place as a type-$0460 body
 * @trash A0 A1 D1 D2
 * @note D0.w is a rounded $10-step index. A5/A6 remain stable even for A6=A5;
 *       CCR is the initializer's final position write, not target validity.
 */
AimedProjectile_AimAtPlayer:
    jsr  PickTargetPlayerByFrameBit.l
    move.w  recScreenX(a0), d0
    move.w  recScreenY(a0), d1
    sub.w  recScreenX(a5), d0
    sub.w  recScreenY(a5), d1
    jsr  Angle_FromDeltaXY.l
    jsr  Angle_QuantizeD2To16.l
/* @input A5.l firing record
 * @input A6.l caller-owned destination
 * @input D0.w even trig-table byte index $000..$1FE
 * @output D0.l input retained in full for callers building a spread
 * @effect configures the destination as a speed-1, damage-10 single-sprite
 *         $0460 body at parent integer XY. Update later supplies its tile word.
 * @note leaves phase, fractions, render priority and collision status/policy;
 *       plus vitality/tile attributes. Final Y MOVE supplies N/Z, V/C clear;
 *       X is the sign of the cosine sample. No queue/RNG writes.
 * @trash A0 A1 D1 D2
 */
AimedProjectile_InitializeAtAngle:
    movea.l  #SineTable, a0
    movea.l  #CosineTable, a1
    move.w  (a0, d0.w), d1
    move.w  (a1, d0.w), d2
    ext.l  d1
    ext.l  d2
    asl.l  #0x2, d1
    asl.l  #0x2, d2
    move.l  d1, recMotionY(a6)
    move.l  d2, recMotionX(a6)
    move.w  #ObjectSelector_CollisionMarkedProjectile, recType(a6)
    move.w  #(RecControl_RenderEnabled|RecControl_ApplyMotionX|RecControl_ApplyMotionY), recRenderState(a6)
    move.w  #SingleSprite_Size8x8, recSingleSpriteSizeAndLink(a6)
    move.w  #SingleSprite_Center8x8, recSingleSpriteOffsets(a6)
    move.b  #(1<<CollisionList3Bit), recCollisionMembership(a6)
    move.l  #RecBounds(-1, 1, -1, 1), recSecondaryBoundsLocalTop(a6)
    move.w  #0xa, recDamage(a6)
    move.w  recScreenX(a5), recScreenX(a6)
    move.w  recScreenY(a5), recScreenY(a6)
AimedProjectile_InitializeAtAngle_Return:
    rts
