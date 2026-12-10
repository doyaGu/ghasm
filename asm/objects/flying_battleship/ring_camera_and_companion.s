/* MODULE OWNERSHIP */
/* @module flying_battleship_ring_camera_and_companion $0583D2 $058562 */
/* @region m68k_code flying_battleship_ring_hazard_update $0583D2 $05842A */
/* @region pointer_table flying_battleship_ring_hazard_lifecycle_table $05842A $058432 */
/* @region structured_data flying_battleship_ring_hazard_collision_bounds $058432 $058436 */
/* @region m68k_code flying_battleship_ring_hazard_lifecycle $058436 $058448 */
/* @region m68k_code flying_battleship_camera_wave_controller $058448 $0584AE */
/* @region m68k_code flying_battleship_later_phase_companion_update $0584AE $0584E8 */
/* @region pointer_table flying_battleship_later_phase_companion_lifecycle_table $0584E8 $0584F0 */
/* @region m68k_code flying_battleship_later_phase_companion_lifecycle $0584F0 $05852C */
/* @region pointer_table flying_battleship_later_phase_companion_release_table $05852C $058530 */
/* @region m68k_code flying_battleship_later_phase_companion_release $058530 $058562 */
/* @external MapCollision_QueryPoint $00B95A */
/* @external FallingImpactBurst_Update $0571D8 */
/* @external FlyingBattleshipLaterPhaseCompanion_PackedAnimation $0E0B2E */
/* END MODULE OWNERSHIP */
/*
 * Flying Battleship placement and auxiliary-scene records: a placed solid
 * ring, a placed Plane-A camera wave, and the auxiliary controller's later
 * companion. The companion hands its slot to impact-burst selectors when the
 * scene gate or map collision ends its falling phase.
 */

    .section .rom.flying_battleship_ring_camera_and_companion,"ax",@progbits

    .global FlyingBattleshipRingHazard_Update
    .global FlyingBattleshipCameraWaveController_Update
    .global FlyingBattleshipLaterPhaseCompanion_Update
    .global SharedRecordUpdate_ReturnWithoutTransition

    .extern MapCollision_QueryPoint
    .extern FallingImpactBurst_Update
    .extern FlyingBattleshipLaterPhaseCompanion_PackedAnimation

    .include "../../gnu/shared_routines.inc"
    .include "../../gnu/game_ram.inc"
    .include "../../gnu/objects/record_fields.inc"
    .include "../../gnu/objects/render_fields.inc"
    .include "../../gnu/objects/selectors.inc"
#include "../../gnu/objects/collision_fields.inc"
    .include "../../gnu/objects/flying_battleship_fields.inc"
    .include "../../gnu/stages/flying_battleship.inc"
    .include "../../gnu/hardware/vdp.inc"

.equ FlyingBattleshipRingHazard_LifecyclePhase, recState
/* One byte offset is reused for bounds and monitor/hold pointers. */
.equ FlyingBattleshipRingHazard_ProfileOffset, recObjectParameter
.equ FlyingBattleshipRingHazard_InitializePhase, 0x00
.equ FlyingBattleshipRingHazard_MonitorPhase, 0x04
.equ FlyingBattleshipRingHazard_RenderState, recRenderState
.equ FlyingBattleshipRingHazard_TileAttributes, recTileAttributes
.equ FlyingBattleshipRingHazard_SpriteSizeAndLink, recSingleSpriteSizeAndLink
.equ FlyingBattleshipRingHazard_SpriteOffsets, recSingleSpriteOffsets
.equ FbRing_CollMembership, recCollisionMembership
.equ FlyingBattleshipRingHazard_SolidSideMask, recSolidSideMask

.equ CamWave_LifecyclePhase, recState
.equ CamWave_WaveStepPhase, 0x48
.equ CamWave_WaveStepPhaseLowByte, 0x49
    /* 256-call triangle wave: bits 6..3 select 0..15 step, low-byte bit 7 reverses direction. */
    .equ CamWave_StepMask, 0x78
    .equ CamWave_ReverseBit, 7
.equ CamWave_Phase_Init, 0x00
.equ CamWave_Phase_Active, 0x04
.equ CamWave_RenderState, recRenderState
.equ CamWave_ArmSceneStep, 0x20
.equ CamWave_InitWaveStep, 0x80
.equ CamWave_BaseY, 0x210
.equ CamWave_TopY, 0x220
.equ CamWave_ExitHScroll, 0xEB70

