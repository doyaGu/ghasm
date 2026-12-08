; 8 tile bitstreams and 6 byte-token streams stored back to back at $084A54-$08BB1C.
;
; Tile graphics are authored in the module atlas under assets/source/graphics_banks.
; bank.json preserves each stream boundary and compression topology, so the
; indexed pixels rebuild the exact encoded bytes without reading the ROM.
; Byte-token map streams use the shared scene_maps source; their command-list
; RAM destinations prove the record types and exact token recipes rebuild them.
; @module compressed_bank_b_mixed $084A54 $08BB1C
; @developer_asset assets/source/scene_map_083590/maps.json $084A54 $084AC4
; @developer_asset assets/source/scene_map_083590/compression.json $084A54 $084AC4
; @developer_asset assets/source/scene_maps/maps.json $084AC4 $084AD0
; @developer_asset assets/source/graphics_banks/compressed_bank_b_mixed/bank.json $084AD0 $086726
; @developer_asset assets/source/graphics_banks/compressed_bank_b_mixed/bank.json $086726 $0871D8
; @developer_asset assets/source/graphics_banks/compressed_bank_b_mixed/bank.json $0871D8 $0878EC
; @developer_asset assets/source/scene_maps/maps.json $0878EC $0881EE
; @developer_asset assets/source/scene_maps/maps.json $0881EE $0882D4
; @developer_asset assets/source/scene_maps/maps.json $0882D4 $0882E2
; @developer_asset assets/source/scene_maps/maps.json $0882E2 $088314
; @developer_asset assets/source/graphics_banks/compressed_bank_b_mixed/bank.json $088314 $089324
; @developer_asset assets/source/graphics_banks/compressed_bank_b_mixed/bank.json $089324 $089D76
; @developer_asset assets/source/graphics_banks/compressed_bank_b_mixed/bank.json $089D76 $08B288
; @developer_asset assets/source/graphics_banks/compressed_bank_b_mixed/bank.json $08B288 $08B6CC
; @developer_asset assets/source/graphics_banks/compressed_bank_b_mixed/bank.json $08B6CC $08BB1C

	phase	$084A54

; @region structured_data scene_map_background_chunks_stream $084A54 $084AC4
; Three 8x8 grids of byte-sized background metatile indices.
SceneMapBackgroundChunksStream:
	binclude	"../../../assets/generated/scene_map_083590/background_chunks.bin",$000000,$000070

; @region structured_data opening_story_title_byte_stream_084AC4 $084AC4 $084AD0
; $000A payload bytes decode to 96.
; Loaded at $FFFF7000: 32-column rows of chunk indices.
OpeningStory_TitleScreen_ForegroundLayout:
	binclude	"../../../assets/generated/scene_maps/opening_story_title_byte_stream_084AC4.bin",$000000,$00000C

; @region graphics tile_stream_084AD0 $084AD0 $086726
; 256 tiles, 8192 packed bytes, from a $FF count byte and 7253 bitstream bytes.
TileBitstream_PlayerAndStageSelectionStates_01:
	binclude	"../../../assets/generated/graphics_banks/compressed_bank_b_mixed/tile_stream_084AD0.bin",$000000,$001C56

; @region graphics tile_stream_086726 $086726 $0871D8
; 168 tiles, 5376 packed bytes, from a $A7 count byte and 2737 bitstream bytes.
TileBitstream_PlayerAndStageSelectionStates_02:
	binclude	"../../../assets/generated/graphics_banks/compressed_bank_b_mixed/tile_stream_086726.bin",$000000,$000AB2

; @region graphics stage_select_monitor_tile_bitstream $0871D8 $0878EC
; 100 tiles, 3200 packed bytes, from a $63 count byte and 1811 bitstream bytes.
StageSelectMonitor_TileBitstream_VRAM5000:
	binclude	"../../../assets/generated/graphics_banks/compressed_bank_b_mixed/stage_select_monitor_tile_bitstream.bin",$000000,$000714

