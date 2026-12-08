; 1 byte-token stream stored back to back at $0A794E-$0A7959.
;
; Command-list destinations type the decoded bytes through the shared map
; compositor: 4x4 metatiles, 8x8 chunks, 32-column coarse rows, or collision
; attributes indexed by tile. The editable records live in scene_maps/maps.json;
; compression.json preserves the exact original token topology.
; @module dice_palace_board_background_layout_resources $0A794E $0A795A
; @developer_asset assets/source/scene_maps/maps.json $0A794E $0A7959

	phase	$0A794E

; @region structured_data dice_palace_board_background_layout_byte_stream $0A794E $0A7959
; $0009 payload bytes decode to 128.
; Loaded at $FFFF7400: 32-column rows of chunk indices.
DicePalace_BoardBackgroundLayout:
	binclude	"../../../assets/generated/scene_maps/dice_palace_board_background_layout_byte_stream.bin",$000000,$00000B

; @region padding compressed_stream_alignment_0A7959 $0A7959 $0A795A
CompressedStreamAlignment_DicePalaceBoardBackgroundLayoutResources_01:
	dc.b	$FF	; align the following resource to an even ROM address

	dephase