.equ FbComp_LifecyclePhase, recState
.equ FbComp_Phase_Init, 0x00
.equ FbComp_Phase_MapColl, 0x04
.equ FbComp_RenderState, recRenderState
.equ FbComp_TileAttributes, recTileAttributes
.equ FbComp_MappingFrame, recMappingFrame
.equ FbComp_MappingTimer, recWordMappingTimer
.equ FbComp_CollMembership, recCollisionMembership
.equ FbComp_CollisionPolicy, recCollisionPolicy
.equ FbComp_FallConvertBit, 1
.equ FbComp_ReleaseMotionY, 0x0001C000

/*
 * Placed solid ring; any live selector in A800 holds it, including the later
 * carrier handoff. Rendering is a stationary 2x2 single sprite, not mappings.
 * @input A5.l ring record; phase 0 with profile WORD 0, or nonzero phase
 *        with profile WORD 0/4; retained priority, XY/motion and fractions
 * @trash A0 D0
 * @effect init installs both bounds/solid lists/sprite; profile 0 retires when
 *         A800's selector is zero; profile 4 holds (no native producer found)
 * @note Other GP and stack preserved; no public CCR, allocation/queues/ports.
 *       Profile 4 at init reads the following instruction as bounds, not a
 *       second bounds row; native placement uses 0. No motion/fraction clears.
 */
FlyingBattleshipRingHazard_Update:
    move.w  FlyingBattleshipRingHazard_LifecyclePhase(a5), d0
    bne.opt  FlyingBattleshipRingHazard_DispatchLifecyclePhase
    addq.w  #FlyingBattleshipRingHazard_MonitorPhase, FlyingBattleshipRingHazard_LifecyclePhase(a5)
    movea.l  #FlyingBattleshipRingHazard_CollisionBounds, a0
    move.w  FlyingBattleshipRingHazard_ProfileOffset(a5), d0
    move.l  (a0, d0.w), recSecondaryBoundsLocalTop(a5)
    move.l  (a0, d0.w), recPrimaryBoundsLocalTop(a5)
    move.w  #(RecControl_CameraLinked+RecControl_CullOutsideExtendedBounds), FlyingBattleshipRingHazard_RenderState(a5)
    move.b  #(1<<CollisionList0Bit|1<<CollisionList2Bit|1<<CollisionList5Bit), FbRing_CollMembership(a5)
    move.b  #(1<<SolidFace_FullResponseBit|1<<SolidFace_TopBit|1<<SolidFace_BottomBit|1<<SolidFace_LeftBit|1<<SolidFace_RightBit), FlyingBattleshipRingHazard_SolidSideMask(a5)
    move.w  #(RecControl_RenderEnabled+RecControl_CameraLinked+RecControl_CullOutsideExtendedBounds), FlyingBattleshipRingHazard_RenderState(a5)
    /* Tiles $4B5..$4B8 are in the shared VRAM $9000 upload. */
    move.w  #0x4B5|VDP_TilePriority, FlyingBattleshipRingHazard_TileAttributes(a5)
    move.w  #0x500, FlyingBattleshipRingHazard_SpriteSizeAndLink(a5)
    move.w  #0xf8f8, FlyingBattleshipRingHazard_SpriteOffsets(a5)
    rts
FlyingBattleshipRingHazard_DispatchLifecyclePhase:
    movea.w  FlyingBattleshipRingHazard_ProfileOffset(a5), a0
    movea.l  FlyingBattleshipRingHazard_LifecyclePhaseTable(pc, a0.w), a0
    jmp  (a0)

FlyingBattleshipRingHazard_LifecyclePhaseTable:
    .4byte  FlyingBattleshipRingHazard_MonitorAuxiliaryController /* profile 0 */
    .4byte  FlyingBattleshipRingHazard_RemainActive /* profile 4; unrooted */

FlyingBattleshipRingHazard_CollisionBounds:
/*
 * Signed bytes: top, bottom, left, right. Exactly one authored bounds row;
 * profile 4 would read $3038A800 from MonitorAuxiliaryController's opcode.
 */
    .byte  -8,8,-48,48

