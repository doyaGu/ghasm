/* MODULE OWNERSHIP */
/* @module dice_palace_collect_items_and_timed_demolition $043CDE $0446F6 */
/* @region m68k_code collect_items_update $043CDE $043D56 */
/* @region pointer_table collect_items_phase_table $043D56 $043D5E */
/* @region m68k_code collect_items_initialize_roster_and_h_int $043D5E $043E02 */
/* @region structured_data collect_items_roster_types $043E02 $043E1A */
/* @region m68k_code collect_items_h_int_builder $043E1A $043EEE */
/* @region m68k_code timed_robot_demolition_update $043EEE $043F38 */
/* @region pointer_table timed_robot_demolition_phase_table $043F38 $043F64 */
/* @region m68k_code timed_robot_demolition_initialize $043F64 $043FA8 */
/* @region m68k_code timed_robot_demolition_wait_first_damage_phase $043FA8 $043FC0 */
/* @region m68k_code timed_robot_demolition_remove_first_sections $043FC0 $044028 */
/* @region m68k_code timed_robot_demolition_wait_second_damage_phase $044028 $044040 */
/* @region m68k_code timed_robot_demolition_remove_second_sections $044040 $0440DA */
/* @region m68k_code timed_robot_demolition_wait_third_damage_phase $0440DA $0440F2 */
/* @region m68k_code timed_robot_demolition_remove_third_section $0440F2 $04411A */
/* @region m68k_code timed_robot_demolition_wait_for_destruction $04411A $04415C */
/* @region m68k_code timed_robot_demolition_remove_final_sections $04415C $0441F8 */
/* @region m68k_code timed_robot_demolition_wait_for_timer_bonus $0441F8 $04420C */
/* @region m68k_code timed_robot_demolition_wait_after_timeout $04420C $04421C */
/* @region m68k_code timed_robot_demolition_check_encounter_abort $04421C $044316 */
/* @region m68k_code timed_robot_demolition_spawn_explosion_emitter $044316 $04435A */
/* @region structured_data timed_robot_demolition_explosion_cycle_byte_indices $04435A $044360 */
/* @region structured_data timed_robot_demolition_explosion_x $044360 $044366 */
/* @region structured_data timed_robot_demolition_explosion_y $044366 $04436C */
/* @region m68k_code timed_robot_demolition_begin_exit_sequence $04436C $044396 */
/* @region m68k_code timed_robot_demolition_spawn_damage_fragment $044396 $044436 */
/* @region m68k_code timed_robot_demolition_spawn_exit_particle $044436 $044498 */
/* @region m68k_code timed_robot_demolition_clear_collision_attribute_buffer $044498 $0444AC */
/* @region m68k_code timed_robot_demolition_initialize_passive_body_records $0444AC $0444F0 */
/* @region m68k_code timed_robot_demolition_initialize_robot_sections $0444F0 $04452C */
/* @region m68k_code timed_robot_demolition_initialize_reward_container $04452C $044578 */
/* @region m68k_code timed_robot_demolition_initialize_countdown_timer $044578 $0445A6 */
/* @region m68k_code timed_robot_demolition_spawn_damage_flash_tile_particle $0445A6 $0445E2 */
/* @region m68k_code demolition_robot_section_update $0445E2 $0446BE */
/* @region m68k_code demolition_robot_section_queue_blank_4x4 $0446BE $0446CC */
/* @region m68k_code demolition_reward_container_update $0446CC $0446F6 */
/* @external FindFreeRecord_C800 $01ABAC */
/* @external FindFreeRecord_D400 $055FC0 */
/* @external BannerText_TimeOut $03A42D */
/* @external BannerText_TimerBonus $03A438 */
/* @external TimedRobotDemolition_DamageFlashParticleFrame $0E0BAC */
/* @external RetireNonmatchingRecordsInAllPools $02A0E0 */
/* @external SoundCommandQueue_Enqueue $003196 */
/* @external SpawnRisingDropDefaultVariant $05861A */
/* @external DicePalaceEncounter_ReturnToBoard $041E10 */
/* @external VdpDmaQueue_Append4x4BlockWithShadow $001AB8 */
/* @external SineTable $02977C */
/* @external CosineTable $0297FC */
/* @external AppearanceScript_SmokePuffPal3Short $0564FC */
/* END MODULE OWNERSHIP */
/*
 * Happy Item Room pickup rosters and Plane-B H-int waves; timed map-backed
 * robot demolition with section/reward children and success/timeout returns.
 * Board encounter $0C/$12 construction and four registry entries bound this
 * owner. Roster selectors share the pickup lifecycle; demolition shares the
 * countdown, shadow-map DMA and effect engines. Visible machine-part identities
 * and the Collect Items overlay's runtime consumers remain Structural.
 */

    .section .rom.dice_palace_collect_items_and_timed_demolition,"ax",@progbits
    .global DicePalaceCollectItems_Update
    .global DicePalaceTimedRobotDemolition_Update
    .global DicePalaceDemolitionRobotSection_Update
    .global DicePalaceDemolitionRewardContainer_Update

    .extern FindFreeRecord_C800
    .extern FindFreeRecord_D400
    .extern TimedRobotDemolition_DamageFlashParticleFrame
    .extern RetireNonmatchingRecordsInAllPools
    .extern SoundCommandQueue_Enqueue
    .extern SpawnRisingDropDefaultVariant
    .extern DicePalaceEncounter_ReturnToBoard
    .extern VdpDmaQueue_Append4x4BlockWithShadow
    .extern SineTable
    .extern CosineTable
    .extern AppearanceScript_SmokePuffPal3Short
    .extern BannerText_TimeOut
    .extern BannerText_TimerBonus

    .include "../../gnu/game_ram.inc"
    .include "../../gnu/stages/dice_palace.inc"
    .include "../../gnu/objects/record_fields.inc"
    .include "../../gnu/objects/render_fields.inc"
#include "../../gnu/objects/collision_fields.inc"
    .include "../../gnu/objects/selectors.inc"
    .include "../../gnu/game/player_fields.inc"
    .include "../../gnu/objects/appearance_record_fields.inc"
    .include "../../gnu/objects/countdown_fields.inc"
    .include "../../gnu/objects/effect_fields.inc"
    .include "../../gnu/banner_modes.inc"
    .include "../../gnu/hardware/vdp.inc"
    .include "../../gnu/trig_wave.inc"
    .include "../../gnu/sound/sound_control.inc"
    .include "../../gnu/game_vdp.inc"

/*
 * @input A5.l Collect Items root record, installed at C980 by board phase $44
 * Retained player/slot globals belong to the board. Nonzero masks preempt
 * invalid/disabled selections before dispatch and suppress commit; zero masks
 * continue. Normal goal return commits only a preterminal board slot.
 * @trash D0 D1 D2 D3 D4 D5 D6 D7 A0 A1 A2
 * @preserve A3 A4 A5 A6
 * @effect advances roster, H-Interrupt wave, goal, or board-return state
 * Partial constructors retain pickup phase, fractions and full motion. The
 * wave writes RAM only; the installed H-Interrupt consumes it through A6.
 * An empty player mask still reads the retained player pointer. Normal scene
 * coordinates avoid CMP.W sign overflow; BMI tests N, not signed N xor V.
 * SP balanced, CCR internal; no direct queue, port or sound write.
 * @evidence Confirmed
 */
