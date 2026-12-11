/*
 * Practice and debug tools (build.py --practice, GH_PRACTICE).
 *
 * The whole module is one section pinned above 1 MiB (see build.py). The base
 * game reaches it only through `.if GH_PRACTICE` hooks that use absolute
 * jsr/jmp, so a build without --practice assembles none of this.
 *
 * Title menu PRACTICE opens a menu (game state GameState_Practice) that picks
 * the stage and its start point, players, shot type, weapons, difficulty,
 * vitality and the debug display, then starts the stage the same way CONTINUE
 * does after a game over: saved Player Select choices plus GameState_StageEntry.
 *
 * A start point is the stage's opening, its own checkpoint, or a boss. Boss
 * starts load the stage normally and then move it to just before that boss
 * (see "Boss starts" below).
 *
 * In a practice game, while paused: C advances one frame, A+B+C restarts from
 * the chosen start point, and B+C returns to the practice menu. CONTINUE after
 * a game over also returns to the chosen start point.
 *
 * Debug displays, all chosen in the menu:
 *   SPEED      runs gameplay at 1/2 or 1/4 speed (input is kept for skipped frames)
 *   CPU METER  colors the backdrop while game logic runs: the colored band shows
 *              how far into the next frame the logic reached (whole screen = lag)
 *   INFO       two extra Window rows under the HUD with player 1's position and
 *              velocity, camera X, rank, the RNG, object and sprite counts, and
 *              the number of lag frames since the stage started
 *   HITBOXES   corner marks on every collision box (primary and secondary)
 *
 * REPLAY: RECORD keeps both pads' buttons from the start of the game to its end
 * (back to this menu, or the title after a game over) in battery-backed SRAM;
 * PLAY starts that game again and feeds it the recorded buttons. See "Recording
 * and replay" below.
 */
#include "../../asm/gnu/hardware/vdp.inc"
    .include "../../asm/gnu/game_ram.inc"
    .include "../../asm/gnu/hardware/input.inc"
    .include "../../asm/gnu/game/frontend.inc"
    .include "../../asm/gnu/game/player_fields.inc"
    .include "../../asm/gnu/objects/record_fields.inc"
    .include "../../asm/gnu/objects/selectors.inc"
    .include "../../asm/gnu/objects/render_fields.inc"
#include "../../asm/gnu/objects/collision_fields.inc"
    .include "../../asm/gnu/sound/sound_control.inc"
    .include "../../asm/gnu/system/vblank_tasks.inc"
    .include "../../asm/gnu/game_vdp.inc"
    .include "../../asm/gnu/command_format.inc"
    .include "../../asm/gnu/sprite_formats.inc"
    .include "../../asm/gnu/objects/seven_force_fields.inc"
    .include "../../asm/gnu/objects/placement_spawn_cycle_parameters.inc"
    .include "../../asm/gnu/stages/ancient_ruins.inc"
    .include "../../asm/gnu/stages/underground_mine.inc"
    .include "../../asm/gnu/stages/dice_palace.inc"
    .include "../../asm/gnu/stages/final_stage.inc"

    .section .rom.extra_code,"ax",@progbits
    .global ExtraCode_Start
    .global Practice_MenuDispatch
    .global Practice_GameplayFrame
    .global Practice_CommitStageCompletion
    .global Practice_RunGameState
    .global Practice_AfterStageLoad
    .global Practice_TitleMenuRoute
    .global Practice_TitleMenuInput
    .global Practice_TitleMenuRecords
    .global Practice_ClampSettings
    .if GH_SAVE_SETTINGS
    .extern SaveSettings_Store
    .endif
    .global Practice_AppendHitboxes
    .global Practice_MoviePoll

/* --- RAM ----------------------------------------------------------------------
 * Practice_Ram, Practice_Magic, Practice_Settings and Practice_LagFrames are in
 * game_ram.inc ($FFFFA2C0..$A2FF); the extra controls use +$30 of the block. */
    .equ Practice_Active, Practice_Ram+0x12        /* byte: a practice game is running */
    .equ Practice_PendingEncounter, Practice_Ram+0x13 /* byte: Dice Palace encounter index to force, 0 = none */
    .equ Practice_MaxVitality1, Practice_Ram+0x14  /* word */
    .equ Practice_MaxVitality2, Practice_Ram+0x16  /* word */
    .equ Practice_RenderCursor, Practice_Ram+0x18  /* byte: next menu row to redraw */
    .equ Practice_StepPending, Practice_Ram+0x19   /* byte: re-pause after a stepped frame */
    .equ Practice_SlowCounter, Practice_Ram+0x1A   /* byte */
    .equ Practice_OverlayRow, Practice_Ram+0x1B    /* byte: INFO row drawn this frame */
    .equ Practice_HeldPressed1, Practice_Ram+0x1C  /* byte: presses during skipped frames */
    .equ Practice_HeldPressed2, Practice_Ram+0x1D  /* byte */
    /* Practice_LagFrames is the word at +$1E. */
    .equ Practice_PendingSetup, Practice_Ram+0x20  /* byte: boss start to set up after each stage load, 0 = none */
    .equ Practice_PendingForm, Practice_Ram+0x21   /* byte: Seven Force form to force, 0 = none */
    .equ Movie_Mode, Practice_Ram+0x22             /* byte: MovieMode_* */
    .equ Movie_RunLength, Practice_Ram+0x23        /* byte: samples left (play) / taken (record) in this run */
    .equ Movie_Cursor, Practice_Ram+0x24           /* word: byte offset of the next run in Movie_Runs */
    .equ Movie_End, Practice_Ram+0x26              /* word: play: offset after the last run */
    .equ Movie_Sample, Practice_Ram+0x28           /* 3 bytes: pad 1, pad 2, X/Y/Z/MODE of both */
    .equ Movie_PrevPhysical, Practice_Ram+0x2B     /* byte: play: last physical buttons of both pads */
    .equ Movie_Previous, Practice_Ram+0x2C         /* 3 bytes (+1 spare): play: last published sample */
    .equ Practice_Ram_End, ExtraControls_Ram      /* the extra controls' settings follow */

/* Menu rows, in screen order; each row's setting is the byte at Practice_Settings+row. */
    .equ Row_Stage, 0
    .equ Row_Start, 1
    .equ Row_Players, 2
    .equ Row_Shot, 3
    .equ Row_Weapon1, 4
    .equ Row_Weapon2, 5
    .equ Row_Level, 6
    .equ Row_Vitality, 7
    .equ Row_Speed, 8
    .equ Row_CpuMeter, 9
    .equ Row_Info, 10
    .equ Row_Hitboxes, 11
    .equ Row_Replay, 12
    .equ Row_Begin, 13
    .equ Row_Exit, 14
    .equ Row_Count, 15

    .equ Phase_Setup, 0x00
    .equ Phase_Run, 0x04
    .equ Phase_FadeToGame, 0x08
    .equ Phase_FadeToTitle, 0x0C

    .equ Attr_Normal, 0x8700                       /* OPTIONS text attributes */
    .equ Attr_Selected, 0xE700
    .equ Menu_FirstRow, 7                          /* Plane A row of Row_Stage */
    .equ Menu_LabelColumn, 6
    .equ Menu_LabelWidth, 14                       /* the value follows the padded label */
    .equ Menu_ValueWidth, 14
    .equ Menu_Scratch, SceneFrameScratchA100

/* --- text -----------------------------------------------------------------------
 * The 8x8 menu font at VRAM $F680 (tile $7B4): stream bytes are $B4 + glyph,
 * with space 0, digits 1..10, A..Z 11..36. */
    .set PracticeGlyphOrdinal, 1
    .irp glyph,0,1,2,3,4,5,6,7,8,9,A,B,C,D,E,F,G,H,I,J,K,L,M,N,O,P,Q,R,S,T,U,V,W,X,Y,Z
        .equ PracticeGlyph_\glyph, 0xB4+PracticeGlyphOrdinal
        .set PracticeGlyphOrdinal, PracticeGlyphOrdinal+1
    .endr

    /* ptext "TEXT"[, end]: one font byte per character, then the end byte
     * (0 for menu strings, $FF to end a tile stream). */
    .macro ptext text, end=0
        .irpc glyph,"\text"
            .ifc \glyph,
                .byte 0xB4
            .else
            .ifc \glyph,-
                .byte 0xB4+0x25
            .else
            .ifc \glyph,.
                .byte 0xB4+0x47
            .else
                .byte PracticeGlyph_\glyph
            .endif
            .endif
            .endif
        .endr
        .byte \end
    .endm

ExtraCode_Start:

/* ==============================================================================
 * Title menu: a fourth row, PRACTICE
 * ============================================================================== */

/* TitleMenu_HandleSelectionInput: four rows that wrap; 2 PLAYERS is skipped
 * unless both pads are Mega Drive pads, as in the original. */
Practice_TitleMenuInput:
    move.b  Controller1_Pressed.w, d0
    or.b    Controller2_Pressed.w, d0
    move.w  MenuSelectionOffset.w, d1
    moveq   #-2, d2
    btst    #PadButton_UpBit, d0
    bne.s   1f
    moveq   #2, d2
    btst    #PadButton_DownBit, d0
    beq.s   9f
1:  add.w   d2, d1
    andi.w  #6, d1
    cmpi.w  #TitleMenuSelection_TwoPlayers, d1
    bne.s   2f
    cmpi.w  #0x0D0D, Controller1_DeviceId.w   /* both Mega Drive pads */
    bne.s   1b
2:  move.w  d1, MenuSelectionOffset.w
    move.b  #Sfx_MenuCursor, d0
    jmp     SoundCommandQueue_Enqueue.l
9:  rts

/* TitleMenu_RouteAfterFade: PRACTICE leaves the title for the practice menu
 * and returns past the caller. */
Practice_TitleMenuRoute:
    cmpi.w  #TitleMenuSelection_Practice, MenuSelectionOffset.w
    bne.s   9f
    addq.l  #4, sp
    move.b  #Sound_FadeOut, d0
    jsr     SoundCommandQueue_Enqueue.l
    move.w  #GameState_Practice, GameStateTableOffset.w
    clr.w   GameStateSubstate.w
9:  rts

/* TitleMenu_BuildOptionRecords: the PRACTICE text sprites under OPTIONS. */
Practice_TitleMenuRecords:
    lea.l   SceneFrameScratchA100.w, a1     /* TitleMenuTextRecordBuffer */
    movea.l a1, a0
    lea.l   Practice_TitleMenuGlyphs(pc), a2
    move.w  #0xC0, d3
    moveq   #7, d4
1:  move.w  #0x158, (a1)+
    clr.w   (a1)+
    move.w  (a2)+, (a1)+
    move.w  d3, (a1)+
    addq.w  #8, d3
    dbra    d4, 1b
    move.w  #SpriteSat_End, (a1)
    jmp     SpriteRenderer_AppendRawEntries.l
Practice_TitleMenuGlyphs:
    /* "PRACTICE" as SAT attribute words: priority, palette 3, font tile $7B4+glyph */
    .irp glyph,P,R,A,C,T,I,C,E
    .2byte  0xE000+(0xF680>>5)+(PracticeGlyph_\glyph-0xB4)
    .endr

