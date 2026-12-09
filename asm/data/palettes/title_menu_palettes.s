/* Authoritative GNU as data module. */
/* MODULE OWNERSHIP */
/* @module title_menu_palettes $01BA26 $01BA46 */
/* @region pointer_table title_menu_palette_pointer_table $01BA26 $01BA36 */
/* @region pointer_table startup_palette_pointer_table $01BA36 $01BA46 */
/* @external Shared_PaletteLine2 $0BBEAC */
/* @external Startup_PaletteLine0 $0BBB2C */
/* @external Startup_PaletteLine1 $0BBB4C */
/* @external Shared_PaletteLine3 $0BBECC */
/* @external TitleMenu_PaletteLine0 $0BBBEC */
/* @external TitleMenu_PaletteLine1 $0BBC0C */
/* @external TitleMenu_PaletteLine3 $0BBC2C */
/* END MODULE OWNERSHIP */

/*
 * Title/menu and shared startup palette pointer tables.
 * Four big-endian pointers select lines 0..3. PaletteLoader_LoadFourLines
 * copies each nonzero source into current and target RAM buffers; later
 * palette/VBlank services own fading and CRAM submission. Color words live
 * in the editable native-0BGR main palette bank, not in this pointer table.
 */

    .section .rom.title_menu_palettes,"a",@progbits

    .global PalettePointerTable_TitleMenu
    .global PalettePointerTable_Startup

    .extern Shared_PaletteLine2
    .extern Startup_PaletteLine0
    .extern Startup_PaletteLine1
    .extern Shared_PaletteLine3
    .extern TitleMenu_PaletteLine0
    .extern TitleMenu_PaletteLine1
    .extern TitleMenu_PaletteLine3

PalettePointerTable_TitleMenu:
    .4byte  TitleMenu_PaletteLine0
    .4byte  TitleMenu_PaletteLine1
    .4byte  Shared_PaletteLine2
    .4byte  TitleMenu_PaletteLine3

PalettePointerTable_Startup:
    .4byte  Startup_PaletteLine0
    .4byte  Startup_PaletteLine1
    .4byte  Shared_PaletteLine2
    .4byte  Shared_PaletteLine3
