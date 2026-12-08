; $FF fill between the Treasure-logo support code and the next resource bank.
; The original extent is explicit so layout changes cannot silently resize it.
; @module rom_padding_after_treasure_logo $06359C $063800

	phase	$06359C

; @region padding rom_padding_after_treasure_logo $06359C $063800
	rept	$0264
	dc.b	$FF
	endm

	dephase
