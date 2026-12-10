/* MODULE OWNERSHIP */
/* @module shared_math_and_object_support $029466 $02A3C4 */
/* @region m68k_code radial_burst_spawner_update $029466 $0295C4 */
/* @region structured_data linescroll_bandoffsets $0295C4 $0295D0 */
/* @region m68k_code rank_updatefromsetting $0295D0 $0296A4 */
/* @region structured_data ranktargetbysetting $0296A4 $0296BC */
/* @region m68k_code anglefromrecordtorecord $0296BC $02977C */
/* @region structured_data sinetable $02977C $0299FE */
/* @region m68k_code debug_mover_and_map_collision_settlement $0299FE $029C08 */
/* @region pointer_table mapcollision_sloperesponsetable16 $029C08 $029C48 */
/* @region m68k_code mapcollision_probedownwardslope $029C48 $029CB8 */
/* @region pointer_table mapcollision_sloperesponsetable8 $029CB8 $029CD8 */
/* @region m68k_code map_collision_slope_cases $029CD8 $02A17C */
/* @region pointer_table stageprimarytripletable $02A17C $02A198 */
/* @region palette shared_primary_palette_triples $02A198 $02A1C2 */
/* @region m68k_code palette_loadstagesecondarytriplefromd0 $02A1C2 $02A1F4 */
/* @region pointer_table stagesecondarytripletable $02A1F4 $02A210 */
/* @region palette shared_secondary_palette_triples $02A210 $02A22E */
/* @region m68k_code angle_quantizers_and_shared_helpers $02A22E $02A3B4 */
/* @region structured_data spawnvelocitybycolumn $02A3B4 $02A3C4 */
/* @external Angle_FromDeltaXY $003202 */
/* @external AppearanceScript_BurstPal0Flicker $0563EE */
/* @external AppearanceScript_SparkPal0Fade $056450 */
/* @external AppearanceScript_ImpactFlashPal0 $0565D4 */
/* @external FindFreeRecord_D400 $055FC0 */
/* @external MapCollision_QueryPointPreserveCoordinates $00B94A */
/* @external PaletteFade_SetTargetAndStep $00369E */
/* @external PlayerAuxiliaryRecordPool_FindFree $0189C6 */
/* @external SoundCommandQueue_Enqueue $003196 */
/* END MODULE OWNERSHIP */
/*
 * Shared object services: vitality-adjusted rank, motion-wave lookup building,
 * 8-pixel map responses, player target policies, palette triples and retirement.
 * MotionWave builds angle-indexed actor/formation samples, not screen scrolling.
 * Bravoo Man, Valvalion and the articulated giant Soldier share its single
 * scene-local workspace. Services do not form a single state machine.
 *
 * Two registry handlers live here: $025C radial burst and $0378 pad-controlled
 * walker. The latter's installation route is unknown. Three private entries
 * (record-to-record angle, pad mover and fade-target advancement) have no rooted
 * static caller; their local contracts do not claim an active scene identity.
 * All entries preserve A5. Hardware output is deferred to renderer, palette and
 * sound consumers; these services only change records, RAM or the sound queue.
 */

    .section .rom.shared_math_and_object_support,"ax",@progbits

    .global Rank_UpdateFromSetting
    .global MotionWave_Begin
    .global MotionWave_BuildNextChunk
    .global SineTable
    .global CosineTable
    .global MapCollision_SettleOnGround
    .global MapCollision_SettleOnGroundAtYOffset
    .global MapCollision_SettleSideEdges
    .global MapCollision_SettleSideEdgesAtYOffset
    .global MapCollision_SettleVerticalAtMinus16
    .global MapCollision_SettleVerticalAtMinus30
    .global MapCollision_SettleVerticalAtPlus16
    .global MapCollision_SettleVerticalAtYOffset
    .global MapCollision_ProbeDownwardSlope
    .global PickTargetPlayerByFrameBit
    .global PickTargetPlayerByRecordAddress
    .global DeltaToNearerPlayer
    .global PickTargetPlayerByVitality
    .global RetireNonmatchingRecordsInAllPools
    .global Palette_LoadStagePrimaryTriple
    .global Palette_LoadPrimaryTripleFromOffsetD0
    .global Palette_WritePrimaryTripleFromA0
    .global Palette_LoadDefaultSecondaryTriple
    .global Palette_LoadStageSecondaryTriple
    .global Palette_WriteSecondaryTripleFromA0
    .global Angle_QuantizeD2To64
    .global Angle_QuantizeReducedD2To64
    .global Angle_QuantizeD2To32
    .global Angle_QuantizeD2To16
    .global RequestSoundCAEveryEighthFrame
    .global RequestSoundBEEveryEighthFrame
    .global RequestSoundC6EveryEighthFrame
    .global SceneTiming_CompareRankSpeedPlusFramePhaseToRandomByte
    .global SceneWorkspace8000_ClearWithD7
    .global SpawnVelocityScriptAppearance_WithScript0563EE
    .global SpawnVelocityScriptAppearance_WithScript056450
    .global RadialBurstSpawner_Update
    .global PadControlledGroundWalker_Update
    .global PaletteTriple_Primary_CarrierHit
    .global PaletteTriple_Primary_BravooMan
    .global PaletteTriple_Secondary_CarrierDefeated

    .extern Angle_FromDeltaXY
    .extern AppearanceScript_BurstPal0Flicker
    .extern AppearanceScript_SparkPal0Fade
    .extern AppearanceScript_ImpactFlashPal0
    .extern FindFreeRecord_D400
    .extern MapCollision_QueryPointPreserveCoordinates
    .if GH_OPTIMIZE
    .extern MapCollision_FlipTransformTable
    .endif
    .extern PaletteFade_SetTargetAndStep
    .extern PlayerAuxiliaryRecordPool_FindFree
    .extern SoundCommandQueue_Enqueue

    .include "../gnu/shared_routines.inc"

    .include "../gnu/hardware/input.inc"
    .include "../gnu/game_ram.inc"
    .include "../gnu/trig_wave.inc"
    .include "../gnu/objects/record_fields.inc"
    .include "../gnu/objects/selectors.inc"
    .include "../gnu/objects/render_fields.inc"
#include "../gnu/objects/collision_fields.inc"

    .include "../gnu/objects/appearance_record_fields.inc"
    .include "../gnu/objects/effect_fields.inc"
    .include "../gnu/hardware/vdp.inc"

/* A5 = $025C record. Seven Force installs integer position and even sine index
 * at +$56. Phase 0 becomes 4 before allocation: failure leaves motion untouched
 * and is not retried. Success emits a $01E4 child (script 0565D4) at sin/cos<<3
 * and installs parent motion at sin/cos<<6, all signed 16.16.
 * Phase 4 retires outside X [$80,$240); within that interval collision bit 4
 * or Y outside [$A8,$150) retires and emits up to six script-0563EE particles.
 * Horizontal retirement leaves collision membership intact; burst clears it.
 * Partial allocation failure keeps emitted children. No full clear or direct
 * motion integration.
 * @input A5.l radial-burst record; zero state initializes, any nonzero runs active
 * @input RadialBurstSpawner_SpawnAngle.w even sine byte index $000..$1FE
 * @trash D0-D3 D6-D7 A0-A3
 * @effect Publishes parent sprite/motion fields and partial D400 children;
 *         active exits set retirement, burst exit also clears collision membership.
 * @note A5 and other GP preserved; CCR/X path-dependent, balanced stack.
 *       No hardware write or queue submission; allocation failure keeps prior births.
 */
RadialBurstSpawner_Update:
    move.w  recState(a5), d0
    bne.w  RadialBurstSpawner_UpdateActiveState
    addq.w  #0x4, recState(a5)
    move.w  #RecControl_RenderMoving, recRenderState(a5)
    move.w  #0x4B5|VDP_TilePalette3, recTileAttributes(a5)
    move.w  #SingleSprite_Size16x16, recSingleSpriteSizeAndLink(a5)
    move.w  #SingleSprite_Center16x16, recSingleSpriteXOffset(a5)
    move.b  #(1<<CollisionList3Bit), recCollisionMembership(a5)
    move.l  #RecBounds(-4, 4, -4, 4), recSecondaryBoundsLocalTop(a5)
    move.w  #0x4, recDamage(a5)
    movea.l  #SineTable, a0
    movea.l  #CosineTable, a1
    move.w  RadialBurstSpawner_SpawnAngle(a5), d0
    move.w  (a0, d0.w), d1
    move.w  (a1, d0.w), d2
    ext.l  d1
    ext.l  d2
    jsr  FindFreeRecord_D400.l
    bne.w  RadialBurstSpawner_Return
    move.w  #ObjectSelector_RenderOverrideScriptAppearance, recType(a0)
    move.l  #AppearanceScript_ImpactFlashPal0, AppearanceRecord_ScriptCursor(a0)
    move.w  #RecControl_RenderMoving, RenderOverrideRecord_RenderState(a0)
    move.w  recScreenX(a5), recScreenX(a0)
    move.w  recScreenY(a5), recScreenY(a0)
    asl.l  #0x3, d1
    asl.l  #0x3, d2
    move.l  d1, recMotionY(a0)
    move.l  d2, recMotionX(a0)
    asl.l  #0x3, d1
    asl.l  #0x3, d2
    move.l  d1, recMotionY(a5)
    move.l  d2, recMotionX(a5)
    rts
RadialBurstSpawner_UpdateActiveState:
    cmpi.w  #0x80, recScreenX(a5)
    bmi.w  RadialBurstSpawner_RetireOutsideHorizontalBounds
    cmpi.w  #0x240, recScreenX(a5)
    bpl.w  RadialBurstSpawner_RetireOutsideHorizontalBounds
    btst  #CollisionStatus_Damage3TargetBit, recCollisionStatus(a5)
    bne.opt  RadialBurstSpawner_BeginBurst
    cmpi.w  #0x150, recScreenY(a5)
    bpl.opt  RadialBurstSpawner_BeginBurst
    cmpi.w  #0xa8, recScreenY(a5)
    bpl.w  RadialBurstSpawner_Return
RadialBurstSpawner_BeginBurst:
    move.w  #RecControl_Retire, recRenderState(a5)
    move.b  #CollisionMembership_None, recCollisionMembership(a5)
    moveq  #0, d6
    move.w  #0x5, d7
    movea.l  #RadialBurst_ParticleAngles, a1
    movea.l  #SineTable, a2
    movea.l  #CosineTable, a3
    move.l  #0xffff8000, d3
    cmpi.w  #0x100, recScreenY(a5)
    bpl.opt  RadialBurstSpawner_SpawnParticleLoop
    move.l  #0x8000, d3
RadialBurstSpawner_SpawnParticleLoop:
    jsr  FindFreeRecord_D400.l
    bne.opt  RadialBurstSpawner_Return
    move.w  #ObjectSelector_RenderOverrideScriptAppearance, recType(a0)
    move.w  #RecControl_RenderMoving, RenderOverrideRecord_RenderState(a0)
    move.l  #AppearanceScript_BurstPal0Flicker, AppearanceRecord_ScriptCursor(a0)
    move.w  recScreenX(a5), recScreenX(a0)
    move.w  recScreenY(a5), recScreenY(a0)
    move.w  (a1, d6.w), d0
    move.w  (a2, d0.w), d1
    move.w  (a3, d0.w), d2
    ext.l  d1
    ext.l  d2
    asl.l  #0x2, d1
    asl.l  #0x2, d2
    add.l  d3, d1
    subi.l  #0x20000, d2
    move.l  d1, recMotionY(a0)
    move.l  d2, recMotionX(a0)
    addq.w  #0x2, d6
    dbra  d7, RadialBurstSpawner_SpawnParticleLoop
RadialBurstSpawner_Return:
    rts
RadialBurstSpawner_RetireOutsideHorizontalBounds:
    move.w  #RecControl_Retire, recRenderState(a5)
    rts

/* Six even sine/cosine byte indices. Particle motion is Y=(sin<<2)+($8000
 * if parent Y<$100 else -$8000), X=(cos<<2)-$20000, in signed 16.16. */
RadialBurst_ParticleAngles:
    .2byte  0x0000,0x0058,0x00A8,0x0100,0x0158,0x01A8

/*
 * DifficultySetting = 0/2/4/6; RunningRank is an even word in 0..$E.
 * First step rank by two toward the vitality-adjusted target, then clamp it
 * to [setting base, min(base+4,$E)]. A lower rank jumps directly to the base.
 * Setting 6 pins rank to $E after the vitality pass and RETURNS WITHOUT
 * refreshing RunningRankSpeed. Other settings publish the selected speed.
 * GH_FIX_EXPERT_RANK publishes Expert's speed too.
 * No table checks.
 * @input DifficultySetting.w $00/$02/$04/$06; RunningRank.w even $00..$0E
 * @input ActivePlayerMask.b and bounded nonnegative active-player vitality
 * @trash D0-D2 A0
 * @effect Steps/clamps RunningRank; publishes RunningRankSpeed except at setting 6.
 * @note Other GP preserved. CCR is the final word MOVE (speed or $E), not a
 *       change/result flag; X is path-dependent. No hardware or queue writes.
 */
Rank_UpdateFromSetting:
    bsr.opt  Rank_UpdateFromPlayerVitality
    move.w  DifficultySetting.w, d0
    cmpi.w  #Difficulty_Expert, d0
    beq.opt  Rank_ForceExpertMaximum
    movea.l  #RankTargetBySetting, a0
    move.w  (a0, d0.w), d0
    cmp.w  RunningRank.w, d0
    beq.opt  Rank_PublishSpeedValue
    bmi.opt  Rank_ApplyDownwardHysteresis
    move.w  d0, RunningRank.w
    bra.opt  Rank_PublishSpeedValue
Rank_ApplyDownwardHysteresis:
    addq.w  #0x4, d0
    cmpi.w  #0x10, d0
    bmi.opt  Rank_ClampAdjustedTarget
    move.w  #0xe, d0
Rank_ClampAdjustedTarget:
    cmp.w  RunningRank.w, d0
    beq.opt  Rank_PublishSpeedValue
    bpl.opt  Rank_PublishSpeedValue
    move.w  d0, RunningRank.w
Rank_PublishSpeedValue:
    move.w  RunningRank.w, d0
    movea.l  #RankSpeedValue, a0
    move.w  (a0, d0.w), RunningRankSpeed.w
    rts
Rank_ForceExpertMaximum:
    move.w  #RunningRank_Max, RunningRank.w
    .if GH_FIX_EXPERT_RANK
    /* Fix: publish Expert's speed ($3F) like every other level. The original
     * returned here, so Expert kept a zero enemy reaction bonus. */
    bra.s  Rank_PublishSpeedValue
    .else
    rts
    .endif

/*
 * Word-wrap sum of active players' vitality; LSR.W halves it only when the
 * entire mask byte equals 3. Target = setting base + 0/2/4 at thresholds
 * $87/$B9. CMP/BPL tests N alone: ordinary threshold math requires bounded
 * nonnegative vitality. The public clamp follows this two-unit rank step.
 */
Rank_UpdateFromPlayerVitality:
    movea.l  #RankTargetBySetting, a0
    move.w  DifficultySetting.w, d2
    move.w  (a0, d2.w), d1
    clr.w  d0
    btst  #ActivePlayer1Bit, ActivePlayerMask.w
    beq.opt  Rank_AddPlayer2Vitality
    add.w  Player1Vitality.w, d0
