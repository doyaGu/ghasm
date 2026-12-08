; 22 tile bitstreams stored back to back at $0E6216-$0ECBA6.
;
; Tile graphics are authored in the module atlas under assets/source/graphics_banks.
; bank.json preserves each stream boundary and compression topology, so the
; indexed pixels rebuild the exact encoded bytes without reading the ROM.
; Byte-token streams in mixed modules remain raw until their decoded structures
; receive an appropriate developer format.
; @module compressed_bank_c_tiles $0E6216 $0ECBA6
; @developer_asset assets/source/graphics_banks/compressed_bank_c_tiles/bank.json $0E6216 $0E6D88
; @developer_asset assets/source/graphics_banks/compressed_bank_c_tiles/bank.json $0E6D88 $0E6F78
; @developer_asset assets/source/graphics_banks/compressed_bank_c_tiles/bank.json $0E6F78 $0E790A
; @developer_asset assets/source/graphics_banks/compressed_bank_c_tiles/bank.json $0E790A $0E7D42
; @developer_asset assets/source/graphics_banks/compressed_bank_c_tiles/bank.json $0E7D42 $0E8E30
; @developer_asset assets/source/graphics_banks/compressed_bank_c_tiles/bank.json $0E8E30 $0E91F0
; @developer_asset assets/source/graphics_banks/compressed_bank_c_tiles/bank.json $0E91F0 $0E9418
; @developer_asset assets/source/graphics_banks/compressed_bank_c_tiles/bank.json $0E9418 $0E9432
; @developer_asset assets/source/graphics_banks/compressed_bank_c_tiles/bank.json $0E9432 $0E944A
; @developer_asset assets/source/graphics_banks/compressed_bank_c_tiles/bank.json $0E944A $0E946A
; @developer_asset assets/source/graphics_banks/compressed_bank_c_tiles/bank.json $0E946A $0E94FC
; @developer_asset assets/source/graphics_banks/compressed_bank_c_tiles/bank.json $0E94FC $0E99C0
; @developer_asset assets/source/graphics_banks/compressed_bank_c_tiles/bank.json $0E99C0 $0E9CA0
; @developer_asset assets/source/graphics_banks/compressed_bank_c_tiles/bank.json $0E9CA0 $0E9F4C
; @developer_asset assets/source/graphics_banks/compressed_bank_c_tiles/bank.json $0E9F4C $0EA0BE
; @developer_asset assets/source/graphics_banks/compressed_bank_c_tiles/bank.json $0EA0BE $0EA4DE
; @developer_asset assets/source/graphics_banks/compressed_bank_c_tiles/bank.json $0EA4DE $0EB56C
; @developer_asset assets/source/graphics_banks/compressed_bank_c_tiles/bank.json $0EB56C $0EBE40
; @developer_asset assets/source/graphics_banks/compressed_bank_c_tiles/bank.json $0EBE40 $0EC012
; @developer_asset assets/source/graphics_banks/compressed_bank_c_tiles/bank.json $0EC012 $0EC3AA
; @developer_asset assets/source/graphics_banks/compressed_bank_c_tiles/bank.json $0EC3AA $0EC466
; @developer_asset assets/source/graphics_banks/compressed_bank_c_tiles/bank.json $0EC466 $0ECBA6

	phase	$0E6216

; @region graphics tile_stream_0E6216 $0E6216 $0E6D88
; 112 tiles, 3584 packed bytes, from a $6F count byte and 2929 bitstream bytes.
TileBitstream_EndingSequence_01:
	binclude	"../../../assets/generated/graphics_banks/compressed_bank_c_tiles/tile_stream_0E6216.bin",$000000,$000B72

; @region graphics ending_escape_central_flyer_tiles_vram3000 $0E6D88 $0E6F78
; 24 tiles, 768 packed bytes, from a $17 count byte and 495 bitstream bytes.
EndingEscape_CentralFlyerTiles_VRAM3000:
	binclude	"../../../assets/generated/graphics_banks/compressed_bank_c_tiles/ending_escape_central_flyer_tiles_vram3000.bin",$000000,$0001F0

