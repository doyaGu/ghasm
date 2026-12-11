/* MODULE OWNERSHIP */
/* @module input $003050 $0031F2 */
/* @region m68k_code controller_input_initialize $003050 $003066 */
/* @region m68k_code controller_input_poll_both $003066 $003094 */
/* @region m68k_code controller1_poll $003094 $0030B6 */
/* @region m68k_code controller2_poll $0030B6 $00311E */
/* @region m68k_code controller_input_apply_button_remap $00311E $003148 */
/* @region m68k_code controller_input_remap_one_button $003148 $003156 */
/* @region m68k_code controller_port_read_identification_nibble $003156 $003196 */
/* @region m68k_code sound_command_queue_enqueue $003196 $0031F2 */
/* END MODULE OWNERSHIP */
/* Two TH-phase pad readers publish interleaved held/pressed/released bytes.
 * Device ID $D is accepted; other devices clear all three sample bytes.
 * Optional A/B/C remapping uses the Options source-bit rows. Sound requests
 * share this physical unit but only publish four RAM slots, never audio ports.
 */

    .section .rom.input,"ax",@progbits
    .global ControllerInput_Initialize
    .global ControllerInput_PollBoth
    .if GH_OPTIMIZE
    .global ControllerInput_PollBoth_BusHeld
    .endif
    .global SoundCommandQueue_Enqueue

    .include "../gnu/hardware/z80.inc"
    .include "../gnu/hardware/io.inc"
    .include "../gnu/hardware/input.inc"
    .include "../gnu/game_ram.inc"
    .include "../gnu/system/vblank_tasks.inc"

/* Seed both controllers as held=$FF, pressed/released=0, then FALL THROUGH
 * to actual polling. The first recognized sample has pressed=0, released=~held.
 * @trash D0 D1 D2 D3 A1 A2 A3
 * @effect Clear RuntimeControlFlags (including remap); seed six input bytes,
 *         then perform PollBoth's hardware/device-ID/sample publication.
 * @note Does not initialize TH direction registers. Same bus/SR contract below.
 * @note not inputs: D0 D1 - remap bit numbers are the Options indices 4..6, so BSET/BTST.l stay in the low byte
 */
ControllerInput_Initialize:
    clr.b   RuntimeControlFlags.w
    move.w  #0xFFFF,Controller1_Held.w
    move.w  #0,Controller1_Pressed.w
    move.w  #0,Controller1_Released.w

/* @trash D0 D1 D2 D3 A1 A2 A3
 * @effect Acquire/release Z80 bus; TH writes/read samples on both pad ports;
 *         publish device-ID and held/pressed/released bytes for each controller.
 * @note Both bus waits are unbounded. No SR masking/restoration; caller owns
 *       port direction/configuration and exclusion. Other GP registers survive;
 *       D0-D3 upper 24 bits survive byte work. Release MOVE.W clears N/V/C;
 *       final BTST clears Z, so NZVC=$0. X follows the second port path.
 * @note not inputs: D0 D1 - remap bit numbers are the Options indices 4..6, so BSET/BTST.l stay in the low byte
 */
ControllerInput_PollBoth:
    move.w  #Z80_BusRequest_Take,Z80_BusRequest.l
ControllerInput_WaitForZ80Bus:
    btst    #Z80_BusRequest_GrantedBit,Z80_BusRequest.l
    bne.s   ControllerInput_WaitForZ80Bus
    .if GH_OPTIMIZE
/* Entry for callers (VBlankInterrupt) that already hold the Z80 bus; releases on exit. */
ControllerInput_PollBoth_BusHeld:
    bsr.s   Controller1_Poll
    bsr.s   Controller2_Poll
    .else
    bsr.w   Controller1_Poll
    bsr.w   Controller2_Poll
    .endif
    move.w  #Z80_BusRequest_Release,Z80_BusRequest.l
ControllerInput_WaitForZ80Release:
    btst    #Z80_BusRequest_GrantedBit,Z80_BusRequest.l
    beq.s   ControllerInput_WaitForZ80Release
    rts

Controller1_Poll:
    lea     Controller1_Held.w,a1
    lea     IO_Pad1Data.l,a2
    lea     Controller1_SelectSourceBit.w,a3
    bsr.w   ControllerPort_ReadIdentificationNibble
    move.b  d0,Controller1_DeviceId.w
    cmpi.b  #0xD,d0
    beq.opt   ControllerPort_ReadButtons
    bra.opt   ControllerPort_ClearSample

Controller2_Poll:
    lea     Controller2_Held.w,a1
    lea     IO_Pad2Data.l,a2
    lea     Controller2_SelectSourceBit.w,a3
    bsr.w   ControllerPort_ReadIdentificationNibble
    move.b  d0,Controller2_DeviceId.w
    cmpi.b  #0xD,d0
    beq.opt   ControllerPort_ReadButtons

/* Unrecognized ID: drop all sample bytes, including release edges. TH remains
 * low from identification. CLR leaves NZVC=$4; X survives the ID reader. */
ControllerPort_ClearSample:
    clr.b   (a1)
    clr.b   ControllerSample_Pressed(a1)
    clr.b   ControllerSample_Released(a1)
    .if GH_EXTRA_CONTROLS
    jmp     ExtraControls_ClearSixButton.l  /* and the X/Y/Z/MODE sample */
    .else
    rts
    .endif
/* Active-high raw byte = ~((TH-low<<2)&$C0 | TH-high&$3F). After optional
 * remap, changed=old^new; pressed=new&changed, released=old&changed. TH ends high.
 * D0.b returns PRESSED, not held; final MOVE leaves NZ from pressed, VC=0.
 * X follows raw-byte ADD arithmetic (the ID reader supplies it on rejection).
 */
