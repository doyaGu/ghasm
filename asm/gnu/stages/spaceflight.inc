/* Spaceflight's views of reused scene scratch; valid after shared stage reset. */

    .ifndef GUNSTAR_GNU_STAGES_SPACEFLIGHT_INC
    .set GUNSTAR_GNU_STAGES_SPACEFLIGHT_INC,1

    .equ Spaceflight_PhaseStride, 4
    /* Fixed C980 selector $0440; alternate/ground constructors clear phase
     * only. Q16.16 lower-band drift survives its local initialization. */
    .equ PlaneBScrollController_LineScrollPhase, recState
    .equ PlaneBScrollController_ShakeTimer, 0x48
    .equ PlaneBScrollController_ScrollPass, 0x4A
    .equ PlaneBScrollController_WaveVelocity, 0x4C
    .equ PlaneBScrollController_WaveOffset, 0x54
    .equ PlaneBScrollController_LowerBandDrift, 0x58
    .equ PlaneBScrollController_MeleeGrabEnemySpawnCooldown, 0x5C
    .equ PlaneBScrollController_ItemBugSpawnPhase, 0x5E
    .equ PlaneBScrollController_PhaseInitialize, 0x00
    .equ PlaneBScrollController_PhaseDescend, 0x04
    .equ PlaneBScrollController_PhaseReverseVertical, 0x08
    .equ PlaneBScrollController_PhaseHorizontalTravel, 0x0C
    .equ PlaneBScrollController_PhaseSettle, 0x10
    .equ PlaneBScrollController_PhaseRelaxWave, 0x14
    .equ PlaneBScrollController_PhaseMaintain, 0x18
    /* Controller-owned views of shared scratch; not arena trail history.
     * End is the nominal loop comparison, not a per-write clamp. */
    .equ Spaceflight_PlaneBTileCommandWork, -0x7000
    .equ Spaceflight_PlaneBWaveFirstWord, HScrollDefaultBuffer+31*4+2
    .equ Spaceflight_PlaneBWaveEndWord, HScrollDefaultBuffer+161*4+2

    /* C980 timeline view, valid only while selector $0444 owns this slot. */
    .equ SceneEventTimelineController_LifecyclePhase, 0x04
    /* Cleared with the script cursor; this selector never reads +$48. */
    .equ SceneEventTimelineController_PhaseWork, 0x48
    .equ SceneEventTimelineController_EventScriptCursor, 0x4A
    .equ SceneEventTimelineController_PatternTileAttributes, 0x5C
    .equ SceneEventTimelineController_PhaseAfterOrbitingEncounter, 0x3C
    .equ Spaceflight_TimelinePhase, FixedRecordC980+SceneEventTimelineController_LifecyclePhase
    /* RadialProjectile and TimedReleaseProjectile copy this pulse word; the
     * final scene's +$5C flag/mask view overlaps it. The retype retains this
     * word; formation phase zero clears it on the next dispatch, even while
     * waiting for command/banner gates. Children do not validate the selector.
     */
    .equ Spaceflight_TimelinePatternTileAttributes, FixedRecordC980+SceneEventTimelineController_PatternTileAttributes
    /* Assembly-native camera/event rows, not banner or resource commands. */
    .equ SceneEventRecord_ThresholdX, 0
    .equ SceneEventRecord_HandlerOffset, 2
    .equ SceneEventRecord_Size, 4
    /* Byte offsets into the 51-longword event table. Scripts select births,
     * not child lifecycle phases. $50/$54/$5C have no authored script row.
     */
    .equ SpaceflightEvent_NoOp, 0x00
    .equ SpaceflightEvent_AimedLower, 0x04
    .equ SpaceflightEvent_AimedOuterPair, 0x08
    .equ SpaceflightEvent_OpeningBanner, 0x0C
    .equ SpaceflightEvent_OrbitingCenter, 0x10
    .equ SpaceflightEvent_OrbitingPair, 0x14
    .equ SpaceflightEvent_AimedUpper, 0x18
    .equ SpaceflightEvent_AimedMiddlePair, 0x1C
    .equ SpaceflightEvent_NonEasySatellite, 0x20
    .equ SpaceflightEvent_Satellite, 0x24
    .equ SpaceflightEvent_OrbitingEncounter, 0x28
    .equ SpaceflightEvent_TimedBurstRight, 0x2C
    .equ SpaceflightEvent_LifetimeAimedPair, 0x30
    .equ SpaceflightEvent_BurstPairShort, 0x34
    .equ SpaceflightEvent_BurstPairMedium, 0x38
    .equ SpaceflightEvent_FormationLeftColumn, 0x3C
    .equ SpaceflightEvent_FormationCenterColumn, 0x40
    .equ SpaceflightEvent_FormationRightColumn, 0x44
    .equ SpaceflightEvent_FormationShortColumn, 0x48
    .equ SpaceflightEvent_FormationTargetedRing, 0x4C
    .equ SpaceflightEvent_FormationRandomRing, 0x50
    .equ SpaceflightEvent_FormationFixedRing, 0x54
    .equ SpaceflightEvent_PeriodicLinkedLong, 0x58
    .equ SpaceflightEvent_ArenaWithLinkedChildren, 0x5C
    .equ SpaceflightEvent_TrailHistory, 0x60
    .equ SpaceflightEvent_BurstPairLong, 0x64
    .equ SpaceflightEvent_ArenaRight, 0x68
    .equ SpaceflightEvent_NonEasyArenaLeft, 0x6C
    .equ SpaceflightEvent_LaterBanner, 0x70
    .equ SpaceflightEvent_PeriodicLinkedShort, 0x74
    .equ SpaceflightEvent_TimedBurstLeftWithChild, 0x78
    .equ SpaceflightEvent_DifficultyProjectiles, 0x7C
    .equ SpaceflightEvent_AlternatingProjectiles, 0x80
    .equ SpaceflightEvent_WanderingParticle, 0x84
    .equ SpaceflightEvent_ArenaLower, 0x88
    .equ SpaceflightEvent_ArenaUpper, 0x8C
    .equ SpaceflightEvent_FormationTimedSide, 0x90
    .equ SpaceflightEvent_ArenaSequence, 0x94
    .equ SpaceflightEvent_FixedExtendedBurstPair, 0x98
    .equ SpaceflightEvent_LifetimeSixteenShot, 0x9C
    .equ SpaceflightEvent_BurstPairSingle, 0xA0
    .equ SpaceflightEvent_LifetimeAimedUpper, 0xA4
    .equ SpaceflightEvent_LifetimeAimedLower, 0xA8
    .equ SpaceflightEvent_LifetimeAimedCenter, 0xAC
    .equ SpaceflightEvent_LifetimeEightShotUpper, 0xB0
    .equ SpaceflightEvent_LifetimeEightShotLower, 0xB4
    .equ SpaceflightEvent_RetireSceneRecords, 0xB8
    .equ SpaceflightEvent_FormationTimedSideAlternate, 0xBC
    .equ SpaceflightEvent_ArenaRightAlternate, 0xC0
    .equ SpaceflightEvent_LinkedBodyPhase34, 0xC4
    .equ SpaceflightEvent_LinkedBodyPhase3C, 0xC8
    .equ Spaceflight_PrimaryPhase_AlignGroundCamera, 0x34
    .equ Spaceflight_SecondaryPhase_AwaitLateBackground, 0x10

    /* Secondary banded completion publishes the opening flight start. */
    .equ Spaceflight_FlightStartLatch, -0x5680
    .equ Spaceflight_VerticalTrackingDirection, -0x5672
    .equ Spaceflight_VerticalTargetY, -0x566C
    .equ Spaceflight_VerticalTargetVelocityY, -0x565C
    /* Primary loaders assert; secondary $0C clears, $10 leaves it set. */
    .equ Spaceflight_PlaneBTransitionLatch, -0x5640
    /* Initial delay, then flat/banded ramp count; all views are signed words. */
    .equ Spaceflight_LineScrollCounter, -0x5632
    /* Rows 24..223, Plane B half of the shared interleaved HScroll buffer. */
    .equ Spaceflight_LineScrollPlaneBWords, HScrollDefaultBuffer+0x62

    .endif
