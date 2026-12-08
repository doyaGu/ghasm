; 5 byte-token streams stored back to back at $0BB942-$0BBB0C.
;
; Command-list destinations type the decoded bytes through the shared map
; compositor: 4x4 metatiles, 8x8 chunks, 32-column coarse rows, or collision
; attributes indexed by tile. The editable records live in scene_maps/maps.json;
; compression.json preserves the exact original token topology.
; @module final_stage_map_layout_and_collision_resources $0BB942 $0BBB0C
; @developer_asset assets/source/scene_maps/maps.json $0BB942 $0BBA22
; @developer_asset assets/source/scene_maps/maps.json $0BBA22 $0BBA58
; @developer_asset assets/source/scene_maps/maps.json $0BBA58 $0BBA68
; @developer_asset assets/source/scene_maps/maps.json $0BBA68 $0BBADE
; @developer_asset assets/source/scene_maps/maps.json $0BBADE $0BBB0C

	phase	$0BB942

; @region structured_data final_stage_background_chunk_byte_stream $0BB942 $0BBA22
; $00DE payload bytes decode to 384.
; Loaded at $FFFF6800: 8x8 records of byte-sized metatile indices.
FinalStage_BackgroundChunks:
	binclude	"../../../assets/generated/scene_maps/final_stage_background_chunk_byte_stream.bin",$000000,$0000E0

; @region structured_data final_stage_foreground_layout_byte_stream $0BBA22 $0BBA58
; $0034 payload bytes decode to 192.
; Loaded at $FFFF7000: 32-column rows of chunk indices.
FinalStage_ForegroundLayout:
	binclude	"../../../assets/generated/scene_maps/final_stage_foreground_layout_byte_stream.bin",$000000,$000036

; @region structured_data final_stage_background_layout_byte_stream $0BBA58 $0BBA68
; $000E payload bytes decode to 96.
; Loaded at $FFFF7400: 32-column rows of chunk indices.
FinalStage_BackgroundLayout:
	binclude	"../../../assets/generated/scene_maps/final_stage_background_layout_byte_stream.bin",$000000,$000010

; @region structured_data final_stage_default_collision_attribute_byte_stream $0BBA68 $0BBADE
; $0074 payload bytes decode to 768.
; Loaded at $FFFF7800: collision attributes indexed by low tile index.
FinalStage_DefaultCollisionAttributes:
	binclude	"../../../assets/generated/scene_maps/final_stage_default_collision_attribute_byte_stream.bin",$000000,$000076

; @region structured_data final_stage_arena_collision_attribute_byte_stream $0BBADE $0BBB0C
; $002C payload bytes decode to 768.
; Loaded at $FFFF7800: collision attributes indexed by low tile index.
FinalStage_ArenaCollisionAttributes:
	binclude	"../../../assets/generated/scene_maps/final_stage_arena_collision_attribute_byte_stream.bin",$000000,$00002E

	dephase
