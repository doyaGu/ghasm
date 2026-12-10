/* MODULE OWNERSHIP */
/* @module spaceflight_scene_event_timeline $048D3C $0497C2 */
/* @region m68k_code scene_event_timeline_controller_update $048D3C $048D52 */
/* @region pointer_table scene_event_timeline_controller_phase_dispatch $048D52 $048DA2 */
/* @region m68k_code scene_event_timeline_controller_phase00 $048DA2 $048FBA */
/* @region structured_data scene_event_timeline_controller_pulse_palette_words $048FBA $048FEA */
/* @region m68k_code scene_event_timeline_controller_pulse_two_runs $048FEA $04904C */
/* @region structured_data scene_event_timeline_controller_pulse_palette_run_pair $04904C $04905C */
/* @region m68k_code scene_event_timeline_controller_pulse_pattern_from_frame $04905C $049074 */
/* @region structured_data scene_event_timeline_controller_pulse_pattern_words $049074 $04907C */
/* @region m68k_code scene_event_timeline_controller_run_event_script_forward $04907C $0490B8 */
/* @region pointer_table scene_event_timeline_controller_event_handler_table $0490B8 $049184 */
/* @region structured_data scene_event_timeline_controller_event_script $049184 $0492EC */
/* @region m68k_code scene_event_timeline_controller_eventb8 $0492EC $049556 */
/* @region structured_data spaceflight_arena_right_spawn $049556 $04955E */
/* @region m68k_code scene_event_timeline_controller_event6c $04955E $049570 */
/* @region structured_data spaceflight_arena_left_spawn $049570 $049578 */
/* @region m68k_code scene_event_timeline_controller_event88 $049578 $049582 */
/* @region structured_data spaceflight_arena_lower_spawn_record $049582 $04958A */
/* @region m68k_code scene_event_timeline_controller_event8c $04958A $049594 */
/* @region structured_data spaceflight_arena_upper_spawn_record $049594 $04959C */
/* @region m68k_code scene_event_timeline_controller_eventc0 $04959C $0495A6 */
/* @region structured_data spaceflight_arena_right_alternate_spawn_record $0495A6 $0495AE */
/* @region m68k_code scene_event_timeline_controller_event30 $0495AE $0495E8 */
/* @region structured_data spaceflight_aimed_left_spawns $0495E8 $0495F8 */
/* @region m68k_code scene_event_timeline_controller_event9c $0495F8 $04961A */
/* @region structured_data spaceflight_lifetime_aimed_center_spawn_record $04961A $049622 */
/* @region m68k_code scene_event_timeline_controller_eventa4 $049622 $049640 */
/* @region structured_data spaceflight_lifetime_aimed_upper_spawn_record $049640 $049648 */
/* @region m68k_code scene_event_timeline_controller_eventa8 $049648 $049652 */
/* @region structured_data spaceflight_lifetime_aimed_lower_spawn_record $049652 $04965A */
/* @region m68k_code scene_event_timeline_controller_eventac $04965A $049682 */
/* @region structured_data spaceflight_lifetime_eight_shot_upper_spawn_record $049682 $04968A */
/* @region m68k_code scene_event_timeline_controller_eventb4 $04968A $049694 */
/* @region structured_data spaceflight_lifetime_eight_shot_lower_spawn_record $049694 $04969C */
/* @region m68k_code scene_event_timeline_spawn_ops $04969C $0497C2 */
/* @external BannerMessageList_SpaceflightEntry $039ACC */
/* @external BannerMessageList_SpaceflightOpeningEvents $039ABC */
/* @external BannerMessageList_SpaceflightEvent0C $039A98 */
/* @external BannerMessageList_SpaceflightEvent70 $039AA4 */
/* @external FindFreeRecord_D400 $055FC0 */
/* @external PlacementSpawnCycleController_FindFreeRecord $032282 */
/* @external OrbitingBank_AllocateFromFixedPool $04BF98 */
/* @external Palette_LoadPrimaryTripleFromOffsetD0 $02A132 */
/* @external RetireNonmatchingRecordsInAllPools $02A0E0 */
/* END MODULE OWNERSHIP */
/*
 * Spaceflight's fixed C980 timeline: stage/banner gates, camera-threshold event
 * scripts and partial child births. Child owners handle movement/combat/retirement.
 * Final conversion hands the same record to AngleFollowFormationScene.
 * Palette-pulse entries are shared with that successor and do not depend on
 * the current C980 selector. Native scripts, spawn rows and palette inputs stay
 * beside their readers; this is not a Dice Palace encounter.
 */

    .section .rom.spaceflight_scene_event_timeline,"ax",@progbits

    .global SceneEventTimelineController_Update
    .global SceneEventTimelineController_SpawnFromRecordCB00
    .global SceneEventTimelineController_PulsePaletteFromFrame
    .global SceneEventTimelineController_PulseTwoRunsFromFrame

    .extern BannerMessageList_SpaceflightEntry
    .extern BannerMessageList_SpaceflightOpeningEvents
    .extern BannerMessageList_SpaceflightEvent0C
    .extern BannerMessageList_SpaceflightEvent70
    .extern FindFreeRecord_D400
    .extern PlacementSpawnCycleController_FindFreeRecord
    .extern OrbitingBank_AllocateFromFixedPool
    .extern Palette_LoadPrimaryTripleFromOffsetD0
    .extern RetireNonmatchingRecordsInAllPools

    .include "../../gnu/shared_routines.inc"
    .include "../../gnu/hardware/vdp.inc"
    .include "../../gnu/game_ram.inc"
    .include "../../gnu/objects/record_fields.inc"
    .include "../../gnu/objects/render_fields.inc"
    .include "../../gnu/objects/collision_fields.inc"
    .include "../../gnu/objects/selectors.inc"
    .include "../../gnu/stages/spaceflight.inc"
    .include "../../gnu/objects/arena_pattern_sequence_fields.inc"
    .include "../../gnu/objects/linked_attack_body_fields.inc"
    .include "../../gnu/objects/scene_projectile_fields.inc"
    .include "../../gnu/objects/arena_orbit_fields.inc"
    .include "../../gnu/objects/countdown_fields.inc"
    .include "../../gnu/objects/trail_history_fields.inc"
    .include "../../gnu/banner_modes.inc"

    /* Shared palette destinations; BannerWorkMode overlays scene scratch.
     * SpawnInitialPhase is the child constructor word at +$06, not phase +$04. */
    .equ Timeline_CurrentRampColor, CurrentPaletteBuffer+0x2A
    .equ SceneEventTimelineController_TargetRampColor, TargetPaletteBuffer+0x2A
    .equ SceneEventTimelineController_TargetRunColors, TargetPaletteBuffer+0x22
    .equ Timeline_TargetPairColors, TargetPaletteBuffer+0x02
    .equ Timeline_TargetPairTail, TargetPaletteBuffer+0x06
    .equ Timeline_TargetExtraColor, TargetPaletteBuffer+0x08
    .equ SceneEventTimelineController_BannerWorkMode, -0x7F76
    .equ Timeline_SpawnInitPhase, 0x06

/*
 * @input A5.l C980 timeline record, phase $00..$4C in steps of 4; script
 * cursor addresses an existing row for each active script. Spaceflight's
 * default constructor writes selector/phase only; other record fields remain.
 * @trash A0 A1 A4 D0 D1 D3 D4 D5 D6 D7
 * @effect pulse both palette buffers and +$5C before every phase, including
 * waits and handoff. Coordinate stage gates, banners and one event per call;
 * events partially construct/retire records in shared pools. D5 is the wrapped
 * word difference of the Spaceflight vertical target and Plane-A scene camera.
 * Final phases install $0488 and clear phase/vitality only. No RNG advance,
 * queue or hardware writes. D2/A2/A3/A5/A6 preserved; SP balanced; CCR internal.
 * @evidence Confirmed
 */
SceneEventTimelineController_Update:
    bsr.w  SceneEventTimelineController_PulsePaletteFromFrame
    bsr.w  SceneEventTimelineController_PulseTwoRunsFromFrame
    bsr.w  SceneEventTimelineController_PulsePatternFromFrame
    movea.w  SceneEventTimelineController_LifecyclePhase(a5), a0
    movea.l  SceneEventTimelineController_PhaseDispatchTable(pc, a0.w), a0
    jmp  (a0)

