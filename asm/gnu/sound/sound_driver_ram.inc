/*
 * Gunstar Heroes Z80-driver RAM contract viewed through the 68000 window.
 *
 * These are game-driver addresses, not general Mega Drive hardware constants.
 */

    .ifndef GUNSTAR_SOUND_DRIVER_RAM_INC
    .equ GUNSTAR_SOUND_DRIVER_RAM_INC, 1

    .equ SoundZ80_InternalDescriptor4_PlaybackDelay, 0xA001A6

    .equ SoundZ80_RequestState, 0xA01FF6
    .equ SoundZ80_CommandIndex, 0xA01FF7
    .equ SoundZ80_ExternalDpcmBankPointer, 0xA01FF8
    .equ SoundZ80_RepeatAccumulator, 0xA01FFC
    .equ SoundZ80_DacBusy, 0xA01FFD
    .equ SoundZ80_RepeatCount, 0xA01FFE
    .equ SoundZ80_DrumMailbox, 0xA01FFE
    .equ SoundZ80_CommandMailbox, 0xA01FFF

    /* HD PCM descriptor table (32 x 8 bytes) and its table-index tag, which
     * is byte +7 of slot 31: the Z80 never reads it (commands stop at 30). */
    .equ SoundZ80_HdPcmDescriptorTable, 0xA01400
    .equ SoundZ80_HdPcmTableTag, 0xA014FF
    .equ SoundZ80_HdPcmTableBytes, 0x100

    /* Per-stage copies at the start of the pinned HD PCM bank: table 0 is the
     * global table, tables 1..7 follow StageSelectionOffset/4. */
    .equ HdPcmStageTables, 0x100000
    .equ HdPcmStageTableCount, 8

    .equ SoundZ80_RequestPending, 0x80
    .equ SoundZ80_DacBusyBit, 7

    .endif
