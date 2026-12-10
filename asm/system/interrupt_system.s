/* MODULE OWNERSHIP */
/* @module interrupt_system $000D36 $001878 */
/* @region m68k_code vblank_flush_dma_queue $000D36 $000F4C */
/* @region m68k_code vdp_registers_flush_cached $000F4C $000F9C */
/* @region m68k_code VdpRegister0_ApplyCached $000F9C $000FB4 */
/* @region m68k_code palette_transition_update $000FB4 $0012F4 */
/* @region m68k_code vdp_dma_enqueue_hscroll_table $0012F4 $00134A */
/* @region m68k_code vdp_dma_queue_enqueue_vscroll_table $00134A $0013A0 */
/* @region m68k_code HInt_BackdropColorSweepIfRequested $0013A0 $0013DC */
/* @region m68k_code hint_disable_clear_unreferenced $0013DC $0013FC */
/* @region m68k_code hint_restore_regs_unreferenced $0013FC $001416 */
/* @region m68k_code hint_mode_vblank_update $001416 $001420 */
/* @region pointer_table hint_mode_dispatch_table $001420 $001440 */
/* @region m68k_code hint_modes_disable_to_vscroll_a $001440 $00149C */
/* @region structured_data hint_install_vscroll_plane_a $00149C $0014A6 */
/* @region m68k_code hint_mode_vscroll_plane_b $0014A6 $0014E0 */
/* @region structured_data hint_install_vscroll_plane_b $0014E0 $0014EA */
/* @region m68k_code hint_mode_vscroll_b_buffered $0014EA $0015BE */
/* @region structured_data hint_install_hv_scroll_seq $0015BE $0015C8 */
/* @region m68k_code hint_mode_story_display_split $0015C8 $001610 */
/* @region structured_data hint_install_story_split $001610 $00161A */
/* @region m68k_code hint_mode_stream_cram_color $00161A $001654 */
/* @region structured_data hint_install_stream_cram_color $001654 $00165E */
/* @region m68k_code hint_mode_vscroll_a_8_lines $00165E $001696 */
/* @region structured_data hint_ram_vscroll_a_len $001696 $001698 */
/* @region m68k_code hint_ram_vscroll_a $001698 $0016AE */
/* @region structured_data hint_ram_vscroll_b_len $0016AE $0016B0 */
/* @region m68k_code hint_ram_vscroll_b $0016B0 $0016C6 */
/* @region structured_data hint_ram_cram_stream_len $0016C6 $0016C8 */
/* @region m68k_code hint_ram_cram_stream $0016C8 $0016DA */
/* @region structured_data hint_ram_unrooted_hv_len $0016DA $0016DC */
/* @region m68k_code hint_ram_unrooted_hv $0016DC $001702 */
/* @region structured_data hint_ram_hv_sequence_len $001702 $001704 */
/* @region m68k_code hint_ram_hv_sequence $001704 $00176E */
/* @region m68k_code hint_copy_work_range_to_runtime_table $00176E $001780 */
/* @region structured_data hint_ram_story_split_len $001780 $001782 */
/* @region m68k_code hint_ram_story_split $001782 $001878 */
/* @external ImmediateCommandInterpreter_Run $0022DE */
/* END MODULE OWNERSHIP */
/*
 * Display-interrupt support shared by VBlank and HBlank. This unit drains the
 * VDP DMA queue, updates cached registers and palette transitions, controls the
 * H-Int counter, and owns the raster-effect routines copied to work RAM.
 * General VDP command construction begins at $001878 in asm/engine/.
 */

/* @gnu_section .rom.interrupt_system.head VMA=0x00000D36 LMA=0x000D36 SIZE=0x960 */
/* @gnu_lma_symbol HIntRamImage_VScrollPlaneA_Source .rom.interrupt_system.hint0 */
/* @gnu_lma_symbol HIntRamImage_VScrollPlaneB_Source .rom.interrupt_system.hint1 */
/* @gnu_lma_symbol HIntRamImage_StreamCramColor_Source .rom.interrupt_system.hint2 */
/* @gnu_lma_symbol HIntRamImage_HVScrollSequence_Source .rom.interrupt_system.hint4 */
/* @gnu_lma_symbol HIntRamImage_StoryDisplaySplit_Source .rom.interrupt_system.hint5 */
    .section .rom.interrupt_system.head,"ax",@progbits

    .global VBlank_FlushDmaQueue
    .if GH_OPTIMIZE
    .global VBlank_FlushDmaQueue_KeepBus
    .endif
    .global VdpRegisters_FlushCached
    .global VdpRegister0_ApplyCached
    .global PaletteTransition_Update
    .global VdpDmaQueue_EnqueueHScrollTable
    .global VdpDmaQueue_EnqueueVScrollTable
    .global HInt_BackdropColorSweepIfRequested
    .global HIntMode_UpdateForVBlank

    .extern ImmediateCommandInterpreter_Run

#include "../gnu/hardware/vdp.inc"
    .include "../gnu/hardware/z80.inc"

    .include "../gnu/game_ram.inc"
    .include "../gnu/game/sega_logo.inc"
    .include "../gnu/game_vdp.inc"

/*
 * Mode-specific work-RAM overlays. Producers own the contents; the copied
 * level-4 handlers only consume them while their corresponding mode is active.
 */
    .equ HIntBufferedVScrollSource, -0x6C00 /* $FFFF9400 */
    .equ HIntVScrollStream, -0x6A00        /* $FFFF9600 */
    .equ HIntCramColorStream, -0x6800      /* $FFFF9800 */
    .equ HIntHVSeedStart, -0x67BA          /* $FFFF9846 */
    .equ HIntHVStream, -0x67B2             /* $FFFF984E */
    .equ HIntHVControlCommand0, -0x7FE4    /* $FFFF801C */
    .equ HIntHVControlCommand1, -0x7FE2    /* $FFFF801E */
    .equ HIntHVVScrollSeed, VScrollDefaultBuffer+0x50
    /* The HV sequence and the story split share HIntRuntimePhase. Each name is the phase its own handler tests. */
    .equ HIntHV_Phase_Reset, 0
    .equ HIntHV_Phase_FirstControlCommand, 1
    .equ HIntHV_Phase_SecondControlCommand, 2
    .equ HIntHV_Phase_ArmStreamCounter, 3
    .equ HIntStory_Phase_SetSecondInterval, 4
    .equ HIntStory_Phase_EnableDisplayBand, 8
    .equ HIntStory_Phase_BlankLowerRegion, 0xC

/* Palette levels are 8.8 words; the high byte is the component offset. */
    .equ PaletteTransition_ColorCount, 64
    .equ PaletteTransition_LowMask, 0x000F
    .equ PaletteTransition_MiddleMask, 0x00F0
    .equ PaletteTransition_HighMask, 0x0F00
    .equ PaletteTransition_LevelByteMask, 0xFF

/* Installation descriptors: command word, ROM size prefix, short RAM target,
 * negative terminator. Copy counts intentionally include adjacent ROM bytes;
 * they are not inferred from a handler's reachable code length.
 */
    .equ HIntInstall_CopyCommand, 0
    .equ HIntInstall_End, 0xFFFF
    .equ HIntInstall_PhaseStep, 4
    .equ HIntInstall_RteInstruction, 0x4E73
    .equ HIntCopy_SinglePlaneBytes, 0x20
    .equ HIntCopy_CramBytes, 0x20
    .equ HIntCopy_UnrootedHVBytes, 0x40
    .equ HIntCopy_HVSequenceBytes, 0x100
    .equ HIntCopy_StorySplitBytes, 0x180
    .equ HIntBufferedVScroll_CopyLongwords, 28
    .equ HIntStory_LowerRegionVScrollBias, 0x68

    /* VBlank DMA and HUD split constants (RAM symbols live in game_ram.inc). */
    .equ VDP_AutoIncrement_32, VDP_RegisterValue(VDP_Reg_AutoIncrement, 0x20)
    .equ HScrollCell_RowCount, 28
    .equ HScrollLine_VisibleWords, 0x01C0
    .equ SpriteSat_MaxEntries, 80
    .equ HudWindow_FullWords, 0x0028
    .equ HudWindow_HalfWords, 0x0014
    .equ HudWindow_HalfBytes, 0x0028
    .equ HudWindow_ScoreWords, 0x0009
    .equ HudWindow_ScoreOffset, 0x000A
    .equ HudRefresh_ScoreMask, 0x02

/* Length-prefixed ROM sources copied into the shared level-4 handler address.
 * Derived from each overlay section's load address (LMA) at link time. */
    .extern HIntRamImage_VScrollPlaneA_Source
    .extern HIntRamImage_VScrollPlaneB_Source
    .extern HIntRamImage_StreamCramColor_Source
    .extern HIntRamImage_HVScrollSequence_Source
    .extern HIntRamImage_StoryDisplaySplit_Source

/*
 * Own the Z80 bus while programming VDP DMA. Flush the backward-growing 16-byte
 * command records between VdpDmaQueue_Cursor and VdpDmaQueue_EmptyCursor. Only
 * a nonempty drain resets that cursor and VdpDmaStaging_Cursor; an empty queue
 * bypasses both publications. Upload dirty Window/HUD and SEGA row shadows,
 * release the bus, and clear the command-list chunk handshake.
 * @trash D0-D1 A0-A3
 * @preserve D2-D7 A4-A6
 * @effect SAT -> VRAM $F400, current palette/fill -> CRAM, queue -> VDP control,
 *         dirty HUD rows -> Window, optional SEGA rows -> Plane A. Clears both
 *         HUD flags, disables DMA in hardware (not cache), releases Z80 bus,
 *         clears CommandDmaTransferPending even on an empty queue.
 * @note Valid 16-byte reverse records ending at $F400, readable shadows and
 *       hardware bus acknowledgement required. Saves SR, masks at $2700,
 *       restores it before the final CLR.B: upper SR/X retained, NZVC=$4.
 *       No queue-capacity check or bus timeout; A6 stream cursor retained.
 */
VBlank_FlushDmaQueue:
VBlank_ProcessVdpDma:
    move.w  sr, -(a7)
    move.w  #0x2700, sr
    .if GH_OPTIMIZE
    bsr.s  VBlank_FlushDmaQueue_KeepBus
    move.w  #Z80_BusRequest_Release, Z80_BusRequest.l
VBlankDma_WaitForZ80Release:
    btst  #Z80_BusRequest_GrantedBit, Z80_BusRequest.l
    beq.s  VBlankDma_WaitForZ80Release
    move.w  (a7)+, sr
    clr.b  CommandDmaTransferPending.w
    rts

