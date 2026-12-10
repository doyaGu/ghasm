/* MODULE OWNERSHIP */
/* @module palette_effect_services $00365A $003900 */
/* @region m68k_code palette_effect_services $00365A $003900 */
/* END MODULE OWNERSHIP */
/*
 * RAM palette transforms from the target buffer into selected current lines.
 * Per-line signed offsets and a three-component enable mask implement fades;
 * XOR levels implement tint. Neither service writes CRAM or queues DMA.
 * The selected-color overlay and trailing controller-2 adjustment entries
 * have no identified static callers; their local scratch views remain bounded.
 */

    .section .rom.palette_effect_services,"ax",@progbits

    .global PaletteFade_SetTargetAndStep
    .global PaletteFade_Step
    .global PaletteTint_XorLines

    .include "../gnu/game_ram.inc"
    .include "../gnu/hardware/input.inc"

    .equ PaletteEffect_LineColorCount, 16
    .equ PaletteEffect_TintColorCount, 15
    .equ PaletteEffect_LineBytes, 0x20
    .equ PaletteEffect_LowComponentMask, 0x000e
    .equ PaletteEffect_MidComponentMask, 0x00e0
    .equ PaletteEffect_HighComponentMask, 0x0e00
    .equ PaletteDebug_LevelWrapMask, 0xF

/* Unrooted pointer/mask overlay of the effect record. $8002 is a source pointer
 * here, not PaletteEffectLineMask; $8006 selects 16 colors, high-bit-first.
 * Preincrement skips source[0]: selected reads are source[1..16]. MOVEA.W
 * truncates/sign-extends each source address before subtracting $80; output is
 * source[-63..-48] only for canonical sign-extended short source addresses.
 * Forces channel mask $7000: only middle/high components enabled by top 3 bits.
 * Preserves all GP via MOVEM.L; CCR/X follows last selected transform or mask
 * ADD. Caller must supply valid even source and backward destination windows.
 */
PaletteEffect_UpdateSelectedColors:
    move.w  #0x7000, PaletteEffectStep.w
    movem.l  d0-d7/a0-a3, -(a7)
    movea.l  (SceneWorkspace8000+0x2).w, a0  /* @numeric: $8002 is a source pointer in this overlay view, not PaletteEffectLineMask */
    movea.w  PaletteEffectLine0Value.w, a2
    movea.w  PaletteEffectStep.w, a3
    move.w  (SceneWorkspace8000+0x6).w, d0
    move.w  #PaletteEffect_LineColorCount-1, d7
PaletteEffect_UpdateSelectedColorsLoop:
    addq.w  #0x2, a0
    add.w  d0, d0
    bcc.opt  PaletteEffect_AdvanceSelectedColor
    moveq  #0x0, d2
    move.w  (a0), d3
    move.w  a2, d4
    move.w  a3, d5
    bsr.w  PaletteColor_StepChannels
    movea.w  a0, a1
    suba.w  #0x80, a1
    move.w  d2, (a1)
PaletteEffect_AdvanceSelectedColor:
    dbra  d7, PaletteEffect_UpdateSelectedColorsLoop
    movem.l  (a7)+, d0-d7/a0-a3
    rts
/* Historical entry name: "target" sets the CHANNEL mask to all three; it
 * neither changes TargetPaletteBuffer nor advances a time/countdown field.
 * @effect Set PaletteEffectStep=$E000, then run PaletteFade_Step.
 * @preserve D0 D1 D2 D3 D4 D5 D6 D7 A0 A1 A2 A3 A4 A5 A6
 * @note Same palette/CCR contract as the step entry below.
 */
PaletteFade_SetTargetAndStep:
    move.w  #PaletteEffect_AllChannels, PaletteEffectStep.w
/* Line-mask bits 15..12 select lines 0..3; channel-mask bits 15..13 enable low,
 * middle, high components. Each selected line is recalculated from TARGET,
 * not accumulated from current; signed line values are channel-level offsets.
 * @preserve D0 D1 D2 D3 D4 D5 D6 D7 A0 A1 A2 A3 A4 A5 A6
 * @effect Write all 16 colors of selected current lines; target/parameters and
 *         unselected lines unchanged. No CRAM/queue/SR writes.
 * @note MOVEM preserves GP, not CCR/X. If line 3 runs, NZ from its last output,
 *       VC=0, X from transform arithmetic; otherwise final line-mask ADD owns
 *       CCR/X. The full-word arithmetic below is authoritative outside small
 *       offset domains; arbitrary signed words are not a mathematical clamp.
 */
