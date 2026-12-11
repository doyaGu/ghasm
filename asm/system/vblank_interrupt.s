/* MODULE OWNERSHIP */
/* @module vblank_interrupt $000BB2 $000C36 */
/* @region m68k_code vblank_interrupt $000BB2 $000C36 */
/* @external ControllerInput_PollBoth $003066 */
/* @external GameState_RunVBlankHandler $000CCA */
/* @external HIntMode_UpdateForVBlank $001416 */
/* @external PaletteTransition_Update $000FB4 */
/* @external Random_Next $003630 */
/* @external VBlank_FlushDmaQueue $000D36 */
/* @external VBlank_RunDeferredAndSoundTasks $000C88 */
/* @external VBlank_UpdateControlLatch $000C36 */
/* @external VdpDmaQueue_EnqueueHScrollTable $0012F4 */
/* @external VdpDmaQueue_EnqueueVScrollTable $00134A */
/* @external VdpRegister0_ApplyCached $000F9C */
/* @external VdpRegisters_FlushCached $000F4C */
/* END MODULE OWNERSHIP */
/*
 * Level-6 frame scheduler. Raster installation and cached register 0 run on
 * every entry; VBlankFullUpdateReady gates DMA/input/game/palette/scroll work.
 * A6 is deliberately outside the saved frame: it is the scanline stream cursor,
 * not a general main-thread register. Sound/game contracts remain delegated.
 */

    .section .rom.vblank_interrupt,"ax",@progbits
    .global VBlankInterrupt
    .extern Random_Next
    .extern VdpRegister0_ApplyCached
    .extern VdpRegisters_FlushCached
    .extern PaletteTransition_Update
    .extern VdpDmaQueue_EnqueueHScrollTable
    .extern VdpDmaQueue_EnqueueVScrollTable
    .extern HIntMode_UpdateForVBlank
    .extern ControllerInput_PollBoth
    .if GH_OPTIMIZE
    .extern ControllerInput_PollBoth_BusHeld
    .endif
    .extern VBlank_RunDeferredAndSoundTasks
    .extern VBlank_FlushDmaQueue
    .if GH_OPTIMIZE
    .extern VBlank_FlushDmaQueue_KeepBus
    .endif
    .extern VBlank_UpdateControlLatch
    .extern GameState_RunVBlankHandler

    .include "../gnu/hardware/vdp.inc"
    .include "../gnu/game_ram.inc"
    .include "../gnu/hardware/io.inc"

    .equ VBlank_PalDelayDbraSeed, 0x0300
    .equ InterruptMask_All, 0x2700
    .equ InterruptMask_FrameServices, 0x2300

/* @input CPU level-6 exception frame on supervisor stack; valid H-Int/game slots
 * @trash D0-D7 A0-A6
 * @effect Always updates raster setup/R0; on ready != 0, consumes the current
 *         queue/shadows/input, runs control/sound/game/palette services, then
 *         publishes next-frame scroll records and re-arms ready. Otherwise
 *         runs deferred/sound only after the common raster/R0 prefix.
 * @note 56 saved bytes plus the hardware six-byte exception frame. RTE restores
 *       entering PC/SR and D0-D7/A0-A5 on returning paths; a terminal game state
 *       may never return. SR=$2700 through DMA/input, then $2300 admits levels
 *       4..7. Ready=0 prevents another full update, not all nested VBlank work:
 *       nested entries still reinitialize raster phase/cursor before the test.
 *       A6's result belongs to raster/selected game state, not saved-stack data.
 *       PAL adds 769 DBRA iterations; status/bus waits have no timeout.
 * @note Tagged trash uses the conservative whole-game/unknown-stack envelope.
 *       The native return contract above is narrower; unresolved downstream
 *       paths are not a universal interrupt-frame/stack preservation proof.
 */
VBlankInterrupt:
    move.w  #InterruptMask_All,sr
    movem.l d0-d7/a0-a5,-(a7)
VBlankInterrupt_WaitForVBlank:
    move.w  VDP_Control.l,d0
    andi.w  #VDP_StatusVBlank,d0
    beq.s   VBlankInterrupt_WaitForVBlank
    .if GH_OPTIMIZE == 0
    btst    #IO_Version_PalBit,ConsoleVersion.w
    beq.w   VBlankInterrupt_BeginFrameServices
    move.w  #VBlank_PalDelayDbraSeed,d0
VBlankInterrupt_PalDelayLoop:
    dbra    d0,VBlankInterrupt_PalDelayLoop
    .endif
VBlankInterrupt_BeginFrameServices:
    jsr     HIntMode_UpdateForVBlank.l
    bsr.w   VdpRegister0_ApplyCached
    tst.b   VBlankFullUpdateReady.w
    bne.opt   VBlankInterrupt_RunFullUpdate
    .if GH_PRACTICE
    addq.w  #1,Practice_LagFrames.w   /* game logic overran: a lag frame */
    .endif
    move.w  #InterruptMask_FrameServices,sr
    bsr.w   VBlank_RunDeferredAndSoundTasks
    movem.l (a7)+,d0-d7/a0-a5
    rte
VBlankInterrupt_RunFullUpdate:
    clr.b   VBlankFullUpdateReady.w
    .if GH_OPTIMIZE
    /* Delay PAL full-update VDP/CRAM DMA past visible bottom border
     * (avoiding CRAM dots) while skipping the 7,702-cycle wait on lag VBlanks. */
    btst    #IO_Version_PalBit,ConsoleVersion.w
    beq.s   VBlankInterrupt_FlushVdp
    move.w  #VBlank_PalDelayDbraSeed,d0
VBlankInterrupt_PalDelayLoop:
    dbra    d0,VBlankInterrupt_PalDelayLoop
VBlankInterrupt_FlushVdp:
    .endif
    bsr.w   VdpRegisters_FlushCached
    .if GH_OPTIMIZE
    /* Hold the Z80 bus once across both VDP DMA flush and controller polling. */
    bsr.w   VBlank_FlushDmaQueue_KeepBus
    bsr.w   ControllerInput_PollBoth_BusHeld
    .else
    bsr.w   VBlank_FlushDmaQueue
    bsr.w   ControllerInput_PollBoth
    .endif
    .if GH_PRACTICE
    jsr     Practice_MoviePoll.l       /* record or replay this sample */
    .endif
    move.w  #InterruptMask_FrameServices,sr
    bsr.w   VBlank_UpdateControlLatch
    bsr.w   VBlank_RunDeferredAndSoundTasks
    jsr     Random_Next.l
    .if GH_PRACTICE
    jsr     Practice_RunGameState.l   /* slow motion and CPU meter around it */
    .else
    bsr.w   GameState_RunVBlankHandler
    .endif
    bsr.w   PaletteTransition_Update
    bsr.w   VdpDmaQueue_EnqueueHScrollTable
    bsr.w   VdpDmaQueue_EnqueueVScrollTable
    move.b  #1,VBlankFullUpdateReady.w
    movem.l (a7)+,d0-d7/a0-a5
    rte
