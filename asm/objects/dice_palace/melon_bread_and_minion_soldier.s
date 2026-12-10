/* MODULE OWNERSHIP */
/* @module dice_palace_melon_bread_and_minion_soldier $0469D4 $048328 */
/* @region m68k_code melon_bread_update $0469D4 $046AC8 */
/* @region pointer_table melon_bread_lifecycle_phase_table $046AC8 $046AE4 */
/* @region m68k_code melon_bread_lifecycle_phases $046AE4 $046D16 */
/* @region structured_data melon_bread_body_record_offsets $046D16 $046D46 */
/* @region m68k_code melon_bread_seed_sixteen_angles $046D46 $046D76 */
/* @region structured_data melon_bread_packed_body_angles $046D76 $046D96 */
/* @region m68k_code melon_bread_place_bodies_in_formation $046D96 $046EE2 */
/* @region pointer_table melon_bread_vertical_drift_phase_table $046EE2 $046EF2 */
/* @region m68k_code melon_bread_vertical_drift_phases $046EF2 $046F6E */
/* @region pointer_table melon_bread_sweep_phase_table $046F6E $046F7A */
/* @region m68k_code melon_bread_sweep_phases $046F7A $0471EE */
/* @region pointer_table melon_bread_head_angle_phase_table $0471EE $04720A */
/* @region m68k_code melon_bread_head_angle_phases $04720A $0472C6 */
/* @region m68k_code melon_bread_spawners $0472C6 $04734E */
/* @region m68k_code melon_bread_patrol_child_update $04734E $04743E */
/* @region m68k_code minion_soldier_update $04743E $04754E */
/* @region pointer_table minion_soldier_lifecycle_phase_table $04754E $0475B6 */
/* @region m68k_code minion_soldier_lifecycle_phases $0475B6 $047B16 */
/* @region m68k_code minion_soldier_attack_helpers $047B16 $047CD0 */
/* @region structured_data minion_reinforcement_burst_duration_by_rank $047CD0 $047CE0 */
/* @region m68k_code minion_soldier_shared_ai_helpers $047CE0 $047FA2 */
/* @region structured_data minion_soldier_shared_appearance_scripts $047FA2 $048044 */
/* @region m68k_code minion_reinforcement_update $048044 $0480EC */
/* @region pointer_table minion_reinforcement_lifecycle_phase_table $0480EC $048120 */
/* @region m68k_code minion_reinforcement_lifecycle_phases $048120 $048328 */
/* @external AppearanceScript_BurstPal0Flicker $0563EE */
/* @external AppearanceScript_SparkPal0Fade $056450 */
/* @external AppearanceScript_StepLooping $056360 */
/* @external AwardScore $0035D6 */
/* @external FindFreeRecord_CheckCurrentAndNext8 $056082 */
/* @external FindFreeRecord_D400 $055FC0 */
/* @external SoundCommandQueue_Enqueue $003196 */
/* @external DicePalaceEncounter_ReturnToBoard $041E10 */
/* @external SineTable $02977C */
/* @external CosineTable $0297FC */
/* END MODULE OWNERSHIP */
/*
 * Independent Dice Palace encounters: Melon Bread's eighteen-body formation
 * and patrol child; Minion Soldier's combat root, reinforcement fighters and
 * shared appearance scripts. Board banners and four registry handlers bind
 * the two lifecycles; physical adjacency does not combine their state models.
 * Shared effect constructors retain unassigned record fields. Exact visible
 * segment identities and natural-play/timing behavior remain bounded.
 */

    .section .rom.dice_palace_melon_bread_and_minion_soldier,"ax",@progbits

    .global TimedEffectRecord_SpawnNearCurrentRecord
    .global MelonBread_Update
    .global MelonBreadPatrolChild_Update
    .global MinionSoldier_Update
    .global MinionReinforcement_Update

    .extern AppearanceScript_BurstPal0Flicker
    .extern AppearanceScript_SparkPal0Fade
    .extern AppearanceScript_StepLooping
    .extern AwardScore
    .extern FindFreeRecord_CheckCurrentAndNext8
    .extern FindFreeRecord_D400
    .extern SoundCommandQueue_Enqueue
    .extern DicePalaceEncounter_ReturnToBoard

    .extern SineTable
    .extern CosineTable
    .include "../../gnu/game_ram.inc"
    .include "../../gnu/stages/dice_palace.inc"
    .include "../../gnu/objects/selectors.inc"
    .include "../../gnu/objects/render_fields.inc"
#include "../../gnu/objects/collision_fields.inc"
    .include "../../gnu/objects/record_fields.inc"
    .include "../../gnu/objects/appearance_record_fields.inc"
    .include "../../gnu/objects/effect_fields.inc"
    .include "../../gnu/sprite_formats.inc"
    .include "../../gnu/hardware/vdp.inc"
    .include "../../gnu/banner_modes.inc"
    .include "../../gnu/sound/sound_control.inc"

/*
 * @input A5.l Melon Bread root record at C980, installed by board phase $44
 * Nonzero active masks preempt invalid/disabled selections before dispatch,
 * suppressing the retained board-slot commit; zero masks continue. Normal
 * defeat returns commit only a preterminal slot.
 * Unassigned root/body motion, fractions and angle words survive construction;
 * scene preparation must supply valid even cycle indices and dispatch phases.
 * Negative vitality awards once on the normal path by clearing vitality; no
 * phase guard prevents a forced second defeat. Palette mirrors and the retained
 * player's tile priority are written even during the defeat phase.
 * @trash D0 D1 D2 D3 D4 D5 D6 D7 A0 A1 A2
 * @preserve A3 A4 A5 A6
 * @effect advances formation motion, patrol spawning, defeat, or board return
 * SP balanced, CCR internal. No direct VDP/DMA write; sound and score use shared
 * services. Empty masks still dereference the retained player. CMP/BMI/BPL tests
 * use wrapped WORD N, not overflow-safe signed comparison.
 * @evidence Confirmed
 */
MelonBread_Update:
    tst.b  ActivePlayerMask.w
    beq.opt  MelonBread_Update_ProcessActivePlayer
    cmpi.w  #DicePalacePlayer1Record, DicePalaceActivePlayerRecord.w
    beq.opt  MelonBread_Update_CheckPlayerOneMask
    cmpi.w  #DicePalacePlayer2Record, DicePalaceActivePlayerRecord.w
    bne.opt  MelonBread_Update_ReturnToBoard
    btst  #ActivePlayer2Bit, ActivePlayerMask.w
    bne.opt  MelonBread_Update_ProcessActivePlayer
    bra.opt  MelonBread_Update_ReturnToBoard
MelonBread_Update_CheckPlayerOneMask:
    btst  #ActivePlayer1Bit, ActivePlayerMask.w
    bne.opt  MelonBread_Update_ProcessActivePlayer
MelonBread_Update_ReturnToBoard:
    move.w  #0x1, DicePalaceSuppressBoardStamp.w
    jmp  DicePalaceEncounter_ReturnToBoard.l
MelonBread_Update_ProcessActivePlayer:
    move.w  recVitality(a5), d0
    bpl.opt  MelonBread_Update_RefreshPalette
    move.w  #0x0, recVitality(a5)
    move.b  #CollisionMembership_None, recCollisionMembership(a5)
    move.w  #MelonBreadPhase_Defeat, melonBreadState(a5)
    move.w  #MelonBread_DefeatTimerSeed, melonBreadPhaseTimer(a5)
    move.w  #MelonBreadHeadPhase_RaiseToApex, melonBreadHeadAngleState(a5)
    move.w  #MelonBreadSweepPhase_ReturnToCenter, melonBreadSweepState(a5)
    bclr  #MelonBreadTrailingPair_RetractBit, melonBreadTrailingBodyFlags(a5)
    andi.w  #MelonBreadDriftKeepUpperBits, melonBreadVerticalDriftControl(a5)
    ori.w  #MelonBreadDriftPhase_RiseAndBrake, melonBreadVerticalDriftControl(a5)
    move.l  #MelonBread_DefeatScoreRequest, d0
    jsr  AwardScore.l
MelonBread_Update_RefreshPalette:
    btst  #CollisionStatus_Damage2SubjectBit, recCollisionStatus(a5)
    beq.opt  MelonBread_Update_UseNormalPalette
    move.w  #0xeee, MelonBread_CurrentColor12.w
    move.w  #0xeee, MelonBread_TargetColor12.w
    move.w  #0xccc, MelonBread_CurrentColor13.w
    move.w  #0xccc, MelonBread_TargetColor13.w
    move.w  #0xaaa, MelonBread_CurrentColor14.w
    move.w  #0xaaa, MelonBread_TargetColor14.w
    bra.opt  MelonBread_Update_DispatchLifecyclePhase
MelonBread_Update_UseNormalPalette:
    move.w  #0x46e, MelonBread_CurrentColor12.w
    move.w  #0x46e, MelonBread_TargetColor12.w
    move.w  #0xe, MelonBread_CurrentColor13.w
    move.w  #0xe, MelonBread_TargetColor13.w
    move.w  #0xa, MelonBread_CurrentColor14.w
    move.w  #0xa, MelonBread_TargetColor14.w
MelonBread_Update_DispatchLifecyclePhase:
    movea.w  DicePalaceActivePlayerRecord.w, a0
    bset  #VDP_TilePriorityHighByteBit, recTileAttributes(a0) /* High-byte bit 7: VDP tile priority. */
    movea.w  melonBreadState(a5), a0
    movea.l  MelonBread_LifecyclePhaseTable(pc, a0.w), a0
    jmp  (a0)

MelonBread_LifecyclePhaseTable:
    .4byte  MelonBread_Initialize /* phase $00 */
    .4byte  MelonBread_RiseAndOrbit /* phase $04 */
    .4byte  MelonBread_DescendAndTrackPlayer /* phase $08 */
    .4byte  MelonBread_RiseToApex /* phase $0C */
    .4byte  MelonBread_HoldAtApex /* phase $10 */
    .4byte  MelonBread_SpawnPatrolAndLoop /* phase $14 */
    .4byte  MelonBread_DefeatSequence /* phase $18 */

MelonBread_Initialize:
    /* Root motion is enabled without rendering the root. The eighteen bodies
       render separately; this is fixed-slot construction, not allocation/clear. */
    move.w  #BannerMode_BossBarBegin, BannerMode.w
    move.w  a5, BannerBossRecord.w
    addq.w  #RecordHandlerEntrySize, melonBreadState(a5)
    move.w  #RecControl_ApplyMotionX|RecControl_ApplyMotionY, recRenderState(a5)
    move.b  #1<<CollisionList2Bit, recCollisionMembership(a5)
    move.l  #RecBounds(-48, 48, -48, 48), recPrimaryBoundsLocalTop(a5)
    move.w  #MelonBread_InitialVitality, recVitality(a5)
    move.w  #0x120, recScreenX(a5)
    move.w  #0x100, recScreenY(a5)
    move.w  #MelonBread_InitialPhaseTimer, melonBreadPhaseTimer(a5)
    move.w  #MelonBreadHeadPhase_RaiseAndAdvance, melonBreadHeadAngleState(a5)
    move.w  #MelonBreadSweepPhase_Wander, melonBreadSweepState(a5)
    move.w  #MelonBreadDriftPhase_Rise, melonBreadVerticalDriftControl(a5)
    move.w  #0x0, melonBreadTrailingAngleA(a5)
    move.w  #0x0, melonBreadTrailingAngleB(a5)
    bsr.w  MelonBread_BuildEighteenBodies
    bsr.w  MelonBread_SeedSixteenAngles
    move.b  #0x0, MelonBread_TrailingBodyAPriority.w
    move.b  #0x0, MelonBread_TrailingBodyBPriority.w
    rts
MelonBread_RiseAndOrbit:
    cmpi.w  #0x68, melonBreadPhaseTimer(a5)
    bpl.opt  MelonBread_RiseAndOrbit_RetractTrailingBodies
    bset  #MelonBreadTrailingPair_RetractBit, melonBreadTrailingBodyFlags(a5)
MelonBread_RiseAndOrbit_RetractTrailingBodies:
    subq.w  #0x1, melonBreadPhaseTimer(a5)
    bpl.opt  MelonBread_RiseAndOrbit_UpdateFormation
    addq.w  #RecordHandlerEntrySize, melonBreadState(a5)
    move.w  SceneFrameCounter.w, d0
    andi.w  #0x3f, d0
    addi.w  #0x180, d0
    move.w  d0, melonBreadPhaseTimer(a5)
    move.w  #MelonBreadHeadPhase_UpperArc, melonBreadHeadAngleState(a5)
    move.w  #MelonBreadSweepPhase_TrackPlayer, melonBreadSweepState(a5)
    andi.w  #MelonBreadDriftKeepUpperBits, melonBreadVerticalDriftControl(a5)
    ori.w  #MelonBreadDriftPhase_DescendAndBrake, melonBreadVerticalDriftControl(a5)
MelonBread_RiseAndOrbit_UpdateFormation:
    bsr.w  MelonBread_DispatchVerticalDriftPhase
    bsr.w  MelonBread_DispatchSweepPhase
    bsr.w  MelonBread_PropagateSegmentAngles
    bra.w  MelonBread_PlaceBodiesInFormation
MelonBread_DescendAndTrackPlayer:
    cmpi.w  #0x80, melonBreadPhaseTimer(a5)
    bpl.opt  MelonBread_Descend_CheckTrailingBodyWindow
    cmpi.w  #0x48, melonBreadPhaseTimer(a5)
    bmi.opt  MelonBread_Descend_ReleaseTrailingBodies
    bset  #MelonBreadTrailingPair_RetractBit, melonBreadTrailingBodyFlags(a5)
    bra.opt  MelonBread_Descend_AdvancePhaseTimer
MelonBread_Descend_CheckTrailingBodyWindow:
    cmpi.w  #0x160, melonBreadPhaseTimer(a5)
    bpl.opt  MelonBread_Descend_AdvancePhaseTimer
MelonBread_Descend_ReleaseTrailingBodies:
    bclr  #MelonBreadTrailingPair_RetractBit, melonBreadTrailingBodyFlags(a5)
MelonBread_Descend_AdvancePhaseTimer:
    subq.w  #0x1, melonBreadPhaseTimer(a5)
    bpl.opt  MelonBread_Descend_UpdateFormation
    addq.w  #RecordHandlerEntrySize, melonBreadState(a5)
    move.w  #MelonBreadHeadPhase_LowerFromApex, melonBreadHeadAngleState(a5)
    move.w  #MelonBreadSweepPhase_ReturnToCenter, melonBreadSweepState(a5)
MelonBread_Descend_UpdateFormation:
    bsr.w  MelonBread_DispatchVerticalDriftPhase
    bsr.w  MelonBread_DispatchSweepPhase
    bsr.w  MelonBread_PropagateSegmentAngles
    bra.w  MelonBread_PlaceBodiesInFormation
MelonBread_RiseToApex:
    subq.w  #0x2, recScreenY(a5)
    cmpi.w  #0xe8, recScreenY(a5)
    bpl.opt  MelonBread_RiseToApex_UpdateFormation
    addq.w  #RecordHandlerEntrySize, melonBreadState(a5)
    move.w  #0x20, melonBreadPhaseTimer(a5)
    move.l  #0x0, recMotionY(a5)
MelonBread_RiseToApex_UpdateFormation:
    bsr.w  MelonBread_DispatchSweepPhase
    bsr.w  MelonBread_PropagateSegmentAngles
    bra.w  MelonBread_PlaceBodiesInFormation
