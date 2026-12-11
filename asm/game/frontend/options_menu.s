/* MODULE OWNERSHIP */
/* @module options_menu $01BA46 $01CBF4 */
/* @region m68k_code menu_visual_scroll_setup $01BA46 $01BDAA */
/* @region palette menu_visual_palette_triplets $01BDAA $01BDB6 */
/* @region m68k_code menu_visual_option_index $01BDB6 $01BE06 */
/* @region pointer_table menu_visual_option_data_pointers $01BE06 $01BE16 */
/* @region structured_data menu_visual_option_command_data $01BE16 $01BE5E */
/* @region m68k_code menu_visual_ending_scroll_update $01BE5E $01BEBC */
/* @region palette menu_visual_option_palette_rows $01BEBC $01BEFC */
/* @region structured_data menu_visual_ending_color_stream $01BEFC $01BF6C */
/* @region m68k_code menu_visual_scroll_writers $01BF6C $01C08A */
/* @region structured_data menu_visual_numeric_curve_table $01C08A $01C18A */
/* @region m68k_code options_menu_phase_dispatch $01C18A $01C194 */
/* @region pointer_table options_menu_phase_table $01C194 $01C1A8 */
/* @region m68k_code options_menu_setup $01C1A8 $01C23C */
/* @region m68k_code options_menu_main_input $01C23C $01C2D0 */
/* @region m68k_code options_config_open_transition $01C2D0 $01C33E */
/* @region m68k_code options_config_input $01C33E $01C370 */
/* @region m68k_code options_menu_return_transition $01C370 $01C3E0 */
/* @region m68k_code options_menu_input_dispatch $01C3E0 $01C3F6 */
/* @region pointer_table options_menu_row_handler_table $01C3F6 $01C40A */
/* @region m68k_code options_menu_row_selection $01C40A $01C458 */
/* @region m68k_code options_difficulty_input $01C458 $01C4A8 */
/* @region m68k_code options_sound_test_input $01C4A8 $01C528 */
/* @region m68k_code options_sound_effect_input $01C528 $01C5CA */
/* @region m68k_code options_config_player_updates $01C5CA $01C5FC */
/* @region m68k_code options_config_row_selection $01C5FC $01C63A */
/* @region m68k_code options_config_button_assignment $01C63A $01C776 */
/* @region m68k_code options_config_next_button $01C776 $01C798 */
/* @region m68k_code options_config_previous_button $01C798 $01C7BA */
/* @region m68k_code options_menu_render_dispatch $01C7BA $01C7FC */
/* @region pointer_table options_difficulty_text_table $01C7FC $01C80C */
/* @region m68k_code options_menu_text_renderers $01C80C $01C8AC */
/* @region structured_data options_even_tile_sequence $01C8AC $01C8C2 */
/* @region structured_data options_odd_tile_sequence $01C8C2 $01C8D8 */
/* @region structured_data options_exit_prompt_text $01C8D8 $01C8F2 */
/* @region structured_data options_level_text $01C8F2 $01C8FC */
/* @region structured_data options_config_text $01C8FC $01C908 */
/* @region structured_data options_sound_test_text $01C908 $01C918 */
/* @region structured_data options_sound_effect_test_text $01C918 $01C928 */
/* @region structured_data options_exit_text $01C928 $01C932 */
/* @region structured_data options_easy_text $01C932 $01C93E */
/* @region structured_data options_normal_text $01C93E $01C94A */
/* @region structured_data options_hard_text $01C94A $01C956 */
/* @region structured_data options_expert_text $01C956 $01C962 */
/* @region structured_data options_main_command_list $01C962 $01C99C */
/* @region m68k_code options_config_player1_render $01C99C $01C9A8 */
/* @region m68k_code options_config_player1_select $01C9A8 $01C9DE */
/* @region m68k_code options_config_player1_shot $01C9DE $01CA14 */
/* @region m68k_code options_config_player1_jump $01CA14 $01CA4A */
/* @region m68k_code options_config_button_glyph $01CA4A $01CA6C */
/* @region m68k_code options_config_player2_render $01CA6C $01CA78 */
/* @region m68k_code options_config_player2_select $01CA78 $01CAAC */
/* @region m68k_code options_config_player2_shot $01CAAC $01CAE2 */
/* @region m68k_code options_config_player2_jump $01CAE2 $01CB18 */
/* @region structured_data options_config_even_tiles $01CB18 $01CB2C */
/* @region structured_data options_config_odd_tiles $01CB2C $01CB40 */
/* @region structured_data options_config_player1_heading $01CB40 $01CB50 */
/* @region structured_data options_config_player2_heading $01CB50 $01CB60 */
/* @region structured_data options_config_exit_prompt $01CB60 $01CB7A */
/* @region structured_data options_config_player1_select_text $01CB7A $01CB86 */
/* @region structured_data options_config_player2_select_text $01CB86 $01CB92 */
/* @region structured_data options_config_player1_shot_text $01CB92 $01CB9C */
/* @region structured_data options_config_player2_shot_text $01CB9C $01CBA6 */
/* @region structured_data options_config_player1_jump_text $01CBA6 $01CBB0 */
/* @region structured_data options_config_player2_jump_text $01CBB0 $01CBBA */
/* @region structured_data options_config_command_list $01CBBA $01CBF4 */
/* @external GameOverContinue_BackgroundCommands $01FDD2 */
/* @external GameOverContinue_PalettePointers $01FDF4 */
/* @external GameOverContinue_UpdatePaletteFlash $01FE26 */
/* @external ImmediateCommandInterpreter_Run $0022DE */
/* @external Menu_InitializeVScrollDmaPattern $020172 */
/* @external PaletteFade_Step $0036A4 */
/* @external PaletteLoader_LoadFourLines $001BE4 */
/* @external PaletteTint_XorLines $00370E */
/* @external SceneRuntime_Reset $0029EA */
/* @external SoundCommandQueue_Enqueue $003196 */
/* @external TilemapDmaQueue_AppendAttributedStream $00187C */
/* @external TilemapDmaQueue_AppendHexValue $001A10 */
/* @external TilemapDmaQueue_AppendUniformStream $0018F8 */
/* @external TitleMenu_LoadAuxTilesIfEnabled $01B7EA */
/* @external VdpVram_ClearPlaneA $002EB8 */
/* @external SharedGlyph_C $0D4020 */
/* @external SharedGlyph_F $0D41A6 */
/* @external SharedGlyph_G $0D4228 */
/* @external SharedGlyph_I $0D432C */
/* @external SharedGlyph_N $0D45B6 */
/* @external SharedGlyph_O $0D4638 */
/* @external SharedGlyph_P $0D46BA */
/* @external SharedGlyph_S $0D4840 */
/* @external SharedGlyph_T $0D48C2 */
/* @external SharedGlyph_Period $0D4CD2 */
/* END MODULE OWNERSHIP */
/*
 * OPTIONS and shared frontend visuals. This unit owns the title lane composer,
 * ending-credits scroll/color profile, main-list and CONFIG phases, assignment
 * rules, rendering passes, and the command data used to build both pages.
 * Attract-mode state loading begins at $01CBF4.
 */

    .section .rom.options_menu,"ax",@progbits

    .global MenuVisual_Initialize
    .global MenuVisual_UpdateEndingScroll
    .global OptionsMenu_DispatchPhase

    .extern GameOverContinue_BackgroundCommands
    .extern GameOverContinue_PalettePointers
    .extern GameOverContinue_UpdatePaletteFlash
    .extern ImmediateCommandInterpreter_Run
    .extern Menu_InitializeVScrollDmaPattern
    .extern PaletteFade_Step
    .extern PaletteLoader_LoadFourLines
    .extern PaletteTint_XorLines
    .extern SceneRuntime_Reset
    .extern SoundCommandQueue_Enqueue
    .extern TilemapDmaQueue_AppendAttributedStream
    .extern TilemapDmaQueue_AppendHexValue
    .extern TilemapDmaQueue_AppendUniformStream
    .extern TitleMenu_LoadAuxTilesIfEnabled
    .extern VdpVram_ClearPlaneA
    .extern SharedGlyph_C
    .extern SharedGlyph_F
    .extern SharedGlyph_G
    .extern SharedGlyph_I
    .extern SharedGlyph_N
    .extern SharedGlyph_O
    .extern SharedGlyph_P
    .extern SharedGlyph_S
    .extern SharedGlyph_T
    .extern SharedGlyph_Period
    .if GH_SAVE_SETTINGS
    .extern SaveSettings_Store
    .endif

    .equ OptionsMenuPhase_Setup, 0x00
    .equ OptionsMenuPhase_HandleMainInput, 0x04
    .equ OptionsMenuPhase_SlideIntoConfig, 0x08
    .equ OptionsMenuPhase_HandleConfigInput, 0x0C
    .equ OptionsMenuPhase_SlideBackToMain, 0x10

    /* Main row offsets and CONFIG action offsets belong to different tables. */
    .equ OptionsMenuRow_Level, 0x00
    .equ OptionsMenuRow_Config, 0x04
    .equ OptionsMenuRow_Music, 0x08
    .equ OptionsMenuRow_SoundEffect, 0x0C
    .if GH_EXTRA_CONTROLS
    /* SHOT CHANGE and 6 BUTTON (extra/controls) sit between S.E. TEST and EXIT. */
    .equ OptionsMenuRow_Exit, 0x18
    .else
    .equ OptionsMenuRow_Exit, 0x10
    .endif
    .equ OptionsConfigRow_Select, 0x00
    .equ OptionsConfigRow_Shot, 0x04
    .equ OptionsConfigRow_Jump, 0x08
    .equ OptionsText_NormalAttributes, 0x8700
    .equ OptionsText_SelectedAttributes, 0xE700
    .equ OptionsSlide_Step, 0x10
    .equ OptionsSlide_Midpoint, 0xFF00
    .equ OptionsSlide_ConfigPosition, 0xFE00
    .equ MenuVisualPalettePair_Bytes, 0x04
    .equ MenuVisual_PhaseQuarter, 0x40
    .equ MenuVisual_PhaseHalfMask, 0x7F
    .equ MenuVisual_PhaseEvenMask, 0xFE
    .equ MenuVisual_LaneOrigin, -170
    .equ MenuVisual_Lane0Scale, 24
    .equ MenuVisual_Lane1Scale, 72
    .equ MenuVisual_ScrollWordOffsetMask, 0x1FE
    .equ MenuVisual_ScrollWorkWords, 256
    .equ MenuVisual_PreviousCopyLongs, 125
    .equ MenuVisual_LowerLaneSample, 0x40
    .equ MenuVisual_UpperLaneSample, 0x140
    /* Refilled each credits frame; HIntMode6 rewinds A6 to this color stream. */
    .equ MenuVisual_EndingColorStreamBuffer, -0x6800

