/* MODULE OWNERSHIP */
/* @module screen_initialization $002A32 $003050 */
/* @region m68k_code display_and_scene_buffers_clear $002A32 $002A56 */
/* @region m68k_code gameplay_object_and_sprite_buffers_clear $002A56 $002A6C */
/* @region m68k_code startup_palette_initialize $002A6C $002A7C */
/* @region m68k_code frame_and_input_buffers_initialize $002A7C $002AAA */
/* @region m68k_code command_buffer_and_vram_tiles_clear $002AAA $002AB4 */
/* @region m68k_code vdp_registers_apply_default $002AB4 $002AD6 */
/* @region m68k_code vdp_register_cache_load_presets $002AD6 $002AFA */
/* @region structured_data vdp_register_preset_default $002AFA $002B12 */
/* @region structured_data vdp_register_init_alternate $002B12 $002B2A */
/* @region m68k_code io_ports_initialize $002B2A $002B68 */
/* @region m68k_code SceneMapWorkspace_Clear $002B68 $002B82 */
/* @region m68k_code SceneMap_ClearForegroundTileMap $002B82 $002B9C */
/* @region m68k_code SceneWorkspace8000_Clear $002B9C $002BB4 */
/* @region m68k_code SceneFrameAndScratch_Clear $002BB4 $002BE2 */
/* @region m68k_code SceneSelectionState_Clear $002BE2 $002BFA */
/* @region m68k_code GameStateFrameBlock_Clear $002BFA $002C12 */
/* @region m68k_code PlayerBlocks_ClearBoth $002C12 $002C2A */
/* @region m68k_code Player1Block_Clear $002C2A $002C42 */
/* @region m68k_code Player2Block_Clear $002C42 $002C5A */
/* @region m68k_code ActivePlayerRecords_Clear $002C5A $002C88 */
/* @region m68k_code SharedAuxiliaryRecordBlock_Clear $002C88 $002CA0 */
/* @region m68k_code SharedAuxiliaryRecord_Clear $002CA0 $002CB8 */
/* @region m68k_code SceneCameraState_Clear $002CB8 $002CD0 */
/* @region m68k_code HudWindowTilemapShadow_Clear $002CD0 $002CE8 */
/* @region m68k_code CommandDecodeWorkBuffer_Clear $002CE8 $002D00 */
/* @region m68k_code CollisionRecordPointerList0_Clear $002D00 $002D18 */
/* @region m68k_code SpriteEmissionState_Clear $002D18 $002D30 */
/* @region m68k_code player_object_pools_clear_all $002D30 $002D50 */
/* @region m68k_code auxiliary_object_pools_clear $002D50 $002D68 */
/* @region m68k_code SpriteAttributeBuffer_Clear $002D68 $002D80 */
/* @region m68k_code PaletteBuffers_Clear $002D80 $002D98 */
/* @region m68k_code VdpDmaSourceBufferE400_Clear $002D98 $002DB0 */
/* @region m68k_code WorkBufferEC00_Clear $002DB0 $002DC8 */
/* @region m68k_code WorkRamF000_Clear $002DC8 $002DE0 */
/* @region m68k_code InputAndVdpBookkeeping_Clear $002DE0 $002DF8 */
/* @region m68k_code VdpVram_ClearAll $002DF8 $002E28 */
/* @region m68k_code VdpVram_ClearBelowTables $002E28 $002E58 */
/* @region m68k_code VdpVram_ClearTileArea $002E58 $002E88 */
/* @region m68k_code VdpVram_Clear6000ToBFFF $002E88 $002EB8 */
/* @region m68k_code VdpVram_ClearPlaneA $002EB8 $002EE8 */
/* @region m68k_code VdpVram_ClearWindowPlane $002EE8 $002F18 */
/* @region m68k_code VdpVram_ClearPlaneB $002F18 $002F48 */
/* @region m68k_code VdpVram_ClearHScrollTable $002F48 $002F78 */
/* @region m68k_code VdpVram_ClearSpriteTable $002F78 $002FA8 */
/* @region m68k_code VdpVsram_Clear $002FA8 $002FCE */
/* @region m68k_code VdpCram_Clear $002FCE $002FF2 */
/* @region m68k_code LongwordBlock_Fill256 $002FF2 $003046 */
/* @region m68k_code LongwordBlock_Copy4 $003046 $003050 */
/* @external ControllerInput_Initialize $003050 */
/* @external PaletteLoader_LoadFourLines $001BE4 */
/* @external PalettePointerTable_Startup $01BA36 */
/* END MODULE OWNERSHIP */
/*
 * Screen/runtime reset services: fixed RAM windows, VDP tables, register
 * presets, controller sampling and startup palette installation. Group entries
 * deliberately select different reset scopes; none is a whole-machine reset.
 */

    .section .rom.screen_initialization,"ax",@progbits

    .global DisplayAndSceneBuffers_Clear
    .global GameplayRecordAndSpriteBuffers_Clear
    .global StartupPalette_Initialize
    .global FrameAndInputBuffers_Initialize
    .global CommandBufferAndVramTiles_Clear
    .global VdpRegisters_ApplyDefault
    .global VdpRegisterCache_LoadDefault
    .global VdpRegisterCache_LoadAlternate
    .global IoPorts_Initialize
    .global SceneMap_ClearForegroundTileMap
    .global SceneWorkspace8000_Clear
    .global SceneFrameAndScratch_Clear
    .global SceneSelectionState_Clear
    .global PlayerBlocks_ClearBoth
    .global PlayerAndAuxiliaryRecords_ClearAll
    .global AuxiliaryRecordPools_Clear
    .global VdpVram_ClearPlaneA
    .global VdpVram_ClearPlaneB

    .extern ControllerInput_Initialize
    .extern PaletteLoader_LoadFourLines
    .extern PalettePointerTable_Startup

    .include "../gnu/game_ram.inc"
