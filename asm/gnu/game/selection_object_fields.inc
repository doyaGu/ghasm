/* Selection-screen record fields shared by object logic and state setup. */

    .ifndef GUNSTAR_GNU_GAME_SELECTION_OBJECT_FIELDS_INC
    .set GUNSTAR_GNU_GAME_SELECTION_OBJECT_FIELDS_INC,1

    .equ SelectionDisplay_LifecyclePhase, 0x04
    .equ SelectionDisplay_RequestedMode, 0x48
    .equ SelectionDisplay_ActiveMode, 0x4A
    .equ SelectionDisplay_ModePhase, 0x4C
    .equ SelectionScreenP2Display_ModeTimer, 0x4E

    /* Modes and phases are byte offsets into long-pointer tables, not enums
     * multiplied by the dispatcher. Zero request means retain the active mode. */
    .equ SelectionDisplay_PhaseUpdate, 4
    .equ SelectionDisplay_ModePhaseReady, 4
    .equ SelectionDisplay_ModePhaseActive, 8
    .equ SelectionP1Mode_Default, 4
    .equ SelectionP1Mode_TextGate, 8
    .equ SelectionP1Mode_Animated, 12
    .equ SelectionP1Mode_StaticAlternate, 16
    .equ SelectionP2Mode_Blink, 4
    .equ SelectionP2Mode_TextActivation, 8
    .equ SelectionP2Mode_Confirm, 12
    .equ SelectionP2_BlinkWait, 0x140
    .equ SelectionP2_ActiveHold, 0x55
    /* WORD-timed records test the LOW byte at +$0D, not a separate flag.
     * Positive $0080..$00FF also satisfy this test. P2's confirm stream
     * deliberately reaches a $00FF duration before switching mappings. */
    .equ SelectionDisplay_WordTimerLowByte, 0x0D

    .equ StageSelectMonitor_LifecyclePhase, 0x04
    .equ StageSelectMonitor_RequestedMode, 0x48
    .equ StageSelectMonitor_ActiveMode, 0x4A
    .equ StageSelectMonitor_ModePhase, 0x4C

    .equ StageMonitorMode_Hide, 4
    .equ StageMonitorMode_Inactive, 8
    .equ StageMonitorMode_TransitionA, 12
    .equ StageMonitorMode_TransitionB, 16
    .equ StageMonitorMode_Highlight, 20
    .equ StageMonitorPhase_Started, 4

    .equ MenuCursor_DisplayPhase, 0x04
    .equ MenuCursorPhase_DefaultIdle, 4
    .equ MenuCursorPhase_SelectAlternate, 8
    .equ MenuCursorPhase_AlternateIdle, 12

    .endif
