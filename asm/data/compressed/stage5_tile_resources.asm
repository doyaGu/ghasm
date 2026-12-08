; 1 tile bitstream stored back to back at $0F9EF4-$0FA112.
;
; Tile graphics are authored in the module atlas under assets/source/graphics_banks.
; bank.json preserves each stream boundary and compression topology, so the
; indexed pixels rebuild the exact encoded bytes without reading the ROM.
; Byte-token streams in mixed modules remain raw until their decoded structures
; receive an appropriate developer format.
; @module stage5_tile_resources $0F9EF4 $0FA112
; @developer_asset assets/source/graphics_banks/stage5_tile_resources/bank.json $0F9EF4 $0FA112

	phase	$0F9EF4

; @region graphics stage5_tiles_vramd6a0 $0F9EF4 $0FA112
; 30 tiles, 960 packed bytes, from a $1D count byte and 541 bitstream bytes.
Stage5Tiles_VRAMD6A0:
	binclude	"../../../assets/generated/graphics_banks/stage5_tile_resources/stage5_tiles_vramd6a0.bin",$000000,$00021E

	dephase