DicePalaceCollectItems_Update:
    tst.b  ActivePlayerMask.w
    beq.opt  CollectItems_ContinueActiveEncounter
    cmpi.w  #DicePalacePlayer1Record, DicePalaceActivePlayerRecord.w
    beq.opt  CollectItems_CheckPlayer1ActiveMask
    cmpi.w  #DicePalacePlayer2Record, DicePalaceActivePlayerRecord.w
    bne.opt  CollectItems_ReturnToBoardForInactivePlayer
    btst  #ActivePlayer2Bit, ActivePlayerMask.w
    bne.opt  CollectItems_ContinueActiveEncounter
    bra.opt  CollectItems_ReturnToBoardForInactivePlayer
CollectItems_CheckPlayer1ActiveMask:
    btst  #ActivePlayer1Bit, ActivePlayerMask.w
    bne.opt  CollectItems_ContinueActiveEncounter
CollectItems_ReturnToBoardForInactivePlayer:
    move.w  #0x1, DicePalaceSuppressBoardStamp.w
    jmp  DicePalaceEncounter_ReturnToBoard.l
CollectItems_ContinueActiveEncounter:
    movea.w  DicePalaceActivePlayerRecord.w, a0
    cmpi.w  #CollectItemsGoal_MinimumX, recScreenX(a0)
    bmi.opt  CollectItems_DispatchPhase
    cmpi.w  #CollectItemsGoal_MinimumY, recScreenY(a0)
    bmi.opt  CollectItems_DispatchPhase
    jsr  DicePalaceEncounter_ReturnToBoard.l
    move.w  #HIntMode_Disabled, HIntModeTableOffset.w
    move.w  #HIntSetup_InstallPhase, HIntSetupPhase.w
    bra.w  CollectItems_RetirePickupRoster
CollectItems_DispatchPhase:
    movea.w  collectItemsState(a5), a0
    movea.l  CollectItems_PhaseTable(pc, a0.w), a0
    jmp  (a0)

CollectItems_PhaseTable:
    .4byte  CollectItems_InitializeRosterAndHInt /* phase $00 */
    .4byte  CollectItems_UpdateHIntWave /* phase $04 */

CollectItems_InitializeRosterAndHInt:
    addq.w  #CollectItemsPhase_RebuildWave, collectItemsState(a5)
    move.w  #HIntMode_VScrollPlaneB, HIntModeTableOffset.w
    move.w  #HIntSetup_InstallPhase, HIntSetupPhase.w
    cmpi.w  #DicePalacePlayer1Record, DicePalaceActivePlayerRecord.w
    bne.opt  CollectItems_LoadPlayer2BoardSlot
    move.w  DicePalacePlayer1BoardSlot.w, d0
    bra.opt  CollectItems_SelectRosterVariant
CollectItems_LoadPlayer2BoardSlot:
    move.w  DicePalacePlayer2BoardSlot.w, d0
CollectItems_SelectRosterVariant:
    move.w  #CollectItemsVariant_Sine, collectItemsVariantOffset(a5)
    cmpi.w  #CollectItemsBoardSlot_Sine, d0
    beq.opt  CollectItems_BuildRosterAndHInt
    addq.w  #0x2, collectItemsVariantOffset(a5)
    cmpi.w  #CollectItemsBoardSlot_Alternating, d0
    beq.opt  CollectItems_BuildRosterAndHInt
    addq.w  #0x2, collectItemsVariantOffset(a5)
CollectItems_BuildRosterAndHInt:
    bsr.opt  CollectItems_SpawnPickupRoster
    bsr.w  CollectItems_BuildHIntVScrollWave
    rts
CollectItems_UpdateHIntWave:
    bsr.w  CollectItems_BuildHIntVScrollWave
    rts
/*
 * Allocate a left-to-right roster, stopping at the first exhausted C800 scan.
 * There is no retry in phase $04. Only selector/control/integer XY/option and
 * the health amount are assigned; phase, motion, fractions and payload survive.
 * @input A5.l initialized root with variant offset 0/2/4
 * @trash D1 D2 D7 A0 A1 A2
 * @preserve D0 D3 D4 D5 D6 A3 A4 A5 A6
 * @effect partially constructs up to four C800-pool pickup records
 * SP balanced, CCR internal. Allocator does not clear or reserve a record.
 */
CollectItems_SpawnPickupRoster:
    move.w  #CollectItemsRoster_Count-1, d7
    movea.l  #CollectItems_PickupSelectorRoster_BoardSlot04, a2
    move.w  collectItemsVariantOffset(a5), d1
    asl.w  #0x2, d1
    move.w  #CollectItemsRoster_FirstX, d2
CollectItems_SpawnPickupRecord:
    jsr  FindFreeRecord_C800.l
    bne.opt  CollectItems_SpawnPickupRosterDone
    move.w  (a2, d1.w), recType(a0)
    cmpi.w  #ObjectSelector_RecordHealthPickup, recType(a0)
    bne.opt  CollectItems_InitializePickupRecord
    move.w  #CollectItemsHealth_RecoveryAmount, PlayerHealthPickup_RecoveryAmount(a0)
CollectItems_InitializePickupRecord:
    move.w  #(RecControl_RenderEnabled|RecControl_ApplyMotionX|RecControl_ApplyMotionY), recRenderState(a0)
    move.w  d2, recScreenX(a0)
    move.w  #CollectItemsRoster_Y, recScreenY(a0)
    clr.w  recObjectParameter(a0)
    addq.w  #0x2, d1
    addi.w  #CollectItemsRoster_XStride, d2
    dbra  d7, CollectItems_SpawnPickupRecord
CollectItems_SpawnPickupRosterDone:
    rts

CollectItems_PickupSelectorRoster_BoardSlot04:
    .2byte  ObjectSelector_ForcePickup,ObjectSelector_LightningPickup,ObjectSelector_ChaserPickup,ObjectSelector_RecordHealthPickup
CollectItems_PickupSelectorRoster_BoardSlot14:
    .2byte  ObjectSelector_FlamePickup,ObjectSelector_ForcePickup,ObjectSelector_LightningPickup,ObjectSelector_RecordHealthPickup
CollectItems_PickupSelectorRoster_Default:
    .2byte  ObjectSelector_ChaserPickup,ObjectSelector_FlamePickup,ObjectSelector_RecordHealthPickup,ObjectSelector_RecordHealthPickup

/*
 * Retire currently nonempty C800 slots, not a saved list of generated children.
 * @trash D7 A0
 * @preserve D0 D1 D2 D3 D4 D5 D6 A1 A2 A3 A4 A5 A6
 * @effect assigns terminal control $1000 without clearing any other fields
 * SP balanced; X preserved, NZVC internal. No queue or port write.
 */
CollectItems_RetirePickupRoster:
    movea.w  #CollectItemsFormationPool, a0
    move.w  #CollectItemsRoster_Count-1, d7
CollectItems_RetirePickupRecord:
    cmpi.w  #ObjectSelector_EmptyRecord, recType(a0)
    beq.opt  CollectItems_RetirePickupRosterNextRecord
    move.w  #RecControl_Retire, recRenderState(a0)
CollectItems_RetirePickupRosterNextRecord:
    lea.l  ObjectRecordSize(a0), a0
    dbra  d7, CollectItems_RetirePickupRecord
    rts
