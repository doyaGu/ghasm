/* MODULE OWNERSHIP */
/* @module dice_palace_resource_commands $0413F4 $041612 */
/* @region m68k_code dice_palace_resource_selector $0413F4 $041436 */
/* @region pointer_table dice_palace_encounter_overlay_commands $041436 $041476 */
/* @region pointer_table dice_palace_shared_arena_commands $041476 $041482 */
/* @region structured_data dice_palace_resource_set_map $041482 $041492 */
/* @region structured_data dice_palace_command_lists $041492 $041612 */
/* @external ImmediateCommandInterpreter_Run $0022DE */
/* @external DicePalace_ArenaSet1_Metatiles $0A8412 */
/* @external DicePalace_ArenaSet1_CollisionAttributes $0A9ADC */
/* @external DicePalace_ArenaSet2_Metatiles $0A8A02 */
/* @external DicePalace_ArenaSet2_CollisionAttributes $0A9B38 */
/* @external SharedDicePalaceArenaInterior_ForegroundMetatiles $0A795A */
/* @external SharedDicePalaceArenaInterior_CollisionAttributes $0A9A96 */
/* @external SharedDicePalaceEncounterInterior_BackgroundMetatiles $0A9272 */
/* @external SharedDicePalaceEncounterInterior_ForegroundChunks $0A9672 */
/* @external SharedDicePalaceBoardInterior_BackgroundChunks $0A99AC */
/* @external SharedDicePalaceBoardInterior_ForegroundLayout $0A99FA */
/* @external SharedDicePalaceBoardInterior_BackgroundLayout $0A9A1A */
/* @external SharedDicePalaceArenaSet0InteriorTiles_VRAM2000 $0A0DC0 */
/* @external SharedDicePalaceArenaSet0InteriorTiles $0A1F16 */
/* @external DicePalaceResource_ArenaSet1Tiles_VRAM2000 $0A2D84 */
/* @external DicePalaceResource_ArenaSet1Tiles_VRAM4000 $0A3AB2 */
/* @external DicePalaceResource_ArenaSet2Tiles_VRAM2000 $0A4682 */
/* @external SharedDicePalaceBoardArenaSet2Tiles $09F788 */
/* @external DicePalaceResource_ArenaSet2Tiles_VRAM4C40 $0A4CAA */
/* @external SharedDicePalaceInteriorBlackBeatTiles_VRAM6000 $0F2836 */
/* @external SharedPlayerSpriteTiles_VRAM6B60 $0F2FC2 */
/* @external SharedDicePalaceInteriorBoardTiles_VRAM0A00 $0A0418 */
/* @external DicePalaceResource_MelonBreadTiles_VRAM6000 $0F4C40 */
/* @external DicePalaceResource_TimeronTiles_VRAM6000 $0F46B2 */
/* @external SharedDicePalaceValvalionTiles $0EC466 */
/* @external DicePalaceResource_PitTiles_VRAM6000 $0F33DE */
/* @external DicePalaceResource_CurryRiceCollectItemsTiles_VRAM6000 $0F2BF6 */
/* @external DicePalaceResource_VortexBaseTiles_VRAM6000 $0F3860 */
/* @external SharedStageCommonTiles_Primary $0EA4DE */
/* @external SharedStageCommonTiles_Secondary $0EB56C */
/* @external DicePalaceResource_SuperGondolaColorBarrierTiles_VRAM6000 $0F3C1A */
/* @external DicePalaceResource_TimedRobotDemolitionTiles_VRAM6000 $0F3AE4 */
/* @external DicePalaceResource_MinionSoldierPhantomTiles_VRAM6000 $0F64F8 */
/* @external DicePalaceResource_AbarenbouGelTiles_VRAM6000 $0A03EE */
/* @external DicePalaceResource_BlackBeatTiles_VRAM2000 $0A51D0 */
/* @external DicePalaceResource_BlackBeatTiles_VRAM4000 $0A6458 */
/* @external DicePalaceResource_BlackBeatTiles_VRAM6C00 $0F4F26 */
/* @external DicePalaceResource_BlackBeatTiles_VRAM71E0 $0F64DC */
/* @external SharedDicePalaceArenaBackdropTiles $0F52FA */
/* @external DicePalaceResource_BlackBeatTiles_VRAM7680 $0F5532 */
/* @external DicePalace_BlackBeatMetatiles $0A8E0C */
/* @external DicePalace_BlackBeatBoardCollision $0A9B68 */
/* END MODULE OWNERSHIP */
/*
 * Dice Palace scene-resource selection.
 *
 * The encounter index first selects one of three shared arena command lists
 * through the byte map at $041482. Unless that byte is $FF, the selected shared
 * list runs and control deliberately falls through to the sixteen-entry
 * supplemental-or-standalone resource table at $041436. Some entries are
 * shared by multiple encounters; the `$0A` entry is a complete scene stream and
 * deliberately runs without a shared arena set.
 */

    .section .rom.dice_palace_resource_commands,"ax",@progbits

    .global DicePalaceEncounter_LoadResourceCommands

    .extern ImmediateCommandInterpreter_Run
    .extern DicePalace_ArenaSet1_Metatiles
    .extern DicePalace_ArenaSet1_CollisionAttributes
    .extern DicePalace_ArenaSet2_Metatiles
    .extern DicePalace_ArenaSet2_CollisionAttributes
    .extern SharedDicePalaceArenaInterior_ForegroundMetatiles
    .extern SharedDicePalaceArenaInterior_CollisionAttributes
    .extern SharedDicePalaceEncounterInterior_BackgroundMetatiles
    .extern SharedDicePalaceEncounterInterior_ForegroundChunks
    .extern SharedDicePalaceBoardInterior_BackgroundChunks
    .extern SharedDicePalaceBoardInterior_ForegroundLayout
    .extern SharedDicePalaceBoardInterior_BackgroundLayout
    .extern SharedDicePalaceArenaSet0InteriorTiles_VRAM2000
    .extern SharedDicePalaceArenaSet0InteriorTiles
    .extern DicePalaceResource_ArenaSet1Tiles_VRAM2000
    .extern DicePalaceResource_ArenaSet1Tiles_VRAM4000
    .extern DicePalaceResource_ArenaSet2Tiles_VRAM2000
    .extern SharedDicePalaceBoardArenaSet2Tiles
    .extern DicePalaceResource_ArenaSet2Tiles_VRAM4C40
    .extern SharedDicePalaceInteriorBlackBeatTiles_VRAM6000
    .extern SharedPlayerSpriteTiles_VRAM6B60
    .extern SharedDicePalaceInteriorBoardTiles_VRAM0A00
    .extern DicePalaceResource_MelonBreadTiles_VRAM6000
    .extern DicePalaceResource_TimeronTiles_VRAM6000
    .extern SharedDicePalaceValvalionTiles
    .extern DicePalaceResource_PitTiles_VRAM6000
    .extern DicePalaceResource_CurryRiceCollectItemsTiles_VRAM6000
    .extern DicePalaceResource_VortexBaseTiles_VRAM6000
    .extern SharedStageCommonTiles_Primary
    .extern SharedStageCommonTiles_Secondary
    .extern DicePalaceResource_SuperGondolaColorBarrierTiles_VRAM6000
    .extern DicePalaceResource_TimedRobotDemolitionTiles_VRAM6000
    .extern DicePalaceResource_MinionSoldierPhantomTiles_VRAM6000
    .extern DicePalaceResource_AbarenbouGelTiles_VRAM6000
    .extern DicePalaceResource_BlackBeatTiles_VRAM2000
    .extern DicePalaceResource_BlackBeatTiles_VRAM4000
    .extern DicePalaceResource_BlackBeatTiles_VRAM6C00
    .extern DicePalaceResource_BlackBeatTiles_VRAM71E0
    .extern SharedDicePalaceArenaBackdropTiles
    .extern DicePalaceResource_BlackBeatTiles_VRAM7680
    .extern DicePalace_BlackBeatMetatiles
    .extern DicePalace_BlackBeatBoardCollision
    .include "../../gnu/game_ram.inc"
    .include "../../gnu/stages/dice_palace.inc"