#include "../gnu/hardware/vdp.inc"
    .include "../gnu/game_vdp.inc"

    .equ ScreenClear_BatchBytes, 16
    .equ ScreenInit_RegisterCount, 24

/* @effect Plane A/B/Window, HScroll and VSRAM zeroed; RAM map workspace,
 *         camera block and default H/V staging windows cleared
 * @trash D0 D1 A0
 * @note Low 32 KiB RAM includes both maps AND their resources/attributes.
 *       Line-scroll arrays and HUD RAM shadow are outside this reset scope.
 *       VSRAM tail forces SR=$2300; entry SR is NOT restored. No DMA queue.
 */
DisplayAndSceneBuffers_Clear:
    bsr.w  VdpVram_ClearPlaneA
    bsr.w  VdpVram_ClearPlaneB
    bsr.w  VdpVram_ClearWindowPlane
    bsr.w  SceneMapWorkspace_Clear
    bsr.w  SceneCameraState_Clear
    bsr.w  VdpDmaSourceBufferE400_Clear
    bsr.w  VdpVram_ClearHScrollTable
    bsr.w  WorkBufferEC00_Clear
    bra.w  VdpVsram_Clear

/* @effect Player base records, auxiliary/pool windows, renderer state and SAT
 *         shadow cleared; VRAM SAT zeroed
 * @trash D0 D1 A0
 * @note Player fields beyond +$60 survive. RAM SAT clear covers 78 entries,
 *       VRAM SAT clear 80. Individual VRAM clear restores SR; RAM clear CCR
 *       survives it. Does not seed reserved entries or initialize pool lists.
 */
GameplayRecordAndSpriteBuffers_Clear:
    bsr.w  PlayerAndAuxiliaryRecords_ClearAll
    bsr.w  SharedAuxiliaryRecordBlock_Clear
    bsr.w  SpriteEmissionState_Clear
    bsr.w  SpriteAttributeBuffer_Clear
    bsr.w  VdpVram_ClearSpriteTable
    rts

/* @effect Both 64-word 0BGR palette buffers loaded from the startup four-line
 *         pointer table (editable palettes owned by title_menu_palettes)
 * @trash D0 D1 A0-A3
 * @note No CRAM write or queue publication. Final NZVC from last palette long;
 *       X survives. D1 low word=$FFFF from the preceding buffer clear.
 */
StartupPalette_Initialize:
    bsr.w  PaletteBuffers_Clear
    lea.l  PalettePointerTable_Startup.l, a0
    jmp  PaletteLoader_LoadFourLines.l

/* @effect Bookkeeping, $700-byte F000 arena and collision list 0 cleared;
 *         controllers actually sampled; both DMA cursors reset to empty;
 *         default HScroll/VScroll source pointers installed
 * @trash D0-D3 A0-A3
 * @note Only collision list 0 storage is cleared; all eight counts are in the
 *       bookkeeping window. Cache at F7D0 survives. Pending DMA is discarded,
 *       not drained. Controller initialization falls through
 *       to polling and unbounded Z80 bus waits; first samples have no pressed
 *       edges. VBlankFullUpdateReady remains
 *       zero for the caller to republish. Final NZVC=8 (negative pointer),
 *       X from polling. No SR save/restore or VDP writes in this group.
 */
FrameAndInputBuffers_Initialize:
    bsr.w  InputAndVdpBookkeeping_Clear
    bsr.w  WorkRamF000_Clear
    bsr.w  CollisionRecordPointerList0_Clear
    bsr.w  ControllerInput_Initialize
    move.w  #VdpDmaQueue_EmptyCursor, VdpDmaQueue_Cursor.w
    move.w  #VdpDmaQueue_EmptyCursor, VdpDmaStaging_Cursor.w
    move.l  #HScrollDefaultBuffer, HScrollDmaSource.w
    move.l  #VScrollDefaultBuffer, VScrollDmaSource.w
    rts

/* @effect $400-byte decode workspace and VRAM $0000..$C000 (exclusive) zeroed
 * @trash D0 D1 A0
 * @note VRAM tail restores entering SR; RAM clear gives NZVC=$4, X preserved.
 *       Tables at $C000 and above, command descriptors and queue cursors survive.
 */
CommandBufferAndVramTiles_Clear:
    bsr.w  CommandDecodeWorkBuffer_Clear
    bsr.w  VdpVram_ClearBelowTables
    rts

    .include "../gnu/hardware/io.inc"

/*
 * Apply R0..R23 in native register-index order; caller owns exclusive VDP access.
 * @output D0.w $9800; upper word retained
 * @output D7.l $0000FFFF
 * @output A0.l default preset end
 * @output A1.l $FFFFF800, exclusive register-cache end
 * @effect Writes VDP control port and all 24 cached register commands; no queue.
 * @note Other GP preserved; NZVC=$8, X=0, upper SR unchanged. No mask protection.
 */
VdpRegisters_ApplyDefault:
    lea  VdpRegisterPreset_Default(pc), a0
    lea  VdpRegisterCache_Mode1Command.w, a1
    move.w  #VDP_RegCommand_Mode1, d0
    moveq  #ScreenInit_RegisterCount-1, d7
VdpRegisters_ApplyDefaultLoop:
    move.b  (a0)+, d0
    move.w  d0, VDP_Control.l
    move.w  d0, (a1)+
    addi.w  #VDP_RegCommandStride, d0
    dbra  d7, VdpRegisters_ApplyDefaultLoop
    rts

/*
 * Seed normal cached commands for later VBlank publication, without port writes.
 * @output D0.w $9800; upper word retained
 * @output D7.l $0000FFFF
 * @output A0.l default preset end
 * @output A1.l $FFFFF800, exclusive register-cache end
 * @effect Replaces all 24 cached register commands; no queue or hardware write.
 * @note Other GP preserved; NZVC=$8, X=0, upper SR unchanged.
 */
