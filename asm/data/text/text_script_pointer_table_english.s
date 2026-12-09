/* Authoritative GNU as data module. */
/* MODULE OWNERSHIP */
/* @module text_script_pointer_table_english $00D73E $00D7EE */
/* @region pointer_table opening_text_pointer_table_english $00D73E $00D7EE */
/* @external TextScript_English_AncientRuinsMissionBriefing $00DACE */
/* @external TextScript_English_AncientRuinsStageDescription $00DE7A */
/* @external TextScript_English_ChaserWeaponDescription $00DDEE */
/* @external TextScript_English_DestructorAwakening $00E6CC */
/* @external TextScript_English_DiceMazeMissionBriefing $00DC34 */
/* @external TextScript_English_DiceMazeStageDescription $00DFF4 */
/* @external TextScript_English_EarthUnderControl $00E724 */
/* @external TextScript_English_EndingDestructor $00E8F4 */
/* @external TextScript_English_EndingGreenAmendsPart1 $00EA30 */
/* @external TextScript_English_EndingGreenAmendsPart2 $00EAEA */
/* @external TextScript_English_EndingGreenApology $00E9C0 */
/* @external TextScript_English_EndingGreenFarewell $00EB28 */
/* @external TextScript_English_EndingNoWeapons $00E964 */
/* @external TextScript_English_EndingScream $00E952 */
/* @external TextScript_English_FixedShotVariantPrompt $00DD18 */
/* @external TextScript_English_FlameWeaponDescription $00DE22 */
/* @external TextScript_English_FlyingBattleshipMissionBriefing $00DBBC */
/* @external TextScript_English_FlyingBattleshipStageDescription $00DF62 */
/* @external TextScript_English_ForceWeaponDescription $00DD5C */
/* @external TextScript_English_FreeShotVariantPrompt $00DCCC */
/* @external TextScript_English_JourneyEnds $00E698 */
/* @external TextScript_English_LightningWeaponDescription $00DDA4 */
/* @external TextScript_English_OpeningStoryCreator $00E7E0 */
/* @external TextScript_English_OpeningStoryForest $00E786 */
/* @external TextScript_English_OpeningStoryProfessor $00E82E */
/* @external TextScript_English_OpeningStoryProfessorTail $00E894 */
/* @external TextScript_English_Player1SatelliteControl $00E5B6 */
/* @external TextScript_English_Player2SatelliteControl $00E610 */
/* @external TextScript_English_PlayerSelectionInstructions $00D7EE */
/* @external TextScript_English_PlayerSelectionInstructionsRepeat $00D7EE */
/* @external TextScript_English_ShotVariantAndWeaponSelection $00D954 */
/* @external TextScript_English_RescuePlea $00E066 */
/* @external TextScript_English_ReturnToStageSelect $00DC94 */
/* @external TextScript_English_SaveYellowAppeal $00E236 */
/* @external TextScript_English_SaveYellowAppealRepeat $00E236 */
/* @external TextScript_English_SmashersChallenge $00E12E */
/* @external TextScript_English_SpaceshipControlsPart1 $00E28C */
/* @external TextScript_English_SpaceshipControlsPart2 $00E4AC */
/* @external TextScript_English_StageSelectionPrompt $00DA94 */
/* @external TextScript_English_StopHim $00E66A */
/* @external TextScript_English_UndergroundMineMissionBriefing $00DB42 */
/* @external TextScript_English_UndergroundMineStageDescription $00DEF2 */
/* @external TextScript_English_WeaponSelectionInstructions $00D88C */
/* @external TextScript_English_YellowKidnapped $00E08A */
/* END MODULE OWNERSHIP */

/*
 * English menu/story/ending script directory, parallel to the Japanese slots.
 * TextScriptRecord_Dispatch selects this ROM table when ConsoleVersion bit 7
 * is set, using a positive aligned byte offset $04..$AC. Zero is no request;
 * $08 provides the usable duplicate of slot $00. $70 repeats $6C; $90 enters
 * a token-aligned tail within $8C, not another allocated script.
 * Edit routing here and keep slot meanings parallel across languages. Text and
 * controls belong to assets/source/text/english.json and its word-script codec;
 * fixed script extents and interior-entry boundaries must survive edits.
 * The consumer owns request/active/cursor lifetime, waits and plane output.
 */

    .section .rom.text_script_pointer_table_english,"a",@progbits

    .include "../../gnu/text_script_directory.inc"

    .global TextScriptPointerTable_English

    .extern TextScript_English_AncientRuinsMissionBriefing
    .extern TextScript_English_AncientRuinsStageDescription
    .extern TextScript_English_ChaserWeaponDescription
    .extern TextScript_English_DestructorAwakening
    .extern TextScript_English_DiceMazeMissionBriefing
    .extern TextScript_English_DiceMazeStageDescription
    .extern TextScript_English_EarthUnderControl
    .extern TextScript_English_EndingDestructor
    .extern TextScript_English_EndingGreenAmendsPart1
    .extern TextScript_English_EndingGreenAmendsPart2
    .extern TextScript_English_EndingGreenApology
    .extern TextScript_English_EndingGreenFarewell
    .extern TextScript_English_EndingNoWeapons
    .extern TextScript_English_EndingScream
    .extern TextScript_English_FixedShotVariantPrompt
    .extern TextScript_English_FlameWeaponDescription
    .extern TextScript_English_FlyingBattleshipMissionBriefing
    .extern TextScript_English_FlyingBattleshipStageDescription
    .extern TextScript_English_ForceWeaponDescription
    .extern TextScript_English_FreeShotVariantPrompt
    .extern TextScript_English_JourneyEnds
    .extern TextScript_English_LightningWeaponDescription
    .extern TextScript_English_OpeningStoryCreator
    .extern TextScript_English_OpeningStoryForest
    .extern TextScript_English_OpeningStoryProfessor
    .extern TextScript_English_OpeningStoryProfessorTail
    .extern TextScript_English_Player1SatelliteControl
    .extern TextScript_English_Player2SatelliteControl
    .extern TextScript_English_PlayerSelectionInstructions
    .extern TextScript_English_PlayerSelectionInstructionsRepeat
    .extern TextScript_English_ShotVariantAndWeaponSelection
    .extern TextScript_English_RescuePlea
    .extern TextScript_English_ReturnToStageSelect
    .extern TextScript_English_SaveYellowAppeal
    .extern TextScript_English_SaveYellowAppealRepeat
    .extern TextScript_English_SmashersChallenge
    .extern TextScript_English_SpaceshipControlsPart1
    .extern TextScript_English_SpaceshipControlsPart2
    .extern TextScript_English_StageSelectionPrompt
    .extern TextScript_English_StopHim
    .extern TextScript_English_UndergroundMineMissionBriefing
    .extern TextScript_English_UndergroundMineStageDescription
    .extern TextScript_English_WeaponSelectionInstructions
    .extern TextScript_English_YellowKidnapped

