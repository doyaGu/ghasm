; 1 byte-token stream stored back to back at $0E58F6-$0E5D61.
;
; The Ending credits command list loads this as the foreground metatile layer.
; Editable 4x4 VDP tile-word records live in scene_maps/maps.json, while the
; exact command-token topology remains in compression.json.
; @module ending_staff_credits_foreground_metatile_resources $0E58F6 $0E5D62
; @developer_asset assets/source/scene_maps/maps.json $0E58F6 $0E5D61

	phase	$0E58F6

; @region structured_data ending_staff_credits_foreground_metatile_byte_stream $0E58F6 $0E5D61
; $0469 payload bytes decode to 3680.
; Loaded at $FFFF4000 as 115 foreground metatiles.
EndingCredits_ForegroundMetatiles:
	binclude	"../../../assets/generated/scene_maps/ending_staff_credits_foreground_metatile_byte_stream.bin",$000000,$00046B

; @region padding compressed_stream_alignment_0E5D61 $0E5D61 $0E5D62
CompressedStreamAlignment_EndingStaffCreditsForegroundMetatileResources_01:
	dc.b	$FF	; align the following resource to an even ROM address

	dephase
