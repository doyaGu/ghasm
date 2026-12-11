/* MODULE OWNERSHIP */
/* @module sound_driver $065600 $0666B4 */
/* @region m68k_code sound_driver_update $065600 $065604 */
/* @region m68k_code sound_driver_reload $065604 $065608 */
/* @region m68k_code sound_driver_update_channels $065608 $0656C0 */
/* @region m68k_code dpcm_channel_update $0656C0 $06575A */
/* @region structured_data z80_dpcm_delay_table $06575A $06575E */
/* @region m68k_code fm_channel_update $06575E $065788 */
/* @region m68k_code fm_channel_read_next_event $065788 $0657BE */
/* @region m68k_code fm_channel_decode_note_frequency $0657BE $0657F0 */
/* @region m68k_code sound_channel_set_duration $0657F0 $065808 */
/* @region m68k_code fm_channel_commit_rest_event $065808 $065810 */
/* @region m68k_code sound_channel_commit_event $065810 $065858 */
/* @region m68k_code sound_channel_update_gate_timer $065858 $065880 */
/* @region m68k_code sound_channel_update_pitch_sweep $065880 $0658D0 */
/* @region m68k_code fm_channel_load_base_pitch_or_rest $0658D0 $0658DC */
/* @region m68k_code fm_channel_update_effect_pitch $0658DC $0658E4 */
/* @region m68k_code fm_channel_write_pitch_if_allowed $0658E4 $06592E */
/* @region m68k_code sound_channel_compute_effective_pitch $06592E $065996 */
/* @region m68k_code FmPitchSequence_AbortCaller $065996 $06599A */
/* @region m68k_code fm_pitch_sequence_commands $06599A $0659D0 */
/* @region m68k_code fm_channel_write_special_mode_frequencies $0659D0 $065A14 */
/* @region structured_data ch3_frequency_registers $065A14 $065A1C */
/* @region m68k_code fm_panning_update_on_note_trigger $065A1C $065A2E */
/* @region m68k_code FmPanning_NoteTriggerDispatch $065A2E $065A36 */
/* @region m68k_code fm_panning_update_on_sustain $065A36 $065A48 */
/* @region m68k_code FmPanning_SustainDispatch $065A48 $065A50 */
/* @region m68k_code FmPanning_RestartSequence $065A50 $065AB4 */
/* @region pointer_table pan_sequence_table $065AB4 $065AC0 */
/* @region structured_data pan_sequences $065AC0 $065ACA */
/* @region m68k_code sound_pause_update $065ACA $065B86 */
/* @region m68k_code sound_command_select_highest_priority_request $065B86 $065BC8 */
/* @region m68k_code sound_command_dispatch_065BC8 $065BC8 $065DDA */
/* @region structured_data song_channel_init_bytes $065DDA $065DE6 */
/* @region m68k_code sound_effect_load_command $065DE6 $065EAC */
/* @region structured_data sound_music_channel_ptrs $065EAC $065EEC */
/* @region m68k_code sound_command_load_third_bank_entry_unreachable $065EEC $065FA0 */
/* @region structured_data sound_unused_channel_ptrs $065FA0 $065FB8 */
/* @region m68k_code sound_effect_channel_restore $065FB8 $0660FA */
/* @region m68k_code sound_fade_update $0660FA $066174 */
/* @region m68k_code sound_tempo_delay_active_channels $066174 $0661A8 */
/* @region m68k_code ym2612_reset_channel_parameters $0661A8 $0661DC */
/* @region m68k_code ym2612_silence_all_channels $0661DC $06621C */
/* @region m68k_code sound_driver_reset_all $06621C $06624E */
/* @region m68k_code sound_driver_reset_preserving_priority $06624E $06627C */
/* @region m68k_code sound_driver_load_z80_and_reset $06627C $0662F0 */
/* @region m68k_code fm_channel_key_on_if_allowed $0662F0 $06630C */
/* @region m68k_code fm_channel_key_off_if_allowed $06630C $066318 */
/* @region m68k_code fm_channel_key_off $066318 $066322 */
/* @region m68k_code fm_channel_key_off_return $066322 $066324 */
/* @region m68k_code ym2612_write_channel_register_if_unsuppressed $066324 $06633C */
/* @region m68k_code ym2612_write_port0_register $06633C $06634E */
/* @region m68k_code ym2612_write_channel_register_no_bus $06634E $06635A */
/* @region m68k_code ym2612_write_port0_no_bus $06635A $066376 */
/* @region m68k_code ym2612_write_channel_register_port1_no_bus $066376 $066380 */
/* @region m68k_code ym2612_write_port1_no_bus $066380 $06639E */
/* @region m68k_code sound_z80_bus_acquire_when_driver_idle $06639E $0663D0 */
/* @region m68k_code sound_attenuation_transition_update $0663D0 $066468 */
/* @region structured_data fm_fnumber_table $066468 $066480 */
/* @region m68k_code psg_channel_update $066480 $0664A6 */
/* @region m68k_code psg_channel_read_next_event $0664A6 $0664DA */
/* @region m68k_code psg_channel_decode_note_tone $0664DA $06650A */
/* @region m68k_code psg_channel_load_base_tone_or_rest $06650A $066516 */
/* @region m68k_code psg_channel_write_effect_tone $066516 $06651C */
/* @region m68k_code psg_channel_write_tone_if_allowed $06651C $066556 */
/* @region m68k_code psg_envelope_update_if_selected $066556 $06655E */
/* @region m68k_code psg_envelope_update_channel $06655E $0665C8 */
/* @region m68k_code psg_envelope_return $0665C8 $0665CA */
/* @region m68k_code PsgEnvelope_HandleHeldNote $0665CA $0665D8 */
/* @region m68k_code PsgEnvelope_End $0665D8 $0665FA */
/* @region m68k_code psg_channel_key_off $0665FA $06660E */
/* @region m68k_code psg_channel_key_off_return $06660E $066610 */
/* @region m68k_code psg_channels_silence_all $066610 $066628 */
/* @region structured_data psg_tone_table $066628 $0666B4 */
/* @external FmChannel_ApplyTotalLevels $068826 */
/* @external FmChannel_LoadInstrument $0687B4 */
/* @external PitchModulationPointers $068BD4 */
/* @external PsgEnvelopePointers $068C98 */
/* @external SongPointerTable $068F42 */
/* @external SoundCommandPriorities $068FAE */
/* @external SoundEffectPointerTable $069028 */
/* @external SoundPayload_MainBank $069128 */
/* @external SoundSequence_DispatchCommand $0685DC */
/* @external MainRomDpcmBankPadding $07FB0C */
/* @external MainRomDpcmDescriptorTable $078914 */
/* @external Z80Driver_Image $0666B4 */
/* END MODULE OWNERSHIP */
/*
 * 68000-side sound driver. VBlank enters here to service pending requests,
 * advance DAC/FM/PSG channel records, manage fades, reload the Z80 payload, and
 * perform YM2612/PSG writes. Sequence commands and voice loading belong to
 * sound_command_runtime.s; the asynchronous PCM player is z80_driver.z80.
 * Runtime channel state uses the shared $30-byte layout defined in
 * sound_channel_fields.inc; aliases document fields whose meaning depends on
 * whether the active record is DAC, FM, PSG, music, or a sound effect.
 * Song/effect descriptors come from the editable sound bank through its
 * generated payload wrapper. Z80Driver_Image names the separately assembled
 * player and internal PCM bank copied by SoundDriver_LoadZ80AndReset.
 */

/* @gnu_z80_bank_bytes MainRomDpcmBank MainRomDpcmDescriptorTable END=MainRomDpcmBankPadding */
    .section .rom.sound_driver,"ax",@progbits

    .global SoundDriver_Update
    .global SoundDriver_Reload
    .if GH_PER_STAGE_SAMPLES
    .global SoundDriver_SyncHdPcmTable
    .endif
    .global SoundDriver_UpdateChannels
    .global SoundMusicChannelRecordPointers
    .global Ym2612_ResetChannelParameters
    .global FmChannel_KeyOffIfAllowed
    .global Ym2612_WriteChannelRegisterIfUnsuppressed
    .global Ym2612_WritePort0Register
    .global Ym2612_WriteChannelRegister_NoBus
    .global SoundZ80Bus_AcquireWhenDriverIdle
    .global PsgChannel_KeyOff

    .extern FmChannel_ApplyTotalLevels
    .extern FmChannel_LoadInstrument
    .extern PitchModulationPointers
    .extern PsgEnvelopePointers
    .extern SongPointerTable
    .extern SoundCommandPriorities
    .extern SoundEffectPointerTable
    .extern SoundPayload_MainBank
    .extern SoundSequence_DispatchCommand
    .extern MainRomDpcmBank_WindowLow
    .extern MainRomDpcmBank_WindowHigh
    .extern MainRomDpcmBank_SerialHigh
    .extern MainRomDpcmBank_SerialLowBit
    .extern Z80Driver_Image

/*
 * Main update entry and DPCM channel pass.
 */

#include "../gnu/hardware.inc"
    .include "../gnu/sound/sound_driver_ram.inc"
    .include "../gnu/sound/sound_work_ram.inc"
    .include "../gnu/sound/sound_channel_fields.inc"
    .include "../gnu/sound/sound_control.inc"
    .include "../gnu/sound/sound_formats.inc"
    .include "../gnu/sound/sound_modulation.inc"
    .if GH_PAL_TEMPO
    .include "../gnu/game_ram.inc"
    .endif

    .equ SoundPitch_SeqIdMask, 0x7F
    .equ SoundPanMode_OneShot, 2
    .equ YmB4_StereoCenter, 0xC0
    .equ SoundYm_Port1Bit, 2
    .equ Psg_AttenSilenceMask, 0x1F
    /* Sign-extension bias converting positive 24-bit $FFF800+ symbols to .w. */
    .equ SoundRamW, -0x1000000

/* @input Sound globals, queues and 24 channel slots; valid streams/resources.
 * @trash D0-D7 A0-A5
 * @preserve A6
 * @effect VBlank-facing tail entry to UpdateChannels, including pause gating,
 *         request dispatch, ordered channel service and YM/PSG/Z80 submissions.
 * @note Same SP/CCR and inherited-A3 control-command domain as UpdateChannels.
 */
SoundDriver_Update:
    jmp  SoundDriver_UpdateChannels(pc)

/* @trash D0-D3 A0-A1
 * @preserve D4-D7 A2-A6
 * @effect Copy $1F28 bytes to Z80 RAM, install external-bank pointer, pulse
 *         reset and release bus; then perform ResetAll's $390-byte RAM clear
 *         and FM/PSG silence. Other Z80 trailer bytes are not initialized here.
 *         A consumed mailbox stays idle, but positive external RequestState
 *         can survive with no player left to clear it. A negative mailbox is
 *         selected again after reset; a later global request can replace it.
 * @note SP balanced; upper SR retained, CCR=$08. A1=$00A01F28. Bus/DAC-idle
 *       retries have no bounded duration; this is not a PCM playback contract.
 */
SoundDriver_Reload:
    jmp  SoundDriver_LoadZ80AndReset(pc)

    .if GH_PER_STAGE_SAMPLES
/* @input D0.b HD PCM table index: 0 global, 1..7 stage tables.
 * @trash D0-D1 A0-A1
 * @preserve D2-D7 A2-A6
 * @effect Make the requested table resident in Z80 RAM $1400. A matching
 *         cache returns at once; an unknown cache reads the Z80 tag byte. A
 *         switch copies 256 bytes from HdPcmStageTables and pulses Z80 reset
 *         so no descriptor is read half old, half new; playing PCM stops and
 *         queued mailbox commands survive. Run from VBlank sound context only.
 * @note Bus/DAC-idle retries have no bounded duration. A switch costs about
 *       6,000 cycles and only happens when the game enters or leaves a stage.
 */
SoundDriver_SyncHdPcmTable:
    move.b  (SoundHdPcmTableCache+SoundRamW).w, d1
    beq.s  SoundHdPcm_ReadResidentTag
    subq.b  #1, d1
    cmp.b  d0, d1
    beq.s  SoundHdPcm_Return
    jsr  SoundZ80Bus_AcquireWhenDriverIdle(pc)
    bra.s  SoundHdPcm_CopyTable
SoundHdPcm_ReadResidentTag:
    jsr  SoundZ80Bus_AcquireWhenDriverIdle(pc)
    cmp.b  SoundZ80_HdPcmTableTag.l, d0
    beq.s  SoundHdPcm_ReleaseBus
SoundHdPcm_CopyTable:
    moveq  #0, d1
    move.b  d0, d1
    lsl.w  #8, d1
    lea.l  HdPcmStageTables.l, a0
    adda.w  d1, a0
    lea.l  SoundZ80_HdPcmDescriptorTable.l, a1
    move.w  #SoundZ80_HdPcmTableBytes-1, d1
SoundHdPcm_CopyLoop:
    move.b  (a0)+, (a1)+
    dbra  d1, SoundHdPcm_CopyLoop
    move.w  #Z80_Reset_Assert, Z80_Reset.l
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    move.w  #Z80_Reset_Release, Z80_Reset.l
SoundHdPcm_ReleaseBus:
    move.w  #Z80_BusRequest_Release, Z80_BusRequest.l
    addq.b  #1, d0
    move.b  d0, (SoundHdPcmTableCache+SoundRamW).w
SoundHdPcm_Return:
    rts
    .endif

/* @input Sound globals/queues and valid streams/resources in 24 scheduler slots.
 *        StopAll's inherited A3 cursor must satisfy its raw restore contract.
 * @trash D0-D7 A0-A5
 * @preserve A6
 * @effect Clear context, then pause path returns before globals/channel ticks.
 *         Otherwise attenuation -> tempo -> fade -> request selection/dispatch
 *         -> primary DAC/FM/PSG -> effect FM/PSG -> eight special slots.
 *         Service requires active, not unsuppressed; context is 0/$80/$40.
 * @note SP balanced for returning trusted streams; CCR is path-dependent.
 *       DAC E3/F2 aborts this pass before the DAC-marker clear and FM/PSG slots.
 *       Normal pass ends A5=$00FFFC90, D7.w=$FFFF, context=$40. The RAM reset
 *       footprint is smaller than the scheduler; native special constructors
 *       populate only two slots. Indexed downstream bounds remain incomplete.
 */
SoundDriver_UpdateChannels:
    .if GH_OPTIMIZE
    clr.b  (SoundEffectContext+SoundRamW).w
    tst.b  (SoundPaused+SoundRamW).w
    .else
    clr.b  SoundEffectContext.l
    tst.b  SoundPaused.l
    .endif
    bne.w  SoundPause_Update
    jsr  SoundAttenuationTransition_Update(pc)
    jsr  SoundTempo_DelayActiveChannels(pc)
    jsr  SoundFade_Update(pc)
    .if GH_OPTIMIZE
    tst.l  (SoundRequestQueue+SoundRamW).w
    .else
    tst.l  SoundRequestQueue.l
    .endif
    beq.s  SoundDriver_UpdateChannelBanks
    jsr  SoundCommand_SelectHighestPriorityRequest(pc)
SoundDriver_UpdateChannelBanks:
    jsr  SoundCommand_DispatchPending(pc)
/*
 * The primary ten-record bank is 1 DAC/Z80-sample stream, 6 FM slots and
 * 3 PSG streams. Song headers install the first record plus five FM slots,
 * so the sixth FM slot is normally inactive for a song.
 */
    .if GH_OPTIMIZE
    lea.l  (SoundPrimaryChannels+SoundRamW).w, a5
    .else
    lea.l  SoundPrimaryChannels.l, a5
    .endif
    tst.b  sndFlags(a5)
    bpl.s  SoundDriver_BeginMusicFmPass
    jsr  DpcmChannel_Update(pc)
SoundDriver_BeginMusicFmPass:
    .if GH_OPTIMIZE
    clr.b  (SoundDpcmUpdateActive+SoundRamW).w
    .else
    clr.b  SoundDpcmUpdateActive.l
    .endif
    moveq  #Sound_MusicFmChannelCount-1, d7
SoundDriver_MusicFmLoop:
    adda.w  #sndRecordSize, a5
    tst.b  sndFlags(a5)
    bpl.s  SoundDriver_NextMusicFm
    jsr  FmChannel_Update(pc)
SoundDriver_NextMusicFm:
    dbra  d7, SoundDriver_MusicFmLoop
SoundDriver_BeginMusicPsgPass:
    moveq  #Sound_MusicPsgChannelCount-1, d7
SoundDriver_MusicPsgLoop:
    adda.w  #sndRecordSize, a5
    tst.b  sndFlags(a5)
    bpl.s  SoundDriver_NextMusicPsg
    jsr  PsgChannel_Update(pc)
SoundDriver_NextMusicPsg:
    dbra  d7, SoundDriver_MusicPsgLoop
SoundDriver_BeginEffectFmPass:
    .if GH_OPTIMIZE
    move.b  #Sound_ContextEffect, (SoundEffectContext+SoundRamW).w
    .else
    move.b  #Sound_ContextEffect, SoundEffectContext.l
    .endif
    moveq  #Sound_EffectFmChannelCount-1, d7
