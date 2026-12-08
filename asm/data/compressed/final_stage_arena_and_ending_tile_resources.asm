; 2 tile bitstreams stored back to back at $0FDC14-$0FFF50.
;
; Tile graphics are authored in the module atlas under assets/source/graphics_banks.
; bank.json preserves each stream boundary and compression topology, so the
; indexed pixels rebuild the exact encoded bytes without reading the ROM.
; Byte-token streams in mixed modules remain raw until their decoded structures
; receive an appropriate developer format.
; @module final_stage_arena_and_ending_tile_resources $0FDC14 $0FFF50
; @developer_asset assets/source/graphics_banks/final_stage_arena_and_ending_tile_resources/bank.json $0FDC14 $0FEF58
; @developer_asset assets/source/graphics_banks/final_stage_arena_and_ending_tile_resources/bank.json $0FEF58 $0FFF50

	phase	$0FDC14

; @region graphics final_stage_arena_tiles_vram5000 $0FDC14 $0FEF58
; 256 tiles, 8192 packed bytes, from a $FF count byte and 4931 bitstream bytes.
FinalStage_ArenaTiles_VRAM5000:
	binclude	"../../../assets/generated/graphics_banks/final_stage_arena_and_ending_tile_resources/final_stage_arena_tiles_vram5000.bin",$000000,$001344

; @region graphics shared_final_stage_ending_tile_stream $0FEF58 $0FFF50
; 213 tiles, 6816 packed bytes, from a $D4 count byte and 4087 bitstream bytes.
SharedFinalStageEnding_Tiles:
	binclude	"../../../assets/generated/graphics_banks/final_stage_arena_and_ending_tile_resources/shared_final_stage_ending_tile_stream.bin",$000000,$000FF8

	dephase
