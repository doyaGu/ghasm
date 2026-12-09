; Player HUD portrait art.
;
; Each ignored indexed PNG is a 3x2 tile image using the real P1 HUD palette
; line at $0BBEAC. The game may display the same indices through the P2 palette
; at $0BBECC. The resource encoder restores the original $00C0 length prefix.
; @module player_hud_portraits $08038A $080692
; @developer_asset assets/source/player_hud/choice0_normal.png $08038A $08044C
; @developer_asset assets/source/player_hud/choice0_damaged.png $08044C $08050E
; @developer_asset assets/source/player_hud/choice1_normal.png $08050E $0805D0
; @developer_asset assets/source/player_hud/choice1_damaged.png $0805D0 $080692

	phase	$08038A

; @region graphics player_hud_portrait_choice0_normal_tiles $08038A $08044C
PlayerHud_PortraitChoice0Normal:
	binclude	"../../../assets/generated/player_hud/choice0_normal.bin",$0000,$00C2

; @region graphics player_hud_portrait_choice0_damaged_tiles $08044C $08050E
PlayerHud_PortraitChoice0Damaged:
	binclude	"../../../assets/generated/player_hud/choice0_damaged.bin",$0000,$00C2

; @region graphics player_hud_portrait_choice1_normal_tiles $08050E $0805D0
PlayerHud_PortraitChoice1Normal:
	binclude	"../../../assets/generated/player_hud/choice1_normal.bin",$0000,$00C2

; @region graphics player_hud_portrait_choice1_damaged_tiles $0805D0 $080692
PlayerHud_PortraitChoice1Damaged:
	binclude	"../../../assets/generated/player_hud/choice1_damaged.bin",$0000,$00C2

	dephase
