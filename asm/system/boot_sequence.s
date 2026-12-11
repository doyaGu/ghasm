/* Authoritative GNU M68000 source. */
/* MODULE OWNERSHIP */
/* @module boot_sequence $000200 $00048C */
/* @region m68k_code reset_entry_000200 $000200 $00028E */
/* @region structured_data boot_hardware_setup $00028E $000294 */
/* @region pointer_table boot_hardware_pointers $000294 $0002A8 */
/* @region structured_data boot_vdp_register_values $0002A8 $0002C0 */
/* @region structured_data boot_vram_fill_command $0002C0 $0002C4 */
/* @region z80_code boot_z80_program $0002C4 $0002EA */
/* @region structured_data boot_post_fill_commands $0002EA $0002F6 */
/* @region structured_data boot_psg_mute_values $0002F6 $0002FA */
/* @region m68k_code boot_game_bootstrap $0002FA $000440 */
/* @region m68k_code boot_exception_stubs $000440 $00046C */
/* @region m68k_code boot_checksum_failure $00046C $00048C */
/* @external CommandInterpreter_Run $002506 */
/* @external FrameAndInputBuffers_Initialize $002A7C */
/* @external IoPorts_Initialize $002B2A */
/* @external SoundDriver_Reload $065604 */
/* @external RomHeader_Checksum $00018E */
/* @external RomHeader_RomEnd $0001A4 */
/* @external SoundDriver_Update $065600 */
/* @external VdpRegisters_ApplyDefault $002AB4 */
/* END MODULE OWNERSHIP */
/*
 * Reset owns hardware bring-up, the independent persistent-work-area gate,
 * runtime initialization and the permanent command-service main thread.
 * I/O control state can bypass the generic bootstrap; extension-port bit 6
 * plus both TREASURE marker words can bypass checksum/default installation.
 * Neither gate proves the other. Bus/DMA waits have no timeout.
 * Native VDP/PSG payloads and the editable Z80 bootstrap belong to this sequence.
 */

    .section .rom.boot_sequence,"ax",@progbits

    .global ResetEntry
    .global DefaultException_Stop
    .global UnhandledInterrupt_Stop
    .global SoftwareTrap_Stop
    .global BusError_Stop
    .global AddressError_Stop
    .global IllegalInstruction_Stop
    .global DivideByZero_Stop
    .global BoundsCheck_Stop
    .global OverflowTrap_Stop
    .global PrivilegeViolation_Stop
    .global TraceException_Stop

    .extern CommandInterpreter_Run
    .extern FrameAndInputBuffers_Initialize
    .extern IoPorts_Initialize
    .extern SoundDriver_Reload
    .extern RomHeader_Checksum
    .extern RomHeader_RomEnd
    .extern SoundDriver_Update
    .extern VdpRegisters_ApplyDefault
    .if GH_SAVE_SETTINGS
    .extern SaveSettings_Load
    .endif

#include "../gnu/hardware.inc"

    .include "../gnu/game_ram.inc"
    .include "../gnu/game_vdp.inc"

    /* Reset-local view: the top $100 bytes sit above the normal SSP.
     * The marker has one writer and one reader here; it is not shared game RAM.
     */
    .equ BootPersistentWorkArea, -0x100
    .equ BootPersistentWorkBytes, 0x100
    .equ BootWarmMarkerFirst, -0xF0
    .equ BootWarmMarkerSecond, -0xEC
    .equ BootWarmMarkerFirstValue, 0x54524541 /* TREA */
    .equ BootWarmMarkerSecondValue, 0x53555245 /* SURE */
    .equ BootWarmBootPortBit, 6
    .equ BootWorkRamBytes, 0x10000
    .equ BootRuntimeWorkRamStart, SceneMap_ForegroundExpandedTileMap
    .equ BootRuntimeWorkBytes, BootWorkRamBytes-BootPersistentWorkBytes
    .equ BootVdpRegisterCount, 24
    .equ BootZ80BootstrapBytes, 38
    .equ BootCramBytes, 0x80
    .equ BootVsramBytes, 0x50
    .equ BootPsgChannelCount, 4
    .equ BootInterruptsDisabled, 0x2700
    .equ BootMainThreadStatus, 0x2300
    .equ BootSoundResetRequest, 0xF9 /* SoundControlCommandTable -> ResetAll */

