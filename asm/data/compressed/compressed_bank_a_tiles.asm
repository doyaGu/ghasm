; 1 tile bitstream stored back to back at $0643CE-$0654C6.
;
; Tile graphics are authored in the module atlas under assets/source/graphics_banks.
; bank.json preserves each stream boundary and compression topology, so the
; indexed pixels rebuild the exact encoded bytes without reading the ROM.
; Byte-token streams in mixed modules remain raw until their decoded structures
; receive an appropriate developer format.
; @module compressed_bank_a_tiles $0643CE $0654C6
; @developer_asset assets/source/graphics_banks/compressed_bank_a_tiles/bank.json $0643CE $0654C6

	phase	$0643CE

; @region graphics tile_stream_0643CE $0643CE $0654C6
; 200 tiles, 6400 packed bytes, from a $C7 count byte and 4343 bitstream bytes.
TileBitstream_CompressedBankA_01:
	binclude	"../../../assets/generated/graphics_banks/compressed_bank_a_tiles/tile_stream_0643CE.bin",$000000,$0010F8

	dephase