; @region graphics selection_screen_p1_character_tile_bitstream $0E6F78 $0E790A
; 115 tiles, 3680 packed bytes, from a $72 count byte and 2449 bitstream bytes.
SharedPlayerCharacterTiles_P1:
	binclude	"../../../assets/generated/graphics_banks/compressed_bank_c_tiles/selection_screen_p1_character_tile_bitstream.bin",$000000,$000992

; @region graphics selection_screen_p2_character_tile_bitstream $0E790A $0E7D42
; 45 tiles, 1440 packed bytes, from a $2C count byte and 1079 bitstream bytes.
SharedPlayerCharacterTiles_P2:
	binclude	"../../../assets/generated/graphics_banks/compressed_bank_c_tiles/selection_screen_p2_character_tile_bitstream.bin",$000000,$000438

; @region graphics spaceflight_entry_tiles_vram9000 $0E7D42 $0E8E30
; 256 tiles, 8192 packed bytes, from a $FF count byte and 4333 bitstream bytes.
SharedSpaceflightEntryTiles_VRAM9000:
	binclude	"../../../assets/generated/graphics_banks/compressed_bank_c_tiles/spaceflight_entry_tiles_vram9000.bin",$000000,$0010EE

; @region graphics spaceflight_entry_tiles_vramb000 $0E8E30 $0E91F0
; 64 tiles, 2048 packed bytes, from a $3F count byte and 959 bitstream bytes.
SharedSpaceflightEntryTiles_VRAMB000:
	binclude	"../../../assets/generated/graphics_banks/compressed_bank_c_tiles/spaceflight_entry_tiles_vramb000.bin",$000000,$0003C0

; @region graphics spaceflight_entry_tiles_vramd180 $0E91F0 $0E9418
; 28 tiles, 896 packed bytes, from a $1B count byte and 551 bitstream bytes.
SharedSpaceflightEntryTiles_VRAMD180:
	binclude	"../../../assets/generated/graphics_banks/compressed_bank_c_tiles/spaceflight_entry_tiles_vramd180.bin",$000000,$000228

; @region graphics spaceflight_entry_tiles_vramd060 $0E9418 $0E9432
; 1 tile, 32 packed bytes, from a $00 count byte and 25 bitstream bytes.
SharedSpaceflightEntryTiles_VRAMD060:
	binclude	"../../../assets/generated/graphics_banks/compressed_bank_c_tiles/spaceflight_entry_tiles_vramd060.bin",$000000,$00001A

; @region graphics spaceflight_entry_tiles_vramd0e0 $0E9432 $0E944A
; 1 tile, 32 packed bytes, from a $00 count byte and 23 bitstream bytes.
SharedSpaceflightEntryTiles_VRAMD0E0:
	binclude	"../../../assets/generated/graphics_banks/compressed_bank_c_tiles/spaceflight_entry_tiles_vramd0e0.bin",$000000,$000018

; @region graphics spaceflight_entry_tiles_vramd160 $0E944A $0E946A
; 1 tile, 32 packed bytes, from a $00 count byte and 31 bitstream bytes.
SharedSpaceflightEntryTiles_VRAMD160:
	binclude	"../../../assets/generated/graphics_banks/compressed_bank_c_tiles/spaceflight_entry_tiles_vramd160.bin",$000000,$000020

; @region graphics ancient_ruins_warped_area_tiles_vram2da0 $0E946A $0E94FC
; 8 tiles, 256 packed bytes, from a $07 count byte and 145 bitstream bytes.
AncientRuins_WarpedAreaTiles_VRAM2DA0:
	binclude	"../../../assets/generated/graphics_banks/compressed_bank_c_tiles/ancient_ruins_warped_area_tiles_vram2da0.bin",$000000,$000092

; @region graphics underground_mine_professor_tiles_vramd900 $0E94FC $0E99C0
; 56 tiles, 1792 packed bytes, from a $37 count byte and 1219 bitstream bytes.
UndergroundMineProfessorTiles_VRAMD900:
	binclude	"../../../assets/generated/graphics_banks/compressed_bank_c_tiles/underground_mine_professor_tiles_vramd900.bin",$000000,$0004C4

