/* Timer/count-up views: $4B minutes BCD, $4C seconds (00..59), $4D hundredths
 * (00..98, even). $4A is a leading byte, not another time unit. Step is two
 * hundredths; setup only queues glyphs and clears $4E, not timer digits. */

    .ifndef GUNSTAR_GNU_OBJECT_COUNTDOWN_FIELDS_INC
    .set GUNSTAR_GNU_OBJECT_COUNTDOWN_FIELDS_INC,1

    .equ countdownDisplayLifecyclePhase, 0x04
    /* CountdownDisplay_PhaseDispatchTable entries. */
    .equ CountdownDisplay_Phase_Initialize, 0x00
    .equ CountdownDisplay_Phase_CountUp, 0x04
    .equ CountdownDisplay_Phase_RefreshPeriodic, 0x08
    .equ CountdownDisplay_Phase_RefreshContinuous, 0x0C
    .equ countdownDisplayGlyphTileBase, 0x48
    .equ countdownDisplayCounterDigits, 0x4A
    .equ countdownDisplayCounterLeadingByte, 0x4A
    .equ countdownDisplayCounterLowByte, 0x4B
    .equ countdownDisplayCounterMiddleByte, 0x4C
    .equ countdownDisplayCounterHighByte, 0x4D
    .equ countdownDisplayMinutesBcd, countdownDisplayCounterLowByte
    .equ countdownDisplaySecondsBcd, countdownDisplayCounterMiddleByte
    .equ countdownDisplayHundredthsBcd, countdownDisplayCounterHighByte
    .equ countdownDisplaySecondsAndHundredthsBcd, countdownDisplaySecondsBcd
    .equ countdownDisplayExpirationFlag, 0x4E
    /* Countdown underflow or count-up BCD overflow has stopped counting. */
    .equ CountdownDisplay_CountComplete, 1
    .equ countdownDisplayPositionX, 0x50
    .equ countdownDisplayPositionY, 0x52

    /* Controller views, not the display's BCD digits. The active countdown
     * calls the physically separate 18-phase spawn-pattern dispatcher.
     */
    .equ SceneCountdownController_LifecyclePhase, 0x04
    /* SceneCountdownController_ScenePhaseTable entries, by handler. */
    .equ SceneCountdownController_Phase_WaitEventAndLoadTiles, 0x00
    .equ SceneCountdownController_Phase_WaitForInitialTileUpload, 0x04
    .equ SceneCountdownController_Phase_DescendIntoArena, 0x08
    .equ SceneCountdownController_Phase_HoldBeforeCountdown, 0x0C
    .equ SceneCountdownController_Phase_StartCountdownDisplay, 0x10
    .equ SceneCountdownController_Phase_AnimateCountdownTile, 0x14
    .equ SceneCountdownController_Phase_SpawnTimedEffects, 0x18
    .equ SceneCountdownController_Phase_WaitForContinueInput, 0x1C
    .equ SceneCountdownController_Phase_LoadExitTileCommand, 0x20
    .equ SceneCountdownController_Phase_WaitExitRetirementDelay, 0x24
    .equ SceneCountdownController_Phase_ShowFirstCompletionBanner, 0x28
    .equ SceneCountdownController_Phase_ShowSecondCompletionBanner, 0x2C
    .equ SceneCountdownController_Phase_WaitThenRepeatEffects, 0x30
    .equ SceneCountdownController_EventFlags, 0x48
    .equ SceneCountdownController_CountdownActiveFlag, 0
    .equ SceneCountdownController_CompletionHandledFlag, 1
    .equ SceneCountdownController_PhaseTimer, 0x4A
    .equ SceneCountdownController_EntryHoldTimer, SceneCountdownController_PhaseTimer
    .equ SceneCountdownController_ScriptedAppearanceSpawnTimer, SceneCountdownController_PhaseTimer
    .equ SceneCountdownController_ExitTileRestoreTimer, SceneCountdownController_PhaseTimer
    .equ SceneCountdownController_RepeatEffectTimer, SceneCountdownController_PhaseTimer
    /* Phase $10 stamps 1000 here. No controller/pattern reader is established;
     * this is not the display's elapsed count or the support spawn timer. */
    .equ SceneCountdownController_UnconsumedCountSeed, 0x4E
    .equ SceneCountdownController_ScriptedAppearanceSpawnAnchorX, 0x5C
    .equ SceneCountdownPattern_Phase, 0x4C
    .equ SceneCountdownPattern_SupportSpawnTimer, 0x50

    /* C9E0 publishes both words every active countdown call. The projectile
     * consumers copy them without checking that this slot still has $045C.
     */
    .equ SceneCountdownController_AnimatedTileFrame, 0x58
    .equ SceneCountdownController_TileCommandWord, 0x5A
    .equ Spaceflight_CountdownAimedTileAttributes, FixedRecordC9E0+SceneCountdownController_AnimatedTileFrame
    .equ Spaceflight_CountdownBouncingTileAttributes, FixedRecordC9E0+SceneCountdownController_TileCommandWord

    .endif
