; 4 tile bitstreams stored back to back at $080000-$08038A.
;
; Tile graphics are authored in the module atlas under assets/source/graphics_banks.
; bank.json preserves each stream boundary and compression topology, so the
; indexed pixels rebuild the exact encoded bytes without reading the ROM.
; Byte-token streams in mixed modules remain raw until their decoded structures
; receive an appropriate developer format.
; @module treasure_logo_tile_resources $080000 $08038A
; @developer_asset assets/source/graphics_banks/treasure_logo_tile_resources/bank.json $080000 $0800CA
; @developer_asset assets/source/graphics_banks/treasure_logo_tile_resources/bank.json $0800CA $0801C4
; @developer_asset assets/source/graphics_banks/treasure_logo_tile_resources/bank.json $0801C4 $0802B2
; @developer_asset assets/source/graphics_banks/treasure_logo_tile_resources/bank.json $0802B2 $08038A

	phase	$080000

; @region graphics treasure_logo_tiles_vram9000 $080000 $0800CA
; 16 tiles, 512 packed bytes, from a $0F count byte and 201 bitstream bytes.
TreasureLogoResource_Tiles_VRAM9000:
	binclude	"../../../assets/generated/graphics_banks/treasure_logo_tile_resources/treasure_logo_tiles_vram9000.bin",$000000,$0000CA

; @region graphics treasure_logo_tiles_vram9200 $0800CA $0801C4
; 16 tiles, 512 packed bytes, from a $0F count byte and 249 bitstream bytes.
TreasureLogoResource_Tiles_VRAM9200:
	binclude	"../../../assets/generated/graphics_banks/treasure_logo_tile_resources/treasure_logo_tiles_vram9200.bin",$000000,$0000FA

; @region graphics treasure_logo_tiles_vram9400 $0801C4 $0802B2
; 16 tiles, 512 packed bytes, from a $0F count byte and 237 bitstream bytes.
TreasureLogoResource_Tiles_VRAM9400:
	binclude	"../../../assets/generated/graphics_banks/treasure_logo_tile_resources/treasure_logo_tiles_vram9400.bin",$000000,$0000EE

; @region graphics treasure_logo_tiles_vram9600 $0802B2 $08038A
; 16 tiles, 512 packed bytes, from a $0F count byte and 215 bitstream bytes.
TreasureLogoResource_Tiles_VRAM9600:
	binclude	"../../../assets/generated/graphics_banks/treasure_logo_tile_resources/treasure_logo_tiles_vram9600.bin",$000000,$0000D8

	dephase