/* ==============================================================================
 * Practice menu (game state $54)
 * ============================================================================== */
Practice_MenuDispatch:
    move.w  GameStateSubstate.w, d0
    lea.l   Practice_PhaseTable(pc), a3
    move.l  (a3, d0.w), a0
    jmp     (a0)
Practice_PhaseTable:
    .4byte  Practice_MenuSetup
    .4byte  Practice_MenuRun
    .4byte  Practice_MenuFadeToGame
    .4byte  Practice_MenuFadeToTitle

Practice_MenuSetup:
    jsr     SceneRuntime_Reset.l
    lea.l   GameOverContinue_BackgroundCommands.l, a0
    jsr     ImmediateCommandInterpreter_Run.l
    jsr     TitleMenu_LoadAuxTilesIfEnabled.l
    lea.l   Practice_TitleGlyphCommands(pc), a0
    jsr     ImmediateCommandInterpreter_Run.l
    lea.l   GameOverContinue_PalettePointers.l, a0
    jsr     PaletteLoader_LoadFourLines.l
    jsr     Menu_InitializeVScrollDmaPattern.l
    bsr.w   Practice_InitializeSettings
    clr.w   MenuSelectionOffset.w
    clr.b   Practice_Active.w
    clr.b   Practice_RenderCursor.w
    move.w  #0x8100, d0
    lea.l   Practice_TitleTileStreams(pc), a0
    jsr     TilemapDmaQueue_AppendUniformStream.l
    move.w  #Attr_Normal, d0
    lea.l   Practice_HelpStream(pc), a0
    jsr     TilemapDmaQueue_AppendUniformStream.l
    bset    #VDP_Mode2_DisplayEnabledBit, VdpRegisterCache_Mode2Value.w
    move.b  #0x80, DisplayUpdatesEnabled.w
    move.w  #0xFE00, PaletteTransitionStep.w
    move.w  #PaletteTransition_FullyFadedLevel, PaletteTransitionLevel.w
    move.b  #0x98, DeferredSoundCommand.w        /* the OPTIONS music */
    move.w  #0x12, DeferredSoundDelay.w
    move.w  #Phase_Run, GameStateSubstate.w
    rts

/* Defaults on the first visit after power-on: Normal, Force, everything else 0. */
Practice_InitializeSettings:
    cmpi.w  #Practice_MagicValue, Practice_Magic.w
    beq.s   9f
    lea.l   Practice_Ram.w, a0
    moveq   #(Practice_Ram_End-Practice_Ram)/2-1, d0
1:  clr.w   (a0)+
    dbra    d0, 1b
    move.w  #Practice_MagicValue, Practice_Magic.w
    move.b  #1, Practice_Settings+Row_Level.w
9:  rts

Practice_MenuRun:
    tst.w   PaletteTransitionStep.w
    bne.w   Practice_RenderFrame
    move.b  Controller1_Pressed.w, d0
    or.b    Controller2_Pressed.w, d0
    beq.w   Practice_RenderFrame
    move.w  MenuSelectionOffset.w, d1
    btst    #PadButton_UpBit, d0
    beq.s   1f
    subq.w  #1, d1
    bpl.s   2f
    moveq   #Row_Count-1, d1
    bra.s   2f
1:  btst    #PadButton_DownBit, d0
    beq.s   3f
    addq.w  #1, d1
    cmpi.w  #Row_Count, d1
    blt.s   2f
    moveq   #0, d1
2:  move.w  d1, MenuSelectionOffset.w
    bsr.w   Practice_PlayCursorSound
    bra.w   Practice_RenderFrame
3:  btst    #PadButton_StartBit, d0
    bne.w   Practice_BeginGame
    btst    #PadButton_BBit, d0
    bne.w   Practice_BeginExit
    cmpi.w  #Row_Begin, d1
    beq.s   4f
    cmpi.w  #Row_Exit, d1
    beq.s   5f
    moveq   #1, d2
    btst    #PadButton_RightBit, d0
    bne.s   6f
    btst    #PadButton_ABit, d0
    bne.s   6f
    btst    #PadButton_CBit, d0
    bne.s   6f
    moveq   #-1, d2
    btst    #PadButton_LeftBit, d0
    beq.w   Practice_RenderFrame
6:  bsr.w   Practice_AdjustSetting
    bsr.w   Practice_PlayCursorSound
    bra.w   Practice_RenderFrame
4:  andi.b  #PadButton_AMask|PadButton_CMask, d0
    bne.w   Practice_BeginGame
    bra.w   Practice_RenderFrame
5:  andi.b  #PadButton_AMask|PadButton_CMask, d0
    bne.w   Practice_BeginExit
    bra.w   Practice_RenderFrame

/* D1.w row, D2.w +1/-1: step that row's setting with wrap-around. */
Practice_AdjustSetting:
    lea.l   Practice_Settings.w, a0
    moveq   #0, d3
    move.b  (a0, d1.w), d3
    bsr.w   Practice_RowValueCount
    add.w   d2, d3
    bpl.s   1f
    move.w  d4, d3
    subq.w  #1, d3
1:  cmp.w   d4, d3
    blt.s   2f
    moveq   #0, d3
2:  move.b  d3, (a0, d1.w)
    cmpi.w  #Row_Stage, d1
    bne.s   3f
    clr.b   Practice_Settings+Row_Start.w    /* each stage has its own start list */
3:  rts

/* After a settings load from SRAM: any row value outside its row's range goes
 * back to that row's default (0; LEVEL 1). Rows are checked in order, so the
 * START row is checked against the stage it now has. Keeps D0/D2/D5-D7/A2/A4-A6. */
Practice_ClampSettings:
    moveq   #0, d1
1:  bsr.s   Practice_RowValueCount
    lea.l   Practice_Settings.w, a0
    moveq   #0, d3
    move.b  (a0, d1.w), d3
    cmp.w   d4, d3
    blo.s   2f
    clr.b   (a0, d1.w)
    cmpi.w  #Row_Level, d1
    bne.s   2f
    move.b  #1, (a0, d1.w)
2:  addq.w  #1, d1
    cmpi.w  #Row_Begin, d1
    blo.s   1b
    rts

/* D1.w row -> D4.w number of values. */
Practice_RowValueCount:
    cmpi.w  #Row_Start, d1
    beq.s   1f
    move.w  d1, d4
    add.w   d4, d4
    lea.l   Practice_ValueCounts(pc), a3
    move.w  (a3, d4.w), d4
    rts
1:  bsr.w   Practice_StartList
    move.w  (a1), d4
    rts
Practice_ValueCounts:
    .2byte  7       /* stage */
    .2byte  0       /* start: per stage */
    .2byte  2       /* players */
    .2byte  2       /* shot */
    .2byte  4       /* weapon 1 */
    .2byte  5       /* weapon 2 */
    .2byte  4       /* level */
    .2byte  2       /* vitality */
    .2byte  3       /* speed */
    .2byte  2       /* cpu meter */
    .2byte  2       /* info */
    .2byte  2       /* hitboxes */
    .2byte  3       /* replay */
    .2byte  1
    .2byte  1

/* A1 = the selected stage's start list: count word, then 8-byte entries
 * (text pointer, entry option word, Dice Palace encounter word). */
Practice_StartList:
    moveq   #0, d4
    move.b  Practice_Settings+Row_Stage.w, d4
    add.w   d4, d4
    add.w   d4, d4
    lea.l   Practice_StartLists(pc), a3
    move.l  (a3, d4.w), a1
    rts
Practice_StartLists:
    .4byte  Practice_StartsRuins, Practice_StartsMine, Practice_StartsBattleship
    .4byte  Practice_StartsDice, Practice_StartsRoadway, Practice_StartsSpace, Practice_StartsFinal

Practice_PlayCursorSound:
    move.b  #Sfx_MenuCursor, d0
    jmp     SoundCommandQueue_Enqueue.l

Practice_BeginGame:
    bsr.w   Practice_MovieBegin
    bne.s   Practice_NoRecording
    move.w  #Phase_FadeToGame, GameStateSubstate.w
    bra.s   Practice_BeginFade
Practice_NoRecording:
    move.b  #Sfx_PlayerStrike, d0           /* REPLAY PLAY without a recording */
    jsr     SoundCommandQueue_Enqueue.l
    bra.w   Practice_RenderFrame
Practice_BeginExit:
    move.w  #Phase_FadeToTitle, GameStateSubstate.w
Practice_BeginFade:
    .if GH_SAVE_SETTINGS
    jsr     SaveSettings_Store.l
    .endif
    move.w  #0x200, PaletteTransitionStep.w
    clr.w   PaletteTransitionLevel.w
    move.b  #Sfx_MenuAccept, d0
    jsr     SoundCommandQueue_Enqueue.l
    move.b  #Sound_FadeOut, d0
    jsr     SoundCommandQueue_Enqueue.l
    bra.w   Practice_RenderFrame

Practice_MenuFadeToTitle:
    bsr.s   Practice_FadeDone
    bne.w   Practice_RenderFrame
    move.w  #GameState_TitleMenu, GameStateTableOffset.w
    clr.w   GameStateSubstate.w
    rts

Practice_MenuFadeToGame:
    bsr.s   Practice_FadeDone
    bne.w   Practice_RenderFrame
    bra.w   Practice_Launch

/* Z clear while the fade-out is still running. */
Practice_FadeDone:
    tst.w   PaletteTransitionStep.w
    bne.s   1f
    tst.w   PaletteTransitionLevel.w
    beq.s   1f
    moveq   #0, d0
    rts
1:  moveq   #1, d0
    rts

/* Redraw the selected row and two others each frame (all rows every few frames). */
Practice_RenderFrame:
    move.w  MenuSelectionOffset.w, d1
    bsr.s   Practice_RenderRow
    moveq   #1, d5
1:  moveq   #0, d1
    move.b  Practice_RenderCursor.w, d1
    addq.b  #1, Practice_RenderCursor.w
    cmpi.b  #Row_Count, Practice_RenderCursor.w
    blt.s   2f
    clr.b   Practice_RenderCursor.w
2:  bsr.s   Practice_RenderRow
    dbra    d5, 1b
    jmp     GameOverContinue_UpdatePaletteFlash.l

/* D1.w row: queue one stream with its label and current value. Keeps D5. */
Practice_RenderRow:
    lea.l   Menu_Scratch.w, a2
    move.w  d1, d0
    add.w   #Menu_FirstRow, d0
    lsl.w   #7, d0                        /* 64 cells x 2 bytes per row */
    add.w   #GameVram_PlaneA+Menu_LabelColumn*2, d0
    bsr.w   Practice_VramWriteCommand
    move.l  d0, (a2)+
    move.w  d1, d2
    add.w   d2, d2
    add.w   d2, d2
    lea.l   Practice_RowLabels(pc), a3
    move.l  (a3, d2.w), a0
    moveq   #Menu_LabelWidth, d3
    bsr.w   Practice_CopyPadded
    bsr.w   Practice_RowValueText
    moveq   #Menu_ValueWidth, d3
    bsr.w   Practice_CopyPadded
    move.b  #0xFF, (a2)+
    move.w  #Attr_Normal, d0
    cmp.w   MenuSelectionOffset.w, d1
    bne.s   1f
    move.w  #Attr_Selected, d0
