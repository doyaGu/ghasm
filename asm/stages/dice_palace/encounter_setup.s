/* MODULE OWNERSHIP */
/* @module dice_palace_encounter_setup $041612 $041F1E */
/* @region m68k_code dice_palace_encounter_palette_loader $041612 $04169A */
/* @region structured_data dice_palace_palette_half_pairs $04169A $0416AA */
/* @region palette dice_palace_palette_halves $0416AA $0417AA */
/* @region pointer_table dice_palace_palette_fixup_pointers $0417AA $0417EA */
/* @region structured_data dice_palace_palette_fixup_00_destination $0417EA $0417EC */
/* @region palette dice_palace_palette_fixup_00_colors $0417EC $04182C */
/* @region structured_data dice_palace_palette_fixup_00_end $04182C $04182E */
/* @region structured_data dice_palace_palette_fixup_01_empty $04182E $041832 */
/* @region structured_data dice_palace_palette_fixup_02_destination $041832 $041834 */
/* @region palette dice_palace_palette_fixup_02_colors $041834 $041850 */
/* @region structured_data dice_palace_palette_fixup_02_end $041850 $041852 */
/* @region structured_data dice_palace_palette_fixup_03_destination $041852 $041854 */
/* @region palette dice_palace_palette_fixup_03_colors $041854 $041870 */
/* @region structured_data dice_palace_palette_fixup_03_end $041870 $041872 */
/* @region structured_data dice_palace_palette_fixup_04_destination $041872 $041874 */
/* @region palette dice_palace_palette_fixup_04_colors $041874 $04187E */
/* @region structured_data dice_palace_palette_fixup_04_end $04187E $041880 */
/* @region structured_data dice_palace_palette_fixup_05_destination $041880 $041882 */
/* @region palette dice_palace_palette_fixup_05_colors $041882 $04189E */
/* @region structured_data dice_palace_palette_fixup_05_end $04189E $0418A0 */
/* @region structured_data dice_palace_palette_fixup_06_destination $0418A0 $0418A2 */
/* @region palette dice_palace_palette_fixup_06_colors $0418A2 $0418BE */
/* @region structured_data dice_palace_palette_fixup_06_end $0418BE $0418C0 */
/* @region structured_data dice_palace_palette_fixup_07_destination $0418C0 $0418C2 */
/* @region palette dice_palace_palette_fixup_07_colors $0418C2 $0418DE */
/* @region structured_data dice_palace_palette_fixup_07_end $0418DE $0418E0 */
/* @region structured_data dice_palace_palette_fixup_08_destination $0418E0 $0418E2 */
/* @region palette dice_palace_palette_fixup_08_colors $0418E2 $0418FE */
/* @region structured_data dice_palace_palette_fixup_08_end $0418FE $041900 */
/* @region structured_data dice_palace_palette_fixup_09_destination $041900 $041902 */
/* @region palette dice_palace_palette_fixup_09_colors $041902 $04191E */
/* @region structured_data dice_palace_palette_fixup_09_end $04191E $041920 */
/* @region structured_data dice_palace_palette_fixup_0a_destination $041920 $041922 */
/* @region palette dice_palace_palette_fixup_0a_colors $041922 $04193E */
/* @region structured_data dice_palace_palette_fixup_0a_end $04193E $041940 */
/* @region structured_data dice_palace_palette_fixup_0b_destination $041940 $041942 */
/* @region palette dice_palace_palette_fixup_0b_colors $041942 $041948 */
/* @region structured_data dice_palace_palette_fixup_0b_end $041948 $04194A */
/* @region m68k_code dice_palace_encounter_banner_start $04194A $041984 */
/* @region structured_data dice_palace_encounter_banner_lists $041984 $041A04 */
/* @region m68k_code dice_palace_encounter_controller_install $041A04 $041A14 */
/* @region structured_data dice_palace_encounter_controller_types $041A14 $041A34 */
/* @region m68k_code dice_palace_encounter_music_request $041A34 $041A58 */
/* @region structured_data dice_palace_encounter_music_ids $041A58 $041A68 */
/* @region m68k_code dice_palace_transition_scroll_builders $041A68 $041B86 */
/* @region palette dice_palace_backdrop_colors $041B86 $041B96 */
/* @region m68k_code dice_palace_board_marker_spawn $041B96 $041C72 */
/* @region palette dice_palace_turn_palette_patches $041C72 $041C8A */
/* @region m68k_code dice_palace_board_selection_helpers $041C8A $041EFC */
/* @region structured_data dice_palace_nameplate_glyph_columns $041EFC $041F04 */
/* @region m68k_code dice_palace_clear_active_slot $041F04 $041F1E */
/* @external BannerMessageLists $0398F0 */
/* @external BannerMessageList_DicePalaceReturned $0399D0 */
/* @external BannerMessageList_DicePalacePit $0399D4 */
/* @external BannerMessageList_Valvalion $0399E0 */
/* @external BannerMessageList_VortexBase $0399EC */
/* @external BannerMessageList_CurryRice $0399F8 */
/* @external BannerMessageList_CurryAndRice $039A00 */
/* @external BannerMessageList_SuperGondola $039A08 */
/* @external BannerMessageList_CollectItems $039A14 */
/* @external BannerMessageList_RushAndGo $039A18 */
/* @external BannerMessageList_Destroy $039A1C */
/* @external BannerMessageList_Timeron $039A20 */
/* @external BannerMessageList_MelonPan $039A2C */
/* @external BannerMessageList_MelonBread $039A34 */
/* @external BannerMessageList_AbarenbouGel $039A3C */
/* @external BannerMessageList_MinionSoldier $039A44 */
/* @external BannerMessageList_Phantom $039A4C */
/* @external BannerText_Congratulations $03A446 */
/* @external PlayerIcon_DefaultAnimation $0E21B4 */
/* @external SineTable $02977C */
/* @external DicePalaceBoard_ClearEncounterRecords $041044 */
/* @external SoundCommandQueue_Enqueue $003196 */
/* END MODULE OWNERSHIP */
/*
 * Dice Palace encounter palette/banner tables, board markers and scroll services.
 * One even encounter offset ($00..$1E) selects native fixups, half-palettes,
 * banner variants, controller selectors and music. Index zero restores the board;
 * the final-room index has a direct banner and skips its music request.
 * Markers and turn records are rebuilt partially. Common completion retires
 * encounter pools, restores the board selector and falls through to slot commit.
 * Slot/phase indices are unchecked; caller domains and retained fields matter.
 */

    .section .rom.dice_palace_encounter_setup,"ax",@progbits

    .global DicePalaceEncounter_LoadPalette
    .global DicePalacePaletteFixup07_Colors
    .global DicePalaceEncounter_StartBanner
    .global DicePalaceEncounter_InstallController
    .global DicePalaceEncounter_RequestMusic
    .global DicePalaceTransition_BuildHScroll
    .global DicePalaceTransition_ClearWideScroll
    .global DicePalaceTransition_ClearNarrowScroll
    .global DicePalaceBoard_AdvanceScroll
    .global DicePalaceBoard_UpdateBackdropColor
    .global DicePalaceBoard_SpawnPlayerMarkers
    .global DicePalaceTurn_InitializeController
    .global DicePalaceTurn_ApplyPalettePatch
    .global DicePalaceTurnPalettePatch_Player1
    .global DicePalaceTurnPalettePatch_Player2
    .global DicePalaceTurnPalettePatch_BothPlayers
    .global DicePalaceBoard_AdvanceActiveMarker
    .global DicePalaceBoard_MoveInactiveMarkerTowardSlot
    .global DicePalaceBoard_SeparateOverlappingMarkers
    .global DicePalaceBoard_MoveActiveMarkerToTarget
    .global DicePalaceTurn_SelectNextPlayerPrompt
    .global DicePalaceEncounter_ReturnToBoard
    .global DicePalaceBoard_CommitActivePlayerSlot
    .global DicePalaceBoard_StampPlayerNameplates
    .global DicePalaceBoard_ClearActivePlayerSlot

    .extern BannerMessageLists
    .extern BannerMessageList_DicePalaceReturned
    .extern BannerMessageList_DicePalacePit
    .extern BannerMessageList_Valvalion
    .extern BannerMessageList_VortexBase
    .extern BannerMessageList_CurryRice
    .extern BannerMessageList_CurryAndRice
    .extern BannerMessageList_SuperGondola
    .extern BannerMessageList_CollectItems
    .extern BannerMessageList_RushAndGo
    .extern BannerMessageList_Destroy
    .extern BannerMessageList_Timeron
    .extern BannerMessageList_MelonPan
    .extern BannerMessageList_MelonBread
    .extern BannerMessageList_AbarenbouGel
    .extern BannerMessageList_MinionSoldier
    .extern BannerMessageList_Phantom
    .extern BannerText_Congratulations
    .extern PlayerIcon_DefaultAnimation
    .extern SineTable
    .extern DicePalaceBoard_ClearEncounterRecords
    .extern SoundCommandQueue_Enqueue

    .include "../../gnu/hardware/vdp.inc"
    .include "../../gnu/game_ram.inc"
    .include "../../gnu/objects/record_fields.inc"
    .include "../../gnu/objects/render_fields.inc"
    .include "../../gnu/objects/selectors.inc"
    .include "../../gnu/stages/dice_palace.inc"
    .include "../../gnu/banner_modes.inc"
    .include "../../gnu/trig_wave.inc"
    .include "../../gnu/hardware/io.inc"

    .equ DiceEncounter_BlackBeat, 0xA
    .equ DiceHScroll_Reset, 0x0
    .equ DiceCommitted_None, 0x0