SoundDriver_EffectFmLoop:
    adda.w  #sndRecordSize, a5
    tst.b  sndFlags(a5)
    bpl.s  SoundDriver_NextEffectFm
    jsr  FmChannel_Update(pc)
SoundDriver_NextEffectFm:
    dbra  d7, SoundDriver_EffectFmLoop
SoundDriver_BeginEffectPsgPass:
    moveq  #Sound_EffectPsgChannelCount-1, d7
SoundDriver_EffectPsgLoop:
    adda.w  #sndRecordSize, a5
    tst.b  sndFlags(a5)
    bpl.s  SoundDriver_NextEffectPsg
    jsr  PsgChannel_Update(pc)
SoundDriver_NextEffectPsg:
    dbra  d7, SoundDriver_EffectPsgLoop
SoundDriver_BeginSpecialPass:
    .if GH_OPTIMIZE
    move.b  #Sound_ContextSpecial, (SoundEffectContext+SoundRamW).w
    .else
    move.b  #Sound_ContextSpecial, SoundEffectContext.l
    .endif
    moveq  #Sound_SpecialSchedulerSlotCount-1, d7
SoundDriver_SpecialChannelLoop:
    adda.w  #sndRecordSize, a5
    tst.b  sndFlags(a5)
    bpl.s  SoundDriver_NextSpecialChannel
    tst.b  sndChannelControl(a5)
    bmi.s  SoundDriver_UpdateSpecialPsg
    jsr  FmChannel_Update(pc)
    bra.s  SoundDriver_NextSpecialChannel
SoundDriver_UpdateSpecialPsg:
    jsr  PsgChannel_Update(pc)
SoundDriver_NextSpecialChannel:
    dbra  d7, SoundDriver_SpecialChannelLoop
    rts

/* @input A5 DAC record; valid stream and sample IDs $80..$8C.
 * @trash D0-D6 A0-A5
 * @preserve D7 A6
 * @effect Duration expiry marks DAC service, interprets commands, stores event
 *         cursor/reload and submits a sample only when Z80 request state is zero.
 *         $80 is rest; $89-$8C change descriptor 4 delay then submit $85.
 * @note SP balanced for normal events; E3/F2 discard this update's continuation
 *       and its caller's continuation (the complete pass in UpdateChannels).
 *       Unlike FM/PSG, no hold/released reset, pitch or gate work occurs here.
 *       Active is checked by the scheduler; suppression does not gate samples.
 *       Upper SR retained, CCR path-dependent; rate index has no runtime bound.
 */
DpcmChannel_Update:
    subq.b  #0x1, sndDurationCounter(a5)
    bne.s  DpcmChannel_Return
    .if GH_OPTIMIZE
    move.b  #0x80, (SoundDpcmUpdateActive+SoundRamW).w
    .else
    move.b  #0x80, SoundDpcmUpdateActive.l
    .endif
    movea.l  sndStreamCursor(a5), a4
DpcmChannel_ReadEvent:
    moveq  #0, d5
    move.b  (a4)+, d5
    cmpi.b  #SoundSequence_FirstCommand, d5
    bcs.s  DpcmChannel_HandleSample
    jsr  SoundSequence_DispatchCommand(pc)
    bra.s  DpcmChannel_ReadEvent
DpcmChannel_HandleSample:
    tst.b  d5
    bpl.s  DpcmChannel_SetDuration
    move.b  d5, sndDpcmSampleId(a5)
    move.b  (a4)+, d5
    bpl.s  DpcmChannel_SetDuration
    subq.w  #0x1, a4
    move.b  sndDurationReload(a5), sndDurationCounter(a5)
    bra.s  DpcmChannel_CommitEvent
DpcmChannel_SetDuration:
    jsr  SoundChannel_SetDuration(pc)
DpcmChannel_CommitEvent:
    move.l  a4, sndStreamCursor(a5)
    moveq  #0, d0
    move.b  sndDpcmSampleId(a5), d0
    cmpi.b  #SoundEvent_Rest, d0
    beq.s  DpcmChannel_Return
    .if GH_HD_PCM
    /* Route all BGM drum cues ($81-$8C) to Channel 0 (DrumMailbox) without
     * blocking on Channel 1 RequestState or patching Z80 descriptor delays. */
    jsr  SoundZ80Bus_AcquireWhenDriverIdle(pc)
    move.b  d0, SoundZ80_DrumMailbox.l
    move.w  #Z80_BusRequest_Release, Z80_BusRequest.l
DpcmChannel_Return:
    rts
    .else
    cmpi.b  #SoundDpcmEvent_FirstRateVariant, d0
    bcc.s  DpcmChannel_HandleRateVariant
    jsr  SoundZ80Bus_AcquireWhenDriverIdle(pc)
    tst.b  SoundZ80_RequestState.l
    bne.s  DpcmChannel_ReleaseBus
    move.b  d0, SoundZ80_CommandMailbox.l
DpcmChannel_ReleaseBus:
    move.w  #Z80_BusRequest_Release, Z80_BusRequest.l
DpcmChannel_Return:
    rts
DpcmChannel_HandleRateVariant:
    subi.b  #SoundDpcmEvent_FirstRateVariant, d0
    move.b  .LGasPcTarget_06575A(pc, d0.w), d0
    jsr  SoundZ80Bus_AcquireWhenDriverIdle(pc)
    tst.b  SoundZ80_RequestState.l
    bne.s  DpcmChannel_ReleaseBusAndReturn
    move.b  d0, SoundZ80_InternalDescriptor4_PlaybackDelay.l
    move.b  #SoundDpcmEvent_RateVariantCommand, SoundZ80_CommandMailbox.l
DpcmChannel_ReleaseBusAndReturn:
    move.w  #Z80_BusRequest_Release, Z80_BusRequest.l
    rts

.LGasPcTarget_06575A:
/*
 * Sound commands $89-$8C all submit Z80 command $85, which selects internal
 * DPCM descriptor 4. Before submitting it, the 68000 replaces that descriptor's
 * +$0B playback-loop delay with one of these values. These are rate/delay
 * variants of one sample descriptor, not sample identifiers.
 */
Z80DpcmPlaybackDelay_ByCommand:
    .byte  0x11,0x15,0x1C,0x00 /* sound commands $89-$8C */
    .endif

/*
 * FM channel event parsing and duration handling.
 */

/* @input A5 FM record; valid event/pitch/pan/voice resources.
 * @trash D0-D6 A0-A5
 * @preserve D7 A6
 * @effect Expiry clears hold, reads event, writes pitch/pan then conditionally
 *         keys on. Sustain performs gate -> pan -> sweep -> effect pitch.
 * @note Scheduler owns active gating. Gate expiry drops the sustain return;
 *       E3/F2 drop reader and updater returns. Normal SP balanced; upper SR
 *       retained, CCR path-dependent. Duration zero wraps to 255 on next tick.
 */
FmChannel_Update:
    subq.b  #0x1, sndDurationCounter(a5)
    bne.s  FmChannel_UpdateSustainFrame
    bclr  #sndFlagHoldBit, sndFlags(a5)
    jsr  FmChannel_ReadNextEvent(pc)
    jsr  FmChannel_LoadBasePitchOrRest(pc)
    jsr  FmPanning_UpdateOnNoteTrigger(pc)
    bra.w  FmChannel_KeyOnIfAllowed
FmChannel_UpdateSustainFrame:
    jsr  SoundChannel_UpdateGateTimer(pc)
    jsr  FmPanning_UpdateOnSustain(pc)
    jsr  SoundChannel_UpdatePitchSweep(pc)
    bra.w  FmChannel_UpdateEffectPitch

/* @input A5 FM record with valid command/event stream; valid selector.
 * @trash D0-D6 A0-A5
 * @preserve D7 A6
 * @effect Clear released, execute commands, key off before the event (even a
 *         duration-only event), optionally decode note and set scaled duration,
 *         then commit. A following high byte is unread and reuses duration.
 * @note Normal SP balanced; E3/F2 require the reader/updater call stack and exit
 *       both. Hold command skips key-off and preserves commit modulation state.
 *       Upper SR retained; CCR path-dependent, dispatcher index not bounded.
 */
FmChannel_ReadNextEvent:
    movea.l  sndStreamCursor(a5), a4
    bclr  #sndFlagReleasedBit, sndFlags(a5)
FmChannel_ReadEventLoop:
    moveq  #0, d5
    move.b  (a4)+, d5
    cmpi.b  #SoundSequence_FirstCommand, d5
    bcs.s  FmChannel_HandleEvent
    jsr  SoundSequence_DispatchCommand(pc)
    bra.s  FmChannel_ReadEventLoop
FmChannel_HandleEvent:
    jsr  FmChannel_KeyOffIfAllowed(pc)
    tst.b  d5
    bpl.s  FmChannel_SetEventDuration
    jsr  FmChannel_DecodeNoteFrequency(pc)
    move.b  (a4)+, d5
    bpl.s  FmChannel_SetEventDuration
    subq.w  #0x1, a4
    bra.opt  SoundChannel_CommitEvent
FmChannel_SetEventDuration:
    jsr  SoundChannel_SetDuration(pc)
    bra.opt  SoundChannel_CommitEvent

/* @input D5.b FM note $80..$DF, A5 record; A4 next cursor for the rest commit.
 * @trash D0 D5-D6 A0
 * @preserve D1-D4 D7 A1-A6
 * @effect $80 sets released/zero base and commits immediately. Other notes
 *         decode (note-$80+transpose)&$7F using DIVU 12: remainder is F-number,
 *         quotient modulo eight is octave bits. Nonrest does not commit yet.
 * @note SP balanced; upper SR retained. Nonrest X=0, NZ follows base, VC=0;
 *       rest CCR depends on commit/hold/sweep. D6 upper word survives nonrest.
 */
/* @input D5.b FM note $80..$DF, A5 record; A4 next cursor for the rest commit.
 * @trash D0 D5-D6 A0
 * @preserve D1-D4 D7 A1-A6
 * @effect $80 sets released/zero base and commits immediately. Other notes
 *         decode (note-$80+transpose)&$7F via FmNotePitchTable: exact
 *         F-number[n%12] | (((n/12)&7)<<11). Nonrest does not commit yet.
 * @note SP balanced; upper SR retained. Nonrest X=0, NZ follows base, VC=0;
 *       rest CCR depends on commit/hold/sweep. D6 survives nonrest.
 */
FmChannel_DecodeNoteFrequency:
    subi.b  #SoundEvent_FmNoteOrigin, d5
    beq.s  FmChannel_CommitRestEvent
    add.b  sndTranspose(a5), d5
    .if GH_OPTIMIZE
    andi.w  #SoundEvent_PitchIndexMask, d5
    add.w  d5, d5
    lea.l  FmNotePitchTable(pc), a0
    move.w  (a0, d5.w), sndBasePitch(a5)
    .else
    andi.l  #SoundEvent_PitchIndexMask, d5
    divu.w  #0xC, d5
    swap  d5
    lsl.w  #0x1, d5
    lea.l  .LGasPcTarget_066468(pc), a0
    move.w  (a0, d5.w), d6
    swap  d5
    andi.w  #0x7, d5
    moveq  #11, d0
    lsl.w  d0, d5
    or.w  d5, d6
    move.w  d6, sndBasePitch(a5)
    .endif
    rts

/*
 * @input D5.b Event duration.
 * @input A5 Channel record, byte tempo multiplier.
 * @trash D0-D1
 * @preserve D2-D7 A0-A6
 * @effect Store (duration * multiplier) modulo 256 as counter and reload.
 * @note Multiplier zero performs 256 additions, yielding zero. SP balanced,
 *       upper SR retained; NZ follows result, V/C clear; X follows final
 *       countdown subtraction (zero), so returns X=0 for every multiplier.
 */
SoundChannel_SetDuration:
    move.b  d5, d0
    move.b  sndTempoMultiplier(a5), d1
SoundChannel_DurationMultiplyLoop:
    subq.b  #0x1, d1
    beq.s  SoundChannel_StoreDuration
    add.b  d5, d0
    bra.s  SoundChannel_DurationMultiplyLoop
SoundChannel_StoreDuration:
    move.b  d0, sndDurationReload(a5)
    move.b  d0, sndDurationCounter(a5)
    rts

FmChannel_CommitRestEvent:
    bset  #sndFlagReleasedBit, sndFlags(a5)
    clr.w  sndBasePitch(a5)

/*
 * @input A4 Next event cursor.
 * @input A5 Channel record; enabled sweep needs four readable parameter bytes.
 * @trash D0 A0
 * @preserve D1-D7 A1-A6
 * @effect Store cursor/reload duration. Hold preserves gate, envelope and pitch
 *         cursors; otherwise reset them and reload enabled pitch-sweep state.
 * @note SP balanced; upper SR retained, CCR depends on hold/sweep path.
 */
SoundChannel_CommitEvent:
    move.l  a4, sndStreamCursor(a5)
    move.b  sndDurationReload(a5), sndDurationCounter(a5)
    btst  #sndFlagHoldBit, sndFlags(a5)
    bne.s  SoundChannel_CommitEventReturn
    move.b  sndGateReload(a5), sndGateCounter(a5)
    clr.b  sndPsgEnvelopeCursor(a5)
    clr.b  sndPitchSequenceCursor(a5)
    clr.b  sndPitchScale(a5)
    btst  #SoundPitchEffect_SweepEnabledBit, sndPitchEffectControl(a5)
    beq.s  SoundChannel_CommitEventReturn
    movea.l  sndPitchSweepSequence(a5), a0
    move.b  (a0)+, sndPitchSweepDelay(a5)
    move.b  (a0)+, sndPitchSweepStepTimer(a5)
    move.b  (a0)+, sndPitchSweepDelta(a5)
    move.b  (a0)+, d0
    lsr.b  #0x1, d0
    move.b  d0, sndPitchSweepStepsRemaining(a5)
    clr.w  sndPitchSweepOffset(a5)
SoundChannel_CommitEventReturn:
    rts

/* @input A5 Channel record, gate timer and valid FM/PSG selector.
 * @trash D0-D1 A0
 * @preserve D2-D7 A1-A6
 * @effect Expiring nonzero gate sets released and keys off the channel.
 * @note Expiry adds four to SP before RTS, skipping the updater's sustain
 *       continuation; zero/remaining timers return normally. Upper SR retained,
 *       CCR depends on timer/selector/hold/suppression path.
 */
SoundChannel_UpdateGateTimer:
    tst.b  sndGateCounter(a5)
    beq.s  SoundChannel_GateTimerReturn
    subq.b  #0x1, sndGateCounter(a5)
    bne.s  SoundChannel_GateTimerReturn
    bset  #sndFlagReleasedBit, sndFlags(a5)
    tst.b  sndChannelControl(a5)
    bmi.opt  SoundChannel_GateTimerStopPsg
    jsr  FmChannel_KeyOffIfAllowed(pc)
    addq.w  #0x4, a7
    rts
SoundChannel_GateTimerStopPsg:
    jsr  PsgChannel_KeyOff(pc)
    addq.w  #0x4, a7
SoundChannel_GateTimerReturn:
    rts

/* @input A5 Channel record; enabled sweep has a readable four-byte parameter.
 * @trash D6 A0
 * @preserve D0-D5 D7 A1-A6
 * @effect Tick delay/timer, then accumulate a signed byte delta into the word
 *         offset. Reversal reloads the full step count and negates the delta;
 *         event initialization instead halves that count. All counters wrap.
 * @note SP balanced; upper SR retained. Only an applied delta changes D6.w;
 *       its upper word survives. CCR follows the last test/subtract/negate/add.
 */
SoundChannel_UpdatePitchSweep:
    btst  #SoundPitchEffect_SweepEnabledBit, sndPitchEffectControl(a5)
    beq.s  SoundChannel_PitchSweepReturn
    tst.b  sndPitchSweepDelay(a5)
    beq.s  SoundChannel_PitchSweepTick
    subq.b  #0x1, sndPitchSweepDelay(a5)
    rts
SoundChannel_PitchSweepTick:
    subq.b  #0x1, sndPitchSweepStepTimer(a5)
    beq.s  SoundChannel_PitchSweepAdvance
    rts
SoundChannel_PitchSweepAdvance:
    movea.l  sndPitchSweepSequence(a5), a0
    move.b  sndPitchSweepSequence_StepTimer(a0), sndPitchSweepStepTimer(a5)
    tst.b  sndPitchSweepStepsRemaining(a5)
    bne.s  SoundChannel_PitchSweepApplyDelta
    move.b  sndPitchSweepSequence_StepCount(a0), sndPitchSweepStepsRemaining(a5)
    neg.b  sndPitchSweepDelta(a5)
    rts
