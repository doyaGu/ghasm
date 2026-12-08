; 14 tile bitstreams and 6 byte-token streams stored back to back at $09DBFE-$0A772B.
;
; Tile graphics are authored in the module atlas under assets/source/graphics_banks.
; bank.json preserves each stream boundary and compression topology, so the
; indexed pixels rebuild the exact encoded bytes without reading the ROM.
; Byte-token map streams use the shared scene_maps source; their command-list
; RAM destinations prove the record types and exact token recipes rebuild them.
; @module flying_battleship_and_dice_palace_tile_and_map_resources $09DBFE $0A772C
; @developer_asset assets/source/scene_maps/maps.json $09DBFE $09DC40
; @developer_asset assets/source/scene_maps/maps.json $09DC40 $09DC90
; @developer_asset assets/source/scene_maps/maps.json $09DC90 $09DCD2
; @developer_asset assets/source/scene_maps/maps.json $09DCD2 $09DD18
; @developer_asset assets/source/graphics_banks/flying_battleship_and_dice_palace_tile_and_map_resources/bank.json $09DD18 $09E060
; @developer_asset assets/source/graphics_banks/flying_battleship_and_dice_palace_tile_and_map_resources/bank.json $09E060 $09E9B8
; @developer_asset assets/source/graphics_banks/flying_battleship_and_dice_palace_tile_and_map_resources/bank.json $09E9B8 $09F788
; @developer_asset assets/source/graphics_banks/flying_battleship_and_dice_palace_tile_and_map_resources/bank.json $09F788 $0A03EE
; @developer_asset assets/source/graphics_banks/flying_battleship_and_dice_palace_tile_and_map_resources/bank.json $0A03EE $0A0418
; @developer_asset assets/source/graphics_banks/flying_battleship_and_dice_palace_tile_and_map_resources/bank.json $0A0418 $0A0DC0
; @developer_asset assets/source/graphics_banks/flying_battleship_and_dice_palace_tile_and_map_resources/bank.json $0A0DC0 $0A1F16
; @developer_asset assets/source/graphics_banks/flying_battleship_and_dice_palace_tile_and_map_resources/bank.json $0A1F16 $0A2D84
; @developer_asset assets/source/graphics_banks/flying_battleship_and_dice_palace_tile_and_map_resources/bank.json $0A2D84 $0A3AB2
; @developer_asset assets/source/graphics_banks/flying_battleship_and_dice_palace_tile_and_map_resources/bank.json $0A3AB2 $0A4682
; @developer_asset assets/source/graphics_banks/flying_battleship_and_dice_palace_tile_and_map_resources/bank.json $0A4682 $0A4CAA
; @developer_asset assets/source/graphics_banks/flying_battleship_and_dice_palace_tile_and_map_resources/bank.json $0A4CAA $0A51D0
; @developer_asset assets/source/graphics_banks/flying_battleship_and_dice_palace_tile_and_map_resources/bank.json $0A51D0 $0A6458
; @developer_asset assets/source/graphics_banks/flying_battleship_and_dice_palace_tile_and_map_resources/bank.json $0A6458 $0A6D42
; @developer_asset assets/source/scene_maps/maps.json $0A6D42 $0A74E8
; @developer_asset assets/source/scene_maps/maps.json $0A74E8 $0A772B

	phase	$09DBFE

; @region structured_data shared_flying_battleship_opening_story_background_layout_byte_stream $09DBFE $09DC40
; $0040 payload bytes decode to 384.
; Loaded at $FFFF7400: 32-column rows of chunk indices.
SharedFlyingBattleshipOpeningStory_BackgroundLayout:
	binclude	"../../../assets/generated/scene_maps/shared_flying_battleship_opening_story_background_layout_byte_stream.bin",$000000,$000042

; @region structured_data flying_battleship_collision_attribute_byte_stream $09DC40 $09DC90
; $004E payload bytes decode to 768.
; Loaded at $FFFF7800: collision attributes indexed by low tile index.
FlyingBattleship_CollisionAttributes:
	binclude	"../../../assets/generated/scene_maps/flying_battleship_collision_attribute_byte_stream.bin",$000000,$000050