PaletteFade_Step:
    movem.l  d0-d7/a0-a3, -(a7)
    move.w  PaletteEffectLineMask.w, d0
    movea.w  PaletteEffectStep.w, a3
    add.w  d0, d0
    bcc.opt  PaletteFade_CheckLine1
    movea.w  PaletteEffectLine0Value.w, a2
    lea.l  TargetPaletteBuffer.w, a0
    lea.l  CurrentPaletteBuffer.w, a1
    bsr.w  PaletteFade_StepLine
PaletteFade_CheckLine1:
    add.w  d0, d0
    bcc.opt  PaletteFade_CheckLine2
    movea.w  PaletteEffectLine1Value.w, a2
    lea.l  TargetPaletteBuffer+PaletteEffect_LineBytes.w, a0
    lea.l  CurrentPaletteBuffer+PaletteEffect_LineBytes.w, a1
    bsr.w  PaletteFade_StepLine
PaletteFade_CheckLine2:
    add.w  d0, d0
    bcc.opt  PaletteFade_CheckLine3
    movea.w  PaletteEffectLine2Value.w, a2
    lea.l  TargetPaletteBuffer+2*PaletteEffect_LineBytes.w, a0
    lea.l  CurrentPaletteBuffer+2*PaletteEffect_LineBytes.w, a1
    bsr.w  PaletteFade_StepLine
PaletteFade_CheckLine3:
    add.w  d0, d0
    bcc.opt  PaletteFade_Return
    movea.w  PaletteEffectLine3Value.w, a2
    lea.l  TargetPaletteBuffer+3*PaletteEffect_LineBytes.w, a0
    lea.l  CurrentPaletteBuffer+3*PaletteEffect_LineBytes.w, a1
    bsr.w  PaletteFade_StepLine
PaletteFade_Return:
    movem.l  (a7)+, d0-d7/a0-a3
    rts
/* XOR each masked target component with level shifted by 1/5/9, then OR terms.
 * @preserve D0 D1 D2 D3 D4 D5 D6 D7 A0 A1 A2 A3 A4 A5 A6
 * @effect Write only colors 0..14 of each selected line. Color 15 and all
 *         unselected colors remain current, even though fade writes all 16.
 * @note No channel-mask read, CRAM/queue/SR writes. For levels 0..7 output is
 *       component-only; arbitrary words may set non-color bits. Last selected
 *       line 3 gives NZ from output, VC=0, X from the last shift; otherwise the
 *       final mask ADD supplies CCR/X. Repeated calls recompute from TARGET.
 */
PaletteTint_XorLines:
    movem.l  d0-d7/a0-a3, -(a7)
    move.w  PaletteEffectLineMask.w, d0
    add.w  d0, d0
    bcc.opt  PaletteTint_CheckLine1
    move.w  PaletteEffectLine0Value.w, d4
    lea.l  TargetPaletteBuffer.w, a0
    lea.l  CurrentPaletteBuffer.w, a1
    bsr.w  PaletteTint_XorLine
PaletteTint_CheckLine1:
    add.w  d0, d0
    bcc.opt  PaletteTint_CheckLine2
    move.w  PaletteEffectLine1Value.w, d4
    lea.l  TargetPaletteBuffer+PaletteEffect_LineBytes.w, a0
    lea.l  CurrentPaletteBuffer+PaletteEffect_LineBytes.w, a1
    bsr.w  PaletteTint_XorLine
PaletteTint_CheckLine2:
    add.w  d0, d0
    bcc.opt  PaletteTint_CheckLine3
    move.w  PaletteEffectLine2Value.w, d4
    lea.l  TargetPaletteBuffer+2*PaletteEffect_LineBytes.w, a0
    lea.l  CurrentPaletteBuffer+2*PaletteEffect_LineBytes.w, a1
    bsr.w  PaletteTint_XorLine