/*
 * Build the H-int deformation table at CollectItemsHIntVScrollStreamTail
 * ($FFFF965E). The root's +$4C variant offset selects a trig
 * wave, alternating signed frame offsets, or a two-pass sine integrator.
 * Mode 0 emits 153 words, all other modes 154; 0/2/4 is the constructor domain.
 * First 47 stream words are not generated here. The longest output ends at
 * $FFFF9791, before the adjacent $9800 scratch. A6 remains the live H-int cursor.
 * @input A5.l root with variant offset; SceneFrameCounter supplies WORD phase
 * @trash D0 D1 D2 D3 D4 D5 D6 D7 A0 A1
 * @preserve A2 A3 A4 A5 A6
 * @effect writes only the Plane-B VScroll stream tail
 * SP balanced, CCR internal; no direct VDP submission.
 */
CollectItems_BuildHIntVScrollWave:
    movea.w  #CollectItemsHIntVScrollStreamTail, a0
    movea.l  #SineTable, a1
    move.w  #TrigWave_OffsetMask, d6
    move.w  #CollectItemsWave_SineWordCount-1, d7
    move.w  collectItemsVariantOffset(a5), d0
    beq.opt  CollectItems_BuildSineWave
    cmpi.w  #CollectItemsVariant_Alternating, d0
    beq.opt  CollectItems_BuildAlternatingWave
    bra.opt  CollectItems_BuildIntegratedWave
CollectItems_BuildSineWave:
    move.w  SceneFrameCounter.w, d0
    asl.w  #0x4, d0
    and.w  d6, d0
    move.w  SceneFrameCounter.w, d4
    moveq  #5, d5
CollectItems_BuildSineWaveNextSample:
    move.w  (a1, d0.w), d1
    ext.l  d1
    asl.l  d5, d1
    swap  d1
    add.w  d4, d1
    move.w  d1, (a0)+
    addq.w  #0x2, d0
    and.w  d6, d0
    dbra  d7, CollectItems_BuildSineWaveNextSample
    rts
CollectItems_BuildAlternatingWave:
    move.w  SceneFrameCounter.w, d0
    move.w  d0, d1
    eori.w  #0xffff, d1
    addq.w  #0x1, d1
    asr.w  #0x1, d7
CollectItems_BuildAlternatingWaveNextPair:
    move.w  d0, (a0)+
    move.w  d1, (a0)+
    dbra  d7, CollectItems_BuildAlternatingWaveNextPair
    rts
/* WORD offsets are XOR with $00FF in the first pass, plain 2*frame in the
 * second. The LONG position/derivative carry across the seam. Samples are
 * 0..76 then 77..1; neither the output nor the accumulators are mirrored. */
CollectItems_BuildIntegratedWave:
    moveq  #0, d1
    moveq  #0, d3
    moveq  #0, d5
    move.w  #CollectItemsWave_HalfWordCount-1, d7
    move.w  SceneFrameCounter.w, d4
    asl.w  #0x1, d4
    eori.w  #0xff, d4
CollectItems_IntegrateForwardSamples:
    move.l  d1, d2
    swap  d2
    add.w  d4, d2
    move.w  d2, (a0)+
    add.l  d3, d1
    move.w  (a1, d5.w), d0
    ext.l  d0
    add.l  d0, d3
    addq.w  #0x2, d5
    dbra  d7, CollectItems_IntegrateForwardSamples
    move.w  #CollectItemsWave_HalfWordCount-1, d7
    move.w  SceneFrameCounter.w, d4
    asl.w  #0x1, d4
CollectItems_IntegrateReverseSamples:
    move.l  d1, d2
    swap  d2
    add.w  d4, d2
    move.w  d2, (a0)+
    add.l  d3, d1
    move.w  (a1, d5.w), d0
    ext.l  d0
    sub.l  d0, d3
    subq.w  #0x2, d5
    dbra  d7, CollectItems_IntegrateReverseSamples
    rts
/*
 * @input A5.l timed robot-demolition root at C980, from board phase $44
 * Retained player/slot globals belong to the board. Nonzero masks preempt
 * invalid/disabled selections before dispatch and suppress commit; zero masks
 * continue. Success and timeout both commit the preterminal board slot.
 * @trash D0 D1 D2 D7 A0 A1 A2 A3
 * @preserve D3 D4 D5 D6 A4 A5 A6
 * @effect advances damage thresholds, map removal, timeout, or success return
 * Fixed constructors are partial; entry phase/timers/motion must come from
 * scene preparation. Timeout precedes damage at phases $04..$1C; later success
 * phases never poll it. Map DMA uses unbounded queue/shadow RAM services.
 * SP balanced, CCR internal; sound writes use the shared command queue.
 * @evidence Confirmed
 */
DicePalaceTimedRobotDemolition_Update:
    tst.b  ActivePlayerMask.w
    beq.opt  TimedRobotDemolition_ContinueActiveEncounter
    cmpi.w  #DicePalacePlayer1Record, DicePalaceActivePlayerRecord.w
    beq.opt  TimedRobotDemolition_CheckPlayer1ActiveMask
    cmpi.w  #DicePalacePlayer2Record, DicePalaceActivePlayerRecord.w
    bne.opt  TimedRobotDemolition_ReturnToBoardForInactivePlayer
    btst  #ActivePlayer2Bit, ActivePlayerMask.w
    bne.opt  TimedRobotDemolition_ContinueActiveEncounter
    bra.opt  TimedRobotDemolition_ReturnToBoardForInactivePlayer
TimedRobotDemolition_CheckPlayer1ActiveMask:
    btst  #ActivePlayer1Bit, ActivePlayerMask.w
    bne.opt  TimedRobotDemolition_ContinueActiveEncounter
TimedRobotDemolition_ReturnToBoardForInactivePlayer:
    move.w  #0x1, DicePalaceSuppressBoardStamp.w
    jmp  DicePalaceEncounter_ReturnToBoard.l
TimedRobotDemolition_ContinueActiveEncounter:
    movea.w  demolitionState(a5), a0
    movea.l  TimedRobotDemolition_PhaseTable(pc, a0.w), a0
    jmp  (a0)

TimedRobotDemolition_PhaseTable:
    .4byte  TimedRobotDemolition_Initialize /* phase $00 */
    .4byte  TimedRobotDemolition_WaitForFirstDamagePhase /* phase $04 */
    .4byte  TimedRobotDemolition_RemoveFirstSections /* phase $08 */
    .4byte  TimedRobotDemolition_WaitForSecondDamagePhase /* phase $0C */
    .4byte  TimedRobotDemolition_RemoveSecondSections /* phase $10 */
    .4byte  TimedRobotDemolition_WaitForThirdDamagePhase /* phase $14 */
    .4byte  TimedRobotDemolition_RemoveThirdSection /* phase $18 */
    .4byte  TimedRobotDemolition_WaitForDestruction /* phase $1C */
    .4byte  TimedRobotDemolition_RemoveFinalSections /* phase $20 */
    .4byte  TimedRobotDemolition_WaitForTimerBonus /* phase $24 */
    .4byte  TimedRobotDemolition_WaitAfterTimeout /* phase $28 */