/*
 * Fast VBlank entry (caller already masks interrupts at SR=$2700): acquires the
 * Z80 bus once and leaves it held on return so ControllerInput_PollBoth_BusHeld
 * can poll both pads and release the bus in a single handshake.
 */
VBlank_FlushDmaQueue_KeepBus:
    .endif
    move.w  #Z80_BusRequest_Take, Z80_BusRequest.l
VBlankDma_WaitForZ80Bus:
    btst  #Z80_BusRequest_GrantedBit, Z80_BusRequest.l
    bne.s  VBlankDma_WaitForZ80Bus
    lea.l  VDP_Control.l, a0
    move.w  VdpRegisterCache_Mode2Command.w, d0
    bset  #VDP_Mode2_DmaEnabledBit, d0
    move.w  d0, (a0)
    move.w  #VDP_AutoIncrement_2, (a0)
    .if GH_OPTIMIZE
    /* Partial SAT DMA: transfer only emitted entries when SpriteRenderer_EndFrame
     * published a 1..79 count; fall back to full 80 entries (0x0140 words) for
     * direct SAT writers (e.g. Treasure/Sega logos) or skipped render frames. */
    moveq  #0, d0
    move.b  SpriteRendererDmaEntryCount.w, d0
    beq.s  VBlankDma_FullSatLength
    clr.b  SpriteRendererDmaEntryCount.w
    cmpi.w  #SpriteSat_MaxEntries, d0
    bcs.s  VBlankDma_SatLengthReady
VBlankDma_FullSatLength:
    move.w  #SpriteSat_MaxEntries, d0
VBlankDma_SatLengthReady:
    add.w  d0, d0
    add.w  d0, d0
    move.w  #VDP_RegCommand_DmaLengthLow, d1
    move.b  d0, d1
    move.w  d1, (a0)
    lsr.w  #8, d0
    ori.w  #VDP_RegCommand_DmaLengthHigh, d0
    move.w  d0, (a0)
    .else
    move.l  #VDP_DmaLengthCommands_LowHigh(0x0140), (a0)
    .endif
    move.w  #VDP_DmaSourceLowCommand(SpriteAttributeBuffer), (a0)
    move.w  #VDP_DmaSourceMidCommand(SpriteAttributeBuffer), (a0)
    move.w  #VDP_DmaSourceHigh_WorkRam, (a0)
    move.l  #VDP_Command_DmaWriteVRAM(GameVram_SpriteTable), VdpControlCommandScratch.w
    move.w  VdpControlCommandScratch.w, (a0)
    move.w  VdpControlCommandScratch_LowWord.w, (a0)
    tst.b  DisplayUpdatesEnabled.w
    .if GH_OPTIMIZE
    bne.s  VBlankDma_UploadPaletteBuffer
    .else
    bne.w  VBlankDma_UploadPaletteBuffer
    move.w  #VDP_AutoIncrement_2, (a0)
    .endif
    move.l  #VDP_Command_WriteCRAM_0000, (a0)
    lea.l  VDP_Data.l, a1
    move.w  PaletteFadeColor.w, d1
    move.w  d1, d0
    swap  d1
    move.w  d0, d1
    move.w  #0x1F, d0
VBlankDma_FillPaletteLoop:
    move.l  d1, (a1)
    dbra  d0, VBlankDma_FillPaletteLoop
    bra.opt  VBlankDma_DrainQueuedCommands
VBlankDma_UploadPaletteBuffer:
    .if GH_OPTIMIZE == 0
    move.w  #VDP_AutoIncrement_2, (a0)
    .endif
    move.l  #VDP_DmaLengthCommands_LowHigh(0x0040), (a0)
    move.w  #VDP_DmaSourceLowCommand(CurrentPaletteBuffer), (a0)
    move.w  #VDP_DmaSourceMidCommand(CurrentPaletteBuffer), (a0)
    move.w  #VDP_DmaSourceHigh_WorkRam, (a0)
    move.l  #VDP_Command_DmaWriteCRAM_0000, VdpControlCommandScratch.w
    move.w  VdpControlCommandScratch.w, (a0)
    move.w  VdpControlCommandScratch_LowWord.w, (a0)
VBlankDma_DrainQueuedCommands:
    lea.l  VdpDmaQueue_EmptyCursor.w, a2
    movea.w  VdpDmaQueue_Cursor.w, a3
    cmpa.w  a2, a3
    beq.opt  VBlank_CheckPlayerHudWindowDirty
VBlankDma_CommandLoop:
    move.l  (a3)+, (a0)
    move.l  (a3)+, (a0)
    move.l  (a3)+, (a0)
    move.w  (a3)+, (a0)
    move.w  (a3)+, (a0)
    cmpa.w  a2, a3
    bne.s  VBlankDma_CommandLoop
    /* Nonempty drain only: the empty branch above retains the staging cursor. */
    move.w  a3, VdpDmaQueue_Cursor.w
    move.w  a3, VdpDmaStaging_Cursor.w
VBlank_CheckPlayerHudWindowDirty:
    .if GH_OPTIMIZE
/*
 * Split P1/P2 HUD Window DMA: upload only the dirty player's 20-column half
 * (or only the 9-word Row-1 score span when HudRefresh_ScoreBit is the sole
 * dirty flag), falling back to full 40x3 when both players are dirty.
 */
    move.b  Player1HudUpdateFlags.w, d0
    bne.w  VBlank_HudP1Dirty
    move.b  Player2HudUpdateFlags.w, d1
    beq.w  VBlank_AfterPlayerHudWindow
    /* Only P2 dirty: cols 20..39 (+$28), or 9-word score span (+$32) if score-only. */
    clr.b  Player2HudUpdateFlags.w
    move.w  #VDP_AutoIncrement_2, (a0)
    cmpi.b  #HudRefresh_ScoreMask, d1
    bne.s  VBlank_UploadHudP2Half
    move.l  #VDP_DmaLengthCommands_LowHigh(HudWindow_ScoreWords), (a0)
    move.w  #VDP_DmaSourceLowCommand(PlayerHudWindowShadow+0x50+HudWindow_HalfBytes+HudWindow_ScoreOffset), (a0)
    move.w  #VDP_DmaSourceMidCommand(PlayerHudWindowShadow+0x50+HudWindow_HalfBytes+HudWindow_ScoreOffset), (a0)
    move.w  #VDP_DmaSourceHigh_WorkRam, (a0)
    move.l  #VDP_Command_DmaWriteVRAM(GameVram_WindowRow1+HudWindow_HalfBytes+HudWindow_ScoreOffset), VdpControlCommandScratch.w
    move.w  VdpControlCommandScratch.w, (a0)
    move.w  VdpControlCommandScratch_LowWord.w, (a0)
    bra.w  VBlank_AfterPlayerHudWindow
VBlank_UploadHudP2Half:
    move.l  #VDP_DmaLengthCommands_LowHigh(HudWindow_HalfWords), (a0)
    move.w  #VDP_DmaSourceLowCommand(PlayerHudWindowShadow+HudWindow_HalfBytes), (a0)
    move.w  #VDP_DmaSourceMidCommand(PlayerHudWindowShadow+HudWindow_HalfBytes), (a0)
    move.w  #VDP_DmaSourceHigh_WorkRam, (a0)
    move.l  #VDP_Command_DmaWriteVRAM(GameVram_WindowRow0+HudWindow_HalfBytes), VdpControlCommandScratch.w
    move.w  VdpControlCommandScratch.w, (a0)
    move.w  VdpControlCommandScratch_LowWord.w, (a0)
    move.l  #VDP_DmaLengthCommands_LowHigh(HudWindow_HalfWords), (a0)
    move.w  #VDP_DmaSourceLowCommand(PlayerHudWindowShadow+0x50+HudWindow_HalfBytes), (a0)
    move.w  #VDP_DmaSourceMidCommand(PlayerHudWindowShadow+0x50+HudWindow_HalfBytes), (a0)
    move.w  #VDP_DmaSourceHigh_WorkRam, (a0)
    move.l  #VDP_Command_DmaWriteVRAM(GameVram_WindowRow1+HudWindow_HalfBytes), VdpControlCommandScratch.w
    move.w  VdpControlCommandScratch.w, (a0)
    move.w  VdpControlCommandScratch_LowWord.w, (a0)
    move.l  #VDP_DmaLengthCommands_LowHigh(HudWindow_HalfWords), (a0)
    move.w  #VDP_DmaSourceLowCommand(PlayerHudWindowShadow+0xA0+HudWindow_HalfBytes), (a0)
    move.w  #VDP_DmaSourceMidCommand(PlayerHudWindowShadow+0xA0+HudWindow_HalfBytes), (a0)
    move.w  #VDP_DmaSourceHigh_WorkRam, (a0)
    move.l  #VDP_Command_DmaWriteVRAM(GameVram_WindowRow2+HudWindow_HalfBytes), VdpControlCommandScratch.w
    move.w  VdpControlCommandScratch.w, (a0)
    move.w  VdpControlCommandScratch_LowWord.w, (a0)
    bra.w  VBlank_AfterPlayerHudWindow
VBlank_HudP1Dirty:
    tst.b  Player2HudUpdateFlags.w
    .else
/*
 * Any nonzero player HUD-update byte
 * requests an upload of the complete shared 40x3 Window-plane shadow.
 */
    tst.b  Player1HudUpdateFlags.w
    .endif
    bne.w  VBlank_UploadPlayerHudWindow
    .if GH_OPTIMIZE
    /* Only P1 dirty: cols 0..19, or 9-word score span (+$0A) if score-only. */
    clr.b  Player1HudUpdateFlags.w
    .else
    tst.b  Player2HudUpdateFlags.w
    beq.w  VBlank_AfterPlayerHudWindow
VBlank_UploadPlayerHudWindow:
/*
 * $FFFFB200..$FFFFB24F -> Window row 0 at VRAM $D000 (40 words).
 */
    .endif
    move.w  #VDP_AutoIncrement_2, (a0)
    .if GH_OPTIMIZE
    cmpi.b  #HudRefresh_ScoreMask, d0
    bne.s  VBlank_UploadHudP1Half
    move.l  #VDP_DmaLengthCommands_LowHigh(HudWindow_ScoreWords), (a0)
    move.w  #VDP_DmaSourceLowCommand(PlayerHudWindowShadow+0x50+HudWindow_ScoreOffset), (a0)
    move.w  #VDP_DmaSourceMidCommand(PlayerHudWindowShadow+0x50+HudWindow_ScoreOffset), (a0)
    move.w  #VDP_DmaSourceHigh_WorkRam, (a0)
    move.l  #VDP_Command_DmaWriteVRAM(GameVram_WindowRow1+HudWindow_ScoreOffset), VdpControlCommandScratch.w
    move.w  VdpControlCommandScratch.w, (a0)
    move.w  VdpControlCommandScratch_LowWord.w, (a0)
    bra.w  VBlank_AfterPlayerHudWindow