MelonBread_HoldAtApex:
    subq.w  #0x1, melonBreadPhaseTimer(a5)
    bpl.opt  MelonBread_HoldAtApex_UpdateFormation
    addq.w  #RecordHandlerEntrySize, melonBreadState(a5)
    move.w  #0x30, melonBreadPhaseTimer(a5)
    move.w  #MelonBreadHeadPhase_RaiseToApex, melonBreadHeadAngleState(a5)
    bset  #MelonBreadTrailingPair_RetractBit, melonBreadTrailingBodyFlags(a5)
MelonBread_HoldAtApex_UpdateFormation:
    bsr.w  MelonBread_DispatchSweepPhase
    bsr.w  MelonBread_PropagateSegmentAngles
    bra.w  MelonBread_PlaceBodiesInFormation
MelonBread_SpawnPatrolAndLoop:
    /* Timer equality permits one attempt in this phase; failure is not retried. */
    cmpi.w  #MelonBread_PatrolSpawnTimerValue, melonBreadPhaseTimer(a5)
    bne.opt  MelonBread_SpawnPatrol_AdvanceTimer
    bsr.w  MelonBread_SpawnPatrolChild
MelonBread_SpawnPatrol_AdvanceTimer:
    subq.w  #0x1, melonBreadPhaseTimer(a5)
    bpl.opt  MelonBread_SpawnPatrol_UpdateFormation
    move.w  #MelonBreadPhase_RiseAndOrbit, melonBreadState(a5)
    move.w  RandomState.w, d0
    andi.w  #0x3f, d0
    addi.w  #0x180, d0
    move.w  d0, melonBreadPhaseTimer(a5)
    move.w  #MelonBreadHeadPhase_RaiseAndAdvance, melonBreadHeadAngleState(a5)
    move.w  #MelonBreadSweepPhase_Wander, melonBreadSweepState(a5)
    bclr  #MelonBreadTrailingPair_RetractBit, melonBreadTrailingBodyFlags(a5)
    andi.w  #MelonBreadDriftKeepUpperBits, melonBreadVerticalDriftControl(a5)
MelonBread_SpawnPatrol_UpdateFormation:
    bsr.w  MelonBread_DispatchSweepPhase
    bsr.w  MelonBread_PropagateSegmentAngles
    bra.w  MelonBread_PlaceBodiesInFormation
MelonBread_DefeatSequence:
    /* The defeat call itself decrements seed $100. Return is call 257 including
       that first call, with 256 formation/effect updates on the normal path. */
    subq.w  #0x1, melonBreadPhaseTimer(a5)
    bpl.opt  MelonBread_DefeatSequence_UpdateFormation
    jsr  DicePalaceEncounter_ReturnToBoard.l
    rts
MelonBread_DefeatSequence_UpdateFormation:
    bsr.w  MelonBread_SpawnDefeatSmokeEmitter
    bsr.w  MelonBread_DispatchVerticalDriftPhase
    bsr.w  MelonBread_DispatchSweepPhase
    bsr.w  MelonBread_PropagateSegmentAngles
    bra.w  MelonBread_PlaceBodiesInFormation
/*
 * Construct eighteen passive render records; integer positions and all other
 * unassigned fields survive. Trailing priority zero selects bucket zero, not
 * retirement or render suppression.
 * @input A5.l Melon Bread root; fixed body range C9E0..D09F is available
 * @trash D0 D1 D7 A0 A1 A2
 * @preserve D2 D3 D4 D5 D6 A3 A4 A5 A6
 * @effect assigns selector, render word, priority and six-byte sprite views
 * SP balanced, CCR internal; no allocator, queue or port write.
 */
MelonBread_BuildEighteenBodies:
    movea.w  #MelonBreadBodyRecordPool, a0
    movea.l  #MelonBread_BodyRenderDescriptorOffsets, a1
    movea.l  #MelonBread_BodyRenderDescriptors, a2
    moveq  #0, d1
    move.w  #MelonBreadBody_Count-1, d7
MelonBread_BuildEighteenBodies_Loop:
    move.w  #ObjectSelector_InactiveRecord, recType(a0)
    move.w  #RecControl_RenderEnabled, recRenderState(a0)
    move.b  #0x10, recRenderPriorityBucket(a0)
    move.b  (a1, d1.w), d0
    andi.w  #0xff, d0
    move.w  (a2, d0.w), recTileAttributes(a0)
    addq.w  #0x2, d0
    move.w  (a2, d0.w), recSingleSpriteSizeAndLink(a0)
    addq.w  #0x2, d0
    move.w  (a2, d0.w), recSingleSpriteOffsets(a0)
    addq.w  #0x1, d1
    lea.l  ObjectRecordSize(a0), a0
    dbra  d7, MelonBread_BuildEighteenBodies_Loop
    rts

MelonBread_BodyRenderDescriptorOffsets:
    .byte MelonBreadBodyDescriptor_Anchor2x2,MelonBreadBodyDescriptor_4x4,MelonBreadBodyDescriptor_4x4
    .byte MelonBreadBodyDescriptor_FlippedSegment1x1,MelonBreadBodyDescriptor_FlippedSegment1x1,MelonBreadBodyDescriptor_FlippedSegment1x1,MelonBreadBodyDescriptor_FlippedSegment1x1
    .byte MelonBreadBodyDescriptor_FlippedSegment1x1,MelonBreadBodyDescriptor_FlippedSegment1x1,MelonBreadBodyDescriptor_FlippedSegment1x1
    .byte MelonBreadBodyDescriptor_Segment1x1,MelonBreadBodyDescriptor_Segment1x1,MelonBreadBodyDescriptor_Segment1x1
    .byte MelonBreadBodyDescriptor_Segment1x1,MelonBreadBodyDescriptor_Segment1x1,MelonBreadBodyDescriptor_Segment1x1
    .byte MelonBreadBodyDescriptor_Trailing2x2,MelonBreadBodyDescriptor_Trailing2x2
/*
 * Native tile/size/signed-X/signed-Y rows; byte offsets select five six-byte
 * descriptors. All tile extents fit the 25-tile encounter overlay.
 */
MelonBread_BodyRenderDescriptors:
    SingleSpriteFrame 0x8305, 0x0F00, -16, -16
    SingleSpriteFrame 0x8315, 0x0500, -8, -8
    SingleSpriteFrame 0x8301, 0x0500, -8, -8
    SingleSpriteFrame 0x8300, 0x0000, -4, -4
    SingleSpriteFrame 0x9300, 0x0000, -4, -4

/*
 * Seed only records 0..15: packed high/low bytes A/B become even byte indices
 * in the 256-WORD sine cycle. Root angles and the trailing records are not seeded.
 * @input A5.l root; fixed body range has been constructed
 * @trash D1 D2 D7 A0 A1
 * @preserve D0 D3 D4 D5 D6 A2 A3 A4 A5 A6
 * @effect assigns sixteen pairs of body-local formation angles
 * SP balanced, CCR internal; no allocation, queue or port write.
 */
MelonBread_SeedSixteenAngles:
    movea.w  #MelonBreadBodyRecordPool, a0
    movea.l  #MelonBread_PackedBodyAngles, a1
    move.w  #MelonBreadBody_AngledCount-1, d7
MelonBread_SeedSixteenAngles_Loop:
    move.w  (a1)+, d1
    move.w  d1, d2
    asl.w  #0x1, d1
    andi.w  #MelonBreadAngle_CycleByteMask, d1
    asr.w  #0x7, d2
    andi.w  #MelonBreadAngle_CycleByteMask, d2
    move.w  d2, melonBreadFormationAngleA(a0)
    move.w  d1, melonBreadFormationAngleB(a0)
    lea.l  ObjectRecordSize(a0), a0
    dbra  d7, MelonBread_SeedSixteenAngles_Loop
    rts

MelonBread_PackedBodyAngles:
    /* High byte A, low byte B; each byte becomes an even cycle byte index. */
    .2byte  0x0000,0xE0E0,0xE020,0x2030,0x2020,0x2010,0x2000,0x20F0
    .2byte  0x20E0,0x20D0,0x2028,0x2018,0x2008,0x20F8,0x20E8,0x20D8

/*
 * Main sixteen: signed Q14 sine*cosine >>22, added with WORD wrap to root XY.
 * Local indices are unmasked cosine inputs and must be valid even cycle bytes.
 * Trailing pair: sine*48 >>16 gives at most 12 pixels, not a 48-pixel radius,
 * relative to body anchors 1/2. Retract selects zero; otherwise follow root A/B.
 * Integer writes preserve fractions; no record integrates its own body motion.
 * @input A5.l root with valid root/body/trailing angle state and fixed slots
 * @trash D0 D1 D2 D3 D4 D5 D6 D7 A0 A1 A2
 * @preserve A3 A4 A5 A6
 * @effect writes integer XY for eighteen bodies and two trailing angle words
 * SP balanced, CCR internal; no allocator, queue or port write.
 */
MelonBread_PlaceBodiesInFormation:
    movea.w  #MelonBreadBodyRecordPool, a0
    movea.l  #SineTable, a1
    movea.l  #CosineTable, a2
    move.w  recScreenY(a5), d3
    move.w  recScreenX(a5), d4
    move.w  #MelonBreadBody_AngledCount-1, d7
MelonBread_PlaceBodiesInFormation_Loop:
    move.w  melonBreadFormationAngleA(a5), d0
    add.w  melonBreadFormationAngleA(a0), d0
    andi.w  #MelonBreadAngle_CycleByteMask, d0
    move.w  (a1, d0.w), d1
    move.w  melonBreadFormationAngleB(a0), d0
    move.w  (a2, d0.w), d5
    muls.w  d5, d1
    asr.l  #0x6, d1
    swap  d1
    add.w  d3, d1
    move.w  d1, recScreenY(a0)
    move.w  melonBreadFormationAngleB(a5), d0
    add.w  melonBreadFormationAngleB(a0), d0
    andi.w  #MelonBreadAngle_CycleByteMask, d0
    move.w  (a1, d0.w), d1
    move.w  melonBreadFormationAngleA(a0), d0
    move.w  (a2, d0.w), d6
    muls.w  d6, d1
    asr.l  #0x6, d1
    swap  d1
    add.w  d4, d1
    move.w  d1, recScreenX(a0)
    lea.l  ObjectRecordSize(a0), a0
    dbra  d7, MelonBread_PlaceBodiesInFormation_Loop
    btst  #MelonBreadTrailingPair_RetractBit, melonBreadTrailingBodyFlags(a5)
    bne.opt  MelonBread_PlaceBodies_ReturnTrailingAnglesToOrigin
    move.w  melonBreadTrailingAngleA(a5), d1
    move.w  melonBreadFormationAngleA(a5), d0
    sub.w  melonBreadTrailingAngleA(a5), d0
    bsr.opt  MelonBread_StepAngleTowardTarget
    move.w  d1, melonBreadTrailingAngleA(a5)
    move.w  melonBreadTrailingAngleB(a5), d1
    move.w  melonBreadFormationAngleB(a5), d0
    sub.w  melonBreadTrailingAngleB(a5), d0
    bsr.opt  MelonBread_StepAngleTowardTarget
    move.w  d1, melonBreadTrailingAngleB(a5)
    bra.opt  MelonBread_PlaceBodies_ProjectTrailingBodies
MelonBread_PlaceBodies_ReturnTrailingAnglesToOrigin:
    move.w  melonBreadTrailingAngleA(a5), d1
    moveq  #0, d0
    sub.w  melonBreadTrailingAngleA(a5), d0
    bsr.opt  MelonBread_StepAngleTowardTarget
    move.w  d1, melonBreadTrailingAngleA(a5)
    move.w  melonBreadTrailingAngleB(a5), d1
    moveq  #0, d0
    sub.w  melonBreadTrailingAngleB(a5), d0
    bsr.opt  MelonBread_StepAngleTowardTarget
    move.w  d1, melonBreadTrailingAngleB(a5)
MelonBread_PlaceBodies_ProjectTrailingBodies:
    move.w  melonBreadTrailingAngleA(a5), d0
    move.w  (a1, d0.w), d1
    move.w  melonBreadTrailingAngleB(a5), d0
    move.w  (a1, d0.w), d2
    muls.w  #0x30, d1
    muls.w  #0x30, d2
    swap  d1
    swap  d2
    move.w  d1, d3
    move.w  d2, d4
    add.w  MelonBread_FormationAnchorAY.w, d1
    add.w  MelonBread_FormationAnchorAX.w, d2
    move.w  d1, MelonBread_TrailingBodyAY.w
    move.w  d2, MelonBread_TrailingBodyAX.w
    add.w  MelonBread_FormationAnchorBY.w, d3
    add.w  MelonBread_FormationAnchorBX.w, d4
    move.w  d3, MelonBread_TrailingBodyBY.w
    move.w  d4, MelonBread_TrailingBodyBX.w
    rts
/*
 * Four-byte circular step with asymmetric dead band [-4,+3]; the half-cycle
 * tie steps negative. Holding does not normalize D1; a step masks to $1FE.
 * @input D0.w wrapped target-current delta; CCR.N from that subtraction
 * @input D1.w current even cycle byte index
 * @output D1.w updated cycle byte index
 * @trash D1
 * @preserve D0 D2 D3 D4 D5 D6 D7 A0 A1 A2 A3 A4 A5 A6
 * SP balanced; CCR depends on hold/step path, X changes only on an angle step.
 */
MelonBread_StepAngleTowardTarget:
    bmi.opt  MelonBread_StepAngle_CheckNegativeDelta
    cmpi.w  #MelonBreadAngle_TrailingStep, d0
    bmi.opt  MelonBread_StepAngle_HoldAtTarget
    cmpi.w  #MelonBreadAngle_HalfCycleBytes, d0
    bpl.opt  MelonBread_StepAngle_StepNegative
MelonBread_StepAngle_StepPositive:
    addq.w  #MelonBreadAngle_TrailingStep, d1
    andi.w  #MelonBreadAngle_CycleByteMask, d1
    rts
MelonBread_StepAngle_CheckNegativeDelta:
    cmpi.w  #-MelonBreadAngle_TrailingStep, d0
    bpl.opt  MelonBread_StepAngle_HoldAtTarget
    cmpi.w  #-MelonBreadAngle_HalfCycleBytes, d0
    bmi.opt  MelonBread_StepAngle_StepPositive
MelonBread_StepAngle_StepNegative:
    subq.w  #MelonBreadAngle_TrailingStep, d1
    andi.w  #MelonBreadAngle_CycleByteMask, d1
MelonBread_StepAngle_HoldAtTarget:
    rts
MelonBread_DispatchVerticalDriftPhase:
    /* Low WORD bits 2/3 dispatch; low-byte bit 4 belongs to trailing retraction. */
    move.w  melonBreadVerticalDriftControl(a5), d0
    andi.w  #MelonBreadDriftPhaseMask, d0
    movea.w  d0, a0
    movea.l  MelonBread_VerticalDriftPhaseTable(pc, a0.w), a0
    jmp  (a0)

MelonBread_VerticalDriftPhaseTable:
    .4byte  MelonBread_VerticalDrift_RiseUntilThreshold /* phase $00 */
    .4byte  MelonBread_VerticalDrift_DescendUntilThreshold /* phase $04 */
    .4byte  MelonBread_VerticalDrift_RiseAndBrake /* phase $08 */
    .4byte  MelonBread_VerticalDrift_DescendAndBrake /* phase $0C */

MelonBread_VerticalDrift_RiseUntilThreshold:
    move.l  #-0x2000, recMotionY(a5)
    cmpi.w  #0xe0, recScreenY(a5)
    bpl.opt  MelonBread_VerticalDrift_RiseReachedThreshold
    andi.w  #MelonBreadDriftKeepUpperBits, melonBreadVerticalDriftControl(a5)
    ori.w  #MelonBreadDriftPhase_Descend, melonBreadVerticalDriftControl(a5)
MelonBread_VerticalDrift_RiseReachedThreshold:
    rts