1:  lea.l   Menu_Scratch.w, a0
    jmp     TilemapDmaQueue_AppendUniformStream.l

/* D0.w VRAM address -> D0.l VDP VRAM-write DMA destination command. */
Practice_VramWriteCommand:
    andi.l  #0xFFFF, d0
    lsl.l   #2, d0
    lsr.w   #2, d0
    swap    d0
    ori.l   #0x40000080, d0
    rts

/* Copy the zero-ended text at A0 to A2, padded with spaces to D3.w bytes. */
Practice_CopyPadded:
    subq.w  #1, d3
1:  move.b  (a0), d4
    beq.s   2f
    addq.l  #1, a0
    move.b  d4, (a2)+
    dbra    d3, 1b
    rts
2:  move.b  #0xB4, (a2)+
    dbra    d3, 2b
    rts

/* D1.w row -> A0 value text (empty for action rows). */
Practice_RowValueText:
    moveq   #0, d2
    lea.l   Practice_Settings.w, a0
    move.b  (a0, d1.w), d2
    cmpi.w  #Row_Start, d1
    bne.s   1f
    bsr.w   Practice_StartList
    lsl.w   #3, d2
    move.l  2(a1, d2.w), a0
    rts
1:  move.w  d1, d3
    add.w   d3, d3
    add.w   d3, d3
    lea.l   Practice_RowValueTables(pc), a3
    move.l  (a3, d3.w), a0
    add.w   d2, d2
    add.w   d2, d2
    move.l  (a0, d2.w), a0
    rts

Practice_RowLabels:
    .4byte  Text_Stage, Text_Start, Text_Players, Text_Shot, Text_Weapon1, Text_Weapon2
    .4byte  Text_Level, Text_Vitality, Text_Speed, Text_CpuMeter, Text_Info, Text_Hitboxes
    .4byte  Text_Replay, Text_Begin, Text_Exit
Practice_RowValueTables:
    .4byte  Values_Stage, 0, Values_Players, Values_Shot, Values_Weapon1, Values_Weapon2
    .4byte  Values_Level, Values_Vitality, Values_Speed, Values_OffOn, Values_OffOn, Values_OffOn
    .4byte  Values_Replay, Values_Empty, Values_Empty
Values_Stage:
    .4byte  Text_Ruins, Text_Mine, Text_Battleship, Text_DicePalace, Text_Roadway, Text_Space, Text_Final
Values_Players:
    .4byte  Text_1Player, Text_2Players
Values_Shot:
    .4byte  Text_Free, Text_Fixed
Values_Weapon1:
    .4byte  Text_Force, Text_Lightning, Text_Chaser, Text_Fire
Values_Weapon2:
    .4byte  Text_None, Text_Force, Text_Lightning, Text_Chaser, Text_Fire
Values_Level:
    .4byte  Text_Easy, Text_Normal, Text_Hard, Text_Expert
Values_Vitality:
    .4byte  Text_Normal, Text_Infinite
Values_Speed:
    .4byte  Text_Normal, Text_Half, Text_Quarter
Values_OffOn:
    .4byte  Text_Off, Text_On
Values_Replay:
    .4byte  Text_Off, Text_Record, Text_Play
Values_Empty:
    .4byte  Text_Empty

/* Start points per stage. Option 4 is each stage's own mid-stage checkpoint;
 * a nonzero encounter word starts that Dice Palace board encounter. */
    /* encounter: Dice Palace board encounter index; setup: a Setup_* number
     * from Practice_SetupTable, run right after the stage loader. */
    .macro start_entry text, option, encounter=0, setup=0
    .4byte  \text
    .2byte  \option, ((\setup)<<8)|(\encounter)
    .endm
Practice_StartsRuins:
    .2byte  4
    start_entry Text_Opening, StageEntryOption_Opening, 0
    start_entry Text_PapayaDance, StageEntryOption_Opening, 0, Setup_PapayaDance
    start_entry Text_BravooMan, StageEntryOption_Alternate, 0
    start_entry Text_PinkyRoader, StageEntryOption_Alternate, 0, Setup_PinkyRoader
Practice_StartsMine:
    .2byte  9
    start_entry Text_Opening, StageEntryOption_Opening, 0
    start_entry Text_SevenForce, StageEntryOption_Alternate, 0
    start_entry Text_SoldierForce, StageEntryOption_Alternate, 0, Setup_SevenForce+0
    start_entry Text_TigerForce, StageEntryOption_Alternate, 0, Setup_SevenForce+1
    start_entry Text_CrabForce, StageEntryOption_Alternate, 0, Setup_SevenForce+2
    start_entry Text_BlasterForce, StageEntryOption_Alternate, 0, Setup_SevenForce+3
    start_entry Text_TailsForce, StageEntryOption_Alternate, 0, Setup_SevenForce+4
    start_entry Text_UrchinForce, StageEntryOption_Alternate, 0, Setup_SevenForce+5
    start_entry Text_EagleForce, StageEntryOption_Alternate, 0, Setup_SevenForce+6
Practice_StartsBattleship:
    .2byte  4
    start_entry Text_Opening, StageEntryOption_Opening, 0
    start_entry Text_SpinCarrier, StageEntryOption_Alternate, 0
    start_entry Text_SwappingReg, StageEntryOption_Alternate, 0, Setup_SwappingReg
    start_entry Text_SmashDaisaku, StageEntryOption_Alternate, 0, Setup_SmashDaisaku
Practice_StartsDice:
    .2byte  17
    start_entry Text_Opening, StageEntryOption_Opening, 0
    start_entry Text_Board, StageEntryOption_Alternate, 0
    start_entry Text_Valvalion, StageEntryOption_Alternate, 0x02
    start_entry Text_Pit, StageEntryOption_Alternate, 0x04
    start_entry Text_CurryRice, StageEntryOption_Alternate, 0x06
    start_entry Text_Vortex, StageEntryOption_Alternate, 0x08
    start_entry Text_ItemRoom, StageEntryOption_Alternate, 0x0C
    start_entry Text_RushAndGo, StageEntryOption_Alternate, 0x0E
    start_entry Text_Gondola, StageEntryOption_Alternate, 0x10
    start_entry Text_Demolition, StageEntryOption_Alternate, 0x12
    start_entry Text_ColorMaze, StageEntryOption_Alternate, 0x14
    start_entry Text_Timeron, StageEntryOption_Alternate, 0x16
    start_entry Text_MelonBread, StageEntryOption_Alternate, 0x18
    start_entry Text_Minion, StageEntryOption_Alternate, 0x1A
    start_entry Text_Gel, StageEntryOption_Alternate, 0x1C
    start_entry Text_Phantom, StageEntryOption_Alternate, 0x1E
    start_entry Text_BlackBeat, StageEntryOption_Alternate, 0x0A
Practice_StartsRoadway:
    .2byte  3
    start_entry Text_Opening, StageEntryOption_Opening, 0
    start_entry Text_MidStage, StageEntryOption_Opening, 0, Setup_Stage5Middle
    start_entry Text_SmashDaisaku, StageEntryOption_Opening, 0, Setup_Stage5Smash
Practice_StartsSpace:
    .2byte  3
    start_entry Text_Opening, StageEntryOption_Opening, 0
    start_entry Text_Ground, StageEntryOption_Alternate, 0
    start_entry Text_GuardDevice, StageEntryOption_Alternate, 0, Setup_GuardDevice
Practice_StartsFinal:
    .2byte  6
    start_entry Text_Opening, StageEntryOption_Opening, 0
    start_entry Text_PinkLobster, StageEntryOption_Opening, 0, Setup_PinkLobster
    start_entry Text_Orange, StageEntryOption_Opening, 0, Setup_Orange
    start_entry Text_BlackFly, StageEntryOption_Opening, 0, Setup_BlackFly
    start_entry Text_Green, StageEntryOption_Opening, 0, Setup_Green
    start_entry Text_GoldenSilver, StageEntryOption_Alternate, 0

/* ==============================================================================
 * Starting a practice game
 * ============================================================================== */
Practice_Launch:
    move.b  #1, Practice_Active.w
    moveq   #0, d0
    move.b  Practice_Settings+Row_Stage.w, d0
    add.w   d0, d0
    add.w   d0, d0
    move.w  d0, StageSelectionOffset.w
    /* Health follows stage progress: 100 for the first four stages, the
     * stage's own value after them (which needs all four marked complete). */
    clr.b   CompletedStageMask.w
    cmpi.w  #StageSelection_SmasherChallenge, d0
    blt.s   1f
    move.b  #0x0F, CompletedStageMask.w
1:  bsr.w   Practice_StartList
    moveq   #0, d2
    move.b  Practice_Settings+Row_Start.w, d2
    lsl.w   #3, d2
    move.w  2+6(a1, d2.w), d3              /* entry: text.l, option.w, setup.b, encounter.b */
    move.b  d3, Practice_PendingEncounter.w
    lsr.w   #8, d3
    move.b  d3, Practice_PendingSetup.w
    move.w  2+4(a1, d2.w), d3
    move.w  d3, StageEntryOption.w
    lsr.w   #1, d0
    lea.l   StagePersistentEntryOptions.w, a0
    move.w  d3, (a0, d0.w)
    moveq   #0, d0
    move.b  Practice_Settings+Row_Level.w, d0
    add.w   d0, d0
    move.w  d0, OptionsDifficultySetting.w
    clr.w   PlayerModeSelectionOffset.w
    tst.b   Practice_Settings+Row_Players.w
    beq.s   2f
    move.w  #PlayerMode_TwoPlayers, PlayerModeSelectionOffset.w
2:  moveq   #0, d0
    tst.b   Practice_Settings+Row_Shot.w
    beq.s   3f
    moveq   #PlayerShotVariant_Fixed, d0
3:  move.w  d0, SavedPlayer1ShotVariant.w
    move.w  d0, SavedPlayer2ShotVariant.w
    moveq   #0, d0
    move.b  Practice_Settings+Row_Weapon1.w, d0
    addq.w  #1, d0
    add.w   d0, d0
    add.w   d0, d0                          /* PlayerWeapon_Force = 4 */
    move.w  d0, SavedPlayer1Weapon.w
    move.w  d0, SavedPlayer2Weapon.w
    move.w  #PlayerRecordTypeSet_Standard, PlayerRecordTypeTableOffset.w
    bclr    #VDP_Mode2_DisplayEnabledBit, VdpRegisterCache_Mode2Value.w
    clr.b   DisplayUpdatesEnabled.w
    move.w  #GameState_StageEntry, GameStateTableOffset.w
    clr.w   GameStateSubstate.w
    jsr     PlayerSelect_RestoreSelectionRecords.l
    /* The second weapon slot is not a Player Select choice. */
    moveq   #0, d0
    move.b  Practice_Settings+Row_Weapon2.w, d0
    add.w   d0, d0
    add.w   d0, d0
    move.w  d0, (Player1Record+playerSecondaryWeapon).w
    move.w  d0, (Player2Record+playerSecondaryWeapon).w
    clr.w   Practice_MaxVitality1.w
    clr.w   Practice_MaxVitality2.w
    clr.w   Practice_LagFrames.w
    clr.b   Practice_StepPending.w
    clr.l   Practice_SlowCounter.w          /* also overlay row and held presses */
    clr.b   Practice_PendingForm.w
    rts

