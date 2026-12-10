/* MODULE OWNERSHIP */
/* @module dice_palace_board_controller $040AD8 $0413F4 */
/* @region m68k_code dice_palace_board_phase_dispatch $040AD8 $040AE2 */
/* @region pointer_table dice_palace_board_phase_table $040AE2 $040B2E */
/* @region m68k_code dice_palace_board_phase_handlers $040B2E $0410E2 */
/* @region structured_data dice_palace_board_initial_entries $0410E2 $041108 */
/* @region m68k_code dice_palace_encounter_scene_setup $041108 $04116E */
/* @region structured_data dice_palace_encounter_camera_data $04116E $04120E */
/* @region m68k_code dice_palace_encounter_player_setup $04120E $04128A */
/* @region structured_data dice_palace_encounter_player_spawns $04128A $0412CA */
/* @region m68k_code dice_palace_encounter_transition_effects $0412CA $0413F4 */
/* @external AuxiliaryRecordPools_Clear $002D50 */
/* @external AppearanceScript_FontSparkleLoop $05668C */
/* @external BannerMessageList_DicePalaceWelcome $0399C4 */
/* @external BannerText_ByeBye $03A411 */
/* @external BannerText_FinalFight $03A41D */
/* @external BannerText_HappyItemRoom $03A3FF */
/* @external BannerText_LetsFight $03A3EF */
/* @external DicePalaceEncounter_LoadResourceCommands $0413F4 */
/* @external CosineTable $0297FC */
/* @external FindFreeRecord_D400 $055FC0 */
/* @external PlayerIcon_DefaultAnimation $0E21B4 */
/* @external PaletteFade_Step $0036A4 */
/* @external DicePalaceBoard_ByeByeDepartureAnimation $0E21E4 */
/* @external DicePalaceBoard_ActiveMarkerTravelAnimation $0E2228 */
/* @external DicePalaceBoard_TransitionMarkerAnimation $0E224E */
/* @external PlayerSelect_PlaceActivePlayerRecords $00F070 */
/* @external PlayerSelect_PlacePlayer0Record $00F074 */
/* @external PlayerSelect_PlacePlayer1Record $00F098 */
/* @external RetireNonmatchingRecordsInAllPools $02A0E0 */
/* @external SceneCamera_InitializeCoordinateQuartet $008EE8 */
/* @external SceneMap_ExpandPlaneAVisibleArea $00A6B2 */
/* @external SceneMap_ExpandPlaneBVisibleArea $00A6C8 */
/* @external SineTable $02977C */
/* @external SoundCommandQueue_Enqueue $003196 */
/* @external DicePalaceBoard_AdvanceActiveMarker $041C8A */
/* @external DicePalaceBoard_AdvanceScroll $041B4E */
/* @external DicePalaceTransition_BuildHScroll $041A68 */
/* @external DicePalaceBoard_ClearActivePlayerSlot $041F04 */
/* @external DicePalaceTransition_ClearNarrowScroll $041B26 */
/* @external DicePalaceTransition_ClearWideScroll $041B1C */
/* @external DicePalaceBoard_CommitActivePlayerSlot $041E4A */
/* @external DicePalaceBoard_MoveInactiveMarkerTowardSlot $041CBE */
/* @external DicePalaceTurn_InitializeController $041C1E */
/* @external DicePalaceEncounter_LoadPalette $041612 */
/* @external DicePalaceBoard_UpdateBackdropColor $041B6E */
/* @external DicePalaceBoard_MoveActiveMarkerToTarget $041D32 */
/* @external DicePalaceEncounter_RequestMusic $041A34 */
/* @external DicePalaceTurn_SelectNextPlayerPrompt $041DBC */
/* @external DicePalaceBoard_SeparateOverlappingMarkers $041D02 */
/* @external DicePalaceBoard_SpawnPlayerMarkers $041B96 */
/* @external DicePalaceEncounter_InstallController $041A04 */
/* @external DicePalaceBoard_StampPlayerNameplates $041E90 */
/* @external DicePalaceEncounter_StartBanner $04194A */
/* END MODULE OWNERSHIP */
/*
 * Dice Palace board and encounter transitions ($0260, fixed C980).
 * Ready die results spend one/two/three board entries. Landing flags select a
 * repeat turn, departure/reset or encounter; encounter 5 ends travel early.
 * The shared even encounter offset selects resource, camera, palette, banner,
 * music, player placement and controller tables. Completion returns through
 * ReturnToBoard at phase $48; index zero reloads the board at phase $20.
 * Mutable board slots and partial fixed-record rebuilds survive encounter play.
 * Native board/camera/spawn tables are local; setup owns marker and wipe services.
 */

    .section .rom.dice_palace_board_controller,"ax",@progbits

    .global DicePalaceBoardController_Update
    .global DicePalaceBoard_ClearEncounterRecords

    .extern AuxiliaryRecordPools_Clear
    .extern AppearanceScript_FontSparkleLoop
    .extern BannerMessageList_DicePalaceWelcome
    .extern BannerText_ByeBye
    .extern BannerText_FinalFight
    .extern BannerText_HappyItemRoom
    .extern BannerText_LetsFight
    .extern DicePalaceEncounter_LoadResourceCommands
    .extern CosineTable
    .extern FindFreeRecord_D400
    .extern PlayerIcon_DefaultAnimation
    .extern PaletteFade_Step
    .extern DicePalaceBoard_ByeByeDepartureAnimation
    .extern DicePalaceBoard_ActiveMarkerTravelAnimation
    .extern DicePalaceBoard_TransitionMarkerAnimation
    .extern PlayerSelect_PlaceActivePlayerRecords
    .extern PlayerSelect_PlacePlayer0Record
    .extern PlayerSelect_PlacePlayer1Record
    .extern RetireNonmatchingRecordsInAllPools
    .extern SceneCamera_InitializeCoordinateQuartet
    .extern SceneMap_ExpandPlaneAVisibleArea
    .extern SceneMap_ExpandPlaneBVisibleArea
    .extern SineTable
    .extern SoundCommandQueue_Enqueue
    .extern DicePalaceBoard_AdvanceActiveMarker
    .extern DicePalaceBoard_AdvanceScroll
    .extern DicePalaceTransition_BuildHScroll
    .extern DicePalaceBoard_ClearActivePlayerSlot
    .extern DicePalaceTransition_ClearNarrowScroll
    .extern DicePalaceTransition_ClearWideScroll
    .extern DicePalaceBoard_CommitActivePlayerSlot
    .extern DicePalaceBoard_MoveInactiveMarkerTowardSlot
    .extern DicePalaceTurn_InitializeController
    .extern DicePalaceEncounter_LoadPalette
    .extern DicePalaceBoard_UpdateBackdropColor
    .extern DicePalaceBoard_MoveActiveMarkerToTarget
    .extern DicePalaceEncounter_RequestMusic
    .extern DicePalaceTurn_SelectNextPlayerPrompt
    .extern DicePalaceBoard_SeparateOverlappingMarkers
    .extern DicePalaceBoard_SpawnPlayerMarkers
    .extern DicePalaceEncounter_InstallController
    .extern DicePalaceBoard_StampPlayerNameplates
    .extern DicePalaceEncounter_StartBanner

    .include "../../gnu/shared_routines.inc"
    .include "../../gnu/hardware/vdp.inc"
    .include "../../gnu/game_ram.inc"
    .include "../../gnu/objects/record_fields.inc"
    .include "../../gnu/objects/render_fields.inc"
    .include "../../gnu/objects/collision_fields.inc"
    .include "../../gnu/objects/appearance_record_fields.inc"
    .include "../../gnu/objects/selectors.inc"
    .include "../../gnu/stages/dice_palace.inc"
    .include "../../gnu/banner_modes.inc"
    .include "../../gnu/sound/sound_control.inc"

    .equ DiceResult_None, 0x0
    .equ PaletteFade_Normal, 0
    .equ PaletteFade_MaxWhite, 8
    .equ PaletteFade_MaxBlack, -8
    .equ DiceEncounter_Board, 0x0