/*
 * Shared title line-scroll composer, ending scroll map, and visual controls.
 * The 128-word developer curve supplies lane displacement and reciprocal
 * sampling steps; its intended analytic shape is not needed by the reader.
 */
    .include "../../gnu/hardware/input.inc"
#include "../../gnu/hardware/vdp.inc"
    .include "../../gnu/game_vdp.inc"
    .include "../../gnu/game_ram.inc"
    .include "../../gnu/command_format.inc"
    .include "../../gnu/sound/sound_control.inc"

    .equ MenuVisual_ChannelMask, 0xF000
    .equ PaletteEffect_NoLines, 0x0
    .equ Difficulty_IndexMask, 0x6
    .equ MenuVisual_ByteWrapMask, 0xFF

MenuVisual_InitializeScrollFade:
/*
 * Use the low nine frame bits for a repeating eight-level XOR tint.
 * No ordinary caller is currently identified for this alternate visual path.
 */
    move.w  #PaletteEffect_AllLines, PaletteEffectLineMask.w
    move.w  GameStateFrameCounter.w, d0
    andi.w  #0x1ff, d0
    asr.w  #0x6, d0
    move.w  d0, PaletteEffectLine0Value.w
    move.w  d0, PaletteEffectLine1Value.w
    move.w  d0, PaletteEffectLine2Value.w
    move.w  d0, PaletteEffectLine3Value.w
    jsr  PaletteTint_XorLines.l
    rts

/*
 * Compose the title's phase-selected line-scroll lanes and palette effect.
 * The current buffer is rebuilt; only 500 bytes are copied to the previous
 * buffer. This writes caches/work RAM, not VDP ports or a transfer queue.
 * @trash D0 D1 D2 D3 D5 D6 D7 A0 A1 A2 A3 A4
 * @effect updates visual phase/scales, palette effect/current colors, scroll work and line-scroll RAM, VScroll word and cached HInt/scroll registers
 * @note No register inputs. D4/A5/A6 preserved; SP balanced. Final CCR=$04 from the unselected palette-line mask tail, not a result; SR upper byte preserved.
 */
MenuVisual_Initialize:
    bsr.opt  MenuVisual_Configure
    rts

MenuVisual_Configure:
/*
 * Reinstall fixed lane geometry on every call. Except for the phase-$40
 * countdown hold, the phase retreats two steps and held Down adds four.
 * The hold uses the subtraction's N flag, not a signed less-than condition.
 */
    move.b  #VDP_Mode1_MegaDriveMode+VDP_Mode1_HIntEnabled, VdpRegisterCache_Mode1Value.w
    move.b  #0x0, VdpRegisterCache_HIntCounterValue.w
    move.b  #VDP_HScroll_PerLine+VDP_VScroll_WholePlane, VdpRegisterCache_ScrollModeValue.w
    move.w  #0xfe, VScrollDefaultBuffer.w
    move.w  #MenuVisual_ChannelMask, PaletteEffectStep.w
    move.w  #MenuVisual_LaneOrigin, OptionsVisualLaneOrigin.w
    move.w  #MenuVisual_Lane1Scale, OptionsVisualLane1Scale.w
    move.w  #MenuVisual_Lane0Scale, OptionsVisualLane0Scale.w
    cmpi.w  #MenuVisual_PhaseQuarter, OptionsVisualPhase.w
    bne.opt  MenuVisual_AdjustPhaseFromInput
    cmpi.w  #0x1600, GameStateCountdown.w
    bmi.opt  MenuVisual_ComposePhaseLanes
MenuVisual_AdjustPhaseFromInput:
    subq.w  #0x2, OptionsVisualPhase.w
    andi.w  #MenuVisual_PhaseEvenMask, OptionsVisualPhase.w
    btst  #PadButton_DownBit, Controller1_Held.w
    beq.opt  MenuVisual_ComposePhaseLanes
    addi.w  #0x4, OptionsVisualPhase.w
MenuVisual_ComposePhaseLanes:
    bsr.w  MenuVisual_CopyScrollBuffer
    bsr.w  MenuVisual_InitializeScrollBuffer
    move.w  #PaletteEffect_NoLines, PaletteEffectLineMask.w
    movea.l  #MenuVisual_NumericCurveTable, a2
    move.w  OptionsVisualPhase.w, d7
    cmpi.w  #MenuVisual_PhaseQuarter, d7
    bpl.opt  MenuVisual_ComposePhase40To7F
    bsr.opt  MenuVisual_ComposeLane0
    move.w  OptionsVisualPhase.w, d7
    addi.w  #MenuVisual_PhaseQuarter, d7
    bsr.w  MenuVisual_ComposeLane1
    jsr  PaletteFade_Step.l
    rts
MenuVisual_ComposePhase40To7F:
    move.w  OptionsVisualPhase.w, d7
    cmpi.w  #2*MenuVisual_PhaseQuarter, d7
    bpl.opt  MenuVisual_ComposePhase80ToBF
    addi.w  #MenuVisual_PhaseQuarter, d7
    bsr.w  MenuVisual_ComposeLane3
    move.w  OptionsVisualPhase.w, d7
    bsr.opt  MenuVisual_ComposeLane0
    jsr  PaletteFade_Step.l
    rts
MenuVisual_ComposePhase80ToBF:
    move.w  OptionsVisualPhase.w, d7
    cmpi.w  #3*MenuVisual_PhaseQuarter, d7
    bpl.opt  MenuVisual_ComposePhaseC0ToFF
    bsr.w  MenuVisual_ComposeLane2
    move.w  OptionsVisualPhase.w, d7
    addi.w  #MenuVisual_PhaseQuarter, d7
    bsr.w  MenuVisual_ComposeLane3
    jsr  PaletteFade_Step.l
    rts
MenuVisual_ComposePhaseC0ToFF:
    move.w  OptionsVisualPhase.w, d7
    addi.w  #MenuVisual_PhaseQuarter, d7
    bsr.opt  MenuVisual_ComposeLane1
    move.w  OptionsVisualPhase.w, d7
    bsr.opt  MenuVisual_ComposeLane2
    jsr  PaletteFade_Step.l
    rts

MenuVisual_ComposeLane0:
    move.w  #0x4000, d0
    bsr.w  MenuVisual_NormalizePhase
    move.w  d0, PaletteEffectLine0Value.w
    move.w  d7, d6
    move.w  OptionsVisualLane0Scale.w, d1
    move.w  OptionsVisualLaneOrigin.w, d5
    move.w  #0x4800, d3
    bsr.w  MenuVisual_CalculateLanePosition
    move.w  d7, d6
    addi.w  #MenuVisual_PhaseQuarter, d6
    move.w  OptionsVisualLane1Scale.w, d7
    bsr.w  MenuVisual_CalculateScrollStep
    move.w  #MenuVisual_LowerLaneSample, d3
    bsr.w  MenuVisual_WriteScrollPairs
    rts
MenuVisual_ComposeLane1:
    move.w  #0x8000, d0
    bsr.w  MenuVisual_NormalizePhase
    move.w  d0, PaletteEffectLine1Value.w
    move.w  d7, d6
    move.w  OptionsVisualLane1Scale.w, d1
    move.w  OptionsVisualLaneOrigin.w, d5
    move.w  #0xa800, d3
    bsr.opt  MenuVisual_CalculateLanePosition
    move.w  d7, d6
    addi.w  #MenuVisual_PhaseQuarter, d6
    move.w  OptionsVisualLane0Scale.w, d7
    bsr.w  MenuVisual_CalculateScrollStep
    move.w  #MenuVisual_LowerLaneSample, d3
    bsr.w  MenuVisual_WriteScrollPairs
    rts
MenuVisual_ComposeLane2:
    move.w  #0x4000, d0
    bsr.w  MenuVisual_NormalizePhase
    move.w  d0, PaletteEffectLine0Value.w
    move.w  d7, d6
    move.w  OptionsVisualLane0Scale.w, d1
    move.w  OptionsVisualLaneOrigin.w, d5
    move.w  #0x4800, d3
    bsr.opt  MenuVisual_CalculateLanePosition
    move.w  d7, d6
    addi.w  #MenuVisual_PhaseQuarter, d6
    move.w  OptionsVisualLane1Scale.w, d7
    bsr.w  MenuVisual_CalculateScrollStep
    move.w  #MenuVisual_UpperLaneSample, d3
    bsr.w  MenuVisual_WriteScrollPairs
    rts
MenuVisual_ComposeLane3:
    move.w  #0x8000, d0
    bsr.w  MenuVisual_NormalizePhase
    move.w  d0, PaletteEffectLine1Value.w
    move.w  d7, d6
    move.w  OptionsVisualLane1Scale.w, d1
    move.w  OptionsVisualLaneOrigin.w, d5
    move.w  #0xa800, d3
    bsr.opt  MenuVisual_CalculateLanePosition
    move.w  d7, d6
    addi.w  #MenuVisual_PhaseQuarter, d6
    move.w  OptionsVisualLane0Scale.w, d7
    bsr.opt  MenuVisual_CalculateScrollStep
    move.w  #MenuVisual_UpperLaneSample, d3
    bsr.opt  MenuVisual_WriteScrollPairs
    rts

MenuVisual_CalculateLanePosition:
/*
 * Locate the lane center in the word work buffer, then map its masked word
 * offset to the interleaved horizontal-scroll buffer. Position arithmetic
 * retains the RAM pointer's high word; it is not a ring-buffer wrap.
 */
    andi.w  #MenuVisual_PhaseHalfMask, d6
    asl.w  #0x1, d6
    move.w  (a2, d6.w), d2
    mulu.w  d1, d2
    asr.l  #0x7, d2
    andi.w  #MenuVisual_ScrollWordOffsetMask, d2
    asl.w  #0x1, d5
    andi.l  #MenuVisual_ScrollWordOffsetMask, d5
    addi.l  #OptionsVisualScrollWorkBuffer, d5
    cmpi.w  #0x80, d6
    bpl.opt  MenuVisual_AddCurveOffset
    sub.w  d2, d5
    bra.opt  MenuVisual_ResolveLaneAddresses
MenuVisual_AddCurveOffset:
    add.w  d2, d5
MenuVisual_ResolveLaneAddresses:
    movea.l  d5, a0
    movea.l  d5, a1
    suba.w  #0x4, a1
    move.l  d5, d1
    andi.l  #MenuVisual_ScrollWordOffsetMask, d1
    asl.w  #0x1, d1
    addi.l  #HScrollDefaultBuffer, d1
    movea.l  d1, a3
    movea.l  d1, a4
    asl.w  #0x7, d5
    sub.w  d5, d3
    move.w  d3, d1
    move.w  d3, d2
    rts
