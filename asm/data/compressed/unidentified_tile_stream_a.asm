; One complete self-counted tile bitstream. No recovered command or object has
; yet established a gameplay identity, so its address-based name is retained.
;
; The indexed PNG is the editable art. bank.json preserves the original
; command-bitstream topology for exact reconstruction.
; @module unidentified_tile_stream_a $0F640C $0F64DC
; @developer_asset assets/source/graphics_banks/unidentified_tile_stream_a/bank.json $0F640C $0F64DC

	phase	$0F640C

; @region graphics tile_stream_0F640C $0F640C $0F64DC
; 17 tiles, 544 packed bytes, from a $10 count byte and 207 bitstream bytes.
TileBitstream_CompressedBankD_01:
	binclude	"../../../assets/generated/graphics_banks/unidentified_tile_stream_a/tile_stream_0F640C.bin",$000000,$0000D0

	dephase
