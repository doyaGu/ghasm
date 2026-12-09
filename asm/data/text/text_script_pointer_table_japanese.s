/* Authoritative GNU as data module. */
/* MODULE OWNERSHIP */
/* @module text_script_pointer_table_japanese $00C96C $00CA1C */
/* @region pointer_table opening_text_pointer_table_japanese $00C96C $00CA1C */
/* @external TextScript_Japanese_AncientRuinsMissionBriefing $00CC34 */
/* @external TextScript_Japanese_AncientRuinsStageDescription $00CF0A */
/* @external TextScript_Japanese_ChaserWeaponDescription $00CEB2 */
/* @external TextScript_Japanese_DestructorAwakening $00D4C6 */
/* @external TextScript_Japanese_DiceMazeMissionBriefing $00CD48 */
/* @external TextScript_Japanese_DiceMazeStageDescription $00D006 */
/* @external TextScript_Japanese_EarthUnderControl $00D4FA */
/* @external TextScript_Japanese_EndingDestructor $00D5EA */
/* @external TextScript_Japanese_EndingGreenAmendsPart1 $00D6A0 */
/* @external TextScript_Japanese_EndingGreenAmendsPart2 $00D712 */
/* @external TextScript_Japanese_EndingGreenApology $00D676 */
/* @external TextScript_Japanese_EndingGreenFarewell $00D72E */
/* @external TextScript_Japanese_EndingNoWeapons $00D64A */
/* @external TextScript_Japanese_EndingScream $00D63C */
/* @external TextScript_Japanese_FixedShotVariantPrompt $00CE06 */
/* @external TextScript_Japanese_FlameWeaponDescription $00CEDC */
/* @external TextScript_Japanese_FlyingBattleshipMissionBriefing $00CCF0 */
/* @external TextScript_Japanese_FlyingBattleshipStageDescription $00CFAE */
/* @external TextScript_Japanese_ForceWeaponDescription $00CE44 */
/* @external TextScript_Japanese_FreeShotVariantPrompt $00CDCA */
/* @external TextScript_Japanese_JourneyEnds $00D4A6 */
/* @external TextScript_Japanese_LightningWeaponDescription $00CE84 */
/* @external TextScript_Japanese_OpeningStoryCreator $00D558 */
/* @external TextScript_Japanese_OpeningStoryForest $00D52E */
/* @external TextScript_Japanese_OpeningStoryProfessor $00D588 */
/* @external TextScript_Japanese_OpeningStoryProfessorTail $00D5C0 */
/* @external TextScript_Japanese_Player1SatelliteControl $00D416 */
/* @external TextScript_Japanese_Player2SatelliteControl $00D450 */
/* @external TextScript_Japanese_PlayerSelectionInstructions $00CA1C */
/* @external TextScript_Japanese_PlayerSelectionInstructionsRepeat $00CA1C */
/* @external TextScript_Japanese_ShotVariantAndWeaponSelection $00CB24 */
/* @external TextScript_Japanese_RescuePlea $00D052 */
/* @external TextScript_Japanese_ReturnToStageSelect $00CDA2 */
/* @external TextScript_Japanese_SaveYellowAppeal $00D1D6 */
/* @external TextScript_Japanese_SaveYellowAppealRepeat $00D1D6 */
/* @external TextScript_Japanese_SmashersChallenge $00D11E */
/* @external TextScript_Japanese_SpaceshipControlsPart1 $00D228 */
/* @external TextScript_Japanese_SpaceshipControlsPart2 $00D374 */
/* @external TextScript_Japanese_StageSelectionPrompt $00CC14 */
/* @external TextScript_Japanese_StopHim $00D48A */
/* @external TextScript_Japanese_UndergroundMineMissionBriefing $00CC84 */
/* @external TextScript_Japanese_UndergroundMineStageDescription $00CF5C */
/* @external TextScript_Japanese_WeaponSelectionInstructions $00CA92 */
/* @external TextScript_Japanese_YellowKidnapped $00D076 */
/* END MODULE OWNERSHIP */

