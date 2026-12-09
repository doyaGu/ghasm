; Shared HUD glyph and decoration tiles.
;
; The ignored indexed PNG is a 14x2 tile sheet using the real P1 HUD palette
; at $0BBEAC. The resource encoder restores the original $0380 length prefix.
; @module player_hud_shared_tiles $0D5C1C $0D5F9E
; @developer_asset assets/source/player_hud/shared_tiles.png $0D5C1C $0D5F9E

	phase	$0D5C1C

; @region graphics player_hud_shared_tiles $0D5C1C $0D5F9E
PlayerHud_SharedTiles:
	binclude	"../../../assets/generated/player_hud/shared_tiles.bin",$0000,$0382

	dephase
