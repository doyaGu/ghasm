; 1 tile bitstream and 2 byte-token streams stored back to back at $08C19A-$08F313.
;
; Tile graphics are authored in the module atlas under assets/source/graphics_banks.
; bank.json preserves each stream boundary and compression topology, so the
; indexed pixels rebuild the exact encoded bytes without reading the ROM.
; Byte-token map streams use the shared scene_maps source; their command-list
; RAM destinations prove the record types and exact token recipes rebuild them.
; @module ancient_ruins_warped_and_opening_forest_resources $08C19A $08F314
; @developer_asset assets/source/graphics_banks/ancient_ruins_warped_and_opening_forest_resources/bank.json $08C19A $08D45E
; @developer_asset assets/source/scene_maps/maps.json $08D45E $08E0F0
; @developer_asset assets/source/scene_maps/maps.json $08E0F0 $08F313

	phase	$08C19A

; @region graphics ancient_ruins_warped_area_tiles_vram0e40 $08C19A $08D45E
; 193 tiles, 6176 packed bytes, from a $C0 count byte and 4803 bitstream bytes.
AncientRuins_WarpedAreaTiles_VRAM0E40:
	binclude	"../../../assets/generated/graphics_banks/ancient_ruins_warped_and_opening_forest_resources/ancient_ruins_warped_area_tiles_vram0e40.bin",$000000,$0012C4

; @region structured_data shared_ancient_ruins_opening_forest_foreground_metatile_byte_stream $08D45E $08E0F0
; $0C90 payload bytes decode to 7264.
; Loaded at $FFFF4000: 4x4 records of big-endian VDP tile-attribute words.
SharedAncientRuinsOpeningForest_ForegroundMetatiles:
	binclude	"../../../assets/generated/scene_maps/shared_ancient_ruins_opening_forest_foreground_metatile_byte_stream.bin",$000000,$000C92

; @region structured_data ancient_ruins_warped_foreground_metatile_byte_stream $08E0F0 $08F313
; $1221 payload bytes decode to 8192.
; Loaded at $FFFF4000: 4x4 records of big-endian VDP tile-attribute words.
AncientRuins_WarpedForegroundMetatiles:
	binclude	"../../../assets/generated/scene_maps/ancient_ruins_warped_foreground_metatile_byte_stream.bin",$000000,$001223

; @region padding compressed_stream_alignment_08F313 $08F313 $08F314
CompressedStreamAlignment_AncientRuinsWarpedAndOpeningForestResources_01:
	dc.b	$FF	; align the following resource to an even ROM address

	dephase
