/* MODULE OWNERSHIP */
/* @module input_provider $00F212 $00F500 */
/* @region m68k_code input_provider_dispatch $00F212 $00F224 */
/* @region pointer_table input_provider_table $00F224 $00F24C */
/* @region m68k_code input_provider_common $00F24C $00F272 */
/* @region m68k_code input_provider_physical_players $00F272 $00F29A */
/* @region m68k_code demo_input_record_playback $00F29A $00F32C */
/* @region m68k_code input_provider_position_control $00F32C $00F39E */
/* @region m68k_code input_provider_event_control $00F39E $00F404 */
/* @region m68k_code input_provider_horizontal_only $00F404 $00F434 */
/* @region m68k_code input_provider_force_down_c $00F434 $00F478 */
/* @region m68k_code input_provider_wait_player2_transition $00F478 $00F498 */
/* @region m68k_code input_provider_move_right_transition $00F498 $00F4D2 */
/* @region m68k_code input_provider_move_right_until_bc $00F4D2 $00F4EC */
/* @region m68k_code input_provider_assign_transition $00F4EC $00F500 */
/* END MODULE OWNERSHIP */
/*
 * Ten player-input providers: published pad samples, demo run streams and
 * scene-script controls. The fixed-player scheduler runs this before rereading
 * recType, so a provider's scripted-display conversion takes effect immediately.
 * Modes publish active-high input or preserve it on conversion/unsupported
 * record paths. No provider polls hardware, writes sound/VDP ports or queues DMA.
 */

    .section .rom.input_provider,"ax",@progbits

    .global InputProvider_Dispatch

    .include "../gnu/hardware/input.inc"

    .include "../gnu/game_ram.inc"
    .include "../gnu/game/shared_scene_fields.inc"
    .include "../gnu/objects/record_fields.inc"
    .include "../gnu/game/player_fields.inc"
    .include "../gnu/objects/selectors.inc"
    .include "../gnu/game/player_states.inc"

/*
 * @input A5.l valid player-extension record; physical-pad modes require the
 *           exact sign-extended Player1Record/Player2Record address
 * @trash D0 D1 D2 A0
 * @effect Nonzero inhibit timer decrements modulo 16 bits and clears all three
 *         input bytes, even on its last call. Otherwise dispatch by byte offset.
 * @note An uninhibited offset must be PlayerInputProvider_* ($00..$24, stride
 *       4): no bounds/alignment check. Inhibit returns before reading the table,
 *       even on decrement-to-zero. It retains provider/type/state and demo
 *       cursor/run length, but destroys the published held/edge bytes. This
 *       branch returns D0.w=decremented timer, CCR=$04 (X=0); upper SR survives.
 *       D0/D1 upper words and D2 upper 24 bits survive;
 *       other GP preserved. CCR/X is provider-dependent, not a result flag.
 *       Demo cursor/run length and recType/state/behavior/provider may change.
 */
InputProvider_Dispatch:
    move.w  playerInputInhibitTimer(a5), d0
    bne.opt  InputProvider_ConsumeInhibitTick
    move.w  playerInputProviderOffset(a5), d0
    movea.l  InputProvider_Table(pc, d0.w), a0
    jmp  (a0)

InputProvider_Table:
/*
 * Byte-offset slots PlayerInputProvider_*; native pointers, not opcode bytes.
 */
    .4byte  InputProvider_ReadPhysicalPad             /* Physical */
    .4byte  InputProvider_ClearPublishedInput         /* Disabled */
    .4byte  InputProvider_MoveTowardPosition           /* MoveTowardPosition */
    .4byte  InputProvider_EventControl                /* EventControl */
    .4byte  DemoInput_Update                          /* DemoStream */
    .4byte  InputProvider_ForceDownC                   /* ForceDownC */
    .4byte  InputProvider_WaitThenPlayer2Transition    /* WaitPlayer2Transition */
    .4byte  InputProvider_MoveRightThenTransition      /* MoveRightTransition */
    .4byte  InputProvider_MoveRightUntilBC             /* MoveRightUntilBC */
    .4byte  InputProvider_HorizontalOnly               /* HorizontalOnly */

/* Only the two fixed full addresses copy samples. Other records retain their
 * input fields; CMPA compares the full A5 against a sign-extended word. */
InputProvider_ReadPhysicalPad:
    cmpa.w  #Player1Record, a5
    beq.opt  InputProvider_ReadPlayer1
    cmpa.w  #Player2Record, a5
    beq.opt  InputProvider_ReadPlayer2
    rts