/*
 * Compose the selected encounter palette into current and target CRAM buffers.
 * @input A5.l board/encounter controller with even encounter offset $00..$1E
 * @trash D0 D1 D7 A0 A1 A2 A3
 * @effect fixup writes current/target words; nonzero encounters replace line 1
 * Fixup WORD destination is sign-extended, target is current+$80; first negative
 * color terminates without a write. Pair masks $E/$E0 ignore each nibble's bit 0.
 * Index zero skips half-pairs. A5/A6 preserved, SP balanced, CCR internal;
 * no queue/CRAM/VDP write. Color payloads are editable; headers/end are native.
 * @evidence Confirmed
 */
DicePalaceEncounter_LoadPalette:
    bsr.opt  DicePalace_ApplyPaletteFixup
    moveq  #0, d0
    moveq  #0, d1
    movea.l  #DicePalacePaletteHalfPairs, a0
    move.w  dicePalaceEncounterIndex(a5), d0
    beq.opt  DicePalaceEncounter_LoadPaletteReturn
    asr.w  #0x1, d0
    adda.l  d0, a0
    move.b  (a0), d0
    move.b  d0, d1
    andi.w  #0xe, d0
    andi.w  #0xe0, d1
    asl.w  #0x3, d0
    asr.w  #0x1, d1
    addi.l  #DicePalacePaletteHighHalf0, d0
    addi.l  #DicePalacePaletteLowHalf0, d1
    movea.l  d0, a0
    movea.l  d1, a1
    movea.l  #CurrentPaletteBuffer+0x20, a2
    movea.l  #TargetPaletteBuffer+0x20, a3
    move.w  #0x7, d7
DicePalace_CopyPaletteLowHalfLoop:
    move.w  (a1), (a2)+
    move.w  (a1)+, (a3)+
    dbra  d7, DicePalace_CopyPaletteLowHalfLoop
    move.w  #0x7, d7
DicePalace_CopyPaletteHighHalfLoop:
    move.w  (a0), (a2)+
    move.w  (a0)+, (a3)+
    dbra  d7, DicePalace_CopyPaletteHighHalfLoop
    rts
DicePalace_ApplyPaletteFixup:
    movea.l  #DicePalacePaletteFixupPointers, a0
    move.w  dicePalaceEncounterIndex(a5), d0
    asl.w  #0x1, d0
    movea.l  (a0, d0.w), a0
    movea.w  (a0)+, a1
    movea.w  a1, a2
    adda.w  #0x80, a2
DicePalace_ApplyPaletteFixupLoop:
    move.w  (a0)+, d0
    bmi.opt  DicePalaceEncounter_LoadPaletteReturn
    move.w  d0, (a1)+
    move.w  d0, (a2)+
    bra.opt  DicePalace_ApplyPaletteFixupLoop
DicePalaceEncounter_LoadPaletteReturn:
    rts

/*
 * One byte per encounter, two nibbles naming two half-palettes: the high nibble
 * picks a DicePalacePaletteLowHalf* (colours 0-7) and the low nibble a
 * DicePalacePaletteHighHalf* (colours 8-15).  The pair is concatenated into palette
 * line 1 of both the current and the target buffer.
 */
DicePalacePaletteHalfPairs:
    .byte  0x00,0x22,0x22,0x6A,0x00,0xEE,0x44,0x46,0x20,0x8A,0xCC,0x66,0x66,0x28,0x68,0x8A

/*
 * @developer_asset assets/source/palettes/standalone/stage_palette_halves.json $0416AA $0417AA
 */

DicePalacePaletteLowHalf0:
    .incbin "../../../assets/generated/palettes/stage_palette_halves.bin",0x0,0x10
DicePalacePaletteLowHalf1:
    .incbin "../../../assets/generated/palettes/stage_palette_halves.bin",0x10,0x10
DicePalacePaletteLowHalf2:
    .incbin "../../../assets/generated/palettes/stage_palette_halves.bin",0x20,0x10
DicePalacePaletteLowHalf3:
    .incbin "../../../assets/generated/palettes/stage_palette_halves.bin",0x30,0x10
DicePalacePaletteLowHalf4:
    .incbin "../../../assets/generated/palettes/stage_palette_halves.bin",0x40,0x10
DicePalacePaletteLowHalf5:
    .incbin "../../../assets/generated/palettes/stage_palette_halves.bin",0x50,0x10
DicePalacePaletteLowHalf6:
    .incbin "../../../assets/generated/palettes/stage_palette_halves.bin",0x60,0x10
DicePalacePaletteLowHalf7:
    .incbin "../../../assets/generated/palettes/stage_palette_halves.bin",0x70,0x10
