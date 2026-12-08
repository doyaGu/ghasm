; 1 byte-token stream stored back to back at $09CE44-$09D6F9.
;
; Command-list destinations type the decoded bytes through the shared map
; compositor: 4x4 metatiles, 8x8 chunks, 32-column coarse rows, or collision
; attributes indexed by tile. The editable records live in scene_maps/maps.json;
; compression.json preserves the exact original token topology.
; @module shared_flying_battleship_opening_story_background_metatile_resources $09CE44 $09D6FA
; @developer_asset assets/source/scene_maps/maps.json $09CE44 $09D6F9

	phase	$09CE44

; @region structured_data shared_flying_battleship_opening_story_background_metatile_byte_stream $09CE44 $09D6F9
; $08B3 payload bytes decode to 3744.
; Loaded at $FFFF3000: 4x4 records of big-endian VDP tile-attribute words.
SharedFlyingBattleshipOpeningStory_BackgroundMetatiles:
	binclude	"../../../assets/generated/scene_maps/shared_flying_battleship_opening_story_background_metatile_byte_stream.bin",$000000,$0008B5

; @region padding compressed_stream_alignment_09D6F9 $09D6F9 $09D6FA
CompressedStreamAlignment_SharedFlyingBattleshipOpeningStoryBackgroundMetatileResources_01:
	dc.b	$FF	; align the following resource to an even ROM address

	dephase