MenuVisual_CalculateScrollStep:
/*
 * A zero curve sample suppresses the writer. Otherwise the low-word
 * reciprocal determines the 8.8 sample increment and the other lane's
 * scale determines the pair count. DIVU remainder high words are retained.
 */
    asl.w  #0x8, d7
    andi.l  #0xff00, d7
    andi.w  #MenuVisual_PhaseHalfMask, d6
    asl.w  #0x1, d6
    move.w  (a2, d6.w), d5
    beq.opt  MenuVisual_ClearScrollStep
    move.l  #0x10000, d0
    divu.w  d5, d0
    divu.w  d0, d7
    subi.w  #0x100, d0
    rts
MenuVisual_ClearScrollStep:
    moveq  #0, d0
    moveq  #0, d7
    rts
MenuVisual_WriteScrollPairs:
/*
 * Emit on both sides of the center while each arm passes its own boundary.
 * A nonzero low-word quotient executes quotient+1 pairs through DBRA;
 * quotient zero skips the loop. The untouched interleaved lane stays intact.
 */
    move.w  d7, d7
    beq.opt  MenuVisual_WriteScrollPairsReturn
MenuVisual_WriteScrollPairLoop:
    suba.w  #0x2, a0
    suba.w  #0x4, a3
    cmpa.w  #OptionsVisualScrollWorkBuffer+2, a0
    bmi.opt  MenuVisual_WritePositiveSide
    move.w  d1, d6
    lsr.w  #0x8, d6
    move.w  d6, (a0)
    move.w  d3, (a3)
    sub.w  d0, d1
MenuVisual_WritePositiveSide:
    adda.w  #0x2, a1
    adda.w  #0x4, a4
    cmpa.w  #OptionsVisualScrollPreviousBuffer, a1
    bpl.opt  MenuVisual_AdvanceScrollPair
    move.w  d2, d6
    lsr.w  #0x8, d6
    move.w  d6, (a1)
    move.w  d3, (a4)
    add.w  d0, d2
MenuVisual_AdvanceScrollPair:
    dbra  d7, MenuVisual_WriteScrollPairLoop
MenuVisual_WriteScrollPairsReturn:
    rts
MenuVisual_InitializeScrollBuffer:
    lea.l  OptionsVisualScrollWorkBuffer.w, a0
    move.w  #MenuVisual_ScrollWorkWords-1, d0
    move.w  #0xef, d1
MenuVisual_InitializeScrollBufferLoop:
    move.w  d1, (a0)+
    subq.w  #0x1, d1
    dbra  d0, MenuVisual_InitializeScrollBufferLoop
    rts
MenuVisual_NormalizePhase:
    or.w  d0, PaletteEffectLineMask.w
    move.w  d7, d0
    andi.w  #MenuVisual_PhaseHalfMask, d0
    cmpi.w  #MenuVisual_PhaseQuarter, d0
    bpl.opt  MenuVisual_NormalizeUpperHalf
    andi.w  #0x3f, d0
    asr.w  #0x4, d0
    rts
MenuVisual_NormalizeUpperHalf:
    asr.w  #0x4, d0
    ori.w  #0xfffc, d0
    rts
MenuVisual_CopyScrollBuffer:
/* Preserve 500 bytes; the previous buffer's last six words are not copied. */
    movea.l  #OptionsVisualScrollWorkBuffer, a0
    movea.l  #OptionsVisualScrollPreviousBuffer, a1
    move.w  #MenuVisual_PreviousCopyLongs-1, d0
MenuVisual_CopyScrollBufferLoop:
    move.l  (a0)+, (a1)+
    dbra  d0, MenuVisual_CopyScrollBufferLoop
    rts
MenuVisual_UpdatePaletteTriplet:
/* Alternate three independent color pairs at counter rates 4/2/1. */
    movea.l  #CurrentPaletteBuffer+2*32+12*2, a0
    movea.l  #MenuVisual_PaletteTriplets, a2
    addq.w  #0x4, OptionsVisualPalettePhase0.w
    addq.w  #0x2, OptionsVisualPalettePhase1.w
    addq.w  #0x1, OptionsVisualPalettePhase2.w
    move.w  OptionsVisualPalettePhase0.w, d0
    asr.w  #0x2, d0
    andi.w  #0x2, d0
    move.w  OptionsVisualPalettePhase1.w, d1
    asr.w  #0x2, d1
    andi.w  #0x2, d1
    move.w  OptionsVisualPalettePhase2.w, d2
    asr.w  #0x2, d2
    andi.w  #0x2, d2
    move.w  (a2, d0.w), d0
    move.w  d0, (a0)+
    lea.l  MenuVisualPalettePair_Bytes(a2), a2
    move.w  (a2, d1.w), d1
    move.w  d1, (a0)+
    lea.l  MenuVisualPalettePair_Bytes(a2), a2
    move.w  (a2, d2.w), d2
    move.w  d2, (a0)+
    rts

/*
 * @developer_asset assets/source/palettes/standalone/menu_visual_triplets.json $01BDAA $01BDB6
 */

/*
 * Three two-colour pairs, selected independently by the counters above.
 */
MenuVisual_PaletteTriplets:
    .incbin "../../../assets/generated/palettes/menu_visual_triplets.bin"

MenuVisual_UpdateOptionIndex:
/*
 * Render the old difficulty-indexed stream, then adjust the even index.
 * Up wins Down; endpoints 0/6 hold rather than wrap. This is distinct from
 * the main OPTIONS row's Right/Left wrapping helper.
 */
    move.w  DifficultySetting.w, d0
    asl.w  #0x1, d0
    andi.w  #0xc, d0
    movea.l  MenuVisual_OptionDataPointers(pc, d0.w), a0
    jsr  TilemapDmaQueue_AppendAttributedStream.l
    btst  #PadButton_UpBit, Controller1_Pressed.w
    beq.opt  MenuVisual_CheckPreviousOption
    cmpi.w  #Difficulty_Expert, DifficultySetting.w
    beq.opt  MenuVisual_StoreClampedOption
    addq.w  #0x2, DifficultySetting.w
    bra.opt  MenuVisual_StoreClampedOption
MenuVisual_CheckPreviousOption:
    btst  #PadButton_DownBit, Controller1_Pressed.w
    beq.opt  MenuVisual_StoreClampedOption
    cmpi.w  #Difficulty_Easy, DifficultySetting.w
    beq.opt  MenuVisual_StoreClampedOption
    subq.w  #0x2, DifficultySetting.w
MenuVisual_StoreClampedOption:
    andi.w  #Difficulty_IndexMask, DifficultySetting.w
    rts

MenuVisual_OptionDataPointers:
    .4byte  MenuVisual_OptionData00,MenuVisual_OptionData02
    .4byte  MenuVisual_OptionData04,MenuVisual_OptionData06

/*
 * @developer_asset assets/source/menu/options_visual_data.json $01BE16 $01BE5E
 */

/*
 * Four attributed tilemap streams. Each record contains its own tile attribute
 * word, VDP destination command, tile indices, and an FE/FF terminator.
 */
MenuVisual_OptionData00:
    .incbin "../../../assets/generated/menu/option_commands.bin",0x0,0x12
MenuVisual_OptionData02:
    .incbin "../../../assets/generated/menu/option_commands.bin",0x12,0x12
MenuVisual_OptionData04:
    .incbin "../../../assets/generated/menu/option_commands.bin",0x24,0x12
MenuVisual_OptionData06:
    .incbin "../../../assets/generated/menu/option_commands.bin",0x36,0x12

/*
 * The ending-credits scroll dispatcher calls this each frame. Refill the
 * 56-color H-Int stream and synthesize horizontal scroll from SceneFrameCounter.
 * HIntMode6 writes these colors to CRAM index 5 every four scanlines.
 * This also clears current/target color 5, selects current colors 1..4 from
 * one of eight rows, and sets Plane-B scroll flags. No queue/VDP submission.
 * @trash D0 D1 D6 D7 A0 A1
 * @effect writes $FF9800..$FF986F, current/target palette fields, cached scroll mode/plane flags, and horizontal samples at $FFE402..$FFE782 and $FFEC02..$FFEC56 (stride four)
 * @note No register inputs/results. SP balanced; SR upper byte preserved, X/VC clear and NZ from the last selected palette word. Paired loops overwrite their shared center with the reverse sample.
 */
MenuVisual_UpdateEndingScroll:
    clr.w  CurrentPaletteBuffer+5*2.w
    clr.w  TargetPaletteBuffer+5*2.w
    movea.w  #MenuVisual_EndingColorStreamBuffer, a0
    movea.l  #MenuVisual_EndingColorStream, a1
    moveq  #55, d7
MenuVisual_CopyEndingColors:
    move.w  (a1)+, (a0)+
    dbra  d7, MenuVisual_CopyEndingColors
    move.b  #VDP_HScroll_PerTile+VDP_VScroll_PerTwoTiles, VdpRegisterCache_ScrollModeValue.w
    clr.b  PlaneA_ScrollControlFlags.w
    move.b  #PlaneScroll_ManualBothAxes, PlaneB_ScrollControlFlags.w
    moveq  #10, d6
    bsr.w  MenuVisual_WritePositiveScroll
    bsr.w  MenuVisual_WriteNegativeScroll
    move.w  SceneFrameCounter.w, d0
    asr.w  #0x2, d0
    andi.w  #0x38, d0
    move.w  MenuVisual_OptionPaletteRows(pc, d0.w), CurrentPaletteBuffer+1*2.w
    addq.w  #0x2, d0
    move.w  MenuVisual_OptionPaletteRows(pc, d0.w), CurrentPaletteBuffer+2*2.w
    addq.w  #0x2, d0
    move.w  MenuVisual_OptionPaletteRows(pc, d0.w), CurrentPaletteBuffer+3*2.w
    addq.w  #0x2, d0
    move.w  MenuVisual_OptionPaletteRows(pc, d0.w), CurrentPaletteBuffer+4*2.w
    rts

/*
 * @developer_asset assets/source/palettes/standalone/menu_visual_option_rows.json $01BEBC $01BEFC
 */

/*
 * Eight rows of four CRAM words, indexed from SceneFrameCounter in eight-byte steps.
 */
MenuVisual_OptionPaletteRows:
    .incbin "../../../assets/generated/palettes/menu_visual_option_rows.bin"

/*
 * @developer_asset assets/source/menu/options_visual_data.json $01BEFC $01BF6C
 */

/*
 * 56 CRAM colors copied to the ending's four-scanline H-Int stream each frame.
 */
MenuVisual_EndingColorStream:
    .incbin "../../../assets/generated/menu/ending_color_stream.bin"

MenuVisual_WritePositiveScroll:
    movea.w  #HScrollDefaultBuffer+0x1C2, a0
    move.w  #0x70, d7
    moveq  #0, d0
    move.w  SceneFrameCounter.w, d0
    asl.l  d6, d0
    moveq  #0, d1
MenuVisual_WritePositiveForwardLoop:
    add.l  d0, d1
    swap  d1
    move.w  d1, (a0)
    swap  d1
    adda.w  #0x4, a0
    dbra  d7, MenuVisual_WritePositiveForwardLoop
    movea.w  #HScrollDefaultBuffer+0x1C2, a0
    move.w  #0x70, d7
    moveq  #0, d0
    move.w  SceneFrameCounter.w, d0
    asl.l  d6, d0
    moveq  #0, d1