/*
 * Phase `$04/$0C/$14` arms the next radial-emitter phase when root vitality
 * falls below `$0258/$0190/$00C8`; `$1C` tests for negative vitality and starts
 * the timer-bonus exit. The removal phases advance only on odd scene frames,
 * so each map image replacement is queued as a shadow DMA before the next wait.
 */
TimedRobotDemolition_Initialize:
    addq.w  #DemolitionPhaseStep, demolitionState(a5)
    move.w  #BannerMode_BossBarBegin, BannerMode.w
    move.w  #FixedRecordC980, BannerBossRecord.w
    move.w  #DemolitionRootVitality, recVitality(a5)
    move.b  #(1<<CollisionList2Bit), recCollisionMembership(a5)
    move.l  #RecBounds(-32, 32, -48, 48), recPrimaryBoundsLocalTop(a5)
    move.w  #0x110, recScreenY(a5)
    move.w  #0x120, recScreenX(a5)
    bsr.w  TimedRobotDemolition_InitializePassiveBodyPair
    bsr.w  TimedRobotDemolition_InitializeTwoRobotSections
    bsr.w  TimedRobotDemolition_InitializeRewardContainer
    bsr.w  TimedRobotDemolition_InitializeCountdownTimer
    bra.w  TimedRobotDemolition_ClearCollisionAttributeBuffer
TimedRobotDemolition_WaitForFirstDamagePhase:
    bsr.w  TimedRobotDemolition_CheckEncounterAbort
    bne.w  TimedRobotDemolition_CheckEncounterAbortReturn
    cmpi.w  #DemolitionFirstDamageThreshold, recVitality(a5)
    bpl.w  TimedRobotDemolition_UpdateDamageEffects
    moveq  #0, d1
    bra.w  TimedRobotDemolition_SpawnExplosionEmitter
/*
 * Queue each damage group's named 4x4 source blocks on odd frames only.
 * A missing/defeated left support skips its replacement; the right support
 * instead queues a blank block. Advance before submission, without retry or
 * queue-capacity checks. Source blocks belong to the scene-loaded map image.
 */
TimedRobotDemolition_RemoveFirstSections:
    bsr.w  TimedRobotDemolition_CheckEncounterAbort
    bne.w  TimedRobotDemolition_CheckEncounterAbortReturn
    btst  #SceneFrame_ParityBit, SceneFrameCounter_LowByte.w
    beq.opt  TimedRobotDemolition_RemoveFirstSectionsDone
    addq.w  #DemolitionPhaseStep, demolitionState(a5)
    move.w  #GameVram_PlaneA+0x618, d1
    move.l  #DemolitionMap_FirstUpper, d0
    jsr  VdpDmaQueue_Append4x4BlockWithShadow.l
    move.w  #GameVram_PlaneA+0x818, d1
    move.l  #DemolitionMap_FirstMiddle, d0
    jsr  VdpDmaQueue_Append4x4BlockWithShadow.l
    move.w  #GameVram_PlaneA+0xA20, d1
    move.l  #DemolitionMap_FirstLower, d0
    jsr  VdpDmaQueue_Append4x4BlockWithShadow.l
    tst.w  DemolitionLeftSectionRecord
    beq.opt  TimedRobotDemolition_RemoveFirstSectionsDone
    move.w  DemolitionLeftSectionRecord+recVitality, d0
    bmi.opt  TimedRobotDemolition_RemoveFirstSectionsDone
    move.w  #GameVram_PlaneA+0xA18, d1
    move.l  #DemolitionMap_LeftSupport, d0
    jsr  VdpDmaQueue_Append4x4BlockWithShadow.l
TimedRobotDemolition_RemoveFirstSectionsDone:
    rts
TimedRobotDemolition_WaitForSecondDamagePhase:
    bsr.w  TimedRobotDemolition_CheckEncounterAbort
    bne.w  TimedRobotDemolition_CheckEncounterAbortReturn
    cmpi.w  #DemolitionSecondDamageThreshold, recVitality(a5)
    bpl.w  TimedRobotDemolition_UpdateDamageEffects
    moveq  #2, d1
    bra.w  TimedRobotDemolition_SpawnExplosionEmitter
TimedRobotDemolition_RemoveSecondSections:
    bsr.w  TimedRobotDemolition_CheckEncounterAbort
    bne.w  TimedRobotDemolition_CheckEncounterAbortReturn
    btst  #SceneFrame_ParityBit, SceneFrameCounter_LowByte.w
    beq.w  TimedRobotDemolition_RemoveSecondSectionsDone
    addq.w  #DemolitionPhaseStep, demolitionState(a5)
    move.w  #GameVram_PlaneA+0x630, d1
    move.l  #DemolitionMap_SecondUpper, d0
    jsr  VdpDmaQueue_Append4x4BlockWithShadow.l
    move.w  #GameVram_PlaneA+0x638, d1
    move.l  #DemolitionMap_Blank, d0
    jsr  VdpDmaQueue_Append4x4BlockWithShadow.l
    move.w  #GameVram_PlaneA+0x830, d1
    move.l  #DemolitionMap_SecondMiddle, d0
    jsr  VdpDmaQueue_Append4x4BlockWithShadow.l
    move.w  #GameVram_PlaneA+0x838, d1
    move.l  #DemolitionMap_Blank, d0
    jsr  VdpDmaQueue_Append4x4BlockWithShadow.l
    move.w  #GameVram_PlaneA+0xA30, d1
    move.l  #DemolitionMap_SecondLower, d0
    jsr  VdpDmaQueue_Append4x4BlockWithShadow.l
    tst.w  DemolitionRightSectionRecord
    beq.opt  TimedRobotDemolition_QueueBlankRightSection
    move.w  DemolitionRightSectionRecord+recVitality, d0
    bmi.opt  TimedRobotDemolition_QueueBlankRightSection
    move.w  #GameVram_PlaneA+0xA38, d1
    move.l  #DemolitionMap_RightSupport, d0
    jsr  VdpDmaQueue_Append4x4BlockWithShadow.l
    rts
TimedRobotDemolition_QueueBlankRightSection:
    move.w  #GameVram_PlaneA+0xA38, d1
    move.l  #DemolitionMap_Blank, d0
    jsr  VdpDmaQueue_Append4x4BlockWithShadow.l
TimedRobotDemolition_RemoveSecondSectionsDone:
    rts
TimedRobotDemolition_WaitForThirdDamagePhase:
    bsr.w  TimedRobotDemolition_CheckEncounterAbort
    bne.w  TimedRobotDemolition_CheckEncounterAbortReturn
    cmpi.w  #DemolitionThirdDamageThreshold, recVitality(a5)
    bpl.w  TimedRobotDemolition_UpdateDamageEffects
    moveq  #4, d1
    bra.w  TimedRobotDemolition_SpawnExplosionEmitter
TimedRobotDemolition_RemoveThirdSection:
    bsr.w  TimedRobotDemolition_CheckEncounterAbort
    bne.w  TimedRobotDemolition_CheckEncounterAbortReturn
    btst  #SceneFrame_ParityBit, SceneFrameCounter_LowByte.w
    beq.opt  TimedRobotDemolition_RemoveThirdSectionDone
    addq.w  #DemolitionPhaseStep, demolitionState(a5)
    move.w  #GameVram_PlaneA+0x828, d1
    move.l  #DemolitionMap_ThirdMiddle, d0
    jsr  VdpDmaQueue_Append4x4BlockWithShadow.l
