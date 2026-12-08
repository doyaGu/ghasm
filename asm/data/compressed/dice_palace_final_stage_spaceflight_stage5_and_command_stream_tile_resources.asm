; 10 tile bitstreams stored back to back at $0F64DC-$0F9ADC.
;
; Tile graphics are authored in the module atlas under assets/source/graphics_banks.
; bank.json preserves each stream boundary and compression topology, so the
; indexed pixels rebuild the exact encoded bytes without reading the ROM.
; Byte-token streams in mixed modules remain raw until their decoded structures
; receive an appropriate developer format.
; @module dice_palace_final_stage_spaceflight_stage5_and_command_stream_tile_resources $0F64DC $0F9ADC
; @developer_asset assets/source/graphics_banks/dice_palace_final_stage_spaceflight_stage5_and_command_stream_tile_resources/bank.json $0F64DC $0F64F8
; @developer_asset assets/source/graphics_banks/dice_palace_final_stage_spaceflight_stage5_and_command_stream_tile_resources/bank.json $0F64F8 $0F6B0C
; @developer_asset assets/source/graphics_banks/dice_palace_final_stage_spaceflight_stage5_and_command_stream_tile_resources/bank.json $0F6B0C $0F6EFC
; @developer_asset assets/source/graphics_banks/dice_palace_final_stage_spaceflight_stage5_and_command_stream_tile_resources/bank.json $0F6EFC $0F8242
; @developer_asset assets/source/graphics_banks/dice_palace_final_stage_spaceflight_stage5_and_command_stream_tile_resources/bank.json $0F8242 $0F8C48
; @developer_asset assets/source/graphics_banks/dice_palace_final_stage_spaceflight_stage5_and_command_stream_tile_resources/bank.json $0F8C48 $0F8CC2
; @developer_asset assets/source/graphics_banks/dice_palace_final_stage_spaceflight_stage5_and_command_stream_tile_resources/bank.json $0F8CC2 $0F9680
; @developer_asset assets/source/graphics_banks/dice_palace_final_stage_spaceflight_stage5_and_command_stream_tile_resources/bank.json $0F9680 $0F9814
; @developer_asset assets/source/graphics_banks/dice_palace_final_stage_spaceflight_stage5_and_command_stream_tile_resources/bank.json $0F9814 $0F9960
; @developer_asset assets/source/graphics_banks/dice_palace_final_stage_spaceflight_stage5_and_command_stream_tile_resources/bank.json $0F9960 $0F9ADC

	phase	$0F64DC

; @region graphics dice_palace_black_beat_tiles_vram71e0 $0F64DC $0F64F8
; 1 tile, 32 packed bytes, from a $00 count byte and 27 bitstream bytes.
DicePalaceResource_BlackBeatTiles_VRAM71E0:
	binclude	"../../../assets/generated/graphics_banks/dice_palace_final_stage_spaceflight_stage5_and_command_stream_tile_resources/dice_palace_black_beat_tiles_vram71e0.bin",$000000,$00001C

; @region graphics dice_palace_minion_soldier_phantom_tiles_vram6000 $0F64F8 $0F6B0C
; 87 tiles, 2784 packed bytes, from a $56 count byte and 1555 bitstream bytes.
DicePalaceResource_MinionSoldierPhantomTiles_VRAM6000:
	binclude	"../../../assets/generated/graphics_banks/dice_palace_final_stage_spaceflight_stage5_and_command_stream_tile_resources/dice_palace_minion_soldier_phantom_tiles_vram6000.bin",$000000,$000614

; @region graphics command_stream_late_encounter_tiles_vram8000 $0F6B0C $0F6EFC
; 56 tiles, 1792 packed bytes, from a $37 count byte and 1007 bitstream bytes.
CommandStream_LateEncounterTiles_VRAM8000:
	binclude	"../../../assets/generated/graphics_banks/dice_palace_final_stage_spaceflight_stage5_and_command_stream_tile_resources/command_stream_late_encounter_tiles_vram8000.bin",$000000,$0003F0

; @region graphics final_stage_default_tiles_vram6000 $0F6EFC $0F8242
; 256 tiles, 8192 packed bytes, from a $FF count byte and 4933 bitstream bytes.
FinalStage_DefaultTiles_VRAM6000:
	binclude	"../../../assets/generated/graphics_banks/dice_palace_final_stage_spaceflight_stage5_and_command_stream_tile_resources/final_stage_default_tiles_vram6000.bin",$000000,$001346

; @region graphics final_stage_default_tiles_vram8000 $0F8242 $0F8C48
; 121 tiles, 3872 packed bytes, from a $78 count byte and 2565 bitstream bytes.
FinalStage_DefaultTiles_VRAM8000:
	binclude	"../../../assets/generated/graphics_banks/dice_palace_final_stage_spaceflight_stage5_and_command_stream_tile_resources/final_stage_default_tiles_vram8000.bin",$000000,$000A06

; @region graphics shared_spaceflight_entry_tiles_vramd560 $0F8C48 $0F8CC2
; 10 tiles, 320 packed bytes, from a $09 count byte and 121 bitstream bytes.
SharedSpaceflightEntryTiles_VRAMD560:
	binclude	"../../../assets/generated/graphics_banks/dice_palace_final_stage_spaceflight_stage5_and_command_stream_tile_resources/shared_spaceflight_entry_tiles_vramd560.bin",$000000,$00007A

; @region graphics stage5_tiles_vram5000 $0F8CC2 $0F9680
; 127 tiles, 4064 packed bytes, from a $7E count byte and 2493 bitstream bytes.
Stage5Tiles_VRAM5000:
	binclude	"../../../assets/generated/graphics_banks/dice_palace_final_stage_spaceflight_stage5_and_command_stream_tile_resources/stage5_tiles_vram5000.bin",$000000,$0009BE

; @region graphics spaceflight_late_sequence_tiles_vram8400 $0F9680 $0F9814
; 19 tiles, 608 packed bytes, from a $12 count byte and 403 bitstream bytes.
SpaceflightLateSequence_VRAM8400TileGraphics:
	binclude	"../../../assets/generated/graphics_banks/dice_palace_final_stage_spaceflight_stage5_and_command_stream_tile_resources/spaceflight_late_sequence_tiles_vram8400.bin",$000000,$000194

; @region graphics spaceflight_late_sequence_scale6000_tile_stream $0F9814 $0F9960
; 16 tiles, 512 packed bytes, from a $0F count byte and 331 bitstream bytes.
SpaceflightLateSequence_Scale6000TileGraphics:
	binclude	"../../../assets/generated/graphics_banks/dice_palace_final_stage_spaceflight_stage5_and_command_stream_tile_resources/spaceflight_late_sequence_scale6000_tile_stream.bin",$000000,$00014C

; @region graphics command_stream_opening_tiles_vram8000 $0F9960 $0F9ADC
; 18 tiles, 576 packed bytes, from a $11 count byte and 379 bitstream bytes.
CommandStream_OpeningTiles_VRAM8000:
	binclude	"../../../assets/generated/graphics_banks/dice_palace_final_stage_spaceflight_stage5_and_command_stream_tile_resources/command_stream_opening_tiles_vram8000.bin",$000000,$00017C

	dephase