VBlank_UploadHudP1Half:
    move.l  #VDP_DmaLengthCommands_LowHigh(HudWindow_HalfWords), (a0)
    .else
    move.l  #VDP_DmaLengthCommands_LowHigh(0x0028), (a0)
    .endif
    move.w  #VDP_DmaSourceLowCommand(PlayerHudWindowShadow), (a0)
    move.w  #VDP_DmaSourceMidCommand(PlayerHudWindowShadow), (a0)
    move.w  #VDP_DmaSourceHigh_WorkRam, (a0)
    move.l  #VDP_Command_DmaWriteVRAM(GameVram_WindowRow0), VdpControlCommandScratch.w
    move.w  VdpControlCommandScratch.w, (a0)
    move.w  VdpControlCommandScratch_LowWord.w, (a0)
    .if GH_OPTIMIZE
    move.l  #VDP_DmaLengthCommands_LowHigh(HudWindow_HalfWords), (a0)
    .else
/*
 * $FFFFB250..$FFFFB29F -> Window row 1 at VRAM $D080.
 */
    move.w  #VDP_AutoIncrement_2, (a0)
    move.l  #VDP_DmaLengthCommands_LowHigh(0x0028), (a0)
    .endif
    move.w  #VDP_DmaSourceLowCommand(PlayerHudWindowShadow+0x50), (a0)
    move.w  #VDP_DmaSourceMidCommand(PlayerHudWindowShadow+0x50), (a0)
    move.w  #VDP_DmaSourceHigh_WorkRam, (a0)
    move.l  #VDP_Command_DmaWriteVRAM(GameVram_WindowRow1), VdpControlCommandScratch.w
    move.w  VdpControlCommandScratch.w, (a0)
    move.w  VdpControlCommandScratch_LowWord.w, (a0)
    .if GH_OPTIMIZE
    move.l  #VDP_DmaLengthCommands_LowHigh(HudWindow_HalfWords), (a0)
    move.w  #VDP_DmaSourceLowCommand(PlayerHudWindowShadow+0xA0), (a0)
    move.w  #VDP_DmaSourceMidCommand(PlayerHudWindowShadow+0xA0), (a0)
    move.w  #VDP_DmaSourceHigh_WorkRam, (a0)
    move.l  #VDP_Command_DmaWriteVRAM(GameVram_WindowRow2), VdpControlCommandScratch.w
    move.w  VdpControlCommandScratch.w, (a0)
    move.w  VdpControlCommandScratch_LowWord.w, (a0)
    bra.s  VBlank_AfterPlayerHudWindow
VBlank_UploadPlayerHudWindow:
/*
 * Both players dirty: full 40x3 Window-plane upload ($D000/$D080/$D100).
 */
    .else
/*
 * $FFFFB2A0..$FFFFB2EF -> Window row 2 at VRAM $D100.
 */
    .endif
    move.w  #VDP_AutoIncrement_2, (a0)
    .if GH_OPTIMIZE
    move.l  #VDP_DmaLengthCommands_LowHigh(HudWindow_FullWords), (a0)
    move.w  #VDP_DmaSourceLowCommand(PlayerHudWindowShadow), (a0)
    move.w  #VDP_DmaSourceMidCommand(PlayerHudWindowShadow), (a0)
    move.w  #VDP_DmaSourceHigh_WorkRam, (a0)
    move.l  #VDP_Command_DmaWriteVRAM(GameVram_WindowRow0), VdpControlCommandScratch.w
    move.w  VdpControlCommandScratch.w, (a0)
    move.w  VdpControlCommandScratch_LowWord.w, (a0)
    move.l  #VDP_DmaLengthCommands_LowHigh(HudWindow_FullWords), (a0)
    move.w  #VDP_DmaSourceLowCommand(PlayerHudWindowShadow+0x50), (a0)
    move.w  #VDP_DmaSourceMidCommand(PlayerHudWindowShadow+0x50), (a0)
    move.w  #VDP_DmaSourceHigh_WorkRam, (a0)
    move.l  #VDP_Command_DmaWriteVRAM(GameVram_WindowRow1), VdpControlCommandScratch.w
    move.w  VdpControlCommandScratch.w, (a0)
    move.w  VdpControlCommandScratch_LowWord.w, (a0)
    move.l  #VDP_DmaLengthCommands_LowHigh(HudWindow_FullWords), (a0)
    .else
    move.l  #VDP_DmaLengthCommands_LowHigh(0x0028), (a0)
    .endif
    move.w  #VDP_DmaSourceLowCommand(PlayerHudWindowShadow+0xA0), (a0)
    move.w  #VDP_DmaSourceMidCommand(PlayerHudWindowShadow+0xA0), (a0)
    move.w  #VDP_DmaSourceHigh_WorkRam, (a0)
    move.l  #VDP_Command_DmaWriteVRAM(GameVram_WindowRow2), VdpControlCommandScratch.w
    move.w  VdpControlCommandScratch.w, (a0)
    move.w  VdpControlCommandScratch_LowWord.w, (a0)
    clr.b  Player1HudUpdateFlags.w
    clr.b  Player2HudUpdateFlags.w
VBlank_AfterPlayerHudWindow:
    move.w  SegaLogoEffectActive.w, d0
    beq.w  VBlankDma_ReleaseBusAndAcknowledge
    move.w  #VDP_AutoIncrement_2, (a0)
    move.l  #VDP_DmaLengthCommands_LowHigh(0x0028), (a0)
    move.w  #VDP_DmaSourceLowCommand(SEGALogoPlaneLayoutBuffer), (a0)
    move.w  #VDP_DmaSourceMidCommand(SEGALogoPlaneLayoutBuffer), (a0)
    move.w  #VDP_DmaSourceHigh_WorkRam, (a0)
    move.l  #VDP_Command_DmaWriteVRAM(GameVram_PlaneB+10*GameVram_NameTableRowBytes), VdpControlCommandScratch.w
    move.w  VdpControlCommandScratch.w, (a0)
    move.w  VdpControlCommandScratch_LowWord.w, (a0)
    .if GH_OPTIMIZE == 0
    move.w  #VDP_AutoIncrement_2, (a0)
    .endif
    move.l  #VDP_DmaLengthCommands_LowHigh(0x0028), (a0)
    move.w  #VDP_DmaSourceLowCommand(SEGALogoPlaneLayoutBuffer+SEGALogo_PlaneRowStride), (a0)
    move.w  #VDP_DmaSourceMidCommand(SEGALogoPlaneLayoutBuffer+SEGALogo_PlaneRowStride), (a0)
    move.w  #VDP_DmaSourceHigh_WorkRam, (a0)
    move.l  #VDP_Command_DmaWriteVRAM(GameVram_PlaneB+11*GameVram_NameTableRowBytes), VdpControlCommandScratch.w
    move.w  VdpControlCommandScratch.w, (a0)
    move.w  VdpControlCommandScratch_LowWord.w, (a0)
    .if GH_OPTIMIZE == 0
    move.w  #VDP_AutoIncrement_2, (a0)
    .endif
    move.l  #VDP_DmaLengthCommands_LowHigh(0x0028), (a0)
    move.w  #VDP_DmaSourceLowCommand(SEGALogoPlaneLayoutBuffer+2*SEGALogo_PlaneRowStride), (a0)
    move.w  #VDP_DmaSourceMidCommand(SEGALogoPlaneLayoutBuffer+2*SEGALogo_PlaneRowStride), (a0)
    move.w  #VDP_DmaSourceHigh_WorkRam, (a0)
    move.l  #VDP_Command_DmaWriteVRAM(GameVram_PlaneB+12*GameVram_NameTableRowBytes), VdpControlCommandScratch.w
    move.w  VdpControlCommandScratch.w, (a0)
    move.w  VdpControlCommandScratch_LowWord.w, (a0)
    .if GH_OPTIMIZE == 0
    move.w  #VDP_AutoIncrement_2, (a0)
    .endif
    move.l  #VDP_DmaLengthCommands_LowHigh(0x0028), (a0)
    move.w  #VDP_DmaSourceLowCommand(SEGALogoPlaneLayoutBuffer+3*SEGALogo_PlaneRowStride), (a0)
    move.w  #VDP_DmaSourceMidCommand(SEGALogoPlaneLayoutBuffer+3*SEGALogo_PlaneRowStride), (a0)
    move.w  #VDP_DmaSourceHigh_WorkRam, (a0)
    move.l  #VDP_Command_DmaWriteVRAM(GameVram_PlaneB+13*GameVram_NameTableRowBytes), VdpControlCommandScratch.w
    move.w  VdpControlCommandScratch.w, (a0)
    move.w  VdpControlCommandScratch_LowWord.w, (a0)
/* Restore default auto-increment=2 (after optional Cell-mode $8F20 HScroll DMA),
 * disable VDP DMA, clear pending latch, and return with Z80 bus still held. */
VBlankDma_ReleaseBusAndAcknowledge:
    .if GH_OPTIMIZE
    move.w  #VDP_AutoIncrement_2, (a0)
    .endif
    move.w  VdpRegisterCache_Mode2Command.w, d0
    bclr  #VDP_Mode2_DmaEnabledBit, d0
    move.w  d0, (a0)
    .if GH_OPTIMIZE == 0
    move.w  #Z80_BusRequest_Release, Z80_BusRequest.l
VBlankDma_WaitForZ80Release:
    btst  #Z80_BusRequest_GrantedBit, Z80_BusRequest.l
    beq.s  VBlankDma_WaitForZ80Release
    move.w  (a7)+, sr
    .endif
    clr.b  CommandDmaTransferPending.w
    rts

/*
 * The routines the vertical-blank handler calls: the cached VDP register 0 write,
 * the palette transition step, and the two DMA-queue enqueue entries.
 *
 * They are separated from the handler because other code calls them too - a
 * game state queues a transfer through $0012F4 or $00134A outside the interrupt -
 * but they share the queue and register cache with it.
 */

/*
 * @trash A0
 * @preserve D0-D7 A1-A6
 * @effect Write cached registers 1..18 in order; R0 and DMA registers omitted.
 * @note Cache unchanged; upper SR/X unchanged; NZVC follows final R18 command.
 */

