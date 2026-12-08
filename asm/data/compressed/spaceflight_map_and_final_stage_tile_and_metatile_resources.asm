; 5 tile bitstreams and 7 byte-token streams stored back to back at $0B5AAC-$0BAF23.
;
; Tile graphics are authored in the module atlas under assets/source/graphics_banks.
; bank.json preserves each stream boundary and compression topology, so the
; indexed pixels rebuild the exact encoded bytes without reading the ROM.
; Byte-token map streams use the shared scene_maps source; their command-list
; RAM destinations prove the record types and exact token recipes rebuild them.
; @module spaceflight_map_and_final_stage_tile_and_metatile_resources $0B5AAC $0BAF24
; @developer_asset assets/source/scene_maps/maps.json $0B5AAC $0B5D86
; @developer_asset assets/source/scene_maps/maps.json $0B5D86 $0B5DF0
; @developer_asset assets/source/scene_maps/maps.json $0B5DF0 $0B5E28
; @developer_asset assets/source/scene_maps/maps.json $0B5E28 $0B5E46
; @developer_asset assets/source/scene_maps/maps.json $0B5E46 $0B5E78
; @developer_asset assets/source/graphics_banks/spaceflight_map_and_final_stage_tile_and_metatile_resources/bank.json $0B5E78 $0B6E5E
; @developer_asset assets/source/graphics_banks/spaceflight_map_and_final_stage_tile_and_metatile_resources/bank.json $0B6E5E $0B7B96
; @developer_asset assets/source/graphics_banks/spaceflight_map_and_final_stage_tile_and_metatile_resources/bank.json $0B7B96 $0B8740
; @developer_asset assets/source/graphics_banks/spaceflight_map_and_final_stage_tile_and_metatile_resources/bank.json $0B8740 $0B92B0
; @developer_asset assets/source/graphics_banks/spaceflight_map_and_final_stage_tile_and_metatile_resources/bank.json $0B92B0 $0B9B3E
; @developer_asset assets/source/scene_maps/maps.json $0B9B3E $0BA910
; @developer_asset assets/source/scene_maps/maps.json $0BA910 $0BAF23

	phase	$0B5AAC

; @region structured_data spaceflight_foreground_chunk_byte_stream $0B5AAC $0B5D86
; $02D8 payload bytes decode to 1280.
; Stage $14 foreground: twenty 8x8 chunks of metatile indices.
Spaceflight_ForegroundChunks:
	binclude	"../../../assets/generated/scene_maps/spaceflight_foreground_chunk_byte_stream.bin",$000000,$0002DA

; @region structured_data spaceflight_background_chunk_byte_stream $0B5D86 $0B5DF0
; $0068 payload bytes decode to 2048.
; Stage $14 background: thirty-two 8x8 chunks of metatile indices.
Spaceflight_BackgroundChunks:
	binclude	"../../../assets/generated/scene_maps/spaceflight_background_chunk_byte_stream.bin",$000000,$00006A

; @region structured_data spaceflight_foreground_layout_byte_stream $0B5DF0 $0B5E28
; $0036 payload bytes decode to 320.
; Stage $14 foreground: ten 32-column rows of chunk indices.
Spaceflight_ForegroundLayout:
	binclude	"../../../assets/generated/scene_maps/spaceflight_foreground_layout_byte_stream.bin",$000000,$000038

; @region structured_data spaceflight_background_layout_byte_stream $0B5E28 $0B5E46
; $001C payload bytes decode to 256.
; Stage $14 background: eight 32-column rows of chunk indices.
Spaceflight_BackgroundLayout:
	binclude	"../../../assets/generated/scene_maps/spaceflight_background_layout_byte_stream.bin",$000000,$00001E

; @region structured_data spaceflight_ground_section_collision_attribute_byte_stream $0B5E46 $0B5E78
; $0030 payload bytes decode to 768.
; Loaded at $FFFF7800: collision attributes indexed by low tile index.
Spaceflight_GroundSection_CollisionAttributes:
	binclude	"../../../assets/generated/scene_maps/spaceflight_ground_section_collision_attribute_byte_stream.bin",$000000,$000032

; @region graphics final_stage_default_tiles_vram2000 $0B5E78 $0B6E5E
; 256 tiles, 8192 packed bytes, from a $FF count byte and 4069 bitstream bytes.
FinalStage_DefaultTiles_VRAM2000:
	binclude	"../../../assets/generated/graphics_banks/spaceflight_map_and_final_stage_tile_and_metatile_resources/final_stage_default_tiles_vram2000.bin",$000000,$000FE6

; @region graphics final_stage_default_tiles_vram4000 $0B6E5E $0B7B96
; 207 tiles, 6624 packed bytes, from a $CE count byte and 3383 bitstream bytes.
FinalStage_DefaultTiles_VRAM4000:
	binclude	"../../../assets/generated/graphics_banks/spaceflight_map_and_final_stage_tile_and_metatile_resources/final_stage_default_tiles_vram4000.bin",$000000,$000D38

; @region graphics final_stage_default_tiles_vram0000 $0B7B96 $0B8740
; 256 tiles, 8192 packed bytes, from a $FF count byte and 2985 bitstream bytes.
FinalStage_DefaultTiles_VRAM0000:
	binclude	"../../../assets/generated/graphics_banks/spaceflight_map_and_final_stage_tile_and_metatile_resources/final_stage_default_tiles_vram0000.bin",$000000,$000BAA

; @region graphics final_stage_arena_tiles_vram0000 $0B8740 $0B92B0
; 256 tiles, 8192 packed bytes, from a $FF count byte and 2927 bitstream bytes.
FinalStage_ArenaTiles_VRAM0000:
	binclude	"../../../assets/generated/graphics_banks/spaceflight_map_and_final_stage_tile_and_metatile_resources/final_stage_arena_tiles_vram0000.bin",$000000,$000B70

; @region graphics final_stage_arena_tiles_vram2000 $0B92B0 $0B9B3E
; 156 tiles, 4992 packed bytes, from a $9B count byte and 2189 bitstream bytes.
FinalStage_ArenaTiles_VRAM2000:
	binclude	"../../../assets/generated/graphics_banks/spaceflight_map_and_final_stage_tile_and_metatile_resources/final_stage_arena_tiles_vram2000.bin",$000000,$00088E

; @region structured_data final_stage_default_foreground_metatile_byte_stream $0B9B3E $0BA910
; $0DD0 payload bytes decode to 7168.
; Loaded at $FFFF4000: 4x4 records of big-endian VDP tile-attribute words.
FinalStage_DefaultForegroundMetatiles:
	binclude	"../../../assets/generated/scene_maps/final_stage_default_foreground_metatile_byte_stream.bin",$000000,$000DD2

; @region structured_data final_stage_default_background_metatile_byte_stream $0BA910 $0BAF23
; $0611 payload bytes decode to 2752.
; Loaded at $FFFF3000: 4x4 records of big-endian VDP tile-attribute words.
FinalStage_DefaultBackgroundMetatiles:
	binclude	"../../../assets/generated/scene_maps/final_stage_default_background_metatile_byte_stream.bin",$000000,$000613

; @region padding compressed_stream_alignment_0BAF23 $0BAF23 $0BAF24
CompressedStreamAlignment_SpaceflightMapAndFinalStageTileAndMetatileResources_01:
	dc.b	$FF	; align the following resource to an even ROM address

	dephase