DicePalacePaletteHighHalf0:
    .incbin "../../../assets/generated/palettes/stage_palette_halves.bin",0x80,0x10
DicePalacePaletteHighHalf1:
    .incbin "../../../assets/generated/palettes/stage_palette_halves.bin",0x90,0x10
DicePalacePaletteHighHalf2:
    .incbin "../../../assets/generated/palettes/stage_palette_halves.bin",0xA0,0x10
DicePalacePaletteHighHalf3:
    .incbin "../../../assets/generated/palettes/stage_palette_halves.bin",0xB0,0x10
DicePalacePaletteHighHalf4:
    .incbin "../../../assets/generated/palettes/stage_palette_halves.bin",0xC0,0x10
DicePalacePaletteHighHalf5:
    .incbin "../../../assets/generated/palettes/stage_palette_halves.bin",0xD0,0x10
DicePalacePaletteHighHalf6:
    .incbin "../../../assets/generated/palettes/stage_palette_halves.bin",0xE0,0x10
DicePalacePaletteHighHalf7:
    .incbin "../../../assets/generated/palettes/stage_palette_halves.bin",0xF0,0x10

DicePalacePaletteFixupPointers:
    .4byte  DicePalacePaletteFixup00 /* encounter $00 */
    .4byte  DicePalacePaletteFixup01 /* encounter $02 */
    .4byte  DicePalacePaletteFixup02 /* encounter $04 */
    .4byte  DicePalacePaletteFixup03 /* encounter $06 */
    .4byte  DicePalacePaletteFixup04 /* encounter $08 */
    .4byte  DicePalacePaletteFixup09 /* encounter $0A */
    .4byte  DicePalacePaletteFixup00 /* encounter $0C */
    .4byte  DicePalacePaletteFixup00 /* encounter $0E */
    .4byte  DicePalacePaletteFixup05 /* encounter $10 */
    .4byte  DicePalacePaletteFixup05 /* encounter $12 */
    .4byte  DicePalacePaletteFixup06 /* encounter $14 */
    .4byte  DicePalacePaletteFixup07 /* encounter $16 */
    .4byte  DicePalacePaletteFixup08 /* encounter $18 */
    .4byte  DicePalacePaletteFixup07 /* encounter $1A */
    .4byte  DicePalacePaletteFixup0A /* encounter $1C */
    .4byte  DicePalacePaletteFixup0B /* encounter $1E */

DicePalacePaletteFixup00:
    .2byte  0xE300 /* -> CurrentPaletteBuffer, line 0 colour 0 */
    /* @developer_asset assets/source/palettes/standalone/dice_palace_palette_fixup_00.json $0417EC $04182C */
    .incbin "../../../assets/generated/palettes/dice_palace_palette_fixup_00.bin",0,64
    .2byte  0x8000 /* end of fixup */
DicePalacePaletteFixup01:
    .2byte  0xE330 /* -> $FFFFE330, line 1 colour 8 */
    .2byte  0x8000 /* end of fixup */
DicePalacePaletteFixup02:
    .2byte  0xE302 /* -> $FFFFE302, line 0 colour 1 */
    /* @developer_asset assets/source/palettes/standalone/dice_palace_palette_fixup_02.json $041834 $041850 */
    .incbin "../../../assets/generated/palettes/dice_palace_palette_fixup_02.bin",0,28
    .2byte  0x8000 /* end of fixup */
DicePalacePaletteFixup03:
    .2byte  0xE302 /* -> $FFFFE302, line 0 colour 1 */
    /* @developer_asset assets/source/palettes/standalone/dice_palace_palette_fixup_03.json $041854 $041870 */
    .incbin "../../../assets/generated/palettes/dice_palace_palette_fixup_03.bin",0,28
    .2byte  0x8000 /* end of fixup */
DicePalacePaletteFixup04:
    .2byte  0xE316 /* -> $FFFFE316, line 0 colour 11 */
    /* @developer_asset assets/source/palettes/standalone/dice_palace_palette_fixup_04.json $041874 $04187E */
    .incbin "../../../assets/generated/palettes/dice_palace_palette_fixup_04.bin",0,10
    .2byte  0x8000 /* end of fixup */
DicePalacePaletteFixup05:
    .2byte  0xE302 /* -> $FFFFE302, line 0 colour 1 */
    /* @developer_asset assets/source/palettes/standalone/dice_palace_palette_fixup_05.json $041882 $04189E */
    .incbin "../../../assets/generated/palettes/dice_palace_palette_fixup_05.bin",0,28
    .2byte  0x8000 /* end of fixup */
DicePalacePaletteFixup06:
    .2byte  0xE302 /* -> $FFFFE302, line 0 colour 1 */
    /* @developer_asset assets/source/palettes/standalone/dice_palace_palette_fixup_06.json $0418A2 $0418BE */
    .incbin "../../../assets/generated/palettes/dice_palace_palette_fixup_06.bin",0,28
    .2byte  0x8000 /* end of fixup */
DicePalacePaletteFixup07:
    .2byte  0xE302 /* -> $FFFFE302, line 0 colour 1 */
DicePalacePaletteFixup07_Colors:
    /* @developer_asset assets/source/palettes/standalone/dice_palace_palette_fixup_07.json $0418C2 $0418DE */
    .incbin "../../../assets/generated/palettes/dice_palace_palette_fixup_07.bin",0,28
    .2byte  0x8000 /* end of fixup */
DicePalacePaletteFixup08:
    .2byte  0xE302 /* -> $FFFFE302, line 0 colour 1 */
    /* @developer_asset assets/source/palettes/standalone/dice_palace_palette_fixup_08.json $0418E2 $0418FE */
    .incbin "../../../assets/generated/palettes/dice_palace_palette_fixup_08.bin",0,28
    .2byte  0x8000 /* end of fixup */
DicePalacePaletteFixup09:
    .2byte  0xE302 /* -> $FFFFE302, line 0 colour 1 */
    /* @developer_asset assets/source/palettes/standalone/dice_palace_palette_fixup_09.json $041902 $04191E */
    .incbin "../../../assets/generated/palettes/dice_palace_palette_fixup_09.bin",0,28
    .2byte  0x8000 /* end of fixup */
DicePalacePaletteFixup0A:
    .2byte  0xE302 /* -> $FFFFE302, line 0 colour 1 */
    /* @developer_asset assets/source/palettes/standalone/dice_palace_palette_fixup_0a.json $041922 $04193E */
    .incbin "../../../assets/generated/palettes/dice_palace_palette_fixup_0a.bin",0,28
    .2byte  0x8000 /* end of fixup */
DicePalacePaletteFixup0B:
    .2byte  0xE372 /* -> $FFFFE372, line 3 colour 9 */
    /* @developer_asset assets/source/palettes/standalone/dice_palace_palette_fixup_0b.json $041942 $041948 */
    .incbin "../../../assets/generated/palettes/dice_palace_palette_fixup_0b.bin",0,6
    .2byte  0x8000 /* end of fixup */

