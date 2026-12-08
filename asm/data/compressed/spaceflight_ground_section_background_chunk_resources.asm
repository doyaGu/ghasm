; 1 byte-token stream stored back to back at $0B5A0E-$0B5AAB.
;
; Command-list destinations type the decoded bytes through the shared map
; compositor: 4x4 metatiles, 8x8 chunks, 32-column coarse rows, or collision
; attributes indexed by tile. The editable records live in scene_maps/maps.json;
; compression.json preserves the exact original token topology.
; @module spaceflight_ground_section_background_chunk_resources $0B5A0E $0B5AAC
; @developer_asset assets/source/scene_maps/maps.json $0B5A0E $0B5AAB

	phase	$0B5A0E

; @region structured_data spaceflight_ground_section_background_chunk_byte_stream $0B5A0E $0B5AAB
; $009B payload bytes decode to 384.
; Loaded at $FFFF6800: 8x8 records of byte-sized metatile indices.
Spaceflight_GroundSection_BackgroundChunks:
	binclude	"../../../assets/generated/scene_maps/spaceflight_ground_section_background_chunk_byte_stream.bin",$000000,$00009D

; @region padding compressed_stream_alignment_0B5AAB $0B5AAB $0B5AAC
CompressedStreamAlignment_SpaceflightGroundSectionBackgroundChunkResources_01:
	dc.b	$FF	; align the following resource to an even ROM address

	dephase
