/* MODULE OWNERSHIP */
/* @module text_renderer $00C45A $00C96C */
/* @region m68k_code text_script_record_dispatch $00C45A $00C464 */
/* @region pointer_table text_script_record_phase_table $00C464 $00C46C */
/* @region m68k_code text_script_record_setup $00C46C $00C488 */
/* @region m68k_code text_script_record_select_script $00C488 $00C4D0 */
/* @region m68k_code text_script_record_reset_and_wait $00C4D0 $00C504 */
/* @region m68k_code text_script_record_delay_countdown $00C504 $00C546 */
/* @region m68k_code text_script_record_visibility_update $00C546 $00C56C */
/* @region structured_data text_script_record_sprite_mapping $00C56C $00C572 */
/* @region m68k_code text_renderer_support $00C572 $00C96C */
/* @external SoundCommandQueue_Enqueue $003196 */
/* @external TextScriptPointerTable_English $00D73E */
/* @external TextScriptPointerTable_Japanese $00C96C */
/* END MODULE OWNERSHIP */
/*
 * Gunstar Heroes word-script text record and plane renderer.
 *
 * A request-driven text record yields on a glyph (possibly two tiles), pause,
 * next line or end. Cursor/callback controls may chain before that yield.
 * Signed delay gates and held/pressed pad input drive waiting and the blinking
 * advance marker. Scripts and fonts have editable resources; the row clears
 * below are native callbacks, not a second script format.
 */

    .section .rom.text_renderer,"ax",@progbits

    .global TextScriptRecord_Dispatch
    .global TextPlane_ClearRowsEA00_ED80
    .global TextPlane_ClearRowsEA00_EA80

    .extern SoundCommandQueue_Enqueue
    .extern TextScriptPointerTable_English
    .extern TextScriptPointerTable_Japanese

    .include "../gnu/game_ram.inc"
    .include "../gnu/objects/record_fields.inc"
    .include "../gnu/objects/render_fields.inc"
    .include "../gnu/game/text_script_fields.inc"
    .include "../gnu/hardware/input.inc"

#include "../gnu/hardware.inc"

    .equ TextScriptCommand_End, 0xffff
    .equ TextScriptCommand_SetCursor, 0xfffe
    .equ TextScriptCommand_Pause, 0xfffd
    .equ TextScriptCommand_Call, 0xfffc
    .equ TextScriptCommand_NextLine, 0xfffb
    .equ TextScriptCommand_ResetCursor, 0xfffa
    .equ TextPlane_RowWords, 40
    .equ TextPlane_RowStride, 0x80
    .equ TextRenderer_AtomicSR, 0x2700
    .equ TextRenderer_ReturnSR, 0x2300
    .if GH_PERF
    .equ TextRenderer_VCounter, 0xC00008
    .equ TextRenderer_VBlankFirstLine, 0xE0
    .equ TextRenderer_SafeFirstLine, 2
    .endif

/* @input A5.l text-script record; phase is 0 or 4, request is reset/zero or
 *           a positive aligned byte offset into a 44-pointer language table
 * @trash D0 D1 A0 A1 A2 A3
 * @effect Setup/update record, shared line offset and blink marker; a renderer
 *         yield can write VRAM or enqueue the per-glyph sound command.
 * @note Phase/request indices and script bounds are unchecked. Setup falls
 *       through even when fade will inhibit update. No record retirement:
 *       end only clears active selector, retaining the cursor/delay fields.
 *       Known callbacks preserve other GP. A custom callback must preserve
 *       A0/A1/A2/A5 and any GP outside this trash set, returning with SR control
 *       bits $2700 and a complete VDP command (no half control pair).
 *       Known clear callbacks leave auto-increment=2. Run forces SR=$2300;
 *       non-rendering paths leave path-dependent CCR/X and caller SR mask.
 */
TextScriptRecord_Dispatch:
    move.w  TextScriptRecord_LifecyclePhase(a5), d0
    movea.l  TextScriptRecord_PhaseTable(pc, d0.w), a0
    jmp  (a0)

TextScriptRecord_PhaseTable:
    .4byte  TextScriptRecord_Setup                  /* phase 0 */
    .4byte  TextScriptRecord_ProcessRequestAndDelay /* phase 4 */

