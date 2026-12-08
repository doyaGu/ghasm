; $FF fill that aligns the following sound-driver bank to ROM $065600.
; @module rom_padding_before_sound_driver $0654C6 $065600

	phase	$0654C6

; @region padding rom_padding_before_sound_driver $0654C6 $065600
	rept	$013A
	dc.b	$FF
	endm

	dephase