Rank_AddPlayer2Vitality:
    btst  #ActivePlayer2Bit, ActivePlayerMask.w
    beq.opt  Rank_NormalizeVitalityForPlayerCount
    add.w  Player2Vitality.w, d0
Rank_NormalizeVitalityForPlayerCount:
    cmpi.b  #ActivePlayerBothMask, ActivePlayerMask.w
    bne.opt  Rank_SelectVitalityAdjustment
    lsr.w  #0x1, d0
Rank_SelectVitalityAdjustment:
    cmpi.w  #0xb9, d0
    bpl.opt  Rank_RaiseTargetForMaximumVitality
    cmpi.w  #0x87, d0
    bpl.opt  Rank_RaiseTargetForHighVitality
Rank_StepTowardVitalityTarget:
    cmp.w  RunningRank.w, d1
    beq.opt  Rank_UpdateFromPlayerVitalityReturn
    bmi.opt  Rank_DecreaseTowardVitalityTarget
    addq.w  #RunningRank_Step, RunningRank.w
    bra.opt  Rank_UpdateFromPlayerVitalityReturn
Rank_DecreaseTowardVitalityTarget:
    subq.w  #RunningRank_Step, RunningRank.w
Rank_UpdateFromPlayerVitalityReturn:
    rts
Rank_RaiseTargetForHighVitality:
    addq.w  #0x2, d1
    bra.opt  Rank_StepTowardVitalityTarget
Rank_RaiseTargetForMaximumVitality:
    addq.w  #0x4, d1
    bra.opt  Rank_StepTowardVitalityTarget

/*
 * Rank target per difficulty setting, indexed by DifficultySetting: setting 0
 * aims at rank 0, 2 at 4, 4 at $A, 6 at $E.  Only the first four words
 * are reachable - DifficultySetting never exceeds 6.
 */
RankTargetBySetting:
    .2byte  0x0000,0x0004,0x000A,0x000E
/*
 * Eight speed words at rank byte offsets 0,2,...,$E. Expert's early return
 * does not read or publish this table.
 */
RankSpeedValue:
    .2byte  0x0000,0x0002,0x0008,0x0010
    .2byte  0x0018,0x002F,0x0037,0x003F

/*
 * Unrooted private entry. A0/A1 = records; signed word XY(A0)-XY(A1) feeds
 * the shared angle worker. D2.w returns an even sine byte index 0..$1FE.
 * Trash D0-D2,A0; preserve A1 and other GP registers. Final AND gives
 * N=V=C=0,Z=(index==0); X comes from the arithmetic shift.
 */
AngleFromRecordToRecord:
    move.w  recScreenX(a0), d0
    move.w  recScreenY(a0), d1
    sub.w  recScreenX(a1), d0
    sub.w  recScreenY(a1), d1
    jsr  Angle_FromDeltaXY.l
    asr.w  #0x7, d2
    andi.w  #0x1fe, d2
    rts
    .equ MotionWave_WorkBufferBytes, 0x280
    .equ MotionWave_CenterOffset, 0x180
    .equ MotionWave_ChunkProgressBytes, 0x20
    .equ MotionWave_BuildCompleteProgress, 0x100
    .equ MotionWave_CycleBytes, 0x200
    .equ MotionWave_ChunkLastSample, 0xF
    .equ MotionWave_SampleScaleShift, 6

/* D0 low word = aligned work-RAM base, D1.w = signed amplitude. Install center
 * pointer base+$180, amplitude and progress=0; no allocation or VDP submission.
 * Caller reserves MotionWave_WorkBufferBytes without wrapping or overlapping
 * builder controls. Begin does not clear samples; readers must wait for the
 * eighth BuildNextChunk before treating the entire table as published.
 * @input D0.w aligned work-RAM base with $280 reserved bytes
 * @input D1.w signed amplitude
 * @output D0.l center pointer, $FFFF-prefixed low word plus $180
 * @effect Installs MotionWave_CenterPointer, amplitude and zero progress.
 * @note Incoming D0 high word is ignored, not a word sign extension.
 *       Other GP preserved. Final MOVE: N=V=C=0,Z=1; X from ADD.L.
 */
MotionWave_Begin:
    ori.l  #0xffff0000, d0
    addi.l  #MotionWave_CenterOffset, d0
    move.l  d0, MotionWave_CenterPointer.w
    move.w  d1, MotionWave_Amplitude.w
    move.w  #0x0, MotionWave_Progress.w
    rts
/* Sequential calls after Begin; authored nonzero amplitudes 4/8/$C/$10/$14.
 * Eight calls write 320 signed Q8.8 words (cycle plus 64-word overrun), using
 * Q14 sine * amplitude >> 6, with negative truncation toward -infinity.
 * Preserve ALL GP registers, including incoming D0. N=1 means pending;
 * eighth call returns N=0,Z=0,V=C=0. Do not call again after completion.
 * Zero amplitude instead attempts 161 longword writes to SineTable in ROM,
 * not the work buffer; progress stays unchanged, Z=1,N=0. Preserve this
 * original anomaly; no cartridge-write success is assumed.
 * @input MotionWave_Progress.w sequential $00..$E0 in steps of $20
 * @input MotionWave_CenterPointer.l even writable center; amplitude from Begin
 * @preserve D0-D7 A0-A6
 * @output CCR $09 while pending; $00 on the eighth nonzero-amplitude call
 * @effect Writes motion-wave RAM and advances progress; zero amplitude instead
 *         attempts ROM writes with no progress advance. No VDP/queue submission.
 * @note Nonzero X=0: progress ADD clears it; the final endpoint shift also
 *       clears it. Zero-amplitude NZVC=$4, entering X retained.
 *       Upper SR retained and stack balanced; no call after completion.
 */
/* Sequential calls after Begin; authored nonzero amplitudes 4/8/$C/$10/$14.
 * Eight calls write 320 signed Q8.8 words (cycle plus 64-word overrun), using
 * Q14 sine * amplitude >> 6, with negative truncation toward -infinity.
 * Preserve ALL GP registers, including incoming D0. N=1 means pending;
 * eighth call returns N=0,Z=0,V=C=0. Do not call again after completion.
 * Zero amplitude returns immediately with progress unchanged and NZVC=$4
 * (Z=1, N=0, entering X retained), avoiding 161 useless writes to ROM.
 * @input MotionWave_Progress.w sequential $00..$E0 in steps of $20
 * @input MotionWave_CenterPointer.l even writable center; amplitude from Begin
 * @preserve D0-D7 A0-A6
 * @output CCR $09 while pending; $00 on the eighth nonzero-amplitude call
 * @effect Writes motion-wave RAM and advances progress; zero amplitude returns
 *         immediately with no progress advance. No VDP/queue submission.
 * @note Nonzero X=0: progress ADD clears it; the final endpoint shift also
 *       clears it. Zero-amplitude NZVC=$4, entering X retained.
 *       Upper SR retained and stack balanced; no call after completion.
 */
MotionWave_BuildNextChunk:
    .if GH_OPTIMIZE
    tst.w   MotionWave_Amplitude.w
    bne.s   MotionWave_BuildNextChunk_NonZero
    rts
MotionWave_BuildNextChunk_NonZero:
    .endif
    movem.l  d0-d2/a0-a3, -(a7)
    movea.l  #SineTableFromTrough, a0
    moveq  #0, d0
    move.w  MotionWave_Progress.w, d0
    adda.l  d0, a0
    movea.l  MotionWave_CenterPointer.w, a1
    movea.l  a1, a2
    adda.w  #0x2, a1
    suba.l  d0, a1
    adda.l  d0, a2
    movea.l  a2, a3
    cmpi.w  #0x80, d0
    bmi.opt  MotionWave_BuildNextChunk_ReadAmplitude
    suba.l  #MotionWave_CycleBytes, a3
MotionWave_BuildNextChunk_ReadAmplitude:
    move.w  MotionWave_Amplitude.w, d1
    .if GH_OPTIMIZE == 0
    beq.w  MotionWave_BuildNextChunk_HandleZeroAmplitude
    .endif
    move.w  #MotionWave_ChunkLastSample, d2
MotionWave_BuildNextChunk_WriteSymmetricSamplesLoop:
    move.w  (a0)+, d0
    muls.w  d1, d0
    asr.l  #MotionWave_SampleScaleShift, d0
    move.w  d0, -(a1)
    move.w  d0, (a2)+
    move.w  d0, (a3)+
    dbra  d2, MotionWave_BuildNextChunk_WriteSymmetricSamplesLoop
    addi.w  #MotionWave_ChunkProgressBytes, MotionWave_Progress.w
    cmpi.w  #MotionWave_BuildCompleteProgress, MotionWave_Progress.w
    bmi.opt  MotionWave_BuildNextChunk_Return
    move.w  (a0)+, d0
    muls.w  d1, d0
    asr.l  #MotionWave_SampleScaleShift, d0
    move.w  d0, -(a1)
    move.w  #0x1, d0
MotionWave_BuildNextChunk_Return:
    .if GH_OPTIMIZE == 0
    movem.l  (a7)+, d0-d2/a0-a3
    rts
MotionWave_BuildNextChunk_HandleZeroAmplitude:
    movea.l  #SineTable, a0
    move.w  #0xa0, d0
    moveq  #0, d1
MotionWave_BuildNextChunk_ClearZeroAmplitudeLoop:
    move.l  d1, (a0)+
    dbra  d0, MotionWave_BuildNextChunk_ClearZeroAmplitudeLoop
    .endif
    movem.l  (a7)+, d0-d2/a0-a3
    rts

/*
 * Native signed Q14 wave, 256-sample cycle plus 65-word overrun. Samples
 * 0..127 are floor($4000*sin(2*pi*n/256)); 128..255 negate the first half;
 * 256..320 repeat 0..64. Cosine starts 64 samples in, trough at sample 192.
 * Ordinary lookup input is an even byte index 0..$1FE. The wave builder
 * alone reads the final endpoint. This is not the folded quarter-wave table.
 */
SineTable:
    .2byte  0x0000,0x0192,0x0323,0x04B5,0x0645,0x07D5,0x0964,0x0AF1
    .2byte  0x0C7C,0x0E05,0x0F8C,0x1111,0x1294,0x1413,0x158F,0x1708
    .2byte  0x187D,0x19EF,0x1B5D,0x1CC6,0x1E2B,0x1F8B,0x20E7,0x223D
    .2byte  0x238E,0x24DA,0x261F,0x275F,0x2899,0x29CD,0x2AFA,0x2C21
    .2byte  0x2D41,0x2E5A,0x2F6B,0x3076,0x3179,0x3274,0x3367,0x3453
    .2byte  0x3536,0x3612,0x36E5,0x37AF,0x3871,0x392A,0x39DA,0x3A82
    .2byte  0x3B20,0x3BB6,0x3C42,0x3CC5,0x3D3E,0x3DAE,0x3E14,0x3E71
    .2byte  0x3EC5,0x3F0E,0x3F4E,0x3F84,0x3FB1,0x3FD3,0x3FEC,0x3FFB
CosineTable:
    .if (CosineTable-SineTable) != TrigWave_QuarterCycleBytes
    .error "CosineTable must start one quarter cycle after SineTable"
    .endif
    .2byte  0x4000,0x3FFB,0x3FEC,0x3FD3,0x3FB1,0x3F84,0x3F4E,0x3F0E
    .2byte  0x3EC5,0x3E71,0x3E14,0x3DAE,0x3D3E,0x3CC5,0x3C42,0x3BB6
    .2byte  0x3B20,0x3A82,0x39DA,0x392A,0x3871,0x37AF,0x36E5,0x3612
    .2byte  0x3536,0x3453,0x3367,0x3274,0x3179,0x3076,0x2F6B,0x2E5A
    .2byte  0x2D41,0x2C21,0x2AFA,0x29CD,0x2899,0x275F,0x261F,0x24DA
    .2byte  0x238E,0x223D,0x20E7,0x1F8B,0x1E2B,0x1CC6,0x1B5D,0x19EF
    .2byte  0x187D,0x1708,0x158F,0x1413,0x1294,0x1111,0x0F8C,0x0E05
    .2byte  0x0C7C,0x0AF1,0x0964,0x07D5,0x0645,0x04B5,0x0323,0x0192
    .2byte  0x0000,0xFE6E,0xFCDD,0xFB4B,0xF9BB,0xF82B,0xF69C,0xF50F
    .2byte  0xF384,0xF1FB,0xF074,0xEEEF,0xED6C,0xEBED,0xEA71,0xE8F8
    .2byte  0xE783,0xE611,0xE4A3,0xE33A,0xE1D5,0xE075,0xDF19,0xDDC3
    .2byte  0xDC72,0xDB26,0xD9E1,0xD8A1,0xD767,0xD633,0xD506,0xD3DF
    .2byte  0xD2BF,0xD1A6,0xD095,0xCF8A,0xCE87,0xCD8C,0xCC99,0xCBAD
    .2byte  0xCACA,0xC9EE,0xC91B,0xC851,0xC78F,0xC6D6,0xC626,0xC57E
    .2byte  0xC4E0,0xC44A,0xC3BE,0xC33B,0xC2C2,0xC252,0xC1EC,0xC18F
    .2byte  0xC13B,0xC0F2,0xC0B2,0xC07C,0xC04F,0xC02D,0xC014,0xC005
SineTableFromTrough:
    .2byte  0xC000,0xC005,0xC014,0xC02D,0xC04F,0xC07C,0xC0B2,0xC0F2
    .2byte  0xC13B,0xC18F,0xC1EC,0xC252,0xC2C2,0xC33B,0xC3BE,0xC44A
    .2byte  0xC4E0,0xC57E,0xC626,0xC6D6,0xC78F,0xC851,0xC91B,0xC9EE
    .2byte  0xCACA,0xCBAD,0xCC99,0xCD8C,0xCE87,0xCF8A,0xD095,0xD1A6
    .2byte  0xD2BF,0xD3DF,0xD506,0xD633,0xD767,0xD8A1,0xD9E1,0xDB26
    .2byte  0xDC72,0xDDC3,0xDF19,0xE075,0xE1D5,0xE33A,0xE4A3,0xE611
    .2byte  0xE783,0xE8F8,0xEA71,0xEBED,0xED6C,0xEEEF,0xF074,0xF1FB
    .2byte  0xF384,0xF50F,0xF69C,0xF82B,0xF9BB,0xFB4B,0xFCDD,0xFE6E
    .2byte  0x0000,0x0192,0x0323,0x04B5,0x0645,0x07D5,0x0964,0x0AF1
    .2byte  0x0C7C,0x0E05,0x0F8C,0x1111,0x1294,0x1413,0x158F,0x1708
    .2byte  0x187D,0x19EF,0x1B5D,0x1CC6,0x1E2B,0x1F8B,0x20E7,0x223D
    .2byte  0x238E,0x24DA,0x261F,0x275F,0x2899,0x29CD,0x2AFA,0x2C21
    .2byte  0x2D41,0x2E5A,0x2F6B,0x3076,0x3179,0x3274,0x3367,0x3453
    .2byte  0x3536,0x3612,0x36E5,0x37AF,0x3871,0x392A,0x39DA,0x3A82
    .2byte  0x3B20,0x3BB6,0x3C42,0x3CC5,0x3D3E,0x3DAE,0x3E14,0x3E71
    .2byte  0x3EC5,0x3F0E,0x3F4E,0x3F84,0x3FB1,0x3FD3,0x3FEC,0x3FFB
    .2byte  0x4000

