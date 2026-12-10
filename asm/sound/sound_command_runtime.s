/* MODULE OWNERSHIP */
/* @module sound_command_runtime $0685DC $069128 */
/* @region m68k_code sound_sequence_dispatch_command $0685DC $0685E6 */
/* @region m68k_code sound_commands_e0_fe $0685E6 $068662 */
/* @region m68k_code sound_command_ff $068662 $06866C */
/* @region m68k_code sound_command_ff_slots $06866C $068680 */
/* @region m68k_code sound_command_set_fm_pan_ams_fms $068680 $0686A0 */
/* @region m68k_code sound_command_set_pitch_bias $0686A0 $0686A6 */
/* @region m68k_code sound_cmd_set_f803_global $0686A6 $0686AE */
/* @region m68k_code sound_command_reset_channel_and_end $0686AE $0686B6 */
/* @region m68k_code sound_command_configure_channel_modulation $0686B6 $0686DE */
/* @region m68k_code sound_command_select_fm_attenuation $0686DE $0686EE */
/* @region m68k_code sound_command_add_fm_attenuation $0686EE $0686F8 */
/* @region m68k_code sound_command_enable_hold $0686F8 $0686FE */
/* @region m68k_code sound_command_set_gate_duration $0686FE $068708 */
/* @region m68k_code sound_command_configure_fm_amplitude_modulation $068708 $068758 */
/* @region structured_data fm_decay1_rate_register_order $068758 $06875C */
/* @region m68k_code sound_cmd_set_f801_f802_globals $06875C $06876A */
/* @region m68k_code sound_command_queue_global_request $06876A $068772 */
/* @region m68k_code sound_command_add_raw_channel_attenuation $068772 $06877A */
/* @region m68k_code sound_command_write_fm_channel_register $06877A $068782 */
/* @region m68k_code sound_command_write_fm_port0_register $068782 $06878A */
/* @region m68k_code sound_command_set_fm_instrument $06878A $0687B4 */
/* @region m68k_code fm_channel_load_instrument $0687B4 $06881C */
/* @region m68k_code fm_channel_load_instrument_return $06881C $06881E */
/* @region structured_data fm_carrier_mask_by_algorithm $06881E $068826 */
/* @region m68k_code fm_channel_apply_total_levels $068826 $06889E */
/* @region structured_data fm_operator_register_order $06889E $0688B6 */
/* @region m68k_code sound_command_start_pitch_sequence $0688B6 $0688DA */
/* @region m68k_code sound_command_set_pitch_effect_by_channel_type $0688DA $0688EC */
/* @region m68k_code sound_command_end_channel_and_restore_override $0688EC $0689C2 */
/* @region m68k_code sound_command_set_psg_noise_tone $0689C2 $0689DC */
/* @region m68k_code sound_command_set_pitch_effect $0689DC $0689E2 */
/* @region m68k_code sound_command_set_voice_or_envelope_id $0689E2 $0689E8 */
/* @region m68k_code sound_sequence_jump $0689E8 $0689F4 */
/* @region m68k_code sound_sequence_counted_loop $0689F4 $068A0E */
/* @region m68k_code sound_sequence_call $068A0E $068A20 */
/* @region m68k_code sound_sequence_return $068A20 $068A34 */
/* @region m68k_code sound_command_set_tempo_multiplier $068A34 $068A3A */
/* @region m68k_code sound_command_add_transpose $068A3A $068A42 */
/* @region m68k_code sound_command_enable_pitch_sequence $068A42 $068A4A */
/* @region m68k_code sound_command_disable_pitch_sequence $068A4A $068A52 */
/* @region m68k_code sound_command_configure_ym_timer_sequence $068A52 $068A88 */
/* @region structured_data sound_cmd_fe_word_table $068A88 $068A90 */
/* @region m68k_code sound_command_ff_write_register_pairs $068A90 $068AAC */
/* @region structured_data sound_ff_register_pair_list $068AAC $068AB4 */
/* @region m68k_code sound_command_ff_swap_channel_state $068AB4 $068B70 */
/* @region m68k_code sound_command_ff_broadcast_channel_byte $068B70 $068B88 */
/* @region m68k_code sound_command_ff_arm_request $068B88 $068BAA */
/* @region m68k_code sound_command_ff_signal_request $068BAA $068BB4 */
/* @region structured_data sound_driver_directory $068BB4 $068BD4 */
/* @region pointer_table pitch_modulation_pointers $068BD4 $068BF4 */
/* @region structured_data pitch_modulation_streams $068BF4 $068C98 */
/* @region pointer_table psg_envelope_pointers $068C98 $068CD0 */
/* @region structured_data psg_envelopes $068CD0 $068F42 */
/* @region pointer_table song_pointer_table $068F42 $068FAE */
/* @region structured_data sound_command_priorities $068FAE $069028 */
/* @region pointer_table sound_effect_pointer_table $069028 $069128 */
/* @external SoundMusicChannelRecordPointers $065EAC */
/* @external FmChannel_KeyOffIfAllowed $06630C */
/* @external PsgChannel_KeyOff $0665FA */
/* @external SoundZ80Bus_AcquireWhenDriverIdle $06639E */
/* @external Ym2612_ResetChannelParameters $0661A8 */
/* @external Ym2612_WriteChannelRegisterIfUnsuppressed $066324 */
/* @external Ym2612_WriteChannelRegister_NoBus $06634E */
/* @external Ym2612_WritePort0Register $06633C */
/* @external SoundDriver_UpdateChannels $065608 */
/* @external SoundPayload_MainBank $069128 */
/* END MODULE OWNERSHIP */
/*
 * Sound-sequence command runtime and its data directory. This block dispatches
 * sequence bytes $E0-$FF, applies FM instrument/operator parameters, implements
 * sequence jumps and loops, and ends with modulation, envelope, song, priority,
 * and sound-effect tables. Song/effect programs and voices are authored in
 * assets/source/audio/sound_bank.json; main_sound_bank_payload.asm supplies
 * the generated bytes at SoundPayload_MainBank.
 * A5 addresses the shared $30-byte channel record described by
 * sound_channel_fields.inc. Some slots are deliberate unions, so byte and
 * longword users carry different semantic aliases.
 */

    .section .rom.sound_command_runtime,"ax",@progbits

    .global SoundSequence_DispatchCommand
    .global FmChannel_LoadInstrument
    .global FmChannel_ApplyTotalLevels
    .global PitchModulationPointers
    .global PsgEnvelopePointers
    .global SongPointerTable
    .global SoundCommandPriorities
    .global SoundEffectPointerTable

    .extern SoundMusicChannelRecordPointers
    .extern FmChannel_KeyOffIfAllowed
    .extern PsgChannel_KeyOff
    .extern SoundZ80Bus_AcquireWhenDriverIdle
    .extern Ym2612_ResetChannelParameters
    .extern Ym2612_WriteChannelRegisterIfUnsuppressed
    .extern Ym2612_WriteChannelRegister_NoBus
    .extern Ym2612_WritePort0Register
    .extern SoundDriver_UpdateChannels
    .extern SoundPayload_MainBank

    .include "../gnu/sound/sound_channel_fields.inc"
    .include "../gnu/sound/sound_work_ram.inc"
    .include "../gnu/sound/sound_control.inc"
    .include "../gnu/sound/sound_formats.inc"
    .include "../gnu/sound/sound_modulation.inc"

    .equ YmB4_StereoMask, 0xC0
    .equ YmB0_AlgorithmMask, 0x7
    /* Sign-extension bias converting positive 24-bit $FFF800+ symbols to .w. */
    .equ SoundRamW, -0x1000000

/* @input D5.w Zero-extended sequence command $E0..$FF.
 * @input A4 Operand cursor, immediately after the command byte.
 * @input A5 Initialized DAC/FM/PSG record with valid stream/table pointers.
 * @trash D0-D6 A0-A5
 * @preserve D7 A6
 * @effect Dispatch one trusted command; may change channel/global RAM and YM/PSG.
 * @note Ordinary commands return with balanced SP and updated A4. E3/F2 discard
 *       two return addresses (SP += 8 before RTS): FM/PSG reader and updater,
 *       or DAC update and its outer caller.
 *       Upper SR retained; CCR is command-dependent. FF requires selector 0..4.
 *       DAC/FM/PSG readers clear D5 before fetching a byte and compare it with
 *       FirstCommand: they supply E0..FF, whose FF slot enters the nested reader.
 *       Static executable-table coverage is incomplete: no index-bound proof.
 */
SoundSequence_DispatchCommand:
    subi.w  #SoundSequence_FirstCommand, d5
    lsl.w  #0x2, d5
    jmp  SoundSeqSlot_E0(pc, d5.w)

/*
 * E0..FE are four-byte executed BRA.W slots. Index 31 (FF) enters the nested
 * dispatcher immediately after them. Neither dispatcher checks its index.
 */

sound_commands_e0_fe:
SoundSeqSlot_E0:
    bra.w  SoundCommand_SetFmPanAmsFms
SoundSeqSlot_E1:
    bra.w  SoundCommand_SetPitchBias
SoundSeqSlot_E2:
    bra.w  SoundCommand_SetGlobalFieldF803
SoundSeqSlot_E3:
    bra.w  SoundCommand_ResetChannelAndEnd
SoundSeqSlot_E4:
    bra.w  SoundCommand_ConfigureChannelModulation
SoundSeqSlot_E5:
    bra.w  SoundCommand_SelectFmAttenuationByChannelFlag
SoundSeqSlot_E6:
    bra.w  SoundCommand_AddFmAttenuation
SoundSeqSlot_E7:
    bra.w  SoundCommand_EnableHold
SoundSeqSlot_E8:
    bra.w  SoundCommand_SetGateDuration
SoundSeqSlot_E9:
    bra.w  SoundCommand_ConfigureFmAmplitudeModulation
SoundSeqSlot_EA:
    bra.w  SoundCommand_SetGlobalFieldsF801F802
SoundSeqSlot_EB:
    bra.w  SoundCommand_QueueGlobalRequest