/*
 * @input A5.l fixed Dice Palace controller record at C980
 * Unchecked phase $00..$48 in steps of four; encounter offset $00..$1E even.
 * Marker references are DE80/DEE0; board slots are even offsets into the
 * 19-cell mutable array, retaining a final encounter-5 terminator.
 * Entry $00 requires loaded interior resources, zero lifecycle phase and valid
 * player selection. $28 reloads camera/map only, using retained resources;
 * $3C replaces resources first. Direct uploads require supervisor/VDP cache
 * and valid map indices; Z80 bus waits are unbounded. No DMA queue submission.
 * @trash D0 D1 D2 D3 D4 D5 D6 D7 A0 A1 A2 A3 A4
 * @effect dispatches one board/transition phase; phase handlers update global
 *         board scratch, markers, palette/scroll effects, and encounter setup
 * A5/A6 preserved, SP balanced, CCR internal. Scene setup owns command/VDP
 * work; most other phases write RAM and sound/palette requests only.
 * @evidence Confirmed
 */
DicePalaceBoardController_Update:
    movea.w  dicePalaceBoardPhase(a5), a0
    movea.l  DicePalaceBoard_ControllerPhaseTable(pc, a0.w), a0
    jmp  (a0)
DicePalaceBoard_ControllerPhaseTable:
    .4byte  DicePalaceBoard_InitializeBoard /* phase $00 */
    .4byte  DicePalaceBoard_StartBoardScroll /* phase $04 */
    .4byte  DicePalaceBoard_WaitForOpeningBanner /* phase $08 */
    .4byte  DicePalaceBoard_WaitForDieRoll /* phase $0C */
    .4byte  DicePalaceBoard_ArmMarkerMovement /* phase $10 */
    .4byte  DicePalaceBoard_WaitBeforeMovement /* phase $14 */
    .4byte  DicePalaceBoard_MoveMarkerAndResolveLanding /* phase $18 */
    .4byte  DicePalaceBoard_RestartTurnPrompt /* phase $1C */
    .4byte  DicePalaceBoard_ResumeBoardAfterEncounter /* phase $20 */
    .4byte  DicePalaceBoard_BeginSpecialTileFade /* phase $24 */
    .4byte  DicePalaceBoard_CommitBoardSlot /* phase $28 */
    .4byte  DicePalaceBoard_MoveMarkerToTarget /* phase $2C */
    .4byte  DicePalaceBoard_FadeInBoard /* phase $30 */
    .4byte  DicePalaceBoard_PrepareEncounterTransition /* phase $34 */
    .4byte  DicePalaceBoard_FadeOutBoard /* phase $38 */
    .4byte  DicePalaceBoard_LoadEncounterScene /* phase $3C */
    .4byte  DicePalaceBoard_WaitForEncounterStart /* phase $40 */
    .4byte  DicePalaceBoard_FinishEncounterTransition /* phase $44 */
    .4byte  DicePalaceBoard_PrepareEncounterTransition /* phase $48 */

/* Interior entry: retire subordinate records, reset board scratch/slots,
 * restore board palette and place the selected active player. No resource
 * reload or camera setup here; the stage loader supplies those beforehand. */
DicePalaceBoard_InitializeBoard:
    bsr.w  DicePalaceBoard_ClearEncounterRecords
    bsr.w  DicePalaceBoard_InitializeBoardPhaseData
    bsr.w  DicePalaceEncounter_LoadPalette
    bsr.w  DicePalaceEncounter_PlaceActivePlayer
    bsr.w  DicePalaceTransition_ClearWideScroll
    addq.w  #0x4, dicePalaceBoardPhase(a5)
    move.w  #BannerMode_BeginMessage, BannerMode.w
    move.l  #BannerMessageList_DicePalaceWelcome, BannerMessageListCursor.w
    rts
/* No source-rooted caller; retain this two-slot advance as a bounded helper. */
DicePalaceBoard_AdvanceBoardPhaseByTwoSlots:
    addq.w  #0x8, dicePalaceBoardPhase(a5)
    rts
DicePalaceBoard_StartBoardScroll:
    addq.w  #0x4, dicePalaceBoardPhase(a5)
    bsr.w  DicePalaceBoard_AdvanceScroll
    rts
DicePalaceBoard_WaitForOpeningBanner:
    cmpi.w  #BannerMode_Idle, BannerMode.w
    bne.ps  DicePalaceBoard_WaitForOpeningBanner_UpdateBoardEffects
    addq.w  #0x4, dicePalaceBoardPhase(a5)
    bsr.w  DicePalaceBoard_SpawnPlayerMarkers
DicePalaceBoard_WaitForOpeningBanner_UpdateBoardEffects:
    bsr.w  DicePalaceBoard_UpdateBackdropColor
    bra.w  DicePalaceBoard_AdvanceScroll
DicePalaceBoard_WaitForDieRoll:
    btst  #DicePalaceDieResultReadyBit, DicePalaceDieResult.w
    beq.ps  DicePalaceBoard_WaitForDieRoll_UpdateBoardEffects
    addq.w  #0x4, dicePalaceBoardPhase(a5)
DicePalaceBoard_WaitForDieRoll_UpdateBoardEffects:
    bsr.w  DicePalaceBoard_SeparateOverlappingMarkers
    bsr.w  DicePalaceBoard_UpdateBackdropColor
    bra.w  DicePalaceBoard_AdvanceScroll