TextScriptRecord_Setup:
/*
 * Install the packed advance-marker mapping, clear shared line offset/wait and
 * fall through. Other record fields belong to the constructor/request path.
 */
    move.w  #TextScriptRecordPhase_Update, TextScriptRecord_LifecyclePhase(a5)
    clr.w  TextScriptRecord_AdvanceWaitCountdown(a5)
    move.w  #RecControl_PackedMapping, recRenderState(a5)
    move.l  #TextScriptRecord_SpriteMapping, recMappingFrame(a5)
    clr.w  TextLineVerticalOffset.w
TextScriptRecord_ProcessRequestAndDelay:
/* Any nonzero palette step freezes requests, timers and input handling here.
 * The request word is a last-write-wins slot, not a queue. Positive requests
 * replace the active script before its wait/delay is examined. Negative ones
 * cancel request/active/advance wait, retaining cursor, delay, line offset
 * and marker visibility. Neither path retires the record. */
    tst.w  PaletteTransitionStep.w
    bne.w  TextScriptRecord_DispatchReturn
    move.w  TextScriptRecord_ScriptRequest(a5), d0
    beq.ps  TextScriptRecord_ProcessWaitState
    bmi.ps  TextScriptRecord_ClearResetRequest
/*
 * Positive request: byte offset $04..$AC, stride 4. Zero means no request;
 * selector $08 duplicates table slot zero. ConsoleVersion bit 7 chooses English.
 * Admission bypasses old active/delay/input state, even for the same selector.
 * Plane cursor/shared line offset are retained unless the new tokens change
 * them. Run's first yield can be a glyph, pause or next line, not just a glyph.
 */
    clr.w  TextScriptRecord_ScriptRequest(a5)
    move.w  d0, TextScriptRecord_ActiveScriptSelector(a5)
    tst.b  ConsoleVersion.w
    bmi.ps  TextScriptRecord_SelectEnglishScriptTable
    lea.l  TextScriptPointerTable_Japanese(pc), a0
    .if GH_PERF
    bra.s  TextScriptRecord_SelectRequestedScript
    .else
    nop
    bra.w  TextScriptRecord_SelectRequestedScript
    .endif
TextScriptRecord_SelectEnglishScriptTable:
    lea.l  TextScriptPointerTable_English(pc), a0
    .if GH_PERF == 0
    nop
    .endif
TextScriptRecord_SelectRequestedScript:
    move.l  (a0, d0.w), TextScriptRecord_ScriptCursor(a5)
    clr.w  TextScriptRecord_DelayCountdown(a5)
    move.w  #0x100, TextScriptRecord_AdvanceWaitCountdown(a5)
    bra.w  TextRenderer_Run
TextScriptRecord_ClearResetRequest:
    clr.w  TextScriptRecord_ScriptRequest(a5)
    clr.w  TextScriptRecord_ActiveScriptSelector(a5)
    clr.w  TextScriptRecord_AdvanceWaitCountdown(a5)
    bra.ps  TextScriptRecord_WaitForAdvanceRelease
TextScriptRecord_ProcessWaitState:
    move.w  TextScriptRecord_ActiveScriptSelector(a5), d0
    bne.ps  TextScriptRecord_ProcessDelay
TextScriptRecord_WaitForAdvanceRelease:
/* Completion readers already see request/active both zero. A nonzero value
 * suppresses another selection prompt; enabled held A/B/C freezes it, otherwise
 * it decrements once per eligible update. It does not delay completion
 * and cannot hide a marker retained by a negative cancellation request. */
    bsr.w  TextScriptRecord_ReadPrimaryInput
    andi.b  #PadButton_BCAndAMask, d0
    bne.ps  TextScriptRecord_DispatchReturn
    move.w  TextScriptRecord_AdvanceWaitCountdown(a5), d0
    beq.ps  TextScriptRecord_DispatchReturn
    subq.w  #0x1, d0
    move.w  d0, TextScriptRecord_AdvanceWaitCountdown(a5)
    rts
