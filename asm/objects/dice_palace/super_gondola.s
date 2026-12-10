/* MODULE OWNERSHIP */
/* @module dice_palace_super_gondola $045010 $045D18 */
/* @region m68k_code super_gondola_update $045010 $045062 */
/* @region pointer_table super_gondola_lifecycle_phase_table $045062 $045072 */
/* @region m68k_code super_gondola_initialize $045072 $0450E8 */
/* @region structured_data super_gondola_move_interval_by_running_rank $0450E8 $0450F8 */
/* @region m68k_code super_gondola_exit_scroll $0450F8 $045226 */
/* @region structured_data super_gondola_ring_slots $045226 $045236 */
/* @region m68k_code super_gondola_scroll_helpers $045236 $045432 */
/* @region structured_data super_gondola_follower_types $045432 $045442 */
/* @region m68k_code super_gondola_spawn_exit_particle $045442 $04549E */
/* @region pointer_table super_gondola_spread_shot_follower_lifecycle_phase_table $04549E $0454AA */
/* @region m68k_code super_gondola_spread_shot_follower_lifecycle_phases $0454AA $045566 */
/* @region pointer_table super_gondola_falling_hazard_spawner_lifecycle_phase_table $045566 $04556E */
/* @region m68k_code super_gondola_falling_hazard_spawner_lifecycle_phases $04556E $0455D2 */
/* @region pointer_table super_gondola_shooter_follower_lifecycle_phase_table $0455D2 $0455E2 */
/* @region m68k_code super_gondola_shooter_follower_lifecycle_phases $0455E2 $045674 */
/* @region structured_data super_gondola_shooter_follower_muzzlex $045674 $045680 */
/* @region m68k_code super_gondola_shooter_follower_phase0c $045680 $045736 */
/* @region pointer_table super_gondola_scroll_control_lifecycle_phase_table $045736 $04573E */
/* @region m68k_code super_gondola_scroll_control_lifecycle_phases $04573E $0457AE */
/* @region pointer_table super_gondola_map_impact_dropper_lifecycle_phase_table $0457AE $0457BA */
/* @region m68k_code super_gondola_map_impact_dropper_lifecycle_phases $0457BA $045858 */
/* @region structured_data super_gondola_map_impact_dropper_animations $045858 $045868 */
/* @region m68k_code super_gondola_ring_enemy_shared_helpers $045868 $045918 */
/* @region structured_data super_gondola_ring_enemy_timer_by_running_rank $045918 $045928 */
/* @region m68k_code super_gondola_ring_enemy_clip_helper $045928 $045B72 */
/* @region pointer_table super_gondola_spawned_hazard_lifecycle_phase_table $045B72 $045B7A */
/* @region m68k_code super_gondola_spawned_hazard_lifecycle_phases $045B7A $045D12 */
/* @region structured_data super_gondola_shooter_follower_body_angles $045D12 $045D18 */
/* @external AwardScore $0035D6 */
/* @external AppearanceScript_BurstPal0Flicker $0563EE */
/* @external AppearanceScript_SparkPal0Fade $056450 */
/* @external AppearanceScript_SuperGondolaRisingEffectLoop $0567AC */
/* @external FindFreeRecord_D400 $055FC0 */
/* @external MapCollision_QueryPoint $00B95A */
/* @external Random_Next $003630 */
/* @external RequestSoundBEEveryEighthFrame $02A27A */
/* @external SoundCommandQueue_Enqueue $003196 */
/* @external SpawnRecordFromD400AtOffset $056AF4 */
/* @external DicePalaceEncounter_ReturnToBoard $041E10 */
/* @external VdpDmaQueue_Append4x4Block $001AB0 */
/* @external VdpDmaQueue_Append4x4BlockWithShadow $001AB8 */
/* @external SineTable $02977C */
/* @external CosineTable $0297FC */
/* END MODULE OWNERSHIP */
/*
 * Super Gondola's eight-slot ring, follower families, generated hazards and
 * exit scroll. Completion counts blocking selectors, not descendants. Ring
 * selection, clipping, scroll/DMA and collision-shadow helpers stay private
 * with their consumers; the encounter loader owns the shared arena resources.
 */

    .section .rom.dice_palace_super_gondola,"ax",@progbits

    .global SuperGondola_Update
    .global SuperGondolaSpreadShotFollower_Update
    .global SuperGondolaFallingHazardSpawner_Update
    .global SuperGondolaShooterFollower_Update
    .global SuperGondolaScrollControlFollower_Update
    .global SuperGondolaMapImpactDropper_Update
    .global SuperGondolaFallingMapPiece_Update
    .global SuperGondolaSpawnedHazard_Update

    .extern AwardScore
    .extern AppearanceScript_BurstPal0Flicker
    .extern AppearanceScript_SparkPal0Fade
    .extern AppearanceScript_SuperGondolaRisingEffectLoop
    .extern FindFreeRecord_D400
    .extern MapCollision_QueryPoint
    .extern Random_Next
    .extern RequestSoundBEEveryEighthFrame
    .extern SoundCommandQueue_Enqueue
    .extern SpawnRecordFromD400AtOffset
    .extern DicePalaceEncounter_ReturnToBoard
    .extern VdpDmaQueue_Append4x4Block
    .extern VdpDmaQueue_Append4x4BlockWithShadow
    .extern SineTable
    .extern CosineTable

#include "../../gnu/hardware/vdp.inc"
    .include "../../gnu/game_ram.inc"
    .include "../../gnu/stages/dice_palace.inc"
    .include "../../gnu/objects/record_fields.inc"
    .include "../../gnu/objects/render_fields.inc"
#include "../../gnu/objects/collision_fields.inc"
    .include "../../gnu/objects/selectors.inc"
    .include "../../gnu/objects/paired_radial_emitter_fields.inc"
    .include "../../gnu/objects/appearance_record_fields.inc"
    .include "../../gnu/banner_modes.inc"
    .include "../../gnu/game_vdp.inc"

/*
 * @input A5.l Super Gondola root record at C980, from board phase $44
 * Nonzero active masks preempt invalid/disabled selections before dispatch,
 * suppressing the retained board-slot commit; zero masks continue. Normal
 * exit-scroll completion commits a preterminal slot.
 * @trash A0 A1 A2 D0 D1 D2 D5 D6 D7
 * @preserve D3 D4 A3 A4 A5 A6
 * @note CCR is not a public result; phase/rank/pointer domains are caller-owned.
 * @effect advances ring selection, scene scrolling, follower completion, or board return
 * @evidence Confirmed
 */
SuperGondola_Update:
    tst.b  ActivePlayerMask.w
    beq.opt  SuperGondola_DispatchLifecyclePhase
    cmpi.w  #DicePalacePlayer1Record, DicePalaceActivePlayerRecord.w
    beq.opt  SuperGondola_CheckPlayer1Active
    cmpi.w  #DicePalacePlayer2Record, DicePalaceActivePlayerRecord.w
    bne.opt  SuperGondola_ReturnIfActivePlayerInvalid
    btst  #ActivePlayer2Bit, ActivePlayerMask.w
    bne.opt  SuperGondola_DispatchLifecyclePhase
    bra.opt  SuperGondola_ReturnIfActivePlayerInvalid
SuperGondola_CheckPlayer1Active:
    btst  #ActivePlayer1Bit, ActivePlayerMask.w
    bne.opt  SuperGondola_DispatchLifecyclePhase
SuperGondola_ReturnIfActivePlayerInvalid:
    move.w  #0x1, DicePalaceSuppressBoardStamp.w
    jmp  DicePalaceEncounter_ReturnToBoard.l
SuperGondola_DispatchLifecyclePhase:
    bsr.w  SuperGondola_CheckBlockingFollowerSet
    bne.w  SuperGondola_Return
    movea.w  superGondolaState(a5), a0
    movea.l  SuperGondola_LifecyclePhaseTable(pc, a0.w), a0
    jmp  (a0)

SuperGondola_LifecyclePhaseTable:
    .4byte  SuperGondola_Initialize /* phase $00 */
    .4byte  SuperGondola_WaitForRingSelection /* phase $04 */
    .4byte  SuperGondola_ScrollToTarget /* phase $08 */
    .4byte  SuperGondola_ExitScroll /* phase $0C */

/*
 * Seed rate +1 and interval $40. The eight member offsets are C0..360; the
 * builder does not normalize them. Cleared scene storage supplies other fields.
 */
SuperGondola_Initialize:
    addq.w  #DicePalace_PhaseStep, superGondolaState(a5)
    move.b  #PlaneScroll_Auto, PlaneB_ScrollControlFlags.w
    move.b  #VDP_HScroll_PerTile+VDP_VScroll_WholePlane, VdpRegisterCache_ScrollModeValue.w
    move.w  #0x40, superGondolaMoveInterval(a5)
    moveq  #0, d0
    move.w  #0x1, SuperGondolaRingScrollRate.w
    move.w  d0, SuperGondolaRingScrollPhase.w
    move.w  d0, SuperGondolaRingScrollPosition.w
    move.w  d0, (SceneWorkspace8000+0x100A).w /* @numeric: cleared Gondola scratch; consumer unknown */
    move.w  d0, SuperGondolaPlaneASeamPhase.w
    move.w  d0, SuperGondolaPlaneAScrollRequest.w
    bra.w  SuperGondola_BuildRingFollowers
