/* MODULE OWNERSHIP */
/* @module treasure_logo_state $062892 $062B62 */
/* @region m68k_code treasure_logo_dispatch $062892 $0628AE */
/* @region structured_data treasure_logo_phase_offsets $0628AE $0628BC */
/* @region m68k_code treasure_logo_initialize_work_state $0628BC $0628F6 */
/* @region structured_data treasure_logo_initial_words $0628F6 $062902 */
/* @region m68k_code treasure_logo_expand $062902 $062958 */
/* @region m68k_code treasure_logo_rotate $062958 $06299C */
/* @region m68k_code treasure_logo_finalize_scene $06299C $0629B0 */
/* @region m68k_code treasure_logo_render_support $0629B0 $062A10 */
/* @region m68k_code treasure_logo_prepare_final_scene $062A10 $062A60 */
/* @region structured_data treasure_logo_copy_offsets $062A60 $062A74 */
/* @region m68k_code treasure_logo_contract_to_sprite $062A74 $062AE0 */
/* @region m68k_code treasure_logo_hold_and_exit $062AE0 $062B36 */
/* @region m68k_code treasure_logo_skip $062B36 $062B4C */
/* @region m68k_code treasure_logo_continue $062B4C $062B62 */
/* @external TreasureLogo_Setup $0633B0 */
/* @external TreasureLogo_BlendPaletteLine $062DC2 */
/* @external TreasureLogo_BlendPaletteParameters $062D8A */
/* @external TreasureLogo_BlendPaletteUpdates $062D78 */
/* @external TreasureLogo_BuildRasterWorkLists $062ED2 */
/* @external TreasureLogo_BuildSpriteTable $0634C8 */
/* @external TreasureLogo_ClearPlaneBuffer $06347C */
/* @external TreasureLogo_CopyRecordWords $062F40 */
/* @external TreasureLogo_InterpolationTargets $062C6A */
/* @external TreasureLogo_LookupSineCosine $063392 */
/* @external TreasureLogo_ModelVertices $062B62 */
/* @external TreasureLogo_PaletteCycleParameters $062C12 */
/* @external TreasureLogo_InitialPaletteLines $062CF8 */
/* @external TreasureLogo_FadeTargetPaletteLines $062D38 */
/* @external TreasureLogo_PaletteScaleUpdates $062CE2 */
/* @external TreasureLogo_PolygonStream_01 $062BA0 */
/* @external TreasureLogo_PolygonStream_02 $062BC6 */
/* @external TreasureLogo_PolygonStream_03 $062BEC */
/* @external TreasureLogo_PolygonStream_04 $062CB8 */
/* @external TreasureLogo_SubmitPlaneBuffer $06349A */
/* @external TreasureLogo_TransformRecordList $062DD4 */
/* END MODULE OWNERSHIP */
/*
 * Treasure startup scene.
 *
 * Load and expand the 3D emblem, fold two vertices, interpolate the projected
 * shape into a static sprite logo, then hold/fade to attract. Either player's
 * Start skips immediately to title; the destination scene owns runtime reset.
 */

    .section .rom.treasure_logo_state,"ax",@progbits

    .global TreasureLogo_DispatchPhase

    .extern TreasureLogo_Setup
    .extern TreasureLogo_BlendPaletteUpdates
    .extern TreasureLogo_BlendPaletteParameters
    .extern TreasureLogo_BlendPaletteLine
    .extern TreasureLogo_TransformRecordList
    .extern TreasureLogo_BuildRasterWorkLists
    .extern TreasureLogo_CopyRecordWords
    .extern TreasureLogo_LookupSineCosine
    .extern TreasureLogo_ClearPlaneBuffer
    .extern TreasureLogo_SubmitPlaneBuffer
    .extern TreasureLogo_BuildSpriteTable
    .extern TreasureLogo_InitialPaletteLines
    .extern TreasureLogo_FadeTargetPaletteLines
    .extern TreasureLogo_ModelVertices
    .extern TreasureLogo_PolygonStream_01
    .extern TreasureLogo_PolygonStream_02
    .extern TreasureLogo_PolygonStream_03
    .extern TreasureLogo_PaletteCycleParameters
    .extern TreasureLogo_InterpolationTargets
    .extern TreasureLogo_PolygonStream_04
    .extern TreasureLogo_PaletteScaleUpdates

#include "../../gnu/hardware/vdp.inc"
    .include "../../gnu/game_ram.inc"
    .include "../../gnu/hardware/input.inc"
    .include "../../gnu/game/treasure_logo.inc"