MenuVisual_WritePositiveReverseLoop:
    sub.l  d0, d1
    swap  d1
    move.w  d1, (a0)
    swap  d1
    suba.w  #0x4, a0
    dbra  d7, MenuVisual_WritePositiveReverseLoop
    rts
MenuVisual_WriteNegativeScroll:
    movea.w  #VScrollDefaultBuffer+0x2A, a0
    moveq  #0, d0
    move.w  SceneFrameCounter.w, d0
    asl.l  d6, d0
    asl.l  #0x3, d0
    moveq  #0, d1
MenuVisual_WriteNegativeForwardLoop:
    add.l  d0, d1
    swap  d1
    move.w  d1, (a0)
    swap  d1
    adda.w  #0x4, a0
    cmpa.w  #VScrollDefaultBuffer+0x5A, a0
    bmi.opt  MenuVisual_WriteNegativeForwardLoop
    movea.w  #VScrollDefaultBuffer+0x2A, a0
    moveq  #0, d0
    move.w  SceneFrameCounter.w, d0
    asl.l  d6, d0
    asl.l  #0x3, d0
    moveq  #0, d1
MenuVisual_WriteNegativeReverseLoop:
    sub.l  d0, d1
    swap  d1
    move.w  d1, (a0)
    swap  d1
    suba.w  #0x4, a0
    cmpa.w  #VScrollDefaultBuffer+0x02, a0
    bpl.opt  MenuVisual_WriteNegativeReverseLoop
    rts
MenuVisual_UpdateInputVisualParameters:
/*
 * Independent held Up/Down and A/B adjustments cancel when both are held.
 * Phase/parameter wrap to bytes; A/B also increment and wrap lane scales
 * at 25/73. The composer reinstalls its own scales, so these are separate
 * controls, not the OPTIONS main-list or CONFIG input path.
 */
    move.w  OptionsVisualInputParameter.w, d0
    btst  #PadButton_DownBit, Controller1_Held.w
    beq.opt  MenuVisual_CheckPhaseDecrease
    addq.w  #0x2, OptionsVisualPhase.w
MenuVisual_CheckPhaseDecrease:
    btst  #PadButton_UpBit, Controller1_Held.w
    beq.opt  MenuVisual_WrapPhase
    subq.w  #0x2, OptionsVisualPhase.w
MenuVisual_WrapPhase:
    andi.w  #MenuVisual_ByteWrapMask, OptionsVisualPhase.w
    btst  #PadButton_ABit, Controller1_Held.w
    beq.opt  MenuVisual_CheckParameterDecrease
    addi.w  #0x2, OptionsVisualInputParameter.w
MenuVisual_CheckParameterDecrease:
    btst  #PadButton_BBit, Controller1_Held.w
    beq.opt  MenuVisual_WrapParameter
    subi.w  #0x2, OptionsVisualInputParameter.w
MenuVisual_WrapParameter:
    andi.w  #MenuVisual_ByteWrapMask, OptionsVisualInputParameter.w
    btst  #PadButton_ABit, Controller1_Held.w
    beq.opt  MenuVisual_CheckLane1ScaleIncrease
    addi.w  #0x1, OptionsVisualLane0Scale.w
    cmpi.w  #0x19, OptionsVisualLane0Scale.w
    bmi.opt  MenuVisual_CheckLane1ScaleIncrease
    move.w  #0x0, OptionsVisualLane0Scale.w
MenuVisual_CheckLane1ScaleIncrease:
    btst  #PadButton_BBit, Controller1_Held.w
    beq.opt  MenuVisual_UpdateInputParametersReturn
    addi.w  #0x1, OptionsVisualLane1Scale.w
    cmpi.w  #0x49, OptionsVisualLane1Scale.w
    bmi.opt  MenuVisual_UpdateInputParametersReturn
    move.w  #0x0, OptionsVisualLane1Scale.w
MenuVisual_UpdateInputParametersReturn:
    rts

/*
 * @developer_asset assets/source/menu/options_visual_data.json $01C08A $01C18A
 */

/*
 * A 128-word symmetric curve indexed by the lane composers.  Its sampled
 * values are confirmed; the intended screen-space quantity remains unproven.
 */
MenuVisual_NumericCurveTable:
    .incbin "../../../assets/generated/menu/numeric_curve.bin"

/*
 * Options controller and five-phase page transition machine.
 * Natural input traces identify phase slot 3 ($0C) as OPTIONS. The five
 * phases below initialize and run the main list, slide to and run CONFIG,
 * then slide back. The visible main-list rows use A28A offsets 0,4,8,$C,$10.
 */

/*
 * Advance the selected OPTIONS/CONFIG phase. The caller supplies a valid
 * five-row phase offset; page input uses pressed latches, not held buttons.
 * @trash D0 D1 D2 D3 D4 D5 D6 D7 A0 A1 A2 A3 A4 A5 A6
 * @effect setup resets scene pools/buffers and uploads shared/page resources; frames queue tilemap text, flash palettes and sound; CONFIG writes persistent bindings; completed exit selects title/substate zero
 * @note No register inputs/results. SR may become $2300 during setup; CCR is not a result. Port traffic is setup/midpoint-only, not ordinary text rendering.
 * @note not inputs: D7 - the button bit numbers tested against the pressed byte are A/B/C indices 4..6
 */
OptionsMenu_DispatchPhase:
    move.w  GameStateSubstate.w, d0
    movea.l  OptionsMenu_PhaseTable(pc, d0.w), a0
    jmp  (a0)

OptionsMenu_PhaseTable:
    .4byte  OptionsMenu_Setup
    .4byte  OptionsMenu_HandleMainInput
    .4byte  OptionsMenu_SlideIntoConfig
    .4byte  OptionsMenu_HandleConfigInput
    .4byte  OptionsMenu_SlideBackToMain

OptionsMenu_Setup:
/*
 * Reset the scene, load the shared starfield/font and page glyphs, and queue
 * both title tile rows plus the exit prompt. A200 menu flash bytes survive
 * reset and are not cleared here. This returns before the first input frame.
 */
    jsr  SceneRuntime_Reset.l
/*
 * OPTIONS and GAME OVER / CONTINUE deliberately share this background,
 * four-line palette, and fixed Plane-B VScroll profile.
 */
    lea.l  GameOverContinue_BackgroundCommands.l, a0
    jsr  ImmediateCommandInterpreter_Run.l
    jsr  TitleMenu_LoadAuxTilesIfEnabled.l
    lea.l  OptionsMenu_MainCommandList(pc), a0
    vanilla_nop
    jsr  ImmediateCommandInterpreter_Run.l
    lea.l  GameOverContinue_PalettePointers.l, a0
    jsr  PaletteLoader_LoadFourLines.l
    jsr  Menu_InitializeVScrollDmaPattern.l
    clr.w  MenuSelectionOffset.w
    move.w  #0x81, OptionsMusicTestCommand.w
    move.w  #0xA0, OptionsSoundEffectTestCommand.w
    lea.l  OptionsMenu_EvenTileSequence(pc), a0
    vanilla_nop
    jsr  TilemapDmaQueue_AppendAttributedStream.l
    bsr.w  OptionsMenu_RenderMainList
    bset  #VDP_Mode2_DisplayEnabledBit, VdpRegisterCache_Mode2Value.w
    move.b  #0x80, DisplayUpdatesEnabled.w
    move.w  #0xFE00, PaletteTransitionStep.w
    move.w  #PaletteTransition_FullyFadedLevel, PaletteTransitionLevel.w
    move.b  #0x98, DeferredSoundCommand.w
    move.w  #0x12, DeferredSoundDelay.w
    move.w  #OptionsMenuPhase_HandleMainInput, GameStateSubstate.w
    rts
OptionsMenu_FinishReturnToMainList:
/*
 * Re-enter stable main-list input after CONFIG has slid away.
 */
    move.b  #0xBA, d0
    jsr  SoundCommandQueue_Enqueue.l
    move.w  #OptionsMenuPhase_HandleMainInput, GameStateSubstate.w
    rts

OptionsMenu_HandleMainInput:
/*
 * Stable CONFIG accepts Left/Right/A/B/C before testing Start; EXIT accepts
 * A/B/C, and Start otherwise exits from any row. Fade frames still update
 * row/value input and render. Exit initiation also finishes that frame.
 */
    tst.w  PaletteTransitionStep.w
    .if GH_FIX_OPTIONS_EXIT_FADE
    /* Fix: fade frames only render. The original also ran row/value input, so
     * a direction pressed while leaving still changed the setting (LEVEL). */
    bne.opt  OptionsMenu_RenderMainFrame
    .else
    bne.opt  OptionsMenu_UpdateMainFrame
    .endif
    tst.w  PaletteTransitionLevel.w
    bne.w  OptionsMenu_CompleteExit
    cmpi.w  #OptionsMenuRow_Exit, MenuSelectionOffset.w
    beq.opt  OptionsMenu_CheckExitActionButtons
    cmpi.w  #OptionsMenuRow_Config, MenuSelectionOffset.w
    bne.opt  OptionsMenu_CheckStartButton
    move.b  Controller1_Pressed.w, d0
    or.b  Controller2_Pressed.w, d0
    andi.b  #0x7C, d0
    bne.opt  OptionsMenu_BeginConfigTransition
    bra.opt  OptionsMenu_CheckStartButton
OptionsMenu_CheckExitActionButtons:
    move.b  Controller1_Pressed.w, d0
    or.b  Controller2_Pressed.w, d0
    andi.b  #0x70, d0
    bne.opt  OptionsMenu_BeginExit
OptionsMenu_CheckStartButton:
    move.b  Controller1_Pressed.w, d0
    or.b  Controller2_Pressed.w, d0
    btst  #PadButton_StartBit, d0
    beq.opt  OptionsMenu_UpdateMainFrame
OptionsMenu_BeginExit:
    move.w  #0x200, PaletteTransitionStep.w
    clr.w  PaletteTransitionLevel.w
    move.b  #Sfx_MenuAccept, d0
    jsr  SoundCommandQueue_Enqueue.l
    move.b  #Sound_FadeOut, d0
    jsr  SoundCommandQueue_Enqueue.l
OptionsMenu_UpdateMainFrame:
/*
 * Vertical input selects the row before its value/action handler runs.
 * Rendering queues Plane-A text transfers; it does not construct SAT records.
 */
    bsr.w  OptionsMenu_UpdateMainInput
OptionsMenu_RenderMainFrame:
    bsr.w  OptionsMenu_RenderMainList
    jmp  GameOverContinue_UpdatePaletteFlash.l
