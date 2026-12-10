/* MODULE OWNERSHIP */
/* @module placement_spawn_cycle_controller $031F3A $032412 */
/* @region m68k_code spawn_cycle_update $031F3A $031F4E */
/* @region pointer_table spawn_cycle_phase_table $031F4E $031F5E */
/* @region m68k_code spawn_cycle_init_phase $031F5E $031F72 */
/* @region m68k_code spawn_cycle_warmup_phase $031F72 $031F92 */
/* @region m68k_code spawn_cycle_pattern_dispatch $031F92 $031FA4 */
/* @region pointer_table spawn_cycle_pattern_row_table $031FA4 $031FEC */
/* @region m68k_code spawn_cycle_reset_phase $031FEC $031FF8 */
/* @region m68k_code spawn_cycle_pattern_row0 $031FF8 $032028 */
/* @region m68k_code spawn_cycle_pattern_row1 $032028 $03205A */
/* @region m68k_code spawn_cycle_pattern_row2 $03205A $03208C */
/* @region m68k_code spawn_cycle_pattern_row3 $03208C $0320B6 */
/* @region m68k_code spawn_cycle_row_selectors $0320B6 $03210A */
/* @region m68k_code spawn_cycle_reload_timer $03210A $032126 */
/* @region structured_data spawn_cycle_timer_tables $032126 $032166 */
/* @region m68k_code spawn_cycle_event_dispatch $032166 $03217E */
/* @region pointer_table spawn_cycle_event_table $03217E $03218E */
/* @region structured_data spawn_cycle_event_offsets $03218E $0321A0 */
/* @region m68k_code spawn_cycle_event_handlers $0321A0 $0321DE */
/* @region m68k_code spawn_cycle_setup_dispatch $0321DE $0321F6 */
/* @region pointer_table spawn_cycle_setup_table $0321F6 $032206 */
/* @region structured_data spawn_cycle_setup_offsets $032206 $032218 */
/* @region m68k_code giant_soldier_submit_tile_cmd $032218 $03222E */
/* @region structured_data stage5_articulated_giant_soldier_tile_command_stream $03222E $032238 */
/* @region m68k_code spawn_cycle_setup_handlers $032238 $032282 */
/* @region m68k_code spawn_cycle_record_allocators $032282 $0322C4 */
/* @region m68k_code spawn_cycle_timer_setup $0322C4 $032302 */
/* @region m68k_code spawn_cycle_pattern_spawners $032302 $0323DA */
/* @region structured_data spawn_cycle_pattern_params $0323DA $032412 */
/* @external CommandStream_Setup $002478 */
/* @external FindFreeRecord_CheckCurrentAndNext3 $0560B4 */
/* @external Palette_LoadPrimaryTripleFromOffsetD0 $02A132 */
/* @external Random_Next $003630 */
/* @external Stage5ArticulatedGiantSoldier_TileBitstream_VRAM0020 $0F9ADC */
/* END MODULE OWNERSHIP */
/*
 * Shared stage wave scheduler and scene-event handoff ($01A8/$01AC).
 * Eight placements and the post-WallReboundDefeat conversion supply nine
 * route profiles. One live controller owns the shared countdown scratch.
 * Children retain unwritten fields; their handlers own presentation/combat.
 */

    .section .rom.placement_spawn_cycle_controller,"ax",@progbits

    .global PlacementSpawnCycleController_Update
    .global PlacementSpawnCycleController_FindFreeRecord
    .global PlacementSpawnCycleController_FindFreeRecordFromPoolCursor

    .extern CommandStream_Setup
    .extern Random_Next
    .extern Stage5ArticulatedGiantSoldier_TileBitstream_VRAM0020
    .extern Palette_LoadPrimaryTripleFromOffsetD0
    .extern FindFreeRecord_CheckCurrentAndNext3

    .include "../../gnu/game_ram.inc"
    .include "../../gnu/command_format.inc"
    .include "../../gnu/objects/record_fields.inc"
    .include "../../gnu/objects/render_fields.inc"
    .include "../../gnu/objects/placement_fields.inc"
    .include "../../gnu/objects/selectors.inc"
    .include "../../gnu/objects/placement_spawn_cycle_parameters.inc"
    .include "../../gnu/objects/roadway_articulated_giant_soldier.inc"

    /* Runtime fields shared by the $01A8 and $01AC placement records. */
    .equ SpawnCycle_Phase, recState
    .equ SpawnCycle_Profile, recObjectParameter
    .equ SpawnCycle_PhaseInit, 0x00
    .equ SpawnCycle_PhaseWarmup, 0x04
    .equ SpawnCycle_PhaseRun, 0x08
    .equ SpawnCycle_PhaseRestart, 0x0C
    .equ SpawnCycle_SceneFlags, SceneWorkspace8000+0x80 /* shared scene WORD */
    .equ SpawnCycle_SceneFlagsNone, 0
    .equ SpawnCycle_HandoffBit, 1
    .equ SpawnCycle_EvtConvert, 0x00
    .equ SpawnCycle_EvtRetire, 0x04
    .equ SpawnCycle_EvtSwapReg, 0x08
    .equ SpawnCycle_EvtCompanion, 0x0C
    .equ SpawnCycle_SetupNone, 0x00
    .equ SpawnCycle_SetupPalC, 0x04
    .equ SpawnCycle_SetupPal8, 0x08
    .equ SpawnCycle_SetupGiant, 0x0C

    /*
     * Family-private scheduler words in work RAM.  $8280 is a deliberate
     * phase-local union: the warm-up countdown occupies it first, then the
     * primary spawn interval takes over after the pattern is armed.
     */
    .equ SpawnCycle_WarmupTimer, SceneWorkspace8000+0x280
    .equ SpawnCycle_PriTimer, SceneWorkspace8000+0x280
    .equ SpawnCycle_TertTimer, SceneWorkspace8000+0x282
    .equ SpawnCycle_SecTimer, SceneWorkspace8000+0x284
    .equ SpawnCycle_ColOffset, SceneWorkspace8000+0x298
    .equ SpawnCycle_SetupPhase, SceneWorkspace8000+0x29A
    .equ SpawnCycle_DurTimer, SceneWorkspace8000+0x29C

    .equ SpawnCycle_Unarmed, 0x0000
    .equ SpawnCycle_Armed, 0x0004

    /* The allocator's start/stop range is the shared CB00..CE00 record block. */
    .equ SpawnCycle_PoolStart, FixedRecordC980+4*ObjectRecordSize
    .equ SpawnCycle_PoolEnd, ObjectPoolCE00Start
    .equ SpawnCycle_PriPool, SpawnCycle_PoolStart+3*ObjectRecordSize
    .equ SpawnCycle_SecPool, SpawnCycle_PoolStart+6*ObjectRecordSize

    /* Scene-event routing and setup values are consumed as record selectors
     * or renderer control words, not as arbitrary placement constants. */
    .equ SpawnCycle_GroupShift, 0x3
    .equ SpawnCycle_RetireCtrl, RecControl_Retire
    .equ SpawnCycle_CompPool, ObjectPoolDE80Start