SoundSeqSlot_EC:
    bra.w  SoundCommand_AddRawChannelAttenuation
SoundSeqSlot_ED:
    bra.w  SoundCommand_WriteFmChannelRegister
SoundSeqSlot_EE:
    bra.w  SoundCommand_WriteFmPort0Register
SoundSeqSlot_EF:
    bra.w  SoundCommand_SetFmInstrument
SoundSeqSlot_F0:
    bra.w  SoundCommand_StartPitchSequence
SoundSeqSlot_F1:
    bra.w  SoundCommand_SetPitchEffectByChannelFormat
SoundSeqSlot_F2:
    bra.w  SoundCommand_EndChannelAndRestoreOverride
SoundSeqSlot_F3:
    bra.w  SoundCommand_SetPsgNoiseTone
SoundSeqSlot_F4:
    bra.w  SoundCommand_SetPitchEffect
SoundSeqSlot_F5:
    bra.w  SoundCommand_SetVoiceOrEnvelopeId
SoundSeqSlot_F6:
    bra.w  SoundSequence_Jump
SoundSeqSlot_F7:
    bra.w  SoundSequence_CountedLoop
SoundSeqSlot_F8:
    bra.w  SoundSequence_Call
SoundSeqSlot_F9:
    bra.w  SoundSequence_Return
SoundSeqSlot_FA:
    bra.w  SoundCommand_SetTempoMultiplier
SoundSeqSlot_FB:
    bra.w  SoundCommand_AddTranspose
SoundSeqSlot_FC:
    bra.w  SoundCommand_EnablePitchSequence
SoundSeqSlot_FD:
    bra.w  SoundCommand_DisablePitchSequence
SoundSeqSlot_FE:
    bra.w  SoundCommand_ConfigureYmTimerSequence

/* FF consumes a selector byte 0..4 from A4, then executes a four-byte slot. */
sound_command_ff:
    .if (. - sound_commands_e0_fe) != SoundSequence_InlineCommandCount*SoundSequence_CommandSlotBytes
    .error "sequence commands require 31 four-byte BRA slots before FF"
    .endif
    moveq  #0, d0
    move.b  (a4)+, d0
    lsl.w  #0x2, d0
    jmp  SoundSeqExtSlot_00(pc, d0.w)

/*
 * Extended command order: register pairs, suspend/resume, tempo broadcast,
 * arm attenuation request, signal reverse attenuation.
 */
sound_command_ff_slots:
SoundSeqExtSlot_00:
    bra.w  SoundCommandFF_WriteRegisterPairs
SoundSeqExtSlot_01:
    bra.w  SoundCommandFF_SwapChannelState
SoundSeqExtSlot_02:
    bra.w  SoundCommandFF_BroadcastChannelByte
SoundSeqExtSlot_03:
    bra.w  SoundCommandFF_ArmRequest
SoundSeqExtSlot_04:
    bra.w  SoundCommandFF_SignalRequest

    .if (. - sound_command_ff_slots) != SoundSequence_ExtendedSelectorCount*SoundSequence_CommandSlotBytes
    .error "FF commands require five four-byte BRA slots"
    .endif

/*
 * Initial sequence-command handlers.
 */

/* @input A4 One B4 operand; A5 initialized FM/PSG record.
 * @trash D0-D2 A0 A4
 * @preserve D3-D7 A1-A3 A5-A6
 * @effect FM saves operand OR (old B4 AND $37), then writes unless suppressed.
 *         PSG consumes the operand only, retaining saved B4 and chip state.
 * @note SP balanced, A4 += 1; upper SR retained, CCR follows the selected path.
 */
SoundCommand_SetFmPanAmsFms:
    move.b  (a4)+, d1
    tst.b  sndChannelControl(a5)
    bmi.s  SoundCommand_SetPanReturn
    move.b  sndYmB4Value(a5), d0
    andi.b  #SoundFmB4_RetainedSequenceBits, d0
    or.b  d0, d1
    move.b  d1, sndYmB4Value(a5)
    move.b  #0xB4, d0
    bra.w  Ym2612_WriteChannelRegisterIfUnsuppressed
SoundCommand_SetPanReturn:
    rts

SoundCommand_SetPitchBias:
    move.b  (a4)+, sndPitchBias(a5)
    rts

SoundCommand_SetGlobalFieldF803:
    .if GH_OPTIMIZE
    move.b  (a4)+, (0xFFF803+SoundRamW).w
    .else
    move.b  (a4)+, 0xFFF803.l
    .endif
    rts

/*
 * Command $E3 resets the current YM channel and then follows the ordinary
 * channel-end path, including restoration of a channel hidden by an override.
 */
SoundCommand_ResetChannelAndEnd:
    jsr  Ym2612_ResetChannelParameters(pc)
    bra.w  SoundCommand_EndChannelAndRestoreOverride

/* @input A4 SoundPanCommand profile; native mode 1..3, sequence ID 1..3,
 *           or mode zero alone. Position/length follow the raw pan-reader domain.
 * @input A5 Initialized FM record with saved B4.
 * @trash D0-D2 A0 A4
 * @preserve D3-D7 A1-A3 A5-A6
 * @effect Five operands fill +$1F..+$24: step time initializes both reload and
 *         counter. Mode zero changes only mode and rewrites saved B4 unless
 *         suppressed; it leaves the other five state bytes intact.
 * @note A4 advances 5 or 1, not six operands. SP balanced; upper SR retained,
 *       CCR follows final timer copy or the guarded B4 writer. No index guard.
 */
SoundCommand_ConfigureChannelModulation:
    move.b  (a4)+, sndPanMode(a5)
    beq.s  SoundCommand_DisablePanAndRestoreB4
    move.b  (a4)+, sndPanSequenceId(a5)
    move.b  (a4)+, sndPanPosition(a5)
    move.b  (a4)+, sndPanLength(a5)
    move.b  (a4), sndPanStepFrames(a5)
    move.b  (a4)+, sndPanFrameCounter(a5)
    rts
SoundCommand_DisablePanAndRestoreB4:
    move.b  #0xB4, d0
    move.b  sndYmB4Value(a5), d1
    bra.w  Ym2612_WriteChannelRegisterIfUnsuppressed

/*
 * E5 consumes two operands: PSG adds the first delta and skips the second;
 * FM ignores the first and applies the second through E6's level writer.
 */

SoundCommand_SelectFmAttenuationByChannelFlag:
    move.b  (a4)+, d0
    tst.b  sndChannelControl(a5)
    bpl.s  SoundCommand_AddFmAttenuation
    add.b  d0, sndAttenuation(a5)
    addq.w  #0x1, a4
    rts

/*
 * FM attenuation and decay-rate helpers.
 */

/* @input A4 One byte delta; A5 valid FM record and context-selected voice table.
 * @trash D0-D5 A0-A2 A4
 * @preserve D6-D7 A3 A5-A6
 * @effect Wrap-add attenuation, then use ApplyTotalLevels' suppression, negative
 *         attenuation and per-carrier overflow gates. Stored volume still changes.
 * @note A4 += 1; SP balanced, upper SR retained; CCR is level-writer dependent.
 */
SoundCommand_AddFmAttenuation:
    move.b  (a4)+, d0
    add.b  d0, sndAttenuation(a5)
    bra.w  FmChannel_ApplyTotalLevels

SoundCommand_EnableHold:
    bset  #sndFlagHoldBit, sndFlags(a5)
    rts

/*
 * Command $E8 installs one operand as both the current and reload gate timer.
 */
SoundCommand_SetGateDuration:
    move.b  (a4), sndGateCounter(a5)
    move.b  (a4)+, sndGateReload(a5)
    rts

/*
 * E9 uses operand bit 7 to select operator AM writes, then writes LFO and B4.
 * MOVEA preserves incoming Z: Z=1 selects the global music table, otherwise
 * the record table. The ADD targets A0, not A1; it reads the table's first four
 * bytes without voice seeking. Normal dispatch supplies Z=0. No native bank
 * uses E9; retain this raw behavior rather than assuming intended D1R offsets.
 */
SoundCommand_ConfigureFmAmplitudeModulation:
    .if GH_OPTIMIZE
    movea.l  (SoundMusicInstrumentTable+SoundRamW).w, a1
    .else
    movea.l  SoundMusicInstrumentTable.l, a1
    .endif
    beq.s  SoundCommand_AmplitudeModulationTableReady
    movea.l  sndInstrumentTableBase(a5), a1
SoundCommand_AmplitudeModulationTableReady:
    move.b  (a4), d3
    adda.w  #0x9, a0
    lea.l  FmDecay1RateRegisterOrder(pc), a2
    moveq  #3, d6
SoundCommand_AmplitudeModulationOperatorLoop:
    move.b  (a1)+, d1
    move.b  (a2)+, d0
    btst  #0x7, d3
    beq.s  SoundCommand_AmplitudeModulationNextOperator
    bset  #0x7, d1
    jsr  Ym2612_WriteChannelRegisterIfUnsuppressed(pc)
SoundCommand_AmplitudeModulationNextOperator:
    lsl.w  #0x1, d3
    dbra  d6, SoundCommand_AmplitudeModulationOperatorLoop
    move.b  (a4)+, d1
    moveq  #34, d0
    jsr  Ym2612_WritePort0Register(pc)
    move.b  (a4)+, d1
    move.b  sndYmB4Value(a5), d0
    andi.b  #YmB4_StereoMask, d0
    or.b  d0, d1
    move.b  d1, sndYmB4Value(a5)
    move.b  #0xB4, d0
    bra.w  Ym2612_WriteChannelRegisterIfUnsuppressed

/*
 * YM2612 operator register order for the AM/D1R group. The sound command above
 * walks operators 1, 3, 2, 4 and optionally sets each register value's AM bit.
 */
FmDecay1RateRegisterOrder:
    .byte  0x60,0x68,0x64,0x6C

/*
 * FM register writes and instrument loading.
 */

#include "../gnu/hardware.inc"

