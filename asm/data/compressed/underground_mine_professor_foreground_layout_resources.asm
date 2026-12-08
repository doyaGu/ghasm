; 1 byte-token stream stored back to back at $0946B2-$09470F.
;
; Command-list destinations type the decoded bytes through the shared map
; compositor: 4x4 metatiles, 8x8 chunks, 32-column coarse rows, or collision
; attributes indexed by tile. The editable records live in scene_maps/maps.json;
; compression.json preserves the exact original token topology.
; @module underground_mine_professor_foreground_layout_resources $0946B2 $094710
; @developer_asset assets/source/scene_maps/maps.json $0946B2 $09470F

	phase	$0946B2

; @region structured_data underground_mine_professor_foreground_layout_byte_stream $0946B2 $09470F
; $005B payload bytes decode to 480.
; Loaded at $FFFF7000: 32-column rows of chunk indices.
SharedUndergroundMineProfessor_ForegroundLayout:
	binclude	"../../../assets/generated/scene_maps/underground_mine_professor_foreground_layout_byte_stream.bin",$000000,$00005D

; @region padding compressed_stream_alignment_09470F $09470F $094710
CompressedStreamAlignment_UndergroundMineProfessorForegroundLayoutResources_01:
	dc.b	$FF	; align the following resource to an even ROM address

	dephase
