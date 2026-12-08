; 1 byte-token stream stored back to back at $09041C-$09042F.
;
; Command-list destinations type the decoded bytes through the shared map
; compositor: 4x4 metatiles, 8x8 chunks, 32-column coarse rows, or collision
; attributes indexed by tile. The editable records live in scene_maps/maps.json;
; compression.json preserves the exact original token topology.
; @module ancient_ruins_opening_forest_background_layout_resources $09041C $090430
; @developer_asset assets/source/scene_maps/maps.json $09041C $09042F

	phase	$09041C

; @region structured_data ancient_ruins_opening_forest_background_layout_byte_stream $09041C $09042F
; $0011 payload bytes decode to 160.
; Loaded at $FFFF7400: 32-column rows of chunk indices.
SharedAncientRuinsOpeningForest_BackgroundLayout:
	binclude	"../../../assets/generated/scene_maps/ancient_ruins_opening_forest_background_layout_byte_stream.bin",$000000,$000013

; @region padding compressed_stream_alignment_09042F $09042F $090430
CompressedStreamAlignment_AncientRuinsOpeningForestBackgroundLayoutResources_01:
	dc.b	$FF	; align the following resource to an even ROM address

	dephase
