; 1 byte-token stream stored back to back at $0B5942-$0B5A0D.
;
; Command-list destinations type the decoded bytes through the shared map
; compositor: 4x4 metatiles, 8x8 chunks, 32-column coarse rows, or collision
; attributes indexed by tile. The editable records live in scene_maps/maps.json;
; compression.json preserves the exact original token topology.
; @module spaceflight_ground_section_foreground_chunk_resources $0B5942 $0B5A0E
; @developer_asset assets/source/scene_maps/maps.json $0B5942 $0B5A0D

	phase	$0B5942

; @region structured_data spaceflight_ground_section_foreground_chunk_byte_stream $0B5942 $0B5A0D
; $00C9 payload bytes decode to 704.
; Loaded at $FFFF6000: 8x8 records of byte-sized metatile indices.
Spaceflight_GroundSection_ForegroundChunks:
	binclude	"../../../assets/generated/scene_maps/spaceflight_ground_section_foreground_chunk_byte_stream.bin",$000000,$0000CB

; @region padding compressed_stream_alignment_0B5A0D $0B5A0D $0B5A0E
CompressedStreamAlignment_SpaceflightGroundSectionForegroundChunkResources_01:
	dc.b	$FF	; align the following resource to an even ROM address

	dephase