ControllerPort_ReadButtons:
    move.b  #0,(a2)
    nop
    nop
    move.b  (a2),d0
    add.b   d0,d0
    add.b   d0,d0
    andi.b  #0xC0,d0
    move.b  #IO_Pad_THHigh,(a2)
    nop
    nop
    move.b  (a2),d1
    andi.b  #0x3F,d1
    or.b    d1,d0
    not.b   d0
    bsr.opt   ControllerInput_ApplyButtonRemap
    move.b  (a1),d1
    move.b  d1,d2
    eor.b   d0,d2
    move.b  d0,(a1)
    and.b   d2,d1
    move.b  d1,ControllerSample_Released(a1)
    and.b   d2,d0
    move.b  d0,ControllerSample_Pressed(a1)
    .if GH_EXTRA_CONTROLS
    jmp     ExtraControls_ReadSixButton.l   /* X/Y/Z/MODE; TH is high here */
    .else
    rts
    .endif

/* Bit 6 enabled: write A/B/C from the original D1 snapshot, not successively
 * remapped D0. The interleaved byte row at A3 has stride 2. Valid Options source
 * indices are 4/5/6. BTST.l uses index modulo 32; malformed 8..31 can sample the
 * unchanged upper 24 bits of D1, so this is not a general byte-only permutation.
 */
ControllerInput_ApplyButtonRemap:
    btst    #VBlankControl_EnabledBit,RuntimeControlFlags.w
    beq.opt   ControllerInput_ApplyButtonRemap_Return
    move.b  d0,d1
    move.b  #PadButton_ABit,d2
    move.b  (a3),d3
    bsr.opt   ControllerInput_RemapOneButton
    move.b  #PadButton_BBit,d2
    move.b  ControllerBinding_Shot(a3),d3
    bsr.opt   ControllerInput_RemapOneButton
    move.b  #PadButton_CBit,d2
    move.b  ControllerBinding_Jump(a3),d3

ControllerInput_RemapOneButton:
    btst.l  d3,d1
    beq.opt   ControllerInput_ClearRemappedButton
    bset    d2,d0
    rts
ControllerInput_ClearRemappedButton:
    bclr    d2,d0
ControllerInput_ApplyButtonRemap_Return:
    rts

/* High/low TH reads form ID bits 3/2 from high-phase paired lines and bits 1/0
 * from low-phase paired lines. D0-D3.b scratch; upper bytes preserved; TH ends
 * low. Returns ID in D0.b, NZ from final OR, VC=0, X from last LSR.b.
 */
ControllerPort_ReadIdentificationNibble:
    move.b  #IO_Pad_THHigh,(a2)
    nop
    nop
    move.b  (a2),d0
    move.b  d0,d1
    lsl.b   #1,d1
    or.b    d1,d0
    move.b  d0,d1
    andi.b  #8,d0
    lsl.b   #1,d1
    andi.b  #4,d1
    move.b  #0,(a2)
    nop
    nop
    move.b  (a2),d2
    move.b  d2,d3
    lsr.b   #1,d3
    or.b    d3,d2
    move.b  d2,d3
    lsr.b   #1,d2
    andi.b  #2,d2
    andi.b  #1,d3
    or.b    d1,d0
    or.b    d2,d0
    or.b    d3,d0
    rts

/*
 * Scan slots in order for the FIRST empty or equal slot, then store. A later
 * duplicate is not searched past an earlier empty slot. Sound-driver priority
 * selection consumes/clears this RAM queue; enqueue performs no sound I/O.
 * @input D0.b command; live public command domain $81..$F9
 * @output D0.b unchanged on store; zero when all four occupied slots differ
 * @effect At most one byte in SoundCommandQueue_Slot0..3; no bus/port/SR writes.
 * @note Other GP and D0 upper 24 bits preserved; X preserved. Store leaves NZ
 *       from command, VC=0 (valid commands give NZVC=$8). Full leaves NZVC=$4.
 *       Inputs with bit 7 clear can be stored but remain "empty" to later calls;
 *       zero's Z flag therefore does not distinguish store from full.
 */
SoundCommandQueue_Enqueue:
    tst.b   SoundCommandQueue_Slot0.w
    bpl.opt   SoundCommandQueue_StoreSlot0
    cmp.b   SoundCommandQueue_Slot0.w,d0
    bne.opt   SoundCommandQueue_TrySlot1
SoundCommandQueue_StoreSlot0:
    move.b  d0,SoundCommandQueue_Slot0.w
    rts
SoundCommandQueue_TrySlot1:
    tst.b   SoundCommandQueue_Slot1.w
    bpl.opt   SoundCommandQueue_StoreSlot1
    cmp.b   SoundCommandQueue_Slot1.w,d0
    bne.opt   SoundCommandQueue_TrySlot2
SoundCommandQueue_StoreSlot1:
    move.b  d0,SoundCommandQueue_Slot1.w
    rts
SoundCommandQueue_TrySlot2:
    tst.b   SoundCommandQueue_Slot2.w
    bpl.opt   SoundCommandQueue_StoreSlot2
    cmp.b   SoundCommandQueue_Slot2.w,d0
    bne.opt   SoundCommandQueue_TrySlot3
SoundCommandQueue_StoreSlot2:
    move.b  d0,SoundCommandQueue_Slot2.w
    rts
SoundCommandQueue_TrySlot3:
    tst.b   SoundCommandQueue_Slot3.w
    bpl.opt   SoundCommandQueue_StoreSlot3
    cmp.b   SoundCommandQueue_Slot3.w,d0
    bne.opt   SoundCommandQueue_ReportFull
SoundCommandQueue_StoreSlot3:
    move.b  d0,SoundCommandQueue_Slot3.w
    rts
SoundCommandQueue_ReportFull:
    clr.b   d0
    rts
