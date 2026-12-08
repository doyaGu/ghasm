; 5 tile bitstreams stored back to back at $0F4F26-$0F640C.
;
; Tile graphics are authored in the module atlas under assets/source/graphics_banks.
; bank.json preserves each stream boundary and compression topology, so the
; indexed pixels rebuild the exact encoded bytes without reading the ROM.
; Byte-token streams in mixed modules remain raw until their decoded structures
; receive an appropriate developer format.
; @module dice_palace_arena_tile_resources $0F4F26 $0F640C
; @developer_asset assets/source/graphics_banks/dice_palace_arena_tile_resources/bank.json $0F4F26 $0F52FA
; @developer_asset assets/source/graphics_banks/dice_palace_arena_tile_resources/bank.json $0F52FA $0F5532
; @developer_asset assets/source/graphics_banks/dice_palace_arena_tile_resources/bank.json $0F5532 $0F5988
; @developer_asset assets/source/graphics_banks/dice_palace_arena_tile_resources/bank.json $0F5988 $0F63BA
; @developer_asset assets/source/graphics_banks/dice_palace_arena_tile_resources/bank.json $0F63BA $0F640C

	phase	$0F4F26

; @region graphics dice_palace_black_beat_tiles_vram6c00 $0F4F26 $0F52FA
; 44 tiles, 1408 packed bytes, from a $2B count byte and 979 bitstream bytes.
DicePalaceResource_BlackBeatTiles_VRAM6C00:
	binclude	"../../../assets/generated/graphics_banks/dice_palace_arena_tile_resources/dice_palace_black_beat_tiles_vram6c00.bin",$000000,$0003D4

; @region graphics shared_dice_palace_arena_backdrop_tile_stream $0F52FA $0F5532
; 36 tiles, 1152 packed bytes, from a $23 count byte and 567 bitstream bytes.
SharedDicePalaceArenaBackdropTiles:
	binclude	"../../../assets/generated/graphics_banks/dice_palace_arena_tile_resources/shared_dice_palace_arena_backdrop_tile_stream.bin",$000000,$000238

; @region graphics dice_palace_black_beat_tiles_vram7680 $0F5532 $0F5988
; 72 tiles, 2304 packed bytes, from a $47 count byte and 1109 bitstream bytes.
DicePalaceResource_BlackBeatTiles_VRAM7680:
	binclude	"../../../assets/generated/graphics_banks/dice_palace_arena_tile_resources/dice_palace_black_beat_tiles_vram7680.bin",$000000,$000456

; @region graphics dice_palace_arena_backdrop_tiles_vram6c00 $0F5988 $0F63BA
; 126 tiles, 4032 packed bytes, from a $7D count byte and 2609 bitstream bytes.
CommandStream_ArenaBackdropTiles_VRAM6C00:
	binclude	"../../../assets/generated/graphics_banks/dice_palace_arena_tile_resources/dice_palace_arena_backdrop_tiles_vram6c00.bin",$000000,$000A32

; @region graphics dice_palace_arena_backdrop_tiles_vram8040 $0F63BA $0F640C
; 4 tiles, 128 packed bytes, from a $03 count byte and 81 bitstream bytes.
CommandStream_ArenaBackdropTiles_VRAM8040:
	binclude	"../../../assets/generated/graphics_banks/dice_palace_arena_tile_resources/dice_palace_arena_backdrop_tiles_vram8040.bin",$000000,$000052

	dephase
