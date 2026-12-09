/* Authoritative GNU as data module. */
/* MODULE OWNERSHIP */
/* @module attract_opening_story_resource_commands $01E004 $01E12C */
/* @region structured_data attract_opening_story_resource_commands $01E004 $01E12C */
/* @external OpeningStory_TitleScreen_ForegroundLayout $084AC4 */
/* @external SharedSceneTiles_VRAM0000 $080E86 */
/* @external SharedSceneTiles_VRAM2000 $082208 */
/* @external SceneMapForegroundMetatilesStream $083590 */
/* @external SceneMapForegroundChunksStream $0849E0 */
/* @external JapaneseTextFontTiles $0D6A2E */
/* @external SharedFlyingBattleshipAttractTiles $097EC2 */
/* @external TileBitstream_CompressedBankA_01 $0643CE */
/* @external SharedPlayerCharacterTiles_P1 $0E6F78 */
/* @external SharedPlayerCharacterTiles_P2 $0E790A */
/* @external SharedCommonStageTiles_VRAMDAC0 $0E9CA0 */
/* @external SharedStageCommonTiles_Primary $0EA4DE */
/* @external SharedStageCommonTiles_Secondary $0EB56C */
/* @external SharedAncientRuinsCommonTiles $0EBE40 */
/* @external SharedSevenForceOpeningStoryTiles_SetA $0EE508 */
/* @external SharedSevenForceOpeningStoryTiles_SetB $0EF73C */
/* @external SharedOpeningStoryPinkyRoaderTiles $0F0466 */
/* @external SharedSevenForceOpeningStoryTiles_SetC $0F0F5C */
/* @external SharedSevenForceOpeningStoryTiles_SetD $0F105A */
/* END MODULE OWNERSHIP */

/*
 * Eight immediate resource lists selected by attract_and_story_states.s.
 * The shared command format owns opcode/source/destination and the end word;
 * pointed-to PNG/map authoring belongs to the compressed-resource owners.
 * First/second scenes intentionally retain separate identical lists. Loading
 * is ordered: the Professor scene overwrites part of its preceding $8000 tile
 * run with the following $9000 run. These are final VRAM views, not disjoint
 * allocations. The title-screen tail also installs foreground map RAM.
 */

    .section .rom.attract_opening_story_resource_commands,"a",@progbits

    .include "../../gnu/command_format.inc"

    .global AttractDemo_FirstSceneResourceCommands
    .global AttractDemo_SecondSceneResourceCommands
    .global AttractDemo_ThirdSceneResourceCommands
    .global AttractDemo_FinalSceneResourceCommands
    .global OpeningStory_ForestSceneResourceCommands
    .global OpeningStory_CreatorSceneResourceCommands
    .global OpeningStory_ProfessorSceneResourceCommands
    .global OpeningStory_TitleScreenResourceCommands

    .extern OpeningStory_TitleScreen_ForegroundLayout
    .extern SharedSceneTiles_VRAM0000
    .extern SharedSceneTiles_VRAM2000
    .extern SceneMapForegroundMetatilesStream
    .extern SceneMapForegroundChunksStream
    .extern JapaneseTextFontTiles
    .extern SharedFlyingBattleshipAttractTiles
    .extern TileBitstream_CompressedBankA_01
    .extern SharedPlayerCharacterTiles_P1
    .extern SharedPlayerCharacterTiles_P2
    .extern SharedCommonStageTiles_VRAMDAC0
    .extern SharedStageCommonTiles_Primary
    .extern SharedStageCommonTiles_Secondary
    .extern SharedAncientRuinsCommonTiles
    .extern SharedSevenForceOpeningStoryTiles_SetA
    .extern SharedSevenForceOpeningStoryTiles_SetB
    .extern SharedOpeningStoryPinkyRoaderTiles
    .extern SharedSevenForceOpeningStoryTiles_SetC
    .extern SharedSevenForceOpeningStoryTiles_SetD