VdpRegisterCache_LoadDefault:
    lea  VdpRegisterPreset_Default(pc), a0
    bra.opt  VdpRegisterCache_LoadPreset

/*
 * Seed the three-row Window/backdrop-$10 preset for later VBlank publication.
 * @output D0.w $9800; upper word retained
 * @output D7.l $0000FFFF
 * @output A0.l alternate preset end
 * @output A1.l $FFFFF800, exclusive register-cache end
 * @effect Replaces all 24 cached register commands; no queue or hardware write.
 * @note Other GP preserved; NZVC=$8, X=0, upper SR unchanged.
 */
VdpRegisterCache_LoadAlternate:
    lea  VdpRegisterPreset_Alternate(pc), a0
VdpRegisterCache_LoadPreset:
    lea  VdpRegisterCache_Mode1Command.w, a1
    move.w  #VDP_RegCommand_Mode1, d0
    moveq  #ScreenInit_RegisterCount-1, d7
VdpRegisterCache_LoadPresetLoop:
    move.b  (a0)+, d0
    move.w  d0, (a1)+
    addi.w  #VDP_RegCommandStride, d0
    dbra  d7, VdpRegisterCache_LoadPresetLoop
    rts

/*
 * Default 24-byte register payload applied by VdpRegisters_ApplyDefault.
 */

VdpRegisterPreset_Default:
    .byte  VDP_Mode1_MegaDriveMode
    .byte  VDP_Mode2_MegaDriveMode+VDP_Mode2_VIntEnabled
    .byte  VDP_PlaneARegisterValue(GameVram_PlaneA)
    .byte  VDP_WindowRegisterValue_H40(GameVram_Window)
    .byte  VDP_PlaneBRegisterValue(GameVram_PlaneB)
    .byte  VDP_SpriteTableRegisterValue_H40(GameVram_SpriteTable)
    .byte  0x00 /* R6: unused */
    .byte  0x00 /* R7: backdrop palette entry 0 */
    .byte  0x00 /* R8: unused */
    .byte  0x00 /* R9: unused */
    .byte  0x00 /* R10: H-Int counter */
    .byte  0x00 /* R11: plane H/V scrolling */
    .byte  VDP_Mode4_H40
    .byte  VDP_HScrollTableRegisterValue(GameVram_HScrollTable)
    .byte  0x00 /* R14: unused */
    .byte  0x02 /* R15: data-port autoincrement in bytes */
    .byte  VDP_PlaneSize_64x32
    .byte  0x00 /* R17: Window starts at the left edge */
    .byte  0x00 /* R18: Window hidden above the screen */
    .byte  0x00,0x00,0x00,0x00,0x00 /* R19-R23: inactive DMA parameters */

/*
 * Alternate payload exposes a three-row Window strip and uses backdrop color
 * $10.  The table bases and display mode are otherwise identical.
 */

VdpRegisterPreset_Alternate:
    .byte  VDP_Mode1_MegaDriveMode
    .byte  VDP_Mode2_MegaDriveMode+VDP_Mode2_VIntEnabled
    .byte  VDP_PlaneARegisterValue(GameVram_PlaneA)
    .byte  VDP_WindowRegisterValue_H40(GameVram_Window)
    .byte  VDP_PlaneBRegisterValue(GameVram_PlaneB)
    .byte  VDP_SpriteTableRegisterValue_H40(GameVram_SpriteTable)
    .byte  0x00 /* R6: unused */
    .byte  0x10 /* R7: backdrop palette entry $10 */
    .byte  0x00 /* R8: unused */
    .byte  0x00 /* R9: unused */
    .byte  0x00 /* R10: H-Int counter */
    .byte  0x00 /* R11: plane H/V scrolling */
    .byte  VDP_Mode4_H40
    .byte  VDP_HScrollTableRegisterValue(GameVram_HScrollTable)
    .byte  0x00 /* R14: unused */
    .byte  0x02 /* R15: data-port autoincrement in bytes */
    .byte  VDP_PlaneSize_64x32
    .byte  0x00 /* R17: Window starts at the left edge */
    .byte  0x03 /* R18: Window covers the top three tile rows */
    .byte  0x00,0x00,0x00,0x00,0x00 /* R19-R23: inactive DMA parameters */

/* @effect Zero writes to expansion TX/RX/control; both pad-control TH bits
 *         set, only P1 data TH driven high; exactly four FF00 RAM bytes zeroed
 * @preserve D0-D7 A0-A6
 * @note No pad2-data write and no full persistent-page clear. NZVC=$4, X kept.
 *       No interrupt masking; caller owns port access.
 */
IoPorts_Initialize:
    move.b  #0x0, IO_ExtSerialTx.l
    move.b  #0x0, IO_ExtSerialRx.l
    move.b  #0x0, IO_ExtSerialControl.l
    move.b  #IO_Pad_THHigh, IO_Pad1Control.l
    move.b  #IO_Pad_THHigh, IO_Pad2Control.l
    move.b  #0x0, IO_ExtControl.l
    move.b  #IO_Pad_THHigh, IO_Pad1Data.l
    clr.l  0xFFFFFF00.w /* @numeric: clears $FFFFFF00..$FFFFFF03 above descending SystemStackTop */
    rts

/*
 * Fixed RAM windows below use four long stores per DBRA iteration: byte count
 * / ScreenClear_BatchBytes iterations, with no bounds checks or allocator work.
 * Shared contract: D0=0, D1.w=$FFFF (upper retained), A0=exclusive window end;
 * other GP preserved. Final NZVC=$4 from zero store, X retained. No queue/VDP.
 * Multi-window entries repeat this contract for the last window. Several narrow
 * variants have no known roots; their literal scopes remain useful contracts.
 */

#include "../gnu/hardware.inc"