SuperGondola_WaitForRingSelection:
    subq.w  #0x1, superGondolaMoveInterval(a5)
    bpl.opt  SuperGondola_AdvanceScrollWhileWaiting
    bsr.w  SuperGondola_PickRingSlotAndSetTarget
SuperGondola_AdvanceScrollWhileWaiting:
    bsr.w  SuperGondola_AdvanceScroll
    rts
/*
 * The target phase advances the ring once per update. On exact target match it
 * stops the signed rate and reloads `SuperGondola_MoveIntervalByRunningRank`;
 * the next phase-`$04` interval is therefore rank-scaled rather than a fixed
 * copy of the initial `$40` delay.
 */
SuperGondola_ScrollToTarget:
    bsr.w  SuperGondola_AdvanceScroll
    move.w  SuperGondolaRingScrollPosition.w, d0
    cmp.w  superGondolaScrollTarget(a5), d0
    bne.opt  SuperGondola_ContinueTargetScroll
    move.w  #SuperGondolaPhase_WaitForSelection, superGondolaState(a5)
    move.w  #0x0, SuperGondolaRingScrollRate.w
    movea.l  #SuperGondola_MoveIntervalByRunningRank, a0
    move.w  RunningRank.w, d0
    move.w  (a0, d0.w), superGondolaMoveInterval(a5)
SuperGondola_ContinueTargetScroll:
    rts

/*
 * Indexed by RunningRank, the dynamic running-rank offset.
 */
SuperGondola_MoveIntervalByRunningRank:
    .2byte  0x0080,0x0078,0x0070,0x0068,0x0060,0x0030,0x0020,0x0010

/*
 * Phase `$0C` is the normal completion hold: it emits the type-`$0100` exit
 * particle, requests sound `$BE` every eight frames, increments the signed
 * ring rate every eight frames, and keeps servicing scroll/seam DMA. A
 * nonnegative rate reaches `$28` and calls the common board return; bit `$7`
 * guards the signed negative side from that return.
 */
SuperGondola_ExitScroll:
    jsr  RequestSoundBEEveryEighthFrame.l
    bsr.w  SuperGondola_SpawnExitParticle
    move.w  SceneFrameCounter.w, d0
    andi.w  #0x7, d0
    bne.opt  SuperGondola_ContinueExitScroll
    addi.w  #0x1, SuperGondolaRingScrollRate.w
SuperGondola_ContinueExitScroll:
    bsr.w  SuperGondola_AdvanceScroll
    btst  #0x7, SuperGondolaRingScrollRate.w
    bne.opt  SuperGondola_ExitScrollDone
    cmpi.w  #0x28, SuperGondolaRingScrollRate.w
    bmi.opt  SuperGondola_ExitScrollDone
    jsr  DicePalaceEncounter_ReturnToBoard.l
SuperGondola_ExitScrollDone:
    rts
/*
 * @input A5.l root in a valid phase; fixed ring C9E0..CC80
 * @trash A2 D7
 * @preserve D0 D1 D2 D3 D4 D5 D6 A0 A1 A3 A4 A5 A6
 * @output Z=0 only when active ring becomes empty; skip the old phase handler
 * @effect clears Plane-A velocity and enters exit phase, but retains ring rate
 * @evidence Confirmed
 */
SuperGondola_CheckBlockingFollowerSet:
    tst.w  superGondolaState(a5)
    beq.opt  SuperGondola_BlockingFollowerPresent
    cmpi.w  #SuperGondolaPhase_ExitScroll, superGondolaState(a5)
    beq.opt  SuperGondola_BlockingFollowerPresent
    movea.w  #SuperGondolaRingRecordPool, a2
    move.w  #SuperGondola_RingMemberCount-1, d7
SuperGondola_BlockingFollowerScan:
    cmpi.w  #ObjectSelector_SuperGondolaScrollControlFollower, recType(a2)
    beq.opt  SuperGondola_NextRingSlot
    cmpi.w  #ObjectSelector_SuperGondolaSpreadShotFollower, recType(a2)
    beq.opt  SuperGondola_BlockingFollowerPresent
    cmpi.w  #ObjectSelector_SuperGondolaShooterFollower, recType(a2)
    beq.opt  SuperGondola_BlockingFollowerPresent
    cmpi.w  #ObjectSelector_SuperGondolaMapImpactDropper, recType(a2)
    beq.opt  SuperGondola_BlockingFollowerPresent
    cmpi.w  #ObjectSelector_SuperGondolaFallingHazardSpawner, recType(a2)
    beq.opt  SuperGondola_BlockingFollowerPresent
SuperGondola_NextRingSlot:
    lea.l  ObjectRecordSize(a2), a2
    dbra  d7, SuperGondola_BlockingFollowerScan
    move.w  #0x0, SceneCamera_PlaneA_VelocityX.w
    move.w  #SuperGondolaPhase_ExitScroll, superGondolaState(a5)
SuperGondola_BlockingFollowerPresent:
    rts
/*
 * @input A5.l waiting root; pre-scan proves at least one blocking ring selector
 * @trash A0 A2 D0 D1
 * @preserve D2 D3 D4 D5 D6 D7 A1 A3 A4 A5 A6
 * @effect reads RandomState without advancing it; cycles at most eight slots,
 * chooses target/rate, or seeds a five-update wait if already there
 * @note both half-turn ties choose -2; CCR is not a result
 * @evidence Confirmed
 */
SuperGondola_PickRingSlotAndSetTarget:
    movea.l  #SuperGondola_RingMemberRecordPointers, a0
    move.w  RandomState.w, d0
SuperGondola_FindBlockingSlotLoop:
    andi.w  #0xe, d0
    movea.w  (a0, d0.w), a2
    cmpi.w  #ObjectSelector_SuperGondolaScrollControlFollower, recType(a2)
    beq.opt  SuperGondola_SkipNonblockingRingSlot
    cmpi.w  #ObjectSelector_SuperGondolaSpreadShotFollower, recType(a2)
    beq.opt  SuperGondola_ComputeTargetPhase
    cmpi.w  #ObjectSelector_SuperGondolaShooterFollower, recType(a2)
    beq.opt  SuperGondola_ComputeTargetPhase
    cmpi.w  #ObjectSelector_SuperGondolaMapImpactDropper, recType(a2)
    beq.opt  SuperGondola_ComputeTargetPhase
    cmpi.w  #ObjectSelector_SuperGondolaFallingHazardSpawner, recType(a2)
    beq.opt  SuperGondola_ComputeTargetPhase
SuperGondola_SkipNonblockingRingSlot:
    addq.w  #0x2, d0
    bra.opt  SuperGondola_FindBlockingSlotLoop
SuperGondola_ComputeTargetPhase:
    move.w  superGondolaRingMemberPhaseOffset(a2), d0
    addi.w  #SuperGondola_MemberPhaseStep, d0
    move.w  #SuperGondola_TargetPhaseOrigin, d1
    sub.w  d0, d1
    cmpi.w  #SuperGondola_RingPeriod, d1
    bmi.opt  SuperGondola_SetScrollTarget
    subi.w  #SuperGondola_RingPeriod, d1
SuperGondola_SetScrollTarget:
    move.w  d1, superGondolaScrollTarget(a5)
    sub.w  SuperGondolaRingScrollPosition.w, d1
    beq.opt  SuperGondola_TargetAlreadyReached
    bmi.opt  SuperGondola_SetNegativeScrollRate
    addq.w  #DicePalace_PhaseStep, superGondolaState(a5)
    cmpi.w  #SuperGondola_RingHalfTurn, d1
    bpl.opt  SuperGondola_UseNegativeScrollRate
SuperGondola_SetPositiveScrollRate:
    move.w  #0x2, SuperGondolaRingScrollRate.w
    rts
SuperGondola_SetNegativeScrollRate:
    addq.w  #DicePalace_PhaseStep, superGondolaState(a5)
    cmpi.w  #-SuperGondola_RingHalfTurn, d1
    bmi.opt  SuperGondola_SetPositiveScrollRate
SuperGondola_UseNegativeScrollRate:
    move.w  #0xfffe, SuperGondolaRingScrollRate.w
    rts
SuperGondola_TargetAlreadyReached:
    move.w  #0x4, superGondolaMoveInterval(a5)
    rts

/*
 * Indexed by four bits of the random word at RandomState.
 */
SuperGondola_RingMemberRecordPointers:
    .2byte  0xC9E0,0xCA40,0xCAA0,0xCB00,0xCB60,0xCBC0,0xCC20,0xCC80

/*
 * @input valid ring position/rate and even seam phase; pending request bit 0
 * @trash A0 D0 D1 D2 D5 D6 D7
 * @preserve D3 D4 A1 A2 A3 A4 A5 A6
 * @effect steps WORD phase, normalizes position once, queues twelve ring DMA
 * rows plus optional four-row seam/shadow, then writes Plane-A HScroll
 * @note arbitrary deltas and queue capacity are not guarded; CCR is not a result
 * @evidence Confirmed
 */