VdpRegisters_FlushCached:
    lea  VDP_Control.l, a0
    .if GH_OPTIMIZE
    move.l  a1, -(a7)
    lea  VdpRegisterCache_Mode2Command.w, a1
    /* Flush contiguous R1..R18 as 9 longword pairs (-76 cyc/frame vs 18x abs.w);
     * preserves full restore for HIntRam_StoryDisplaySplit / HVScrollSequence. */
    move.l  (a1)+, (a0)
    move.l  (a1)+, (a0)
    move.l  (a1)+, (a0)
    move.l  (a1)+, (a0)
    move.l  (a1)+, (a0)
    move.l  (a1)+, (a0)
    move.l  (a1)+, (a0)
    move.l  (a1)+, (a0)
    move.l  (a1)+, (a0)
    movea.l  (a7)+, a1
    .else
    move.w  VdpRegisterCache_Mode2Command.w, (a0)
    move.w  VdpRegisterCache_PlaneACommand.w, (a0)
    move.w  VdpRegisterCache_WindowCommand.w, (a0)
    move.w  VdpRegisterCache_PlaneBCommand.w, (a0)
    move.w  VdpRegisterCache_SpriteTableCommand.w, (a0)
    move.w  VdpRegisterCache_Register6Command.w, (a0)
    move.w  VdpRegisterCache_BackdropCommand.w, (a0)
    move.w  VdpRegisterCache_Register8Command.w, (a0)
    move.w  VdpRegisterCache_Register9Command.w, (a0)
    move.w  VdpRegisterCache_HIntCounterCommand.w, (a0)
    move.w  VdpRegisterCache_Mode3Command.w, (a0)
    move.w  VdpRegisterCache_Mode4Command.w, (a0)
    move.w  VdpRegisterCache_HScrollTableCommand.w, (a0)
    move.w  VdpRegisterCache_Register14Command.w, (a0)
    move.w  VdpRegisterCache_AutoIncrementCommand.w, (a0)
    move.w  VdpRegisterCache_PlaneSizeCommand.w, (a0)
    move.w  VdpRegisterCache_WindowHPosCommand.w, (a0)
    move.w  VdpRegisterCache_WindowVPosCommand.w, (a0)
    .endif
    rts

/*
 * @trash D0
 * @preserve D1-D7 A0-A6
 * @effect Apply cached R0, but mask its H-Int enable bit if display updates are
 *         disabled. Cache unchanged; no queue write.
 * @note Upper SR/X retained; NZVC from written command word; no SR masking.
 */

VdpRegister0_ApplyCached:
    move.w  VdpRegisterCache_Mode1Command.w, d0
    tst.b  DisplayUpdatesEnabled.w
    bne.opt  VdpRegister0_Write
    bclr  #VDP_Mode1_HIntEnabledBit, d0
VdpRegister0_Write:
    move.w  d0, VDP_Control.l
    rts

/*
 * Global 8.8 palette transition. Negative step returns from black/white to
 * target; positive step fades away. On positive level-zero entry, transformed
 * CURRENT is copied to both buffers, so TARGET already includes that first
 * offset. Later calls transform this captured TARGET, not the original source.
 * @trash D0-D7 A0-A1
 * @preserve A2-A6
 * @effect RuntimeControlFlags sign pauses all work; step zero returns. Updates
 *         64 current words, and target only on positive capture. Negative step
 *         clamps level at zero and stops there. Positive step renders before
 *         clamping at $1000, then clears step/display-enabled cache bit/latch.
 *         PaletteFadeColor zero subtracts toward black; ANY nonzero adds toward
 *         $0FFF, not toward that color's channel values. No CRAM/queue write.
 * @note Level's high byte supplies nibble offsets; low byte is fractional.
 *       Component arithmetic saturates on normal 0..$1000 levels/small steps;
 *       arbitrary signed/wrapped parameters retain native word arithmetic.
 *       No fade-in display-enable write. Upper SR unchanged; CCR/X unspecified.
 */
PaletteTransition_Update:
    tst.b  RuntimeControlFlags.w
    bpl.w  PaletteTransition_SelectMode
    rts
PaletteTransition_SelectMode:
    tst.w  PaletteFadeColor.w
    bne.w  PaletteWhite_SelectDirection
    move.w  PaletteTransitionStep.w, d0
    bmi.w  PaletteBlack_DecreaseLevel
    bne.w  PaletteBlack_IncreaseLevel
    rts
PaletteBlack_DecreaseLevel:
    add.w  d0, PaletteTransitionLevel.w
    bpl.w  PaletteBlack_BlendTarget
    clr.w  PaletteTransitionLevel.w
PaletteBlack_BlendTarget:
    lea.l  CurrentPaletteBuffer.w, a0
    lea.l  TargetPaletteBuffer.w, a1
    move.b  PaletteTransitionLevel.w, d5
    andi.w  #PaletteTransition_LevelByteMask, d5
    move.w  d5, d6
    lsl.w  #0x4, d6
    move.w  d6, d7
    lsl.w  #0x4, d7
    move.w  #(PaletteTransition_ColorCount-1), d1
PaletteBlack_BlendTargetLoop:
    move.w  (a1)+, d2
    move.w  d2, d3
    move.w  d2, d4
    andi.w  #PaletteTransition_LowMask, d2
    beq.w  PaletteBlack_TargetLowReady
    sub.w  d5, d2
    bpl.w  PaletteBlack_TargetLowReady
    clr.w  d2
PaletteBlack_TargetLowReady:
    andi.w  #PaletteTransition_MiddleMask, d3
    beq.w  PaletteBlack_TargetMiddleReady
    sub.w  d6, d3
    bpl.w  PaletteBlack_TargetMiddleReady
    clr.w  d3
PaletteBlack_TargetMiddleReady:
    andi.w  #PaletteTransition_HighMask, d4
    beq.w  PaletteBlack_TargetHighReady
    sub.w  d7, d4
    bpl.w  PaletteBlack_TargetHighReady
    clr.w  d4
PaletteBlack_TargetHighReady:
    or.w  d3, d2
    or.w  d4, d2
    move.w  d2, (a0)+
    dbra  d1, PaletteBlack_BlendTargetLoop
    tst.w  PaletteTransitionLevel.w
    bne.w  PaletteBlack_Return
    clr.w  PaletteTransitionStep.w
PaletteBlack_Return:
    rts
PaletteBlack_IncreaseLevel:
    tst.w  PaletteTransitionLevel.w
    bne.w  PaletteBlack_ContinueBlend
    add.w  d0, PaletteTransitionLevel.w
    lea.l  CurrentPaletteBuffer.w, a0
    lea.l  TargetPaletteBuffer.w, a1
    move.b  PaletteTransitionLevel.w, d5
    andi.w  #PaletteTransition_LevelByteMask, d5
    move.w  d5, d6
    lsl.w  #0x4, d6
    move.w  d6, d7
    lsl.w  #0x4, d7
    move.w  #(PaletteTransition_ColorCount-1), d1
PaletteBlack_CaptureSourceLoop:
    move.w  (a0), d2
    move.w  d2, d3
    move.w  d2, d4
    andi.w  #PaletteTransition_LowMask, d2
    beq.w  PaletteBlack_SourceLowReady
    sub.w  d5, d2
    bpl.w  PaletteBlack_SourceLowReady
    clr.w  d2
PaletteBlack_SourceLowReady:
    andi.w  #PaletteTransition_MiddleMask, d3
    beq.w  PaletteBlack_SourceMiddleReady
    sub.w  d6, d3
    bpl.w  PaletteBlack_SourceMiddleReady
    clr.w  d3
PaletteBlack_SourceMiddleReady:
    andi.w  #PaletteTransition_HighMask, d4
    beq.w  PaletteBlack_SourceHighReady
    sub.w  d7, d4
    bpl.w  PaletteBlack_SourceHighReady
    clr.w  d4
PaletteBlack_SourceHighReady:
    or.w  d3, d2
    or.w  d4, d2
    move.w  d2, (a0)+
    move.w  d2, (a1)+
    dbra  d1, PaletteBlack_CaptureSourceLoop
    cmpi.w  #PaletteTransition_FullyFadedLevel, PaletteTransitionLevel.w
    blt.w  PaletteBlack_CaptureReturn
    move.w  #PaletteTransition_FullyFadedLevel, PaletteTransitionLevel.w
    clr.w  PaletteTransitionStep.w
    bclr.b  #VDP_Mode2_DisplayEnabledBit, VdpRegisterCache_Mode2Value.w
    clr.b  DisplayUpdatesEnabled.w
PaletteBlack_CaptureReturn:
    rts
PaletteBlack_ContinueBlend:
    add.w  d0, PaletteTransitionLevel.w
    lea.l  CurrentPaletteBuffer.w, a0
    lea.l  TargetPaletteBuffer.w, a1
    move.b  PaletteTransitionLevel.w, d5
    andi.w  #PaletteTransition_LevelByteMask, d5
    move.w  d5, d6
    lsl.w  #0x4, d6
    move.w  d6, d7
    lsl.w  #0x4, d7
    move.w  #(PaletteTransition_ColorCount-1), d1
PaletteBlack_ContinueBlendLoop:
    move.w  (a1)+, d2
    move.w  d2, d3
    move.w  d2, d4
    andi.w  #PaletteTransition_LowMask, d2
    beq.w  PaletteBlack_ContinueLowReady
    sub.w  d5, d2
    bpl.w  PaletteBlack_ContinueLowReady
    clr.w  d2
PaletteBlack_ContinueLowReady:
    andi.w  #PaletteTransition_MiddleMask, d3
    beq.w  PaletteBlack_ContinueMiddleReady
    sub.w  d6, d3
    bpl.w  PaletteBlack_ContinueMiddleReady
    clr.w  d3
PaletteBlack_ContinueMiddleReady:
    andi.w  #PaletteTransition_HighMask, d4
    beq.w  PaletteBlack_ContinueHighReady
    sub.w  d7, d4
    bpl.w  PaletteBlack_ContinueHighReady
    clr.w  d4
PaletteBlack_ContinueHighReady:
    or.w  d3, d2
    or.w  d4, d2
    move.w  d2, (a0)+
    dbra  d1, PaletteBlack_ContinueBlendLoop
    cmpi.w  #PaletteTransition_FullyFadedLevel, PaletteTransitionLevel.w
    blt.w  PaletteBlack_ContinueReturn
    move.w  #PaletteTransition_FullyFadedLevel, PaletteTransitionLevel.w
    clr.w  PaletteTransitionStep.w
    bclr.b  #VDP_Mode2_DisplayEnabledBit, VdpRegisterCache_Mode2Value.w
    clr.b  DisplayUpdatesEnabled.w
PaletteBlack_ContinueReturn:
    rts