OptionsMenu_BeginConfigTransition:
/*
 * Begin the horizontal slide into CONFIG.
 */
    move.b  #0xD4, d0
    jsr  SoundCommandQueue_Enqueue.l
    move.w  #OptionsMenuPhase_SlideIntoConfig, GameStateSubstate.w

OptionsMenu_SlideIntoConfig:
/*
 * Step left by 16 pixels. Exact -256 replaces Plane-A/page glyphs and resets
 * both action rows. Exact -512 enters CONFIG and handles input immediately.
 * The offset must start on the 16-pixel grid; this is not a clamped tween.
 */
    move.w  OptionsMenuHorizontalOffset.w, d0
    subi.w  #OptionsSlide_Step, d0
    move.w  d0, OptionsMenuHorizontalOffset.w
    cmpi.w  #OptionsSlide_ConfigPosition, d0
    beq.opt  OptionsMenu_FinishOpenConfig
    cmpi.w  #OptionsSlide_Midpoint, d0
    bgt.opt  OptionsMenu_RenderMainDuringOpen
    blt.opt  OptionsMenu_RenderConfigDuringOpen
    jsr  VdpVram_ClearPlaneA.l
    lea.l  OptionsConfig_CommandList(pc), a0
    vanilla_nop
    jsr  ImmediateCommandInterpreter_Run.l
    clr.w  MenuSelectionOffset.w
    clr.w  OptionsControlConfigSelectionOffset.w
    lea.l  OptionsConfig_EvenTileSequence(pc), a0
    vanilla_nop
    jsr  TilemapDmaQueue_AppendAttributedStream.l
OptionsMenu_RenderConfigDuringOpen:
    bsr.w  OptionsConfig_RenderPlayer1
    bsr.w  OptionsConfig_RenderPlayer2
    jmp  GameOverContinue_UpdatePaletteFlash.l
OptionsMenu_RenderMainDuringOpen:
    bsr.w  OptionsMenu_RenderMainList
    jmp  GameOverContinue_UpdatePaletteFlash.l
OptionsMenu_FinishOpenConfig:
    move.b  #0xBA, d0
    jsr  SoundCommandQueue_Enqueue.l
    move.w  #OptionsMenuPhase_HandleConfigInput, GameStateSubstate.w

OptionsMenu_HandleConfigInput:
/*
 * Start leaves CONFIG; otherwise update both players' assignments and
 * redraw their shot/jump mappings.
 */
    move.b  Controller1_Pressed.w, d0
    or.b  Controller2_Pressed.w, d0
    btst  #PadButton_StartBit, d0
    bne.opt  OptionsMenu_BeginReturnTransition
    bsr.w  OptionsConfig_UpdatePlayers
    bsr.w  OptionsConfig_RenderPlayer1
    bsr.w  OptionsConfig_RenderPlayer2
    jmp  GameOverContinue_UpdatePaletteFlash.l
OptionsMenu_BeginReturnTransition:
    move.b  #0xD4, d0
    jsr  SoundCommandQueue_Enqueue.l
    move.w  #OptionsMenuPhase_SlideBackToMain, GameStateSubstate.w

OptionsMenu_SlideBackToMain:
/*
 * Step right on the same grid. The midpoint reinstalls the main page, selects
 * CONFIG and resets preview commands, but retains difficulty and bindings.
 * Reaching zero returns before rendering or flashing that frame.
 */
    move.w  OptionsMenuHorizontalOffset.w, d0
    addi.w  #OptionsSlide_Step, d0
    move.w  d0, OptionsMenuHorizontalOffset.w
    beq.w  OptionsMenu_FinishReturnToMainList
    cmpi.w  #OptionsSlide_Midpoint, d0
    bgt.opt  OptionsMenu_RenderMainDuringReturn
    blt.opt  OptionsMenu_RenderConfigDuringReturn
    jsr  VdpVram_ClearPlaneA.l
    lea.l  OptionsMenu_MainCommandList(pc), a0
    vanilla_nop
    jsr  ImmediateCommandInterpreter_Run.l
    move.w  #OptionsMenuRow_Config, MenuSelectionOffset.w
    move.w  #0x81, OptionsMusicTestCommand.w
    move.w  #0xA0, OptionsSoundEffectTestCommand.w
    lea.l  OptionsMenu_EvenTileSequence(pc), a0
    vanilla_nop
    jsr  TilemapDmaQueue_AppendAttributedStream.l
OptionsMenu_RenderMainDuringReturn:
    bsr.w  OptionsMenu_RenderMainList
    jmp  GameOverContinue_UpdatePaletteFlash.l
OptionsMenu_RenderConfigDuringReturn:
    bsr.w  OptionsConfig_RenderPlayer1
    bsr.w  OptionsConfig_RenderPlayer2
    jmp  GameOverContinue_UpdatePaletteFlash.l
OptionsMenu_CompleteExit:
/*
 * Publish title/substate zero after fade-out. Display/scroll teardown belongs
 * to the destination setup; this tail does not disable or reset them.
 */
    .if GH_SAVE_SETTINGS
    jsr  SaveSettings_Store.l
    .endif
    move.w  #GameState_TitleMenu, GameStateTableOffset.w
    clr.w  GameStateSubstate.w
    rts

/*
 * Main Options-list input handling.
 * Runtime input establishes the row order and visible values. Controller bits
 * use the Mega Drive order: Up/Down/Left/Right/B/C/A/Start in bits 0..7.
 */

OptionsMenu_UpdateMainInput:
    move.b  Controller1_Pressed.w, d7
    or.b  Controller2_Pressed.w, d7
    bsr.opt  OptionsMenu_UpdateSelectedRow
    move.w  MenuSelectionOffset.w, d0
    movea.l  OptionsMenu_RowHandlerTable(pc, d0.w), a0
    jmp  (a0)

OptionsMenu_RowHandlerTable:
/*
 * CONFIG and EXIT have no left/right value. Their activation is handled
 * by OptionsMenu_HandleMainInput rather than this per-row adjustment table.
 */
    .4byte  OptionsMenu_AdjustDifficulty
    .4byte  OptionsMenu_NoRowAdjustment
    .4byte  OptionsMenu_UpdateSoundTest
    .4byte  OptionsMenu_UpdateSoundEffectTest
    .if GH_EXTRA_CONTROLS
    .4byte  ExtraControls_AdjustShotChange
    .4byte  ExtraControls_AdjustSixButton
    .endif
    .4byte  OptionsMenu_NoRowAdjustment

OptionsMenu_NoRowAdjustment:
    rts
OptionsMenu_UpdateSelectedRow:
/*
 * Move through five rows in four-byte offsets and wrap. Down wins Up.
 */
    move.w  #OptionsMenuRow_Exit, d1
    move.w  MenuSelectionOffset.w, d2
    bsr.opt  OptionsMenu_ApplyVerticalInput
    move.w  d2, MenuSelectionOffset.w
    rts
OptionsMenu_ApplyVerticalInput:
    btst  #PadButton_DownBit, d7
    beq.opt  OptionsMenu_CheckPreviousRow
    move.b  #Sfx_MenuCursor, d0
    jsr  SoundCommandQueue_Enqueue.l
    addq.w  #0x4, d2
    cmp.w  d1, d2
    ble.opt  OptionsMenu_ApplyVerticalInputReturn
    clr.w  d2
    rts
OptionsMenu_CheckPreviousRow:
    btst  #PadButton_UpBit, d7
    beq.opt  OptionsMenu_ApplyVerticalInputReturn
    move.b  #Sfx_MenuCursor, d0
    jsr  SoundCommandQueue_Enqueue.l
    subq.w  #0x4, d2
    bpl.opt  OptionsMenu_ApplyVerticalInputReturn
    move.w  d1, d2
OptionsMenu_ApplyVerticalInputReturn:
    rts

OptionsMenu_AdjustDifficulty:
/*
 * The system word stores 0/2/4/6. Doubling it produces the four-byte
 * pointer-table offset used by the renderer and the wrap helper.
 */
    move.w  #0xC, d1
    move.w  OptionsDifficultySetting.w, d2
    asl.w  #0x1, d2
    bsr.opt  OptionsMenu_AdjustDifficultyIndex
    asr.w  #0x1, d2
    move.w  d2, OptionsDifficultySetting.w
    rts
OptionsMenu_AdjustDifficultyIndex:
    btst  #PadButton_RightBit, d7
    beq.opt  OptionsMenu_CheckDifficultyDecrease
    move.b  #Sfx_MenuCursor, d0
    jsr  SoundCommandQueue_Enqueue.l
    addq.w  #0x4, d2
    cmp.w  d1, d2
    ble.opt  OptionsMenu_AdjustDifficultyReturn
    clr.w  d2
    rts
OptionsMenu_CheckDifficultyDecrease:
    btst  #PadButton_LeftBit, d7
    beq.opt  OptionsMenu_AdjustDifficultyReturn
    move.b  #Sfx_MenuCursor, d0
    jsr  SoundCommandQueue_Enqueue.l
    subq.w  #0x4, d2
    bpl.opt  OptionsMenu_AdjustDifficultyReturn
    move.w  d1, d2
OptionsMenu_AdjustDifficultyReturn:
    rts

OptionsMenu_UpdateSoundTest:
/*
 * Left/right wraps the selectable driver command through $81-$99.
 * Right wins Left. Actions have priority C > B > A: A/C submits the command,
 * while B sends $F9; simultaneous A+B stops, B+C plays.
 */
    bsr.opt  OptionsMenu_AdjustSoundTestValue
    btst  #PadButton_CBit, d7
    bne.opt  OptionsMenu_PlaySelectedMusic
    btst  #PadButton_BBit, d7
    bne.opt  OptionsMenu_StopMusic
    btst  #PadButton_ABit, d7
    bne.opt  OptionsMenu_PlaySelectedMusic
    rts
OptionsMenu_PlaySelectedMusic:
    move.b  OptionsMusicTestCommandByte.w, d0
    jmp  SoundCommandQueue_Enqueue.l
OptionsMenu_StopMusic:
    move.b  #Sound_StopAll, d0
    jmp  SoundCommandQueue_Enqueue.l
OptionsMenu_AdjustSoundTestValue:
    move.w  OptionsMusicTestCommand.w, d1
    btst  #PadButton_RightBit, d7
    beq.opt  OptionsMenu_CheckMusicDecrease
    move.b  #Sfx_MenuCursor, d0
    jsr  SoundCommandQueue_Enqueue.l
    addq.w  #0x1, d1
    cmpi.w  #0x99, d1
    ble.opt  OptionsMenu_StoreMusicCommand
    move.w  #0x81, d1
    bra.opt  OptionsMenu_StoreMusicCommand
OptionsMenu_CheckMusicDecrease:
    btst  #PadButton_LeftBit, d7
    beq.opt  OptionsMenu_AdjustMusicReturn
    move.b  #Sfx_MenuCursor, d0
    jsr  SoundCommandQueue_Enqueue.l
    subq.w  #0x1, d1
    cmpi.w  #0x81, d1
    bge.opt  OptionsMenu_StoreMusicCommand
    move.w  #0x99, d1