SuperGondola_AdvanceScroll:
    bsr.opt  SuperGondola_StepScrollByRate
    bsr.opt  SuperGondola_QueueRingScrollTileTransfers
    bsr.w  SuperGondola_ApplyScrollVelocityAndUpdateSeam
    bsr.opt  SuperGondola_WriteHScrollColumn
    rts
SuperGondola_StepScrollByRate:
    move.w  SuperGondolaRingScrollRate.w, d0
    add.w  d0, SuperGondolaRingScrollPhase.w
    add.w  d0, SuperGondolaRingScrollPosition.w
    rts
/*
 * @input ring phase and seam phase WORDs
 * @trash A0 D0 D7
 * @preserve D1 D2 D3 D4 D5 D6 A1 A2 A3 A4 A5 A6
 * @effect writes 7 full/9 ASR-half/4 ASR-quarter rows at E480..E6E0 and
 * 4 seam rows at E700..E760; stride $20, Plane-B words untouched
 * @evidence Confirmed
 */
SuperGondola_WriteHScrollColumn:
    movea.w  #SuperGondola_HScrollRingRows, a0
    move.w  #SuperGondola_HScrollFullRateRows-1, d7
    move.w  SuperGondolaRingScrollPhase.w, d0
SuperGondola_WriteHScrollTopRowsLoop:
    move.w  d0, (a0)
    adda.w  #DicePalace_HScrollRowStride, a0
    dbra  d7, SuperGondola_WriteHScrollTopRowsLoop
    move.w  #SuperGondola_HScrollHalfRateRows-1, d7
    asr.w  #0x1, d0
SuperGondola_WriteHScrollMiddleRowsLoop:
    move.w  d0, (a0)
    adda.w  #DicePalace_HScrollRowStride, a0
    dbra  d7, SuperGondola_WriteHScrollMiddleRowsLoop
    move.w  #SuperGondola_HScrollQuarterRateRows-1, d7
    asr.w  #0x1, d0
SuperGondola_WriteHScrollBottomRowsLoop:
    move.w  d0, (a0)
    adda.w  #DicePalace_HScrollRowStride, a0
    dbra  d7, SuperGondola_WriteHScrollBottomRowsLoop
    movea.w  #SuperGondola_HScrollSeamRows, a0
    move.w  #SuperGondola_HScrollSeamRowCount-1, d7
SuperGondola_WriteHScrollPlaneARowsLoop:
    move.w  SuperGondolaPlaneASeamPhase.w, (a0)
    adda.w  #DicePalace_HScrollRowStride, a0
    dbra  d7, SuperGondola_WriteHScrollPlaneARowsLoop
    rts
/*
 * Select and queue three 4x4 source blocks for the current wrapped ring-scroll
 * position, targeting three successive VRAM rows.
 */
SuperGondola_QueueRingScrollTileTransfers:
    move.w  SuperGondolaRingScrollPhase.w, d2
    andi.w  #0x1ff, d2
    move.w  #0x200, d1
    sub.w  d2, d1
    asr.w  #0x2, d1
    btst  #0x7, SuperGondolaRingScrollRate.w
    bne.opt  SuperGondola_RingTileDmaOffset_NegativeRate
    addi.w  #0x80, d1
    bra.opt  SuperGondola_RingTileDmaOffsetReady
SuperGondola_RingTileDmaOffset_NegativeRate:
    addi.w  #0x58, d1
SuperGondola_RingTileDmaOffsetReady:
    andi.w  #0x78, d1
    addi.w  #0xc000, d1
    move.w  SuperGondolaRingScrollPosition.w, d2
    bpl.opt  SuperGondola_NormalizeRingScrollPosition
    addi.w  #SuperGondola_RingPeriod, d2
    bra.opt  SuperGondola_RingScrollPositionNormalized
SuperGondola_NormalizeRingScrollPosition:
    cmpi.w  #SuperGondola_RingPeriod, d2
    bmi.opt  SuperGondola_RingScrollPositionNormalized
    subi.w  #SuperGondola_RingPeriod, d2
SuperGondola_RingScrollPositionNormalized:
    move.w  d2, SuperGondolaRingScrollPosition.w
    move.w  #SuperGondola_RingPeriod, d0
    sub.w  d2, d0
    asr.w  #0x2, d0
    btst  #0x7, SuperGondolaRingScrollRate.w
    bne.opt  SuperGondola_SeamTileDmaOffset_NegativeRate
    addi.w  #0x78, d0
    bra.opt  SuperGondola_SeamTileDmaOffsetReady
SuperGondola_SeamTileDmaOffset_NegativeRate:
    addi.w  #0x58, d0
SuperGondola_SeamTileDmaOffsetReady:
    bsr.opt  SuperGondola_SelectRingTileSources
    move.l  d5, d0
    jsr  VdpDmaQueue_Append4x4Block.l
    move.l  d6, d0
    addi.w  #0x200, d1
    jsr  VdpDmaQueue_Append4x4Block.l
    move.l  d7, d0
    addi.w  #0x200, d1
    jmp  VdpDmaQueue_Append4x4Block.l
/*
 * Convert the scroll remainder into one of three source-block triplets.
 */
SuperGondola_SelectRingTileSources:
    andi.l  #0xfff8, d0
    divu.w  #0x18, d0
    swap  d0
    cmpi.w  #0x10, d0
    beq.opt  SuperGondola_SelectRingTileSources_TripletLast
    cmpi.w  #0x8, d0
    beq.opt  SuperGondola_SelectRingTileSources_TripletMiddle
    move.l  #SuperGondola_RingTop0, d5
    move.l  #SuperGondola_RingMiddle0, d6
    move.l  #SuperGondola_RingBottom0, d7
    rts
SuperGondola_SelectRingTileSources_TripletMiddle:
    move.l  #SuperGondola_RingTop1, d5
    move.l  #SuperGondola_RingMiddle1, d6
    move.l  #SuperGondola_RingBottom1, d7
    rts
SuperGondola_SelectRingTileSources_TripletLast:
    move.l  #SuperGondola_RingTop2, d5
    move.l  #SuperGondola_RingMiddle2, d6
    move.l  #SuperGondola_RingBottom2, d7
    rts
/*
 * Only a pending request drives Plane A: FFFF means -2, 0003 means +2. Queue
 * one map block at the old aligned seam before stepping; clear pending at the
 * new 32-pixel alignment. Seam phase stays even modulo $200.
 */
SuperGondola_ApplyScrollVelocityAndUpdateSeam:
    btst  #SuperGondola_ScrollRequest_PendingBit, SuperGondolaPlaneAScrollRequestLowByte.w
    beq.opt  SuperGondola_StopPlaneAScroll
    move.w  SuperGondolaPlaneASeamPhase.w, d0
    move.w  d0, d1
    andi.w  #0x1e, d0
    bne.opt  SuperGondola_ApplyPlaneAScrollRequest
    andi.w  #0x1fe, d1
    move.w  #0x200, d0
    sub.w  d1, d0
    asr.w  #0x2, d0
    btst  #SuperGondola_ScrollRequest_NegativeBit, SuperGondolaPlaneAScrollRequest.w
    bne.opt  SuperGondola_SeamDmaOffset_NegativeRate
    addi.w  #0x58, d0
    bra.opt  SuperGondola_SeamDmaSourceAddressReady
SuperGondola_SeamDmaOffset_NegativeRate:
    addi.w  #0x78, d0
SuperGondola_SeamDmaSourceAddressReady:
    andi.w  #0x78, d0
    addi.w  #0xcc00, d0
    move.w  d0, d1
    move.l  #SuperGondola_SeamMapBlock, d0
    jsr  VdpDmaQueue_Append4x4BlockWithShadow.l
SuperGondola_ApplyPlaneAScrollRequest:
    move.w  SuperGondolaPlaneAScrollRequest.w, d0
    andi.w  #SuperGondola_ScrollRequest_StepMask, d0
    move.w  d0, SceneCamera_PlaneA_VelocityX.w
    sub.w  d0, SuperGondolaPlaneASeamPhase.w
    andi.w  #0x1fe, SuperGondolaPlaneASeamPhase.w
    move.w  SuperGondolaPlaneASeamPhase.w, d1
    andi.w  #0x1e, d1
    bne.opt  SuperGondola_KeepScrollRequestPending
    bclr  #SuperGondola_ScrollRequest_PendingBit, SuperGondolaPlaneAScrollRequestLowByte.w
SuperGondola_KeepScrollRequestPending:
    rts
SuperGondola_StopPlaneAScroll:
    move.w  #0x0, SceneCamera_PlaneA_VelocityX.w
    rts
/*
 * Populate the fixed encounter ring in place: the eight selector words are
 * written to `$C9E0,$CA40,...,$CC80`, and each record's `+$06` phase advances
 * by `$60` from `$00C0`. These are the records the root scans and the child
 * handlers later retag to `$008C`; generated hazards/bodies use other pools.
 */
