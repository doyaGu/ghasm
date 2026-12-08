; 1 byte-token stream stored back to back at $094710-$09471D.
;
; Command-list destinations type the decoded bytes through the shared map
; compositor: 4x4 metatiles, 8x8 chunks, 32-column coarse rows, or collision
; attributes indexed by tile. The editable records live in scene_maps/maps.json;
; compression.json preserves the exact original token topology.
; @module underground_mine_professor_background_layout_resources $094710 $09471E
; @developer_asset assets/source/scene_maps/maps.json $094710 $09471D

	phase	$094710

; @region structured_data underground_mine_professor_background_layout_byte_stream $094710 $09471D
; $000B payload bytes decode to 128.
; Loaded at $FFFF7400: 32-column rows of chunk indices.
SharedUndergroundMineProfessor_BackgroundLayout:
	binclude	"../../../assets/generated/scene_maps/underground_mine_professor_background_layout_byte_stream.bin",$000000,$00000D

; @region padding compressed_stream_alignment_09471D $09471D $09471E
CompressedStreamAlignment_UndergroundMineProfessorBackgroundLayoutResources_01:
	dc.b	$FF	; align the following resource to an even ROM address

	dephase