/*
 * Clear the full low $8000-byte map workspace: foreground/background rings,
 * metatile definitions, chunks, coarse maps and collision attributes.
 */
SceneMapWorkspace_Clear:
    lea.l  SceneMap_ForegroundExpandedTileMap.l, a0
    moveq  #0, d0
    move.w  #0x8000/ScreenClear_BatchBytes-1, d1
SceneMapWorkspace_ClearLoop:
    move.l  d0, (a0)+
    move.l  d0, (a0)+
    move.l  d0, (a0)+
    move.l  d0, (a0)+
    dbra  d1, SceneMapWorkspace_ClearLoop
    rts

/*
 * Clear only the complete $2000-byte foreground ring; retain loaded resources
 * and the background ring. Flying Battleship finale pairs this with VRAM clear.
 * @output D0.l zero
 * @output D1.w $FFFF; upper word retained
 * @output A0.l $FFFF2000, exclusive clear end
 * @effect Zeroes foreground ring RAM only; no queue or hardware write.
 * @note Other GP preserved; NZVC=$4, entering X/upper SR retained.
 */
SceneMap_ClearForegroundTileMap:
    lea.l  SceneMap_ForegroundExpandedTileMap.l, a0
    moveq  #0, d0
    move.w  #0x2000/ScreenClear_BatchBytes-1, d1
SceneMap_ClearForegroundTileMapLoop:
    move.l  d0, (a0)+
    move.l  d0, (a0)+
    move.l  d0, (a0)+
    move.l  d0, (a0)+
    dbra  d1, SceneMap_ClearForegroundTileMapLoop
    rts

/*
 * Clear $2000 bytes of scene-local overlay workspace, not a composed plane.
 * Uses D1; the formation teardown's ClearWithD7 entry preserves D1 instead.
 * @output D0.l zero
 * @output D1.w $FFFF; upper word retained
 * @output A0.l $FFFFA000, exclusive clear end
 * @effect Zeroes overlay workspace RAM only; no queue or hardware write.
 * @note Other GP preserved; NZVC=$4, entering X/upper SR retained.
 */
SceneWorkspace8000_Clear:
    lea.l  SceneWorkspace8000.w, a0
    moveq  #0, d0
    move.w  #SceneWorkspace8000_Bytes/ScreenClear_BatchBytes-1, d1
SceneWorkspace8000_ClearLoop:
    move.l  d0, (a0)+
    move.l  d0, (a0)+
    move.l  d0, (a0)+
    move.l  d0, (a0)+
    dbra  d1, SceneWorkspace8000_ClearLoop
    rts

/*
 * Clear the $100-byte scene-frame block and the next $100-byte raw-sprite/
 * banner workspace. These are not the scheduler's active-record list.
 * @output D0.l zero
 * @output D1.w $FFFF; upper word retained
 * @output A0.l $FFFFA200, exclusive second-window end
 * @effect Zeroes $200 scene-frame/scratch bytes; no queue or hardware write.
 * @note Other GP preserved; NZVC=$4, entering X/upper SR retained.
 */
SceneFrameAndScratch_Clear:
    lea.l  SceneFrameCounter.w, a0
    moveq  #0, d0
    move.w  #0x100/ScreenClear_BatchBytes-1, d1
SceneFrameAndScratch_ClearFrameCounterLoop:
    move.l  d0, (a0)+
    move.l  d0, (a0)+
    move.l  d0, (a0)+
    move.l  d0, (a0)+
    dbra  d1, SceneFrameAndScratch_ClearFrameCounterLoop
    lea.l  SceneFrameScratchA100.w, a0
    moveq  #0, d0
    move.w  #0x100/ScreenClear_BatchBytes-1, d1
SceneFrameAndScratch_ClearScratchLoop:
    move.l  d0, (a0)+
    move.l  d0, (a0)+
    move.l  d0, (a0)+
    move.l  d0, (a0)+
    dbra  d1, SceneFrameAndScratch_ClearScratchLoop
    rts

/*
 * Clear $80 bytes at ActivePlayerMask, which holds the active-player mask.
 * @output D0.l zero
 * @output D1.w $FFFF; upper word retained
 * @output A0.l $FFFFA280, exclusive clear end
 * @effect Zeroes selection-state RAM only; no queue or hardware write.
 * @note Other GP preserved; NZVC=$4, entering X/upper SR retained.
 */
SceneSelectionState_Clear:
    lea.l  ActivePlayerMask.w, a0
    moveq  #0, d0
    move.w  #0x80/ScreenClear_BatchBytes-1, d1
SceneSelectionState_ClearLoop:
    move.l  d0, (a0)+
    move.l  d0, (a0)+
    move.l  d0, (a0)+
    move.l  d0, (a0)+
    dbra  d1, SceneSelectionState_ClearLoop
    rts

/*
 * Clear the $80-byte top-level game-state workspace beginning with its frame
 * counter.
 */
GameStateFrameBlock_Clear:
    lea.l  GameStateFrameCounter.w, a0
    moveq  #0, d0
    move.w  #0x80/ScreenClear_BatchBytes-1, d1
GameStateFrameBlock_ClearLoop:
    move.l  d0, (a0)+
    move.l  d0, (a0)+
    move.l  d0, (a0)+
    move.l  d0, (a0)+
    dbra  d1, GameStateFrameBlock_ClearLoop
    rts

/*
 * Clear both full $200-byte player blocks, $FFFFA400..$FFFFA800 (exclusive).
 * @output D0.l zero
 * @output D1.w $FFFF; upper word retained
 * @output A0.l $FFFFA800, exclusive clear end
 * @effect Zeroes both player blocks; no queue or hardware write.
 * @note Other GP preserved; NZVC=$4, entering X/upper SR retained.
 */
PlayerBlocks_ClearBoth:
    lea.l  Player1Record.w, a0
    moveq  #0, d0
    move.w  #0x400/ScreenClear_BatchBytes-1, d1
