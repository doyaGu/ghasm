; 2 tile bitstreams stored back to back at $0D6650-$0D73B0.
;
; The grammars are implemented in src/tools/command_bitstream.py, and
; `make decompress` reproduces every decoded size noted below. Each body
; stays a verbatim slice because the original compressor is unknown, so
; only what the format states about a stream can become source.
;
; The compressed bytes live in ignored local files that `make import-assets`
; materializes; a normal build never reads the ROM.
; @module text_font_tile_resources $0D6650 $0D73B0
; @developer_asset assets/source/text_tile_font/font.png $0D6650 $0D6A2E
; @developer_asset assets/source/text_tile_font/compression.json $0D6650 $0D6A2E
; @developer_asset assets/source/japanese_text_font/font.png $0D6A2E $0D73B0
; @developer_asset assets/source/japanese_text_font/compression.json $0D6A2E $0D73B0

	phase	$0D6650

; @region graphics text_font_tile_bitstream_0D6650 $0D6650 $0D6A2E
; 76 shared 8x8 text tiles, loaded at VRAM $F680 and addressed from tile $7B4.
; The indexed atlas and preserved compression topology rebuild this stream.
SharedTextFontTiles_VRAMF680:
	binclude	"../../../assets/generated/text_tile_font/font.bin",$000000,$0003DE

; @region graphics japanese_text_font_tile_bitstream_0D6A2E $0D6A2E $0D73B0
; 136-tile Japanese font. Command lists relocate the same glyph indices to
; VRAM $4000, $2DA0, or $9000 to fit each scene's surrounding graphics.
; The indexed PNG is the editable source. Its compression recipe preserves the
; original command topology and rejects edits that require a new bitstream
; layout rather than silently shifting every later ROM address.
JapaneseTextFontTiles:
	binclude	"../../../assets/generated/japanese_text_font/font.bin",$000000,$000982

	dephase
