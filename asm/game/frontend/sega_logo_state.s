/* MODULE OWNERSHIP */
/* @module sega_logo_state $01B45E $01B5B0 */
/* @region m68k_code sega_logo_dispatch $01B45E $01B468 */
/* @region pointer_table sega_logo_phase_table $01B468 $01B478 */
/* @region m68k_code sega_logo_setup $01B478 $01B4F2 */
/* @region m68k_code sega_logo_run_effect $01B4F2 $01B508 */
/* @region m68k_code sega_logo_enable_hint $01B508 $01B52E */
/* @region m68k_code sega_logo_update_and_exit $01B52E $01B5A0 */
/* @region pointer_table SegaLogo_PaletteLinePointerTable $01B5A0 $01B5B0 */
/* @external Art_SEGALogo $0D6050 */
/* @external PaletteLoader_LoadFourLines $001BE4 */
/* @external Palette_SEGALogo $0D5FD0 */
/* @external SEGALogo_DisableEffect $020270 */
/* @external SEGALogo_InitializeEffectState $020256 */
/* @external SEGALogo_RenderDistortionFrame $0201C2 */
/* @external SEGALogo_UpdateEffectState $02028A */
/* @external SceneRuntime_Reset $0029EA */
/* @external SoundCommandQueue_Enqueue $003196 */
/* END MODULE OWNERSHIP */
/*
 * SEGA logo game state.
 *
 * Reset/load, precompute horizontal stretch tiles, enable the raster effect,
 * then run its reveal/hold/repeat/fade lifecycle. Normal completion enters
 * Treasure; delayed Start skips to title. The next scene owns runtime reset.
 */

    .section .rom.sega_logo_state,"ax",@progbits

    .global SegaLogo_DispatchPhase

    .extern SceneRuntime_Reset
    .extern SoundCommandQueue_Enqueue
    .extern PaletteLoader_LoadFourLines
    .extern SEGALogo_RenderDistortionFrame
    .extern SEGALogo_InitializeEffectState
    .extern SEGALogo_DisableEffect
    .extern SEGALogo_UpdateEffectState
    .extern Palette_SEGALogo
    .extern Art_SEGALogo

    .include "../../gnu/hardware/input.inc"
#include "../../gnu/hardware/vdp.inc"
    .include "../../gnu/game_ram.inc"
    .include "../../gnu/game/sega_logo.inc"
    .include "../../gnu/sound/sound_control.inc"

/* Unchecked substate 0/4/8/C; countdown/input sampling are dispatcher-owned.
 * @trash D0-D7 A0-A6
 * @effect Setup resets scene/pools/input/VDP, loads 48 tiles and palette, queues
 *         $F9 and seeds countdown. Later phases own tile/raster/palette output;
 *         exit disables display/H-Int and publishes Treasure or title.
 * @note SP balanced; setup and active tile upload force SR=$2300. Other paths
 *       retain upper SR; CCR is path-dependent. A6 is the live H-Int stream
 *       pointer during animation, deliberately not restored by VBlank.
 */
SegaLogo_DispatchPhase:
    move.w  GameStateSubstate.w, d0
    movea.l  SegaLogo_PhaseTable(pc, d0.w), a0
    jmp  (a0)

SegaLogo_PhaseTable:
    .4byte  SegaLogo_Setup
    .4byte  SegaLogo_RunLogoEffect
    .4byte  SegaLogo_EnableHInt
    .4byte  SegaLogo_UpdateAndExit

SegaLogo_Setup:
    clr.w  PaletteFadeColor.w
    jsr  SceneRuntime_Reset.l
    move.b  #Sound_StopAll, d0
    jsr  SoundCommandQueue_Enqueue.l
    lea.l  SegaLogo_PaletteLinePointerTable(pc), a0
    .if GH_PERF == 0
    nop
    .endif
    jsr  PaletteLoader_LoadFourLines.l
/*
 * On one console-region path, force color 15 of palette line 0 to white
 * in both the active and staging CRAM buffers.
 */
    tst.b  ConsoleVersion.w
    bpl.ps  SegaLogo_UploadArt
    move.w  #0xEEE, CurrentPaletteBuffer+15*2.w
    move.w  #0xEEE, TargetPaletteBuffer+15*2.w