SoundCommand_SetGlobalFieldsF801F802:
    .if GH_OPTIMIZE
    move.b  (a4), (SoundTempoReload+SoundRamW).w
    move.b  (a4)+, (SoundTempoCounter+SoundRamW).w
    .else
    move.b  (a4), SoundTempoReload.l
    move.b  (a4)+, SoundTempoCounter.l
    .endif
    rts

/* @input A4 One global request byte (not a per-channel command opcode).
 * @trash A4
 * @preserve D0-D7 A0-A3 A5-A6
 * @effect Overwrite request slot 0 only; later EB writes in this same channel
 *         pass replace it. The next unpaused service scans all four slots
 *         before pending dispatch; later equal-priority slots can beat slot 0.
 * @note A4 += 1; SP balanced, upper SR/X retained; NZ from operand, V=C=0.
 *       Does not dispatch immediately or change current request priority.
 */
SoundCommand_QueueGlobalRequest:
    .if GH_OPTIMIZE
    move.b  (a4)+, (SoundRequestQueue+SoundRamW).w
    .else
    move.b  (a4)+, SoundRequestQueue.l
    .endif
    rts

/*
 * Add attenuation without immediately rewriting the FM operator levels.
 */
SoundCommand_AddRawChannelAttenuation:
    move.b  (a4)+, d0
    add.b  d0, sndAttenuation(a5)
    rts

SoundCommand_WriteFmChannelRegister:
    move.b  (a4)+, d0
    move.b  (a4)+, d1
    bra.w  Ym2612_WriteChannelRegisterIfUnsuppressed

SoundCommand_WriteFmPort0Register:
    move.b  (a4)+, d0
    move.b  (a4)+, d1
    bra.w  Ym2612_WritePort0Register

/* @input A4 One in-range zero-based voice ID; A5 initialized FM record.
 * @trash D0-D5 A0-A2 A4
 * @preserve D6-D7 A3 A5-A6
 * @effect Always save ID; suppressed records skip voice/chip loading. Otherwise
 *         music context uses the global music table, negative context the record
 *         table, positive context the global effect table, then LoadInstrument.
 * @note This command clears D0 before its byte load, unlike restore callers.
 *       A4 += 1; SP balanced, upper SR retained; CCR follows suppression/voice.
 */
SoundCommand_SetFmInstrument:
    moveq  #0, d0
    move.b  (a4)+, d0
    move.b  d0, sndFmInstrumentId(a5)
    btst  #sndFlagSuppressedBit, sndFlags(a5)
    bne.opt  FmChannel_LoadInstrument_Return
    .if GH_OPTIMIZE
    movea.l  (SoundMusicInstrumentTable+SoundRamW).w, a1
    tst.b  (SoundEffectContext+SoundRamW).w
    .else
    movea.l  SoundMusicInstrumentTable.l, a1
    tst.b  SoundEffectContext.l
    .endif
    beq.s  FmChannel_LoadInstrument
    movea.l  sndInstrumentTableBase(a5), a1
    bmi.s  FmChannel_LoadInstrument
    .if GH_OPTIMIZE
    movea.l  (SoundEffectInstrumentTable+SoundRamW).w, a1
    .else
    movea.l  SoundEffectInstrumentTable.l, a1
    .endif

/* @input D0.w 0..$8000 selects that zero-based table index, within caller's table;
 *             $8001..$FFFF selects the base entry after the signed decrement test.
 * @input A1 Table of SoundFmVoice_Size-byte definitions.
 * @input A5 FM record, valid selector 0/1/2/4/5/6, attenuation and saved B4.
 * @trash D0-D5 A0-A2
 * @preserve D6-D7 A3-A6
 * @effect Load B0, 20 operator parameters, all four TLs and B4 (26 YM writes).
 *         Save algorithm/feedback at +$25; acquire/release the Z80 bus once.
 * @note No suppression or bounds check. Carrier TL addition wraps at a byte;
 *       unlike ApplyTotalLevels, overflow is still written. SP balanced,
 *       upper SR retained, NZVC=$4; X follows the last B4 selector addition.
 *       Byte-only caller loads retain D0's word high byte; do not normalize it.
 */
FmChannel_LoadInstrument:
    subq.w  #0x1, d0
    bmi.s  FmInstrument_WriteParameters
    move.w  #SoundFmVoice_Size, d1
FmInstrument_SeekLoop:
    adda.w  d1, a1
    dbra  d0, FmInstrument_SeekLoop
FmInstrument_WriteParameters:
    jsr  SoundZ80Bus_AcquireWhenDriverIdle(pc)
    move.b  (a1)+, d1
    move.b  d1, sndFmAlgorithmFeedback(a5)
    move.b  d1, d4
    move.b  #0xB0, d0
    jsr  Ym2612_WriteChannelRegister_NoBus(pc)
    lea.l  FmOperatorRegisterOrder(pc), a2
    moveq  #SoundFmVoice_ParameterCount-1, d3
FmInstrument_OperatorParameterLoop:
    move.b  (a2)+, d0
    move.b  (a1)+, d1
    jsr  Ym2612_WriteChannelRegister_NoBus(pc)
    dbra  d3, FmInstrument_OperatorParameterLoop
    moveq  #SoundFmVoice_OperatorCount-1, d5
    andi.w  #0x7, d4
    move.b  FmCarrierMaskByAlgorithm(pc, d4.w), d4
    move.b  sndAttenuation(a5), d3
FmInstrument_TotalLevelLoop:
    move.b  (a2)+, d0
    move.b  (a1)+, d1
    lsr.b  #0x1, d4
    bcc.s  FmInstrument_WriteTotalLevel
    add.b  d3, d1
FmInstrument_WriteTotalLevel:
    jsr  Ym2612_WriteChannelRegister_NoBus(pc)
    dbra  d5, FmInstrument_TotalLevelLoop
    move.b  #0xB4, d0
    move.b  sndYmB4Value(a5), d1
    jsr  Ym2612_WriteChannelRegister_NoBus(pc)
    move.w  #Z80_BusRequest_Release, Z80_BusRequest.l

FmChannel_LoadInstrument_Return:
    rts

/*
 * Bit N says that operator N's total level is affected by channel volume.
 * The mask follows the YM2612 carrier topology for algorithms 0 through 7.
 */
FmCarrierMaskByAlgorithm:
    .byte  0x08,0x08,0x08,0x08,0x0A,0x0E,0x0E,0x0F

/* @input A5 FM record with valid voice ID, selector and instrument-table view.
 * @trash D0-D5 A0-A2
 * @preserve D6-D7 A3-A6
 * @effect Suppressed records skip. Context zero selects music table, negative
 *         selects record table, positive selects effect table. Negative byte
 *         attenuation skips chip writes; otherwise rewrite carriers only.
 * @note Byte-add carry skips that operator (not saturation or wrap-and-write).
 *       No RAM stores. Bus is acquired/released on nonnegative attenuation,
 *       even if every carrier overflows. SP balanced; upper SR retained,
 *       CCR depends on skip/seek/last carrier addition and selector write.
 */
FmChannel_ApplyTotalLevels:
    btst  #sndFlagSuppressedBit, sndFlags(a5)
    bne.s  FmTotalLevels_Return
    moveq  #0, d0
    move.b  sndFmInstrumentId(a5), d0
    .if GH_OPTIMIZE
    movea.l  (SoundMusicInstrumentTable+SoundRamW).w, a1
    tst.b  (SoundEffectContext+SoundRamW).w
    .else
    movea.l  SoundMusicInstrumentTable.l, a1
    tst.b  SoundEffectContext.l
    .endif
    beq.s  FmTotalLevels_TableReady
    movea.l  sndInstrumentTableBase(a5), a1
    .if GH_OPTIMIZE == 0
    tst.b  SoundEffectContext.l
    .endif
    bmi.s  FmTotalLevels_TableReady
    .if GH_OPTIMIZE
    movea.l  (SoundEffectInstrumentTable+SoundRamW).w, a1
    .else
    movea.l  SoundEffectInstrumentTable.l, a1
    .endif
FmTotalLevels_TableReady:
    subq.w  #0x1, d0
    bmi.s  FmTotalLevels_PrepareCarriers
    move.w  #SoundFmVoice_Size, d1
FmTotalLevels_SeekInstrumentLoop:
    adda.w  d1, a1
    dbra  d0, FmTotalLevels_SeekInstrumentLoop
FmTotalLevels_PrepareCarriers:
    adda.w  #SoundFmVoice_TotalLevelsOffset, a1
    lea.l  FmTotalLevelRegisterOrder(pc), a2
    move.b  sndFmAlgorithmFeedback(a5), d0
    andi.w  #YmB0_AlgorithmMask, d0
    move.b  FmCarrierMaskByAlgorithm(pc, d0.w), d4
    move.b  sndAttenuation(a5), d3
    bmi.s  FmTotalLevels_Return
    moveq  #SoundFmVoice_OperatorCount-1, d5
    jsr  SoundZ80Bus_AcquireWhenDriverIdle(pc)
FmTotalLevels_OperatorLoop:
    move.b  (a2)+, d0
    move.b  (a1)+, d1
    lsr.b  #0x1, d4
    bcc.s  FmTotalLevels_NextOperator
    add.b  d3, d1
    bcs.s  FmTotalLevels_NextOperator
    jsr  Ym2612_WriteChannelRegister_NoBus(pc)
FmTotalLevels_NextOperator:
    dbra  d5, FmTotalLevels_OperatorLoop
    move.w  #Z80_BusRequest_Release, Z80_BusRequest.l
FmTotalLevels_Return:
    rts

/*
 * Register numbers for operators 1, 3, 2, 4 in the order stored by each
 * 25-byte instrument definition: DT/MUL, KS/AR, AM/D1R, D2R, D1L/RR, TL.
 */
FmOperatorRegisterOrder:
    .byte  0x30,0x38,0x34,0x3C
    .byte  0x50,0x58,0x54,0x5C
    .byte  0x60,0x68,0x64,0x6C
    .byte  0x70,0x78,0x74,0x7C
    .byte  0x80,0x88,0x84,0x8C
FmTotalLevelRegisterOrder:
    .byte  0x40,0x48,0x44,0x4C

