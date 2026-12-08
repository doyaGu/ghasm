; 2 byte-token streams stored back to back at $0E5D62-$0E5E6C.
;
; The Ending credits command list loads these as the foreground chunk and
; coarse-map layers. Editable records live in scene_maps/maps.json, while the
; exact command-token topology remains in compression.json.
; @module ending_staff_credits_chunk_layout_resources $0E5D62 $0E5E6C
; @developer_asset assets/source/scene_maps/maps.json $0E5D62 $0E5E38
; @developer_asset assets/source/scene_maps/maps.json $0E5E38 $0E5E6C

	phase	$0E5D62

; @region structured_data ending_staff_credits_foreground_chunk_byte_stream $0E5D62 $0E5E38
; $00D4 payload bytes decode to 768.
; Loaded at $FFFF6000 as twelve 8x8 metatile-index chunks.
EndingCredits_ForegroundChunks:
	binclude	"../../../assets/generated/scene_maps/ending_staff_credits_foreground_chunk_byte_stream.bin",$000000,$0000D6

; @region structured_data ending_staff_credits_foreground_layout_byte_stream $0E5E38 $0E5E6C
; $0032 payload bytes decode to 416.
; Loaded at $FFFF7000 as thirteen 32-column rows of chunk indices.
EndingCredits_ForegroundLayout:
	binclude	"../../../assets/generated/scene_maps/ending_staff_credits_foreground_layout_byte_stream.bin",$000000,$000034

	dephase