/* Restart the current practice stage from its chosen start point. */
Practice_Restart:
    addq.l  #4, sp                  /* return straight from Gameplay_RunFrame */
    move.b  #Sound_StopAll, d0
    jsr     SoundCommandQueue_Enqueue.l
    bclr    #VBlankControl_PausedBit, RuntimeControlFlags.w
    bra.w   Practice_Launch

/* ==============================================================================
 * In-game hooks
 * ============================================================================== */

/* Gameplay_RunFrame, before the frame pipeline. */
Practice_GameplayFrame:
    tst.b   Practice_Active.w
    beq.s   9f
    tst.b   Practice_StepPending.w
    beq.s   2f
    /* The previous frame was a single step: pause again. */
    clr.b   Practice_StepPending.w
    bset    #VBlankControl_PausedBit, RuntimeControlFlags.w
2:  tst.b   RuntimeControlFlags.w
    bpl.s   1f
    /* Paused: A+B+C restarts, B+C (without A) returns to the menu, and C alone
     * runs this one frame unpaused. */
    move.b  Controller1_Held.w, d0
    or.b    Controller2_Held.w, d0
    andi.b  #PadButton_AMask|PadButton_BMask|PadButton_CMask, d0
    cmpi.b  #PadButton_AMask|PadButton_BMask|PadButton_CMask, d0
    beq.s   Practice_Restart
    cmpi.b  #PadButton_BMask|PadButton_CMask, d0
    beq.w   Practice_QuitToMenu
    cmpi.b  #PadButton_CMask, d0
    bne.s   9f
    move.b  Controller1_Pressed.w, d0
    or.b    Controller2_Pressed.w, d0
    btst    #PadButton_CBit, d0
    beq.s   9f
    bclr    #VBlankControl_PausedBit, RuntimeControlFlags.w
    move.b  #1, Practice_StepPending.w
1:  bsr.s   Practice_KeepVitality
    bsr.w   Practice_ForceSevenForceForm
    bra.w   Practice_ForceDiceEncounter
9:  rts

/* Infinite vitality: remember each player's vitality when the stage starts and
 * restore it every frame. */
Practice_KeepVitality:
    tst.b   Practice_Settings+Row_Vitality.w
    beq.s   9f
    lea.l   Player1Vitality.w, a0
    lea.l   Practice_MaxVitality1.w, a1
    bsr.s   1f
    lea.l   Player2Vitality.w, a0
    lea.l   Practice_MaxVitality2.w, a1
1:  move.w  (a0), d0
    ble.s   9f                      /* not playing, or already down */
    tst.w   (a1)
    bne.s   2f
    move.w  d0, (a1)
2:  move.w  (a1), (a0)
9:  rts

/* ==============================================================================
 * Boss starts: run after StageLoader_DispatchSelectedStage, with the display
 * off, before the HUD and players are finalized. Each one moves the freshly
 * loaded stage to the state the real game has just before that boss: camera,
 * script steps, placement-list cursor and the objects already in play (values
 * taken from RAM dumps of MAME runs of the real stage), then rebuilds the
 * plane maps for the new camera. The setup number stays set for the whole
 * practice game, so CONTINUE after a game over lands on the same boss.
 * ============================================================================== */
    .equ Setup_PapayaDance, 1
    .equ Setup_PinkyRoader, 2
    .equ Setup_SevenForce, 3        /* 3..9: Soldier, Tiger, Crab, Blaster, Tails, Urchin, Eagle */
    .equ Setup_SwappingReg, 10
    .equ Setup_SmashDaisaku, 11
    .equ Setup_Stage5Middle, 12
    .equ Setup_Stage5Smash, 13
    .equ Setup_GuardDevice, 14
    .equ Setup_PinkLobster, 15
    .equ Setup_Orange, 16
    .equ Setup_BlackFly, 17
    .equ Setup_Green, 18

Practice_AfterStageLoad:
    tst.b   Practice_Active.w
    beq.s   9f
    moveq   #0, d0
    move.b  Practice_PendingSetup.w, d0
    beq.s   9f
    /* Kept, so CONTINUE after a game over returns to the same boss. */
    move.w  d0, d1                     /* setups may read their number */
    add.w   d0, d0
    add.w   d0, d0
    lea.l   Practice_SetupTable-4(pc), a0
    movea.l (a0, d0.w), a0
    jmp     (a0)
9:  rts
Practice_SetupTable:
    .4byte  Practice_SetupPapayaDance
    .4byte  Practice_SetupPinkyRoader
    .rept 7
    .4byte  Practice_SetupSevenForce
    .endr
    .4byte  Practice_SetupSwappingReg
    .4byte  Practice_SetupSmashDaisaku
    .4byte  Practice_SetupStage5Middle
    .4byte  Practice_SetupStage5Smash
    .4byte  Practice_SetupGuardDevice
    .4byte  Practice_SetupPinkLobster
    .4byte  Practice_SetupOrange
    .4byte  Practice_SetupBlackFly
    .4byte  Practice_SetupGreen

/* D0.l/D1.l = Plane A camera X/Y (16.16): set scene and map cameras, then
 * rebuild both plane maps around them. */
Practice_MoveCamera:
    move.l  d0, SceneCamera_PlaneA_X.w
    move.l  d0, MapCamera_PlaneA_X.w
    move.l  d1, SceneCamera_PlaneA_Y.w
    move.l  d1, MapCamera_PlaneA_Y.w
Practice_RebuildMaps:
    jsr     SceneMap_InitializeForeground.l
    jmp     SceneMap_InitializeBackground.l

/* Ancient Ruins, opening loader: just past the first event, walking up to
 * Papaya Dance (the real game is at step $08 with camera X $5B4). */
Practice_SetupPapayaDance:
    move.w  #0x08, ScenePrimarySequenceStep.w
    move.l  #AncientRuinsPrimaryObjectPlacementList+12*4, ObjectPlacementListCursor.w
    move.l  #0x026D4000, SceneCamera_PlaneB_X.w   /* Plane B scrolls at 1/4 */
    move.l  #0x05B40000, d0
    move.l  #0x07000000, d1
    bra.w   Practice_MoveCamera

/* Ancient Ruins, Bravoo Man loader: after the warp and the wave, the camera
 * falls to the forest floor and walks up to Pinky Roader (step $48). */
Practice_SetupPinkyRoader:
    lea.l   AncientRuins_WarpedAreaResourceCommands, a0
    jsr     ImmediateCommandInterpreter_Run.l
    jsr     CollisionAttributes_ResetSceneOverrides.l
    jsr     ActivePlayerRecords_EnableCameraLinkAndDisableAlternateSurface.l
    clr.b   SceneEventFlags.w
    clr.w   PlaneA_ScrollControlFlags.w    /* both planes follow the camera again */
    move.l  #0x15090000, SceneCamera_PlaneB_X.w
    move.w  #0x48, ScenePrimarySequenceStep.w
    move.w  #0x18, SceneSecondarySequenceStep.w
    move.l  #AncientRuinsPrimaryObjectPlacementList+(13+5+4)*4, ObjectPlacementListCursor.w
    move.l  #0x19240000, d0
    move.l  #0x07000000, d1
    bra.w   Practice_MoveCamera

/* D0.l/D1.l = Plane A scene camera X/Y; the map camera trails X by $40, as
 * the Flying Battleship's horizontal section keeps it. */
Practice_MoveCameraTrailing:
    move.l  d0, SceneCamera_PlaneA_X.w
    subi.l  #0x400000, d0
    move.l  d0, MapCamera_PlaneA_X.w
    move.l  d1, SceneCamera_PlaneA_Y.w
    move.l  d1, MapCamera_PlaneA_Y.w
    bra.w   Practice_RebuildMaps

/* Flying Battleship, spin-carrier loader, shared by both later starts: no
 * spin carrier, and the horizontal section's tiles in place (step $28 streams
 * them in when the real game reaches camera X $1340). */
Practice_SetupBattleshipHorizontal:
    clr.w   AuxiliaryObjectRecord.w
    lea.l   FlyingBattleship_HorizontalTransitionResourceCommands, a0
    jmp     ImmediateCommandInterpreter_Run.l

/* Swapping Reg: the real game stops at camera X $1340 (step $2C) and the
 * spin carrier's leftover trigger installs Swapping Reg in C980. */
Practice_SetupSwappingReg:
    bsr.w   Practice_SetupBattleshipHorizontal
    move.w  #ObjectSelector_SwappingReg, FixedRecordC980.w
    bset    #1, (SceneWorkspace8000+0x80).w      /* the trigger's hand-off latch */
    move.b  #0x80, SceneEventFlags.w             /* the encounter owns the scene */
    move.w  #0x2C, ScenePrimarySequenceStep.w
    move.l  #FlyingBattleshipObjectPlacementList+8*4, ObjectPlacementListCursor.w
    move.l  #0x13400000, d0
    move.l  #0x021F0000, d1
    bra.w   Practice_MoveCameraTrailing

/* Smash Daisaku, then Colonel Orange: at camera X $1540 (step $34) the real
 * game installs the finale controller in A800 and scrolls on to $1680. */
Practice_SetupSmashDaisaku:
    bsr.w   Practice_SetupBattleshipHorizontal
    move.w  #ObjectSelector_FlyingBattleshipFinale, AuxiliaryObjectRecord.w
    move.w  #0x34, ScenePrimarySequenceStep.w
    move.l  #FlyingBattleshipObjectPlacementList+10*4, ObjectPlacementListCursor.w
    move.l  #0x20000, d0
    move.l  d0, SceneCamera_PlaneA_VelocityX.w
    move.l  d0, MapCamera_PlaneA_VelocityX.w
    move.l  #0x15400000, d0
    move.l  #0x02130000, d1
    bra.w   Practice_MoveCameraTrailing

/* Stage 5: the original keeps an alternate loader for the area that starts
 * at camera X $1500 but never calls it (the stage always opens at the start).
 * It resets the placement cursor to the list head, so move the cursor to
 * where the real game is when it gets there. */
Practice_SetupStage5Middle:
    jsr     Stage5_LoadAlternateEntry.l
    move.l  #Stage5ObjectPlacementList+44*4, ObjectPlacementListCursor.w
    /* The enemy spawner placed at X $1160 is still running at $1500. */
    move.w  #ObjectSelector_PlacementSpawnCycleController, AuxiliaryObjectRecord.w
    move.w  #PlacementSpawnCycleProfile_Stage5Late, (AuxiliaryObjectRecord+recObjectParameter).w
    rts