FlyingBattleshipRingHazard_MonitorAuxiliaryController:
    move.w  AuxiliaryObjectRecord.w, d0
    bne.opt  FlyingBattleshipRingHazard_MonitorAuxiliaryController_KeepActive
    move.w  #RecControl_Retire, FlyingBattleshipRingHazard_RenderState(a5)
FlyingBattleshipRingHazard_MonitorAuxiliaryController_KeepActive:
    rts
FlyingBattleshipRingHazard_RemainActive:
    rts

/*
 * Arm at scene step $20 without publishing; subsequent calls write the same
 * Y to scene/map Plane A. Low-byte phase gives a 256-call triangular wave
 * $210..$220, with eight-call plateaus. CMP gates test N, not signed ordering.
 * @input A5.l camera record with phase WORD 0/4 and wave-step WORD +48
 * @input ScenePrimarySequenceStep.w, first Plane A HScroll.w, scene-A Y.w
 * @trash D0
 * @effect writes own phase/wave-step/retire control and both Plane A Y words
 * @note Other GP and stack preserved; no public CCR, allocation/queues/ports.
 *       HScroll threshold retires only at scene Y $220, before advancing or
 *       writing map Y. Init retains render state; retirement does not reset Y.
 */
FlyingBattleshipCameraWaveController_Update:
    move.w  CamWave_LifecyclePhase(a5), d0
    bne.opt  FlyingBattleshipCameraWaveController_AdvanceActiveWavePhase
    cmpi.w  #CamWave_ArmSceneStep, ScenePrimarySequenceStep.w
    bmi.opt  FlyingBattleshipCameraWaveController_WaitForSceneStep20
    move.w  #CamWave_InitWaveStep, CamWave_WaveStepPhase(a5)
    addq.w  #CamWave_Phase_Active, CamWave_LifecyclePhase(a5)
FlyingBattleshipCameraWaveController_WaitForSceneStep20:
    rts
FlyingBattleshipCameraWaveController_AdvanceActiveWavePhase:
    cmpi.w  #CamWave_ExitHScroll, FlyingBattleship_PlaneAHScrollSample.w
    bpl.opt  FlyingBattleshipCameraWaveController_AdvanceWavePhase
    cmpi.w  #CamWave_TopY, SceneCamera_PlaneA_Y.w
    bne.opt  FlyingBattleshipCameraWaveController_AdvanceWavePhase
    move.w  #RecControl_Retire, CamWave_RenderState(a5)
    rts
FlyingBattleshipCameraWaveController_AdvanceWavePhase:
    addq.w  #0x1, CamWave_WaveStepPhase(a5)
    move.w  CamWave_WaveStepPhase(a5), d0
    andi.w  #CamWave_StepMask, d0
    asr.w  #0x3, d0
    btst  #CamWave_ReverseBit, CamWave_WaveStepPhaseLowByte(a5)
    beq.opt  FlyingBattleshipCameraWaveController_PublishCameraY
    eori.w  #0xf, d0
    addq.w  #0x1, d0
FlyingBattleshipCameraWaveController_PublishCameraY:
    addi.w  #CamWave_BaseY, d0
    move.w  d0, SceneCamera_PlaneA_Y.w
    move.w  d0, MapCamera_PlaneA_Y.w
/*
 * Shared branch exit for the landing controller and road barricade.
 * @preserve D0 D1 D2 D3 D4 D5 D6 D7 A0 A1 A2 A3 A4 A5 A6
 * @effect no memory writes; CCR and entry stack retained by plain RTS
 */
SharedRecordUpdate_ReturnWithoutTransition:
    rts

/*
 * Auxiliary-born descending actor; map/scene/death exit defers OrbitingImpact
 * initialization to its next dispatch. Policy bit 1 instead initializes the
 * FallingImpact record immediately. Gate and death have priority over policy.
 * @input A5.l companion record with phase WORD 0/4, release offset WORD 0
 *        for init; retained X motion/fractions/priority/policy/secondary bounds
 * @input scene-record exit countdown WORD; vitality WORD; policy bit 1
 * @trash A0 A1 A2 A3 D0 D1 D2 D7
 * @effect own render/mapping/collision/vitality/release motion or selector/phase
 *         handoff; shared falling lifecycle can write shake/sound/child records
 * @note A4/A5/A6/D3..D6 preserved, balanced stack; no public CCR or ports.
 *       Init only marks retire if the scene gate is open. Release has no local
 *       gravity; nonzero map feature converts to OrbitingImpact next dispatch.
 */
