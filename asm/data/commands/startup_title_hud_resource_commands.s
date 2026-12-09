/* Authoritative GNU as data module. */
/* MODULE OWNERSHIP */
/* @module startup_title_hud_resource_commands $01B9D0 $01BA26 */
/* @region structured_data startup_title_hud_resource_commands $01B9D0 $01BA26 */
/* @external PlayerHudLifeLabelTileBitstream $0D5F9E */
/* @external SharedPlayerSpriteTiles_VRAM6B60 $0F2FC2 */
/* @external SceneMapBackgroundChunksStream $084A54 */
/* @external SceneMapBackgroundMetatilesStream $0842C4 */
/* @external SceneMapForegroundChunksStream $0849E0 */
/* @external SceneMapForegroundMetatilesStream $083590 */
/* @external SharedSceneTiles_VRAM0000 $080E86 */
/* @external SharedSceneTiles_VRAM2000 $082208 */
/* @external SharedTextFontTiles_VRAMF680 $0D6650 */
/* @external TitleMenuTiles_VRAM4000 $0829DE */
/* END MODULE OWNERSHIP */

/*
 * Immediate command lists consumed by ImmediateCommandInterpreter_Run.
 *
 * command_format.inc defines each opcode/source/destination record and end
 * word. BitstreamToVram uploads tiles; ByteTokensToRam expands map data into
 * sign-extended 68000 RAM ($FFFFxxxx). This owner edits routing and order;
 * pointed-to PNG/map sources belong to their resource wrappers in asm/data/.
 */

    .section .rom.startup_title_hud_resource_commands,"a",@progbits

    .include "../../gnu/command_format.inc"

    .global CommandList_SharedGlyphFontTiles
    .global CommandList_PlayerHudLifeLabelTiles
    .global CommandList_TitleMenuAssets

    .extern PlayerHudLifeLabelTileBitstream
    .extern SharedPlayerSpriteTiles_VRAM6B60
    .extern SceneMapBackgroundChunksStream
    .extern SceneMapBackgroundMetatilesStream
    .extern SceneMapForegroundChunksStream
    .extern SceneMapForegroundMetatilesStream
    .extern SharedSceneTiles_VRAM0000
    .extern SharedSceneTiles_VRAM2000
    .extern SharedTextFontTiles_VRAMF680
    .extern TitleMenuTiles_VRAM4000


/*
 * Region-warning and title-state loaders both upload this font. Tokens $00-$4B
 * map to 76 tiles at VRAM $F680 (tile index $7B4); the renderer adds
 * attribute base $87B4 to ordinary text tokens. Player Select and Stage Select
 * reuse this VRAM range without reloading it.
 */
CommandList_SharedGlyphFontTiles:
    .2byte  CommandOpcode_BitstreamToVram
    .4byte  SharedTextFontTiles_VRAMF680
    .2byte  0xF680 /* VRAM destination */
    .2byte  CommandList_End

/*
 * Optional LIFE label installed by TitleMenu_LoadAuxTilesIfEnabled when the
 * console-version sign is clear. It overwrites five shared-font tiles at
 * $FC00..$FC9F, which the HUD retains; it is not a separate persistent loader.
 */
CommandList_PlayerHudLifeLabelTiles:
    .2byte  CommandOpcode_BitstreamToVram
    .4byte  PlayerHudLifeLabelTileBitstream
    .2byte  0xFC00 /* 5 tiles (160 bytes) to VRAM */
    .2byte  CommandList_End

/*
 * Main title/menu resource set. Four tile streams populate separate VRAM
 * ranges beginning at $0000, $2000, $4000, and $8000. The source whose
 * shared name ends VRAM6B60 is deliberately installed at $8000 here. The
 * following byte-token streams expand into four work-RAM destinations.
 */
CommandList_TitleMenuAssets:
    .2byte  CommandOpcode_BitstreamToVram
    .4byte  SharedSceneTiles_VRAM0000
    .2byte  0x0000 /* 256 tiles, 8192 bytes in VRAM */

    .2byte  CommandOpcode_BitstreamToVram
    .4byte  SharedSceneTiles_VRAM2000
    .2byte  0x2000 /* 106 tiles, 3392 bytes in VRAM */

    .2byte  CommandOpcode_BitstreamToVram
    .4byte  TitleMenuTiles_VRAM4000
    .2byte  0x4000 /* 148 tiles, 4736 bytes in VRAM */

    .2byte  CommandOpcode_BitstreamToVram
    .4byte  SharedPlayerSpriteTiles_VRAM6B60
    .2byte  0x8000 /* 51 tiles, 1632 bytes in VRAM */

    .2byte  CommandOpcode_ByteTokensToRam
    .4byte  SceneMapForegroundMetatilesStream
    .2byte  0x4000 /* 5344 bytes to RAM $FFFF4000 */

    .2byte  CommandOpcode_ByteTokensToRam
    .4byte  SceneMapBackgroundMetatilesStream
    .2byte  0x3000 /* 3008 bytes to RAM $FFFF3000 */

    .2byte  CommandOpcode_ByteTokensToRam
    .4byte  SceneMapForegroundChunksStream
    .2byte  0x6000 /* 256 bytes to RAM $FFFF6000 */

    .2byte  CommandOpcode_ByteTokensToRam
    .4byte  SceneMapBackgroundChunksStream
    .2byte  0x6800 /* 192 bytes to RAM $FFFF6800 */

    .2byte  CommandList_End