/*
 * Hardware reset entry, not a callable routine. SSP comes from the vector;
 * no return frame is consumed. The generic path clears all 64 KiB work RAM,
 * sets USP=0 and restores zero GP registers from that RAM before continuation.
 * The I/O bypass skips those effects and retains entering USP/GP state until
 * the game-specific path overwrites it. Successful startup enters MainLoop;
 * checksum mismatch enters the red-screen loop. There is no CCR return value.
 * @trash D0-D7 A0-A6
 * @effect Initialize VDP/VRAM/CRAM/VSRAM, PSG, I/O and Z80; clear runtime RAM,
 *         install cold defaults or retain the persistent block; start sound
 *         and enable full VBlank updates before command service at SR=$2300.
 * @note Requires supervisor reset state and SSP from SystemStackTop. Startup
 *       waits indefinitely for bus grant/DMA completion; gameplay and interrupt
 *       handlers own work after the command-service handoff.
 */

ResetEntry:
    tst.l  IO_Pad1ControlEven.l
    bne.s  Reset_CheckHardwareInitialized
    tst.w  IO_ExtControlEven.l
Reset_CheckHardwareInitialized:
    bne.s  Reset_EnterGameBootstrap
    lea  BootstrapHardwareSetup(pc), a5
    movem.w  (a5)+, d5-d7
    movem.l  (a5)+, a0-a4
    move.b  IO_VersionPort-Z80_BusRequest(a1), d0
    andi.b  #0x0F, d0
    beq.s  Reset_InitializeVdp
    move.l  #TMSS_UnlockWord, TMSS_Register-Z80_BusRequest(a1)
Reset_InitializeVdp:
    move.w  (a4), d0
    moveq  #0, d0
    movea.l  d0, a6
    move.l  a6, usp
    moveq  #BootVdpRegisterCount-1, d1
Reset_WriteBootstrapVdpRegisters:
    move.b  (a5)+, d5
    move.w  d5, (a4)
    add.w  d7, d5
    dbra  d1, Reset_WriteBootstrapVdpRegisters
    move.l  (a5)+, (a4)
    move.w  d0, (a3)
    move.w  d7, (a1)
    move.w  d7, (a2)
Reset_WaitForZ80Bus:
    btst  d0, (a1)
    bne.s  Reset_WaitForZ80Bus
    moveq  #BootZ80BootstrapBytes-1, d2
Reset_CopyZ80Bootstrap:
    move.b  (a5)+, (a0)+
    dbra  d2, Reset_CopyZ80Bootstrap
    move.w  d0, (a2)
    move.w  d0, (a1)
    move.w  d7, (a2)
Reset_ClearWorkRam:
    move.l  d0, -(a6)
    dbra  d6, Reset_ClearWorkRam
    move.l  (a5)+, (a4)
    move.l  (a5)+, (a4)
    moveq  #BootCramBytes/4-1, d3
Reset_ClearCram:
    move.l  d0, (a3)
    dbra  d3, Reset_ClearCram
    move.l  (a5)+, (a4)
    moveq  #BootVsramBytes/4-1, d4
Reset_ClearVsram:
    move.l  d0, (a3)
    dbra  d4, Reset_ClearVsram
    moveq  #BootPsgChannelCount-1, d5
Reset_MutePsg:
    move.b  (a5)+, VDP_PSG-VDP_Data(a3)
    dbra  d5, Reset_MutePsg
    move.w  d0, (a2)
    movem.l  (a6), d0-d7/a0-a6
    move.w  #BootInterruptsDisabled, sr
Reset_EnterGameBootstrap:
    bra.s  Reset_GameBootstrap

/*
 * MOVEM.W sign-extends the setup words. A5 then walks the adjacent pointer,
 * VDP, Z80 and PSG payloads in their authored order; no independent selectors.
 */