/* Smash Daisaku: the real game stops at camera X $1780 (step $34) and the
 * encounter there puts Smash Daisaku in A800. */
Practice_SetupStage5Smash:
    jsr     Stage5_LoadAlternateEntry.l
    move.l  #Stage5ObjectPlacementList+52*4, ObjectPlacementListCursor.w
    move.w  #ObjectSelector_SmashDaisaku, AuxiliaryObjectRecord.w
    move.b  #0x80, SceneEventFlags.w
    move.w  #0x34, ScenePrimarySequenceStep.w
    move.l  #0x17818000, SceneCamera_PlaneA_X.w
    move.l  #0x17800000, MapCamera_PlaneA_X.w
    bra.w   Practice_RebuildMaps

/* Space stage, ground section: walking off the right edge fades out and
 * loads the late sequence (step $38). Run that loader now instead; it ends
 * at step $3C with the Guard Device controller in C980. */
Practice_SetupGuardDevice:
    move.w  #0x38, ScenePrimarySequenceStep.w
    jmp     Spaceflight_LoadLateSequence.l

/* Final stage boss rush. Each start reproduces the state the real game is in
 * just before that boss's camera threshold: camera, primary step and encounter
 * phase (C980), the poses of the Empire members watching along the bottom
 * (Actor0..2 and the A800 anchor), the tiles earlier fights streamed in, and
 * the hazards those fights left behind. */

/* What encounter phase 0 does, minus its opening hazards: the watching
 * members and the A800 anchor in their opening poses. Then retire Actor3 (the
 * Duck Battalion's partner, gone once Duck is beaten) and the hazard pool
 * after it (CB60..CDA0). */
Practice_FinalInitScene:
    jsr     FinalStageEncounterSequence_InitializeRecordPools.l
    jsr     FinalStageSceneRecords_ApplyVariantA.l
    movea.w #FinalStageSceneRecords_Actor3, a0
    moveq   #7, d0
1:  clr.w   recType(a0)
    lea     ObjectRecordSize(a0), a0
    dbra    d0, 1b
    rts

/* D0.w = camera X (Y is always $200 here), D1.w = primary step, D2.w =
 * encounter phase. */
Practice_FinalWarp:
    move.w  d1, ScenePrimarySequenceStep.w
    move.w  d2, (FixedRecordC980+recState).w
    swap    d0
    clr.w   d0
    move.l  #0x2000000, d1
    bra.w   Practice_MoveCamera

/* A1 = spawn list: spawn every row, as the encounter sequence does. */
Practice_FinalSpawnList:
    moveq   #0x7F, d7
    jmp     CommandSpawnList_Apply.l

/* Pink Lobster: after the shaft climb the real game is at step $10, camera
 * $8C4, waiting for X $A60; Duck's defeat has streamed in the next tiles. */
Practice_SetupPinkLobster:
    bsr.w   Practice_FinalInitScene
    lea     CommandStream_OpeningTiles.l, a0
    jsr     ImmediateCommandInterpreter_Run.l
    move.w  #2, (AuxiliaryObjectRecord+recState).w
    move.w  #0x1A0, d0                     /* on the ledge the climb ends on */
    move.w  #0xB8, d1
    moveq   #0, d2
    jsr     PlayerSelect_PlaceActivePlayerRecords.l
    move.w  #0x8C4, d0
    move.w  #0x10, d1
    move.w  #0x10, d2
    bra.w   Practice_FinalWarp

/* Orange: Pink Lobster just beaten at camera $AD0 (step $18), waiting for
 * X $F50, with the hazards of the mid encounter spawned. */
Practice_SetupOrange:
    bsr.w   Practice_FinalInitScene
    lea     CommandStream_OpeningTiles.l, a0
    jsr     ImmediateCommandInterpreter_Run.l
    move.w  #0x2E, (FinalStageSceneRecords_Actor0+recState).w
    move.w  #0x0A, (FinalStageSceneRecords_Actor1+recState).w
    move.w  #0x16, (AuxiliaryObjectRecord+recState).w
    move.w  #0x100, (AuxiliaryObjectRecord+recObjectParameter).w
    move.w  #0xAD0, d0
    move.w  #0x18, d1
    move.w  #0x18, d2
    bsr.w   Practice_FinalWarp
    movea.l #CommandSpawnList_MidEncounter, a1
    bra.w   Practice_FinalSpawnList

/* Black Fly: Orange just beaten at camera $1000 (step $20), waiting for
 * X $1280, with the late encounter's tiles and hazards in place. */
Practice_SetupBlackFly:
    bsr.w   Practice_FinalInitScene
    lea     CommandStream_LateEncounterTiles.l, a0
    jsr     ImmediateCommandInterpreter_Run.l
    move.w  #0x34, (FinalStageSceneRecords_Actor0+recState).w
    move.w  #0x0A, (FinalStageSceneRecords_Actor1+recState).w
    move.w  #0x14, (FinalStageSceneRecords_Actor2+recState).w
    move.w  #0x100, (FinalStageSceneRecords_Actor2+recObjectParameter).w
    clr.w   AuxiliaryObjectRecord.w
    move.w  #0x1000, d0
    move.w  #0x20, d1
    move.w  #0x22, d2
    bsr.w   Practice_FinalWarp
    movea.l #CommandSpawnList_LateEncounter, a1
    bra.w   Practice_FinalSpawnList

/* Green: Black Fly just beaten at camera $1300 (step $2C), waiting for
 * X $13F0. Black Fly's arena tiles are loaded, its solid backdrop stays, and
 * the linked combat controller holds the encounter slot. */
Practice_SetupGreen:
    bsr.w   Practice_FinalInitScene
    lea     CommandStream_LateEncounterTiles.l, a0
    jsr     ImmediateCommandInterpreter_Run.l
    lea     CommandStream_ArenaBackdropTiles.l, a0
    jsr     ImmediateCommandInterpreter_Run.l
    lea     CommandStream_BackdropTiles.l, a0
    jsr     ImmediateCommandInterpreter_Run.l
    move.w  #0x08, (FinalStageSceneRecords_Actor0+recState).w
    clr.w   FinalStageSceneRecords_Actor1.w
    clr.w   FinalStageSceneRecords_Actor2.w
    clr.w   AuxiliaryObjectRecord.w
    /* The backdrop as ActivateArenaBackdrop and CompleteBackdrop leave it. */
    movea.w #FinalStageSceneRecords_BackdropContact, a0
    move.w  #ObjectSelector_PassiveDisplayRecord, recType(a0)
    move.w  #RecControl_CameraLinked|1<<RecRenderPosition_SuppressShakeBit, recRenderState(a0)
    move.b  #(1<<CollisionList5Bit), recCollisionMembership(a0)
    move.b  #SolidFace_AllFacesFullResponse, recSolidSideMask(a0)
    move.l  #RecBounds(-32, 2, -96, 96), recSecondaryBoundsLocalTop(a0)
    move.w  #0x120, recScreenX(a0)
    move.w  #0x140, recScreenY(a0)
    move.w  #ObjectSelector_LinkedCombatController, FinalStageSceneRecords_Encounter.w
    move.w  #0x1300, d0
    move.w  #0x2C, d1
    move.w  #0x2E, d2
    bra.w   Practice_FinalWarp

/* Underground Mine, Seven Force checkpoint: remember which form to fight.
 * D1 = setup number; form 1 = Soldier Force only, 2..7 = the other six. */
Practice_SetupSevenForce:
    subq.b  #Setup_SevenForce-1, d1
    move.b  d1, Practice_PendingForm.w
    rts

/* Seven Force always opens with Soldier Force, then alternates between the
 * horizontal pool (Tiger, Crab, Blaster) and the vertical pool (Tails, Urchin,
 * Eagle), each in a shuffled order. As soon as Soldier Force is fighting
 * (phases $64..$8C), a form start leaves one more form in the fight, points
 * that pool's shuffle at a row that starts with the chosen form, picks the
 * pool with route bit 1, and knocks Soldier Force out. The game's own defeat
 * sequence then brings in the chosen form; its defeat ends the stage. The
 * Soldier Force start only drops the remaining-form count to zero. */
Practice_ForceSevenForceForm:
    moveq   #0, d0
    move.b  Practice_PendingForm.w, d0
    beq.s   9f
    cmpi.w  #ObjectSelector_SevenForce, FixedRecordC980.w
    bne.s   9f
    move.w  (FixedRecordC980+recState).w, d1
    cmpi.w  #SevenForce_Phase_ChaseTween, d1
    blo.s   9f
    cmpi.w  #SevenForce_Phase_TailsFormSetup, d1
    bhs.s   9f
    clr.b   Practice_PendingForm.w
    subq.w  #1, d0
    bne.s   1f
    clr.w   SevenForce_SceneSpawnCount.w   /* Soldier Force is the only form */
9:  rts
1:  move.w  #1, SevenForce_SceneSpawnCount.w
    subq.w  #1, d0                          /* 0..2 horizontal, 3..5 vertical */
    cmpi.w  #3, d0
    bhs.s   2f
    lsl.w   #3, d0                          /* rows 0, 2 and 4 start with forms 0, 1, 2 */
    move.w  d0, SevenForce_SceneRandomPhase.w
    clr.w   SevenForce_SceneSetupScratchLow.w
    bset    #1, UndergroundMine_RouteModeLowByte.w   /* next form: horizontal pool */
    bra.s   3f
2:  subq.w  #3, d0
    lsl.w   #3, d0
    move.w  d0, SevenForce_ScenePhaseOffset.w
    clr.w   SevenForce_SceneSetupScratchHigh.w
    bclr    #1, UndergroundMine_RouteModeLowByte.w   /* next form: vertical pool */
3:  move.w  #-1, (FixedRecordC980+recVitality).w
    rts

/* A Dice Palace start that names an encounter: once the fresh board is waiting
 * for a roll (phase $0C), jump straight to that encounter's transition ($34). */
Practice_ForceDiceEncounter:
    moveq   #0, d0
    move.b  Practice_PendingEncounter.w, d0
    beq.s   9f
    cmpi.w  #ObjectSelector_DicePalaceBoardController, FixedRecordC980.w
    bne.s   9f
    cmpi.w  #DicePalaceBoard_Phase_WaitForDieRoll, (FixedRecordC980+dicePalaceBoardPhase).w
    bne.s   9f
    move.w  d0, (FixedRecordC980+dicePalaceEncounterIndex).w
    move.w  #DicePalaceBoard_Phase_PrepareEncounterEntry, (FixedRecordC980+dicePalaceBoardPhase).w
    /* A real landing follows a die hit, which picks the active player, and
     * arms both players' encounter latch. Player 1 always takes the turn. */
    move.w  #DicePalacePlayer1Record, DicePalaceActivePlayerRecord.w
    move.w  #DicePalacePlayer1MarkerRecord, DicePalaceActiveMarkerRecord.w
    bset    #PlayerEncounterTransitionLatchBit, Player1EncounterTransitionField.w
    bset    #PlayerEncounterTransitionLatchBit, Player2EncounterTransitionField.w
    clr.b   Practice_PendingEncounter.w
