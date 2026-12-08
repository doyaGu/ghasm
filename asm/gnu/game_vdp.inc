/*
 * Gunstar Heroes' normal and bootstrap VDP memory layouts.
 *
 * These addresses are game configuration, not standard Mega Drive hardware
 * constants. They match the ASL game_vdp.inc definitions exactly.
 */

    .ifndef GUNSTAR_GNU_GAME_VDP_INC
    .set GUNSTAR_GNU_GAME_VDP_INC,1

    .equ GameVram_PlaneA, 0xC000
    .equ GameVram_Window, 0xD000
    .equ GameVram_PlaneB, 0xE000
    .equ GameVram_HScrollTable, 0xF000
    .equ GameVram_SpriteTable, 0xF400
    /* Shared stage/actor sprite tile bank loaded at VRAM $6000 ($300 * 32). */
    .equ GameVram_CommonActorTileBase, 0x300

    .equ GameVram_NameTableRowBytes, 0x0080
    .equ GameVram_WindowRow0, GameVram_Window
    .equ GameVram_WindowRow1, GameVram_Window+GameVram_NameTableRowBytes
    .equ GameVram_WindowRow2, GameVram_Window+(GameVram_NameTableRowBytes*2)

    /* Software command/map DMA record. Cached-tile records use a different
     * register order; only the final destination LONG has the same offset. */
    .equ VdpMapDmaRecord_SourceHigh, 6
    .equ VdpMapDmaRecord_SourceMiddle, 8
    .equ VdpMapDmaRecord_SourceHighValue, 7
    .equ VdpMapDmaRecord_SourceMiddleValue, 9
    .equ VdpMapDmaRecord_SourceLowValue, 11
    .equ VdpMapDmaRecord_Destination, 12

    .equ BootstrapVram_PlaneA, 0xC000
    .equ BootstrapVram_PlaneB, 0xE000
    .equ BootstrapVram_Window, 0xF000
    .equ BootstrapVram_SpriteTable, 0xD800
    .equ BootstrapVram_HScrollTable, 0xDC00

    .endif