InputProvider_ConsumeInhibitTick:
/* D0.w is nonzero from Dispatch. Word wrap is deliberate; this call never
 * dispatches a provider, including when 1 becomes 0. This is not an input
 * snapshot/pause: current held is cleared and no saved copy exists here. */
    subq.w  #0x1, d0
    move.w  d0, playerInputInhibitTimer(a5)
InputProvider_ClearPublishedInput:
/* Used by the disabled slot and active scripted-provider rejection paths.
 * Clear only the three published bytes; do not reset provider or demo state. */
    clr.b  playerHeldInput(a5)
    clr.b  playerPressedInput(a5)
    clr.b  playerReleasedInput(a5)
    rts

InputProvider_ReadPlayer1:
    move.b  Controller1_Held.w, playerHeldInput(a5)
    move.b  Controller1_Pressed.w, playerPressedInput(a5)
    move.b  Controller1_Released.w, playerReleasedInput(a5)
    rts
InputProvider_ReadPlayer2:
    move.b  Controller2_Held.w, playerHeldInput(a5)
    move.b  Controller2_Pressed.w, playerPressedInput(a5)
    move.b  Controller2_Released.w, playerReleasedInput(a5)
    rts

DemoInput_Update:
/*
 * Normal attract mode leaves DemoInputRecordingEnabled clear and follows the
 * playback branch. A nonzero byte selects the original RAM recording path.
 */
    tst.b  DemoInputRecordingEnabled.w
    beq.opt  DemoInput_Playback
    move.b  playerDemoInputRunLength(a5), d0
    bne.opt  DemoInput_RecordFrame
/*
 * Begin a run with current published physical input and duration one. No pair
 * is written yet; stopping/changing mode does not flush the active run.
 */
    bsr.s  InputProvider_ReadPhysicalPad
    addq.b  #0x1, d0
    move.b  d0, playerDemoInputRunLength(a5)
    rts
DemoInput_RecordFrame:
/*
 * Extend the run while the mask is unchanged. A change or an eight-bit
 * duration overflow flushes the previous {mask,duration} pair. All 255 frames
 * of a full run are encoded before a new duration-one run starts. No capacity
 * check or stream terminator is emitted; edges still come from physical input.
 */
    move.b  playerHeldInput(a5), d0
    bsr.s  InputProvider_ReadPhysicalPad
    cmp.b  playerHeldInput(a5), d0
    bne.opt  DemoInput_FlushRecordedRun
    move.b  playerDemoInputRunLength(a5), d1
    addq.b  #0x1, d1
    bcs.opt  DemoInput_FlushRecordedRun
    move.b  d1, playerDemoInputRunLength(a5)
    rts
DemoInput_FlushRecordedRun:
    movea.l  playerDemoInputCursor(a5), a0
    move.b  d0, (a0)+
    move.b  playerDemoInputRunLength(a5), (a0)+
    move.l  a0, playerDemoInputCursor(a5)
    move.b  #0x1, playerDemoInputRunLength(a5)
    rts
DemoInput_Playback:
/*
 * Continued runs decrement duration and clear edges, retaining the current
 * published held byte; they do not reload a mask from the stream. After input
 * inhibition/clearing, that held byte stays zero until the next pair is loaded.
 * The next pair derives edges from zero, not from the lost pre-inhibit mask.
 */
    move.b  playerDemoInputRunLength(a5), d0
    beq.opt  DemoInput_LoadNextRecord
    subq.b  #0x1, d0
    beq.opt  DemoInput_LoadNextRecord
    move.b  d0, playerDemoInputRunLength(a5)
    clr.b  playerPressedInput(a5)
    clr.b  playerReleasedInput(a5)
    rts
DemoInput_LoadNextRecord:
/*
 * Load a new active-high mask, derive pressed and released edges from the
 * previous mask, then load duration and advance two bytes. Duration zero, like
 * one, lasts this call only; there is no terminator/end-pointer interpretation.
 * Active-run calls clear edges but retain held. Stream bounds belong to caller.
 */
    movea.l  playerDemoInputCursor(a5), a0
    move.b  (a0)+, d0
    move.b  playerHeldInput(a5), d1
    move.b  d0, playerHeldInput(a5)
    move.b  d0, d2
    eor.b  d1, d2
    and.b  d2, d0
    move.b  d0, playerPressedInput(a5)
    and.b  d2, d1
    move.b  d1, playerReleasedInput(a5)
    move.b  (a0)+, playerDemoInputRunLength(a5)
    move.l  a0, playerDemoInputCursor(a5)
    rts

