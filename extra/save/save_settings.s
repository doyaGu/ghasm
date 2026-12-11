/*
 * Settings save (build.py --save-settings, GH_SAVE_SETTINGS).
 *
 * The header declares 32 bytes of battery-backed SRAM on the odd bytes at
 * $200001..$20003F, outside every ROM this project builds (at most 2 MiB);
 * with --practice it declares 32 KiB, the REPLAY recording after these bytes.
 * One record keeps the settings across power-off:
 *
 *   +0  'G' 'H' version          header
 *   +3  difficulty               OptionsDifficultySetting (0/2/4/6)
 *   +4  6 button bindings        Controller1/2_Select/Shot/JumpSourceBit
 *   +10 SHOT CHANGE, 6 BUTTON    --extra-controls OPTIONS rows (0 = ON)
 *   +12 12 practice rows         --practice menu, rows STAGE..HITBOXES
 *   +24 checksum                 $5A plus every byte from +3, modulo 256
 *
 * Fields a build does not have are stored as 0 and ignored on load. The
 * record is written when OPTIONS exits and when the practice menu starts a
 * game or exits, and read on every reset, after boot has set the defaults.
 * A record with a wrong header or checksum is ignored, and each value is
 * checked before it replaces a default: a difficulty must be 0/2/4/6, a
 * pad's three bindings must be A, B and C once each, and practice rows must
 * be inside their menu's ranges (Practice_ClampSettings).
 *
 * SRAM is mapped only while it is read or written ($A130F1 bit 0).
 */
    .include "../../asm/gnu/game_ram.inc"
    .include "../../asm/gnu/hardware/input.inc"

    .section .rom.save_settings,"ax",@progbits
    .global SaveSettings_Load
    .global SaveSettings_Store
    .if GH_PRACTICE
    .extern Practice_ClampSettings
    .endif

    .equ Sram_Record, 0x200001          /* odd bytes: byte n is at Sram_Record+2n */
    .equ Sram_Control, 0xA130F1         /* bit 0: map SRAM at $200000 */
    .equ Save_Version, 1
    .equ Save_DataBytes, 1+6+2+12
    .equ Save_ChecksumSeed, 0x5A
    .equ Save_PracticeRows, 12          /* Row_Stage..Row_Hitboxes */
    .equ Save_BindingMask, (1<<PadButton_ABit)|(1<<PadButton_BBit)|(1<<PadButton_CBit)

SaveSettings_Start:

/* Write the record. Keeps every register. */
SaveSettings_Store:
    movem.l d0-d2/a0-a1, -(sp)
    move.b  #1, Sram_Control.l
    lea.l   Sram_Record.l, a1
    move.b  #'G', (a1)
    move.b  #'H', 2(a1)
    move.b  #Save_Version, 4(a1)
    addq.l  #6, a1
    moveq   #Save_ChecksumSeed, d1
    move.b  OptionsDifficultySetting+1.w, d0
    bsr.s   SaveSettings_Put
    lea.l   Controller1_SelectSourceBit.w, a0
    moveq   #6-1, d2
1:  move.b  (a0)+, d0
    bsr.s   SaveSettings_Put
    dbra    d2, 1b
    .if GH_EXTRA_CONTROLS
    lea.l   ExtraControls_Ram.w, a0     /* SHOT CHANGE, 6 BUTTON */
    move.b  (a0)+, d0
    bsr.s   SaveSettings_Put
    move.b  (a0)+, d0
    bsr.s   SaveSettings_Put
    .else
    moveq   #0, d0
    bsr.s   SaveSettings_Put
    bsr.s   SaveSettings_Put
    .endif
    moveq   #Save_PracticeRows-1, d2
    .if GH_PRACTICE
    lea.l   Practice_Settings.w, a0
2:  move.b  (a0)+, d0
    .else
    moveq   #0, d0
2:
    .endif
    bsr.s   SaveSettings_Put
    dbra    d2, 2b
    move.b  d1, (a1)
    move.b  #0, Sram_Control.l
    movem.l (sp)+, d0-d2/a0-a1
    rts

/* D0.b -> SRAM byte at A1, A1 += 2, D1.b += D0.b. */
SaveSettings_Put:
    move.b  d0, (a1)
    addq.l  #2, a1
    add.b   d0, d1
    rts

/* Read the record, if there is a valid one, over the defaults boot just set.
 * Keeps every register. */
SaveSettings_Load:
    movem.l d0-d4/a0-a3, -(sp)
    move.b  #1, Sram_Control.l
    lea.l   Sram_Record.l, a1
    cmpi.b  #'G', (a1)
    bne.w   9f
    cmpi.b  #'H', 2(a1)
    bne.w   9f
    cmpi.b  #Save_Version, 4(a1)
    bne.w   9f
    lea.l   6(a1), a0
    moveq   #Save_ChecksumSeed, d1
    moveq   #Save_DataBytes-1, d2
1:  add.b   (a0), d1
    addq.l  #2, a0
    dbra    d2, 1b
    cmp.b   (a0), d1
    bne.w   9f

    lea.l   6(a1), a0                   /* A0 = data byte 0 */
    moveq   #0, d0
    move.b  (a0), d0                    /* difficulty: 0/2/4/6 */
    cmpi.b  #Difficulty_Expert, d0
    bhi.s   2f
    btst    #0, d0
    bne.s   2f
    move.w  d0, OptionsDifficultySetting.w
2:
    /* Bindings, per pad: data bytes 1/3/5 are pad 1's select/shot/jump, 2/4/6 pad 2's. */
    lea.l   2(a0), a2
    lea.l   Controller1_SelectSourceBit.w, a3
    moveq   #2-1, d2
3:  moveq   #0, d3
    move.b  (a2), d0
    bsr.s   SaveSettings_AddBinding
    move.b  4(a2), d0
    bsr.s   SaveSettings_AddBinding
    move.b  8(a2), d0
    bsr.s   SaveSettings_AddBinding
    cmpi.b  #Save_BindingMask, d3
    bne.s   4f
    move.b  (a2), (a3)
    move.b  4(a2), 2(a3)
    move.b  8(a2), 4(a3)
4:  addq.l  #2, a2
    addq.l  #1, a3
    dbra    d2, 3b

    .if GH_EXTRA_CONTROLS
    lea.l   ExtraControls_Ram.w, a2
    move.b  14(a0), d0
    andi.b  #1, d0
    move.b  d0, (a2)+
    move.b  16(a0), d0
    andi.b  #1, d0
    move.b  d0, (a2)
    .endif

    .if GH_PRACTICE
    lea.l   18(a0), a2
    lea.l   Practice_Settings.w, a3
    moveq   #Save_PracticeRows-1, d2
5:  move.b  (a2), (a3)+
    addq.l  #2, a2
    dbra    d2, 5b
    move.w  #Practice_MagicValue, Practice_Magic.w
    jsr     Practice_ClampSettings.l
    .endif

9:  move.b  #0, Sram_Control.l
    movem.l (sp)+, d0-d4/a0-a3
    rts

/* D0.b a binding (a pad bit number): set it in D3, or all of D3 if it is not
 * A, B or C, so the pad's three bindings pass only as A, B and C once each. */
SaveSettings_AddBinding:
    cmpi.b  #PadButton_BBit, d0
    blo.s   1f
    cmpi.b  #PadButton_ABit, d0
    bhi.s   1f
    bset    d0, d3
    rts
1:  st      d3
    rts

SaveSettings_End:
    .fill 0x1000 - (SaveSettings_End - SaveSettings_Start), 1, 0xFF   /* build.py SMALL_MODULE_SIZE */
