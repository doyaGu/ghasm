; 10 tile bitstreams and 1 byte-token stream stored back to back at $0ADAC2-$0B342F.
;
; Tile graphics are authored in the module atlas under assets/source/graphics_banks.
; bank.json preserves each stream boundary and compression topology, so the
; indexed pixels rebuild the exact encoded bytes without reading the ROM.
; Byte-token map streams use the shared scene_maps source; their command-list
; RAM destinations prove the record types and exact token recipes rebuild them.
; @module spaceflight_stage5_ground_foreground_tile_and_metatile_resources $0ADAC2 $0B3430
; @developer_asset assets/source/graphics_banks/spaceflight_stage5_ground_foreground_tile_and_metatile_resources/bank.json $0ADAC2 $0AE61C
; @developer_asset assets/source/graphics_banks/spaceflight_stage5_ground_foreground_tile_and_metatile_resources/bank.json $0AE61C $0AF656
; @developer_asset assets/source/graphics_banks/spaceflight_stage5_ground_foreground_tile_and_metatile_resources/bank.json $0AF656 $0AFEA4
; @developer_asset assets/source/graphics_banks/spaceflight_stage5_ground_foreground_tile_and_metatile_resources/bank.json $0AFEA4 $0B0B9C
; @developer_asset assets/source/graphics_banks/spaceflight_stage5_ground_foreground_tile_and_metatile_resources/bank.json $0B0B9C $0B0E3A
; @developer_asset assets/source/graphics_banks/spaceflight_stage5_ground_foreground_tile_and_metatile_resources/bank.json $0B0E3A $0B1678
; @developer_asset assets/source/graphics_banks/spaceflight_stage5_ground_foreground_tile_and_metatile_resources/bank.json $0B1678 $0B1690
; @developer_asset assets/source/graphics_banks/spaceflight_stage5_ground_foreground_tile_and_metatile_resources/bank.json $0B1690 $0B209A
; @developer_asset assets/source/graphics_banks/spaceflight_stage5_ground_foreground_tile_and_metatile_resources/bank.json $0B209A $0B2648
; @developer_asset assets/source/graphics_banks/spaceflight_stage5_ground_foreground_tile_and_metatile_resources/bank.json $0B2648 $0B2EE8
; @developer_asset assets/source/scene_maps/maps.json $0B2EE8 $0B342F

	phase	$0ADAC2

; @region graphics spaceflight_ground_section_tiles_vram0000 $0ADAC2 $0AE61C
; 256 tiles, 8192 packed bytes, from a $FF count byte and 2905 bitstream bytes.
Spaceflight_GroundSection_Tiles_VRAM0000:
	binclude	"../../../assets/generated/graphics_banks/spaceflight_stage5_ground_foreground_tile_and_metatile_resources/spaceflight_ground_section_tiles_vram0000.bin",$000000,$000B5A

; @region graphics spaceflight_ground_section_tiles_vram2000 $0AE61C $0AF656
; 256 tiles, 8192 packed bytes, from a $FF count byte and 4153 bitstream bytes.
Spaceflight_GroundSection_Tiles_VRAM2000:
	binclude	"../../../assets/generated/graphics_banks/spaceflight_stage5_ground_foreground_tile_and_metatile_resources/spaceflight_ground_section_tiles_vram2000.bin",$000000,$00103A

; @region graphics spaceflight_ground_section_tiles_vram4000 $0AF656 $0AFEA4
; 214 tiles, 6848 packed bytes, from a $D5 count byte and 2125 bitstream bytes.
Spaceflight_GroundSection_Tiles_VRAM4000:
	binclude	"../../../assets/generated/graphics_banks/spaceflight_stage5_ground_foreground_tile_and_metatile_resources/spaceflight_ground_section_tiles_vram4000.bin",$000000,$00084E

; @region graphics shared_stage5_spaceflight_foreground_tiles_0011_tile_stream $0AFEA4 $0B0B9C
; 256 tiles, 8192 packed bytes, from a $FF count byte and 3319 bitstream bytes.
; Shared by Stage $10 and $14; Stage $14 loads it as foreground tiles
; $0011-$0110.
SharedStage5Spaceflight_ForegroundTileRange_0011_0110:
	binclude	"../../../assets/generated/graphics_banks/spaceflight_stage5_ground_foreground_tile_and_metatile_resources/shared_stage5_spaceflight_foreground_tiles_0011_tile_stream.bin",$000000,$000CF8

