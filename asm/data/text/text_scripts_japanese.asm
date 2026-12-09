; Japanese menu, story, and ending word scripts.
;
; The ignored UTF-8 JSON contains readable Japanese text plus named cursor,
; wait, callback, shared-Latin-font, and termination operations. The encoder
; composes voiced kana with the renderer's dakuten/handakuten bits and restores
; the exact big-endian word stream. Address constants keep the selector table
; stable without checking copyrighted dialogue into the repository.
; @module text_scripts_japanese $00CA1C $00D73E
; @developer_asset assets/source/text/japanese.json $00CA1C $00D73E

; @region string text_script_japanese_player_selection_instructions $00CA1C $00CA92
TextScript_Japanese_PlayerSelectionInstructions:	equ	$00CA1C
TextScript_Japanese_PlayerSelectionInstructionsRepeat:	equ	$00CA1C
; @region string text_script_japanese_weapon_selection_instructions $00CA92 $00CB24
TextScript_Japanese_WeaponSelectionInstructions:	equ	$00CA92
; @region string text_script_japanese_shot_variant_and_weapon_selection $00CB24 $00CC14
TextScript_Japanese_ShotVariantAndWeaponSelection:	equ	$00CB24
; @region string text_script_japanese_stage_selection_prompt $00CC14 $00CC34
TextScript_Japanese_StageSelectionPrompt:	equ	$00CC14
; @region string text_script_japanese_ancient_ruins_mission_briefing $00CC34 $00CC84
TextScript_Japanese_AncientRuinsMissionBriefing:	equ	$00CC34
; @region string text_script_japanese_underground_mine_mission_briefing $00CC84 $00CCF0
TextScript_Japanese_UndergroundMineMissionBriefing:	equ	$00CC84
; @region string text_script_japanese_flying_battleship_mission_briefing $00CCF0 $00CD48
TextScript_Japanese_FlyingBattleshipMissionBriefing:	equ	$00CCF0
; @region string text_script_japanese_dice_maze_mission_briefing $00CD48 $00CDA2
TextScript_Japanese_DiceMazeMissionBriefing:	equ	$00CD48
; @region string text_script_japanese_return_to_stage_select $00CDA2 $00CDCA
TextScript_Japanese_ReturnToStageSelect:	equ	$00CDA2
; @region string text_script_japanese_free_shot_variant_prompt $00CDCA $00CE06
TextScript_Japanese_FreeShotVariantPrompt:	equ	$00CDCA
; @region string text_script_japanese_fixed_shot_variant_prompt $00CE06 $00CE44
TextScript_Japanese_FixedShotVariantPrompt:	equ	$00CE06
; @region string text_script_japanese_force_weapon_description $00CE44 $00CE84
TextScript_Japanese_ForceWeaponDescription:	equ	$00CE44
; @region string text_script_japanese_lightning_weapon_description $00CE84 $00CEB2
TextScript_Japanese_LightningWeaponDescription:	equ	$00CE84
; @region string text_script_japanese_chaser_weapon_description $00CEB2 $00CEDC
TextScript_Japanese_ChaserWeaponDescription:	equ	$00CEB2
; @region string text_script_japanese_flame_weapon_description $00CEDC $00CF0A
TextScript_Japanese_FlameWeaponDescription:	equ	$00CEDC
; @region string text_script_japanese_ancient_ruins_stage_description $00CF0A $00CF5C
TextScript_Japanese_AncientRuinsStageDescription:	equ	$00CF0A
; @region string text_script_japanese_underground_mine_stage_description $00CF5C $00CFAE
TextScript_Japanese_UndergroundMineStageDescription:	equ	$00CF5C
; @region string text_script_japanese_flying_battleship_stage_description $00CFAE $00D006
TextScript_Japanese_FlyingBattleshipStageDescription:	equ	$00CFAE
; @region string text_script_japanese_dice_maze_stage_description $00D006 $00D052
TextScript_Japanese_DiceMazeStageDescription:	equ	$00D006
; @region string text_script_japanese_rescue_plea $00D052 $00D076
TextScript_Japanese_RescuePlea:	equ	$00D052
; @region string text_script_japanese_yellow_kidnapped $00D076 $00D11E
TextScript_Japanese_YellowKidnapped:	equ	$00D076
; @region string text_script_japanese_smashers_challenge $00D11E $00D1D6
TextScript_Japanese_SmashersChallenge:	equ	$00D11E
; @region string text_script_japanese_save_yellow_appeal $00D1D6 $00D228
TextScript_Japanese_SaveYellowAppeal:	equ	$00D1D6
TextScript_Japanese_SaveYellowAppealRepeat:	equ	$00D1D6
; @region string text_script_japanese_spaceship_controls_part_1 $00D228 $00D374
TextScript_Japanese_SpaceshipControlsPart1:	equ	$00D228
; @region string text_script_japanese_spaceship_controls_part_2 $00D374 $00D416
TextScript_Japanese_SpaceshipControlsPart2:	equ	$00D374
; @region string text_script_japanese_player_1_satellite_control $00D416 $00D450
TextScript_Japanese_Player1SatelliteControl:	equ	$00D416
; @region string text_script_japanese_player_2_satellite_control $00D450 $00D48A
TextScript_Japanese_Player2SatelliteControl:	equ	$00D450
; @region string text_script_japanese_stop_him $00D48A $00D4A6
TextScript_Japanese_StopHim:	equ	$00D48A
; @region string text_script_japanese_journey_ends $00D4A6 $00D4C6
TextScript_Japanese_JourneyEnds:	equ	$00D4A6
; @region string text_script_japanese_destructor_awakening $00D4C6 $00D4FA
TextScript_Japanese_DestructorAwakening:	equ	$00D4C6
; @region string text_script_japanese_earth_under_control $00D4FA $00D52E
TextScript_Japanese_EarthUnderControl:	equ	$00D4FA
; @region string text_script_japanese_opening_story_forest $00D52E $00D558
TextScript_Japanese_OpeningStoryForest:	equ	$00D52E
; @region string text_script_japanese_opening_story_creator $00D558 $00D588
TextScript_Japanese_OpeningStoryCreator:	equ	$00D558
; @region string text_script_japanese_opening_story_professor $00D588 $00D5EA
TextScript_Japanese_OpeningStoryProfessor:	equ	$00D588
TextScript_Japanese_OpeningStoryProfessorTail:	equ	$00D5C0
; @region string text_script_japanese_ending_destructor $00D5EA $00D63C
TextScript_Japanese_EndingDestructor:	equ	$00D5EA
; @region string text_script_japanese_ending_scream $00D63C $00D64A
TextScript_Japanese_EndingScream:	equ	$00D63C
; @region string text_script_japanese_ending_no_weapons $00D64A $00D676
TextScript_Japanese_EndingNoWeapons:	equ	$00D64A
; @region string text_script_japanese_ending_green_apology $00D676 $00D6A0
TextScript_Japanese_EndingGreenApology:	equ	$00D676
; @region string text_script_japanese_ending_green_amends_part_1 $00D6A0 $00D712
TextScript_Japanese_EndingGreenAmendsPart1:	equ	$00D6A0
; @region string text_script_japanese_ending_green_amends_part_2 $00D712 $00D72E
TextScript_Japanese_EndingGreenAmendsPart2:	equ	$00D712
; @region string text_script_japanese_ending_green_farewell $00D72E $00D73E
TextScript_Japanese_EndingGreenFarewell:	equ	$00D72E

	phase	$00CA1C
	binclude	"../../../assets/generated/text/japanese.bin"
	dephase