/* Immediate-command record opcodes; sources use their owning asset names. */
    .equ DicePalaceResourceCommand_Tiles, 3
    .equ DicePalaceResourceCommand_RamBytes, 6
    .equ DicePalaceResourceCommand_End, 0xffff

/*
 * Load the encounter's shared arena, then supplemental/standalone resources.
 * @input A5.l Dice Palace board/encounter controller
 * @trash D0 D1 D2 D3 D4 D5 D6 D7 A0 A1 A2 A3 A4
 * @preserve A5 A6
 * @effect One/two synchronous immediate streams: tile VRAM writes, decoded map
 *         RAM, command decode scratch/reservoir and VDP auto-increment changes.
 * @note Encounter index must be even $00..$1E; no checks. $FF map entry skips
 *       the shared set. Re-read encounter index after the first stream, not a
 *       snapshot. Callee owns row/chunk SR masks; no DMA-queue submission.
 *       Last negative opcode MOVE leaves N=1/Z=0/V=C=0, X path-dependent.
 * @evidence Confirmed
 */
DicePalaceEncounter_LoadResourceCommands:
    movea.l  #DicePalaceEncounterResourceSetMap, a0
    move.w  dicePalaceEncounterIndex(a5), d0
    asr.w  #0x1, d0
    move.b  (a0, d0.w), d0
    cmpi.b  #0xFF, d0
