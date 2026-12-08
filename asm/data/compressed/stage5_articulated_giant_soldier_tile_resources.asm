; One command-bitstream tile stream stored at $0F9ADC-$0F9EF4.
;
; The Stage 5 late profile of PlacementSpawnCycleController submits this stream
; while it constructs the articulated giant Soldier record chain. A slot-3
; command decodes it into VRAM at $0020. The indexed atlas is the editable
; source; bank.json retains the exact command-bitstream topology.
; @module stage5_articulated_giant_soldier_tile_resources $0F9ADC $0F9EF4
; @developer_asset assets/source/graphics_banks/stage5_articulated_giant_soldier_tile_resources/bank.json $0F9ADC $0F9EF4

	phase	$0F9ADC

; @region graphics stage5_articulated_giant_soldier_tile_stream_vram0020 $0F9ADC $0F9EF4
; 64 tiles, 2048 packed bytes, from a $3F count byte and 1047 bitstream bytes.
Stage5ArticulatedGiantSoldier_TileBitstream_VRAM0020:
	binclude	"../../../assets/generated/graphics_banks/stage5_articulated_giant_soldier_tile_resources/stage5_articulated_giant_soldier_tile_stream_vram0020.bin",$000000,$000418

	dephase
