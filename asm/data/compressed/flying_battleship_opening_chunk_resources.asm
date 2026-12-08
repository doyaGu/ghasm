; 2 byte-token streams stored back to back at $09D6FA-$09DB9B.
;
; Command-list destinations type the decoded bytes through the shared map
; compositor: 4x4 metatiles, 8x8 chunks, 32-column coarse rows, or collision
; attributes indexed by tile. The editable records live in scene_maps/maps.json;
; compression.json preserves the exact original token topology.
; @module flying_battleship_opening_chunk_resources $09D6FA $09DB9C
; @developer_asset assets/source/scene_maps/maps.json $09D6FA $09DA7E
; @developer_asset assets/source/scene_maps/maps.json $09DA7E $09DB9B

	phase	$09D6FA

; @region structured_data flying_battleship_opening_chunk_byte_stream $09D6FA $09DA7E
; $0382 payload bytes decode to 1728.
; Loaded at $FFFF6000/$FFFF6800: 8x8 records of byte-sized metatile indices.
FlyingBattleship_OpeningForegroundChunks:
	binclude	"../../../assets/generated/scene_maps/flying_battleship_opening_chunk_byte_stream.bin",$000000,$000384

; @region structured_data shared_flying_battleship_opening_story_background_chunk_byte_stream $09DA7E $09DB9B
; $011B payload bytes decode to 704.
; Loaded at $FFFF6800: 8x8 records of byte-sized metatile indices.
SharedFlyingBattleshipOpeningStory_BackgroundChunks:
	binclude	"../../../assets/generated/scene_maps/shared_flying_battleship_opening_story_background_chunk_byte_stream.bin",$000000,$00011D

; @region padding compressed_stream_alignment_09DB9B $09DB9B $09DB9C
CompressedStreamAlignment_FlyingBattleshipOpeningChunkResources_01:
	dc.b	$FF	; align the following resource to an even ROM address

	dephase
