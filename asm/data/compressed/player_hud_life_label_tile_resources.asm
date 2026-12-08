; Player HUD LIFE-label tiles.
;
; TitleMenu_LoadAuxTilesIfEnabled installs these five tiles at VRAM $FC00,
; tile indices $7E0-$7E4. PlayerHud_VitalityPrefix references those exact
; indices and spells LIFE. The indexed PNG uses the title/menu line-3 palette
; for preview; its indices, not those RGB values, are authoritative.
; @module player_hud_life_label_tile_resources $0D5F9E $0D5FD0
; @developer_asset assets/source/player_hud_life_tiles/life.png $0D5F9E $0D5FD0
; @developer_asset assets/source/player_hud_life_tiles/compression.json $0D5F9E $0D5FD0

	phase	$0D5F9E

; @region graphics player_hud_life_label_tile_bitstream $0D5F9E $0D5FD0
PlayerHudLifeLabelTileBitstream:
	binclude	"../../../assets/generated/player_hud_life_tiles/life.bin",$000000,$000032

	dephase