MelonBread_VerticalDrift_DescendUntilThreshold:
    move.l  #0x2000, recMotionY(a5)
    cmpi.w  #0xf4, recScreenY(a5)
    bmi.opt  MelonBread_VerticalDrift_DescendReachedThreshold
    andi.w  #MelonBreadDriftKeepUpperBits, melonBreadVerticalDriftControl(a5)
MelonBread_VerticalDrift_DescendReachedThreshold:
    rts
MelonBread_VerticalDrift_RiseAndBrake:
    move.l  #-0x8000, recMotionY(a5)
    cmpi.w  #0xe0, recScreenY(a5)
    bpl.opt  MelonBread_VerticalDrift_RiseReachedBrakePoint
    move.l  #0x0, recMotionY(a5)
MelonBread_VerticalDrift_RiseReachedBrakePoint:
    rts
MelonBread_VerticalDrift_DescendAndBrake:
    move.l  #MelonBreadPatrol_Gravity, recMotionY(a5)
    cmpi.w  #0x100, recScreenY(a5)
    bmi.opt  MelonBread_VerticalDrift_DescendReachedBrakePoint
    move.l  #0x0, recMotionY(a5)
MelonBread_VerticalDrift_DescendReachedBrakePoint:
    rts
MelonBread_DispatchSweepPhase:
    movea.w  melonBreadSweepState(a5), a0
    movea.l  MelonBread_SweepPhaseTable(pc, a0.w), a0
    jmp  (a0)

MelonBread_SweepPhaseTable:
    .4byte  MelonBread_Sweep_TrackCenterAndWander /* phase $00 */
    .4byte  MelonBread_Sweep_TrackPlayer /* phase $04 */
    .4byte  MelonBread_Sweep_ReturnAngleToCenter /* phase $08 */

MelonBread_Sweep_TrackCenterAndWander:
    /* Signed A/B countdowns alternate direction. PRNG is sampled, not advanced;
       these channels are not screen-X/screen-Y directions. */
    bsr.w  MelonBread_DriftTowardMiddle
    tst.w  melonBreadSweepWanderCounterA(a5)
    bmi.opt  MelonBread_Sweep_WanderPositiveA
    subq.w  #0x1, melonBreadSweepWanderCounterA(a5)
    bmi.opt  MelonBread_Sweep_RandomizeNegativeA
    cmpi.w  #0x100, melonBreadFormationAngleA(a5)
    bmi.opt  MelonBread_Sweep_ApplyNegativeAStep
    cmpi.w  #0x1e0, melonBreadFormationAngleA(a5)
    bpl.opt  MelonBread_Sweep_ApplyNegativeAStep
MelonBread_Sweep_RandomizeNegativeA:
    move.w  RandomState.w, d0
    andi.w  #0xf, d0
    addi.w  #0xffec, d0
    move.w  d0, melonBreadSweepWanderCounterA(a5)
MelonBread_Sweep_ApplyNegativeAStep:
    subq.w  #0x2, melonBreadFormationAngleA(a5)
    bra.opt  MelonBread_Sweep_BeginWanderB
MelonBread_Sweep_WanderPositiveA:
    addq.w  #0x1, melonBreadSweepWanderCounterA(a5)
    bpl.opt  MelonBread_Sweep_RandomizePositiveA
    cmpi.w  #0x100, melonBreadFormationAngleA(a5)
    bpl.opt  MelonBread_Sweep_ApplyPositiveAStep
    cmpi.w  #0x20, melonBreadFormationAngleA(a5)
    bmi.opt  MelonBread_Sweep_ApplyPositiveAStep
MelonBread_Sweep_RandomizePositiveA:
    move.w  RandomState.w, d0
    andi.w  #0xf, d0
    addi.w  #0x5, d0
    move.w  d0, melonBreadSweepWanderCounterA(a5)
MelonBread_Sweep_ApplyPositiveAStep:
    addq.w  #0x2, melonBreadFormationAngleA(a5)
MelonBread_Sweep_BeginWanderB:
    tst.w  melonBreadSweepWanderCounterB(a5)
    bmi.opt  MelonBread_Sweep_WanderPositiveB
    subq.w  #0x1, melonBreadSweepWanderCounterB(a5)
    bmi.opt  MelonBread_Sweep_RandomizeNegativeB
    cmpi.w  #0x100, melonBreadFormationAngleB(a5)
    bmi.opt  MelonBread_Sweep_ApplyNegativeBStep
    cmpi.w  #0x1b8, melonBreadFormationAngleB(a5)
    bpl.opt  MelonBread_Sweep_ApplyNegativeBStep
MelonBread_Sweep_RandomizeNegativeB:
    move.w  RandomState.w, d0
    andi.w  #0x1f, d0
    addi.w  #0xffd0, d0
    move.w  d0, melonBreadSweepWanderCounterB(a5)
MelonBread_Sweep_ApplyNegativeBStep:
    subq.w  #0x4, melonBreadFormationAngleB(a5)
    bra.opt  MelonBread_Sweep_NormalizeAngles
MelonBread_Sweep_WanderPositiveB:
    addq.w  #0x1, melonBreadSweepWanderCounterB(a5)
    bpl.opt  MelonBread_Sweep_RandomizePositiveB
    cmpi.w  #0x100, melonBreadFormationAngleB(a5)
    bpl.opt  MelonBread_Sweep_ApplyPositiveBStep
    cmpi.w  #0x48, melonBreadFormationAngleB(a5)
    bmi.opt  MelonBread_Sweep_ApplyPositiveBStep
MelonBread_Sweep_RandomizePositiveB:
    move.w  RandomState.w, d0
    andi.w  #0x1f, d0
    addi.w  #0x11, d0
    move.w  d0, melonBreadSweepWanderCounterB(a5)
MelonBread_Sweep_ApplyPositiveBStep:
    addq.w  #0x4, melonBreadFormationAngleB(a5)
MelonBread_Sweep_NormalizeAngles:
    andi.w  #MelonBreadAngle_CycleByteMask, melonBreadFormationAngleA(a5)
    andi.w  #MelonBreadAngle_CycleByteMask, melonBreadFormationAngleB(a5)
    rts
MelonBread_Sweep_TrackPlayer:
    tst.w  melonBreadSweepTrackingDirection(a5)
    bmi.opt  MelonBread_Sweep_TrackPlayer_PositiveA
    cmpi.w  #0x160, melonBreadFormationAngleA(a5)
    bpl.opt  MelonBread_Sweep_TrackPlayer_ForceNegativeA
    cmpi.w  #0x50, melonBreadFormationAngleA(a5)
    bpl.opt  MelonBread_Sweep_TrackPlayer_StepNegativeA
MelonBread_Sweep_TrackPlayer_ForceNegativeA:
    move.w  #0xffff, melonBreadSweepTrackingDirection(a5)
MelonBread_Sweep_TrackPlayer_StepNegativeA:
    subq.w  #0x4, melonBreadFormationAngleA(a5)
    bra.opt  MelonBread_Sweep_TrackPlayer_NormalizeAngleA
MelonBread_Sweep_TrackPlayer_PositiveA:
    cmpi.w  #0x160, melonBreadFormationAngleA(a5)
    bpl.opt  MelonBread_Sweep_TrackPlayer_StepPositiveA
    cmpi.w  #0x60, melonBreadFormationAngleA(a5)
    bmi.opt  MelonBread_Sweep_TrackPlayer_StepPositiveA
    move.w  #0x0, melonBreadSweepTrackingDirection(a5)
MelonBread_Sweep_TrackPlayer_StepPositiveA:
    addq.w  #0x4, melonBreadFormationAngleA(a5)
MelonBread_Sweep_TrackPlayer_NormalizeAngleA:
    andi.w  #MelonBreadAngle_CycleByteMask, melonBreadFormationAngleA(a5)
    movea.w  DicePalaceActivePlayerRecord.w, a0
    move.w  recScreenX(a0), d0
    cmp.w  MelonBread_LeadingBodyX.w, d0
    bpl.opt  MelonBread_Sweep_TrackPlayer_PlayerRight
    move.l  #-0xe000, recMotionX(a5)
    cmpi.w  #0xe0, recScreenX(a5)
    bpl.opt  MelonBread_Sweep_TrackPlayer_StopAtLeftEdge
    move.l  #0x0, recMotionX(a5)
MelonBread_Sweep_TrackPlayer_StopAtLeftEdge:
    cmpi.w  #0x1c8, melonBreadFormationAngleB(a5)
    bpl.opt  MelonBread_Sweep_TrackPlayer_StepNegativeB
    cmpi.w  #0x100, melonBreadFormationAngleB(a5)
    bpl.opt  MelonBread_Sweep_TrackPlayer_StepPositiveB
MelonBread_Sweep_TrackPlayer_StepNegativeB:
    subq.w  #0x2, melonBreadFormationAngleB(a5)
    bra.opt  MelonBread_Sweep_TrackPlayer_NormalizeAngles
MelonBread_Sweep_TrackPlayer_PlayerRight:
    move.l  #0xe000, recMotionX(a5)
    cmpi.w  #0x160, recScreenX(a5)
    bmi.opt  MelonBread_Sweep_TrackPlayer_StopAtRightEdge
    move.l  #0x0, recMotionX(a5)
MelonBread_Sweep_TrackPlayer_StopAtRightEdge:
    cmpi.w  #0x38, melonBreadFormationAngleB(a5)
    bmi.opt  MelonBread_Sweep_TrackPlayer_StepPositiveB
    cmpi.w  #0x100, melonBreadFormationAngleB(a5)
    bmi.opt  MelonBread_Sweep_TrackPlayer_StepNegativeB
MelonBread_Sweep_TrackPlayer_StepPositiveB:
    addq.w  #0x2, melonBreadFormationAngleB(a5)
MelonBread_Sweep_TrackPlayer_NormalizeAngles:
    andi.w  #MelonBreadAngle_CycleByteMask, melonBreadFormationAngleB(a5)
    rts
MelonBread_Sweep_ReturnAngleToCenter:
    move.l  #0x0, recMotionX(a5)
    cmpi.w  #0x100, melonBreadFormationAngleA(a5)
    bpl.opt  MelonBread_Sweep_ReturnCenter_IncreaseAngle
    cmpi.w  #0x8, melonBreadFormationAngleA(a5)
    bmi.opt  MelonBread_Sweep_ReturnCenter_ClampToCenter
    subq.w  #0x8, melonBreadFormationAngleA(a5)
    andi.w  #MelonBreadAngle_CycleByteMask, melonBreadFormationAngleA(a5)
    rts
MelonBread_Sweep_ReturnCenter_IncreaseAngle:
    cmpi.w  #0x1f8, melonBreadFormationAngleA(a5)
    bpl.opt  MelonBread_Sweep_ReturnCenter_ClampToCenter
    addq.w  #0x8, melonBreadFormationAngleA(a5)
    andi.w  #MelonBreadAngle_CycleByteMask, melonBreadFormationAngleA(a5)
    rts
MelonBread_Sweep_ReturnCenter_ClampToCenter:
    move.w  #0x0, melonBreadFormationAngleA(a5)
    rts
MelonBread_DriftTowardMiddle:
    cmpi.w  #0x120, recScreenX(a5)
    bpl.opt  MelonBread_DriftTowardMiddle_MoveLeft
    move.l  #0x8000, recMotionX(a5)
    rts
MelonBread_DriftTowardMiddle_MoveLeft:
    move.l  #-0x8000, recMotionX(a5)
    rts
/*
 * Head record 10 drives followers 11..15. Counter-arc records 3..9 receive
 * even(64 + arithmetic-half(64-head)); the WORD negation/wrap is intentional.
 * @input A5.l root with valid seven-slot head-phase offset
 * @trash D0 A0
 * @preserve D1 D2 D3 D4 D5 D6 D7 A1 A2 A3 A4 A5 A6
 * @effect updates head state/hold and thirteen fixed body angle words
 * SP balanced, CCR internal; no allocation, queue, random-state or port write.
 */
MelonBread_PropagateSegmentAngles:
    bsr.opt  MelonBread_DispatchHeadAnglePhase
    move.w  MelonBread_HeadSegmentAngle.w, d0
    move.w  d0, MelonBread_FollowerAngles.w
    move.w  d0, MelonBread_FollowerAngles+1*ObjectRecordSize.w
    move.w  d0, MelonBread_FollowerAngles+2*ObjectRecordSize.w
    move.w  d0, MelonBread_FollowerAngles+3*ObjectRecordSize.w
    move.w  d0, MelonBread_FollowerAngles+4*ObjectRecordSize.w
    subi.w  #0x40, d0
    eori.w  #0xffff, d0
    addq.w  #0x1, d0
    asr.w  #0x1, d0
    addi.w  #0x40, d0
    bclr  #0x0, d0
    move.w  d0, MelonBread_CounterArcAngles.w
    move.w  d0, MelonBread_CounterArcAngles+1*ObjectRecordSize.w
    move.w  d0, MelonBread_CounterArcAngles+2*ObjectRecordSize.w
    move.w  d0, MelonBread_CounterArcAngles+3*ObjectRecordSize.w
    move.w  d0, MelonBread_CounterArcAngles+4*ObjectRecordSize.w
    move.w  d0, MelonBread_CounterArcAngles+5*ObjectRecordSize.w
    move.w  d0, MelonBread_CounterArcAngles+6*ObjectRecordSize.w
    rts
MelonBread_DispatchHeadAnglePhase:
    movea.w  melonBreadHeadAngleState(a5), a0
    movea.l  MelonBread_HeadAnglePhaseTable(pc, a0.w), a0
    jmp  (a0)

MelonBread_HeadAnglePhaseTable:
    .4byte  MelonBread_HeadAngle_RaiseToUpperArc /* phase $00 */
    .4byte  MelonBread_HeadAngle_LowerToLowerArc /* phase $04 */
    .4byte  MelonBread_HeadAngle_RaiseToApex /* phase $08 */
    .4byte  MelonBread_HeadAngle_LowerFromApex /* phase $0C */
    .4byte  MelonBread_HeadAngle_RaiseAndAdvance /* phase $10 */
    .4byte  MelonBread_HeadAngle_LowerAndChoose /* phase $14 */
    .4byte  MelonBread_HeadAngle_HoldBeforeRaising /* phase $18 */

MelonBread_HeadAngle_RaiseToUpperArc:
    addq.w  #0x2, MelonBread_HeadSegmentAngle.w
    cmpi.w  #0x50, MelonBread_HeadSegmentAngle.w
    bmi.opt  MelonBread_HeadAngle_RaiseToUpperArc_Continue
    addq.w  #RecordHandlerEntrySize, melonBreadHeadAngleState(a5)
MelonBread_HeadAngle_RaiseToUpperArc_Continue:
    rts
MelonBread_HeadAngle_LowerToLowerArc:
    subq.w  #0x4, MelonBread_HeadSegmentAngle.w
    cmpi.w  #0x40, MelonBread_HeadSegmentAngle.w
    bpl.opt  MelonBread_HeadAngle_LowerToLowerArc_Continue
    subq.w  #RecordHandlerEntrySize, melonBreadHeadAngleState(a5)
MelonBread_HeadAngle_LowerToLowerArc_Continue:
    rts
MelonBread_HeadAngle_RaiseToApex:
    cmpi.w  #0x68, MelonBread_HeadSegmentAngle.w
    bpl.opt  MelonBread_HeadAngle_RaiseToApex_Hold
    addq.w  #0x6, MelonBread_HeadSegmentAngle.w
    rts
MelonBread_HeadAngle_RaiseToApex_Hold:
    move.w  #0x68, MelonBread_HeadSegmentAngle.w
    rts
MelonBread_HeadAngle_LowerFromApex:
    cmpi.w  #0x44, MelonBread_HeadSegmentAngle.w
    bmi.opt  MelonBread_HeadAngle_LowerFromApex_Hold
    subq.w  #0x6, MelonBread_HeadSegmentAngle.w
    rts
