; 1 byte-token stream stored back to back at $09471E-$094757.
;
; Command-list destinations type the decoded bytes through the shared map
; compositor: 4x4 metatiles, 8x8 chunks, 32-column coarse rows, or collision
; attributes indexed by tile. The editable records live in scene_maps/maps.json;
; compression.json preserves the exact original token topology.
; @module underground_mine_professor_collision_resources $09471E $094758
; @developer_asset assets/source/scene_maps/maps.json $09471E $094757

	phase	$09471E

; @region structured_data underground_mine_professor_collision_attribute_byte_stream $09471E $094757
; $0037 payload bytes decode to 768.
; Loaded at $FFFF7800: collision attributes indexed by low tile index.
SharedUndergroundMineProfessor_CollisionAttributes:
	binclude	"../../../assets/generated/scene_maps/underground_mine_professor_collision_attribute_byte_stream.bin",$000000,$000039

; @region padding compressed_stream_alignment_094757 $094757 $094758
CompressedStreamAlignment_UndergroundMineProfessorCollisionResources_01:
	dc.b	$FF	; align the following resource to an even ROM address

	dephase
