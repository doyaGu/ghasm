; 1 tile bitstream stored back to back at $0FAD16-$0FB66A.
;
; Tile graphics are authored in the module atlas under assets/source/graphics_banks.
; bank.json preserves each stream boundary and compression topology, so the
; indexed pixels rebuild the exact encoded bytes without reading the ROM.
; Byte-token streams in mixed modules remain raw until their decoded structures
; receive an appropriate developer format.
; @module angle_follow_formation_scene_tile_resources $0FAD16 $0FB66A
; @developer_asset assets/source/graphics_banks/angle_follow_formation_scene_tile_resources/bank.json $0FAD16 $0FB66A

	phase	$0FAD16

; @region graphics angle_follow_formation_scene_tiles_vram6000 $0FAD16 $0FB66A
; 122 tiles, 3904 packed bytes, from a $79 count byte and 2387 bitstream bytes.
AngleFollowFormationSceneTiles_VRAM6000:
	binclude	"../../../assets/generated/graphics_banks/angle_follow_formation_scene_tile_resources/angle_follow_formation_scene_tiles_vram6000.bin",$000000,$000954

	dephase