/*
 * Sequence parameter, jump, and counted-loop handlers.
 */

/* @input A4 Four pitch-sweep bytes: delay, step timer, signed delta, step count.
 * @input A5 Channel record.
 * @trash D0 A4
 * @preserve D1-D7 A0-A3 A5-A6
 * @effect Enable sweep, retain parameter cursor, copy bytes; step count is halved.
 * @note A4 += 4; SP balanced, upper SR retained, NZVC=$4; X = count bit 0.
 */
SoundCommand_StartPitchSequence:
    bset  #SoundPitchEffect_SweepEnabledBit, sndPitchEffectControl(a5)
    move.l  a4, sndPitchSweepSequence(a5)
    move.b  (a4)+, sndPitchSweepDelay(a5)
    move.b  (a4)+, sndPitchSweepStepTimer(a5)
    move.b  (a4)+, sndPitchSweepDelta(a5)
    move.b  (a4)+, d0
    lsr.b  #0x1, d0
    move.b  d0, sndPitchSweepStepsRemaining(a5)
    clr.w  sndPitchSweepOffset(a5)
    rts

/*
 * Command $F1 uses the common pitch-effect setter for FM channels. PSG channels store
 * the first operand directly and consume a second operand.
 */
SoundCommand_SetPitchEffectByChannelFormat:
    move.b  (a4)+, d0
    tst.b  sndChannelControl(a5)
    bpl.w  SoundCommand_SetPitchEffect
    move.b  d0, sndPitchEffectControl(a5)
    move.b  (a4)+, d0
    rts

/*
 * @input A5 Initialized channel record; effect selectors must map to a primary
 *            record or an initialized special override in the driver directory.
 * @trash D0-D5 A0-A3 A5
 * @preserve D6-D7 A4 A6
 * @effect Clear active/hold, key off, restore any overridden music/special record.
 *         A3 is saved before the special-FM branch; this differs from StopAll.
 * @note Nonlocal exit: SP += 8 before RTS skips FM/PSG reader and updater returns;
 *       DAC has one event/update frame, so it also skips its outer caller.
 *       DAC-active path skips FM key-off/restore; upper SR retained, CCR varies.
 *       Valid FM restore paths return A5 to the input record; the static bound
 *       conservatively includes its temporary reassignment.
 */
SoundCommand_EndChannelAndRestoreOverride:
    bclr  #sndFlagActiveBit, sndFlags(a5)
    bclr  #sndFlagHoldBit, sndFlags(a5)
    tst.b  sndChannelControl(a5)
    bmi.s  SoundCommand_EndPsgChannel
    .if GH_OPTIMIZE
    tst.b  (SoundDpcmUpdateActive+SoundRamW).w
    .else
    tst.b  SoundDpcmUpdateActive.l
    .endif
    bmi.w  SoundCommand_EndChannelReturn
    jsr  FmChannel_KeyOffIfAllowed(pc)
    bra.s  SoundCommand_RestoreOverriddenChannel
SoundCommand_EndPsgChannel:
    jsr  PsgChannel_KeyOff(pc)
SoundCommand_RestoreOverriddenChannel:
    .if GH_OPTIMIZE
    tst.b  (SoundEffectContext+SoundRamW).w
    .else
    tst.b  SoundEffectContext.l
    .endif
    bpl.w  SoundCommand_EndChannelReturn
    .if GH_OPTIMIZE
    clr.b  (SoundPriority+SoundRamW).w
    .else
    clr.b  SoundPriority.l
    .endif
    moveq  #0, d0
    move.b  sndChannelControl(a5), d0
    bmi.s  SoundCommand_MapOverriddenPsgChannel
    lea.l  SoundMusicChannelRecordPointers(pc), a0
    movea.l  a5, a3
    cmpi.b  #SoundChannel_Fm4, d0
    bne.s  SoundCommand_MapOverriddenFmChannel
    .if GH_OPTIMIZE
    tst.b  (SoundSpecialFmChannel+SoundRamW).w
    .else
    tst.b  SoundSpecialFmChannel.l
    .endif
    bpl.s  SoundCommand_MapOverriddenFmChannel
    .if GH_OPTIMIZE
    lea.l  (SoundSpecialFmChannel+SoundRamW).w, a5
    movea.l  (SoundEffectInstrumentTable+SoundRamW).w, a1
    .else
    lea.l  SoundSpecialFmChannel.l, a5
    movea.l  SoundEffectInstrumentTable.l, a1
    .endif
    bra.s  SoundCommand_RestoreFmChannel
SoundCommand_MapOverriddenFmChannel:
    subq.b  #0x2, d0
    lsl.b  #0x2, d0
    movea.l  (a0, d0.w), a5
    tst.b  sndFlags(a5)
    bpl.s  SoundCommand_FinishFmRestore
    .if GH_OPTIMIZE
    movea.l  (SoundMusicInstrumentTable+SoundRamW).w, a1
    .else
    movea.l  SoundMusicInstrumentTable.l, a1
    .endif
SoundCommand_RestoreFmChannel:
    bclr  #sndFlagSuppressedBit, sndFlags(a5)
    bset  #sndFlagReleasedBit, sndFlags(a5)
    move.b  sndFmInstrumentId(a5), d0
    jsr  FmChannel_LoadInstrument(pc)
SoundCommand_FinishFmRestore:
    movea.l  a3, a5
    cmpi.b  #SoundChannel_Fm3, sndChannelControl(a5)
    bne.s  SoundCommand_EndChannelReturn
    .if GH_OPTIMIZE
    tst.b  (SoundYmTimerSequenceActive+SoundRamW).w
    .else
    tst.b  SoundYmTimerSequenceActive.l
    .endif
    bne.s  SoundCommand_EndChannelReturn
    moveq  #0, d1
    moveq  #39, d0
    jsr  Ym2612_WritePort0Register(pc)
    bra.s  SoundCommand_EndChannelReturn
SoundCommand_MapOverriddenPsgChannel:
    .if GH_OPTIMIZE
    lea.l  (SoundSpecialPsgChannel+SoundRamW).w, a0
    .else
    lea.l  SoundSpecialPsgChannel.l, a0
    .endif
    tst.b  sndFlags(a0)
    bpl.s  SoundCommand_SelectPsgRestoreTable
    cmpi.b  #0xE0, d0
    beq.s  SoundCommand_RestorePsgChannel
    cmpi.b  #0xC0, d0
    beq.s  SoundCommand_RestorePsgChannel
SoundCommand_SelectPsgRestoreTable:
    lea.l  SoundMusicChannelRecordPointers(pc), a0
    lsr.b  #0x3, d0
    movea.l  (a0, d0.w), a0
SoundCommand_RestorePsgChannel:
    bclr  #sndFlagSuppressedBit, sndFlags(a0)
    bset  #sndFlagReleasedBit, sndFlags(a0)
    cmpi.b  #SoundChannel_PsgNoise, sndChannelControl(a0)
    bne.s  SoundCommand_EndChannelReturn
    move.b  sndPsgNoiseCommand(a0), VDP_PSG.l
SoundCommand_EndChannelReturn:
    addq.w  #0x8, a7
    rts

/* @input A4 One PSG noise operand; A5 initialized PSG record.
 * @trash A4
 * @preserve D0-D7 A0-A3 A5-A6
 * @effect Select noise ($E0), save operand at +$25; emit it unless suppressed.
 *         This persists after suppression; a later override restore replays it.
 * @note A4 += 1; SP balanced, upper SR/X retained. Suppressed: N from operand,
 *       Z=0,V=C=0. Otherwise NZ follows emitted operand, V=C=0.
 */
SoundCommand_SetPsgNoiseTone:
    move.b  #SoundChannel_PsgNoise, sndChannelControl(a5)
    move.b  (a4)+, sndPsgNoiseCommand(a5)
    btst  #sndFlagSuppressedBit, sndFlags(a5)
    bne.s  SoundCommand_SetNoiseReturn
    move.b  -0x1(a4), VDP_PSG.l /* emit the just-consumed noise operand */
SoundCommand_SetNoiseReturn:
    rts

SoundCommand_SetPitchEffect:
    move.b  (a4)+, sndPitchEffectControl(a5)
    rts

/*
 * Store a shared FM-instrument/PSG-envelope index without loading chip state.
 */
SoundCommand_SetVoiceOrEnvelopeId:
    move.b  (a4)+, sndVoiceOrEnvelopeId(a5)
    rts

/*
 * @input A4 Cursor to big-endian signed displacement word.
 * @input D0.w Entry bit 8 becomes X through the word shift; other low bits are scratch.
 * @trash D0 A4
 * @preserve D1-D7 A0-A3 A5-A6
 * @effect A4 = entry A4 + signed word + 1 (opcode + word + 2).
 * @note D0 low word receives displacement; upper word retained. SP balanced,
 *       upper SR retained, X = entry D0 bit 8; NZ follows displacement low byte,
 *       V/C clear. Address-register arithmetic does not change CCR.
 */
SoundSequence_Jump:
    move.b  (a4)+, d0
    lsl.w  #0x8, d0
    move.b  (a4)+, d0
    adda.w  d0, a4
    subq.w  #0x1, a4
    rts

/*
 * @input A4 Operands: loop slot, count, signed displacement word.
 * @input A5 Record; slot 0..7 must respect the shared call-cursor tail union.
 * @trash D0-D1 A4
 * @preserve D2-D7 A0-A3 A5-A6
 * @effect Initialize a zero slot, decrement it, then jump while nonzero. Count
 *         zero means 256 passes. Exit = opcode + 5; jump = opcode + word + 4.
 * @note SP balanced, upper SR retained. Jump X=0 and NZVC follows displacement
 *       low byte; exit XNZVC follows the zero decrement.
 */
SoundSequence_CountedLoop:
    moveq  #0, d0
    move.b  (a4)+, d0
    move.b  (a4)+, d1
    tst.b  sndLoopCounters(a5, d0.w)
    bne.s  SoundSequence_DecrementLoopCounter
    move.b  d1, sndLoopCounters(a5, d0.w)