PlayerBlocks_ClearBothLoop:
    move.l  d0, (a0)+
    move.l  d0, (a0)+
    move.l  d0, (a0)+
    move.l  d0, (a0)+
    dbra  d1, PlayerBlocks_ClearBothLoop
    rts

/*
 * Clear $200 bytes at $FFFFA400, the P1 player record alone.
 */
Player1Block_Clear:
    lea.l  Player1Record.w, a0
    moveq  #0, d0
    move.w  #0x200/ScreenClear_BatchBytes-1, d1
Player1Block_ClearLoop:
    move.l  d0, (a0)+
    move.l  d0, (a0)+
    move.l  d0, (a0)+
    move.l  d0, (a0)+
    dbra  d1, Player1Block_ClearLoop
    rts

/*
 * Clear $200 bytes at $FFFFA600, the P2 player record alone.
 */
Player2Block_Clear:
    lea.l  Player2Record.w, a0
    moveq  #0, d0
    move.w  #0x200/ScreenClear_BatchBytes-1, d1
Player2Block_ClearLoop:
    move.l  d0, (a0)+
    move.l  d0, (a0)+
    move.l  d0, (a0)+
    move.l  d0, (a0)+
    dbra  d1, Player2Block_ClearLoop
    rts

/*
 * Clear $60 bytes at $FFFFA400 and $60 at $FFFFA600: the leading record of each
 * player, without the rest of either $200-byte block.
 */
ActivePlayerRecords_Clear:
    lea.l  Player1Record.w, a0
    moveq  #0, d0
    move.w  #0x60/ScreenClear_BatchBytes-1, d1
ActivePlayerRecords_ClearPlayer1Loop:
    move.l  d0, (a0)+
    move.l  d0, (a0)+
    move.l  d0, (a0)+
    move.l  d0, (a0)+
    dbra  d1, ActivePlayerRecords_ClearPlayer1Loop
    lea.l  Player2Record.w, a0
    moveq  #0, d0
    move.w  #0x60/ScreenClear_BatchBytes-1, d1
ActivePlayerRecords_ClearPlayer2Loop:
    move.l  d0, (a0)+
    move.l  d0, (a0)+
    move.l  d0, (a0)+
    move.l  d0, (a0)+
    dbra  d1, ActivePlayerRecords_ClearPlayer2Loop
    rts

/*
 * Clear $100 bytes at $FFFFA800.
 */
SharedAuxiliaryRecordBlock_Clear:
    lea.l  AuxiliaryObjectRecord.w, a0
    moveq  #0, d0
    move.w  #0x100/ScreenClear_BatchBytes-1, d1
SharedAuxiliaryRecordBlock_ClearLoop:
    move.l  d0, (a0)+
    move.l  d0, (a0)+
    move.l  d0, (a0)+
    move.l  d0, (a0)+
    dbra  d1, SharedAuxiliaryRecordBlock_ClearLoop
    rts

/*
 * Clear $60 bytes at $FFFFA800, the leading record of that block.
 */
SharedAuxiliaryRecord_Clear:
    lea.l  AuxiliaryObjectRecord.w, a0
    moveq  #0, d0
    move.w  #0x60/ScreenClear_BatchBytes-1, d1
SharedAuxiliaryRecord_ClearLoop:
    move.l  d0, (a0)+
    move.l  d0, (a0)+
    move.l  d0, (a0)+
    move.l  d0, (a0)+
    dbra  d1, SharedAuxiliaryRecord_ClearLoop
    rts

/*
 * Clear the $100-byte scene-scroll workspace beginning with the camera records.
 */
SceneCameraState_Clear:
    lea.l  SceneCamera_PlaneA_X.w, a0
    moveq  #0, d0
    move.w  #0x100/ScreenClear_BatchBytes-1, d1
SceneCameraState_ClearLoop:
    move.l  d0, (a0)+
    move.l  d0, (a0)+
    move.l  d0, (a0)+
    move.l  d0, (a0)+
    dbra  d1, SceneCameraState_ClearLoop
    rts

/*
 * Clear $200 bytes at $FFFFB200, covering the 40x3 word Window-plane HUD shadow
 * at $FFFFB200-$FFFFB2EF.
 */
HudWindowTilemapShadow_Clear:
    lea.l  PlayerHudWindowShadow.w, a0
    moveq  #0, d0
    move.w  #0x200/ScreenClear_BatchBytes-1, d1
HudWindowTilemapShadow_ClearLoop:
    move.l  d0, (a0)+
    move.l  d0, (a0)+
    move.l  d0, (a0)+
    move.l  d0, (a0)+
    dbra  d1, HudWindowTilemapShadow_ClearLoop
    rts

/*
 * Clear the $400-byte command decode/packing work buffer.
 */
CommandDecodeWorkBuffer_Clear:
    lea.l  CommandDecodeWorkBuffer.w, a0
    moveq  #0, d0
    move.w  #0x400/ScreenClear_BatchBytes-1, d1
CommandDecodeWorkBuffer_ClearLoop:
    move.l  d0, (a0)+
    move.l  d0, (a0)+
    move.l  d0, (a0)+
    move.l  d0, (a0)+
    dbra  d1, CommandDecodeWorkBuffer_ClearLoop
    rts

/*
 * Clear $C0 bytes at ObjectCollisionList0, the first of eight adjacent
 * collision-record pointer lists.
 */
CollisionRecordPointerList0_Clear:
    lea.l  ObjectCollisionList0.w, a0
    moveq  #0, d0
    move.w  #0xC0/ScreenClear_BatchBytes-1, d1
CollisionRecordPointerList0_ClearLoop:
    move.l  d0, (a0)+
    move.l  d0, (a0)+
    move.l  d0, (a0)+
    move.l  d0, (a0)+
    dbra  d1, CollisionRecordPointerList0_ClearLoop
    rts

