/* Flying Battleship views of reused scene scratch; not global camera state. */

    .ifndef GUNSTAR_GNU_STAGES_FLYING_BATTLESHIP_INC
    .set GUNSTAR_GNU_STAGES_FLYING_BATTLESHIP_INC,1

    /* A980 is a phase union, including two independently latched bytes. */
    .equ FlyingBattleship_PhaseCountdown, -0x5680
    .equ FlyingBattleship_OpeningScrollStopY, -0x5680
    .equ FlyingBattleship_Player1LowerAreaLatched, -0x5680
    .equ FlyingBattleship_Player2LowerAreaLatched, -0x567F
    .equ FlyingBattleship_OrangeDefeatReady, -0x5680
    .equ FlyingBattleship_ShakeLevelX, -0x5678
    .equ FlyingBattleship_ShakeLevelY, -0x5676
    .equ FlyingBattleship_InnerVelocityDirection, -0x5674
    .equ FlyingBattleship_UseShortForegroundRows, -0x5672
    .equ FlyingBattleship_OpeningOuterScrollY, -0x566C
    .equ FlyingBattleship_OpeningOuterScrollYFraction, -0x566A
    .equ FlyingBattleship_OpeningOuterVelocityY, -0x5664
    .equ FlyingBattleship_OpeningInnerScrollY, -0x565C
    .equ FlyingBattleship_OpeningInnerVelocityY, -0x5654
    .equ FlyingBattleship_InnerVelocityCenterY, -0x5650
    .equ FlyingBattleship_OuterDecelerationY, -0x564C
    .equ FlyingBattleship_LastOpeningTileRow, -0x5648
    /* Primary/finale writes nonzero; secondary consumes and clears it. */
    .equ FlyingBattleship_PlaneBTransitionLatch, -0x5640
    .equ FlyingBattleship_FinalePlaneBMotionX, -0x5630
    .equ FlyingBattleship_FinalePlaneBMotionY, -0x562C
    /* 16.16 parallax positions; band 0 is fixed, bands 1..3 integrate. */
    .equ FlyingBattleship_Band0ScrollX, -0x5620
    .equ FlyingBattleship_Band1ScrollX, -0x561C
    .equ FlyingBattleship_Band2ScrollX, -0x5618
    .equ FlyingBattleship_Band3ScrollX, -0x5614

    /* First interleaved HScroll pair in the fixed DMA staging buffer. */
    .equ FlyingBattleship_PlaneAHScrollSample, -0x1C00
    .equ FlyingBattleship_PlaneBHScrollSample, -0x1BFE
    /* Auxiliary/finale signal; nonnegative starts scene-record exits. */
    .equ FlyingBattleship_SceneRecordExitCountdown, -0x7F74

    .endif