MelonBread_HeadAngle_LowerFromApex_Hold:
    move.w  #0x40, MelonBread_HeadSegmentAngle.w
    rts
MelonBread_HeadAngle_RaiseAndAdvance:
    addq.w  #0x4, MelonBread_HeadSegmentAngle.w
    cmpi.w  #0x80, MelonBread_HeadSegmentAngle.w
    bpl.opt  MelonBread_HeadAngle_RaiseAndAdvance_AdvancePhase
    cmpi.w  #0x70, MelonBread_HeadSegmentAngle.w
    bmi.opt  MelonBread_HeadAngle_RaiseAndAdvance_Continue
    btst  #0x0, RandomState_Byte1.w
    bne.opt  MelonBread_HeadAngle_RaiseAndAdvance_Continue
MelonBread_HeadAngle_RaiseAndAdvance_AdvancePhase:
    addq.w  #RecordHandlerEntrySize, melonBreadHeadAngleState(a5)
MelonBread_HeadAngle_RaiseAndAdvance_Continue:
    rts
MelonBread_HeadAngle_LowerAndChoose:
    subq.w  #0x8, MelonBread_HeadSegmentAngle.w
    cmpi.w  #0x40, MelonBread_HeadSegmentAngle.w
    bpl.opt  MelonBread_HeadAngle_LowerAndChoose_Continue
    move.w  RandomState.w, d0
    andi.w  #0x7, d0
    bne.opt  MelonBread_HeadAngle_LowerAndChoose_RetryLowerArc
    addq.w  #RecordHandlerEntrySize, melonBreadHeadAngleState(a5)
    move.w  #0x38, melonBreadHeadAngleHoldTimer(a5)
    rts
MelonBread_HeadAngle_LowerAndChoose_RetryLowerArc:
    subq.w  #RecordHandlerEntrySize, melonBreadHeadAngleState(a5)
MelonBread_HeadAngle_LowerAndChoose_Continue:
    rts
MelonBread_HeadAngle_HoldBeforeRaising:
    subq.w  #0x1, melonBreadHeadAngleHoldTimer(a5)
    bpl.opt  MelonBread_HeadAngle_HoldBeforeRaising_Continue
    move.w  #MelonBreadHeadPhase_RaiseAndAdvance, melonBreadHeadAngleState(a5)
MelonBread_HeadAngle_HoldBeforeRaising_Continue:
    rts
/*
 * Attempt one $01A4 smoke emitter on even frames, from follower 11's integer XY
 * plus X in [-15,+16] and Y+4. Only selector/XY are assigned; existing full
 * motion survives and the shared handler has no lifecycle-phase read. Its
 * terrain retirement, four-frame smoke and resident shared appearances own
 * the emitted effect. Sound $AC every eighth frame precedes allocation.
 * @input A5.l root with resident shared effect tiles and fixed follower 11
 * @trash D0 A0
 * @preserve D1 D2 D3 D4 D5 D6 D7 A1 A2 A3 A4 A5 A6
 * @effect may allocate one D400 record; sound is attempted independently
 * SP balanced, CCR internal; no retry, random-state advance, DMA or port write.
 */
MelonBread_SpawnDefeatSmokeEmitter:
    move.w  SceneFrameCounter.w, d0
    andi.w  #0x7, d0
    bne.opt  MelonBread_SpawnDefeatSmokeEmitter_CheckFrameParity
    move.b  #0xac, d0
    jsr  SoundCommandQueue_Enqueue.l
MelonBread_SpawnDefeatSmokeEmitter_CheckFrameParity:
    btst  #SceneFrame_ParityBit, SceneFrameCounter_LowByte.w
    bne.opt  MelonBread_SpawnDefeatSmokeEmitter_Return
    jsr  FindFreeRecord_D400.l
    bne.opt  MelonBread_SpawnDefeatSmokeEmitter_Return
    move.w  #ObjectSelector_AirborneSmokeEmitter, recType(a0)
    move.w  MelonBread_DefeatSmokeOriginY.w, recScreenY(a0)
    addi.w  #0x4, recScreenY(a0)
    move.w  RandomState.w, d0
    andi.w  #0x1f, d0
    addi.w  #0xfff1, d0
    add.w  MelonBread_DefeatSmokeOriginX.w, d0
    move.w  d0, recScreenX(a0)
MelonBread_SpawnDefeatSmokeEmitter_Return:
    rts
/*
 * Partial birth: selector, integer XY and full X motion only. Phase, Y motion,
 * fractions and collision payload survive; the pool must supply suitable state.
 * @input A5.l root; angle B chooses +/-0.5 X motion at the $100 split
 * @trash D0 A0
 * @preserve D1 D2 D3 D4 D5 D6 D7 A1 A2 A3 A4 A5 A6
 * @effect may allocate one D400 patrol child; exhaustion returns without retry
 * SP balanced, CCR internal; no sound, DMA or direct port write.
 */
MelonBread_SpawnPatrolChild:
    jsr  FindFreeRecord_D400.l
    bne.opt  MelonBread_SpawnPatrolChild_Return
    move.w  #ObjectSelector_MelonBreadPatrolChild, recType(a0)
    move.w  recScreenX(a5), recScreenX(a0)
    move.w  recScreenY(a5), recScreenY(a0)
    cmpi.w  #0x100, melonBreadFormationAngleB(a5)
    bpl.opt  MelonBread_SpawnPatrolChild_SetLeftwardMotion
    move.l  #0x8000, recMotionX(a0)
    rts
MelonBread_SpawnPatrolChild_SetLeftwardMotion:
    move.l  #-0x8000, recMotionX(a0)
MelonBread_SpawnPatrolChild_Return:
    rts
/*
 * @input A5.l Melon Bread patrol-child record
 * Phase zero installs render/damage fields then runs active motion immediately;
 * nonzero phase skips construction. Motion/fractions/position are not reset.
 * Damage-list-3 target status converts before gravity/floor checks. Otherwise
 * budget 3 allows three bounces; the fourth descending floor check converts.
 * X turn precedes both paths; floor neither clamps integer Y nor its fraction.
 * @trash D0 A0
 * @preserve D1 D2 D3 D4 D5 D6 D7 A1 A2 A3 A4 A5 A6
 * @effect patrols and bounces the child before converting it to a shared effect
 * SP balanced, CCR internal. Conversion resets phase/membership and Y motion,
 * retaining X motion; shared appearance owns subsequent playback/retirement.
 * @evidence Confirmed
 */
MelonBreadPatrolChild_Update:
    tst.w  melonBreadPatrolChildState(a5)
    bne.opt  MelonBreadPatrolChild_UpdateActive
    addq.w  #0x4, melonBreadPatrolChildState(a5)
    move.w  #RecControl_RenderEnabled|RecControl_ApplyMotionX|RecControl_ApplyMotionY, recRenderState(a5)
    move.w  #SingleSprite_Size16x16, recSingleSpriteSizeAndLink(a5)
    move.w  #SingleSprite_Center16x16, recSingleSpriteOffsets(a5)
    move.b  #1<<CollisionList3Bit, recCollisionMembership(a5)
    move.l  #RecBounds(-8, 8, -8, 8), recSecondaryBoundsLocalTop(a5)
    move.w  #MelonBreadPatrol_Damage, recDamage(a5)
    move.w  #MelonBreadPatrol_BounceBudgetSeed, melonBreadPatrolChildBounceBudget(a5)
MelonBreadPatrolChild_UpdateActive:
    bsr.opt  MelonBreadPatrolChild_TurnAtScreenEdge
    btst  #CollisionStatus_Damage3TargetBit, recCollisionStatus(a5)
    bne.opt  MelonBreadPatrolChild_ConvertToGenericEffect
    btst  #SceneFrame_2FrameToggleBit, SceneFrameCounter_LowByte.w
    bne.opt  MelonBreadPatrolChild_SetAlternateTileAttributes
    move.w  #MelonBreadPatrol_Tile, recTileAttributes(a5)
    bra.opt  MelonBreadPatrolChild_ApplyGravity
MelonBreadPatrolChild_SetAlternateTileAttributes:
    move.w  #MelonBreadPatrol_AlternateTile, recTileAttributes(a5)
MelonBreadPatrolChild_ApplyGravity:
    addi.l  #MelonBreadPatrol_Gravity, recMotionY(a5)
    btst  #0x7, recMotionY(a5)
    bne.opt  MelonBreadPatrolChild_ContinueAirborne
    cmpi.w  #MelonBreadPatrol_FloorY, recScreenY(a5)
    bmi.opt  MelonBreadPatrolChild_ContinueAirborne
    subq.w  #0x1, melonBreadPatrolChildBounceBudget(a5)
    bmi.opt  MelonBreadPatrolChild_ConvertToGenericEffect
    move.l  #MelonBreadPatrol_BounceMotionY, recMotionY(a5)
    move.b  #Dpcm_Bounce, d0
    jsr  SoundCommandQueue_Enqueue.l
MelonBreadPatrolChild_ContinueAirborne:
    rts
MelonBreadPatrolChild_ConvertToGenericEffect:
    move.w  #ObjectSelector_ScriptedAppearance, recType(a5)
    move.l  #AppearanceScript_BurstPal0Flicker, AppearanceRecord_ScriptCursor(a5)
    move.w  #0x0, melonBreadPatrolChildState(a5)
    move.b  #CollisionMembership_None, recCollisionMembership(a5)
    move.l  #MelonBreadPatrol_ConvertedMotionY, recMotionY(a5)
    move.b  #0xce, d0
    jmp  SoundCommandQueue_Enqueue.l
/*
 * Directional turn only: left X<$98 or right X>=$1A8 negates full 16.16 X
 * motion, without clamping position. WORD N tests retain their original wrap.
 * @input A5.l patrol child with ordinary arena coordinate/motion domain
 * @preserve D0 D1 D2 D3 D4 D5 D6 D7 A0 A1 A2 A3 A4 A5 A6
 * @effect may negate full X motion; SP balanced, CCR path-dependent
 */
MelonBreadPatrolChild_TurnAtScreenEdge:
    btst  #0x7, recMotionX(a5)
    bne.opt  MelonBreadPatrolChild_CheckLeftBoundary
    cmpi.w  #MelonBreadPatrol_RightBoundary, recScreenX(a5)
    bpl.opt  MelonBreadPatrolChild_ReverseHorizontalMotion
    rts
MelonBreadPatrolChild_CheckLeftBoundary:
    cmpi.w  #MelonBreadPatrol_LeftBoundary, recScreenX(a5)
    bpl.opt  MelonBreadPatrolChild_EdgeCheckComplete
MelonBreadPatrolChild_ReverseHorizontalMotion:
    eori.l  #0xffffffff, recMotionX(a5)
    addq.l  #0x1, recMotionX(a5)
MelonBreadPatrolChild_EdgeCheckComplete:
    rts
/*
 * @input A5.l Minion Soldier root record at C980, installed by board phase $44
 * Nonzero active masks preempt invalid/disabled selections before dispatch,
 * suppressing the retained board-slot commit; zero masks continue. Normal
 * defeat returns commit only a preterminal slot.
 * @trash A0 A1 A2 A6 D0 D1 D2
 * @preserve A3 A4 A5 D3 D4 D5 D6 D7
 * @effect advances root combat, reinforcement, defeat, or board-return state
 * SP balanced; CCR internal. Sound/score/banner/shake and pool-retirement
 * services write shared RAM, with no direct VDP/DMA submission. Dispatch needs
 * valid phase offsets, RunningRank even 0..14, appearance cursors and a live
 * collision link during the grab chain; no pointer-generation checks exist.
 * Integer position is scheduler-owned. Partial constructors retain fractions,
 * motion and render scratch; WORD N comparisons keep their wrap behavior.
 * @evidence Confirmed
 */
MinionSoldier_Update:
    tst.b  ActivePlayerMask.w
    beq.opt  MinionSoldier_ProcessActiveCombat
    cmpi.w  #DicePalacePlayer1Record, DicePalaceActivePlayerRecord.w
    beq.opt  MinionSoldier_PlayerOneMaskClearPath
    cmpi.w  #DicePalacePlayer2Record, DicePalaceActivePlayerRecord.w
    bne.opt  MinionSoldier_ReturnToBoardWhenPlayerInactive
    btst  #ActivePlayer2Bit, ActivePlayerMask.w
    bne.opt  MinionSoldier_ProcessActiveCombat
    bra.opt  MinionSoldier_ReturnToBoardWhenPlayerInactive
MinionSoldier_PlayerOneMaskClearPath:
    btst  #ActivePlayer1Bit, ActivePlayerMask.w
    bne.opt  MinionSoldier_ProcessActiveCombat
MinionSoldier_ReturnToBoardWhenPlayerInactive:
    move.w  #0x1, DicePalaceSuppressBoardStamp.w
    jmp  DicePalaceEncounter_ReturnToBoard.l
MinionSoldier_ProcessActiveCombat:
    cmpi.w  #MinionSoldierPhase_ChoosePursuitDirection, minionSoldierState(a5)
    bmi.opt  MinionSoldier_ProcessMovementAndCollision
    move.w  recVitality(a5), d0
    bpl.opt  MinionSoldier_ProcessMovementAndCollision
    move.l  #0x84004, d0 /* 84,004 pts (BCD) */
    jsr  AwardScore.l
    move.w  #0x4, ObjectPoolRetirementCountdown.w
    move.w  #MinionSoldierPhase_DefeatExitSequence, minionSoldierState(a5)
    move.w  #0x0, recVitality(a5)
    move.b  #CollisionMembership_None, recCollisionMembership(a5)
    move.b  #MinionControl_InhibitKnockbackMask, minionSoldierControlFlags(a5)
    move.b  #0xbc, recRenderPriorityBucket(a5)
    move.l  #0x0, recMotionX(a5)
    move.l  #0x0, recMotionY(a5)
    move.l  #MinionCombat_AnimationScript_StandingHold, AppearanceRecord_ScriptCursor(a5)
    bsr.w  MinionCombat_RestartAppearanceFacingPlayer
    move.w  recScreenX(a5), TimedEffectRecord_HorizontalAnchor(a5)
    move.w  #0x100, minionSoldierActionTimer(a5)
    move.b  #0xa3, d0
    jsr  SoundCommandQueue_Enqueue.l
    bra.opt  MinionSoldier_DispatchCombatPhase
MinionSoldier_ProcessMovementAndCollision:
    bsr.w  MinionCombat_ClampToArenaBounds
    btst  #CollisionPolicy_HeldBit, recCollisionPolicy(a5)
    beq.opt  MinionSoldier_ApplyKnockbackOnCollision
    bclr  #CollisionPolicy_HeldBit, recCollisionPolicy(a5)
    move.w  #MinionSoldierPhase_StandAfterHit, minionSoldierState(a5)
    move.b  #(1<<CollisionList2Bit), recCollisionMembership(a5)
    move.b  #MinionControl_InhibitKnockbackMask, minionSoldierControlFlags(a5)
    move.l  #0x0, recMotionX(a5)
    move.l  #0x0, recMotionY(a5)
    move.l  #MinionCombat_AnimationScript_StandingHold, AppearanceRecord_ScriptCursor(a5)
    bsr.w  MinionCombat_RestartAppearanceFacingPlayer
    bra.opt  MinionSoldier_DispatchCombatPhase
MinionSoldier_ApplyKnockbackOnCollision:
    bsr.w  MinionCombat_ApplyCollisionKnockback
MinionSoldier_DispatchCombatPhase:
    movea.w  DicePalaceActivePlayerRecord.w, a6
    movea.w  minionSoldierState(a5), a0
    movea.l  MinionSoldier_LifecyclePhaseTable(pc, a0.w), a0
    jmp  (a0)