SuperGondola_BuildRingFollowers:
    movea.w  #SuperGondolaRingRecordPool, a0
    movea.l  #SuperGondola_RingMemberSelectors, a1
    move.w  #SuperGondola_FirstMemberPhase, d0
    move.w  #SuperGondola_RingMemberCount-1, d7
SuperGondola_BuildRingFollowers_NextSlot:
    move.w  (a1)+, recType(a0)
    move.w  d0, superGondolaRingMemberPhaseOffset(a0)
    addi.w  #SuperGondola_MemberPhaseStep, d0
    lea.l  ObjectRecordSize(a0), a0
    dbra  d7, SuperGondola_BuildRingFollowers_NextSlot
    rts

SuperGondola_RingMemberSelectors:
    .2byte  ObjectSelector_SuperGondolaSpreadShotFollower
    .2byte  ObjectSelector_SuperGondolaShooterFollower
    .2byte  ObjectSelector_SuperGondolaMapImpactDropper
    .2byte  ObjectSelector_SuperGondolaShooterFollower
    .2byte  ObjectSelector_SuperGondolaMapImpactDropper
    .2byte  ObjectSelector_SuperGondolaFallingHazardSpawner
    .2byte  ObjectSelector_SuperGondolaSpreadShotFollower
    .2byte  ObjectSelector_SuperGondolaScrollControlFollower

SuperGondola_SpawnExitParticle:
    jsr  FindFreeRecord_D400.l
    bne.opt  SuperGondola_SpawnExitParticle_NoFreeRecord
    move.w  #ObjectSelector_ScriptedAppearance, recType(a0)
    move.l  #AppearanceScript_BurstPal0Flicker, AppearanceRecord_ScriptCursor(a0)
    move.w  RandomState.w, d0
    andi.w  #0xff, d0
    addi.w  #0xa0, d0
    move.w  d0, recScreenX(a0)
    move.b  RandomState.w, d0
    andi.w  #0xff, d0
    addi.w  #0x90, d0
    move.w  d0, recScreenY(a0)
    move.w  SuperGondolaRingScrollRate.w, d0
    eori.w  #0xffff, d0
    asr.w  #0x2, d0
    move.w  d0, recMotionX(a0)
SuperGondola_SpawnExitParticle_NoFreeRecord:
    rts
/*
 * @input A5.l Super Gondola spread-shot follower record
 * @trash A0 A1 D0 D1 D4 D5 D6 D7
 * @preserve D2 D3 A2 A3 A4 A5 A6
 * @note CCR is not a public result; phase/rank/pointer domains are caller-owned.
 * @effect waits only in the attack band, then requests one child on EASY or
 * three otherwise at timer $20; partial allocation has no rollback
 * @evidence Confirmed
 */
SuperGondolaSpreadShotFollower_Update:
    bsr.w  SuperGondolaRingMember_ConvertIfDefeated
    bne.opt  SuperGondola_Return
    bsr.w  SuperGondolaRingMember_ReportCollisionToBanner
    movea.w  superGondolaRingMemberState(a5), a0
    movea.l  SuperGondolaSpreadShotFollower_LifecyclePhaseTable(pc, a0.w), a0
    jmp  (a0)

SuperGondolaSpreadShotFollower_LifecyclePhaseTable:
    .4byte  SuperGondolaSpreadShotFollower_Initialize /* phase $00 */
    .4byte  SuperGondolaSpreadShotFollower_AnimateAndWait /* phase $04 */
    .4byte  SuperGondolaSpreadShotFollower_SpawnSpreadAttackRecords /* phase $08 */

SuperGondolaSpreadShotFollower_Initialize:
    bsr.w  SuperGondolaRingMember_SetCommonFields
    move.w  #0x312, recTileAttributes(a5)
    bra.w  SuperGondolaRingMember_RollAttackTimerByRunningRank
SuperGondolaSpreadShotFollower_AnimateAndWait:
    bsr.w  SuperGondolaRingMember_ClipToScrolledWindow
    bne.opt  SuperGondolaSpreadShotFollower_SelectIdleTile
    subq.w  #0x1, superGondolaRingMemberTimer(a5)
    bpl.opt  SuperGondolaSpreadShotFollower_SelectIdleTile
    addq.w  #DicePalace_PhaseStep, superGondolaRingMemberState(a5)
    move.w  #0x40, superGondolaSpreadShotPhaseTimer(a5)
SuperGondolaSpreadShotFollower_SetStandardIdleTile:
    move.w  #0x312, recTileAttributes(a5)
    rts
SuperGondolaSpreadShotFollower_SelectIdleTile:
    btst  #SceneFrame_4FrameToggleBit, SceneFrameCounter_LowByte.w
    bne.opt  SuperGondolaSpreadShotFollower_SetStandardIdleTile
    move.w  #0x322, recTileAttributes(a5)
SuperGondola_Return:
    rts
SuperGondolaSpreadShotFollower_SpawnSpreadAttackRecords:
    bsr.w  SuperGondolaRingMember_ClipToScrolledWindow
    bne.opt  SuperGondolaSpreadShotFollower_ResetAttackCycle
    subq.w  #0x1, superGondolaSpreadShotPhaseTimer(a5)
    bpl.opt  SuperGondolaSpreadShotFollower_CheckAttackSpawnWindow
SuperGondolaSpreadShotFollower_ResetAttackCycle:
    subq.w  #DicePalace_PhaseStep, superGondolaRingMemberState(a5)
    bra.w  SuperGondolaRingMember_RollAttackTimerByRunningRank
SuperGondolaSpreadShotFollower_CheckAttackSpawnWindow:
    cmpi.w  #0x20, superGondolaSpreadShotPhaseTimer(a5)
    bne.opt  SuperGondolaSpreadShotFollower_FinishAttackSpawnStep
    move.w  #ObjectSelector_BouncingOrbAttackClearShadow, d4
    move.w  #0x20, d7
    move.w  #0xc, d5
    moveq  #1, d6
    jsr  SpawnRecordFromD400AtOffset.l
    tst.w  DifficultySetting.w
    beq.opt  SuperGondolaSpreadShotFollower_FinishAttackSpawnStep
    move.w  #0x10, d7
    move.w  #0xa, d5
    move.w  #0x9, d6
    jsr  SpawnRecordFromD400AtOffset.l
    move.w  #0x30, d7
    move.w  #0xa, d5
    move.w  #0xfff9, d6
    jmp  SpawnRecordFromD400AtOffset.l
SuperGondolaSpreadShotFollower_FinishAttackSpawnStep:
    rts
/*
 * `$02E8` uses the shared blocking-member death/banner helpers. Its active
 * phase rolls a running-rank timer and, when the attack band permits and
 * `$DE80` is free, creates selector `$0310` at the member position plus eight
 * pixels of Y. The spawned hazard is outside the eight-slot ring and therefore
 * cannot satisfy or block the root's completion scan.
 * @input A5.l Super Gondola falling-hazard spawner record
 * @trash A0 A1 D0 D1
 * @preserve D2 D3 D4 D5 D6 D7 A2 A3 A4 A5 A6
 * @note CCR is not a public result; phase/rank/pointer domains are caller-owned.
 * @effect advances the follower timer and may create the fixed spawned hazard
 * @evidence Confirmed
 */
SuperGondolaFallingHazardSpawner_Update:
    bsr.w  SuperGondolaRingMember_ConvertIfDefeated
    bne.opt  SuperGondola_Return
    bsr.w  SuperGondolaRingMember_ReportCollisionToBanner
    movea.w  superGondolaRingMemberState(a5), a0
    movea.l  SuperGondolaFallingHazardSpawner_LifecyclePhaseTable(pc, a0.w), a0
    jmp  (a0)

SuperGondolaFallingHazardSpawner_LifecyclePhaseTable:
    .4byte  SuperGondolaFallingHazardSpawner_Initialize /* phase $00 */
    .4byte  SuperGondolaFallingHazardSpawner_WaitAndSpawn /* phase $04 */

SuperGondolaFallingHazardSpawner_Initialize:
    bsr.w  SuperGondolaRingMember_SetCommonFields
    move.w  #0x362, recTileAttributes(a5)
    bra.w  SuperGondolaRingMember_RollAttackTimerByRunningRank
SuperGondolaFallingHazardSpawner_WaitAndSpawn:
    subq.w  #0x1, superGondolaRingMemberTimer(a5)
    bpl.opt  SuperGondolaFallingHazardSpawner_ClipWhileSpawnTimerActive
    bsr.w  SuperGondolaRingMember_RollAttackTimerByRunningRank
    bsr.w  SuperGondolaRingMember_ClipToScrolledWindow
    bne.w  SuperGondola_Return
    tst.w  SuperGondolaSpawnedHazardRecord.w
    bne.w  SuperGondola_Return
    movea.w  #SuperGondolaSpawnedHazardRecord, a0
    move.w  #ObjectSelector_SuperGondolaSpawnedHazard, recType(a0)
    move.w  #SuperGondolaSpawnedHazard_Phase_Initialize, superGondolaSpawnedHazardState(a0)
    move.w  recScreenX(a5), recScreenX(a0)
    move.w  recScreenY(a5), recScreenY(a0)
    addq.w  #0x8, recScreenY(a0)
    rts
