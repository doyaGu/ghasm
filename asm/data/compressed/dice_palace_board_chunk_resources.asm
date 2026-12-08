; 2 byte-token streams stored back to back at $0A772C-$0A792D.
;
; Command-list destinations type the decoded bytes through the shared map
; compositor: 4x4 metatiles, 8x8 chunks, 32-column coarse rows, or collision
; attributes indexed by tile. The editable records live in scene_maps/maps.json;
; compression.json preserves the exact original token topology.
; @module dice_palace_board_chunk_resources $0A772C $0A792E
; @developer_asset assets/source/scene_maps/maps.json $0A772C $0A78F2
; @developer_asset assets/source/scene_maps/maps.json $0A78F2 $0A792D

	phase	$0A772C

; @region structured_data dice_palace_board_foreground_chunk_byte_stream $0A772C $0A78F2
; $01C4 payload bytes decode to 832.
; Loaded at $FFFF6000: 8x8 records of byte-sized metatile indices.
DicePalace_BoardForegroundChunks:
	binclude	"../../../assets/generated/scene_maps/dice_palace_board_foreground_chunk_byte_stream.bin",$000000,$0001C6

; @region structured_data dice_palace_board_background_chunk_byte_stream $0A78F2 $0A792D
; $0039 payload bytes decode to 128.
; Loaded at $FFFF6800: 8x8 records of byte-sized metatile indices.
DicePalace_BoardBackgroundChunks:
	binclude	"../../../assets/generated/scene_maps/dice_palace_board_background_chunk_byte_stream.bin",$000000,$00003B

; @region padding compressed_stream_alignment_0A792D $0A792D $0A792E
CompressedStreamAlignment_DicePalaceBoardChunkResources_01:
	dc.b	$FF	; align the following resource to an even ROM address

	dephase