/*
 * Unrooted private entry. Controller 1 moves A5's integer XY by four pixels
 * per held direction; opposites cancel, fractions remain. No collision or
 * lifecycle transition. Preserve all GP registers; CCR depends on last input.
 */
PadDiagnosticMover:
    btst  #PadButton_UpBit, Controller1_Held.w
    beq.opt  PadDiagnosticMover_CheckDown
    subi.w  #0x4, recScreenY(a5)
PadDiagnosticMover_CheckDown:
    btst  #PadButton_DownBit, Controller1_Held.w
    beq.opt  PadDiagnosticMover_CheckLeft
    addi.w  #0x4, recScreenY(a5)
PadDiagnosticMover_CheckLeft:
    btst  #PadButton_LeftBit, Controller1_Held.w
    beq.opt  PadDiagnosticMover_CheckRight
    subi.w  #0x4, recScreenX(a5)
PadDiagnosticMover_CheckRight:
    btst  #PadButton_RightBit, Controller1_Held.w
    beq.opt  PadDiagnosticMover_Return
    addi.w  #0x4, recScreenX(a5)
PadDiagnosticMover_Return:
    rts

/*
 * Map response family: A5 = record; custom entries take D1.w = Y offset.
 * Integer positions change, fractions remain. Require raw collision attributes
 * 0..$7F; query uses map origin and returns 0,$10..$1D,$20..$3F,$60, not arbitrary
 * response words.
 * Trash D0-D4,D7,A0; preserve D5-D6,A1-A6. D3.w = response class, D4 = response
 * code WHEN WRITTEN; misses/bypasses can retain incoming D4. Flags describe
 * each family's response, not whether vertical motion was stopped. No hardware
 * or record allocation.
 *
 * Ground tests X+8 then X-8 at Y+8 (or custom offset), accepting only bit-3
 * classes below $20. It resolves horizontal cell edges, NOT slope tables.
 * SolidContactFlags bit 2/3 returns D3.w=$1C/$18 without touching D4 or motion.
 * Ordinary miss clears D3/D4 longwords. Edge hit leaves motion unchanged.
 * @input A5.l record; initialized foreground/attribute map and collision origin
 * @output D3.w response $10/$14 or flag bypass $1C/$18; zero on miss
 * @output D4.w edge code when written; retained on flag bypass
 * @trash D0 D1 D2 D7
 * @effect May correct integer X; retains fractions and all motion; no hardware.
 * @note Z=1 on miss, Z=0 on edge/flag response; X path-dependent.
 *       A0 is preserved by the point query; raw attributes must be $00..$7F.
 */
MapCollision_SettleOnGround:
    moveq  #8, d1
/*
 * Alternate entry for callers that supply the foot-probe Y offset in D1.
 * @input A5.l record; same map domain as SettleOnGround
 * @input D1.w signed foot-probe Y offset
 * @output D3.w response $10/$14 or flag bypass $1C/$18; zero on miss
 * @output D4.w edge code when written; retained on flag bypass
 * @trash D0 D1 D2 D7
 * @effect Same integer-X correction as SettleOnGround; no motion/hardware writes.
 * @note Same Z response convention; X path-dependent, other GP preserved.
 */
MapCollision_SettleOnGroundAtYOffset:
    .if GH_OPTIMIZE
    move.b  recSolidContactFlags(a5), d0
    btst  #SolidContact_SubjectRightBit, d0
    bne.w  MapCollision_ReportFlag2Bypass
    btst  #SolidContact_SubjectLeftBit, d0
    bne.w  MapCollision_ReportFlag3Bypass
    .else
    moveq  #8, d0
    .endif
    add.w  recScreenY(a5), d1
    .if GH_OPTIMIZE
    add.w  CollisionMapOriginY.w, d1
    lsl.w  #0x4, d1
    andi.w  #0x1F80, d1
    move.w  recScreenX(a5), d7
    addq.w  #0x8, d7
    add.w  CollisionMapOriginX.w, d7
    move.w  d7, d4
    lsr.w  #0x2, d7
    andi.w  #0x7E, d7
    move.l  a0, -(a7)
    /* Probe 1: (X+8, Y+offset) */
    move.w  d1, d0
    .else
    btst  #SolidContact_SubjectRightBit, recSolidContactFlags(a5)
    bne.w  MapCollision_ReportFlag2Bypass
    btst  #SolidContact_SubjectLeftBit, recSolidContactFlags(a5)
    bne.w  MapCollision_ReportFlag3Bypass
    move.w  d0, d7
    move.w  recScreenX(a5), d0
    .endif
    add.w  d7, d0
    .if GH_OPTIMIZE
    lea.l  SceneMap_ForegroundExpandedTileMap.l, a0
    move.w  (a0, d0.w), d0
    move.w  d0, d3
    andi.w  #0x7FF, d0
    lea.l  (SceneMap_CollisionAttributes-SceneMap_ForegroundExpandedTileMap)(a0), a0
    clr.w  d2
    move.b  (a0, d0.w), d2
    beq.s  MapCollision_Ground_Probe2FromAttrs
    andi.w  #0x1800, d3
    beq.s  MapCollision_Ground_P1Lookup
    lsr.w  #0x6, d3
    and.w  d2, d3
    lsr.w  #0x2, d3
    eor.w  d3, d2
MapCollision_Ground_P1Lookup:
    lea.l  MapCollision_FlipTransformTable.l, a0
    move.b  (a0, d2.w), d2
    .else
    jsr  MapCollision_QueryPointPreserveCoordinates.l
    move.w  d2, d3
    .endif
    btst  #0x3, d2
    .if GH_OPTIMIZE
    beq.s  MapCollision_Ground_Probe2Reload
    .else
    beq.w  MapCollision_ProbeLeftGroundEdge
    .endif
    cmpi.w  #0x20, d2
    .if GH_OPTIMIZE
    bmi.s  MapCollision_Ground_HitLeftEdge
MapCollision_Ground_Probe2Reload:
    lea.l  SceneMap_ForegroundExpandedTileMap.l, a0
    bra.s  MapCollision_Ground_Probe2Run
MapCollision_Ground_Probe2FromAttrs:
    lea.l  (SceneMap_ForegroundExpandedTileMap-SceneMap_CollisionAttributes)(a0), a0
MapCollision_Ground_Probe2Run:
    /* Probe 2: (X-8, Y+offset) shares rowOff (d1); col2 = (col1 - 4) & 0x7E. */
    subq.w  #0x4, d7
    andi.w  #0x7E, d7
    add.w  d1, d7
    move.w  (a0, d7.w), d0
    move.w  d0, d3
    andi.w  #0x7FF, d0
    lea.l  (SceneMap_CollisionAttributes-SceneMap_ForegroundExpandedTileMap)(a0), a0
    clr.w  d2
    move.b  (a0, d0.w), d2
    beq.s  MapCollision_ReportNoGround
    andi.w  #0x1800, d3
    beq.s  MapCollision_Ground_P2Lookup
    lsr.w  #0x6, d3
    and.w  d2, d3
    lsr.w  #0x2, d3
    eor.w  d3, d2
MapCollision_Ground_P2Lookup:
    lea.l  MapCollision_FlipTransformTable.l, a0
    move.b  (a0, d2.w), d2
    .else
    bmi.w  MapCollision_ResolveLeftEdgeContact
MapCollision_ProbeLeftGroundEdge:
    move.w  recScreenX(a5), d0
    sub.w  d7, d0
    jsr  MapCollision_QueryPointPreserveCoordinates.l
    move.w  d2, d3
    .endif
    btst  #0x3, d2
    beq.opt  MapCollision_ReportNoGround
    cmpi.w  #0x20, d2
    .if GH_OPTIMIZE
    bmi.s  MapCollision_Ground_HitRightEdge
    .else
    bmi.w  MapCollision_ResolveRightEdgeContact
    .endif
MapCollision_ReportNoGround:
    .if GH_OPTIMIZE
    movea.l  (a7)+, a0
    .endif
    moveq  #0, d4
    moveq  #0, d3
    .if GH_OPTIMIZE
    rts
MapCollision_Ground_HitLeftEdge:
    movea.l  (a7)+, a0
    andi.w  #0x7, d4
    addq.w  #0x1, d4
    sub.w  d4, recScreenX(a5)
    moveq  #8, d4
    move.w  #0x10, d3
    rts
MapCollision_Ground_HitRightEdge:
    /* (worldX1 - 16) & 7 == worldX1 & 7 */
    movea.l  (a7)+, a0
    andi.w  #0x7, d4
    moveq  #8, d2
    sub.w  d4, d2
    add.w  d2, recScreenX(a5)
    moveq  #4, d4
    move.w  #0x14, d3
    .endif
    rts
/*
 * Same X+8/X-8 probes and flag bypasses as Ground, but any bit-3 class can
 * resolve an edge; there is no below-$20 filter. Default Y offset is 8.
 * @input A5.l record; initialized map with raw attributes $00..$7F
 * @output D3.w edge $10/$14 or flag bypass $1C/$18; zero on miss
 * @output D4.w edge code when written; retained on flag bypass
 * @trash D0 D1 D2 D7
 * @effect May correct integer X; retains fractions/motion; no hardware write.
 * @note Z=1 on miss, Z=0 on edge/flag response; X path-dependent, A0 preserved.
 */
MapCollision_SettleSideEdges:
    moveq  #8, d1
/*
 * Alternate entry for callers that supply the side-probe Y offset in D1.
 * @input A5.l record; same map domain as SettleSideEdges
 * @input D1.w signed side-probe Y offset
 * @output D3.w edge $10/$14 or flag bypass $1C/$18; zero on miss
 * @output D4.w edge code when written; retained on flag bypass
 * @trash D0 D1 D2 D7
 * @effect Same integer-X correction as SettleSideEdges; no motion/hardware writes.
 * @note Same Z response convention; X path-dependent, other GP preserved.
 */
MapCollision_SettleSideEdgesAtYOffset:
    .if GH_OPTIMIZE
    move.b  recSolidContactFlags(a5), d0
    btst  #SolidContact_SubjectRightBit, d0
    bne.w  MapCollision_ReportFlag2Bypass
    btst  #SolidContact_SubjectLeftBit, d0
    bne.w  MapCollision_ReportFlag3Bypass
    .else
    moveq  #8, d0
    .endif
    add.w  recScreenY(a5), d1
    .if GH_OPTIMIZE
    add.w  CollisionMapOriginY.w, d1
    lsl.w  #0x4, d1
    andi.w  #0x1F80, d1
    move.w  recScreenX(a5), d7
    addq.w  #0x8, d7
    add.w  CollisionMapOriginX.w, d7
    move.w  d7, d4
    lsr.w  #0x2, d7
    andi.w  #0x7E, d7
    move.l  a0, -(a7)
    /* Probe 1: (X+8, Y+offset) */
    move.w  d1, d0
    .else
    btst  #SolidContact_SubjectRightBit, recSolidContactFlags(a5)
    bne.w  MapCollision_ReportFlag2Bypass
    btst  #SolidContact_SubjectLeftBit, recSolidContactFlags(a5)
    bne.w  MapCollision_ReportFlag3Bypass
    move.w  d0, d7
    move.w  recScreenX(a5), d0
    .endif
    add.w  d7, d0
    .if GH_OPTIMIZE
    lea.l  SceneMap_ForegroundExpandedTileMap.l, a0
    move.w  (a0, d0.w), d0
    move.w  d0, d3
    andi.w  #0x7FF, d0
    lea.l  (SceneMap_CollisionAttributes-SceneMap_ForegroundExpandedTileMap)(a0), a0
    clr.w  d2
    move.b  (a0, d0.w), d2
    beq.s  MapCollision_Side_Probe2FromAttrs
    andi.w  #0x1800, d3
    beq.s  MapCollision_Side_P1Lookup
    lsr.w  #0x6, d3
    and.w  d2, d3
    lsr.w  #0x2, d3
    eor.w  d3, d2
MapCollision_Side_P1Lookup:
    lea.l  MapCollision_FlipTransformTable.l, a0
    move.b  (a0, d2.w), d2
    .else
    jsr  MapCollision_QueryPointPreserveCoordinates.l
    move.w  d2, d3
    .endif
    btst  #0x3, d2
    .if GH_OPTIMIZE
    bne.w  MapCollision_Ground_HitLeftEdge
    lea.l  SceneMap_ForegroundExpandedTileMap.l, a0
    bra.s  MapCollision_Side_Probe2Run
MapCollision_Side_Probe2FromAttrs:
    lea.l  (SceneMap_ForegroundExpandedTileMap-SceneMap_CollisionAttributes)(a0), a0
MapCollision_Side_Probe2Run:
    /* Probe 2: (X-8, Y+offset) shares rowOff (d1); col2 = (col1 - 4) & 0x7E. */
    subq.w  #0x4, d7
    andi.w  #0x7E, d7
    add.w  d1, d7
    move.w  (a0, d7.w), d0
    move.w  d0, d3
    andi.w  #0x7FF, d0
    lea.l  (SceneMap_CollisionAttributes-SceneMap_ForegroundExpandedTileMap)(a0), a0
    clr.w  d2
    move.b  (a0, d0.w), d2
    beq.s  MapCollision_Side_Miss
    andi.w  #0x1800, d3
    beq.s  MapCollision_Side_P2Lookup
    lsr.w  #0x6, d3
    and.w  d2, d3
    lsr.w  #0x2, d3
    eor.w  d3, d2
MapCollision_Side_P2Lookup:
    lea.l  MapCollision_FlipTransformTable.l, a0
    move.b  (a0, d2.w), d2
    .else
    bne.w  MapCollision_ResolveLeftEdgeContact
    move.w  recScreenX(a5), d0
    sub.w  d7, d0
    jsr  MapCollision_QueryPointPreserveCoordinates.l
    move.w  d2, d3
    .endif
    btst  #0x3, d2
    .if GH_OPTIMIZE
    bne.w  MapCollision_Ground_HitRightEdge
MapCollision_Side_Miss:
    movea.l  (a7)+, a0
    .else
    bne.w  MapCollision_ResolveRightEdgeContact
    .endif
    moveq  #0, d4
    moveq  #0, d3
    rts
/*
 * Probe X unchanged, Y+offset-8, Y+offset, Y+offset+8, in that order; accept
 * nonzero classes below $60 with bit 3 CLEAR. Top/lower hits first shift the
 * record Y by -8/+8, then dispatch. Lower miss/unsupported class retains D4;
 * lower bit-3 class clears D2-D4. No SolidContactFlags bypass here.
 * CCR result: Z=0 exactly when a $30..$37 class was snapped (D3.w=class, which
 * callers read); Z=1 for misses and for classes that clear D3/D4.
 * @input A5.l record; initialized map with raw attributes $00..$7F
 * @output D3.w snapped class $30..$37, else zero/final unsupported sample
 * @output D4.w response code when written; may retain entering value
 * @trash D0 D1 D2 D7 A0
 * @effect May correct integer Y and clear MotionY; no hardware or queue writes.
 * @note Other GP preserved; CCR Z as above, X path-dependent, stack balanced.
 */