/*
 * Clear the renderer state and its $1C0-byte priority-link workspace.
 */
SpriteEmissionState_Clear:
    lea.l  SpriteRendererEmittedEntryCount.w, a0
    moveq  #0, d0
    move.w  #0x1C0/ScreenClear_BatchBytes-1, d1
SpriteEmissionState_ClearLoop:
    move.l  d0, (a0)+
    move.l  d0, (a0)+
    move.l  d0, (a0)+
    move.l  d0, (a0)+
    dbra  d1, SpriteEmissionState_ClearLoop
    rts

/*
 * Clear only the leading $60 bytes of each player and the shared auxiliary
 * record, then $2040 bytes spanning both auxiliary pools, gaps and main pool.
 * Player extensions survive; there is no pointer-list publication or teardown.
 * @output D0.l zero
 * @output D1.w $FFFF; upper word retained
 * @output A0.l $FFFFE000, exclusive final-window end
 * @effect Zeroes the named record/pool windows; no queue or hardware write.
 * @note Other GP preserved; NZVC=$4, entering X/upper SR retained.
 */
PlayerAndAuxiliaryRecords_ClearAll:
    bsr.w  ActivePlayerRecords_Clear
    bsr.w  SharedAuxiliaryRecord_Clear
    lea.l  AuxiliaryObjectPoolsStart.w, a0
    moveq  #0, d0
    move.w  #0x2040/ScreenClear_BatchBytes-1, d1
PlayerAndAuxiliaryRecords_ClearAllLoop:
    move.l  d0, (a0)+
    move.l  d0, (a0)+
    move.l  d0, (a0)+
    move.l  d0, (a0)+
    dbra  d1, PlayerAndAuxiliaryRecords_ClearAllLoop
    rts

/*
 * Clear $780 bytes from the auxiliary-pool base, including the two $C0-byte
 * intervening/trailing gaps. Does not clear players or the main pool at C800.
 * @output D0.l zero
 * @output D1.w $FFFF; upper word retained
 * @output A0.l $FFFFC740, exclusive clear end
 * @effect Zeroes auxiliary pools and gaps; no queue or hardware write.
 * @note Other GP preserved; NZVC=$4, entering X/upper SR retained.
 */
AuxiliaryRecordPools_Clear:
    lea.l  AuxiliaryObjectPoolsStart.w, a0
    moveq  #0, d0
    move.w  #0x780/ScreenClear_BatchBytes-1, d1
AuxiliaryRecordPools_ClearLoop:
    move.l  d0, (a0)+
    move.l  d0, (a0)+
    move.l  d0, (a0)+
    move.l  d0, (a0)+
    dbra  d1, AuxiliaryRecordPools_ClearLoop
    rts

/*
 * Clear $270 bytes = 78 eight-byte SAT records, not the complete 80-entry
 * transfer window. Its final 16 bytes survive; the palette starts later at E300.
 */
SpriteAttributeBuffer_Clear:
    lea.l  SpriteAttributeBuffer.w, a0
    moveq  #0, d0
    move.w  #0x270/ScreenClear_BatchBytes-1, d1
SpriteAttributeBuffer_ClearLoop:
    move.l  d0, (a0)+
    move.l  d0, (a0)+
    move.l  d0, (a0)+
    move.l  d0, (a0)+
    dbra  d1, SpriteAttributeBuffer_ClearLoop
    rts

/*
 * Clear both 64-word packed 0BGR palette buffers.
 */
PaletteBuffers_Clear:
    lea.l  CurrentPaletteBuffer.w, a0
    moveq  #0, d0
    move.w  #0x100/ScreenClear_BatchBytes-1, d1
PaletteBuffers_ClearLoop:
    move.l  d0, (a0)+
    move.l  d0, (a0)+
    move.l  d0, (a0)+
    move.l  d0, (a0)+
    dbra  d1, PaletteBuffers_ClearLoop
    rts

/*
 * Clear $800 bytes at $FFFFE400, the first shared VDP-DMA source buffer.
 */
VdpDmaSourceBufferE400_Clear:
    lea.l  HScrollDefaultBuffer.w, a0
    moveq  #0, d0
    move.w  #0x800/ScreenClear_BatchBytes-1, d1
VdpDmaSourceBufferE400_ClearLoop:
    move.l  d0, (a0)+
    move.l  d0, (a0)+
    move.l  d0, (a0)+
    move.l  d0, (a0)+
    dbra  d1, VdpDmaSourceBufferE400_ClearLoop
    rts

/*
 * Clear $A0 bytes at $FFFFEC00.
 */
WorkBufferEC00_Clear:
    lea.l  VScrollDefaultBuffer.w, a0
    moveq  #0, d0
    move.w  #0xA0/ScreenClear_BatchBytes-1, d1
WorkBufferEC00_ClearLoop:
    move.l  d0, (a0)+
    move.l  d0, (a0)+
    move.l  d0, (a0)+
    move.l  d0, (a0)+
    dbra  d1, WorkBufferEC00_ClearLoop
    rts

/*
 * Clear $700 bytes at $FFFFF000, stopping just short of the $FFFFF700 block the
 * next routine handles.
 */
WorkRamF000_Clear:
    lea.l  (VScrollDefaultBuffer+0x400).w, a0
    moveq  #0, d0
    move.w  #0x700/ScreenClear_BatchBytes-1, d1
WorkRamF000_ClearLoop:
    move.l  d0, (a0)+
    move.l  d0, (a0)+
    move.l  d0, (a0)+
    move.l  d0, (a0)+
    dbra  d1, WorkRamF000_ClearLoop
    rts

/*
 * Clear $D0 bytes at $FFFFF700, the controller and VDP-DMA bookkeeping block.
 */
