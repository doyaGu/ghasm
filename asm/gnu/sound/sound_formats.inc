/* Native music/effect headers and per-channel descriptor views. */
    .ifndef GUNSTAR_SOUND_FORMATS_INC
    .equ GUNSTAR_SOUND_FORMATS_INC, 1

    .equ SoundSongHeader_InstrumentTableOffset, 0x00
    .equ SoundSongHeader_NonPsgChannelCountOffset, 0x02
    .equ SoundSongHeader_PsgChannelCountOffset, 0x03
    .equ SoundSongHeader_TempoMultiplierOffset, 0x04
    .equ SoundSongHeader_TempoOffset, 0x05
    .equ SoundSongHeader_Size, 0x06
    .equ SoundSongDescriptor_StreamOffset, 0x00
    .equ SoundSongDescriptor_Transpose, 0x02
    .equ SoundSongDescriptor_Attenuation, 0x03
    .equ SoundSongDescriptor_Size, 0x04
    /* PSG song descriptors extend the common DAC/FM prefix by two bytes.
     * The loader copies these selectors into the record, not into chip state. */
    .equ SoundSongPsgDescriptor_StreamOffset, SoundSongDescriptor_StreamOffset
    .equ SoundSongPsgDescriptor_Transpose, SoundSongDescriptor_Transpose
    .equ SoundSongPsgDescriptor_Attenuation, SoundSongDescriptor_Attenuation
    .equ SoundSongPsgDescriptor_PitchEffectControl, 0x04
    .equ SoundSongPsgDescriptor_EnvelopeId, 0x05
    .equ SoundSongPsgDescriptor_Size, 0x06
    .equ SoundEffectHeader_InstrumentTableOffset, 0x00
    .equ SoundEffectHeader_TempoMultiplierOffset, 0x02
    .equ SoundEffectHeader_DescriptorCountOffset, 0x03
    .equ SoundEffectHeader_Size, 0x04
    .equ SoundEffectDescriptor_Flags, 0x00
    .equ SoundEffectDescriptor_ChannelControl, 0x01
    .equ SoundEffectDescriptor_StreamOffset, 0x02
    .equ SoundEffectDescriptor_Transpose, 0x04
    .equ SoundEffectDescriptor_Attenuation, 0x05
    .equ SoundEffectDescriptor_Size, 0x06
    .equ SoundFmVoice_Size, 25
    .equ SoundFmVoice_TotalLevelsOffset, 21
    .equ SoundFmVoice_ParameterCount, 20
    .equ SoundFmVoice_OperatorCount, 4
    /* E4: five operands populate six pan-state bytes; step time is duplicated.
     * Mode zero has only its mode operand and leaves the other state intact. */
    .equ SoundPanCommand_Mode, 0
    .equ SoundPanCommand_SequenceId, 1
    .equ SoundPanCommand_Position, 2
    .equ SoundPanCommand_Length, 3
    .equ SoundPanCommand_StepFrames, 4
    .equ SoundPanCommand_ProfileSize, 5
    .equ SoundPanCommand_DisableSize, 1
    .equ SoundFmB4_RetainedSequenceBits, 0x37
    .equ SoundSequence_FirstCommand, 0xe0
    /* E0..FE execute four-byte BRA.W slots; FF enters a nested dispatcher.
     * These sizes describe the native table, not runtime range checks. */
    .equ SoundSequence_InlineCommandCount, 0xff-SoundSequence_FirstCommand
    .equ SoundSequence_CommandSlotBytes, 4
    .equ SoundSequence_ExtendedSelectorCount, 5
    .equ SoundEvent_Rest, 0x80
    .equ SoundEvent_FmNoteOrigin, 0x80
    .equ SoundEvent_PsgNoteOrigin, 0x81
    .equ SoundEvent_PitchIndexMask, 0x7f
    .equ SoundDpcmEvent_FirstRateVariant, 0x89
    .equ SoundDpcmEvent_RateVariantCount, 4
    .equ SoundDpcmEvent_RateVariantCommand, 0x85
    .endif