MapCollision_SettleVerticalAtMinus16:
    .if GH_OPTIMIZE
    moveq  #-16, d1
    .else
    move.w  #0xfff0, d1
    .endif
    bra.opt  MapCollision_BeginVerticalSettlementProbe
/* Same three-probe response protocol, starting at Y-30 rather than Y-16.
 * @input A5.l record; same map domain as SettleVerticalAtMinus16
 * @output D3.w snapped class $30..$37, else zero/final unsupported sample
 * @output D4.w response code when written; may retain entering value
 * @trash D0 D1 D2 D7 A0
 * @effect May correct integer Y and clear MotionY; no hardware or queue writes.
 * @note Z=0 only for a snapped class; other GP preserved, X path-dependent.
 */
MapCollision_SettleVerticalAtMinus30:
    .if GH_OPTIMIZE
    moveq  #-30, d1
    .else
    move.w  #0xffe2, d1
    .endif
MapCollision_BeginVerticalSettlementProbe:
    add.w  recScreenY(a5), d1
    .if GH_OPTIMIZE
    subq.w  #0x8, d1
    move.w  d1, d7
    add.w  CollisionMapOriginY.w, d7
    lsl.w  #0x4, d7
    andi.w  #0x1F80, d7
    move.w  recScreenX(a5), d0
    add.w  CollisionMapOriginX.w, d0
    lsr.w  #0x2, d0
    andi.w  #0x7E, d0
    add.w  d0, d7
    /* Probe 1: (X, Y+offset-8) */
    lea.l  SceneMap_ForegroundExpandedTileMap.l, a0
    move.w  (a0, d7.w), d0
    move.w  d0, d3
    andi.w  #0x7FF, d0
    lea.l  (SceneMap_CollisionAttributes-SceneMap_ForegroundExpandedTileMap)(a0), a0
    clr.w  d2
    move.b  (a0, d0.w), d2
    beq.s  MapCollision_VSettle_P2FromAttrs
    andi.w  #0x1800, d3
    beq.s  MapCollision_VSettle_P1Lookup
    lsr.w  #0x6, d3
    and.w  d2, d3
    lsr.w  #0x2, d3
    eor.w  d3, d2
MapCollision_VSettle_P1Lookup:
    lea.l  MapCollision_FlipTransformTable.l, a0
    move.b  (a0, d2.w), d2
    move.w  d2, d3
    beq.s  MapCollision_VSettle_P2Reload
    btst  #0x3, d2
    bne.s  MapCollision_VSettle_P2Reload
    cmpi.w  #0x60, d2
    bpl.s  MapCollision_VSettle_P2Reload
    subq.w  #0x8, recScreenY(a5)
    .endif
    move.w  recScreenX(a5), d0
    moveq  #7, d7
    .if GH_OPTIMIZE
    bra.w  MapCollision_DispatchSlopeResponse
MapCollision_VSettle_P2Reload:
    lea.l  SceneMap_ForegroundExpandedTileMap.l, a0
    bra.s  MapCollision_VSettle_P2Run
MapCollision_VSettle_P2FromAttrs:
    lea.l  (SceneMap_ForegroundExpandedTileMap-SceneMap_CollisionAttributes)(a0), a0
MapCollision_VSettle_P2Run:
    /* Probe 2: (X, Y+offset) */
    addq.w  #0x8, d1
    addi.w  #0x80, d7
    andi.w  #0x1FFF, d7
    move.w  (a0, d7.w), d0
    move.w  d0, d3
    andi.w  #0x7FF, d0
    lea.l  (SceneMap_CollisionAttributes-SceneMap_ForegroundExpandedTileMap)(a0), a0
    clr.w  d2
    move.b  (a0, d0.w), d2
    beq.s  MapCollision_VSettle_P3FromAttrs
    andi.w  #0x1800, d3
    beq.s  MapCollision_VSettle_P2Lookup
    lsr.w  #0x6, d3
    and.w  d2, d3
    lsr.w  #0x2, d3
    eor.w  d3, d2
MapCollision_VSettle_P2Lookup:
    lea.l  MapCollision_FlipTransformTable.l, a0
    move.b  (a0, d2.w), d2
    .else
    subq.w  #0x8, d1
    jsr  MapCollision_QueryPointPreserveCoordinates.l
    .endif
    move.w  d2, d3
    .if GH_OPTIMIZE
    beq.s  MapCollision_VSettle_P3Reload
    .else
    beq.w  MapCollision_ProbeVerticalCenter
    .endif
    btst  #0x3, d2
    .if GH_OPTIMIZE
    bne.s  MapCollision_VSettle_P3Reload
    .else
    bne.w  MapCollision_ProbeVerticalCenter
    .endif
    cmpi.w  #0x60, d2
    .if GH_OPTIMIZE
    bpl.s  MapCollision_VSettle_P3Reload
    move.w  recScreenX(a5), d0
    moveq  #7, d7
    .else
    bpl.w  MapCollision_ProbeVerticalCenter
    subq.w  #0x8, recScreenY(a5)
    .endif
    bra.w  MapCollision_DispatchSlopeResponse
    .if GH_OPTIMIZE
MapCollision_VSettle_P3Reload:
    lea.l  SceneMap_ForegroundExpandedTileMap.l, a0
    bra.s  MapCollision_VSettle_P3Run
MapCollision_VSettle_P3FromAttrs:
    lea.l  (SceneMap_ForegroundExpandedTileMap-SceneMap_CollisionAttributes)(a0), a0
MapCollision_VSettle_P3Run:
    /* Probe 3: (X, Y+offset+8) */
    .else
MapCollision_ProbeVerticalCenter:
    .endif
    addq.w  #0x8, d1
    .if GH_OPTIMIZE
    addi.w  #0x80, d7
    andi.w  #0x1FFF, d7
    move.w  (a0, d7.w), d0
    move.w  d0, d3
    andi.w  #0x7FF, d0
    lea.l  (SceneMap_CollisionAttributes-SceneMap_ForegroundExpandedTileMap)(a0), a0
    clr.w  d2
    move.b  (a0, d0.w), d2
    beq.s  MapCollision_VSettle_MissZero
    andi.w  #0x1800, d3
    beq.s  MapCollision_VSettle_P3Lookup
    lsr.w  #0x6, d3
    and.w  d2, d3
    lsr.w  #0x2, d3
    eor.w  d3, d2
MapCollision_VSettle_P3Lookup:
    lea.l  MapCollision_FlipTransformTable.l, a0
    move.b  (a0, d2.w), d2
    .else
    jsr  MapCollision_QueryPointPreserveCoordinates.l
    .endif
    move.w  d2, d3
    .if GH_OPTIMIZE
    beq.s  MapCollision_VerticalSettlementReturn
    .else
    beq.w  MapCollision_ProbeVerticalLowerEdge
    .endif
    btst  #0x3, d2
    .if GH_OPTIMIZE
    bne.s  MapCollision_ClearVerticalSettlementResult
    .else
    bne.w  MapCollision_ProbeVerticalLowerEdge
    .endif
    cmpi.w  #0x60, d2
    .if GH_OPTIMIZE
    bpl.s  MapCollision_VerticalSettlementReturn
    addq.w  #0x8, recScreenY(a5)
    move.w  recScreenX(a5), d0
    moveq  #7, d7
    .else
    bpl.w  MapCollision_ProbeVerticalLowerEdge
    .endif
    bra.w  MapCollision_DispatchSlopeResponse
    .if GH_OPTIMIZE
MapCollision_VSettle_MissZero:
    .else
MapCollision_ProbeVerticalLowerEdge:
    addq.w  #0x8, d1
    jsr  MapCollision_QueryPointPreserveCoordinates.l
    .endif
    move.w  d2, d3
    .if GH_OPTIMIZE == 0
    beq.w  MapCollision_VerticalSettlementReturn
    btst  #0x3, d2
    bne.w  MapCollision_ClearVerticalSettlementResult
    cmpi.w  #0x60, d2
    bpl.w  MapCollision_VerticalSettlementReturn
    addq.w  #0x8, recScreenY(a5)
    bra.w  MapCollision_DispatchSlopeResponse
    .endif
MapCollision_VerticalSettlementReturn:
    rts
MapCollision_ClearVerticalSettlementResult:
    moveq  #0, d2
    moveq  #0, d3
    moveq  #0, d4
    rts

/*
 * Fixed-X vertical contact probes, default Y offset +16. Same three Y probes
 * as above, accepting any nonzero class below $60 (including bit 3).
 * Flag bit 1 clears MotionY and
 * returns D3.w=$38,D4.w=4, retaining their high words. Final miss retains D4.
 * CCR result (callers branch on it): Z=0 exactly when a response was applied
 * (that bypass, a $30..$3F snap with D3=class, or an edge class with D3=$10/$14);
 * Z=1 otherwise, including a final 0 or $60 sample left in D3.
 * @input A5.l record; initialized map with raw attributes $00..$7F
 * @output D3.w applied class/edge/bypass, zero or final unsupported sample
 * @output D4.w response code when written; may retain entering value
 * @trash D0 D1 D2 D7 A0
 * @effect May correct integer XY and clear MotionY; no hardware or queue writes.
 * @note A rejected nonzero top/lower sample keeps its prior -8/+8 Y shift:
 *       Z=1 does NOT imply unchanged position. MotionY changes only on the
 *       bypass/slope paths, not edge responses. Other GP preserved;
 *       CCR Z as above, X path-dependent, stack balanced.
 */
MapCollision_SettleVerticalAtPlus16:
    .if GH_OPTIMIZE
    moveq  #0x10, d1
    .else
    move.w  #0x10, d1
    .endif
/*
 * Alternate entry for callers that supply their own vertical probe offset in
 * D1.  The shared body converts it to an absolute Y coordinate before probing.
 * Same results and CCR as MapCollision_SettleVerticalAtPlus16 (Z=0 iff a response).
 * @input A5.l record; same map domain as SettleVerticalAtPlus16
 * @input D1.w signed vertical-probe Y offset
 * @output D3.w applied class/edge/bypass, zero or final unsupported sample
 * @output D4.w response code when written; may retain entering value
 * @trash D0 D1 D2 D7 A0
 * @effect Same XY/MotionY correction as SettleVerticalAtPlus16; no hardware writes.
 * @note Same Z response convention; X path-dependent, other GP preserved.
 */
MapCollision_SettleVerticalAtYOffset:
    .if GH_OPTIMIZE == 0
    add.w  recScreenY(a5), d1
    move.w  recScreenX(a5), d0
    .endif
    btst  #SolidContact_SubjectAboveBit, recSolidContactFlags(a5)
    bne.w  MapCollision_ReportVerticalContactBypass
    .if GH_OPTIMIZE
    add.w  recScreenY(a5), d1
    subq.w  #0x8, d1
    move.w  d1, d7
    add.w  CollisionMapOriginY.w, d7
    lsl.w  #0x4, d7
    andi.w  #0x1F80, d7
    move.w  recScreenX(a5), d0
    add.w  CollisionMapOriginX.w, d0
    lsr.w  #0x2, d0
    andi.w  #0x7E, d0
    add.w  d0, d7
    /* Probe 1: (X, Y+offset-8) */
    lea.l  SceneMap_ForegroundExpandedTileMap.l, a0
    move.w  (a0, d7.w), d0
    move.w  d0, d3
    andi.w  #0x7FF, d0
    lea.l  (SceneMap_CollisionAttributes-SceneMap_ForegroundExpandedTileMap)(a0), a0
    clr.w  d2
    move.b  (a0, d0.w), d2
    beq.s  MapCollision_VContact_P2FromAttrs
    andi.w  #0x1800, d3
    beq.s  MapCollision_VContact_P1Lookup
    lsr.w  #0x6, d3
    and.w  d2, d3
    lsr.w  #0x2, d3
    eor.w  d3, d2
MapCollision_VContact_P1Lookup:
    lea.l  MapCollision_FlipTransformTable.l, a0
    move.b  (a0, d2.w), d2
    move.w  d2, d3
    beq.s  MapCollision_VContact_P2Reload
    cmpi.w  #0x60, d2
    bpl.s  MapCollision_VContact_P2Reload
    subq.w  #0x8, recScreenY(a5)
    move.w  recScreenX(a5), d0
    .endif
    moveq  #7, d7
    .if GH_OPTIMIZE
    bra.w  MapCollision_DispatchSlopeResponse
MapCollision_VContact_P2Reload:
    lea.l  SceneMap_ForegroundExpandedTileMap.l, a0
    bra.s  MapCollision_VContact_P2Run
MapCollision_VContact_P2FromAttrs:
    lea.l  (SceneMap_ForegroundExpandedTileMap-SceneMap_CollisionAttributes)(a0), a0
MapCollision_VContact_P2Run:
    /* Probe 2: (X, Y+offset) */
    addq.w  #0x8, d1
    addi.w  #0x80, d7
    andi.w  #0x1FFF, d7
    move.w  (a0, d7.w), d0
    move.w  d0, d3
    andi.w  #0x7FF, d0
    lea.l  (SceneMap_CollisionAttributes-SceneMap_ForegroundExpandedTileMap)(a0), a0
    clr.w  d2
    move.b  (a0, d0.w), d2
    beq.s  MapCollision_VContact_P3FromAttrs
    andi.w  #0x1800, d3
    beq.s  MapCollision_VContact_P2Lookup
    lsr.w  #0x6, d3
    and.w  d2, d3
    lsr.w  #0x2, d3
    eor.w  d3, d2
MapCollision_VContact_P2Lookup:
    lea.l  MapCollision_FlipTransformTable.l, a0
    move.b  (a0, d2.w), d2
    .else
    subq.w  #0x8, d1
    jsr  MapCollision_QueryPointPreserveCoordinates.l
    .endif
    move.w  d2, d3
    .if GH_OPTIMIZE
    beq.s  MapCollision_VContact_P3Reload
    .else
    beq.w  MapCollision_ProbeVerticalContactCenter
    .endif
    cmpi.w  #0x60, d2
    .if GH_OPTIMIZE
    bpl.s  MapCollision_VContact_P3Reload
    move.w  recScreenX(a5), d0
    moveq  #7, d7
    bra.s  MapCollision_DispatchSlopeResponse
MapCollision_VContact_P3Reload:
    lea.l  SceneMap_ForegroundExpandedTileMap.l, a0
    bra.s  MapCollision_VContact_P3Run
MapCollision_VContact_P3FromAttrs:
    lea.l  (SceneMap_ForegroundExpandedTileMap-SceneMap_CollisionAttributes)(a0), a0
MapCollision_VContact_P3Run:
    /* Probe 3: (X, Y+offset+8) */
    .else
    bpl.w  MapCollision_ProbeVerticalContactCenter
    subq.w  #0x8, recScreenY(a5)
    bra.w  MapCollision_DispatchSlopeResponse