/*
 * Select the first banner record for the current encounter and console variant.
 * @input A5.l board/encounter controller
 * @trash D0 A0
 * @effect writes BannerMode and BannerMessageListCursor
 * Even encounter $00..$1E unchecked. Only $0A selects direct mode $4C;
 * ConsoleVersion bit 7 chooses alternate captions. Other banner fields survive.
 * SP balanced; NZ from cursor MOVE.L, V=C=0, X from index shift; no port write.
 * @evidence Confirmed
 */
DicePalaceEncounter_StartBanner:
    move.w  #BannerMode_BeginMessage, BannerMode.w
    cmpi.w  #DiceEncounter_BlackBeat, dicePalaceEncounterIndex(a5)
    bne.opt  DicePalace_SelectBannerListTable
    move.w  #BannerMode_DicePalaceBegin, BannerMode.w
DicePalace_SelectBannerListTable:
    movea.l  #DicePalaceBannerLists, a0
    btst  #IO_Version_OverseasBit, ConsoleVersion.w
    beq.opt  DicePalace_LoadBannerListCursor
    movea.l  #DicePalaceBannerListsAlternate, a0
DicePalace_LoadBannerListCursor:
    move.w  dicePalaceEncounterIndex(a5), d0
    asl.w  #0x1, d0
    move.l  (a0, d0.w), BannerMessageListCursor.w
    rts

/*
 * Sixteen entries per table, indexed by the encounter offset doubled and written to
 * the paced renderer's list cursor at BannerMessageListCursor.  Fifteen point partway into
 * BannerMessageLists, so an encounter names where its run of message lines starts
 * rather than owning a list of its own. Encounter $0A instead points straight at
 * a record, BannerText_Congratulations, which is the same encounter for which
 * DicePalaceEncounter_StartBanner writes $4C to the renderer state.
 *
 * Bit 7 of ConsoleVersion selects the second table.  Only two entries differ - the
 * encounter $06 and encounter $18 lines - so the tables are two variants of the same
 * captions rather than two languages.
 */
DicePalaceBannerLists:
    .4byte  BannerMessageList_DicePalaceReturned /* encounter $00 */
    .4byte  BannerMessageList_Valvalion /* encounter $02 */
    .4byte  BannerMessageList_DicePalacePit /* encounter $04 */
    .4byte  BannerMessageList_CurryRice /* encounter $06 */
    .4byte  BannerMessageList_VortexBase /* encounter $08 */
    .4byte  BannerText_Congratulations /* encounter $0A */
    .4byte  BannerMessageList_CollectItems /* encounter $0C */
    .4byte  BannerMessageList_RushAndGo /* encounter $0E */
    .4byte  BannerMessageList_SuperGondola /* encounter $10 */
    .4byte  BannerMessageList_Destroy /* encounter $12 */
    .4byte  BannerMessageList_RushAndGo /* encounter $14 */
    .4byte  BannerMessageList_Timeron /* encounter $16 */
    .4byte  BannerMessageList_MelonPan /* encounter $18 */
    .4byte  BannerMessageList_MinionSoldier /* encounter $1A */
    .4byte  BannerMessageList_AbarenbouGel /* encounter $1C */
    .4byte  BannerMessageList_Phantom /* encounter $1E */
DicePalaceBannerListsAlternate:
    .4byte  BannerMessageList_DicePalaceReturned /* encounter $00 */
    .4byte  BannerMessageList_Valvalion /* encounter $02 */
    .4byte  BannerMessageList_DicePalacePit /* encounter $04 */
    .4byte  BannerMessageList_CurryAndRice /* encounter $06 */
    .4byte  BannerMessageList_VortexBase /* encounter $08 */
    .4byte  BannerText_Congratulations /* encounter $0A */
    .4byte  BannerMessageList_CollectItems /* encounter $0C */
    .4byte  BannerMessageList_RushAndGo /* encounter $0E */
    .4byte  BannerMessageList_SuperGondola /* encounter $10 */
    .4byte  BannerMessageList_Destroy /* encounter $12 */
    .4byte  BannerMessageList_RushAndGo /* encounter $14 */
    .4byte  BannerMessageList_Timeron /* encounter $16 */
    .4byte  BannerMessageList_MelonBread /* encounter $18 */
    .4byte  BannerMessageList_MinionSoldier /* encounter $1A */
    .4byte  BannerMessageList_AbarenbouGel /* encounter $1C */
    .4byte  BannerMessageList_Phantom /* encounter $1E */

/*
 * Convert the board controller record into the selected encounter controller.
 * @input A5.l board controller record
 * @trash D0 A0
 * @effect replaces recType(a5)
 * Even encounter offset $00..$1E unchecked; every other record field survives.
 * Board phase $44 installs this at C980, then clears the encounter phase to
 * zero and places the selected player. $0A is the terminal stage-clear root;
 * other encounters return through the common board conversion at this record.
 * SP balanced; NZ from selected WORD, V=C=0, X from caller; no queue/port write.
 * @evidence Confirmed
 */
DicePalaceEncounter_InstallController:
    move.w  dicePalaceEncounterIndex(a5), d0
    movea.l  #DicePalaceEncounterControllerSelectorTable, a0
    move.w  (a0, d0.w), (a5)
    rts

/*
 * The object type written to (a5) - the selected encounter controller object. These
 * are the routine-table types whose code occupies $041F1E..$04E528.
 */
DicePalaceEncounterControllerSelectorTable:
    .2byte  ObjectSelector_DicePalaceBoardController /* encounter $00 */
    .2byte  ObjectSelector_Valvalion /* encounter $02 */
    .2byte  ObjectSelector_DicePalacePitEncounter /* encounter $04 */
    .2byte  ObjectSelector_CurryRice /* encounter $06 */
    .2byte  ObjectSelector_VortexBase /* encounter $08 */
    .2byte  ObjectSelector_BlackBeatStepper /* encounter $0A: board final */
    .2byte  ObjectSelector_DicePalaceCollectItems /* encounter $0C */
    .2byte  ObjectSelector_DicePalaceRushAndGoCombatClimb /* encounter $0E */
    .2byte  ObjectSelector_SuperGondola /* encounter $10 */
    .2byte  ObjectSelector_DicePalaceTimedRobotDemolition /* encounter $12 */
    .2byte  ObjectSelector_DicePalaceColorBarrierMaze /* encounter $14 */
    .2byte  ObjectSelector_Timeron /* encounter $16 */
    .2byte  ObjectSelector_MelonBread /* encounter $18 */
    .2byte  ObjectSelector_MinionSoldier /* encounter $1A */
    .2byte  ObjectSelector_AbarenbouGel /* encounter $1C */
    .2byte  ObjectSelector_Phantom /* encounter $1E */

/*
 * Queue the selected encounter's music command, except for encounter $0A.
 * @input A5.l board/encounter controller
 * @trash D0 A0
 * @effect may enqueue one sound command
 * Even encounter $00..$1E unchecked. $0A skips enqueue, not the table read.
 * A5/A6 preserved, SP balanced; CCR internal, no direct audio-port write.
 * @evidence Confirmed
 */
DicePalaceEncounter_RequestMusic:
    moveq  #0, d0
    move.w  dicePalaceEncounterIndex(a5), d0
    asr.w  #0x1, d0
    addi.l  #DicePalaceEncounterMusicIds, d0
    movea.l  d0, a0
    move.b  (a0), d0
    cmpi.w  #DiceEncounter_BlackBeat, dicePalaceEncounterIndex(a5)
    beq.opt  DicePalaceEncounter_RequestMusicReturn
    jmp  SoundCommandQueue_Enqueue.l
