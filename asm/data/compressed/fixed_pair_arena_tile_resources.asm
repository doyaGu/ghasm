; One self-counted 4bpp tile bitstream at $0FC86E-$0FDC14.
;
; CommandBitstream_Decode ($002712) consumes the MSB-first stream and writes
; 249 packed Mega Drive tiles.  Its word-rounded reader extent is exactly
; $13A6 bytes, establishing the following resource boundary. Object type
; $058C's tile-load command list uploads it to VRAM $6AC0. The indexed atlas
; is the editable source; bank.json retains the exact encoded topology.
; @module fixed_pair_arena_tile_resources $0FC86E $0FDC14
; @developer_asset assets/source/graphics_banks/fixed_pair_arena_tile_resources/bank.json $0FC86E $0FDC14

	phase	$0FC86E

; @region graphics fixed_pair_arena_controller_tiles_vram6ac0 $0FC86E $0FDC14
; 249 tiles, 7968 packed bytes, from a $F8 count byte and 5029 bitstream bytes.
FixedPairArenaController_Tiles_VRAM6AC0:
	binclude	"../../../assets/generated/graphics_banks/fixed_pair_arena_tile_resources/fixed_pair_arena_controller_tiles_vram6ac0.bin",$000000,$0013A6

	dephase
