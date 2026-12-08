; One complete self-counted tile bitstream. No recovered command or object has
; yet established a gameplay identity, so its address-based name is retained.
;
; The indexed PNG is the editable art. bank.json preserves the original
; command-bitstream topology for exact reconstruction.
; @module unidentified_tile_stream_b $0FA112 $0FA154
; @developer_asset assets/source/graphics_banks/unidentified_tile_stream_b/bank.json $0FA112 $0FA154

	phase	$0FA112

; @region graphics tile_stream_0FA112 $0FA112 $0FA154
; 4 tiles, 128 packed bytes, from a $03 count byte and 65 bitstream bytes.
TileBitstream_CompressedBankE_01:
	binclude	"../../../assets/generated/graphics_banks/unidentified_tile_stream_b/tile_stream_0FA112.bin",$000000,$000042

	dephase