PaletteTint_CheckLine3:
    add.w  d0, d0
    bcc.opt  PaletteTint_Return
    move.w  PaletteEffectLine3Value.w, d4
    lea.l  TargetPaletteBuffer+3*PaletteEffect_LineBytes.w, a0
    lea.l  CurrentPaletteBuffer+3*PaletteEffect_LineBytes.w, a1
    bsr.w  PaletteTint_XorLine
PaletteTint_Return:
    movem.l  (a7)+, d0-d7/a0-a3
    rts
/* Independent channel transform, no memory access.
 * @input D3.w packed target word
 * @input D4.w signed level offset (scaled/wrapped in 16-bit shifts)
 * @input D5.w channel enable bits 15..13, high-bit-first
 * @output D2.l zero-extended output word
 * @trash D2 D3 D4 D5 D6
 * @note D3/D4/D5/D6 upper words preserved. Disabled components and non-color
 *       bits survive from target. Enabled component: wrapped word sum, negative
 *       ->0, otherwise unsigned threshold ->component max or sum. For offsets
 *       -8..+8 and native even components, this is clamped level addition.
 *       Final OR.w owns NZVC (VC=0); X from the path's last shift/add.
 */
PaletteColor_StepChannels:
    moveq  #0x0, d2
    asl.w  #0x1, d4
    add.w  d5, d5
    bcc.opt  PaletteColor_StepMidComponent
    move.w  d3, d6
    andi.w  #0xfff1, d3
    andi.w  #PaletteEffect_LowComponentMask, d6
    add.w  d4, d6
    bmi.opt  PaletteColor_StepMidComponent
    cmpi.w  #0xf, d6
    bcs.opt  PaletteColor_StoreLowComponent
    moveq  #0xe, d2
    bra.opt  PaletteColor_StepMidComponent
PaletteColor_StoreLowComponent:
    or.w  d6, d2
PaletteColor_StepMidComponent:
    asl.w  #0x4, d4
    add.w  d5, d5
    bcc.opt  PaletteColor_StepHighComponent
    move.w  d3, d6
    andi.w  #0xff1f, d3
    andi.w  #PaletteEffect_MidComponentMask, d6
    add.w  d4, d6
    bmi.opt  PaletteColor_StepHighComponent
    cmpi.w  #0xe1, d6
    bcs.opt  PaletteColor_StoreMidComponent
    ori.w  #0xe0, d2
    bra.opt  PaletteColor_StepHighComponent
PaletteColor_StoreMidComponent:
    or.w  d6, d2
PaletteColor_StepHighComponent:
    asl.w  #0x4, d4
    add.w  d5, d5
    bcc.opt  PaletteColor_StepChannelsReturn
    move.w  d3, d6
    andi.w  #0xf1ff, d3
    andi.w  #PaletteEffect_HighComponentMask, d6
    add.w  d4, d6
    bmi.opt  PaletteColor_StepChannelsReturn
    cmpi.w  #0xe01, d6
    bcs.opt  PaletteColor_StoreHighComponent
    ori.w  #0xe00, d2
    or.w  d3, d2
    rts
PaletteColor_StoreHighComponent:
    or.w  d6, d2
PaletteColor_StepChannelsReturn:
    or.w  d3, d2
    rts
/* D3.w target, D4.w XOR level; D2.l output, D1/D6.w scratch. No memory.
 * Unlike stepping, non-component target bits are dropped before XOR. Level
 * shifts wrap at word width and can themselves introduce non-component bits. */
PaletteColor_XorChannels:
    moveq  #0x0, d2
    move.w  d4, d1
    asl.w  #0x1, d1
    move.w  d3, d6
    andi.w  #PaletteEffect_LowComponentMask, d6
    eor.w  d1, d6
    or.w  d6, d2
    asl.w  #0x4, d1
    move.w  d3, d6
    andi.w  #PaletteEffect_MidComponentMask, d6
    eor.w  d1, d6
    or.w  d6, d2
    asl.w  #0x4, d1
    move.w  d3, d6
    andi.w  #PaletteEffect_HighComponentMask, d6
    eor.w  d1, d6
    or.w  d6, d2
    rts
PaletteFade_StepLine:
    moveq  #PaletteEffect_LineColorCount-1, d7
