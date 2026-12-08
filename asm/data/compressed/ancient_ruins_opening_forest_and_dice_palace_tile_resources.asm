; 6 tile bitstreams stored back to back at $0F390E-$0F4DB2.
;
; Tile graphics are authored in the module atlas under assets/source/graphics_banks.
; bank.json preserves each stream boundary and compression topology, so the
; indexed pixels rebuild the exact encoded bytes without reading the ROM.
; Byte-token streams in mixed modules remain raw until their decoded structures
; receive an appropriate developer format.
; @module ancient_ruins_opening_forest_and_dice_palace_tile_resources $0F390E $0F4DB2
; @developer_asset assets/source/graphics_banks/ancient_ruins_opening_forest_and_dice_palace_tile_resources/bank.json $0F390E $0F3962
; @developer_asset assets/source/graphics_banks/ancient_ruins_opening_forest_and_dice_palace_tile_resources/bank.json $0F3962 $0F3AE4
; @developer_asset assets/source/graphics_banks/ancient_ruins_opening_forest_and_dice_palace_tile_resources/bank.json $0F3AE4 $0F3C1A
; @developer_asset assets/source/graphics_banks/ancient_ruins_opening_forest_and_dice_palace_tile_resources/bank.json $0F3C1A $0F46B2
; @developer_asset assets/source/graphics_banks/ancient_ruins_opening_forest_and_dice_palace_tile_resources/bank.json $0F46B2 $0F4C40
; @developer_asset assets/source/graphics_banks/ancient_ruins_opening_forest_and_dice_palace_tile_resources/bank.json $0F4C40 $0F4DB2

	phase	$0F390E

; @region graphics ancient_ruins_opening_forest_tiles_vram3fa0 $0F390E $0F3962
; 3 tiles, 96 packed bytes, from a $02 count byte and 83 bitstream bytes.
SharedAncientRuinsOpeningForest_Tiles_VRAM3FA0:
	binclude	"../../../assets/generated/graphics_banks/ancient_ruins_opening_forest_and_dice_palace_tile_resources/ancient_ruins_opening_forest_tiles_vram3fa0.bin",$000000,$000054

; @region graphics ancient_ruins_opening_forest_tiles_vram3560 $0F3962 $0F3AE4
; 21 tiles, 672 packed bytes, from a $14 count byte and 385 bitstream bytes.
SharedAncientRuinsOpeningForest_Tiles_VRAM3560:
	binclude	"../../../assets/generated/graphics_banks/ancient_ruins_opening_forest_and_dice_palace_tile_resources/ancient_ruins_opening_forest_tiles_vram3560.bin",$000000,$000182

; @region graphics dice_palace_timed_robot_demolition_tiles_vram6000 $0F3AE4 $0F3C1A
; 17 tiles, 544 packed bytes, from a $10 count byte and 309 bitstream bytes.
DicePalaceResource_TimedRobotDemolitionTiles_VRAM6000:
	binclude	"../../../assets/generated/graphics_banks/ancient_ruins_opening_forest_and_dice_palace_tile_resources/dice_palace_timed_robot_demolition_tiles_vram6000.bin",$000000,$000136

; @region graphics dice_palace_super_gondola_color_barrier_tiles_vram6000 $0F3C1A $0F46B2
; 150 tiles, 4800 packed bytes, from a $95 count byte and 2711 bitstream bytes.
DicePalaceResource_SuperGondolaColorBarrierTiles_VRAM6000:
	binclude	"../../../assets/generated/graphics_banks/ancient_ruins_opening_forest_and_dice_palace_tile_resources/dice_palace_super_gondola_color_barrier_tiles_vram6000.bin",$000000,$000A98

; @region graphics dice_palace_timeron_tiles_vram6000 $0F46B2 $0F4C40
; 84 tiles, 2688 packed bytes, from a $53 count byte and 1421 bitstream bytes.
DicePalaceResource_TimeronTiles_VRAM6000:
	binclude	"../../../assets/generated/graphics_banks/ancient_ruins_opening_forest_and_dice_palace_tile_resources/dice_palace_timeron_tiles_vram6000.bin",$000000,$00058E

; @region graphics dice_palace_melon_bread_tiles_vram6000 $0F4C40 $0F4DB2
; 25 tiles, 800 packed bytes, from a $18 count byte and 369 bitstream bytes.
DicePalaceResource_MelonBreadTiles_VRAM6000:
	binclude	"../../../assets/generated/graphics_banks/ancient_ruins_opening_forest_and_dice_palace_tile_resources/dice_palace_melon_bread_tiles_vram6000.bin",$000000,$000172

	dephase