SoundChannel_PitchSweepApplyDelta:
    subq.b  #0x1, sndPitchSweepStepsRemaining(a5)
    move.b  sndPitchSweepDelta(a5), d6
    ext.w  d6
    add.w  sndPitchSweepOffset(a5), d6
    move.w  d6, sndPitchSweepOffset(a5)
    add.w  sndBasePitch(a5), d6
SoundChannel_PitchSweepReturn:
    rts

/*
 * A zero pitch word means the channel has no note; flag it and stop.  A nonzero
 * one branches past the effect gate to the frequency writer, not key-on.
 */
FmChannel_LoadBasePitchOrRest:
    move.w  sndBasePitch(a5), d6
    bne.s  FmChannel_WritePitchIfAllowed
    bset  #sndFlagReleasedBit, sndFlags(a5)
    rts

/*
 * A zero pitch-effect control byte skips the per-frame pitch update and resumes
 * the caller's sequence at $06592C.
 */
FmChannel_UpdateEffectPitch:
    tst.b  sndPitchEffectControl(a5)
    beq.opt  FmChannel_PitchWriteReturn

/* @input A5 FM record; low-seven-bit pitch selector is zero or 1..8.
 * @trash D0-D3 D5-D6 A0-A2
 * @preserve D4 D7 A3-A6
 * @effect Released/suppressed records skip. Otherwise compute pitch and write
 *         standard A4/A0, or four channel-3 pairs when timer mode selects it.
 * @note SP balanced; upper SR retained; CCR is path-dependent. A pitch $83
 *       keys off but returns normally: this call still writes frequency $0083.
 */
FmChannel_WritePitchIfAllowed:
    btst  #sndFlagReleasedBit, sndFlags(a5)
    bne.opt  FmChannel_PitchWriteReturn
    btst  #sndFlagSuppressedBit, sndFlags(a5)
    bne.opt  FmChannel_PitchWriteReturn
    jsr  SoundChannel_ComputeEffectivePitch(pc)
    .if GH_OPTIMIZE
    tst.b  (SoundYmTimerSequenceActive+SoundRamW).w
    .else
    tst.b  SoundYmTimerSequenceActive.l
    .endif
    beq.s  FmChannel_WriteStandardFrequency
    cmpi.b  #SoundChannel_Fm3, sndChannelControl(a5)
    beq.w  FmChannel_WriteSpecialModeFrequencies
FmChannel_WriteStandardFrequency:
    move.w  d6, d1
    lsr.w  #0x8, d1
    move.b  #0xA4, d0
    jsr  SoundZ80Bus_AcquireWhenDriverIdle(pc)
    jsr  Ym2612_WriteChannelRegister_NoBus(pc)
    move.b  d6, d1
    move.b  #0xA0, d0
    jsr  Ym2612_WriteChannelRegister_NoBus(pc)
    move.w  #Z80_BusRequest_Release, Z80_BusRequest.l
FmChannel_PitchWriteReturn:
    rts

/* @input A5 Channel record; low-seven-bit selector zero or 1..8 and a returning
 *        pitch stream walk. Bit 7 also adds the sweep offset.
 * @trash D0-D1 D6 A0
 * @preserve D2-D5 D7 A1-A6
 * @effect Advance byte cursor/scale; signed delta and scale are extended to
 *         words then multiplied with MULU, retaining the unsigned full product.
 *         Bias/base/sweep additions affect only D6.w. $83 sets released and
 *         keys off, returning D6=$83 without those additions.
 * @note SP balanced even on $83; upper SR retained, CCR path-dependent.
 *       No selector bound or stream termination check protects malformed data.
 */
SoundChannel_ComputeEffectivePitch:
    moveq  #0, d6
    move.b  sndPitchEffectControl(a5), d0
    andi.w  #SoundPitch_SeqIdMask, d0
    beq.s  SoundChannel_AddBasePitch
    lea.l  PitchModulationPointers(pc), a0
    subq.w  #0x1, d0
    lsl.w  #0x2, d0
    movea.l  (a0, d0.w), a0
FmPitchSequence_ReadNextByte:
    moveq  #0, d0
    move.b  sndPitchSequenceCursor(a5), d0
    addq.b  #0x1, sndPitchSequenceCursor(a5)
    move.b  (a0, d0.w), d6
    bpl.s  FmPitchSequence_ApplyValue
    cmpi.b  #FmPitchSequence_CommandRestart, d6
    beq.s  FmPitchSequence_Restart
    cmpi.b  #FmPitchSequence_CommandRepeatPrevious, d6
    beq.s  FmPitchSequence_RepeatPrevious
    cmpi.b  #FmPitchSequence_CommandKeyOff, d6
    beq.s  FmPitchSequence_KeyOff
    cmpi.b  #FmPitchSequence_CommandJump, d6
    beq.s  FmPitchSequence_Jump
    cmpi.b  #FmPitchSequence_CommandAddScale, d6
    beq.s  FmPitchSequence_AddScale
FmPitchSequence_ApplyValue:
    ext.w  d6
    move.b  sndPitchScale(a5), d0
    ext.w  d0
    mulu.w  d0, d6
SoundChannel_AddBasePitch:
    move.b  sndPitchBias(a5), d0
    ext.w  d0
    add.w  d0, d6
    add.w  sndBasePitch(a5), d6
    tst.b  sndPitchEffectControl(a5)
    bpl.s  SoundChannel_EffectivePitchReturn
    add.w  sndPitchSweepOffset(a5), d6
SoundChannel_EffectivePitchReturn:
    rts

/*
 * Drop one CPU return cursor, then RTS. No maintained caller reaches this
 * entry; the pitch $83 branch below does not use it.
 */
FmPitchSequence_AbortCaller:
    addq.w  #0x4, a7
    rts

/*
 * FM channel parameter and panning helpers.
 */

FmPitchSequence_Restart:
    clr.b  sndPitchSequenceCursor(a5)
    bra.s  FmPitchSequence_ReadNextByte
FmPitchSequence_RepeatPrevious:
    subq.b  #0x2, sndPitchSequenceCursor(a5)
    bra.s  FmPitchSequence_ReadNextByte
FmPitchSequence_KeyOff:
    bset  #sndFlagReleasedBit, sndFlags(a5)
    tst.b  sndChannelControl(a5)
    bmi.s  FmPitchSequence_KeyOffPsg
    bra.w  FmChannel_KeyOffIfAllowed
FmPitchSequence_KeyOffPsg:
    bra.w  PsgChannel_KeyOff
FmPitchSequence_Jump:
    move.b  FmPitchSequence_CommandOperandOffset(a0, d0.w), sndPitchSequenceCursor(a5)
    bra.s  FmPitchSequence_ReadNextByte
FmPitchSequence_AddScale:
    move.b  FmPitchSequence_CommandOperandOffset(a0, d0.w), d0
    add.b  d0, sndPitchScale(a5)
    addq.b  #0x1, sndPitchSequenceCursor(a5)
    bra.w  FmPitchSequence_ReadNextByte

FmChannel_WriteSpecialModeFrequencies:
    lea.l  Ch3FrequencyRegisters(pc), a1
    .if GH_OPTIMIZE
    lea.l  (SoundYmTimerMusicState+SoundRamW).w, a2
    tst.b  (SoundEffectContext+SoundRamW).w
    .else
    lea.l  SoundYmTimerMusicState.l, a2
    tst.b  SoundEffectContext.l
    .endif
    beq.s  FmCh3_SelectTimerState
    .if GH_OPTIMIZE
    lea.l  (SoundYmTimerEffectState+SoundRamW).w, a2
    .else
    lea.l  SoundYmTimerEffectState.l, a2
    .endif
FmCh3_SelectTimerState:
    moveq  #Sound_Ch3FrequencyCount-1, d5
    jsr  SoundZ80Bus_AcquireWhenDriverIdle(pc)
FmCh3_WriteFrequencyLoop:
    move.w  d6, d1
    move.w  (a2)+, d0
    add.w  d0, d1
    move.w  d1, d3
    lsr.w  #0x8, d1
    move.b  (a1)+, d0
    jsr  Ym2612_WritePort0_NoBus(pc)
    move.b  d3, d1
    move.b  (a1)+, d0
    jsr  Ym2612_WritePort0_NoBus(pc)
    dbra  d5, FmCh3_WriteFrequencyLoop
    move.w  #Z80_BusRequest_Release, Z80_BusRequest.l
    rts

/*
 * The four YM2612 frequency register pairs above are walked high byte first.
 * $A6/$A2 is channel 3's own frequency; $AD/$A9, $AC/$A8 and $AE/$AA are the
 * three supplementary operator frequencies channel 3 uses in special mode, so
 * one pass writes a detuned copy of the same note to all four.
 */
Ch3FrequencyRegisters:
    .byte  0xAD,0xA9 /* operator 1 */
    .byte  0xAC,0xA8 /* operator 2 */
    .byte  0xAE,0xAA /* operator 3 */
    .byte  0xA6,0xA2 /* channel 3 */

/*
 * Advance the channel's stereo panning, on the frame a note retriggers.  Byte
 * $1F is the pan mode; it indexes the branch table below through a pc-relative
 * jmp, so mode 0 is "no panning" and the modes differ only in whether the
 * sequence restarts.
 */
/* @input A5 FM record; mode 0..3, sequence ID 1..3, readable selected position.
 * @trash D0-D3 A0
 * @preserve D4-D7 A1-A6
 * @effect Released skips; mode 1 advances, modes 2/3 restart then advance.
 *         Emit B4 unless suppressed; saved B4 is not replaced by emitted pan.
 * @note SP balanced; upper SR retained. Indexed dispatch has no mode bound;
 *       counter/position and signed length-minus-position tests wrap as bytes.
 */
FmPanning_UpdateOnNoteTrigger:
    btst  #sndFlagReleasedBit, sndFlags(a5)
    bne.s  FmPanning_NoteTriggerDispatch /* channel released: nothing to pan */
    moveq  #0, d0
    move.b  sndPanMode(a5), d0
    lsl.w  #0x1, d0
    jmp  FmPanning_NoteTriggerDispatch(pc, d0.w)

FmPanning_NoteTriggerDispatch:
    rts /* mode 0 */
    bra.s  FmPanning_AdvanceSequence /* mode 1: continue the sequence */
    bra.s  FmPanning_RestartSequence /* mode 2: restart it */
    bra.s  FmPanning_RestartSequence /* mode 3: restart it */

/*
 * The same dispatch for a frame that only sustains a note.  Its table differs:
 * modes 0/1 do nothing; modes 2/3 continue rather than restarting.
 */
/* @input A5 FM record; mode 0..3, sequence ID 1..3, readable selected position.
 * @trash D0-D3 A0
 * @preserve D4-D7 A1-A6
 * @effect Released skips; modes 0/1 skip, modes 2/3 advance and conditionally
 *         emit B4. Suppression does not stop frame-counter advancement.
 * @note SP balanced; upper SR retained, CCR path-dependent; mode not checked.
 */
FmPanning_UpdateOnSustain:
    btst  #sndFlagReleasedBit, sndFlags(a5)
    bne.s  FmPanning_SustainDispatch
    moveq  #0, d0
    move.b  sndPanMode(a5), d0
    lsl.w  #0x1, d0
    jmp  FmPanning_SustainDispatch(pc, d0.w)

FmPanning_SustainDispatch:
    rts /* mode 0 */
    rts /* mode 1 */
    bra.s  FmPanning_AdvanceSequence /* mode 2 */
    bra.s  FmPanning_AdvanceSequence /* mode 3 */

/*
 * sndPanStepFrames is the step length and sndPanFrameCounter counts frames
 * inside it; sndPanPosition is the sequence position and sndPanLength its end.
 * Restarting means priming the frame counter and clearing the position.
 */
FmPanning_RestartSequence:
    move.b  sndPanStepFrames(a5), sndPanFrameCounter(a5)
    clr.b  sndPanPosition(a5)
FmPanning_AdvanceSequence:
    move.b  sndPanFrameCounter(a5), d0
    cmp.b  sndPanStepFrames(a5), d0
    bne.s  FmPanning_WriteCurrentStep /* step still running */
    move.b  sndPanLength(a5), d3
    cmp.b  sndPanPosition(a5), d3
    bpl.s  FmPanning_AdvancePosition
    cmpi.b  #SoundPanMode_OneShot, sndPanMode(a5) /* mode 2 stops at the end */
    beq.s  FmPanning_Return
    clr.b  sndPanPosition(a5) /* the others loop */
FmPanning_AdvancePosition:
    clr.b  sndPanFrameCounter(a5)
    addq.b  #0x1, sndPanPosition(a5)
FmPanning_WriteCurrentStep:
    moveq  #0, d0
    move.b  sndPanSequenceId(a5), d0
    subq.w  #0x1, d0
    lsl.w  #0x2, d0
    movea.l  PanSequenceTable(pc, d0.w), a0
    moveq  #0, d0
    move.b  sndPanPosition(a5), d0
    subq.w  #0x1, d0
    move.b  (a0, d0.w), d1
    move.b  sndYmB4Value(a5), d0
    andi.b  #SoundFmB4_RetainedSequenceBits, d0 /* keep the channel's own AMS/PMS bits */
    or.b  d0, d1
    move.b  #0xB4, d0 /* register $B4: L/R enable plus AMS/PMS */
    jsr  Ym2612_WriteChannelRegisterIfUnsuppressed(pc)
    addq.b  #0x1, sndPanFrameCounter(a5)
FmPanning_Return:
    rts

/*
 * sndPanSequenceId selects a pan sequence, one-based.
 */
PanSequenceTable:
    .4byte  PanSequence_RightLeft
    .4byte  PanSequence_RightCentreLeft
    .4byte  PanSequence_CentreLeftCentreRight

/*
 * Register $B4's output-enable bits: $40 is right only, $80 left only, $C0 both.
 * No terminator or physical slice bound is checked. Length controls progression
 * with a signed byte subtraction, not memory safety. Position zero reads the
 * preceding byte; native E4 profiles also read beyond these short sequences.
 */
PanSequence_RightLeft:
    .byte  0x40,0x80
PanSequence_RightCentreLeft:
    .byte  0x40,0xC0,0x80
PanSequence_CentreLeftCentreRight:
    .byte  0xC0,0x80,0xC0,0x40
    .byte  0x00

/*
 * Sound-request and channel-setup helpers.
 */

/* @input CCR.N Sign of the nonzero SoundPaused byte tested by the update entry.
 * @trash D0-D4 A0 A5
 * @preserve D5-D7 A1-A4 A6
 * @effect Positive pause silences FM stereo/key state and all PSG volumes;
 *         negative resume clears SoundPaused and restores saved B4 values for
 *         active, unsuppressed DAC/FM, effect-FM and special-FM records.
 * @note SP balanced; upper SR retained. This tail returns without advancing
 *       queues, tempo, fade or streams. Resume does not retrigger FM operators
 *       or restore PSG tones/envelopes. Z80 bus is released on either path.
 */
SoundPause_Update:
    bmi.s  SoundPause_Resume
    moveq  #2, d2
    move.b  #0xB4, d0
    moveq  #0, d1
    jsr  SoundZ80Bus_AcquireWhenDriverIdle(pc)
SoundPause_SilenceFmLoop:
    jsr  Ym2612_WritePort0_NoBus(pc)
    jsr  Ym2612_WritePort1_NoBus(pc)
    addq.b  #0x1, d0
    dbra  d2, SoundPause_SilenceFmLoop
    moveq  #2, d2
    moveq  #40, d0
SoundPause_KeyOffFmLoop:
    move.b  d2, d1
    jsr  Ym2612_WritePort0_NoBus(pc)
    addq.b  #0x4, d1
    jsr  Ym2612_WritePort0_NoBus(pc)
    dbra  d2, SoundPause_KeyOffFmLoop
    move.w  #Z80_BusRequest_Release, Z80_BusRequest.l
    bra.w  PsgChannels_SilenceAll
SoundPause_Resume:
    .if GH_OPTIMIZE
    clr.b  (SoundPaused+SoundRamW).w
    .else
    clr.b  SoundPaused.l
    .endif
    moveq  #sndRecordSize, d3
    .if GH_OPTIMIZE
    lea.l  (SoundPrimaryChannels+SoundRamW).w, a5
    .else
    lea.l  SoundPrimaryChannels.l, a5
    .endif
    moveq  #Sound_MusicFmChannelCount, d4 /* DAC record plus six FM slots */
    jsr  SoundZ80Bus_AcquireWhenDriverIdle(pc)
SoundPause_RestoreMusicFmLoop:
    btst  #sndFlagActiveBit, sndFlags(a5)
    beq.s  SoundPause_NextMusicFm
    btst  #sndFlagSuppressedBit, sndFlags(a5)
    bne.s  SoundPause_NextMusicFm
    move.b  #0xB4, d0
    move.b  sndYmB4Value(a5), d1
    jsr  Ym2612_WriteChannelRegister_NoBus(pc)
SoundPause_NextMusicFm:
    adda.w  d3, a5
    dbra  d4, SoundPause_RestoreMusicFmLoop
    .if GH_OPTIMIZE
    lea.l  (SoundEffectFmChannels+SoundRamW).w, a5
    .else
    lea.l  SoundEffectFmChannels.l, a5
    .endif
    moveq  #Sound_EffectFmChannelCount-1, d4