9:  rts

Practice_QuitToMenu:
    addq.l  #4, sp                  /* return straight from Gameplay_RunFrame */
    move.b  #Sound_StopAll, d0
    jsr     SoundCommandQueue_Enqueue.l
    bclr    #VBlankControl_PausedBit, RuntimeControlFlags.w
    bra.s   Practice_ReturnToMenu
/* Gameplay_CommitStageCompletion: a practice game returns to the menu. */
Practice_CommitStageCompletion:
    tst.b   Practice_Active.w
    bne.s   Practice_ReturnToMenu
    move.w  #GameState_StageComplete, GameStateTableOffset.w
    clr.w   GameStateSubstate.w
    rts
Practice_ReturnToMenu:
    clr.b   Practice_Active.w
    bclr    #VDP_Mode2_DisplayEnabledBit, VdpRegisterCache_Mode2Value.w
    clr.b   DisplayUpdatesEnabled.w
    move.w  #GameState_Practice, GameStateTableOffset.w
    clr.w   GameStateSubstate.w
    rts

/* ==============================================================================
 * Recording and replay
 *
 * The recording is every controller sample from START GAME to the game's end:
 * VBlankInterrupt polls the pads once per full update, right before the game
 * logic runs, and Practice_MoviePoll then stores that sample (RECORD) or
 * replaces it with the recorded one (PLAY). Lag VBlanks neither poll nor run
 * the game, so samples and game updates stay paired, pauses, single steps and
 * slow motion included. A sample is both pads' held buttons (after the CONFIG
 * remap) plus X/Y/Z/MODE; pressed and released edges are derived from the
 * previous sample, as ControllerPort_ReadButtons does.
 *
 * The game follows from its state at START GAME, so that state is stored with
 * the samples and restored by PLAY: the menu rows STAGE..HITBOXES, the SHOT
 * CHANGE / 6 BUTTON settings, the RNG and both frame counters. PLAY needs a
 * recording from the same ROM (the header checksum is compared).
 *
 * SRAM (odd bytes; byte n at $200001+2n): bytes 0..31 are the settings save
 * (extra/save), the recording header starts at byte 32 and its runs at byte 64,
 * up to byte 32767. Header: "R" "P" version, end offset (2), the state list
 * below (22), ROM checksum (2). The header's "R" is cleared when recording
 * starts and written last, so an unfinished recording (reset, power-off) is
 * never played. A run is: length (1..255 samples), pad 1, pad 2, X/Y/Z/MODE.
 * When SRAM is full the recording stops there and the game goes on.
 * In PLAY, START on either pad stops the replay and hands the game to the
 * pads, as does the end of the recording.
 * ============================================================================== */
    .equ Sram_Control, 0xA130F1                    /* bit 0: map SRAM at $200000 */
    .equ Movie_Header, 0x200001+2*32
    .equ Movie_Runs, 0x200001+2*64
    .equ Movie_RunBytes, 32768-64
    .equ Movie_Version, 1
    .equ MovieHeader_End, 3                        /* header byte offsets */
    .equ MovieHeader_State, 5
    .equ MovieHeader_Checksum, 27
    .equ MovieMode_Off, 0
    .equ MovieMode_Record, 1
    .equ MovieMode_Play, 2
    .equ Rom_Checksum, 0x18E

/* RAM saved with a recording: address word, byte count word; 0 ends. */
Practice_MovieState:
    .2byte  Practice_Settings, Row_Replay
    .2byte  ExtraControls_Ram, 2
    .2byte  RandomState, 4
    .2byte  GameStateFrameCounter, 2
    .2byte  SceneFrameCounter, 2
    .2byte  0

/* START GAME: set up RECORD or PLAY. D0.l = 0 to start the game; nonzero
 * (NZ) refuses: PLAY without a finished recording of this ROM. */
Practice_MovieBegin:
    clr.b   Movie_Mode.w
    moveq   #0, d0
    move.b  Practice_Settings+Row_Replay.w, d0
    beq.w   9f
    move.b  #1, Sram_Control.l
    lea.l   Movie_Header.l, a1
    cmpi.b  #MovieMode_Record, d0
    bne.s   Practice_MovieBeginPlay
    move.b  #0, (a1)                        /* invalid until finished */
    moveq   #0, d2
    bsr.w   Practice_MovieCopyState
    move.b  (Rom_Checksum).w, (a1)
    move.b  (Rom_Checksum+1).w, 2(a1)
    move.b  #0, Sram_Control.l
    move.b  #MovieMode_Record, Movie_Mode.w
    bra.s   Practice_MovieStartSamples
Practice_MovieBeginPlay:
    cmpi.b  #'R', (a1)
    bne.w   8f
    cmpi.b  #'P', 2(a1)
    bne.w   8f
    cmpi.b  #Movie_Version, 4(a1)
    bne.w   8f
    move.b  2*MovieHeader_Checksum(a1), d0
    lsl.w   #8, d0
    move.b  2*MovieHeader_Checksum+2(a1), d0
    cmp.w   (Rom_Checksum).w, d0
    bne.w   8f
    moveq   #0, d0
    move.b  2*MovieHeader_End(a1), d0
    lsl.w   #8, d0
    move.b  2*MovieHeader_End+2(a1), d0
    move.w  d0, Movie_End.w
    moveq   #1, d2
    bsr.w   Practice_MovieCopyState
    move.b  #0, Sram_Control.l
    bsr.w   Practice_ClampSettings
    andi.b  #1, ExtraControls_Ram.w
    andi.b  #1, ExtraControls_Ram+1.w
    move.b  #MovieMode_Play, Movie_Mode.w
/* Both modes start from an all-released pad state, so the first sample's
 * edges are the same in RECORD and PLAY. */
Practice_MovieStartSamples:
    clr.w   Movie_Cursor.w
    clr.b   Movie_RunLength.w
    move.b  Controller1_Held.w, d0
    or.b    Controller2_Held.w, d0
    move.b  d0, Movie_PrevPhysical.w
    clr.l   Movie_Previous.w
    clr.w   Controller1_Held.w              /* and Controller2_Held */
    clr.l   Controller1_Pressed.w           /* both pads' pressed and released */
    clr.l   ExtraControls_Ram+2.w           /* X/Y/Z/MODE held and pressed */
    moveq   #0, d0
9:  rts
8:  move.b  #0, Sram_Control.l
    moveq   #1, d0
    rts

/* A1 -> recording header, SRAM mapped. Copy the Practice_MovieState RAM to
 * the header (D2 = 0) or back from it (D2 = 1). Leaves A1 after the state. */
Practice_MovieCopyState:
    lea.l   2*MovieHeader_State(a1), a1
    lea.l   Practice_MovieState(pc), a3
1:  move.w  (a3)+, d1
    beq.s   9f
    movea.w d1, a0
    move.w  (a3)+, d1
    subq.w  #1, d1
2:  tst.b   d2
    bne.s   3f
    move.b  (a0)+, (a1)
    bra.s   4f
3:  move.b  (a1), (a0)+
4:  addq.l  #2, a1
    dbra    d1, 2b
    bra.s   1b
9:  rts

/* VBlankInterrupt, right after the pads are polled. */
Practice_MoviePoll:
    move.b  Movie_Mode.w, d0
    beq.s   9f
    /* The game ends when the state leaves the fade to the game, stage entry,
     * gameplay, game over/continue and stage complete. */
    move.w  GameStateTableOffset.w, d1
    cmpi.w  #GameState_Practice, d1
    bne.s   1f
    cmpi.w  #Phase_FadeToGame, GameStateSubstate.w
    beq.s   2f
    bra.s   Practice_MovieEnd
1:  cmpi.w  #GameState_StageEntry, d1
    blo.s   Practice_MovieEnd
    cmpi.w  #GameState_StageComplete, d1
    bhi.s   Practice_MovieEnd
2:  cmpi.b  #MovieMode_Record, d0
    beq.s   Practice_MovieRecord
    bra.w   Practice_MoviePlay
9:  rts

Practice_MovieEnd:
    cmpi.b  #MovieMode_Record, Movie_Mode.w
    bne.w   Practice_MovieStop
    tst.b   Movie_RunLength.w
    beq.w   Practice_MovieFinish
    bsr.w   Practice_MovieFlush
    tst.b   Movie_Mode.w
    bne.w   Practice_MovieFinish
    rts

/* RECORD: extend the current run or write it and start a new one. */
Practice_MovieRecord:
    move.b  Controller1_Held.w, d1
    move.b  Controller2_Held.w, d2
    move.b  ExtraControls_Ram+3.w, d3       /* X/Y/Z/MODE: pad 2 high, pad 1 low */
    lsl.b   #4, d3
    or.b    ExtraControls_Ram+2.w, d3
    lea.l   Movie_Sample.w, a0
    move.b  Movie_RunLength.w, d0
    beq.s   2f
    cmp.b   (a0), d1
    bne.s   1f
    cmp.b   1(a0), d2
    bne.s   1f
    cmp.b   2(a0), d3
    bne.s   1f
    addq.b  #1, d0
    bcs.s   1f                              /* 255 samples: start a new run */
    move.b  d0, Movie_RunLength.w
    rts
1:  bsr.s   Practice_MovieFlush
    tst.b   Movie_Mode.w
    beq.s   9f                              /* SRAM full */
2:  move.b  d1, (a0)+
    move.b  d2, (a0)+
    move.b  d3, (a0)
    move.b  #1, Movie_RunLength.w
9:  rts

/* Write the current run; with no room left, finish the recording instead.
 * Keeps D1-D3/A0. */
Practice_MovieFlush:
    moveq   #0, d0
    move.w  Movie_Cursor.w, d0
    cmpi.w  #Movie_RunBytes-4, d0
    bhi.s   Practice_MovieFinish
    addq.w  #4, Movie_Cursor.w
    lea.l   Movie_Runs.l, a1
    adda.l  d0, a1
    adda.l  d0, a1
    move.b  #1, Sram_Control.l
    move.b  Movie_RunLength.w, (a1)
    move.b  Movie_Sample.w, 2(a1)
    move.b  Movie_Sample+1.w, 4(a1)
    move.b  Movie_Sample+2.w, 6(a1)
    move.b  #0, Sram_Control.l
    rts

/* Write the end offset and the header's "RP" + version: the recording is valid. */
Practice_MovieFinish:
    move.b  #1, Sram_Control.l
    lea.l   Movie_Header.l, a1
    move.w  Movie_Cursor.w, d0
    move.b  d0, 2*MovieHeader_End+2(a1)
    lsr.w   #8, d0
    move.b  d0, 2*MovieHeader_End(a1)
    move.b  #Movie_Version, 4(a1)
    move.b  #'P', 2(a1)
    move.b  #'R', (a1)
    move.b  #0, Sram_Control.l
Practice_MovieStop:
    clr.b   Movie_Mode.w
    rts