PaletteWhite_SelectDirection:
    move.w  PaletteTransitionStep.w, d0
    bmi.w  PaletteWhite_DecreaseLevel
    bne.w  PaletteWhite_IncreaseLevel
    rts
PaletteWhite_DecreaseLevel:
    add.w  d0, PaletteTransitionLevel.w
    bpl.w  PaletteWhite_BlendTarget
    clr.w  PaletteTransitionLevel.w
PaletteWhite_BlendTarget:
    lea.l  CurrentPaletteBuffer.w, a0
    lea.l  TargetPaletteBuffer.w, a1
    move.b  PaletteTransitionLevel.w, d5
    andi.w  #PaletteTransition_LevelByteMask, d5
    move.w  d5, d6
    lsl.w  #0x4, d6
    move.w  d6, d7
    lsl.w  #0x4, d7
    move.w  #(PaletteTransition_ColorCount-1), d1
PaletteWhite_BlendTargetLoop:
    move.w  (a1)+, d2
    move.w  d2, d3
    move.w  d2, d4
    andi.w  #PaletteTransition_LowMask, d2
    andi.w  #PaletteTransition_MiddleMask, d3
    andi.w  #PaletteTransition_HighMask, d4
    add.w  d5, d2
    cmpi.w  #0xF, d2
    bls.w  PaletteWhite_TargetLowReady
    move.w  #0xF, d2
PaletteWhite_TargetLowReady:
    add.w  d6, d3
    cmpi.w  #0xF0, d3
    bls.w  PaletteWhite_TargetMiddleReady
    move.w  #0xF0, d3
PaletteWhite_TargetMiddleReady:
    add.w  d7, d4
    cmpi.w  #0xF00, d4
    bls.w  PaletteWhite_TargetHighReady
    move.w  #0xF00, d4
PaletteWhite_TargetHighReady:
    or.w  d3, d2
    or.w  d4, d2
    move.w  d2, (a0)+
    dbra  d1, PaletteWhite_BlendTargetLoop
    tst.w  PaletteTransitionLevel.w
    bne.w  PaletteWhite_BlendReturn
    clr.w  PaletteTransitionStep.w
PaletteWhite_BlendReturn:
    rts
PaletteWhite_IncreaseLevel:
    tst.w  PaletteTransitionLevel.w
    bne.w  PaletteWhite_ContinueBlend
    add.w  d0, PaletteTransitionLevel.w
    lea.l  CurrentPaletteBuffer.w, a0
    lea.l  TargetPaletteBuffer.w, a1
    move.b  PaletteTransitionLevel.w, d5
    andi.w  #PaletteTransition_LevelByteMask, d5
    move.w  d5, d6
    lsl.w  #0x4, d6
    move.w  d6, d7
    lsl.w  #0x4, d7
    move.w  #(PaletteTransition_ColorCount-1), d1
PaletteWhite_CaptureSourceLoop:
    move.w  (a0), d2
    move.w  d2, d3
    move.w  d2, d4
    andi.w  #PaletteTransition_LowMask, d2
    andi.w  #PaletteTransition_MiddleMask, d3
    andi.w  #PaletteTransition_HighMask, d4
    add.w  d5, d2
    cmpi.w  #0xF, d2
    bls.w  PaletteWhite_SourceLowReady
    move.w  #0xF, d2
PaletteWhite_SourceLowReady:
    add.w  d6, d3
    cmpi.w  #0xF0, d3
    bls.w  PaletteWhite_SourceMiddleReady
    move.w  #0xF0, d3
PaletteWhite_SourceMiddleReady:
    add.w  d7, d4
    cmpi.w  #0xF00, d4
    bls.w  PaletteWhite_SourceHighReady
    move.w  #0xF00, d4
PaletteWhite_SourceHighReady:
    or.w  d3, d2
    or.w  d4, d2
    move.w  d2, (a0)+
    move.w  d2, (a1)+
    dbra  d1, PaletteWhite_CaptureSourceLoop
    cmpi.w  #PaletteTransition_FullyFadedLevel, PaletteTransitionLevel.w
    blt.w  PaletteWhite_CaptureReturn
    move.w  #PaletteTransition_FullyFadedLevel, PaletteTransitionLevel.w
    clr.w  PaletteTransitionStep.w
    bclr.b  #VDP_Mode2_DisplayEnabledBit, VdpRegisterCache_Mode2Value.w
    clr.b  DisplayUpdatesEnabled.w
PaletteWhite_CaptureReturn:
    rts
PaletteWhite_ContinueBlend:
    add.w  d0, PaletteTransitionLevel.w
    lea.l  CurrentPaletteBuffer.w, a0
    lea.l  TargetPaletteBuffer.w, a1
    move.b  PaletteTransitionLevel.w, d5
    andi.w  #PaletteTransition_LevelByteMask, d5
    move.w  d5, d6
    lsl.w  #0x4, d6
    move.w  d6, d7
    lsl.w  #0x4, d7
    move.w  #(PaletteTransition_ColorCount-1), d1
PaletteWhite_ContinueBlendLoop:
    move.w  (a1)+, d2
    move.w  d2, d3
    move.w  d2, d4
    andi.w  #PaletteTransition_LowMask, d2
    andi.w  #PaletteTransition_MiddleMask, d3
    andi.w  #PaletteTransition_HighMask, d4
    add.w  d5, d2
    cmpi.w  #0xF, d2
    bls.w  PaletteWhite_ContinueLowReady
    move.w  #0xF, d2
PaletteWhite_ContinueLowReady:
    add.w  d6, d3
    cmpi.w  #0xF0, d3
    bls.w  PaletteWhite_ContinueMiddleReady
    move.w  #0xF0, d3
PaletteWhite_ContinueMiddleReady:
    add.w  d7, d4
    cmpi.w  #0xF00, d4
    bls.w  PaletteWhite_ContinueHighReady
    move.w  #0xF00, d4
PaletteWhite_ContinueHighReady:
    or.w  d3, d2
    or.w  d4, d2
    move.w  d2, (a0)+
    dbra  d1, PaletteWhite_ContinueBlendLoop
    cmpi.w  #PaletteTransition_FullyFadedLevel, PaletteTransitionLevel.w
    blt.w  PaletteWhite_ContinueReturn
    move.w  #PaletteTransition_FullyFadedLevel, PaletteTransitionLevel.w
    clr.w  PaletteTransitionStep.w
    bclr.b  #VDP_Mode2_DisplayEnabledBit, VdpRegisterCache_Mode2Value.w
    clr.b  DisplayUpdatesEnabled.w
PaletteWhite_ContinueReturn:
    rts

/*
 * Prepend the HScroll-table DMA for the next VBlank. HScrollDmaSource points
 * at the generated Plane-A/Plane-B row pairs; the scroll mode selects either
 * one pair or the complete 256-pair table at VRAM $F000.
 * @trash D0-D1 A0
 * @preserve D2-D7 A1-A6
 * @effect Prepend/publish one 16-byte record; scroll-mode bit 1 selects 512
 *         words, otherwise two. The long upload covers 256 row pairs, including
 *         the visible 224 lines; no immediate VDP/staging/latch write.
 * @note Even 24-bit source required, low bit discarded; no capacity/SR guard.
 *       Upper SR unchanged; CCR/X unspecified.
 */
VdpDmaQueue_EnqueueHScrollTable:
    movea.w  VdpDmaQueue_Cursor.w, a0
    .if GH_OPTIMIZE
    move.b  VdpRegisterCache_ScrollModeValue.w, d0
    btst  #VDP_HScroll_ModeBit1, d0
    beq.w  HScrollDma_WholePlane
    btst  #VDP_HScroll_ModeBit0, d0
    bne.w  HScrollDma_LineMode
    /* Cell mode (R11 & 3 == 2): pack the 28 visible Plane A/B cell words from
     * stride-0x20 source rows into two contiguous 56-byte buffers and enqueue
     * two 28-word DMAs using auto-increment 0x20 ($8F20) -- saves 912 B/frame. */
    movem.l  a1-a2, -(a7)
    movea.l  HScrollDmaSource.w, a1
    lea.l  HScrollCellPackPlaneA.w, a2
    moveq  #6, d0
HScrollDma_PackCellLoop:
    move.w  (a1), (a2)
    move.w  2(a1), 0x40(a2)
    move.w  0x20(a1), 2(a2)
    move.w  0x22(a1), 0x42(a2)
    move.w  0x40(a1), 4(a2)
    move.w  0x42(a1), 0x44(a2)
    move.w  0x60(a1), 6(a2)
    move.w  0x62(a1), 0x46(a2)
    lea.l  0x80(a1), a1
    addq.w  #8, a2
    dbra  d0, HScrollDma_PackCellLoop
    movem.l  (a7)+, a1-a2
    /* Record 1: Plane B (28 words -> VRAM $F002, stride 0x20). */
    move.l  #VDP_Command_DmaWriteVRAM(GameVram_HScrollTable+2), -(a0)
    move.w  #VDP_DmaSourceLowCommand(HScrollCellPackPlaneB), -(a0)
    move.w  #VDP_DmaSourceMidCommand(HScrollCellPackPlaneB), -(a0)
    move.w  #VDP_DmaSourceHigh_WorkRam, -(a0)
    move.w  #VDP_AutoIncrement_32, -(a0)
    move.l  #VDP_DmaLengthCommands_HighLow(HScrollCell_RowCount), -(a0)
    /* Record 2: Plane A (28 words -> VRAM $F000, stride 0x20). */
    move.l  #VDP_Command_DmaWriteVRAM(GameVram_HScrollTable), -(a0)
    move.w  #VDP_DmaSourceLowCommand(HScrollCellPackPlaneA), -(a0)
    move.w  #VDP_DmaSourceMidCommand(HScrollCellPackPlaneA), -(a0)
    move.w  #VDP_DmaSourceHigh_WorkRam, -(a0)
    move.w  #VDP_AutoIncrement_32, -(a0)
    move.l  #VDP_DmaLengthCommands_HighLow(HScrollCell_RowCount), -(a0)
    move.w  a0, VdpDmaQueue_Cursor.w
    rts
HScrollDma_LineMode:
    /* Line mode (R11 & 3 == 3): 224 visible line pairs (0x01C0 words = 896 B). */
    move.l  #VDP_DmaLengthCommands_HighLow(HScrollLine_VisibleWords), d1
    bra.s  HScrollDma_BuildSingleRecord
HScrollDma_WholePlane:
    move.l  #VDP_DmaLengthCommands_HighLow(0x0002), d1