DicePalaceEncounter_RequestMusicReturn:
    rts

/*
 * The music request passed to the audio queue at $003196.  Bit 7 is set on
 * every entry, which is what marks a value as a track request there.
 */
DicePalaceEncounterMusicIds:
    .byte  0x8A,0x81,0x81,0x9A,0x98,0x85,0x85,0x9A,0x98,0x9A,0x98,0x81,0x98,0x9A,0x85,0x81

/*
 * Build 200 scanline pairs for the transition wave; both planes get the same
 * value within each row. The sign alternates between ROWS, not between planes.
 * @trash D0 D1 D2 D7 A0 A1
 * @effect replaces DicePalaceHScrollBuffer
 * First index is phase&$1FE; later indices add 8 and mask $1F8. Signed product
 * high word is stored; alternating negation wraps as WORD. No port/queue write.
 * SP balanced, CCR internal; all 800 bytes replaced, surrounding RAM survives.
 * @evidence Confirmed
 */
DicePalaceTransition_BuildHScroll:
    move.w  DicePalaceHScrollPhase.w, d0
    move.w  DicePalaceHScrollAmplitude.w, d1
    movea.l  #SineTable, a0
    movea.l  #DicePalaceHScrollBuffer, a1
    andi.w  #TrigWave_OffsetMask, d0
    move.w  #0xc7, d7
DicePalaceTransition_BuildHScrollLoop:
    move.w  (a0, d0.w), d2
    addq.w  #0x8, d0
    andi.w  #0x1f8, d0
    muls.w  d1, d2
    swap  d2
    btst  #0x0, d7
    beq.opt  DicePalace_StoreHScrollSinePair
    eori.w  #0xffff, d2
    addq.w  #0x1, d2
DicePalace_StoreHScrollSinePair:
    move.w  d2, (a1)+
    move.w  d2, (a1)+
    dbra  d7, DicePalaceTransition_BuildHScrollLoop
    rts
DicePalaceTransition_BuildHScrollSparse:
    move.w  DicePalaceHScrollPhase.w, d0
    move.w  DicePalaceHScrollAmplitude.w, d1
    movea.l  #SineTable, a0
    movea.l  #DicePalaceHScrollBuffer+2, a1
    andi.w  #TrigWave_OffsetMask, d0
    move.w  #0xa7, d7
DicePalace_BuildSparseHScrollSineLoop:
    move.w  (a0, d0.w), d2
    addi.w  #0xc, d0
    andi.w  #0x1fe, d0
    muls.w  d1, d2
    swap  d2
    move.w  d2, (a1)
    adda.w  #0x4, a1
    dbra  d7, DicePalace_BuildSparseHScrollSineLoop
    rts
DicePalace_BuildVScrollSine:
    move.w  DicePalaceVScrollPhase.w, d0
    move.w  DicePalaceVScrollAmplitude.w, d1
    movea.l  #SineTable, a0
    movea.l  #DicePalaceVScrollBuffer, a1
    andi.w  #TrigWave_OffsetMask, d0
    move.w  #0x13, d7
DicePalace_BuildVScrollSineLoop:
    move.w  (a0, d0.w), d2
    addi.w  #0x64, d0
    andi.w  #0x1fe, d0
    muls.w  d1, d2
    swap  d2
    move.w  d2, (a1)
    adda.l  #0x4, a1
    dbra  d7, DicePalace_BuildVScrollSineLoop
    rts
/*
 * Clear transition scroll and select per-line H/per-two-cell V scrolling.
 * @trash D7 A1
 * @effect clears 800 H-scroll bytes and H phase/amplitude; updates RAM R11 cache
 * V phase/amplitude and V-scroll payload survive. No VDP/queue write;
 * SP balanced, NZVC=$4 from final zero WORD move, X unchanged.
 * @evidence Confirmed
 */
DicePalaceTransition_ClearWideScroll:
    move.b  #VDP_HScroll_PerLine+VDP_VScroll_PerTwoTiles, VdpRegisterCache_ScrollModeValue.w
    bra.opt  DicePalace_ClearHScrollSineTable
/*
 * Clear transition scroll and select per-line H/whole-plane V scrolling.
 * @trash D7 A1
 * @effect clears 800 H-scroll bytes and H phase/amplitude; updates RAM R11 cache
 * V phase/amplitude and V-scroll payload survive. No VDP/queue write;
 * SP balanced, NZVC=$4 from final zero WORD move, X unchanged.
 * @evidence Confirmed
 */
DicePalaceTransition_ClearNarrowScroll:
    move.b  #VDP_HScroll_PerLine+VDP_VScroll_WholePlane, VdpRegisterCache_ScrollModeValue.w
DicePalace_ClearHScrollSineTable:
    movea.l  #DicePalaceHScrollBuffer, a1
    move.w  #0xc7, d7
DicePalace_ClearHScrollSineTableLoop:
    move.l  #0x0, (a1)+
    dbra  d7, DicePalace_ClearHScrollSineTableLoop
    move.w  #DiceHScroll_Reset, DicePalaceHScrollPhase.w
    move.w  #0x0, DicePalaceHScrollAmplitude.w
    rts
/*
 * Advance the animated board background's sparse H-scroll and V-scroll waves.
 * @trash D0 D1 D2 D7 A0 A1
 * @effect updates both Dice Palace scroll buffers and their phases
 * H/V phase add 8, amplitudes become 8. H writes only Plane-B words in 168
 * rows; V writes only Plane-B words in 20 pairs. Other words are retained.
 * No queue/port write; SP balanced, CCR internal.
 * @evidence Confirmed
 */
DicePalaceBoard_AdvanceScroll:
    addi.w  #0x8, DicePalaceHScrollPhase.w
    move.w  #0x8, DicePalaceHScrollAmplitude.w
    bsr.w  DicePalaceTransition_BuildHScrollSparse
    addi.w  #0x8, DicePalaceVScrollPhase.w
    move.w  #0x8, DicePalaceVScrollAmplitude.w
    bra.w  DicePalace_BuildVScrollSine
/*
 * Select one of eight colours; each lasts eight frames, a 64-frame cycle.
 * @trash D0 A0
 * @effect writes current-palette line 1 colour 9 only; no target/CRAM write
 * SP balanced; NZ from the selected WORD, V/C clear, X unchanged.
 * @evidence Confirmed
 */
DicePalaceBoard_UpdateBackdropColor:
    movea.l  #DicePalaceBackdropColors, a0
    move.w  SceneFrameCounter.w, d0
    asr.w  #0x2, d0
    andi.w  #0xe, d0
    move.w  (a0, d0.w), DicePalaceBackdropColor.w
    rts

/*
 * Eight editable 0BGR words. Byte offset (SceneFrameCounter >> 2) & $E
 * selects the current-palette word at $FFFFE332, not a direct CRAM write.
 */