/* PLAY: publish the recorded sample in place of the polled one. */
Practice_MoviePlay:
    move.b  Controller1_Held.w, d1          /* the pads, as just polled */
    or.b    Controller2_Held.w, d1
    move.b  Movie_PrevPhysical.w, d2
    move.b  d1, Movie_PrevPhysical.w
    not.b   d2
    and.b   d2, d1
    btst    #PadButton_StartBit, d1
    bne.s   Practice_MovieStop              /* START: the pads take over */
    move.b  Movie_RunLength.w, d0
    bne.s   2f
    moveq   #0, d0
    move.w  Movie_Cursor.w, d0
    cmp.w   Movie_End.w, d0
    bhs.s   Practice_MovieStop              /* the recording is over */
    addq.w  #4, Movie_Cursor.w
    lea.l   Movie_Runs.l, a1
    adda.l  d0, a1
    adda.l  d0, a1
    move.b  #1, Sram_Control.l
    move.b  (a1), d0
    move.b  2(a1), Movie_Sample.w
    move.b  4(a1), Movie_Sample+1.w
    move.b  6(a1), Movie_Sample+2.w
    move.b  #0, Sram_Control.l
2:  subq.b  #1, d0
    move.b  d0, Movie_RunLength.w
    lea.l   Movie_Sample.w, a0
    lea.l   Movie_Previous.w, a2
    lea.l   Controller1_Held.w, a1
    bsr.s   Practice_MoviePublishPad
    lea.l   Controller2_Held.w, a1
    bsr.s   Practice_MoviePublishPad
    move.b  (a0), d0                        /* X/Y/Z/MODE */
    move.b  (a2), d1
    move.b  d0, (a2)
    not.b   d1
    and.b   d0, d1                          /* pressed */
    move.b  d0, d2
    andi.b  #0x0F, d2
    move.b  d2, ExtraControls_Ram+2.w
    lsr.b   #4, d0
    move.b  d0, ExtraControls_Ram+3.w
    move.b  d1, d2
    andi.b  #0x0F, d2
    move.b  d2, ExtraControls_Ram+4.w
    lsr.b   #4, d1
    move.b  d1, ExtraControls_Ram+5.w
    rts

/* A0 -> recorded held byte, A2 -> last published one, A1 = ControllerN_Held:
 * store held, pressed and released as the poll does. Advances A0 and A2. */
Practice_MoviePublishPad:
    move.b  (a0)+, d0
    move.b  (a2), d1
    move.b  d0, (a2)+
    move.b  d0, (a1)
    move.b  d1, d2
    eor.b   d0, d2
    and.b   d2, d1
    move.b  d1, ControllerSample_Released(a1)
    and.b   d2, d0
    move.b  d0, ControllerSample_Pressed(a1)
    rts

/* ==============================================================================
 * Debug displays
 * ============================================================================== */

    .equ CpuMeter_Color, 0x0E0E                    /* magenta */
    .equ Hitbox_Tile, 0x79C                        /* VRAM $F380: past the 224-line H-scroll table */
    .equ Overlay_Attr, 0xE700                      /* priority, HUD palette 3, font tile $7xx */
    .equ Overlay_FirstRow, 3                       /* Window rows 0..2 are the HUD */
    .equ Overlay_Width, 40

/* VBlank full update: replaces the call of GameState_RunVBlankHandler. */
Practice_RunGameState:
    tst.b   Practice_Active.w
    beq.w   Practice_RunStateOnly
    cmpi.w  #GameState_Gameplay, GameStateTableOffset.w
    beq.s   0f
    /* Stage loading overruns frames too: count lag from gameplay only. */
    pea.l   Practice_ClearLagFrames(pc)
    bra.s   3f
0:  /* Slow motion: run the game state on one VBlank in 2 or 4, keeping the
     * presses of the skipped VBlanks for the frame that runs. */
    moveq   #0, d0
    move.b  Practice_Settings+Row_Speed.w, d0
    beq.s   2f
    tst.b   RuntimeControlFlags.w
    bmi.s   2f
    lea.l   Practice_SpeedMasks(pc), a0
    move.b  -1(a0, d0.w), d0
    addq.b  #1, Practice_SlowCounter.w
    and.b   Practice_SlowCounter.w, d0
    beq.s   1f
    move.b  Controller1_Pressed.w, d0
    or.b    d0, Practice_HeldPressed1.w
    move.b  Controller2_Pressed.w, d0
    or.b    d0, Practice_HeldPressed2.w
    rts
1:  move.b  Practice_HeldPressed1.w, d0
    or.b    d0, Controller1_Pressed.w
    move.b  Practice_HeldPressed2.w, d0
    or.b    d0, Controller2_Pressed.w
    clr.w   Practice_HeldPressed1.w
2:  tst.b   Practice_Settings+Row_Info.w
    beq.s   3f
    bsr.w   Practice_UpdateOverlay
3:  tst.b   Practice_Settings+Row_CpuMeter.w
    beq.w   Practice_RunStateOnly
    move.w  #CpuMeter_Color, d1
    bsr.s   Practice_SetBackdropColor
    jsr     GameState_RunVBlankHandler.l
    moveq   #0, d0
    move.b  VdpRegisterCache_BackdropValue.w, d0
    andi.w  #0x3F, d0
    add.w   d0, d0
    lea.l   CurrentPaletteBuffer.w, a0
    move.w  (a0, d0.w), d1
/* D1.w: color for the CRAM entry the backdrop register selects. */
Practice_SetBackdropColor:
    moveq   #0, d0
    move.b  VdpRegisterCache_BackdropValue.w, d0
    andi.w  #0x3F, d0
    add.w   d0, d0
    swap    d0
    ori.l   #0xC0000000, d0                 /* CRAM write */
    move.w  sr, -(sp)
    move.w  #0x2700, sr                     /* no H-Int between the two port writes */
    move.l  d0, VDP_Control.l
    move.w  d1, VDP_Data.l
    move.w  (sp)+, sr
    rts
Practice_RunStateOnly:
    jmp     GameState_RunVBlankHandler.l
Practice_ClearLagFrames:
    clr.w   Practice_LagFrames.w
    rts
Practice_SpeedMasks:
    .byte   1, 3

/* Two Window rows under the HUD, one rewritten per frame. */
Practice_UpdateOverlay:
    cmpi.b  #3, VdpRegisterCache_WindowVPosValue.w
    bne.s   1f
    move.b  #Overlay_FirstRow+2, VdpRegisterCache_WindowVPosValue.w
1:  movem.l d2-d7/a2-a4, -(sp)
    lea.l   -(4+Overlay_Width+2)(sp), sp
    movea.l sp, a2
    eori.b  #1, Practice_OverlayRow.w
    moveq   #0, d0
    move.b  Practice_OverlayRow.w, d0
    move.w  d0, d1
    lsl.w   #7, d1                          /* Window rows are 64 cells */
    add.w   #GameVram_Window+Overlay_FirstRow*128, d1
    move.w  d1, d0
    bsr.w   Practice_VramWriteCommand
    move.l  d0, (a2)+
    move.b  #0xB4, (a2)+                    /* leading space */
    tst.b   Practice_OverlayRow.w
    bne.s   2f
    /* Row 1: P1 X Y VX VY CAM */
    lea.l   Text_OvX(pc), a0
    move.w  (Player1Record+recScreenX).w, d1
    bsr.w   Practice_OverlayField
    lea.l   Text_OvY(pc), a0
    move.w  (Player1Record+recScreenY).w, d1
    bsr.w   Practice_OverlayField
    lea.l   Text_OvVX(pc), a0
    move.l  (Player1Record+recMotionX).w, d1
    asr.l   #8, d1                          /* 8.8 fixed point */
    bsr.w   Practice_OverlayField
    lea.l   Text_OvVY(pc), a0
    move.l  (Player1Record+recMotionY).w, d1
    asr.l   #8, d1
    bsr.w   Practice_OverlayField
    lea.l   Text_OvCam(pc), a0
    move.w  SceneCamera_PlaneA_X.w, d1
    bsr.w   Practice_OverlayField
    bra.s   3f
    /* Row 2: RANK RNG OBJ SPR LAG */
2:  lea.l   Text_OvRank(pc), a0
    move.w  RunningRankSpeed.w, d1
    moveq   #2, d2
    bsr.w   Practice_OverlayFieldWidth
    lea.l   Text_OvRng(pc), a0
    move.w  RandomState.w, d1
    bsr.w   Practice_OverlayField
    lea.l   Text_OvObj(pc), a0
    move.w  ActiveRecordCount.w, d1
    moveq   #2, d2
    bsr.w   Practice_OverlayFieldWidth
    lea.l   Text_OvSpr(pc), a0
    moveq   #0, d1
    move.b  SpriteRendererEmittedEntryCount.w, d1
    moveq   #2, d2
    bsr.w   Practice_OverlayFieldWidth
    lea.l   Text_OvLag(pc), a0
    move.w  Practice_LagFrames.w, d1
    bsr.s   Practice_OverlayField
3:  movea.l sp, a0                          /* pad the row with spaces */
    lea.l   4+Overlay_Width(a0), a1
4:  cmpa.l  a1, a2
    bhs.s   5f
    move.b  #0xB4, (a2)+
    bra.s   4b
5:  move.b  #0xFF, (a2)+
    move.w  #Overlay_Attr, d0
    jsr     TilemapDmaQueue_AppendUniformStream.l
    lea.l   (4+Overlay_Width+2)(sp), sp
    movem.l (sp)+, d2-d7/a2-a4
    rts

/* Append label A0 (zero-ended font bytes), D1.w as hex (D2.w digits, or 4),
 * and a space at A2. */
Practice_OverlayField:
    moveq   #4, d2
Practice_OverlayFieldWidth:
1:  move.b  (a0)+, d0
    beq.s   2f
    move.b  d0, (a2)+
    bra.s   1b
2:  move.w  d2, d3
    subq.w  #1, d3
    lsl.w   #2, d3
3:  move.w  d1, d0
    lsr.w   d3, d0
    andi.w  #0xF, d0
    addi.b  #PracticeGlyph_0, d0            /* 0..9 then A..F follow on */
    move.b  d0, (a2)+
    subq.w  #4, d3
    bpl.s   3b
    move.b  #0xB4, (a2)+
    rts

/* Sprite build, after the game's own sprites: corner marks on each collision
 * box of the players, the auxiliary record and every active record. Membership
 * bits 7/5/3/1 (even collision lists) use the primary box, bits 6/4/2/0 the
 * secondary box, as ObjectCollision_BuildListsAndBounds computes them. */
Practice_AppendHitboxes:
    tst.b   Practice_Active.w
    beq.s   9f
    tst.b   Practice_Settings+Row_Hitboxes.w
    bne.s   1f