MapCollision_ProbeVerticalContactCenter:
    .endif
    addq.w  #0x8, d1
    .if GH_OPTIMIZE
    addi.w  #0x80, d7
    andi.w  #0x1FFF, d7
    move.w  (a0, d7.w), d0
    move.w  d0, d3
    andi.w  #0x7FF, d0
    lea.l  (SceneMap_CollisionAttributes-SceneMap_ForegroundExpandedTileMap)(a0), a0
    clr.w  d2
    move.b  (a0, d0.w), d2
    beq.s  MapCollision_VContact_MissZero
    andi.w  #0x1800, d3
    beq.s  MapCollision_VContact_P3Lookup
    lsr.w  #0x6, d3
    and.w  d2, d3
    lsr.w  #0x2, d3
    eor.w  d3, d2
MapCollision_VContact_P3Lookup:
    lea.l  MapCollision_FlipTransformTable.l, a0
    move.b  (a0, d2.w), d2
    .else
    jsr  MapCollision_QueryPointPreserveCoordinates.l
    .endif
    move.w  d2, d3
    .if GH_OPTIMIZE
    beq.s  MapCollision_VerticalContactSettlementReturn
    .else
    beq.w  MapCollision_ProbeVerticalContactLowerEdge
    .endif
    cmpi.w  #0x60, d2
    .if GH_OPTIMIZE
    bpl.s  MapCollision_VerticalContactSettlementReturn
    addq.w  #0x8, recScreenY(a5)
    move.w  recScreenX(a5), d0
    moveq  #7, d7
    bra.s  MapCollision_DispatchSlopeResponse
MapCollision_VContact_MissZero:
    .else
    bpl.w  MapCollision_ProbeVerticalContactLowerEdge
    bra.w  MapCollision_DispatchSlopeResponse
MapCollision_ProbeVerticalContactLowerEdge:
    addq.w  #0x8, d1
    jsr  MapCollision_QueryPointPreserveCoordinates.l
    .endif
    move.w  d2, d3
    .if GH_OPTIMIZE == 0
    beq.w  MapCollision_VerticalContactSettlementReturn
    cmpi.w  #0x60, d2
    bpl.w  MapCollision_VerticalContactSettlementReturn
    addq.w  #0x8, recScreenY(a5)
    bra.w  MapCollision_DispatchSlopeResponse
    .endif
MapCollision_VerticalContactSettlementReturn:
    rts
MapCollision_DispatchSlopeResponse:
    cmpi.w  #0x30, d2
    bmi.w  MapCollision_ResolveSpecialContactClass
    subi.w  #0x30, d2
    bmi.w  MapCollision_ClearSlopeResponse
    asl.w  #0x2, d2
    movea.w  d2, a0
    movea.l  MapCollision_SlopeResponseTable16(pc, a0.w), a0
    jmp  (a0)

/* Index = 4*(class-$30), valid classes $30..$3F. The $60 outer check is not
 * an array bound: safety relies on the query's authored transform table. */
MapCollision_SlopeResponseTable16:
    .4byte  MapCollision_SnapFlatUpper       /* $30 */
    .4byte  MapCollision_SnapReverseFull     /* $31 */
    .4byte  MapCollision_SnapReverseHalf     /* $32 */
    .4byte  MapCollision_SnapReverseHalfMinus4 /* $33 */
    .4byte  MapCollision_SnapFlatUpperMinus4 /* $34 */
    .4byte  MapCollision_SnapForwardFull     /* $35 */
    .4byte  MapCollision_SnapForwardHalf     /* $36 */
    .4byte  MapCollision_SnapForwardHalfMinus4 /* $37 */
    .4byte  MapCollision_SnapFlatUpper       /* $38 */
    .4byte  MapCollision_SnapReverseFull     /* $39 */
    .4byte  MapCollision_SnapReverseHalf     /* $3A */
    .4byte  MapCollision_SnapReverseHalfMinus4 /* $3B */
    .4byte  MapCollision_SnapFlatUpperMinus4 /* $3C */
    .4byte  MapCollision_SnapForwardFull     /* $3D */
    .4byte  MapCollision_SnapForwardHalf     /* $3E */
    .4byte  MapCollision_SnapForwardHalfMinus4 /* $3F */

/* D1.w = Y offset. Probe Y+offset+8, center, then -8; accept bit-3 classes.
 * Hit shifts record Y for the selected probe and clears MotionY in the response.
 * No hit leaves D3.w = last sample and D4 untouched. Classes $28..$2F use
 * the eight-entry table; other accepted classes snap to the flat lower edge.
 * CCR result: Z=0 when a bit-3 class was snapped (D3.w=class), Z=1 when none of
 * the three probes found one.
 * @input A5.l record; initialized map with raw attributes $00..$7F
 * @input D1.w signed vertical-probe Y offset
 * @output D3.w snapped class or final missed sample
 * @output D4.w response code on a hit; retained on a miss
 * @trash D0 D1 D2 D7 A0
 * @effect May correct integer Y and clears MotionY on hit; no hardware writes.
 * @note Other GP preserved; CCR Z as above, X path-dependent, stack balanced.
 */
MapCollision_ProbeDownwardSlope:
    add.w  recScreenY(a5), d1
    .if GH_OPTIMIZE
    addq.w  #0x8, d1
    move.w  d1, d7
    add.w  CollisionMapOriginY.w, d7
    lsl.w  #0x4, d7
    andi.w  #0x1F80, d7
    move.w  recScreenX(a5), d0
    add.w  CollisionMapOriginX.w, d0
    lsr.w  #0x2, d0
    andi.w  #0x7E, d0
    add.w  d0, d7
    /* Probe 1: (X, Y+offset+8) */
    lea.l  SceneMap_ForegroundExpandedTileMap.l, a0
    move.w  (a0, d7.w), d0
    move.w  d0, d3
    andi.w  #0x7FF, d0
    lea.l  (SceneMap_CollisionAttributes-SceneMap_ForegroundExpandedTileMap)(a0), a0
    clr.w  d2
    move.b  (a0, d0.w), d2
    beq.s  MapCollision_Down_P2FromAttrs
    andi.w  #0x1800, d3
    beq.s  MapCollision_Down_P1Lookup
    lsr.w  #0x6, d3
    and.w  d2, d3
    lsr.w  #0x2, d3
    eor.w  d3, d2
MapCollision_Down_P1Lookup:
    lea.l  MapCollision_FlipTransformTable.l, a0
    move.b  (a0, d2.w), d2
    move.w  d2, d3
    btst  #0x3, d2
    beq.s  MapCollision_Down_P2Reload
    addq.w  #0x8, recScreenY(a5)
    .endif
    move.w  recScreenX(a5), d0
    moveq  #7, d7
    .if GH_OPTIMIZE
    bra.w  MapCollision_DispatchDownwardSlopeResponse
MapCollision_Down_P2Reload:
    lea.l  SceneMap_ForegroundExpandedTileMap.l, a0
    bra.s  MapCollision_Down_P2Run
MapCollision_Down_P2FromAttrs:
    lea.l  (SceneMap_ForegroundExpandedTileMap-SceneMap_CollisionAttributes)(a0), a0
MapCollision_Down_P2Run:
    /* Probe 2: (X, Y+offset) */
    subq.w  #0x8, d1
    subi.w  #0x80, d7
    andi.w  #0x1FFF, d7
    move.w  (a0, d7.w), d0
    move.w  d0, d3
    andi.w  #0x7FF, d0
    lea.l  (SceneMap_CollisionAttributes-SceneMap_ForegroundExpandedTileMap)(a0), a0
    clr.w  d2
    move.b  (a0, d0.w), d2
    beq.s  MapCollision_Down_P3FromAttrs
    andi.w  #0x1800, d3
    beq.s  MapCollision_Down_P2Lookup
    lsr.w  #0x6, d3
    and.w  d2, d3
    lsr.w  #0x2, d3
    eor.w  d3, d2
MapCollision_Down_P2Lookup:
    lea.l  MapCollision_FlipTransformTable.l, a0
    move.b  (a0, d2.w), d2
    .else
    addq.w  #0x8, d1
    jsr  MapCollision_QueryPointPreserveCoordinates.l
    .endif
    move.w  d2, d3
    btst  #0x3, d2
    .if GH_OPTIMIZE
    beq.s  MapCollision_Down_P3Reload
    move.w  recScreenX(a5), d0
    moveq  #7, d7
    bra.s  MapCollision_DispatchDownwardSlopeResponse
MapCollision_Down_P3Reload:
    lea.l  SceneMap_ForegroundExpandedTileMap.l, a0
    bra.s  MapCollision_Down_P3Run
MapCollision_Down_P3FromAttrs:
    lea.l  (SceneMap_ForegroundExpandedTileMap-SceneMap_CollisionAttributes)(a0), a0
MapCollision_Down_P3Run:
    /* Probe 3: (X, Y+offset-8) */
    .else
    beq.w  MapCollision_ProbeDownwardCenter
    addq.w  #0x8, recScreenY(a5)
    bra.w  MapCollision_DispatchDownwardSlopeResponse
MapCollision_ProbeDownwardCenter:
    .endif
    subq.w  #0x8, d1
    .if GH_OPTIMIZE
    subi.w  #0x80, d7
    andi.w  #0x1FFF, d7
    move.w  (a0, d7.w), d0
    move.w  d0, d3
    andi.w  #0x7FF, d0
    lea.l  (SceneMap_CollisionAttributes-SceneMap_ForegroundExpandedTileMap)(a0), a0
    clr.w  d2
    move.b  (a0, d0.w), d2
    beq.s  MapCollision_Down_MissZero
    andi.w  #0x1800, d3
    beq.s  MapCollision_Down_P3Lookup
    lsr.w  #0x6, d3
    and.w  d2, d3
    lsr.w  #0x2, d3
    eor.w  d3, d2
MapCollision_Down_P3Lookup:
    lea.l  MapCollision_FlipTransformTable.l, a0
    move.b  (a0, d2.w), d2
    .else
    jsr  MapCollision_QueryPointPreserveCoordinates.l
    .endif
    move.w  d2, d3
    btst  #0x3, d2
    .if GH_OPTIMIZE
    beq.s  MapCollision_ProbeDownwardSlopeReturn
    subq.w  #0x8, recScreenY(a5)
    move.w  recScreenX(a5), d0
    moveq  #7, d7
    bra.s  MapCollision_DispatchDownwardSlopeResponse
MapCollision_Down_MissZero:
    .else
    bne.w  MapCollision_DispatchDownwardSlopeResponse
    subq.w  #0x8, d1
    jsr  MapCollision_QueryPointPreserveCoordinates.l
    .endif
    move.w  d2, d3
    .if GH_OPTIMIZE == 0
    btst  #0x3, d2
    beq.w  MapCollision_ProbeDownwardSlopeReturn
    subq.w  #0x8, recScreenY(a5)
    bra.w  MapCollision_DispatchDownwardSlopeResponse
    .endif
MapCollision_ProbeDownwardSlopeReturn:
    rts
MapCollision_DispatchDownwardSlopeResponse:
    cmpi.w  #0x20, d2
    bmi.opt  MapCollision_SnapFlatLower
    cmpi.w  #0x38, d2
    bpl.opt  MapCollision_SnapFlatLower
    subi.w  #0x28, d2
    asl.w  #0x2, d2
    movea.w  d2, a0
    movea.l  MapCollision_SlopeResponseTable8(pc, a0.w), a0
    jmp  (a0)

/* Index = 4*(class-$28); bit-3 gating makes the reachable domain $28..$2F. */
MapCollision_SlopeResponseTable8:
    .4byte  MapCollision_SnapFlatLower       /* $28 */
    .4byte  MapCollision_SnapReverseFull     /* $29 */
    .4byte  MapCollision_SnapReverseHalf     /* $2A */
    .4byte  MapCollision_SnapReverseHalfMinus4 /* $2B */
    .4byte  MapCollision_SnapFlatUpperMinus4 /* $2C */
    .4byte  MapCollision_SnapForwardFull     /* $2D */
    .4byte  MapCollision_SnapForwardHalf     /* $2E */
    .4byte  MapCollision_SnapForwardHalfMinus4 /* $2F */

/* Response bodies: x=(sampleX+originX)&7, y=(sampleY+originY)&7.
 * Clear MotionY; add height-y to record Y. Heights: flat upper 0, lower 7,
 * upper-minus4 -4; reverse/forward full 7-x/x; reverse/forward half
 * 7-(x>>1)/(x>>1), with optional -4. D4.l=4/8/12/16/20 respectively.
 * Final MOVE.W D3,D3 preserves class and sets N/Z from it, V=C=0;
 * X survives the preceding correction arithmetic. */
MapCollision_SnapFlatUpper:
    .if GH_OPTIMIZE
    clr.l  recMotionY(a5)
    .else
    move.l  #0x0, recMotionY(a5)
    .endif
    move.w  CollisionMapOriginY.w, d0
    add.w  d0, d1
    and.w  d7, d1
    sub.w  d1, recScreenY(a5)
    moveq  #4, d4
    move.w  d3, d3
    rts
MapCollision_SnapFlatLower:
    .if GH_OPTIMIZE
    clr.l  recMotionY(a5)
    .else
    move.l  #0x0, recMotionY(a5)
    .endif
    move.w  CollisionMapOriginY.w, d0
    add.w  d0, d1
    and.w  d7, d1
    sub.w  d1, recScreenY(a5)
    addq.w  #0x7, recScreenY(a5)
    moveq  #4, d4
    move.w  d3, d3
    rts
MapCollision_SnapFlatUpperMinus4:
    .if GH_OPTIMIZE
    clr.l  recMotionY(a5)
    .else
    move.l  #0x0, recMotionY(a5)
    .endif
    move.w  CollisionMapOriginY.w, d0
    add.w  d0, d1
    and.w  d7, d1
    addq.w  #0x4, d1
    sub.w  d1, recScreenY(a5)
    moveq  #4, d4
    move.w  d3, d3
    rts
MapCollision_SnapReverseFull:
    .if GH_OPTIMIZE
    clr.l  recMotionY(a5)
    .else
    move.l  #0x0, recMotionY(a5)
    .endif
    add.w  CollisionMapOriginX.w, d0
    and.w  d7, d0
    eor.w  d7, d0
    add.w  CollisionMapOriginY.w, d1
    and.w  d7, d1
    sub.w  d1, d0
    add.w  d0, recScreenY(a5)
    moveq  #8, d4
    move.w  d3, d3
    rts
MapCollision_SnapForwardFull:
    .if GH_OPTIMIZE
    clr.l  recMotionY(a5)
    .else
    move.l  #0x0, recMotionY(a5)
    .endif
    add.w  CollisionMapOriginX.w, d0
    and.w  d7, d0
    add.w  CollisionMapOriginY.w, d1
    and.w  d7, d1
    sub.w  d1, d0
    add.w  d0, recScreenY(a5)
    moveq  #12, d4
    move.w  d3, d3
    rts
MapCollision_SnapReverseHalf:
    .if GH_OPTIMIZE
    clr.l  recMotionY(a5)
    .else
    move.l  #0x0, recMotionY(a5)
    .endif
    add.w  CollisionMapOriginX.w, d0
    asr.w  #0x1, d0
    andi.w  #0x3, d0
    eor.w  d7, d0
    add.w  CollisionMapOriginY.w, d1
    and.w  d7, d1
    sub.w  d1, d0
    add.w  d0, recScreenY(a5)
    moveq  #16, d4
    move.w  d3, d3
    rts
