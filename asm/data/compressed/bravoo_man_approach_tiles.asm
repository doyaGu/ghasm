; Bravoo Man approach tiles at $08BB1C-$08C19A.
; The command-bitstream decoder at $002712 reads its $59 count byte and
; consumes exactly $067E word-rounded bytes, landing at the next confirmed
; tile stream. The Ancient Ruins Bravoo Man approach controller publishes this
; deferred VRAM $0E40 upload, then installs the boss selector in C980 before
; the command interpreter finishes the list. The fight owns the completion wait.
; The indexed atlas is the editable source; bank.json preserves the exact
; compression topology and physical stream extent.
; @module bravoo_man_approach_tiles $08BB1C $08C19A
; @developer_asset assets/source/graphics_banks/bravoo_man_approach_tiles/bank.json $08BB1C $08C19A

	phase	$08BB1C

; @region graphics bravoo_man_approach_tiles_vram0e40 $08BB1C $08C19A
; 90 tiles, 2880 packed bytes, from a $59 count byte and 1662 bitstream bytes.
BravooMan_ApproachTiles:
	binclude	"../../../assets/generated/graphics_banks/bravoo_man_approach_tiles/bravoo_man_approach_tiles_vram0e40.bin",$000000,$00067E

	dephase