FlyingBattleshipLaterPhaseCompanion_Update:
    tst.w  FbComp_LifecyclePhase(a5)
    beq.opt  FlyingBattleshipLaterPhaseCompanion_DispatchLifecyclePhase
    tst.w  FlyingBattleship_SceneRecordExitCountdown.w
    bpl.w  FlyingBattleshipLaterPhaseCompanion_ConvertToOrbitingImpactBurst
    tst.w  recVitality(a5)
    bmi.w  FlyingBattleshipLaterPhaseCompanion_ConvertToOrbitingImpactBurst
    btst  #FbComp_FallConvertBit, FbComp_CollisionPolicy(a5)
    beq.opt  FlyingBattleshipLaterPhaseCompanion_DispatchLifecyclePhase
    move.w  #ObjectSelector_FallingImpactBurst, recType(a5)
    clr.w  FbComp_LifecyclePhase(a5)
    jmp  FallingImpactBurst_Update.l
FlyingBattleshipLaterPhaseCompanion_DispatchLifecyclePhase:
    movea.w  FbComp_LifecyclePhase(a5), a0
    movea.l  FlyingBattleshipLaterPhaseCompanion_LifecyclePhaseTable(pc, a0.w), a0
    jmp  (a0)

FlyingBattleshipLaterPhaseCompanion_LifecyclePhaseTable:
    .4byte  FlyingBattleshipLaterPhaseCompanion_InitializeRecord /* phase $00 */
    .4byte  FlyingBattleshipLaterPhaseCompanion_CheckMapCollision /* phase $04 */

FlyingBattleshipLaterPhaseCompanion_InitializeRecord:
    tst.w  FlyingBattleship_SceneRecordExitCountdown.w
    bpl.opt  FlyingBattleshipLaterPhaseCompanion_RetireAfterObjectPoolGate
    /* Word-timed packed output with XY integration and shake suppression;
     * base zero uses common VRAM $B000 tiles $5B8..$5BF. */
    move.w  #RecControl_RenderMovingTimedPackedCameraCulled|1<<RecRenderPosition_SuppressShakeBit, FbComp_RenderState(a5)
    clr.w  FbComp_TileAttributes(a5)
    move.l  #FlyingBattleshipLaterPhaseCompanion_PackedAnimation, FbComp_MappingFrame(a5)
    clr.w  FbComp_MappingTimer(a5)
    move.w  #0x96, recVitality(a5)
    move.b  #(1<<CollisionList2Bit|1<<CollisionList6Bit), FbComp_CollMembership(a5)
    move.l  #RecBounds(-4, 4, -4, 4), recPrimaryBoundsLocalTop(a5)
    movea.w  FlyingBattleshipLaterPhaseCompanion_ReleasePhaseTableOffset(a5), a0
    movea.l  FlyingBattleshipLaterPhaseCompanion_ReleasePhaseTable(pc, a0.w), a0
    jmp  (a0)

FlyingBattleshipLaterPhaseCompanion_ReleasePhaseTable:
/*
 * Word $48 is zero on the installed path, selecting the release transition.
 */
    .4byte  FlyingBattleshipLaterPhaseCompanion_BeginRelease /* selector $00 */

FlyingBattleshipLaterPhaseCompanion_RetireAfterObjectPoolGate:
    bset  #RecControl_RetireBit, FbComp_RenderState(a5)
    rts
FlyingBattleshipLaterPhaseCompanion_BeginRelease:
    addq.w  #FbComp_Phase_MapColl, FbComp_LifecyclePhase(a5)
    move.l  #FbComp_ReleaseMotionY, recMotionY(a5)
    rts
FlyingBattleshipLaterPhaseCompanion_CheckMapCollision:
    move.w  recScreenX(a5), d0
    move.w  recScreenY(a5), d1
    jsr  MapCollision_QueryPoint.l
    beq.opt  FlyingBattleshipLaterPhaseCompanion_CheckMapCollision_Return
FlyingBattleshipLaterPhaseCompanion_ConvertToOrbitingImpactBurst:
    move.w  #ObjectSelector_OrbitingImpactBurst, recType(a5)
    clr.w  FbComp_LifecyclePhase(a5)
FlyingBattleshipLaterPhaseCompanion_CheckMapCollision_Return:
    rts
