; Game Over / Continue tile bitstream at $080692-$080B66.
;
; The state-15 background command list passes this address to
; CommandBitstream_Decode ($002712) for a VRAM $0020 upload.  The self-counted
; MSB-first stream decodes to 71 Mega Drive 4bpp tiles and its word-rounded
; reader extent is exactly $04D4 bytes.  The following independent range at
; $080B66 is a state-15 length-prefixed byte-token stream, not a continuation
; of this tile bitstream.
; @module game_over_continue_screen_tile_resources $080692 $080B66
; @developer_asset assets/source/graphics_banks/game_over_continue_screen_tile_resources/bank.json $080692 $080B66

	phase	$080692

; @region graphics game_over_continue_tile_bitstream $080692 $080B66
; 71 tiles, 2272 packed bytes, from a $46 count byte and 1235 bitstream bytes.
GameOverContinue_TileBitstream:
	binclude	"../../../assets/generated/graphics_banks/game_over_continue_screen_tile_resources/game_over_continue_tile_bitstream.bin",$000000,$0004D4

	dephase