; @region graphics ancient_ruins_opening_forest_tiles_vramd6a0 $0E99C0 $0E9CA0
; 33 tiles, 1056 packed bytes, from a $20 count byte and 735 bitstream bytes.
SharedAncientRuinsOpeningForest_Tiles_VRAMD6A0:
	binclude	"../../../assets/generated/graphics_banks/compressed_bank_c_tiles/ancient_ruins_opening_forest_tiles_vramd6a0.bin",$000000,$0002E0

; @region graphics shared_common_stage_tiles_vramdac0 $0E9CA0 $0E9F4C
; 42 tiles, 1344 packed bytes, from a $29 count byte and 683 bitstream bytes.
SharedCommonStageTiles_VRAMDAC0:
	binclude	"../../../assets/generated/graphics_banks/compressed_bank_c_tiles/shared_common_stage_tiles_vramdac0.bin",$000000,$0002AC

; @region graphics flying_battleship_default_tiles_vramd800 $0E9F4C $0EA0BE
; 18 tiles, 576 packed bytes, from a $11 count byte and 369 bitstream bytes.
FlyingBattleshipDefaultTiles_VRAMD800:
	binclude	"../../../assets/generated/graphics_banks/compressed_bank_c_tiles/flying_battleship_default_tiles_vramd800.bin",$000000,$000172

; @region graphics flying_battleship_lower_area_tiles_vramd800 $0EA0BE $0EA4DE
; 49 tiles, 1568 packed bytes, from a $30 count byte and 1055 bitstream bytes.
FlyingBattleshipLowerAreaTiles_VRAMD800:
	binclude	"../../../assets/generated/graphics_banks/compressed_bank_c_tiles/flying_battleship_lower_area_tiles_vramd800.bin",$000000,$000420

; @region graphics shared_stage_common_tiles_primary_tile_stream $0EA4DE $0EB56C
; 256 tiles, 8192 packed bytes, from a $FF count byte and 4237 bitstream bytes.
SharedStageCommonTiles_Primary:
	binclude	"../../../assets/generated/graphics_banks/compressed_bank_c_tiles/shared_stage_common_tiles_primary_tile_stream.bin",$000000,$00108E

; @region graphics shared_stage_common_tiles_secondary_tile_stream $0EB56C $0EBE40
; 127 tiles, 4064 packed bytes, from a $7E count byte and 2259 bitstream bytes.
SharedStageCommonTiles_Secondary:
	binclude	"../../../assets/generated/graphics_banks/compressed_bank_c_tiles/shared_stage_common_tiles_secondary_tile_stream.bin",$000000,$0008D4

; @region graphics shared_ancient_ruins_common_tile_stream $0EBE40 $0EC012
; 28 tiles, 896 packed bytes, from a $1B count byte and 465 bitstream bytes.
SharedAncientRuinsCommonTiles:
	binclude	"../../../assets/generated/graphics_banks/compressed_bank_c_tiles/shared_ancient_ruins_common_tile_stream.bin",$000000,$0001D2

; @region graphics ancient_ruins_opening_forest_tiles_vram2da0 $0EC012 $0EC3AA
; 48 tiles, 1536 packed bytes, from a $2F count byte and 919 bitstream bytes.
SharedAncientRuinsOpeningForest_Tiles_VRAM2DA0:
	binclude	"../../../assets/generated/graphics_banks/compressed_bank_c_tiles/ancient_ruins_opening_forest_tiles_vram2da0.bin",$000000,$000398

; @region graphics ancient_ruins_warped_area_tiles_vram2ea0 $0EC3AA $0EC466
; 8 tiles, 256 packed bytes, from a $07 count byte and 187 bitstream bytes.
AncientRuins_WarpedAreaTiles_VRAM2EA0:
	binclude	"../../../assets/generated/graphics_banks/compressed_bank_c_tiles/ancient_ruins_warped_area_tiles_vram2ea0.bin",$000000,$0000BC

; @region graphics shared_dice_palace_valvalion_tile_stream $0EC466 $0ECBA6
; 107 tiles, 3424 packed bytes, from a $6A count byte and 1855 bitstream bytes.
SharedDicePalaceValvalionTiles:
	binclude	"../../../assets/generated/graphics_banks/compressed_bank_c_tiles/shared_dice_palace_valvalion_tile_stream.bin",$000000,$000740

	dephase