DicePalaceBackdropColors:
    /* @developer_asset assets/source/palettes/standalone/dice_palace_board_backdrop_cycle.json $041B86 $041B96 */
    .incbin "../../../assets/generated/palettes/dice_palace_board_backdrop_cycle.bin",0,16

/*
 * Rebuild both fixed board-marker records, then fall through to the turn helper.
 * @trash D0 D1 A0 A1
 * @effect creates player markers at DE80/DEE0 and the turn controller at DF40
 * Both markers are rebuilt regardless of active mask. Stored slots must be
 * valid even board offsets; unwritten record fields survive. SP balanced,
 * CCR internal; no queue/port write.
 * @evidence Confirmed
 */
DicePalaceBoard_SpawnPlayerMarkers:
    movea.w  #DicePalacePlayer1MarkerRecord, a0
    move.w  #ObjectSelector_DicePalacePlayerMarker, recType(a0)
    move.w  #0x35b, recTileAttributes(a0)
    move.w  #RecControl_PackedMapping|RecControl_TimedMapping|RecControl_ApplyMotionX|RecControl_ApplyMotionY, recRenderState(a0)
    move.l  #PlayerIcon_DefaultAnimation, recMappingFrame(a0)
    move.w  #0x0, recWordMappingTimer(a0)
    move.w  DicePalacePlayer1BoardSlot.w, dicePalaceMarkerBoardSlot(a0)
    move.w  #0x0, recScreenY(a0)
    move.b  #0x90, recRenderPriorityBucket(a0)
    bsr.w  DicePalaceBoardSlotToMarkerTarget
    move.w  DicePalaceMarkerTargetX.w, recScreenX(a0)
    move.w  DicePalaceMarkerTargetY.w, recScreenY(a0)
    movea.w  #DicePalacePlayer2MarkerRecord, a0
    move.w  #ObjectSelector_DicePalacePlayerMarker, recType(a0)
    move.w  #0x35B|VDP_TilePalette1, recTileAttributes(a0)
    move.w  #RecControl_PackedMapping|RecControl_TimedMapping|RecControl_ApplyMotionX|RecControl_ApplyMotionY, recRenderState(a0)
    move.l  #PlayerIcon_DefaultAnimation, recMappingFrame(a0)
    move.w  #0x0, recWordMappingTimer(a0)
    move.w  DicePalacePlayer2BoardSlot.w, dicePalaceMarkerBoardSlot(a0)
    move.w  #0x0, recScreenY(a0)
    move.b  #0x90, recRenderPriorityBucket(a0)
    bsr.w  DicePalaceBoardSlotToMarkerTarget
    move.w  DicePalaceMarkerTargetX.w, recScreenX(a0)
    move.w  DicePalaceMarkerTargetY.w, recScreenY(a0)
/*
 * Recreate only the type-$027C turn-prompt controller. The full spawn entry
 * above falls through here after creating both player markers; the board controller
 * uses this entry when returning from a rejected selection.
 */
/*
 * Reset the fixed turn/die controller while preserving the latest die result.
 * @trash A0
 * @effect initializes DicePalaceTurnControllerRecord
 * Only selector/phase/control, integer Y, both full velocities and roll are
 * written. Integer X/fractions, flags/delay, contact fields, sprite payload
 * and priority survive until their owning turn phase overwrites them.
 * SP balanced, CCR internal; no queue/port write.
 * @evidence Confirmed
 */
DicePalaceTurn_InitializeController:
    movea.w  #DicePalaceTurnControllerRecord, a0
    move.w  #ObjectSelector_DicePalaceTurnController, recType(a0)
    move.w  #DicePalaceTurnController_Phase_Prompt_Initialize, dicePalaceTurnPhase(a0)
    move.w  #RecControl_Hidden, recRenderState(a0)
    move.w  #0x0, recScreenY(a0)
    move.l  #0x0, recMotionX(a0)
    move.l  #0x0, recMotionY(a0)
    move.w  DicePalaceDieResult.w, dicePalaceTurnRoll(a0)
    rts
/*
 * Copy four non-contiguous turn-prompt colours into both palette buffers.
 * @input A0.l four-word palette patch
 * @trash A0
 * @effect updates four current/target palette word pairs
 * A0 advances eight bytes; NZ from the last WORD, V/C clear, X unchanged.
 * SP balanced; no queue/CRAM write.
 * @evidence Confirmed
 */
DicePalaceTurn_ApplyPalettePatch:
    move.w  (a0), DicePalaceCurrentTurnColor0.w
    move.w  (a0)+, DicePalaceTargetTurnColor0.w
    move.w  (a0), DicePalaceCurrentTurnColor1.w
    move.w  (a0)+, DicePalaceTargetTurnColor1.w
    move.w  (a0), DicePalaceCurrentTurnColor2.w
    move.w  (a0)+, DicePalaceTargetTurnColor2.w
    move.w  (a0), DicePalaceCurrentTurnColor3.w
    move.w  (a0)+, DicePalaceTargetTurnColor3.w
    rts

/*
 * Four CRAM words each, written by DicePalaceTurn_ApplyPalettePatch to
 * $FFFFE330/$334/$33C/$33E and mirrored into the target buffer at +$80.  The
 * three groups are chosen by the caller, not by an index.
 */
DicePalaceTurnPalettePatch_Player1:
    /* @developer_asset assets/source/palettes/standalone/dice_palace_turn_prompt_patches.json $041C72 $041C8A */
    .incbin "../../../assets/generated/palettes/dice_palace_turn_prompt_patches.bin",0,8
DicePalaceTurnPalettePatch_Player2:
    .incbin "../../../assets/generated/palettes/dice_palace_turn_prompt_patches.bin",8,8
DicePalaceTurnPalettePatch_BothPlayers:
    .incbin "../../../assets/generated/palettes/dice_palace_turn_prompt_patches.bin",16,8

/*
 * Advance the active marker by one board entry and derive its screen target.
 * @trash D0 D1 A0 A1
 * @effect increments the active marker slot and writes marker target X/Y
 * Slot is an unchecked even byte offset, with a following cell in the array.
 * X=$90+column*$20; Y=$B0+signed row-mask ASR.W 8. Other fields survive.
 * SP balanced, CCR from target-Y MOVE; no queue/port write.
 * @evidence Confirmed
 */
DicePalaceBoard_AdvanceActiveMarker:
    movea.w  DicePalaceActiveMarkerRecord.w, a0
    addq.w  #0x2, dicePalaceMarkerBoardSlot(a0)
DicePalaceBoardSlotToMarkerTarget:
    movea.w  #DicePalaceBoardEntries, a1
    move.w  dicePalaceMarkerBoardSlot(a0), d0
    move.w  (a1, d0.w), d0
    move.w  d0, d1
    andi.w  #DicePalaceBoardEntry_ColumnMask, d0
    asr.w  #0x4, d0
    addi.w  #0x90, d0
    move.w  d0, DicePalaceMarkerTargetX.w
    andi.w  #DicePalaceBoardEntry_RowMask, d1
    asr.w  #0x8, d1
    addi.w  #0xb0, d1
    move.w  d1, DicePalaceMarkerTargetY.w
    rts