TimedRobotDemolition_RemoveThirdSectionDone:
    rts
/*
 * Negative root vitality is the success edge: publish `TIMER BONUS`, copy
 * countdown words `$4A/$4C` to the banner work value, and clear collision in
 * `TimedRobotDemolition_BeginExitSequence`. That routine queues sound `$BD`
 * followed by `$82`, phase `$24` emits exit particles until `BannerMode` is
 * clear, and only then calls the common board-return routine.
 */
TimedRobotDemolition_WaitForDestruction:
    bsr.w  TimedRobotDemolition_CheckEncounterAbort
    bne.w  TimedRobotDemolition_CheckEncounterAbortReturn
    cmpi.w  #0x0, recVitality(a5)
    bpl.w  TimedRobotDemolition_UpdateDamageEffects
    move.w  #BannerMode_BonusBegin, BannerMode.w
    move.l  #BannerText_TimerBonus, BannerMessageListCursor.w
    movea.w  #DemolitionCountdownRecord, a0
    move.w  #CountdownDisplay_Phase_RefreshPeriodic, countdownDisplayLifecyclePhase(a0)
    move.w  countdownDisplayCounterDigits(a0), d0
    swap  d0
    move.w  countdownDisplaySecondsAndHundredthsBcd(a0), d0
    move.l  d0, BannerBonusPackedBcd.w
    move.w  DicePalaceActivePlayerRecord.w, BannerBonusScoreTarget.w
    bra.w  TimedRobotDemolition_BeginExitSequence
TimedRobotDemolition_RemoveFinalSections:
    move.w  #0x10, ScreenShakeXCountdown.w
    move.w  #0x10, ScreenShakeYCountdown.w
    btst  #SceneFrame_ParityBit, SceneFrameCounter_LowByte.w
    beq.w  TimedRobotDemolition_RemoveFinalSectionsDone
    addq.w  #DemolitionPhaseStep, demolitionState(a5)
    move.w  #GameVram_PlaneA+0x420, d1
    move.l  #DemolitionMap_FinalTopLeft, d0
    jsr  VdpDmaQueue_Append4x4BlockWithShadow.l
    move.w  #GameVram_PlaneA+0x428, d1
    move.l  #DemolitionMap_FinalTopRight, d0
    jsr  VdpDmaQueue_Append4x4BlockWithShadow.l
    move.w  #GameVram_PlaneA+0x618, d1
    move.l  #DemolitionMap_Blank, d0
    jsr  VdpDmaQueue_Append4x4BlockWithShadow.l
    move.w  #GameVram_PlaneA+0x620, d1
    move.l  #DemolitionMap_FinalUpperLeft, d0
    jsr  VdpDmaQueue_Append4x4BlockWithShadow.l
    move.w  #GameVram_PlaneA+0x628, d1
    move.l  #DemolitionMap_FinalUpperRight, d0
    jsr  VdpDmaQueue_Append4x4BlockWithShadow.l
    move.w  #GameVram_PlaneA+0x630, d1
    move.l  #DemolitionMap_Blank, d0
    jsr  VdpDmaQueue_Append4x4BlockWithShadow.l
    move.w  #GameVram_PlaneA+0x820, d1
    move.l  #DemolitionMap_FinalMiddle, d0
    jsr  VdpDmaQueue_Append4x4BlockWithShadow.l
    move.w  #GameVram_PlaneA+0xA28, d1
    move.l  #DemolitionMap_FinalLower, d0
    jsr  VdpDmaQueue_Append4x4BlockWithShadow.l
TimedRobotDemolition_RemoveFinalSectionsDone:
    rts
TimedRobotDemolition_WaitForTimerBonus:
    bsr.w  TimedRobotDemolition_SpawnExitParticle
    tst.w  BannerMode.w
    bne.opt  TimedRobotDemolition_WaitForTimerBonusReturn
    jsr  DicePalaceEncounter_ReturnToBoard.l
TimedRobotDemolition_WaitForTimerBonusReturn:
    rts
TimedRobotDemolition_WaitAfterTimeout:
    subq.w  #0x1, demolitionTimeoutReturnTimer(a5)
    bpl.opt  TimedRobotDemolition_WaitAfterTimeoutReturn
    jsr  DicePalaceEncounter_ReturnToBoard.l
TimedRobotDemolition_WaitAfterTimeoutReturn:
    rts
/*
 * Detect the countdown expired flag at $FFFFCAEE. `CountdownTimer_Update`
 * (selector `$031C`) owns the packed-BCD digits at `$4B/$4C/$4D` and sets
 * `$4E` after its `$00->$04->$08` phase sequence reaches zero. If that flag is
 * set, retain the countdown and passive `$0010` records while the retirement
 * service removes other encounter records. Starting at C9E0 excludes the root
 * C980; only its collision membership is cleared. Seed 64 means 65 subsequent
 * calls before normal return. Expiry wins over negative vitality in this call.
 * @input A5.l root in a pre-success phase
 * @output D1.w 1 when expired; unchanged otherwise
 * @trash D0 D1 A0
 * @preserve D2 D3 D4 D5 D6 D7 A1 A2 A3 A4 A5 A6
 * @effect installs timeout banner/phase and retires nonmatching encounter slots
 * Z=1 iff expiry WORD is zero, consumed immediately by caller BNE; X preserved.
 * SP balanced; retirement retains $031C/$0010 and does not clear records.
 */
TimedRobotDemolition_CheckEncounterAbort:
    tst.w  DemolitionCountdownExpired.w
    beq.opt  TimedRobotDemolition_CheckEncounterAbortReturn
    move.w  #BannerMode_ShowUntilTimeout, BannerMode.w
    move.w  #BannerTiming_Blink, BannerTimingMask.w
    move.w  #0x100, BannerTimer.w
    move.l  #BannerText_TimeOut, BannerMessageListCursor.w
    move.w  #DemolitionPhase_TimeoutHold, demolitionState(a5)
    move.w  #DemolitionTimeoutHoldSeed, demolitionTimeoutReturnTimer(a5)
    move.b  #CollisionMembership_None, recCollisionMembership(a5)
    movea.w  #DemolitionRewardContainerRecord, a0
    move.w  #ObjectSelector_CountdownTimer, d0
    move.w  #ObjectSelector_InactiveRecord, d1
    jsr  RetireNonmatchingRecordsInAllPools.l
    moveq  #1, d1
TimedRobotDemolition_CheckEncounterAbortReturn:
    rts
TimedRobotDemolition_UpdateDamageEffects:
    move.w  demolitionDamageFragmentCooldown(a5), d0
    bmi.opt  TimedRobotDemolition_CheckDamageFlashFlag
    subq.w  #DemolitionDamageFragmentCooldownSeed, demolitionDamageFragmentCooldown(a5)
TimedRobotDemolition_CheckDamageFlashFlag:
    btst  #CollisionStatus_Damage2SubjectBit, recCollisionStatus(a5)
    beq.opt  TimedRobotDemolition_UpdateDamageFlash
    bsr.w  TimedRobotDemolition_SpawnDamageFragment
    move.w  #DemolitionDamageFlashSeed, demolitionDamageFlashTimer(a5)
    move.w  #0x6, ScreenShakeXCountdown.w
    move.w  #0x6, ScreenShakeYCountdown.w