SoundSequence_DecrementLoopCounter:
    subq.b  #0x1, sndLoopCounters(a5, d0.w)
    bne.s  SoundSequence_Jump
    addq.w  #0x2, a4
    rts

/*
 * Remaining sequence-command handlers.
 */

/*
 * @input A4 Signed displacement operand cursor, immediately after F8.
 * @input A5 Record; call pointer starts at sndCallStackInitial, decrements by 4.
 * @trash D0 A4
 * @preserve D1-D7 A0-A3 A5-A6
 * @effect Save operand cursor (not resume address), then take F6-style jump.
 * @note Two cursors fit the tail union; a third overwrites +$24..+$27. Native
 *       banks use at most two. SP balanced; X=0 after the displacement shift;
 *       NZVC follows displacement low byte. Loop/call slots are not independent.
 */
SoundSequence_Call:
    moveq  #0, d0
    move.b  sndCallStackPointer(a5), d0
    subq.b  #sndCallCursorBytes, d0
    move.l  a4, (a5, d0.w)
    move.b  d0, sndCallStackPointer(a5)
    bra.s  SoundSequence_Jump

/*
 * @input A5 Record with nonempty, uncorrupted call cursor at +sndCallStackPointer.
 * @trash D0 A4
 * @preserve D1-D7 A0-A3 A5-A6
 * @effect Pop saved operand cursor and add two: resume at call opcode + 3.
 * @note No underflow check. CPU SP balanced; upper SR retained. X follows
 *       pointer-byte addition; NZ follows the resulting pointer byte, V/C clear.
 */
SoundSequence_Return:
    moveq  #0, d0
    move.b  sndCallStackPointer(a5), d0
    movea.l  (a5, d0.w), a4
    addq.w  #0x2, a4
    addq.b  #sndCallCursorBytes, d0
    move.b  d0, sndCallStackPointer(a5)
    rts

SoundCommand_SetTempoMultiplier:
    move.b  (a4)+, sndTempoMultiplier(a5)
    rts

SoundCommand_AddTranspose:
    move.b  (a4)+, d0
    add.b  d0, sndTranspose(a5)
    rts

SoundCommand_EnablePitchSequence:
    bset  #SoundPitchEffect_SweepEnabledBit, sndPitchEffectControl(a5)
    rts

SoundCommand_DisablePitchSequence:
    bclr  #SoundPitchEffect_SweepEnabledBit, sndPitchEffectControl(a5)
    rts

/*
 * Command $FE consumes four independent byte selectors (0..3), installing
 * additive channel-3 frequency offsets in register-pair order. Music context
 * sets the shared mode flag; any other context selects the effect array without
 * setting it. The frequency writer adds each offset to D6.w modulo 65536.
 * Finish by writing YM mode register $27=$40. No selector bounds check.
 */
SoundCommand_ConfigureYmTimerSequence:
    .if GH_OPTIMIZE
    lea.l  (SoundYmTimerEffectState+SoundRamW).w, a0
    tst.b  (SoundEffectContext+SoundRamW).w
    .else
    lea.l  SoundYmTimerEffectState.l, a0
    tst.b  SoundEffectContext.l
    .endif
    bne.s  SoundCommand_YmTimerStateSelected
    .if GH_OPTIMIZE
    lea.l  (SoundYmTimerMusicState+SoundRamW).w, a0
    move.b  #0x80, (SoundYmTimerSequenceActive+SoundRamW).w
    .else
    lea.l  SoundYmTimerMusicState.l, a0
    move.b  #0x80, SoundYmTimerSequenceActive.l
    .endif
SoundCommand_YmTimerStateSelected:
    moveq  #Sound_Ch3FrequencyCount-1, d0
SoundCommand_YmTimerCopyLoop:
    moveq  #0, d1
    move.b  (a4)+, d1
    lsl.w  #0x1, d1
    move.w  .LGasPcTarget_068A88(pc, d1.w), (a0)+
    dbra  d0, SoundCommand_YmTimerCopyLoop
    move.b  #0x27, d0
    moveq  #64, d1
    bra.w  Ym2612_WritePort0Register

/*
 * Extended $FF command handlers.
 */

/*
 * FF selects one of five executed branch slots. A4 remains the operand cursor;
 * A5 is the current channel. FE and FF have no events in the installed native
 * song/effect programs; retain their trusted diagnostic domains, not a claimed
 * native playback route. The intervening word table belongs to FE, not FF.
 */

.LGasPcTarget_068A88:
/*
 * FE selects one word per operand, independently; repeated indices are valid.
 * These are raw frequency-word offsets, not timer periods or semitone values.
 * FmChannel_WriteSpecialModeFrequencies consumes the four installed words in
 * Ch3FrequencyRegisters order. Their intended musical tuning is unconfirmed.
 */
sound_command_fe_word_table:
    .2byte  0x0000,0x0180,0x01F4,0x0260

/*
 * Sub-command 0 consumes four operator values. Each table pair contains two
 * channel-relative YM register addresses: write the first with the next value,
 * then the second with $1F. The guarded writer selects the channel's port.
 */
SoundCommandFF_WriteRegisterPairs:
    lea.l  .LGasPcTarget_068AAC(pc), a1
    moveq  #3, d3
SoundCommandFF_RegisterPairLoop:
    move.b  (a1)+, d0
    move.b  (a4)+, d1
    jsr  Ym2612_WriteChannelRegisterIfUnsuppressed(pc)
    move.b  (a1)+, d0
    moveq  #31, d1
    jsr  Ym2612_WriteChannelRegisterIfUnsuppressed(pc)
    dbra  d3, SoundCommandFF_RegisterPairLoop
    rts

.LGasPcTarget_068AAC:
/*
 * Four register pairs consumed by the loop above.  $90/$98/$94/$9C and
 * $50/$58/$54/$5C are the two interleaved register groups; the pairing is the
 * observed access order, not a documented hardware grouping.
 */
sound_ff_register_pair_list:
    .byte  0x90,0x50,0x98,0x58,0x94,0x54,0x9C,0x5C

/*
 * Sub-command 1 consumes a transition direction, not an absolute enable flag.
 * Nonzero moves active records to swap-state, keys off FM/PSG and writes FM
 * B4=0; zero restores only swap-state records and replays saved B4 for DAC/FM.
 * Neither pass reloads voices or keys on. Both walk the ten primary records
 * (DAC, six FM, three PSG), preserve A5 via A3 and leave overlay banks alone.
 */
SoundCommandFF_SwapChannelState:
    moveq  #sndRecordSize, d3
    move.b  (a4)+, d0
    beq.s  SoundCommandFF_RestorePass
    movea.l  a5, a3
    .if GH_OPTIMIZE
    lea.l  (SoundPrimaryChannels+SoundRamW).w, a5
    .else
    lea.l  SoundPrimaryChannels.l, a5
    .endif
    btst  #sndFlagActiveBit, sndFlags(a5)
    beq.s  SoundCommandFF_BeginDeactivateFm
    bclr  #sndFlagActiveBit, sndFlags(a5)
    bset  #sndFlagSwapStateBit, sndFlags(a5)
SoundCommandFF_BeginDeactivateFm:
    moveq  #5, d4
SoundCommandFF_DeactivateFmLoop:
    adda.w  d3, a5
    btst  #sndFlagActiveBit, sndFlags(a5)
    beq.s  SoundCommandFF_BeginDeactivatePsg
    bclr  #sndFlagActiveBit, sndFlags(a5)
    bset  #sndFlagSwapStateBit, sndFlags(a5)
    move.b  #0xB4, d0
    moveq  #0, d1
    jsr  Ym2612_WriteChannelRegisterIfUnsuppressed(pc)
    jsr  FmChannel_KeyOffIfAllowed(pc)
SoundCommandFF_BeginDeactivatePsg:
    dbra  d4, SoundCommandFF_DeactivateFmLoop
    moveq  #2, d4
SoundCommandFF_DeactivatePsgLoop:
    adda.w  d3, a5
    btst  #sndFlagActiveBit, sndFlags(a5)
    beq.s  SoundCommandFF_DeactivateComplete
    bclr  #sndFlagActiveBit, sndFlags(a5)
    bset  #sndFlagSwapStateBit, sndFlags(a5)
    jsr  PsgChannel_KeyOff(pc)
SoundCommandFF_DeactivateComplete:
    dbra  d4, SoundCommandFF_DeactivatePsgLoop
    movea.l  a3, a5
    rts
/*
 * The reverse pass.  Restores bit 7 from bit 0 and replays register $B4 with the
 * per-record sndYmB4Value instead of the fixed zero used above.
 */
SoundCommandFF_RestorePass:
    movea.l  a5, a3
    .if GH_OPTIMIZE
    lea.l  (SoundPrimaryChannels+SoundRamW).w, a5
    .else
    lea.l  SoundPrimaryChannels.l, a5
    .endif
    btst  #sndFlagSwapStateBit, sndFlags(a5)
    beq.s  SoundCommandFF_BeginRestoreFm
    bset  #sndFlagActiveBit, sndFlags(a5)
    bclr  #sndFlagSwapStateBit, sndFlags(a5)
    move.b  #0xB4, d0
    move.b  sndYmB4Value(a5), d1
    jsr  Ym2612_WriteChannelRegisterIfUnsuppressed(pc)
SoundCommandFF_BeginRestoreFm:
    moveq  #5, d4
SoundCommandFF_RestoreFmLoop:
    adda.w  d3, a5
    btst  #sndFlagSwapStateBit, sndFlags(a5)
    beq.s  SoundCommandFF_BeginRestorePsg
    bset  #sndFlagActiveBit, sndFlags(a5)
    bclr  #sndFlagSwapStateBit, sndFlags(a5)
    move.b  #0xB4, d0
    move.b  sndYmB4Value(a5), d1
    jsr  Ym2612_WriteChannelRegisterIfUnsuppressed(pc)
SoundCommandFF_BeginRestorePsg:
    dbra  d4, SoundCommandFF_RestoreFmLoop
    moveq  #2, d4
