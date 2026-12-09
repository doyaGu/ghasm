; Four complete 16-colour CRAM lines loaded by the Treasure logo sequence.
; Values use the Mega Drive's native 0BGR word representation.
; @module treasure_logo_palette $062CF8 $062D78

	phase	$062CF8

; @region palette treasure_logo_palette $062CF8 $062D78
; @developer_asset assets/source/palettes/standalone/treasure_logo.json $062CF8 $062D78
TreasureLogo_InitialPaletteLines:
	binclude	"../../../assets/generated/palettes/treasure_logo.bin",$00,$40
TreasureLogo_FadeTargetPaletteLines:
	binclude	"../../../assets/generated/palettes/treasure_logo.bin",$40,$40

	dephase
