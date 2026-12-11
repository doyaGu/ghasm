/* MODULE OWNERSHIP */
/* @module region_mismatch_warning_state $00048C $00054C */
/* @region m68k_code game_state_region_mismatch_warning $00048C $000506 */
/* @region structured_data region_warning_tilemap_stream $000506 $00054C */
/* @developer_asset assets/source/menu/region_warning_tile_streams.json $000506 $00054C */
/* @external CommandList_SharedGlyphFontTiles $01B9D0 */
/* @external ImmediateCommandInterpreter_Run $0022DE */
/* @external PaletteLoader_LoadFourLines $001BE4 */
/* @external PalettePointerTable_Startup $01BA36 */
/* @external SceneRuntime_Reset $0029EA */
/* @external SoundCommandQueue_Enqueue $003196 */
/* @external TilemapDmaQueue_AppendAttributedStream $00187C */
/* END MODULE OWNERSHIP */
/*
 * Hardware-region mismatch warning, driven from game-state slot $00.
 *
 * Zero GameStateSubstate initializes the warning; every nonzero word waits.
 * On an overseas NTSC console (version bit 7 set,
 * bit 6 clear), the handler immediately advances to the SEGA-logo state.
 * Domestic or PAL hardware instead receives the three authored warning rows.
 * --region-free (GH_REGION_FREE) always advances; --language (GH_LANGUAGE 1
 * English, 2 Japanese) then forces the overseas bit before the SEGA logo.
 */

    .section .rom.region_mismatch_warning_state,"ax",@progbits

    .global GameState_RegionMismatchWarning

    .extern CommandList_SharedGlyphFontTiles
    .extern PaletteLoader_LoadFourLines
    .extern PalettePointerTable_Startup
    .extern TilemapDmaQueue_AppendAttributedStream
    .extern ImmediateCommandInterpreter_Run
    .extern SceneRuntime_Reset
    .extern SoundCommandQueue_Enqueue

#include "../../gnu/hardware/vdp.inc"
    .include "../../gnu/game_ram.inc"
    .include "../../gnu/sound/sound_control.inc"
    .include "../../gnu/hardware/io.inc"

/* @trash D0-D3 D6-D7 A0-A5
 * @preserve D4-D5 A6
 * @effect Overseas NTSC: publish SEGA state/substate zero, without reset.
 *         Mismatch/substate zero: reset scene/VDP, enqueue sound reset, load
 *         shared font/palette, queue three warning rows and arm fade-in.
 *         Any nonzero mismatch substate waits; no controller exit.
 * @note SP balanced. Setup forces upper SR=$2300 through scene reset;
 *       return NZVC=$0, X from substate increment. Pass-through NZVC=$4;
 *       wait NZ follows the substate word, VC=0, X retained on both fast paths.
 *       Only D0.b changes on pass-through, D0.w on wait; other GP retained.
 */
GameState_RegionMismatchWarning:
    .if GH_REGION_FREE == 0
    .if GH_LANGUAGE
    /* Room for the language override: same test, short branches. ADD.B moves
     * bit 6 (PAL) into N. */
    move.b  ConsoleVersion.w, d0
    bpl.s  RegionWarning_ShowOrWait
    add.b  d0, d0
    bmi.s  RegionWarning_ShowOrWait
    .else
    move.b  ConsoleVersion.w, d0
    bpl.opt  RegionWarning_ShowOrWait
    btst  #IO_Version_PalBit, d0
    bne.opt  RegionWarning_ShowOrWait
    .endif
    .endif
    /* --language: overwrite the overseas bit (7) that every text, label and
     * banner choice reads; the hardware PAL bit (6) is kept. */
    .if GH_LANGUAGE == 1
    ori.b  #IO_Version_OverseasMask, ConsoleVersion.w
    .elseif GH_LANGUAGE == 2
    andi.b  #0xFF-IO_Version_OverseasMask, ConsoleVersion.w
    .endif
    move.w  #GameState_SegaLogo, GameStateTableOffset.w
    clr.w  GameStateSubstate.w
    rts
    fix_pad GameState_RegionMismatchWarning, 28
RegionWarning_ShowOrWait:
    move.w  GameStateSubstate.w, d0
    bne.opt  RegionWarning_Return
    clr.w  PaletteFadeColor.w
    jsr  SceneRuntime_Reset.l
    move.b  #Sound_StopAll, d0
    jsr  SoundCommandQueue_Enqueue.l
    lea  CommandList_SharedGlyphFontTiles.l, a0
    jsr  ImmediateCommandInterpreter_Run.l
    lea  PalettePointerTable_Startup.l, a0
    jsr  PaletteLoader_LoadFourLines.l
    lea  RegionWarning_TilemapStream(pc), a0
    vanilla_nop
    jsr  TilemapDmaQueue_AppendAttributedStream.l
    addq.w  #0x4, GameStateSubstate.w
    bset  #VDP_Mode2_DisplayEnabledBit, VdpRegisterCache_Mode2Value.w
    move.b  #0x80, DisplayUpdatesEnabled.w
    move.w  #0xFF00, PaletteTransitionStep.w
    move.w  #PaletteTransition_FullyFadedLevel, PaletteTransitionLevel.w
RegionWarning_Return:
    rts

RegionWarning_TilemapStream:
/*
 * Attributed tilemap stream: each record supplies a tile-attribute word and VDP
 * destination command; FE continues with another record and FF ends the stream.
 */

    .incbin "../../../assets/generated/menu/region_warning_tile_streams/region_warning_line1.bin"
    .incbin "../../../assets/generated/menu/region_warning_tile_streams/region_warning_line2.bin"
    .incbin "../../../assets/generated/menu/region_warning_tile_streams/region_warning_line3.bin"