/*
 * $FF skips the shared list and runs only the encounter overlay.
 */
    beq.opt  DicePalaceEncounter_RunOverlayCommands
/*
 * Clear the stale high byte before using the mapped value as an address-register index.
 */
    andi.w  #0xFF, d0
    movea.l  #DicePalaceSharedArenaResourceCommands, a0
    bsr.opt  DicePalaceEncounter_RunSelectedResourceCommands
/*
 * Convert the even encounter index to a four-byte overlay-table offset.
 */
DicePalaceEncounter_RunOverlayCommands:
    movea.l  #DicePalaceEncounterOverlayCommands, a0
    move.w  dicePalaceEncounterIndex(a5), d0
    asl.w  #0x1, d0
/*
 * Resolve the selected command-list pointer and run it; preserve the caller's object pointer in a5.
 */
DicePalaceEncounter_RunSelectedResourceCommands:
    movea.l  (a0, d0.w), a0
    move.l  a5, -(a7)
    jsr  ImmediateCommandInterpreter_Run.l
    movea.l  (a7)+, a5
    rts

/*
 * Supplemental-or-standalone resource commands indexed by the even encounter index.
 */

DicePalaceEncounterOverlayCommands:
    .4byte  DicePalaceBoard_OverlayResourceCommands /* encounter $00 */
    .4byte  Valvalion_AdditionalTileCommands /* encounter $02 */
    .4byte  DicePalacePit_AdditionalTileCommands /* encounter $04 */
    .4byte  CurryRiceCollectItems_AdditionalTileCommands /* encounter $06 Curry Rice + $0C Collect Items */
    .4byte  VortexBase_AdditionalTileCommands /* encounter $08 */
    .4byte  BlackBeatStepper_ResourceCommands /* encounter $0A: standalone */
    .4byte  CurryRiceCollectItems_AdditionalTileCommands /* encounter $0C Collect Items */
    .4byte  RushAndGoCombatClimb_AdditionalTileCommands
    .4byte  SuperGondolaColorBarrierMaze_AdditionalTileCommands /* encounter $10 Super Gondola */
    .4byte  DicePalaceTimedRobotDemolition_AdditionalTileCommands /* encounter $12 */
    .4byte  SuperGondolaColorBarrierMaze_AdditionalTileCommands /* encounter $14 Color Barrier Maze */
    .4byte  Timeron_AdditionalTileCommands /* encounter $16 */
    .4byte  MelonBread_AdditionalTileCommands /* encounter $18 */
    .4byte  MinionSoldierPhantom_AdditionalTileCommands /* encounter $1A Minion Soldier */
    .4byte  AbarenbouGel_AdditionalTileCommands /* encounter $1C */
    .4byte  MinionSoldierPhantom_AdditionalTileCommands /* encounter $1E Phantom */

/*
 * Shared arena resource sets selected by the byte map below.
 */

DicePalaceSharedArenaResourceCommands:
    .4byte  DicePalaceArenaResourceSet0Commands
    .4byte  DicePalaceArenaResourceSet1Commands
    .4byte  DicePalaceArenaResourceSet2Commands

/*
 * Sixteen encounter entries: values 0, 4, and 8 index the shared-resource
 * pointer table; $FF skips directly to the encounter overlay.
 */

