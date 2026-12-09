; English menu, story, and ending word scripts.
;
; The editable UTF-8 JSON keeps visible text separate from the renderer's named
; cursor, wait, callback, and termination commands. The resource encoder maps
; glyphs through the confirmed font indices and reproduces the exact big-endian
; word stream. These address constants preserve the symbols used by the parallel
; selector table without embedding copyrighted dialogue in the repository.
; @module english_text_script_records $00D7EE $00EB58
; @developer_asset assets/source/text/english.json $00D7EE $00EB58

; @region string english_text_script_player_selection_instructions $00D7EE $00D88C
TextScript_English_PlayerSelectionInstructions:	equ	$00D7EE
TextScript_English_PlayerSelectionInstructionsRepeat:	equ	$00D7EE
; @region string english_text_script_weapon_selection_instructions $00D88C $00D954
TextScript_English_WeaponSelectionInstructions:	equ	$00D88C
; @region string english_text_script_shot_variant_and_weapon_selection $00D954 $00DA94
TextScript_English_ShotVariantAndWeaponSelection:	equ	$00D954
; @region string english_text_script_stage_selection_prompt $00DA94 $00DACE
TextScript_English_StageSelectionPrompt:	equ	$00DA94
; @region string english_text_script_ancient_ruins_mission_briefing $00DACE $00DB42
TextScript_English_AncientRuinsMissionBriefing:	equ	$00DACE
; @region string english_text_script_underground_mine_mission_briefing $00DB42 $00DBBC
TextScript_English_UndergroundMineMissionBriefing:	equ	$00DB42
; @region string english_text_script_flying_battleship_mission_briefing $00DBBC $00DC34
TextScript_English_FlyingBattleshipMissionBriefing:	equ	$00DBBC
; @region string english_text_script_dice_maze_mission_briefing $00DC34 $00DC94
TextScript_English_DiceMazeMissionBriefing:	equ	$00DC34
; @region string english_text_script_return_to_stage_select $00DC94 $00DCCC
TextScript_English_ReturnToStageSelect:	equ	$00DC94
; @region string english_text_script_free_shot_variant_prompt $00DCCC $00DD18
TextScript_English_FreeShotVariantPrompt:	equ	$00DCCC
; @region string english_text_script_fixed_shot_variant_prompt $00DD18 $00DD5C
TextScript_English_FixedShotVariantPrompt:	equ	$00DD18
; @region string english_text_script_force_weapon_description $00DD5C $00DDA4
TextScript_English_ForceWeaponDescription:	equ	$00DD5C
; @region string english_text_script_lightning_weapon_description $00DDA4 $00DDEE
TextScript_English_LightningWeaponDescription:	equ	$00DDA4
; @region string english_text_script_chaser_weapon_description $00DDEE $00DE22
TextScript_English_ChaserWeaponDescription:	equ	$00DDEE
; @region string english_text_script_flame_weapon_description $00DE22 $00DE7A
TextScript_English_FlameWeaponDescription:	equ	$00DE22
; @region string english_text_script_ancient_ruins_stage_description $00DE7A $00DEF2
TextScript_English_AncientRuinsStageDescription:	equ	$00DE7A
; @region string english_text_script_underground_mine_stage_description $00DEF2 $00DF62
TextScript_English_UndergroundMineStageDescription:	equ	$00DEF2
; @region string english_text_script_flying_battleship_stage_description $00DF62 $00DFF4
TextScript_English_FlyingBattleshipStageDescription:	equ	$00DF62
; @region string english_text_script_dice_maze_stage_description $00DFF4 $00E066
TextScript_English_DiceMazeStageDescription:	equ	$00DFF4
; @region string english_text_script_rescue_plea $00E066 $00E08A
TextScript_English_RescuePlea:	equ	$00E066
; @region string english_text_script_yellow_kidnapped $00E08A $00E12E
TextScript_English_YellowKidnapped:	equ	$00E08A
; @region string english_text_script_smashers_challenge $00E12E $00E236
TextScript_English_SmashersChallenge:	equ	$00E12E
; @region string english_text_script_save_yellow_appeal $00E236 $00E28C
TextScript_English_SaveYellowAppeal:	equ	$00E236
TextScript_English_SaveYellowAppealRepeat:	equ	$00E236
; @region string english_text_script_spaceship_controls_part_1 $00E28C $00E4AC
TextScript_English_SpaceshipControlsPart1:	equ	$00E28C
; @region string english_text_script_spaceship_controls_part_2 $00E4AC $00E5B6
TextScript_English_SpaceshipControlsPart2:	equ	$00E4AC
; @region string english_text_script_player_1_satellite_control $00E5B6 $00E610
TextScript_English_Player1SatelliteControl:	equ	$00E5B6
; @region string english_text_script_player_2_satellite_control $00E610 $00E66A
TextScript_English_Player2SatelliteControl:	equ	$00E610
; @region string english_text_script_stop_him $00E66A $00E698
TextScript_English_StopHim:	equ	$00E66A
; @region string english_text_script_journey_ends $00E698 $00E6CC
TextScript_English_JourneyEnds:	equ	$00E698
; @region string english_text_script_destructor_awakening $00E6CC $00E724
TextScript_English_DestructorAwakening:	equ	$00E6CC
; @region string english_text_script_earth_under_control $00E724 $00E786
TextScript_English_EarthUnderControl:	equ	$00E724
; @region string english_text_script_opening_story_forest $00E786 $00E7E0
TextScript_English_OpeningStoryForest:	equ	$00E786
; @region string english_text_script_opening_story_creator $00E7E0 $00E82E
TextScript_English_OpeningStoryCreator:	equ	$00E7E0
; @region string english_text_script_opening_story_professor $00E82E $00E8F4
TextScript_English_OpeningStoryProfessor:	equ	$00E82E
TextScript_English_OpeningStoryProfessorTail:	equ	$00E894
; @region string english_text_script_ending_destructor $00E8F4 $00E952
TextScript_English_EndingDestructor:	equ	$00E8F4
; @region string english_text_script_ending_scream $00E952 $00E964
TextScript_English_EndingScream:	equ	$00E952
; @region string english_text_script_ending_no_weapons $00E964 $00E9C0
TextScript_English_EndingNoWeapons:	equ	$00E964
; @region string english_text_script_ending_green_apology $00E9C0 $00EA30
TextScript_English_EndingGreenApology:	equ	$00E9C0
; @region string english_text_script_ending_green_amends_part_1 $00EA30 $00EAEA
TextScript_English_EndingGreenAmendsPart1:	equ	$00EA30
; @region string english_text_script_ending_green_amends_part_2 $00EAEA $00EB28
TextScript_English_EndingGreenAmendsPart2:	equ	$00EAEA
; @region string english_text_script_ending_green_farewell $00EB28 $00EB58
TextScript_English_EndingGreenFarewell:	equ	$00EB28

	phase	$00D7EE
	binclude	"../../../assets/generated/text/english.bin"
	dephase