MapCollision_SnapReverseHalfMinus4:
    .if GH_OPTIMIZE
    clr.l  recMotionY(a5)
    .else
    move.l  #0x0, recMotionY(a5)
    .endif
    add.w  CollisionMapOriginX.w, d0
    asr.w  #0x1, d0
    andi.w  #0x3, d0
    eor.w  d7, d0
    add.w  CollisionMapOriginY.w, d1
    and.w  d7, d1
    sub.w  d1, d0
    subq.w  #0x4, d0
    add.w  d0, recScreenY(a5)
    moveq  #16, d4
    move.w  d3, d3
    rts
MapCollision_SnapForwardHalf:
    .if GH_OPTIMIZE
    clr.l  recMotionY(a5)
    .else
    move.l  #0x0, recMotionY(a5)
    .endif
    add.w  CollisionMapOriginX.w, d0
    asr.w  #0x1, d0
    andi.w  #0x3, d0
    add.w  CollisionMapOriginY.w, d1
    and.w  d7, d1
    sub.w  d1, d0
    add.w  d0, recScreenY(a5)
    moveq  #20, d4
    move.w  d3, d3
    rts
MapCollision_SnapForwardHalfMinus4:
    .if GH_OPTIMIZE
    clr.l  recMotionY(a5)
    .else
    move.l  #0x0, recMotionY(a5)
    .endif
    add.w  CollisionMapOriginX.w, d0
    asr.w  #0x1, d0
    andi.w  #0x3, d0
    add.w  CollisionMapOriginY.w, d1
    and.w  d7, d1
    sub.w  d1, d0
    subq.w  #0x4, d0
    add.w  d0, recScreenY(a5)
    moveq  #20, d4
    move.w  d3, d3
    rts
MapCollision_ResolveRightEdgeContact:
    add.w  CollisionMapOriginX.w, d0
    andi.w  #0x7, d0
    moveq  #8, d2
    sub.w  d0, d2
    add.w  d2, recScreenX(a5)
    moveq  #4, d4
    move.w  #0x14, d3
    rts
MapCollision_ResolveLeftEdgeContact:
    add.w  CollisionMapOriginX.w, d0
    andi.w  #0x7, d0
    addq.w  #0x1, d0
    sub.w  d0, recScreenX(a5)
    moveq  #8, d4
    move.w  #0x10, d3
    rts
MapCollision_ReportVerticalContactBypass:
    .if GH_OPTIMIZE
    clr.l  recMotionY(a5)
    .else
    move.l  #0x0, recMotionY(a5)
    .endif
    move.w  #0x38, d3
    move.w  #0x4, d4
    rts
MapCollision_ReportFlag2Bypass:
    move.w  #0x1c, d3
    rts
MapCollision_ReportFlag3Bypass:
    move.w  #0x18, d3
    rts
MapCollision_ClearSlopeResponse:
    moveq  #0, d4
    moveq  #0, d3
    rts
MapCollision_ResolveSpecialContactClass:
    cmpi.w  #0x0, d2
    beq.opt  MapCollision_ClearSpecialContactResponse
    cmpi.w  #0x18, d2
    beq.opt  MapCollision_ResolveSpecialLeftContact
    cmpi.w  #0x19, d2
    beq.opt  MapCollision_ResolveSpecialLeftContact
    cmpi.w  #0x1c, d2
    beq.opt  MapCollision_ResolveSpecialRightContact
    cmpi.w  #0x1d, d2
    beq.opt  MapCollision_ResolveSpecialRightContact
MapCollision_ClearSpecialContactResponse:
    moveq  #0, d4
    moveq  #0, d3
    rts
MapCollision_ResolveSpecialLeftContact:
    subq.w  #0x8, recScreenX(a5)
    bra.opt  MapCollision_ResolveLeftEdgeContact
MapCollision_ResolveSpecialRightContact:
    addq.w  #0x8, recScreenX(a5)
    bra.w  MapCollision_ResolveRightEdgeContact
/* No rooted predecessor to this fragment; the branch above does not fall in. */
    moveq  #0, d3
    moveq  #0, d4
    rts

/*
 * A0 returns a player, never null. Zero active mask defaults to P1. Frame word
 * bit 10 selects the first candidate; require its active bit AND (CollisionPolicy
 * bit 2 OR RenderState HIGH BYTE bit 7). Policy bit 2 bypasses the render test.
 * Rejection returns the opposite player WITHOUT validating it. Trash D0.w,A0;
 * @output A0.l player record, never null; opposite fallback may be ineligible
 * @trash D0
 * @effect Reads player eligibility/frame/mask; no RAM, queue or hardware writes.
 * @note Other GP and upper D0 word preserved; CCR is not a validity result.
 */
PickTargetPlayerByFrameBit:
    tst.b  ActivePlayerMask.w
    beq.opt  PickTargetPlayerByFrameBit_DefaultPlayer1
    move.w  SceneFrameCounter.w, d0
    andi.w  #0x400, d0
    bne.opt  PickTargetPlayerByFrameBit_TryPlayer2
    movea.w  #Player1Record, a0
    btst  #ActivePlayer1Bit, ActivePlayerMask.w
    beq.opt  PickTargetPlayerByFrameBit_DefaultPlayer2
    btst  #CollisionPolicy_IgnoreDamageBit, recCollisionPolicy(a0)
    bne.opt  PickTargetPlayerByFrameBit_Return
    btst  #RecControl_RenderEnabledBit, recRenderState(a0)
    beq.opt  PickTargetPlayerByFrameBit_DefaultPlayer2
    rts
PickTargetPlayerByFrameBit_TryPlayer2:
    movea.w  #Player2Record, a0
    btst  #ActivePlayer2Bit, ActivePlayerMask.w
    beq.opt  PickTargetPlayerByFrameBit_DefaultPlayer1
    btst  #CollisionPolicy_IgnoreDamageBit, recCollisionPolicy(a0)
    bne.opt  PickTargetPlayerByFrameBit_Return
    btst  #RecControl_RenderEnabledBit, recRenderState(a0)
    beq.opt  PickTargetPlayerByFrameBit_DefaultPlayer1
    rts
PickTargetPlayerByFrameBit_DefaultPlayer1:
    movea.w  #Player1Record, a0
    rts
PickTargetPlayerByFrameBit_DefaultPlayer2:
    movea.w  #Player2Record, a0
PickTargetPlayerByFrameBit_Return:
    rts

/*
 * A5 address bit 5 splits candidates only when both players are active; use
 * the same policy-bit OR render-bit test and unchecked opposite fallback.
 * Single active player is returned without that test; neither defaults to P1.
 * A0 = target; D0.w changes only in the split path. Other GP preserved.
 * @input A5.l caller record address; bit 5 splits candidates
 * @output A0.l player record, never null; opposite fallback may be ineligible
 * @trash D0
 * @effect Reads player eligibility/mask; no RAM, queue or hardware writes.
 * @note Other GP and upper D0 word preserved; CCR path-dependent, not validity.
 */
PickTargetPlayerByRecordAddress:
    btst  #ActivePlayer1Bit, ActivePlayerMask.w
    beq.opt  PickTargetPlayerByRecordAddress_CheckPlayer2
    btst  #ActivePlayer2Bit, ActivePlayerMask.w
    bne.opt  PickTargetPlayerByRecordAddress_SplitByRecordSlot
PickTargetPlayerByRecordAddress_SelectPlayer1:
    movea.w  #Player1Record, a0
    rts
PickTargetPlayerByRecordAddress_CheckPlayer2:
    btst  #ActivePlayer2Bit, ActivePlayerMask.w
    beq.opt  PickTargetPlayerByRecordAddress_DefaultPlayer1
PickTargetPlayerByRecordAddress_SelectPlayer2:
    movea.w  #Player2Record, a0
    rts
PickTargetPlayerByRecordAddress_SplitByRecordSlot:
    move.w  a5, d0
    andi.w  #0x20, d0
    bne.opt  PickTargetPlayerByRecordAddress_TryPlayer2
    movea.w  #Player1Record, a0
    btst  #CollisionPolicy_IgnoreDamageBit, recCollisionPolicy(a0)
    bne.opt  PickTargetPlayerByRecordAddress_SelectPlayer1
    btst  #RecControl_RenderEnabledBit, recRenderState(a0)
    beq.opt  PickTargetPlayerByRecordAddress_SelectPlayer2
    movea.w  #Player1Record, a0
    rts
PickTargetPlayerByRecordAddress_TryPlayer2:
    movea.w  #Player2Record, a0
    btst  #CollisionPolicy_IgnoreDamageBit, recCollisionPolicy(a0)
    bne.opt  PickTargetPlayerByRecordAddress_SelectPlayer2
    btst  #RecControl_RenderEnabledBit, recRenderState(a0)
    beq.opt  PickTargetPlayerByRecordAddress_SelectPlayer1
    movea.w  #Player2Record, a0
    rts
PickTargetPlayerByRecordAddress_DefaultPlayer1:
    movea.w  #Player1Record, a0
    rts

/*
 * A5 = caller. A0 = target, D0.w = absolute horizontal word delta,
 * D1.w = SIGNED horizontal delta (not merely its sign), D5.w = signed Y delta.
 * Single active player is unconditional. With both, test P1 then P2 using the
 * policy/render OR above; fallback is unchecked. Otherwise compare X magnitudes;
 * P2 wins ties. N-only CMP requires magnitudes <=$7FFF; NEG.W leaves -$8000
 * as $8000. Neither active gives A0=P1,D0.w=D1.w=$FFFF,D5.w=0,Z=1,N=V=C=0.
 * Trash D0-D2,D5,A0-A1; other GP preserved. Word operations usually retain upper
 * words, but P2 distance selection EXGs FULL D0/D2 and D1/D5. Upper-word ownership
 * and CCR are path-dependent.
 * @input A5.l caller record, integer XY used for signed word deltas
 * @output A0.l selected player; P1 even when neither player is active
 * @output D0.w horizontal magnitude, or $FFFF when neither active
 * @output D1.w signed horizontal delta, or $FFFF when neither active
 * @output D5.w signed vertical delta, or zero when neither active
 * @trash D2 A1
 * @effect Reads player eligibility/positions; no RAM, queue or hardware writes.
 * @note Other GP preserved; CCR/X path-dependent, upper SR retained, stack balanced.
 */
DeltaToNearerPlayer:
    movea.w  #Player1Record, a0
    .if GH_OPTIMIZE
    move.b  ActivePlayerMask.w, d0
    subq.b  #ActivePlayer1Mask, d0
    bne.s  DeltaToNearerPlayer_NonP1Only
    .else
    btst  #ActivePlayer1Bit, ActivePlayerMask.w
    bne.w  DeltaToNearerPlayer_CheckPlayer2
    btst  #ActivePlayer2Bit, ActivePlayerMask.w
    bne.w  DeltaToNearerPlayer_UsePlayer2
    bra.w  DeltaToNearerPlayer_ReportNoTarget
DeltaToNearerPlayer_CheckPlayer2:
    btst  #ActivePlayer2Bit, ActivePlayerMask.w
    bne.w  DeltaToNearerPlayer_CompareBothPlayers
    .endif
DeltaToNearerPlayer_UsePlayer1:
    move.w  recScreenX(a0), d0
    sub.w  recScreenX(a5), d0
    .if GH_OPTIMIZE
DeltaToNearerPlayer_NormalizeSingleTargetDistance:
    move.w  d0, d1
    bpl.s  DeltaToNearerPlayer_ComputeVerticalDelta
    neg.w  d0
DeltaToNearerPlayer_ComputeVerticalDelta:
    move.w  recScreenY(a0), d5
    sub.w  recScreenY(a5), d5
    rts
DeltaToNearerPlayer_NonP1Only:
    addq.b  #ActivePlayer1Mask, d0
    btst  #ActivePlayer1Bit, d0
    bne.s  DeltaToNearerPlayer_CheckPlayer2
    btst  #ActivePlayer2Bit, d0
    bne.s  DeltaToNearerPlayer_UsePlayer2
    move.w  #0xffff, d0
    move.w  #0xffff, d1
    move.w  #0x0, d5
    rts
DeltaToNearerPlayer_CheckPlayer2:
    btst  #ActivePlayer2Bit, d0
    beq.s  DeltaToNearerPlayer_UsePlayer1
DeltaToNearerPlayer_CompareBothPlayers:
    movea.w  #Player2Record, a1
    btst  #CollisionPolicy_IgnoreDamageBit, recCollisionPolicy(a0)
    bne.s  DeltaToNearerPlayer_CheckPlayer2Liveness
    btst  #RecControl_RenderEnabledBit, recRenderState(a0)
    beq.s  DeltaToNearerPlayer_UsePlayer2
DeltaToNearerPlayer_CheckPlayer2Liveness:
    btst  #CollisionPolicy_IgnoreDamageBit, recCollisionPolicy(a1)
    bne.s  DeltaToNearerPlayer_MeasurePlayer1Distance
    btst  #RecControl_RenderEnabledBit, recRenderState(a1)
    beq.s  DeltaToNearerPlayer_UsePlayer1
DeltaToNearerPlayer_MeasurePlayer1Distance:
    move.w  recScreenX(a5), d5
    move.w  recScreenX(a0), d0
    sub.w  d5, d0
    move.w  d0, d1
    bpl.s  DeltaToNearerPlayer_MeasurePlayer2Distance
    neg.w  d0
DeltaToNearerPlayer_MeasurePlayer2Distance:
    move.w  recScreenX(a1), d2
    sub.w  d5, d2
    move.w  d2, d5
    bpl.s  DeltaToNearerPlayer_SelectNearestDistance
    neg.w  d2
DeltaToNearerPlayer_SelectNearestDistance:
    cmp.w  d2, d0
    bmi.s  DeltaToNearerPlayer_ComputeVerticalDelta
    exg  d2, d0
    exg  d5, d1
    movea.w  a1, a0
    bra.s  DeltaToNearerPlayer_ComputeVerticalDelta
    .else
    bra.w  DeltaToNearerPlayer_NormalizeSingleTargetDistance
    .endif
DeltaToNearerPlayer_UsePlayer2:
    movea.w  #Player2Record, a0
    move.w  recScreenX(a0), d0
    sub.w  recScreenX(a5), d0
    bra.w  DeltaToNearerPlayer_NormalizeSingleTargetDistance
    .if GH_OPTIMIZE == 0
DeltaToNearerPlayer_CompareBothPlayers:
    movea.w  #Player2Record, a1
    btst  #CollisionPolicy_IgnoreDamageBit, recCollisionPolicy(a0)
    bne.w  DeltaToNearerPlayer_CheckPlayer2Liveness
    btst  #RecControl_RenderEnabledBit, recRenderState(a0)
    beq.w  DeltaToNearerPlayer_UsePlayer2
DeltaToNearerPlayer_CheckPlayer2Liveness:
    btst  #CollisionPolicy_IgnoreDamageBit, recCollisionPolicy(a1)
    bne.w  DeltaToNearerPlayer_MeasurePlayer1Distance
    btst  #RecControl_RenderEnabledBit, recRenderState(a1)
    beq.w  DeltaToNearerPlayer_UsePlayer1