/*
 * Eight fixed-A800 placements root $01A8; WallReboundSpinDefeat installs
 * profile $40 in place. Registry alias $01AC has no known birth.
 * @input A5.l singleton controller, phase $00/$04/$08/$0C; route $00..$80 by $10
 * @input RunningRank.w even byte offset $00..$0E into eight-WORD intervals
 * @trash D0 D1 D2 D3 D6 D7 A0 A1
 * @preserve D4 D5 A2 A3 A4 A5 A6
 * @effect shared 8080/8280..8285/8298..829D scheduler state and PRNG draws;
 *         partial CB00/CC20/CD40 births; event conversion/retirement, C980
 *         Swapping Reg or optional DE80 radial companion; giant chain/reservations
 * @effect setup writes current/target palette triples and arms the giant tile
 *         command/decode workspace; later command processing owns VRAM output
 * @note scene-event BYTE bit 7 preempts normal phase; no slot clearing,
 *       sound, score or stage-clear publication; CCR internal, SP balanced
 */
PlacementSpawnCycleController_Update:
    btst  #SceneEvent_RequestBit, SceneEventFlags.w
    bne.w  PlacementSpawnCycleController_DispatchSceneEventByParameterGroup
    movea.w  SpawnCycle_Phase(a5), a0
    movea.l  PlacementSpawnCycleController_LifecyclePhaseDispatchTable(pc, a0.w), a0
    jmp  (a0)

/*
 * Four normal lifecycle phases shared by selectors $01A8 and $01AC.
 */

PlacementSpawnCycleController_LifecyclePhaseDispatchTable:
    .4byte  PlacementSpawnCycleController_InitializeSpawnCycle /* $00 */
    .4byte  PlacementSpawnCycleController_UpdateSpawnCycleTimer /* $04 */
    .4byte  PlacementSpawnCycleController_DispatchSpawnPattern /* $08 */
    .4byte  PlacementSpawnCycleController_ResetSpawnCycle /* $0C */

PlacementSpawnCycleController_InitializeSpawnCycle:
    addq.w  #RecordHandlerEntrySize, SpawnCycle_Phase(a5)
    /* Clear both scene-flag bytes only on first setup, not each restart. */
    move.w  #SpawnCycle_SceneFlagsNone, SpawnCycle_SceneFlags.w
    move.w  #0x40, SpawnCycle_WarmupTimer.w
    bra.w  PlacementSpawnCycleController_DispatchSetupByParameterGroup

PlacementSpawnCycleController_UpdateSpawnCycleTimer:
    subq.w  #0x1, SpawnCycle_WarmupTimer.w
    bpl.opt  PlacementSpawnCycleController_UpdateSpawnCycleTimer_Return
    addq.w  #RecordHandlerEntrySize, SpawnCycle_Phase(a5)
    move.w  #SpawnCycle_Unarmed, SpawnCycle_SetupPhase.w
    move.w  RandomState.w, d0
    andi.w  #0x4, d0
    move.w  d0, SpawnCycle_ColOffset.w
PlacementSpawnCycleController_UpdateSpawnCycleTimer_Return:
    rts

/*
 * Combine placement parameter word +$06 with the random column offset at
 * $FFFF8298.  Halving the parameter produces the byte offset of one of the
 * nine route rows; adding 0 or 4 selects the two adjacent pattern
 * columns, yielding the eighteen-entry table below.
 */
