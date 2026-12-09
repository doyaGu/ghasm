; SEGA startup logo resources.
;
; Dynamic BizHawk evidence confirms:
; - the 48 tile attributes form a 12x4 Plane-A layout with a $80-byte row stride;
; - the 48 packed 4bpp tiles are the source sampled by sega_logo_effect.asm;
; - palette line 0 is loaded from Palette_SEGALogo, with color 15 changed to
;   white at runtime for the USA build so the small "TM" remains visible.
;
; `make import-assets` creates an editable indexed PNG plus native palette and
; tilemap JSON under ignored assets/source/. The resource pipeline encodes those
; files into ignored assets/generated/ inputs; normal builds never read the ROM.
; @module sega_logo_resources $0D5FD0 $0D6650
; @developer_asset assets/source/sega_logo/palette.json $0D5FD0 $0D5FF0
; @developer_asset assets/source/sega_logo/tilemap.json $0D5FF0 $0D6050
; @developer_asset assets/source/sega_logo/logo.png $0D6050 $0D6650

	phase	$0D5FD0

; @region palette sega_logo_palette $0D5FD0 $0D5FF0
Palette_SEGALogo:
	binclude	"../../../assets/generated/sega_logo/palette.bin",$000000,$000020

; @region graphics sega_logo_tile_attributes $0D5FF0 $0D6050
Map_SEGALogo:
	binclude	"../../../assets/generated/sega_logo/tilemap.bin",$000000,$000060

; @region graphics sega_logo_4bpp_tiles $0D6050 $0D6650
Art_SEGALogo:
	binclude	"../../../assets/generated/sega_logo/tiles.bin",$000000,$000600

	dephase