TextScriptRecord_ProcessDelay:
/* Zero runs immediately; negative waits for a PRESS with a blinking marker.
 * Positive delay > signed threshold: held+pressed advances, held alone freezes,
 * no held counts down. At/below threshold, decrement then HELD may advance.
 * A countdown reaching zero without held yields until the next update.
 * HELD and PRESSED are separate OR reductions: no same-player/button pairing. */
    move.w  TextScriptRecord_DelayCountdown(a5), d1
    beq.ps  TextRenderer_Run
    bmi.ps  TextScriptRecord_UpdateBlinkVisibility
    cmp.w  TextScriptRecord_DelaySkipThreshold(a5), d1
    ble.ps  TextScriptRecord_CountDownDelay
    bsr.w  TextScriptRecord_ReadPrimaryInput
    andi.b  #PadButton_BCAndAMask, d0
    beq.ps  TextScriptRecord_CountDownDelay
    bsr.w  TextScriptRecord_ReadSecondaryInput
    andi.b  #PadButton_BCAndAMask, d0
    bne.ps  TextRenderer_Run
    rts
TextScriptRecord_CountDownDelay:
    subq.w  #0x1, d1
    move.w  d1, TextScriptRecord_DelayCountdown(a5)
    bsr.w  TextScriptRecord_ReadPrimaryInput
    andi.b  #PadButton_BCAndAMask, d0
    bne.ps  TextRenderer_Run
TextScriptRecord_DispatchReturn:
    rts
TextScriptRecord_UpdateBlinkVisibility:
/*
 * Negative delays use pressed input; frame bit 4 controls marker visibility.
 */
    bsr.w  TextScriptRecord_ReadSecondaryInput
    andi.b  #PadButton_BCAndAMask, d0
    bne.ps  TextRenderer_Run
    btst  #SceneFrame_16FrameToggleBit, SceneFrameCounter_LowByte.w
    bne.ps  TextScriptRecord_ShowBlinkFrame
    bclr  #RecControl_RenderEnabledBit, recRenderState(a5)
    rts
TextScriptRecord_ShowBlinkFrame:
    bset  #RecControl_RenderEnabledBit, recRenderState(a5)
    rts

TextScriptRecord_SpriteMapping:
/*
 * Attribute $8878, size/link $0400, Y $00, X $F8.
 */
    .2byte  0x8878,0x0400
    .byte  0x00,0xF8

TextRenderer_Run:
/*
 * Protect the address/data sequence and any chained script callbacks. This
 * forces full SR=$2700 while running and SR=$2300 on return, not caller SR:
 * both writes clear CCR/X. Every tile reissues its own VRAM address, including
 * the upper continuation tile; this loop does not require auto-increment=2.
 * Row-clear callbacks set 2 for their continuous stores and leave it installed.
 * No DMA enqueue. Callback register/SR obligations belong to the token loop.
 */
    .if GH_PERF
    bsr.s  TextRenderer_WaitPastFrameTop
    .endif
    move.w  #TextRenderer_AtomicSR, sr
    bsr.ps  TextRenderer_ConsumeNextToken
    move.w  #TextRenderer_ReturnSR, sr
    .if GH_PERF
    rts
/*
 * Keep the masked section out of VBlank and display lines 0-1. Letterboxed
 * story scenes chain H-Ints from line 0: the line-0 handler must reload
 * register 10 before line 1, or every later H-Int (display on/off) lands
 * 31 lines early for one frame. Vanilla reached this point at lines 5-19;
 * faster object passes reach it in late VBlank, so wait for line 2. V counter
 * $E0-$FF is VBlank in NTSC and PAL; PAL's $00-$02/$CA-$DF tail is far from
 * line 0. Clobbers D0 only; ConsumeNextToken reloads it.
 */
TextRenderer_WaitPastFrameTop:
    move.b  TextRenderer_VCounter.l, d0
    cmpi.b  #TextRenderer_VBlankFirstLine, d0
    bcc.s  TextRenderer_WaitPastFrameTop
    cmpi.b  #TextRenderer_SafeFirstLine, d0
    bcs.s  TextRenderer_WaitPastFrameTop
    .endif
    rts
TextRenderer_ConsumeNextToken:
    bclr  #RecControl_RenderEnabledBit, recRenderState(a5)
    move.w  TextScriptRecord_DelaySkipThreshold(a5), TextScriptRecord_DelayCountdown(a5)
    lea.l  VDP_Data.l, a0
    lea.l  VDP_Control.l, a1
    movea.l  TextScriptRecord_ScriptCursor(a5), a2