SuperGondolaFallingHazardSpawner_ClipWhileSpawnTimerActive:
    bra.w  SuperGondolaRingMember_ClipToScrolledWindow
/*
 * `$02E4` alternates its common sprite/timer phases with a muzzle marker on
 * even frames. The facing offset selects the three X/Y muzzle pairs; after
 * the fire timer reaches its launch window, `SuperGondolaShooterFollower_SpawnAngledBody`
 * creates a selector `$0010` body using angle table `$0080/$0040/$00C0` and
 * the shared sine/cosine tables. These effects do not add a ring slot.
 * @input A5.l Super Gondola shooter-follower record
 * @trash A0 A1 A2 A3 A4 D0 D1 D2
 * @preserve D3 D4 D5 D6 D7 A5 A6
 * @note CCR is not a public result; phase/rank/pointer domains are caller-owned.
 * @effect advances aiming, muzzle presentation, collision, death, or firing state
 * @evidence Confirmed
 */
SuperGondolaShooterFollower_Update:
    bsr.w  SuperGondolaRingMember_ConvertIfDefeated
    bne.w  SuperGondola_Return
    bsr.w  SuperGondolaRingMember_ReportCollisionToBanner
    movea.w  superGondolaRingMemberState(a5), a0
    movea.l  SuperGondolaShooterFollower_LifecyclePhaseTable(pc, a0.w), a0
    jmp  (a0)

SuperGondolaShooterFollower_LifecyclePhaseTable:
    .4byte  SuperGondolaShooterFollower_Initialize /* phase $00 */
    .4byte  SuperGondolaShooterFollower_AimAndWait /* phase $04 */
    .4byte  SuperGondolaShooterFollower_PlaceMuzzleMarker /* phase $08 */
    .4byte  SuperGondolaShooterFollower_Fire /* phase $0C */

SuperGondolaShooterFollower_Initialize:
    bsr.w  SuperGondolaRingMember_SetCommonFields
    move.w  #0x332, recTileAttributes(a5)
    bra.w  SuperGondolaRingMember_RollAttackTimerByRunningRank
SuperGondolaShooterFollower_AimAndWait:
    bsr.w  SuperGondolaRingMember_ClipToScrolledWindow
    subq.w  #0x1, superGondolaRingMemberTimer(a5)
    bpl.opt  SuperGondolaShooterFollower_UpdateFacingForPlayer
    addq.w  #DicePalace_PhaseStep, superGondolaRingMemberState(a5)
    move.w  #0x30, superGondolaRingMemberTimer(a5)
SuperGondolaShooterFollower_UpdateFacingForPlayer:
    bra.w  SuperGondolaShooterFollower_UpdateFacingByPlayerDistance
SuperGondolaShooterFollower_PlaceMuzzleMarker:
    bsr.w  SuperGondolaRingMember_ClipToScrolledWindow
    bne.opt  SuperGondolaShooterFollower_RestartAimAfterHidden
    subq.w  #0x1, superGondolaRingMemberTimer(a5)
    bpl.opt  SuperGondolaShooterFollower_TryPlaceMuzzleMarker
    addq.w  #DicePalace_PhaseStep, superGondolaRingMemberState(a5)
    move.w  #0x20, superGondolaRingMemberTimer(a5)
    rts
SuperGondolaShooterFollower_TryPlaceMuzzleMarker:
    btst  #SceneFrame_ParityBit, SceneFrameCounter_LowByte.w
    bne.opt  SuperGondolaShooterFollower_FinishMuzzleMarkerStep
    jsr  FindFreeRecord_D400.l
    bne.opt  SuperGondolaShooterFollower_FinishMuzzleMarkerStep
    move.w  #ObjectSelector_DicePalacePlacementMarker, recType(a0)
    movea.l  #SuperGondolaShooterFollower_MuzzleOffsetX, a2
    movea.l  #SuperGondolaShooterFollower_MuzzleOffsetY, a3
    move.w  superGondolaShooterFacingOffset(a5), d0
    move.w  recScreenX(a5), d1
    move.w  recScreenY(a5), d2
    add.w  (a2, d0.w), d1
    add.w  (a3, d0.w), d2
    move.w  d1, dicePalacePlacementMarkerX(a0)
    move.w  d2, dicePalacePlacementMarkerY(a0)
    move.w  #0x1, dicePalacePlacementMarkerXScaleShift(a0)
    move.w  #0x1, dicePalacePlacementMarkerYScaleShift(a0)
SuperGondolaShooterFollower_FinishMuzzleMarkerStep:
    rts

/*
 * Facing offset 0/2/4 selects neutral/right/left muzzle coordinates.
 */
SuperGondolaShooterFollower_MuzzleOffsetX:
    .2byte  0x0000,0x0008,0xFFF8
SuperGondolaShooterFollower_MuzzleOffsetY:
    .2byte  0x0010,0x000C,0x000C

SuperGondolaShooterFollower_Fire:
    bsr.w  SuperGondolaRingMember_ClipToScrolledWindow
    btst  #RecControl_RenderEnabledBit, recRenderState(a5)
    beq.opt  SuperGondolaShooterFollower_RestartAimAfterHidden
    subq.w  #0x1, superGondolaRingMemberTimer(a5)
    bpl.opt  SuperGondolaShooterFollower_CheckLaunchWindow
SuperGondolaShooterFollower_RestartAimAfterHidden:
    move.w  #SuperGondolaMemberPhase_Wait, superGondolaRingMemberState(a5)
    bra.w  SuperGondolaRingMember_RollAttackTimerByRunningRank
/*
 * Timer $10 is the cue; the sixteen values $0F..$00 each attempt a body.
 * Visible edge members can fire even when clipping returns nonzero.
 */
SuperGondolaShooterFollower_CheckLaunchWindow:
    cmpi.w  #0x10, superGondolaRingMemberTimer(a5)
    bmi.w  SuperGondolaShooterFollower_SpawnAngledBody
    bne.opt  SuperGondolaShooterFollower_WaitBeforeLaunchCue
    move.b  #0xb9, d0
    jmp  SoundCommandQueue_Enqueue.l
SuperGondolaShooterFollower_WaitBeforeLaunchCue:
    rts
SuperGondolaShooterFollower_UpdateFacingByPlayerDistance:
    tst.w  DifficultySetting.w
    beq.opt  SuperGondolaShooterFollower_FaceNeutral
    movea.w  DicePalaceActivePlayerRecord.w, a0
    move.w  recScreenX(a0), d0
    sub.w  recScreenX(a5), d0
    bmi.opt  SuperGondolaShooterFollower_FaceLeftTowardPlayer
    cmpi.w  #0x30, d0
    bmi.opt  SuperGondolaShooterFollower_FaceNeutral
    move.w  #0x342|VDP_TileHFlip, recTileAttributes(a5)
    move.w  #0x2, superGondolaShooterFacingOffset(a5)
    rts
SuperGondolaShooterFollower_FaceLeftTowardPlayer:
    cmpi.w  #0xffd0, d0
    bpl.opt  SuperGondolaShooterFollower_FaceNeutral
    move.w  #0x342, recTileAttributes(a5)
    move.w  #0x4, superGondolaShooterFacingOffset(a5)
    rts
SuperGondolaShooterFollower_FaceNeutral:
    move.w  #0x332, recTileAttributes(a5)
    move.w  #0x0, superGondolaShooterFacingOffset(a5)
    rts
/*
 * `$02E0` is the nonblocking seam member. After clipping, a contact on bit 5
 * of `+$22` writes `$FFFF` when the active player is left of X `$0120`, or
 * `$0003` otherwise, into `$FFFF900C`; the low byte at `$900D` becomes the
 * pending bit consumed by `SuperGondola_ApplyScrollVelocityAndUpdateSeam`.
 * Its phase-`$04` mapping is `$0309` while a request is pending and `$0300`
 * otherwise; it never participates in the blocking-member scan.
 * @input A5.l Super Gondola scroll-control follower record
 * @trash A0 D0
 * @preserve D1 D2 D3 D4 D5 D6 D7 A1 A2 A3 A4 A5 A6
 * @note CCR is not a public result; phase/rank/pointer domains are caller-owned.
 * @effect publishes the pending seam direction and updates its visible state
 * @evidence Confirmed
 */
SuperGondolaScrollControlFollower_Update:
    bsr.w  SuperGondolaRingMember_ClipToScrolledWindow
    btst  #RecControl_RenderEnabledBit, recRenderState(a5)
    beq.w  SuperGondola_Return
    cmpi.w  #SuperGondolaPhase_ExitScroll, SuperGondola_RingRootPhase.w
    bmi.opt  SuperGondolaScrollControlFollower_DispatchLifecycle
    move.w  #RecControl_Retire, recRenderState(a5)
    rts
SuperGondolaScrollControlFollower_DispatchLifecycle:
    movea.w  superGondolaRingMemberState(a5), a0
    movea.l  SuperGondolaScrollControlFollower_LifecyclePhaseTable(pc, a0.w), a0
    jmp  (a0)

