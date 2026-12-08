/* Final Stage's views of scene scratch and its relative-word phase table. */
    .ifndef GUNSTAR_GNU_STAGES_FINAL_STAGE_INC
    .set GUNSTAR_GNU_STAGES_FINAL_STAGE_INC,1

    .equ FinalStage_PrimaryPhaseStride, 0x04
    .equ FinalStage_PrimaryPhaseCount, 19
    .equ FinalStage_PrimaryPhase_TransitionToArena, 0x40
    .equ FinalStage_PrimaryPhase_MaintainArenaHorizon, 0x44
    .equ FinalStage_PrimaryPhase_ArenaGameplay, 0x48
    /* The intro writes/reads this as Q16.16 camera drift. Other scene owners
     * reuse the same storage; it is not a permanent vertical coordinate. */
    .equ FinalStage_IntroVerticalDrift, -0x566C
    /* Spaceflight owns the flat/banded ramp counter passed to the shared
     * routines in this module; negative counts are outside that caller domain. */
    .equ FinalStage_LineScrollCounter, -0x5632
    .equ FinalStage_LineScrollPlaneBWords, HScrollDefaultBuffer+0x62
    .equ FinalStage_FixedControllerPhase, FixedRecordC980+0x04
    /* Inter-encounter scene actors: four consecutive $60-byte slots, one fixed
     * encounter slot, and a passive companion driven through other records. */
    .equ FinalStageSceneRecords_ActorCount, 4
    .equ FinalStageSceneRecords_Actor0, FixedRecordC9E0
    .equ FinalStageSceneRecords_Actor1, FixedRecordC9E0+ObjectRecordSize
    .equ FinalStageSceneRecords_Actor2, FixedRecordC9E0+ObjectRecordSize*2
    .equ FinalStageSceneRecords_Actor3, FixedRecordC9E0+ObjectRecordSize*3
    .equ FinalStageSceneRecords_Encounter, FixedRecordC9E0+ObjectRecordSize*4
    .equ FinalStageSceneRecords_RetirementSuffix, FixedRecordC9E0+ObjectRecordSize*5
    .equ FinalStageSceneRecords_Companion, ObjectPoolDE80Start
    .equ FinalStageSceneRecords_BackdropContact, ObjectPoolDE80Start+0x120
    .equ FinalStageSceneRecords_PlaneBVScrollSample, VScrollDefaultBuffer+0x02
    /* Scene-local resampling buffers; lifetimes end after widths 31..16. */
    .equ FinalStageEncounterSequence_FontSource, SceneWorkspace8000+0x1000
    .equ FinalStageEncounterSequence_FontDescriptor, SceneWorkspace8000+0x1200
    .equ FinalStageEncounterSequence_FinalMetatileA, SceneMap_ForegroundMetatileDefinitions+0x18E0
    .equ FinalStageEncounterSequence_FinalMetatileB, SceneMap_ForegroundMetatileDefinitions+0x1920
    .equ FinalStageEncounterSequence_FinalMetatileC, SceneMap_ForegroundMetatileDefinitions+0x19A0
    /* Six contiguous 32-byte native metatiles in each default-loader window. */
    .equ FinalStage_IntroBackgroundPatchA, SceneMap_BackgroundMetatileDefinitions+0xA00
    .equ FinalStage_IntroBackgroundPatchB, SceneMap_BackgroundMetatileDefinitions+0x580
    .equ FinalStage_IntroForegroundPatchA, SceneMap_ForegroundMetatileDefinitions+0x13C0
    .equ FinalStage_IntroForegroundPatchB, SceneMap_ForegroundMetatileDefinitions+0x1760
    .equ FinalStage_HorizonCurrentColor3C, CurrentPaletteBuffer+0x3C
    .equ FinalStage_HorizonTargetColor3C, TargetPaletteBuffer+0x3C
    .equ FinalStage_HorizonCurrentColor3E, CurrentPaletteBuffer+0x3E
    .equ FinalStage_HorizonTargetColor3E, TargetPaletteBuffer+0x3E

    .endif