MinionSoldier_LifecyclePhaseTable:
    .4byte  MinionSoldier_Initialize /* phase $00 */
    .4byte  MinionSoldier_EnterFromRight /* phase $04 */
    .4byte  MinionSoldier_LandFromEntry /* phase $08 */
    .4byte  MinionSoldier_BrakeEntryMotion /* phase $0C */
    .4byte  MinionSoldier_StopAfterEntryBrake /* phase $10 */
    .4byte  MinionSoldier_ActivateBattle /* phase $14 */
    .4byte  MinionSoldier_ChoosePursuitDirection /* phase $18 */
    .4byte  MinionSoldier_PursuePlayerLeft /* phase $1C */
    .4byte  MinionSoldier_PursuePlayerRight /* phase $20 */
    .4byte  MinionSoldier_KnockbackRecovery /* phase $24 */
    .4byte  MinionSoldier_AfterHitDecision /* phase $28 */
    .4byte  MinionSoldier_StandAfterHit /* phase $2C */
    .4byte  MinionSoldier_SufferLandingDamage /* phase $30 */
    .4byte  MinionSoldier_StartLinkedGrab /* phase $34 */
    .4byte  MinionSoldier_LaunchLinkedTarget /* phase $38 */
    .4byte  MinionSoldier_TrackLinkedLaunch /* phase $3C */
    .4byte  MinionSoldier_DescendAfterLinkedLaunch /* phase $40 */
    .4byte  MinionSoldier_ResumeAfterLinkedLaunch /* phase $44 */
    .4byte  MinionSoldier_PrepareRandomJump /* phase $48 */
    .4byte  MinionSoldier_PounceApproach /* phase $4C */
    .4byte  MinionSoldier_PounceFlight /* phase $50 */
    .4byte  MinionSoldier_PounceRecovery /* phase $54 */
    .4byte  MinionSoldier_SpawnReinforcementBurst /* phase $58 */
    .4byte  MinionSoldier_SpawnProjectileBurst /* phase $5C */
    .4byte  MinionSoldier_ReleaseCircularEmitter /* phase $60 */
    .4byte  MinionSoldier_DefeatExitSequence /* phase $64 */

MinionSoldier_Initialize:
    addq.w  #MinionPhase_Stride, minionSoldierState(a5)
    move.w  #RecControl_RenderMoving, recRenderState(a5)
    move.b  #MinionControl_UnclampedEntryMask, minionSoldierControlFlags(a5)
    move.w  #0xffff, recVitality(a5)
    move.w  #0x1e0, recScreenX(a5)
    move.w  #0x100, recScreenY(a5)
    move.w  #0x5, recDamage(a5)
    move.l  #RecBounds(-4, 4, -16, 16), recSecondaryBoundsLocalTop(a5)
    move.l  #RecBounds(-3, 4, -12, 12), recPrimaryBoundsLocalTop(a5)
    rts
MinionSoldier_EnterFromRight:
    tst.w  BannerMode.w
    bne.opt  MinionSoldier_EntryHoldDuringBanner
    addq.w  #MinionPhase_Stride, minionSoldierState(a5)
    move.w  #0x40, minionSoldierActionTimer(a5)
    move.w  #0x1b0, recScreenX(a5)
    move.l  #-0x54000, recMotionX(a5)
    move.l  #MinionCombat_AnimationScript_EntryHold, AppearanceRecord_ScriptCursor(a5)
    bra.w  MinionCombat_RestartAppearance
MinionSoldier_EntryHoldDuringBanner:
    rts
MinionSoldier_LandFromEntry:
    bsr.w  MinionCombat_ApplyGravityAndCheckFloor
    bne.opt  MinionSoldier_EntryLandingWait
    addq.w  #MinionPhase_Stride, minionSoldierState(a5)
    move.l  recMotionX(a5), d0
    asr.l  #0x1, d0
    move.l  d0, recMotionX(a5)
    move.l  #MinionCombat_AnimationScript_LandingHold, AppearanceRecord_ScriptCursor(a5)
    bra.w  MinionCombat_RestartAppearanceFlipped
MinionSoldier_EntryLandingWait:
    rts
/* Entry braking follows velocity sign, not arrival at a center coordinate. */
MinionSoldier_BrakeEntryMotion:
    addi.l  #0x2000, recMotionX(a5)
    bmi.opt  MinionSoldier_EntryBrakeWait
    addq.w  #MinionPhase_Stride, minionSoldierState(a5)
    move.l  #MinionCombat_AnimationScript_WalkLoop, AppearanceRecord_ScriptCursor(a5)
    bra.w  MinionCombat_RestartAppearanceFlipped
MinionSoldier_EntryBrakeWait:
    rts
MinionSoldier_StopAfterEntryBrake:
    addi.l  #0x2000, recMotionX(a5)
    bmi.opt  MinionSoldier_EntryStopWait
    addq.w  #MinionPhase_Stride, minionSoldierState(a5)
    move.w  #0x40, minionSoldierActionTimer(a5)
    move.l  #0x0, recMotionX(a5)
    move.l  #MinionCombat_AnimationScript_WalkLoop, AppearanceRecord_ScriptCursor(a5)
    bra.w  MinionCombat_RestartAppearanceFlipped
MinionSoldier_EntryStopWait:
    rts
MinionSoldier_ActivateBattle:
    subq.w  #0x1, minionSoldierActionTimer(a5)
    bpl.opt  MinionSoldier_BattleActivationWait
    addq.w  #MinionPhase_Stride, minionSoldierState(a5)
    move.b  #0x0, minionSoldierControlFlags(a5)
    move.w  #0x7d9, recVitality(a5)
    move.w  #0xffff, minionSoldierRecoveryTimer(a5)
    move.w  #BannerMode_BossBarBegin, BannerMode.w
    move.w  a5, BannerBossRecord.w
    move.b  #(1<<CollisionList2Bit|1<<CollisionList6Bit), recCollisionMembership(a5)
MinionSoldier_BattleActivationWait:
    bra.w  MinionCombat_ContinueAppearanceFlipped
MinionSoldier_ChoosePursuitDirection:
    subq.w  #0x1, minionSoldierRecoveryTimer(a5)
    bpl.opt  MinionSoldier_PursuitSelectionWait
    move.l  #MinionCombat_AnimationScript_RunLoop, AppearanceRecord_ScriptCursor(a5)
    move.w  recScreenX(a6), d0
    cmp.w  recScreenX(a5), d0
    bpl.opt  MinionSoldier_SelectRightPursuit
    addq.w  #MinionPhase_Stride, minionSoldierState(a5)
    move.l  #-0x22000, recMotionX(a5)
    bra.w  MinionCombat_RestartAppearance
MinionSoldier_SelectRightPursuit:
    addq.w  #2*MinionPhase_Stride, minionSoldierState(a5)
    move.l  #0x22000, recMotionX(a5)
    bra.w  MinionCombat_RestartAppearanceFlipped
MinionSoldier_PursuitSelectionWait:
    bra.w  MinionCombat_ContinueAppearanceFacingPlayer
MinionSoldier_PursuePlayerLeft:
    btst  #MinionControl_LeftWallBit, minionSoldierControlFlags(a5)
    bne.w  MinionCombat_EnterPursuitRecovery
    bsr.w  MinionCombat_AdvanceAppearance
    move.w  recScreenX(a6), d0
    sub.w  recScreenX(a5), d0
    eori.w  #0xffff, d0
    bra.w  MinionSoldier_SelectAttackPhase
MinionSoldier_PursuePlayerRight:
    btst  #MinionControl_RightWallBit, minionSoldierControlFlags(a5)
    bne.w  MinionCombat_EnterPursuitRecovery
    bsr.w  MinionCombat_ContinueAppearanceFlipped
    move.w  recScreenX(a6), d0
    sub.w  recScreenX(a5), d0
    bra.w  MinionSoldier_SelectAttackPhase
MinionSoldier_KnockbackRecovery:
    bsr.w  MinionCombat_ApplyGravityAndCheckFloor
    beq.w  MinionCombat_EnterLandingDamageRecovery
    rts
MinionSoldier_AfterHitDecision:
    subq.w  #0x1, minionSoldierRecoveryTimer(a5)
    bpl.opt  MinionSoldier_AfterHitDecisionWait
    move.w  SceneFrameCounter.w, d0
    andi.w  #0x3, d0
    beq.w  MinionSoldier_BeginReinforcementBurst
    bra.w  MinionCombat_EnterPursuitRecovery_KeepTimer
MinionSoldier_AfterHitDecisionWait:
    rts
MinionSoldier_StandAfterHit:
    bclr  #CollisionPolicy_HeldBit, recCollisionPolicy(a5)
    bne.opt  MinionSoldier_StandAfterHitWait
    addq.w  #MinionPhase_Stride, minionSoldierState(a5)
    bsr.w  MinionCombat_ContinueAppearanceFacingVelocity
MinionSoldier_StandAfterHitWait:
    rts
MinionSoldier_SufferLandingDamage:
    bsr.w  MinionCombat_ApplyGravityAndCheckFloor
    bne.opt  MinionSoldier_LandingDamageWait
    subq.w  #0x4, recVitality(a5)
    move.b  #0xac, d0
    jsr  SoundCommandQueue_Enqueue.l
    bra.w  MinionCombat_EnterLandingDamageRecovery
MinionSoldier_LandingDamageWait:
    rts
/* Collision pass supplies +40. A successful start latches that raw RAM link;
 * later phases dereference it without selector, generation or null rechecks. */
MinionSoldier_StartLinkedGrab:
    move.w  #0x10, minionSoldierRecoveryTimer(a5)
    move.w  recCollisionLink40(a5), d0
    beq.w  MinionCombat_EnterPursuitRecovery_KeepTimer
    btst  #CollisionStatus_MutualTargetBit, recCollisionStatus(a5)
    beq.w  MinionCombat_EnterPursuitRecovery_KeepTimer
    addq.w  #MinionPhase_Stride, minionSoldierState(a5)
    move.b  #(1<<CollisionList7Bit), recCollisionMembership(a5)
    movea.w  d0, a0
    bset  #CollisionPolicy_HeldBit, recCollisionPolicy(a0)
    move.l  #0x0, recMotionX(a0)
    move.l  #0x0, recMotionY(a0)
    move.l  #0x0, recMotionX(a5)
    move.l  #0x0, recMotionY(a5)
    move.w  #0x8, minionSoldierActionTimer(a5)
    move.l  #MinionCombat_AnimationScript_LandingHold, AppearanceRecord_ScriptCursor(a5)
    cmpi.w  #0x120, recScreenX(a5)
    bmi.opt  MinionSoldier_LinkedGrabSetLeftFacing
    bclr  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    bset  #VDP_TileHFlipHighByteBit, recTileAttributes(a0)
    bra.w  MinionCombat_RestartAppearanceFacingPlayer
MinionSoldier_LinkedGrabSetLeftFacing:
    bset  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    bclr  #VDP_TileHFlipHighByteBit, recTileAttributes(a0)
    bra.w  MinionCombat_RestartAppearanceFacingPlayer
MinionSoldier_LaunchLinkedTarget:
    subq.w  #0x1, minionSoldierActionTimer(a5)
    bpl.opt  MinionSoldier_LinkedLaunchTrackTarget
    addq.w  #MinionPhase_Stride, minionSoldierState(a5)
    move.l  #-0x70000, recMotionY(a5)
    btst  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    bne.opt  MinionSoldier_LinkedLaunchSetRightVelocity
    move.l  #0x8000, recMotionX(a5)
    bra.opt  MinionSoldier_LinkedLaunchTrackTarget
MinionSoldier_LinkedLaunchSetRightVelocity:
    move.l  #-0x8000, recMotionX(a5)
MinionSoldier_LinkedLaunchTrackTarget:
    move.b  #(1<<CollisionList2Bit|1<<CollisionList6Bit), recCollisionMembership(a5)
    movea.w  recCollisionLink40(a5), a0
    bset  #CollisionPolicy_HeldBit, recCollisionPolicy(a0)
    move.w  recScreenX(a5), recScreenX(a0)
    move.w  recScreenY(a5), recScreenY(a0)
    subi.w  #0xc, recScreenY(a0)
    bra.w  MinionCombat_ContinueAppearanceFacingPlayer
MinionSoldier_TrackLinkedLaunch:
    addi.l  #MinionCombat_Gravity, recMotionY(a5)
    bmi.opt  MinionSoldier_LinkedLaunchRiseWait
    addq.w  #MinionPhase_Stride, minionSoldierState(a5)
    move.w  #0x8, minionSoldierActionTimer(a5)
    move.l  #MinionCombat_AnimationScript_StandingHold, AppearanceRecord_ScriptCursor(a5)
    bsr.w  MinionCombat_RestartAppearanceFacingPlayer
    clr.b  recCollisionStatus(a5)
    clr.b  recCollisionPolicy(a5)
    movea.w  recCollisionLink40(a5), a0
    clr.w  recCollisionLink40(a5)
    bclr  #CollisionPolicy_HeldBit, recCollisionPolicy(a0)
    bset  #CollisionPolicy_ReceivedAttackTagBit, recCollisionPolicy(a0)
    move.l  #0x4000, recMotionY(a0)
    btst  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    bne.opt  MinionSoldier_LinkedLaunchReleaseLeft
    move.l  #-0x48000, recMotionX(a0)
    rts
MinionSoldier_LinkedLaunchReleaseLeft:
    move.l  #0x48000, recMotionX(a0)
    rts
MinionSoldier_LinkedLaunchRiseWait:
    movea.w  recCollisionLink40(a5), a0
    bset  #CollisionPolicy_HeldBit, recCollisionPolicy(a0)
    move.w  recScreenX(a5), recScreenX(a0)
    move.w  recScreenY(a5), recScreenY(a0)
    subi.w  #0x10, recScreenY(a0)
    bra.w  MinionCombat_ContinueAppearanceFacingPlayer
MinionSoldier_DescendAfterLinkedLaunch:
    addi.l  #MinionCombat_Gravity, recMotionY(a5)
    subq.w  #0x1, minionSoldierActionTimer(a5)
    bpl.opt  MinionSoldier_LinkedLaunchDescentWait
    addq.w  #MinionPhase_Stride, minionSoldierState(a5)
    move.l  #MinionCombat_AnimationScript_AerialAction, AppearanceRecord_ScriptCursor(a5)
    bra.w  MinionCombat_RestartAppearanceFacingPlayer
MinionSoldier_LinkedLaunchDescentWait:
    rts
MinionSoldier_ResumeAfterLinkedLaunch:
    bsr.w  MinionCombat_ApplyGravityAndCheckFloor
    bne.opt  MinionSoldier_ResumeAfterLaunchFallWait
MinionSoldier_AerialActionLanded:
    move.w  #0x10, minionSoldierRecoveryTimer(a5)
    move.b  #(1<<CollisionList2Bit|1<<CollisionList6Bit), recCollisionMembership(a5)
    move.b  #0x0, minionSoldierControlFlags(a5)
    move.l  #MinionCombat_AnimationScript_LandingHold, AppearanceRecord_ScriptCursor(a5)
    bsr.w  MinionCombat_RestartAppearanceFacingPlayer
    move.l  #0x0, recMotionX(a5)
    move.w  #0x7fff, AppearanceRecord_FrameTimer(a5)
    cmpa.w  #FixedRecordC980, a5
    bne.opt  MinionSoldier_ResumeAfterLaunchSecondary
    move.w  #MinionSoldierPhase_ChoosePursuitDirection, minionSoldierState(a5)
    rts
MinionSoldier_ResumeAfterLaunchSecondary:
    move.w  #MinionReinforcementPhase_ChoosePursuitDirection, minionSoldierState(a5)
MinionSoldier_ResumeAfterLaunchFallWait:
    rts
