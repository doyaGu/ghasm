/*
 * Front-end protocol values.
 *
 * These are byte offsets consumed by distinct dispatch tables. Equal numeric
 * values in different groups do not imply that the state machines are shared.
 */

    .ifndef GUNSTAR_GNU_GAME_FRONTEND_INC
    .set GUNSTAR_GNU_GAME_FRONTEND_INC,1

    /* TitleMenuSelectionOffset: word-table offsets in steps of two. */
    .equ TitleMenuSelection_OnePlayer, 0x0000
    .equ TitleMenuSelection_TwoPlayers, 0x0002
    .equ TitleMenuSelection_Options, 0x0004
    .equ TitleMenuSelection_Practice, 0x0006   /* --practice only */

    /* PlayerModeSelectionOffset: longword-table offsets in steps of four. */
    .equ PlayerMode_SoloController1, 0x0000
    .equ PlayerMode_SoloController2, 0x0004
    .equ PlayerMode_TwoPlayers, 0x0008

    /* CONTINUE uses two-word choice rows and the shared game substate word. */
    .equ ContinueChoice_Yes, 0x0000
    .equ ContinueChoice_No, 0x0002
    .equ ContinuePhase_Setup, 0x0000
    .equ ContinuePhase_Choose, 0x0004
    .equ ContinuePhase_GameOver, 0x0008

    /* Stage Entry tests zero/nonzero, not a table index; any nonzero substate
     * enters the loader tail. $04 is the value its setup publishes. */
    .equ StageEntryPhase_Prepare, 0x0000
    .equ StageEntryPhase_Load, 0x0004

    .equ GameplayFadeOutStep, 0x0200
    .equ GameplayFadeInStep, 0xFE00

    /* OPTIONS/CONTINUE flash state: adjacent phase/countdown bytes. The A200
     * route block survives scene reset; CONTINUE explicitly clears these pairs. */
    .equ MenuColor15FlashPhase, -0x5D6E
    .equ MenuColor15FlashCountdown, MenuColor15FlashPhase+1
    .equ MenuThemeFlashPhase, -0x5D6C
    .equ MenuThemeFlashCountdown, MenuThemeFlashPhase+1

    /* Player Select's top-level GameStateSubstate table. */
    .equ PlayerSelectPhase_WaitForFade, 0x0000
    .equ PlayerSelectPhase_ChooseLoadout, 0x0004
    .equ PlayerSelectPhase_ScrollToStageSelect, 0x0008

    /* Per-player choice dispatcher stored at playerSelectionStep. */
    .equ PlayerChoiceStep_Done, 0x0000
    .equ PlayerChoiceStep_ChooseShotVariant, 0x0004
    .equ PlayerChoiceStep_ChooseWeapon, 0x0008

    /* Weapon-component values stored in playerPrimaryWeapon/SecondaryWeapon. */
    .equ PlayerWeapon_Force, 0x0004
    .equ PlayerWeapon_Lightning, 0x0008
    .equ PlayerWeapon_Chaser, 0x000C
    .equ PlayerWeapon_Flame, 0x0010

    /* Standard Stage Select's top-level GameStateSubstate table. */
    .equ StageSelectPhase_WaitForFade, 0x0000
    .equ StageSelectPhase_InitializeLayout, 0x0004
    .equ StageSelectPhase_ScrollIntoView, 0x0008
    .equ StageSelectPhase_HandleInput, 0x000C
    .equ StageSelectPhase_ShowMissionBriefing, 0x0010
    .equ StageSelectPhase_Exit, 0x0014

    /* The two briefings use separate primary and presentation tables. */
    .equ SmasherBriefingPhase_WaitForFade, 0x0000
    .equ SmasherBriefingPhase_RescueSequence, 0x0004
    .equ SmasherBriefingPhase_Exit, 0x0008
    .equ SmasherPresentation_RescuePlea, 0x0000
    .equ SmasherPresentation_YellowKidnapping, 0x0004
    .equ SmasherPresentation_ChallengeScene, 0x0008
    .equ SmasherPresentation_ChallengeDialogue, 0x000C
    .equ SmasherPresentation_FinalAppealScene, 0x0010
    .equ SmasherPresentation_FinalAppeal, 0x0014

    .equ SpaceflightBriefingPhase_WaitForFade, 0x0000
    .equ SpaceflightBriefingPhase_ArrangementDemo, 0x0004
    .equ SpaceflightBriefingPhase_Exit, 0x0008
    .equ SpaceflightPresentation_ShowShipControls, 0x0000
    .equ SpaceflightPresentation_AwaitShipControls, 0x0004
    .equ SpaceflightPresentation_AwaitSatelliteControls, 0x0008
    .equ SpaceflightPresentation_RepositionFormation, 0x000C
    .equ SpaceflightPresentation_ChooseArrangement, 0x0010
    .equ SpaceflightPresentation_AwaitMonitorTransition, 0x0014
    .equ SpaceflightPresentation_AwaitConfirmationText, 0x0018

    /* Stage loader/runtime table byte offsets. */
    .equ StageSelection_AncientRuins, 0x0000
    .equ StageSelection_UndergroundMine, 0x0004
    .equ StageSelection_FlyingBattleship, 0x0008
    .equ StageSelection_DicePalace, 0x000C
    .equ StageSelection_SmasherChallenge, 0x0010
    .equ StageSelection_Spaceflight, 0x0014
    .equ StageSelection_FinalStage, 0x0018
    .equ StageSelection_Unknown1C, 0x001C


    /*
     * Fixed $60-byte records reused by the title and selection screens.
     * Private fields below are owned by their front-end object handlers.
     */
    .equ FrontEndP1DisplayRecord, -0x3680     /* $FFFFC980 */
    .equ FrontEndP2DisplayRecord, -0x3620     /* $FFFFC9E0 */
    .equ FrontEndTextRecord, -0x35C0          /* $FFFFCA40 */
    .equ FrontEndP1CursorRecord, -0x3560      /* $FFFFCAA0 */
    .equ FrontEndP2CursorRecord, -0x3500      /* $FFFFCB00 */
    .equ StageSelectMonitor0Record, -0x34A0   /* $FFFFCB60 */
    .equ StageSelectMonitor1Record, -0x3440   /* $FFFFCBC0 */
    .equ StageSelectMonitor2Record, -0x33E0   /* $FFFFCC20 */
    .equ StageSelectMonitor3Record, -0x3380   /* $FFFFCC80 */
    /* Long views include BOTH pending and active monitor modes. Briefings
     * wait for this pair to clear; these are not formation-radius fields. */
    .equ StageSelectMonitor0Modes, StageSelectMonitor0Record+0x48
    .equ StageSelectMonitor1Modes, StageSelectMonitor1Record+0x48
    .equ StageSelectMonitor2Modes, StageSelectMonitor2Record+0x48
    .equ StageSelectMonitor3Modes, StageSelectMonitor3Record+0x48

    .equ FrontEndP1DisplayState, FrontEndP1DisplayRecord+0x04
    .equ FrontEndP1DisplayRequestedMode, FrontEndP1DisplayRecord+0x48
    .equ FrontEndP2DisplayState, FrontEndP2DisplayRecord+0x04
    .equ FrontEndP2DisplayRequestedMode, FrontEndP2DisplayRecord+0x48
    .equ FrontEndTextState, FrontEndTextRecord+0x04
    /* WORD publishers replace only the pending request. LONG completion
     * readers require BOTH request (+$48) and active selector (+$4A) zero.
     * The +$4C prompt/release countdown is independent of completion. */
    .equ FrontEndTextRequest, FrontEndTextRecord+0x48
    .equ FrontEndTextRequestAndActive, FrontEndTextRequest
    .equ FrontEndTextPromptGate, FrontEndTextRecord+0x4C
    .equ FrontEndTextDelayCountdown, FrontEndTextRecord+0x52
    .equ FrontEndP1CursorState, FrontEndP1CursorRecord+0x04
    .equ FrontEndP2CursorState, FrontEndP2CursorRecord+0x04

    /* Four completion markers, each followed by a reserved appearance slot.
     * PendingStageMonitorTransitionMask requests these, not preview monitors. */
    .equ StageSelectCompletionMarker0Record, -0x3320 /* $FFFFCCE0 */
    .equ StageSelectCompletionMarker1Record, -0x3260 /* $FFFFCDA0 */
    .equ StageSelectCompletionMarker2Record, -0x31A0 /* $FFFFCE60 */
    .equ StageSelectCompletionMarker3Record, -0x30E0 /* $FFFFCF20 */
    .equ StageSelectCompletionMarkerRole, 0x48
    .equ StageSelectCompletionMarkerRoleCache, 0x4A
    .equ StageSelectCompletionMarkerBobCounter, 0x4C
    .equ StageSelectCompletionMarkerBobCounterLowByte, 0x4D
    .equ StageSelectCompletionMarkerRole_Hidden, 0x00
    .equ StageSelectCompletionMarkerRole_AncientRuins, 0x04
    .equ StageSelectCompletionMarkerRole_UndergroundMine, 0x08
    .equ StageSelectCompletionMarkerRole_FlyingBattleship, 0x0C
    .equ StageSelectCompletionMarkerRole_DicePalace, 0x10

    /* Scene-specific fixed Plane A tile-row HScroll view. Plane B words and
     * the remaining rows of HScrollDefaultBuffer belong to the shared writer. */
    .equ SelectionPlaneAHScrollRows, HScrollDefaultBuffer

    /* Attract/story text occupies the next fixed auxiliary slot. Its +$48
     * request is a text-script selector, not an attract object role. */
    .equ AttractStoryTextRecord, -0x3080       /* $FFFFCF80 */
    /* Two raw SAT rows plus the Y sentinel; reused only after scene scrolling.
     * A100 is a phase-dependent workspace, also used by banner and BCD code. */
    .equ AttractSceneOverlayScratch, SceneFrameScratchA100

    /* Diagnostic recording reuses the $800-byte AA00 window. The recorder
     * has no capacity/terminator check; this is a load-time clear span only. */
    .equ AttractDemoRecordingBuffer, -0x5600    /* $FFFFAA00 */
    .equ AttractDemoRecordingBufferBytes, 0x0800

    /* Scene-owned scratch views. They are reset by SceneRuntime_Reset, not
     * by every scene loader. A100 is reused for SAT overlays in other phases. */
    .equ AttractFirstSceneSlowScrollX, SceneFrameScratchA100+4
    .equ AttractFirstSceneFastScrollX, SceneFrameScratchA100+8
    .equ AttractThirdSceneScrollX0, SceneFrameScratchA100+0x80
    .equ AttractThirdSceneScrollX1, SceneFrameScratchA100+0x84
    .equ AttractThirdSceneScrollX2, SceneFrameScratchA100+0x88
    .equ OpeningCreatorScrollX0, SceneFrameScratchA100
    .equ OpeningCreatorScrollX1, SceneFrameScratchA100+4
    .equ OpeningCreatorScrollX2, SceneFrameScratchA100+8
    .equ OpeningCreatorVerticalOscillationPhase, SceneFrameScratchA100+12
    .equ AttractSecondSceneDelay, -0x5D66    /* $FFFFA29A: signed predecrement */

    /* Shared fixed/main-pool records are phase unions, not permanent actors. */
    .equ AttractStoryDisplayRecord0, -0x3020 /* $FFFFCFE0 */
    .equ AttractStoryDisplayRecord1, -0x2FC0 /* $FFFFD040 */
    .equ AttractStoryCastFirstRecord, -0x2F60 /* $FFFFD0A0; $60 stride */
    .equ AttractStoryTitleShapeRecord, -0x2A80 /* $FFFFD580 */

    /* GameStateSubstate indexes long pointers after subtracting four. */
    .equ AttractScenePhase_FirstLoad, 0x04
    .equ AttractScenePhase_FirstRun, 0x08
    .equ AttractScenePhase_SecondLoad, 0x0C
    .equ AttractScenePhase_SecondRun, 0x10
    .equ AttractScenePhase_ThirdLoad, 0x14
    .equ AttractScenePhase_ThirdRun, 0x18
    .equ AttractScenePhase_FinalLoad, 0x1C
    .equ AttractScenePhase_FinalRun, 0x20
    .equ AttractScenePhase_ArmHold, 0x24
    .equ AttractScenePhase_Hold, 0x28
    .equ AttractScenePhase_Complete, 0x2C
    .equ OpeningScenePhase_ForestLoad, 0x04
    .equ OpeningScenePhase_ForestRun, 0x08
    .equ OpeningScenePhase_CreatorLoad, 0x0C
    .equ OpeningScenePhase_CreatorRun, 0x10
    .equ OpeningScenePhase_ProfessorLoad, 0x14
    .equ OpeningScenePhase_ProfessorRun, 0x18
    .equ OpeningScenePhase_TitleLoad, 0x1C
    .equ OpeningScenePhase_TitleRun, 0x20
    .equ OpeningScenePhase_Complete, 0x24
    /* Second-scene nested GameStateAuxiliaryState; title uses only 0/nonzero. */
    .equ AttractDescentPhase_InitialDelay, 0x00
    .equ AttractDescentPhase_PreparationDelay, 0x04
    .equ AttractDescentPhase_PlaneBThreshold, 0x08
    .equ AttractDescentPhase_PlaneAThreshold, 0x0C
    .equ AttractDescentPhase_Complete, 0x10

    .endif