SuperGondolaScrollControlFollower_LifecyclePhaseTable:
    .4byte  SuperGondolaScrollControlFollower_InitializeSeamFollower /* phase $00 */
    .4byte  SuperGondolaScrollControlFollower_UpdatePendingSeamRequest /* phase $04 */

SuperGondolaScrollControlFollower_InitializeSeamFollower:
    bsr.w  SuperGondolaRingMember_SetCommonFields
    move.w  #GameVram_CommonActorTileBase, recTileAttributes(a5)
    move.w  #SingleSprite_Size24x24, recSingleSpriteSizeAndLink(a5)
    move.w  #SingleSprite_Center24x24, recSingleSpriteOffsets(a5)
    rts
SuperGondolaScrollControlFollower_UpdatePendingSeamRequest:
    btst  #SuperGondola_ScrollRequest_PendingBit, SuperGondolaPlaneAScrollRequestLowByte.w
    bne.opt  SuperGondolaScrollControlFollower_ShowPendingTile
    btst  #CollisionStatus_Damage2SubjectBit, recCollisionStatus(a5)
    beq.opt  SuperGondolaScrollControlFollower_ShowIdleTile
    movea.w  DicePalaceActivePlayerRecord.w, a0
    cmpi.w  #0x120, recScreenX(a0)
    bpl.opt  SuperGondolaScrollControlFollower_RequestRightSeamStep
    move.w  #SuperGondola_ScrollRequest_Left, SuperGondolaPlaneAScrollRequest.w
    bra.opt  SuperGondolaScrollControlFollower_ShowPendingTile
SuperGondolaScrollControlFollower_RequestRightSeamStep:
    move.w  #SuperGondola_ScrollRequest_Right, SuperGondolaPlaneAScrollRequest.w
SuperGondolaScrollControlFollower_ShowPendingTile:
    move.w  #0x309, recTileAttributes(a5)
    rts
SuperGondolaScrollControlFollower_ShowIdleTile:
    move.w  #GameVram_CommonActorTileBase, recTileAttributes(a5)
    rts
/*
 * @input A5.l Super Gondola map-impact dropper record
 * @trash A0 A1 D0 D1
 * @preserve D2 D3 D4 D5 D6 D7 A2 A3 A4 A5 A6
 * @note CCR is not a public result; phase/rank/pointer domains are caller-owned.
 * @effect advances collision, death, animation, and falling-piece spawning state
 * @evidence Confirmed
 */
SuperGondolaMapImpactDropper_Update:
    bsr.w  SuperGondolaRingMember_ConvertIfDefeated
    bne.w  SuperGondola_Return
    bsr.w  SuperGondolaRingMember_ReportCollisionToBanner
    movea.w  superGondolaRingMemberState(a5), a0
    movea.l  SuperGondolaMapImpactDropper_LifecyclePhaseTable(pc, a0.w), a0
    jmp  (a0)

SuperGondolaMapImpactDropper_LifecyclePhaseTable:
    .4byte  SuperGondolaMapImpactDropper_Initialize /* phase $00 */
    .4byte  SuperGondolaMapImpactDropper_Wait /* phase $04 */
    .4byte  SuperGondolaMapImpactDropper_AnimateAndSpawn /* phase $08 */

SuperGondolaMapImpactDropper_Initialize:
    bsr.w  SuperGondolaRingMember_SetCommonFields
    move.w  #0x372, recTileAttributes(a5)
    move.w  #SingleSprite_Size24x24, recSingleSpriteSizeAndLink(a5)
    move.w  #SingleSprite_Center24x24, recSingleSpriteOffsets(a5)
/*
 * Load the base running-rank timer without the random addition used by the
 * shared SuperGondolaRingMember_RollAttackTimerByRunningRank entry.
 */
SuperGondolaMapImpactDropper_LoadBaseTimer:
    moveq  #0, d1
    bra.w  SuperGondolaRingMember_LoadRankTimerWithOffset
SuperGondolaMapImpactDropper_Wait:
    bsr.w  SuperGondolaRingMember_ClipToScrolledWindow
    subq.w  #0x1, superGondolaRingMemberTimer(a5)
    bpl.opt  SuperGondolaMapImpactDropper_WaitForAnimationExpiry
    addq.w  #DicePalace_PhaseStep, superGondolaRingMemberState(a5)
    move.w  #0x18, superGondolaRingMemberTimer(a5)
SuperGondolaMapImpactDropper_WaitForAnimationExpiry:
    rts
SuperGondolaMapImpactDropper_AnimateAndSpawn:
    subq.w  #0x1, superGondolaRingMemberTimer(a5)
    bpl.opt  SuperGondolaMapImpactDropper_UpdateAnimationFrame
    move.w  #SuperGondolaMemberPhase_Wait, superGondolaRingMemberState(a5)
    move.w  #0x372, recTileAttributes(a5)
    bsr.opt  SuperGondolaMapImpactDropper_LoadBaseTimer
    bra.w  SuperGondolaRingMember_ClipToScrolledWindow
SuperGondolaMapImpactDropper_UpdateAnimationFrame:
    move.w  superGondolaRingMemberTimer(a5), d0
    andi.w  #0x1c, d0
    asr.w  #0x1, d0
    movea.l  #SuperGondolaMapImpactDropper_AnimationFrames, a0
    move.w  (a0, d0.w), recTileAttributes(a5)
    bsr.w  SuperGondolaRingMember_ClipToScrolledWindow
    bne.opt  SuperGondolaMapImpactDropper_SkipSpawn
    cmpi.w  #0xc, superGondolaRingMemberTimer(a5)
    bne.opt  SuperGondolaMapImpactDropper_SkipSpawn
    jsr  FindFreeRecord_D400.l
    bne.opt  SuperGondolaMapImpactDropper_SkipSpawn
    move.w  #ObjectSelector_SuperGondolaFallingMapPiece, recType(a0)
    move.w  recScreenX(a5), recScreenX(a0)
    move.w  recScreenY(a5), recScreenY(a0)
    move.b  #0xcb, d0
    jmp  SoundCommandQueue_Enqueue.l
SuperGondolaMapImpactDropper_SkipSpawn:
    rts

/*
 * Indexed by $48(a5), the timer, masked to $1C and halved.
 */
SuperGondolaMapImpactDropper_AnimationFrames:
    .2byte  0x037B,0x0384,0x038D,0x038D,0x038D,0x0384,0x037B,0x0372

/*
 * @input A5.l blocking member, including before its constructor
 * @trash A0 A1 D0
 * @preserve D1 D2 D3 D4 D5 D6 D7 A2 A3 A4 A5 A6
 * @output Z=1 alive (D0 retained); Z=0 converted (D0=1)
 * @effect negative vitality becomes a nine-child radial emitter, clearing phase,
 * render, vitality and membership; sound BE and packed-BCD score $0710
 * @note memory BTST #7 reads the WORD sign bit, not a separate hit flag
 * @evidence Confirmed
 */
SuperGondolaRingMember_ConvertIfDefeated:
    btst  #0x7, recVitality(a5)
    beq.opt  SuperGondolaRingMember_ContinueAlive
    move.b  #0xbe, d0
    jsr  SoundCommandQueue_Enqueue.l
    move.w  #ObjectSelector_PairedRadialEmitter, recType(a5)
    move.w  #0x60, PairedRadialEmitter_AnglePhase(a5)
    move.w  #0x8, PairedRadialEmitter_LastChildIndex(a5)
    move.w  #0x10, PairedRadialEmitter_AngleStep(a5)
    clr.w  recState(a5)
    clr.w  recRenderState(a5)
    clr.w  recVitality(a5)
    clr.b  recCollisionMembership(a5)
    move.l  #0x710, d0 /* 710 pts (BCD) */
    jsr  AwardScore.l
    moveq  #1, d0
SuperGondolaRingMember_ContinueAlive:
    rts
SuperGondolaRingMember_ReportCollisionToBanner:
    btst  #CollisionStatus_Damage2SubjectBit, recCollisionStatus(a5)
    beq.opt  SuperGondolaRingMember_NoBannerCollision
    move.w  #BannerMode_BossBarWaitForTarget, BannerMode.w
    move.w  a5, BannerBossRecord.w
SuperGondolaRingMember_NoBannerCollision:
    rts
SuperGondolaRingMember_SetCommonFields:
    addq.w  #DicePalace_PhaseStep, superGondolaRingMemberState(a5)
    move.w  #SingleSprite_Size32x32, recSingleSpriteSizeAndLink(a5)
    move.w  #SingleSprite_Center32x32, recSingleSpriteOffsets(a5)
    move.w  #0x17c, recVitality(a5)
    move.l  #RecBounds(-12, 12, -12, 12), recPrimaryBoundsLocalTop(a5)
    move.w  #0xb8, recScreenY(a5)
    move.b  #0xa0, recRenderPriorityBucket(a5)
    rts
/*
 * @input A5.l member; RunningRank even offset 0..E
 * @trash A0 D0 D1
 * @preserve D2 D3 D4 D5 D6 D7 A1 A2 A3 A4 A5 A6
 * @effect advances RNG once; timer = rank-table seed + (high WORD & 31)
 * @note decrement-then-BPL consumes seed+1 eligible updates; CCR is not a result
 * @evidence Confirmed
 */