BootstrapHardwareSetup:
    .2byte  VDP_RegCommand_Mode1 /* D5: first VDP register command */
    .2byte  BootWorkRamBytes/4-1 /* D6: 64 KiB descending clear */
    .2byte  VDP_RegCommandStride /* D7: also Z80 take/release value $0100 */

/*
 * Loaded into A0-A4 by movem.l at ROM 0x000218.
 */

BootstrapHardwarePointers:
    .4byte  Z80_RAM /* A0: Z80 RAM window */
    .4byte  Z80_BusRequest /* A1: Z80 bus request */
    .4byte  Z80_Reset /* A2: Z80 reset */
    .4byte  VDP_Data /* A3: VDP data port */
    .4byte  VDP_Control /* A4: VDP control port */

/*
 * Bootstrap-only VDP payload. It enables DMA but leaves display and interrupts
 * disabled, selects a temporary table layout, and primes a maximum-length VRAM
 * fill. The normal game payload at $002AFA replaces these values later.
 */

BootstrapVdpRegisterValues:
    .byte  VDP_Mode1_MegaDriveMode
    .byte  VDP_Mode2_MegaDriveMode+VDP_Mode2_DmaEnabled
    .byte  VDP_PlaneARegisterValue(BootstrapVram_PlaneA)
    .byte  VDP_WindowRegisterValue_H40(BootstrapVram_Window)
    .byte  VDP_PlaneBRegisterValue(BootstrapVram_PlaneB)
    .byte  VDP_SpriteTableRegisterValue_H40(BootstrapVram_SpriteTable)
    .byte  0x00 /* R6: unused */
    .byte  0x00 /* R7: backdrop palette entry 0 */
    .byte  0x00 /* R8: unused */
    .byte  0x00 /* R9: unused */
    .byte  0xFF /* R10: H-Int counter */
    .byte  VDP_HScroll_WholePlane+VDP_VScroll_WholePlane
    .byte  VDP_Mode4_H40
    .byte  VDP_HScrollTableRegisterValue(BootstrapVram_HScrollTable)
    .byte  0x00 /* R14: unused */
    .byte  0x01 /* R15: one-byte data-port autoincrement */
    .byte  VDP_PlaneSize_64x32
    .byte  0x00 /* R17: Window horizontal position */
    .byte  0x00 /* R18: Window vertical position */
    .byte  0xFF /* R19: DMA length low */
    .byte  0xFF /* R20: DMA length high */
    .byte  0x00 /* R21: DMA source low */
    .byte  0x00 /* R22: DMA source middle */
    .byte  VDP_DmaMode_VramFill /* R23: VRAM-fill mode */

/*
 * Written to the VDP control port at ROM 0x000242.
 */

BootstrapVramFillCommand:
    .4byte  VDP_Command_DmaWriteVRAM_0000

/*
 * Confirmed 38-byte Z80 bootstrap copied from ROM $0002C4 to Z80 RAM $0000.
 * It clears RAM $0026..$2000, initializes register banks, then writes JP (HL)
 * at $0000 and self-loops there with HL=SP=0, DI and IM 1. The first 38 bytes
 * are copied code, not part of that clear; R is written zero then increments.
 * The human-readable Z80 source is asm/system/z80_bootstrap.z80.
 */
BootstrapZ80Program:
    .incbin "../../build/gas/z80_bootstrap.bin"
BootstrapZ80Program_End:

/*
 * Three longwords written to the VDP control port during reset.
 */

BootstrapPostFillCommands:
    .4byte  VDP_RegisterPair(VDP_Reg_Mode2,VDP_Mode2_MegaDriveMode,VDP_Reg_AutoIncrement,2)
    .4byte  VDP_Command_WriteCRAM_0000
    .4byte  VDP_Command_WriteVSRAM_0000

/*
 * Four bytes written to the PSG port at VDP_PSG by ROM 0x000278..0x000280.
 */

BootstrapPsgMuteValues:
    .byte  0x9F,0xBF,0xDF,0xFF

/*
 * Both I/O startup paths meet here. Pulse Z80 reset and repeat TMSS before
 * testing persistent state. Only bit 6 high plus both marker words skips
 * checksum/default installation; the lower runtime clear is unconditional.
 */

