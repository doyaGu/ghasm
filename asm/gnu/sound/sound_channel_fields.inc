/*
 * Gunstar Heroes 68000 sound-channel record fields.
 *
 * Channel records are 0x30 bytes and are not game-object records. DAC, FM,
 * and PSG update loops share most of this layout; offset 0x10 has a
 * channel-type-specific interpretation.
 */

    .ifndef GUNSTAR_SOUND_CHANNEL_FIELDS_INC
    .equ GUNSTAR_SOUND_CHANNEL_FIELDS_INC, 1

    .equ sndRecordSize, 0x30

    /* Core stream state shared by the channel interpreters. */
    .equ sndFlags, 0x00
    .equ sndFlagsAndChannelControl, 0x00
    .equ sndChannelControl, 0x01
    /* YM channel code (bit 2 selects port II) or PSG latch selector. */
    .equ SoundChannel_Fm3, 0x02
    .equ SoundChannel_Fm4, 0x04
    .equ SoundChannel_PsgNoise, 0xE0
    .equ sndTempoMultiplier, 0x02
    .equ sndPitchScale, 0x03
    .equ sndStreamCursor, 0x04
    .equ sndTranspose, 0x08
    .equ sndAttenuation, 0x09
    .equ sndTransposeAndAttenuation, 0x08
    .equ sndPitchEffectControl, 0x0A
    .equ SoundPitchEffect_SweepEnabledBit, 7 /* set by the start/enable pitch-sequence commands */
    .equ sndFmInstrumentId, 0x0B /* zero-based voice index */
    .equ sndPsgEnvelopeId, 0x0B /* zero = base level; otherwise one-based envelope */
    .equ sndVoiceOrEnvelopeId, 0x0B
    .equ sndPsgEnvelopeCursor, 0x0C
    .equ sndCallStackPointer, 0x0D
    .equ sndDurationCounter, 0x0E
    .equ sndDurationReload, 0x0F
    .equ sndDpcmSampleId, 0x10
    .equ sndBasePitch, 0x10
    .equ sndGateCounter, 0x12
    .equ sndGateReload, 0x13
    .equ sndPitchSweepSequence, 0x14
    .equ sndPitchSweepSequence_Delay, 0x00
    .equ sndPitchSweepSequence_StepTimer, 0x01
    .equ sndPitchSweepSequence_Delta, 0x02
    .equ sndPitchSweepSequence_StepCount, 0x03
    .equ sndPitchSweepDelay, 0x18
    .equ sndPitchSweepStepTimer, 0x19
    .equ sndPitchSweepDelta, 0x1A
    .equ sndPitchSweepStepsRemaining, 0x1B
    .equ sndPitchSweepOffset, 0x1C
    .equ sndPitchBias, 0x1E
    .equ sndPanMode, 0x1F
    .equ sndPanSequenceId, 0x20
    .equ sndInstrumentTableBase, 0x20
    .equ sndPanPosition, 0x21
    .equ sndPanLength, 0x22
    .equ sndPanStepFrames, 0x23
    .equ sndPanFrameCounter, 0x24
    .equ sndFmAlgorithmFeedback, 0x25
    .equ sndPsgNoiseCommand, 0x25
    .equ sndPitchSequenceCursor, 0x26
    .equ sndYmB4Value, 0x27
    .equ sndLoopCounters, 0x28
    /* Tail union: eight loop bytes or two downward-growing call cursors.
     * At call depth two, loop slot 0 shares the high byte of the saved cursor.
     * Native ROM streams clear it by exhausting the loop before F9 pops.
     * A third call would overwrite +$24..+$27; there is no overflow check. */
    .equ sndLoopCounterCount, 8
    .equ sndCallCursorBytes, 4
    .equ sndCallStackInitial, sndRecordSize

    /* Bit positions in sndFlags. */
    .equ sndFlagSwapStateBit, 0
    .equ sndFlagReleasedBit, 1
    .equ sndFlagSuppressedBit, 2
    .equ sndFlagHoldBit, 4
    .equ sndFlagActiveBit, 7

    .endif
