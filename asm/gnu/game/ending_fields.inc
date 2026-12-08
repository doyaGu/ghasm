/* Ending record union and scene-state protocol. Role/phase values are byte
 * offsets, not ordinals. A29A/A29C are reused across dialogue and credits;
 * they are independent of the outer dispatcher's GameStateCountdown.
 */

    .ifndef GUNSTAR_GNU_GAME_ENDING_FIELDS_INC
    .set GUNSTAR_GNU_GAME_ENDING_FIELDS_INC,1

    .equ endingBehaviorSelector, 0x48
    .equ endingBehaviorSelectorCache, 0x4A
    .equ endingPhaseTimer, 0x4C
    .equ endingPhaseTimerLowByte, 0x4D
    .equ endingPlayerOscillationCounter, 0x4E
    .equ endingCentralOscillationCounter, 0x4E

    /* Central flyer phases are offsets into its word-relative state table. */
    .equ EndingCentralPhase_Initialize, 0x00
    .equ EndingCentralPhase_MoveOnscreen, 0x04
    .equ EndingCentralPhase_WaitForExplosion, 0x08
    .equ EndingCentralPhase_FirstPose, 0x0C
    .equ EndingCentralPhase_SecondFlight, 0x10
    .equ EndingCentralPhase_FinalPose, 0x14

    /* Role changes reinitialize the orb without clearing its fixed slot. */
    .equ EndingOrbRole_Hidden, 0x00
    .equ EndingOrbRole_Expanding, 0x04
    .equ EndingOrbRole_Pulsing, 0x08
    .equ EndingOrbRole_LowPriorityExpanding, 0x0C
    .equ endingOrbRevealTimer, 0x4C
    .equ EndingOrb_RevealDelay, 0x20

    /* Leader role 4 is also constructed by the opening forest scene. */
    .equ EndingLeaderRole_Flight, 0x00
    .equ EndingLeaderRole_ForestPose, 0x04
    .equ EndingFormationRole_Variant0, 0x00
    .equ EndingFormationRole_Variant1, 0x04
    .equ EndingFormationRole_Variant2, 0x08
    .equ EndingFormationRole_Variant3, 0x0C
    .equ endingFormationFlipTimer, 0x4C
    .equ EndingFormationFlipPeriod_Variant0, 0xC0
    .equ EndingFormationFlipPeriod_Variant1, 0xA0
    .equ EndingFormationFlipPeriod_Variant2, 0x80

    .equ EndingFormationPhase_Initialize, 0x00
    .equ EndingFormationPhase_FollowInitial, 0x04
    .equ EndingFormationPhase_FollowScream, 0x08
    .equ EndingFormationPhase_SlowUntilRelease, 0x0C
    .equ EndingFormationPhase_Released, 0x10

    .equ EndingSceneTimer, -0x5D66          /* A29A, wrapping word */
    .equ EndingSceneComplete, -0x5D64       /* A29C, zero/nonzero word */
    .equ EndingTextRecord, -0x2A80         /* D580 */
    .equ EndingPortraitRecord, -0x2A20     /* D5E0 */
    .equ EndingSceneAnchorRecord, -0x29C0  /* D640 */
    .equ EndingCentralFlyerRecord, -0x2960 /* D6A0 */
    .equ EndingEnergyOrbRecord, -0x2900    /* D700 */
    .equ EndingFormationFirstRecord, -0x28A0 /* D760, four $60-byte records */
    .equ EndingFormationLeaderRecord, -0x26C0 /* D940 */
    .equ EndingSecondOrbRecord, -0x2660     /* D9A0, scene-anchor output */

    .equ EndingPhase_LoadEscape, 0x04
    .equ EndingPhase_EscapeAndDialogue, 0x08
    .equ EndingPhase_BeginIntermission, 0x0C
    .equ EndingPhase_WaitIntermission, 0x10
    .equ EndingPhase_LoadCredits, 0x14
    .equ EndingPhase_Credits, 0x18
    .equ EndingPhase_ReturnToSega, 0x1C

    .equ EndingDialoguePhase_Begin, 0x00
    .equ EndingDialoguePhase_OpeningDelay, 0x04
    .equ EndingDialoguePhase_DestructorSpeech, 0x08
    .equ EndingDialoguePhase_DestructorScream, 0x0C
    .equ EndingDialoguePhase_ExplosionBeat, 0x10
    .equ EndingDialoguePhase_EscapeBeat, 0x14
    .equ EndingDialoguePhase_AfterEscape, 0x18
    .equ EndingDialoguePhase_NoWeaponsSpeech, 0x1C
    .equ EndingDialoguePhase_GreenAmends, 0x20
    .equ EndingDialoguePhase_GreenFarewellLeadIn, 0x24
    .equ EndingDialoguePhase_GreenFarewell, 0x28
    .equ EndingDialoguePhase_CompletionWait, 0x2C

    .equ EndingCreditsPhase_BeginScroll, 0
    .equ EndingCreditsPhase_ScrollToBottom, 4
    .equ EndingCreditsPhase_WaitAfterScroll, 8
    .equ EndingCredits_BottomY, 0xB10
    .equ EndingStarfield_PaletteSlot, 30

    .endif