SceneEventTimelineController_PhaseDispatchTable:
    .4byte  SceneEventTimelineController_InitializeSceneBanner /* phase $00 */
    .4byte  SceneEventTimelineController_WaitForSecondarySequenceStep4 /* phase $04 */
    .4byte  SceneEventTimelineController_WaitForSecondarySequenceStep8 /* phase $08 */
    .4byte  SceneEventTimelineController_RunForwardSceneEvents /* phase $0C */
    .4byte  SceneEventTimelineController_SpawnCountdownController /* phase $10 */
    .4byte  SceneEventTimelineController_WaitForCountdownControllerCompletion /* phase $14 */
    .4byte  SceneEventTimelineController_WaitForPrimarySequenceStep10 /* phase $18 */
    .4byte  SceneEventTimelineController_WaitForPrimarySequenceStep14 /* phase $1C */
    .4byte  SceneEventTimelineController_RunBackwardSceneEvents /* phase $20 */
    .4byte  SceneEventTimelineController_AdvanceAfterBackwardEvents /* phase $24 */
    .4byte  SceneEventTimelineController_LoadPaletteAfterBackwardEvents /* phase $28 */
    .4byte  SceneEventTimelineController_RunBackwardMidSceneEvents /* phase $2C */
    .4byte  SceneEventTimelineController_WaitForPrimarySequenceStep32 /* phase $30 */
    .4byte  SceneEventTimelineController_RunForwardFinalEvents /* phase $34 */
    .4byte  SceneEventTimelineController_IdleScenePhase /* phase $38 */
    .4byte  SceneEventTimelineController_LoadFinalPalette /* phase $3C */
    .4byte  SceneEventTimelineController_RunForwardCleanupEvents /* phase $40 */
    .4byte  SceneEventTimelineController_TransitionToFinalActor /* phase $44 */
    .4byte  SceneEventTimelineController_InstallFinalActor /* phase $48 */
    .4byte  SceneEventTimelineController_InstallFinalActor /* phase $4C */

SceneEventTimelineController_InitializeSceneBanner:
    addq.w  #0x4, SceneEventTimelineController_LifecyclePhase(a5)
    move.w  #0x1, BannerInputInhibit.w
    move.w  #BannerMode_BeginMessage, BannerMode.w
    move.l  #BannerMessageList_SpaceflightEntry, BannerMessageListCursor.w
    move.w  #0x8000, SceneEventTimelineController_BannerWorkMode.w
    rts
SceneEventTimelineController_WaitForSecondarySequenceStep4:
    cmpi.w  #0x4, SceneSecondarySequenceStep.w
    bmi.opt  SceneEventTimelineController_WaitForSecondarySequenceStep4_StillWaiting
    addq.w  #0x4, SceneEventTimelineController_LifecyclePhase(a5)
SceneEventTimelineController_WaitForSecondarySequenceStep4_StillWaiting:
    rts
SceneEventTimelineController_WaitForSecondarySequenceStep8:
    bsr.w  SceneEventTimelineController_LoadPaletteRunE382
    cmpi.w  #0x8, SceneSecondarySequenceStep.w
    bmi.opt  SceneEventTimelineController_WaitForSecondarySequenceStep8_StillWaiting
    addq.w  #0x4, SceneEventTimelineController_LifecyclePhase(a5)
    clr.w  SceneEventTimelineController_PhaseWork(a5)
    clr.w  SceneEventTimelineController_EventScriptCursor(a5)
    move.w  #BannerMode_BeginMessage, BannerMode.w
    move.l  #BannerMessageList_SpaceflightOpeningEvents, BannerMessageListCursor.w
SceneEventTimelineController_WaitForSecondarySequenceStep8_StillWaiting:
    rts
SceneEventTimelineController_RunForwardSceneEvents:
    tst.w  BannerMode.w
    bne.opt  SceneEventTimelineController_RunForwardSceneEvents_CheckCompletion
    clr.w  BannerInputInhibit.w
SceneEventTimelineController_RunForwardSceneEvents_CheckCompletion:
    btst  #SceneEvent_RequestBit, SceneEventFlags.w
    beq.opt  SceneEventTimelineController_RunForwardSceneEvents_DispatchScript
    addq.w  #0x4, SceneEventTimelineController_LifecyclePhase(a5)
    clr.w  SceneEventTimelineController_PhaseWork(a5)
    clr.w  SceneEventTimelineController_EventScriptCursor(a5)
    rts
SceneEventTimelineController_RunForwardSceneEvents_DispatchScript:
    movea.l  #SceneEventTimelineController_ForwardSceneEventScript, a0
    bra.w  SceneEventTimelineController_RunEventScriptForward
/* Phase $10 gives fixed $C9E0 to selector $045C; phase $14 waits until the
 * object engine has cleared that slot after the countdown controller exits. */
SceneEventTimelineController_SpawnCountdownController:
    addq.w  #0x4, SceneEventTimelineController_LifecyclePhase(a5)
    movea.w  #FixedRecordC9E0, a0
    move.w  #ObjectSelector_SceneCountdownController, recType(a0)
    clr.w  SceneCountdownController_LifecyclePhase(a0)
    rts
SceneEventTimelineController_WaitForCountdownControllerCompletion:
    movea.w  #FixedRecordC9E0, a0
    tst.w  recType(a0)
    bne.opt  SceneEventTimelineController_WaitForCountdownControllerCompletion_StillActive
    addq.w  #0x4, SceneEventTimelineController_LifecyclePhase(a5)
    bclr  #SceneEvent_RequestBit, SceneEventFlags.w
    moveq  #4, d0
    jmp  Palette_LoadPrimaryTripleFromOffsetD0.l
SceneEventTimelineController_WaitForCountdownControllerCompletion_StillActive:
    rts
SceneEventTimelineController_WaitForPrimarySequenceStep10:
    cmpi.w  #0x10, ScenePrimarySequenceStep.w
    bmi.opt  SceneEventTimelineController_WaitForPrimarySequenceStep10_RunScript
    addq.w  #0x4, SceneEventTimelineController_LifecyclePhase(a5)
    clr.w  SceneEventTimelineController_PhaseWork(a5)
    clr.w  SceneEventTimelineController_EventScriptCursor(a5)
    rts
SceneEventTimelineController_WaitForPrimarySequenceStep10_RunScript:
    movea.l  #SceneEventTimelineController_ForwardPrimaryEventScript, a0
    bra.w  SceneEventTimelineController_RunEventScriptForward
SceneEventTimelineController_WaitForPrimarySequenceStep14:
    cmpi.w  #0x14, ScenePrimarySequenceStep.w
    bmi.opt  SceneEventTimelineController_WaitForPrimarySequenceStep14_StillWaiting
    addq.w  #0x4, SceneEventTimelineController_LifecyclePhase(a5)
    clr.w  SceneEventTimelineController_PhaseWork(a5)
    clr.w  SceneEventTimelineController_EventScriptCursor(a5)
    rts
SceneEventTimelineController_WaitForPrimarySequenceStep14_StillWaiting:
    rts
SceneEventTimelineController_RunBackwardSceneEvents:
    btst  #SceneEvent_RequestBit, SceneEventFlags.w
    beq.opt  SceneEventTimelineController_RunBackwardSceneEvents_DispatchScript
    addq.w  #0x4, SceneEventTimelineController_LifecyclePhase(a5)
    clr.w  SceneEventTimelineController_PhaseWork(a5)
    clr.w  SceneEventTimelineController_EventScriptCursor(a5)
    rts
SceneEventTimelineController_RunBackwardSceneEvents_DispatchScript:
    movea.l  #SceneEventTimelineController_BackwardSceneEventScript, a0
    bra.w  SceneEventTimelineController_RunEventScriptBackward
SceneEventTimelineController_AdvanceAfterBackwardEvents:
    addq.w  #0x4, SceneEventTimelineController_LifecyclePhase(a5)
    rts
SceneEventTimelineController_LoadPaletteAfterBackwardEvents:
    addq.w  #0x4, SceneEventTimelineController_LifecyclePhase(a5)
    bclr  #SceneEvent_RequestBit, SceneEventFlags.w
    moveq  #8, d0
    jmp  Palette_LoadPrimaryTripleFromOffsetD0.l
    rts
SceneEventTimelineController_RunBackwardMidSceneEvents:
    cmpi.w  #0x20, ScenePrimarySequenceStep.w
    bmi.opt  SceneEventTimelineController_RunBackwardMidSceneEvents_DispatchScript
    addq.w  #0x4, SceneEventTimelineController_LifecyclePhase(a5)
    clr.w  SceneEventTimelineController_PhaseWork(a5)
    clr.w  SceneEventTimelineController_EventScriptCursor(a5)
    rts