DeltaToNearerPlayer_MeasurePlayer1Distance:
    move.w  recScreenX(a0), d0
    sub.w  recScreenX(a5), d0
    move.w  d0, d1
    bpl.w  DeltaToNearerPlayer_MeasurePlayer2Distance
    neg.w  d0
DeltaToNearerPlayer_MeasurePlayer2Distance:
    move.w  recScreenX(a1), d2
    sub.w  recScreenX(a5), d2
    move.w  d2, d5
    bpl.w  DeltaToNearerPlayer_SelectNearestDistance
    neg.w  d2
DeltaToNearerPlayer_SelectNearestDistance:
    cmp.w  d2, d0
    bmi.w  DeltaToNearerPlayer_ComputeVerticalDelta
    exg  d2, d0
    exg  d5, d1
    movea.w  a1, a0
    bra.w  DeltaToNearerPlayer_ComputeVerticalDelta
DeltaToNearerPlayer_ReportNoTarget:
    move.w  #0xffff, d0
    move.w  #0xffff, d1
    move.w  #0x0, d5
    rts
DeltaToNearerPlayer_NormalizeSingleTargetDistance:
    move.w  d0, d1
    bpl.w  DeltaToNearerPlayer_ComputeVerticalDelta
    neg.w  d0
DeltaToNearerPlayer_ComputeVerticalDelta:
    move.w  recScreenY(a0), d5
    sub.w  recScreenY(a5), d5
    rts
    .endif

/*
 * Same single/none and P1-then-P2 OR/fallback policy as the nearer selector.
 * With both eligible, choose lower bounded nonnegative vitality (N-only CMP).
 * Tie reads memory BYTE at SceneFrameCounter: bit 1 of its HIGH BYTE is word
 * bit 9, not word bit 1; clear selects P1, set P2. A0=target, trash D0.w on
 * comparison; other GP preserved.
 * @output A0.l player record, never null; fallback may be ineligible
 * @trash D0
 * @effect Reads vitality, eligibility/mask/frame; no RAM, queue or hardware writes.
 * @note Upper D0 word preserved; CCR path-dependent, not a validity result.
 */
PickTargetPlayerByVitality:
    movea.w  #Player1Record, a0
    btst  #ActivePlayer1Bit, ActivePlayerMask.w
    bne.opt  PickTargetPlayerByVitality_CheckPlayer2
    btst  #ActivePlayer2Bit, ActivePlayerMask.w
    bne.opt  PickTargetPlayerByVitality_ReturnPlayer2
    bra.opt  PickTargetPlayerByVitality_ReturnPlayer1
PickTargetPlayerByVitality_CheckPlayer2:
    btst  #ActivePlayer2Bit, ActivePlayerMask.w
    bne.opt  PickTargetPlayerByVitality_CheckPlayer1Liveness
PickTargetPlayerByVitality_ReturnPlayer1:
    rts
PickTargetPlayerByVitality_ReturnPlayer2:
    movea.w  #Player2Record, a0
    rts
PickTargetPlayerByVitality_CheckPlayer1Liveness:
    btst  #CollisionPolicy_IgnoreDamageBit, recCollisionPolicy(a0)
    bne.opt  PickTargetPlayerByVitality_CheckPlayer2Liveness
    btst  #RecControl_RenderEnabledBit, recRenderState(a0)
    beq.opt  PickTargetPlayerByVitality_ReturnPlayer2
PickTargetPlayerByVitality_CheckPlayer2Liveness:
    btst  #0x2, (Player2Record+recCollisionPolicy).w
    bne.opt  PickTargetPlayerByVitality_CompareHealth
    btst  #0x7, (Player2Record+recRenderState).w
    beq.opt  PickTargetPlayerByVitality_ReturnPlayer1
PickTargetPlayerByVitality_CompareHealth:
    move.w  recVitality(a0), d0
    cmp.w  Player2Vitality.w, d0
    beq.opt  PickTargetPlayerByVitality_BreakTieByFrame
    bmi.opt  PickTargetPlayerByVitality_ReturnPlayer1
    bra.opt  PickTargetPlayerByVitality_ReturnPlayer2
PickTargetPlayerByVitality_BreakTieByFrame:
    btst  #0x1, SceneFrameCounter.w
    beq.opt  PickTargetPlayerByVitality_ReturnPlayer1
    bra.opt  PickTargetPlayerByVitality_ReturnPlayer2

/*
 * Unrooted private entry. Every fourth frame increment four line targets and
 * step the selected palette effect. Mask $E000 selects THREE lines, not four.
 * Final comparison to 7 feeds no branch; there is no stop condition.
 * Trash D0.w; other GP preserved by the worker. Writes targets, line mask,
 * effect step and selected current-palette colors, not CRAM directly. CCR is
 * skipped-frame AND or eligible-frame CMP; no shared success convention.
 */
AdvanceFourFadeTargetsEveryFourthFrame:
    move.w  SceneFrameCounter.w, d0
    andi.w  #0x3, d0
    bne.opt  AdvanceFourFadeTargetsEveryFourthFrame_Return
    addq.w  #0x1, PaletteEffectLine0Value.w
    addq.w  #0x1, PaletteEffectLine1Value.w
    addq.w  #0x1, PaletteEffectLine2Value.w
    addq.w  #0x1, PaletteEffectLine3Value.w
    move.w  #PaletteEffect_Lines0To2, PaletteEffectLineMask.w
    jsr  PaletteFade_SetTargetAndStep.l
    cmpi.w  #0x7, PaletteEffectLine0Value.w
AdvanceFourFadeTargetsEveryFourthFrame_Return:
    rts

/*
 * A0 = aligned first record below $FFFFE000; D0.w/D1.w = selectors to retain.
 * Probe caller's first record even before the end test, then stride $60 to E000;
 * also probe fixed A800 and four C800..C920 slots (C980 exclusive). This does
 * NOT scan player-auxiliary pools. Nonzero unmatched selectors become
 * InactiveRecord/$1000: scheduler retirement, not immediate full clear.
 * A0 ends at C980; all data and other address registers preserved.
 * Final CMPA: N=V=C=0,Z=1,X unchanged. Only type/render words are written.
 * @input A0.l aligned first record below $FFFFE000, stride $60 to end
 * @input D0.w first selector to retain
 * @input D1.w second selector to retain
 * @output A0.l $FFFFC980, final sweep end
 * @effect Marks unmatched nonzero records inactive/retiring; no clear or hardware.
 * @note D0/D1 and all other GP preserved; stack balanced, CCR as above.
 */
RetireNonmatchingRecordsInAllPools:
    bsr.opt  RetireRecordUnlessSelectorMatches
    lea.l  ObjectRecordSize(a0), a0
    cmpa.w  #MainObjectPoolEnd, a0
    bmi.opt  RetireNonmatchingRecordsInAllPools
    movea.w  #AuxiliaryObjectRecord, a0
    bsr.opt  RetireRecordUnlessSelectorMatches
    movea.w  #MainObjectPoolStart, a0
RetireMatchingRecords_C800PoolLoop:
    bsr.opt  RetireRecordUnlessSelectorMatches
    lea.l  ObjectRecordSize(a0), a0
    cmpa.w  #FixedRecordC980, a0
    bmi.opt  RetireMatchingRecords_C800PoolLoop
    rts
RetireRecordUnlessSelectorMatches:
    cmpi.w  #ObjectSelector_EmptyRecord, recType(a0)
    beq.opt  RetireRecordUnlessSelectorMatches_Return
    cmp.w  recType(a0), d0
    beq.opt  RetireRecordUnlessSelectorMatches_Return
    cmp.w  recType(a0), d1
    beq.opt  RetireRecordUnlessSelectorMatches_Return
    move.w  #ObjectSelector_InactiveRecord, recType(a0)
    move.w  #RecControl_Retire, recRenderState(a0)
RetireRecordUnlessSelectorMatches_Return:
    rts

/*
 * Seven stage byte offsets 0,4,...,$18 select three native CRAM words for
 * colors 9..11 of line 3, mirrored in current and target RAM buffers.
 * D0.w = stage offset, A0 = source cursor advanced by six; trash only D0.w/A0.
 * Stage $18 additionally writes the fixed line-2 triple and leaves A0 at its
 * end. Direct-A0 entry still requires D0.w for that test; it consumes six bytes.
 * No CRAM submission. CCR is CMP (non-$18) or final color MOVE ($18); X retained.
 * @input StageSelectionOffset.w $00..$18 in steps of four
 * @output D0.w stage selection; upper word retained
 * @output A0.l consumed primary triple end, or fixed extra triple end at $18
 * @effect Mirrors line-3 colors 9..11; stage $18 also mirrors fixed line-2 triple.
 * @note Other GP preserved; no hardware or queue write, balanced stack.
 */
Palette_LoadStagePrimaryTriple:
    move.w  StageSelectionOffset.w, d0

/*
 * Alternate entry for callers that already supply the stage-table byte
 * offset in D0.
 * @input D0.w stage offset $00..$18 in steps of four
 * @output A0.l consumed primary triple end, or fixed extra triple end at $18
 * @effect Same palette-buffer writes as Palette_LoadStagePrimaryTriple.
 * @note All other GP preserved, including D0; CCR CMP or final color MOVE,
 *       X retained; no CRAM or queue submission.
 */
Palette_LoadPrimaryTripleFromOffsetD0:
    movea.l  #StagePrimaryTripleTable, a0
    movea.l  (a0, d0.w), a0
/*
 * Alternate entry for callers that already supply the three-word palette
 * record in A0.  D0 still controls the stage-$18 secondary-palette special case.
 * @input A0.l even readable three-word color record
 * @input D0.w $18 enables fixed line-2 triple; any other value skips it
 * @output A0.l source+6, or fixed extra triple end at $18
 * @effect Mirrors line-3 colors 9..11, optionally fixed line-2 colors 9..11.
 * @note Other GP preserved; CCR CMP or final color MOVE, X retained.
 *       No CRAM or queue submission; source/length unchecked.
 */
Palette_WritePrimaryTripleFromA0:
    move.w  (a0), (CurrentPaletteBuffer+PaletteBuffer_Line3Color9Offset).w
    move.w  (a0)+, (TargetPaletteBuffer+PaletteBuffer_Line3Color9Offset).w
    move.w  (a0), (CurrentPaletteBuffer+PaletteBuffer_Line3Color9Offset+2).w
    move.w  (a0)+, (TargetPaletteBuffer+PaletteBuffer_Line3Color9Offset+2).w
    move.w  (a0), (CurrentPaletteBuffer+PaletteBuffer_Line3Color9Offset+4).w
    move.w  (a0)+, (TargetPaletteBuffer+PaletteBuffer_Line3Color9Offset+4).w
    cmpi.w  #0x18, d0
    bne.opt  Palette_WritePrimaryTripleReturn
    movea.l  #PaletteTriple_Primary_DicePalace, a0
    move.w  (a0), (CurrentPaletteBuffer+PaletteBuffer_Line2Color9Offset).w
    move.w  (a0)+, (TargetPaletteBuffer+PaletteBuffer_Line2Color9Offset).w
    move.w  (a0), (CurrentPaletteBuffer+PaletteBuffer_Line2Color9Offset+2).w
    move.w  (a0)+, (TargetPaletteBuffer+PaletteBuffer_Line2Color9Offset+2).w
    move.w  (a0), (CurrentPaletteBuffer+PaletteBuffer_Line2Color9Offset+4).w
    move.w  (a0)+, (TargetPaletteBuffer+PaletteBuffer_Line2Color9Offset+4).w
Palette_WritePrimaryTripleReturn:
    rts

/*
 * Native stage-pointer table; palette sources are editable 0BGR fragments.
 * Five stage triples plus hit-flash and Bravoo Man formation triples.
 */
StagePrimaryTripleTable:
    .4byte  PaletteTriple_Primary_Default /* stage offset $00 */
    .4byte  PaletteTriple_Primary_UndergroundMine /* stage offset $04 */
    .4byte  PaletteTriple_Primary_FlyingBattleship /* stage offset $08 */
    .4byte  PaletteTriple_Primary_DicePalace /* stage offset $0C */
    .4byte  PaletteTriple_Primary_Default /* stage offset $10 */
    .4byte  PaletteTriple_Primary_Default /* stage offset $14 */
    .4byte  PaletteTriple_Primary_FinalStage /* stage offset $18 */

PaletteTriple_Primary_Default:
/*
 * @developer_asset assets/source/palettes/standalone/shared_primary_triples.json $02A198 $02A1C2
 */
    .incbin "../../assets/generated/palettes/shared_primary_triples.bin",0x00,0x06
PaletteTriple_Primary_UndergroundMine:
    .incbin "../../assets/generated/palettes/shared_primary_triples.bin",0x06,0x06
PaletteTriple_Primary_FlyingBattleship:
    .incbin "../../assets/generated/palettes/shared_primary_triples.bin",0x0C,0x06
PaletteTriple_Primary_DicePalace:
    .incbin "../../assets/generated/palettes/shared_primary_triples.bin",0x12,0x06
PaletteTriple_Primary_FinalStage:
    .incbin "../../assets/generated/palettes/shared_primary_triples.bin",0x18,0x06
PaletteTriple_Primary_CarrierHit:
    .incbin "../../assets/generated/palettes/shared_primary_triples.bin",0x1E,0x06
PaletteTriple_Primary_BravooMan:
    .incbin "../../assets/generated/palettes/shared_primary_triples.bin",0x24,0x06

/*
 * Force D0.l=0 and write only line-2 colors 9..11 (no primary write).
 * A0 consumes the triple; other GP preserved, final color MOVE sets N/Z,V=C=0.
 * @output D0.l zero
 * @output A0.l default secondary triple end
 * @effect Mirrors default line-2 colors 9..11; no CRAM or queue submission.
 * @note X retained, upper SR unchanged, balanced stack.
 */
Palette_LoadDefaultSecondaryTriple:
    moveq  #0, d0
    bra.opt  Palette_LoadSecondaryTripleFromOffsetD0
/* First perform the primary load, then overwrite line-2 colors 9..11 with
 * the stage secondary triple. At $18 this overwrites primary's fixed extra
 * triple.
 * @input StageSelectionOffset.w $00..$18 in steps of four
 * @output D0.w stage selection; upper word retained
 * @output A0.l selected secondary triple end
 * @effect Mirrors primary line-3 then secondary line-2 colors 9..11.
 * @note Other GP preserved; final color MOVE sets N/Z,V=C=0,X retained.
 *       No hardware or queue submission; no table guard.
 */
Palette_LoadStageSecondaryTriple:
    bsr.w  Palette_LoadStagePrimaryTriple
    move.w  StageSelectionOffset.w, d0
Palette_LoadSecondaryTripleFromOffsetD0:
    movea.l  #StageSecondaryTripleTable, a0
    movea.l  (a0, d0.w), a0
/*
 * A0 = three-word source; advance by six and mirror line-2 colors 9..11 in
 * current/target RAM. D0 and all other GP preserved; N/Z from final color,
 * V=C=0,X retained. Direct entry does not call the primary loader.
 * @input A0.l even readable three-word color record
 * @output A0.l source+6
 * @effect Mirrors line-2 colors 9..11; no CRAM or queue submission.
 * @note Other GP and upper SR preserved; source/length unchecked, stack balanced.
 */