PlacementSpawnCycleController_DispatchSpawnPattern:
    movea.w  SpawnCycle_ColOffset.w, a0
    move.w  SpawnCycle_Profile(a5), d0
    asr.w  #0x1, d0
    adda.w  d0, a0
    movea.l  PlacementSpawnCycleController_SpawnPatternDispatchTable(pc, a0.w), a0
    jmp  (a0)

/*
 * Eighteen targets selected by placement row and random pattern column.  The
 * row-specific entry points below differ only in which primary-parameter row
 * and secondary value they feed to the common timer/spawn tail.
 */

PlacementSpawnCycleController_SpawnPatternDispatchTable:
    .4byte  PlacementSpawnCycleController_RunPatternRow0,PlacementSpawnCycleController_RunPatternRow2 /* AncientRuinsOpening */
    .4byte  PlacementSpawnCycleController_RunPatternRow1,PlacementSpawnCycleController_RunPatternRow2 /* AncientRuinsMidStage */
    .4byte  PlacementSpawnCycleController_RunPatternRow1,PlacementSpawnCycleController_RunPatternRow2_SecondaryOffset50 /* DicePalaceOpening */
    .4byte  PlacementSpawnCycleController_RunPatternRow2_SecondaryOffset50,PlacementSpawnCycleController_RunPatternRow6_SecondaryOffset50 /* DicePalaceMidStage */
    .4byte  PlacementSpawnCycleController_RunDedicatedPoolPattern,PlacementSpawnCycleController_RunDedicatedPoolPattern /* PostWallReboundDefeat */
    .4byte  PlacementSpawnCycleController_RunPatternRow2,PlacementSpawnCycleController_RunPatternRow2 /* Stage5Opening */
    .4byte  PlacementSpawnCycleController_RunPatternRow4_SecondaryOffset50,PlacementSpawnCycleController_RunPatternRow3_SecondaryOffset50 /* Stage5MiddleA */
    .4byte  PlacementSpawnCycleController_RunPatternRow4_SecondaryOffset50,PlacementSpawnCycleController_RunPatternRow3_SecondaryOffset50 /* Stage5MiddleB */
    .4byte  PlacementSpawnCycleController_RunPatternRow6_SecondaryOffset50,PlacementSpawnCycleController_RunPatternRow6_SecondaryOffset50 /* Stage5Late */

/* Restart at $04: do not replay palette/body/tile setup or clear scene flags. */
PlacementSpawnCycleController_ResetSpawnCycle:
    subq.w  #2*RecordHandlerEntrySize, SpawnCycle_Phase(a5)
    move.w  #0x40, SpawnCycle_WarmupTimer.w
    rts

PlacementSpawnCycleController_RunPatternRow0:
    move.w  SpawnCycle_SetupPhase.w, d0
    beq.w  PlacementSpawnCycleController_InitializeSpawnTimers
    subq.w  #0x1, SpawnCycle_DurTimer.w
    bpl.opt  PlacementSpawnCycleController_RunPatternRow0_Update
    addq.w  #RecordHandlerEntrySize, SpawnCycle_Phase(a5)
    rts
/* Original row 0 falls through after duration expiry; other rows return
 * immediately. Its final call still advances intervals and attempts births. */
PlacementSpawnCycleController_RunPatternRow0_Update:
    bsr.w  PlacementSpawnCycleController_AdvancePatternTimersByCameraVelocity
    move.l  #PlacementSpawnCycleController_PatternParameterRows_Row0, d7
    bsr.w  PlacementSpawnCycleController_SpawnPrimaryPatternRecordWhenTimerExpires
    moveq  #0x8, d7
    bsr.w  PlacementSpawnCycleController_SpawnSecondaryPatternRecordWhenTimerExpires
    moveq  #0x0, d7
    bra.w  PlacementSpawnCycleController_SpawnTertiaryPatternRecordWhenTimerExpires

PlacementSpawnCycleController_RunPatternRow1:
    move.w  SpawnCycle_SetupPhase.w, d0
    beq.w  PlacementSpawnCycleController_InitializeSpawnTimers
    subq.w  #0x1, SpawnCycle_DurTimer.w
    bpl.opt  PlacementSpawnCycleController_RunPatternRow1_Update
    addq.w  #RecordHandlerEntrySize, SpawnCycle_Phase(a5)
    rts
PlacementSpawnCycleController_RunPatternRow1_Update:
    bsr.w  PlacementSpawnCycleController_AdvancePatternTimersByCameraVelocity
    move.l  #PlacementSpawnCycleController_PatternParameterRows_Row1, d7
    bsr.w  PlacementSpawnCycleController_SpawnPrimaryPatternRecordWhenTimerExpires
    move.w  #0x50, d7
    bsr.w  PlacementSpawnCycleController_SpawnSecondaryPatternRecordWhenTimerExpires
    moveq  #0x0, d7
    bra.w  PlacementSpawnCycleController_SpawnTertiaryPatternRecordWhenTimerExpires

