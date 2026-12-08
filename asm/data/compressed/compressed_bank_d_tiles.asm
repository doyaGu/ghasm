; Three tile bitstreams stored back to back at $0ECBA6-$0EE508.
;
; CommandBitstream_Decode ($002712) consumes each self-counted, MSB-first
; stream and emits Mega Drive 4bpp tiles.  Exact decoder extents establish the
; three physical boundaries; the first two are also source pointers in object
; type $004C's command list. The indexed atlas is the editable source, with
; bank.json retaining the exact topology of all three encoded streams.
; @module compressed_bank_d_tiles $0ECBA6 $0EE508
; @developer_asset assets/source/graphics_banks/compressed_bank_d_tiles/bank.json $0ECBA6 $0ED534
; @developer_asset assets/source/graphics_banks/compressed_bank_d_tiles/bank.json $0ED534 $0EDF50
; @developer_asset assets/source/graphics_banks/compressed_bank_d_tiles/bank.json $0EDF50 $0EE508

	phase	$0ECBA6

; @region graphics pinky_roader_fight_tiles_vram2e00 $0ECBA6 $0ED534
; 127 tiles, 4064 packed bytes, from a $7E count byte and 2445 bitstream bytes.
; Pinky Roader selector $0130 (routine slot $4C) uploads this stream to VRAM $2E00.
PinkyRoader_FightTiles_VRAM2E00:
	binclude	"../../../assets/generated/graphics_banks/compressed_bank_d_tiles/pinky_roader_fight_tiles_vram2e00.bin",$000000,$00098E

; @region graphics pinky_roader_fight_tiles_vram6000 $0ED534 $0EDF50
; 153 tiles, 4896 packed bytes, from a $98 count byte and 2587 bitstream bytes.
; Pinky Roader selector $0130 (routine slot $4C) uploads this stream to VRAM $6000.
PinkyRoader_FightTiles_VRAM6000:
	binclude	"../../../assets/generated/graphics_banks/compressed_bank_d_tiles/pinky_roader_fight_tiles_vram6000.bin",$000000,$000A1C

; @region graphics bravoo_man_body_tiles_vramd680 $0EDF50 $0EE508
; 76 tiles, 2432 packed bytes, from a $4B count byte and 1463 bitstream bytes.
; Second deferred upload in the Ancient Ruins Bravoo Man approach list.
; C980 is already typed $0018 when the interpreter reaches this descriptor.
; VRAM $D680..$DFFF replaces the entire common DAC0 region; the fight waits
; for command completion rather than assuming the pixels are installed at birth.
BravooMan_BodyTiles:
	binclude	"../../../assets/generated/graphics_banks/compressed_bank_d_tiles/bravoo_man_body_tiles_vramd680.bin",$000000,$0005B8

	dephase