/*
 * Ease the inactive player's marker horizontally toward its stored board slot.
 * @trash D0 A0 A1
 * @effect changes the inactive marker's screen X by at most two pixels
 * Wrapped N-only delta selects direction; no snap, so an odd distance can
 * oscillate around its target. Y, stored slot, fractions and motion survive.
 * No active-player-mask check or queue/port write; SP balanced, CCR internal.
 * @evidence Confirmed
 */
DicePalaceBoard_MoveInactiveMarkerTowardSlot:
    cmpi.w  #DicePalacePlayer1MarkerRecord, DicePalaceActiveMarkerRecord.w
    beq.opt  DicePalace_UsePlayer2AsInactiveMarker
    movea.w  #DicePalacePlayer1MarkerRecord, a0
    bra.opt  DicePalace_MoveInactiveMarkerTowardBoardSlot
DicePalace_UsePlayer2AsInactiveMarker:
    movea.w  #DicePalacePlayer2MarkerRecord, a0
DicePalace_MoveInactiveMarkerTowardBoardSlot:
    movea.w  #DicePalaceBoardEntries, a1
    move.w  dicePalaceMarkerBoardSlot(a0), d0
    move.w  (a1, d0.w), d0
    andi.w  #DicePalaceBoardEntry_ColumnMask, d0
    asr.w  #0x4, d0
    addi.w  #0x90, d0
    sub.w  recScreenX(a0), d0
    beq.opt  DicePalaceBoard_MoveInactiveMarkerTowardSlotReturn
    bmi.opt  DicePalace_MoveInactiveMarkerLeft
    addq.w  #0x2, recScreenX(a0)
    rts
DicePalace_MoveInactiveMarkerLeft:
    subq.w  #0x2, recScreenX(a0)
DicePalaceBoard_MoveInactiveMarkerTowardSlotReturn:
    rts
/*
 * Pull two markers apart when both players occupy the same board slot.
 * @trash D0
 * @effect may move each marker one pixel in opposite directions
 * Only active mask 3 and equal STORED slots qualify. Wrapped P2.X-P1.X is
 * compared with $14 by N alone, not absolute distance. No queue/port write.
 * @evidence Confirmed
 */
DicePalaceBoard_SeparateOverlappingMarkers:
    cmpi.b  #ActivePlayerBothMask, ActivePlayerMask.w
    bne.opt  DicePalace_SeparateMarkersReturn
    move.w  DicePalacePlayer1BoardSlot.w, d0
    cmp.w  DicePalacePlayer2BoardSlot.w, d0
    bne.opt  DicePalace_SeparateMarkersReturn
    move.w  DicePalacePlayer2MarkerX.w, d0
    sub.w  DicePalacePlayer1MarkerX.w, d0
    cmpi.w  #0x14, d0
    bpl.opt  DicePalace_SeparateMarkersReturn
    subq.w  #0x1, DicePalacePlayer1MarkerX.w
    addq.w  #0x1, DicePalacePlayer2MarkerX.w
DicePalace_SeparateMarkersReturn:
    rts
/*
 * Move the active board marker toward its target by at most four pixels per axis.
 * @output D1.w pending-axis mask (bit 0 X, bit 1 Y); D1 high word preserved
 * @note N/Z describe returned D1.w; V/C clear. X is internal. Board callers
 * branch on Z. Delta=current-target: -3..+4 snaps; -4 steps to the target but
 * retains its pending bit until the next call. Tests use wrapped N alone.
 * Left steps OR horizontal flip; right steps do not clear an existing flip.
 * @trash D0 D2 A0
 * @effect updates marker X/Y and horizontal-facing tile bits
 * @evidence Confirmed
 */
DicePalaceBoard_MoveActiveMarkerToTarget:
    movea.w  DicePalaceActiveMarkerRecord.w, a0
    move.w  #0x3, d1
    moveq  #0, d2
    move.w  recScreenX(a0), d0
    sub.w  DicePalaceMarkerTargetX.w, d0
    bne.w  DicePalace_EvaluateMarkerHorizontalDelta
DicePalace_EvaluateMarkerHorizontalDelta:
    bmi.opt  DicePalace_MoveMarkerRight
    cmpi.w  #0x5, d0
    bmi.opt  DicePalace_SnapMarkerXToTarget
    subq.w  #0x4, recScreenX(a0)
    ori.w  #0x800, d2
    bra.opt  DicePalace_UpdateMarkerY
DicePalace_MoveMarkerRight:
    cmpi.w  #0xfffd, d0
    bpl.opt  DicePalace_SnapMarkerXToTarget
    addq.w  #0x4, recScreenX(a0)
    andi.w  #0xf7ff, d2
    bra.opt  DicePalace_UpdateMarkerY
DicePalace_SnapMarkerXToTarget:
    move.w  DicePalaceMarkerTargetX.w, recScreenX(a0)
    bclr  #0x0, d1
DicePalace_UpdateMarkerY:
    move.w  recScreenY(a0), d0
    sub.w  DicePalaceMarkerTargetY.w, d0
    bmi.opt  DicePalace_MoveMarkerDown
    cmpi.w  #0x5, d0
    bmi.opt  DicePalace_SnapMarkerYToTarget
    subq.w  #0x4, recScreenY(a0)
    bra.opt  DicePalace_FinishMarkerMovement
DicePalace_MoveMarkerDown:
    cmpi.w  #0xfffd, d0
    bpl.opt  DicePalace_SnapMarkerYToTarget
    addq.w  #0x4, recScreenY(a0)
    bra.opt  DicePalace_FinishMarkerMovement
DicePalace_SnapMarkerYToTarget:
    move.w  DicePalaceMarkerTargetY.w, recScreenY(a0)
    bclr  #0x1, d1
DicePalace_FinishMarkerMovement:
    or.w  d2, recTileAttributes(a0)
    move.w  d1, d1
    rts
/*
 * Choose the next dice-palace prompt owner.  One-player games always use the
 * neutral prompt ($03); two-player games select player 1/2 from the committed
 * player bits in $FFFF8050 and return to neutral once both bits are set.
 */
/*
 * Select the neutral or next uncommitted player's turn prompt.
 * @trash D0
 * @effect writes DicePalaceTurnPrompt and may clear the committed-player mask
 * @evidence Confirmed
 */
DicePalaceTurn_SelectNextPlayerPrompt:
    cmpi.b  #ActivePlayerBothMask, ActivePlayerMask.w
    beq.opt  DicePalace_ReadCommittedPlayerMask
    move.w  #0x3, DicePalaceTurnPrompt.w
    rts
DicePalace_ReadCommittedPlayerMask:
    move.b  DicePalaceCommittedPlayerMask.w, d0
    bne.opt  DicePalace_CheckAllPlayersCommitted
    move.w  #0x3, DicePalaceTurnPrompt.w
    rts
DicePalace_CheckAllPlayersCommitted:
    cmpi.b  #ActivePlayerBothMask, DicePalaceCommittedPlayerMask.w
    bne.opt  DicePalace_SelectUncommittedPlayerPrompt
    move.b  #DiceCommitted_None, DicePalaceCommittedPlayerMask.w
    move.w  #0x3, DicePalaceTurnPrompt.w
    rts