TextRenderer_ConsumeTokenLoop:
    move.w  (a2)+, d0
    bpl.ps  TextRenderer_DrawFontGlyph
/*
 * $FFFF=end, $FFFE=set cursor, $FFFD=pause, $FFFC=callback,
 * $FFFB=next line, $FFFA=reset line offset and set cursor.
 */
    cmpi.w  #TextScriptCommand_End, d0
    beq.ps  TextRenderer_EndScript
    cmpi.w  #TextScriptCommand_SetCursor, d0
    beq.ps  TextRenderer_SetCursor
    cmpi.w  #TextScriptCommand_Pause, d0
    beq.ps  TextRenderer_PauseScript
    cmpi.w  #TextScriptCommand_Call, d0
    beq.ps  TextRenderer_InvokeCallback
    cmpi.w  #TextScriptCommand_NextLine, d0
    beq.ps  TextRenderer_StartNextLine
    cmpi.w  #TextScriptCommand_ResetCursor, d0
    bne.ps  TextRenderer_DrawRecordRelativeTile
    clr.w  TextLineVerticalOffset.w
    move.w  (a2)+, TextScriptRecord_PlaneCursor(a5)
    bra.s  TextRenderer_ConsumeTokenLoop
TextRenderer_StartNextLine:
    addi.w  #0x8, TextLineVerticalOffset.w
    move.l  a2, TextScriptRecord_ScriptCursor(a5)
    rts
TextRenderer_InvokeCallback:
/* $FFFC consumes a long pointer and chains without yielding. A0/A1 are VDP
 * data/control ports, A2 already points past that pointer, and A5 owns the
 * record. Retain these plus GP outside Dispatch's trash set, balanced SP and
 * SR control bits $2700; return with no half-written VDP control command.
 * A3 and CCR may change. Each subsequent MOVE.W supplies token NZVC.
 * Native resource targets are the two EA00 clear entries below; both restore
 * all GP/full SR and leave auto-increment=2. Other pointers are unchecked.
 * No record cursor is published here: glyph/pause/next-line do so on yield;
 * end only clears the active selector, retaining its previous cursor. */
    movea.l  (a2)+, a3
    jsr  (a3)
    bra.s  TextRenderer_ConsumeTokenLoop
TextRenderer_PauseScript:
    move.w  (a2)+, TextScriptRecord_DelayCountdown(a5)
    move.l  a2, TextScriptRecord_ScriptCursor(a5)
    rts
TextRenderer_SetCursor:
    move.w  (a2)+, TextScriptRecord_PlaneCursor(a5)
    bra.s  TextRenderer_ConsumeTokenLoop
TextRenderer_EndScript:
    clr.w  TextScriptRecord_ActiveScriptSelector(a5)
    rts
TextRenderer_DrawFontGlyph:
/*
 * Nonnegative words use only their low byte: shared-font attribute $87B4+byte.
 * Notification failure does not suppress the glyph. Cursor advances modulo word.
 */
    bsr.w  TextRenderer_NotifyGlyph
    move.l  a2, TextScriptRecord_ScriptCursor(a5)
    andi.w  #0xFF, d0
    addi.w  #0x87B4, d0
    bsr.w  TextRenderer_SetVdpWriteAddress
    move.w  d0, (a0)
    addq.w  #0x2, TextScriptRecord_PlaneCursor(a5)
    rts
TextRenderer_DrawRecordRelativeTile:
/*
 * Negative non-control tokens add their low byte to recTileAttributes (word
 * wrap). Bit 8 selects upper-row tile $2E before bit 9's $2F; if both are set,
 * $2E wins. Write current cell then row above; logical cursor ends at old+2.
 */
    bsr.ps  TextRenderer_NotifyGlyph
    move.l  a2, TextScriptRecord_ScriptCursor(a5)
    btst  #0x8, d0
    bne.ps  TextRenderer_DrawContinuationTile2E
    btst  #0x9, d0
    bne.ps  TextRenderer_DrawContinuationTile2F
    andi.w  #0xFF, d0
    add.w  recTileAttributes(a5), d0
    bsr.ps  TextRenderer_SetVdpWriteAddress
    move.w  d0, (a0)
    addq.w  #0x2, TextScriptRecord_PlaneCursor(a5)
    rts