OptionsMenu_StoreMusicCommand:
    move.w  d1, OptionsMusicTestCommand.w
OptionsMenu_AdjustMusicReturn:
    rts

OptionsMenu_UpdateSoundEffectTest:
/*
 * Right/Left wraps $A0-$F1; the renderer displays the raw command in hex.
 * The $9B shortcut compares the HIGH byte of DeferredSoundDelay, because
 * CMP.B uses the word's base address. Delay $0002 does not meet that check.
 * When it does match, the shortcut preempts C/B/A and leaves the delay alone.
 */
    bsr.opt  OptionsMenu_AdjustSoundEffectTestValue
    move.b  DeferredSoundCommand.w, d0
    cmp.b  OptionsSoundEffectTestCommandByte.w, d0
    bne.opt  OptionsMenu_CheckSoundEffectButtons
    cmpi.b  #0x1, DeferredSoundDelay.w
    bne.opt  OptionsMenu_CheckSoundEffectButtons
    move.b  #0x9B, d0
    jmp  SoundCommandQueue_Enqueue.l
OptionsMenu_CheckSoundEffectButtons:
    .if GH_FIX_SOUND_TEST_STOP
/* Fix: B also cancels the effect C/A deferred two ticks ago. The original only
 * queued the stop command, so an effect requested just before still started. */
.LFix_SoundTestStop:
    btst  #PadButton_CBit, d7
    bne.s  OptionsMenu_QueueSelectedSoundEffect
    btst  #PadButton_BBit, d7
    bne.s  OptionsMenu_CancelSoundEffect
    btst  #PadButton_ABit, d7
    bne.s  OptionsMenu_QueueSelectedSoundEffect
    rts
OptionsMenu_CancelSoundEffect:
    clr.b  DeferredSoundCommand.w
    bra.s  OptionsMenu_StopSoundEffect
OptionsMenu_QueueSelectedSoundEffect:
    move.b  OptionsSoundEffectTestCommandByte.w, DeferredSoundCommand.w
    move.w  #0x2, DeferredSoundDelay.w
OptionsMenu_StopSoundEffect:
    move.b  #Sound_StopAll, d0
    jmp  SoundCommandQueue_Enqueue.l
    fix_pad .LFix_SoundTestStop, 48
    .else
    btst  #PadButton_CBit, d7
    bne.opt  OptionsMenu_QueueSelectedSoundEffect
    btst  #PadButton_BBit, d7
    bne.opt  OptionsMenu_StopSoundEffect
    btst  #PadButton_ABit, d7
    bne.opt  OptionsMenu_QueueSelectedSoundEffect
    rts
OptionsMenu_QueueSelectedSoundEffect:
/*
 * Store a two-tick deferred effect and immediately submit $F9 via the shared
 * stop tail. The outer scheduler owns countdown/publication.
 */
    move.b  OptionsSoundEffectTestCommandByte.w, DeferredSoundCommand.w
    move.w  #0x2, DeferredSoundDelay.w
OptionsMenu_StopSoundEffect:
    move.b  #Sound_StopAll, d0
    jmp  SoundCommandQueue_Enqueue.l
    .endif
OptionsMenu_AdjustSoundEffectTestValue:
    move.w  OptionsSoundEffectTestCommand.w, d1
    btst  #PadButton_RightBit, d7
    beq.opt  OptionsMenu_CheckSoundEffectDecrease
    move.b  #Sfx_MenuCursor, d0
    jsr  SoundCommandQueue_Enqueue.l
    addq.w  #0x1, d1
    cmpi.w  #0xF1, d1
    ble.opt  OptionsMenu_StoreSoundEffectCommand
    move.w  #0xA0, d1
    bra.opt  OptionsMenu_StoreSoundEffectCommand
OptionsMenu_CheckSoundEffectDecrease:
    btst  #PadButton_LeftBit, d7
    beq.opt  OptionsMenu_AdjustSoundEffectReturn
    move.b  #Sfx_MenuCursor, d0
    jsr  SoundCommandQueue_Enqueue.l
    subq.w  #0x1, d1
    cmpi.w  #0xA0, d1
    bge.opt  OptionsMenu_StoreSoundEffectCommand
    move.w  #0xF1, d1
OptionsMenu_StoreSoundEffectCommand:
    move.w  d1, OptionsSoundEffectTestCommand.w
OptionsMenu_AdjustSoundEffectReturn:
    rts

/*
 * Per-player CONFIG input and one-to-one A/B/C assignment rules.
 * The CONFIG page exposes SELECT / SHOT / JUMP for each player. Runtime
 * captures confirm that changing one assignment swaps the displaced button
 * into the other action, preserving a one-to-one A/B/C mapping.
 */

OptionsConfig_UpdatePlayers:
/*
 * P1 and P2 use independent pads and selected-row words. Their assignment
 * bytes are interleaved: P1 at FF20/FF22/FF24, P2 at FF21/FF23/FF25.
 */
    move.b  Controller1_Pressed.w, d7
    move.w  MenuSelectionOffset.w, d2
    bsr.opt  OptionsConfig_UpdateSelectedAction
    move.w  d2, MenuSelectionOffset.w
    lea.l  Controller1_SelectSourceBit.w, a0
    bsr.opt  OptionsConfig_AdjustButtonAssignment
    move.b  Controller2_Pressed.w, d7
    move.w  OptionsControlConfigSelectionOffset.w, d2
    bsr.opt  OptionsConfig_UpdateSelectedAction
    move.w  d2, OptionsControlConfigSelectionOffset.w
    lea.l  Controller2_SelectSourceBit.w, a0
    bsr.opt  OptionsConfig_AdjustButtonAssignment
    rts

OptionsConfig_UpdateSelectedAction:
/*
 * Three rows use offsets 0, 4, 8; Down wins Up and wraps at either end.
 */
    move.w  #OptionsConfigRow_Jump, d1
    btst  #PadButton_DownBit, d7
    beq.opt  OptionsConfig_CheckPreviousAction
    move.b  #Sfx_MenuCursor, d0
    jsr  SoundCommandQueue_Enqueue.l
    addq.w  #0x4, d2
    cmp.w  d1, d2
    ble.opt  OptionsConfig_UpdateSelectedActionReturn
    clr.w  d2
    rts
OptionsConfig_CheckPreviousAction:
    btst  #PadButton_UpBit, d7
    beq.opt  OptionsConfig_UpdateSelectedActionReturn
    move.b  #Sfx_MenuCursor, d0
    jsr  SoundCommandQueue_Enqueue.l
    subq.w  #0x4, d2
    bpl.opt  OptionsConfig_UpdateSelectedActionReturn
    move.w  d1, d2
OptionsConfig_UpdateSelectedActionReturn:
    rts

OptionsConfig_AdjustButtonAssignment:
/*
 * Convert the selected row offset to one of a0+0/a0+2/a0+4. A direct
 * A/B/C selects bit index 6/4/5, with A > B > C > Right > Left priority.
 * Exchange the old binding into the first matching other action. Valid
 * permutations remain one-to-one; malformed duplicates are not repaired.
 * Even reselecting the existing button queues $AD. Only D1/D2 low bytes are
 * loaded; their high bytes are scratch, not normalized binding outputs.
 */
    subq.w  #OptionsConfigRow_Shot, d2
    beq.opt  OptionsConfig_UpdateShotAction
    bpl.w  OptionsConfig_UpdateJumpAction
    move.b  ControllerBinding_Select(a0), d2
    move.b  #PadButton_ABit, d1
    btst  d1, d7
    bne.opt  OptionsConfig_ApplySelectButton
    move.b  #PadButton_BBit, d1
    btst  d1, d7
    bne.opt  OptionsConfig_ApplySelectButton
    move.b  #PadButton_CBit, d1
    btst  d1, d7
    bne.opt  OptionsConfig_ApplySelectButton
    btst  #PadButton_RightBit, d7
    bne.opt  OptionsConfig_SelectNextForSelectAction
    btst  #PadButton_LeftBit, d7
    bne.opt  OptionsConfig_SelectPreviousForSelectAction
    rts
OptionsConfig_SelectNextForSelectAction:
    bsr.w  OptionsConfig_NextButton
    bra.opt  OptionsConfig_ApplySelectButton
OptionsConfig_SelectPreviousForSelectAction:
    bsr.w  OptionsConfig_PreviousButton
OptionsConfig_ApplySelectButton:
    move.b  #Sfx_MenuCursor, d0
    jsr  SoundCommandQueue_Enqueue.l
    move.b  d1, ControllerBinding_Select(a0)
    cmp.b  ControllerBinding_Shot(a0), d1
    beq.opt  OptionsConfig_SwapSelectWithShot
    cmp.b  ControllerBinding_Jump(a0), d1
    bne.opt  OptionsConfig_ApplySelectButtonReturn
    move.b  d2, ControllerBinding_Jump(a0)
    rts
OptionsConfig_SwapSelectWithShot:
    move.b  d2, ControllerBinding_Shot(a0)
OptionsConfig_ApplySelectButtonReturn:
    rts
OptionsConfig_UpdateShotAction:
    move.b  ControllerBinding_Shot(a0), d2
    move.b  #PadButton_ABit, d1
    btst  d1, d7
    bne.opt  OptionsConfig_ApplyShotButton
    move.b  #PadButton_BBit, d1
    btst  d1, d7
    bne.opt  OptionsConfig_ApplyShotButton
    move.b  #PadButton_CBit, d1
    btst  d1, d7
    bne.opt  OptionsConfig_ApplyShotButton
    btst  #PadButton_RightBit, d7
    bne.opt  OptionsConfig_SelectNextForShotAction
    btst  #PadButton_LeftBit, d7
    bne.opt  OptionsConfig_SelectPreviousForShotAction
    rts
OptionsConfig_SelectNextForShotAction:
    bsr.opt  OptionsConfig_NextButton
    bra.opt  OptionsConfig_ApplyShotButton
OptionsConfig_SelectPreviousForShotAction:
    bsr.w  OptionsConfig_PreviousButton
OptionsConfig_ApplyShotButton:
    move.b  #Sfx_MenuCursor, d0
    jsr  SoundCommandQueue_Enqueue.l
    move.b  d1, ControllerBinding_Shot(a0)
    cmp.b  ControllerBinding_Select(a0), d1
    beq.opt  OptionsConfig_SwapShotWithSelect
    cmp.b  ControllerBinding_Jump(a0), d1
    bne.opt  OptionsConfig_ApplyShotButtonReturn
    move.b  d2, ControllerBinding_Jump(a0)
    rts
OptionsConfig_SwapShotWithSelect:
    move.b  d2, ControllerBinding_Select(a0)
OptionsConfig_ApplyShotButtonReturn:
    rts