9:  rts
1:  movem.l d0-d7/a0-a6, -(sp)
    bsr.w   Practice_UploadHitboxTile
    moveq   #0, d7
    move.b  SpriteRendererEmittedEntryCount.w, d7
    neg.w   d7
    add.w   #80, d7                         /* free SAT entries */
    ble.s   8f
    move.w  d7, d6
    lsl.w   #3, d6
    addq.w  #2, d6
    suba.w  d6, sp                          /* room for the rows and the end word */
    movea.l sp, a2
    lea.l   Player1Record.w, a5
    bsr.s   Practice_BoxesForRecord
    lea.l   Player2Record.w, a5
    bsr.s   Practice_BoxesForRecord
    lea.l   AuxiliaryObjectRecord.w, a5
    bsr.s   Practice_BoxesForRecord
    /* Enemies before the players' shots, which are many. */
    moveq   #0, d3
    bsr.s   Practice_BoxesForActiveRecords
    moveq   #-1, d3
    bsr.s   Practice_BoxesForActiveRecords
    cmpa.l  sp, a2
    beq.s   4f
    move.w  #SpriteSat_End, (a2)
    movea.l sp, a0
    jsr     SpriteRenderer_AppendRawEntries.l
4:  adda.w  d6, sp
8:  movem.l (sp)+, d0-d7/a0-a6
    rts

/* D3.b 0: records not owned by a player, -1: player-owned ones. */
Practice_BoxesForActiveRecords:
    move.w  ActiveRecordCount.w, d5
    lea.l   ActiveRecordList.w, a4
    bra.s   3f
2:  movea.w (a4)+, a5
    moveq   #0, d0
    move.b  recCollisionPolicy(a5), d0
    andi.b  #0xC0, d0                       /* player-owned bits */
    sne     d0
    cmp.b   d3, d0
    bne.s   3f
    move.w  d3, -(sp)
    bsr.s   Practice_BoxesForRecord
    move.w  (sp)+, d3
3:  dbra    d5, 2b
    rts

/* A5 record; A2 row cursor; D7 rows left. Keeps D5-D6 A4. */
Practice_BoxesForRecord:
    move.b  recCollisionMembership(a5), d0
    beq.s   9f
    move.b  d0, d1
    andi.b  #CollisionPrimaryListMask, d1
    beq.s   1f
    lea.l   recPrimaryBoundsTop(a5), a0
    bsr.s   Practice_BoxCorners
    move.b  recCollisionMembership(a5), d0
1:  andi.b  #CollisionSecondaryListMask, d0
    beq.s   9f
    lea.l   recSecondaryBoundsTop(a5), a0
    bra.s   Practice_BoxCorners
9:  rts

/* A0: top, bottom, left, right words. Four 8x8 corner sprites, flipped. */
Practice_BoxCorners:
    cmpi.w  #4, d7
    blt.s   9f
    subq.w  #4, d7
    move.w  (a0), d2                        /* top */
    move.w  2(a0), d3                       /* bottom */
    subq.w  #7, d3
    move.w  4(a0), d4                       /* left */
    move.w  6(a0), d1                       /* right */
    subq.w  #7, d1
    move.w  #0x8000|Hitbox_Tile, d0         /* priority, palette 0 */
    bsr.s   1f                              /* top left */
    exg     d4, d1
    bset    #11, d0                         /* H flip */
    bsr.s   1f                              /* top right */
    exg     d2, d3
    bset    #12, d0                         /* V flip */
    bsr.s   1f                              /* bottom right */
    exg     d4, d1
    bclr    #11, d0
1:  move.w  d2, (a2)+                       /* Y */
    clr.w   (a2)+                           /* 1x1 cell, front bucket */
    move.w  d0, (a2)+
    move.w  d4, (a2)+                       /* X */
9:  rts

/* One corner tile: an L of color 15 along its top and left edges. */
Practice_UploadHitboxTile:
    move.w  sr, -(sp)
    move.w  #0x2700, sr
    move.l  #VDP_Command_WriteVRAM(Hitbox_Tile*32), VDP_Control.l
    lea.l   Practice_HitboxTileData(pc), a0
    moveq   #7, d0
1:  move.l  (a0)+, VDP_Data.l
    dbra    d0, 1b
    move.w  (sp)+, sr
    rts
Practice_HitboxTileData:
    .4byte  0xFFFFF000
    .4byte  0xF0000000
    .4byte  0xF0000000
    .4byte  0xF0000000
    .4byte  0x00000000
    .4byte  0x00000000
    .4byte  0x00000000
    .4byte  0x00000000

Text_OvX:    ptext "X"
Text_OvY:    ptext "Y"
Text_OvVX:   ptext "VX"
Text_OvVY:   ptext "VY"
Text_OvCam:  ptext "CAM"
Text_OvRank: ptext "RANK"
Text_OvRng:  ptext "RNG"
Text_OvObj:  ptext "OBJ"
Text_OvSpr:  ptext "SPR"
Text_OvLag:  ptext "LAG"
    .balign 2

/* ==============================================================================
 * Menu data
 * ============================================================================== */

/* Big PRACTICE title: eight 2x2 SharedGlyph cells at tile $100, drawn on
 * Plane A rows 4..5 from column 12 like the OPTIONS title. */
Practice_TitleGlyphCommands:
    .irp glyph,P,R,A,C,T,I,C,E
    .2byte  CommandOpcode_CopyToVram
    .4byte  SharedGlyph_\glyph
    .2byte  0x2000+(.-Practice_TitleGlyphCommands)/8*0x80
    .endr
    .2byte  CommandList_End
    .balign 2
Practice_TitleTileStreams:
    .4byte  VDP_Command_DmaWriteVRAM(GameVram_PlaneA+4*128+12*2)
    .byte   0x00,0x02,0x04,0x06,0x08,0x0A,0x0C,0x0E,0x10,0x12,0x14,0x16,0x18,0x1A,0x1C,0x1E
    .byte   0xFE
    .balign 2
    .4byte  VDP_Command_DmaWriteVRAM(GameVram_PlaneA+5*128+12*2)
    .byte   0x01,0x03,0x05,0x07,0x09,0x0B,0x0D,0x0F,0x11,0x13,0x15,0x17,0x19,0x1B,0x1D,0x1F
    .byte   0xFF
    .balign 2
Practice_HelpStream:
    .4byte  VDP_Command_DmaWriteVRAM(GameVram_PlaneA+23*128+5*2)
    ptext   "PAUSED  C   ONE FRAME", 0xFE
    .balign 2
    .4byte  VDP_Command_DmaWriteVRAM(GameVram_PlaneA+24*128+5*2)
    ptext   "A.B.C RESTART   B.C MENU", 0xFE
    .balign 2
    .4byte  VDP_Command_DmaWriteVRAM(GameVram_PlaneA+25*128+5*2)
    ptext   "START STOPS A REPLAY", 0xFF
    .balign 2

Text_Empty:      ptext ""
Text_Stage:      ptext "STAGE"
Text_Start:      ptext "START AT"
Text_Players:    ptext "PLAYERS"
Text_Shot:       ptext "SHOT"
Text_Weapon1:    ptext "WEAPON 1"
Text_Weapon2:    ptext "WEAPON 2"
Text_Level:      ptext "LEVEL"
Text_Vitality:   ptext "VITALITY"
Text_Speed:      ptext "SPEED"
Text_CpuMeter:   ptext "CPU METER"
Text_Info:       ptext "INFO"
Text_Hitboxes:   ptext "HITBOXES"
Text_Replay:     ptext "REPLAY"
Text_Record:     ptext "RECORD"
Text_Play:       ptext "PLAY"
Text_Half:       ptext "HALF"
Text_Quarter:    ptext "QUARTER"
Text_On:         ptext "ON"
Text_Begin:      ptext "START GAME"
Text_Exit:       ptext "EXIT"
Text_Ruins:      ptext "ANCIENT RUINS"
Text_Mine:       ptext "MINE"
Text_Battleship: ptext "BATTLESHIP"
Text_DicePalace: ptext "DICE PALACE"
Text_Roadway:    ptext "ROADWAY"
Text_Space:      ptext "SPACE"
Text_Final:      ptext "FINAL STAGE"
Text_1Player:    ptext "1"
Text_2Players:   ptext "2"
Text_Free:       ptext "FREE"
Text_Fixed:      ptext "FIXED"
Text_None:       ptext "NONE"
Text_Force:      ptext "FORCE"
Text_Lightning:  ptext "LIGHTNING"
Text_Chaser:     ptext "CHASER"
Text_Fire:       ptext "FIRE"
Text_Easy:       ptext "EASY"
Text_Normal:     ptext "NORMAL"
Text_Hard:       ptext "HARD"
Text_Expert:     ptext "EXPERT"
Text_Infinite:   ptext "INFINITE"
Text_Off:        ptext "OFF"
Text_Opening:    ptext "OPENING"
Text_BravooMan:  ptext "BRAVOO MAN"
Text_PapayaDance: ptext "PAPAYA DANCE"
Text_GuardDevice: ptext "GUARD DEVICE"
Text_PinkLobster: ptext "PINK LOBSTER"
Text_Orange: ptext "ORANGE"
Text_BlackFly: ptext "BLACK FLY"
Text_Green: ptext "GREEN"
Text_MidStage:   ptext "MID-STAGE"
Text_SwappingReg: ptext "SWAPPING REG"
Text_SmashDaisaku: ptext "SMASH DAISAKU"
Text_SoldierForce: ptext "SOLDIER FORCE"
Text_TigerForce: ptext "TIGER FORCE"
Text_CrabForce: ptext "CRAB FORCE"
Text_BlasterForce: ptext "BLASTER FORCE"
Text_TailsForce: ptext "TAILS FORCE"
Text_UrchinForce: ptext "URCHIN FORCE"
Text_EagleForce: ptext "EAGLE FORCE"
Text_PinkyRoader: ptext "PINKY ROADER"
Text_SevenForce: ptext "SEVEN FORCE"
Text_SpinCarrier: ptext "SPIN CARRIER"
Text_Board:      ptext "DICE BOARD"
Text_Valvalion:  ptext "VALVALION"
Text_Pit:        ptext "PIT"
Text_CurryRice:  ptext "CURRY RICE"
Text_Vortex:     ptext "VORTEX BASE"
Text_ItemRoom:   ptext "ITEM ROOM"
Text_RushAndGo:  ptext "RUSH AND GO"
Text_Gondola:    ptext "GONDOLA"
Text_Demolition: ptext "DEMOLITION"
Text_ColorMaze:  ptext "COLOR MAZE"
Text_Timeron:    ptext "TIMERON"
Text_MelonBread: ptext "MELON BREAD"
Text_Minion:     ptext "MINION"
Text_Gel:        ptext "GEL"
Text_Phantom:    ptext "PHANTOM"
Text_BlackBeat:  ptext "BLACK BEAT"
Text_Ground:     ptext "GROUND"
Text_GoldenSilver: ptext "GOLDEN SILVER"
    .balign 2

ExtraCode_End:
    /* The area's last 4 KiB blocks hold extra/controls and extra/save (build.py). */
    .set ExtraCode_Size, 0x20000
    .if GH_EXTRA_CONTROLS
    .set ExtraCode_Size, ExtraCode_Size - 0x1000
    .endif
    .if GH_SAVE_SETTINGS
    .set ExtraCode_Size, ExtraCode_Size - 0x1000
    .endif
    .fill ExtraCode_Size - (ExtraCode_End - ExtraCode_Start), 1, 0xFF
