; 4 tile bitstreams and 2 byte-token streams stored back to back at $090430-$09420D.
;
; Tile graphics are authored in the module atlas under assets/source/graphics_banks.
; bank.json preserves each stream boundary and compression topology, so the
; indexed pixels rebuild the exact encoded bytes without reading the ROM.
; Byte-token map streams use the shared scene_maps source; their command-list
; RAM destinations prove the record types and exact token recipes rebuild them.
; @module ancient_ruins_opening_and_underground_mine_tile_and_map_resources $090430 $09420E
; @developer_asset assets/source/scene_maps/maps.json $090430 $09048E
; @developer_asset assets/source/graphics_banks/ancient_ruins_opening_and_underground_mine_tile_and_map_resources/bank.json $09048E $090F86
; @developer_asset assets/source/graphics_banks/ancient_ruins_opening_and_underground_mine_tile_and_map_resources/bank.json $090F86 $091FFC
; @developer_asset assets/source/graphics_banks/ancient_ruins_opening_and_underground_mine_tile_and_map_resources/bank.json $091FFC $092F38
; @developer_asset assets/source/graphics_banks/ancient_ruins_opening_and_underground_mine_tile_and_map_resources/bank.json $092F38 $093942
; @developer_asset assets/source/scene_maps/maps.json $093942 $09420D

	phase	$090430

; @region structured_data ancient_ruins_opening_forest_collision_attribute_byte_stream $090430 $09048E
; $005C payload bytes decode to 768.
; Loaded at $FFFF7800: collision attributes indexed by low tile index.
SharedAncientRuinsOpeningForest_CollisionAttributes:
	binclude	"../../../assets/generated/scene_maps/ancient_ruins_opening_forest_collision_attribute_byte_stream.bin",$000000,$00005E

; @region graphics underground_mine_professor_tiles_vram0000 $09048E $090F86
; 256 tiles, 8192 packed bytes, from a $FF count byte and 2807 bitstream bytes.
SharedUndergroundMineProfessor_Tiles_VRAM0000:
	binclude	"../../../assets/generated/graphics_banks/ancient_ruins_opening_and_underground_mine_tile_and_map_resources/underground_mine_professor_tiles_vram0000.bin",$000000,$000AF8

; @region graphics underground_mine_professor_tiles_vram2000 $090F86 $091FFC
; 256 tiles, 8192 packed bytes, from a $FF count byte and 4213 bitstream bytes.
SharedUndergroundMineProfessor_Tiles_VRAM2000:
	binclude	"../../../assets/generated/graphics_banks/ancient_ruins_opening_and_underground_mine_tile_and_map_resources/underground_mine_professor_tiles_vram2000.bin",$000000,$001076

; @region graphics underground_mine_professor_tiles_vram4000 $091FFC $092F38
; 256 tiles, 8192 packed bytes, from a $FF count byte and 3899 bitstream bytes.
SharedUndergroundMineProfessor_Tiles_VRAM4000:
	binclude	"../../../assets/generated/graphics_banks/ancient_ruins_opening_and_underground_mine_tile_and_map_resources/underground_mine_professor_tiles_vram4000.bin",$000000,$000F3C

; @region graphics underground_mine_late_tiles_vram2b00 $092F38 $093942
; 140 tiles, 4480 packed bytes, from a $8B count byte and 2569 bitstream bytes.
UndergroundMine_LateTiles_VRAM2B00:
	binclude	"../../../assets/generated/graphics_banks/ancient_ruins_opening_and_underground_mine_tile_and_map_resources/underground_mine_late_tiles_vram2b00.bin",$000000,$000A0A

; @region structured_data underground_mine_professor_foreground_metatile_byte_stream $093942 $09420D
; $08C9 payload bytes decode to 4608.
; Loaded at $FFFF4000: 4x4 records of big-endian VDP tile-attribute words.
SharedUndergroundMineProfessor_ForegroundMetatiles:
	binclude	"../../../assets/generated/scene_maps/underground_mine_professor_foreground_metatile_byte_stream.bin",$000000,$0008CB

; @region padding compressed_stream_alignment_09420D $09420D $09420E
CompressedStreamAlignment_AncientRuinsOpeningAndUndergroundMineTileAndMapResources_01:
	dc.b	$FF	; align the following resource to an even ROM address

	dephase
