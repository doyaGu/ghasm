; 1 byte-token stream stored back to back at $0A9B38-$0A9B67.
;
; Command-list destinations type the decoded bytes through the shared map
; compositor: 4x4 metatiles, 8x8 chunks, 32-column coarse rows, or collision
; attributes indexed by tile. The editable records live in scene_maps/maps.json;
; compression.json preserves the exact original token topology.
; @module dice_palace_arena_set2_collision_attribute_resources $0A9B38 $0A9B68
; @developer_asset assets/source/scene_maps/maps.json $0A9B38 $0A9B67

	phase	$0A9B38

; @region structured_data dice_palace_arena_set2_collision_attribute_byte_stream $0A9B38 $0A9B67
; $002D payload bytes decode to 768.
; Loaded at $FFFF7800: collision attributes indexed by low tile index.
DicePalace_ArenaSet2_CollisionAttributes:
	binclude	"../../../assets/generated/scene_maps/dice_palace_arena_set2_collision_attribute_byte_stream.bin",$000000,$00002F

; @region padding compressed_stream_alignment_0A9B67 $0A9B67 $0A9B68
CompressedStreamAlignment_DicePalaceArenaSet2CollisionAttributeResources_01:
	dc.b	$FF	; align the following resource to an even ROM address

	dephase