HScrollDma_BuildSingleRecord:
    move.l  #VDP_Command_DmaWriteVRAM(GameVram_HScrollTable), -(a0)
    .else
    move.l  #0x70000083, -(a0)
    .endif
    move.l  HScrollDmaSource.w, d0
    andi.l  #0xFFFFFF, d0
    lsr.l  #0x1, d0
    .if GH_OPTIMIZE
    move.l  d1, -(a7)
    .endif
    move.w  #VDP_RegCommand_DmaSourceLow, d1
    move.b  d0, d1
    move.w  d1, -(a0)
    lsr.l  #0x8, d0
    move.w  #VDP_RegCommand_DmaSourceMid, d1
    move.b  d0, d1
    move.w  d1, -(a0)
    lsr.l  #0x8, d0
    move.w  #VDP_RegCommand_DmaSourceHigh, d1
    move.b  d0, d1
    move.w  d1, -(a0)
    move.w  #VDP_AutoIncrement_2, -(a0)
    .if GH_OPTIMIZE
    move.l  (a7)+, -(a0)
    .else
    btst.b  #VDP_HScroll_ModeBit1, VdpRegisterCache_ScrollModeValue.w
    bne.w  HScrollDma_UseFullTable
    move.l  #VDP_DmaLengthCommands_HighLow(0x0002), -(a0)
    bra.w  HScrollDma_Commit
HScrollDma_UseFullTable:
    move.l  #VDP_DmaLengthCommands_HighLow(0x0200), -(a0)
HScrollDma_Commit:
    .endif
    move.w  a0, VdpDmaQueue_Cursor.w
    rts

/*
 * Prepend the VScroll-table DMA for the next VBlank. VScrollDmaSource points
 * at interleaved Plane-A/Plane-B words; the scroll mode selects one pair or
 * 20 column pairs at VSRAM $0000.
 * @trash D0-D1 A0
 * @preserve D2-D7 A1-A6
 * @effect Prepend/publish one 16-byte record; mode bit 2 selects forty words,
 *         otherwise two. No immediate VDP/staging/latch write.
 * @note Even 24-bit source required, low bit discarded; no capacity/SR guard.
 *       Upper SR unchanged; CCR/X unspecified.
 */
VdpDmaQueue_EnqueueVScrollTable:
    movea.w  VdpDmaQueue_Cursor.w, a0
    move.l  #0x40000090, -(a0)
    move.l  VScrollDmaSource.w, d0
    andi.l  #0xFFFFFF, d0
    lsr.l  #0x1, d0
    move.w  #VDP_RegCommand_DmaSourceLow, d1
    move.b  d0, d1
    move.w  d1, -(a0)
    lsr.l  #0x8, d0
    move.w  #VDP_RegCommand_DmaSourceMid, d1
    move.b  d0, d1
    move.w  d1, -(a0)
    lsr.l  #0x8, d0
    move.w  #VDP_RegCommand_DmaSourceHigh, d1
    move.b  d0, d1
    move.w  d1, -(a0)
    move.w  #VDP_AutoIncrement_2, -(a0)
    btst.b  #VDP_VScroll_PerTwoTilesBit, VdpRegisterCache_ScrollModeValue.w
    bne.w  VScrollDma_UseColumnTable
    move.l  #VDP_DmaLengthCommands_HighLow(0x0002), -(a0)
    bra.w  VScrollDma_Commit
VScrollDma_UseColumnTable:
    move.l  #VDP_DmaLengthCommands_HighLow(0x0028), -(a0)
VScrollDma_Commit:
    move.w  a0, VdpDmaQueue_Cursor.w
    rts

/*
 * The H-interrupt's own VDP register control: enabling the interrupt and setting
 * the line counter.
 *
 * HInt_BackdropColorSweepIfRequested is rooted. The two reduced variants below
 * have no identified caller; their display effects stay explicit.
 */

/*
 * When HIntBackdropSweepEnabled is negative, blank the display, sweep VDP
 * backdrop-color register 7 from palette entry 15 down to 0, then restore
 * cached registers 1 and 7. The visual reason for the rapid sweep is not yet
 * established.
 * @trash D0-D1
 * @preserve D2-D7 A0-A6
 * @effect Negative request writes display-off R1, R7 indices 15..0, then cached
 *         R1/R7. Nonnegative request writes nothing; request/cache unchanged.
 * @note Upper SR unchanged; CCR/X unspecified; no mask or port-lock guard.
 */
HInt_BackdropColorSweepIfRequested:
    tst.b  HIntBackdropSweepEnabled.w
    bpl.w  HInt_BackdropSweepReturn
    move.w  VdpRegisterCache_Mode2Command.w, d0
    bclr  #VDP_Mode2_DisplayEnabledBit, d0
    move.w  d0, VDP_Control.l
    move.w  #0xF, d0
HInt_BackdropSweepLoop:
    move.w  d0, d1
    ori.w  #VDP_RegCommand_Backdrop, d1
    move.w  d1, VDP_Control.l
    dbra  d0, HInt_BackdropSweepLoop
    move.w  VdpRegisterCache_Mode2Command.w, VDP_Control.l
    move.w  VdpRegisterCache_BackdropCommand.w, VDP_Control.l
HInt_BackdropSweepReturn:
    rts

/*
 * No identified root: negative request blanks display and sets backdrop zero.
 * @trash D0
 * @preserve D1-D7 A0-A6
 * @effect Conditional R1/R7 writes; no cache/request updates or restoration.
 * @note Upper SR unchanged; CCR/X unspecified, no mask/port-lock guard.
 */
HInt_DisableAndClearRegister7_Unreferenced:
    tst.b  HIntBackdropSweepEnabled.w
    bpl.w  HInt_DisableAndClearReturn
    move.w  VdpRegisterCache_Mode2Command.w, d0
    bclr  #VDP_Mode2_DisplayEnabledBit, d0
    move.w  d0, VDP_Control.l
    move.w  #VDP_RegisterValue(VDP_Reg_Backdrop,0x00), VDP_Control.l
HInt_DisableAndClearReturn:
    rts

/*
 * No identified root: restore cached VDP registers 1 and 7 on negative request.
 * @preserve D0-D7 A0-A6
 * @effect Conditional R1/R7 writes; no cache/request updates.
 * @note Upper SR/X retained; NZVC from request test or final R7 command.
 */
HInt_RestoreCachedRegisters_Unreferenced:
    tst.b  HIntBackdropSweepEnabled.w
    bpl.w  HInt_RestoreCachedReturn
    move.w  VdpRegisterCache_Mode2Command.w, VDP_Control.l
    move.w  VdpRegisterCache_BackdropCommand.w, VDP_Control.l
HInt_RestoreCachedReturn:
    rts

/*
 * VBlank-time mode setup and RAM level-4 handlers are separate lifecycles.
 * Modes run from ROM on EVERY VBlank entry, before the full-update gate. Their
 * command-0 descriptors install length-prefixed images at HIntRamEntry; only
 * the copied handler runs on scanlines. Selecting another mode requires the
 * producer to reset HIntSetupPhase to zero.
 */

/*
 * @input HIntModeTableOffset byte offset 0..$1C in steps of four
 * @trash D0-D7 A0-A6
 * @effect First phase installs/disables the RAM handler and updates the cache;
 *         later phases rewind streams/reset raster phase and apply registers.
 *         Mode 4 copies 112 work bytes. Mode 2 seeds eight stream bytes and
 *         writes H/V scroll ports. Mode 5 primes the lower-display split.
 * @note Native descriptors select command 0 ONLY (raw RAM copy), not the full
 *       interpreter domain. Upper SR retained; CCR/X unspecified; no masking
 *       here. Caller must exclude active level-4 access while copying. Mode 2
 *       has phases 0/4/8; others 0/4. Its first copy does not clear the old H-Int
 *       enable bit or seed A6: entry setup must supply disabled/valid raster
 *       state. No slot/phase validation or A6 restoration.
 * @note Native raw-copy paths preserve D3-D6/A3-A5 and can change only
 *       D0-D2/D7/A0-A2/A6. Tagged trash includes the generic interpreter's
 *       other opcodes because the static scanner does not constrain descriptors.
 */

HIntMode_UpdateForVBlank:
    move.w  HIntModeTableOffset.w, d0
    movea.l  HIntModeTable(pc, d0.w), a0
    jmp  (a0)

/*
 * HIntModeTableOffset is a byte offset, hence the public values 0,4,...,$1C.
 * Each selected routine runs once per VBlank entry: its first call installs or
 * disables the RAM level-4 entry and later calls publish counter/register state
 * plus the source cursor required by that entry.
 */

HIntModeTable:
    .4byte  HIntMode0_Disable
    .4byte  HIntMode1_VScrollPlaneA
    .4byte  HIntMode2_HVScrollSequence
    .4byte  HIntMode3_VScrollPlaneB
    .4byte  HIntMode4_VScrollPlaneBBuffered
    .4byte  HIntMode5_StoryDisplaySplit
    .4byte  HIntMode6_StreamCramColor
    .4byte  HIntMode7_VScrollPlaneAEvery8Lines

/*
 * Confirmed H-Int mode routines at ROM $001440-$00149B.
 */

HIntMode0_Disable:
    move.w  HIntSetupPhase.w, d0
    bne.w  HIntMode0_Return
    addq.w  #HIntInstall_PhaseStep, HIntSetupPhase.w
    andi.b  #VDP_Mode1_HIntDisabledMask, VdpRegisterCache_Mode1Value.w
    move.w  VdpRegisterCache_Mode1Command.w, VDP_Control.l
    move.w  #HIntInstall_RteInstruction, HIntRamEntry.w
HIntMode0_Return:
    rts

/*
 * Install the one-word Plane-A VSRAM streamer. Counter 0 requests an interrupt
 * every scanline; A6 is rewound to the producer-filled $FFFF9600 table each
 * VBlank.
 */
HIntMode1_VScrollPlaneA:
    move.w  HIntSetupPhase.w, d0
    bne.w  HIntMode1_ApplyRegisters
    addq.w  #HIntInstall_PhaseStep, HIntSetupPhase.w
    move.b  #0x0, VdpRegisterCache_HIntCounterValue.w
    lea  HIntInstall_VScrollPlaneA(pc), a0
    nop
    jsr  ImmediateCommandInterpreter_Run.l
    ori.b  #VDP_Mode1_HIntEnabled, VdpRegisterCache_Mode1Value.w
HIntMode1_ApplyRegisters:
    move.w  VdpRegisterCache_HIntCounterCommand.w, VDP_Control.l
    move.w  VdpRegisterCache_Mode1Command.w, VDP_Control.l
    lea  HIntVScrollStream.w, a6
    rts

/*
 * Command 0: copy the length-prefixed ROM block to sign-extended RAM $EE00.
 */