SuperGondolaRingMember_RollAttackTimerByRunningRank:
    jsr  Random_Next.l
    move.w  RandomState.w, d1
    andi.w  #0x1f, d1
SuperGondolaRingMember_LoadRankTimerWithOffset:
    movea.l  #SuperGondolaRingMember_AttackTimerByRunningRank, a0
    move.w  RunningRank.w, d0
    move.w  (a0, d0.w), superGondolaRingMemberTimer(a5)
    add.w  d1, superGondolaRingMemberTimer(a5)
    rts

/*
 * Indexed by RunningRank, the dynamic running-rank offset.
 */
SuperGondolaRingMember_AttackTimerByRunningRank:
    .2byte  0x0060,0x0058,0x0050,0x0048,0x0040,0x003C,0x003A,0x0038

/*
 * @input A5.l member; ring position [0,300), constructed offset C0..360
 * @trash D0
 * @preserve D1 D2 D3 D4 D5 D6 D7 A0 A1 A2 A3 A4 A5 A6
 * @output D0=0/Z=1 in attack band [AC,194); D0=1/Z=0 otherwise
 * @effect subtracts $300 at most once; visible [70,1D0) writes integer X,
 * render $8000 and membership $20, including edges; hidden clears both and
 * retains X. This is attack eligibility, not a collision-enable predicate.
 * @evidence Confirmed
 */
SuperGondolaRingMember_ClipToScrolledWindow:
    move.w  SuperGondolaRingScrollPosition.w, d0
    add.w  superGondolaRingMemberPhaseOffset(a5), d0
    cmpi.w  #SuperGondola_RingPeriod, d0
    bmi.opt  SuperGondolaRingMember_ClipWindow_NormalizedPhase
    subi.w  #SuperGondola_RingPeriod, d0
SuperGondolaRingMember_ClipWindow_NormalizedPhase:
    cmpi.w  #SuperGondola_VisibleRight, d0
    bpl.opt  SuperGondolaRingMember_ClipWindow_HideOutsideScrollBand
    cmpi.w  #SuperGondola_VisibleLeft, d0
    bmi.opt  SuperGondolaRingMember_ClipWindow_HideOutsideScrollBand
    cmpi.w  #SuperGondola_AttackRight, d0
    bpl.opt  SuperGondolaRingMember_ShowOutsideAttackBand
    cmpi.w  #SuperGondola_AttackLeft, d0
    bmi.opt  SuperGondolaRingMember_ShowOutsideAttackBand
    move.w  d0, recScreenX(a5)
    move.w  #RecControl_RenderEnabled, recRenderState(a5)
    move.b  #(1<<CollisionList2Bit), recCollisionMembership(a5)
    moveq  #0, d0
    rts
SuperGondolaRingMember_ClipWindow_HideOutsideScrollBand:
    move.w  #RecControl_Hidden, recRenderState(a5)
    move.b  #CollisionMembership_None, recCollisionMembership(a5)
    moveq  #1, d0
    rts
SuperGondolaRingMember_ShowOutsideAttackBand:
    move.w  d0, recScreenX(a5)
    move.w  #RecControl_RenderEnabled, recRenderState(a5)
    move.b  #(1<<CollisionList2Bit), recCollisionMembership(a5)
    moveq  #1, d0
    rts
/*
 * @input A5.l Super Gondola falling map-piece record
 * @trash A0 D0 D1 D2 D6 D7
 * @preserve D3 D4 D5 A1 A2 A3 A4 A5 A6
 * @note CCR is not a public result; phase/rank/pointer domains are caller-owned.
 * @effect applies gravity, map impact, damage conversion, and tile-map updates
 * @evidence Confirmed
 */
SuperGondolaFallingMapPiece_Update:
    move.w  superGondolaFallingMapPieceState(a5), d0
    bne.opt  SuperGondolaFallingMapPiece_UpdateActive
    addq.w  #DicePalace_PhaseStep, superGondolaFallingMapPieceState(a5)
    move.w  #0x8, recVitality(a5)
    move.w  #RecControl_RenderEnabled+RecControl_ApplyMotionY, recRenderState(a5)
    move.w  #0x5BC|VDP_TilePalette3, recTileAttributes(a5)
    move.w  #SingleSprite_Size16x16, recSingleSpriteSizeAndLink(a5)
    move.w  #SingleSprite_Center16x16, recSingleSpriteOffsets(a5)
    move.b  #(1<<CollisionList2Bit), recCollisionMembership(a5)
    move.l  #RecBounds(-8, 8, -8, 8), recPrimaryBoundsLocalTop(a5)
    rts
SuperGondolaFallingMapPiece_UpdateActive:
    tst.w  recVitality(a5)
    bmi.opt  SuperGondolaFallingMapPiece_ConvertToDeathEffect
    addi.l  #0x2000, recMotionY(a5)
    cmpi.w  #0x158, recScreenY(a5)
    bpl.opt  SuperGondolaFallingMapPiece_HideBelowScreen
    cmpi.w  #0x140, recScreenY(a5)
    bmi.opt  SuperGondolaFallingMapPiece_ContinueFalling
    move.w  recScreenX(a5), d0
    move.w  recScreenY(a5), d1
    jsr  MapCollision_QueryPoint.l
    bne.opt  SuperGondolaFallingMapPiece_ResolveMapImpact
SuperGondolaFallingMapPiece_ContinueFalling:
    rts
SuperGondolaFallingMapPiece_HideBelowScreen:
    move.w  #RecControl_Retire, recRenderState(a5)
    rts
SuperGondolaFallingMapPiece_ConvertToDeathEffect:
    move.w  #ObjectSelector_ScriptedAppearance, recType(a5)
    move.l  #AppearanceScript_SparkPal0Fade, AppearanceRecord_ScriptCursor(a5)
    move.w  #0x0, AppearanceRecord_LifecyclePhase(a5)
    move.l  #-0x18000, recMotionY(a5)
    rts
/*
 * Probe neighbouring collision blocks and repair gaps before the center.
 * Each WithShadow write is visible to later queries in this same update.
 */
SuperGondolaFallingMapPiece_ResolveMapImpact:
    move.w  #ObjectSelector_SevenChildBurstSetup, recType(a5)
    move.w  #RecControl_Hidden, recRenderState(a5)
    move.b  #CollisionMembership_None, recCollisionMembership(a5)
    move.w  SuperGondolaPlaneASeamPhase.w, d0
    andi.w  #0x1e0, d0
    move.w  #0x200, d1
    sub.w  d0, d1
    asr.w  #0x2, d1
    move.w  recScreenX(a5), d0
    subi.w  #0x80, d0
    andi.w  #0x1e0, d0
    asr.w  #0x2, d0
    add.w  d0, d1
    addi.w  #0xcc00, d1
    move.w  d1, d6
    moveq  #0, d7
    move.w  recScreenX(a5), d0
    subi.w  #0x20, d0
    move.w  recScreenY(a5), d1
    jsr  MapCollision_QueryPoint.l
    bne.opt  SuperGondolaFallingMapPiece_CheckRightImpactEdge
    bset  #0x1, d7
    move.w  recScreenX(a5), d0
    subi.w  #0x40, d0
    move.w  recScreenY(a5), d1
    jsr  MapCollision_QueryPoint.l
    move.w  d6, d1
    subi.w  #0x8, d1
    andi.w  #0xcc78, d1
    move.w  d2, d2
    beq.opt  SuperGondolaFallingMapPiece_QueueLeftDefaultTile
    move.l  #SuperGondola_ImpactRightClearBlock, d0
    jsr  VdpDmaQueue_Append4x4BlockWithShadow.l
    bra.opt  SuperGondolaFallingMapPiece_CheckRightImpactEdge
SuperGondolaFallingMapPiece_QueueLeftDefaultTile:
    move.l  #SuperGondola_ImpactBothClearBlock, d0
    jsr  VdpDmaQueue_Append4x4BlockWithShadow.l
SuperGondolaFallingMapPiece_CheckRightImpactEdge:
    move.w  recScreenX(a5), d0
    addi.w  #0x20, d0
    move.w  recScreenY(a5), d1
    jsr  MapCollision_QueryPoint.l
    bne.opt  SuperGondolaFallingMapPiece_SelectImpactTile
    bset  #0x0, d7
    move.w  recScreenX(a5), d0
    addi.w  #0x40, d0
    move.w  recScreenY(a5), d1
    jsr  MapCollision_QueryPoint.l
    move.w  d6, d1
    addi.w  #0x8, d1
    andi.w  #0xcc78, d1
    move.w  d2, d2
    beq.opt  SuperGondolaFallingMapPiece_QueueRightDefaultTile
    move.l  #SuperGondola_ImpactLeftClearBlock, d0
    jsr  VdpDmaQueue_Append4x4BlockWithShadow.l
    bra.opt  SuperGondolaFallingMapPiece_SelectImpactTile
SuperGondolaFallingMapPiece_QueueRightDefaultTile:
    move.l  #SuperGondola_ImpactBothClearBlock, d0
    jsr  VdpDmaQueue_Append4x4BlockWithShadow.l
