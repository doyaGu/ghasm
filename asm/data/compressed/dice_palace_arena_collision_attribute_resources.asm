; 2 byte-token streams stored back to back at $0A9A96-$0A9B37.
;
; Command-list destinations type the decoded bytes through the shared map
; compositor: 4x4 metatiles, 8x8 chunks, 32-column coarse rows, or collision
; attributes indexed by tile. The editable records live in scene_maps/maps.json;
; compression.json preserves the exact original token topology.
; @module dice_palace_arena_collision_attribute_resources $0A9A96 $0A9B38
; @developer_asset assets/source/scene_maps/maps.json $0A9A96 $0A9ADC
; @developer_asset assets/source/scene_maps/maps.json $0A9ADC $0A9B37

	phase	$0A9A96

; @region structured_data shared_dice_palace_arena_interior_collision_attribute_byte_stream $0A9A96 $0A9ADC
; $0044 payload bytes decode to 768.
; Loaded at $FFFF7800: collision attributes indexed by low tile index.
SharedDicePalaceArenaInterior_CollisionAttributes:
	binclude	"../../../assets/generated/scene_maps/shared_dice_palace_arena_interior_collision_attribute_byte_stream.bin",$000000,$000046

; @region structured_data dice_palace_arena_set1_collision_attribute_byte_stream $0A9ADC $0A9B37
; $0059 payload bytes decode to 768.
; Loaded at $FFFF7800: collision attributes indexed by low tile index.
DicePalace_ArenaSet1_CollisionAttributes:
	binclude	"../../../assets/generated/scene_maps/dice_palace_arena_set1_collision_attribute_byte_stream.bin",$000000,$00005B

; @region padding compressed_stream_alignment_0A9B37 $0A9B37 $0A9B38
CompressedStreamAlignment_DicePalaceArenaCollisionAttributeResources_01:
	dc.b	$FF	; align the following resource to an even ROM address

	dephase