HIntInstall_VScrollPlaneA:
    .2byte  HIntInstall_CopyCommand
    .4byte  HIntRamImage_VScrollPlaneA_Source
    .2byte  HIntRamEntry & 0xFFFF
    .2byte  HIntInstall_End

/*
 * Confirmed H-Int mode routine at ROM $0014A6-$0014DF.
 */

/*
 * Plane-B counterpart of mode 1. The copied handler targets VSRAM word 1
 * (VDP byte address 2) and consumes one word from $FFFF9600 per scanline.
 */
HIntMode3_VScrollPlaneB:
    move.w  HIntSetupPhase.w, d0
    bne.w  HIntMode3_Return
    addq.w  #HIntInstall_PhaseStep, HIntSetupPhase.w
    move.b  #0x0, VdpRegisterCache_HIntCounterValue.w
    move.w  VdpRegisterCache_HIntCounterCommand.w, VDP_Control.l
    lea  HIntInstall_VScrollPlaneB(pc), a0
    nop
    jsr  ImmediateCommandInterpreter_Run.l
    ori.b  #VDP_Mode1_HIntEnabled, VdpRegisterCache_Mode1Value.w
    move.w  VdpRegisterCache_Mode1Command.w, VDP_Control.l
HIntMode3_Return:
    lea  HIntVScrollStream.w, a6
    rts

/*
 * Command 0: copy the length-prefixed ROM block to sign-extended RAM $EE00.
 */

HIntInstall_VScrollPlaneB:
    .2byte  HIntInstall_CopyCommand
    .4byte  HIntRamImage_VScrollPlaneB_Source
    .2byte  HIntRamEntry & 0xFFFF
    .2byte  HIntInstall_End

/*
 * Confirmed H-Int mode routines at ROM $0014EA-$0015BD.
 */

/*
 * Buffered Plane-B VScroll. Each VBlank copies 112 bytes from
 * $FFFF9400 to the active $FFFF9600 stream; counter 3 consumes one word every
 * four scanlines.
 */
HIntMode4_VScrollPlaneBBuffered:
    move.w  HIntSetupPhase.w, d0
    bne.w  HIntMode4_CopyWorkTable
    addq.w  #HIntInstall_PhaseStep, HIntSetupPhase.w
    move.b  #0x3, VdpRegisterCache_HIntCounterValue.w
    move.w  VdpRegisterCache_HIntCounterCommand.w, VDP_Control.l
    lea  HIntInstall_VScrollPlaneB(pc), a0
    jsr  ImmediateCommandInterpreter_Run.l
    ori.b  #VDP_Mode1_HIntEnabled, VdpRegisterCache_Mode1Value.w
    move.w  VdpRegisterCache_Mode1Command.w, VDP_Control.l
HIntMode4_CopyWorkTable:
    movea.w  #HIntBufferedVScrollSource, a0
    movea.w  #HIntVScrollStream, a1
    move.w  #(HIntBufferedVScroll_CopyLongwords-1), d7
HIntMode4_CopyWorkTableLoop:
    move.l  (a0)+, (a1)+
    dbra  d7, HIntMode4_CopyWorkTableLoop
    lea  HIntVScrollStream.w, a6
    rts

/*
 * Two-stage installation for the combined H/V scroll sequence. The first
 * VBlank copies the $001704 payload, the second enables level 4, and later
 * VBlanks reset its phase and seed the paired stream at $FFFF984E.
 */
HIntMode2_HVScrollSequence:
    move.w  HIntSetupPhase.w, d0
    subq.w  #HIntInstall_PhaseStep, d0
    beq.w  HIntMode2_EnableInterrupt
    bpl.w  HIntMode2_ConfigureRuntime
    addq.w  #HIntInstall_PhaseStep, HIntSetupPhase.w
    move.b  #0x2, VdpRegisterCache_HIntCounterValue.w
    move.w  VdpRegisterCache_HIntCounterCommand.w, VDP_Control.l
    lea  HIntInstall_HVScrollSequence(pc), a0
    nop
    jmp  ImmediateCommandInterpreter_Run.l
HIntMode2_EnableInterrupt:
    addq.w  #HIntInstall_PhaseStep, HIntSetupPhase.w
    ori.b  #VDP_Mode1_HIntEnabled, VdpRegisterCache_Mode1Value.w
    move.w  VdpRegisterCache_Mode1Command.w, VDP_Control.l
HIntMode2_ConfigureRuntime:
    move.b  #0x2, VdpRegisterCache_HIntCounterValue.w
    move.w  #VDP_RegisterValue(VDP_Reg_HIntCounter,0x02), VDP_Control.l
    lea  HIntHVStream.w, a6
    move.w  #HIntHV_Phase_Reset, HIntRuntimePhase.w
    move.w  #HIntHVStream, d0
    bsr.w  HInt_CopyWorkRangeToRuntimeTable
    move.l  #VDP_Command_DmaWriteVRAM(GameVram_HScrollTable), VDP_Control.l
    move.w  HScrollDefaultBuffer.w, VDP_Data.l
    move.l  #VDP_Command_WriteVSRAM_0000, VDP_Control.l
    move.w  HIntHVVScrollSeed.w, VScrollDefaultBuffer.w
    move.w  VScrollDefaultBuffer.w, VDP_Data.l
    rts

/*
 * Command 0: copy the length-prefixed ROM block to sign-extended RAM $EE00.
 */

HIntInstall_HVScrollSequence:
    .2byte  HIntInstall_CopyCommand
    .4byte  HIntRamImage_HVScrollSequence_Source
    .2byte  HIntRamEntry & 0xFFFF
    .2byte  HIntInstall_End

/*
 * Confirmed H-Int mode routine at ROM $0015C8-$00160F.
 */

/*
 * Four-phase story/text raster split. The RAM handler changes the next
 * H-Interrupt distance, blanks/reconfigures the lower display region, writes a
 * text-relative VScroll pair, and restores the display unless suppression is
 * requested by the active story phase.
 */
HIntMode5_StoryDisplaySplit:
    move.w  HIntSetupPhase.w, d0
    bne.w  HIntMode5_ApplyRegisters
    addq.w  #HIntInstall_PhaseStep, HIntSetupPhase.w
    lea  HIntInstall_StoryDisplaySplit(pc), a0
    nop
    jsr  ImmediateCommandInterpreter_Run.l
    move.b  #0x0, VdpRegisterCache_HIntCounterValue.w
    bset  #VDP_Mode1_HIntEnabledBit, VdpRegisterCache_Mode1Value.w
    clr.w  TextLineVerticalOffset.w
HIntMode5_ApplyRegisters:
    move.w  VdpRegisterCache_Mode1Command.w, VDP_Control.l
    move.w  VdpRegisterCache_HIntCounterCommand.w, VDP_Control.l
    bclr  #VDP_Mode2_DisplayEnabledBit, VdpRegisterCache_Mode2Value.w
    clr.b  VdpRegisterCache_BackdropValue.w
    clr.w  HIntRuntimePhase.w
    rts

/*
 * Command 0: copy the length-prefixed ROM block to sign-extended RAM $EE00.
 */

HIntInstall_StoryDisplaySplit:
    .2byte  HIntInstall_CopyCommand
    .4byte  HIntRamImage_StoryDisplaySplit_Source
    .2byte  HIntRamEntry & 0xFFFF
    .2byte  HIntInstall_End

/*
 * Confirmed H-Int mode routine at ROM $00161A-$001653.
 */

/*
 * Stream one CRAM word to color index 5 every four scanlines. Ending credits
 * are the confirmed owner; A6 restarts at $FFFF9800 each VBlank.
 */
HIntMode6_StreamCramColor:
    move.w  HIntSetupPhase.w, d0
    bne.w  HIntMode6_ApplyRegisters
    addq.w  #HIntInstall_PhaseStep, HIntSetupPhase.w
    move.b  #0x3, VdpRegisterCache_HIntCounterValue.w
    lea  HIntInstall_StreamCramColor(pc), a0
    nop
    jsr  ImmediateCommandInterpreter_Run.l
    ori.b  #VDP_Mode1_HIntEnabled, VdpRegisterCache_Mode1Value.w
HIntMode6_ApplyRegisters:
    move.w  VdpRegisterCache_HIntCounterCommand.w, VDP_Control.l
    move.w  VdpRegisterCache_Mode1Command.w, VDP_Control.l
    lea  HIntCramColorStream.w, a6
    rts

/*
 * Command 0: copy the length-prefixed ROM block to sign-extended RAM $EE00.
 */

HIntInstall_StreamCramColor:
    .2byte  HIntInstall_CopyCommand
    .4byte  HIntRamImage_StreamCramColor_Source
    .2byte  HIntRamEntry & 0xFFFF
    .2byte  HIntInstall_End

/*
 * Confirmed H-Int mode routine at ROM $00165E-$001695.
 */

/*
 * Reuse the Plane-A VScroll payload with counter 7, consuming one
 * $FFFF9600 word every eight scanlines.
 */
HIntMode7_VScrollPlaneAEvery8Lines:
    move.w  HIntSetupPhase.w, d0
    bne.w  HIntMode7_ApplyRegisters
    addq.w  #HIntInstall_PhaseStep, HIntSetupPhase.w
    move.b  #0x7, VdpRegisterCache_HIntCounterValue.w
    lea  HIntInstall_VScrollPlaneA(pc), a0
    jsr  ImmediateCommandInterpreter_Run.l
    ori.b  #VDP_Mode1_HIntEnabled, VdpRegisterCache_Mode1Value.w
HIntMode7_ApplyRegisters:
    move.w  VdpRegisterCache_HIntCounterCommand.w, VDP_Control.l
    move.w  VdpRegisterCache_Mode1Command.w, VDP_Control.l
    lea  HIntVScrollStream.w, a6
    rts

/* @gnu_section .rom.interrupt_system.hint0 VMA=0xFFFFEDFE LMA=0x001696 SIZE=0x18 OVERLAY */
    .section .rom.interrupt_system.hint0,"ax",@progbits
/*
 * Copy 32 bytes from ROM, including ten bytes after the reachable handler.
 */

    .2byte  HIntCopy_SinglePlaneBytes

/*
 * @input A6 even word stream cursor; CPU level-4 exception frame
 * @trash A6
 * @preserve D0-D7 A0-A5
 * @effect Write one word to Plane-A VSRAM and advance A6 by two.
 * @note Masks at $2700, RTE restores entering SR/PC. Auto-increment inherited.
 */

HIntRam_VScrollPlaneA:
    move.w  #0x2700, sr
    move.l  #VDP_Command_WriteVSRAM_0000, VDP_Control.l
    move.w  (a6)+, VDP_Data.l
    rte

