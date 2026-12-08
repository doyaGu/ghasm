; 3 byte-token streams stored back to back at $08FF90-$09041B.
;
; Command-list destinations type the decoded bytes through the shared map
; compositor: 4x4 metatiles, 8x8 chunks, 32-column coarse rows, or collision
; attributes indexed by tile. The editable records live in scene_maps/maps.json;
; compression.json preserves the exact original token topology.
; @module ancient_ruins_opening_forest_chunk_layout_resources $08FF90 $09041C
; @developer_asset assets/source/scene_maps/maps.json $08FF90 $090306
; @developer_asset assets/source/scene_maps/maps.json $090306 $0903CC
; @developer_asset assets/source/scene_maps/maps.json $0903CC $09041B

	phase	$08FF90

; @region structured_data ancient_ruins_opening_forest_foreground_chunk_byte_stream $08FF90 $090306
; $0374 payload bytes decode to 2048.
; Loaded at $FFFF6000: 8x8 records of byte-sized metatile indices.
SharedAncientRuinsOpeningForest_ForegroundChunks:
	binclude	"../../../assets/generated/scene_maps/ancient_ruins_opening_forest_foreground_chunk_byte_stream.bin",$000000,$000376

; @region structured_data ancient_ruins_opening_forest_background_chunk_byte_stream $090306 $0903CC
; $00C4 payload bytes decode to 384.
; Loaded at $FFFF6800: 8x8 records of byte-sized metatile indices.
SharedAncientRuinsOpeningForest_BackgroundChunks:
	binclude	"../../../assets/generated/scene_maps/ancient_ruins_opening_forest_background_chunk_byte_stream.bin",$000000,$0000C6

; @region structured_data ancient_ruins_opening_forest_foreground_layout_byte_stream $0903CC $09041B
; $004D payload bytes decode to 320.
; Loaded at $FFFF7000: 32-column rows of chunk indices.
SharedAncientRuinsOpeningForest_ForegroundLayout:
	binclude	"../../../assets/generated/scene_maps/ancient_ruins_opening_forest_foreground_layout_byte_stream.bin",$000000,$00004F

; @region padding compressed_stream_alignment_09041B $09041B $09041C
CompressedStreamAlignment_AncientRuinsOpeningForestChunkLayoutResources_01:
	dc.b	$FF	; align the following resource to an even ROM address

	dephase
