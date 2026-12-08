; 3 byte-token streams stored back to back at $0B3430-$0B5845.
;
; Command-list destinations type the decoded bytes through the shared map
; compositor: 4x4 metatiles, 8x8 chunks, 32-column coarse rows, or collision
; attributes indexed by tile. The editable records live in scene_maps/maps.json;
; compression.json preserves the exact original token topology.
; @module spaceflight_ground_and_foreground_metatile_resources $0B3430 $0B5846
; @developer_asset assets/source/scene_maps/maps.json $0B3430 $0B391C
; @developer_asset assets/source/scene_maps/maps.json $0B391C $0B48C0
; @developer_asset assets/source/scene_maps/maps.json $0B48C0 $0B5845

	phase	$0B3430

; @region structured_data spaceflight_ground_section_background_metatile_byte_stream $0B3430 $0B391C
; $04EA payload bytes decode to 2336.
; Loaded at $FFFF3000: 4x4 records of big-endian VDP tile-attribute words.
Spaceflight_GroundSection_BackgroundMetatiles:
	binclude	"../../../assets/generated/scene_maps/spaceflight_ground_section_background_metatile_byte_stream.bin",$000000,$0004EC

; @region structured_data spaceflight_foreground_set_a_metatile_byte_stream $0B391C $0B48C0
; $0FA2 payload bytes decode to 7904.
; Stage $14 foreground Set A: 247 4x4 metatiles, referencing tiles 0-$02FC.
Spaceflight_ForegroundSetA_Metatiles:
	binclude	"../../../assets/generated/scene_maps/spaceflight_foreground_set_a_metatile_byte_stream.bin",$000000,$000FA4

; @region structured_data spaceflight_foreground_set_b_metatile_byte_stream $0B48C0 $0B5845
; $0F83 payload bytes decode to 7776.
; Stage $14 foreground Set B: 243 4x4 metatiles, referencing tiles 0-$0292.
Spaceflight_ForegroundSetB_Metatiles:
	binclude	"../../../assets/generated/scene_maps/spaceflight_foreground_set_b_metatile_byte_stream.bin",$000000,$000F85

; @region padding compressed_stream_alignment_0B5845 $0B5845 $0B5846
CompressedStreamAlignment_SpaceflightGroundAndForegroundMetatileResources_01:
	dc.b	$FF	; align the following resource to an even ROM address

	dephase