TimedRobotDemolition_UpdateDamageFlash:
    move.w  demolitionDamageFlashTimer(a5), d0
    beq.opt  TimedRobotDemolition_QueueBaseDamageFlashTiles
    bmi.opt  TimedRobotDemolition_QueueBaseDamageFlashTiles
    bsr.w  TimedRobotDemolition_SpawnDamageFlashTileParticleEvery64Frames
    subq.w  #0x1, demolitionDamageFlashTimer(a5)
    btst  #SceneFrame_8FrameToggleBit, SceneFrameCounter_LowByte.w
    bne.opt  TimedRobotDemolition_QueueAlternateDamageFlashTiles
    move.w  #GameVram_PlaneA+0x620, d1
    move.l  #DemolitionMap_FlashUpperA, d0
    jsr  VdpDmaQueue_Append4x4BlockWithShadow.l
    move.w  #GameVram_PlaneA+0x820, d1
    move.l  #DemolitionMap_FlashLowerA, d0
    jsr  VdpDmaQueue_Append4x4BlockWithShadow.l
    rts
TimedRobotDemolition_QueueAlternateDamageFlashTiles:
    move.w  #GameVram_PlaneA+0x620, d1
    move.l  #DemolitionMap_FlashUpperB, d0
    jsr  VdpDmaQueue_Append4x4BlockWithShadow.l
    move.w  #GameVram_PlaneA+0x820, d1
    move.l  #DemolitionMap_FlashLowerB, d0
    jsr  VdpDmaQueue_Append4x4BlockWithShadow.l
    rts
TimedRobotDemolition_QueueBaseDamageFlashTiles:
    move.w  #GameVram_PlaneA+0x620, d1
    move.l  #DemolitionMap_FlashUpperBase, d0
    jsr  VdpDmaQueue_Append4x4BlockWithShadow.l
    move.w  #GameVram_PlaneA+0x820, d1
    move.l  #DemolitionMap_FlashLowerBase, d0
    jsr  VdpDmaQueue_Append4x4BlockWithShadow.l
    rts
/* Advance the root even when allocation fails; D1 survives the allocator.
 * @input A5.l root at a damage threshold
 * @input D1.w parallel-table byte offset 0/2/4
 * @trash D0 A0 A1 A2 A3
 * @preserve D1 D2 D3 D4 D5 D6 D7 A4 A5 A6
 * @effect shakes, advances phase and partially creates an authored-angle emitter
 * SP balanced, CCR internal. No phase/motion clear or retry on exhaustion.
 */
TimedRobotDemolition_SpawnExplosionEmitter:
    move.w  #0x10, ScreenShakeXCountdown.w
    move.w  #0x10, ScreenShakeYCountdown.w
    addq.w  #DemolitionPhaseStep, demolitionState(a5)
    jsr  FindFreeRecord_D400.l
    bne.opt  TimedRobotDemolition_SpawnExplosionEmitterDone
    movea.l  #TimedRobotDemolition_ExplosionCycleByteIndices, a1
    movea.l  #TimedRobotDemolition_ExplosionEmitterX, a2
    movea.l  #TimedRobotDemolition_ExplosionEmitterY, a3
    move.w  #ObjectSelector_RadialExplosionEmitter, recType(a0)
    move.w  (a1, d1.w), RadialBurstEmitter_AnglePhase(a0)
    move.w  (a2, d1.w), recScreenX(a0)
    move.w  (a3, d1.w), recScreenY(a0)
TimedRobotDemolition_SpawnExplosionEmitterDone:
    rts

TimedRobotDemolition_ExplosionCycleByteIndices:
    .2byte  0x0020,0x0060,0x0040
TimedRobotDemolition_ExplosionEmitterX:
    .2byte  0x0110,0x0138,0x0138
TimedRobotDemolition_ExplosionEmitterY:
    .2byte  0x00F0,0x0134,0x0118

TimedRobotDemolition_BeginExitSequence:
    move.w  #0x10, ScreenShakeXCountdown.w
    move.w  #0x10, ScreenShakeYCountdown.w
    addq.w  #DemolitionPhaseStep, demolitionState(a5)
    move.b  #CollisionMembership_None, recCollisionMembership(a5)
    move.b  #0xbd, d0
    jsr  SoundCommandQueue_Enqueue.l
    move.b  #Song_PalaceChallengeClear, d0
    jmp  SoundCommandQueue_Enqueue.l
/*
 * At most once per cooldown, spawn a damage-flash gravity fragment from the linked record
 * at +$42 with a random trig-table velocity and frame-selected appearance.
 * Seed 1 precedes allocation, so failure consumes the cooldown too. The shared
 * damage tail decrements first; persistent hit markers permit one attempt every
 * two tail calls. Q14 samples shifted four produce full 16.16 motion.
 * @input A5.l root with valid collision-link record when a hit is reported
 * @trash D0 D1 D2 A0 A1 A2
 * @preserve D3 D4 D5 D6 D7 A3 A4 A5 A6
 * @effect writes cooldown and partially constructs a flashing gravity fragment
 * SP balanced, CCR internal. Reads existing RandomState without advancing it.
 */
TimedRobotDemolition_SpawnDamageFragment:
    move.w  demolitionDamageFragmentCooldown(a5), d0
    bpl.w  TimedRobotDemolition_SpawnDamageFragmentDone
    move.w  #DemolitionDamageFragmentCooldownSeed, demolitionDamageFragmentCooldown(a5)
    jsr  FindFreeRecord_D400.l
    bne.w  TimedRobotDemolition_SpawnDamageFragmentDone
    move.w  #ObjectSelector_FlashingGravityEffect, recType(a0)
    move.w  #(RecControl_RenderEnabled|RecControl_ApplyMotionX|RecControl_ApplyMotionY), recRenderState(a0)
    movea.w  recCollisionLink42(a5), a1
    move.w  recScreenX(a1), recScreenX(a0)
    move.w  recScreenY(a1), recScreenY(a0)
    move.w  #DemolitionFragmentLifetimeSeed, FlashingGravityEffect_Lifetime(a0)
    move.w  #0x1, FlashingGravityEffect_FlashMask(a0)
    movea.l  #SineTable, a1
    movea.l  #CosineTable, a2
    move.w  RandomState.w, d0
    andi.w  #0xf0, d0
    addi.w  #0xfe, d0
    move.w  (a1, d0.w), d1
    move.w  (a2, d0.w), d2
    ext.l  d1
    ext.l  d2
    asl.l  #0x4, d1
    asl.l  #0x4, d2
    move.l  d1, recMotionY(a0)
    move.l  d2, recMotionX(a0)
    btst  #SceneFrame_ParityBit, SceneFrameCounter_LowByte.w
    bne.opt  TimedRobotDemolition_ApplyAlternateDamageFragmentAppearance
    move.w  #DemolitionDamageFragmentTile, recTileAttributes(a0)
    move.w  #SingleSprite_Size16x16, recSingleSpriteSizeAndLink(a0)
    move.w  #SingleSprite_Center16x16, recSingleSpriteOffsets(a0)
    rts
