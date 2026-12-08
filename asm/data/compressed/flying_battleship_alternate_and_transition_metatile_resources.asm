; 2 byte-token streams stored back to back at $09BA44-$09CE43.
;
; Command-list destinations type the decoded bytes through the shared map
; compositor: 4x4 metatiles, 8x8 chunks, 32-column coarse rows, or collision
; attributes indexed by tile. The editable records live in scene_maps/maps.json;
; compression.json preserves the exact original token topology.
; @module flying_battleship_alternate_and_transition_metatile_resources $09BA44 $09CE44
; @developer_asset assets/source/scene_maps/maps.json $09BA44 $09C844
; @developer_asset assets/source/scene_maps/maps.json $09C844 $09CE43

	phase	$09BA44

; @region structured_data flying_battleship_alternate_metatile_byte_stream $09BA44 $09C844
; $0DFE payload bytes decode to 7936.
; Loaded at $FFFF3000/$FFFF4000: 4x4 records of big-endian VDP tile-attribute words.
FlyingBattleship_AlternateMetatiles:
	binclude	"../../../assets/generated/scene_maps/flying_battleship_alternate_metatile_byte_stream.bin",$000000,$000E00

; @region structured_data flying_battleship_horizontal_transition_metatile_byte_stream $09C844 $09CE43
; $05FD payload bytes decode to 3488.
; Loaded at $FFFF5000: 4x4 records of big-endian VDP tile-attribute words.
FlyingBattleship_HorizontalTransitionMetatiles_RAM5000:
	binclude	"../../../assets/generated/scene_maps/flying_battleship_horizontal_transition_metatile_byte_stream.bin",$000000,$0005FF

; @region padding compressed_stream_alignment_09CE43 $09CE43 $09CE44
CompressedStreamAlignment_FlyingBattleshipAlternateAndTransitionMetatileResources_01:
	dc.b	$FF	; align the following resource to an even ROM address

	dephase