SceneEventTimelineController_RunBackwardMidSceneEvents_DispatchScript:
    movea.l  #SceneEventTimelineController_BackwardMidSceneEventScript, a0
    bra.w  SceneEventTimelineController_RunEventScriptBackward
SceneEventTimelineController_WaitForPrimarySequenceStep32:
    cmpi.w  #0x20, ScenePrimarySequenceStep.w
    bmi.opt  SceneEventTimelineController_WaitForPrimarySequenceStep32_StillWaiting
    addq.w  #0x4, SceneEventTimelineController_LifecyclePhase(a5)
    clr.w  SceneEventTimelineController_PhaseWork(a5)
    clr.w  SceneEventTimelineController_EventScriptCursor(a5)
    rts
SceneEventTimelineController_WaitForPrimarySequenceStep32_StillWaiting:
    rts
SceneEventTimelineController_RunForwardFinalEvents:
    btst  #SceneEvent_RequestBit, SceneEventFlags.w
    beq.opt  SceneEventTimelineController_RunForwardFinalEvents_DispatchScript
    addq.w  #0x4, SceneEventTimelineController_LifecyclePhase(a5)
    clr.w  SceneEventTimelineController_PhaseWork(a5)
    clr.w  SceneEventTimelineController_EventScriptCursor(a5)
    rts
SceneEventTimelineController_RunForwardFinalEvents_DispatchScript:
    movea.l  #SceneEventTimelineController_ForwardFinalEventScript, a0
    bra.w  SceneEventTimelineController_RunEventScriptForward
/* OrbitingEncounter retirement writes phase $3C into fixed C980. */
SceneEventTimelineController_IdleScenePhase:
    rts
SceneEventTimelineController_LoadFinalPalette:
    addq.w  #0x4, SceneEventTimelineController_LifecyclePhase(a5)
    bclr  #SceneEvent_RequestBit, SceneEventFlags.w
    moveq  #12, d0
    jmp  Palette_LoadPrimaryTripleFromOffsetD0.l
SceneEventTimelineController_RunForwardCleanupEvents:
    btst  #SceneEvent_RequestBit, SceneEventFlags.w
    beq.opt  SceneEventTimelineController_RunForwardCleanupEvents_DispatchScript
    addq.w  #0x4, SceneEventTimelineController_LifecyclePhase(a5)
    clr.w  SceneEventTimelineController_PhaseWork(a5)
    clr.w  SceneEventTimelineController_EventScriptCursor(a5)
    rts
SceneEventTimelineController_RunForwardCleanupEvents_DispatchScript:
    movea.l  #SceneEventTimelineController_ForwardCleanupEventScript, a0
    bra.w  SceneEventTimelineController_RunEventScriptForward
SceneEventTimelineController_TransitionToFinalActor:
    bra.w  SceneEventTimelineController_InstallFinalActor
/* Partial C980 handoff to the formation scene. Selector, phase and vitality
 * change only; +$48..$5F, motion, collision and $80xx/$90xx workspace survive.
 * Next registry dispatch runs the formation prologue before phase $00 clears
 * transition flags and the +$5C flag/mask pair. A retained clamp bit can still
 * constrain coordinates in that prologue; zero vitality prevents defeat.
 * In particular the old
 * pattern-tile pulse at +$5C survives THIS call. Existing radial/release shots
 * still read that fixed word without checking its selector; no new guard or
 * child retirement is implied by the handoff.
 * @input A5.l timeline record in its final transition phase (rooted at C980)
 * @preserve D0-D7 A0-A6
 * @effect Replace selector with $0488; clear phase and vitality only.
 * @note Balanced stack; X/upper SR retained, final CLR.W leaves NZVC=$4.
 */
SceneEventTimelineController_InstallFinalActor:
    move.w  #ObjectSelector_AngleFollowFormationScene, recType(a5)
    clr.w  SceneEventTimelineController_LifecyclePhase(a5)
    clr.w  recVitality(a5)
    rts
/*
 * Shared palette mechanism, retained here beside its source rows. Both the
 * timeline and formation update call it; it neither reads nor validates A5.
 * @input SceneFrameCounter.w shared by AngleFollowFormationScene.
 * @trash A0 A1 D0 D7
 * @effect write current/target line-1 color 5 every eight frames (64-frame
 * period), and colors 1..4 every frame (4-frame period). No record, queue or
 * hardware writes. SP balanced; CCR internal, XNZVC may change.
 * @evidence Confirmed
 */
SceneEventTimelineController_PulsePaletteFromFrame:
    movea.l  #SceneEventTimelineController_PulsePaletteWords, a0
    move.w  SceneFrameCounter.w, d0
    asr.w  #0x2, d0
    andi.w  #0xe, d0
    move.w  (a0, d0.w), d0
    move.w  d0, Timeline_CurrentRampColor.w
    move.w  d0, SceneEventTimelineController_TargetRampColor.w
    movea.l  #SceneEventTimelineController_PulsePaletteRuns, a0
    move.w  SceneFrameCounter.w, d0
    asl.w  #0x3, d0
    andi.w  #0x18, d0
    ext.l  d0
    adda.l  d0, a0
    movea.w  #SceneEventTimelineController_TargetRunColors, a1
    moveq  #3, d7
SceneEventTimelineController_CopyPaletteRun:
    move.w  (a0), -PaletteBuffer_TargetMirrorOffset(a1)
    move.w  (a0)+, (a1)+
    dbra  d7, SceneEventTimelineController_CopyPaletteRun
    rts

/* Eight scalar colors (8-frame hold), then four 4-color rows (1-frame hold).
 * @developer_asset assets/source/palettes/standalone/spaceflight_timeline_palette_pulses.json $048FBA $048FEA */
SceneEventTimelineController_PulsePaletteWords:
    .incbin "../../../assets/generated/palettes/spaceflight_timeline_palette_pulses.bin",0,16
SceneEventTimelineController_PulsePaletteRuns:
    .incbin "../../../assets/generated/palettes/spaceflight_timeline_palette_pulses.bin",16,32

/*
 * @input SceneFrameCounter.w shared by AngleFollowFormationScene.
 * @trash A0 A1 D0 D7
 * @effect write current/target line-0 colors 1..2 every four frames (8-frame
 * period), colors 3..4 every frame (2-frame period). No record, queue or
 * hardware writes. SP balanced; CCR internal, XNZVC may change.
 * @evidence Confirmed
 */
SceneEventTimelineController_PulseTwoRunsFromFrame:
    move.w  SceneFrameCounter.w, d0
    asl.w  #0x1, d0
    bsr.opt  SceneEventTimelineController_PulseRunForFrame
    movea.w  #Timeline_TargetPairColors, a1
    moveq  #1, d7
    bsr.opt  SceneEventTimelineController_CopyPaletteRun
    move.w  SceneFrameCounter.w, d0
    asl.w  #0x3, d0
    bsr.opt  SceneEventTimelineController_PulseRunForFrame
    adda.l  #0x4, a0
    movea.w  #Timeline_TargetPairTail, a1
    moveq  #1, d7
    bra.opt  SceneEventTimelineController_CopyPaletteRun
SceneEventTimelineController_LoadPaletteRunE382:
    movea.l  #SceneEventTimelineController_PulsePaletteRunPair, a0
    movea.w  #Timeline_TargetPairColors, a1
    moveq  #3, d7
    bra.opt  SceneEventTimelineController_CopyPaletteRun
/* No source-rooted caller; retained as code, not a normal palette route. */
SceneEventTimelineController_LoadPaletteRunE388:
    move.w  SceneFrameCounter.w, d0
    asl.w  #0x2, d0
    bsr.opt  SceneEventTimelineController_PulseRunForFrame
    movea.w  #Timeline_TargetExtraColor, a1
    moveq  #0, d7
    bra.opt  SceneEventTimelineController_CopyPaletteRun
SceneEventTimelineController_PulseRunForFrame:
    andi.w  #0x8, d0
    ext.l  d0
    addi.l  #SceneEventTimelineController_PulsePaletteRunPair, d0
    movea.l  d0, a0
    rts

/* Two 4-color rows; first pair holds 4 frames, second pair holds 1 frame.
 * @developer_asset assets/source/palettes/standalone/spaceflight_timeline_palette_pair.json $04904C $04905C */
SceneEventTimelineController_PulsePaletteRunPair:
    .incbin "../../../assets/generated/palettes/spaceflight_timeline_palette_pair.bin"

