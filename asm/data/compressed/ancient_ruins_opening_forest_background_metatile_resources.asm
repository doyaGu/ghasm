; 1 byte-token stream stored back to back at $08F314-$08FDC4.
;
; Command-list destinations type the decoded bytes through the shared map
; compositor: 4x4 metatiles, 8x8 chunks, 32-column coarse rows, or collision
; attributes indexed by tile. The editable records live in scene_maps/maps.json;
; compression.json preserves the exact original token topology.
; @module ancient_ruins_opening_forest_background_metatile_resources $08F314 $08FDC4
; @developer_asset assets/source/scene_maps/maps.json $08F314 $08FDC4

	phase	$08F314

; @region structured_data ancient_ruins_opening_forest_background_metatile_byte_stream $08F314 $08FDC4
; $0AAE payload bytes decode to 4096.
; Loaded at $FFFF3000: 4x4 records of big-endian VDP tile-attribute words.
SharedAncientRuinsOpeningForest_BackgroundMetatiles:
	binclude	"../../../assets/generated/scene_maps/ancient_ruins_opening_forest_background_metatile_byte_stream.bin",$000000,$000AB0

	dephase
