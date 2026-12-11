/* MODULE OWNERSHIP */
/* @module player_object_update $00F158 $00F212 */
/* @region m68k_code player_record_update $00F158 $00F194 */
/* @region m68k_code player_direction_reversal_dispatch $00F194 $00F1A2 */
/* @region pointer_table player_direction_reversal_table $00F1A2 $00F1A8 */
/* @region m68k_code player_direction_reversal_states $00F1A8 $00F212 */
/* @external PlayerAPressModeCycle_Update $00F500 */
/* @external PlayerBoundary_ResolveEnabledAxes $012BA0 */
/* @external PlayerCollisionStateDispatch $01212A */
/* @external PlayerHealthDamageAndStateDispatch $00F64E */
/* @external PlayerPose_InstallRequested $016BF6 */
/* @external PlayerPostStateDispatch $011560 */
/* @external PlayerSurfaceContact_UpdateClass $00F5D0 */
/* @external PlayerTimer7C_UpdateFlags $00F61A */
/* END MODULE OWNERSHIP */
/*
 * On-foot player frame pipeline and its direction-reversal input parser.
 * Collision, primary action and post-state geometry can each request a pose;
 * install after every pass before the fixed record reaches the SAT builder.
 * Mine-cart and linked-player handlers own their separate phase domains.
 */

    .section .rom.player_object_update,"ax",@progbits

    .global PlayerCharacterRecord_Update

    .extern PlayerAPressModeCycle_Update
    .extern PlayerBoundary_ResolveEnabledAxes
    .extern PlayerCollisionStateDispatch
    .extern PlayerHealthDamageAndStateDispatch
    .extern PlayerPose_InstallRequested
    .extern PlayerPostStateDispatch
    .extern PlayerSurfaceContact_UpdateClass
    .extern PlayerTimer7C_UpdateFlags

    .include "../../gnu/game_ram.inc"
    .include "../../gnu/hardware/input.inc"
    .include "../../gnu/game/player_fields.inc"

/*
 * @input A5 active fixed player record; on-foot state domain
 * @trash D0-D7 A0-A4
 * @preserve A5-A6
 * @effect Mode input, direction parser, collision/bounds, action/weapon/contact,
 *         three pose installations, post-state motion and timed-effect flags
 * @note Mode input runs BEFORE pause gating. Paused frames skip all later passes.
 *       Call order is fixed; primary transitions affect this frame's post-state,
 *       not the collision dispatch already completed. Upper SR unchanged;
 *       paused NZVC=$8, X from mode input; active CCR/X follow the final timer path.
 */
PlayerCharacterRecord_Update:
    .if GH_EXTRA_CONTROLS
    jsr  ExtraControls_ShotChange.l  /* MODE, or C while paused: free <-> fixed shot */
    .endif
    bsr.w  PlayerAPressModeCycle_Update
    tst.b  RuntimeControlFlags.w
    bpl.opt  PlayerCharacterRecord_Update.continue
    rts
PlayerCharacterRecord_Update.continue:
    bsr.opt  PlayerDirectionReversal_Update
    bsr.w  PlayerCollisionStateDispatch
    jsr  PlayerPose_InstallRequested
    bsr.w  PlayerBoundary_ResolveEnabledAxes
    bsr.w  PlayerSurfaceContact_UpdateClass
    bsr.w  PlayerHealthDamageAndStateDispatch
    jsr  PlayerPose_InstallRequested
    bsr.w  PlayerPostStateDispatch
    jsr  PlayerPose_InstallRequested
    bra.w  PlayerTimer7C_UpdateFlags

PlayerDirectionReversal_Update:
/*
 * States Idle/WaitOpposite/Ready are $00/$04/$08 byte offsets; ASR converts
 * them to the entry-relative word table. Invalid state offsets are unchecked.
 * Accepted input overwrites the diagonal with the final horizontal direction.
 */
    move.w  playerDirectionSequenceState(a5), d0
    asr.w  #0x1, d0
    lea.l  PlayerDirectionReversal_Table(pc, d0.w), a0
    adda.w  (a0), a0
    jmp  (a0)

PlayerDirectionReversal_Table:
PlayerDirectionReversal_Table.WaitForDiagonalInput:
    .2byte  PlayerDirectionReversal_WaitDiagonal-PlayerDirectionReversal_Table.WaitForDiagonalInput
PlayerDirectionReversal_Table.WaitForOppositeInput:
    .2byte  PlayerDirectionReversal_WaitOpposite-PlayerDirectionReversal_Table.WaitForOppositeInput
PlayerDirectionReversal_Table.CountdownWindow:
    .2byte  PlayerDirectionReversal_Countdown-PlayerDirectionReversal_Table.CountdownWindow

PlayerDirectionReversal_WaitDiagonal:
/*
 * Low input nibble is U/D/L/R. Accept Down+Right ($0A) or Down+Left
 * ($06), remember the direction, and open a ten-frame continuation window.
 */
    move.b  playerHeldInput(a5), d1
    andi.b  #PadButton_DirectionMask, d1
    cmpi.b  #PadButton_DownMask|PadButton_RightMask, d1
    beq.opt  PlayerDirectionReversal_WaitDiagonal.advance
    cmpi.b  #PadButton_DownMask|PadButton_LeftMask, d1
    bne.opt  PlayerDirectionReversal_Countdown
PlayerDirectionReversal_WaitDiagonal.advance:
    move.b  d1, playerDirectionSequenceAcceptedInput(a5)
    move.b  #PlayerDirectionSequence_WindowFrames, playerDirectionSequenceTimer(a5)
    addq.w  #PlayerDirectionSequence_WaitOpposite, playerDirectionSequenceState(a5)
    rts

PlayerDirectionReversal_WaitOpposite:
/*
 * Continue only with the opposite horizontal direction: Right after
 * Down+Left, or Left after Down+Right.
 */
    move.b  playerHeldInput(a5), d1
    andi.b  #PadButton_DirectionMask, d1
    cmpi.b  #PadButton_RightMask, d1
    beq.opt  PlayerDirectionReversal_WaitOpposite.check_right
    cmpi.b  #PadButton_LeftMask, d1
    bne.opt  PlayerDirectionReversal_Countdown
    btst  #PadButton_RightBit, playerDirectionSequenceAcceptedInput(a5)
    bne.b  PlayerDirectionReversal_WaitDiagonal.advance
    bra.opt  PlayerDirectionReversal_Countdown
PlayerDirectionReversal_WaitOpposite.check_right:
    btst  #PadButton_LeftBit, playerDirectionSequenceAcceptedInput(a5)
    bne.b  PlayerDirectionReversal_WaitDiagonal.advance

/*
 * Countdown serves invalid inputs and Ready. A decrement to zero retains the
 * phase until the NEXT call; WaitOpposite tests success even with timer zero.
 * Success reloads the same window for Ready, which no longer checks input.
 */
PlayerDirectionReversal_Countdown:
    move.b  playerDirectionSequenceTimer(a5), d0
    beq.opt  PlayerDirectionReversal_Countdown.reset
    subq.b  #0x1, d0
    move.b  d0, playerDirectionSequenceTimer(a5)
    rts
PlayerDirectionReversal_Countdown.reset:
    clr.w  playerDirectionSequenceState(a5)
    rts
