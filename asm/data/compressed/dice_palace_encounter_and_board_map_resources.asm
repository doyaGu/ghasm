; 5 byte-token streams stored back to back at $0A9672-$0A9A95.
;
; Command-list destinations type the decoded bytes through the shared map
; compositor: 4x4 metatiles, 8x8 chunks, 32-column coarse rows, or collision
; attributes indexed by tile. The editable records live in scene_maps/maps.json;
; compression.json preserves the exact original token topology.
; @module dice_palace_encounter_and_board_map_resources $0A9672 $0A9A96
; @developer_asset assets/source/scene_maps/maps.json $0A9672 $0A99AC
; @developer_asset assets/source/scene_maps/maps.json $0A99AC $0A99FA
; @developer_asset assets/source/scene_maps/maps.json $0A99FA $0A9A1A
; @developer_asset assets/source/scene_maps/maps.json $0A9A1A $0A9A2A
; @developer_asset assets/source/scene_maps/maps.json $0A9A2A $0A9A95

	phase	$0A9672

; @region structured_data shared_dice_palace_encounter_interior_foreground_chunk_byte_stream $0A9672 $0A99AC
; $0338 payload bytes decode to 1600.
; Loaded at $FFFF6000: 8x8 records of byte-sized metatile indices.
SharedDicePalaceEncounterInterior_ForegroundChunks:
	binclude	"../../../assets/generated/scene_maps/shared_dice_palace_encounter_interior_foreground_chunk_byte_stream.bin",$000000,$00033A

; @region structured_data shared_dice_palace_board_interior_background_chunk_byte_stream $0A99AC $0A99FA
; $004C payload bytes decode to 384.
; Loaded at $FFFF6800: 8x8 records of byte-sized metatile indices.
SharedDicePalaceBoardInterior_BackgroundChunks:
	binclude	"../../../assets/generated/scene_maps/shared_dice_palace_board_interior_background_chunk_byte_stream.bin",$000000,$00004E

; @region structured_data shared_dice_palace_board_interior_foreground_layout_byte_stream $0A99FA $0A9A1A
; $001E payload bytes decode to 96.
; Loaded at $FFFF7000: 32-column rows of chunk indices.
SharedDicePalaceBoardInterior_ForegroundLayout:
	binclude	"../../../assets/generated/scene_maps/shared_dice_palace_board_interior_foreground_layout_byte_stream.bin",$000000,$000020

; @region structured_data shared_dice_palace_board_interior_background_layout_byte_stream $0A9A1A $0A9A2A
; $000E payload bytes decode to 96.
; Loaded at $FFFF7400: 32-column rows of chunk indices.
SharedDicePalaceBoardInterior_BackgroundLayout:
	binclude	"../../../assets/generated/scene_maps/shared_dice_palace_board_interior_background_layout_byte_stream.bin",$000000,$000010

; @region structured_data dice_palace_board_collision_attribute_byte_stream $0A9A2A $0A9A95
; $0069 payload bytes decode to 768.
; Loaded at $FFFF7800: collision attributes indexed by low tile index.
DicePalace_BoardCollisionAttributes:
	binclude	"../../../assets/generated/scene_maps/dice_palace_board_collision_attribute_byte_stream.bin",$000000,$00006B

; @region padding compressed_stream_alignment_0A9A95 $0A9A95 $0A9A96
CompressedStreamAlignment_DicePalaceEncounterAndBoardMapResources_01:
	dc.b	$FF	; align the following resource to an even ROM address

	dephase
