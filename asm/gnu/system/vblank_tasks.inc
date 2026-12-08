/* Full-update input latch; the request byte aliases the sound driver's paused
 * state. Bit 6 is set while gameplay accepts Start (pause latch), the button
 * remap and pause-time HUD/debug input; bit 7 is the paused/frozen state.
 */
    .ifndef GUNSTAR_VBLANK_TASKS_INC
    .set GUNSTAR_VBLANK_TASKS_INC,1
    .equ VBlankControl_Player1Bit, 0
    .equ VBlankControl_Player2Bit, 1
    .equ VBlankControl_EnabledBit, 6
    .equ VBlankControl_PausedBit, 7
    .equ VBlankControl_PauseRequest, 0x01
    .equ VBlankControl_ResumeRequest, 0x80
    .endif