SceneEventTimelineController_PulsePatternFromFrame:
    movea.l  #SceneEventTimelineController_PulsePatternWords, a0
    move.w  SceneFrameCounter.w, d0
    asl.w  #0x1, d0
    andi.w  #0x6, d0
    move.w  (a0, d0.w), SceneEventTimelineController_PatternTileAttributes(a5)
    rts

/* Native tile/attribute words: one per frame, copied by RadialProjectile.
 * The timeline does not draw them itself; the successor clears this view. */
SceneEventTimelineController_PulsePatternWords:
    .2byte  0xE3AF,0xA3AF,0xC3AF,0x83AF

/* A0 = valid native script; +$4A is a 4-byte cursor. N-only wrapped word
 * comparison: forward fires on nonnegative difference (including equality);
 * backward fires on negative difference. Consume at most one row per call.
 * Advance before the handler, so allocation failure drops an event. No bounds
 * or sentinel check: terminal no-op rows also advance and require a phase gate. */
SceneEventTimelineController_RunEventScriptForward:
    move.w  MapCamera_PlaneA_X.w, d0
    move.w  SceneEventTimelineController_EventScriptCursor(a5), d1
    cmp.w  (a0, d1.w), d0
    bmi.w  SceneEventTimelineController_EventNoOp
    bra.opt  SceneEventTimelineController_DispatchSceneEventHandler
SceneEventTimelineController_RunEventScriptBackward:
    move.w  MapCamera_PlaneA_X.w, d0
    move.w  SceneEventTimelineController_EventScriptCursor(a5), d1
    cmp.w  (a0, d1.w), d0
    bpl.w  SceneEventTimelineController_EventNoOp
SceneEventTimelineController_DispatchSceneEventHandler:
    addq.w  #SceneEventRecord_HandlerOffset, d1
    addq.w  #SceneEventRecord_Size, SceneEventTimelineController_EventScriptCursor(a5)
    move.w  Spaceflight_VerticalTargetY.w, d5
    sub.w  SceneCamera_PlaneA_Y.w, d5
    movea.w  (a0, d1.w), a0
    movea.l  SceneEventTimelineController_EventHandlerTable(pc, a0.w), a0
    jmp  (a0)

SceneEventTimelineController_EventHandlerTable:
    .4byte  SceneEventTimelineController_EventNoOp /* event $00 */
    .4byte  SceneEventTimelineController_EventAimedLower /* event $04 */
    .4byte  SceneEventTimelineController_EventAimedOuterPair /* event $08 */
    .4byte  SceneEventTimelineController_EventOpeningBanner /* event $0C */
    .4byte  SceneEventTimelineController_EventOrbitingCenter /* event $10 */
    .4byte  SceneEventTimelineController_EventOrbitingPair /* event $14 */
    .4byte  SceneEventTimelineController_EventAimedUpper /* event $18 */
    .4byte  SceneEventTimelineController_EventAimedMiddlePair /* event $1C */
    .4byte  SceneEventTimelineController_EventNonEasySatellite /* event $20 */
    .4byte  SceneEventTimelineController_EventSatellite /* event $24 */
    .4byte  SceneEventTimelineController_EventOrbitingEncounter /* event $28 */
    .4byte  SceneEventTimelineController_EventTimedBurstRight /* event $2C */
    .4byte  SceneEventTimelineController_EventLifetimeAimedPair /* event $30 */
    .4byte  SceneEventTimelineController_EventBurstPairShort /* event $34 */
    .4byte  SceneEventTimelineController_EventBurstPairMedium /* event $38 */
    .4byte  SceneEventTimelineController_EventFormationLeftColumn /* event $3C */
    .4byte  SceneEventTimelineController_EventFormationCenterColumn /* event $40 */
    .4byte  SceneEventTimelineController_EventFormationRightColumn /* event $44 */
    .4byte  SceneEventTimelineController_EventFormationShortColumn /* event $48 */
    .4byte  SceneEventTimelineController_EventFormationTargetedRing /* event $4C */
    .4byte  SceneEventTimelineController_EventFormationRandomRing /* event $50 */
    .4byte  SceneEventTimelineController_EventFormationFixedRing /* event $54 */
    .4byte  SceneEventTimelineController_EventPeriodicLinkedLong /* event $58 */
    .4byte  SceneEventTimelineController_EventArenaWithLinkedChildren /* event $5C */
    .4byte  SceneEventTimelineController_EventTrailHistory /* event $60 */
    .4byte  SceneEventTimelineController_EventBurstPairLong /* event $64 */
    .4byte  SceneEventTimelineController_EventArenaRight /* event $68 */
    .4byte  SceneEventTimelineController_EventNonEasyArenaLeft /* event $6C */
    .4byte  SceneEventTimelineController_EventLaterBanner /* event $70 */
    .4byte  SceneEventTimelineController_EventPeriodicLinkedShort /* event $74 */
    .4byte  SceneEventTimelineController_EventTimedBurstLeftWithChild /* event $78 */
    .4byte  SceneEventTimelineController_EventDifficultyProjectiles /* event $7C */
    .4byte  SceneEventTimelineController_EventAlternatingProjectiles /* event $80 */
    .4byte  SceneEventTimelineController_EventWanderingParticle /* event $84 */
    .4byte  SceneEventTimelineController_EventArenaLower /* event $88 */
    .4byte  SceneEventTimelineController_EventArenaUpper /* event $8C */
    .4byte  SceneEventTimelineController_EventFormationTimedSide /* event $90 */
    .4byte  SceneEventTimelineController_EventArenaSequence /* event $94 */
    .4byte  SceneEventTimelineController_EventFixedExtendedBurstPair /* event $98 */
    .4byte  SceneEventTimelineController_EventLifetimeSixteenShot /* event $9C */
    .4byte  SceneEventTimelineController_EventBurstPairSingle /* event $A0 */
    .4byte  SceneEventTimelineController_EventLifetimeAimedUpper /* event $A4 */
    .4byte  SceneEventTimelineController_EventLifetimeAimedLower /* event $A8 */
    .4byte  SceneEventTimelineController_EventLifetimeAimedCenter /* event $AC */
    .4byte  SceneEventTimelineController_EventLifetimeEightShotUpper /* event $B0 */
    .4byte  SceneEventTimelineController_EventLifetimeEightShotLower /* event $B4 */
    .4byte  SceneEventTimelineController_EventRetireSceneRecords /* event $B8 */
    .4byte  SceneEventTimelineController_EventFormationTimedSideAlternate /* event $BC */
    .4byte  SceneEventTimelineController_EventArenaRightAlternate /* event $C0 */
    .4byte  SceneEventTimelineController_EventLinkedBodyPhase34 /* event $C4 */
    .4byte  SceneEventTimelineController_EventLinkedBodyPhase3C /* event $C8 */

SceneEventTimelineController_ForwardSceneEventScript:
    .2byte  0x0000,SpaceflightEvent_NoOp
    .2byte  0x0788,SpaceflightEvent_BurstPairShort
    .2byte  0x0790,SpaceflightEvent_LinkedBodyPhase34
    .2byte  0x07A8,SpaceflightEvent_BurstPairMedium
    .2byte  0x07C8,SpaceflightEvent_BurstPairShort
    .2byte  0x07D0,SpaceflightEvent_LinkedBodyPhase34
    .2byte  0x07E8,SpaceflightEvent_BurstPairLong
    .2byte  0x0808,SpaceflightEvent_BurstPairMedium
    .2byte  0x0828,SpaceflightEvent_PeriodicLinkedLong
    .2byte  0x0830,SpaceflightEvent_AimedLower
    .2byte  0x084A,SpaceflightEvent_AimedLower
    .2byte  0x0850,SpaceflightEvent_NonEasySatellite
    .2byte  0x0851,SpaceflightEvent_FormationLeftColumn
    .2byte  0x0871,SpaceflightEvent_FormationLeftColumn
    .2byte  0x0891,SpaceflightEvent_FormationCenterColumn
    .2byte  0x08B1,SpaceflightEvent_FormationCenterColumn
    .2byte  0x08D1,SpaceflightEvent_FormationRightColumn
    .2byte  0x08F1,SpaceflightEvent_FormationRightColumn
    .2byte  0x0911,SpaceflightEvent_FormationShortColumn
    .2byte  0x0940,SpaceflightEvent_ArenaRight
    .2byte  0x0970,SpaceflightEvent_BurstPairShort
    .2byte  0x0990,SpaceflightEvent_BurstPairShort
    .2byte  0x09C0,SpaceflightEvent_BurstPairLong
    .2byte  0x09E0,SpaceflightEvent_BurstPairMedium
    .2byte  0x0A00,SpaceflightEvent_FormationShortColumn
    .2byte  0x0A20,SpaceflightEvent_OpeningBanner
    .2byte  0x0E10,SpaceflightEvent_NoOp