PaletteFade_StepLineLoop:
    move.w  (a0)+, d3
    move.w  a2, d4
    move.w  a3, d5
    bsr.w  PaletteColor_StepChannels
    move.w  d2, (a1)+
    dbra  d7, PaletteFade_StepLineLoop
    rts
PaletteTint_XorLine:
    moveq  #PaletteEffect_TintColorCount-1, d7
PaletteTint_XorLineLoop:
    move.w  (a0)+, d3
    bsr.opt  PaletteColor_XorChannels
    move.w  d2, (a1)+
    dbra  d7, PaletteTint_XorLineLoop
    rts
/* Unrooted controller-2 helpers. Held Left/Right adjust line 0 value modulo 16;
 * Up rotates the channel mask modulo $E000. All GP preserved, CCR/X depend on
 * last taken adjustment/test; no palette-output/hardware/queue writes. */
PaletteDebug_AdjustFadeParameters:
    btst  #PadButton_LeftBit, Controller2_Held.w
    beq.opt  PaletteDebug_CheckDecreaseStep
    addq.w  #0x2, PaletteEffectLine0Value.w
    andi.w  #PaletteDebug_LevelWrapMask, PaletteEffectLine0Value.w
PaletteDebug_CheckDecreaseStep:
    btst  #PadButton_RightBit, Controller2_Held.w
    beq.opt  PaletteDebug_CheckRotateTarget
    subq.w  #0x2, PaletteEffectLine0Value.w
    andi.w  #PaletteDebug_LevelWrapMask, PaletteEffectLine0Value.w
PaletteDebug_CheckRotateTarget:
    btst  #PadButton_UpBit, Controller2_Held.w
    beq.opt  PaletteDebug_AdjustFadeParametersReturn
    addi.w  #0x2000, PaletteEffectStep.w
    andi.w  #PaletteEffect_AllChannels, PaletteEffectStep.w
PaletteDebug_AdjustFadeParametersReturn:
    rts
/* Unrooted $8000 word view: A advances a 4-byte selector modulo $30 (returning
 * immediately unless it wraps); B backs up, wrapping a negative result to $2C.
 * The editor/table consumer is unidentified; do not treat this as live UI. */
PaletteDebug_AdjustSelection:
    btst  #PadButton_ABit, Controller2_Held.w
    beq.opt  PaletteDebug_CheckPreviousSelection
    addq.w  #0x4, SceneWorkspace8000.w
    cmpi.w  #0x30, SceneWorkspace8000.w
    bcs.opt  PaletteDebug_AdjustSelectionReturn
    move.w  #0x0, SceneWorkspace8000.w
PaletteDebug_CheckPreviousSelection:
    btst  #PadButton_BBit, Controller2_Held.w
    beq.opt  PaletteDebug_AdjustSelectionReturn
    subq.w  #0x4, SceneWorkspace8000.w
    bpl.opt  PaletteDebug_AdjustSelectionReturn
    move.w  #0x2c, SceneWorkspace8000.w
PaletteDebug_AdjustSelectionReturn:
    rts
/* Unrooted: A rotates the channel mask, B/C advance $800C/$8008 five-bit
 * scratch cursors. Their consumers are unidentified. GP preserved; CCR/X
 * follows taken arithmetic/test paths, with no palette-output publication. */
PaletteDebug_AdjustTint:
    btst  #PadButton_ABit, Controller2_Held.w
    beq.opt  PaletteDebug_CheckNextTintIndex
    addi.w  #0x2000, PaletteEffectStep.w
    andi.w  #PaletteEffect_AllChannels, PaletteEffectStep.w
PaletteDebug_CheckNextTintIndex:
    btst  #PadButton_BBit, Controller2_Held.w
    beq.opt  PaletteDebug_CheckPreviousTintIndex
    addi.w  #0x1, (SceneWorkspace8000+0xC).w
    andi.w  #0x1f, (SceneWorkspace8000+0xC).w
PaletteDebug_CheckPreviousTintIndex:
    btst  #PadButton_CBit, Controller2_Held.w
    beq.opt  PaletteDebug_AdjustTintReturn
    addi.w  #0x1, (SceneWorkspace8000+0x8).w
    andi.w  #0x1f, (SceneWorkspace8000+0x8).w
PaletteDebug_AdjustTintReturn:
    rts
