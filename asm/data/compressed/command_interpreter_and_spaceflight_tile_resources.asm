; 4 tile bitstreams stored back to back at $0FA154-$0FABE4.
;
; Tile graphics are authored in the module atlas under assets/source/graphics_banks.
; bank.json preserves each stream boundary and compression topology, so the
; indexed pixels rebuild the exact encoded bytes without reading the ROM.
; Byte-token streams in mixed modules remain raw until their decoded structures
; receive an appropriate developer format.
; @module command_interpreter_and_spaceflight_tile_resources $0FA154 $0FABE4
; @developer_asset assets/source/graphics_banks/command_interpreter_and_spaceflight_tile_resources/bank.json $0FA154 $0FA26C
; @developer_asset assets/source/graphics_banks/command_interpreter_and_spaceflight_tile_resources/bank.json $0FA26C $0FA3C6
; @developer_asset assets/source/graphics_banks/command_interpreter_and_spaceflight_tile_resources/bank.json $0FA3C6 $0FA96C
; @developer_asset assets/source/graphics_banks/command_interpreter_and_spaceflight_tile_resources/bank.json $0FA96C $0FABE4

	phase	$0FA154

; @region graphics command_interpreter_font_decode_tile_stream $0FA154 $0FA26C
; 16 tiles, 512 packed bytes, from a $0F count byte and 279 bitstream bytes.
CommandInterpreterController_FontDecodeTileBitstream:
	binclude	"../../../assets/generated/graphics_banks/command_interpreter_and_spaceflight_tile_resources/command_interpreter_font_decode_tile_stream.bin",$000000,$000118

; @region graphics spaceflight_late_sequence_scale8000_tile_stream $0FA26C $0FA3C6
; 16 tiles, 512 packed bytes, from a $0F count byte and 345 bitstream bytes.
SpaceflightLateSequence_Scale8000TileGraphics:
	binclude	"../../../assets/generated/graphics_banks/command_interpreter_and_spaceflight_tile_resources/spaceflight_late_sequence_scale8000_tile_stream.bin",$000000,$00015A

; @region graphics spaceflight_object_06b5_tile_stream $0FA3C6 $0FA96C
; 70 tiles, 2240 packed bytes, from a $45 count byte and 1445 bitstream bytes.
; Stage $14 object tiles $06B5-$06FA. OrbitingInitializer_Record00/02-04/06-07
; select bases inside this uploaded run. The equal tile index used by the
; Ancient Ruins sandbag pile belongs to that stage's independently loaded VRAM
; contents, not to this Spaceflight resource.
Spaceflight_OrbitingEncounter_TileSetA:
	binclude	"../../../assets/generated/graphics_banks/command_interpreter_and_spaceflight_tile_resources/spaceflight_object_06b5_tile_stream.bin",$000000,$0005A6

; @region graphics spaceflight_object_0460_tile_stream $0FA96C $0FABE4
; 32 tiles, 1024 packed bytes, from a $1F count byte and 631 bitstream bytes.
; Stage $14 object tiles $0460-$047F. OrbitingInitializer_Record01 selects tile $0460;
; the type-$0484 family also derives tile $0470 from that record.
Spaceflight_OrbitingEncounter_TileSetB:
	binclude	"../../../assets/generated/graphics_banks/command_interpreter_and_spaceflight_tile_resources/spaceflight_object_0460_tile_stream.bin",$000000,$000278

	dephase
