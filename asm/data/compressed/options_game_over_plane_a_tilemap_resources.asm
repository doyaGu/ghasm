; Shared OPTIONS / GAME OVER Plane-A tilemap at $080B66-$080E86.
;
; Immediate command opcode 7 passes this length-prefixed byte-token stream to
; the decompressor at $00267E and writes the result directly to VRAM $E000 in
; $400-byte chunks. It expands to $0E00 bytes: 28 rows of 64 big-endian VDP
; name-table words. The same background command list is called by OPTIONS and
; the GAME OVER / CONTINUE state, so the name reflects both proven consumers.
; @module options_game_over_plane_a_tilemap_resources $080B66 $080E86
; @developer_asset assets/source/scene_maps/maps.json $080B66 $080E86
; @developer_asset assets/source/scene_maps/compression.json $080B66 $080E86

	phase	$080B66

; @region structured_data options_game_over_plane_a_tilemap_stream $080B66 $080E86
OptionsGameOver_PlaneATilemapStream:
	binclude	"../../../assets/generated/scene_maps/options_game_over_plane_a_tilemap_stream.bin",$000000,$000320

	dephase
