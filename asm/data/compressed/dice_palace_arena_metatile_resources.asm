; 2 byte-token streams stored back to back at $0A795A-$0A8A01.
;
; Command-list destinations type the decoded bytes through the shared map
; compositor: 4x4 metatiles, 8x8 chunks, 32-column coarse rows, or collision
; attributes indexed by tile. The editable records live in scene_maps/maps.json;
; compression.json preserves the exact original token topology.
; @module dice_palace_arena_metatile_resources $0A795A $0A8A02
; @developer_asset assets/source/scene_maps/maps.json $0A795A $0A8412
; @developer_asset assets/source/scene_maps/maps.json $0A8412 $0A8A01

	phase	$0A795A

; @region structured_data shared_dice_palace_arena_interior_foreground_metatile_byte_stream $0A795A $0A8412
; $0AB6 payload bytes decode to 6240.
; Loaded at $FFFF4000: 4x4 records of big-endian VDP tile-attribute words.
SharedDicePalaceArenaInterior_ForegroundMetatiles:
	binclude	"../../../assets/generated/scene_maps/shared_dice_palace_arena_interior_foreground_metatile_byte_stream.bin",$000000,$000AB8

; @region structured_data dice_palace_arena_set1_metatile_byte_stream $0A8412 $0A8A01
; $05ED payload bytes decode to 3136.
; Loaded at $FFFF4300: 4x4 records of big-endian VDP tile-attribute words.
DicePalace_ArenaSet1_Metatiles:
	binclude	"../../../assets/generated/scene_maps/dice_palace_arena_set1_metatile_byte_stream.bin",$000000,$0005EF

; @region padding compressed_stream_alignment_0A8A01 $0A8A01 $0A8A02
CompressedStreamAlignment_DicePalaceArenaMetatileResources_01:
	dc.b	$FF	; align the following resource to an even ROM address

	dephase
