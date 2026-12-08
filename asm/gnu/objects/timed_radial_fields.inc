/* Arc, radius, polar and trail record views; selectors $054C..$0560. */
    .ifndef GUNSTAR_GNU_OBJECT_TIMED_RADIAL_FIELDS_INC
    .set GUNSTAR_GNU_OBJECT_TIMED_RADIAL_FIELDS_INC,1

    .equ TimedRadialSpawnController_ArcEmitter_LifecyclePhase, 0x04
    .equ TimedRadialSpawnController_ArcEmitter_Phase_Initialize, 0x00
    .equ TimedRadialSpawnController_ArcEmitter_Phase_Orbit, 0x04
    .equ TimedRadialSpawnController_ArcEmitter_PolarAngle, 0x48
    /* Memory BTST reads this high byte: bit 0 is word bit 8 (half turn). */
    .equ TimedRadialSpawnController_ArcEmitter_AngleHighByte, 0x48
    .equ TimedRadialSpawnController_ArcEmitter_ArcRadius, 0x4A
    /* Initialise only +$4C.w; orbit adds +$4C.l with retained +$4E fraction. */
    .equ TimedRadialSpawnController_ArcEmitter_ArcCenterXInteger, 0x4C
    .equ TimedRadialSpawnController_ArcEmitter_ArcCenterXFixed, 0x4C
    .equ ExpandingRadialEffect_LifecyclePhase, 0x04
    .equ ExpandingRadialEffect_Phase_Initialize, 0x00
    .equ ExpandingRadialEffect_Phase_ExpandRadius, 0x04
    .equ ExpandingRadialEffect_TileAttributeStyleBits, 0x48
    .equ ExpandingRadialEffect_Radius, 0x4A
    .equ ShrinkingRadialEffect_LifecyclePhase, 0x04
    .equ ShrinkingRadialEffect_Phase_Initialize, 0x00
    .equ ShrinkingRadialEffect_Phase_ShrinkRadius, 0x04
    .equ ShrinkingRadialEffect_TileAttributeStyleBits, 0x48
    .equ ShrinkingRadialEffect_Radius, 0x4A
    .equ PolarEmitter_LifecyclePhase, 0x04
    .equ PolarEmitter_Phase_Initialize, 0x00
    .equ PolarEmitter_Phase_AdvancePositiveAngle, 0x04
    .equ PolarEmitter_Phase_AdvanceNegativeAngle, 0x08
    .equ PolarEmitter_Phase_DescendAndSplit, 0x0C
    .equ PolarEmitter_PolarAngle, 0x48
    .equ PolarEmitter_AngleHighByte, 0x48
    .equ PolarEmitter_MotionTimer, 0x4A
    .equ PolarEmitter_RenderPriority, 0x20
    .equ FallingTrail_DirectionFlag, 0x48
    .equ TimedRadialSpawnController_LifecyclePhase, 0x04
    .equ TimedRadialSpawnController_Phase_FirstFiveRecordBatch, 0x00
    .equ TimedRadialSpawnController_Phase_SecondFourRecordBatch, 0x04
    .equ TimedRadialSpawnController_Phase_ThirdFiveRecordBatch, 0x08
    .equ TimedRadialSpawnController_Phase_FourthFourRecordBatch, 0x0C
    .equ TimedRadialSpawnController_Phase_FinalFiveRecordBatch, 0x10
    .equ TimedRadialSpawnController_BatchTimer, 0x48

    .endif
