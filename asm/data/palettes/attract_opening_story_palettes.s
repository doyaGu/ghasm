/* Authoritative GNU as data module. */
/* MODULE OWNERSHIP */
/* @module attract_opening_story_palettes $01E12C $01E18C */
/* @region pointer_table attract_demo_palette_pointer_table $01E12C $01E13C */
/* @region pointer_table opening_story_palette_pointer_table $01E13C $01E14C */
/* @region palette attract_demo_palette_line $01E14C $01E16C */
/* @region palette opening_story_palette_line $01E16C $01E18C */
/* @external Stage5_PaletteLine0 $0BBD4C */
/* @external Shared_PaletteLine2 $0BBEAC */
/* @external Shared_PaletteLine3 $0BBECC */
/* END MODULE OWNERSHIP */

/*
 * Palette resources used by the slot-6 attract sequence and opening story.
 * Each 16-byte table supplies four ROM palette-line pointers to
 * PaletteLoader_LoadFourLines. The second line differs between the states;
 * their first, third, and fourth lines are shared resources elsewhere in ROM.
 * Loading replaces current/target RAM, not CRAM directly. Attract's initial
 * scene and the story title screen select these tables; earlier story scenes
 * instead use the owning stage's palette sets.
 *
 * The two state-specific lines are editable native-0BGR developer resources.
 */

    .section .rom.attract_opening_story_palettes,"a",@progbits

    .extern Stage5_PaletteLine0
    .extern Shared_PaletteLine2
    .extern Shared_PaletteLine3

    .global PalettePointerTable_AttractDemo
    .global PalettePointerTable_OpeningStory

PalettePointerTable_AttractDemo:
    .4byte  Stage5_PaletteLine0
    .4byte  PaletteLine_AttractDemo
    .4byte  Shared_PaletteLine2
    .4byte  Shared_PaletteLine3

PalettePointerTable_OpeningStory:
    .4byte  Stage5_PaletteLine0
    .4byte  PaletteLine_OpeningStory
    .4byte  Shared_PaletteLine2
    .4byte  Shared_PaletteLine3

/*
 * @developer_asset assets/source/palettes/standalone/attract_demo_line.json $01E14C $01E16C
 */
PaletteLine_AttractDemo:
    .incbin "../../../assets/generated/palettes/attract_demo_line.bin"

/*
 * @developer_asset assets/source/palettes/standalone/opening_story_line.json $01E16C $01E18C
 */
PaletteLine_OpeningStory:
    .incbin "../../../assets/generated/palettes/opening_story_line.bin"