; @region graphics shared_stage5_spaceflight_foreground_tiles_0111_tile_stream $0B0B9C $0B0E3A
; 53 tiles, 1696 packed bytes, from a $34 count byte and 669 bitstream bytes.
; Shared by Stage $10 and $14; Stage $14 loads it as foreground tiles
; $0111-$0145.
SharedStage5Spaceflight_ForegroundTileRange_0111_0145:
	binclude	"../../../assets/generated/graphics_banks/spaceflight_stage5_ground_foreground_tile_and_metatile_resources/shared_stage5_spaceflight_foreground_tiles_0111_tile_stream.bin",$000000,$00029E

; @region graphics shared_stage5_spaceflight_foreground_tiles_01f2_tile_stream $0B0E3A $0B1678
; 163 tiles, 5216 packed bytes, from a $A2 count byte and 2109 bitstream bytes.
; Shared by Stage $10 and $14; Stage $14 loads it as foreground Set A tiles
; $01F2-$0294.
SharedStage5Spaceflight_ForegroundTileRange_01F2_0294:
	binclude	"../../../assets/generated/graphics_banks/spaceflight_stage5_ground_foreground_tile_and_metatile_resources/shared_stage5_spaceflight_foreground_tiles_01f2_tile_stream.bin",$000000,$00083E

; @region graphics stage5_alternate_area_tiles_vram5e60 $0B1678 $0B1690
; 2 tiles, 64 packed bytes, from a $01 count byte and 23 bitstream bytes.
Stage5_AlternateArea_Tiles_VRAM5E60:
	binclude	"../../../assets/generated/graphics_banks/spaceflight_stage5_ground_foreground_tile_and_metatile_resources/stage5_alternate_area_tiles_vram5e60.bin",$000000,$000018

; @region graphics spaceflight_foreground_tiles_0146_tile_stream $0B1690 $0B209A
; 172 tiles, 5504 packed bytes, from a $AB count byte and 2569 bitstream bytes.
; Stage $14 foreground tiles $0146-$01F1.
Spaceflight_ForegroundTileRange_0146_01F1:
	binclude	"../../../assets/generated/graphics_banks/spaceflight_stage5_ground_foreground_tile_and_metatile_resources/spaceflight_foreground_tiles_0146_tile_stream.bin",$000000,$000A0A

; @region graphics spaceflight_foreground_set_a_tiles_0295_tile_stream $0B209A $0B2648
; 104 tiles, 3328 packed bytes, from a $67 count byte and 1453 bitstream bytes.
; Stage $14 foreground Set A tiles $0295-$02FC.
Spaceflight_ForegroundSetA_TileRange_0295_02FC:
	binclude	"../../../assets/generated/graphics_banks/spaceflight_stage5_ground_foreground_tile_and_metatile_resources/spaceflight_foreground_set_a_tiles_0295_tile_stream.bin",$000000,$0005AE

; @region graphics spaceflight_foreground_set_b_tiles_01f2_tile_stream $0B2648 $0B2EE8
; 161 tiles, 5152 packed bytes, from a $A0 count byte and 2207 bitstream bytes.
; Stage $14 foreground Set B replacement tiles $01F2-$0292.
Spaceflight_ForegroundSetB_TileRange_01F2_0292:
	binclude	"../../../assets/generated/graphics_banks/spaceflight_stage5_ground_foreground_tile_and_metatile_resources/spaceflight_foreground_set_b_tiles_01f2_tile_stream.bin",$000000,$0008A0

; @region structured_data spaceflight_ground_section_foreground_metatile_byte_stream $0B2EE8 $0B342F
; $0545 payload bytes decode to 2560.
; Loaded at $FFFF4000: 4x4 records of big-endian VDP tile-attribute words.
Spaceflight_GroundSection_ForegroundMetatiles:
	binclude	"../../../assets/generated/scene_maps/spaceflight_ground_section_foreground_metatile_byte_stream.bin",$000000,$000547

; @region padding compressed_stream_alignment_0B342F $0B342F $0B3430
CompressedStreamAlignment_SpaceflightStage5GroundForegroundTileAndMetatileResources_01:
	dc.b	$FF	; align the following resource to an even ROM address

	dephase