SoundCommandFF_RestorePsgLoop:
    adda.w  d3, a5
    btst  #sndFlagSwapStateBit, sndFlags(a5)
    beq.s  SoundCommandFF_RestoreComplete
    bset  #sndFlagActiveBit, sndFlags(a5)
    bclr  #sndFlagSwapStateBit, sndFlags(a5)
SoundCommandFF_RestoreComplete:
    dbra  d4, SoundCommandFF_RestorePsgLoop
    movea.l  a3, a5
    rts

/*
 * Sub-command 2 broadcasts one tempo multiplier to all ten primary records,
 * including inactive ones. Effect/special banks keep their own multipliers.
 */
SoundCommandFF_BroadcastChannelByte:
    .if GH_OPTIMIZE
    lea.l  (SoundPrimaryChannels+SoundRamW).w, a0
    .else
    lea.l  SoundPrimaryChannels.l, a0
    .endif
    move.b  (a4)+, d0
    moveq  #sndRecordSize, d1
    moveq  #Sound_PrimaryChannelCount-1, d2
SoundCommandFF_BroadcastLoop:
    move.b  d0, sndTempoMultiplier(a0)
    adda.w  d1, a0
    dbra  d2, SoundCommandFF_BroadcastLoop
    rts

/*
 * Sub-command 3 arms the deferred attenuation transition and consumes signed
 * FM/PSG deltas. Latched state 2 returns without consuming either operand;
 * that raw stream-cursor behavior is retained. The scheduler applies state 1.
 */
SoundCommandFF_ArmRequest:
    .if GH_OPTIMIZE
    cmpi.b  #Sound_AttenuationLatched, (SoundAttenuationTransition+SoundRamW).w
    .else
    cmpi.b  #Sound_AttenuationLatched, SoundAttenuationTransition.l
    .endif
    beq.opt  SoundCommandFF_ArmRequestReturn
    .if GH_OPTIMIZE
    move.b  #Sound_AttenuationApply, (SoundAttenuationTransition+SoundRamW).w
    move.b  (a4)+, (SoundAttenuationFmStep+SoundRamW).w
    move.b  (a4)+, (SoundAttenuationPsgStep+SoundRamW).w
    .else
    move.b  #Sound_AttenuationApply, SoundAttenuationTransition.l
    move.b  (a4)+, SoundAttenuationFmStep.l
    move.b  (a4)+, SoundAttenuationPsgStep.l
    .endif
SoundCommandFF_ArmRequestReturn:
    rts

/*
 * Sub-command 4 takes no operands and requests the reverse attenuation pass.
 * The scheduler subtracts the saved deltas, then returns to idle; the saved
 * step bytes themselves are unchanged.
 */
SoundCommandFF_SignalRequest:
    .if GH_OPTIMIZE
    move.b  #Sound_AttenuationReverse, (SoundAttenuationTransition+SoundRamW).w
    .else
    move.b  #Sound_AttenuationReverse, SoundAttenuationTransition.l
    .endif
    rts

/*
 * Assembly-native lookup and bank-index data owned by this runtime. Song and
 * effect pointers select blocks in the generated editable-bank payload;
 * modulation/envelope pointers select the local byte-stream grammar.
 *
 * The leading eight-longword directory has no identified direct reader.
 * Its targets have independent consumers. The $000000A0 field keeps a bounded
 * structural identity; do not treat this directory as an active dispatcher.
 */

/*
 * The generated payload is one contiguous include, so its block bases are
 * named here by the command bytes that select them in the sound dispatcher.
 */
    .equ SoundPayload_SongCommand81, SoundPayload_MainBank+0x000000
    .equ SoundPayload_SongCommand82, SoundPayload_MainBank+0x000BCA
    .equ SoundPayload_SongCommand83, SoundPayload_MainBank+0x000D32
    .equ SoundPayload_SongCommand84, SoundPayload_MainBank+0x001448
    .equ SoundPayload_SongCommand85, SoundPayload_MainBank+0x001EC8
    .equ SoundPayload_SongCommand86, SoundPayload_MainBank+0x002AC8
    .equ SoundPayload_SongCommand87, SoundPayload_MainBank+0x002D6C
    .equ SoundPayload_SongCommand88, SoundPayload_MainBank+0x003BE0
    .equ SoundPayload_SongCommand89, SoundPayload_MainBank+0x0046AE
    .equ SoundPayload_SongCommand8A, SoundPayload_MainBank+0x004F96
    .equ SoundPayload_SongCommand8B, SoundPayload_MainBank+0x005BAA
    .equ SoundPayload_SongCommand8C, SoundPayload_MainBank+0x006764
    .equ SoundPayload_SongCommand8D, SoundPayload_MainBank+0x006F84
    .equ SoundPayload_SongCommand8E, SoundPayload_MainBank+0x007C04
    .equ SoundPayload_SongCommand8F, SoundPayload_MainBank+0x007ED4
    .equ SoundPayload_SongCommand90, SoundPayload_MainBank+0x008592
    .equ SoundPayload_SongCommand91, SoundPayload_MainBank+0x008EF2
    .equ SoundPayload_SongCommand92, SoundPayload_MainBank+0x009962
    .equ SoundPayload_SongCommand93, SoundPayload_MainBank+0x009CF6
    .equ SoundPayload_SongCommand94, SoundPayload_MainBank+0x00A64C
    .equ SoundPayload_SongCommand95, SoundPayload_MainBank+0x00AE40
    .equ SoundPayload_SongCommand96, SoundPayload_MainBank+0x00B38A
    .equ SoundPayload_SongCommand97, SoundPayload_MainBank+0x00BECC
    .equ SoundPayload_SongCommand98, SoundPayload_MainBank+0x00C206
    .equ SoundPayload_SongCommand99, SoundPayload_MainBank+0x00D132
    .equ SoundPayload_SongCommand9A, SoundPayload_MainBank+0x00D700
    .equ SoundPayload_SongCommand9B, SoundPayload_MainBank+0x00E3DC

    .equ SoundPayload_EffectCommandA0, SoundPayload_MainBank+0x00E462
    .equ SoundPayload_EffectCommandA1, SoundPayload_MainBank+0x00E4C6
    .equ SoundPayload_EffectCommandA2, SoundPayload_MainBank+0x00E4D4
    .equ SoundPayload_EffectCommandA3, SoundPayload_MainBank+0x00E508
    .equ SoundPayload_EffectCommandA4, SoundPayload_MainBank+0x00E52A
    .equ SoundPayload_EffectCommandA5, SoundPayload_MainBank+0x00E560
    .equ SoundPayload_EffectCommandA6, SoundPayload_MainBank+0x00E582
    .equ SoundPayload_EffectCommandA7, SoundPayload_MainBank+0x00E610
    .equ SoundPayload_EffectCommandA8, SoundPayload_MainBank+0x00E698
    .equ SoundPayload_EffectCommandA9, SoundPayload_MainBank+0x00E6CE
    .equ SoundPayload_EffectCommandAA, SoundPayload_MainBank+0x00E730
    .equ SoundPayload_EffectCommandAB, SoundPayload_MainBank+0x00E762
    .equ SoundPayload_EffectCommandAC, SoundPayload_MainBank+0x00E796
    .equ SoundPayload_EffectCommandAD, SoundPayload_MainBank+0x00E7FE
    .equ SoundPayload_EffectCommandAE, SoundPayload_MainBank+0x00E82A
    .equ SoundPayload_EffectCommandAF, SoundPayload_MainBank+0x00E85C
    .equ SoundPayload_EffectCommandB0, SoundPayload_MainBank+0x00E88A
    .equ SoundPayload_EffectCommandB1, SoundPayload_MainBank+0x00E8C2
    .equ SoundPayload_EffectCommandB2, SoundPayload_MainBank+0x00E8F4
    .equ SoundPayload_EffectCommandB3, SoundPayload_MainBank+0x00E9AE
    .equ SoundPayload_EffectCommandB4, SoundPayload_MainBank+0x00E9E2
    .equ SoundPayload_EffectCommandB5, SoundPayload_MainBank+0x00EA16
    .equ SoundPayload_EffectCommandB6, SoundPayload_MainBank+0x00EA48
    .equ SoundPayload_EffectCommandB7, SoundPayload_MainBank+0x00EA8C
    .equ SoundPayload_EffectCommandB8, SoundPayload_MainBank+0x00EABA
    .equ SoundPayload_EffectCommandB9, SoundPayload_MainBank+0x00EB08
    .equ SoundPayload_EffectCommandBA, SoundPayload_MainBank+0x00EB56
    .equ SoundPayload_EffectCommandBB, SoundPayload_MainBank+0x00EBE6
    .equ SoundPayload_EffectCommandBC, SoundPayload_MainBank+0x00EC5A
    .equ SoundPayload_EffectCommandBD, SoundPayload_MainBank+0x00ECCC
    .equ SoundPayload_EffectCommandBE, SoundPayload_MainBank+0x00ED58
    .equ SoundPayload_EffectCommandBF, SoundPayload_MainBank+0x00EDE0
    .equ SoundPayload_EffectCommandC0, SoundPayload_MainBank+0x00EE36
    .equ SoundPayload_EffectCommandC1, SoundPayload_MainBank+0x00EE64
    .equ SoundPayload_EffectCommandC2, SoundPayload_MainBank+0x00EE9C
    .equ SoundPayload_EffectCommandC3, SoundPayload_MainBank+0x00EED4
    .equ SoundPayload_EffectCommandC4, SoundPayload_MainBank+0x00EF24
    .equ SoundPayload_EffectCommandC5, SoundPayload_MainBank+0x00EF86
    .equ SoundPayload_EffectCommandC6, SoundPayload_MainBank+0x00F00E
    .equ SoundPayload_EffectCommandC7, SoundPayload_MainBank+0x00F056
    .equ SoundPayload_EffectCommandC8, SoundPayload_MainBank+0x00F0A4
    .equ SoundPayload_EffectCommandC9, SoundPayload_MainBank+0x00F11A
    .equ SoundPayload_EffectCommandCA, SoundPayload_MainBank+0x00F14C
    .equ SoundPayload_EffectCommandCB, SoundPayload_MainBank+0x00F19C
    .equ SoundPayload_EffectCommandCC, SoundPayload_MainBank+0x00F1E4
    .equ SoundPayload_EffectCommandCD, SoundPayload_MainBank+0x00F226
    .equ SoundPayload_EffectCommandCE, SoundPayload_MainBank+0x00F26E
    .equ SoundPayload_EffectCommandCF, SoundPayload_MainBank+0x00F2D6
    .equ SoundPayload_EffectCommandD0, SoundPayload_MainBank+0x00F324
    .equ SoundPayload_EffectCommandD1, SoundPayload_MainBank+0x00F35E
    .equ SoundPayload_EffectCommandD2, SoundPayload_MainBank+0x00F3FC
    .equ SoundPayload_EffectCommandD3, SoundPayload_MainBank+0x00F468
    .equ SoundPayload_EffectCommandD4, SoundPayload_MainBank+0x00F49A
    .equ SoundPayload_EffectCommandD5, SoundPayload_MainBank+0x00F4E8
    .equ SoundPayload_EffectCommandD6, SoundPayload_MainBank+0x00F520
    .equ SoundPayload_EffectCommandD7, SoundPayload_MainBank+0x00F556
    .equ SoundPayload_EffectCommandD8, SoundPayload_MainBank+0x00F588
    .equ SoundPayload_EffectCommandD9, SoundPayload_MainBank+0x00F5B8
    .equ SoundPayload_EffectCommandDA, SoundPayload_MainBank+0x00F60E
    .equ SoundPayload_EffectCommandDB, SoundPayload_MainBank+0x00F686
    .equ SoundPayload_EffectCommandDC, SoundPayload_MainBank+0x00F6CC
    .equ SoundPayload_EffectCommandDD, SoundPayload_MainBank+0x00F732
    .equ SoundPayload_EffectCommandDE, SoundPayload_MainBank+0x00F79A
    .equ SoundPayload_EffectCommandDF, SoundPayload_MainBank+0x00F7D2