SceneEventTimelineController_ForwardPrimaryEventScript:
    .2byte  0x0000,SpaceflightEvent_NoOp
    .2byte  0x0A54,SpaceflightEvent_NonEasyArenaLeft
    .2byte  0x0A5A,SpaceflightEvent_TimedBurstRight
    .2byte  0x0A5E,SpaceflightEvent_WanderingParticle
    .2byte  0x0A78,SpaceflightEvent_WanderingParticle
    .2byte  0x0A94,SpaceflightEvent_WanderingParticle
    .2byte  0x0AE0,SpaceflightEvent_AimedLower
    .2byte  0x0B08,SpaceflightEvent_LifetimeAimedPair
    .2byte  0x0B10,SpaceflightEvent_AimedLower
    .2byte  0x0B40,SpaceflightEvent_AimedLower
    .2byte  0x0B8D,SpaceflightEvent_LinkedBodyPhase34
    .2byte  0x0BC8,SpaceflightEvent_ArenaSequence
    .2byte  0x0E10,SpaceflightEvent_NoOp

SceneEventTimelineController_BackwardSceneEventScript:
    .2byte  0x1000,SpaceflightEvent_NoOp
    .2byte  0x0D00,SpaceflightEvent_DifficultyProjectiles
    .2byte  0x0CA8,SpaceflightEvent_FormationTimedSide
    .2byte  0x0C50,SpaceflightEvent_AlternatingProjectiles
    .2byte  0x0C00,SpaceflightEvent_AlternatingProjectiles
    .2byte  0x0B30,SpaceflightEvent_LinkedBodyPhase3C
    .2byte  0x0500,SpaceflightEvent_NoOp

SceneEventTimelineController_BackwardMidSceneEventScript:
    /* Default-flight return only. Retirement precedes trail birth by one
     * consumed row; main-pool clearing frees slots before the next event.
     * Trail's sixth frame read uses stage-reset scratch, not a sixth history.
     */
    .2byte  0x1000,SpaceflightEvent_NoOp
    .2byte  0x0B08,SpaceflightEvent_TimedBurstLeftWithChild
    .2byte  0x09C0,SpaceflightEvent_ArenaLower
    .2byte  0x0924,SpaceflightEvent_ArenaUpper
    .2byte  0x08D0,SpaceflightEvent_FormationTargetedRing
    .2byte  0x08B8,SpaceflightEvent_FormationTargetedRing
    .2byte  0x08A0,SpaceflightEvent_FormationTargetedRing
    .2byte  0x0888,SpaceflightEvent_FormationTargetedRing
    .2byte  0x080A,SpaceflightEvent_RetireSceneRecords
    .2byte  0x0808,SpaceflightEvent_TrailHistory
    .2byte  0x0802,SpaceflightEvent_PeriodicLinkedShort
    .2byte  0x0500,SpaceflightEvent_NoOp

SceneEventTimelineController_ForwardFinalEventScript:
    .2byte  0x0000,SpaceflightEvent_NoOp
    .2byte  0x0810,SpaceflightEvent_OrbitingCenter
    .2byte  0x0820,SpaceflightEvent_AimedMiddlePair
    .2byte  0x0830,SpaceflightEvent_AimedOuterPair
    .2byte  0x0920,SpaceflightEvent_OrbitingEncounter
    .2byte  0x09A0,SpaceflightEvent_FormationCenterColumn
    .2byte  0x09A3,SpaceflightEvent_FormationShortColumn
    .2byte  0x0A20,SpaceflightEvent_LaterBanner
    .2byte  0x0E10,SpaceflightEvent_NoOp

SceneEventTimelineController_ForwardCleanupEventScript:
    .2byte  0x0000,SpaceflightEvent_NoOp
    .2byte  0x0A5E,SpaceflightEvent_RetireSceneRecords
    .2byte  0x0A60,SpaceflightEvent_FixedExtendedBurstPair
    .2byte  0x0A70,SpaceflightEvent_OrbitingPair
    .2byte  0x0AD0,SpaceflightEvent_OrbitingCenter
    .2byte  0x0B90,SpaceflightEvent_LinkedBodyPhase34
    .2byte  0x0BA8,SpaceflightEvent_AimedUpper
    .2byte  0x0BC2,SpaceflightEvent_AimedUpper
    .2byte  0x0BF0,SpaceflightEvent_LinkedBodyPhase3C
    .2byte  0x0BF8,SpaceflightEvent_BurstPairSingle
    .2byte  0x0C3D,SpaceflightEvent_ArenaRightAlternate
    .2byte  0x0C60,SpaceflightEvent_Satellite
    .2byte  0x0CC0,SpaceflightEvent_Satellite
    .2byte  0x0CE0,SpaceflightEvent_FormationTimedSideAlternate
    .2byte  0x0DC0,SpaceflightEvent_LifetimeAimedUpper
    .2byte  0x0DC8,SpaceflightEvent_LifetimeAimedLower
    .2byte  0x0DD0,SpaceflightEvent_LifetimeAimedCenter
    .2byte  0x0DE0,SpaceflightEvent_LifetimeEightShotUpper
    .2byte  0x0DE8,SpaceflightEvent_LifetimeEightShotLower
    .2byte  0x0DF0,SpaceflightEvent_LifetimeAimedCenter
    .2byte  0x0E00,SpaceflightEvent_LifetimeSixteenShot
    .2byte  0x0E80,SpaceflightEvent_NoOp

/* Birth handlers retain every field they do not write, including phase,
 * fractions and collision state. Empty selectors alone do not imply zeroed
 * records: child phase-zero startup relies on scheduler-cleared slots.
 * D5.w is the camera-relative Y bias for direct-coordinate births only.
 * Multi-birth events retain an allocated prefix on exhaustion; no rollback,
 * queue, RNG advance or hardware submission occurs in these handlers.
 */
SceneEventTimelineController_EventRetireSceneRecords:
    movea.w  #FixedRecordC9E0, a0
    move.w  #ObjectSelector_AnimationRetireWrapper, d0
    move.w  #ObjectSelector_OrbitingSatelliteAuxiliaryVariant, d1
    jmp  RetireNonmatchingRecordsInAllPools.l
SceneEventTimelineController_EventOrbitingCenter:
    move.w  #ObjectSelector_OrbitingBurstController, d4
    move.w  #0x108, d6
    bra.w  SceneEventTimelineController_SpawnAtCenterX
SceneEventTimelineController_EventOrbitingPair:
    move.w  #ObjectSelector_OrbitingBurstController, d4
    move.w  #0xd8, d6
    bsr.w  SceneEventTimelineController_SpawnAtCenterX
    move.w  #ObjectSelector_OrbitingBurstController, d4
    move.w  #0x120, d6
    bra.w  SceneEventTimelineController_SpawnAtCenterX
SceneEventTimelineController_EventNonEasySatellite:
    tst.w  DifficultySetting.w
    beq.w  SceneEventTimelineController_EventNoOp
    move.w  #ObjectSelector_OrbitingSatelliteController, d4
    move.w  #0x80, d3
    move.w  #0xc0, d6
    bra.w  SceneEventTimelineController_SpawnAtCenterXWithParameter
SceneEventTimelineController_EventSatellite:
    move.w  #ObjectSelector_OrbitingSatelliteController, d4
    move.w  #0x40, d3
    move.w  #0x120, d6
    bra.w  SceneEventTimelineController_SpawnAtCenterXWithParameter
SceneEventTimelineController_EventAimedLower:
    move.w  #ObjectSelector_AimedBurstAttacker, d4
    move.w  #0x14e, d6
    bra.opt  SceneEventTimelineController_SpawnAtCenterX
SceneEventTimelineController_EventAimedOuterPair:
    move.w  #ObjectSelector_AimedBurstAttacker, d4
    move.w  #0xc0, d6
    bsr.opt  SceneEventTimelineController_SpawnAtCenterX
    move.w  #ObjectSelector_AimedBurstAttacker, d4
    move.w  #0x150, d6
    bra.opt  SceneEventTimelineController_SpawnAtCenterX
SceneEventTimelineController_EventAimedUpper:
    move.w  #ObjectSelector_AimedBurstAttacker, d4
    move.w  #0xd8, d6
    bra.opt  SceneEventTimelineController_SpawnAtCenterX