AttractDemo_FirstSceneResourceCommands:
/*
 * decode 4bpp tiles to VRAM; 136 tiles / 4352 packed bytes
 * source $0D6A2E..$0D73B0, destination VRAM $4000
 */
    .2byte  CommandOpcode_BitstreamToVram
    .4byte  JapaneseTextFontTiles
    .2byte  0x4000

/*
 * decode 4bpp tiles to VRAM; 256 tiles / 8192 packed bytes
 * source $0EE508..$0EF73C, destination VRAM $6000
 */
    .2byte  CommandOpcode_BitstreamToVram
    .4byte  SharedSevenForceOpeningStoryTiles_SetA
    .2byte  0x6000

/*
 * decode 4bpp tiles to VRAM; 196 tiles / 6272 packed bytes
 * source $0EF73C..$0F0466, destination VRAM $8000
 */
    .2byte  CommandOpcode_BitstreamToVram
    .4byte  SharedSevenForceOpeningStoryTiles_SetB
    .2byte  0x8000

/*
 * decode 4bpp tiles to VRAM; 12 tiles / 384 packed bytes
 * source $0F0F5C..$0F105A, destination VRAM $A000
 */
    .2byte  CommandOpcode_BitstreamToVram
    .4byte  SharedSevenForceOpeningStoryTiles_SetC
    .2byte  0xA000

/*
 * decode 4bpp tiles to VRAM; 244 tiles / 7808 packed bytes
 * source $0F105A..$0F234C, destination VRAM $A180
 */
    .2byte  CommandOpcode_BitstreamToVram
    .4byte  SharedSevenForceOpeningStoryTiles_SetD
    .2byte  0xA180

    .2byte  CommandList_End /* end of command list */

AttractDemo_SecondSceneResourceCommands:
/*
 * decode 4bpp tiles to VRAM; 136 tiles / 4352 packed bytes
 * source $0D6A2E..$0D73B0, destination VRAM $4000
 */
    .2byte  CommandOpcode_BitstreamToVram
    .4byte  JapaneseTextFontTiles
    .2byte  0x4000

/*
 * decode 4bpp tiles to VRAM; 256 tiles / 8192 packed bytes
 * source $0EE508..$0EF73C, destination VRAM $6000
 */
    .2byte  CommandOpcode_BitstreamToVram
    .4byte  SharedSevenForceOpeningStoryTiles_SetA
    .2byte  0x6000

/*
 * decode 4bpp tiles to VRAM; 196 tiles / 6272 packed bytes
 * source $0EF73C..$0F0466, destination VRAM $8000
 */
    .2byte  CommandOpcode_BitstreamToVram
    .4byte  SharedSevenForceOpeningStoryTiles_SetB
    .2byte  0x8000

/*
 * decode 4bpp tiles to VRAM; 12 tiles / 384 packed bytes
 * source $0F0F5C..$0F105A, destination VRAM $A000
 */
    .2byte  CommandOpcode_BitstreamToVram
    .4byte  SharedSevenForceOpeningStoryTiles_SetC
    .2byte  0xA000

/*
 * decode 4bpp tiles to VRAM; 244 tiles / 7808 packed bytes
 * source $0F105A..$0F234C, destination VRAM $A180
 */
    .2byte  CommandOpcode_BitstreamToVram
    .4byte  SharedSevenForceOpeningStoryTiles_SetD
    .2byte  0xA180

    .2byte  CommandList_End /* end of command list */

AttractDemo_ThirdSceneResourceCommands:
/*
 * decode 4bpp tiles to VRAM; 136 tiles / 4352 packed bytes
 * source $0D6A2E..$0D73B0, destination VRAM $4000
 */
    .2byte  CommandOpcode_BitstreamToVram
    .4byte  JapaneseTextFontTiles
    .2byte  0x4000

/*
 * decode 4bpp tiles to VRAM; 8 tiles / 256 packed bytes
 * source $097EC2..$097F4E, destination VRAM $6000
 */
    .2byte  CommandOpcode_BitstreamToVram
    .4byte  SharedFlyingBattleshipAttractTiles
    .2byte  0x6000