/* @gnu_section .rom.interrupt_system.hint1 VMA=0xFFFFEDFE LMA=0x0016AE SIZE=0x18 OVERLAY */
    .section .rom.interrupt_system.hint1,"ax",@progbits
/*
 * Copy 32 bytes; ten bytes beyond the reachable handler are retained too.
 */

    .2byte  HIntCopy_SinglePlaneBytes

/*
 * @input A6 even word stream cursor; CPU level-4 exception frame
 * @trash A6
 * @preserve D0-D7 A0-A5
 * @effect Write one word to Plane-B VSRAM and advance A6 by two.
 * @note Masks at $2700, RTE restores entering SR/PC. Auto-increment inherited.
 */

HIntRam_VScrollPlaneB:
    move.w  #0x2700, sr
    move.l  #VDP_Command_WriteVSRAM_0002, VDP_Control.l
    move.w  (a6)+, VDP_Data.l
    rte

/* @gnu_section .rom.interrupt_system.hint2 VMA=0xFFFFEDFE LMA=0x0016C6 SIZE=0x14 OVERLAY */
    .section .rom.interrupt_system.hint2,"ax",@progbits
/*
 * Copy 32 bytes; fourteen bytes beyond the reachable handler are included.
 */

    .2byte  HIntCopy_CramBytes

/*
 * @input A6 even color stream cursor; CPU level-4 exception frame
 * @trash A6
 * @preserve D0-D7 A0-A5
 * @effect Write one word to CRAM color five, advance A6 by two.
 * @note No SR mask instruction; level 6 may preempt. RTE restores SR/PC.
 */

HIntRam_StreamCramColor:
    move.l  #VDP_Command_WriteCRAM_000A, VDP_Control.l
    move.w  (a6)+, VDP_Data.l
    rte

/* @gnu_section .rom.interrupt_system.hint3 VMA=0xFFFFEDFE LMA=0x0016DA SIZE=0x28 OVERLAY */
    .section .rom.interrupt_system.hint3,"ax",@progbits
/*
 * Big-endian $0040 byte count of an unreferenced overlapping RAM payload.
 */

    .2byte  HIntCopy_UnrootedHVBytes

/* No identified installer. Two-word paired streamer with a 64-byte copy tag;
 * reachable body is 38 bytes. It masks SR and advances A6 by four before RTE.
 */
HIntRam_UnrootedHVScroll:
    move.w  #0x2700, sr
    move.l  #VDP_Command_DmaWriteVRAM(GameVram_HScrollTable), VDP_Control.l
    move.w  (a6)+, VDP_Data.l
    move.l  #VDP_Command_WriteVSRAM_0000, VDP_Control.l
    move.w  (a6)+, VDP_Data.l
    rte

/* @gnu_section .rom.interrupt_system.hint4 VMA=0xFFFFEDFE LMA=0x001702 SIZE=0x6C OVERLAY */
    .section .rom.interrupt_system.hint4,"ax",@progbits
/*
 * Copy 256 bytes, including 150 after the 106-byte reachable handler.
 */

    .2byte  HIntCopy_HVSequenceBytes

/*
 * @input A6 even pair cursor; CPU level-4 exception frame, runtime phase word
 * @trash A6
 * @preserve D0-D7 A0-A5
 * @effect Increment phase. At 1/2 write the selected control word; at 3 set
 *         counter $80 then stream a pair; all later phases stream pairs.
 * @note Saves A0/A1, masks SR at $2700, RTE restores SR/PC. A6 advances four
 *       only on pair paths. No stream bound or phase validation.
 */

HIntRam_HVScrollSequence:
    move.w  #0x2700, sr
    movem.l  a0-a1, -(a7)
    lea  VDP_Control.l, a0
    addq.w  #0x1, HIntRuntimePhase.w
    cmpi.w  #HIntHV_Phase_FirstControlCommand, HIntRuntimePhase.w
    bne.w  HIntHV_CheckSecondPhase
    move.w  HIntHVControlCommand0.w, (a0)
    bra.w  HIntHV_Return
HIntHV_CheckSecondPhase:
    cmpi.w  #HIntHV_Phase_SecondControlCommand, HIntRuntimePhase.w
    bne.w  HIntHV_CheckStreamPhase
    move.w  HIntHVControlCommand1.w, (a0)
    bra.w  HIntHV_Return
HIntHV_CheckStreamPhase:
    cmpi.w  #HIntHV_Phase_ArmStreamCounter, HIntRuntimePhase.w
    bne.w  HIntHV_StreamPair
    move.w  #VDP_RegisterValue(VDP_Reg_HIntCounter,0x80), (a0)
HIntHV_StreamPair:
    move.l  #VDP_Command_DmaWriteVRAM(GameVram_HScrollTable), VDP_Control.l
    move.w  (a6)+, VDP_Data.l
    move.l  #VDP_Command_WriteVSRAM_0000, VDP_Control.l
    move.w  (a6)+, VDP_Data.l
HIntHV_Return:
    movem.l  (a7)+, a0-a1
    rte

/* @gnu_section .rom.interrupt_system.helper VMA=0x0000176E LMA=0x00176E SIZE=0x12 */
    .section .rom.interrupt_system.helper,"ax",@progbits
/*
 * Copy longwords from $FFFF9846 up to caller-supplied end D0 into the runtime
 * table beginning at $FFFF984E. Native mode 2 supplies end=$984E, hence eight
 * seed bytes. The loop executes at least once and compares signed words.
 * @input D0.w exclusive source end, caller owns valid source/destination span
 * @trash A0-A1
 * @preserve D0-D7 A2-A6
 * @effect Forward longword copy; no VDP/queue write.
 * @note Upper SR/X retained; NZVC from final CMPA.W; no size/alignment guard.
 */

HInt_CopyWorkRangeToRuntimeTable:
    movea.w  #HIntHVSeedStart, a0
    movea.w  #HIntHVStream, a1
HInt_CopyWorkRangeLoop:
    move.l  (a0)+, (a1)+
    cmpa.w  d0, a0
    bmi.w  HInt_CopyWorkRangeLoop
    rts

/* @gnu_section .rom.interrupt_system.hint5 VMA=0xFFFFEDFE LMA=0x001780 SIZE=0xF8 OVERLAY */
    .section .rom.interrupt_system.hint5,"ax",@progbits
/*
 * Copy 384 bytes: 246 handler bytes plus 138 bytes from the next queue owner.
 */

    .2byte  HIntCopy_StorySplitBytes

/*
 * @input CPU level-4 exception frame, runtime phase/suppression/text offset
 * @trash D0
 * @preserve D1-D7 A0-A6
 * @effect Phases 0/4 set counters $1F/$8F and advance to 4/8. Phase 8 delays,
 *         advances to $C and enables display/backdrop $10 regardless of the
 *         suppression byte. Other phases blank/reconfigure the lower region,
 *         write H/V scroll and optionally restore display if suppression=0.
 * @note Saves D0.w only (high word never touched), masks at $2700, RTE restores
 *       SR/PC. No A6 use or queue/cache publication; timing is instruction-bound.
 *       Thus all GP are retained on native returns; the tagged D0 envelope
 *       accounts for the scanner's whole-register treatment of BSET #6.
 */

HIntRam_StoryDisplaySplit:
    move.w  #0x2700, sr
    move.w  d0, -(a7)
    move.w  HIntRuntimePhase.w, d0
    beq.w  HIntStory_SetFirstInterval
    cmpi.w  #HIntStory_Phase_SetSecondInterval, d0
    beq.w  HIntStory_SetSecondInterval
    cmpi.w  #HIntStory_Phase_EnableDisplayBand, d0
    beq.w  HIntStory_EnableDisplayBand
    move.w  #0x0020, d0
HIntStory_WaitBeforeBlank:
    dbra  d0, HIntStory_WaitBeforeBlank
    move.w  VdpRegisterCache_Mode2Command.w, d0
    bclr  #VDP_Mode2_DisplayEnabledBit, d0
    move.w  d0, VDP_Control.l
    move.w  #VDP_RegisterValue(VDP_Reg_Backdrop,0x00), VDP_Control.l
    move.l  #VDP_RegisterPair(VDP_Reg_PlaneA,0x00,VDP_Reg_PlaneB,0x00), VDP_Control.l
    move.w  #VDP_RegisterValue(VDP_Reg_ScrollMode,0x00), VDP_Control.l
    move.w  #VDP_AutoIncrement_2, VDP_Control.l
    move.l  #VDP_Command_WriteVRAM(GameVram_HScrollTable), VDP_Control.l
    move.l  #0x0, VDP_Data.l
    move.l  #VDP_Command_WriteVSRAM_0000, VDP_Control.l
    move.w  TextLineVerticalOffset.w, d0
    subi.w  #HIntStory_LowerRegionVScrollBias, d0
    move.w  d0, VDP_Data.l
    move.w  d0, VDP_Data.l
/*
 * Some story phases intentionally leave display disabled below the split.
 */
    tst.b  HIntMode5_SuppressDisplayRestore.w
    bne.w  HIntStory_Return
    move.w  #0x0010, d0
HIntStory_WaitBeforeRestore:
    dbra  d0, HIntStory_WaitBeforeRestore
    move.w  VdpRegisterCache_Mode2Command.w, d0
    bset  #VDP_Mode2_DisplayEnabledBit, d0
    move.w  d0, VDP_Control.l
HIntStory_Return:
    move.w  (a7)+, d0
    rte

HIntStory_SetFirstInterval:
    move.w  #VDP_RegisterValue(VDP_Reg_HIntCounter,0x1F), VDP_Control.l
    move.w  #HIntStory_Phase_SetSecondInterval, HIntRuntimePhase.w
    move.w  (a7)+, d0
    rte

HIntStory_SetSecondInterval:
    move.w  #VDP_RegisterValue(VDP_Reg_HIntCounter,0x8F), VDP_Control.l
    move.w  #HIntStory_Phase_EnableDisplayBand, HIntRuntimePhase.w
    move.w  (a7)+, d0
    rte

HIntStory_EnableDisplayBand:
    move.w  #HIntStory_Phase_BlankLowerRegion, HIntRuntimePhase.w
    move.w  #0x001E, d0
HIntStory_WaitAfterInterval:
    dbra  d0, HIntStory_WaitAfterInterval
    move.w  VdpRegisterCache_Mode2Command.w, d0
    bset  #VDP_Mode2_DisplayEnabledBit, d0
    move.w  d0, VDP_Control.l
    move.w  #VDP_RegisterValue(VDP_Reg_Backdrop,0x10), VDP_Control.l
    move.w  (a7)+, d0
    rte
