/* Stage 5-owned views of scratch RAM and buffers. */

    .ifndef GUNSTAR_GNU_STAGES_STAGE_5_INC
    .set GUNSTAR_GNU_STAGES_STAGE_5_INC,1

    .equ Stage5_PhaseStep, 4
    .equ Stage5_PrimaryPhase_Opening, 0x00
    .equ Stage5_SecondaryPhase_Opening, 0x00
    .equ Stage5_PrimaryPhase_CommandWait, 0x2C
    .equ Stage5_PrimaryPhase_FinalEntry, 0x38
    .equ Stage5_PrimaryPhase_FinalSignals, 0x3C
    .equ Stage5_PrimaryPhase_VerticalMidpoint, 0x40
    .equ Stage5_PrimaryPhase_VerticalClear, 0x44
    .equ Stage5_PrimaryPhase_ClearHold, 0x48
    .equ Stage5_SecondaryPhase_TriggerWait, 0x08
    .equ Stage5_SecondaryPhase_VerticalRun, 0x0C
    .equ Stage5_SecondaryPhase_VerticalHold, 0x10
    .equ Stage5_SecondaryPhase_ReservedHold, 0x14
    .equ Stage5_ScaleLow, 0x0800
    .equ Stage5_ScaleHigh, 0x1000
    .equ Stage5_ScaleAlternate, 0x0400
    .equ Stage5_ScaleStep, 0x0040
    .equ Stage5_PlayerFollowOriginX, 0x120
    .equ Stage5_PlaneBWrapMask, 0x01FFFFFF
    .equ Stage5_PlaneBWrapCrossingBit, 25
    .equ Stage5_PlaneBMapBoundaryMask, 0xFE000000
    .equ Stage5_ParallaxAlignmentGate, 0x14000000
    .equ Stage5_PulseDarkColor1, 0x0AEE
    .equ Stage5_PulseDarkColor2, 0x04CE
    .equ Stage5_PulseDarkColor3, 0x02AE
    .equ Stage5_PulseBrightColor1, 0x0EEE
    .equ Stage5_PulseBrightColor2, 0x04EE
    .equ Stage5_PulseBrightColor3, 0x02CE
    .equ Stage5_VerticalSoundTicks, 0x0200
    .equ Stage5_VerticalSoundPeriodMask, 7

    /* WORD signed-MULS scale; ramp bounds themselves compare unsigned. */
    .equ Stage5_MapScrollVelocityScale, AuxiliaryObjectRecord+0x18E
    /* Full 16.16 accumulator, sampled before each local integration. */
    .equ Stage5_LowerBandScrollX, AuxiliaryObjectRecord+0x190
    /* Separate WORD latches: secondary publishes ready, primary triggers. */
    .equ Stage5_FinalAreaBackgroundReady, AuxiliaryObjectRecord+0x180
    .equ Stage5_FinalAreaParallaxTrigger, AuxiliaryObjectRecord+0x1C0
    .equ Stage5_VerticalSectionSoundTimer, AuxiliaryObjectRecord+0x1CC

    .equ Stage5_AlternateAreaCollisionRows, SceneMap_CollisionAttributes+0x0150

    .equ Stage5_HScrollPlaneA, HScrollDefaultBuffer
    .equ Stage5_HScrollPlaneB, Stage5_HScrollPlaneA+2

    .equ Stage5_PulsePaletteColor1, CurrentPaletteBuffer+0x22
    .equ Stage5_PulsePaletteColor2, CurrentPaletteBuffer+0x24
    .equ Stage5_PulsePaletteColor3, CurrentPaletteBuffer+0x26

    .equ Stage5_CameraX_InitialRateGate, 0x04C00000
    .equ Stage5_CameraX_FirstEventGate, 0x07580000
    .equ Stage5_CameraX_SecondRateGate, 0x09800000
    .equ Stage5_CameraX_SecondEventGate, 0x0B840000
    .equ Stage5_CameraX_ThirdRateGate, 0x0C400000
    .equ Stage5_CameraX_ThirdEventGate, 0x10000000
    .equ Stage5_CameraX_AreaTransitionGate, 0x11000000
    .equ Stage5_CameraX_AlternateAreaEntry, 0x15000000
    .equ Stage5_CameraX_AlternateAreaEventGate, 0x17800000
    .equ Stage5_CameraX_FinalAreaEntry, 0x18000000
    .equ Stage5_CameraY_VerticalMidpoint, 0x02000000
    .equ Stage5_CameraY_StageClearGate, 0x03600000

    .equ Stage5_PlaneBHorizontalGate, 0x02000000
    .equ Stage5_PlaneBVerticalGate, 0x01000000

    .endif