SceneEventTimelineController_EventAimedMiddlePair:
    move.w  #ObjectSelector_AimedBurstAttacker, d4
    move.w  #0xe0, d6
    bsr.opt  SceneEventTimelineController_SpawnAtCenterX
    move.w  #ObjectSelector_AimedBurstAttacker, d4
    move.w  #0x130, d6
    bra.opt  SceneEventTimelineController_SpawnAtCenterX
SceneEventTimelineController_EventOrbitingEncounter:
    tst.w  DifficultySetting.w
    beq.opt  SceneEventTimelineController_EventOrbitingEncounter_SpawnStandardVariant
    move.w  #ObjectSelector_OrbitingSatelliteAuxiliaryVariant, d4
    move.w  #0x400, d3
    move.w  #0xf8, d6
    bsr.w  SceneEventTimelineController_SpawnAtCenterXWithParameter
    move.w  #0x500, d3
    move.w  #0x128, d6
    bsr.w  SceneEventTimelineController_SpawnAtCenterXWithParameter
SceneEventTimelineController_EventOrbitingEncounter_SpawnStandardVariant:
    move.w  #ObjectSelector_OrbitingEncounter, d4
    move.w  #0x110, d6
    bra.opt  SceneEventTimelineController_SpawnAtCenterX
SceneEventTimelineController_EventWanderingParticle:
    jsr  OrbitingBank_AllocateFromFixedPool.l
    bne.opt  SceneEventTimelineController_EventWanderingParticle_ReturnAfterAllocationFailure
    move.w  #ObjectSelector_WanderingEntryParticle, recType(a0)
    addi.w  #0xd9, d5
    move.w  d5, recScreenY(a0)
    move.w  #0x1c0, recScreenX(a0)
SceneEventTimelineController_EventWanderingParticle_ReturnAfterAllocationFailure:
    rts
SceneEventTimelineController_SpawnAtCenterX:
    move.w  #0x1cf, d7
    bra.opt  SceneEventTimelineController_SpawnRecordAtCoordinates
/* No source-rooted caller; preserve this alternate entry as code. */
SceneEventTimelineController_SpawnAtAlternateX:
    move.w  #0x72, d7
SceneEventTimelineController_SpawnRecordAtCoordinates:
    jsr  PlacementSpawnCycleController_FindFreeRecord.l
    bne.opt  SceneEventTimelineController_EventNoOp
    move.w  d4, recType(a0)
    add.w  d5, d6
    move.w  d6, recScreenY(a0)
    move.w  d7, recScreenX(a0)
SceneEventTimelineController_EventNoOp:
    rts
SceneEventTimelineController_EventBurstPairShort:
    jsr  PlacementSpawnCycleController_FindFreeRecord.l
    bne.opt  SceneEventTimelineController_EventBurstPairShort_ReturnAfterAllocationFailure
    move.w  #ObjectSelector_BurstPairScheduler, recType(a0)
    move.w  #BurstPairScheduler_Phase_SpawnShort, BurstPairScheduler_InitialLifecyclePhase(a0)
SceneEventTimelineController_EventBurstPairShort_ReturnAfterAllocationFailure:
    rts
SceneEventTimelineController_EventBurstPairMedium:
    jsr  PlacementSpawnCycleController_FindFreeRecord.l
    bne.opt  SceneEventTimelineController_EventBurstPairMedium_ReturnAfterAllocationFailure
    move.w  #ObjectSelector_BurstPairScheduler, recType(a0)
    move.w  #BurstPairScheduler_Phase_SpawnMedium, BurstPairScheduler_InitialLifecyclePhase(a0)
SceneEventTimelineController_EventBurstPairMedium_ReturnAfterAllocationFailure:
    rts
SceneEventTimelineController_EventBurstPairLong:
    jsr  PlacementSpawnCycleController_FindFreeRecord.l
    bne.opt  SceneEventTimelineController_EventBurstPairLong_ReturnAfterAllocationFailure
    move.w  #ObjectSelector_BurstPairScheduler, recType(a0)
    move.w  #BurstPairScheduler_Phase_SpawnLong, BurstPairScheduler_InitialLifecyclePhase(a0)
SceneEventTimelineController_EventBurstPairLong_ReturnAfterAllocationFailure:
    rts
SceneEventTimelineController_EventFixedExtendedBurstPair:
    movea.w  #BurstPairScheduler_FixedExtendedRecord, a0
    move.w  #ObjectSelector_BurstPairScheduler, recType(a0)
    move.w  #BurstPairScheduler_Phase_SpawnExtended, BurstPairScheduler_InitialLifecyclePhase(a0)
    clr.w  BurstPairScheduler_BurstSequencePhase(a0)
    rts
SceneEventTimelineController_EventBurstPairSingle:
    jsr  PlacementSpawnCycleController_FindFreeRecord.l
    bne.opt  SceneEventTimelineController_EventBurstPairSingle_ReturnAfterAllocationFailure
    move.w  #ObjectSelector_BurstPairScheduler, recType(a0)
    move.w  #BurstPairScheduler_Phase_SpawnFinal, BurstPairScheduler_InitialLifecyclePhase(a0)
SceneEventTimelineController_EventBurstPairSingle_ReturnAfterAllocationFailure:
    rts
SceneEventTimelineController_EventFormationLeftColumn:
    moveq  #4, d7
    bra.opt  SceneEventTimelineController_SpawnFormationWithInitialPhase
SceneEventTimelineController_EventFormationCenterColumn:
    moveq  #8, d7
    bra.opt  SceneEventTimelineController_SpawnFormationWithInitialPhase
SceneEventTimelineController_EventFormationRightColumn:
    moveq  #12, d7
    bra.opt  SceneEventTimelineController_SpawnFormationWithInitialPhase
SceneEventTimelineController_EventFormationShortColumn:
    moveq  #16, d7
    bra.opt  SceneEventTimelineController_SpawnFormationWithInitialPhase
SceneEventTimelineController_EventFormationTargetedRing:
    moveq  #20, d7
    bra.opt  SceneEventTimelineController_SpawnFormationWithInitialPhase
SceneEventTimelineController_EventFormationRandomRing:
    moveq  #24, d7
    bra.opt  SceneEventTimelineController_SpawnFormationWithInitialPhase
SceneEventTimelineController_EventFormationFixedRing:
    moveq  #28, d7
    bra.opt  SceneEventTimelineController_SpawnFormationWithInitialPhase
SceneEventTimelineController_EventFormationTimedSide:
    moveq  #32, d7
    bra.opt  SceneEventTimelineController_SpawnFormationWithInitialPhase
SceneEventTimelineController_EventFormationTimedSideAlternate:
    moveq  #36, d7
/* Select a formation through +$06 only; retain the allocated slot's +$04.
 * A cleared phase lets the child's first update install the selected phase
 * and reset cooldown/elapsed time. Allocation itself does not clear them.
 */
SceneEventTimelineController_SpawnFormationWithInitialPhase:
    jsr  PlacementSpawnCycleController_FindFreeRecord.l
    bne.opt  SceneEventTimelineController_SpawnFormation_ReturnAfterAllocationFailure
    move.w  #ObjectSelector_FormationPatternSpawner, recType(a0)
    move.w  d7, FormationPatternSpawner_InitialLifecyclePhase(a0)
SceneEventTimelineController_SpawnFormation_ReturnAfterAllocationFailure:
    rts
SceneEventTimelineController_EventPeriodicLinkedLong:
    moveq  #4, d7
    move.w  #0x4f0, d6
    bra.opt  SceneEventTimelineController_SpawnPeriodicLinkedWithLifetime
SceneEventTimelineController_EventPeriodicLinkedShort:
    moveq  #4, d7
    move.w  #0x140, d6
    bra.w  SceneEventTimelineController_SpawnPeriodicLinkedWithLifetime
/* D6 is the producer's total lifetime at +$48, not its +$4A child timer.
 * The $04D8 phase-$00 initializer clears that child timer separately.
 */
SceneEventTimelineController_SpawnPeriodicLinkedWithLifetime:
    jsr  PlacementSpawnCycleController_FindFreeRecord.l
    bne.opt  SceneEventTimelineController_SpawnPeriodicLinked_ReturnAfterAllocationFailure
    move.w  #ObjectSelector_LinkedBodyPeriodicSpawner, recType(a0)
    move.w  d7, LinkedBodyPeriodicSpawner_InitialLifecyclePhase(a0)
    move.w  d6, LinkedBodyPeriodicSpawner_LifetimeTimer(a0)