SuperGondolaFallingMapPiece_SelectImpactTile:
    move.w  d6, d1
    andi.w  #0xcc78, d1
    cmpi.w  #0x3, d7
    beq.opt  SuperGondolaFallingMapPiece_QueueImpactTile_BothClear
    cmpi.w  #0x2, d7
    beq.opt  SuperGondolaFallingMapPiece_QueueImpactTile_LeftClear
    cmpi.w  #0x1, d7
    beq.opt  SuperGondolaFallingMapPiece_QueueImpactTile_RightClear
    move.l  #SuperGondola_ImpactMapBlock, d0
    jsr  VdpDmaQueue_Append4x4BlockWithShadow.l
    rts
SuperGondolaFallingMapPiece_QueueImpactTile_RightClear:
    move.l  #SuperGondola_ImpactRightClearBlock, d0
    jsr  VdpDmaQueue_Append4x4BlockWithShadow.l
    rts
SuperGondolaFallingMapPiece_QueueImpactTile_LeftClear:
    move.l  #SuperGondola_ImpactLeftClearBlock, d0
    jsr  VdpDmaQueue_Append4x4BlockWithShadow.l
    rts
SuperGondolaFallingMapPiece_QueueImpactTile_BothClear:
    move.l  #SuperGondola_ImpactBothClearBlock, d0
    jsr  VdpDmaQueue_Append4x4BlockWithShadow.l
    rts
/*
 * @input A5.l Super Gondola spawned-hazard record
 * @trash A0 D0 D1 D2
 * @preserve D3 D4 D5 D6 D7 A1 A2 A3 A4 A5 A6
 * @note CCR is not a public result; phase/rank/pointer domains are caller-owned.
 * @effect initializes the hazard, falls it to impact, and retires its render state
 * @evidence Confirmed
 */
SuperGondolaSpawnedHazard_Update:
    movea.w  superGondolaSpawnedHazardState(a5), a0
    movea.l  SuperGondolaSpawnedHazard_LifecyclePhaseTable(pc, a0.w), a0
    jmp  (a0)

SuperGondolaSpawnedHazard_LifecyclePhaseTable:
    .4byte  SuperGondolaSpawnedHazard_Initialize /* phase $00 */
    .4byte  SuperGondolaSpawnedHazard_FallAndImpact /* phase $04 */

SuperGondolaSpawnedHazard_Initialize:
    addq.w  #DicePalace_PhaseStep, superGondolaSpawnedHazardState(a5)
    move.w  #RecControl_RenderEnabled+RecControl_ApplyMotionY, recRenderState(a5)
    move.w  #0x572|VDP_TilePalette3, recTileAttributes(a5)
    move.w  #SingleSprite_Size24x24, recSingleSpriteSizeAndLink(a5)
    move.w  #SingleSprite_Center24x24, recSingleSpriteOffsets(a5)
    move.b  #(1<<CollisionList3Bit), recCollisionMembership(a5)
    move.l  #RecBounds(-4, 4, -4, 4), recSecondaryBoundsLocalTop(a5)
    move.w  #0x2, recDamage(a5)
    move.b  #0xbc, recRenderPriorityBucket(a5)
    move.w  #0x40, SuperGondolaSpawnedHazard_ImpactTimer(a5)
    rts
SuperGondolaSpawnedHazard_FallAndImpact:
    cmpi.w  #0xe8, recScreenY(a5)
    bpl.opt  SuperGondolaSpawnedHazard_FallAfterThreshold
    cmpi.w  #0xe7, recScreenY(a5)
    bne.opt  SuperGondolaSpawnedHazard_FollowSourceX
    move.b  #0xc3, d0
    jsr  SoundCommandQueue_Enqueue.l
SuperGondolaSpawnedHazard_FollowSourceX:
    movea.w  #SuperGondolaHazardSourceRingMemberRecord, a0
    move.w  recScreenX(a0), recScreenX(a5)
    btst  #SceneFrame_ParityBit, SceneFrameCounter_LowByte.w
    bne.opt  SuperGondolaSpawnedHazard_SelectAnimationFrame
    addq.w  #0x1, recScreenY(a5)
    bra.opt  SuperGondolaSpawnedHazard_SelectAnimationFrame
/*
 * Impact timer counts contacts, not elapsed frames; misses retain its seed.
 * Motion updates later in the shared scheduler, without a landing clamp.
 */
SuperGondolaSpawnedHazard_FallAfterThreshold:
    bsr.opt  SuperGondolaSpawnedHazard_SpawnRisingEffectEveryEightFrames
    addi.l  #0x2800, recMotionY(a5)
    cmpi.w  #0x158, recScreenY(a5)
    bpl.opt  SuperGondolaSpawnedHazard_HideAfterImpact
    move.w  recScreenX(a5), d0
    move.w  recScreenY(a5), d1
    addi.w  #0xc, d1
    jsr  MapCollision_QueryPoint.l
    beq.opt  SuperGondolaSpawnedHazard_SelectAnimationFrame
    subq.w  #0x1, SuperGondolaSpawnedHazard_ImpactTimer(a5)
    bmi.opt  SuperGondolaSpawnedHazard_HideAfterImpact
    move.l  #0x0, recMotionY(a5)
SuperGondolaSpawnedHazard_SelectAnimationFrame:
    btst  #SceneFrame_2FrameToggleBit, SceneFrameCounter_LowByte.w
    bne.opt  SuperGondolaSpawnedHazard_UseAlternateFrame
    move.w  #0x572|VDP_TilePalette3, recTileAttributes(a5)
    rts
SuperGondolaSpawnedHazard_UseAlternateFrame:
    move.w  #0x57B|VDP_TilePalette3, recTileAttributes(a5)
    rts
SuperGondolaSpawnedHazard_HideAfterImpact:
    move.w  #RecControl_Retire, recRenderState(a5)
    rts
/*
 * Every eight frames, spawn a rising LifetimeScriptAppearance record from the controller.
 */
SuperGondolaSpawnedHazard_SpawnRisingEffectEveryEightFrames:
    move.w  SceneFrameCounter.w, d0
    andi.w  #0x7, d0
    bne.opt  SuperGondolaSpawnedHazard_SkipRisingEffectSpawn
    jsr  FindFreeRecord_D400.l
    bne.opt  SuperGondolaSpawnedHazard_SkipRisingEffectSpawn
    move.w  #ObjectSelector_LifetimeScriptAppearance, recType(a0)
    move.l  #AppearanceScript_SuperGondolaRisingEffectLoop, AppearanceRecord_ScriptCursor(a0)
    move.w  recScreenX(a5), recScreenX(a0)
    move.w  recScreenY(a5), recScreenY(a0)
    move.l  #-0x18000, recMotionY(a0)
    move.w  #RecControl_RenderEnabled+RecControl_ApplyMotionY, recRenderState(a0)
    move.w  #0x20, AppearanceRecord_LifetimeTimer(a0)
SuperGondolaSpawnedHazard_SkipRisingEffectSpawn:
    rts
SuperGondolaShooterFollower_SpawnAngledBody:
    jsr  FindFreeRecord_D400.l
    bne.opt  SuperGondolaShooterFollower_SpawnAngledBody_NoFreeRecord
    move.w  #ObjectSelector_InactiveRecord, recType(a0)
    move.w  #RecControl_RenderEnabled+RecControl_ApplyMotionX+RecControl_ApplyMotionY+RecControl_CullOutsideExtendedBounds, recRenderState(a0)
    move.w  #0x4B9|VDP_TilePalette3, recTileAttributes(a0)
    move.w  #SingleSprite_Size24x24, recSingleSpriteSizeAndLink(a0)
    move.w  #SingleSprite_Center24x24, recSingleSpriteOffsets(a0)
    move.l  #RecBounds(-4, 4, -4, 4), recSecondaryBoundsLocalTop(a0)
    move.b  #(1<<CollisionList3Bit), recCollisionMembership(a0)
    move.w  #0x4, recDamage(a0)
    movea.l  #SuperGondolaShooterFollower_BodyAngles, a4
    move.w  superGondolaShooterFacingOffset(a5), d0
    move.w  (a4, d0.w), d0
    movea.l  #SineTable, a1
    movea.l  #CosineTable, a2
    move.w  (a1, d0.w), d1
    move.w  (a2, d0.w), d2
    ext.l  d1
    ext.l  d2
    asl.l  #0x6, d1
    asl.l  #0x6, d2
    move.l  d1, recMotionY(a0)
    move.l  d2, recMotionX(a0)
    add.l  recScreenY(a5), d1
    add.l  recScreenX(a5), d2
    move.l  d1, recScreenY(a0)
    move.l  d2, recScreenX(a0)
SuperGondolaShooterFollower_SpawnAngledBody_NoFreeRecord:
    rts

/*
 * Facing offset 0/2/4 selects sine WORD indices: down 90 degrees,
 * down-right 45 degrees, down-left 135 degrees; Q14 << 6 gives 16.16 motion.
 */
SuperGondolaShooterFollower_BodyAngles:
    .2byte  0x0080,0x0040,0x00C0