TextRenderer_DrawContinuationTile2E:
    andi.w  #0xFF, d0
    add.w  recTileAttributes(a5), d0
    bsr.ps  TextRenderer_SetVdpWriteAddress
    move.w  d0, (a0)
    subi.w  #TextPlane_RowStride, TextScriptRecord_PlaneCursor(a5)
    bsr.ps  TextRenderer_SetVdpWriteAddress
    move.w  #0x802E, d0
    andi.w  #0xFF, d0
    add.w  recTileAttributes(a5), d0
    move.w  d0, (a0)
    addi.w  #TextPlane_RowStride+2, TextScriptRecord_PlaneCursor(a5)
    rts
TextRenderer_DrawContinuationTile2F:
    andi.w  #0xFF, d0
    add.w  recTileAttributes(a5), d0
    bsr.ps  TextRenderer_SetVdpWriteAddress
    move.w  d0, (a0)
    subi.w  #TextPlane_RowStride, TextScriptRecord_PlaneCursor(a5)
    bsr.ps  TextRenderer_SetVdpWriteAddress
    move.w  #0x802F, d0
    andi.w  #0xFF, d0
    add.w  recTileAttributes(a5), d0
    move.w  d0, (a0)
    addi.w  #TextPlane_RowStride+2, TextScriptRecord_PlaneCursor(a5)
    rts
TextRenderer_NotifyGlyph:
/*
 * Byte $58 optionally requests the per-glyph sound/effect at $003196.
 */
    move.w  d0, -(a7)
    move.b  TextScriptRecord_GlyphNotificationCommand(a5), d0
    beq.ps  TextRenderer_NotifyGlyphReturn
    jsr  SoundCommandQueue_Enqueue.l
TextRenderer_NotifyGlyphReturn:
    move.w  (a7)+, d0
    rts
TextRenderer_SetVdpWriteAddress:
/*
 * Convert the object's plane byte address into a VDP VRAM-write command.
 */
    moveq  #0, d1
    move.w  TextScriptRecord_PlaneCursor(a5), d1
    lsl.l  #0x2, d1
    lsr.w  #0x2, d1
    andi.w  #VDP_CommandAddressLowMask, d1
    ori.w  #VDP_CommandFirstWord_Write, d1
    move.w  d1, (a1)
    swap  d1
    move.w  d1, (a1)
    rts
TextScriptRecord_ReadPrimaryInput:
/*
 * Return OR of HELD bytes for active-mask bits 0/1, only if input flag bit 7
 * is set. Other active-mask bits do not select players. D0 upper bytes survive.
 */
    clr.b  d0
    tst.b  TextScriptRecord_InputPollingFlagsByte(a5)
    bpl.ps  TextScriptRecord_ReadHeldInputReturn
    btst  #ActivePlayer1Bit, ActivePlayerMask.w
    beq.ps  TextScriptRecord_ReadHeldInput_CheckPlayer2
    or.b  Controller1_Held.w, d0
TextScriptRecord_ReadHeldInput_CheckPlayer2:
    btst  #ActivePlayer2Bit, ActivePlayerMask.w
    beq.ps  TextScriptRecord_ReadHeldInputReturn
    or.b  Controller2_Held.w, d0
TextScriptRecord_ReadHeldInputReturn:
    rts
TextScriptRecord_ReadSecondaryInput:
/*
 * Same gate/mask as primary input, but OR PRESSED bytes, not player-provider
 * fields and not released input. D0 upper bytes survive.
 */
    clr.b  d0
    tst.b  TextScriptRecord_InputPollingFlagsByte(a5)
    bpl.ps  TextScriptRecord_ReadPressedInputReturn
    btst  #ActivePlayer1Bit, ActivePlayerMask.w
    beq.ps  TextScriptRecord_ReadPressedInput_CheckPlayer2
    or.b  Controller1_Pressed.w, d0
TextScriptRecord_ReadPressedInput_CheckPlayer2:
    btst  #ActivePlayer2Bit, ActivePlayerMask.w
    beq.ps  TextScriptRecord_ReadPressedInputReturn
    or.b  Controller2_Pressed.w, d0