/* MOVE.W retains D0's high WORD; SWAP/ASR brings it into the Y fraction.
 * BTST at SceneFrameCounter reads its HIGH BYTE (frame bit 8).
 * The later MOVEQ clears D0 before the HIGH PRNG BYTE supplies X. */
MinionSoldier_PrepareRandomJump:
    subq.w  #0x1, minionSoldierActionTimer(a5)
    bpl.opt  MinionSoldier_RandomJumpContinueAnimation
    addq.w  #MinionPhase_Stride, minionSoldierState(a5)
    move.w  RandomState.w, d0
    andi.w  #0x7, d0
    swap  d0
    asr.l  #0x2, d0
    btst  #0x0, SceneFrameCounter.w
    bne.opt  MinionSoldier_RandomJumpFinishVerticalSeed
    addi.l  #-0x24000, d0
MinionSoldier_RandomJumpFinishVerticalSeed:
    addi.l  #-0x44000, d0
    move.l  d0, recMotionY(a5)
    moveq  #0, d0
    move.b  RandomState.w, d0
    andi.w  #0x3f, d0
    swap  d0
    asr.l  #0x4, d0
    subi.l  #0x20000, d0
    move.l  d0, recMotionX(a5)
    move.w  recScreenX(a6), d0
    cmp.w  recScreenX(a5), d0
    bpl.opt  MinionSoldier_RandomJumpFaceRight
    bclr  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    bra.opt  MinionSoldier_RandomJumpContinueAnimation
MinionSoldier_RandomJumpFaceRight:
    bset  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
MinionSoldier_RandomJumpContinueAnimation:
    bra.w  MinionCombat_ContinueAppearanceFacingPlayer
MinionSoldier_PounceApproach:
    bsr.w  MinionCombat_ApplyGravityAndCheckFloor
    bsr.w  MinionCombat_TryTriggerPounce
    beq.opt  MinionSoldier_PounceApproachContinue
    btst  #0x7, recMotionY(a5)
    bne.opt  MinionSoldier_PounceApproachContinue
    addq.w  #MinionPhase_Stride, minionSoldierState(a5)
    move.l  #MinionCombat_AnimationScript_AerialAction, AppearanceRecord_ScriptCursor(a5)
    bra.w  MinionCombat_RestartAppearanceFacingPlayer
MinionSoldier_PounceApproachContinue:
    rts
MinionSoldier_PounceFlight:
    bsr.w  MinionCombat_ApplyGravityAndCheckFloor
    beq.w  MinionSoldier_AerialActionLanded
    bra.w  MinionCombat_TryTriggerPounce
    rts
MinionSoldier_PounceRecovery:
    bsr.w  MinionCombat_ApplyGravityAndCheckFloor
    beq.w  MinionSoldier_AerialActionLanded
    subq.w  #0x1, minionSoldierActionTimer(a5)
    bpl.opt  MinionSoldier_PounceRecoveryContinue
    move.w  #MinionSoldierPhase_ResumeAfterLinkedLaunch, minionSoldierState(a5)
    move.b  #(1<<CollisionList2Bit|1<<CollisionList6Bit), recCollisionMembership(a5)
    move.l  #MinionCombat_AnimationScript_AerialAction, AppearanceRecord_ScriptCursor(a5)
    bra.w  MinionCombat_RestartAppearanceFacingPlayer
MinionSoldier_PounceRecoveryContinue:
    bra.w  MinionCombat_ContinueAppearanceFacingPlayer
/* The reinforcement-burst phase gets one bounded
 * D400 $004C allocation attempt, then consumes the action timer; expiry
 * returns through the shared $18/$04 transition, while the child continues
 * under its own MinionReinforcement phase machine and the encounter sweep. */
MinionSoldier_SpawnReinforcementBurst:
    bsr.w  MinionCombat_SpawnReinforcementChild
    subq.w  #0x1, minionSoldierActionTimer(a5)
    bmi.w  MinionCombat_EnterPursuitRecovery
    bra.w  MinionCombat_ContinueAppearanceFacingPlayer
MinionSoldier_SpawnProjectileBurst:
    bsr.w  MinionCombat_SpawnGroundPlacementMarker
    bsr.w  MinionCombat_FaceActivePlayer
    subq.w  #0x1, minionSoldierActionTimer(a5)
    bpl.opt  MinionSoldier_ProjectileBurstContinue
    addq.w  #MinionPhase_Stride, minionSoldierState(a5)
    move.w  #0x8, minionSoldierActionTimer(a5)
    move.l  #-0x3c000, recMotionY(a5)
    move.l  #MinionCombat_AnimationScript_ProjectileBurst, AppearanceRecord_ScriptCursor(a5)
    bsr.w  MinionCombat_RestartAppearanceFacingPlayer
    tst.w  minionSoldierProjectileVariant(a5)
    beq.opt  MinionSoldier_ProjectileBurstCheckFacing
    btst  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    beq.opt  MinionSoldier_ProjectileBurstSetNegativeVelocity
MinionSoldier_ProjectileBurstSetPositiveVelocity:
    move.l  #0x11000, recMotionX(a5)
    rts
MinionSoldier_ProjectileBurstCheckFacing:
    btst  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    beq.opt  MinionSoldier_ProjectileBurstSetPositiveVelocity
MinionSoldier_ProjectileBurstSetNegativeVelocity:
    move.l  #-0x11000, recMotionX(a5)
MinionSoldier_ProjectileBurstContinue:
    rts
/*
 * Phase $60: eight-call airborne release window, not a landing spawner.
 * Floor contact wins before the countdown; a failed allocation at zero is
 * not retried on the next call because the word then becomes $FFFF.
 * @input A5.l Minion Soldier root, +$5C.w emitter variant 0/1 from burst setup
 * @trash A0 D0
 * @effect apply quarter gravity; landing shares recovery, other nonrelease
 * calls advance appearance. Success copies integer XY/variant into one D400
 * emitter, requests sound $CA, writes only its X integer motion seed $FF00/0 from
 * facing bit3. Do not clear phase, fractions, Y motion or unrelated scratch.
 * SP balanced; CCR internal; no direct hardware write.
 * @evidence Confirmed
 */
MinionSoldier_ReleaseCircularEmitter:
    bsr.w  MinionCombat_ApplyGravityAndCheckFloor
    beq.w  MinionSoldier_AerialActionLanded
    subq.w  #0x1, minionSoldierActionTimer(a5)
    bne.w  MinionCombat_ContinueAppearanceFacingPlayer
    jsr  FindFreeRecord_D400.l
    bne.opt  MinionSoldier_ReleaseEmitterUnavailable
    move.b  #0xca, d0
    jsr  SoundCommandQueue_Enqueue.l
    move.w  #ObjectSelector_CircularProjectileEmitter, recType(a0)
    move.w  recScreenX(a5), recScreenX(a0)
    move.w  recScreenY(a5), recScreenY(a0)
    move.w  minionSoldierProjectileVariant(a5), CircularProjectileEmitter_SpawnVariant(a0)
    btst  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    bne.opt  MinionSoldier_SeedEmitterPositiveMotion
    move.w  #0xff00, recMotionX(a0)
    rts
MinionSoldier_SeedEmitterPositiveMotion:
    move.w  #0x0, recMotionX(a0)
MinionSoldier_ReleaseEmitterUnavailable:
    rts
MinionSoldier_DefeatExitSequence:
    move.w  #0x2, ScreenShakeXCountdown.w
    subq.w  #0x1, minionSoldierActionTimer(a5)
    bmi.opt  MinionSoldier_DefeatExitReturnToBoard
    btst  #SceneFrame_ParityBit, SceneFrameCounter_LowByte.w
    beq.opt  MinionSoldier_DefeatExitRestoreAnchorPosition
    move.w  #0x220, recScreenX(a5)
    bra.w  TimedEffectRecord_SpawnNearCurrentRecord
MinionSoldier_DefeatExitRestoreAnchorPosition:
    move.w  TimedEffectRecord_HorizontalAnchor(a5), recScreenX(a5)
    rts
MinionSoldier_DefeatExitReturnToBoard:
    jsr  DicePalaceEncounter_ReturnToBoard.l
    rts
/* The reinforcement allocator owns only construction: probe D400 and the
 * next eight records, stamp selector $004C, copy the root position, and turn
 * one random sine/cosine table sample ($0140..$01BE, scaled by $10) into the
 * child's 16.16 motion.  A full probe leaves the burst timer to the caller;
 * child phase, defeat conversion, and board cleanup happen elsewhere. */
/*
 * @input A5.l root record; RandomState word supplies even angle $140..$1BE
 * @trash A0 A1 A2 D0 D1 D2
 * @preserve A3 A4 A5 A6 D3 D4 D5 D6 D7
 * @effect stamps selector/integer XY/full motion into first free D400..D700
 * Nine probes, no RNG advance or sound. Phase/fractions/appearance/health remain
 * retained; a cleared phase-zero child establishes the combat record on update.
 * SP balanced; CCR internal. Failure still consumes its caller's burst attempt.
 */
MinionCombat_SpawnReinforcementChild:
    movea.w  #ObjectPoolD400Start, a0
    jsr  FindFreeRecord_CheckCurrentAndNext8.l
    bne.opt  MinionCombat_SpawnReinforcementChild_NoFreeRecord
    move.w  #ObjectSelector_MinionReinforcement, recType(a0)
    move.w  recScreenX(a5), recScreenX(a0)
    move.w  recScreenY(a5), recScreenY(a0)
    movea.l  #SineTable, a1
    movea.l  #CosineTable, a2
    move.w  RandomState.w, d0
    andi.w  #0x7e, d0
    addi.w  #0x140, d0
    move.w  (a1, d0.w), d1
    move.w  (a2, d0.w), d2
    ext.l  d1
    ext.l  d2
    asl.l  #0x4, d1
    asl.l  #0x4, d2
    move.l  d1, recMotionY(a0)
    move.l  d2, recMotionX(a0)
MinionCombat_SpawnReinforcementChild_NoFreeRecord:
    rts
/*
 * @input A5.l root, A6.l retained player; D0.w directed pursuit offset
 * @trash A0 D0 D1
 * @preserve A1 A2 A3 A4 A5 A6 D2 D3 D4 D5 D6 D7
 * @effect selects grab, jump, reinforcement or emitter windup
 * Frame&$3FF==0 wins. BTST #1/#2 at the WORD address reads frame bits 9/10,
 * unlike the low-WORD masks below. Left pursuit supplies ~delta, not -delta.
 * Difficulty changes the grab gate; RunningRank is an even table byte offset.
 * May enqueue sound D4; SP balanced, CCR internal, no direct hardware write.
 */
MinionSoldier_SelectAttackPhase:
    move.w  SceneFrameCounter.w, d1
    andi.w  #0x3ff, d1
    beq.w  MinionSoldier_BeginReinforcementBurst
    tst.w  DifficultySetting.w
    beq.opt  MinionSoldier_AttackSelectionEvaluateRange
    btst  #0x2, SceneFrameCounter.w
    beq.opt  MinionSoldier_AttackSelectionEvaluateRange
    btst  #0x1, SceneFrameCounter.w
    beq.w  MinionSoldier_AttackSelectionLinkedGrabGate
MinionSoldier_AttackSelectionEvaluateRange:
    cmpi.w  #0x130, recScreenY(a6)
    bmi.opt  MinionSoldier_AttackSelectionCheckCloseRange
    cmpi.w  #0x12, d0
    bmi.w  MinionSoldier_BeginLinkedGrabAttack
MinionSoldier_AttackSelectionCheckCloseRange:
    cmpi.w  #0x48, d0
    bmi.w  MinionSoldier_BeginRandomJumpAttack
    btst  #0x1, SceneFrameCounter.w
    bne.opt  MinionSoldier_AttackSelectionSkipFrame
    btst  #0x2, SceneFrameCounter.w
    bne.opt  MinionSoldier_AttackSelectionPeriodicGate
    move.w  SceneFrameCounter.w, d1
    andi.w  #0xff, d1
    beq.opt  MinionSoldier_BeginProjectileBurst
    move.b  RandomState.w, d1
    andi.w  #0xf, d1
    beq.opt  MinionSoldier_BeginProjectileBurst
    rts
MinionSoldier_AttackSelectionPeriodicGate:
    move.w  SceneFrameCounter.w, d1
    andi.w  #0x7f, d1
    beq.opt  MinionSoldier_BeginProjectileBurst
    rts
/*
 * @input A5.l Minion Soldier combat root; RunningRank word and PRNG byte1
 * @trash A0 D0
 * @effect enter launch phase $5C, stop X and restart the authored pose.
 * N-only rank >=8 plus PRNG byte1 bit1 clear select variant1/timer64;
 * otherwise variant0/timer24. No RNG advance or queue/hardware write.
 * SP balanced; CCR internal.
 * @evidence Confirmed
 */
MinionSoldier_BeginProjectileBurst:
    move.w  #MinionSoldierPhase_SpawnProjectileBurst, minionSoldierState(a5)
    move.b  #MinionControl_InhibitKnockbackMask, minionSoldierControlFlags(a5)
    move.b  #(1<<CollisionList2Bit), recCollisionMembership(a5)
    move.l  #0x0, recMotionX(a5)
    move.l  #MinionCombat_AnimationScript_ProjectileBurstStart, AppearanceRecord_ScriptCursor(a5)
    bsr.w  MinionCombat_RestartAppearanceFacingPlayer
    cmpi.w  #RunningRank_Level4, RunningRank.w
    bmi.opt  MinionSoldier_ProjectileBurstShortVariant
    btst  #0x1, RandomState_Byte1.w
    bne.opt  MinionSoldier_ProjectileBurstShortVariant
    move.w  #0x40, minionSoldierActionTimer(a5)
    move.w  #0x1, minionSoldierProjectileVariant(a5)
    rts
MinionSoldier_ProjectileBurstShortVariant:
    move.w  #0x18, minionSoldierActionTimer(a5)
    move.w  #0x0, minionSoldierProjectileVariant(a5)
MinionSoldier_AttackSelectionSkipFrame:
    rts
MinionSoldier_BeginRandomJumpAttack:
    move.w  #MinionSoldierPhase_PrepareRandomJump, minionSoldierState(a5)
MinionSoldier_ConfigureRandomJumpAttack:
    move.b  #0x0, minionSoldierControlFlags(a5)
    move.b  #(1<<CollisionList2Bit|1<<CollisionList6Bit), recCollisionMembership(a5)
    move.b  #CollisionPolicy_AttackTagMask, recCollisionPolicy(a5)
    move.l  #0x0, recMotionX(a5)
    move.l  #0x0, recMotionY(a5)
    move.w  #0x8, minionSoldierActionTimer(a5)
    move.l  #MinionCombat_AnimationScript_LandingHold, AppearanceRecord_ScriptCursor(a5)
    bra.w  MinionCombat_RestartAppearanceFacingPlayer
MinionSoldier_AttackSelectionLinkedGrabGate:
    cmpi.w  #0x12, d0
    bpl.opt  MinionSoldier_AttackSelectionSkipFrame
MinionSoldier_BeginLinkedGrabAttack:
    move.w  #MinionSoldierPhase_StartLinkedGrab, minionSoldierState(a5)
    move.b  #MinionControl_InhibitKnockbackMask, minionSoldierControlFlags(a5)
    move.b  #(1<<CollisionList2Bit|1<<CollisionList6Bit|1<<CollisionList7Bit), recCollisionMembership(a5)
    rts
