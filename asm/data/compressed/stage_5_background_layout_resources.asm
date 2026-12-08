; 1 byte-token stream stored back to back at $0ADA56-$0ADA7D.
;
; Command-list destinations type the decoded bytes through the shared map
; compositor: 4x4 metatiles, 8x8 chunks, 32-column coarse rows, or collision
; attributes indexed by tile. The editable records live in scene_maps/maps.json;
; compression.json preserves the exact original token topology.
; @module stage_5_background_layout_resources $0ADA56 $0ADA7E
; @developer_asset assets/source/scene_maps/maps.json $0ADA56 $0ADA7D

	phase	$0ADA56

; @region structured_data stage_5_background_layout_byte_stream $0ADA56 $0ADA7D
; $0025 payload bytes decode to 512.
; Loaded at $FFFF7400: 32-column rows of chunk indices.
Stage5_BackgroundLayout:
	binclude	"../../../assets/generated/scene_maps/stage_5_background_layout_byte_stream.bin",$000000,$000027

; @region padding compressed_stream_alignment_0ADA7D $0ADA7D $0ADA7E
CompressedStreamAlignment_Stage5BackgroundLayoutResources_01:
	dc.b	$FF	; align the following resource to an even ROM address

	dephase