SoundPause_RestoreEffectFmLoop:
    btst  #sndFlagActiveBit, sndFlags(a5)
    beq.s  SoundPause_NextEffectFm
    btst  #sndFlagSuppressedBit, sndFlags(a5)
    bne.s  SoundPause_NextEffectFm
    move.b  #0xB4, d0
    move.b  sndYmB4Value(a5), d1
    jsr  Ym2612_WriteChannelRegister_NoBus(pc)
SoundPause_NextEffectFm:
    adda.w  d3, a5
    dbra  d4, SoundPause_RestoreEffectFmLoop
    .if GH_OPTIMIZE
    lea.l  (SoundSpecialFmChannel+SoundRamW).w, a5
    .else
    lea.l  SoundSpecialFmChannel.l, a5
    .endif
    btst  #sndFlagActiveBit, sndFlags(a5)
    beq.s  SoundPause_ReleaseBusAndReturn
    btst  #sndFlagSuppressedBit, sndFlags(a5)
    bne.s  SoundPause_ReleaseBusAndReturn
    move.b  #0xB4, d0
    move.b  sndYmB4Value(a5), d1
    jsr  Ym2612_WriteChannelRegister_NoBus(pc)
SoundPause_ReleaseBusAndReturn:
    move.w  #Z80_BusRequest_Release, Z80_BusRequest.l
    rts

/* @trash D0-D4 A0-A1
 * @preserve D5-D7 A2-A6
 * @effect Consume all four request slots in address order; unsigned priority
 *         >= the current candidate replaces it, so later equal requests win.
 *         Publish the winner in SoundPendingCommand. No hardware writes.
 * @note SP balanced; upper SR retained. Commands below $81 are discarded.
 *       A negative selected priority suppresses priority writeback, not pending
 *       selection. The table has $7A entries; $FB-$FF read adjacent pointer
 *       bytes and are outside the native priority-table domain.
 */
SoundCommand_SelectHighestPriorityRequest:
    lea.l  SoundCommandPriorities(pc), a0
    .if GH_OPTIMIZE
    lea.l  (SoundRequestQueue+SoundRamW).w, a1
    move.b  (SoundPriority+SoundRamW).w, d3
    .else
    lea.l  SoundRequestQueue.l, a1
    move.b  SoundPriority.l, d3
    .endif
    moveq  #Sound_RequestSlotCount-1, d4
SoundCommand_ScanRequestLoop:
    move.b  (a1), d0
    move.b  d0, d1
    clr.b  (a1)+
    subi.b  #Sound_CommandSongFirst, d0
    bcs.s  SoundCommand_NextRequest
    andi.w  #0x7F, d0
    move.b  (a0, d0.w), d2
    cmp.b  d3, d2
    bcs.s  SoundCommand_NextRequest
    move.b  d2, d3
    .if GH_OPTIMIZE
    move.b  d1, (SoundPendingCommand+SoundRamW).w
    .else
    move.b  d1, SoundPendingCommand.l
    .endif
SoundCommand_NextRequest:
    dbra  d4, SoundCommand_ScanRequestLoop
    tst.b  d3
    bmi.s  SoundCommand_RequestScanReturn
    .if GH_OPTIMIZE
    move.b  d3, (SoundPriority+SoundRamW).w
    .else
    move.b  d3, SoundPriority.l
    .endif
SoundCommand_RequestScanReturn:
    rts

/*
 * Sound command dispatch and channel allocation.
 *
 * The 68000 sound driver's main command dispatcher and the three bank/register
 * entry points it selects. Its own comparison ladder is what bounds the command
 * space, so the three ranges below are Confirmed by this routine rather than
 * inferred from table sizes:
 *
 * $81-$9B  song bank at $068F42      -> SoundCommand_LoadSong
 * $A0-$DF  sound-effect bank $069028 -> SoundEffect_LoadCommand
 * $E0-$F5  handed to SoundZ80_CommandMailbox (SoundCommand_SendToZ80)
 * $F6-$F9  four-entry computed jump at $065C26
 *
 * These global requests are distinct from the 68000 per-channel $E0-$FF
 * sequence-command interpreter. Pending zero reloads the Z80 driver; $80 is
 * idle; $01-$7F reset sound. $9C-$9F and $FA-$FF are consumed without action.
 * The third-bank constructor below has no reachable arm in this ladder.
 */

/* @input Pending request byte and valid sound/restore state for its route.
 * @trash D0-D7 A0-A5
 * @preserve A6
 * @effect Consume nonzero requests, route song/effect/control or submit to Z80.
 *         Zero reloads the Z80 image; no-op holes still become idle.
 * @note Ordinary routes balance SP. Song load discards this return address and
 *       resumes the outer caller, skipping same-pass channel service.
 *       Upper SR retained, CCR path-dependent; indexed control bound incomplete.
 */
SoundCommand_DispatchPending:
    moveq  #0, d7
    .if GH_OPTIMIZE
    move.b  (SoundPendingCommand+SoundRamW).w, d7
    .else
    move.b  SoundPendingCommand.l, d7
    .endif
    beq.w  SoundDriver_LoadZ80AndReset
    .if GH_OPTIMIZE
    move.b  #Sound_CommandIdle, (SoundPendingCommand+SoundRamW).w
    .else
    move.b  #Sound_CommandIdle, SoundPendingCommand.l
    .endif
    cmpi.b  #Sound_CommandIdle, d7
    beq.s  SoundCommand_DispatchReturn
    bcs.w  SoundDriver_ResetAll
    cmpi.b  #Sound_CommandSongLast, d7
    bls.opt  SoundCommand_LoadSong
    cmpi.b  #Sound_CommandEffectFirst, d7
    bcs.opt  SoundCommand_DispatchReturn
    cmpi.b  #Sound_CommandEffectLast, d7
    bls.w  SoundEffect_LoadCommand
    cmpi.b  #Sound_CommandEffectLast, d7
    bcs.opt  SoundCommand_DispatchReturn
    cmpi.b  #Sound_CommandDpcmFirst, d7
    bcs.w  SoundCommand_LoadThirdBankEntry_Unreachable
    cmpi.b  #Sound_CommandControlFirst, d7
    bcs.s  SoundCommand_SendToZ80
    cmpi.b  #Sound_CommandControlLast, d7
    bls.s  SoundCommand_DispatchControl
SoundCommand_DispatchReturn:
    rts
SoundCommand_DispatchControl:
    subi.b  #Sound_CommandControlFirst, d7
    lsl.w  #0x2, d7
    jmp  SoundControlCommandTable(pc, d7.w)
SoundControlCommandTable:
    bra.w  SoundFade_Begin
    bra.w  SoundEffects_StopAllAndRestoreMusic
    bra.w  SoundEffects_StopSpecialChannelsAndRestoreMusic
    bra.w  SoundDriver_ResetAll
/* @input D7.b Global sample request $E0-$F5.
 * @trash D7
 * @preserve D0-D6 A0-A6
 * @effect Translate low byte by +$A8 to mailbox $88-$9D, assert request pending,
 *         acquire/release bus with DAC-busy interlock. Unlike channel sample
 *         submission, this replaces a pending mailbox without a readiness test.
 * @note SP balanced; upper SR retained, CCR=$14 (X from translation carry,
 *       Z from bus release). D7's upper 24 bits are retained.
 *       $E0 selects internal descriptor 7; $E1-$F2 select external 1-18.
 *       $F3-$F5 send successfully but select beyond the native external table.
 */
SoundCommand_SendToZ80:
    addi.b  #0xA8, d7
    jsr  SoundZ80Bus_AcquireWhenDriverIdle(pc)
    move.b  d7, SoundZ80_CommandMailbox.l
    move.b  #SoundZ80_RequestPending, SoundZ80_RequestState.l
    move.w  #Z80_BusRequest_Release, Z80_BusRequest.l
    rts
/*
 * Song entry: commands $81-$9B index the 27-longword bank pointer table at
 * $068F42. Entry layout is a 6-byte header, then n_non_psg descriptors at
 * stride 4 (one DAC/Z80-sample record followed by FM, filled from SoundSong_InitNonPsgLoop),
 * then n_psg descriptors at stride 6 (PSG, SoundSong_InitPsgLoop).
 * The instrument-table word is relative to the entry base; `base + w(base)` goes to
 * $FFF820 and is the block's 25-byte-stride FM instrument table, read by
 * FmChannel_LoadInstrument. The per-channel note streams are the descriptors' own offsets
 * stored to record +$4 below, not this one.
 */
/* @input D7.w Song request $81-$9B; native headers have counts (6,3).
 *        Existing effect/special records and voices must satisfy restore domains,
 *        including StopAll's inherited A3 cursor for an active special-FM override.
 * @trash D0-D7 A0-A5
 * @preserve A6
 * @effect Stop overlays, clear primary/global $220 bytes, install header tempo,
 *         shared voice table and DAC/FM/PSG descriptors; silence primary outputs.
 * @note Nonlocal return: SP += 4 before RTS also skips the pending-dispatch
 *       continuation, ending this scheduler pass. Upper SR retained; CCR varies.
 *       Native count 6 installs DAC plus five FM slots but does not enable YM DAC;
 *       raw count 7 disables it. Zero non-PSG count bypasses initializer setup, so a
 *       PSG-only header inherits D3-D6; it is not a native supported constructor.
 * @note not inputs: D3 D4 D5 - set by the non-PSG setup; a header with zero non-PSG channels would reach the PSG loop
 *       with the caller's values, but every native header has six or three
 */
SoundCommand_LoadSong:
    jsr  SoundEffects_StopAllAndRestoreMusic(pc)
    jsr  SoundEffects_StopSpecialChannelsAndRestoreMusic(pc)
    jsr  SoundDriver_ResetPreservingPriority(pc)
    lea.l  SongPointerTable(pc), a4
    subi.b  #Sound_CommandSongFirst, d7
    lsl.w  #0x2, d7
    movea.l  (a4, d7.w), a4
    .if GH_PAL_TEMPO
    /* --pal-tempo: A0 points at the song's multiplier/tempo pair, the header's
     * own, or on a 50 Hz console the European cartridge's (D7 = 4 * song). */
    lea.l  SoundSongHeader_TempoMultiplierOffset(a4), a0
    btst  #IO_Version_PalBit, ConsoleVersion.w
    beq.s  SoundSong_TempoPairChosen
    lea.l  SoundSong_PalTempoPairs(pc), a0
    lsr.w  #0x1, d7
    adda.w  d7, a0
SoundSong_TempoPairChosen:
    .endif
    moveq  #0, d0
    move.w  (a4), d0
    add.l  a4, d0
    .if GH_OPTIMIZE
    move.l  d0, (SoundMusicInstrumentTable+SoundRamW).w
    .if GH_PAL_TEMPO
    move.b  0x1(a0), (SoundTempoReload+SoundRamW).w
    .else
    move.b  SoundSongHeader_TempoOffset(a4), (SoundTempoReload+SoundRamW).w
    .endif
    .if GH_PAL_TEMPO
    move.b  0x1(a0), (SoundTempoCounter+SoundRamW).w
    .else
    move.b  SoundSongHeader_TempoOffset(a4), (SoundTempoCounter+SoundRamW).w
    .endif
    .else
    move.l  d0, SoundMusicInstrumentTable.l
    .if GH_PAL_TEMPO
    move.b  0x1(a0), SoundTempoReload.l
    .else
    move.b  SoundSongHeader_TempoOffset(a4), SoundTempoReload.l
    .endif
    .if GH_PAL_TEMPO
    move.b  0x1(a0), SoundTempoCounter.l
    .else
    move.b  SoundSongHeader_TempoOffset(a4), SoundTempoCounter.l
    .endif
    .endif
    moveq  #0, d1
    movea.l  a4, a3
    addq.w  #SoundSongHeader_Size, a4
    moveq  #0, d7
    move.b  SoundSongHeader_NonPsgChannelCountOffset(a3), d7
    beq.s  SoundSong_BeginPsgInit
    subq.b  #0x1, d7
    move.b  #0xC0, d1
    move.b  #0x80, d3
    .if GH_PAL_TEMPO
    move.b  (a0), d4
    .else
    move.b  SoundSongHeader_TempoMultiplierOffset(a3), d4
    .endif
    moveq  #sndRecordSize, d6
    move.b  #0x1, d5
    .if GH_OPTIMIZE
    lea.l  (SoundPrimaryChannels+SoundRamW).w, a1
    .else
    lea.l  SoundPrimaryChannels.l, a1
    .endif
    lea.l  .LGasPcTarget_065DDA(pc), a2
SoundSong_InitNonPsgLoop:
    move.b  d3, sndFlags(a1)
    move.b  (a2)+, sndChannelControl(a1)
    move.b  d4, sndTempoMultiplier(a1)
    move.b  d6, sndCallStackPointer(a1)
    move.b  d1, sndYmB4Value(a1)
    move.b  d5, sndDurationCounter(a1)
    moveq  #0, d0
    move.w  (a4)+, d0
    add.l  a3, d0
    move.l  d0, sndStreamCursor(a1)
    move.w  (a4)+, sndTransposeAndAttenuation(a1)
    adda.w  d6, a1
    dbra  d7, SoundSong_InitNonPsgLoop
    cmpi.b  #Sound_SongDacDisableDescriptorCount, SoundSongHeader_NonPsgChannelCountOffset(a3)
    bne.s  SoundSong_ConfigureUnusedFm6
    moveq  #43, d0
    moveq  #0, d1
    jsr  Ym2612_WritePort0Register(pc)
    bra.s  SoundSong_BeginPsgInit
SoundSong_ConfigureUnusedFm6:
    moveq  #40, d0
    moveq  #6, d1
    jsr  Ym2612_WritePort0Register(pc)
    move.b  #0xB6, d0
    move.b  #0xC0, d1
    jsr  SoundZ80Bus_AcquireWhenDriverIdle(pc)
    jsr  Ym2612_WritePort1_NoBus(pc)
    move.w  #Z80_BusRequest_Release, Z80_BusRequest.l
SoundSong_BeginPsgInit:
    moveq  #0, d7
    move.b  SoundSongHeader_PsgChannelCountOffset(a3), d7
    beq.s  SoundSong_ApplyEffectOverrides
    subq.b  #0x1, d7
    .if GH_OPTIMIZE
    lea.l  (SoundMusicPsgChannels+SoundRamW).w, a1
    .else
    lea.l  SoundMusicPsgChannels.l, a1
    .endif
    lea.l  SongPsgChannelInitBytes(pc), a2
SoundSong_InitPsgLoop:
    /* Six-byte SoundSongPsgDescriptor: common stream/state prefix, then
     * PitchEffectControl and EnvelopeId. Each pointer is relative to A3. */
    move.b  d3, sndFlags(a1)
    move.b  (a2)+, sndChannelControl(a1)
    move.b  d4, sndTempoMultiplier(a1)
    move.b  d6, sndCallStackPointer(a1)
    move.b  d5, sndDurationCounter(a1)
    moveq  #0, d0
    move.w  (a4)+, d0
    add.l  a3, d0
    move.l  d0, sndStreamCursor(a1)
    move.w  (a4)+, sndTransposeAndAttenuation(a1)
    move.b  (a4)+, sndPitchEffectControl(a1)
    move.b  (a4)+, sndPsgEnvelopeId(a1)
    adda.w  d6, a1
    dbra  d7, SoundSong_InitPsgLoop
SoundSong_ApplyEffectOverrides:
    .if GH_OPTIMIZE
    lea.l  (SoundEffectFmChannels+SoundRamW).w, a1
    .else
    lea.l  SoundEffectFmChannels.l, a1
    .endif
    moveq  #Sound_EffectChannelCount-1, d7
SoundSong_EffectOverrideLoop:
    tst.b  sndFlags(a1)
    bpl.opt  SoundSong_NextEffectOverride
    moveq  #0, d0
    move.b  sndChannelControl(a1), d0
    bmi.s  SoundSong_MapPsgOverride
    subq.b  #0x2, d0
    lsl.b  #0x2, d0
    bra.s  SoundSong_ResolveOverrideTarget
SoundSong_MapPsgOverride:
    lsr.b  #0x3, d0
SoundSong_ResolveOverrideTarget:
    lea.l  SoundMusicChannelRecordPointers(pc), a0
    movea.l  (a0, d0.w), a0
    bset  #sndFlagSuppressedBit, sndFlags(a0)
SoundSong_NextEffectOverride:
    adda.w  d6, a1
    dbra  d7, SoundSong_EffectOverrideLoop
    .if GH_OPTIMIZE
    tst.w  (SoundSpecialFmChannel+SoundRamW).w
    .else
    tst.w  SoundSpecialFmChannel.l
    .endif
    bpl.s  SoundSong_CheckSpecialPsgOverride
    .if GH_OPTIMIZE
    bset  #sndFlagSuppressedBit, (SoundMusicFm4+SoundRamW).w
    .else
    bset  #sndFlagSuppressedBit, SoundMusicFm4.l
    .endif