Palette_WriteSecondaryTripleFromA0:
    move.w  (a0), (CurrentPaletteBuffer+PaletteBuffer_Line2Color9Offset).w
    move.w  (a0)+, (TargetPaletteBuffer+PaletteBuffer_Line2Color9Offset).w
    move.w  (a0), (CurrentPaletteBuffer+PaletteBuffer_Line2Color9Offset+2).w
    move.w  (a0)+, (TargetPaletteBuffer+PaletteBuffer_Line2Color9Offset+2).w
    move.w  (a0), (CurrentPaletteBuffer+PaletteBuffer_Line2Color9Offset+4).w
    move.w  (a0)+, (TargetPaletteBuffer+PaletteBuffer_Line2Color9Offset+4).w
    rts

StageSecondaryTripleTable:
    .4byte  PaletteTriple_Secondary_Default /* stage offset $00 */
    .4byte  PaletteTriple_Secondary_UndergroundMine /* stage offset $04 */
    .4byte  PaletteTriple_Secondary_Default /* stage offset $08 */
    .4byte  PaletteTriple_Secondary_DicePalace /* stage offset $0C */
    .4byte  PaletteTriple_Secondary_Stage5 /* stage offset $10 */
    .4byte  PaletteTriple_Secondary_Default /* stage offset $14 */
    .4byte  PaletteTriple_Secondary_Default /* stage offset $18 */

PaletteTriple_Secondary_Default:
/*
 * @developer_asset assets/source/palettes/standalone/shared_secondary_triples.json $02A210 $02A22E
 */
    .incbin "../../assets/generated/palettes/shared_secondary_triples.bin",0x00,0x06
PaletteTriple_Secondary_UndergroundMine:
    .incbin "../../assets/generated/palettes/shared_secondary_triples.bin",0x06,0x06
PaletteTriple_Secondary_DicePalace:
    .incbin "../../assets/generated/palettes/shared_secondary_triples.bin",0x0C,0x06
PaletteTriple_Secondary_Stage5:
    .incbin "../../assets/generated/palettes/shared_secondary_triples.bin",0x12,0x06
PaletteTriple_Secondary_CarrierDefeated:
    .incbin "../../assets/generated/palettes/shared_secondary_triples.bin",0x18,0x06

/*
 * D2.w = full 16-bit angle. First reduce to even byte index
 * 2*floor(unsigned(angle)/256), THEN round with stride/2 bias and wrap.
 * D0.w = stride-64/32/16 bucket (8/16/32 directions); D2.w = fine index.
 * Other GP and upper D0/D2 words preserved. Final AND: N=V=C=0,Z=(bucket==0),
 * X=0 for valid fine indices. Reduced entry changes only D0.w, preserving D2.
 * @input D2.w full angle
 * @output D0.w stride-64 bucket, eight directions
 * @output D2.w fine even index $000..$1FE
 * @effect No RAM, queue or hardware writes.
 * @note Other GP and upper D0/D2 words preserved; CCR/X as above.
 */
Angle_QuantizeD2To64:
    asr.w  #0x7, d2
    andi.w  #0x1fe, d2
/*
 * Secondary entry for callers whose earlier fine quantizer has already reduced
 * D2 to the even 0..510 table-index domain. It leaves that fine result in D2.
 * @input D2.w even fine index $000..$1FE
 * @output D0.w stride-64 bucket, eight directions
 * @effect No RAM, queue or hardware writes.
 * @note Other GP and upper D0 word preserved; N=V=C=X=0, Z iff bucket zero.
 */
Angle_QuantizeReducedD2To64:
    move.w  d2, d0
    addi.w  #0x20, d0
    andi.w  #0x1c0, d0
    rts
/* Reduce full angle, then round to sixteen animation directions.
 * @input D2.w full angle
 * @output D0.w stride-32 bucket
 * @output D2.w fine even index $000..$1FE
 * @effect No RAM, queue or hardware writes.
 * @note Other GP and upper D0/D2 words preserved; N=V=C=X=0, Z iff bucket zero.
 */
Angle_QuantizeD2To32:
    asr.w  #0x7, d2
    andi.w  #0x1fe, d2
    move.w  d2, d0
    addi.w  #0x10, d0
    andi.w  #0x1e0, d0
    rts
/* Reduce full angle, then round to thirty-two animation directions.
 * @input D2.w full angle
 * @output D0.w stride-16 bucket
 * @output D2.w fine even index $000..$1FE
 * @effect No RAM, queue or hardware writes.
 * @note Other GP and upper D0/D2 words preserved; N=V=C=X=0, Z iff bucket zero.
 */
Angle_QuantizeD2To16:
    asr.w  #0x7, d2
    andi.w  #0x1fe, d2
    move.w  d2, d0
    addq.w  #0x8, d0
    andi.w  #0x1f0, d0
    rts

/*
 * Three immediate-ID entries share the same gate: frame word &7 == 0.
 * Skip preserves queue, leaves phase in D0.w and N=V=C=0,Z=0. Eligible call
 * tails to sound enqueue: Z=0 accepted, Z=1 full queue with D0.b=0; not a
 * uniform "sound played" result. Trash D0.w only; other GP preserved.
 * No direct sound hardware write. X is unchanged by gate and queue worker.
 * @trash D0
 * @effect Eligible frame attempts to queue $CA; skip/full queue writes nothing.
 * @note Upper D0 word and all other GP preserved; queue Z is not a played flag.
 */
RequestSoundCAEveryEighthFrame:
    move.w  SceneFrameCounter.w, d0
    andi.w  #0x7, d0
    bne.opt  RequestSoundCAEveryEighthFrame_Return
    move.b  #0xca, d0
    jmp  SoundCommandQueue_Enqueue.l
RequestSoundCAEveryEighthFrame_Return:
    rts
/* Same eighth-frame gate as RequestSoundCAEveryEighthFrame, with sound $BE.
 * @trash D0
 * @effect Eligible frame attempts enqueue; no RAM write on skip/full queue.
 * @note D0.w=phase on skip; Z=0 on skip/accepted, Z=1 on full queue.
 *       X/upper D0 and other GP preserved; no direct hardware write.
 */
RequestSoundBEEveryEighthFrame:
    move.w  SceneFrameCounter.w, d0
    andi.w  #0x7, d0
    bne.opt  RequestSoundBEEveryEighthFrame_Return
    move.b  #0xbe, d0
    jmp  SoundCommandQueue_Enqueue.l
RequestSoundBEEveryEighthFrame_Return:
    rts

/* Same eighth-frame gate as RequestSoundCAEveryEighthFrame, with sound $C6.
 * @trash D0
 * @effect Eligible frame attempts enqueue; no RAM write on skip/full queue.
 * @note D0.w=phase on skip; Z=0 on skip/accepted, Z=1 on full queue.
 *       X/upper D0 and other GP preserved; no direct hardware write.
 */
RequestSoundC6EveryEighthFrame:
    move.w  SceneFrameCounter.w, d0
    andi.w  #0x7, d0
    bne.opt  RequestSoundC6EveryEighthFrame_Return
    move.b  #0xc6, d0
    jmp  SoundCommandQueue_Enqueue.l
RequestSoundC6EveryEighthFrame_Return:
    rts

/*
 * D6.w=((SceneFrameCounter ASR 1)&$1F)+RunningRankSpeed (word wrap),
 * D7.l=zero-extended RandomState_Byte1; no RNG advance or RAM writes.
 * Final CMP: C iff unsigned D6.w<D7.w, Z iff equal; N/V are subtraction
 * flags, X from ADD.W (0 for authored speed 0..$3F). Preserve D6 high word
 * and every GP register except D6/D7. Smash Daisaku rejects on C=1.
 * @output D6.w wrapped rank-speed-plus-frame-phase sum
 * @output D7.l zero-extended existing random byte
 * @output CCR C iff unsigned sum < random byte; Z iff equal
 * @effect No RNG advance, RAM, queue or hardware write.
 * @note Upper D6 and other GP preserved; upper SR retained, stack balanced.
 */
SceneTiming_CompareRankSpeedPlusFramePhaseToRandomByte:
    move.w  SceneFrameCounter.w, d6
    asr.w  #0x1, d6
    andi.w  #0x1f, d6
    add.w  RunningRankSpeed.w, d6
    moveq  #0, d7
    move.b  RandomState_Byte1.w, d7
    cmp.w  d7, d6
    rts
/* Registry $0378, installation unrooted. Each pass reinstalls one-sprite
 * render fields, moves integer XY one pixel per controller-2 direction
 * (opposites cancel), then calls Ground/Walls responses. No own phase, child,
 * resource command, allocation or retirement. Fractions remain; map response
 * may clear MotionY.
 * @input A5.l walker record; initialized map with raw attributes $00..$7F
 * @trash D0-D4 D7 A0
 * @effect Reinstalls sprite fields and moves integer XY; map may clear MotionY.
 * @note D5-D6/A1-A6 preserved; CCR/X path-dependent, stack balanced.
 *       No direct hardware, resource command or queue submission.
 */
PadControlledGroundWalker_Update:
    move.w  #RecControl_RenderMoving, recRenderState(a5)
    ori.w  #RecControl_RenderEnabled, recRenderState(a5)
    move.w  #0x4B5|VDP_TilePriority, recTileAttributes(a5)
    move.w  #SingleSprite_Size16x16, recSingleSpriteSizeAndLink(a5)
    move.w  #SingleSprite_Center16x16, recSingleSpriteXOffset(a5)
    btst  #PadButton_UpBit, Controller2_Held.w
    beq.opt  PadControlledGroundWalker_CheckDownInput
    subq.w  #0x1, recScreenY(a5)
PadControlledGroundWalker_CheckDownInput:
    btst  #PadButton_DownBit, Controller2_Held.w
    beq.opt  PadControlledGroundWalker_CheckLeftInput
    addq.w  #0x1, recScreenY(a5)
PadControlledGroundWalker_CheckLeftInput:
    btst  #PadButton_LeftBit, Controller2_Held.w
    beq.opt  PadControlledGroundWalker_CheckRightInput
    subq.w  #0x1, recScreenX(a5)
PadControlledGroundWalker_CheckRightInput:
    btst  #PadButton_RightBit, Controller2_Held.w
    beq.opt  PadControlledGroundWalker_ApplyCollisionSettlement
    addq.w  #0x1, recScreenX(a5)
PadControlledGroundWalker_ApplyCollisionSettlement:
    jsr  MapCollision_SettleOnGround(pc)
    jsr  MapCollision_SettleVerticalAtPlus16(pc)
    rts

/*
 * Clear the scene-local overlay workspace, $FFFF8000..$FFFFA000 exclusive.
 * This D7-counted entry preserves D1; screen initialization's same-span
 * SceneWorkspace8000_Clear instead uses D1 and preserves D7. Keep their ABIs.
 * Formation-scene teardown is the rooted caller. No bounds/ownership checks.
 * D0.l=0,D7.w=$FFFF,A0=$FFFFA000; other GP and D7 high word preserved.
 * Final store: N=V=C=0,Z=1,X unchanged. No DMA or hardware submission.
 * @output D0.l zero
 * @output D7.w $FFFF; upper word retained
 * @output A0.l $FFFFA000, exclusive workspace end
 * @effect Zeroes $2000 scene-workspace bytes, not the foreground map.
 * @note Other GP/upper SR preserved; stack balanced, CCR as above.
 */
SceneWorkspace8000_ClearWithD7:
    movea.w  #SceneWorkspace8000, a0
    moveq  #0, d0
    move.w  #SceneWorkspace8000_Bytes/4-1, d7
SceneWorkspace8000_ClearWithD7_Loop:
    move.l  d0, (a0)+
    dbra  d7, SceneWorkspace8000_ClearWithD7_Loop
    rts

/*
 * A5 = player; linked-player tails choose script 0563EE or 056450. Allocate
 * in that player's eight-slot auxiliary pool; failure publishes no selector.
 * Success installs $02CC velocity-script appearance, XY integer offsets
 * -16..15 from existing RNG bytes (no advance), four signed 16.16 Y motions
 * and opposing +/-$800 Y increments. X increment is -$2000; initial X motion
 * writes ONLY its integer word (=1), retaining fraction, as do XY positions.
 * No record clear: caller relies on pool lifecycle, not this constructor.
 * Trash D0.w on success,A0-A1,D7.l; failure preserves D0, A0/A1=end cursor.
 * Other GP preserved; CCR path-dependent, not a uniform allocation result.
 * @input A5.l fixed player; exact P1 record selects P1 pool, all others P2
 * @trash D0 D7 A0 A1
 * @effect Installs a partial $02CC record on allocation success; no RNG advance.
 * @note No hardware or queue writes; retained fields/fractions and CCR as above.
 */
SpawnVelocityScriptAppearance_WithScript0563EE:
    move.l  #AppearanceScript_BurstPal0Flicker, d7
    bra.opt  SpawnVelocityScriptAppearance_WithSelectedScript
/* Same partial constructor as the 0563EE entry, with appearance script 056450.
 * @input A5.l fixed player; exact P1 record selects P1 pool, all others P2
 * @trash D0 D7 A0 A1
 * @effect Installs partial selector/script, integer XY/X motion and full Y/deltas.
 * @note Full pool writes no record and preserves D0; A0/A1 end at pool limit.
 *       Other GP/upper SR preserved, CCR path-dependent; no RNG/hardware/queue write.
 */
SpawnVelocityScriptAppearance_WithScript056450:
    move.l  #AppearanceScript_SparkPal0Fade, d7
SpawnVelocityScriptAppearance_WithSelectedScript:
    jsr  PlayerAuxiliaryRecordPool_FindFree.l
    bne.opt  SpawnVelocityScriptAppearance_Return
    move.w  #ObjectSelector_VelocityScriptAppearance, recType(a0)
    move.l  d7, AppearanceRecord_ScriptCursor(a0)
    move.b  RandomState_Byte1.w, d0
    andi.w  #0x1f, d0
    subi.w  #0x10, d0
    add.w  recScreenX(a5), d0
    move.w  d0, recScreenX(a0)
    move.b  RandomState.w, d0
    andi.w  #0x1f, d0
    subi.w  #0x10, d0
    add.w  recScreenY(a5), d0
    move.w  d0, recScreenY(a0)
    move.w  #0x1, recMotionX(a0)
    move.l  #0xffffe000, AppearanceRecord_MotionDeltaX(a0)
    move.b  RandomState_Byte2.w, d0
    andi.w  #0xc, d0
    move.l  VelocityScriptAppearance_InitialYMotionByColumn(pc, d0.w), recMotionY(a0)
    move.l  #0x800, AppearanceRecord_MotionDeltaY(a0)
    cmpi.w  #0x8, d0
    bmi.opt  SpawnVelocityScriptAppearance_Return
    move.l  #0xfffff800, AppearanceRecord_MotionDeltaY(a0)
SpawnVelocityScriptAppearance_Return:
    rts

/*
 * Four signed 16.16 VERTICAL motions -1.5,-0.5,+0.5,+1.5, at byte columns
 * 0,4,8,12 selected by RNG byte 2 & $C. The per-frame increment points to zero.
 */
VelocityScriptAppearance_InitialYMotionByColumn:
    .4byte  0xFFFE8000,0xFFFF8000,0x00008000,0x00018000