/* Unchecked even substate 0..C; Start is tested before setup/table lookup.
 * @trash D0-D7 A0-A6
 * @effect Setup resets scene/VDP and loads five tile streams. Active phases own
 *         Treasure work RAM, palette, plane/tile DMA queue and final SAT.
 *         Exits disable display updates and publish title or attract/substate 0.
 * @note SP balanced; setup's engine calls may force SR=$2300. Other phases
 *       retain upper SR with path-dependent CCR. The copied renderer modifies
 *       its own emit instruction; its computed paths remain a static-bound gap.
 */
TreasureLogo_DispatchPhase:
    move.b  Controller1_Pressed.w, d0
    or.b  Controller2_Pressed.w, d0
    btst  #PadButton_StartBit, d0
    bne.w  TreasureLogo_SkipToTitleMenu
    move.w  GameStateSubstate.w, d0
    lea.l  TreasureLogo_PhaseOffsets(pc, d0.w), a0
    adda.w  (a0), a0
    jmp  (a0)

TreasureLogo_PhaseOffsets:
/*
 * Each signed word is relative to its own address, not the table base.
 */
    .2byte  TreasureLogo_Setup - .               /* TreasureLogoPhase_Setup */
    .2byte  TreasureLogo_InitializeWorkState - . /* TreasureLogoPhase_InitializeWork */
    .2byte  TreasureLogo_Expand - .              /* TreasureLogoPhase_Expand */
    .2byte  TreasureLogo_Rotate - .              /* TreasureLogoPhase_Rotate */
    .2byte  TreasureLogo_FinalizeScene - .       /* TreasureLogoPhase_Finalize */
    .2byte  TreasureLogo_ContractToSprite - .     /* TreasureLogoPhase_Contract */
    .2byte  TreasureLogo_HoldAndExit - .          /* TreasureLogoPhase_Hold */

TreasureLogo_InitializeWorkState:
/*
 * Install the two record sources used by the renderer and seed six words
 * of phase state at $FFFF9200.
 */
    lea.l  TreasureLogo_ModelVertices(pc), a0
    move.l  a0, TreasureLogo_GeometrySource.w
    lea.l  TreasureLogo_PolygonStream_01(pc), a0
    move.l  a0, TreasureLogo_ActivePolygonStream.w
    lea.l  TreasureLogo_InitialWords(pc), a0
    lea.l  TreasureLogo_AngleXY.w, a1
    move.w  #0x5, d2
TreasureLogo_CopyInitialWordsLoop:
    move.w  (a0)+, (a1)+
    dbra  d2, TreasureLogo_CopyInitialWordsLoop
    addq.w  #0x2, GameStateSubstate.w
/*
 * Copy all 64 colors into the current palette buffer.
 */
    lea.l  CurrentPaletteBuffer.w, a0
    lea.l  TreasureLogo_InitialPaletteLines(pc), a1
    move.w  #0x1F, d2
TreasureLogo_CopyInitialPaletteLoop:
    move.l  (a1)+, (a0)+
    dbra  d2, TreasureLogo_CopyInitialPaletteLoop
    rts

TreasureLogo_InitialWords:
    .2byte  0x0100,0x0000 /* XY/YZ angles */
    .2byte  0x0000        /* seeded word; no maintained reader */
    .2byte  0x0000,0x0010,0x00F6 /* overlapping projection longs and depth */

TreasureLogo_Expand:
    subi.w  #0x10, TreasureLogo_AngleXY.w
    addq.w  #0x3, TreasureLogo_AngleYZ.w
    addi.w  #0x10, TreasureLogo_DepthBias.w
    cmpi.w  #0x2C0, TreasureLogo_DepthBias.w
    bcs.s  TreasureLogo_RenderCurrentFrame
    lea.l  TreasureLogo_PolygonStream_02(pc), a0
    move.l  a0, TreasureLogo_ActivePolygonStream.w
    cmpi.w  #0x340, TreasureLogo_DepthBias.w
    bcs.s  TreasureLogo_RenderCurrentFrame
    clr.w  TreasureLogo_FoldAngle.w
    lea.l  TreasureLogo_PolygonStream_03(pc), a0
    move.l  a0, TreasureLogo_ActivePolygonStream.w
/*
 * Copy 64 bytes: the count word, ten 6-byte vertices and the following word.
 * The same call enters Rotate, advancing AngleXY a second time.
 */
    lea.l  TreasureLogo_ModelVertices(pc), a0
    lea.l  TreasureLogo_SecondaryWork.w, a1
    move.l  a1, TreasureLogo_GeometrySource.w
    move.w  #0xF, d2
TreasureLogo_CopySecondaryRecordsLoop:
    move.l  (a0)+, (a1)+
    dbra  d2, TreasureLogo_CopySecondaryRecordsLoop
    addq.w  #0x2, GameStateSubstate.w
    bra.opt  TreasureLogo_Rotate
