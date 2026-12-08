; 1 byte-token stream stored back to back at $0A792E-$0A794D.
;
; Command-list destinations type the decoded bytes through the shared map
; compositor: 4x4 metatiles, 8x8 chunks, 32-column coarse rows, or collision
; attributes indexed by tile. The editable records live in scene_maps/maps.json;
; compression.json preserves the exact original token topology.
; @module dice_palace_board_foreground_layout_resources $0A792E $0A794E
; @developer_asset assets/source/scene_maps/maps.json $0A792E $0A794D

	phase	$0A792E

; @region structured_data dice_palace_board_foreground_layout_byte_stream $0A792E $0A794D
; $001D payload bytes decode to 128.
; Loaded at $FFFF7000: 32-column rows of chunk indices.
DicePalace_BoardForegroundLayout:
	binclude	"../../../assets/generated/scene_maps/dice_palace_board_foreground_layout_byte_stream.bin",$000000,$00001F

; @region padding compressed_stream_alignment_0A794D $0A794D $0A794E
CompressedStreamAlignment_DicePalaceBoardForegroundLayoutResources_01:
	dc.b	$FF	; align the following resource to an even ROM address

	dephase