DicePalace_SelectUncommittedPlayerPrompt:
    btst  #ActivePlayer1Bit, DicePalaceCommittedPlayerMask.w
    bne.opt  DicePalace_SelectPlayer2Prompt
    move.w  #0x1, DicePalaceTurnPrompt.w
    rts
DicePalace_SelectPlayer2Prompt:
    move.w  #0x2, DicePalaceTurnPrompt.w
    rts
/*
 * Retire encounter records, restore the board selector and fall through to commit.
 * @input A5.l C980 completing encounter controller; active player/slot globals valid
 * @trash D0 D1 A0
 * @effect retires encounter records and converts a5 back to the board controller
 * Retirement sets selector $0010/control $1000, not a full record clear.
 * Root C980 and player auxiliary pools are excluded; retained root fields survive.
 * Commit domain/suppression apply below. SP balanced, CCR internal.
 * @evidence Confirmed
 */
DicePalaceEncounter_ReturnToBoard:
    bclr  #VDP_TilePriorityHighByteBit, DicePalacePlayer1StatusFlags.w
    bclr  #VDP_TilePriorityHighByteBit, DicePalacePlayer2StatusFlags.w
    move.b  #PlaneScroll_ManualBothAxes, PlaneA_ScrollControlFlags.w
    move.b  #PlaneScroll_ManualBothAxes, PlaneB_ScrollControlFlags.w
    clr.w  HIntModeTableOffset.w /* HIntMode_Disabled */
    clr.w  HIntSetupPhase.w
    bsr.w  DicePalaceBoard_ClearEncounterRecords
    move.w  #ObjectSelector_DicePalaceBoardController, recType(a5)
    move.w  #DicePalaceBoard_Phase_PrepareBoardReturn, dicePalaceState(a5)
    clr.w  recRenderState(a5)
    clr.w  dicePalaceEncounterIndex(a5)
    clr.w  BannerMode.w
/*
 * Mark the active player's board slot unless the encounter suppressed stamping.
 * @input active player A400/A600; stored slot is an even board byte offset
 * @trash D0 D1 A0
 * @effect updates board entry flags and DicePalaceCommittedPlayerMask
 * OR P1/P2 into the mask byte at $8050; adjacent $8051 survives. If the
 * suppression word is zero, entry=(entry|$20)&$FFE0; always clear suppression.
 * Resuming traversal requires the final $6205 sentinel to retain low 5.
 * Maintained board dispatch sends that cell to Black Beat Stepper's stage-clear
 * path, not this commit. Unsuppressed ordinary returns use preterminal slots;
 * invalid/inactive-player returns set suppression before entering this tail.
 * No slot/sentinel guard or queue/port write. Forced callers must keep that
 * domain; an unsuppressed final-slot call destroys the terminator. SP balanced.
 * @evidence Confirmed
 */
DicePalaceBoard_CommitActivePlayerSlot:
    cmpi.w  #DicePalacePlayer1Record, DicePalaceActivePlayerRecord.w
    bne.opt  DicePalace_CommitPlayer2Slot
    move.w  DicePalacePlayer1BoardSlot.w, d0
    bset  #ActivePlayer1Bit, DicePalaceCommittedPlayerMask.w
    bra.opt  DicePalace_MarkCommittedGridSlot
DicePalace_CommitPlayer2Slot:
    move.w  DicePalacePlayer2BoardSlot.w, d0
    bset  #ActivePlayer2Bit, DicePalaceCommittedPlayerMask.w
DicePalace_MarkCommittedGridSlot:
    tst.w  DicePalaceSuppressBoardStamp.w
    bne.opt  DicePalace_ClearCommitSuppression
    movea.w  #DicePalaceBoardEntries, a0
    move.w  (a0, d0.w), d1
    bset  #0x5, d1
    andi.w  #0xffe0, d1
    move.w  d1, (a0, d0.w)
DicePalace_ClearCommitSuppression:
    move.w  #0x0, DicePalaceSuppressBoardStamp.w
    rts
/*
 * Stamp player-nameplate glyph columns into empty board cells.
 * @trash D0 D1 D2 D3 D4 D5 A0 A1 A2
 * @effect writes the board's nameplate tilemap cells in work RAM
 * Scan ends at the first encounter-5 cell; no length guard. Only low-five-bit
 * zero cells qualify. Bits 7-8 select one of four glyphs; signed row/column
 * fields form an OR-combined byte address relative to $FFFF6040.
 * Adjacent bytes survive. SP balanced, CCR internal; no queue/port write.
 * @evidence Confirmed
 */
DicePalaceBoard_StampPlayerNameplates:
    movea.w  #DicePalaceBoardEntries, a0
    movea.l  #NameplateGlyphColumns, a1
    move.w  #0x0, d0
DicePalaceBoard_StampPlayerNameplatesLoop:
    move.w  (a0, d0.w), d1
    move.w  d1, d2
    andi.w  #0x1f, d1
    bne.opt  DicePalace_AdvanceNameplateGridSlot
    move.w  d2, d3
    move.w  d2, d4
    andi.w  #0x180, d2
    asr.w  #0x6, d2
    move.w  (a1, d2.w), d2
    andi.w  #0xe000, d3
    asr.w  #0x8, d3
    asr.w  #0x2, d3
    addq.w  #0x8, d3
    andi.w  #0x1e00, d4
    asr.w  #0x8, d4
    asr.w  #0x1, d4
    btst  #0x3, d4
    beq.opt  DicePalace_StampNameplateGlyph
    move.w  d4, d5
    andi.w  #0x7, d4
    addi.w  #0x40, d4
DicePalace_StampNameplateGlyph:
    or.w  d4, d3
    andi.l  #0xffff, d3
    addi.l  #0xffff6040, d3
    movea.l  d3, a2
    move.b  d2, (a2)
DicePalace_AdvanceNameplateGridSlot:
    addq.w  #0x2, d0
    cmpi.w  #0x5, d1
    bne.opt  DicePalaceBoard_StampPlayerNameplatesLoop
    rts

/*
 * Four glyph codes indexed by bits 7-8 of a selection slot word, stamped into
 * the nameplate cell computed from the slot's row and column bits.
 */
NameplateGlyphColumns:
    .2byte  0x000E,0x000F,0x0010,0x0011

/*
 * Clear the stored board slot selected by the ACTIVE marker (DE80 => P1).
 * @preserve D0 D1 D2 D3 D4 D5 D6 D7 A0 A1 A2 A3 A4 A5 A6 A7
 * @effect clears one DicePalacePlayer*BoardSlot word
 * Does not change the other stored slot or either live marker slot.
 * CCR from CLR-value MOVE: N=0,Z=1,V=C=0,X unchanged; no queue/port write.
 * @evidence Confirmed
 */
DicePalaceBoard_ClearActivePlayerSlot:
    cmpi.w  #DicePalacePlayer1MarkerRecord, DicePalaceActiveMarkerRecord.w
    beq.opt  DicePalace_ClearPlayer1Slot
    move.w  #0x0, DicePalacePlayer2BoardSlot.w
    rts
DicePalace_ClearPlayer1Slot:
    move.w  #0x0, DicePalacePlayer1BoardSlot.w
    rts
