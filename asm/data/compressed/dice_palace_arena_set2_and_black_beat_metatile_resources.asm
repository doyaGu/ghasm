; 2 byte-token streams stored back to back at $0A8A02-$0A9271.
;
; Command-list destinations type the decoded bytes through the shared map
; compositor: 4x4 metatiles, 8x8 chunks, 32-column coarse rows, or collision
; attributes indexed by tile. The editable records live in scene_maps/maps.json;
; compression.json preserves the exact original token topology.
; @module dice_palace_arena_set2_and_black_beat_metatile_resources $0A8A02 $0A9272
; @developer_asset assets/source/scene_maps/maps.json $0A8A02 $0A8E0C
; @developer_asset assets/source/scene_maps/maps.json $0A8E0C $0A9271

	phase	$0A8A02

; @region structured_data dice_palace_arena_set2_metatile_byte_stream $0A8A02 $0A8E0C
; $0408 payload bytes decode to 2784.
; Loaded at $FFFF4300: 4x4 records of big-endian VDP tile-attribute words.
DicePalace_ArenaSet2_Metatiles:
	binclude	"../../../assets/generated/scene_maps/dice_palace_arena_set2_metatile_byte_stream.bin",$000000,$00040A

; @region structured_data dice_palace_black_beat_metatile_byte_stream $0A8E0C $0A9271
; $0463 payload bytes decode to 1888.
; Loaded at $FFFF4300: 4x4 records of big-endian VDP tile-attribute words.
DicePalace_BlackBeatMetatiles:
	binclude	"../../../assets/generated/scene_maps/dice_palace_black_beat_metatile_byte_stream.bin",$000000,$000465

; @region padding compressed_stream_alignment_0A9271 $0A9271 $0A9272
CompressedStreamAlignment_DicePalaceArenaSet2AndBlackBeatMetatileResources_01:
	dc.b	$FF	; align the following resource to an even ROM address

	dephase
