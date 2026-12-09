; Thirty consecutive hardware CRAM words used by the Seven Force angle-follow scene.
; The block is not a complete multiple of one 16-colour line, so its exact
; physical extent is retained rather than padded.
; @module seven_force_angle_follow_palette_block $027FDA $028016

	phase	$027FDA

; @region palette seven_force_angle_follow_palette_block $027FDA $028016
; @developer_asset assets/source/palettes/standalone/seven_force_angle_follow_palette_block_027FDA.json $027FDA $028016
SevenForce_AngleFollowPaletteBlock:
	binclude	"../../../assets/generated/palettes/seven_force_angle_follow_palette_block_027FDA.bin"

	dephase