SceneEventTimelineController_SpawnPeriodicLinked_ReturnAfterAllocationFailure:
    rts
SceneEventTimelineController_EventTimedBurstRight:
    bsr.opt  SceneEventTimelineController_OverwriteTimedBurstEmitter
    move.w  #0x400, TimedBurstEmitter_SpawnTimer(a0)
    clr.w  TimedBurstEmitter_SpawnSide(a0)
    clr.w  TimedBurstEmitter_ChildSpawnGate(a0)
    rts
SceneEventTimelineController_EventTimedBurstLeftWithChild:
    bsr.opt  SceneEventTimelineController_OverwriteTimedBurstEmitter
    move.w  #0x800, TimedBurstEmitter_SpawnTimer(a0)
    move.w  #0xffff, TimedBurstEmitter_SpawnSide(a0)
    move.w  #0x1, TimedBurstEmitter_ChildSpawnGate(a0)
    rts
SceneEventTimelineController_OverwriteTimedBurstEmitter:
    /* Deliberately replace an occupied fixed slot; retain +$50 until startup. */
    movea.w  #ObjectPoolDE80Start, a0
    move.w  #ObjectSelector_TimedBurstEmitter, recType(a0)
    clr.w  TimedBurstEmitter_LifecyclePhase(a0)
    clr.w  recRenderState(a0)
    rts
SceneEventTimelineController_EventDifficultyProjectiles:
    jsr  PlacementSpawnCycleController_FindFreeRecord.l
    bne.opt  SceneEventTimelineController_EventDifficultyProjectiles_ReturnAfterAllocationFailure
    move.w  #ObjectSelector_DifficultyProjectileEmitter, recType(a0)
    move.w  #0x400, DifficultyProjectileEmitter_StartupTimer(a0)
    clr.w  DifficultyProjectileEmitter_SpawnCooldown(a0)
SceneEventTimelineController_EventDifficultyProjectiles_ReturnAfterAllocationFailure:
    rts
SceneEventTimelineController_EventArenaSequence:
    /* Overwrite fixed DFA0; its update ignores the retained lifecycle phase. */
    movea.w  #ArenaPatternSequenceEmitter_FixedRecord, a0
    move.w  #ObjectSelector_ArenaPatternSequenceEmitter, recType(a0)
    clr.w  ArenaPatternSequenceEmitter_SpawnTimer(a0)
    clr.w  ArenaPatternSequenceEmitter_SequenceOffset(a0)
    rts
SceneEventTimelineController_EventArenaRight:
    movea.l  #SceneEventTimelineController_ArenaRightSpawnRecord, a1
    bra.w  SceneEventTimelineController_SpawnFromRecordCB00

SceneEventTimelineController_ArenaRightSpawnRecord:
    .2byte  ObjectSelector_ArenaPatternDirector,0x01CF,0x0100,ArenaPatternDirector_Entry_LeftFan

SceneEventTimelineController_EventNonEasyArenaLeft:
    tst.w  DifficultySetting.w
    beq.w  SceneEventTimelineController_SpawnRecord_Return
    movea.l  #SceneEventTimelineController_ArenaLeftSpawnRecord, a1
    bra.w  SceneEventTimelineController_SpawnFromRecordCB00

SceneEventTimelineController_ArenaLeftSpawnRecord:
    .2byte  ObjectSelector_ArenaPatternDirector,0x0071,0x0100,ArenaPatternDirector_Entry_CenterSweep

SceneEventTimelineController_EventArenaLower:
    movea.l  #SceneEventTimelineController_ArenaLowerSpawnRecord, a1
    bra.w  SceneEventTimelineController_SpawnFromRecordCB00

SceneEventTimelineController_ArenaLowerSpawnRecord:
    .2byte  ObjectSelector_ArenaPatternDirector,0x01CF,0x0138,ArenaPatternDirector_Entry_LeftAimed

SceneEventTimelineController_EventArenaUpper:
    movea.l  #SceneEventTimelineController_ArenaUpperSpawnRecord, a1
    bra.w  SceneEventTimelineController_SpawnFromRecordCB00

SceneEventTimelineController_ArenaUpperSpawnRecord:
    .2byte  ObjectSelector_ArenaPatternDirector,0x01CF,0x00B8,ArenaPatternDirector_Entry_LeftAimed

SceneEventTimelineController_EventArenaRightAlternate:
    movea.l  #SceneEventTimelineController_ArenaRightAlternateSpawnRecord, a1
    bra.w  SceneEventTimelineController_SpawnFromRecordCB00

SceneEventTimelineController_ArenaRightAlternateSpawnRecord:
    .2byte  ObjectSelector_ArenaPatternDirector,0x01CF,0x0100,ArenaPatternDirector_Entry_PairedBodies

SceneEventTimelineController_EventLifetimeAimedPair:
    movea.l  #SceneEventTimelineController_LifetimeAimedUpperLeftSpawnRecord, a1
    bsr.w  SceneEventTimelineController_SpawnFromRecordD400
    bne.w  SceneEventTimelineController_SpawnRecord_Return
    move.l  #0xe000, recMotionX(a0)
    move.w  #0xc0, LifetimeBurstEmitter_Lifetime(a0)
    movea.l  #SceneEventTimelineController_LifetimeAimedLowerLeftSpawnRecord, a1
    bsr.w  SceneEventTimelineController_SpawnFromRecordD400
    bne.w  SceneEventTimelineController_SpawnRecord_Return
    move.l  #0xe000, recMotionX(a0)
    move.w  #0xc2, LifetimeBurstEmitter_Lifetime(a0)
    rts

SceneEventTimelineController_LifetimeAimedUpperLeftSpawnRecord:
    .2byte  ObjectSelector_LifetimeBurstEmitterAimedFanVariant,0x0071,0x00D0,0x0000
SceneEventTimelineController_LifetimeAimedLowerLeftSpawnRecord:
    .2byte  ObjectSelector_LifetimeBurstEmitterAimedFanVariant,0x0071,0x0130,0x0000

SceneEventTimelineController_EventLifetimeSixteenShot:
    movea.l  #SceneEventTimelineController_LifetimeAimedCenterSpawnRecord, a1
    bsr.w  SceneEventTimelineController_SpawnFromRecordD400
    bne.opt  SceneEventTimelineController_EventLifetimeSixteenShot_ReturnAfterAllocationFailure
    move.w  #ObjectSelector_LifetimeBurstEmitter, recType(a0)
    move.l  #-0x20000, recMotionX(a0)
    move.w  #0x50, LifetimeBurstEmitter_Lifetime(a0)
SceneEventTimelineController_EventLifetimeSixteenShot_ReturnAfterAllocationFailure:
    rts

SceneEventTimelineController_LifetimeAimedCenterSpawnRecord:
    .2byte  ObjectSelector_LifetimeBurstEmitterAimedFanVariant,0x01CF,0x0100,0x0000

SceneEventTimelineController_EventLifetimeAimedUpper:
    movea.l  #SceneEventTimelineController_LifetimeAimedUpperSpawnRecord, a1
SceneEventTimelineController_SpawnLifetimeBurstEmitterLeftward:
    bsr.opt  SceneEventTimelineController_SpawnFromRecordD400
    bne.opt  SceneEventTimelineController_SpawnLifetimeBurstEmitterLeftward_ReturnAfterAllocationFailure
    move.l  #-0x68000, recMotionX(a0)
    move.w  #0x20, LifetimeBurstEmitter_Lifetime(a0)
SceneEventTimelineController_SpawnLifetimeBurstEmitterLeftward_ReturnAfterAllocationFailure:
    rts

SceneEventTimelineController_LifetimeAimedUpperSpawnRecord:
    .2byte  ObjectSelector_LifetimeBurstEmitterAimedFanVariant,0x01CF,0x00D0,0x0000

SceneEventTimelineController_EventLifetimeAimedLower:
    movea.l  #SceneEventTimelineController_LifetimeAimedLowerSpawnRecord, a1
    bra.opt  SceneEventTimelineController_SpawnLifetimeBurstEmitterLeftward

SceneEventTimelineController_LifetimeAimedLowerSpawnRecord:
    .2byte  ObjectSelector_LifetimeBurstEmitterAimedFanVariant,0x01CF,0x0130,0x0000

SceneEventTimelineController_EventLifetimeAimedCenter:
    movea.l  #SceneEventTimelineController_LifetimeAimedCenterSpawnRecord, a1
    bra.opt  SceneEventTimelineController_SpawnLifetimeBurstEmitterLeftward