/*
 * decode 4bpp tiles to VRAM; 168 tiles / 5376 packed bytes
 * source $0F0466..$0F0F5C, destination VRAM $8000
 */
    .2byte  CommandOpcode_BitstreamToVram
    .4byte  SharedOpeningStoryPinkyRoaderTiles
    .2byte  0x8000

/*
 * decode 4bpp tiles to VRAM; 12 tiles / 384 packed bytes
 * source $0F0F5C..$0F105A, destination VRAM $A000
 */
    .2byte  CommandOpcode_BitstreamToVram
    .4byte  SharedSevenForceOpeningStoryTiles_SetC
    .2byte  0xA000

/*
 * decode 4bpp tiles to VRAM; 244 tiles / 7808 packed bytes
 * source $0F105A..$0F234C, destination VRAM $A180
 */
    .2byte  CommandOpcode_BitstreamToVram
    .4byte  SharedSevenForceOpeningStoryTiles_SetD
    .2byte  0xA180

    .2byte  CommandList_End /* end of command list */

AttractDemo_FinalSceneResourceCommands:
/*
 * decode 4bpp tiles to VRAM; 136 tiles / 4352 packed bytes
 * source $0D6A2E..$0D73B0, destination VRAM $2DA0
 */
    .2byte  CommandOpcode_BitstreamToVram
    .4byte  JapaneseTextFontTiles
    .2byte  0x2DA0

/*
 * decode 4bpp tiles to VRAM; 45 tiles / 1440 packed bytes
 * source $0E790A..$0E7D42, destination VRAM $6000
 */
    .2byte  CommandOpcode_BitstreamToVram
    .4byte  SharedPlayerCharacterTiles_P2
    .2byte  0x6000

/*
 * decode 4bpp tiles to VRAM; 28 tiles / 896 packed bytes
 * source $0EBE40..$0EC012, destination VRAM $6800
 */
    .2byte  CommandOpcode_BitstreamToVram
    .4byte  SharedAncientRuinsCommonTiles
    .2byte  0x6800

/*
 * decode 4bpp tiles to VRAM; 168 tiles / 5376 packed bytes
 * source $0F0466..$0F0F5C, destination VRAM $8000
 */
    .2byte  CommandOpcode_BitstreamToVram
    .4byte  SharedOpeningStoryPinkyRoaderTiles
    .2byte  0x8000

    .2byte  CommandList_End /* end of command list */

OpeningStory_ForestSceneResourceCommands:
/*
 * decode 4bpp tiles to VRAM; 136 tiles / 4352 packed bytes
 * source $0D6A2E..$0D73B0, destination VRAM $2DA0
 */
    .2byte  CommandOpcode_BitstreamToVram
    .4byte  JapaneseTextFontTiles
    .2byte  0x2DA0

/*
 * decode 4bpp tiles to VRAM; 200 tiles / 6400 packed bytes
 * source $0643CE..$0654C6, destination VRAM $9000
 */
    .2byte  CommandOpcode_BitstreamToVram
    .4byte  TileBitstream_CompressedBankA_01
    .2byte  0x9000

    .2byte  CommandList_End /* end of command list */

OpeningStory_CreatorSceneResourceCommands:
/*
 * decode 4bpp tiles to VRAM; 136 tiles / 4352 packed bytes
 * source $0D6A2E..$0D73B0, destination VRAM $9000
 */
    .2byte  CommandOpcode_BitstreamToVram
    .4byte  JapaneseTextFontTiles
    .2byte  0x9000

/*
 * decode 4bpp tiles to VRAM; 42 tiles / 1344 packed bytes
 * source $0E9CA0..$0E9F4C, destination VRAM $DAC0
 */
    .2byte  CommandOpcode_BitstreamToVram
    .4byte  SharedCommonStageTiles_VRAMDAC0
    .2byte  0xDAC0

    .2byte  CommandList_End /* end of command list */