/*
 * Japanese menu/story/ending script directory, parallel to the English slots.
 * TextScriptRecord_Dispatch selects this ROM table when ConsoleVersion bit 7
 * is clear, using a positive aligned byte offset $04..$AC. Zero is no request;
 * $08 provides the usable duplicate of slot $00. $70 repeats $6C; $90 enters
 * a token-aligned tail within $8C, not another allocated script.
 * Edit routing here and keep slot meanings parallel across languages. Text and
 * controls belong to assets/source/text/japanese.json and its word-script codec;
 * fixed script extents and interior-entry boundaries must survive edits.
 * The consumer owns request/active/cursor lifetime, waits and plane output.
 */

    .section .rom.text_script_pointer_table_japanese,"a",@progbits

    .include "../../gnu/text_script_directory.inc"

    .global TextScriptPointerTable_Japanese

    .extern TextScript_Japanese_AncientRuinsMissionBriefing
    .extern TextScript_Japanese_AncientRuinsStageDescription
    .extern TextScript_Japanese_ChaserWeaponDescription
    .extern TextScript_Japanese_DestructorAwakening
    .extern TextScript_Japanese_DiceMazeMissionBriefing
    .extern TextScript_Japanese_DiceMazeStageDescription
    .extern TextScript_Japanese_EarthUnderControl
    .extern TextScript_Japanese_EndingDestructor
    .extern TextScript_Japanese_EndingGreenAmendsPart1
    .extern TextScript_Japanese_EndingGreenAmendsPart2
    .extern TextScript_Japanese_EndingGreenApology
    .extern TextScript_Japanese_EndingGreenFarewell
    .extern TextScript_Japanese_EndingNoWeapons
    .extern TextScript_Japanese_EndingScream
    .extern TextScript_Japanese_FixedShotVariantPrompt
    .extern TextScript_Japanese_FlameWeaponDescription
    .extern TextScript_Japanese_FlyingBattleshipMissionBriefing
    .extern TextScript_Japanese_FlyingBattleshipStageDescription
    .extern TextScript_Japanese_ForceWeaponDescription
    .extern TextScript_Japanese_FreeShotVariantPrompt
    .extern TextScript_Japanese_JourneyEnds
    .extern TextScript_Japanese_LightningWeaponDescription
    .extern TextScript_Japanese_OpeningStoryCreator
    .extern TextScript_Japanese_OpeningStoryForest
    .extern TextScript_Japanese_OpeningStoryProfessor
    .extern TextScript_Japanese_OpeningStoryProfessorTail
    .extern TextScript_Japanese_Player1SatelliteControl
    .extern TextScript_Japanese_Player2SatelliteControl
    .extern TextScript_Japanese_PlayerSelectionInstructions
    .extern TextScript_Japanese_PlayerSelectionInstructionsRepeat
    .extern TextScript_Japanese_ShotVariantAndWeaponSelection
    .extern TextScript_Japanese_RescuePlea
    .extern TextScript_Japanese_ReturnToStageSelect
    .extern TextScript_Japanese_SaveYellowAppeal
    .extern TextScript_Japanese_SaveYellowAppealRepeat
    .extern TextScript_Japanese_SmashersChallenge
    .extern TextScript_Japanese_SpaceshipControlsPart1
    .extern TextScript_Japanese_SpaceshipControlsPart2
    .extern TextScript_Japanese_StageSelectionPrompt
    .extern TextScript_Japanese_StopHim
    .extern TextScript_Japanese_UndergroundMineMissionBriefing
    .extern TextScript_Japanese_UndergroundMineStageDescription
    .extern TextScript_Japanese_WeaponSelectionInstructions
    .extern TextScript_Japanese_YellowKidnapped