DicePalaceBoard_ArmMarkerMovement:
    bsr.w  DicePalaceBoard_UpdateBackdropColor
    bsr.w  DicePalaceBoard_AdvanceScroll
    addq.w  #0x4, dicePalaceBoardPhase(a5)
    move.w  #0x20, dicePalaceBoardPhaseTimer(a5)
    bclr  #DicePalaceDieResultReadyBit, DicePalaceDieResult.w
    movea.w  DicePalaceActiveMarkerRecord.w, a0
    move.l  #DicePalaceBoard_ActiveMarkerTravelAnimation, recMappingFrame(a0)
    move.w  #0x0, recWordMappingTimer(a0)
    move.w  DicePalaceDieResult.w, DicePalaceRemainingMoves.w
    rts
DicePalaceBoard_WaitBeforeMovement:
    bsr.w  DicePalaceBoard_UpdateBackdropColor
    bsr.w  DicePalaceBoard_AdvanceScroll
    subq.w  #0x1, dicePalaceBoardPhaseTimer(a5)
    bpl.ps  DicePalaceBoard_WaitBeforeMovement_Return
    addq.w  #0x4, dicePalaceBoardPhase(a5)
    movea.w  DicePalaceActiveMarkerRecord.w, a0
    bsr.w  DicePalaceBoard_AdvanceActiveMarker
DicePalaceBoard_WaitBeforeMovement_Return:
    rts

/*
 * Final Fight preempts the move budget. Otherwise landing subtracts two from
 * the 0/2/4 budget: a nonnegative result returns to the delay before advancing.
 * On expiry commit takes precedence over departure, then ordinary encounter.
 * Only encounter landings arm player latches; all terminal landings save slot.
 */
DicePalaceBoard_MoveMarkerAndResolveLanding:
    bsr.w  DicePalaceBoard_UpdateBackdropColor
    bsr.w  DicePalaceBoard_AdvanceScroll
    bsr.w  DicePalaceBoard_MoveInactiveMarkerTowardSlot
    movea.w  DicePalaceActiveMarkerRecord.w, a0
    bsr.w  DicePalaceBoard_MoveActiveMarkerToTarget
    bne.w  DicePalaceBoard_MoveMarkerAndResolveLanding_Return
    move.b  #0xd0, d0
    jsr  SoundCommandQueue_Enqueue.l
    movea.w  #DicePalaceBoardEntries, a1
    move.w  dicePalaceMarkerBoardSlot(a0), d0
    move.w  (a1, d0.w), d1
    move.w  d1, d2
    andi.w  #DicePalaceBoardEntry_EncounterMask, d1
    cmpi.w  #DicePalaceBoardEntry_FinalFight, d1
    beq.ps  DicePalaceBoard_MoveMarkerAndResolveLanding_SelectFinalFightMessage
    subq.w  #0x2, DicePalaceRemainingMoves.w
    bmi.ps  DicePalaceBoard_MoveMarkerAndResolveLanding_ResolveBoardEntryFlags
    subq.w  #0x4, dicePalaceBoardPhase(a5)
    move.w  #0x20, dicePalaceBoardPhaseTimer(a5)
    rts
DicePalaceBoard_MoveMarkerAndResolveLanding_ResolveBoardEntryFlags:
    btst  #DicePalaceBoardEntry_CommitBit, d2
    bne.w  DicePalaceBoard_MoveMarkerAndResolveLanding_CommitSpecialTile
    btst  #DicePalaceBoardEntry_DepartureBit, d2
    bne.ps  DicePalaceBoard_MoveMarkerAndResolveLanding_BeginAlternateLandingMessage
    andi.w  #DicePalaceBoardEntry_EncounterMask, d2
    cmpi.w  #0x6, d2
    bne.ps  DicePalaceBoard_MoveMarkerAndResolveLanding_SelectFightMessage
    move.l  #BannerText_HappyItemRoom, BannerMessageListCursor.w
    bra.ps  DicePalaceBoard_MoveMarkerAndResolveLanding_BeginEncounterMessage
DicePalaceBoard_MoveMarkerAndResolveLanding_SelectFightMessage:
    move.l  #BannerText_LetsFight, BannerMessageListCursor.w
    bra.ps  DicePalaceBoard_MoveMarkerAndResolveLanding_BeginEncounterMessage
DicePalaceBoard_MoveMarkerAndResolveLanding_SelectFinalFightMessage:
    andi.w  #DicePalaceBoardEntry_EncounterMask, d2
    move.l  #BannerText_FinalFight, BannerMessageListCursor.w
DicePalaceBoard_MoveMarkerAndResolveLanding_BeginEncounterMessage:
    move.w  #BannerMode_ShowUntilTimeout, BannerMode.w
    move.w  #0x80, BannerTimer.w
    move.w  #BannerTiming_Blink, BannerTimingMask.w
    asl.w  #0x1, d2
    move.w  d2, dicePalaceEncounterIndex(a5)
    move.w  #DicePalaceBoard_Phase_PrepareEncounterEntry, dicePalaceBoardPhase(a5)
    movea.w  DicePalaceActiveMarkerRecord.w, a0
    move.l  #PlayerIcon_DefaultAnimation, recMappingFrame(a0)
    move.w  #0x0, recWordMappingTimer(a0)
/* Encounter landings arm the shared player transition latch before the board
 * leaves the marker record and enters the encounter wipe. Phase $20 clears
 * this bit pair after the selected encounter returns and markers are restored;
 * only bit 7 is identified, while the other player-word bits remain private.
 */
    bset  #PlayerEncounterTransitionLatchBit, Player1EncounterTransitionField.w
    bset  #PlayerEncounterTransitionLatchBit, Player2EncounterTransitionField.w
DicePalaceBoard_MoveMarkerAndResolveLanding_StoreActivePlayerBoardSlot:
    cmpa.w  #DicePalacePlayer1MarkerRecord, a0
    bne.ps  DicePalaceBoard_MoveMarkerAndResolveLanding_StorePlayer2BoardSlot
    move.w  dicePalaceMarkerBoardSlot(a0), DicePalacePlayer1BoardSlot.w
    rts
DicePalaceBoard_MoveMarkerAndResolveLanding_StorePlayer2BoardSlot:
    move.w  dicePalaceMarkerBoardSlot(a0), DicePalacePlayer2BoardSlot.w
    rts