DicePalaceEncounterResourceSetMap:
    .byte  0x00,0x00,0x00,0x08,0x00,0xFF,0x00,0x04,0x04,0x08,0x04,0x00,0x00,0x00,0x00,0x00

/* Native immediate records: opcode word, source pointer, destination word;
 * a negative opcode terminates. Tile/map payloads use editable asset sources. */

DicePalaceArenaResourceSet0Commands:
/*
 * decode 4bpp tiles to VRAM; 256 tiles / 8192 packed bytes
 * source $0A0DC0..$0A1F16, destination VRAM $2000
 */
    .2byte  DicePalaceResourceCommand_Tiles
    .4byte  SharedDicePalaceArenaSet0InteriorTiles_VRAM2000
    .2byte  0x2000

/*
 * decode 4bpp tiles to VRAM; 214 tiles / 6848 packed bytes
 * source $0A1F16..$0A2D84, destination VRAM $4000
 */
    .2byte  DicePalaceResourceCommand_Tiles
    .4byte  SharedDicePalaceArenaSet0InteriorTiles
    .2byte  0x4000

/*
 * decompress byte-token stream to RAM; 6240 decoded bytes
 * source $0A795A..$0A8412, destination RAM $FFFF4000
 */
    .2byte  DicePalaceResourceCommand_RamBytes
    .4byte  SharedDicePalaceArenaInterior_ForegroundMetatiles
    .2byte  0x4000

/*
 * decompress byte-token stream to RAM; 768 decoded bytes
 * source $0A9A96..$0A9ADC, destination RAM $FFFF7800
 */
    .2byte  DicePalaceResourceCommand_RamBytes
    .4byte  SharedDicePalaceArenaInterior_CollisionAttributes
    .2byte  0x7800

    .2byte  DicePalaceResourceCommand_End

DicePalaceArenaResourceSet1Commands:
/*
 * decode 4bpp tiles to VRAM; 256 tiles / 8192 packed bytes
 * source $0A2D84..$0A3AB2, destination VRAM $2000
 */
    .2byte  DicePalaceResourceCommand_Tiles
    .4byte  DicePalaceResource_ArenaSet1Tiles_VRAM2000
    .2byte  0x2000

/*
 * decode 4bpp tiles to VRAM; 220 tiles / 7040 packed bytes
 * source $0A3AB2..$0A4682, destination VRAM $4000
 */
    .2byte  DicePalaceResourceCommand_Tiles
    .4byte  DicePalaceResource_ArenaSet1Tiles_VRAM4000
    .2byte  0x4000

/*
 * decompress byte-token stream to RAM; 3136 decoded bytes
 * source $0A8412..$0A8A01, destination RAM $FFFF4300
 */
    .2byte  DicePalaceResourceCommand_RamBytes
    .4byte  DicePalace_ArenaSet1_Metatiles
    .2byte  0x4300

/*
 * decompress byte-token stream to RAM; 768 decoded bytes
 * source $0A9ADC..$0A9B37, destination RAM $FFFF7800
 */
    .2byte  DicePalaceResourceCommand_RamBytes
    .4byte  DicePalace_ArenaSet1_CollisionAttributes
    .2byte  0x7800

    .2byte  DicePalaceResourceCommand_End

DicePalaceArenaResourceSet2Commands:
/*
 * decode 4bpp tiles to VRAM; 95 tiles / 3040 packed bytes
 * source $0A4682..$0A4CAA, destination VRAM $2000
 */
    .2byte  DicePalaceResourceCommand_Tiles
    .4byte  DicePalaceResource_ArenaSet2Tiles_VRAM2000
    .2byte  0x2000

/*
 * decode 4bpp tiles to VRAM; 178 tiles / 5696 packed bytes
 * source $09F788..$0A03EE, destination VRAM $3600
 */
    .2byte  DicePalaceResourceCommand_Tiles
    .4byte  SharedDicePalaceBoardArenaSet2Tiles
    .2byte  0x3600

/*
 * decode 4bpp tiles to VRAM; 81 tiles / 2592 packed bytes
 * source $0A4CAA..$0A51D0, destination VRAM $4C40
 */
    .2byte  DicePalaceResourceCommand_Tiles
    .4byte  DicePalaceResource_ArenaSet2Tiles_VRAM4C40
    .2byte  0x4C40

