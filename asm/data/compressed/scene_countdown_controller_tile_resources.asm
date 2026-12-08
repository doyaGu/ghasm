; The scene countdown controller (selector $045C) installs this tile bank
; during initialization through a persistent opcode-3 command, decoding it
; directly to VRAM $D6A0.
;
; The indexed PNG is the editable art. bank.json preserves the original
; command-bitstream topology for exact reconstruction.
; @module scene_countdown_controller_tile_resources $0FABE4 $0FAD16
; @developer_asset assets/source/graphics_banks/scene_countdown_controller_tile_resources/bank.json $0FABE4 $0FAD16

	phase	$0FABE4

; @region graphics scene_countdown_controller_initial_tiles_vramd6a0 $0FABE4 $0FAD16
; 16 tiles, 512 packed bytes, from a $0F count byte and 305 bitstream bytes.
SceneCountdownController_InitialTiles_VRAMD6A0:
	binclude	"../../../assets/generated/graphics_banks/scene_countdown_controller_tile_resources/scene_countdown_controller_initial_tiles_vramd6a0.bin",$000000,$000132

	dephase