SoundSong_CheckSpecialPsgOverride:
    .if GH_OPTIMIZE
    tst.w  (SoundSpecialPsgChannel+SoundRamW).w
    .else
    tst.w  SoundSpecialPsgChannel.l
    .endif
    bpl.s  SoundSong_SilencePrimaryChannels
    .if GH_OPTIMIZE
    bset  #sndFlagSuppressedBit, (SoundMusicPsg3+SoundRamW).w
    .else
    bset  #sndFlagSuppressedBit, SoundMusicPsg3.l
    .endif
SoundSong_SilencePrimaryChannels:
    .if GH_OPTIMIZE
    lea.l  (SoundMusicFmChannels+SoundRamW).w, a5
    .else
    lea.l  SoundMusicFmChannels.l, a5
    .endif
    moveq  #Sound_MusicFmChannelCount-1, d4
SoundSong_KeyOffFmLoop:
    jsr  FmChannel_KeyOffIfAllowed(pc)
    adda.w  d6, a5
    dbra  d4, SoundSong_KeyOffFmLoop
    moveq  #Sound_MusicPsgChannelCount-1, d4
SoundSong_KeyOffPsgLoop:
    jsr  PsgChannel_KeyOff(pc)
    adda.w  d6, a5
    dbra  d4, SoundSong_KeyOffPsgLoop
    .if GH_OPTIMIZE
    btst  #sndFlagSuppressedBit, (SoundMusicPsg3+SoundRamW).w
    .else
    btst  #sndFlagSuppressedBit, SoundMusicPsg3.l
    .endif
    bne.s  SoundSong_LoadReturn
    move.b  #0xFF, VDP_PSG.l
SoundSong_LoadReturn:
    addq.w  #0x4, a7
    rts

.LGasPcTarget_065DDA:
/*
 * Two channel-selector byte runs written to each record's +$1. The first loop at
 * SoundSong_InitNonPsgLoop installs one DAC/Z80-sample record followed by five FM records; the
 * PSG loop at SoundSong_InitPsgLoop uses the second run. The split at $065DE2 is set by the
 * two `lea` base addresses, not by a delimiter in the bytes.
 */

SongFmDacChannelInitBytes:
    .byte  0x06,0x00,0x01,0x02,0x04,0x05 /* DAC selector, then five FM selectors */
    .byte  0x06,0x00 /* unread tail of the non-PSG run */
SongPsgChannelInitBytes:
    .byte  0x80,0xA0,0xC0 /* three PSG selectors */
    .byte  0x00 /* unread tail of the PSG run */

/*
 * Sound-effect entry: commands $A0-$DF index the 64-longword table at $069028.
 * Entry layout is a 4-byte header, then +$3 descriptors at a stride of exactly
 * 6. Each descriptor installs flags/selector, base-relative unsigned stream
 * offset and transpose/attenuation into a cleared effect record.
 */
/* @input D7.w Effect request $A0-$DF; nonzero descriptor count, valid flags and
 *        selectors 2/4/5/$80/$A0/$C0/$E0 (selector 3 maps to a null pointer).
 * @trash D0-D1 D3-D7 A0-A3 A5
 * @preserve D2 A4 A6
 * @effect Suppress mapped primary record, clear all $30 bytes of each mapped
 *         effect record, install its voice-table/stream/tempo state and counters.
 *         PSG $C0 silences tone/noise; effect FM4/PSG3 suppress special overlays.
 * @note SP balanced, upper SR retained; CCR depends on final override flags.
 *       Does not key off or restore a displaced effect before replacement.
 *       Count zero underflows into 256 descriptors; no selector/count guard.
 */
SoundEffect_LoadCommand:
    lea.l  SoundEffectPointerTable(pc), a0
    subi.b  #Sound_CommandEffectFirst, d7
    lsl.w  #0x2, d7
    movea.l  (a0, d7.w), a3
    movea.l  a3, a1
    moveq  #0, d1
    move.w  (a1)+, d1
    add.l  a3, d1
    move.b  (a1)+, d5
    move.b  (a1)+, d7
    subq.b  #0x1, d7
    moveq  #sndRecordSize, d6
SoundEffect_InitDescriptorLoop:
    moveq  #0, d3
    move.b  SoundEffectDescriptor_ChannelControl(a1), d3
    move.b  d3, d4
    bmi.s  SoundEffect_MapPsgTarget
    subq.w  #0x2, d3
    lsl.w  #0x2, d3
    lea.l  SoundMusicChannelRecordPointers(pc), a5
    movea.l  (a5, d3.w), a5
    bset  #sndFlagSuppressedBit, sndFlags(a5)
    bra.s  SoundEffect_TargetResolved
SoundEffect_MapPsgTarget:
    lsr.w  #0x3, d3
    .if GH_OPTIMIZE
    lea.l  SoundMusicChannelRecordPointers(pc), a5
    .else
    lea.l  SoundMusicChannelRecordPointers.l, a5
    .endif
    movea.l  (a5, d3.w), a5
    bset  #sndFlagSuppressedBit, sndFlags(a5)
    cmpi.b  #0xC0, d4
    bne.s  SoundEffect_TargetResolved
    move.b  d4, d0
    ori.b  #0x1F, d0
    move.b  d0, VDP_PSG.l
    bchg  #0x5, d0
    move.b  d0, VDP_PSG.l
SoundEffect_TargetResolved:
    movea.l  SoundEffectChannelRecordPointers(pc, d3.w), a5
    movea.l  a5, a2
    moveq  #sndRecordSize/4-1, d0
SoundEffect_ClearTargetRecord:
    clr.l  (a2)+
    dbra  d0, SoundEffect_ClearTargetRecord
    move.l  d1, sndInstrumentTableBase(a5)
    move.w  (a1)+, sndFlagsAndChannelControl(a5)
    move.b  d5, sndTempoMultiplier(a5)
    moveq  #0, d0
    move.w  (a1)+, d0
    add.l  a3, d0
    move.l  d0, sndStreamCursor(a5)
    move.w  (a1)+, sndTransposeAndAttenuation(a5)
    move.b  #0x1, sndDurationCounter(a5)
    move.b  d6, sndCallStackPointer(a5)
    tst.b  d4
    bmi.s  SoundEffect_NextDescriptor
    move.b  #YmB4_StereoCenter, sndYmB4Value(a5)
SoundEffect_NextDescriptor:
    dbra  d7, SoundEffect_InitDescriptorLoop
    .if GH_OPTIMIZE
    tst.b  (SoundEffectFm2+SoundRamW).w
    .else
    tst.b  SoundEffectFm2.l
    .endif
    bpl.s  SoundEffect_CheckPsgOverride
    .if GH_OPTIMIZE
    bset  #sndFlagSuppressedBit, (SoundSpecialFmChannel+SoundRamW).w
    .else
    bset  #sndFlagSuppressedBit, SoundSpecialFmChannel.l
    .endif
SoundEffect_CheckPsgOverride:
    .if GH_OPTIMIZE
    tst.b  (SoundEffectPsg3+SoundRamW).w
    .else
    tst.b  SoundEffectPsg3.l
    .endif
    bpl.s  SoundEffect_LoadReturn
    .if GH_OPTIMIZE
    bset  #sndFlagSuppressedBit, (SoundSpecialPsgChannel+SoundRamW).w
    .else
    bset  #sndFlagSuppressedBit, SoundSpecialPsgChannel.l
    .endif
SoundEffect_LoadReturn:
    rts

/*
 * Two overlapping eight-longword tables of $FFF840-based channel-record
 * addresses. $065EAC is read by SoundSong_ResolveOverrideTarget and $065E12/$065E22; $065ECC is read
 * by $065E4C, which makes $065ECC simultaneously entry 8 of the first table and
 * entry 0 of the second. That overlap is how one selector byte serves both index
 * forms (`subq #$2 / lsl #$2` for a positive byte, `lsr #$3` for a negative one).
 * Selector 3 maps to a null slot. Native effect descriptors exclude it;
 * none of these indexed readers adds a runtime selector check.
 */

/*
 * Positive selectors $02/$04/$05 address FM targets through indices 0/2/3;
 * negative selectors $80-$E0 address PSG targets through indices 4-$7. These
 * aliases name each table target by the selector that the consumer decodes.
 */
.equ SoundMusicTarget_FmSelector2, SoundMusicFmChannels+0x60
.equ SoundMusicTarget_FmSelector4, SoundMusicFm4
.equ SoundMusicTarget_FmSelector5, SoundMusicFmChannels+0xC0
.equ SoundMusicTarget_PsgSelector80, SoundMusicPsgChannels
.equ SoundMusicTarget_PsgSelectorA0, SoundMusicPsgChannels+0x30
.equ SoundMusicTarget_PsgSelectorC0, SoundMusicPsg3
.equ SoundMusicTarget_PsgSelectorE0, SoundMusicPsg3
.equ SoundEffectTarget_FmSelector2, SoundEffectFmChannels
.equ SoundEffectTarget_FmSelector4, SoundEffectFm2
.equ SoundEffectTarget_FmSelector5, SoundEffectFmChannels+0x60
.equ SoundEffectTarget_PsgSelector80, SoundEffectFmChannels+0x90
.equ SoundEffectTarget_PsgSelectorA0, SoundEffectFmChannels+0xC0
.equ SoundEffectTarget_PsgSelectorC0, SoundEffectPsg3
.equ SoundEffectTarget_PsgSelectorE0, SoundEffectPsg3

SoundMusicChannelRecordPointers:
    .4byte  SoundMusicTarget_FmSelector2,0x00000000,SoundMusicTarget_FmSelector4,SoundMusicTarget_FmSelector5
    .4byte  SoundMusicTarget_PsgSelector80,SoundMusicTarget_PsgSelectorA0,SoundMusicTarget_PsgSelectorC0,SoundMusicTarget_PsgSelectorE0
SoundEffectChannelRecordPointers:
    .4byte  SoundEffectTarget_FmSelector2,0x00000000,SoundEffectTarget_FmSelector4,SoundEffectTarget_FmSelector5
    .4byte  SoundEffectTarget_PsgSelector80,SoundEffectTarget_PsgSelectorA0,SoundEffectTarget_PsgSelectorC0,SoundEffectTarget_PsgSelectorE0

/*
 * Third bank entry point. It uses the A bank's first entry address ($069128) as
 * a table base with `subi.b #$df,d7`, so its command origin is $E0 - but that
 * collides with the Z80 hand-off range above and $065C0A only reaches here for
 * d7 below $E0, i.e. never. No command number is claimed for it here.
 */
SoundCommand_LoadThirdBankEntry_Unreachable:
    lea.l  SoundPayload_MainBank(pc), a0
    subi.b  #0xDF, d7
    lsl.w  #0x2, d7
    movea.l  (a0, d7.w), a3
    movea.l  a3, a1
    moveq  #0, d0
    move.w  (a1)+, d0
    add.l  a3, d0
    .if GH_OPTIMIZE
    move.l  d0, (SoundEffectInstrumentTable+SoundRamW).w
    .else
    move.l  d0, SoundEffectInstrumentTable.l
    .endif
    move.b  (a1)+, d5
    move.b  (a1)+, d7
    subq.b  #0x1, d7
    moveq  #sndRecordSize, d6
/* @input A3 Header base, A1 descriptor cursor, D5.b tempo, D6.w record stride $30,
 *        D7.w nonzero descriptor count minus one; valid descriptor data.
 *        Effect instrument-table global was installed by the unreachable prefix.
 * @trash D0 D4 D7 A1-A2 A5
 * @preserve D1-D3 D5-D6 A0 A3-A4 A6
 * @effect Clear and install one of two special slots by selector sign, suppress
 *         music FM4/PSG3, then apply current ordinary-effect suppression.
 *         Repeated selectors overwrite the same slot; no record voice-table store.
 * @note SP balanced, upper SR retained, CCR path-dependent. Ordinary dispatch
 *       cannot enter the prefix; this initializer has only a raw diagnostic domain.
 *       PSG tail writes use the last descriptor selector, even if FM.
 */
SoundThirdBank_InitDescriptorLoop:
    move.b  SoundEffectDescriptor_ChannelControl(a1), d4
    bmi.s  SoundThirdBank_MapPsgTarget
    .if GH_OPTIMIZE
    bset  #sndFlagSuppressedBit, (SoundMusicFm4+SoundRamW).w
    lea.l  (SoundSpecialFmChannel+SoundRamW).w, a5
    .else
    bset  #sndFlagSuppressedBit, SoundMusicFm4.l
    lea.l  SoundSpecialFmChannel.l, a5
    .endif
    bra.s  SoundThirdBank_TargetResolved
SoundThirdBank_MapPsgTarget:
    .if GH_OPTIMIZE
    bset  #sndFlagSuppressedBit, (SoundMusicPsg3+SoundRamW).w
    lea.l  (SoundSpecialPsgChannel+SoundRamW).w, a5
    .else
    bset  #sndFlagSuppressedBit, SoundMusicPsg3.l
    lea.l  SoundSpecialPsgChannel.l, a5
    .endif
SoundThirdBank_TargetResolved:
    movea.l  a5, a2
    moveq  #sndRecordSize/4-1, d0
SoundThirdBank_ClearTargetRecord:
    clr.l  (a2)+
    dbra  d0, SoundThirdBank_ClearTargetRecord
    move.w  (a1)+, sndFlagsAndChannelControl(a5)
    move.b  d5, sndTempoMultiplier(a5)
    moveq  #0, d0
    move.w  (a1)+, d0
    add.l  a3, d0
    move.l  d0, sndStreamCursor(a5)
    move.w  (a1)+, sndTransposeAndAttenuation(a5)
    move.b  #0x1, sndDurationCounter(a5)
    move.b  d6, sndCallStackPointer(a5)
    tst.b  d4
    bmi.s  SoundThirdBank_NextDescriptor
    move.b  #YmB4_StereoCenter, sndYmB4Value(a5)
SoundThirdBank_NextDescriptor:
    dbra  d7, SoundThirdBank_InitDescriptorLoop
    .if GH_OPTIMIZE
    tst.b  (SoundEffectFm2+SoundRamW).w
    .else
    tst.b  SoundEffectFm2.l
    .endif
    bpl.s  SoundThirdBank_CheckPsgOverride
    .if GH_OPTIMIZE
    bset  #sndFlagSuppressedBit, (SoundSpecialFmChannel+SoundRamW).w
    .else
    bset  #sndFlagSuppressedBit, SoundSpecialFmChannel.l
    .endif
SoundThirdBank_CheckPsgOverride:
    .if GH_OPTIMIZE
    tst.b  (SoundEffectPsg3+SoundRamW).w
    .else
    tst.b  SoundEffectPsg3.l
    .endif
    bpl.s  SoundThirdBank_LoadReturn
    .if GH_OPTIMIZE
    bset  #sndFlagSuppressedBit, (SoundSpecialPsgChannel+SoundRamW).w
    .else
    bset  #sndFlagSuppressedBit, SoundSpecialPsgChannel.l
    .endif
    ori.b  #0x1F, d4
    move.b  d4, VDP_PSG.l
    bchg  #0x5, d4
    move.b  d4, VDP_PSG.l
SoundThirdBank_LoadReturn:
    rts

/*
 * Six channel-record pointers with no identified maintained consumer.
 * Keep this separate from the indexed music/effect directory: its role is
 * bounded by the record addresses, not an assumed third-bank dispatch.
 */

SoundChannelPointers_Unreferenced:
    .4byte  SoundMusicFm4,SoundMusicPsg3,SoundEffectFm2,SoundEffectPsg3
    .4byte  SoundSpecialFmChannel,SoundSpecialPsgChannel

/* @input A3 Inherited restore cursor when an active special-FM record overrides
 *           selector 4; that branch bypasses the ordinary A3 assignment.
 * @trash D0-D6 A0-A3 A5
 * @preserve D7 A4 A6
 * @effect Stop six effect records, clear request priority and YM mode, restore
 *         displaced music/special record flags and FM voices or PSG noise.
 * @note SP balanced; upper SR retained. Native dispatch cannot reach the sole
 *       special-record constructor; retain the A3 dependency for diagnostic
 *       or externally supplied special state rather than repairing the code.
 *       A skipped conditional key-off leaves D0's word high byte in the byte-only
 *       voice-ID load; restore follows LoadInstrument's raw word-index behavior.
 */
SoundEffects_StopAllAndRestoreMusic:
    .if GH_OPTIMIZE
    clr.b  (SoundPriority+SoundRamW).w
    .else
    clr.b  SoundPriority.l
    .endif
    moveq  #39, d0
    moveq  #0, d1
    jsr  Ym2612_WritePort0Register(pc)
    .if GH_OPTIMIZE
    lea.l  (SoundEffectFmChannels+SoundRamW).w, a5
    .else
    lea.l  SoundEffectFmChannels.l, a5
    .endif
    moveq  #5, d6
