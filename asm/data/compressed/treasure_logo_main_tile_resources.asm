; 1 tile bitstream stored back to back at $063800-$064022.
;
; Tile graphics are authored in the module atlas under assets/source/graphics_banks.
; bank.json preserves each stream boundary and compression topology, so the
; indexed pixels rebuild the exact encoded bytes without reading the ROM.
; Byte-token streams in mixed modules remain raw until their decoded structures
; receive an appropriate developer format.
; @module treasure_logo_main_tile_resources $063800 $064022
; @developer_asset assets/source/graphics_banks/treasure_logo_main_tile_resources/bank.json $063800 $064022

	phase	$063800

; @region graphics treasure_logo_main_tiles_vram6000 $063800 $064022
; 256 tiles, 8192 packed bytes, from a $FF count byte and 2081 bitstream bytes.
TreasureLogoResource_MainTiles_VRAM6000:
	binclude	"../../../assets/generated/graphics_banks/treasure_logo_main_tile_resources/treasure_logo_main_tiles_vram6000.bin",$000000,$000822

	dephase