SoundDriverDirectory:
    .4byte  SoundCommandPriorities /* +$00 command priority table */
    .4byte  SoundPayload_MainBank /* +$04 first song block */
    .4byte  SongPointerTable /* +$08 song pointer table */
    .4byte  SoundEffectPointerTable /* +$0C sound-effect pointer table */
    .4byte  PitchModulationPointers /* +$10 pitch modulation pointer table */
    .4byte  PsgEnvelopePointers /* +$14 PSG envelope pointer table */
    .4byte  0x000000A0 /* +$18 driver constant / RAM offset */
    .4byte  SoundDriver_UpdateChannels /* +$1C sound driver entry point */

PitchModulationPointers:
    .4byte  PitchModulation_Sel01
    .4byte  PitchModulation_Sel02
    .4byte  PitchModulation_Sel03
    .4byte  PitchModulation_Sel04
    .4byte  PitchModulation_Sel05
    .4byte  PitchModulation_Sel06
    .4byte  PitchModulation_Sel07
    .4byte  PitchModulation_Sel08

/*
 * Eight one-based selectors, not sixteen. The consumer fetches a signed
 * delta or the shared $80-$84 grammar; pointer order differs from storage order.
 * $83 releases the channel but returns normally to the frequency writer.
 */
PitchModulation_Sel01:
    .byte  0x00,0x01,0x02,0x03,0x04,0x05,0x06,0x07,0x08,0x09,0x0A,0x0B,0x0C,0x0D,0x0E,0x0F
    .byte  0x10,0x11,0x12,0x13,0x14,0x83
PitchModulation_Sel02:
    .byte  0x00,0x01,0x02,0x03,0x04,0x05,0x06,0x07,0x08,0x09,0x0A,0x0B,0x0C,0x0D,0x0E,0x0F
    .byte  0x10,0x11,0x12,0x13,0x14,0x80
PitchModulation_Sel03:
    .byte  0xD8,0xE2,0xEC,0xF6,0x00,0x0A,0x14,0x1E,0x28,0x83
PitchModulation_Sel04:
    .byte  0xD8,0xE2,0xEC,0xF6,0x00,0x0A,0x14,0x1E,0x28,0x80
PitchModulation_Sel06:
    .byte  0x04,0x04,0x04,0x04,0x03,0x03,0x03,0x03,0x02,0x02,0x02,0x02,0x01,0x01,0x01,0x01
PitchModulation_Sel05:
    .byte  0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x01,0x01,0x01,0x01,0x01,0x01
    .byte  0x01,0x01,0x01,0x01,0x01,0x01,0x01,0x01,0x02,0x02,0x02,0x02,0x02,0x02,0x02,0x02
    .byte  0x03,0x03,0x03,0x03,0x03,0x03,0x03,0x03,0x04,0x83
PitchModulation_Sel07:
    .byte  0x02,0x83
PitchModulation_Sel08:
    .byte  0x00,0x00,0x00,0x00,0x00,0x01,0x01,0x01,0x01,0x01,0x02,0x02,0x02,0x02,0x02,0x02
    .byte  0x03,0x03,0x03,0x03,0x03,0x04,0x04,0x04,0x04,0x04,0x05,0x05,0x05,0x05,0x05,0x06
    .byte  0x06,0x06,0x06,0x06,0x07,0x07,0x07,0x83

PsgEnvelopePointers:
    .4byte  PsgEnvelope_Sel01
    .4byte  PsgEnvelope_Sel02
    .4byte  PsgEnvelope_Sel03
    .4byte  PsgEnvelope_Sel04
    .4byte  PsgEnvelope_Sel05
    .4byte  PsgEnvelope_Sel06
    .4byte  PsgEnvelope_Sel07
    .4byte  PsgEnvelope_Sel08
    .4byte  PsgEnvelope_Sel09
    .4byte  PsgEnvelope_Sel10
    .4byte  PsgEnvelope_Sel11
    .4byte  PsgEnvelope_Sel12
    .4byte  PsgEnvelope_Sel13
    .4byte  PsgEnvelope_Sel14

/*
 * Fourteen one-based selectors. Values below $80 add attenuation; installed
 * walks end at $83. Pointer 6 continues into pointer 5's tail:
 * labels delimit physical ownership, not stream ends. End retains active and
 * rewinds the byte cursor to the preceding value.
 */
PsgEnvelope_Sel01:
    .byte  0x00,0x00,0x00,0x01,0x01,0x01,0x02,0x02,0x02,0x03,0x03,0x03,0x04,0x04,0x04,0x05
    .byte  0x05,0x05,0x06,0x06,0x06,0x07,0x83
PsgEnvelope_Sel02:
    .byte  0x00,0x02,0x04,0x06,0x08,0x10,0x83
PsgEnvelope_Sel03:
    .byte  0x00,0x00,0x01,0x01,0x03,0x03,0x04,0x05,0x83
PsgEnvelope_Sel04:
    .byte  0x00,0x00,0x02,0x03,0x04,0x04,0x05,0x05,0x05,0x06,0x83
PsgEnvelope_Sel06:
    .byte  0x04,0x03,0x02,0x01,0x00,0x01,0x02,0x03,0x04,0x05,0x06,0x07,0x08,0x09
PsgEnvelope_Sel05:
    .byte  0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x01,0x01,0x01,0x01,0x01,0x01
    .byte  0x01,0x01,0x01,0x01,0x01,0x01,0x01,0x01,0x02,0x02,0x02,0x02,0x02,0x02,0x02,0x02
    .byte  0x03,0x03,0x03,0x03,0x03,0x03,0x03,0x03,0x04,0x83
PsgEnvelope_Sel07:
    .byte  0x02,0x83
PsgEnvelope_Sel08:
    .byte  0x00,0x00,0x00,0x00,0x00,0x01,0x01,0x01,0x01,0x01,0x02,0x02,0x02,0x02,0x02,0x02
    .byte  0x03,0x03,0x03,0x03,0x03,0x04,0x04,0x04,0x04,0x04,0x05,0x05,0x05,0x05,0x05,0x06
    .byte  0x06,0x06,0x06,0x06,0x07,0x07,0x07,0x83
PsgEnvelope_Sel09:
    .byte  0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x01,0x01,0x01,0x01,0x01,0x01
    .byte  0x01,0x01,0x01,0x01,0x01,0x01,0x01,0x01,0x01,0x01,0x01,0x01,0x01,0x01,0x01,0x01
    .byte  0x01,0x01,0x01,0x01,0x01,0x01,0x01,0x01,0x02,0x02,0x02,0x02,0x02,0x02,0x02,0x02
    .byte  0x02,0x02,0x03,0x03,0x03,0x03,0x03,0x03,0x03,0x03,0x03,0x03,0x05,0x06,0x07,0x83
PsgEnvelope_Sel10:
    .byte  0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x01,0x01,0x01,0x01,0x01,0x01
    .byte  0x01,0x01,0x01,0x01,0x01,0x01,0x01,0x01,0x01,0x01,0x01,0x01,0x01,0x01,0x01,0x01
    .byte  0x01,0x01,0x01,0x01,0x01,0x01,0x01,0x01,0x01,0x01,0x01,0x01,0x01,0x01,0x01,0x01
    .byte  0x01,0x01,0x02,0x02,0x02,0x02,0x02,0x02,0x02,0x02,0x02,0x02,0x03,0x03,0x03,0x03
    .byte  0x03,0x03,0x03,0x03,0x03,0x03,0x05,0x06,0x07,0x83
PsgEnvelope_Sel11:
    .byte  0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x01,0x01,0x01,0x01,0x01,0x01
    .byte  0x01,0x01,0x01,0x01,0x01,0x01,0x01,0x01,0x01,0x01,0x01,0x01,0x01,0x01,0x01,0x01
    .byte  0x01,0x01,0x01,0x01,0x01,0x01,0x01,0x01,0x01,0x01,0x01,0x01,0x01,0x01,0x01,0x01
    .byte  0x01,0x01,0x02,0x02,0x02,0x02,0x02,0x02,0x02,0x02,0x02,0x02,0x02,0x02,0x02,0x02
    .byte  0x02,0x02,0x02,0x02,0x02,0x02,0x03,0x03,0x03,0x03,0x03,0x03,0x03,0x03,0x03,0x03
    .byte  0x05,0x06,0x07,0x83
