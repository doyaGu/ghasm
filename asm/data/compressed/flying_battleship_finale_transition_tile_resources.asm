; The Flying Battleship finale controller (selector $0284) installs this tile
; bank while transitioning from Smash Daisaku to Orange.
; Opcode 3 decodes the self-counted stream directly to VRAM $6000.
;
; Tile graphics are authored in the module atlas under
; assets/source/graphics_banks. bank.json preserves the original compression
; topology so the indexed pixels rebuild byte-identically without reading ROM.
; @module flying_battleship_finale_transition_tile_resources $0FB66A $0FB8CA
; @developer_asset assets/source/graphics_banks/flying_battleship_finale_transition_tile_resources/bank.json $0FB66A $0FB8CA

	phase	$0FB66A

; @region graphics flying_battleship_finale_transition_tiles_vram6000 $0FB66A $0FB8CA
; 39 tiles, 1248 packed bytes, from a $26 count byte and 607 bitstream bytes.
FlyingBattleshipFinale_TransitionTiles_VRAM6000:
	binclude	"../../../assets/generated/graphics_banks/flying_battleship_finale_transition_tile_resources/flying_battleship_finale_transition_tiles_vram6000.bin",$000000,$000260

	dephase
