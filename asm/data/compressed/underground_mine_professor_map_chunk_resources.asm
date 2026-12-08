; 3 byte-token streams stored back to back at $09420E-$0946B1.
;
; Command-list destinations type the decoded bytes through the shared map
; compositor: 4x4 metatiles, 8x8 chunks, 32-column coarse rows, or collision
; attributes indexed by tile. The editable records live in scene_maps/maps.json;
; compression.json preserves the exact original token topology.
; @module underground_mine_professor_map_chunk_resources $09420E $0946B2
; @developer_asset assets/source/scene_maps/maps.json $09420E $0944A8
; @developer_asset assets/source/scene_maps/maps.json $0944A8 $094664
; @developer_asset assets/source/scene_maps/maps.json $094664 $0946B1

	phase	$09420E

; @region structured_data underground_mine_professor_background_metatile_byte_stream $09420E $0944A8
; $0298 payload bytes decode to 1312.
; Loaded at $FFFF3000: 4x4 records of big-endian VDP tile-attribute words.
SharedUndergroundMineProfessor_BackgroundMetatiles:
	binclude	"../../../assets/generated/scene_maps/underground_mine_professor_background_metatile_byte_stream.bin",$000000,$00029A

; @region structured_data underground_mine_professor_foreground_chunk_byte_stream $0944A8 $094664
; $01BA payload bytes decode to 1536.
; Loaded at $FFFF6000: 8x8 records of byte-sized metatile indices.
SharedUndergroundMineProfessor_ForegroundChunks:
	binclude	"../../../assets/generated/scene_maps/underground_mine_professor_foreground_chunk_byte_stream.bin",$000000,$0001BC

; @region structured_data underground_mine_professor_background_chunk_byte_stream $094664 $0946B1
; $004B payload bytes decode to 192.
; Loaded at $FFFF6800: 8x8 records of byte-sized metatile indices.
SharedUndergroundMineProfessor_BackgroundChunks:
	binclude	"../../../assets/generated/scene_maps/underground_mine_professor_background_chunk_byte_stream.bin",$000000,$00004D

; @region padding compressed_stream_alignment_0946B1 $0946B1 $0946B2
CompressedStreamAlignment_UndergroundMineProfessorMapChunkResources_01:
	dc.b	$FF	; align the following resource to an even ROM address

	dephase