PsgEnvelope_Sel12:
    .byte  0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
    .byte  0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
    .byte  0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
    .byte  0x00,0x00,0x01,0x01,0x01,0x01,0x01,0x01,0x01,0x01,0x01,0x01,0x02,0x02,0x02,0x02
    .byte  0x02,0x02,0x02,0x02,0x02,0x02,0x03,0x03,0x03,0x03,0x03,0x03,0x03,0x03,0x03,0x03
    .byte  0x04,0x04,0x04,0x05,0x06,0x07,0x83
PsgEnvelope_Sel13:
    .byte  0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
    .byte  0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
    .byte  0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
    .byte  0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
    .byte  0x00,0x00,0x00,0x00,0x00,0x00,0x01,0x01,0x01,0x01,0x01,0x01,0x01,0x01,0x01,0x01
    .byte  0x02,0x02,0x02,0x02,0x02,0x02,0x02,0x02,0x02,0x02,0x03,0x03,0x03,0x03,0x03,0x03
    .byte  0x03,0x03,0x03,0x03,0x04,0x04,0x04,0x05,0x06,0x07,0x83
PsgEnvelope_Sel14:
    .byte  0x0A,0x07,0x04,0x02,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
    .byte  0x00,0x00,0x00,0x00,0x01,0x01,0x01,0x01,0x02,0x02,0x02,0x02,0x03,0x03,0x03,0x03
    .byte  0x04,0x04,0x04,0x05,0x05,0x05,0x06,0x06,0x06,0x06,0x06,0x07,0x07,0x07,0x07,0x08
    .byte  0x08,0x08,0x08,0x08,0x09,0x09,0x09,0x09,0x09,0x09,0x09,0x09,0x83,0x00

SongPointerTable:
    .4byte  SoundPayload_SongCommand81 /* command $81 */
    .4byte  SoundPayload_SongCommand82 /* command $82 */
    .4byte  SoundPayload_SongCommand83 /* command $83 */
    .4byte  SoundPayload_SongCommand84 /* command $84 */
    .4byte  SoundPayload_SongCommand85 /* command $85 */
    .4byte  SoundPayload_SongCommand86 /* command $86 */
    .4byte  SoundPayload_SongCommand87 /* command $87 */
    .4byte  SoundPayload_SongCommand88 /* command $88 */
    .4byte  SoundPayload_SongCommand89 /* command $89 */
    .4byte  SoundPayload_SongCommand8A /* command $8A */
    .4byte  SoundPayload_SongCommand8B /* command $8B */
    .4byte  SoundPayload_SongCommand8C /* command $8C */
    .4byte  SoundPayload_SongCommand8D /* command $8D */
    .4byte  SoundPayload_SongCommand8E /* command $8E */
    .4byte  SoundPayload_SongCommand8F /* command $8F */
    .4byte  SoundPayload_SongCommand90 /* command $90 */
    .4byte  SoundPayload_SongCommand91 /* command $91 */
    .4byte  SoundPayload_SongCommand92 /* command $92 */
    .4byte  SoundPayload_SongCommand93 /* command $93 */
    .4byte  SoundPayload_SongCommand94 /* command $94 */
    .4byte  SoundPayload_SongCommand95 /* command $95 */
    .4byte  SoundPayload_SongCommand96 /* command $96 */
    .4byte  SoundPayload_SongCommand97 /* command $97 */
    .4byte  SoundPayload_SongCommand98 /* command $98 */
    .4byte  SoundPayload_SongCommand99 /* command $99 */
    .4byte  SoundPayload_SongCommand9A /* command $9A */
    .4byte  SoundPayload_SongCommand9B /* command $9B */

SoundCommandPriorities:
/*
 * Indexed by command-$81 in SoundCommand_SelectHighestPriorityRequest. The
 * final byte is command $FA.
 */
    .byte  0x80,0x80,0x80,0x80,0x80,0x80,0x80,0x80,0x80,0x80,0x80,0x80,0x80,0x80,0x80,0x80
    .byte  0x80,0x80,0x80,0x80,0x80,0x80,0x80,0x80,0x80,0x80,0x80,0x80,0x80,0x80,0x80,0x50
    .byte  0x50,0x50,0x7F,0x50,0x7F,0x60,0x70,0x50,0x50,0x50,0x50,0x50,0x50,0x50,0x40,0x50
    .byte  0x50,0x60,0x30,0x50,0x60,0x60,0x50,0x50,0x60,0x60,0x70,0x7F,0x50,0x60,0x50,0x50
    .byte  0x50,0x50,0x60,0x60,0x50,0x50,0x60,0x60,0x60,0x50,0x50,0x50,0x50,0x50,0x50,0x50
    .byte  0x60,0x60,0x50,0x60,0x50,0x50,0x50,0x50,0x75,0x75,0x60,0x60,0x60,0x60,0x7F,0x80
    .byte  0x80,0x80,0x80,0x80,0x80,0x80,0x80,0x80,0x80,0x80,0x80,0x80,0x80,0x80,0x80,0x80
    .byte  0x80,0x80,0x80,0x80,0x80,0x80,0x80,0x80,0x80,0x00

SoundEffectPointerTable:
    .4byte  SoundPayload_EffectCommandA0 /* command $A0 */
    .4byte  SoundPayload_EffectCommandA1 /* command $A1 */
    .4byte  SoundPayload_EffectCommandA2 /* command $A2 */
    .4byte  SoundPayload_EffectCommandA3 /* command $A3 */
    .4byte  SoundPayload_EffectCommandA4 /* command $A4 */
    .4byte  SoundPayload_EffectCommandA5 /* command $A5 */
    .4byte  SoundPayload_EffectCommandA6 /* command $A6 */
    .4byte  SoundPayload_EffectCommandA7 /* command $A7 */
    .4byte  SoundPayload_EffectCommandA8 /* command $A8 */
    .4byte  SoundPayload_EffectCommandA9 /* command $A9 */
    .4byte  SoundPayload_EffectCommandAA /* command $AA */
    .4byte  SoundPayload_EffectCommandAB /* command $AB */
    .4byte  SoundPayload_EffectCommandAC /* command $AC */
    .4byte  SoundPayload_EffectCommandAD /* command $AD */
    .4byte  SoundPayload_EffectCommandAE /* command $AE */
    .4byte  SoundPayload_EffectCommandAF /* command $AF */
    .4byte  SoundPayload_EffectCommandB0 /* command $B0 */
    .4byte  SoundPayload_EffectCommandB1 /* command $B1 */
    .4byte  SoundPayload_EffectCommandB2 /* command $B2 */
    .4byte  SoundPayload_EffectCommandB3 /* command $B3 */
    .4byte  SoundPayload_EffectCommandB4 /* command $B4 */
    .4byte  SoundPayload_EffectCommandB5 /* command $B5 */
    .4byte  SoundPayload_EffectCommandB6 /* command $B6 */
    .4byte  SoundPayload_EffectCommandB7 /* command $B7 */
    .4byte  SoundPayload_EffectCommandB8 /* command $B8 */
    .4byte  SoundPayload_EffectCommandB9 /* command $B9 */
    .4byte  SoundPayload_EffectCommandBA /* command $BA */
    .4byte  SoundPayload_EffectCommandBB /* command $BB */
    .4byte  SoundPayload_EffectCommandBC /* command $BC */
    .4byte  SoundPayload_EffectCommandBD /* command $BD */
    .4byte  SoundPayload_EffectCommandBE /* command $BE */
    .4byte  SoundPayload_EffectCommandBF /* command $BF */
    .4byte  SoundPayload_EffectCommandC0 /* command $C0 */
    .4byte  SoundPayload_EffectCommandC1 /* command $C1 */
    .4byte  SoundPayload_EffectCommandC2 /* command $C2 */
    .4byte  SoundPayload_EffectCommandC3 /* command $C3 */
    .4byte  SoundPayload_EffectCommandC4 /* command $C4 */
    .4byte  SoundPayload_EffectCommandC5 /* command $C5 */
    .4byte  SoundPayload_EffectCommandC6 /* command $C6 */
    .4byte  SoundPayload_EffectCommandC7 /* command $C7 */
    .4byte  SoundPayload_EffectCommandC8 /* command $C8 */
    .4byte  SoundPayload_EffectCommandC9 /* command $C9 */
    .4byte  SoundPayload_EffectCommandCA /* command $CA */
    .4byte  SoundPayload_EffectCommandCB /* command $CB */
    .4byte  SoundPayload_EffectCommandCC /* command $CC */
    .4byte  SoundPayload_EffectCommandCD /* command $CD */
    .4byte  SoundPayload_EffectCommandCE /* command $CE */
    .4byte  SoundPayload_EffectCommandCF /* command $CF */
    .4byte  SoundPayload_EffectCommandD0 /* command $D0 */
    .4byte  SoundPayload_EffectCommandD1 /* command $D1 */
    .4byte  SoundPayload_EffectCommandD2 /* command $D2 */
    .4byte  SoundPayload_EffectCommandD3 /* command $D3 */
    .4byte  SoundPayload_EffectCommandD4 /* command $D4 */
    .4byte  SoundPayload_EffectCommandD5 /* command $D5 */
    .4byte  SoundPayload_EffectCommandD6 /* command $D6 */
    .4byte  SoundPayload_EffectCommandD7 /* command $D7 */
    .4byte  SoundPayload_EffectCommandD8 /* command $D8 */
    .4byte  SoundPayload_EffectCommandD9 /* command $D9 */
    .4byte  SoundPayload_EffectCommandDA /* command $DA */
    .4byte  SoundPayload_EffectCommandDB /* command $DB */
    .4byte  SoundPayload_EffectCommandDC /* command $DC */
    .4byte  SoundPayload_EffectCommandDD /* command $DD */
    .4byte  SoundPayload_EffectCommandDE /* command $DE */
    .4byte  SoundPayload_EffectCommandDF /* command $DF */