TreasureLogo_RenderCurrentFrame:
    bra.opt  TreasureLogo_RenderFrame

TreasureLogo_Rotate:
    subi.w  #0x10, TreasureLogo_AngleXY.w
    addi.w  #0xA, TreasureLogo_FoldAngle.w
    move.w  TreasureLogo_FoldAngle.w, d0
    jsr  TreasureLogo_LookupSineCosine.l
    asr.w  #0x8, d0
    addi.w  #0xFFC0, d0
    asr.w  #0x8, d1
    neg.w  d1
    addi.w  #0xFFC0, d1
    move.w  d1, TreasureLogo_FoldVertex9Z.w
    move.w  d0, TreasureLogo_FoldVertex8Y.w
    move.w  d1, TreasureLogo_FoldVertex8Z.w
    move.w  d0, TreasureLogo_FoldVertex9Y.w
    cmpi.w  #0x40, TreasureLogo_FoldAngle.w
    bcs.s  TreasureLogo_RenderFrame
    addq.w  #0x2, GameStateSubstate.w
    bra.opt  TreasureLogo_RenderFrame

TreasureLogo_FinalizeScene:
    subi.w  #0x10, TreasureLogo_AngleXY.w
    bsr.opt  TreasureLogo_RenderFrame
    bsr.opt  TreasureLogo_PrepareFinalScene
    addq.w  #0x2, GameStateSubstate.w
    rts

TreasureLogo_RenderFrame:
/*
 * Transform counted 6-byte vertices into 8-byte projected records, resolve
 * polygon offsets against those records, then queue plane and dynamic tiles.
 */
    bsr.w  TreasureLogo_ClearPlaneBuffer
    bsr.opt  TreasureLogo_UpdateCycledPalette
    movea.l  TreasureLogo_GeometrySource.w, a4
    lea.l  TreasureLogo_ProjectedVertices.w, a1
    bsr.w  TreasureLogo_TransformRecordList
    movea.l  TreasureLogo_ActivePolygonStream.w, a4
    lea.l  TreasureLogo_ProjectedVertices.w, a5
    bsr.w  TreasureLogo_BuildRasterWorkLists
    bra.w  TreasureLogo_SubmitPlaneBuffer
/* Eleven 8-byte angle/offset/target/source records; decrement-before-test,
 * not DBRA. Factors are masked to nine bits, not clamped to unity.
 */
TreasureLogo_UpdateCycledPalette:
    lea.l  CurrentPaletteBuffer.w, a2
    lea.l  TreasureLogo_PaletteCycleParameters(pc), a1
    move.w  TreasureLogo_AngleXY.w, d0
    addi.w  #0x200, d0
    move.w  d0, -(a7)
    move.w  #TreasureLogo_PaletteCycleCount, -(a7)
TreasureLogo_UpdateCycledPaletteLoop:
    move.w  0x2(a7), d0
    add.w  (a1)+, d0
    jsr  TreasureLogo_LookupSineCosine.l
    addi.w  #0x7FFF, d0
    lsr.w  #0x8, d0
    move.w  d0, d4
    addq.w  #0x6, d4
    andi.w  #0x1FF, d4
    bsr.w  TreasureLogo_BlendPaletteParameters
    subq.w  #0x1, (a7)
    bne.s  TreasureLogo_UpdateCycledPaletteLoop
    addq.w  #0x4, a7
    rts

TreasureLogo_PrepareFinalScene:
/*
 * Preserve ten projected records without a count header, append nine selected
 * records, and repurpose GeometrySource from vertices to the final polygons.
 */
    clr.w  TreasureLogo_InterpolationWeight.w
    lea.l  TreasureLogo_ProjectedVertices.w, a0
    lea.l  TreasureLogo_SecondaryWork.w, a3
    move.w  TreasureLogo_ProjectedCount.w, d3
    subq.w  #0x1, d3
TreasureLogo_CopyPreservedRecordsLoop:
    move.l  (a0)+, (a3)+
    move.l  (a0)+, (a3)+
    dbra  d3, TreasureLogo_CopyPreservedRecordsLoop
    lea.l  TreasureLogo_CopyOffsets(pc), a1
    lea.l  TreasureLogo_ProjectedVertices.w, a2
TreasureLogo_AppendSelectedRecordsLoop:
    move.w  (a1)+, d2
    bmi.s  TreasureLogo_FinishSelectedRecords
    addq.w  #0x1, TreasureLogo_ProjectedCount.w
    lea.l  (a2, d2.w), a0
    move.l  (a0)+, (a3)+
    move.l  (a0)+, (a3)+
    bra.s  TreasureLogo_AppendSelectedRecordsLoop
TreasureLogo_FinishSelectedRecords:
    lea.l  TreasureLogo_PolygonStream_04(pc), a0
    move.l  a0, TreasureLogo_GeometrySource.w
