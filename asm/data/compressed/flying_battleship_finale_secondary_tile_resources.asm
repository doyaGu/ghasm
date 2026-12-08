; The Flying Battleship finale controller (selector $0284) installs this small
; secondary tile bank during its initial scene setup. A persistent opcode-3
; command decodes it directly to VRAM $51C0.
;
; The indexed PNG is the editable art. bank.json preserves the original
; command-bitstream topology for exact reconstruction.
; @module flying_battleship_finale_secondary_tile_resources $0F38FC $0F390E
; @developer_asset assets/source/graphics_banks/flying_battleship_finale_secondary_tile_resources/bank.json $0F38FC $0F390E

	phase	$0F38FC

; @region graphics flying_battleship_finale_secondary_tiles_vram51c0 $0F38FC $0F390E
; 8 tiles, 256 packed bytes, from a $07 count byte and 17 bitstream bytes.
FlyingBattleshipFinale_SecondaryTiles_VRAM51C0:
	binclude	"../../../assets/generated/graphics_banks/flying_battleship_finale_secondary_tile_resources/flying_battleship_finale_secondary_tiles_vram51c0.bin",$000000,$000012

	dephase
