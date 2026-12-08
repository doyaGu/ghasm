; 1 byte-token stream stored back to back at $0ADA24-$0ADA55.
;
; Command-list destinations type the decoded bytes through the shared map
; compositor: 4x4 metatiles, 8x8 chunks, 32-column coarse rows, or collision
; attributes indexed by tile. The editable records live in scene_maps/maps.json;
; compression.json preserves the exact original token topology.
; @module stage_5_foreground_layout_resources $0ADA24 $0ADA56
; @developer_asset assets/source/scene_maps/maps.json $0ADA24 $0ADA55

	phase	$0ADA24

; @region structured_data stage_5_foreground_layout_byte_stream $0ADA24 $0ADA55
; $002F payload bytes decode to 160.
; Loaded at $FFFF7000: 32-column rows of chunk indices.
Stage5_ForegroundLayout:
	binclude	"../../../assets/generated/scene_maps/stage_5_foreground_layout_byte_stream.bin",$000000,$000031

; @region padding compressed_stream_alignment_0ADA55 $0ADA55 $0ADA56
CompressedStreamAlignment_Stage5ForegroundLayoutResources_01:
	dc.b	$FF	; align the following resource to an even ROM address

	dephase
