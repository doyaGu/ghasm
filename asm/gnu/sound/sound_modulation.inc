/* Installed one-based modulation resources and their consumer grammar.
 * Counts describe pointer tables, not runtime bounds checks. Stream cursors
 * wrap as bytes; a neighbouring resource label is not a stream terminator. */
    .ifndef GUNSTAR_SOUND_MODULATION_INC
    .equ GUNSTAR_SOUND_MODULATION_INC, 1

    .equ sndPitchModulationCount, 8
    .equ sndPsgEnvelopeCount, 14
    .equ sndPanSequenceCount, 3
    .equ FmPitchSequence_CommandRestart, 0x80
    .equ FmPitchSequence_CommandRepeatPrevious, 0x81
    .equ FmPitchSequence_CommandJump, 0x82
    .equ FmPitchSequence_CommandKeyOff, 0x83
    .equ FmPitchSequence_CommandAddScale, 0x84
    .equ FmPitchSequence_CommandOperandOffset, 1
    .equ PsgEnvelope_CommandRestart, 0x80
    .equ PsgEnvelope_CommandHold, 0x81
    .equ PsgEnvelope_CommandJump, 0x82
    .equ PsgEnvelope_CommandEnd, 0x83
    /* The reader has replaced D0's cursor with the command byte. */
    .equ PsgEnvelope_CommandOperandOffset, 1

    .endif