PlacementSpawnCycleController_RunPatternRow2:
    move.w  SpawnCycle_SetupPhase.w, d0
    beq.w  PlacementSpawnCycleController_InitializeSpawnTimers
    subq.w  #0x1, SpawnCycle_DurTimer.w
    bpl.opt  PlacementSpawnCycleController_RunPatternRow2_Update
    addq.w  #RecordHandlerEntrySize, SpawnCycle_Phase(a5)
    rts
PlacementSpawnCycleController_RunPatternRow2_Update:
    bsr.w  PlacementSpawnCycleController_AdvancePatternTimersByCameraVelocity
    move.l  #PlacementSpawnCycleController_PatternParameterRows_Row2, d7
    bsr.w  PlacementSpawnCycleController_SpawnPrimaryPatternRecordWhenTimerExpires
    move.w  #0x68, d7
    bsr.w  PlacementSpawnCycleController_SpawnSecondaryPatternRecordWhenTimerExpires
    moveq  #0x0, d7
    bra.w  PlacementSpawnCycleController_SpawnTertiaryPatternRecordWhenTimerExpires

PlacementSpawnCycleController_RunDedicatedPoolPattern:
    move.w  SpawnCycle_SetupPhase.w, d0
    beq.w  PlacementSpawnCycleController_InitializeSpawnTimers
    subq.w  #0x1, SpawnCycle_DurTimer.w
    bpl.opt  PlacementSpawnCycleController_RunDedicatedPoolPattern_Update
    addq.w  #RecordHandlerEntrySize, SpawnCycle_Phase(a5)
    rts
PlacementSpawnCycleController_RunDedicatedPoolPattern_Update:
    bsr.w  PlacementSpawnCycleController_AdvancePatternTimersByCameraVelocity
    move.l  #PlacementSpawnCycleController_PatternParameterRows_Row0, d7
    bsr.w  PlacementSpawnCycleController_SpawnDedicatedPrimaryPatternRecordWhenTimerExpires
    moveq  #0x8, d7
    bra.w  PlacementSpawnCycleController_SpawnSecondaryPatternRecordWhenTimerExpires
PlacementSpawnCycleController_RunPatternRow4_SecondaryOffset50:
    move.l  #PlacementSpawnCycleController_PatternParameterRows_Row4, d7
    bra.opt  PlacementSpawnCycleController_RunConfiguredPatternRow
PlacementSpawnCycleController_RunPatternRow3_SecondaryOffset50:
    move.l  #PlacementSpawnCycleController_PatternParameterRows_Row3, d7
    bra.opt  PlacementSpawnCycleController_RunConfiguredPatternRow
PlacementSpawnCycleController_RunPatternRow6_SecondaryOffset50:
    move.l  #PlacementSpawnCycleController_PatternParameterRows_Row6, d7
    bra.opt  PlacementSpawnCycleController_RunConfiguredPatternRow
PlacementSpawnCycleController_RunPatternRow2_SecondaryOffset50:
    move.l  #PlacementSpawnCycleController_PatternParameterRows_Row2, d7
    bra.w  PlacementSpawnCycleController_RunConfiguredPatternRow
PlacementSpawnCycleController_RunConfiguredPatternRow:
    move.w  SpawnCycle_SetupPhase.w, d0
    beq.w  PlacementSpawnCycleController_InitializeSpawnTimers
    subq.w  #0x1, SpawnCycle_DurTimer.w
    bpl.opt  PlacementSpawnCycleController_RunConfiguredPatternRow_Update
    addq.w  #RecordHandlerEntrySize, SpawnCycle_Phase(a5)
    rts
PlacementSpawnCycleController_RunConfiguredPatternRow_Update:
    bsr.w  PlacementSpawnCycleController_AdvancePatternTimersByCameraVelocity
    bsr.w  PlacementSpawnCycleController_SpawnPrimaryPatternRecordWhenTimerExpires
    move.w  #0x50, d7
    bsr.w  PlacementSpawnCycleController_SpawnSecondaryPatternRecordWhenTimerExpires
    moveq  #0x0, d7
    bra.w  PlacementSpawnCycleController_SpawnTertiaryPatternRecordWhenTimerExpires

/*
 * Reload the timer addressed by a1 from a RunningRank-indexed interval row,
 * adding a four-bit RandomState jitter so repeated waves do not lock to one
 * cadence.  The rank is already stored as a byte offset for these word rows.
 */
PlacementSpawnCycleController_ReloadTimerFromRankInterval:
    jsr  Random_Next.l
    move.w  RandomState.w, d0
    andi.w  #0xF, d0
    move.w  RunningRank.w, d2
    move.w  (a0, d2.w), d1
    add.w  d1, d0
    move.w  d0, (a1)
    rts

/*
 * Four eight-word interval rows indexed by RunningRank.  The first three rows
 * feed the primary, tertiary and secondary timers respectively; the adjacent
 * fourth row has no reader in this module and remains an evidence-bounded
 * alternate row rather than being assigned a gameplay identity.
 */

PlacementSpawnCycleController_PrimaryTimerIntervalsByRank:
    .2byte  0x0048,0x0040,0x003C,0x0030,0x0028,0x001C,0x0018,0x0014
PlacementSpawnCycleController_TertiaryTimerIntervalsByRank:
    .2byte  0x0050,0x004C,0x0048,0x0040,0x0038,0x001C,0x001A,0x0018