MinionSoldier_BeginReinforcementBurst:
    move.b  #0xd4, d0
    jsr  SoundCommandQueue_Enqueue.l
    move.w  #MinionSoldierPhase_SpawnReinforcementBurst, minionSoldierState(a5)
    move.b  #MinionControl_InhibitKnockbackMask, minionSoldierControlFlags(a5)
    move.b  #(1<<CollisionList2Bit), recCollisionMembership(a5)
    move.l  #0x0, recMotionX(a5)
    movea.l  #MinionCombat_ReinforcementBurstDurationByRank, a0
    move.w  RunningRank.w, d0
    move.w  (a0, d0.w), minionSoldierActionTimer(a5)
    move.l  #MinionCombat_AnimationScript_ReinforcementBurst, AppearanceRecord_ScriptCursor(a5)
    bra.w  MinionCombat_RestartAppearanceFacingPlayer

/*
 * RunningRank is an even BYTE offset 0..14. Duration N permits N+1
 * allocation attempts, not one allocation every N frames. No index guard.
 */
MinionCombat_ReinforcementBurstDurationByRank:
    .2byte  0x0002,0x0003,0x0004,0x0005,0x0006,0x0010,0x0020,0x0040

/*
 * @input A5.l root/reinforcement, A6.l retained player
 * @trash A0 D0
 * @preserve A1 A2 A3 A4 A5 A6 D1 D2 D3 D4 D5 D6 D7
 * @output D0.l 0 / Z=1 after entering pounce; 1 / Z=0 outside range
 * @effect within ordinary |dx|<$30, |dy|<$28 enters root $54 or child $30
 * Wrapped WORD absolute/CMP N tests are not overflow-safe. Success changes
 * membership, cursor/timer and pose, but retains motion. SP balanced; no queue.
 */
MinionCombat_TryTriggerPounce:
    move.w  recScreenX(a6), d0
    sub.w  recScreenX(a5), d0
    bpl.opt  MinionCombat_PounceCheckHorizontalDistance
    eori.w  #0xffff, d0
    addq.w  #0x1, d0
MinionCombat_PounceCheckHorizontalDistance:
    cmpi.w  #0x30, d0
    bpl.opt  MinionCombat_PounceOutOfRange
    move.w  recScreenY(a6), d0
    sub.w  recScreenY(a5), d0
    bpl.opt  MinionCombat_PounceCheckVerticalDistance
    eori.w  #0xffff, d0
    addq.w  #0x1, d0
MinionCombat_PounceCheckVerticalDistance:
    cmpi.w  #0x28, d0
    bpl.opt  MinionCombat_PounceOutOfRange
    cmpa.w  #FixedRecordC980, a5
    bne.opt  MinionCombat_PounceSelectRootOrChildPhase
    move.w  #MinionSoldierPhase_PounceRecovery, minionSoldierState(a5)
    bra.opt  MinionCombat_PounceEnterFlightPhase
MinionCombat_PounceSelectRootOrChildPhase:
    move.w  #MinionReinforcementPhase_PounceRecovery, minionSoldierState(a5)
MinionCombat_PounceEnterFlightPhase:
    move.b  #(1<<CollisionList2Bit|1<<CollisionList3Bit), recCollisionMembership(a5)
    move.l  #MinionCombat_AnimationScript_PounceWindup, AppearanceRecord_ScriptCursor(a5)
    bsr.w  MinionCombat_RestartAppearanceFacingPlayer
    move.w  #0x10, minionSoldierActionTimer(a5)
    moveq  #0, d0
    rts
MinionCombat_PounceOutOfRange:
    moveq  #1, d0
    rts
/* Spawn a short-lived generic effect around the current record.  The caller
 * supplies the horizontal anchor in the shared $5C word; both the Dice Palace
 * defeat sequence and the countdown presentation use this same record shape.
 * @input A5.l source object record
 * @trash D0 D1 A0
 * @effect may allocate one scripted-appearance record in the D400 pool
 * @evidence Confirmed
 */
TimedEffectRecord_SpawnNearCurrentRecord:
    jsr  FindFreeRecord_D400.l
    bne.opt  TimedEffectRecord_SpawnNearCurrentRecord_AllocationFailed
    move.w  #ObjectSelector_ScriptedAppearance, recType(a0)
    move.l  #AppearanceScript_SparkPal0Fade, AppearanceRecord_ScriptCursor(a0)
    move.b  RandomState.w, d0
    andi.w  #0xf, d0
    move.w  TimedEffectRecord_HorizontalAnchor(a5), d1
    subq.w  #0x8, d1
    add.w  d1, d0
    move.w  d0, recScreenX(a0)
    move.b  RandomState_Byte1.w, d0
    andi.w  #0xf, d0
    move.w  recScreenY(a5), d1
    subq.w  #0x8, d1
    add.w  d1, d0
    move.w  d0, recScreenY(a0)
TimedEffectRecord_SpawnNearCurrentRecord_AllocationFailed:
    rts
MinionCombat_SpawnGroundPlacementMarker:
    btst  #SceneFrame_ParityBit, SceneFrameCounter_LowByte.w
    bne.opt  MinionCombat_SpawnGroundPlacementMarker_SpawnSkipped
    jsr  FindFreeRecord_D400.l
    bne.opt  MinionCombat_SpawnGroundPlacementMarker_SpawnSkipped
    move.w  #ObjectSelector_OrbitingRing, recType(a0)
    move.w  recScreenX(a5), dicePalacePlacementMarkerX(a0)
    move.w  recScreenY(a5), dicePalacePlacementMarkerY(a0)
    move.w  #0x2, dicePalacePlacementMarkerXScaleShift(a0)
    move.w  #0x2, dicePalacePlacementMarkerYScaleShift(a0)
MinionCombat_SpawnGroundPlacementMarker_SpawnSkipped:
    rts
MinionCombat_FaceActivePlayer:
    move.w  recScreenX(a6), d0
    cmp.w  recScreenX(a5), d0
    bpl.opt  MinionCombat_FaceActivePlayer_SetFacingRight
    bclr  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    rts
MinionCombat_FaceActivePlayer_SetFacingRight:
    bset  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    rts
MinionCombat_EnterPursuitRecovery:
    move.w  #0x20, minionSoldierRecoveryTimer(a5)
MinionCombat_EnterPursuitRecovery_KeepTimer:
    move.b  #(1<<CollisionList2Bit|1<<CollisionList6Bit), recCollisionMembership(a5)
    move.b  #0x0, minionSoldierControlFlags(a5)
    move.l  #MinionCombat_AnimationScript_WalkLoop, AppearanceRecord_ScriptCursor(a5)
    bsr.w  MinionCombat_RestartAppearanceFacingVelocity
    move.l  #0x0, recMotionX(a5)
    cmpa.w  #FixedRecordC980, a5
    bne.opt  MinionCombat_EnterPursuitRecovery_SelectRootOrChildPhase
    move.w  #MinionSoldierPhase_ChoosePursuitDirection, minionSoldierState(a5)
    rts
MinionCombat_EnterPursuitRecovery_SelectRootOrChildPhase:
    move.w  #MinionReinforcementPhase_ChoosePursuitDirection, minionSoldierState(a5)
    rts
MinionCombat_EnterLandingDamageRecovery:
    move.w  #0x20, minionSoldierRecoveryTimer(a5)
    move.b  #MinionControl_InhibitKnockbackMask, minionSoldierControlFlags(a5)
    move.l  #MinionCombat_AnimationScript_LandingDamage, AppearanceRecord_ScriptCursor(a5)
    bsr.w  MinionCombat_RestartAppearanceFacingVelocity
    move.l  #0x0, recMotionX(a5)
    cmpa.w  #FixedRecordC980, a5
    bne.opt  MinionCombat_EnterLandingDamageRecovery_SelectRootOrChildPhase
    move.w  #MinionSoldierPhase_AfterHitDecision, minionSoldierState(a5)
    rts
MinionCombat_EnterLandingDamageRecovery_SelectRootOrChildPhase:
    move.w  #MinionReinforcementPhase_RecoveryDelay, minionSoldierState(a5)
    rts
/*
 * @input A5.l combat record, ordinary signed arena coordinate domain
 * @preserve D0 D1 D2 D3 D4 D5 D6 D7 A0 A1 A2 A3 A4 A5 A6
 * @effect refreshes wall bits; clamps integer X unless entry bit 3 inhibits it
 * Left X<$A0 -> $A1; right X>=$1A0 -> $1A1 (still beyond the right test).
 * Fractions and motion survive. SP balanced; CCR path-dependent.
 */
MinionCombat_ClampToArenaBounds:
    andi.b  #MinionControl_KeepNonWallBits, minionSoldierControlFlags(a5)
    cmpi.w  #MinionArena_LeftBoundary, recScreenX(a5)
    bpl.opt  MinionCombat_ClampToArenaBounds_CheckRightBoundary
    bset  #MinionControl_LeftWallBit, minionSoldierControlFlags(a5)
    btst  #MinionControl_UnclampedEntryBit, minionSoldierControlFlags(a5)
    bne.opt  MinionCombat_ClampToArenaBounds_Complete
    move.w  #MinionArena_LeftClampX, recScreenX(a5)
    rts
MinionCombat_ClampToArenaBounds_CheckRightBoundary:
    cmpi.w  #MinionArena_RightBoundary, recScreenX(a5)
    bmi.opt  MinionCombat_ClampToArenaBounds_Complete
    bset  #MinionControl_RightWallBit, minionSoldierControlFlags(a5)
    btst  #MinionControl_UnclampedEntryBit, minionSoldierControlFlags(a5)
    bne.opt  MinionCombat_ClampToArenaBounds_Complete
    move.w  #MinionArena_RightClampX, recScreenX(a5)
MinionCombat_ClampToArenaBounds_Complete:
    rts
/*
 * @input A5.l root/reinforcement with scheduler-produced collision flags
 * @trash A0 D0
 * @preserve A1 A2 A3 A4 A5 A6 D1 D2 D3 D4 D5 D6 D7
 * @effect status bit5 AND policy bit4 AND unlocked control enter recovery
 * Installs +/-1.125 X, -2.5 Y and standing pose; root $24, child $10.
 * Leaves collision status/tag cleanup to the scheduler. SP balanced, CCR internal.
 */
MinionCombat_ApplyCollisionKnockback:
    btst  #CollisionStatus_Damage2SubjectBit, recCollisionStatus(a5)
    beq.opt  MinionCombat_ApplyCollisionKnockback_NoCollision
    btst  #CollisionPolicy_ReceivedAttackTagBit, recCollisionPolicy(a5)
    beq.opt  MinionCombat_ApplyCollisionKnockback_NoCollision
    btst  #MinionControl_InhibitKnockbackBit, minionSoldierControlFlags(a5)
    bne.opt  MinionCombat_ApplyCollisionKnockback_NoCollision
    btst  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    bne.opt  MinionCombat_ApplyCollisionKnockback_SetNegativeVelocity
    move.l  #0x12000, recMotionX(a5)
    bra.opt  MinionCombat_ApplyCollisionKnockback_EnterRecovery
MinionCombat_ApplyCollisionKnockback_SetNegativeVelocity:
    move.l  #-0x12000, recMotionX(a5)
MinionCombat_ApplyCollisionKnockback_EnterRecovery:
    move.b  #(1<<CollisionList2Bit), recCollisionMembership(a5)
    move.b  #MinionControl_InhibitKnockbackMask, minionSoldierControlFlags(a5)
    move.l  #-0x28000, recMotionY(a5)
    move.l  #MinionCombat_AnimationScript_StandingHold, AppearanceRecord_ScriptCursor(a5)
    bsr.opt  MinionCombat_RestartAppearanceFacingPlayer
    cmpa.w  #FixedRecordC980, a5
    bne.opt  MinionCombat_ApplyCollisionKnockback_SelectRootOrChildPhase
    move.w  #MinionSoldierPhase_KnockbackRecovery, minionSoldierState(a5)
    rts
MinionCombat_ApplyCollisionKnockback_SelectRootOrChildPhase:
    move.w  #MinionReinforcementPhase_LandFromEntry, minionSoldierState(a5)
MinionCombat_ApplyCollisionKnockback_NoCollision:
    rts
/*
 * @input A5.l combat record with full 16.16 Y motion and integer Y
 * @trash D0
 * @preserve D1 D2 D3 D4 D5 D6 D7 A0 A1 A2 A3 A4 A5 A6
 * @output Z=1 only after nonnegative Y motion reaches floor; Z=0 in flight
 * @effect adds 0.25 gravity; floor clamps integer Y to $148 and clears Y motion
 * Does not integrate XY or clear Y fraction. Rising preserves D0; descending
 * above floor sets D0.l=1. Wrapped CMP N, X path-dependent, SP balanced.
 */
MinionCombat_ApplyGravityAndCheckFloor:
    addi.l  #MinionCombat_Gravity, recMotionY(a5)
    btst  #0x7, recMotionY(a5)
    bne.opt  MinionCombat_GravityCheck_Rising
    cmpi.w  #MinionArena_FloorY, recScreenY(a5)
    bmi.opt  MinionCombat_GravityCheck_AboveFloor
    move.w  #MinionArena_FloorY, recScreenY(a5)
    move.l  #0x0, recMotionY(a5)
    rts
MinionCombat_GravityCheck_AboveFloor:
    moveq  #1, d0
MinionCombat_GravityCheck_Rising:
    rts
MinionCombat_RestartAppearanceFacingPlayer:
    btst  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    bne.opt  MinionCombat_RestartAppearanceFlipped
    bra.opt  MinionCombat_RestartAppearance
MinionCombat_RestartAppearanceFacingVelocity:
    btst  #0x7, recMotionX(a5)
    beq.opt  MinionCombat_RestartAppearance
MinionCombat_RestartAppearanceFlipped:
    bsr.opt  MinionCombat_RestartAppearance
    ori.w  #VDP_TileHFlip, recTileAttributes(a5)
    rts
MinionCombat_ContinueAppearanceFacingPlayer:
    btst  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    bne.opt  MinionCombat_ContinueAppearanceFlipped
    bra.opt  MinionCombat_AdvanceAppearance
MinionCombat_ContinueAppearanceFacingVelocity:
    btst  #0x7, recMotionX(a5)
    beq.opt  MinionCombat_AdvanceAppearance
MinionCombat_ContinueAppearanceFlipped:
    bsr.opt  MinionCombat_AdvanceAppearance
    ori.w  #VDP_TileHFlip, recTileAttributes(a5)
    rts
/* Timer zero makes this call load the first row immediately. */
MinionCombat_RestartAppearance:
    move.w  #0x0, AppearanceRecord_FrameTimer(a5)
/*
 * @input A5.l combat record with negative-expiry duration-first cursor/timer
 * @trash A0 D0
 * @preserve A1 A2 A3 A4 A5 A6 D1 D2 D3 D4 D5 D6 D7
 * @effect advances one frame row, follows one negative-duration loop pointer
 * Shared stepper does NOT decrement lifetime +4E. Duration N lasts N+1 calls
 * between loads. Non-C980 records clear palette bit13 after every call; the
 * root retains it. Scene attribute mask is ORed on reload. SP balanced.
 * Unflipped continuation does not clear a retained flip until a row reload;
 * flipped wrappers OR $0800 even when no row loaded. CCR is not a public result.
 */
MinionCombat_AdvanceAppearance:
    jsr  AppearanceScript_StepLooping.l
    cmpa.w  #FixedRecordC980, a5
    beq.opt  MinionCombat_AdvanceAppearance_KeepPrimaryAttributes
    andi.w  #~VDP_TilePalette1&0xFFFF, recTileAttributes(a5)
MinionCombat_AdvanceAppearance_KeepPrimaryAttributes:
    rts

/* Signed duration WORD + SingleSpriteFrame; negative duration + LONG loop.
 * Holds are finite $7FFF timers. PounceWindup falls through into EntryHold;
 * ProjectileBurst falls through into StandingHold. */
MinionCombat_AnimationScript_WalkLoop:
    .2byte  0x0008
    SingleSpriteFrame 0xE300,0x0A00,-8,-9
    .2byte  0x0008
    SingleSpriteFrame 0xE309,0x0900,-8,-8
    .2byte  0xFFFF /* end of script, continue with */
    .4byte  MinionCombat_AnimationScript_WalkLoop