TimedRobotDemolition_ApplyAlternateDamageFragmentAppearance:
    move.w  #DemolitionSmallFragmentTile, recTileAttributes(a0)
    move.w  #SingleSprite_Size8x8, recSingleSpriteSizeAndLink(a0)
    move.w  #SingleSprite_Center8x8, recSingleSpriteOffsets(a0)
TimedRobotDemolition_SpawnDamageFragmentDone:
    rts
/*
 * On even frames, spawn a scripted appearance particle at a random offset around the
 * controller while it waits for the exit banner to finish.
 * @input A5.l root supplying integer position
 * @trash D0 D1 A0
 * @preserve D2 D3 D4 D5 D6 D7 A1 A2 A3 A4 A5 A6
 * @effect partially constructs an appearance particle with +0.5/-1.5 motion
 * SP balanced, CCR internal; reads two random bytes without advancing the RNG.
 */
TimedRobotDemolition_SpawnExitParticle:
    btst  #SceneFrame_ParityBit, SceneFrameCounter_LowByte.w
    bne.opt  TimedRobotDemolition_SpawnExitParticleDone
    jsr  FindFreeRecord_D400.l
    bne.opt  TimedRobotDemolition_SpawnExitParticleDone
    move.w  #ObjectSelector_ScriptedAppearance, recType(a0)
    move.l  #AppearanceScript_SmokePuffPal3Short, AppearanceRecord_ScriptCursor(a0)
    move.b  RandomState.w, d0
    andi.w  #0x1e, d0
    move.b  RandomState_Byte1.w, d1
    andi.w  #0x1e, d1
    move.w  recScreenX(a5), recScreenX(a0)
    addi.w  #0xa, recScreenX(a0)
    add.w  d0, recScreenX(a0)
    move.w  recScreenY(a5), recScreenY(a0)
    subi.w  #0x24, recScreenY(a0)
    add.w  d1, recScreenY(a0)
    move.l  #0x8000, recMotionX(a0)
    move.l  #-0x18000, recMotionY(a0)
TimedRobotDemolition_SpawnExitParticleDone:
    rts
/*
 * Clear 193 longwords in the scratch buffer beginning at $FFFF7800.
 * @trash D0 D7 A0
 * @preserve D1 D2 D3 D4 D5 D6 A1 A2 A3 A4 A5 A6
 * @effect clears exactly $FFFF7800..$FFFF7B03, not the whole loaded map buffer
 * SP balanced, CCR internal; no hardware submission.
 */
TimedRobotDemolition_ClearCollisionAttributeBuffer:
    movea.l  #SceneMap_CollisionAttributes, a0
    moveq  #0, d0
    move.w  #DemolitionCollisionClearLongwordCount-1, d7
TimedRobotDemolition_ClearCollisionAttributeBufferLoop:
    move.l  d0, (a0)+
    dbra  d7, TimedRobotDemolition_ClearCollisionAttributeBufferLoop
    rts
/*
 * Initialize the paired passive-body records at $DE80 and $DEE0.
 * Selector/collision/bounds/integer XY only; phase/render/motion/fractions survive.
 */
TimedRobotDemolition_InitializePassiveBodyPair:
    movea.w  #DemolitionLeftPassiveBodyRecord, a0
    move.w  #0xc0, recScreenX(a0)
    bsr.opt  TimedRobotDemolition_InitializePassiveBodyRecord
    movea.w  #DemolitionRightPassiveBodyRecord, a0
    move.w  #0x180, recScreenX(a0)
    bra.w  TimedRobotDemolition_InitializePassiveBodyRecord
TimedRobotDemolition_InitializePassiveBodyRecord:
    move.w  #ObjectSelector_InactiveRecord, recType(a0)
    move.b  #(1<<CollisionList5Bit), recCollisionMembership(a0)
    move.b  #SolidFace_AllFacesFullResponse, recSolidSideMask(a0)
    move.l  #RecBounds(-16, 16, -128, 127), recSecondaryBoundsLocalTop(a0)
    move.l  #RecBounds(-16, 16, -128, 127), recPrimaryBoundsLocalTop(a0)
    move.w  #0x145, recScreenY(a0)
    rts
/*
 * Initialize the paired demolition-robot section records at $DF40 and $DFA0.
 * Selector/vitality/collision/primary bounds/integer XY only; phases survive.
 */
TimedRobotDemolition_InitializeTwoRobotSections:
    movea.w  #DemolitionLeftSectionRecord, a0
    move.w  #0xd0, recScreenX(a0)
    bsr.opt  TimedRobotDemolition_InitializeRobotSection
    movea.w  #DemolitionRightSectionRecord, a0
    move.w  #0x190, recScreenX(a0)
    bra.w  TimedRobotDemolition_InitializeRobotSection
TimedRobotDemolition_InitializeRobotSection:
    move.w  #ObjectSelector_DicePalaceDemolitionRobotSection, recType(a0)
    move.w  #DemolitionSectionVitality, recVitality(a0)
    move.b  #(1<<CollisionList2Bit), recCollisionMembership(a0)
    move.l  #RecBounds(-16, 16, -16, 16), recPrimaryBoundsLocalTop(a0)
    move.w  #0x120, recScreenY(a0)
    rts
/*
 * Initialize the fixed demolition-reward container record at $C9E0.
 */
TimedRobotDemolition_InitializeRewardContainer:
    movea.w  #DemolitionRewardContainerRecord, a0
    move.w  #0xa0, recScreenX(a0)
    bra.w  TimedRobotDemolition_InitializeRewardContainerAppearance
TimedRobotDemolition_InitializeRewardContainerAppearance:
    move.w  #ObjectSelector_DicePalaceDemolitionRewardContainer, recType(a0)
    move.w  #RecControl_RenderEnabled, recRenderState(a0)
    move.w  #DemolitionRewardContainerTile, recTileAttributes(a0)
    move.w  #SingleSprite_Size32x24, recSingleSpriteSizeAndLink(a0)
    move.w  #SingleSprite_Center32x24, recSingleSpriteOffsets(a0)
    move.b  #0xb8, recRenderPriorityBucket(a0)
    move.w  #DemolitionRewardVitality, recVitality(a0)
    move.b  #(1<<CollisionList2Bit), recCollisionMembership(a0)
    move.l  #RecBounds(-16, 16, -16, 16), recPrimaryBoundsLocalTop(a0)
    move.w  #0x128, recScreenY(a0)
    rts
/*
 * Initialize the fixed demolition-countdown record at $CAA0. The shared countdown
 * handler consumes phase `$04`, glyph-frame `$48`, BCD digits `$4B/$4C/$4D`,
 * expiry `$4E`, and draw position `$50/$52`; this constructor's `$4A` seed is
 * also copied by the success banner path with `$4C`.
 * No phase reset: a fresh phase zero waits for the command interpreter, then
 * the shared timer starts at BCD 01:00.00. Zero is not yet expired.
 */
TimedRobotDemolition_InitializeCountdownTimer:
    movea.w  #DemolitionCountdownRecord, a0
    move.w  #ObjectSelector_CountdownTimer, recType(a0)
    move.w  #0x400, countdownDisplayGlyphTileBase(a0)
    move.w  #0x1, countdownDisplayCounterDigits(a0)
    move.w  #0x0, countdownDisplaySecondsAndHundredthsBcd(a0)
    move.w  #0x0, countdownDisplayExpirationFlag(a0)
    move.w  #0xf0, countdownDisplayPositionX(a0)
    move.w  #0xa8, countdownDisplayPositionY(a0)
    rts