TextScriptPointerTable_Japanese:
    /* Selection prompts and return path. */
    .4byte  TextScript_Japanese_PlayerSelectionInstructions /* selector $00, root */
    .4byte  TextScript_Japanese_ReturnToStageSelect /* selector $04, root */
    .4byte  TextScript_Japanese_PlayerSelectionInstructionsRepeat /* selector $08, duplicate of index 0 */
    .4byte  TextScript_Japanese_WeaponSelectionInstructions /* selector $0C, root */
    .4byte  TextScript_Japanese_ShotVariantAndWeaponSelection /* selector $10, root */
    .4byte  TextScript_Japanese_StageSelectionPrompt /* selector $14, root */
    /* Four mission briefings. */
    .4byte  TextScript_Japanese_AncientRuinsMissionBriefing /* selector $18, root */
    .4byte  TextScript_Japanese_UndergroundMineMissionBriefing /* selector $1C, root */
    .4byte  TextScript_Japanese_FlyingBattleshipMissionBriefing /* selector $20, root */
    .4byte  TextScript_Japanese_DiceMazeMissionBriefing /* selector $24, root */
    /* Spaceflight controls for the ship and its two satellite players. */
    .4byte  TextScript_Japanese_SpaceshipControlsPart1 /* selector $28, root */
    .4byte  TextScript_Japanese_SpaceshipControlsPart2 /* selector $2C, root */
    .4byte  TextScript_Japanese_Player1SatelliteControl /* selector $30, root */
    .4byte  TextScript_Japanese_Player2SatelliteControl /* selector $34, root */
    /* Shot-variant and weapon descriptions. */
    .4byte  TextScript_Japanese_FreeShotVariantPrompt /* selector $38, root */
    .4byte  TextScript_Japanese_FixedShotVariantPrompt /* selector $3C, root */
    .4byte  TextScript_Japanese_ForceWeaponDescription /* selector $40, root */
    .4byte  TextScript_Japanese_LightningWeaponDescription /* selector $44, root */
    .4byte  TextScript_Japanese_ChaserWeaponDescription /* selector $48, root */
    .4byte  TextScript_Japanese_FlameWeaponDescription /* selector $4C, root */
    /* Stage-selection descriptions. */
    .4byte  TextScript_Japanese_AncientRuinsStageDescription /* selector $50, root */
    .4byte  TextScript_Japanese_UndergroundMineStageDescription /* selector $54, root */
    .4byte  TextScript_Japanese_FlyingBattleshipStageDescription /* selector $58, root */
    .4byte  TextScript_Japanese_DiceMazeStageDescription /* selector $5C, root */
    /* Mid-story dialogue; the repeated appeal keeps its own selector. */
    .4byte  TextScript_Japanese_RescuePlea /* selector $60, root */
    .4byte  TextScript_Japanese_YellowKidnapped /* selector $64, root */
    .4byte  TextScript_Japanese_SmashersChallenge /* selector $68, root */
    .4byte  TextScript_Japanese_SaveYellowAppeal /* selector $6C, root */
    .4byte  TextScript_Japanese_SaveYellowAppealRepeat /* selector $70, duplicate of index 27 */
    .4byte  TextScript_Japanese_StopHim /* selector $74, root */
    .4byte  TextScript_Japanese_JourneyEnds /* selector $78, root */
    .4byte  TextScript_Japanese_DestructorAwakening /* selector $7C, root */
    .4byte  TextScript_Japanese_EarthUnderControl /* selector $80, root */
    /* Opening-story captions, including the interior Professor entry. */
    .4byte  TextScript_Japanese_OpeningStoryForest /* selector $84, root */
    .4byte  TextScript_Japanese_OpeningStoryCreator /* selector $88, root */
    .4byte  TextScript_Japanese_OpeningStoryProfessor /* selector $8C, root */
    .4byte  TextScript_Japanese_OpeningStoryProfessorTail /* selector $90, tail of index 35 */
    /* Ending dialogue. */
    .4byte  TextScript_Japanese_EndingDestructor /* selector $94, root */
    .4byte  TextScript_Japanese_EndingScream /* selector $98, root */
    .4byte  TextScript_Japanese_EndingNoWeapons /* selector $9C, root */
    .4byte  TextScript_Japanese_EndingGreenApology /* selector $A0, root */
    .4byte  TextScript_Japanese_EndingGreenAmendsPart1 /* selector $A4, root */
    .4byte  TextScript_Japanese_EndingGreenAmendsPart2 /* selector $A8, root */
    .4byte  TextScript_Japanese_EndingGreenFarewell /* selector $AC, root */

    .if (. - TextScriptPointerTable_Japanese) != TextScriptDirectory_ByteSize
    .error "text script directory must contain 44 long pointers"
    .endif