TextScriptRecord_ReadPressedInputReturn:
    rts
/*
 * Clear eight 40-word rows starting at VRAM $EA00..$ED80, stride $80 bytes.
 * Each row writes $50 bytes, leaving $30-byte tails; last byte is $EDCF.
 * @preserve D0 D1 D2 D3 D4 D5 D6 D7 A0 A1 A2 A3 A4 A5 A6
 * @effect Direct VDP writes, auto-increment=2; no queue/cache update.
 * @note Save/restore full SR per row, not one atomic eight-row clear. VDP
 *       address/auto-increment are not restored. Also callable from scripts.
 */
TextPlane_ClearRowsEA00_ED80:
    movem.l  d0-d1/a0, -(a7)
    move.w  sr, -(a7)
    move.w  #0x2700, sr
    lea.l  VDP_Data.l, a0
    move.w  #VDP_AutoIncrement_2, VDP_Control.l
    move.l  #VDP_Command_WriteVRAM(0xEA00), VDP_Control.l
    move.w  #TextPlane_RowWords-1, d0
    move.w  #0x0, d1
TextPlane_ClearRowEA00Loop:
    move.w  d1, (a0)
    dbra  d0, TextPlane_ClearRowEA00Loop
    move.w  (a7)+, sr
    move.w  sr, -(a7)
    move.w  #0x2700, sr
    lea.l  VDP_Data.l, a0
    move.w  #VDP_AutoIncrement_2, VDP_Control.l
    move.l  #VDP_Command_WriteVRAM(0xEA80), VDP_Control.l
    move.w  #TextPlane_RowWords-1, d0
    move.w  #0x0, d1
TextPlane_ClearRowEA80Loop:
    move.w  d1, (a0)
    dbra  d0, TextPlane_ClearRowEA80Loop
    move.w  (a7)+, sr
    move.w  sr, -(a7)
    move.w  #0x2700, sr
    lea.l  VDP_Data.l, a0
    move.w  #VDP_AutoIncrement_2, VDP_Control.l
    move.l  #VDP_Command_WriteVRAM(0xEB00), VDP_Control.l
    move.w  #TextPlane_RowWords-1, d0
    move.w  #0x0, d1
TextPlane_ClearRowEB00Loop:
    move.w  d1, (a0)
    dbra  d0, TextPlane_ClearRowEB00Loop
    move.w  (a7)+, sr
    move.w  sr, -(a7)
    move.w  #0x2700, sr
    lea.l  VDP_Data.l, a0
    move.w  #VDP_AutoIncrement_2, VDP_Control.l
    move.l  #VDP_Command_WriteVRAM(0xEB80), VDP_Control.l
    move.w  #TextPlane_RowWords-1, d0
    move.w  #0x0, d1
TextPlane_ClearRowEB80Loop:
    move.w  d1, (a0)
    dbra  d0, TextPlane_ClearRowEB80Loop
    move.w  (a7)+, sr
    move.w  sr, -(a7)
    move.w  #0x2700, sr
    lea.l  VDP_Data.l, a0
    move.w  #VDP_AutoIncrement_2, VDP_Control.l
    move.l  #VDP_Command_WriteVRAM(0xEC00), VDP_Control.l
    move.w  #TextPlane_RowWords-1, d0
    move.w  #0x0, d1
TextPlane_ClearRowEC00Loop:
    move.w  d1, (a0)
    dbra  d0, TextPlane_ClearRowEC00Loop
    move.w  (a7)+, sr
    move.w  sr, -(a7)
    move.w  #0x2700, sr
    lea.l  VDP_Data.l, a0
    move.w  #VDP_AutoIncrement_2, VDP_Control.l
    move.l  #VDP_Command_WriteVRAM(0xEC80), VDP_Control.l
    move.w  #TextPlane_RowWords-1, d0
    move.w  #0x0, d1
TextPlane_ClearRowEC80Loop:
    move.w  d1, (a0)
    dbra  d0, TextPlane_ClearRowEC80Loop
    move.w  (a7)+, sr
    move.w  sr, -(a7)
    move.w  #0x2700, sr
    lea.l  VDP_Data.l, a0
    move.w  #VDP_AutoIncrement_2, VDP_Control.l
    move.l  #VDP_Command_WriteVRAM(0xED00), VDP_Control.l
    move.w  #TextPlane_RowWords-1, d0
    move.w  #0x0, d1