MinionCombat_AnimationScript_ReinforcementBurst:
    .2byte  0x0002
    SingleSpriteFrame 0xE300,0x0A00,-8,-9
    .2byte  0x0002
    SingleSpriteFrame 0xE309,0x0900,-8,-8
    .2byte  0xFFFF /* end of script, continue with */
    .4byte  MinionCombat_AnimationScript_ReinforcementBurst
MinionCombat_AnimationScript_RunLoop:
    .2byte  0x0003
    SingleSpriteFrame 0xE32A,0x0900,-12,-8
    .2byte  0x0003
    SingleSpriteFrame 0xE330,0x0600,-8,-8
    .2byte  0x0003
    SingleSpriteFrame 0xE336,0x0900,-12,-8
    .2byte  0x0003
    SingleSpriteFrame 0xE33C,0x0600,-8,-8
    .2byte  0xFFFF /* end of script, continue with */
    .4byte  MinionCombat_AnimationScript_RunLoop
MinionCombat_AnimationScript_LandingHold:
    .2byte  0x0008
    SingleSpriteFrame 0xE30F,0x0900,-12,-8
    .2byte  0x7FFF
    SingleSpriteFrame 0xE34B,0x0600,-8,-12
MinionCombat_AnimationScript_PounceWindup:
    .2byte  0x0003
    SingleSpriteFrame 0xE315,0x0A00,-12,-12
    .2byte  0x0002
    SingleSpriteFrame 0xE342,0x0900,-12,-8
MinionCombat_AnimationScript_EntryHold:
    .2byte  0x7FFF
    SingleSpriteFrame 0xE31E,0x0900,-12,-8
MinionCombat_AnimationScript_ProjectileBurst:
    .2byte  0x0008
    SingleSpriteFrame 0xE34B,0x0600,-8,-12
MinionCombat_AnimationScript_StandingHold:
    .2byte  0x7FFF
    SingleSpriteFrame 0xE342,0x0900,-12,-8
MinionCombat_AnimationScript_LandingDamage:
    .2byte  0x7FFF
    SingleSpriteFrame 0xE348,0x0800,-12,1
MinionCombat_AnimationScript_AerialAction:
    .2byte  0x7FFF
    SingleSpriteFrame 0xE315,0x0A00,-12,-12
MinionCombat_AnimationScript_ProjectileBurstStart:
    .2byte  0x7FFF
    SingleSpriteFrame 0xE324,0x0900,-12,-8

/* The scheduler decrements nonnegative ObjectPoolRetirementCountdown before
 * this pass. Root defeat writes 4: later-slot children convert this pass,
 * earlier-slot children wait. No persistent completion latch is installed. */
/*
 * @input A5.l Minion Soldier reinforcement record
 * @trash A0 A1 A6 D0
 * @preserve A2 A3 A4 A5 D1 D2 D3 D4 D5 D6 D7
 * @effect advances the shared reinforcement combat and retirement lifecycle
 * Nonnegative pool countdown converts before health/dispatch, without score;
 * otherwise negative health awards 16 then converts. Conversion installs
 * $0100/056450, clears phase/render/membership/full motion, and enqueues CE,
 * retaining frame timer, integer XY, fractions and scratch. Phase-zero birth
 * installs health18/bounds/render but retains entry motion. Dispatch/link/
 * cursor/player domains match the root. SP balanced, CCR internal, no VDP/DMA.
 * @evidence Confirmed
 */
MinionReinforcement_Update:
    tst.w  ObjectPoolRetirementCountdown.w
    bpl.opt  MinionReinforcement_ConvertToGenericEffect
    move.w  recVitality(a5), d0
    bpl.opt  MinionReinforcement_ProcessActiveCombat
    moveq  #16, d0 /* 10 pts (BCD: 0x10) */
    jsr  AwardScore.l
MinionReinforcement_ConvertToGenericEffect:
    move.w  #ObjectSelector_ScriptedAppearance, recType(a5)
    move.l  #AppearanceScript_SparkPal0Fade, AppearanceRecord_ScriptCursor(a5)
    move.w  #0x0, AppearanceRecord_LifecyclePhase(a5)
    move.w  #RecControl_Hidden, recRenderState(a5)
    move.b  #CollisionMembership_None, recCollisionMembership(a5)
    move.l  #0x0, recMotionX(a5)
    move.l  #0x0, recMotionY(a5)
    move.b  #0xce, d0
    jmp  SoundCommandQueue_Enqueue.l
MinionReinforcement_ProcessActiveCombat:
    bsr.w  MinionCombat_ClampToArenaBounds
    btst  #CollisionPolicy_HeldBit, recCollisionPolicy(a5)
    beq.opt  MinionReinforcement_ApplyKnockbackPath
    bclr  #CollisionPolicy_HeldBit, recCollisionPolicy(a5)
    move.w  #MinionReinforcementPhase_StandAfterHit, minionSoldierState(a5)
    move.b  #(1<<CollisionList2Bit), recCollisionMembership(a5)
    move.b  #MinionControl_InhibitKnockbackMask, minionSoldierControlFlags(a5)
    move.l  #0x0, recMotionX(a5)
    move.l  #0x0, recMotionY(a5)
    move.l  #MinionCombat_AnimationScript_StandingHold, AppearanceRecord_ScriptCursor(a5)
    bsr.w  MinionCombat_RestartAppearanceFacingPlayer
    bra.opt  MinionReinforcement_DispatchLifecyclePhase
MinionReinforcement_ApplyKnockbackPath:
    bsr.w  MinionCombat_ApplyCollisionKnockback
MinionReinforcement_DispatchLifecyclePhase:
    movea.w  DicePalaceActivePlayerRecord.w, a6
    movea.w  minionSoldierState(a5), a0
    movea.l  MinionReinforcement_LifecyclePhaseTable(pc, a0.w), a0
    jmp  (a0)

MinionReinforcement_LifecyclePhaseTable:
    .4byte  MinionReinforcement_Initialize /* phase $00 */
    .4byte  MinionReinforcement_ChoosePursuitDirection /* phase $04 */
    .4byte  MinionReinforcement_PursuePlayerLeft /* phase $08 */
    .4byte  MinionReinforcement_PursuePlayerRight /* phase $0C */
    .4byte  MinionReinforcement_LandFromEntry /* phase $10 */
    .4byte  MinionReinforcement_RecoveryDelay /* phase $14 */
    .4byte  MinionReinforcement_StandAfterHit /* phase $18 */
    .4byte  MinionReinforcement_WaitForFloorContact /* phase $1C */
    .4byte  MinionReinforcement_ResetAfterLanding /* phase $20 */
    .4byte  MinionReinforcement_PrepareRandomJump /* phase $24 */
    .4byte  MinionReinforcement_PounceApproach /* phase $28 */
    .4byte  MinionReinforcement_PounceFlight /* phase $2C */
    .4byte  MinionReinforcement_PounceRecovery /* phase $30 */

MinionReinforcement_Initialize:
    move.w  #MinionReinforcementPhase_ResetAfterLanding, minionSoldierState(a5)
    move.w  #RecControl_RenderMoving, recRenderState(a5)
    move.b  #0x0, minionSoldierControlFlags(a5)
    move.w  #0x12, recVitality(a5)
    move.b  #(1<<CollisionList2Bit|1<<CollisionList6Bit), recCollisionMembership(a5)
    move.w  #0x5, recDamage(a5)
    move.l  #RecBounds(-4, 4, -16, 16), recSecondaryBoundsLocalTop(a5)
    move.l  #RecBounds(-3, 4, -12, 12), recPrimaryBoundsLocalTop(a5)
    move.l  #MinionCombat_AnimationScript_AerialAction, AppearanceRecord_ScriptCursor(a5)
    bra.w  MinionCombat_RestartAppearanceFacingVelocity
MinionReinforcement_ChoosePursuitDirection:
    subq.w  #0x1, minionSoldierRecoveryTimer(a5)
    bpl.opt  MinionReinforcement_PursuitSelectionWait
    move.l  #MinionCombat_AnimationScript_RunLoop, AppearanceRecord_ScriptCursor(a5)
    move.w  recScreenX(a6), d0
    cmp.w  recScreenX(a5), d0
    bpl.opt  MinionReinforcement_SelectRightPursuit
    addq.w  #MinionPhase_Stride, minionSoldierState(a5)
    move.l  #-0x20000, recMotionX(a5)
    bra.w  MinionCombat_RestartAppearance
MinionReinforcement_SelectRightPursuit:
    addq.w  #2*MinionPhase_Stride, minionSoldierState(a5)
    move.l  #0x20000, recMotionX(a5)
    bra.w  MinionCombat_RestartAppearanceFlipped
MinionReinforcement_PursuitSelectionWait:
    bra.w  MinionCombat_ContinueAppearanceFacingPlayer
MinionReinforcement_PursuePlayerLeft:
    btst  #MinionControl_LeftWallBit, minionSoldierControlFlags(a5)
    bne.w  MinionCombat_EnterPursuitRecovery
    bsr.w  MinionCombat_AdvanceAppearance
    move.w  recScreenX(a6), d0
    sub.w  recScreenX(a5), d0
    eori.w  #0xffff, d0
    bra.w  MinionReinforcement_CheckPursuitJumpRange
MinionReinforcement_PursuePlayerRight:
    btst  #MinionControl_RightWallBit, minionSoldierControlFlags(a5)
    bne.w  MinionCombat_EnterPursuitRecovery
    bsr.w  MinionCombat_ContinueAppearanceFlipped
    move.w  recScreenX(a6), d0
    sub.w  recScreenX(a5), d0
    bra.w  MinionReinforcement_CheckPursuitJumpRange
MinionReinforcement_LandFromEntry:
    bsr.w  MinionCombat_ApplyGravityAndCheckFloor
    beq.w  MinionCombat_EnterLandingDamageRecovery
    rts
MinionReinforcement_RecoveryDelay:
    subq.w  #0x1, minionSoldierRecoveryTimer(a5)
    bmi.w  MinionCombat_EnterPursuitRecovery_KeepTimer
    rts
MinionReinforcement_StandAfterHit:
    bclr  #CollisionPolicy_HeldBit, recCollisionPolicy(a5)
    bne.opt  MinionReinforcement_StandAfterHit_WaitForCollisionRelease
    addq.w  #MinionPhase_Stride, minionSoldierState(a5)
    bsr.w  MinionCombat_ContinueAppearanceFacingVelocity
MinionReinforcement_StandAfterHit_WaitForCollisionRelease:
    rts
MinionReinforcement_WaitForFloorContact:
    move.b  minionSoldierControlFlags(a5), d0
    andi.w  #(1<<MinionControl_RightWallBit)|(1<<MinionControl_LeftWallBit), d0
    bne.opt  MinionReinforcement_MarkDefeatedOnLanding
    bsr.w  MinionCombat_ApplyGravityAndCheckFloor
    bne.opt  MinionReinforcement_WaitForFloorContact_Airborne
MinionReinforcement_MarkDefeatedOnLanding:
    move.w  #0xffff, recVitality(a5)
MinionReinforcement_WaitForFloorContact_Airborne:
    rts
MinionReinforcement_ResetAfterLanding:
    bsr.w  MinionCombat_ApplyGravityAndCheckFloor
    bne.opt  MinionReinforcement_ResetAfterLanding_Airborne
MinionReinforcement_ResetAfterLanding_InstallIdle:
    move.w  #0x10, minionSoldierRecoveryTimer(a5)
    move.w  #MinionReinforcementPhase_ChoosePursuitDirection, minionSoldierState(a5)
    move.b  #(1<<CollisionList2Bit|1<<CollisionList6Bit), recCollisionMembership(a5)
    move.b  #0x0, minionSoldierControlFlags(a5)
    move.l  #MinionCombat_AnimationScript_LandingHold, AppearanceRecord_ScriptCursor(a5)
    bsr.w  MinionCombat_RestartAppearanceFacingPlayer
    move.l  #0x0, recMotionX(a5)
    move.w  #0x7fff, AppearanceRecord_FrameTimer(a5)
MinionReinforcement_ResetAfterLanding_Airborne:
    rts
/* Same retained D0 high-WORD fraction as the root; Y base is -4.75.
 * MOVEQ before X uses high PRNG byte &$38, yielding half-unit steps. */
MinionReinforcement_PrepareRandomJump:
    subq.w  #0x1, minionSoldierActionTimer(a5)
    bpl.opt  MinionReinforcement_PrepareRandomJump_Continue
    addq.w  #MinionPhase_Stride, minionSoldierState(a5)
    move.w  RandomState.w, d0
    andi.w  #0x7, d0
    swap  d0
    asr.l  #0x2, d0
    addi.l  #-0x4c000, d0
    move.l  d0, recMotionY(a5)
    moveq  #0, d0
    move.b  RandomState.w, d0
    andi.w  #0x38, d0
    swap  d0
    asr.l  #0x4, d0
    subi.l  #0x20000, d0
    move.l  d0, recMotionX(a5)
    move.w  recScreenX(a6), d0
    cmp.w  recScreenX(a5), d0
    bpl.opt  MinionReinforcement_PrepareRandomJump_FaceRight
    bclr  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    bra.opt  MinionReinforcement_PrepareRandomJump_Continue
MinionReinforcement_PrepareRandomJump_FaceRight:
    bset  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
MinionReinforcement_PrepareRandomJump_Continue:
    bra.w  MinionCombat_ContinueAppearanceFacingPlayer
MinionReinforcement_PounceApproach:
    bsr.w  MinionCombat_ApplyGravityAndCheckFloor
    bsr.w  MinionCombat_TryTriggerPounce
    beq.opt  MinionReinforcement_PounceApproach_WaitForRange
    btst  #0x7, recMotionY(a5)
    bne.opt  MinionReinforcement_PounceApproach_WaitForRange
    addq.w  #MinionPhase_Stride, minionSoldierState(a5)
    move.l  #MinionCombat_AnimationScript_AerialAction, AppearanceRecord_ScriptCursor(a5)
    bra.w  MinionCombat_RestartAppearanceFacingPlayer
MinionReinforcement_PounceApproach_WaitForRange:
    rts
MinionReinforcement_PounceFlight:
    bsr.w  MinionCombat_ApplyGravityAndCheckFloor
    beq.w  MinionSoldier_AerialActionLanded
    bra.w  MinionCombat_TryTriggerPounce
    rts
MinionReinforcement_PounceRecovery:
    bsr.w  MinionCombat_ApplyGravityAndCheckFloor
    beq.w  MinionReinforcement_ResetAfterLanding_InstallIdle
    subq.w  #0x1, minionSoldierActionTimer(a5)
    bpl.opt  MinionReinforcement_PounceRecovery_Continue
    move.w  #MinionReinforcementPhase_ResetAfterLanding, minionSoldierState(a5)
    move.b  #(1<<CollisionList2Bit|1<<CollisionList6Bit), recCollisionMembership(a5)
    move.l  #MinionCombat_AnimationScript_AerialAction, AppearanceRecord_ScriptCursor(a5)
    bra.w  MinionCombat_RestartAppearanceFacingPlayer
MinionReinforcement_PounceRecovery_Continue:
    bra.w  MinionCombat_ContinueAppearanceFacingPlayer
MinionReinforcement_CheckPursuitJumpRange:
    cmpi.w  #0x50, d0
    bmi.opt  MinionReinforcement_BeginRandomJumpFromPursuit
    rts
MinionReinforcement_BeginRandomJumpFromPursuit:
    move.w  #MinionReinforcementPhase_PrepareRandomJump, minionSoldierState(a5)
    bra.w  MinionSoldier_ConfigureRandomJumpAttack