DicePalaceBoard_MoveMarkerAndResolveLanding_BeginAlternateLandingMessage:
    move.w  #DicePalaceBoard_Phase_BeginSpecialTileFade, dicePalaceBoardPhase(a5)
    move.l  #BannerText_ByeBye, BannerMessageListCursor.w
    move.w  #BannerMode_ShowUntilTimeout, BannerMode.w
    move.w  #0x80, BannerTimer.w
    move.w  #BannerTiming_Blink, BannerTimingMask.w
    move.l  #DicePalaceBoard_ByeByeDepartureAnimation, recMappingFrame(a0)
    clr.w  recWordMappingTimer(a0)
    bra.ps  DicePalaceBoard_MoveMarkerAndResolveLanding_StoreActivePlayerBoardSlot
DicePalaceBoard_MoveMarkerAndResolveLanding_CommitSpecialTile:
    addq.w  #0x4, dicePalaceBoardPhase(a5)
    move.l  #PlayerIcon_DefaultAnimation, recMappingFrame(a0)
    clr.w  recWordMappingTimer(a0)
    cmpa.w  #DicePalacePlayer1MarkerRecord, a0
    bne.ps  DicePalaceBoard_MoveMarkerAndResolveLanding_CommitPlayer2SpecialTile
    move.w  dicePalaceMarkerBoardSlot(a0), DicePalacePlayer1BoardSlot.w
    move.w  #0x5, DicePalaceTurnPrompt.w
    rts
DicePalaceBoard_MoveMarkerAndResolveLanding_CommitPlayer2SpecialTile:
    move.w  dicePalaceMarkerBoardSlot(a0), DicePalacePlayer2BoardSlot.w
    move.w  #0x6, DicePalaceTurnPrompt.w
DicePalaceBoard_MoveMarkerAndResolveLanding_Return:
    rts
DicePalaceBoard_RestartTurnPrompt:
    bsr.w  DicePalaceBoard_UpdateBackdropColor
    bsr.w  DicePalaceBoard_AdvanceScroll
    move.w  #DicePalaceBoard_Phase_WaitForDieRoll, dicePalaceBoardPhase(a5)
    move.w  #DiceResult_None, DicePalaceDieResult.w
    move.w  #0x0, DicePalaceRemainingMoves.w
    bsr.w  DicePalaceTurn_InitializeController
    rts
DicePalaceBoard_ResumeBoardAfterEncounter:
    bsr.w  DicePalaceTransition_ClearWideScroll
    move.w  #DicePalaceBoard_Phase_WaitForDieRoll, dicePalaceBoardPhase(a5)
    move.w  #DiceResult_None, DicePalaceDieResult.w
    move.w  #0x0, DicePalaceRemainingMoves.w
    bsr.w  DicePalaceTurn_SelectNextPlayerPrompt
    bsr.w  DicePalaceBoard_SpawnPlayerMarkers
    bclr  #PlayerEncounterTransitionLatchBit, Player1EncounterTransitionField.w
    bclr  #PlayerEncounterTransitionLatchBit, Player2EncounterTransitionField.w
    rts
DicePalaceBoard_BeginSpecialTileFade:
    /* Departure: retire die and hide the other marker at integer Y=0.
       Retained marker fractions/motion are not reset here. */
    bsr.w  DicePalaceBoard_AdvanceScroll
    addq.w  #0x4, dicePalaceBoardPhase(a5)
    move.w  #0x80, dicePalaceBoardPhaseTimer(a5)
    move.w  #PaletteFade_Normal, PaletteEffectLine0Value.w
    move.w  #PaletteFade_Normal, PaletteEffectLine1Value.w
    move.w  #PaletteFade_Normal, PaletteEffectLine2Value.w
    move.w  #PaletteFade_Normal, PaletteEffectLine3Value.w
    move.w  #RecControl_Retire, DicePalaceTurnControllerRenderState.w
    cmpi.w  #DicePalacePlayer1MarkerRecord, DicePalaceActiveMarkerRecord.w
    beq.ps  DicePalaceBoard_BeginSpecialTileFade_ClearInactiveMarkerOffset
    move.w  #0x0, DicePalacePlayer1MarkerY.w
    rts
DicePalaceBoard_BeginSpecialTileFade_ClearInactiveMarkerOffset:
    move.w  #0x0, DicePalacePlayer2MarkerY.w
    rts
/* Departure delay: decrement the WORD every call; fade lines 0/1 only on even
 * frames while line 1 is at least -7 (N-only comparison). Underflow commits
 * first, stamps cleared cells through board index zero, then uploads both maps.
 * Resources and camera velocities/origins survive; flash colors are forced
 * after fade. Starting timer $80 reaches underflow on the 129th call. */
DicePalaceBoard_CommitBoardSlot:
    bsr.w  DicePalaceBoard_AdvanceScroll
    move.w  SceneFrameCounter.w, d0
    andi.w  #0x1, d0
    bne.ps  DicePalaceBoard_CommitBoardSlot_UpdateFade
    move.w  PaletteEffectLine1Value.w, d0
    cmpi.w  #0xfff9, d0
    bmi.ps  DicePalaceBoard_CommitBoardSlot_UpdateFade
    subq.w  #0x1, PaletteEffectLine0Value.w
    subq.w  #0x1, PaletteEffectLine1Value.w
DicePalaceBoard_CommitBoardSlot_UpdateFade:
    subq.w  #0x1, dicePalaceBoardPhaseTimer(a5)
    bpl.ps  DicePalaceBoard_CommitBoardSlot_ApplyFade
    bsr.w  DicePalaceBoard_CommitActivePlayerSlot
    bsr.w  DicePalaceEncounter_ConfigureCamera
    addq.w  #0x4, dicePalaceBoardPhase(a5)
    move.w  #0xb0, DicePalaceMarkerTargetX.w
    move.w  #0xd0, DicePalaceMarkerTargetY.w
    movea.w  DicePalaceActiveMarkerRecord.w, a0
    move.l  #DicePalaceBoard_TransitionMarkerAnimation, recMappingFrame(a0)
    move.w  #0x0, recWordMappingTimer(a0)
DicePalaceBoard_CommitBoardSlot_ApplyFade:
    jsr  PaletteFade_Step.l
    move.w  #0xeee, DicePalaceTransitionFlashColor.w
    move.w  #0xeee, DicePalaceTransitionTargetFlashColor.w
    rts
DicePalaceBoard_MoveMarkerToTarget:
    movea.w  DicePalaceActiveMarkerRecord.w, a0
    bsr.w  DicePalaceBoard_MoveActiveMarkerToTarget
    bne.ps  DicePalaceBoard_MoveMarkerToTarget_Return
    addq.w  #0x4, dicePalaceBoardPhase(a5)
    move.l  #PlayerIcon_DefaultAnimation, recMappingFrame(a0)
    move.w  #0x0, recWordMappingTimer(a0)
DicePalaceBoard_MoveMarkerToTarget_Return:
    rts
