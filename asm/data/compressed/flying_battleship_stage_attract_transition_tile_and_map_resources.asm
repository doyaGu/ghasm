; 16 tile bitstreams and 1 byte-token stream stored back to back at $094758-$09BA43.
;
; Tile graphics are authored in the module atlas under assets/source/graphics_banks.
; bank.json preserves each stream boundary and compression topology, so the
; indexed pixels rebuild the exact encoded bytes without reading the ROM.
; Byte-token map streams use the shared scene_maps source; their command-list
; RAM destinations prove the record types and exact token recipes rebuild them.
; @module flying_battleship_stage_attract_transition_tile_and_map_resources $094758 $09BA44
; @developer_asset assets/source/graphics_banks/flying_battleship_stage_attract_transition_tile_and_map_resources/bank.json $094758 $095096
; @developer_asset assets/source/graphics_banks/flying_battleship_stage_attract_transition_tile_and_map_resources/bank.json $095096 $0958E2
; @developer_asset assets/source/graphics_banks/flying_battleship_stage_attract_transition_tile_and_map_resources/bank.json $0958E2 $0963AA
; @developer_asset assets/source/graphics_banks/flying_battleship_stage_attract_transition_tile_and_map_resources/bank.json $0963AA $0965B2
; @developer_asset assets/source/graphics_banks/flying_battleship_stage_attract_transition_tile_and_map_resources/bank.json $0965B2 $096B3C
; @developer_asset assets/source/graphics_banks/flying_battleship_stage_attract_transition_tile_and_map_resources/bank.json $096B3C $0977D2
; @developer_asset assets/source/graphics_banks/flying_battleship_stage_attract_transition_tile_and_map_resources/bank.json $0977D2 $097C00
; @developer_asset assets/source/graphics_banks/flying_battleship_stage_attract_transition_tile_and_map_resources/bank.json $097C00 $097EC2
; @developer_asset assets/source/graphics_banks/flying_battleship_stage_attract_transition_tile_and_map_resources/bank.json $097EC2 $097F4E
; @developer_asset assets/source/graphics_banks/flying_battleship_stage_attract_transition_tile_and_map_resources/bank.json $097F4E $0985FC
; @developer_asset assets/source/graphics_banks/flying_battleship_stage_attract_transition_tile_and_map_resources/bank.json $0985FC $0993EE
; @developer_asset assets/source/graphics_banks/flying_battleship_stage_attract_transition_tile_and_map_resources/bank.json $0993EE $0994A2
; @developer_asset assets/source/graphics_banks/flying_battleship_stage_attract_transition_tile_and_map_resources/bank.json $0994A2 $099944
; @developer_asset assets/source/graphics_banks/flying_battleship_stage_attract_transition_tile_and_map_resources/bank.json $099944 $09A27A
; @developer_asset assets/source/graphics_banks/flying_battleship_stage_attract_transition_tile_and_map_resources/bank.json $09A27A $09AB7A
; @developer_asset assets/source/graphics_banks/flying_battleship_stage_attract_transition_tile_and_map_resources/bank.json $09AB7A $09B0A8
; @developer_asset assets/source/scene_maps/maps.json $09B0A8 $09BA43

	phase	$094758

; @region graphics flying_battleship_stage_tiles_vram0a00 $094758 $095096
; 128 tiles, 4096 packed bytes, from a $7F count byte and 2365 bitstream bytes.
FlyingBattleshipStageTiles_VRAM0A00:
	binclude	"../../../assets/generated/graphics_banks/flying_battleship_stage_attract_transition_tile_and_map_resources/flying_battleship_stage_tiles_vram0a00.bin",$000000,$00093E

; @region graphics flying_battleship_stage_tiles_vram2020 $095096 $0958E2
; 119 tiles, 3808 packed bytes, from a $76 count byte and 2123 bitstream bytes.
FlyingBattleshipStageTiles_VRAM2020:
	binclude	"../../../assets/generated/graphics_banks/flying_battleship_stage_attract_transition_tile_and_map_resources/flying_battleship_stage_tiles_vram2020.bin",$000000,$00084C

; @region graphics flying_battleship_alternate_tiles_vram0a00 $0958E2 $0963AA
; 146 tiles, 4672 packed bytes, from a $91 count byte and 2759 bitstream bytes.
FlyingBattleshipAlternateTiles_VRAM0A00:
	binclude	"../../../assets/generated/graphics_banks/flying_battleship_stage_attract_transition_tile_and_map_resources/flying_battleship_alternate_tiles_vram0a00.bin",$000000,$000AC8

; @region graphics shared_flying_battleship_tiles_vram1c40 $0963AA $0965B2
; 31 tiles, 992 packed bytes, from a $1E count byte and 519 bitstream bytes.
SharedFlyingBattleshipTiles_VRAM1C40:
	binclude	"../../../assets/generated/graphics_banks/flying_battleship_stage_attract_transition_tile_and_map_resources/shared_flying_battleship_tiles_vram1c40.bin",$000000,$000208

; @region graphics flying_battleship_stage_tiles_vram2f00 $0965B2 $096B3C
; 107 tiles, 3424 packed bytes, from a $6A count byte and 1417 bitstream bytes.
FlyingBattleshipStageTiles_VRAM2F00:
	binclude	"../../../assets/generated/graphics_banks/flying_battleship_stage_attract_transition_tile_and_map_resources/flying_battleship_stage_tiles_vram2f00.bin",$000000,$00058A

