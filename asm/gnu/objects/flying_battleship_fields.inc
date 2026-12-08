/* Fields shared by Flying Battleship constructors and their record owners. */

    .ifndef GUNSTAR_GNU_FLYING_BATTLESHIP_FIELDS_INC
    .set GUNSTAR_GNU_FLYING_BATTLESHIP_FIELDS_INC,1

    .equ FlyingBattleshipAuxiliaryController_SequencePhase, 0x04
    .equ FlyingBattleshipAuxiliaryController_PhaseTimer, 0x48
    .equ FlyingBattleshipAuxiliaryController_LaterCompanionSpawnCountdown, 0x56
    /* Option 0 selects parent-follow; option 8 selects the placed reveal. */
    .equ FlyingBattleshipBoardingEnemy_PlacementOption, 0x06
    .equ FlyingBattleshipBoardingEnemy_ParentRecord, 0x5C
    .equ FlyingBattleshipLaterPhaseCompanion_ReleasePhaseTableOffset, 0x48
    /* Finale constructs four fixed slots with option byte offsets 0/2/4/6. */
    .equ SceneScrollAnchor_LifecyclePhase, 0x04
    .equ SceneScrollAnchor_PlacementOption, 0x06
    /* Finale controller and its deferred D400 effects share these scene views.
     * Offset/delta fields are 16.16 LONGs; effects sample offset integer WORDs.
     * +$50 is the fixed A800 controller's phase-dependent progress/timer view. */
    .equ FlyingBattleshipFinale_SceneOffsetY, SceneWorkspace8000+0x1800
    .equ FlyingBattleshipFinale_SceneOffsetX, SceneWorkspace8000+0x1804
    .equ FlyingBattleshipFinale_SceneDeltaX, SceneWorkspace8000+0x1834
    .equ FlyingBattleshipFinale_SceneDeltaY, SceneWorkspace8000+0x1838
    .equ FlyingBattleshipFinale_ProjectionMode, SceneWorkspace8000+0x183C
    .equ FlyingBattleshipFinale_RetireProgress, 0x50
    .equ FlyingBattleshipFinale_RadialBirthRadius, AuxiliaryObjectRecord+FlyingBattleshipFinale_RetireProgress
    /* Word countdown becomes AppearanceRecord_ScriptCursor on map impact. */
    .equ FlyingBattleshipAuxiliaryCollisionEffect_ImpactLifetime, 0x48

    .endif