InputAndVdpBookkeeping_Clear:
    lea.l  VdpControlCommandScratch.w, a0
    moveq  #0, d0
    move.w  #0xD0/ScreenClear_BatchBytes-1, d1
InputAndVdpBookkeeping_ClearLoop:
    move.l  d0, (a0)+
    move.l  d0, (a0)+
    move.l  d0, (a0)+
    move.l  d0, (a0)+
    dbra  d1, InputAndVdpBookkeeping_ClearLoop
    rts

/*
 * VRAM clear family: supervisor entry, caller owns VDP access. Each writes
 * auto-increment=2, a native write command, then zero words (not DMA). Full SR
 * restored; D0.w=$FFFF, D1.w=0 with upper words retained, A0=VDP_Data; other
 * GP preserved. No queue/cache writes. Hardware write address and increment
 * remain changed. Literal windows below are exclusive-ended; wider unused
 * variants have no identified roots.
 *
 * Fill all $10000 bytes of VRAM from $0000.
 */
VdpVram_ClearAll:
    move.w  sr, -(a7)
    move.w  #0x2700, sr
    lea.l  VDP_Data.l, a0
    move.w  #VDP_AutoIncrement_2, VDP_Control.l
    move.l  #VDP_Command_WriteVRAM(0x0000), VDP_Control.l
    move.w  #0x7FFF, d0
    move.w  #0x0, d1
VdpVram_ClearAllLoop:
    move.w  d1, (a0)
    dbra  d0, VdpVram_ClearAllLoop
    move.w  (a7)+, sr
    rts

/*
 * Clear VRAM $0000-$BFFF, leaving the tables above $C000 intact.
 */
VdpVram_ClearBelowTables:
    move.w  sr, -(a7)
    move.w  #0x2700, sr
    lea.l  VDP_Data.l, a0
    move.w  #VDP_AutoIncrement_2, VDP_Control.l
    move.l  #VDP_Command_WriteVRAM(0x0000), VDP_Control.l
    move.w  #0x5FFF, d0
    move.w  #0x0, d1
VdpVram_ClearBelowTablesLoop:
    move.w  d1, (a0)
    dbra  d0, VdpVram_ClearBelowTablesLoop
    move.w  (a7)+, sr
    rts

/*
 * Clear VRAM $0000-$5FFF, the tile area only.
 */
VdpVram_ClearTileArea:
    move.w  sr, -(a7)
    move.w  #0x2700, sr
    lea.l  VDP_Data.l, a0
    move.w  #VDP_AutoIncrement_2, VDP_Control.l
    move.l  #VDP_Command_WriteVRAM(0x0000), VDP_Control.l
    move.w  #0x2FFF, d0
    move.w  #0x0, d1
VdpVram_ClearTileAreaLoop:
    move.w  d1, (a0)
    dbra  d0, VdpVram_ClearTileAreaLoop
    move.w  (a7)+, sr
    rts

/*
 * Clear VRAM $6000..$C000 (exclusive). The command's high word $6000 does
 * not mean address $A000; the low address bits still encode address $6000.
 */
VdpVram_Clear6000ToBFFF:
    move.w  sr, -(a7)
    move.w  #0x2700, sr
    lea.l  VDP_Data.l, a0
    move.w  #VDP_AutoIncrement_2, VDP_Control.l
    move.l  #VDP_Command_WriteVRAM(0x6000), VDP_Control.l
    move.w  #0x2FFF, d0
    move.w  #0x0, d1
VdpVram_Clear6000ToBFFFLoop:
    move.w  d1, (a0)
    dbra  d0, VdpVram_Clear6000ToBFFFLoop
    move.w  (a7)+, sr
    rts

/*
 * Clear the $1000-byte Plane A name table at $C000.  Called from the options menu on
 * open and on return.
 * @output D0.w $FFFF; upper word retained
 * @output D1.w zero; upper word retained
 * @output A0.l VDP data port
 * @effect Zeroes Plane A VRAM via ports; leaves write cursor and increment=2.
 * @note Other GP and full SR preserved; supervisor/exclusive VDP access required.
 *       No queue or register-cache write; balanced stack.
 */
VdpVram_ClearPlaneA:
    move.w  sr, -(a7)
    move.w  #0x2700, sr
    lea.l  VDP_Data.l, a0
    move.w  #VDP_AutoIncrement_2, VDP_Control.l
    move.l  #VDP_Command_WriteVRAM(GameVram_PlaneA), VDP_Control.l
    move.w  #0x7FF, d0
    move.w  #0x0, d1
VdpVram_ClearPlaneALoop:
    move.w  d1, (a0)
    dbra  d0, VdpVram_ClearPlaneALoop
    move.w  (a7)+, sr
    rts

/*
 * Clear the $1000-byte VRAM plane at $D000, which holds the Window-plane HUD.
 */
VdpVram_ClearWindowPlane:
    move.w  sr, -(a7)
    move.w  #0x2700, sr
    lea.l  VDP_Data.l, a0
    move.w  #VDP_AutoIncrement_2, VDP_Control.l
    move.l  #VDP_Command_WriteVRAM(GameVram_Window), VDP_Control.l
    move.w  #0x7FF, d0
    move.w  #0x0, d1
VdpVram_ClearWindowPlaneLoop:
    move.w  d1, (a0)
    dbra  d0, VdpVram_ClearWindowPlaneLoop
    move.w  (a7)+, sr
    rts

/*
 * Clear the $1000-byte Plane B name table at $E000.
 * @output D0.w $FFFF; upper word retained
 * @output D1.w zero; upper word retained
 * @output A0.l VDP data port
 * @effect Zeroes Plane B VRAM via ports; leaves write cursor and increment=2.
 * @note Other GP and full SR preserved; supervisor/exclusive VDP access required.
 *       No queue or register-cache write; balanced stack.
 */