; @region structured_data shared_flying_battleship_opening_story_collision_attribute_byte_stream $09DC90 $09DCD2
; $0040 payload bytes decode to 768.
; Loaded at $FFFF7800: collision attributes indexed by low tile index.
SharedFlyingBattleshipOpeningStory_CollisionAttributes:
	binclude	"../../../assets/generated/scene_maps/shared_flying_battleship_opening_story_collision_attribute_byte_stream.bin",$000000,$000042

; @region structured_data flying_battleship_horizontal_transition_collision_attribute_byte_stream $09DCD2 $09DD18
; $0044 payload bytes decode to 768.
; Loaded at $FFFF7800: collision attributes indexed by low tile index.
FlyingBattleship_HorizontalTransitionCollisionAttributes:
	binclude	"../../../assets/generated/scene_maps/flying_battleship_horizontal_transition_collision_attribute_byte_stream.bin",$000000,$000046

; @region graphics dice_palace_board_tiles_vram19c0 $09DD18 $09E060
; 50 tiles, 1600 packed bytes, from a $31 count byte and 839 bitstream bytes.
DicePalace_BoardTiles_VRAM19C0:
	binclude	"../../../assets/generated/graphics_banks/flying_battleship_and_dice_palace_tile_and_map_resources/dice_palace_board_tiles_vram19c0.bin",$000000,$000348

; @region graphics dice_palace_board_tiles_vram2000 $09E060 $09E9B8
; 160 tiles, 5120 packed bytes, from a $9F count byte and 2391 bitstream bytes.
DicePalace_BoardTiles_VRAM2000:
	binclude	"../../../assets/generated/graphics_banks/flying_battleship_and_dice_palace_tile_and_map_resources/dice_palace_board_tiles_vram2000.bin",$000000,$000958

; @region graphics dice_palace_board_tiles_vram4a40 $09E9B8 $09F788
; 174 tiles, 5568 packed bytes, from a $AD count byte and 3535 bitstream bytes.
DicePalace_BoardTiles_VRAM4A40:
	binclude	"../../../assets/generated/graphics_banks/flying_battleship_and_dice_palace_tile_and_map_resources/dice_palace_board_tiles_vram4a40.bin",$000000,$000DD0

; @region graphics shared_dice_palace_board_arena_set2_tile_stream $09F788 $0A03EE
; 178 tiles, 5696 packed bytes, from a $B1 count byte and 3173 bitstream bytes.
SharedDicePalaceBoardArenaSet2Tiles:
	binclude	"../../../assets/generated/graphics_banks/flying_battleship_and_dice_palace_tile_and_map_resources/shared_dice_palace_board_arena_set2_tile_stream.bin",$000000,$000C66

; @region graphics dice_palace_abarenbou_gel_tiles_vram6000 $0A03EE $0A0418
; 3 tiles, 96 packed bytes, from a $02 count byte and 41 bitstream bytes.
DicePalaceResource_AbarenbouGelTiles_VRAM6000:
	binclude	"../../../assets/generated/graphics_banks/flying_battleship_and_dice_palace_tile_and_map_resources/dice_palace_abarenbou_gel_tiles_vram6000.bin",$000000,$00002A

; @region graphics shared_dice_palace_interior_board_tiles_vram0a00 $0A0418 $0A0DC0
; 176 tiles, 5632 packed bytes, from a $AF count byte and 2471 bitstream bytes.
SharedDicePalaceInteriorBoardTiles_VRAM0A00:
	binclude	"../../../assets/generated/graphics_banks/flying_battleship_and_dice_palace_tile_and_map_resources/shared_dice_palace_interior_board_tiles_vram0a00.bin",$000000,$0009A8

; @region graphics shared_dice_palace_arena_set0_interior_tiles_vram2000 $0A0DC0 $0A1F16
; 256 tiles, 8192 packed bytes, from a $FF count byte and 4437 bitstream bytes.
SharedDicePalaceArenaSet0InteriorTiles_VRAM2000:
	binclude	"../../../assets/generated/graphics_banks/flying_battleship_and_dice_palace_tile_and_map_resources/shared_dice_palace_arena_set0_interior_tiles_vram2000.bin",$000000,$001156

