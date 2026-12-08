; 2 tile bitstreams stored back to back at $0FB8CA-$0FC86E.
;
; Tile graphics are authored in the module atlas under assets/source/graphics_banks.
; bank.json preserves each stream boundary and compression topology, so the
; indexed pixels rebuild the exact encoded bytes without reading the ROM.
; Byte-token streams in mixed modules remain raw until their decoded structures
; receive an appropriate developer format.
; @module stage14_ending_and_final_stage_tile_resources $0FB8CA $0FC86E
; @developer_asset assets/source/graphics_banks/stage14_ending_and_final_stage_tile_resources/bank.json $0FB8CA $0FC752
; @developer_asset assets/source/graphics_banks/stage14_ending_and_final_stage_tile_resources/bank.json $0FC752 $0FC86E

	phase	$0FB8CA

; @region graphics shared_stage14_ending_object_tile_stream $0FB8CA $0FC752
; 184 tiles, 5888 packed bytes, from a $B7 count byte and 3719 bitstream bytes.
; Shared object tiles: Stage $14 loads them at tile $0300, while the confirmed
; Ending flyer formation loads the same stream at tile $0200. In Stage $14,
; OrbitingInitializer_Record08-0F select bases from $0300 through $03AF inside this run.
SharedStage14Ending_ObjectTiles:
	binclude	"../../../assets/generated/graphics_banks/stage14_ending_and_final_stage_tile_resources/shared_stage14_ending_object_tile_stream.bin",$000000,$000E88

; @region graphics final_stage_default_tiles_vram0020 $0FC752 $0FC86E
; 16 tiles, 512 packed bytes, from a $0F count byte and 283 bitstream bytes.
FinalStage_DefaultTiles_VRAM0020:
	binclude	"../../../assets/generated/graphics_banks/stage14_ending_and_final_stage_tile_resources/final_stage_default_tiles_vram0020.bin",$000000,$00011C

	dephase
