; 1 byte-token stream stored back to back at $09DB9C-$09DBFD.
;
; Command-list destinations type the decoded bytes through the shared map
; compositor: 4x4 metatiles, 8x8 chunks, 32-column coarse rows, or collision
; attributes indexed by tile. The editable records live in scene_maps/maps.json;
; compression.json preserves the exact original token topology.
; @module shared_flying_battleship_opening_story_foreground_layout_resources $09DB9C $09DBFE
; @developer_asset assets/source/scene_maps/maps.json $09DB9C $09DBFD

	phase	$09DB9C

; @region structured_data shared_flying_battleship_opening_story_foreground_layout_byte_stream $09DB9C $09DBFD
; $005F payload bytes decode to 384.
; Loaded at $FFFF7000: 32-column rows of chunk indices.
SharedFlyingBattleshipOpeningStory_ForegroundLayout:
	binclude	"../../../assets/generated/scene_maps/shared_flying_battleship_opening_story_foreground_layout_byte_stream.bin",$000000,$000061

; @region padding compressed_stream_alignment_09DBFD $09DBFD $09DBFE
CompressedStreamAlignment_SharedFlyingBattleshipOpeningStoryForegroundLayoutResources_01:
	dc.b	$FF	; align the following resource to an even ROM address

	dephase