VdpVram_ClearPlaneB:
    move.w  sr, -(a7)
    move.w  #0x2700, sr
    lea.l  VDP_Data.l, a0
    move.w  #VDP_AutoIncrement_2, VDP_Control.l
    move.l  #VDP_Command_WriteVRAM(GameVram_PlaneB), VDP_Control.l
    move.w  #0x7FF, d0
    move.w  #0x0, d1
VdpVram_ClearPlaneBLoop:
    move.w  d1, (a0)
    dbra  d0, VdpVram_ClearPlaneBLoop
    move.w  (a7)+, sr
    rts

/*
 * Clear the $400-byte horizontal-scroll table at VRAM $F000.
 */
VdpVram_ClearHScrollTable:
    move.w  sr, -(a7)
    move.w  #0x2700, sr
    lea.l  VDP_Data.l, a0
    move.w  #VDP_AutoIncrement_2, VDP_Control.l
    move.l  #VDP_Command_WriteVRAM(GameVram_HScrollTable), VDP_Control.l
    move.w  #0x1FF, d0
    move.w  #0x0, d1
VdpVram_ClearHScrollTableLoop:
    move.w  d1, (a0)
    dbra  d0, VdpVram_ClearHScrollTableLoop
    move.w  (a7)+, sr
    rts

/*
 * Clear the $280-byte sprite attribute table at VRAM $F400.
 */
VdpVram_ClearSpriteTable:
    move.w  sr, -(a7)
    move.w  #0x2700, sr
    lea.l  VDP_Data.l, a0
    move.w  #VDP_AutoIncrement_2, VDP_Control.l
    move.l  #VDP_Command_WriteVRAM(GameVram_SpriteTable), VDP_Control.l
    move.w  #0x13F, d0
    move.w  #0x0, d1
VdpVram_ClearSpriteTableLoop:
    move.w  d1, (a0)
    dbra  d0, VdpVram_ClearSpriteTableLoop
    move.w  (a7)+, sr
    rts

/*
 * Clear VSRAM $00..$50: 20 zero longs; inherited auto-increment must be 2.
 * @trash D0 D1 A0
 * @note D0.w=$FFFF (upper retained), D1=0, A0=VDP_Data. Supervisor entry;
 *       masks interrupts at $2700 then forces SR=$2300, not entry SR. Other
 *       GP preserved. No autoincrement/cache/queue write; hardware address changes.
 */
VdpVsram_Clear:
    move.w  #0x2700, sr
    lea.l  VDP_Data.l, a0
    move.l  #VDP_Command_WriteVSRAM_0000, VDP_Control.l
    move.w  #0x13, d0
    moveq  #0, d1
VdpVsram_ClearLoop:
    move.l  d1, (a0)
    dbra  d0, VdpVsram_ClearLoop
    move.w  #0x2300, sr
    rts

/*
 * Clear CRAM $00..$80: 32 zero longs, inherited auto-increment=2 required.
 * Same register/SR/cache/queue contract as VSRAM clear; no identified root.
 */
VdpCram_Clear:
    move.w  #0x2700, sr
    lea.l  VDP_Data.l, a0
    move.l  #VDP_Command_WriteCRAM_0000, VDP_Control.l
    move.w  #0x1F, d0
    moveq  #0, d1
VdpCram_ClearLoop:
    move.l  d1, (a0)
    dbra  d0, VdpCram_ClearLoop
    move.w  #0x2300, sr
    rts

/*
 * Seven calls then fall-through write eight 32-long blocks; no identified root.
 * @input A1 even writable 1024-byte window
 * @input D1.l fill value
 * @output A1 advanced 1024 bytes; other GP preserved; NZ from D1, V/C=0, X kept
 * @note Native call/fall-through shape and NOP retained; no counter or bounds
 *       check. The private Fill32 entry advances A1 by 128 bytes.
 */
LongwordBlock_Fill256:
    bsr.s  LongwordBlock_Fill32
    bsr.s  LongwordBlock_Fill32
    bsr.s  LongwordBlock_Fill32
    bsr.s  LongwordBlock_Fill32
    bsr.s  LongwordBlock_Fill32
    bsr.s  LongwordBlock_Fill32
    bsr.s  LongwordBlock_Fill32
    nop
LongwordBlock_Fill32:
    move.l  d1, (a1)+
    move.l  d1, (a1)+
    move.l  d1, (a1)+
    move.l  d1, (a1)+
    move.l  d1, (a1)+
    move.l  d1, (a1)+
    move.l  d1, (a1)+
    move.l  d1, (a1)+
    move.l  d1, (a1)+
    move.l  d1, (a1)+
    move.l  d1, (a1)+
    move.l  d1, (a1)+
    move.l  d1, (a1)+
    move.l  d1, (a1)+
    move.l  d1, (a1)+
    move.l  d1, (a1)+
    move.l  d1, (a1)+
    move.l  d1, (a1)+
    move.l  d1, (a1)+
    move.l  d1, (a1)+
    move.l  d1, (a1)+
    move.l  d1, (a1)+
    move.l  d1, (a1)+
    move.l  d1, (a1)+
    move.l  d1, (a1)+
    move.l  d1, (a1)+
    move.l  d1, (a1)+
    move.l  d1, (a1)+
    move.l  d1, (a1)+
    move.l  d1, (a1)+
    move.l  d1, (a1)+
    move.l  d1, (a1)+
    rts

/*
 * Unrooted four-long forward copy; no overlap handling.
 * @input A1/A2 even readable/writable 16-byte windows
 * @output Both pointers advanced 16 bytes; other GP preserved; NZ from last
 *         copied long, V/C=0, X kept. No queue/hardware effects.
 */
LongwordBlock_Copy4:
    move.l  (a1)+, (a2)+
    move.l  (a1)+, (a2)+
    move.l  (a1)+, (a2)+
    move.l  (a1)+, (a2)+
    rts
