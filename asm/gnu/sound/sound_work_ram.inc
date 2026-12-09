/*
 * Gunstar Heroes 68000-side sound work RAM.
 *
 * This is game-driver state, not Mega Drive hardware. Channel addresses use
 * the 0x30-byte record layout in sound_channel_fields.inc.
 */

    .ifndef GUNSTAR_SOUND_WORK_RAM_INC
    .equ GUNSTAR_SOUND_WORK_RAM_INC, 1

    .equ SoundWorkRamBase, 0xFFF800
    .equ SoundPriority, 0xFFF800
    .equ SoundTempoCounter, 0xFFF801
    .equ SoundTempoReload, 0xFFF802
    .equ SoundFadeFramesRemaining, 0xFFF804
    .equ SoundFadeStepCounter, 0xFFF806
    .equ SoundPaused, 0xFFF807
    .equ SoundDpcmUpdateActive, 0xFFF808
    .equ SoundPendingCommand, 0xFFF809
    .equ SoundRequestQueue, 0xFFF80A
    .equ SoundEffectContext, 0xFFF80E
    /* FE installs four additive channel-3 frequency words per context.
     * The retained YmTimer names do not mean these words are timer periods. */
    .equ SoundYmTimerSequenceActive, 0xFFF80F
    .equ SoundYmTimerMusicState, 0xFFF810
    .equ SoundYmTimerEffectState, 0xFFF818
    .equ SoundMusicInstrumentTable, 0xFFF820
    .equ SoundEffectInstrumentTable, 0xFFF824
    .equ SoundAttenuationTransition, 0xFFF828
    .equ SoundAttenuationFmStep, 0xFFF829
    .equ SoundAttenuationPsgStep, 0xFFF82A
    /* HD PCM resident-table cache: table index + 1, or 0 when unknown. Song
     * loads and ResetAll clear it; the next sync rereads the Z80 table tag. */
    .equ SoundHdPcmTableCache, 0xFFF82B

    .equ SoundPrimaryChannels, 0xFFF840
    .equ SoundMusicFmChannels, 0xFFF870
    .equ SoundMusicFm4, 0xFFF900
    .equ SoundMusicPsgChannels, 0xFFF990
    .equ SoundMusicPsg3, 0xFFF9F0
    .equ SoundEffectFmChannels, 0xFFFA20
    .equ SoundEffectFm2, 0xFFFA50
    .equ SoundEffectPsg3, 0xFFFB10
    .equ SoundSpecialFmChannel, 0xFFFB40
    .equ SoundSpecialPsgChannel, 0xFFFB70

    .endif