DicePalaceBoard_FadeInBoard:
    bsr.w  DicePalaceBoard_AdvanceScroll
    move.w  SceneFrameCounter.w, d0
    andi.w  #0x1, d0
    bne.ps  DicePalaceBoard_FadeInBoard_ApplyFade
    addq.w  #0x1, PaletteEffectLine0Value.w
    addq.w  #0x1, PaletteEffectLine1Value.w
    bmi.ps  DicePalaceBoard_FadeInBoard_ApplyFade
    move.w  #DiceResult_None, DicePalaceDieResult.w
    move.w  #0x0, DicePalaceRemainingMoves.w
    move.w  #DicePalaceBoard_Phase_WaitForDieRoll, dicePalaceBoardPhase(a5)
    bsr.w  DicePalaceTurn_SelectNextPlayerPrompt
    bsr.w  DicePalaceBoard_ClearActivePlayerSlot
    bsr.w  DicePalaceBoard_SpawnPlayerMarkers
DicePalaceBoard_FadeInBoard_ApplyFade:
    jmp  PaletteFade_Step.l

/*
 * Shared pre-encounter entry. Phase $48 deliberately aliases this phase so an
 * encounter can return through selector $0260 without duplicating setup.
 * Clears only $BFC0..$C73F auxiliary scratch. Phase $34 always spawns effects;
 * phase $48 requires positive active-player vitality. Other root fields survive.
 */
DicePalaceBoard_PrepareEncounterTransition:
    clr.w  (SceneWorkspace8000+0x80).w
    jsr  AuxiliaryRecordPools_Clear.l
    bsr.w  DicePalaceEncounter_SpawnTransitionEffectsIfNeeded
    move.w  #DicePalaceBoard_Phase_FadeOutBoard, dicePalaceBoardPhase(a5)
    move.w  #0x80, dicePalaceTransitionTimer(a5)
    move.w  #PaletteFade_Normal, PaletteEffectLine0Value.w
    move.w  #PaletteFade_Normal, PaletteEffectLine1Value.w
    move.w  #PaletteFade_Normal, PaletteEffectLine2Value.w
    move.w  #PaletteFade_Normal, PaletteEffectLine3Value.w
    move.w  #PaletteEffect_AllChannels, PaletteEffectStep.w
    move.w  #PaletteEffect_AllLines, PaletteEffectLineMask.w
    jsr  DicePalaceTransition_ClearNarrowScroll(pc)
    .if GH_PERF == 0
    nop
    .endif
    move.b  #Sfx_DicePalaceTransfer, d0
    jmp  SoundCommandQueue_Enqueue.l
/* The $80 WORD timer takes 129 calls to become negative; brightness then
 * advances on frame-counter multiples of four, until line 0 reaches eight. */
DicePalaceBoard_FadeOutBoard:
    addi.w  #0x8, DicePalaceHScrollPhase.w
    addi.w  #0x10, DicePalaceHScrollAmplitude.w
    jsr  DicePalaceTransition_BuildHScroll(pc)
    .if GH_PERF == 0
    nop
    .endif
    subq.w  #0x1, dicePalaceTransitionTimer(a5)
    bpl.ps  DicePalaceBoard_FadeOutBoard_ApplyFade
    move.w  SceneFrameCounter.w, d0
    andi.w  #0x3, d0
    bne.ps  DicePalaceBoard_FadeOutBoard_ApplyFade
    addq.w  #0x1, PaletteEffectLine0Value.w
    addq.w  #0x1, PaletteEffectLine1Value.w
    addq.w  #0x1, PaletteEffectLine2Value.w
    addq.w  #0x1, PaletteEffectLine3Value.w
    cmpi.w  #PaletteFade_MaxWhite, PaletteEffectLine0Value.w
    bmi.ps  DicePalaceBoard_FadeOutBoard_ApplyFade
    addq.w  #0x4, dicePalaceBoardPhase(a5)
DicePalaceBoard_FadeOutBoard_ApplyFade:
    jmp  PaletteFade_Step.l
/* Wipe midpoint: retire subordinate pools, then synchronously replace selected
 * resources, expand/upload both maps, load palettes and apply the current fade.
 * Install the $40 wait before any shared work; there is no rollback on failure. */
DicePalaceBoard_LoadEncounterScene:
    addq.w  #0x4, dicePalaceBoardPhase(a5)
    move.w  #0x40, dicePalaceTransitionTimer(a5)
    movea.w  #DicePalaceEncounterScratchRecords, a0
    moveq  #ObjectSelector_EmptyRecord, d0
    moveq  #ObjectSelector_EmptyRecord, d1
    jsr  RetireNonmatchingRecordsInAllPools.l
    bsr.w  DicePalaceEncounter_LoadSceneAndCamera
    jmp  PaletteFade_Step.l
/* The $40 WORD wait takes 65 calls. Conversion clears only the fields below,
 * not the full controller record; banner start retains its other scratch. */
DicePalaceBoard_WaitForEncounterStart:
    subq.w  #0x1, dicePalaceTransitionTimer(a5)
    bpl.ps  DicePalaceBoard_WaitForEncounterStart_Return
    bsr.w  DicePalaceEncounter_RequestMusic
    addq.w  #0x4, dicePalaceBoardPhase(a5)
    moveq  #0, d0
    move.w  d0, recRenderState(a5)
    move.b  d0, recCollisionMembership(a5)
    move.l  d0, recMappingFrame(a5)
    move.w  d0, recWordMappingTimer(a5)
    move.w  d0, recTileAttributes(a5)
    move.l  d0, recScreenX(a5)
    move.l  d0, recScreenY(a5)
    move.l  d0, recMotionX(a5)
    move.l  d0, recMotionY(a5)
    move.w  d0, recVitality(a5)
    move.w  d0, recDamage(a5)
    move.l  d0, dicePalaceBoardPhaseTimer(a5)
    /* Clear untyped encounter-extension longs +$4C..$5F before conversion.
       Their future views belong to the selected encounter, not this board. */
    move.l  d0, 0x4c(a5)
    move.l  d0, 0x50(a5) /* untyped conversion tail */
    move.l  d0, 0x54(a5) /* untyped conversion tail */
    move.l  d0, 0x58(a5) /* untyped conversion tail */
    move.l  d0, 0x5c(a5) /* untyped conversion tail */
    bsr.w  DicePalaceEncounter_StartBanner
    addi.w  #0x8, DicePalaceHScrollPhase.w
    addi.w  #0x10, DicePalaceHScrollAmplitude.w
    jsr  DicePalaceTransition_BuildHScroll(pc)
    .if GH_PERF == 0
    nop
    .endif
    jmp  PaletteFade_Step.l
