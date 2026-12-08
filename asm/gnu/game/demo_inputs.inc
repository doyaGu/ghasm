/* Two-byte demo recording rows; playback has no end-of-stream opcode. */

    .ifndef GUNSTAR_GNU_GAME_DEMO_INPUTS_INC
    .set GUNSTAR_GNU_GAME_DEMO_INPUTS_INC,1

/* Active-high held byte followed by provider-call count. Both zero and one
 * hold for one call. Accept all eight input bits, not just this bank's subset. */
    .macro DemoInputRun heldMask, providerCalls
    .if (\heldMask) < 0 || (\heldMask) > 255
    .error "demo held mask must fit one byte"
    .endif
    .if (\providerCalls) < 0 || (\providerCalls) > 255
    .error "demo run length must fit one byte"
    .endif
    .byte \heldMask, \providerCalls
    .endm

    .endif
