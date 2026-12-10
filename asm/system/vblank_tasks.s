/* MODULE OWNERSHIP */
/* @module vblank_tasks $000C36 $000CCA */
/* @region m68k_code VBlank_UpdateControlLatch $000C36 $000C88 */
/* @region m68k_code VBlank_RunDeferredAndSoundTasks $000C88 $000CCA */
/* @external SoundCommandQueue_Enqueue $003196 */
/* @external SoundDriver_Update $065600 */
/* END MODULE OWNERSHIP */
/*
 * Per-frame control-latch and deferred-sound tasks.
 *
 * Control/pause input runs only after controller polling on the full update.
 * Deferred sound and driver service also run on the overrun path. The latch
 * publishes pause/resume in SoundPaused's shared byte; the sound driver owns
 * channel muting/restoration. A busy driver does not suppress deferred enqueue.
 */

    .section .rom.vblank_tasks,"ax",@progbits
    .global VBlank_UpdateControlLatch
    .global VBlank_RunDeferredAndSoundTasks

    .include "../gnu/game_ram.inc"
    .include "../gnu/system/vblank_tasks.inc"
    .include "../gnu/game/frontend.inc"

    .extern SoundCommandQueue_Enqueue
    .extern SoundDriver_Update
    .extern SoundDriver_SyncHdPcmTable

    /* Game states that keep the selected stage's HD PCM table resident, as
     * bits of GameStateTableOffset/4: AttractGameplay, StageEntry, Gameplay,
     * GameOver and StageComplete. Every other state uses the global table. */
    .equ HdPcmStageStateMask, (1<<(GameState_AttractGameplay/4))|(1<<(GameState_StageEntry/4))|(1<<(GameState_Gameplay/4))|(1<<(GameState_GameOver/4))|(1<<(GameState_StageComplete/4))

/* @trash D0-D1
 * @preserve D2-D7 A0-A6
 * @effect Toggle RuntimeControlFlags bit 7 and publish pause/resume code only
 *         on selected controller Start edges while bit 6 is enabled; no ports.
 * @note SP balanced; upper 24 bits of D0/D1 and upper SR retained, X retained.
 *       Disabled: D1 unchanged, Z=1, N follows flags, VC=0.
 *       No Start: NZ follows selected pressed byte, VC=0. Toggle sets NZVC=$0
 *       for pause/$8 for resume; transition byte persists until driver handling.
 * Bit 6 arms this edge latch and bits 0/1 select which controllers contribute
 * pressed input.  A pressed bit 7 toggles the sign bit (bit 7) of
 * RuntimeControlFlags and records transition code $01 or $80; other frames
 * leave the latch untouched.
 */
VBlank_UpdateControlLatch:
    move.b  RuntimeControlFlags.w,d0
    btst    #VBlankControl_EnabledBit,d0
    beq.opt   VBlankControl_Return
    clr.b   d1
    btst    #VBlankControl_Player1Bit,d0
    beq.opt   VBlankControl_CheckPlayer2
    or.b    Controller1_Pressed.w,d1
VBlankControl_CheckPlayer2:
    btst    #VBlankControl_Player2Bit,d0
    beq.opt   VBlankControl_EvaluatePressed
    or.b    Controller2_Pressed.w,d1
VBlankControl_EvaluatePressed:
    tst.b   d1
    bpl.opt   VBlankControl_Return
    tst.b   d0
    bmi.opt   VBlankControl_ClearLatch
    bset    #VBlankControl_PausedBit,d0
    move.b  d0,RuntimeControlFlags.w
    move.b  #VBlankControl_PauseRequest,RuntimeControlTransitionCode.w
    rts
VBlankControl_ClearLatch:
    bclr    #VBlankControl_PausedBit,d0
    move.b  d0,RuntimeControlFlags.w
    move.b  #VBlankControl_ResumeRequest,RuntimeControlTransitionCode.w
VBlankControl_Return:
    rts

/* @input A3 Conservative inherited sound-driver restore cursor on its special-FM
 *           effect path; the local deferred scheduler does not read it.
 * @trash D0-D7 A0-A6
 * @effect Decrement any nonzero delay word (including negative/wrapped values),
 *         or retry the pending byte; clear it only on enqueue Z=0. Independently
 *         bracket a non-busy SoundDriver_Update with the in-progress byte;
 *         with per-stage HD PCM tables, first sync the resident table to the
 *         current game state.
 *         Inherits driver channel RAM and Z80/YM2612/PSG hardware effects.
 * @note No retry on the decrement-to-zero call: earliest enqueue is next call.
 *       Sound guard tests nonzero, not sign; it guards only driver reentry.
 *       Local stack balanced/upper SR retained; driver register/CCR/return
 *       behavior delegated. Busy path preserves all GP except D0 low word;
 *       final NZ follows guard byte, VC=0, X follows decrement or incoming X.
 * @note not inputs: D3 D4 D5 - all 27 native song headers have six non-PSG
 *       channels, so song initialization defines flags/tempo/duration before
 *       PSG use. The static bound also follows an impossible zero-count header.
 *       The driver's conditional restore-cursor dependency remains delegated;
 *       this wrapper is not a universal sound-state or hardware timing proof.
 * Deferred sound is a retrying VBlank handoff: the delay counts down first,
 * and the deferred byte is cleared only when SoundCommandQueue_Enqueue accepts
 * it (Z clear).  SoundDriverUpdateInProgress guards the driver call itself and
 * is cleared only after SoundDriver_Update returns.
 */
VBlank_RunDeferredAndSoundTasks:
    move.w  DeferredSoundDelay.w,d0
    beq.opt   VBlankDeferred_TryCommand
    subq.w  #1,d0
    move.w  d0,DeferredSoundDelay.w
    bra.opt   VBlankDeferred_RunSoundDriver
VBlankDeferred_TryCommand:
    move.b  DeferredSoundCommand.w,d0
    beq.opt   VBlankDeferred_RunSoundDriver
    jsr     SoundCommandQueue_Enqueue.l
    beq.opt   VBlankDeferred_RunSoundDriver
    clr.b   DeferredSoundCommand.w
VBlankDeferred_RunSoundDriver:
    tst.b   SoundDriverUpdateInProgress.w
    bne.opt   VBlankDeferred_Return
    move.b  #1,SoundDriverUpdateInProgress.w
    .if GH_PER_STAGE_SAMPLES
    bsr.s   VBlank_SelectHdPcmTable
    jsr     SoundDriver_SyncHdPcmTable.l
    .endif
    jsr     SoundDriver_Update.l
    clr.b   SoundDriverUpdateInProgress.w
VBlankDeferred_Return:
    rts

    .if GH_PER_STAGE_SAMPLES
/* @trash D1-D2
 * @effect D0.l = HD PCM table index: StageSelectionOffset/4 + 1 in stage game
 *         states with a valid selection ($00..$18), else 0 (global table).
 */
VBlank_SelectHdPcmTable:
    moveq   #0,d0
    move.w  GameStateTableOffset.w,d1
    lsr.w   #2,d1
    move.l  #HdPcmStageStateMask,d2
    btst    d1,d2
    beq.s   VBlankHdPcm_Return
    move.w  StageSelectionOffset.w,d1
    cmpi.w  #StageSelection_FinalStage,d1
    bhi.s   VBlankHdPcm_Return
    lsr.w   #2,d1
    addq.w  #1,d1
    move.w  d1,d0
VBlankHdPcm_Return:
    rts
    .endif
