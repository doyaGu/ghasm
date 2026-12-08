; Ancient Ruins stage-selection $00 metatile bank.
;
; Opcode $0006 expands this stream to 27 editable 4x4 records of big-endian
; Mega Drive VDP name-table words at RAM $FFFF3C00. The stage upload routines
; select individual $20-byte records, and PinkyRoader_RaiseFightTilePriorityBits
; updates all 432 words in place. The records live in scene_maps/maps.json;
; compression.json preserves the original byte-token decisions exactly.
; @module ancient_ruins_stage_selection_metatile_resources $08FDC4 $08FF90
; @developer_asset assets/source/scene_maps/maps.json $08FDC4 $08FF90

	phase	$08FDC4

; @region structured_data ancient_ruins_stage_selection_metatile_byte_stream $08FDC4 $08FF90
; $01CA payload bytes decode to 27 x 4 x 4 VDP tile-attribute words.
AncientRuins_StageSelectionMetatileStream:
	binclude	"../../../assets/generated/scene_maps/ancient_ruins_stage_selection_metatile_byte_stream.bin",$000000,$0001CC

	dephase