SoundEffects_RestoreLoop:
    tst.b  sndFlags(a5)
    bpl.w  SoundEffects_NextRestoreChannel
    bclr  #sndFlagActiveBit, sndFlags(a5)
    moveq  #0, d3
    move.b  sndChannelControl(a5), d3
    bmi.s  SoundEffects_RestorePsgChannel
    jsr  FmChannel_KeyOffIfAllowed(pc)
    cmpi.b  #0x4, d3
    bne.s  SoundEffects_MapFmMusicChannel
    .if GH_OPTIMIZE
    tst.b  (SoundSpecialFmChannel+SoundRamW).w
    .else
    tst.b  SoundSpecialFmChannel.l
    .endif
    bpl.s  SoundEffects_MapFmMusicChannel
    .if GH_OPTIMIZE
    lea.l  (SoundSpecialFmChannel+SoundRamW).w, a5
    movea.l  (SoundEffectInstrumentTable+SoundRamW).w, a1
    .else
    lea.l  SoundSpecialFmChannel.l, a5
    movea.l  SoundEffectInstrumentTable.l, a1
    .endif
    bra.s  SoundEffects_RestoreFmChannel
SoundEffects_MapFmMusicChannel:
    subq.b  #0x2, d3
    lsl.b  #0x2, d3
    lea.l  SoundMusicChannelRecordPointers(pc), a0
    movea.l  a5, a3
    movea.l  (a0, d3.w), a5
    .if GH_OPTIMIZE
    movea.l  (SoundMusicInstrumentTable+SoundRamW).w, a1
    .else
    movea.l  SoundMusicInstrumentTable.l, a1
    .endif
SoundEffects_RestoreFmChannel:
    bclr  #sndFlagSuppressedBit, sndFlags(a5)
    bset  #sndFlagReleasedBit, sndFlags(a5)
    move.b  sndFmInstrumentId(a5), d0
    jsr  FmChannel_LoadInstrument(pc)
    movea.l  a3, a5
    bra.s  SoundEffects_NextRestoreChannel
SoundEffects_RestorePsgChannel:
    jsr  PsgChannel_KeyOff(pc)
    .if GH_OPTIMIZE
    lea.l  (SoundSpecialPsgChannel+SoundRamW).w, a0
    .else
    lea.l  SoundSpecialPsgChannel.l, a0
    .endif
    cmpi.b  #0xE0, d3
    beq.s  SoundEffects_RestoreMappedPsg
    cmpi.b  #0xC0, d3
    beq.s  SoundEffects_RestoreMappedPsg
    lsr.b  #0x3, d3
    lea.l  SoundMusicChannelRecordPointers(pc), a0
    movea.l  (a0, d3.w), a0
SoundEffects_RestoreMappedPsg:
    bclr  #sndFlagSuppressedBit, sndFlags(a0)
    bset  #sndFlagReleasedBit, sndFlags(a0)
    cmpi.b  #SoundChannel_PsgNoise, sndChannelControl(a0)
    bne.s  SoundEffects_NextRestoreChannel
    move.b  sndPsgNoiseCommand(a0), VDP_PSG.l
SoundEffects_NextRestoreChannel:
    adda.w  #sndRecordSize, a5
    dbra  d6, SoundEffects_RestoreLoop
    rts
/* @input Two special records, displaced music FM4/PSG3 and valid music voice table.
 * @trash D0-D5 A0-A2 A5
 * @preserve D6-D7 A3-A4 A6
 * @effect Clear active on each active special record. If it is suppressed, leave
 *         displaced music alone; otherwise key off, unsuppress/release music,
 *         reload an active FM voice or restore active PSG noise selector $E0.
 * @note Held does not prevent raw key-off here. Inactive music still gets its
 *       flags restored, but no voice/noise write. SP balanced; upper SR retained,
 *       CCR and final A5 depend on the last PSG restore path.
 */
SoundEffects_StopSpecialChannelsAndRestoreMusic:
    .if GH_OPTIMIZE
    lea.l  (SoundSpecialFmChannel+SoundRamW).w, a5
    .else
    lea.l  SoundSpecialFmChannel.l, a5
    .endif
    tst.b  sndFlags(a5)
    bpl.s  SoundEffects_RestoreSpecialPsg
    bclr  #sndFlagActiveBit, sndFlags(a5)
    btst  #sndFlagSuppressedBit, sndFlags(a5)
    bne.s  SoundEffects_RestoreSpecialPsg
    jsr  FmChannel_KeyOff(pc)
    .if GH_OPTIMIZE
    lea.l  (SoundMusicFm4+SoundRamW).w, a5
    .else
    lea.l  SoundMusicFm4.l, a5
    .endif
    bclr  #sndFlagSuppressedBit, sndFlags(a5)
    bset  #sndFlagReleasedBit, sndFlags(a5)
    tst.b  sndFlags(a5)
    bpl.s  SoundEffects_RestoreSpecialPsg
    .if GH_OPTIMIZE
    movea.l  (SoundMusicInstrumentTable+SoundRamW).w, a1
    .else
    movea.l  SoundMusicInstrumentTable.l, a1
    .endif
    move.b  sndFmInstrumentId(a5), d0
    jsr  FmChannel_LoadInstrument(pc)
SoundEffects_RestoreSpecialPsg:
    .if GH_OPTIMIZE
    lea.l  (SoundSpecialPsgChannel+SoundRamW).w, a5
    .else
    lea.l  SoundSpecialPsgChannel.l, a5
    .endif
    tst.b  sndFlags(a5)
    bpl.s  SoundEffects_RestoreReturn
    bclr  #sndFlagActiveBit, sndFlags(a5)
    btst  #sndFlagSuppressedBit, sndFlags(a5)
    bne.s  SoundEffects_RestoreReturn
    jsr  PsgChannel_WriteKeyOff(pc)
    .if GH_OPTIMIZE
    lea.l  (SoundMusicPsg3+SoundRamW).w, a5
    .else
    lea.l  SoundMusicPsg3.l, a5
    .endif
    bclr  #sndFlagSuppressedBit, sndFlags(a5)
    bset  #sndFlagReleasedBit, sndFlags(a5)
    tst.b  sndFlags(a5)
    bpl.s  SoundEffects_RestoreReturn
    cmpi.b  #SoundChannel_PsgNoise, sndChannelControl(a5)
    bne.s  SoundEffects_RestoreReturn
    move.b  sndPsgNoiseCommand(a5), VDP_PSG.l
SoundEffects_RestoreReturn:
    rts
SoundFade_Begin:
    jsr  SoundEffects_StopSpecialChannelsAndRestoreMusic(pc)
    .if GH_OPTIMIZE
    move.b  #Sound_FadeCountdownReload, (SoundFadeStepCounter+SoundRamW).w
    move.b  #Sound_FadeStepCount, (SoundFadeFramesRemaining+SoundRamW).w
    clr.b  (SoundPrimaryChannels+SoundRamW).w
    .else
    move.b  #Sound_FadeCountdownReload, SoundFadeStepCounter.l
    move.b  #Sound_FadeStepCount, SoundFadeFramesRemaining.l
    clr.b  SoundPrimaryChannels.l
    .endif
    rts

/*
 * Fade, reset, and channel-shutdown control.
 */

/*
 * Three countdown decrements precede the attenuation step on the fourth call.
 * Only primary FM/PSG records participate; overlays keep their own levels.
 * The terminal step takes the full reset path, including its wider RAM clear.
 */
/* @trash D0-D7 A0-A2 A5
 * @preserve A3-A4 A6
 * @effect Every fourth service call advances primary FM/PSG attenuation;
 *         overflow clears active flags. The terminal step resets sound.
 * @note SP balanced; upper SR retained. Begin arms 40 steps; only the first
 *       39 attenuate records, the 40th takes SoundDriver_ResetAll. Pause skips
 *       this service entirely. Overlays are not part of the attenuation walk.
 */
SoundFade_Update:
    moveq  #0, d0
    .if GH_OPTIMIZE
    move.b  (SoundFadeFramesRemaining+SoundRamW).w, d0
    .else
    move.b  SoundFadeFramesRemaining.l, d0
    .endif
    beq.s  SoundFade_Return
    .if GH_OPTIMIZE
    move.b  (SoundFadeStepCounter+SoundRamW).w, d0
    .else
    move.b  SoundFadeStepCounter.l, d0
    .endif
    beq.s  SoundFade_AdvanceStep
    .if GH_OPTIMIZE
    subq.b  #0x1, (SoundFadeStepCounter+SoundRamW).w
    .else
    subq.b  #0x1, SoundFadeStepCounter.l
    .endif
SoundFade_Return:
    rts
SoundFade_AdvanceStep:
    .if GH_OPTIMIZE
    subq.b  #0x1, (SoundFadeFramesRemaining+SoundRamW).w
    .else
    subq.b  #0x1, SoundFadeFramesRemaining.l
    .endif
    beq.w  SoundDriver_ResetAll
    .if GH_OPTIMIZE
    move.b  #Sound_FadeCountdownReload, (SoundFadeStepCounter+SoundRamW).w
    lea.l  (SoundMusicFmChannels+SoundRamW).w, a5
    .else
    move.b  #Sound_FadeCountdownReload, SoundFadeStepCounter.l
    lea.l  SoundMusicFmChannels.l, a5
    .endif
    moveq  #5, d7
SoundFade_FmLoop:
    tst.b  sndFlags(a5)
    bpl.s  SoundFade_NextFm
    addq.b  #0x1, sndAttenuation(a5)
    bpl.s  SoundFade_ApplyFm
    bclr  #sndFlagActiveBit, sndFlags(a5)
    bra.s  SoundFade_NextFm
SoundFade_ApplyFm:
    jsr  FmChannel_ApplyTotalLevels(pc)
SoundFade_NextFm:
    adda.w  #sndRecordSize, a5
    dbra  d7, SoundFade_FmLoop
    moveq  #2, d7
SoundFade_PsgLoop:
    tst.b  sndFlags(a5)
    bpl.s  SoundFade_NextPsg
    addq.b  #0x1, sndAttenuation(a5)
    cmpi.b  #0x10, sndAttenuation(a5)
    bcs.s  SoundFade_ApplyPsg
    bclr  #sndFlagActiveBit, sndFlags(a5)
    bra.s  SoundFade_NextPsg
SoundFade_ApplyPsg:
    move.b  sndAttenuation(a5), d6
    jsr  PsgChannel_WriteAttenuationD6(pc)
SoundFade_NextPsg:
    adda.w  #sndRecordSize, a5
    dbra  d7, SoundFade_PsgLoop
    rts

/*
 * At the configured cadence, add one tick back to each active primary-channel
 * duration. The subsequent channel update subtracts that tick, delaying event
 * progression for this frame.
 */
/* @trash D0-D1 A0
 * @preserve D2-D7 A1-A6
 * @effect Reload zero disables tempo compensation. Otherwise decrement the
 *         byte counter, reload on zero, and add one to active primary durations
 *         with byte wraparound; no effect/special records or hardware writes.
 * @note SP balanced; upper SR retained. Fast paths preserve all GP. Sweep
 *       returns D0=$30, D1=$FFFF, A0=SoundEffectFmChannels (end of primary bank).
 */
SoundTempo_DelayActiveChannels:
    .if GH_OPTIMIZE
    tst.b  (SoundTempoReload+SoundRamW).w
    .else
    tst.b  SoundTempoReload.l
    .endif
    beq.s  SoundTempo_Return
    .if GH_OPTIMIZE
    subq.b  #0x1, (SoundTempoCounter+SoundRamW).w
    .else
    subq.b  #0x1, SoundTempoCounter.l
    .endif
    bne.s  SoundTempo_Return
    .if GH_OPTIMIZE
    move.b  (SoundTempoReload+SoundRamW).w, (SoundTempoCounter+SoundRamW).w
    lea.l  (SoundPrimaryChannels+SoundRamW).w, a0
    .else
    move.b  SoundTempoReload.l, SoundTempoCounter.l
    lea.l  SoundPrimaryChannels.l, a0
    .endif
    moveq  #sndRecordSize, d0
    moveq  #Sound_PrimaryChannelCount-1, d1
SoundTempo_ChannelLoop:
    tst.b  sndFlags(a0)
    bpl.s  SoundTempo_NextChannel
    addq.b  #0x1, sndDurationCounter(a0)
SoundTempo_NextChannel:
    adda.w  d0, a0
    dbra  d1, SoundTempo_ChannelLoop
SoundTempo_Return:
    rts

/* @input A5 FM record; sndChannelControl selects YM channel and port.
 * @trash D0-D4 A0
 * @preserve D5-D7 A1-A6
 * @effect Acquire Z80 bus/DAC-idle interlock, write TL=$7F and RR=$0F for
 *         each of four operators, then release the bus. Channel RAM unchanged.
 * @note SP balanced; upper SR retained; final NZVC=$4, X=0 for the valid
 *       native FM selectors (0,1,2,4,5,6) supplied by callers.
 */
Ym2612_ResetChannelParameters:
    jsr  SoundZ80Bus_AcquireWhenDriverIdle(pc)
    moveq  #3, d4
    moveq  #64, d3
    moveq  #127, d1
Ym2612_ResetChannelLoop:
    move.b  d3, d0
    jsr  Ym2612_WriteChannelRegister_NoBus(pc)
    addq.b  #0x4, d3
    dbra  d4, Ym2612_ResetChannelLoop
    moveq  #3, d4
    move.b  #0x80, d3
    moveq  #15, d1
Ym2612_ResetOperatorLoop:
    move.b  d3, d0
    jsr  Ym2612_WriteChannelRegister_NoBus(pc)
    addq.b  #0x4, d3
    dbra  d4, Ym2612_ResetOperatorLoop
    move.w  #Z80_BusRequest_Release, Z80_BusRequest.l
    rts

Ym2612_SilenceAllChannels:
    moveq  #2, d2
    moveq  #40, d0
    jsr  SoundZ80Bus_AcquireWhenDriverIdle(pc)
Ym2612_SilenceKeyOffLoop:
    move.b  d2, d1
    jsr  Ym2612_WritePort0_NoBus(pc)
    addq.b  #0x4, d1
    jsr  Ym2612_WritePort0_NoBus(pc)
    dbra  d2, Ym2612_SilenceKeyOffLoop
    moveq  #64, d0
    moveq  #127, d1
    moveq  #2, d3
Ym2612_SilenceRegisterGroupLoop:
    moveq  #3, d2
Ym2612_SilenceOperatorLoop:
    jsr  Ym2612_WritePort0_NoBus(pc)
    jsr  Ym2612_WritePort1_NoBus(pc)
    addq.w  #0x4, d0
    dbra  d2, Ym2612_SilenceOperatorLoop
    subi.b  #0xF, d0
    dbra  d3, Ym2612_SilenceRegisterGroupLoop
    move.w  #Z80_BusRequest_Release, Z80_BusRequest.l
    rts

/* @trash D0-D3 A0
 * @preserve D4-D7 A1-A6
 * @effect Set YM DAC enable/mode, clear exactly $390 bytes from SoundWorkRamBase,
 *         publish idle, key off and attenuate all FM/PSG hardware channels.
 * @note SP balanced; upper SR retained; NZVC=$8, X=0. The RAM clear ends at
 *       $FFFB90: it is not the full 24-slot scheduler extent or special tail.
 *       This resets 68000 scheduling, not Z80 playback or its shared trailer.
 *       An active sample continues and its normal finish can disable DAC again.
 */
SoundDriver_ResetAll:
    moveq  #43, d0
    move.b  #0x80, d1
    jsr  Ym2612_WritePort0Register(pc)
    moveq  #39, d0
    moveq  #0, d1
    jsr  Ym2612_WritePort0Register(pc)
    .if GH_OPTIMIZE
    lea.l  (SoundWorkRamBase+SoundRamW).w, a0
    .else
    movea.l  #SoundWorkRamBase, a0
    .endif
    move.w  #Sound_FullResetClearBytes/4-1, d0
SoundDriver_ClearWorkRamLoop:
    clr.l  (a0)+
    dbra  d0, SoundDriver_ClearWorkRamLoop
    .if GH_OPTIMIZE
    move.b  #Sound_CommandIdle, (SoundPendingCommand+SoundRamW).w
    .else
    move.b  #Sound_CommandIdle, SoundPendingCommand.l
    .endif
    jsr  Ym2612_SilenceAllChannels(pc)
    bra.w  PsgChannels_SilenceAll

/*
 * Song loading preserves the accepted request priority, not a master flag.
 * Clear globals and all ten primary records ($220 bytes), leaving effect and
 * special storage untouched; restore priority and publish the idle sentinel.
 */
/* @trash D0-D1 A0
 * @preserve D2-D7 A1-A6
 * @effect Clear exactly $220 bytes from SoundWorkRamBase, restore SoundPriority,
 *         publish idle and write YM mode $27=0. Effect/special RAM is retained.
 * @note SP balanced; upper SR and X retained; NZVC=$8 from the idle byte.
 *       Returns D0=$FFFF, D1=priority, A0=SoundEffectFmChannels.
 */