; @region graphics shared_dice_palace_arena_set0_interior_tile_stream $0A1F16 $0A2D84
; 214 tiles, 6848 packed bytes, from a $D5 count byte and 3693 bitstream bytes.
SharedDicePalaceArenaSet0InteriorTiles:
	binclude	"../../../assets/generated/graphics_banks/flying_battleship_and_dice_palace_tile_and_map_resources/shared_dice_palace_arena_set0_interior_tile_stream.bin",$000000,$000E6E

; @region graphics dice_palace_arena_set1_tiles_vram2000 $0A2D84 $0A3AB2
; 256 tiles, 8192 packed bytes, from a $FF count byte and 3373 bitstream bytes.
DicePalaceResource_ArenaSet1Tiles_VRAM2000:
	binclude	"../../../assets/generated/graphics_banks/flying_battleship_and_dice_palace_tile_and_map_resources/dice_palace_arena_set1_tiles_vram2000.bin",$000000,$000D2E

; @region graphics dice_palace_arena_set1_tiles_vram4000 $0A3AB2 $0A4682
; 220 tiles, 7040 packed bytes, from a $DB count byte and 3023 bitstream bytes.
DicePalaceResource_ArenaSet1Tiles_VRAM4000:
	binclude	"../../../assets/generated/graphics_banks/flying_battleship_and_dice_palace_tile_and_map_resources/dice_palace_arena_set1_tiles_vram4000.bin",$000000,$000BD0

; @region graphics dice_palace_arena_set2_tiles_vram2000 $0A4682 $0A4CAA
; 95 tiles, 3040 packed bytes, from a $5E count byte and 1575 bitstream bytes.
DicePalaceResource_ArenaSet2Tiles_VRAM2000:
	binclude	"../../../assets/generated/graphics_banks/flying_battleship_and_dice_palace_tile_and_map_resources/dice_palace_arena_set2_tiles_vram2000.bin",$000000,$000628

; @region graphics dice_palace_arena_set2_tiles_vram4c40 $0A4CAA $0A51D0
; 81 tiles, 2592 packed bytes, from a $50 count byte and 1317 bitstream bytes.
DicePalaceResource_ArenaSet2Tiles_VRAM4C40:
	binclude	"../../../assets/generated/graphics_banks/flying_battleship_and_dice_palace_tile_and_map_resources/dice_palace_arena_set2_tiles_vram4c40.bin",$000000,$000526

; @region graphics dice_palace_black_beat_tiles_vram2000 $0A51D0 $0A6458
; 256 tiles, 8192 packed bytes, from a $FF count byte and 4743 bitstream bytes.
DicePalaceResource_BlackBeatTiles_VRAM2000:
	binclude	"../../../assets/generated/graphics_banks/flying_battleship_and_dice_palace_tile_and_map_resources/dice_palace_black_beat_tiles_vram2000.bin",$000000,$001288

; @region graphics dice_palace_black_beat_tiles_vram4000 $0A6458 $0A6D42
; 105 tiles, 3360 packed bytes, from a $68 count byte and 2281 bitstream bytes.
DicePalaceResource_BlackBeatTiles_VRAM4000:
	binclude	"../../../assets/generated/graphics_banks/flying_battleship_and_dice_palace_tile_and_map_resources/dice_palace_black_beat_tiles_vram4000.bin",$000000,$0008EA

; @region structured_data dice_palace_board_foreground_metatile_byte_stream $0A6D42 $0A74E8
; $07A4 payload bytes decode to 4000.
; Loaded at $FFFF4000: 4x4 records of big-endian VDP tile-attribute words.
DicePalace_BoardForegroundMetatiles:
	binclude	"../../../assets/generated/scene_maps/dice_palace_board_foreground_metatile_byte_stream.bin",$000000,$0007A6

; @region structured_data dice_palace_board_background_metatile_byte_stream $0A74E8 $0A772B
; $0241 payload bytes decode to 1280.
; Loaded at $FFFF3000: 4x4 records of big-endian VDP tile-attribute words.
DicePalace_BoardBackgroundMetatiles:
	binclude	"../../../assets/generated/scene_maps/dice_palace_board_background_metatile_byte_stream.bin",$000000,$000243

; @region padding compressed_stream_alignment_0A772B $0A772B $0A772C
CompressedStreamAlignment_FlyingBattleshipAndDicePalaceTileAndMapResources_01:
	dc.b	$FF	; align the following resource to an even ROM address

	dephase