/*
 * decompress byte-token stream to RAM; 2784 decoded bytes
 * source $0A8A02..$0A8E0C, destination RAM $FFFF4300
 */
    .2byte  DicePalaceResourceCommand_RamBytes
    .4byte  DicePalace_ArenaSet2_Metatiles
    .2byte  0x4300

/*
 * decompress byte-token stream to RAM; 768 decoded bytes
 * source $0A9B38..$0A9B67, destination RAM $FFFF7800
 */
    .2byte  DicePalaceResourceCommand_RamBytes
    .4byte  DicePalace_ArenaSet2_CollisionAttributes
    .2byte  0x7800

    .2byte  DicePalaceResourceCommand_End

DicePalaceBoard_OverlayResourceCommands:
/*
 * decode 4bpp tiles to VRAM; 91 tiles / 2912 packed bytes
 * source $0F2836..$0F2BF6, destination VRAM $6000
 */
    .2byte  DicePalaceResourceCommand_Tiles
    .4byte  SharedDicePalaceInteriorBlackBeatTiles_VRAM6000
    .2byte  0x6000

/*
 * decode 4bpp tiles to VRAM; 51 tiles / 1632 packed bytes
 * source $0F2FC2..$0F33DE, destination VRAM $6B60
 */
    .2byte  DicePalaceResourceCommand_Tiles
    .4byte  SharedPlayerSpriteTiles_VRAM6B60
    .2byte  0x6B60

/*
 * decompress byte-token stream to RAM; 2208 decoded bytes
 * source $0A9272..$0A9671, destination RAM $FFFF3000
 */
    .2byte  DicePalaceResourceCommand_RamBytes
    .4byte  SharedDicePalaceEncounterInterior_BackgroundMetatiles
    .2byte  0x3000

/*
 * decompress byte-token stream to RAM; 1600 decoded bytes
 * source $0A9672..$0A99AC, destination RAM $FFFF6000
 */
    .2byte  DicePalaceResourceCommand_RamBytes
    .4byte  SharedDicePalaceEncounterInterior_ForegroundChunks
    .2byte  0x6000

/*
 * decode 4bpp tiles to VRAM; 176 tiles / 5632 packed bytes
 * source $0A0418..$0A0DC0, destination VRAM $0A00
 */
    .2byte  DicePalaceResourceCommand_Tiles
    .4byte  SharedDicePalaceInteriorBoardTiles_VRAM0A00
    .2byte  0x0A00

/*
 * decompress byte-token stream to RAM; 384 decoded bytes
 * source $0A99AC..$0A99FA, destination RAM $FFFF6800
 */
    .2byte  DicePalaceResourceCommand_RamBytes
    .4byte  SharedDicePalaceBoardInterior_BackgroundChunks
    .2byte  0x6800

/*
 * decompress byte-token stream to RAM; 96 decoded bytes
 * source $0A99FA..$0A9A1A, destination RAM $FFFF7000
 */
    .2byte  DicePalaceResourceCommand_RamBytes
    .4byte  SharedDicePalaceBoardInterior_ForegroundLayout
    .2byte  0x7000

/*
 * decompress byte-token stream to RAM; 96 decoded bytes
 * source $0A9A1A..$0A9A2A, destination RAM $FFFF7400
 */
    .2byte  DicePalaceResourceCommand_RamBytes
    .4byte  SharedDicePalaceBoardInterior_BackgroundLayout
    .2byte  0x7400

    .2byte  DicePalaceResourceCommand_End

MelonBread_AdditionalTileCommands:
/*
 * decode 4bpp tiles to VRAM; 25 tiles / 800 packed bytes
 * source $0F4C40..$0F4DB2, destination VRAM $6000
 */
    .2byte  DicePalaceResourceCommand_Tiles
    .4byte  DicePalaceResource_MelonBreadTiles_VRAM6000
    .2byte  0x6000

    .2byte  DicePalaceResourceCommand_End

Timeron_AdditionalTileCommands:
/*
 * decode 4bpp tiles to VRAM; 84 tiles / 2688 packed bytes
 * source $0F46B2..$0F4C40, destination VRAM $6000
 */
    .2byte  DicePalaceResourceCommand_Tiles
    .4byte  DicePalaceResource_TimeronTiles_VRAM6000
    .2byte  0x6000

    .2byte  DicePalaceResourceCommand_End