/*
 * Scripted steering toward X=$00E0 and a player-dependent Y coordinate. The
 * routine compares signed X/Y rounded down to multiples of 8. P1's Y target is
 * $118; every other record uses $108. Press C on EACH leftward call unless state
 * $50; synthesized pressed input need not be an edge of synthesized held input.
 */
InputProvider_MoveTowardPosition:
    clr.b  playerPressedInput(a5)
    clr.b  playerHeldInput(a5)
    clr.b  playerReleasedInput(a5)
    move.w  recScreenX(a5), d0
    andi.w  #0xFFF8, d0
    cmpi.w  #0xE0, d0
    beq.opt  InputProvider_MoveTowardPositionVertical
    bgt.opt  InputProvider_MoveTowardPositionLeft
    bset  #PadButton_RightBit, playerHeldInput(a5)
    bra.opt  InputProvider_MoveTowardPositionVertical
InputProvider_MoveTowardPositionLeft:
    bset  #PadButton_LeftBit, playerHeldInput(a5)
    cmpi.w  #PlayerState_AttachedAirborne, playerState(a5)
    beq.opt  InputProvider_MoveTowardPositionVertical
    bset  #PadButton_CBit, playerPressedInput(a5)
InputProvider_MoveTowardPositionVertical:
    move.w  #0x108, d1
    cmpa.w  #Player1Record, a5
    bne.opt  InputProvider_MoveTowardPositionUseY
    move.w  #0x118, d1
InputProvider_MoveTowardPositionUseY:
    move.w  recScreenY(a5), d0
    andi.w  #0xFFF8, d0
    cmp.w  d1, d0
    beq.opt  InputProvider_MoveTowardPositionDone
    bgt.opt  InputProvider_MoveTowardPositionUp
    bset  #PadButton_DownBit, playerHeldInput(a5)
    rts
InputProvider_MoveTowardPositionUp:
    bset  #PadButton_UpBit, playerHeldInput(a5)
InputProvider_MoveTowardPositionDone:
    rts

/*
 * Phase $38 clears input. Signed phases below $48 copy horizontal pad input;
 * otherwise pose 1 and secondary-event bit 1 gate ending conversion. Only exact
 * ActivePlayerMask=3 with a non-P1 record selects behavior $18; all other cases
 * use $14. Conversion installs disabled provider/state=0 but RETAINS input bytes.
 */
InputProvider_EventControl:
    cmpi.w  #0x38, ScenePrimarySequenceStep.w
    beq.w  InputProvider_ClearPublishedInput
    cmpi.w  #0x48, ScenePrimarySequenceStep.w
    blt.opt  InputProvider_HorizontalOnly
    cmpi.w  #PlayerPose_Stand, playerInstalledPose(a5)
    bne.w  InputProvider_ClearPublishedInput
    btst  #SceneTransition_SecondaryEventCompleteBit, SceneTransitionFlags.w
    beq.w  InputProvider_ClearPublishedInput
    cmpi.b  #ActivePlayerBothMask, ActivePlayerMask.w
    bne.opt  InputProvider_EventControlPlayer1
    cmpa.w  #Player1Record, a5
    beq.opt  InputProvider_EventControlPlayer1
    bsr.w  InputProvider_AssignTransitionRoutine
    move.w  #ScriptedDisplayRole_WaitCompletion, scriptedDisplayRole(a5)
    clr.w  playerState(a5)
    move.w  #PlayerInputProvider_Disabled, playerInputProviderOffset(a5)
    rts
InputProvider_EventControlPlayer1:
    bsr.w  InputProvider_AssignTransitionRoutine
    move.w  #ScriptedDisplayRole_TrackedAction, scriptedDisplayRole(a5)
    clr.w  playerState(a5)
    move.w  #PlayerInputProvider_Disabled, playerInputProviderOffset(a5)
    rts

/*
 * Read the appropriate physical pad, then retain only Left/Right in current,
 * pressed, and released masks.
 */
InputProvider_HorizontalOnly:
    cmpa.w  #Player1Record, a5
    bne.opt  InputProvider_HorizontalOnlyCheckPlayer2
    bsr.w  InputProvider_ReadPlayer1
    bra.opt  InputProvider_HorizontalOnlyMask
InputProvider_HorizontalOnlyCheckPlayer2:
    cmpa.w  #Player2Record, a5
    bne.opt  InputProvider_HorizontalOnlyDone
    bsr.w  InputProvider_ReadPlayer2
