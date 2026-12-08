; 3 tile bitstreams and 6 byte-token streams stored back to back at $0A9B68-$0ADA23.
;
; Tile graphics are authored in the module atlas under assets/source/graphics_banks.
; bank.json preserves each stream boundary and compression topology, so the
; indexed pixels rebuild the exact encoded bytes without reading the ROM.
; Byte-token map streams use the shared scene_maps source; their command-list
; RAM destinations prove the record types and exact token recipes rebuild them.
; @module dice_palace_collision_and_stage5_tile_and_map_resources $0A9B68 $0ADA24
; @developer_asset assets/source/scene_maps/maps.json $0A9B68 $0A9BB2
; @developer_asset assets/source/graphics_banks/dice_palace_collision_and_stage5_tile_and_map_resources/bank.json $0A9BB2 $0AA7D2
; @developer_asset assets/source/graphics_banks/dice_palace_collision_and_stage5_tile_and_map_resources/bank.json $0AA7D2 $0AB74E
; @developer_asset assets/source/graphics_banks/dice_palace_collision_and_stage5_tile_and_map_resources/bank.json $0AB74E $0ABF7A
; @developer_asset assets/source/scene_maps/maps.json $0ABF7A $0AC8B4
; @developer_asset assets/source/scene_maps/maps.json $0AC8B4 $0ACCEC
; @developer_asset assets/source/scene_maps/maps.json $0ACCEC $0AD6B0
; @developer_asset assets/source/scene_maps/maps.json $0AD6B0 $0AD9AC
; @developer_asset assets/source/scene_maps/maps.json $0AD9AC $0ADA23

	phase	$0A9B68

; @region structured_data dice_palace_black_beat_board_collision_byte_stream $0A9B68 $0A9BB2
; $0048 payload bytes decode to 768.
; Loaded at $FFFF7800: collision attributes indexed by low tile index.
DicePalace_BlackBeatBoardCollision:
	binclude	"../../../assets/generated/scene_maps/dice_palace_black_beat_board_collision_byte_stream.bin",$000000,$00004A

; @region graphics stage5_tiles_vram0000 $0A9BB2 $0AA7D2
; 256 tiles, 8192 packed bytes, from a $FF count byte and 3103 bitstream bytes.
Stage5Tiles_VRAM0000:
	binclude	"../../../assets/generated/graphics_banks/dice_palace_collision_and_stage5_tile_and_map_resources/stage5_tiles_vram0000.bin",$000000,$000C20

; @region graphics stage5_tiles_vram2000 $0AA7D2 $0AB74E
; 256 tiles, 8192 packed bytes, from a $FF count byte and 3963 bitstream bytes.
Stage5Tiles_VRAM2000:
	binclude	"../../../assets/generated/graphics_banks/dice_palace_collision_and_stage5_tile_and_map_resources/stage5_tiles_vram2000.bin",$000000,$000F7C

; @region graphics stage5_tiles_vram4000 $0AB74E $0ABF7A
; 128 tiles, 4096 packed bytes, from a $7F count byte and 2091 bitstream bytes.
Stage5Tiles_VRAM4000:
	binclude	"../../../assets/generated/graphics_banks/dice_palace_collision_and_stage5_tile_and_map_resources/stage5_tiles_vram4000.bin",$000000,$00082C

; @region structured_data stage5_foreground_metatile_byte_stream $0ABF7A $0AC8B4
; $0938 payload bytes decode to 5280.
; Loaded at $FFFF4000: 4x4 records of big-endian VDP tile-attribute words.
Stage5_ForegroundMetatiles:
	binclude	"../../../assets/generated/scene_maps/stage5_foreground_metatile_byte_stream.bin",$000000,$00093A

; @region structured_data stage5_background_metatile_byte_stream $0AC8B4 $0ACCEC
; $0436 payload bytes decode to 1792.
; Loaded at $FFFF3000: 4x4 records of big-endian VDP tile-attribute words.
Stage5_BackgroundMetatiles:
	binclude	"../../../assets/generated/scene_maps/stage5_background_metatile_byte_stream.bin",$000000,$000438

; @region structured_data stage5_alternate_area_metatile_definitions_ram4200_byte_stream $0ACCEC $0AD6B0
; $09C2 payload bytes decode to 4800.
; Loaded at $FFFF4200: 4x4 records of big-endian VDP tile-attribute words.
Stage5_AlternateArea_MetatileDefinitions_RAM4200:
	binclude	"../../../assets/generated/scene_maps/stage5_alternate_area_metatile_definitions_ram4200_byte_stream.bin",$000000,$0009C4

; @region structured_data stage5_foreground_chunk_byte_stream $0AD6B0 $0AD9AC
; $02FA payload bytes decode to 1728.
; Loaded at $FFFF6000: 8x8 records of byte-sized metatile indices.
Stage5_ForegroundChunks:
	binclude	"../../../assets/generated/scene_maps/stage5_foreground_chunk_byte_stream.bin",$000000,$0002FC

; @region structured_data stage5_background_chunk_byte_stream $0AD9AC $0ADA23
; $0075 payload bytes decode to 448.
; Loaded at $FFFF6800: 8x8 records of byte-sized metatile indices.
Stage5_BackgroundChunks:
	binclude	"../../../assets/generated/scene_maps/stage5_background_chunk_byte_stream.bin",$000000,$000077

; @region padding compressed_stream_alignment_0ADA23 $0ADA23 $0ADA24
CompressedStreamAlignment_DicePalaceCollisionAndStage5TileAndMapResources_01:
	dc.b	$FF	; align the following resource to an even ROM address

	dephase
