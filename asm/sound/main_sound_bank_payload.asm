; GENERATED FILE - DO NOT EDIT.
; Regenerate with tools/generate_sound_payload_source.py.
;
; The 68000 driver's complete song and sound-effect bank. The editable
; source is one driver-aware document containing bank aliases, channel
; descriptors, typed notes/durations/control flow, and decomposed YM2612
; voices. The resource pipeline encodes it without consulting the ROM.
;
; $F6/$F7/$F8 targets remain explicit graph edges. Unused YM2612 bits are
; preserved as named fields rather than cleared. This binclude is generated
; from that source and is not an extracted ROM slice.
; @module main_sound_bank_payload $069128 $078914
; @developer_asset assets/source/audio/sound_bank.json $069128 $078914

; @region structured_data main_sound_bank_payload $069128 $078914
	phase	$00069128

SoundPayload_MainBank:
	binclude	"../../assets/generated/audio/sound_payload_069128.bin",$000000,$00F7EC

	dephase