InputProvider_HorizontalOnlyMask:
    andi.b  #PadButton_HorizontalMask, playerPressedInput(a5)
    andi.b  #PadButton_HorizontalMask, playerHeldInput(a5)
    andi.b  #PadButton_HorizontalMask, playerReleasedInput(a5)
InputProvider_HorizontalOnlyDone:
    rts

/*
 * Pose $16, or pose 1 with signed Y<=$100: held AND pressed are Down+C on every
 * call, released=0. Other poses clear input. Pose 1 above $100 converts to ending
 * behavior $14 without clearing existing input; this is not an edge detector.
 */
InputProvider_ForceDownC:
    cmpi.w  #PlayerPose_Hang, playerInstalledPose(a5)
    bne.opt  InputProvider_ForceDownCWait
InputProvider_ForceDownCPress:
    move.b  #PadButton_DownMask+PadButton_CMask, playerPressedInput(a5)
    move.b  #PadButton_DownMask+PadButton_CMask, playerHeldInput(a5)
    clr.b  playerReleasedInput(a5)
    rts
InputProvider_ForceDownCWait:
    cmpi.w  #PlayerPose_Stand, playerInstalledPose(a5)
    bne.w  InputProvider_ClearPublishedInput
    cmpi.w  #0x100, recScreenY(a5)
    ble.s  InputProvider_ForceDownCPress
    bsr.w  InputProvider_AssignTransitionRoutine
    move.w  #ScriptedDisplayRole_TrackedAction, scriptedDisplayRole(a5)
    clr.w  playerState(a5)
    move.w  #PlayerInputProvider_Disabled, playerInputProviderOffset(a5)
    rts

/* Pose 1 converts to behavior $18; every other pose clears input. No countdown
 * lives here. Record selector still chooses P1/P2 by exact record address. */
InputProvider_WaitThenPlayer2Transition:
    cmpi.w  #PlayerPose_Stand, playerInstalledPose(a5)
    bne.w  InputProvider_ClearPublishedInput
    bsr.opt  InputProvider_AssignTransitionRoutine
    move.w  #ScriptedDisplayRole_WaitCompletion, scriptedDisplayRole(a5)
    clr.w  playerState(a5)
    move.w  #PlayerInputProvider_Disabled, playerInputProviderOffset(a5)
    rts

/*
 * Move right until X reaches $00DC, then wait for global phase $3C before
 * installing ending behavior $1C and disabled provider. Signed comparisons;
 * rightward input has pressed/released=0. Successful conversion retains input.
 */
InputProvider_MoveRightThenTransition:
    cmpi.w  #0xDC, recScreenX(a5)
    bge.opt  InputProvider_MoveRightCheckPhase
    clr.b  playerPressedInput(a5)
    move.b  #PadButton_RightMask, playerHeldInput(a5)
    clr.b  playerReleasedInput(a5)
    rts
InputProvider_MoveRightCheckPhase:
    cmpi.w  #0x3C, ScenePrimarySequenceStep.w
    blt.w  InputProvider_ClearPublishedInput
    bsr.opt  InputProvider_AssignTransitionRoutine
    move.w  #ScriptedDisplayRole_EventDeparture, scriptedDisplayRole(a5)
    clr.w  playerState(a5)
    move.w  #PlayerInputProvider_Disabled, playerInputProviderOffset(a5)
    rts

/* Signed X<$BC produces held Right with no edges; otherwise clears all input.
 * No state/selector conversion is performed by this slot. */
InputProvider_MoveRightUntilBC:
    cmpi.w  #0xBC, recScreenX(a5)
    bge.w  InputProvider_ClearPublishedInput
    clr.b  playerPressedInput(a5)
    move.b  #PadButton_RightMask, playerHeldInput(a5)
    clr.b  playerReleasedInput(a5)
    rts

/*
 * P1 full address gets scripted bank A, every other record bank B. The
 * scheduler rereads recType after dispatch, so the new handler runs this frame.
 * Does not clear inputs or initialize any other object fields by itself.
 */
InputProvider_AssignTransitionRoutine:
    cmpa.w  #Player1Record, a5
    bne.opt  InputProvider_AssignPlayer2Transition
    move.w  #ObjectSelector_ScriptedPlayerDisplayA, recType(a5)
    rts
InputProvider_AssignPlayer2Transition:
    move.w  #ObjectSelector_ScriptedPlayerDisplayB, recType(a5)
    rts