SegaLogo_UploadArt:
/*
 * VDP command $48000000 selects VRAM $0800 (tile index $40).  $180
 * longwords are 48 complete Mega Drive tiles, matching the adjacent
 * $8040..$806F tile-attribute sequence at ROM $0D5FF0.
 */
    move.w  #0x2700, sr
    lea.l  VDP_Data.l, a1
    lea.l  VDP_Control.l, a2
    lea.l  Art_SEGALogo.l, a0
    move.w  #VDP_AutoIncrement_2, (a2)
    move.l  #VDP_Command_WriteVRAM(0x0800), (a2)
    move.w  #0x17F, d0
SegaLogo_CopyArtToVram:
    move.l  (a0)+, (a1)
    dbra  d0, SegaLogo_CopyArtToVram
    move.w  #0x2300, sr
/*
 * The common dispatcher decrements this startup dwell timer once per frame.
 */
    move.w  #SEGALogo_InitialCountdown, GameStateCountdown.w
    move.w  #0x48, (SceneFrameCounter+0x1A).w /* @numeric: scene scratch seeded here; no maintained reader identified */
    move.b  #0x0, VdpRegisterCache_BackdropValue.w
    addq.w  #0x4, GameStateSubstate.w
    rts

SegaLogo_RunLogoEffect:
    jsr  SEGALogo_RenderDistortionFrame.l
    cmpi.w  #SEGALogo_GeneratedFrameLimit, SegaLogoEffectFrameIndex.w
    bmi.w  SegaLogo_PhaseReturn
    addq.w  #0x4, GameStateSubstate.w
    rts

SegaLogo_EnableHInt:
    jsr  SEGALogo_InitializeEffectState.l
    clr.b  VdpRegisterCache_ScrollModeValue.w
    move.w  #HIntMode_VScrollPlaneA, HIntModeTableOffset.w
    clr.w  HIntSetupPhase.w
    bset  #VDP_Mode2_DisplayEnabledBit, VdpRegisterCache_Mode2Value.w
    move.b  #0x80, DisplayUpdatesEnabled.w
    addq.w  #0x4, GameStateSubstate.w
    rts

SegaLogo_UpdateAndExit:
/*
 * Natural completion continues to dispatcher offset $0048, dynamically
 * confirmed as the Treasure logo state.  Once the dwell timer reaches $40,
 * either controller's Start bit can skip to offset $0008 (slot 2).
 */
    cmpi.w  #SegaLogoEffectPhase_Idle, SegaLogoEffectStateOffset.w
    beq.ps  SegaLogo_UpdateAndExit_ContinueToTreasureLogo
    cmpi.w  #SEGALogo_SkipCountdown, GameStateCountdown.w
    bgt.ps  SegaLogo_UpdateAndExit_RunEffect
    move.b  Controller1_Pressed.w, d0
    or.b  Controller2_Pressed.w, d0
    btst  #PadButton_StartBit, d0
    bne.ps  SegaLogo_UpdateAndExit_SkipToTitle
SegaLogo_UpdateAndExit_RunEffect:
    jmp  SEGALogo_UpdateEffectState.l
SegaLogo_UpdateAndExit_SkipToTitle:
    clr.w  HIntModeTableOffset.w /* HIntMode_Disabled */
    clr.w  HIntSetupPhase.w
    jsr  SEGALogo_DisableEffect.l
    bclr  #VDP_Mode2_DisplayEnabledBit, VdpRegisterCache_Mode2Value.w
    clr.b  DisplayUpdatesEnabled.w
    move.w  #GameState_TitleMenu, GameStateTableOffset.w
    clr.w  GameStateSubstate.w
    rts
SegaLogo_UpdateAndExit_ContinueToTreasureLogo:
    clr.w  HIntModeTableOffset.w /* HIntMode_Disabled */
    clr.w  HIntSetupPhase.w
    jsr  SEGALogo_DisableEffect.l
    bclr  #VDP_Mode2_DisplayEnabledBit, VdpRegisterCache_Mode2Value.w
    clr.b  DisplayUpdatesEnabled.w
    move.w  #GameState_TreasureLogo, GameStateTableOffset.w
    clr.w  GameStateSubstate.w
SegaLogo_PhaseReturn:
    rts

SegaLogo_PaletteLinePointerTable:
    .4byte  Palette_SEGALogo /* palette line 0 */
    .4byte  0x00000000
    .4byte  0x00000000
    .4byte  0x00000000