Reset_GameBootstrap:
    tst.w  VDP_Control.l
    move.w  #BootInterruptsDisabled, sr
    move.w  #Z80_Reset_Assert, Z80_Reset.l
    move.w  #Z80_Reset_Release, Z80_Reset.l
    move.b  IO_VersionPort.l, d0
    move.b  d0, d7
    andi.b  #0x0F, d0
    beq.s  Reset_CheckWarmBootMarker
    move.l  #TMSS_UnlockWord, TMSS_Register.l
Reset_CheckWarmBootMarker:
    btst  #BootWarmBootPortBit, IO_ExtData.l
    beq.opt  Reset_VerifyChecksum
    cmpi.l  #BootWarmMarkerFirstValue, BootWarmMarkerFirst.w
    bne.opt  Reset_VerifyChecksum
    cmpi.l  #BootWarmMarkerSecondValue, BootWarmMarkerSecond.w
    beq.opt  Reset_InitializeRuntime
Reset_VerifyChecksum:
    /* Inclusive header end: read one word, advance, then compare unsigned
     * end >= cursor. The configured final word is at $0FFFFE.
     */
    movea.l  #ResetEntry, a0
    movea.l  #RomHeader_RomEnd, a1
    move.l  (a1), d0
    moveq  #0, d1
Reset_ChecksumLoop:
    add.w  (a0)+, d1
    cmp.l  a0, d0
    bcc.s  Reset_ChecksumLoop
    movea.l  #RomHeader_Checksum, a1
    cmp.w  (a1), d1
    bne.w  ChecksumFailure_ShowRedScreen
    lea  BootPersistentWorkArea.w, a1
    moveq  #0, d1
    move.w  #BootPersistentWorkBytes/4-1, d0
Reset_ClearPersistentWorkArea:
    move.l  d1, (a1)+
    dbra  d0, Reset_ClearPersistentWorkArea
    move.l  #BootWarmMarkerFirstValue, BootWarmMarkerFirst.w
    move.l  #BootWarmMarkerSecondValue, BootWarmMarkerSecond.w
    move.b  #PadButton_ABit, Controller1_SelectSourceBit.w
    move.b  #PadButton_ABit, Controller2_SelectSourceBit.w
    move.b  #PadButton_BBit, Controller1_ShotSourceBit.w
    move.b  #PadButton_BBit, Controller2_ShotSourceBit.w
    move.b  #PadButton_CBit, Controller1_JumpSourceBit.w
    move.b  #PadButton_CBit, Controller2_JumpSourceBit.w
    move.b  IO_VersionPort.l, ConsoleVersion.w
    move.w  #Difficulty_Normal, OptionsDifficultySetting.w
Reset_InitializeRuntime:
    /* Wait for the generic fill, then clear only $FF0000..$FFFF00.
     * Warm defaults/marker survive above SSP; helper calls can still sample
     * controller IDs and change the persistent input latches.
     */
    move.w  VDP_Control.l, d0
    btst  #0x1, d0
    bne.s  Reset_InitializeRuntime
    lea  BootRuntimeWorkRamStart.l, a0
    moveq  #0, d0
    move.w  #BootRuntimeWorkBytes/4-1, d1
Reset_ClearRuntimeWorkRam:
    move.l  d0, (a0)+
    dbra  d1, Reset_ClearRuntimeWorkRam
    .if GH_SAVE_SETTINGS
    /* Saved OPTIONS, extra-control and practice settings over the defaults. */
    jsr  SaveSettings_Load.l
    .endif
    jsr  VdpRegisters_ApplyDefault.l
    jsr  IoPorts_Initialize.l
    jsr  FrameAndInputBuffers_Initialize.l
    move.w  #Z80_BusRequest_Take, Z80_BusRequest.l
Reset_WaitForSoundBus:
    btst  #Z80_BusRequest_GrantedBit, Z80_BusRequest.l
    bne.s  Reset_WaitForSoundBus
    lea  Z80_RAM.l, a0
    moveq  #0, d0
    move.w  #Z80_RAM_Size/4-1, d1
