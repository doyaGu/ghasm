; 11 tile bitstreams stored back to back at $0EE508-$0F38FC.
;
; Tile graphics are authored in the module atlas under assets/source/graphics_banks.
; bank.json preserves each stream boundary and compression topology, so the
; indexed pixels rebuild the exact encoded bytes without reading the ROM.
; Byte-token streams in mixed modules remain raw until their decoded structures
; receive an appropriate developer format.
; @module opening_story_dice_palace_and_player_sprite_tile_resources $0EE508 $0F38FC
; @developer_asset assets/source/graphics_banks/opening_story_dice_palace_and_player_sprite_tile_resources/bank.json $0EE508 $0EF73C
; @developer_asset assets/source/graphics_banks/opening_story_dice_palace_and_player_sprite_tile_resources/bank.json $0EF73C $0F0466
; @developer_asset assets/source/graphics_banks/opening_story_dice_palace_and_player_sprite_tile_resources/bank.json $0F0466 $0F0F5C
; @developer_asset assets/source/graphics_banks/opening_story_dice_palace_and_player_sprite_tile_resources/bank.json $0F0F5C $0F105A
; @developer_asset assets/source/graphics_banks/opening_story_dice_palace_and_player_sprite_tile_resources/bank.json $0F105A $0F234C
; @developer_asset assets/source/graphics_banks/opening_story_dice_palace_and_player_sprite_tile_resources/bank.json $0F234C $0F2836
; @developer_asset assets/source/graphics_banks/opening_story_dice_palace_and_player_sprite_tile_resources/bank.json $0F2836 $0F2BF6
; @developer_asset assets/source/graphics_banks/opening_story_dice_palace_and_player_sprite_tile_resources/bank.json $0F2BF6 $0F2FC2
; @developer_asset assets/source/graphics_banks/opening_story_dice_palace_and_player_sprite_tile_resources/bank.json $0F2FC2 $0F33DE
; @developer_asset assets/source/graphics_banks/opening_story_dice_palace_and_player_sprite_tile_resources/bank.json $0F33DE $0F3860
; @developer_asset assets/source/graphics_banks/opening_story_dice_palace_and_player_sprite_tile_resources/bank.json $0F3860 $0F38FC

	phase	$0EE508

; @region graphics shared_seven_force_opening_story_tile_stream_set_a $0EE508 $0EF73C
; 256 tiles, 8192 packed bytes, from a $FF count byte and 4659 bitstream bytes.
SharedSevenForceOpeningStoryTiles_SetA:
	binclude	"../../../assets/generated/graphics_banks/opening_story_dice_palace_and_player_sprite_tile_resources/shared_seven_force_opening_story_tile_stream_set_a.bin",$000000,$001234

; @region graphics shared_seven_force_opening_story_tile_stream_set_b $0EF73C $0F0466
; 196 tiles, 6272 packed bytes, from a $C3 count byte and 3369 bitstream bytes.
SharedSevenForceOpeningStoryTiles_SetB:
	binclude	"../../../assets/generated/graphics_banks/opening_story_dice_palace_and_player_sprite_tile_resources/shared_seven_force_opening_story_tile_stream_set_b.bin",$000000,$000D2A

; @region graphics opening_story_arm_chain_tile_stream $0F0466 $0F0F5C
; 168 tiles, 5376 packed bytes, from a $A7 count byte and 2805 bitstream bytes.
SharedOpeningStoryPinkyRoaderTiles:
	binclude	"../../../assets/generated/graphics_banks/opening_story_dice_palace_and_player_sprite_tile_resources/opening_story_arm_chain_tile_stream.bin",$000000,$000AF6

; @region graphics shared_seven_force_opening_story_tile_stream_set_c $0F0F5C $0F105A
; 12 tiles, 384 packed bytes, from a $0B count byte and 253 bitstream bytes.
SharedSevenForceOpeningStoryTiles_SetC:
	binclude	"../../../assets/generated/graphics_banks/opening_story_dice_palace_and_player_sprite_tile_resources/shared_seven_force_opening_story_tile_stream_set_c.bin",$000000,$0000FE

; @region graphics shared_seven_force_opening_story_tile_stream_set_d $0F105A $0F234C
; 244 tiles, 7808 packed bytes, from a $F3 count byte and 4849 bitstream bytes.
SharedSevenForceOpeningStoryTiles_SetD:
	binclude	"../../../assets/generated/graphics_banks/opening_story_dice_palace_and_player_sprite_tile_resources/shared_seven_force_opening_story_tile_stream_set_d.bin",$000000,$0012F2

; @region graphics opening_story_backdrop_tiles_vram86c0 $0F234C $0F2836
; 74 tiles, 2368 packed bytes, from a $49 count byte and 1257 bitstream bytes.
CommandStream_BackdropTiles_VRAM86C0:
	binclude	"../../../assets/generated/graphics_banks/opening_story_dice_palace_and_player_sprite_tile_resources/opening_story_backdrop_tiles_vram86c0.bin",$000000,$0004EA

; @region graphics dice_palace_interior_black_beat_tiles_vram6000 $0F2836 $0F2BF6
; 91 tiles, 2912 packed bytes, from a $5A count byte and 959 bitstream bytes.
SharedDicePalaceInteriorBlackBeatTiles_VRAM6000:
	binclude	"../../../assets/generated/graphics_banks/opening_story_dice_palace_and_player_sprite_tile_resources/dice_palace_interior_black_beat_tiles_vram6000.bin",$000000,$0003C0

; @region graphics dice_palace_curry_rice_collect_items_tiles_vram6000 $0F2BF6 $0F2FC2
; 44 tiles, 1408 packed bytes, from a $2B count byte and 971 bitstream bytes.
DicePalaceResource_CurryRiceCollectItemsTiles_VRAM6000:
	binclude	"../../../assets/generated/graphics_banks/opening_story_dice_palace_and_player_sprite_tile_resources/dice_palace_curry_rice_collect_items_tiles_vram6000.bin",$000000,$0003CC

; @region graphics shared_player_sprite_tiles_vram6b60 $0F2FC2 $0F33DE
; 51 tiles, 1632 packed bytes, from a $32 count byte and 1051 bitstream bytes.
SharedPlayerSpriteTiles_VRAM6B60:
	binclude	"../../../assets/generated/graphics_banks/opening_story_dice_palace_and_player_sprite_tile_resources/shared_player_sprite_tiles_vram6b60.bin",$000000,$00041C

; @region graphics dice_palace_pit_tiles_vram6000 $0F33DE $0F3860
; 64 tiles, 2048 packed bytes, from a $3F count byte and 1153 bitstream bytes.
DicePalaceResource_PitTiles_VRAM6000:
	binclude	"../../../assets/generated/graphics_banks/opening_story_dice_palace_and_player_sprite_tile_resources/dice_palace_pit_tiles_vram6000.bin",$000000,$000482

; @region graphics dice_palace_vortex_base_tiles_vram6000 $0F3860 $0F38FC
; 9 tiles, 288 packed bytes, from a $08 count byte and 155 bitstream bytes.
DicePalaceResource_VortexBaseTiles_VRAM6000:
	binclude	"../../../assets/generated/graphics_banks/opening_story_dice_palace_and_player_sprite_tile_resources/dice_palace_vortex_base_tiles_vram6000.bin",$000000,$00009C

	dephase