OptionsConfig_UpdateJumpAction:
    move.b  ControllerBinding_Jump(a0), d2
    move.b  #PadButton_ABit, d1
    btst  d1, d7
    bne.opt  OptionsConfig_ApplyJumpButton
    move.b  #PadButton_BBit, d1
    btst  d1, d7
    bne.opt  OptionsConfig_ApplyJumpButton
    move.b  #PadButton_CBit, d1
    btst  d1, d7
    bne.opt  OptionsConfig_ApplyJumpButton
    btst  #PadButton_RightBit, d7
    bne.opt  OptionsConfig_SelectNextForJumpAction
    btst  #PadButton_LeftBit, d7
    bne.opt  OptionsConfig_SelectPreviousForJumpAction
    rts
OptionsConfig_SelectNextForJumpAction:
    bsr.opt  OptionsConfig_NextButton
    bra.opt  OptionsConfig_ApplyJumpButton
OptionsConfig_SelectPreviousForJumpAction:
    bsr.opt  OptionsConfig_PreviousButton
OptionsConfig_ApplyJumpButton:
    move.b  #Sfx_MenuCursor, d0
    jsr  SoundCommandQueue_Enqueue.l
    move.b  d1, ControllerBinding_Jump(a0)
    cmp.b  ControllerBinding_Select(a0), d1
    beq.opt  OptionsConfig_SwapJumpWithSelect
    cmp.b  ControllerBinding_Shot(a0), d1
    bne.opt  OptionsConfig_ApplyJumpButtonReturn
    move.b  d2, ControllerBinding_Shot(a0)
    rts
OptionsConfig_SwapJumpWithSelect:
    move.b  d2, ControllerBinding_Select(a0)
OptionsConfig_ApplyJumpButtonReturn:
    rts

OptionsConfig_NextButton:
/*
 * Cycle A(6) -> B(4) -> C(5) -> A(6).
 */
    cmpi.b  #PadButton_ABit, d2
    beq.opt  OptionsConfig_NextButtonFromA
    cmpi.b  #PadButton_BBit, d2
    beq.opt  OptionsConfig_NextButtonFromB
    move.b  #PadButton_ABit, d1
    rts
OptionsConfig_NextButtonFromB:
    move.b  #PadButton_CBit, d1
    rts
OptionsConfig_NextButtonFromA:
    move.b  #PadButton_BBit, d1
    rts

OptionsConfig_PreviousButton:
/*
 * Cycle A(6) -> C(5) -> B(4) -> A(6).
 */
    cmpi.b  #PadButton_ABit, d2
    beq.opt  OptionsConfig_PreviousButtonFromA
    cmpi.b  #PadButton_BBit, d2
    beq.opt  OptionsConfig_PreviousButtonFromB
    move.b  #PadButton_BBit, d1
    rts
OptionsConfig_PreviousButtonFromB:
    move.b  #PadButton_ABit, d1
    rts
OptionsConfig_PreviousButtonFromA:
    move.b  #PadButton_CBit, d1
    rts

/*
 * Main Options-list rendering.
 * These routines rebuild the five visible OPTIONS rows every frame. BizHawk
 * captures confirm the text identities and that A28A uses row offsets
 * 0/4/8/$C/$10. Highlighting changes the text attribute in d0.
 */

OptionsMenu_RenderMainList:
    bsr.opt  OptionsMenu_RenderLevelRow
    bsr.opt  OptionsMenu_RenderConfigRow
    bsr.opt  OptionsMenu_RenderSoundTestRow
    bsr.w  OptionsMenu_RenderSoundEffectTestRow
    .if GH_EXTRA_CONTROLS
    jsr  ExtraControls_RenderRows.l
    .endif
    bra.w  OptionsMenu_RenderExitRow
OptionsMenu_RenderLevelRow:
/*
 * LEVEL is followed by EASY/NORMAL/HARD/EXPERT according to the setting
 * OPTIONS keeps in OptionsDifficultySetting.
 */
    move.w  #OptionsText_NormalAttributes, d0
    cmpi.w  #OptionsMenuRow_Level, MenuSelectionOffset.w
    bne.opt  OptionsMenu_RenderLevelText
    move.w  #OptionsText_SelectedAttributes, d0
OptionsMenu_RenderLevelText:
    lea.l  OptionsMenu_LevelText(pc), a0
    vanilla_nop
    jsr  TilemapDmaQueue_AppendUniformStream.l
    move.w  OptionsDifficultySetting.w, d1
    asl.w  #0x1, d1
    movea.l  OptionsMenu_DifficultyTextTable(pc, d1.w), a0
    jmp  TilemapDmaQueue_AppendUniformStream.l

OptionsMenu_DifficultyTextTable:
    .4byte  OptionsMenu_EasyText
    .4byte  OptionsMenu_NormalText
    .4byte  OptionsMenu_HardText
    .4byte  OptionsMenu_ExpertText

OptionsMenu_RenderConfigRow:
    move.w  #OptionsText_NormalAttributes, d0
    cmpi.w  #OptionsMenuRow_Config, MenuSelectionOffset.w
    bne.opt  OptionsMenu_RenderConfigText
    move.w  #OptionsText_SelectedAttributes, d0
OptionsMenu_RenderConfigText:
    lea.l  OptionsMenu_ConfigText(pc), a0
    vanilla_nop
    jmp  TilemapDmaQueue_AppendUniformStream.l
OptionsMenu_RenderSoundTestRow:
/*
 * Render the selected music command as two hexadecimal digits.
 */
    move.w  #OptionsText_NormalAttributes, d0
    cmpi.w  #OptionsMenuRow_Music, MenuSelectionOffset.w
    bne.opt  OptionsMenu_RenderSoundTestText
    move.w  #OptionsText_SelectedAttributes, d0
OptionsMenu_RenderSoundTestText:
    lea.l  OptionsMenu_SoundTestText(pc), a0
    vanilla_nop
    jsr  TilemapDmaQueue_AppendUniformStream.l
    move.w  OptionsMusicTestCommand.w, d1
    move.l  #VDP_Command_DmaWriteVRAM(GameVram_PlaneA+0x630), d2
    move.w  #0x2, d3
    jmp  TilemapDmaQueue_AppendHexValue.l
OptionsMenu_RenderSoundEffectTestRow:
/*
 * Render the selected sound-effect command through the shared two-digit
 * numeric renderer at $001A10.
 */
    move.w  #OptionsText_NormalAttributes, d0
    cmpi.w  #OptionsMenuRow_SoundEffect, MenuSelectionOffset.w
    bne.opt  OptionsMenu_RenderSoundEffectTestText
    move.w  #OptionsText_SelectedAttributes, d0
OptionsMenu_RenderSoundEffectTestText:
    lea.l  OptionsMenu_SoundEffectTestText(pc), a0
    vanilla_nop
    jsr  TilemapDmaQueue_AppendUniformStream.l
    move.w  OptionsSoundEffectTestCommand.w, d1
    move.l  #VDP_Command_DmaWriteVRAM(GameVram_PlaneA+0x730), d2
    move.w  #0x2, d3
    jmp  TilemapDmaQueue_AppendHexValue.l
OptionsMenu_RenderExitRow:
    move.w  #OptionsText_NormalAttributes, d0
    cmpi.w  #OptionsMenuRow_Exit, MenuSelectionOffset.w
    bne.opt  OptionsMenu_RenderExitText
    move.w  #OptionsText_SelectedAttributes, d0
OptionsMenu_RenderExitText:
    .if GH_EXTRA_CONTROLS
    lea.l  ExtraControls_ExitText.l, a0    /* EXIT, two rows lower */
    .else
    lea.l  OptionsMenu_ExitText(pc), a0
    vanilla_nop
    .endif
    jmp  TilemapDmaQueue_AppendUniformStream.l

/* @developer_asset assets/source/menu/options_tile_streams.json $01C8AC $01C8C2 */
OptionsMenu_EvenTileSequence:
    .incbin "../../../assets/generated/menu/options_tile_streams/options_even_tile_sequence.bin"

/* @developer_asset assets/source/menu/options_tile_streams.json $01C8C2 $01C8D8 */
OptionsMenu_OddTileSequence:
    .incbin "../../../assets/generated/menu/options_tile_streams/options_odd_tile_sequence.bin"

/* @developer_asset assets/source/menu/options_tile_streams.json $01C8D8 $01C8F2 */
OptionsMenu_ExitPromptText:
    .incbin "../../../assets/generated/menu/options_tile_streams/options_exit_prompt_text.bin"

/* @developer_asset assets/source/menu/options_tile_streams.json $01C8F2 $01C8FC */
OptionsMenu_LevelText:
    .incbin "../../../assets/generated/menu/options_tile_streams/options_level_text.bin"

/* @developer_asset assets/source/menu/options_tile_streams.json $01C8FC $01C908 */
OptionsMenu_ConfigText:
    .incbin "../../../assets/generated/menu/options_tile_streams/options_config_text.bin"

/* @developer_asset assets/source/menu/options_tile_streams.json $01C908 $01C918 */
OptionsMenu_SoundTestText:
    .incbin "../../../assets/generated/menu/options_tile_streams/options_sound_test_text.bin"

/* @developer_asset assets/source/menu/options_tile_streams.json $01C918 $01C928 */
OptionsMenu_SoundEffectTestText:
    .incbin "../../../assets/generated/menu/options_tile_streams/options_sound_effect_test_text.bin"

/* @developer_asset assets/source/menu/options_tile_streams.json $01C928 $01C932 */
OptionsMenu_ExitText:
    .incbin "../../../assets/generated/menu/options_tile_streams/options_exit_text.bin"

/* @developer_asset assets/source/menu/options_tile_streams.json $01C932 $01C93E */
OptionsMenu_EasyText:
    .incbin "../../../assets/generated/menu/options_tile_streams/options_easy_text.bin"

/* @developer_asset assets/source/menu/options_tile_streams.json $01C93E $01C94A */
OptionsMenu_NormalText:
    .incbin "../../../assets/generated/menu/options_tile_streams/options_normal_text.bin"

/* @developer_asset assets/source/menu/options_tile_streams.json $01C94A $01C956 */
OptionsMenu_HardText:
    .incbin "../../../assets/generated/menu/options_tile_streams/options_hard_text.bin"

/* @developer_asset assets/source/menu/options_tile_streams.json $01C956 $01C962 */
OptionsMenu_ExpertText:
    .incbin "../../../assets/generated/menu/options_tile_streams/options_expert_text.bin"

/*
 * CONFIG rendering and the command lists for both pages.
 * Natural CONFIG captures identify both player columns and all SELECT/SHOT/JUMP
 * rows. The two command lists load the main OPTIONS and CONFIG tile sets.
 */