PlacementSpawnCycleController_SecondaryTimerIntervalsByRank:
    .2byte  0x0060,0x005C,0x0054,0x004C,0x0048,0x0044,0x0041,0x003C
PlacementSpawnCycleController_UnreferencedIntervalsByRank:
    .2byte  0x0028,0x0024,0x0020,0x001E,0x001C,0x001A,0x0018,0x0014

PlacementSpawnCycleController_DispatchSceneEventByParameterGroup:
    /* The map stores byte offsets into the four-entry handler table. */
    movea.l  #PlacementSpawnCycleController_SceneEventGroupHandlerOffsets, a0
    move.w  SpawnCycle_Profile(a5), d0
    asr.w  #SpawnCycle_GroupShift, d0
    move.w  (a0, d0.w), d0
    movea.w  d0, a0
    movea.l  PlacementSpawnCycleController_SceneEventDispatchTable(pc, a0.w), a0
    jmp  (a0)

/*
 * Four handlers selected after translating the placement parameter.  Groups
 * 0/1/5-8 convert the trigger in place; group 2 retires it; group 3 also
 * allocates a $03C4 record; group 4 installs Swapping Reg at $C980.
 */

PlacementSpawnCycleController_SceneEventDispatchTable:
    .4byte  PlacementSpawnCycleController_ConvertTriggerToMeleeVariant
    .4byte  PlacementSpawnCycleController_RetireSceneEventTrigger
    .4byte  PlacementSpawnCycleController_RetireTriggerAndInstallSwappingReg
    .4byte  PlacementSpawnCycleController_AllocateSceneCompanionThenConvertTrigger

/*
 * Nine word offsets mapping placement parameter groups to flag handlers.
 */

PlacementSpawnCycleController_SceneEventGroupHandlerOffsets:
    .2byte  SpawnCycle_EvtConvert /* AncientRuinsOpening */
    .2byte  SpawnCycle_EvtConvert /* AncientRuinsMidStage */
    .2byte  SpawnCycle_EvtRetire /* DicePalaceOpening */
    .2byte  SpawnCycle_EvtCompanion /* DicePalaceMidStage */
    .2byte  SpawnCycle_EvtSwapReg /* PostWallReboundDefeat */
    .2byte  SpawnCycle_EvtConvert /* Stage5Opening */
    .2byte  SpawnCycle_EvtConvert /* Stage5MiddleA */
    .2byte  SpawnCycle_EvtConvert /* Stage5MiddleB */
    .2byte  SpawnCycle_EvtConvert /* Stage5Late */

PlacementSpawnCycleController_ConvertTriggerToMeleeVariant:
    /* Replacing the selector and clearing the lifecycle phase enters the melee variant's init path
     * on the next object-pool dispatch. */
    move.w  #ObjectSelector_MeleeGrabEnemyVariant, recType(a5)
    move.w  #SpawnCycle_PhaseInit, SpawnCycle_Phase(a5)
    rts
PlacementSpawnCycleController_RetireSceneEventTrigger:
    /* The object scheduler consumes RecControl_Retire and clears this slot. */
    move.w  #SpawnCycle_RetireCtrl, recRenderState(a5)
    rts
/*
 * PostWallReboundDefeat profile $40 maps to this handler at the scene gate.
 * Consume the trigger and install only Swapping Reg's selector in C980:
 * phase, vitality, body scratch and other fields are not reset here.
 */
PlacementSpawnCycleController_RetireTriggerAndInstallSwappingReg:
    move.w  #SpawnCycle_RetireCtrl, recRenderState(a5)
    move.w  #ObjectSelector_SwappingReg, FixedRecordC980.w
    /* Scene-scratch bit 1 is the local hand-off latch for this event. */
    bset  #SpawnCycle_HandoffBit, SpawnCycle_SceneFlags.w
    rts
PlacementSpawnCycleController_AllocateSceneCompanionThenConvertTrigger:
    /* The shared allocator probes the four-record DE80 sub-pool; a full pool
     * leaves the trigger conversion intact while skipping the companion. */
    movea.w  #SpawnCycle_CompPool, a0
    jsr  FindFreeRecord_CheckCurrentAndNext3.l
    bne.opt  PlacementSpawnCycleController_AllocateSceneCompanionThenConvertTrigger_AfterPoolCheck
    move.w  #ObjectSelector_ConvertedRadialEmitterSetup, recType(a0)
PlacementSpawnCycleController_AllocateSceneCompanionThenConvertTrigger_AfterPoolCheck:
    bra.opt  PlacementSpawnCycleController_ConvertTriggerToMeleeVariant

PlacementSpawnCycleController_DispatchSetupByParameterGroup:
    /* Setup-map entries are byte offsets into the setup-handler table. */
    movea.l  #PlacementSpawnCycleController_SetupGroupHandlerOffsets, a0
    move.w  SpawnCycle_Profile(a5), d0
    asr.w  #SpawnCycle_GroupShift, d0
    move.w  (a0, d0.w), d0
    movea.w  d0, a0
    movea.l  PlacementSpawnCycleController_SetupDispatchTable(pc, a0.w), a0
    jmp  (a0)