Reset_ClearZ80Ram:
    move.l  d0, (a0)+
    dbra  d1, Reset_ClearZ80Ram
    jsr  SoundDriver_Reload.l
    move.b  #BootSoundResetRequest, SoundCommandQueue_Slot0.w
    jsr  SoundDriver_Update.l
    move.b  #0x1, VBlankFullUpdateReady.w
    move.w  #BootMainThreadStatus, sr
    /* Main thread services queued commands; VBlank owns the game scheduler.
     * This loop never clears or republishes VBlankFullUpdateReady.
     */
MainLoop:
    move.w  #BootMainThreadStatus, sr
    jsr  CommandInterpreter_Run.l
    bra.s  MainLoop

/*
 * Hardware-vector STOP sites, not exception returns. SR=$2700 clears CCR and
 * masks ordinary interrupts. If externally resumed, execution falls through
 * to later STOPs and finally the red-screen path; there is no RTE or loop here.
 */

/* @preserve D0-D7 A0-A6
 * @effect Suspend default/reserved exception at SR=$2700, no CCR return value.
 */
DefaultException_Stop:
    stop  #BootInterruptsDisabled
/* @preserve D0-D7 A0-A6
 * @effect Suspend unsupported interrupt level at SR=$2700; no exception return.
 */
UnhandledInterrupt_Stop:
    stop  #BootInterruptsDisabled
/* @preserve D0-D7 A0-A6
 * @effect Suspend TRAP #0..#15 at SR=$2700; no exception return.
 */
SoftwareTrap_Stop:
    stop  #BootInterruptsDisabled
/* @preserve D0-D7 A0-A6
 * @effect Suspend bus error at SR=$2700; no exception return.
 */
BusError_Stop:
    stop  #BootInterruptsDisabled
/* @preserve D0-D7 A0-A6
 * @effect Suspend address error at SR=$2700; no exception return.
 */
AddressError_Stop:
    stop  #BootInterruptsDisabled
/* @preserve D0-D7 A0-A6
 * @effect Suspend illegal instruction at SR=$2700; no exception return.
 */
IllegalInstruction_Stop:
    stop  #BootInterruptsDisabled
/* @preserve D0-D7 A0-A6
 * @effect Suspend divide by zero at SR=$2700; no exception return.
 */
DivideByZero_Stop:
    stop  #BootInterruptsDisabled
/* @preserve D0-D7 A0-A6
 * @effect Suspend failed CHK at SR=$2700; no exception return.
 */
BoundsCheck_Stop:
    stop  #BootInterruptsDisabled
/* @preserve D0-D7 A0-A6
 * @effect Suspend TRAPV at SR=$2700; no exception return.
 */
OverflowTrap_Stop:
    stop  #BootInterruptsDisabled
/* @preserve D0-D7 A0-A6
 * @effect Suspend privilege violation at SR=$2700; no exception return.
 */
PrivilegeViolation_Stop:
    stop  #BootInterruptsDisabled
/* @preserve D0-D7 A0-A6
 * @effect Suspend trace exception at SR=$2700; no exception return.
 */
TraceException_Stop:
    stop  #BootInterruptsDisabled

/*
 * Checksum mismatch applies the default VDP preset, paints all 64 CRAM words
 * red and loops forever. The preset leaves display disabled: this is backdrop
 * colour output, not a tile/sprite screen. No bus grant, sound or return path.
 * @trash D0 D7 A0 A1
 * @effect Write VDP registers/cache and 64 red CRAM entries, then halt in a loop.
 * @note SR mask is inherited; no CCR return result or recovery protocol.
 */

ChecksumFailure_ShowRedScreen:
    jsr  VdpRegisters_ApplyDefault.l
    move.l  #VDP_Command_WriteCRAM_0000, VDP_Control.l
    moveq  #BootCramBytes/2-1, d7
ChecksumFailure_FillCram:
    move.w  #0x000E, VDP_Data.l
    dbra  d7, ChecksumFailure_FillCram
ChecksumFailure_Halt:
    bra.s  ChecksumFailure_Halt
