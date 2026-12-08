; Three command-loaded tile banks followed by three byte-token map streams.
;
; The indexed PNG atlases preserve tile order and palette indices. Their
; neutral preview palette deliberately does not claim one CRAM line because
; the map attributes select among all four lines. The byte-token streams remain
; raw until their metatile/chunk structures have a matching encoder.
; @module shared_scene_title_menu_tile_and_map_resources $080E86 $084A54
; @developer_asset assets/source/shared_scene_tiles_0000_080E86/tiles.png $080E86 $082208
; @developer_asset assets/source/shared_scene_tiles_0000_080E86/compression.json $080E86 $082208
; @developer_asset assets/source/shared_scene_tiles_2000_082208/tiles.png $082208 $0829DE
; @developer_asset assets/source/shared_scene_tiles_2000_082208/compression.json $082208 $0829DE
; @developer_asset assets/source/title_menu_tiles_4000_0829DE/tiles.png $0829DE $083590
; @developer_asset assets/source/title_menu_tiles_4000_0829DE/compression.json $0829DE $083590
; @developer_asset assets/source/scene_map_083590/maps.json $083590 $0842C4
; @developer_asset assets/source/scene_map_083590/compression.json $083590 $0842C4
; @developer_asset assets/source/scene_map_083590/maps.json $0842C4 $0849E0
; @developer_asset assets/source/scene_map_083590/compression.json $0842C4 $0849E0
; @developer_asset assets/source/scene_map_083590/maps.json $0849E0 $084A53
; @developer_asset assets/source/scene_map_083590/compression.json $0849E0 $084A53

	phase	$080E86

; @region graphics shared_scene_tiles_0000_bitstream $080E86 $082208
; Shared by the title/menu list and the structurally parallel list at $01E0FA.
SharedSceneTiles_VRAM0000:
	binclude	"../../../assets/generated/shared_scene_tiles_0000_080E86/tiles.bin",$000000,$001382

; @region graphics shared_scene_tiles_2000_bitstream $082208 $0829DE
; Shared by the same two lists and always loaded at VRAM $2000.
SharedSceneTiles_VRAM2000:
	binclude	"../../../assets/generated/shared_scene_tiles_2000_082208/tiles.bin",$000000,$0007D6

; @region graphics title_menu_tiles_4000_bitstream $0829DE $083590
; The title/menu resource list loads this bank at VRAM $4000.
TitleMenuTiles_VRAM4000:
	binclude	"../../../assets/generated/title_menu_tiles_4000_0829DE/tiles.bin",$000000,$000BB2

; @region structured_data scene_map_foreground_metatiles_stream $083590 $0842C4
; 167 records, each sixteen big-endian Mega Drive tile attributes in a 4x4 grid.
SceneMapForegroundMetatilesStream:
	binclude	"../../../assets/generated/scene_map_083590/foreground_metatiles.bin",$000000,$000D34

; @region structured_data scene_map_background_metatiles_stream $0842C4 $0849E0
; 94 records in the same 4x4 tile-attribute format.
SceneMapBackgroundMetatilesStream:
	binclude	"../../../assets/generated/scene_map_083590/background_metatiles.bin",$000000,$00071C

; @region structured_data scene_map_foreground_chunks_stream $0849E0 $084A53
; Four 8x8 grids of byte-sized foreground metatile indices.
SceneMapForegroundChunksStream:
	binclude	"../../../assets/generated/scene_map_083590/foreground_chunks.bin",$000000,$000073

; @region padding compressed_stream_alignment_084A53 $084A53 $084A54
CompressedStreamAlignment_SharedSceneTitleMenuTileAndMapResources_01:
	dc.b	$FF	; align the following resource to an even ROM address

	dephase