Valvalion_AdditionalTileCommands:
/*
 * decode 4bpp tiles to VRAM; 107 tiles / 3424 packed bytes
 * source $0EC466..$0ECBA6, destination VRAM $6000
 */
    .2byte  DicePalaceResourceCommand_Tiles
    .4byte  SharedDicePalaceValvalionTiles
    .2byte  0x6000

    .2byte  DicePalaceResourceCommand_End

DicePalacePit_AdditionalTileCommands:
/*
 * decode 4bpp tiles to VRAM; 64 tiles / 2048 packed bytes
 * source $0F33DE..$0F3860, destination VRAM $6000
 */
    .2byte  DicePalaceResourceCommand_Tiles
    .4byte  DicePalaceResource_PitTiles_VRAM6000
    .2byte  0x6000

    .2byte  DicePalaceResourceCommand_End

CurryRiceCollectItems_AdditionalTileCommands:
/* shared by encounters $06 Curry Rice and $0C Collect Items */
/*
 * decode 4bpp tiles to VRAM; 44 tiles / 1408 packed bytes
 * source $0F2BF6..$0F2FC2, destination VRAM $6000
 */
    .2byte  DicePalaceResourceCommand_Tiles
    .4byte  DicePalaceResource_CurryRiceCollectItemsTiles_VRAM6000
    .2byte  0x6000

    .2byte  DicePalaceResourceCommand_End

VortexBase_AdditionalTileCommands:
/*
 * decode 4bpp tiles to VRAM; 9 tiles / 288 packed bytes
 * source $0F3860..$0F38FC, destination VRAM $6000
 */
    .2byte  DicePalaceResourceCommand_Tiles
    .4byte  DicePalaceResource_VortexBaseTiles_VRAM6000
    .2byte  0x6000

    .2byte  DicePalaceResourceCommand_End

RushAndGoCombatClimb_AdditionalTileCommands:
/*
 * decode 4bpp tiles to VRAM; 256 tiles / 8192 packed bytes
 * source $0EA4DE..$0EB56C, destination VRAM $6000
 */
    .2byte  DicePalaceResourceCommand_Tiles
    .4byte  SharedStageCommonTiles_Primary
    .2byte  0x6000

/*
 * decode 4bpp tiles to VRAM; 127 tiles / 4064 packed bytes
 * source $0EB56C..$0EBE40, destination VRAM $8000
 */
    .2byte  DicePalaceResourceCommand_Tiles
    .4byte  SharedStageCommonTiles_Secondary
    .2byte  0x8000

    .2byte  DicePalaceResourceCommand_End

SuperGondolaColorBarrierMaze_AdditionalTileCommands:
/* shared by encounters $10 Super Gondola and $14 Color Barrier Maze */
/*
 * decode 4bpp tiles to VRAM; 150 tiles / 4800 packed bytes
 * source $0F3C1A..$0F46B2, destination VRAM $6000
 */
    .2byte  DicePalaceResourceCommand_Tiles
    .4byte  DicePalaceResource_SuperGondolaColorBarrierTiles_VRAM6000
    .2byte  0x6000

    .2byte  DicePalaceResourceCommand_End

DicePalaceTimedRobotDemolition_AdditionalTileCommands:
/*
 * decode 4bpp tiles to VRAM; 17 tiles / 544 packed bytes
 * source $0F3AE4..$0F3C1A, destination VRAM $6000
 */
    .2byte  DicePalaceResourceCommand_Tiles
    .4byte  DicePalaceResource_TimedRobotDemolitionTiles_VRAM6000
    .2byte  0x6000

    .2byte  DicePalaceResourceCommand_End

MinionSoldierPhantom_AdditionalTileCommands:
/* shared by encounters $1A Minion Soldier and $1E Phantom */
/*
 * decode 4bpp tiles to VRAM; 87 tiles / 2784 packed bytes
 * source $0F64F8..$0F6B0C, destination VRAM $6000
 */
    .2byte  DicePalaceResourceCommand_Tiles
    .4byte  DicePalaceResource_MinionSoldierPhantomTiles_VRAM6000
    .2byte  0x6000

    .2byte  DicePalaceResourceCommand_End

