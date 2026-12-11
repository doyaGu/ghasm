/*
 * Extra controls (build.py --extra-controls, GH_EXTRA_CONTROLS).
 *
 * Six-button pads:  X  uses only the first weapon, Y only the second, Z both
 *                   (the modes A cycles through), and MODE switches between
 *                   free and fixed shot.
 * Any pad:          while paused, C (the JUMP button, after CONFIG remapping)
 *                   switches between free and fixed shot. In a --practice game
 *                   C while paused advances one frame instead.
 *
 * The shot can change only for the on-foot player, while standing, crouching,
 * running, turning, jumping, falling or hanging without firing; the HUD
 * portrait follows it. The weapon buttons work wherever A does, and only
 * when both weapon slots are filled.
 *
 * OPTIONS gets two rows, SHOT CHANGE and 6 BUTTON (ON/OFF, both ON at power
 * on). SHOT CHANGE OFF ignores MODE and C. 6 BUTTON OFF reads the pads with
 * the original 3-button protocol (one TH cycle) and ignores X/Y/Z/MODE.
 *
 * Like extra/practice, the whole module is one section pinned above 1 MiB
 * (see build.py); the base game reaches it only through `.if GH_EXTRA_CONTROLS`
 * hooks with absolute jsr/jmp.
 */
    .include "../../asm/gnu/game_ram.inc"
    .include "../../asm/gnu/hardware/io.inc"
    .include "../../asm/gnu/hardware/input.inc"
    .include "../../asm/gnu/game/player_fields.inc"
    .include "../../asm/gnu/game/player_states.inc"
    .include "../../asm/gnu/game/hud.inc"
    .include "../../asm/gnu/sound/sound_control.inc"

    .section .rom.extra_controls,"ax",@progbits
    .global ExtraControls_ReadSixButton
    .global ExtraControls_ClearSixButton
    .global ExtraControls_WeaponButtons
    .global ExtraControls_ShotChange
    .global ExtraControls_AdjustShotChange
    .global ExtraControls_AdjustSixButton
    .global ExtraControls_RenderRows
    .global ExtraControls_ExitText

ExtraControls_Start:

/* --- RAM (ExtraControls_Ram is in game_ram.inc; boot clears it) ------------ */
    .equ ExtraControls_ShotChangeOff, ExtraControls_Ram+0  /* byte: 0 = ON */
    .equ ExtraControls_SixButtonOff, ExtraControls_Ram+1   /* byte: 0 = ON */
    /* Interleaved like Controller1_Held/Controller2_Held, so pad 2 is +1. */
    .equ ExtraControls_Held1, ExtraControls_Ram+2
    .equ ExtraControls_Pressed1, ExtraControls_Ram+4

/* The sample byte: the 6-button pad's seventh read (TH high), active high. */
    .equ ExtraButton_ZBit, 0
    .equ ExtraButton_YBit, 1
    .equ ExtraButton_XBit, 2
    .equ ExtraButton_ModeBit, 3
    .equ ExtraButton_WeaponMask, (1<<ExtraButton_XBit)|(1<<ExtraButton_YBit)|(1<<ExtraButton_ZBit)

/* OPTIONS rows; options_menu.s uses the same offsets. */
    .equ OptionsMenuRow_ShotChange, 0x10
    .equ OptionsMenuRow_SixButton, 0x14
    .equ OptionsText_NormalAttributes, 0x8700
    .equ OptionsText_SelectedAttributes, 0xE700

/* ==============================================================================
 * Pad reading
 * ============================================================================== */

/*
 * Tail of ControllerPort_ReadButtons, which has run one TH cycle (high, low,
 * high). A 6-button pad counts TH low pulses and resets about 1.5 ms after
 * the last one, so a 3-button reader sees it as a 3-button pad. Two more
 * pulses make its third low read 0 in bits 0-3; the next high read then
 * returns MODE/X/Y/Z. A 3-button pad keeps returning its usual reads.
 * @input A1 Controller1_Held or Controller2_Held, A2 that pad's data port
 * @trash D1 D2 A3 (PollBoth trashes D0-D3/A1-A3)
 */
ExtraControls_ReadSixButton:
    lea.l   ExtraControls_Held1-Controller1_Held(a1), a3
    moveq   #0, d1
    tst.b   ExtraControls_SixButtonOff.w
    bne.s   ExtraControls_StoreSample
    move.b  #0, (a2)                /* second TH low pulse */
    nop
    nop
    move.b  #IO_Pad_THHigh, (a2)
    nop
    nop
    move.b  #0, (a2)                /* third: a 6-button pad reads 0 in bits 0-3 */
    nop
    nop
    move.b  (a2), d2
    andi.b  #0x0F, d2
    bne.s   1f                      /* a 3-button pad */
    move.b  #IO_Pad_THHigh, (a2)
    nop
    nop
    move.b  (a2), d1                /* MODE/X/Y/Z in bits 3-0, active low */
    not.b   d1
    andi.b  #0x0F, d1
    move.b  #0, (a2)                /* fourth pulse */
    nop
    nop
