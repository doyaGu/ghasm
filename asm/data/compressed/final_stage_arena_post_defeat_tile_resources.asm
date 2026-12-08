; Two command-bitstream tile streams stored at $064022-$0643CE.
;
; Object $05B4 decodes the first stream into a work-RAM staging buffer before
; calling the tile-processing helper at $020686.  Object $0614 loads the second
; stream directly into VRAM.  Their exact consumers prove the split at $0641B0;
; both decoders then land exactly on the next source boundary.
;
; Tile graphics are authored in the module atlas under assets/source/graphics_banks.
; bank.json preserves each stream boundary and compression topology, so the
; indexed pixels rebuild the exact encoded bytes without reading the ROM.
; @module final_stage_arena_post_defeat_tile_resources $064022 $0643CE
; @developer_asset assets/source/graphics_banks/final_stage_arena_post_defeat_tile_resources/bank.json $064022 $0641B0
; @developer_asset assets/source/graphics_banks/final_stage_arena_post_defeat_tile_resources/bank.json $0641B0 $0643CE

	phase	$064022

; @region graphics tile_stream_064022 $064022 $0641B0
; 16 tiles, 512 packed bytes, from a $0F count byte and 397 bitstream bytes.
FinalStageArena_ScaleSourceTileBitstream:
	binclude	"../../../assets/generated/graphics_banks/final_stage_arena_post_defeat_tile_resources/tile_stream_064022.bin",$000000,$00018E

; @region graphics tile_stream_0641B0 $0641B0 $0643CE
; 22 tiles, 704 packed bytes, from a $15 count byte and 541 bitstream bytes.
PostDefeatTransition_SecondaryTiles_VRAM9000:
	binclude	"../../../assets/generated/graphics_banks/final_stage_arena_post_defeat_tile_resources/tile_stream_0641B0.bin",$000000,$00021E

	dephase