/*
 * Four setup-handler pointers.
 */

PlacementSpawnCycleController_SetupDispatchTable:
    .4byte  PlacementSpawnCycleController_FinishSetupWithoutAdditionalWork
    .4byte  PlacementSpawnCycleController_LoadSetupPaletteVariantC
    .4byte  PlacementSpawnCycleController_LoadSetupPaletteVariant8
    .4byte  PlacementSpawnCycleController_InitializeStage5ArticulatedGiantSoldierRecordChain

/*
 * Nine word offsets mapping placement parameter groups to setup handlers.
 * Groups 6 and 7 load only their palette triple. Group 8 initializes the
 * articulated giant Soldier's eleven-record body, loads its palette, and
 * submits its tile stream.
 */

PlacementSpawnCycleController_SetupGroupHandlerOffsets:
    .2byte  SpawnCycle_SetupNone /* AncientRuinsOpening */
    .2byte  SpawnCycle_SetupNone /* AncientRuinsMidStage */
    .2byte  SpawnCycle_SetupNone /* DicePalaceOpening */
    .2byte  SpawnCycle_SetupNone /* DicePalaceMidStage */
    .2byte  SpawnCycle_SetupNone /* PostWallReboundDefeat */
    .2byte  SpawnCycle_SetupNone /* Stage5Opening */
    .2byte  SpawnCycle_SetupPalC /* Stage5MiddleA */
    .2byte  SpawnCycle_SetupPal8 /* Stage5MiddleB */
    .2byte  SpawnCycle_SetupGiant /* Stage5Late */

PlacementSpawnCycleController_SubmitStage5ArticulatedGiantSoldierTileCommand:
    /* CommandStream_Setup consumes the local descriptor and may clobber A5;
     * preserve the controller record pointer across that resource submission. */
    movea.l  #Stage5ArticulatedGiantSoldier_TileSetupCommandStream, a0
    movem.l  a5, -(a7)
    jsr  CommandStream_Setup.l
    movem.l  (a7)+, a5
PlacementSpawnCycleController_FinishSetupWithoutAdditionalWork:
    rts

/*
 * Decode the 64-tile stream at $0F9ADC into VRAM at $0020, then stop.
 */

Stage5ArticulatedGiantSoldier_TileSetupCommandStream:
    .2byte  CommandOpcode_BitstreamToVram
    .4byte  Stage5ArticulatedGiantSoldier_TileBitstream_VRAM0020
    .2byte  0x0020
    .2byte  CommandList_End

PlacementSpawnCycleController_LoadSetupPaletteVariantC:
    moveq  #0xC, d0
    jmp  Palette_LoadPrimaryTripleFromOffsetD0.l
PlacementSpawnCycleController_LoadSetupPaletteVariant8:
    moveq  #0x8, d0
    jmp  Palette_LoadPrimaryTripleFromOffsetD0.l
PlacementSpawnCycleController_InitializeStage5ArticulatedGiantSoldierRecordChain:
    /* Stamp selectors only; root argument WORD zero also clears activation
     * byte +07. Other chain fields survive until the accepted giant handler. */
    movea.w  #Stage5ArticulatedGiantSoldierAnchorRecord, a0
    move.w  #ObjectSelector_Stage5ArticulatedGiantSoldierController, recType(a0)
    move.w  #0x0, recObjectParameter(a0)
    lea.l  ObjectRecordSize(a0), a0
    move.w  #Stage5ArticulatedGiantSoldier_BodySegmentCount-1, d7
PlacementSpawnCycleController_InitializeStage5ArticulatedGiantSoldierBodySegments:
    move.w  #ObjectSelector_Stage5ArticulatedGiantSoldierBodySegment, recType(a0)
    lea.l  ObjectRecordSize(a0), a0
    dbra  d7, PlacementSpawnCycleController_InitializeStage5ArticulatedGiantSoldierBodySegments
    move.w  #ObjectSelector_Stage5ArticulatedGiantSoldierBodySegment, Stage5ArticulatedGiantSoldier_ReservedPlacementSlotA.w
    move.w  #ObjectSelector_Stage5ArticulatedGiantSoldierBodySegment, Stage5ArticulatedGiantSoldier_ReservedPlacementSlotB.w
    moveq  #0x4, d0
    jsr  Palette_LoadPrimaryTripleFromOffsetD0.l
    bra.opt  PlacementSpawnCycleController_SubmitStage5ArticulatedGiantSoldierTileCommand

/*
 * Search eight uncleared records CB00..CDA0, stopping at CE00.
 * @output A0.l first zero-type record, or FFFFCE00 when full
 * @output D0.w zero on success (upper WORD retained); D0.l one on failure
 * @output CCR Z=1 on success, Z=0 on failure; N=V=C=0, X unchanged
 * @trash D0 A0
 * @preserve D1-D7 A1 A2 A3 A4 A5 A6
 * @effect none: no reservation/clear, RNG, queue or hardware write; SP balanced
 */
PlacementSpawnCycleController_FindFreeRecord:
    movea.l  #SpawnCycle_PoolStart, a0
