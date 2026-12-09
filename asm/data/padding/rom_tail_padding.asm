; Final $FF fill from the last compressed resource to the 1 MiB ROM boundary.
; @module rom_tail_padding $0FFF50 $100000

	phase	$0FFF50

; @region padding rom_tail_padding $0FFF50 $100000
	rept	$00B0
	dc.b	$FF
	endm

	dephase
