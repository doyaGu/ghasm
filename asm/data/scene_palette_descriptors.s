/* Authoritative GNU as data module. */
/* MODULE OWNERSHIP */
/* @module scene_palette_descriptors $00966C $00970C */
/* @region structured_data scene_palette_descriptors $00966C $00970C */
/* @external AncientRuins_PaletteLine0 $0BBC4C */
/* @external AncientRuins_PaletteLine1 $0BBC6C */
/* @external UndergroundMine_PaletteLine0 $0BBC8C */
/* @external UndergroundMine_PaletteLine1 $0BBCAC */
/* @external FlyingBattleship_PaletteLine0 $0BBCCC */
/* @external FlyingBattleship_PaletteLine1 $0BBCEC */
/* @external DicePalace_PaletteLine0 $0BBD0C */
/* @external DicePalace_PaletteLine1 $0BBD2C */
/* @external Stage5_PaletteLine0 $0BBD4C */
/* @external Stage5_PaletteLine1 $0BBD6C */
/* @external Spaceflight_PrimaryPaletteLine0 $0BBD8C */
/* @external Spaceflight_PrimaryPaletteLine1 $0BBDAC */
/* @external Spaceflight_AlternatePaletteLine0 $0BBDCC */
/* @external Spaceflight_AlternatePaletteLine1 $0BBDEC */
/* @external Spaceflight_LateSequencePaletteLine0 $0BBE0C */
/* @external Spaceflight_LateSequencePaletteLine1 $0BBE2C */
/* @external FinalStage_PaletteLine0 $0BBE4C */
/* @external FinalStage_DefaultPaletteLine1 $0BBE6C */
/* @external FinalStage_ArenaPaletteLine1 $0BBE8C */
/* @external Shared_PaletteLine2 $0BBEAC */
/* @external Shared_PaletteLine3 $0BBECC */
/* END MODULE OWNERSHIP */

/*
 * Ten four-line palette descriptors used by the stage-entry scene loaders.
 *
 * Each descriptor contains four absolute pointers to 16-colour CRAM lines in
 * main_palette_bank.asm. The physical order matches the selector-specific tables
 * referenced by the seven stage scene modules. Spaceflight has primary,
 * alternate and late-sequence sets. The first five stage descriptors are shared
 * by each stage's default and
 * alternate entry routes; the final-stage pair separates the default load from
 * the later arena route. PaletteLoader_LoadFourLines installs current/target
 * RAM lines; this descriptor performs no CRAM write. The bank's ignored native
 * palette JSON is the color-editing source, and these pointers remain native
 * assembly data in line order 0..3.
 */

    .section .rom.scene_palette_descriptors,"a",@progbits

    .global AncientRuins_PaletteTable
    .global UndergroundMine_PaletteTable
    .global FlyingBattleship_PaletteTable
    .global DicePalace_PaletteTable
    .global Stage5_PaletteTable
    .global Spaceflight_AlternatePaletteTable
    .global Spaceflight_LateSequencePaletteTable
    .global Spaceflight_PrimaryPaletteTable
    .global FinalStage_DefaultPaletteTable
    .global FinalStage_ArenaPaletteTable

    .extern AncientRuins_PaletteLine0
    .extern AncientRuins_PaletteLine1
    .extern UndergroundMine_PaletteLine0
    .extern UndergroundMine_PaletteLine1
    .extern FlyingBattleship_PaletteLine0
    .extern FlyingBattleship_PaletteLine1
    .extern DicePalace_PaletteLine0
    .extern DicePalace_PaletteLine1
    .extern Stage5_PaletteLine0
    .extern Stage5_PaletteLine1
    .extern Spaceflight_PrimaryPaletteLine0
    .extern Spaceflight_PrimaryPaletteLine1
    .extern Spaceflight_AlternatePaletteLine0
    .extern Spaceflight_AlternatePaletteLine1
    .extern Spaceflight_LateSequencePaletteLine0
    .extern Spaceflight_LateSequencePaletteLine1
    .extern FinalStage_PaletteLine0
    .extern FinalStage_DefaultPaletteLine1
    .extern FinalStage_ArenaPaletteLine1
    .extern Shared_PaletteLine2
    .extern Shared_PaletteLine3

AncientRuins_PaletteTable:
    .4byte  AncientRuins_PaletteLine0,AncientRuins_PaletteLine1,Shared_PaletteLine2,Shared_PaletteLine3
UndergroundMine_PaletteTable:
    .4byte  UndergroundMine_PaletteLine0,UndergroundMine_PaletteLine1,Shared_PaletteLine2,Shared_PaletteLine3
FlyingBattleship_PaletteTable:
    .4byte  FlyingBattleship_PaletteLine0,FlyingBattleship_PaletteLine1,Shared_PaletteLine2,Shared_PaletteLine3
DicePalace_PaletteTable:
    .4byte  DicePalace_PaletteLine0,DicePalace_PaletteLine1,Shared_PaletteLine2,Shared_PaletteLine3
Stage5_PaletteTable:
    .4byte  Stage5_PaletteLine0,Stage5_PaletteLine1,Shared_PaletteLine2,Shared_PaletteLine3
Spaceflight_AlternatePaletteTable:
    .4byte  Spaceflight_AlternatePaletteLine0,Spaceflight_AlternatePaletteLine1,Shared_PaletteLine2,Shared_PaletteLine3
Spaceflight_LateSequencePaletteTable:
    .4byte  Spaceflight_LateSequencePaletteLine0,Spaceflight_LateSequencePaletteLine1,Shared_PaletteLine2,Shared_PaletteLine3
Spaceflight_PrimaryPaletteTable:
    .4byte  Spaceflight_PrimaryPaletteLine0,Spaceflight_PrimaryPaletteLine1,Shared_PaletteLine2,Shared_PaletteLine3
FinalStage_DefaultPaletteTable:
    .4byte  FinalStage_PaletteLine0,FinalStage_DefaultPaletteLine1,Shared_PaletteLine2,Shared_PaletteLine3
FinalStage_ArenaPaletteTable:
    .4byte  FinalStage_PaletteLine0,FinalStage_ArenaPaletteLine1,Shared_PaletteLine2,Shared_PaletteLine3