; @region structured_data stage_select_metatile_definitions_stream $0878EC $0881EE
; $0900 payload bytes decode to 4384.
; Loaded at $FFFF4000: 137 4x4 metatiles of VDP tile-attribute words.
SelectionScreen_ForegroundMetatiles:
	binclude	"../../../assets/generated/scene_maps/stage_select_metatile_definitions_stream.bin",$000000,$000902

; @region structured_data stage_select_metatile_screen_stream $0881EE $0882D4
; $00E4 payload bytes decode to 320.
; Loaded at $FFFF6000: five 8x8 screens of byte-sized metatile indices.
SelectionScreen_ForegroundChunks:
	binclude	"../../../assets/generated/scene_maps/stage_select_metatile_screen_stream.bin",$000000,$0000E6

; @region structured_data stage_select_screen_index_map_stream $0882D4 $0882E2
; $000B payload bytes decode to 96.
; Loaded at $FFFF7000: three 32-column rows of screen indices.
; The trailing byte is physical alignment retained by the compression recipe.
SelectionScreen_ForegroundLayout:
	binclude	"../../../assets/generated/scene_maps/stage_select_screen_index_map_stream.bin",$000000,$00000E

; @region structured_data stage_select_collision_attributes_stream $0882E2 $088314
; $0030 payload bytes decode to 768.
; Loaded at $FFFF7800 and indexed by the expanded map's low tile index.
SelectionScreen_CollisionAttributes:
	binclude	"../../../assets/generated/scene_maps/stage_select_collision_attributes_stream.bin",$000000,$000032

; @region graphics ancient_ruins_opening_forest_tiles_vram0000 $088314 $089324
; 256 tiles, 8192 packed bytes, from a $FF count byte and 4111 bitstream bytes.
SharedAncientRuinsOpeningForest_Tiles_VRAM0000:
	binclude	"../../../assets/generated/graphics_banks/compressed_bank_b_mixed/ancient_ruins_opening_forest_tiles_vram0000.bin",$000000,$001010

; @region graphics ancient_ruins_opening_forest_tiles_vram2000 $089324 $089D76
; 109 tiles, 3488 packed bytes, from a $6C count byte and 2641 bitstream bytes.
SharedAncientRuinsOpeningForest_Tiles_VRAM2000:
	binclude	"../../../assets/generated/graphics_banks/compressed_bank_b_mixed/ancient_ruins_opening_forest_tiles_vram2000.bin",$000000,$000A52

; @region graphics ancient_ruins_opening_forest_tiles_vram4000 $089D76 $08B288
; 256 tiles, 8192 packed bytes, from a $FF count byte and 5393 bitstream bytes.
SharedAncientRuinsOpeningForest_Tiles_VRAM4000:
	binclude	"../../../assets/generated/graphics_banks/compressed_bank_b_mixed/ancient_ruins_opening_forest_tiles_vram4000.bin",$000000,$001512

; @region graphics ancient_ruins_tile_refresh_tiles_vram2da0 $08B288 $08B6CC
; 60 tiles, 1920 packed bytes, from a $3B count byte and 1091 bitstream bytes.
AncientRuins_TileRefreshTiles_VRAM2DA0:
	binclude	"../../../assets/generated/graphics_banks/compressed_bank_b_mixed/ancient_ruins_tile_refresh_tiles_vram2da0.bin",$000000,$000444

; @region graphics ancient_ruins_tile_refresh_tiles_vram3800 $08B6CC $08BB1C
; 57 tiles, 1824 packed bytes, from a $38 count byte and 1103 bitstream bytes.
AncientRuins_TileRefreshTiles_VRAM3800:
	binclude	"../../../assets/generated/graphics_banks/compressed_bank_b_mixed/ancient_ruins_tile_refresh_tiles_vram3800.bin",$000000,$000450

	dephase
