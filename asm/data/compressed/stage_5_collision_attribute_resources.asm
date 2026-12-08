; 1 byte-token stream stored back to back at $0ADA7E-$0ADAC1.
;
; Command-list destinations type the decoded bytes through the shared map
; compositor: 4x4 metatiles, 8x8 chunks, 32-column coarse rows, or collision
; attributes indexed by tile. The editable records live in scene_maps/maps.json;
; compression.json preserves the exact original token topology.
; @module stage_5_collision_attribute_resources $0ADA7E $0ADAC2
; @developer_asset assets/source/scene_maps/maps.json $0ADA7E $0ADAC1

	phase	$0ADA7E

; @region structured_data stage_5_collision_attribute_byte_stream $0ADA7E $0ADAC1
; $0041 payload bytes decode to 768.
; Loaded at $FFFF7800: collision attributes indexed by low tile index.
Stage5_CollisionAttributes:
	binclude	"../../../assets/generated/scene_maps/stage_5_collision_attribute_byte_stream.bin",$000000,$000043

; @region padding compressed_stream_alignment_0ADAC1 $0ADAC1 $0ADAC2
CompressedStreamAlignment_Stage5CollisionAttributeResources_01:
	dc.b	$FF	; align the following resource to an even ROM address

	dephase