SoundDriver_ResetPreservingPriority:
    moveq  #39, d0
    moveq  #0, d1
    jsr  Ym2612_WritePort0Register(pc)
    .if GH_OPTIMIZE
    lea.l  (SoundWorkRamBase+SoundRamW).w, a0
    move.b  (SoundPriority+SoundRamW).w, d1
    .else
    movea.l  #SoundWorkRamBase, a0
    move.b  SoundPriority.l, d1
    .endif
    move.w  #Sound_PriorityResetClearBytes/4-1, d0
SoundDriver_ClearPreservedWorkRamLoop:
    clr.l  (a0)+
    dbra  d0, SoundDriver_ClearPreservedWorkRamLoop
    .if GH_OPTIMIZE
    move.b  d1, (SoundPriority+SoundRamW).w
    move.b  #Sound_CommandIdle, (SoundPendingCommand+SoundRamW).w
    .else
    move.b  d1, SoundPriority.l
    move.b  #Sound_CommandIdle, SoundPendingCommand.l
    .endif
    rts

/*
 * Z80 payload loading and FM key control.
 */

/*
 * Copy the complete Z80 driver into its RAM window, install its bank pointer,
 * pulse Z80 reset, release the bus, then reset the 68000-side sound state.
 * The copy ends at $1F27, below the shared trailer. Reload abandons the current
 * nibble stream without acknowledging request/index/mailbox or clearing repeat
 * state. Z80 initialization clears only busy; queued commands survive reset.
 */
SoundDriver_LoadZ80AndReset:
    move.w  #Z80_BusRequest_Take, Z80_BusRequest.l
SoundDriver_WaitForZ80Bus:
    btst  #Z80_BusRequest_GrantedBit, Z80_BusRequest.l
    bne.s  SoundDriver_WaitForZ80Bus
    lea.l  Z80Driver_Image(pc), a0
    lea.l  Z80_RAM.l, a1
    move.w  #Sound_Z80PayloadBytes-1, d0
SoundDriver_CopyZ80PayloadLoop:
    move.b  (a0)+, (a1)+
    dbra  d0, SoundDriver_CopyZ80PayloadLoop
/*
 * Packed control bytes $14,$89,$07,$80 give Z80 window pointer $8914
 * and nine serial bank bits $00F, together addressing ROM $078914.
 */
    lea.l  SoundZ80_ExternalDpcmBankPointer.l, a0
    move.b  #MainRomDpcmBank_WindowLow, (a0)+
    move.b  #MainRomDpcmBank_WindowHigh, (a0)+
    move.b  #MainRomDpcmBank_SerialHigh, (a0)+
    move.b  #MainRomDpcmBank_SerialLowBit, (a0)
    .if GH_HD_PCM
    clr.b  SoundZ80_RequestState.l
    clr.b  SoundZ80_DacBusy.l
    clr.b  SoundZ80_DrumMailbox.l
    clr.b  SoundZ80_CommandMailbox.l
    .endif
    move.w  #Z80_Reset_Assert, Z80_Reset.l
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    move.w  #Z80_Reset_Release, Z80_Reset.l
    move.w  #Z80_BusRequest_Release, Z80_BusRequest.l
    bra.w  SoundDriver_ResetAll

/* @input A5 FM record; released or suppressed flags inhibit this write.
 * @trash D0-D1 A0
 * @preserve D2-D7 A1-A6
 * @effect Write YM port-0 register $28 with selector | $F0 (all operators on),
 *         acquiring and releasing the Z80 bus. Channel RAM unchanged.
 * @note SP balanced; upper SR/X retained. Blocked path retains GP and NVC,
 *       clears Z; successful path returns NZVC=$4.
 */
FmChannel_KeyOnIfAllowed:
    btst  #sndFlagReleasedBit, sndFlags(a5)
    bne.s  FmChannel_KeyOnReturn
    btst  #sndFlagSuppressedBit, sndFlags(a5)
    bne.s  FmChannel_KeyOnReturn
    moveq  #YM2612_KeyOnOffRegister, d0
    move.b  sndChannelControl(a5), d1
    ori.b  #YM2612_AllOperatorsOn, d1
    bra.opt  Ym2612_WritePort0Register
FmChannel_KeyOnReturn:
    rts

/* @input A5 FM record; held or suppressed flags inhibit this write.
 * @trash D0-D1 A0
 * @preserve D2-D7 A1-A6
 * @effect Write YM port-0 register $28 with selector only (all operators off),
 *         acquiring and releasing the Z80 bus. Channel RAM unchanged.
 * @note SP balanced; upper SR/X retained. Blocked path retains GP and NVC,
 *       clears Z; successful path returns NZVC=$4.
 */
FmChannel_KeyOffIfAllowed:
    btst  #sndFlagHoldBit, sndFlags(a5)
    bne.s  FmChannel_KeyOffReturn
    btst  #sndFlagSuppressedBit, sndFlags(a5)
    bne.s  FmChannel_KeyOffReturn

/*
 * Write register $28 with the selector only: all four operator key bits clear.
 * Held/suppressed gates belong to the conditional entry above; this raw entry
 * always writes. Both paths use the bus-owning port-0 write tail.
 */
FmChannel_KeyOff:
    moveq  #YM2612_KeyOnOffRegister, d0
    move.b  sndChannelControl(a5), d1
    bra.opt  Ym2612_WritePort0Register

/*
 * YM2612 register writes, Z80-bus arbitration, and FM frequency lookup.
 * Both CPUs share the chip's address latch, including the selected register
 * bank. Hold the bus through each address/data pair, not just the data write.
 */

    .include "../gnu/hardware/z80.inc"

FmChannel_KeyOffReturn:
    rts

/* @input D0.b Base YM channel register.
 * @input D1.b Register value.
 * @input A5 FM record; sndChannelControl selects channel/port.
 * @trash D0 D2 A0
 * @preserve D1 D3-D7 A1-A6
 * @effect Suppressed records skip; otherwise acquire bus/DAC-idle interlock,
 *         write the selected YM register and release. Active flag is not read.
 * @note SP balanced; upper SR retained. Blocked path retains GP/NVCX and
 *       clears Z. Success has NZVC=$4; X follows byte register-index addition.
 */
Ym2612_WriteChannelRegisterIfUnsuppressed:
    btst  #sndFlagSuppressedBit, sndFlags(a5)
    bne.s  Ym2612_ChannelRegisterWriteReturn
    jsr  SoundZ80Bus_AcquireWhenDriverIdle(pc)
    jsr  Ym2612_WriteChannelRegister_NoBus(pc)
    move.w  #Z80_BusRequest_Release, Z80_BusRequest.l
Ym2612_ChannelRegisterWriteReturn:
    rts

/* @input D0.b YM port-0 register index.
 * @input D1.b Register value.
 * @trash A0
 * @preserve D0-D7 A1-A6
 * @effect Acquire bus/DAC-idle interlock, wait for YM readiness, write address
 *         and data, then release the bus. No channel RAM writes.
 * @note SP balanced; upper SR/X retained; NZVC=$4, A0=$00A04000.
 */
Ym2612_WritePort0Register:
    jsr  SoundZ80Bus_AcquireWhenDriverIdle(pc)
    jsr  Ym2612_WritePort0_NoBus(pc)
    move.w  #Z80_BusRequest_Release, Z80_BusRequest.l
    rts

/*
 * @input D0.b Base YM channel register.
 * @input D1.b Register value.
 * @input A5 FM record; sndChannelControl selects channel/port.
 * @trash D0 D2 A0
 * @preserve D1 D3-D7 A1-A6
 * @effect Write YM address/data while the caller holds the Z80 bus with DAC
 *         idle. Does not acquire or release it; channel RAM unchanged.
 * @note SP balanced; upper SR retained. D0 low byte adds selector (port 0), or
 *       selector with bit 2 cleared (port 1); D2 low byte changes only on port 1.
 *       A0=$00A04000; NZ follows D1.b, VC=0, X follows the byte addition.
 */
Ym2612_WriteChannelRegister_NoBus:
    btst  #SoundYm_Port1Bit, sndChannelControl(a5)
    bne.s  Ym2612_WriteChannelRegisterPort1_NoBus
    add.b  sndChannelControl(a5), d0

Ym2612_WritePort0_NoBus:
    lea.l  YM2612_Port0Address.l, a0
Ym2612_WaitPort0AddressReady:
    .if GH_OPTIMIZE
    tst.b  (a0)
    bmi.s  Ym2612_WaitPort0AddressReady
    .else
    btst  #YM2612_BusyBit, (a0)
    bne.s  Ym2612_WaitPort0AddressReady
    .endif
    move.b  d0, (a0)
    nop
Ym2612_WaitPort0DataReady:
    .if GH_OPTIMIZE
    tst.b  (a0)
    bmi.s  Ym2612_WaitPort0DataReady
    .else
    btst  #YM2612_BusyBit, (a0)
    bne.s  Ym2612_WaitPort0DataReady
    .endif
    move.b  d1, YM2612_Port0DataOffset(a0)
    rts

Ym2612_WriteChannelRegisterPort1_NoBus:
    move.b  sndChannelControl(a5), d2
    bclr  #SoundYm_Port1Bit, d2
    add.b  d2, d0

Ym2612_WritePort1_NoBus:
    lea.l  YM2612_Port0Address.l, a0
Ym2612_WaitPort1AddressReady:
    .if GH_OPTIMIZE
    tst.b  (a0)
    bmi.s  Ym2612_WaitPort1AddressReady
    .else
    btst  #YM2612_BusyBit, (a0)
    bne.s  Ym2612_WaitPort1AddressReady
    .endif
    move.b  d0, YM2612_Port1AddressOffset(a0)
    nop
Ym2612_WaitPort1DataReady:
    .if GH_OPTIMIZE
    tst.b  (a0)
    bmi.s  Ym2612_WaitPort1DataReady
    .else
    btst  #YM2612_BusyBit, (a0)
    bne.s  Ym2612_WaitPort1DataReady
    .endif
    move.b  d1, YM2612_Port1DataOffset(a0)
    rts

/*
 * @preserve D0-D7 A0-A6
 * @effect Request Z80 bus and wait for grant. If DAC busy bit is set, release
 *         the bus and retry, allowing the Z80 to finish its hardware write.
 * @note Returns with bus held, SP balanced, upper SR/X retained, NZVC=$4.
 *       Neither grant nor busy retry has a bounded execution-time guarantee.
 *       Z80 busy covers enable and decoded DAC pairs, not its finish-disable
 *       pair. This interlock is not proof of every possible finish interleaving.
 */
SoundZ80Bus_AcquireWhenDriverIdle:
    move.w  #Z80_BusRequest_Take, Z80_BusRequest.l
SoundZ80Bus_WaitForGrant:
    btst  #Z80_BusRequest_GrantedBit, Z80_BusRequest.l
    bne.s  SoundZ80Bus_WaitForGrant
    btst  #SoundZ80_DacBusyBit, SoundZ80_DacBusy.l
    beq.s  SoundZ80Bus_Acquired
    move.w  #Z80_BusRequest_Release, Z80_BusRequest.l
    nop
    nop
    nop
    nop
    nop
    bra.s  SoundZ80Bus_AcquireWhenDriverIdle
SoundZ80Bus_Acquired:
    rts

/*
 * Apply the pending signed attenuation transition to the six primary FM and
 * three primary PSG records. Positive state advances toward silence and latches
 * at state 2; negative state reverses the step and clears on completion.
 */
SoundAttenuationTransition_Update:
    .if GH_OPTIMIZE
    tst.b  (SoundAttenuationTransition+SoundRamW).w
    .else
    tst.b  SoundAttenuationTransition.l
    .endif
    beq.opt  SoundAttenuation_Return
    .if GH_OPTIMIZE
    cmpi.b  #0x2, (SoundAttenuationTransition+SoundRamW).w
    .else
    cmpi.b  #0x2, SoundAttenuationTransition.l
    .endif
    beq.opt  SoundAttenuation_Return
    .if GH_OPTIMIZE
    move.b  (SoundAttenuationFmStep+SoundRamW).w, d6
    lea.l  (SoundMusicFmChannels+SoundRamW).w, a5
    .else
    move.b  SoundAttenuationFmStep.l, d6
    lea.l  SoundMusicFmChannels.l, a5
    .endif
    moveq  #5, d7
SoundAttenuation_FmLoop:
    tst.b  sndFlags(a5)
    bpl.s  SoundAttenuation_NextFm
    .if GH_OPTIMIZE
    tst.b  (SoundAttenuationTransition+SoundRamW).w
    .else
    tst.b  SoundAttenuationTransition.l
    .endif
    bpl.s  SoundAttenuation_IncreaseFm
    sub.b  d6, sndAttenuation(a5)
    bra.s  SoundAttenuation_ApplyFm
SoundAttenuation_IncreaseFm:
    add.b  d6, sndAttenuation(a5)
    bmi.s  SoundAttenuation_NextFm
SoundAttenuation_ApplyFm:
    jsr  FmChannel_ApplyTotalLevels(pc)
SoundAttenuation_NextFm:
    adda.w  #sndRecordSize, a5
    dbra  d7, SoundAttenuation_FmLoop
    .if GH_OPTIMIZE
    move.b  (SoundAttenuationPsgStep+SoundRamW).w, d5
    .else
    move.b  SoundAttenuationPsgStep.l, d5
    .endif
    moveq  #2, d7
SoundAttenuation_PsgLoop:
    tst.b  sndFlags(a5)
    bpl.s  SoundAttenuation_NextPsg
    .if GH_OPTIMIZE
    tst.b  (SoundAttenuationTransition+SoundRamW).w
    .else
    tst.b  SoundAttenuationTransition.l
    .endif
    bpl.s  SoundAttenuation_IncreasePsg
    sub.b  d5, sndAttenuation(a5)
    bra.s  SoundAttenuation_ApplyPsg
SoundAttenuation_IncreasePsg:
    add.b  d5, sndAttenuation(a5)
    cmpi.b  #0x10, sndAttenuation(a5)
    bcc.s  SoundAttenuation_NextPsg
SoundAttenuation_ApplyPsg:
    move.b  sndAttenuation(a5), d6
    jsr  PsgChannel_WriteAttenuationD6(pc)
SoundAttenuation_NextPsg:
    adda.w  #sndRecordSize, a5
    dbra  d7, SoundAttenuation_PsgLoop
    .if GH_OPTIMIZE
    tst.b  (SoundAttenuationTransition+SoundRamW).w
    .else
    tst.b  SoundAttenuationTransition.l
    .endif
    bmi.s  SoundAttenuation_ClearTransition
    .if GH_OPTIMIZE
    move.b  #0x2, (SoundAttenuationTransition+SoundRamW).w
    .else
    move.b  #0x2, SoundAttenuationTransition.l
    .endif
    rts
SoundAttenuation_ClearTransition:
    .if GH_OPTIMIZE
    clr.b  (SoundAttenuationTransition+SoundRamW).w
    .else
    clr.b  SoundAttenuationTransition.l
    .endif
SoundAttenuation_Return:
    rts

.LGasPcTarget_066468:
/*
 * Precomputed YM2612 octave|F-number words for all 128 masked note indices
 * n = (note - $80 + transpose) & $7F: FNumber[n % 12] | (((n / 12) & 7) << 11).
 * Replaces runtime DIVU.W #12 in FmChannel_DecodeNoteFrequency with exact O(1) lookup.
 */
FmFNumberTable_ByOctaveStep:
    .if GH_OPTIMIZE
FmNotePitchTable:
    .2byte  0x025E,0x0284,0x02AB,0x02D3,0x02FE,0x032D,0x035C,0x038F,0x03C5,0x03FF,0x043C,0x047C /* notes   0.. 11 */
    .2byte  0x0A5E,0x0A84,0x0AAB,0x0AD3,0x0AFE,0x0B2D,0x0B5C,0x0B8F,0x0BC5,0x0BFF,0x0C3C,0x0C7C /* notes  12.. 23 */
    .2byte  0x125E,0x1284,0x12AB,0x12D3,0x12FE,0x132D,0x135C,0x138F,0x13C5,0x13FF,0x143C,0x147C /* notes  24.. 35 */
    .2byte  0x1A5E,0x1A84,0x1AAB,0x1AD3,0x1AFE,0x1B2D,0x1B5C,0x1B8F,0x1BC5,0x1BFF,0x1C3C,0x1C7C /* notes  36.. 47 */
    .2byte  0x225E,0x2284,0x22AB,0x22D3,0x22FE,0x232D,0x235C,0x238F,0x23C5,0x23FF,0x243C,0x247C /* notes  48.. 59 */
    .2byte  0x2A5E,0x2A84,0x2AAB,0x2AD3,0x2AFE,0x2B2D,0x2B5C,0x2B8F,0x2BC5,0x2BFF,0x2C3C,0x2C7C /* notes  60.. 71 */
    .2byte  0x325E,0x3284,0x32AB,0x32D3,0x32FE,0x332D,0x335C,0x338F,0x33C5,0x33FF,0x343C,0x347C /* notes  72.. 83 */
    .2byte  0x3A5E,0x3A84,0x3AAB,0x3AD3,0x3AFE,0x3B2D,0x3B5C,0x3B8F,0x3BC5,0x3BFF,0x3C3C,0x3C7C /* notes  84.. 95 */
    .2byte  0x025E,0x0284,0x02AB,0x02D3,0x02FE,0x032D,0x035C,0x038F,0x03C5,0x03FF,0x043C,0x047C /* notes  96..107 */
    .2byte  0x0A5E,0x0A84,0x0AAB,0x0AD3,0x0AFE,0x0B2D,0x0B5C,0x0B8F,0x0BC5,0x0BFF,0x0C3C,0x0C7C /* notes 108..119 */
    .2byte  0x125E,0x1284,0x12AB,0x12D3,0x12FE,0x132D,0x135C,0x138F /* notes 120..127 */
    .else
    .2byte  0x025E,0x0284,0x02AB,0x02D3 /* C C# D D# */
    .2byte  0x02FE,0x032D,0x035C,0x038F /* E F F# G */
    .2byte  0x03C5,0x03FF,0x043C,0x047C /* G# A A# B */
    .endif