1:  move.b  #IO_Pad_THHigh, (a2)    /* TH ends high, as ReadButtons leaves it */
ExtraControls_StoreSample:
    move.b  (a3), d2
    move.b  d1, (a3)
    not.b   d2
    and.b   d2, d1
    move.b  d1, ExtraControls_Pressed1-ExtraControls_Held1(a3)
    rts

/* Tail of ControllerPort_ClearSample (no pad, or not a pad): no extra buttons. */
ExtraControls_ClearSixButton:
    clr.b   ExtraControls_Held1-Controller1_Held(a1)
    clr.b   ExtraControls_Pressed1-Controller1_Held(a1)
    rts

/* D0.b = this frame's extra-button presses for player A5: 0 unless the player
 * reads its own pad (physical input provider, no input inhibit), as
 * InputProvider_ReadPhysicalPad does. Trashes only D0. */
ExtraControls_PlayerPressed:
    moveq   #0, d0
    tst.w   playerInputInhibitTimer(a5)
    bne.s   9f
    tst.w   playerInputProviderOffset(a5)
    bne.s   9f
    cmpa.w  #Player1Record, a5
    bne.s   1f
    move.b  ExtraControls_Pressed1.w, d0
    rts
1:  cmpa.w  #Player2Record, a5
    bne.s   9f
    move.b  ExtraControls_Pressed1+1.w, d0
9:  rts

/* ==============================================================================
 * In-game actions
 * ============================================================================== */

/*
 * Head of PlayerAPressModeCycle_Update (every player type, paused or not, like
 * A): X/Y/Z set the weapon mode. Like A with the weapon-mode-a fix, the attack
 * is reset only when the mode actually changes.
 * @preserve D0-D7 A0-A6 (the caller's contract)
 */
ExtraControls_WeaponButtons:
    move.l  d0, -(sp)
    bsr.s   ExtraControls_PlayerPressed
    andi.b  #ExtraButton_WeaponMask, d0
    beq.s   9f
    tst.b   playerWeaponSelectionMode(a5)   /* 0: weapon modes are off */
    beq.s   9f
    tst.w   playerPrimaryWeapon(a5)          /* with one weapon the mode stays "both" */
    beq.s   9f
    tst.w   playerSecondaryWeapon(a5)
    beq.s   9f
    btst    #ExtraButton_XBit, d0
    beq.s   1f
    moveq   #PlayerWeaponMode_Primary, d0
    bra.s   3f
1:  btst    #ExtraButton_YBit, d0
    beq.s   2f
    moveq   #1<<PlayerWeaponMode_SecondaryBit, d0
    bra.s   3f
2:  moveq   #PlayerWeaponMode_Both, d0
3:  cmp.b   playerWeaponSelectionMode(a5), d0
    beq.s   9f
    move.b  d0, playerWeaponSelectionMode(a5)
    clr.b   playerAttackFlags(a5)
    clr.w   playerAttackStep(a5)
9:  move.l  (sp)+, d0
    rts

/*
 * Head of PlayerCharacterRecord_Update (the on-foot player, every frame
 * including paused ones): MODE, or C while paused, switches free <-> fixed
 * shot in a control state that is not firing. This is the same change Player
 * Select makes, plus an attack reset.
 * @trash D0 D1 A0 (the caller trashes D0-D7/A0-A4)
 */
ExtraControls_ShotChange:
    tst.b   ExtraControls_ShotChangeOff.w
    bne.s   9f
    bsr.s   ExtraControls_PlayerPressed
    btst    #ExtraButton_ModeBit, d0
    bne.s   1f
    tst.b   RuntimeControlFlags.w           /* bit 7: paused */
    bpl.s   9f
    btst    #PadButton_CBit, playerPressedInput(a5)
    beq.s   9f
1:  move.w  playerState(a5), d0
    lea.l   ExtraControls_ShotChangeStates(pc), a0
    moveq   #0, d1
2:  move.b  (a0)+, d1
    beq.s   9f
    cmp.w   d1, d0
    bne.s   2b
    eori.w  #PlayerShotVariant_ToggleMask, playerShotVariant(a5)
    bset    #HudRefresh_PortraitBit, playerHudUpdateFlags(a5)
    clr.w   playerHudPortraitCacheState(a5)
    clr.b   playerAttackFlags(a5)
    clr.w   playerAttackStep(a5)
    move.b  #Sfx_MenuCursor, d0
    jmp     SoundCommandQueue_Enqueue.l
9:  rts