OpeningStory_ProfessorSceneResourceCommands:
/*
 * decode 4bpp tiles to VRAM; 136 tiles / 4352 packed bytes
 * source $0D6A2E..$0D73B0, destination VRAM $2DA0
 */
    .2byte  CommandOpcode_BitstreamToVram
    .4byte  JapaneseTextFontTiles
    .2byte  0x2DA0

/*
 * decode 4bpp tiles to VRAM; 256 tiles / 8192 packed bytes
 * source $0EE508..$0EF73C, destination VRAM $6000
 */
    .2byte  CommandOpcode_BitstreamToVram
    .4byte  SharedSevenForceOpeningStoryTiles_SetA
    .2byte  0x6000

/*
 * decode 4bpp tiles to VRAM; 196 tiles / 6272 packed bytes
 * source $0EF73C..$0F0466, destination VRAM $8000
 */
    .2byte  CommandOpcode_BitstreamToVram
    .4byte  SharedSevenForceOpeningStoryTiles_SetB
    .2byte  0x8000

/*
 * decode 4bpp tiles to VRAM; 256 tiles / 8192 packed bytes
 * source $0EA4DE..$0EB56C, destination VRAM $9000
 */
    .2byte  CommandOpcode_BitstreamToVram
    .4byte  SharedStageCommonTiles_Primary
    .2byte  0x9000

/*
 * decode 4bpp tiles to VRAM; 127 tiles / 4064 packed bytes
 * source $0EB56C..$0EBE40, destination VRAM $B000
 */
    .2byte  CommandOpcode_BitstreamToVram
    .4byte  SharedStageCommonTiles_Secondary
    .2byte  0xB000

/*
 * decode 4bpp tiles to VRAM; 115 tiles / 3680 packed bytes
 * source $0E6F78..$0E790A, destination VRAM $D180
 */
    .2byte  CommandOpcode_BitstreamToVram
    .4byte  SharedPlayerCharacterTiles_P1
    .2byte  0xD180

    .2byte  CommandList_End /* end of command list */

OpeningStory_TitleScreenResourceCommands:
/*
 * decode 4bpp tiles to VRAM; 256 tiles / 8192 packed bytes
 * source $080E86..$082208, destination VRAM $0000
 */
    .2byte  CommandOpcode_BitstreamToVram
    .4byte  SharedSceneTiles_VRAM0000
    .2byte  0x0000

/*
 * decode 4bpp tiles to VRAM; 106 tiles / 3392 packed bytes
 * source $082208..$0829DE, destination VRAM $2000
 */
    .2byte  CommandOpcode_BitstreamToVram
    .4byte  SharedSceneTiles_VRAM2000
    .2byte  0x2000

/*
 * decode 4bpp tiles to VRAM; 168 tiles / 5376 packed bytes
 * source $0F0466..$0F0F5C, destination VRAM $8000
 */
    .2byte  CommandOpcode_BitstreamToVram
    .4byte  SharedOpeningStoryPinkyRoaderTiles
    .2byte  0x8000

/*
 * decompress byte-token stream to RAM; 5344 decoded bytes
 * source $083590..$0842C4, destination RAM $FFFF4000
 */
    .2byte  CommandOpcode_ByteTokensToRam
    .4byte  SceneMapForegroundMetatilesStream
    .2byte  0x4000

/*
 * decompress byte-token stream to RAM; 256 decoded bytes
 * source $0849E0..$084A53, destination RAM $FFFF6000
 */
    .2byte  CommandOpcode_ByteTokensToRam
    .4byte  SceneMapForegroundChunksStream
    .2byte  0x6000

/*
 * decompress byte-token stream to RAM; 96 decoded bytes
 * source $084AC4..$084AD0, destination RAM $FFFF7000
 */
    .2byte  CommandOpcode_ByteTokensToRam
    .4byte  OpeningStory_TitleScreen_ForegroundLayout
    .2byte  0x7000

    .2byte  CommandList_End /* end of command list */