SceneEventTimelineController_EventLifetimeEightShotUpper:
    movea.l  #SceneEventTimelineController_LifetimeEightShotUpperSpawnRecord, a1
SceneEventTimelineController_SpawnLifetimeBurstEmitterRightward:
    bsr.opt  SceneEventTimelineController_SpawnFromRecordD400
    bne.opt  SceneEventTimelineController_SpawnLifetimeBurstEmitterRightward_ReturnAfterAllocationFailure
    move.l  #0x58000, recMotionX(a0)
    move.w  #0x1c, LifetimeBurstEmitter_Lifetime(a0)
SceneEventTimelineController_SpawnLifetimeBurstEmitterRightward_ReturnAfterAllocationFailure:
    rts

SceneEventTimelineController_LifetimeEightShotUpperSpawnRecord:
    .2byte  ObjectSelector_LifetimeBurstEmitterEightShotVariant,0x0071,0x00D0,0x0000

SceneEventTimelineController_EventLifetimeEightShotLower:
    movea.l  #SceneEventTimelineController_LifetimeEightShotLowerSpawnRecord, a1
    bra.opt  SceneEventTimelineController_SpawnLifetimeBurstEmitterRightward

SceneEventTimelineController_LifetimeEightShotLowerSpawnRecord:
    .2byte  ObjectSelector_LifetimeBurstEmitterEightShotVariant,0x0071,0x0130,0x0000

/* Same four-word partial birth as the CB00 entry. Only A0/A1/D0 change.
 * Success consumes A1+8, returns D0.l=0/Z=1. Full D400..DE20 leaves A1/RAM
 * unchanged, A0=FFFFDE20 and D0.w=last occupied selector (upper word retained).
 * N follows that selector, Z=0, V/C clear and X retained; no queue/hardware.
 */
SceneEventTimelineController_SpawnFromRecordD400:
    jsr  FindFreeRecord_D400.l
    beq.opt  SceneEventTimelineController_WriteSpawnRecord
    rts
/*
 * @input A1.l eight-byte native descriptor: selector, integer X/Y, +$06 parameter.
 * @trash A0 A1 D0
 * @effect first free CB00..CDA0 slot receives those four words only; its phase,
 * fractions, render/motion and scratch remain. Success consumes eight bytes
 * of A1, returns D0=0/Z=1; exhaustion retains A1/RAM, returns D0=1/Z=0 and
 * A0=FFFFCE00. N/V/C clear and X retained on both paths. SP balanced; no queue,
 * hardware write or RNG advance. ArenaPatternSequenceEmitter also tail-calls.
 * @evidence Confirmed
 */
SceneEventTimelineController_SpawnFromRecordCB00:
    jsr  PlacementSpawnCycleController_FindFreeRecord.l
    bne.opt  SceneEventTimelineController_SpawnRecord_Return
SceneEventTimelineController_WriteSpawnRecord:
    move.w  (a1)+, recType(a0)
    move.w  (a1)+, recScreenX(a0)
    move.w  (a1)+, recScreenY(a0)
    move.w  (a1)+, Timeline_SpawnInitPhase(a0)
    moveq  #0, d0
SceneEventTimelineController_SpawnRecord_Return:
    rts
SceneEventTimelineController_EventArenaWithLinkedChildren:
    /* Not selected by the six scripts. Keep the parent if either child fails;
     * children later validate both the parent word pointer and selector.
     */
    jsr  PlacementSpawnCycleController_FindFreeRecord.l
    bne.opt  SceneEventTimelineController_EventArenaWithLinkedChildren_ReturnAfterAllocationFailure
    move.w  #ObjectSelector_ArenaPatternDirector, recType(a0)
    move.w  #ArenaPatternDirector_Entry_LeftFan, ArenaPatternDirector_InitialLifecyclePhase(a0)
    move.w  #0x1cf, recScreenX(a0)
    move.w  #0x100, recScreenY(a0)
    movea.w  a0, a4
    moveq  #-50, d6
    moveq  #1, d7
SceneEventTimelineController_EventArenaWithLinkedChildren_SpawnLinkedChildrenLoop:
    jsr  FindFreeRecord_D400.l
    bne.opt  SceneEventTimelineController_EventArenaWithLinkedChildren_ReturnAfterAllocationFailure
    move.w  #ObjectSelector_LinkedAttackBody, recType(a0)
    move.w  #LinkedAttackBody_Phase_FollowAndFire, LinkedAttackBody_InitialLifecyclePhase(a0)
    move.w  #0x1cf, recScreenX(a0)
    move.w  #0x16f, recScreenY(a0)
    clr.w  LinkedAttackBody_LinkOffsetX(a0)
    move.w  d6, LinkedAttackBody_LinkOffsetY(a0)
    move.w  a4, LinkedAttackBody_LinkedRecord(a0)
    move.w  #ObjectSelector_ArenaPatternDirector, LinkedAttackBody_LinkedSelector(a0)
    addi.w  #0x64, d6
    dbra  d7, SceneEventTimelineController_EventArenaWithLinkedChildren_SpawnLinkedChildrenLoop
SceneEventTimelineController_EventArenaWithLinkedChildren_ReturnAfterAllocationFailure:
    rts
SceneEventTimelineController_EventAlternatingProjectiles:
    jsr  PlacementSpawnCycleController_FindFreeRecord.l
    bne.opt  SceneEventTimelineController_EventAlternatingProjectiles_ReturnAfterAllocationFailure
    move.w  #ObjectSelector_AlternatingProjectileEmitter, recType(a0)
    move.w  #0x40, recScreenX(a0)
    clr.w  AlternatingProjectileEmitter_SpawnCooldown(a0)
    clr.w  AlternatingProjectileEmitter_SpawnVariant(a0)
SceneEventTimelineController_EventAlternatingProjectiles_ReturnAfterAllocationFailure:
    rts
SceneEventTimelineController_SpawnAtCenterXWithParameter:
    move.w  #0x1cf, d7
    jsr  PlacementSpawnCycleController_FindFreeRecord.l
    bne.opt  SceneEventTimelineController_SpawnAtCenterXWithParameter_ReturnAfterAllocationFailure
    move.w  d4, recType(a0)
    add.w  d5, d6
    move.w  d6, recScreenY(a0)
    move.w  d7, recScreenX(a0)
    move.w  d3, OrbitingSatelliteLifecycle_EntryDelay(a0)
SceneEventTimelineController_SpawnAtCenterXWithParameter_ReturnAfterAllocationFailure:
    rts
SceneEventTimelineController_EventTrailHistory:
    /* CB00 birth writes type/mode only. In normal pool dispatch the later
     * leader and D400 children can initialize in this same pool pass.
     * The default-flight scratch profile preserves the boundary frame word.
     */
    jsr  PlacementSpawnCycleController_FindFreeRecord.l
    bne.opt  SceneEventTimelineController_EventTrailHistory_ReturnAfterAllocationFailure
    move.w  #ObjectSelector_TrailHistoryFollower, recType(a0)
    move.w  #0x1, TrailHistoryFollower_UpdateMode(a0)
SceneEventTimelineController_EventTrailHistory_ReturnAfterAllocationFailure:
    rts
SceneEventTimelineController_EventLinkedBodyPhase3C:
    moveq  #60, d7
    bra.opt  SceneEventTimelineController_SpawnLinkedAttackBodyAtFixedRightPosition
SceneEventTimelineController_EventLinkedBodyPhase34:
    moveq  #52, d7
SceneEventTimelineController_SpawnLinkedAttackBodyAtFixedRightPosition:
    jsr  FindFreeRecord_D400.l
    bne.opt  SceneEventTimelineController_SpawnLinkedAttackBodyAtFixedRightPosition_ReturnAfterAllocationFailure
    move.w  #ObjectSelector_LinkedAttackBody, recType(a0)
    move.w  d7, LinkedAttackBody_InitialLifecyclePhase(a0)
    move.w  #0x170, recScreenY(a0)
    move.w  #0x1c0, recScreenX(a0)
SceneEventTimelineController_SpawnLinkedAttackBodyAtFixedRightPosition_ReturnAfterAllocationFailure:
    rts
SceneEventTimelineController_EventOpeningBanner:
    move.w  #BannerMode_BeginMessage, BannerMode.w
    move.l  #BannerMessageList_SpaceflightEvent0C, BannerMessageListCursor.w
    rts
SceneEventTimelineController_EventLaterBanner:
    move.w  #BannerMode_BeginMessage, BannerMode.w
    move.l  #BannerMessageList_SpaceflightEvent70, BannerMessageListCursor.w
    rts