/* Control states where nothing is being fired; 0 ends the list. */
ExtraControls_ShotChangeStates:
    .byte   PlayerState_GroundControl, PlayerState_CrouchControl
    .byte   PlayerState_GroundMovement, PlayerState_TimedGroundControl
    .byte   PlayerState_TimedCrouchControl, PlayerState_JumpAscent
    .byte   PlayerState_AirborneControl, PlayerState_AirborneDescent
    .byte   PlayerState_HangingControl, 0
    .even

/* ==============================================================================
 * OPTIONS rows
 * ============================================================================== */

/* OptionsMenu_RowHandlerTable entries: Left or Right flips the switch.
 * @input D7.b both pads' presses */
ExtraControls_AdjustShotChange:
    lea.l   ExtraControls_ShotChangeOff.w, a0
    bra.s   1f
ExtraControls_AdjustSixButton:
    lea.l   ExtraControls_SixButtonOff.w, a0
1:  move.b  d7, d0
    andi.b  #PadButton_HorizontalMask, d0
    beq.s   9f
    not.b   (a0)
    move.b  #Sfx_MenuCursor, d0
    jmp     SoundCommandQueue_Enqueue.l
9:  rts

/* From OptionsMenu_RenderMainList, before EXIT: both rows and their values.
 * @trash D0-D3 A0-A2 (as TilemapDmaQueue_AppendUniformStream) */
ExtraControls_RenderRows:
    moveq   #OptionsMenuRow_ShotChange, d1
    bsr.s   ExtraControls_RowAttributes
    lea.l   ExtraControls_ShotChangeText(pc), a0
    jsr     TilemapDmaQueue_AppendUniformStream.l
    lea.l   ExtraControls_ShotChangeOnText(pc), a0
    tst.b   ExtraControls_ShotChangeOff.w
    beq.s   1f
    lea.l   ExtraControls_ShotChangeOffText(pc), a0
1:  jsr     TilemapDmaQueue_AppendUniformStream.l
    moveq   #OptionsMenuRow_SixButton, d1
    bsr.s   ExtraControls_RowAttributes
    lea.l   ExtraControls_SixButtonText(pc), a0
    jsr     TilemapDmaQueue_AppendUniformStream.l
    lea.l   ExtraControls_SixButtonOnText(pc), a0
    tst.b   ExtraControls_SixButtonOff.w
    beq.s   2f
    lea.l   ExtraControls_SixButtonOffText(pc), a0
2:  jmp     TilemapDmaQueue_AppendUniformStream.l

/* D1.w row offset -> D0.w text attributes (highlighted on the selected row). */
ExtraControls_RowAttributes:
    move.w  #OptionsText_NormalAttributes, d0
    cmp.w   MenuSelectionOffset.w, d1
    bne.s   1f
    move.w  #OptionsText_SelectedAttributes, d0
1:  rts

/* Tile streams like OPTIONS' own: a VRAM DMA write command for a Plane A
 * position (row 16, 18 or 20; labels at column 12, values at column 24), then
 * font tiles ($BF+letter, $B5+digit, $B4 space) up to $FF, word aligned. */
    .macro  ExtraControls_Text row, column
    .4byte  ((0x4000+(\row)*0x80+(\column)*2)<<16)|0x0083   /* VRAM $C000 + offset, DMA */
    .endm
ExtraControls_ShotChangeText:
    ExtraControls_Text 16, 12
    .byte   0xD1,0xC6,0xCD,0xD2,0xB4,0xC1,0xC6,0xBF,0xCC,0xC5,0xC3,0xFF   /* SHOT CHANGE */
ExtraControls_ShotChangeOnText:
    ExtraControls_Text 16, 24
    .byte   0xCD,0xCC,0xB4,0xFF                                           /* ON  */
ExtraControls_ShotChangeOffText:
    ExtraControls_Text 16, 24
    .byte   0xCD,0xC4,0xC4,0xFF                                           /* OFF */
ExtraControls_SixButtonText:
    ExtraControls_Text 18, 12
    .byte   0xBB,0xB4,0xC0,0xD3,0xD2,0xD2,0xCD,0xCC,0xFF,0xFF             /* 6 BUTTON */
ExtraControls_SixButtonOnText:
    ExtraControls_Text 18, 24
    .byte   0xCD,0xCC,0xB4,0xFF
ExtraControls_SixButtonOffText:
    ExtraControls_Text 18, 24
    .byte   0xCD,0xC4,0xC4,0xFF
ExtraControls_ExitText:
    ExtraControls_Text 20, 12
    .byte   0xC3,0xD6,0xC7,0xD2,0xFF,0xFF                                 /* EXIT */
    .balign 2

ExtraControls_End:
    .fill 0x1000 - (ExtraControls_End - ExtraControls_Start), 1, 0xFF   /* build.py EXTRA_CONTROLS_SIZE */