DicePalaceBoard_WaitForEncounterStart_Return:
    rts

/*
 * Finish the wipe, replace selector $0260 with the chosen encounter controller,
 * and either spawn gameplay players or restore the Dice Palace board positions.
 * A placement ring is attempted before retirement on the final wipe call.
 * Completion tests phase == 0 after subtracting eight, independently of fade.
 */
DicePalaceBoard_FinishEncounterTransition:
    cmpi.w  #PaletteFade_Normal, PaletteEffectLine0Value.w
    beq.ps  DicePalaceBoard_FinishEncounterTransition_UpdatePlacementMarker
    move.w  SceneFrameCounter.w, d0
    andi.w  #0x3, d0
    bne.ps  DicePalaceBoard_FinishEncounterTransition_UpdatePlacementMarker
    subq.w  #0x1, PaletteEffectLine0Value.w
    subq.w  #0x1, PaletteEffectLine1Value.w
    subq.w  #0x1, PaletteEffectLine2Value.w
    subq.w  #0x1, PaletteEffectLine3Value.w
    jsr  PaletteFade_Step.l
DicePalaceBoard_FinishEncounterTransition_UpdatePlacementMarker:
    move.w  dicePalaceEncounterIndex(a5), d0
    beq.ps  DicePalaceBoard_FinishEncounterTransition_SelectBoardStartMarkerPosition
    bsr.w  DicePalaceEncounter_SelectEncounterMarkerPosition
    bra.ps  DicePalaceBoard_FinishEncounterTransition_AdvanceWipe
DicePalaceBoard_FinishEncounterTransition_SelectBoardStartMarkerPosition:
    bsr.w  DicePalaceEncounter_SelectBoardStartMarkerPosition
DicePalaceBoard_FinishEncounterTransition_AdvanceWipe:
    subi.w  #0x8, DicePalaceHScrollPhase.w
    subi.w  #0x10, DicePalaceHScrollAmplitude.w
    jsr  DicePalaceTransition_BuildHScroll(pc)
    .if GH_PERF == 0
    nop
    .endif
    move.w  DicePalaceHScrollPhase.w, d0
    bne.ps  DicePalaceBoard_FinishEncounterTransition_Return
    bsr.ps  DicePalaceBoard_ClearEncounterRecords
    move.b  #VDP_HScroll_WholePlane+VDP_VScroll_WholePlane, VdpRegisterCache_ScrollModeValue.w
    bsr.w  DicePalaceEncounter_InstallController
    move.w  dicePalaceEncounterIndex(a5), d0
    bne.ps  DicePalaceBoard_FinishEncounterTransition_RestartBoardPlacement
    move.w  #DicePalaceBoard_Phase_ResumeBoardAfterEncounter, dicePalaceBoardPhase(a5)
    bsr.w  DicePalaceEncounter_SpawnActivePlayers
    rts
DicePalaceBoard_FinishEncounterTransition_RestartBoardPlacement:
    move.w  #DicePalaceBoard_Phase_InitializeBoard, dicePalaceBoardPhase(a5)
    bsr.w  DicePalaceEncounter_PlaceActivePlayer
DicePalaceBoard_FinishEncounterTransition_Return:
    rts
/*
 * Retire records in the encounter scratch pools before board/encounter handoff.
 * @trash D0 D1 A0
 * @effect retires nonmatching records beginning at C9E0 in all object pools
 * Root C980 and player pools survive. Only selector/control change; other
 * fields remain until scheduler clear. A5/A6 preserved, SP balanced,
 * CCR internal, no queue/port write.
 * @evidence Confirmed
 */
DicePalaceBoard_ClearEncounterRecords:
    movea.w  #DicePalaceEncounterScratchRecords, a0
    moveq  #ObjectSelector_EmptyRecord, d0
    moveq  #ObjectSelector_EmptyRecord, d1
    jmp  RetireNonmatchingRecordsInAllPools.l
DicePalaceBoard_InitializeBoardPhaseData:
    moveq  #0, d0
    movea.w  #SceneWorkspace8000+0x1000, a0
    move.w  #0x200, d7
DicePalaceBoard_ClearScratchRamLoop:
    move.l  d0, (a0)+
    dbra  d7, DicePalaceBoard_ClearScratchRamLoop
    move.b  #PlaneScroll_ManualBothAxes, PlaneA_ScrollControlFlags.w
    move.b  #PlaneScroll_ManualBothAxes, PlaneB_ScrollControlFlags.w
    move.w  d0, DicePalaceDieResult.w
    move.w  d0, DicePalaceRemainingMoves.w
    move.w  #0x3, DicePalaceTurnPrompt.w
    move.w  d0, DicePalaceMarkerTargetX.w
    move.w  d0, DicePalaceMarkerTargetY.w
    movea.l  #DicePalaceBoard_InitialEntries, a0
    movea.w  #DicePalaceBoardEntries, a1
DicePalaceBoard_CopyInitialEntriesLoop:
    move.w  (a0), (a1)+
    cmpi.w  #DicePalaceBoardEntry_CopySentinel, (a0)+
    bne.ps  DicePalaceBoard_CopyInitialEntriesLoop
    move.w  #PaletteFade_MaxBlack, PaletteEffectLine0Value.w
    move.w  #PaletteFade_MaxBlack, PaletteEffectLine1Value.w
    move.w  #PaletteFade_MaxBlack, PaletteEffectLine2Value.w
    move.w  #PaletteFade_MaxBlack, PaletteEffectLine3Value.w
    move.w  #PaletteEffect_AllChannels, PaletteEffectStep.w
    move.w  #PaletteEffect_AllLines, PaletteEffectLineMask.w
    move.w  d0, dicePalaceEncounterIndex(a5)
    move.w  d0, DicePalaceHScrollPhase.w
    move.w  d0, DicePalaceHScrollAmplitude.w
    move.w  d0, DicePalaceVScrollPhase.w
    move.w  d0, DicePalaceVScrollAmplitude.w
    move.w  d0, DicePalaceSuppressBoardStamp.w
    move.w  d0, DicePalaceCommittedPlayerMask.w
    move.w  d0, DicePalacePlayer1BoardSlot.w
    move.w  d0, DicePalacePlayer2BoardSlot.w
    rts
/*
 * Nineteen WORD cells, copied through (and including) the final $6205.
 * DicePalaceBoardEntry_* defines the format. Target X is $90+column*$20;
 * target Y is $B0+ASR.W(row_bits,8), including negative row offsets.
 * Committing sets bit 5 and clears only the low five encounter bits.
 */
