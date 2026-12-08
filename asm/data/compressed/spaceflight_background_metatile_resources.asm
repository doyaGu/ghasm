; 1 byte-token stream stored back to back at $0B5846-$0B5941.
;
; Command-list destinations type the decoded bytes through the shared map
; compositor: 4x4 metatiles, 8x8 chunks, 32-column coarse rows, or collision
; attributes indexed by tile. The editable records live in scene_maps/maps.json;
; compression.json preserves the exact original token topology.
; @module spaceflight_background_metatile_resources $0B5846 $0B5942
; @developer_asset assets/source/scene_maps/maps.json $0B5846 $0B5941

	phase	$0B5846

; @region structured_data spaceflight_background_metatile_byte_stream $0B5846 $0B5941
; $00F9 payload bytes decode to 4096.
; Stage $14 background: 128 4x4 metatiles, using only sky-streak tiles 0-16.
Spaceflight_BackgroundMetatiles:
	binclude	"../../../assets/generated/scene_maps/spaceflight_background_metatile_byte_stream.bin",$000000,$0000FB

; @region padding compressed_stream_alignment_0B5941 $0B5941 $0B5942
CompressedStreamAlignment_SpaceflightBackgroundMetatileResources_01:
	dc.b	$FF	; align the following resource to an even ROM address

	dephase