; @region graphics flying_battleship_stage_tiles_vram4300 $096B3C $0977D2
; 230 tiles, 7360 packed bytes, from a $E5 count byte and 3221 bitstream bytes.
FlyingBattleshipStageTiles_VRAM4300:
	binclude	"../../../assets/generated/graphics_banks/flying_battleship_stage_attract_transition_tile_and_map_resources/flying_battleship_stage_tiles_vram4300.bin",$000000,$000C96

; @region graphics flying_battleship_stage_tiles_vram0020 $0977D2 $097C00
; 79 tiles, 2528 packed bytes, from a $4E count byte and 1069 bitstream bytes.
FlyingBattleshipStageTiles_VRAM0020:
	binclude	"../../../assets/generated/graphics_banks/flying_battleship_stage_attract_transition_tile_and_map_resources/flying_battleship_stage_tiles_vram0020.bin",$000000,$00042E

; @region graphics flying_battleship_stage_tiles_vram3c60 $097C00 $097EC2
; 53 tiles, 1696 packed bytes, from a $34 count byte and 705 bitstream bytes.
FlyingBattleshipStageTiles_VRAM3C60:
	binclude	"../../../assets/generated/graphics_banks/flying_battleship_stage_attract_transition_tile_and_map_resources/flying_battleship_stage_tiles_vram3c60.bin",$000000,$0002C2

; @region graphics shared_flying_battleship_attract_tile_stream $097EC2 $097F4E
; 8 tiles, 256 packed bytes, from a $07 count byte and 139 bitstream bytes.
SharedFlyingBattleshipAttractTiles:
	binclude	"../../../assets/generated/graphics_banks/flying_battleship_stage_attract_transition_tile_and_map_resources/shared_flying_battleship_attract_tile_stream.bin",$000000,$00008C

; @region graphics flying_battleship_alternate_tiles_vram2020 $097F4E $0985FC
; 128 tiles, 4096 packed bytes, from a $7F count byte and 1709 bitstream bytes.
FlyingBattleshipAlternateTiles_VRAM2020:
	binclude	"../../../assets/generated/graphics_banks/flying_battleship_stage_attract_transition_tile_and_map_resources/flying_battleship_alternate_tiles_vram2020.bin",$000000,$0006AE

; @region graphics flying_battleship_lower_area_tiles_vram3020 $0985FC $0993EE
; 256 tiles, 8192 packed bytes, from a $FF count byte and 3569 bitstream bytes.
FlyingBattleshipLowerAreaTiles_VRAM3020:
	binclude	"../../../assets/generated/graphics_banks/flying_battleship_stage_attract_transition_tile_and_map_resources/flying_battleship_lower_area_tiles_vram3020.bin",$000000,$000DF2

; @region graphics flying_battleship_transition_tiles_vram5020 $0993EE $0994A2
; 13 tiles, 416 packed bytes, from a $0C count byte and 179 bitstream bytes.
FlyingBattleshipTransitionTiles_VRAM5020:
	binclude	"../../../assets/generated/graphics_banks/flying_battleship_stage_attract_transition_tile_and_map_resources/flying_battleship_transition_tiles_vram5020.bin",$000000,$0000B4

; @region graphics flying_battleship_transition_tiles_vram44e0 $0994A2 $099944
; 81 tiles, 2592 packed bytes, from a $50 count byte and 1185 bitstream bytes.
FlyingBattleshipTransitionTiles_VRAM44E0:
	binclude	"../../../assets/generated/graphics_banks/flying_battleship_stage_attract_transition_tile_and_map_resources/flying_battleship_transition_tiles_vram44e0.bin",$000000,$0004A2

; @region graphics flying_battleship_transition_tiles_vram3020 $099944 $09A27A
; 162 tiles, 5184 packed bytes, from a $A1 count byte and 2357 bitstream bytes.
FlyingBattleshipTransitionTiles_VRAM3020:
	binclude	"../../../assets/generated/graphics_banks/flying_battleship_stage_attract_transition_tile_and_map_resources/flying_battleship_transition_tiles_vram3020.bin",$000000,$000936

; @region graphics flying_battleship_horizontal_tiles_vram3020 $09A27A $09AB7A
; 166 tiles, 5312 packed bytes, from a $A5 count byte and 2303 bitstream bytes.
FlyingBattleshipHorizontalTiles_VRAM3020:
	binclude	"../../../assets/generated/graphics_banks/flying_battleship_stage_attract_transition_tile_and_map_resources/flying_battleship_horizontal_tiles_vram3020.bin",$000000,$000900

; @region graphics flying_battleship_horizontal_tiles_vram5420 $09AB7A $09B0A8
; 95 tiles, 3040 packed bytes, from a $5E count byte and 1325 bitstream bytes.
FlyingBattleshipHorizontalTiles_VRAM5420:
	binclude	"../../../assets/generated/graphics_banks/flying_battleship_stage_attract_transition_tile_and_map_resources/flying_battleship_horizontal_tiles_vram5420.bin",$000000,$00052E

; @region structured_data flying_battleship_foreground_metatile_byte_stream $09B0A8 $09BA43
; $0999 payload bytes decode to 4992.
; Loaded at $FFFF4000: 4x4 records of big-endian VDP tile-attribute words.
FlyingBattleship_ForegroundMetatiles:
	binclude	"../../../assets/generated/scene_maps/flying_battleship_foreground_metatile_byte_stream.bin",$000000,$00099B

; @region padding compressed_stream_alignment_09BA43 $09BA43 $09BA44
CompressedStreamAlignment_FlyingBattleshipStageAttractTransitionTileAndMapResources_01:
	dc.b	$FF	; align the following resource to an even ROM address

	dephase