DicePalaceBoard_InitialEntries:
    .2byte  0x223F,0x0281,0x0406,0x060B,0x080A,0x0A0D,0x0C0C,0x0E09
    .2byte  0x1102,0x3007,0x5006,0x718F,0x6E04,0x6C03,0x6A0E,0x6808
    .2byte  0x6606,0x645F,0x6205

/* Retained setup variant with an empty hook; no maintained-source caller.
 * Both variants preserve A5 across map expansion's use of A5 as scratch. */
DicePalaceEncounter_LoadSceneCameraAndPalette:
    bsr.w  DicePalaceEncounter_LoadResourceCommands
    bsr.ps  DicePalaceEncounter_ReservedNoOp
    bsr.ps  DicePalaceEncounter_ConfigureCamera
    bsr.w  DicePalaceEncounter_LoadPalette
    rts
DicePalaceEncounter_LoadSceneAndCamera:
    bsr.w  DicePalaceEncounter_LoadResourceCommands
    bsr.ps  DicePalaceEncounter_ConfigureCamera
    bsr.w  DicePalaceEncounter_LoadPalette
    rts
/* Deliberate empty hook retained in the original setup sequence. */
DicePalaceEncounter_ReservedNoOp:
    rts
/* Index zero stamps the board's cleared nameplates before map expansion.
 * The shared camera/map services leave scroll velocity/collision origins and
 * DMA queue cursors untouched; their direct uploads update VDP DMA scratch. */
DicePalaceEncounter_ConfigureCamera:
    cmpi.w  #DiceEncounter_Board, dicePalaceEncounterIndex(a5)
    bne.ps  DicePalaceEncounter_LoadCameraCoordinateQuartet
    bsr.w  DicePalaceBoard_StampPlayerNameplates
DicePalaceEncounter_LoadCameraCoordinateQuartet:
    movea.l  #DicePalaceEncounter_CameraTable, a0
    move.w  dicePalaceEncounterIndex(a5), d0
    asl.w  #0x1, d0
    movea.l  (a0, d0.w), a0
    move.w  (a0)+, d0
    move.w  (a0)+, d1
    move.w  (a0)+, d2
    move.w  (a0)+, d3
    move.l  a5, -(a7)
    jsr  SceneCamera_InitializeCoordinateQuartet.l
    jsr  SceneMap_ExpandPlaneAVisibleArea.l
    jsr  SceneMap_ExpandPlaneBVisibleArea.l
    movea.l  (a7)+, a5
    move.b  #1<<SceneEvent_RequestBit, SceneEventFlags.w
    rts
/*
 * Sixteen encounter-indexed pointers followed by four-word camera coordinate quartets.
 * Each quartet is Plane-A X/Y then Plane-B X/Y. Initialization clears camera
 * fractions, retains velocity/collision origins, expands A then B, restores
 * A5 and publishes SceneEventFlags=$80 through the shared scene services.
 */
DicePalaceEncounter_CameraTable:
    .4byte  DicePalaceEncounter_Camera00
    .4byte  DicePalaceEncounter_Camera01
    .4byte  DicePalaceEncounter_Camera01
    .4byte  DicePalaceEncounter_Camera0C
    .4byte  DicePalaceEncounter_Camera02
    .4byte  DicePalaceEncounter_Camera03
    .4byte  DicePalaceEncounter_Camera04
    .4byte  DicePalaceEncounter_Camera05
    .4byte  DicePalaceEncounter_Camera06
    .4byte  DicePalaceEncounter_Camera07
    .4byte  DicePalaceEncounter_Camera08
    .4byte  DicePalaceEncounter_Camera01
    .4byte  DicePalaceEncounter_Camera01
    .4byte  DicePalaceEncounter_Camera09
    .4byte  DicePalaceEncounter_Camera0A
    .4byte  DicePalaceEncounter_Camera01

DicePalaceEncounter_Camera00:
    .2byte  0x0200,0x0100,0x0200,0x0100
DicePalaceEncounter_Camera01:
    .2byte  0x0400,0x0100,0x0000,0x0000
DicePalaceEncounter_Camera02:
    .2byte  0x0A00,0x0100,0x0000,0x0000
DicePalaceEncounter_Camera03:
    .2byte  0x1400,0x0100,0x0000,0x0000
DicePalaceEncounter_Camera04:
    .2byte  0x0800,0x0100,0x0200,0x0100
DicePalaceEncounter_Camera05:
    .2byte  0x0C00,0x0100,0x0000,0x0000
DicePalaceEncounter_Camera06:
    .2byte  0x1000,0x0100,0x0000,0x0000
DicePalaceEncounter_Camera07:
    .2byte  0x0E00,0x0100,0x0400,0x0100
DicePalaceEncounter_Camera08:
    .2byte  0x1200,0x0100,0x0000,0x0000
DicePalaceEncounter_Camera09:
    .2byte  0x0600,0x0100,0x0000,0x0000
DicePalaceEncounter_Camera0A:
    .2byte  0x0600,0x0100,0x0600,0x0100
DicePalaceEncounter_Camera0C:
    .2byte  0x1600,0x0100,0x0000,0x0000

DicePalaceEncounter_SpawnActivePlayers:
    btst  #ActivePlayer1Bit, ActivePlayerMask.w
    beq.ps  DicePalaceEncounter_SpawnPlayer2IfActive
    move.w  #0xb0, d0
    move.w  #0x138, d1
    move.w  #0x0, d2
    move.l  a5, -(a7)
    jsr  PlayerSelect_PlacePlayer0Record.l
    movea.l  (a7)+, a5
DicePalaceEncounter_SpawnPlayer2IfActive:
    btst  #ActivePlayer2Bit, ActivePlayerMask.w
    beq.ps  DicePalaceEncounter_SpawnActivePlayersReturn
    move.w  #0x190, d0
    move.w  #0x138, d1
    move.w  #0x0, d2
    move.l  a5, -(a7)
    jsr  PlayerSelect_PlacePlayer1Record.l
    movea.l  (a7)+, a5
DicePalaceEncounter_SpawnActivePlayersReturn:
    rts
DicePalaceEncounter_PlaceActivePlayer:
    movea.l  #DicePalaceEncounter_PlayerSpawnPositions, a0
    move.w  dicePalaceEncounterIndex(a5), d2
    asl.w  #0x1, d2
    move.w  (a0, d2.w), d0
    addq.w  #0x2, d2
    move.w  (a0, d2.w), d1
    move.w  #0x0, d2
    move.l  a5, -(a7)
    cmpi.w  #DicePalacePlayer1MarkerRecord, DicePalaceActiveMarkerRecord.w
    bne.ps  DicePalaceEncounter_PlacePlayer2
    jsr  PlayerSelect_PlacePlayer0Record.l
    movea.l  (a7)+, a5
    rts