TextScriptPointerTable_English:
    /* Selection prompts and return path. */
    .4byte  TextScript_English_PlayerSelectionInstructions /* selector $00, root */
    .4byte  TextScript_English_ReturnToStageSelect /* selector $04, root */
    .4byte  TextScript_English_PlayerSelectionInstructionsRepeat /* selector $08, duplicate of index 0 */
    .4byte  TextScript_English_WeaponSelectionInstructions /* selector $0C, root */
    .4byte  TextScript_English_ShotVariantAndWeaponSelection /* selector $10, root */
    .4byte  TextScript_English_StageSelectionPrompt /* selector $14, root */
    /* Four mission briefings. */
    .4byte  TextScript_English_AncientRuinsMissionBriefing /* selector $18, root */
    .4byte  TextScript_English_UndergroundMineMissionBriefing /* selector $1C, root */
    .4byte  TextScript_English_FlyingBattleshipMissionBriefing /* selector $20, root */
    .4byte  TextScript_English_DiceMazeMissionBriefing /* selector $24, root */
    /* Spaceflight controls for the ship and its two satellite players. */
    .4byte  TextScript_English_SpaceshipControlsPart1 /* selector $28, root */
    .4byte  TextScript_English_SpaceshipControlsPart2 /* selector $2C, root */
    .4byte  TextScript_English_Player1SatelliteControl /* selector $30, root */
    .4byte  TextScript_English_Player2SatelliteControl /* selector $34, root */
    /* Shot-variant and weapon descriptions. */
    .4byte  TextScript_English_FreeShotVariantPrompt /* selector $38, root */
    .4byte  TextScript_English_FixedShotVariantPrompt /* selector $3C, root */
    .4byte  TextScript_English_ForceWeaponDescription /* selector $40, root */
    .4byte  TextScript_English_LightningWeaponDescription /* selector $44, root */
    .4byte  TextScript_English_ChaserWeaponDescription /* selector $48, root */
    .4byte  TextScript_English_FlameWeaponDescription /* selector $4C, root */
    /* Stage-selection descriptions. */
    .4byte  TextScript_English_AncientRuinsStageDescription /* selector $50, root */
    .4byte  TextScript_English_UndergroundMineStageDescription /* selector $54, root */
    .4byte  TextScript_English_FlyingBattleshipStageDescription /* selector $58, root */
    .4byte  TextScript_English_DiceMazeStageDescription /* selector $5C, root */
    /* Mid-story dialogue; the repeated appeal keeps its own selector. */
    .4byte  TextScript_English_RescuePlea /* selector $60, root */
    .4byte  TextScript_English_YellowKidnapped /* selector $64, root */
    .4byte  TextScript_English_SmashersChallenge /* selector $68, root */
    .4byte  TextScript_English_SaveYellowAppeal /* selector $6C, root */
    .4byte  TextScript_English_SaveYellowAppealRepeat /* selector $70, duplicate of index 27 */
    .4byte  TextScript_English_StopHim /* selector $74, root */
    .4byte  TextScript_English_JourneyEnds /* selector $78, root */
    .4byte  TextScript_English_DestructorAwakening /* selector $7C, root */
    .4byte  TextScript_English_EarthUnderControl /* selector $80, root */
    /* Opening-story captions, including the interior Professor entry. */
    .4byte  TextScript_English_OpeningStoryForest /* selector $84, root */
    .4byte  TextScript_English_OpeningStoryCreator /* selector $88, root */
    .4byte  TextScript_English_OpeningStoryProfessor /* selector $8C, root */
    .4byte  TextScript_English_OpeningStoryProfessorTail /* selector $90, tail of index 35 */
    /* Ending dialogue. */
    .4byte  TextScript_English_EndingDestructor /* selector $94, root */
    .4byte  TextScript_English_EndingScream /* selector $98, root */
    .4byte  TextScript_English_EndingNoWeapons /* selector $9C, root */
    .4byte  TextScript_English_EndingGreenApology /* selector $A0, root */
    .4byte  TextScript_English_EndingGreenAmendsPart1 /* selector $A4, root */
    .4byte  TextScript_English_EndingGreenAmendsPart2 /* selector $A8, root */
    .4byte  TextScript_English_EndingGreenFarewell /* selector $AC, root */

    .if (. - TextScriptPointerTable_English) != TextScriptDirectory_ByteSize
    .error "text script directory must contain 44 long pointers"
    .endif