/*
 * PSG channel event processing.
 */

/* @input A5 PSG record; valid event/tone/envelope/sweep resources.
 * @trash D0-D6 A0-A5
 * @preserve D7 A6
 * @effect Expiry clears hold, reads/commits event, writes tone then envelope.
 *         Sustain performs gate -> selected envelope -> sweep -> effect tone.
 * @note Scheduler owns active gating. Gate expiry skips remaining sustain;
 *       E3/F2 exit reader/updater. Normal SP balanced; upper SR retained, CCR
 *       path-dependent. A rest still services its selected envelope afterward.
 */
PsgChannel_Update:
    subq.b  #0x1, sndDurationCounter(a5)
    bne.s  PsgChannel_UpdateSustainFrame
    bclr  #sndFlagHoldBit, sndFlags(a5)
    jsr  PsgChannel_ReadNextEvent(pc)
    jsr  PsgChannel_LoadBaseToneOrRest(pc)
    bra.w  PsgEnvelope_UpdateChannel
PsgChannel_UpdateSustainFrame:
    jsr  SoundChannel_UpdateGateTimer(pc)
    jsr  PsgEnvelope_UpdateIfSelected(pc)
    jsr  SoundChannel_UpdatePitchSweep(pc)
    bra.opt  PsgChannel_WriteEffectTone

/* @input A5 PSG record with valid command/event stream and tone-table index.
 * @trash D0-D6 A0-A5
 * @preserve D7 A6
 * @effect Clear released and execute commands. Note decode commits before the
 *         optional duration is read; then commit again, including sweep reload.
 *         Duration-only events retain base tone; high lookahead reuses reload.
 * @note Normal SP balanced; E3/F2 require the reader/updater call-stack shape.
 *       Upper SR retained, CCR path-dependent; no malformed stream bound.
 */
PsgChannel_ReadNextEvent:
    bclr  #sndFlagReleasedBit, sndFlags(a5)
    movea.l  sndStreamCursor(a5), a4
PsgChannel_ReadEventLoop:
    moveq  #0, d5
    move.b  (a4)+, d5
    cmpi.b  #SoundSequence_FirstCommand, d5
    bcs.s  PsgChannel_HandleEvent
    jsr  SoundSequence_DispatchCommand(pc)
    bra.s  PsgChannel_ReadEventLoop
PsgChannel_HandleEvent:
    tst.b  d5
    bpl.s  PsgChannel_SetEventDuration
    jsr  PsgChannel_DecodeNoteTone(pc)
    move.b  (a4)+, d5
    tst.b  d5
    bpl.s  PsgChannel_SetEventDuration
    subq.w  #0x1, a4
    bra.w  SoundChannel_CommitEvent
PsgChannel_SetEventDuration:
    jsr  SoundChannel_SetDuration(pc)
    bra.w  SoundChannel_CommitEvent

/* @input D5.b PSG note $80..$DF; nonrest masked index must be 0..69.
 * @input A4 Next event cursor, A5 record; valid enabled sweep parameters.
 * @trash D0 D5 A0
 * @preserve D1-D4 D6-D7 A1-A6
 * @effect Rest stores $FFFF/released, commits and keys off; nonrest fetches
 *         (note-$81+transpose)&$7F then commits before duration lookahead.
 * @note SP balanced; upper SR retained, CCR follows commit/key-off. No index
 *       bound protects the 70-word tone table. Commit can reset cursors twice.
 */
PsgChannel_DecodeNoteTone:
    subi.b  #SoundEvent_PsgNoteOrigin, d5
    bcs.s  PsgChannel_CommitRest
    add.b  sndTranspose(a5), d5
    andi.w  #SoundEvent_PitchIndexMask, d5
    lsl.w  #0x1, d5
    lea.l  .LGasPcTarget_066628(pc), a0
    move.w  (a0, d5.w), sndBasePitch(a5)
    bra.w  SoundChannel_CommitEvent
PsgChannel_CommitRest:
    bset  #sndFlagReleasedBit, sndFlags(a5)
    move.w  #0xFFFF, sndBasePitch(a5)
    jsr  SoundChannel_CommitEvent(pc)
    bra.w  PsgChannel_KeyOff

PsgChannel_LoadBaseToneOrRest:
    move.w  sndBasePitch(a5), d6
    bpl.s  PsgChannel_WriteToneIfAllowed
    bset  #sndFlagReleasedBit, sndFlags(a5)
    rts

PsgChannel_WriteEffectTone:
    tst.b  sndPitchEffectControl(a5)
    beq.s  PsgChannel_ToneWriteReturn

/* @input A5 PSG record; selector $80/$A0/$C0/$E0, pitch selector zero or 1..8.
 * @trash D0-D1 D6 A0
 * @preserve D2-D5 D7 A1-A6
 * @effect Released/suppressed skip; otherwise compute and emit two tone bytes.
 *         Noise selector $E0 routes pitch to tone channel $C0. $83 keys off
 *         then still emits the two tone bytes; the release test precedes compute.
 * @note SP balanced; upper SR retained; successful NZ follows data byte,
 *       VC=0, X follows the four-bit word shift of effective pitch.
 */
PsgChannel_WriteToneIfAllowed:
    btst  #sndFlagReleasedBit, sndFlags(a5)
    bne.s  PsgChannel_ToneWriteReturn
    btst  #sndFlagSuppressedBit, sndFlags(a5)
    bne.s  PsgChannel_ToneWriteReturn
    jsr  SoundChannel_ComputeEffectivePitch(pc)
    move.b  sndChannelControl(a5), d0
    cmpi.b  #SoundChannel_PsgNoise, d0
    bne.s  PsgChannel_WriteToneBytes
    move.b  #0xC0, d0
PsgChannel_WriteToneBytes:
    move.w  d6, d1
    andi.b  #0xF, d1
    or.b  d1, d0
    lsr.w  #0x4, d6
    andi.b  #0x3F, d6
    move.b  d0, VDP_PSG.l
    move.b  d6, VDP_PSG.l
PsgChannel_ToneWriteReturn:
    rts

/* @input A5 PSG record; envelope ID zero or 1..14 with a returning byte walk.
 * @trash D0 D6 A0
 * @preserve D1-D5 D7 A1-A6
 * @effect ID zero skips; otherwise use UpdateChannel, including cursor changes
 *         on released/suppressed channels before the hardware-output gate.
 * @note SP balanced; upper SR retained; zero ID retains GP/X and NZVC=$4.
 */
PsgEnvelope_UpdateIfSelected:
    tst.b  sndPsgEnvelopeId(a5)
    beq.opt  PsgEnvelope_Return

/*
 * The PSG volume envelope: one step per frame for one PSG channel.
 *
 * A channel record holds its base attenuation, selected envelope, and envelope
 * cursor in sndAttenuation, sndPsgEnvelopeId, and sndPsgEnvelopeCursor.
 * The envelope ID is a one-based index into the fourteen-entry pointer table at
 * $068C98; zero writes the base attenuation unchanged.
 *
 * An envelope is a byte stream: a value below $80 is added to the base
 * attenuation for this frame, and $80-$83 are commands.  Only $83 appears in the
 * fourteen installed envelopes; the other three are decoded here but unreached.
 *
 * New events tail-call this; sustain calls it only for a selected envelope.
 * Key-off emits a PSG volume latch, not an active-flag clear.
 */

/* @input A5 PSG record; envelope ID zero or 1..14 with a returning byte walk.
 * @trash D0 D6 A0
 * @preserve D1-D5 D7 A1-A6
 * @effect Fetch advances cursor once, then applies unsigned word delta and a
 *         low-byte >=16 clamp. Byte overflow can bypass the clamp. ID zero
 *         uses unclamped base attenuation. Output gates run after the fetch.
 *         $83/$81 rewind two (net cursor-1); $83 sets released, retaining active.
 * @note SP balanced; upper SR retained; CCR and D6 upper bits depend on path.
 *       $82 reads at stream+$83, not at the old cursor+1. No slice bound check.
 */
PsgEnvelope_UpdateChannel:
    move.b  sndAttenuation(a5), d6
    moveq  #0, d0
    move.b  sndPsgEnvelopeId(a5), d0
    beq.s  PsgChannel_WriteAttenuationD6 /* no envelope: use base attenuation */
    lea.l  PsgEnvelopePointers(pc), a0 /* fourteen envelope pointers */
    subq.w  #0x1, d0
    lsl.w  #0x2, d0
    movea.l  (a0, d0.w), a0
PsgEnvelope_ReadStep:
    moveq  #0, d0
    move.b  sndPsgEnvelopeCursor(a5), d0
    addq.b  #0x1, sndPsgEnvelopeCursor(a5)
    move.b  (a0, d0.w), d0
    bpl.s  PsgEnvelope_ApplyDelta
    cmpi.b  #PsgEnvelope_CommandEnd, d0
    beq.s  PsgEnvelope_End /* end of envelope */
    cmpi.b  #PsgEnvelope_CommandHold, d0
    beq.s  PsgEnvelope_Hold /* hold on this step */
    cmpi.b  #PsgEnvelope_CommandJump, d0
    beq.s  PsgEnvelope_Jump /* jump */
    cmpi.b  #PsgEnvelope_CommandRestart, d0
    beq.s  PsgEnvelope_Restart /* restart */
PsgEnvelope_ApplyDelta:
    add.w  d0, d6
    cmpi.b  #0x10, d6
    bcs.s  PsgChannel_WriteAttenuationD6
    moveq  #15, d6 /* attenuation saturates at silence */
PsgChannel_WriteAttenuationD6:
    btst  #sndFlagReleasedBit, sndFlags(a5)
    bne.s  PsgEnvelope_Return /* channel released */
    btst  #sndFlagSuppressedBit, sndFlags(a5)
    bne.s  PsgEnvelope_Return /* channel muted */
    btst  #sndFlagHoldBit, sndFlags(a5)
    bne.s  PsgEnvelope_HandleHeldNote
PsgEnvelope_WriteAttenuation:
    or.b  sndChannelControl(a5), d6
    addi.b  #0x10, d6 /* PSG latch: attenuation for this channel */
    move.b  d6, VDP_PSG.l

/*
 * The shared return, reached both by falling through and as the branch target
 * every "nothing to write" test above uses.
 */
PsgEnvelope_Return:
    rts

/*
 * Bit 4 marks a channel whose note is being held by the sequence rather than the
 * envelope.  Bytes $13 and $12 decide whether the hold still suppresses the
 * write; when it does not, fall back into the ordinary write above.
 */
PsgEnvelope_HandleHeldNote:
    tst.b  sndGateReload(a5)
    beq.s  PsgEnvelope_WriteAttenuation
    tst.b  sndGateCounter(a5)
    bne.s  PsgEnvelope_WriteAttenuation
    rts

/*
 * End/hold subtract two after the single fetch increment: the next service
 * reads the preceding value, not this command. Restart and jump refetch now.
 */
PsgEnvelope_End:
    subq.b  #0x2, sndPsgEnvelopeCursor(a5)
    bset  #sndFlagReleasedBit, sndFlags(a5) /* release the channel */
    bra.opt  PsgChannel_KeyOff
PsgEnvelope_Hold:
    subq.b  #0x2, sndPsgEnvelopeCursor(a5)
    rts
PsgEnvelope_Jump:
    move.b  PsgEnvelope_CommandOperandOffset(a0, d0.w), sndPsgEnvelopeCursor(a5) /* D0=$82 */
    bra.s  PsgEnvelope_ReadStep
PsgEnvelope_Restart:
    clr.b  sndPsgEnvelopeCursor(a5)
    bra.opt  PsgEnvelope_ReadStep

/*
 * @input A5 PSG record; sndChannelControl supplies the latch selector.
 * @trash D0
 * @preserve D1-D7 A0-A6
 * @effect Unless suppressed, write selector | $1F to PSG maximum attenuation.
 *         Channel RAM unchanged; no Z80 bus request.
 * @note SP balanced; upper SR/X retained. Blocked path retains GP and NVC,
 *       clears Z. Success retains D0 upper 24 bits; NZ follows written byte,
 *       VC=0. This routine emits one byte, including for selector $C0.
 */
PsgChannel_KeyOff:
    btst  #sndFlagSuppressedBit, sndFlags(a5)
    bne.s  PsgChannel_KeyOffReturn
PsgChannel_WriteKeyOff:
    move.b  sndChannelControl(a5), d0
    ori.b  #Psg_AttenSilenceMask, d0
    move.b  d0, VDP_PSG.l

/*
 * PSG shutdown and tone table.
 */

PsgChannel_KeyOffReturn:
    rts

/*
 * Latch maximum attenuation for each of the four PSG channels.
 */
PsgChannels_SilenceAll:
    lea.l  VDP_PSG.l, a0
    move.b  #0x9F, (a0)
    move.b  #0xBF, (a0)
    move.b  #0xDF, (a0)
    move.b  #0xFF, (a0)
    rts

.LGasPcTarget_066628:
/*
 * PSG divider counts, indexed directly by note number minus $81.
 * PsgChannel_DecodeNoteTone fetches one word and stores it as the channel's
 * 10-bit tone value.
 *
 * Consecutive entries fall by 1.0595, the equal-tempered semitone, so each
 * group of twelve below is one octave; the table spans just under six.  The
 * concert pitch these map to is not recorded anywhere in the ROM, so the rows
 * are labelled by semitone index rather than by note name.  The trailing
 * $0000 is index 69; untransposed note $81 selects index zero. The masked
 * decoder can form indices 70..127, which are outside this 70-word table.
 */
PsgToneTable_ByNote:
    .2byte  0x0356,0x0326,0x02F9,0x02CE,0x02A5,0x0280 /* semitone 0-5 */
    .2byte  0x025C,0x023A,0x021A,0x01FB,0x01DF,0x01C4 /* semitone 6-11 */
    .2byte  0x01AB,0x0193,0x017D,0x0167,0x0153,0x0140 /* semitone 12-17 */
    .2byte  0x012E,0x011D,0x010D,0x00FE,0x00EF,0x00E2 /* semitone 18-23 */
    .2byte  0x00D6,0x00C9,0x00BE,0x00B4,0x00A9,0x00A0 /* semitone 24-29 */
    .2byte  0x0097,0x008F,0x0087,0x007F,0x0078,0x0071 /* semitone 30-35 */
    .2byte  0x006B,0x0065,0x005F,0x005A,0x0055,0x0050 /* semitone 36-41 */
    .2byte  0x004B,0x0047,0x0043,0x0040,0x003C,0x0039 /* semitone 42-47 */
    .2byte  0x0036,0x0033,0x0030,0x002D,0x002B,0x0028 /* semitone 48-53 */
    .2byte  0x0026,0x0024,0x0022,0x0020,0x001F,0x001D /* semitone 54-59 */
    .2byte  0x001B,0x001A,0x0018,0x0017,0x0016,0x0015 /* semitone 60-65 */
    .2byte  0x0013,0x0012,0x0011,0x0000 /* semitone 66-69 */

    .if GH_PAL_TEMPO
/*
 * --pal-tempo: multiplier and tempo-reload bytes of songs $81-$9B as the European
 * cartridge (MK-01077, "E") stores them in its song headers, retuned for 50 Hz.
 * The rest of the two cartridges' sound data is the same, apart from one PSG
 * attenuation in song $94 (5 vs 4), which this leaves alone.
 */
SoundSong_PalTempoPairs:
    .byte  2,31, 2,28, 2,5, 1,2, 2,172, 2,5, 2,175, 2,175, 2,175
    .byte  2,31, 2,6, 2,17, 1,2, 1,2, 2,175, 1,2, 2,18, 1,3
    .byte  2,36, 2,5, 2,175, 1,2, 1,3, 1,2, 2,28, 2,175, 2,6
    .even
    .endif