DicePalaceEncounter_PlacePlayer2:
    jsr  PlayerSelect_PlacePlayer1Record.l
    movea.l  (a7)+, a5
    rts
/*
 * Sixteen encounter-indexed (x, y) pairs used by the player placement helpers.
 */
DicePalaceEncounter_PlayerSpawnPositions:
    .2byte  0x0120,0x0140 /* encounter $00 */
    .2byte  0x0120,0x0140 /* encounter $02 */
    .2byte  0x00C0,0x0140 /* encounter $04 */
    .2byte  0x00A0,0x0140 /* encounter $06 */
    .2byte  0x0160,0x00B0 /* encounter $08 */
    .2byte  0x00C0,0x0140 /* encounter $0A */
    .2byte  0x00C0,0x0140 /* encounter $0C */
    .2byte  0x0096,0x0140 /* encounter $0E */
    .2byte  0x00BC,0x0138 /* encounter $10 */
    .2byte  0x00BC,0x0128 /* encounter $12 */
    .2byte  0x0092,0x0138 /* encounter $14 */
    .2byte  0x0120,0x0140 /* encounter $16 */
    .2byte  0x0120,0x0140 /* encounter $18 */
    .2byte  0x0180,0x0140 /* encounter $1A */
    .2byte  0x0180,0x0140 /* encounter $1C */
    .2byte  0x00BC,0x0140 /* encounter $1E */

DicePalaceEncounter_SpawnTransitionEffectsIfNeeded:
    cmpi.w  #DicePalaceBoard_Phase_PrepareBoardReturn, dicePalaceBoardPhase(a5)
    bne.ps  DicePalaceEncounter_SpawnTransitionEffects
    movea.w  DicePalaceActivePlayerRecord.w, a0
    tst.w  recVitality(a0)
    beq.ps  DicePalaceEncounter_SpawnTransitionEffectsIfNeededReturn
    bmi.ps  DicePalaceEncounter_SpawnTransitionEffectsIfNeededReturn
DicePalaceEncounter_SpawnTransitionEffects:
    bsr.ps  DicePalaceEncounter_SpawnOrbitEffects
    moveq  #0, d0
    moveq  #0, d1
    move.w  #0x70, d2
    move.l  a5, -(a7)
    jsr  PlayerSelect_PlaceActivePlayerRecords.l
    movea.l  (a7)+, a5
DicePalaceEncounter_SpawnTransitionEffectsIfNeededReturn:
    rts
/* Up to sixteen ordinary D400 allocations, stopping at the first failure.
 * No rollback or full-slot clear: phase, fractions and unwritten fields survive.
 * Motion deltas are ~(velocity ASR.L 6), with the one's-complement -1 bias. */
DicePalaceEncounter_SpawnOrbitEffects:
    movea.w  DicePalaceActivePlayerRecord.w, a1
    movea.l  #SineTable, a2
    movea.l  #CosineTable, a3
    moveq  #0, d1
    move.w  #0xf, d7
DicePalaceEncounter_SpawnOrbitEffectsLoop:
    jsr  FindFreeRecord_D400.l
    bne.ps  DicePalaceEncounter_SpawnOrbitEffectsReturn
    move.w  #ObjectSelector_DicePalaceOrbitEffect, recType(a0)
    move.l  #AppearanceScript_FontSparkleLoop, AppearanceRecord_ScriptCursor(a0)
    move.w  #RecControl_RenderMoving, recRenderState(a0)
    move.w  #0x30, AppearanceRecord_LifetimeTimer(a0)
    move.w  recScreenX(a1), recScreenX(a0)
    move.w  recScreenY(a1), recScreenY(a0)
    move.w  (a2, d1.w), d2
    move.w  (a3, d1.w), d3
    ext.l  d2
    ext.l  d3
    asl.l  #0x4, d2
    asl.l  #0x4, d3
    move.l  d2, recMotionY(a0)
    move.l  d3, recMotionX(a0)
    asr.l  #0x6, d2
    asr.l  #0x6, d3
    eori.l  #0xffffffff, d2
    eori.l  #0xffffffff, d3
    move.l  d2, AppearanceRecord_MotionDeltaY(a0)
    move.l  d3, AppearanceRecord_MotionDeltaX(a0)
    addi.w  #0x20, d1
    dbra  d7, DicePalaceEncounter_SpawnOrbitEffectsLoop
DicePalaceEncounter_SpawnOrbitEffectsReturn:
    rts
DicePalaceEncounter_SelectBoardStartMarkerPosition:
    btst  #ActivePlayer1Bit, ActivePlayerMask.w
    beq.ps  DicePalaceEncounter_SelectSecondBoardStartMarkerPosition
    btst  #SceneFrame_ParityBit, SceneFrameCounter_LowByte.w
    beq.ps  DicePalaceEncounter_SelectSecondBoardStartMarkerPosition
    move.w  #0xb0, d5
    move.w  #0x138, d6
    bra.ps  DicePalaceEncounter_SpawnPlacementMarker
DicePalaceEncounter_SelectSecondBoardStartMarkerPosition:
    btst  #ActivePlayer2Bit, ActivePlayerMask.w
    beq.ps  DicePalaceEncounter_SpawnPlacementMarkerReturn
    btst  #SceneFrame_ParityBit, SceneFrameCounter_LowByte.w
    bne.ps  DicePalaceEncounter_SpawnPlacementMarkerReturn
    move.w  #0x190, d5
    move.w  #0x138, d6
    bra.ps  DicePalaceEncounter_SpawnPlacementMarker
DicePalaceEncounter_SelectEncounterMarkerPosition:
    movea.l  #DicePalaceEncounter_PlayerSpawnPositions, a1
    move.w  dicePalaceEncounterIndex(a5), d2
    asl.w  #0x1, d2
    move.w  (a1, d2.w), d5
    addq.w  #0x2, d2
    move.w  (a1, d2.w), d6
/* Shared shrinking-ring selector $02F8: world centre and X/Y radius shifts,
 * not a period/lifetime pair. Only these five WORDs are initialized here. */
DicePalaceEncounter_SpawnPlacementMarker:
    jsr  FindFreeRecord_D400.l
    bne.ps  DicePalaceEncounter_SpawnPlacementMarkerReturn
    move.w  #ObjectSelector_DicePalacePlacementMarker, recType(a0)
    move.w  d5, dicePalacePlacementMarkerX(a0)
    move.w  d6, dicePalacePlacementMarkerY(a0)
    move.w  #0x2, dicePalacePlacementMarkerXScaleShift(a0)
    move.w  #0x3, dicePalacePlacementMarkerYScaleShift(a0)
DicePalaceEncounter_SpawnPlacementMarkerReturn:
    rts
