; 2 byte-token streams stored back to back at $0BAF24-$0BB941.
;
; Command-list destinations type the decoded bytes through the shared map
; compositor: 4x4 metatiles, 8x8 chunks, 32-column coarse rows, or collision
; attributes indexed by tile. The editable records live in scene_maps/maps.json;
; compression.json preserves the exact original token topology.
; @module final_stage_arena_metatile_and_foreground_chunk_resources $0BAF24 $0BB942
; @developer_asset assets/source/scene_maps/maps.json $0BAF24 $0BB59E
; @developer_asset assets/source/scene_maps/maps.json $0BB59E $0BB941

	phase	$0BAF24

; @region structured_data final_stage_arena_metatile_byte_stream $0BAF24 $0BB59E
; $0678 payload bytes decode to 3200.
; Loaded at $FFFF3000/$FFFF4000: 4x4 records of big-endian VDP tile-attribute words.
FinalStage_ArenaMetatiles:
	binclude	"../../../assets/generated/scene_maps/final_stage_arena_metatile_byte_stream.bin",$000000,$00067A

; @region structured_data final_stage_foreground_chunk_byte_stream $0BB59E $0BB941
; $03A1 payload bytes decode to 1664.
; Loaded at $FFFF6000: 8x8 records of byte-sized metatile indices.
FinalStage_ForegroundChunks:
	binclude	"../../../assets/generated/scene_maps/final_stage_foreground_chunk_byte_stream.bin",$000000,$0003A3

; @region padding compressed_stream_alignment_0BB941 $0BB941 $0BB942
CompressedStreamAlignment_FinalStageArenaMetatileAndForegroundChunkResources_01:
	dc.b	$FF	; align the following resource to an even ROM address

	dephase