/*
 * Seed palette line 0's target colors from its current colors.
 */
    lea.l  CurrentPaletteBuffer.w, a0
    lea.l  TargetPaletteBuffer.w, a1
    move.w  #0x7, d2
TreasureLogo_CopyPaletteLine0Loop:
    move.l  (a0)+, (a1)+
    dbra  d2, TreasureLogo_CopyPaletteLine0Loop
    rts

TreasureLogo_CopyOffsets:
    .2byte  0x0000,0x0020,0x0008,0x0020,0x0028,0x0008,0x0008,0x0028
    .2byte  0x0018,0xFFFF

TreasureLogo_ContractToSprite:
    addi.w  #0x300, TreasureLogo_InterpolationWeight.w
    cmpi.w  #TreasureLogo_InterpolationOne, TreasureLogo_InterpolationWeight.w
    bls.s  TreasureLogo_ContractToSprite_RenderFrame
    move.w  #TreasureLogo_InterpolationOne, TreasureLogo_InterpolationWeight.w
    addq.w  #0x2, GameStateSubstate.w
    clr.w  TreasureLogo_HoldCounter.w
    bsr.w  TreasureLogo_ClearPlaneBuffer
    bsr.w  TreasureLogo_SubmitPlaneBuffer
    bsr.w  TreasureLogo_BuildSpriteTable
    bra.opt  TreasureLogo_HoldAndExit
TreasureLogo_ContractToSprite_RenderFrame:
    bsr.w  TreasureLogo_ClearPlaneBuffer
    lea.l  TreasureLogo_SecondaryWork.w, a2
    lea.l  TreasureLogo_InterpolationTargets(pc), a3
    lea.l  TreasureLogo_ProjectedVertices.w, a5
    move.w  TreasureLogo_InterpolationWeight.w, d5
    bsr.w  TreasureLogo_CopyRecordWords
    movea.l  TreasureLogo_GeometrySource.w, a4
    lea.l  TreasureLogo_ProjectedVertices.w, a5
    bsr.w  TreasureLogo_BuildRasterWorkLists
    move.b  TreasureLogo_InterpolationWeight.w, d4
    asl.w  #0x2, d4
    lea.l  CurrentPaletteBuffer.w, a2
    lea.l  TreasureLogo_PaletteScaleUpdates(pc), a1
    lea.l  TargetPaletteBuffer.w, a3
    jsr  TreasureLogo_BlendPaletteUpdates.l
    bra.w  TreasureLogo_SubmitPlaneBuffer

TreasureLogo_HoldAndExit:
    tst.w  PaletteTransitionStep.w
    bne.opt  TreasureLogo_HoldAndExit_UpdatePalette
    tst.w  PaletteTransitionLevel.w
    bne.opt  TreasureLogo_ContinueToAttractDemo
    addq.w  #0x1, TreasureLogo_HoldCounter.w
    cmpi.w  #TreasureLogo_HoldLimit, TreasureLogo_HoldCounter.w
    bne.opt  TreasureLogo_HoldAndExit_UpdatePalette
    move.w  #0x100, PaletteTransitionStep.w
    clr.w  PaletteTransitionLevel.w
TreasureLogo_HoldAndExit_UpdatePalette:
    move.w  TreasureLogo_HoldCounter.w, d4
    asl.w  #0x3, d4
    cmpi.w  #0x100, d4
    bcs.s  TreasureLogo_HoldAndExit_BlendPalette
    move.w  #0x100, d4
TreasureLogo_HoldAndExit_BlendPalette:
    move.w  #0x804, d3
    lea.l  TreasureLogo_FadeTargetPaletteLines(pc), a1
    lea.l  CurrentPaletteBuffer+2*0x20.w, a2
    bsr.w  TreasureLogo_BlendPaletteLine
    move.w  #0xAE, d3
    lea.l  CurrentPaletteBuffer+3*0x20.w, a2
    bsr.w  TreasureLogo_BlendPaletteLine
    rts

TreasureLogo_SkipToTitleMenu:
    bclr  #VDP_Mode2_DisplayEnabledBit, VdpRegisterCache_Mode2Value.w
    clr.b  DisplayUpdatesEnabled.w
    move.w  #GameState_TitleMenu, GameStateTableOffset.w
    clr.w  GameStateSubstate.w
    rts

TreasureLogo_ContinueToAttractDemo:
    bclr  #VDP_Mode2_DisplayEnabledBit, VdpRegisterCache_Mode2Value.w
    clr.b  DisplayUpdatesEnabled.w
    move.w  #GameState_AttractDemo, GameStateTableOffset.w
    clr.w  GameStateSubstate.w
    rts