AbarenbouGel_AdditionalTileCommands:
/*
 * decode 4bpp tiles to VRAM; 3 tiles / 96 packed bytes
 * source $0A03EE..$0A0418, destination VRAM $6000
 */
    .2byte  DicePalaceResourceCommand_Tiles
    .4byte  DicePalaceResource_AbarenbouGelTiles_VRAM6000
    .2byte  0x6000

    .2byte  DicePalaceResourceCommand_End

BlackBeatStepper_ResourceCommands:
/*
 * decode 4bpp tiles to VRAM; 256 tiles / 8192 packed bytes
 * source $0A51D0..$0A6458, destination VRAM $2000
 */
    .2byte  DicePalaceResourceCommand_Tiles
    .4byte  DicePalaceResource_BlackBeatTiles_VRAM2000
    .2byte  0x2000

/*
 * decode 4bpp tiles to VRAM; 105 tiles / 3360 packed bytes
 * source $0A6458..$0A6D42, destination VRAM $4000
 */
    .2byte  DicePalaceResourceCommand_Tiles
    .4byte  DicePalaceResource_BlackBeatTiles_VRAM4000
    .2byte  0x4000

/*
 * decode 4bpp tiles to VRAM; 91 tiles / 2912 packed bytes
 * source $0F2836..$0F2BF6, destination VRAM $6000
 */
    .2byte  DicePalaceResourceCommand_Tiles
    .4byte  SharedDicePalaceInteriorBlackBeatTiles_VRAM6000
    .2byte  0x6000

/*
 * decode 4bpp tiles to VRAM; 44 tiles / 1408 packed bytes
 * source $0F4F26..$0F52FA, destination VRAM $6C00
 */
    .2byte  DicePalaceResourceCommand_Tiles
    .4byte  DicePalaceResource_BlackBeatTiles_VRAM6C00
    .2byte  0x6C00

/*
 * decode 4bpp tiles to VRAM; 1 tile / 32 packed bytes
 * source $0F64DC..$0F64F8, destination VRAM $71E0
 */
    .2byte  DicePalaceResourceCommand_Tiles
    .4byte  DicePalaceResource_BlackBeatTiles_VRAM71E0
    .2byte  0x71E0

/*
 * decode 4bpp tiles to VRAM; 36 tiles / 1152 packed bytes
 * source $0F52FA..$0F5532, destination VRAM $7200
 */
    .2byte  DicePalaceResourceCommand_Tiles
    .4byte  SharedDicePalaceArenaBackdropTiles
    .2byte  0x7200

/*
 * decode 4bpp tiles to VRAM; 72 tiles / 2304 packed bytes
 * source $0F5532..$0F5988, destination VRAM $7680
 */
    .2byte  DicePalaceResourceCommand_Tiles
    .4byte  DicePalaceResource_BlackBeatTiles_VRAM7680
    .2byte  0x7680

/*
 * decompress byte-token stream to RAM; 1888 decoded bytes
 * source $0A8E0C..$0A9271, destination RAM $FFFF4300
 */
    .2byte  DicePalaceResourceCommand_RamBytes
    .4byte  DicePalace_BlackBeatMetatiles
    .2byte  0x4300

/*
 * decompress byte-token stream to RAM; 2208 decoded bytes
 * source $0A9272..$0A9671, destination RAM $FFFF3000
 */
    .2byte  DicePalaceResourceCommand_RamBytes
    .4byte  SharedDicePalaceEncounterInterior_BackgroundMetatiles
    .2byte  0x3000

/*
 * decompress byte-token stream to RAM; 1600 decoded bytes
 * source $0A9672..$0A99AC, destination RAM $FFFF6000
 */
    .2byte  DicePalaceResourceCommand_RamBytes
    .4byte  SharedDicePalaceEncounterInterior_ForegroundChunks
    .2byte  0x6000

/*
 * decompress byte-token stream to RAM; 768 decoded bytes
 * source $0A9B68..$0A9BB2, destination RAM $FFFF7800
 */
    .2byte  DicePalaceResourceCommand_RamBytes
    .4byte  DicePalace_BlackBeatBoardCollision
    .2byte  0x7800

    .2byte  DicePalaceResourceCommand_End