OptionsMenu_MainCommandList:
/*
 * Seven length-prefixed four-tile glyphs spell OPTIONS at tile base $0100.
 */
    .2byte  CommandOpcode_CopyToVram
    .4byte  SharedGlyph_O
    .2byte  0x2000
    .2byte  CommandOpcode_CopyToVram
    .4byte  SharedGlyph_P
    .2byte  0x2080
    .2byte  CommandOpcode_CopyToVram
    .4byte  SharedGlyph_T
    .2byte  0x2100
    .2byte  CommandOpcode_CopyToVram
    .4byte  SharedGlyph_I
    .2byte  0x2180
    .2byte  CommandOpcode_CopyToVram
    .4byte  SharedGlyph_O
    .2byte  0x2200
    .2byte  CommandOpcode_CopyToVram
    .4byte  SharedGlyph_N
    .2byte  0x2280
    .2byte  CommandOpcode_CopyToVram
    .4byte  SharedGlyph_S
    .2byte  0x2300
    .2byte  CommandList_End

OptionsConfig_RenderPlayer1:
    bsr.opt  OptionsConfig_RenderPlayer1Select
    bsr.opt  OptionsConfig_RenderPlayer1Shot
    bra.opt  OptionsConfig_RenderPlayer1Jump

OptionsConfig_RenderPlayer1Select:
    move.w  #OptionsText_NormalAttributes, d0
    cmpi.w  #OptionsConfigRow_Select, MenuSelectionOffset.w
    bne.opt  OptionsConfig_RenderPlayer1SelectText
    move.w  #OptionsText_SelectedAttributes, d0
OptionsConfig_RenderPlayer1SelectText:
    lea.l  OptionsConfig_Player1SelectText(pc), a0
    vanilla_nop
    jsr  TilemapDmaQueue_AppendUniformStream.l
    move.b  Controller1_SelectSourceBit.w, d1
    bsr.opt  OptionsConfig_ButtonIndexToGlyph
    move.l  #VDP_Command_DmaWriteVRAM(GameVram_PlaneA+0x59E), d2
    move.w  #0x1, d3
    jmp  TilemapDmaQueue_AppendHexValue.l

OptionsConfig_RenderPlayer1Shot:
    move.w  #OptionsText_NormalAttributes, d0
    cmpi.w  #OptionsConfigRow_Shot, MenuSelectionOffset.w
    bne.opt  OptionsConfig_RenderPlayer1ShotText
    move.w  #OptionsText_SelectedAttributes, d0
OptionsConfig_RenderPlayer1ShotText:
    lea.l  OptionsConfig_Player1ShotText(pc), a0
    vanilla_nop
    jsr  TilemapDmaQueue_AppendUniformStream.l
    move.b  Controller1_ShotSourceBit.w, d1
    bsr.opt  OptionsConfig_ButtonIndexToGlyph
    move.l  #VDP_Command_DmaWriteVRAM(GameVram_PlaneA+0x69E), d2
    move.w  #0x1, d3
    jmp  TilemapDmaQueue_AppendHexValue.l

OptionsConfig_RenderPlayer1Jump:
    move.w  #OptionsText_NormalAttributes, d0
    cmpi.w  #OptionsConfigRow_Jump, MenuSelectionOffset.w
    bne.opt  OptionsConfig_RenderPlayer1JumpText
    move.w  #OptionsText_SelectedAttributes, d0
OptionsConfig_RenderPlayer1JumpText:
    lea.l  OptionsConfig_Player1JumpText(pc), a0
    vanilla_nop
    jsr  TilemapDmaQueue_AppendUniformStream.l
    move.b  Controller1_JumpSourceBit.w, d1
    bsr.opt  OptionsConfig_ButtonIndexToGlyph
    move.l  #VDP_Command_DmaWriteVRAM(GameVram_PlaneA+0x79E), d2
    move.w  #0x1, d3
    jmp  TilemapDmaQueue_AppendHexValue.l

OptionsConfig_ButtonIndexToGlyph:
/*
 * Assignment bit indices A=6, B=4, C=5 become numeric-renderer glyphs
 * $0A/$0B/$0C, which the runtime capture displays as A/B/C.
 */
    cmpi.b  #PadButton_ABit, d1
    beq.opt  OptionsConfig_ButtonGlyphA
    cmpi.b  #PadButton_BBit, d1
    beq.opt  OptionsConfig_ButtonGlyphB
    move.b  #0xC, d1
    rts
OptionsConfig_ButtonGlyphB:
    move.b  #0xB, d1
    rts
OptionsConfig_ButtonGlyphA:
    move.b  #0xA, d1
    rts

OptionsConfig_RenderPlayer2:
    bsr.opt  OptionsConfig_RenderPlayer2Select
    bsr.opt  OptionsConfig_RenderPlayer2Shot
    bra.opt  OptionsConfig_RenderPlayer2Jump

OptionsConfig_RenderPlayer2Select:
    move.w  #OptionsText_NormalAttributes, d0
    cmpi.w  #OptionsConfigRow_Select, OptionsControlConfigSelectionOffset.w
    bne.opt  OptionsConfig_RenderPlayer2SelectText
    move.w  #OptionsText_SelectedAttributes, d0
OptionsConfig_RenderPlayer2SelectText:
    lea.l  OptionsConfig_Player2SelectText(pc), a0
    vanilla_nop
    jsr  TilemapDmaQueue_AppendUniformStream.l
    move.b  Controller2_SelectSourceBit.w, d1
    bsr.s  OptionsConfig_ButtonIndexToGlyph
    move.l  #VDP_Command_DmaWriteVRAM(GameVram_PlaneA+0x5BE), d2
    move.w  #0x1, d3
    jmp  TilemapDmaQueue_AppendHexValue.l

OptionsConfig_RenderPlayer2Shot:
    move.w  #OptionsText_NormalAttributes, d0
    cmpi.w  #OptionsConfigRow_Shot, OptionsControlConfigSelectionOffset.w
    bne.opt  OptionsConfig_RenderPlayer2ShotText
    move.w  #OptionsText_SelectedAttributes, d0
OptionsConfig_RenderPlayer2ShotText:
    lea.l  OptionsConfig_Player2ShotText(pc), a0
    vanilla_nop
    jsr  TilemapDmaQueue_AppendUniformStream.l
    move.b  Controller2_ShotSourceBit.w, d1
    bsr.opt  OptionsConfig_ButtonIndexToGlyph
    move.l  #VDP_Command_DmaWriteVRAM(GameVram_PlaneA+0x6BE), d2
    move.w  #0x1, d3
    jmp  TilemapDmaQueue_AppendHexValue.l

OptionsConfig_RenderPlayer2Jump:
    move.w  #OptionsText_NormalAttributes, d0
    cmpi.w  #OptionsConfigRow_Jump, OptionsControlConfigSelectionOffset.w
    bne.opt  OptionsConfig_RenderPlayer2JumpText
    move.w  #OptionsText_SelectedAttributes, d0
OptionsConfig_RenderPlayer2JumpText:
    lea.l  OptionsConfig_Player2JumpText(pc), a0
    vanilla_nop
    jsr  TilemapDmaQueue_AppendUniformStream.l
    move.b  Controller2_JumpSourceBit.w, d1
    bsr.w  OptionsConfig_ButtonIndexToGlyph
    move.l  #VDP_Command_DmaWriteVRAM(GameVram_PlaneA+0x7BE), d2
    move.w  #0x1, d3
    jmp  TilemapDmaQueue_AppendHexValue.l

/* @developer_asset assets/source/menu/options_tile_streams.json $01CB18 $01CB2C */
OptionsConfig_EvenTileSequence:
    .incbin "../../../assets/generated/menu/options_tile_streams/options_config_even_tiles.bin"

/* @developer_asset assets/source/menu/options_tile_streams.json $01CB2C $01CB40 */
OptionsConfig_OddTileSequence:
    .incbin "../../../assets/generated/menu/options_tile_streams/options_config_odd_tiles.bin"

/* @developer_asset assets/source/menu/options_tile_streams.json $01CB40 $01CB50 */
OptionsConfig_Player1Heading:
    .incbin "../../../assets/generated/menu/options_tile_streams/options_config_player1_heading.bin"

/* @developer_asset assets/source/menu/options_tile_streams.json $01CB50 $01CB60 */
OptionsConfig_Player2Heading:
    .incbin "../../../assets/generated/menu/options_tile_streams/options_config_player2_heading.bin"

/* @developer_asset assets/source/menu/options_tile_streams.json $01CB60 $01CB7A */
OptionsConfig_ExitPrompt:
    .incbin "../../../assets/generated/menu/options_tile_streams/options_config_exit_prompt.bin"

/* @developer_asset assets/source/menu/options_tile_streams.json $01CB7A $01CB86 */
OptionsConfig_Player1SelectText:
    .incbin "../../../assets/generated/menu/options_tile_streams/options_config_player1_select_text.bin"

/* @developer_asset assets/source/menu/options_tile_streams.json $01CB86 $01CB92 */
OptionsConfig_Player2SelectText:
    .incbin "../../../assets/generated/menu/options_tile_streams/options_config_player2_select_text.bin"

/* @developer_asset assets/source/menu/options_tile_streams.json $01CB92 $01CB9C */
OptionsConfig_Player1ShotText:
    .incbin "../../../assets/generated/menu/options_tile_streams/options_config_player1_shot_text.bin"

/* @developer_asset assets/source/menu/options_tile_streams.json $01CB9C $01CBA6 */
OptionsConfig_Player2ShotText:
    .incbin "../../../assets/generated/menu/options_tile_streams/options_config_player2_shot_text.bin"

/* @developer_asset assets/source/menu/options_tile_streams.json $01CBA6 $01CBB0 */
OptionsConfig_Player1JumpText:
    .incbin "../../../assets/generated/menu/options_tile_streams/options_config_player1_jump_text.bin"

/* @developer_asset assets/source/menu/options_tile_streams.json $01CBB0 $01CBBA */
OptionsConfig_Player2JumpText:
    .incbin "../../../assets/generated/menu/options_tile_streams/options_config_player2_jump_text.bin"

OptionsConfig_CommandList:
/*
 * Six four-tile glyphs spell CONFIG; the period is only one tile. Its trailing
 * three tiles are not overwritten by this list. Native lengths own the copy.
 */
    .2byte  CommandOpcode_CopyToVram
    .4byte  SharedGlyph_C
    .2byte  0x2000
    .2byte  CommandOpcode_CopyToVram
    .4byte  SharedGlyph_O
    .2byte  0x2080
    .2byte  CommandOpcode_CopyToVram
    .4byte  SharedGlyph_N
    .2byte  0x2100
    .2byte  CommandOpcode_CopyToVram
    .4byte  SharedGlyph_F
    .2byte  0x2180
    .2byte  CommandOpcode_CopyToVram
    .4byte  SharedGlyph_I
    .2byte  0x2200
    .2byte  CommandOpcode_CopyToVram
    .4byte  SharedGlyph_G
    .2byte  0x2280
    .2byte  CommandOpcode_CopyToVram
    .4byte  SharedGlyph_Period
    .2byte  0x2300
    .2byte  CommandList_End