/*
 * Alternate caller-selected start; the first record is probed before end test.
 * @input A0.l readable aligned cursor FFFFC800..FFFFCE00 (inclusive)
 * @output A0.l first zero-type candidate or first next cursor >= FFFFCE00
 * @output D0.w zero on success (upper WORD retained); D0.l one on failure
 * @output CCR Z=1 on success, Z=0 on failure; N=V=C=0, X unchanged
 * @trash D0 A0
 * @preserve D1-D7 A1 A2 A3 A4 A5 A6
 * @effect none: no reservation/clear, RNG, queue or hardware write; SP balanced
 * @note CE00 input is still probed: empty succeeds there, occupied fails at CE60.
 */
PlacementSpawnCycleController_FindFreeRecordFromPoolCursor:
    move.w  recType(a0), d0
    beq.opt  PlacementSpawnCycleController_FindFreeRecord_Return
    lea.l  ObjectRecordSize(a0), a0
    cmpa.w  #SpawnCycle_PoolEnd, a0
    bmi.opt  PlacementSpawnCycleController_FindFreeRecordFromPoolCursor
    moveq  #0x1, d0
PlacementSpawnCycleController_FindFreeRecord_Return:
    rts
PlacementSpawnCycleController_CheckPlayersPastSecondarySpawnGate:
    /* N from CMP(X-$B0) rejects an active player; BTST changes only Z.
     * With no active players N survives the positive interval reload. Keep
     * subtraction-N overflow behavior, not a signed/unsigned relational test. */
    btst  #ActivePlayer1Bit, ActivePlayerMask.w
    beq.opt  PlacementSpawnCycleController_CheckSecondPlayerPastSecondarySpawnGate
    cmpi.w  #0xB0, Player1ScreenX.w
    bmi.opt  PlacementSpawnCycleController_CheckPlayersPastSecondarySpawnGate_Return
PlacementSpawnCycleController_CheckSecondPlayerPastSecondarySpawnGate:
    btst  #ActivePlayer2Bit, ActivePlayerMask.w
    beq.opt  PlacementSpawnCycleController_CheckPlayersPastSecondarySpawnGate_Return
    cmpi.w  #0xB0, Player2ScreenX.w
PlacementSpawnCycleController_CheckPlayersPastSecondarySpawnGate_Return:
    rts

PlacementSpawnCycleController_InitializeSpawnTimers:
    /* Arm a 0xE0..0x1DF pattern duration, then seed the three scroll-adjusted
     * intervals from the running-rank rows and mark the setup phase armed.
     * Duration/column sample the existing PRNG high WORD. Only the three interval
     * reloads draw, in primary -> tertiary -> secondary order. No birth here. */
    move.w  RandomState.w, d0
    andi.w  #0xFF, d0
    addi.w  #0xE0, d0
    move.w  d0, SpawnCycle_DurTimer.w
    addq.w  #SpawnCycle_Armed, SpawnCycle_SetupPhase.w
    movea.l  #PlacementSpawnCycleController_PrimaryTimerIntervalsByRank, a0
    movea.w  #SpawnCycle_PriTimer, a1
    bsr.w  PlacementSpawnCycleController_ReloadTimerFromRankInterval
    movea.l  #PlacementSpawnCycleController_TertiaryTimerIntervalsByRank, a0
    movea.w  #SpawnCycle_TertTimer, a1
    bsr.w  PlacementSpawnCycleController_ReloadTimerFromRankInterval
    movea.l  #PlacementSpawnCycleController_SecondaryTimerIntervalsByRank, a0
    movea.w  #SpawnCycle_SecTimer, a1
    bra.w  PlacementSpawnCycleController_ReloadTimerFromRankInterval

/*
 * Subtract integer MapCamera Plane-A VX + 1, with WORD wrap and no clamp.
 * Stationary VX still advances; VX=-1 freezes, VX<-1 can extend intervals.
 */
PlacementSpawnCycleController_AdvancePatternTimersByCameraVelocity:
    move.w  MapCamera_PlaneA_VelocityX.w, d0
    addq.w  #0x1, d0
    sub.w  d0, SpawnCycle_PriTimer.w
    sub.w  d0, SpawnCycle_TertTimer.w
    sub.w  d0, SpawnCycle_SecTimer.w
    rts
/* Reload before allocation; a full pool consumes the interval. Birth writes
 * type, integer X and the eight-byte Soldier variant offset only. */
PlacementSpawnCycleController_SpawnPrimaryPatternRecordWhenTimerExpires:
    tst.w  SpawnCycle_PriTimer.w
    bpl.opt  PlacementSpawnCycleController_SpawnPrimaryPatternRecordWhenTimerExpires_Return
    movea.l  #PlacementSpawnCycleController_PrimaryTimerIntervalsByRank, a0
    movea.w  #SpawnCycle_PriTimer, a1
    bsr.w  PlacementSpawnCycleController_ReloadTimerFromRankInterval
    bsr.w  PlacementSpawnCycleController_FindFreeRecord
    bne.opt  PlacementSpawnCycleController_SpawnPrimaryPatternRecordWhenTimerExpires_Return
PlacementSpawnCycleController_InitializePrimaryPatternRecord:
    move.w  #0x1C0, recScreenX(a0)
    move.w  #ObjectSelector_MeleeGrabEnemy, recType(a0)
    movea.l  d7, a1
    move.w  RandomState.w, d0
    andi.w  #0x6, d0
    move.w  (a1, d0.w), recObjectParameter(a0)