/*
 * Every 64 frames, spawn a damage-flash tile particle at a fixed position.
 */
TimedRobotDemolition_SpawnDamageFlashTileParticleEvery64Frames:
    move.w  SceneFrameCounter.w, d0
    andi.w  #0x3f, d0
    bne.opt  TimedRobotDemolition_SpawnDamageFlashTileParticleDone
    jsr  FindFreeRecord_D400.l
    bne.opt  TimedRobotDemolition_SpawnDamageFlashTileParticleDone
    move.w  #ObjectSelector_LifetimeEffect, recType(a0)
    move.w  #0x7B4|VDP_TilePriority, recTileAttributes(a0)
    move.l  #TimedRobotDemolition_DamageFlashParticleFrame, recMappingFrame(a0)
    move.w  #0xf8, recScreenX(a0)
    move.w  #0xf6, recScreenY(a0)
    move.w  #DemolitionFlashParticleLifetimeSeed, LifetimeEffect_Lifetime(a0)
TimedRobotDemolition_SpawnDamageFlashTileParticleDone:
    rts
/*
 * @input A5.l demolition robot-section record
 * @trash D0 D1
 * @preserve D2 D3 D4 D5 D6 D7 A0 A1 A2 A3 A4 A5 A6
 * @effect detects defeat, blanks the owned map blocks, and converts the section
 * Defeat only selects phase 4 on this call. The next eligible EVEN frame
 * retypes to $02F4 without clearing phase/motion and queues its map repairs.
 * Right-side repair uses the live root phase, not vitality. SP balanced,
 * CCR internal; queue capacity and root residency are caller preconditions.
 * @evidence Confirmed
 */
DicePalaceDemolitionRobotSection_Update:
    tst.w  demolitionRobotSectionState(a5)
    bne.opt  DicePalaceDemolitionRobotSection_AnimateCollapse
    btst  #CollisionStatus_Damage2SubjectBit, recCollisionStatus(a5)
    beq.opt  DicePalaceDemolitionRobotSection_CheckVitality
    move.w  #0x3, ScreenShakeXCountdown.w
    move.w  #0x3, ScreenShakeYCountdown.w
DicePalaceDemolitionRobotSection_CheckVitality:
    move.w  recVitality(a5), d0
    bpl.opt  DicePalaceDemolitionRobotSection_IntactReturn
    addq.w  #0x4, demolitionRobotSectionState(a5)
    move.b  #CollisionMembership_None, recCollisionMembership(a5)
    move.w  #0x10, ScreenShakeXCountdown.w
    move.w  #0x10, ScreenShakeYCountdown.w
DicePalaceDemolitionRobotSection_IntactReturn:
    rts
DicePalaceDemolitionRobotSection_AnimateCollapse:
    btst  #SceneFrame_ParityBit, SceneFrameCounter_LowByte.w
    bne.w  DicePalaceDemolitionRobotSection_UpdateDone
    move.w  #ObjectSelector_SevenChildBurstSetup, recType(a5)
    addi.w  #0x10, recScreenY(a5)
    move.b  #CollisionMembership_None, recCollisionMembership(a5)
    cmpi.w  #0x120, recScreenX(a5)
    bpl.opt  DicePalaceDemolitionRobotSection_QueueRightSideBlankTiles
    move.w  #GameVram_PlaneA+0x808, d1
    bsr.opt  DemolitionRobotSection_QueueBlank4x4Block
    move.w  #GameVram_PlaneA+0x810, d1
    bsr.opt  DemolitionRobotSection_QueueBlank4x4Block
    move.w  #GameVram_PlaneA+0xA08, d1
    bsr.opt  DemolitionRobotSection_QueueBlank4x4Block
    move.w  #GameVram_PlaneA+0xA10, d1
    bsr.opt  DemolitionRobotSection_QueueBlank4x4Block
    move.w  #GameVram_PlaneA+0xA18, d1
    bsr.opt  DemolitionRobotSection_QueueBlank4x4Block
    move.w  #GameVram_PlaneA+0xA20, d1
    move.l  #DemolitionMap_FirstLower, d0
    jsr  VdpDmaQueue_Append4x4BlockWithShadow.l
    rts
DicePalaceDemolitionRobotSection_QueueRightSideBlankTiles:
    move.w  #GameVram_PlaneA+0x840, d1
    bsr.opt  DemolitionRobotSection_QueueBlank4x4Block
    move.w  #GameVram_PlaneA+0x848, d1
    bsr.opt  DemolitionRobotSection_QueueBlank4x4Block
    move.w  #GameVram_PlaneA+0xA40, d1
    bsr.opt  DemolitionRobotSection_QueueBlank4x4Block
    move.w  #GameVram_PlaneA+0xA48, d1
    bsr.opt  DemolitionRobotSection_QueueBlank4x4Block
    cmpi.w  #DemolitionPhase_RemoveSecond, DemolitionRootPhase.w
    bpl.opt  DicePalaceDemolitionRobotSection_QueueFinalBlankTile
    move.w  #GameVram_PlaneA+0xA38, d1
    move.l  #DemolitionMap_RightEarlyCollapse, d0
    jsr  VdpDmaQueue_Append4x4BlockWithShadow.l
    rts
DicePalaceDemolitionRobotSection_QueueFinalBlankTile:
    move.w  #0xca38, d1
/*
 * Queue a blank 4x4 block for destination D1.
 * @input D1.w VRAM map destination
 * @trash D0
 * @preserve D1 D2 D3 D4 D5 D6 D7 A0 A1 A2 A3 A4 A5 A6
 * @effect appends shadow-map DMA; no destination or capacity guard
 * SP balanced, CCR internal. Right-side terminal repair falls through here.
 */
DemolitionRobotSection_QueueBlank4x4Block:
    move.l  #DemolitionMap_Blank, d0
    jsr  VdpDmaQueue_Append4x4BlockWithShadow.l
DicePalaceDemolitionRobotSection_UpdateDone:
    rts
/*
 * @input A5.l demolition reward-container record
 * @trash D0 D7 A0 A1
 * @preserve D1 D2 D3 D4 D5 D6 A2 A3 A4 A5 A6
 * @effect converts a defeated container and spawns its rising reward
 * The hit-flag branch has no effect. Negative vitality retypes before C800
 * allocation, so exhaustion does not retry; the parent then runs $0054.
 * SP balanced, CCR internal except Z allocation result on the defeated path.
 * @evidence Confirmed
 */
DicePalaceDemolitionRewardContainer_Update:
    btst  #CollisionStatus_Damage2SubjectBit, recCollisionStatus(a5)
    beq.w  DicePalaceDemolitionRewardContainer_CheckVitality
DicePalaceDemolitionRewardContainer_CheckVitality:
    move.w  recVitality(a5), d0
    bpl.opt  DicePalaceDemolitionRewardContainer_UpdateDone
    move.w  #ObjectSelector_ScriptedRandomBurstEmitter, recType(a5)
    move.w  #0x0, demolitionRewardContainerState(a5)
    move.b  #CollisionMembership_None, recCollisionMembership(a5)
    jmp  SpawnRisingDropDefaultVariant.l
DicePalaceDemolitionRewardContainer_UpdateDone:
    rts