TextPlane_ClearRowED00Loop:
    move.w  d1, (a0)
    dbra  d0, TextPlane_ClearRowED00Loop
    move.w  (a7)+, sr
    move.w  sr, -(a7)
    move.w  #0x2700, sr
    lea.l  VDP_Data.l, a0
    move.w  #VDP_AutoIncrement_2, VDP_Control.l
    move.l  #VDP_Command_WriteVRAM(0xED80), VDP_Control.l
    move.w  #TextPlane_RowWords-1, d0
    move.w  #0x0, d1
TextPlane_ClearRowED80Loop:
    move.w  d1, (a0)
    dbra  d0, TextPlane_ClearRowED80Loop
    move.w  (a7)+, sr
    movem.l  (a7)+, d0-d1/a0
    rts
/*
 * Script callback: clear the first two rows at $EA00/$EA80. Same GP/SR and
 * VDP contract as the eight-row entry; last written byte $EACF.
 * @preserve D0 D1 D2 D3 D4 D5 D6 D7 A0 A1 A2 A3 A4 A5 A6
 * @effect Direct VDP writes, auto-increment=2; no queue/cache update.
 * @note Restore full SR per row, not VDP registers. Exported for generated
 *       English text script $FFFC callback relocations; no direct caller in .s modules.
 */
TextPlane_ClearRowsEA00_EA80:
    movem.l  d0-d1/a0, -(a7)
    move.w  sr, -(a7)
    move.w  #0x2700, sr
    lea.l  VDP_Data.l, a0
    move.w  #VDP_AutoIncrement_2, VDP_Control.l
    move.l  #VDP_Command_WriteVRAM(0xEA00), VDP_Control.l
    move.w  #TextPlane_RowWords-1, d0
    move.w  #0x0, d1
TextPlane_ClearFirstRowEA00Loop:
    move.w  d1, (a0)
    dbra  d0, TextPlane_ClearFirstRowEA00Loop
    move.w  (a7)+, sr
    move.w  sr, -(a7)
    move.w  #0x2700, sr
    lea.l  VDP_Data.l, a0
    move.w  #VDP_AutoIncrement_2, VDP_Control.l
    move.l  #VDP_Command_WriteVRAM(0xEA80), VDP_Control.l
    move.w  #TextPlane_RowWords-1, d0
    move.w  #0x0, d1
TextPlane_ClearSecondRowEA80Loop:
    move.w  d1, (a0)
    dbra  d0, TextPlane_ClearSecondRowEA80Loop
    move.w  (a7)+, sr
    movem.l  (a7)+, d0-d1/a0
    rts
/*
 * Unrooted two-row entry at $EB00/$EB80, last written byte $EBCF. Same GP/SR
 * preservation and direct VDP side effects; no known script callback pointer.
 */
TextPlane_ClearRowsEB00_EB80_Unreferenced:
    movem.l  d0-d1/a0, -(a7)
    move.w  sr, -(a7)
    move.w  #0x2700, sr
    lea.l  VDP_Data.l, a0
    move.w  #VDP_AutoIncrement_2, VDP_Control.l
    move.l  #VDP_Command_WriteVRAM(0xEB00), VDP_Control.l
    move.w  #TextPlane_RowWords-1, d0
    move.w  #0x0, d1
TextPlane_ClearFirstRowEB00Loop:
    move.w  d1, (a0)
    dbra  d0, TextPlane_ClearFirstRowEB00Loop
    move.w  (a7)+, sr
    move.w  sr, -(a7)
    move.w  #0x2700, sr
    lea.l  VDP_Data.l, a0
    move.w  #VDP_AutoIncrement_2, VDP_Control.l
    move.l  #VDP_Command_WriteVRAM(0xEB80), VDP_Control.l
    move.w  #TextPlane_RowWords-1, d0
    move.w  #0x0, d1
TextPlane_ClearSecondRowEB80Loop:
    move.w  d1, (a0)
    dbra  d0, TextPlane_ClearSecondRowEB80Loop
    move.w  (a7)+, sr
    movem.l  (a7)+, d0-d1/a0
    rts
