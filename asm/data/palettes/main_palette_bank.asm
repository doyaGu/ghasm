; Thirty-three complete Mega Drive CRAM lines followed by bank alignment fill.
;
; The ignored developer source is native 0BGR JSON. The resource pipeline emits
; one binary bank; labels remain at each line because palette pointer tables
; address individual rows. The GAME OVER palette table selects rows here.
; The two final rows were previously mistaken for compressed tile data; every
; word is a legal native CRAM value and the following $D4 bytes are all $FF.
; No direct pointer to those final rows is currently known, so their names stay
; positional rather than assigning a scene or character.
; @module main_palette_bank $0BBB0C $0BC000
; @developer_asset assets/source/palettes/main_palette_bank.json $0BBB0C $0BBF2C

	phase	$0BBB0C

; @region palette main_palette_bank $0BBB0C $0BBF2C
GameOverContinue_PaletteLine0:
	binclude	"../../../assets/generated/palettes/main_palette_bank.bin",$000,$020
Startup_PaletteLine0:
	binclude	"../../../assets/generated/palettes/main_palette_bank.bin",$020,$020
Startup_PaletteLine1:
	binclude	"../../../assets/generated/palettes/main_palette_bank.bin",$040,$020
PaletteLine_PlayerAndStageSelectionStates_01:
	binclude	"../../../assets/generated/palettes/main_palette_bank.bin",$060,$020
PaletteLine_PlayerAndStageSelectionStates_03:
	binclude	"../../../assets/generated/palettes/main_palette_bank.bin",$080,$020
PaletteLine_PlayerAndStageSelectionStates_02:
	binclude	"../../../assets/generated/palettes/main_palette_bank.bin",$0A0,$020
GameOverContinue_PaletteLine1:
	binclude	"../../../assets/generated/palettes/main_palette_bank.bin",$0C0,$020
TitleMenu_PaletteLine0:
	binclude	"../../../assets/generated/palettes/main_palette_bank.bin",$0E0,$020
TitleMenu_PaletteLine1:
	binclude	"../../../assets/generated/palettes/main_palette_bank.bin",$100,$020
TitleMenu_PaletteLine3:
	binclude	"../../../assets/generated/palettes/main_palette_bank.bin",$120,$020
AncientRuins_PaletteLine0:
	binclude	"../../../assets/generated/palettes/main_palette_bank.bin",$140,$020
AncientRuins_PaletteLine1:
	binclude	"../../../assets/generated/palettes/main_palette_bank.bin",$160,$020
UndergroundMine_PaletteLine0:
	binclude	"../../../assets/generated/palettes/main_palette_bank.bin",$180,$020
UndergroundMine_PaletteLine1:
	binclude	"../../../assets/generated/palettes/main_palette_bank.bin",$1A0,$020
FlyingBattleship_PaletteLine0:
	binclude	"../../../assets/generated/palettes/main_palette_bank.bin",$1C0,$020
FlyingBattleship_PaletteLine1:
	binclude	"../../../assets/generated/palettes/main_palette_bank.bin",$1E0,$020
DicePalace_PaletteLine0:
	binclude	"../../../assets/generated/palettes/main_palette_bank.bin",$200,$020
DicePalace_PaletteLine1:
	binclude	"../../../assets/generated/palettes/main_palette_bank.bin",$220,$020
Stage5_PaletteLine0:
	binclude	"../../../assets/generated/palettes/main_palette_bank.bin",$240,$020
Stage5_PaletteLine1:
	binclude	"../../../assets/generated/palettes/main_palette_bank.bin",$260,$020
Spaceflight_PrimaryPaletteLine0:
	binclude	"../../../assets/generated/palettes/main_palette_bank.bin",$280,$020
Spaceflight_PrimaryPaletteLine1:
	binclude	"../../../assets/generated/palettes/main_palette_bank.bin",$2A0,$020
Spaceflight_AlternatePaletteLine0:
	binclude	"../../../assets/generated/palettes/main_palette_bank.bin",$2C0,$020
Spaceflight_AlternatePaletteLine1:
	binclude	"../../../assets/generated/palettes/main_palette_bank.bin",$2E0,$020
Spaceflight_LateSequencePaletteLine0:
	binclude	"../../../assets/generated/palettes/main_palette_bank.bin",$300,$020
Spaceflight_LateSequencePaletteLine1:
	binclude	"../../../assets/generated/palettes/main_palette_bank.bin",$320,$020
FinalStage_PaletteLine0:
	binclude	"../../../assets/generated/palettes/main_palette_bank.bin",$340,$020
FinalStage_DefaultPaletteLine1:
	binclude	"../../../assets/generated/palettes/main_palette_bank.bin",$360,$020
FinalStage_ArenaPaletteLine1:
	binclude	"../../../assets/generated/palettes/main_palette_bank.bin",$380,$020
Shared_PaletteLine2:
	binclude	"../../../assets/generated/palettes/main_palette_bank.bin",$3A0,$020
Shared_PaletteLine3:
	binclude	"../../../assets/generated/palettes/main_palette_bank.bin",$3C0,$020
PaletteLine_MainBank_01:
	binclude	"../../../assets/generated/palettes/main_palette_bank.bin",$3E0,$020
PaletteLine_MainBank_02:
	binclude	"../../../assets/generated/palettes/main_palette_bank.bin",$400,$020

; @region padding palette_bank_alignment_0BBF2C $0BBF2C $0BC000
	rept	$00D4
	dc.b	$FF
	endm

	dephase
