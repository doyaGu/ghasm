; 1 byte-token stream stored back to back at $0A9272-$0A9671.
;
; Command-list destinations type the decoded bytes through the shared map
; compositor: 4x4 metatiles, 8x8 chunks, 32-column coarse rows, or collision
; attributes indexed by tile. The editable records live in scene_maps/maps.json;
; compression.json preserves the exact original token topology.
; @module shared_dice_palace_encounter_interior_background_metatile_resources $0A9272 $0A9672
; @developer_asset assets/source/scene_maps/maps.json $0A9272 $0A9671

	phase	$0A9272

; @region structured_data shared_dice_palace_encounter_interior_background_metatile_byte_stream $0A9272 $0A9671
; $03FD payload bytes decode to 2208.
; Loaded at $FFFF3000: 4x4 records of big-endian VDP tile-attribute words.
SharedDicePalaceEncounterInterior_BackgroundMetatiles:
	binclude	"../../../assets/generated/scene_maps/shared_dice_palace_encounter_interior_background_metatile_byte_stream.bin",$000000,$0003FF

; @region padding compressed_stream_alignment_0A9671 $0A9671 $0A9672
CompressedStreamAlignment_SharedDicePalaceEncounterInteriorBackgroundMetatileResources_01:
	dc.b	$FF	; align the following resource to an even ROM address

	dephase