PlacementSpawnCycleController_SpawnPrimaryPatternRecordWhenTimerExpires_Return:
    rts
PlacementSpawnCycleController_SpawnDedicatedPrimaryPatternRecordWhenTimerExpires:
    tst.w  SpawnCycle_PriTimer.w
    bpl.opt  PlacementSpawnCycleController_SpawnDedicatedPrimaryPatternRecordWhenTimerExpires_Return
    movea.l  #PlacementSpawnCycleController_PrimaryTimerIntervalsByRank, a0
    movea.w  #SpawnCycle_PriTimer, a1
    bsr.w  PlacementSpawnCycleController_ReloadTimerFromRankInterval
    movea.l  #SpawnCycle_PriPool, a0
    bsr.w  PlacementSpawnCycleController_FindFreeRecordFromPoolCursor
    beq.opt  PlacementSpawnCycleController_InitializePrimaryPatternRecord
PlacementSpawnCycleController_SpawnDedicatedPrimaryPatternRecordWhenTimerExpires_Return:
    rts
/* Reload before player gate and allocation. Rejection still consumes the
 * draw/interval; birth writes only type, integer X and Soldier variant offset. */
PlacementSpawnCycleController_SpawnSecondaryPatternRecordWhenTimerExpires:
    tst.w  SpawnCycle_SecTimer.w
    bpl.opt  PlacementSpawnCycleController_SpawnSecondaryPatternRecordWhenTimerExpires_Return
    movea.l  #PlacementSpawnCycleController_SecondaryTimerIntervalsByRank, a0
    movea.w  #SpawnCycle_SecTimer, a1
    bsr.w  PlacementSpawnCycleController_ReloadTimerFromRankInterval
    bsr.w  PlacementSpawnCycleController_CheckPlayersPastSecondarySpawnGate
    bmi.opt  PlacementSpawnCycleController_SpawnSecondaryPatternRecordWhenTimerExpires_Return
    movea.l  #SpawnCycle_SecPool, a0
    bsr.w  PlacementSpawnCycleController_FindFreeRecordFromPoolCursor
    bne.opt  PlacementSpawnCycleController_SpawnSecondaryPatternRecordWhenTimerExpires_Return
    move.w  #0x80, recScreenX(a0)
    move.w  #ObjectSelector_MeleeGrabEnemy, recType(a0)
    move.w  d7, recObjectParameter(a0)
PlacementSpawnCycleController_SpawnSecondaryPatternRecordWhenTimerExpires_Return:
    rts
/* This birth writes only type and +06 dispatch offset (zero on these routes).
 * The oscillating handler owns XY/presentation install; retained +04 still matters. */
PlacementSpawnCycleController_SpawnTertiaryPatternRecordWhenTimerExpires:
    tst.w  SpawnCycle_TertTimer.w
    bpl.opt  PlacementSpawnCycleController_SpawnTertiaryPatternRecordWhenTimerExpires_Return
    movea.l  #PlacementSpawnCycleController_TertiaryTimerIntervalsByRank, a0
    movea.w  #SpawnCycle_TertTimer, a1
    bsr.w  PlacementSpawnCycleController_ReloadTimerFromRankInterval
    bsr.w  PlacementSpawnCycleController_FindFreeRecord
    bne.opt  PlacementSpawnCycleController_SpawnTertiaryPatternRecordWhenTimerExpires_Return
    move.w  #ObjectSelector_OscillatingSpawnController, recType(a0)
    move.w  d7, recObjectParameter(a0)
PlacementSpawnCycleController_SpawnTertiaryPatternRecordWhenTimerExpires_Return:
    rts

/*
 * Seven four-word placement rows selected by the pattern entry points.  A
 * primary $0048 spawn chooses an eight-byte variant-descriptor offset with the
 * PRNG & 6 byte-index mask; repeated words retain their selection weight.
 * The secondary $0048 and tertiary $0088 spawns use
 * the fixed values loaded into D7 by their pattern entry point.  Rows 0-4 and
 * 6 are reached by the dispatch table; row 5 is retained as adjacent data
 * without a known source reader.
 */

PlacementSpawnCycleController_PatternParameterRows_Row0:
    .2byte  0x0000,0x0008,0x0010,0x0060
PlacementSpawnCycleController_PatternParameterRows_Row1:
    .2byte  0x0080,0x0018,0x0068,0x0010
PlacementSpawnCycleController_PatternParameterRows_Row2:
    .2byte  0x0000,0x0008,0x0068,0x0018
PlacementSpawnCycleController_PatternParameterRows_Row3:
    .2byte  0x0048,0x0070,0x0070,0x0060
PlacementSpawnCycleController_PatternParameterRows_Row4:
    .2byte  0x0090,0x0078,0x0050,0x0090
PlacementSpawnCycleController_UnreferencedPrimaryVariantChoices:
    .2byte  0x0048,0x0058,0x0010,0x0010
PlacementSpawnCycleController_PatternParameterRows_Row6:
    .2byte  0x0048,0x0070,0x0070,0x0060
